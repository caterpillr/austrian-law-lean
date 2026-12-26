import AustrianLawLean.VStG.Verjaehrung

/-!
# Praxisfall 1: Strafbarkeitsverjährung endet am Sonntag, das Straferkenntnis am Montag ist rechtzeitig

Der VwGH rechnet bei einem Dauerdelikt die Dreijahresfrist des § 31 Abs 2 VStG mit zwei Hemmungen und verschiebt
das Fristende vom Sonntag auf den Montag (§ 33 Abs 2 AVG); das Modell wich ab (es verschob nur die Jahresfrist)
und wurde dafür korrigiert.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ra 2021/17/0092, 15. 9. 2021 (Beschluss, Zurückweisung der Revision)
* **ECLI:** ECLI:AT:VWGH:2021:RA2021170092.L00
* **RIS-Dokumentnummer:** JWT_2021170092_20210915L00
* **Angewandte Rechtsprechung:** Stammrechtssatz Ra 2021/17/0092 RS 1 (Hemmung nach § 31 Abs 2 Z 4 VStG:
  Einlangen der Beschwerde beim VfGH bzw. der Revision beim VwGH bis Zustellung des aufhebenden Erkenntnisses an
  die belangte Behörde), Folgeentscheidungen mit „GRS wie Ra 2021/17/0092“: Ra 2022/12/0073 (20. 6. 2024),
  Ra 2022/16/0034 (19. 9. 2023). Das Fristende nach § 33 Abs 2 AVG belegt der Entscheidungstext selbst mit
  VwSlg 9758 A/1979 und VwGH 27. 1. 2004, 2000/10/0039; denselben Weg geht VwGH Ro 2022/02/0026 (8. 5. 2025). Zu
  diesem Punkt hat das RIS keinen Rechtssatz mit RS-Nummer, die Linie steht in den Entscheidungstexten.
  Rechtssatz Ra 2021/17/0092 RS 1 (RIS, `JWR_2022120073_20240620L01`, so übernommen): „Hinsichtlich des Beginns
  und des Endes der Fristenhemmung nach § 31 Abs. 2 Z 4 VStG sind einerseits der Zeitpunkt des Einlangens der
  Beschwerde beim VfGH bzw. der Revision beim VwGH und andererseits der Zeitpunkt der Zustellung des aufhebenden
  Erkenntnisses an die belangte Behörde und nicht an den Revisionswerber maßgebend“.
* **Tragende Stelle (RIS-Volltext, Randzahl 21):** „Die Frist für die Strafbarkeitsverjährung endete somit -
  aufgrund des Fristablaufes am Sonntag, dem 11. April 2021, - am Montag, dem 12. April 2021 (vgl. zur Berechnung
  der Fristen VwSlg. 12.570 A/1987; vgl. zur Anwendbarkeit des § 33 Abs. 2 AVG auf die Verjährungsfristen des
  § 31 VStG VwSlg. 9758 A/1979, sowie zum Fristende an einem Sonntag: VwGH 27.1.2004, 2000/10/0039).“
  Randzahl 22: „[…] wurde dieses gegenüber dem Revisionswerber jedenfalls innerhalb der Frist des § 31 Abs.
  2 VStG rechtswirksam erlassen“.

## Sachverhalt

Der Revisionswerber (Person A) wurde wegen Übertretungen des Glücksspielgesetzes bestraft. Sein strafbares
Verhalten war ein Dauerdelikt und endete am 2. März 2017 (Randzahl 19). Seine Beschwerde gegen das Erkenntnis
des Landesverwaltungsgerichts langte am 18. März 2019 beim VfGH ein; der VfGH trat sie ab, das Verfahren vor VfGH
und VwGH dauerte bis zur Zustellung des aufhebenden Erkenntnisses des VwGH an das Landesverwaltungsgericht am
16. März 2020 (Randzahl 20). Vom 22. März bis 30. April 2020 trat eine weitere Hemmung nach § 2 Z 2
COVID-19-VwBG ein (Randzahl 21). Das neue Erkenntnis des Landesverwaltungsgerichts wurde nach dem Vorbringen der
Revision am 12. April 2021 rechtswirksam zugestellt (Randzahl 12 und 22).

## Wertungen des Gerichts

