// The functions of `src/mldsa87.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_mldsa87_keygen_sha3:
	.cfi_startproc
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	str x30, [sp, #48]
	adrp x16, {vg_mldsa_mask3_sha3}
	add x16, x16, {vg_mldsa_mask3_sha3}
	str x16, [sp, #0]
	adrp x16, {vg_mldsa_rej_ntt_poly3_sha3}
	add x16, x16, {vg_mldsa_rej_ntt_poly3_sha3}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_absorb_scratch_sha3}
	add x16, x16, {vg_keccak_absorb_scratch_sha3}
	str x16, [sp, #16]
	adrp x16, {vg_keccak_pad_scratch_sha3}
	add x16, x16, {vg_keccak_pad_scratch_sha3}
	str x16, [sp, #24]
	adrp x16, {vg_keccak_squeeze_scratch_sha3}
	add x16, x16, {vg_keccak_squeeze_scratch_sha3}
	str x16, [sp, #32]
	adrp x16, {vg_mldsa_rej_ntt_poly_sha3}
	add x16, x16, {vg_mldsa_rej_ntt_poly_sha3}
	str x16, [sp, #40]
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
	bl {vg_mldsa87_keygen_core}
	ldr x30, [sp, #48]
	.cfi_restore x30
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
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

vg_mldsa87_keygen_x2_sha3:
	.cfi_startproc
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	str x30, [sp, #48]
	adrp x16, {vg_mldsa_mask3_sha3}
	add x16, x16, {vg_mldsa_mask3_sha3}
	str x16, [sp, #0]
	adrp x16, {vg_mldsa_rej_ntt_poly3_sha3}
	add x16, x16, {vg_mldsa_rej_ntt_poly3_sha3}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_absorb_scratch}
	add x16, x16, {vg_keccak_absorb_scratch}
	str x16, [sp, #16]
	adrp x16, {vg_keccak_pad_scratch}
	add x16, x16, {vg_keccak_pad_scratch}
	str x16, [sp, #24]
	adrp x16, {vg_keccak_squeeze_scratch}
	add x16, x16, {vg_keccak_squeeze_scratch}
	str x16, [sp, #32]
	adrp x16, {vg_mldsa_rej_ntt_poly}
	add x16, x16, {vg_mldsa_rej_ntt_poly}
	str x16, [sp, #40]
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
	bl {vg_mldsa87_keygen_core}
	ldr x30, [sp, #48]
	.cfi_restore x30
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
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

vg_mldsa87_keygen:
	.cfi_startproc
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	str x30, [sp, #48]
	adrp x16, {vg_mldsa_mask3}
	add x16, x16, {vg_mldsa_mask3}
	str x16, [sp, #0]
	adrp x16, {vg_mldsa_rej_ntt_poly3}
	add x16, x16, {vg_mldsa_rej_ntt_poly3}
	str x16, [sp, #8]
	adrp x16, {vg_keccak_absorb_scratch}
	add x16, x16, {vg_keccak_absorb_scratch}
	str x16, [sp, #16]
	adrp x16, {vg_keccak_pad_scratch}
	add x16, x16, {vg_keccak_pad_scratch}
	str x16, [sp, #24]
	adrp x16, {vg_keccak_squeeze_scratch}
	add x16, x16, {vg_keccak_squeeze_scratch}
	str x16, [sp, #32]
	adrp x16, {vg_mldsa_rej_ntt_poly}
	add x16, x16, {vg_mldsa_rej_ntt_poly}
	str x16, [sp, #40]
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
	bl {vg_mldsa87_keygen_core}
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
	ldr x30, [sp, #48]
	.cfi_restore x30
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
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

vg_mldsa87_pk_tr_sha3:
	.cfi_startproc
	add x3, x2, #0
	str x24, [x3, #840]
	str x25, [x3, #848]
	str x26, [x3, #856]
	str x27, [x3, #864]
	str x28, [x3, #872]
	str x30, [x3, #880]
	add x25, x0, #0
	.cfi_escape 0x10, 25, 3, 114, 208, 6
	add x26, x1, #0
	.cfi_escape 0x10, 26, 3, 114, 216, 6
	add x27, x2, #0
	.cfi_escape 0x10, 27, 3, 139, 224, 6
	add x28, x3, #0
	.cfi_escape 0x10, 28, 3, 139, 232, 6
	movz x24, #1, lsl #0
	.cfi_escape 0x10, 24, 3, 139, 200, 6
	add x0, x28, #0
	movz x9, #0, lsl #0
	stp x9, x9, [x0, #0]
	stp x9, x9, [x0, #16]
	stp x9, x9, [x0, #32]
	stp x9, x9, [x0, #48]
	stp x9, x9, [x0, #64]
	stp x9, x9, [x0, #80]
	stp x9, x9, [x0, #96]
	stp x9, x9, [x0, #112]
	stp x9, x9, [x0, #128]
	stp x9, x9, [x0, #144]
	stp x9, x9, [x0, #160]
	stp x9, x9, [x0, #176]
	str x9, [x0, #192]
	movz x2, #0, lsl #0
	.cfi_escape 0x10, 25, 3, 139, 208, 6
	.cfi_escape 0x10, 26, 3, 139, 216, 6
	add x0, x28, #0
	movz x1, #136, lsl #0
	add x5, x28, #200
	add x3, x25, #0
	movz x4, #2592, lsl #0
	.cfi_escape 0x10, 30, 3, 139, 240, 6
	bl {vg_keccak_absorb_scratch_sha3}
	add x2, x0, #0
	add x0, x28, #0
	movz x1, #136, lsl #0
	add x4, x28, #200
	movz x3, #31, lsl #0
	bl {vg_keccak_pad_scratch_sha3}
	movz x2, #0, lsl #0
	add x0, x28, #0
	movz x1, #136, lsl #0
	add x5, x28, #200
	add x3, x26, #0
	movz x4, #64, lsl #0
	bl {vg_keccak_squeeze_scratch_sha3}
	add x0, x24, #0
	ldr x30, [x28, #880]
	.cfi_restore x30
	ldr x24, [x28, #840]
	.cfi_restore x24
	ldr x25, [x28, #848]
	.cfi_restore x25
	ldr x26, [x28, #856]
	.cfi_restore x26
	ldr x27, [x28, #864]
	.cfi_restore x27
	.cfi_escape 0x10, 28, 3, 140, 232, 6
	ldr x28, [x28, #872]
	.cfi_restore x28
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #16
	.cfi_def_cfa_offset 16
	movi v31.2d, #0
	add x9, sp, #0
	str q31, [x9, #0]
	add sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_pk_tr:
	.cfi_startproc
	add x3, x2, #0
	str x24, [x3, #840]
	str x25, [x3, #848]
	str x26, [x3, #856]
	str x27, [x3, #864]
	str x28, [x3, #872]
	str x30, [x3, #880]
	add x25, x0, #0
	.cfi_escape 0x10, 25, 3, 114, 208, 6
	add x26, x1, #0
	.cfi_escape 0x10, 26, 3, 114, 216, 6
	add x27, x2, #0
	.cfi_escape 0x10, 27, 3, 139, 224, 6
	add x28, x3, #0
	.cfi_escape 0x10, 28, 3, 139, 232, 6
	movz x24, #1, lsl #0
	.cfi_escape 0x10, 24, 3, 139, 200, 6
	add x0, x28, #0
	movz x9, #0, lsl #0
	stp x9, x9, [x0, #0]
	stp x9, x9, [x0, #16]
	stp x9, x9, [x0, #32]
	stp x9, x9, [x0, #48]
	stp x9, x9, [x0, #64]
	stp x9, x9, [x0, #80]
	stp x9, x9, [x0, #96]
	stp x9, x9, [x0, #112]
	stp x9, x9, [x0, #128]
	stp x9, x9, [x0, #144]
	stp x9, x9, [x0, #160]
	stp x9, x9, [x0, #176]
	str x9, [x0, #192]
	movz x2, #0, lsl #0
	.cfi_escape 0x10, 25, 3, 139, 208, 6
	.cfi_escape 0x10, 26, 3, 139, 216, 6
	add x0, x28, #0
	movz x1, #136, lsl #0
	add x5, x28, #200
	add x3, x25, #0
	movz x4, #2592, lsl #0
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
	.cfi_escape 0x10, 24, 3, 139, 200, 6
	.cfi_escape 0x10, 25, 3, 139, 208, 6
	.cfi_escape 0x10, 26, 3, 139, 216, 6
	.cfi_escape 0x10, 27, 3, 139, 224, 6
	.cfi_escape 0x10, 28, 3, 139, 232, 6
	.cfi_escape 0x10, 30, 3, 139, 240, 6
	add x2, x0, #0
	add x0, x28, #0
	movz x1, #136, lsl #0
	add x4, x28, #200
	movz x3, #31, lsl #0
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
	.cfi_escape 0x10, 24, 3, 139, 200, 6
	.cfi_escape 0x10, 25, 3, 139, 208, 6
	.cfi_escape 0x10, 26, 3, 139, 216, 6
	.cfi_escape 0x10, 27, 3, 139, 224, 6
	.cfi_escape 0x10, 28, 3, 139, 232, 6
	.cfi_escape 0x10, 30, 3, 139, 240, 6
	movz x2, #0, lsl #0
	add x0, x28, #0
	movz x1, #136, lsl #0
	add x5, x28, #200
	add x3, x26, #0
	movz x4, #64, lsl #0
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
	.cfi_escape 0x10, 24, 3, 139, 200, 6
	.cfi_escape 0x10, 25, 3, 139, 208, 6
	.cfi_escape 0x10, 26, 3, 139, 216, 6
	.cfi_escape 0x10, 27, 3, 139, 224, 6
	.cfi_escape 0x10, 28, 3, 139, 232, 6
	.cfi_escape 0x10, 30, 3, 139, 240, 6
	add x0, x24, #0
	ldr x30, [x28, #880]
	.cfi_restore x30
	ldr x24, [x28, #840]
	.cfi_restore x24
	ldr x25, [x28, #848]
	.cfi_restore x25
	ldr x26, [x28, #856]
	.cfi_restore x26
	ldr x27, [x28, #864]
	.cfi_restore x27
	.cfi_escape 0x10, 28, 3, 140, 232, 6
	ldr x28, [x28, #872]
	.cfi_restore x28
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
	movz x0, #0, lsl #0
	sub sp, sp, #16
	.cfi_def_cfa_offset 16
	movi v31.2d, #0
	add x9, sp, #0
	str q31, [x9, #0]
	add sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_prepare_verifying_key:
	.cfi_startproc
	str x25, [sp, #-16]!
	.cfi_def_cfa_offset 16
	str x26, [sp, #-16]!
	.cfi_def_cfa_offset 32
	str x28, [sp, #-16]!
	.cfi_def_cfa_offset 48
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 64
	add x25, x0, #0
	.cfi_offset x25, -16
	add x26, x1, #0
	.cfi_offset x26, -32
	add x28, x2, #0
	.cfi_offset x28, -48
	add x0, x26, #0
	add x1, x25, #0
	movz x2, #162, lsl #0
20:
	ldr q0, [x1, #0]
	str q0, [x0, #0]
	add x0, x0, #16
	add x1, x1, #16
	sub x2, x2, #1
	cbnz x2, 20b
	add x0, x25, #32
	add x1, x26, #2592
	.cfi_offset x30, -64
	bl {vg_mldsa_unpack_t1}
	add x0, x26, #2592
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #352
	add x1, x26, #3616
	bl {vg_mldsa_unpack_t1}
	add x0, x26, #3616
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #672
	movz x1, #4640, lsl #0
	add x1, x26, x1
	bl {vg_mldsa_unpack_t1}
	movz x0, #4640, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #992
	movz x1, #5664, lsl #0
	add x1, x26, x1
	bl {vg_mldsa_unpack_t1}
	movz x0, #5664, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1312
	movz x1, #6688, lsl #0
	add x1, x26, x1
	bl {vg_mldsa_unpack_t1}
	movz x0, #6688, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1632
	movz x1, #7712, lsl #0
	add x1, x26, x1
	bl {vg_mldsa_unpack_t1}
	movz x0, #7712, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1952
	movz x1, #8736, lsl #0
	add x1, x26, x1
	bl {vg_mldsa_unpack_t1}
	movz x0, #8736, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #2272
	movz x1, #9760, lsl #0
	add x1, x26, x1
	bl {vg_mldsa_unpack_t1}
	movz x0, #9760, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 48
	.cfi_restore x30
	ldr x28, [sp], #16
	.cfi_def_cfa_offset 32
	.cfi_restore x28
	ldr x26, [sp], #16
	.cfi_def_cfa_offset 16
	.cfi_restore x26
	ldr x25, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x25
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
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

vg_mldsa87_prepare_signing_key:
	.cfi_startproc
	str x25, [sp, #-16]!
	.cfi_def_cfa_offset 16
	str x26, [sp, #-16]!
	.cfi_def_cfa_offset 32
	str x28, [sp, #-16]!
	.cfi_def_cfa_offset 48
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 64
	add x25, x0, #0
	.cfi_offset x25, -16
	add x26, x1, #0
	.cfi_offset x26, -32
	add x28, x2, #0
	.cfi_offset x28, -48
	add x0, x26, #0
	add x1, x25, #0
	movz x2, #306, lsl #0
20:
	ldr q0, [x1, #0]
	str q0, [x0, #0]
	add x0, x0, #16
	add x1, x1, #16
	sub x2, x2, #1
	cbnz x2, 20b
	add x0, x25, #128
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #4896, lsl #0
	add x4, x26, x4
	.cfi_offset x30, -64
	bl {vg_mldsa_bit_unpack}
	movz x0, #4896, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #224
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #5920, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #5920, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #320
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #6944, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #6944, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #416
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #7968, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #7968, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #512
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #8992, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #8992, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #608
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #10016, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #10016, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #704
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #11040, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #11040, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #800
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #12064, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #12064, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #896
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #13088, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #13088, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #992
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #14112, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #14112, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1088
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #15136, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #15136, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1184
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #16160, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #16160, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1280
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #17184, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #17184, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1376
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #18208, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #18208, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1472
	movz x1, #96, lsl #0
	movz x2, #2, lsl #0
	movz x3, #2, lsl #0
	movz x4, #19232, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #19232, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1568
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #20256, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #20256, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #1984
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #21280, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #21280, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #2400
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #22304, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #22304, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #2816
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #23328, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #23328, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #3232
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #24352, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #24352, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #3648
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #25376, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #25376, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	add x0, x25, #4064
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #26400, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #26400, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	movz x0, #4480, lsl #0
	add x0, x25, x0
	movz x1, #416, lsl #0
	movz x2, #4095, lsl #0
	movz x3, #4096, lsl #0
	movz x4, #27424, lsl #0
	add x4, x26, x4
	bl {vg_mldsa_bit_unpack}
	movz x0, #27424, lsl #0
	add x0, x26, x0
	add x1, x28, #0
	bl {vg_mldsa_ntt}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 48
	.cfi_restore x30
	ldr x28, [sp], #16
	.cfi_def_cfa_offset 32
	.cfi_restore x28
	ldr x26, [sp], #16
	.cfi_def_cfa_offset 16
	.cfi_restore x26
	ldr x25, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x25
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs}
	add x30, x9, #0
	.cfi_restore x30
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

vg_mldsa87_sign_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x5, x0, #0
	movz x6, #0, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_with_cache_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_prepared_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	movz x5, #4896, lsl #0
	add x5, x0, x5
	movz x6, #23552, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_with_cache_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_x2_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x5, x0, #0
	movz x6, #0, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_with_cache_x2_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_prepared_x2_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	movz x5, #4896, lsl #0
	add x5, x0, x5
	movz x6, #23552, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_with_cache_x2_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x5, x0, #0
	movz x6, #0, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_with_cache}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_prepared:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	movz x5, #4896, lsl #0
	add x5, x0, x5
	movz x6, #23552, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_with_cache}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_message_sha3:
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
	adrp x16, {vg_mldsa87_sign_sha3}
	add x16, x16, {vg_mldsa87_sign_sha3}
	str x16, [sp, #24]
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_message_core}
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_message_prepared_sha3:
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
	adrp x16, {vg_mldsa87_sign_prepared_sha3}
	add x16, x16, {vg_mldsa87_sign_prepared_sha3}
	str x16, [sp, #24]
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_sign_message_core}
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_message_x2_sha3:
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
	adrp x16, {vg_mldsa87_sign_x2_sha3}
	add x16, x16, {vg_mldsa87_sign_x2_sha3}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_sign_message_core}
	.cfi_restore x21
	.cfi_restore x22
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_message_prepared_x2_sha3:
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
	adrp x16, {vg_mldsa87_sign_prepared_x2_sha3}
	add x16, x16, {vg_mldsa87_sign_prepared_x2_sha3}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_sign_message_core}
	.cfi_restore x21
	.cfi_restore x22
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_message:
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
	adrp x16, {vg_mldsa87_sign}
	add x16, x16, {vg_mldsa87_sign}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_sign_message_core}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_sign_message_prepared:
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
	adrp x16, {vg_mldsa87_sign_prepared}
	add x16, x16, {vg_mldsa87_sign_prepared}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_sign_message_core}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x4, x0, #0
	movz x5, #0, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_with_cache_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_prepared_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x4, x0, #2592
	movz x5, #8192, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_with_cache_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_x2_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x4, x0, #0
	movz x5, #0, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_with_cache_x2_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_prepared_x2_sha3:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x4, x0, #2592
	movz x5, #8192, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_with_cache_x2_sha3}
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x4, x0, #0
	movz x5, #0, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_with_cache}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_prepared:
	.cfi_startproc
	str x30, [sp, #-16]!
	.cfi_def_cfa_offset 16
	add x4, x0, #2592
	movz x5, #8192, lsl #0
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_with_cache}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	ldr x30, [sp], #16
	.cfi_def_cfa_offset 0
	.cfi_restore x30
	add x9, x30, #0
	.cfi_register x30, x9
	bl {vg_clear_regs_hi}
	add x30, x9, #0
	.cfi_restore x30
	add w0, w0, #0
	sub sp, sp, #64
	.cfi_def_cfa_offset 64
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	add sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_message_cached_sha3:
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
	adrp x16, {vg_mldsa87_verify_sha3}
	add x16, x16, {vg_mldsa87_verify_sha3}
	str x16, [sp, #24]
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_message_core}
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_message_prepared_sha3:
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
	adrp x16, {vg_mldsa87_verify_prepared_sha3}
	add x16, x16, {vg_mldsa87_verify_prepared_sha3}
	str x16, [sp, #24]
	.cfi_undefined x19
	.cfi_undefined x20
	.cfi_undefined x23
	.cfi_undefined x24
	.cfi_undefined x25
	.cfi_undefined x26
	.cfi_undefined x27
	.cfi_undefined x28
	.cfi_offset x30, -16
	bl {vg_mldsa87_verify_message_core}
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_message_cached_x2_sha3:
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
	adrp x16, {vg_mldsa87_verify_x2_sha3}
	add x16, x16, {vg_mldsa87_verify_x2_sha3}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_verify_message_core}
	.cfi_restore x21
	.cfi_restore x22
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_message_prepared_x2_sha3:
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
	adrp x16, {vg_mldsa87_verify_prepared_x2_sha3}
	add x16, x16, {vg_mldsa87_verify_prepared_x2_sha3}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_verify_message_core}
	.cfi_restore x21
	.cfi_restore x22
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_message_cached:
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
	adrp x16, {vg_mldsa87_verify}
	add x16, x16, {vg_mldsa87_verify}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_verify_message_core}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6

vg_mldsa87_verify_message_prepared:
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
	adrp x16, {vg_mldsa87_verify_prepared}
	add x16, x16, {vg_mldsa87_verify_prepared}
	str x16, [sp, #24]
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
	bl {vg_mldsa87_verify_message_core}
	.cfi_restore x19
	.cfi_restore x20
	.cfi_restore x21
	.cfi_restore x22
	.cfi_restore x23
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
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
	sub sp, sp, #112
	.cfi_def_cfa_offset 112
	movi v31.2d, #0
	add x9, sp, #0
	stp q31, q31, [x9, #0]
	stp q31, q31, [x9, #32]
	stp q31, q31, [x9, #64]
	str q31, [x9, #96]
	add sp, sp, #112
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
