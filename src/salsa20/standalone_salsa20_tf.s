	.text
	.file	"standalone_salsa20.c"
	.globl	salsa20_words
	.p2align	4, 0x90
	.type	salsa20_words,@function
salsa20_words:
#   pushq	%rbp
	add		$-8, %rsp
	mov		%rbp, -1048576(%rsp)

#   pushq	%r15
	add		$-8, %rsp
	mov		%r15, -1048576(%rsp)

#   pushq	%r14
	add		$-8, %rsp
	mov		%r14, -1048576(%rsp)

#   pushq	%r13
	add		$-8, %rsp
	mov		%r13, -1048576(%rsp)

#   pushq	%r12
	add		$-8, %rsp
	mov		%r12, -1048576(%rsp)

#   pushq	%rbx
	add		$-8, %rsp
	mov		%rbx, -1048576(%rsp)

	movq	%rdi, -64(%rsp)
	movl	(%rsi), %r12d
	movl	4(%rsi), %r11d
	movl	8(%rsi), %r9d
	movl	12(%rsi), %eax

#   movq	%rax, -88(%rsp)
	movq	%rax, -1048664(%rsp)

	movl	16(%rsi), %eax
	movl	20(%rsi), %r15d
	movl	24(%rsi), %r10d
	movl	28(%rsi), %ecx

#   movq	%rcx, -96(%rsp)
	movq	%rcx, -1048672(%rsp)

	movl	32(%rsi), %edi
	movl	36(%rsi), %edx
	movl	40(%rsi), %r14d
	movl	44(%rsi), %r8d
	movl	48(%rsi), %ecx
	movl	52(%rsi), %r13d
	movl	56(%rsi), %ebp
	movq	%rsi, -72(%rsp)
	movl	60(%rsi), %ebx
	movl	$10, -76(%rsp)
	.p2align	4, 0x90
.LBB0_1:
	leal	(%r12,%rcx), %esi
	roll	$7, %esi
	xorl	%eax, %esi

#   movq	%rsi, -32(%rsp)
	movq	%rsi, -1048608(%rsp)

	leal	(%rsi,%r12), %eax
	roll	$9, %eax
	xorl	%edi, %eax
	movq	%rax, %rdi

#   movq	%rax, -16(%rsp)
	movq	%rax, -1048592(%rsp)

	addl	%esi, %eax
	roll	$13, %eax
	xorl	%ecx, %eax

#   movq	%rax, -8(%rsp)
	movq	%rax, -1048584(%rsp)

	addl	%edi, %eax
	roll	$18, %eax
	xorl	%r12d, %eax
	leal	(%r15,%r11), %ecx
	roll	$7, %ecx
	xorl	%edx, %ecx

#   movq	%rcx, -40(%rsp)
	movq	%rcx, -1048616(%rsp)

	leal	(%rcx,%r15), %edx
	roll	$9, %edx
	xorl	%r13d, %edx

#   movq	%rdx, -24(%rsp)
	movq	%rdx, -1048600(%rsp)

	leal	(%rdx,%rcx), %esi
	roll	$13, %esi
	xorl	%r11d, %esi
	leal	(%rsi,%rdx), %ecx
	roll	$18, %ecx
	xorl	%r15d, %ecx
	leal	(%r14,%r10), %edx
	roll	$7, %edx
	xorl	%ebp, %edx

#   movq	%rdx, -48(%rsp)
	movq	%rdx, -1048624(%rsp)

	leal	(%rdx,%r14), %r15d
	roll	$9, %r15d
	xorl	%r9d, %r15d
	leal	(%r15,%rdx), %edi
	roll	$13, %edi
	xorl	%r10d, %edi
	leal	(%rdi,%r15), %r13d
	roll	$18, %r13d
	xorl	%r14d, %r13d
	leal	(%rbx,%r8), %r10d
	roll	$7, %r10d

#   xorl	-88(%rsp), %r10d
	xorl	-1048664(%rsp), %r10d

	leal	(%r10,%rbx), %ebp
	roll	$9, %ebp

