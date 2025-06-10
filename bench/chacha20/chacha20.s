	.text
	.file	"bench_chacha20.c"
	.globl	CRYPTO_hchacha20                # -- Begin function CRYPTO_hchacha20
	.p2align	4, 0x90
	.type	CRYPTO_hchacha20,@function
CRYPTO_hchacha20:                       # @CRYPTO_hchacha20
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdi, -8(%rsp)                  # 8-byte Spill
	movl	(%rsi), %eax
	movl	4(%rsi), %ecx
	movl	8(%rsi), %r8d
	movl	12(%rsi), %r11d
	movl	16(%rsi), %edi
	movl	%edi, -28(%rsp)                 # 4-byte Spill
	movl	20(%rsi), %ebp
	movl	24(%rsi), %r14d
	movl	28(%rsi), %r15d
	movl	(%rdx), %esi
	movl	4(%rdx), %r9d
	movl	8(%rdx), %r10d
	movl	12(%rdx), %edx
	movl	$1797285236, %r12d              # imm = 0x6B206574
	movl	$2036477234, %r13d              # imm = 0x79622D32
	movl	$857760878, %ebx                # imm = 0x3320646E
	movl	$1634760805, %edi               # imm = 0x61707865
	movq	$-2, -16(%rsp)                  # 8-byte Folded Spill
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	%r15d, -24(%rsp)                # 4-byte Spill
	addl	%eax, %edi
	xorl	%edi, %esi
	roll	$16, %esi
	movl	-28(%rsp), %r15d                # 4-byte Reload
	addl	%esi, %r15d
	xorl	%r15d, %eax
	roll	$12, %eax
	addl	%eax, %edi
	xorl	%edi, %esi
	roll	$8, %esi
	addl	%esi, %r15d
	movl	%r15d, -28(%rsp)                # 4-byte Spill
	xorl	%r15d, %eax
	movl	-24(%rsp), %r15d                # 4-byte Reload
	roll	$7, %eax
	addl	%ecx, %ebx
	xorl	%ebx, %r9d
	roll	$16, %r9d
	addl	%r9d, %ebp
	xorl	%ebp, %ecx
	roll	$12, %ecx
	addl	%ecx, %ebx
	xorl	%ebx, %r9d
	roll	$8, %r9d
	addl	%r9d, %ebp
	xorl	%ebp, %ecx
	roll	$7, %ecx
	addl	%r8d, %r13d
	xorl	%r13d, %r10d
	roll	$16, %r10d
	addl	%r10d, %r14d
	xorl	%r14d, %r8d
	roll	$12, %r8d
	addl	%r8d, %r13d
	xorl	%r13d, %r10d
	roll	$8, %r10d
	addl	%r10d, %r14d
	xorl	%r14d, %r8d
	roll	$7, %r8d
	addl	%r11d, %r12d
	xorl	%r12d, %edx
	roll	$16, %edx
	addl	%edx, %r15d
	xorl	%r15d, %r11d
	roll	$12, %r11d
	addl	%r11d, %r12d
	xorl	%r12d, %edx
	roll	$8, %edx
	addl	%edx, %r15d
	xorl	%r15d, %r11d
	roll	$7, %r11d
	addl	%ecx, %edi
	xorl	%edi, %edx
	roll	$16, %edx
	addl	%edx, %r14d
	xorl	%r14d, %ecx
	roll	$12, %ecx
	addl	%ecx, %edi
	xorl	%edi, %edx
	roll	$8, %edx
	addl	%edx, %r14d
	movl	%r14d, -20(%rsp)                # 4-byte Spill
	xorl	%r14d, %ecx
	roll	$7, %ecx
	addl	%r8d, %ebx
	xorl	%ebx, %esi
	roll	$16, %esi
	addl	%esi, %r15d
	xorl	%r15d, %r8d
	roll	$12, %r8d
	addl	%r8d, %ebx
	xorl	%ebx, %esi
	roll	$8, %esi
	addl	%esi, %r15d
	xorl	%r15d, %r8d
	roll	$7, %r8d
	addl	%r11d, %r13d
	xorl	%r13d, %r9d
	roll	$16, %r9d
	movl	-28(%rsp), %r14d                # 4-byte Reload
	addl	%r9d, %r14d
	xorl	%r14d, %r11d
	roll	$12, %r11d
	addl	%r11d, %r13d
	xorl	%r13d, %r9d
	roll	$8, %r9d
	addl	%r9d, %r14d
	movl	%r14d, -28(%rsp)                # 4-byte Spill
	xorl	%r14d, %r11d
	movl	-20(%rsp), %r14d                # 4-byte Reload
	roll	$7, %r11d
	addl	%eax, %r12d
	xorl	%r12d, %r10d
	roll	$16, %r10d
	addl	%r10d, %ebp
	xorl	%ebp, %eax
	roll	$12, %eax
	addl	%eax, %r12d
	xorl	%r12d, %r10d
	roll	$8, %r10d
	addl	%r10d, %ebp
	movl	%ebp, -24(%rsp)                 # 4-byte Spill
	xorl	%ebp, %eax
	roll	$7, %eax
	movq	-16(%rsp), %rbp                 # 8-byte Reload
	addq	$2, %rbp
	movq	%rbp, -16(%rsp)                 # 8-byte Spill
	cmpq	$18, %rbp
	movl	-24(%rsp), %ebp                 # 4-byte Reload
	jb	.LBB0_1
