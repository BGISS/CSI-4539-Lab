	.file	"rate_limiter.adb"
	.text
	.align 2
	.globl	rate_limiter__client_stateIP
	.type	rate_limiter__client_stateIP, @function
rate_limiter__client_stateIP:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movl	$0, -8(%rbp)
	movl	$0, -4(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	rate_limiter__client_stateIP, .-rate_limiter__client_stateIP
	.align 2
	.globl	rate_limiter__Tlimiter_arrayBIP
	.type	rate_limiter__Tlimiter_arrayBIP, @function
rate_limiter__Tlimiter_arrayBIP:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$24, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%rdi, %rax
	movq	%rsi, %rcx
	movq	%rax, %rax
	movl	$0, %edx
	movq	%rcx, %rdx
	movq	%rax, -64(%rbp)
	movq	%rdx, -56(%rbp)
	movq	-56(%rbp), %rax
	movl	(%rax), %eax
	movslq	%eax, %r13
	movq	-56(%rbp), %rax
	movl	4(%rax), %edx
	movq	-56(%rbp), %rax
	movl	(%rax), %eax
	cmpl	%eax, %edx
	movq	-56(%rbp), %rax
	movl	4(%rax), %edx
	movq	-56(%rbp), %rax
	movl	(%rax), %eax
	cmpl	%eax, %edx
	movq	-56(%rbp), %rax
	movl	4(%rax), %edx
	movq	-56(%rbp), %rax
	movl	(%rax), %eax
	cmpl	%eax, %edx
	movq	-56(%rbp), %rax
	movl	(%rax), %ebx
	movq	-56(%rbp), %rax
	movl	4(%rax), %r12d
	cmpl	%r12d, %ebx
	jg	.L2
.L10:
	movq	-64(%rbp), %r14
	movslq	%ebx, %rax
	subq	%r13, %rax
	movq	%rax, %r15
	call	rate_limiter__client_stateIP
	movq	%rax, (%r14,%r15,8)
	cmpl	%r12d, %ebx
	je	.L2
	addl	$1, %ebx
	jmp	.L10
.L2:
	addq	$24, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	rate_limiter__Tlimiter_arrayBIP, .-rate_limiter__Tlimiter_arrayBIP
	.section	.rodata
.LC0:
	.ascii	"rate_limiter.adb"
	.zero	1
	.text
	.align 2
	.globl	rate_limiter__check_and_update
	.type	rate_limiter__check_and_update, @function
rate_limiter__check_and_update:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -24(%rbp)
	movl	%esi, -28(%rbp)
	movl	%edx, -32(%rbp)
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	subq	$1, %rdx
	movl	(%rax,%rdx,8), %eax
	cmpl	%eax, -32(%rbp)
	je	.L13
	cmpl	$0, -28(%rbp)
	je	.L14
	movl	-28(%rbp), %eax
	cmpl	$16, %eax
	jbe	.L15
.L14:
	movl	$12, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.L15:
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	leaq	-1(%rdx), %rcx
	movl	-32(%rbp), %edx
	movl	%edx, (%rax,%rcx,8)
	cmpl	$0, -28(%rbp)
	je	.L16
	movl	-28(%rbp), %eax
	cmpl	$16, %eax
	jbe	.L17
.L16:
	movl	$13, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.L17:
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	subq	$1, %rdx
	movl	$0, 4(%rax,%rdx,8)
.L13:
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	subq	$1, %rdx
	movl	4(%rax,%rdx,8), %eax
	cmpl	$10, %eax
	jg	.L18
	cmpl	$0, -28(%rbp)
	je	.L19
	movl	-28(%rbp), %eax
	cmpl	$16, %eax
	jbe	.L20
.L19:
	movl	$20, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.L20:
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	subq	$1, %rdx
	movl	4(%rax,%rdx,8), %eax
	addl	$1, %eax
	testl	%eax, %eax
	js	.L21
	cmpl	$11, %eax
	jle	.L22
.L21:
	movl	$20, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Range_Check
.L22:
	movl	-28(%rbp), %edx
	movslq	%edx, %rcx
	movq	-24(%rbp), %rdx
	subq	$1, %rcx
	movl	%eax, 4(%rdx,%rcx,8)
.L18:
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	subq	$1, %rdx
	movl	4(%rax,%rdx,8), %eax
	cmpl	$10, %eax
	setle	%al
	movb	%al, -1(%rbp)
	nop
	movzbl	-1(%rbp), %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	rate_limiter__check_and_update, .-rate_limiter__check_and_update
	.globl	rate_limiter_E
	.data
	.align 2
	.type	rate_limiter_E, @object
	.size	rate_limiter_E, 2
rate_limiter_E:
	.zero	2
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
