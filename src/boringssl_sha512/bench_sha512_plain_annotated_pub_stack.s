	.text
	.file	"bench_sha512_plain_annotated.c"
	.globl	OPENSSL_cleanse                 # -- Begin function OPENSSL_cleanse
	.p2align	4, 0x90
	.type	OPENSSL_cleanse,@function
OPENSSL_cleanse:                        # @OPENSSL_cleanse
# %bb.0:
	pushq	%rbx
	movq	%rdi, %rbx
	testq	%rsi, %rsi
	je	.LBB0_2
# %bb.1:
	movq	%rsi, %rdx
	movq	%rbx, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB0_2:
	#APP
	#NO_APP
	popq	%rbx
	retq
.Lfunc_end0:
	.size	OPENSSL_cleanse, .Lfunc_end0-OPENSSL_cleanse
                                        # -- End function
	.globl	CRYPTO_memcmp                   # -- Begin function CRYPTO_memcmp
	.p2align	4, 0x90
	.type	CRYPTO_memcmp,@function
CRYPTO_memcmp:                          # @CRYPTO_memcmp
# %bb.0:
	testq	%rdx, %rdx
	je	.LBB1_1
# %bb.2:
	cmpq	$8, %rdx
	jae	.LBB1_4
# %bb.3:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	.LBB1_13
.LBB1_1:
	xorl	%eax, %eax
	retq
.LBB1_4:
	cmpq	$32, %rdx
	jae	.LBB1_6
# %bb.5:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	.LBB1_10
.LBB1_6:
	movq	%rdx, %rax
	andq	$-32, %rax
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	.p2align	4, 0x90
.LBB1_7:                                # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_7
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
	je	.LBB1_14
# %bb.9:
	testb	$24, %dl
	je	.LBB1_13
.LBB1_10:
	movq	%rax, %r8
	movq	%rdx, %rax
	andq	$-8, %rax
	movzbl	%cl, %ecx
	movd	%ecx, %xmm0
	.p2align	4, 0x90
.LBB1_11:                               # =>This Inner Loop Header: Depth=1
	movq	(%rsi,%r8), %rcx
	xorq	(%rdi,%r8), %rcx
	movq	%rcx, %xmm1
	por	%xmm1, %xmm0
	addq	$8, %r8
	cmpq	%r8, %rax
	jne	.LBB1_11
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
	je	.LBB1_14
	.p2align	4, 0x90
.LBB1_13:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi,%rax), %r8d
	xorb	(%rdi,%rax), %r8b
	orb	%r8b, %cl
	incq	%rax
	cmpq	%rax, %rdx
	jne	.LBB1_13
.LBB1_14:
	movzbl	%cl, %eax
	retq
.Lfunc_end1:
	.size	CRYPTO_memcmp, .Lfunc_end1-CRYPTO_memcmp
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
	movups	%xmm0, 80(%rdi)
	movups	%xmm0, 96(%rdi)
	movups	%xmm0, 112(%rdi)
	movups	%xmm0, 128(%rdi)
	movups	%xmm0, 144(%rdi)
	movups	%xmm0, 160(%rdi)
	movups	%xmm0, 176(%rdi)
	movups	%xmm0, 192(%rdi)
	movl	$1, %eax
	retq
.Lfunc_end2:
	.size	SHA512_Init, .Lfunc_end2-SHA512_Init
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
	je	.LBB3_12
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
	je	.LBB3_7
# %bb.2:
	movl	$128, %r13d
	subq	%rdi, %r13
	cmpq	%rbx, %r13
	jbe	.LBB3_4
# %bb.3:
	addq	%rdi, %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	addl	208(%r14), %ebx
	jmp	.LBB3_11
.LBB3_4:
	cmpl	$128, %edi
	je	.LBB3_6
# %bb.5:
	addq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
.LBB3_6:
	movl	$0, 208(%r14)
	subq	%r13, %rbx
	addq	%r13, %r15
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
.LBB3_7:
	cmpq	$128, %rbx
	jb	.LBB3_9
# %bb.8:
	movq	%rbx, %rdx
	shrq	$7, %rdx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	addq	%rbx, %r15
	andl	$127, %ebx
	subq	%rbx, %r15
.LBB3_9:
	testq	%rbx, %rbx
	je	.LBB3_12
# %bb.10:
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB3_11:
	movl	%ebx, 208(%r14)
.LBB3_12:
	movl	$1, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end3:
	.size	SHA512_Update, .Lfunc_end3-SHA512_Update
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
	subq	$88, %rsp
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	testq	%rdx, %rdx
	je	.LBB4_5
# %bb.1:
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %r12
	movq	8(%rax), %r14
	movq	16(%rax), %rdi
	movq	24(%rax), %r8
	movq	32(%rax), %r15
	movq	40(%rax), %r10
	movq	48(%rax), %rbp
	movq	56(%rax), %r11
	.p2align	4, 0x90
