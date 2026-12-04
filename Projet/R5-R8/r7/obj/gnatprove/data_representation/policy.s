	.file	"policy.adb"
	.text
	.align 2
	.globl	policy__conn_stateH
	.type	policy__conn_stateH, @function
policy__conn_stateH:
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
	movl	$0, %eax
.L11:
	testl	%eax, %eax
	jg	.L10
	movslq	%eax, %rdx
	movl	conn_stateP.7(,%rdx,4), %edx
	cmpl	%edx, %r11d
	jl	.L10
	movq	-16(%rbp), %rdx
	movslq	%eax, %rdi
	movl	conn_stateP.7(,%rdi,4), %edi
	addl	%r10d, %edi
	movslq	%edi, %rdi
	subq	%r9, %rdi
	movzbl	(%rdx,%rdi), %edx
	movzbl	%dl, %r8d
	movslq	%eax, %rdx
	movzbl	conn_stateT1.6(%rdx), %edx
	movzbl	%dl, %edx
	imull	%r8d, %edx
	leal	(%rsi,%rdx), %edi
	movslq	%edi, %rdx
	imulq	$1717986919, %rdx, %rdx
	shrq	$32, %rdx
	movl	%edx, %esi
	sarl	$2, %esi
	movl	%edi, %edx
	sarl	$31, %edx
	subl	%edx, %esi
	movl	%esi, %edx
	sall	$2, %edx
	addl	%esi, %edx
	addl	%edx, %edx
	movl	%edi, %esi
	subl	%edx, %esi
	movslq	%eax, %rdx
	movzbl	conn_stateT2.5(%rdx), %edx
	movzbl	%dl, %edx
	imull	%r8d, %edx
	leal	(%rcx,%rdx), %edi
	movslq	%edi, %rdx
	imulq	$1717986919, %rdx, %rdx
	shrq	$32, %rdx
	movl	%edx, %ecx
	sarl	$2, %ecx
	movl	%edi, %edx
	sarl	$31, %edx
	subl	%edx, %ecx
	movl	%ecx, %edx
	sall	$2, %edx
	addl	%ecx, %edx
	addl	%edx, %edx
	movl	%edi, %ecx
	subl	%edx, %ecx
	addl	$1, %eax
	jmp	.L11
.L10:
	movslq	%esi, %rax
	movzbl	conn_stateG.4(%rax), %edx
	movslq	%ecx, %rax
	movzbl	conn_stateG.4(%rax), %eax
	addl	%edx, %eax
	movzbl	%al, %eax
	andl	$3, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	policy__conn_stateH, .-policy__conn_stateH
	.align 2
	.globl	policy__protocolH
	.type	policy__protocolH, @function
policy__protocolH:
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
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	movq	-8(%rbp), %rdx
	movl	4(%rdx), %edx
	cmpl	%eax, %edx
	jl	.L14
	movl	%edx, %ecx
	subl	%eax, %ecx
	leal	1(%rcx), %r11d
	jmp	.L15
.L14:
	movl	$0, %r11d
.L15:
	movslq	%eax, %r9
	cmpl	%eax, %edx
	cmpl	%eax, %edx
	cmpl	%eax, %edx
	leal	-1(%rax), %r10d
	movl	$0, %ecx
	movl	$0, %edx
	movl	$0, %eax
.L23:
	testl	%eax, %eax
	jg	.L22
	movslq	%eax, %rsi
	movl	protocolP.3(,%rsi,4), %esi
	cmpl	%esi, %r11d
	jl	.L22
	movq	-16(%rbp), %rsi
	movslq	%eax, %rdi
	movl	protocolP.3(,%rdi,4), %edi
	addl	%r10d, %edi
	movslq	%edi, %rdi
	subq	%r9, %rdi
	movzbl	(%rsi,%rdi), %esi
	movzbl	%sil, %r8d
	movslq	%eax, %rsi
	movzbl	protocolT1.2(%rsi), %esi
	movzbl	%sil, %esi
	imull	%r8d, %esi
	leal	(%rcx,%rsi), %edi
	movslq	%edi, %rcx
	imulq	$954437177, %rcx, %rcx
	shrq	$32, %rcx
	sarl	%ecx
	movl	%edi, %esi
	sarl	$31, %esi
	subl	%esi, %ecx
	movl	%ecx, %esi
	sall	$3, %esi
	addl	%ecx, %esi
	subl	%esi, %edi
	movl	%edi, %ecx
	movslq	%eax, %rsi
	movzbl	protocolT2.1(%rsi), %esi
	movzbl	%sil, %esi
	imull	%r8d, %esi
	leal	(%rdx,%rsi), %edi
	movslq	%edi, %rdx
	imulq	$954437177, %rdx, %rdx
	shrq	$32, %rdx
	sarl	%edx
	movl	%edi, %esi
	sarl	$31, %esi
	subl	%esi, %edx
	movl	%edx, %esi
	sall	$3, %esi
	addl	%edx, %esi
	subl	%esi, %edi
	movl	%edi, %edx
	addl	$1, %eax
	jmp	.L23
