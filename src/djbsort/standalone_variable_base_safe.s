	.file	"standalone_variable_base.c"
	.text
	.section	.rodata
	.align 32
.LC0:
	.quad	106
	.quad	183
	.quad	172
	.quad	245
	.quad	169
	.quad	185
	.quad	203
	.quad	115
	.quad	228
	.quad	214
	.quad	216
	.quad	209
	.quad	149
	.quad	126
	.quad	198
	.quad	54
	.quad	224
	.quad	76
	.quad	251
	.quad	194
	.quad	249
	.quad	24
	.quad	112
	.quad	207
	.quad	86
	.quad	240
	.quad	36
	.quad	56
	.quad	41
	.quad	250
	.quad	223
	.quad	237
	.quad	96
	.quad	147
	.quad	161
	.quad	212
	.quad	158
	.quad	9
	.quad	60
	.quad	3
	.quad	239
	.quad	91
	.quad	170
	.quad	167
	.quad	139
	.quad	220
	.quad	64
	.quad	100
	.quad	211
	.quad	186
	.quad	196
	.quad	181
	.quad	65
	.quad	52
	.quad	119
	.quad	234
	.quad	192
	.quad	132
	.quad	247
	.quad	74
	.quad	180
	.quad	92
	.quad	82
	.quad	0
	.quad	72
	.quad	22
	.quad	101
	.quad	40
	.quad	162
	.quad	246
	.quad	5
	.quad	66
	.quad	173
	.quad	103
	.quad	201
	.quad	120
	.quad	15
	.quad	248
	.quad	164
	.quad	210
	.quad	225
	.quad	227
	.quad	105
	.quad	131
	.quad	141
	.quad	53
	.quad	226
	.quad	195
	.quad	174
	.quad	116
	.quad	69
	.quad	16
	.quad	123
	.quad	253
	.quad	99
	.quad	215
	.quad	94
	.quad	57
	.quad	148
	.quad	175
	.quad	134
	.quad	39
	.quad	88
	.quad	25
	.quad	229
	.quad	129
	.quad	27
	.quad	79
	.quad	97
	.quad	217
	.quad	114
	.quad	163
	.quad	200
	.quad	156
	.quad	50
	.quad	93
	.quad	230
	.quad	128
	.quad	1
	.quad	55
	.quad	242
	.quad	49
	.quad	67
	.quad	45
	.quad	213
	.quad	77
	.quad	19
	.quad	11
	.quad	160
	.quad	153
	.quad	109
	.quad	4
	.quad	138
	.quad	95
	.quad	6
	.quad	187
	.quad	244
	.quad	243
	.quad	37
	.quad	32
	.quad	190
	.quad	121
	.quad	152
	.quad	7
	.quad	155
	.quad	85
	.quad	168
	.quad	111
	.quad	178
	.quad	61
	.quad	21
	.quad	252
	.quad	81
	.quad	104
	.quad	13
	.quad	254
	.quad	34
	.quad	145
	.quad	140
	.quad	218
	.quad	184
	.quad	238
	.quad	10
	.quad	202
	.quad	219
	.quad	29
	.quad	205
	.quad	179
	.quad	58
	.quad	165
	.quad	98
	.quad	151
	.quad	12
	.quad	133
	.quad	71
	.quad	59
	.quad	157
	.quad	143
	.quad	47
	.quad	235
	.quad	90
	.quad	159
	.quad	241
	.quad	189
	.quad	43
	.quad	70
	.quad	255
	.quad	142
	.quad	46
	.quad	182
	.quad	118
	.quad	8
	.quad	122
	.quad	2
	.quad	125
	.quad	17
	.quad	30
	.quad	127
	.quad	14
	.quad	35
	.quad	124
	.quad	48
	.quad	63
	.quad	75
	.quad	166
	.quad	232
	.quad	87
	.quad	44
	.quad	31
	.quad	136
	.quad	233
	.quad	135
	.quad	137
	.quad	208
	.quad	78
	.quad	144
	.quad	51
	.quad	176
	.quad	197
	.quad	117
	.quad	68
	.quad	62
	.quad	33
	.quad	193
	.quad	108
	.quad	38
	.quad	206
	.quad	236
	.quad	42
	.quad	26
	.quad	231
	.quad	89
	.quad	107
	.quad	222
	.quad	83
	.quad	199
	.quad	188
	.quad	154
	.quad	102
	.quad	150
	.quad	84
	.quad	110
	.quad	73
	.quad	221
	.quad	28
	.quad	23
	.quad	80
	.quad	204
	.quad	130
	.quad	18
	.quad	113
	.quad	191
	.quad	171
	.quad	20
	.quad	177
	.quad	146
	.text
	.p2align 4
	.globl	_start
	.type	_start, @function
_start:
.LFB3:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%edx, %edx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$2016, %rsp
	.cfi_def_cfa_offset 2072
	movq	$1296236545, -88(%rsp)
	leaq	-88(%rsp), %rax
	movq	$x, -80(%rsp)
	movq	$1024, -72(%rsp)
	movq	$0, -64(%rsp)
	movq	$0, -56(%rsp)
	movq	$0, -48(%rsp)
