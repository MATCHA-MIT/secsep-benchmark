	.text
	.file	"bench_sha512.c"
	.globl	ERR_get_error                   # -- Begin function ERR_get_error
	.p2align	4, 0x90
	.type	ERR_get_error,@function
ERR_get_error:                          # @ERR_get_error
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	g_thread_locals(%rip), %rbx
	testq	%rbx, %rbx
	jne	.LBB0_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB0_2
# %bb.3:
	movq	%rax, %rbx
	movq	%rax, g_thread_locals(%rip)
.LBB0_4:
	movl	388(%rbx), %r14d
	xorl	%ebp, %ebp
	cmpl	384(%rbx), %r14d
	je	.LBB0_6
# %bb.5:
	incl	%r14d
	andl	$15, %r14d
	leaq	(%r14,%r14,2), %r15
	movl	16(%rbx,%r15,8), %ebp
	movq	8(%rbx,%r15,8), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%rbx,%r15,8)
	movq	$0, 16(%rbx,%r15,8)
	movl	%r14d, 388(%rbx)
	jmp	.LBB0_6
.LBB0_2:
	xorl	%ebp, %ebp
.LBB0_6:
	movl	%ebp, %eax
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ERR_get_error, .Lfunc_end0-ERR_get_error
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function get_error_values
	.type	get_error_values,@function
get_error_values:                       # @get_error_values
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$24, %rsp
	movq	%rdx, %rbp
	movl	%esi, %r13d
	movq	g_thread_locals(%rip), %rbx
	testq	%rbx, %rbx
	jne	.LBB1_4
# %bb.1:
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%r8, %r15
	movq	%r9, %r12
	movl	%edi, %r14d
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB1_2
# %bb.3:
	movq	%rax, %rbx
	movq	%rax, g_thread_locals(%rip)
	movl	%r14d, %edi
	movq	%r12, %r9
	movq	%r15, %r8
	movq	16(%rsp), %rcx                  # 8-byte Reload
.LBB1_4:
	movl	384(%rbx), %r14d
	movl	388(%rbx), %eax
	xorl	%r12d, %r12d
	cmpl	%r14d, %eax
	je	.LBB1_28
# %bb.5:
	testl	%r13d, %r13d
	movl	%r13d, 12(%rsp)                 # 4-byte Spill
	je	.LBB1_8
# %bb.6:
	testl	%edi, %edi
	je	.LBB1_9
# %bb.7:
	leaq	.L.str.17(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.get_error_values(%rip), %rcx
	movl	$240, %edx
	callq	__assert_fail@PLT
.LBB1_8:
	incl	%eax
	andl	$15, %eax
	movl	%eax, %r14d
.LBB1_9:
	movl	%r14d, %eax
	leaq	(%rax,%rax,2), %r13
	leaq	(%rbx,%r13,8), %r15
	movl	16(%rbx,%r13,8), %r12d
	testq	%rbp, %rbp
	je	.LBB1_15
# %bb.10:
	testq	%rcx, %rcx
	je	.LBB1_15
# %bb.11:
	movq	(%r15), %rax
	testq	%rax, %rax
	je	.LBB1_12
# %bb.13:
	movq	%rax, (%rbp)
	movzwl	20(%rbx,%r13,8), %eax
	jmp	.LBB1_14
.LBB1_2:
	xorl	%r12d, %r12d
	jmp	.LBB1_28
.LBB1_12:
	leaq	.L.str.18(%rip), %rax
	movq	%rax, (%rbp)
	xorl	%eax, %eax
.LBB1_14:
	movl	%eax, (%rcx)
.LBB1_15:
	testq	%r8, %r8
	je	.LBB1_19
# %bb.16:
	movq	8(%rbx,%r13,8), %rax
	testq	%rax, %rax
	je	.LBB1_17
# %bb.20:
	movq	%rax, (%r8)
	testq	%r9, %r9
	je	.LBB1_22
# %bb.21:
	movl	$3, (%r9)
.LBB1_22:
	testl	%edi, %edi
	je	.LBB1_28
# %bb.23:
	movq	%r15, %rbp
	leaq	(%rbx,%r13,8), %r15
	addq	$8, %r15
	cmpq	$0, (%r15)
	je	.LBB1_25
# %bb.24:
	movq	392(%rbx), %rdi
	callq	free@PLT
	movq	(%r15), %rax
	movq	%rax, 392(%rbx)
.LBB1_25:
	movq	$0, (%r15)
	movq	%rbp, %r15
	jmp	.LBB1_26
.LBB1_17:
	leaq	.L.str.9(%rip), %rax
	movq	%rax, (%r8)
	testq	%r9, %r9
	je	.LBB1_19
# %bb.18:
	movl	$0, (%r9)
.LBB1_19:
	testl	%edi, %edi
	je	.LBB1_28
.LBB1_26:
	cmpl	$0, 12(%rsp)                    # 4-byte Folded Reload
	jne	.LBB1_29
# %bb.27:
	movq	8(%rbx,%r13,8), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%r15)
	movq	$0, 16(%r15)
	movl	%r14d, 388(%rbx)
.LBB1_28:
	movl	%r12d, %eax
	addq	$24, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB1_29:
	leaq	.L.str.19(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.get_error_values(%rip), %rcx
	movl	$290, %edx                      # imm = 0x122
	callq	__assert_fail@PLT
.Lfunc_end1:
	.size	get_error_values, .Lfunc_end1-get_error_values
                                        # -- End function
	.globl	ERR_get_error_line              # -- Begin function ERR_get_error_line
	.p2align	4, 0x90
	.type	ERR_get_error_line,@function
ERR_get_error_line:                     # @ERR_get_error_line
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %rbx
	movq	%rdi, %r15
	movq	g_thread_locals(%rip), %r14
	testq	%r14, %r14
	jne	.LBB2_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB2_2
# %bb.3:
	movq	%rax, %r14
	movq	%rax, g_thread_locals(%rip)
.LBB2_4:
	movl	388(%r14), %r12d
	xorl	%ebp, %ebp
	cmpl	384(%r14), %r12d
	je	.LBB2_12
# %bb.5:
	incl	%r12d
	andl	$15, %r12d
	leaq	(%r12,%r12,2), %rax
	leaq	(%r14,%rax,8), %r13
	movl	16(%r14,%rax,8), %ebp
	testq	%r15, %r15
	je	.LBB2_11
# %bb.6:
	testq	%rbx, %rbx
	je	.LBB2_11
# %bb.7:
	movq	(%r13), %rcx
	testq	%rcx, %rcx
	je	.LBB2_8
# %bb.9:
	movzwl	20(%r14,%rax,8), %edx
	jmp	.LBB2_10
.LBB2_2:
	xorl	%ebp, %ebp
	jmp	.LBB2_12
.LBB2_8:
	xorl	%edx, %edx
	leaq	.L.str.18(%rip), %rcx
.LBB2_10:
	movq	%rcx, (%r15)
	movl	%edx, (%rbx)
.LBB2_11:
	movq	8(%r14,%rax,8), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%r13)
	movq	$0, 16(%r13)
	movl	%r12d, 388(%r14)
.LBB2_12:
	movl	%ebp, %eax
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end2:
	.size	ERR_get_error_line, .Lfunc_end2-ERR_get_error_line
                                        # -- End function
	.globl	ERR_get_error_line_data         # -- Begin function ERR_get_error_line_data
	.p2align	4, 0x90
	.type	ERR_get_error_line_data,@function
ERR_get_error_line_data:                # @ERR_get_error_line_data
# %bb.0:
	pushq	%rax
	movq	%rcx, %r9
	movq	%rdx, %r8
	movq	%rsi, %rcx
	movq	%rdi, %rdx
	movl	$1, %edi
	xorl	%esi, %esi
	callq	get_error_values
	popq	%rcx
	retq
.Lfunc_end3:
	.size	ERR_get_error_line_data, .Lfunc_end3-ERR_get_error_line_data
                                        # -- End function
	.globl	ERR_peek_error                  # -- Begin function ERR_peek_error
	.p2align	4, 0x90
	.type	ERR_peek_error,@function
ERR_peek_error:                         # @ERR_peek_error
# %bb.0:
	pushq	%rax
	movq	g_thread_locals(%rip), %rax
	testq	%rax, %rax
	jne	.LBB4_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB4_2
# %bb.3:
	movq	%rax, g_thread_locals(%rip)
.LBB4_4:
	movl	388(%rax), %edx
	xorl	%ecx, %ecx
	cmpl	384(%rax), %edx
	je	.LBB4_6
# %bb.5:
	incl	%edx
	andl	$15, %edx
	leaq	(%rdx,%rdx,2), %rcx
	movl	16(%rax,%rcx,8), %ecx
	jmp	.LBB4_6
.LBB4_2:
	xorl	%ecx, %ecx
.LBB4_6:
	movl	%ecx, %eax
	popq	%rcx
	retq
.Lfunc_end4:
	.size	ERR_peek_error, .Lfunc_end4-ERR_peek_error
                                        # -- End function
	.globl	ERR_peek_error_line             # -- Begin function ERR_peek_error_line
	.p2align	4, 0x90
	.type	ERR_peek_error_line,@function
ERR_peek_error_line:                    # @ERR_peek_error_line
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %rbx
	movq	%rdi, %r14
	movq	g_thread_locals(%rip), %rcx
	testq	%rcx, %rcx
	jne	.LBB5_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB5_2
# %bb.3:
	movq	%rax, %rcx
	movq	%rax, g_thread_locals(%rip)
.LBB5_4:
	movl	388(%rcx), %edx
	xorl	%eax, %eax
	cmpl	384(%rcx), %edx
	je	.LBB5_11
# %bb.5:
	incl	%edx
	andl	$15, %edx
	leaq	(%rdx,%rdx,2), %rsi
	movl	16(%rcx,%rsi,8), %eax
	testq	%r14, %r14
	je	.LBB5_11
# %bb.6:
	testq	%rbx, %rbx
	je	.LBB5_11
# %bb.7:
	movq	(%rcx,%rsi,8), %rdx
	testq	%rdx, %rdx
	je	.LBB5_8
# %bb.9:
	movzwl	20(%rcx,%rsi,8), %ecx
	jmp	.LBB5_10
.LBB5_2:
	xorl	%eax, %eax
	jmp	.LBB5_11
.LBB5_8:
	xorl	%ecx, %ecx
	leaq	.L.str.18(%rip), %rdx
.LBB5_10:
	movq	%rdx, (%r14)
	movl	%ecx, (%rbx)
.LBB5_11:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end5:
	.size	ERR_peek_error_line, .Lfunc_end5-ERR_peek_error_line
                                        # -- End function
	.globl	ERR_peek_error_line_data        # -- Begin function ERR_peek_error_line_data
	.p2align	4, 0x90
	.type	ERR_peek_error_line_data,@function
ERR_peek_error_line_data:               # @ERR_peek_error_line_data
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rcx, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	g_thread_locals(%rip), %rcx
	testq	%rcx, %rcx
	jne	.LBB6_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB6_2
# %bb.3:
	movq	%rax, %rcx
	movq	%rax, g_thread_locals(%rip)
.LBB6_4:
	movl	388(%rcx), %edx
	xorl	%eax, %eax
	cmpl	384(%rcx), %edx
	je	.LBB6_17
# %bb.5:
	incl	%edx
	andl	$15, %edx
	leaq	(%rdx,%rdx,2), %rdx
	movl	16(%rcx,%rdx,8), %eax
	testq	%r12, %r12
	je	.LBB6_11
# %bb.6:
	testq	%r15, %r15
	je	.LBB6_11
# %bb.7:
	movq	(%rcx,%rdx,8), %rsi
	testq	%rsi, %rsi
	je	.LBB6_8
# %bb.9:
	movzwl	20(%rcx,%rdx,8), %edi
	jmp	.LBB6_10
.LBB6_2:
	xorl	%eax, %eax
	jmp	.LBB6_17
.LBB6_8:
	xorl	%edi, %edi
	leaq	.L.str.18(%rip), %rsi
.LBB6_10:
	movq	%rsi, (%r12)
	movl	%edi, (%r15)
.LBB6_11:
	testq	%r14, %r14
	je	.LBB6_17
# %bb.12:
	movq	8(%rcx,%rdx,8), %rcx
	testq	%rcx, %rcx
	je	.LBB6_13
# %bb.14:
	movq	%rcx, (%r14)
	movl	$3, %ecx
	testq	%rbx, %rbx
	je	.LBB6_17
.LBB6_16:
	movl	%ecx, (%rbx)
.LBB6_17:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.LBB6_13:
	xorl	%ecx, %ecx
	leaq	.L.str.9(%rip), %rdx
	movq	%rdx, (%r14)
	testq	%rbx, %rbx
	jne	.LBB6_16
	jmp	.LBB6_17
.Lfunc_end6:
	.size	ERR_peek_error_line_data, .Lfunc_end6-ERR_peek_error_line_data
                                        # -- End function
	.globl	ERR_peek_last_error             # -- Begin function ERR_peek_last_error
	.p2align	4, 0x90
	.type	ERR_peek_last_error,@function
ERR_peek_last_error:                    # @ERR_peek_last_error
# %bb.0:
	pushq	%rax
	movq	g_thread_locals(%rip), %rax
	testq	%rax, %rax
	jne	.LBB7_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB7_2
# %bb.3:
	movq	%rax, g_thread_locals(%rip)
.LBB7_4:
	movl	384(%rax), %edx
	xorl	%ecx, %ecx
	cmpl	%edx, 388(%rax)
	je	.LBB7_6
# %bb.5:
	leaq	(%rdx,%rdx,2), %rcx
	movl	16(%rax,%rcx,8), %ecx
	jmp	.LBB7_6
.LBB7_2:
	xorl	%ecx, %ecx
.LBB7_6:
	movl	%ecx, %eax
	popq	%rcx
	retq
.Lfunc_end7:
	.size	ERR_peek_last_error, .Lfunc_end7-ERR_peek_last_error
                                        # -- End function
	.globl	ERR_peek_last_error_line        # -- Begin function ERR_peek_last_error_line
	.p2align	4, 0x90
	.type	ERR_peek_last_error_line,@function
ERR_peek_last_error_line:               # @ERR_peek_last_error_line
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rsi, %rbx
	movq	%rdi, %r14
	movq	g_thread_locals(%rip), %rcx
	testq	%rcx, %rcx
	jne	.LBB8_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB8_2
# %bb.3:
	movq	%rax, %rcx
	movq	%rax, g_thread_locals(%rip)
.LBB8_4:
	movl	384(%rcx), %edx
	xorl	%eax, %eax
	cmpl	%edx, 388(%rcx)
	je	.LBB8_11
# %bb.5:
	leaq	(%rdx,%rdx,2), %rsi
	movl	16(%rcx,%rsi,8), %eax
	testq	%r14, %r14
	je	.LBB8_11
# %bb.6:
	testq	%rbx, %rbx
	je	.LBB8_11
# %bb.7:
	movq	(%rcx,%rsi,8), %rdx
	testq	%rdx, %rdx
	je	.LBB8_8
# %bb.9:
	movzwl	20(%rcx,%rsi,8), %ecx
	jmp	.LBB8_10
.LBB8_2:
	xorl	%eax, %eax
	jmp	.LBB8_11
.LBB8_8:
	xorl	%ecx, %ecx
	leaq	.L.str.18(%rip), %rdx
.LBB8_10:
	movq	%rdx, (%r14)
	movl	%ecx, (%rbx)
.LBB8_11:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end8:
	.size	ERR_peek_last_error_line, .Lfunc_end8-ERR_peek_last_error_line
                                        # -- End function
	.globl	ERR_peek_last_error_line_data   # -- Begin function ERR_peek_last_error_line_data
	.p2align	4, 0x90
	.type	ERR_peek_last_error_line_data,@function
ERR_peek_last_error_line_data:          # @ERR_peek_last_error_line_data
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rcx, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	g_thread_locals(%rip), %rcx
	testq	%rcx, %rcx
	jne	.LBB9_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB9_2
# %bb.3:
	movq	%rax, %rcx
	movq	%rax, g_thread_locals(%rip)
.LBB9_4:
	movl	384(%rcx), %edx
	xorl	%eax, %eax
	cmpl	%edx, 388(%rcx)
	je	.LBB9_17
# %bb.5:
	leaq	(%rdx,%rdx,2), %rdx
	movl	16(%rcx,%rdx,8), %eax
	testq	%r12, %r12
	je	.LBB9_11
# %bb.6:
	testq	%r15, %r15
	je	.LBB9_11
# %bb.7:
	movq	(%rcx,%rdx,8), %rsi
	testq	%rsi, %rsi
	je	.LBB9_8
# %bb.9:
	movzwl	20(%rcx,%rdx,8), %edi
	jmp	.LBB9_10
.LBB9_2:
	xorl	%eax, %eax
	jmp	.LBB9_17
.LBB9_8:
	xorl	%edi, %edi
	leaq	.L.str.18(%rip), %rsi
.LBB9_10:
	movq	%rsi, (%r12)
	movl	%edi, (%r15)
.LBB9_11:
	testq	%r14, %r14
	je	.LBB9_17
# %bb.12:
	movq	8(%rcx,%rdx,8), %rcx
	testq	%rcx, %rcx
	je	.LBB9_13
# %bb.14:
	movq	%rcx, (%r14)
	movl	$3, %ecx
	testq	%rbx, %rbx
	je	.LBB9_17
.LBB9_16:
	movl	%ecx, (%rbx)
.LBB9_17:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.LBB9_13:
	xorl	%ecx, %ecx
	leaq	.L.str.9(%rip), %rdx
	movq	%rdx, (%r14)
	testq	%rbx, %rbx
	jne	.LBB9_16
	jmp	.LBB9_17
.Lfunc_end9:
	.size	ERR_peek_last_error_line_data, .Lfunc_end9-ERR_peek_last_error_line_data
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function ERR_clear_error
.LCPI10_0:
	.zero	16
	.text
	.globl	ERR_clear_error
	.p2align	4, 0x90
	.type	ERR_clear_error,@function
ERR_clear_error:                        # @ERR_clear_error
# %bb.0:
	pushq	%rbx
	movq	g_thread_locals(%rip), %rbx
	testq	%rbx, %rbx
	jne	.LBB10_3
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB10_4
# %bb.2:
	movq	%rax, %rbx
	movq	%rax, g_thread_locals(%rip)
