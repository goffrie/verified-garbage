module

public import VerifiedGarbage.TCB.Print

/-!
# Unwind information: DWARF call frame information for the printed code

**Trusted for unwinding only. Prototype.** The proofs establish the calling
convention on entry and on return, not where a function keeps its return
address and the registers it must preserve in between. An unwinder (a
debugger, a sampling profiler, a crash reporter) asks exactly that at
every instruction: how to find the caller's frame (the canonical frame
address, CFA, which on AArch64 is the stack pointer on entry), the return
address and the callee-saved registers. This module computes the answer
from the structured code, with an analysis of the target's instructions
(`Unwinder`), and writes it as the assembler's call frame information
directives (`.cfi_*`), between the lines `Printer.lower` prints.

Nothing the model runs depends on it: the directives emit no instructions,
only the object's unwind tables (`.eh_frame`). So a mistake here cannot
change what a function computes or leaks. It can make an unwinder recover a
wrong frame, as the absence of any unwind information can today.

## How it fits the printer

`Printer.lowerU` lowers code exactly as `Printer.lower` does, and pairs each
line with what the analysis knows at it: at an instruction, what holds
before it runs (the row an unwinder uses when the instruction is the next
to run); at a call, what holds while the function called runs (the row an
unwinder uses for a caller's frame, at the address of the call, one before
the return address). `Unwinder.directives` then writes the lines in order,
and before each line whose rules differ from those in force, the
directives that change them (`Unwinder.diff`), with the function's opening
and closing directives around them (`Printer.unwindLines`). The emitter compares the lines without
the directives with `Printer.function`'s (`Printer.unwindLines`), so the
two lowerings cannot drift apart unnoticed.

Where control flow joins (after an `ite`, at the head of a loop), the
analysis keeps only what holds on every path (`Unwinder.join`). A loop's
head is a fixed point, reached in a bounded number of rounds, or else
everything but the frames is forgotten (`Unwinder.forget`).
-/

@[expose] public section

namespace VG

/-- An analysis of a function's code for its unwind information: what it
knows at each point (`St`), how each part of the code changes it, and the
directives that describe it to an unwinder. -/
structure Unwinder (M : ISA) where
  /-- What the analysis knows at a point of the code. -/
  St : Type
  /-- Whether two states are the same. -/
  beq : St → St → Bool
  /-- At the function's entry. -/
  entry : St
  /-- After a straight-line instruction. -/
  step : M.Instr → St → St
  /-- After the push of a frame. -/
  push : M.Instr → St → St
  /-- After the pop of a frame. -/
  pop : M.Instr → St → St
  /-- While the function `name`, whose code is `body`, runs (the row of the
  call instruction, which an unwinder uses for this frame while the function
  runs), and after it returns. -/
  call : String → Code M.Instr M.Cond → St → St × St
  /-- What holds at a point that two paths reach, in these states. -/
  join : St → St → St
  /-- Nothing known but the frames: below every state with the same frames. -/
  forget : St → St
  /-- The unwind rules in force at a point. -/
  Row : Type
  /-- The rules on entry. -/
  entryRow : Row
  /-- The rules in a state, given those in force before it: those that still
  hold there are kept, so that the tables change no more than they must. -/
  row : Row → St → Row
  /-- The directives that change the first rules to the second (none if they
  are the same). -/
  diff : Row → Row → List String
  /-- The directives that open a function's unwind information. -/
  start : List String
  /-- The directives that close it. -/
  stop : List String

namespace Unwinder

variable {M : ISA} (U : Unwinder M)

/-- The rounds of the analysis of a loop before it gives up and forgets
(`fix`). Each round of a loop whose state changes loses a fact, and a state
has a few dozen. -/
def loopFuel : Nat := 24

