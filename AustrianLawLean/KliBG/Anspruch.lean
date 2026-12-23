/-!
# Klimabonus: Anspruch einer Person in einem Kalenderjahr (§§ 2, 9a KliBG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Klimabonusgesetz (KliBG,
Gesetzesnummer 20011819) § 2 (`NOR40269985`), § 9a (`NOR40269989`). Ursprüngliche Fassung BGBl. I
Nr. 11/2022, zuletzt geändert durch BGBl. I Nr. 25/2025 (Budgetbegleitgesetz 2025, in Kraft 30. Juni 2025).

Zitate:
* **§ 2 Abs 1 Satz 1 KliBG:** „Anspruch auf den regionalen Klimabonus haben natürliche Personen, die im
  Kalenderjahr, für das der regionale Klimabonus ausbezahlt wird, an zumindest 183 Tagen im Inland mit
  Hauptwohnsitz gemäß Meldegesetz 1991, BGBl. Nr. 9/1992, gemeldet waren oder für diese Meldung ein
  entsprechender Nachweis gemäß §19a Meldegesetz 1991 vorliegt.“
* **§ 2 Abs 1 Satz 2 KliBG:** „Personen, die sich im Kalenderjahr, für das der regionale Klimabonus
  ausbezahlt wird, an mehr als 183 Tagen in gerichtlich oder behördlich angeordneter Haft oder
  freiheitsentziehender Maßnahme befunden haben, können für dieses Jahr keinen Anspruch erwerben.“
* **§ 2 Abs 2 KliBG:** „Der regionale Klimabonus wird für jede natürliche Person einmal für jedes
  Kalenderjahr ausbezahlt. Die erstmalige Auszahlung des regionalen Klimabonus erfolgt für das
  Kalenderjahr 2022. Der Anspruch auf den regionalen Klimabonus besteht letztmalig für das Kalenderjahr
  2024.“
* **§ 2 Abs 4 KliBG** (Auszug): „An Personen, die nicht österreichische Staatsbürger sind, wird der
  Klimabonus nur dann ausbezahlt, wenn sie sich nach den Bestimmungen des Asylgesetzes 2005, BGBl. I
  Nr. 100/2005 rechtmäßig in Österreich aufhalten oder sie über einen gültigen, befristeten
  Aufenthaltstitel […] verfügen […].“
* **§ 9a Abs 1 und 3 KliBG:** „Ansprüche auf den Klimabonus für die Jahre bis einschließlich 2024 bleiben
  aufrecht und können nachträglich geltend gemacht werden, sofern die Anspruchsvoraussetzungen im jeweiligen
  Anspruchsjahr vorlagen.“ und „Die Geltendmachung eines nicht ausgezahlten Klimabonus ist bis zum 31.
  Dezember 2027 möglich. Danach erlischt der Anspruch endgültig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Lesart: Die Eingaben „Tage mit Hauptwohnsitz“ und „Tage in Haft“ zählen Kalendertage im Kalenderjahr. Der
Text sagt nicht, wie Teiltage oder Haft über den Jahreswechsel zu zählen sind; das Modell nimmt Kalendertage
an und entscheidet die Frage nicht weiter.

Anwendung (kein Lesart-Punkt): „zumindest 183 Tagen“ ist ein Mindestwert (183 reichen, 182 nicht); „mehr als
183 Tagen“ in Haft schließt erst ab 184 Tagen aus.

## Rechtsprechung

`ris.py judikatur "KliBG §2"` (Justiz, Vfgh, Vwgh, jeweils Rechtssätze und Entscheidungstexte mit dem
Suchwort „Klimabonus“): keine Treffer. Zum Klimabonus ist damit keine Rechtsprechung gefunden (Abfrage
am 23. Dezember 2026).

## Befunde

* **Der Anspruch hängt an zwei Zeitschwellen, die in verschiedene Richtungen wirken (`hauptwohnsitz_grenze`,
  `haft_grenze`):** 183 Tage Hauptwohnsitz genügen, 182 nicht; 183 Tage Haft schließen den Anspruch nicht aus,
  184 Tage schon. Die Grenzen liegen beidseitig am letzten und ersten passenden Tag.
