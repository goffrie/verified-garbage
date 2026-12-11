// The functions of `src/internal/vg_pbkdf2_hmac_sha512_224_iterate_core.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_pbkdf2_hmac_sha512_224_iterate_core:
	.cfi_startproc
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	add w2, w2, #0
	str x19, [x4, #640]
	str x20, [x4, #648]
	str x21, [x4, #656]
	str x22, [x4, #664]
	str x23, [x4, #672]
	str x24, [x4, #680]
	str x30, [x4, #688]
	add x19, x4, #696
	.cfi_escape 0x10, 19, 2, 131, 72
	add x20, x4, #0
	.cfi_escape 0x10, 20, 2, 131, 80
	add x21, x4, #760
	.cfi_escape 0x10, 21, 2, 131, 88
	add x23, x3, #0
	.cfi_escape 0x10, 23, 2, 131, 104
	add x24, x2, #0
	.cfi_escape 0x10, 24, 2, 131, 112
	ldp x9, x10, [x1, #0]
	stp x9, x10, [x21, #0]
	ldr x9, [x1, #16]
	str x9, [x21, #16]
	ldr w9, [x1, #24]
	str w9, [x21, #24]
	movz x9, #128, lsl #0
	str w9, [x21, #28]
	movz x9, #0, lsl #0
	str w9, [x21, #32]
	str w9, [x21, #36]
	str w9, [x21, #40]
	str w9, [x21, #44]
	str w9, [x21, #48]
	str w9, [x21, #52]
	str w9, [x21, #56]
	str w9, [x21, #60]
	str w9, [x21, #64]
	str w9, [x21, #68]
	str w9, [x21, #72]
	str w9, [x21, #76]
	str w9, [x21, #80]
	str w9, [x21, #84]
	str w9, [x21, #88]
	str w9, [x21, #92]
	str w9, [x21, #96]
	str w9, [x21, #100]
	str w9, [x21, #104]
	str w9, [x21, #108]
	movz x22, #156, lsl #0
	.cfi_escape 0x10, 22, 2, 131, 96
	lsr x9, x22, #61
	rev x9, x9
	str x9, [x19, #176]
	add x9, x22, x22
	add x9, x9, x9
	add x9, x9, x9
	rev x9, x9
	str x9, [x19, #184]
	add x22, x0, #0
	cbz x24, 20f
	.cfi_escape 0x10, 30, 2, 131, 120
21:
	ldp x9, x10, [x22, #0]
	stp x9, x10, [x19, #0]
	ldp x9, x10, [x22, #16]
	stp x9, x10, [x19, #16]
	ldp x9, x10, [x22, #32]
	stp x9, x10, [x19, #32]
	ldp x9, x10, [x22, #48]
	stp x9, x10, [x19, #48]
	add x1, x21, #0
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	ldr x16, [sp, #3440]
	blr x16
	ldr x9, [x19, #0]
	rev x9, x9
	str x9, [x21, #0]
	ldr x9, [x19, #8]
	rev x9, x9
	str x9, [x21, #8]
	ldr x9, [x19, #16]
	rev x9, x9
	str x9, [x21, #16]
	ldr x9, [x19, #24]
	rev x9, x9
	str x9, [x21, #24]
	ldr x9, [x19, #32]
	rev x9, x9
	str x9, [x21, #32]
	ldr x9, [x19, #40]
	rev x9, x9
	str x9, [x21, #40]
	ldr x9, [x19, #48]
	rev x9, x9
	str x9, [x21, #48]
	ldr x9, [x19, #56]
	rev x9, x9
	str x9, [x21, #56]
	movz x9, #128, lsl #0
	str w9, [x21, #28]
	movz x9, #0, lsl #0
	str w9, [x21, #32]
	str w9, [x21, #36]
	str w9, [x21, #40]
	str w9, [x21, #44]
	str w9, [x21, #48]
	str w9, [x21, #52]
	str w9, [x21, #56]
	str w9, [x21, #60]
	ldp x9, x10, [x22, #192]
	stp x9, x10, [x19, #0]
	ldp x9, x10, [x22, #208]
	stp x9, x10, [x19, #16]
	ldp x9, x10, [x22, #224]
	stp x9, x10, [x19, #32]
	ldp x9, x10, [x22, #240]
	stp x9, x10, [x19, #48]
	add x1, x21, #0
	add x0, x19, #0
	movz x2, #1, lsl #0
	add x3, x20, #0
	ldr x16, [sp, #3440]
	blr x16
	ldr x9, [x19, #0]
	rev x9, x9
	str x9, [x21, #0]
	ldr x9, [x19, #8]
	rev x9, x9
	str x9, [x21, #8]
	ldr x9, [x19, #16]
	rev x9, x9
	str x9, [x21, #16]
	ldr x9, [x19, #24]
	rev x9, x9
	str x9, [x21, #24]
	ldr x9, [x19, #32]
	rev x9, x9
	str x9, [x21, #32]
	ldr x9, [x19, #40]
	rev x9, x9
	str x9, [x21, #40]
	ldr x9, [x19, #48]
	rev x9, x9
	str x9, [x21, #48]
	ldr x9, [x19, #56]
	rev x9, x9
	str x9, [x21, #56]
	movz x9, #128, lsl #0
	str w9, [x21, #28]
	movz x9, #0, lsl #0
	str w9, [x21, #32]
	str w9, [x21, #36]
	str w9, [x21, #40]
	str w9, [x21, #44]
	str w9, [x21, #48]
	str w9, [x21, #52]
	str w9, [x21, #56]
	str w9, [x21, #60]
	ldr x9, [x21, #0]
	ldr x10, [x23, #0]
	eor x9, x9, x10
	str x9, [x23, #0]
	ldr x9, [x21, #8]
	ldr x10, [x23, #8]
	eor x9, x9, x10
	str x9, [x23, #8]
	ldr x9, [x21, #16]
	ldr x10, [x23, #16]
	eor x9, x9, x10
	str x9, [x23, #16]
	ldr w9, [x21, #24]
	ldr w10, [x23, #24]
	eor x9, x9, x10
	str w9, [x23, #24]
	sub x24, x24, #1
	cbnz x24, 21b
20:
	ldr x30, [x20, #688]
	.cfi_restore x30
	ldr x19, [x20, #640]
	.cfi_restore x19
	.cfi_escape 0x10, 20, 3, 132, 136, 5
	.cfi_escape 0x10, 21, 3, 132, 144, 5
	.cfi_escape 0x10, 22, 3, 132, 152, 5
	.cfi_escape 0x10, 23, 3, 132, 160, 5
	.cfi_escape 0x10, 24, 3, 132, 168, 5
	ldr x21, [x20, #656]
	.cfi_restore x21
	ldr x22, [x20, #664]
	.cfi_restore x22
	ldr x23, [x20, #672]
	.cfi_restore x23
	ldr x24, [x20, #680]
	.cfi_restore x24
	ldr x20, [x20, #648]
	.cfi_restore x20
	ret
	.cfi_endproc
	.p2align 6
