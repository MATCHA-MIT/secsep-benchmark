salsa20_block:
# Variables in the function:
#     Taint variables: t1, t2, t3, t4, t5, t6
#     Type variables: alpha
.LFB3:
# Type at .LFB3
# Reg Type: {
#     rcx: data(t1),
#     rdx: data(t2),
#     rbx: alpha,
#     rsp: ptr(1, 0, UT),
#     rsi: ptr(5, 0, t3),
#     rdi: ptr(6, 0, t4)
#     }
# Other registers are uninitialized, and we should not allow read uninitialized reg.
# But for verification, you may just consider types not mentioned as data(T).
# Mem Type: {
#     (1, -8, 8): alpha
#     (1, -136, 64): data(UT),
#     (1, -72, 64): data(UT),
#     (5, 0, 32): data(t5),
#     (6, 0, 64): data(t6)
#     }
	pushq	%rbx
	movq	%rdi, %rbx
	addq	$-128, %rsp
	movq	(%rsi), %rax
	leaq	64(%rsp), %rdi
	movl	$1634760805, (%rsp)
	movq	%rax, 4(%rsp)
	movq	8(%rsi), %rax
	movl	$857760878, 20(%rsp)
	movq	%rax, 12(%rsp)
	movq	16(%rsi), %rax
	movq	%rdx, 24(%rsp)
	movq	%rax, 44(%rsp)
	movq	24(%rsi), %rax
	movq	%rsp, %rsi
	movq	%rcx, 32(%rsp)
	movq	%rax, 52(%rsp)
	movl	$2036477234, 40(%rsp)
	movl	$1797285236, 60(%rsp)
	call	salsa20_words               # For now, let's ignore function call
	xorl	%eax, %eax
.L7:
# Type at .L7
# Reg Type: {
#     rax: idx([0, 64), UT),
#     rbx: ptr(6, 0, t4),
#     rsp: ptr(1, -136, UT),
#     }
# Mem Type: {
#     (1, -8, 8): data(T), # pushq %rbx - we consider this as tainted data by default
#     (1, -136, 64): data(t1|t2|t5),
#     (1, -72, 64): data(t1|t2|t5),
#     (5, 0, 32): data(t5),
#     (6, 0, 64): data(t6)
#     }
	movl	%eax, %edx
	movl	%eax, %ecx
	sarl	$2, %edx
	andl	$3, %ecx
	movslq	%edx, %rdx
	sall	$3, %ecx
	movl	64(%rsp,%rdx,4), %edx
	shrl	%cl, %edx
	movb	%dl, (%rbx,%rax)
	addq	$1, %rax
	cmpq	$64, %rax
	jne	.L7
	subq	$-128, %rsp
	popq	%rbx
	ret
# Type at ret
# Reg Type: {
#     rax: idx(64, UT),
#     rbx: alpha,
#     rsp: ptr(1, 0, UT),
#     }
# Mem Type: {
#     (1, -8, 8): data(T), # pushq %rbx - we consider this as tainted data by default
#     (1, -136, 64): data(t1|t2|t5),
#     (1, -72, 64): data(t1|t2|t5),
#     (5, 0, 32): data(t5),
#     (6, 0, 64): data(t1|t2|t5|t6)
#     }