.LBB4_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_3 Depth 2
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movq	(%rsi), %rax
	bswapq	%rax
	movq	%rax, %r9
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	%r15, %rax
	rolq	$50, %rax
	movq	%r15, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%r15, %rdx
	rolq	$23, %rdx
	xorq	%rcx, %rdx
	movq	%r10, %rcx
	andq	%r15, %rcx
	movq	%r15, %rax
	notq	%rax
	andq	%rbp, %rax
	addq	%rcx, %rax
	addq	%r11, %rax
	addq	%rdx, %rax
	addq	%r9, %rax
	addq	K512(%rip), %rax
	movq	8(%rsi), %r9
	movq	%r12, %rcx
	rolq	$36, %rcx
	movq	%r12, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%r12, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%rdi, %rdx
	xorq	%r14, %rdx
	andq	%r12, %rdx
	movq	%rdi, %rbx
	andq	%r14, %rbx
	xorq	%rdx, %rbx
	bswapq	%r9
	addq	%rax, %r8
	movq	%r8, %rdx
	rolq	$50, %rdx
	addq	%rcx, %rbx
	movq	%r8, %rcx
	rolq	$46, %rcx
	xorq	%rdx, %rcx
	movq	%r8, %rdx
	rolq	$23, %rdx
	xorq	%rcx, %rdx
	movq	%r8, %rcx
	andq	%r15, %rcx
	movq	%r8, %r11
	notq	%r8
	andq	%r10, %r8
	addq	%rbp, %rcx
	addq	%r8, %rcx
	movq	%r9, 24(%rsp)                   # 8-byte Spill
	addq	%r9, %rcx
	addq	%rdx, %rcx
	addq	K512+8(%rip), %rcx
	addq	%rax, %rbx
	movq	%rbx, %rax
	rolq	$36, %rax
	movq	%rbx, %rdx
	rolq	$30, %rdx
	movq	%rbx, %r8
	rolq	$25, %r8
	xorq	%rax, %rdx
	xorq	%rdx, %r8
	movq	%r14, %rdx
	xorq	%r12, %rdx
	andq	%rbx, %rdx
	movq	%r14, %rax
	andq	%r12, %rax
	xorq	%rdx, %rax
	addq	%r8, %rax
	movq	%rsi, %rdx
	movq	16(%rsi), %rsi
	movq	%rdx, %r13
	bswapq	%rsi
	addq	%rcx, %rdi
	movq	%rdi, %rdx
	rolq	$50, %rdx
	addq	%rcx, %rax
	movq	%rdi, %rcx
	rolq	$46, %rcx
	xorq	%rdx, %rcx
	movq	%rdi, %r8
	rolq	$23, %r8
	xorq	%rcx, %r8
	movq	%rdi, %rdx
	andq	%r11, %rdx
	movq	%rdi, %rcx
	notq	%rcx
	andq	%r15, %rcx
	addq	%r10, %rdx
	addq	%rcx, %rdx
	movq	%rsi, 8(%rsp)                   # 8-byte Spill
	addq	%rsi, %rdx
	addq	%r8, %rdx
	addq	K512+16(%rip), %rdx
	movq	%rax, %rcx
	rolq	$36, %rcx
	movq	%rax, %r8
	rolq	$30, %r8
	xorq	%rcx, %r8
	movq	%rax, %r9
	rolq	$25, %r9
	xorq	%r8, %r9
	movq	%rbx, %r8
	xorq	%r12, %r8
	andq	%rax, %r8
	movq	%rbx, %rcx
	andq	%r12, %rcx
	xorq	%r8, %rcx
	movq	24(%r13), %rbp
	bswapq	%rbp
	addq	%rdx, %r14
	movq	%r14, %r8
	rolq	$50, %r8
	addq	%r9, %rcx
	movq	%r14, %r9
	rolq	$46, %r9
	xorq	%r8, %r9
	movq	%r14, %r10
	rolq	$23, %r10
	xorq	%r9, %r10
	movq	%r14, %r8
	andq	%rdi, %r8
	addq	%r15, %r8
	movq	%r14, %r9
	notq	%r9
	andq	%r11, %r9
	addq	%r9, %r8
	addq	%rbp, %r8
	addq	%r10, %r8
	addq	K512+24(%rip), %r8
	addq	%rdx, %rcx
	movq	%rcx, %rdx
	rolq	$36, %rdx
	movq	%rcx, %r9
	rolq	$30, %r9
	movq	%rcx, %r10
	rolq	$25, %r10
	xorq	%rdx, %r9
	xorq	%r9, %r10
	movq	%rax, %r9
	xorq	%rbx, %r9
	andq	%rcx, %r9
	movq	%rax, %rdx
	andq	%rbx, %rdx
	xorq	%r9, %rdx
	addq	%r10, %rdx
	movq	32(%r13), %rsi
	bswapq	%rsi
	addq	%r8, %r12
	movq	%r12, %r9
	rolq	$50, %r9
	addq	%r8, %rdx
	movq	%r12, %r8
	rolq	$46, %r8
	xorq	%r9, %r8
	movq	%r12, %r9
	rolq	$23, %r9
	xorq	%r8, %r9
	movq	%r12, %r8
	andq	%r14, %r8
	addq	%r11, %r8
	movq	%r12, %r10
	notq	%r10
	andq	%rdi, %r10
	addq	%r10, %r8
	movq	%rsi, -88(%rsp)                 # 8-byte Spill
	addq	%rsi, %r8
	addq	%r9, %r8
	addq	K512+32(%rip), %r8
	movq	%rdx, %r9
	rolq	$36, %r9
	movq	%rdx, %r10
	rolq	$30, %r10
	xorq	%r9, %r10
	movq	%rdx, %r11
	rolq	$25, %r11
	xorq	%r10, %r11
	movq	%rcx, %r10
	xorq	%rax, %r10
	andq	%rdx, %r10
	movq	%rcx, %r9
	andq	%rax, %r9
	xorq	%r10, %r9
	addq	%r11, %r9
	addq	%r8, %rbx
	addq	%r8, %r9
	movq	%rbx, %r8
	rolq	$50, %r8
	movq	%rbx, %r10
	rolq	$46, %r10
	xorq	%r8, %r10
	movq	%rbx, %r11
	rolq	$23, %r11
	xorq	%r10, %r11
	movq	40(%r13), %r10
	movq	%r13, %rsi
	bswapq	%r10
	movq	%rbx, %r8
	andq	%r12, %r8
	addq	%rdi, %r8
	movq	%rbx, %rdi
	notq	%rdi
	andq	%r14, %rdi
	addq	%rdi, %r8
	movq	%r9, %rdi
	rolq	$36, %rdi
	movq	%r10, -48(%rsp)                 # 8-byte Spill
	addq	%r10, %r8
	movq	%r9, %r10
	rolq	$30, %r10
	addq	%r11, %r8
	movq	%r9, %r11
	rolq	$25, %r11
	xorq	%rdi, %r10
	xorq	%r10, %r11
	movq	%rdx, %r10
	xorq	%rcx, %r10
	andq	%r9, %r10
	movq	%rdx, %rdi
	andq	%rcx, %rdi
	xorq	%r10, %rdi
	addq	%r11, %rdi
	addq	K512+40(%rip), %r8
	addq	%r8, %rax
	addq	%r8, %rdi
	movq	%rax, %r8
	rolq	$50, %r8
	movq	%rax, %r10
	rolq	$46, %r10
	xorq	%r8, %r10
	movq	%rax, %r11
	rolq	$23, %r11
	xorq	%r10, %r11
	movq	%rax, %r8
	andq	%rbx, %r8
	addq	%r14, %r8
	movq	%rax, %r10
	notq	%r10
	andq	%r12, %r10
	addq	%r10, %r8
	movq	48(%r13), %r10
	bswapq	%r10
	movq	%r10, -32(%rsp)                 # 8-byte Spill
	addq	%r10, %r8
	addq	%r11, %r8
	movq	%rdi, %r11
	rolq	$36, %r11
	movq	%rdi, %r10
	rolq	$30, %r10
	xorq	%r11, %r10
	movq	%rdi, %r11
	rolq	$25, %r11
	xorq	%r10, %r11
	movq	%r9, %r10
	xorq	%rdx, %r10
	andq	%rdi, %r10
	movq	%r12, %r14
	movq	%r9, %r15
	andq	%rdx, %r15
	xorq	%r10, %r15
	addq	%r11, %r15
	movq	%r15, %r12
	addq	K512+48(%rip), %r8
	addq	%r8, %rcx
	movq	%rcx, %r10
	rolq	$50, %r10
	addq	%r8, %r12
	movq	%rcx, %r8
	rolq	$46, %r8
	xorq	%r10, %r8
	movq	%rcx, %r10
	rolq	$23, %r10
	xorq	%r8, %r10
	movq	%rcx, %r8
	andq	%rax, %r8
	addq	%r14, %r8
	movq	%rcx, %r11
	notq	%r11
	andq	%rbx, %r11
	addq	%r11, %r8
	movq	56(%r13), %r11
	bswapq	%r11
	movq	%r11, (%rsp)                    # 8-byte Spill
	addq	%r11, %r8
	addq	%r10, %r8
	movq	%r12, %r10
	rolq	$36, %r10
	movq	%r12, %r11
	rolq	$30, %r11
	xorq	%r10, %r11
	movq	%r12, %r14
	rolq	$25, %r14
	xorq	%r11, %r14
	movq	%rdi, %r11
	xorq	%r9, %r11
	andq	%r12, %r11
	movq	%rdi, %r13
	andq	%r9, %r13
	xorq	%r11, %r13
	addq	K512+56(%rip), %r8
	addq	%r8, %rdx
	movq	%rdx, %r11
	rolq	$50, %r11
	addq	%r14, %r13
	movq	%rdx, %r14
	rolq	$46, %r14
	addq	%r8, %r13
	movq	%rdx, %r15
	rolq	$23, %r15
	xorq	%r11, %r14
	xorq	%r14, %r15
	movq	%rdx, %r8
	andq	%rcx, %r8
	addq	%rbx, %r8
	movq	%rdx, %r11
	notq	%r11
	andq	%rax, %r11
	addq	%r11, %r8
	movq	%rsi, %r10
	movq	64(%rsi), %rsi
	bswapq	%rsi
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	addq	%rsi, %r8
	movq	%r13, %r11
	rolq	$36, %r11
	addq	%r15, %r8
	movq	%r13, %rbx
	rolq	$30, %rbx
	xorq	%r11, %rbx
	movq	%r13, %rsi
	rolq	$25, %rsi
	xorq	%rbx, %rsi
	movq	%r12, %r15
	movq	%r12, %rbx
	xorq	%rdi, %rbx
	andq	%r13, %rbx
	andq	%rdi, %r12
	xorq	%rbx, %r12
	addq	%rsi, %r12
	addq	K512+64(%rip), %r8
	addq	%r8, %r9
	addq	%r8, %r12
	movq	%r9, %r8
	rolq	$50, %r8
	movq	%r9, %rsi
	rolq	$46, %rsi
	xorq	%r8, %rsi
	movq	%r9, %rbx
	rolq	$23, %rbx
	xorq	%rsi, %rbx
	movq	72(%r10), %r14
	bswapq	%r14
	movq	%r9, %r8
	andq	%rdx, %r8
	addq	%rax, %r8
	movq	%r9, %rax
	notq	%rax
	andq	%rcx, %rax
	addq	%rax, %r8
	movq	%r12, %rax
	rolq	$36, %rax
	movq	%r14, 16(%rsp)                  # 8-byte Spill
	addq	%r14, %r8
	movq	%r12, %r14
	rolq	$30, %r14
	addq	%rbx, %r8
	movq	%r12, %rbx
	rolq	$25, %rbx
	xorq	%rax, %r14
	xorq	%r14, %rbx
	movq	%r13, %rax
	xorq	%r15, %rax
	andq	%r12, %rax
	movq	%r13, %rsi
	andq	%r15, %rsi
	xorq	%rax, %rsi
	addq	%rbx, %rsi
	addq	K512+72(%rip), %r8
	addq	%r8, %rdi
	addq	%r8, %rsi
	movq	%rdi, %rax
	rolq	$50, %rax
	movq	%rdi, %r8
	rolq	$46, %r8
	xorq	%rax, %r8
	movq	%rdi, %rbx
	rolq	$23, %rbx
	xorq	%r8, %rbx
	movq	%rdi, %rax
	andq	%r9, %rax
	addq	%rcx, %rax
	movq	%rdi, %rcx
	notq	%rcx
	andq	%rdx, %rcx
	addq	%rcx, %rax
	movq	80(%r10), %rcx
	bswapq	%rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	addq	%rcx, %rax
	addq	%rbx, %rax
	movq	%rsi, %rcx
	rolq	$36, %rcx
	movq	%rsi, %r8
	rolq	$30, %r8
	xorq	%rcx, %r8
	movq	%rsi, %rcx
	rolq	$25, %rcx
	xorq	%r8, %rcx
	movq	%r12, %r8
	xorq	%r13, %r8
	andq	%rsi, %r8
	movq	%r12, %rbx
	andq	%r13, %rbx
	xorq	%r8, %rbx
	addq	%rcx, %rbx
	addq	K512+80(%rip), %rax
	addq	%rax, %r15
	movq	%r15, %rcx
	rolq	$50, %rcx
	addq	%rax, %rbx
	movq	%r15, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%r15, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%r15, %rax
	andq	%rdi, %rax
	addq	%rdx, %rax
	movq	%r15, %rdx
	notq	%rdx
	andq	%r9, %rdx
	addq	%rdx, %rax
	movq	88(%r10), %rdx
	movq	%r10, %r14
	bswapq	%rdx
	movq	%rdx, -96(%rsp)                 # 8-byte Spill
	addq	%rdx, %rax
	addq	%rcx, %rax
	movq	%rbx, %rcx
	rolq	$36, %rcx
	movq	%rbx, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rbx, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%rsi, %rdx
	xorq	%r12, %rdx
	andq	%rbx, %rdx
	movq	%rsi, %r11
	andq	%r12, %r11
	xorq	%rdx, %r11
	addq	K512+88(%rip), %rax
	addq	%rax, %r13
	movq	%r13, %rdx
	rolq	$50, %rdx
	addq	%rcx, %r11
	movq	%r13, %rcx
	rolq	$46, %rcx
	addq	%rax, %r11
	movq	%r13, %r8
	rolq	$23, %r8
	xorq	%rdx, %rcx
	xorq	%rcx, %r8
	movq	%r13, %rax
	andq	%r15, %rax
	addq	%r9, %rax
	movq	%r13, %rcx
	notq	%rcx
	andq	%rdi, %rcx
	addq	%rcx, %rax
	movq	96(%r10), %rcx
	bswapq	%rcx
	movq	%rcx, -112(%rsp)                # 8-byte Spill
	addq	%rcx, %rax
	movq	%r11, %rcx
	rolq	$36, %rcx
	addq	%r8, %rax
	movq	%r11, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%r11, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%rbx, %rdx
	xorq	%rsi, %rdx
	andq	%r11, %rdx
	movq	%rbx, %r9
	andq	%rsi, %r9
	xorq	%rdx, %r9
	addq	%rcx, %r9
	addq	K512+96(%rip), %rax
	addq	%rax, %r12
	addq	%rax, %r9
	movq	%r12, %rax
	rolq	$50, %rax
	movq	%r12, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%r12, %rdx
	rolq	$23, %rdx
	xorq	%rcx, %rdx
	movq	104(%r14), %r8
	bswapq	%r8
	movq	%r12, %rax
	andq	%r13, %rax
	addq	%rdi, %rax
	movq	%r12, %rcx
	notq	%rcx
	andq	%r15, %rcx
	addq	%rcx, %rax
	movq	%r9, %rcx
	rolq	$36, %rcx
	movq	%r8, -8(%rsp)                   # 8-byte Spill
	addq	%r8, %rax
	movq	%r9, %rdi
	rolq	$30, %rdi
	addq	%rdx, %rax
	movq	%r9, %rdx
	rolq	$25, %rdx
	xorq	%rcx, %rdi
	xorq	%rdi, %rdx
	movq	%r11, %rcx
	xorq	%rbx, %rcx
	andq	%r9, %rcx
	movq	%r11, %r10
	andq	%rbx, %r10
	xorq	%rcx, %r10
	addq	%rdx, %r10
	addq	K512+104(%rip), %rax
	addq	%rax, %rsi
	addq	%rax, %r10
	movq	%rsi, %rax
	rolq	$50, %rax
	movq	%rsi, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%rsi, %rdx
	rolq	$23, %rdx
	xorq	%rcx, %rdx
	movq	%rsi, %rax
	andq	%r12, %rax
	addq	%r15, %rax
	movq	%rsi, %rcx
	notq	%rcx
	andq	%r13, %rcx
	addq	%rcx, %rax
	movq	112(%r14), %rcx
	bswapq	%rcx
	movq	%rcx, %r15
	addq	%rcx, %rax
	addq	%rdx, %rax
	movq	%r10, %rcx
	rolq	$36, %rcx
	movq	%r10, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%r10, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r9, %rdx
	xorq	%r11, %rdx
	andq	%r10, %rdx
	movq	%r9, %r8
	andq	%r11, %r8
	xorq	%rdx, %r8
	addq	%rcx, %r8
	addq	K512+112(%rip), %rax
	addq	%rax, %rbx
	movq	%rbx, %rcx
	rolq	$50, %rcx
	addq	%rax, %r8
	movq	%rbx, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%rbx, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%rbx, %rax
	movq	%rsi, -72(%rsp)                 # 8-byte Spill
	andq	%rsi, %rax
	addq	%r13, %rax
	movq	-128(%rsp), %r13                # 8-byte Reload
	movq	%rbx, %rsi
	movq	%rbx, %rdx
	notq	%rdx
	movq	%r12, -80(%rsp)                 # 8-byte Spill
	andq	%r12, %rdx
	addq	%rdx, %rax
	movq	%r14, %rdx
	movq	%r14, 56(%rsp)                  # 8-byte Spill
	movq	120(%r14), %rdx
	bswapq	%rdx
	movq	%rdx, -16(%rsp)                 # 8-byte Spill
	addq	%rdx, %rax
	addq	%rcx, %rax
	movq	%r8, %rcx
	rolq	$36, %rcx
	movq	%r8, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%r8, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r10, %rdx
	xorq	%r9, %rdx
	movq	%r8, %r14
	andq	%r8, %rdx
	movq	%r10, %rdi
	movq	%r9, -120(%rsp)                 # 8-byte Spill
	andq	%r9, %r10
	xorq	%rdx, %r10
	addq	K512+120(%rip), %rax
	addq	%rcx, %r10
	addq	%rax, %r11
	movq	%r11, %rbx
	addq	%rax, %r10
	movq	%r10, %rdx
	xorl	%r8d, %r8d
	.p2align	4, 0x90
