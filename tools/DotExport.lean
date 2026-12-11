import AustrianLawLean.Grundlagen.Pflichtschablone
import AustrianLawLean.ABGB.Verzug
import AustrianLawLean.KSchG.RuecktrittAblauf
import AustrianLawLean.EMRK.EingriffAblauf

/-!
# Schreibt die DOT-Dateien der Beispiele (AP 200)

Aufruf (aus dem Wurzelverzeichnis des Projekts, nach `lake build` der vier Module):

    tools/begrenzt.sh lake env lean --run tools/DotExport.lean [Verzeichnis]

oder, mit anschließendem Rendern der SVG-Dateien durch Graphviz, `tools/dot_export.sh`. Das Verzeichnis ist voreingestellt `site/dot`.
Die Diagramme selbst kommen aus Lean (`Diagramm.toDot`); dieses Skript schreibt sie nur in Dateien.
-/

open AustrianLawLean
open AustrianLawLean.Grundlagen.Diagramm

/-- Die Beispieldiagramme: Dateiname (ohne Endung) und Diagramm. -/
def beispiele : List (String × Diagramm) :=
  [ ("pflicht-beispiel",
      Grundlagen.Pflichtschablone.beispiel.diagramm [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩),
    ("abgb-verzug", ABGB.Verzug.ablaufBeispiel),
    ("kschg-ruecktritt", KSchG.RuecktrittAblauf.diagrammBeispiel),
    ("emrk-eingriff", EMRK.EingriffAblauf.pfadBeispiel) ]

def main (args : List String) : IO Unit := do
  let verz := args.headD "site/dot"
  IO.FS.createDirAll verz
  for (name, d) in beispiele do
    IO.FS.writeFile s!"{verz}/{name}.dot" d.toDot
    IO.println s!"{verz}/{name}.dot"
