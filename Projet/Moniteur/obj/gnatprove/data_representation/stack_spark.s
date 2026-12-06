	.file	"stack_spark.adb"
	.text
	.align 2
	.globl	stack_spark__printablePredicate
	.type	stack_spark__printablePredicate, @function
stack_spark__printablePredicate:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movzbl	-4(%rbp), %eax
	cmpb	$31, %al
	jbe	.L2
	movzbl	-4(%rbp), %eax
	cmpb	$126, %al
	ja	.L2
	movl	$1, %eax
	jmp	.L3
.L2:
	movl	$0, %eax
.L3:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	stack_spark__printablePredicate, .-stack_spark__printablePredicate
	.align 2
	.globl	stack_spark__Tbuffer_arrayBIP
	.type	stack_spark__Tbuffer_arrayBIP, @function
stack_spark__Tbuffer_arrayBIP:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, %rax
	movq	%rsi, %rcx
	movq	%rax, %rax
	movl	$0, %edx
	movq	%rcx, %rdx
	movq	%rax, -16(%rbp)
	movq	%rdx, -8(%rbp)
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	stack_spark__Tbuffer_arrayBIP, .-stack_spark__Tbuffer_arrayBIP
	.align 2
	.globl	stack_spark__safe_bufferIP
	.type	stack_spark__safe_bufferIP, @function
stack_spark__safe_bufferIP:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	$0, (%rax)
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movl	$538976288, %edx
	movd	%edx, %xmm1
	pshufd	$0, %xmm1, %xmm0
	movups	%xmm0, (%rax)
	movups	%xmm0, 16(%rax)
	movups	%xmm0, 32(%rax)
	movups	%xmm0, 48(%rax)
	movups	%xmm0, 64(%rax)
	movups	%xmm0, 80(%rax)
	movups	%xmm0, 96(%rax)
	movups	%xmm0, 112(%rax)
	movups	%xmm0, 128(%rax)
	movups	%xmm0, 144(%rax)
	movups	%xmm0, 160(%rax)
	movups	%xmm0, 176(%rax)
	movups	%xmm0, 192(%rax)
	movups	%xmm0, 208(%rax)
	movups	%xmm0, 224(%rax)
	movups	%xmm0, 240(%rax)
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	stack_spark__safe_bufferIP, .-stack_spark__safe_bufferIP
	.align 2
	.globl	stack_spark__is_printable
	.type	stack_spark__is_printable, @function
stack_spark__is_printable:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	%edi, %eax
	movb	%al, -4(%rbp)
	movsbl	-4(%rbp), %eax
	movl	%eax, %edi
	call	stack_spark__printablePredicate
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	stack_spark__is_printable, .-stack_spark__is_printable
	.section	.rodata
.LC1:
	.ascii	"stack_spark.ads"
	.zero	1
	.text
	.align 2
	.globl	stack_spark__all_printable
	.type	stack_spark__all_printable, @function
stack_spark__all_printable:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$40, %rsp
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	movq	%rdi, %rax
	movq	%rsi, %rcx
	movq	%rax, %rax
	movl	$0, %edx
	movq	%rcx, %rdx
	movq	%rax, -64(%rbp)
	movq	%rdx, -56(%rbp)
	movq	-56(%rbp), %rax
	movl	(%rax), %ebx
	movq	-56(%rbp), %rax
	movl	4(%rax), %r12d
	movl	$1, %r13d
	movl	%ebx, -40(%rbp)
	movl	%r12d, -44(%rbp)
	movl	-40(%rbp), %eax
	cmpl	-44(%rbp), %eax
	jg	.L18
	movl	-40(%rbp), %eax
	movl	%eax, -36(%rbp)
.L17:
	cmpl	-36(%rbp), %ebx
	jg	.L13
	cmpl	-36(%rbp), %r12d
	jge	.L14
.L13:
	movl	$26, %esi
	movl	$.LC1, %edi
	call	__gnat_rcheck_CE_Index_Check
.L14:
	movq	-64(%rbp), %rax
	movq	-56(%rbp), %rdx
	movl	(%rdx), %edx
	movslq	%edx, %rdx
	movl	-36(%rbp), %ecx
	movslq	%ecx, %rcx
	subq	%rdx, %rcx
	movzbl	(%rax,%rcx), %eax
	movsbl	%al, %eax
	movl	%eax, %edi
	call	stack_spark__is_printable
	xorl	$1, %eax
	testb	%al, %al
	je	.L15
	movl	$0, %r13d
	jmp	.L18
.L15:
	movl	-36(%rbp), %eax
	cmpl	-44(%rbp), %eax
	je	.L18
	addl	$1, -36(%rbp)
	jmp	.L17
.L18:
	movl	%r13d, %eax
	addq	$40, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	stack_spark__all_printable, .-stack_spark__all_printable
	.align 2
	.globl	stack_spark__is_acceptable
	.type	stack_spark__is_acceptable, @function
