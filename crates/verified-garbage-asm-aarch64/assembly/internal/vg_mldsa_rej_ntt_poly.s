// The functions of `src/internal/vg_mldsa_rej_ntt_poly.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_mldsa_rej_ntt_poly:
	.cfi_startproc
	str x25, [x2, #2016]
	str x26, [x2, #2024]
	str x27, [x2, #2032]
	str x30, [x2, #2040]
	add x25, x2, #0
	.cfi_escape 0x10, 25, 3, 137, 224, 15
	add x26, x1, #0
	.cfi_escape 0x10, 26, 3, 137, 232, 15
	movz x27, #0, lsl #0
	.cfi_escape 0x10, 27, 3, 137, 240, 15
	add x3, x0, #0
	movz x4, #34, lsl #0
	movz x9, #0, lsl #0
	stp x9, x9, [x25, #0]
	stp x9, x9, [x25, #16]
	stp x9, x9, [x25, #32]
	stp x9, x9, [x25, #48]
	stp x9, x9, [x25, #64]
	stp x9, x9, [x25, #80]
	stp x9, x9, [x25, #96]
	stp x9, x9, [x25, #112]
	stp x9, x9, [x25, #128]
	stp x9, x9, [x25, #144]
	stp x9, x9, [x25, #160]
	stp x9, x9, [x25, #176]
	str x9, [x25, #192]
	add x0, x25, #0
	movz x1, #168, lsl #0
	movz x2, #0, lsl #0
	add x5, x25, #200
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_undefined x30
	bl {vg_keccak_absorb_scratch}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_escape 0x10, 25, 3, 137, 224, 15
	.cfi_escape 0x10, 26, 3, 137, 232, 15
	.cfi_escape 0x10, 27, 3, 137, 240, 15
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 137, 248, 15
	add x2, x0, #0
	add x0, x25, #0
	movz x1, #168, lsl #0
	movz x3, #31, lsl #0
	add x4, x25, #200
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_undefined x30
	bl {vg_keccak_pad_scratch}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_escape 0x10, 25, 3, 137, 224, 15
	.cfi_escape 0x10, 26, 3, 137, 232, 15
	.cfi_escape 0x10, 27, 3, 137, 240, 15
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 137, 248, 15
	add x0, x25, #0
	movz x1, #168, lsl #0
	movz x2, #0, lsl #0
	add x3, x25, #840
	movz x4, #1008, lsl #0
	add x5, x25, #200
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x21
	.cfi_undefined x22
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_undefined x30
	bl {vg_keccak_squeeze_scratch}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_escape 0x10, 25, 3, 137, 224, 15
	.cfi_escape 0x10, 26, 3, 137, 232, 15
	.cfi_escape 0x10, 27, 3, 137, 240, 15
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 137, 248, 15
	movz x9, #0, lsl #0
	add x3, x26, #0
	movz x4, #256, lsl #0
20:
	str w9, [x3, #0]
	add x3, x3, #4
	sub x4, x4, #1
	cbnz x4, 20b
	add x2, x25, #840
	add x3, x26, #0
	movz x4, #256, lsl #0
	movz x5, #336, lsl #0
	movz x9, #57345, lsl #0
	movk x9, #127, lsl #16
	movz x10, #127, lsl #0
21:
	ldrb w6, [x2, #0]
	ldrb w7, [x2, #1]
	ldrb w8, [x2, #2]
	add x2, x2, #3
	sub x5, x5, #1
	and x8, x8, x10
	lsl x8, x8, #16
	lsl x7, x7, #8
	add x11, x6, x7
	add x11, x11, x8
	cbz x4, 22f
	sub x13, x11, x9
	lsr x14, x13, #63
	str w11, [x3, #0]
	lsl x15, x14, #2
	add x3, x3, x15
	sub x4, x4, x14
22:
	cbnz x5, 21b
	sub x0, x4, #1
	lsr x0, x0, #63
	ldr x30, [x25, #2040]
	.cfi_restore x30
	ldr x26, [x25, #2024]
	.cfi_restore x26
	ldr x27, [x25, #2032]
	.cfi_restore x27
	ldr x25, [x25, #2016]
	.cfi_restore x25
	ret
	.cfi_endproc
	.p2align 6
