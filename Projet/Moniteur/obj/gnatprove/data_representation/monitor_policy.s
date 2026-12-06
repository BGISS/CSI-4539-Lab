	.file	"monitor_policy.adb"
	.text
	.align 2
	.globl	monitor_policy__command_kindH
	.type	monitor_policy__command_kindH, @function
monitor_policy__command_kindH:
.LFB2:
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
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	movq	-8(%rbp), %rdx
	movl	4(%rdx), %edx
	cmpl	%eax, %edx
	jl	.L2
	movl	%edx, %ecx
	subl	%eax, %ecx
	leal	1(%rcx), %r11d
	jmp	.L3
.L2:
	movl	$0, %r11d
.L3:
	movslq	%eax, %r9
	cmpl	%eax, %edx
	cmpl	%eax, %edx
	cmpl	%eax, %edx
	leal	-1(%rax), %r10d
	movl	$0, %esi
	movl	$0, %ecx
	movl	$0, %edx
.L11:
	testl	%edx, %edx
	jg	.L10
	movslq	%edx, %rax
	movl	command_kindP.3(,%rax,4), %eax
	cmpl	%eax, %r11d
	jl	.L10
	movq	-16(%rbp), %rax
	movslq	%edx, %rdi
	movl	command_kindP.3(,%rdi,4), %edi
	addl	%r10d, %edi
	movslq	%edi, %rdi
	subq	%r9, %rdi
	movzbl	(%rax,%rdi), %eax
	movzbl	%al, %r8d
	movslq	%edx, %rax
	movzbl	command_kindT1.2(%rax), %eax
	movzbl	%al, %eax
	imull	%r8d, %eax
	leal	(%rsi,%rax), %edi
	movslq	%edi, %rax
	imulq	$780903145, %rax, %rax
	shrq	$32, %rax
	movl	%eax, %esi
	sarl	%esi
	movl	%edi, %eax
	sarl	$31, %eax
	subl	%eax, %esi
	movl	%esi, %eax
	sall	$2, %eax
	addl	%esi, %eax
	addl	%eax, %eax
	addl	%esi, %eax
	movl	%edi, %esi
	subl	%eax, %esi
	movslq	%edx, %rax
	movzbl	command_kindT2.1(%rax), %eax
	movzbl	%al, %eax
	imull	%r8d, %eax
	leal	(%rcx,%rax), %edi
	movslq	%edi, %rax
	imulq	$780903145, %rax, %rax
	shrq	$32, %rax
	movl	%eax, %ecx
	sarl	%ecx
	movl	%edi, %eax
	sarl	$31, %eax
	subl	%eax, %ecx
	movl	%ecx, %eax
	sall	$2, %eax
	addl	%ecx, %eax
	addl	%eax, %eax
	addl	%ecx, %eax
	subl	%eax, %edi
	movl	%edi, %ecx
	addl	$1, %edx
	jmp	.L11
.L10:
	movslq	%esi, %rax
	movzbl	command_kindG.0(%rax), %eax
	movzbl	%al, %edx
	movslq	%ecx, %rax
	movzbl	command_kindG.0(%rax), %eax
	movzbl	%al, %eax
	leal	(%rdx,%rax), %ecx
	movslq	%ecx, %rax
	imulq	$1717986919, %rax, %rax
	shrq	$32, %rax
	movl	%eax, %edx
	sarl	%edx
	movl	%ecx, %eax
	sarl	$31, %eax
	subl	%eax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movl	%edx, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	monitor_policy__command_kindH, .-monitor_policy__command_kindH
	.align 2
	.globl	monitor_policy__requestIP
	.type	monitor_policy__requestIP, @function
monitor_policy__requestIP:
.LFB3:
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
.LFE3:
	.size	monitor_policy__requestIP, .-monitor_policy__requestIP
	.section	.rodata
.LC0:
	.ascii	"monitor_policy.ads"
	.zero	1
	.text
	.align 2
	.globl	monitor_policy__role_allows
	.type	monitor_policy__role_allows, @function
monitor_policy__role_allows:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movl	%edi, %edx
	movl	%esi, %eax
	movb	%dl, -4(%rbp)
	movb	%al, -8(%rbp)
	cmpb	$2, -4(%rbp)
	jbe	.L15
	movl	$23, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.L15:
	cmpb	$2, -4(%rbp)
	jbe	.L16
	movl	$23, %esi
	movl	$.LC0, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.L16:
	cmpb	$1, -4(%rbp)
	je	.L17
	cmpb	$2, -4(%rbp)
	jne	.L18
	cmpb	$0, -8(%rbp)
	sete	%al
	jmp	.L19
