import Lean
import AustrianLawLean

/-!
# Index der Deklarationen für die Webseite

Schreibt für jede Deklaration der Bibliothek (`AustrianLawLean`) und ihrer Abhängigkeiten (`Init`, `Std`,
`Lean`) eine Zeile `Name<TAB>Modul` auf die Standardausgabe, für jedes Modul eine Zeile `Modul<TAB>Modul<TAB>modul`. `site/build.py` liest die Zeilen und macht
jeden Namen in `<code>` zu einem Link auf die API-Dokumentation; ein Name, der nicht mehr existiert, ist dort
ein Fehler. Aufruf: `lake env lean --run verify/ApiIndex.lean > api-index.tsv`.
Interne Namen (Hilfslemmas des Compilers, private Namen) kommen nicht vor.
-/

open Lean

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := `AustrianLawLean }] {}
  let out ← IO.getStdout
  for (mod, data) in env.header.moduleNames.zip env.header.moduleData do
    out.putStrLn s!"{mod}\t{mod}\tmodul"
    for c in data.constNames do
      if c.isInternalDetail || isPrivateName c || c.isInternal then continue
      out.putStrLn s!"{c.toString (escape := false)}\t{mod}"
