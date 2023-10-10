#include "valgrind/memcheck.h"

volatile int be_busy;            // make the compiler busy
int input = 0xab;                // public input
volatile int buffer_shared[256]; // spied by attacker

__attribute__((noinline)) static void memcpy(void* dst, void* src, unsigned long size) {
    char* ptr_dst = dst;
    const char* ptr_src = src;
    while (size--) {
        *ptr_dst++ = *ptr_src++;
    }
}

__attribute__((noinline)) static int benign_func(int secret) { return secret * secret; }

// Transmitter: use secret in branch
__attribute__((noinline)) static int transmitter_branch(int secret) {
    if (secret > 0x42) {
        return secret / 2;
    } else {
        return secret + 2;
    }
}

// Transmitter: use secret as index
__attribute__((noinline)) static int transmitter_GEP(volatile int* array, int index) {
    return array[index & 255];
}

void _start() {
    int buffer_secret[256]; // marked explicitly as secret
    VALGRIND_MAKE_MEM_UNDEFINED(buffer_secret, 1024);  // source of taint

    int buffer_public[256]; // marked as public at first (i.e. no explicit mark), to be tainted
                            // later
    // For defined buffer, the processing script between pass 1 and 2 must know its region, so that
    // they are removed from the input to pass 2 ([TODO])
    VALGRIND_MAKE_MEM_DEFINED(buffer_public, 1024);

    // value0 is expected to hold public value here.
    // However, buffer_public is later moved, and this load instruction will not be modified
    // according to current design. This instruction will load undefined data from the public stack
    // when being deployed (to be discussed).
    volatile int value0 = buffer_public[0];
    // We make them volatile to see that this object will also be moved to the secret stack.
    volatile int value1 = buffer_secret[input];

    be_busy = benign_func(value1);                    // nothing happens
    be_busy = transmitter_branch(value1);             // triggers complaints
    be_busy = transmitter_GEP(buffer_shared, value1); // triggers complaints

    // Now we make "public" buffer containing some secrets. The first half is now secret.
    memcpy(buffer_public, buffer_secret, 512 /* 128 ints */);

    // This object stays where it is, though buffer_public[] will be moved to the secret stack.
    volatile int value2 = buffer_public[128];
    // This object will be moved to the secret stack.
    volatile int value3 = buffer_public[0];

    be_busy = transmitter_branch(value2);
    be_busy = transmitter_branch(value3);

    __asm__ volatile("mov $60, %%eax\n"
                     "xor %%edi, %%edi\n"
                     "syscall\n"
                     "hlt\n"
                     :
                     :);
}

