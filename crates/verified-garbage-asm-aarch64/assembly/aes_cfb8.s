// The functions of `src/aes_cfb8.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_aes_cfb8_encrypt_aes:
	.cfi_startproc
	.cfi_same_value x5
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
	ldr x9, [x21, #0]
	str x9, [x24, #2048]
	ldr x9, [x21, #8]
	str x9, [x24, #2056]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x24, #2048
	movz x3, #1, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks_aes}
	ldrb w9, [x22, #0]
	ldrb w10, [x24, #2048]
	eor x9, x9, x10
	strb w9, [x22, #0]
	ldr x10, [x21, #0]
	ldr x11, [x21, #8]
	extr x12, x11, x10, #8
	extr x13, x9, x11, #8
	str x12, [x21, #0]
	str x13, [x21, #8]
	add x22, x22, #1
	sub x23, x23, #1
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
	tst x1, x1
	movz x0, #0, lsl #0
	ret
	.cfi_endproc
	.p2align 6

vg_aes_cfb8_decrypt_aes:
	.cfi_startproc
	.cfi_same_value x5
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
	ldr x9, [x21, #0]
	str x9, [x24, #2048]
	ldr x9, [x21, #8]
	str x9, [x24, #2056]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x24, #2048
	movz x3, #1, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks_aes}
	ldrb w9, [x22, #0]
	ldrb w10, [x24, #2048]
	eor x10, x10, x9
	strb w10, [x22, #0]
	ldr x10, [x21, #0]
	ldr x11, [x21, #8]
	extr x12, x11, x10, #8
	extr x13, x9, x11, #8
	str x12, [x21, #0]
	str x13, [x21, #8]
	add x22, x22, #1
	sub x23, x23, #1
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
	tst x1, x1
	movz x0, #0, lsl #0
	ret
	.cfi_endproc
	.p2align 6

vg_aes_cfb8_encrypt_neon:
	.cfi_startproc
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
	.cfi_escape 0x10, 19, 3, 136, 144, 16
	.cfi_escape 0x10, 20, 3, 136, 152, 16
	.cfi_escape 0x10, 21, 3, 136, 160, 16
	.cfi_escape 0x10, 22, 3, 136, 168, 16
	.cfi_escape 0x10, 23, 3, 136, 176, 16
	.cfi_escape 0x10, 30, 3, 136, 184, 16
21:
	ldr x9, [x21, #0]
	str x9, [x24, #2048]
	ldr x9, [x21, #8]
	str x9, [x24, #2056]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x24, #2048
	movz x3, #1, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks_neon}
	ldrb w9, [x22, #0]
	ldrb w10, [x24, #2048]
	eor x9, x9, x10
	strb w9, [x22, #0]
	ldr x10, [x21, #0]
	ldr x11, [x21, #8]
	extr x12, x11, x10, #8
	extr x13, x9, x11, #8
	str x12, [x21, #0]
	str x13, [x21, #8]
	add x22, x22, #1
	sub x23, x23, #1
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

vg_aes_cfb8_decrypt_neon:
	.cfi_startproc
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
	.cfi_escape 0x10, 19, 3, 136, 144, 16
	.cfi_escape 0x10, 20, 3, 136, 152, 16
	.cfi_escape 0x10, 21, 3, 136, 160, 16
	.cfi_escape 0x10, 22, 3, 136, 168, 16
	.cfi_escape 0x10, 23, 3, 136, 176, 16
	.cfi_escape 0x10, 30, 3, 136, 184, 16
21:
	ldr x9, [x21, #0]
	str x9, [x24, #2048]
	ldr x9, [x21, #8]
	str x9, [x24, #2056]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x24, #2048
	movz x3, #1, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks_neon}
	ldrb w9, [x22, #0]
	ldrb w10, [x24, #2048]
	eor x10, x10, x9
	strb w10, [x22, #0]
	ldr x10, [x21, #0]
	ldr x11, [x21, #8]
	extr x12, x11, x10, #8
	extr x13, x9, x11, #8
	str x12, [x21, #0]
	str x13, [x21, #8]
	add x22, x22, #1
	sub x23, x23, #1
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

vg_aes_cfb8_encrypt:
	.cfi_startproc
	.cfi_same_value x5
	.cfi_same_value x7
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
	ldr x9, [x21, #0]
	str x9, [x24, #2048]
	ldr x9, [x21, #8]
	str x9, [x24, #2056]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x24, #2048
	movz x3, #1, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks}
	ldrb w9, [x22, #0]
	ldrb w10, [x24, #2048]
	eor x9, x9, x10
	strb w9, [x22, #0]
	ldr x10, [x21, #0]
	ldr x11, [x21, #8]
	extr x12, x11, x10, #8
	extr x13, x9, x11, #8
	str x12, [x21, #0]
	str x13, [x21, #8]
	add x22, x22, #1
	sub x23, x23, #1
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
	movz x6, #0, lsl #0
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

vg_aes_cfb8_decrypt:
	.cfi_startproc
	.cfi_same_value x5
	.cfi_same_value x7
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
	ldr x9, [x21, #0]
	str x9, [x24, #2048]
	ldr x9, [x21, #8]
	str x9, [x24, #2056]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x24, #2048
	movz x3, #1, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks}
	ldrb w9, [x22, #0]
	ldrb w10, [x24, #2048]
	eor x10, x10, x9
	strb w10, [x22, #0]
	ldr x10, [x21, #0]
	ldr x11, [x21, #8]
	extr x12, x11, x10, #8
	extr x13, x9, x11, #8
	str x12, [x21, #0]
	str x13, [x21, #8]
	add x22, x22, #1
	sub x23, x23, #1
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
	movz x6, #0, lsl #0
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