#APP
# 49 "/home/shixinsong/Desktop/MIT/sechw-const-time/benchmarks/src/djbsort/standalone_variable_base.c" 1
	rolq $3,  %rdi ; rolq $13, %rdi
	rolq $61, %rdi ; rolq $51, %rdi
	xchgq %rbx,%rbx
# 0 "" 2
#NO_APP
	movl	$.LC0, %esi
	leaq	-40(%rsp), %rdi
	movl	$256, %ecx
	movq	%rdx, -96(%rsp)
	rep movsq
	movq	-96(%rsp), %rax
	leaq	-40(%rsp), %r8
	leaq	216(%rsp), %r14
.L20:
	movq	(%r8), %rcx
	movl	$256, %r10d
	subq	%rcx, %r10
	cmpq	$1, %r10
	jbe	.L2
	movl	$255, %edx
	subq	%rcx, %rdx
	cmpq	$1, %rdx
	je	.L3
	movl	$1, %edx
.L4:
	addq	%rdx, %rdx
	movq	%r10, %rax
	subq	%rdx, %rax
	cmpq	%rax, %rdx
	jb	.L4
	testq	%rdx, %rdx
	je	.L2
.L3:
	leaq	x(,%rcx,4), %r13
	movq	%r8, %rdi
	movq	%rdx, %rcx
.L5:
	movq	%r10, %r12
	leaq	0(,%rcx,4), %rbx
	xorl	%eax, %eax
	subq	%rcx, %r12
	leaq	0(%r13,%rbx), %r8
	cmpq	%rcx, %r10
	je	.L46
	.p2align 4,,10
	.p2align 3
.L7:
	testq	%rax, %rcx
	jne	.L6
	movl	(%r8), %esi
	movl	0(%r13,%rax,4), %ebp
	movl	%esi, %r9d
	movl	%esi, %r11d
	subl	%ebp, %r9d
	xorl	%ebp, %r11d
	xorl	%r9d, %esi
	andl	%r11d, %esi
	xorl	%esi, %r9d
	shrl	$31, %r9d
	andl	%r9d, %r11d
	xorl	%r11d, %ebp
	movl	%ebp, 0(%r13,%rax,4)
	xorl	%r11d, (%r8)
.L6:
	addq	$1, %rax
	addq	$4, %r8
	cmpq	%r12, %rax
	jb	.L7
	cmpq	%rdx, %rcx
	jnb	.L11
.L9:
	addq	%r13, %rbx
	movq	%rdx, %r8
	xorl	%eax, %eax
	movq	%rdx, %r9
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%r10, %rbp
	movq	%r10, %r11
	subq	%r8, %rbp
	cmpq	%rbp, %rax
	jb	.L16
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L13:
	addq	$1, %rax
	cmpq	%rbp, %rax
	je	.L47
.L16:
	testq	%rax, %rcx
	jne	.L13
	movl	(%rbx,%rax,4), %edx
	cmpq	%r8, %rcx
	jnb	.L14
	movq	%r8, %r10
	.p2align 4,,10
	.p2align 3
.L15:
	leaq	(%rax,%r10), %rsi
	shrq	%r10
	leaq	0(%r13,%rsi,4), %rsi
	movq	%rsi, -120(%rsp)
	movl	(%rsi), %esi
	movl	%esi, %r12d
	movl	%esi, -0x40006c(%rsp)
	xorl	%edx, %r12d
	movl	%r12d, %r15d
	movl	%esi, %r12d
	subl	%edx, %r12d
	xorl	%r12d, %esi
	andl	%r15d, %esi
	xorl	%r12d, %esi
	movl	%r15d, %r12d
	shrl	$31, %esi
	andl	%esi, %r12d
	movl	-0x40006c(%rsp), %esi
	xorl	%r12d, %edx
	xorl	%r12d, %esi
	movq	-120(%rsp), %r12
	movl	%esi, (%r12)
	cmpq	%r10, %rcx
	jb	.L15
.L14:
	movl	%edx, (%rbx,%rax,4)
	addq	$1, %rax
	cmpq	%rbp, %rax
	jne	.L16
.L47:
	movq	%r11, %r10
.L17:
	shrq	%r8
	cmpq	%r8, %rcx
	jb	.L12
	movq	%r9, %rdx
.L11:
	shrq	%rcx
	jne	.L5
	movq	%rdi, %r8
.L2:
	addq	$8, %r8
	cmpq	%r8, %r14
	jne	.L20
#APP
# 76 "/home/shixinsong/Desktop/MIT/sechw-const-time/benchmarks/src/djbsort/standalone_variable_base.c" 1
	mov $60, %eax
xor %edi, %edi
syscall
hlt

# 0 "" 2
#NO_APP
	addq	$2016, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L46:
	.cfi_restore_state
	cmpq	%rdx, %r10
	jb	.L9
	movq	%r10, %rcx
	shrq	%rcx
	jmp	.L5
	.cfi_endproc
.LFE3:
	.size	_start, .-_start
	.globl	x
	.section	secret,"aw"
	.align 32
	.type	x, @object
	.size	x, 1024
x:
	.zero	1024
	.ident	"GCC: (GNU) 12.2.1 20230201"
	.section	.note.GNU-stack,"",@progbits