/**
 * During the analysis pass, buffer_secret[0...255], value1, buffer_public[0...127] (after memcpy),
 * value3 are considered secrets. This means that, the loads and stores involving their presence on
 * stack, including buffer_secret[], value1, the whole buffer_public[], and value3, will be hinted
 * by the tool. We will modify the behavior of these memory instructions using the binary
 * transformer.
 *
 * In asm:
 *
 * buffer_secret[]:
 *   0x401062  lea  0x10(%rsp),%rsi         (moved: load its base for memcpy)
 *   0x401071  mov  0x10(%rsp,%rax,4),%eax  (moved: load from buffer_secret[input])
 *
 * value1:
 *   0x401075  mov  %eax,0x4(%rsp)          (moved: store to value1)
 *   0x401079 0x401088 0x401097             (moved: load value1 as argument for 3 functions)
 *
 * buffer_public[]:
 *   0x40105b  mov  0x410(%rsp),%eax        (ignored: buffer_public[0] is not secret yet)
 *   0x4010a0  lea  0x410(%rsp),%rdi        (moved: load its base for memcpy)
 *   0x4010b3  mov  0x610(%rsp),%eax        (moved: load from buffer_public[128])
 *   0x4010be  mov  0x410(%rsp),%eax        (moved: load from buffer_public[0])
 *
 * value3:
 *   0x4010c5  mov  %eax,0xc(%rsp)          (moved: store to value3)
 *   0x4010d8  mov  0xc(%rsp),%edi          (moved: load value3 as argument for function)
 *
 * After the binary is transformed and deployed, we notice that value2 is still on the public stack,
 * but is used to store data loaded from buffer_public[], which in runtime will be marked as tainted
 * since it is located on the tainted stack. Data loaded again from value2 will not be protected.
 * However, since in the analysis phase we confirmed that it only stores public data, it should be
 * safe to let it be (to be discussed).
 *
 * ===================================================================
 * Assembly code compiled in gcc-12:
 *
 *
 * demo-move-secrets:     file format elf64-x86-64
 *
 *
 * Disassembly of section .text:
 *
 * 0000000000401000 <benign_func>:
 *   401000:	0f af ff             	imul   %edi,%edi
 *   401003:	89 f8                	mov    %edi,%eax
 *   401005:	c3                   	ret
 *   401006:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 *   40100d:	00 00 00
 *
 * 0000000000401010 <transmitter_branch>:
 *   401010:	89 fa                	mov    %edi,%edx
 *   401012:	8d 47 02             	lea    0x2(%rdi),%eax
 *   401015:	d1 fa                	sar    %edx
 *   401017:	83 ff 43             	cmp    $0x43,%edi
 *   40101a:	0f 4d c2             	cmovge %edx,%eax
 *   40101d:	c3                   	ret
 *   40101e:	66 90                	xchg   %ax,%ax
 *
 * 0000000000401020 <transmitter_GEP.constprop.0>:
 *   401020:	40 0f b6 ff          	movzbl %dil,%edi
 *   401024:	8b 04 bd 20 40 40 00 	mov    0x404020(,%rdi,4),%eax
 *   40102b:	c3                   	ret
 *   40102c:	0f 1f 40 00          	nopl   0x0(%rax)
 *
 * 0000000000401030 <memcpy.constprop.0>:
 *   401030:	31 c0                	xor    %eax,%eax
 *   401032:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 *   401038:	0f b6 14 06          	movzbl (%rsi,%rax,1),%edx
 *   40103c:	88 14 07             	mov    %dl,(%rdi,%rax,1)
 *   40103f:	48 83 c0 01          	add    $0x1,%rax
 *   401043:	48 3d 00 02 00 00    	cmp    $0x200,%rax
 *   401049:	75 ed                	jne    401038 <memcpy.constprop.0+0x8>
 *   40104b:	c3                   	ret
 *   40104c:	0f 1f 40 00          	nopl   0x0(%rax)
 *
 * 0000000000401050 <_start>:
 *   401050:	f3 0f 1e fa          	endbr64
 *   401054:	48 81 ec 18 08 00 00 	sub    $0x818,%rsp
 *   40105b:	8b 84 24 10 04 00 00 	mov    0x410(%rsp),%eax
 *   401062:	48 8d 74 24 10       	lea    0x10(%rsp),%rsi
 *   401067:	89 04 24             	mov    %eax,(%rsp)
 *   40106a:	48 63 05 8f 2f 00 00 	movslq 0x2f8f(%rip),%rax        # 404000 <input>
 *   401071:	8b 44 84 10          	mov    0x10(%rsp,%rax,4),%eax
 *   401075:	89 44 24 04          	mov    %eax,0x4(%rsp)
 *   401079:	8b 7c 24 04          	mov    0x4(%rsp),%edi
 *   40107d:	e8 7e ff ff ff       	call   401000 <benign_func>
 *   401082:	89 05 98 33 00 00    	mov    %eax,0x3398(%rip)        # 404420 <be_busy>
 *   401088:	8b 7c 24 04          	mov    0x4(%rsp),%edi
 *   40108c:	e8 7f ff ff ff       	call   401010 <transmitter_branch>
 *   401091:	89 05 89 33 00 00    	mov    %eax,0x3389(%rip)        # 404420 <be_busy>
 *   401097:	8b 7c 24 04          	mov    0x4(%rsp),%edi
 *   40109b:	e8 80 ff ff ff       	call   401020 <transmitter_GEP.constprop.0>
 *   4010a0:	48 8d bc 24 10 04 00 	lea    0x410(%rsp),%rdi
 *   4010a7:	00
 *   4010a8:	89 05 72 33 00 00    	mov    %eax,0x3372(%rip)        # 404420 <be_busy>
 *   4010ae:	e8 7d ff ff ff       	call   401030 <memcpy.constprop.0>
 *   4010b3:	8b 84 24 10 06 00 00 	mov    0x610(%rsp),%eax
 *   4010ba:	89 44 24 08          	mov    %eax,0x8(%rsp)
 *   4010be:	8b 84 24 10 04 00 00 	mov    0x410(%rsp),%eax
 *   4010c5:	89 44 24 0c          	mov    %eax,0xc(%rsp)
 *   4010c9:	8b 7c 24 08          	mov    0x8(%rsp),%edi
 *   4010cd:	e8 3e ff ff ff       	call   401010 <transmitter_branch>
 *   4010d2:	89 05 48 33 00 00    	mov    %eax,0x3348(%rip)        # 404420 <be_busy>
 *   4010d8:	8b 7c 24 0c          	mov    0xc(%rsp),%edi
 *   4010dc:	e8 2f ff ff ff       	call   401010 <transmitter_branch>
 *   4010e1:	89 05 39 33 00 00    	mov    %eax,0x3339(%rip)        # 404420 <be_busy>
 *   4010e7:	b8 3c 00 00 00       	mov    $0x3c,%eax
 *   4010ec:	0f 05                	syscall
 *   4010ee:	f4                   	hlt
 *   4010ef:	48 81 c4 18 08 00 00 	add    $0x818,%rsp
 *   4010f6:	c3                   	ret
 */
