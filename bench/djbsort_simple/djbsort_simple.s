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
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rsi, %rsi
	jle	.LBB0_18
# %bb.1:                                # %.preheader5
	movq	%rsi, %rcx
	leaq	(,%rsi,4), %rax
	xorl	%esi, %esi
	movq	%rcx, %rdx
	movq	%rcx, -16(%rsp)                 # 8-byte Spill
	jmp	.LBB0_2
	.p2align	4, 0x90
.LBB0_17:                               #   in Loop: Header=BB0_2 Depth=1
	decq	%rdx
	movq	%rsi, %r8
	incq	%r8
	movq	-8(%rsp), %rax                  # 8-byte Reload
	addq	$-4, %rax
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	movq	%r8, %rsi
	cmpq	%rcx, %r8
	je	.LBB0_18
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
                                        #     Child Loop BB0_9 Depth 2
                                        #       Child Loop BB0_11 Depth 3
                                        #         Child Loop BB0_13 Depth 4
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	cmpq	%rcx, %rdx
	jne	.LBB0_3
.LBB0_7:                                #   in Loop: Header=BB0_2 Depth=1
	cmpq	-16(%rsp), %rdx                 # 8-byte Folded Reload
	jge	.LBB0_17
# %bb.8:                                # %.preheader1
                                        #   in Loop: Header=BB0_2 Depth=1
	xorl	%r8d, %r8d
	movq	-16(%rsp), %r9                  # 8-byte Reload
	xorl	%r10d, %r10d
	jmp	.LBB0_9
	.p2align	4, 0x90
.LBB0_16:                               #   in Loop: Header=BB0_9 Depth=2
	decq	%r9
	incq	%r8
	cmpq	%rsi, %r8
	je	.LBB0_17
.LBB0_9:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_11 Depth 3
                                        #         Child Loop BB0_13 Depth 4
	movq	-16(%rsp), %r11                 # 8-byte Reload
	subq	%r9, %r11
	cmpq	%r11, %r10
	jge	.LBB0_16
# %bb.10:                               # %.preheader
                                        #   in Loop: Header=BB0_9 Depth=2
	leaq	(%rdi,%r10,4), %rbx
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_15:                               #   in Loop: Header=BB0_11 Depth=3
	incq	%r10
	addq	$4, %rbx
	cmpq	%r11, %r10
	jge	.LBB0_16
.LBB0_11:                               #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_9 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_13 Depth 4
	testq	%rdx, %r10
	jne	.LBB0_15
# %bb.12:                               #   in Loop: Header=BB0_11 Depth=3
	leaq	(%r10,%rdx), %r14
	movl	(%rdi,%r14,4), %ebp
	movq	%r9, %r15
	.p2align	4, 0x90
.LBB0_13:                               #   Parent Loop BB0_2 Depth=1
                                        #     Parent Loop BB0_9 Depth=2
                                        #       Parent Loop BB0_11 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	(%rbx,%r15,4), %ecx
	movl	%ecx, %r13d
	xorl	%ebp, %r13d
	movl	%ecx, %eax
	subl	%ebp, %eax
	movl	%eax, %r12d
	xorl	%ecx, %r12d
	andl	%r13d, %r12d
	xorl	%eax, %r12d
	sarl	$31, %r12d
	andl	%r13d, %r12d
	xorl	%r12d, %ebp
	xorl	%ecx, %r12d
	movl	%r12d, (%rbx,%r15,4)
	decq	%r15
	cmpq	%rdx, %r15
	jg	.LBB0_13
# %bb.14:                               #   in Loop: Header=BB0_11 Depth=3
	movl	%ebp, (%rdi,%r14,4)
	jmp	.LBB0_15
	.p2align	4, 0x90
.LBB0_3:                                # %.preheader3
                                        #   in Loop: Header=BB0_2 Depth=1
	movq	-8(%rsp), %rax                  # 8-byte Reload
	leaq	(%rdi,%rax), %r8
	xorl	%r9d, %r9d
	jmp	.LBB0_4
	.p2align	4, 0x90
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=2
	incq	%r9
	cmpq	%r9, %rsi
	je	.LBB0_7
.LBB0_4:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	testq	%rdx, %r9
	jne	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=2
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
	jmp	.LBB0_6
.LBB0_18:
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