#   xorl	-96(%rsp), %ebp
	xorl	-1048672(%rsp), %ebp

	leal	(%r10,%rbp), %r14d
	roll	$13, %r14d
	xorl	%r8d, %r14d
	leal	(%r14,%rbp), %edx
	roll	$18, %edx
	xorl	%ebx, %edx

#   movq	%rdx, -56(%rsp)
	movq	%rdx, -1048632(%rsp)

	leal	(%r10,%rax), %r11d
	roll	$7, %r11d
	xorl	%esi, %r11d
	leal	(%r11,%rax), %r9d
	roll	$9, %r9d
	xorl	%r15d, %r9d
	leal	(%r9,%r11), %edx
	roll	$13, %edx
	xorl	%r10d, %edx

#   movq	%rdx, -88(%rsp)
	movq	%rdx, -1048664(%rsp)

	leal	(%rdx,%r9), %r12d
	roll	$18, %r12d
	xorl	%eax, %r12d

#   movq	-32(%rsp), %r8
	movq	-1048608(%rsp), %r8

	leal	(%rcx,%r8), %r10d
	roll	$7, %r10d
	xorl	%edi, %r10d
	leal	(%r10,%rcx), %edx
	roll	$9, %edx
	xorl	%ebp, %edx
	leal	(%rdx,%r10), %eax
	roll	$13, %eax
	xorl	%r8d, %eax

#   movq	%rdx, -96(%rsp)
	movq	%rdx, -1048672(%rsp)

	leal	(%rax,%rdx), %r15d
	roll	$18, %r15d
	xorl	%ecx, %r15d

#   movq	-40(%rsp), %rcx
	movq	-1048616(%rsp), %rcx

	leal	(%rcx,%r13), %r8d
	roll	$7, %r8d
	xorl	%r14d, %r8d
	leal	(%r8,%r13), %edi
	roll	$9, %edi

#   xorl	-16(%rsp), %edi
	xorl	-1048592(%rsp), %edi

	leal	(%rdi,%r8), %edx
	roll	$13, %edx
	xorl	%ecx, %edx
	leal	(%rdx,%rdi), %r14d
	roll	$18, %r14d
	xorl	%r13d, %r14d

#   movq	-48(%rsp), %rbx
	movq	-1048624(%rsp), %rbx

#   movq	-56(%rsp), %rsi
	movq	-1048632(%rsp), %rsi

	leal	(%rsi,%rbx), %ecx
	roll	$7, %ecx

#   xorl	-8(%rsp), %ecx
	xorl	-1048584(%rsp), %ecx

	leal	(%rcx,%rsi), %r13d
	roll	$9, %r13d

#   xorl	-24(%rsp), %r13d
	xorl	-1048600(%rsp), %r13d

	leal	(%rcx,%r13), %ebp
	roll	$13, %ebp
	xorl	%ebx, %ebp
	leal	(%rbp,%r13), %ebx
	roll	$18, %ebx
	xorl	%esi, %ebx
	decl	-76(%rsp)
	jne	.LBB0_1
	movq	-72(%rsp), %rsi
	addl	(%rsi), %r12d
	movq	-64(%rsp), %rsi
	movl	%r12d, (%rsi)
	movq	-72(%rsp), %rsi
	addl	4(%rsi), %r11d
	movq	-64(%rsp), %r12
	movl	%r11d, 4(%r12)
	addl	8(%rsi), %r9d
	movl	%r9d, 8(%r12)

#   movq	-88(%rsp), %r9
	movq	-1048664(%rsp), %r9

	addl	12(%rsi), %r9d
	movl	%r9d, 12(%r12)
	addl	16(%rsi), %eax
	movl	%eax, 16(%r12)
	addl	20(%rsi), %r15d
	movl	%r15d, 20(%r12)
	addl	24(%rsi), %r10d
	movl	%r10d, 24(%r12)

