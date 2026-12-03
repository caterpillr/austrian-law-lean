import Lean
import AustrianLawLean

/-!
# Axiom-Prüfung für die ganze Bibliothek

Jede Deklaration jedes `AustrianLawLean`-Moduls darf nur von `propext`, `Classical.choice` und
`Quot.sound` abhängen. Ein `sorry` erscheint hier als `sorryAx`, eine `axiom`-Deklaration als sie
selbst. Die CI führt diese Datei aus: `lake env lean verify/Axioms.lean` schlägt bei jedem anderen
Axiom fehl. (Übernommen aus math-convex-analysis.)
-/

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut count : Nat := 0
  let mut bad : Array MessageData := #[]
  for (mod, data) in env.header.moduleNames.zip env.header.moduleData do
    unless mod.getRoot == `AustrianLawLean do continue
    for c in data.constNames do
      count := count + 1
      let axs ← liftCoreM (collectAxioms c)
      let extra := axs.toList.filter (· ∉ allowed)
      unless extra.isEmpty do bad := bad.push m!"{c}: {extra}"
  if count == 0 then
    throwError "keine Deklarationen in `AustrianLawLean`-Modulen gefunden"
  unless bad.isEmpty do
    throwError m!"Axiome außerhalb von {allowed}:\n{MessageData.joinSep bad.toList "\n"}"
  logInfo m!"OK: {count} Deklarationen, Axiome innerhalb von {allowed}"