.L17:
	cmpb	$0, -8(%rbp)
	je	.L20
	cmpb	$1, -8(%rbp)
	jne	.L21
.L20:
	movl	$1, %eax
	jmp	.L19
.L21:
	movl	$0, %eax
	jmp	.L19
.L18:
	cmpb	$0, -8(%rbp)
	je	.L23
	cmpb	$1, -8(%rbp)
	je	.L23
	cmpb	$2, -8(%rbp)
	je	.L23
	cmpb	$3, -8(%rbp)
	jne	.L24
.L23:
	movl	$1, %eax
	jmp	.L19
.L24:
	movl	$0, %eax
.L19:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	monitor_policy__role_allows, .-monitor_policy__role_allows
	.align 2
	.globl	monitor_policy__is_allowed_by_policy
	.type	monitor_policy__is_allowed_by_policy, @function
monitor_policy__is_allowed_by_policy:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movw	%di, -2(%rbp)
	movzbl	-1(%rbp), %eax
	cmpb	$4, %al
	je	.L27
	movzbl	-1(%rbp), %eax
	movzbl	%al, %edx
	movzbl	-2(%rbp), %eax
	movzbl	%al, %eax
	movl	%edx, %esi
	movl	%eax, %edi
	call	monitor_policy__role_allows
	testb	%al, %al
	je	.L27
	movl	$1, %eax
	jmp	.L29
.L27:
	movl	$0, %eax
.L29:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	monitor_policy__is_allowed_by_policy, .-monitor_policy__is_allowed_by_policy
	.align 2
	.globl	monitor_policy__decide
	.type	monitor_policy__decide, @function
monitor_policy__decide:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movw	%di, -2(%rbp)
	movzwl	-2(%rbp), %eax
	movl	%eax, %edi
	call	monitor_policy__is_allowed_by_policy
	testb	%al, %al
	je	.L31
	movl	$0, %eax
	jmp	.L32
.L31:
	movl	$1, %eax
.L32:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	monitor_policy__decide, .-monitor_policy__decide
	.globl	monitor_policy_E
	.data
	.align 2
	.type	monitor_policy_E, @object
	.size	monitor_policy_E, 2
monitor_policy_E:
	.zero	2
	.globl	monitor_policy__roleS
	.section	.rodata
	.align 16
	.type	monitor_policy__roleS, @object
	.size	monitor_policy__roleS, 18
monitor_policy__roleS:
	.ascii	"ADMINOPERATORGUEST"
	.globl	monitor_policy__roleN
	.align 4
	.type	monitor_policy__roleN, @object
	.size	monitor_policy__roleN, 4
monitor_policy__roleN:
	.byte	1
	.byte	6
	.byte	14
	.byte	19
	.globl	monitor_policy__command_kindS
	.align 32
	.type	monitor_policy__command_kindS, @object
	.size	monitor_policy__command_kindS, 45
monitor_policy__command_kindS:
	.ascii	"VIEW_STATUSLIST_LOGSSET_CONFIGSHUTDOWNUNKNOWN"
	.globl	monitor_policy__command_kindN
	.align 8
	.type	monitor_policy__command_kindN, @object
	.size	monitor_policy__command_kindN, 8
monitor_policy__command_kindN:
	.byte	1
	.byte	12
	.byte	21
	.byte	31
	.byte	39
	.byte	46
	.zero	2
	.globl	monitor_policy__decisionS
	.align 16
	.type	monitor_policy__decisionS, @object
	.size	monitor_policy__decisionS, 16
monitor_policy__decisionS:
	.ascii	"ALLOWDENY"
	.zero	7
	.globl	monitor_policy__decisionN
	.align 4
	.type	monitor_policy__decisionN, @object
	.size	monitor_policy__decisionN, 4
monitor_policy__decisionN:
	.byte	1
	.byte	6
	.byte	10
	.zero	1
	.align 4
	.type	command_kindP.3, @object
	.size	command_kindP.3, 4
command_kindP.3:
	.long	3
	.type	command_kindT1.2, @object
	.size	command_kindT1.2, 1
command_kindT1.2:
	.byte	3
	.type	command_kindT2.1, @object
	.size	command_kindT2.1, 1
command_kindT2.1:
	.byte	9
	.align 16
	.type	command_kindG.0, @object
	.size	command_kindG.0, 16
command_kindG.0:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	4
	.byte	0
	.byte	3
	.byte	0
	.byte	1
	.byte	0
	.byte	1
	.zero	5
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
