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
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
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
	mov	x19, x0
	ldrb	w9, [x0, #40]
	ldr	x20, [x0, #32]
	add	x8, x0, #8
	add	x25, x0, #16
	mov	x26, #0                         ; =0x0
	tbz	w9, #0, LBB5_10
; %bb.1:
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
	mov	w28, #56                        ; =0x38
Lloh22:
	adrp	x9, lCPI5_2@PAGE
Lloh23:
	ldr	q17, [x9, lCPI5_2@PAGEOFF]
Lloh24:
	adrp	x9, lCPI5_3@PAGE
Lloh25:
	ldr	q18, [x9, lCPI5_3@PAGEOFF]
	stp	q18, q17, [sp, #32]             ; 32-byte Folded Spill
	b	LBB5_3
LBB5_2:                                 ;   in Loop: Header=BB5_3 Depth=1
	ldp	x2, x3, [x19, #16]
	ldr	x4, [x19, #32]
	mov	x0, x22
	mov	x1, x21
	mov	x5, #0                          ; =0x0
	mov	x6, x20
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	add	x26, x26, #1
	mov	x8, x25
	cmp	x26, #4
	ldp	q18, q17, [sp, #32]             ; 32-byte Folded Reload
	b.eq	LBB5_19
LBB5_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_6 Depth 2
                                        ;     Child Loop BB5_9 Depth 2
	ldr	x21, [x8]
	ldr	x8, [x19]
	mov	w9, #3                          ; =0x3
	sub	x9, x9, x26
	umaddl	x22, w9, w28, x8
	ldr	x8, [x19, #24]
	cmp	x20, #4
	b.hs	LBB5_5
; %bb.4:                                ;   in Loop: Header=BB5_3 Depth=1
	mov	x9, #0                          ; =0x0
	subs	x27, x20, x9
	b.ls	LBB5_2
	b	LBB5_8
LBB5_5:                                 ;   in Loop: Header=BB5_3 Depth=1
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
	mov	x11, x8
	mov	w10, #4                         ; =0x4
LBB5_6:                                 ;   Parent Loop BB5_3 Depth=1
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
	str	q5, [x11], #16
	add	x10, x10, #4
	cmp	x10, x20
	b.ls	LBB5_6
; %bb.7:                                ;   in Loop: Header=BB5_3 Depth=1
	sub	x9, x10, #4
	subs	x27, x20, x9
	b.ls	LBB5_2
LBB5_8:                                 ;   in Loop: Header=BB5_3 Depth=1
	add	x23, x8, x9, lsl #2
	add	x24, x21, x9, lsl #4
LBB5_9:                                 ;   Parent Loop BB5_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x23, x23, #4
	add	x24, x24, #16
	subs	x27, x27, #1
	b.ne	LBB5_9
	b	LBB5_2
LBB5_10:
	mov	w27, #56                        ; =0x38
Lloh26:
	adrp	x9, lCPI5_0@PAGE
Lloh27:
	ldr	q0, [x9, lCPI5_0@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
Lloh28:
	adrp	x9, lCPI5_1@PAGE
Lloh29:
	ldr	q0, [x9, lCPI5_1@PAGEOFF]
	str	q0, [sp]                        ; 16-byte Folded Spill
Lloh30:
	adrp	x9, lCPI5_2@PAGE
Lloh31:
	ldr	q17, [x9, lCPI5_2@PAGEOFF]
Lloh32:
	adrp	x9, lCPI5_3@PAGE
Lloh33:
	ldr	q18, [x9, lCPI5_3@PAGEOFF]
	stp	q18, q17, [sp, #32]             ; 32-byte Folded Spill
	b	LBB5_12
LBB5_11:                                ;   in Loop: Header=BB5_12 Depth=1
	ldp	x2, x3, [x19, #16]
	ldr	x4, [x19, #32]
	mov	x0, x22
	mov	x1, x21
	mov	x5, #0                          ; =0x0
	mov	x6, x20
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	add	x26, x26, #1
	mov	x8, x25
	cmp	x26, #4
	ldp	q18, q17, [sp, #32]             ; 32-byte Folded Reload
	b.eq	LBB5_19
LBB5_12:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_15 Depth 2
                                        ;     Child Loop BB5_18 Depth 2
	ldr	x21, [x8]
	ldr	x8, [x19]
	madd	x22, x26, x27, x8
	ldr	x8, [x19, #24]
	cmp	x20, #4
	b.hs	LBB5_14
; %bb.13:                               ;   in Loop: Header=BB5_12 Depth=1
	mov	x9, #0                          ; =0x0
	subs	x28, x20, x9
	b.ls	LBB5_11
	b	LBB5_17
LBB5_14:                                ;   in Loop: Header=BB5_12 Depth=1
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
	mov	x11, x8
	mov	w10, #4                         ; =0x4
LBB5_15:                                ;   Parent Loop BB5_12 Depth=1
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
	str	q5, [x11], #16
	add	x10, x10, #4
	cmp	x10, x20
	b.ls	LBB5_15
; %bb.16:                               ;   in Loop: Header=BB5_12 Depth=1
	sub	x9, x10, #4
	subs	x28, x20, x9
	b.ls	LBB5_11
LBB5_17:                                ;   in Loop: Header=BB5_12 Depth=1
	add	x23, x8, x9, lsl #2
	add	x24, x21, x9, lsl #4
LBB5_18:                                ;   Parent Loop BB5_12 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x23, x23, #4
	add	x24, x24, #16
	subs	x28, x28, #1
	b.ne	LBB5_18
	b	LBB5_11
LBB5_19:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	ret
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
	.loh AdrpAdrp	Lloh28, Lloh30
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
	sub	sp, sp, #480
	stp	x28, x27, [sp, #384]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #400]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #416]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #432]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #448]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #464]            ; 16-byte Folded Spill
	add	x29, sp, #464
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
	mov	x27, x0
	ldr	x8, [x0, #48]
	ldrb	w9, [x0, #40]
	stp	x2, x0, [sp, #32]               ; 16-byte Folded Spill
	str	x8, [sp, #224]                  ; 8-byte Folded Spill
	cbz	x8, LBB16_10
; %bb.1:
	lsl	x11, x1, #14
	add	x20, x11, #4, lsl #12           ; =16384
	mov	x8, x27
	ldr	x27, [x27, #24]
	ldp	x23, x10, [x8]
	str	x10, [sp, #192]                 ; 8-byte Folded Spill
	str	x11, [sp, #24]                  ; 8-byte Folded Spill
	str	x20, [sp, #208]                 ; 8-byte Folded Spill
	cbz	w9, LBB16_26
; %bb.2:
	ldrb	w8, [x23, #168]!
	cmn	x11, #4, lsl #12                ; =16384
	b.eq	LBB16_5
; %bb.3:
	dup.16b	v0, w8
Lloh64:
	adrp	x8, lCPI16_0@PAGE
Lloh65:
	ldr	q1, [x8, lCPI16_0@PAGEOFF]
	sub.16b	v0, v1, v0
	add	x8, x23, #8
	ld1r.16b	{ v1 }, [x8]
Lloh66:
	adrp	x8, lCPI16_1@PAGE
Lloh67:
	ldr	q2, [x8, lCPI16_1@PAGEOFF]
	sub.16b	v1, v2, v1
	add	x8, x23, #48
	ld1r.16b	{ v2 }, [x8]
	add	x8, x23, #49
	ld1r.16b	{ v3 }, [x8]
	mvn.16b	v4, v2
	add	x8, x27, x1, lsl #16
	ldr	x9, [sp, #192]                  ; 8-byte Folded Reload
	add	x9, x9, x1, lsl #18
	add	x9, x9, #32
Lloh68:
	adrp	x10, lCPI16_2@PAGE
Lloh69:
	ldr	q5, [x10, lCPI16_2@PAGEOFF]
Lloh70:
	adrp	x10, lCPI16_3@PAGE
Lloh71:
	ldr	q6, [x10, lCPI16_3@PAGEOFF]
	mov	x10, x11
LBB16_4:                                ; =>This Inner Loop Header: Depth=1
	ldp	q7, q16, [x9, #-32]
	ushl.16b	v17, v7, v0
	and.16b	v17, v17, v5
	ushl.16b	v7, v7, v1
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v17
	ushl.16b	v17, v16, v0
	and.16b	v17, v17, v5
	ushl.16b	v16, v16, v1
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	ldp	q16, q17, [x9], #64
	ushl.16b	v18, v16, v0
	and.16b	v18, v18, v5
	ushl.16b	v16, v16, v1
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v18
	ushl.16b	v18, v17, v0
	and.16b	v18, v18, v5
	ushl.16b	v17, v17, v1
	and.16b	v17, v17, v6
	orr.16b	v17, v17, v18
	addp.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	and.16b	v16, v7, v2
	cmeq.16b	v16, v16, v2
	and.16b	v16, v16, v3
	eor.16b	v7, v16, v7
	and.16b	v7, v7, v4
	str	q7, [x8], #16
	add	x11, x10, #4
	add	x12, x10, #8
	mov	x10, x11
	cmp	x12, x20
	b.ls	LBB16_4
LBB16_5:
	cmp	x11, x20
	b.hs	LBB16_8
; %bb.6:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	sub	x8, x11, x8
	sub	x19, x8, #4, lsl #12            ; =16384
	add	x26, x27, x11, lsl #2
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	add	x25, x8, x11, lsl #4
LBB16_7:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x23
	mov	x1, x25
	mov	x2, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x26, x26, #4
	add	x25, x25, #16
	adds	x19, x19, #1
	b.lo	LBB16_7
LBB16_8:
	ldr	x10, [sp, #32]                  ; 8-byte Folded Reload
	add	x0, x10, #4
	ldr	w8, [x10, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x10]
	cmp	w9, #1
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	b.ne	LBB16_49
; %bb.9:
	mov	w8, #4                          ; =0x4
	str	w8, [x10]
	mov	w8, #1                          ; =0x1
	ldaddl	w8, w8, [x0]
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	b	LBB16_50
LBB16_10:
	ldr	x8, [x27, #32]
	mul	x10, x8, x1
	lsr	x21, x10, #2
	add	x8, x8, x10
	lsr	x22, x8, #2
	add	x8, x27, #8
	add	x11, x21, #4
	add	x23, x2, #4
	add	x10, x27, #16
	stp	x10, x11, [x29, #-176]          ; 16-byte Folded Spill
	mov	x19, #0                         ; =0x0
	cbz	w9, LBB16_34
; %bb.11:
	lsl	x10, x21, #2
	lsl	x9, x21, #4
	add	x9, x9, #32
	stp	x9, x10, [x29, #-224]           ; 16-byte Folded Spill
Lloh72:
	adrp	x9, lCPI16_0@PAGE
Lloh73:
	ldr	q0, [x9, lCPI16_0@PAGEOFF]
	str	q0, [sp, #224]                  ; 16-byte Folded Spill
Lloh74:
	adrp	x9, lCPI16_1@PAGE
Lloh75:
	ldr	q0, [x9, lCPI16_1@PAGEOFF]
	str	q0, [sp, #208]                  ; 16-byte Folded Spill
	mov	w20, #2                         ; =0x2
Lloh76:
	adrp	x9, lCPI16_2@PAGE
Lloh77:
	ldr	q17, [x9, lCPI16_2@PAGEOFF]
Lloh78:
	adrp	x9, lCPI16_3@PAGE
Lloh79:
	ldr	q18, [x9, lCPI16_3@PAGEOFF]
	stp	q18, q17, [x29, #-208]          ; 32-byte Folded Spill
	b	LBB16_14
LBB16_12:                               ;   in Loop: Header=BB16_14 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x26]
	add	x8, x26, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
LBB16_13:                               ;   in Loop: Header=BB16_14 Depth=1
	ldur	x8, [x29, #-176]                ; 8-byte Folded Reload
	ldp	q18, q17, [x29, #-208]          ; 32-byte Folded Reload
LBB16_14:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_16 Depth 2
                                        ;     Child Loop BB16_19 Depth 2
	ldr	x24, [x8]
	ldr	x8, [x27]
	mov	w9, #3                          ; =0x3
	sub	x9, x9, x19
	mov	w10, #56                        ; =0x38
	umaddl	x25, w9, w10, x8
	ldr	x8, [x27, #24]
	mov	x12, x21
	ldur	x9, [x29, #-168]                ; 8-byte Folded Reload
	cmp	x9, x22
	b.hi	LBB16_17
; %bb.15:                               ;   in Loop: Header=BB16_14 Depth=1
	ld1r.16b	{ v0 }, [x25]
	add	x9, x25, #8
	ld1r.16b	{ v1 }, [x9]
	ldp	q2, q3, [sp, #208]              ; 32-byte Folded Reload
	sub.16b	v0, v3, v0
	sub.16b	v1, v2, v1
	add	x9, x25, #48
	ld1r.16b	{ v2 }, [x9]
	add	x9, x25, #49
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v2
	ldp	x10, x9, [x29, #-224]           ; 16-byte Folded Reload
	add	x9, x8, x9
	add	x10, x24, x10
	mov	x11, x21
LBB16_16:                               ;   Parent Loop BB16_14 Depth=1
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
	add	x12, x11, #4
	add	x13, x11, #8
	mov	x11, x12
	cmp	x13, x22
	b.ls	LBB16_16
LBB16_17:                               ;   in Loop: Header=BB16_14 Depth=1
	subs	x28, x22, x12
	b.ls	LBB16_20
; %bb.18:                               ;   in Loop: Header=BB16_14 Depth=1
	add	x26, x8, x12, lsl #2
	add	x27, x24, x12, lsl #4
LBB16_19:                               ;   Parent Loop BB16_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x26, x26, #4
	add	x27, x27, #16
	subs	x28, x28, #1
	b.ne	LBB16_19
LBB16_20:                               ;   in Loop: Header=BB16_14 Depth=1
	ldr	x26, [sp, #32]                  ; 8-byte Folded Reload
	ldr	w8, [x26, #4]
	mov	w28, #-1                        ; =0xffffffff
	ldaddal	w28, w9, [x26]
	cmp	w9, #1
	b.ne	LBB16_22
; %bb.21:                               ;   in Loop: Header=BB16_14 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x26]
	add	x8, x26, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB16_23
LBB16_22:                               ;   in Loop: Header=BB16_14 Depth=1
	stur	w8, [x29, #-148]
	sub	x8, x29, #148
	stur	x8, [x29, #-160]
	stur	w20, [x29, #-92]
	stp	x23, x8, [x29, #-120]
	stur	w20, [x29, #-104]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp77:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp78:
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
LBB16_23:                               ;   in Loop: Header=BB16_14 Depth=1
	ldp	x2, x3, [x27, #16]
	ldr	x4, [x27, #32]
	mov	x0, x25
	mov	x1, x24
	mov	x5, x21
	mov	x6, x22
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	cmp	x19, #3
	b.eq	LBB16_83
; %bb.24:                               ;   in Loop: Header=BB16_14 Depth=1
	add	x19, x19, #1
	ldr	w8, [x26, #4]
	ldaddal	w28, w9, [x26]
	cmp	w9, #1
	b.eq	LBB16_12
; %bb.25:                               ;   in Loop: Header=BB16_14 Depth=1
	stur	w8, [x29, #-148]
	sub	x8, x29, #148
	stur	x8, [x29, #-160]
	stur	w20, [x29, #-92]
	stp	x23, x8, [x29, #-120]
	stur	w20, [x29, #-104]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp80:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp81:
	b	LBB16_13
LBB16_26:
	cmn	x11, #4, lsl #12                ; =16384
	b.eq	LBB16_29
; %bb.27:
	ld1r.16b	{ v0 }, [x23]
Lloh80:
	adrp	x8, lCPI16_0@PAGE
Lloh81:
	ldr	q1, [x8, lCPI16_0@PAGEOFF]
	sub.16b	v0, v1, v0
	add	x8, x23, #8
	ld1r.16b	{ v1 }, [x8]
Lloh82:
	adrp	x8, lCPI16_1@PAGE
Lloh83:
	ldr	q2, [x8, lCPI16_1@PAGEOFF]
	sub.16b	v1, v2, v1
	add	x8, x23, #48
	ld1r.16b	{ v2 }, [x8]
	add	x8, x23, #49
	ld1r.16b	{ v3 }, [x8]
	mvn.16b	v4, v2
	add	x8, x27, x1, lsl #16
	ldr	x9, [sp, #192]                  ; 8-byte Folded Reload
	add	x9, x9, x1, lsl #18
	add	x9, x9, #32
Lloh84:
	adrp	x10, lCPI16_2@PAGE
Lloh85:
	ldr	q5, [x10, lCPI16_2@PAGEOFF]
Lloh86:
	adrp	x10, lCPI16_3@PAGE
Lloh87:
	ldr	q6, [x10, lCPI16_3@PAGEOFF]
	mov	x10, x11
LBB16_28:                               ; =>This Inner Loop Header: Depth=1
	ldp	q7, q16, [x9, #-32]
	ushl.16b	v17, v7, v0
	and.16b	v17, v17, v5
	ushl.16b	v7, v7, v1
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v17
	ushl.16b	v17, v16, v0
	and.16b	v17, v17, v5
	ushl.16b	v16, v16, v1
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	ldp	q16, q17, [x9], #64
	ushl.16b	v18, v16, v0
	and.16b	v18, v18, v5
	ushl.16b	v16, v16, v1
	and.16b	v16, v16, v6
	orr.16b	v16, v16, v18
	ushl.16b	v18, v17, v0
	and.16b	v18, v18, v5
	ushl.16b	v17, v17, v1
	and.16b	v17, v17, v6
	orr.16b	v17, v17, v18
	addp.16b	v16, v16, v17
	addp.16b	v7, v7, v16
	and.16b	v16, v7, v2
	cmeq.16b	v16, v16, v2
	and.16b	v16, v16, v3
	eor.16b	v7, v16, v7
	and.16b	v7, v7, v4
	str	q7, [x8], #16
	add	x11, x10, #4
	add	x12, x10, #8
	mov	x10, x11
	cmp	x12, x20
	b.ls	LBB16_28
LBB16_29:
	cmp	x11, x20
	b.hs	LBB16_32
; %bb.30:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	sub	x8, x11, x8
	sub	x19, x8, #4, lsl #12            ; =16384
	add	x26, x27, x11, lsl #2
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	add	x25, x8, x11, lsl #4
LBB16_31:                               ; =>This Inner Loop Header: Depth=1
	mov	x0, x23
	mov	x1, x25
	mov	x2, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x26, x26, #4
	add	x25, x25, #16
	adds	x19, x19, #1
	b.lo	LBB16_31
LBB16_32:
	ldr	x10, [sp, #32]                  ; 8-byte Folded Reload
	add	x0, x10, #4
	ldr	w8, [x10, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x10]
	cmp	w9, #1
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	b.ne	LBB16_66
; %bb.33:
	mov	w8, #4                          ; =0x4
	str	w8, [x10]
	mov	w8, #1                          ; =0x1
	ldaddl	w8, w8, [x0]
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	b	LBB16_67
LBB16_34:
	lsl	x10, x21, #2
	lsl	x9, x21, #4
	add	x9, x9, #32
	stp	x9, x10, [x29, #-224]           ; 16-byte Folded Spill
Lloh88:
	adrp	x9, lCPI16_0@PAGE
Lloh89:
	ldr	q0, [x9, lCPI16_0@PAGEOFF]
	str	q0, [sp, #224]                  ; 16-byte Folded Spill
Lloh90:
	adrp	x9, lCPI16_1@PAGE
Lloh91:
	ldr	q0, [x9, lCPI16_1@PAGEOFF]
	str	q0, [sp, #208]                  ; 16-byte Folded Spill
	mov	w28, #2                         ; =0x2
Lloh92:
	adrp	x9, lCPI16_2@PAGE
Lloh93:
	ldr	q17, [x9, lCPI16_2@PAGEOFF]
Lloh94:
	adrp	x9, lCPI16_3@PAGE
Lloh95:
	ldr	q18, [x9, lCPI16_3@PAGEOFF]
	stp	q18, q17, [x29, #-208]          ; 32-byte Folded Spill
	b	LBB16_37
LBB16_35:                               ;   in Loop: Header=BB16_37 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	add	x8, x20, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
LBB16_36:                               ;   in Loop: Header=BB16_37 Depth=1
	ldur	x8, [x29, #-176]                ; 8-byte Folded Reload
	ldp	q18, q17, [x29, #-208]          ; 32-byte Folded Reload
LBB16_37:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_39 Depth 2
                                        ;     Child Loop BB16_42 Depth 2
	ldr	x24, [x8]
	ldr	x8, [x27]
	mov	w9, #56                         ; =0x38
	madd	x25, x19, x9, x8
	ldr	x8, [x27, #24]
	mov	x12, x21
	ldur	x9, [x29, #-168]                ; 8-byte Folded Reload
	cmp	x9, x22
	b.hi	LBB16_40
; %bb.38:                               ;   in Loop: Header=BB16_37 Depth=1
	ld1r.16b	{ v0 }, [x25]
	add	x9, x25, #8
	ld1r.16b	{ v1 }, [x9]
	ldp	q2, q3, [sp, #208]              ; 32-byte Folded Reload
	sub.16b	v0, v3, v0
	sub.16b	v1, v2, v1
	add	x9, x25, #48
	ld1r.16b	{ v2 }, [x9]
	add	x9, x25, #49
	ld1r.16b	{ v3 }, [x9]
	mvn.16b	v4, v2
	ldp	x10, x9, [x29, #-224]           ; 16-byte Folded Reload
	add	x9, x8, x9
	add	x10, x24, x10
	mov	x11, x21
LBB16_39:                               ;   Parent Loop BB16_37 Depth=1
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
	add	x12, x11, #4
	add	x13, x11, #8
	mov	x11, x12
	cmp	x13, x22
	b.ls	LBB16_39
LBB16_40:                               ;   in Loop: Header=BB16_37 Depth=1
	subs	x20, x22, x12
	b.ls	LBB16_43
; %bb.41:                               ;   in Loop: Header=BB16_37 Depth=1
	add	x26, x8, x12, lsl #2
	add	x27, x24, x12, lsl #4
LBB16_42:                               ;   Parent Loop BB16_37 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x26, x26, #4
	add	x27, x27, #16
	subs	x20, x20, #1
	b.ne	LBB16_42
LBB16_43:                               ;   in Loop: Header=BB16_37 Depth=1
	ldr	x20, [sp, #32]                  ; 8-byte Folded Reload
	ldr	w8, [x20, #4]
	mov	w26, #-1                        ; =0xffffffff
	ldaddal	w26, w9, [x20]
	cmp	w9, #1
	b.ne	LBB16_45
; %bb.44:                               ;   in Loop: Header=BB16_37 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x20]
	add	x8, x20, #4
	ldaddl	w9, w8, [x8]
	mov	x0, x23
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB16_46
LBB16_45:                               ;   in Loop: Header=BB16_37 Depth=1
	stur	w8, [x29, #-148]
	sub	x8, x29, #148
	stur	x8, [x29, #-160]
	stur	w28, [x29, #-92]
	stp	x23, x8, [x29, #-120]
	stur	w28, [x29, #-104]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp71:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp72:
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
LBB16_46:                               ;   in Loop: Header=BB16_37 Depth=1
	ldp	x2, x3, [x27, #16]
	ldr	x4, [x27, #32]
	mov	x0, x25
	mov	x1, x24
	mov	x5, x21
	mov	x6, x22
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	cmp	x19, #3
	b.eq	LBB16_83
; %bb.47:                               ;   in Loop: Header=BB16_37 Depth=1
	add	x19, x19, #1
	ldr	w8, [x20, #4]
	ldaddal	w26, w9, [x20]
	cmp	w9, #1
	b.eq	LBB16_35
; %bb.48:                               ;   in Loop: Header=BB16_37 Depth=1
	stur	w8, [x29, #-148]
	sub	x8, x29, #148
	stur	x8, [x29, #-160]
	stur	w28, [x29, #-92]
	stp	x23, x8, [x29, #-120]
	stur	w28, [x29, #-104]
	sub	x8, x29, #92
	stp	x23, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp74:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp75:
	b	LBB16_36
LBB16_49:
	stur	w8, [x29, #-148]
	sub	x8, x29, #148
	stur	x8, [x29, #-160]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	stp	x0, x8, [x29, #-120]
	stur	w9, [x29, #-104]
	sub	x8, x29, #92
	stp	x0, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp65:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp66:
LBB16_50:
	mov	x9, #0                          ; =0x0
	ldr	x10, [sp, #40]                  ; 8-byte Folded Reload
	ldr	x8, [x10]
	add	x25, x8, #168
	ldr	x10, [x10, #16]
	str	x10, [sp, #176]                 ; 8-byte Folded Spill
	movi.16b	v18, #3
	movi.16b	v19, #12
	movi.16b	v20, #48
	mov	w10, #1                         ; =0x1
	b	LBB16_53
LBB16_51:                               ;   in Loop: Header=BB16_53 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x10]
	add	x8, x10, #4
	mov	w9, #1                          ; =0x1
	ldaddl	w9, w8, [x8]
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
LBB16_52:                               ;   in Loop: Header=BB16_53 Depth=1
	movi.16b	v18, #3
	movi.16b	v19, #12
	movi.16b	v20, #48
	ldr	x3, [sp, #184]                  ; 8-byte Folded Reload
	mov	w8, #3                          ; =0x3
	ldr	x12, [sp, #16]                  ; 8-byte Folded Reload
	sub	x9, x8, x12
	ldr	x8, [x19]
	mov	w10, #56                        ; =0x38
	umaddl	x25, w9, w10, x8
	add	x10, x12, #1
	ldr	x11, [x19, #16]
	mov	x27, x3
	mov	x9, x12
	str	x11, [sp, #176]                 ; 8-byte Folded Spill
	str	x11, [sp, #192]                 ; 8-byte Folded Spill
	cmp	x12, #3
	b.eq	LBB16_65
LBB16_53:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_58 Depth 2
                                        ;       Child Loop BB16_61 Depth 3
                                        ;       Child Loop BB16_64 Depth 3
	ldr	x11, [sp, #224]                 ; 8-byte Folded Reload
	str	x11, [sp, #184]                 ; 8-byte Folded Spill
	str	x27, [sp, #224]                 ; 8-byte Folded Spill
	str	x10, [sp, #16]                  ; 8-byte Folded Spill
	ldr	x10, [sp, #24]                  ; 8-byte Folded Reload
	cmn	x10, #4, lsl #12                ; =16384
	b.ne	LBB16_56
LBB16_54:                               ;   in Loop: Header=BB16_53 Depth=1
	ldp	x10, x19, [sp, #32]             ; 16-byte Folded Reload
	ldr	w8, [x10, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x10]
	cmp	w9, #1
	b.eq	LBB16_51
; %bb.55:                               ;   in Loop: Header=BB16_53 Depth=1
	stur	w8, [x29, #-148]
	sub	x10, x29, #148
	stur	x10, [x29, #-160]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	ldr	x11, [sp, #8]                   ; 8-byte Folded Reload
	stp	x11, x10, [x29, #-120]
	stur	w9, [x29, #-104]
	sub	x8, x29, #92
	stp	x11, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp68:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp69:
	b	LBB16_52
LBB16_56:                               ;   in Loop: Header=BB16_53 Depth=1
	mov	w10, #2                         ; =0x2
	sub	x9, x10, x9
	mov	w10, #56                        ; =0x38
	umaddl	x21, w9, w10, x8
	add	x8, x25, #48
	ldrb	w9, [x21]
	ldrb	w10, [x21, #8]
	add	x11, x21, #48
	add	x12, x21, #49
	ld1r.16b	{ v21 }, [x8]
	neg	w8, w9
	dup.16b	v22, w8
	neg	w8, w10
	dup.16b	v23, w8
	ld1r.16b	{ v24 }, [x11]
	ld1r.16b	{ v25 }, [x12]
	ldr	w8, [x25, #40]
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	add	w8, w8, w9
	and	x11, x8, #0xffff
	ldr	w8, [x25, #32]
	add	w8, w8, w9
	and	x14, x8, #0xffff
	ldr	w8, [x25, #24]
	add	w8, w8, w9
	and	x15, x8, #0xffff
	ldr	w8, [x25, #16]
	add	w8, w8, w9
	and	x16, x8, #0xffff
	mvn.16b	v26, v21
	mvn.16b	v27, v24
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	add	x10, x8, #7
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	add	x8, x8, #3
	stp	x8, x10, [sp, #48]              ; 16-byte Folded Spill
	mov	x17, x9
	stp	q22, q21, [sp, #144]            ; 32-byte Folded Spill
	stp	q24, q23, [sp, #112]            ; 32-byte Folded Spill
	stp	q26, q25, [sp, #80]             ; 32-byte Folded Spill
	str	q27, [sp, #64]                  ; 16-byte Folded Spill
	b	LBB16_58
LBB16_57:                               ;   in Loop: Header=BB16_58 Depth=2
	ldp	x17, x8, [x29, #-224]           ; 16-byte Folded Reload
	ldp	x9, x20, [sp, #200]             ; 16-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x16, xzr, x8, eq
	ldur	x8, [x29, #-208]                ; 8-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x15, xzr, x8, eq
	ldur	x8, [x29, #-192]                ; 8-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x14, xzr, x8, eq
	ldur	x8, [x29, #-176]                ; 8-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x11, xzr, x8, eq
	add	x17, x9, x17
	cmp	x17, x20
	movi.16b	v18, #3
	movi.16b	v19, #12
	movi.16b	v20, #48
	ldp	q22, q21, [sp, #144]            ; 32-byte Folded Reload
	ldp	q24, q23, [sp, #112]            ; 32-byte Folded Reload
	ldp	q26, q25, [sp, #80]             ; 32-byte Folded Reload
	ldr	q27, [sp, #64]                  ; 16-byte Folded Reload
	b.hs	LBB16_54
LBB16_58:                               ;   Parent Loop BB16_53 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB16_61 Depth 3
                                        ;       Child Loop BB16_64 Depth 3
	sub	x8, x20, x17
	mov	w10, #65536                     ; =0x10000
	sub	x9, x10, x16
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x10, x15
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x10, x14
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x10, x11
	cmp	x9, x8
	csel	x2, x9, x8, lo
	cmp	x2, #4
	stur	x11, [x29, #-176]               ; 8-byte Folded Spill
	stur	x14, [x29, #-192]               ; 8-byte Folded Spill
	stp	x16, x15, [x29, #-216]          ; 16-byte Folded Spill
	stur	x17, [x29, #-224]               ; 8-byte Folded Spill
	b.hs	LBB16_60
; %bb.59:                               ;   in Loop: Header=BB16_58 Depth=2
	mov	x17, #0                         ; =0x0
	b	LBB16_62
LBB16_60:                               ;   in Loop: Header=BB16_58 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x12, #0                         ; =0x0
	ldr	x13, [sp, #224]                 ; 8-byte Folded Reload
	add	x9, x13, x11, lsl #2
	add	x10, x13, x14, lsl #2
	add	x11, x13, x15, lsl #2
	add	x13, x13, x16, lsl #2
	lsl	x15, x17, #4
	ldr	x14, [sp, #176]                 ; 8-byte Folded Reload
	add	x14, x14, x15
	ldr	x16, [sp, #192]                 ; 8-byte Folded Reload
	add	x15, x16, x15
	ldr	x16, [sp, #184]                 ; 8-byte Folded Reload
	add	x16, x16, x17, lsl #2
LBB16_61:                               ;   Parent Loop BB16_53 Depth=1
                                        ;     Parent Loop BB16_58 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ld4.16b	{ v0, v1, v2, v3 }, [x15], #64
	ldr	q4, [x13, x8]
	and.16b	v5, v0, v26
	sub.16b	v4, v5, v4
	and.16b	v5, v0, v21
	and.16b	v4, v4, v26
	orr.16b	v4, v4, v5
	ldr	q16, [x11, x8]
	and.16b	v17, v1, v26
	sub.16b	v16, v17, v16
	and.16b	v17, v1, v21
	and.16b	v16, v16, v26
	orr.16b	v5, v16, v17
	ldr	q16, [x10, x8]
	and.16b	v17, v2, v26
	sub.16b	v16, v17, v16
	and.16b	v17, v2, v21
	and.16b	v16, v16, v26
	orr.16b	v6, v16, v17
	ldr	q16, [x9, x8]
	and.16b	v17, v3, v26
	sub.16b	v16, v17, v16
	and.16b	v0, v3, v21
	and.16b	v1, v16, v26
	orr.16b	v7, v1, v0
	st4.16b	{ v4, v5, v6, v7 }, [x14], #64
	ushl.16b	v0, v4, v22
	ushl.16b	v1, v4, v23
	sli.16b	v0, v1, #1
	and.16b	v0, v0, v18
	ushl.16b	v1, v5, v22
	ushl.16b	v2, v5, v23
	sli.16b	v1, v2, #1
	shl.16b	v1, v1, #2
	and.16b	v1, v1, v19
	orr.16b	v0, v0, v1
	ushl.16b	v1, v6, v22
	ushl.16b	v2, v6, v23
	sli.16b	v1, v2, #1
	shl.16b	v1, v1, #4
	and.16b	v1, v1, v20
	ushl.16b	v2, v7, v22
	ushl.16b	v3, v7, v23
	sli.16b	v2, v3, #1
	shl.16b	v2, v2, #6
	orr.16b	v1, v2, v1
	orr.16b	v0, v1, v0
	and.16b	v1, v0, v24
	cmeq.16b	v1, v1, v24
	and.16b	v1, v1, v25
	eor.16b	v0, v1, v0
	and.16b	v0, v0, v27
	str	q0, [x16, x8]
	add	x17, x12, #4
	add	x8, x8, #16
	add	x1, x12, #8
	mov	x12, x17
	cmp	x1, x2
	b.ls	LBB16_61
LBB16_62:                               ;   in Loop: Header=BB16_58 Depth=2
	str	x2, [sp, #200]                  ; 8-byte Folded Spill
	subs	x24, x2, x17
	b.ls	LBB16_57
; %bb.63:                               ;   in Loop: Header=BB16_58 Depth=2
	mov	x19, #0                         ; =0x0
	ldur	x8, [x29, #-176]                ; 8-byte Folded Reload
	add	x8, x8, x17
	ldr	x10, [sp, #224]                 ; 8-byte Folded Reload
	add	x8, x10, x8, lsl #2
	stur	x8, [x29, #-168]                ; 8-byte Folded Spill
	ldur	x8, [x29, #-224]                ; 8-byte Folded Reload
	add	x8, x8, x17
	lsl	x9, x8, #4
	ldr	x11, [sp, #56]                  ; 8-byte Folded Reload
	add	x23, x11, x9
	ldr	x11, [sp, #184]                 ; 8-byte Folded Reload
	add	x26, x11, x8, lsl #2
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	add	x28, x8, x9
	ldp	x8, x9, [x29, #-216]            ; 16-byte Folded Reload
	add	x8, x8, x17
	add	x9, x9, x17
	ldr	x11, [sp, #48]                  ; 8-byte Folded Reload
	add	x22, x11, x8, lsl #2
	add	x27, x11, x9, lsl #2
	ldur	x8, [x29, #-192]                ; 8-byte Folded Reload
	add	x8, x8, x17
	add	x20, x10, x8, lsl #2
LBB16_64:                               ;   Parent Loop BB16_53 Depth=1
                                        ;     Parent Loop BB16_58 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x8, x22, x19
	ldurb	w9, [x23, #-7]
	ldrb	w10, [x25, #48]
	bic	w11, w9, w10
	ldurb	w12, [x8, #-3]
	and	w9, w10, w9
	sub	w11, w11, w12
	bic	w10, w11, w10
	orr	w9, w10, w9
	strb	w9, [x28]
	add	x9, x27, x19
	ldurb	w10, [x23, #-6]
	ldrb	w11, [x25, #48]
	bic	w12, w10, w11
	ldurb	w13, [x9, #-3]
	and	w10, w11, w10
	sub	w12, w12, w13
	bic	w11, w12, w11
	orr	w10, w11, w10
	strb	w10, [x28, #1]
	add	x10, x20, x19
	ldurb	w11, [x23, #-5]
	ldrb	w12, [x25, #48]
	bic	w13, w11, w12
	ldrb	w14, [x10]
	and	w11, w12, w11
	sub	w13, w13, w14
	bic	w12, w13, w12
	orr	w11, w12, w11
	strb	w11, [x28, #2]
	ldur	x11, [x29, #-168]               ; 8-byte Folded Reload
	add	x11, x11, x19
	ldurb	w12, [x23, #-4]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldrb	w15, [x11]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #3]
	ldurb	w12, [x23, #-3]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldurb	w15, [x8, #-2]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #4]
	ldurb	w12, [x23, #-2]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldurb	w15, [x9, #-2]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #5]
	ldurb	w12, [x23, #-1]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldrb	w15, [x10, #1]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #6]
	ldrb	w12, [x23]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldrb	w15, [x11, #1]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #7]
	ldrb	w12, [x23, #1]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldurb	w15, [x8, #-1]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #8]
	ldrb	w12, [x23, #2]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldurb	w15, [x9, #-1]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #9]
	ldrb	w12, [x23, #3]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldrb	w15, [x10, #2]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #10]
	ldrb	w12, [x23, #4]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldrb	w15, [x11, #2]
	and	w12, w13, w12
	sub	w14, w14, w15
	bic	w13, w14, w13
	orr	w12, w13, w12
	strb	w12, [x28, #11]
	ldrb	w12, [x23, #5]
	ldrb	w13, [x25, #48]
	bic	w14, w12, w13
	ldrb	w8, [x8]
	and	w12, w13, w12
	sub	w8, w14, w8
	bic	w8, w8, w13
	orr	w8, w8, w12
	strb	w8, [x28, #12]
	ldrb	w8, [x23, #6]
	ldrb	w12, [x25, #48]
	bic	w13, w8, w12
	ldrb	w9, [x9]
	and	w8, w12, w8
	sub	w9, w13, w9
	bic	w9, w9, w12
	orr	w8, w9, w8
	strb	w8, [x28, #13]
	ldrb	w8, [x23, #7]
	ldrb	w9, [x25, #48]
	bic	w12, w8, w9
	ldrb	w10, [x10, #3]
	and	w8, w9, w8
	sub	w10, w12, w10
	bic	w9, w10, w9
	orr	w8, w9, w8
	strb	w8, [x28, #14]
	ldrb	w8, [x23, #8]
	ldrb	w9, [x25, #48]
	bic	w10, w8, w9
	ldrb	w11, [x11, #3]
	and	w8, w9, w8
	sub	w10, w10, w11
	bic	w9, w10, w9
	orr	w8, w9, w8
	strb	w8, [x28, #15]
	add	x2, x26, x19
	mov	x0, x21
	mov	x1, x28
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x23, x23, #16
	add	x28, x28, #16
	add	x19, x19, #4
	subs	x24, x24, #1
	b.ne	LBB16_64
	b	LBB16_57
LBB16_65:
	mov	x0, x25
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x1
	mov	w4, #65536                      ; =0x10000
	ldr	x5, [sp, #24]                   ; 8-byte Folded Reload
	mov	x6, x20
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	b	LBB16_83
LBB16_66:
	stur	w8, [x29, #-148]
	sub	x8, x29, #148
	stur	x8, [x29, #-160]
	mov	w9, #2                          ; =0x2
	stur	w9, [x29, #-92]
	stp	x0, x8, [x29, #-120]
	stur	w9, [x29, #-104]
	sub	x8, x29, #92
	stp	x0, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp59:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp60:
LBB16_67:
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	ldr	x25, [x8]
	ldr	x8, [x8, #16]
	str	x8, [sp, #176]                  ; 8-byte Folded Spill
	movi.16b	v18, #3
	movi.16b	v19, #12
	movi.16b	v20, #48
	mov	w8, #1                          ; =0x1
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
	mov	x8, x25
	b	LBB16_70
LBB16_68:                               ;   in Loop: Header=BB16_70 Depth=1
	mov	w8, #4                          ; =0x4
	str	w8, [x10]
	add	x8, x10, #4
	mov	w9, #1                          ; =0x1
	ldaddl	w9, w8, [x8]
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	__ZNSt3__123__cxx_atomic_notify_allEPVKv
LBB16_69:                               ;   in Loop: Header=BB16_70 Depth=1
	movi.16b	v18, #3
	movi.16b	v19, #12
	movi.16b	v20, #48
	ldr	x3, [sp, #184]                  ; 8-byte Folded Reload
	ldr	x11, [x19, #16]
	ldr	x8, [x19]
	mov	w9, #56                         ; =0x38
	ldr	x10, [sp, #16]                  ; 8-byte Folded Reload
	madd	x25, x10, x9, x8
	mov	x27, x3
	str	x11, [sp, #176]                 ; 8-byte Folded Spill
	str	x11, [sp, #192]                 ; 8-byte Folded Spill
	cmp	x10, #3
	add	x9, x10, #1
	str	x9, [sp, #16]                   ; 8-byte Folded Spill
	b.eq	LBB16_82
LBB16_70:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_75 Depth 2
                                        ;       Child Loop BB16_78 Depth 3
                                        ;       Child Loop BB16_81 Depth 3
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	str	x9, [sp, #184]                  ; 8-byte Folded Spill
	str	x27, [sp, #224]                 ; 8-byte Folded Spill
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	cmn	x9, #4, lsl #12                 ; =16384
	b.ne	LBB16_73
LBB16_71:                               ;   in Loop: Header=BB16_70 Depth=1
	ldp	x10, x19, [sp, #32]             ; 16-byte Folded Reload
	ldr	w8, [x10, #4]
	mov	w9, #-1                         ; =0xffffffff
	ldaddal	w9, w9, [x10]
	cmp	w9, #1
	b.eq	LBB16_68
; %bb.72:                               ;   in Loop: Header=BB16_70 Depth=1
	stur	w8, [x29, #-148]
	sub	x9, x29, #148
	stur	x9, [x29, #-160]
	mov	w10, #2                         ; =0x2
	stur	w10, [x29, #-92]
	ldr	x11, [sp, #8]                   ; 8-byte Folded Reload
	stp	x11, x9, [x29, #-120]
	stur	w10, [x29, #-104]
	sub	x8, x29, #92
	stp	x11, x8, [x29, #-144]
	sub	x8, x29, #160
	stur	x8, [x29, #-128]
Ltmp62:
	sub	x0, x29, #144
	sub	x1, x29, #120
	mov	x2, #0                          ; =0x0
	bl	__ZNSt3__133__libcpp_thread_poll_with_backoffB9nqe220106IZNS_20__atomic_wait_unlessB9nqe220106INS_13__atomic_baseIjLb0EEEZNS_13__atomic_waitB9nqe220106IKS3_jEEvRT_T0_NS_12memory_orderEEUlRKjE_EEvRKS6_S9_OS8_EUlvE_RNS_26__atomic_wait_backoff_implIS3_SC_EEEENS_27__poll_with_backoff_resultsEOS6_SF_NS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
Ltmp63:
	b	LBB16_69
LBB16_73:                               ;   in Loop: Header=BB16_70 Depth=1
	mov	w9, #56                         ; =0x38
	ldr	x10, [sp, #16]                  ; 8-byte Folded Reload
	madd	x21, x10, x9, x8
	add	x8, x25, #48
	ldrb	w9, [x21]
	ldrb	w10, [x21, #8]
	add	x11, x21, #48
	add	x12, x21, #49
	ld1r.16b	{ v21 }, [x8]
	neg	w8, w9
	dup.16b	v22, w8
	neg	w8, w10
	dup.16b	v23, w8
	ld1r.16b	{ v24 }, [x11]
	ld1r.16b	{ v25 }, [x12]
	ldr	w8, [x25, #40]
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	add	w8, w8, w9
	and	x11, x8, #0xffff
	ldr	w8, [x25, #32]
	add	w8, w8, w9
	and	x14, x8, #0xffff
	ldr	w8, [x25, #24]
	add	w8, w8, w9
	and	x15, x8, #0xffff
	ldr	w8, [x25, #16]
	add	w8, w8, w9
	and	x16, x8, #0xffff
	mvn.16b	v26, v21
	mvn.16b	v27, v24
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	add	x10, x8, #7
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	add	x8, x8, #3
	stp	x8, x10, [sp, #48]              ; 16-byte Folded Spill
	mov	x17, x9
	stp	q22, q21, [sp, #144]            ; 32-byte Folded Spill
	stp	q24, q23, [sp, #112]            ; 32-byte Folded Spill
	stp	q26, q25, [sp, #80]             ; 32-byte Folded Spill
	str	q27, [sp, #64]                  ; 16-byte Folded Spill
	b	LBB16_75
LBB16_74:                               ;   in Loop: Header=BB16_75 Depth=2
	ldp	x17, x8, [x29, #-224]           ; 16-byte Folded Reload
	ldp	x9, x20, [sp, #200]             ; 16-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x16, xzr, x8, eq
	ldur	x8, [x29, #-208]                ; 8-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x15, xzr, x8, eq
	ldur	x8, [x29, #-192]                ; 8-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x14, xzr, x8, eq
	ldur	x8, [x29, #-176]                ; 8-byte Folded Reload
	add	x8, x9, x8
	cmp	x8, #16, lsl #12                ; =65536
	csel	x11, xzr, x8, eq
	add	x17, x9, x17
	cmp	x17, x20
	movi.16b	v18, #3
	movi.16b	v19, #12
	movi.16b	v20, #48
	ldp	q22, q21, [sp, #144]            ; 32-byte Folded Reload
	ldp	q24, q23, [sp, #112]            ; 32-byte Folded Reload
	ldp	q26, q25, [sp, #80]             ; 32-byte Folded Reload
	ldr	q27, [sp, #64]                  ; 16-byte Folded Reload
	b.hs	LBB16_71
LBB16_75:                               ;   Parent Loop BB16_70 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB16_78 Depth 3
                                        ;       Child Loop BB16_81 Depth 3
	sub	x8, x20, x17
	mov	w10, #65536                     ; =0x10000
	sub	x9, x10, x16
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x10, x15
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x10, x14
	cmp	x9, x8
	csel	x8, x9, x8, lo
	sub	x9, x10, x11
	cmp	x9, x8
	csel	x2, x9, x8, lo
	cmp	x2, #4
	stur	x11, [x29, #-176]               ; 8-byte Folded Spill
	stur	x14, [x29, #-192]               ; 8-byte Folded Spill
	stp	x16, x15, [x29, #-216]          ; 16-byte Folded Spill
	stur	x17, [x29, #-224]               ; 8-byte Folded Spill
	b.hs	LBB16_77
; %bb.76:                               ;   in Loop: Header=BB16_75 Depth=2
	mov	x17, #0                         ; =0x0
	b	LBB16_79
LBB16_77:                               ;   in Loop: Header=BB16_75 Depth=2
	mov	x8, #0                          ; =0x0
	mov	x12, #0                         ; =0x0
	ldr	x13, [sp, #224]                 ; 8-byte Folded Reload
	add	x9, x13, x11, lsl #2
	add	x10, x13, x14, lsl #2
	add	x11, x13, x15, lsl #2
	add	x13, x13, x16, lsl #2
	lsl	x15, x17, #4
	ldr	x14, [sp, #176]                 ; 8-byte Folded Reload
	add	x14, x14, x15
	ldr	x16, [sp, #192]                 ; 8-byte Folded Reload
	add	x15, x16, x15
	ldr	x16, [sp, #184]                 ; 8-byte Folded Reload
	add	x16, x16, x17, lsl #2
LBB16_78:                               ;   Parent Loop BB16_70 Depth=1
                                        ;     Parent Loop BB16_75 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ld4.16b	{ v0, v1, v2, v3 }, [x15], #64
	ldr	q4, [x13, x8]
	orr.16b	v5, v0, v21
	add.16b	v4, v5, v4
	and.16b	v5, v0, v21
	and.16b	v4, v4, v26
	orr.16b	v4, v4, v5
	ldr	q16, [x11, x8]
	orr.16b	v17, v1, v21
	add.16b	v16, v17, v16
	and.16b	v17, v1, v21
	and.16b	v16, v16, v26
	orr.16b	v5, v16, v17
	ldr	q16, [x10, x8]
	orr.16b	v17, v2, v21
	add.16b	v16, v16, v17
	and.16b	v17, v2, v21
	and.16b	v16, v16, v26
	orr.16b	v6, v16, v17
	ldr	q16, [x9, x8]
	orr.16b	v17, v3, v21
	add.16b	v16, v16, v17
	and.16b	v0, v3, v21
	and.16b	v1, v16, v26
	orr.16b	v7, v1, v0
	st4.16b	{ v4, v5, v6, v7 }, [x14], #64
	ushl.16b	v0, v4, v22
	ushl.16b	v1, v4, v23
	sli.16b	v0, v1, #1
	and.16b	v0, v0, v18
	ushl.16b	v1, v5, v22
	ushl.16b	v2, v5, v23
	sli.16b	v1, v2, #1
	shl.16b	v1, v1, #2
	and.16b	v1, v1, v19
	orr.16b	v0, v0, v1
	ushl.16b	v1, v6, v22
	ushl.16b	v2, v6, v23
	sli.16b	v1, v2, #1
	shl.16b	v1, v1, #4
	and.16b	v1, v1, v20
	ushl.16b	v2, v7, v22
	ushl.16b	v3, v7, v23
	sli.16b	v2, v3, #1
	shl.16b	v2, v2, #6
	orr.16b	v1, v2, v1
	orr.16b	v0, v1, v0
	and.16b	v1, v0, v24
	cmeq.16b	v1, v1, v24
	and.16b	v1, v1, v25
	eor.16b	v0, v1, v0
	and.16b	v0, v0, v27
	str	q0, [x16, x8]
	add	x17, x12, #4
	add	x8, x8, #16
	add	x1, x12, #8
	mov	x12, x17
	cmp	x1, x2
	b.ls	LBB16_78
LBB16_79:                               ;   in Loop: Header=BB16_75 Depth=2
	str	x2, [sp, #200]                  ; 8-byte Folded Spill
	subs	x24, x2, x17
	b.ls	LBB16_74
; %bb.80:                               ;   in Loop: Header=BB16_75 Depth=2
	mov	x19, #0                         ; =0x0
	ldur	x8, [x29, #-176]                ; 8-byte Folded Reload
	add	x8, x8, x17
	ldr	x10, [sp, #224]                 ; 8-byte Folded Reload
	add	x8, x10, x8, lsl #2
	stur	x8, [x29, #-168]                ; 8-byte Folded Spill
	ldur	x8, [x29, #-224]                ; 8-byte Folded Reload
	add	x8, x8, x17
	lsl	x9, x8, #4
	ldr	x11, [sp, #56]                  ; 8-byte Folded Reload
	add	x23, x11, x9
	ldr	x11, [sp, #184]                 ; 8-byte Folded Reload
	add	x26, x11, x8, lsl #2
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	add	x28, x8, x9
	ldp	x8, x9, [x29, #-216]            ; 16-byte Folded Reload
	add	x8, x8, x17
	add	x9, x9, x17
	ldr	x11, [sp, #48]                  ; 8-byte Folded Reload
	add	x22, x11, x8, lsl #2
	add	x27, x11, x9, lsl #2
	ldur	x8, [x29, #-192]                ; 8-byte Folded Reload
	add	x8, x8, x17
	add	x20, x10, x8, lsl #2
LBB16_81:                               ;   Parent Loop BB16_70 Depth=1
                                        ;     Parent Loop BB16_75 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x8, x22, x19
	ldurb	w9, [x8, #-3]
	ldurb	w10, [x23, #-7]
	ldrb	w11, [x25, #48]
	orr	w12, w11, w10
	and	w10, w11, w10
	add	w9, w12, w9
	bic	w9, w9, w11
	orr	w9, w9, w10
	strb	w9, [x28]
	add	x9, x27, x19
	ldurb	w10, [x9, #-3]
	ldurb	w11, [x23, #-6]
	ldrb	w12, [x25, #48]
	orr	w13, w12, w11
	and	w11, w12, w11
	add	w10, w13, w10
	bic	w10, w10, w12
	orr	w10, w10, w11
	strb	w10, [x28, #1]
	add	x10, x20, x19
	ldrb	w11, [x10]
	ldurb	w12, [x23, #-5]
	ldrb	w13, [x25, #48]
	orr	w14, w13, w12
	and	w12, w13, w12
	add	w11, w14, w11
	bic	w11, w11, w13
	orr	w11, w11, w12
	strb	w11, [x28, #2]
	ldur	x11, [x29, #-168]               ; 8-byte Folded Reload
	add	x11, x11, x19
	ldrb	w12, [x11]
	ldurb	w13, [x23, #-4]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #3]
	ldurb	w12, [x8, #-2]
	ldurb	w13, [x23, #-3]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #4]
	ldurb	w12, [x9, #-2]
	ldurb	w13, [x23, #-2]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #5]
	ldrb	w12, [x10, #1]
	ldurb	w13, [x23, #-1]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #6]
	ldrb	w12, [x11, #1]
	ldrb	w13, [x23]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #7]
	ldurb	w12, [x8, #-1]
	ldrb	w13, [x23, #1]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #8]
	ldurb	w12, [x9, #-1]
	ldrb	w13, [x23, #2]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #9]
	ldrb	w12, [x10, #2]
	ldrb	w13, [x23, #3]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #10]
	ldrb	w12, [x11, #2]
	ldrb	w13, [x23, #4]
	ldrb	w14, [x25, #48]
	orr	w15, w14, w13
	and	w13, w14, w13
	add	w12, w15, w12
	bic	w12, w12, w14
	orr	w12, w12, w13
	strb	w12, [x28, #11]
	ldrb	w8, [x8]
	ldrb	w12, [x23, #5]
	ldrb	w13, [x25, #48]
	orr	w14, w13, w12
	and	w12, w13, w12
	add	w8, w14, w8
	bic	w8, w8, w13
	orr	w8, w8, w12
	strb	w8, [x28, #12]
	ldrb	w8, [x9]
	ldrb	w9, [x23, #6]
	ldrb	w12, [x25, #48]
	orr	w13, w12, w9
	and	w9, w12, w9
	add	w8, w13, w8
	bic	w8, w8, w12
	orr	w8, w8, w9
	strb	w8, [x28, #13]
	ldrb	w8, [x10, #3]
	ldrb	w9, [x23, #7]
	ldrb	w10, [x25, #48]
	orr	w12, w10, w9
	and	w9, w10, w9
	add	w8, w12, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x28, #14]
	ldrb	w8, [x11, #3]
	ldrb	w9, [x23, #8]
	ldrb	w10, [x25, #48]
	orr	w11, w10, w9
	and	w9, w10, w9
	add	w8, w11, w8
	bic	w8, w8, w10
	orr	w8, w8, w9
	strb	w8, [x28, #15]
	add	x2, x26, x19
	mov	x0, x21
	mov	x1, x28
	bl	__ZNK12_GLOBAL__N_19StagePlan10PackWindowEPKhPh
	add	x23, x23, #16
	add	x28, x28, #16
	add	x19, x19, #4
	subs	x24, x24, #1
	b.ne	LBB16_81
	b	LBB16_74
LBB16_82:
	mov	x0, x25
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x1
	mov	w4, #65536                      ; =0x10000
	ldr	x5, [sp, #24]                   ; 8-byte Folded Reload
	mov	x6, x20
	bl	__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
LBB16_83:
	ldp	x29, x30, [sp, #464]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #448]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #432]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #416]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #400]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #384]            ; 16-byte Folded Reload
	add	sp, sp, #480
	ret
LBB16_84:
Ltmp61:
	bl	___clang_call_terminate
LBB16_85:
Ltmp67:
	bl	___clang_call_terminate
LBB16_86:
Ltmp76:
	bl	___clang_call_terminate
LBB16_87:
Ltmp82:
	bl	___clang_call_terminate
LBB16_88:
Ltmp73:
	bl	___clang_call_terminate
LBB16_89:
Ltmp79:
	bl	___clang_call_terminate
LBB16_90:
Ltmp64:
	bl	___clang_call_terminate
LBB16_91:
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
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
lCPI18_0:
	.byte	4                               ; 0x4
	.byte	5                               ; 0x5
	.byte	20                              ; 0x14
	.byte	21                              ; 0x15
	.byte	36                              ; 0x24
	.byte	37                              ; 0x25
	.byte	52                              ; 0x34
	.byte	53                              ; 0x35
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan9TransformILb1ELb0EEEvPKhPhS3_mmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	stp	d15, d14, [sp, #-160]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	sub	sp, sp, #624
	.cfi_def_cfa_offset 784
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	str	x3, [sp, #608]                  ; 8-byte Folded Spill
	cmp	x5, x6
	b.hs	LBB18_45
; %bb.1:
	mov	x19, x5
	mov	x20, x4
	mov	x26, x2
	mov	x25, x1
	mov	x8, x0
	ldrb	w9, [x8, #48]!
	dup.16b	v28, w9
	ldp	x10, x9, [x0, #32]
	add	x9, x9, x5
	udiv	x11, x9, x4
	msub	x21, x11, x4, x9
	add	x9, x10, x5
	udiv	x10, x9, x4
	msub	x24, x10, x4, x9
	ldp	x10, x9, [x0, #16]
	add	x9, x9, x5
	udiv	x11, x9, x4
	msub	x27, x11, x4, x9
	add	x9, x10, x5
	udiv	x10, x9, x4
	msub	x9, x10, x4, x9
	str	x9, [sp, #488]                  ; 8-byte Folded Spill
	mvn.16b	v29, v28
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	add	x22, x9, #1
	add	x23, x9, #2
	add	x10, x9, #3
	add	x9, x0, #49
	stp	x9, x10, [sp, #96]              ; 16-byte Folded Spill
	add	x10, x2, #7
	add	x9, x1, #7
	stp	x9, x10, [sp, #112]             ; 16-byte Folded Spill
Lloh96:
	adrp	x9, lCPI18_0@PAGE
Lloh97:
	ldr	q30, [x9, lCPI18_0@PAGEOFF]
	str	x2, [sp, #600]                  ; 8-byte Folded Spill
	stp	x4, x6, [sp, #72]               ; 16-byte Folded Spill
	stp	q29, q28, [sp, #16]             ; 32-byte Folded Spill
	stp	x23, x22, [sp, #56]             ; 16-byte Folded Spill
	str	q30, [sp, #240]                 ; 16-byte Folded Spill
	str	x1, [sp, #288]                  ; 8-byte Folded Spill
	b	LBB18_3
LBB18_2:                                ;   in Loop: Header=BB18_3 Depth=1
	ldr	x10, [sp, #320]                 ; 8-byte Folded Reload
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x9, x9, x10
	cmp	x9, x20
	csel	x9, xzr, x9, eq
	str	x9, [sp, #488]                  ; 8-byte Folded Spill
	add	x9, x27, x10
	cmp	x9, x20
	csel	x27, xzr, x9, eq
	add	x9, x24, x10
	cmp	x9, x20
	csel	x24, xzr, x9, eq
	add	x9, x21, x10
	cmp	x9, x20
	csel	x21, xzr, x9, eq
	add	x19, x10, x19
	cmp	x19, x6
	b.hs	LBB18_45
LBB18_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_6 Depth 2
                                        ;     Child Loop BB18_41 Depth 2
                                        ;     Child Loop BB18_38 Depth 2
                                        ;     Child Loop BB18_11 Depth 2
	sub	x9, x6, x19
	ldr	x10, [sp, #488]                 ; 8-byte Folded Reload
	sub	x10, x20, x10
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x20, x27
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x20, x24
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x20, x21
	cmp	x10, x9
	csel	x17, x10, x9, lo
	cmp	x17, #4
	b.hs	LBB18_5
; %bb.4:                                ;   in Loop: Header=BB18_3 Depth=1
	str	xzr, [sp, #616]                 ; 8-byte Folded Spill
	b	LBB18_7
LBB18_5:                                ;   in Loop: Header=BB18_3 Depth=1
	mov	x13, #0                         ; =0x0
	ldr	x15, [sp, #608]                 ; 8-byte Folded Reload
	add	x9, x15, x21, lsl #2
	add	x10, x15, x24, lsl #2
	add	x11, x15, x27, lsl #2
	lsl	x14, x19, #4
	add	x12, x25, x14
	add	x14, x26, x14
	ldr	x16, [sp, #488]                 ; 8-byte Folded Reload
	add	x15, x15, x16, lsl #2
LBB18_6:                                ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ld4.16b	{ v0, v1, v2, v3 }, [x12], #64
	ldr	q4, [x15], #16
	and.16b	v5, v0, v29
	sub.16b	v4, v5, v4
	and.16b	v5, v0, v28
	and.16b	v4, v4, v29
	orr.16b	v4, v4, v5
	ldr	q16, [x11], #16
	and.16b	v17, v1, v29
	sub.16b	v16, v17, v16
	and.16b	v17, v1, v28
	and.16b	v16, v16, v29
	orr.16b	v5, v16, v17
	ldr	q16, [x10], #16
	and.16b	v17, v2, v29
	sub.16b	v16, v17, v16
	and.16b	v17, v2, v28
	and.16b	v16, v16, v29
	orr.16b	v6, v16, v17
	ldr	q16, [x9], #16
	and.16b	v17, v3, v29
	sub.16b	v16, v17, v16
	and.16b	v0, v3, v28
	and.16b	v1, v16, v29
	orr.16b	v7, v1, v0
	st4.16b	{ v4, v5, v6, v7 }, [x14], #64
	add	x0, x13, #4
	add	x16, x13, #8
	str	x0, [sp, #616]                  ; 8-byte Folded Spill
	mov	x13, x0
	cmp	x16, x17
	b.ls	LBB18_6
LBB18_7:                                ;   in Loop: Header=BB18_3 Depth=1
	str	x17, [sp, #320]                 ; 8-byte Folded Spill
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	subs	x5, x17, x9
	b.ls	LBB18_2
; %bb.8:                                ;   in Loop: Header=BB18_3 Depth=1
	cmp	x5, #7
	b.hi	LBB18_12
LBB18_9:                                ;   in Loop: Header=BB18_3 Depth=1
	ldr	x3, [sp, #616]                  ; 8-byte Folded Reload
LBB18_10:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x10, x3, x19
	lsl	x11, x10, #4
	ldr	x9, [sp, #120]                  ; 8-byte Folded Reload
	add	x10, x9, x11
	ldr	x9, [sp, #112]                  ; 8-byte Folded Reload
	add	x11, x9, x11
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x15, x3, x9
	add	x12, x3, x21
	lsl	x12, x12, #2
	ldr	x9, [sp, #320]                  ; 8-byte Folded Reload
	sub	x13, x9, x3
	add	x14, x3, x24
	lsl	x14, x14, #2
	add	x16, x3, x27
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	mov	w17, #3                         ; =0x3
	orr	x15, x17, x15, lsl #2
	orr	x16, x17, x16, lsl #2
LBB18_11:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x17, x9, x15
	ldurb	w0, [x11, #-7]
	ldrb	w1, [x8]
	bic	w2, w0, w1
	ldurb	w3, [x17, #-3]
	and	w0, w1, w0
	sub	w2, w2, w3
	bic	w1, w2, w1
	orr	w0, w1, w0
	sturb	w0, [x10, #-7]
	add	x0, x9, x16
	ldurb	w1, [x11, #-6]
	ldrb	w2, [x8]
	bic	w3, w1, w2
	ldurb	w4, [x0, #-3]
	and	w1, w2, w1
	sub	w3, w3, w4
	bic	w2, w3, w2
	orr	w1, w2, w1
	sturb	w1, [x10, #-6]
	add	x1, x9, x14
	ldurb	w2, [x11, #-5]
	ldrb	w3, [x8]
	bic	w4, w2, w3
	ldrb	w5, [x1]
	and	w2, w3, w2
	sub	w4, w4, w5
	bic	w3, w4, w3
	orr	w2, w3, w2
	sturb	w2, [x10, #-5]
	add	x2, x9, x12
	ldurb	w3, [x11, #-4]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldrb	w7, [x2]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	sturb	w3, [x10, #-4]
	ldurb	w3, [x11, #-3]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldurb	w7, [x17, #-2]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	sturb	w3, [x10, #-3]
	ldurb	w3, [x11, #-2]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldurb	w7, [x0, #-2]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	sturb	w3, [x10, #-2]
	ldurb	w3, [x11, #-1]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldrb	w7, [x1, #1]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	sturb	w3, [x10, #-1]
	ldrb	w3, [x11]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldrb	w7, [x2, #1]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	strb	w3, [x10]
	ldrb	w3, [x11, #1]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldurb	w7, [x17, #-1]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	strb	w3, [x10, #1]
	ldrb	w3, [x11, #2]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldurb	w7, [x0, #-1]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	strb	w3, [x10, #2]
	ldrb	w3, [x11, #3]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldrb	w7, [x1, #2]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	strb	w3, [x10, #3]
	ldrb	w3, [x11, #4]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldrb	w7, [x2, #2]
	and	w3, w4, w3
	sub	w5, w5, w7
	bic	w4, w5, w4
	orr	w3, w4, w3
	strb	w3, [x10, #4]
	ldrb	w3, [x11, #5]
	ldrb	w4, [x8]
	bic	w5, w3, w4
	ldrb	w17, [x17]
	and	w3, w4, w3
	sub	w17, w5, w17
	bic	w17, w17, w4
	orr	w17, w17, w3
	strb	w17, [x10, #5]
	ldrb	w17, [x11, #6]
	ldrb	w3, [x8]
	bic	w4, w17, w3
	ldrb	w0, [x0]
	and	w17, w3, w17
	sub	w0, w4, w0
	bic	w0, w0, w3
	orr	w17, w0, w17
	strb	w17, [x10, #6]
	ldrb	w17, [x11, #7]
	ldrb	w0, [x8]
	bic	w3, w17, w0
	ldrb	w1, [x1, #3]
	and	w17, w0, w17
	sub	w1, w3, w1
	bic	w0, w1, w0
	orr	w17, w0, w17
	strb	w17, [x10, #7]
	ldrb	w17, [x11, #8]
	ldrb	w0, [x8]
	bic	w1, w17, w0
	ldrb	w2, [x2, #3]
	and	w17, w0, w17
	sub	w1, w1, w2
	bic	w0, w1, w0
	orr	w17, w0, w17
	strb	w17, [x10, #8]
	add	x10, x10, #16
	add	x11, x11, #16
	add	x9, x9, #4
	subs	x13, x13, #1
	b.ne	LBB18_11
	b	LBB18_2
LBB18_12:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	mvn	x9, x11
	ldr	x10, [sp, #320]                 ; 8-byte Folded Reload
	add	x9, x10, x9
	lsl	x10, x9, #2
	add	x11, x21, x11
	lsl	x13, x11, #2
	ldr	x15, [sp, #104]                 ; 8-byte Folded Reload
	add	x11, x15, x13
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB18_9
; %bb.13:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	add	x11, x24, x11
	lsl	x16, x11, #2
	add	x11, x15, x16
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB18_9
; %bb.14:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	add	x11, x27, x11
	lsl	x14, x11, #2
	add	x11, x15, x14
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB18_9
; %bb.15:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x11, [sp, #488]                 ; 8-byte Folded Reload
	ldr	x12, [sp, #616]                 ; 8-byte Folded Reload
	add	x11, x11, x12
	lsl	x0, x11, #2
	add	x11, x15, x0
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB18_9
; %bb.16:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x11, x23, x13
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB18_9
; %bb.17:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x11, x23, x16
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB18_9
; %bb.18:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x11, [sp, #608]                 ; 8-byte Folded Reload
	add	x11, x11, x14
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB18_9
; %bb.19:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x12, [sp, #608]                 ; 8-byte Folded Reload
	add	x12, x12, x0
	add	x15, x12, x10
	cmp	x15, x12
	b.lo	LBB18_9
; %bb.20:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x15, [sp, #608]                 ; 8-byte Folded Reload
	add	x15, x15, x16
	add	x17, x15, x10
	cmp	x17, x15
	b.lo	LBB18_9
; %bb.21:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x17, [sp, #608]                 ; 8-byte Folded Reload
	add	x17, x17, x13
	add	x1, x17, x10
	cmp	x1, x17
	b.lo	LBB18_9
; %bb.22:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x1, x22, x0
	add	x2, x1, x10
	cmp	x2, x1
	b.lo	LBB18_9
; %bb.23:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x1, x22, x14
	add	x2, x1, x10
	cmp	x2, x1
	b.lo	LBB18_9
; %bb.24:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x16, x22, x16
	add	x1, x16, x10
	cmp	x1, x16
	b.lo	LBB18_9
; %bb.25:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x13, x22, x13
	add	x16, x13, x10
	cmp	x16, x13
	b.lo	LBB18_9
; %bb.26:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x13, x23, x0
	add	x16, x13, x10
	cmp	x16, x13
	b.lo	LBB18_9
; %bb.27:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x13, x23, x14
	add	x10, x13, x10
	cmp	x10, x13
	b.lo	LBB18_9
; %bb.28:                               ;   in Loop: Header=BB18_3 Depth=1
	lsr	x9, x9, #62
	cbnz	x9, LBB18_9
; %bb.29:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	add	x9, x19, x9
	lsl	x14, x9, #4
	ldr	x2, [sp, #320]                  ; 8-byte Folded Reload
	add	x9, x19, x2
	lsl	x9, x9, #4
	add	x16, x26, x9
	add	x0, x25, x9
	add	x9, x21, x2
	ldr	x4, [sp, #608]                  ; 8-byte Folded Reload
	add	x10, x4, x9, lsl #2
	add	x9, x24, x2
	add	x13, x4, x9, lsl #2
	add	x9, x27, x2
	add	x1, x4, x9, lsl #2
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x9, x9, x2
	add	x2, x4, x9, lsl #2
	add	x4, x26, x14
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	cmp	x4, x9
	ccmp	x8, x16, #2, lo
	cset	w9, lo
	cmp	x4, x10
	ccmp	x17, x16, #2, lo
	cset	w10, lo
	cmp	x4, x13
	ccmp	x15, x16, #2, lo
	cset	w13, lo
	cmp	x4, x1
	ccmp	x11, x16, #2, lo
	cset	w11, lo
	cmp	x4, x2
	ccmp	x12, x16, #2, lo
	cset	w12, lo
	add	x14, x25, x14
	cmp	x14, x16
	ccmp	x4, x0, #2, lo
	b.lo	LBB18_9
; %bb.30:                               ;   in Loop: Header=BB18_3 Depth=1
	tbnz	w9, #0, LBB18_9
; %bb.31:                               ;   in Loop: Header=BB18_3 Depth=1
	tbnz	w10, #0, LBB18_9
; %bb.32:                               ;   in Loop: Header=BB18_3 Depth=1
	tbnz	w13, #0, LBB18_9
; %bb.33:                               ;   in Loop: Header=BB18_3 Depth=1
	tbnz	w11, #0, LBB18_9
; %bb.34:                               ;   in Loop: Header=BB18_3 Depth=1
	tbnz	w12, #0, LBB18_9
; %bb.35:                               ;   in Loop: Header=BB18_3 Depth=1
	cmp	x5, #16
	stp	x19, x24, [sp, #296]            ; 16-byte Folded Spill
	str	x21, [sp, #312]                 ; 8-byte Folded Spill
	str	x5, [sp, #88]                   ; 8-byte Folded Spill
	b.hs	LBB18_40
; %bb.36:                               ;   in Loop: Header=BB18_3 Depth=1
	mov	x10, #0                         ; =0x0
LBB18_37:                               ;   in Loop: Header=BB18_3 Depth=1
	and	x9, x5, #0xfffffffffffffff8
	str	x9, [sp, #432]                  ; 8-byte Folded Spill
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	add	x9, x11, x9
	str	x9, [sp, #392]                  ; 8-byte Folded Spill
	add	x11, x19, #4
	add	x9, x19, #5
	stp	x9, x11, [sp, #416]             ; 16-byte Folded Spill
	add	x11, x19, #6
	add	x9, x19, #7
	stp	x9, x11, [sp, #400]             ; 16-byte Folded Spill
LBB18_38:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	add	x14, x9, x10
	add	x11, x14, x19
	ldr	x9, [sp, #424]                  ; 8-byte Folded Reload
	add	x0, x14, x9
	ldr	x9, [sp, #416]                  ; 8-byte Folded Reload
	add	x16, x14, x9
	ldr	x9, [sp, #408]                  ; 8-byte Folded Reload
	add	x15, x14, x9
	ldr	x9, [sp, #400]                  ; 8-byte Folded Reload
	add	x17, x14, x9
	lsl	x22, x11, #4
	add	x23, x22, #16
	add	x1, x25, x22
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x11, x9, x14
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	add	x11, x9, x11, lsl #2
	ldr	b7, [x1]
	ld4.8b	{ v12, v13, v14, v15 }, [x11]
	add	x13, x25, x23
	add	x28, x13, #2
	mov	x2, x13
	ld1.b	{ v7 }[1], [x2], #1
	add	x20, x22, #32
	add	x21, x25, x20
	mov	x12, x21
	ld1.b	{ v7 }[2], [x12], #1
	add	x24, x22, #48
	add	x19, x25, x24
	mov	x11, x19
	ld1.b	{ v7 }[3], [x11], #1
	lsl	x0, x0, #4
	add	x7, x25, x0
	mov	x30, x7
	ld1.b	{ v7 }[4], [x30], #1
	lsl	x16, x16, #4
	add	x6, x25, x16
	mov	x9, x27
	mov	x27, x6
	ld1.b	{ v7 }[5], [x27], #1
	lsl	x15, x15, #4
	add	x5, x25, x15
	mov	x26, x5
	ld1.b	{ v7 }[6], [x26], #1
	lsl	x17, x17, #4
	add	x4, x25, x17
	mov	x25, x4
	ld1.b	{ v7 }[7], [x25], #1
	ldr	b16, [x1, #2]
	ld1.b	{ v16 }[1], [x28]
	add	x28, x21, #2
	ld1.b	{ v16 }[2], [x28]
	add	x28, x19, #2
	ld1.b	{ v16 }[3], [x28]
	add	x28, x7, #2
	ld1.b	{ v16 }[4], [x28]
	add	x28, x13, #4
	ldr	b17, [x1, #4]
	ld1.b	{ v17 }[1], [x28]
	add	x28, x21, #4
	ld1.b	{ v17 }[2], [x28]
	add	x28, x19, #4
	ld1.b	{ v17 }[3], [x28]
	add	x28, x13, #5
	ldr	b18, [x1, #5]
	ld1.b	{ v18 }[1], [x28]
	add	x28, x7, #4
	ld1.b	{ v17 }[4], [x28]
	add	x28, x21, #5
	ld1.b	{ v18 }[2], [x28]
	ldr	x28, [sp, #600]                 ; 8-byte Folded Reload
	ldr	b20, [x1, #1]
	ld1.b	{ v20 }[1], [x2]
	add	x2, x19, #5
	ld1.b	{ v18 }[3], [x2]
	add	x2, x6, #2
	ld1.b	{ v16 }[5], [x2]
	add	x2, x7, #5
	ld1.b	{ v18 }[4], [x2]
	add	x2, x6, #4
	ld1.b	{ v17 }[5], [x2]
	add	x2, x6, #5
	ld1.b	{ v18 }[5], [x2]
	ld1.b	{ v20 }[2], [x12]
	add	x12, x13, #6
	ldr	b19, [x1, #6]
	ld1.b	{ v19 }[1], [x12]
	add	x12, x21, #6
	ld1.b	{ v19 }[2], [x12]
	add	x12, x19, #6
	ld1.b	{ v19 }[3], [x12]
	add	x12, x7, #6
	ld1.b	{ v19 }[4], [x12]
	add	x12, x6, #6
	ld1.b	{ v19 }[5], [x12]
	add	x12, x13, #8
	ldr	b21, [x1, #8]
	ld1.b	{ v21 }[1], [x12]
	add	x12, x5, #2
	ld1.b	{ v16 }[6], [x12]
	add	x12, x21, #8
	ld1.b	{ v21 }[2], [x12]
	add	x12, x5, #4
	ld1.b	{ v17 }[6], [x12]
	add	x12, x19, #8
	ld1.b	{ v21 }[3], [x12]
	add	x12, x5, #5
	ld1.b	{ v18 }[6], [x12]
	add	x12, x7, #8
	ld1.b	{ v21 }[4], [x12]
	add	x12, x5, #6
	ld1.b	{ v19 }[6], [x12]
	add	x12, x6, #8
	ld1.b	{ v21 }[5], [x12]
	add	x12, x5, #8
	ld1.b	{ v21 }[6], [x12]
	add	x12, x13, #9
	ldr	b22, [x1, #9]
	ld1.b	{ v22 }[1], [x12]
	add	x12, x21, #9
	ld1.b	{ v22 }[2], [x12]
	add	x12, x19, #9
	ld1.b	{ v22 }[3], [x12]
	add	x12, x7, #9
	ld1.b	{ v22 }[4], [x12]
	add	x12, x6, #9
	ld1.b	{ v22 }[5], [x12]
	add	x12, x13, #10
	ldr	b23, [x1, #10]
	ld1.b	{ v23 }[1], [x12]
	add	x12, x5, #9
	ld1.b	{ v22 }[6], [x12]
	add	x12, x21, #10
	ld1.b	{ v23 }[2], [x12]
	ld1.b	{ v20 }[3], [x11]
	add	x11, x19, #10
	ld1.b	{ v23 }[3], [x11]
	add	x11, x4, #2
	ld1.b	{ v16 }[7], [x11]
	add	x11, x7, #10
	ld1.b	{ v23 }[4], [x11]
	add	x11, x4, #4
	ld1.b	{ v17 }[7], [x11]
	add	x11, x6, #10
	ld1.b	{ v23 }[5], [x11]
	add	x11, x4, #5
	ld1.b	{ v18 }[7], [x11]
	add	x11, x5, #10
	ld1.b	{ v23 }[6], [x11]
	add	x11, x13, #12
	ldr	b28, [x1, #12]
	ld1.b	{ v28 }[1], [x11]
	add	x11, x21, #12
	ld1.b	{ v28 }[2], [x11]
	add	x11, x19, #12
	ld1.b	{ v28 }[3], [x11]
	add	x11, x7, #12
	ld1.b	{ v28 }[4], [x11]
	add	x11, x6, #12
	ld1.b	{ v28 }[5], [x11]
	add	x11, x5, #12
	ld1.b	{ v28 }[6], [x11]
	add	x11, x13, #13
	ldr	b29, [x1, #13]
	ld1.b	{ v29 }[1], [x11]
	add	x11, x4, #6
	ld1.b	{ v19 }[7], [x11]
	add	x11, x21, #13
	ld1.b	{ v29 }[2], [x11]
	add	x11, x4, #8
	ld1.b	{ v21 }[7], [x11]
	add	x11, x19, #13
	ld1.b	{ v29 }[3], [x11]
	add	x11, x4, #9
	ld1.b	{ v22 }[7], [x11]
	add	x11, x7, #13
	ld1.b	{ v29 }[4], [x11]
	add	x11, x4, #10
	ld1.b	{ v23 }[7], [x11]
	add	x11, x6, #13
	ld1.b	{ v29 }[5], [x11]
	add	x11, x4, #12
	ld1.b	{ v28 }[7], [x11]
	add	x11, x5, #13
	ld1.b	{ v29 }[6], [x11]
	add	x11, x4, #13
	ld1.b	{ v29 }[7], [x11]
	add	x11, x13, #14
	ldr	b30, [x1, #14]
	ld1.b	{ v30 }[1], [x11]
	ld1.b	{ v20 }[4], [x30]
	add	x11, x21, #14
	ld1.b	{ v30 }[2], [x11]
	ld1r.8b	{ v0 }, [x8]
	add	x30, x28, x22
	add	x23, x28, x23
	bic.8b	v2, v7, v0
	sub.8b	v2, v2, v12
	mov.8b	v24, v0
	bsl.8b	v24, v7, v2
	str	b24, [x30]
	mov	b0, v24[1]
	str	b0, [x23]
	add	x22, x28, x20
	mov	b0, v24[2]
	ld1.b	{ v20 }[5], [x27]
	mov	x27, x9
	str	b0, [x22]
	add	x11, x28, x24
	ldr	x24, [sp, #304]                 ; 8-byte Folded Reload
	mov	b0, v24[3]
	add	x12, x9, x14
	ldr	x2, [sp, #608]                  ; 8-byte Folded Reload
	add	x12, x2, x12, lsl #2
	str	b0, [x11]
	ld4.8b	{ v4, v5, v6, v7 }, [x12]
	add	x12, x19, #14
	ld1.b	{ v30 }[3], [x12]
	ld1.b	{ v20 }[6], [x26]
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	add	x12, x7, #14
	ld1.b	{ v30 }[4], [x12]
	ld1.b	{ v20 }[7], [x25]
	ldr	x25, [sp, #288]                 ; 8-byte Folded Reload
	add	x12, x6, #14
	ld1r.8b	{ v0 }, [x8]
	ld1r.8b	{ v11 }, [x8]
	ld1r.8b	{ v8 }, [x8]
	str	d8, [sp, #480]                  ; 8-byte Folded Spill
	ld1r.8b	{ v9 }, [x8]
	ld1r.8b	{ v31 }, [x8]
	str	d31, [sp, #552]                 ; 8-byte Folded Spill
	bic.8b	v2, v20, v0
	ld1r.8b	{ v1 }, [x8]
	str	d1, [sp, #592]                  ; 8-byte Folded Spill
	sub.8b	v2, v2, v4
	mov.8b	v25, v0
	bsl.8b	v25, v20, v2
	stur	b25, [x30, #1]
	mov	b0, v25[1]
	ld1r.8b	{ v3 }, [x8]
	str	d3, [sp, #576]                  ; 8-byte Folded Spill
	bic.8b	v2, v17, v11
	sub.8b	v2, v2, v13
	str	d2, [sp, #536]                  ; 8-byte Folded Spill
	stur	b0, [x23, #1]
	bic.8b	v0, v21, v9
	ld1.b	{ v30 }[5], [x12]
	sub.8b	v0, v0, v14
	str	d0, [sp, #560]                  ; 8-byte Folded Spill
	bic.8b	v0, v28, v1
	mov	b2, v25[2]
	sub.8b	v0, v0, v15
	str	d0, [sp, #584]                  ; 8-byte Folded Spill
	mov	b0, v25[3]
	add	x12, x24, x14
	add	x12, x9, x12, lsl #2
	bic.8b	v20, v18, v8
	stur	b2, [x22, #1]
	sub.8b	v1, v20, v5
	str	d1, [sp, #512]                  ; 8-byte Folded Spill
	bic.8b	v2, v22, v31
	sub.8b	v1, v2, v6
	str	d1, [sp, #544]                  ; 8-byte Folded Spill
	bic.8b	v2, v29, v3
	sub.8b	v1, v2, v7
	str	d1, [sp, #568]                  ; 8-byte Folded Spill
	stur	b0, [x11, #1]
	ld4.8b	{ v0, v1, v2, v3 }, [x12]
	add	x12, x5, #14
	ld1.b	{ v30 }[6], [x12]
	add	x12, x4, #14
	ld1r.8b	{ v5 }, [x8]
	ld1.b	{ v30 }[7], [x12]
	bic.8b	v4, v16, v5
	sub.8b	v6, v4, v0
	ld1r.8b	{ v13 }, [x8]
	bic.8b	v4, v19, v13
	sub.8b	v4, v4, v1
	str	d4, [sp, #472]                  ; 8-byte Folded Spill
	ld1r.8b	{ v4 }, [x8]
	str	d4, [sp, #504]                  ; 8-byte Folded Spill
	bic.8b	v4, v23, v4
	sub.8b	v4, v4, v2
	str	d4, [sp, #496]                  ; 8-byte Folded Spill
	ld1r.8b	{ v4 }, [x8]
	str	d4, [sp, #528]                  ; 8-byte Folded Spill
	bic.8b	v4, v30, v4
	sub.8b	v0, v4, v3
	str	d0, [sp, #520]                  ; 8-byte Folded Spill
	add	x12, x13, #3
	ldr	b4, [x1, #3]
	ld1.b	{ v4 }[1], [x12]
	add	x12, x21, #3
	ld1.b	{ v4 }[2], [x12]
	add	x12, x13, #7
	ldr	b15, [x1, #7]
	ld1.b	{ v15 }[1], [x12]
	add	x12, x19, #3
	ld1.b	{ v4 }[3], [x12]
	add	x12, x21, #7
	ld1.b	{ v15 }[2], [x12]
	add	x12, x7, #3
	ld1.b	{ v4 }[4], [x12]
	add	x12, x19, #7
	ld1.b	{ v15 }[3], [x12]
	add	x12, x6, #3
	ld1.b	{ v4 }[5], [x12]
	add	x12, x7, #7
	ld1.b	{ v15 }[4], [x12]
	add	x12, x5, #3
	ld1.b	{ v4 }[6], [x12]
	add	x12, x6, #7
	ld1.b	{ v15 }[5], [x12]
	add	x12, x4, #3
	ld1.b	{ v4 }[7], [x12]
	mov.8b	v26, v5
	bsl.8b	v26, v16, v6
	add	x12, x5, #7
	stur	b26, [x30, #2]
	ld1.b	{ v15 }[6], [x12]
	mov	b0, v26[1]
	stur	b0, [x23, #2]
	add	x12, x4, #7
	ld1.b	{ v15 }[7], [x12]
	add	x12, x13, #11
	ldr	b14, [x1, #11]
	ld1.b	{ v14 }[1], [x12]
	add	x12, x21, #11
	ld1.b	{ v14 }[2], [x12]
	add	x12, x19, #11
	ld1.b	{ v14 }[3], [x12]
	add	x12, x7, #11
	ld1.b	{ v14 }[4], [x12]
	add	x12, x6, #11
	ld1.b	{ v14 }[5], [x12]
	add	x12, x5, #11
	ld1.b	{ v14 }[6], [x12]
	mov	b0, v26[2]
	stur	b0, [x22, #2]
	add	x12, x4, #11
	ld1.b	{ v14 }[7], [x12]
	add	x12, x13, #15
	ldr	b12, [x1, #15]
	ld1.b	{ v12 }[1], [x12]
	add	x12, x21, #15
	ldr	x21, [sp, #312]                 ; 8-byte Folded Reload
	ld1.b	{ v12 }[2], [x12]
	add	x12, x19, #15
	ldr	x19, [sp, #296]                 ; 8-byte Folded Reload
	ld1.b	{ v12 }[3], [x12]
	add	x12, x7, #15
	ld1.b	{ v12 }[4], [x12]
	add	x12, x6, #15
	ld1.b	{ v12 }[5], [x12]
	add	x12, x5, #15
	ld1.b	{ v12 }[6], [x12]
	mov	b0, v26[3]
	stur	b0, [x11, #2]
	add	x12, x4, #15
	ld1.b	{ v12 }[7], [x12]
	add	x12, x21, x14
	add	x12, x9, x12, lsl #2
	ld4.8b	{ v0, v1, v2, v3 }, [x12]
	ld1r.8b	{ v5 }, [x8]
	bic.8b	v6, v4, v5
	sub.8b	v6, v6, v0
	ld1r.8b	{ v16 }, [x8]
	bic.8b	v20, v15, v16
	sub.8b	v20, v20, v1
	ld1r.8b	{ v7 }, [x8]
	bic.8b	v8, v14, v7
	sub.8b	v8, v8, v2
	ld1r.8b	{ v31 }, [x8]
	bic.8b	v10, v12, v31
	sub.8b	v0, v10, v3
	str	d0, [sp, #440]                  ; 8-byte Folded Spill
	mov.8b	v27, v5
	bsl.8b	v27, v4, v6
	ldr	d0, [sp, #536]                  ; 8-byte Folded Reload
	mov.8b	v3, v11
	bsl.8b	v3, v17, v0
	stur	b3, [x30, #4]
	mov	b10, v3[1]
	mov	b0, v3[2]
	str	b0, [sp, #464]                  ; 1-byte Folded Spill
	mov	b0, v3[3]
	str	b0, [sp, #536]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #512]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #480]                  ; 8-byte Folded Reload
	mov.8b	v4, v1
	bsl.8b	v4, v18, v0
	stur	b4, [x30, #5]
	mov	b11, v4[1]
	mov	b0, v4[2]
	str	b0, [sp, #456]                  ; 1-byte Folded Spill
	mov	b0, v4[3]
	str	b0, [sp, #512]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #472]                  ; 8-byte Folded Reload
	mov.8b	v5, v13
	bsl.8b	v5, v19, v0
	stur	b5, [x30, #6]
	mov	b13, v5[1]
	mov	b0, v5[2]
	str	b0, [sp, #472]                  ; 1-byte Folded Spill
	mov	b0, v5[3]
	str	b0, [sp, #480]                  ; 1-byte Folded Spill
	mov.8b	v6, v16
	bsl.8b	v6, v15, v20
	ldr	d0, [sp, #560]                  ; 8-byte Folded Reload
	mov.8b	v16, v9
	bsl.8b	v16, v21, v0
	stur	b16, [x30, #8]
	mov	b9, v16[1]
	mov	b0, v16[2]
	str	b0, [sp, #448]                  ; 1-byte Folded Spill
	mov	b0, v16[3]
	str	b0, [sp, #560]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #552]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #544]                  ; 8-byte Folded Reload
	mov.8b	v17, v0
	bsl.8b	v17, v22, v1
	stur	b17, [x30, #9]
	mov	b1, v17[1]
	mov	b0, v17[2]
	str	b0, [sp, #544]                  ; 1-byte Folded Spill
	mov	b0, v17[3]
	str	b0, [sp, #552]                  ; 1-byte Folded Spill
	ldp	d2, d0, [sp, #496]              ; 16-byte Folded Reload
	mov.8b	v18, v0
	bsl.8b	v18, v23, v2
	ldr	d0, [sp, #592]                  ; 8-byte Folded Reload
	ldr	d2, [sp, #584]                  ; 8-byte Folded Reload
	mov.8b	v20, v0
	bsl.8b	v20, v28, v2
	stur	b20, [x30, #12]
	mov	b28, v20[1]
	mov	b0, v20[2]
	str	b0, [sp, #504]                  ; 1-byte Folded Spill
	mov	b0, v20[3]
	str	b0, [sp, #592]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #576]                  ; 8-byte Folded Reload
	ldr	d2, [sp, #568]                  ; 8-byte Folded Reload
	mov.8b	v21, v0
	bsl.8b	v21, v29, v2
	stur	b21, [x30, #13]
	mov	b0, v21[1]
	mov	b29, v21[2]
	mov	b2, v21[3]
	str	b2, [sp, #584]                  ; 1-byte Folded Spill
	ldr	d2, [sp, #528]                  ; 8-byte Folded Reload
	ldr	d15, [sp, #520]                 ; 8-byte Folded Reload
	mov.8b	v22, v2
	bsl.8b	v22, v30, v15
	stur	b18, [x30, #10]
	mov	b30, v18[1]
	mov	b2, v18[2]
	mov	b15, v18[3]
	mov.8b	v19, v7
	bsl.8b	v19, v14, v8
	stur	b22, [x30, #14]
	mov	b7, v22[1]
	mov	b8, v22[2]
	mov	b14, v22[3]
	str	b14, [sp, #576]                 ; 1-byte Folded Spill
	ldr	d14, [sp, #440]                 ; 8-byte Folded Reload
	mov.8b	v23, v31
	bsl.8b	v23, v12, v14
	stur	b27, [x30, #3]
	mov	b31, v27[1]
	stur	b31, [x23, #3]
	stur	b10, [x23, #4]
	stur	b11, [x23, #5]
	stur	b13, [x23, #6]
	stur	b6, [x30, #7]
	mov	b31, v6[1]
	stur	b31, [x23, #7]
	stur	b9, [x23, #8]
	stur	b1, [x23, #9]
	stur	b30, [x23, #10]
	ldr	q30, [sp, #240]                 ; 16-byte Folded Reload
	stur	b19, [x30, #11]
	mov	b1, v19[1]
	stur	b1, [x23, #11]
	stur	b28, [x23, #12]
	stur	b0, [x23, #13]
	stur	b7, [x23, #14]
	stur	b23, [x30, #15]
	mov	b0, v23[1]
	stur	b0, [x23, #15]
	ldr	b0, [sp, #464]                  ; 1-byte Folded Reload
	stur	b0, [x22, #4]
	ldr	b0, [sp, #456]                  ; 1-byte Folded Reload
	stur	b0, [x22, #5]
	mov	b0, v27[2]
	stur	b0, [x22, #3]
	ldr	b0, [sp, #472]                  ; 1-byte Folded Reload
	stur	b0, [x22, #6]
	ldr	b0, [sp, #448]                  ; 1-byte Folded Reload
	stur	b0, [x22, #8]
	ldr	b0, [sp, #544]                  ; 1-byte Folded Reload
	stur	b0, [x22, #9]
	stur	b2, [x22, #10]
	mov	b0, v6[2]
	stur	b0, [x22, #7]
	ldr	b0, [sp, #504]                  ; 1-byte Folded Reload
	stur	b0, [x22, #12]
	stur	b29, [x22, #13]
	mov	b0, v19[2]
	stur	b8, [x22, #14]
	mov	b1, v23[2]
	stur	b0, [x22, #11]
	stur	b1, [x22, #15]
	ldr	b0, [sp, #536]                  ; 1-byte Folded Reload
	stur	b0, [x11, #4]
	ldr	b0, [sp, #512]                  ; 1-byte Folded Reload
	stur	b0, [x11, #5]
	ldr	b0, [sp, #480]                  ; 1-byte Folded Reload
	stur	b0, [x11, #6]
	mov	b0, v27[3]
	stur	b0, [x11, #3]
	mov	b0, v6[3]
	ldr	b1, [sp, #560]                  ; 1-byte Folded Reload
	stur	b1, [x11, #8]
	ldr	b1, [sp, #552]                  ; 1-byte Folded Reload
	stur	b1, [x11, #9]
	stur	b15, [x11, #10]
	mov	b1, v19[3]
	stur	b0, [x11, #7]
	stur	b1, [x11, #11]
	ldr	b0, [sp, #592]                  ; 1-byte Folded Reload
	stur	b0, [x11, #12]
	ldr	b0, [sp, #584]                  ; 1-byte Folded Reload
	stur	b0, [x11, #13]
	ldr	b0, [sp, #576]                  ; 1-byte Folded Reload
	stur	b0, [x11, #14]
	mov	b0, v23[3]
	stur	b0, [x11, #15]
	add	x11, x28, x0
	tbl.16b	v0, { v24, v25, v26, v27 }, v30
	xtn.8b	v0, v0
	tbl.16b	v1, { v3, v4, v5, v6 }, v30
	xtn.8b	v1, v1
	stp	s0, s1, [x11]
	tbl.16b	v0, { v16, v17, v18, v19 }, v30
	xtn.8b	v0, v0
	tbl.16b	v1, { v20, v21, v22, v23 }, v30
	xtn.8b	v1, v1
	stp	s0, s1, [x11, #8]
	add	x11, x28, x16
	mov	b0, v24[5]
	str	b0, [x11]
	mov	b0, v25[5]
	stur	b0, [x11, #1]
	mov	b0, v26[5]
	stur	b0, [x11, #2]
	mov	b0, v27[5]
	stur	b0, [x11, #3]
	mov	b0, v3[5]
	stur	b0, [x11, #4]
	mov	b0, v4[5]
	stur	b0, [x11, #5]
	mov	b0, v5[5]
	stur	b0, [x11, #6]
	mov	b0, v6[5]
	stur	b0, [x11, #7]
	mov	b0, v16[5]
	stur	b0, [x11, #8]
	mov	b0, v17[5]
	stur	b0, [x11, #9]
	mov	b0, v18[5]
	stur	b0, [x11, #10]
	mov	b0, v19[5]
	stur	b0, [x11, #11]
	mov	b0, v20[5]
	stur	b0, [x11, #12]
	mov	b0, v21[5]
	stur	b0, [x11, #13]
	mov	b0, v22[5]
	stur	b0, [x11, #14]
	mov	b0, v23[5]
	stur	b0, [x11, #15]
	add	x11, x28, x15
	mov	b0, v24[6]
	str	b0, [x11]
	mov	b0, v25[6]
	stur	b0, [x11, #1]
	mov	b0, v26[6]
	mov	b1, v27[6]
	stur	b0, [x11, #2]
	stur	b1, [x11, #3]
	mov	b0, v3[6]
	stur	b0, [x11, #4]
	mov	b0, v4[6]
	mov	b1, v5[6]
	stur	b0, [x11, #5]
	stur	b1, [x11, #6]
	mov	b0, v6[6]
	stur	b0, [x11, #7]
	mov	b0, v16[6]
	mov	b1, v17[6]
	stur	b0, [x11, #8]
	stur	b1, [x11, #9]
	mov	b0, v18[6]
	stur	b0, [x11, #10]
	mov	b0, v19[6]
	mov	b1, v20[6]
	stur	b0, [x11, #11]
	stur	b1, [x11, #12]
	mov	b0, v21[6]
	stur	b0, [x11, #13]
	mov	b0, v22[6]
	mov	b1, v23[6]
	stur	b0, [x11, #14]
	stur	b1, [x11, #15]
	add	x11, x28, x17
	mov	b0, v24[7]
	str	b0, [x11]
	mov	b0, v25[7]
	stur	b0, [x11, #1]
	mov	b0, v26[7]
	stur	b0, [x11, #2]
	mov	b0, v27[7]
	stur	b0, [x11, #3]
	mov	b0, v3[7]
	stur	b0, [x11, #4]
	mov	b0, v4[7]
	stur	b0, [x11, #5]
	mov	b0, v5[7]
	stur	b0, [x11, #6]
	mov	b0, v6[7]
	stur	b0, [x11, #7]
	mov	b0, v16[7]
	stur	b0, [x11, #8]
	mov	b0, v17[7]
	stur	b0, [x11, #9]
	mov	b0, v18[7]
	stur	b0, [x11, #10]
	mov	b0, v19[7]
	stur	b0, [x11, #11]
	mov	b0, v20[7]
	stur	b0, [x11, #12]
	mov	b0, v21[7]
	stur	b0, [x11, #13]
	mov	b0, v22[7]
	mov	b1, v23[7]
	stur	b0, [x11, #14]
	stur	b1, [x11, #15]
	add	x10, x10, #8
	ldr	x9, [sp, #432]                  ; 8-byte Folded Reload
	cmp	x10, x9
	b.ne	LBB18_38
; %bb.39:                               ;   in Loop: Header=BB18_3 Depth=1
	mov	x26, x28
	ldp	x6, x9, [sp, #80]               ; 16-byte Folded Reload
	ldr	x10, [sp, #432]                 ; 8-byte Folded Reload
	cmp	x9, x10
	ldp	x22, x20, [sp, #64]             ; 16-byte Folded Reload
	ldp	q29, q28, [sp, #16]             ; 32-byte Folded Reload
	ldr	x23, [sp, #56]                  ; 8-byte Folded Reload
	ldr	x3, [sp, #392]                  ; 8-byte Folded Reload
	b.eq	LBB18_2
	b	LBB18_10
LBB18_40:                               ;   in Loop: Header=BB18_3 Depth=1
	mov	x9, #0                          ; =0x0
	and	x10, x5, #0xfffffffffffffff0
	add	x11, x19, #4
	str	x11, [sp, #216]                 ; 8-byte Folded Spill
	add	x11, x19, #5
	str	x11, [sp, #208]                 ; 8-byte Folded Spill
	add	x11, x19, #6
	str	x11, [sp, #200]                 ; 8-byte Folded Spill
	add	x11, x19, #7
	str	x11, [sp, #192]                 ; 8-byte Folded Spill
	add	x11, x19, #8
	str	x11, [sp, #184]                 ; 8-byte Folded Spill
	add	x11, x19, #9
	str	x11, [sp, #176]                 ; 8-byte Folded Spill
	add	x11, x19, #10
	str	x11, [sp, #168]                 ; 8-byte Folded Spill
	add	x11, x19, #11
	str	x11, [sp, #160]                 ; 8-byte Folded Spill
	add	x11, x19, #12
	str	x11, [sp, #152]                 ; 8-byte Folded Spill
	add	x11, x19, #13
	str	x11, [sp, #144]                 ; 8-byte Folded Spill
	add	x11, x19, #14
	str	x11, [sp, #136]                 ; 8-byte Folded Spill
	add	x11, x19, #15
	str	x11, [sp, #128]                 ; 8-byte Folded Spill
	stp	x10, x27, [sp, #224]            ; 16-byte Folded Spill
LBB18_41:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	str	x9, [sp, #328]                  ; 8-byte Folded Spill
	ldr	x10, [sp, #616]                 ; 8-byte Folded Reload
	add	x9, x10, x9
	add	x10, x9, x19
	ldr	x28, [sp, #600]                 ; 8-byte Folded Reload
	ldp	x12, x11, [sp, #208]            ; 16-byte Folded Reload
	add	x11, x9, x11
	add	x12, x9, x12
	ldp	x14, x13, [sp, #192]            ; 16-byte Folded Reload
	add	x13, x9, x13
	add	x14, x9, x14
	ldp	x16, x15, [sp, #176]            ; 16-byte Folded Reload
	add	x15, x9, x15
	add	x16, x9, x16
	ldr	x17, [sp, #168]                 ; 8-byte Folded Reload
	add	x4, x9, x17
	ldr	x17, [sp, #160]                 ; 8-byte Folded Reload
	add	x5, x9, x17
	ldr	x17, [sp, #152]                 ; 8-byte Folded Reload
	add	x22, x9, x17
	ldr	x17, [sp, #144]                 ; 8-byte Folded Reload
	add	x23, x9, x17
	ldr	x17, [sp, #136]                 ; 8-byte Folded Reload
	add	x24, x9, x17
	ldr	x17, [sp, #128]                 ; 8-byte Folded Reload
	add	x25, x9, x17
	lsl	x19, x10, #4
	add	x20, x19, #16
	add	x7, x19, #32
	add	x21, x19, #48
	lsl	x2, x11, #4
	lsl	x6, x12, #4
	lsl	x0, x13, #4
	lsl	x1, x14, #4
	lsl	x17, x15, #4
	lsl	x16, x16, #4
	lsl	x27, x4, #4
	lsl	x15, x5, #4
	lsl	x12, x22, #4
	lsl	x13, x23, #4
	lsl	x4, x24, #4
	lsl	x10, x25, #4
	str	x10, [sp, #336]                 ; 8-byte Folded Spill
	ldr	x23, [sp, #288]                 ; 8-byte Folded Reload
	add	x14, x23, x19
	str	x14, [sp, #536]                 ; 8-byte Folded Spill
	add	x30, x23, x20
	str	x30, [sp, #480]                 ; 8-byte Folded Spill
	add	x3, x23, x7
	str	x3, [sp, #368]                  ; 8-byte Folded Spill
	add	x5, x23, x21
	str	x5, [sp, #440]                  ; 8-byte Folded Spill
	ldr	x10, [sp, #488]                 ; 8-byte Folded Reload
	add	x10, x10, x9
	ldr	x11, [sp, #608]                 ; 8-byte Folded Reload
	add	x10, x11, x10, lsl #2
	add	x22, x23, x2
	str	x22, [sp, #544]                 ; 8-byte Folded Spill
	ld4.16b	{ v20, v21, v22, v23 }, [x10]
	add	x25, x23, x6
	str	x25, [sp, #416]                 ; 8-byte Folded Spill
	ldr	b0, [x14]
	ld1.b	{ v0 }[1], [x30], #1
	str	x30, [sp, #280]                 ; 8-byte Folded Spill
	add	x24, x23, x0
	add	x26, x23, x1
	stp	x26, x24, [sp, #384]            ; 16-byte Folded Spill
	ld1.b	{ v0 }[2], [x3], #1
	str	x3, [sp, #272]                  ; 8-byte Folded Spill
	add	x11, x28, x19
	str	x11, [sp, #576]                 ; 8-byte Folded Spill
	add	x3, x28, x20
	str	x3, [sp, #528]                  ; 8-byte Folded Spill
	ld1.b	{ v0 }[3], [x5], #1
	str	x5, [sp, #264]                  ; 8-byte Folded Spill
	add	x14, x28, x7
	str	x14, [sp, #584]                 ; 8-byte Folded Spill
	add	x5, x28, x21
	str	x5, [sp, #376]                  ; 8-byte Folded Spill
	mov	x30, x22
	ld1.b	{ v0 }[4], [x30], #1
	add	x7, x28, x2
	add	x22, x28, x6
	ld1.b	{ v0 }[5], [x25], #1
	add	x6, x28, x0
	str	x6, [sp, #464]                  ; 8-byte Folded Spill
	add	x21, x28, x1
	ld1.b	{ v0 }[6], [x24], #1
	add	x0, x23, x17
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
	add	x5, x28, x17
	mov	x20, x26
	ld1.b	{ v0 }[7], [x20], #1
	add	x19, x23, x16
	str	x19, [sp, #360]                 ; 8-byte Folded Spill
	add	x10, x28, x16
	str	x10, [sp, #512]                 ; 8-byte Folded Spill
	mov	x28, x0
	ld1.b	{ v0 }[8], [x28], #1
	add	x17, x23, x27
	str	x17, [sp, #472]                 ; 8-byte Folded Spill
	ldr	x16, [sp, #600]                 ; 8-byte Folded Reload
	add	x10, x16, x27
	str	x10, [sp, #560]                 ; 8-byte Folded Spill
	ld1.b	{ v0 }[9], [x19], #1
	add	x1, x23, x15
	str	x1, [sp, #352]                  ; 8-byte Folded Spill
	ldr	x16, [sp, #600]                 ; 8-byte Folded Reload
	add	x10, x16, x15
	str	x10, [sp, #592]                 ; 8-byte Folded Spill
	ld1.b	{ v0 }[10], [x17], #1
	add	x0, x23, x12
	str	x0, [sp, #448]                  ; 8-byte Folded Spill
	ldr	x15, [sp, #600]                 ; 8-byte Folded Reload
	add	x12, x15, x12
	str	x12, [sp, #520]                 ; 8-byte Folded Spill
	mov	x15, x1
	ld1.b	{ v0 }[11], [x15], #1
	add	x12, x23, x13
	str	x12, [sp, #568]                 ; 8-byte Folded Spill
	ldr	x16, [sp, #600]                 ; 8-byte Folded Reload
	add	x26, x16, x13
	str	x26, [sp, #504]                 ; 8-byte Folded Spill
	mov	x16, x0
	ld1.b	{ v0 }[12], [x16], #1
	add	x13, x23, x4
	str	x13, [sp, #344]                 ; 8-byte Folded Spill
	ldr	x0, [sp, #600]                  ; 8-byte Folded Reload
	add	x27, x0, x4
	mov	x0, x12
	ld1.b	{ v0 }[13], [x0], #1
	ldr	x12, [sp, #336]                 ; 8-byte Folded Reload
	add	x2, x23, x12
	str	x2, [sp, #408]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #600]                  ; 8-byte Folded Reload
	add	x4, x1, x12
	mov	x1, x13
	ld1.b	{ v0 }[14], [x1], #1
	ld1.b	{ v0 }[15], [x2], #1
	ld1r.16b	{ v2 }, [x8]
	bic.16b	v3, v0, v2
	sub.16b	v3, v3, v20
	bif.16b	v0, v3, v2
	str	b0, [x11]
	mov	b2, v0[1]
	str	b2, [x3]
	mov	b2, v0[2]
	str	b2, [x14]
	mov	b2, v0[3]
	ldr	x12, [sp, #376]                 ; 8-byte Folded Reload
	str	b2, [x12]
	mov	b2, v0[4]
	str	x7, [sp, #496]                  ; 8-byte Folded Spill
	str	b2, [x7]
	mov	b2, v0[5]
	str	b2, [x22]
	mov	b2, v0[6]
	str	b2, [x6]
	mov	b2, v0[7]
	str	b2, [x21]
	mov	x3, x21
	mov	b2, v0[8]
	str	b2, [x5]
	mov	x11, x5
	mov	b2, v0[9]
	ldr	x6, [sp, #512]                  ; 8-byte Folded Reload
	str	b2, [x6]
	mov	b2, v0[10]
	ldr	x14, [sp, #560]                 ; 8-byte Folded Reload
	str	b2, [x14]
	mov	b2, v0[11]
	str	b2, [x10]
	mov	b2, v0[12]
	ldr	x13, [sp, #520]                 ; 8-byte Folded Reload
	str	b2, [x13]
	mov	b2, v0[13]
	str	b2, [x26]
	mov	b2, v0[14]
	str	b2, [x27]
	mov	b0, v0[15]
	ldr	x21, [sp, #232]                 ; 8-byte Folded Reload
	add	x23, x21, x9
	ldr	x21, [sp, #608]                 ; 8-byte Folded Reload
	add	x23, x21, x23, lsl #2
	str	b0, [x4]
	ld4.16b	{ v24, v25, v26, v27 }, [x23]
	ldr	x21, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b0, [x21, #1]
	ldr	x10, [sp, #280]                 ; 8-byte Folded Reload
	ld1.b	{ v0 }[1], [x10]
	ldr	x10, [sp, #272]                 ; 8-byte Folded Reload
	ld1.b	{ v0 }[2], [x10]
	ldr	x10, [sp, #264]                 ; 8-byte Folded Reload
	ld1.b	{ v0 }[3], [x10]
	ld1.b	{ v0 }[4], [x30]
	ld1.b	{ v0 }[5], [x25]
	ld1.b	{ v0 }[6], [x24]
	ld1.b	{ v0 }[7], [x20]
	ldr	b2, [x28]
	ld1.b	{ v2 }[1], [x19]
	ld1.b	{ v2 }[2], [x17]
	ld1.b	{ v2 }[3], [x15]
	ld1.b	{ v2 }[4], [x16]
	ld1.b	{ v2 }[5], [x0]
	ld1.b	{ v2 }[6], [x1]
	ld1.b	{ v2 }[7], [x2]
	ld1r.16b	{ v3 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v3
	sub.16b	v2, v2, v24
	bif.16b	v0, v2, v3
	ldr	x19, [sp, #576]                 ; 8-byte Folded Reload
	stur	b0, [x19, #1]
	mov	b2, v0[1]
	ldr	x17, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x17, #1]
	mov	b2, v0[2]
	ldr	x26, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x26, #1]
	mov	b2, v0[3]
	stur	b2, [x12, #1]
	mov	b2, v0[4]
	stur	b2, [x7, #1]
	mov	b2, v0[5]
	mov	x5, x22
	stur	b2, [x22, #1]
	mov	b2, v0[6]
	ldr	x12, [sp, #464]                 ; 8-byte Folded Reload
	stur	b2, [x12, #1]
	mov	b2, v0[7]
	str	x3, [sp, #552]                  ; 8-byte Folded Spill
	stur	b2, [x3, #1]
	mov	b2, v0[8]
	mov	x15, x11
	str	x11, [sp, #400]                 ; 8-byte Folded Spill
	stur	b2, [x11, #1]
	mov	b2, v0[9]
	stur	b2, [x6, #1]
	mov	b2, v0[10]
	mov	x7, x14
	stur	b2, [x14, #1]
	mov	b2, v0[11]
	ldr	x22, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x22, #1]
	mov	b2, v0[12]
	stur	b2, [x13, #1]
	mov	b2, v0[13]
	ldr	x10, [sp, #504]                 ; 8-byte Folded Reload
	stur	b2, [x10, #1]
	mov	b2, v0[14]
	stur	b2, [x27, #1]
	mov	x20, x27
	str	x27, [sp, #432]                 ; 8-byte Folded Spill
	mov	b0, v0[15]
	ldr	x10, [sp, #304]                 ; 8-byte Folded Reload
	add	x10, x10, x9
	ldr	x11, [sp, #608]                 ; 8-byte Folded Reload
	add	x10, x11, x10, lsl #2
	stur	b0, [x4, #1]
	ld4.16b	{ v3, v4, v5, v6 }, [x10]
	ldr	b0, [x21, #2]
	ldr	x1, [sp, #480]                  ; 8-byte Folded Reload
	add	x10, x1, #2
	ld1.b	{ v0 }[1], [x10]
	ldp	x30, x0, [sp, #360]             ; 16-byte Folded Reload
	add	x10, x0, #2
	ld1.b	{ v0 }[2], [x10]
	ldr	x11, [sp, #440]                 ; 8-byte Folded Reload
	add	x10, x11, #2
	ld1.b	{ v0 }[3], [x10]
	ldr	x2, [sp, #544]                  ; 8-byte Folded Reload
	add	x10, x2, #2
	ld1.b	{ v0 }[4], [x10]
	ldp	x23, x24, [sp, #416]            ; 16-byte Folded Reload
	add	x10, x23, #2
	ld1.b	{ v0 }[5], [x10]
	ldp	x28, x25, [sp, #384]            ; 16-byte Folded Reload
	add	x10, x25, #2
	ld1.b	{ v0 }[6], [x10]
	add	x10, x28, #2
	ld1.b	{ v0 }[7], [x10]
	ldur	b2, [x24, #2]
	add	x10, x30, #2
	ld1.b	{ v2 }[1], [x10]
	ldr	x13, [sp, #472]                 ; 8-byte Folded Reload
	add	x10, x13, #2
	ld1.b	{ v2 }[2], [x10]
	ldp	x14, x27, [sp, #344]            ; 16-byte Folded Reload
	add	x10, x27, #2
	ld1.b	{ v2 }[3], [x10]
	ldr	x10, [sp, #448]                 ; 8-byte Folded Reload
	add	x10, x10, #2
	ld1.b	{ v2 }[4], [x10]
	ldr	x10, [sp, #568]                 ; 8-byte Folded Reload
	add	x10, x10, #2
	ld1.b	{ v2 }[5], [x10]
	add	x10, x14, #2
	ld1.b	{ v2 }[6], [x10]
	ldr	x16, [sp, #408]                 ; 8-byte Folded Reload
	add	x10, x16, #2
	ld1.b	{ v2 }[7], [x10]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v7
	sub.16b	v2, v2, v3
	bif.16b	v0, v2, v7
	stur	b0, [x19, #2]
	mov	b2, v0[1]
	stur	b2, [x17, #2]
	mov	b2, v0[2]
	stur	b2, [x26, #2]
	mov	b2, v0[3]
	ldr	x19, [sp, #376]                 ; 8-byte Folded Reload
	stur	b2, [x19, #2]
	mov	b2, v0[4]
	ldp	x26, x10, [sp, #496]            ; 16-byte Folded Reload
	stur	b2, [x26, #2]
	mov	b2, v0[5]
	stur	b2, [x5, #2]
	mov	b2, v0[6]
	stur	b2, [x12, #2]
	mov	b2, v0[7]
	stur	b2, [x3, #2]
	mov	b2, v0[8]
	stur	b2, [x15, #2]
	mov	b2, v0[9]
	stur	b2, [x6, #2]
	mov	b2, v0[10]
	stur	b2, [x7, #2]
	mov	b2, v0[11]
	stur	b2, [x22, #2]
	mov	b2, v0[12]
	ldr	x3, [sp, #520]                  ; 8-byte Folded Reload
	stur	b2, [x3, #2]
	mov	b2, v0[13]
	stur	b2, [x10, #2]
	mov	b2, v0[14]
	stur	b2, [x20, #2]
	mov	b0, v0[15]
	ldr	x10, [sp, #312]                 ; 8-byte Folded Reload
	add	x9, x10, x9
	ldr	x10, [sp, #608]                 ; 8-byte Folded Reload
	add	x9, x10, x9, lsl #2
	stur	b0, [x4, #2]
	ld4.16b	{ v16, v17, v18, v19 }, [x9]
	ldr	b0, [x21, #3]
	add	x9, x1, #3
	ld1.b	{ v0 }[1], [x9]
	mov	x15, x0
	add	x9, x0, #3
	ld1.b	{ v0 }[2], [x9]
	add	x9, x11, #3
	mov	x20, x11
	ld1.b	{ v0 }[3], [x9]
	mov	x11, x2
	add	x9, x2, #3
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #3
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #3
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #3
	ld1.b	{ v0 }[7], [x9]
	mov	x17, x24
	ldur	b2, [x24, #3]
	mov	x24, x30
	add	x9, x30, #3
	ld1.b	{ v2 }[1], [x9]
	mov	x30, x13
	add	x9, x13, #3
	ld1.b	{ v2 }[2], [x9]
	mov	x0, x27
	add	x9, x27, #3
	ld1.b	{ v2 }[3], [x9]
	ldr	x2, [sp, #448]                  ; 8-byte Folded Reload
	add	x9, x2, #3
	ld1.b	{ v2 }[4], [x9]
	ldr	x6, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x6, #3
	ld1.b	{ v2 }[5], [x9]
	add	x9, x14, #3
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #3
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v7
	sub.16b	v2, v2, v16
	bif.16b	v0, v2, v7
	ldr	x16, [sp, #576]                 ; 8-byte Folded Reload
	stur	b0, [x16, #3]
	mov	b2, v0[1]
	ldr	x22, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x22, #3]
	mov	b2, v0[2]
	ldr	x14, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x14, #3]
	mov	b2, v0[3]
	mov	x7, x19
	stur	b2, [x19, #3]
	mov	b2, v0[4]
	mov	x19, x26
	stur	b2, [x26, #3]
	mov	b2, v0[5]
	str	x5, [sp, #456]                  ; 8-byte Folded Spill
	stur	b2, [x5, #3]
	mov	b2, v0[6]
	stur	b2, [x12, #3]
	mov	b2, v0[7]
	ldr	x9, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x9, #3]
	mov	b2, v0[8]
	ldr	x26, [sp, #400]                 ; 8-byte Folded Reload
	stur	b2, [x26, #3]
	mov	b2, v0[9]
	ldp	x10, x12, [sp, #504]            ; 16-byte Folded Reload
	stur	b2, [x12, #3]
	mov	b2, v0[10]
	ldr	x9, [sp, #560]                  ; 8-byte Folded Reload
	stur	b2, [x9, #3]
	mov	b2, v0[11]
	ldr	x9, [sp, #592]                  ; 8-byte Folded Reload
	stur	b2, [x9, #3]
	mov	b2, v0[12]
	mov	x13, x3
	stur	b2, [x3, #3]
	mov	b2, v0[13]
	stur	b2, [x10, #3]
	mov	b2, v0[14]
	ldr	x27, [sp, #432]                 ; 8-byte Folded Reload
	stur	b2, [x27, #3]
	mov	b0, v0[15]
	stur	b0, [x4, #3]
	mov	x3, x4
	str	x4, [sp, #336]                  ; 8-byte Folded Spill
	ldr	b0, [x21, #4]
	add	x9, x1, #4
	ld1.b	{ v0 }[1], [x9]
	add	x9, x15, #4
	ld1.b	{ v0 }[2], [x9]
	add	x9, x20, #4
	ld1.b	{ v0 }[3], [x9]
	add	x9, x11, #4
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #4
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #4
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #4
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x17, #4]
	mov	x11, x17
	add	x9, x24, #4
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #4
	ld1.b	{ v2 }[2], [x9]
	add	x9, x0, #4
	ld1.b	{ v2 }[3], [x9]
	add	x9, x2, #4
	ld1.b	{ v2 }[4], [x9]
	add	x9, x6, #4
	ld1.b	{ v2 }[5], [x9]
	ldr	x15, [sp, #344]                 ; 8-byte Folded Reload
	add	x9, x15, #4
	ld1.b	{ v2 }[6], [x9]
	ldr	x9, [sp, #408]                  ; 8-byte Folded Reload
	add	x9, x9, #4
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v0, v0, v2
	ld1r.16b	{ v2 }, [x8]
	bic.16b	v7, v0, v2
	sub.16b	v7, v7, v21
	bif.16b	v0, v7, v2
	stur	b0, [x16, #4]
	mov	b2, v0[1]
	stur	b2, [x22, #4]
	mov	b2, v0[2]
	mov	b7, v0[3]
	stur	b2, [x14, #4]
	stur	b7, [x7, #4]
	mov	b2, v0[4]
	stur	b2, [x19, #4]
	mov	b2, v0[5]
	mov	b7, v0[6]
	stur	b2, [x5, #4]
	ldr	x6, [sp, #464]                  ; 8-byte Folded Reload
	stur	b7, [x6, #4]
	mov	b2, v0[7]
	ldr	x2, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x2, #4]
	mov	b2, v0[8]
	mov	b7, v0[9]
	mov	x19, x26
	stur	b2, [x26, #4]
	mov	x4, x12
	stur	b7, [x12, #4]
	mov	b2, v0[10]
	ldr	x26, [sp, #560]                 ; 8-byte Folded Reload
	stur	b2, [x26, #4]
	mov	b2, v0[11]
	mov	b7, v0[12]
	ldr	x17, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x17, #4]
	stur	b7, [x13, #4]
	mov	b2, v0[13]
	stur	b2, [x10, #4]
	mov	b2, v0[14]
	mov	b0, v0[15]
	stur	b2, [x27, #4]
	stur	b0, [x3, #4]
	ldr	b0, [x21, #5]
	mov	x20, x21
	add	x9, x1, #5
	ld1.b	{ v0 }[1], [x9]
	ldr	x10, [sp, #368]                 ; 8-byte Folded Reload
	add	x9, x10, #5
	ld1.b	{ v0 }[2], [x9]
	ldp	x13, x14, [sp, #440]            ; 16-byte Folded Reload
	add	x9, x13, #5
	ld1.b	{ v0 }[3], [x9]
	ldr	x12, [sp, #544]                 ; 8-byte Folded Reload
	add	x9, x12, #5
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #5
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #5
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #5
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x11, #5]
	add	x9, x24, #5
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #5
	ld1.b	{ v2 }[2], [x9]
	mov	x21, x0
	add	x9, x0, #5
	ld1.b	{ v2 }[3], [x9]
	add	x9, x14, #5
	ld1.b	{ v2 }[4], [x9]
	ldr	x0, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x0, #5
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #5
	ld1.b	{ v2 }[6], [x9]
	ldr	x16, [sp, #408]                 ; 8-byte Folded Reload
	add	x9, x16, #5
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v7
	sub.16b	v2, v2, v25
	bif.16b	v0, v2, v7
	ldr	x3, [sp, #576]                  ; 8-byte Folded Reload
	stur	b0, [x3, #5]
	mov	b2, v0[1]
	stur	b2, [x22, #5]
	mov	b2, v0[2]
	ldr	x9, [sp, #584]                  ; 8-byte Folded Reload
	stur	b2, [x9, #5]
	mov	b2, v0[3]
	stur	b2, [x7, #5]
	mov	b2, v0[4]
	ldr	x5, [sp, #496]                  ; 8-byte Folded Reload
	stur	b2, [x5, #5]
	mov	b2, v0[5]
	ldr	x9, [sp, #456]                  ; 8-byte Folded Reload
	stur	b2, [x9, #5]
	mov	b2, v0[6]
	stur	b2, [x6, #5]
	mov	b2, v0[7]
	stur	b2, [x2, #5]
	mov	x27, x2
	mov	b2, v0[8]
	stur	b2, [x19, #5]
	mov	b2, v0[9]
	stur	b2, [x4, #5]
	mov	b2, v0[10]
	stur	b2, [x26, #5]
	mov	b2, v0[11]
	stur	b2, [x17, #5]
	mov	b2, v0[12]
	ldr	x17, [sp, #520]                 ; 8-byte Folded Reload
	stur	b2, [x17, #5]
	mov	b2, v0[13]
	ldr	x26, [sp, #504]                 ; 8-byte Folded Reload
	stur	b2, [x26, #5]
	mov	b2, v0[14]
	ldr	x9, [sp, #432]                  ; 8-byte Folded Reload
	stur	b2, [x9, #5]
	mov	b0, v0[15]
	ldr	x4, [sp, #336]                  ; 8-byte Folded Reload
	stur	b0, [x4, #5]
	ldr	b0, [x20, #6]
	add	x9, x1, #6
	ld1.b	{ v0 }[1], [x9]
	add	x9, x10, #6
	mov	x1, x10
	ld1.b	{ v0 }[2], [x9]
	add	x9, x13, #6
	ld1.b	{ v0 }[3], [x9]
	add	x9, x12, #6
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #6
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #6
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #6
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x11, #6]
	add	x9, x24, #6
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #6
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #6
	ld1.b	{ v2 }[3], [x9]
	add	x9, x14, #6
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #6
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #6
	mov	x0, x15
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #6
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v0, v0, v2
	ld1r.16b	{ v2 }, [x8]
	bic.16b	v7, v0, v2
	sub.16b	v7, v7, v4
	bif.16b	v0, v7, v2
	stur	b0, [x3, #6]
	mov	b2, v0[1]
	stur	b2, [x22, #6]
	mov	b2, v0[2]
	mov	b7, v0[3]
	ldr	x2, [sp, #584]                  ; 8-byte Folded Reload
	stur	b2, [x2, #6]
	stur	b7, [x7, #6]
	mov	x16, x7
	mov	b2, v0[4]
	stur	b2, [x5, #6]
	mov	b2, v0[5]
	mov	b7, v0[6]
	ldr	x13, [sp, #456]                 ; 8-byte Folded Reload
	stur	b2, [x13, #6]
	stur	b7, [x6, #6]
	mov	b2, v0[7]
	stur	b2, [x27, #6]
	mov	b2, v0[8]
	mov	b7, v0[9]
	stur	b2, [x19, #6]
	ldr	x5, [sp, #512]                  ; 8-byte Folded Reload
	stur	b7, [x5, #6]
	mov	b2, v0[10]
	ldr	x7, [sp, #560]                  ; 8-byte Folded Reload
	stur	b2, [x7, #6]
	mov	b2, v0[11]
	mov	b7, v0[12]
	ldr	x20, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x20, #6]
	stur	b7, [x17, #6]
	mov	b2, v0[13]
	stur	b2, [x26, #6]
	mov	b2, v0[14]
	mov	b0, v0[15]
	ldp	x27, x19, [sp, #432]            ; 16-byte Folded Reload
	stur	b2, [x27, #6]
	stur	b0, [x4, #6]
	ldr	x10, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b0, [x10, #7]
	ldr	x3, [sp, #480]                  ; 8-byte Folded Reload
	add	x9, x3, #7
	ld1.b	{ v0 }[1], [x9]
	mov	x12, x1
	add	x9, x1, #7
	ld1.b	{ v0 }[2], [x9]
	add	x9, x19, #7
	ld1.b	{ v0 }[3], [x9]
	ldr	x22, [sp, #544]                 ; 8-byte Folded Reload
	add	x9, x22, #7
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #7
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #7
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #7
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x11, #7]
	add	x9, x24, #7
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #7
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #7
	ld1.b	{ v2 }[3], [x9]
	add	x9, x14, #7
	ld1.b	{ v2 }[4], [x9]
	ldr	x15, [sp, #568]                 ; 8-byte Folded Reload
	add	x9, x15, #7
	ld1.b	{ v2 }[5], [x9]
	add	x9, x0, #7
	ld1.b	{ v2 }[6], [x9]
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	add	x9, x1, #7
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v7
	sub.16b	v2, v2, v17
	bif.16b	v0, v2, v7
	ldr	x6, [sp, #576]                  ; 8-byte Folded Reload
	stur	b0, [x6, #7]
	mov	b2, v0[1]
	ldr	x9, [sp, #528]                  ; 8-byte Folded Reload
	stur	b2, [x9, #7]
	mov	b2, v0[2]
	stur	b2, [x2, #7]
	mov	b2, v0[3]
	stur	b2, [x16, #7]
	mov	b2, v0[4]
	ldr	x16, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x16, #7]
	mov	b2, v0[5]
	stur	b2, [x13, #7]
	mov	b2, v0[6]
	ldr	x13, [sp, #464]                 ; 8-byte Folded Reload
	stur	b2, [x13, #7]
	mov	b2, v0[7]
	ldr	x9, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x9, #7]
	mov	b2, v0[8]
	ldr	x9, [sp, #400]                  ; 8-byte Folded Reload
	stur	b2, [x9, #7]
	mov	b2, v0[9]
	stur	b2, [x5, #7]
	mov	b2, v0[10]
	stur	b2, [x7, #7]
	mov	b2, v0[11]
	stur	b2, [x20, #7]
	mov	b2, v0[12]
	stur	b2, [x17, #7]
	mov	b2, v0[13]
	stur	b2, [x26, #7]
	mov	x30, x26
	mov	b2, v0[14]
	stur	b2, [x27, #7]
	mov	b0, v0[15]
	stur	b0, [x4, #7]
	ldr	b0, [x10, #8]
	add	x9, x3, #8
	ld1.b	{ v0 }[1], [x9]
	add	x9, x12, #8
	mov	x10, x12
	ld1.b	{ v0 }[2], [x9]
	add	x9, x19, #8
	ld1.b	{ v0 }[3], [x9]
	add	x9, x22, #8
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #8
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #8
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #8
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x11, #8]
	add	x9, x24, #8
	ld1.b	{ v2 }[1], [x9]
	ldr	x9, [sp, #472]                  ; 8-byte Folded Reload
	add	x9, x9, #8
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #8
	ld1.b	{ v2 }[3], [x9]
	mov	x12, x14
	add	x9, x14, #8
	ld1.b	{ v2 }[4], [x9]
	mov	x17, x15
	add	x9, x15, #8
	ld1.b	{ v2 }[5], [x9]
	add	x9, x0, #8
	ld1.b	{ v2 }[6], [x9]
	mov	x2, x1
	add	x9, x1, #8
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v0, v0, v2
	ld1r.16b	{ v2 }, [x8]
	bic.16b	v7, v0, v2
	sub.16b	v7, v7, v22
	bif.16b	v0, v7, v2
	stur	b0, [x6, #8]
	mov	b2, v0[1]
	ldr	x20, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x20, #8]
	mov	b2, v0[2]
	mov	b7, v0[3]
	ldr	x15, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x15, #8]
	ldr	x14, [sp, #376]                 ; 8-byte Folded Reload
	stur	b7, [x14, #8]
	mov	b2, v0[4]
	stur	b2, [x16, #8]
	mov	b2, v0[5]
	mov	b7, v0[6]
	ldr	x11, [sp, #456]                 ; 8-byte Folded Reload
	stur	b2, [x11, #8]
	mov	x5, x13
	stur	b7, [x13, #8]
	mov	b2, v0[7]
	ldr	x6, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x6, #8]
	mov	b2, v0[8]
	mov	b7, v0[9]
	ldr	x7, [sp, #400]                  ; 8-byte Folded Reload
	stur	b2, [x7, #8]
	ldr	x26, [sp, #512]                 ; 8-byte Folded Reload
	stur	b7, [x26, #8]
	mov	b2, v0[10]
	ldr	x3, [sp, #560]                  ; 8-byte Folded Reload
	stur	b2, [x3, #8]
	mov	b2, v0[11]
	mov	b7, v0[12]
	ldr	x22, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x22, #8]
	ldr	x9, [sp, #520]                  ; 8-byte Folded Reload
	stur	b7, [x9, #8]
	mov	b2, v0[13]
	stur	b2, [x30, #8]
	mov	b2, v0[14]
	mov	b0, v0[15]
	stur	b2, [x27, #8]
	stur	b0, [x4, #8]
	ldr	x13, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b0, [x13, #9]
	ldp	x30, x1, [sp, #472]             ; 16-byte Folded Reload
	add	x9, x1, #9
	ld1.b	{ v0 }[1], [x9]
	add	x9, x10, #9
	ld1.b	{ v0 }[2], [x9]
	add	x9, x19, #9
	ld1.b	{ v0 }[3], [x9]
	ldr	x9, [sp, #544]                  ; 8-byte Folded Reload
	add	x9, x9, #9
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #9
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #9
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #9
	ld1.b	{ v0 }[7], [x9]
	ldr	x4, [sp, #424]                  ; 8-byte Folded Reload
	ldur	b2, [x4, #9]
	add	x9, x24, #9
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #9
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #9
	ld1.b	{ v2 }[3], [x9]
	add	x9, x12, #9
	ld1.b	{ v2 }[4], [x9]
	add	x9, x17, #9
	ld1.b	{ v2 }[5], [x9]
	add	x9, x0, #9
	mov	x28, x0
	ld1.b	{ v2 }[6], [x9]
	add	x9, x2, #9
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v7
	sub.16b	v2, v2, v26
	bif.16b	v0, v2, v7
	ldr	x17, [sp, #576]                 ; 8-byte Folded Reload
	stur	b0, [x17, #9]
	mov	b2, v0[1]
	stur	b2, [x20, #9]
	mov	b2, v0[2]
	stur	b2, [x15, #9]
	mov	b2, v0[3]
	stur	b2, [x14, #9]
	mov	x24, x14
	mov	b2, v0[4]
	stur	b2, [x16, #9]
	mov	b2, v0[5]
	stur	b2, [x11, #9]
	mov	b2, v0[6]
	stur	b2, [x5, #9]
	mov	b2, v0[7]
	stur	b2, [x6, #9]
	mov	b2, v0[8]
	stur	b2, [x7, #9]
	mov	x6, x7
	mov	b2, v0[9]
	stur	b2, [x26, #9]
	mov	b2, v0[10]
	stur	b2, [x3, #9]
	mov	x7, x3
	mov	b2, v0[11]
	stur	b2, [x22, #9]
	mov	b2, v0[12]
	ldr	x3, [sp, #520]                  ; 8-byte Folded Reload
	stur	b2, [x3, #9]
	mov	b2, v0[13]
	ldr	x5, [sp, #504]                  ; 8-byte Folded Reload
	stur	b2, [x5, #9]
	mov	b2, v0[14]
	stur	b2, [x27, #9]
	mov	b0, v0[15]
	ldr	x22, [sp, #336]                 ; 8-byte Folded Reload
	stur	b0, [x22, #9]
	ldr	b0, [x13, #10]
	add	x9, x1, #10
	ld1.b	{ v0 }[1], [x9]
	add	x9, x10, #10
	ld1.b	{ v0 }[2], [x9]
	add	x9, x19, #10
	mov	x23, x19
	ld1.b	{ v0 }[3], [x9]
	ldr	x9, [sp, #544]                  ; 8-byte Folded Reload
	add	x9, x9, #10
	ld1.b	{ v0 }[4], [x9]
	ldr	x9, [sp, #416]                  ; 8-byte Folded Reload
	add	x9, x9, #10
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #10
	ld1.b	{ v0 }[6], [x9]
	ldr	x12, [sp, #384]                 ; 8-byte Folded Reload
	add	x9, x12, #10
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x4, #10]
	ldr	x14, [sp, #360]                 ; 8-byte Folded Reload
	add	x9, x14, #10
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #10
	mov	x19, x30
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #10
	ld1.b	{ v2 }[3], [x9]
	ldr	x1, [sp, #448]                  ; 8-byte Folded Reload
	add	x9, x1, #10
	ld1.b	{ v2 }[4], [x9]
	ldr	x0, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x0, #10
	ld1.b	{ v2 }[5], [x9]
	mov	x15, x28
	add	x9, x28, #10
	ld1.b	{ v2 }[6], [x9]
	mov	x16, x2
	add	x9, x2, #10
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v0, v0, v2
	ld1r.16b	{ v2 }, [x8]
	bic.16b	v7, v0, v2
	sub.16b	v7, v7, v5
	bif.16b	v0, v7, v2
	mov	x27, x17
	stur	b0, [x17, #10]
	mov	b2, v0[1]
	stur	b2, [x20, #10]
	mov	b2, v0[2]
	mov	b7, v0[3]
	ldr	x2, [sp, #584]                  ; 8-byte Folded Reload
	stur	b2, [x2, #10]
	mov	x11, x24
	stur	b7, [x24, #10]
	mov	b2, v0[4]
	ldr	x24, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x24, #10]
	mov	b2, v0[5]
	mov	b7, v0[6]
	ldp	x13, x25, [sp, #456]            ; 16-byte Folded Reload
	stur	b2, [x13, #10]
	stur	b7, [x25, #10]
	mov	b2, v0[7]
	ldr	x28, [sp, #552]                 ; 8-byte Folded Reload
	stur	b2, [x28, #10]
	mov	b2, v0[8]
	mov	b7, v0[9]
	mov	x30, x6
	stur	b2, [x6, #10]
	stur	b7, [x26, #10]
	mov	b2, v0[10]
	stur	b2, [x7, #10]
	mov	b2, v0[11]
	mov	b7, v0[12]
	ldr	x4, [sp, #592]                  ; 8-byte Folded Reload
	stur	b2, [x4, #10]
	stur	b7, [x3, #10]
	mov	x17, x3
	mov	b2, v0[13]
	mov	x3, x5
	stur	b2, [x5, #10]
	mov	b2, v0[14]
	mov	b0, v0[15]
	ldr	x6, [sp, #432]                  ; 8-byte Folded Reload
	stur	b2, [x6, #10]
	stur	b0, [x22, #10]
	ldr	x9, [sp, #536]                  ; 8-byte Folded Reload
	ldr	b0, [x9, #11]
	ldr	x10, [sp, #480]                 ; 8-byte Folded Reload
	add	x9, x10, #11
	ld1.b	{ v0 }[1], [x9]
	ldr	x20, [sp, #368]                 ; 8-byte Folded Reload
	add	x9, x20, #11
	ld1.b	{ v0 }[2], [x9]
	add	x9, x23, #11
	ld1.b	{ v0 }[3], [x9]
	ldr	x21, [sp, #544]                 ; 8-byte Folded Reload
	add	x9, x21, #11
	ld1.b	{ v0 }[4], [x9]
	ldr	x23, [sp, #416]                 ; 8-byte Folded Reload
	add	x9, x23, #11
	ld1.b	{ v0 }[5], [x9]
	ldr	x9, [sp, #392]                  ; 8-byte Folded Reload
	add	x9, x9, #11
	ld1.b	{ v0 }[6], [x9]
	add	x9, x12, #11
	ld1.b	{ v0 }[7], [x9]
	ldr	x9, [sp, #424]                  ; 8-byte Folded Reload
	ldur	b2, [x9, #11]
	add	x9, x14, #11
	ld1.b	{ v2 }[1], [x9]
	add	x9, x19, #11
	mov	x14, x19
	ld1.b	{ v2 }[2], [x9]
	ldr	x9, [sp, #352]                  ; 8-byte Folded Reload
	add	x9, x9, #11
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #11
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #11
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #11
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #11
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v7
	sub.16b	v2, v2, v18
	bif.16b	v0, v2, v7
	stur	b0, [x27, #11]
	mov	b2, v0[1]
	ldr	x12, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x12, #11]
	mov	b2, v0[2]
	stur	b2, [x2, #11]
	mov	x27, x2
	mov	b2, v0[3]
	stur	b2, [x11, #11]
	mov	x2, x11
	mov	b2, v0[4]
	stur	b2, [x24, #11]
	mov	b2, v0[5]
	stur	b2, [x13, #11]
	mov	b2, v0[6]
	stur	b2, [x25, #11]
	mov	x13, x25
	mov	b2, v0[7]
	stur	b2, [x28, #11]
	mov	b2, v0[8]
	stur	b2, [x30, #11]
	mov	b2, v0[9]
	mov	x5, x26
	stur	b2, [x26, #11]
	mov	b2, v0[10]
	stur	b2, [x7, #11]
	mov	b2, v0[11]
	stur	b2, [x4, #11]
	mov	b2, v0[12]
	stur	b2, [x17, #11]
	mov	b2, v0[13]
	mov	x26, x3
	stur	b2, [x3, #11]
	mov	b2, v0[14]
	stur	b2, [x6, #11]
	mov	b0, v0[15]
	stur	b0, [x22, #11]
	ldr	x30, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b0, [x30, #12]
	add	x9, x10, #12
	ld1.b	{ v0 }[1], [x9]
	add	x9, x20, #12
	ld1.b	{ v0 }[2], [x9]
	ldr	x19, [sp, #440]                 ; 8-byte Folded Reload
	add	x9, x19, #12
	ld1.b	{ v0 }[3], [x9]
	add	x9, x21, #12
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #12
	ld1.b	{ v0 }[5], [x9]
	ldp	x28, x25, [sp, #384]            ; 16-byte Folded Reload
	add	x9, x25, #12
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #12
	ld1.b	{ v0 }[7], [x9]
	ldr	x11, [sp, #424]                 ; 8-byte Folded Reload
	ldur	b2, [x11, #12]
	ldp	x10, x24, [sp, #352]            ; 16-byte Folded Reload
	add	x9, x24, #12
	ld1.b	{ v2 }[1], [x9]
	add	x9, x14, #12
	ld1.b	{ v2 }[2], [x9]
	add	x9, x10, #12
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #12
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #12
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #12
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #12
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v0, v0, v2
	ld1r.16b	{ v2 }, [x8]
	bic.16b	v7, v0, v2
	sub.16b	v7, v7, v23
	bif.16b	v0, v7, v2
	ldr	x3, [sp, #576]                  ; 8-byte Folded Reload
	stur	b0, [x3, #12]
	mov	b2, v0[1]
	stur	b2, [x12, #12]
	mov	b2, v0[2]
	mov	b7, v0[3]
	stur	b2, [x27, #12]
	mov	x27, x2
	stur	b7, [x2, #12]
	mov	b2, v0[4]
	ldr	x14, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x14, #12]
	mov	b2, v0[5]
	mov	b7, v0[6]
	ldr	x15, [sp, #456]                 ; 8-byte Folded Reload
	stur	b2, [x15, #12]
	stur	b7, [x13, #12]
	mov	b2, v0[7]
	ldr	x2, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x2, #12]
	mov	b2, v0[8]
	mov	b7, v0[9]
	ldr	x12, [sp, #400]                 ; 8-byte Folded Reload
	stur	b2, [x12, #12]
	stur	b7, [x5, #12]
	mov	b2, v0[10]
	stur	b2, [x7, #12]
	mov	b2, v0[11]
	mov	b7, v0[12]
	stur	b2, [x4, #12]
	stur	b7, [x17, #12]
	mov	b2, v0[13]
	stur	b2, [x26, #12]
	mov	b2, v0[14]
	mov	b0, v0[15]
	stur	b2, [x6, #12]
	mov	x5, x6
	stur	b0, [x22, #12]
	ldr	b0, [x30, #13]
	ldp	x30, x17, [sp, #472]            ; 16-byte Folded Reload
	add	x9, x17, #13
	ld1.b	{ v0 }[1], [x9]
	add	x9, x20, #13
	ld1.b	{ v0 }[2], [x9]
	add	x9, x19, #13
	ld1.b	{ v0 }[3], [x9]
	add	x9, x21, #13
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #13
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #13
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #13
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x11, #13]
	add	x9, x24, #13
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #13
	ld1.b	{ v2 }[2], [x9]
	mov	x6, x10
	add	x9, x10, #13
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #13
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #13
	ld1.b	{ v2 }[5], [x9]
	ldr	x10, [sp, #344]                 ; 8-byte Folded Reload
	add	x9, x10, #13
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #13
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v0, v0, v2
	bic.16b	v2, v0, v7
	sub.16b	v2, v2, v27
	bif.16b	v0, v2, v7
	stur	b0, [x3, #13]
	mov	b2, v0[1]
	ldr	x3, [sp, #528]                  ; 8-byte Folded Reload
	stur	b2, [x3, #13]
	mov	b2, v0[2]
	ldr	x26, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x26, #13]
	mov	b2, v0[3]
	stur	b2, [x27, #13]
	mov	b2, v0[4]
	stur	b2, [x14, #13]
	mov	b2, v0[5]
	stur	b2, [x15, #13]
	mov	b2, v0[6]
	stur	b2, [x13, #13]
	mov	b2, v0[7]
	stur	b2, [x2, #13]
	mov	x13, x2
	mov	b2, v0[8]
	stur	b2, [x12, #13]
	mov	x14, x12
	mov	b2, v0[9]
	ldr	x9, [sp, #512]                  ; 8-byte Folded Reload
	stur	b2, [x9, #13]
	mov	b2, v0[10]
	ldr	x27, [sp, #560]                 ; 8-byte Folded Reload
	stur	b2, [x27, #13]
	mov	b2, v0[11]
	stur	b2, [x4, #13]
	mov	b2, v0[12]
	ldr	x2, [sp, #520]                  ; 8-byte Folded Reload
	stur	b2, [x2, #13]
	mov	b2, v0[13]
	ldr	x4, [sp, #504]                  ; 8-byte Folded Reload
	stur	b2, [x4, #13]
	mov	b2, v0[14]
	stur	b2, [x5, #13]
	mov	b0, v0[15]
	stur	b0, [x22, #13]
	ldr	x12, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b0, [x12, #14]
	add	x9, x17, #14
	ld1.b	{ v0 }[1], [x9]
	add	x9, x20, #14
	ld1.b	{ v0 }[2], [x9]
	add	x9, x19, #14
	ld1.b	{ v0 }[3], [x9]
	add	x9, x21, #14
	ld1.b	{ v0 }[4], [x9]
	add	x9, x23, #14
	ld1.b	{ v0 }[5], [x9]
	add	x9, x25, #14
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #14
	ld1.b	{ v0 }[7], [x9]
	ldur	b2, [x11, #14]
	mov	x25, x11
	add	x9, x24, #14
	mov	x22, x24
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #14
	ld1.b	{ v2 }[2], [x9]
	add	x9, x6, #14
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #14
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #14
	ld1.b	{ v2 }[5], [x9]
	add	x9, x10, #14
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #14
	mov	x28, x16
	ld1.b	{ v2 }[7], [x9]
	ldr	b7, [x12, #15]
	add	x9, x17, #15
	zip1.2d	v0, v0, v2
	ld1r.16b	{ v2 }, [x8]
	bic.16b	v20, v0, v2
	sub.16b	v3, v20, v6
	bif.16b	v0, v3, v2
	ldr	x30, [sp, #576]                 ; 8-byte Folded Reload
	stur	b0, [x30, #14]
	mov	b2, v0[1]
	mov	b3, v0[2]
	stur	b2, [x3, #14]
	mov	x17, x26
	stur	b3, [x26, #14]
	mov	b2, v0[3]
	ldr	x26, [sp, #376]                 ; 8-byte Folded Reload
	stur	b2, [x26, #14]
	mov	b2, v0[4]
	mov	b3, v0[5]
	ldr	x24, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x24, #14]
	stur	b3, [x15, #14]
	mov	b2, v0[6]
	ldr	x11, [sp, #464]                 ; 8-byte Folded Reload
	stur	b2, [x11, #14]
	mov	b2, v0[7]
	mov	b3, v0[8]
	stur	b2, [x13, #14]
	stur	b3, [x14, #14]
	mov	b2, v0[9]
	ldr	x16, [sp, #512]                 ; 8-byte Folded Reload
	stur	b2, [x16, #14]
	mov	b2, v0[10]
	mov	b3, v0[11]
	stur	b2, [x27, #14]
	ldr	x23, [sp, #592]                 ; 8-byte Folded Reload
	stur	b3, [x23, #14]
	mov	b2, v0[12]
	stur	b2, [x2, #14]
	mov	b2, v0[13]
	mov	b3, v0[14]
	stur	b2, [x4, #14]
	stur	b3, [x5, #14]
	mov	b0, v0[15]
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	stur	b0, [x0, #14]
	ld1.b	{ v7 }[1], [x9]
	add	x9, x20, #15
	ld1.b	{ v7 }[2], [x9]
	add	x9, x19, #15
	ld1.b	{ v7 }[3], [x9]
	add	x9, x21, #15
	ld1.b	{ v7 }[4], [x9]
	ldr	x9, [sp, #416]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v7 }[5], [x9]
	ldr	x9, [sp, #392]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v7 }[6], [x9]
	ldr	x9, [sp, #384]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v7 }[7], [x9]
	ldur	b0, [x25, #15]
	add	x9, x22, #15
	ld1.b	{ v0 }[1], [x9]
	ldr	x9, [sp, #472]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v0 }[2], [x9]
	add	x9, x6, #15
	ld1.b	{ v0 }[3], [x9]
	add	x9, x1, #15
	ld1.b	{ v0 }[4], [x9]
	ldr	x9, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v0 }[5], [x9]
	add	x9, x10, #15
	ld1.b	{ v0 }[6], [x9]
	add	x9, x28, #15
	ld1.b	{ v0 }[7], [x9]
	ldr	x9, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x10, [sp, #224]                 ; 8-byte Folded Reload
	ld1r.16b	{ v2 }, [x8]
	zip1.2d	v0, v7, v0
	bic.16b	v3, v0, v2
	sub.16b	v3, v3, v19
	bif.16b	v0, v3, v2
	stur	b0, [x30, #15]
	ldr	x19, [sp, #296]                 ; 8-byte Folded Reload
	mov	b2, v0[1]
	stur	b2, [x3, #15]
	mov	b2, v0[2]
	stur	b2, [x17, #15]
	mov	b2, v0[3]
	stur	b2, [x26, #15]
	mov	b2, v0[4]
	stur	b2, [x24, #15]
	mov	b2, v0[5]
	stur	b2, [x15, #15]
	mov	b2, v0[6]
	stur	b2, [x11, #15]
	mov	b2, v0[7]
	stur	b2, [x13, #15]
	mov	b2, v0[8]
	stur	b2, [x14, #15]
	mov	b2, v0[9]
	stur	b2, [x16, #15]
	mov	b2, v0[10]
	stur	b2, [x27, #15]
	mov	b2, v0[11]
	stur	b2, [x23, #15]
	mov	b2, v0[12]
	stur	b2, [x2, #15]
	mov	b2, v0[13]
	stur	b2, [x4, #15]
	mov	b2, v0[14]
	stur	b2, [x5, #15]
	mov	b0, v0[15]
	stur	b0, [x0, #15]
	add	x9, x9, #16
	cmp	x9, x10
	b.ne	LBB18_41
; %bb.42:                               ;   in Loop: Header=BB18_3 Depth=1
	ldp	x6, x5, [sp, #80]               ; 16-byte Folded Reload
	cmp	x5, x10
	ldp	x22, x20, [sp, #64]             ; 16-byte Folded Reload
	ldr	x25, [sp, #288]                 ; 8-byte Folded Reload
	ldr	x27, [sp, #232]                 ; 8-byte Folded Reload
	ldr	x23, [sp, #56]                  ; 8-byte Folded Reload
	ldr	x26, [sp, #600]                 ; 8-byte Folded Reload
	ldp	x24, x21, [sp, #304]            ; 16-byte Folded Reload
	b.eq	LBB18_2
; %bb.43:                               ;   in Loop: Header=BB18_3 Depth=1
	tbnz	w5, #3, LBB18_37
; %bb.44:                               ;   in Loop: Header=BB18_3 Depth=1
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	add	x3, x9, x10
	ldp	x20, x6, [sp, #72]              ; 16-byte Folded Reload
	ldp	x23, x22, [sp, #56]             ; 16-byte Folded Reload
	b	LBB18_10
LBB18_45:
	add	sp, sp, #624
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            ; 16-byte Folded Reload
	ret
	.loh AdrpLdr	Lloh96, Lloh97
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
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
lCPI20_0:
	.byte	4                               ; 0x4
	.byte	5                               ; 0x5
	.byte	20                              ; 0x14
	.byte	21                              ; 0x15
	.byte	36                              ; 0x24
	.byte	37                              ; 0x25
	.byte	52                              ; 0x34
	.byte	53                              ; 0x35
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.byte	255                             ; 0xff
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_: ; @_ZNK12_GLOBAL__N_19StagePlan9TransformILb0ELb0EEEvPKhPhS3_mmmPKS0_S4_
	.cfi_startproc
; %bb.0:
	stp	d15, d14, [sp, #-160]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	sub	sp, sp, #624
	.cfi_def_cfa_offset 784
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	str	x3, [sp, #608]                  ; 8-byte Folded Spill
	cmp	x5, x6
	b.hs	LBB20_45
; %bb.1:
	mov	x19, x5
	mov	x20, x4
	mov	x26, x2
	mov	x25, x1
	mov	x8, x0
	ldrb	w9, [x8, #48]!
	dup.16b	v28, w9
	ldp	x10, x9, [x0, #32]
	add	x9, x9, x5
	udiv	x11, x9, x4
	msub	x21, x11, x4, x9
	add	x9, x10, x5
	udiv	x10, x9, x4
	msub	x24, x10, x4, x9
	ldp	x10, x9, [x0, #16]
	add	x9, x9, x5
	udiv	x11, x9, x4
	msub	x27, x11, x4, x9
	add	x9, x10, x5
	udiv	x10, x9, x4
	msub	x9, x10, x4, x9
	str	x9, [sp, #488]                  ; 8-byte Folded Spill
	mvn.16b	v29, v28
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	add	x22, x9, #1
	add	x23, x9, #2
	add	x10, x9, #3
	add	x9, x0, #49
	stp	x9, x10, [sp, #96]              ; 16-byte Folded Spill
	add	x10, x2, #7
	add	x9, x1, #7
	stp	x9, x10, [sp, #112]             ; 16-byte Folded Spill
Lloh98:
	adrp	x9, lCPI20_0@PAGE
Lloh99:
	ldr	q30, [x9, lCPI20_0@PAGEOFF]
	str	x2, [sp, #600]                  ; 8-byte Folded Spill
	stp	x4, x6, [sp, #72]               ; 16-byte Folded Spill
	stp	q29, q28, [sp, #16]             ; 32-byte Folded Spill
	stp	x23, x22, [sp, #56]             ; 16-byte Folded Spill
	str	q30, [sp, #240]                 ; 16-byte Folded Spill
	str	x1, [sp, #288]                  ; 8-byte Folded Spill
	b	LBB20_3
LBB20_2:                                ;   in Loop: Header=BB20_3 Depth=1
	ldr	x10, [sp, #320]                 ; 8-byte Folded Reload
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x9, x9, x10
	cmp	x9, x20
	csel	x9, xzr, x9, eq
	str	x9, [sp, #488]                  ; 8-byte Folded Spill
	add	x9, x27, x10
	cmp	x9, x20
	csel	x27, xzr, x9, eq
	add	x9, x24, x10
	cmp	x9, x20
	csel	x24, xzr, x9, eq
	add	x9, x21, x10
	cmp	x9, x20
	csel	x21, xzr, x9, eq
	add	x19, x10, x19
	cmp	x19, x6
	b.hs	LBB20_45
LBB20_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_6 Depth 2
                                        ;     Child Loop BB20_41 Depth 2
                                        ;     Child Loop BB20_38 Depth 2
                                        ;     Child Loop BB20_11 Depth 2
	sub	x9, x6, x19
	ldr	x10, [sp, #488]                 ; 8-byte Folded Reload
	sub	x10, x20, x10
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x20, x27
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x20, x24
	cmp	x10, x9
	csel	x9, x10, x9, lo
	sub	x10, x20, x21
	cmp	x10, x9
	csel	x17, x10, x9, lo
	cmp	x17, #4
	b.hs	LBB20_5
; %bb.4:                                ;   in Loop: Header=BB20_3 Depth=1
	str	xzr, [sp, #616]                 ; 8-byte Folded Spill
	b	LBB20_7
LBB20_5:                                ;   in Loop: Header=BB20_3 Depth=1
	mov	x13, #0                         ; =0x0
	ldr	x15, [sp, #608]                 ; 8-byte Folded Reload
	add	x9, x15, x21, lsl #2
	add	x10, x15, x24, lsl #2
	add	x11, x15, x27, lsl #2
	lsl	x14, x19, #4
	add	x12, x25, x14
	add	x14, x26, x14
	ldr	x16, [sp, #488]                 ; 8-byte Folded Reload
	add	x15, x15, x16, lsl #2
LBB20_6:                                ;   Parent Loop BB20_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ld4.16b	{ v0, v1, v2, v3 }, [x12], #64
	ldr	q4, [x15], #16
	orr.16b	v5, v0, v28
	add.16b	v4, v5, v4
	and.16b	v5, v0, v28
	and.16b	v4, v4, v29
	orr.16b	v4, v4, v5
	ldr	q16, [x11], #16
	orr.16b	v17, v1, v28
	add.16b	v16, v17, v16
	and.16b	v17, v1, v28
	and.16b	v16, v16, v29
	orr.16b	v5, v16, v17
	ldr	q16, [x10], #16
	orr.16b	v17, v2, v28
	add.16b	v16, v17, v16
	and.16b	v17, v2, v28
	and.16b	v16, v16, v29
	orr.16b	v6, v16, v17
	ldr	q16, [x9], #16
	orr.16b	v17, v3, v28
	add.16b	v16, v17, v16
	and.16b	v0, v3, v28
	and.16b	v1, v16, v29
	orr.16b	v7, v1, v0
	st4.16b	{ v4, v5, v6, v7 }, [x14], #64
	add	x0, x13, #4
	add	x16, x13, #8
	str	x0, [sp, #616]                  ; 8-byte Folded Spill
	mov	x13, x0
	cmp	x16, x17
	b.ls	LBB20_6
LBB20_7:                                ;   in Loop: Header=BB20_3 Depth=1
	str	x17, [sp, #320]                 ; 8-byte Folded Spill
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	subs	x5, x17, x9
	b.ls	LBB20_2
; %bb.8:                                ;   in Loop: Header=BB20_3 Depth=1
	cmp	x5, #7
	b.hi	LBB20_12
LBB20_9:                                ;   in Loop: Header=BB20_3 Depth=1
	ldr	x3, [sp, #616]                  ; 8-byte Folded Reload
LBB20_10:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x10, x3, x19
	lsl	x11, x10, #4
	ldr	x9, [sp, #120]                  ; 8-byte Folded Reload
	add	x10, x9, x11
	ldr	x9, [sp, #112]                  ; 8-byte Folded Reload
	add	x11, x9, x11
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x15, x3, x9
	add	x12, x3, x21
	lsl	x12, x12, #2
	ldr	x9, [sp, #320]                  ; 8-byte Folded Reload
	sub	x13, x9, x3
	add	x14, x3, x24
	lsl	x14, x14, #2
	add	x16, x3, x27
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	mov	w17, #3                         ; =0x3
	orr	x15, x17, x15, lsl #2
	orr	x16, x17, x16, lsl #2
LBB20_11:                               ;   Parent Loop BB20_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x17, x9, x15
	ldurb	w0, [x17, #-3]
	ldurb	w1, [x11, #-7]
	ldrb	w2, [x8]
	orr	w3, w2, w1
	and	w1, w2, w1
	add	w0, w3, w0
	bic	w0, w0, w2
	orr	w0, w0, w1
	sturb	w0, [x10, #-7]
	add	x0, x9, x16
	ldurb	w1, [x0, #-3]
	ldurb	w2, [x11, #-6]
	ldrb	w3, [x8]
	orr	w4, w3, w2
	and	w2, w3, w2
	add	w1, w4, w1
	bic	w1, w1, w3
	orr	w1, w1, w2
	sturb	w1, [x10, #-6]
	add	x1, x9, x14
	ldrb	w2, [x1]
	ldurb	w3, [x11, #-5]
	ldrb	w4, [x8]
	orr	w5, w4, w3
	and	w3, w4, w3
	add	w2, w5, w2
	bic	w2, w2, w4
	orr	w2, w2, w3
	sturb	w2, [x10, #-5]
	add	x2, x9, x12
	ldrb	w3, [x2]
	ldurb	w4, [x11, #-4]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	sturb	w3, [x10, #-4]
	ldurb	w3, [x17, #-2]
	ldurb	w4, [x11, #-3]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	sturb	w3, [x10, #-3]
	ldurb	w3, [x0, #-2]
	ldurb	w4, [x11, #-2]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	sturb	w3, [x10, #-2]
	ldrb	w3, [x1, #1]
	ldurb	w4, [x11, #-1]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	sturb	w3, [x10, #-1]
	ldrb	w3, [x2, #1]
	ldrb	w4, [x11]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	strb	w3, [x10]
	ldurb	w3, [x17, #-1]
	ldrb	w4, [x11, #1]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	strb	w3, [x10, #1]
	ldurb	w3, [x0, #-1]
	ldrb	w4, [x11, #2]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	strb	w3, [x10, #2]
	ldrb	w3, [x1, #2]
	ldrb	w4, [x11, #3]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	strb	w3, [x10, #3]
	ldrb	w3, [x2, #2]
	ldrb	w4, [x11, #4]
	ldrb	w5, [x8]
	orr	w7, w5, w4
	and	w4, w5, w4
	add	w3, w7, w3
	bic	w3, w3, w5
	orr	w3, w3, w4
	strb	w3, [x10, #4]
	ldrb	w17, [x17]
	ldrb	w3, [x11, #5]
	ldrb	w4, [x8]
	orr	w5, w4, w3
	and	w3, w4, w3
	add	w17, w5, w17
	bic	w17, w17, w4
	orr	w17, w17, w3
	strb	w17, [x10, #5]
	ldrb	w17, [x0]
	ldrb	w0, [x11, #6]
	ldrb	w3, [x8]
	orr	w4, w3, w0
	and	w0, w3, w0
	add	w17, w4, w17
	bic	w17, w17, w3
	orr	w17, w17, w0
	strb	w17, [x10, #6]
	ldrb	w17, [x1, #3]
	ldrb	w0, [x11, #7]
	ldrb	w1, [x8]
	orr	w3, w1, w0
	and	w0, w1, w0
	add	w17, w3, w17
	bic	w17, w17, w1
	orr	w17, w17, w0
	strb	w17, [x10, #7]
	ldrb	w17, [x2, #3]
	ldrb	w0, [x11, #8]
	ldrb	w1, [x8]
	orr	w2, w1, w0
	and	w0, w1, w0
	add	w17, w2, w17
	bic	w17, w17, w1
	orr	w17, w17, w0
	strb	w17, [x10, #8]
	add	x10, x10, #16
	add	x11, x11, #16
	add	x9, x9, #4
	subs	x13, x13, #1
	b.ne	LBB20_11
	b	LBB20_2
LBB20_12:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	mvn	x9, x11
	ldr	x10, [sp, #320]                 ; 8-byte Folded Reload
	add	x9, x10, x9
	lsl	x10, x9, #2
	add	x11, x21, x11
	lsl	x13, x11, #2
	ldr	x15, [sp, #104]                 ; 8-byte Folded Reload
	add	x11, x15, x13
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB20_9
; %bb.13:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	add	x11, x24, x11
	lsl	x16, x11, #2
	add	x11, x15, x16
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB20_9
; %bb.14:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	add	x11, x27, x11
	lsl	x14, x11, #2
	add	x11, x15, x14
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB20_9
; %bb.15:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x11, [sp, #488]                 ; 8-byte Folded Reload
	ldr	x12, [sp, #616]                 ; 8-byte Folded Reload
	add	x11, x11, x12
	lsl	x0, x11, #2
	add	x11, x15, x0
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB20_9
; %bb.16:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x11, x23, x13
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB20_9
; %bb.17:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x11, x23, x16
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB20_9
; %bb.18:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x11, [sp, #608]                 ; 8-byte Folded Reload
	add	x11, x11, x14
	add	x12, x11, x10
	cmp	x12, x11
	b.lo	LBB20_9
; %bb.19:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x12, [sp, #608]                 ; 8-byte Folded Reload
	add	x12, x12, x0
	add	x15, x12, x10
	cmp	x15, x12
	b.lo	LBB20_9
; %bb.20:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x15, [sp, #608]                 ; 8-byte Folded Reload
	add	x15, x15, x16
	add	x17, x15, x10
	cmp	x17, x15
	b.lo	LBB20_9
; %bb.21:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x17, [sp, #608]                 ; 8-byte Folded Reload
	add	x17, x17, x13
	add	x1, x17, x10
	cmp	x1, x17
	b.lo	LBB20_9
; %bb.22:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x1, x22, x0
	add	x2, x1, x10
	cmp	x2, x1
	b.lo	LBB20_9
; %bb.23:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x1, x22, x14
	add	x2, x1, x10
	cmp	x2, x1
	b.lo	LBB20_9
; %bb.24:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x16, x22, x16
	add	x1, x16, x10
	cmp	x1, x16
	b.lo	LBB20_9
; %bb.25:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x13, x22, x13
	add	x16, x13, x10
	cmp	x16, x13
	b.lo	LBB20_9
; %bb.26:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x13, x23, x0
	add	x16, x13, x10
	cmp	x16, x13
	b.lo	LBB20_9
; %bb.27:                               ;   in Loop: Header=BB20_3 Depth=1
	add	x13, x23, x14
	add	x10, x13, x10
	cmp	x10, x13
	b.lo	LBB20_9
; %bb.28:                               ;   in Loop: Header=BB20_3 Depth=1
	lsr	x9, x9, #62
	cbnz	x9, LBB20_9
; %bb.29:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	add	x9, x19, x9
	lsl	x14, x9, #4
	ldr	x2, [sp, #320]                  ; 8-byte Folded Reload
	add	x9, x19, x2
	lsl	x9, x9, #4
	add	x16, x26, x9
	add	x0, x25, x9
	add	x9, x21, x2
	ldr	x4, [sp, #608]                  ; 8-byte Folded Reload
	add	x10, x4, x9, lsl #2
	add	x9, x24, x2
	add	x13, x4, x9, lsl #2
	add	x9, x27, x2
	add	x1, x4, x9, lsl #2
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x9, x9, x2
	add	x2, x4, x9, lsl #2
	add	x4, x26, x14
	ldr	x9, [sp, #96]                   ; 8-byte Folded Reload
	cmp	x4, x9
	ccmp	x8, x16, #2, lo
	cset	w9, lo
	cmp	x4, x10
	ccmp	x17, x16, #2, lo
	cset	w10, lo
	cmp	x4, x13
	ccmp	x15, x16, #2, lo
	cset	w13, lo
	cmp	x4, x1
	ccmp	x11, x16, #2, lo
	cset	w11, lo
	cmp	x4, x2
	ccmp	x12, x16, #2, lo
	cset	w12, lo
	add	x14, x25, x14
	cmp	x14, x16
	ccmp	x4, x0, #2, lo
	b.lo	LBB20_9
; %bb.30:                               ;   in Loop: Header=BB20_3 Depth=1
	tbnz	w9, #0, LBB20_9
; %bb.31:                               ;   in Loop: Header=BB20_3 Depth=1
	tbnz	w10, #0, LBB20_9
; %bb.32:                               ;   in Loop: Header=BB20_3 Depth=1
	tbnz	w13, #0, LBB20_9
; %bb.33:                               ;   in Loop: Header=BB20_3 Depth=1
	tbnz	w11, #0, LBB20_9
; %bb.34:                               ;   in Loop: Header=BB20_3 Depth=1
	tbnz	w12, #0, LBB20_9
; %bb.35:                               ;   in Loop: Header=BB20_3 Depth=1
	cmp	x5, #16
	stp	x19, x24, [sp, #296]            ; 16-byte Folded Spill
	str	x21, [sp, #312]                 ; 8-byte Folded Spill
	str	x5, [sp, #88]                   ; 8-byte Folded Spill
	b.hs	LBB20_40
; %bb.36:                               ;   in Loop: Header=BB20_3 Depth=1
	mov	x10, #0                         ; =0x0
LBB20_37:                               ;   in Loop: Header=BB20_3 Depth=1
	and	x9, x5, #0xfffffffffffffff8
	str	x9, [sp, #432]                  ; 8-byte Folded Spill
	ldr	x11, [sp, #616]                 ; 8-byte Folded Reload
	add	x9, x11, x9
	str	x9, [sp, #392]                  ; 8-byte Folded Spill
	add	x11, x19, #4
	add	x9, x19, #5
	stp	x9, x11, [sp, #416]             ; 16-byte Folded Spill
	add	x11, x19, #6
	add	x9, x19, #7
	stp	x9, x11, [sp, #400]             ; 16-byte Folded Spill
LBB20_38:                               ;   Parent Loop BB20_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	add	x14, x9, x10
	add	x11, x14, x19
	ldr	x9, [sp, #424]                  ; 8-byte Folded Reload
	add	x0, x14, x9
	ldr	x9, [sp, #416]                  ; 8-byte Folded Reload
	add	x16, x14, x9
	ldr	x9, [sp, #408]                  ; 8-byte Folded Reload
	add	x15, x14, x9
	ldr	x9, [sp, #400]                  ; 8-byte Folded Reload
	add	x17, x14, x9
	lsl	x22, x11, #4
	add	x23, x22, #16
	add	x1, x25, x22
	ldr	x9, [sp, #488]                  ; 8-byte Folded Reload
	add	x11, x9, x14
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	add	x11, x9, x11, lsl #2
	ldr	b7, [x1]
	ld4.8b	{ v12, v13, v14, v15 }, [x11]
	add	x13, x25, x23
	add	x28, x13, #2
	mov	x2, x13
	ld1.b	{ v7 }[1], [x2], #1
	add	x20, x22, #32
	add	x21, x25, x20
	mov	x12, x21
	ld1.b	{ v7 }[2], [x12], #1
	add	x24, x22, #48
	add	x19, x25, x24
	mov	x11, x19
	ld1.b	{ v7 }[3], [x11], #1
	lsl	x0, x0, #4
	add	x7, x25, x0
	mov	x30, x7
	ld1.b	{ v7 }[4], [x30], #1
	lsl	x16, x16, #4
	add	x6, x25, x16
	mov	x9, x27
	mov	x27, x6
	ld1.b	{ v7 }[5], [x27], #1
	lsl	x15, x15, #4
	add	x5, x25, x15
	mov	x26, x5
	ld1.b	{ v7 }[6], [x26], #1
	lsl	x17, x17, #4
	add	x4, x25, x17
	mov	x25, x4
	ld1.b	{ v7 }[7], [x25], #1
	ldr	b16, [x1, #2]
	ld1.b	{ v16 }[1], [x28]
	add	x28, x21, #2
	ld1.b	{ v16 }[2], [x28]
	add	x28, x19, #2
	ld1.b	{ v16 }[3], [x28]
	add	x28, x7, #2
	ld1.b	{ v16 }[4], [x28]
	add	x28, x13, #4
	ldr	b17, [x1, #4]
	ld1.b	{ v17 }[1], [x28]
	add	x28, x21, #4
	ld1.b	{ v17 }[2], [x28]
	add	x28, x19, #4
	ld1.b	{ v17 }[3], [x28]
	add	x28, x13, #5
	ldr	b18, [x1, #5]
	ld1.b	{ v18 }[1], [x28]
	add	x28, x7, #4
	ld1.b	{ v17 }[4], [x28]
	add	x28, x21, #5
	ld1.b	{ v18 }[2], [x28]
	ldr	x28, [sp, #600]                 ; 8-byte Folded Reload
	ldr	b20, [x1, #1]
	ld1.b	{ v20 }[1], [x2]
	add	x2, x19, #5
	ld1.b	{ v18 }[3], [x2]
	add	x2, x6, #2
	ld1.b	{ v16 }[5], [x2]
	add	x2, x7, #5
	ld1.b	{ v18 }[4], [x2]
	add	x2, x6, #4
	ld1.b	{ v17 }[5], [x2]
	add	x2, x6, #5
	ld1.b	{ v18 }[5], [x2]
	ld1.b	{ v20 }[2], [x12]
	add	x12, x13, #6
	ldr	b19, [x1, #6]
	ld1.b	{ v19 }[1], [x12]
	add	x12, x21, #6
	ld1.b	{ v19 }[2], [x12]
	add	x12, x19, #6
	ld1.b	{ v19 }[3], [x12]
	add	x12, x7, #6
	ld1.b	{ v19 }[4], [x12]
	add	x12, x6, #6
	ld1.b	{ v19 }[5], [x12]
	add	x12, x13, #8
	ldr	b21, [x1, #8]
	ld1.b	{ v21 }[1], [x12]
	add	x12, x5, #2
	ld1.b	{ v16 }[6], [x12]
	add	x12, x21, #8
	ld1.b	{ v21 }[2], [x12]
	add	x12, x5, #4
	ld1.b	{ v17 }[6], [x12]
	add	x12, x19, #8
	ld1.b	{ v21 }[3], [x12]
	add	x12, x5, #5
	ld1.b	{ v18 }[6], [x12]
	add	x12, x7, #8
	ld1.b	{ v21 }[4], [x12]
	add	x12, x5, #6
	ld1.b	{ v19 }[6], [x12]
	add	x12, x6, #8
	ld1.b	{ v21 }[5], [x12]
	add	x12, x5, #8
	ld1.b	{ v21 }[6], [x12]
	add	x12, x13, #9
	ldr	b22, [x1, #9]
	ld1.b	{ v22 }[1], [x12]
	add	x12, x21, #9
	ld1.b	{ v22 }[2], [x12]
	add	x12, x19, #9
	ld1.b	{ v22 }[3], [x12]
	add	x12, x7, #9
	ld1.b	{ v22 }[4], [x12]
	add	x12, x6, #9
	ld1.b	{ v22 }[5], [x12]
	add	x12, x13, #10
	ldr	b23, [x1, #10]
	ld1.b	{ v23 }[1], [x12]
	add	x12, x5, #9
	ld1.b	{ v22 }[6], [x12]
	add	x12, x21, #10
	ld1.b	{ v23 }[2], [x12]
	ld1.b	{ v20 }[3], [x11]
	add	x11, x19, #10
	ld1.b	{ v23 }[3], [x11]
	add	x11, x4, #2
	ld1.b	{ v16 }[7], [x11]
	add	x11, x7, #10
	ld1.b	{ v23 }[4], [x11]
	add	x11, x4, #4
	ld1.b	{ v17 }[7], [x11]
	add	x11, x6, #10
	ld1.b	{ v23 }[5], [x11]
	add	x11, x4, #5
	ld1.b	{ v18 }[7], [x11]
	add	x11, x5, #10
	ld1.b	{ v23 }[6], [x11]
	add	x11, x13, #12
	ldr	b28, [x1, #12]
	ld1.b	{ v28 }[1], [x11]
	add	x11, x21, #12
	ld1.b	{ v28 }[2], [x11]
	add	x11, x19, #12
	ld1.b	{ v28 }[3], [x11]
	add	x11, x7, #12
	ld1.b	{ v28 }[4], [x11]
	add	x11, x6, #12
	ld1.b	{ v28 }[5], [x11]
	add	x11, x5, #12
	ld1.b	{ v28 }[6], [x11]
	add	x11, x13, #13
	ldr	b29, [x1, #13]
	ld1.b	{ v29 }[1], [x11]
	add	x11, x4, #6
	ld1.b	{ v19 }[7], [x11]
	add	x11, x21, #13
	ld1.b	{ v29 }[2], [x11]
	add	x11, x4, #8
	ld1.b	{ v21 }[7], [x11]
	add	x11, x19, #13
	ld1.b	{ v29 }[3], [x11]
	add	x11, x4, #9
	ld1.b	{ v22 }[7], [x11]
	add	x11, x7, #13
	ld1.b	{ v29 }[4], [x11]
	add	x11, x4, #10
	ld1.b	{ v23 }[7], [x11]
	add	x11, x6, #13
	ld1.b	{ v29 }[5], [x11]
	add	x11, x4, #12
	ld1.b	{ v28 }[7], [x11]
	add	x11, x5, #13
	ld1.b	{ v29 }[6], [x11]
	add	x11, x4, #13
	ld1.b	{ v29 }[7], [x11]
	add	x11, x13, #14
	ldr	b30, [x1, #14]
	ld1.b	{ v30 }[1], [x11]
	ld1.b	{ v20 }[4], [x30]
	add	x11, x21, #14
	ld1.b	{ v30 }[2], [x11]
	ld1r.8b	{ v1 }, [x8]
	add	x30, x28, x22
	add	x23, x28, x23
	orr.8b	v2, v1, v7
	add.8b	v2, v2, v12
	mov.8b	v24, v1
	bsl.8b	v24, v7, v2
	str	b24, [x30]
	mov	b1, v24[1]
	str	b1, [x23]
	add	x22, x28, x20
	mov	b1, v24[2]
	ld1.b	{ v20 }[5], [x27]
	mov	x27, x9
	str	b1, [x22]
	add	x11, x28, x24
	ldr	x24, [sp, #304]                 ; 8-byte Folded Reload
	mov	b1, v24[3]
	add	x12, x9, x14
	ldr	x2, [sp, #608]                  ; 8-byte Folded Reload
	add	x12, x2, x12, lsl #2
	str	b1, [x11]
	ld4.8b	{ v4, v5, v6, v7 }, [x12]
	add	x12, x19, #14
	ld1.b	{ v30 }[3], [x12]
	ld1.b	{ v20 }[6], [x26]
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	add	x12, x7, #14
	ld1.b	{ v30 }[4], [x12]
	ld1.b	{ v20 }[7], [x25]
	ldr	x25, [sp, #288]                 ; 8-byte Folded Reload
	add	x12, x6, #14
	ld1r.8b	{ v1 }, [x8]
	ld1r.8b	{ v11 }, [x8]
	ld1r.8b	{ v8 }, [x8]
	str	d8, [sp, #480]                  ; 8-byte Folded Spill
	ld1r.8b	{ v9 }, [x8]
	ld1r.8b	{ v31 }, [x8]
	str	d31, [sp, #552]                 ; 8-byte Folded Spill
	orr.8b	v2, v1, v20
	ld1r.8b	{ v0 }, [x8]
	str	d0, [sp, #592]                  ; 8-byte Folded Spill
	add.8b	v2, v2, v4
	mov.8b	v25, v1
	bsl.8b	v25, v20, v2
	stur	b25, [x30, #1]
	mov	b1, v25[1]
	ld1r.8b	{ v3 }, [x8]
	str	d3, [sp, #576]                  ; 8-byte Folded Spill
	orr.8b	v2, v11, v17
	add.8b	v2, v2, v13
	str	d2, [sp, #536]                  ; 8-byte Folded Spill
	stur	b1, [x23, #1]
	orr.8b	v1, v9, v21
	ld1.b	{ v30 }[5], [x12]
	add.8b	v1, v1, v14
	str	d1, [sp, #560]                  ; 8-byte Folded Spill
	orr.8b	v1, v0, v28
	mov	b2, v25[2]
	add.8b	v0, v1, v15
	str	d0, [sp, #584]                  ; 8-byte Folded Spill
	mov	b1, v25[3]
	add	x12, x24, x14
	add	x12, x9, x12, lsl #2
	orr.8b	v20, v8, v18
	stur	b2, [x22, #1]
	add.8b	v0, v20, v5
	str	d0, [sp, #512]                  ; 8-byte Folded Spill
	orr.8b	v2, v31, v22
	add.8b	v0, v2, v6
	str	d0, [sp, #544]                  ; 8-byte Folded Spill
	orr.8b	v2, v3, v29
	add.8b	v0, v2, v7
	str	d0, [sp, #568]                  ; 8-byte Folded Spill
	stur	b1, [x11, #1]
	ld4.8b	{ v0, v1, v2, v3 }, [x12]
	add	x12, x5, #14
	ld1.b	{ v30 }[6], [x12]
	add	x12, x4, #14
	ld1r.8b	{ v5 }, [x8]
	ld1.b	{ v30 }[7], [x12]
	orr.8b	v4, v5, v16
	add.8b	v6, v4, v0
	ld1r.8b	{ v13 }, [x8]
	orr.8b	v4, v13, v19
	add.8b	v4, v4, v1
	str	d4, [sp, #472]                  ; 8-byte Folded Spill
	ld1r.8b	{ v4 }, [x8]
	str	d4, [sp, #504]                  ; 8-byte Folded Spill
	orr.8b	v4, v4, v23
	add.8b	v4, v4, v2
	str	d4, [sp, #496]                  ; 8-byte Folded Spill
	ld1r.8b	{ v4 }, [x8]
	str	d4, [sp, #528]                  ; 8-byte Folded Spill
	orr.8b	v4, v4, v30
	add.8b	v0, v4, v3
	str	d0, [sp, #520]                  ; 8-byte Folded Spill
	add	x12, x13, #3
	ldr	b4, [x1, #3]
	ld1.b	{ v4 }[1], [x12]
	add	x12, x21, #3
	ld1.b	{ v4 }[2], [x12]
	add	x12, x13, #7
	ldr	b15, [x1, #7]
	ld1.b	{ v15 }[1], [x12]
	add	x12, x19, #3
	ld1.b	{ v4 }[3], [x12]
	add	x12, x21, #7
	ld1.b	{ v15 }[2], [x12]
	add	x12, x7, #3
	ld1.b	{ v4 }[4], [x12]
	add	x12, x19, #7
	ld1.b	{ v15 }[3], [x12]
	add	x12, x6, #3
	ld1.b	{ v4 }[5], [x12]
	add	x12, x7, #7
	ld1.b	{ v15 }[4], [x12]
	add	x12, x5, #3
	ld1.b	{ v4 }[6], [x12]
	add	x12, x6, #7
	ld1.b	{ v15 }[5], [x12]
	add	x12, x4, #3
	ld1.b	{ v4 }[7], [x12]
	mov.8b	v26, v5
	bsl.8b	v26, v16, v6
	add	x12, x5, #7
	stur	b26, [x30, #2]
	ld1.b	{ v15 }[6], [x12]
	mov	b0, v26[1]
	stur	b0, [x23, #2]
	add	x12, x4, #7
	ld1.b	{ v15 }[7], [x12]
	add	x12, x13, #11
	ldr	b14, [x1, #11]
	ld1.b	{ v14 }[1], [x12]
	add	x12, x21, #11
	ld1.b	{ v14 }[2], [x12]
	add	x12, x19, #11
	ld1.b	{ v14 }[3], [x12]
	add	x12, x7, #11
	ld1.b	{ v14 }[4], [x12]
	add	x12, x6, #11
	ld1.b	{ v14 }[5], [x12]
	add	x12, x5, #11
	ld1.b	{ v14 }[6], [x12]
	mov	b0, v26[2]
	stur	b0, [x22, #2]
	add	x12, x4, #11
	ld1.b	{ v14 }[7], [x12]
	add	x12, x13, #15
	ldr	b12, [x1, #15]
	ld1.b	{ v12 }[1], [x12]
	add	x12, x21, #15
	ldr	x21, [sp, #312]                 ; 8-byte Folded Reload
	ld1.b	{ v12 }[2], [x12]
	add	x12, x19, #15
	ldr	x19, [sp, #296]                 ; 8-byte Folded Reload
	ld1.b	{ v12 }[3], [x12]
	add	x12, x7, #15
	ld1.b	{ v12 }[4], [x12]
	add	x12, x6, #15
	ld1.b	{ v12 }[5], [x12]
	add	x12, x5, #15
	ld1.b	{ v12 }[6], [x12]
	mov	b0, v26[3]
	stur	b0, [x11, #2]
	add	x12, x4, #15
	ld1.b	{ v12 }[7], [x12]
	add	x12, x21, x14
	add	x12, x9, x12, lsl #2
	ld4.8b	{ v0, v1, v2, v3 }, [x12]
	ld1r.8b	{ v5 }, [x8]
	orr.8b	v6, v5, v4
	add.8b	v6, v6, v0
	ld1r.8b	{ v16 }, [x8]
	orr.8b	v20, v16, v15
	add.8b	v20, v20, v1
	ld1r.8b	{ v7 }, [x8]
	orr.8b	v8, v7, v14
	add.8b	v8, v8, v2
	ld1r.8b	{ v31 }, [x8]
	orr.8b	v10, v31, v12
	add.8b	v0, v10, v3
	str	d0, [sp, #440]                  ; 8-byte Folded Spill
	mov.8b	v27, v5
	bsl.8b	v27, v4, v6
	ldr	d0, [sp, #536]                  ; 8-byte Folded Reload
	mov.8b	v3, v11
	bsl.8b	v3, v17, v0
	stur	b3, [x30, #4]
	mov	b10, v3[1]
	mov	b0, v3[2]
	str	b0, [sp, #464]                  ; 1-byte Folded Spill
	mov	b0, v3[3]
	str	b0, [sp, #536]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #512]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #480]                  ; 8-byte Folded Reload
	mov.8b	v4, v1
	bsl.8b	v4, v18, v0
	stur	b4, [x30, #5]
	mov	b11, v4[1]
	mov	b0, v4[2]
	str	b0, [sp, #456]                  ; 1-byte Folded Spill
	mov	b0, v4[3]
	str	b0, [sp, #512]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #472]                  ; 8-byte Folded Reload
	mov.8b	v5, v13
	bsl.8b	v5, v19, v0
	stur	b5, [x30, #6]
	mov	b13, v5[1]
	mov	b0, v5[2]
	str	b0, [sp, #472]                  ; 1-byte Folded Spill
	mov	b0, v5[3]
	str	b0, [sp, #480]                  ; 1-byte Folded Spill
	mov.8b	v6, v16
	bsl.8b	v6, v15, v20
	ldr	d0, [sp, #560]                  ; 8-byte Folded Reload
	mov.8b	v16, v9
	bsl.8b	v16, v21, v0
	stur	b16, [x30, #8]
	mov	b9, v16[1]
	mov	b0, v16[2]
	str	b0, [sp, #448]                  ; 1-byte Folded Spill
	mov	b0, v16[3]
	str	b0, [sp, #560]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #552]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #544]                  ; 8-byte Folded Reload
	mov.8b	v17, v0
	bsl.8b	v17, v22, v1
	stur	b17, [x30, #9]
	mov	b1, v17[1]
	mov	b0, v17[2]
	str	b0, [sp, #544]                  ; 1-byte Folded Spill
	mov	b0, v17[3]
	str	b0, [sp, #552]                  ; 1-byte Folded Spill
	ldp	d2, d0, [sp, #496]              ; 16-byte Folded Reload
	mov.8b	v18, v0
	bsl.8b	v18, v23, v2
	ldr	d0, [sp, #592]                  ; 8-byte Folded Reload
	ldr	d2, [sp, #584]                  ; 8-byte Folded Reload
	mov.8b	v20, v0
	bsl.8b	v20, v28, v2
	stur	b20, [x30, #12]
	mov	b28, v20[1]
	mov	b0, v20[2]
	str	b0, [sp, #504]                  ; 1-byte Folded Spill
	mov	b0, v20[3]
	str	b0, [sp, #592]                  ; 1-byte Folded Spill
	ldr	d0, [sp, #576]                  ; 8-byte Folded Reload
	ldr	d2, [sp, #568]                  ; 8-byte Folded Reload
	mov.8b	v21, v0
	bsl.8b	v21, v29, v2
	stur	b21, [x30, #13]
	mov	b0, v21[1]
	mov	b29, v21[2]
	mov	b2, v21[3]
	str	b2, [sp, #584]                  ; 1-byte Folded Spill
	ldr	d2, [sp, #528]                  ; 8-byte Folded Reload
	ldr	d15, [sp, #520]                 ; 8-byte Folded Reload
	mov.8b	v22, v2
	bsl.8b	v22, v30, v15
	stur	b18, [x30, #10]
	mov	b30, v18[1]
	mov	b2, v18[2]
	mov	b15, v18[3]
	mov.8b	v19, v7
	bsl.8b	v19, v14, v8
	stur	b22, [x30, #14]
	mov	b7, v22[1]
	mov	b8, v22[2]
	mov	b14, v22[3]
	str	b14, [sp, #576]                 ; 1-byte Folded Spill
	ldr	d14, [sp, #440]                 ; 8-byte Folded Reload
	mov.8b	v23, v31
	bsl.8b	v23, v12, v14
	stur	b27, [x30, #3]
	mov	b31, v27[1]
	stur	b31, [x23, #3]
	stur	b10, [x23, #4]
	stur	b11, [x23, #5]
	stur	b13, [x23, #6]
	stur	b6, [x30, #7]
	mov	b31, v6[1]
	stur	b31, [x23, #7]
	stur	b9, [x23, #8]
	stur	b1, [x23, #9]
	stur	b30, [x23, #10]
	ldr	q30, [sp, #240]                 ; 16-byte Folded Reload
	stur	b19, [x30, #11]
	mov	b1, v19[1]
	stur	b1, [x23, #11]
	stur	b28, [x23, #12]
	stur	b0, [x23, #13]
	stur	b7, [x23, #14]
	stur	b23, [x30, #15]
	mov	b0, v23[1]
	stur	b0, [x23, #15]
	ldr	b0, [sp, #464]                  ; 1-byte Folded Reload
	stur	b0, [x22, #4]
	ldr	b0, [sp, #456]                  ; 1-byte Folded Reload
	stur	b0, [x22, #5]
	mov	b0, v27[2]
	stur	b0, [x22, #3]
	ldr	b0, [sp, #472]                  ; 1-byte Folded Reload
	stur	b0, [x22, #6]
	ldr	b0, [sp, #448]                  ; 1-byte Folded Reload
	stur	b0, [x22, #8]
	ldr	b0, [sp, #544]                  ; 1-byte Folded Reload
	stur	b0, [x22, #9]
	stur	b2, [x22, #10]
	mov	b0, v6[2]
	stur	b0, [x22, #7]
	ldr	b0, [sp, #504]                  ; 1-byte Folded Reload
	stur	b0, [x22, #12]
	stur	b29, [x22, #13]
	mov	b0, v19[2]
	stur	b8, [x22, #14]
	mov	b1, v23[2]
	stur	b0, [x22, #11]
	stur	b1, [x22, #15]
	ldr	b0, [sp, #536]                  ; 1-byte Folded Reload
	stur	b0, [x11, #4]
	ldr	b0, [sp, #512]                  ; 1-byte Folded Reload
	stur	b0, [x11, #5]
	ldr	b0, [sp, #480]                  ; 1-byte Folded Reload
	stur	b0, [x11, #6]
	mov	b0, v27[3]
	stur	b0, [x11, #3]
	mov	b0, v6[3]
	ldr	b1, [sp, #560]                  ; 1-byte Folded Reload
	stur	b1, [x11, #8]
	ldr	b1, [sp, #552]                  ; 1-byte Folded Reload
	stur	b1, [x11, #9]
	stur	b15, [x11, #10]
	mov	b1, v19[3]
	stur	b0, [x11, #7]
	stur	b1, [x11, #11]
	ldr	b0, [sp, #592]                  ; 1-byte Folded Reload
	stur	b0, [x11, #12]
	ldr	b0, [sp, #584]                  ; 1-byte Folded Reload
	stur	b0, [x11, #13]
	ldr	b0, [sp, #576]                  ; 1-byte Folded Reload
	stur	b0, [x11, #14]
	mov	b0, v23[3]
	stur	b0, [x11, #15]
	add	x11, x28, x0
	tbl.16b	v0, { v24, v25, v26, v27 }, v30
	xtn.8b	v0, v0
	tbl.16b	v1, { v3, v4, v5, v6 }, v30
	xtn.8b	v1, v1
	stp	s0, s1, [x11]
	tbl.16b	v0, { v16, v17, v18, v19 }, v30
	xtn.8b	v0, v0
	tbl.16b	v1, { v20, v21, v22, v23 }, v30
	xtn.8b	v1, v1
	stp	s0, s1, [x11, #8]
	add	x11, x28, x16
	mov	b0, v24[5]
	str	b0, [x11]
	mov	b0, v25[5]
	stur	b0, [x11, #1]
	mov	b0, v26[5]
	stur	b0, [x11, #2]
	mov	b0, v27[5]
	stur	b0, [x11, #3]
	mov	b0, v3[5]
	stur	b0, [x11, #4]
	mov	b0, v4[5]
	stur	b0, [x11, #5]
	mov	b0, v5[5]
	stur	b0, [x11, #6]
	mov	b0, v6[5]
	stur	b0, [x11, #7]
	mov	b0, v16[5]
	stur	b0, [x11, #8]
	mov	b0, v17[5]
	stur	b0, [x11, #9]
	mov	b0, v18[5]
	stur	b0, [x11, #10]
	mov	b0, v19[5]
	stur	b0, [x11, #11]
	mov	b0, v20[5]
	stur	b0, [x11, #12]
	mov	b0, v21[5]
	stur	b0, [x11, #13]
	mov	b0, v22[5]
	stur	b0, [x11, #14]
	mov	b0, v23[5]
	stur	b0, [x11, #15]
	add	x11, x28, x15
	mov	b0, v24[6]
	str	b0, [x11]
	mov	b0, v25[6]
	stur	b0, [x11, #1]
	mov	b0, v26[6]
	mov	b1, v27[6]
	stur	b0, [x11, #2]
	stur	b1, [x11, #3]
	mov	b0, v3[6]
	stur	b0, [x11, #4]
	mov	b0, v4[6]
	mov	b1, v5[6]
	stur	b0, [x11, #5]
	stur	b1, [x11, #6]
	mov	b0, v6[6]
	stur	b0, [x11, #7]
	mov	b0, v16[6]
	mov	b1, v17[6]
	stur	b0, [x11, #8]
	stur	b1, [x11, #9]
	mov	b0, v18[6]
	stur	b0, [x11, #10]
	mov	b0, v19[6]
	mov	b1, v20[6]
	stur	b0, [x11, #11]
	stur	b1, [x11, #12]
	mov	b0, v21[6]
	stur	b0, [x11, #13]
	mov	b0, v22[6]
	mov	b1, v23[6]
	stur	b0, [x11, #14]
	stur	b1, [x11, #15]
	add	x11, x28, x17
	mov	b0, v24[7]
	str	b0, [x11]
	mov	b0, v25[7]
	stur	b0, [x11, #1]
	mov	b0, v26[7]
	stur	b0, [x11, #2]
	mov	b0, v27[7]
	stur	b0, [x11, #3]
	mov	b0, v3[7]
	stur	b0, [x11, #4]
	mov	b0, v4[7]
	stur	b0, [x11, #5]
	mov	b0, v5[7]
	stur	b0, [x11, #6]
	mov	b0, v6[7]
	stur	b0, [x11, #7]
	mov	b0, v16[7]
	stur	b0, [x11, #8]
	mov	b0, v17[7]
	stur	b0, [x11, #9]
	mov	b0, v18[7]
	stur	b0, [x11, #10]
	mov	b0, v19[7]
	stur	b0, [x11, #11]
	mov	b0, v20[7]
	stur	b0, [x11, #12]
	mov	b0, v21[7]
	stur	b0, [x11, #13]
	mov	b0, v22[7]
	mov	b1, v23[7]
	stur	b0, [x11, #14]
	stur	b1, [x11, #15]
	add	x10, x10, #8
	ldr	x9, [sp, #432]                  ; 8-byte Folded Reload
	cmp	x10, x9
	b.ne	LBB20_38
; %bb.39:                               ;   in Loop: Header=BB20_3 Depth=1
	mov	x26, x28
	ldp	x6, x9, [sp, #80]               ; 16-byte Folded Reload
	ldr	x10, [sp, #432]                 ; 8-byte Folded Reload
	cmp	x9, x10
	ldp	x22, x20, [sp, #64]             ; 16-byte Folded Reload
	ldp	q29, q28, [sp, #16]             ; 32-byte Folded Reload
	ldr	x23, [sp, #56]                  ; 8-byte Folded Reload
	ldr	x3, [sp, #392]                  ; 8-byte Folded Reload
	b.eq	LBB20_2
	b	LBB20_10
LBB20_40:                               ;   in Loop: Header=BB20_3 Depth=1
	mov	x9, #0                          ; =0x0
	and	x10, x5, #0xfffffffffffffff0
	add	x11, x19, #4
	str	x11, [sp, #216]                 ; 8-byte Folded Spill
	add	x11, x19, #5
	str	x11, [sp, #208]                 ; 8-byte Folded Spill
	add	x11, x19, #6
	str	x11, [sp, #200]                 ; 8-byte Folded Spill
	add	x11, x19, #7
	str	x11, [sp, #192]                 ; 8-byte Folded Spill
	add	x11, x19, #8
	str	x11, [sp, #184]                 ; 8-byte Folded Spill
	add	x11, x19, #9
	str	x11, [sp, #176]                 ; 8-byte Folded Spill
	add	x11, x19, #10
	str	x11, [sp, #168]                 ; 8-byte Folded Spill
	add	x11, x19, #11
	str	x11, [sp, #160]                 ; 8-byte Folded Spill
	add	x11, x19, #12
	str	x11, [sp, #152]                 ; 8-byte Folded Spill
	add	x11, x19, #13
	str	x11, [sp, #144]                 ; 8-byte Folded Spill
	add	x11, x19, #14
	str	x11, [sp, #136]                 ; 8-byte Folded Spill
	add	x11, x19, #15
	str	x11, [sp, #128]                 ; 8-byte Folded Spill
	stp	x10, x27, [sp, #224]            ; 16-byte Folded Spill
LBB20_41:                               ;   Parent Loop BB20_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	str	x9, [sp, #328]                  ; 8-byte Folded Spill
	ldr	x10, [sp, #616]                 ; 8-byte Folded Reload
	add	x9, x10, x9
	add	x10, x9, x19
	ldr	x28, [sp, #600]                 ; 8-byte Folded Reload
	ldp	x12, x11, [sp, #208]            ; 16-byte Folded Reload
	add	x11, x9, x11
	add	x12, x9, x12
	ldp	x14, x13, [sp, #192]            ; 16-byte Folded Reload
	add	x13, x9, x13
	add	x14, x9, x14
	ldp	x16, x15, [sp, #176]            ; 16-byte Folded Reload
	add	x15, x9, x15
	add	x16, x9, x16
	ldr	x17, [sp, #168]                 ; 8-byte Folded Reload
	add	x4, x9, x17
	ldr	x17, [sp, #160]                 ; 8-byte Folded Reload
	add	x5, x9, x17
	ldr	x17, [sp, #152]                 ; 8-byte Folded Reload
	add	x22, x9, x17
	ldr	x17, [sp, #144]                 ; 8-byte Folded Reload
	add	x23, x9, x17
	ldr	x17, [sp, #136]                 ; 8-byte Folded Reload
	add	x24, x9, x17
	ldr	x17, [sp, #128]                 ; 8-byte Folded Reload
	add	x25, x9, x17
	lsl	x19, x10, #4
	add	x20, x19, #16
	add	x7, x19, #32
	add	x21, x19, #48
	lsl	x2, x11, #4
	lsl	x6, x12, #4
	lsl	x0, x13, #4
	lsl	x1, x14, #4
	lsl	x17, x15, #4
	lsl	x16, x16, #4
	lsl	x27, x4, #4
	lsl	x15, x5, #4
	lsl	x12, x22, #4
	lsl	x13, x23, #4
	lsl	x4, x24, #4
	lsl	x10, x25, #4
	str	x10, [sp, #336]                 ; 8-byte Folded Spill
	ldr	x23, [sp, #288]                 ; 8-byte Folded Reload
	add	x14, x23, x19
	str	x14, [sp, #536]                 ; 8-byte Folded Spill
	add	x30, x23, x20
	str	x30, [sp, #480]                 ; 8-byte Folded Spill
	add	x3, x23, x7
	str	x3, [sp, #368]                  ; 8-byte Folded Spill
	add	x5, x23, x21
	str	x5, [sp, #440]                  ; 8-byte Folded Spill
	ldr	x10, [sp, #488]                 ; 8-byte Folded Reload
	add	x10, x10, x9
	ldr	x11, [sp, #608]                 ; 8-byte Folded Reload
	add	x10, x11, x10, lsl #2
	add	x22, x23, x2
	str	x22, [sp, #544]                 ; 8-byte Folded Spill
	ld4.16b	{ v20, v21, v22, v23 }, [x10]
	add	x25, x23, x6
	str	x25, [sp, #416]                 ; 8-byte Folded Spill
	ldr	b1, [x14]
	ld1.b	{ v1 }[1], [x30], #1
	str	x30, [sp, #280]                 ; 8-byte Folded Spill
	add	x24, x23, x0
	add	x26, x23, x1
	stp	x26, x24, [sp, #384]            ; 16-byte Folded Spill
	ld1.b	{ v1 }[2], [x3], #1
	str	x3, [sp, #272]                  ; 8-byte Folded Spill
	add	x11, x28, x19
	str	x11, [sp, #576]                 ; 8-byte Folded Spill
	add	x3, x28, x20
	str	x3, [sp, #528]                  ; 8-byte Folded Spill
	ld1.b	{ v1 }[3], [x5], #1
	str	x5, [sp, #264]                  ; 8-byte Folded Spill
	add	x14, x28, x7
	str	x14, [sp, #584]                 ; 8-byte Folded Spill
	add	x5, x28, x21
	str	x5, [sp, #376]                  ; 8-byte Folded Spill
	mov	x30, x22
	ld1.b	{ v1 }[4], [x30], #1
	add	x7, x28, x2
	add	x22, x28, x6
	ld1.b	{ v1 }[5], [x25], #1
	add	x6, x28, x0
	str	x6, [sp, #464]                  ; 8-byte Folded Spill
	add	x21, x28, x1
	ld1.b	{ v1 }[6], [x24], #1
	add	x0, x23, x17
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
	add	x5, x28, x17
	mov	x20, x26
	ld1.b	{ v1 }[7], [x20], #1
	add	x19, x23, x16
	str	x19, [sp, #360]                 ; 8-byte Folded Spill
	add	x10, x28, x16
	str	x10, [sp, #512]                 ; 8-byte Folded Spill
	mov	x28, x0
	ld1.b	{ v1 }[8], [x28], #1
	add	x17, x23, x27
	str	x17, [sp, #472]                 ; 8-byte Folded Spill
	ldr	x16, [sp, #600]                 ; 8-byte Folded Reload
	add	x10, x16, x27
	str	x10, [sp, #560]                 ; 8-byte Folded Spill
	ld1.b	{ v1 }[9], [x19], #1
	add	x1, x23, x15
	str	x1, [sp, #352]                  ; 8-byte Folded Spill
	ldr	x16, [sp, #600]                 ; 8-byte Folded Reload
	add	x10, x16, x15
	str	x10, [sp, #592]                 ; 8-byte Folded Spill
	ld1.b	{ v1 }[10], [x17], #1
	add	x0, x23, x12
	str	x0, [sp, #448]                  ; 8-byte Folded Spill
	ldr	x15, [sp, #600]                 ; 8-byte Folded Reload
	add	x12, x15, x12
	str	x12, [sp, #520]                 ; 8-byte Folded Spill
	mov	x15, x1
	ld1.b	{ v1 }[11], [x15], #1
	add	x12, x23, x13
	str	x12, [sp, #568]                 ; 8-byte Folded Spill
	ldr	x16, [sp, #600]                 ; 8-byte Folded Reload
	add	x26, x16, x13
	str	x26, [sp, #504]                 ; 8-byte Folded Spill
	mov	x16, x0
	ld1.b	{ v1 }[12], [x16], #1
	add	x13, x23, x4
	str	x13, [sp, #344]                 ; 8-byte Folded Spill
	ldr	x0, [sp, #600]                  ; 8-byte Folded Reload
	add	x27, x0, x4
	mov	x0, x12
	ld1.b	{ v1 }[13], [x0], #1
	ldr	x12, [sp, #336]                 ; 8-byte Folded Reload
	add	x2, x23, x12
	str	x2, [sp, #408]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #600]                  ; 8-byte Folded Reload
	add	x4, x1, x12
	mov	x1, x13
	ld1.b	{ v1 }[14], [x1], #1
	ld1.b	{ v1 }[15], [x2], #1
	ld1r.16b	{ v2 }, [x8]
	orr.16b	v3, v2, v1
	add.16b	v3, v3, v20
	bif.16b	v1, v3, v2
	str	b1, [x11]
	mov	b2, v1[1]
	str	b2, [x3]
	mov	b2, v1[2]
	str	b2, [x14]
	mov	b2, v1[3]
	ldr	x12, [sp, #376]                 ; 8-byte Folded Reload
	str	b2, [x12]
	mov	b2, v1[4]
	str	x7, [sp, #496]                  ; 8-byte Folded Spill
	str	b2, [x7]
	mov	b2, v1[5]
	str	b2, [x22]
	mov	b2, v1[6]
	str	b2, [x6]
	mov	b2, v1[7]
	str	b2, [x21]
	mov	x3, x21
	mov	b2, v1[8]
	str	b2, [x5]
	mov	x11, x5
	mov	b2, v1[9]
	ldr	x6, [sp, #512]                  ; 8-byte Folded Reload
	str	b2, [x6]
	mov	b2, v1[10]
	ldr	x14, [sp, #560]                 ; 8-byte Folded Reload
	str	b2, [x14]
	mov	b2, v1[11]
	str	b2, [x10]
	mov	b2, v1[12]
	ldr	x13, [sp, #520]                 ; 8-byte Folded Reload
	str	b2, [x13]
	mov	b2, v1[13]
	str	b2, [x26]
	mov	b2, v1[14]
	str	b2, [x27]
	mov	b1, v1[15]
	ldr	x21, [sp, #232]                 ; 8-byte Folded Reload
	add	x23, x21, x9
	ldr	x21, [sp, #608]                 ; 8-byte Folded Reload
	add	x23, x21, x23, lsl #2
	str	b1, [x4]
	ld4.16b	{ v24, v25, v26, v27 }, [x23]
	ldr	x21, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b1, [x21, #1]
	ldr	x10, [sp, #280]                 ; 8-byte Folded Reload
	ld1.b	{ v1 }[1], [x10]
	ldr	x10, [sp, #272]                 ; 8-byte Folded Reload
	ld1.b	{ v1 }[2], [x10]
	ldr	x10, [sp, #264]                 ; 8-byte Folded Reload
	ld1.b	{ v1 }[3], [x10]
	ld1.b	{ v1 }[4], [x30]
	ld1.b	{ v1 }[5], [x25]
	ld1.b	{ v1 }[6], [x24]
	ld1.b	{ v1 }[7], [x20]
	ldr	b2, [x28]
	ld1.b	{ v2 }[1], [x19]
	ld1.b	{ v2 }[2], [x17]
	ld1.b	{ v2 }[3], [x15]
	ld1.b	{ v2 }[4], [x16]
	ld1.b	{ v2 }[5], [x0]
	ld1.b	{ v2 }[6], [x1]
	ld1.b	{ v2 }[7], [x2]
	ld1r.16b	{ v3 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v3, v1
	add.16b	v2, v2, v24
	bif.16b	v1, v2, v3
	ldr	x19, [sp, #576]                 ; 8-byte Folded Reload
	stur	b1, [x19, #1]
	mov	b2, v1[1]
	ldr	x17, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x17, #1]
	mov	b2, v1[2]
	ldr	x26, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x26, #1]
	mov	b2, v1[3]
	stur	b2, [x12, #1]
	mov	b2, v1[4]
	stur	b2, [x7, #1]
	mov	b2, v1[5]
	mov	x5, x22
	stur	b2, [x22, #1]
	mov	b2, v1[6]
	ldr	x12, [sp, #464]                 ; 8-byte Folded Reload
	stur	b2, [x12, #1]
	mov	b2, v1[7]
	str	x3, [sp, #552]                  ; 8-byte Folded Spill
	stur	b2, [x3, #1]
	mov	b2, v1[8]
	mov	x15, x11
	str	x11, [sp, #400]                 ; 8-byte Folded Spill
	stur	b2, [x11, #1]
	mov	b2, v1[9]
	stur	b2, [x6, #1]
	mov	b2, v1[10]
	mov	x7, x14
	stur	b2, [x14, #1]
	mov	b2, v1[11]
	ldr	x22, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x22, #1]
	mov	b2, v1[12]
	stur	b2, [x13, #1]
	mov	b2, v1[13]
	ldr	x10, [sp, #504]                 ; 8-byte Folded Reload
	stur	b2, [x10, #1]
	mov	b2, v1[14]
	stur	b2, [x27, #1]
	mov	x20, x27
	str	x27, [sp, #432]                 ; 8-byte Folded Spill
	mov	b1, v1[15]
	ldr	x10, [sp, #304]                 ; 8-byte Folded Reload
	add	x10, x10, x9
	ldr	x11, [sp, #608]                 ; 8-byte Folded Reload
	add	x10, x11, x10, lsl #2
	stur	b1, [x4, #1]
	ld4.16b	{ v3, v4, v5, v6 }, [x10]
	ldr	b1, [x21, #2]
	ldr	x1, [sp, #480]                  ; 8-byte Folded Reload
	add	x10, x1, #2
	ld1.b	{ v1 }[1], [x10]
	ldp	x30, x0, [sp, #360]             ; 16-byte Folded Reload
	add	x10, x0, #2
	ld1.b	{ v1 }[2], [x10]
	ldr	x11, [sp, #440]                 ; 8-byte Folded Reload
	add	x10, x11, #2
	ld1.b	{ v1 }[3], [x10]
	ldr	x2, [sp, #544]                  ; 8-byte Folded Reload
	add	x10, x2, #2
	ld1.b	{ v1 }[4], [x10]
	ldp	x23, x24, [sp, #416]            ; 16-byte Folded Reload
	add	x10, x23, #2
	ld1.b	{ v1 }[5], [x10]
	ldp	x28, x25, [sp, #384]            ; 16-byte Folded Reload
	add	x10, x25, #2
	ld1.b	{ v1 }[6], [x10]
	add	x10, x28, #2
	ld1.b	{ v1 }[7], [x10]
	ldur	b2, [x24, #2]
	add	x10, x30, #2
	ld1.b	{ v2 }[1], [x10]
	ldr	x13, [sp, #472]                 ; 8-byte Folded Reload
	add	x10, x13, #2
	ld1.b	{ v2 }[2], [x10]
	ldp	x14, x27, [sp, #344]            ; 16-byte Folded Reload
	add	x10, x27, #2
	ld1.b	{ v2 }[3], [x10]
	ldr	x10, [sp, #448]                 ; 8-byte Folded Reload
	add	x10, x10, #2
	ld1.b	{ v2 }[4], [x10]
	ldr	x10, [sp, #568]                 ; 8-byte Folded Reload
	add	x10, x10, #2
	ld1.b	{ v2 }[5], [x10]
	add	x10, x14, #2
	ld1.b	{ v2 }[6], [x10]
	ldr	x16, [sp, #408]                 ; 8-byte Folded Reload
	add	x10, x16, #2
	ld1.b	{ v2 }[7], [x10]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v7, v1
	add.16b	v2, v2, v3
	bif.16b	v1, v2, v7
	stur	b1, [x19, #2]
	mov	b2, v1[1]
	stur	b2, [x17, #2]
	mov	b2, v1[2]
	stur	b2, [x26, #2]
	mov	b2, v1[3]
	ldr	x19, [sp, #376]                 ; 8-byte Folded Reload
	stur	b2, [x19, #2]
	mov	b2, v1[4]
	ldp	x26, x10, [sp, #496]            ; 16-byte Folded Reload
	stur	b2, [x26, #2]
	mov	b2, v1[5]
	stur	b2, [x5, #2]
	mov	b2, v1[6]
	stur	b2, [x12, #2]
	mov	b2, v1[7]
	stur	b2, [x3, #2]
	mov	b2, v1[8]
	stur	b2, [x15, #2]
	mov	b2, v1[9]
	stur	b2, [x6, #2]
	mov	b2, v1[10]
	stur	b2, [x7, #2]
	mov	b2, v1[11]
	stur	b2, [x22, #2]
	mov	b2, v1[12]
	ldr	x3, [sp, #520]                  ; 8-byte Folded Reload
	stur	b2, [x3, #2]
	mov	b2, v1[13]
	stur	b2, [x10, #2]
	mov	b2, v1[14]
	stur	b2, [x20, #2]
	mov	b1, v1[15]
	ldr	x10, [sp, #312]                 ; 8-byte Folded Reload
	add	x9, x10, x9
	ldr	x10, [sp, #608]                 ; 8-byte Folded Reload
	add	x9, x10, x9, lsl #2
	stur	b1, [x4, #2]
	ld4.16b	{ v16, v17, v18, v19 }, [x9]
	ldr	b1, [x21, #3]
	add	x9, x1, #3
	ld1.b	{ v1 }[1], [x9]
	mov	x15, x0
	add	x9, x0, #3
	ld1.b	{ v1 }[2], [x9]
	add	x9, x11, #3
	mov	x20, x11
	ld1.b	{ v1 }[3], [x9]
	mov	x11, x2
	add	x9, x2, #3
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #3
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #3
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #3
	ld1.b	{ v1 }[7], [x9]
	mov	x17, x24
	ldur	b2, [x24, #3]
	mov	x24, x30
	add	x9, x30, #3
	ld1.b	{ v2 }[1], [x9]
	mov	x30, x13
	add	x9, x13, #3
	ld1.b	{ v2 }[2], [x9]
	mov	x0, x27
	add	x9, x27, #3
	ld1.b	{ v2 }[3], [x9]
	ldr	x2, [sp, #448]                  ; 8-byte Folded Reload
	add	x9, x2, #3
	ld1.b	{ v2 }[4], [x9]
	ldr	x6, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x6, #3
	ld1.b	{ v2 }[5], [x9]
	add	x9, x14, #3
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #3
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v7, v1
	add.16b	v2, v2, v16
	bif.16b	v1, v2, v7
	ldr	x16, [sp, #576]                 ; 8-byte Folded Reload
	stur	b1, [x16, #3]
	mov	b2, v1[1]
	ldr	x22, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x22, #3]
	mov	b2, v1[2]
	ldr	x14, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x14, #3]
	mov	b2, v1[3]
	mov	x7, x19
	stur	b2, [x19, #3]
	mov	b2, v1[4]
	mov	x19, x26
	stur	b2, [x26, #3]
	mov	b2, v1[5]
	str	x5, [sp, #456]                  ; 8-byte Folded Spill
	stur	b2, [x5, #3]
	mov	b2, v1[6]
	stur	b2, [x12, #3]
	mov	b2, v1[7]
	ldr	x9, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x9, #3]
	mov	b2, v1[8]
	ldr	x26, [sp, #400]                 ; 8-byte Folded Reload
	stur	b2, [x26, #3]
	mov	b2, v1[9]
	ldp	x10, x12, [sp, #504]            ; 16-byte Folded Reload
	stur	b2, [x12, #3]
	mov	b2, v1[10]
	ldr	x9, [sp, #560]                  ; 8-byte Folded Reload
	stur	b2, [x9, #3]
	mov	b2, v1[11]
	ldr	x9, [sp, #592]                  ; 8-byte Folded Reload
	stur	b2, [x9, #3]
	mov	b2, v1[12]
	mov	x13, x3
	stur	b2, [x3, #3]
	mov	b2, v1[13]
	stur	b2, [x10, #3]
	mov	b2, v1[14]
	ldr	x27, [sp, #432]                 ; 8-byte Folded Reload
	stur	b2, [x27, #3]
	mov	b1, v1[15]
	stur	b1, [x4, #3]
	mov	x3, x4
	str	x4, [sp, #336]                  ; 8-byte Folded Spill
	ldr	b1, [x21, #4]
	add	x9, x1, #4
	ld1.b	{ v1 }[1], [x9]
	add	x9, x15, #4
	ld1.b	{ v1 }[2], [x9]
	add	x9, x20, #4
	ld1.b	{ v1 }[3], [x9]
	add	x9, x11, #4
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #4
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #4
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #4
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x17, #4]
	mov	x11, x17
	add	x9, x24, #4
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #4
	ld1.b	{ v2 }[2], [x9]
	add	x9, x0, #4
	ld1.b	{ v2 }[3], [x9]
	add	x9, x2, #4
	ld1.b	{ v2 }[4], [x9]
	add	x9, x6, #4
	ld1.b	{ v2 }[5], [x9]
	ldr	x15, [sp, #344]                 ; 8-byte Folded Reload
	add	x9, x15, #4
	ld1.b	{ v2 }[6], [x9]
	ldr	x9, [sp, #408]                  ; 8-byte Folded Reload
	add	x9, x9, #4
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v1, v1, v2
	ld1r.16b	{ v2 }, [x8]
	orr.16b	v7, v2, v1
	add.16b	v7, v7, v21
	bif.16b	v1, v7, v2
	stur	b1, [x16, #4]
	mov	b2, v1[1]
	stur	b2, [x22, #4]
	mov	b2, v1[2]
	mov	b7, v1[3]
	stur	b2, [x14, #4]
	stur	b7, [x7, #4]
	mov	b2, v1[4]
	stur	b2, [x19, #4]
	mov	b2, v1[5]
	mov	b7, v1[6]
	stur	b2, [x5, #4]
	ldr	x6, [sp, #464]                  ; 8-byte Folded Reload
	stur	b7, [x6, #4]
	mov	b2, v1[7]
	ldr	x2, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x2, #4]
	mov	b2, v1[8]
	mov	b7, v1[9]
	mov	x19, x26
	stur	b2, [x26, #4]
	mov	x4, x12
	stur	b7, [x12, #4]
	mov	b2, v1[10]
	ldr	x26, [sp, #560]                 ; 8-byte Folded Reload
	stur	b2, [x26, #4]
	mov	b2, v1[11]
	mov	b7, v1[12]
	ldr	x17, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x17, #4]
	stur	b7, [x13, #4]
	mov	b2, v1[13]
	stur	b2, [x10, #4]
	mov	b2, v1[14]
	mov	b1, v1[15]
	stur	b2, [x27, #4]
	stur	b1, [x3, #4]
	ldr	b1, [x21, #5]
	mov	x20, x21
	add	x9, x1, #5
	ld1.b	{ v1 }[1], [x9]
	ldr	x10, [sp, #368]                 ; 8-byte Folded Reload
	add	x9, x10, #5
	ld1.b	{ v1 }[2], [x9]
	ldp	x13, x14, [sp, #440]            ; 16-byte Folded Reload
	add	x9, x13, #5
	ld1.b	{ v1 }[3], [x9]
	ldr	x12, [sp, #544]                 ; 8-byte Folded Reload
	add	x9, x12, #5
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #5
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #5
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #5
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x11, #5]
	add	x9, x24, #5
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #5
	ld1.b	{ v2 }[2], [x9]
	mov	x21, x0
	add	x9, x0, #5
	ld1.b	{ v2 }[3], [x9]
	add	x9, x14, #5
	ld1.b	{ v2 }[4], [x9]
	ldr	x0, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x0, #5
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #5
	ld1.b	{ v2 }[6], [x9]
	ldr	x16, [sp, #408]                 ; 8-byte Folded Reload
	add	x9, x16, #5
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v7, v1
	add.16b	v2, v2, v25
	bif.16b	v1, v2, v7
	ldr	x3, [sp, #576]                  ; 8-byte Folded Reload
	stur	b1, [x3, #5]
	mov	b2, v1[1]
	stur	b2, [x22, #5]
	mov	b2, v1[2]
	ldr	x9, [sp, #584]                  ; 8-byte Folded Reload
	stur	b2, [x9, #5]
	mov	b2, v1[3]
	stur	b2, [x7, #5]
	mov	b2, v1[4]
	ldr	x5, [sp, #496]                  ; 8-byte Folded Reload
	stur	b2, [x5, #5]
	mov	b2, v1[5]
	ldr	x9, [sp, #456]                  ; 8-byte Folded Reload
	stur	b2, [x9, #5]
	mov	b2, v1[6]
	stur	b2, [x6, #5]
	mov	b2, v1[7]
	stur	b2, [x2, #5]
	mov	x27, x2
	mov	b2, v1[8]
	stur	b2, [x19, #5]
	mov	b2, v1[9]
	stur	b2, [x4, #5]
	mov	b2, v1[10]
	stur	b2, [x26, #5]
	mov	b2, v1[11]
	stur	b2, [x17, #5]
	mov	b2, v1[12]
	ldr	x17, [sp, #520]                 ; 8-byte Folded Reload
	stur	b2, [x17, #5]
	mov	b2, v1[13]
	ldr	x26, [sp, #504]                 ; 8-byte Folded Reload
	stur	b2, [x26, #5]
	mov	b2, v1[14]
	ldr	x9, [sp, #432]                  ; 8-byte Folded Reload
	stur	b2, [x9, #5]
	mov	b1, v1[15]
	ldr	x4, [sp, #336]                  ; 8-byte Folded Reload
	stur	b1, [x4, #5]
	ldr	b1, [x20, #6]
	add	x9, x1, #6
	ld1.b	{ v1 }[1], [x9]
	add	x9, x10, #6
	mov	x1, x10
	ld1.b	{ v1 }[2], [x9]
	add	x9, x13, #6
	ld1.b	{ v1 }[3], [x9]
	add	x9, x12, #6
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #6
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #6
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #6
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x11, #6]
	add	x9, x24, #6
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #6
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #6
	ld1.b	{ v2 }[3], [x9]
	add	x9, x14, #6
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #6
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #6
	mov	x0, x15
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #6
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v1, v1, v2
	ld1r.16b	{ v2 }, [x8]
	orr.16b	v7, v2, v1
	add.16b	v7, v7, v4
	bif.16b	v1, v7, v2
	stur	b1, [x3, #6]
	mov	b2, v1[1]
	stur	b2, [x22, #6]
	mov	b2, v1[2]
	mov	b7, v1[3]
	ldr	x2, [sp, #584]                  ; 8-byte Folded Reload
	stur	b2, [x2, #6]
	stur	b7, [x7, #6]
	mov	x16, x7
	mov	b2, v1[4]
	stur	b2, [x5, #6]
	mov	b2, v1[5]
	mov	b7, v1[6]
	ldr	x13, [sp, #456]                 ; 8-byte Folded Reload
	stur	b2, [x13, #6]
	stur	b7, [x6, #6]
	mov	b2, v1[7]
	stur	b2, [x27, #6]
	mov	b2, v1[8]
	mov	b7, v1[9]
	stur	b2, [x19, #6]
	ldr	x5, [sp, #512]                  ; 8-byte Folded Reload
	stur	b7, [x5, #6]
	mov	b2, v1[10]
	ldr	x7, [sp, #560]                  ; 8-byte Folded Reload
	stur	b2, [x7, #6]
	mov	b2, v1[11]
	mov	b7, v1[12]
	ldr	x20, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x20, #6]
	stur	b7, [x17, #6]
	mov	b2, v1[13]
	stur	b2, [x26, #6]
	mov	b2, v1[14]
	mov	b1, v1[15]
	ldp	x27, x19, [sp, #432]            ; 16-byte Folded Reload
	stur	b2, [x27, #6]
	stur	b1, [x4, #6]
	ldr	x10, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b1, [x10, #7]
	ldr	x3, [sp, #480]                  ; 8-byte Folded Reload
	add	x9, x3, #7
	ld1.b	{ v1 }[1], [x9]
	mov	x12, x1
	add	x9, x1, #7
	ld1.b	{ v1 }[2], [x9]
	add	x9, x19, #7
	ld1.b	{ v1 }[3], [x9]
	ldr	x22, [sp, #544]                 ; 8-byte Folded Reload
	add	x9, x22, #7
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #7
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #7
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #7
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x11, #7]
	add	x9, x24, #7
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #7
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #7
	ld1.b	{ v2 }[3], [x9]
	add	x9, x14, #7
	ld1.b	{ v2 }[4], [x9]
	ldr	x15, [sp, #568]                 ; 8-byte Folded Reload
	add	x9, x15, #7
	ld1.b	{ v2 }[5], [x9]
	add	x9, x0, #7
	ld1.b	{ v2 }[6], [x9]
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	add	x9, x1, #7
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v7, v1
	add.16b	v2, v2, v17
	bif.16b	v1, v2, v7
	ldr	x6, [sp, #576]                  ; 8-byte Folded Reload
	stur	b1, [x6, #7]
	mov	b2, v1[1]
	ldr	x9, [sp, #528]                  ; 8-byte Folded Reload
	stur	b2, [x9, #7]
	mov	b2, v1[2]
	stur	b2, [x2, #7]
	mov	b2, v1[3]
	stur	b2, [x16, #7]
	mov	b2, v1[4]
	ldr	x16, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x16, #7]
	mov	b2, v1[5]
	stur	b2, [x13, #7]
	mov	b2, v1[6]
	ldr	x13, [sp, #464]                 ; 8-byte Folded Reload
	stur	b2, [x13, #7]
	mov	b2, v1[7]
	ldr	x9, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x9, #7]
	mov	b2, v1[8]
	ldr	x9, [sp, #400]                  ; 8-byte Folded Reload
	stur	b2, [x9, #7]
	mov	b2, v1[9]
	stur	b2, [x5, #7]
	mov	b2, v1[10]
	stur	b2, [x7, #7]
	mov	b2, v1[11]
	stur	b2, [x20, #7]
	mov	b2, v1[12]
	stur	b2, [x17, #7]
	mov	b2, v1[13]
	stur	b2, [x26, #7]
	mov	x30, x26
	mov	b2, v1[14]
	stur	b2, [x27, #7]
	mov	b1, v1[15]
	stur	b1, [x4, #7]
	ldr	b1, [x10, #8]
	add	x9, x3, #8
	ld1.b	{ v1 }[1], [x9]
	add	x9, x12, #8
	mov	x10, x12
	ld1.b	{ v1 }[2], [x9]
	add	x9, x19, #8
	ld1.b	{ v1 }[3], [x9]
	add	x9, x22, #8
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #8
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #8
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #8
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x11, #8]
	add	x9, x24, #8
	ld1.b	{ v2 }[1], [x9]
	ldr	x9, [sp, #472]                  ; 8-byte Folded Reload
	add	x9, x9, #8
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #8
	ld1.b	{ v2 }[3], [x9]
	mov	x12, x14
	add	x9, x14, #8
	ld1.b	{ v2 }[4], [x9]
	mov	x17, x15
	add	x9, x15, #8
	ld1.b	{ v2 }[5], [x9]
	add	x9, x0, #8
	ld1.b	{ v2 }[6], [x9]
	mov	x2, x1
	add	x9, x1, #8
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v1, v1, v2
	ld1r.16b	{ v2 }, [x8]
	orr.16b	v7, v2, v1
	add.16b	v7, v7, v22
	bif.16b	v1, v7, v2
	stur	b1, [x6, #8]
	mov	b2, v1[1]
	ldr	x20, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x20, #8]
	mov	b2, v1[2]
	mov	b7, v1[3]
	ldr	x15, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x15, #8]
	ldr	x14, [sp, #376]                 ; 8-byte Folded Reload
	stur	b7, [x14, #8]
	mov	b2, v1[4]
	stur	b2, [x16, #8]
	mov	b2, v1[5]
	mov	b7, v1[6]
	ldr	x11, [sp, #456]                 ; 8-byte Folded Reload
	stur	b2, [x11, #8]
	mov	x5, x13
	stur	b7, [x13, #8]
	mov	b2, v1[7]
	ldr	x6, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x6, #8]
	mov	b2, v1[8]
	mov	b7, v1[9]
	ldr	x7, [sp, #400]                  ; 8-byte Folded Reload
	stur	b2, [x7, #8]
	ldr	x26, [sp, #512]                 ; 8-byte Folded Reload
	stur	b7, [x26, #8]
	mov	b2, v1[10]
	ldr	x3, [sp, #560]                  ; 8-byte Folded Reload
	stur	b2, [x3, #8]
	mov	b2, v1[11]
	mov	b7, v1[12]
	ldr	x22, [sp, #592]                 ; 8-byte Folded Reload
	stur	b2, [x22, #8]
	ldr	x9, [sp, #520]                  ; 8-byte Folded Reload
	stur	b7, [x9, #8]
	mov	b2, v1[13]
	stur	b2, [x30, #8]
	mov	b2, v1[14]
	mov	b1, v1[15]
	stur	b2, [x27, #8]
	stur	b1, [x4, #8]
	ldr	x13, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b1, [x13, #9]
	ldp	x30, x1, [sp, #472]             ; 16-byte Folded Reload
	add	x9, x1, #9
	ld1.b	{ v1 }[1], [x9]
	add	x9, x10, #9
	ld1.b	{ v1 }[2], [x9]
	add	x9, x19, #9
	ld1.b	{ v1 }[3], [x9]
	ldr	x9, [sp, #544]                  ; 8-byte Folded Reload
	add	x9, x9, #9
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #9
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #9
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #9
	ld1.b	{ v1 }[7], [x9]
	ldr	x4, [sp, #424]                  ; 8-byte Folded Reload
	ldur	b2, [x4, #9]
	add	x9, x24, #9
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #9
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #9
	ld1.b	{ v2 }[3], [x9]
	add	x9, x12, #9
	ld1.b	{ v2 }[4], [x9]
	add	x9, x17, #9
	ld1.b	{ v2 }[5], [x9]
	add	x9, x0, #9
	mov	x28, x0
	ld1.b	{ v2 }[6], [x9]
	add	x9, x2, #9
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v7, v1
	add.16b	v2, v2, v26
	bif.16b	v1, v2, v7
	ldr	x17, [sp, #576]                 ; 8-byte Folded Reload
	stur	b1, [x17, #9]
	mov	b2, v1[1]
	stur	b2, [x20, #9]
	mov	b2, v1[2]
	stur	b2, [x15, #9]
	mov	b2, v1[3]
	stur	b2, [x14, #9]
	mov	x24, x14
	mov	b2, v1[4]
	stur	b2, [x16, #9]
	mov	b2, v1[5]
	stur	b2, [x11, #9]
	mov	b2, v1[6]
	stur	b2, [x5, #9]
	mov	b2, v1[7]
	stur	b2, [x6, #9]
	mov	b2, v1[8]
	stur	b2, [x7, #9]
	mov	x6, x7
	mov	b2, v1[9]
	stur	b2, [x26, #9]
	mov	b2, v1[10]
	stur	b2, [x3, #9]
	mov	x7, x3
	mov	b2, v1[11]
	stur	b2, [x22, #9]
	mov	b2, v1[12]
	ldr	x3, [sp, #520]                  ; 8-byte Folded Reload
	stur	b2, [x3, #9]
	mov	b2, v1[13]
	ldr	x5, [sp, #504]                  ; 8-byte Folded Reload
	stur	b2, [x5, #9]
	mov	b2, v1[14]
	stur	b2, [x27, #9]
	mov	b1, v1[15]
	ldr	x22, [sp, #336]                 ; 8-byte Folded Reload
	stur	b1, [x22, #9]
	ldr	b1, [x13, #10]
	add	x9, x1, #10
	ld1.b	{ v1 }[1], [x9]
	add	x9, x10, #10
	ld1.b	{ v1 }[2], [x9]
	add	x9, x19, #10
	mov	x23, x19
	ld1.b	{ v1 }[3], [x9]
	ldr	x9, [sp, #544]                  ; 8-byte Folded Reload
	add	x9, x9, #10
	ld1.b	{ v1 }[4], [x9]
	ldr	x9, [sp, #416]                  ; 8-byte Folded Reload
	add	x9, x9, #10
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #10
	ld1.b	{ v1 }[6], [x9]
	ldr	x12, [sp, #384]                 ; 8-byte Folded Reload
	add	x9, x12, #10
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x4, #10]
	ldr	x14, [sp, #360]                 ; 8-byte Folded Reload
	add	x9, x14, #10
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #10
	mov	x19, x30
	ld1.b	{ v2 }[2], [x9]
	add	x9, x21, #10
	ld1.b	{ v2 }[3], [x9]
	ldr	x1, [sp, #448]                  ; 8-byte Folded Reload
	add	x9, x1, #10
	ld1.b	{ v2 }[4], [x9]
	ldr	x0, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x0, #10
	ld1.b	{ v2 }[5], [x9]
	mov	x15, x28
	add	x9, x28, #10
	ld1.b	{ v2 }[6], [x9]
	mov	x16, x2
	add	x9, x2, #10
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v1, v1, v2
	ld1r.16b	{ v2 }, [x8]
	orr.16b	v7, v2, v1
	add.16b	v7, v7, v5
	bif.16b	v1, v7, v2
	mov	x27, x17
	stur	b1, [x17, #10]
	mov	b2, v1[1]
	stur	b2, [x20, #10]
	mov	b2, v1[2]
	mov	b7, v1[3]
	ldr	x2, [sp, #584]                  ; 8-byte Folded Reload
	stur	b2, [x2, #10]
	mov	x11, x24
	stur	b7, [x24, #10]
	mov	b2, v1[4]
	ldr	x24, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x24, #10]
	mov	b2, v1[5]
	mov	b7, v1[6]
	ldp	x13, x25, [sp, #456]            ; 16-byte Folded Reload
	stur	b2, [x13, #10]
	stur	b7, [x25, #10]
	mov	b2, v1[7]
	ldr	x28, [sp, #552]                 ; 8-byte Folded Reload
	stur	b2, [x28, #10]
	mov	b2, v1[8]
	mov	b7, v1[9]
	mov	x30, x6
	stur	b2, [x6, #10]
	stur	b7, [x26, #10]
	mov	b2, v1[10]
	stur	b2, [x7, #10]
	mov	b2, v1[11]
	mov	b7, v1[12]
	ldr	x4, [sp, #592]                  ; 8-byte Folded Reload
	stur	b2, [x4, #10]
	stur	b7, [x3, #10]
	mov	x17, x3
	mov	b2, v1[13]
	mov	x3, x5
	stur	b2, [x5, #10]
	mov	b2, v1[14]
	mov	b1, v1[15]
	ldr	x6, [sp, #432]                  ; 8-byte Folded Reload
	stur	b2, [x6, #10]
	stur	b1, [x22, #10]
	ldr	x9, [sp, #536]                  ; 8-byte Folded Reload
	ldr	b1, [x9, #11]
	ldr	x10, [sp, #480]                 ; 8-byte Folded Reload
	add	x9, x10, #11
	ld1.b	{ v1 }[1], [x9]
	ldr	x20, [sp, #368]                 ; 8-byte Folded Reload
	add	x9, x20, #11
	ld1.b	{ v1 }[2], [x9]
	add	x9, x23, #11
	ld1.b	{ v1 }[3], [x9]
	ldr	x21, [sp, #544]                 ; 8-byte Folded Reload
	add	x9, x21, #11
	ld1.b	{ v1 }[4], [x9]
	ldr	x23, [sp, #416]                 ; 8-byte Folded Reload
	add	x9, x23, #11
	ld1.b	{ v1 }[5], [x9]
	ldr	x9, [sp, #392]                  ; 8-byte Folded Reload
	add	x9, x9, #11
	ld1.b	{ v1 }[6], [x9]
	add	x9, x12, #11
	ld1.b	{ v1 }[7], [x9]
	ldr	x9, [sp, #424]                  ; 8-byte Folded Reload
	ldur	b2, [x9, #11]
	add	x9, x14, #11
	ld1.b	{ v2 }[1], [x9]
	add	x9, x19, #11
	mov	x14, x19
	ld1.b	{ v2 }[2], [x9]
	ldr	x9, [sp, #352]                  ; 8-byte Folded Reload
	add	x9, x9, #11
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #11
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #11
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #11
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #11
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v7, v1
	add.16b	v2, v2, v18
	bif.16b	v1, v2, v7
	stur	b1, [x27, #11]
	mov	b2, v1[1]
	ldr	x12, [sp, #528]                 ; 8-byte Folded Reload
	stur	b2, [x12, #11]
	mov	b2, v1[2]
	stur	b2, [x2, #11]
	mov	x27, x2
	mov	b2, v1[3]
	stur	b2, [x11, #11]
	mov	x2, x11
	mov	b2, v1[4]
	stur	b2, [x24, #11]
	mov	b2, v1[5]
	stur	b2, [x13, #11]
	mov	b2, v1[6]
	stur	b2, [x25, #11]
	mov	x13, x25
	mov	b2, v1[7]
	stur	b2, [x28, #11]
	mov	b2, v1[8]
	stur	b2, [x30, #11]
	mov	b2, v1[9]
	mov	x5, x26
	stur	b2, [x26, #11]
	mov	b2, v1[10]
	stur	b2, [x7, #11]
	mov	b2, v1[11]
	stur	b2, [x4, #11]
	mov	b2, v1[12]
	stur	b2, [x17, #11]
	mov	b2, v1[13]
	mov	x26, x3
	stur	b2, [x3, #11]
	mov	b2, v1[14]
	stur	b2, [x6, #11]
	mov	b1, v1[15]
	stur	b1, [x22, #11]
	ldr	x30, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b1, [x30, #12]
	add	x9, x10, #12
	ld1.b	{ v1 }[1], [x9]
	add	x9, x20, #12
	ld1.b	{ v1 }[2], [x9]
	ldr	x19, [sp, #440]                 ; 8-byte Folded Reload
	add	x9, x19, #12
	ld1.b	{ v1 }[3], [x9]
	add	x9, x21, #12
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #12
	ld1.b	{ v1 }[5], [x9]
	ldp	x28, x25, [sp, #384]            ; 16-byte Folded Reload
	add	x9, x25, #12
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #12
	ld1.b	{ v1 }[7], [x9]
	ldr	x11, [sp, #424]                 ; 8-byte Folded Reload
	ldur	b2, [x11, #12]
	ldp	x10, x24, [sp, #352]            ; 16-byte Folded Reload
	add	x9, x24, #12
	ld1.b	{ v2 }[1], [x9]
	add	x9, x14, #12
	ld1.b	{ v2 }[2], [x9]
	add	x9, x10, #12
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #12
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #12
	ld1.b	{ v2 }[5], [x9]
	add	x9, x15, #12
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #12
	ld1.b	{ v2 }[7], [x9]
	zip1.2d	v1, v1, v2
	ld1r.16b	{ v2 }, [x8]
	orr.16b	v7, v2, v1
	add.16b	v7, v7, v23
	bif.16b	v1, v7, v2
	ldr	x3, [sp, #576]                  ; 8-byte Folded Reload
	stur	b1, [x3, #12]
	mov	b2, v1[1]
	stur	b2, [x12, #12]
	mov	b2, v1[2]
	mov	b7, v1[3]
	stur	b2, [x27, #12]
	mov	x27, x2
	stur	b7, [x2, #12]
	mov	b2, v1[4]
	ldr	x14, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x14, #12]
	mov	b2, v1[5]
	mov	b7, v1[6]
	ldr	x15, [sp, #456]                 ; 8-byte Folded Reload
	stur	b2, [x15, #12]
	stur	b7, [x13, #12]
	mov	b2, v1[7]
	ldr	x2, [sp, #552]                  ; 8-byte Folded Reload
	stur	b2, [x2, #12]
	mov	b2, v1[8]
	mov	b7, v1[9]
	ldr	x12, [sp, #400]                 ; 8-byte Folded Reload
	stur	b2, [x12, #12]
	stur	b7, [x5, #12]
	mov	b2, v1[10]
	stur	b2, [x7, #12]
	mov	b2, v1[11]
	mov	b7, v1[12]
	stur	b2, [x4, #12]
	stur	b7, [x17, #12]
	mov	b2, v1[13]
	stur	b2, [x26, #12]
	mov	b2, v1[14]
	mov	b1, v1[15]
	stur	b2, [x6, #12]
	mov	x5, x6
	stur	b1, [x22, #12]
	ldr	b1, [x30, #13]
	ldp	x30, x17, [sp, #472]            ; 16-byte Folded Reload
	add	x9, x17, #13
	ld1.b	{ v1 }[1], [x9]
	add	x9, x20, #13
	ld1.b	{ v1 }[2], [x9]
	add	x9, x19, #13
	ld1.b	{ v1 }[3], [x9]
	add	x9, x21, #13
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #13
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #13
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #13
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x11, #13]
	add	x9, x24, #13
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #13
	ld1.b	{ v2 }[2], [x9]
	mov	x6, x10
	add	x9, x10, #13
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #13
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #13
	ld1.b	{ v2 }[5], [x9]
	ldr	x10, [sp, #344]                 ; 8-byte Folded Reload
	add	x9, x10, #13
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #13
	ld1.b	{ v2 }[7], [x9]
	ld1r.16b	{ v7 }, [x8]
	zip1.2d	v1, v1, v2
	orr.16b	v2, v7, v1
	add.16b	v2, v2, v27
	bif.16b	v1, v2, v7
	stur	b1, [x3, #13]
	mov	b2, v1[1]
	ldr	x3, [sp, #528]                  ; 8-byte Folded Reload
	stur	b2, [x3, #13]
	mov	b2, v1[2]
	ldr	x26, [sp, #584]                 ; 8-byte Folded Reload
	stur	b2, [x26, #13]
	mov	b2, v1[3]
	stur	b2, [x27, #13]
	mov	b2, v1[4]
	stur	b2, [x14, #13]
	mov	b2, v1[5]
	stur	b2, [x15, #13]
	mov	b2, v1[6]
	stur	b2, [x13, #13]
	mov	b2, v1[7]
	stur	b2, [x2, #13]
	mov	x13, x2
	mov	b2, v1[8]
	stur	b2, [x12, #13]
	mov	x14, x12
	mov	b2, v1[9]
	ldr	x9, [sp, #512]                  ; 8-byte Folded Reload
	stur	b2, [x9, #13]
	mov	b2, v1[10]
	ldr	x27, [sp, #560]                 ; 8-byte Folded Reload
	stur	b2, [x27, #13]
	mov	b2, v1[11]
	stur	b2, [x4, #13]
	mov	b2, v1[12]
	ldr	x2, [sp, #520]                  ; 8-byte Folded Reload
	stur	b2, [x2, #13]
	mov	b2, v1[13]
	ldr	x4, [sp, #504]                  ; 8-byte Folded Reload
	stur	b2, [x4, #13]
	mov	b2, v1[14]
	stur	b2, [x5, #13]
	mov	b1, v1[15]
	stur	b1, [x22, #13]
	ldr	x12, [sp, #536]                 ; 8-byte Folded Reload
	ldr	b1, [x12, #14]
	add	x9, x17, #14
	ld1.b	{ v1 }[1], [x9]
	add	x9, x20, #14
	ld1.b	{ v1 }[2], [x9]
	add	x9, x19, #14
	ld1.b	{ v1 }[3], [x9]
	add	x9, x21, #14
	ld1.b	{ v1 }[4], [x9]
	add	x9, x23, #14
	ld1.b	{ v1 }[5], [x9]
	add	x9, x25, #14
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #14
	ld1.b	{ v1 }[7], [x9]
	ldur	b2, [x11, #14]
	mov	x25, x11
	add	x9, x24, #14
	mov	x22, x24
	ld1.b	{ v2 }[1], [x9]
	add	x9, x30, #14
	ld1.b	{ v2 }[2], [x9]
	add	x9, x6, #14
	ld1.b	{ v2 }[3], [x9]
	add	x9, x1, #14
	ld1.b	{ v2 }[4], [x9]
	add	x9, x0, #14
	ld1.b	{ v2 }[5], [x9]
	add	x9, x10, #14
	ld1.b	{ v2 }[6], [x9]
	add	x9, x16, #14
	mov	x28, x16
	ld1.b	{ v2 }[7], [x9]
	ldr	b7, [x12, #15]
	add	x9, x17, #15
	zip1.2d	v1, v1, v2
	ld1r.16b	{ v2 }, [x8]
	orr.16b	v20, v2, v1
	add.16b	v3, v20, v6
	bif.16b	v1, v3, v2
	ldr	x30, [sp, #576]                 ; 8-byte Folded Reload
	stur	b1, [x30, #14]
	mov	b2, v1[1]
	mov	b3, v1[2]
	stur	b2, [x3, #14]
	mov	x17, x26
	stur	b3, [x26, #14]
	mov	b2, v1[3]
	ldr	x26, [sp, #376]                 ; 8-byte Folded Reload
	stur	b2, [x26, #14]
	mov	b2, v1[4]
	mov	b3, v1[5]
	ldr	x24, [sp, #496]                 ; 8-byte Folded Reload
	stur	b2, [x24, #14]
	stur	b3, [x15, #14]
	mov	b2, v1[6]
	ldr	x11, [sp, #464]                 ; 8-byte Folded Reload
	stur	b2, [x11, #14]
	mov	b2, v1[7]
	mov	b3, v1[8]
	stur	b2, [x13, #14]
	stur	b3, [x14, #14]
	mov	b2, v1[9]
	ldr	x16, [sp, #512]                 ; 8-byte Folded Reload
	stur	b2, [x16, #14]
	mov	b2, v1[10]
	mov	b3, v1[11]
	stur	b2, [x27, #14]
	ldr	x23, [sp, #592]                 ; 8-byte Folded Reload
	stur	b3, [x23, #14]
	mov	b2, v1[12]
	stur	b2, [x2, #14]
	mov	b2, v1[13]
	mov	b3, v1[14]
	stur	b2, [x4, #14]
	stur	b3, [x5, #14]
	mov	b1, v1[15]
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	stur	b1, [x0, #14]
	ld1.b	{ v7 }[1], [x9]
	add	x9, x20, #15
	ld1.b	{ v7 }[2], [x9]
	add	x9, x19, #15
	ld1.b	{ v7 }[3], [x9]
	add	x9, x21, #15
	ld1.b	{ v7 }[4], [x9]
	ldr	x9, [sp, #416]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v7 }[5], [x9]
	ldr	x9, [sp, #392]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v7 }[6], [x9]
	ldr	x9, [sp, #384]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v7 }[7], [x9]
	ldur	b1, [x25, #15]
	add	x9, x22, #15
	ld1.b	{ v1 }[1], [x9]
	ldr	x9, [sp, #472]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v1 }[2], [x9]
	add	x9, x6, #15
	ld1.b	{ v1 }[3], [x9]
	add	x9, x1, #15
	ld1.b	{ v1 }[4], [x9]
	ldr	x9, [sp, #568]                  ; 8-byte Folded Reload
	add	x9, x9, #15
	ld1.b	{ v1 }[5], [x9]
	add	x9, x10, #15
	ld1.b	{ v1 }[6], [x9]
	add	x9, x28, #15
	ld1.b	{ v1 }[7], [x9]
	ldr	x9, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x10, [sp, #224]                 ; 8-byte Folded Reload
	ld1r.16b	{ v2 }, [x8]
	zip1.2d	v1, v7, v1
	orr.16b	v3, v2, v1
	add.16b	v3, v3, v19
	bif.16b	v1, v3, v2
	stur	b1, [x30, #15]
	ldr	x19, [sp, #296]                 ; 8-byte Folded Reload
	mov	b2, v1[1]
	stur	b2, [x3, #15]
	mov	b2, v1[2]
	stur	b2, [x17, #15]
	mov	b2, v1[3]
	stur	b2, [x26, #15]
	mov	b2, v1[4]
	stur	b2, [x24, #15]
	mov	b2, v1[5]
	stur	b2, [x15, #15]
	mov	b2, v1[6]
	stur	b2, [x11, #15]
	mov	b2, v1[7]
	stur	b2, [x13, #15]
	mov	b2, v1[8]
	stur	b2, [x14, #15]
	mov	b2, v1[9]
	stur	b2, [x16, #15]
	mov	b2, v1[10]
	stur	b2, [x27, #15]
	mov	b2, v1[11]
	stur	b2, [x23, #15]
	mov	b2, v1[12]
	stur	b2, [x2, #15]
	mov	b2, v1[13]
	stur	b2, [x4, #15]
	mov	b2, v1[14]
	stur	b2, [x5, #15]
	mov	b1, v1[15]
	stur	b1, [x0, #15]
	add	x9, x9, #16
	cmp	x9, x10
	b.ne	LBB20_41
; %bb.42:                               ;   in Loop: Header=BB20_3 Depth=1
	ldp	x6, x5, [sp, #80]               ; 16-byte Folded Reload
	cmp	x5, x10
	ldp	x22, x20, [sp, #64]             ; 16-byte Folded Reload
	ldr	x25, [sp, #288]                 ; 8-byte Folded Reload
	ldr	x27, [sp, #232]                 ; 8-byte Folded Reload
	ldr	x23, [sp, #56]                  ; 8-byte Folded Reload
	ldr	x26, [sp, #600]                 ; 8-byte Folded Reload
	ldp	x24, x21, [sp, #304]            ; 16-byte Folded Reload
	b.eq	LBB20_2
; %bb.43:                               ;   in Loop: Header=BB20_3 Depth=1
	tbnz	w5, #3, LBB20_37
; %bb.44:                               ;   in Loop: Header=BB20_3 Depth=1
	ldr	x9, [sp, #616]                  ; 8-byte Folded Reload
	add	x3, x9, x10
	ldp	x20, x6, [sp, #72]              ; 16-byte Folded Reload
	ldp	x23, x22, [sp, #56]             ; 16-byte Folded Reload
	b	LBB20_10
LBB20_45:
	add	sp, sp, #624
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            ; 16-byte Folded Reload
	ret
	.loh AdrpLdr	Lloh98, Lloh99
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
	tbz	w9, #0, LBB21_4
; %bb.3:
	ldr	x9, [x0]
	ldr	x8, [x9, w8, uxtw]
LBB21_4:
Ltmp87:
	blr	x8
Ltmp88:
; %bb.5:
	ldr	x0, [x19]
	str	xzr, [x19]
	cbz	x0, LBB21_7
; %bb.6:
	bl	__ZNSt3__115__thread_structD1Ev
	bl	__ZdlPv
LBB21_7:
	mov	x0, x19
	bl	__ZdlPv
	mov	x0, #0                          ; =0x0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
LBB21_8:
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
GCC_except_table21:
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
	cbz	x19, LBB22_4
; %bb.1:
	mov	x20, x0
	ldr	x0, [x19]
	str	xzr, [x19]
	cbz	x0, LBB22_3
; %bb.2:
	bl	__ZNSt3__115__thread_structD1Ev
	bl	__ZdlPv
LBB22_3:
	mov	x0, x19
	bl	__ZdlPv
	mov	x0, x20
LBB22_4:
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
	cbz	x0, LBB23_2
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
LBB23_2:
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
