// The functions of `src/dit.rs` of `verified-garbage-asm-aarch64`, as text: generated from
// Lean (`lean/VerifiedGarbage/TCB/Rust.lean`) with them, and not compiled.
// Each instruction the printer encodes is here as its text, and in
// `src/` as its machine code, which `lean/VerifiedGarbage/TCB/<ISA>/Encode.lean`
// gives.

vg_dit_enter:
	.cfi_startproc
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x3
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x9
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	mrs x0, DIT
	lsr x0, x0, #24
	cbz x0, 20f
	b 21f
20:
	msr DIT, #1
21:
	ret
	.cfi_endproc
	.p2align 6

vg_dit_enter_dsb:
	.cfi_startproc
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x3
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x9
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	mrs x0, DIT
	lsr x0, x0, #24
	cbz x0, 20f
	b 21f
20:
	msr DIT, #1
	dsb sy
	isb
21:
	ret
	.cfi_endproc
	.p2align 6

vg_dit_enter_sb:
	.cfi_startproc
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x3
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x9
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	mrs x0, DIT
	lsr x0, x0, #24
	cbz x0, 20f
	b 21f
20:
	msr DIT, #1
	sb
21:
	ret
	.cfi_endproc
	.p2align 6

vg_dit_clear:
	.cfi_startproc
	.cfi_same_value x0
	.cfi_same_value x1
	.cfi_same_value x2
	.cfi_same_value x3
	.cfi_same_value x4
	.cfi_same_value x5
	.cfi_same_value x6
	.cfi_same_value x7
	.cfi_same_value x8
	.cfi_same_value x9
	.cfi_same_value x10
	.cfi_same_value x11
	.cfi_same_value x12
	.cfi_same_value x13
	.cfi_same_value x14
	.cfi_same_value x15
	msr DIT, #0
	ret
	.cfi_endproc
	.p2align 6
