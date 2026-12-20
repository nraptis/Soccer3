	.build_version macos, 26, 0	sdk_version 26, 5
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_MakeGeneric                    ; -- Begin function MakeGeneric
	.p2align	2
_MakeGeneric:                           ; @MakeGeneric
	.cfi_startproc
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
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	mov	w0, #64                         ; =0x40
	bl	__Znwm
	mov	w8, w21
	mov	w9, w20
	mov	w10, #63                        ; =0x3f
	movk	w10, #8, lsl #16
	str	w10, [x0, #8]
Lloh0:
	adrp	x10, __ZTV15FlameToadCipher@GOTPAGE
Lloh1:
	ldr	x10, [x10, __ZTV15FlameToadCipher@GOTPAGEOFF]
	add	x10, x10, #16
	str	x10, [x0]
	stp	x8, x9, [x0, #16]
	ldp	q0, q1, [x19]
	stp	q0, q1, [x0, #32]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN15FlameToadCipherD1Ev       ; -- Begin function _ZN15FlameToadCipherD1Ev
	.weak_def_can_be_hidden	__ZN15FlameToadCipherD1Ev
	.p2align	2
__ZN15FlameToadCipherD1Ev:              ; @_ZN15FlameToadCipherD1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN15FlameToadCipherD0Ev       ; -- Begin function _ZN15FlameToadCipherD0Ev
	.weak_def_can_be_hidden	__ZN15FlameToadCipherD0Ev
	.p2align	2
__ZN15FlameToadCipherD0Ev:              ; @_ZN15FlameToadCipherD0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK15FlameToadCipher8SealDataEPKhPhS2_mP15CipherErrorCode ; -- Begin function _ZNK15FlameToadCipher8SealDataEPKhPhS2_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK15FlameToadCipher8SealDataEPKhPhS2_mP15CipherErrorCode
	.p2align	2
__ZNK15FlameToadCipher8SealDataEPKhPhS2_mP15CipherErrorCode: ; @_ZNK15FlameToadCipher8SealDataEPKhPhS2_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK15FlameToadCipher5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNK15FlameToadCipher10UnsealDataEPKhPhS2_mP15CipherErrorCode ; -- Begin function _ZNK15FlameToadCipher10UnsealDataEPKhPhS2_mP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK15FlameToadCipher10UnsealDataEPKhPhS2_mP15CipherErrorCode
	.p2align	2
__ZNK15FlameToadCipher10UnsealDataEPKhPhS2_mP15CipherErrorCode: ; @_ZNK15FlameToadCipher10UnsealDataEPKhPhS2_mP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	b	__ZNK15FlameToadCipher5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZN15FlameToadCipher4ZeroEv
lCPI5_0:
	.quad	0                               ; 0x0
	.quad	1                               ; 0x1
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN15FlameToadCipher4ZeroEv
	.weak_def_can_be_hidden	__ZN15FlameToadCipher4ZeroEv
	.p2align	2
__ZN15FlameToadCipher4ZeroEv:           ; @_ZN15FlameToadCipher4ZeroEv
	.cfi_startproc
; %bb.0:
Lloh2:
	adrp	x8, lCPI5_0@PAGE
Lloh3:
	ldr	q0, [x8, lCPI5_0@PAGEOFF]
	movi.2d	v1, #0000000000000000
	stp	q0, q1, [x0, #16]
	str	q1, [x0, #48]
	ret
	.loh AdrpLdr	Lloh2, Lloh3
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK15FlameToadCipher5ApplyILb0EEEbPKhPhmP15CipherErrorCode
lCPI6_0:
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
lCPI6_1:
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
lCPI6_2:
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
lCPI6_3:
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
	.globl	__ZNK15FlameToadCipher5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK15FlameToadCipher5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK15FlameToadCipher5ApplyILb0EEEbPKhPhmP15CipherErrorCode: ; @_ZNK15FlameToadCipher5ApplyILb0EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB6_20
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB6_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB6_23
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB6_22
LBB6_4:
	ldr	x14, [x0, #16]
	cmp	x14, #7
	b.hi	LBB6_6
; %bb.5:
	ldr	x13, [x0, #24]
	cmp	x13, #7
	ccmp	x14, x13, #4, ls
	b.ne	LBB6_8
LBB6_6:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB6_23
; %bb.7:
	mov	w8, #6                          ; =0x6
	b	LBB6_22
LBB6_8:
	cbz	x1, LBB6_13
; %bb.9:
	cbz	x2, LBB6_13
; %bb.10:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB6_15
; %bb.11:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB6_23
; %bb.12:
	mov	w8, #3                          ; =0x3
	b	LBB6_22
LBB6_13:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB6_23
; %bb.14:
	mov	w8, #2                          ; =0x2
	b	LBB6_22
LBB6_15:
	mov	x8, #0                          ; =0x0
	lsr	x12, x3, #6
	ldp	x9, x10, [x0, #32]
	udiv	x11, x9, x12
	msub	x9, x11, x12, x9
	lsl	x9, x9, #6
	udiv	x11, x10, x12
	msub	x10, x11, x12, x10
	lsl	x10, x10, #6
	ldp	x11, x15, [x0, #48]
	udiv	x16, x11, x12
	msub	x11, x16, x12, x11
	lsl	x11, x11, #6
	udiv	x16, x15, x12
	msub	x12, x16, x12, x15
	lsl	x12, x12, #6
	mov	w15, #1                         ; =0x1
	lsl	w16, w15, w14
	lsl	w15, w15, w13
	orr	w15, w15, w16
	eor	w16, w15, #0xff
	dup.16b	v0, w14
	neg	w14, w16
	and	w14, w16, w14
Lloh4:
	adrp	x16, lCPI6_0@PAGE
Lloh5:
	ldr	q1, [x16, lCPI6_0@PAGEOFF]
	sub.16b	v0, v1, v0
	dup.16b	v3, w13
Lloh6:
	adrp	x13, lCPI6_1@PAGE
Lloh7:
	ldr	q4, [x13, lCPI6_1@PAGEOFF]
	dup.16b	v1, w15
	dup.16b	v2, w14
	sub.16b	v3, v4, v3
	mvn.16b	v4, v1
Lloh8:
	adrp	x13, lCPI6_2@PAGE
Lloh9:
	ldr	q5, [x13, lCPI6_2@PAGEOFF]
Lloh10:
	adrp	x13, lCPI6_3@PAGE
Lloh11:
	ldr	q6, [x13, lCPI6_3@PAGEOFF]
	b	LBB6_17
LBB6_16:                                ;   in Loop: Header=BB6_17 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB6_20
LBB6_17:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_19 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB6_16
; %bb.18:                               ;   in Loop: Header=BB6_17 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB6_19:                                ;   Parent Loop BB6_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v5
	ushl.16b	v20, v20, v3
	and.16b	v20, v20, v6
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v5
	ushl.16b	v20, v20, v3
	and.16b	v20, v20, v6
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v5
	ushl.16b	v21, v21, v3
	and.16b	v21, v21, v6
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v1
	cmeq.16b	v20, v20, v1
	and.16b	v20, v20, v2
	eor.16b	v7, v20, v7
	and.16b	v7, v7, v4
	orr.16b	v20, v16, v1
	add.16b	v7, v7, v20
	mov.16b	v20, v1
	bsl.16b	v20, v16, v7
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v5
	ushl.16b	v25, v25, v3
	and.16b	v25, v25, v6
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v1
	cmeq.16b	v24, v24, v1
	and.16b	v24, v24, v2
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v4
	orr.16b	v24, v17, v1
	add.16b	v7, v7, v24
	mov.16b	v21, v1
	bsl.16b	v21, v17, v7
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v5
	ushl.16b	v25, v25, v3
	and.16b	v25, v25, v6
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v1
	cmeq.16b	v24, v24, v1
	and.16b	v24, v24, v2
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v4
	orr.16b	v24, v18, v1
	add.16b	v7, v7, v24
	mov.16b	v22, v1
	bsl.16b	v22, v18, v7
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v5
	ushl.16b	v25, v25, v3
	and.16b	v25, v25, v6
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v1
	cmeq.16b	v24, v24, v1
	and.16b	v24, v24, v2
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v4
	orr.16b	v24, v19, v1
	add.16b	v7, v7, v24
	mov.16b	v23, v1
	bsl.16b	v23, v19, v7
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB6_19
	b	LBB6_16
LBB6_20:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB6_23
; %bb.21:
	mov	w8, #0                          ; =0x0
LBB6_22:
	str	w8, [x4]
LBB6_23:
	ret
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpAdrp	Lloh8, Lloh10
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdrp	Lloh6, Lloh8
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpLdr	Lloh4, Lloh5
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function _ZNK15FlameToadCipher5ApplyILb1EEEbPKhPhmP15CipherErrorCode
lCPI7_0:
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
lCPI7_1:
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
lCPI7_2:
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
lCPI7_3:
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
	.globl	__ZNK15FlameToadCipher5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.weak_def_can_be_hidden	__ZNK15FlameToadCipher5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.p2align	2
__ZNK15FlameToadCipher5ApplyILb1EEEbPKhPhmP15CipherErrorCode: ; @_ZNK15FlameToadCipher5ApplyILb1EEEbPKhPhmP15CipherErrorCode
	.cfi_startproc
; %bb.0:
	cbz	x3, LBB7_20
; %bb.1:
	tst	x3, #0x3f
	b.eq	LBB7_4
; %bb.2:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB7_23
; %bb.3:
	mov	w8, #1                          ; =0x1
	b	LBB7_22
LBB7_4:
	ldr	x14, [x0, #16]
	cmp	x14, #7
	b.hi	LBB7_6
; %bb.5:
	ldr	x13, [x0, #24]
	cmp	x13, #7
	ccmp	x14, x13, #4, ls
	b.ne	LBB7_8
LBB7_6:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB7_23
; %bb.7:
	mov	w8, #6                          ; =0x6
	b	LBB7_22
LBB7_8:
	cbz	x1, LBB7_13
; %bb.9:
	cbz	x2, LBB7_13
; %bb.10:
	sub	x8, x2, x1
	subs	x9, x1, x2
	csel	x8, x9, x8, hi
	cmp	x8, x3
	b.hs	LBB7_15
; %bb.11:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB7_23
; %bb.12:
	mov	w8, #3                          ; =0x3
	b	LBB7_22
LBB7_13:
	mov	w0, #0                          ; =0x0
	cbz	x4, LBB7_23
; %bb.14:
	mov	w8, #2                          ; =0x2
	b	LBB7_22
LBB7_15:
	mov	x8, #0                          ; =0x0
	lsr	x12, x3, #6
	ldp	x9, x10, [x0, #32]
	udiv	x11, x9, x12
	msub	x9, x11, x12, x9
	lsl	x9, x9, #6
	udiv	x11, x10, x12
	msub	x10, x11, x12, x10
	lsl	x10, x10, #6
	ldp	x11, x15, [x0, #48]
	udiv	x16, x11, x12
	msub	x11, x16, x12, x11
	lsl	x11, x11, #6
	udiv	x16, x15, x12
	msub	x12, x16, x12, x15
	lsl	x12, x12, #6
	mov	w15, #1                         ; =0x1
	lsl	w16, w15, w14
	lsl	w15, w15, w13
	orr	w15, w15, w16
	eor	w16, w15, #0xff
	dup.16b	v0, w14
	neg	w14, w16
	and	w14, w16, w14
Lloh12:
	adrp	x16, lCPI7_0@PAGE
Lloh13:
	ldr	q1, [x16, lCPI7_0@PAGEOFF]
	sub.16b	v0, v1, v0
	dup.16b	v3, w13
Lloh14:
	adrp	x13, lCPI7_1@PAGE
Lloh15:
	ldr	q4, [x13, lCPI7_1@PAGEOFF]
	dup.16b	v1, w15
	dup.16b	v2, w14
	sub.16b	v3, v4, v3
	mvn.16b	v4, v1
Lloh16:
	adrp	x13, lCPI7_2@PAGE
Lloh17:
	ldr	q5, [x13, lCPI7_2@PAGEOFF]
Lloh18:
	adrp	x13, lCPI7_3@PAGE
Lloh19:
	ldr	q6, [x13, lCPI7_3@PAGEOFF]
	b	LBB7_17
LBB7_16:                                ;   in Loop: Header=BB7_17 Depth=1
	add	x9, x9, x13
	cmp	x9, x3
	csel	x9, xzr, x9, eq
	add	x10, x10, x13
	cmp	x10, x3
	csel	x10, xzr, x10, eq
	add	x11, x11, x13
	cmp	x11, x3
	csel	x11, xzr, x11, eq
	add	x12, x12, x13
	cmp	x12, x3
	csel	x12, xzr, x12, eq
	add	x8, x13, x8
	cmp	x8, x3
	b.hs	LBB7_20
LBB7_17:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_19 Depth 2
	sub	x13, x3, x8
	sub	x14, x3, x9
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x10
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x11
	cmp	x14, x13
	csel	x13, x14, x13, lo
	sub	x14, x3, x12
	cmp	x14, x13
	csel	x13, x14, x13, lo
	cbz	x13, LBB7_16
; %bb.18:                               ;   in Loop: Header=BB7_17 Depth=1
	mov	x14, #0                         ; =0x0
	add	x15, x1, x8
	add	x16, x2, x8
	add	x17, x1, x9
	add	x0, x1, x10
	add	x5, x1, x12
	add	x6, x1, x11
LBB7_19:                                ;   Parent Loop BB7_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x7, x15, x14
	ld4.16b	{ v16, v17, v18, v19 }, [x7]
	add	x7, x17, x14
	ldp	q7, q20, [x7]
	ushl.16b	v21, v7, v0
	and.16b	v21, v21, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v21
	ushl.16b	v21, v20, v0
	and.16b	v21, v21, v5
	ushl.16b	v20, v20, v3
	and.16b	v20, v20, v6
	orr.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	ldp	q20, q21, [x7, #32]
	ushl.16b	v22, v20, v0
	and.16b	v22, v22, v5
	ushl.16b	v20, v20, v3
	and.16b	v20, v20, v6
	orr.16b	v20, v20, v22
	ushl.16b	v22, v21, v0
	and.16b	v22, v22, v5
	ushl.16b	v21, v21, v3
	and.16b	v21, v21, v6
	orr.16b	v21, v21, v22
	addp.16b	v20, v20, v21
	addp.16b	v7, v7, v20
	and.16b	v20, v7, v1
	cmeq.16b	v20, v20, v1
	and.16b	v20, v20, v2
	eor.16b	v7, v20, v7
	and.16b	v7, v7, v4
	and.16b	v20, v16, v4
	sub.16b	v7, v20, v7
	mov.16b	v20, v1
	bsl.16b	v20, v16, v7
	add	x7, x0, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v5
	ushl.16b	v25, v25, v3
	and.16b	v25, v25, v6
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v1
	cmeq.16b	v24, v24, v1
	and.16b	v24, v24, v2
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v4
	and.16b	v24, v17, v4
	sub.16b	v7, v24, v7
	mov.16b	v21, v1
	bsl.16b	v21, v17, v7
	add	x7, x6, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v5
	ushl.16b	v25, v25, v3
	and.16b	v25, v25, v6
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v1
	cmeq.16b	v24, v24, v1
	and.16b	v24, v24, v2
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v4
	and.16b	v24, v18, v4
	sub.16b	v7, v24, v7
	mov.16b	v22, v1
	bsl.16b	v22, v18, v7
	add	x7, x5, x14
	ldp	q7, q24, [x7]
	ushl.16b	v25, v7, v0
	and.16b	v25, v25, v5
	ushl.16b	v7, v7, v3
	and.16b	v7, v7, v6
	orr.16b	v7, v7, v25
	ushl.16b	v25, v24, v0
	and.16b	v25, v25, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	ldp	q24, q25, [x7, #32]
	ushl.16b	v26, v24, v0
	and.16b	v26, v26, v5
	ushl.16b	v24, v24, v3
	and.16b	v24, v24, v6
	orr.16b	v24, v24, v26
	ushl.16b	v26, v25, v0
	and.16b	v26, v26, v5
	ushl.16b	v25, v25, v3
	and.16b	v25, v25, v6
	orr.16b	v25, v25, v26
	addp.16b	v24, v24, v25
	addp.16b	v7, v7, v24
	and.16b	v24, v7, v1
	cmeq.16b	v24, v24, v1
	and.16b	v24, v24, v2
	eor.16b	v7, v24, v7
	and.16b	v7, v7, v4
	and.16b	v24, v19, v4
	sub.16b	v7, v24, v7
	mov.16b	v23, v1
	bsl.16b	v23, v19, v7
	add	x7, x16, x14
	st4.16b	{ v20, v21, v22, v23 }, [x7]
	add	x14, x14, #64
	cmp	x14, x13
	b.lo	LBB7_19
	b	LBB7_16
LBB7_20:
	mov	w0, #1                          ; =0x1
	cbz	x4, LBB7_23
; %bb.21:
	mov	w8, #0                          ; =0x0
LBB7_22:
	str	w8, [x4]
LBB7_23:
	ret
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpAdrp	Lloh16, Lloh18
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpAdrp	Lloh14, Lloh16
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__const
	.globl	__ZTV15FlameToadCipher          ; @_ZTV15FlameToadCipher
	.weak_def_can_be_hidden	__ZTV15FlameToadCipher
	.p2align	3, 0x0
__ZTV15FlameToadCipher:
	.quad	0
	.quad	__ZTI15FlameToadCipher
	.quad	__ZN15FlameToadCipherD1Ev
	.quad	__ZN15FlameToadCipherD0Ev
	.quad	__ZNK15FlameToadCipher8SealDataEPKhPhS2_mP15CipherErrorCode
	.quad	__ZNK15FlameToadCipher10UnsealDataEPKhPhS2_mP15CipherErrorCode
	.quad	__ZN15FlameToadCipher4ZeroEv

	.private_extern	__ZTI15FlameToadCipher  ; @_ZTI15FlameToadCipher
	.globl	__ZTI15FlameToadCipher
	.weak_definition	__ZTI15FlameToadCipher
	.p2align	3, 0x0
__ZTI15FlameToadCipher:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS15FlameToadCipher-9223372036854775808
	.quad	__ZTI6Cipher

	.private_extern	__ZTS15FlameToadCipher  ; @_ZTS15FlameToadCipher
	.section	__TEXT,__const
	.globl	__ZTS15FlameToadCipher
	.weak_definition	__ZTS15FlameToadCipher
__ZTS15FlameToadCipher:
	.asciz	"15FlameToadCipher"

	.private_extern	__ZTI6Cipher            ; @_ZTI6Cipher
	.section	__DATA,__const
	.globl	__ZTI6Cipher
	.weak_definition	__ZTI6Cipher
	.p2align	3, 0x0
__ZTI6Cipher:
	.quad	__ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	__ZTS6Cipher-9223372036854775808

	.private_extern	__ZTS6Cipher            ; @_ZTS6Cipher
	.section	__TEXT,__const
	.globl	__ZTS6Cipher
	.weak_definition	__ZTS6Cipher
__ZTS6Cipher:
	.asciz	"6Cipher"

.subsections_via_symbols
