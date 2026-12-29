import AustrianLawLean.Grundlagen.Datum

/-!
# Futtermittelgesetz 1999: Aufbewahrung der Aufzeichnungen nach § 18 Abs 2

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Futtermittelgesetz 1999 (Gesetzesnummer 10011183), § 18 Abs 2 in den Fassungen
* `NOR40224912` (ab 25. 7. 2020): „Die schriftlichen Aufzeichnungen und sonstigen Unterlagen im Sinne von Abs. 1 sind für eine Dauer von
  drei Jahren aufzubewahren.“
* `NOR40033586` (20. 7. 2002 bis 24. 7. 2020): derselbe Satz.

Die Dauer ist in beiden gelesenen Fassungen gleich. Die Fassung 24. 7. 1999 bis 19. 7. 2002 ist nicht gelesen.

## Geltungsbeginn und Stände

* Das Modell rechnet ab dem 20. 7. 2002 (`fassungBeginn`). Vorher gibt es keine Antwort (`nichtGelesen`).
* Nach § 20 Abs 2 sind auch die Unterlagen über Lieferanten und Abnehmer von Futtermitteln, Vormischungen und Zusatzstoffen (und über
  Erzeugnisse, die zu deren Herstellung dienen) aufzubewahren, ‚§ 18 Abs. 1 bis 3 ist anzuwenden‘ (Gesamttext vom 29. 12. 2026, nicht im Zwischenspeicher geprüft). Das Modell rechnet sie als Unterlagen
  nach § 18 Abs 1 (Lesart: Adressat die Betriebsinhaber, die Futtermittel in Verkehr bringen oder herstellen).
* Die Aufzählung, welche Unterlagen gemeint sind, steht in § 18 Abs 1 (Z 1 bis 5: Orte, Auskünfte, Urkunden und schriftliche
  Aufzeichnungen wie Lieferscheine, Rezepturen, Geschäftsaufzeichnungen, Mitarbeit). Das Modell rechnet nicht, welche Unterlage darunter fällt.

## Was modelliert ist

* Die Dauer von drei Jahren (`dauerJahre`) ab dem Tag, an dem die Unterlage entstand (`pflichtAm`).
* Das Ergebnis `besteht` (bis zum Tag vor dem Jahrestag), `erloschen` (ab dem Jahrestag) oder `vorEntstehung` (der Stichtag liegt vor dem
  Entstehungstag).

## Lesarten und Annahmen

* **Beginn der Dauer (Lesart):** Der Wortlaut sagt „für eine Dauer von drei Jahren“, nicht ab wann. Das Modell nimmt den Tag an, an dem die
  Unterlage entstand (Eingabe `entstanden`). Beispiel: Ein Lieferschein vom 1. 12. 2024 besteht am 2. 2. 2027 noch; ein Beginn erst mit dem
  Ende des Geschäftsjahres 2024 (am 31. 12. 2024) würde dasselbe Ergebnis, aber um Wochen verschoben, geben. Das Modell wählt die Entstehung
  und sagt nicht, dass der Beginn später sein könnte.
* **Zählweise (Lesart):** Die Dauer endet mit dem Tag, der dem Entstehungstag der Zahl nach entspricht (Jahrestag): Am Jahrestag besteht die
  Pflicht noch, am Tag danach nicht. Der Wortlaut sagt das nicht ausdrücklich; die Zählung folgt der üblichen Berechnung voller Jahre
  (`Datum.plusJahre`). Eine Gegenlesart (Ende am Tag davor) wird nicht vorausgesetzt; das Modell gibt sie nicht aus.
* **Kein Verschub:** Die Dauer ist keine Frist für eine Handlung. Der Wortlaut sagt nichts zum Verschub auf einen Werktag; das Modell
  verschiebt nicht. Ob das Ende auf einen Samstag, Sonntag oder Feiertag fällt, ist deshalb hier nicht geregelt.
* **Schalttag:** Der 29. Februar wird nach `Datum.plusJahre` auf den 28. Februar gelegt (Klemmregel). Der Wortlaut sagt dazu nichts.

## Nicht modelliert