/-- The state at the head of a loop entered in `s` whose body takes a state
to `body` of it: `x` with `x = join x (body x)`, starting from `s`, so that
each round only forgets (`join`), and what holds in `x` holds in `s` and in
`body x`; `forget s` if that takes more than `n` rounds. -/
def fix (body : U.St → U.St) (s : U.St) : Nat → U.St → U.St
  | 0, _ => U.forget s
  | n + 1, x =>
    let x' := U.join x (body x)
    if U.beq x' x then x else fix body s n x'

/-- The functions an indirect call may reach: the call's and those of the
chain `next` (`Code.icall`). -/
def icallTargets : Code M.Instr M.Cond → List (String × Code M.Instr M.Cond)
  | .icall _ n b nx => (n, b) :: icallTargets nx
  | _ => []

/-- While one of the functions `cs` runs, and after it returns. -/
def callAny (cs : List (String × Code M.Instr M.Cond)) (s : U.St) : U.St × U.St :=
  match cs with
  | [] => (s, s)
  | (n, b) :: rest => rest.foldl (fun (d, a) (n, b) =>
      let (d', a') := U.call n b s
      (U.join d d', U.join a a')) (U.call n b s)

/-- The state after `c`, from `s`. -/
def run : Code M.Instr M.Cond → U.St → U.St
  | .block is, s => is.foldl (fun s i => U.step i s) s
  | .seq a b, s => run b (run a s)
  | .ite _ t e, s => U.join (run e s) (run t s)
  | .loop b _, s => run b (U.fix (run b) s loopFuel s)
  | .call n b, s => (U.call n b s).2
  | .frame i b j, s => U.pop j (run b (U.push i s))
  | .icall _ n b nx, s => (U.callAny ((n, b) :: icallTargets nx) s).2

end Unwinder

variable {M : ISA} (P : Printer M) (U : Unwinder M)

/-- The lines `ls`, each in the state `s`. -/
def Unwinder.ann (ls : List Line) (s : U.St) : List (Line × U.St) := ls.map (·, s)

/-- Whether a line is a printer's comment, the text of the instruction whose
machine code the next line has: it has no address. -/
def Unwinder.isComment : Line → Bool
  | .text l => l.startsWith "// "
  | _ => false

