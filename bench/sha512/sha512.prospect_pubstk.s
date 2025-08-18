	.text
	.file	"bench_sha512.c"
	.globl	OPENSSL_malloc                  # -- Begin function OPENSSL_malloc
	.p2align	4, 0x90
	.type	OPENSSL_malloc,@function
OPENSSL_malloc:                         # @OPENSSL_malloc
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rdi, %r14
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB0_4
# %bb.1:
	movq	%r14, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %rbx
	testq	%r14, %r14
	je	.LBB0_7
# %bb.2:
	testq	%rbx, %rbx
	je	.LBB0_3
	jmp	.LBB0_7
.LBB0_4:
	cmpq	$-9, %r14
	ja	.LBB0_3
# %bb.5:
	leaq	8(%r14), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB0_3
# %bb.6:
	movq	%rax, %rbx
	movq	%r14, (%rax)
	addq	$8, %rbx
	jmp	.LBB0_7
.LBB0_3:
	leaq	.L.str(%rip), %rcx
	xorl	%ebx, %ebx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
.LBB0_7:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end0:
	.size	OPENSSL_malloc, .Lfunc_end0-OPENSSL_malloc
                                        # -- End function
	.globl	OPENSSL_zalloc                  # -- Begin function OPENSSL_zalloc
	.p2align	4, 0x90
	.type	OPENSSL_zalloc,@function
OPENSSL_zalloc:                         # @OPENSSL_zalloc
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rdi, %r14
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB1_4
# %bb.1:
	movq	%r14, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %rbx
	testq	%r14, %r14
	je	.LBB1_9
# %bb.2:
	testq	%rbx, %rbx
	je	.LBB1_3
.LBB1_9:
	testq	%rbx, %rbx
	jne	.LBB1_7
# %bb.10:
	xorl	%ebx, %ebx
	jmp	.LBB1_11
.LBB1_4:
	cmpq	$-9, %r14
	ja	.LBB1_3
# %bb.5:
	leaq	8(%r14), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB1_3
# %bb.6:
	movq	%rax, %rbx
	movq	%r14, (%rax)
	addq	$8, %rbx
.LBB1_7:
	testq	%r14, %r14
	je	.LBB1_11
# %bb.8:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	jmp	.LBB1_11
.LBB1_3:
	leaq	.L.str(%rip), %rcx
	xorl	%ebx, %ebx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
.LBB1_11:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end1:
	.size	OPENSSL_zalloc, .Lfunc_end1-OPENSSL_zalloc
                                        # -- End function
	.globl	OPENSSL_calloc                  # -- Begin function OPENSSL_calloc
	.p2align	4, 0x90
	.type	OPENSSL_calloc,@function
OPENSSL_calloc:                         # @OPENSSL_calloc
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %r14
	testq	%rsi, %rsi
	je	.LBB2_3
# %bb.1:
	movq	%r14, %rax
	mulq	%rdi
	jno	.LBB2_3
# %bb.2:
	leaq	.L.str(%rip), %rcx
	xorl	%ebx, %ebx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$69, %edx
	movl	$267, %r8d                      # imm = 0x10B
	jmp	.LBB2_14
.LBB2_3:
	imulq	%rdi, %r14
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB2_8
# %bb.4:
	movq	%r14, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %rbx
	testq	%r14, %r14
	je	.LBB2_6
# %bb.5:
	testq	%rbx, %rbx
	je	.LBB2_13
.LBB2_6:
	testq	%rbx, %rbx
	jne	.LBB2_11
# %bb.7:
	xorl	%ebx, %ebx
	jmp	.LBB2_15
.LBB2_8:
	cmpq	$-9, %r14
	ja	.LBB2_13
# %bb.9:
	leaq	8(%r14), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB2_13
# %bb.10:
	movq	%rax, %rbx
	movq	%r14, (%rax)
	addq	$8, %rbx
.LBB2_11:
	testq	%r14, %r14
	je	.LBB2_15
# %bb.12:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	jmp	.LBB2_15
.LBB2_13:
	leaq	.L.str(%rip), %rcx
	xorl	%ebx, %ebx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
.LBB2_14:
	callq	ERR_put_error@PLT
.LBB2_15:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end2:
	.size	OPENSSL_calloc, .Lfunc_end2-OPENSSL_calloc
                                        # -- End function
	.globl	OPENSSL_free                    # -- Begin function OPENSSL_free
	.p2align	4, 0x90
	.type	OPENSSL_free,@function
OPENSSL_free:                           # @OPENSSL_free
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	testq	%rdi, %rdi
	je	.LBB3_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB3_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB3_8
.LBB3_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB3_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB3_5:
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB3_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB3_8
.LBB3_7:
	callq	free@PLT
.LBB3_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end3:
	.size	OPENSSL_free, .Lfunc_end3-OPENSSL_free
                                        # -- End function
	.globl	OPENSSL_cleanse                 # -- Begin function OPENSSL_cleanse
	.p2align	4, 0x90
	.type	OPENSSL_cleanse,@function
OPENSSL_cleanse:                        # @OPENSSL_cleanse
# %bb.0:
	testq	%rsi, %rsi
	je	.LBB4_2
# %bb.1:
	pushq	%rax
	movq	%rsi, %rdx
	xorl	%esi, %esi
	callq	memset@PLT
	addq	$8, %rsp
.LBB4_2:
	retq
.Lfunc_end4:
	.size	OPENSSL_cleanse, .Lfunc_end4-OPENSSL_cleanse
                                        # -- End function
	.globl	OPENSSL_realloc                 # -- Begin function OPENSSL_realloc
	.p2align	4, 0x90
	.type	OPENSSL_realloc,@function
OPENSSL_realloc:                        # @OPENSSL_realloc
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %r15
	testq	%rdi, %rdi
	je	.LBB5_1
# %bb.8:
	movq	%rdi, %r14
	cmpq	$0, OPENSSL_memory_get_size@GOTPCREL(%rip)
	je	.LBB5_10
# %bb.9:
	movq	%r14, %rdi
	callq	OPENSSL_memory_get_size@PLT
	movq	%rax, %r12
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	jne	.LBB5_12
.LBB5_16:
	cmpq	$-9, %r15
	ja	.LBB5_4
# %bb.17:
	leaq	8(%r15), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB5_4
# %bb.18:
	movq	%rax, %rbx
	movq	%r15, (%rax)
	addq	$8, %rbx
	jmp	.LBB5_19
.LBB5_1:
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB5_5
# %bb.2:
	movq	%r15, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %rbx
	testq	%r15, %r15
	je	.LBB5_26
# %bb.3:
	testq	%rbx, %rbx
	je	.LBB5_4
	jmp	.LBB5_26
.LBB5_10:
	movq	-8(%r14), %r12
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB5_16
.LBB5_12:
	movq	%r15, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %rbx
	testq	%r15, %r15
	je	.LBB5_14
# %bb.13:
	testq	%rbx, %rbx
	je	.LBB5_4
.LBB5_14:
	testq	%rbx, %rbx
	je	.LBB5_15
.LBB5_19:
	cmpq	%r15, %r12
	cmovbq	%r12, %r15
	movq	%rbx, %rdi
	movq	%r14, %rsi
	movq	%r15, %rdx
	callq	memcpy@PLT
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB5_21
# %bb.20:
	movq	%r14, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB5_26
.LBB5_5:
	cmpq	$-9, %r15
	ja	.LBB5_4
# %bb.6:
	leaq	8(%r15), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB5_4
# %bb.7:
	movq	%rax, %rbx
	movq	%r15, (%rax)
	addq	$8, %rbx
	jmp	.LBB5_26
.LBB5_4:
	leaq	.L.str(%rip), %rcx
	xorl	%ebx, %ebx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
.LBB5_26:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.LBB5_21:
	movq	-8(%r14), %r15
	addq	$-8, %r14
	addq	$8, %r15
	je	.LBB5_23
# %bb.22:
	movq	%r14, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
.LBB5_23:
	movq	%r14, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB5_25
# %bb.24:
	movq	%r15, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB5_26
.LBB5_15:
	xorl	%ebx, %ebx
	jmp	.LBB5_26
.LBB5_25:
	callq	free@PLT
	jmp	.LBB5_26
.Lfunc_end5:
	.size	OPENSSL_realloc, .Lfunc_end5-OPENSSL_realloc
                                        # -- End function
	.globl	OPENSSL_clear_free              # -- Begin function OPENSSL_clear_free
	.p2align	4, 0x90
	.type	OPENSSL_clear_free,@function
OPENSSL_clear_free:                     # @OPENSSL_clear_free
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	testq	%rdi, %rdi
	je	.LBB6_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB6_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB6_8
.LBB6_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB6_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB6_5:
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB6_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB6_8
.LBB6_7:
	callq	free@PLT
.LBB6_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end6:
	.size	OPENSSL_clear_free, .Lfunc_end6-OPENSSL_clear_free
                                        # -- End function
	.globl	CRYPTO_secure_malloc_init       # -- Begin function CRYPTO_secure_malloc_init
	.p2align	4, 0x90
	.type	CRYPTO_secure_malloc_init,@function
CRYPTO_secure_malloc_init:              # @CRYPTO_secure_malloc_init
# %bb.0:
	xorl	%eax, %eax
	retq
.Lfunc_end7:
	.size	CRYPTO_secure_malloc_init, .Lfunc_end7-CRYPTO_secure_malloc_init
                                        # -- End function
	.globl	CRYPTO_secure_malloc_initialized # -- Begin function CRYPTO_secure_malloc_initialized
	.p2align	4, 0x90
	.type	CRYPTO_secure_malloc_initialized,@function
CRYPTO_secure_malloc_initialized:       # @CRYPTO_secure_malloc_initialized
# %bb.0:
	xorl	%eax, %eax
	retq
.Lfunc_end8:
	.size	CRYPTO_secure_malloc_initialized, .Lfunc_end8-CRYPTO_secure_malloc_initialized
                                        # -- End function
	.globl	CRYPTO_secure_used              # -- Begin function CRYPTO_secure_used
	.p2align	4, 0x90
	.type	CRYPTO_secure_used,@function
CRYPTO_secure_used:                     # @CRYPTO_secure_used
# %bb.0:
	xorl	%eax, %eax
	retq
.Lfunc_end9:
	.size	CRYPTO_secure_used, .Lfunc_end9-CRYPTO_secure_used
                                        # -- End function
	.globl	OPENSSL_secure_malloc           # -- Begin function OPENSSL_secure_malloc
	.p2align	4, 0x90
	.type	OPENSSL_secure_malloc,@function
OPENSSL_secure_malloc:                  # @OPENSSL_secure_malloc
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rdi, %r14
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB10_4
# %bb.1:
	movq	%r14, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %rbx
	testq	%r14, %r14
	je	.LBB10_7
# %bb.2:
	testq	%rbx, %rbx
	je	.LBB10_3
	jmp	.LBB10_7
.LBB10_4:
	cmpq	$-9, %r14
	ja	.LBB10_3
# %bb.5:
	leaq	8(%r14), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB10_3
# %bb.6:
	movq	%rax, %rbx
	movq	%r14, (%rax)
	addq	$8, %rbx
	jmp	.LBB10_7
.LBB10_3:
	leaq	.L.str(%rip), %rcx
	xorl	%ebx, %ebx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
.LBB10_7:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end10:
	.size	OPENSSL_secure_malloc, .Lfunc_end10-OPENSSL_secure_malloc
                                        # -- End function
	.globl	OPENSSL_secure_clear_free       # -- Begin function OPENSSL_secure_clear_free
	.p2align	4, 0x90
	.type	OPENSSL_secure_clear_free,@function
OPENSSL_secure_clear_free:              # @OPENSSL_secure_clear_free
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	testq	%rdi, %rdi
	je	.LBB11_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB11_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB11_8
.LBB11_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB11_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB11_5:
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB11_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB11_8
.LBB11_7:
	callq	free@PLT
.LBB11_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end11:
	.size	OPENSSL_secure_clear_free, .Lfunc_end11-OPENSSL_secure_clear_free
                                        # -- End function
	.globl	CRYPTO_memcmp                   # -- Begin function CRYPTO_memcmp
	.p2align	4, 0x90
	.type	CRYPTO_memcmp,@function
CRYPTO_memcmp:                          # @CRYPTO_memcmp
# %bb.0:
	testq	%rdx, %rdx
	je	.LBB12_1
# %bb.2:
	cmpq	$8, %rdx
	jae	.LBB12_4
# %bb.3:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	.LBB12_13
.LBB12_1:
	xorl	%eax, %eax
	retq
.LBB12_4:
	cmpq	$32, %rdx
	jae	.LBB12_6
# %bb.5:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	.LBB12_10
.LBB12_6:
	movq	%rdx, %rax
	andq	$-32, %rax
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	.p2align	4, 0x90
.LBB12_7:                               # =>This Inner Loop Header: Depth=1
	movdqu	(%rdi,%rcx), %xmm2
	movdqu	16(%rdi,%rcx), %xmm3
	movdqu	(%rsi,%rcx), %xmm4
	pxor	%xmm2, %xmm4
	por	%xmm4, %xmm0
	movdqu	16(%rsi,%rcx), %xmm2
	pxor	%xmm3, %xmm2
	por	%xmm2, %xmm1
	addq	$32, %rcx
	cmpq	%rcx, %rax
	jne	.LBB12_7
# %bb.8:
	por	%xmm0, %xmm1
	pshufd	$238, %xmm1, %xmm0              # xmm0 = xmm1[2,3,2,3]
	por	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1               # xmm1 = xmm0[1,1,1,1]
	por	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	por	%xmm0, %xmm1
	movd	%xmm1, %ecx
	cmpq	%rdx, %rax
	je	.LBB12_14
# %bb.9:
	testb	$24, %dl
	je	.LBB12_13
.LBB12_10:
	movq	%rax, %r8
	movq	%rdx, %rax
	andq	$-8, %rax
	movzbl	%cl, %ecx
	movd	%ecx, %xmm0
	.p2align	4, 0x90
.LBB12_11:                              # =>This Inner Loop Header: Depth=1
	movq	(%rsi,%r8), %rcx
	xorq	(%rdi,%r8), %rcx
	movq	%rcx, %xmm1
	por	%xmm1, %xmm0
	addq	$8, %r8
	cmpq	%r8, %rax
	jne	.LBB12_11
# %bb.12:
	pshufd	$85, %xmm0, %xmm1               # xmm1 = xmm0[1,1,1,1]
	por	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	por	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	por	%xmm0, %xmm1
	movd	%xmm1, %ecx
	cmpq	%rdx, %rax
	je	.LBB12_14
	.p2align	4, 0x90
.LBB12_13:                              # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi,%rax), %r8d
	xorb	(%rdi,%rax), %r8b
	orb	%r8b, %cl
	incq	%rax
	cmpq	%rax, %rdx
	jne	.LBB12_13
.LBB12_14:
	movzbl	%cl, %eax
	retq
.Lfunc_end12:
	.size	CRYPTO_memcmp, .Lfunc_end12-CRYPTO_memcmp
                                        # -- End function
	.globl	OPENSSL_hash32                  # -- Begin function OPENSSL_hash32
	.p2align	4, 0x90
	.type	OPENSSL_hash32,@function
OPENSSL_hash32:                         # @OPENSSL_hash32
# %bb.0:
	testq	%rsi, %rsi
	je	.LBB13_1
# %bb.2:
	movl	%esi, %ecx
	andl	$3, %ecx
	cmpq	$4, %rsi
	jae	.LBB13_8
# %bb.3:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%edx, %edx
	jmp	.LBB13_4
.LBB13_1:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	retq
.LBB13_8:
	andq	$-4, %rsi
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB13_9:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rdi,%rdx), %r8d
	xorl	%eax, %r8d
	imull	$16777619, %r8d, %eax           # imm = 0x1000193
	movzbl	1(%rdi,%rdx), %r8d
	xorl	%eax, %r8d
	imull	$16777619, %r8d, %eax           # imm = 0x1000193
	movzbl	2(%rdi,%rdx), %r8d
	xorl	%eax, %r8d
	imull	$16777619, %r8d, %eax           # imm = 0x1000193
	movzbl	3(%rdi,%rdx), %r8d
	xorl	%eax, %r8d
	imull	$16777619, %r8d, %eax           # imm = 0x1000193
	addq	$4, %rdx
	cmpq	%rdx, %rsi
	jne	.LBB13_9
.LBB13_4:
	testq	%rcx, %rcx
	je	.LBB13_7
# %bb.5:                                # %.preheader
	addq	%rdx, %rdi
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB13_6:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rdi,%rdx), %esi
	xorl	%eax, %esi
	imull	$16777619, %esi, %eax           # imm = 0x1000193
	incq	%rdx
	cmpq	%rdx, %rcx
	jne	.LBB13_6
.LBB13_7:
	retq
.Lfunc_end13:
	.size	OPENSSL_hash32, .Lfunc_end13-OPENSSL_hash32
                                        # -- End function
	.globl	OPENSSL_strhash                 # -- Begin function OPENSSL_strhash
	.p2align	4, 0x90
	.type	OPENSSL_strhash,@function
OPENSSL_strhash:                        # @OPENSSL_strhash
# %bb.0:
	pushq	%rbx
	movq	%rdi, %rbx
	callq	strlen@PLT
	testq	%rax, %rax
	je	.LBB14_1
# %bb.2:
	movq	%rax, %rcx
	movl	%ecx, %edx
	andl	$3, %edx
	cmpq	$4, %rax
	jae	.LBB14_4
# %bb.3:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%esi, %esi
	jmp	.LBB14_6
.LBB14_1:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	popq	%rbx
	retq
.LBB14_4:
	andq	$-4, %rcx
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB14_5:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rbx,%rsi), %edi
	xorl	%eax, %edi
	imull	$16777619, %edi, %eax           # imm = 0x1000193
	movzbl	1(%rbx,%rsi), %edi
	xorl	%eax, %edi
	imull	$16777619, %edi, %eax           # imm = 0x1000193
	movzbl	2(%rbx,%rsi), %edi
	xorl	%eax, %edi
	imull	$16777619, %edi, %eax           # imm = 0x1000193
	movzbl	3(%rbx,%rsi), %edi
	xorl	%eax, %edi
	imull	$16777619, %edi, %eax           # imm = 0x1000193
	addq	$4, %rsi
	cmpq	%rsi, %rcx
	jne	.LBB14_5
