	.build_version macos, 26, 0	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN14FourToadKernelC2ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE ; -- Begin function _ZN14FourToadKernelC2ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE
	.p2align	2
__ZN14FourToadKernelC2ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE: ; @_ZN14FourToadKernelC2ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE
	.cfi_startproc
; %bb.0:
	mov	w8, #64                         ; =0x40
	movk	w8, #8, lsl #16
	str	w8, [x0, #8]
Lloh0:
	adrp	x8, __ZTV14FourToadKernel@PAGE+16
Lloh1:
	add	x8, x8, __ZTV14FourToadKernel@PAGEOFF+16
	str	x8, [x0]
	ldp	q0, q1, [x1]
	ldr	q2, [x1, #32]
	stp	q1, q2, [x0, #32]
	str	q0, [x0, #16]
	ldp	q0, q1, [x2]
	ldr	q2, [x2, #32]
	stp	q1, q2, [x0, #80]
	str	q0, [x0, #64]
	ldp	q0, q1, [x3]
	ldr	q2, [x3, #32]
	stp	q1, q2, [x0, #128]
	str	q0, [x0, #112]
	ldp	q0, q1, [x4]
	ldr	q2, [x4, #32]
	stp	q1, q2, [x0, #176]
	str	q0, [x0, #160]
	stp	x5, x6, [x0, #208]
	ret
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FourToadKernelC1ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE ; -- Begin function _ZN14FourToadKernelC1ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE
	.p2align	2
__ZN14FourToadKernelC1ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE: ; @_ZN14FourToadKernelC1ENS_5StageES0_S0_S0_NSt3__14spanIhLm18446744073709551615EEE
	.cfi_startproc
; %bb.0:
	mov	w8, #64                         ; =0x40
	movk	w8, #8, lsl #16
	str	w8, [x0, #8]
Lloh2:
	adrp	x8, __ZTV14FourToadKernel@PAGE+16
Lloh3:
	add	x8, x8, __ZTV14FourToadKernel@PAGEOFF+16
	str	x8, [x0]
	ldp	q0, q1, [x1]
	ldr	q2, [x1, #32]
	stp	q1, q2, [x0, #32]
	str	q0, [x0, #16]
	ldp	q0, q1, [x2]
	ldr	q2, [x2, #32]
	stp	q1, q2, [x0, #80]
	str	q0, [x0, #64]
	ldp	q0, q1, [x3]
	ldr	q2, [x3, #32]
	stp	q1, q2, [x0, #128]
	str	q0, [x0, #112]
	ldp	q0, q1, [x4]
	ldr	q2, [x4, #32]
	stp	q1, q2, [x0, #176]
	str	q0, [x0, #160]
	stp	x5, x6, [x0, #208]
	ret
	.loh AdrpAdd	Lloh2, Lloh3
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FourToadKernel8SealDataEPKhPhS2_mP15KernelErrorCode ; -- Begin function _ZNK14FourToadKernel8SealDataEPKhPhS2_mP15KernelErrorCode
	.p2align	2
__ZNK14FourToadKernel8SealDataEPKhPhS2_mP15KernelErrorCode: ; @_ZNK14FourToadKernel8SealDataEPKhPhS2_mP15KernelErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x1
	mov	w1, #0                          ; =0x0
	b	__ZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCode ; -- Begin function _ZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCode
	.p2align	2
__ZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCode: ; @_ZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCode
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	sub	sp, sp, #336
	stp	x28, x27, [sp, #288]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #304]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #320]            ; 16-byte Folded Spill
	add	x29, sp, #320
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w27, -40
	.cfi_offset w28, -48
	cbz	x4, LBB3_5
; %bb.1:
	tst	x4, #0xf
	b.eq	LBB3_8
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x5, LBB3_4
; %bb.3:
	mov	w8, #1                          ; =0x1
	str	w8, [x5]
LBB3_4:
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #336
	ret
LBB3_5:
	cbz	x5, LBB3_7
; %bb.6:
	str	wzr, [x5]
LBB3_7:
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #336
	ret
LBB3_8:
	cbz	x2, LBB3_14
; %bb.9:
	cbz	x3, LBB3_14
; %bb.10:
	ldr	x8, [x0, #208]
	cbz	x8, LBB3_12
; %bb.11:
	lsr	x9, x4, #2
	ldr	x10, [x0, #216]
	cmp	x10, x9
	b.hs	LBB3_16
LBB3_12:
	cbz	x5, LBB3_23
LBB3_13:
	mov	w0, #0                          ; =0x0
	mov	w8, #6                          ; =0x6
	str	w8, [x5]
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #336
	ret
LBB3_14:
	mov	w0, #0                          ; =0x0
	cbz	x5, LBB3_4
; %bb.15:
	mov	w8, #2                          ; =0x2
	str	w8, [x5]
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #336
	ret
LBB3_16:
	sub	x10, x3, x2
	subs	x11, x2, x3
	csel	x10, x11, x10, hi
	cmp	x4, x10
	b.hi	LBB3_19
; %bb.17:
	sub	x10, x2, x8
	cmp	x10, x9
	cset	w10, lo
	subs	x11, x8, x2
	cmp	x11, x4
	cset	w11, lo
	cmp	x8, x2
	csel	w10, w11, w10, hi
	tbnz	w10, #0, LBB3_19
; %bb.18:
	sub	x10, x3, x8
	cmp	x10, x9
	cset	w9, lo
	subs	x10, x8, x3
	cmp	x10, x4
	cset	w10, lo
	cmp	x8, x3
	csel	w9, w10, w9, hi
	cmp	w9, #1
	b.ne	LBB3_21
LBB3_19:
	mov	w0, #0                          ; =0x0
	cbz	x5, LBB3_4
; %bb.20:
	mov	w8, #3                          ; =0x3
	str	w8, [x5]
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #336
	ret
LBB3_21:
	mov	x16, x0
	ldr	x17, [x16, #16]!
	cmp	x17, #7
	b.ls	LBB3_24
LBB3_22:
	cbnz	x5, LBB3_13
LBB3_23:
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #336
	ret
LBB3_24:
	ldr	x7, [x0, #24]
	cmp	x7, #7
	b.hi	LBB3_22
; %bb.25:
	cmp	x17, x7
	b.eq	LBB3_22
; %bb.26:
	mov	x6, x0
	ldr	x13, [x6, #64]!
	cmp	x13, #7
	b.hi	LBB3_22
; %bb.27:
	ldr	x14, [x0, #72]
	cmp	x14, #7
	b.hi	LBB3_22
; %bb.28:
	cmp	x13, x14
	b.eq	LBB3_22
; %bb.29:
	mov	x15, x0
	ldr	x10, [x15, #112]!
	cmp	x10, #7
	b.hi	LBB3_22
; %bb.30:
	ldr	x11, [x0, #120]
	cmp	x11, #7
	b.hi	LBB3_22
; %bb.31:
	cmp	x10, x11
	b.eq	LBB3_22
; %bb.32:
	mov	x12, x0
	ldr	x9, [x12, #160]!
	cmp	x9, #7
	b.hi	LBB3_22
; %bb.33:
	ldr	x19, [x0, #168]
	cmp	x19, #7
	b.hi	LBB3_22
; %bb.34:
	cmp	x9, x19
	b.eq	LBB3_22
; %bb.35:
	mov	x19, x5
	lsr	x9, x4, #4
	ldp	q1, q2, [x16]
	ldr	q0, [x16, #32]
	stp	q2, q0, [sp, #80]
	ldp	x16, x5, [sp, #80]
	udiv	x20, x16, x9
	msub	x16, x20, x9, x16
	udiv	x20, x5, x9
	msub	x5, x20, x9, x5
	stp	x16, x5, [sp, #80]
	ldp	x16, x5, [sp, #96]
	udiv	x20, x16, x9
	msub	x16, x20, x9, x16
	udiv	x20, x5, x9
	msub	x20, x20, x9, x5
	add	x5, sp, #64
	str	q1, [sp, #64]
	stp	x16, x20, [sp, #96]
	mov	w16, #1                         ; =0x1
	lsl	w17, w16, w17
	lsl	w7, w16, w7
	orr	w17, w7, w17
	strb	w17, [sp, #112]
	eor	w17, w17, #0xff
	neg	w7, w17
	and	w17, w17, w7
	strb	w17, [sp, #113]
	ldp	q0, q1, [x6]
	ldr	q2, [x6, #32]
	stur	q2, [x5, #88]
	stur	q1, [x5, #72]
	stur	q0, [sp, #120]
	ldp	x17, x6, [sp, #136]
	udiv	x7, x17, x9
	msub	x17, x7, x9, x17
	udiv	x7, x6, x9
	msub	x6, x7, x9, x6
	stp	x17, x6, [sp, #136]
	ldp	x17, x6, [sp, #152]
	udiv	x7, x17, x9
	msub	x17, x7, x9, x17
	udiv	x7, x6, x9
	msub	x6, x7, x9, x6
	stp	x17, x6, [sp, #152]
	lsl	w13, w16, w13
	lsl	w14, w16, w14
	orr	w13, w14, w13
	strb	w13, [sp, #168]
	eor	w13, w13, #0xff
	neg	w14, w13
	and	w13, w13, w14
	strb	w13, [sp, #169]
	ldp	q0, q1, [x15]
	ldr	q2, [x15, #32]
	stp	q1, q2, [x5, #128]
	str	q0, [x5, #112]
	ldp	x13, x14, [sp, #192]
	udiv	x15, x13, x9
	msub	x13, x15, x9, x13
	udiv	x15, x14, x9
	msub	x14, x15, x9, x14
	stp	x13, x14, [sp, #192]
	ldp	x13, x14, [sp, #208]
	udiv	x15, x13, x9
	msub	x13, x15, x9, x13
	udiv	x15, x14, x9
	msub	x14, x15, x9, x14
	stp	x13, x14, [sp, #208]
	lsl	w10, w16, w10
	lsl	w11, w16, w11
	orr	w10, w11, w10
	strb	w10, [sp, #224]
	eor	w10, w10, #0xff
	neg	w11, w10
	and	w10, w10, w11
	strb	w10, [sp, #225]
	ldp	q0, q1, [x12]
	ldr	q2, [x12, #32]
	stur	q2, [x5, #200]
	stur	q1, [x5, #184]
	stur	q0, [x5, #168]
	ldp	x10, x11, [sp, #248]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	stp	x10, x11, [sp, #248]
	ldp	x10, x11, [sp, #264]
	udiv	x12, x10, x9
	msub	x10, x12, x9, x10
	udiv	x12, x11, x9
	msub	x11, x12, x9, x11
	stp	x10, x11, [sp, #264]
	ldr	w10, [x0, #160]
	lsl	w10, w16, w10
	ldr	w11, [x0, #168]
	lsl	w11, w16, w11
	orr	w10, w11, w10
	strb	w10, [sp, #280]
	eor	w10, w10, #0xff
	neg	w11, w10
	and	w10, w10, w11
	strb	w10, [sp, #281]
	add	x10, sp, #64
	stp	x10, x2, [sp, #8]
	stp	x3, x8, [sp, #24]
	str	x9, [sp, #40]
	strb	w1, [sp, #48]
	str	xzr, [sp, #56]
	cmp	x4, #16, lsl #12                ; =65536
	b.hs	LBB3_37
; %bb.36:
	add	x0, sp, #8
	bl	__ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb0EEEvmPNS_14QuarterBarrierE
	b	LBB3_39
LBB3_37:
Lloh4:
	adrp	x8, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
Lloh5:
	add	x8, x8, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF
	ldaprb	w8, [x8]
	tbz	w8, #0, LBB3_41
LBB3_38:
	add	x0, sp, #8
	bl	__ZN12_GLOBAL__N_121FourToadKernelWorkers3RunERKNS_17FourToadKernelJobE
LBB3_39:
	cbz	x19, LBB3_7
; %bb.40:
	str	wzr, [x19]
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #288]            ; 16-byte Folded Reload
	add	sp, sp, #336
	ret
LBB3_41:
Lloh6:
	adrp	x0, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
Lloh7:
	add	x0, x0, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF
	bl	___cxa_guard_acquire
	cbz	w0, LBB3_38
; %bb.42:
Ltmp0:
	bl	__ZN12_GLOBAL__N_121FourToadKernelWorkersC1Ev
Ltmp1:
; %bb.43:
Lloh8:
	adrp	x0, __ZN12_GLOBAL__N_121FourToadKernelWorkersD1Ev@PAGE
Lloh9:
	add	x0, x0, __ZN12_GLOBAL__N_121FourToadKernelWorkersD1Ev@PAGEOFF
Lloh10:
	adrp	x1, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
Lloh11:
	add	x1, x1, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF
Lloh12:
	adrp	x2, ___dso_handle@PAGE
Lloh13:
	add	x2, x2, ___dso_handle@PAGEOFF
	bl	___cxa_atexit
Lloh14:
	adrp	x0, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
Lloh15:
	add	x0, x0, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF
	bl	___cxa_guard_release
	b	LBB3_38
LBB3_44:
Ltmp2:
	mov	x19, x0
Lloh16:
	adrp	x0, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
Lloh17:
	add	x0, x0, __ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF
	bl	___cxa_guard_abort
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh16, Lloh17
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Lfunc_end0-Ltmp1               ;   Call between Ltmp1 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNK14FourToadKernel10UnsealDataEPKhPhS2_mP15KernelErrorCode ; -- Begin function _ZNK14FourToadKernel10UnsealDataEPKhPhS2_mP15KernelErrorCode
	.p2align	2
__ZNK14FourToadKernel10UnsealDataEPKhPhS2_mP15KernelErrorCode: ; @_ZNK14FourToadKernel10UnsealDataEPKhPhS2_mP15KernelErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x1
	mov	w1, #1                          ; =0x1
	b	__ZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCode
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb0EEEvmPNS_14QuarterBarrierE
lCPI5_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI5_1:
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
lCPI5_2:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI5_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb0EEEvmPNS_14QuarterBarrierE: ; @_ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb0EEEvmPNS_14QuarterBarrierE
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #208
	stp	x28, x27, [sp, #112]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #128]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #144]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #192]            ; 16-byte Folded Spill
	add	x29, sp, #192
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x0
	ldrb	w9, [x0, #40]
	ldr	x19, [x0, #32]
	add	x8, x0, #8
	and	x28, x19, #0xfffffffffffffffc
	cmp	w9, #1
	b.ne	LBB5_9
; %bb.1:
	mov	x26, #0                         ; =0x0
	add	x27, x20, #16
	lsr	x9, x19, #2
	lsl	x10, x9, #4
	str	x9, [sp, #64]                   ; 8-byte Folded Spill
	lsl	x9, x9, #6
	stp	x9, x10, [sp, #40]              ; 16-byte Folded Spill
Lloh18:
	adrp	x9, lCPI5_0@PAGE
Lloh19:
	ldr	q0, [x9, lCPI5_0@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
Lloh20:
	adrp	x9, lCPI5_1@PAGE
Lloh21:
	ldr	q0, [x9, lCPI5_1@PAGEOFF]
	str	q0, [sp]                        ; 16-byte Folded Spill
Lloh22:
	adrp	x9, lCPI5_2@PAGE
Lloh23:
	ldr	q17, [x9, lCPI5_2@PAGEOFF]
Lloh24:
	adrp	x9, lCPI5_3@PAGE
Lloh25:
	ldr	q18, [x9, lCPI5_3@PAGEOFF]
	stp	q18, q17, [sp, #80]             ; 32-byte Folded Spill
	b	LBB5_3
LBB5_2:                                 ;   in Loop: Header=BB5_3 Depth=1
	ldp	x2, x3, [x20, #16]
	ldr	x4, [x20, #32]
	mov	x0, x22
	mov	x1, x21
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	add	x26, x26, #1
	mov	x8, x27
	cmp	x26, #4
	ldp	q18, q17, [sp, #80]             ; 32-byte Folded Reload
	b.eq	LBB5_19
LBB5_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_5 Depth 2
                                        ;     Child Loop BB5_8 Depth 2
	ldr	x21, [x8]
	ldr	x8, [x20]
	mov	w9, #3                          ; =0x3
	sub	x9, x9, x26
	mov	w10, #56                        ; =0x38
	umaddl	x22, w9, w10, x8
	ldr	x8, [x20, #24]
	cmp	x19, #4
	b.lo	LBB5_6
; %bb.4:                                ;   in Loop: Header=BB5_3 Depth=1
	ld1r.16b	{ v0 }, [x22]
	add	x9, x22, #8
	ld1r.16b	{ v1 }, [x9]
	ldp	q2, q3, [sp]                    ; 32-byte Folded Reload
	sub.16b	v0, v3, v0
	sub.16b	v1, v2, v1
	add	x9, x22, #48
	ld1r.16b	{ v2 }, [x9]
	add	x9, x22, #49
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v2
	add	x9, x21, #32
	mov	x10, x8
	ldr	x11, [sp, #64]                  ; 8-byte Folded Reload
LBB5_5:                                 ;   Parent Loop BB5_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	q5, q6, [x9, #-32]
	ushl.16b	v7, v5, v0
	and.16b	v7, v7, v17
	ushl.16b	v5, v5, v1
	and.16b	v5, v5, v18
	orr.16b	v5, v5, v7
	ushl.16b	v7, v6, v0
	and.16b	v7, v7, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	ldp	q6, q7, [x9], #64
	ushl.16b	v16, v6, v0
	and.16b	v16, v16, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v16
	ushl.16b	v16, v7, v0
	and.16b	v16, v16, v17
	ushl.16b	v7, v7, v1
	and.16b	v7, v7, v18
	orr.16b	v7, v7, v16
	addp.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	and.16b	v6, v5, v2
	cmeq.16b	v6, v6, v2
	and.16b	v6, v6, v3
	eor.16b	v5, v6, v5
	and.16b	v5, v5, v4
	str	q5, [x10], #16
	subs	x11, x11, #1
	b.ne	LBB5_5
LBB5_6:                                 ;   in Loop: Header=BB5_3 Depth=1
	cmp	x28, x19
	b.eq	LBB5_2
; %bb.7:                                ;   in Loop: Header=BB5_3 Depth=1
	ldr	x9, [sp, #48]                   ; 8-byte Folded Reload
	add	x23, x8, x9
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	add	x24, x21, x8
	mov	x25, x28
LBB5_8:                                 ;   Parent Loop BB5_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x25, x25, #1
	add	x23, x23, #4
	add	x24, x24, #16
	cmp	x25, x19
	b.lo	LBB5_8
	b	LBB5_2
LBB5_9:
	ldr	x21, [x8]
	lsr	x26, x19, #2
	cmp	x19, #4
	b.hs	LBB5_12
; %bb.10:
	ldr	x22, [x20]
	cmp	x28, x19
	b.ne	LBB5_20
; %bb.11:
	ldp	x2, x3, [x20, #16]
	mov	x0, x22
	mov	x1, x21
	mov	x4, x19
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	ldr	x8, [x20]
	ldp	x1, x3, [x20, #16]
	ldr	x4, [x20, #32]
	add	x0, x8, #56
	mov	x2, x1
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	ldr	x8, [x20]
	ldp	x1, x3, [x20, #16]
	ldr	x4, [x20, #32]
	add	x0, x8, #112
	mov	x2, x1
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	ldr	x8, [x20]
	ldp	x1, x3, [x20, #16]
	ldr	x4, [x20, #32]
	add	x0, x8, #168
	mov	x2, x1
	b	LBB5_29
LBB5_12:
	mov	x27, #0                         ; =0x0
	lsl	x8, x26, #4
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh26:
	adrp	x8, lCPI5_0@PAGE
Lloh27:
	ldr	q0, [x8, lCPI5_0@PAGEOFF]
	str	q0, [sp, #96]                   ; 16-byte Folded Spill
Lloh28:
	adrp	x8, lCPI5_1@PAGE
Lloh29:
	ldr	q0, [x8, lCPI5_1@PAGEOFF]
	str	q0, [sp, #80]                   ; 16-byte Folded Spill
	lsl	x8, x26, #6
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
Lloh30:
	adrp	x8, lCPI5_2@PAGE
Lloh31:
	ldr	q17, [x8, lCPI5_2@PAGEOFF]
Lloh32:
	adrp	x8, lCPI5_3@PAGE
Lloh33:
	ldr	q18, [x8, lCPI5_3@PAGEOFF]
	stp	q18, q17, [sp, #48]             ; 32-byte Folded Spill
	b	LBB5_14
LBB5_13:                                ;   in Loop: Header=BB5_14 Depth=1
	ldp	x2, x3, [x20, #16]
	ldr	x4, [x20, #32]
	mov	x0, x22
	mov	x1, x21
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	add	x27, x27, #1
	ldr	x21, [x20, #16]
	cmp	x27, #4
	mov	x28, x25
	ldp	q18, q17, [sp, #48]             ; 32-byte Folded Reload
	b.eq	LBB5_19
LBB5_14:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_15 Depth 2
                                        ;     Child Loop BB5_18 Depth 2
	ldr	x8, [x20]
	mov	w9, #56                         ; =0x38
	madd	x22, x27, x9, x8
	ldr	x8, [x20, #24]
	ld1r.16b	{ v0 }, [x22]
	add	x9, x22, #8
	ld1r.16b	{ v1 }, [x9]
	ldp	q2, q3, [sp, #80]               ; 32-byte Folded Reload
	sub.16b	v0, v3, v0
	sub.16b	v1, v2, v1
	add	x9, x22, #48
	ld1r.16b	{ v2 }, [x9]
	add	x9, x22, #49
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v2
	add	x9, x21, #32
	mov	x10, x8
	mov	x11, x26
LBB5_15:                                ;   Parent Loop BB5_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	q5, q6, [x9, #-32]
	ushl.16b	v7, v5, v0
	and.16b	v7, v7, v17
	ushl.16b	v5, v5, v1
	and.16b	v5, v5, v18
	orr.16b	v5, v5, v7
	ushl.16b	v7, v6, v0
	and.16b	v7, v7, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	ldp	q6, q7, [x9], #64
	ushl.16b	v16, v6, v0
	and.16b	v16, v16, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v16
	ushl.16b	v16, v7, v0
	and.16b	v16, v16, v17
	ushl.16b	v7, v7, v1
	and.16b	v7, v7, v18
	orr.16b	v7, v7, v16
	addp.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	and.16b	v6, v5, v2
	cmeq.16b	v6, v6, v2
	and.16b	v6, v6, v3
	eor.16b	v5, v6, v5
	and.16b	v5, v5, v4
	str	q5, [x10], #16
	subs	x11, x11, #1
	b.ne	LBB5_15
; %bb.16:                               ;   in Loop: Header=BB5_14 Depth=1
	mov	x25, x28
	cmp	x28, x19
	b.eq	LBB5_13
; %bb.17:                               ;   in Loop: Header=BB5_14 Depth=1
	ldr	x9, [sp, #40]                   ; 8-byte Folded Reload
	add	x23, x8, x9
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	add	x24, x21, x8
	mov	x28, x25
LBB5_18:                                ;   Parent Loop BB5_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x28, x28, #1
	add	x23, x23, #4
	add	x24, x24, #16
	cmp	x28, x19
	b.lo	LBB5_18
	b	LBB5_13
LBB5_19:
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #208
	ret
LBB5_20:
	ldr	x8, [x20, #24]
	add	x23, x8, x26, lsl #4
	add	x24, x21, x26, lsl #6
	mov	x25, x28
LBB5_21:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x25, x25, #1
	add	x23, x23, #4
	add	x24, x24, #16
	cmp	x25, x19
	b.lo	LBB5_21
; %bb.22:
	ldp	x2, x3, [x20, #16]
	ldr	x4, [x20, #32]
	mov	x0, x22
	mov	x1, x21
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	ldr	x24, [x20]
	ldp	x21, x8, [x20, #16]
	add	x22, x8, x26, lsl #4
	add	x23, x21, x26, lsl #6
	mov	x25, x28
LBB5_23:                                ; =>This Inner Loop Header: Depth=1
	add	x0, x24, #56
	mov	x1, x23
	mov	x2, x22
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x25, x25, #1
	add	x22, x22, #4
	add	x23, x23, #16
	cmp	x25, x19
	b.lo	LBB5_23
; %bb.24:
	ldp	x2, x3, [x20, #16]
	ldr	x4, [x20, #32]
	add	x0, x24, #56
	mov	x1, x21
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	ldr	x24, [x20]
	ldp	x21, x8, [x20, #16]
	add	x22, x8, x26, lsl #4
	add	x23, x21, x26, lsl #6
	mov	x25, x28
LBB5_25:                                ; =>This Inner Loop Header: Depth=1
	add	x0, x24, #112
	mov	x1, x23
	mov	x2, x22
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x25, x25, #1
	add	x22, x22, #4
	add	x23, x23, #16
	cmp	x25, x19
	b.lo	LBB5_25
; %bb.26:
	ldp	x2, x3, [x20, #16]
	ldr	x4, [x20, #32]
	add	x0, x24, #112
	mov	x1, x21
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	ldr	x24, [x20]
	ldp	x21, x8, [x20, #16]
	add	x22, x8, x26, lsl #4
	add	x23, x21, x26, lsl #6
LBB5_27:                                ; =>This Inner Loop Header: Depth=1
	add	x0, x24, #168
	mov	x1, x23
	mov	x2, x22
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x28, x28, #1
	add	x22, x22, #4
	add	x23, x23, #16
	cmp	x28, x19
	b.lo	LBB5_27
; %bb.28:
	ldp	x2, x3, [x20, #16]
	ldr	x4, [x20, #32]
	add	x0, x24, #168
	mov	x1, x21
LBB5_29:
	mov	x5, #0                          ; =0x0
	mov	x6, x19
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #208
	b	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdrp	Lloh22, Lloh24
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpAdrp	Lloh20, Lloh22
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdrp	Lloh18, Lloh20
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpAdrp	Lloh30, Lloh32
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdrp	Lloh26, Lloh28
	.loh AdrpLdr	Lloh26, Lloh27
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _ZN12_GLOBAL__N_121FourToadKernelWorkersC1Ev
lCPI6_0:
	.long	0                               ; 0x0
	.long	4                               ; 0x4
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZN12_GLOBAL__N_121FourToadKernelWorkersC1Ev: ; @_ZN12_GLOBAL__N_121FourToadKernelWorkersC1Ev
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
Lloh34:
	adrp	x19, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
Lloh35:
	add	x19, x19, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
Lloh36:
	adrp	x8, lCPI6_0@PAGE
Lloh37:
	ldr	d0, [x8, lCPI6_0@PAGEOFF]
	mov	w8, #64                         ; =0x40
	movk	w8, #4, lsl #16
	str	d0, [x19, x8]
	mov	w8, #72                         ; =0x48
	movk	w8, #4, lsl #16
	str	wzr, [x19, x8]
	mov	w8, #80                         ; =0x50
	movk	w8, #4, lsl #16
	mov	w9, #43943                      ; =0xaba7
	movk	w9, #12970, lsl #16
	str	x9, [x19, x8]
	add	x8, x19, #64, lsl #12           ; =262144
	add	x8, x8, #88
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	strb	wzr, [x8, #64]
Ltmp3:
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp4:
; %bb.1:
Ltmp5:
	mov	x20, x0
	bl	__ZNSt3__115__thread_structC1Ev
Ltmp6:
; %bb.2:
	str	x20, [sp, #24]
Ltmp7:
	mov	w0, #40                         ; =0x28
	bl	__Znwm
Ltmp8:
; %bb.3:
	mov	x3, x0
	stp	x0, xzr, [sp, #16]
Lloh38:
	adrp	x21, __ZN12_GLOBAL__N_121FourToadKernelWorkers10WorkerLoopEm@PAGE
Lloh39:
	add	x21, x21, __ZN12_GLOBAL__N_121FourToadKernelWorkers10WorkerLoopEm@PAGEOFF
	stp	x20, x21, [x0]
	stp	xzr, x19, [x0, #16]
	mov	w8, #1                          ; =0x1
	str	x8, [x0, #32]
Ltmp9:
Lloh40:
	adrp	x2, __ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_@PAGE
Lloh41:
	add	x2, x2, __ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_@PAGEOFF
	add	x0, sp, #8
	mov	x1, #0                          ; =0x0
	bl	_pthread_create
Ltmp10:
; %bb.4:
	cbnz	w0, LBB6_20
; %bb.5:
	adrp	x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
	ldr	x9, [x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF]
	cbnz	x9, LBB6_22
; %bb.6:
	ldr	x9, [sp, #8]
	str	x9, [x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF]
	str	xzr, [sp, #8]
	add	x0, sp, #8
	bl	__ZNSt3__16threadD1Ev
Ltmp11:
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp12:
; %bb.7:
Ltmp13:
	mov	x20, x0
	bl	__ZNSt3__115__thread_structC1Ev
Ltmp14:
; %bb.8:
	str	x20, [sp, #24]
Ltmp15:
	mov	w0, #40                         ; =0x28
	bl	__Znwm
Ltmp16:
; %bb.9:
	mov	x3, x0
	stp	x0, xzr, [sp, #16]
	stp	x20, x21, [x0]
	stp	xzr, x19, [x0, #16]
	mov	w8, #2                          ; =0x2
	str	x8, [x0, #32]
Ltmp17:
Lloh42:
	adrp	x2, __ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_@PAGE
Lloh43:
	add	x2, x2, __ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_@PAGEOFF
	add	x0, sp, #8
	mov	x1, #0                          ; =0x0
	bl	_pthread_create
Ltmp18:
; %bb.10:
	cbnz	w0, LBB6_20
; %bb.11:
	adrp	x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+8
	ldr	x9, [x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+8]
	cbnz	x9, LBB6_22
; %bb.12:
	ldr	x9, [sp, #8]
	str	x9, [x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+8]
	str	xzr, [sp, #8]
	add	x0, sp, #8
	bl	__ZNSt3__16threadD1Ev
Ltmp19:
	mov	w0, #8                          ; =0x8
	bl	__Znwm
Ltmp20:
; %bb.13:
Ltmp22:
	mov	x20, x0
	bl	__ZNSt3__115__thread_structC1Ev
Ltmp23:
; %bb.14:
	str	x20, [sp, #24]
Ltmp25:
	mov	w0, #40                         ; =0x28
	bl	__Znwm
Ltmp26:
; %bb.15:
	mov	x3, x0
	stp	x0, xzr, [sp, #16]
	stp	x20, x21, [x0]
	stp	xzr, x19, [x0, #16]
	mov	w8, #3                          ; =0x3
	str	x8, [x0, #32]
Ltmp28:
Lloh44:
	adrp	x2, __ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_@PAGE
Lloh45:
	add	x2, x2, __ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_@PAGEOFF
	add	x0, sp, #8
	mov	x1, #0                          ; =0x0
	bl	_pthread_create
Ltmp29:
; %bb.16:
	cbnz	w0, LBB6_20
; %bb.17:
Lloh46:
	adrp	x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+16
Lloh47:
	ldr	x8, [x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+16]
	cbnz	x8, LBB6_22
; %bb.18:
	ldr	x8, [sp, #8]
Lloh48:
	adrp	x19, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+16
Lloh49:
	add	x19, x19, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+16
	str	x8, [x19]
	str	xzr, [sp, #8]
	add	x0, sp, #8
	bl	__ZNSt3__16threadD1Ev
	mov	w8, #136                        ; =0x88
	movk	w8, #4, lsl #16
	mov	w9, #1                          ; =0x1
	strb	w9, [x19, x8]
LBB6_19:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
LBB6_20:
Ltmp31:
Lloh50:
	adrp	x1, l_.str@PAGE
Lloh51:
	add	x1, x1, l_.str@PAGEOFF
	bl	__ZNSt3__120__throw_system_errorEiPKc
Ltmp32:
; %bb.21:
	brk	#0x1
LBB6_22:
	bl	__ZSt9terminatev
LBB6_23:
Ltmp33:
	b	LBB6_25
LBB6_24:
Ltmp30:
LBB6_25:
	mov	x22, x1
	mov	x21, x0
	add	x0, sp, #16
	bl	__ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS7_mEEENS3_ISB_EEED1B9nqe220106Ev
	b	LBB6_27
LBB6_26:
Ltmp27:
	mov	x22, x1
	mov	x21, x0
LBB6_27:
	add	x0, sp, #24
	bl	__ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED1B9nqe220106Ev
	b	LBB6_30
LBB6_28:
Ltmp24:
	mov	x22, x1
	mov	x21, x0
	mov	x0, x20
	bl	__ZdlPv
	b	LBB6_30
LBB6_29:
Ltmp21:
	mov	x22, x1
	mov	x21, x0
LBB6_30:
	cmp	w22, #1
	b.ne	LBB6_35
; %bb.31:
	mov	x0, x21
	bl	___cxa_begin_catch
Ltmp34:
Lloh52:
	adrp	x0, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE
Lloh53:
	add	x0, x0, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF
	bl	__ZN12_GLOBAL__N_121FourToadKernelWorkers4StopEv
Ltmp35:
; %bb.32:
Ltmp40:
	bl	___cxa_end_catch
Ltmp41:
	b	LBB6_19
LBB6_33:
Ltmp42:
	mov	x21, x0
	b	LBB6_35
LBB6_34:
Ltmp36:
	mov	x21, x0
Ltmp37:
	bl	___cxa_end_catch
Ltmp38:
LBB6_35:
	add	x8, x19, #64, lsl #12           ; =262144
	add	x0, x8, #80
	bl	__ZNSt3__15mutexD1Ev
	mov	x0, x19
	bl	__ZNSt3__15arrayINS_6threadELm3EED1Ev
	mov	x0, x21
	bl	__Unwind_Resume
LBB6_36:
Ltmp39:
	bl	___clang_call_terminate
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpAdd	Lloh44, Lloh45
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpAdd	Lloh52, Lloh53
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp3-Lfunc_begin1             ; >> Call Site 1 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp21-Lfunc_begin1            ;     jumps to Ltmp21
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp5-Lfunc_begin1             ; >> Call Site 2 <<
	.uleb128 Ltmp6-Ltmp5                    ;   Call between Ltmp5 and Ltmp6
	.uleb128 Ltmp24-Lfunc_begin1            ;     jumps to Ltmp24
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp7-Lfunc_begin1             ; >> Call Site 3 <<
	.uleb128 Ltmp8-Ltmp7                    ;   Call between Ltmp7 and Ltmp8
	.uleb128 Ltmp27-Lfunc_begin1            ;     jumps to Ltmp27
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp9-Lfunc_begin1             ; >> Call Site 4 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.uleb128 Ltmp30-Lfunc_begin1            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp11-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp12-Ltmp11                  ;   Call between Ltmp11 and Ltmp12
	.uleb128 Ltmp21-Lfunc_begin1            ;     jumps to Ltmp21
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp13-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp24-Lfunc_begin1            ;     jumps to Ltmp24
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp16-Ltmp15                  ;   Call between Ltmp15 and Ltmp16
	.uleb128 Ltmp27-Lfunc_begin1            ;     jumps to Ltmp27
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp17-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp18-Ltmp17                  ;   Call between Ltmp17 and Ltmp18
	.uleb128 Ltmp30-Lfunc_begin1            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp19-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp20-Ltmp19                  ;   Call between Ltmp19 and Ltmp20
	.uleb128 Ltmp21-Lfunc_begin1            ;     jumps to Ltmp21
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp22-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp23-Ltmp22                  ;   Call between Ltmp22 and Ltmp23
	.uleb128 Ltmp24-Lfunc_begin1            ;     jumps to Ltmp24
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp25-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp26-Ltmp25                  ;   Call between Ltmp25 and Ltmp26
	.uleb128 Ltmp27-Lfunc_begin1            ;     jumps to Ltmp27
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp28-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp29-Ltmp28                  ;   Call between Ltmp28 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin1            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp31-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp32-Ltmp31                  ;   Call between Ltmp31 and Ltmp32
	.uleb128 Ltmp33-Lfunc_begin1            ;     jumps to Ltmp33
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp32-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp34-Ltmp32                  ;   Call between Ltmp32 and Ltmp34
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Ltmp35-Ltmp34                  ;   Call between Ltmp34 and Ltmp35
	.uleb128 Ltmp36-Lfunc_begin1            ;     jumps to Ltmp36
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin1            ; >> Call Site 16 <<
	.uleb128 Ltmp41-Ltmp40                  ;   Call between Ltmp40 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin1            ;     jumps to Ltmp42
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp37-Lfunc_begin1            ; >> Call Site 17 <<
	.uleb128 Ltmp38-Ltmp37                  ;   Call between Ltmp37 and Ltmp38
	.uleb128 Ltmp39-Lfunc_begin1            ;     jumps to Ltmp39
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp38-Lfunc_begin1            ; >> Call Site 18 <<
	.uleb128 Lfunc_end1-Ltmp38              ;   Call between Ltmp38 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	2                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 2
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 2
Ltmp90:                                 ; TypeInfo 1
	.long	__ZTINSt3__112system_errorE@GOT-Ltmp90
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZN12_GLOBAL__N_121FourToadKernelWorkersD1Ev
__ZN12_GLOBAL__N_121FourToadKernelWorkersD1Ev: ; @_ZN12_GLOBAL__N_121FourToadKernelWorkersD1Ev
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	add	x8, x0, #64, lsl #12            ; =262144
	str	xzr, [x8, #144]
	add	x0, x8, #64
	mov	w8, #1                          ; =0x1
	ldaddal	w8, w8, [x0]
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x8, [x19]
	cbz	x8, LBB7_2
; %bb.1:
Ltmp43:
	mov	x0, x19
	bl	__ZNSt3__16thread4joinEv
Ltmp44:
LBB7_2:
	mov	x20, x19
	ldr	x8, [x20, #8]!
	cbz	x8, LBB7_4
; %bb.3:
Ltmp45:
	mov	x0, x20
	bl	__ZNSt3__16thread4joinEv
Ltmp46:
LBB7_4:
	mov	x21, x19
	ldr	x8, [x21, #16]!
	cbz	x8, LBB7_6
; %bb.5:
Ltmp47:
	mov	x0, x21
	bl	__ZNSt3__16thread4joinEv
Ltmp48:
LBB7_6:
	add	x8, x19, #64, lsl #12           ; =262144
	add	x0, x8, #80
	bl	__ZNSt3__15mutexD1Ev
	mov	x0, x21
	bl	__ZNSt3__16threadD1Ev
	mov	x0, x20
	bl	__ZNSt3__16threadD1Ev
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	b	__ZNSt3__16threadD1Ev
LBB7_7:
Ltmp49:
	bl	___clang_call_terminate
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Ltmp43-Lfunc_begin2            ; >> Call Site 1 <<
	.uleb128 Ltmp48-Ltmp43                  ;   Call between Ltmp43 and Ltmp48
	.uleb128 Ltmp49-Lfunc_begin2            ;     jumps to Ltmp49
	.byte	1                               ;   On action: 1
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZN12_GLOBAL__N_121FourToadKernelWorkers3RunERKNS_17FourToadKernelJobE
__ZN12_GLOBAL__N_121FourToadKernelWorkers3RunERKNS_17FourToadKernelJobE: ; @_ZN12_GLOBAL__N_121FourToadKernelWorkers3RunERKNS_17FourToadKernelJobE
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	sub	sp, sp, #176
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	adrp	x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+262296
	ldrb	w8, [x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+262296]
	tbz	w8, #0, LBB8_5
; %bb.1:
Lloh54:
	adrp	x19, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+262224
Lloh55:
	add	x19, x19, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+262224
	mov	x20, x0
	mov	x0, x19
	bl	__ZNSt3__15mutex4lockEv
	ldp	q1, q0, [x20, #16]
	stp	q1, q0, [sp, #16]
	ldr	q0, [x20]
	str	q0, [sp]
	ldr	x8, [x20, #48]
	str	x8, [sp, #48]
	ldr	x8, [sp, #32]
	cmp	x8, #16, lsl #12                ; =65536
	b.ne	LBB8_3
; %bb.2:
Lloh56:
	adrp	x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+64
Lloh57:
	add	x8, x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+64
	str	x8, [sp, #48]
LBB8_3:
Lloh58:
	adrp	x20, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+262208
Lloh59:
	add	x20, x20, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+262208
	mov	x8, sp
	str	x8, [x20, #80]
	mov	w22, #1                         ; =0x1
	ldaddal	w22, w8, [x20]
	mov	x0, x20
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	add	x21, x20, #4
	mov	x0, sp
	mov	x1, #0                          ; =0x0
	mov	x2, x21
	bl	__ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb1EEEvmPNS_14QuarterBarrierE
	ldr	w8, [x20, #8]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x21]
	cmp	w9, #1
	b.ne	LBB8_6
; %bb.4:
Lloh60:
	adrp	x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+262212
Lloh61:
	add	x8, x8, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+262212
	mov	w9, #4                          ; =0x4
	str	w9, [x8]
	add	x0, x8, #4
	ldaddl	w22, w8, [x0]
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	b	LBB8_7
LBB8_5:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #176
	b	__ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb0EEEvmPNS_14QuarterBarrierE
LBB8_6:
	str	w8, [sp, #68]
	add	x8, sp, #68
	str	x8, [sp, #56]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-36]
Lloh62:
	adrp	x10, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGE+262216
Lloh63:
	add	x10, x10, __ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers@PAGEOFF+262216
	stp	x10, x8, [x29, #-64]
	stur	w9, [x29, #-48]
	sub	x8, x29, #36
	stp	x10, x8, [sp, #72]
	add	x8, sp, #56
	str	x8, [sp, #88]
Ltmp50:
	add	x0, sp, #72
	sub	x1, x29, #64
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp51:
LBB8_7:
	str	xzr, [x19, #64]
	mov	x0, x19
	bl	__ZNSt3__15mutex6unlockEv
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #176
	ret
LBB8_8:
Ltmp52:
	bl	___clang_call_terminate
	.loh AdrpAdd	Lloh54, Lloh55
	.loh AdrpAdd	Lloh56, Lloh57
	.loh AdrpAdd	Lloh58, Lloh59
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpAdd	Lloh62, Lloh63
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp50-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp50
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp50-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp51-Ltmp50                  ;   Call between Ltmp50 and Ltmp51
	.uleb128 Ltmp52-Lfunc_begin3            ;     jumps to Ltmp52
	.byte	1                               ;   On action: 1
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN14FourToadKernel4ZeroEv     ; -- Begin function _ZN14FourToadKernel4ZeroEv
	.p2align	2
__ZN14FourToadKernel4ZeroEv:            ; @_ZN14FourToadKernel4ZeroEv
	.cfi_startproc
; %bb.0:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #176]
	stp	q0, q0, [x0, #144]
	stp	q0, q0, [x0, #112]
	stp	q0, q0, [x0, #80]
	stp	q0, q0, [x0, #48]
	stp	q0, q0, [x0, #16]
	stp	xzr, xzr, [x0, #208]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FourToadKernelD1Ev        ; -- Begin function _ZN14FourToadKernelD1Ev
	.weak_def_can_be_hidden	__ZN14FourToadKernelD1Ev
	.p2align	2
__ZN14FourToadKernelD1Ev:               ; @_ZN14FourToadKernelD1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN14FourToadKernelD0Ev        ; -- Begin function _ZN14FourToadKernelD0Ev
	.weak_def_can_be_hidden	__ZN14FourToadKernelD0Ev
	.p2align	2
__ZN14FourToadKernelD0Ev:               ; @_ZN14FourToadKernelD0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN12_GLOBAL__N_121FourToadKernelWorkers10WorkerLoopEm
__ZN12_GLOBAL__N_121FourToadKernelWorkers10WorkerLoopEm: ; @_ZN12_GLOBAL__N_121FourToadKernelWorkers10WorkerLoopEm
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x1
	mov	w28, #0                         ; =0x0
	add	x22, x0, #64, lsl #12           ; =262144
	add	x8, x0, #64, lsl #12            ; =262144
	add	x23, x8, #64
	add	x8, x0, #64, lsl #12            ; =262144
	add	x20, x8, #68
	add	x8, x0, #64, lsl #12            ; =262144
	add	x21, x8, #72
	add	x24, sp, #20
	mov	w25, #5                         ; =0x5
	add	x26, sp, #76
	add	x27, sp, #8
	b	LBB12_2
LBB12_1:                                ;   in Loop: Header=BB12_2 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	mov	w8, #1                          ; =0x1
	ldaddl	w8, w8, [x21]
	mov	x0, x21
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
LBB12_2:                                ; =>This Inner Loop Header: Depth=1
	str	w28, [sp, #20]
	str	x24, [sp, #8]
	str	w25, [sp, #76]
	stp	x23, x24, [sp, #48]
	str	w25, [sp, #64]
	stp	x23, x26, [sp, #24]
	str	x27, [sp, #40]
Ltmp53:
	add	x0, sp, #24
	add	x1, sp, #48
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp54:
; %bb.3:                                ;   in Loop: Header=BB12_2 Depth=1
	add	x8, x22, #64
	ldar	w28, [x8]
	ldr	x0, [x22, #144]
	cbz	x0, LBB12_6
; %bb.4:                                ;   in Loop: Header=BB12_2 Depth=1
	mov	x1, x19
	mov	x2, x20
	bl	__ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb1EEEvmPNS_14QuarterBarrierE
	ldr	w8, [x21]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x20]
	cmp	w9, #1
	b.eq	LBB12_1
; %bb.5:                                ;   in Loop: Header=BB12_2 Depth=1
	str	w8, [sp, #20]
	str	x24, [sp, #8]
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #76]
	stp	x21, x24, [sp, #48]
	str	w8, [sp, #64]
	stp	x21, x26, [sp, #24]
	str	x27, [sp, #40]
Ltmp56:
	add	x0, sp, #24
	add	x1, sp, #48
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp57:
	b	LBB12_2
LBB12_6:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #176
	ret
LBB12_7:
Ltmp58:
	bl	___clang_call_terminate
LBB12_8:
Ltmp55:
	bl	___clang_call_terminate
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Ltmp53-Lfunc_begin4            ; >> Call Site 1 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin4            ;     jumps to Ltmp55
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp56-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp58-Lfunc_begin4            ;     jumps to Ltmp58
	.byte	1                               ;   On action: 1
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZN12_GLOBAL__N_121FourToadKernelWorkers4StopEv
__ZN12_GLOBAL__N_121FourToadKernelWorkers4StopEv: ; @_ZN12_GLOBAL__N_121FourToadKernelWorkers4StopEv
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	add	x8, x0, #64, lsl #12            ; =262144
	str	xzr, [x8, #144]
	add	x0, x8, #64
	mov	w8, #1                          ; =0x1
	ldaddal	w8, w8, [x0]
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x8, [x19]
	cbz	x8, LBB13_2
; %bb.1:
	mov	x0, x19
	bl	__ZNSt3__16thread4joinEv
LBB13_2:
	mov	x0, x19
	ldr	x8, [x0, #8]!
	cbz	x8, LBB13_4
; %bb.3:
	bl	__ZNSt3__16thread4joinEv
LBB13_4:
	ldr	x8, [x19, #16]!
	cbz	x8, LBB13_6
; %bb.5:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	b	__ZNSt3__16thread4joinEv
LBB13_6:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	___clang_call_terminate ; -- Begin function __clang_call_terminate
	.globl	___clang_call_terminate
	.weak_def_can_be_hidden	___clang_call_terminate
	.p2align	2
___clang_call_terminate:                ; @__clang_call_terminate
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	___cxa_begin_catch
	bl	__ZSt9terminatev
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__15arrayINS_6threadELm3EED1Ev ; -- Begin function _ZNSt3__15arrayINS_6threadELm3EED1Ev
	.weak_def_can_be_hidden	__ZNSt3__15arrayINS_6threadELm3EED1Ev
	.p2align	2
__ZNSt3__15arrayINS_6threadELm3EED1Ev:  ; @_ZNSt3__15arrayINS_6threadELm3EED1Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	add	x0, x0, #16
	bl	__ZNSt3__16threadD1Ev
	add	x0, x19, #8
	bl	__ZNSt3__16threadD1Ev
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	b	__ZNSt3__16threadD1Ev
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb1EEEvmPNS_14QuarterBarrierE
lCPI16_0:
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
	.byte	0                               ; 0x0
	.byte	2                               ; 0x2
	.byte	4                               ; 0x4
	.byte	6                               ; 0x6
lCPI16_1:
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
	.byte	1                               ; 0x1
	.byte	3                               ; 0x3
	.byte	5                               ; 0x5
	.byte	7                               ; 0x7
lCPI16_2:
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
	.byte	1                               ; 0x1
	.byte	4                               ; 0x4
	.byte	16                              ; 0x10
	.byte	64                              ; 0x40
lCPI16_3:
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.byte	2                               ; 0x2
	.byte	8                               ; 0x8
	.byte	32                              ; 0x20
	.byte	128                             ; 0x80
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb1EEEvmPNS_14QuarterBarrierE: ; @_ZNK12_GLOBAL__N_117FourToadKernelJob3RunILb1EEEvmPNS_14QuarterBarrierE
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	sub	sp, sp, #400
	stp	x28, x27, [sp, #304]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #320]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #384]            ; 16-byte Folded Spill
	add	x29, sp, #384
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x2
	mov	x27, x0
	ldr	x22, [x0, #48]
	ldrb	w10, [x0, #40]
	str	x2, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	cbz	x22, LBB16_6
; %bb.1:
	lsl	x8, x1, #14
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	ldr	x23, [x27, #24]
	ldp	x9, x11, [x27]
	mov	x8, #0                          ; =0x0
	cbz	w10, LBB16_22
; %bb.2:
	add	x10, x9, #168
	ld1r.16b	{ v1 }, [x10]
Lloh64:
	adrp	x10, lCPI16_0@PAGE
Lloh65:
	ldr	q2, [x10, lCPI16_0@PAGEOFF]
	add	x10, x9, #176
	ld1r.16b	{ v3 }, [x10]
Lloh66:
	adrp	x10, lCPI16_1@PAGE
Lloh67:
	ldr	q4, [x10, lCPI16_1@PAGEOFF]
	add	x10, x9, #216
	ld1r.16b	{ v0 }, [x10]
	sub.16b	v1, v2, v1
	sub.16b	v2, v4, v3
	add	x9, x9, #217
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v0
Lloh68:
	adrp	x9, lCPI16_2@PAGE
Lloh69:
	ldr	q5, [x9, lCPI16_2@PAGEOFF]
Lloh70:
	adrp	x9, lCPI16_3@PAGE
Lloh71:
	ldr	q6, [x9, lCPI16_3@PAGEOFF]
	add	x9, x23, x1, lsl #16
	add	x10, x11, x1, lsl #18
	add	x10, x10, #32
LBB16_3:                                ; =>This Inner Loop Header: Depth=1
	ldp	q7, q16, [x10, #-32]
	ushl.16b	v17, v7, v1
	and.16b	v17, v17, v5
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v17
	ushl.16b	v17, v16, v1
	and.16b	v17, v17, v5
	ushl.16b	v16, v16, v2
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	ldp	q16, q17, [x10], #64
	ushl.16b	v18, v16, v1
	and.16b	v18, v18, v5
	ushl.16b	v16, v16, v2
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v18
	ushl.16b	v18, v17, v1
	and.16b	v18, v18, v5
	ushl.16b	v17, v17, v2
	and.16b	v17, v17, v6
	orr.16b	v17, v17, v18
	addp.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	and.16b	v16, v7, v0
	cmeq.16b	v16, v16, v0
	and.16b	v16, v16, v3
	eor.16b	v7, v16, v7
	and.16b	v7, v7, v4
	str	q7, [x9, x8]
	add	x8, x8, #16
	cmp	x8, #16, lsl #12                ; =65536
	b.ne	LBB16_3
; %bb.4:
	mov	x19, x11
	add	x24, x20, #4
	ldr	w8, [x20, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x20]
	cmp	w9, #1
	b.ne	LBB16_41
; %bb.5:
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	mov	w8, #1                          ; =0x1
	ldaddl	w8, w8, [x24]
	mov	x0, x24
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	b	LBB16_42
LBB16_6:
	ldr	x8, [x27, #32]
	mul	x9, x8, x1
	lsr	x11, x9, #2
	add	x8, x8, x9
	lsr	x22, x8, #2
	add	x8, x27, #8
	sub	x12, x22, x11
	and	x9, x12, #0xfffffffffffffffc
	add	x21, x9, x11
	add	x23, x20, #4
	stur	x12, [x29, #-184]               ; 8-byte Folded Spill
	lsr	x12, x12, #2
	add	x9, x27, #16
	stp	x9, x11, [sp, #184]             ; 16-byte Folded Spill
	str	x12, [sp, #160]                 ; 8-byte Folded Spill
	mov	x19, #0                         ; =0x0
	lsl	x13, x11, #2
	lsl	x9, x11, #4
	cbz	w10, LBB16_26
; %bb.7:
	add	x10, x9, #32
	str	x10, [sp, #96]                  ; 8-byte Folded Spill
Lloh72:
	adrp	x10, lCPI16_0@PAGE
Lloh73:
	ldr	q0, [x10, lCPI16_0@PAGEOFF]
	str	q0, [sp, #64]                   ; 16-byte Folded Spill
Lloh74:
	adrp	x10, lCPI16_1@PAGE
Lloh75:
	ldr	q0, [x10, lCPI16_1@PAGEOFF]
	str	q0, [sp, #48]                   ; 16-byte Folded Spill
Lloh76:
	adrp	x10, lCPI16_2@PAGE
Lloh77:
	ldr	q17, [x10, lCPI16_2@PAGEOFF]
Lloh78:
	adrp	x10, lCPI16_3@PAGE
Lloh79:
	ldr	q18, [x10, lCPI16_3@PAGEOFF]
	str	x13, [sp, #112]                 ; 8-byte Folded Spill
	add	x10, x13, x12, lsl #4
	add	x9, x9, x12, lsl #6
	stp	x9, x10, [sp, #24]              ; 16-byte Folded Spill
	stp	q18, q17, [sp, #128]            ; 32-byte Folded Spill
	b	LBB16_10
LBB16_8:                                ;   in Loop: Header=BB16_10 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	add	x8, x20, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
LBB16_9:                                ;   in Loop: Header=BB16_10 Depth=1
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	ldp	q18, q17, [sp, #128]            ; 32-byte Folded Reload
LBB16_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_12 Depth 2
                                        ;     Child Loop BB16_15 Depth 2
	ldr	x24, [x8]
	ldr	x8, [x27]
	mov	w9, #3                          ; =0x3
	sub	x9, x9, x19
	mov	w10, #56                        ; =0x38
	umaddl	x25, w9, w10, x8
	ldr	x8, [x27, #24]
	ldur	x9, [x29, #-184]                ; 8-byte Folded Reload
	cmp	x9, #4
	b.lo	LBB16_13
; %bb.11:                               ;   in Loop: Header=BB16_10 Depth=1
	ld1r.16b	{ v0 }, [x25]
	add	x9, x25, #8
	ld1r.16b	{ v1 }, [x9]
	ldp	q2, q3, [sp, #48]               ; 32-byte Folded Reload
	sub.16b	v0, v3, v0
	sub.16b	v1, v2, v1
	add	x9, x25, #48
	ld1r.16b	{ v2 }, [x9]
	add	x9, x25, #49
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v2
	ldr	x9, [sp, #112]                  ; 8-byte Folded Reload
	add	x9, x8, x9
	ldr	x10, [sp, #96]                  ; 8-byte Folded Reload
	add	x10, x24, x10
	ldr	x11, [sp, #160]                 ; 8-byte Folded Reload
LBB16_12:                               ;   Parent Loop BB16_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	q5, q6, [x10, #-32]
	ushl.16b	v7, v5, v0
	and.16b	v7, v7, v17
	ushl.16b	v5, v5, v1
	and.16b	v5, v5, v18
	orr.16b	v5, v5, v7
	ushl.16b	v7, v6, v0
	and.16b	v7, v7, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	ldp	q6, q7, [x10], #64
	ushl.16b	v16, v6, v0
	and.16b	v16, v16, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v16
	ushl.16b	v16, v7, v0
	and.16b	v16, v16, v17
	ushl.16b	v7, v7, v1
	and.16b	v7, v7, v18
	orr.16b	v7, v7, v16
	addp.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	and.16b	v6, v5, v2
	cmeq.16b	v6, v6, v2
	and.16b	v6, v6, v3
	eor.16b	v5, v6, v5
	and.16b	v5, v5, v4
	str	q5, [x9], #16
	subs	x11, x11, #1
	b.ne	LBB16_12
LBB16_13:                               ;   in Loop: Header=BB16_10 Depth=1
	cmp	x21, x22
	b.hs	LBB16_16
; %bb.14:                               ;   in Loop: Header=BB16_10 Depth=1
	ldr	x9, [sp, #32]                   ; 8-byte Folded Reload
	add	x26, x8, x9
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	add	x27, x24, x8
	mov	x28, x21
LBB16_15:                               ;   Parent Loop BB16_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x28, x28, #1
	add	x26, x26, #4
	add	x27, x27, #16
	cmp	x28, x22
	b.lo	LBB16_15
LBB16_16:                               ;   in Loop: Header=BB16_10 Depth=1
	ldr	w8, [x20, #4]
	mov	w26, #-1                        ; =0xffffffff
	ldaddal	w26, w9, [x20]
	cmp	w9, #1
	b.ne	LBB16_18
; %bb.17:                               ;   in Loop: Header=BB16_10 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	add	x8, x20, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x27, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB16_19
LBB16_18:                               ;   in Loop: Header=BB16_10 Depth=1
	stur	w8, [x29, #-124]
	sub	x8, x29, #124
	stur	x8, [x29, #-136]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	stp	x23, x8, [x29, #-176]
	stur	w9, [x29, #-160]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp77:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp78:
	ldr	x27, [sp, #88]                  ; 8-byte Folded Reload
LBB16_19:                               ;   in Loop: Header=BB16_10 Depth=1
	ldp	x2, x3, [x27, #16]
	ldr	x4, [x27, #32]
	mov	x0, x25
	mov	x1, x24
	ldr	x5, [sp, #192]                  ; 8-byte Folded Reload
	mov	x6, x22
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	cmp	x19, #3
	b.eq	LBB16_71
; %bb.20:                               ;   in Loop: Header=BB16_10 Depth=1
	add	x19, x19, #1
	ldr	w8, [x20, #4]
	ldaddal	w26, w9, [x20]
	cmp	w9, #1
	b.eq	LBB16_8
; %bb.21:                               ;   in Loop: Header=BB16_10 Depth=1
	stur	w8, [x29, #-124]
	sub	x8, x29, #124
	stur	x8, [x29, #-136]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	stp	x23, x8, [x29, #-176]
	stur	w9, [x29, #-160]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp80:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp81:
	b	LBB16_9
LBB16_22:
Lloh80:
	adrp	x10, lCPI16_0@PAGE
Lloh81:
	ldr	q1, [x10, lCPI16_0@PAGEOFF]
	add	x10, x9, #8
	ld1r.16b	{ v2 }, [x10]
Lloh82:
	adrp	x10, lCPI16_1@PAGE
Lloh83:
	ldr	q3, [x10, lCPI16_1@PAGEOFF]
	add	x10, x9, #48
	ld1r.16b	{ v0 }, [x10]
	ld1r.16b	{ v4 }, [x9]
	sub.16b	v1, v1, v4
	sub.16b	v2, v3, v2
	add	x9, x9, #49
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v0
Lloh84:
	adrp	x9, lCPI16_2@PAGE
Lloh85:
	ldr	q5, [x9, lCPI16_2@PAGEOFF]
Lloh86:
	adrp	x9, lCPI16_3@PAGE
Lloh87:
	ldr	q6, [x9, lCPI16_3@PAGEOFF]
	add	x9, x23, x1, lsl #16
	add	x10, x11, x1, lsl #18
	add	x10, x10, #32
LBB16_23:                               ; =>This Inner Loop Header: Depth=1
	ldp	q7, q16, [x10, #-32]
	ushl.16b	v17, v7, v1
	and.16b	v17, v17, v5
	ushl.16b	v7, v7, v2
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v17
	ushl.16b	v17, v16, v1
	and.16b	v17, v17, v5
	ushl.16b	v16, v16, v2
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	ldp	q16, q17, [x10], #64
	ushl.16b	v18, v16, v1
	and.16b	v18, v18, v5
	ushl.16b	v16, v16, v2
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v18
	ushl.16b	v18, v17, v1
	and.16b	v18, v18, v5
	ushl.16b	v17, v17, v2
	and.16b	v17, v17, v6
	orr.16b	v17, v17, v18
	addp.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	and.16b	v16, v7, v0
	cmeq.16b	v16, v16, v0
	and.16b	v16, v16, v3
	eor.16b	v7, v16, v7
	and.16b	v7, v7, v4
	str	q7, [x9, x8]
	add	x8, x8, #16
	cmp	x8, #16, lsl #12                ; =65536
	b.ne	LBB16_23
; %bb.24:
	mov	x19, x11
	add	x24, x20, #4
	ldr	w8, [x20, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x20]
	cmp	w9, #1
	b.ne	LBB16_56
; %bb.25:
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	mov	w8, #1                          ; =0x1
	ldaddl	w8, w8, [x24]
	mov	x0, x24
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	b	LBB16_57
LBB16_26:
	add	x10, x9, #32
	str	x10, [sp, #96]                  ; 8-byte Folded Spill
Lloh88:
	adrp	x10, lCPI16_0@PAGE
Lloh89:
	ldr	q0, [x10, lCPI16_0@PAGEOFF]
	str	q0, [sp, #64]                   ; 16-byte Folded Spill
Lloh90:
	adrp	x10, lCPI16_1@PAGE
Lloh91:
	ldr	q0, [x10, lCPI16_1@PAGEOFF]
	str	q0, [sp, #32]                   ; 16-byte Folded Spill
Lloh92:
	adrp	x10, lCPI16_2@PAGE
Lloh93:
	ldr	q17, [x10, lCPI16_2@PAGEOFF]
Lloh94:
	adrp	x10, lCPI16_3@PAGE
Lloh95:
	ldr	q18, [x10, lCPI16_3@PAGEOFF]
	mov	w28, #2                         ; =0x2
	str	x13, [sp, #112]                 ; 8-byte Folded Spill
	add	x10, x13, x12, lsl #4
	add	x9, x9, x12, lsl #6
	stp	x9, x10, [sp, #16]              ; 16-byte Folded Spill
	stp	q18, q17, [sp, #128]            ; 32-byte Folded Spill
	b	LBB16_29
LBB16_27:                               ;   in Loop: Header=BB16_29 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	add	x8, x20, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
LBB16_28:                               ;   in Loop: Header=BB16_29 Depth=1
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	ldp	q18, q17, [sp, #128]            ; 32-byte Folded Reload
LBB16_29:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_31 Depth 2
                                        ;     Child Loop BB16_34 Depth 2
	ldr	x24, [x8]
	ldr	x8, [x27]
	mov	w9, #56                         ; =0x38
	madd	x25, x19, x9, x8
	ldr	x8, [x27, #24]
	ldur	x9, [x29, #-184]                ; 8-byte Folded Reload
	cmp	x9, #4
	b.lo	LBB16_32
; %bb.30:                               ;   in Loop: Header=BB16_29 Depth=1
	ld1r.16b	{ v0 }, [x25]
	add	x9, x25, #8
	ld1r.16b	{ v1 }, [x9]
	ldr	q2, [sp, #64]                   ; 16-byte Folded Reload
	sub.16b	v0, v2, v0
	ldr	q2, [sp, #32]                   ; 16-byte Folded Reload
	sub.16b	v1, v2, v1
	add	x9, x25, #48
	ld1r.16b	{ v2 }, [x9]
	add	x9, x25, #49
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v2
	ldr	x9, [sp, #112]                  ; 8-byte Folded Reload
	add	x9, x8, x9
	ldr	x10, [sp, #96]                  ; 8-byte Folded Reload
	add	x10, x24, x10
	ldr	x11, [sp, #160]                 ; 8-byte Folded Reload
LBB16_31:                               ;   Parent Loop BB16_29 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	q5, q6, [x10, #-32]
	ushl.16b	v7, v5, v0
	and.16b	v7, v7, v17
	ushl.16b	v5, v5, v1
	and.16b	v5, v5, v18
	orr.16b	v5, v5, v7
	ushl.16b	v7, v6, v0
	and.16b	v7, v7, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	ldp	q6, q7, [x10], #64
	ushl.16b	v16, v6, v0
	and.16b	v16, v16, v17
	ushl.16b	v6, v6, v1
	and.16b	v6, v6, v18
	orr.16b	v6, v6, v16
	ushl.16b	v16, v7, v0
	and.16b	v16, v16, v17
	ushl.16b	v7, v7, v1
	and.16b	v7, v7, v18
	orr.16b	v7, v7, v16
	addp.16b	v6, v6, v7
	addp.16b	v5, v5, v6
	and.16b	v6, v5, v2
	cmeq.16b	v6, v6, v2
	and.16b	v6, v6, v3
	eor.16b	v5, v6, v5
	and.16b	v5, v5, v4
	str	q5, [x9], #16
	subs	x11, x11, #1
	b.ne	LBB16_31
LBB16_32:                               ;   in Loop: Header=BB16_29 Depth=1
	cmp	x21, x22
	b.hs	LBB16_35
; %bb.33:                               ;   in Loop: Header=BB16_29 Depth=1
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	add	x26, x8, x9
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	add	x27, x24, x8
	mov	x20, x21
LBB16_34:                               ;   Parent Loop BB16_29 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x20, x20, #1
	add	x26, x26, #4
	add	x27, x27, #16
	cmp	x20, x22
	b.lo	LBB16_34
LBB16_35:                               ;   in Loop: Header=BB16_29 Depth=1
	ldr	x20, [sp, #48]                  ; 8-byte Folded Reload
	ldr	w8, [x20, #4]
	mov	w26, #-1                        ; =0xffffffff
	ldaddal	w26, w9, [x20]
	cmp	w9, #1
	b.ne	LBB16_37
; %bb.36:                               ;   in Loop: Header=BB16_29 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	add	x8, x20, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x27, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB16_38
LBB16_37:                               ;   in Loop: Header=BB16_29 Depth=1
	stur	w8, [x29, #-124]
	sub	x8, x29, #124
	stur	x8, [x29, #-136]
	stur	w28, [x29, #-92]
	stp	x23, x8, [x29, #-176]
	stur	w28, [x29, #-160]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp71:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp72:
	ldr	x27, [sp, #88]                  ; 8-byte Folded Reload
LBB16_38:                               ;   in Loop: Header=BB16_29 Depth=1
	ldp	x2, x3, [x27, #16]
	ldr	x4, [x27, #32]
	mov	x0, x25
	mov	x1, x24
	ldr	x5, [sp, #192]                  ; 8-byte Folded Reload
	mov	x6, x22
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	cmp	x19, #3
	b.eq	LBB16_71
; %bb.39:                               ;   in Loop: Header=BB16_29 Depth=1
	add	x19, x19, #1
	ldr	w8, [x20, #4]
	ldaddal	w26, w9, [x20]
	cmp	w9, #1
	b.eq	LBB16_27
; %bb.40:                               ;   in Loop: Header=BB16_29 Depth=1
	stur	w8, [x29, #-124]
	sub	x8, x29, #124
	stur	x8, [x29, #-136]
	stur	w28, [x29, #-92]
	stp	x23, x8, [x29, #-176]
	stur	w28, [x29, #-160]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp74:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp75:
	b	LBB16_28
LBB16_41:
	stur	w8, [x29, #-124]
	sub	x8, x29, #124
	stur	x8, [x29, #-136]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	stp	x24, x8, [x29, #-176]
	stur	w9, [x29, #-160]
	sub	x8, x29, #92
	stp	x24, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp65:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp66:
LBB16_42:
	mov	x2, x19
	mov	x11, #0                         ; =0x0
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	add	x6, x8, #4, lsl #12             ; =16384
	ldr	x8, [x27]
	add	x26, x8, #168
	ldr	x4, [x27, #16]
	mov	w12, #56                        ; =0x38
	mov	w21, #65536                     ; =0x10000
	movi.16b	v20, #3
	movi.16b	v21, #12
	movi.16b	v22, #48
	mov	w9, #1                          ; =0x1
	str	x6, [sp, #192]                  ; 8-byte Folded Spill
	str	x24, [sp, #24]                  ; 8-byte Folded Spill
	b	LBB16_45
LBB16_43:                               ;   in Loop: Header=BB16_45 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x10]
	add	x8, x10, #4
	mov	w9, #1                          ; =0x1
	ldaddl	w9, w8, [x8]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x10, [sp, #88]                  ; 8-byte Folded Reload
LBB16_44:                               ;   in Loop: Header=BB16_45 Depth=1
	ldr	x6, [sp, #192]                  ; 8-byte Folded Reload
	ldr	x11, [sp, #32]                  ; 8-byte Folded Reload
	mov	w12, #56                        ; =0x38
	movi.16b	v20, #3
	movi.16b	v21, #12
	movi.16b	v22, #48
	ldur	x3, [x29, #-184]                ; 8-byte Folded Reload
	mov	w8, #3                          ; =0x3
	sub	x9, x8, x11
	ldr	x8, [x10]
	umaddl	x26, w9, w12, x8
	ldr	x4, [x10, #16]
	add	x9, x11, #1
	mov	x23, x3
	mov	x2, x4
	cmp	x11, #3
	b.eq	LBB16_55
LBB16_45:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_50 Depth 2
                                        ;       Child Loop BB16_52 Depth 3
	mov	x10, x11
	mov	x1, x22
	mov	x22, x23
	mov	w11, #2                         ; =0x2
	sub	x10, x11, x10
	str	x9, [sp, #32]                   ; 8-byte Folded Spill
	umaddl	x11, w10, w12, x8
	ldrb	w9, [x11]
	ldrb	w8, [x11, #8]
	add	x10, x11, #48
	ld1r.16b	{ v23 }, [x10]
	str	x11, [sp, #184]                 ; 8-byte Folded Spill
	add	x10, x11, #49
	ld1r.16b	{ v24 }, [x10]
	ldp	q0, q1, [x26, #16]
	stp	q0, q1, [x29, #-176]
	ldur	w10, [x29, #-176]
	ldur	w11, [x29, #-168]
	ldr	x12, [sp, #64]                  ; 8-byte Folded Reload
	add	w10, w10, w12
	and	x19, x10, #0xffff
	add	w10, w11, w12
	and	x20, x10, #0xffff
	stp	x19, x20, [x29, #-176]
	ldur	w10, [x29, #-160]
	ldur	w11, [x29, #-152]
	add	w10, w10, w12
	and	x28, x10, #0xffff
	add	w10, w11, w12
	and	x25, x10, #0xffff
	stp	x28, x25, [x29, #-160]
	cmn	x12, #4, lsl #12                ; =16384
	stur	x1, [x29, #-184]                ; 8-byte Folded Spill
	b.ne	LBB16_48
LBB16_46:                               ;   in Loop: Header=BB16_45 Depth=1
	ldr	x10, [sp, #48]                  ; 8-byte Folded Reload
	ldr	w8, [x10, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x10]
	cmp	w9, #1
	b.eq	LBB16_43
; %bb.47:                               ;   in Loop: Header=BB16_45 Depth=1
	stur	w8, [x29, #-124]
	sub	x9, x29, #124
	stur	x9, [x29, #-136]
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-92]
	ldr	x24, [sp, #24]                  ; 8-byte Folded Reload
	stp	x24, x9, [x29, #-176]
	stur	w8, [x29, #-160]
	sub	x8, x29, #92
	stp	x24, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp68:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp69:
	ldr	x10, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB16_44
LBB16_48:                               ;   in Loop: Header=BB16_45 Depth=1
	neg	w9, w9
	dup.16b	v25, w9
	neg	w8, w8
	dup.16b	v26, w8
	mvn.16b	v27, v23
	ldr	x27, [sp, #64]                  ; 8-byte Folded Reload
	stp	q24, q23, [sp, #144]            ; 32-byte Folded Spill
	stp	q26, q25, [sp, #112]            ; 32-byte Folded Spill
	str	q27, [sp, #96]                  ; 16-byte Folded Spill
	b	LBB16_50
LBB16_49:                               ;   in Loop: Header=BB16_50 Depth=2
	add	x8, x23, x19
	cmp	x8, #16, lsl #12                ; =65536
	csel	x19, xzr, x8, eq
	add	x8, x23, x20
	cmp	x8, #16, lsl #12                ; =65536
	csel	x20, xzr, x8, eq
	stp	x19, x20, [x29, #-176]
	add	x8, x23, x28
	cmp	x8, #16, lsl #12                ; =65536
	csel	x28, xzr, x8, eq
	add	x8, x23, x25
	cmp	x8, #16, lsl #12                ; =65536
	csel	x25, xzr, x8, eq
	stp	x28, x25, [x29, #-160]
	add	x27, x23, x27
	cmp	x27, x6
	b.hs	LBB16_46
LBB16_50:                               ;   Parent Loop BB16_45 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB16_52 Depth 3
	sub	x8, x6, x27
	sub	x9, x21, x19
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x20
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x28
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x25
	cmp	x9, x8
	csel	x23, x9, x8, lo
	lsl	x8, x27, #4
	add	x9, x1, x27, lsl #2
	cmp	x23, #4
	b.lo	LBB16_53
; %bb.51:                               ;   in Loop: Header=BB16_50 Depth=2
	lsr	x10, x23, #2
	add	x11, x22, x25, lsl #2
	add	x12, x22, x28, lsl #2
	add	x13, x22, x20, lsl #2
	add	x14, x4, x8
	add	x15, x2, x8
	mov	x16, x9
	add	x17, x22, x19, lsl #2
LBB16_52:                               ;   Parent Loop BB16_45 Depth=1
                                        ;     Parent Loop BB16_50 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x0, x26, #48
	ld1r.16b	{ v0 }, [x0]
	ld4.16b	{ v1, v2, v3, v4 }, [x15], #64
	ldr	q5, [x17], #16
	bic.16b	v6, v1, v0
	sub.16b	v5, v6, v5
	ldr	q6, [x13], #16
	bic.16b	v7, v2, v0
	sub.16b	v6, v7, v6
	ldr	q7, [x12], #16
	bic.16b	v16, v3, v0
	sub.16b	v7, v16, v7
	mov.16b	v16, v0
	bsl.16b	v16, v1, v5
	mov.16b	v17, v0
	bsl.16b	v17, v2, v6
	mov.16b	v18, v0
	bsl.16b	v18, v3, v7
	ldr	q5, [x11], #16
	bic.16b	v6, v4, v0
	sub.16b	v5, v6, v5
	mov.16b	v19, v0
	bsl.16b	v19, v4, v5
	ushl.16b	v0, v16, v25
	ushl.16b	v1, v16, v26
	sli.16b	v0, v1, #1
	ushl.16b	v1, v17, v25
	ushl.16b	v2, v17, v26
	and.16b	v0, v0, v20
	sli.16b	v1, v2, #1
	shl.16b	v1, v1, #2
	ushl.16b	v2, v18, v25
	ushl.16b	v3, v18, v26
	sli.16b	v2, v3, #1
	and.16b	v1, v1, v21
	shl.16b	v2, v2, #4
	and.16b	v2, v2, v22
	ushl.16b	v3, v19, v25
	ushl.16b	v4, v19, v26
	sli.16b	v3, v4, #1
	orr.16b	v0, v0, v1
	shl.16b	v1, v3, #6
	orr.16b	v1, v1, v2
	orr.16b	v0, v1, v0
	and.16b	v1, v0, v23
	cmeq.16b	v1, v1, v23
	st4.16b	{ v16, v17, v18, v19 }, [x14], #64
	and.16b	v1, v1, v24
	eor.16b	v0, v1, v0
	and.16b	v0, v0, v27
	str	q0, [x16], #16
	subs	x10, x10, #1
	b.ne	LBB16_52
LBB16_53:                               ;   in Loop: Header=BB16_50 Depth=2
	and	x5, x23, #0xfffffffffffffffc
	cmp	x5, x23
	b.eq	LBB16_49
; %bb.54:                               ;   in Loop: Header=BB16_50 Depth=2
	str	x9, [sp]
	add	x1, x2, x8
	mov	x24, x2
	add	x2, x4, x8
	mov	x21, x4
	sub	x4, x29, #176
	mov	x0, x26
	mov	x3, x22
	mov	x6, x23
	ldr	x7, [sp, #184]                  ; 8-byte Folded Reload
	bl	__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	ldp	q27, q26, [sp, #96]             ; 32-byte Folded Reload
	ldp	q25, q24, [sp, #128]            ; 32-byte Folded Reload
	ldr	q23, [sp, #160]                 ; 16-byte Folded Reload
	mov	x4, x21
	mov	w21, #65536                     ; =0x10000
	ldur	x1, [x29, #-184]                ; 8-byte Folded Reload
	movi.16b	v22, #48
	movi.16b	v21, #12
	movi.16b	v20, #3
	ldr	x6, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x24
	b	LBB16_49
LBB16_55:
	mov	x0, x26
	mov	x1, x4
	mov	x2, x4
	mov	w4, #65536                      ; =0x10000
	ldr	x5, [sp, #64]                   ; 8-byte Folded Reload
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	b	LBB16_71
LBB16_56:
	stur	w8, [x29, #-124]
	sub	x8, x29, #124
	stur	x8, [x29, #-136]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	stp	x24, x8, [x29, #-176]
	stur	w9, [x29, #-160]
	sub	x8, x29, #92
	stp	x24, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp59:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp60:
LBB16_57:
	mov	x2, x19
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	add	x6, x8, #4, lsl #12             ; =16384
	ldr	x26, [x27]
	mov	w10, #56                        ; =0x38
	ldr	x4, [x27, #16]
	mov	w21, #65536                     ; =0x10000
	movi.16b	v20, #3
	movi.16b	v21, #12
	movi.16b	v22, #48
	mov	w9, #1                          ; =0x1
	mov	x8, x26
	str	x6, [sp, #192]                  ; 8-byte Folded Spill
	str	x24, [sp, #24]                  ; 8-byte Folded Spill
	b	LBB16_60
LBB16_58:                               ;   in Loop: Header=BB16_60 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x10]
	add	x8, x10, #4
	mov	w9, #1                          ; =0x1
	ldaddl	w9, w8, [x8]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
LBB16_59:                               ;   in Loop: Header=BB16_60 Depth=1
	ldr	x6, [sp, #192]                  ; 8-byte Folded Reload
	mov	w10, #56                        ; =0x38
	movi.16b	v20, #3
	movi.16b	v21, #12
	movi.16b	v22, #48
	ldur	x3, [x29, #-184]                ; 8-byte Folded Reload
	ldr	x9, [sp, #32]                   ; 8-byte Folded Reload
	ldr	x4, [x8, #16]
	ldr	x8, [x8]
	madd	x26, x9, x10, x8
	mov	x23, x3
	mov	x2, x4
	cmp	x9, #3
	add	x9, x9, #1
	b.eq	LBB16_70
LBB16_60:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_65 Depth 2
                                        ;       Child Loop BB16_67 Depth 3
	mov	x1, x22
	mov	x22, x23
	str	x9, [sp, #32]                   ; 8-byte Folded Spill
	madd	x11, x9, x10, x8
	ldrb	w9, [x11]
	ldrb	w8, [x11, #8]
	add	x10, x11, #48
	ld1r.16b	{ v23 }, [x10]
	str	x11, [sp, #184]                 ; 8-byte Folded Spill
	add	x10, x11, #49
	ld1r.16b	{ v24 }, [x10]
	ldp	q0, q1, [x26, #16]
	stp	q0, q1, [x29, #-176]
	ldur	w10, [x29, #-176]
	ldur	w11, [x29, #-168]
	ldr	x12, [sp, #64]                  ; 8-byte Folded Reload
	add	w10, w10, w12
	and	x19, x10, #0xffff
	add	w10, w11, w12
	and	x20, x10, #0xffff
	stp	x19, x20, [x29, #-176]
	ldur	w10, [x29, #-160]
	ldur	w11, [x29, #-152]
	add	w10, w10, w12
	and	x28, x10, #0xffff
	add	w10, w11, w12
	and	x25, x10, #0xffff
	stp	x28, x25, [x29, #-160]
	cmn	x12, #4, lsl #12                ; =16384
	stur	x1, [x29, #-184]                ; 8-byte Folded Spill
	b.ne	LBB16_63
LBB16_61:                               ;   in Loop: Header=BB16_60 Depth=1
	ldr	x10, [sp, #48]                  ; 8-byte Folded Reload
	ldr	w8, [x10, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x10]
	cmp	w9, #1
	b.eq	LBB16_58
; %bb.62:                               ;   in Loop: Header=BB16_60 Depth=1
	stur	w8, [x29, #-124]
	sub	x8, x29, #124
	stur	x8, [x29, #-136]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	ldr	x24, [sp, #24]                  ; 8-byte Folded Reload
	stp	x24, x8, [x29, #-176]
	stur	w9, [x29, #-160]
	sub	x8, x29, #92
	stp	x24, x8, [x29, #-120]
	sub	x8, x29, #136
	stur	x8, [x29, #-104]
Ltmp62:
	sub	x0, x29, #120
	sub	x1, x29, #176
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp63:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	b	LBB16_59
LBB16_63:                               ;   in Loop: Header=BB16_60 Depth=1
	neg	w9, w9
	dup.16b	v25, w9
	neg	w8, w8
	dup.16b	v26, w8
	mvn.16b	v27, v23
	ldr	x27, [sp, #64]                  ; 8-byte Folded Reload
	stp	q24, q23, [sp, #144]            ; 32-byte Folded Spill
	stp	q26, q25, [sp, #112]            ; 32-byte Folded Spill
	str	q27, [sp, #96]                  ; 16-byte Folded Spill
	b	LBB16_65
LBB16_64:                               ;   in Loop: Header=BB16_65 Depth=2
	add	x8, x23, x19
	cmp	x8, #16, lsl #12                ; =65536
	csel	x19, xzr, x8, eq
	add	x8, x23, x20
	cmp	x8, #16, lsl #12                ; =65536
	csel	x20, xzr, x8, eq
	stp	x19, x20, [x29, #-176]
	add	x8, x23, x28
	cmp	x8, #16, lsl #12                ; =65536
	csel	x28, xzr, x8, eq
	add	x8, x23, x25
	cmp	x8, #16, lsl #12                ; =65536
	csel	x25, xzr, x8, eq
	stp	x28, x25, [x29, #-160]
	add	x27, x23, x27
	cmp	x27, x6
	b.hs	LBB16_61
LBB16_65:                               ;   Parent Loop BB16_60 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB16_67 Depth 3
	sub	x8, x6, x27
	sub	x9, x21, x19
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x20
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x28
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x25
	cmp	x9, x8
	csel	x23, x9, x8, lo
	lsl	x8, x27, #4
	add	x9, x1, x27, lsl #2
	cmp	x23, #4
	b.lo	LBB16_68
; %bb.66:                               ;   in Loop: Header=BB16_65 Depth=2
	lsr	x10, x23, #2
	add	x11, x22, x25, lsl #2
	add	x12, x22, x28, lsl #2
	add	x13, x22, x20, lsl #2
	add	x14, x4, x8
	add	x15, x2, x8
	mov	x16, x9
	add	x17, x22, x19, lsl #2
LBB16_67:                               ;   Parent Loop BB16_60 Depth=1
                                        ;     Parent Loop BB16_65 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x0, x26, #48
	ld1r.16b	{ v0 }, [x0]
	ld4.16b	{ v1, v2, v3, v4 }, [x15], #64
	ldr	q5, [x17], #16
	orr.16b	v6, v1, v0
	add.16b	v5, v6, v5
	ldr	q6, [x13], #16
	orr.16b	v7, v2, v0
	add.16b	v6, v7, v6
	ldr	q7, [x12], #16
	orr.16b	v16, v3, v0
	add.16b	v7, v7, v16
	mov.16b	v16, v0
	bsl.16b	v16, v1, v5
	mov.16b	v17, v0
	bsl.16b	v17, v2, v6
	mov.16b	v18, v0
	bsl.16b	v18, v3, v7
	ldr	q5, [x11], #16
	orr.16b	v6, v4, v0
	add.16b	v5, v5, v6
	mov.16b	v19, v0
	bsl.16b	v19, v4, v5
	ushl.16b	v0, v16, v25
	ushl.16b	v1, v16, v26
	sli.16b	v0, v1, #1
	ushl.16b	v1, v17, v25
	ushl.16b	v2, v17, v26
	and.16b	v0, v0, v20
	sli.16b	v1, v2, #1
	shl.16b	v1, v1, #2
	ushl.16b	v2, v18, v25
	ushl.16b	v3, v18, v26
	sli.16b	v2, v3, #1
	and.16b	v1, v1, v21
	shl.16b	v2, v2, #4
	and.16b	v2, v2, v22
	ushl.16b	v3, v19, v25
	ushl.16b	v4, v19, v26
	sli.16b	v3, v4, #1
	orr.16b	v0, v0, v1
	shl.16b	v1, v3, #6
	orr.16b	v1, v1, v2
	orr.16b	v0, v1, v0
	and.16b	v1, v0, v23
	cmeq.16b	v1, v1, v23
	st4.16b	{ v16, v17, v18, v19 }, [x14], #64
	and.16b	v1, v1, v24
	eor.16b	v0, v1, v0
	and.16b	v0, v0, v27
	str	q0, [x16], #16
	subs	x10, x10, #1
	b.ne	LBB16_67
LBB16_68:                               ;   in Loop: Header=BB16_65 Depth=2
	and	x5, x23, #0xfffffffffffffffc
	cmp	x5, x23
	b.eq	LBB16_64
; %bb.69:                               ;   in Loop: Header=BB16_65 Depth=2
	str	x9, [sp]
	add	x1, x2, x8
	mov	x24, x2
	add	x2, x4, x8
	mov	x21, x4
	sub	x4, x29, #176
	mov	x0, x26
	mov	x3, x22
	mov	x6, x23
	ldr	x7, [sp, #184]                  ; 8-byte Folded Reload
	bl	__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	ldp	q27, q26, [sp, #96]             ; 32-byte Folded Reload
	ldp	q25, q24, [sp, #128]            ; 32-byte Folded Reload
	ldr	q23, [sp, #160]                 ; 16-byte Folded Reload
	mov	x4, x21
	mov	w21, #65536                     ; =0x10000
	ldur	x1, [x29, #-184]                ; 8-byte Folded Reload
	movi.16b	v22, #48
	movi.16b	v21, #12
	movi.16b	v20, #3
	ldr	x6, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x24
	b	LBB16_64
LBB16_70:
	mov	x0, x26
	mov	x1, x4
	mov	x2, x4
	mov	w4, #65536                      ; =0x10000
	ldr	x5, [sp, #64]                   ; 8-byte Folded Reload
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
LBB16_71:
	ldp	x29, x30, [sp, #384]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #368]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #352]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #304]            ; 16-byte Folded Reload
	add	sp, sp, #400
	ret
LBB16_72:
Ltmp61:
	bl	___clang_call_terminate
LBB16_73:
Ltmp67:
	bl	___clang_call_terminate
LBB16_74:
Ltmp76:
	bl	___clang_call_terminate
LBB16_75:
Ltmp82:
	bl	___clang_call_terminate
LBB16_76:
Ltmp73:
	bl	___clang_call_terminate
LBB16_77:
Ltmp79:
	bl	___clang_call_terminate
LBB16_78:
Ltmp64:
	bl	___clang_call_terminate
LBB16_79:
Ltmp70:
	bl	___clang_call_terminate
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdrp	Lloh68, Lloh70
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpAdrp	Lloh76, Lloh78
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpAdrp	Lloh74, Lloh76
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAdrp	Lloh72, Lloh74
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdrp	Lloh84, Lloh86
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpAdrp	Lloh92, Lloh94
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpAdrp	Lloh90, Lloh92
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpAdrp	Lloh88, Lloh90
	.loh AdrpLdr	Lloh88, Lloh89
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Ltmp77-Lfunc_begin5            ; >> Call Site 1 <<
	.uleb128 Ltmp78-Ltmp77                  ;   Call between Ltmp77 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin5            ;     jumps to Ltmp79
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp80-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp81-Ltmp80                  ;   Call between Ltmp80 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin5            ;     jumps to Ltmp82
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp71-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Ltmp72-Ltmp71                  ;   Call between Ltmp71 and Ltmp72
	.uleb128 Ltmp73-Lfunc_begin5            ;     jumps to Ltmp73
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp74-Lfunc_begin5            ; >> Call Site 4 <<
	.uleb128 Ltmp75-Ltmp74                  ;   Call between Ltmp74 and Ltmp75
	.uleb128 Ltmp76-Lfunc_begin5            ;     jumps to Ltmp76
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp65-Lfunc_begin5            ; >> Call Site 5 <<
	.uleb128 Ltmp66-Ltmp65                  ;   Call between Ltmp65 and Ltmp66
	.uleb128 Ltmp67-Lfunc_begin5            ;     jumps to Ltmp67
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp68-Lfunc_begin5            ; >> Call Site 6 <<
	.uleb128 Ltmp69-Ltmp68                  ;   Call between Ltmp68 and Ltmp69
	.uleb128 Ltmp70-Lfunc_begin5            ;     jumps to Ltmp70
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp59-Lfunc_begin5            ; >> Call Site 7 <<
	.uleb128 Ltmp60-Ltmp59                  ;   Call between Ltmp59 and Ltmp60
	.uleb128 Ltmp61-Lfunc_begin5            ;     jumps to Ltmp61
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp62-Lfunc_begin5            ; >> Call Site 8 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin5            ;     jumps to Ltmp64
	.byte	1                               ;   On action: 1
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE ; -- Begin function _ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
	.globl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
	.weak_def_can_be_hidden	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
	.p2align	2
__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE: ; @_ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x22, x2
	mov	x19, x1
	mov	x20, x0
	mov	w23, #64                        ; =0x40
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
LBB17_1:                                ; =>This Inner Loop Header: Depth=1
	ldp	x8, x9, [x20]
	ldr	w9, [x9]
	sub	w10, w9, #1
	cmp	w10, #2
	b.hs	LBB17_3
; %bb.2:                                ;   in Loop: Header=BB17_1 Depth=1
	ldapr	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.eq	LBB17_6
	b	LBB17_35
LBB17_3:                                ;   in Loop: Header=BB17_1 Depth=1
	cmp	w9, #5
	b.ne	LBB17_5
; %bb.4:                                ;   in Loop: Header=BB17_1 Depth=1
	ldar	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.eq	LBB17_6
	b	LBB17_35
LBB17_5:                                ;   in Loop: Header=BB17_1 Depth=1
	ldr	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.ne	LBB17_35
LBB17_6:                                ;   in Loop: Header=BB17_1 Depth=1
	subs	w23, w23, #1
	b.ne	LBB17_1
; %bb.7:
	cbz	x22, LBB17_25
LBB17_8:                                ; =>This Inner Loop Header: Depth=1
	ldp	x8, x9, [x20]
	ldr	w9, [x9]
	sub	w10, w9, #1
	cmp	w10, #2
	b.hs	LBB17_10
; %bb.9:                                ;   in Loop: Header=BB17_8 Depth=1
	ldapr	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.eq	LBB17_13
	b	LBB17_35
LBB17_10:                               ;   in Loop: Header=BB17_8 Depth=1
	cmp	w9, #5
	b.ne	LBB17_12
; %bb.11:                               ;   in Loop: Header=BB17_8 Depth=1
	ldar	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.eq	LBB17_13
	b	LBB17_35
LBB17_12:                               ;   in Loop: Header=BB17_8 Depth=1
	ldr	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.ne	LBB17_35
LBB17_13:                               ;   in Loop: Header=BB17_8 Depth=1
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	cmp	x22, x8
	b.lt	LBB17_36
; %bb.14:                               ;   in Loop: Header=BB17_8 Depth=1
	cmp	x8, #4001
	b.lt	LBB17_8
; %bb.15:                               ;   in Loop: Header=BB17_8 Depth=1
	ldr	x23, [x19]
	mov	x0, x23
	bl	__ZNSt3__123__libcpp_atomic_monitorEPVKv
	mov	x1, x0
	ldr	x8, [x19]
	ldr	w9, [x19, #16]
	sub	w10, w9, #1
	cmp	w10, #2
	b.hs	LBB17_17
; %bb.16:                               ;   in Loop: Header=BB17_8 Depth=1
	ldapr	w8, [x8]
	b	LBB17_20
LBB17_17:                               ;   in Loop: Header=BB17_8 Depth=1
	cmp	w9, #5
	b.ne	LBB17_19
; %bb.18:                               ;   in Loop: Header=BB17_8 Depth=1
	ldar	w8, [x8]
	b	LBB17_20
LBB17_19:                               ;   in Loop: Header=BB17_8 Depth=1
	ldr	w8, [x8]
LBB17_20:                               ;   in Loop: Header=BB17_8 Depth=1
	ldr	x9, [x19, #8]
	ldr	w9, [x9]
	cmp	w8, w9
	b.ne	LBB17_35
; %bb.21:                               ;   in Loop: Header=BB17_8 Depth=1
	mov	x0, x23
	bl	__ZNSt3__120__libcpp_atomic_waitEPVKvx
	b	LBB17_8
LBB17_22:                               ;   in Loop: Header=BB17_25 Depth=1
	ldapr	w8, [x8]
LBB17_23:                               ;   in Loop: Header=BB17_25 Depth=1
	ldr	x9, [x19, #8]
	ldr	w9, [x9]
	cmp	w8, w9
	b.ne	LBB17_35
; %bb.24:                               ;   in Loop: Header=BB17_25 Depth=1
	mov	x0, x22
	bl	__ZNSt3__120__libcpp_atomic_waitEPVKvx
LBB17_25:                               ; =>This Inner Loop Header: Depth=1
	ldp	x8, x9, [x20]
	ldr	w9, [x9]
	sub	w10, w9, #1
	cmp	w10, #2
	b.hs	LBB17_27
; %bb.26:                               ;   in Loop: Header=BB17_25 Depth=1
	ldapr	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.eq	LBB17_30
	b	LBB17_35
LBB17_27:                               ;   in Loop: Header=BB17_25 Depth=1
	cmp	w9, #5
	b.ne	LBB17_29
; %bb.28:                               ;   in Loop: Header=BB17_25 Depth=1
	ldar	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.eq	LBB17_30
	b	LBB17_35
LBB17_29:                               ;   in Loop: Header=BB17_25 Depth=1
	ldr	w8, [x8]
	ldr	x9, [x20, #16]
	ldr	x9, [x9]
	ldr	w9, [x9]
	cmp	w8, w9
	b.ne	LBB17_35
LBB17_30:                               ;   in Loop: Header=BB17_25 Depth=1
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x21
	cmp	x8, #4001
	b.lt	LBB17_25
; %bb.31:                               ;   in Loop: Header=BB17_25 Depth=1
	ldr	x22, [x19]
	mov	x0, x22
	bl	__ZNSt3__123__libcpp_atomic_monitorEPVKv
	mov	x1, x0
	ldr	x8, [x19]
	ldr	w9, [x19, #16]
	sub	w10, w9, #1
	cmp	w10, #2
	b.lo	LBB17_22
; %bb.32:                               ;   in Loop: Header=BB17_25 Depth=1
	cmp	w9, #5
	b.ne	LBB17_34
; %bb.33:                               ;   in Loop: Header=BB17_25 Depth=1
	ldar	w8, [x8]
	b	LBB17_23
LBB17_34:                               ;   in Loop: Header=BB17_25 Depth=1
	ldr	w8, [x8]
	b	LBB17_23
LBB17_35:
	mov	w0, #2                          ; =0x2
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB17_36:
	mov	w0, #3                          ; =0x3
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x21, x4
	mov	x25, x0
	ldp	q0, q1, [x0, #16]
	stp	q0, q1, [sp, #16]
	ldp	x8, x9, [sp, #16]
	add	x8, x8, x5
	udiv	x10, x8, x4
	msub	x23, x10, x4, x8
	add	x8, x9, x5
	udiv	x9, x8, x4
	msub	x0, x9, x4, x8
	stp	x23, x0, [sp, #16]
	ldp	x8, x9, [sp, #32]
	add	x8, x8, x5
	udiv	x10, x8, x4
	msub	x4, x10, x4, x8
	add	x8, x9, x5
	udiv	x9, x8, x21
	msub	x24, x9, x21, x8
	stp	x4, x24, [sp, #32]
	cmp	x5, x6
	b.hs	LBB18_8
; %bb.1:
	mov	x22, x6
	mov	x20, x5
	mov	x27, x3
	mov	x19, x2
	mov	x28, x1
	b	LBB18_3
LBB18_2:                                ;   in Loop: Header=BB18_3 Depth=1
	add	x8, x23, x26
	cmp	x8, x21
	csel	x23, xzr, x8, eq
	add	x8, x0, x26
	cmp	x8, x21
	csel	x0, xzr, x8, eq
	stp	x23, x0, [sp, #16]
	add	x8, x4, x26
	cmp	x8, x21
	csel	x4, xzr, x8, eq
	add	x8, x24, x26
	cmp	x8, x21
	csel	x24, xzr, x8, eq
	stp	x4, x24, [sp, #32]
	add	x20, x26, x20
	cmp	x20, x22
	b.hs	LBB18_8
LBB18_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_5 Depth 2
	sub	x8, x22, x20
	sub	x9, x21, x23
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x0
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x4
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x24
	cmp	x9, x8
	csel	x26, x9, x8, lo
	lsl	x8, x20, #4
	cmp	x26, #4
	b.lo	LBB18_6
; %bb.4:                                ;   in Loop: Header=BB18_3 Depth=1
	lsr	x9, x26, #2
	add	x10, x27, x24, lsl #2
	add	x11, x27, x4, lsl #2
	add	x12, x27, x0, lsl #2
	add	x13, x28, x8
	add	x14, x19, x8
	add	x15, x27, x23, lsl #2
LBB18_5:                                ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x16, x25, #48
	ld1r.16b	{ v0 }, [x16]
	ld4.16b	{ v1, v2, v3, v4 }, [x13], #64
	ldr	q5, [x15], #16
	bic.16b	v6, v1, v0
	sub.16b	v5, v6, v5
	mov.16b	v16, v0
	bsl.16b	v16, v1, v5
	ldr	q5, [x12], #16
	bic.16b	v6, v2, v0
	sub.16b	v5, v6, v5
	mov.16b	v17, v0
	bsl.16b	v17, v2, v5
	ldr	q5, [x11], #16
	bic.16b	v6, v3, v0
	sub.16b	v5, v6, v5
	mov.16b	v18, v0
	bsl.16b	v18, v3, v5
	ldr	q5, [x10], #16
	bic.16b	v6, v4, v0
	sub.16b	v5, v6, v5
	mov.16b	v19, v0
	bsl.16b	v19, v4, v5
	st4.16b	{ v16, v17, v18, v19 }, [x14], #64
	subs	x9, x9, #1
	b.ne	LBB18_5
LBB18_6:                                ;   in Loop: Header=BB18_3 Depth=1
	and	x5, x26, #0xfffffffffffffffc
	cmp	x5, x26
	b.eq	LBB18_2
; %bb.7:                                ;   in Loop: Header=BB18_3 Depth=1
	add	x1, x28, x8
	add	x2, x19, x8
	stp	x0, x4, [sp]                    ; 16-byte Folded Spill
	add	x4, sp, #16
	mov	x0, x25
	mov	x3, x27
	mov	x6, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	ldp	x0, x4, [sp]                    ; 16-byte Folded Reload
	b	LBB18_2
LBB18_8:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh: ; @_ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	.cfi_startproc
; %bb.0:
	ldr	w8, [x0]
	ldr	w9, [x0, #8]
	ldrb	w10, [x1]
	lsr	w11, w10, w8
	and	w11, w11, #0x1
	lsr	w10, w10, w9
	bfi	w11, w10, #1, #1
	ldrb	w10, [x1, #1]
	lsr	w12, w10, w8
	ubfiz	w12, w12, #2, #1
	lsr	w10, w10, w9
	bfi	w12, w10, #3, #1
	orr	w10, w12, w11
	ldrb	w11, [x1, #2]
	lsr	w12, w11, w8
	ubfiz	w12, w12, #4, #1
	lsr	w11, w11, w9
	bfi	w12, w11, #5, #1
	ldrb	w11, [x1, #3]
	lsr	w8, w11, w8
	ubfiz	w8, w8, #6, #1
	lsr	w9, w11, w9
	bfi	w8, w9, #7, #1
	orr	w8, w8, w12
	orr	w8, w8, w10
	ldrb	w9, [x0, #48]
	bics	wzr, w9, w8
	b.ne	LBB19_2
; %bb.1:
	ldrb	w10, [x0, #49]
	eor	w8, w8, w10
LBB19_2:
	bic	w8, w8, w9
	strb	w8, [x2]
	ldr	w8, [x0]
	ldr	w9, [x0, #8]
	ldrb	w10, [x1, #4]
	lsr	w11, w10, w8
	and	w11, w11, #0x1
	lsr	w10, w10, w9
	bfi	w11, w10, #1, #1
	ldrb	w10, [x1, #5]
	lsr	w12, w10, w8
	ubfiz	w12, w12, #2, #1
	lsr	w10, w10, w9
	bfi	w12, w10, #3, #1
	orr	w10, w12, w11
	ldrb	w11, [x1, #6]
	lsr	w12, w11, w8
	ubfiz	w12, w12, #4, #1
	lsr	w11, w11, w9
	bfi	w12, w11, #5, #1
	ldrb	w11, [x1, #7]
	lsr	w8, w11, w8
	ubfiz	w8, w8, #6, #1
	lsr	w9, w11, w9
	bfi	w8, w9, #7, #1
	orr	w8, w8, w12
	orr	w8, w8, w10
	ldrb	w9, [x0, #48]
	bics	wzr, w9, w8
	b.ne	LBB19_4
; %bb.3:
	ldrb	w10, [x0, #49]
	eor	w8, w8, w10
LBB19_4:
	bic	w8, w8, w9
	strb	w8, [x2, #1]
	ldr	w8, [x0]
	ldr	w9, [x0, #8]
	ldrb	w10, [x1, #8]
	lsr	w11, w10, w8
	and	w11, w11, #0x1
	lsr	w10, w10, w9
	bfi	w11, w10, #1, #1
	ldrb	w10, [x1, #9]
	lsr	w12, w10, w8
	ubfiz	w12, w12, #2, #1
	lsr	w10, w10, w9
	bfi	w12, w10, #3, #1
	orr	w10, w12, w11
	ldrb	w11, [x1, #10]
	lsr	w12, w11, w8
	ubfiz	w12, w12, #4, #1
	lsr	w11, w11, w9
	bfi	w12, w11, #5, #1
	ldrb	w11, [x1, #11]
	lsr	w8, w11, w8
	ubfiz	w8, w8, #6, #1
	lsr	w9, w11, w9
	bfi	w8, w9, #7, #1
	orr	w8, w8, w12
	orr	w8, w8, w10
	ldrb	w9, [x0, #48]
	bics	wzr, w9, w8
	b.ne	LBB19_6
; %bb.5:
	ldrb	w10, [x0, #49]
	eor	w8, w8, w10
LBB19_6:
	bic	w8, w8, w9
	strb	w8, [x2, #2]
	ldr	w8, [x0]
	ldr	w9, [x0, #8]
	ldrb	w10, [x1, #12]
	lsr	w11, w10, w8
	and	w11, w11, #0x1
	lsr	w10, w10, w9
	bfi	w11, w10, #1, #1
	ldrb	w10, [x1, #13]
	lsr	w12, w10, w8
	ubfiz	w12, w12, #2, #1
	lsr	w10, w10, w9
	bfi	w12, w10, #3, #1
	orr	w10, w12, w11
	ldrb	w11, [x1, #14]
	lsr	w12, w11, w8
	ubfiz	w12, w12, #4, #1
	lsr	w11, w11, w9
	bfi	w12, w11, #5, #1
	ldrb	w11, [x1, #15]
	lsr	w8, w11, w8
	ubfiz	w8, w8, #6, #1
	lsr	w9, w11, w9
	bfi	w8, w9, #7, #1
	orr	w8, w8, w12
	orr	w8, w8, w10
	ldrb	w9, [x0, #48]
	bics	wzr, w9, w8
	b.ne	LBB19_8
; %bb.7:
	ldrb	w10, [x0, #49]
	eor	w8, w8, w10
LBB19_8:
	bic	w8, w8, w9
	strb	w8, [x2, #3]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	cmp	x5, x6
	b.hs	LBB20_4
; %bb.1:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x27, x7
	mov	x28, x6
	mov	x21, x5
	mov	x22, x4
	mov	x23, x3
	mov	x24, x0
	ldr	x8, [x29, #16]
	add	x10, x3, #1
	add	x9, x3, #2
	stp	x9, x10, [sp]                   ; 16-byte Folded Spill
	add	x19, x3, #3
	add	x25, x8, x5, lsl #2
	lsl	x8, x5, #4
	add	x26, x2, x8
	add	x8, x8, x1
	add	x20, x8, #7
LBB20_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldurb	w9, [x20, #-7]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x23, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldurb	w9, [x20, #-6]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x23, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #1]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldurb	w9, [x20, #-5]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x23, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #2]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldurb	w9, [x20, #-4]
	ldrb	w10, [x24, #48]
	ldrb	w8, [x23, x8]
	bic	w11, w9, w10
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #3]
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldurb	w9, [x20, #-3]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldr	x12, [sp, #8]                   ; 8-byte Folded Reload
	ldrb	w8, [x12, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #4]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldurb	w9, [x20, #-2]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x12, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #5]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldurb	w9, [x20, #-1]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x12, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #6]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x12, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #7]
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #1]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldr	x12, [sp]                       ; 8-byte Folded Reload
	ldrb	w8, [x12, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #8]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #2]
	ldrb	w10, [x24, #48]
	ldrb	w8, [x12, x8]
	bic	w11, w9, w10
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #9]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #3]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x12, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #10]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #4]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x12, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #11]
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #5]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x19, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #12]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #6]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x19, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #13]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #7]
	ldrb	w10, [x24, #48]
	bic	w11, w9, w10
	ldrb	w8, [x19, x8]
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #14]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w9, [x20, #8]
	ldrb	w10, [x24, #48]
	ldrb	w8, [x19, x8]
	bic	w11, w9, w10
	and	w9, w10, w9
	sub	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #15]
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x21, x21, #1
	add	x25, x25, #4
	add	x26, x26, #16
	add	x20, x20, #16
	cmp	x28, x21
	b.ne	LBB20_2
; %bb.3:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
LBB20_4:
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan13TransformTailILb1ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	cmp	x5, x6
	b.hs	LBB21_3
; %bb.1:
	add	x8, x3, #1
	add	x9, x3, #2
	add	x10, x3, #3
	mov	w11, #7                         ; =0x7
	orr	x12, x11, x5, lsl #4
	add	x11, x2, x12
	add	x12, x1, x12
LBB21_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-7]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x3, x13]
	bic	w16, w14, w15
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-7]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-6]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x3, x13]
	bic	w16, w14, w15
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-6]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-5]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x3, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-5]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-4]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x3, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-4]
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-3]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x8, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-3]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-2]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x8, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-2]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-1]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x8, x13]
	bic	w16, w14, w15
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-1]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x8, x13]
	bic	w16, w14, w15
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11]
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #1]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x9, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #1]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #2]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x9, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #2]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #3]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x9, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #3]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #4]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x9, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #4]
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #5]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x10, x13]
	bic	w16, w14, w15
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #5]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #6]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x10, x13]
	bic	w16, w14, w15
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #6]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #7]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x10, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #7]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #8]
	ldrb	w15, [x0, #48]
	bic	w16, w14, w15
	ldrb	w13, [x10, x13]
	and	w14, w15, w14
	sub	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #8]
	add	x5, x5, #1
	add	x11, x11, #16
	add	x12, x12, #16
	cmp	x6, x5
	b.ne	LBB21_2
LBB21_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x21, x4
	mov	x25, x0
	ldp	q0, q1, [x0, #16]
	stp	q0, q1, [sp, #16]
	ldp	x8, x9, [sp, #16]
	add	x8, x8, x5
	udiv	x10, x8, x4
	msub	x23, x10, x4, x8
	add	x8, x9, x5
	udiv	x9, x8, x4
	msub	x0, x9, x4, x8
	stp	x23, x0, [sp, #16]
	ldp	x8, x9, [sp, #32]
	add	x8, x8, x5
	udiv	x10, x8, x4
	msub	x4, x10, x4, x8
	add	x8, x9, x5
	udiv	x9, x8, x21
	msub	x24, x9, x21, x8
	stp	x4, x24, [sp, #32]
	cmp	x5, x6
	b.hs	LBB22_8
; %bb.1:
	mov	x22, x6
	mov	x20, x5
	mov	x27, x3
	mov	x19, x2
	mov	x28, x1
	b	LBB22_3
LBB22_2:                                ;   in Loop: Header=BB22_3 Depth=1
	add	x8, x23, x26
	cmp	x8, x21
	csel	x23, xzr, x8, eq
	add	x8, x0, x26
	cmp	x8, x21
	csel	x0, xzr, x8, eq
	stp	x23, x0, [sp, #16]
	add	x8, x4, x26
	cmp	x8, x21
	csel	x4, xzr, x8, eq
	add	x8, x24, x26
	cmp	x8, x21
	csel	x24, xzr, x8, eq
	stp	x4, x24, [sp, #32]
	add	x20, x26, x20
	cmp	x20, x22
	b.hs	LBB22_8
LBB22_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB22_5 Depth 2
	sub	x8, x22, x20
	sub	x9, x21, x23
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x0
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x4
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x21, x24
	cmp	x9, x8
	csel	x26, x9, x8, lo
	lsl	x8, x20, #4
	cmp	x26, #4
	b.lo	LBB22_6
; %bb.4:                                ;   in Loop: Header=BB22_3 Depth=1
	lsr	x9, x26, #2
	add	x10, x27, x24, lsl #2
	add	x11, x27, x4, lsl #2
	add	x12, x27, x0, lsl #2
	add	x13, x28, x8
	add	x14, x19, x8
	add	x15, x27, x23, lsl #2
LBB22_5:                                ;   Parent Loop BB22_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x16, x25, #48
	ld1r.16b	{ v0 }, [x16]
	ld4.16b	{ v1, v2, v3, v4 }, [x13], #64
	ldr	q5, [x15], #16
	orr.16b	v6, v1, v0
	add.16b	v5, v6, v5
	mov.16b	v16, v0
	bsl.16b	v16, v1, v5
	ldr	q5, [x12], #16
	orr.16b	v6, v2, v0
	add.16b	v5, v6, v5
	mov.16b	v17, v0
	bsl.16b	v17, v2, v5
	ldr	q5, [x11], #16
	orr.16b	v6, v3, v0
	add.16b	v5, v6, v5
	mov.16b	v18, v0
	bsl.16b	v18, v3, v5
	ldr	q5, [x10], #16
	orr.16b	v6, v4, v0
	add.16b	v5, v6, v5
	mov.16b	v19, v0
	bsl.16b	v19, v4, v5
	st4.16b	{ v16, v17, v18, v19 }, [x14], #64
	subs	x9, x9, #1
	b.ne	LBB22_5
LBB22_6:                                ;   in Loop: Header=BB22_3 Depth=1
	and	x5, x26, #0xfffffffffffffffc
	cmp	x5, x26
	b.eq	LBB22_2
; %bb.7:                                ;   in Loop: Header=BB22_3 Depth=1
	add	x1, x28, x8
	add	x2, x19, x8
	stp	x0, x4, [sp]                    ; 16-byte Folded Spill
	add	x4, sp, #16
	mov	x0, x25
	mov	x3, x27
	mov	x6, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	ldp	x0, x4, [sp]                    ; 16-byte Folded Reload
	b	LBB22_2
LBB22_8:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb1EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	cmp	x5, x6
	b.hs	LBB23_4
; %bb.1:
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x27, x7
	mov	x28, x6
	mov	x21, x5
	mov	x22, x4
	mov	x23, x3
	mov	x24, x0
	ldr	x8, [x29, #16]
	add	x10, x3, #1
	add	x9, x3, #2
	stp	x9, x10, [sp]                   ; 16-byte Folded Spill
	add	x19, x3, #3
	add	x25, x8, x5, lsl #2
	lsl	x8, x5, #4
	add	x26, x2, x8
	add	x8, x8, x1
	add	x20, x8, #7
LBB23_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x23, x8]
	ldurb	w9, [x20, #-7]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x23, x8]
	ldurb	w9, [x20, #-6]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #1]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x23, x8]
	ldurb	w9, [x20, #-5]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #2]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x23, x8]
	ldurb	w9, [x20, #-4]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #3]
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldr	x12, [sp, #8]                   ; 8-byte Folded Reload
	ldrb	w8, [x12, x8]
	ldurb	w9, [x20, #-3]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #4]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x12, x8]
	ldurb	w9, [x20, #-2]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #5]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x12, x8]
	ldurb	w9, [x20, #-1]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #6]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x12, x8]
	ldrb	w9, [x20]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #7]
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldr	x12, [sp]                       ; 8-byte Folded Reload
	ldrb	w8, [x12, x8]
	ldrb	w9, [x20, #1]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #8]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x12, x8]
	ldrb	w9, [x20, #2]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #9]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x12, x8]
	ldrb	w9, [x20, #3]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #10]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x12, x8]
	ldrb	w9, [x20, #4]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #11]
	ldr	x8, [x22]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x19, x8]
	ldrb	w9, [x20, #5]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #12]
	ldr	x8, [x22, #8]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x19, x8]
	ldrb	w9, [x20, #6]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #13]
	ldr	x8, [x22, #16]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x19, x8]
	ldrb	w9, [x20, #7]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #14]
	ldr	x8, [x22, #24]
	add	x8, x21, x8
	lsl	x8, x8, #2
	ldrb	w8, [x19, x8]
	ldrb	w9, [x20, #8]
	ldrb	w10, [x24, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x26, #15]
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x21, x21, #1
	add	x25, x25, #4
	add	x26, x26, #16
	add	x20, x20, #16
	cmp	x28, x21
	b.ne	LBB23_2
; %bb.3:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
LBB23_4:
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
__ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan13TransformTailILb0ELb0EEEvPKhPhS3_RKNSt3__15arrayImLm4EEEmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	cmp	x5, x6
	b.hs	LBB24_3
; %bb.1:
	add	x8, x3, #1
	add	x9, x3, #2
	add	x10, x3, #3
	mov	w11, #7                         ; =0x7
	orr	x12, x11, x5, lsl #4
	add	x11, x2, x12
	add	x12, x1, x12
LBB24_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x3, x13]
	ldurb	w14, [x12, #-7]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-7]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x3, x13]
	ldurb	w14, [x12, #-6]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-6]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x3, x13]
	ldurb	w14, [x12, #-5]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-5]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-4]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x3, x13]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-4]
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldurb	w14, [x12, #-3]
	ldrb	w13, [x8, x13]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-3]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x8, x13]
	ldurb	w14, [x12, #-2]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-2]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x8, x13]
	ldurb	w14, [x12, #-1]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	sturb	w13, [x11, #-1]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x8, x13]
	ldrb	w14, [x12]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11]
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #1]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x9, x13]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #1]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #2]
	ldrb	w13, [x9, x13]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #2]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x9, x13]
	ldrb	w14, [x12, #3]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #3]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x9, x13]
	ldrb	w14, [x12, #4]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #4]
	ldr	x13, [x4]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x10, x13]
	ldrb	w14, [x12, #5]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #5]
	ldr	x13, [x4, #8]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #6]
	ldrb	w15, [x0, #48]
	ldrb	w13, [x10, x13]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #6]
	ldr	x13, [x4, #16]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w14, [x12, #7]
	ldrb	w13, [x10, x13]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #7]
	ldr	x13, [x4, #24]
	add	x13, x5, x13
	lsl	x13, x13, #2
	ldrb	w13, [x10, x13]
	ldrb	w14, [x12, #8]
	ldrb	w15, [x0, #48]
	orr	w16, w15, w14
	and	w14, w15, w14
	add	w13, w16, w13
	bic	w13, w13, w15
	orr	w13, w13, w14
	strb	w13, [x11, #8]
	add	x5, x5, #1
	add	x11, x11, #16
	add	x12, x12, #16
	cmp	x6, x5
	b.ne	LBB24_2
LBB24_3:
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_
__ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_: ; @_ZNSt3__114__thread_proxyB9nqe220106INS_5tupleIJNS_10unique_ptrINS_15__thread_structENS_14default_deleteIS3_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS8_mEEEEEPvSD_
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	str	x0, [sp, #8]
Ltmp83:
	bl	__ZNSt3__119__thread_local_dataEv
Ltmp84:
; %bb.1:
	ldr	x1, [x19]
	str	xzr, [x19]
	ldr	x0, [x0]
Ltmp85:
	bl	_pthread_setspecific
Ltmp86:
; %bb.2:
	ldp	x8, x9, [x19, #8]
	ldp	x10, x1, [x19, #24]
	add	x0, x10, x9, asr #1
	tbz	w9, #0, LBB25_4
; %bb.3:
	ldr	x9, [x0]
	ldr	x8, [x9, w8, uxtw]
LBB25_4:
Ltmp87:
	blr	x8
Ltmp88:
; %bb.5:
	ldr	x0, [x19]
	str	xzr, [x19]
	cbz	x0, LBB25_7
; %bb.6:
	bl	__ZNSt3__115__thread_structD1Ev
	bl	__ZdlPv
LBB25_7:
	mov	x0, x19
	bl	__ZdlPv
	mov	x0, #0                          ; =0x0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
LBB25_8:
Ltmp89:
	mov	x19, x0
	add	x0, sp, #8
	bl	__ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS7_mEEENS3_ISB_EEED1B9nqe220106Ev
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Ltmp83-Lfunc_begin6            ; >> Call Site 1 <<
	.uleb128 Ltmp88-Ltmp83                  ;   Call between Ltmp83 and Ltmp88
	.uleb128 Ltmp89-Lfunc_begin6            ;     jumps to Ltmp89
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp88-Lfunc_begin6            ; >> Call Site 2 <<
	.uleb128 Lfunc_end6-Ltmp88              ;   Call between Ltmp88 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS7_mEEENS3_ISB_EEED1B9nqe220106Ev
__ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS7_mEEENS3_ISB_EEED1B9nqe220106Ev: ; @_ZNSt3__110unique_ptrINS_5tupleIJNS0_INS_15__thread_structENS_14default_deleteIS2_EEEEMN12_GLOBAL__N_121FourToadKernelWorkersEFvmEPS7_mEEENS3_ISB_EEED1B9nqe220106Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	ldr	x19, [x0]
	str	xzr, [x0]
	cbz	x19, LBB26_4
; %bb.1:
	mov	x20, x0
	ldr	x0, [x19]
	str	xzr, [x19]
	cbz	x0, LBB26_3
; %bb.2:
	bl	__ZNSt3__115__thread_structD1Ev
	bl	__ZdlPv
LBB26_3:
	mov	x0, x19
	bl	__ZdlPv
	mov	x0, x20
LBB26_4:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED1B9nqe220106Ev ; -- Begin function _ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED1B9nqe220106Ev
	.globl	__ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED1B9nqe220106Ev
	.weak_def_can_be_hidden	__ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED1B9nqe220106Ev
	.p2align	2
__ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED1B9nqe220106Ev: ; @_ZNSt3__110unique_ptrINS_15__thread_structENS_14default_deleteIS1_EEED1B9nqe220106Ev
	.cfi_startproc
; %bb.0:
	mov	x8, x0
	ldr	x0, [x0]
	str	xzr, [x8]
	cbz	x0, LBB27_2
; %bb.1:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x8
	bl	__ZNSt3__115__thread_structD1Ev
	bl	__ZdlPv
	mov	x8, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
LBB27_2:
	mov	x0, x8
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__const
	.globl	__ZTV14FourToadKernel           ; @_ZTV14FourToadKernel
	.p2align	3, 0x0
__ZTV14FourToadKernel:
	.quad	0
	.quad	__ZTI14FourToadKernel
	.quad	__ZN14FourToadKernelD1Ev
	.quad	__ZN14FourToadKernelD0Ev
	.quad	__ZNK14FourToadKernel8SealDataEPKhPhS2_mP15KernelErrorCode
	.quad	__ZNK14FourToadKernel10UnsealDataEPKhPhS2_mP15KernelErrorCode
	.quad	__ZN14FourToadKernel4ZeroEv

.zerofill __DATA,__bss,__ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers,262336,6 ; @_ZZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers
.zerofill __DATA,__bss,__ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers,8,3 ; @_ZGVZNK14FourToadKernel5ApplyEbPKhPhmP15KernelErrorCodeE8aWorkers
	.globl	__ZTI14FourToadKernel           ; @_ZTI14FourToadKernel
	.p2align	3, 0x0
__ZTI14FourToadKernel:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS14FourToadKernel
	.quad	__ZTI6Kernel

	.section	__TEXT,__const
	.globl	__ZTS14FourToadKernel           ; @_ZTS14FourToadKernel
__ZTS14FourToadKernel:
	.asciz	"14FourToadKernel"

	.private_extern	__ZTI6Kernel            ; @_ZTI6Kernel
	.section	__DATA,__const
	.globl	__ZTI6Kernel
	.weak_definition	__ZTI6Kernel
	.p2align	3, 0x0
__ZTI6Kernel:
	.quad	__ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	__ZTS6Kernel-9223372036854775808

	.private_extern	__ZTS6Kernel            ; @_ZTS6Kernel
	.section	__TEXT,__const
	.globl	__ZTS6Kernel
	.weak_definition	__ZTS6Kernel
__ZTS6Kernel:
	.asciz	"6Kernel"

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"thread constructor failed"

.subsections_via_symbols