.L22:
	movslq	%ecx, %rax
	movzbl	protocolG.0(%rax), %ecx
	movslq	%edx, %rax
	movzbl	protocolG.0(%rax), %eax
	addl	%ecx, %eax
	movzbl	%al, %eax
	andl	$3, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	policy__protocolH, .-policy__protocolH
	.align 2
	.globl	policy__requestIP
	.type	policy__requestIP, @function
policy__requestIP:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	-24(%rbp), %rax
	movq	%rax, -12(%rbp)
	movl	-16(%rbp), %eax
	movl	%eax, -4(%rbp)
	movq	-12(%rbp), %rax
	movl	-4(%rbp), %ecx
	movq	%rcx, %rdx
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	policy__requestIP, .-policy__requestIP
	.align 2
	.globl	policy__allows_return
	.type	policy__allows_return, @function
policy__allows_return:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, %rdx
	movl	%esi, %eax
	movq	%rdx, -16(%rbp)
	movl	%eax, -8(%rbp)
	movzbl	-8(%rbp), %eax
	cmpb	$1, %al
	je	.L27
	movzbl	-8(%rbp), %eax
	cmpb	$2, %al
	jne	.L28
.L27:
	movl	$1, %eax
	jmp	.L30
.L28:
	movl	$0, %eax
.L30:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	policy__allows_return, .-policy__allows_return
	.align 2
	.globl	policy__allows_published_service
	.type	policy__allows_published_service, @function
policy__allows_published_service:
.LFB6:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, %rdx
	movl	%esi, %eax
	movq	%rdx, -16(%rbp)
	movl	%eax, -8(%rbp)
	movzbl	-16(%rbp), %eax
	testb	%al, %al
	jne	.L32
	movzbl	-15(%rbp), %eax
	cmpb	$1, %al
	jne	.L32
	movzbl	-14(%rbp), %eax
	testb	%al, %al
	je	.L32
	movzbl	-13(%rbp), %eax
	testb	%al, %al
	jne	.L32
	movl	-12(%rbp), %eax
	cmpl	$23, %eax
	jne	.L32
	movzbl	-8(%rbp), %eax
	testb	%al, %al
	jne	.L32
	movl	$1, %eax
	jmp	.L34
.L32:
	movl	$0, %eax
.L34:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	policy__allows_published_service, .-policy__allows_published_service
	.align 2
	.globl	policy__allows_internal_egress
	.type	policy__allows_internal_egress, @function
policy__allows_internal_egress:
.LFB7:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, %rdx
	movl	%esi, %eax
	movq	%rdx, -16(%rbp)
	movl	%eax, -8(%rbp)
	movzbl	-16(%rbp), %eax
	cmpb	$1, %al
	jne	.L36
	movzbl	-15(%rbp), %eax
	testb	%al, %al
	jne	.L36
	movzbl	-8(%rbp), %eax
	testb	%al, %al
	jne	.L36
	movl	$1, %eax
	jmp	.L38
.L36:
	movl	$0, %eax
.L38:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	policy__allows_internal_egress, .-policy__allows_internal_egress
	.align 2
	.globl	policy__is_allowed_by_policy
	.type	policy__is_allowed_by_policy, @function
policy__is_allowed_by_policy:
.LFB8:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, %rdx
	movl	%esi, %eax
	movq	%rdx, -16(%rbp)
	movl	%eax, -8(%rbp)
	movq	-16(%rbp), %rdx
	movl	-8(%rbp), %eax
	movq	%rdx, %rdi
	movl	%eax, %esi
	call	policy__allows_return
	testb	%al, %al
	jne	.L40
	movq	-16(%rbp), %rdx
	movl	-8(%rbp), %eax
	movq	%rdx, %rdi
	movl	%eax, %esi
	call	policy__allows_published_service
	testb	%al, %al
	jne	.L40
	movq	-16(%rbp), %rdx
	movl	-8(%rbp), %eax
	movq	%rdx, %rdi
	movl	%eax, %esi
	call	policy__allows_internal_egress
	testb	%al, %al
	je	.L41
.L40:
	movl	$1, %eax
	jmp	.L43
.L41:
	movl	$0, %eax