* Das strafbare Verhalten ist ein Dauerdelikt; die Frist beginnt mit seinem Ende (Randzahl 19).
* Die Hemmung nach § 31 Abs 2 Z 4 VStG dauert vom Einlangen der Beschwerde beim VfGH bis zur Zustellung des
  aufhebenden VwGH-Erkenntnisses (Randzahl 15, 20); die COVID-Hemmung umfasst 22. 3. bis 30. 4. 2020 (Randzahl 21).
  Beides sind im Modell die nicht eingerechneten Tage, so gezählt, wie das Gericht sie zählt: einschließlich beider
  Randtage (365 und 40 Tage, zusammen 405).
* § 33 Abs 2 AVG gilt für die Verjährungsfristen des § 31 VStG: Endet die Frist an einem Sonntag, endet sie am
  Montag (Randzahl 21).

## Ergebnis

Spruch: Revision zurückgewiesen; die Strafbarkeitsverjährung war nicht eingetreten, weil das Erkenntnis am
Montag, dem 12. April 2021, noch innerhalb der Frist erlassen wurde. **Modell wich ab, behoben:** `pruefe`
rechnete die Dreijahresfrist ohne die Verschiebung nach § 33 Abs 2 AVG und hätte „strafbarkeitsverjaehrt“
ergeben; die Funktion `strafbarkeitsfristEndeKal` (VStG/Verjaehrung.lean) verschiebt jetzt, und der Satz
`strafbarkeit_verschiebung` zeigt den Unterschied. Seither stimmt das Modell mit dem Gericht überein.

## Verwendete Module

* `AustrianLawLean.VStG.Verjaehrung`: `Tat`, `strafbarkeitsfristEnde`, `strafbarkeitsfristEndeKal`, `pruefe`
* `AustrianLawLean.AVG.Fristen`: `Kalender`, `verschiebe`, `wtNr`, `tagNr`

## Nicht nachgerechnet

* Ob die Revision zulässig war, die Bestimmtheit der Verfolgungshandlung (§ 44a VStG) und der „Austausch der
  Tat“ (Randzahl 23 bis 33): Die Entscheidung bejaht die Verfolgungshandlung innerhalb der Jahresfrist, ihr Tag
  steht im Text nicht; das Modell prüft hier nur die Dreijahresfrist.
* Die Hemmung ist als Zahl von Tagen eingegeben, und zwar so gezählt, wie Ra 2021/17/0092 sie zählt (VfGH- und
  VwGH-Verfahren in einem Stück, 365 Tage). **Spannung:** Die spätere Entscheidung Ra 2021/02/0198 (27. 1. 2022,
  RIS `JWR_2021020198_20220127L06`) rechnet bei Abtretung durch den VfGH die Zeiträume für VfGH und VwGH
  getrennt (die Verjährung läuft bis zur Vorlage der Revision weiter); Ra 2022/16/0034 (19. 9. 2023) beruft sich
  darauf für den Beginn der Hemmung beim VwGH, betrifft aber keine Abtretung. Ob die getrennte Zählung die 365 Tage
  dieses Falls verringert, hängt am Tag der Vorlage der Revision, den der Entscheidungstext nicht nennt. Der Fall
  ist deshalb nur für den getesteten Punkt belastbar (Fristende am Sonntag, Erlassung am Montag; dazu sind die
  405 Tage Parameter des Gerichts), nicht für die Frage, ob die Strafbarkeit nach heutiger Zählung noch nicht
  verjährt wäre; der Eintrag steht im Dateikopf von `VStG/Verjaehrung.lean` unter „Spannungen“ und der Satz
  `hemmung_tage_entscheiden` zeigt, wie sehr das Ergebnis an der Zahl der Tage hängt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Praxisfall 1: VwGH Ra 2021/17/0092, Stammrechtssatz RS 1 (Hemmung § 31 Abs 2 Z 4 VStG), Fristende nach § 33 Abs 2 AVG; Modell wich ab, behoben | `fristende_wie_entschieden`, `erkenntnis_nicht_verjaehrt`, `ohne_verschiebung_verjaehrt`

namespace AustrianLawLean.Praxisfaelle.VStGStrafbarkeit1

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VStG.Verjaehrung

/-- Die Tat: Dauerdelikt, beendet am 2. März 2017 (Randzahl 19). -/
def tat : Tat := { abgeschlossen := ⟨2017, 3, 2⟩ }

