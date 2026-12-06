	.file	"main.adb"
	.text
	.section	.rodata
.LC12:
	.ascii	"\""
	.align 8
.LC13:
	.ascii	"REJETE a M1 (longueur ou caracteres) : \""
	.align 8
.LC14:
	.ascii	"REJETE a M4 (debit depasse) pour client"
.LC15:
	.ascii	"main.adb"
	.zero	1
.LC16:
	.ascii	"\" : "
.LC17:
	.ascii	"Decision pour \""
	.align 8
.LC6:
	.long	1
	.long	1
	.align 8
.LC7:
	.long	1
	.long	40
	.align 8
.LC0:
	.long	1
	.long	11
	.align 8
.LC8:
	.long	1
	.long	39
	.align 8
.LC9:
	.long	1
	.long	50
	.align 8
.LC10:
	.long	1
	.long	4
	.align 8
.LC11:
	.long	1
	.long	15
	.text
	.align 2
	.type	main__try.0, @function
main__try.0:
.LFB2:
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
	subq	$456, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%rdi, %rax
	movq	%rsi, %r11
	movq	%rax, %rsi
	movl	$0, %edi
	movq	%r11, %rdi
	movq	%rsi, -256(%rbp)
	movq	%rdi, -248(%rbp)
	movl	%edx, %eax
	movl	%ecx, %edx
	movl	%r8d, -268(%rbp)
	movl	%r9d, -272(%rbp)
	movb	%al, -260(%rbp)
	movl	%edx, %eax
	movb	%al, -264(%rbp)
	movq	%r10, %r12
	movq	%r10, -280(%rbp)
	movq	-248(%rbp), %rax
	movl	(%rax), %ecx
	movq	-248(%rbp), %rax
	movl	4(%rax), %eax
	cmpl	%ecx, %eax
	jl	.L2
	movl	%eax, %edx
	subl	%ecx, %edx
	leal	1(%rdx), %r13d
	jmp	.L3
.L2:
	movl	$0, %r13d
.L3:
	cmpl	%ecx, %eax
	cmpl	%ecx, %eax
	cmpl	%ecx, %eax
	leaq	652(%r12), %rdx
	movq	-256(%rbp), %rcx
	movq	-248(%rbp), %rax
	movq	%rcx, %rdi
	movq	%rax, %rsi
	call	stack_spark__bof
	movb	%al, 913(%r12)
	movzbl	913(%r12), %eax
	xorl	$1, %eax
	testb	%al, %al
	je	.L10
	movq	%rsp, %rax
	movq	%rax, %rbx
	leal	40(%r13), %eax
	addl	$1, %eax
	movl	%eax, -76(%rbp)
	movl	-76(%rbp), %eax
	cltq
	movq	%rax, -88(%rbp)
	movl	-76(%rbp), %eax
	cltq
	movl	$16, %edx
	subq	$1, %rdx
	addq	%rdx, %rax
	movl	$16, %ecx
	movl	$0, %edx
	divq	%rcx
	imulq	$16, %rax, %rax
	subq	%rax, %rsp
	movq	%rsp, %rax
	movq	%rax, -96(%rbp)
	movq	$.LC12, -496(%rbp)
	movq	$.LC6, -488(%rbp)
	movq	$.LC13, -480(%rbp)
	movq	$.LC7, -472(%rbp)
	movq	-96(%rbp), %rax
	movq	%rax, -464(%rbp)
	movl	$1, -152(%rbp)
	movl	-76(%rbp), %eax
	movl	%eax, -148(%rbp)
	leaq	-152(%rbp), %rax
	movq	%rax, -456(%rbp)
	movq	-256(%rbp), %rax
	movq	-248(%rbp), %rdx
	movq	-464(%rbp), %r9
	movq	-456(%rbp), %r10
	movq	%r9, %rdi
	movq	%r10, %rsi
	pushq	-488(%rbp)
	pushq	-496(%rbp)
	movq	%rax, %r8
	movq	%rdx, %r9
	movq	-480(%rbp), %rdx
	movq	-472(%rbp), %rcx
	call	system__concat_3__str_concat_3
	addq	$16, %rsp
	movq	-96(%rbp), %r14
	movl	$1, -144(%rbp)
	movl	-76(%rbp), %eax
	movl	%eax, -140(%rbp)
	leaq	-144(%rbp), %rax
	movq	%rax, %r15
	movq	%r14, %rdx
	movq	%r15, %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	ada__text_io__put_line__2
	movq	%rbx, %rsp
	movzbl	-264(%rbp), %eax
	leaq	128(%r12), %rcx
	movl	$1, %edx
	movl	%eax, %esi
	movq	%rcx, %rdi
	call	audit_log__record_decision
	jmp	.L1
