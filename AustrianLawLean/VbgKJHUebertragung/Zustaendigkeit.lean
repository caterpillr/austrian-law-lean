import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg: Übertragung einzelner Zuständigkeiten in Angelegenheiten der Kinder- und Jugendhilfe auf die Bezirkshauptmannschaften

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 2. Jänner 2027. Gesetzesnummer `20000421`. § 1 in der Fassung LGBl. Nr. 130/2015 und
LGBl. Nr. 66/2026, in Kraft seit 1. 1. 2027 (LVB40045990); § 2 LVB40045991 (Fassung LGBl. Nr. 66/2026, Inkrafttreten
1. 1. 2027). § 0 LVB40011105. Die frühere Fassung von § 1 (LVB40011112, 23. 12. 2015 bis 31. 12. 2026, und
LVB40005994, 1. 10. 2013 bis 22. 12. 2015) hat eine andere Liste und ist hier **nicht** hinterlegt.
Ermächtigung: § 33 Abs 5 des Kinder- und Jugendhilfegesetzes, LGBl. Nr. 29/2013 (Bezugsgesetz 20000417; dessen Text ist
in diesem Modell nicht hinterlegt).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Liste in § 1 gilt seit dem 1. 1. 2027 (LGBl. Nr. 66/2026, § 2 Abs 2). Das Inkrafttreten der Verordnung selbst ist der
1. 10. 2013 (§ 2 Abs 1). Übergangsbestimmungen enthält der Text nicht; die Liste vor dem 1. 1. 2027 ist nicht hinterlegt, deshalb gibt das Modell
für diese Tage `andereFassung` zurück.

Modelliert wird, für welche Paragraphen und Absätze des Kinder- und Jugendhilfegesetzes die Bezirkshauptmannschaft
zuständig ist, nach dem Stand ab 1. 1. 2027.

## Lesarten

* **Stichtag.** Die Liste gilt ab 1. 1. 2027. Für einen früheren Stichtag gibt das Modell `andereFassung` zurück: Die damalige
  Liste ist nicht hinterlegt, also ist nichts darüber gesagt, nicht „nein“.
* **Absätze.** Die Liste nennt Paragraphen, bei drei davon mit Ausnahmen („mit Ausnahme des Abs. 2“). Ein Paragraph ohne
  Ausnahme wird mit allen seinen Absätzen übertragen (Lesart des Satzes „werden … übertragen“). Ein Absatz, der ausgenommen
  ist, bleibt bei der Landesregierung (`beiLandesregierung`), weil die Verordnung ihn ausdrücklich nicht überträgt.
* **Eingabe `absatz`.** Für einen Paragraphen ohne Absatzzahl wird Abs 1 eingesetzt, weil bei diesen Paragraphen keine Ausnahme
  ihn berührt. Das gilt nur für die hier genannten Paragraphen.
* **Rechte und Pflichten (§ 1 Abs 2 der Verordnung).** Mit der Übertragung gehen die damit
  korrespondierenden Rechte und Pflichten nach den Abschnitten 4 bis 6 des Gesetzes über, einschließlich der Bescheide nach
  § 39 Abs 5. Das ist im Modell nicht als eigene Funktion geführt: Die Übertragung selbst ist die Antwort.

## Rechtsprechung

Abgefragt im Nachtlauf vom 1. 1. 2027 (`state/topics/jugendhilfe-2/INDEX.md`): Suche nach dem Titel der Verordnung in
Vwgh, Lvwg und Vfgh, kein Rechtssatz. Keine Rechtsprechung im Modell.

## Befunde

* **Pflegekindergeld, Abs 2 bleibt bei der Landesregierung.** Die Verordnung nimmt § 27 Abs 2 des Gesetzes ausdrücklich aus
  (Beispiel `ueb_pflegekindergeld_absatz2`). Abs 1 geht an die Bezirkshauptmannschaft. Die Pflegekindergeldverordnung
  (20000418) ist daneben nicht geprüft.
* **Die Liste ändert sich zum 1. 1. 2027.** Was vor diesem Tag galt, kann das Modell nicht sagen (`andereFassung`). Eine Frage
  über eine Entscheidung aus dem Jahr 2026 braucht die frühere Liste, die hier fehlt.
* **§ 33 wird nur teilweise übertragen.** Abs 1 bis 3, 5 und 6 bleiben bei der Landesregierung; Abs 4 geht an die
  Bezirkshauptmannschaft (`traegerAbsatz4`).

## Nicht modelliert

* § 1 Abs 1 „örtlich zuständige Bezirkshauptmannschaft“: welche Bezirkshauptmannschaft für einen Ort zuständig ist, folgt aus
  der Gemeindezuordnung und ist hier keine Eingabe.
* § 2 Abs 2 Inkrafttreten der Änderung (LGBl. Nr. 66/2026) und § 2 Abs 1 (Inkrafttreten 1. 10. 2013): als Daten in der
  Kopfzeile festgehalten, sonst keine Rechenregel.