/-- Nicht eingerechnete Tage nach § 31 Abs 2: Verfahren vor VfGH und VwGH vom 18. 3. 2019 bis 16. 3. 2020 (365 Tage,
    beide Randtage gezählt). Die 40 Tage des COVID-19-VwBG vom 22. 3. bis 30. 4. 2020 rechnet `strafbarkeitsfristEnde`
    selbst hinzu; das Gericht zählt zusammen 405. -/
def hemmung : Nat := tagNr 2020 3 16 - tagNr 2019 3 18 + 1

/-- Zustellung des Erkenntnisses des Landesverwaltungsgerichts: Montag, 12. April 2021. -/
def erlassen : Tag := tagNr 2021 4 12

/-- Kalender des Jahres 2021 für das Fristende im April: nur Samstag und Sonntag. -/
def kalender : Kalender := {}

/-- **Frage:** Waren es 405 nicht eingerechnete Tage, und endete die Dreijahresfrist des § 31 Abs 2 VStG, die für ein am 2. März 2017 beendetes Dauerdelikt am 2. März 2020 abgelaufen wäre, rechnerisch am Sonntag, dem 11. April 2021, und nach § 33 Abs 2 AVG am Montag, dem 12. April 2021? **Antwort:** Ja, die Hemmungen ergeben 365 und 40, zusammen 405 Tage, das rohe Fristende ist Sonntag, der 11. April 2021, das Fristende mit Verschiebung Montag, der 12. April 2021, so wie es der VwGH in Ra 2021/17/0092 rechnet. -/
theorem fristende_wie_entschieden :
    hemmung = 365 ∧ covidTage tat.beginn ((AustrianLawLean.Grundlagen.Datum.plusJahre tat.beginn 3).toTag + hemmung) = 40 ∧
    strafbarkeitsfristEnde tat hemmung = tagNr 2021 4 11 ∧
    wtNr (strafbarkeitsfristEnde tat hemmung) = 6 ∧
    strafbarkeitsfristEndeKal (some kalender) tat hemmung = tagNr 2021 4 12 := by
  decide

/-- **Frage:** Ist die Strafbarkeit nach dem Modell nicht verjährt, wenn das Straferkenntnis am Montag, dem 12. April 2021, zugestellt wird (die Verfolgungshandlung ist rechtzeitig)? **Antwort:** Ja, mit der Verschiebung nach § 33 Abs 2 AVG ist sie nicht verjährt, so hat der VwGH in Ra 2021/17/0092 entschieden; die Verfolgungshandlung innerhalb der Jahresfrist nimmt der VwGH an, ihr Tag steht nicht im Text und wird hier mit dem 2. März 2018, dem letzten Tag der Jahresfrist, eingesetzt (nur damit `pruefe` die Jahresfrist bejaht). -/
theorem erkenntnis_nicht_verjaehrt :
    pruefe (some kalender) tat hemmung [tagNr 2018 3 2] erlassen = .nichtVerjaehrt := by
  decide

/-- **Frage:** Wäre die Strafbarkeit verjährt gewesen, wenn die Zustellung erst am Dienstag, dem 13. April 2021, erfolgt wäre? **Antwort:** Ja, dann wäre die Strafbarkeit mit Ablauf des Montags, dem 12. April 2021, erloschen (Gegenstück zum entschiedenen Fall); das Gericht hat das nicht entschieden, es folgt aus dem Fristende der Randzahl 21. -/
theorem gegenstueck_einen_tag_spaeter :
    pruefe (some kalender) tat hemmung [tagNr 2018 3 2] (tagNr 2021 4 13) = .strafbarkeitsverjaehrt := by
  decide

/-- **Frage:** Hätte ohne die Verschiebung nach § 33 Abs 2 AVG schon die Zustellung am 12. April 2021 zu spät gelegen? **Antwort:** Ja, ohne Verschiebung (`kalender = none`) endet die Frist am Sonntag, dem 11. April 2021, und das Modell vor der Korrektur hätte „verjährt“ ergeben; das widerspricht dem VwGH, deshalb rechnet `pruefe` jetzt mit Verschiebung. -/
theorem ohne_verschiebung_verjaehrt :
    pruefe none tat hemmung [tagNr 2018 3 2] erlassen = .strafbarkeitsverjaehrt := by
  decide

end AustrianLawLean.Praxisfaelle.VStGStrafbarkeit1