# %bb.2:
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movl	%edi, (%rax)
	movl	%ebx, 4(%rax)
	movl	%r13d, 8(%rax)
	movl	%r12d, 12(%rax)
	movl	%esi, 16(%rax)
	movl	%r9d, 20(%rax)
	movl	%r10d, 24(%rax)
	movl	%edx, 28(%rax)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	CRYPTO_hchacha20, .Lfunc_end0-CRYPTO_hchacha20
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function CRYPTO_chacha_20
.LCPI1_0:
	.long	1797285236                      # 0x6b206574
	.long	1634760805                      # 0x61707865
	.long	857760878                       # 0x3320646e
	.long	2036477234                      # 0x79622d32
.LCPI1_1:
	.quad	3684054920433006693             # 0x3320646e61707865
	.quad	7719281312240119090             # 0x6b20657479622d32
	.text
	.globl	CRYPTO_chacha_20
	.p2align	4, 0x90
	.type	CRYPTO_chacha_20,@function
CRYPTO_chacha_20:                       # @CRYPTO_chacha_20
# %bb.0:
	subq	$72, %rsp
	cmpq	%rdi, %rsi
	je	.LBB1_3
# %bb.1:
	leaq	(%rdi,%rdx), %rax
	cmpq	%rsi, %rax
	jbe	.LBB1_3
# %bb.2:
	leaq	(%rsi,%rdx), %rax
	cmpq	%rdi, %rax
	ja	.LBB1_26
.LBB1_3:
	testq	%rdx, %rdx
	je	.LBB1_25
# %bb.4:
	movdqu	(%rcx), %xmm0
	movdqu	16(%rcx), %xmm1
	movsd	4(%r8), %xmm2                   # xmm2 = mem[0],zero
	pshufd	$57, %xmm1, %xmm3               # xmm3 = xmm1[1,2,3,0]
	movd	(%r8), %xmm4                    # xmm4 = mem[0],zero,zero,zero
	movdqa	.LCPI1_0(%rip), %xmm5           # xmm5 = [1797285236,1634760805,857760878,2036477234]
	movdqa	.LCPI1_1(%rip), %xmm6           # xmm6 = [3684054920433006693,7719281312240119090]
	jmp	.LBB1_5
	.p2align	4, 0x90
.LBB1_24:                               #   in Loop: Header=BB1_5 Depth=1
	addq	%rax, %rdi
	addq	%rax, %rsi
	incl	%r9d
	subq	%rax, %rdx
	je	.LBB1_25
.LBB1_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_6 Depth 2
                                        #     Child Loop BB1_14 Depth 2
                                        #     Child Loop BB1_18 Depth 2
                                        #     Child Loop BB1_21 Depth 2
                                        #     Child Loop BB1_23 Depth 2
	movd	%r9d, %xmm8
	movdqa	%xmm4, %xmm7
	punpcklqdq	%xmm8, %xmm7            # xmm7 = xmm7[0],xmm8[0]
	movaps	%xmm2, %xmm9
	shufps	$36, %xmm7, %xmm9               # xmm9 = xmm9[0,1],xmm7[2,0]
	movl	$22, %eax
	movdqa	%xmm0, %xmm11
	movdqa	%xmm5, %xmm8
	movdqa	%xmm3, %xmm10
	.p2align	4, 0x90
