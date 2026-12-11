// The functions of `src/ed25519.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_ed25519_key_pair_sha512:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	sub sp, sp, #32
	.cfi_def_cfa_offset 48
	str x0, [sp, #0]
	str x1, [sp, #8]
	str x3, [sp, #16]
	add x0, x2, #0
	add x2, x1, #0
	movz x1, #32, lsl #0
	.cfi_offset x30, -16
	bl {vg_sha512_digest_sha512}
	ldr x0, [sp, #0]
	ldr x1, [sp, #8]
	ldr x2, [sp, #16]
	bl {vg_ed25519_public_key_expanded}
	add sp, sp, #32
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
	sub sp, sp, #944
	.cfi_def_cfa_offset 944
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #14, lsl #0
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
	add sp, sp, #944
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed25519_key_pair:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	sub sp, sp, #32
	.cfi_def_cfa_offset 48
	str x0, [sp, #0]
	str x1, [sp, #8]
	str x3, [sp, #16]
	add x0, x2, #0
	add x2, x1, #0
	movz x1, #32, lsl #0
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_offset x30, -16
	bl {vg_sha512_digest}
	.cfi_restore x20
	.cfi_restore x23
	.cfi_restore x24
	ldr x0, [sp, #0]
	ldr x1, [sp, #8]
	ldr x2, [sp, #16]
	bl {vg_ed25519_public_key_expanded}
	add sp, sp, #32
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
	sub sp, sp, #944
	.cfi_def_cfa_offset 944
	movi v31.2d, #0
	add x9, sp, #0
	movz x10, #14, lsl #0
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
	add sp, sp, #944
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed25519_sign_expanded_sha512:
	.cfi_startproc
	sub sp, sp, #32
	.cfi_def_cfa_offset 32
	str x30, [sp, #16]
	adrp x16, {vg_sha512_update_scratch_sha512}
	add x16, x16, {vg_sha512_update_scratch_sha512}
	str x16, [sp, #0]
	adrp x16, {vg_sha512_finalize_scratch_sha512}
	add x16, x16, {vg_sha512_finalize_scratch_sha512}
	str x16, [sp, #8]
	.cfi_offset x30, -16
	bl {vg_ed25519_sign_expanded_core}
	ldr x30, [sp, #16]
	.cfi_restore x30
	add sp, sp, #32
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #384
	.cfi_def_cfa_offset 384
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
	add sp, sp, #384
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed25519_sign_expanded:
	.cfi_startproc
	sub sp, sp, #32
	.cfi_def_cfa_offset 32
	str x30, [sp, #16]
	adrp x16, {vg_sha512_update_scratch}
	add x16, x16, {vg_sha512_update_scratch}
	str x16, [sp, #0]
	adrp x16, {vg_sha512_finalize_scratch}
	add x16, x16, {vg_sha512_finalize_scratch}
	str x16, [sp, #8]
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
	bl {vg_ed25519_sign_expanded_core}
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
	ldr x30, [sp, #16]
	.cfi_restore x30
	add sp, sp, #32
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #384
	.cfi_def_cfa_offset 384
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
	add sp, sp, #384
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed25519_verify_sha512:
	.cfi_startproc
	sub sp, sp, #32
	.cfi_def_cfa_offset 32
	str x30, [sp, #16]
	adrp x16, {vg_sha512_update_scratch_sha512}
	add x16, x16, {vg_sha512_update_scratch_sha512}
	str x16, [sp, #0]
	adrp x16, {vg_sha512_finalize_scratch_sha512}
	add x16, x16, {vg_sha512_finalize_scratch_sha512}
	str x16, [sp, #8]
	.cfi_offset x30, -16
	bl {vg_ed25519_verify_core}
	ldr x30, [sp, #16]
	.cfi_restore x30
	add sp, sp, #32
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #384
	.cfi_def_cfa_offset 384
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
	add sp, sp, #384
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_ed25519_verify:
	.cfi_startproc
	sub sp, sp, #32
	.cfi_def_cfa_offset 32
	str x30, [sp, #16]
	adrp x16, {vg_sha512_update_scratch}
	add x16, x16, {vg_sha512_update_scratch}
	str x16, [sp, #0]
	adrp x16, {vg_sha512_finalize_scratch}
	add x16, x16, {vg_sha512_finalize_scratch}
	str x16, [sp, #8]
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
	bl {vg_ed25519_verify_core}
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
	ldr x30, [sp, #16]
	.cfi_restore x30
	add sp, sp, #32
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #384
	.cfi_def_cfa_offset 384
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
	add sp, sp, #384
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