.L43:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	policy__is_allowed_by_policy, .-policy__is_allowed_by_policy
	.align 2
	.globl	policy__decide
	.type	policy__decide, @function
policy__decide:
.LFB9:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, %rdx
	movl	%esi, %eax
	movq	%rdx, -16(%rbp)
	movl	%eax, -8(%rbp)
	movq	-16(%rbp), %rdx
	movl	-8(%rbp), %eax
	movq	%rdx, %rdi
	movl	%eax, %esi
	call	policy__allows_return
	testb	%al, %al
	je	.L45
	movl	$0, %eax
	jmp	.L46
.L45:
	movzbl	-8(%rbp), %eax
	cmpb	$3, %al
	jne	.L47
	movl	$1, %eax
	jmp	.L46
.L47:
	movq	-16(%rbp), %rdx
	movl	-8(%rbp), %eax
	movq	%rdx, %rdi
	movl	%eax, %esi
	call	policy__allows_published_service
	testb	%al, %al
	je	.L48
	movl	$0, %eax
	jmp	.L46
.L48:
	movq	-16(%rbp), %rdx
	movl	-8(%rbp), %eax
	movq	%rdx, %rdi
	movl	%eax, %esi
	call	policy__allows_internal_egress
	testb	%al, %al
	je	.L49
	movl	$0, %eax
	jmp	.L46
.L49:
	movl	$1, %eax
.L46:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE9:
	.size	policy__decide, .-policy__decide
	.globl	policy_E
	.data
	.align 2
	.type	policy_E, @object
	.size	policy_E, 2
policy_E:
	.zero	2
	.globl	policy__conn_stateS
	.section	.rodata
	.align 32
	.type	policy__conn_stateS, @object
	.size	policy__conn_stateS, 33
policy__conn_stateS:
	.ascii	"NEW_CONNESTABLISHEDRELATEDINVALID"
	.globl	policy__conn_stateN
	.align 8
	.type	policy__conn_stateN, @object
	.size	policy__conn_stateN, 8
policy__conn_stateN:
	.byte	1
	.byte	9
	.byte	20
	.byte	27
	.byte	34
	.zero	3
	.globl	policy__zoneS
	.align 8
	.type	policy__zoneS, @object
	.size	policy__zoneS, 8
policy__zoneS:
	.ascii	"EXTINT"
	.zero	2
	.globl	policy__zoneN
	.align 4
	.type	policy__zoneN, @object
	.size	policy__zoneN, 4
policy__zoneN:
	.byte	1
	.byte	4
	.byte	7
	.zero	1
	.globl	policy__protocolS
	.align 32
	.type	policy__protocolS, @object
	.size	policy__protocolS, 39
policy__protocolS:
	.ascii	"PROTO_TCPPROTO_UDPPROTO_ICMPPROTO_OTHER"
	.globl	policy__protocolN
	.align 8
	.type	policy__protocolN, @object
	.size	policy__protocolN, 8
policy__protocolN:
	.byte	1
	.byte	10
	.byte	19
	.byte	29
	.byte	40
	.zero	3
	.globl	policy__decisionS
	.align 16
	.type	policy__decisionS, @object
	.size	policy__decisionS, 16
policy__decisionS:
	.ascii	"ALLOWDENY"
	.zero	7
	.globl	policy__decisionN
	.align 4
	.type	policy__decisionN, @object
	.size	policy__decisionN, 4
policy__decisionN:
	.byte	1
	.byte	6
	.byte	10
	.zero	1
	.align 4
	.type	conn_stateP.7, @object
	.size	conn_stateP.7, 4
conn_stateP.7:
	.long	1
	.type	conn_stateT1.6, @object
	.size	conn_stateT1.6, 1
conn_stateT1.6:
	.byte	5
	.type	conn_stateT2.5, @object
	.size	conn_stateT2.5, 1
conn_stateT2.5:
	.byte	1
	.align 16
	.type	conn_stateG.4, @object
	.size	conn_stateG.4, 16
conn_stateG.4:
	.byte	0
	.byte	0
	.byte	2
	.byte	3
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	1
	.zero	6
	.align 4
	.type	protocolP.3, @object
	.size	protocolP.3, 4
protocolP.3:
	.long	7
	.type	protocolT1.2, @object
	.size	protocolT1.2, 1
protocolT1.2:
	.byte	4
	.type	protocolT2.1, @object
	.size	protocolT2.1, 1
protocolT2.1:
	.byte	6
	.align 16
	.type	protocolG.0, @object
	.size	protocolG.0, 16
protocolG.0:
	.byte	0
	.byte	3
	.byte	0
	.byte	0
	.byte	2
	.byte	0
	.byte	0
	.byte	1
	.byte	0
	.zero	7
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
