import Lean
import EuLawLean

/-!
Checks that every declaration defined in an `EuLawLean` module depends only on the standard
axioms `propext`, `Classical.choice` and `Quot.sound`: no `sorryAx`, no `Lean.ofReduceBool`
(from `native_decide`) and no axiom of our own. Run with `lake env lean verify/Axioms.lean`.
The idea comes from pzauner/eu-law-lean (MIT).
-/

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mods := env.header.moduleNames
  let mut n : Nat := 0
  let mut bad : Array String := #[]
  for (name, _) in env.constants.map₁.toList do
    if name.isInternal then continue
    let some idx := env.getModuleIdxFor? name | continue
    let some m := mods[idx.toNat]? | continue
    unless (`EuLawLean).isPrefixOf m do continue
    n := n + 1
    let axs ← liftCoreM <| Lean.collectAxioms name
    for a in axs do
      unless allowed.contains a do
        bad := bad.push s!"{name} uses {a}"
  if bad.isEmpty then
    logInfo m!"{n} declarations checked, only standard axioms"
  else
    throwError m!"{bad.size} declarations use other axioms:\n{String.intercalate "\n" bad.toList}"