#   movq	-96(%rsp), %rax
	movq	-1048672(%rsp), %rax

	addl	28(%rsi), %eax
	movl	%eax, 28(%r12)
	addl	32(%rsi), %edi
	movl	%edi, 32(%r12)
	addl	36(%rsi), %edx
	movl	%edx, 36(%r12)
	addl	40(%rsi), %r14d
	movl	%r14d, 40(%r12)
	addl	44(%rsi), %r8d
	movl	%r8d, 44(%r12)
	addl	48(%rsi), %ecx
	movl	%ecx, 48(%r12)
	addl	52(%rsi), %r13d
	movl	%r13d, 52(%r12)
	addl	56(%rsi), %ebp
	movl	%ebp, 56(%r12)
	addl	60(%rsi), %ebx
	movl	%ebx, 60(%r12)

#   popq	%rbx
	mov		-1048576(%rsp), %rbx
	add		$8, %rsp

#   popq	%r12
	mov		-1048576(%rsp), %r12
	add		$8, %rsp

#   popq	%r13
	mov		-1048576(%rsp), %r13
	add		$8, %rsp

#   popq	%r14
	mov		-1048576(%rsp), %r14
	add		$8, %rsp

#   popq	%r15
	mov		-1048576(%rsp), %r15
	add		$8, %rsp

#   popq	%rbp
	mov		-1048576(%rsp), %rbp
	add		$8, %rsp

	retq
.Lfunc_end0:
	.size	salsa20_words, .Lfunc_end0-salsa20_words
	.globl	salsa20_block
	.p2align	4, 0x90
	.type	salsa20_block,@function
salsa20_block:
#   pushq	%rbx
	add		$-8, %rsp
	mov		%rbx, -1048576(%rsp)

	subq	$128, %rsp
	movq	%rdi, %rbx

#   movl	$1634760805, (%rsp)
	movl	$1634760805, -1048576(%rsp)

	movups	(%rsi), %xmm0

#   movups	%xmm0, 4(%rsp)
	movups	%xmm0, -1048572(%rsp)

#   movl	$857760878, 20(%rsp)
	movl	$857760878, -1048556(%rsp)

#   movl	%edx, 24(%rsp)
	movl	%edx, -1048552(%rsp)

	shrq	$32, %rdx

#   movl	%edx, 28(%rsp)
	movl	%edx, -1048548(%rsp)

#   movl	%ecx, 32(%rsp)
	movl	%ecx, -1048544(%rsp)

	shrq	$32, %rcx

#   movl	%ecx, 36(%rsp)
	movl	%ecx, -1048540(%rsp)

#   movl	$2036477234, 40(%rsp)
	movl	$2036477234, -1048536(%rsp)

	movups	16(%rsi), %xmm0

#   movups	%xmm0, 44(%rsp)
	movups	%xmm0, -1048532(%rsp)

#   movl	$1797285236, 60(%rsp)
	movl	$1797285236, -1048516(%rsp)

	leaq	64(%rsp), %rdi
	movq	%rsp, %rsi

#   callq	salsa20_words
	mov		%rbx, 128(%rsp)
	add		$-1048576, %rdi
	add		$-1048576, %rsi
	callq	salsa20_words
	mov		128(%rsp), %rbx

	movl	$8, %eax
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB1_1:
	movl	%edx, %esi
	andl	$-4, %esi

#   movl	64(%rsp,%rsi), %edi
	movl	-1048512(%rsp, %rsi, ), %edi

	leal	-8(%rax), %ecx
	andb	$16, %cl
	shrl	%cl, %edi
	movb	%dil, (%rbx,%rdx)

#   movl	64(%rsp,%rsi), %esi
	movl	-1048512(%rsp, %rsi, ), %esi

	movl	%eax, %ecx
	andb	$24, %cl
	shrl	%cl, %esi
	movb	%sil, 1(%rbx,%rdx)
	addq	$2, %rdx
	addl	$16, %eax
	cmpq	$64, %rdx
	jne	.LBB1_1
	addq	$128, %rsp

#   popq	%rbx
	mov		-1048576(%rsp), %rbx
	add		$8, %rsp

	retq
.Lfunc_end1:
	.size	salsa20_block, .Lfunc_end1-salsa20_block
	.globl	salsa20
	.p2align	4, 0x90
	.type	salsa20,@function
salsa20:
#   pushq	%rbp
	add		$-8, %rsp
	mov		%rbp, -1048576(%rsp)

#   pushq	%r15
	add		$-8, %rsp
	mov		%r15, -1048576(%rsp)