* **Der Nachweis nach § 19a MeldeG ersetzt die Tage nach Lesart (`nachweis_ersetzt_tage`):** Der Wortlaut
  verbindet die Tage und den Nachweis mit „oder“ und nennt den Nachweis „für diese Meldung“. Das Modell liest
  ihn als Alternative zu den Tagen; die engere Lesart (der Nachweis belegt nur eine Meldung, die Tage bleiben
  nötig) ist nicht gewählt und offen.
* **Der Anspruch endet mit dem Jahr 2024 (`letztes_jahr_2024`), die Geltendmachung mit dem 31. Dezember 2027
  (`geltendmachung_2027`):** Ein Antrag im Jahr 2027 ist für jeden Anspruch bis 2024 rechtzeitig, einer im
  Jahr 2028 für keinen mehr.

**Annahmen:** (1) Die Eingaben (Tage, Jahre) sind die Kalendertage und Jahre, die der Text nennt; eine
Auszahlung im Jahr nach dem Anspruchsjahr ist nicht Gegenstand des Modells. (2) Die Aufenthaltsfrage nach
§ 2 Abs 4 ist eine Eingabe; ihre rechtliche Beurteilung (Asylgesetz, NAG) ist nicht modelliert.

## Nicht modelliert

* Rückzahlung und Anrechnung nach § 2 Abs 5, Verordnungsermächtigung nach § 2 Abs 6, Familienbeihilfe als
  Auszahlungsweg für Kinder nach § 2 Abs 3 (Empfängerregel, kein Anspruchsgrund).
* Der Aufenthaltstitel selbst (Abs 4 zweiter Halbsatz): eine Eingabe, keine Rechtsfrage des Fremdenrechts.
* Die Kategorisierung der Hauptwohnsitze (§ 4 Abs 4) und die Höhe des Betrags (eigenes Modul `KliBG.Hoehe`).
* Frühere Fassungen des § 2 und § 9a (Änderungen 2023 und 2025) sind nicht gegen den Vorläufer gelesen; das
  Modul beschreibt die geltende Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 9a KliBG (Anspruch, Geltendmachung) | `hauptwohnsitz_grenze`, `haft_grenze`, `geltendmachung_2027`

namespace AustrianLawLean.KliBG.Anspruch

/-- Eingaben für einen Anspruch nach § 2 KliBG. Alle Felder sind Tatsachen oder Eingaben ohne
Voreinstellung. -/
structure Person where
  /-- Kalendertage im Kalenderjahr mit Hauptwohnsitz im Inland, gemeldet (§ 2 Abs 1 Satz 1). -/
  hauptwohnsitzTage : Nat
  /-- Nachweis nach § 19a Meldegesetz 1991 für diese Meldung liegt vor (§ 2 Abs 1 Satz 1, zweiter Teil). -/
  nachweisHauptwohnsitz : Bool
  /-- Kalendertage in gerichtlich oder behördlich angeordneter Haft oder freiheitsentziehender Maßnahme
  (§ 2 Abs 1 Satz 2). -/
  haftTage : Nat
  /-- Österreichische Staatsbürgerschaft (§ 2 Abs 4 Satz 1, Umkehrung). -/
  oesterreicher : Bool
  /-- Eingabe: Aufenthalt rechtmäßig nach § 2 Abs 4 (Asylgesetz, Aufenthaltstitel), nicht berechnet. -/
  aufenthaltsrecht : Bool

/-- § 2 Abs 1 Satz 1: mindestens 183 Tage mit Hauptwohnsitz im Inland, oder ein Nachweis nach § 19a
Meldegesetz 1991. -/
def hauptwohnsitzErfuellt (p : Person) : Bool :=
  decide (183 ≤ p.hauptwohnsitzTage) || p.nachweisHauptwohnsitz

/-- § 2 Abs 1 Satz 2: „mehr als 183 Tagen“ in Haft oder freiheitsentziehender Maßnahme schließt den
Anspruch für das Jahr aus. -/
def haftschluss (p : Person) : Bool :=
  decide (183 < p.haftTage)

/-- § 2 Abs 4: Österreichische Staatsbürger oder rechtmäßiger Aufenthalt. -/
def staatsbuergerschaftsfrage (p : Person) : Bool :=
  p.oesterreicher || p.aufenthaltsrecht

