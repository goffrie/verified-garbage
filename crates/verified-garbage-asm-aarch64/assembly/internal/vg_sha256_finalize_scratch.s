// The functions of `src/internal/vg_sha256_finalize_scratch.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_sha256_finalize_scratch:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	str x19, [x3, #112]
	str x20, [x3, #120]
	str x21, [x3, #128]
	str x22, [x3, #136]
	str x23, [x3, #144]
	str x24, [x3, #152]
	add x19, x0, #0
	.cfi_escape 0x10, 19, 3, 115, 240, 0
	add x20, x3, #0
	.cfi_escape 0x10, 20, 3, 132, 248, 0
	add x21, x2, #0
	.cfi_escape 0x10, 21, 3, 132, 128, 1
	add x22, x1, #0
	.cfi_escape 0x10, 22, 3, 132, 136, 1
	movz x9, #63, lsl #0
	and x23, x22, x9
	.cfi_escape 0x10, 23, 3, 132, 144, 1
	movz x9, #128, lsl #0
	add x12, x19, x23
	strb w9, [x12, #32]
	add x23, x23, #1
	add x24, x23, #7
	.cfi_escape 0x10, 24, 3, 132, 152, 1
	lsr x24, x24, #6
	.cfi_escape 0x10, 19, 3, 132, 240, 0
	.cfi_offset x30, -16
20:
	movz x11, #64, lsl #0
	cbz x24, 21f
	b 22f
21:
	movz x11, #56, lsl #0
22:
	movz x9, #0, lsl #0
	sub x11, x11, x23
	lsr x13, x11, #3
	cbz x13, 23f
24:
	add x12, x19, x23
	str x9, [x12, #32]
	add x23, x23, #8
	sub x11, x11, #8
	lsr x13, x11, #3
	cbnz x13, 24b
23:
	cbz x11, 25f
26:
	add x12, x19, x23
	strb w9, [x12, #32]
	add x23, x23, #1
	sub x11, x11, #1
	cbnz x11, 26b
25:
	cbz x24, 27f
	b 28f
27:
	add x9, x22, x22
	add x9, x9, x9
	add x9, x9, x9
	rev x9, x9
	str x9, [x19, #88]
28:
	add x1, x19, #32
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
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
	bl {vg_sha256_compress}
	.cfi_escape 0x10, 19, 3, 132, 240, 0
	.cfi_escape 0x10, 20, 3, 132, 248, 0
	.cfi_escape 0x10, 21, 3, 132, 128, 1
	.cfi_escape 0x10, 22, 3, 132, 136, 1
	.cfi_escape 0x10, 23, 3, 132, 144, 1
	.cfi_escape 0x10, 24, 3, 132, 152, 1
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	movz x23, #0, lsl #0
	sub x24, x24, #1
	cbz x24, 20b
	ldr q0, [x19, #0]
	ldr q1, [x19, #16]
	rev32 v0.16b, v0.16b
	rev32 v1.16b, v1.16b
	str q0, [x21, #0]
	str q1, [x21, #16]
	ldr x19, [x20, #112]
	.cfi_restore x19
	ldr x21, [x20, #128]
	.cfi_restore x21
	ldr x22, [x20, #136]
	.cfi_restore x22
	ldr x23, [x20, #144]
	.cfi_restore x23
	ldr x24, [x20, #152]
	.cfi_restore x24
	ldr x20, [x20, #120]
	.cfi_restore x20
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	ret
	.cfi_endproc
	.p2align 6