.L10:
	movq	%r12, %rcx
	movl	-272(%rbp), %edx
	movl	-268(%rbp), %eax
	movl	%eax, %esi
	movq	%rcx, %rdi
	call	rate_limiter__check_and_update
	movb	%al, 912(%r12)
	movzbl	912(%r12), %eax
	xorl	$1, %eax
	testb	%al, %al
	je	.L12
	leaq	-176(%rbp), %rax
	movq	%rax, -448(%rbp)
	movq	$.LC0, -440(%rbp)
	movq	-448(%rbp), %rax
	movq	-440(%rbp), %rdx
	movq	%rax, %rcx
	movl	-268(%rbp), %eax
	movq	%rcx, %rsi
	movl	%eax, %edi
	call	system__img_int__impl__image_integer
	movl	$0, %edx
	testl	%eax, %eax
	cmovns	%eax, %edx
	leal	39(%rdx), %ebx
	leaq	-176(%rbp), %rdx
	movq	%rdx, -432(%rbp)
	movl	$1, -136(%rbp)
	movl	%eax, -132(%rbp)
	leaq	-136(%rbp), %rax
	movq	%rax, -424(%rbp)
	movq	$.LC14, -416(%rbp)
	movq	$.LC8, -408(%rbp)
	leaq	-240(%rbp), %rax
	movq	%rax, -400(%rbp)
	movq	$.LC9, -392(%rbp)
	movq	-400(%rbp), %rax
	movq	-392(%rbp), %rdx
	movq	%rax, %rsi
	movq	%rdx, %rax
	movq	-432(%rbp), %r8
	movq	-424(%rbp), %r9
	movq	-416(%rbp), %rdx
	movq	-408(%rbp), %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	system__concat_2__str_concat_2
	cmpl	$50, %ebx
	jle	.L13
	movl	$33, %esi
	movl	$.LC15, %edi
	call	__gnat_rcheck_CE_Range_Check
.L13:
	leaq	-240(%rbp), %rax
	movq	%rax, -384(%rbp)
	movl	$1, -128(%rbp)
	movl	%ebx, -124(%rbp)
	leaq	-128(%rbp), %rax
	movq	%rax, -376(%rbp)
	movq	-384(%rbp), %rbx
	movq	-376(%rbp), %rsi
	movq	%rbx, %rdx
	movq	%rsi, %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	ada__text_io__put_line__2
	movzbl	-264(%rbp), %eax
	leaq	128(%r12), %rcx
	movl	$1, %edx
	movl	%eax, %esi
	movq	%rcx, %rdi
	call	audit_log__record_decision
	jmp	.L1
.L12:
	movzbl	-260(%rbp), %eax
	movb	%al, -154(%rbp)
	movzbl	-264(%rbp), %eax
	movb	%al, -153(%rbp)
	movzwl	-154(%rbp), %eax
	movl	%eax, %edi
	call	monitor_policy__decide
	movb	%al, -49(%rbp)
	movq	%rsp, %rax
	movq	%rax, %rbx
	movzbl	-49(%rbp), %eax
	cmpb	$1, %al
	jbe	.L14
	movl	$41, %esi
	movl	$.LC15, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.L14:
	movzbl	%al, %edx
	movslq	%edx, %rax
	movzbl	monitor_policy__decisionN(%rax), %eax
	movsbl	%al, %esi
	leal	1(%rdx), %eax
	cltq
	movzbl	monitor_policy__decisionN(%rax), %eax
	movsbl	%al, %edi
	cmpl	%esi, %edi
	cmpl	%esi, %edi
	cmpl	%esi, %edi
	leal	15(%r13), %eax
	leal	4(%rax), %ecx
	movl	%edi, %edx
	subl	%esi, %edx
	movl	$0, %eax
	testl	%edx, %edx
	cmovns	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, -56(%rbp)
	movl	-56(%rbp), %eax
	cltq
	movq	%rax, -64(%rbp)
	movl	-56(%rbp), %eax
	movslq	%eax, %rdx
	movl	$16, %eax
	subq	$1, %rax
	addq	%rdx, %rax
	movl	$16, %ecx
	movl	$0, %edx
	divq	%rcx
	imulq	$16, %rax, %rax
	subq	%rax, %rsp
	movq	%rsp, %rax
	movq	%rax, -72(%rbp)
	movslq	%esi, %rax
	subq	$1, %rax
	addq	$monitor_policy__decisionS, %rax
	movq	%rax, -368(%rbp)
	movl	$1, -120(%rbp)
	movl	%edi, %eax
	subl	%esi, %eax
	movl	%eax, -116(%rbp)
	leaq	-120(%rbp), %rax
	movq	%rax, -360(%rbp)
	movq	$.LC16, -352(%rbp)
	movq	$.LC10, -344(%rbp)
	movq	$.LC17, -336(%rbp)
	movq	$.LC11, -328(%rbp)
	movq	-72(%rbp), %rax
	movq	%rax, -320(%rbp)
	movl	$1, -112(%rbp)
	movl	-56(%rbp), %eax
	movl	%eax, -108(%rbp)
	leaq	-112(%rbp), %rax
	movq	%rax, -312(%rbp)
	movq	-256(%rbp), %rax
	movq	-248(%rbp), %rdx
	movq	-320(%rbp), %r8
	movq	-312(%rbp), %r9
	movq	%r8, %rdi
	movq	%r9, %rsi
	pushq	-360(%rbp)
	pushq	-368(%rbp)
	pushq	-344(%rbp)
	pushq	-352(%rbp)
	movq	%rax, %r8
	movq	%rdx, %r9
	movq	-336(%rbp), %rdx
	movq	-328(%rbp), %rcx
	call	system__concat_4__str_concat_4
	addq	$32, %rsp
	movq	-72(%rbp), %rax
	movq	%rax, -304(%rbp)
	movl	$1, -104(%rbp)
	movl	-56(%rbp), %eax
	movl	%eax, -100(%rbp)
	leaq	-104(%rbp), %rax
	movq	%rax, -296(%rbp)
	movq	-304(%rbp), %rsi
	movq	-296(%rbp), %rdi
	movq	%rsi, %rdx
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	ada__text_io__put_line__2
	movq	%rbx, %rsp
	movzbl	-49(%rbp), %edx
	movzbl	-264(%rbp), %eax
	leaq	128(%r12), %rcx
	movl	%eax, %esi
	movq	%rcx, %rdi
	call	audit_log__record_decision
	nop