.LBB14_6:
	testq	%rdx, %rdx
	je	.LBB14_9
# %bb.7:                                # %.preheader
	addq	%rsi, %rbx
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB14_8:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rbx,%rcx), %esi
	xorl	%eax, %esi
	imull	$16777619, %esi, %eax           # imm = 0x1000193
	incq	%rcx
	cmpq	%rcx, %rdx
	jne	.LBB14_8
.LBB14_9:
	popq	%rbx
	retq
.Lfunc_end14:
	.size	OPENSSL_strhash, .Lfunc_end14-OPENSSL_strhash
                                        # -- End function
	.globl	OPENSSL_strnlen                 # -- Begin function OPENSSL_strnlen
	.p2align	4, 0x90
	.type	OPENSSL_strnlen,@function
OPENSSL_strnlen:                        # @OPENSSL_strnlen
# %bb.0:
	movq	%rsi, %rax
	xorl	%ecx, %ecx
	testq	%rsi, %rsi
	je	.LBB15_4
	.p2align	4, 0x90
.LBB15_1:                               # =>This Inner Loop Header: Depth=1
	cmpb	$0, (%rdi,%rcx)
	je	.LBB15_4
# %bb.2:                                #   in Loop: Header=BB15_1 Depth=1
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB15_1
# %bb.3:
	movq	%rax, %rcx
.LBB15_4:
	cmpq	%rax, %rcx
	cmovbq	%rcx, %rax
	retq
.Lfunc_end15:
	.size	OPENSSL_strnlen, .Lfunc_end15-OPENSSL_strnlen
                                        # -- End function
	.globl	OPENSSL_strdup                  # -- Begin function OPENSSL_strdup
	.p2align	4, 0x90
	.type	OPENSSL_strdup,@function
OPENSSL_strdup:                         # @OPENSSL_strdup
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testq	%rdi, %rdi
	je	.LBB16_3
# %bb.1:
	movq	%rdi, %rbx
	callq	strlen@PLT
	movq	%rax, %r15
	incq	%r15
	jne	.LBB16_4
.LBB16_3:
	xorl	%r14d, %r14d
.LBB16_11:
	movq	%r14, %rax
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.LBB16_4:
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB16_6
# %bb.5:
	movq	%r15, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	jne	.LBB16_9
	jmp	.LBB16_10
.LBB16_6:
	cmpq	$-9, %r15
	ja	.LBB16_10
# %bb.7:
	addq	$9, %rax
	movq	%rax, %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB16_10
# %bb.8:
	movq	%rax, %r14
	movq	%r15, (%rax)
	addq	$8, %r14
.LBB16_9:
	movq	%r14, %rdi
	movq	%rbx, %rsi
	movq	%r15, %rdx
	callq	memcpy@PLT
	jmp	.LBB16_11
.LBB16_10:
	leaq	.L.str(%rip), %rcx
	xorl	%r14d, %r14d
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
	jmp	.LBB16_11
.Lfunc_end16:
	.size	OPENSSL_strdup, .Lfunc_end16-OPENSSL_strdup
                                        # -- End function
	.globl	OPENSSL_memdup                  # -- Begin function OPENSSL_memdup
	.p2align	4, 0x90
	.type	OPENSSL_memdup,@function
OPENSSL_memdup:                         # @OPENSSL_memdup
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	testq	%rsi, %rsi
	je	.LBB17_1
# %bb.2:
	movq	%rsi, %rbx
	movq	%rdi, %r15
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB17_5
# %bb.3:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	jne	.LBB17_8
	jmp	.LBB17_4
.LBB17_1:
	xorl	%r14d, %r14d
	jmp	.LBB17_9
.LBB17_5:
	cmpq	$-9, %rbx
	ja	.LBB17_4
# %bb.6:
	leaq	8(%rbx), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB17_4
# %bb.7:
	movq	%rax, %r14
	movq	%rbx, (%rax)
	addq	$8, %r14
.LBB17_8:
	movq	%r14, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	jmp	.LBB17_9
.LBB17_4:
	leaq	.L.str(%rip), %rcx
	xorl	%r14d, %r14d
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
.LBB17_9:
	movq	%r14, %rax
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end17:
	.size	OPENSSL_memdup, .Lfunc_end17-OPENSSL_memdup
                                        # -- End function
	.globl	OPENSSL_isalpha                 # -- Begin function OPENSSL_isalpha
	.p2align	4, 0x90
	.type	OPENSSL_isalpha,@function
OPENSSL_isalpha:                        # @OPENSSL_isalpha
# %bb.0:
	andl	$-33, %edi
	addl	$-65, %edi
	xorl	%eax, %eax
	cmpl	$26, %edi
	setb	%al
	retq
.Lfunc_end18:
	.size	OPENSSL_isalpha, .Lfunc_end18-OPENSSL_isalpha
                                        # -- End function
	.globl	OPENSSL_isdigit                 # -- Begin function OPENSSL_isdigit
	.p2align	4, 0x90
	.type	OPENSSL_isdigit,@function
OPENSSL_isdigit:                        # @OPENSSL_isdigit
# %bb.0:
	addl	$-48, %edi
	xorl	%eax, %eax
	cmpl	$10, %edi
	setb	%al
	retq
.Lfunc_end19:
	.size	OPENSSL_isdigit, .Lfunc_end19-OPENSSL_isdigit
                                        # -- End function
	.globl	OPENSSL_isxdigit                # -- Begin function OPENSSL_isxdigit
	.p2align	4, 0x90
	.type	OPENSSL_isxdigit,@function
OPENSSL_isxdigit:                       # @OPENSSL_isxdigit
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	leal	-48(%rdi), %eax
	cmpl	$10, %eax
	setb	%al
	andl	$-33, %edi
	addl	$-65, %edi
	cmpl	$6, %edi
	setb	%cl
	orb	%al, %cl
	movzbl	%cl, %eax
	retq
.Lfunc_end20:
	.size	OPENSSL_isxdigit, .Lfunc_end20-OPENSSL_isxdigit
                                        # -- End function
	.globl	OPENSSL_fromxdigit              # -- Begin function OPENSSL_fromxdigit
	.p2align	4, 0x90
	.type	OPENSSL_fromxdigit,@function
OPENSSL_fromxdigit:                     # @OPENSSL_fromxdigit
# %bb.0:
                                        # kill: def $esi killed $esi def $rsi
	leal	-58(%rsi), %eax
	movb	$-48, %cl
	cmpl	$-11, %eax
	ja	.LBB21_3
# %bb.1:
	leal	-97(%rsi), %eax
	movb	$-87, %cl
	cmpl	$6, %eax
	jb	.LBB21_3
# %bb.2:
	leal	-65(%rsi), %edx
	xorl	%eax, %eax
	movb	$-55, %cl
	cmpl	$5, %edx
	ja	.LBB21_4
.LBB21_3:
	addb	%cl, %sil
	movb	%sil, (%rdi)
	movl	$1, %eax
.LBB21_4:
	retq
.Lfunc_end21:
	.size	OPENSSL_fromxdigit, .Lfunc_end21-OPENSSL_fromxdigit
                                        # -- End function
	.globl	OPENSSL_isalnum                 # -- Begin function OPENSSL_isalnum
	.p2align	4, 0x90
	.type	OPENSSL_isalnum,@function
OPENSSL_isalnum:                        # @OPENSSL_isalnum
# %bb.0:
	movl	%edi, %eax
	andl	$-33, %eax
	addl	$-65, %eax
	cmpl	$26, %eax
	setb	%al
	addl	$-48, %edi
	cmpl	$10, %edi
	setb	%cl
	orb	%al, %cl
	movzbl	%cl, %eax
	retq
.Lfunc_end22:
	.size	OPENSSL_isalnum, .Lfunc_end22-OPENSSL_isalnum
                                        # -- End function
	.globl	OPENSSL_tolower                 # -- Begin function OPENSSL_tolower
	.p2align	4, 0x90
	.type	OPENSSL_tolower,@function
OPENSSL_tolower:                        # @OPENSSL_tolower
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	leal	-65(%rdi), %ecx
	leal	32(%rdi), %eax
	cmpl	$26, %ecx
	cmovael	%edi, %eax
	retq
.Lfunc_end23:
	.size	OPENSSL_tolower, .Lfunc_end23-OPENSSL_tolower
                                        # -- End function
	.globl	OPENSSL_isspace                 # -- Begin function OPENSSL_isspace
	.p2align	4, 0x90
	.type	OPENSSL_isspace,@function
OPENSSL_isspace:                        # @OPENSSL_isspace
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	leal	-9(%rdi), %eax
	cmpl	$5, %eax
	setb	%al
	cmpl	$32, %edi
	sete	%cl
	orb	%al, %cl
	movzbl	%cl, %eax
	retq
.Lfunc_end24:
	.size	OPENSSL_isspace, .Lfunc_end24-OPENSSL_isspace
                                        # -- End function
	.globl	OPENSSL_strcasecmp              # -- Begin function OPENSSL_strcasecmp
	.p2align	4, 0x90
	.type	OPENSSL_strcasecmp,@function
OPENSSL_strcasecmp:                     # @OPENSSL_strcasecmp
# %bb.0:
	movsbl	(%rdi), %eax
	leal	-65(%rax), %edx
	leal	32(%rax), %ecx
	cmpl	$26, %edx
	cmovael	%eax, %ecx
	movsbl	(%rsi), %eax
	leal	-65(%rax), %edx
	leal	32(%rax), %r8d
	cmpl	$26, %edx
	cmovael	%eax, %r8d
	movl	$-1, %eax
	cmpl	%r8d, %ecx
	jl	.LBB25_7
# %bb.1:                                # %.preheader
	movl	$1, %edx
	.p2align	4, 0x90
.LBB25_3:                               # =>This Inner Loop Header: Depth=1
	cmpl	%r8d, %ecx
	jg	.LBB25_4
# %bb.5:                                #   in Loop: Header=BB25_3 Depth=1
	testl	%ecx, %ecx
	je	.LBB25_6
# %bb.2:                                #   in Loop: Header=BB25_3 Depth=1
	movsbl	(%rdi,%rdx), %r8d
	leal	-65(%r8), %r9d
	leal	32(%r8), %ecx
	cmpl	$26, %r9d
	cmovael	%r8d, %ecx
	movsbl	(%rsi,%rdx), %r9d
	leal	-65(%r9), %r10d
	leal	32(%r9), %r8d
	cmpl	$26, %r10d
	cmovael	%r9d, %r8d
	incq	%rdx
	cmpl	%r8d, %ecx
	jge	.LBB25_3
.LBB25_7:
	retq
.LBB25_4:
	movl	$1, %eax
	retq
.LBB25_6:
	xorl	%eax, %eax
	retq
.Lfunc_end25:
	.size	OPENSSL_strcasecmp, .Lfunc_end25-OPENSSL_strcasecmp
                                        # -- End function
	.globl	OPENSSL_strncasecmp             # -- Begin function OPENSSL_strncasecmp
	.p2align	4, 0x90
	.type	OPENSSL_strncasecmp,@function
OPENSSL_strncasecmp:                    # @OPENSSL_strncasecmp
# %bb.0:
	testq	%rdx, %rdx
	je	.LBB26_1
# %bb.2:                                # %.preheader
	decq	%rdx
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB26_3:                               # =>This Inner Loop Header: Depth=1
	movsbl	(%rdi,%rcx), %eax
	leal	-65(%rax), %r9d
	leal	32(%rax), %r8d
	cmpl	$26, %r9d
	cmovael	%eax, %r8d
	movsbl	(%rsi,%rcx), %eax
	leal	-65(%rax), %r9d
	leal	32(%rax), %r10d
	cmpl	$26, %r9d
	cmovael	%eax, %r10d
	cmpl	%r10d, %r8d
	jl	.LBB26_4
# %bb.5:                                #   in Loop: Header=BB26_3 Depth=1
	jg	.LBB26_6
# %bb.7:                                #   in Loop: Header=BB26_3 Depth=1
	xorl	%eax, %eax
	testl	%r8d, %r8d
	je	.LBB26_9
# %bb.8:                                #   in Loop: Header=BB26_3 Depth=1
	leaq	1(%rcx), %r8
	cmpq	%rcx, %rdx
	movq	%r8, %rcx
	jne	.LBB26_3
.LBB26_9:
	retq
.LBB26_1:
	xorl	%eax, %eax
	retq
.LBB26_4:
	movl	$-1, %eax
	retq
.LBB26_6:
	movl	$1, %eax
	retq
.Lfunc_end26:
	.size	OPENSSL_strncasecmp, .Lfunc_end26-OPENSSL_strncasecmp
                                        # -- End function
	.globl	BIO_snprintf                    # -- Begin function BIO_snprintf
	.p2align	4, 0x90
	.type	BIO_snprintf,@function
BIO_snprintf:                           # @BIO_snprintf
# %bb.0:
	subq	$216, %rsp
	movq	%rcx, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	%r9, 72(%rsp)
	testb	%al, %al
	je	.LBB27_2
# %bb.1:
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.LBB27_2:
	leaq	32(%rsp), %rax
	movq	%rax, 16(%rsp)
	leaq	224(%rsp), %rax
	movq	%rax, 8(%rsp)
	movabsq	$206158430232, %rax             # imm = 0x3000000018
	movq	%rax, (%rsp)
	movq	%rsp, %rcx
	callq	vsnprintf@PLT
	addq	$216, %rsp
	retq
.Lfunc_end27:
	.size	BIO_snprintf, .Lfunc_end27-BIO_snprintf
                                        # -- End function
	.globl	BIO_vsnprintf                   # -- Begin function BIO_vsnprintf
	.p2align	4, 0x90
	.type	BIO_vsnprintf,@function
BIO_vsnprintf:                          # @BIO_vsnprintf
# %bb.0:
	pushq	%rax
	callq	vsnprintf@PLT
	popq	%rcx
	retq
.Lfunc_end28:
	.size	BIO_vsnprintf, .Lfunc_end28-BIO_vsnprintf
                                        # -- End function
	.globl	OPENSSL_vasprintf_internal      # -- Begin function OPENSSL_vasprintf_internal
	.p2align	4, 0x90
	.type	OPENSSL_vasprintf_internal,@function
OPENSSL_vasprintf_internal:             # @OPENSSL_vasprintf_internal
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$40, %rsp
	movq	%rdx, %r15
	movq	%rsi, %r12
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	testl	%ecx, %ecx
	leaq	OPENSSL_malloc(%rip), %rax
	cmovneq	malloc@GOTPCREL(%rip), %rax
	leaq	OPENSSL_free(%rip), %rbx
	cmovneq	free@GOTPCREL(%rip), %rbx
	leaq	OPENSSL_realloc(%rip), %rbp
	cmovneq	realloc@GOTPCREL(%rip), %rbp
	movl	$64, %edi
	callq	*%rax
	testq	%rax, %rax
	je	.LBB29_1
# %bb.3:
	movq	%rax, %r14
	movq	16(%r15), %rax
	movq	%rax, 32(%rsp)
	movups	(%r15), %xmm0
	movaps	%xmm0, 16(%rsp)
	movl	$64, %r13d
	leaq	16(%rsp), %rcx
	movl	$64, %esi
	movq	%r14, %rdi
	movq	%r12, %rdx
	callq	vsnprintf@PLT
	testl	%eax, %eax
	js	.LBB29_2
# %bb.4:
	cmpl	$64, %eax
	jb	.LBB29_7
# %bb.5:
	movl	%eax, %r13d
	incq	%r13
	movq	%r14, %rdi
	movq	%r13, %rsi
	callq	*%rbp
	testq	%rax, %rax
	je	.LBB29_2
# %bb.6:
	movq	%rax, %rbp
	movq	%rax, %rdi
	movq	%r13, %rsi
	movq	%r12, %rdx
	movq	%r15, %rcx
	callq	vsnprintf@PLT
	movq	%rbp, %r14
.LBB29_7:
	testl	%eax, %eax
	js	.LBB29_2
# %bb.8:
	movl	%eax, %ecx
	cmpq	%rcx, %r13
	jbe	.LBB29_2
# %bb.9:
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	%r14, (%rcx)
	jmp	.LBB29_10
.LBB29_1:
	xorl	%r14d, %r14d
.LBB29_2:
	movq	%r14, %rdi
	callq	*%rbx
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	$0, (%rax)
	callq	__errno_location@PLT
	movl	$12, (%rax)
	movl	$-1, %eax
.LBB29_10:
	addq	$40, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end29:
	.size	OPENSSL_vasprintf_internal, .Lfunc_end29-OPENSSL_vasprintf_internal
                                        # -- End function
	.globl	OPENSSL_vasprintf               # -- Begin function OPENSSL_vasprintf
	.p2align	4, 0x90
	.type	OPENSSL_vasprintf,@function
OPENSSL_vasprintf:                      # @OPENSSL_vasprintf
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$24, %rsp
	movq	%rdx, %r15
	movq	%rsi, %r12
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB30_3
# %bb.1:
	movl	$64, %edi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	jne	.LBB30_5
	jmp	.LBB30_2
.LBB30_3:
	movl	$72, %edi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB30_2
# %bb.4:
	movq	%rax, %r14
	movq	$64, (%rax)
	addq	$8, %r14
.LBB30_5:
	movq	16(%r15), %rax
	movq	%rax, 16(%rsp)
	movups	(%r15), %xmm0
	movaps	%xmm0, (%rsp)
	movl	$64, %r13d
	movq	%rsp, %rcx
	movl	$64, %esi
	movq	%r14, %rdi
	movq	%r12, %rdx
	callq	vsnprintf@PLT
	testl	%eax, %eax
	js	.LBB30_12
# %bb.6:
	cmpl	$64, %eax
	jb	.LBB30_9
# %bb.7:
	movl	%eax, %r13d
	incq	%r13
	movq	%r14, %rdi
	movq	%r13, %rsi
	callq	OPENSSL_realloc
	testq	%rax, %rax
	je	.LBB30_12
# %bb.8:
	movq	%rax, %rbp
	movq	%rax, %rdi
	movq	%r13, %rsi
	movq	%r12, %rdx
	movq	%r15, %rcx
	callq	vsnprintf@PLT
	movq	%rbp, %r14
.LBB30_9:
	testl	%eax, %eax
	js	.LBB30_12
