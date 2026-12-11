// The functions of `src/internal/vg_argon2_hprime.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_argon2_hprime:
	.cfi_startproc
	str x19, [x4, #840]
	str x20, [x4, #848]
	str x21, [x4, #856]
	str x22, [x4, #864]
	str x23, [x4, #872]
	str x30, [x4, #888]
	str x24, [x4, #880]
	add x24, x4, #0
	.cfi_escape 0x10, 24, 3, 136, 240, 6
	add x20, x0, #0
	.cfi_escape 0x10, 20, 3, 136, 208, 6
	add x21, x1, #0
	.cfi_escape 0x10, 21, 3, 136, 216, 6
	add x22, x2, #0
	.cfi_escape 0x10, 22, 3, 136, 224, 6
	add x23, x3, #0
	.cfi_escape 0x10, 23, 3, 136, 232, 6
	str w3, [x24, #832]
	add x1, x23, #0
	sub x9, x1, #65
	lsr x9, x9, #63
	cbnz x9, 20f
	movz x1, #64, lsl #0
20:
	add x0, x24, #0
	add x2, x24, #0
	add x2, x2, #832
	movz x3, #0, lsl #0
	.cfi_escape 0x10, 30, 3, 136, 248, 6
	bl {vg_blake2b_init}
	movz x1, #0, lsl #0
	add x2, x24, #0
	add x2, x2, #832
	movz x3, #4, lsl #0
	add x0, x24, #0
	add x4, x24, #0
	add x4, x4, #192
	bl {vg_blake2b_update_scratch}
	movz x1, #4, lsl #0
	add x2, x20, #0
	add x3, x21, #0
	add x0, x24, #0
	add x4, x24, #0
	add x4, x4, #192
	bl {vg_blake2b_update_scratch}
	add x1, x21, #0
	add x1, x1, #4
	add x0, x24, #0
	add x2, x24, #0
	add x2, x2, #768
	add x3, x24, #0
	add x3, x3, #192
	bl {vg_blake2b_finalize_scratch}
	sub x9, x23, #65
	lsr x9, x9, #63
	cbnz x9, 21f
	movz x8, #32, lsl #0
	add x2, x24, #0
	add x2, x2, #768
22:
	ldrb w3, [x2, #0]
	strb w3, [x22, #0]
	add x2, x2, #1
	add x22, x22, #1
	sub x8, x8, #1
	cbnz x8, 22b
	sub x23, x23, #32
	sub x9, x23, #65
	lsr x9, x9, #63
	cbnz x9, 23f
24:
	movz x1, #64, lsl #0
	add x0, x24, #0
	add x2, x24, #0
	add x2, x2, #832
	movz x3, #0, lsl #0
	bl {vg_blake2b_init}
	movz x1, #0, lsl #0
	add x2, x24, #0
	add x2, x2, #768
	movz x3, #64, lsl #0
	add x0, x24, #0
	add x4, x24, #0
	add x4, x4, #192
	bl {vg_blake2b_update_scratch}
	movz x1, #64, lsl #0
	add x0, x24, #0
	add x2, x24, #0
	add x2, x2, #768
	add x3, x24, #0
	add x3, x3, #192
	bl {vg_blake2b_finalize_scratch}
	movz x8, #32, lsl #0
	add x2, x24, #0
	add x2, x2, #768
25:
	ldrb w3, [x2, #0]
	strb w3, [x22, #0]
	add x2, x2, #1
	add x22, x22, #1
	sub x8, x8, #1
	cbnz x8, 25b
	sub x23, x23, #32
	sub x9, x23, #65
	lsr x9, x9, #63
	cbz x9, 24b
23:
	add x1, x23, #0
	add x0, x24, #0
	add x2, x24, #0
	add x2, x2, #832
	movz x3, #0, lsl #0
	bl {vg_blake2b_init}
	movz x1, #0, lsl #0
	add x2, x24, #0
	add x2, x2, #768
	movz x3, #64, lsl #0
	add x0, x24, #0
	add x4, x24, #0
	add x4, x4, #192
	bl {vg_blake2b_update_scratch}
	movz x1, #64, lsl #0
	add x0, x24, #0
	add x2, x24, #0
	add x2, x2, #768
	add x3, x24, #0
	add x3, x3, #192
	bl {vg_blake2b_finalize_scratch}
21:
	add x8, x23, #0
	add x2, x24, #0
	add x2, x2, #768
26:
	ldrb w3, [x2, #0]
	strb w3, [x22, #0]
	add x2, x2, #1
	add x22, x22, #1
	sub x8, x8, #1
	cbnz x8, 26b
	ldr x19, [x24, #840]
	ldr x20, [x24, #848]
	.cfi_restore x20
	ldr x21, [x24, #856]
	.cfi_restore x21
	ldr x22, [x24, #864]
	.cfi_restore x22
	ldr x23, [x24, #872]
	.cfi_restore x23
	ldr x30, [x24, #888]
	.cfi_restore x30
	ldr x24, [x24, #880]
	.cfi_restore x24
	ret
	.cfi_endproc
	.p2align 6