.L1:
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	main__try.0, .-main__try.0
	.section	.rodata
.LC18:
	.ascii	"view_status"
.LC19:
	.ascii	"shutdown"
.LC20:
	.ascii	"Nombre d'entrees au journal : "
.LC21:
	.ascii	"Debordement signale : "
	.align 8
.LC1:
	.long	1
	.long	8
	.align 8
.LC2:
	.long	1
	.long	30
	.align 8
.LC3:
	.long	1
	.long	41
	.align 8
.LC4:
	.long	1
	.long	22
	.align 8
.LC5:
	.long	1
	.long	27
	.text
	.align 2
	.globl	_ada_main
	.type	_ada_main, @function
_ada_main:
.LFB1:
	.cfi_startproc
	.cfi_personality 0x3,__gnat_personality_v0
	.cfi_lsda 0x3,.LLSDA1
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
.LEHB0:
	subq	$1240, %rsp
.LEHE0:
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	leaq	16(%rbp), %rax
	movq	%rax, -88(%rbp)
	leaq	-1008(%rbp), %rax
	addq	$652, %rax
	movq	%rax, %rdi
.LEHB1:
	call	stack_spark__safe_bufferIP
	leaq	-1008(%rbp), %rax
	subq	$-128, %rax
	movq	%rax, %rdi
	call	audit_log__log_stateIP
	leaq	-1008(%rbp), %rsi
	movl	$0, %eax
	movl	$16, %edx
	movq	%rsi, %rdi
	movq	%rdx, %rcx
	rep stosq
	movl	$.LC18, %r12d
	movl	$.LC0, %r13d
	movq	%r12, %rdi
	movq	%r13, %rsi
	leaq	-1008(%rbp), %rax
	movq	%rax, %r10
	movl	$1, %r9d
	movl	$1, %r8d
	movl	$0, %ecx
	movl	$2, %edx
	call	main__try.0
	movl	$.LC19, %r14d
	movl	$.LC1, %r15d
	movq	%r14, %rdi
	movq	%r15, %rsi
	leaq	-1008(%rbp), %rax
	movq	%rax, %r10
	movl	$1, %r9d
	movl	$1, %r8d
	movl	$3, %ecx
	movl	$2, %edx
	call	main__try.0
	movq	$.LC19, -1264(%rbp)
	movq	$.LC1, -1256(%rbp)
	movq	-1264(%rbp), %rax
	movq	-1256(%rbp), %rdx
	movq	%rax, %rdi
	movq	%rdx, %rsi
	leaq	-1008(%rbp), %rax
	movq	%rax, %r10
	movl	$1, %r9d
	movl	$2, %r8d
	movl	$3, %ecx
	movl	$0, %edx
	call	main__try.0
	leaq	-1024(%rbp), %rax
	movq	%rax, -1248(%rbp)
	movq	$.LC0, -1240(%rbp)
	movl	-364(%rbp), %ecx
	movq	-1248(%rbp), %rbx
	movq	-1240(%rbp), %rsi
	movq	%rbx, %rdx
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rax, %rdx
	movl	%ecx, %edi
	call	system__img_int__impl__image_integer
	movl	%eax, %edx
	movl	$0, %eax
	testl	%edx, %edx
	cmovns	%edx, %eax
	leal	30(%rax), %ebx
	leaq	-1024(%rbp), %rax
	movq	%rax, -1232(%rbp)
	movl	$1, -80(%rbp)
	movl	%edx, -76(%rbp)
	leaq	-80(%rbp), %rax
	movq	%rax, -1224(%rbp)
	movq	$.LC20, -1216(%rbp)
	movq	$.LC2, -1208(%rbp)
	leaq	-1104(%rbp), %rax
	movq	%rax, -1200(%rbp)
	movq	$.LC3, -1192(%rbp)
	movq	-1200(%rbp), %rax
	movq	-1192(%rbp), %rdx
	movq	%rax, %rsi
	movq	%rdx, %rax
	movq	-1232(%rbp), %r8
	movq	-1224(%rbp), %r9
	movq	-1216(%rbp), %rdx
	movq	-1208(%rbp), %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	system__concat_2__str_concat_2
	cmpl	$41, %ebx
	jle	.L23
	movl	$52, %esi
	movl	$.LC15, %edi
	call	__gnat_rcheck_CE_Range_Check