.LBB1_6:                                #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	pshufd	$147, %xmm11, %xmm11            # xmm11 = xmm11[3,0,1,2]
	paddd	%xmm11, %xmm8
	pshufd	$147, %xmm8, %xmm12             # xmm12 = xmm8[3,0,1,2]
	pxor	%xmm9, %xmm12
	movdqa	%xmm12, %xmm9
	psrld	$16, %xmm9
	pslld	$16, %xmm12
	por	%xmm9, %xmm12
	pshufd	$147, %xmm12, %xmm13            # xmm13 = xmm12[3,0,1,2]
	paddd	%xmm10, %xmm13
	pshufd	$78, %xmm13, %xmm14             # xmm14 = xmm13[2,3,0,1]
	pxor	%xmm11, %xmm14
	movdqa	%xmm14, %xmm9
	psrld	$20, %xmm9
	pslld	$12, %xmm14
	por	%xmm9, %xmm14
	paddd	%xmm14, %xmm8
	pshufd	$147, %xmm8, %xmm9              # xmm9 = xmm8[3,0,1,2]
	pxor	%xmm12, %xmm9
	movdqa	%xmm9, %xmm10
	psrld	$24, %xmm10
	pslld	$8, %xmm9
	por	%xmm10, %xmm9
	pshufd	$147, %xmm9, %xmm10             # xmm10 = xmm9[3,0,1,2]
	paddd	%xmm13, %xmm10
	pshufd	$147, %xmm10, %xmm12            # xmm12 = xmm10[3,0,1,2]
	pshufd	$57, %xmm14, %xmm11             # xmm11 = xmm14[1,2,3,0]
	pxor	%xmm12, %xmm11
	movdqa	%xmm11, %xmm12
	psrld	$25, %xmm12
	pslld	$7, %xmm11
	por	%xmm12, %xmm11
	paddd	%xmm11, %xmm8
	pxor	%xmm8, %xmm9
	movdqa	%xmm9, %xmm12
	psrld	$16, %xmm12
	pslld	$16, %xmm9
	por	%xmm12, %xmm9
	paddd	%xmm9, %xmm10
	pxor	%xmm10, %xmm11
	movdqa	%xmm11, %xmm12
	psrld	$20, %xmm12
	pslld	$12, %xmm11
	por	%xmm12, %xmm11
	paddd	%xmm11, %xmm8
	pxor	%xmm8, %xmm9
	movdqa	%xmm9, %xmm12
	psrld	$24, %xmm12
	pslld	$8, %xmm9
	por	%xmm12, %xmm9
	paddd	%xmm9, %xmm10
	pxor	%xmm10, %xmm11
	movdqa	%xmm11, %xmm12
	psrld	$25, %xmm12
	pslld	$7, %xmm11
	por	%xmm12, %xmm11
	addl	$-2, %eax
	cmpl	$2, %eax
	ja	.LBB1_6
# %bb.7:                                #   in Loop: Header=BB1_5 Depth=1
	cmpq	$64, %rdx
	movl	$64, %eax
	cmovbq	%rdx, %rax
	paddd	%xmm0, %xmm11
	pshufd	$147, %xmm10, %xmm10            # xmm10 = xmm10[3,0,1,2]
	pshufd	$57, %xmm8, %xmm8               # xmm8 = xmm8[1,2,3,0]
	paddd	%xmm6, %xmm8
	movdqa	%xmm8, (%rsp)
	movdqa	%xmm11, 16(%rsp)
	paddd	%xmm1, %xmm10
	movdqa	%xmm10, 32(%rsp)
	shufps	$66, %xmm2, %xmm7               # xmm7 = xmm7[2,0],xmm2[0,1]
	pshufd	$78, %xmm9, %xmm8               # xmm8 = xmm9[2,3,0,1]
	paddd	%xmm7, %xmm8
	movdqa	%xmm8, 48(%rsp)
	testq	%rax, %rax
	je	.LBB1_24
# %bb.8:                                #   in Loop: Header=BB1_5 Depth=1
	cmpq	$8, %rax
	jb	.LBB1_9
# %bb.10:                               #   in Loop: Header=BB1_5 Depth=1
	movq	%rdi, %r8
	subq	%rsi, %r8
	movl	$0, %ecx
	cmpq	$16, %r8
	jb	.LBB1_20
# %bb.11:                               #   in Loop: Header=BB1_5 Depth=1
	cmpq	$16, %rax
	jae	.LBB1_13
# %bb.12:                               #   in Loop: Header=BB1_5 Depth=1
	xorl	%ecx, %ecx
	jmp	.LBB1_17
.LBB1_9:                                #   in Loop: Header=BB1_5 Depth=1
	xorl	%ecx, %ecx
	jmp	.LBB1_20
.LBB1_13:                               #   in Loop: Header=BB1_5 Depth=1
	movl	%eax, %ecx
	andl	$112, %ecx
	xorl	%r8d, %r8d
	.p2align	4, 0x90