#   pushq	%r14
	add		$-8, %rsp
	mov		%r14, -1048576(%rsp)

#   pushq	%r13
	add		$-8, %rsp
	mov		%r13, -1048576(%rsp)

#   pushq	%r12
	add		$-8, %rsp
	mov		%r12, -1048576(%rsp)

#   pushq	%rbx
	add		$-8, %rsp
	mov		%rbx, -1048576(%rsp)

	subq	$200, %rsp
	testq	%rsi, %rsi
	je	.LBB2_6
	movq	%rcx, %r13
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	%rcx, %rbx
	shrq	$32, %rbx
	xorl	%ebp, %ebp
	jmp	.LBB2_2
	.p2align	4, 0x90
.LBB2_5:
	movl	%ebp, %eax
	andl	$63, %eax

#   movzbl	64(%rsp,%rax), %eax
	movzbl	-1048512(%rsp, %rax, ), %eax

	xorb	%al, (%r12,%rbp)
	incq	%rbp
	cmpq	%r15, %rbp
	je	.LBB2_6
.LBB2_2:
	testb	$63, %bpl
	jne	.LBB2_5
	movl	%ebp, %eax
	shrl	$6, %eax

#   movl	$1634760805, (%rsp)
	movl	$1634760805, -1048576(%rsp)

	movups	(%r14), %xmm0

#   movups	%xmm0, 4(%rsp)
	movups	%xmm0, -1048572(%rsp)

#   movl	$857760878, 20(%rsp)
	movl	$857760878, -1048556(%rsp)

#   movl	%r13d, 24(%rsp)
	movl	%r13d, -1048552(%rsp)

#   movl	%ebx, 28(%rsp)
	movl	%ebx, -1048548(%rsp)

#   movl	%eax, 32(%rsp)
	movl	%eax, -1048544(%rsp)

	movabsq	$8746603119078539264, %rax

#   movq	%rax, 36(%rsp)
	movq	%rax, -1048540(%rsp)

	movups	16(%r14), %xmm0

#   movups	%xmm0, 44(%rsp)
	movups	%xmm0, -1048532(%rsp)

#   movl	$1797285236, 60(%rsp)
	movl	$1797285236, -1048516(%rsp)

	leaq	128(%rsp), %rdi
	movq	%rsp, %rsi

#   callq	salsa20_words
	mov		%rbx, 200(%rsp)
	mov		%r12, 208(%rsp)
	mov		%r13, 216(%rsp)
	mov		%r14, 224(%rsp)
	mov		%r15, 232(%rsp)
	mov		%rbp, 240(%rsp)
	add		$-1048576, %rdi
	add		$-1048576, %rsi
	callq	salsa20_words
	mov		200(%rsp), %rbx
	mov		208(%rsp), %r12
	mov		216(%rsp), %r13
	mov		224(%rsp), %r14
	mov		232(%rsp), %r15
	mov		240(%rsp), %rbp

	movl	$8, %eax
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB2_4:
	movl	%edx, %ecx
	andl	$-4, %ecx

#   movl	128(%rsp,%rcx), %esi
	movl	-1048448(%rsp, %rcx, ), %esi

	leal	-8(%rax), %ecx
	andb	$16, %cl
	movl	%esi, %edi
	shrl	%cl, %edi

#   movb	%dil, 64(%rsp,%rdx)
	movb	%dil, -1048512(%rsp, %rdx, )

	movl	%eax, %ecx
	andb	$24, %cl
	shrl	%cl, %esi

#   movb	%sil, 65(%rsp,%rdx)
	movb	%sil, -1048511(%rsp, %rdx, )

	addq	$2, %rdx
	addl	$16, %eax
	cmpq	$64, %rdx
	jne	.LBB2_4
	jmp	.LBB2_5
.LBB2_6:
	addq	$200, %rsp

#   popq	%rbx
	mov		-1048576(%rsp), %rbx
	add		$8, %rsp

#   popq	%r12
	mov		-1048576(%rsp), %r12
	add		$8, %rsp

#   popq	%r13
	mov		-1048576(%rsp), %r13
	add		$8, %rsp