# %bb.10:
	movl	%eax, %ecx
	cmpq	%rcx, %r13
	jbe	.LBB30_12
# %bb.11:
	movq	%r14, (%rbx)
	jmp	.LBB30_20
.LBB30_12:
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB30_14
# %bb.13:
	movq	%r14, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB30_19
.LBB30_2:
	leaq	.L.str(%rip), %rcx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
	jmp	.LBB30_19
.LBB30_14:
	movq	-8(%r14), %r15
	addq	$-8, %r14
	addq	$8, %r15
	je	.LBB30_16
# %bb.15:
	movq	%r14, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
.LBB30_16:
	movq	%r14, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB30_18
# %bb.17:
	movq	%r15, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB30_19
.LBB30_18:
	callq	free@PLT
.LBB30_19:
	movq	$0, (%rbx)
	callq	__errno_location@PLT
	movl	$12, (%rax)
	movl	$-1, %eax
.LBB30_20:
	addq	$24, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end30:
	.size	OPENSSL_vasprintf, .Lfunc_end30-OPENSSL_vasprintf
                                        # -- End function
	.globl	OPENSSL_asprintf                # -- Begin function OPENSSL_asprintf
	.p2align	4, 0x90
	.type	OPENSSL_asprintf,@function
OPENSSL_asprintf:                       # @OPENSSL_asprintf
# %bb.0:
	subq	$216, %rsp
	movq	%rdx, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	%r9, 72(%rsp)
	testb	%al, %al
	je	.LBB31_2
# %bb.1:
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.LBB31_2:
	leaq	32(%rsp), %rax
	movq	%rax, 16(%rsp)
	leaq	224(%rsp), %rax
	movq	%rax, 8(%rsp)
	movabsq	$206158430224, %rax             # imm = 0x3000000010
	movq	%rax, (%rsp)
	movq	%rsp, %rdx
	callq	OPENSSL_vasprintf
	addq	$216, %rsp
	retq
.Lfunc_end31:
	.size	OPENSSL_asprintf, .Lfunc_end31-OPENSSL_asprintf
                                        # -- End function
	.globl	OPENSSL_strndup                 # -- Begin function OPENSSL_strndup
	.p2align	4, 0x90
	.type	OPENSSL_strndup,@function
OPENSSL_strndup:                        # @OPENSSL_strndup
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %rbx
	movq	%rdi, %r14
	xorl	%eax, %eax
	testq	%rsi, %rsi
	je	.LBB32_4
	.p2align	4, 0x90
.LBB32_1:                               # =>This Inner Loop Header: Depth=1
	cmpb	$0, (%r14,%rax)
	je	.LBB32_4
# %bb.2:                                #   in Loop: Header=BB32_1 Depth=1
	incq	%rax
	cmpq	%rax, %rbx
	jne	.LBB32_1
# %bb.3:
	movq	%rbx, %rax
.LBB32_4:
	cmpq	%rbx, %rax
	cmovbq	%rax, %rbx
	cmpq	$-1, %rbx
	je	.LBB32_10
# %bb.5:
	leaq	1(%rbx), %r12
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB32_11
# %bb.6:
	movq	%r12, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %r15
	testq	%rax, %rax
	je	.LBB32_14
# %bb.7:
	testq	%rbx, %rbx
	je	.LBB32_9
.LBB32_8:
	movq	%r15, %rdi
	movq	%r14, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB32_9:
	movb	$0, (%r15,%rbx)
	jmp	.LBB32_16
.LBB32_10:
	leaq	.L.str(%rip), %rcx
	xorl	%r15d, %r15d
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$560, %r8d                      # imm = 0x230
	jmp	.LBB32_15
.LBB32_11:
	cmpq	$-10, %rbx
	ja	.LBB32_14
# %bb.12:
	leaq	9(%rbx), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB32_14
# %bb.13:
	movq	%rax, %r15
	movq	%r12, (%rax)
	addq	$8, %r15
	testq	%rbx, %rbx
	jne	.LBB32_8
	jmp	.LBB32_9
.LBB32_14:
	leaq	.L.str(%rip), %rcx
	xorl	%r15d, %r15d
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
.LBB32_15:
	callq	ERR_put_error@PLT
.LBB32_16:
	movq	%r15, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end32:
	.size	OPENSSL_strndup, .Lfunc_end32-OPENSSL_strndup
                                        # -- End function
	.globl	OPENSSL_strlcpy                 # -- Begin function OPENSSL_strlcpy
	.p2align	4, 0x90
	.type	OPENSSL_strlcpy,@function
OPENSSL_strlcpy:                        # @OPENSSL_strlcpy
# %bb.0:
	pushq	%rbx
	movq	%rdx, %rbx
	cmpq	$2, %rdx
	jb	.LBB33_8
# %bb.1:
	decq	%rbx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB33_2:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi,%rax), %ecx
	testb	%cl, %cl
	je	.LBB33_5
# %bb.3:                                #   in Loop: Header=BB33_2 Depth=1
	movb	%cl, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rbx
	jne	.LBB33_2
# %bb.4:                                # %.loopexitsplit
	addq	%rax, %rsi
	addq	%rax, %rdi
	jmp	.LBB33_6
.LBB33_8:
	testq	%rbx, %rbx
	movl	$0, %ebx
	jne	.LBB33_6
	jmp	.LBB33_7
.LBB33_5:                               # %..loopexit_crit_edge
	addq	%rax, %rsi
	addq	%rax, %rdi
	movq	%rax, %rbx
.LBB33_6:
	movb	$0, (%rdi)
.LBB33_7:
	movq	%rsi, %rdi
	callq	strlen@PLT
	addq	%rbx, %rax
	popq	%rbx
	retq
.Lfunc_end33:
	.size	OPENSSL_strlcpy, .Lfunc_end33-OPENSSL_strlcpy
                                        # -- End function
	.globl	OPENSSL_strlcat                 # -- Begin function OPENSSL_strlcat
	.p2align	4, 0x90
	.type	OPENSSL_strlcat,@function
OPENSSL_strlcat:                        # @OPENSSL_strlcat
# %bb.0:
	pushq	%rbx
	testq	%rdx, %rdx
	je	.LBB34_1
# %bb.2:                                # %.preheader
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	.p2align	4, 0x90
.LBB34_3:                               # =>This Inner Loop Header: Depth=1
	cmpb	$0, (%rdi,%rbx)
	je	.LBB34_6
# %bb.4:                                #   in Loop: Header=BB34_3 Depth=1
	incq	%rbx
	cmpq	%rbx, %rdx
	jne	.LBB34_3
# %bb.5:
	movq	%rdx, %rbx
	jmp	.LBB34_14
.LBB34_1:
	xorl	%ebx, %ebx
	xorl	%eax, %eax
	jmp	.LBB34_14
.LBB34_6:
	movq	%rdx, %rax
	subq	%rbx, %rax
	cmpq	$2, %rax
	jb	.LBB34_7
# %bb.8:
	movq	%rbx, %rax
	notq	%rax
	addq	%rdx, %rax
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB34_9:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi,%rcx), %edx
	testb	%dl, %dl
	je	.LBB34_12
# %bb.10:                               #   in Loop: Header=BB34_9 Depth=1
	leaq	(%rdi,%rcx), %r8
	movb	%dl, (%r8,%rbx)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB34_9
# %bb.11:                               # %.loopexitsplit
	addq	%rcx, %rsi
	addq	%rbx, %rdi
	addq	%rcx, %rdi
	jmp	.LBB34_13
.LBB34_7:
	addq	%rbx, %rdi
	xorl	%eax, %eax
	jmp	.LBB34_13
.LBB34_12:                              # %..loopexit_crit_edge
	addq	%rcx, %rsi
	addq	%rbx, %rdi
	addq	%rcx, %rdi
	movq	%rcx, %rax
.LBB34_13:
	movb	$0, (%rdi)
.LBB34_14:
	addq	%rax, %rbx
	movq	%rsi, %rdi
	callq	strlen@PLT
	addq	%rbx, %rax
	popq	%rbx
	retq
.Lfunc_end34:
	.size	OPENSSL_strlcat, .Lfunc_end34-OPENSSL_strlcat
                                        # -- End function
	.globl	CRYPTO_malloc                   # -- Begin function CRYPTO_malloc
	.p2align	4, 0x90
	.type	CRYPTO_malloc,@function
CRYPTO_malloc:                          # @CRYPTO_malloc
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rdi, %r14
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB35_4
# %bb.1:
	movq	%r14, %rdi
	callq	OPENSSL_memory_alloc@PLT
	movq	%rax, %rbx
	testq	%r14, %r14
	je	.LBB35_7
# %bb.2:
	testq	%rbx, %rbx
	je	.LBB35_3
	jmp	.LBB35_7
.LBB35_4:
	cmpq	$-9, %r14
	ja	.LBB35_3
# %bb.5:
	leaq	8(%r14), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB35_3
# %bb.6:
	movq	%rax, %rbx
	movq	%r14, (%rax)
	addq	$8, %rbx
	jmp	.LBB35_7
.LBB35_3:
	leaq	.L.str(%rip), %rcx
	xorl	%ebx, %ebx
	movl	$14, %edi
	xorl	%esi, %esi
	movl	$65, %edx
	movl	$253, %r8d
	callq	ERR_put_error@PLT
.LBB35_7:
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end35:
	.size	CRYPTO_malloc, .Lfunc_end35-CRYPTO_malloc
                                        # -- End function
	.globl	CRYPTO_realloc                  # -- Begin function CRYPTO_realloc
	.p2align	4, 0x90
	.type	CRYPTO_realloc,@function
CRYPTO_realloc:                         # @CRYPTO_realloc
# %bb.0:
	pushq	%rax
	callq	OPENSSL_realloc
	popq	%rcx
	retq
.Lfunc_end36:
	.size	CRYPTO_realloc, .Lfunc_end36-CRYPTO_realloc
                                        # -- End function
	.globl	CRYPTO_free                     # -- Begin function CRYPTO_free
	.p2align	4, 0x90
	.type	CRYPTO_free,@function
CRYPTO_free:                            # @CRYPTO_free
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	testq	%rdi, %rdi
	je	.LBB37_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB37_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB37_8
.LBB37_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB37_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB37_5:
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB37_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB37_8
.LBB37_7:
	callq	free@PLT
.LBB37_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end37:
	.size	CRYPTO_free, .Lfunc_end37-CRYPTO_free
                                        # -- End function
	.globl	SHA384_Init                     # -- Begin function SHA384_Init
	.p2align	4, 0x90
	.type	SHA384_Init,@function
SHA384_Init:                            # @SHA384_Init
# %bb.0:
	movabsq	$-3766243637369397544, %rax     # imm = 0xCBBB9D5DC1059ED8
	movq	%rax, (%rdi)
	movabsq	$7105036623409894663, %rax      # imm = 0x629A292A367CD507
	movq	%rax, 8(%rdi)
	movabsq	$-7973340178411365097, %rax     # imm = 0x9159015A3070DD17
	movq	%rax, 16(%rdi)
	movabsq	$1526699215303891257, %rax      # imm = 0x152FECD8F70E5939
	movq	%rax, 24(%rdi)
	movabsq	$7436329637833083697, %rax      # imm = 0x67332667FFC00B31
	movq	%rax, 32(%rdi)
	movabsq	$-8163818279084223215, %rax     # imm = 0x8EB44A8768581511
	movq	%rax, 40(%rdi)
	movabsq	$-2662702644619276377, %rax     # imm = 0xDB0C2E0D64F98FA7
	movq	%rax, 48(%rdi)
	movabsq	$5167115440072839076, %rax      # imm = 0x47B5481DBEFA4FA4
	movq	%rax, 56(%rdi)
	movabsq	$206158430208, %rax             # imm = 0x3000000000
	movq	%rax, 208(%rdi)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 64(%rdi)
	movl	$1, %eax
	retq
.Lfunc_end38:
	.size	SHA384_Init, .Lfunc_end38-SHA384_Init
                                        # -- End function
	.globl	SHA512_Init                     # -- Begin function SHA512_Init
	.p2align	4, 0x90
	.type	SHA512_Init,@function
SHA512_Init:                            # @SHA512_Init
# %bb.0:
	movabsq	$7640891576956012808, %rax      # imm = 0x6A09E667F3BCC908
	movq	%rax, (%rdi)
	movabsq	$-4942790177534073029, %rax     # imm = 0xBB67AE8584CAA73B
	movq	%rax, 8(%rdi)
	movabsq	$4354685564936845355, %rax      # imm = 0x3C6EF372FE94F82B
	movq	%rax, 16(%rdi)
	movabsq	$-6534734903238641935, %rax     # imm = 0xA54FF53A5F1D36F1
	movq	%rax, 24(%rdi)
	movabsq	$5840696475078001361, %rax      # imm = 0x510E527FADE682D1
	movq	%rax, 32(%rdi)
	movabsq	$-7276294671716946913, %rax     # imm = 0x9B05688C2B3E6C1F
	movq	%rax, 40(%rdi)
	movabsq	$2270897969802886507, %rax      # imm = 0x1F83D9ABFB41BD6B
	movq	%rax, 48(%rdi)
	movabsq	$6620516959819538809, %rax      # imm = 0x5BE0CD19137E2179
	movq	%rax, 56(%rdi)
	movabsq	$274877906944, %rax             # imm = 0x4000000000
	movq	%rax, 208(%rdi)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 64(%rdi)
	movl	$1, %eax
	retq
.Lfunc_end39:
	.size	SHA512_Init, .Lfunc_end39-SHA512_Init
                                        # -- End function
	.globl	SHA512_256_Init                 # -- Begin function SHA512_256_Init
	.p2align	4, 0x90
	.type	SHA512_256_Init,@function
SHA512_256_Init:                        # @SHA512_256_Init
# %bb.0:
	movabsq	$2463787394917988140, %rax      # imm = 0x22312194FC2BF72C
	movq	%rax, (%rdi)
	movabsq	$-6965556091613846334, %rax     # imm = 0x9F555FA3C84C64C2
	movq	%rax, 8(%rdi)
	movabsq	$2563595384472711505, %rax      # imm = 0x2393B86B6F53B151
	movq	%rax, 16(%rdi)
	movabsq	$-7622211418569250115, %rax     # imm = 0x963877195940EABD
	movq	%rax, 24(%rdi)
	movabsq	$-7626776825740460061, %rax     # imm = 0x96283EE2A88EFFE3
	movq	%rax, 32(%rdi)
	movabsq	$-4729309413028513390, %rax     # imm = 0xBE5E1E2553863992
	movq	%rax, 40(%rdi)
	movabsq	$3098927326965381290, %rax      # imm = 0x2B0199FC2C85B8AA
	movq	%rax, 48(%rdi)
	movabsq	$1060366662362279074, %rax      # imm = 0xEB72DDC81C52CA2
	movq	%rax, 56(%rdi)
	movabsq	$137438953472, %rax             # imm = 0x2000000000
	movq	%rax, 208(%rdi)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 64(%rdi)
	movl	$1, %eax
	retq
.Lfunc_end40:
	.size	SHA512_256_Init, .Lfunc_end40-SHA512_256_Init
                                        # -- End function
	.globl	SHA384                          # -- Begin function SHA384
	.p2align	4, 0x90
	.type	SHA384,@function
SHA384:                                 # @SHA384
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$224, %rsp
	movq	%rdx, %rbx
	movabsq	$-3766243637369397544, %rax     # imm = 0xCBBB9D5DC1059ED8
	movq	%rax, 8(%rsp)
	movabsq	$7105036623409894663, %rax      # imm = 0x629A292A367CD507
	movq	%rax, 16(%rsp)
	movabsq	$-7973340178411365097, %rax     # imm = 0x9159015A3070DD17
	movq	%rax, 24(%rsp)
	movabsq	$1526699215303891257, %rax      # imm = 0x152FECD8F70E5939
	movq	%rax, 32(%rsp)
	movabsq	$7436329637833083697, %rax      # imm = 0x67332667FFC00B31
	movq	%rax, 40(%rsp)
	movabsq	$-8163818279084223215, %rax     # imm = 0x8EB44A8768581511
	movq	%rax, 48(%rsp)
	movabsq	$-2662702644619276377, %rax     # imm = 0xDB0C2E0D64F98FA7
	movq	%rax, 56(%rsp)
	movabsq	$5167115440072839076, %rax      # imm = 0x47B5481DBEFA4FA4
	movq	%rax, 64(%rsp)
	movabsq	$206158430208, %rax             # imm = 0x3000000000
	movq	%rax, 216(%rsp)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 72(%rsp)
	leaq	88(%rsp), %r14
	testq	%rsi, %rsi
	je	.LBB41_1
# %bb.2:
	movq	%rsi, %r12
	movq	%rdi, %r15
	leaq	(,%rsi,8), %rax
	movq	%rsi, %rcx
	shrq	$61, %rcx
	movq	%rcx, 80(%rsp)
	movq	%rax, 72(%rsp)
	cmpq	$128, %rsi
	jb	.LBB41_3
# %bb.4:
	movq	%r12, %rdx
	shrq	$7, %rdx
	leaq	8(%rsp), %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	movl	%r12d, %r13d
	andl	$127, %r13d
	je	.LBB41_16
# %bb.5:
	addq	%r12, %r15
	subq	%r13, %r15
	jmp	.LBB41_6
.LBB41_1:
	movb	$-128, 88(%rsp)
	movl	$1, %edi
	jmp	.LBB41_12
.LBB41_3:
	movq	%r12, %r13
.LBB41_6:
	movq	%r14, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
	movl	%r13d, 216(%rsp)
	jmp	.LBB41_7
.LBB41_16:
	movl	216(%rsp), %r13d
.LBB41_7:
	movl	%r13d, %eax
	movb	$-128, 88(%rsp,%rax)
	leaq	1(%rax), %rdi
	cmpl	$112, %r13d
	jb	.LBB41_11
# %bb.8:
	cmpl	$127, %eax
	je	.LBB41_10
# %bb.9:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r14, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB41_10:
	leaq	8(%rsp), %rdi
	movl	$1, %edx
	movq	%r14, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB41_12
.LBB41_11:
	cmpq	$112, %rdi
	je	.LBB41_13
