module

public import VerifiedGarbage.TCB.Unwind
public import VerifiedGarbage.TCB.AArch64.Print

/-!
# AArch64 unwind information (prototype)

**Trusted for unwinding only.** The analysis (`Unwinder`, `TCB/Unwind.lean`)
of the AArch64 model's code that writes each function's DWARF call frame
information (AAPCS64's DWARF register numbers: `x<n>` is `n`, `sp` is 31;
"DWARF for the Arm 64-bit Architecture", AADWARF64 §4.1). At each
instruction it tells an unwinder:

* the CFA, the stack pointer on entry, as `sp + depth`: the frames open
  there (`TCB/Code.lean`: only the push and pop of a frame move the stack
  pointer, and frames are nested, so `depth` is known exactly everywhere);
* where the return address (the value of `x30` on entry) and the values of
  the callee-saved `x19`–`x28` on entry are: in their own register, in a
  stack slot at an offset from the CFA (`.cfi_offset`), in another
  general-purpose register (`.cfi_register`), or in memory at an offset from
  a register (`DW_CFA_expression` with `DW_OP_breg<n>`, as `.cfi_escape`),
  such as a scratch buffer whose address the caller passed;
* or that it does not know (`.cfi_undefined`), where the only copy is in a
  lane of a vector register, which some unwinders cannot read (LLVM's
  libunwind aborts on a vector register in a general-purpose register's
  rule), or nowhere the analysis follows. An unwinder stops there, as it
  stops today at every verified function.

## What the analysis follows

Each general-purpose register, each 64-bit lane of a vector register and
each 8 bytes of memory it knows hold a `Val`: the value some register held
on entry, plus a constant, or the CFA plus a constant. Copies (`add xd, xn,
#0`, `orr xd, xn, xn`, `mov vd.d[i], xn`, `umov xd, vn.d[i]`, whole vector
moves), offsets (`add`/`sub` of an immediate, `add xd, sp, #imm`), and
64-bit loads and stores at known addresses carry them; any other write
forgets what the destination held.

A store at an address it does not know (a pointer it did not follow, or
one computed from a register and an unknown amount) is assumed not to
overwrite memory it follows: the code is assumed never to overwrite, through
such a pointer, a copy of a saved register that it has not restored yet.
This is not proven. The frames below the stack pointer are forgotten when
they are popped.

## Calls

At a call, the row is what holds while the function called runs: the
return address the call leaves in `x30`, and what a linker veneer may leave
in `x16` and `x17`, are not the caller's, and a register the function
called writes is the caller's only if an unwinder recovers it through the
function's own unwind information: a callee-saved register that the
function keeps a known copy of at every instruction and restores
(`Summary.kept`). Each function called is summarized once, from its own
analysis, before the functions that call it (`prefetch`).
-/

@[expose] public section

namespace VG.AArch64.Unwind

/-- What the analysis knows a general-purpose register, a 64-bit lane of a
vector register or 8 bytes of memory hold. -/
inductive Val
  | none
  /-- The value `x<r>` held on entry, plus `k`. -/
  | entry (r : Nat) (k : Int)
  /-- The CFA (the stack pointer on entry), plus `k`. -/
  | cfa (k : Int)
  deriving DecidableEq, Repr, Inhabited

/-- Where 8 bytes of memory are: `k` bytes from the CFA (`(none, k)`), or
from the value `x<r>` held on entry (`(some r, k)`). -/
abbrev Addr := Option Nat × Int

/-- The address a value is, if the analysis follows it. -/
def Val.addr? : Val → Option Addr
  | .entry r k => some (some r, k)
  | .cfa k => some (Option.none, k)
  | .none => Option.none

/-- The value plus `d`. -/
def Val.add : Val → Int → Val
  | .entry r k, d => .entry r (k + d)
  | .cfa k, d => .cfa (k + d)
  | .none, _ => .none

