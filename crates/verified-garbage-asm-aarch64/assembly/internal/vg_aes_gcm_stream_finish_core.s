// The functions of `src/internal/vg_aes_gcm_stream_finish_core.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_aes_gcm_stream_finish_core:
	.cfi_startproc
	.cfi_same_value x15
	sub sp, sp, #2560
	.cfi_def_cfa_offset 2560
	add x6, sp, #0
	stp x20, x21, [x6, #136]
	stp x22, x23, [x6, #152]
	stp x24, x25, [x6, #168]
	stp x26, x27, [x6, #184]
	stp x28, x30, [x6, #200]
	str x19, [x6, #128]
	add x19, x6, #0
	.cfi_offset x19, -2432
	add x20, x2, #0
	.cfi_offset x20, -2424
	add x21, x0, #0
	.cfi_offset x21, -2416
	add x22, x1, #0
	.cfi_offset x22, -2408
	add x26, x3, #0
	.cfi_offset x26, -2376
	add x27, x4, #0
	.cfi_offset x27, -2368
	add x28, x5, #0
	.cfi_offset x28, -2360
	cbz x27, 20f
	movz x9, #15, lsl #0
	and x25, x27, x9
	.cfi_offset x25, -2384
	b 21f
	.cfi_restore x25
20:
	movz x9, #15, lsl #0
	and x25, x26, x9
	.cfi_offset x25, -2384
21:
	add x12, x20, #32
	movz x9, #0, lsl #0
	str x9, [x19, #96]
	str x9, [x19, #104]
	add x11, x19, #96
	add x13, x25, #0
	cbz x13, 22f
	lsr x14, x13, #2
	cbz x14, 23f
	lsr x14, x13, #3
	cbz x14, 25f
26:
	ldr x14, [x12, #0]
	str x14, [x11, #0]
	add x12, x12, #8
	add x11, x11, #8
	sub x13, x13, #8
	lsr x14, x13, #3
	cbnz x14, 26b
25:
	lsr x14, x13, #2
	cbz x14, 27f
	ldr w14, [x12, #0]
	str w14, [x11, #0]
	add x12, x12, #4
	add x11, x11, #4
	sub x13, x13, #4
27:
	cbz x13, 28f
29:
	ldrb w14, [x12, #0]
	strb w14, [x11, #0]
	add x12, x12, #1
	add x11, x11, #1
	sub x13, x13, #1
	cbnz x13, 29b
28:
	b 24f
23:
210:
	ldrb w14, [x12, #0]
	strb w14, [x11, #0]
	add x12, x12, #1
	add x11, x11, #1
	sub x13, x13, #1
	cbnz x13, 210b
24:
22:
	cbz x25, 211f
	movz x3, #1, lsl #0
	b 212f
211:
	movz x3, #0, lsl #0
212:
	add x0, x21, #240
	add x1, x20, #16
	add x4, x19, #512
	add x2, x19, #96
	umov x16, v8.d[0]
	.cfi_offset x30, -2352
	blr x16
	lsl x9, x26, #3
	rev x9, x9
	str x9, [x19, #96]
	lsl x9, x27, #3
	rev x9, x9
	str x9, [x19, #104]
	movz x3, #1, lsl #0
	add x0, x21, #240
	add x1, x20, #16
	add x4, x19, #512
	add x2, x19, #96
	umov x16, v8.d[0]
	blr x16
	ldr x9, [x20, #16]
	str x9, [x19, #0]
	ldr x9, [x20, #24]
	str x9, [x19, #8]
	add x0, x21, #0
	add x1, x22, #0
	add x2, x20, #0
	add x3, x19, #0
	movz x4, #1, lsl #0
	add x5, x19, #512
	umov x16, v9.d[0]
	blr x16
	ldr x9, [x19, #0]
	str x9, [x28, #0]
	ldr x9, [x19, #8]
	str x9, [x28, #8]
	ldp x20, x21, [x19, #136]
	.cfi_restore x20
	.cfi_restore x21
	ldp x22, x23, [x19, #152]
	.cfi_restore x22
	ldp x24, x25, [x19, #168]
	.cfi_restore x25
	ldp x26, x27, [x19, #184]
	.cfi_restore x26
	.cfi_restore x27
	ldp x28, x30, [x19, #200]
	.cfi_restore x28
	.cfi_restore x30
	ldr x19, [x19, #128]
	.cfi_restore x19
	add sp, sp, #2560
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
	.p2align 6