* Die Paragraphen des Gesetzes, die nicht in der Liste stehen (etwa § 25): sie fallen nicht unter diese
  Verordnung; ob die Landesregierung oder eine andere Stelle zuständig ist, bestimmt das Gesetz (`nichtGeregelt`).
* Das Bezugsgesetz (20000417) und die Pflegekindergeldverordnung (20000418, neben dieser Verordnung genannt): nicht
  in der Bibliothek, nicht geprüft.

-/

namespace AustrianLawLean.VbgKJHUebertragung

open AustrianLawLean.Grundlagen

/-- Ergebnis für einen Paragraphen und Absatz des Kinder- und Jugendhilfegesetzes. -/
inductive Zustaendigkeit where
  /-- Die Bezirkshauptmannschaft ist nach § 1 Abs 1 zuständig (mit den Rechten und Pflichten nach § 1 Abs 2). -/
  | bezirkshauptmannschaft
  /-- Der Paragraph ist genannt, der Absatz ist von der Übertragung ausgenommen und bleibt bei der Landesregierung. -/
  | beiLandesregierung
  /-- Die Verordnung nennt den Paragraphen nicht: Sie sagt dazu nichts (kein „nein“). -/
  | nichtGeregelt
  /-- Der Stichtag liegt vor 1. 1. 2027: die frühere Liste ist hier nicht hinterlegt. -/
  | andereFassung
  deriving DecidableEq, Repr

/-- § 1 Abs 1 in der Fassung ab 1. 1. 2027: Paragraph und die davon ausgenommenen Absätze.
    Ohne Ausnahme steht eine leere Liste. Für § 33 sind Abs 1 bis 3, 5 und 6 ausgenommen. @key p1/abs1 -/
def uebertragen : List (Nat × List Nat) :=
  [ (17, []), (18, []), (19, []), (20, []), (21, []), (22, []), (23, []), (24, []), (26, []),
    (27, [2]), (28, []), (29, [7]), (33, [1, 2, 3, 5, 6]) ]

/-- Gilt die Liste am Stichtag? Ab dem 1. 1. 2027 (`Datum` ⟨2027, 1, 1⟩). @key p2/abs2 @nicht-modelliert p2/abs1: Inkrafttreten 1. 10. 2013: Datum im Kopf, keine Rechenregel -/
def listeGilt (stichtag : Datum) : Bool :=
  Datum.toTag (⟨2027, 1, 1⟩ : Datum) ≤ Datum.toTag stichtag

/-- Zuständigkeit für einen Paragraphen und Absatz des Kinder- und Jugendhilfegesetzes am `stichtag`. @key p1/abs1 @key p1/abs2 @nicht-modelliert p0: Kopfzeile ohne Regel -/
def zustaendigkeit (stichtag : Datum) (paragraph absatz : Nat) : Zustaendigkeit :=
  if listeGilt stichtag = false then .andereFassung
  else match uebertragen.find? (fun e => e.1 == paragraph) with
    | none => .nichtGeregelt
    | some (_, ausnahmen) =>
        if ausnahmen.contains absatz then .beiLandesregierung else .bezirkshauptmannschaft

/-! ## Beispiele und Sätze -/

/-- Beispiel: § 27 Abs 1 (Pflegekindergeld) ist übertragen, Abs 2 nicht. -/
theorem ueb_pflegekindergeld_absatz2 :
    zustaendigkeit ⟨2027, 1, 1⟩ 27 1 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2027, 1, 1⟩ 27 2 = .beiLandesregierung := by decide

/-- Beispiel: § 33 Abs 4 geht an die Bezirkshauptmannschaft, Abs 5 bleibt bei der Landesregierung. -/
theorem ueb_traeger_absatz4 :
    zustaendigkeit ⟨2027, 1, 1⟩ 33 4 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2027, 1, 1⟩ 33 5 = .beiLandesregierung := by decide

/-- Beispiel: § 25 ist in der Liste nicht genannt: Die Verordnung sagt nichts, also `nichtGeregelt`, nicht „nein“. -/
theorem ueb_nicht_genannt : zustaendigkeit ⟨2027, 1, 1⟩ 25 1 = .nichtGeregelt := by decide

/-- Beispiel: Am 31. 12. 2026 gilt die frühere Liste, die hier nicht steht: `andereFassung`, am 1. 1. 2027 die neue. -/
theorem ueb_stichtag_grenze :
    zustaendigkeit ⟨2026, 12, 31⟩ 17 1 = .andereFassung ∧
      zustaendigkeit ⟨2027, 1, 1⟩ 17 1 = .bezirkshauptmannschaft := by decide

/-- Beispiel: § 29 Abs 7 (Adoption) bleibt bei der Landesregierung, Abs 1 geht an die Bezirkshauptmannschaft. -/
theorem ueb_adoption_ausnahme :
    zustaendigkeit ⟨2027, 6, 1⟩ 29 7 = .beiLandesregierung ∧
      zustaendigkeit ⟨2027, 6, 1⟩ 29 1 = .bezirkshauptmannschaft := by decide

end AustrianLawLean.VbgKJHUebertragung