.LBB41_12:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r14, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB41_13:
	movq	72(%rsp), %rax
	movq	80(%rsp), %rcx
	bswapq	%rcx
	movq	%rcx, 200(%rsp)
	bswapq	%rax
	movq	%rax, 208(%rsp)
	leaq	8(%rsp), %rdi
	movl	$1, %edx
	movq	%r14, %rsi
	callq	sha512_block_data_order
	testq	%rbx, %rbx
	je	.LBB41_15
# %bb.14:
	movq	8(%rsp), %rax
	bswapq	%rax
	movq	%rax, (%rbx)
	movq	16(%rsp), %rax
	bswapq	%rax
	movq	%rax, 8(%rbx)
	movq	24(%rsp), %rax
	bswapq	%rax
	movq	%rax, 16(%rbx)
	movq	32(%rsp), %rax
	bswapq	%rax
	movq	%rax, 24(%rbx)
	movq	40(%rsp), %rax
	bswapq	%rax
	movq	%rax, 32(%rbx)
	movq	48(%rsp), %rax
	bswapq	%rax
	movq	%rax, 40(%rbx)
.LBB41_15:
	movq	%rbx, %rax
	addq	$224, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end41:
	.size	SHA384, .Lfunc_end41-SHA384
                                        # -- End function
	.globl	SHA384_Update                   # -- Begin function SHA384_Update
	.p2align	4, 0x90
	.type	SHA384_Update,@function
SHA384_Update:                          # @SHA384_Update
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rdx, %rdx
	je	.LBB42_12
# %bb.1:
	movq	%rdx, %rbx
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rdx,8), %rax
	movq	%rdx, %rcx
	shrq	$61, %rcx
	addq	%rax, 64(%rdi)
	adcq	%rcx, 72(%rdi)
	leaq	80(%rdi), %r12
	movl	208(%rdi), %edi
	testq	%rdi, %rdi
	je	.LBB42_7
# %bb.2:
	movl	$128, %r13d
	subq	%rdi, %r13
	cmpq	%rbx, %r13
	jbe	.LBB42_4
# %bb.3:
	addq	%rdi, %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	addl	208(%r14), %ebx
	jmp	.LBB42_11
.LBB42_4:
	cmpl	$128, %edi
	je	.LBB42_6
# %bb.5:
	addq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
.LBB42_6:
	movl	$0, 208(%r14)
	subq	%r13, %rbx
	addq	%r13, %r15
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
.LBB42_7:
	cmpq	$128, %rbx
	jb	.LBB42_9
# %bb.8:
	movq	%rbx, %rdx
	shrq	$7, %rdx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	addq	%rbx, %r15
	andl	$127, %ebx
	subq	%rbx, %r15
.LBB42_9:
	testq	%rbx, %rbx
	je	.LBB42_12
# %bb.10:
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB42_11:
	movl	%ebx, 208(%r14)
.LBB42_12:
	movl	$1, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end42:
	.size	SHA384_Update, .Lfunc_end42-SHA384_Update
                                        # -- End function
	.globl	SHA384_Final                    # -- Begin function SHA384_Final
	.p2align	4, 0x90
	.type	SHA384_Final,@function
SHA384_Final:                           # @SHA384_Final
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	movq	%rsi, %r14
	movq	%rdi, %rbx
	leaq	80(%rsi), %r15
	movl	208(%rsi), %eax
	leaq	1(%rax), %rdi
	movb	$-128, 80(%rsi,%rax)
	cmpq	$112, %rax
	jb	.LBB43_4
# %bb.1:
	cmpl	$127, %eax
	je	.LBB43_3
# %bb.2:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB43_3:
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB43_5
.LBB43_4:
	cmpq	$112, %rdi
	je	.LBB43_6
.LBB43_5:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB43_6:
	movq	64(%r14), %rax
	movq	72(%r14), %rcx
	bswapq	%rcx
	movq	%rcx, 192(%r14)
	bswapq	%rax
	movq	%rax, 200(%r14)
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	testq	%rbx, %rbx
	je	.LBB43_7
# %bb.8:
	movq	(%r14), %rax
	bswapq	%rax
	movq	%rax, (%rbx)
	movq	8(%r14), %rax
	bswapq	%rax
	movq	%rax, 8(%rbx)
	movq	16(%r14), %rax
	bswapq	%rax
	movq	%rax, 16(%rbx)
	movq	24(%r14), %rax
	bswapq	%rax
	movq	%rax, 24(%rbx)
	movq	32(%r14), %rax
	bswapq	%rax
	movq	%rax, 32(%rbx)
	movq	40(%r14), %rax
	bswapq	%rax
	movq	%rax, 40(%rbx)
	movl	$1, %eax
	jmp	.LBB43_9
.LBB43_7:
	xorl	%eax, %eax
.LBB43_9:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end43:
	.size	SHA384_Final, .Lfunc_end43-SHA384_Final
                                        # -- End function
	.globl	SHA512                          # -- Begin function SHA512
	.p2align	4, 0x90
	.type	SHA512,@function
SHA512:                                 # @SHA512
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rdx, %rbx
	movabsq	$7640891576956012808, %rax      # imm = 0x6A09E667F3BCC908
	movq	%rax, SHA512.ctx(%rip)
	movabsq	$-4942790177534073029, %rax     # imm = 0xBB67AE8584CAA73B
	movq	%rax, SHA512.ctx+8(%rip)
	movabsq	$4354685564936845355, %rax      # imm = 0x3C6EF372FE94F82B
	movq	%rax, SHA512.ctx+16(%rip)
	movabsq	$-6534734903238641935, %rax     # imm = 0xA54FF53A5F1D36F1
	movq	%rax, SHA512.ctx+24(%rip)
	movabsq	$5840696475078001361, %rax      # imm = 0x510E527FADE682D1
	movq	%rax, SHA512.ctx+32(%rip)
	movabsq	$-7276294671716946913, %rax     # imm = 0x9B05688C2B3E6C1F
	movq	%rax, SHA512.ctx+40(%rip)
	movabsq	$2270897969802886507, %rax      # imm = 0x1F83D9ABFB41BD6B
	movq	%rax, SHA512.ctx+48(%rip)
	movabsq	$6620516959819538809, %rax      # imm = 0x5BE0CD19137E2179
	movq	%rax, SHA512.ctx+56(%rip)
	movabsq	$274877906944, %rax             # imm = 0x4000000000
	movq	%rax, SHA512.ctx+208(%rip)
	xorps	%xmm0, %xmm0
	movups	%xmm0, SHA512.ctx+64(%rip)
	testq	%rsi, %rsi
	je	.LBB44_1
# %bb.2:
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rsi,8), %rax
	movq	%rsi, %rcx
	shrq	$61, %rcx
	movq	%rcx, SHA512.ctx+72(%rip)
	movq	%rax, SHA512.ctx+64(%rip)
	cmpq	$128, %rsi
	jb	.LBB44_3
# %bb.4:
	movq	%r15, %rdx
	shrq	$7, %rdx
	leaq	SHA512.ctx(%rip), %rdi
	movq	%r14, %rsi
	callq	sha512_block_data_order
	movl	%r15d, %r12d
	andl	$127, %r12d
	je	.LBB44_7
# %bb.5:
	addq	%r15, %r14
	subq	%r12, %r14
	jmp	.LBB44_6
.LBB44_1:
	movb	$-128, SHA512.ctx+80(%rip)
	movl	$1, %eax
	movl	$64, %r15d
	jmp	.LBB44_13
.LBB44_3:
	movq	%r15, %r12
.LBB44_6:
	leaq	SHA512.ctx+80(%rip), %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
	callq	memcpy@PLT
	movl	%r12d, SHA512.ctx+208(%rip)
	jmp	.LBB44_8
.LBB44_7:
	movl	SHA512.ctx+208(%rip), %r12d
.LBB44_8:
	movl	SHA512.ctx+212(%rip), %r15d
	leaq	SHA512.ctx(%rip), %rcx
	movl	%r12d, %esi
	movb	$-128, 80(%rsi,%rcx)
	leaq	1(%rsi), %rax
	cmpl	$112, %r12d
	jb	.LBB44_12
# %bb.9:
	cmpl	$127, %esi
	je	.LBB44_11
# %bb.10:
	movl	$127, %edx
	subq	%rsi, %rdx
	leaq	(%rax,%rcx), %rdi
	addq	$80, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB44_11:
	leaq	SHA512.ctx(%rip), %rdi
	leaq	SHA512.ctx+80(%rip), %rsi
	movl	$1, %edx
	callq	sha512_block_data_order
	xorl	%eax, %eax
	jmp	.LBB44_13
.LBB44_12:
	cmpq	$112, %rax
	je	.LBB44_14
.LBB44_13:
	movl	$112, %edx
	subq	%rax, %rdx
	leaq	SHA512.ctx(%rip), %rcx
	leaq	(%rax,%rcx), %rdi
	addq	$80, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB44_14:
	leaq	SHA512.ctx(%rip), %r14
	movq	SHA512.ctx+72(%rip), %rax
	bswapq	%rax
	movq	%rax, SHA512.ctx+192(%rip)
	leaq	SHA512.ctx+80(%rip), %rsi
	movq	SHA512.ctx+64(%rip), %rax
	bswapq	%rax
	movq	%rax, SHA512.ctx+200(%rip)
	movl	$1, %edx
	movq	%r14, %rdi
	callq	sha512_block_data_order
	testq	%rbx, %rbx
	je	.LBB44_23
# %bb.15:
	cmpl	$8, %r15d
	jb	.LBB44_23
# %bb.16:
	shrl	$3, %r15d
	leaq	-1(%r15), %rcx
	movl	%r15d, %eax
	andl	$3, %eax
	cmpq	$3, %rcx
	jae	.LBB44_18
# %bb.17:
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	jmp	.LBB44_20
.LBB44_18:
	andl	$-4, %r15d
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	.p2align	4, 0x90
.LBB44_19:                              # =>This Inner Loop Header: Depth=1
	movq	(%r14,%rcx,8), %rsi
	bswapq	%rsi
	movq	%rsi, (%rdx)
	movq	8(%r14,%rcx,8), %rsi
	bswapq	%rsi
	movq	%rsi, 8(%rdx)
	movq	16(%r14,%rcx,8), %rsi
	bswapq	%rsi
	movq	%rsi, 16(%rdx)
	movq	24(%r14,%rcx,8), %rsi
	bswapq	%rsi
	movq	%rsi, 24(%rdx)
	addq	$32, %rdx
	addq	$4, %rcx
	cmpq	%rcx, %r15
	jne	.LBB44_19
.LBB44_20:
	testq	%rax, %rax
	je	.LBB44_23
# %bb.21:                               # %.preheader
	shlq	$3, %rcx
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB44_22:                              # =>This Inner Loop Header: Depth=1
	leaq	(%rcx,%rsi,8), %rdi
	movq	(%r14,%rdi), %rdi
	bswapq	%rdi
	movq	%rdi, (%rdx,%rsi,8)
	incq	%rsi
	cmpq	%rsi, %rax
	jne	.LBB44_22
.LBB44_23:
	xorps	%xmm0, %xmm0
	movups	%xmm0, SHA512.ctx+192(%rip)
	movups	%xmm0, SHA512.ctx+176(%rip)
	movups	%xmm0, SHA512.ctx+160(%rip)
	movups	%xmm0, SHA512.ctx+144(%rip)
	movups	%xmm0, SHA512.ctx+128(%rip)
	movups	%xmm0, SHA512.ctx+112(%rip)
	movups	%xmm0, SHA512.ctx+96(%rip)
	movups	%xmm0, SHA512.ctx+80(%rip)
	movups	%xmm0, SHA512.ctx+64(%rip)
	movups	%xmm0, SHA512.ctx+48(%rip)
	movups	%xmm0, SHA512.ctx+32(%rip)
	movups	%xmm0, SHA512.ctx+16(%rip)
	movups	%xmm0, SHA512.ctx(%rip)
	movq	$0, SHA512.ctx+208(%rip)
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end44:
	.size	SHA512, .Lfunc_end44-SHA512
                                        # -- End function
	.globl	SHA512_Update                   # -- Begin function SHA512_Update
	.p2align	4, 0x90
	.type	SHA512_Update,@function
SHA512_Update:                          # @SHA512_Update
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rdx, %rdx
	je	.LBB45_12
# %bb.1:
	movq	%rdx, %rbx
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rdx,8), %rax
	movq	%rdx, %rcx
	shrq	$61, %rcx
	addq	%rax, 64(%rdi)
	adcq	%rcx, 72(%rdi)
	leaq	80(%rdi), %r12
	movl	208(%rdi), %edi
	testq	%rdi, %rdi
	je	.LBB45_7
# %bb.2:
	movl	$128, %r13d
	subq	%rdi, %r13
	cmpq	%rbx, %r13
	jbe	.LBB45_4
# %bb.3:
	addq	%rdi, %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	addl	208(%r14), %ebx
	jmp	.LBB45_11
.LBB45_4:
	cmpl	$128, %edi
	je	.LBB45_6
# %bb.5:
	addq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
.LBB45_6:
	movl	$0, 208(%r14)
	subq	%r13, %rbx
	addq	%r13, %r15
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
.LBB45_7:
	cmpq	$128, %rbx
	jb	.LBB45_9
# %bb.8:
	movq	%rbx, %rdx
	shrq	$7, %rdx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	addq	%rbx, %r15
	andl	$127, %ebx
	subq	%rbx, %r15
.LBB45_9:
	testq	%rbx, %rbx
	je	.LBB45_12
# %bb.10:
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB45_11:
	movl	%ebx, 208(%r14)
.LBB45_12:
	movl	$1, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end45:
	.size	SHA512_Update, .Lfunc_end45-SHA512_Update
                                        # -- End function
	.globl	SHA512_Final                    # -- Begin function SHA512_Final
	.p2align	4, 0x90
	.type	SHA512_Final,@function
SHA512_Final:                           # @SHA512_Final
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %r14
	movq	%rdi, %rbx
	movl	208(%rsi), %eax
	movl	212(%rsi), %r12d
	leaq	80(%rsi), %r15
	leaq	1(%rax), %rdi
	movb	$-128, 80(%rsi,%rax)
	cmpq	$112, %rax
	jb	.LBB46_4
# %bb.1:
	cmpl	$127, %eax
	je	.LBB46_3
# %bb.2:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB46_3:
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB46_5
.LBB46_4:
	cmpq	$112, %rdi
	je	.LBB46_6
.LBB46_5:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB46_6:
	movq	64(%r14), %rax
	movq	72(%r14), %rcx
	bswapq	%rcx
	movq	%rcx, 192(%r14)
	bswapq	%rax
	movq	%rax, 200(%r14)
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	testq	%rbx, %rbx
	je	.LBB46_7
# %bb.8:
	movl	$1, %eax
	cmpl	$8, %r12d
	jb	.LBB46_16
# %bb.9:
	shrq	$3, %r12
	leaq	-1(%r12), %rdx
	movl	%r12d, %ecx
	andl	$3, %ecx
	cmpq	$3, %rdx
	jae	.LBB46_11
# %bb.10:
	xorl	%edx, %edx
	jmp	.LBB46_13
.LBB46_7:
	xorl	%eax, %eax
	jmp	.LBB46_16
.LBB46_11:
	andl	$-4, %r12d
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB46_12:                              # =>This Inner Loop Header: Depth=1
	movq	(%r14,%rdx,8), %rsi
	bswapq	%rsi
	movq	%rsi, (%rbx)
	movq	8(%r14,%rdx,8), %rsi
	bswapq	%rsi
	movq	%rsi, 8(%rbx)
	movq	16(%r14,%rdx,8), %rsi
	bswapq	%rsi
	movq	%rsi, 16(%rbx)
	movq	24(%r14,%rdx,8), %rsi
	bswapq	%rsi
	movq	%rsi, 24(%rbx)
	addq	$32, %rbx
	addq	$4, %rdx
	cmpq	%rdx, %r12
	jne	.LBB46_12
.LBB46_13:
	testq	%rcx, %rcx
	je	.LBB46_16
# %bb.14:                               # %.preheader
	leaq	(%r14,%rdx,8), %rdx
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB46_15:                              # =>This Inner Loop Header: Depth=1
	movq	(%rdx,%rsi,8), %rdi
	bswapq	%rdi
	movq	%rdi, (%rbx,%rsi,8)
	incq	%rsi
	cmpq	%rsi, %rcx
	jne	.LBB46_15
.LBB46_16:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end46:
	.size	SHA512_Final, .Lfunc_end46-SHA512_Final
                                        # -- End function
	.globl	SHA512_256                      # -- Begin function SHA512_256
	.p2align	4, 0x90
	.type	SHA512_256,@function
SHA512_256:                             # @SHA512_256
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$224, %rsp
	movq	%rdx, %rbx
	movabsq	$2463787394917988140, %rax      # imm = 0x22312194FC2BF72C
	movq	%rax, 8(%rsp)
	movabsq	$-6965556091613846334, %rax     # imm = 0x9F555FA3C84C64C2
	movq	%rax, 16(%rsp)
	movabsq	$2563595384472711505, %rax      # imm = 0x2393B86B6F53B151
	movq	%rax, 24(%rsp)
	movabsq	$-7622211418569250115, %rax     # imm = 0x963877195940EABD
	movq	%rax, 32(%rsp)
	movabsq	$-7626776825740460061, %rax     # imm = 0x96283EE2A88EFFE3
	movq	%rax, 40(%rsp)
	movabsq	$-4729309413028513390, %rax     # imm = 0xBE5E1E2553863992
	movq	%rax, 48(%rsp)
	movabsq	$3098927326965381290, %rax      # imm = 0x2B0199FC2C85B8AA
	movq	%rax, 56(%rsp)
	movabsq	$1060366662362279074, %rax      # imm = 0xEB72DDC81C52CA2
	movq	%rax, 64(%rsp)
	movabsq	$137438953472, %rax             # imm = 0x2000000000
	movq	%rax, 216(%rsp)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 72(%rsp)
	leaq	88(%rsp), %r14
	testq	%rsi, %rsi
	je	.LBB47_1
# %bb.2:
	movq	%rsi, %r12
	movq	%rdi, %r15
	leaq	(,%rsi,8), %rax
	movq	%rsi, %rcx
	shrq	$61, %rcx
	movq	%rcx, 80(%rsp)
	movq	%rax, 72(%rsp)
	cmpq	$128, %rsi
	jb	.LBB47_3