.L23:
	leaq	-1104(%rbp), %rax
	movq	%rax, -1184(%rbp)
	movl	$1, -72(%rbp)
	movl	%ebx, -68(%rbp)
	leaq	-72(%rbp), %rax
	movq	%rax, -1176(%rbp)
	movq	-1184(%rbp), %rcx
	movq	-1176(%rbp), %rbx
	movq	%rcx, %rdx
	movq	%rbx, %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	ada__text_io__put_line__2
	movzbl	-360(%rbp), %eax
	testb	%al, %al
	je	.L24
	movl	$1163219540, -1029(%rbp)
	movb	$32, -1025(%rbp)
	jmp	.L25
.L24:
	movl	$1397506374, -1029(%rbp)
	movb	$69, -1025(%rbp)
.L25:
	movzbl	-360(%rbp), %eax
	testb	%al, %al
	je	.L26
	movl	$4, %eax
	jmp	.L27
.L26:
	movl	$5, %eax
.L27:
	movl	$0, %edx
	testl	%eax, %eax
	cmovns	%eax, %edx
	leal	22(%rdx), %ebx
	leaq	-1029(%rbp), %rdx
	movq	%rdx, -1168(%rbp)
	movl	$1, -64(%rbp)
	movl	%eax, -60(%rbp)
	leaq	-64(%rbp), %rax
	movq	%rax, -1160(%rbp)
	movq	$.LC21, -1152(%rbp)
	movq	$.LC4, -1144(%rbp)
	leaq	-1056(%rbp), %rax
	movq	%rax, -1136(%rbp)
	movq	$.LC5, -1128(%rbp)
	movq	-1136(%rbp), %rax
	movq	-1128(%rbp), %rdx
	movq	%rax, %rsi
	movq	%rdx, %rax
	movq	-1168(%rbp), %r8
	movq	-1160(%rbp), %r9
	movq	-1152(%rbp), %rdx
	movq	-1144(%rbp), %rcx
	movq	%rsi, %rdi
	movq	%rax, %rsi
	call	system__concat_2__str_concat_2
	cmpl	$27, %ebx
	jle	.L28
	movl	$53, %esi
	movl	$.LC15, %edi
	call	__gnat_rcheck_CE_Range_Check
.L28:
	leaq	-1056(%rbp), %rax
	movq	%rax, -1120(%rbp)
	movl	$1, -56(%rbp)
	movl	%ebx, -52(%rbp)
	leaq	-56(%rbp), %rax
	movq	%rax, -1112(%rbp)
	movq	-1120(%rbp), %rcx
	movq	-1112(%rbp), %rbx
	movq	%rcx, %rdx
	movq	%rbx, %rax
	movq	%rdx, %rdi
	movq	%rax, %rsi
	call	ada__text_io__put_line__2
.LEHE1:
	movl	$0, %eax
.L32:
	cmpl	$1, %eax
	je	.L29
	jmp	.L34
.L33:
	movq	%rax, -1272(%rbp)
	movl	$1, %eax
	jmp	.L32
.L29:
	movq	-1272(%rbp), %rax
	movq	%rax, %rdi
.LEHB2:
	call	_Unwind_Resume
.L34:
	addq	$1240, %rsp
.LEHE2:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.section	.gcc_except_table,"a",@progbits
.LLSDA1:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1-.LLSDACSB1
.LLSDACSB1:
	.uleb128 .LEHB0-.LFB1
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB1
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L33-.LFB1
	.uleb128 0
	.uleb128 .LEHB2-.LFB1
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE1:
	.text
	.size	_ada_main, .-_ada_main
	.globl	__gnat_personality_v0
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
