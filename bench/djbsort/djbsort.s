	.text
	.file	"bench_djbsort.c"
	.globl	int32_sort                      # -- Begin function int32_sort
	.p2align	4, 0x90
	.type	int32_sort,@function
int32_sort:                             # @int32_sort
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	cmpq	$2, %rsi
	jl	.LBB0_22
# %bb.1:                                # %.preheader7
	movl	$1, %ecx
	.p2align	4, 0x90
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	movq	%rcx, %rax
	movq	%rsi, %rdx
	subq	%rcx, %rdx
	addq	%rcx, %rcx
	cmpq	%rdx, %rax
	jl	.LBB0_2
# %bb.3:
	testq	%rax, %rax
	jle	.LBB0_22
# %bb.4:                                # %.preheader5
	movq	%rax, %rcx
	jmp	.LBB0_5
	.p2align	4, 0x90
.LBB0_21:                               #   in Loop: Header=BB0_5 Depth=1
	movq	%rcx, %rdx
	shrq	%rdx
	cmpq	$1, %rcx
	movq	%rdx, %rcx
	jbe	.LBB0_22
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_12 Depth 2
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_17 Depth 4
	movq	%rsi, %rdx
	subq	%rcx, %rdx
	jle	.LBB0_10
# %bb.6:                                # %.preheader3
                                        #   in Loop: Header=BB0_5 Depth=1
	leaq	(%rdi,%rcx,4), %r8
	xorl	%r9d, %r9d
	jmp	.LBB0_7
	.p2align	4, 0x90
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=2
	incq	%r9
	cmpq	%r9, %rdx
	je	.LBB0_10
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	testq	%rcx, %r9
	jne	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_7 Depth=2
	movl	(%r8,%r9,4), %r10d
	movl	(%rdi,%r9,4), %r11d
	movl	%r11d, %ebx
	xorl	%r10d, %ebx
	movl	%r10d, %ebp
	subl	%r11d, %ebp
	movl	%ebp, %r14d
	xorl	%r10d, %r14d
	andl	%ebx, %r14d
	xorl	%ebp, %r14d
	sarl	$31, %r14d
	andl	%ebx, %r14d
	xorl	%r14d, %r11d
	movl	%r11d, (%rdi,%r9,4)
	xorl	%r10d, %r14d
	movl	%r14d, (%r8,%r9,4)
	jmp	.LBB0_9
	.p2align	4, 0x90
.LBB0_10:                               #   in Loop: Header=BB0_5 Depth=1
	cmpq	%rcx, %rax
	jle	.LBB0_21
# %bb.11:                               # %.preheader1
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	%rax, %rdx
	xorl	%r8d, %r8d
	jmp	.LBB0_12
	.p2align	4, 0x90
.LBB0_20:                               #   in Loop: Header=BB0_12 Depth=2
	sarq	%rdx
	cmpq	%rcx, %rdx
	jle	.LBB0_21
.LBB0_12:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_15 Depth 3
                                        #         Child Loop BB0_17 Depth 4
	movq	%rsi, %r9
	subq	%rdx, %r9
	cmpq	%r9, %r8
	jge	.LBB0_20
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=2
	cmpq	%rcx, %rdx
	jg	.LBB0_15
# %bb.14:                               #   in Loop: Header=BB0_12 Depth=2
	movq	%r9, %r8
	jmp	.LBB0_20
	.p2align	4, 0x90
.LBB0_19:                               #   in Loop: Header=BB0_15 Depth=3
	incq	%r8
	cmpq	%r9, %r8
	jge	.LBB0_20
.LBB0_15:                               #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_17 Depth 4
	testq	%rcx, %r8
	jne	.LBB0_19
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=3
	leaq	(%r8,%rcx), %r10
	movl	(%rdi,%r10,4), %r11d
	movq	%rdx, %rbx
	.p2align	4, 0x90
.LBB0_17:                               #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_12 Depth=2
                                        #       Parent Loop BB0_15 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leaq	(%rbx,%r8), %r14
	movl	(%rdi,%r14,4), %ebp
	movl	%ebp, %r15d
	xorl	%r11d, %r15d
	movl	%ebp, %r12d
	subl	%r11d, %r12d
	movl	%r12d, %r13d
	xorl	%ebp, %r13d
	andl	%r15d, %r13d
	xorl	%r12d, %r13d
	sarl	$31, %r13d
	andl	%r15d, %r13d
	xorl	%r13d, %r11d
	xorl	%ebp, %r13d
	movl	%r13d, (%rdi,%r14,4)
	shrq	%rbx
	cmpq	%rcx, %rbx
	jg	.LBB0_17
# %bb.18:                               #   in Loop: Header=BB0_15 Depth=3
	movl	%r11d, (%rdi,%r10,4)
	jmp	.LBB0_19
.LBB0_22:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	int32_sort, .Lfunc_end0-int32_sort
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:
	pushq	%rax
	leaq	array(%rip), %rdi
	movl	$2048, %esi                     # imm = 0x800
	callq	int32_sort
	xorl	%eax, %eax
	popq	%rcx
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	array,@object                   # @array
	.section	secret,"aw",@progbits
	.globl	array
	.p2align	4, 0x90
array:
	.zero	8192
	.size	array, 8192

	.ident	"Ubuntu clang version 16.0.6 (23ubuntu4)"
	.section	".note.GNU-stack","",@progbits
