	.text
	.file	"bench_djbsort_simple.c"
	.globl	int32_sort                      # -- Begin function int32_sort
	.p2align	4, 0x90
	.type	int32_sort,@function
int32_sort:                             # @int32_sort
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	testq	%rsi, %rsi
	jle	.LBB0_19
# %bb.1:                                # %.preheader5
	movq	%rsi, %rax
	jmp	.LBB0_2
	.p2align	4, 0x90
.LBB0_18:                               #   in Loop: Header=BB0_2 Depth=1
	movq	%rax, %rcx
	shrq	%rcx
	cmpq	$1, %rax
	movq	%rcx, %rax
	jbe	.LBB0_19
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
                                        #     Child Loop BB0_9 Depth 2
                                        #       Child Loop BB0_12 Depth 3
                                        #         Child Loop BB0_14 Depth 4
	movq	%rsi, %rcx
	subq	%rax, %rcx
	jle	.LBB0_7
# %bb.3:                                # %.preheader3
                                        #   in Loop: Header=BB0_2 Depth=1
	leaq	(%rdi,%rax,4), %rdx
	xorl	%r8d, %r8d
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=2
	incq	%r8
	cmpq	%r8, %rcx
	je	.LBB0_7
.LBB0_4:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	testq	%rax, %r8
	jne	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=2
	movl	(%rdx,%r8,4), %r9d
	movl	(%rdi,%r8,4), %r10d
	movl	%r10d, %r11d
	xorl	%r9d, %r11d
	movl	%r9d, %ebx
	subl	%r10d, %ebx
	movl	%ebx, %ebp
	xorl	%r9d, %ebp
	andl	%r11d, %ebp
	xorl	%ebx, %ebp
	sarl	$31, %ebp
	andl	%r11d, %ebp
	xorl	%ebp, %r10d
	movl	%r10d, (%rdi,%r8,4)
	xorl	%r9d, %ebp
	movl	%ebp, (%rdx,%r8,4)
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_7:                                #   in Loop: Header=BB0_2 Depth=1
	cmpq	%rsi, %rax
	jge	.LBB0_18
# %bb.8:                                # %.preheader1
                                        #   in Loop: Header=BB0_2 Depth=1
	movq	%rsi, %rcx
	xorl	%edx, %edx
	jmp	.LBB0_9
	.p2align	4, 0x90
.LBB0_17:                               #   in Loop: Header=BB0_9 Depth=2
	shrq	%rcx
	cmpq	%rax, %rcx
	jle	.LBB0_18
.LBB0_9:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_12 Depth 3
                                        #         Child Loop BB0_14 Depth 4
	movq	%rsi, %r8
	subq	%rcx, %r8
	cmpq	%r8, %rdx
	jge	.LBB0_17
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=2
	cmpq	%rax, %rcx
	jg	.LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_9 Depth=2
	movq	%r8, %rdx
	jmp	.LBB0_17
	.p2align	4, 0x90
.LBB0_16:                               #   in Loop: Header=BB0_12 Depth=3
	incq	%rdx
	cmpq	%r8, %rdx
	jge	.LBB0_17
.LBB0_12:                               #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_9 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_14 Depth 4
	testq	%rax, %rdx
	jne	.LBB0_16
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=3
	leaq	(%rdx,%rax), %r9
	movl	(%rdi,%r9,4), %r10d
	movq	%rcx, %r11
	.p2align	4, 0x90
.LBB0_14:                               #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_9 Depth=2
                                        #       Parent Loop BB0_12 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	leaq	(%r11,%rdx), %rbx
	movl	(%rdi,%rbx,4), %ebp
	movl	%ebp, %r14d
	xorl	%r10d, %r14d
	movl	%ebp, %r15d
	subl	%r10d, %r15d
	movl	%r15d, %r12d
	xorl	%ebp, %r12d
	andl	%r14d, %r12d
	xorl	%r15d, %r12d
	sarl	$31, %r12d
	andl	%r14d, %r12d
	xorl	%r12d, %r10d
	xorl	%ebp, %r12d
	movl	%r12d, (%rdi,%rbx,4)
	shrq	%r11
	cmpq	%rax, %r11
	jg	.LBB0_14
# %bb.15:                               #   in Loop: Header=BB0_12 Depth=3
	movl	%r10d, (%rdi,%r9,4)
	jmp	.LBB0_16
.LBB0_19:
	popq	%rbx
	popq	%r12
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
