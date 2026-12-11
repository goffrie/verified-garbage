// The functions of `src/pbkdf2_sha512_224.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_pbkdf2_hmac_sha512_224_sha512:
	.cfi_startproc
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	str x30, [sp, #48]
	adrp x16, {vg_sha512_update_scratch_sha512}
	add x16, x16, {vg_sha512_update_scratch_sha512}
	str x16, [sp, #0]
	adrp x16, {vg_sha512_finalize_scratch_sha512}
	add x16, x16, {vg_sha512_finalize_scratch_sha512}
	str x16, [sp, #8]
	adrp x16, {vg_hmac_sha512_224_init_scratch_sha512}
	add x16, x16, {vg_hmac_sha512_224_init_scratch_sha512}
	str x16, [sp, #16]
	adrp x16, {vg_hmac_sha512_224_finalize_scratch_sha512}
	add x16, x16, {vg_hmac_sha512_224_finalize_scratch_sha512}
	str x16, [sp, #24]
	adrp x16, {vg_sha512_compress_sha512}
	add x16, x16, {vg_sha512_compress_sha512}
	str x16, [sp, #32]
	.cfi_offset x30, -16
	bl {vg_pbkdf2_hmac_sha512_224_core}
	ldr x30, [sp, #48]
	.cfi_restore x30
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #3488
	.cfi_def_cfa_offset 3488
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #54, lsl #0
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
	add sp, sp, #3488
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_pbkdf2_hmac_sha512_224:
	.cfi_startproc
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	str x30, [sp, #48]
	adrp x16, {vg_sha512_update_scratch}
	add x16, x16, {vg_sha512_update_scratch}
	str x16, [sp, #0]
	adrp x16, {vg_sha512_finalize_scratch}
	add x16, x16, {vg_sha512_finalize_scratch}
	str x16, [sp, #8]
	adrp x16, {vg_hmac_sha512_224_init_scratch}
	add x16, x16, {vg_hmac_sha512_224_init_scratch}
	str x16, [sp, #16]
	adrp x16, {vg_hmac_sha512_224_finalize_scratch}
	add x16, x16, {vg_hmac_sha512_224_finalize_scratch}
	str x16, [sp, #24]
	adrp x16, {vg_sha512_compress}
	add x16, x16, {vg_sha512_compress}
	str x16, [sp, #32]
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_pbkdf2_hmac_sha512_224_core}
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	ldr x30, [sp, #48]
	.cfi_restore x30
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #3488
	.cfi_def_cfa_offset 3488
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #54, lsl #0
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
	add sp, sp, #3488
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
