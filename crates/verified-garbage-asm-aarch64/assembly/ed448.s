// The functions of `src/ed448.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_ed448_public_key_sha3:
	.cfi_startproc
	sub sp, sp, #48
	.cfi_def_cfa_offset 48
	str x30, [sp, #32]
	adrp x16, {vg_keccak_absorb_scratch_sha3}
	add x16, x16, {vg_keccak_absorb_scratch_sha3}
	str x16, [sp, #0]
	adrp x16, {vg_keccak_pad_scratch_sha3}
	add x16, x16, {vg_keccak_pad_scratch_sha3}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_squeeze_scratch_sha3}
	add x16, x16, {vg_keccak_squeeze_scratch_sha3}
	str x16, [sp, #16]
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
	bl {vg_ed448_public_key_core}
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
	ldr x30, [sp, #32]
	.cfi_restore x30
	add sp, sp, #48
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #400
	.cfi_def_cfa_offset 400
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #6, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	add sp, sp, #400
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed448_public_key:
	.cfi_startproc
	sub sp, sp, #48
	.cfi_def_cfa_offset 48
	str x30, [sp, #32]
	adrp x16, {vg_keccak_absorb_scratch}
	add x16, x16, {vg_keccak_absorb_scratch}
	str x16, [sp, #0]
	adrp x16, {vg_keccak_pad_scratch}
	add x16, x16, {vg_keccak_pad_scratch}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_squeeze_scratch}
	add x16, x16, {vg_keccak_squeeze_scratch}
	str x16, [sp, #16]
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
	bl {vg_ed448_public_key_core}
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
	ldr x30, [sp, #32]
	.cfi_restore x30
	add sp, sp, #48
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #400
	.cfi_def_cfa_offset 400
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #6, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	add sp, sp, #400
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed448_sign_cached_sha3:
	.cfi_startproc
	sub sp, sp, #48
	.cfi_def_cfa_offset 48
	str x30, [sp, #32]
	adrp x16, {vg_keccak_absorb_scratch_sha3}
	add x16, x16, {vg_keccak_absorb_scratch_sha3}
	str x16, [sp, #0]
	adrp x16, {vg_keccak_pad_scratch_sha3}
	add x16, x16, {vg_keccak_pad_scratch_sha3}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_squeeze_scratch_sha3}
	add x16, x16, {vg_keccak_squeeze_scratch_sha3}
	str x16, [sp, #16]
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
	bl {vg_ed448_sign_cached_core}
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
	ldr x30, [sp, #32]
	.cfi_restore x30
	add sp, sp, #48
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #400
	.cfi_def_cfa_offset 400
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #6, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	add sp, sp, #400
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed448_sign_cached:
	.cfi_startproc
	sub sp, sp, #48
	.cfi_def_cfa_offset 48
	str x30, [sp, #32]
	adrp x16, {vg_keccak_absorb_scratch}
	add x16, x16, {vg_keccak_absorb_scratch}
	str x16, [sp, #0]
	adrp x16, {vg_keccak_pad_scratch}
	add x16, x16, {vg_keccak_pad_scratch}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_squeeze_scratch}
	add x16, x16, {vg_keccak_squeeze_scratch}
	str x16, [sp, #16]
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
	bl {vg_ed448_sign_cached_core}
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
	ldr x30, [sp, #32]
	.cfi_restore x30
	add sp, sp, #48
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #400
	.cfi_def_cfa_offset 400
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #6, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	add sp, sp, #400
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed448_verify_sha3:
	.cfi_startproc
	sub sp, sp, #48
	.cfi_def_cfa_offset 48
	str x30, [sp, #32]
	adrp x16, {vg_keccak_absorb_scratch_sha3}
	add x16, x16, {vg_keccak_absorb_scratch_sha3}
	str x16, [sp, #0]
	adrp x16, {vg_keccak_pad_scratch_sha3}
	add x16, x16, {vg_keccak_pad_scratch_sha3}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_squeeze_scratch_sha3}
	add x16, x16, {vg_keccak_squeeze_scratch_sha3}
	str x16, [sp, #16]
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
	bl {vg_ed448_verify_core}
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
	ldr x30, [sp, #32]
	.cfi_restore x30
	add sp, sp, #48
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #400
	.cfi_def_cfa_offset 400
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #6, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	add sp, sp, #400
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed448_verify:
	.cfi_startproc
	sub sp, sp, #48
	.cfi_def_cfa_offset 48
	str x30, [sp, #32]
	adrp x16, {vg_keccak_absorb_scratch}
	add x16, x16, {vg_keccak_absorb_scratch}
	str x16, [sp, #0]
	adrp x16, {vg_keccak_pad_scratch}
	add x16, x16, {vg_keccak_pad_scratch}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_squeeze_scratch}
	add x16, x16, {vg_keccak_squeeze_scratch}
	str x16, [sp, #16]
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
	bl {vg_ed448_verify_core}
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
	ldr x30, [sp, #32]
	.cfi_restore x30
	add sp, sp, #48
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #400
	.cfi_def_cfa_offset 400
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #6, lsl #0
20:
	str q31, [x9, #0]
	str q31, [x9, #16]
	str q31, [x9, #32]
	str q31, [x9, #48]
	add x9, x9, #64
	sub x10, x10, #1
	cbnz x10, 20b
	str q31, [x9, #0]
	add sp, sp, #400
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