.LBB10_3:
	movq	8(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%rbx)
	movq	$0, 16(%rbx)
	movq	32(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 24(%rbx)
	movq	$0, 40(%rbx)
	movq	56(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 48(%rbx)
	movq	$0, 64(%rbx)
	movq	80(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 72(%rbx)
	movq	$0, 88(%rbx)
	movq	104(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 96(%rbx)
	movq	$0, 112(%rbx)
	movq	128(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 120(%rbx)
	movq	$0, 136(%rbx)
	movq	152(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 144(%rbx)
	movq	$0, 160(%rbx)
	movq	176(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 168(%rbx)
	movq	$0, 184(%rbx)
	movq	200(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 192(%rbx)
	movq	$0, 208(%rbx)
	movq	224(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 216(%rbx)
	movq	$0, 232(%rbx)
	movq	248(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 240(%rbx)
	movq	$0, 256(%rbx)
	movq	272(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 264(%rbx)
	movq	$0, 280(%rbx)
	movq	296(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 288(%rbx)
	movq	$0, 304(%rbx)
	movq	320(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 312(%rbx)
	movq	$0, 328(%rbx)
	movq	344(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 336(%rbx)
	movq	$0, 352(%rbx)
	movq	368(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 360(%rbx)
	movq	$0, 376(%rbx)
	movq	392(%rbx), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 384(%rbx)
.LBB10_4:
	popq	%rbx
	retq
.Lfunc_end10:
	.size	ERR_clear_error, .Lfunc_end10-ERR_clear_error
                                        # -- End function
	.globl	ERR_remove_thread_state         # -- Begin function ERR_remove_thread_state
	.p2align	4, 0x90
	.type	ERR_remove_thread_state,@function
ERR_remove_thread_state:                # @ERR_remove_thread_state
# %bb.0:
	pushq	%rax
	testq	%rdi, %rdi
	jne	.LBB11_2
# %bb.1:
	callq	ERR_clear_error
	popq	%rax
	retq
.LBB11_2:
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.ERR_remove_thread_state(%rip), %rcx
	movl	$357, %edx                      # imm = 0x165
	callq	__assert_fail@PLT
.Lfunc_end11:
	.size	ERR_remove_thread_state, .Lfunc_end11-ERR_remove_thread_state
                                        # -- End function
	.globl	ERR_get_next_error_library      # -- Begin function ERR_get_next_error_library
	.p2align	4, 0x90
	.type	ERR_get_next_error_library,@function
ERR_get_next_error_library:             # @ERR_get_next_error_library
# %bb.0:
	movl	global_next_library(%rip), %eax
	leal	1(%rax), %ecx
	movl	%ecx, global_next_library(%rip)
                                        # kill: def $eax killed $eax killed $rax
	retq
.Lfunc_end12:
	.size	ERR_get_next_error_library, .Lfunc_end12-ERR_get_next_error_library
                                        # -- End function
	.globl	CRYPTO_MUTEX_lock_write         # -- Begin function CRYPTO_MUTEX_lock_write
	.p2align	4, 0x90
	.type	CRYPTO_MUTEX_lock_write,@function
CRYPTO_MUTEX_lock_write:                # @CRYPTO_MUTEX_lock_write
# %bb.0:
	retq
.Lfunc_end13:
	.size	CRYPTO_MUTEX_lock_write, .Lfunc_end13-CRYPTO_MUTEX_lock_write
                                        # -- End function
	.globl	CRYPTO_MUTEX_unlock_write       # -- Begin function CRYPTO_MUTEX_unlock_write
	.p2align	4, 0x90
	.type	CRYPTO_MUTEX_unlock_write,@function
CRYPTO_MUTEX_unlock_write:              # @CRYPTO_MUTEX_unlock_write
# %bb.0:
	retq
.Lfunc_end14:
	.size	CRYPTO_MUTEX_unlock_write, .Lfunc_end14-CRYPTO_MUTEX_unlock_write
                                        # -- End function
	.globl	ERR_remove_state                # -- Begin function ERR_remove_state
	.p2align	4, 0x90
	.type	ERR_remove_state,@function
ERR_remove_state:                       # @ERR_remove_state
# %bb.0:
	pushq	%rax
	callq	ERR_clear_error
	popq	%rax
	retq
.Lfunc_end15:
	.size	ERR_remove_state, .Lfunc_end15-ERR_remove_state
                                        # -- End function
	.globl	ERR_clear_system_error          # -- Begin function ERR_clear_system_error
	.p2align	4, 0x90
	.type	ERR_clear_system_error,@function
ERR_clear_system_error:                 # @ERR_clear_system_error
# %bb.0:
	pushq	%rax
	callq	__errno_location@PLT
	movl	$0, (%rax)
	popq	%rax
	retq
.Lfunc_end16:
	.size	ERR_clear_system_error, .Lfunc_end16-ERR_clear_system_error
                                        # -- End function
	.globl	ERR_lib_error_string            # -- Begin function ERR_lib_error_string
	.p2align	4, 0x90
	.type	ERR_lib_error_string,@function
ERR_lib_error_string:                   # @ERR_lib_error_string
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	cmpl	$570425343, %edi                # imm = 0x21FFFFFF
	jbe	.LBB17_2
# %bb.1:
	xorl	%ecx, %ecx
	jmp	.LBB17_3
.LBB17_2:
	shrl	$24, %edi
	leaq	kLibraryNames(%rip), %rax
	movq	(%rax,%rdi,8), %rcx
.LBB17_3:
	testq	%rcx, %rcx
	leaq	.L.str.2(%rip), %rax
	cmovneq	%rcx, %rax
	retq
.Lfunc_end17:
	.size	ERR_lib_error_string, .Lfunc_end17-ERR_lib_error_string
                                        # -- End function
	.globl	ERR_func_error_string           # -- Begin function ERR_func_error_string
	.p2align	4, 0x90
	.type	ERR_func_error_string,@function
ERR_func_error_string:                  # @ERR_func_error_string
# %bb.0:
	leaq	.L.str.3(%rip), %rax
	retq
.Lfunc_end18:
	.size	ERR_func_error_string, .Lfunc_end18-ERR_func_error_string
                                        # -- End function
	.globl	ERR_reason_error_string         # -- Begin function ERR_reason_error_string
	.p2align	4, 0x90
	.type	ERR_reason_error_string,@function
ERR_reason_error_string:                # @ERR_reason_error_string
# %bb.0:
	pushq	%rax
	movl	%edi, %ecx
	movl	%edi, %edx
	shrl	$24, %edx
	andl	$4095, %edi                     # imm = 0xFFF
	cmpl	$2, %edx
	jne	.LBB19_3
# %bb.1:
	cmpl	$126, %edi
	ja	.LBB19_6
# %bb.2:
	callq	strerror@PLT
	jmp	.LBB19_7
.LBB19_3:
	cmpl	$33, %edi
	ja	.LBB19_8
# %bb.4:
	movl	%edi, %eax
	leaq	kLibraryNames(%rip), %rcx
.LBB19_5:
	movq	(%rcx,%rax,8), %rax
	jmp	.LBB19_7
.LBB19_8:
	cmpl	$99, %edi
	ja	.LBB19_11
# %bb.9:
	addl	$-65, %edi
	cmpl	$5, %edi
	jae	.LBB19_6
# %bb.10:
	movslq	%edi, %rax
	leaq	.Lswitch.table.ERR_error_string_n(%rip), %rcx
	jmp	.LBB19_5
.LBB19_6:
	xorl	%eax, %eax
.LBB19_7:
	testq	%rax, %rax
	leaq	.L.str.4(%rip), %rcx
	cmovneq	%rax, %rcx
	movq	%rcx, %rax
	popq	%rcx
	retq
.LBB19_11:
	xorl	%eax, %eax
	cmpl	$1073741823, %ecx               # imm = 0x3FFFFFFF
	ja	.LBB19_7
# %bb.12:
	cmpl	$2047, %edi                     # imm = 0x7FF
	ja	.LBB19_7
# %bb.13:
	shll	$26, %edx
	shll	$15, %edi
	orl	%edx, %edi
	shrl	$15, %edi
	movl	$755, %ecx                      # imm = 0x2F3
	xorl	%eax, %eax
	leaq	kOpenSSLReasonValues(%rip), %rdx
	xorl	%esi, %esi
	jmp	.LBB19_16
	.p2align	4, 0x90
.LBB19_14:                              #   in Loop: Header=BB19_16 Depth=1
	movq	%r8, %rcx
	cmpq	%rcx, %rsi
	jae	.LBB19_7
.LBB19_16:                              # =>This Inner Loop Header: Depth=1
	leaq	(%rcx,%rsi), %r8
	shrq	%r8
	movl	(%rdx,%r8,4), %r9d
	movl	%r9d, %r10d
	shrl	$15, %r10d
	cmpl	%r10d, %edi
	jb	.LBB19_14
# %bb.17:                               #   in Loop: Header=BB19_16 Depth=1
	jbe	.LBB19_20
# %bb.18:                               #   in Loop: Header=BB19_16 Depth=1
	incq	%r8
	movq	%r8, %rsi
	cmpq	%rcx, %rsi
	jb	.LBB19_16
	jmp	.LBB19_7
.LBB19_20:
	andl	$32767, %r9d                    # imm = 0x7FFF
	leaq	kOpenSSLReasonStringData(%rip), %rax
	addq	%r9, %rax
	jmp	.LBB19_7
.Lfunc_end19:
	.size	ERR_reason_error_string, .Lfunc_end19-ERR_reason_error_string
                                        # -- End function
	.globl	ERR_error_string                # -- Begin function ERR_error_string
	.p2align	4, 0x90
	.type	ERR_error_string,@function
ERR_error_string:                       # @ERR_error_string
# %bb.0:
	pushq	%rax
	testq	%rsi, %rsi
	leaq	ERR_error_string.buf(%rip), %rax
	cmoveq	%rax, %rsi
	xorps	%xmm0, %xmm0
	movups	%xmm0, 96(%rsi)
	movups	%xmm0, 80(%rsi)
	movups	%xmm0, 64(%rsi)
	movups	%xmm0, 48(%rsi)
	movups	%xmm0, 32(%rsi)
	movups	%xmm0, 16(%rsi)
	movups	%xmm0, (%rsi)
	movq	$0, 112(%rsi)
	movl	$120, %edx
	callq	ERR_error_string_n
	popq	%rcx
	retq
.Lfunc_end20:
	.size	ERR_error_string, .Lfunc_end20-ERR_error_string
                                        # -- End function
	.globl	ERR_error_string_n              # -- Begin function ERR_error_string_n
	.p2align	4, 0x90
	.type	ERR_error_string_n,@function
ERR_error_string_n:                     # @ERR_error_string_n
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$136, %rsp
	testq	%rdx, %rdx
	je	.LBB21_3
# %bb.1:
	movq	%rdx, %r14
	movq	%rsi, %rbx
	movl	%edi, %ebp
	movl	%edi, %r13d
	shrl	$24, %r13d
	cmpl	$570425343, %edi                # imm = 0x21FFFFFF
	jbe	.LBB21_4
# %bb.2:
	xorl	%r8d, %r8d
	jmp	.LBB21_5
.LBB21_3:
	xorl	%ebx, %ebx
	jmp	.LBB21_28
.LBB21_4:
	movl	%r13d, %eax
	leaq	kLibraryNames(%rip), %rcx
	movq	(%rcx,%rax,8), %r8
.LBB21_5:
	movl	%ebp, %r12d
	andl	$4095, %r12d                    # imm = 0xFFF
	cmpl	$2, %r13d
	jne	.LBB21_8
# %bb.6:
	cmpl	$126, %r12d
	ja	.LBB21_11
# %bb.7:
	movl	%r12d, %edi
	movq	%r8, %r15
	callq	strerror@PLT
	movq	%r15, %r8
	movq	%rax, %r15
	jmp	.LBB21_12
.LBB21_8:
	cmpl	$33, %r12d
	ja	.LBB21_29
# %bb.9:
	movl	%r12d, %eax
	leaq	kLibraryNames(%rip), %rcx
.LBB21_10:
	movq	(%rcx,%rax,8), %r15
	jmp	.LBB21_12
.LBB21_29:
	cmpl	$99, %r12d
	ja	.LBB21_32
# %bb.30:
	leal	-65(%r12), %eax
	cmpl	$5, %eax
	jae	.LBB21_11
# %bb.31:
	cltq
	leaq	.Lswitch.table.ERR_error_string_n(%rip), %rcx
	jmp	.LBB21_10
.LBB21_11:
	xorl	%r15d, %r15d
.LBB21_12:
	testq	%r8, %r8
	je	.LBB21_24
# %bb.13:
	testq	%r15, %r15
	je	.LBB21_25
.LBB21_14:
	leaq	.L.str.7(%rip), %rdx
	movq	%rbx, %rdi
	movq	%r14, %rsi
	movl	%ebp, %ecx
	movq	%r15, %r9
	xorl	%eax, %eax
	callq	BIO_snprintf
	movq	%rbx, %rdi
	callq	strlen@PLT
	cmpq	$5, %r14
	jb	.LBB21_28
# %bb.15:
	decq	%r14
	cmpq	%r14, %rax
	jne	.LBB21_28
# %bb.16:
	leaq	(%rbx,%rax), %r14
	addq	$-4, %r14
	movq	%rbx, %rdi
	movl	$58, %esi
	callq	strchr@PLT
	movl	$4, %edx
	testq	%rax, %rax
	je	.LBB21_26
# %bb.17:
	cmpq	%r14, %rax
	ja	.LBB21_26
# %bb.18:
	incq	%rax
	movq	%rax, %rdi
	movl	$58, %esi
	callq	strchr@PLT
	leaq	1(%r14), %rdi
	movl	$3, %edx
	testq	%rax, %rax
	je	.LBB21_27
# %bb.19:
	cmpq	%rdi, %rax
	ja	.LBB21_27
# %bb.20:
	incq	%rax
	movq	%rax, %rdi
	movl	$58, %esi
	callq	strchr@PLT
	leaq	2(%r14), %rdi
	movl	$2, %edx
	testq	%rax, %rax
	je	.LBB21_27
# %bb.21:
	cmpq	%rdi, %rax
	ja	.LBB21_27
# %bb.22:
	incq	%rax
	movq	%rax, %rdi
	movl	$58, %esi
	callq	strchr@PLT
	addq	$3, %r14
	movl	$1, %edx
	testq	%rax, %rax
	je	.LBB21_26
# %bb.23:
	movq	%r14, %rdi
	cmpq	%r14, %rax
	jbe	.LBB21_28
	jmp	.LBB21_27
.LBB21_24:
	leaq	.L.str.5(%rip), %rdx
	movq	%rsp, %rdi
	movl	$64, %esi
	movl	%r13d, %ecx
	xorl	%eax, %eax
	callq	BIO_snprintf
	movq	%rsp, %r8
	testq	%r15, %r15
	jne	.LBB21_14
.LBB21_25:
	leaq	.L.str.6(%rip), %rdx
	leaq	64(%rsp), %r15
	movl	$64, %esi
	movq	%r15, %rdi
	movl	%r12d, %ecx
	xorl	%eax, %eax
	movq	%r8, %r12
	callq	BIO_snprintf
	movq	%r12, %r8
	jmp	.LBB21_14
.LBB21_26:
	movq	%r14, %rdi
.LBB21_27:
	movl	$58, %esi
	callq	memset@PLT
.LBB21_28:
	movq	%rbx, %rax
	addq	$136, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB21_32:
	xorl	%r15d, %r15d
	cmpl	$1073741823, %ebp               # imm = 0x3FFFFFFF
	ja	.LBB21_12
# %bb.33:
	cmpl	$2047, %r12d                    # imm = 0x7FF
	ja	.LBB21_12
# %bb.34:
	movl	%r13d, %ecx
	shll	$26, %ecx
	movl	%r12d, %eax
	shll	$15, %eax
	orl	%ecx, %eax
	shrl	$15, %eax
	movl	$755, %ecx                      # imm = 0x2F3
	xorl	%r15d, %r15d
	leaq	kOpenSSLReasonValues(%rip), %rdx
	xorl	%esi, %esi
	jmp	.LBB21_37
	.p2align	4, 0x90
.LBB21_35:                              #   in Loop: Header=BB21_37 Depth=1
	movq	%rdi, %rcx
	cmpq	%rcx, %rsi
	jae	.LBB21_12
.LBB21_37:                              # =>This Inner Loop Header: Depth=1
	leaq	(%rcx,%rsi), %rdi
	shrq	%rdi
	movl	(%rdx,%rdi,4), %r10d
	movl	%r10d, %r9d
	shrl	$15, %r9d
	cmpl	%r9d, %eax
	jb	.LBB21_35
# %bb.38:                               #   in Loop: Header=BB21_37 Depth=1
	jbe	.LBB21_41
# %bb.39:                               #   in Loop: Header=BB21_37 Depth=1
	incq	%rdi
	movq	%rdi, %rsi
	cmpq	%rcx, %rsi
	jb	.LBB21_37
	jmp	.LBB21_12
.LBB21_41:
	andl	$32767, %r10d                   # imm = 0x7FFF
	leaq	kOpenSSLReasonStringData(%rip), %r15
	addq	%r10, %r15
	jmp	.LBB21_12
.Lfunc_end21:
	.size	ERR_error_string_n, .Lfunc_end21-ERR_error_string_n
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
	je	.LBB22_2
# %bb.1:
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.LBB22_2:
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
.Lfunc_end22:
	.size	BIO_snprintf, .Lfunc_end22-BIO_snprintf
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function ERR_print_errors_cb
.LCPI23_0:
	.zero	16
	.text
	.globl	ERR_print_errors_cb
	.p2align	4, 0x90
	.type	ERR_print_errors_cb,@function
ERR_print_errors_cb:                    # @ERR_print_errors_cb
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$1208, %rsp                     # imm = 0x4B8
	movq	%rsi, 32(%rsp)                  # 8-byte Spill
	movq	%rdi, 24(%rsp)                  # 8-byte Spill
	movq	g_thread_locals(%rip), %rax
	testq	%rax, %rax
	jne	.LBB23_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB23_2
# %bb.3:
	movq	%rax, g_thread_locals(%rip)
	jmp	.LBB23_4
.LBB23_2:
	xorl	%eax, %eax
.LBB23_4:
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	.p2align	4, 0x90
.LBB23_5:                               # =>This Inner Loop Header: Depth=1
	movq	g_thread_locals(%rip), %r13
	testq	%r13, %r13
	jne	.LBB23_8
# %bb.6:                                #   in Loop: Header=BB23_5 Depth=1
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB23_16
# %bb.7:                                #   in Loop: Header=BB23_5 Depth=1
	movq	%rax, %r13
	movq	%rax, g_thread_locals(%rip)
.LBB23_8:                               #   in Loop: Header=BB23_5 Depth=1
	movl	388(%r13), %r15d
	cmpl	384(%r13), %r15d
	je	.LBB23_16
# %bb.9:                                #   in Loop: Header=BB23_5 Depth=1
	incl	%r15d
	andl	$15, %r15d
	leaq	(%r15,%r15,2), %rbp
	movq	(%r13,%rbp,8), %rax
	testq	%rax, %rax
	je	.LBB23_10
# %bb.11:                               #   in Loop: Header=BB23_5 Depth=1
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movzwl	20(%r13,%rbp,8), %eax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB23_12
	.p2align	4, 0x90
.LBB23_10:                              #   in Loop: Header=BB23_5 Depth=1
	xorl	%eax, %eax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	leaq	.L.str.18(%rip), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
.LBB23_12:                              #   in Loop: Header=BB23_5 Depth=1
	movl	16(%r13,%rbp,8), %r14d
	movq	8(%r13,%rbp,8), %r12
	leaq	.L.str.9(%rip), %rbx
	testq	%r12, %r12
	je	.LBB23_14
# %bb.13:                               #   in Loop: Header=BB23_5 Depth=1
	leaq	8(,%rbp,8), %rbx
	addq	%r13, %rbx
	movq	392(%r13), %rdi
	callq	free@PLT
	movq	(%rbx), %rax
	movq	%rax, 392(%r13)
	movq	%r12, %rbx
.LBB23_14:                              #   in Loop: Header=BB23_5 Depth=1
	leaq	(,%rbp,8), %rax
	addq	%r13, %rax
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%rax)
	movq	$0, 16(%rax)
	movl	%r15d, 388(%r13)
	testl	%r14d, %r14d
	movq	40(%rsp), %r15                  # 8-byte Reload
	je	.LBB23_16
# %bb.15:                               #   in Loop: Header=BB23_5 Depth=1
	movl	$120, %edx
	movl	%r14d, %edi
	leaq	48(%rsp), %r14
	movq	%r14, %rsi
	callq	ERR_error_string_n
	movl	$1024, %esi                     # imm = 0x400
	leaq	176(%rsp), %r12
	movq	%r12, %rdi
	leaq	.L.str.8(%rip), %rdx
	movq	%r15, %rcx
	movq	%r14, %r8
	movq	8(%rsp), %r9                    # 8-byte Reload
	xorl	%eax, %eax
	pushq	%rbx
	pushq	24(%rsp)                        # 8-byte Folded Reload
	callq	BIO_snprintf
	addq	$16, %rsp
	movq	%r12, %rdi
	callq	strlen@PLT
	movq	%r12, %rdi
	movq	%rax, %rsi
	movq	32(%rsp), %rdx                  # 8-byte Reload
	callq	*24(%rsp)                       # 8-byte Folded Reload
	testl	%eax, %eax
	jg	.LBB23_5
.LBB23_16:
	addq	$1208, %rsp                     # imm = 0x4B8
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end23:
	.size	ERR_print_errors_cb, .Lfunc_end23-ERR_print_errors_cb
                                        # -- End function
	.globl	ERR_print_errors_fp             # -- Begin function ERR_print_errors_fp
	.p2align	4, 0x90
	.type	ERR_print_errors_fp,@function
ERR_print_errors_fp:                    # @ERR_print_errors_fp
# %bb.0:
	pushq	%rax
	movq	%rdi, %rsi
	leaq	print_errors_to_file(%rip), %rdi
	callq	ERR_print_errors_cb
	popq	%rax
	retq
.Lfunc_end24:
	.size	ERR_print_errors_fp, .Lfunc_end24-ERR_print_errors_fp
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function print_errors_to_file
	.type	print_errors_to_file,@function
print_errors_to_file:                   # @print_errors_to_file
# %bb.0:
	pushq	%rax
	cmpb	$0, (%rdi,%rsi)
	jne	.LBB25_2
# %bb.1:
	movq	%rdx, %rsi
	callq	fputs@PLT
	notl	%eax
	shrl	$31, %eax
	popq	%rcx
	retq
.LBB25_2:
	leaq	.L.str.58(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.print_errors_to_file(%rip), %rcx
	movl	$622, %edx                      # imm = 0x26E
	callq	__assert_fail@PLT
.Lfunc_end25:
	.size	print_errors_to_file, .Lfunc_end25-print_errors_to_file
                                        # -- End function
	.globl	ERR_put_error                   # -- Begin function ERR_put_error
	.p2align	4, 0x90
	.type	ERR_put_error,@function
ERR_put_error:                          # @ERR_put_error
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movl	%r8d, %ebp
	movq	%rcx, %r15
	movl	%edx, %r14d
	movl	%edi, %ebx
	movq	g_thread_locals(%rip), %r12
	testq	%r12, %r12
	je	.LBB26_1
# %bb.3:
	cmpl	$2, %ebx
	je	.LBB26_4
	jmp	.LBB26_6
.LBB26_1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB26_9
# %bb.2:
	movq	%rax, %r12
	movq	%rax, g_thread_locals(%rip)
	cmpl	$2, %ebx
	jne	.LBB26_6
.LBB26_4:
	testl	%r14d, %r14d
	jne	.LBB26_6
# %bb.5:
	callq	__errno_location@PLT
	movl	(%rax), %r14d
.LBB26_6:
	movl	384(%r12), %ecx
	leal	1(%rcx), %eax
	andl	$15, %eax
	movl	%eax, 384(%r12)
	cmpl	388(%r12), %eax
	jne	.LBB26_8
# %bb.7:
	addl	$2, %ecx
	andl	$15, %ecx
	movl	%ecx, 388(%r12)
.LBB26_8:
	movl	%eax, %eax
	leaq	(%rax,%rax,2), %r13
	movq	8(%r12,%r13,8), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 8(%r12,%r13,8)
	movq	%r15, (%r12,%r13,8)
	movw	%bp, 20(%r12,%r13,8)
	shll	$24, %ebx
	andl	$4095, %r14d                    # imm = 0xFFF
	orl	%ebx, %r14d
	movl	%r14d, 16(%r12,%r13,8)
.LBB26_9:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end26:
	.size	ERR_put_error, .Lfunc_end26-ERR_put_error
                                        # -- End function
	.globl	ERR_add_error_data              # -- Begin function ERR_add_error_data
	.p2align	4, 0x90
	.type	ERR_add_error_data,@function
ERR_add_error_data:                     # @ERR_add_error_data
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$264, %rsp                      # imm = 0x108
	movq	%rsi, 88(%rsp)
	movq	%rdx, 96(%rsp)
	movq	%rcx, 104(%rsp)
	movq	%r8, 112(%rsp)
	movq	%r9, 120(%rsp)
	testb	%al, %al
	je	.LBB27_40
# %bb.39:
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm1, 144(%rsp)
	movaps	%xmm2, 160(%rsp)
	movaps	%xmm3, 176(%rsp)
	movaps	%xmm4, 192(%rsp)
	movaps	%xmm5, 208(%rsp)
	movaps	%xmm6, 224(%rsp)
	movaps	%xmm7, 240(%rsp)
.LBB27_40:
	leaq	80(%rsp), %rax
	movq	%rax, 32(%rsp)
	leaq	320(%rsp), %rcx
	movq	%rcx, 24(%rsp)
	movabsq	$206158430216, %rcx             # imm = 0x3000000008
	movq	%rcx, 16(%rsp)
	movq	%rax, 64(%rsp)
	movq	16(%rsp), %rax
	movq	%rax, 48(%rsp)
	movq	24(%rsp), %rax
	movq	%rax, 56(%rsp)
	movl	%edi, %r15d
	movl	%edi, 8(%rsp)                   # 4-byte Spill
	testl	%edi, %edi
	je	.LBB27_1
# %bb.2:
	movl	48(%rsp), %ebx
	movq	64(%rsp), %r14
	movq	56(%rsp), %rax
	xorl	%r12d, %r12d
	movq	%r15, %r13
	jmp	.LBB27_3
	.p2align	4, 0x90
.LBB27_8:                               #   in Loop: Header=BB27_3 Depth=1
	movq	%rbp, %rax
	decq	%r13
	je	.LBB27_9
.LBB27_3:                               # =>This Inner Loop Header: Depth=1
	cmpl	$40, %ebx
	ja	.LBB27_5
# %bb.4:                                #   in Loop: Header=BB27_3 Depth=1
	movq	%rax, %rbp
	movl	%ebx, %eax
	addq	%r14, %rax
	addl	$8, %ebx
	movl	%ebx, 48(%rsp)
	jmp	.LBB27_6
	.p2align	4, 0x90
.LBB27_5:                               #   in Loop: Header=BB27_3 Depth=1
	leaq	8(%rax), %rbp
	movq	%rbp, 56(%rsp)
.LBB27_6:                               #   in Loop: Header=BB27_3 Depth=1
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	je	.LBB27_8
# %bb.7:                                #   in Loop: Header=BB27_3 Depth=1
	callq	strlen@PLT
	addq	%rax, %r12
	jae	.LBB27_8
	jmp	.LBB27_37
.LBB27_9:
	cmpq	$-1, %r12
	jne	.LBB27_10
	jmp	.LBB27_37
.LBB27_1:
	xorl	%r12d, %r12d
.LBB27_10:
	leaq	1(%r12), %rdi
	movq	%rdi, 72(%rsp)                  # 8-byte Spill
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB27_37
# %bb.11:
	movq	%rax, %rbx
	movb	$0, (%rax)
	cmpl	$0, 8(%rsp)                     # 4-byte Folded Reload
	je	.LBB27_15
# %bb.12:
	leaq	1(%r12), %r13
	movq	%r12, %rax
	negq	%rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	xorl	%ebp, %ebp
	jmp	.LBB27_13
.LBB27_27:                              #   in Loop: Header=BB27_13 Depth=1
	leaq	(%rbx,%r14), %rcx
	xorl	%eax, %eax
.LBB27_33:                              #   in Loop: Header=BB27_13 Depth=1
	movb	$0, (%rcx)
.LBB27_34:                              #   in Loop: Header=BB27_13 Depth=1
	addq	%rax, %r14
	callq	strlen@PLT
	addq	%r14, %rax
	cmpq	%r12, %rax
	ja	.LBB27_38
.LBB27_35:                              #   in Loop: Header=BB27_13 Depth=1
	incq	%rbp
	cmpq	%r15, %rbp
	je	.LBB27_15
.LBB27_13:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB27_23 Depth 2
                                        #     Child Loop BB27_29 Depth 2
	movl	16(%rsp), %ecx
	cmpq	$40, %rcx
	ja	.LBB27_20
# %bb.14:                               #   in Loop: Header=BB27_13 Depth=1
	movq	%rcx, %rax
	addq	32(%rsp), %rax
	addl	$8, %ecx
	movl	%ecx, 16(%rsp)
	jmp	.LBB27_21
	.p2align	4, 0x90
.LBB27_20:                              #   in Loop: Header=BB27_13 Depth=1
	movq	24(%rsp), %rax
	leaq	8(%rax), %rcx
	movq	%rcx, 24(%rsp)
.LBB27_21:                              #   in Loop: Header=BB27_13 Depth=1
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	je	.LBB27_35
# %bb.22:                               # %.preheader
                                        #   in Loop: Header=BB27_13 Depth=1
	xorl	%r14d, %r14d
	.p2align	4, 0x90
.LBB27_23:                              #   Parent Loop BB27_13 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	cmpb	$0, (%rbx,%r14)
	je	.LBB27_26
# %bb.24:                               #   in Loop: Header=BB27_23 Depth=2
	incq	%r14
	cmpq	%r14, %r13
	jne	.LBB27_23
# %bb.25:                               #   in Loop: Header=BB27_13 Depth=1
	movq	72(%rsp), %r14                  # 8-byte Reload
	xorl	%eax, %eax
	jmp	.LBB27_34
	.p2align	4, 0x90
.LBB27_26:                              #   in Loop: Header=BB27_13 Depth=1
	movq	%r12, %rax
	subq	%r14, %rax
	leaq	1(%rax), %rcx
	cmpq	$2, %rcx
	jb	.LBB27_27
# %bb.28:                               #   in Loop: Header=BB27_13 Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	leaq	(%rcx,%r14), %rsi
	leaq	(%rbx,%r14), %rcx
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB27_29:                              #   Parent Loop BB27_13 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movzbl	(%rdi,%rdx), %r8d
	testb	%r8b, %r8b
	je	.LBB27_32
# %bb.30:                               #   in Loop: Header=BB27_29 Depth=2
	movb	%r8b, (%rcx,%rdx)
	incq	%rdx
	movq	%rsi, %r8
	addq	%rdx, %r8
	jne	.LBB27_29
# %bb.31:                               # %..loopexit_crit_edge
                                        #   in Loop: Header=BB27_13 Depth=1
	addq	%rdx, %rdi
	addq	%rdx, %rcx
	jmp	.LBB27_33
.LBB27_32:                              # %.loopexitsplit
                                        #   in Loop: Header=BB27_13 Depth=1
	addq	%rdx, %rdi
	addq	%rdx, %rcx
	movq	%rdx, %rax
	jmp	.LBB27_33
.LBB27_15:
	movq	g_thread_locals(%rip), %r14
	testq	%r14, %r14
	jne	.LBB27_18
# %bb.16:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB27_19
# %bb.17:
	movq	%rax, %r14
	movq	%rax, g_thread_locals(%rip)
.LBB27_18:
	movl	384(%r14), %eax
	cmpl	388(%r14), %eax
	jne	.LBB27_36
.LBB27_19:
	movq	%rbx, %rdi
	callq	free@PLT
	jmp	.LBB27_37
.LBB27_36:
	leaq	(%rax,%rax,2), %r15
	movq	8(%r14,%r15,8), %rdi
	callq	free@PLT
	movq	%rbx, 8(%r14,%r15,8)
.LBB27_37:
	addq	$264, %rsp                      # imm = 0x108
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB27_38:
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.err_add_error_vdata(%rip), %rcx
	movl	$713, %edx                      # imm = 0x2C9
	callq	__assert_fail@PLT
.Lfunc_end27:
	.size	ERR_add_error_data, .Lfunc_end27-ERR_add_error_data
                                        # -- End function
	.globl	ERR_add_error_dataf             # -- Begin function ERR_add_error_dataf
	.p2align	4, 0x90
	.type	ERR_add_error_dataf,@function
ERR_add_error_dataf:                    # @ERR_add_error_dataf
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	subq	$248, %rsp
	movq	%rdi, %r14
	movq	%rsi, 72(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	testb	%al, %al
	je	.LBB28_17
# %bb.16:
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm2, 144(%rsp)
	movaps	%xmm3, 160(%rsp)
	movaps	%xmm4, 176(%rsp)
	movaps	%xmm5, 192(%rsp)
	movaps	%xmm6, 208(%rsp)
	movaps	%xmm7, 224(%rsp)
.LBB28_17:
	leaq	64(%rsp), %rax
	movq	%rax, 16(%rsp)
	leaq	288(%rsp), %rax
	movq	%rax, 8(%rsp)
	movabsq	$206158430216, %rax             # imm = 0x3000000008
	movq	%rax, (%rsp)
	movl	$64, %edi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB28_1
# %bb.2:
	movq	%rax, %rbx
	movq	16(%rsp), %rax
	movq	%rax, 48(%rsp)
	movaps	(%rsp), %xmm0
	movaps	%xmm0, 32(%rsp)
	movl	$64, %r15d
	leaq	32(%rsp), %rcx
	movl	$64, %esi
	movq	%rbx, %rdi
	movq	%r14, %rdx
	callq	vsnprintf@PLT
	testl	%eax, %eax
	js	.LBB28_8
# %bb.3:
	cmpl	$64, %eax
	jb	.LBB28_6
# %bb.4:
	movl	%eax, %r15d
	incq	%r15
	movq	%rbx, %rdi
	movq	%r15, %rsi
	callq	realloc@PLT
	testq	%rax, %rax
	je	.LBB28_8
# %bb.5:
	movq	%rax, %r12
	movq	%rsp, %rcx
	movq	%rax, %rdi
	movq	%r15, %rsi
	movq	%r14, %rdx
	callq	vsnprintf@PLT
	movq	%r12, %rbx
.LBB28_6:
	testl	%eax, %eax
	js	.LBB28_8
# %bb.7:
	movl	%eax, %eax
	cmpq	%rax, %r15
	jbe	.LBB28_8
# %bb.9:
	movq	g_thread_locals(%rip), %r14
	testq	%r14, %r14
	jne	.LBB28_12
# %bb.10:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB28_13
# %bb.11:
	movq	%rax, %r14
	movq	%rax, g_thread_locals(%rip)
.LBB28_12:
	movl	384(%r14), %eax
	cmpl	388(%r14), %eax
	jne	.LBB28_14
.LBB28_13:
	movq	%rbx, %rdi
	callq	free@PLT
	jmp	.LBB28_15
.LBB28_1:
	xorl	%ebx, %ebx
.LBB28_8:
	movq	%rbx, %rdi
	callq	free@PLT
	callq	__errno_location@PLT
	movl	$12, (%rax)
.LBB28_15:
	addq	$248, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.LBB28_14:
	leaq	(%rax,%rax,2), %r15
	movq	8(%r14,%r15,8), %rdi
	callq	free@PLT
	movq	%rbx, 8(%r14,%r15,8)
	jmp	.LBB28_15
.Lfunc_end28:
	.size	ERR_add_error_dataf, .Lfunc_end28-ERR_add_error_dataf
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
	.globl	ERR_set_error_data              # -- Begin function ERR_set_error_data
	.p2align	4, 0x90
	.type	ERR_set_error_data,@function
ERR_set_error_data:                     # @ERR_set_error_data
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movl	%esi, %ebp
	testb	$1, %bpl
	je	.LBB30_18
# %bb.1:
	movq	%rdi, %rbx
	callq	strdup@PLT
	testq	%rax, %rax
	je	.LBB30_8
# %bb.2:
	movq	%rax, %r14
	movq	g_thread_locals(%rip), %r15
	testq	%r15, %r15
	jne	.LBB30_5
# %bb.3:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB30_6
# %bb.4:
	movq	%rax, %r15
	movq	%rax, g_thread_locals(%rip)
.LBB30_5:
	movl	384(%r15), %eax
	cmpl	388(%r15), %eax
	jne	.LBB30_7
.LBB30_6:
	movq	%r14, %rdi
	callq	free@PLT
.LBB30_8:
	testq	%rbx, %rbx
	jne	.LBB30_9
	jmp	.LBB30_17
.LBB30_7:
	leaq	(%rax,%rax,2), %r12
	movq	8(%r15,%r12,8), %rdi
	callq	free@PLT
	movq	%r14, 8(%r15,%r12,8)
	testq	%rbx, %rbx
	je	.LBB30_17
.LBB30_9:
	andl	$2, %ebp
	je	.LBB30_17
# %bb.10:
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB30_12
# %bb.11:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB30_17
.LBB30_12:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB30_14
# %bb.13:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB30_14:
	#APP
	#NO_APP
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB30_16
# %bb.15:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB30_17
.LBB30_16:
	callq	free@PLT
.LBB30_17:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB30_18:
	leaq	.L.str(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.ERR_set_error_data(%rip), %rcx
	movl	$743, %edx                      # imm = 0x2E7
	callq	__assert_fail@PLT
.Lfunc_end30:
	.size	ERR_set_error_data, .Lfunc_end30-ERR_set_error_data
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
	je	.LBB31_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB31_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB31_8
.LBB31_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB31_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB31_5:
	#APP
	#NO_APP
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB31_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB31_8
.LBB31_7:
	callq	free@PLT
.LBB31_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end31:
	.size	OPENSSL_free, .Lfunc_end31-OPENSSL_free
                                        # -- End function
	.globl	ERR_set_mark                    # -- Begin function ERR_set_mark
	.p2align	4, 0x90
	.type	ERR_set_mark,@function
ERR_set_mark:                           # @ERR_set_mark
# %bb.0:
	pushq	%rax
	movq	g_thread_locals(%rip), %rax
	testq	%rax, %rax
	jne	.LBB32_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB32_2
# %bb.3:
	movq	%rax, g_thread_locals(%rip)
.LBB32_4:
	movl	384(%rax), %edx
	xorl	%ecx, %ecx
	cmpl	%edx, 388(%rax)
	je	.LBB32_6
# %bb.5:
	leaq	(%rdx,%rdx,2), %rcx
	orb	$1, 22(%rax,%rcx,8)
	movl	$1, %ecx
	jmp	.LBB32_6
.LBB32_2:
	xorl	%ecx, %ecx
.LBB32_6:
	movl	%ecx, %eax
	popq	%rcx
	retq
.Lfunc_end32:
	.size	ERR_set_mark, .Lfunc_end32-ERR_set_mark
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function ERR_pop_to_mark
.LCPI33_0:
	.zero	16
	.text
	.globl	ERR_pop_to_mark
	.p2align	4, 0x90
	.type	ERR_pop_to_mark,@function
ERR_pop_to_mark:                        # @ERR_pop_to_mark
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	g_thread_locals(%rip), %rbx
	testq	%rbx, %rbx
	jne	.LBB33_4
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB33_2
# %bb.3:
	movq	%rax, %rbx
	movq	%rax, g_thread_locals(%rip)
.LBB33_4:
	movl	384(%rbx), %eax
	xorl	%ebp, %ebp
	cmpl	%eax, 388(%rbx)
	je	.LBB33_9
# %bb.5:                                # %.preheader
	movl	$15, %r14d
	.p2align	4, 0x90
.LBB33_6:                               # =>This Inner Loop Header: Depth=1
	movl	%eax, %eax
	leaq	(%rax,%rax,2), %r15
	movzbl	22(%rbx,%r15,8), %eax
	testb	$1, %al
	jne	.LBB33_7
# %bb.8:                                #   in Loop: Header=BB33_6 Depth=1
	movq	8(%rbx,%r15,8), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%rbx,%r15,8)
	movq	$0, 16(%rbx,%r15,8)
	movl	384(%rbx), %eax
	movl	388(%rbx), %ecx
	subl	$1, %eax
	cmovbl	%r14d, %eax
	movl	%eax, 384(%rbx)
	cmpl	%eax, %ecx
	jne	.LBB33_6
	jmp	.LBB33_9
.LBB33_7:
	leaq	(%rbx,%r15,8), %rcx
	addq	$22, %rcx
	andb	$-2, %al
	movb	%al, (%rcx)
	movl	$1, %ebp
	jmp	.LBB33_9
.LBB33_2:
	xorl	%ebp, %ebp
.LBB33_9:
	movl	%ebp, %eax
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end33:
	.size	ERR_pop_to_mark, .Lfunc_end33-ERR_pop_to_mark
                                        # -- End function
	.globl	ERR_load_crypto_strings         # -- Begin function ERR_load_crypto_strings
	.p2align	4, 0x90
	.type	ERR_load_crypto_strings,@function
ERR_load_crypto_strings:                # @ERR_load_crypto_strings
# %bb.0:
	retq
.Lfunc_end34:
	.size	ERR_load_crypto_strings, .Lfunc_end34-ERR_load_crypto_strings
                                        # -- End function
	.globl	ERR_free_strings                # -- Begin function ERR_free_strings
	.p2align	4, 0x90
	.type	ERR_free_strings,@function
ERR_free_strings:                       # @ERR_free_strings
# %bb.0:
	retq
.Lfunc_end35:
	.size	ERR_free_strings, .Lfunc_end35-ERR_free_strings
                                        # -- End function
	.globl	ERR_load_BIO_strings            # -- Begin function ERR_load_BIO_strings
	.p2align	4, 0x90
	.type	ERR_load_BIO_strings,@function
ERR_load_BIO_strings:                   # @ERR_load_BIO_strings
# %bb.0:
	retq
.Lfunc_end36:
	.size	ERR_load_BIO_strings, .Lfunc_end36-ERR_load_BIO_strings
                                        # -- End function
	.globl	ERR_load_ERR_strings            # -- Begin function ERR_load_ERR_strings
	.p2align	4, 0x90
	.type	ERR_load_ERR_strings,@function
ERR_load_ERR_strings:                   # @ERR_load_ERR_strings
# %bb.0:
	retq
.Lfunc_end37:
	.size	ERR_load_ERR_strings, .Lfunc_end37-ERR_load_ERR_strings
                                        # -- End function
	.globl	ERR_load_RAND_strings           # -- Begin function ERR_load_RAND_strings
	.p2align	4, 0x90
	.type	ERR_load_RAND_strings,@function
ERR_load_RAND_strings:                  # @ERR_load_RAND_strings
# %bb.0:
	retq
.Lfunc_end38:
	.size	ERR_load_RAND_strings, .Lfunc_end38-ERR_load_RAND_strings
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function ERR_SAVE_STATE_free
.LCPI39_0:
	.zero	16
	.text
	.globl	ERR_SAVE_STATE_free
	.p2align	4, 0x90
	.type	ERR_SAVE_STATE_free,@function
ERR_SAVE_STATE_free:                    # @ERR_SAVE_STATE_free
# %bb.0:
	testq	%rdi, %rdi
	je	.LBB39_5
# %bb.1:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rdi, %rbx
	cmpq	$0, 8(%rdi)
	je	.LBB39_4
# %bb.2:                                # %.preheader
	movl	$8, %r14d
	xorl	%r15d, %r15d
	.p2align	4, 0x90
.LBB39_3:                               # =>This Inner Loop Header: Depth=1
	movq	(%rbx), %r12
	movq	(%r12,%r14), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, -8(%r12,%r14)
	movq	$0, 8(%r12,%r14)
	incq	%r15
	addq	$24, %r14
	cmpq	8(%rbx), %r15
	jb	.LBB39_3
.LBB39_4:
	movq	(%rbx), %rdi
	callq	free@PLT
	movq	%rbx, %rdi
	callq	free@PLT
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
.LBB39_5:
	retq
.Lfunc_end39:
	.size	ERR_SAVE_STATE_free, .Lfunc_end39-ERR_SAVE_STATE_free
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function ERR_save_state
.LCPI40_0:
	.zero	16
	.text
	.globl	ERR_save_state
	.p2align	4, 0x90
	.type	ERR_save_state,@function
ERR_save_state:                         # @ERR_save_state
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	g_thread_locals(%rip), %r14
	testq	%r14, %r14
	jne	.LBB40_3
# %bb.1:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB40_11
# %bb.2:
	movq	%rax, %r14
	movq	%rax, g_thread_locals(%rip)
.LBB40_3:
	movl	384(%r14), %r15d
	movl	388(%r14), %ebp
	cmpl	%ebp, %r15d
	je	.LBB40_11
# %bb.5:
	movl	$16, %edi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB40_11
# %bb.6:
	movq	%rax, (%rsp)                    # 8-byte Spill
	leal	16(%r15), %r12d
	cmpl	%ebp, %r15d
	cmovael	%r15d, %r12d
	movl	%r12d, %r13d
	subl	%ebp, %r13d
	cmpl	$16, %r13d
	jae	.LBB40_19
# %bb.7:
	leaq	(,%r13,8), %rax
	leaq	(%rax,%rax,2), %rbx
	movq	%rbx, %rdi
	callq	malloc@PLT
	movq	%rax, %r15
	movq	(%rsp), %rax                    # 8-byte Reload
	movq	%r15, (%rax)
	testq	%r15, %r15
	je	.LBB40_12
# %bb.8:
	cmpl	%ebp, %r12d
	jne	.LBB40_13
# %bb.9:
	movq	%r13, 8(%rax)
	jmp	.LBB40_18
.LBB40_11:
	xorl	%eax, %eax
.LBB40_18:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB40_12:
	movq	%rax, %rdi
	callq	free@PLT
	xorl	%eax, %eax
	jmp	.LBB40_18
.LBB40_13:
	movq	%r15, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	movq	%rax, %rbx
	callq	memset@PLT
	movq	%r13, 8(%rbx)
	cmpq	$2, %r13
	movl	$1, %r12d
	cmovbq	%r12, %r13
	addq	$20, %r15
	negq	%r13
	jmp	.LBB40_15
	.p2align	4, 0x90
.LBB40_14:                              #   in Loop: Header=BB40_15 Depth=1
	movl	16(%r14,%rbp,8), %eax
	movl	%eax, -4(%r15)
	movzwl	20(%r14,%rbp,8), %eax
	movw	%ax, (%r15)
	addq	$24, %r15
	leaq	(%r12,%r13), %rax
	incq	%rax
	incq	%r12
	cmpq	$1, %rax
	je	.LBB40_17
.LBB40_15:                              # =>This Inner Loop Header: Depth=1
	movl	388(%r14), %eax
	addl	%r12d, %eax
	andl	$15, %eax
	leaq	(%rax,%rax,2), %rbp
	movq	-12(%r15), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, -12(%r15)
	movq	(%r14,%rbp,8), %rax
	movq	%rax, -20(%r15)
	movq	8(%r14,%rbp,8), %rdi
	testq	%rdi, %rdi
	je	.LBB40_14
# %bb.16:                               #   in Loop: Header=BB40_15 Depth=1
	leaq	-12(%r15), %rbx
	callq	strdup@PLT
	movq	%rax, (%rbx)
	jmp	.LBB40_14
.LBB40_17:
	movq	(%rsp), %rax                    # 8-byte Reload
	jmp	.LBB40_18
.LBB40_19:
	leaq	.L.str.10(%rip), %rdi
	leaq	.L.str.1(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.ERR_save_state(%rip), %rcx
	movl	$840, %edx                      # imm = 0x348
	callq	__assert_fail@PLT
.Lfunc_end40:
	.size	ERR_save_state, .Lfunc_end40-ERR_save_state
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function ERR_restore_state
.LCPI41_0:
	.zero	16
	.text
	.globl	ERR_restore_state
	.p2align	4, 0x90
	.type	ERR_restore_state,@function
ERR_restore_state:                      # @ERR_restore_state
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	testq	%rdi, %rdi
	je	.LBB41_2
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, 8(%rdi)
	je	.LBB41_2
# %bb.3:
	movq	g_thread_locals(%rip), %r14
	testq	%r14, %r14
	jne	.LBB41_6
# %bb.4:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB41_11
# %bb.5:
	movq	%rax, %r14
	movq	%rax, g_thread_locals(%rip)
.LBB41_6:
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	jmp	.LBB41_7
	.p2align	4, 0x90
.LBB41_9:                               #   in Loop: Header=BB41_7 Depth=1
	movl	16(%r13,%r15), %eax
	movl	%eax, 16(%r14,%r15)
	movzwl	20(%r13,%r15), %eax
	movw	%ax, 20(%r14,%r15)
	incq	%r12
	movq	8(%rbx), %rax
	addq	$24, %r15
	cmpq	%rax, %r12
	jae	.LBB41_10
.LBB41_7:                               # =>This Inner Loop Header: Depth=1
	movq	(%rbx), %r13
	movq	8(%r14,%r15), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%r14,%r15)
	movq	$0, 16(%r14,%r15)
	movq	(%r13,%r15), %rax
	movq	%rax, (%r14,%r15)
	movq	8(%r13,%r15), %rdi
	testq	%rdi, %rdi
	je	.LBB41_9
# %bb.8:                                #   in Loop: Header=BB41_7 Depth=1
	callq	strdup@PLT
	movq	%rax, 8(%r14,%r15)
	jmp	.LBB41_9
.LBB41_2:
	callq	ERR_clear_error
	jmp	.LBB41_11
.LBB41_10:
	decl	%eax
	movl	%eax, 384(%r14)
	movl	$15, 388(%r14)
.LBB41_11:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end41:
	.size	ERR_restore_state, .Lfunc_end41-ERR_restore_state
                                        # -- End function
	.globl	OPENSSL_malloc                  # -- Begin function OPENSSL_malloc
	.p2align	4, 0x90
	.type	OPENSSL_malloc,@function
OPENSSL_malloc:                         # @OPENSSL_malloc
# %bb.0:
	pushq	%r14
	pushq	%rbx
	pushq	%rax
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_alloc@GOTPCREL(%rip)
	je	.LBB42_5
# %bb.1:
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB42_17
# %bb.2:
	cmpq	$0, OPENSSL_memory_get_size@GOTPCREL(%rip)
	je	.LBB42_18
# %bb.3:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_alloc@PLT
	testq	%rbx, %rbx
	je	.LBB42_16
# %bb.4:
	testq	%rax, %rax
	je	.LBB42_7
	jmp	.LBB42_16
.LBB42_5:
	cmpq	$-8, %rbx
	jb	.LBB42_14
# %bb.6:
	movzbl	kBoringSSLBinaryTag(%rip), %eax
	jmp	.LBB42_7
.LBB42_14:
	leaq	8(%rbx), %rdi
	callq	malloc@PLT
	testq	%rax, %rax
	je	.LBB42_7
# %bb.15:
	movq	%rbx, (%rax)
	addq	$8, %rax
	jmp	.LBB42_16
.LBB42_7:
	movq	g_thread_locals(%rip), %rbx
	testq	%rbx, %rbx
	jne	.LBB42_10
# %bb.8:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB42_13
# %bb.9:
	movq	%rax, %rbx
	movq	%rax, g_thread_locals(%rip)
.LBB42_10:
	movl	384(%rbx), %ecx
	leal	1(%rcx), %eax
	andl	$15, %eax
	movl	%eax, 384(%rbx)
	cmpl	388(%rbx), %eax
	jne	.LBB42_12
# %bb.11:
	addl	$2, %ecx
	andl	$15, %ecx
	movl	%ecx, 388(%rbx)
.LBB42_12:
	movl	%eax, %eax
	leaq	(%rax,%rax,2), %r14
	movq	8(%rbx,%r14,8), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 8(%rbx,%r14,8)
	leaq	.L.str.12(%rip), %rax
	movq	%rax, (%rbx,%r14,8)
	movw	$266, 20(%rbx,%r14,8)           # imm = 0x10A
	movl	$234881089, 16(%rbx,%r14,8)     # imm = 0xE000041
.LBB42_13:
	xorl	%eax, %eax
.LBB42_16:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.LBB42_17:
	leaq	.L.str.11(%rip), %rdi
	leaq	.L.str.12(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.OPENSSL_malloc(%rip), %rcx
	movl	$233, %edx
	callq	__assert_fail@PLT
.LBB42_18:
	leaq	.L.str.13(%rip), %rdi
	leaq	.L.str.12(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.OPENSSL_malloc(%rip), %rcx
	movl	$234, %edx
	callq	__assert_fail@PLT
.Lfunc_end42:
	.size	OPENSSL_malloc, .Lfunc_end42-OPENSSL_malloc
                                        # -- End function
	.globl	OPENSSL_cleanse                 # -- Begin function OPENSSL_cleanse
	.p2align	4, 0x90
	.type	OPENSSL_cleanse,@function
OPENSSL_cleanse:                        # @OPENSSL_cleanse
# %bb.0:
	pushq	%rbx
	movq	%rdi, %rbx
	testq	%rsi, %rsi
	je	.LBB43_2
# %bb.1:
	movq	%rsi, %rdx
	movq	%rbx, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB43_2:
	#APP
	#NO_APP
	popq	%rbx
	retq
.Lfunc_end43:
	.size	OPENSSL_cleanse, .Lfunc_end43-OPENSSL_cleanse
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
	je	.LBB44_1
# %bb.2:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_get_size@GOTPCREL(%rip)
	je	.LBB44_4
# %bb.3:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_get_size@PLT
	movq	%rax, %r12
	jmp	.LBB44_5
.LBB44_1:
	movq	%r15, %rdi
	callq	OPENSSL_malloc
	movq	%rax, %r14
	jmp	.LBB44_14
.LBB44_4:
	movq	-8(%rbx), %r12
.LBB44_5:
	movq	%r15, %rdi
	callq	OPENSSL_malloc
	testq	%rax, %rax
	je	.LBB44_6
# %bb.7:
	movq	%rax, %r14
	cmpq	%r15, %r12
	cmovbq	%r12, %r15
	movq	%rax, %rdi
	movq	%rbx, %rsi
	movq	%r15, %rdx
	callq	memcpy@PLT
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB44_9
# %bb.8:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB44_14
.LBB44_6:
	xorl	%r14d, %r14d
	jmp	.LBB44_14
.LBB44_9:
	movq	-8(%rbx), %r15
	addq	$-8, %rbx
	addq	$8, %r15
	je	.LBB44_11
# %bb.10:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r15, %rdx
	callq	memset@PLT
.LBB44_11:
	#APP
	#NO_APP
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB44_13
# %bb.12:
	movq	%r15, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB44_14
.LBB44_13:
	callq	free@PLT
.LBB44_14:
	movq	%r14, %rax
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end44:
	.size	OPENSSL_realloc, .Lfunc_end44-OPENSSL_realloc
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
	je	.LBB45_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB45_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB45_8
.LBB45_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB45_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB45_5:
	#APP
	#NO_APP
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB45_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB45_8
.LBB45_7:
	callq	free@PLT
.LBB45_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end45:
	.size	OPENSSL_clear_free, .Lfunc_end45-OPENSSL_clear_free
                                        # -- End function
	.globl	CRYPTO_secure_malloc_init       # -- Begin function CRYPTO_secure_malloc_init
	.p2align	4, 0x90
	.type	CRYPTO_secure_malloc_init,@function
CRYPTO_secure_malloc_init:              # @CRYPTO_secure_malloc_init
# %bb.0:
	xorl	%eax, %eax
	retq
.Lfunc_end46:
	.size	CRYPTO_secure_malloc_init, .Lfunc_end46-CRYPTO_secure_malloc_init
                                        # -- End function
	.globl	CRYPTO_secure_malloc_initialized # -- Begin function CRYPTO_secure_malloc_initialized
	.p2align	4, 0x90
	.type	CRYPTO_secure_malloc_initialized,@function
CRYPTO_secure_malloc_initialized:       # @CRYPTO_secure_malloc_initialized
# %bb.0:
	xorl	%eax, %eax
	retq
.Lfunc_end47:
	.size	CRYPTO_secure_malloc_initialized, .Lfunc_end47-CRYPTO_secure_malloc_initialized
                                        # -- End function
	.globl	CRYPTO_secure_used              # -- Begin function CRYPTO_secure_used
	.p2align	4, 0x90
	.type	CRYPTO_secure_used,@function
CRYPTO_secure_used:                     # @CRYPTO_secure_used
# %bb.0:
	xorl	%eax, %eax
	retq
.Lfunc_end48:
	.size	CRYPTO_secure_used, .Lfunc_end48-CRYPTO_secure_used
                                        # -- End function
	.globl	OPENSSL_secure_malloc           # -- Begin function OPENSSL_secure_malloc
	.p2align	4, 0x90
	.type	OPENSSL_secure_malloc,@function
OPENSSL_secure_malloc:                  # @OPENSSL_secure_malloc
# %bb.0:
	pushq	%rax
	callq	OPENSSL_malloc
	popq	%rcx
	retq
.Lfunc_end49:
	.size	OPENSSL_secure_malloc, .Lfunc_end49-OPENSSL_secure_malloc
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
	je	.LBB50_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB50_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB50_8
.LBB50_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB50_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB50_5:
	#APP
	#NO_APP
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB50_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB50_8
.LBB50_7:
	callq	free@PLT
.LBB50_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end50:
	.size	OPENSSL_secure_clear_free, .Lfunc_end50-OPENSSL_secure_clear_free
                                        # -- End function
	.globl	CRYPTO_memcmp                   # -- Begin function CRYPTO_memcmp
	.p2align	4, 0x90
	.type	CRYPTO_memcmp,@function
CRYPTO_memcmp:                          # @CRYPTO_memcmp
# %bb.0:
	testq	%rdx, %rdx
	je	.LBB51_1
# %bb.2:
	cmpq	$8, %rdx
	jae	.LBB51_5
# %bb.3:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	jmp	.LBB51_4
.LBB51_1:
	xorl	%eax, %eax
	retq
.LBB51_5:
	cmpq	$32, %rdx
	jae	.LBB51_7
# %bb.6:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	jmp	.LBB51_11
.LBB51_7:
	movq	%rdx, %rax
	andq	$-32, %rax
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	.p2align	4, 0x90
.LBB51_8:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB51_8
# %bb.9:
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
	je	.LBB51_14
# %bb.10:
	testb	$24, %dl
	je	.LBB51_4
.LBB51_11:
	movq	%rax, %r8
	movq	%rdx, %rax
	andq	$-8, %rax
	movzbl	%cl, %ecx
	movd	%ecx, %xmm0
	.p2align	4, 0x90
.LBB51_12:                              # =>This Inner Loop Header: Depth=1
	movq	(%rsi,%r8), %rcx
	xorq	(%rdi,%r8), %rcx
	movq	%rcx, %xmm1
	por	%xmm1, %xmm0
	addq	$8, %r8
	cmpq	%r8, %rax
	jne	.LBB51_12
# %bb.13:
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
	je	.LBB51_14
	.p2align	4, 0x90
.LBB51_4:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi,%rax), %r8d
	xorb	(%rdi,%rax), %r8b
	orb	%r8b, %cl
	incq	%rax
	cmpq	%rax, %rdx
	jne	.LBB51_4
.LBB51_14:
	movzbl	%cl, %eax
	retq
.Lfunc_end51:
	.size	CRYPTO_memcmp, .Lfunc_end51-CRYPTO_memcmp
                                        # -- End function
	.globl	OPENSSL_hash32                  # -- Begin function OPENSSL_hash32
	.p2align	4, 0x90
	.type	OPENSSL_hash32,@function
OPENSSL_hash32:                         # @OPENSSL_hash32
# %bb.0:
	testq	%rsi, %rsi
	je	.LBB52_1
# %bb.2:
	movl	%esi, %ecx
	andl	$3, %ecx
	cmpq	$4, %rsi
	jae	.LBB52_8
# %bb.3:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%edx, %edx
	jmp	.LBB52_4
.LBB52_1:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	retq
.LBB52_8:
	andq	$-4, %rsi
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB52_9:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB52_9
.LBB52_4:
	testq	%rcx, %rcx
	je	.LBB52_7
# %bb.5:                                # %.preheader
	addq	%rdx, %rdi
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB52_6:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rdi,%rdx), %esi
	xorl	%eax, %esi
	imull	$16777619, %esi, %eax           # imm = 0x1000193
	incq	%rdx
	cmpq	%rdx, %rcx
	jne	.LBB52_6
.LBB52_7:
	retq
.Lfunc_end52:
	.size	OPENSSL_hash32, .Lfunc_end52-OPENSSL_hash32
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
	je	.LBB53_1
# %bb.2:
	movq	%rax, %rcx
	movl	%ecx, %edx
	andl	$3, %edx
	cmpq	$4, %rax
	jae	.LBB53_4
# %bb.3:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%esi, %esi
	jmp	.LBB53_6
.LBB53_1:
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	popq	%rbx
	retq
.LBB53_4:
	andq	$-4, %rcx
	movl	$-2128831035, %eax              # imm = 0x811C9DC5
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB53_5:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB53_5
.LBB53_6:
	testq	%rdx, %rdx
	je	.LBB53_9
# %bb.7:                                # %.preheader
	addq	%rsi, %rbx
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB53_8:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rbx,%rcx), %esi
	xorl	%eax, %esi
	imull	$16777619, %esi, %eax           # imm = 0x1000193
	incq	%rcx
	cmpq	%rcx, %rdx
	jne	.LBB53_8
.LBB53_9:
	popq	%rbx
	retq
.Lfunc_end53:
	.size	OPENSSL_strhash, .Lfunc_end53-OPENSSL_strhash
                                        # -- End function
	.globl	OPENSSL_strnlen                 # -- Begin function OPENSSL_strnlen
	.p2align	4, 0x90
	.type	OPENSSL_strnlen,@function
OPENSSL_strnlen:                        # @OPENSSL_strnlen
# %bb.0:
	movq	%rsi, %rax
	xorl	%ecx, %ecx
	testq	%rsi, %rsi
	je	.LBB54_4
	.p2align	4, 0x90
.LBB54_1:                               # =>This Inner Loop Header: Depth=1
	cmpb	$0, (%rdi,%rcx)
	je	.LBB54_4
# %bb.2:                                #   in Loop: Header=BB54_1 Depth=1
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB54_1
# %bb.3:
	movq	%rax, %rcx
.LBB54_4:
	cmpq	%rax, %rcx
	cmovbq	%rcx, %rax
	retq
.Lfunc_end54:
	.size	OPENSSL_strnlen, .Lfunc_end54-OPENSSL_strnlen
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
	je	.LBB55_5
# %bb.1:
	movq	%rdi, %r14
	callq	strlen@PLT
	movq	%rax, %r15
	incq	%r15
	movq	%r15, %rdi
	callq	OPENSSL_malloc
	testq	%rax, %rax
	je	.LBB55_5
# %bb.2:
	movq	%rax, %rbx
	testq	%r15, %r15
	je	.LBB55_6
# %bb.3:
	movq	%rbx, %rdi
	movq	%r14, %rsi
	movq	%r15, %rdx
	callq	memcpy@PLT
	jmp	.LBB55_6
.LBB55_5:
	xorl	%ebx, %ebx
.LBB55_6:
	movq	%rbx, %rax
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end55:
	.size	OPENSSL_strdup, .Lfunc_end55-OPENSSL_strdup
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
.Lfunc_end56:
	.size	OPENSSL_isalpha, .Lfunc_end56-OPENSSL_isalpha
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
.Lfunc_end57:
	.size	OPENSSL_isdigit, .Lfunc_end57-OPENSSL_isdigit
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
.Lfunc_end58:
	.size	OPENSSL_isxdigit, .Lfunc_end58-OPENSSL_isxdigit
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
	ja	.LBB59_3
# %bb.1:
	leal	-97(%rsi), %eax
	movb	$-87, %cl
	cmpl	$6, %eax
	jb	.LBB59_3
# %bb.2:
	leal	-65(%rsi), %edx
	xorl	%eax, %eax
	movb	$-55, %cl
	cmpl	$5, %edx
	ja	.LBB59_4
.LBB59_3:
	addb	%cl, %sil
	movb	%sil, (%rdi)
	movl	$1, %eax
.LBB59_4:
	retq
.Lfunc_end59:
	.size	OPENSSL_fromxdigit, .Lfunc_end59-OPENSSL_fromxdigit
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
.Lfunc_end60:
	.size	OPENSSL_isalnum, .Lfunc_end60-OPENSSL_isalnum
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
.Lfunc_end61:
	.size	OPENSSL_tolower, .Lfunc_end61-OPENSSL_tolower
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
.Lfunc_end62:
	.size	OPENSSL_isspace, .Lfunc_end62-OPENSSL_isspace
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
	jl	.LBB63_7
# %bb.1:                                # %.preheader
	movl	$1, %edx
	.p2align	4, 0x90
.LBB63_3:                               # =>This Inner Loop Header: Depth=1
	cmpl	%r8d, %ecx
	jg	.LBB63_4
# %bb.5:                                #   in Loop: Header=BB63_3 Depth=1
	testl	%ecx, %ecx
	je	.LBB63_6
# %bb.2:                                #   in Loop: Header=BB63_3 Depth=1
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
	jge	.LBB63_3
.LBB63_7:
	retq
.LBB63_4:
	movl	$1, %eax
	retq
.LBB63_6:
	xorl	%eax, %eax
	retq
.Lfunc_end63:
	.size	OPENSSL_strcasecmp, .Lfunc_end63-OPENSSL_strcasecmp
                                        # -- End function
	.globl	OPENSSL_strncasecmp             # -- Begin function OPENSSL_strncasecmp
	.p2align	4, 0x90
	.type	OPENSSL_strncasecmp,@function
OPENSSL_strncasecmp:                    # @OPENSSL_strncasecmp
# %bb.0:
	testq	%rdx, %rdx
	je	.LBB64_1
# %bb.2:                                # %.preheader
	decq	%rdx
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB64_3:                               # =>This Inner Loop Header: Depth=1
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
	jl	.LBB64_4
# %bb.5:                                #   in Loop: Header=BB64_3 Depth=1
	jg	.LBB64_6
# %bb.7:                                #   in Loop: Header=BB64_3 Depth=1
	xorl	%eax, %eax
	testl	%r8d, %r8d
	je	.LBB64_9
# %bb.8:                                #   in Loop: Header=BB64_3 Depth=1
	leaq	1(%rcx), %r8
	cmpq	%rcx, %rdx
	movq	%r8, %rcx
	jne	.LBB64_3
.LBB64_9:
	retq
.LBB64_1:
	xorl	%eax, %eax
	retq
.LBB64_4:
	movl	$-1, %eax
	retq
.LBB64_6:
	movl	$1, %eax
	retq
.Lfunc_end64:
	.size	OPENSSL_strncasecmp, .Lfunc_end64-OPENSSL_strncasecmp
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
.Lfunc_end65:
	.size	BIO_vsnprintf, .Lfunc_end65-BIO_vsnprintf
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
	subq	$40, %rsp
	movq	%rdx, %r15
	movq	%rsi, %r12
	movq	%rdi, %rbx
	movl	$64, %edi
	callq	OPENSSL_malloc
	testq	%rax, %rax
	je	.LBB66_27
# %bb.1:
	movq	%rax, %r13
	movq	16(%r15), %rax
	movq	%rax, 32(%rsp)
	movups	(%r15), %xmm0
	movaps	%xmm0, 16(%rsp)
	movl	$64, %r14d
	leaq	16(%rsp), %rcx
	movl	$64, %esi
	movq	%r13, %rdi
	movq	%r12, %rdx
	callq	vsnprintf@PLT
	testl	%eax, %eax
	js	.LBB66_20
# %bb.2:
	cmpl	$64, %eax
	jb	.LBB66_3
# %bb.4:
	movl	%eax, %r14d
	incq	%r14
	cmpq	$0, OPENSSL_memory_get_size@GOTPCREL(%rip)
	movq	%rbx, 8(%rsp)                   # 8-byte Spill
	je	.LBB66_6
# %bb.5:
	movq	%r13, %rdi
	callq	OPENSSL_memory_get_size@PLT
	movq	%rax, %rbx
	jmp	.LBB66_7
.LBB66_3:
	movq	%r13, %rbp
	testl	%eax, %eax
	jns	.LBB66_18
	jmp	.LBB66_19
.LBB66_6:
	movq	-8(%r13), %rbx
.LBB66_7:
	movq	%r14, %rdi
	callq	OPENSSL_malloc
	testq	%rax, %rax
	je	.LBB66_8
# %bb.9:
	movq	%rax, %rbp
	cmpq	%r14, %rbx
	cmovaeq	%r14, %rbx
	movq	%rax, %rdi
	movq	%r13, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB66_11
# %bb.10:
	movq	%r13, %rdi
	callq	OPENSSL_memory_free@PLT
	movq	8(%rsp), %rbx                   # 8-byte Reload
	jmp	.LBB66_16
.LBB66_8:
	movq	8(%rsp), %rbx                   # 8-byte Reload
.LBB66_20:
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB66_22
.LBB66_21:
	movq	%r13, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB66_27
.LBB66_11:
	movq	%r13, %rdi
	addq	$-8, %rdi
	movq	-8(%r13), %r13
	addq	$8, %r13
	je	.LBB66_13
# %bb.12:
	movq	%rdi, %rbx
	xorl	%esi, %esi
	movq	%r13, %rdx
	callq	memset@PLT
	movq	%rbx, %rdi
.LBB66_13:
	#APP
	#NO_APP
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	movq	8(%rsp), %rbx                   # 8-byte Reload
	je	.LBB66_15
# %bb.14:
	movq	%r13, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB66_16
.LBB66_15:
	callq	free@PLT
.LBB66_16:
	movq	%rbp, %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
	movq	%r15, %rcx
	callq	vsnprintf@PLT
	testl	%eax, %eax
	js	.LBB66_19
.LBB66_18:
	movl	%eax, %ecx
	cmpq	%rcx, %r14
	jbe	.LBB66_19
# %bb.29:
	movq	%rbp, (%rbx)
	jmp	.LBB66_28
.LBB66_19:
	movq	%rbp, %r13
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	jne	.LBB66_21
.LBB66_22:
	movq	-8(%r13), %r14
	addq	$-8, %r13
	addq	$8, %r14
	je	.LBB66_24
# %bb.23:
	movq	%r13, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB66_24:
	#APP
	#NO_APP
	movq	%r13, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB66_26
# %bb.25:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB66_27
.LBB66_26:
	callq	free@PLT
.LBB66_27:
	movq	$0, (%rbx)
	callq	__errno_location@PLT
	movl	$12, (%rax)
	movl	$-1, %eax
.LBB66_28:
	addq	$40, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end66:
	.size	OPENSSL_vasprintf, .Lfunc_end66-OPENSSL_vasprintf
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
	je	.LBB67_2
# %bb.1:
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.LBB67_2:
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
.Lfunc_end67:
	.size	OPENSSL_asprintf, .Lfunc_end67-OPENSSL_asprintf
                                        # -- End function
	.globl	OPENSSL_strndup                 # -- Begin function OPENSSL_strndup
	.p2align	4, 0x90
	.type	OPENSSL_strndup,@function
OPENSSL_strndup:                        # @OPENSSL_strndup
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	movq	%rsi, %rbx
	movq	%rdi, %r14
	xorl	%eax, %eax
	testq	%rsi, %rsi
	je	.LBB68_4
	.p2align	4, 0x90
.LBB68_1:                               # =>This Inner Loop Header: Depth=1
	cmpb	$0, (%r14,%rax)
	je	.LBB68_4
# %bb.2:                                #   in Loop: Header=BB68_1 Depth=1
	incq	%rax
	cmpq	%rax, %rbx
	jne	.LBB68_1
# %bb.3:
	movq	%rbx, %rax
.LBB68_4:
	cmpq	%rbx, %rax
	cmovbq	%rax, %rbx
	cmpq	$-1, %rbx
	je	.LBB68_9
# %bb.5:
	leaq	1(%rbx), %rdi
	callq	OPENSSL_malloc
	testq	%rax, %rax
	je	.LBB68_15
# %bb.6:
	movq	%rax, %r15
	testq	%rbx, %rbx
	je	.LBB68_8
# %bb.7:
	movq	%r15, %rdi
	movq	%r14, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB68_8:
	movb	$0, (%r15,%rbx)
	jmp	.LBB68_16
.LBB68_9:
	movq	g_thread_locals(%rip), %rbx
	testq	%rbx, %rbx
	jne	.LBB68_12
# %bb.10:
	movl	$1, %edi
	movl	$400, %esi                      # imm = 0x190
	callq	calloc@PLT
	testq	%rax, %rax
	je	.LBB68_15
# %bb.11:
	movq	%rax, %rbx
	movq	%rax, g_thread_locals(%rip)
.LBB68_12:
	movl	384(%rbx), %ecx
	leal	1(%rcx), %eax
	andl	$15, %eax
	movl	%eax, 384(%rbx)
	cmpl	388(%rbx), %eax
	jne	.LBB68_14
# %bb.13:
	addl	$2, %ecx
	andl	$15, %ecx
	movl	%ecx, 388(%rbx)
.LBB68_14:
	movl	%eax, %eax
	leaq	(%rax,%rax,2), %r14
	movq	8(%rbx,%r14,8), %rdi
	callq	free@PLT
	xorps	%xmm0, %xmm0
	movups	%xmm0, 8(%rbx,%r14,8)
	leaq	.L.str.12(%rip), %rax
	movq	%rax, (%rbx,%r14,8)
	movw	$558, 20(%rbx,%r14,8)           # imm = 0x22E
	movl	$234881089, 16(%rbx,%r14,8)     # imm = 0xE000041
.LBB68_15:
	xorl	%r15d, %r15d
.LBB68_16:
	movq	%r15, %rax
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end68:
	.size	OPENSSL_strndup, .Lfunc_end68-OPENSSL_strndup
                                        # -- End function
	.globl	OPENSSL_strlcpy                 # -- Begin function OPENSSL_strlcpy
	.p2align	4, 0x90
	.type	OPENSSL_strlcpy,@function
OPENSSL_strlcpy:                        # @OPENSSL_strlcpy
# %bb.0:
	pushq	%rbx
	movq	%rdx, %rbx
	cmpq	$2, %rdx
	jb	.LBB69_8
# %bb.1:
	decq	%rbx
	xorl	%eax, %eax
	.p2align	4, 0x90
.LBB69_2:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi,%rax), %ecx
	testb	%cl, %cl
	je	.LBB69_5
# %bb.3:                                #   in Loop: Header=BB69_2 Depth=1
	movb	%cl, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rbx
	jne	.LBB69_2
# %bb.4:                                # %.loopexitsplit
	addq	%rax, %rsi
	addq	%rax, %rdi
	jmp	.LBB69_6
.LBB69_8:
	testq	%rbx, %rbx
	movl	$0, %ebx
	jne	.LBB69_6
	jmp	.LBB69_7
.LBB69_5:                               # %..loopexit_crit_edge
	addq	%rax, %rsi
	addq	%rax, %rdi
	movq	%rax, %rbx
.LBB69_6:
	movb	$0, (%rdi)
.LBB69_7:
	movq	%rsi, %rdi
	callq	strlen@PLT
	addq	%rbx, %rax
	popq	%rbx
	retq
.Lfunc_end69:
	.size	OPENSSL_strlcpy, .Lfunc_end69-OPENSSL_strlcpy
                                        # -- End function
	.globl	OPENSSL_strlcat                 # -- Begin function OPENSSL_strlcat
	.p2align	4, 0x90
	.type	OPENSSL_strlcat,@function
OPENSSL_strlcat:                        # @OPENSSL_strlcat
# %bb.0:
	pushq	%rbx
	testq	%rdx, %rdx
	je	.LBB70_1
# %bb.2:                                # %.preheader
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	.p2align	4, 0x90
.LBB70_3:                               # =>This Inner Loop Header: Depth=1
	cmpb	$0, (%rdi,%rbx)
	je	.LBB70_6
# %bb.4:                                #   in Loop: Header=BB70_3 Depth=1
	incq	%rbx
	cmpq	%rbx, %rdx
	jne	.LBB70_3
# %bb.5:
	movq	%rdx, %rbx
	jmp	.LBB70_14
.LBB70_1:
	xorl	%ebx, %ebx
	xorl	%eax, %eax
	jmp	.LBB70_14
.LBB70_6:
	movq	%rdx, %rax
	subq	%rbx, %rax
	cmpq	$2, %rax
	jb	.LBB70_7
# %bb.8:
	movq	%rbx, %rax
	notq	%rax
	addq	%rdx, %rax
	xorl	%ecx, %ecx
	.p2align	4, 0x90
.LBB70_9:                               # =>This Inner Loop Header: Depth=1
	movzbl	(%rsi,%rcx), %edx
	testb	%dl, %dl
	je	.LBB70_12
# %bb.10:                               #   in Loop: Header=BB70_9 Depth=1
	leaq	(%rdi,%rcx), %r8
	movb	%dl, (%r8,%rbx)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB70_9
# %bb.11:                               # %.loopexitsplit
	addq	%rcx, %rsi
	addq	%rbx, %rdi
	addq	%rcx, %rdi
	jmp	.LBB70_13
.LBB70_7:
	addq	%rbx, %rdi
	xorl	%eax, %eax
	jmp	.LBB70_13
.LBB70_12:                              # %..loopexit_crit_edge
	addq	%rcx, %rsi
	addq	%rbx, %rdi
	addq	%rcx, %rdi
	movq	%rcx, %rax
.LBB70_13:
	movb	$0, (%rdi)
.LBB70_14:
	addq	%rax, %rbx
	movq	%rsi, %rdi
	callq	strlen@PLT
	addq	%rbx, %rax
	popq	%rbx
	retq
.Lfunc_end70:
	.size	OPENSSL_strlcat, .Lfunc_end70-OPENSSL_strlcat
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
	je	.LBB71_4
# %bb.1:
	movq	%rsi, %r14
	movq	%rdi, %r15
	movq	%rsi, %rdi
	callq	OPENSSL_malloc
	testq	%rax, %rax
	je	.LBB71_4
# %bb.2:
	movq	%rax, %rbx
	movq	%rax, %rdi
	movq	%r15, %rsi
	movq	%r14, %rdx
	callq	memcpy@PLT
	jmp	.LBB71_5
.LBB71_4:
	xorl	%ebx, %ebx
.LBB71_5:
	movq	%rbx, %rax
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end71:
	.size	OPENSSL_memdup, .Lfunc_end71-OPENSSL_memdup
                                        # -- End function
	.globl	CRYPTO_malloc                   # -- Begin function CRYPTO_malloc
	.p2align	4, 0x90
	.type	CRYPTO_malloc,@function
CRYPTO_malloc:                          # @CRYPTO_malloc
# %bb.0:
	pushq	%rax
	callq	OPENSSL_malloc
	popq	%rcx
	retq
.Lfunc_end72:
	.size	CRYPTO_malloc, .Lfunc_end72-CRYPTO_malloc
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
.Lfunc_end73:
	.size	CRYPTO_realloc, .Lfunc_end73-CRYPTO_realloc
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
	je	.LBB74_8
# %bb.1:
	movq	%rdi, %rbx
	cmpq	$0, OPENSSL_memory_free@GOTPCREL(%rip)
	je	.LBB74_3
# %bb.2:
	movq	%rbx, %rdi
	callq	OPENSSL_memory_free@PLT
	jmp	.LBB74_8
.LBB74_3:
	movq	-8(%rbx), %r14
	addq	$-8, %rbx
	addq	$8, %r14
	je	.LBB74_5
# %bb.4:
	movq	%rbx, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
.LBB74_5:
	#APP
	#NO_APP
	movq	%rbx, %rdi
	cmpq	$0, sdallocx@GOTPCREL(%rip)
	je	.LBB74_7
# %bb.6:
	movq	%r14, %rsi
	xorl	%edx, %edx
	callq	sdallocx@PLT
	jmp	.LBB74_8
.LBB74_7:
	callq	free@PLT
.LBB74_8:
	addq	$8, %rsp
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end74:
	.size	CRYPTO_free, .Lfunc_end74-CRYPTO_free
                                        # -- End function
	.globl	CRYPTO_MUTEX_init               # -- Begin function CRYPTO_MUTEX_init
	.p2align	4, 0x90
	.type	CRYPTO_MUTEX_init,@function
CRYPTO_MUTEX_init:                      # @CRYPTO_MUTEX_init
# %bb.0:
	retq
.Lfunc_end75:
	.size	CRYPTO_MUTEX_init, .Lfunc_end75-CRYPTO_MUTEX_init
                                        # -- End function
	.globl	CRYPTO_MUTEX_lock_read          # -- Begin function CRYPTO_MUTEX_lock_read
	.p2align	4, 0x90
	.type	CRYPTO_MUTEX_lock_read,@function
CRYPTO_MUTEX_lock_read:                 # @CRYPTO_MUTEX_lock_read
# %bb.0:
	retq
.Lfunc_end76:
	.size	CRYPTO_MUTEX_lock_read, .Lfunc_end76-CRYPTO_MUTEX_lock_read
                                        # -- End function
	.globl	CRYPTO_MUTEX_unlock_read        # -- Begin function CRYPTO_MUTEX_unlock_read
	.p2align	4, 0x90
	.type	CRYPTO_MUTEX_unlock_read,@function
CRYPTO_MUTEX_unlock_read:               # @CRYPTO_MUTEX_unlock_read
# %bb.0:
	retq
.Lfunc_end77:
	.size	CRYPTO_MUTEX_unlock_read, .Lfunc_end77-CRYPTO_MUTEX_unlock_read
                                        # -- End function
	.globl	CRYPTO_MUTEX_cleanup            # -- Begin function CRYPTO_MUTEX_cleanup
	.p2align	4, 0x90
	.type	CRYPTO_MUTEX_cleanup,@function
CRYPTO_MUTEX_cleanup:                   # @CRYPTO_MUTEX_cleanup
# %bb.0:
	retq
.Lfunc_end78:
	.size	CRYPTO_MUTEX_cleanup, .Lfunc_end78-CRYPTO_MUTEX_cleanup
                                        # -- End function
	.globl	CRYPTO_once                     # -- Begin function CRYPTO_once
	.p2align	4, 0x90
	.type	CRYPTO_once,@function
CRYPTO_once:                            # @CRYPTO_once
# %bb.0:
	pushq	%rax
	cmpl	$0, (%rdi)
	je	.LBB79_1
# %bb.2:
	popq	%rax
	retq
.LBB79_1:
	movl	$1, (%rdi)
	callq	*%rsi
	popq	%rax
	retq
.Lfunc_end79:
	.size	CRYPTO_once, .Lfunc_end79-CRYPTO_once
                                        # -- End function
	.globl	CRYPTO_get_thread_local         # -- Begin function CRYPTO_get_thread_local
	.p2align	4, 0x90
	.type	CRYPTO_get_thread_local,@function
CRYPTO_get_thread_local:                # @CRYPTO_get_thread_local
# %bb.0:
	movl	%edi, %eax
	leaq	g_thread_locals(%rip), %rcx
	movq	(%rcx,%rax,8), %rax
	retq
.Lfunc_end80:
	.size	CRYPTO_get_thread_local, .Lfunc_end80-CRYPTO_get_thread_local
                                        # -- End function
	.globl	CRYPTO_set_thread_local         # -- Begin function CRYPTO_set_thread_local
	.p2align	4, 0x90
	.type	CRYPTO_set_thread_local,@function
CRYPTO_set_thread_local:                # @CRYPTO_set_thread_local
# %bb.0:
	movl	%edi, %eax
	leaq	g_thread_locals(%rip), %rcx
	movq	%rsi, (%rcx,%rax,8)
	movl	$1, %eax
	retq
.Lfunc_end81:
	.size	CRYPTO_set_thread_local, .Lfunc_end81-CRYPTO_set_thread_local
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
.Lfunc_end82:
	.size	SHA384_Init, .Lfunc_end82-SHA384_Init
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
.Lfunc_end83:
	.size	SHA512_Init, .Lfunc_end83-SHA512_Init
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
.Lfunc_end84:
	.size	SHA512_256_Init, .Lfunc_end84-SHA512_256_Init
                                        # -- End function
	.globl	SHA384                          # -- Begin function SHA384
	.p2align	4, 0x90
	.type	SHA384,@function
SHA384:                                 # @SHA384
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	subq	$216, %rsp
	movq	%rdx, %rbx
	movabsq	$-3766243637369397544, %rax     # imm = 0xCBBB9D5DC1059ED8
	movq	%rax, (%rsp)
	movabsq	$7105036623409894663, %rax      # imm = 0x629A292A367CD507
	movq	%rax, 8(%rsp)
	movabsq	$-7973340178411365097, %rax     # imm = 0x9159015A3070DD17
	movq	%rax, 16(%rsp)
	movabsq	$1526699215303891257, %rax      # imm = 0x152FECD8F70E5939
	movq	%rax, 24(%rsp)
	movabsq	$7436329637833083697, %rax      # imm = 0x67332667FFC00B31
	movq	%rax, 32(%rsp)
	movabsq	$-8163818279084223215, %rax     # imm = 0x8EB44A8768581511
	movq	%rax, 40(%rsp)
	movabsq	$-2662702644619276377, %rax     # imm = 0xDB0C2E0D64F98FA7
	movq	%rax, 48(%rsp)
	movabsq	$5167115440072839076, %rax      # imm = 0x47B5481DBEFA4FA4
	movq	%rax, 56(%rsp)
	movabsq	$206158430208, %rax             # imm = 0x3000000000
	movq	%rax, 208(%rsp)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 64(%rsp)
	testq	%rsi, %rsi
	je	.LBB85_6
# %bb.1:
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rsi,8), %rax
	movq	%rsi, %rcx
	shrq	$61, %rcx
	movq	%rcx, 72(%rsp)
	movq	%rax, 64(%rsp)
	cmpq	$128, %rsi
	jb	.LBB85_2
# %bb.3:
	movq	%r15, %rdx
	shrq	$7, %rdx
	movq	%rsp, %rdi
	movq	%r14, %rsi
	callq	sha512_block_data_order
	movl	%r15d, %r12d
	andl	$127, %r12d
	je	.LBB85_6
# %bb.4:
	addq	%r15, %r14
	subq	%r12, %r14
	jmp	.LBB85_5
.LBB85_2:
	movq	%r15, %r12
.LBB85_5:
	leaq	80(%rsp), %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
	callq	memcpy@PLT
	movl	%r12d, 208(%rsp)
.LBB85_6:
	movq	%rsp, %r14
	movq	%rbx, %rdi
	movq	%r14, %rsi
	callq	SHA384_Final
	xorps	%xmm0, %xmm0
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	movq	$0, 208(%rsp)
	#APP
	#NO_APP
	movq	%rbx, %rax
	addq	$216, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end85:
	.size	SHA384, .Lfunc_end85-SHA384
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
	je	.LBB86_12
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
	je	.LBB86_7
# %bb.2:
	movl	$128, %r13d
	subq	%rdi, %r13
	cmpq	%rbx, %r13
	jbe	.LBB86_4
# %bb.3:
	addq	%rdi, %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	addl	208(%r14), %ebx
	jmp	.LBB86_11
.LBB86_4:
	cmpl	$128, %edi
	je	.LBB86_6
# %bb.5:
	addq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
.LBB86_6:
	movl	$0, 208(%r14)
	subq	%r13, %rbx
	addq	%r13, %r15
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
.LBB86_7:
	cmpq	$128, %rbx
	jb	.LBB86_9
# %bb.8:
	movq	%rbx, %rdx
	shrq	$7, %rdx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	addq	%rbx, %r15
	andl	$127, %ebx
	subq	%rbx, %r15
.LBB86_9:
	testq	%rbx, %rbx
	je	.LBB86_12
# %bb.10:
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB86_11:
	movl	%ebx, 208(%r14)
.LBB86_12:
	movl	$1, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end86:
	.size	SHA384_Update, .Lfunc_end86-SHA384_Update
                                        # -- End function
	.globl	SHA384_Final                    # -- Begin function SHA384_Final
	.p2align	4, 0x90
	.type	SHA384_Final,@function
SHA384_Final:                           # @SHA384_Final
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	cmpl	$48, 212(%rsi)
	jne	.LBB87_11
# %bb.1:
	movq	%rsi, %r14
	movq	%rdi, %rbx
	leaq	80(%rsi), %r15
	movl	208(%rsi), %eax
	leaq	1(%rax), %rdi
	movb	$-128, 80(%rsi,%rax)
	cmpq	$112, %rax
	jb	.LBB87_5
# %bb.2:
	cmpl	$127, %eax
	je	.LBB87_4
# %bb.3:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB87_4:
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB87_6
.LBB87_5:
	cmpq	$112, %rdi
	je	.LBB87_7
.LBB87_6:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB87_7:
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
	je	.LBB87_8
# %bb.9:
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
	jmp	.LBB87_10
.LBB87_8:
	xorl	%eax, %eax
.LBB87_10:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.LBB87_11:
	leaq	.L.str.14(%rip), %rdi
	leaq	.L.str.15(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.SHA384_Final(%rip), %rcx
	movl	$162, %edx
	callq	__assert_fail@PLT
.Lfunc_end87:
	.size	SHA384_Final, .Lfunc_end87-SHA384_Final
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
	subq	$216, %rsp
	movq	%rdx, %rbx
	movabsq	$7640891576956012808, %rax      # imm = 0x6A09E667F3BCC908
	movq	%rax, (%rsp)
	movabsq	$-4942790177534073029, %rax     # imm = 0xBB67AE8584CAA73B
	movq	%rax, 8(%rsp)
	movabsq	$4354685564936845355, %rax      # imm = 0x3C6EF372FE94F82B
	movq	%rax, 16(%rsp)
	movabsq	$-6534734903238641935, %rax     # imm = 0xA54FF53A5F1D36F1
	movq	%rax, 24(%rsp)
	movabsq	$5840696475078001361, %rax      # imm = 0x510E527FADE682D1
	movq	%rax, 32(%rsp)
	movabsq	$-7276294671716946913, %rax     # imm = 0x9B05688C2B3E6C1F
	movq	%rax, 40(%rsp)
	movabsq	$2270897969802886507, %rax      # imm = 0x1F83D9ABFB41BD6B
	movq	%rax, 48(%rsp)
	movabsq	$6620516959819538809, %rax      # imm = 0x5BE0CD19137E2179
	movq	%rax, 56(%rsp)
	movabsq	$274877906944, %rax             # imm = 0x4000000000
	movq	%rax, 208(%rsp)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 64(%rsp)
	testq	%rsi, %rsi
	je	.LBB88_6
# %bb.1:
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rsi,8), %rax
	movq	%rsi, %rcx
	shrq	$61, %rcx
	movq	%rcx, 72(%rsp)
	movq	%rax, 64(%rsp)
	cmpq	$128, %rsi
	jb	.LBB88_2
# %bb.3:
	movq	%r15, %rdx
	shrq	$7, %rdx
	movq	%rsp, %rdi
	movq	%r14, %rsi
	callq	sha512_block_data_order
	movl	%r15d, %r12d
	andl	$127, %r12d
	je	.LBB88_6
# %bb.4:
	addq	%r15, %r14
	subq	%r12, %r14
	jmp	.LBB88_5
.LBB88_2:
	movq	%r15, %r12
.LBB88_5:
	leaq	80(%rsp), %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
	callq	memcpy@PLT
	movl	%r12d, 208(%rsp)
.LBB88_6:
	movl	212(%rsp), %esi
	movq	%rsp, %r14
	movq	%rbx, %rdi
	movq	%r14, %rdx
	callq	sha512_final_impl
	xorps	%xmm0, %xmm0
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	movq	$0, 208(%rsp)
	#APP
	#NO_APP
	movq	%rbx, %rax
	addq	$216, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end88:
	.size	SHA512, .Lfunc_end88-SHA512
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
	je	.LBB89_12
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
	je	.LBB89_7
# %bb.2:
	movl	$128, %r13d
	subq	%rdi, %r13
	cmpq	%rbx, %r13
	jbe	.LBB89_4
# %bb.3:
	addq	%rdi, %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	addl	208(%r14), %ebx
	jmp	.LBB89_11
.LBB89_4:
	cmpl	$128, %edi
	je	.LBB89_6
# %bb.5:
	addq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
.LBB89_6:
	movl	$0, 208(%r14)
	subq	%r13, %rbx
	addq	%r13, %r15
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
.LBB89_7:
	cmpq	$128, %rbx
	jb	.LBB89_9
# %bb.8:
	movq	%rbx, %rdx
	shrq	$7, %rdx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	addq	%rbx, %r15
	andl	$127, %ebx
	subq	%rbx, %r15
.LBB89_9:
	testq	%rbx, %rbx
	je	.LBB89_12
# %bb.10:
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB89_11:
	movl	%ebx, 208(%r14)
.LBB89_12:
	movl	$1, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end89:
	.size	SHA512_Update, .Lfunc_end89-SHA512_Update
                                        # -- End function
	.globl	SHA512_Final                    # -- Begin function SHA512_Final
	.p2align	4, 0x90
	.type	SHA512_Final,@function
SHA512_Final:                           # @SHA512_Final
# %bb.0:
	pushq	%rax
	movq	%rsi, %rdx
	movl	212(%rsi), %esi
	callq	sha512_final_impl
	popq	%rcx
	retq
.Lfunc_end90:
	.size	SHA512_Final, .Lfunc_end90-SHA512_Final
                                        # -- End function
	.globl	SHA512_256                      # -- Begin function SHA512_256
	.p2align	4, 0x90
	.type	SHA512_256,@function
SHA512_256:                             # @SHA512_256
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	subq	$216, %rsp
	movq	%rdx, %rbx
	movabsq	$2463787394917988140, %rax      # imm = 0x22312194FC2BF72C
	movq	%rax, (%rsp)
	movabsq	$-6965556091613846334, %rax     # imm = 0x9F555FA3C84C64C2
	movq	%rax, 8(%rsp)
	movabsq	$2563595384472711505, %rax      # imm = 0x2393B86B6F53B151
	movq	%rax, 16(%rsp)
	movabsq	$-7622211418569250115, %rax     # imm = 0x963877195940EABD
	movq	%rax, 24(%rsp)
	movabsq	$-7626776825740460061, %rax     # imm = 0x96283EE2A88EFFE3
	movq	%rax, 32(%rsp)
	movabsq	$-4729309413028513390, %rax     # imm = 0xBE5E1E2553863992
	movq	%rax, 40(%rsp)
	movabsq	$3098927326965381290, %rax      # imm = 0x2B0199FC2C85B8AA
	movq	%rax, 48(%rsp)
	movabsq	$1060366662362279074, %rax      # imm = 0xEB72DDC81C52CA2
	movq	%rax, 56(%rsp)
	movabsq	$137438953472, %rax             # imm = 0x2000000000
	movq	%rax, 208(%rsp)
	xorps	%xmm0, %xmm0
	movups	%xmm0, 64(%rsp)
	testq	%rsi, %rsi
	je	.LBB91_6
# %bb.1:
	movq	%rsi, %r15
	movq	%rdi, %r14
	leaq	(,%rsi,8), %rax
	movq	%rsi, %rcx
	shrq	$61, %rcx
	movq	%rcx, 72(%rsp)
	movq	%rax, 64(%rsp)
	cmpq	$128, %rsi
	jb	.LBB91_2
# %bb.3:
	movq	%r15, %rdx
	shrq	$7, %rdx
	movq	%rsp, %rdi
	movq	%r14, %rsi
	callq	sha512_block_data_order
	movl	%r15d, %r12d
	andl	$127, %r12d
	je	.LBB91_6
# %bb.4:
	addq	%r15, %r14
	subq	%r12, %r14
	jmp	.LBB91_5
.LBB91_2:
	movq	%r15, %r12
.LBB91_5:
	leaq	80(%rsp), %rdi
	movq	%r14, %rsi
	movq	%r12, %rdx
	callq	memcpy@PLT
	movl	%r12d, 208(%rsp)
.LBB91_6:
	movq	%rsp, %r14
	movq	%rbx, %rdi
	movq	%r14, %rsi
	callq	SHA512_256_Final
	xorps	%xmm0, %xmm0
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	movq	$0, 208(%rsp)
	#APP
	#NO_APP
	movq	%rbx, %rax
	addq	$216, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.Lfunc_end91:
	.size	SHA512_256, .Lfunc_end91-SHA512_256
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
	je	.LBB92_12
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
	je	.LBB92_7
# %bb.2:
	movl	$128, %r13d
	subq	%rdi, %r13
	cmpq	%rbx, %r13
	jbe	.LBB92_4
# %bb.3:
	addq	%rdi, %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
	addl	208(%r14), %ebx
	jmp	.LBB92_11
.LBB92_4:
	cmpl	$128, %edi
	je	.LBB92_6
# %bb.5:
	addq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
.LBB92_6:
	movl	$0, 208(%r14)
	subq	%r13, %rbx
	addq	%r13, %r15
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
.LBB92_7:
	cmpq	$128, %rbx
	jb	.LBB92_9
# %bb.8:
	movq	%rbx, %rdx
	shrq	$7, %rdx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	addq	%rbx, %r15
	andl	$127, %ebx
	subq	%rbx, %r15
.LBB92_9:
	testq	%rbx, %rbx
	je	.LBB92_12
# %bb.10:
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	memcpy@PLT
.LBB92_11:
	movl	%ebx, 208(%r14)
.LBB92_12:
	movl	$1, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	retq
.Lfunc_end92:
	.size	SHA512_256_Update, .Lfunc_end92-SHA512_256_Update
                                        # -- End function
	.globl	SHA512_256_Final                # -- Begin function SHA512_256_Final
	.p2align	4, 0x90
	.type	SHA512_256_Final,@function
SHA512_256_Final:                       # @SHA512_256_Final
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	cmpl	$32, 212(%rsi)
	jne	.LBB93_11
# %bb.1:
	movq	%rsi, %r14
	movq	%rdi, %rbx
	leaq	80(%rsi), %r15
	movl	208(%rsi), %eax
	leaq	1(%rax), %rdi
	movb	$-128, 80(%rsi,%rax)
	cmpq	$112, %rax
	jb	.LBB93_5
# %bb.2:
	cmpl	$127, %eax
	je	.LBB93_4
# %bb.3:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB93_4:
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r15, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB93_6
.LBB93_5:
	cmpq	$112, %rdi
	je	.LBB93_7
.LBB93_6:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r15, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB93_7:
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
	je	.LBB93_8
# %bb.9:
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
	jmp	.LBB93_10
.LBB93_8:
	xorl	%eax, %eax
.LBB93_10:
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.LBB93_11:
	leaq	.L.str.16(%rip), %rdi
	leaq	.L.str.15(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.SHA512_256_Final(%rip), %rcx
	movl	$177, %edx
	callq	__assert_fail@PLT
.Lfunc_end93:
	.size	SHA512_256_Final, .Lfunc_end93-SHA512_256_Final
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function sha512_final_impl
	.type	sha512_final_impl,@function
sha512_final_impl:                      # @sha512_final_impl
# %bb.0:
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	pushq	%rax
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %rbx
	leaq	80(%rdx), %r12
	movl	208(%rdx), %eax
	leaq	1(%rax), %rdi
	movb	$-128, 80(%rdx,%rax)
	cmpq	$112, %rax
	jb	.LBB94_4
# %bb.1:
	cmpl	$127, %eax
	je	.LBB94_3
# %bb.2:
	movl	$127, %edx
	subq	%rax, %rdx
	addq	%r12, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB94_3:
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
	xorl	%edi, %edi
	jmp	.LBB94_5
.LBB94_4:
	cmpq	$112, %rdi
	je	.LBB94_6
.LBB94_5:
	movl	$112, %edx
	subq	%rdi, %rdx
	addq	%r12, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB94_6:
	movq	64(%r14), %rax
	movq	72(%r14), %rcx
	bswapq	%rcx
	movq	%rcx, 192(%r14)
	bswapq	%rax
	movq	%rax, 200(%r14)
	movl	$1, %edx
	movq	%r14, %rdi
	movq	%r12, %rsi
	callq	sha512_block_data_order
	testq	%rbx, %rbx
	je	.LBB94_7
# %bb.8:
	testb	$7, %r15b
	jne	.LBB94_18
# %bb.9:
	movl	$1, %eax
	cmpq	$8, %r15
	jb	.LBB94_17
# %bb.10:
	shrq	$3, %r15
	leaq	-1(%r15), %rdx
	movl	%r15d, %ecx
	andl	$3, %ecx
	cmpq	$3, %rdx
	jae	.LBB94_12
# %bb.11:
	xorl	%edx, %edx
	jmp	.LBB94_14
.LBB94_7:
	xorl	%eax, %eax
	jmp	.LBB94_17
.LBB94_12:
	andq	$-4, %r15
	xorl	%edx, %edx
	.p2align	4, 0x90
.LBB94_13:                              # =>This Inner Loop Header: Depth=1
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
	cmpq	%rdx, %r15
	jne	.LBB94_13
.LBB94_14:
	testq	%rcx, %rcx
	je	.LBB94_17
# %bb.15:                               # %.preheader
	leaq	(%r14,%rdx,8), %rdx
	xorl	%esi, %esi
	.p2align	4, 0x90
.LBB94_16:                              # =>This Inner Loop Header: Depth=1
	movq	(%rdx,%rsi,8), %rdi
	bswapq	%rdi
	movq	%rdi, (%rbx,%rsi,8)
	incq	%rsi
	cmpq	%rsi, %rcx
	jne	.LBB94_16
.LBB94_17:
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	retq
.LBB94_18:
	leaq	.L.str.59(%rip), %rdi
	leaq	.L.str.15(%rip), %rsi
	leaq	.L__PRETTY_FUNCTION__.sha512_final_impl(%rip), %rcx
	movl	$269, %edx                      # imm = 0x10D
	callq	__assert_fail@PLT
.Lfunc_end94:
	.size	sha512_final_impl, .Lfunc_end94-sha512_final_impl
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
.Lfunc_end95:
	.size	SHA512_Transform, .Lfunc_end95-SHA512_Transform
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
	subq	$192, %rsp
	movq	%rdi, 64(%rsp)                  # 8-byte Spill
	testq	%rdx, %rdx
	je	.LBB96_5
# %bb.1:
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	(%rax), %r15
	movq	8(%rax), %rbx
	movq	16(%rax), %r10
	movq	24(%rax), %rdi
	movq	32(%rax), %r13
	movq	40(%rax), %r14
	movq	48(%rax), %r8
	movq	56(%rax), %r9
	.p2align	4, 0x90
.LBB96_2:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB96_3 Depth 2
	movq	%rdx, 168(%rsp)                 # 8-byte Spill
	movq	(%rsi), %rdx
	bswapq	%rdx
	movq	%r13, %rax
	rolq	$50, %rax
	movq	8(%rsi), %rbp
	movq	%r13, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%r13, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%r14, %r12
	andq	%r13, %r12
	movq	%r13, %rcx
	notq	%rcx
	andq	%r8, %rcx
	movq	%r9, 96(%rsp)                   # 8-byte Spill
	addq	%r9, %r12
	addq	%rcx, %r12
	addq	%rax, %r12
	movq	%r15, %rax
	rolq	$36, %rax
	movabsq	$4794697086780616226, %rcx      # imm = 0x428A2F98D728AE22
	addq	%rcx, %r12
	movq	%r15, %rcx
	rolq	$30, %rcx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	addq	%rdx, %r12
	movq	%r15, %rdx
	rolq	$25, %rdx
	xorq	%rax, %rcx
	xorq	%rcx, %rdx
	movq	%r10, %rax
	xorq	%rbx, %rax
	andq	%r15, %rax
	movq	%r10, %r9
	andq	%rbx, %r9
	xorq	%rax, %r9
	addq	%rdx, %r9
	addq	%r12, %r9
	bswapq	%rbp
	movq	%rdi, 128(%rsp)                 # 8-byte Spill
	addq	%rdi, %r12
	movq	%r12, %rcx
	rolq	$50, %rcx
	movq	%rbx, %rax
	movq	%r12, %rdx
	rolq	$46, %rdx
	andq	%r15, %rax
	movq	%r12, %rdi
	rolq	$23, %rdi
	xorq	%rcx, %rdx
	xorq	%rdx, %rdi
	movq	%r12, %r11
	andq	%r13, %r11
	movq	%r12, %rcx
	notq	%rcx
	andq	%r14, %rcx
	movq	%r8, 104(%rsp)                  # 8-byte Spill
	movq	%rbp, 56(%rsp)                  # 8-byte Spill
	addq	%r8, %r11
	addq	%rbp, %r11
	addq	%rcx, %r11
	movabsq	$8158064640168781261, %rcx      # imm = 0x7137449123EF65CD
	addq	%rcx, %r11
	addq	%rdi, %r11
	movq	%r9, %rcx
	rolq	$36, %rcx
	movq	%r9, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%r9, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%rbx, %rdi
	xorq	%r15, %rdi
	andq	%r9, %rdi
	xorq	%rax, %rdi
	addq	%rcx, %rdi
	addq	%r11, %rdi
	movq	16(%rsi), %rbp
	bswapq	%rbp
	movq	%r10, 136(%rsp)                 # 8-byte Spill
	addq	%r10, %r11
	movq	%r11, %rcx
	rolq	$50, %rcx
	movq	%r9, %rax
	movq	%r11, %rdx
	rolq	$46, %rdx
	andq	%r15, %rax
	movq	%r11, %r8
	rolq	$23, %r8
	xorq	%rcx, %rdx
	xorq	%rdx, %r8
	movq	%r11, %r10
	andq	%r12, %r10
	movq	%r11, %rcx
	notq	%rcx
	andq	%r13, %rcx
	movq	%r14, 112(%rsp)                 # 8-byte Spill
	movq	%rbp, 48(%rsp)                  # 8-byte Spill
	addq	%r14, %r10
	addq	%rbp, %r10
	addq	%rcx, %r10
	movabsq	$-5349999486874862801, %rcx     # imm = 0xB5C0FBCFEC4D3B2F
	addq	%rcx, %r10
	addq	%r8, %r10
	movq	%rdi, %rcx
	rolq	$36, %rcx
	movq	%rdi, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rdi, %rcx
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r9, %r8
	xorq	%r15, %r8
	andq	%rdi, %r8
	xorq	%rax, %r8
	addq	%rcx, %r8
	addq	%r10, %r8
	movq	24(%rsi), %r14
	bswapq	%r14
	movq	%rbx, 144(%rsp)                 # 8-byte Spill
	addq	%rbx, %r10
	movq	%r10, %rax
	rolq	$50, %rax
	movq	%rdi, %rdx
	movq	%r10, %rcx
	rolq	$46, %rcx
	andq	%r9, %rdx
	movq	%r10, %rbx
	rolq	$23, %rbx
	xorq	%rax, %rcx
	xorq	%rcx, %rbx
	movq	%r10, %rcx
	andq	%r11, %rcx
	movq	%r10, %rax
	notq	%rax
	andq	%r12, %rax
	movq	%r13, 120(%rsp)                 # 8-byte Spill
	movq	%r14, 8(%rsp)                   # 8-byte Spill
	addq	%r13, %r14
	addq	%r14, %rcx
	addq	%rax, %rcx
	movabsq	$-1606136188198331460, %rax     # imm = 0xE9B5DBA58189DBBC
	addq	%rax, %rcx
	addq	%rbx, %rcx
	movq	%r8, %rax
	rolq	$36, %rax
	movq	%r8, %rbx
	rolq	$30, %rbx
	xorq	%rax, %rbx
	movq	%r8, %r14
	rolq	$25, %r14
	xorq	%rbx, %r14
	movq	%rdi, %rax
	xorq	%r9, %rax
	andq	%r8, %rax
	xorq	%rdx, %rax
	addq	%r14, %rax
	addq	%rcx, %rax
	movq	32(%rsi), %r14
	bswapq	%r14
	movq	%r15, 152(%rsp)                 # 8-byte Spill
	addq	%r15, %rcx
	movq	%rcx, %rdx
	rolq	$50, %rdx
	movq	%rcx, %rbx
	rolq	$46, %rbx
	xorq	%rdx, %rbx
	movq	%rcx, %rdx
	rolq	$23, %rdx
	xorq	%rbx, %rdx
	movq	%rcx, %rbx
	andq	%r10, %rbx
	movq	%r14, -24(%rsp)                 # 8-byte Spill
	addq	%r14, %r12
	addq	%rbx, %r12
	movq	%rcx, %rbx
	notq	%rbx
	andq	%r11, %rbx
	addq	%rbx, %r12
	movq	%rax, %rbx
	rolq	$36, %rbx
	movabsq	$4131703408338449720, %r14      # imm = 0x3956C25BF348B538
	addq	%r14, %r12
	movq	%rax, %r14
	rolq	$30, %r14
	addq	%rdx, %r12
	movq	%rax, %r15
	rolq	$25, %r15
	xorq	%rbx, %r14
	xorq	%r14, %r15
	movq	%r8, %rbx
	andq	%rdi, %rbx
	movq	%r8, %rdx
	xorq	%rdi, %rdx
	andq	%rax, %rdx
	xorq	%rbx, %rdx
	addq	%r15, %rdx
	movq	40(%rsi), %r15
	bswapq	%r15
	addq	%r12, %r9
	movq	%r9, %rbx
	rolq	$50, %rbx
	addq	%r12, %rdx
	movq	%r9, %r14
	rolq	$46, %r14
	xorq	%rbx, %r14
	movq	%r9, %rbx
	rolq	$23, %rbx
	xorq	%r14, %rbx
	movq	%r9, %r14
	andq	%rcx, %r14
	movq	%r15, (%rsp)                    # 8-byte Spill
	addq	%r15, %r11
	addq	%r14, %r11
	movq	%r9, %r14
	notq	%r14
	andq	%r10, %r14
	addq	%r14, %r11
	movq	%rdx, %r15
	rolq	$36, %r15
	movabsq	$6480981068601479193, %r14      # imm = 0x59F111F1B605D019
	addq	%r14, %r11
	movq	%rdx, %r14
	rolq	$30, %r14
	addq	%rbx, %r11
	movq	%rdx, %rbx
	rolq	$25, %rbx
	xorq	%r15, %r14
	xorq	%r14, %rbx
	movq	%rax, %r14
	andq	%r8, %r14
	movq	%rax, %r13
	xorq	%r8, %r13
	andq	%rdx, %r13
	xorq	%r14, %r13
	addq	%rbx, %r13
	movq	48(%rsi), %r14
	bswapq	%r14
	addq	%r11, %rdi
	movq	%rdi, %rbx
	rolq	$50, %rbx
	addq	%r11, %r13
	movq	%rdi, %r11
	rolq	$46, %r11
	xorq	%rbx, %r11
	movq	%rdi, %rbx
	rolq	$23, %rbx
	xorq	%r11, %rbx
	movq	%rdi, %r11
	andq	%r9, %r11
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	addq	%r14, %r10
	addq	%r11, %r10
	movq	%rdi, %r11
	notq	%r11
	andq	%rcx, %r11
	addq	%r11, %r10
	movq	%r13, %r11
	rolq	$36, %r11
	movabsq	$-7908458776815382629, %r14     # imm = 0x923F82A4AF194F9B
	addq	%r14, %r10
	movq	%r13, %r14
	rolq	$30, %r14
	addq	%rbx, %r10
	movq	%r13, %rbx
	rolq	$25, %rbx
	xorq	%r11, %r14
	xorq	%r14, %rbx
	movq	%rdx, %r11
	andq	%rax, %r11
	movq	%rsi, %r14
	movq	%rdx, %rsi
	xorq	%rax, %rsi
	andq	%r13, %rsi
	xorq	%r11, %rsi
	addq	%rbx, %rsi
	movq	56(%r14), %rbx
	bswapq	%rbx
	movq	%rbx, -16(%rsp)                 # 8-byte Spill
	addq	%r10, %r8
	movq	%r8, %r11
	rolq	$50, %r11
	addq	%r10, %rsi
	movq	%r8, %r10
	rolq	$46, %r10
	xorq	%r11, %r10
	movq	%r8, %r11
	rolq	$23, %r11
	xorq	%r10, %r11
	movq	%r8, %r10
	andq	%rdi, %r10
	addq	%rbx, %rcx
	addq	%r10, %rcx
	movq	%r8, %r10
	notq	%r10
	andq	%r9, %r10
	addq	%r10, %rcx
	movq	%rsi, %r10
	rolq	$36, %r10
	movabsq	$-6116909921290321640, %rbx     # imm = 0xAB1C5ED5DA6D8118
	addq	%rbx, %rcx
	movq	%rsi, %rbx
	rolq	$30, %rbx
	addq	%r11, %rcx
	movq	%rsi, %r11
	rolq	$25, %r11
	xorq	%r10, %rbx
	xorq	%rbx, %r11
	movq	%r13, %r10
	andq	%rdx, %r10
	movq	%r13, %rbx
	xorq	%rdx, %rbx
	andq	%rsi, %rbx
	xorq	%r10, %rbx
	addq	%r11, %rbx
	movq	64(%r14), %r11
	bswapq	%r11
	addq	%rcx, %rax
	movq	%rax, %r10
	rolq	$50, %r10
	addq	%rcx, %rbx
	movq	%rax, %rcx
	rolq	$46, %rcx
	xorq	%r10, %rcx
	movq	%rax, %r10
	rolq	$23, %r10
	xorq	%rcx, %r10
	movq	%rax, %rcx
	andq	%r8, %rcx
	movq	%r11, -8(%rsp)                  # 8-byte Spill
	addq	%r11, %r9
	addq	%rcx, %r9
	movq	%rax, %rcx
	notq	%rcx
	andq	%rdi, %rcx
	addq	%rcx, %r9
	movq	%rbx, %rcx
	rolq	$36, %rcx
	movabsq	$-2880145864133508542, %r11     # imm = 0xD807AA98A3030242
	addq	%r11, %r9
	movq	%rbx, %r11
	rolq	$30, %r11
	addq	%r10, %r9
	movq	%rbx, %r10
	rolq	$25, %r10
	xorq	%rcx, %r11
	xorq	%r11, %r10
	movq	%rsi, %rcx
	andq	%r13, %rcx
	movq	%rsi, %r12
	xorq	%r13, %r12
	andq	%rbx, %r12
	xorq	%rcx, %r12
	addq	%r10, %r12
	movq	72(%r14), %r10
	bswapq	%r10
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	addq	%r9, %rdx
	movq	%rdx, %rcx
	rolq	$50, %rcx
	addq	%r9, %r12
	movq	%rdx, %r9
	rolq	$46, %r9
	xorq	%rcx, %r9
	movq	%rdx, %rcx
	rolq	$23, %rcx
	xorq	%r9, %rcx
	movq	%rdx, %r9
	andq	%rax, %r9
	addq	%r10, %rdi
	addq	%r9, %rdi
	movq	%rdx, %r9
	notq	%r9
	andq	%r8, %r9
	addq	%r9, %rdi
	movq	%r12, %r9
	rolq	$36, %r9
	movabsq	$1334009975649890238, %r10      # imm = 0x12835B0145706FBE
	addq	%r10, %rdi
	movq	%r12, %r10
	rolq	$30, %r10
	addq	%rcx, %rdi
	movq	%r12, %rcx
	rolq	$25, %rcx
	xorq	%r9, %r10
	xorq	%r10, %rcx
	movq	%rbx, %r9
	andq	%rsi, %r9
	movq	%rbx, %rbp
	xorq	%rsi, %rbp
	andq	%r12, %rbp
	xorq	%r9, %rbp
	addq	%rcx, %rbp
	movq	80(%r14), %rcx
	movq	%r14, %r10
	bswapq	%rcx
	movq	%rcx, %r9
	movq	%rcx, -80(%rsp)                 # 8-byte Spill
	addq	%rdi, %r13
	movq	%r13, %rcx
	rolq	$50, %rcx
	addq	%rdi, %rbp
	movq	%r13, %rdi
	rolq	$46, %rdi
	xorq	%rcx, %rdi
	movq	%r13, %rcx
	rolq	$23, %rcx
	xorq	%rdi, %rcx
	movq	%r13, %rdi
	andq	%rdx, %rdi
	addq	%r9, %r8
	addq	%rdi, %r8
	movq	%r13, %rdi
	notq	%rdi
	andq	%rax, %rdi
	addq	%rdi, %r8
	movq	%rbp, %rdi
	rolq	$36, %rdi
	movabsq	$2608012711638119052, %r9       # imm = 0x243185BE4EE4B28C
	addq	%r9, %r8
	movq	%rbp, %r9
	rolq	$30, %r9
	addq	%rcx, %r8
	movq	%rbp, %rcx
	rolq	$25, %rcx
	xorq	%rdi, %r9
	xorq	%r9, %rcx
	movq	%r12, %r9
	andq	%rbx, %r9
	movq	%r12, %r14
	xorq	%rbx, %r14
	andq	%rbp, %r14
	xorq	%r9, %r14
	addq	%rcx, %r14
	movq	88(%r10), %rdi
	bswapq	%rdi
	addq	%r8, %rsi
	movq	%rsi, %rcx
	rolq	$50, %rcx
	addq	%r8, %r14
	movq	%rsi, %r8
	rolq	$46, %r8
	xorq	%rcx, %r8
	movq	%rsi, %rcx
	rolq	$23, %rcx
	xorq	%r8, %rcx
	movq	%rsi, %r8
	andq	%r13, %r8
	movq	%rdi, -128(%rsp)                # 8-byte Spill
	addq	%rdi, %rax
	addq	%r8, %rax
	movq	%rsi, %r8
	notq	%r8
	andq	%rdx, %r8
	addq	%r8, %rax
	movq	%r14, %r8
	rolq	$36, %r8
	movabsq	$6128411473006802146, %rdi      # imm = 0x550C7DC3D5FFB4E2
	addq	%rdi, %rax
	movq	%r14, %r9
	rolq	$30, %r9
	addq	%rcx, %rax
	movq	%r14, %rcx
	rolq	$25, %rcx
	xorq	%r8, %r9
	xorq	%r9, %rcx
	movq	%rbp, %r8
	andq	%r12, %r8
	movq	%rbp, %r9
	xorq	%r12, %r9
	andq	%r14, %r9
	xorq	%r8, %r9
	addq	%rcx, %r9
	movq	96(%r10), %rdi
	bswapq	%rdi
	addq	%rax, %rbx
	movq	%rbx, %rcx
	rolq	$50, %rcx
	addq	%rax, %r9
	movq	%rbx, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%rbx, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%rbx, %rax
	andq	%rsi, %rax
	movq	%rdi, -112(%rsp)                # 8-byte Spill
	addq	%rdi, %rdx
	addq	%rax, %rdx
	movq	%rbx, %rax
	notq	%rax
	andq	%r13, %rax
	addq	%rax, %rdx
	movq	%r9, %rax
	rolq	$36, %rax
	movabsq	$8268148722764581231, %rdi      # imm = 0x72BE5D74F27B896F
	addq	%rdi, %rdx
	movq	%r9, %r8
	rolq	$30, %r8
	addq	%rcx, %rdx
	movq	%r9, %rcx
	rolq	$25, %rcx
	xorq	%rax, %r8
	xorq	%r8, %rcx
	movq	%r14, %rax
	andq	%rbp, %rax
	movq	%r14, %r8
	xorq	%rbp, %r8
	andq	%r9, %r8
	xorq	%rax, %r8
	addq	%rcx, %r8
	movq	104(%r10), %rdi
	bswapq	%rdi
	addq	%rdx, %r12
	movq	%r12, %rax
	rolq	$50, %rax
	addq	%rdx, %r8
	movq	%r12, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%r12, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%r12, %rcx
	andq	%rbx, %rcx
	movq	%rdi, -120(%rsp)                # 8-byte Spill
	addq	%rdi, %r13
	addq	%rcx, %r13
	movq	%r12, %rcx
	notq	%rcx
	andq	%rsi, %rcx
	addq	%rcx, %r13
	movq	%r8, %rcx
	rolq	$36, %rcx
	movabsq	$-9160688886553864527, %rdx     # imm = 0x80DEB1FE3B1696B1
	addq	%rdx, %r13
	movq	%r8, %rdx
	rolq	$30, %rdx
	addq	%rax, %r13
	movq	%r8, %rax
	rolq	$25, %rax
	xorq	%rcx, %rdx
	xorq	%rdx, %rax
	movq	%r9, %rcx
	andq	%r14, %rcx
	movq	%r9, %r11
	xorq	%r14, %r11
	andq	%r8, %r11
	xorq	%rcx, %r11
	addq	%rax, %r11
	movq	112(%r10), %r15
	bswapq	%r15
	addq	%r13, %rbp
	movq	%rbp, %rax
	rolq	$50, %rax
	addq	%r13, %r11
	movq	%rbp, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%rbp, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%rbp, %rcx
	andq	%r12, %rcx
	addq	%r15, %rsi
	addq	%rcx, %rsi
	movq	%rbp, %rcx
	notq	%rcx
	andq	%rbx, %rcx
	addq	%rcx, %rsi
	movq	%r11, %rcx
	rolq	$36, %rcx
	movabsq	$-7215885187991268811, %rdx     # imm = 0x9BDC06A725C71235
	addq	%rdx, %rsi
	movq	%r11, %rdx
	rolq	$30, %rdx
	addq	%rax, %rsi
	movq	%r11, %rax
	rolq	$25, %rax
	xorq	%rcx, %rdx
	xorq	%rdx, %rax
	movq	%r8, %rcx
	andq	%r9, %rcx
	movq	%r8, %rdi
	xorq	%r9, %rdi
	andq	%r11, %rdi
	xorq	%rcx, %rdi
	addq	%rax, %rdi
	movq	%r10, 160(%rsp)                 # 8-byte Spill
	movq	120(%r10), %rdx
	bswapq	%rdx
	addq	%rsi, %r14
	movq	%r14, %rax
	rolq	$50, %rax
	addq	%rsi, %rdi
	movq	%r14, %rcx
	rolq	$46, %rcx
	xorq	%rax, %rcx
	movq	%r14, %rax
	rolq	$23, %rax
	xorq	%rcx, %rax
	movq	%r14, %rcx
	andq	%rbp, %rcx
	movq	%rdx, -96(%rsp)                 # 8-byte Spill
	addq	%rdx, %rbx
	addq	%rcx, %rbx
	movq	%r14, %rcx
	notq	%rcx
	movq	%r12, -88(%rsp)                 # 8-byte Spill
	andq	%r12, %rcx
	addq	%rcx, %rbx
	movq	%rdi, %rcx
	rolq	$36, %rcx
	movabsq	$-4495734319001033068, %rdx     # imm = 0xC19BF174CF692694
	addq	%rdx, %rbx
	movq	%rdi, %rdx
	rolq	$30, %rdx
	addq	%rax, %rbx
	movq	%rdi, %rax
	rolq	$25, %rax
	xorq	%rcx, %rdx
	xorq	%rdx, %rax
	movq	%r11, %rcx
	andq	%r8, %rcx
	movq	%r11, -104(%rsp)                # 8-byte Spill
	movq	%r11, %rdx
	xorq	%r8, %rdx
	movq	%rdi, -64(%rsp)                 # 8-byte Spill
	andq	%rdi, %rdx
	xorq	%rcx, %rdx
	addq	%rax, %rdx
	addq	%rbx, %r9
	addq	%rbx, %rdx
	movq	%rdx, %rbx
	xorl	%edi, %edi
	.p2align	4, 0x90
.LBB96_3:                               #   Parent Loop BB96_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%r15, -48(%rsp)                 # 8-byte Spill
	movq	56(%rsp), %r11                  # 8-byte Reload
	movq	%r11, %rax
	rorq	%rax
	movq	%r11, %rcx
	rolq	$56, %rcx
	xorq	%rax, %rcx
	movq	%r9, %rdx
	rolq	$50, %rdx
	movq	%r11, %rax
	shrq	$7, %rax
	movq	%r9, %rsi
	rolq	$46, %rsi
	xorq	%rcx, %rax
	movq	%r9, %r10
	rolq	$23, %r10
	xorq	%rdx, %rsi
	xorq	%rsi, %r10
	movq	%r14, %rdx
	andq	%r9, %rdx
	addq	-88(%rsp), %rdx                 # 8-byte Folded Reload
	movq	%r9, %rcx
	notq	%rcx
	andq	%rbp, %rcx
	addq	%rdx, %rcx
	movq	%r15, %rdx
	rolq	$45, %rdx
	movq	%r15, %rsi
	rolq	$3, %rsi
	xorq	%rdx, %rsi
	addq	%r10, %rcx
	movq	%r15, %rdx
	shrq	$6, %rdx
	xorq	%rsi, %rdx
	movq	%rbx, %rsi
	rolq	$36, %rsi
	movq	%rbx, %r10
	rolq	$30, %r10
	xorq	%rsi, %r10
	movq	%rbx, %rsi
	rolq	$25, %rsi
	xorq	%r10, %rsi
	movq	-104(%rsp), %r12                # 8-byte Reload
	movq	%r12, %r10
	movq	-64(%rsp), %r13                 # 8-byte Reload
	xorq	%r13, %r10
	movq	%rbx, %r15
	movq	%rbx, -32(%rsp)                 # 8-byte Spill
	movq	%r12, %rbx
	andq	%r13, %rbx
	andq	%r15, %r10
	xorq	%r10, %rbx
	addq	%rsi, %rbx
	movq	16(%rsp), %r15                  # 8-byte Reload
	addq	-72(%rsp), %r15                 # 8-byte Folded Reload
	addq	%rdx, %r15
	movq	48(%rsp), %r10                  # 8-byte Reload
	movq	%r10, %rdx
	rorq	%rdx
	movq	%r10, %rsi
	rolq	$56, %rsi
	xorq	%rdx, %rsi
	addq	%rax, %r15
	movq	%r10, %rax
	shrq	$7, %rax
	xorq	%rsi, %rax
	addq	%r15, %rcx
	movq	%rdi, -56(%rsp)                 # 8-byte Spill
	leaq	K512(%rip), %rdx
	addq	128(%rdx,%rdi,8), %rcx
	addq	%rcx, %r8
	addq	%rcx, %rbx
	movq	-96(%rsp), %rsi                 # 8-byte Reload
	movq	%rsi, %rcx
	rolq	$45, %rcx
	movq	%rsi, %rdx
	rolq	$3, %rdx
	xorq	%rcx, %rdx
	movq	%rsi, %rcx
	shrq	$6, %rcx
	xorq	%rdx, %rcx
	addq	-80(%rsp), %r11                 # 8-byte Folded Reload
	addq	%rcx, %r11
	movq	%r8, %rcx
	rolq	$50, %rcx
	movq	%r8, %rdx
	rolq	$46, %rdx
	xorq	%rcx, %rdx
	addq	%rax, %r11
	movq	%r8, %rax
	rolq	$23, %rax
	xorq	%rdx, %rax
	movq	%rbx, %rcx
	rolq	$36, %rcx
	movq	%rbx, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rbx, %rcx
	movq	%rbx, -88(%rsp)                 # 8-byte Spill
	rolq	$25, %rcx
	xorq	%rdx, %rcx
	movq	%r13, -64(%rsp)                 # 8-byte Spill
	movq	%r13, %rdx
	movq	-32(%rsp), %rdi                 # 8-byte Reload
	andq	%rdi, %rdx
	xorq	%rdi, %r13
	andq	%rbx, %r13
	xorq	%rdx, %r13
	addq	%rcx, %r13
	movq	%r13, %rdi
	movq	%r8, %rcx
	andq	%r9, %rcx
	addq	%r11, %rbp
	leaq	K512(%rip), %rdx
	movq	-56(%rsp), %rsi                 # 8-byte Reload
	addq	136(%rdx,%rsi,8), %rbp
	addq	%rcx, %rbp
	movq	%r8, %rcx
	notq	%rcx
	andq	%r14, %rcx
	addq	%rcx, %rbp
	movq	8(%rsp), %r13                   # 8-byte Reload
	movq	%r13, %rcx
	rorq	%rcx
	movq	%r13, %rdx
	rolq	$56, %rdx
	xorq	%rcx, %rdx
	addq	%rax, %rbp
	movq	%r15, 16(%rsp)                  # 8-byte Spill
	movq	%r15, %rax
	rolq	$45, %rax
	movq	%r13, %rcx
	shrq	$7, %rcx
	movq	%r15, %rsi
	rolq	$3, %rsi
	xorq	%rdx, %rcx
	xorq	%rax, %rsi
	addq	%rbp, %r12
	addq	%rbp, %rdi
	shrq	$6, %r15
	xorq	%rsi, %r15
	addq	-128(%rsp), %r10                # 8-byte Folded Reload
	addq	%rcx, %r10
	movq	%r12, %rbx
	movq	%r12, %rcx
	rolq	$50, %rcx
	addq	%r15, %r10
	movq	%r12, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	addq	%r10, %r14
	movq	%r12, %rcx
	andq	%r8, %rcx
	leaq	K512(%rip), %r15
	movq	-56(%rsp), %rbp                 # 8-byte Reload
	addq	144(%r15,%rbp,8), %r14
	addq	%rcx, %r14
	movq	%r12, %rcx
	notq	%rcx
	andq	%r9, %rcx
	addq	%rcx, %r14
	movq	-88(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rcx
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	andq	%rdx, %rcx
	xorq	%rdx, %r12
	movq	%rdi, 88(%rsp)                  # 8-byte Spill
	andq	%rdi, %r12
	xorq	%rcx, %r12
	movq	%rdi, %rcx
	rolq	$36, %rcx
	movq	%rdi, %rdx
	rolq	$30, %rdx
	xorq	%rcx, %rdx
	movq	%rbx, %rcx
	rolq	$23, %rcx
	xorq	%rax, %rcx
	movq	%rdi, %rax
	rolq	$25, %rax
	xorq	%rdx, %rax
	movq	-24(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, %rdx
	rorq	%rdx
	movq	%rdi, %rsi
	rolq	$56, %rsi
	xorq	%rdx, %rsi
	addq	%rcx, %r14
	movq	%rdi, %rcx
	shrq	$7, %rcx
	xorq	%rsi, %rcx
	addq	%rax, %r12
	movq	%r11, 56(%rsp)                  # 8-byte Spill
	movq	%r11, %rax
	rolq	$45, %rax
	movq	%r11, %rdx
	rolq	$3, %rdx
	xorq	%rax, %rdx
	shrq	$6, %r11
	xorq	%rdx, %r11
	movq	-64(%rsp), %rdx                 # 8-byte Reload
	addq	%r14, %rdx
	addq	%r14, %r12
	addq	-112(%rsp), %r13                # 8-byte Folded Reload
	addq	%rcx, %r13
	addq	%r11, %r13
	movq	%r13, 8(%rsp)                   # 8-byte Spill
	addq	%r13, %r9
	addq	152(%r15,%rbp,8), %r9
	movq	%rdx, %r15
	movq	%rdx, %rax
	movq	%rbx, %rdi
	movq	%rbx, -104(%rsp)                # 8-byte Spill
	andq	%rbx, %rax
	addq	%rax, %r9
	movq	%rdx, %rcx
	rolq	$50, %rcx
	movq	%rdx, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	movq	%rdx, %rcx
	notq	%rcx
	andq	%r8, %rcx
	addq	%rcx, %r9
	movq	88(%rsp), %r13                  # 8-byte Reload
	movq	%r13, %rcx
	movq	-88(%rsp), %rbp                 # 8-byte Reload
	andq	%rbp, %rcx
	movq	%r13, %r11
	xorq	%rbp, %r11
	movq	(%rsp), %r14                    # 8-byte Reload
	movq	%r14, %rdx
	rorq	%rdx
	andq	%r12, %r11
	xorq	%rcx, %r11
	movq	%r14, %rcx
	rolq	$56, %rcx
	xorq	%rdx, %rcx
	movq	%r12, %rdx
	rolq	$36, %rdx
	movq	%r12, %rsi
	rolq	$30, %rsi
	xorq	%rdx, %rsi
	movq	%r15, %rdx
	movq	%r15, -64(%rsp)                 # 8-byte Spill
	rolq	$23, %rdx
	xorq	%rax, %rdx
	movq	%r12, %rax
	rolq	$25, %rax
	xorq	%rsi, %rax
	movq	%r14, %rsi
	shrq	$7, %rsi
	xorq	%rcx, %rsi
	addq	%rdx, %r9
	movq	%r10, 48(%rsp)                  # 8-byte Spill
	movq	%r10, %rcx
	rolq	$45, %rcx
	movq	%r10, %rdx
	rolq	$3, %rdx
	xorq	%rcx, %rdx
	addq	%rax, %r11
	shrq	$6, %r10
	xorq	%rdx, %r10
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	addq	-120(%rsp), %rcx                # 8-byte Folded Reload
	addq	%rsi, %rcx
	addq	%r10, %rcx
	movq	%rcx, %rdx
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	movq	-32(%rsp), %rbx                 # 8-byte Reload
	addq	%r9, %rbx
	addq	%r9, %r11
	movq	%rbx, %rcx
	rolq	$50, %rcx
	movq	%rbx, %rax
	rolq	$46, %rax
	xorq	%rcx, %rax
	addq	%rdx, %r8
	leaq	K512(%rip), %rcx
	movq	-56(%rsp), %r9                  # 8-byte Reload
	addq	160(%rcx,%r9,8), %r8
	movq	%rbx, %rcx
	andq	%r15, %rcx
	addq	%rcx, %r8
	movq	%rbx, %rcx
	movq	%rbx, %r15
	notq	%rcx
	andq	%rdi, %rcx
	addq	%rcx, %r8
	movq	%r12, %rbx
	movq	%r12, 32(%rsp)                  # 8-byte Spill
	movq	%r12, %rcx
	andq	%r13, %rcx
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	%r10, %rdx
	rorq	%rdx
	xorq	%r13, %rbx
	movq	%r10, %rsi
	rolq	$56, %rsi
	andq	%r11, %rbx
	xorq	%rcx, %rbx
	xorq	%rdx, %rsi
	movq	%r10, %rcx
	shrq	$7, %rcx
	xorq	%rsi, %rcx
	movq	%r11, %rdx
	rolq	$36, %rdx
	movq	%r11, %rsi
	rolq	$30, %rsi
	xorq	%rdx, %rsi
	movq	%r15, -32(%rsp)                 # 8-byte Spill
	movq	%r15, %rdx
	rolq	$23, %rdx
	xorq	%rax, %rdx
	movq	%r11, %rax
	rolq	$25, %rax
	xorq	%rsi, %rax
	movq	8(%rsp), %r10                   # 8-byte Reload
	movq	%r10, %rsi
	rolq	$45, %rsi
	movq	%r10, %rdi
	rolq	$3, %rdi
	xorq	%rsi, %rdi
	addq	%rdx, %r8
	movq	%r10, %rdx
	shrq	$6, %rdx
	xorq	%rdi, %rdx
	addq	%rax, %rbx
	addq	-48(%rsp), %r14                 # 8-byte Folded Reload
	addq	%rcx, %r14
	addq	%r8, %rbp
	addq	%r8, %rbx
	addq	%rdx, %r14
	movq	%r14, %rdx
	movq	%r14, (%rsp)                    # 8-byte Spill
	movq	%rbp, %rcx
	rolq	$50, %rcx
	movq	%rbp, %rax
	movq	%rbp, -88(%rsp)                 # 8-byte Spill
	rolq	$46, %rax
	xorq	%rcx, %rax
	leaq	K512(%rip), %rcx
	movq	168(%rcx,%r9,8), %rsi
	addq	%r14, %rsi
	addq	-104(%rsp), %rsi                # 8-byte Folded Reload
	movq	%rbp, %rcx
	andq	%r15, %rcx
	addq	%rcx, %rsi
	movq	%rsi, %rdi
	movq	%rbp, %rcx
	notq	%rcx
	movq	-16(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %rsi
	rolq	$56, %rsi
	movq	%rsi, -104(%rsp)                # 8-byte Spill
	andq	-64(%rsp), %rcx                 # 8-byte Folded Reload
	addq	%rcx, %rdi
	movq	%rdi, %r14
	movq	-8(%rsp), %rcx                  # 8-byte Reload
	rolq	$56, %rcx
	movq	%rcx, -40(%rsp)                 # 8-byte Spill
	movq	%r8, -16(%rsp)                  # 8-byte Spill
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	rolq	$56, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movq	-80(%rsp), %r15                 # 8-byte Reload
	movq	%r15, %rbp
	rolq	$56, %rbp
	movq	%r11, 72(%rsp)                  # 8-byte Spill
	movq	%r11, %rsi
	movq	32(%rsp), %rdi                  # 8-byte Reload
	andq	%rdi, %rsi
	movq	-128(%rsp), %rdx                # 8-byte Reload
	movq	%rdx, %r13
	rolq	$56, %r13
	movq	-112(%rsp), %r10                # 8-byte Reload
	movq	%r10, %r9
	rolq	$56, %r9
	xorq	%rdi, %r11
	movq	-120(%rsp), %r12                # 8-byte Reload
	movq	%r12, %rdi
	rolq	$56, %rdi
	andq	%rbx, %r11
	xorq	%rsi, %r11
	rorq	%r8
	xorq	%r8, -104(%rsp)                 # 8-byte Folded Spill
	movq	-8(%rsp), %rcx                  # 8-byte Reload
	rorq	%rcx
	movq	-40(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	rorq	%rcx
	xorq	%rcx, 80(%rsp)                  # 8-byte Folded Spill
	movq	%r15, %rcx
	rorq	%rcx
	xorq	%rcx, %rbp
	movq	%rdx, %rcx
	rorq	%rcx
	xorq	%rcx, %r13
	movq	%r10, %rcx
	rorq	%rcx
	xorq	%rcx, %r9
	movq	%r12, %rcx
	rorq	%rcx
	xorq	%rcx, %rdi
	movq	%rbx, 24(%rsp)                  # 8-byte Spill
	movq	%rbx, %rcx
	rolq	$36, %rcx
	movq	%rbx, %r10
	rolq	$30, %r10
	xorq	%rcx, %r10
	movq	-88(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rsi
	rolq	$23, %rsi
	xorq	%rax, %rsi
	movq	%rbx, %rcx
	rolq	$25, %rcx
	xorq	%r10, %rcx
	movq	-48(%rsp), %rbx                 # 8-byte Reload
	movq	%rbx, %r10
	rorq	%r10
	movq	%rbx, %rdx
	movq	%rbx, %r15
	rolq	$56, %rdx
	xorq	%r10, %rdx
	addq	%rsi, %r14
	movq	%r14, 176(%rsp)                 # 8-byte Spill
	movq	-96(%rsp), %rax                 # 8-byte Reload
	movq	%rax, %r10
	rorq	%r10
	movq	%rax, %rsi
	rolq	$56, %rsi
	xorq	%r10, %rsi
	addq	%rcx, %r11
	movq	16(%rsp), %rbx                  # 8-byte Reload
	movq	%rbx, %rcx
	rorq	%rcx
	movq	%rbx, %r10
	rolq	$56, %r10
	xorq	%rcx, %r10
	movq	%rbx, %rcx
	shrq	$7, %rcx
	xorq	%r10, %rcx
	movq	40(%rsp), %r14                  # 8-byte Reload
	addq	%rax, %r14
	addq	%rax, %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	shrq	$7, %rax
	xorq	%rsi, %rax
	addq	%r15, %rax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	shrq	$7, %r15
	xorq	%rdx, %r15
	movq	-120(%rsp), %rax                # 8-byte Reload
	addq	%rax, %r15
	movq	%r15, -96(%rsp)                 # 8-byte Spill
	movq	%rax, %rcx
	shrq	$7, %rcx
	xorq	%rdi, %rcx
	movq	-112(%rsp), %rax                # 8-byte Reload
	addq	%rax, %rcx
	movq	%rcx, -120(%rsp)                # 8-byte Spill
	movq	%rax, %rcx
	shrq	$7, %rcx
	xorq	%r9, %rcx
	movq	-128(%rsp), %rax                # 8-byte Reload
	addq	%rax, %rcx
	movq	%rcx, -48(%rsp)                 # 8-byte Spill
	shrq	$7, %rax
	xorq	%r13, %rax
	movq	-80(%rsp), %r10                 # 8-byte Reload
	addq	%r10, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	shrq	$7, %r10
	xorq	%rbp, %r10
	movq	-72(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %r10
	movq	%r10, -80(%rsp)                 # 8-byte Spill
	movq	%rsi, %rax
	shrq	$7, %rax
	xorq	80(%rsp), %rax                  # 8-byte Folded Reload
	movq	-8(%rsp), %rsi                  # 8-byte Reload
	addq	%rsi, %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	shrq	$7, %rsi
	xorq	%r8, %rsi
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	addq	%rcx, %rsi
	movq	%rsi, %r10
	movq	-24(%rsp), %rax                 # 8-byte Reload
	movq	%rax, %rdi
	rolq	$45, %rdi
	shrq	$7, %rcx
	movq	%rax, %r8
	rolq	$3, %r8
	xorq	-104(%rsp), %rcx                # 8-byte Folded Reload
	xorq	%rdi, %r8
	movq	%rax, %rdi
	shrq	$6, %rdi
	xorq	%r8, %rdi
	addq	%rcx, %r14
	movq	88(%rsp), %rsi                  # 8-byte Reload
	movq	176(%rsp), %rax                 # 8-byte Reload
	addq	%rax, %rsi
	addq	%rax, %r11
	addq	%rdi, %r14
	movq	%rsi, %rcx
	rolq	$50, %rcx
	movq	%rsi, %rdi
	rolq	$46, %rdi
	xorq	%rcx, %rdi
	movq	%rsi, %r8
	rolq	$23, %r8
	xorq	%rdi, %r8
	movq	-56(%rsp), %rax                 # 8-byte Reload
	leaq	K512(%rip), %rcx
	movq	176(%rcx,%rax,8), %rdi
	addq	%r14, %rdi
	addq	-64(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%rsi, %rcx
	movq	%r12, %r13
	andq	%r12, %rcx
	addq	%rcx, %rdi
	movq	%rsi, %rcx
	notq	%rcx
	movq	%r11, %r9
	rolq	$36, %r9
	movq	-32(%rsp), %rbp                 # 8-byte Reload
	andq	%rbp, %rcx
	addq	%rcx, %rdi
	movq	%r11, %rcx
	rolq	$30, %rcx
	xorq	%r9, %rcx
	movq	%r11, %r9
	rolq	$25, %r9
	xorq	%rcx, %r9
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, %r15
	movq	72(%rsp), %rbx                  # 8-byte Reload
	andq	%rbx, %r15
	movq	%rdx, %rcx
	xorq	%rbx, %rcx
	andq	%r11, %rcx
	xorq	%r15, %rcx
	addq	%r8, %rdi
	addq	%r9, %rcx
	movq	(%rsp), %r15                    # 8-byte Reload
	movq	%r15, %r8
	rolq	$45, %r8
	movq	%r15, %r9
	rolq	$3, %r9
	movq	32(%rsp), %rbx                  # 8-byte Reload
	addq	%rdi, %rbx
	addq	%rdi, %rcx
	xorq	%r8, %r9
	movq	%r15, %rdi
	shrq	$6, %rdi
	xorq	%r9, %rdi
	addq	16(%rsp), %r10                  # 8-byte Folded Reload
	addq	%rdi, %r10
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	leaq	K512(%rip), %rdi
	movq	184(%rdi,%rax,8), %rdi
	addq	%r10, %rdi
	addq	%rbp, %rdi
	movq	%rbx, %r8
	andq	%rsi, %r8
	addq	%r8, %rdi
	movq	%rbx, %r8
	rolq	$50, %r8
	movq	%rbx, %r9
	rolq	$46, %r9
	xorq	%r8, %r9
	movq	%rbx, %r8
	notq	%r8
	andq	%r12, %r8
	addq	%r8, %rdi
	movq	%rbx, %r8
	movq	%rbx, 32(%rsp)                  # 8-byte Spill
	rolq	$23, %r8
	xorq	%r9, %r8
	movq	%rcx, %r9
	rolq	$36, %r9
	movq	%rcx, %r15
	rolq	$30, %r15
	xorq	%r9, %r15
	movq	%rcx, %r9
	rolq	$25, %r9
	xorq	%r15, %r9
	addq	%r8, %rdi
	movq	%r11, %r8
	movq	%rdx, %rax
	andq	%rdx, %r8
	movq	%r11, %r15
	xorq	%rdx, %r15
	movq	%r14, %r12
	rolq	$45, %r12
	andq	%rcx, %r15
	xorq	%r8, %r15
	movq	%r14, %r8
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	rolq	$3, %r8
	addq	%r9, %r15
	xorq	%r12, %r8
	movq	72(%rsp), %rax                  # 8-byte Reload
	addq	%rdi, %rax
	addq	%rdi, %r15
	shrq	$6, %r14
	xorq	%r8, %r14
	movq	-128(%rsp), %rdx                # 8-byte Reload
	addq	56(%rsp), %rdx                  # 8-byte Folded Reload
	addq	%r14, %rdx
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	%rax, %rdi
	rolq	$50, %rdi
	movq	%rax, %r8
	rolq	$46, %r8
	xorq	%rdi, %r8
	movq	%rax, %rdi
	rolq	$23, %rdi
	xorq	%r8, %rdi
	leaq	K512(%rip), %rbp
	movq	-56(%rsp), %r10                 # 8-byte Reload
	movq	192(%rbp,%r10,8), %r8
	addq	%rdx, %r8
	addq	%r13, %r8
	movq	%rax, %r9
	andq	%rbx, %r9
	addq	%r9, %r8
	movq	%rax, %r9
	movq	%rax, %r13
	notq	%r9
	movq	%r15, %rbx
	rolq	$36, %rbx
	andq	%rsi, %r9
	addq	%r9, %r8
	movq	%r15, %r9
	rolq	$30, %r9
	xorq	%rbx, %r9
	movq	%r15, %r12
	rolq	$25, %r12
	xorq	%r9, %r12
	movq	%rcx, %r9
	andq	%r11, %r9
	movq	%rcx, %rdx
	xorq	%r11, %rdx
	andq	%r15, %rdx
	xorq	%r9, %rdx
	addq	%rdi, %r8
	addq	%r12, %rdx
	movq	-72(%rsp), %rbx                 # 8-byte Reload
	movq	%rbx, %rdi
	rolq	$45, %rdi
	movq	%rbx, %r9
	rolq	$3, %r9
	movq	24(%rsp), %rax                  # 8-byte Reload
	addq	%r8, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	addq	%r8, %rdx
	xorq	%rdi, %r9
	movq	%rbx, %rdi
	shrq	$6, %rdi
	xorq	%r9, %rdi
	movq	-80(%rsp), %r14                 # 8-byte Reload
	addq	48(%rsp), %r14                  # 8-byte Folded Reload
	addq	%rdi, %r14
	movq	%r10, %rbx
	movq	200(%rbp,%r10,8), %rdi
	addq	%r14, %rdi
	movq	%r14, %r10
	addq	%rsi, %rdi
	movq	%rax, %r8
	andq	%r13, %r8
	addq	%r8, %rdi
	movq	%rax, %r8
	rolq	$50, %r8
	movq	%rax, %r9
	rolq	$46, %r9
	xorq	%r8, %r9
	movq	%rax, %r8
	notq	%r8
	movq	32(%rsp), %r14                  # 8-byte Reload
	andq	%r14, %r8
	addq	%r8, %rdi
	movq	%rax, %r8
	rolq	$23, %r8
	xorq	%r9, %r8
	movq	%rdx, %r9
	rolq	$36, %r9
	movq	%rdx, %r12
	rolq	$30, %r12
	xorq	%r9, %r12
	movq	%rdx, %r9
	rolq	$25, %r9
	xorq	%r12, %r9
	addq	%r8, %rdi
	movq	%r15, %r8
	andq	%rcx, %r8
	movq	%r15, %rbp
	xorq	%rcx, %rbp
	movq	-128(%rsp), %rsi                # 8-byte Reload
	movq	%rsi, %rax
	rolq	$45, %rax
	andq	%rdx, %rbp
	xorq	%r8, %rbp
	movq	%rsi, %r8
	rolq	$3, %r8
	addq	%r9, %rbp
	xorq	%rax, %r8
	addq	%rdi, %r11
	addq	%rdi, %rbp
	movq	%rsi, %rax
	shrq	$6, %rax
	xorq	%r8, %rax
	movq	-112(%rsp), %rsi                # 8-byte Reload
	addq	8(%rsp), %rsi                   # 8-byte Folded Reload
	addq	%rax, %rsi
	movq	%rsi, -112(%rsp)                # 8-byte Spill
	movq	%r11, %rax
	rolq	$50, %rax
	movq	%r11, %rdi
	rolq	$46, %rdi
	xorq	%rax, %rdi
	movq	%r11, %rax
	rolq	$23, %rax
	xorq	%rdi, %rax
	movq	%rbx, %r12
	leaq	K512(%rip), %rdi
	movq	208(%rdi,%rbx,8), %r8
	addq	%rsi, %r8
	addq	%r14, %r8
	movq	%r11, %rdi
	movq	24(%rsp), %rsi                  # 8-byte Reload
	andq	%rsi, %rdi
	addq	%rdi, %r8
	movq	%r11, %rdi
	notq	%rdi
	movq	%rbp, %r9
	rolq	$36, %r9
	andq	%r13, %rdi
	addq	%rdi, %r8
	movq	%rbp, %rdi
	rolq	$30, %rdi
	xorq	%r9, %rdi
	movq	%rbp, %r9
	rolq	$25, %r9
	xorq	%rdi, %r9
	movq	%rdx, %rbx
	andq	%r15, %rbx
	movq	%rdx, %r14
	xorq	%r15, %r14
	andq	%rbp, %r14
	xorq	%rbx, %r14
	addq	%rax, %r8
	addq	%r9, %r14
	movq	%r10, %rdi
	movq	%r10, -80(%rsp)                 # 8-byte Spill
	movq	%r10, %rax
	rolq	$45, %rax
	movq	%r10, %r9
	rolq	$3, %r9
	addq	%r8, %rcx
	addq	%r8, %r14
	xorq	%rax, %r9
	movq	%r10, %rax
	shrq	$6, %rax
	xorq	%r9, %rax
	movq	-48(%rsp), %rdi                 # 8-byte Reload
	addq	-24(%rsp), %rdi                 # 8-byte Folded Reload
	addq	%rax, %rdi
	leaq	K512(%rip), %rax
	movq	216(%rax,%r12,8), %rax
	addq	%rdi, %rax
	movq	%rdi, %r10
	addq	%r13, %rax
	movq	%rcx, %r8
	andq	%r11, %r8
	addq	%r8, %rax
	movq	%rcx, %r8
	rolq	$50, %r8
	movq	%rcx, %r9
	rolq	$46, %r9
	xorq	%r8, %r9
	movq	%rcx, %r8
	notq	%r8
	andq	%rsi, %r8
	addq	%r8, %rax
	movq	%rcx, %r8
	rolq	$23, %r8
	xorq	%r9, %r8
	movq	%r14, %r9
	rolq	$36, %r9
	movq	%r14, %rbx
	rolq	$30, %rbx
	xorq	%r9, %rbx
	movq	%r14, %rdi
	rolq	$25, %rdi
	xorq	%rbx, %rdi
	addq	%r8, %rax
	movq	%rbp, %r8
	andq	%rdx, %r8
	movq	%rbp, %r12
	xorq	%rdx, %r12
	movq	-112(%rsp), %r9                 # 8-byte Reload
	movq	%r9, %rbx
	rolq	$45, %rbx
	andq	%r14, %r12
	xorq	%r8, %r12
	movq	%r9, %r8
	rolq	$3, %r8
	addq	%rdi, %r12
	xorq	%rbx, %r8
	addq	%rax, %r15
	addq	%rax, %r12
	movq	%r9, %rax
	shrq	$6, %rax
	xorq	%r8, %rax
	movq	-120(%rsp), %r8                 # 8-byte Reload
	addq	(%rsp), %r8                     # 8-byte Folded Reload
	addq	%rax, %r8
	movq	%r8, -120(%rsp)                 # 8-byte Spill
	movq	%r15, %rax
	rolq	$50, %rax
	movq	%r15, %rdi
	rolq	$46, %rdi
	xorq	%rax, %rdi
	movq	%r15, %rax
	rolq	$23, %rax
	xorq	%rdi, %rax
	movq	-56(%rsp), %r9                  # 8-byte Reload
	leaq	K512(%rip), %rdi
	movq	224(%rdi,%r9,8), %rdi
	addq	%r8, %rdi
	addq	%rsi, %rdi
	movq	%r15, %r8
	andq	%rcx, %r8
	addq	%r8, %rdi
	movq	%r15, %r8
	notq	%r8
	movq	%r12, %rbx
	rolq	$36, %rbx
	andq	%r11, %r8
	addq	%r8, %rdi
	movq	%r12, %r8
	rolq	$30, %r8
	xorq	%rbx, %r8
	movq	%r12, %rbx
	rolq	$25, %rbx
	xorq	%r8, %rbx
	movq	%r14, %r13
	andq	%rbp, %r13
	movq	%r14, %r8
	xorq	%rbp, %r8
	andq	%r12, %r8
	xorq	%r13, %r8
	addq	%rax, %rdi
	addq	%rbx, %r8
	movq	%r10, %r13
	movq	%r10, -48(%rsp)                 # 8-byte Spill
	movq	%r10, %rax
	rolq	$45, %rax
	movq	%r10, %rbx
	rolq	$3, %rbx
	addq	%rdi, %rdx
	addq	%rdi, %r8
	xorq	%rax, %rbx
	movq	%r10, %rax
	shrq	$6, %rax
	xorq	%rbx, %rax
	movq	-96(%rsp), %rsi                 # 8-byte Reload
	addq	40(%rsp), %rsi                  # 8-byte Folded Reload
	addq	%rax, %rsi
	movq	%rsi, -96(%rsp)                 # 8-byte Spill
	leaq	K512(%rip), %rax
	movq	232(%rax,%r9,8), %rax
	addq	%rsi, %rax
	addq	%r11, %rax
	movq	%rdx, %rdi
	andq	%r15, %rdi
	addq	%rdi, %rax
	movq	%rdx, %rdi
	rolq	$50, %rdi
	movq	%rdx, %r11
	rolq	$46, %r11
	xorq	%rdi, %r11
	movq	%rdx, %rdi
	notq	%rdi
	andq	%rcx, %rdi
	addq	%rdi, %rax
	movq	%rdx, %rdi
	rolq	$23, %rdi
	xorq	%r11, %rdi
	movq	%r8, %r11
	rolq	$36, %r11
	movq	%r8, %rbx
	rolq	$30, %rbx
	xorq	%r11, %rbx
	movq	%r8, %r13
	rolq	$25, %r13
	xorq	%rbx, %r13
	addq	%rdi, %rax
	movq	%r12, %rdi
	andq	%r14, %rdi
	movq	%r12, %r9
	xorq	%r14, %r9
	movq	-120(%rsp), %rsi                # 8-byte Reload
	movq	%rsi, %rbx
	rolq	$45, %rbx
	andq	%r8, %r9
	xorq	%rdi, %r9
	movq	%rsi, %rdi
	rolq	$3, %rdi
	addq	%r13, %r9
	leaq	K512(%rip), %r13
	xorq	%rbx, %rdi
	addq	%rax, %rbp
	addq	%rax, %r9
	movq	%rsi, %rax
	shrq	$6, %rax
	xorq	%rdi, %rax
	movq	-40(%rsp), %r11                 # 8-byte Reload
	movq	-72(%rsp), %r10                 # 8-byte Reload
	addq	%r10, %r11
	addq	%rax, %r11
	movq	%r11, -40(%rsp)                 # 8-byte Spill
	movq	%rbp, %rax
	rolq	$50, %rax
	movq	%rbp, %rdi
	rolq	$46, %rdi
	xorq	%rax, %rdi
	movq	%rbp, %rax
	rolq	$23, %rax
	xorq	%rdi, %rax
	movq	-56(%rsp), %rsi                 # 8-byte Reload
	movq	240(%r13,%rsi,8), %rdi
	addq	%r11, %rdi
	addq	%rcx, %rdi
	movq	%rbp, %rcx
	andq	%rdx, %rcx
	addq	%rcx, %rdi
	movq	%rbp, %rcx
	notq	%rcx
	movq	%r9, %rbx
	rolq	$36, %rbx
	andq	%r15, %rcx
	addq	%rcx, %rdi
	movq	%r9, %rcx
	rolq	$30, %rcx
	xorq	%rbx, %rcx
	movq	%r9, %r11
	rolq	$25, %r11
	xorq	%rcx, %r11
	movq	%r8, %rcx
	andq	%r12, %rcx
	movq	%r8, %rbx
	xorq	%r12, %rbx
	andq	%r9, %rbx
	xorq	%rcx, %rbx
	addq	%rax, %rdi
	addq	%r11, %rbx
	movq	-96(%rsp), %r11                 # 8-byte Reload
	movq	%r11, %rax
	rolq	$45, %rax
	movq	%r11, %rcx
	rolq	$3, %rcx
	addq	%rdi, %r14
	addq	%rdi, %rbx
	xorq	%rax, %rcx
	movq	%r11, %rax
	shrq	$6, %rax
	xorq	%rcx, %rax
	movq	184(%rsp), %r13                 # 8-byte Reload
	addq	-128(%rsp), %r13                # 8-byte Folded Reload
	addq	%rax, %r13
	leaq	K512(%rip), %rax
	movq	248(%rax,%rsi,8), %rax
	addq	%r13, %rax
	addq	%r15, %rax
	movq	%r14, %rcx
	andq	%rbp, %rcx
	addq	%rcx, %rax
	movq	%r14, %rcx
	rolq	$50, %rcx
	movq	%r14, %rdi
	rolq	$46, %rdi
	xorq	%rcx, %rdi
	movq	%r14, %rcx
	notq	%rcx
	movq	%rdx, -88(%rsp)                 # 8-byte Spill
	andq	%rdx, %rcx
	addq	%rcx, %rax
	movq	%r14, %rcx
	rolq	$23, %rcx
	xorq	%rdi, %rcx
	movq	%rbx, %rdi
	rolq	$36, %rdi
	movq	%rbx, %r11
	rolq	$30, %r11
	xorq	%rdi, %r11
	movq	%rbx, %rdi
	rolq	$25, %rdi
	xorq	%r11, %rdi
	addq	%rcx, %rax
	movq	%r9, %rcx
	andq	%r8, %rcx
	movq	%r9, -104(%rsp)                 # 8-byte Spill
	movq	%r9, %r15
	movq	%r12, %r9
	xorq	%r8, %r15
	movq	%rbx, -64(%rsp)                 # 8-byte Spill
	andq	%rbx, %r15
	movq	%r15, %rbx
	xorq	%rcx, %rbx
	addq	%rdi, %rbx
	addq	%rax, %r9
	addq	%rax, %rbx
	movq	%r10, -16(%rsp)                 # 8-byte Spill
	movq	-128(%rsp), %rax                # 8-byte Reload
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	-80(%rsp), %rax                 # 8-byte Reload
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	movq	-112(%rsp), %rax                # 8-byte Reload
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	-48(%rsp), %rax                 # 8-byte Reload
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	-120(%rsp), %rax                # 8-byte Reload
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-96(%rsp), %rax                 # 8-byte Reload
	movq	%rax, -120(%rsp)                # 8-byte Spill
	addq	$16, %rsi
	movq	-40(%rsp), %r15                 # 8-byte Reload
	movq	%r13, -96(%rsp)                 # 8-byte Spill
	movq	%rsi, %rdi
	cmpq	$64, %rsi
	jb	.LBB96_3
# %bb.4:                                #   in Loop: Header=BB96_2 Depth=1
	movq	152(%rsp), %r15                 # 8-byte Reload
	addq	%rbx, %r15
	movq	144(%rsp), %rbx                 # 8-byte Reload
	addq	-64(%rsp), %rbx                 # 8-byte Folded Reload
	movq	136(%rsp), %r10                 # 8-byte Reload
	addq	-104(%rsp), %r10                # 8-byte Folded Reload
	movq	128(%rsp), %rdi                 # 8-byte Reload
	addq	%r8, %rdi
	movq	120(%rsp), %r13                 # 8-byte Reload
	addq	%r9, %r13
	movq	112(%rsp), %rax                 # 8-byte Reload
	addq	%r14, %rax
	movq	%rax, %r14
	movq	104(%rsp), %r8                  # 8-byte Reload
	addq	%rbp, %r8
	movq	96(%rsp), %r9                   # 8-byte Reload
	addq	-88(%rsp), %r9                  # 8-byte Folded Reload
	movq	160(%rsp), %rsi                 # 8-byte Reload
	subq	$-128, %rsi
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%r15, (%rax)
	movq	%rbx, 8(%rax)
	movq	%r10, 16(%rax)
	movq	%rdi, 24(%rax)
	movq	%r13, 32(%rax)
	movq	%r14, 40(%rax)
	movq	%r8, 48(%rax)
	movq	%r9, 56(%rax)
	movq	168(%rsp), %rdx                 # 8-byte Reload
	decq	%rdx
	jne	.LBB96_2
.LBB96_5:
	addq	$192, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end96:
	.size	sha512_block_data_order, .Lfunc_end96-sha512_block_data_order
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
# %bb.0:
	pushq	%rbx
	subq	$224, %rsp
	movabsq	$7640891576956012808, %rax      # imm = 0x6A09E667F3BCC908
	movq	%rax, (%rsp)
	movabsq	$-4942790177534073029, %rax     # imm = 0xBB67AE8584CAA73B
	movq	%rax, 8(%rsp)
	movabsq	$4354685564936845355, %rax      # imm = 0x3C6EF372FE94F82B
	movq	%rax, 16(%rsp)
	movabsq	$-6534734903238641935, %rax     # imm = 0xA54FF53A5F1D36F1
	movq	%rax, 24(%rsp)
	movabsq	$5840696475078001361, %rax      # imm = 0x510E527FADE682D1
	movq	%rax, 32(%rsp)
	movabsq	$-7276294671716946913, %rax     # imm = 0x9B05688C2B3E6C1F
	movq	%rax, 40(%rsp)
	movabsq	$2270897969802886507, %rax      # imm = 0x1F83D9ABFB41BD6B
	movq	%rax, 48(%rsp)
	movabsq	$6620516959819538809, %rax      # imm = 0x5BE0CD19137E2179
	movq	%rax, 56(%rsp)
	movabsq	$274877906944, %rax             # imm = 0x4000000000
	movq	%rax, 208(%rsp)
	movq	$0, 72(%rsp)
	movq	$2048, 64(%rsp)                 # imm = 0x800
	leaq	message(%rip), %rsi
	movq	%rsp, %rbx
	movl	$2, %edx
	movq	%rbx, %rdi
	callq	sha512_block_data_order
	movl	212(%rsp), %esi
	leaq	out(%rip), %rdi
	movq	%rbx, %rdx
	callq	sha512_final_impl
	xorps	%xmm0, %xmm0
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	movq	$0, 208(%rsp)
	#APP
	#NO_APP
	xorl	%eax, %eax
	addq	$224, %rsp
	popq	%rbx
	retq
.Lfunc_end97:
	.size	main, .Lfunc_end97-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"0"
	.size	.L.str, 2

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"src/crypto/err/err.c"
	.size	.L.str.1, 21

	.type	.L__PRETTY_FUNCTION__.ERR_remove_thread_state,@object # @__PRETTY_FUNCTION__.ERR_remove_thread_state
.L__PRETTY_FUNCTION__.ERR_remove_thread_state:
	.asciz	"void ERR_remove_thread_state(const CRYPTO_THREADID *)"
	.size	.L__PRETTY_FUNCTION__.ERR_remove_thread_state, 54

	.type	global_next_library,@object     # @global_next_library
	.data
	.p2align	2, 0x0
global_next_library:
	.long	34                              # 0x22
	.size	global_next_library, 4

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"unknown library"
	.size	.L.str.2, 16

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"OPENSSL_internal"
	.size	.L.str.3, 17

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"unknown error"
	.size	.L.str.4, 14

	.type	ERR_error_string.buf,@object    # @ERR_error_string.buf
	.local	ERR_error_string.buf
	.comm	ERR_error_string.buf,120,16
	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"lib(%u)"
	.size	.L.str.5, 8

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"reason(%u)"
	.size	.L.str.6, 11

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"error:%08x:%s:OPENSSL_internal:%s"
	.size	.L.str.7, 34

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%lu:%s:%s:%d:%s\n"
	.size	.L.str.8, 17

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.zero	1
	.size	.L.str.9, 1

	.type	.L__PRETTY_FUNCTION__.ERR_set_error_data,@object # @__PRETTY_FUNCTION__.ERR_set_error_data
.L__PRETTY_FUNCTION__.ERR_set_error_data:
	.asciz	"void ERR_set_error_data(char *, int)"
	.size	.L__PRETTY_FUNCTION__.ERR_set_error_data, 37

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"num_errors < ERR_NUM_ERRORS"
	.size	.L.str.10, 28

	.type	.L__PRETTY_FUNCTION__.ERR_save_state,@object # @__PRETTY_FUNCTION__.ERR_save_state
.L__PRETTY_FUNCTION__.ERR_save_state:
	.asciz	"ERR_SAVE_STATE *ERR_save_state(void)"
	.size	.L__PRETTY_FUNCTION__.ERR_save_state, 37

	.type	kOpenSSLReasonValues,@object    # @kOpenSSLReasonValues
	.section	.rodata,"a",@progbits
	.globl	kOpenSSLReasonValues
	.p2align	4, 0x0
kOpenSSLReasonValues:
	.long	204605573                       # 0xc320885
	.long	204638367                       # 0xc32889f
	.long	204671150                       # 0xc3308ae
	.long	204703934                       # 0xc3388be
	.long	204736717                       # 0xc3408cd
	.long	204769510                       # 0xc3488e6
	.long	204802290                       # 0xc3508f2
	.long	204835087                       # 0xc35890f
	.long	204867887                       # 0xc36092f
	.long	204900669                       # 0xc36893d
	.long	204933453                       # 0xc37094d
	.long	204966234                       # 0xc37895a
	.long	204999018                       # 0xc38096a
	.long	205031797                       # 0xc388975
	.long	205064587                       # 0xc39098b
	.long	205097370                       # 0xc39899a
	.long	205130158                       # 0xc3a09ae
	.long	205162642                       # 0xc3a8892
	.long	205193463                       # 0xc3b00f7
	.long	205228321                       # 0xc3b8921
	.long	271714450                       # 0x10320892
	.long	271750721                       # 0x10329641
	.long	271783501                       # 0x1033164d
	.long	271816294                       # 0x10339666
	.long	271849081                       # 0x10341679
	.long	271880083                       # 0x10348f93
	.long	271912140                       # 0x10350ccc
	.long	271947404                       # 0x1035968c
	.long	271980214                       # 0x103616b6
	.long	272013001                       # 0x103696c9
	.long	272045800                       # 0x103716e8
	.long	272078593                       # 0x10379701
	.long	272111382                       # 0x10381716
	.long	272144180                       # 0x10389734
	.long	272176963                       # 0x10391743
	.long	272209759                       # 0x1039975f
	.long	272242554                       # 0x103a177a
	.long	272275337                       # 0x103a9789
	.long	272308133                       # 0x103b17a5
	.long	272340928                       # 0x103b97c0
	.long	272373734                       # 0x103c17e6
	.long	272400631                       # 0x103c80f7
	.long	272439287                       # 0x103d17f7
	.long	272472075                       # 0x103d980b
	.long	272504874                       # 0x103e182a
	.long	272537657                       # 0x103e9839
	.long	272570448                       # 0x103f1850
	.long	272603235                       # 0x103f9863
	.long	272632976                       # 0x10400c90
	.long	272668790                       # 0x10409876
	.long	272701588                       # 0x10411894
	.long	272734375                       # 0x104198a7
	.long	272767169                       # 0x104218c1
	.long	272799953                       # 0x104298d1
	.long	272832741                       # 0x104318e5
	.long	272865531                       # 0x104398fb
	.long	272898323                       # 0x10441913
	.long	272931112                       # 0x10449928
	.long	272963900                       # 0x1045193c
	.long	272996686                       # 0x1045994e
	.long	273024565                       # 0x10460635
	.long	273058202                       # 0x1046899a
	.long	273095011                       # 0x10471963
	.long	273127802                       # 0x1047997a
	.long	273160591                       # 0x1048198f
	.long	273193373                       # 0x1048999d
	.long	273223391                       # 0x10490edf
	.long	273258455                       # 0x104997d7
	.long	273290913                       # 0x104a16a1
	.long	338824307                       # 0x14320c73
	.long	338857089                       # 0x14328c81
	.long	338889872                       # 0x14330c90
	.long	338922658                       # 0x14338ca2
	.long	338952377                       # 0x143400b9
	.long	338985207                       # 0x143480f7
	.long	405930128                       # 0x18320090
	.long	405966825                       # 0x18328fe9
	.long	405995705                       # 0x183300b9
	.long	406032383                       # 0x18338fff
	.long	406065171                       # 0x18341013
	.long	406094071                       # 0x183480f7
	.long	406130738                       # 0x18351032
	.long	406163530                       # 0x1835904a
	.long	406196319                       # 0x1836105f
	.long	406229107                       # 0x18369073
	.long	406261931                       # 0x183710ab
	.long	406294721                       # 0x183790c1
	.long	406327509                       # 0x183810d5
	.long	406360293                       # 0x183890e5
	.long	406391488                       # 0x18390ac0
	.long	406425845                       # 0x183990f5
	.long	406458651                       # 0x183a111b
	.long	406491457                       # 0x183a9141
	.long	406523115                       # 0x183b0ceb
	.long	406557072                       # 0x183b9190
	.long	406589858                       # 0x183c11a2
	.long	406622637                       # 0x183c91ad
	.long	406655421                       # 0x183d11bd
	.long	406688206                       # 0x183d91ce
	.long	406720991                       # 0x183e11df
	.long	406753777                       # 0x183e91f1
	.long	406786586                       # 0x183f121a
	.long	406819379                       # 0x183f9233
	.long	406852171                       # 0x1840124b
	.long	406882061                       # 0x1840870d
	.long	406917476                       # 0x18411164
	.long	406950191                       # 0x1841912f
	.long	406982990                       # 0x1842114e
	.long	407014616                       # 0x18428cd8
	.long	407048458                       # 0x1843110a
	.long	407081334                       # 0x18439176
	.long	407113768                       # 0x18441028
	.long	407146647                       # 0x18449097
	.long	540152453                       # 0x20321285
	.long	540185202                       # 0x20329272
	.long	607261329                       # 0x24321291
	.long	607291872                       # 0x243289e0
	.long	607326883                       # 0x243312a3
	.long	607359664                       # 0x243392b0
	.long	607392445                       # 0x243412bd
	.long	607425231                       # 0x243492cf
	.long	607458014                       # 0x243512de
	.long	607490811                       # 0x243592fb
	.long	607523592                       # 0x24361308
	.long	607556374                       # 0x24369316
	.long	607589156                       # 0x24371324
	.long	607621938                       # 0x24379332
	.long	607654715                       # 0x2438133b
	.long	607687496                       # 0x24389348
	.long	607720283                       # 0x2439135b
	.long	674368704                       # 0x28320cc0
	.long	674401515                       # 0x28328ceb
	.long	674434192                       # 0x28330c90
	.long	674467070                       # 0x28338cfe
	.long	674499788                       # 0x28340ccc
	.long	674529465                       # 0x283480b9
	.long	674562295                       # 0x283500f7
	.long	674598104                       # 0x28358cd8
	.long	674630042                       # 0x2836099a
	.long	741487328                       # 0x2c3232e0
	.long	741512050                       # 0x2c329372
	.long	741552878                       # 0x2c3332ee
	.long	741585664                       # 0x2c33b300
	.long	741618452                       # 0x2c343314
	.long	741651238                       # 0x2c34b326
	.long	741684033                       # 0x2c353341
	.long	741716819                       # 0x2c35b353
	.long	741749635                       # 0x2c363383
	.long	741770042                       # 0x2c36833a
	.long	741815184                       # 0x2c373390
	.long	741847996                       # 0x2c37b3bc
	.long	741880826                       # 0x2c3833fa
	.long	741913617                       # 0x2c38b411
	.long	741946415                       # 0x2c39342f
	.long	741979199                       # 0x2c39b43f
	.long	742011985                       # 0x2c3a3451
	.long	742044773                       # 0x2c3ab465
	.long	742077558                       # 0x2c3b3476
	.long	742110357                       # 0x2c3bb495
	.long	742134660                       # 0x2c3c1384
	.long	742167450                       # 0x2c3c939a
	.long	742208730                       # 0x2c3d34da
	.long	742233011                       # 0x2c3d93b3
	.long	742274308                       # 0x2c3e3504
	.long	742307090                       # 0x2c3eb512
	.long	742339882                       # 0x2c3f352a
	.long	742372674                       # 0x2c3fb542
	.long	742405484                       # 0x2c40356c
	.long	742429317                       # 0x2c409285
	.long	742471037                       # 0x2c41357d
	.long	742503824                       # 0x2c41b590
	.long	742527563                       # 0x2c42124b
	.long	742569377                       # 0x2c42b5a1
	.long	742590317                       # 0x2c43076d
	.long	742634631                       # 0x2c43b487
	.long	742667215                       # 0x2c4433cf
	.long	742700367                       # 0x2c44b54f
	.long	742732646                       # 0x2c453366
	.long	742765474                       # 0x2c45b3a2
	.long	742798367                       # 0x2c46341f
	.long	742831273                       # 0x2c46b4a9
	.long	742864062                       # 0x2c4734be
	.long	742896887                       # 0x2c47b4f7
	.long	742929377                       # 0x2c4833e1
	.long	808583168                       # 0x30320000
	.long	808615957                       # 0x30328015
	.long	808648735                       # 0x3033001f
	.long	808681528                       # 0x30338038
	.long	808714327                       # 0x30340057
	.long	808747121                       # 0x30348071
	.long	808779896                       # 0x30350078
	.long	808812688                       # 0x30358090
	.long	808845473                       # 0x303600a1
	.long	808878265                       # 0x303680b9
	.long	808911046                       # 0x303700c6
	.long	808943829                       # 0x303780d5
	.long	808976631                       # 0x303800f7
	.long	809009412                       # 0x30388104
	.long	809042199                       # 0x30390117
	.long	809074994                       # 0x30398132
	.long	809107783                       # 0x303a0147
	.long	809140571                       # 0x303a815b
	.long	809173359                       # 0x303b016f
	.long	809206144                       # 0x303b8180
	.long	809238937                       # 0x303c0199
	.long	809271734                       # 0x303c81b6
	.long	809304516                       # 0x303d01c4
	.long	809337304                       # 0x303d81d8
	.long	809370088                       # 0x303e01e8
	.long	809402881                       # 0x303e8201
	.long	809435665                       # 0x303f0211
	.long	809468452                       # 0x303f8224
	.long	809501235                       # 0x30400233
	.long	809534015                       # 0x3040823f
	.long	809566804                       # 0x30410254
	.long	809599588                       # 0x30418264
	.long	809632379                       # 0x3042027b
	.long	809665160                       # 0x30428288
	.long	809697947                       # 0x3043029b
	.long	809730730                       # 0x304382aa
	.long	809763519                       # 0x304402bf
	.long	809796320                       # 0x304482e0
	.long	809829107                       # 0x304502f3
	.long	809861894                       # 0x30458306
	.long	809894687                       # 0x3046031f
	.long	809927482                       # 0x3046833a
	.long	809960306                       # 0x30470372
	.long	809993092                       # 0x30478384
	.long	810025890                       # 0x304803a2
	.long	810058675                       # 0x304883b3
	.long	810091458                       # 0x304903c2
	.long	810124250                       # 0x304983da
	.long	810157036                       # 0x304a03ec
	.long	810189824                       # 0x304a8400
	.long	810222616                       # 0x304b0418
	.long	810255403                       # 0x304b842b
	.long	810288182                       # 0x304c0436
	.long	810320967                       # 0x304c8447
	.long	810353747                       # 0x304d0453
	.long	810386537                       # 0x304d8469
	.long	810419319                       # 0x304e0477
	.long	810452109                       # 0x304e848d
	.long	810484895                       # 0x304f049f
	.long	810517681                       # 0x304f84b1
	.long	810550484                       # 0x305004d4
	.long	810583271                       # 0x305084e7
	.long	810616056                       # 0x305104f8
	.long	810648840                       # 0x30518508
	.long	810681632                       # 0x30520520
	.long	810714421                       # 0x30528535
	.long	810747213                       # 0x3053054d
	.long	810780001                       # 0x30538561
	.long	810812793                       # 0x30540579
	.long	810845586                       # 0x30548592
	.long	810878379                       # 0x305505ab
	.long	810911176                       # 0x305585c8
	.long	810943955                       # 0x305605d3
	.long	810976747                       # 0x305685eb
	.long	811009531                       # 0x305705fb
	.long	811042316                       # 0x3057860c
	.long	811075103                       # 0x3058061f
	.long	811107893                       # 0x30588635
	.long	811140670                       # 0x3059063e
	.long	811173459                       # 0x30598653
	.long	811206246                       # 0x305a0666
	.long	811239029                       # 0x305a8675
	.long	811271829                       # 0x305b0695
	.long	811304612                       # 0x305b86a4
	.long	811337413                       # 0x305c06c5
	.long	811370209                       # 0x305c86e1
	.long	811402989                       # 0x305d06ed
	.long	811435789                       # 0x305d870d
	.long	811468585                       # 0x305e0729
	.long	811501389                       # 0x305e874d
	.long	811534179                       # 0x305f0763
	.long	811566957                       # 0x305f876d
	.long	811599044                       # 0x306004c4
	.long	811630666                       # 0x3060804a
	.long	811664215                       # 0x30610357
	.long	811697978                       # 0x3061873a
	.long	811729810                       # 0x30620392
	.long	875695024                       # 0x34320bb0
	.long	875727812                       # 0x34328bc4
	.long	875760609                       # 0x34330be1
	.long	875793396                       # 0x34338bf4
	.long	875826179                       # 0x34340c03
	.long	875859037                       # 0x34348c5d
	.long	875891777                       # 0x34350c41
	.long	875924512                       # 0x34358c20
	.long	1009909904                      # 0x3c320090
	.long	1009945896                      # 0x3c328d28
	.long	1009978689                      # 0x3c330d41
	.long	1010011484                      # 0x3c338d5c
	.long	1010044281                      # 0x3c340d79
	.long	1010077091                      # 0x3c348da3
	.long	1010109886                      # 0x3c350dbe
	.long	1010142692                      # 0x3c358de4
	.long	1010175485                      # 0x3c360dfd
	.long	1010208277                      # 0x3c368e15
	.long	1010241062                      # 0x3c370e26
	.long	1010273844                      # 0x3c378e34
	.long	1010306625                      # 0x3c380e41
	.long	1010339413                      # 0x3c388e55
	.long	1010371819                      # 0x3c390ceb
	.long	1010404984                      # 0x3c398e78
	.long	1010437772                      # 0x3c3a0e8c
	.long	1010469210                      # 0x3c3a895a
	.long	1010503324                      # 0x3c3b0e9c
	.long	1010536119                      # 0x3c3b8eb7
	.long	1010568905                      # 0x3c3c0ec9
	.long	1010601724                      # 0x3c3c8efc
	.long	1010634502                      # 0x3c3d0f06
	.long	1010667290                      # 0x3c3d8f1a
	.long	1010700072                      # 0x3c3e0f28
	.long	1010732877                      # 0x3c3e8f4d
	.long	1010765076                      # 0x3c3f0d14
	.long	1010798390                      # 0x3c3f8f36
	.long	1010827449                      # 0x3c4000b9
	.long	1010860279                      # 0x3c4080f7
	.long	1010896276                      # 0x3c410d94
	.long	1010929107                      # 0x3c418dd3
	.long	1010962143                      # 0x3c420edf
	.long	1010994793                      # 0x3c428e69
	.long	1077025327                      # 0x40321a2f
	.long	1077058117                      # 0x40329a45
	.long	1077090931                      # 0x40331a73
	.long	1077123709                      # 0x40339a7d
	.long	1077156500                      # 0x40341a94
	.long	1077189298                      # 0x40349ab2
	.long	1077222082                      # 0x40351ac2
	.long	1077254868                      # 0x40359ad4
	.long	1077287649                      # 0x40361ae1
	.long	1077320429                      # 0x40369aed
	.long	1077353218                      # 0x40371b02
	.long	1077386004                      # 0x40379b14
	.long	1077418783                      # 0x40381b1f
	.long	1077451569                      # 0x40389b31
	.long	1077481363                      # 0x40390f93
	.long	1077517121                      # 0x40399b41
	.long	1077549908                      # 0x403a1b54
	.long	1077582709                      # 0x403a9b75
	.long	1077615494                      # 0x403b1b86
	.long	1077648278                      # 0x403b9b96
	.long	1077674097                      # 0x403c0071
	.long	1077706896                      # 0x403c8090
	.long	1077746679                      # 0x403d1bf7
	.long	1077779469                      # 0x403d9c0d
	.long	1077812252                      # 0x403e1c1c
	.long	1077845076                      # 0x403e9c54
	.long	1077877870                      # 0x403f1c6e
	.long	1077910678                      # 0x403f9c96
	.long	1077943467                      # 0x40401cab
	.long	1077976255                      # 0x40409cbf
	.long	1078009082                      # 0x40411cfa
	.long	1078041877                      # 0x40419d15
	.long	1078074670                      # 0x40421d2e
	.long	1078107457                      # 0x40429d41
	.long	1078140245                      # 0x40431d55
	.long	1078173059                      # 0x40439d83
	.long	1078205850                      # 0x40441d9a
	.long	1078231225                      # 0x404480b9
	.long	1078271407                      # 0x40451daf
	.long	1078304193                      # 0x40459dc1
	.long	1078336997                      # 0x40461de5
	.long	1078369797                      # 0x40469e05
	.long	1078402579                      # 0x40471e13
	.long	1078435386                      # 0x40479e3a
	.long	1078468267                      # 0x40481eab
	.long	1078501221                      # 0x40489f65
	.long	1078534012                      # 0x40491f7c
	.long	1078566806                      # 0x40499f96
	.long	1078599597                      # 0x404a1fad
	.long	1078632395                      # 0x404a9fcb
	.long	1078665187                      # 0x404b1fe3
	.long	1078698000                      # 0x404ba010
	.long	1078730790                      # 0x404c2026
	.long	1078763576                      # 0x404ca038
	.long	1078796377                      # 0x404d2059
	.long	1078829202                      # 0x404da092
	.long	1078861990                      # 0x404e20a6
	.long	1078894771                      # 0x404ea0b3
	.long	1078927693                      # 0x404f214d
	.long	1078960579                      # 0x404fa1c3
	.long	1078993458                      # 0x40502232
	.long	1079026246                      # 0x4050a246
	.long	1079059065                      # 0x40512279
	.long	1079124617                      # 0x40522289
	.long	1079157421                      # 0x4052a2ad
	.long	1079190213                      # 0x405322c5
	.long	1079223000                      # 0x4053a2d8
	.long	1079255789                      # 0x405422ed
	.long	1079288592                      # 0x4054a310
	.long	1079321403                      # 0x4055233b
	.long	1079354232                      # 0x4055a378
	.long	1079387037                      # 0x4056239d
	.long	1079419830                      # 0x4056a3b6
	.long	1079452622                      # 0x405723ce
	.long	1079485409                      # 0x4057a3e1
	.long	1079518198                      # 0x405823f6
	.long	1079551005                      # 0x4058a41d
	.long	1079583820                      # 0x4059244c
	.long	1079616633                      # 0x4059a479
	.long	1079649421                      # 0x405a248d
	.long	1079682205                      # 0x405aa49d
	.long	1079714997                      # 0x405b24b5
	.long	1079747782                      # 0x405ba4c6
	.long	1079780569                      # 0x405c24d9
	.long	1079813400                      # 0x405ca518
	.long	1079846181                      # 0x405d2525
	.long	1079878986                      # 0x405da54a
	.long	1079911816                      # 0x405e2588
	.long	1079937790                      # 0x405e8afe
	.long	1079977385                      # 0x405f25a9
	.long	1080010166                      # 0x405fa5b6
	.long	1080042948                      # 0x406025c4
	.long	1080075750                      # 0x4060a5e6
	.long	1080108615                      # 0x40612647
	.long	1080141439                      # 0x4061a67f
	.long	1080174230                      # 0x40622696
	.long	1080207015                      # 0x4062a6a7
	.long	1080239860                      # 0x406326f4
	.long	1080272649                      # 0x4063a709
	.long	1080305440                      # 0x40642720
	.long	1080338252                      # 0x4064a74c
	.long	1080371047                      # 0x40652767
	.long	1080403838                      # 0x4065a77e
	.long	1080436630                      # 0x40662796
	.long	1080469440                      # 0x4066a7c0
	.long	1080502251                      # 0x406727eb
	.long	1080535088                      # 0x4067a830
	.long	1080567928                      # 0x40682878
	.long	1080600729                      # 0x4068a899
	.long	1080633547                      # 0x406928cb
	.long	1080666361                      # 0x4069a8f9
	.long	1080699162                      # 0x406a291a
	.long	1080731962                      # 0x406aa93a
	.long	1080765122                      # 0x406b2ac2
	.long	1080797925                      # 0x406baae5
	.long	1080830715                      # 0x406c2afb
	.long	1080864261                      # 0x406cae05
	.long	1080897076                      # 0x406d2e34
	.long	1080929884                      # 0x406dae5c
	.long	1080962698                      # 0x406e2e8a
	.long	1080995543                      # 0x406eaed7
	.long	1081028400                      # 0x406f2f30
	.long	1081061224                      # 0x406faf68
	.long	1081094011                      # 0x40702f7b
	.long	1081126808                      # 0x4070af98
	.long	1081149517                      # 0x4071084d
	.long	1081192362                      # 0x4071afaa
	.long	1081225149                      # 0x40722fbd
	.long	1081257971                      # 0x4072aff3
	.long	1081290763                      # 0x4073300b
	.long	1081316764                      # 0x4073959c
	.long	1081356319                      # 0x4074301f
	.long	1081389113                      # 0x4074b039
	.long	1081421898                      # 0x4075304a
	.long	1081454686                      # 0x4075b05e
	.long	1081487468                      # 0x4076306c
	.long	1081512776                      # 0x40769348
	.long	1081553041                      # 0x40773091
	.long	1081585873                      # 0x4077b0d1
	.long	1081618668                      # 0x407830ec
	.long	1081651493                      # 0x4078b125
	.long	1081684284                      # 0x4079313c
	.long	1081717074                      # 0x4079b152
	.long	1081749886                      # 0x407a317e
	.long	1081782673                      # 0x407ab191
	.long	1081815462                      # 0x407b31a6
	.long	1081848248                      # 0x407bb1b8
	.long	1081881065                      # 0x407c31e9
	.long	1081913842                      # 0x407cb1f2
	.long	1081944244                      # 0x407d28b4
	.long	1081975275                      # 0x407da1eb
	.long	1082011905                      # 0x407e3101
	.long	1082041389                      # 0x407ea42d
	.long	1082072615                      # 0x407f1e27
	.long	1082105850                      # 0x407f9ffa
	.long	1082138973                      # 0x4080215d
	.long	1082170959                      # 0x40809e4f
	.long	1082204827                      # 0x4081229b
	.long	1082237185                      # 0x4081a101
	.long	1082273397                      # 0x40822e75
	.long	1082301346                      # 0x40829ba2
	.long	1082336264                      # 0x40832408
	.long	1082369841                      # 0x4083a731
	.long	1082400355                      # 0x40841e63
	.long	1082434661                      # 0x4084a465
	.long	1082467562                      # 0x408524ea
	.long	1082500622                      # 0x4085a60e
	.long	1082533226                      # 0x4086256a
	.long	1082565125                      # 0x4086a205
	.long	1082601147                      # 0x40872ebb
	.long	1082631772                      # 0x4087a65c
	.long	1082661856                      # 0x40881be0
	.long	1082697795                      # 0x4088a843
	.long	1082727471                      # 0x40891c2f
	.long	1082760124                      # 0x40899bbc
	.long	1082796851                      # 0x408a2b33
	.long	1082825140                      # 0x408a99b4
	.long	1082864077                      # 0x408b31cd
	.long	1082896197                      # 0x408baf45
	.long	1082926330                      # 0x408c24fa
	.long	1082956268                      # 0x408c99ec
	.long	1082990411                      # 0x408d1f4b
	.long	1083022997                      # 0x408d9e95
	.long	1083056251                      # 0x408e207b
	.long	1083089752                      # 0x408ea358
	.long	1083123799                      # 0x408f2857
	.long	1083156010                      # 0x408fa62a
	.long	1083189260                      # 0x4090280c
	.long	1083221308                      # 0x4090a53c
	.long	1083255579                      # 0x40912b1b
	.long	1083283986                      # 0x40919a12
	.long	1083317372                      # 0x40921c7c
	.long	1083354870                      # 0x4092aef6
	.long	1083387862                      # 0x40932fd6
	.long	1083417110                      # 0x4093a216
	.long	1083448951                      # 0x40941e77
	.long	1083485004                      # 0x4094ab4c
	.long	1083516600                      # 0x409526b8
	.long	1083552094                      # 0x4095b15e
	.long	1083584162                      # 0x40962ea2
	.long	1083613558                      # 0x4096a176
	.long	1083646561                      # 0x40972261
	.long	1083678922                      # 0x4097a0ca
	.long	1083710684                      # 0x40981cdc
	.long	1083745996                      # 0x4098a6cc
	.long	1083780882                      # 0x40992f12
	.long	1083810693                      # 0x4099a385
	.long	1083843358                      # 0x409a231e
	.long	1083873744                      # 0x409a99d0
	.long	1083907793                      # 0x409b1ed1
	.long	1083940604                      # 0x409b9efc
	.long	1083977907                      # 0x409c30b3
	.long	1084006180                      # 0x409c9f24
	.long	1084039474                      # 0x409d2132
	.long	1084072215                      # 0x409da117
	.long	1084104045                      # 0x409e1d6d
	.long	1084137899                      # 0x409ea1ab
	.long	1084170643                      # 0x409f2193
	.long	1084202692                      # 0x409f9ec4
	.long	1084236243                      # 0x40a021d3
	.long	1084268772                      # 0x40a0a0e4
	.long	1106520557                      # 0x41f429ed
	.long	1106848383                      # 0x41f92a7f
	.long	1107175794                      # 0x41fe2972
	.long	1107209256                      # 0x41feac28
	.long	1107242326                      # 0x41ff2d56
	.long	1107503622                      # 0x42032a06
	.long	1107831336                      # 0x42082a28
	.long	1107864164                      # 0x4208aa64
	.long	1107896662                      # 0x42092956
	.long	1107929758                      # 0x4209aa9e
	.long	1107962285                      # 0x420a29ad
	.long	1107995021                      # 0x420aa98d
	.long	1108027853                      # 0x420b29cd
	.long	1108060742                      # 0x420baa46
	.long	1108094322                      # 0x420c2d72
	.long	1108126556                      # 0x420cab5c
	.long	1108159503                      # 0x420d2c0f
	.long	1108192326                      # 0x420dac46
	.long	1108487289                      # 0x42122c79
	.long	1108815161                      # 0x42172d39
	.long	1108847803                      # 0x4217acbb
	.long	1109142749                      # 0x421c2cdd
	.long	1109339288                      # 0x421f2c98
	.long	1109470698                      # 0x42212dea
	.long	1109798172                      # 0x42262d1c
	.long	1110126024                      # 0x422b2dc8
	.long	1110158314                      # 0x422babea
	.long	1110191530                      # 0x422c2daa
	.long	1110223773                      # 0x422cab9d
	.long	1110256502                      # 0x422d2b76
	.long	1110289801                      # 0x422dad89
	.long	1110322121                      # 0x422e2bc9
	.long	1110453496                      # 0x42302cf8
	.long	1110486112                      # 0x4230ac60
	.long	1144129400                      # 0x44320778
	.long	1144162183                      # 0x44328787
	.long	1144194963                      # 0x44330793
	.long	1144227745                      # 0x443387a1
	.long	1144260532                      # 0x443407b4
	.long	1144293317                      # 0x443487c5
	.long	1144326092                      # 0x443507cc
	.long	1144358870                      # 0x443587d6
	.long	1144391657                      # 0x443607e9
	.long	1144424447                      # 0x443687ff
	.long	1144457233                      # 0x44370811
	.long	1144490014                      # 0x4437881e
	.long	1144522797                      # 0x4438082d
	.long	1144555573                      # 0x44388835
	.long	1144588365                      # 0x4439084d
	.long	1144621147                      # 0x4439885b
	.long	1144653934                      # 0x443a086e
	.long	1211241330                      # 0x48321372
	.long	1211274116                      # 0x48329384
	.long	1211306906                      # 0x4833139a
	.long	1211339699                      # 0x483393b3
	.long	1278350320                      # 0x4c3213f0
	.long	1278383104                      # 0x4c329400
	.long	1278415891                      # 0x4c331413
	.long	1278448691                      # 0x4c339433
	.long	1278476473                      # 0x4c3400b9
	.long	1278509303                      # 0x4c3480f7
	.long	1278547007                      # 0x4c35143f
	.long	1278579789                      # 0x4c35944d
	.long	1278612585                      # 0x4c361469
	.long	1278645391                      # 0x4c36948f
	.long	1278678174                      # 0x4c37149e
	.long	1278710956                      # 0x4c3794ac
	.long	1278743745                      # 0x4c3814c1
	.long	1278776525                      # 0x4c3894cd
	.long	1278809325                      # 0x4c3914ed
	.long	1278842135                      # 0x4c399517
	.long	1278874928                      # 0x4c3a1530
	.long	1278907721                      # 0x4c3a9549
	.long	1278936629                      # 0x4c3b0635
	.long	1278973282                      # 0x4c3b9562
	.long	1279006068                      # 0x4c3c1574
	.long	1279038851                      # 0x4c3c9583
	.long	1279071644                      # 0x4c3d159c
	.long	1279102131                      # 0x4c3d8cb3
	.long	1279137289                      # 0x4c3e1609
	.long	1279169963                      # 0x4c3e95ab
	.long	1279202859                      # 0x4c3f162b
	.long	1279234888                      # 0x4c3f9348
	.long	1279268289                      # 0x4c4015c1
	.long	1279300572                      # 0x4c4093dc
	.long	1279333881                      # 0x4c4115f9
	.long	1279366268                      # 0x4c41947c
	.long	1279399397                      # 0x4c4215e5
	.long	1279431620                      # 0x4c4293c4
	.long	1345467827                      # 0x503235b3
	.long	1345500610                      # 0x5032b5c2
	.long	1345533389                      # 0x503335cd
	.long	1345566173                      # 0x5033b5dd
	.long	1345598966                      # 0x503435f6
	.long	1345631760                      # 0x5034b610
	.long	1345664542                      # 0x5035361e
	.long	1345697332                      # 0x5035b634
	.long	1345730118                      # 0x50363646
	.long	1345762908                      # 0x5036b65c
	.long	1345795701                      # 0x50373675
	.long	1345828488                      # 0x5037b688
	.long	1345861280                      # 0x503836a0
	.long	1345894065                      # 0x5038b6b1
	.long	1345926854                      # 0x503936c6
	.long	1345959642                      # 0x5039b6da
	.long	1345992442                      # 0x503a36fa
	.long	1346025232                      # 0x503ab710
	.long	1346058024                      # 0x503b3728
	.long	1346090810                      # 0x503bb73a
	.long	1346123606                      # 0x503c3756
	.long	1346156397                      # 0x503cb76d
	.long	1346189190                      # 0x503d3786
	.long	1346221980                      # 0x503db79c
	.long	1346254761                      # 0x503e37a9
	.long	1346287551                      # 0x503eb7bf
	.long	1346320337                      # 0x503f37d1
	.long	1346339763                      # 0x503f83b3
	.long	1346385892                      # 0x504037e4
	.long	1346418676                      # 0x5040b7f4
	.long	1346451470                      # 0x5041380e
	.long	1346484253                      # 0x5041b81d
	.long	1346517047                      # 0x50423837
	.long	1346549844                      # 0x5042b854
	.long	1346582628                      # 0x50433864
	.long	1346615412                      # 0x5043b874
	.long	1346648209                      # 0x50443891
	.long	1346667625                      # 0x50448469
	.long	1346713765                      # 0x504538a5
	.long	1346746563                      # 0x5045b8c3
	.long	1346779350                      # 0x504638d6
	.long	1346812140                      # 0x5046b8ec
	.long	1346844926                      # 0x504738fe
	.long	1346877715                      # 0x5047b913
	.long	1346910521                      # 0x50483939
	.long	1346943303                      # 0x5048b947
	.long	1346976090                      # 0x5049395a
	.long	1347008879                      # 0x5049b96f
	.long	1347041669                      # 0x504a3985
	.long	1347074453                      # 0x504ab995
	.long	1347107253                      # 0x504b39b5
	.long	1347140040                      # 0x504bb9c8
	.long	1347172843                      # 0x504c39eb
	.long	1347205657                      # 0x504cba19
	.long	1347238470                      # 0x504d3a46
	.long	1347271267                      # 0x504dba63
	.long	1347304062                      # 0x504e3a7e
	.long	1347336858                      # 0x504eba9a
	.long	1347369644                      # 0x504f3aac
	.long	1347402435                      # 0x504fbac3
	.long	1347435218                      # 0x50503ad2
	.long	1347454761                      # 0x50508729
	.long	1347500773                      # 0x50513ae5
	.long	1347532931                      # 0x5051b883
	.long	1347566123                      # 0x50523a2b
	.long	1479675857                      # 0x58320fd1
	.long	1748111251                      # 0x68320f93
	.long	1748143339                      # 0x68328ceb
	.long	1748176126                      # 0x68330cfe
	.long	1748209569                      # 0x68338fa1
	.long	1748242353                      # 0x68340fb1
	.long	1748271351                      # 0x683480f7
	.long	1748306330                      # 0x6835099a
	.long	1815220057                      # 0x6c320f59
	.long	1815252130                      # 0x6c328ca2
	.long	1815285604                      # 0x6c330f64
	.long	1815318397                      # 0x6c338f7d
	.long	1949436518                      # 0x74320a66
	.long	1949466809                      # 0x743280b9
	.long	1949502643                      # 0x74330cb3
	.long	2016545227                      # 0x783209cb
	.long	2016578016                      # 0x783289e0
	.long	2016610796                      # 0x783309ec
	.long	2016641168                      # 0x78338090
	.long	2016676347                      # 0x783409fb
	.long	2016709136                      # 0x78348a10
	.long	2016741935                      # 0x78350a2f
	.long	2016774737                      # 0x78358a51
	.long	2016807526                      # 0x78360a66
	.long	2016840316                      # 0x78368a7c
	.long	2016873100                      # 0x78370a8c
	.long	2016905901                      # 0x78378aad
	.long	2016938688                      # 0x78380ac0
	.long	2016971474                      # 0x78388ad2
	.long	2017004255                      # 0x78390adf
	.long	2017037054                      # 0x78398afe
	.long	2017069843                      # 0x783a0b13
	.long	2017102625                      # 0x783a8b21
	.long	2017135403                      # 0x783b0b2b
	.long	2017168191                      # 0x783b8b3f
	.long	2017200982                      # 0x783c0b56
	.long	2017233771                      # 0x783c8b6b
	.long	2017266562                      # 0x783d0b82
	.long	2017299351                      # 0x783d8b97
	.long	2017331949                      # 0x783e0aed
	.long	2017364639                      # 0x783e8a9f
	.long	2083656289                      # 0x7c321261
	.long	2150765711                      # 0x8032148f
	.long	2150793360                      # 0x80328090
	.long	2150838959                      # 0x803332af
	.long	2150858937                      # 0x803380b9
	.long	2150904510                      # 0x803432be
	.long	2150937126                      # 0x8034b226
	.long	2150969924                      # 0x80353244
	.long	2151002834                      # 0x8035b2d2
	.long	2151035526                      # 0x80363286
	.long	2151068213                      # 0x8036b235
	.long	2151101048                      # 0x80373278
	.long	2151133715                      # 0x8037b213
	.long	2151166617                      # 0x80383299
	.long	2151199317                      # 0x8038b255
	.long	2151232106                      # 0x8039326a
	.size	kOpenSSLReasonValues, 3020

	.type	kOpenSSLReasonValuesLen,@object # @kOpenSSLReasonValuesLen
	.globl	kOpenSSLReasonValuesLen
	.p2align	3, 0x0
kOpenSSLReasonValuesLen:
	.quad	755                             # 0x2f3
	.size	kOpenSSLReasonValuesLen, 8

	.type	kOpenSSLReasonStringData,@object # @kOpenSSLReasonStringData
	.globl	kOpenSSLReasonStringData
	.p2align	4, 0x0
kOpenSSLReasonStringData:
	.asciz	"ASN1_LENGTH_MISMATCH\000AUX_ERROR\000BAD_GET_ASN1_OBJECT_CALL\000BAD_OBJECT_HEADER\000BAD_TEMPLATE\000BMPSTRING_IS_WRONG_LENGTH\000BN_LIB\000BOOLEAN_IS_WRONG_LENGTH\000BUFFER_TOO_SMALL\000CONTEXT_NOT_INITIALISED\000DECODE_ERROR\000DEPTH_EXCEEDED\000DIGEST_AND_KEY_TYPE_NOT_SUPPORTED\000ENCODE_ERROR\000ERROR_GETTING_TIME\000EXPECTING_AN_ASN1_SEQUENCE\000EXPECTING_AN_INTEGER\000EXPECTING_AN_OBJECT\000EXPECTING_A_BOOLEAN\000EXPECTING_A_TIME\000EXPLICIT_LENGTH_MISMATCH\000EXPLICIT_TAG_NOT_CONSTRUCTED\000FIELD_MISSING\000FIRST_NUM_TOO_LARGE\000HEADER_TOO_LONG\000ILLEGAL_BITSTRING_FORMAT\000ILLEGAL_BOOLEAN\000ILLEGAL_CHARACTERS\000ILLEGAL_FORMAT\000ILLEGAL_HEX\000ILLEGAL_IMPLICIT_TAG\000ILLEGAL_INTEGER\000ILLEGAL_NESTED_TAGGING\000ILLEGAL_NULL\000ILLEGAL_NULL_VALUE\000ILLEGAL_OBJECT\000ILLEGAL_OPTIONAL_ANY\000ILLEGAL_OPTIONS_ON_ITEM_TEMPLATE\000ILLEGAL_TAGGED_ANY\000ILLEGAL_TIME_VALUE\000INTEGER_NOT_ASCII_FORMAT\000INTEGER_TOO_LARGE_FOR_LONG\000INVALID_BIT_STRING_BITS_LEFT\000INVALID_BIT_STRING_PADDING\000INVALID_BMPSTRING\000INVALID_DIGIT\000INVALID_INTEGER\000INVALID_MODIFIER\000INVALID_NUMBER\000INVALID_OBJECT_ENCODING\000INVALID_SEPARATOR\000INVALID_TIME_FORMAT\000INVALID_UNIVERSALSTRING\000INVALID_UTF8STRING\000LIST_ERROR\000MISSING_ASN1_EOS\000MISSING_EOC\000MISSING_SECOND_NUMBER\000MISSING_VALUE\000MSTRING_NOT_UNIVERSAL\000MSTRING_WRONG_TAG\000NESTED_ASN1_ERROR\000NESTED_ASN1_STRING\000NESTED_TOO_DEEP\000NON_HEX_CHARACTERS\000NOT_ASCII_FORMAT\000NOT_ENOUGH_DATA\000NO_MATCHING_CHOICE_TYPE\000NULL_IS_WRONG_LENGTH\000OBJECT_NOT_ASCII_FORMAT\000ODD_NUMBER_OF_CHARS\000SECOND_NUMBER_TOO_LARGE\000SEQUENCE_LENGTH_MISMATCH\000SEQUENCE_NOT_CONSTRUCTED\000SEQUENCE_OR_SET_NEEDS_CONFIG\000SHORT_LINE\000STREAMING_NOT_SUPPORTED\000STRING_TOO_LONG\000STRING_TOO_SHORT\000TAG_VALUE_TOO_HIGH\000TIME_NOT_ASCII_FORMAT\000TOO_LONG\000TYPE_NOT_CONSTRUCTED\000TYPE_NOT_PRIMITIVE\000UNEXPECTED_EOC\000UNIVERSALSTRING_IS_WRONG_LENGTH\000UNKNOWN_FORMAT\000UNKNOWN_MESSAGE_DIGEST_ALGORITHM\000UNKNOWN_SIGNATURE_ALGORITHM\000UNKNOWN_TAG\000UNSUPPORTED_ANY_DEFINED_BY_TYPE\000UNSUPPORTED_PUBLIC_KEY_TYPE\000UNSUPPORTED_TYPE\000WRONG_INTEGER_TYPE\000WRONG_PUBLIC_KEY_TYPE\000WRONG_TAG\000WRONG_TYPE\000BAD_FOPEN_MODE\000BROKEN_PIPE\000CONNECT_ERROR\000ERROR_SETTING_NBIO\000INVALID_ARGUMENT\000IN_USE\000KEEPALIVE\000NBIO_CONNECT_ERROR\000NO_HOSTNAME_SPECIFIED\000NO_PORT_SPECIFIED\000NO_SUCH_FILE\000NULL_PARAMETER\000SYS_LIB\000UNABLE_TO_CREATE_SOCKET\000UNINITIALIZED\000UNSUPPORTED_METHOD\000WRITE_TO_READ_ONLY_BIO\000ARG2_LT_ARG3\000BAD_ENCODING\000BAD_RECIPROCAL\000BIGNUM_TOO_LONG\000BITS_TOO_SMALL\000CALLED_WITH_EVEN_MODULUS\000DIV_BY_ZERO\000EXPAND_ON_STATIC_BIGNUM_DATA\000INPUT_NOT_REDUCED\000INVALID_INPUT\000INVALID_RANGE\000NEGATIVE_NUMBER\000NOT_A_SQUARE\000NOT_INITIALIZED\000NO_INVERSE\000PRIVATE_KEY_TOO_LARGE\000P_IS_NOT_PRIME\000TOO_MANY_ITERATIONS\000TOO_MANY_TEMPORARY_VARIABLES\000AES_KEY_SETUP_FAILED\000BAD_DECRYPT\000BAD_KEY_LENGTH\000CTRL_NOT_IMPLEMENTED\000CTRL_OPERATION_NOT_IMPLEMENTED\000DATA_NOT_MULTIPLE_OF_BLOCK_LENGTH\000INITIALIZATION_ERROR\000INPUT_NOT_INITIALIZED\000INVALID_AD_SIZE\000INVALID_KEY_LENGTH\000INVALID_NONCE\000INVALID_NONCE_SIZE\000INVALID_OPERATION\000IV_TOO_LARGE\000NO_CIPHER_SET\000NO_DIRECTION_SET\000OUTPUT_ALIASES_INPUT\000TAG_TOO_LARGE\000TOO_LARGE\000UNSUPPORTED_AD_SIZE\000UNSUPPORTED_INPUT_SIZE\000UNSUPPORTED_KEY_SIZE\000UNSUPPORTED_NONCE_SIZE\000UNSUPPORTED_TAG_SIZE\000WRONG_FINAL_BLOCK_LENGTH\000LIST_CANNOT_BE_NULL\000MISSING_CLOSE_SQUARE_BRACKET\000MISSING_EQUAL_SIGN\000NO_CLOSE_BRACE\000UNABLE_TO_CREATE_NEW_SECTION\000VARIABLE_EXPANSION_NOT_SUPPORTED\000VARIABLE_EXPANSION_TOO_LONG\000VARIABLE_HAS_NO_VALUE\000BAD_GENERATOR\000INVALID_PUBKEY\000MODULUS_TOO_LARGE\000NO_PRIVATE_VALUE\000UNKNOWN_HASH\000BAD_Q_VALUE\000BAD_VERSION\000INVALID_PARAMETERS\000MISSING_PARAMETERS\000NEED_NEW_SETUP_VALUES\000BIGNUM_OUT_OF_RANGE\000COORDINATES_OUT_OF_RANGE\000D2I_ECPKPARAMETERS_FAILURE\000EC_GROUP_NEW_BY_NAME_FAILURE\000GROUP2PKPARAMETERS_FAILURE\000GROUP_MISMATCH\000I2D_ECPKPARAMETERS_FAILURE\000INCOMPATIBLE_OBJECTS\000INVALID_COFACTOR\000INVALID_COMPRESSED_POINT\000INVALID_COMPRESSION_BIT\000INVALID_ENCODING\000INVALID_FIELD\000INVALID_FORM\000INVALID_GROUP_ORDER\000INVALID_PRIVATE_KEY\000INVALID_SCALAR\000MISSING_PRIVATE_KEY\000NON_NAMED_CURVE\000PKPARAMETERS2GROUP_FAILURE\000POINT_AT_INFINITY\000POINT_IS_NOT_ON_CURVE\000PUBLIC_KEY_VALIDATION_FAILED\000SLOT_FULL\000UNDEFINED_GENERATOR\000UNKNOWN_GROUP\000UNKNOWN_ORDER\000WRONG_CURVE_PARAMETERS\000WRONG_ORDER\000KDF_FAILED\000POINT_ARITHMETIC_FAILURE\000UNKNOWN_DIGEST_LENGTH\000BAD_SIGNATURE\000NOT_IMPLEMENTED\000RANDOM_NUMBER_GENERATION_FAILED\000OPERATION_NOT_SUPPORTED\000COMMAND_NOT_SUPPORTED\000DIFFERENT_KEY_TYPES\000DIFFERENT_PARAMETERS\000EMPTY_PSK\000EXPECTING_AN_EC_KEY_KEY\000EXPECTING_AN_RSA_KEY\000EXPECTING_A_DSA_KEY\000ILLEGAL_OR_UNSUPPORTED_PADDING_MODE\000INVALID_BUFFER_SIZE\000INVALID_DIGEST_LENGTH\000INVALID_DIGEST_TYPE\000INVALID_KEYBITS\000INVALID_MGF1_MD\000INVALID_PADDING_MODE\000INVALID_PEER_KEY\000INVALID_PSS_SALTLEN\000INVALID_SIGNATURE\000KEYS_NOT_SET\000MEMORY_LIMIT_EXCEEDED\000NOT_A_PRIVATE_KEY\000NOT_XOF_OR_INVALID_LENGTH\000NO_DEFAULT_DIGEST\000NO_KEY_SET\000NO_MDC2_SUPPORT\000NO_NID_FOR_CURVE\000NO_OPERATION_SET\000NO_PARAMETERS_SET\000OPERATION_NOT_SUPPORTED_FOR_THIS_KEYTYPE\000OPERATON_NOT_INITIALIZED\000UNKNOWN_PUBLIC_KEY_TYPE\000UNSUPPORTED_ALGORITHM\000OUTPUT_TOO_LARGE\000INVALID_OID_STRING\000UNKNOWN_NID\000BAD_BASE64_DECODE\000BAD_END_LINE\000BAD_IV_CHARS\000BAD_PASSWORD_READ\000CIPHER_IS_NULL\000ERROR_CONVERTING_PRIVATE_KEY\000NOT_DEK_INFO\000NOT_ENCRYPTED\000NOT_PROC_TYPE\000NO_START_LINE\000READ_KEY\000SHORT_HEADER\000UNSUPPORTED_CIPHER\000UNSUPPORTED_ENCRYPTION\000BAD_PKCS7_VERSION\000NOT_PKCS7_SIGNED_DATA\000NO_CERTIFICATES_INCLUDED\000NO_CRLS_INCLUDED\000AMBIGUOUS_FRIENDLY_NAME\000BAD_ITERATION_COUNT\000BAD_PKCS12_DATA\000BAD_PKCS12_VERSION\000CIPHER_HAS_NO_OBJECT_IDENTIFIER\000CRYPT_ERROR\000ENCRYPT_ERROR\000ERROR_SETTING_CIPHER_PARAMS\000INCORRECT_PASSWORD\000INVALID_CHARACTERS\000KEYGEN_FAILURE\000KEY_GEN_ERROR\000METHOD_NOT_SUPPORTED\000MISSING_MAC\000MULTIPLE_PRIVATE_KEYS_IN_PKCS12\000PKCS12_PUBLIC_KEY_INTEGRITY_NOT_SUPPORTED\000PKCS12_TOO_DEEPLY_NESTED\000PRIVATE_KEY_DECODE_ERROR\000PRIVATE_KEY_ENCODE_ERROR\000UNKNOWN_ALGORITHM\000UNKNOWN_CIPHER\000UNKNOWN_CIPHER_ALGORITHM\000UNKNOWN_DIGEST\000UNSUPPORTED_KEYLENGTH\000UNSUPPORTED_KEY_DERIVATION_FUNCTION\000UNSUPPORTED_OPTIONS\000UNSUPPORTED_PRF\000UNSUPPORTED_PRIVATE_KEY_ALGORITHM\000UNSUPPORTED_SALT_TYPE\000BAD_E_VALUE\000BAD_FIXED_HEADER_DECRYPT\000BAD_PAD_BYTE_COUNT\000BAD_RSA_PARAMETERS\000BLOCK_TYPE_IS_NOT_01\000BLOCK_TYPE_IS_NOT_02\000BN_NOT_INITIALIZED\000CANNOT_RECOVER_MULTI_PRIME_KEY\000CRT_PARAMS_ALREADY_GIVEN\000CRT_VALUES_INCORRECT\000DATA_LEN_NOT_EQUAL_TO_MOD_LEN\000DATA_TOO_LARGE\000DATA_TOO_LARGE_FOR_KEY_SIZE\000DATA_TOO_LARGE_FOR_MODULUS\000DATA_TOO_SMALL\000DATA_TOO_SMALL_FOR_KEY_SIZE\000DIGEST_TOO_BIG_FOR_RSA_KEY\000D_E_NOT_CONGRUENT_TO_1\000D_OUT_OF_RANGE\000EMPTY_PUBLIC_KEY\000FIRST_OCTET_INVALID\000INCONSISTENT_SET_OF_CRT_VALUES\000INTERNAL_ERROR\000INVALID_MESSAGE_LENGTH\000KEY_SIZE_TOO_SMALL\000LAST_OCTET_INVALID\000MUST_HAVE_AT_LEAST_TWO_PRIMES\000NO_PUBLIC_EXPONENT\000NULL_BEFORE_BLOCK_MISSING\000N_NOT_EQUAL_P_Q\000OAEP_DECODING_ERROR\000ONLY_ONE_OF_P_Q_GIVEN\000OUTPUT_BUFFER_TOO_SMALL\000PADDING_CHECK_FAILED\000PKCS_DECODING_ERROR\000SLEN_CHECK_FAILED\000SLEN_RECOVERY_FAILED\000UNKNOWN_ALGORITHM_TYPE\000UNKNOWN_PADDING_TYPE\000VALUE_MISSING\000WRONG_SIGNATURE_LENGTH\000ALPN_MISMATCH_ON_EARLY_DATA\000ALPS_MISMATCH_ON_EARLY_DATA\000APPLICATION_DATA_INSTEAD_OF_HANDSHAKE\000APPLICATION_DATA_ON_SHUTDOWN\000APP_DATA_IN_HANDSHAKE\000ATTEMPT_TO_REUSE_SESSION_IN_DIFFERENT_CONTEXT\000BAD_ALERT\000BAD_CHANGE_CIPHER_SPEC\000BAD_DATA_RETURNED_BY_CALLBACK\000BAD_DH_P_LENGTH\000BAD_DIGEST_LENGTH\000BAD_ECC_CERT\000BAD_ECPOINT\000BAD_HANDSHAKE_RECORD\000BAD_HELLO_REQUEST\000BAD_LENGTH\000BAD_PACKET_LENGTH\000BAD_RSA_ENCRYPT\000BAD_SRTP_MKI_VALUE\000BAD_SRTP_PROTECTION_PROFILE_LIST\000BAD_SSL_FILETYPE\000BAD_WRITE_RETRY\000BIO_NOT_SET\000BLOCK_CIPHER_PAD_IS_WRONG\000CANNOT_HAVE_BOTH_PRIVKEY_AND_METHOD\000CANNOT_PARSE_LEAF_CERT\000CA_DN_LENGTH_MISMATCH\000CA_DN_TOO_LONG\000CCS_RECEIVED_EARLY\000CERTIFICATE_AND_PRIVATE_KEY_MISMATCH\000CERTIFICATE_VERIFY_FAILED\000CERT_CB_ERROR\000CERT_DECOMPRESSION_FAILED\000CERT_LENGTH_MISMATCH\000CHANNEL_ID_NOT_P256\000CHANNEL_ID_SIGNATURE_INVALID\000CIPHER_MISMATCH_ON_EARLY_DATA\000CIPHER_OR_HASH_UNAVAILABLE\000CLIENTHELLO_PARSE_FAILED\000CLIENTHELLO_TLSEXT\000CONNECTION_REJECTED\000CONNECTION_TYPE_NOT_SET\000COULD_NOT_PARSE_HINTS\000CUSTOM_EXTENSION_ERROR\000DATA_LENGTH_TOO_LONG\000DECRYPTION_FAILED\000DECRYPTION_FAILED_OR_BAD_RECORD_MAC\000DH_PUBLIC_VALUE_LENGTH_IS_WRONG\000DH_P_TOO_LONG\000DIGEST_CHECK_FAILED\000DOWNGRADE_DETECTED\000DTLS_MESSAGE_TOO_BIG\000DUPLICATE_EXTENSION\000DUPLICATE_KEY_SHARE\000DUPLICATE_SIGNATURE_ALGORITHM\000EARLY_DATA_NOT_IN_USE\000ECC_CERT_NOT_FOR_SIGNING\000ECH_REJECTED\000ECH_SERVER_CONFIG_AND_PRIVATE_KEY_MISMATCH\000ECH_SERVER_CONFIG_UNSUPPORTED_EXTENSION\000ECH_SERVER_WOULD_HAVE_NO_RETRY_CONFIGS\000EMPTY_HELLO_RETRY_REQUEST\000EMS_STATE_INCONSISTENT\000ENCRYPTED_LENGTH_TOO_LONG\000ERROR_ADDING_EXTENSION\000ERROR_IN_RECEIVED_CIPHER_LIST\000ERROR_PARSING_EXTENSION\000EXCESSIVE_MESSAGE_SIZE\000EXCESS_HANDSHAKE_DATA\000EXTRA_DATA_IN_MESSAGE\000FRAGMENT_MISMATCH\000GOT_NEXT_PROTO_WITHOUT_EXTENSION\000HANDSHAKE_FAILURE_ON_CLIENT_HELLO\000HANDSHAKE_NOT_COMPLETE\000HTTPS_PROXY_REQUEST\000HTTP_REQUEST\000INAPPROPRIATE_FALLBACK\000INCONSISTENT_CLIENT_HELLO\000INCONSISTENT_ECH_NEGOTIATION\000INVALID_ALPN_PROTOCOL\000INVALID_ALPN_PROTOCOL_LIST\000INVALID_CLIENT_HELLO_INNER\000INVALID_COMMAND\000INVALID_COMPRESSION_LIST\000INVALID_DELEGATED_CREDENTIAL\000INVALID_ECH_CONFIG_LIST\000INVALID_ECH_PUBLIC_NAME\000INVALID_MESSAGE\000INVALID_OUTER_EXTENSION\000INVALID_OUTER_RECORD_TYPE\000INVALID_SCT_LIST\000INVALID_SIGNATURE_ALGORITHM\000INVALID_SSL_SESSION\000INVALID_TICKET_KEYS_LENGTH\000KEY_USAGE_BIT_INCORRECT\000LENGTH_MISMATCH\000MISSING_EXTENSION\000MISSING_KEY_SHARE\000MISSING_RSA_CERTIFICATE\000MISSING_TMP_DH_KEY\000MISSING_TMP_ECDH_KEY\000MIXED_SPECIAL_OPERATOR_WITH_GROUPS\000MTU_TOO_SMALL\000NEGOTIATED_ALPS_WITHOUT_ALPN\000NEGOTIATED_BOTH_NPN_AND_ALPN\000NEGOTIATED_TB_WITHOUT_EMS_OR_RI\000NESTED_GROUP\000NO_APPLICATION_PROTOCOL\000NO_CERTIFICATES_RETURNED\000NO_CERTIFICATE_ASSIGNED\000NO_CERTIFICATE_SET\000NO_CIPHERS_AVAILABLE\000NO_CIPHERS_PASSED\000NO_CIPHERS_SPECIFIED\000NO_CIPHER_MATCH\000NO_COMMON_SIGNATURE_ALGORITHMS\000NO_COMPRESSION_SPECIFIED\000NO_GROUPS_SPECIFIED\000NO_METHOD_SPECIFIED\000NO_P256_SUPPORT\000NO_PRIVATE_KEY_ASSIGNED\000NO_RENEGOTIATION\000NO_REQUIRED_DIGEST\000NO_SHARED_CIPHER\000NO_SHARED_GROUP\000NO_SUPPORTED_VERSIONS_ENABLED\000NULL_SSL_CTX\000NULL_SSL_METHOD_PASSED\000OCSP_CB_ERROR\000OLD_SESSION_CIPHER_NOT_RETURNED\000OLD_SESSION_PRF_HASH_MISMATCH\000OLD_SESSION_VERSION_NOT_RETURNED\000PARSE_TLSEXT\000PATH_TOO_LONG\000PEER_DID_NOT_RETURN_A_CERTIFICATE\000PEER_ERROR_UNSUPPORTED_CERTIFICATE_TYPE\000PRE_SHARED_KEY_MUST_BE_LAST\000PRIVATE_KEY_OPERATION_FAILED\000PROTOCOL_IS_SHUTDOWN\000PSK_IDENTITY_BINDER_COUNT_MISMATCH\000PSK_IDENTITY_NOT_FOUND\000PSK_NO_CLIENT_CB\000PSK_NO_SERVER_CB\000QUIC_INTERNAL_ERROR\000QUIC_TRANSPORT_PARAMETERS_MISCONFIGURED\000READ_TIMEOUT_EXPIRED\000RECORD_LENGTH_MISMATCH\000RECORD_TOO_LARGE\000RENEGOTIATION_EMS_MISMATCH\000RENEGOTIATION_ENCODING_ERR\000RENEGOTIATION_MISMATCH\000REQUIRED_CIPHER_MISSING\000RESUMED_EMS_SESSION_WITHOUT_EMS_EXTENSION\000RESUMED_NON_EMS_SESSION_WITH_EMS_EXTENSION\000SCSV_RECEIVED_WHEN_RENEGOTIATING\000SECOND_SERVERHELLO_VERSION_MISMATCH\000SERVERHELLO_TLSEXT\000SERVER_CERT_CHANGED\000SERVER_ECHOED_INVALID_SESSION_ID\000SESSION_ID_CONTEXT_UNINITIALIZED\000SESSION_MAY_NOT_BE_CREATED\000SHUTDOWN_WHILE_IN_INIT\000SIGNATURE_ALGORITHMS_EXTENSION_SENT_BY_SERVER\000SRTP_COULD_NOT_ALLOCATE_PROFILES\000SRTP_UNKNOWN_PROTECTION_PROFILE\000SSL3_EXT_INVALID_SERVERNAME\000SSLV3_ALERT_BAD_CERTIFICATE\000SSLV3_ALERT_BAD_RECORD_MAC\000SSLV3_ALERT_CERTIFICATE_EXPIRED\000SSLV3_ALERT_CERTIFICATE_REVOKED\000SSLV3_ALERT_CERTIFICATE_UNKNOWN\000SSLV3_ALERT_CLOSE_NOTIFY\000SSLV3_ALERT_DECOMPRESSION_FAILURE\000SSLV3_ALERT_HANDSHAKE_FAILURE\000SSLV3_ALERT_ILLEGAL_PARAMETER\000SSLV3_ALERT_NO_CERTIFICATE\000SSLV3_ALERT_UNEXPECTED_MESSAGE\000SSLV3_ALERT_UNSUPPORTED_CERTIFICATE\000SSL_CTX_HAS_NO_DEFAULT_SSL_VERSION\000SSL_HANDSHAKE_FAILURE\000SSL_SESSION_ID_CONTEXT_TOO_LONG\000SSL_SESSION_ID_TOO_LONG\000TICKET_ENCRYPTION_FAILED\000TLS13_DOWNGRADE\000TLSV1_ALERT_ACCESS_DENIED\000TLSV1_ALERT_BAD_CERTIFICATE_HASH_VALUE\000TLSV1_ALERT_BAD_CERTIFICATE_STATUS_RESPONSE\000TLSV1_ALERT_CERTIFICATE_REQUIRED\000TLSV1_ALERT_CERTIFICATE_UNOBTAINABLE\000TLSV1_ALERT_DECODE_ERROR\000TLSV1_ALERT_DECRYPTION_FAILED\000TLSV1_ALERT_DECRYPT_ERROR\000TLSV1_ALERT_ECH_REQUIRED\000TLSV1_ALERT_EXPORT_RESTRICTION\000TLSV1_ALERT_INAPPROPRIATE_FALLBACK\000TLSV1_ALERT_INSUFFICIENT_SECURITY\000TLSV1_ALERT_INTERNAL_ERROR\000TLSV1_ALERT_NO_APPLICATION_PROTOCOL\000TLSV1_ALERT_NO_RENEGOTIATION\000TLSV1_ALERT_PROTOCOL_VERSION\000TLSV1_ALERT_RECORD_OVERFLOW\000TLSV1_ALERT_UNKNOWN_CA\000TLSV1_ALERT_UNKNOWN_PSK_IDENTITY\000TLSV1_ALERT_UNRECOGNIZED_NAME\000TLSV1_ALERT_UNSUPPORTED_EXTENSION\000TLSV1_ALERT_USER_CANCELLED\000TLS_PEER_DID_NOT_RESPOND_WITH_CERTIFICATE_LIST\000TLS_RSA_ENCRYPTED_VALUE_LENGTH_IS_WRONG\000TOO_MANY_EMPTY_FRAGMENTS\000TOO_MANY_KEY_UPDATES\000TOO_MANY_WARNING_ALERTS\000TOO_MUCH_READ_EARLY_DATA\000TOO_MUCH_SKIPPED_EARLY_DATA\000UNABLE_TO_FIND_ECDH_PARAMETERS\000UNCOMPRESSED_CERT_TOO_LARGE\000UNEXPECTED_COMPATIBILITY_MODE\000UNEXPECTED_EXTENSION\000UNEXPECTED_EXTENSION_ON_EARLY_DATA\000UNEXPECTED_MESSAGE\000UNEXPECTED_OPERATOR_IN_GROUP\000UNEXPECTED_RECORD\000UNKNOWN_ALERT_TYPE\000UNKNOWN_CERTIFICATE_TYPE\000UNKNOWN_CERT_COMPRESSION_ALG\000UNKNOWN_CIPHER_RETURNED\000UNKNOWN_CIPHER_TYPE\000UNKNOWN_KEY_EXCHANGE_TYPE\000UNKNOWN_PROTOCOL\000UNKNOWN_SSL_VERSION\000UNKNOWN_STATE\000UNSAFE_LEGACY_RENEGOTIATION_DISABLED\000UNSUPPORTED_COMPRESSION_ALGORITHM\000UNSUPPORTED_ECH_SERVER_CONFIG\000UNSUPPORTED_ELLIPTIC_CURVE\000UNSUPPORTED_PROTOCOL\000UNSUPPORTED_PROTOCOL_FOR_CUSTOM_KEY\000WRONG_CERTIFICATE_TYPE\000WRONG_CIPHER_RETURNED\000WRONG_CURVE\000WRONG_ENCRYPTION_LEVEL_RECEIVED\000WRONG_MESSAGE_TYPE\000WRONG_SIGNATURE_TYPE\000WRONG_SSL_VERSION\000WRONG_VERSION_NUMBER\000WRONG_VERSION_ON_EARLY_DATA\000X509_LIB\000X509_VERIFICATION_SETUP_PROBLEMS\000BAD_VALIDITY_CHECK\000DECODE_FAILURE\000INVALID_KEY_ID\000INVALID_METADATA\000INVALID_METADATA_KEY\000INVALID_PROOF\000INVALID_TOKEN\000NO_KEYS_CONFIGURED\000NO_SRR_KEY_CONFIGURED\000OVER_BATCHSIZE\000SRR_SIGNATURE_ERROR\000TOO_MANY_KEYS\000AKID_MISMATCH\000BAD_X509_FILETYPE\000BASE64_DECODE_ERROR\000CANT_CHECK_DH_KEY\000CERT_ALREADY_IN_HASH_TABLE\000CRL_ALREADY_DELTA\000CRL_VERIFY_FAILURE\000DELTA_CRL_WITHOUT_CRL_NUMBER\000IDP_MISMATCH\000INVALID_DIRECTORY\000INVALID_FIELD_FOR_VERSION\000INVALID_FIELD_NAME\000INVALID_PARAMETER\000INVALID_POLICY_EXTENSION\000INVALID_PSS_PARAMETERS\000INVALID_TRUST\000INVALID_VERSION\000ISSUER_MISMATCH\000KEY_TYPE_MISMATCH\000KEY_VALUES_MISMATCH\000LOADING_CERT_DIR\000LOADING_DEFAULTS\000NAME_TOO_LONG\000NEWER_CRL_NOT_NEWER\000NO_CERTIFICATE_FOUND\000NO_CERTIFICATE_OR_CRL_FOUND\000NO_CERT_SET_FOR_US_TO_VERIFY\000NO_CRL_FOUND\000NO_CRL_NUMBER\000PUBLIC_KEY_DECODE_ERROR\000PUBLIC_KEY_ENCODE_ERROR\000SHOULD_RETRY\000SIGNATURE_ALGORITHM_MISMATCH\000UNKNOWN_KEY_TYPE\000UNKNOWN_PURPOSE_ID\000UNKNOWN_TRUST_ID\000WRONG_LOOKUP_TYPE\000BAD_IP_ADDRESS\000BAD_OBJECT\000BN_DEC2BN_ERROR\000BN_TO_ASN1_INTEGER_ERROR\000CANNOT_FIND_FREE_FUNCTION\000DIRNAME_ERROR\000DISTPOINT_ALREADY_SET\000DUPLICATE_ZONE_ID\000ERROR_CONVERTING_ZONE\000ERROR_CREATING_EXTENSION\000ERROR_IN_EXTENSION\000EXPECTED_A_SECTION_NAME\000EXTENSION_EXISTS\000EXTENSION_NAME_ERROR\000EXTENSION_NOT_FOUND\000EXTENSION_SETTING_NOT_SUPPORTED\000EXTENSION_VALUE_ERROR\000ILLEGAL_EMPTY_EXTENSION\000ILLEGAL_HEX_DIGIT\000INCORRECT_POLICY_SYNTAX_TAG\000INVALID_BOOLEAN_STRING\000INVALID_EXTENSION_STRING\000INVALID_MULTIPLE_RDNS\000INVALID_NAME\000INVALID_NULL_ARGUMENT\000INVALID_NULL_NAME\000INVALID_NULL_VALUE\000INVALID_NUMBERS\000INVALID_OBJECT_IDENTIFIER\000INVALID_OPTION\000INVALID_POLICY_IDENTIFIER\000INVALID_PROXY_POLICY_SETTING\000INVALID_PURPOSE\000INVALID_SECTION\000INVALID_SYNTAX\000INVALID_VALUE\000ISSUER_DECODE_ERROR\000NEED_ORGANIZATION_AND_NUMBERS\000NO_CONFIG_DATABASE\000NO_ISSUER_CERTIFICATE\000NO_ISSUER_DETAILS\000NO_POLICY_IDENTIFIER\000NO_PROXY_CERT_POLICY_LANGUAGE_DEFINED\000NO_PUBLIC_KEY\000NO_SUBJECT_DETAILS\000ODD_NUMBER_OF_DIGITS\000OPERATION_NOT_DEFINED\000OTHERNAME_ERROR\000POLICY_LANGUAGE_ALREADY_DEFINED\000POLICY_PATH_LENGTH\000POLICY_PATH_LENGTH_ALREADY_DEFINED\000POLICY_WHEN_PROXY_LANGUAGE_REQUIRES_NO_POLICY\000SECTION_NOT_FOUND\000TRAILING_DATA_IN_EXTENSION\000UNABLE_TO_GET_ISSUER_DETAILS\000UNABLE_TO_GET_ISSUER_KEYID\000UNKNOWN_BIT_STRING_ARGUMENT\000UNKNOWN_EXTENSION\000UNKNOWN_EXTENSION_NAME\000UNKNOWN_OPTION\000UNSUPPORTED_OPTION\000USER_TOO_LONG\000"
	.size	kOpenSSLReasonStringData, 15092

	.type	.L.str.11,@object               # @.str.11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.11:
	.asciz	"OPENSSL_memory_free != NULL"
	.size	.L.str.11, 28

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"src/crypto/mem.c"
	.size	.L.str.12, 17

	.type	.L__PRETTY_FUNCTION__.OPENSSL_malloc,@object # @__PRETTY_FUNCTION__.OPENSSL_malloc
.L__PRETTY_FUNCTION__.OPENSSL_malloc:
	.asciz	"void *OPENSSL_malloc(size_t)"
	.size	.L__PRETTY_FUNCTION__.OPENSSL_malloc, 29

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"OPENSSL_memory_get_size != NULL"
	.size	.L.str.13, 32

	.type	kBoringSSLBinaryTag,@object     # @kBoringSSLBinaryTag
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
kBoringSSLBinaryTag:
	.asciz	"\214b \013\322\240rXD\250\226i\255U~\354\003"
	.size	kBoringSSLBinaryTag, 18

	.type	g_thread_locals,@object         # @g_thread_locals
	.local	g_thread_locals
	.comm	g_thread_locals,40,16
	.type	.L.str.14,@object               # @.str.14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.14:
	.asciz	"sha->md_len == SHA384_DIGEST_LENGTH"
	.size	.L.str.14, 36

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"src/sha512/sha512.c"
	.size	.L.str.15, 20

	.type	.L__PRETTY_FUNCTION__.SHA384_Final,@object # @__PRETTY_FUNCTION__.SHA384_Final
.L__PRETTY_FUNCTION__.SHA384_Final:
	.asciz	"int SHA384_Final(uint8_t *, SHA512_CTX *)"
	.size	.L__PRETTY_FUNCTION__.SHA384_Final, 42

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"sha->md_len == SHA512_256_DIGEST_LENGTH"
	.size	.L.str.16, 40

	.type	.L__PRETTY_FUNCTION__.SHA512_256_Final,@object # @__PRETTY_FUNCTION__.SHA512_256_Final
.L__PRETTY_FUNCTION__.SHA512_256_Final:
	.asciz	"int SHA512_256_Final(uint8_t *, SHA512_CTX *)"
	.size	.L__PRETTY_FUNCTION__.SHA512_256_Final, 46

	.type	message,@object                 # @message
	.section	secret,"aw",@progbits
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

	.type	.L.str.17,@object               # @.str.17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.17:
	.asciz	"!inc"
	.size	.L.str.17, 5

	.type	.L__PRETTY_FUNCTION__.get_error_values,@object # @__PRETTY_FUNCTION__.get_error_values
.L__PRETTY_FUNCTION__.get_error_values:
	.asciz	"uint32_t get_error_values(int, int, const char **, int *, const char **, int *)"
	.size	.L__PRETTY_FUNCTION__.get_error_values, 80

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"NA"
	.size	.L.str.18, 3

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"!top"
	.size	.L.str.19, 5

	.type	kLibraryNames,@object           # @kLibraryNames
	.section	.data.rel.ro,"aw",@progbits
	.p2align	4, 0x0
kLibraryNames:
	.quad	.L.str.20
	.quad	.L.str.2
	.quad	.L.str.21
	.quad	.L.str.22
	.quad	.L.str.23
	.quad	.L.str.24
	.quad	.L.str.25
	.quad	.L.str.26
	.quad	.L.str.27
	.quad	.L.str.28
	.quad	.L.str.29
	.quad	.L.str.30
	.quad	.L.str.31
	.quad	.L.str.32
	.quad	.L.str.33
	.quad	.L.str.34
	.quad	.L.str.35
	.quad	.L.str.36
	.quad	.L.str.37
	.quad	.L.str.38
	.quad	.L.str.39
	.quad	.L.str.40
	.quad	.L.str.41
	.quad	.L.str.42
	.quad	.L.str.43
	.quad	.L.str.44
	.quad	.L.str.45
	.quad	.L.str.46
	.quad	.L.str.47
	.quad	.L.str.48
	.quad	.L.str.49
	.quad	.L.str.50
	.quad	.L.str.51
	.quad	.L.str.52
	.size	kLibraryNames, 272

	.type	.L.str.20,@object               # @.str.20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"invalid library (0)"
	.size	.L.str.20, 20

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"system library"
	.size	.L.str.21, 15

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"bignum routines"
	.size	.L.str.22, 16

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"RSA routines"
	.size	.L.str.23, 13

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"Diffie-Hellman routines"
	.size	.L.str.24, 24

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"public key routines"
	.size	.L.str.25, 20

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"memory buffer routines"
	.size	.L.str.26, 23

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"object identifier routines"
	.size	.L.str.27, 27

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"PEM routines"
	.size	.L.str.28, 13

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"DSA routines"
	.size	.L.str.29, 13

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"X.509 certificate routines"
	.size	.L.str.30, 27

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"ASN.1 encoding routines"
	.size	.L.str.31, 24

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"configuration file routines"
	.size	.L.str.32, 28

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"common libcrypto routines"
	.size	.L.str.33, 26

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"elliptic curve routines"
	.size	.L.str.34, 24

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"SSL routines"
	.size	.L.str.35, 13

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"BIO routines"
	.size	.L.str.36, 13

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"PKCS7 routines"
	.size	.L.str.37, 15

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"PKCS8 routines"
	.size	.L.str.38, 15

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"X509 V3 routines"
	.size	.L.str.39, 17

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"random number generator"
	.size	.L.str.40, 24

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"ENGINE routines"
	.size	.L.str.41, 16

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"OCSP routines"
	.size	.L.str.42, 14

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"UI routines"
	.size	.L.str.43, 12

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"COMP routines"
	.size	.L.str.44, 14

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"ECDSA routines"
	.size	.L.str.45, 15

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"ECDH routines"
	.size	.L.str.46, 14

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"HMAC routines"
	.size	.L.str.47, 14

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"Digest functions"
	.size	.L.str.48, 17

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"Cipher functions"
	.size	.L.str.49, 17

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"HKDF functions"
	.size	.L.str.50, 15

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"Trust Token functions"
	.size	.L.str.51, 22

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"User defined functions"
	.size	.L.str.52, 23

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"malloc failure"
	.size	.L.str.53, 15

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"function should not have been called"
	.size	.L.str.54, 37

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"passed a null parameter"
	.size	.L.str.55, 24

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"internal error"
	.size	.L.str.56, 15

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"overflow"
	.size	.L.str.57, 9

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"msg[msg_len] == '\\0'"
	.size	.L.str.58, 21

	.type	.L__PRETTY_FUNCTION__.print_errors_to_file,@object # @__PRETTY_FUNCTION__.print_errors_to_file
.L__PRETTY_FUNCTION__.print_errors_to_file:
	.asciz	"int print_errors_to_file(const char *, size_t, void *)"
	.size	.L__PRETTY_FUNCTION__.print_errors_to_file, 55

	.type	.L__PRETTY_FUNCTION__.err_add_error_vdata,@object # @__PRETTY_FUNCTION__.err_add_error_vdata
.L__PRETTY_FUNCTION__.err_add_error_vdata:
	.asciz	"void err_add_error_vdata(unsigned int, struct __va_list_tag *)"
	.size	.L__PRETTY_FUNCTION__.err_add_error_vdata, 63

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"md_len % 8 == 0"
	.size	.L.str.59, 16

	.type	.L__PRETTY_FUNCTION__.sha512_final_impl,@object # @__PRETTY_FUNCTION__.sha512_final_impl
.L__PRETTY_FUNCTION__.sha512_final_impl:
	.asciz	"int sha512_final_impl(uint8_t *, size_t, SHA512_CTX *)"
	.size	.L__PRETTY_FUNCTION__.sha512_final_impl, 55

	.type	K512,@object                    # @K512
	.section	.rodata,"a",@progbits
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

	.type	.Lswitch.table.ERR_error_string_n,@object # @switch.table.ERR_error_string_n
	.section	.data.rel.ro,"aw",@progbits
	.p2align	3, 0x0
.Lswitch.table.ERR_error_string_n:
	.quad	.L.str.53
	.quad	.L.str.54
	.quad	.L.str.55
	.quad	.L.str.56
	.quad	.L.str.57
	.size	.Lswitch.table.ERR_error_string_n, 40

	.weak	OPENSSL_memory_alloc
	.weak	OPENSSL_memory_free
	.weak	OPENSSL_memory_get_size
	.weak	sdallocx
	.ident	"Ubuntu clang version 16.0.6 (23ubuntu4)"
	.section	".note.GNU-stack","",@progbits