.LBB1_14:                               #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movups	(%rsi,%r8), %xmm7
	xorps	(%rsp,%r8), %xmm7
	movups	%xmm7, (%rdi,%r8)
	addq	$16, %r8
	cmpq	%r8, %rcx
	jne	.LBB1_14
# %bb.15:                               #   in Loop: Header=BB1_5 Depth=1
	cmpq	%rcx, %rax
	je	.LBB1_24
# %bb.16:                               #   in Loop: Header=BB1_5 Depth=1
	testb	$8, %al
	je	.LBB1_20
.LBB1_17:                               #   in Loop: Header=BB1_5 Depth=1
	movq	%rcx, %r8
	movl	%eax, %ecx
	andl	$120, %ecx
	.p2align	4, 0x90
.LBB1_18:                               #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	(%rsp,%r8), %r10
	xorq	(%rsi,%r8), %r10
	movq	%r10, (%rdi,%r8)
	addq	$8, %r8
	cmpq	%r8, %rcx
	jne	.LBB1_18
# %bb.19:                               #   in Loop: Header=BB1_5 Depth=1
	cmpq	%rcx, %rax
	je	.LBB1_24
.LBB1_20:                               #   in Loop: Header=BB1_5 Depth=1
	movq	%rcx, %r8
	notq	%r8
	addq	%rax, %r8
	movq	%rax, %r10
	andq	$3, %r10
	je	.LBB1_22
	.p2align	4, 0x90
.LBB1_21:                               #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movzbl	(%rsp,%rcx), %r11d
	xorb	(%rsi,%rcx), %r11b
	movb	%r11b, (%rdi,%rcx)
	incq	%rcx
	decq	%r10
	jne	.LBB1_21
.LBB1_22:                               #   in Loop: Header=BB1_5 Depth=1
	cmpq	$3, %r8
	jb	.LBB1_24
	.p2align	4, 0x90
.LBB1_23:                               #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movzbl	(%rsp,%rcx), %r8d
	xorb	(%rsi,%rcx), %r8b
	movb	%r8b, (%rdi,%rcx)
	movzbl	1(%rsp,%rcx), %r8d
	xorb	1(%rsi,%rcx), %r8b
	movb	%r8b, 1(%rdi,%rcx)
	movzbl	2(%rsp,%rcx), %r8d
	xorb	2(%rsi,%rcx), %r8b
	movb	%r8b, 2(%rdi,%rcx)
	movzbl	3(%rsp,%rcx), %r8d
	xorb	3(%rsi,%rcx), %r8b
	movb	%r8b, 3(%rdi,%rcx)
	addq	$4, %rcx
	cmpq	%rcx, %rax
	jne	.LBB1_23
	jmp	.LBB1_24
.LBB1_25:
	addq	$72, %rsp
	retq
.LBB1_26:
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.CRYPTO_chacha_20(%rip), %rcx
	movl	$152, %edx
	callq	__assert_fail@PLT
.Lfunc_end1:
	.size	CRYPTO_chacha_20, .Lfunc_end1-CRYPTO_chacha_20
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:
	pushq	%rax
	movl	counter(%rip), %r9d
	leaq	output(%rip), %rdi
	leaq	input(%rip), %rsi
	leaq	key(%rip), %rcx
	leaq	nonce(%rip), %r8
	movl	$1024, %edx                     # imm = 0x400
	callq	CRYPTO_chacha_20
	xorl	%eax, %eax
	popq	%rcx
	retq
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"!buffers_alias(out, in_len, in, in_len) || in == out"
	.size	.L.str, 53

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"src/chacha20/chacha.c"
	.size	.L.str.1, 22

	.type	.L__PRETTY_FUNCTION__.CRYPTO_chacha_20,@object # @__PRETTY_FUNCTION__.CRYPTO_chacha_20
.L__PRETTY_FUNCTION__.CRYPTO_chacha_20:
	.asciz	"void CRYPTO_chacha_20(uint8_t *, const uint8_t *, size_t, const uint8_t *, const uint8_t *, uint32_t)"
	.size	.L__PRETTY_FUNCTION__.CRYPTO_chacha_20, 102

	.type	key,@object                     # @key
	.section	secret,"aw",@progbits
	.globl	key
	.p2align	4, 0x90
key:
	.ascii	"\230\276\361F\233\347&\2307\244[\373\311*Zj\307bP|\371dC\2773\271k\033\324\306\370\366"
	.size	key, 32

	.type	nonce,@object                   # @nonce
	.globl	nonce
nonce:
	.ascii	"D\347\222\32635\253\261X.\222S"
	.size	nonce, 12

	.type	counter,@object                 # @counter
	.globl	counter
	.p2align	2, 0x90
