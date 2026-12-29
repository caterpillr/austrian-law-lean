import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt

/-!
# Landes-Tierzuchtgesetze: Strafrahmen

Gemeinsamer Rahmen für die Strafbestimmungen der sieben Landes-Tierzuchtgesetze (Kärnten, Niederösterreich,
Oberösterreich, Salzburg, Tirol, Vorarlberg, Wien). Jedes Land hat seine Datei `<Land>/Strafen.lean` mit dem
Strafparagraphen; hier steht nur, welche Angaben ein Strafparagraph macht und was ein Schweigen bedeutet.

Fassung: RIS, geltende Fassungen am 29. Dezember 2026 (Dokumentnummern je Land im Kopf der Datei des Landes).

Jedes Feld ist `Geregelt`: `wert` heißt, das Gesetz sagt es ausdrücklich; `schweigt` heißt, der Strafparagraph
sagt dazu nichts. Ein Schweigen ist weder Null noch „nein“ und wird nicht aus einem anderen Gesetz ergänzt. Ob
das Verwaltungsstrafrecht des Landes etwas anderes bestimmt, ist hier nicht gelesen (siehe „Nicht modelliert“
in den Dateien der Länder).

## Geltungsbeginn

Jeder Strafparagraph hat seinen Tag `inkraft` (Beginn der geltenden Fassung laut RIS-Verzeichnis, 29. Dezember 2026).
Eine Prüfung für eine Tat davor gibt `nichtGeregelt`, nie „zulässig“ oder „ueberschritten“. Beispiel: Vor dem
29. Juli 2020 ist für Kärnten keine Höchstgrenze modelliert (`KTZG` und `Vergleich.kaernten_fassungsbeginn`).

Nicht modelliert: die einzelnen Tatbestände (Ziffern der Aufzählungen, Verpflichtungen nach der Verordnung (EU)
2016/1012), Anerkennung und Genehmigung von Zuchtverbänden und Zuchtprogrammen, Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Tierzucht

open AustrianLawLean.Grundlagen

/-- Die Behörde, die nach dem Strafparagraphen die Geldstrafe verhängt. -/
inductive Strafbehoerde where
  /-- „Bezirksverwaltungsbehörde“ (Kärnten, Niederösterreich, Oberösterreich, Tirol). -/
  | bezirksverwaltungsbehoerde
  /-- „Bezirkshauptmannschaft“ (Vorarlberg). -/
  | bezirkshauptmannschaft
  /-- „Magistrat“ (Wien). -/
  | magistrat
  deriving DecidableEq, Repr

/-- Die Angaben eines Strafparagraphen eines Landes-Tierzuchtgesetzes. -/
structure Strafparagraph where
  /-- Kurzname des Gesetzes, z. B. „K-TZG 2020“. -/
  gesetz : String
  /-- Paragraph der Strafbestimmung, z. B. „§ 19“. -/
  paragraph : String
  /-- Tag, ab dem diese Fassung des Paragraphen gilt (RIS-Verzeichnis). Für eine Tat davor sagen die Prüfungen
  `nichtGeregelt`. -/
  inkraft : Datum
  /-- Behörde, die die Geldstrafe verhängt. -/
  behoerde : Geregelt Strafbehoerde
  /-- Höchstbetrag der Geldstrafe in Euro. -/
  hoechstbetragEuro : Geregelt Nat
  /-- Ersatzfreiheitsstrafe bei Uneinbringlichkeit, in Wochen. -/
  ersatzfreiheitWochen : Geregelt Nat
  /-- Der Versuch ist strafbar (`wert true`). -/
  versuchStrafbar : Geregelt Bool
  /-- Der Verfall von Samen, Eizellen oder Embryonen kann ausgesprochen werden (`wert true`). -/
  verfall : Geregelt Bool
  /-- Die Verwaltungsübertretung entfällt, soweit die Tat den Tatbestand einer gerichtlich strafbaren Handlung
  erfüllt (`wert true`). -/
  subsidiaer : Geregelt Bool
  deriving Repr

/-- Ob das Gesetz an dieser Stelle einen Wert nennt (nicht: ob der Wert gilt). -/
def nenntWert {α : Type} : Geregelt α → Bool
  | .wert _ => true
  | .schweigt _ => false

/-- Ausgang einer Prüfung gegen einen Höchstbetrag oder eine Höchstdauer. `nichtGeregelt` heißt: der Paragraph
nennt keine Grenze oder die Tat liegt vor dem Beginn dieser Fassung; das Modell rechnet keine Grenze ein (weder
„zulässig“ noch „unzulässig“). -/
inductive Hoechstgrenze where
  /-- Der Wert liegt innerhalb der Grenze. -/
  | zulaessig
  /-- Der Wert überschreitet die genannte Grenze. -/
  | ueberschritten
  /-- Der Paragraph nennt keine Grenze. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Stichtag der Fassungen dieses Modells: 29. Dezember 2026 (Stand des RIS-Verzeichnisses). -/
def fassungsstand : Datum := { jahr := 2026, monat := 12, tag := 29 }

/-- Prüft eine Geldstrafe in Euro, die für eine Tat am Tag `tat` verhängt wird, gegen den Höchstbetrag des
Paragraphen. Vor dem Beginn der Fassung `nichtGeregelt`. -/
def pruefeGeldstrafe (r : Strafparagraph) (tat : Datum) (euro : Nat) : Hoechstgrenze :=
  if tat.lt r.inkraft then .nichtGeregelt else
  match r.hoechstbetragEuro with
  | .wert h => if euro ≤ h then .zulaessig else .ueberschritten
  | .schweigt _ => .nichtGeregelt

/-- Prüft eine Ersatzfreiheitsstrafe in Wochen für eine Tat am Tag `tat` gegen die im Paragraphen genannte
Höchstdauer. Vor dem Beginn der Fassung `nichtGeregelt`. -/
def pruefeErsatzfreiheit (r : Strafparagraph) (tat : Datum) (wochen : Nat) : Hoechstgrenze :=
  if tat.lt r.inkraft then .nichtGeregelt else
  match r.ersatzfreiheitWochen with
  | .wert h => if wochen ≤ h then .zulaessig else .ueberschritten
  | .schweigt _ => .nichtGeregelt

end AustrianLawLean.Tierzucht