# %bb.4:
	movq	%r12, %rdx
	shrq	$7, %rdx
	leaq	8(%rsp), %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	movl	%r12d, %r13d
	andl	$127, %r13d
	je	.LBB47_16
# %bb.5:
	addq	%r12, %r15
	subq	%r13, %r15
	jmp	.LBB47_6
.LBB47_1:
	movb	$-128, 88(%rsp)
	movl	$1, %edi
	jmp	.LBB47_12
.LBB47_3:
	movq	%r12, %r13
.LBB47_6:
	movq	%r14, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
	movl	%r13d, 216(%rsp)
	jmp	.LBB47_7
.LBB47_16:
	movl	216(%rsp), %r13d
.LBB47_7:
	movl	%r13d, %eax
	movb	$-128, 88(%rsp,%rax)
	leaq	1(%rax), %rdi
	cmpl	$112, %r13d
	jb	.LBB47_11
# %bb.8:
	cmpl	$127, %eax
	je	.LBB47_10
# %bb.9:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r14, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB47_10:
	leaq	8(%rsp), %rdi
	movl	$1, %edx
	movq	%r14, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB47_12
.LBB47_11:
	cmpq	$112, %rdi
	je	.LBB47_13
.LBB47_12:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r14, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB47_13:
	movq	72(%rsp), %rax
	movq	80(%rsp), %rcx
	bswapq	%rcx
	movq	%rcx, 200(%rsp)
	bswapq	%rax
	movq	%rax, 208(%rsp)
	leaq	8(%rsp), %rdi
	movl	$1, %edx
	movq	%r14, %rsi
	callq	sha512_block_data_order
	testq	%rbx, %rbx
	je	.LBB47_15
# %bb.14:
	movq	8(%rsp), %rax
	bswapq	%rax
	movq	%rax, (%rbx)
	movq	16(%rsp), %rax
	bswapq	%rax
	movq	%rax, 8(%rbx)
	movq	24(%rsp), %rax
	bswapq	%rax
	movq	%rax, 16(%rbx)
	movq	32(%rsp), %rax
	bswapq	%rax
	movq	%rax, 24(%rbx)
.LBB47_15:
	movq	%rbx, %rax
	addq	$224, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end47:
	.size	SHA512_256, .Lfunc_end47-SHA512_256
                                        # -- End function
	.globl	SHA512_256_Update               # -- Begin function SHA512_256_Update
	.p2align	4, 0x90
	.type	SHA512_256_Update,@function
SHA512_256_Update:                      # @SHA512_256_Update
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rdx, %rdx
	je	.LBB48_12
# %bb.1:
	movq	%rdx, %rbx
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rdx,8), %rax
	movq	%rdx, %rcx
	shrq	$61, %rcx
	addq	%rax, 64(%rdi)
	adcq	%rcx, 72(%rdi)
	leaq	80(%rdi), %r12
	movl	208(%rdi), %edi
	testq	%rdi, %rdi
	je	.LBB48_7
# %bb.2:
	movl	$128, %r13d
	subq	%rdi, %r13
	cmpq	%rbx, %r13
	jbe	.LBB48_4
# %bb.3:
	addq	%rdi, %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	addl	208(%r14), %ebx
	jmp	.LBB48_11
.LBB48_4:
	cmpl	$128, %edi
	je	.LBB48_6
# %bb.5:
	addq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
.LBB48_6:
	movl	$0, 208(%r14)
	subq	%r13, %rbx
	addq	%r13, %r15
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
.LBB48_7:
	cmpq	$128, %rbx
	jb	.LBB48_9
# %bb.8:
	movq	%rbx, %rdx
	shrq	$7, %rdx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	addq	%rbx, %r15
	andl	$127, %ebx
	subq	%rbx, %r15
.LBB48_9:
	testq	%rbx, %rbx
	je	.LBB48_12
# %bb.10:
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB48_11:
	movl	%ebx, 208(%r14)
.LBB48_12:
	movl	$1, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end48:
	.size	SHA512_256_Update, .Lfunc_end48-SHA512_256_Update
                                        # -- End function
	.globl	SHA512_256_Final                # -- Begin function SHA512_256_Final
	.p2align	4, 0x90
	.type	SHA512_256_Final,@function
SHA512_256_Final:                       # @SHA512_256_Final
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	movq	%rsi, %r14
	movq	%rdi, %rbx
	leaq	80(%rsi), %r15
	movl	208(%rsi), %eax
	leaq	1(%rax), %rdi
	movb	$-128, 80(%rsi,%rax)
	cmpq	$112, %rax
	jb	.LBB49_4
# %bb.1:
	cmpl	$127, %eax
	je	.LBB49_3
# %bb.2:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB49_3:
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB49_5
.LBB49_4:
	cmpq	$112, %rdi
	je	.LBB49_6
.LBB49_5:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB49_6:
	movq	64(%r14), %rax
	movq	72(%r14), %rcx
	bswapq	%rcx
	movq	%rcx, 192(%r14)
	bswapq	%rax
	movq	%rax, 200(%r14)
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	testq	%rbx, %rbx
	je	.LBB49_7
# %bb.8:
	movq	(%r14), %rax
	bswapq	%rax
	movq	%rax, (%rbx)
	movq	8(%r14), %rax
	bswapq	%rax
	movq	%rax, 8(%rbx)
	movq	16(%r14), %rax
	bswapq	%rax
	movq	%rax, 16(%rbx)
	movq	24(%r14), %rax
	bswapq	%rax
	movq	%rax, 24(%rbx)
	movl	$1, %eax
	jmp	.LBB49_9
.LBB49_7:
	xorl	%eax, %eax
.LBB49_9:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end49:
	.size	SHA512_256_Final, .Lfunc_end49-SHA512_256_Final
                                        # -- End function
	.globl	SHA512_Transform                # -- Begin function SHA512_Transform
	.p2align	4, 0x90
	.type	SHA512_Transform,@function
SHA512_Transform:                       # @SHA512_Transform
# %bb.0:
	pushq	%rax
	movl	$1, %edx
	callq	sha512_block_data_order
	popq	%rax
	retq
.Lfunc_end50:
	.size	SHA512_Transform, .Lfunc_end50-SHA512_Transform
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function sha512_block_data_order
	.type	sha512_block_data_order,@function
sha512_block_data_order:                # @sha512_block_data_order
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$208, %rsp
	movq	%rdi, 56(%rsp)                  # 8-byte Spill
	testq	%rdx, %rdx
	je	.LBB51_5
# %bb.1:
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %r10
	movq	8(%rax), %rbx
	movq	16(%rax), %r11
	movq	24(%rax), %rdi
	movq	32(%rax), %r14
	movq	40(%rax), %r15
	movq	48(%rax), %r8
	movq	56(%rax), %r9
	movq	%r10, %rcx
	.p2align	4, 0x90
.LBB51_2:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB51_3 Depth 2
	movq	%r10, 160(%rsp)                 # 8-byte Spill
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	movq	(%rsi), %r13
	bswapq	%r13
	movq	%r14, %rax
	rolq	$50, %rax
	movq	8(%rsi), %r12
	movq	%r14, %rdx
	rolq	$46, %rdx
	xorq	%rax, %rdx
	movq	%r14, %rax
	rolq	$23, %rax
	xorq	%rdx, %rax
	movq	%rsi, %rbp
	movq	%r14, %r10
	andq	%r15, %r10
	movq	%r14, %rdx
	notq	%rdx
	andq	%r8, %rdx
	movq	%r9, 104(%rsp)                  # 8-byte Spill
	addq	%r9, %r10
	addq	%rdx, %r10
	addq	%rax, %r10
	movq	%rcx, %rax
	rolq	$36, %rax
	movabsq	$4794697086780616226, %rdx      # imm = 0x428A2F98D728AE22
	addq	%rdx, %r10
	movq	%rcx, %rdx
	rolq	$30, %rdx
	movq	%r13, -8(%rsp)                  # 8-byte Spill
	addq	%r13, %r10
	movq	%rcx, %rsi
	rolq	$25, %rsi
	xorq	%rax, %rdx
	xorq	%rdx, %rsi
	movq	%rbx, %rax
	xorq	%r11, %rax
	andq	%rcx, %rax
	movq	%rbx, %r9
	andq	%r11, %r9
	xorq	%rax, %r9
	addq	%rsi, %r9
	addq	%r10, %r9
	bswapq	%r12
	movq	%rdi, 136(%rsp)                 # 8-byte Spill
	addq	%rdi, %r10
	movq	%r10, %rax
	rolq	$50, %rax
	movq	%r10, %rdx
	rolq	$46, %rdx
	xorq	%rax, %rdx
	movq	%r10, %rsi
	rolq	$23, %rsi
	xorq	%rdx, %rsi
	movq	%r10, %rax
	andq	%r14, %rax
	movq	%r10, %rdx
	notq	%rdx
	andq	%r15, %rdx
	movq	%r8, 112(%rsp)                  # 8-byte Spill
	movq	%r12, -16(%rsp)                 # 8-byte Spill
	addq	%r8, %rax
	addq	%r12, %rax
	addq	%rdx, %rax
	movabsq	$8158064640168781261, %rdx      # imm = 0x7137449123EF65CD
	addq	%rdx, %rax
	movq	%r9, %rdx
	rolq	$36, %rdx
	addq	%rsi, %rax
	movq	%r9, %rsi
	rolq	$30, %rsi
	xorq	%rdx, %rsi
	movq	%r9, %rdx
	rolq	$25, %rdx
	xorq	%rsi, %rdx
	movq	%rbx, %rsi
	xorq	%rcx, %rsi
	andq	%r9, %rsi
	movq	%rbx, %r8
	andq	%rcx, %r8
	xorq	%rsi, %r8
	addq	%rdx, %r8
	addq	%rax, %r8
	movq	16(%rbp), %rdi
	bswapq	%rdi
	movq	%r11, 144(%rsp)                 # 8-byte Spill
	addq	%r11, %rax
	movq	%rax, %rdx
	rolq	$50, %rdx
	movq	%rax, %rsi
	rolq	$46, %rsi
	xorq	%rdx, %rsi
	movq	%rax, %rdx
	rolq	$23, %rdx
	xorq	%rsi, %rdx
	movq	%rax, %r11
	andq	%r10, %r11
	movq	%rax, %rsi
	notq	%rsi
	andq	%r14, %rsi
	movq	%r15, 120(%rsp)                 # 8-byte Spill
	movq	%rdi, 40(%rsp)                  # 8-byte Spill
	addq	%r15, %rdi
	addq	%rdi, %r11
	addq	%rsi, %r11
	movabsq	$-5349999486874862801, %rsi     # imm = 0xB5C0FBCFEC4D3B2F
	addq	%rsi, %r11
	movq	%r8, %rsi
	rolq	$36, %rsi
	addq	%rdx, %r11
	movq	%r8, %rdx
	rolq	$30, %rdx
	xorq	%rsi, %rdx
	movq	%r8, %rsi
	rolq	$25, %rsi
	xorq	%rdx, %rsi
	movq	%r9, %rdx
	xorq	%rcx, %rdx
	andq	%r8, %rdx
	movq	%r9, %rdi
	andq	%rcx, %rdi
	xorq	%rdx, %rdi
	addq	%rsi, %rdi
	addq	%r11, %rdi
	movq	24(%rbp), %r15
	bswapq	%r15
	movq	%rbx, 152(%rsp)                 # 8-byte Spill
	addq	%rbx, %r11
	movq	%r11, %rdx
	rolq	$50, %rdx
	movq	%r11, %rsi
	rolq	$46, %rsi
	xorq	%rdx, %rsi
	movq	%r11, %rdx
	rolq	$23, %rdx
	xorq	%rsi, %rdx
	movq	%r11, %rsi
	andq	%rax, %rsi
	movq	%r11, %rbx
	notq	%rbx
	andq	%r10, %rbx
	movq	%r14, 128(%rsp)                 # 8-byte Spill
	movq	%r15, -24(%rsp)                 # 8-byte Spill
	addq	%r15, %r14
	addq	%r14, %rsi
	addq	%rbx, %rsi
	movq	%rdi, %rbx
	rolq	$36, %rbx
	movabsq	$-1606136188198331460, %r14     # imm = 0xE9B5DBA58189DBBC
	addq	%r14, %rsi
	movq	%rdi, %r14
	rolq	$30, %r14
	addq	%rdx, %rsi
	movq	%rdi, %r15
	rolq	$25, %r15
	xorq	%rbx, %r14
	xorq	%r14, %r15
	movq	%r8, %rbx
	xorq	%r9, %rbx
	andq	%rdi, %rbx
	movq	%r8, %rdx
	andq	%r9, %rdx
	xorq	%rbx, %rdx
	addq	%r15, %rdx
	movq	32(%rbp), %r14
	bswapq	%r14
	addq	%rsi, %rcx
	movq	%rcx, %rbx
	rolq	$50, %rbx
	addq	%rsi, %rdx
	movq	%rcx, %rsi
	rolq	$46, %rsi
	xorq	%rbx, %rsi
	movq	%rcx, %rbx
	rolq	$23, %rbx
	xorq	%rsi, %rbx
	movq	%rcx, %rsi
	andq	%r11, %rsi
	movq	%r14, -32(%rsp)                 # 8-byte Spill
	addq	%r14, %r10
	addq	%rsi, %r10
	movq	%rcx, %rsi
	notq	%rsi
	andq	%rax, %rsi
	addq	%rsi, %r10
	movq	%rdx, %rsi
	rolq	$36, %rsi
	movabsq	$4131703408338449720, %r14      # imm = 0x3956C25BF348B538
	addq	%r14, %r10
	movq	%rdx, %r14
	rolq	$30, %r14
	addq	%rbx, %r10
	movq	%rdx, %rbx
	rolq	$25, %rbx
	xorq	%rsi, %r14
	xorq	%r14, %rbx
	movq	%rdi, %r14
	xorq	%r8, %r14
	andq	%rdx, %r14
	movq	%rdi, %rsi
	andq	%r8, %rsi
	xorq	%r14, %rsi
	addq	%rbx, %rsi
	movq	40(%rbp), %r14
	movq	%rbp, %r15
	bswapq	%r14
	addq	%r10, %r9
	movq	%r9, %rbx
	rolq	$50, %rbx
	addq	%r10, %rsi
	movq	%r9, %r10
	rolq	$46, %r10
	xorq	%rbx, %r10
	movq	%r9, %rbx
	rolq	$23, %rbx
	xorq	%r10, %rbx
	movq	%r9, %r10
	andq	%rcx, %r10
	movq	%r14, -40(%rsp)                 # 8-byte Spill
	addq	%r14, %rax
	addq	%r10, %rax
	movq	%r9, %r10
	notq	%r10
	andq	%r11, %r10
	addq	%r10, %rax
	movq	%rsi, %r10
	rolq	$36, %r10
	movabsq	$6480981068601479193, %r14      # imm = 0x59F111F1B605D019
	addq	%r14, %rax
	movq	%rsi, %r14
	rolq	$30, %r14
	addq	%rbx, %rax
	movq	%rsi, %rbx
	rolq	$25, %rbx
	xorq	%r10, %r14
	xorq	%r14, %rbx
	movq	%rdx, %r14
	xorq	%rdi, %r14
	andq	%rsi, %r14
	movq	%rdx, %r10
	andq	%rdi, %r10
	xorq	%r14, %r10
	addq	%rbx, %r10
	movq	48(%rbp), %r14
	bswapq	%r14
	addq	%rax, %r8
	movq	%r8, %rbx
	rolq	$50, %rbx
	addq	%rax, %r10
	movq	%r8, %rax
	rolq	$46, %rax
	xorq	%rbx, %rax
	movq	%r8, %rbx
	rolq	$23, %rbx
	xorq	%rax, %rbx
	movq	%r8, %rax
	andq	%r9, %rax
	movq	%r14, -56(%rsp)                 # 8-byte Spill
	addq	%r14, %r11
	addq	%rax, %r11
	movq	%r8, %rax
	notq	%rax
	andq	%rcx, %rax
	addq	%rax, %r11
	movq	%r10, %rax
	rolq	$36, %rax
	movabsq	$-7908458776815382629, %r14     # imm = 0x923F82A4AF194F9B
	addq	%r14, %r11
	movq	%r10, %r14
	rolq	$30, %r14
	addq	%rbx, %r11
	movq	%r10, %rbx
	rolq	$25, %rbx
	xorq	%rax, %r14
	xorq	%r14, %rbx
	movq	%rsi, %rax
	xorq	%rdx, %rax
	andq	%r10, %rax
	movq	%rsi, %r12
	andq	%rdx, %r12
	xorq	%rax, %r12
	addq	%rbx, %r12
	movq	56(%rbp), %rbx
	bswapq	%rbx
	movq	%rbx, 64(%rsp)                  # 8-byte Spill
	addq	%r11, %rdi
	movq	%rdi, %rax
	rolq	$50, %rax
	addq	%r11, %r12
	movq	%rdi, %r11
	rolq	$46, %r11
	xorq	%rax, %r11
	movq	%rdi, %rax
	rolq	$23, %rax
	xorq	%r11, %rax
	movq	%rdi, %r11
	andq	%r8, %r11
	addq	%rbx, %rcx
	addq	%r11, %rcx
	movq	%rdi, %r11
	notq	%r11
	andq	%r9, %r11
	addq	%r11, %rcx
	movq	%r12, %r11
	rolq	$36, %r11
	movabsq	$-6116909921290321640, %rbx     # imm = 0xAB1C5ED5DA6D8118
	addq	%rbx, %rcx
	movq	%r12, %rbx
	rolq	$30, %rbx
	addq	%rax, %rcx
	movq	%r12, %rax
	rolq	$25, %rax
	xorq	%r11, %rbx
	xorq	%rbx, %rax
	movq	%r10, %r11
	xorq	%rsi, %r11
	andq	%r12, %r11
	movq	%r10, %rbp
	andq	%rsi, %rbp
	xorq	%r11, %rbp
	addq	%rax, %rbp
	movq	64(%r15), %r11
	bswapq	%r11
	movq	%r11, -48(%rsp)                 # 8-byte Spill
	addq	%rcx, %rdx
	movq	%rdx, %rax
	rolq	$50, %rax
	addq	%rcx, %rbp
	movq	%rdx, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%rdx, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%rdx, %rcx
	andq	%rdi, %rcx
	addq	%r11, %r9
	addq	%rcx, %r9
	movq	%rdx, %rcx
	notq	%rcx
	andq	%r8, %rcx
	addq	%rcx, %r9
	movq	%rbp, %rcx
	rolq	$36, %rcx
	movabsq	$-2880145864133508542, %r11     # imm = 0xD807AA98A3030242
	addq	%r11, %r9
	movq	%rbp, %r11
	rolq	$30, %r11
	addq	%rax, %r9
	movq	%rbp, %rbx
	rolq	$25, %rbx
	xorq	%rcx, %r11
	xorq	%r11, %rbx
	movq	%r12, %rcx
	xorq	%r10, %rcx
	andq	%rbp, %rcx
	movq	%r12, %rax
	andq	%r10, %rax
	xorq	%rcx, %rax
	addq	%rbx, %rax
	movq	72(%r15), %r11
	bswapq	%r11
	movq	%r11, 24(%rsp)                  # 8-byte Spill
	addq	%r9, %rsi
	movq	%rsi, %rcx
	rolq	$50, %rcx
	addq	%r9, %rax
	movq	%rsi, %r9
	rolq	$46, %r9
	xorq	%rcx, %r9
	movq	%rsi, %rcx
	rolq	$23, %rcx
	xorq	%r9, %rcx
	movq	%rsi, %r9
	andq	%rdx, %r9
	addq	%r11, %r8
	addq	%r9, %r8
	movq	%rsi, %r9
	notq	%r9
	andq	%rdi, %r9
	addq	%r9, %r8
	movq	%rax, %r9
	rolq	$36, %r9
	movabsq	$1334009975649890238, %r11      # imm = 0x12835B0145706FBE
	addq	%r11, %r8
	movq	%rax, %r11
	rolq	$30, %r11
	addq	%rcx, %r8
	movq	%rax, %rcx
	rolq	$25, %rcx
	xorq	%r9, %r11
	xorq	%r11, %rcx
	movq	%rbp, %r9
	xorq	%r12, %r9
	andq	%rax, %r9
	movq	%rbp, %r13
	andq	%r12, %r13
	xorq	%r9, %r13
	addq	%rcx, %r13
	movq	80(%r15), %r9
	bswapq	%r9
	addq	%r8, %r10
	movq	%r10, %rcx
	rolq	$50, %rcx
	addq	%r8, %r13
	movq	%r10, %r8
	rolq	$46, %r8
	xorq	%rcx, %r8
	movq	%r10, %rcx
	rolq	$23, %rcx
	xorq	%r8, %rcx
	movq	%r10, %r8
	andq	%rsi, %r8
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	addq	%r9, %rdi
	addq	%r8, %rdi
	movq	%r10, %r8
	notq	%r8
	andq	%rdx, %r8
	addq	%r8, %rdi
	movq	%r13, %r8
	rolq	$36, %r8
	movabsq	$2608012711638119052, %r9       # imm = 0x243185BE4EE4B28C
	addq	%r9, %rdi
	movq	%r13, %r9
	rolq	$30, %r9
	addq	%rcx, %rdi
	movq	%r13, %rcx
	rolq	$25, %rcx
	xorq	%r8, %r9
	xorq	%r9, %rcx
	movq	%rax, %r9
	xorq	%rbp, %r9
	andq	%r13, %r9
	movq	%rax, %r8
	andq	%rbp, %r8
	xorq	%r9, %r8
	addq	%rcx, %r8
	movq	88(%r15), %r9
	bswapq	%r9
	addq	%rdi, %r12
	movq	%r12, %rcx
	rolq	$50, %rcx
	addq	%rdi, %r8
	movq	%r12, %rdi
	rolq	$46, %rdi
	xorq	%rcx, %rdi
	movq	%r12, %rcx
	rolq	$23, %rcx
	xorq	%rdi, %rcx
	movq	%r12, %rdi
	andq	%r10, %rdi
	movq	%r9, -96(%rsp)                  # 8-byte Spill
	addq	%r9, %rdx
	addq	%rdi, %rdx
	movq	%r12, %rdi
	notq	%rdi
	andq	%rsi, %rdi
	addq	%rdi, %rdx
	movq	%r8, %rdi
	rolq	$36, %rdi
	movabsq	$6128411473006802146, %r9       # imm = 0x550C7DC3D5FFB4E2
	addq	%r9, %rdx
	movq	%r8, %r9
	rolq	$30, %r9
	addq	%rcx, %rdx
	movq	%r8, %rcx
	rolq	$25, %rcx
	xorq	%rdi, %r9
	xorq	%r9, %rcx
	movq	%r13, %rdi
	xorq	%rax, %rdi
	andq	%r8, %rdi
	movq	%r13, %r9
	andq	%rax, %r9
	xorq	%rdi, %r9
	addq	%rcx, %r9
	movq	96(%r15), %rdi
	bswapq	%rdi
	addq	%rdx, %rbp
	movq	%rbp, %rcx
	rolq	$50, %rcx
	addq	%rdx, %r9
	movq	%rbp, %rdx
	rolq	$46, %rdx
	xorq	%rcx, %rdx
	movq	%rbp, %rcx
	rolq	$23, %rcx
	xorq	%rdx, %rcx
	movq	%rbp, %rdx
	andq	%r12, %rdx
	movq	%rdi, -104(%rsp)                # 8-byte Spill
	addq	%rdi, %rsi
	addq	%rdx, %rsi
	movq	%rbp, %rdx
	notq	%rdx
	andq	%r10, %rdx
	addq	%rdx, %rsi
	movq	%r9, %rdx
	rolq	$36, %rdx
	movabsq	$8268148722764581231, %rdi      # imm = 0x72BE5D74F27B896F
	addq	%rdi, %rsi
	movq	%r9, %rdi
	rolq	$30, %rdi
	addq	%rcx, %rsi
	movq	%r9, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rdi
	xorq	%rdi, %rcx
	movq	%r8, %rdx
	xorq	%r13, %rdx
	andq	%r9, %rdx
	movq	%r8, %rdi
	andq	%r13, %rdi
	xorq	%rdx, %rdi
	addq	%rcx, %rdi
	movq	104(%r15), %r11
	bswapq	%r11
	addq	%rsi, %rax
	movq	%rax, %rcx
	rolq	$50, %rcx
	addq	%rsi, %rdi
	movq	%rax, %rdx
	rolq	$46, %rdx
	xorq	%rcx, %rdx
	movq	%rax, %rcx
	rolq	$23, %rcx
	xorq	%rdx, %rcx
	movq	%rax, %rdx
	andq	%rbp, %rdx
	movq	%r11, -128(%rsp)                # 8-byte Spill
	addq	%r11, %r10
	addq	%rdx, %r10
	movq	%rax, %rdx
	notq	%rdx
	andq	%r12, %rdx
	addq	%rdx, %r10
	movq	%rdi, %rdx
	rolq	$36, %rdx
	movabsq	$-9160688886553864527, %rsi     # imm = 0x80DEB1FE3B1696B1
	addq	%rsi, %r10
	movq	%rdi, %rsi
	rolq	$30, %rsi
	addq	%rcx, %r10
	movq	%rdi, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rsi
	xorq	%rsi, %rcx
	movq	%r9, %rdx
	xorq	%r8, %rdx
	andq	%rdi, %rdx
	movq	%r9, %r14
	andq	%r8, %r14
	xorq	%rdx, %r14
	addq	%rcx, %r14
	movq	112(%r15), %rsi
	bswapq	%rsi
	addq	%r10, %r13
	movq	%r13, %rcx
	rolq	$50, %rcx
	addq	%r10, %r14
	movq	%r13, %rdx
	rolq	$46, %rdx
	xorq	%rcx, %rdx
	movq	%r13, %rcx
	rolq	$23, %rcx
	xorq	%rdx, %rcx
	movq	%r13, %rdx
	andq	%rax, %rdx
	movq	%rsi, -112(%rsp)                # 8-byte Spill
	addq	%rsi, %r12
	addq	%rdx, %r12
	movq	%r13, %rdx
	notq	%rdx
	andq	%rbp, %rdx
	addq	%rdx, %r12
	movq	%r14, %rdx
	rolq	$36, %rdx
	movabsq	$-7215885187991268811, %rsi     # imm = 0x9BDC06A725C71235
	addq	%rsi, %r12
	movq	%r14, %rsi
	rolq	$30, %rsi
	addq	%rcx, %r12
	movq	%r14, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rsi
	xorq	%rsi, %rcx
	movq	%rdi, %rdx
	xorq	%r9, %rdx
	andq	%r14, %rdx
	movq	%rdi, %r10
	andq	%r9, %r10
	xorq	%rdx, %r10
	addq	%rcx, %r10
	movq	%r15, %rcx
	movq	%r15, 168(%rsp)                 # 8-byte Spill
	movq	120(%r15), %rsi
	bswapq	%rsi
	addq	%r12, %r8
	movq	%r8, %rcx
	rolq	$50, %rcx
	addq	%r12, %r10
	movq	%r8, %rdx
	rolq	$46, %rdx
	xorq	%rcx, %rdx
	movq	%r8, %rcx
	rolq	$23, %rcx
	xorq	%rdx, %rcx
	movq	%r8, %rdx
	andq	%r13, %rdx
	movq	%rsi, -120(%rsp)                # 8-byte Spill
	addq	%rsi, %rbp
	addq	%rdx, %rbp
	movq	%r8, %rdx
	notq	%rdx
	andq	%rax, %rdx
	addq	%rdx, %rbp
	movq	%r10, %rdx
	rolq	$36, %rdx
	movabsq	$-4495734319001033068, %rsi     # imm = 0xC19BF174CF692694
	addq	%rsi, %rbp
	movq	%r10, %rsi
	rolq	$30, %rsi
	addq	%rcx, %rbp
	movq	%r10, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rsi
	xorq	%rsi, %rcx
	movq	%r14, %rdx
	xorq	%rdi, %rdx
	movq	%r10, %r15
	andq	%r10, %rdx
	movq	%r14, %rsi
	andq	%rdi, %rsi
	xorq	%rdx, %rsi
	addq	%rcx, %rsi
	addq	%rbp, %r9
	addq	%rbp, %rsi
	movq	%rsi, %rbp
	xorl	%r11d, %r11d
	.p2align	4, 0x90
