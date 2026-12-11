// The functions of `src/internal/vg_pbkdf2_hmac_md5_iterate.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_pbkdf2_hmac_md5_iterate:
	.cfi_startproc
	.cfi_same_value x8
	.cfi_same_value x11
	add w2, w2, #0
	str x19, [x4, #64]
	str x20, [x4, #72]
	str x21, [x4, #80]
	str x22, [x4, #88]
	str x23, [x4, #96]
	str x24, [x4, #104]
	str x30, [x4, #112]
	add x19, x4, #120
	.cfi_escape 0x10, 19, 2, 131, 72
	add x20, x4, #0
	.cfi_escape 0x10, 20, 2, 131, 80
	add x21, x4, #136
	.cfi_escape 0x10, 21, 2, 131, 88
	add x23, x3, #0
	.cfi_escape 0x10, 23, 2, 131, 104
	add x24, x2, #0
	.cfi_escape 0x10, 24, 2, 131, 112
	ldp x9, x10, [x1, #0]
	stp x9, x10, [x21, #0]
	movz x9, #128, lsl #0
	str w9, [x21, #16]
	movz x9, #0, lsl #0
	str w9, [x21, #20]
	str w9, [x21, #24]
	str w9, [x21, #28]
	str w9, [x21, #32]
	str w9, [x21, #36]
	str w9, [x21, #40]
	str w9, [x21, #44]
	str w9, [x21, #48]
	str w9, [x21, #52]
	movz x22, #80, lsl #0
	.cfi_escape 0x10, 22, 2, 131, 96
	add x9, x22, x22
	add x9, x9, x9
	add x9, x9, x9
	str x9, [x19, #72]
	add x22, x0, #0
	cbz x24, 20f
	.cfi_escape 0x10, 30, 2, 131, 120
21:
	ldr w9, [x22, #0]
	str w9, [x19, #0]
	ldr w9, [x22, #4]
	str w9, [x19, #4]
	ldr w9, [x22, #8]
	str w9, [x19, #8]
	ldr w9, [x22, #12]
	str w9, [x19, #12]
	add x1, x21, #0
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	bl {vg_md5_compress}
	ldr w9, [x19, #0]
	str w9, [x21, #0]
	ldr w9, [x19, #4]
	str w9, [x21, #4]
	ldr w9, [x19, #8]
	str w9, [x21, #8]
	ldr w9, [x19, #12]
	str w9, [x21, #12]
	ldr w9, [x22, #80]
	str w9, [x19, #0]
	ldr w9, [x22, #84]
	str w9, [x19, #4]
	ldr w9, [x22, #88]
	str w9, [x19, #8]
	ldr w9, [x22, #92]
	str w9, [x19, #12]
	add x1, x21, #0
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	bl {vg_md5_compress}
	ldr w9, [x19, #0]
	str w9, [x21, #0]
	ldr w9, [x19, #4]
	str w9, [x21, #4]
	ldr w9, [x19, #8]
	str w9, [x21, #8]
	ldr w9, [x19, #12]
	str w9, [x21, #12]
	ldr w9, [x21, #0]
	ldr w10, [x23, #0]
	eor x9, x9, x10
	str w9, [x23, #0]
	ldr w9, [x21, #4]
	ldr w10, [x23, #4]
	eor x9, x9, x10
	str w9, [x23, #4]
	ldr w9, [x21, #8]
	ldr w10, [x23, #8]
	eor x9, x9, x10
	str w9, [x23, #8]
	ldr w9, [x21, #12]
	ldr w10, [x23, #12]
	eor x9, x9, x10
	str w9, [x23, #12]
	sub x24, x24, #1
	cbnz x24, 21b
20:
	ldr x30, [x20, #112]
	.cfi_restore x30
	ldr x19, [x20, #64]
	.cfi_restore x19
	.cfi_escape 0x10, 20, 3, 132, 200, 0
	.cfi_escape 0x10, 21, 3, 132, 208, 0
	.cfi_escape 0x10, 22, 3, 132, 216, 0
	.cfi_escape 0x10, 23, 3, 132, 224, 0
	.cfi_escape 0x10, 24, 3, 132, 232, 0
	ldr x21, [x20, #80]
	.cfi_restore x21
	ldr x22, [x20, #88]
	.cfi_restore x22
	ldr x23, [x20, #96]
	.cfi_restore x23
	ldr x24, [x20, #104]
	.cfi_restore x24
	ldr x20, [x20, #72]
	.cfi_restore x20
	ret
	.cfi_endproc
	.p2align 6
