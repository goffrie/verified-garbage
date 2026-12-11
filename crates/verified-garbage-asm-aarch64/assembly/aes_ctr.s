// The functions of `src/aes_ctr.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_aes_ctr_aes:
	.cfi_startproc
	.cfi_same_value x8
	.cfi_same_value x14
	.cfi_same_value x15
	str x19, [x5, #2064]
	str x20, [x5, #2072]
	str x21, [x5, #2080]
	str x22, [x5, #2088]
	str x23, [x5, #2096]
	str x30, [x5, #2104]
	str x24, [x5, #2112]
	add x19, x0, #0
	.cfi_escape 0x10, 19, 3, 117, 144, 16
	add x20, x1, #0
	.cfi_escape 0x10, 20, 3, 117, 152, 16
	add x21, x2, #0
	.cfi_escape 0x10, 21, 3, 117, 160, 16
	add x22, x3, #0
	.cfi_escape 0x10, 22, 3, 117, 168, 16
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 117, 176, 16
	add x24, x5, #0
	.cfi_escape 0x10, 24, 3, 136, 192, 16
	cbz x23, 20f
	.cfi_escape 0x10, 30, 3, 136, 184, 16
21:
	ldr w9, [x21, #12]
	rev w9, w9
	movz x10, #1, lsl #32
	sub x10, x10, x9
	subs x11, x23, x10
	csel x10, x10, x23, hs
	str x10, [x24, #2048]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x21, #0
	add x3, x22, #0
	add x4, x10, #0
	add x5, x24, #0
	bl {vg_aes_ctr32_aes}
	ldr x9, [x24, #2048]
	sub x23, x23, x9
	lsl x9, x9, #4
	add x22, x22, x9
	ldr w9, [x21, #12]
	cbz w9, 22f
	b 23f
22:
	ldr x9, [x21, #8]
	rev x9, x9
	ldr x10, [x21, #0]
	rev x10, x10
	movz x11, #1, lsl #32
	movz x12, #0, lsl #0
	adds x9, x9, x11
	adc x10, x10, x12
	rev x9, x9
	rev x10, x10
	str x9, [x21, #8]
	str x10, [x21, #0]
23:
	cbnz x23, 21b
20:
	ldr x19, [x24, #2064]
	.cfi_restore x19
	ldr x20, [x24, #2072]
	.cfi_restore x20
	ldr x21, [x24, #2080]
	.cfi_restore x21
	ldr x22, [x24, #2088]
	.cfi_restore x22
	ldr x23, [x24, #2096]
	.cfi_restore x23
	ldr x30, [x24, #2104]
	.cfi_restore x30
	ldr x24, [x24, #2112]
	.cfi_restore x24
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x13, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v7.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	movi v23.2d, #0
	movi v24.2d, #0
	movi v25.2d, #0
	movi v26.2d, #0
	movi v27.2d, #0
	movi v28.2d, #0
	movi v29.2d, #0
	movi v30.2d, #0
	movi v31.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	ret
	.cfi_endproc
	.p2align 6

vg_aes_ctr_final_aes:
	.cfi_startproc
	.cfi_same_value x8
	.cfi_same_value x14
	.cfi_same_value x15
	sub sp, sp, #80
	.cfi_def_cfa_offset 80
	add x6, sp, #0
	str x19, [x6, #0]
	str x20, [x6, #8]
	str x21, [x6, #16]
	str x22, [x6, #24]
	str x23, [x6, #32]
	str x24, [x6, #40]
	str x30, [x6, #48]
	str x25, [x6, #56]
	add x19, x0, #0
	.cfi_offset x19, -80
	add x20, x1, #0
	.cfi_offset x20, -72
	add x21, x2, #0
	.cfi_offset x21, -64
	add x24, x5, #0
	.cfi_offset x24, -40
	add x25, x6, #0
	.cfi_offset x25, -24
	lsr x9, x4, #4
	lsl x10, x9, #4
	add x22, x3, x10
	.cfi_offset x22, -56
	sub x23, x4, x10
	.cfi_offset x23, -48
	add x4, x9, #0
	.cfi_offset x30, -32
	bl {vg_aes_ctr_aes_core}
	cbz x23, 20f
	movz x9, #0, lsl #0
	str x9, [x25, #64]
	str x9, [x25, #72]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x21, #0
	add x3, x25, #64
	movz x4, #1, lsl #0
	add x5, x24, #0
	bl {vg_aes_ctr_aes_core}
	add x9, x25, #64
21:
	ldrb w6, [x9, #0]
	ldrb w7, [x22, #0]
	eor x7, x7, x6
	strb w7, [x22, #0]
	add x9, x9, #1
	add x22, x22, #1
	sub x23, x23, #1
	cbnz x23, 21b
20:
	ldr x19, [x25, #0]
	.cfi_restore x19
	ldr x20, [x25, #8]
	.cfi_restore x20
	ldr x21, [x25, #16]
	.cfi_restore x21
	ldr x22, [x25, #24]
	.cfi_restore x22
	ldr x23, [x25, #32]
	.cfi_restore x23
	ldr x24, [x25, #40]
	.cfi_restore x24
	ldr x30, [x25, #48]
	.cfi_restore x30
	ldr x25, [x25, #56]
	.cfi_restore x25
	movz x17, #0, lsl #0
	add x16, sp, #0
	stp x17, x17, [x16, #0]
	stp x17, x17, [x16, #16]
	stp x17, x17, [x16, #32]
	stp x17, x17, [x16, #48]
	stp x17, x17, [x16, #64]
	add sp, sp, #80
	.cfi_def_cfa_offset 0
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x13, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v7.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	movi v23.2d, #0
	movi v24.2d, #0
	movi v25.2d, #0
	movi v26.2d, #0
	movi v27.2d, #0
	movi v28.2d, #0
	movi v29.2d, #0
	movi v30.2d, #0
	movi v31.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	sub sp, sp, #80
	.cfi_def_cfa_offset 80
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	str q31, [x9, #64]
	add sp, sp, #80
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_aes_ctr_neon:
	.cfi_startproc
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	str x19, [x5, #2064]
	str x20, [x5, #2072]
	str x21, [x5, #2080]
	str x22, [x5, #2088]
	str x23, [x5, #2096]
	str x30, [x5, #2104]
	str x24, [x5, #2112]
	add x19, x0, #0
	.cfi_escape 0x10, 19, 3, 117, 144, 16
	add x20, x1, #0
	.cfi_escape 0x10, 20, 3, 117, 152, 16
	add x21, x2, #0
	.cfi_escape 0x10, 21, 3, 117, 160, 16
	add x22, x3, #0
	.cfi_escape 0x10, 22, 3, 117, 168, 16
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 117, 176, 16
	add x24, x5, #0
	.cfi_escape 0x10, 24, 3, 136, 192, 16
	cbz x23, 20f
	.cfi_escape 0x10, 30, 3, 136, 184, 16
21:
	ldr w9, [x21, #12]
	rev w9, w9
	movz x10, #1, lsl #32
	sub x10, x10, x9
	subs x11, x23, x10
	csel x10, x10, x23, hs
	str x10, [x24, #2048]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x21, #0
	add x3, x22, #0
	add x4, x10, #0
	add x5, x24, #0
	bl {vg_aes_ctr32_neon}
	ldr x9, [x24, #2048]
	sub x23, x23, x9
	lsl x9, x9, #4
	add x22, x22, x9
	ldr w9, [x21, #12]
	cbz w9, 22f
	b 23f
22:
	ldr x9, [x21, #8]
	rev x9, x9
	ldr x10, [x21, #0]
	rev x10, x10
	movz x11, #1, lsl #32
	movz x12, #0, lsl #0
	adds x9, x9, x11
	adc x10, x10, x12
	rev x9, x9
	rev x10, x10
	str x9, [x21, #8]
	str x10, [x21, #0]
23:
	cbnz x23, 21b
20:
	ldr x19, [x24, #2064]
	.cfi_restore x19
	ldr x20, [x24, #2072]
	.cfi_restore x20
	ldr x21, [x24, #2080]
	.cfi_restore x21
	ldr x22, [x24, #2088]
	.cfi_restore x22
	ldr x23, [x24, #2096]
	.cfi_restore x23
	ldr x30, [x24, #2104]
	.cfi_restore x30
	ldr x24, [x24, #2112]
	.cfi_restore x24
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x8, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v7.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	movi v23.2d, #0
	movi v24.2d, #0
	movi v25.2d, #0
	movi v26.2d, #0
	movi v27.2d, #0
	movi v28.2d, #0
	movi v29.2d, #0
	movi v30.2d, #0
	movi v31.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	ret
	.cfi_endproc
	.p2align 6

vg_aes_ctr_final_neon:
	.cfi_startproc
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	sub sp, sp, #80
	.cfi_def_cfa_offset 80
	add x6, sp, #0
	str x19, [x6, #0]
	str x20, [x6, #8]
	str x21, [x6, #16]
	str x22, [x6, #24]
	str x23, [x6, #32]
	str x24, [x6, #40]
	str x30, [x6, #48]
	str x25, [x6, #56]
	add x19, x0, #0
	.cfi_offset x19, -80
	add x20, x1, #0
	.cfi_offset x20, -72
	add x21, x2, #0
	.cfi_offset x21, -64
	add x24, x5, #0
	.cfi_offset x24, -40
	add x25, x6, #0
	.cfi_offset x25, -24
	lsr x9, x4, #4
	lsl x10, x9, #4
	add x22, x3, x10
	.cfi_offset x22, -56
	sub x23, x4, x10
	.cfi_offset x23, -48
	add x4, x9, #0
	.cfi_offset x30, -32
	bl {vg_aes_ctr_neon_core}
	cbz x23, 20f
	movz x9, #0, lsl #0
	str x9, [x25, #64]
	str x9, [x25, #72]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x21, #0
	add x3, x25, #64
	movz x4, #1, lsl #0
	add x5, x24, #0
	bl {vg_aes_ctr_neon_core}
	add x9, x25, #64
21:
	ldrb w6, [x9, #0]
	ldrb w7, [x22, #0]
	eor x7, x7, x6
	strb w7, [x22, #0]
	add x9, x9, #1
	add x22, x22, #1
	sub x23, x23, #1
	cbnz x23, 21b
20:
	ldr x19, [x25, #0]
	.cfi_restore x19
	ldr x20, [x25, #8]
	.cfi_restore x20
	ldr x21, [x25, #16]
	.cfi_restore x21
	ldr x22, [x25, #24]
	.cfi_restore x22
	ldr x23, [x25, #32]
	.cfi_restore x23
	ldr x24, [x25, #40]
	.cfi_restore x24
	ldr x30, [x25, #48]
	.cfi_restore x30
	ldr x25, [x25, #56]
	.cfi_restore x25
	movz x17, #0, lsl #0
	add x16, sp, #0
	stp x17, x17, [x16, #0]
	stp x17, x17, [x16, #16]
	stp x17, x17, [x16, #32]
	stp x17, x17, [x16, #48]
	stp x17, x17, [x16, #64]
	add sp, sp, #80
	.cfi_def_cfa_offset 0
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x8, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v7.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	movi v23.2d, #0
	movi v24.2d, #0
	movi v25.2d, #0
	movi v26.2d, #0
	movi v27.2d, #0
	movi v28.2d, #0
	movi v29.2d, #0
	movi v30.2d, #0
	movi v31.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	sub sp, sp, #80
	.cfi_def_cfa_offset 80
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	str q31, [x9, #64]
	add sp, sp, #80
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_aes_ctr:
	.cfi_startproc
	.cfi_same_value x7
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	str x19, [x5, #2064]
	str x20, [x5, #2072]
	str x21, [x5, #2080]
	str x22, [x5, #2088]
	str x23, [x5, #2096]
	str x30, [x5, #2104]
	str x24, [x5, #2112]
	add x19, x0, #0
	.cfi_escape 0x10, 19, 3, 117, 144, 16
	add x20, x1, #0
	.cfi_escape 0x10, 20, 3, 117, 152, 16
	add x21, x2, #0
	.cfi_escape 0x10, 21, 3, 117, 160, 16
	add x22, x3, #0
	.cfi_escape 0x10, 22, 3, 117, 168, 16
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 117, 176, 16
	add x24, x5, #0
	.cfi_escape 0x10, 24, 3, 136, 192, 16
	cbz x23, 20f
	.cfi_escape 0x10, 30, 3, 136, 184, 16
21:
	ldr w9, [x21, #12]
	rev w9, w9
	movz x10, #1, lsl #32
	sub x10, x10, x9
	subs x11, x23, x10
	csel x10, x10, x23, hs
	str x10, [x24, #2048]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x21, #0
	add x3, x22, #0
	add x4, x10, #0
	add x5, x24, #0
	bl {vg_aes_ctr32}
	ldr x9, [x24, #2048]
	sub x23, x23, x9
	lsl x9, x9, #4
	add x22, x22, x9
	ldr w9, [x21, #12]
	cbz w9, 22f
	b 23f
22:
	ldr x9, [x21, #8]
	rev x9, x9
	ldr x10, [x21, #0]
	rev x10, x10
	movz x11, #1, lsl #32
	movz x12, #0, lsl #0
	adds x9, x9, x11
	adc x10, x10, x12
	rev x9, x9
	rev x10, x10
	str x9, [x21, #8]
	str x10, [x21, #0]
23:
	cbnz x23, 21b
20:
	ldr x19, [x24, #2064]
	.cfi_restore x19
	ldr x20, [x24, #2072]
	.cfi_restore x20
	ldr x21, [x24, #2080]
	.cfi_restore x21
	ldr x22, [x24, #2088]
	.cfi_restore x22
	ldr x23, [x24, #2096]
	.cfi_restore x23
	ldr x30, [x24, #2104]
	.cfi_restore x30
	ldr x24, [x24, #2112]
	.cfi_restore x24
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x8, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	movi v23.2d, #0
	movi v24.2d, #0
	movi v25.2d, #0
	movi v26.2d, #0
	movi v27.2d, #0
	movi v28.2d, #0
	movi v29.2d, #0
	movi v30.2d, #0
	movi v31.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	ret
	.cfi_endproc
	.p2align 6

vg_aes_ctr_final:
	.cfi_startproc
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	sub sp, sp, #80
	.cfi_def_cfa_offset 80
	add x6, sp, #0
	str x19, [x6, #0]
	str x20, [x6, #8]
	str x21, [x6, #16]
	str x22, [x6, #24]
	str x23, [x6, #32]
	str x24, [x6, #40]
	str x30, [x6, #48]
	str x25, [x6, #56]
	add x19, x0, #0
	.cfi_offset x19, -80
	add x20, x1, #0
	.cfi_offset x20, -72
	add x21, x2, #0
	.cfi_offset x21, -64
	add x24, x5, #0
	.cfi_offset x24, -40
	add x25, x6, #0
	.cfi_offset x25, -24
	lsr x9, x4, #4
	lsl x10, x9, #4
	add x22, x3, x10
	.cfi_offset x22, -56
	sub x23, x4, x10
	.cfi_offset x23, -48
	add x4, x9, #0
	.cfi_offset x30, -32
	bl {vg_aes_ctr_core}
	cbz x23, 20f
	movz x9, #0, lsl #0
	str x9, [x25, #64]
	str x9, [x25, #72]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x21, #0
	add x3, x25, #64
	movz x4, #1, lsl #0
	add x5, x24, #0
	bl {vg_aes_ctr_core}
	add x9, x25, #64
21:
	ldrb w6, [x9, #0]
	ldrb w7, [x22, #0]
	eor x7, x7, x6
	strb w7, [x22, #0]
	add x9, x9, #1
	add x22, x22, #1
	sub x23, x23, #1
	cbnz x23, 21b
20:
	ldr x19, [x25, #0]
	.cfi_restore x19
	ldr x20, [x25, #8]
	.cfi_restore x20
	ldr x21, [x25, #16]
	.cfi_restore x21
	ldr x22, [x25, #24]
	.cfi_restore x22
	ldr x23, [x25, #32]
	.cfi_restore x23
	ldr x24, [x25, #40]
	.cfi_restore x24
	ldr x30, [x25, #48]
	.cfi_restore x30
	ldr x25, [x25, #56]
	.cfi_restore x25
	movz x17, #0, lsl #0
	add x16, sp, #0
	stp x17, x17, [x16, #0]
	stp x17, x17, [x16, #16]
	stp x17, x17, [x16, #32]
	stp x17, x17, [x16, #48]
	stp x17, x17, [x16, #64]
	add sp, sp, #80
	.cfi_def_cfa_offset 0
	movz x1, #0, lsl #0
	movz x2, #0, lsl #0
	movz x3, #0, lsl #0
	movz x4, #0, lsl #0
	movz x5, #0, lsl #0
	movz x6, #0, lsl #0
	movz x7, #0, lsl #0
	movz x8, #0, lsl #0
	movz x9, #0, lsl #0
	movz x10, #0, lsl #0
	movz x11, #0, lsl #0
	movz x12, #0, lsl #0
	movz x16, #0, lsl #0
	movz x17, #0, lsl #0
	movi v0.2d, #0
	movi v1.2d, #0
	movi v2.2d, #0
	movi v3.2d, #0
	movi v4.2d, #0
	movi v5.2d, #0
	movi v6.2d, #0
	movi v16.2d, #0
	movi v17.2d, #0
	movi v18.2d, #0
	movi v19.2d, #0
	movi v20.2d, #0
	movi v21.2d, #0
	movi v22.2d, #0
	movi v23.2d, #0
	movi v24.2d, #0
	movi v25.2d, #0
	movi v26.2d, #0
	movi v27.2d, #0
	movi v28.2d, #0
	movi v29.2d, #0
	movi v30.2d, #0
	movi v31.2d, #0
	tst x1, x1
	movz x0, #0, lsl #0
	sub sp, sp, #80
	.cfi_def_cfa_offset 80
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	str q31, [x9, #64]
	add sp, sp, #80
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