.LBB51_3:                               #   Parent Loop BB51_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	-16(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rcx
	rorq	%rcx
	movq	%r12, %rdx
	rolq	$56, %rdx
	xorq	%rcx, %rdx
	movq	%r9, %rcx
	rolq	$50, %rcx
	movq	%r12, %rsi
	shrq	$7, %rsi
	movq	%r9, %r10
	rolq	$46, %r10
	xorq	%rdx, %rsi
	movq	%r9, %rdx
	rolq	$23, %rdx
	xorq	%rcx, %r10
	xorq	%r10, %rdx
	movq	-8(%rsp), %rbx                  # 8-byte Reload
	addq	24(%rsp), %rbx                  # 8-byte Folded Reload
	addq	%rsi, %rbx
	movq	%r8, %rcx
	andq	%r9, %rcx
	addq	%rax, %rcx
	addq	%rdx, %rcx
	movq	%r9, %rax
	notq	%rax
	andq	%r13, %rax
	addq	%rcx, %rax
	movq	%rbp, %rcx
	rolq	$36, %rcx
	movq	%rbp, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rbp, %rcx
	movq	%rbp, -64(%rsp)                 # 8-byte Spill
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r14, %rdx
	movq	%r15, %rsi
	movq	%r15, 8(%rsp)                   # 8-byte Spill
	xorq	%r15, %rdx
	movq	%r14, %r15
	andq	%rsi, %r15
	andq	%rbp, %rdx
	xorq	%rdx, %r15
	movq	-112(%rsp), %r10                # 8-byte Reload
	movq	%r10, %rdx
	rolq	$45, %rdx
	movq	%r10, %rsi
	rolq	$3, %rsi
	xorq	%rdx, %rsi
	addq	%rcx, %r15
	movq	%r15, %rbp
	movq	%r10, %rcx
	shrq	$6, %rcx
	xorq	%rsi, %rcx
	movq	40(%rsp), %r15                  # 8-byte Reload
	movq	%r15, %rdx
	rorq	%rdx
	movq	%r15, %rsi
	rolq	$56, %rsi
	xorq	%rdx, %rsi
	addq	%rcx, %rbx
	movq	%r15, %rcx
	shrq	$7, %rcx
	xorq	%rsi, %rcx
	addq	%rbx, %rax
	movq	%r11, 16(%rsp)                  # 8-byte Spill
	leaq	K512(%rip), %rdx
	addq	128(%rdx,%r11,8), %rax
	addq	%rax, %rdi
	addq	%rax, %rbp
	movq	-120(%rsp), %rsi                # 8-byte Reload
	movq	%rsi, %rax
	rolq	$45, %rax
	movq	%rsi, %rdx
	movq	%rsi, -120(%rsp)                # 8-byte Spill
	rolq	$3, %rdx
	xorq	%rax, %rdx
	addq	32(%rsp), %r12                  # 8-byte Folded Reload
	addq	%rcx, %r12
	movq	%rsi, %rax
	shrq	$6, %rax
	xorq	%rdx, %rax
	addq	%rax, %r12
	movq	%r12, -16(%rsp)                 # 8-byte Spill
	movq	%rdi, %rax
	rolq	$50, %rax
	movq	%rdi, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%rdi, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%rbp, %rcx
	rolq	$36, %rcx
	movq	%rbp, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rbp, %rcx
	movq	%rbp, -80(%rsp)                 # 8-byte Spill
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	8(%rsp), %r10                   # 8-byte Reload
	movq	%r10, %rdx
	movq	-64(%rsp), %rsi                 # 8-byte Reload
	xorq	%rsi, %rdx
	andq	%rsi, %r10
	andq	%rbp, %rdx
	xorq	%rdx, %r10
	addq	%rcx, %r10
	movq	%rdi, %rcx
	andq	%r9, %rcx
	addq	%r12, %r13
	leaq	K512(%rip), %r11
	movq	16(%rsp), %r12                  # 8-byte Reload
	addq	136(%r11,%r12,8), %r13
	addq	%rcx, %r13
	movq	%rdi, %rcx
	notq	%rcx
	andq	%r8, %rcx
	addq	%rcx, %r13
	movq	-24(%rsp), %rbp                 # 8-byte Reload
	movq	%rbp, %rcx
	rorq	%rcx
	movq	%rbp, %rdx
	rolq	$56, %rdx
	xorq	%rcx, %rdx
	addq	%rax, %r13
	movq	%rbx, -8(%rsp)                  # 8-byte Spill
	movq	%rbx, %rax
	rolq	$45, %rax
	movq	%rbp, %rcx
	shrq	$7, %rcx
	movq	%rbx, %rsi
	rolq	$3, %rsi
	xorq	%rdx, %rcx
	xorq	%rax, %rsi
	addq	%r13, %r14
	addq	%r13, %r10
	shrq	$6, %rbx
	xorq	%rsi, %rbx
	addq	-96(%rsp), %r15                 # 8-byte Folded Reload
	addq	%rcx, %r15
	movq	%r14, %rcx
	rolq	$50, %rcx
	addq	%rbx, %r15
	movq	%r14, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	addq	%r15, %r8
	movq	%r14, %rcx
	andq	%rdi, %rcx
	movq	%r12, %rbx
	addq	144(%r11,%r12,8), %r8
	addq	%rcx, %r8
	movq	%r14, %rcx
	notq	%rcx
	andq	%r9, %rcx
	addq	%rcx, %r8
	movq	-80(%rsp), %r11                 # 8-byte Reload
	movq	%r11, %rcx
	movq	-64(%rsp), %rdx                 # 8-byte Reload
	xorq	%rdx, %rcx
	andq	%rdx, %r11
	andq	%r10, %rcx
	xorq	%rcx, %r11
	movq	%r10, %rcx
	rolq	$36, %rcx
	movq	%r10, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%r14, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%r10, %rax
	rolq	$25, %rax
	xorq	%rdx, %rax
	movq	-32(%rsp), %r13                 # 8-byte Reload
	movq	%r13, %rdx
	rorq	%rdx
	movq	%r13, %rsi
	rolq	$56, %rsi
	xorq	%rdx, %rsi
	addq	%rcx, %r8
	movq	%r13, %rcx
	shrq	$7, %rcx
	xorq	%rsi, %rcx
	addq	%rax, %r11
	movq	-16(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rax
	rolq	$45, %rax
	movq	%r12, %rdx
	rolq	$3, %rdx
	xorq	%rax, %rdx
	movq	%r12, %rax
	shrq	$6, %rax
	xorq	%rdx, %rax
	movq	8(%rsp), %rdx                   # 8-byte Reload
	addq	%r8, %rdx
	addq	%r8, %r11
	addq	-104(%rsp), %rbp                # 8-byte Folded Reload
	addq	%rcx, %rbp
	addq	%rax, %rbp
	movq	%rbp, -24(%rsp)                 # 8-byte Spill
	addq	%rbp, %r9
	leaq	K512(%rip), %rax
	addq	152(%rax,%rbx,8), %r9
	movq	%rdx, %rbp
	movq	%rdx, %rax
	andq	%r14, %rax
	addq	%rax, %r9
	movq	%rdx, %rcx
	rolq	$50, %rcx
	movq	%rdx, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%rdx, %rcx
	notq	%rcx
	andq	%rdi, %rcx
	addq	%rcx, %r9
	movq	%r10, %rbx
	movq	%r10, 96(%rsp)                  # 8-byte Spill
	movq	%r10, %rcx
	movq	-80(%rsp), %rdx                 # 8-byte Reload
	xorq	%rdx, %rcx
	andq	%rdx, %rbx
	movq	-40(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rdx
	rorq	%rdx
	movq	%r11, %r8
	andq	%r11, %rcx
	xorq	%rcx, %rbx
	movq	%r12, %rcx
	rolq	$56, %rcx
	xorq	%rdx, %rcx
	movq	%r11, %rdx
	rolq	$36, %rdx
	movq	%r11, %rsi
	rolq	$30, %rsi
	xorq	%rdx, %rsi
	movq	%rbp, %r10
	movq	%rbp, %rdx
	rolq	$23, %rdx
	xorq	%rax, %rdx
	movq	%r11, %rax
	rolq	$25, %rax
	xorq	%rsi, %rax
	movq	%r12, %rsi
	shrq	$7, %rsi
	xorq	%rcx, %rsi
	addq	%rdx, %r9
	movq	%r15, 40(%rsp)                  # 8-byte Spill
	movq	%r15, %rcx
	rolq	$45, %rcx
	movq	%r15, %rdx
	rolq	$3, %rdx
	xorq	%rcx, %rdx
	addq	%rax, %rbx
	shrq	$6, %r15
	xorq	%rdx, %r15
	addq	-128(%rsp), %r13                # 8-byte Folded Reload
	addq	%rsi, %r13
	addq	%r15, %r13
	movq	%r13, -32(%rsp)                 # 8-byte Spill
	movq	-64(%rsp), %rbp                 # 8-byte Reload
	addq	%r9, %rbp
	addq	%r9, %rbx
	movq	%rbp, %rcx
	rolq	$50, %rcx
	movq	%rbp, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	addq	%r13, %rdi
	movq	16(%rsp), %r15                  # 8-byte Reload
	leaq	K512(%rip), %rcx
	addq	160(%rcx,%r15,8), %rdi
	movq	%rbp, %rcx
	andq	%r10, %rcx
	movq	%r10, %r11
	movq	%r10, 8(%rsp)                   # 8-byte Spill
	addq	%rcx, %rdi
	movq	%rbp, %rcx
	movq	%rbp, %r10
	notq	%rcx
	andq	%r14, %rcx
	addq	%rcx, %rdi
	movq	%r8, %r9
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	%r8, %rcx
	movq	96(%rsp), %rsi                  # 8-byte Reload
	xorq	%rsi, %rcx
	movq	-56(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %rdx
	rorq	%rdx
	andq	%rsi, %r9
	movq	%r8, %rsi
	rolq	$56, %rsi
	movq	%rbx, %r13
	andq	%rbx, %rcx
	xorq	%rcx, %r9
	movq	%r9, %rbp
	xorq	%rdx, %rsi
	movq	%r8, %rcx
	shrq	$7, %rcx
	xorq	%rsi, %rcx
	movq	%rbx, %rdx
	rolq	$36, %rdx
	movq	%rbx, %rsi
	rolq	$30, %rsi
	xorq	%rdx, %rsi
	movq	%r10, -64(%rsp)                 # 8-byte Spill
	movq	%r10, %rdx
	rolq	$23, %rdx
	xorq	%rax, %rdx
	movq	%rbx, %rax
	rolq	$25, %rax
	xorq	%rsi, %rax
	movq	-24(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %rsi
	rolq	$45, %rsi
	movq	%r8, %r9
	rolq	$3, %r9
	xorq	%rsi, %r9
	addq	%rdx, %rdi
	movq	%r8, %rdx
	shrq	$6, %rdx
	xorq	%r9, %rdx
	addq	%rax, %rbp
	addq	-112(%rsp), %r12                # 8-byte Folded Reload
	addq	%rcx, %r12
	movq	-80(%rsp), %rbx                 # 8-byte Reload
	addq	%rdi, %rbx
	addq	%rdi, %rbp
	movq	%rbp, (%rsp)                    # 8-byte Spill
	addq	%rdx, %r12
	movq	%r12, %rdx
	movq	%r12, -40(%rsp)                 # 8-byte Spill
	movq	%rbx, %rcx
	rolq	$50, %rcx
	movq	%rbx, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	leaq	K512(%rip), %rcx
	movq	168(%rcx,%r15,8), %r12
	addq	%rdx, %r12
	addq	%r14, %r12
	movq	%rbx, -80(%rsp)                 # 8-byte Spill
	movq	%rbx, %rcx
	andq	%r10, %rcx
	addq	%rcx, %r12
	movq	%rbx, %rcx
	notq	%rcx
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, %rsi
	rolq	$56, %rsi
	movq	%rsi, 88(%rsp)                  # 8-byte Spill
	andq	%r11, %rcx
	addq	%rcx, %r12
	movq	-48(%rsp), %rsi                 # 8-byte Reload
	movq	%rsi, %rcx
	rolq	$56, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movq	24(%rsp), %r11                  # 8-byte Reload
	movq	%r11, %r9
	rolq	$56, %r9
	movq	32(%rsp), %r15                  # 8-byte Reload
	movq	%r15, %rax
	rolq	$56, %rax
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	movq	%r13, 200(%rsp)                 # 8-byte Spill
	movq	%r13, %rcx
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%rax, %rcx
	movq	-96(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, %r8
	rolq	$56, %r8
	movq	%rsi, -48(%rsp)                 # 8-byte Spill
	movq	-104(%rsp), %r10                # 8-byte Reload
	movq	%r10, %r14
	rolq	$56, %r14
	movq	%r13, %rbp
	andq	%rax, %rbp
	movq	-128(%rsp), %r13                # 8-byte Reload
	movq	%r13, %rbx
	rolq	$56, %rbx
	movq	(%rsp), %rax                    # 8-byte Reload
	andq	%rax, %rcx
	xorq	%rcx, %rbp
	movq	%rdx, %rcx
	rorq	%rcx
	xorq	%rcx, 88(%rsp)                  # 8-byte Folded Spill
	rorq	%rsi
	xorq	%rsi, 80(%rsp)                  # 8-byte Folded Spill
	movq	%r11, %rcx
	rorq	%rcx
	xorq	%rcx, %r9
	movq	%r9, 192(%rsp)                  # 8-byte Spill
	rorq	%r15
	movq	-72(%rsp), %r9                  # 8-byte Reload
	xorq	%r15, %r9
	movq	%rdi, %rcx
	rorq	%rcx
	xorq	%rcx, %r8
	movq	%r10, %rcx
	rorq	%rcx
	xorq	%rcx, %r14
	movq	%r13, %rcx
	rorq	%rcx
	xorq	%rcx, %rbx
	movq	%rax, %rcx
	rolq	$36, %rcx
	movq	%rdx, %r15
	movq	%rax, %r11
	rolq	$30, %r11
	xorq	%rcx, %r11
	movq	-80(%rsp), %r13                 # 8-byte Reload
	movq	%r13, %rsi
	rolq	$23, %rsi
	xorq	-88(%rsp), %rsi                 # 8-byte Folded Reload
	movq	%rax, %rcx
	rolq	$25, %rcx
	xorq	%r11, %rcx
	movq	-112(%rsp), %rdi                # 8-byte Reload
	movq	%rdi, %rax
	rorq	%rax
	movq	%rdi, %rdx
	rolq	$56, %rdx
	xorq	%rax, %rdx
	addq	%rsi, %r12
	movq	-120(%rsp), %rax                # 8-byte Reload
	movq	%rax, %r11
	rorq	%r11
	movq	%rax, %rsi
	rolq	$56, %rsi
	xorq	%r11, %rsi
	addq	%rcx, %rbp
	movq	-8(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, %r10
	rorq	%r10
	movq	%rcx, %r11
	rolq	$56, %r11
	xorq	%r10, %r11
	shrq	$7, %rcx
	xorq	%r11, %rcx
	movq	-56(%rsp), %r11                 # 8-byte Reload
	addq	%rax, %r11
	addq	%rax, %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	shrq	$7, %rax
	xorq	%rsi, %rax
	addq	%rdi, %rax
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	shrq	$7, %rdi
	xorq	%rdx, %rdi
	movq	-128(%rsp), %rax                # 8-byte Reload
	addq	%rax, %rdi
	movq	%rdi, 48(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	shrq	$7, %rcx
	xorq	%rbx, %rcx
	movq	-104(%rsp), %rax                # 8-byte Reload
	addq	%rax, %rcx
	movq	%rcx, -112(%rsp)                # 8-byte Spill
	movq	%rax, %rcx
	shrq	$7, %rcx
	xorq	%r14, %rcx
	movq	-96(%rsp), %rax                 # 8-byte Reload
	addq	%rax, %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	shrq	$7, %rax
	xorq	%r8, %rax
	movq	32(%rsp), %rsi                  # 8-byte Reload
	addq	%rsi, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	shrq	$7, %rsi
	xorq	%r9, %rsi
	movq	24(%rsp), %rcx                  # 8-byte Reload
	addq	%rcx, %rsi
	movq	%rsi, -96(%rsp)                 # 8-byte Spill
	shrq	$7, %rcx
	xorq	192(%rsp), %rcx                 # 8-byte Folded Reload
	movq	-48(%rsp), %rdx                 # 8-byte Reload
	addq	%rdx, %rcx
	movq	%rcx, -88(%rsp)                 # 8-byte Spill
	shrq	$7, %rdx
	xorq	80(%rsp), %rdx                  # 8-byte Folded Reload
	addq	%r15, %rdx
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rdi
	rolq	$45, %rdi
	shrq	$7, %r15
	movq	%rcx, %r9
	rolq	$3, %r9
	xorq	88(%rsp), %r15                  # 8-byte Folded Reload
	xorq	%rdi, %r9
	movq	%rcx, %rdi
	shrq	$6, %rdi
	xorq	%r9, %rdi
	movq	%r11, %rcx
	addq	%r15, %rcx
	movq	96(%rsp), %r8                   # 8-byte Reload
	addq	%r12, %r8
	addq	%r12, %rbp
	addq	%rdi, %rcx
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	movq	%r8, %rax
	rolq	$50, %rax
	movq	%r8, %rdi
	rolq	$46, %rdi
	xorq	%rax, %rdi
	movq	%r8, %rax
	rolq	$23, %rax
	xorq	%rdi, %rax
	leaq	K512(%rip), %rdi
	movq	16(%rsp), %r15                  # 8-byte Reload
	movq	176(%rdi,%r15,8), %rdi
	addq	%rcx, %rdi
	addq	8(%rsp), %rdi                   # 8-byte Folded Reload
	movq	%r8, %r9
	movq	%r13, %rcx
	andq	%r13, %r9
	addq	%r9, %rdi
	movq	%r8, %r9
	movq	%r8, %rdx
	notq	%r9
	movq	%rbp, %r10
	movq	%rbp, %r11
	rolq	$36, %r11
	movq	-64(%rsp), %r14                 # 8-byte Reload
	andq	%r14, %r9
	addq	%r9, %rdi
	movq	%rbp, %r9
	rolq	$30, %r9
	xorq	%r11, %r9
	movq	%rbp, %rbx
	rolq	$25, %rbx
	xorq	%r9, %rbx
	movq	(%rsp), %r13                    # 8-byte Reload
	movq	%r13, %r9
	movq	200(%rsp), %r12                 # 8-byte Reload
	xorq	%r12, %r9
	andq	%rbp, %r9
	movq	%r13, %rsi
	movq	%r13, %rbp
	andq	%r12, %rsi
	xorq	%r9, %rsi
	addq	%rax, %rdi
	addq	%rbx, %rsi
	movq	-40(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %rax
	rolq	$45, %rax
	movq	%r8, %r9
	rolq	$3, %r9
	movq	72(%rsp), %r13                  # 8-byte Reload
	addq	%rdi, %r13
	addq	%rdi, %rsi
	xorq	%rax, %r9
	movq	%r8, %rax
	shrq	$6, %rax
	xorq	%r9, %rax
	movq	-128(%rsp), %rdi                # 8-byte Reload
	addq	-8(%rsp), %rdi                  # 8-byte Folded Reload
	addq	%rax, %rdi
	movq	%rdi, -128(%rsp)                # 8-byte Spill
	leaq	K512(%rip), %rax
	movq	184(%rax,%r15,8), %rax
	addq	%rdi, %rax
	addq	%r14, %rax
	movq	%r13, %rdi
	andq	%rdx, %rdi
	movq	%rdx, %r11
	addq	%rdi, %rax
	movq	%r13, %rdi
	rolq	$50, %rdi
	movq	%r13, %r9
	rolq	$46, %r9
	xorq	%rdi, %r9
	movq	%r13, %rdi
	notq	%rdi
	andq	%rcx, %rdi
	addq	%rdi, %rax
	movq	%r13, %rdi
	movq	%r13, %r14
	rolq	$23, %rdi
	xorq	%r9, %rdi
	movq	%rsi, %r9
	rolq	$36, %r9
	movq	%rsi, %rbx
	rolq	$30, %rbx
	xorq	%r9, %rbx
	movq	%rsi, %r9
	rolq	$25, %r9
	xorq	%rbx, %r9
	addq	%rdi, %rax
	movq	%r10, %rdi
	xorq	%rbp, %rdi
	movq	%r10, %r15
	movq	%r10, %r8
	andq	%rbp, %r15
	movq	%rbp, %r10
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rbx
	rolq	$45, %rbx
	andq	%rsi, %rdi
	xorq	%rdi, %r15
	movq	%rcx, %rdi
	rolq	$3, %rdi
	addq	%r9, %r15
	xorq	%rbx, %rdi
	addq	%rax, %r12
	addq	%rax, %r15
	movq	%rcx, %rax
	shrq	$6, %rax
	xorq	%rdi, %rax
	movq	-88(%rsp), %rdx                 # 8-byte Reload
	addq	-16(%rsp), %rdx                 # 8-byte Folded Reload
	addq	%rax, %rdx
	movq	%r12, %rax
	rolq	$50, %rax
	movq	%r12, %rdi
	rolq	$46, %rdi
	xorq	%rax, %rdi
	movq	%r12, %r9
	rolq	$23, %r9
	xorq	%rdi, %r9
	leaq	K512(%rip), %rax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	192(%rax,%rcx,8), %rdi
	addq	%rdx, %rdi
	addq	-80(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%r12, %rax
	andq	%r13, %rax
	addq	%rax, %rdi
	movq	%r12, %rax
	movq	%r12, %rbp
	notq	%rax
	movq	%r15, %rbx
	rolq	$36, %rbx
	andq	%r11, %rax
	movq	%r11, %r13
	addq	%rax, %rdi
	movq	%r15, %rax
	rolq	$30, %rax
	xorq	%rbx, %rax
	movq	%r15, %rbx
	rolq	$25, %rbx
	xorq	%rax, %rbx
	movq	%rsi, %r12
	xorq	%r8, %r12
	andq	%r15, %r12
	movq	%rsi, %r11
	andq	%r8, %r11
	xorq	%r12, %r11
	addq	%r9, %rdi
	addq	%rbx, %r11
	movq	-128(%rsp), %rax                # 8-byte Reload
	movq	%rax, %r9
	rolq	$45, %r9
	movq	%rax, %rbx
	rolq	$3, %rbx
	addq	%rdi, %r10
	movq	%r10, (%rsp)                    # 8-byte Spill
	addq	%rdi, %r11
	xorq	%r9, %rbx
	movq	%rax, %rdi
	shrq	$6, %rdi
	xorq	%rbx, %rdi
	movq	-96(%rsp), %r9                  # 8-byte Reload
	addq	40(%rsp), %r9                   # 8-byte Folded Reload
	addq	%rdi, %r9
	movq	%r9, -96(%rsp)                  # 8-byte Spill
	leaq	K512(%rip), %rdi
	movq	200(%rdi,%rcx,8), %rdi
	movq	%rcx, %rax
	addq	%r9, %rdi
	addq	%r13, %rdi
	movq	%r10, %r9
	andq	%rbp, %r9
	addq	%r9, %rdi
	movq	%r10, %r9
	rolq	$50, %r9
	movq	%r10, %rbx
	rolq	$46, %rbx
	xorq	%r9, %rbx
	movq	%r10, %r9
	notq	%r9
	andq	%r14, %r9
	addq	%r9, %rdi
	movq	%r10, %r9
	rolq	$23, %r9
	xorq	%rbx, %r9
	movq	%r11, %rbx
	rolq	$36, %rbx
	movq	%r11, %r12
	rolq	$30, %r12
	xorq	%rbx, %r12
	movq	%r11, %rbx
	rolq	$25, %rbx
	xorq	%r12, %rbx
	addq	%r9, %rdi
	movq	%r15, %r9
	xorq	%rsi, %r9
	movq	%r15, %r13
	andq	%rsi, %r13
	movq	%rdx, -88(%rsp)                 # 8-byte Spill
	movq	%rdx, %r10
	rolq	$45, %r10
	andq	%r11, %r9
	xorq	%r9, %r13
	movq	%rdx, %r9
	rolq	$3, %r9
	addq	%rbx, %r13
	xorq	%r10, %r9
	movq	%r8, %rcx
	addq	%rdi, %rcx
	addq	%rdi, %r13
	movq	%rdx, %rdi
	shrq	$6, %rdi
	xorq	%r9, %rdi
	movq	-120(%rsp), %r10                # 8-byte Reload
	addq	-24(%rsp), %r10                 # 8-byte Folded Reload
	addq	%rdi, %r10
	movq	%r10, -120(%rsp)                # 8-byte Spill
	movq	%rcx, %rdi
	rolq	$50, %rdi
	movq	%rcx, %r9
	rolq	$46, %r9
	xorq	%rdi, %r9
	movq	%rcx, %rdi
	rolq	$23, %rdi
	xorq	%r9, %rdi
	leaq	K512(%rip), %r8
	movq	208(%r8,%rax,8), %r9
	movq	%rax, %rdx
	addq	%r10, %r9
	addq	%r14, %r9
	movq	%rcx, %r10
	movq	(%rsp), %rax                    # 8-byte Reload
	andq	%rax, %r10
	addq	%r10, %r9
	movq	%rcx, %r10
	notq	%r10
	movq	%r13, %rbx
	rolq	$36, %rbx
	andq	%rbp, %r10
	addq	%r10, %r9
	movq	%r13, %r10
	rolq	$30, %r10
	xorq	%rbx, %r10
	movq	%r13, %r12
	rolq	$25, %r12
	xorq	%r10, %r12
	movq	%r11, %r10
	xorq	%r15, %r10
	andq	%r13, %r10
	movq	%r11, %r8
	andq	%r15, %r8
	xorq	%r10, %r8
	addq	%rdi, %r9
	addq	%r12, %r8
	movq	-96(%rsp), %rbx                 # 8-byte Reload
	movq	%rbx, %rdi
	rolq	$45, %rdi
	movq	%rbx, %r10
	rolq	$3, %r10
	addq	%r9, %rsi
	addq	%r9, %r8
	xorq	%rdi, %r10
	movq	%rbx, %rdi
	shrq	$6, %rdi
	xorq	%r10, %rdi
	movq	-104(%rsp), %r9                 # 8-byte Reload
	addq	-32(%rsp), %r9                  # 8-byte Folded Reload
	addq	%rdi, %r9
	movq	%r9, -104(%rsp)                 # 8-byte Spill
	leaq	K512(%rip), %rdi
	movq	%rdx, %r14
	movq	216(%rdi,%rdx,8), %rdi
	addq	%r9, %rdi
	addq	%rbp, %rdi
	movq	%rsi, %r9
	andq	%rcx, %r9
	movq	%rcx, %rdx
	addq	%r9, %rdi
	movq	%rsi, %r9
	rolq	$50, %r9
	movq	%rsi, %r10
	rolq	$46, %r10
	xorq	%r9, %r10
	movq	%rsi, %r9
	notq	%r9
	andq	%rax, %r9
	addq	%r9, %rdi
	movq	%rsi, %r9
	rolq	$23, %r9
	xorq	%r10, %r9
	movq	%r8, %r10
	rolq	$36, %r10
	movq	%r8, %r12
	rolq	$30, %r12
	xorq	%r10, %r12
	movq	%r8, %r10
	rolq	$25, %r10
	xorq	%r12, %r10
	addq	%r9, %rdi
	movq	%r13, %r12
	xorq	%r11, %r12
	movq	%r13, %r9
	andq	%r11, %r9
	movq	-120(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, %rbp
	rolq	$45, %rbp
	andq	%r8, %r12
	xorq	%r12, %r9
	movq	%rcx, %r12
	rolq	$3, %r12
	addq	%r10, %r9
	xorq	%rbp, %r12
	addq	%rdi, %r15
	addq	%rdi, %r9
	movq	%rcx, %rdi
	shrq	$6, %rdi
	xorq	%r12, %rdi
	movq	-112(%rsp), %rbx                # 8-byte Reload
	addq	-40(%rsp), %rbx                 # 8-byte Folded Reload
	addq	%rdi, %rbx
	movq	%rbx, -112(%rsp)                # 8-byte Spill
	movq	%r15, %rdi
	rolq	$50, %rdi
	movq	%r15, %r10
	rolq	$46, %r10
	xorq	%rdi, %r10
	movq	%r15, %r12
	rolq	$23, %r12
	xorq	%r10, %r12
	leaq	K512(%rip), %rdi
	movq	224(%rdi,%r14,8), %r10
	movq	%r14, %rcx
	addq	%rbx, %r10
	addq	%rax, %r10
	movq	%r11, %rax
	movq	%r15, %rdi
	andq	%rsi, %rdi
	addq	%rdi, %r10
	movq	%r15, %rdi
	notq	%rdi
	movq	%r9, %rbp
	rolq	$36, %rbp
	movq	%rdx, %r14
	andq	%rdx, %rdi
	addq	%rdi, %r10
	movq	%r9, %rdi
	rolq	$30, %rdi
	xorq	%rbp, %rdi
	movq	%r9, %rbp
	rolq	$25, %rbp
	xorq	%rdi, %rbp
	movq	%r8, %rbx
	xorq	%r13, %rbx
	andq	%r9, %rbx
	movq	%r8, %rdi
	andq	%r13, %rdi
	xorq	%rbx, %rdi
	addq	%r12, %r10
	addq	%rbp, %rdi
	movq	-104(%rsp), %rdx                # 8-byte Reload
	movq	%rdx, %rbx
	rolq	$45, %rbx
	movq	%rdx, %r12
	rolq	$3, %r12
	addq	%r10, %rax
	addq	%r10, %rdi
	xorq	%rbx, %r12
	movq	%rdx, %r10
	shrq	$6, %r10
	xorq	%r12, %r10
	movq	48(%rsp), %rdx                  # 8-byte Reload
	addq	-56(%rsp), %rdx                 # 8-byte Folded Reload
	addq	%r10, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	leaq	K512(%rip), %r10
	movq	232(%r10,%rcx,8), %r10
	movq	%rcx, %r11
	addq	%rdx, %r10
	addq	%r14, %r10
	movq	%rax, %rbx
	andq	%r15, %rbx
	addq	%rbx, %r10
	movq	%rax, %rbx
	rolq	$50, %rbx
	movq	%rax, %r12
	rolq	$46, %r12
	xorq	%rbx, %r12
	movq	%rax, %rbx
	notq	%rbx
	andq	%rsi, %rbx
	addq	%rbx, %r10
	movq	%rax, %rbx
	rolq	$23, %rbx
	xorq	%r12, %rbx
	movq	%rdi, %r12
	rolq	$36, %r12
	movq	%rdi, %rbp
	rolq	$30, %rbp
	xorq	%r12, %rbp
	movq	%rdi, %r12
	rolq	$25, %r12
	xorq	%rbp, %r12
	addq	%rbx, %r10
	movq	%r9, %rbp
	xorq	%r8, %rbp
	movq	%r9, %r14
	andq	%r8, %r14
	movq	-112(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, %rbx
	rolq	$45, %rbx
	andq	%rdi, %rbp
	xorq	%rbp, %r14
	movq	%rcx, %rbp
	rolq	$3, %rbp
	addq	%r12, %r14
	xorq	%rbx, %rbp
	addq	%r10, %r13
	addq	%r10, %r14
	movq	%rcx, %r10
	shrq	$6, %r10
	xorq	%rbp, %r10
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	addq	-128(%rsp), %rcx                # 8-byte Folded Reload
	addq	%r10, %rcx
	movq	%rcx, -72(%rsp)                 # 8-byte Spill
	movq	%r13, %r10
	rolq	$50, %r10
	movq	%r13, %rbx
	rolq	$46, %rbx
	xorq	%r10, %rbx
	movq	%r13, %r10
	rolq	$23, %r10
	xorq	%rbx, %r10
	leaq	K512(%rip), %rbx
	movq	%r11, %rdx
	movq	240(%rbx,%r11,8), %rbx
	addq	%rcx, %rbx
	addq	%rsi, %rbx
	movq	%r13, %r11
	andq	%rax, %r11
	addq	%r11, %rbx
	movq	%r13, %r11
	notq	%r11
	movq	%r14, %r12
	rolq	$36, %r12
	andq	%r15, %r11
	addq	%r11, %rbx
	movq	%r14, %r11
	rolq	$30, %r11
	xorq	%r12, %r11
	movq	%r14, %r12
	rolq	$25, %r12
	xorq	%r11, %r12
	movq	%rdi, %r11
	xorq	%r9, %r11
	andq	%r14, %r11
	movq	%rdi, %rbp
	andq	%r9, %rbp
	xorq	%r11, %rbp
	addq	%r10, %rbx
	addq	%r12, %rbp
	leaq	K512(%rip), %rcx
	movq	48(%rsp), %r12                  # 8-byte Reload
	movq	%r12, %r10
	rolq	$45, %r10
	movq	%r12, %r11
	rolq	$3, %r11
	addq	%rbx, %r8
	addq	%rbx, %rbp
	xorq	%r10, %r11
	movq	%r12, %r10
	movq	%r12, %rsi
	shrq	$6, %r10
	xorq	%r11, %r10
	movq	184(%rsp), %r12                 # 8-byte Reload
	addq	-88(%rsp), %r12                 # 8-byte Folded Reload
	addq	%r10, %r12
	movq	248(%rcx,%rdx,8), %r10
	addq	%r12, %r10
	addq	%r15, %r10
	movq	%r8, %r11
	andq	%r13, %r11
	addq	%r11, %r10
	movq	%r8, %r11
	rolq	$50, %r11
	movq	%r8, %rbx
	rolq	$46, %rbx
	xorq	%r11, %rbx
	movq	%r8, %r11
	notq	%r11
	andq	%rax, %r11
	addq	%r11, %r10
	movq	%r8, %r11
	rolq	$23, %r11
	xorq	%rbx, %r11
	movq	%rbp, %rbx
	rolq	$36, %rbx
	movq	%rbp, %r15
	rolq	$30, %r15
	xorq	%rbx, %r15
	movq	%rbp, %rbx
	rolq	$25, %rbx
	xorq	%r15, %rbx
	addq	%r11, %r10
	movq	%r14, %r11
	xorq	%rdi, %r11
	movq	%rbp, %r15
	andq	%rbp, %r11
	movq	%r14, %rbp
	andq	%rdi, %rbp
	xorq	%r11, %rbp
	addq	%rbx, %rbp
	addq	%r10, %r9
	addq	%r10, %rbp
	movq	-96(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	-104(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, -96(%rsp)                 # 8-byte Spill
	movq	-120(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	-112(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	movq	-128(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, -48(%rsp)                 # 8-byte Spill
	movq	%rsi, -128(%rsp)                # 8-byte Spill
	movq	%rdx, %rcx
	addq	$16, %rcx
	movq	-72(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, -112(%rsp)                # 8-byte Spill
	movq	%r12, -120(%rsp)                # 8-byte Spill
	movq	%rcx, %r11
	cmpq	$64, %rcx
	jb	.LBB51_3
# %bb.4:                                #   in Loop: Header=BB51_2 Depth=1
	movq	160(%rsp), %r10                 # 8-byte Reload
	addq	%rbp, %r10
	movq	152(%rsp), %rbx                 # 8-byte Reload
	addq	%r15, %rbx
	movq	144(%rsp), %r11                 # 8-byte Reload
	addq	%r14, %r11
	movq	136(%rsp), %rcx                 # 8-byte Reload
	addq	%rdi, %rcx
	movq	%rcx, %rdi
	movq	128(%rsp), %r14                 # 8-byte Reload
	addq	%r9, %r14
	movq	120(%rsp), %r15                 # 8-byte Reload
	addq	%r8, %r15
	movq	112(%rsp), %r8                  # 8-byte Reload
	addq	%r13, %r8
	movq	104(%rsp), %r9                  # 8-byte Reload
	addq	%rax, %r9
	movq	168(%rsp), %rsi                 # 8-byte Reload
	subq	$-128, %rsi
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	%r10, (%rax)
	movq	%rbx, 8(%rax)
	movq	%r11, 16(%rax)
	movq	%rcx, 24(%rax)
	movq	%r14, 32(%rax)
	movq	%r15, 40(%rax)
	movq	%r8, 48(%rax)
	movq	%r9, 56(%rax)
	movq	%r10, %rcx
	movq	176(%rsp), %rdx                 # 8-byte Reload
	decq	%rdx
	jne	.LBB51_2
.LBB51_5:
	addq	$208, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end51:
	.size	sha512_block_data_order, .Lfunc_end51-sha512_block_data_order
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	xorl	%ebp, %ebp
	leaq	message(%rip), %rbx
	leaq	out(%rip), %r14
	.p2align	4, 0x90
.LBB52_1:                               # =>This Inner Loop Header: Depth=1
	movl	%ebp, %eax
	andl	$15, %eax
	movl	$256, %esi                      # imm = 0x100
	subl	%eax, %esi
	movq	%rbx, %rdi
	movq	%r14, %rdx
	callq	SHA512
	incl	%ebp
	cmpl	$100, %ebp
	jne	.LBB52_1
# %bb.2:
	xorl	%eax, %eax
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.Lfunc_end52:
	.size	main, .Lfunc_end52-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"src/boringssl/crypto/mem.c"
	.size	.L.str, 27

	.type	SHA512.ctx,@object              # @SHA512.ctx
	.section	.secsep.secret,"aw",@progbits
	.p2align	3, 0x90
SHA512.ctx:
	.zero	216
	.size	SHA512.ctx, 216

	.type	message,@object                 # @message
	.globl	message
	.p2align	4, 0x90
message:
	.ascii	"\006\343\024\201\017\353`\233\331\021\372X\376m\347H\364\356\330|\005\030\375\351\211\022\240\023\340\353\2703\364\356\330|\005\030\375\351x+`\255D\326`\027\331\021\372X\376m\347H\364\356\330|\005\030\375\351\211\022\240\023\340\353\2703<\b\035\267\370\255\235\253\361\276\342\0253)\360\206^\002c\252\005\264\364\341^\002c\252\005\264\364\341x+`\255D\326`\027\331\021\372X\376m\347H<\b\035\267\370\255\235\253"
	.zero	128
	.size	message, 256

	.type	out,@object                     # @out
	.globl	out
	.p2align	4, 0x90
out:
	.zero	64
	.size	out, 64

	.type	K512,@object                    # @K512
	.section	.secsep.public.ro,"a",@progbits
	.p2align	4, 0x0
K512:
	.quad	4794697086780616226             # 0x428a2f98d728ae22
	.quad	8158064640168781261             # 0x7137449123ef65cd
	.quad	-5349999486874862801            # 0xb5c0fbcfec4d3b2f
	.quad	-1606136188198331460            # 0xe9b5dba58189dbbc
	.quad	4131703408338449720             # 0x3956c25bf348b538
	.quad	6480981068601479193             # 0x59f111f1b605d019
	.quad	-7908458776815382629            # 0x923f82a4af194f9b
	.quad	-6116909921290321640            # 0xab1c5ed5da6d8118
	.quad	-2880145864133508542            # 0xd807aa98a3030242
	.quad	1334009975649890238             # 0x12835b0145706fbe
	.quad	2608012711638119052             # 0x243185be4ee4b28c
	.quad	6128411473006802146             # 0x550c7dc3d5ffb4e2
	.quad	8268148722764581231             # 0x72be5d74f27b896f
	.quad	-9160688886553864527            # 0x80deb1fe3b1696b1
	.quad	-7215885187991268811            # 0x9bdc06a725c71235
	.quad	-4495734319001033068            # 0xc19bf174cf692694
	.quad	-1973867731355612462            # 0xe49b69c19ef14ad2
	.quad	-1171420211273849373            # 0xefbe4786384f25e3
	.quad	1135362057144423861             # 0xfc19dc68b8cd5b5
	.quad	2597628984639134821             # 0x240ca1cc77ac9c65
	.quad	3308224258029322869             # 0x2de92c6f592b0275
	.quad	5365058923640841347             # 0x4a7484aa6ea6e483
	.quad	6679025012923562964             # 0x5cb0a9dcbd41fbd4
	.quad	8573033837759648693             # 0x76f988da831153b5
	.quad	-7476448914759557205            # 0x983e5152ee66dfab
	.quad	-6327057829258317296            # 0xa831c66d2db43210
	.quad	-5763719355590565569            # 0xb00327c898fb213f
	.quad	-4658551843659510044            # 0xbf597fc7beef0ee4
	.quad	-4116276920077217854            # 0xc6e00bf33da88fc2
	.quad	-3051310485924567259            # 0xd5a79147930aa725
	.quad	489312712824947311              # 0x6ca6351e003826f
	.quad	1452737877330783856             # 0x142929670a0e6e70
	.quad	2861767655752347644             # 0x27b70a8546d22ffc
	.quad	3322285676063803686             # 0x2e1b21385c26c926
	.quad	5560940570517711597             # 0x4d2c6dfc5ac42aed
	.quad	5996557281743188959             # 0x53380d139d95b3df
	.quad	7280758554555802590             # 0x650a73548baf63de
	.quad	8532644243296465576             # 0x766a0abb3c77b2a8
	.quad	-9096487096722542874            # 0x81c2c92e47edaee6
	.quad	-7894198246740708037            # 0x92722c851482353b
	.quad	-6719396339535248540            # 0xa2bfe8a14cf10364
	.quad	-6333637450476146687            # 0xa81a664bbc423001
	.quad	-4446306890439682159            # 0xc24b8b70d0f89791
	.quad	-4076793802049405392            # 0xc76c51a30654be30
	.quad	-3345356375505022440            # 0xd192e819d6ef5218
	.quad	-2983346525034927856            # 0xd69906245565a910
	.quad	-860691631967231958             # 0xf40e35855771202a
	.quad	1182934255886127544             # 0x106aa07032bbd1b8
	.quad	1847814050463011016             # 0x19a4c116b8d2d0c8
	.quad	2177327727835720531             # 0x1e376c085141ab53
	.quad	2830643537854262169             # 0x2748774cdf8eeb99
	.quad	3796741975233480872             # 0x34b0bcb5e19b48a8
	.quad	4115178125766777443             # 0x391c0cb3c5c95a63
	.quad	5681478168544905931             # 0x4ed8aa4ae3418acb
	.quad	6601373596472566643             # 0x5b9cca4f7763e373
	.quad	7507060721942968483             # 0x682e6ff3d6b2b8a3
	.quad	8399075790359081724             # 0x748f82ee5defb2fc
	.quad	8693463985226723168             # 0x78a5636f43172f60
	.quad	-8878714635349349518            # 0x84c87814a1f0ab72
	.quad	-8302665154208450068            # 0x8cc702081a6439ec
	.quad	-8016688836872298968            # 0x90befffa23631e28
	.quad	-6606660893046293015            # 0xa4506cebde82bde9
	.quad	-4685533653050689259            # 0xbef9a3f7b2c67915
	.quad	-4147400797238176981            # 0xc67178f2e372532b
	.quad	-3880063495543823972            # 0xca273eceea26619c
	.quad	-3348786107499101689            # 0xd186b8c721c0c207
	.quad	-1523767162380948706            # 0xeada7dd6cde0eb1e
	.quad	-757361751448694408             # 0xf57d4f7fee6ed178
	.quad	500013540394364858              # 0x6f067aa72176fba
	.quad	748580250866718886              # 0xa637dc5a2c898a6
	.quad	1242879168328830382             # 0x113f9804bef90dae
	.quad	1977374033974150939             # 0x1b710b35131c471b
	.quad	2944078676154940804             # 0x28db77f523047d84
	.quad	3659926193048069267             # 0x32caab7b40c72493
	.quad	4368137639120453308             # 0x3c9ebe0a15c9bebc
	.quad	4836135668995329356             # 0x431d67c49c100d4c
	.quad	5532061633213252278             # 0x4cc5d4becb3e42b6
	.quad	6448918945643986474             # 0x597f299cfc657e2a
	.quad	6902733635092675308             # 0x5fcb6fab3ad6faec
	.quad	7801388544844847127             # 0x6c44198c4a475817
	.size	K512, 640

	.weak	OPENSSL_memory_alloc
	.weak	OPENSSL_memory_free
	.weak	sdallocx
	.weak	OPENSSL_memory_get_size
	.ident	"clang version 16.0.6 (https://github.com/llvm/llvm-project.git 7cbf1a2591520c2491aa35339f227775f4d3adf6)"
	.section	".note.GNU-stack","",@progbits
