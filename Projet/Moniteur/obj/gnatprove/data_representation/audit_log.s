	.file	"audit_log.adb"
	.text
	.align 2
	.globl	audit_log__entry_kindIP
	.type	audit_log__entry_kindIP, @function
audit_log__entry_kindIP:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movzwl	-2(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	audit_log__entry_kindIP, .-audit_log__entry_kindIP
	.align 2
	.globl	audit_log__Tlog_arrayBIP
	.type	audit_log__Tlog_arrayBIP, @function
audit_log__Tlog_arrayBIP:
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
	.size	audit_log__Tlog_arrayBIP, .-audit_log__Tlog_arrayBIP
	.align 2
	.globl	audit_log__log_stateIP
	.type	audit_log__log_stateIP, @function
audit_log__log_stateIP:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	$0, 512(%rax)
	movq	-8(%rbp), %rax
	movl	$0, 516(%rax)
	movq	-8(%rbp), %rax
	movb	$0, 520(%rax)
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	audit_log__log_stateIP, .-audit_log__log_stateIP
	.section	.rodata
.LC0:
	.ascii	"audit_log.adb"
	.zero	1
	.text
	.align 2
	.globl	audit_log__record_decision
	.type	audit_log__record_decision, @function
audit_log__record_decision:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movl	%esi, %ecx
	movl	%edx, %eax
	movl	%ecx, %edx
	movb	%dl, -12(%rbp)
	movb	%al, -16(%rbp)
	movq	-8(%rbp), %rax
	movl	512(%rax), %eax
	movl	%eax, %edx
	cmpl	$255, %edx
	jbe	.L7
	movl	$10, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.L7:
	cltq
	movq	-8(%rbp), %rdx
	movzbl	-12(%rbp), %ecx
	movb	%cl, (%rdx,%rax,2)
	movq	-8(%rbp), %rdx
	movzbl	-16(%rbp), %ecx
	movb	%cl, 1(%rdx,%rax,2)
	movq	-8(%rbp), %rax
	movl	516(%rax), %eax
	cmpl	$256, %eax
	jne	.L8
	movq	-8(%rbp), %rax
	movb	$1, 520(%rax)
	jmp	.L9
.L8:
	movq	-8(%rbp), %rax
	movl	516(%rax), %eax
	addl	$1, %eax
	testl	%eax, %eax
	js	.L10
	cmpl	$256, %eax
	jle	.L11
.L10:
	movl	$15, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Range_Check
.L11:
	movq	-8(%rbp), %rdx
	movl	%eax, 516(%rdx)
.L9:
	movq	-8(%rbp), %rax
	movl	512(%rax), %eax
	cmpl	$255, %eax
	je	.L12
	movq	-8(%rbp), %rax
	movl	512(%rax), %eax
	addl	$1, %eax
	testl	%eax, %eax
	js	.L13
	cmpl	$255, %eax
	jle	.L15
.L13:
	movl	$18, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Range_Check
.L12:
	movl	$0, %eax
.L15:
	movq	-8(%rbp), %rdx
	movl	%eax, 512(%rdx)
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	audit_log__record_decision, .-audit_log__record_decision
	.globl	audit_log_E
	.data
	.align 2
	.type	audit_log_E, @object
	.size	audit_log_E, 2
audit_log_E:
	.zero	2
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