counter:
	.long	42                              # 0x2a
	.size	counter, 4

	.type	input,@object                   # @input
	.globl	input
	.p2align	4, 0x90
input:
	.ascii	"X(\32506,`U)\370\341\214\256\025\025&\362:s\240\363\022\243\210_+t#=\311\005#\306TI\036D\210\024\331\3327\025\334\267\344#\263\235~\026h5\374\002m\314\212\345\335_\344\322Vo\022\234\234}j8H\275\337\331\254\033\242M\305C\004<\327\231\341\247\023\234Q\302m\371\317\007;\344\277\223\243\251\264\305\360\032\344\215_\306\304|iz\336\032\301\311\317\302Nz%,2\351\027\272h\3617]b\204F\365\200\177\032q\367\276rK\270\034\376>\275\256\rs\r\207J1\303=Fo\263\327k\343\270p\027\216zj\016\277\250\274+\333\372O\266& \356c\360m&\254j\0307nY\201\321`\346@\325mh\272\213eJ\371\361\256V$\217\343\216\347~o\317\222\337\251u:\326.\034\257\362\326\2139\255\322]\373\327\337\005W\r\367\366\217-\024\260N\032<w\004\315<\\XR\020o\317\\\003\310_\205+\005\202`\332\314\315\326\210\277\300\020\263oTTB\274Kw!M\356\207E\006L`8\322~\0350lU\3608\200\034\336=\352h>\366>Y\317\r\b\256\214\002\013\301rj\264m\363\367\263\357:\261\006\362\364\326i{>\242\02611y\2663\251\312\212\250\276\363\3518(\321\341;N.G5\244a\024\036B,IU\352\343\263\3169\323\263\357JMxI\275\366|\n,\323&\313\331j\255c\223\247)\222\334\037\257a\202\200t\262\234J\206sP\330\321\377\356\032\342\335\242a\275\020\303_g\237)\344\323p\345g:\322 \000\314%\025\226TE\205\355\202\210;\237;\303\004\324#\261\r\334\310&\235(\263%MR\3453\363\355,\270\032\317\303R\264/\307y\226\024}r'r\205\352mA\240\"\023m\006\203\244\335\017i\322\001\315\306\270d\\,y\321\307\3231\333,\377\332\320i1\255\203_\355j\227\344\000C\260.\227\256\000_\\\271\3509\200\020\312\f\372\360\265\315\252'\021`\331!\206\223\221\237-\032\216\336\013\265\313\005$0EM\021u\375\345\240\251N:\214;RZ7\030\005Jz\tj\346\325\251\246qGLP\341>\212!+O\016\343\313r\305(>Z3\354H\222.\241$W\t\017\001\205;49~\307\220b\342\334]\n,Q&\225:\225\222\2459\217\f\203\013\2358\253\230*\304\001\304\rw\023\313\312\361(1Ru',\360\004\206\310\363=\362\235\217UR@?\252\"\177\347i;\356D\t\336\377\260i:\256t\351\2353\256\213m`\004\377S?\210\351c\233\261m,\"\025Z\025\331\345\313\003x<\312Y\214\310\302\206\377\322y\326\306\354[\273\240\256\001 \t.8]\332]\340YN\345\213\204\217\266\340V\237!\241\317\262\017,\223\370\3177\301\2372\230!eRfn\323q\230U\271F\237\0325\304GibpKw\236\344!\3462Z&\005\272WS\327\233U<\273Sy`\234\310M\367\365\035T\002\221h\016\252\312Zx\f(\232\303\254I\300\364\205\356Yv~(N\361\\c\367\316\016,!\240X\351\001\375\353\321\257\346\357\223\263\225Q`\242t@\025\345\364\n\312m\2327BMZXI\017\351\002\374w\330Y\336\335\255K\231.ds\255B/\363,\rI\344.l\244su\030\024\205\273d\264\241\260n\001\300\317\027\234\305(\303-l\027*=\006\\\363\264Iu\255\027i\324\312e\256Dq\245\366\r\017\2167\307C\316k\b\351\3214H\217\311\374\363]-\354b\323\360\263\376.@UvT\307\264a\026\314|\034\031$\346M\324\303wg\037<ty\241\370\205\210\035o\244~,!\237I\365\252N\363J\372\235\276\366\316\332\265\2539\275\026A\251J\254\t\001\312"
	.size	input, 1024

	.type	output,@object                  # @output
	.globl	output
	.p2align	4, 0x90
output:
	.zero	1024
	.size	output, 1024

	.ident	"Ubuntu clang version 16.0.6 (23ubuntu4)"
	.section	".note.GNU-stack","",@progbits