#   popq	%r14
	mov		-1048576(%rsp), %r14
	add		$8, %rsp

#   popq	%r15
	mov		-1048576(%rsp), %r15
	add		$8, %rsp

#   popq	%rbp
	mov		-1048576(%rsp), %rbp
	add		$8, %rsp

	retq
.Lfunc_end2:
	.size	salsa20, .Lfunc_end2-salsa20
	.globl	_start
	.p2align	4, 0x90
	.type	_start,@function
_start:
#   pushq	%r14
	add		$-8, %rsp
	mov		%r14, -1048576(%rsp)

#   pushq	%rbx
	add		$-8, %rsp
	mov		%rbx, -1048576(%rsp)

	subq	$72, %rsp
	movq	$1296236545, 16(%rsp)
	movq	$key, 24(%rsp)
	movq	$32, 32(%rsp)
	movq	$0, 40(%rsp)
	movq	$0, 48(%rsp)
	movq	$0, 56(%rsp)
	leaq	16(%rsp), %rax
	xorl	%edx, %edx
	rolq	$3, %rdi
	rolq	$13, %rdi
	rolq	$61, %rdi
	rolq	$51, %rdi
	xchgq	%rbx, %rbx
	movq	%rdx, 8(%rsp)
	movq	8(%rsp), %rax
	movq	$1296236545, 16(%rsp)
	movq	$nonce, 24(%rsp)
	movq	$8, 32(%rsp)
	movq	$0, 40(%rsp)
	movq	$0, 48(%rsp)
	movq	$0, 56(%rsp)
	leaq	16(%rsp), %rax
	xorl	%edx, %edx
	rolq	$3, %rdi
	rolq	$13, %rdi
	rolq	$61, %rdi
	rolq	$51, %rdi
	xchgq	%rbx, %rbx
	movq	%rdx, 8(%rsp)
	movq	8(%rsp), %rax
	movq	$1296236545, 16(%rsp)
	movq	$msg, 24(%rsp)
	movq	$128, 32(%rsp)
	movq	$0, 40(%rsp)
	movq	$0, 48(%rsp)
	movq	$0, 56(%rsp)
	leaq	16(%rsp), %rax
	xorl	%edx, %edx
	rolq	$3, %rdi
	rolq	$13, %rdi
	rolq	$61, %rdi
	rolq	$51, %rdi
	xchgq	%rbx, %rbx
	movq	%rdx, 8(%rsp)
	movq	8(%rsp), %rax
	movl	$128, %ebx
	movq	nonce(%rip), %r14
	.p2align	4, 0x90
.LBB3_1:
	movl	$msg, %edi
	movl	$key, %edx
	movq	%rbx, %rsi
	movq	%r14, %rcx

#   callq	salsa20
	mov		%rbx, 72(%rsp)
	mov		%r14, 80(%rsp)
	callq	salsa20
	mov		72(%rsp), %rbx
	mov		80(%rsp), %r14

	decq	%rbx
	cmpq	$78, %rbx
	jne	.LBB3_1
	movl	$60, %eax
	xorl	%edi, %edi
	syscall
	hlt
	addq	$72, %rsp

#   popq	%rbx
	mov		-1048576(%rsp), %rbx
	add		$8, %rsp

#   popq	%r14
	mov		-1048576(%rsp), %r14
	add		$8, %rsp

	retq
.Lfunc_end3:
	.size	_start, .Lfunc_end3-_start
	.type	key,@object
	.data
	.globl	key
	.p2align	4, 0x0
key:
	.ascii	"\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b"
	.size	key, 32
	.type	nonce,@object
	.bss
	.globl	nonce
	.p2align	3, 0x0
nonce:
	.quad	0
	.size	nonce, 8
	.type	msg,@object
	.data
	.globl	msg
	.p2align	4, 0x0
msg:
	.ascii	"\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b\b\001\002\003\004\005\006\007\007\006\005\004\003\002\001\b"
	.size	msg, 128
	.ident	"Debian clang version 16.0.6 (++20230610113325+7cbf1a259152-1~exp1~20230610233413.4)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym key
	.addrsig_sym nonce
	.addrsig_sym msg