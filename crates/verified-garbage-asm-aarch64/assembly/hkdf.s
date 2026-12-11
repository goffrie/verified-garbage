// The functions of `src/hkdf.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_hkdf_key:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	sub sp, sp, #3408
	.cfi_def_cfa_offset 3424
	ldr x16, [x3, #0]
	add x3, x1, #0
	add x9, x0, #0
	add x0, x2, #0
	add x1, x2, #192
	add x2, x9, #0
	add x4, sp, #0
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
	.cfi_offset x30, -16
	blr x16
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	add sp, sp, #3408
	.cfi_def_cfa_offset 16
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #3440
	.cfi_def_cfa_offset 3440
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #53, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	add sp, sp, #3440
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_hkdf_extract:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	sub sp, sp, #3824
	.cfi_def_cfa_offset 3840
	add x9, sp, #0
	str x19, [x9, #0]
	str x20, [x9, #8]
	str x21, [x9, #16]
	str x22, [x9, #24]
	add x19, x2, #0
	.cfi_offset x19, -3840
	add x20, x3, #0
	.cfi_offset x20, -3832
	add x21, x4, #0
	.cfi_offset x21, -3824
	add x22, x6, #0
	.cfi_offset x22, -3816
	add x2, x0, #0
	add x3, x1, #0
	add x0, sp, #32
	add x1, sp, #224
	add x4, sp, #416
	ldr x16, [x22, #0]
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	blr x16
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	add x0, sp, #32
	ldr x1, [x22, #40]
	add x2, x19, #0
	add x3, x20, #0
	add x4, sp, #416
	ldr x16, [x22, #8]
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	blr x16
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	add x0, sp, #32
	add x1, sp, #224
	ldr x2, [x22, #40]
	add x2, x2, x20
	add x3, x21, #0
	add x4, sp, #416
	ldr x16, [x22, #16]
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	blr x16
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	add x9, sp, #0
	ldr x19, [x9, #0]
	.cfi_restore x19
	ldr x20, [x9, #8]
	.cfi_restore x20
	ldr x21, [x9, #16]
	.cfi_restore x21
	ldr x22, [x9, #24]
	.cfi_restore x22
	add sp, sp, #3824
	.cfi_def_cfa_offset 16
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #3856
	.cfi_def_cfa_offset 3856
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #60, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	add sp, sp, #3856
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_hkdf_expand:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	sub sp, sp, #2208
	.cfi_def_cfa_offset 2224
	add x9, sp, #0
	str x19, [x9, #0]
	str x20, [x9, #8]
	str x21, [x9, #16]
	str x22, [x9, #24]
	str x23, [x9, #32]
	str x24, [x9, #40]
	str x25, [x9, #48]
	str x26, [x9, #56]
	add x19, x0, #0
	.cfi_offset x19, -2224
	add x20, x1, #0
	.cfi_offset x20, -2216
	add x21, x2, #0
	.cfi_offset x21, -2208
	add x22, x3, #0
	.cfi_offset x22, -2200
	add x23, x4, #0
	.cfi_offset x23, -2192
	add x24, x5, #0
	.cfi_offset x24, -2184
	movz x25, #1, lsl #0
	.cfi_offset x25, -2176
	movz x26, #0, lsl #0
	.cfi_offset x26, -2168
	cbnz x23, 20f
	b 21f
20:
	.cfi_offset x30, -16
22:
	ldr x9, [x19, #0]
	str x9, [sp, #64]
	ldr x9, [x19, #8]
	str x9, [sp, #72]
	ldr x9, [x19, #16]
	str x9, [sp, #80]
	ldr x9, [x19, #24]
	str x9, [sp, #88]
	ldr x9, [x19, #32]
	str x9, [sp, #96]
	ldr x9, [x19, #40]
	str x9, [sp, #104]
	ldr x9, [x19, #48]
	str x9, [sp, #112]
	ldr x9, [x19, #56]
	str x9, [sp, #120]
	add x0, sp, #64
	ldr x1, [x24, #40]
	add x2, sp, #256
	add x3, x26, #0
	add x4, sp, #336
	ldr x16, [x24, #8]
	.cfi_undefined x27
	.cfi_undefined x28
	blr x16
	.cfi_restore x27
	.cfi_restore x28
	add x0, sp, #64
	ldr x1, [x24, #40]
	add x1, x1, x26
	add x2, x20, #0
	add x3, x21, #0
	add x4, sp, #336
	ldr x16, [x24, #8]
	.cfi_undefined x27
	.cfi_undefined x28
	blr x16
	.cfi_restore x27
	.cfi_restore x28
	add x2, sp, #320
	strb w25, [x2, #0]
	add x0, sp, #64
	ldr x1, [x24, #40]
	add x1, x1, x26
	add x1, x1, x21
	movz x3, #1, lsl #0
	add x4, sp, #336
	ldr x16, [x24, #8]
	.cfi_undefined x27
	.cfi_undefined x28
	blr x16
	.cfi_restore x27
	.cfi_restore x28
	add x0, sp, #64
	add x1, x19, #192
	ldr x2, [x24, #40]
	add x2, x2, x26
	add x2, x2, x21
	add x2, x2, #1
	add x3, sp, #256
	add x4, sp, #336
	ldr x16, [x24, #16]
	.cfi_undefined x27
	.cfi_undefined x28
	blr x16
	.cfi_restore x27
	.cfi_restore x28
	ldr x14, [x24, #32]
	subs x9, x23, x14
	csel x14, x14, x23, hs
	add x13, x14, #0
	add x11, sp, #256
	add x12, x22, #0
23:
	ldrb w10, [x11, #0]
	strb w10, [x12, #0]
	add x11, x11, #1
	add x12, x12, #1
	sub x13, x13, #1
	cbnz x13, 23b
	add x22, x22, x14
	sub x23, x23, x14
	ldr x26, [x24, #32]
	add x25, x25, #1
	cbnz x23, 22b
21:
	add x9, sp, #0
	ldr x19, [x9, #0]
	.cfi_restore x19
	ldr x20, [x9, #8]
	.cfi_restore x20
	ldr x21, [x9, #16]
	.cfi_restore x21
	ldr x22, [x9, #24]
	.cfi_restore x22
	ldr x23, [x9, #32]
	.cfi_restore x23
	ldr x24, [x9, #40]
	.cfi_restore x24
	ldr x25, [x9, #48]
	.cfi_restore x25
	ldr x26, [x9, #56]
	.cfi_restore x26
	add sp, sp, #2208
	.cfi_def_cfa_offset 16
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #2240
	.cfi_def_cfa_offset 2240
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #35, lsl #0
24:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 24b
	add sp, sp, #2240
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