/-- The lines `ls` of one instruction, which runs from `s` to `s'`: those up
to its first machine instruction in `s`, the others (a second machine
instruction, as of `adrp` and `add`) in `s'`. -/
def Unwinder.instrAnn (ls : List Line) (s s' : U.St) : List (Line × U.St) :=
  go ls false
where
  go : List Line → Bool → List (Line × U.St)
    | [], _ => []
    | l :: ls, seen =>
      if seen then (l, s') :: go ls true
      else (l, s) :: go ls (!Unwinder.isComment l)

/-- The lines of the straight-line instructions `is`, each in its state, and
the state after them, from `s`. -/
def Printer.blockU : List M.Instr → U.St → List (Line × U.St) × U.St
  | [], s => ([], s)
  | i :: is, s =>
    let s' := U.step i s
    let (ls, s'') := blockU is s'
    (U.instrAnn ((P.symLines i).getD (P.instr i)) s s' ++ ls, s'')

/-- `Printer.lower`, with each line in the state the analysis `U` gives it
(see the module docs), and the state after the code: the lines in place,
the lines of its cold branches, the next unused label number and the state
after `c`, from `s`. Its lines are `Printer.lower`'s, in the same order
(`Printer.unwindLines` checks it). -/
def Printer.lowerU :
    Code M.Instr M.Cond → U.St → Nat → List (Line × U.St) × List (Line × U.St) × Nat × U.St
  | .block is, s, n =>
    let (ls, s) := P.blockU U is s
    (ls, [], n, s)
  | .seq c₁ c₂, s, n =>
    let (l₁, k₁, n, s) := lowerU c₁ s n
    let (l₂, k₂, n, s) := lowerU c₂ s n
    (l₁ ++ l₂, k₁ ++ k₂, n, s)
  | .ite c (.seq (.seq (.block []) (.block [])) t) e, s, n =>
    let lCold := labelNum n
    let lBack := labelNum (n + 1)
    let (le, ke, n, se) := lowerU e s (n + 2)
    let (lt, kt, n, st) := lowerU t s n
    let sj := U.join se st
    (U.ann (P.branch c (lCold ++ "f")) s ++ le ++ [(.text (lBack ++ ":"), sj)],
      ke ++ [(.text (lCold ++ ":"), s)] ++ lt ++ [(.text (P.jump (lBack ++ "b")), st)] ++ kt,
      n, sj)
  | .ite c (.block []) e, s, n =>
    let lEnd := labelNum n
    let (le, ke, n, se) := lowerU e s (n + 1)
    let sj := U.join se s
    (U.ann (P.branch c (lEnd ++ "f")) s ++ le ++ [(.text (lEnd ++ ":"), sj)], ke, n, sj)
  | .ite c t e, s, n =>
    let lThen := labelNum n
    let lEnd := labelNum (n + 1)
    let (le, ke, n, se) := lowerU e s (n + 2)
    let (lt, kt, n, st) := lowerU t s n
    let sj := U.join se st
    (U.ann (P.branch c (lThen ++ "f")) s ++ le ++
        [(.text (P.jump (lEnd ++ "f")), se), (.text (lThen ++ ":"), s)] ++
        lt ++ [(.text (lEnd ++ ":"), sj)], ke ++ kt, n, sj)
  | .loop body c, s, n =>
    let lTop := labelNum n
    let x := U.fix (U.run body) s Unwinder.loopFuel s
    let (lb, kb, n, sb) := lowerU body x (n + 1)
    ([(.text (lTop ++ ":"), x)] ++ lb ++ U.ann (P.branch c (lTop ++ "b")) sb, kb, n, sb)
  | .call name body, s, n =>
    let (sd, s') := U.call name body s
    ([(.call name, sd)], [], n, s')
  | .frame i body j, s, n =>
    let s₁ := U.push i s
    let (lb, kb, n, sb) := lowerU body s₁ n
    let s' := U.pop j sb
    (U.instrAnn ((P.symLines i).getD (P.instr i)) s s₁ ++ lb ++
      U.instrAnn ((P.symLines j).getD (P.instr j)) sb s', kb, n, s')
  | .icall i name body next, s, n =>
    let (sd, s') := U.callAny ((name, body) :: Unwinder.icallTargets next) s
    (U.ann ((P.symLines i).getD (P.instr i)) sd, [], n, s')

/-- `Printer.function`, each line in its state (`lowerU`): the lowered code,
the return, and the cold branches' code after it. -/
def Printer.functionU (body : Code M.Instr M.Cond) : List (Line × U.St) :=
  let (l, k, _, s) := P.lowerU U body U.entry 0
  l ++ U.ann P.ret s ++ k

/-- The lines `ls`, each in its state, with the directives that change the
unwind rules before each line whose rules differ from those in force, `r`,
which are those of the state `cur` (or of one before it). -/
def Unwinder.directives : U.St → U.Row → List (Line × U.St) → List Line
  | _, _, [] => []
  | cur, r, (l, s) :: ls =>
    if U.beq cur s then l :: directives cur r ls
    else
      let r' := U.row r s
      (U.diff r r').map .text ++ l :: directives s r' ls

/-- The lines of the function whose code is `body` and whose printed lines
are `lines` (`Printer.function body`), with its unwind information: the
opening directives, the lines with the directives between them
(`Unwinder.directives`), and the closing directives. An error if the lines
`lowerU` gives are not `lines`. -/
def Printer.unwindLines (body : Code M.Instr M.Cond) (lines : List Line) :
    Except String (List Line) :=
  let ann := P.functionU U body
  if ann.map (·.1) == lines then
    pure (U.start.map .text ++ U.directives U.entry U.entryRow ann ++ U.stop.map .text)
  else throw "the lines of the unwind analysis are not the printer's"

end VG