.LBB4_3:                                #   Parent Loop BB4_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%r8, -128(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %r10                  # 8-byte Reload
	movq	%r10, %rax
	rorq	%rax
	movq	%r10, %rcx
	rolq	$56, %rcx
	xorq	%rax, %rcx
	movq	%r10, %rax
	shrq	$7, %rax
	xorq	%rcx, %rax
	movq	%rax, %r9
	movq	%r15, 48(%rsp)                  # 8-byte Spill
	movq	%r15, %rax
	rolq	$45, %rax
	movq	%r15, %rcx
	rolq	$3, %rcx
	xorq	%rax, %rcx
	movq	%r15, %rax
	shrq	$6, %rax
	xorq	%rcx, %rax
	addq	%r13, %rax
	addq	16(%rsp), %r9                   # 8-byte Folded Reload
	movq	%rbx, -56(%rsp)                 # 8-byte Spill
	movq	%rbx, %rcx
	rolq	$50, %rcx
	addq	%rax, %r9
	movq	%r9, -24(%rsp)                  # 8-byte Spill
	movq	%rbx, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%rbx, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%rsi, -40(%rsp)                 # 8-byte Spill
	andq	%rbx, %rsi
	addq	-80(%rsp), %rsi                 # 8-byte Folded Reload
	addq	%rcx, %rsi
	movq	%rbx, %rcx
	notq	%rcx
	movq	%rbp, %rbx
	andq	-72(%rsp), %rcx                 # 8-byte Folded Reload
	addq	%rsi, %rcx
	movq	%rdx, %rsi
	movq	%rdx, %rax
	rolq	$36, %rax
	rolq	$30, %rdx
	xorq	%rax, %rdx
	movq	%rsi, %rax
	movq	%rsi, -64(%rsp)                 # 8-byte Spill
	rolq	$25, %rax
	xorq	%rdx, %rax
	addq	%r9, %rcx
	leaq	K512(%rip), %rdx
	addq	128(%rdx,%r8,8), %rcx
	movq	%rdi, %rdx
	movq	%r14, %r13
	xorq	%r14, %rdx
	andq	%rsi, %rdx
	movq	%rdi, %r12
	andq	%r14, %r12
	xorq	%rdx, %r12
	movq	8(%rsp), %rsi                   # 8-byte Reload
	movq	%rsi, %rdx
	rorq	%rdx
	addq	%rax, %r12
	movq	%rsi, %r15
	rolq	$56, %r15
	movq	-120(%rsp), %r11                # 8-byte Reload
	addq	%rcx, %r11
	movq	%rbp, %r8
	rorq	%r8
	addq	%rcx, %r12
	movq	%rbp, %rcx
	rolq	$56, %rcx
	xorq	%rdx, %r15
	movq	-88(%rsp), %rax                 # 8-byte Reload
	movq	%rax, %r9
	rorq	%r9
	xorq	%r8, %rcx
	movq	%rax, %rdx
	rolq	$56, %rdx
	xorq	%r9, %rdx
	movq	-48(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %r14
	rorq	%r14
	movq	%r8, %r9
	rolq	$56, %r9
	xorq	%r14, %r9
	movq	%r8, %r14
	shrq	$7, %r14
	xorq	%r9, %r14
	addq	%rax, %r14
	shrq	$7, %rax
	xorq	%rdx, %rax
	addq	%rbp, %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	%rdi, %r9
	shrq	$7, %rbx
	xorq	%rcx, %rbx
	addq	%rsi, %rbx
	movq	%rsi, %rcx
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	%rax, %rdx
	rolq	$45, %rdx
	shrq	$7, %rcx
	movq	%rax, %r8
	rolq	$3, %r8
	xorq	%r15, %rcx
	xorq	%rdx, %r8
	shrq	$6, %rax
	xorq	%r8, %rax
	movq	%r10, %rdi
	addq	-104(%rsp), %rdi                # 8-byte Folded Reload
	addq	%rcx, %rdi
	addq	%rax, %rdi
	movq	%r11, %r15
	movq	%r11, %rax
	rolq	$50, %rax
	movq	%r11, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%r11, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%r11, %rcx
	movq	-56(%rsp), %rsi                 # 8-byte Reload
	andq	%rsi, %rcx
	addq	-72(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%r15, %rdx
	movq	%r15, -120(%rsp)                # 8-byte Spill
	notq	%rdx
	movq	-40(%rsp), %r10                 # 8-byte Reload
	andq	%r10, %rdx
	movq	%r12, %r8
	rolq	$36, %r8
	addq	%rdx, %rcx
	movq	%r12, %rdx
	rolq	$30, %rdx
	addq	%rax, %rcx
	movq	%r12, %rax
	rolq	$25, %rax
	xorq	%r8, %rdx
	xorq	%rdx, %rax
	movq	%r13, %rdx
	movq	-64(%rsp), %r11                 # 8-byte Reload
	xorq	%r11, %rdx
	andq	%r12, %rdx
	movq	%r12, %r8
	movq	%r13, %rbp
	andq	%r11, %rbp
	xorq	%rdx, %rbp
	addq	%rax, %rbp
	leaq	K512(%rip), %rax
	movq	-128(%rsp), %rdx                # 8-byte Reload
	addq	136(%rax,%rdx,8), %rcx
	addq	%rdi, %rcx
	addq	%rcx, %r9
	movq	-24(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rax
	rolq	$45, %rax
	addq	%rcx, %rbp
	movq	%r12, %rcx
	rolq	$3, %rcx
	xorq	%rax, %rcx
	movq	%r12, %rax
	shrq	$6, %rax
	xorq	%rcx, %rax
	addq	-96(%rsp), %rbx                 # 8-byte Folded Reload
	movq	%r9, %rcx
	rolq	$50, %rcx
	addq	%rax, %rbx
	movq	%r9, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%r9, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%r9, %rax
	andq	%r15, %rax
	addq	%r10, %rax
	movq	%r9, %rdx
	notq	%rdx
	andq	%rsi, %rdx
	addq	%rdx, %rax
	addq	%rcx, %rax
	movq	%rbp, %rcx
	rolq	$36, %rcx
	movq	%rbp, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rbp, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r8, %rdx
	xorq	%r11, %rdx
	andq	%rbp, %rdx
	movq	%r8, %r12
	movq	%r8, %r15
	andq	%r11, %r12
	xorq	%rdx, %r12
	leaq	K512(%rip), %rdx
	movq	-128(%rsp), %r8                 # 8-byte Reload
	addq	144(%rdx,%r8,8), %rax
	addq	%rcx, %r12
	addq	%rbx, %rax
	addq	%rax, %r13
	addq	%rax, %r12
	movq	%rdi, 24(%rsp)                  # 8-byte Spill
	movq	%rdi, %rax
	rolq	$45, %rax
	movq	%rdi, %rcx
	rolq	$3, %rcx
	xorq	%rax, %rcx
	movq	%rdi, %rax
	shrq	$6, %rax
	xorq	%rcx, %rax
	movq	-88(%rsp), %rdi                 # 8-byte Reload
	addq	-112(%rsp), %rdi                # 8-byte Folded Reload
	addq	%rax, %rdi
	movq	%r13, %rax
	rolq	$50, %rax
	movq	%r13, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%r13, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%r13, %rcx
	andq	%r9, %rcx
	addq	%rsi, %rcx
	movq	%r13, %rdx
	notq	%rdx
	movq	-120(%rsp), %r10                # 8-byte Reload
	andq	%r10, %rdx
	movq	%r12, %r8
	rolq	$36, %r8
	addq	%rdx, %rcx
	movq	%r12, %rdx
	rolq	$30, %rdx
	addq	%rax, %rcx
	movq	%r12, %rax
	rolq	$25, %rax
	xorq	%r8, %rdx
	xorq	%rdx, %rax
	movq	%rbp, %rdx
	xorq	%r15, %rdx
	andq	%r12, %rdx
	movq	%r12, %r8
	movq	%rbp, %rsi
	andq	%r15, %rsi
	xorq	%rdx, %rsi
	addq	%rax, %rsi
	leaq	K512(%rip), %rax
	movq	-128(%rsp), %rdx                # 8-byte Reload
	addq	152(%rax,%rdx,8), %rcx
	addq	%rdi, %rcx
	addq	%rcx, %r11
	movq	%rbx, 8(%rsp)                   # 8-byte Spill
	movq	%rbx, %rax
	rolq	$45, %rax
	addq	%rcx, %rsi
	movq	%rbx, %rcx
	rolq	$3, %rcx
	xorq	%rax, %rcx
	movq	%rbx, %rax
	shrq	$6, %rax
	xorq	%rcx, %rax
	addq	-8(%rsp), %r14                  # 8-byte Folded Reload
	movq	%r11, %rcx
	rolq	$50, %rcx
	addq	%rax, %r14
	movq	%r11, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%r11, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%r11, %rax
	andq	%r13, %rax
	addq	%r10, %rax
	movq	%r11, %rdx
	notq	%rdx
	andq	%r9, %rdx
	addq	%rdx, %rax
	addq	%rcx, %rax
	movq	%rsi, %r10
	movq	%rsi, %rcx
	rolq	$36, %rcx
	movq	%rsi, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rsi, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r12, %rdx
	xorq	%rbp, %rdx
	andq	%rsi, %rdx
	movq	%r11, %rbx
	andq	%rbp, %r12
	xorq	%rdx, %r12
	leaq	K512(%rip), %rdx
	movq	-128(%rsp), %rsi                # 8-byte Reload
	addq	160(%rdx,%rsi,8), %rax
	addq	%rcx, %r12
	addq	%r14, %rax
	addq	%rax, %r15
	addq	%rax, %r12
	movq	-32(%rsp), %rsi                 # 8-byte Reload
	movq	%rsi, %rax
	rorq	%rax
	movq	%rsi, %rcx
	rolq	$56, %rcx
	xorq	%rax, %rcx
	movq	%rsi, %rax
	shrq	$7, %rax
	movq	%rdi, -88(%rsp)                 # 8-byte Spill
	movq	%rdi, %rdx
	rolq	$45, %rdx
	xorq	%rcx, %rax
	movq	%rdi, %rcx
	rolq	$3, %rcx
	xorq	%rdx, %rcx
	movq	%rdi, %rdx
	shrq	$6, %rdx
	xorq	%rcx, %rdx
	movq	-48(%rsp), %rdi                 # 8-byte Reload
	addq	48(%rsp), %rdi                  # 8-byte Folded Reload
	movq	%r15, %r11
	movq	%r15, %rcx
	rolq	$50, %rcx
	addq	%rax, %rdi
	movq	%r15, %rax
	rolq	$46, %rax
	addq	%rdx, %rdi
	movq	%rdi, -48(%rsp)                 # 8-byte Spill
	movq	%r15, %rdx
	rolq	$23, %rdx
	xorq	%rcx, %rax
	xorq	%rax, %rdx
	movq	%r15, %rax
	andq	%rbx, %rax
	movq	%rbx, %r15
	movq	%rbx, -64(%rsp)                 # 8-byte Spill
	addq	%r9, %rax
	movq	%r11, %rcx
	movq	%r11, -120(%rsp)                # 8-byte Spill
	notq	%rcx
	andq	%r13, %rcx
	addq	%rcx, %rax
	movq	%r12, %rcx
	rolq	$36, %rcx
	addq	%rdx, %rax
	movq	%r12, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%r12, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r10, %rdx
	xorq	%r8, %rdx
	andq	%r12, %rdx
	movq	%r10, %r9
	andq	%r8, %r9
	xorq	%rdx, %r9
	addq	%rcx, %r9
	leaq	K512(%rip), %rcx
	movq	-128(%rsp), %rdx                # 8-byte Reload
	addq	168(%rcx,%rdx,8), %rax
	addq	%rdi, %rax
	addq	%rax, %rbp
	addq	%rax, %r9
	movq	(%rsp), %rdx                    # 8-byte Reload
	movq	%rdx, %rax
	rorq	%rax
	movq	%rdx, %rcx
	rolq	$56, %rcx
	xorq	%rax, %rcx
	movq	%r14, -40(%rsp)                 # 8-byte Spill
	movq	%r14, %rax
	rolq	$45, %rax
	shrq	$7, %rdx
	movq	%r14, %rdi
	rolq	$3, %rdi
	xorq	%rcx, %rdx
	xorq	%rax, %rdi
	shrq	$6, %r14
	xorq	%rdi, %r14
	addq	-16(%rsp), %rsi                 # 8-byte Folded Reload
	addq	%rdx, %rsi
	addq	%r14, %rsi
	movq	%rsi, %rbx
	movq	%rsi, -32(%rsp)                 # 8-byte Spill
	movq	%rbp, %rax
	rolq	$50, %rax
	movq	%rbp, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%rbp, %rdx
	rolq	$23, %rdx
	xorq	%rcx, %rdx
	movq	%rbp, %rax
	andq	%r11, %rax
	addq	%r13, %rax
	movq	%rbp, %rcx
	movq	%rbp, %r13
	notq	%rcx
	andq	%r15, %rcx
	movq	%r9, %rsi
	rolq	$36, %rsi
	addq	%rcx, %rax
	movq	%r9, %rcx
	rolq	$30, %rcx
	addq	%rdx, %rax
	movq	%r9, %rdx
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	rolq	$25, %rdx
	xorq	%rsi, %rcx
	xorq	%rcx, %rdx
	leaq	K512(%rip), %rcx
	movq	-128(%rsp), %rsi                # 8-byte Reload
	addq	176(%rcx,%rsi,8), %rax
	movq	%r12, -80(%rsp)                 # 8-byte Spill
	movq	%r12, %rsi
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	xorq	%r10, %rsi
	andq	%r9, %rsi
	movq	%r12, %r15
	andq	%r10, %r15
	movq	40(%rsp), %r12                  # 8-byte Reload
	movq	%r12, %rcx
	rorq	%rcx
	xorq	%rsi, %r15
	movq	%r12, %rbp
	rolq	$56, %rbp
	addq	%rdx, %r15
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movq	%rsi, %rdx
	rorq	%rdx
	addq	%rbx, %rax
	movq	%rsi, %r14
	movq	%rsi, %r10
	rolq	$56, %r14
	addq	%rax, %r8
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	movq	-104(%rsp), %r11                # 8-byte Reload
	movq	%r11, %r8
	rorq	%r8
	addq	%rax, %r15
	movq	%r11, %rsi
	movq	%r11, %rbx
	rolq	$56, %rsi
	xorq	%rcx, %rbp
	movq	-96(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, %rax
	rorq	%rax
	xorq	%rdx, %r14
	movq	%rdi, %rcx
	rolq	$56, %rcx
	xorq	%r8, %rsi
	movq	-112(%rsp), %r11                # 8-byte Reload
	movq	%r11, %r8
	rorq	%r8
	xorq	%rax, %rcx
	movq	%r11, %rdx
	movq	%r11, %rax
	rolq	$56, %rdx
	xorq	%r8, %rdx
	movq	-8(%rsp), %r9                   # 8-byte Reload
	movq	%r9, %r8
	rorq	%r8
	movq	%r9, %r11
	rolq	$56, %r11
	xorq	%r8, %r11
	shrq	$7, %r9
	xorq	%r11, %r9
	addq	%rax, %r9
	movq	%r9, -56(%rsp)                  # 8-byte Spill
	shrq	$7, %rax
	xorq	%rdx, %rax
	addq	%rdi, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	shrq	$7, %rdi
	xorq	%rcx, %rdi
	addq	%rbx, %rdi
	movq	%rdi, -96(%rsp)                 # 8-byte Spill
	shrq	$7, %rbx
	xorq	%rsi, %rbx
	addq	%r10, %rbx
	movq	%rbx, -104(%rsp)                # 8-byte Spill
	movq	%r10, %r9
	shrq	$7, %r9
	xorq	%r14, %r9
	addq	24(%rsp), %r9                   # 8-byte Folded Reload
	addq	%r12, %r9
	shrq	$7, %r12
	xorq	%rbp, %r12
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rsi
	rolq	$45, %rsi
	movq	%rcx, %rdi
	rolq	$3, %rdi
	xorq	%rsi, %rdi
	movq	%rcx, %rsi
	shrq	$6, %rsi
	xorq	%rdi, %rsi
	movq	(%rsp), %rbx                    # 8-byte Reload
	addq	-24(%rsp), %rbx                 # 8-byte Folded Reload
	addq	%r12, %rbx
	addq	%rsi, %rbx
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, %rax
	rolq	$50, %rax
	movq	%rcx, %rsi
	rolq	$46, %rsi
	xorq	%rax, %rsi
	movq	%rcx, %rax
	rolq	$23, %rax
	xorq	%rsi, %rax
	movq	%rcx, %rsi
	andq	%r13, %rsi
	addq	-64(%rsp), %rsi                 # 8-byte Folded Reload
	movq	%rcx, %rdi
	movq	%rcx, %r12
	notq	%rdi
	movq	-120(%rsp), %rbp                # 8-byte Reload
	andq	%rbp, %rdi
	addq	%rdi, %rsi
	addq	%rax, %rsi
	movq	%r15, %r10
	movq	%r15, %rax
	rolq	$36, %rax
	movq	%r15, %rdi
	rolq	$30, %rdi
	xorq	%rax, %rdi
	movq	%r15, %r14
	rolq	$25, %r14
	xorq	%rdi, %r14
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, %rdi
	movq	-80(%rsp), %r11                 # 8-byte Reload
	xorq	%r11, %rdi
	andq	%r15, %rdi
	movq	%rdx, %rax
	andq	%r11, %rax
	xorq	%rdi, %rax
	addq	%r14, %rax
	leaq	K512(%rip), %rdi
	movq	-128(%rsp), %r14                # 8-byte Reload
	addq	184(%rdi,%r14,8), %rsi
	addq	%rbx, %rsi
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rdi
	rolq	$45, %rdi
	movq	-72(%rsp), %r8                  # 8-byte Reload
	addq	%rsi, %r8
	movq	%rcx, %r14
	rolq	$3, %r14
	addq	%rsi, %rax
	xorq	%rdi, %r14
	movq	%rcx, %rsi
	shrq	$6, %rsi
	xorq	%r14, %rsi
	movq	%r8, %rdi
	rolq	$50, %rdi
	addq	%rsi, %r9
	movq	%r8, %rsi
	rolq	$46, %rsi
	xorq	%rdi, %rsi
	movq	%r8, %rdi
	rolq	$23, %rdi
	xorq	%rsi, %rdi
	movq	%r8, %rsi
	andq	%r12, %rsi
	movq	%rbp, %rcx
	addq	%r9, %rcx
	addq	%rsi, %rcx
	movq	%r8, %rsi
	movq	%r8, %r14
	notq	%rsi
	andq	%r13, %rsi
	addq	%rsi, %rcx
	movq	%rax, %rsi
	rolq	$36, %rsi
	addq	%rdi, %rcx
	movq	%rax, %rdi
	rolq	$30, %rdi
	xorq	%rsi, %rdi
	movq	%rax, %rsi
	rolq	$25, %rsi
	xorq	%rdi, %rsi
	movq	%r15, %rdi
	xorq	%rdx, %rdi
	andq	%rax, %rdi
	movq	%r15, %r8
	andq	%rdx, %r8
	xorq	%rdi, %r8
	addq	%rsi, %r8
	leaq	K512(%rip), %rsi
	movq	-128(%rsp), %rdi                # 8-byte Reload
	addq	192(%rsi,%rdi,8), %rcx
	addq	%rcx, %r11
	addq	%rcx, %r8
	movq	%rbx, (%rsp)                    # 8-byte Spill
	movq	%rbx, %rsi
	rolq	$45, %rsi
	movq	%rbx, %rdi
	rolq	$3, %rdi
	xorq	%rsi, %rdi
	movq	%rbx, %rsi
	shrq	$6, %rsi
	xorq	%rdi, %rsi
	movq	-104(%rsp), %rbx                # 8-byte Reload
	addq	8(%rsp), %rbx                   # 8-byte Folded Reload
	addq	%rsi, %rbx
	movq	%rbx, -104(%rsp)                # 8-byte Spill
	movq	%r11, %rcx
	movq	%r11, %rsi
	rolq	$50, %rsi
	movq	%r11, %rdi
	rolq	$46, %rdi
	xorq	%rsi, %rdi
	movq	%r11, %rsi
	rolq	$23, %rsi
	xorq	%rdi, %rsi
	movq	%r11, %rdi
	andq	%r14, %rdi
	addq	%rbx, %r13
	addq	%rdi, %r13
	movq	%r11, %rdi
	movq	%r11, %r15
	notq	%rdi
	andq	%r12, %rdi
	addq	%rdi, %r13
	addq	%rsi, %r13
	movq	%r8, %rsi
	rolq	$36, %rsi
	movq	%r8, %rdi
	rolq	$30, %rdi
	xorq	%rsi, %rdi
	movq	%r8, %rsi
	rolq	$25, %rsi
	xorq	%rdi, %rsi
	movq	%rax, %rdi
	xorq	%r10, %rdi
	andq	%r8, %rdi
	movq	%r8, %rbx
	movq	%rax, %r8
	andq	%r10, %r8
	xorq	%rdi, %r8
	addq	%rsi, %r8
	leaq	K512(%rip), %rsi
	movq	-128(%rsp), %rdi                # 8-byte Reload
	addq	200(%rsi,%rdi,8), %r13
	addq	%r13, %rdx
	movq	%r9, %rsi
	rolq	$45, %rsi
	addq	%r13, %r8
	leaq	K512(%rip), %rbp
	movq	%r9, -64(%rsp)                  # 8-byte Spill
	movq	%r9, %rdi
	rolq	$3, %rdi
	xorq	%rsi, %rdi
	shrq	$6, %r9
	xorq	%rdi, %r9
	movq	-96(%rsp), %r13                 # 8-byte Reload
	addq	-88(%rsp), %r13                 # 8-byte Folded Reload
	movq	%rdx, %rdi
	rolq	$50, %rdi
	addq	%r9, %r13
	movq	%rdx, %rsi
	rolq	$46, %rsi
	xorq	%rdi, %rsi
	movq	%rdx, %rdi
	rolq	$23, %rdi
	xorq	%rsi, %rdi
	movq	%rdx, %rsi
	andq	%r11, %rsi
	addq	%r13, %r12
	addq	%rsi, %r12
	movq	%rdx, %rsi
	movq	%rdx, %r11
	notq	%rsi
	andq	%r14, %rsi
	addq	%rsi, %r12
	movq	%r8, %rsi
	rolq	$36, %rsi
	addq	%rdi, %r12
	movq	%r8, %rdi
	rolq	$30, %rdi
	xorq	%rsi, %rdi
	movq	%r8, %rsi
	rolq	$25, %rsi
	xorq	%rdi, %rsi
	movq	%rbx, %rdi
	xorq	%rax, %rdi
	andq	%r8, %rdi
	movq	%rbx, %rcx
	andq	%rax, %rcx
	xorq	%rdi, %rcx
	addq	%rsi, %rcx
	movq	-128(%rsp), %rsi                # 8-byte Reload
	addq	208(%rbp,%rsi,8), %r12
	addq	%r12, %r10
	addq	%r12, %rcx
	movq	-104(%rsp), %r9                 # 8-byte Reload
	movq	%r9, %rsi
	rolq	$45, %rsi
	movq	%r9, %rdi
	rolq	$3, %rdi
	xorq	%rsi, %rdi
	movq	%r9, %rsi
	shrq	$6, %rsi
	xorq	%rdi, %rsi
	movq	-112(%rsp), %r9                 # 8-byte Reload
	addq	-40(%rsp), %r9                  # 8-byte Folded Reload
	addq	%rsi, %r9
	movq	%r9, -112(%rsp)                 # 8-byte Spill
	movq	%r10, %rsi
	rolq	$50, %rsi
	movq	%r10, %rdi
	rolq	$46, %rdi
	xorq	%rsi, %rdi
	movq	%r10, %rsi
	rolq	$23, %rsi
	xorq	%rdi, %rsi
	movq	%r10, %rdi
	andq	%rdx, %rdi
	addq	%r9, %r14
	addq	%rdi, %r14
	movq	%r10, %rdi
	movq	%r10, -120(%rsp)                # 8-byte Spill
	notq	%rdi
	andq	%r15, %rdi
	addq	%rdi, %r14
	addq	%rsi, %r14
	movq	%rcx, %rsi
	rolq	$36, %rsi
	movq	%rcx, %rdi
	rolq	$30, %rdi
	xorq	%rsi, %rdi
	movq	%rcx, %rsi
	rolq	$25, %rsi
	xorq	%rdi, %rsi
	movq	%r8, %rdi
	xorq	%rbx, %rdi
	andq	%rcx, %rdi
	movq	%r8, %rdx
	andq	%rbx, %rdx
	xorq	%rdi, %rdx
	addq	%rsi, %rdx
	movq	-128(%rsp), %rsi                # 8-byte Reload
	addq	216(%rbp,%rsi,8), %r14
	addq	%r14, %rax
	movq	%r13, -96(%rsp)                 # 8-byte Spill
	movq	%r13, %rsi
	rolq	$45, %rsi
	addq	%r14, %rdx
	movq	%r13, %rdi
	rolq	$3, %rdi
	xorq	%rsi, %rdi
	shrq	$6, %r13
	xorq	%rdi, %r13
	movq	-56(%rsp), %r9                  # 8-byte Reload
	addq	-48(%rsp), %r9                  # 8-byte Folded Reload
	movq	%rax, %rdi
	rolq	$50, %rdi
	addq	%r13, %r9
	movq	%r9, -56(%rsp)                  # 8-byte Spill
	movq	%rax, %rsi
	rolq	$46, %rsi
	xorq	%rdi, %rsi
	movq	%rax, %rdi
	rolq	$23, %rdi
	xorq	%rsi, %rdi
	movq	%rax, %rsi
	andq	%r10, %rsi
	addq	%r9, %r15
	addq	%rsi, %r15
	movq	%rax, %rsi
	notq	%rsi
	andq	%r11, %rsi
	addq	%rsi, %r15
	movq	%rdx, %rsi
	rolq	$36, %rsi
	addq	%rdi, %r15
	movq	%rdx, %rdi
	rolq	$30, %rdi
	xorq	%rsi, %rdi
	movq	%rdx, %rsi
	rolq	$25, %rsi
	xorq	%rdi, %rsi
	movq	-128(%rsp), %rdi                # 8-byte Reload
	addq	224(%rbp,%rdi,8), %r15
	movq	%rcx, %rdi
	xorq	%r8, %rdi
	andq	%rdx, %rdi
	movq	%rcx, %rbp
	andq	%r8, %rbp
	xorq	%rdi, %rbp
	movq	48(%rsp), %r12                  # 8-byte Reload
	movq	%r12, %r9
	rorq	%r9
	addq	%rsi, %rbp
	movq	%r12, %rsi
	rolq	$56, %rsi
	addq	%r15, %rbx
	movq	%rbx, %r13
	movq	-16(%rsp), %r14                 # 8-byte Reload
	movq	%r14, %r10
	rorq	%r10
	addq	%r15, %rbp
	movq	%r14, %rdi
	movq	%r14, %r15
	rolq	$56, %rdi
	xorq	%r9, %rsi
	movq	-24(%rsp), %rbx                 # 8-byte Reload
	movq	%rbx, %r9
	rorq	%r9
	xorq	%r10, %rdi
	movq	%rbx, %r10
	rolq	$56, %r10
	xorq	%r9, %r10
	movq	%rbx, %r9
	shrq	$7, %r9
	xorq	%r10, %r9
	addq	-64(%rsp), %r9                  # 8-byte Folded Reload
	addq	%r14, %r9
	movq	%r14, %r10
	shrq	$7, %r10
	xorq	%rdi, %r10
	addq	(%rsp), %r10                    # 8-byte Folded Reload
	addq	%r12, %r10
	movq	%r12, %rdi
	shrq	$7, %rdi
	movq	-112(%rsp), %rbx                # 8-byte Reload
	movq	%rbx, %r12
	rolq	$45, %r12
	xorq	%rsi, %rdi
	movq	%rbx, %rsi
	rolq	$3, %rsi
	xorq	%r12, %rsi
	movq	%rbx, %r12
	shrq	$6, %r12
	xorq	%rsi, %r12
	movq	-8(%rsp), %r14                  # 8-byte Reload
	addq	-32(%rsp), %r14                 # 8-byte Folded Reload
	movq	%r13, %r15
	movq	%r13, -80(%rsp)                 # 8-byte Spill
	movq	%r13, %rsi
	rolq	$50, %rsi
	addq	%rdi, %r14
	movq	%r13, %rdi
	rolq	$46, %rdi
	addq	%r12, %r14
	movq	%r13, %r12
	rolq	$23, %r12
	xorq	%rsi, %rdi
	xorq	%rdi, %r12
	movq	%rax, %rsi
	andq	%r13, %rsi
	addq	%r14, %r11
	addq	%rsi, %r11
	movq	%r13, %rsi
	notq	%rsi
	movq	-120(%rsp), %rbx                # 8-byte Reload
	andq	%rbx, %rsi
	movq	%rbp, %rdi
	rolq	$36, %rdi
	addq	%rsi, %r11
	movq	%rbp, %rsi
	rolq	$30, %rsi
	addq	%r12, %r11
	movq	%rbp, %r12
	rolq	$25, %r12
	xorq	%rdi, %rsi
	xorq	%rsi, %r12
	movq	%rcx, %rsi
	xorq	%rdx, %rsi
	andq	%rbp, %rsi
	movq	%rcx, %r13
	andq	%rdx, %r13
	xorq	%rsi, %r13
	addq	%r12, %r13
	movq	-128(%rsp), %rsi                # 8-byte Reload
	leaq	K512(%rip), %rdi
	addq	232(%rdi,%rsi,8), %r11
	addq	%r11, %r8
	addq	%r11, %r13
	movq	-56(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, %rsi
	rolq	$45, %rsi
	movq	%rdi, %r15
	rolq	$3, %r15
	xorq	%rsi, %r15
	movq	%rdi, %rsi
	shrq	$6, %rsi
	xorq	%r15, %rsi
	addq	%rsi, %r10
	movq	%r8, %rsi
	rolq	$50, %rsi
	movq	%r8, %r15
	rolq	$46, %r15
	xorq	%rsi, %r15
	movq	%r8, %rsi
	rolq	$23, %rsi
	xorq	%r15, %rsi
	movq	-80(%rsp), %r11                 # 8-byte Reload
	movq	%r11, %r15
	andq	%r8, %r15
	movq	%rbx, %rdi
	addq	%r10, %rdi
	addq	%r15, %rdi
	movq	%r8, %r15
	notq	%r15
	andq	%rax, %r15
	addq	%r15, %rdi
	addq	%rsi, %rdi
	movq	%r13, %rsi
	rolq	$36, %rsi
	movq	%r13, %r15
	rolq	$30, %r15
	xorq	%rsi, %r15
	movq	%r13, %r12
	rolq	$25, %r12
	xorq	%r15, %r12
	movq	%rdx, %r15
	xorq	%rbp, %r15
	andq	%r13, %r15
	movq	%rdx, %rbx
	andq	%rbp, %rbx
	xorq	%r15, %rbx
	addq	%r12, %rbx
	movq	-128(%rsp), %rsi                # 8-byte Reload
	leaq	K512(%rip), %r12
	addq	240(%r12,%rsi,8), %rdi
	addq	%rdi, %rcx
	movq	%r14, %r15
	rolq	$45, %r15
	addq	%rdi, %rbx
	movq	%r14, %rsi
	rolq	$3, %rsi
	xorq	%r15, %rsi
	movq	%r14, -8(%rsp)                  # 8-byte Spill
	shrq	$6, %r14
	xorq	%rsi, %r14
	addq	%r14, %r9
	movq	%rcx, %rsi
	rolq	$50, %rsi
	movq	%rcx, %r15
	rolq	$46, %r15
	xorq	%rsi, %r15
	movq	%rcx, %r14
	rolq	$23, %r14
	xorq	%r15, %r14
	movq	%r8, -72(%rsp)                  # 8-byte Spill
	andq	%rcx, %r8
	addq	%r9, %rax
	addq	%r8, %rax
	movq	%rcx, %rsi
	notq	%rcx
	andq	%r11, %rcx
	addq	%rcx, %rax
	addq	%r14, %rax
	movq	%rbx, %rcx
	rolq	$36, %rcx
	movq	%rbx, %r15
	rolq	$30, %r15
	xorq	%rcx, %r15
	movq	%rbx, %rcx
	rolq	$25, %rcx
	xorq	%r15, %rcx
	movq	%rbp, %r15
	xorq	%r13, %r15
	movq	%rbx, %r14
	andq	%rbx, %r15
	movq	%rbp, -120(%rsp)                # 8-byte Spill
	movq	%r13, %rdi
	andq	%r13, %rbp
	xorq	%r15, %rbp
	movq	-128(%rsp), %r15                # 8-byte Reload
	addq	248(%r12,%r15,8), %rax
	addq	%rcx, %rbp
	addq	%rax, %rdx
	movq	%rdx, %rbx
	addq	%rax, %rbp
	movq	%rbp, %rdx
	movq	-104(%rsp), %rax                # 8-byte Reload
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	-24(%rsp), %r13                 # 8-byte Reload
	movq	-96(%rsp), %rax                 # 8-byte Reload
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	-88(%rsp), %rbp                 # 8-byte Reload
	movq	-112(%rsp), %rax                # 8-byte Reload
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	movq	-128(%rsp), %r8                 # 8-byte Reload
	movq	-40(%rsp), %rax                 # 8-byte Reload
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	-56(%rsp), %rax                 # 8-byte Reload
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-64(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	addq	$16, %r8
	movq	%r10, %r15
	movq	%r9, -16(%rsp)                  # 8-byte Spill
	cmpq	$64, %r8
	jb	.LBB4_3
# %bb.4:                                #   in Loop: Header=BB4_2 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	addq	(%rax), %rdx
	movq	%r14, %rcx
	addq	8(%rax), %rcx
	movq	%rdi, %r11
	addq	16(%rax), %r11
	movq	-120(%rsp), %r8                 # 8-byte Reload
	addq	24(%rax), %r8
	movq	%rbx, %r15
	addq	32(%rax), %r15
	movq	%rsi, %r10
	addq	40(%rax), %r10
	movq	-72(%rsp), %rbp                 # 8-byte Reload
	addq	48(%rax), %rbp
	movq	-80(%rsp), %r9                  # 8-byte Reload
	addq	56(%rax), %r9
	movq	56(%rsp), %rsi                  # 8-byte Reload
	subq	$-128, %rsi
	movq	%rdx, %r12
	movq	%rdx, (%rax)
	movq	%rcx, %r14
	movq	%rcx, 8(%rax)
	movq	%r11, %rdi
	movq	%r11, 16(%rax)
	movq	%r8, 24(%rax)
	movq	%r15, 32(%rax)
	movq	%r10, 40(%rax)
	movq	%rbp, 48(%rax)
	movq	%r9, %r11
	movq	%r9, 56(%rax)
	movq	64(%rsp), %rdx                  # 8-byte Reload
	decq	%rdx
	jne	.LBB4_2
.LBB4_5:
	addq	$88, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end4:
	.size	sha512_block_data_order, .Lfunc_end4-sha512_block_data_order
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
	jb	.LBB5_4
# %bb.1:
	cmpl	$127, %eax
	je	.LBB5_3
# %bb.2:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB5_3:
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB5_5
.LBB5_4:
	cmpq	$112, %rdi
	je	.LBB5_6
.LBB5_5:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB5_6:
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
	je	.LBB5_7
# %bb.8:
	movl	$1, %eax
	cmpl	$8, %r12d
	jb	.LBB5_16
# %bb.9:
	shrq	$3, %r12
	leaq	-1(%r12), %rdx
	movl	%r12d, %ecx
	andl	$3, %ecx
	cmpq	$3, %rdx
	jae	.LBB5_11
# %bb.10:
	xorl	%edx, %edx
	jmp	.LBB5_13
.LBB5_7:
	xorl	%eax, %eax
	jmp	.LBB5_16
.LBB5_11:
	andl	$-4, %r12d
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB5_12:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB5_12
.LBB5_13:
	testq	%rcx, %rcx
	je	.LBB5_16
# %bb.14:
	leaq	(%r14,%rdx,8), %rdx
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB5_15:                               # =>This Inner Loop Header: Depth=1
	movq	(%rdx,%rsi,8), %rdi
	bswapq	%rdi
	movq	%rdi, (%rbx,%rsi,8)
	incq	%rsi
	cmpq	%rsi, %rcx
	jne	.LBB5_15
.LBB5_16:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end5:
	.size	SHA512_Final, .Lfunc_end5-SHA512_Final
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
	movups	%xmm0, SHA512.ctx+80(%rip)
	movups	%xmm0, SHA512.ctx+96(%rip)
	movups	%xmm0, SHA512.ctx+112(%rip)
	movups	%xmm0, SHA512.ctx+128(%rip)
	movups	%xmm0, SHA512.ctx+144(%rip)
	movups	%xmm0, SHA512.ctx+160(%rip)
	movups	%xmm0, SHA512.ctx+176(%rip)
	movups	%xmm0, SHA512.ctx+192(%rip)
	testq	%rsi, %rsi
	je	.LBB6_1
# %bb.2:
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rsi,8), %rax
	movq	%rsi, %rcx
	shrq	$61, %rcx
	movq	%rcx, SHA512.ctx+72(%rip)
	movq	%rax, SHA512.ctx+64(%rip)
	cmpq	$128, %rsi
	jb	.LBB6_3
# %bb.4:
	movq	%r15, %rdx
	shrq	$7, %rdx
	leaq	SHA512.ctx(%rip), %rdi
	movq	%r14, %rsi
	callq	sha512_block_data_order
	movl	%r15d, %r12d
	andl	$127, %r12d
	je	.LBB6_7
# %bb.5:
	addq	%r15, %r14
	subq	%r12, %r14
	jmp	.LBB6_6
.LBB6_1:
	movb	$-128, SHA512.ctx+80(%rip)
	movl	$1, %eax
	movl	$64, %r15d
	jmp	.LBB6_13
.LBB6_3:
	movq	%r15, %r12
.LBB6_6:
	leaq	SHA512.ctx+80(%rip), %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
	callq	memcpy@PLT
	movl	%r12d, SHA512.ctx+208(%rip)
	jmp	.LBB6_8
.LBB6_7:
	movl	SHA512.ctx+208(%rip), %r12d
.LBB6_8:
	movl	SHA512.ctx+212(%rip), %r15d
	leaq	SHA512.ctx(%rip), %rcx
	movl	%r12d, %esi
	movb	$-128, 80(%rsi,%rcx)
	leaq	1(%rsi), %rax
	cmpl	$112, %r12d
	jb	.LBB6_12
# %bb.9:
	cmpl	$127, %esi
	je	.LBB6_11
# %bb.10:
	movl	$127, %edx
	subq	%rsi, %rdx
	leaq	(%rax,%rcx), %rdi
	addq	$80, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB6_11:
	leaq	SHA512.ctx(%rip), %rdi
	leaq	SHA512.ctx+80(%rip), %rsi
	movl	$1, %edx
	callq	sha512_block_data_order
	xorl	%eax, %eax
	jmp	.LBB6_13
.LBB6_12:
	cmpq	$112, %rax
	je	.LBB6_14
.LBB6_13:
	movl	$112, %edx
	subq	%rax, %rdx
	leaq	SHA512.ctx(%rip), %rcx
	leaq	(%rax,%rcx), %rdi
	addq	$80, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB6_14:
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
	je	.LBB6_23
# %bb.15:
	cmpl	$8, %r15d
	jb	.LBB6_23
# %bb.16:
	shrl	$3, %r15d
	leaq	-1(%r15), %rcx
	movl	%r15d, %eax
	andl	$3, %eax
	cmpq	$3, %rcx
	jae	.LBB6_18
# %bb.17:
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	jmp	.LBB6_20
.LBB6_18:
	andl	$-4, %r15d
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	.p2align	4, 0x90
.LBB6_19:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB6_19
.LBB6_20:
	testq	%rax, %rax
	je	.LBB6_23
# %bb.21:
	shlq	$3, %rcx
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB6_22:                               # =>This Inner Loop Header: Depth=1
	leaq	(%rcx,%rsi,8), %rdi
	movq	(%r14,%rdi), %rdi
	bswapq	%rdi
	movq	%rdi, (%rdx,%rsi,8)
	incq	%rsi
	cmpq	%rsi, %rax
	jne	.LBB6_22
.LBB6_23:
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
	#APP
	#NO_APP
	movq	%rbx, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end6:
	.size	SHA512, .Lfunc_end6-SHA512
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	subq	$16, %rsp
	movq	$256, 8(%rsp)                   # imm = 0x100
	xorl	%ebp, %ebp
	leaq	message(%rip), %rbx
	leaq	out(%rip), %r14
	.p2align	4, 0x90
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	movl	%ebp, %eax
	andl	$15, %eax
	movl	$256, %esi                      # imm = 0x100
	subl	%eax, %esi
	movq	%rbx, %rdi
	movq	%r14, %rdx
	callq	SHA512
	incl	%ebp
	cmpl	$100, %ebp
	jne	.LBB7_1
# %bb.2:
	xorl	%eax, %eax
	addq	$16, %rsp
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.Lfunc_end7:
	.size	main, .Lfunc_end7-main
                                        # -- End function
	.type	K512,@object                    # @K512
	.data
	.globl	K512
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

	.type	SHA512.ctx,@object              # @SHA512.ctx
	.section	secret,"aw",@progbits
	.p2align	3, 0x90
SHA512.ctx:
	.zero	216
	.size	SHA512.ctx, 216

	.type	out,@object                     # @out
	.p2align	4, 0x90
out:
	.zero	64
	.size	out, 64

	.type	message,@object                 # @message
	.p2align	4, 0x90
message:
	.ascii	"\006\343\024\201\017\353`\233\331\021\372X\376m\347H\364\356\330|\005\030\375\351\211\022\240\023\340\353\2703\364\356\330|\005\030\375\351x+`\255D\326`\027\331\021\372X\376m\347H\364\356\330|\005\030\375\351\211\022\240\023\340\353\2703<\b\035\267\370\255\235\253\361\276\342\0253)\360\206^\002c\252\005\264\364\341^\002c\252\005\264\364\341x+`\255D\326`\027\331\021\372X\376m\347H<\b\035\267\370\255\235\253"
	.zero	128
	.size	message, 256

	.ident	"Debian clang version 16.0.6 (++20231112084702+7cbf1a259152-1~exp1~20231112084757.16)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym SHA512.ctx
	.addrsig_sym out
	.addrsig_sym message
