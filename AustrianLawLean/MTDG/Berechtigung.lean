/-!
# Führen der Berufsbezeichnung im MTD-Bereich und Titelstrafe (§ 3 Abs 5 Z 1, § 57 Abs 1 Z 3 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über die gehobenen
medizinisch-therapeutisch-diagnostischen Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024.
Dokumentnummern: § 3 `NOR40264008`, § 57 `NOR40264062`.

Zitate:
* **§ 3 Abs 1 MTD-Gesetz 2024:** „Personen, die auf Grund dieses Bundesgesetzes zur Ausübung eines
  gehobenen medizinisch-therapeutisch-diagnostischen Gesundheitsberufs berechtigt sind, haben in
  Ausübung ihres Berufs die entsprechende Berufsbezeichnung gemäß § 1 Abs. 1 zu führen.“
* **§ 3 Abs 5 MTD-Gesetz 2024:** „Die Führung 1. einer Berufsbezeichnung gemäß § 1 Abs. 1 durch hiezu
  nicht berechtigte Personen oder 2. anderer verwechselbarer Berufsbezeichnungen durch hiezu nicht
  berechtigte Personen oder 3. anderer als der gesetzlich zugelassenen Berufsbezeichnungen ist
  verboten.“
* **§ 57 Abs 1 MTD-Gesetz 2024:** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis
  zu 5000 Euro zu bestrafen, wer […] 3. eine Tätigkeit unter einer der in diesem Bundesgesetz
  festgelegten Berufsbezeichnungen (§§ 1 Abs. 1 und 3 Abs. 1) ausübt oder eine solche
  Berufsbezeichnung führt, ohne hiezu berechtigt zu sein; […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Berechtigung je
Beruf (§ 27 MTD-Gesetz 2024 und folgende) ist nicht modelliert und geht als Tatsache (`berechtigt`)
in das Modell ein.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "MTDG §3"` bei Vwgh (3 Treffer) und bei Justiz
(0 Treffer). Die drei Vwgh-Treffer betreffen die Vorgängerfassung MTDG 1992 (Ra 2023/11/0117 zu § 3
Abs 7 MTDG 1992; 2009/10/0223; 2003/11/0249 zu § 3 Abs 1 Z 3 und Abs 3 MTDG 1992). Am 20. Dezember 2026 gelesen (Rechtssätze):
Sie betreffen die Anerkennung ausländischer Qualifikationen in der COVID-19-Regelung, die Begründung von Bescheiden über
Fachhochschul-Studiengänge und die Berufsausübung als Heilpraktiker, nicht die Berufsbezeichnung, und werden hier nicht als Beleg
verwendet. Zum MTD-Gesetz 2024 am 20. Dezember 2026: `ris.py judikatur "MTDG 2024 §3"` und `"MTDG 2024 §57"` bei Vwgh und bei
Justiz, jeweils 0 Treffer; die Volltextsuche `--suchworte "MTD-Gesetz 2024"` fand bei Vwgh nur einen Rechtssatz zur Umsatzsteuer.
Der Wortlaut trägt die Modellierung allein.

## Befunde

* **Modellgrenze (kein Befund über das Gesetz):** Das Modell hat kein Feld für eine Tätigkeit. § 57 Abs 1 Z 3
  nennt zwei Alternativen („eine Tätigkeit … ausübt oder eine solche Berufsbezeichnung führt“); modelliert ist
  nur das Führen der Bezeichnung ohne Berechtigung. Dass das bloße Führen strafbar ist, steht im Wortlaut („oder“);
  das Modell beweist darüber nichts.
* **Randfälle des Strafrahmens (`strafrahmen_grenze`, ausgewiesen: Auswertung der Konstante):** 5 000 Euro liegen im Rahmen, 5 001 nicht.
  `verboten_genau_ohne_berechtigung` und `fuehrung_ohne_berechtigung_uebertretung` entfalten nur die
  Definitionen (ausgewiesen) und sind kein Befund.
* **Beruf als Einheit (Lesart, nicht geprüft):** § 3 Abs 1 spricht von ‚der entsprechenden Berufsbezeichnung gemäß § 1
  Abs. 1‘. Das Modell führt nur eine Eingabe `berechtigt` und prüft nicht, für welchen MTD-Beruf sie gilt; der
  Aufrufer gibt sie je Beruf ein. Ob und wie die Berechtigung für einen anderen MTD-Beruf wirkt, ist nicht modelliert
  und kein Ergebnis des Modells. Ein Rechtssatz dazu liegt nicht vor.

## Nicht modelliert

* Die Berechtigung je Beruf (§§ 27 bis 33 MTD-Gesetz 2024).
* Der partielle Berufszugang (§ 3 Abs 2, § 49 Abs 3).
* Verbot der verwechselbaren und anderen, nicht gesetzlich zugelassenen Bezeichnungen (§ 3 Abs 5 Z 2
  und 3): nur die Hauptbezeichnungen nach § 1 Abs 1 sind erfasst.
* Ausbildungsbezeichnungen aus dem EWR und der Schweiz (§ 3 Abs 3) und Zusatzbezeichnungen nach
  Sonderausbildung oder Spezialisierung (§ 3 Abs 4).
* Die Tätigkeit unter der Berufsbezeichnung (§ 57 Abs 1 Z 3 erste Alternative) und die Doppelnorm: § 3 Abs 5 verbietet die Führung, § 57 Abs 1 Z 3 und Z 4 stellen sie unter Strafe; modelliert ist das Verbot nach Abs 5 Z 1 und die Strafe nach Z 3 für die Titelführung.
* Tätigkeitsverbote (§ 57 Abs 1 Z 1 und Z 2; Ausnahmen des Abs 3 für Logopädie in Krankenanstalten)
  und die Anordnungen der Z 4, zu denen auch § 3 Abs 5 gehört: der Titelfall wird nur über Z 3 erfasst.
* Versuch (Abs 2): nicht modelliert. Eine Mindeststrafe nennt § 57 nicht; das Modell nimmt keine an.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 3 Abs 5 Z 1, § 57 Abs 1 Z 3 MTD-Gesetz 2024 | `uebertretungTitel`

namespace AustrianLawLean.MTDG.Berechtigung

/-- Sachverhalt für einen MTD-Beruf. Alle Felder sind Tatsachen ohne Voreinstellung.

* `berechtigt`: für diesen MTD-Beruf berechtigt (§ 3 Abs 1 MTD-Gesetz 2024 verweist auf die
  Berechtigung nach diesem Bundesgesetz; die Voraussetzungen sind nicht modelliert).
* `fuehrtBezeichnung`: führt die Berufsbezeichnung dieses Berufs gemäß § 1 Abs 1. -/
structure Person where
  berechtigt : Bool
  fuehrtBezeichnung : Bool

/-- § 3 Abs 5 Z 1 („ist verboten“): Führen der Berufsbezeichnung durch nicht berechtigte Personen. -/
def fuehrungVerboten (p : Person) : Bool :=
  p.fuehrtBezeichnung && !p.berechtigt

/-- § 57 Abs 1 („bis zu 5000 Euro“), Z 3 für die Titelführung. -/
def hoechststrafeEuro : Nat := 5000

/-- Der Betrag liegt im Strafrahmen nach § 57 Abs 1 (höchstens `hoechststrafeEuro`; keine Mindeststrafe im Wortlaut). Die Funktion sagt nichts darüber, ob ein Verstoß vorliegt: sie prüft nur den Rahmen einer Geldstrafe, falls eine verhängt wird. -/
def imStrafrahmen (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechststrafeEuro)

/-- Obergrenze beidseitig: 5 000 ja, 5 001 nein. Reine Auswertung der Konstante `hoechststrafeEuro`, ausgewiesen (kein Befund über das Gesetz). -/
theorem strafrahmen_grenze : imStrafrahmen 5000 = true ∧ imStrafrahmen 5001 = false := by
  decide

/-- Verwaltungsübertretung nach § 57 Abs 1 Z 3, soweit nur die Titelführung betroffen ist. -/
def uebertretungTitel (p : Person) : Bool :=
  fuehrungVerboten p

/-- Verboten genau dann, wenn die Bezeichnung geführt und die Berechtigung fehlt.
Ausrollen der Definition `fuehrungVerboten`, ausgewiesen. -/
theorem verboten_genau_ohne_berechtigung (p : Person) :
    fuehrungVerboten p = true ↔ p.fuehrtBezeichnung = true ∧ p.berechtigt = false := by
  cases p with
  | mk b f => cases b <;> cases f <;> decide

/-- Ohne Tätigkeit: das bloße Führen der Bezeichnung ohne Berechtigung ist eine Übertretung
(§ 57 Abs 1 Z 3). Ausgewiesen: Auswertung der Definition an einem Fall. -/
theorem fuehrung_ohne_berechtigung_uebertretung :
    uebertretungTitel { berechtigt := false, fuehrtBezeichnung := true } = true := by
  decide

/-- Beispiel: berechtigte Person führt die Bezeichnung, keine Übertretung durch Titelführung (Tätigkeit, übrige Ziffern und Verschulden nicht modelliert). -/
example : uebertretungTitel { berechtigt := true, fuehrtBezeichnung := true } = false := by
  decide

/-- Beispiel: nicht berechtigte Person führt keine Bezeichnung, keine Übertretung durch Titelführung. -/
example : uebertretungTitel { berechtigt := false, fuehrtBezeichnung := false } = false := by
  decide

end AustrianLawLean.MTDG.Berechtigung
