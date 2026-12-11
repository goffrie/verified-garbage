// The functions of `src/internal/vg_pbkdf2_hmac_sha256_scratch.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_pbkdf2_hmac_sha256_scratch:
	.cfi_startproc
	add x10, x4, #0
	add x4, x7, #0
	str x19, [x4, #832]
	str x20, [x4, #840]
	str x21, [x4, #848]
	str x22, [x4, #856]
	str x24, [x4, #864]
	str x30, [x4, #872]
	str x23, [x4, #880]
	add x23, x4, #0
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	str x5, [x23, #888]
	sub w9, w10, #1
	str x9, [x23, #896]
	str x6, [x23, #904]
	add x19, x0, #0
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	add x20, x1, #0
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	add x21, x2, #0
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	add x22, x3, #0
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	lsr x9, x20, #6
	cbz x9, 20f
	sub x9, x20, #64
	cbz x9, 22f
	add x0, x23, #1200
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	bl {vg_sha256_init}
	add x0, x23, #1200
	movz x1, #0, lsl #0
	add x2, x19, #0
	add x3, x20, #0
	add x4, x23, #0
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
	bl {vg_sha256_update_scratch}
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	add x0, x23, #1200
	add x1, x20, #0
	add x2, x23, #1360
	add x3, x23, #0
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
	bl {vg_sha256_finalize_scratch}
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	add x2, x23, #1360
	movz x3, #32, lsl #0
	b 23f
	.cfi_restore x30
22:
	add x2, x19, #0
	add x3, x20, #0
	.cfi_escape 0x10, 30, 3, 135, 232, 6
23:
	b 21f
	.cfi_restore x30
20:
	add x2, x19, #0
	add x3, x20, #0
	.cfi_escape 0x10, 30, 3, 135, 232, 6
21:
	add x0, x23, #912
	add x1, x23, #1008
	add x4, x23, #0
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
	bl {vg_hmac_sha256_init_scratch}
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	add x12, x23, #912
	add x13, x23, #1104
	ldp x9, x10, [x12, #0]
	stp x9, x10, [x13, #0]
	ldp x9, x10, [x12, #16]
	stp x9, x10, [x13, #16]
	ldp x9, x10, [x12, #32]
	stp x9, x10, [x13, #32]
	ldp x9, x10, [x12, #48]
	stp x9, x10, [x13, #48]
	ldp x9, x10, [x12, #64]
	stp x9, x10, [x13, #64]
	ldp x9, x10, [x12, #80]
	stp x9, x10, [x13, #80]
	add x0, x23, #1104
	movz x1, #64, lsl #0
	add x2, x21, #0
	add x3, x22, #0
	add x4, x23, #0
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
	bl {vg_sha256_update_scratch}
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	.cfi_restore x24
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	add x20, x22, #0
	ldr x22, [x23, #888]
	ldr x21, [x23, #904]
	movz x19, #1, lsl #0
	cbz x21, 24f
	.cfi_escape 0x10, 24, 3, 135, 224, 6
25:
	add x12, x23, #1104
	add x13, x23, #1200
	ldp x9, x10, [x12, #0]
	stp x9, x10, [x13, #0]
	ldp x9, x10, [x12, #16]
	stp x9, x10, [x13, #16]
	ldp x9, x10, [x12, #32]
	stp x9, x10, [x13, #32]
	ldp x9, x10, [x12, #48]
	stp x9, x10, [x13, #48]
	ldp x9, x10, [x12, #64]
	stp x9, x10, [x13, #64]
	ldp x9, x10, [x12, #80]
	stp x9, x10, [x13, #80]
	rev w9, w19
	str w9, [x23, #1392]
	add x0, x23, #1200
	add x1, x20, #64
	add x2, x23, #1392
	movz x3, #4, lsl #0
	add x4, x23, #0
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
	bl {vg_sha256_update_scratch}
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	.cfi_escape 0x10, 24, 3, 135, 224, 6
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	add x0, x23, #1200
	add x1, x23, #1008
	add x2, x20, #68
	add x3, x23, #1296
	add x4, x23, #0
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
	bl {vg_hmac_sha256_finalize_scratch}
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	.cfi_escape 0x10, 24, 3, 135, 224, 6
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	add x12, x23, #1296
	add x13, x23, #1328
	ldp x9, x10, [x12, #0]
	stp x9, x10, [x13, #0]
	ldp x9, x10, [x12, #16]
	stp x9, x10, [x13, #16]
	add x0, x23, #912
	add x1, x23, #1296
	ldr x2, [x23, #896]
	add x3, x23, #1328
	add x4, x23, #0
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
	bl {vg_pbkdf2_hmac_sha256_iterate}
	.cfi_escape 0x10, 19, 3, 135, 192, 6
	.cfi_escape 0x10, 20, 3, 135, 200, 6
	.cfi_escape 0x10, 21, 3, 135, 208, 6
	.cfi_escape 0x10, 22, 3, 135, 216, 6
	.cfi_escape 0x10, 23, 3, 135, 240, 6
	.cfi_escape 0x10, 24, 3, 135, 224, 6
	.cfi_restore x25
	.cfi_restore x26
	.cfi_restore x27
	.cfi_restore x28
	.cfi_escape 0x10, 30, 3, 135, 232, 6
	movz x11, #32, lsl #0
	sub x9, x21, #32
	lsr x9, x9, #63
	cbz x9, 26f
	add x11, x21, #0
26:
	movz x24, #0, lsl #0
27:
	add x12, x23, x24
	ldrb w9, [x12, #1328]
	add x13, x22, x24
	strb w9, [x13, #0]
	add x24, x24, #1
	sub x11, x11, #1
	cbnz x11, 27b
	add x22, x22, x24
	add x19, x19, #1
	sub x21, x21, x24
	cbnz x21, 25b
24:
	ldr x19, [x23, #832]
	.cfi_restore x19
	ldr x20, [x23, #840]
	.cfi_restore x20
	ldr x21, [x23, #848]
	.cfi_restore x21
	ldr x22, [x23, #856]
	.cfi_restore x22
	ldr x24, [x23, #864]
	.cfi_restore x24
	ldr x30, [x23, #872]
	.cfi_restore x30
	ldr x23, [x23, #880]
	.cfi_restore x23
	ret
	.cfi_endproc
	.p2align 6
