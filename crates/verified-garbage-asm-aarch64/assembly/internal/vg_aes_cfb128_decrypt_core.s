// The functions of `src/internal/vg_aes_cfb128_decrypt_core.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_aes_cfb128_decrypt_core:
	.cfi_startproc
	.cfi_same_value x5
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x11
	.cfi_same_value x12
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
	sub x9, x23, #4
	lsr x9, x9, #63
	cbnz x9, 21f
	.cfi_escape 0x10, 30, 3, 136, 184, 16
22:
	ldr x9, [x22, #0]
	str x9, [x24, #2120]
	ldr x9, [x22, #8]
	str x9, [x24, #2128]
	ldr x9, [x22, #16]
	str x9, [x24, #2136]
	ldr x9, [x22, #24]
	str x9, [x24, #2144]
	ldr x9, [x22, #32]
	str x9, [x24, #2152]
	ldr x9, [x22, #40]
	str x9, [x24, #2160]
	ldr x9, [x22, #48]
	str x9, [x24, #2048]
	ldr x9, [x22, #56]
	str x9, [x24, #2056]
	ldr x9, [x24, #2120]
	str x9, [x22, #16]
	ldr x9, [x24, #2128]
	str x9, [x22, #24]
	ldr x9, [x24, #2136]
	str x9, [x22, #32]
	ldr x9, [x24, #2144]
	str x9, [x22, #40]
	ldr x9, [x24, #2152]
	str x9, [x22, #48]
	ldr x9, [x24, #2160]
	str x9, [x22, #56]
	ldr x9, [x21, #0]
	str x9, [x22, #0]
	ldr x9, [x21, #8]
	str x9, [x22, #8]
	add x0, x19, #0
	add x1, x20, #0
	add x2, x22, #0
	movz x3, #4, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks}
	ldr x9, [x22, #0]
	ldr x10, [x24, #2120]
	eor x9, x9, x10
	str x9, [x22, #0]
	ldr x9, [x22, #8]
	ldr x10, [x24, #2128]
	eor x9, x9, x10
	str x9, [x22, #8]
	ldr x9, [x22, #16]
	ldr x10, [x24, #2136]
	eor x9, x9, x10
	str x9, [x22, #16]
	ldr x9, [x22, #24]
	ldr x10, [x24, #2144]
	eor x9, x9, x10
	str x9, [x22, #24]
	ldr x9, [x22, #32]
	ldr x10, [x24, #2152]
	eor x9, x9, x10
	str x9, [x22, #32]
	ldr x9, [x22, #40]
	ldr x10, [x24, #2160]
	eor x9, x9, x10
	str x9, [x22, #40]
	ldr x9, [x22, #48]
	ldr x10, [x24, #2048]
	eor x9, x9, x10
	str x9, [x22, #48]
	ldr x9, [x22, #56]
	ldr x10, [x24, #2056]
	eor x9, x9, x10
	str x9, [x22, #56]
	ldr x9, [x24, #2048]
	str x9, [x21, #0]
	ldr x9, [x24, #2056]
	str x9, [x21, #8]
	add x22, x22, #64
	sub x23, x23, #4
	sub x9, x23, #4
	lsr x9, x9, #63
	cbz x9, 22b
21:
	cbz x23, 23f
24:
	add x0, x19, #0
	add x1, x20, #0
	add x2, x21, #0
	movz x3, #1, lsl #0
	add x4, x24, #0
	bl {vg_aes_encrypt_blocks}
	ldr x9, [x22, #0]
	ldr x10, [x21, #0]
	eor x9, x9, x10
	str x9, [x22, #0]
	ldr x9, [x22, #8]
	ldr x10, [x21, #8]
	eor x9, x9, x10
	str x9, [x22, #8]
	ldr x9, [x21, #0]
	ldr x10, [x22, #0]
	eor x9, x9, x10
	str x9, [x21, #0]
	ldr x9, [x21, #8]
	ldr x10, [x22, #8]
	eor x9, x9, x10
	str x9, [x21, #8]
	add x22, x22, #16
	sub x23, x23, #1
	cbnz x23, 24b
23:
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
	ret
	.cfi_endproc
	.p2align 6
