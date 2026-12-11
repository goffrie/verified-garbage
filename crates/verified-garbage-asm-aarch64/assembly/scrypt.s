// The functions of `src/scrypt.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_scrypt_sha2:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	sub sp, sp, #64
	.cfi_def_cfa_offset 80
	add x15, sp, #0
	str x0, [x15, #8]
	str x1, [x15, #16]
	str x4, [x15, #24]
	str x5, [x15, #32]
	str x6, [x15, #40]
	str x7, [x15, #48]
	movz x4, #1, lsl #0
	lsl x6, x6, #7
	ldr x7, [sp, #88]
	.cfi_offset x30, -16
	bl {vg_pbkdf2_hmac_sha256_scratch_sha2}
	ldr x9, [sp, #32]
	add x15, sp, #0
	str x9, [x15, #0]
20:
	ldr x0, [sp, #0]
	ldr x1, [sp, #24]
	ldr x2, [sp, #48]
	ldr x3, [sp, #80]
	ldr x4, [sp, #88]
	add x5, x1, #2
	bl {vg_scrypt_romix}
	ldr x9, [sp, #0]
	ldr x10, [sp, #24]
	lsl x10, x10, #7
	add x9, x9, x10
	ldr x11, [sp, #32]
	ldr x12, [sp, #40]
	lsl x12, x12, #7
	add x11, x11, x12
	sub x11, x11, x9
	add x15, sp, #0
	str x9, [x15, #0]
	cbnz x11, 20b
	ldr x0, [sp, #8]
	ldr x1, [sp, #16]
	ldr x2, [sp, #32]
	ldr x3, [sp, #40]
	lsl x3, x3, #7
	movz x4, #1, lsl #0
	ldr x5, [sp, #104]
	ldr x6, [sp, #112]
	ldr x7, [sp, #88]
	bl {vg_pbkdf2_hmac_sha256_scratch_sha2}
	add sp, sp, #64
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
	sub sp, sp, #96
	.cfi_def_cfa_offset 96
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	add sp, sp, #96
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_scrypt:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	sub sp, sp, #64
	.cfi_def_cfa_offset 80
	add x15, sp, #0
	str x0, [x15, #8]
	str x1, [x15, #16]
	str x4, [x15, #24]
	str x5, [x15, #32]
	str x6, [x15, #40]
	str x7, [x15, #48]
	movz x4, #1, lsl #0
	lsl x6, x6, #7
	ldr x7, [sp, #88]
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
	bl {vg_pbkdf2_hmac_sha256_scratch}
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
	ldr x9, [sp, #32]
	add x15, sp, #0
	str x9, [x15, #0]
20:
	ldr x0, [sp, #0]
	ldr x1, [sp, #24]
	ldr x2, [sp, #48]
	ldr x3, [sp, #80]
	ldr x4, [sp, #88]
	add x5, x1, #2
	bl {vg_scrypt_romix}
	ldr x9, [sp, #0]
	ldr x10, [sp, #24]
	lsl x10, x10, #7
	add x9, x9, x10
	ldr x11, [sp, #32]
	ldr x12, [sp, #40]
	lsl x12, x12, #7
	add x11, x11, x12
	sub x11, x11, x9
	add x15, sp, #0
	str x9, [x15, #0]
	cbnz x11, 20b
	ldr x0, [sp, #8]
	ldr x1, [sp, #16]
	ldr x2, [sp, #32]
	ldr x3, [sp, #40]
	lsl x3, x3, #7
	movz x4, #1, lsl #0
	ldr x5, [sp, #104]
	ldr x6, [sp, #112]
	ldr x7, [sp, #88]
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
	bl {vg_pbkdf2_hmac_sha256_scratch}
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
	add sp, sp, #64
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
	sub sp, sp, #96
	.cfi_def_cfa_offset 96
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	add sp, sp, #96
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