* § 18 Abs 1 (die Pflichten selbst) und die Strafbarkeit einer Verletzung (§ 21 Abs 1 Z 9, siehe `FMG1999.Strafen`).
* Andere Aufbewahrungspflichten (Unternehmens- und Abgabenrecht) sind nicht geprüft; sie können länger laufen.
* Aufbewahrungspflichten aus anderen Gesetzen (etwa Unternehmensrecht oder Abgabenrecht) und die Vorgaben der Unionsverordnungen.
* Die Fassung vom 24. 7. 1999 bis 19. 7. 2002 (nicht gelesen).

## Beispiele und Sätze

* Ein Lieferschein vom 2. 2. 2024 muss am 2. 2. 2027 noch aufbewahrt werden und am 3. 2. 2027 nicht mehr (Beispiel zum Jahrestag).
* Vor dem 20. 7. 2002 gibt es keine Antwort.
-/
-- Modultabelle: § 18 Abs 2 Futtermittelgesetz 1999 (drei Jahre Aufbewahrung ab Entstehung, Lesart) | `fmg_aufbewahrung_jahrestag`, `fmg_aufbewahrung_vor_2002`

namespace AustrianLawLean.FMG1999.Aufbewahrung

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung des § 18 Abs 2 (BGBl. I Nr. 110/2002, in Kraft 20. 7. 2002, `NOR40033586`). -/
def fassungBeginn : Datum := ⟨2002, 7, 20⟩

/-- Dauer in Jahren nach § 18 Abs 2 („für eine Dauer von drei Jahren“). -/
def dauerJahre : Nat := 3

/-- Ergebnis für eine Unterlage am Stichtag. -/
inductive Pflicht where
  /-- Die Aufbewahrung besteht am Stichtag. -/
  | besteht
  /-- Die Dauer von drei Jahren ist am Stichtag abgelaufen. -/
  | erloschen
  /-- Der Stichtag liegt vor dem Entstehungstag der Unterlage. -/
  | vorEntstehung
  /-- Vor dem 20. 7. 2002: die Fassung ist nicht gelesen. -/
  | nichtGelesen
  deriving DecidableEq, Repr

/-- Die Aufbewahrungspflicht für eine Unterlage, die am Tag `entstanden` entstand, am Tag `stichtag` (Lesart: die Dauer beginnt mit der
Entstehung). -/
def pflichtAm (entstanden stichtag : Datum) : Pflicht :=
  if stichtag.lt fassungBeginn then .nichtGelesen
  else if stichtag.lt entstanden then .vorEntstehung
  else if stichtag.le (entstanden.plusJahre dauerJahre) then .besteht
  else .erloschen

/-- Ausgewiesen (wertet die Definition aus). Beispiel: Lieferschein vom 2. 2. 2024. Am Jahrestag (2. 2. 2027) besteht die Pflicht noch,
am folgenden Tag (3. 2. 2027) ist sie erloschen. -/
theorem fmg_aufbewahrung_jahrestag :
    pflichtAm ⟨2024, 2, 2⟩ ⟨2027, 2, 2⟩ = .besteht ∧
    pflichtAm ⟨2024, 2, 2⟩ ⟨2027, 2, 3⟩ = .erloschen := by
  decide

/-- Ausgewiesen (wertet die Definition aus). Grenze der Fassung: am Vortag des 20. 7. 2002 nicht gelesen, am Tag selbst ist die Unterlage
(eingetragen am 20. 7. 2002) noch nicht erloschen. -/
theorem fmg_aufbewahrung_vor_2002 :
    pflichtAm ⟨2002, 7, 19⟩ ⟨2002, 7, 19⟩ = .nichtGelesen ∧
    pflichtAm ⟨2002, 7, 20⟩ ⟨2002, 7, 20⟩ = .besteht := by
  decide

/-- Nicht-Trivial: Eine Unterlage vor ihrer Entstehung hat keine Pflicht, die schon läuft. -/
theorem fmg_vor_entstehung_keine_frist : pflichtAm ⟨2024, 5, 1⟩ ⟨2024, 4, 30⟩ = .vorEntstehung := by
  decide

end AustrianLawLean.FMG1999.Aufbewahrung