stack_spark__is_acceptable:
.LFB7:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rsi, %rcx
	movq	%rax, %rax
	movl	$0, %edx
	movq	%rcx, %rdx
	movq	%rax, -16(%rbp)
	movq	%rdx, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	(%rax), %edx
	movq	-8(%rbp), %rax
	movl	4(%rax), %eax
	movslq	%edx, %rdx
	addq	$255, %rdx
	cltq
	cmpq	%rax, %rdx
	jl	.L20
	movq	-16(%rbp), %rdx
	movq	-8(%rbp), %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	stack_spark__all_printable
	testb	%al, %al
	je	.L20
	movl	$1, %eax
	jmp	.L22
.L20:
	movl	$0, %eax
.L22:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	stack_spark__is_acceptable, .-stack_spark__is_acceptable
	.section	.rodata
.LC2:
	.ascii	"stack_spark.adb"
	.zero	1
	.text
	.align 2
	.globl	stack_spark__bof
	.type	stack_spark__bof, @function
stack_spark__bof:
.LFB8:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	movq	%rdi, %rax
	movq	%rax, %rcx
	movl	$0, %ebx
	movq	%rsi, %rbx
	movq	%rcx, -64(%rbp)
	movq	%rbx, -56(%rbp)
	movq	%rdx, -72(%rbp)
	movq	-56(%rbp), %rax
	movl	(%rax), %ebx
	movq	-56(%rbp), %rax
	movl	4(%rax), %r12d
	cmpl	%ebx, %r12d
	jl	.L24
	movslq	%r12d, %rax
	cqto
	movslq	%ebx, %rcx
	movq	%rcx, %rsi
	movq	%rcx, %rdi
	sarq	$63, %rdi
	subq	%rsi, %rax
	sbbq	%rdi, %rdx
	addq	$1, %rax
	adcq	$0, %rdx
	jmp	.L25
.L24:
	movl	$0, %eax
	movl	$0, %edx
.L25:
	movslq	%ebx, %r13
	cmpl	%ebx, %r12d
	cmpl	%ebx, %r12d
	cmpl	%ebx, %r12d
	movl	%eax, -40(%rbp)
	movq	-72(%rbp), %rax
	movl	$0, (%rax)
	movq	-72(%rbp), %rax
	addq	$4, %rax
	movl	$538976288, %edx
	movd	%edx, %xmm1
	pshufd	$0, %xmm1, %xmm0
	movups	%xmm0, (%rax)
	movups	%xmm0, 16(%rax)
	movups	%xmm0, 32(%rax)
	movups	%xmm0, 48(%rax)
	movups	%xmm0, 64(%rax)
	movups	%xmm0, 80(%rax)
	movups	%xmm0, 96(%rax)
	movups	%xmm0, 112(%rax)
	movups	%xmm0, 128(%rax)
	movups	%xmm0, 144(%rax)
	movups	%xmm0, 160(%rax)
	movups	%xmm0, 176(%rax)
	movups	%xmm0, 192(%rax)
	movups	%xmm0, 208(%rax)
	movups	%xmm0, 224(%rax)
	movups	%xmm0, 240(%rax)
	movb	$0, -41(%rbp)
	cmpl	$256, -40(%rbp)
	jg	.L43
	movq	-64(%rbp), %rdx
	movq	-56(%rbp), %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	stack_spark__all_printable
	testb	%al, %al
	je	.L43
	movq	-72(%rbp), %rax
	movl	-40(%rbp), %edx
	movl	%edx, (%rax)
	movl	$0, -36(%rbp)
.L40:
	movl	-40(%rbp), %eax
	cmpl	-36(%rbp), %eax
	jle	.L33
	addl	$1, -36(%rbp)
	cmpl	$256, -36(%rbp)
	jle	.L34
	movl	$18, %esi
	movl	$.LC2, %edi
	call	__gnat_rcheck_CE_Index_Check
.L34:
	movl	-36(%rbp), %eax
	subl	$1, %eax
	movl	$0, %edx
	addl	%ebx, %eax
	jno	.L35
	movl	$1, %edx
.L35:
	movl	%eax, %ecx
	movl	%edx, %eax
	testl	%eax, %eax
	je	.L37
	movl	$18, %esi
	movl	$.LC2, %edi
	call	__gnat_rcheck_CE_Overflow_Check
.L37:
	movl	%ecx, %eax
	cmpl	%ebx, %eax
	jl	.L38
	cmpl	%r12d, %eax
	jle	.L39
.L38:
	movl	$18, %esi
	movl	$.LC2, %edi
	call	__gnat_rcheck_CE_Index_Check
.L39:
	movq	-64(%rbp), %rdx
	movl	-36(%rbp), %eax
	subl	$1, %eax
	addl	%ebx, %eax
	movslq	%eax, %rcx
	movl	-36(%rbp), %eax
	cltq
	subq	%r13, %rcx
	movzbl	(%rdx,%rcx), %ecx
	movq	-72(%rbp), %rdx
	movb	%cl, 3(%rdx,%rax)
	jmp	.L40
.L33:
	movb	$1, -41(%rbp)
.L43:
	nop
	movzbl	-41(%rbp), %eax
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	stack_spark__bof, .-stack_spark__bof
	.globl	stack_spark_E
	.data
	.align 2
	.type	stack_spark_E, @object
	.size	stack_spark_E, 2
stack_spark_E:
	.zero	2
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
