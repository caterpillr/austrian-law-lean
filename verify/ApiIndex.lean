import Lean

/-!
# Index der Deklarationen für die Webseite

Schreibt für jede Deklaration der Bibliothek (`AustrianLawLean`) und ihrer Abhängigkeiten (`Init`, `Std`,
`Lean`) eine Zeile `Name<TAB>Modul` auf die Standardausgabe, für jedes Modul eine Zeile `Modul<TAB>Modul<TAB>modul`. `site/build.py` liest die Zeilen und macht
jeden Namen in `<code>` zu einem Link auf die API-Dokumentation; ein Name, der nicht mehr existiert, ist dort
ein Fehler. Aufruf: `lake env lean --run verify/ApiIndex.lean > api-index.tsv`.
Interne Namen (Hilfslemmas des Compilers, private Namen) kommen nicht vor.

Die Moduldateien (`.olean`) werden einzeln gelesen, den Importen nach ab `AustrianLawLean`. Ein `importModules` der
ganzen Bibliothek brauchte zuletzt über 6 GB Speicher, das Lesen rund 200 MB. Es fehlen dadurch nur wenige automatisch
erzeugte Hilfssätze der Kernbibliothek (`….induct_unfolding` u. ä.), die Lean getrennt ablegt.
-/

open Lean

/-- Gibt das Modul `mod` und alle direkt oder mittelbar importierten Module mit ihren Deklarationen aus, jedes einmal. -/
partial def besuche (gesehen : IO.Ref NameSet) (out : IO.FS.Stream) (mod : Name) : IO Unit := do
  if (← gesehen.get).contains mod then return
  gesehen.modify (·.insert mod)
  let (data, _) ← readModuleData (← findOLean mod)
  for i in data.imports do
    besuche gesehen out i.module
  out.putStrLn s!"{mod}\t{mod}\tmodul"
  for c in data.constNames do
    if c.isInternalDetail || isPrivateName c || c.isInternal then continue
    out.putStrLn s!"{c.toString (escape := false)}\t{mod}"

def main : IO Unit := do
  initSearchPath (← findSysroot)
  besuche (← IO.mkRef {}) (← IO.getStdout) `AustrianLawLean