/-- The order in which the memory the analysis follows is listed, so that
equal knowledge is one value. -/
def Addr.lt : Addr → Addr → Bool
  | (none, k), (none, k') => k < k'
  | (none, _), (some _, _) => true
  | (some _, _), (none, _) => false
  | (some r, k), (some r', k') => r < r' || (r == r' && k < k')

/-- What the analysis knows at a point of a function. -/
structure St where
  /-- The bytes of the frames open: the CFA is `sp + depth`. -/
  depth : Nat
  /-- `x0`–`x30`, by number (`x18` and `x29` are never written). -/
  gpr : Array Val
  /-- The 64-bit lanes of `v0`–`v31`: lane `i` of `v<n>` at `2 * n + i`. -/
  lane : Array Val
  /-- 8 bytes of memory at each address, in `Addr.lt` order. -/
  mem : List (Addr × Val)
  deriving DecidableEq

/-- The registers whose rules the unwind information gives: the
callee-saved `x19`–`x28` and the return address, `x30`. -/
def tracked : List Nat := [19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 30]

/-- The general-purpose registers a rule may name. -/
def gprs : List Nat := (List.range 31).filter fun r => r != 18 && r != 29

/-- The registers a rule may find memory from, best first: the callee-saved
ones, which every unwinder carries from frame to frame, then those of
`x0`–`x15` that the functions called say they keep (`lines`), then `x16`,
`x17` and `x30`. A caller's row is that of its call, where the analysis
knows nothing of these three (`callWrites`), so only the innermost frame's
rules find memory from them, from the registers an unwinder starts from. -/
def bases : List Nat := (List.range 10).map (· + 19) ++ List.range 18 ++ [30]

namespace St

/-- On entry: each register holds its own value, the stack pointer is the CFA. -/
def entry : St :=
  ⟨0, (List.range 31).toArray.map (Val.entry · 0), Array.replicate 64 .none, []⟩

def get (s : St) (r : Reg) : Val := s.gpr.getD r.index .none

def set (s : St) (r : Reg) (v : Val) : St := { s with gpr := s.gpr.setIfInBounds r.index v }

def getL (s : St) (v : VReg) (i : Nat) : Val :=
  if i < 2 then s.lane.getD (2 * v.index + i) .none else .none

def setL (s : St) (v : VReg) (i : Nat) (x : Val) : St :=
  if i < 2 then { s with lane := s.lane.setIfInBounds (2 * v.index + i) x } else s

/-- Both lanes of `v` forgotten. -/
def clobberV (s : St) (v : VReg) : St := (s.setL v 0 .none).setL v 1 .none

/-- The 8 bytes at `a`, if the analysis knows them. -/
def load (s : St) : Option Addr → Val
  | some a => ((s.mem.find? (·.1 == a)).map (·.2)).getD .none
  | none => .none

/-- `x` added to `mem`, in order. -/
def insert (x : Addr × Val) : List (Addr × Val) → List (Addr × Val)
  | [] => [x]
  | y :: ys => if Addr.lt x.1 y.1 then x :: y :: ys else y :: insert x ys

/-- A store of `w` bytes, holding `v` if they are 8, at `a`: what the
analysis knew of the bytes it overwrites is forgotten. Nothing, at an
address it does not follow (see the module docs). -/
def store (s : St) (a : Option Addr) (w : Nat) (v : Val) : St :=
  match a with
  | none => s
  | some (b, o) =>
    let mem := s.mem.filter fun ((b', o'), _) => !(b' == b && o' < o + w && o < o' + 8)
    { s with mem := if w == 8 && v != .none then insert ((b, o), v) mem else mem }

/-- The address of `[n, #off]`. -/
def addr (s : St) (n : Reg) (off : Int) : Option Addr := ((s.get n).add off).addr?

/-- The address of `[sp, #off]`. -/
def spAddr (s : St) (off : Int) : Option Addr := some (none, off - s.depth)

/-- The frame of `bytes` bytes at the stack pointer popped: what is below the
stack pointer then is forgotten (a signal handler may overwrite it). -/
def release (s : St) (bytes : Nat) : St :=
  let d := s.depth - bytes
  { s with depth := d, mem := s.mem.filter fun ((b, o), _) => !(b == none && o < -(d : Int)) }

end St

/-- The vector register an AdvSIMD or cryptographic instruction writes. -/
def vopDst : VOp → VReg
  | .mov d _ | .movi0 d | .dup _ d _ | .ins _ d _ _ | .dupS d _ _ | .dupE _ d _ _
  | .insE _ d _ _ _ | .cmeq _ d _ _ | .cmp _ _ d _ _ | .bsel _ d _ _ | .logic _ d _ _
  | .not d _ | .add _ d _ _ | .sub _ d _ _ | .addv _ d _ | .uaddlv _ d _
  | .shift _ _ d _ _ | .ext d _ _ _ | .rev _ d _ | .perm _ _ d _ _ | .tbl d _ _
  | .tblN _ _ d _ _ | .umull _ d _ _ | .umlal _ d _ _ | .umullH _ d _ _ | .umlalH _ d _ _
  | .mul d _ _ | .mla d _ _ | .mls d _ _ | .sqdmulh d _ _ | .umin d _ _ | .mulH _ d _ _
  | .mulHE _ d _ _ _ | .pmull _ d _ _ | .pmull8 _ d _ _ | .aese d _ | .aesd d _ | .aesmc d _
  | .aesimc d _ | .sha1 _ d _ _ | .sha1h d _ | .sha1su0 d _ _ | .sha1su1 d _
  | .sha256h d _ _ | .sha256h2 d _ _ | .sha256su0 d _ | .sha256su1 d _ _ | .sha512h d _ _
  | .sha512h2 d _ _ | .sha512su0 d _ | .sha512su1 d _ _ | .sm4e d _ | .sm4ekey d _ _
  | .sm3ss1 d _ _ _ | .sm3tt _ d _ _ _ | .sm3partw1 d _ _ | .sm3partw2 d _ _
  | .eor3 d _ _ _ | .bcax d _ _ _ | .rax1 d _ _ | .xar d _ _ _ | .xarS d _ _ => d

/-- The general-purpose registers an instruction writes (`blr`: those a call
writes). -/
def gprDsts : Instr → List Reg
  | .add _ d .. | .sub _ d .. | .adds _ d .. | .adcs _ d .. | .subs _ d .. | .sbcs _ d ..
  | .adc _ d .. | .sbc _ d .. | .csel _ d .. | .cselc _ d .. | .csneg _ d ..
  | .adrSym d _ | .addImm _ d .. | .subImm _ d .. | .logic _ _ d .. | .logicRor _ _ d ..
  | .bicRor _ d .. | .andImm d .. | .ror _ d .. | .extr _ d .. | .lsr _ d .. | .lsl _ d ..
  | .madd _ d .. | .mul _ d .. | .umulh d .. | .umaddl d .. | .umull d .. | .clz _ d ..
  | .rbit _ d .. | .rev32 d _ | .rev d _ | .movz _ d .. | .movn _ d .. | .movk _ d ..
  | .ldr _ d .. | .ldrb d .. | .ldrSp d _ | .addSp d _ | .ldrTbl _ d .. | .umov _ d ..
  | .mrsDit d | .pop d => [d]
  | .ldp t1 t2 .. | .popPair t1 t2 _ => [t1, t2]
  | .blr _ => [.x30, .x16, .x17]
  | _ => []

/-- The vector registers an instruction writes. -/
def vDsts : Instr → List VReg
  | .vop op => [vopDst op]
  | .ldrq t .. | .ldrqTbl t .. => [t]
  | .ldpq t1 t2 .. => [t1, t2]
  | _ => []

/-- After an AdvSIMD or cryptographic instruction. -/
def vstep (op : VOp) (s : St) : St :=
  match op with
  | .mov d n => let a := s.getL n 0; let b := s.getL n 1; (s.setL d 0 a).setL d 1 b
  | .ins .d2 d i n => s.setL d i (s.get n)
  | .ins a d i _ => s.setL d (i * a.esize / 64) .none
  | .dup .d2 d n => let v := s.get n; (s.setL d 0 v).setL d 1 v
  | .insE .d2 d i n j => s.setL d i (s.getL n j)
  | .insE a d i _ _ => s.setL d (i * a.esize / 64) .none
  | .dupE .d2 d n i => let v := s.getL n i; (s.setL d 0 v).setL d 1 v
  | op => s.clobberV (vopDst op)

/-- After a straight-line instruction. -/
def step (i : Instr) (s : St) : St :=
  match i with
  | .addImm .x d n imm => s.set d ((s.get n).add imm)
  | .subImm .x d n imm => s.set d ((s.get n).add (-(imm : Int)))
  | .logic .orr .x d n m => s.set d (if n == m then s.get n else .none)
  | .addSp d imm => s.set d (.cfa ((imm : Int) - s.depth))
  | .ldr .x t n off => s.set t (s.load (s.addr n off))
  | .ldp t1 t2 n off =>
    let v1 := s.load (s.addr n off)
    let v2 := s.load (s.addr n (off + 8))
    (s.set t1 v1).set t2 v2
  | .ldrSp t off => s.set t (s.load (s.spAddr off))
  | .str sz t n off => s.store (s.addr n off) sz.bytes (if sz == .x then s.get t else .none)
  | .strb _ n off => s.store (s.addr n off) 1 .none
  | .stp t1 t2 n off =>
    (s.store (s.addr n off) 8 (s.get t1)).store (s.addr n (off + 8)) 8 (s.get t2)
  | .strSp t off => s.store (s.spAddr off) 8 (s.get t)
  | .strq t n off =>
    (s.store (s.addr n off) 8 (s.getL t 0)).store (s.addr n (off + 8)) 8 (s.getL t 1)
  | .stpq t1 t2 n off =>
    let s := (s.store (s.addr n off) 8 (s.getL t1 0)).store (s.addr n (off + 8)) 8 (s.getL t1 1)
    (s.store (s.addr n (off + 16)) 8 (s.getL t2 0)).store (s.addr n (off + 24)) 8 (s.getL t2 1)
  | .ldrq t n off =>
    let v0 := s.load (s.addr n off)
    let v1 := s.load (s.addr n (off + 8))
    (s.setL t 0 v0).setL t 1 v1
  | .ldpq t1 t2 n off =>
    let vs := [0, 8, 16, 24].map fun k => s.load (s.addr n (off + k))
    (((s.setL t1 0 (vs.getD 0 .none)).setL t1 1 (vs.getD 1 .none)).setL t2 0
      (vs.getD 2 .none)).setL t2 1 (vs.getD 3 .none)
  | .umov .x d n i => s.set d (s.getL n i)
  | .vop op => vstep op s
  | i => (vDsts i).foldl St.clobberV ((gprDsts i).foldl (fun s r => s.set r .none) s)

/-- After the push of a frame. -/
def push (i : Instr) (s : St) : St :=
  match i with
  | .push r =>
    let d := s.depth + 16
    ({ s with depth := d }).store (some (none, -(d : Int))) 8 (s.get r)
  | .pushPair t1 t2 bytes =>
    let d := s.depth + bytes
    let (v1, v2) := (s.get t1, s.get t2)
    (({ s with depth := d }).store (some (none, -(d : Int))) 8 v1).store
      (some (none, -(d : Int) + 8)) 8 v2
  | .alloc bytes => { s with depth := s.depth + bytes }
  | _ => s

/-- After the pop of a frame. -/
def pop (i : Instr) (s : St) : St :=
  match i with
  | .pop r => (s.release 16).set r (s.load (s.spAddr 0))
  | .popPair t1 t2 bytes =>
    let (v1, v2) := (s.load (s.spAddr 0), s.load (s.spAddr 8))
    ((s.release bytes).set t1 v1).set t2 v2
  | .free bytes => s.release bytes
  | _ => s

/-- What the analysis of a function gives its callers, each as a mask of
registers by number: the general-purpose registers whose values an unwinder
recovers through it while it runs (`kept`: those it never writes, and the
callee-saved ones it restores and keeps a known copy of at every
instruction), and those (`wroteG`) and the vector registers (`wroteV`) it
or a function it calls may write; and what each general-purpose register
holds when it returns (`final`), as a value of its registers on entry (a
function may return a copy of another register, such as a pointer it was
passed). -/
structure Summary where
  kept : Nat
  wroteG : Nat
  wroteV : Nat
  final : Array Val
  deriving Inhabited

/-- The mask of the registers `rs`. -/
def maskG (rs : List Reg) : Nat := rs.foldl (fun m r => m ||| 1 <<< r.index) 0
def maskV (vs : List VReg) : Nat := vs.foldl (fun m v => m ||| 1 <<< v.index) 0

/-- What a call writes itself: the return address, and what a veneer may. -/
def callWrites : Nat := maskG [.x30, .x16, .x17]

/-- The summaries of the functions called so far, by name. -/
abbrev Memo := List (String × Summary)

/-- `s`, with what the registers of the mask `g` and the vector registers
of the mask `v` hold forgotten. -/
def St.clobberMasks (s : St) (g v : Nat) : St :=
  { s with
    gpr := (List.range s.gpr.size).toArray.map fun r =>
      if g.testBit r then .none else s.gpr.getD r .none
    lane := (List.range s.lane.size).toArray.map fun j =>
      if v.testBit (j / 2) then .none else s.lane.getD j .none }

/-- While the function whose summary is `sm` runs (`none`: a function the
analysis knows nothing of), and after it returns. -/
def call (sm : Option Summary) (s : St) : St × St :=
  match sm with
  | none =>
    let s' := s.clobberMasks (2 ^ 31 - 1) (2 ^ 32 - 1)
    (s', s')
  | some sm =>
    let lost := (2 ^ 31 - 1) - (sm.kept &&& ((2 ^ 31 - 1) - callWrites))
    let during := s.clobberMasks lost sm.wroteV
    -- After: what the function returns each register with, in the caller's terms.
    let after := { s.clobberMasks 0 sm.wroteV with
      gpr := (List.range s.gpr.size).toArray.map fun r =>
        if callWrites.testBit r then .none
        else if !sm.wroteG.testBit r then s.gpr.getD r .none
        else match sm.final.getD r .none with
          | .entry g k => (s.gpr.getD g .none).add k
          -- The function's CFA is the stack pointer at the call.
          | .cfa k => .cfa (k - s.depth)
          | .none => .none }
    (during, after)

def joinV (a b : Val) : Val := if a == b then a else .none

/-- What holds on both paths. -/
def join (a b : St) : St :=
  { depth := a.depth
    gpr := (List.zipWith joinV a.gpr.toList b.gpr.toList).toArray
    lane := (List.zipWith joinV a.lane.toList b.lane.toList).toArray
    mem := a.mem.filter fun e => b.mem.contains e }

/-- Nothing known but the frames. -/
def forget (s : St) : St :=
  { s with gpr := s.gpr.map fun _ => .none, lane := s.lane.map fun _ => .none, mem := [] }

/-- Where an unwinder finds the value `x<t>` held on entry. -/
inductive Rule
  | same
  /-- At the CFA plus `o`. -/
  | offset (o : Int)
  /-- In `x<g>`. -/
  | reg (g : Nat)
  /-- At `x<g>` plus `o`. -/
  | expr (g : Nat) (o : Int)
  | undef
  deriving DecidableEq

/-- The rule for `x<t>` in the state `s`: its own register, else a stack
slot, else another register, else memory at an offset from a register,
else unknown. -/
def St.rule (s : St) (t : Nat) : Rule :=
  let v := Val.entry t 0
  if s.gpr.getD t .none == v then .same else
  match s.mem.find? fun ((b, _), x) => b == none && x == v with
  | some ((_, o), _) => .offset o
  | none =>
  match gprs.find? fun g => s.gpr.getD g .none == v with
  | some g => .reg g
  | none =>
  let viaReg (r : Nat) (o : Int) : Option Rule := bases.findSome? fun g =>
    match s.gpr.getD g .none with
    | .entry r' k => if r' == r then some (.expr g (o - k)) else none
    | _ => none
  match s.mem.findSome? fun ((b, o), x) =>
      if x == v then (match b with | some r => viaReg r o | none => none) else none with
  | some rule => rule
  | none => .undef

/-- `v` in SLEB128, the bytes of a DWARF signed number (at most 10). -/
def sleb (v : Int) : List Nat := go 10 v
where
  go : Nat → Int → List Nat
    | 0, _ => []
    | n + 1, v =>
      let b := (v % 128).toNat
      let v' := v / 128
      if (v' == 0 && b < 64) || (v' == -1 && b ≥ 64) then [b] else (b + 128) :: go n v'

/-- The directive that gives `x<t>` the rule `r`. `DW_CFA_expression` (0x10,
DWARF 5 §6.4.2.3) with `DW_OP_breg<g>` (0x70 + g, §2.5.1.2) has no
directive of its own: `.cfi_escape` writes its bytes. -/
def Rule.directive (t : Nat) : Rule → String
  | .same => s!".cfi_restore x{t}"
  | .offset o => s!".cfi_offset x{t}, {o}"
  | .reg g => s!".cfi_register x{t}, x{g}"
  | .expr g o =>
    let e := (0x70 + g) :: sleb o
    s!".cfi_escape 0x10, {t}, {e.length}, " ++ ", ".intercalate (e.map toString)
  | .undef => s!".cfi_undefined x{t}"

/-- Whether the value `x<t>` held on entry is where the rule `r` says in `s`. -/
def St.holds (s : St) (t : Nat) : Rule → Bool
  | .same => s.gpr.getD t .none == .entry t 0
  | .offset o => s.mem.contains ((none, o), .entry t 0)
  | .reg g => s.gpr.getD g .none == .entry t 0
  | .expr g o => s.mem.any fun ((b, o'), x) => x == .entry t 0 &&
      match b, s.gpr.getD g .none with
      | some r, .entry r' k => r == r' && o' - k == o
      | _, _ => false
  | .undef => false

/-- The rules in force: the CFA's offset from the stack pointer, and the rule
of each register of `tracked`, in order. -/
structure Row where
  depth : Nat
  rules : List Rule
  deriving DecidableEq

/-- On entry: each register in itself, the CFA the stack pointer. -/
def entryRow : Row := ⟨0, tracked.map fun _ => .same⟩

/-- The rules in `s`, given those in force, `r`: its own register where the
value is there, else the rule in force if it still holds, else `St.rule`'s. -/
def row (r : Row) (s : St) : Row :=
  ⟨s.depth, (tracked.zip r.rules).map fun (t, old) =>
    if s.holds t .same then .same else if s.holds t old then old else s.rule t⟩

/-- The directives that change the rules `a` to `b`. -/
def diff (a b : Row) : List String :=
  (if a.depth != b.depth then [s!".cfi_def_cfa_offset {b.depth}"] else []) ++
    ((tracked.zip a.rules).zip b.rules).filterMap fun ((t, ra), rb) =>
      if ra == rb then none else some (rb.directive t)

/-- The analysis, with the summaries `memo` of the functions the code calls. -/
def unwinder (memo : Memo) : Unwinder isa where
  St := St
  beq a b := a == b
  entry := .entry
  step := step
  push := push
  pop := pop
  call n _ := call ((memo.find? (·.1 == n)).map (·.2))
  join := join
  forget := forget
  Row := Row
  entryRow := entryRow
  row := row
  diff := diff
  start := [".cfi_startproc"]
  stop := [".cfi_endproc"]

/-- The registers `c` may write, and the functions it calls (`memo`), as
masks of general-purpose and of vector registers. -/
def writes (memo : Memo) : Code Instr Cond → Nat × Nat
  | .block is => is.foldl (fun (g, v) i => (g ||| maskG (gprDsts i), v ||| maskV (vDsts i))) (0, 0)
  | .seq a b | .ite _ a b =>
    let (g, v) := writes memo a
    let (g', v') := writes memo b
    (g ||| g', v ||| v')
  | .loop b _ => writes memo b
  | .frame i b j =>
    let (g, v) := writes memo b
    (g ||| maskG (gprDsts i) ||| maskG (gprDsts j), v)
  | .call n _ => callOf n
  | .icall _ n _ nx =>
    let (g, v) := callOf n
    let (g', v') := writes memo nx
    (g ||| g', v ||| v')
where
  callOf (n : String) : Nat × Nat :=
    match memo.find? (·.1 == n) with
    | some (_, sm) => (sm.wroteG ||| callWrites, sm.wroteV)
    | none => (2 ^ 31 - 1, 2 ^ 32 - 1)

/-- The summary of the function whose code is `body`, from its analysis
with the summaries `memo` of the functions it calls (`Summary`). -/
def summarize (memo : Memo) (body : Code Instr Cond) : Summary :=
  let U := unwinder memo
  let (wroteG, wroteV) := writes memo body
  let (l, k, _, final) := printer.lowerU U body U.entry 0
  let states := (l ++ k).map (·.2)
  let restores (r : Nat) : Bool := final.gpr.getD r .none == .entry r 0
  let mask (p : Nat → Bool) : Nat := gprs.foldl (init := 0) fun m r => if p r then m ||| 1 <<< r else m
  let kept := mask fun r => !wroteG.testBit r ||
    (19 ≤ r && r ≤ 28 && restores r && states.all fun (s : St) => s.rule r != .undef)
  ⟨kept, wroteG, wroteV, final.gpr⟩

/-- `memo` with the summary of every function `c` calls, and the functions
they call, each before those that call it. -/
def prefetch : Code Instr Cond → Memo → Memo
  | .block _, m => m
  | .seq a b, m | .ite _ a b, m => prefetch b (prefetch a m)
  | .loop b _, m | .frame _ b _, m => prefetch b m
  | .call n b, m =>
    if m.any (·.1 == n) then m else
    let m := prefetch b m
    (n, summarize m b) :: m
  | .icall _ n b nx, m =>
    let m := if m.any (·.1 == n) then m else
      let m := prefetch b m
      (n, summarize m b) :: m
    prefetch nx m

/-- The lines `lines` of the function whose code is `body`
(`printer.function body`), with its unwind information.

A caller's rule may find a value at an offset from one of `x0`–`x15`
(`Rule.expr`) across a call that keeps the register (`Summary.kept`). An
unwinder takes a register the unwind information does not mention to keep
its value (libgcc) or, for those AAPCS64 does not preserve, to have none
(elfutils' `libdw`, which `perf` uses): so each function says
`.cfi_same_value` of those of `x0`–`x15` it, and the functions it calls,
never write. -/
def lines (body : Code Instr Cond) (lines : List Line) : Except String (List Line) := do
  let memo := prefetch body []
  let ls ← printer.unwindLines (unwinder memo) body lines
  let (wroteG, _) := writes memo body
  let same := ((List.range 16).filter fun r => !wroteG.testBit r).map fun r =>
    Line.text s!".cfi_same_value x{r}"
  return ls.take 1 ++ same ++ ls.drop 1

end VG.AArch64.Unwind