/-- Die Jahre, in denen ein Anspruch überhaupt entsteht: erstmalig 2022, letztmalig 2024 (§ 2 Abs 2). -/
def anspruchsjahr (j : Nat) : Bool :=
  decide (2022 ≤ j) && decide (j ≤ 2024)

/-- Anspruch einer Person auf den Klimabonus für das Jahr `j` (§ 2 Abs 1, 2 und 4 KliBG). -/
def anspruch (j : Nat) (p : Person) : Bool :=
  anspruchsjahr j && hauptwohnsitzErfuellt p && !haftschluss p && staatsbuergerschaftsfrage p

/-- § 9a Abs 1 und 3: Anspruch aus einem Jahr bis 2024 kann nachträglich bis zum 31. Dezember 2027
geltend gemacht werden. Ein Jahr genügt als Eingabe: „bis zum 31. Dezember 2027“ endet mit dem Jahr 2027. -/
def geltendmachungMoeglich (anspruchsJahr geltendAm : Nat) : Bool :=
  decide (anspruchsJahr ≤ 2024) && decide (geltendAm ≤ 2027)

/-! ## Beispiele und Grenzen -/

/-- Beispielperson: 183 Tage Hauptwohnsitz, keine Haft, Österreicherin. -/
def muster : Person :=
  { hauptwohnsitzTage := 183, nachweisHauptwohnsitz := false, haftTage := 0,
    oesterreicher := true, aufenthaltsrecht := false }

/-- § 2 Abs 1: 183 Tage Hauptwohnsitz genügen, der Anspruch 2024 besteht. -/
example : anspruch 2024 muster = true := by decide

/-- § 2 Abs 1: am letzten Tag unter der Grenze (182 Tage) ohne Nachweis entsteht kein Anspruch, am
ersten Tag darüber (183) schon. Die Grenze gilt beidseitig. -/
theorem hauptwohnsitz_grenze :
    hauptwohnsitzErfuellt { muster with hauptwohnsitzTage := 182 } = false ∧
    hauptwohnsitzErfuellt { muster with hauptwohnsitzTage := 183 } = true := by decide

/-- Lesart (siehe Kopf): Ein Nachweis nach § 19a ersetzt die Tage, ohne Nachweis gilt die Schwelle. -/
theorem nachweis_ersetzt_tage :
    hauptwohnsitzErfuellt { muster with hauptwohnsitzTage := 0, nachweisHauptwohnsitz := true } = true ∧
    hauptwohnsitzErfuellt { muster with hauptwohnsitzTage := 0, nachweisHauptwohnsitz := false } = false := by
  decide

/-- § 2 Abs 1 Satz 2: 183 Tage Haft schließen nicht aus, 184 Tage schon (Grenze beidseitig). -/
theorem haft_grenze :
    haftschluss { muster with haftTage := 183 } = false ∧
    haftschluss { muster with haftTage := 184 } = true := by decide

/-- Haft schließt nur den Anspruch aus, wenn die Person sonst die Voraussetzungen erfüllt; ein Beispiel
mit 200 Tagen Haft und sonst vollen Voraussetzungen zeigt den Ausschluss. -/
example : anspruch 2024 { muster with haftTage := 200 } = false := by decide

/-- § 2 Abs 4: Eine Person ohne österreichische Staatsbürgerschaft braucht einen rechtmäßigen Aufenthalt. -/
theorem nicht_staatsbuerger_ohne_aufenthalt :
    anspruch 2024 { muster with oesterreicher := false, aufenthaltsrecht := false } = false ∧
    anspruch 2024 { muster with oesterreicher := false, aufenthaltsrecht := true } = true := by decide

/-- § 2 Abs 2: Der letzte Anspruch besteht für 2024; 2025 entsteht keiner mehr. -/
theorem letztes_jahr_2024 : anspruch 2024 muster = true ∧ anspruch 2025 muster = false := by decide

/-- § 9a Abs 3: Der Geltendmachung im Jahr 2027 ist Frist gewahrt, im Jahr 2028 nicht. -/
theorem geltendmachung_2027 :
    geltendmachungMoeglich 2024 2027 = true ∧ geltendmachungMoeglich 2024 2028 = false := by decide

end AustrianLawLean.KliBG.Anspruch
