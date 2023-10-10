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
 * After the analysis (1st) pass, buffer_secret[0...255], value1, buffer_public[0...127] (after memcpy),
 * value3 are considered secrets. This means that, the loads and stores involving their presence on
 * stack, including buffer_secret[], value1, the whole buffer_public[], and value3, will be hinted
 * by the tool. We will modify the behavior of these memory instructions using the binary
 * transformer.
 *
 * In asm:
 *
 * buffer_secret[]:
 *   0x4013f5                   (moved: load from buffer_secret[input])
 *   0x401440                   (moved: load its base for memcpy)
 *
 * value1:
 *   0x4013fc                   (moved: store to value1)
 *   0x401402 0x401415 0x401428 (moved: load value1 as argument for 3 functions)
 *
 * buffer_public[]:
 *   0x4013e1                   (moved: loading from buffer_public, which is considered secret after the 1st pass)
 *   0x401447                   (moved: load its base for memcpy)
 *   0x40145e                   (moved: load from buffer_public[128]; it will be moved only if the stack layout analysis works)
 *   0x40146a                   (moved: load from buffer_public[0])
 *
 * value3:
 *   0x401470                   (moved: store to value3)
 *   0x401489                   (moved: load value3 as argument for function)
 *
 * After the binary is transformed and deployed, we notice that value2 is still on the public stack,
 * but is used to store data loaded from buffer_public[], which in runtime will be marked as tainted
 * since it is located on the tainted stack. Data loaded again from value2 will not be protected.
 * However, since in the analysis phase we confirmed that it only stores public data, it should be
 * safe to let it be (to be discussed).
 *
 * ===================================================================
 * Assembly code of <_start> compiled in gcc-12, debug mode
 *
 * 00000000004012e4 <_start>:
 *
 * void _start() {
 *   4012e4:	f3 0f 1e fa          	endbr64
 *   4012e8:	55                   	push   %rbp
 *   4012e9:	48 89 e5             	mov    %rsp,%rbp
 *   4012ec:	48 81 ec 80 08 00 00 	sub    $0x880,%rsp
 *     int buffer_secret[256]; // marked explicitly as secret
 *     VALGRIND_MAKE_MEM_UNDEFINED(buffer_secret, 1024);  // source of taint
 *   4012f3:	48 c7 85 80 f7 ff ff 	movq   $0x4d430001,-0x880(%rbp)
 *   4012fa:	01 00 43 4d
 *   4012fe:	48 8d 85 00 fc ff ff 	lea    -0x400(%rbp),%rax
 *   401305:	48 89 85 88 f7 ff ff 	mov    %rax,-0x878(%rbp)
 *   40130c:	48 c7 85 90 f7 ff ff 	movq   $0x400,-0x870(%rbp)
 *   401313:	00 04 00 00
 *   401317:	48 c7 85 98 f7 ff ff 	movq   $0x0,-0x868(%rbp)
 *   40131e:	00 00 00 00
 *   401322:	48 c7 85 a0 f7 ff ff 	movq   $0x0,-0x860(%rbp)
 *   401329:	00 00 00 00
 *   40132d:	48 c7 85 a8 f7 ff ff 	movq   $0x0,-0x858(%rbp)
 *   401334:	00 00 00 00
 *   401338:	48 8d 85 80 f7 ff ff 	lea    -0x880(%rbp),%rax
 *   40133f:	b9 00 00 00 00       	mov    $0x0,%ecx
 *   401344:	89 ca                	mov    %ecx,%edx
 *   401346:	48 c1 c7 03          	rol    $0x3,%rdi
 *   40134a:	48 c1 c7 0d          	rol    $0xd,%rdi
 *   40134e:	48 c1 c7 3d          	rol    $0x3d,%rdi
 *   401352:	48 c1 c7 33          	rol    $0x33,%rdi
 *   401356:	48 87 db             	xchg   %rbx,%rbx
 *   401359:	48 89 d0             	mov    %rdx,%rax
 *   40135c:	48 89 85 e8 f7 ff ff 	mov    %rax,-0x818(%rbp)
 *   401363:	48 8b 85 e8 f7 ff ff 	mov    -0x818(%rbp),%rax
 *
 *     int buffer_public[256]; // marked as public at first (i.e. no explicit mark), to be tainted
 *                             // later
 *     // For defined buffer, the processing script between pass 1 and 2 must know its region, so that
 *     // they are removed from the input to pass 2 ([TODO])
 *     VALGRIND_MAKE_MEM_DEFINED(buffer_public, 1024);
 *   40136a:	48 c7 85 b0 f7 ff ff 	movq   $0x4d430002,-0x850(%rbp)
 *   401371:	02 00 43 4d
 *   401375:	48 8d 85 00 f8 ff ff 	lea    -0x800(%rbp),%rax
 *   40137c:	48 89 85 b8 f7 ff ff 	mov    %rax,-0x848(%rbp)
 *   401383:	48 c7 85 c0 f7 ff ff 	movq   $0x400,-0x840(%rbp)
 *   40138a:	00 04 00 00
 *   40138e:	48 c7 85 c8 f7 ff ff 	movq   $0x0,-0x838(%rbp)
 *   401395:	00 00 00 00
 *   401399:	48 c7 85 d0 f7 ff ff 	movq   $0x0,-0x830(%rbp)
 *   4013a0:	00 00 00 00
 *   4013a4:	48 c7 85 d8 f7 ff ff 	movq   $0x0,-0x828(%rbp)
 *   4013ab:	00 00 00 00
 *   4013af:	48 8d 85 b0 f7 ff ff 	lea    -0x850(%rbp),%rax
 *   4013b6:	be 00 00 00 00       	mov    $0x0,%esi
 *   4013bb:	89 f2                	mov    %esi,%edx
 *   4013bd:	48 c1 c7 03          	rol    $0x3,%rdi
 *   4013c1:	48 c1 c7 0d          	rol    $0xd,%rdi
 *   4013c5:	48 c1 c7 3d          	rol    $0x3d,%rdi
 *   4013c9:	48 c1 c7 33          	rol    $0x33,%rdi
 *   4013cd:	48 87 db             	xchg   %rbx,%rbx
 *   4013d0:	48 89 d0             	mov    %rdx,%rax
 *   4013d3:	48 89 85 e0 f7 ff ff 	mov    %rax,-0x820(%rbp)
 *   4013da:	48 8b 85 e0 f7 ff ff 	mov    -0x820(%rbp),%rax
 *
 *     // value0 is expected to hold public value here.
 *     // However, buffer_public is later moved, and this load instruction will not be modified
 *     // according to current design. This instruction will load undefined data from the public stack
 *     // when being deployed (to be discussed).
 *     volatile int value0 = buffer_public[0];
 *   4013e1:	8b 85 00 f8 ff ff    	mov    -0x800(%rbp),%eax
 *   4013e7:	89 85 fc f7 ff ff    	mov    %eax,-0x804(%rbp)
 *     // We make them volatile to see that this object will also be moved to the secret stack.
 *     volatile int value1 = buffer_secret[input];
 *   4013ed:	8b 05 0d 2c 00 00    	mov    0x2c0d(%rip),%eax        # 404000 <input>
 *   4013f3:	48 98                	cltq
 *   4013f5:	8b 84 85 00 fc ff ff 	mov    -0x400(%rbp,%rax,4),%eax
 *   4013fc:	89 85 f8 f7 ff ff    	mov    %eax,-0x808(%rbp)
 *
 *     be_busy = benign_func(value1);                    // nothing happens
 *   401402:	8b 85 f8 f7 ff ff    	mov    -0x808(%rbp),%eax
 *   401408:	89 c7                	mov    %eax,%edi
 *   40140a:	e8 71 fe ff ff       	call   401280 <benign_func>
 *   40140f:	89 05 0b 2c 00 00    	mov    %eax,0x2c0b(%rip)        # 404020 <be_busy>
 *     be_busy = transmitter_branch(value1);             // triggers complaints
 *   401415:	8b 85 f8 f7 ff ff    	mov    -0x808(%rbp),%eax
 *   40141b:	89 c7                	mov    %eax,%edi
 *   40141d:	e8 71 fe ff ff       	call   401293 <transmitter_branch>
 *   401422:	89 05 f8 2b 00 00    	mov    %eax,0x2bf8(%rip)        # 404020 <be_busy>
 *     be_busy = transmitter_GEP(buffer_shared, value1); // triggers complaints
 *   401428:	8b 85 f8 f7 ff ff    	mov    -0x808(%rbp),%eax
 *   40142e:	89 c6                	mov    %eax,%esi
 *   401430:	bf 40 40 40 00       	mov    $0x404040,%edi
 *   401435:	e8 80 fe ff ff       	call   4012ba <transmitter_GEP>
 *   40143a:	89 05 e0 2b 00 00    	mov    %eax,0x2be0(%rip)        # 404020 <be_busy>
 *
 *     // Now we make "public" buffer containing some secrets. The first half is now secret.
 *     memcpy(buffer_public, buffer_secret, 512);
 *   401440:	48 8d 8d 00 fc ff ff 	lea    -0x400(%rbp),%rcx
 *   401447:	48 8d 85 00 f8 ff ff 	lea    -0x800(%rbp),%rax
 *   40144e:	ba 00 02 00 00       	mov    $0x200,%edx
 *   401453:	48 89 ce             	mov    %rcx,%rsi
 *   401456:	48 89 c7             	mov    %rax,%rdi
 *   401459:	e8 ca fd ff ff       	call   401228 <memcpy>
 *
 *     // This object stays where it is, though buffer_public[] will be moved to the secret stack.
 *     volatile int value2 = buffer_public[128];
 *   40145e:	8b 85 00 fa ff ff    	mov    -0x600(%rbp),%eax
 *   401464:	89 85 f4 f7 ff ff    	mov    %eax,-0x80c(%rbp)
 *     // This object will be moved to the secret stack.
 *     volatile int value3 = buffer_public[0];
 *   40146a:	8b 85 00 f8 ff ff    	mov    -0x800(%rbp),%eax
 *   401470:	89 85 f0 f7 ff ff    	mov    %eax,-0x810(%rbp)
 *
 *     be_busy = transmitter_branch(value2);
 *   401476:	8b 85 f4 f7 ff ff    	mov    -0x80c(%rbp),%eax
 *   40147c:	89 c7                	mov    %eax,%edi
 *   40147e:	e8 10 fe ff ff       	call   401293 <transmitter_branch>
 *   401483:	89 05 97 2b 00 00    	mov    %eax,0x2b97(%rip)        # 404020 <be_busy>
 *     be_busy = transmitter_branch(value3);
 *   401489:	8b 85 f0 f7 ff ff    	mov    -0x810(%rbp),%eax
 *   40148f:	89 c7                	mov    %eax,%edi
 *   401491:	e8 fd fd ff ff       	call   401293 <transmitter_branch>
 *   401496:	89 05 84 2b 00 00    	mov    %eax,0x2b84(%rip)        # 404020 <be_busy>
 *
 *     __asm__ volatile("mov $60, %%eax\n"
 *   40149c:	b8 3c 00 00 00       	mov    $0x3c,%eax
 *   4014a1:	31 ff                	xor    %edi,%edi
 *   4014a3:	0f 05                	syscall
 *   4014a5:	f4                   	hlt
 *                      "xor %%edi, %%edi\n"
 *                      "syscall\n"
 *                      "hlt\n"
 *                      :
 *                      :);
 * }
 *   4014a6:	90                   	nop
 *   4014a7:	c9                   	leave
 *   4014a8:	c3                   	ret
 *
 */
