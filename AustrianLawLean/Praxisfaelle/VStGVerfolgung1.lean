import AustrianLawLean.VStG.Verjaehrung

/-!
# Praxisfall 4: Beim Unterlassungsdelikt beginnt die Verfolgungsverjährung erst mit der Nachholung

Der VwGH hebt die Einstellung wegen Verfolgungsverjährung auf: Das nicht rechtzeitig durchgeführte Energieaudit
ist ein Unterlassungsdelikt, die Jahresfrist des § 31 Abs 1 VStG beginnt erst mit seiner Nachholung am 30. September
2016, und die Aufforderung zur Rechtfertigung vom 16. Mai 2017 war rechtzeitig; das Modell rechnet ebenso, sobald
der Beginn der Frist nach dieser Wertung eingesetzt wird.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ro 2019/04/0020, 8. 8. 2019 (Erkenntnis)
* **ECLI:** ECLI:AT:VWGH:2019:RO2019040020.J00
* **RIS-Dokumentnummer:** JWT_2019040020_20190808J00
* **Angewandter Rechtssatz:** Stammrechtssatz Ra 2018/04/0134 (27. 2. 2019) RS 5, übernommen („GRS wie“) in Ro 2019/22/0002
  (14. 11. 2019, ECLI:AT:VWGH:2019:RO2019220002.J01) und Ra 2022/10/0073 (25. 11. 2024, ECLI:AT:VWGH:2024:RA2022100073.L01,
  RIS `JWR_2022100073_20241125L01`); dazu Ra 2018/04/0134 RS 3 (GRS wie 2000/10/0162 vom 27. 6. 2002). Wortlaut
  (Ra 2022/10/0073 L01): „Bei Unterlassungsdelikten beginnt die Verjährungsfrist erst mit dem Zeitpunkt, in dem die
  gebotene, jedoch bis dahin unterlassene Handlung gesetzt worden oder die Verpflichtung zur Vornahme der Handlung
  weggefallen ist (vgl. VwGH 24.4.2014, Ro 2014/09/0014, mwN).“
* **Tragende Stellen (RIS-Volltext):** Randzahl 16: „dass es sich bei der unter Strafe gestellten Nichteinhaltung der
  Verpflichtung zur fristgerechten Durchführung eines Energieaudits um ein Unterlassungsdelikt handelt, hinsichtlich
  dessen die Frist für die Verfolgungsverjährung erst mit der Nachholung der gebotenen Maßnahme zu laufen begonnen
  hat.“ Randzahl 17: „Konkret wurde das erstmalige Energieaudit am 30. September 2016 fertiggestellt. Die erstmalige
  Verfolgungshandlung der amtsrevisionswerbenden Partei (Aufforderung zur Rechtfertigung) vom 16. Mai 2017 erfolgte somit
  jedenfalls vor Ablauf der Verfolgungsverjährungsfrist.“

## Sachverhalt

Person A ist Vorstandsmitglied und damit vertretungsbefugtes Organ einer Aktiengesellschaft; die Gesellschaft hatte
ein erstmaliges externes Energieaudit bis zum 30. November 2015 durchzuführen (Randzahl 3; die Randzahl 16 nennt als
Beginn der Jahresfrist nach der Ansicht des Landesverwaltungsgerichts den 1. Dezember 2015). Das Energieaudit wurde
erst am 30. September 2016 fertiggestellt (Randzahl 17). Die Behörde forderte Person A am 16. Mai 2017 zur
Rechtfertigung auf (Randzahl 17) und erließ am 15. Jänner 2018 ein Straferkenntnis (Randzahl 1). Person A wird
die Tat als Organ der Gesellschaft zur Last gelegt (§ 9 VStG, Randzahl 1); die Verantwortlichkeit ist nicht
modelliert. Das Landesverwaltungsgericht stellte das Verfahren wegen Verfolgungsverjährung ein, weil es die Jahresfrist
schon mit dem Ablauf der Erfüllungsfrist laufen ließ (Randzahl 16).

## Wertungen des Gerichts

* Die Nichteinhaltung der Pflicht zur fristgerechten Durchführung ist ein Unterlassungsdelikt; die Erfüllungsfrist hat
  für den Beginn der Verfolgungsverjährung keine Bedeutung, sie beginnt mit der Nachholung (Randzahl 16). Das Modell
  nimmt das Datum der Nachholung als den Tag, an dem das strafbare Verhalten „aufgehört hat“ (`Tat.abgeschlossen`).
* Die Frist beträgt nach § 31 Abs 1 Satz 1 VStG ein Jahr (Randzahl 16).
* Die Aufforderung zur Rechtfertigung ist eine Verfolgungshandlung (Randzahl 17).

## Ergebnis

Spruch: Das Erkenntnis des Landesverwaltungsgerichts wird im Umfang der Einstellung wegen Verfolgungsverjährung
aufgehoben. Das Modell kommt mit dem eingesetzten Beginn zum selben Ergebnis: Die Verfolgungshandlung vom 16. Mai 2017
liegt innerhalb der Jahresfrist ab 30. September 2016 (`verfolgungszeitig`), wäre aber außerhalb der Jahresfrist ab
Ablauf der Erfüllungsfrist. **Übereinstimmend** (der Beginn der Frist bei Unterlassung ist im Modell wie bisher
Eingabe, siehe `## Nicht modelliert` in `VStG/Verjaehrung.lean`; hier setzt ihn die Wertung des Gerichts).

## Verwendete Module

* `AustrianLawLean.VStG.Verjaehrung`: `Tat`, `verfolgungsfristEnde`, `verfolgungszeitig`
* `AustrianLawLean.AVG.Fristen`: `Kalender`, `tagNr`

## Nicht nachgerechnet

* Dass es sich beim Energieaudit nach dem Energieeffizienzgesetz um ein Unterlassungsdelikt handelt (Wertung des
  Gerichts, hier Parameter), die Verantwortlichkeit eines Energieauditors als verantwortlich Beauftragter (§ 9 VStG) und
  das geringe Verschulden (§ 45 Abs 1 Z 4 VStG; Randzahl 18, 19, im fortgesetzten Verfahren zu klären).
* Die Strafbarkeitsverjährung (drei Jahre) und die Tauglichkeit der Verfolgungshandlung nach § 44a VStG; die Entscheidung
  sagt dazu nichts.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.VStGVerfolgung1

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VStG.Verjaehrung

/-- Die Tat nach der Wertung des VwGH: Unterlassungsdelikt, das Verhalten hat mit der Nachholung am 30. September 2016
    aufgehört. -/
def tatNachholung : Tat := { abgeschlossen := ⟨2016, 9, 30⟩ }

/-- Die Tat nach der verworfenen Ansicht des Landesverwaltungsgerichts: Beginn mit dem Ablauf der Erfüllungsfrist,
    1. Dezember 2015 (Randzahl 16). -/
def tatErfuellungsfrist : Tat := { abgeschlossen := ⟨2015, 12, 1⟩ }

/-- Kalender: nur Samstag und Sonntag (keine Feiertage an den Fristenden). -/
def kalender : Kalender := {}

/-- Die erste Verfolgungshandlung: Aufforderung zur Rechtfertigung am 16. Mai 2017. -/
def aufforderung : Tag := tagNr 2017 5 16

/-- **Frage:** War die Aufforderung zur Rechtfertigung vom 16. Mai 2017 eine rechtzeitige Verfolgungshandlung, wenn die Jahresfrist des § 31 Abs 1 VStG erst mit der Nachholung der unterlassenen Handlung am 30. September 2016 zu laufen beginnt? **Antwort:** Ja, die Jahresfrist endet im Modell am Montag, dem 2. Oktober 2017 (der 30. September 2017 ist ein Samstag), die Verfolgungshandlung liegt davor; so hat der VwGH in Ro 2019/04/0020 entschieden. -/
theorem rechtzeitig_wie_entschieden :
    verfolgungsfristEnde (some kalender) tatNachholung = tagNr 2017 10 2 ∧
    verfolgungszeitig (some kalender) tatNachholung [aufforderung] = true := by
  decide

/-- **Frage:** Wäre die Verfolgungsverjährung eingetreten, wenn die Jahresfrist schon mit dem Ablauf der Erfüllungsfrist am 1. Dezember 2015 begonnen hätte? **Antwort:** Ja, dann endete sie am 1. Dezember 2016 und die Aufforderung vom 16. Mai 2017 käme zu spät; das war die vom VwGH verworfene Ansicht des Landesverwaltungsgerichts, an dieser Stelle trennt der Beginn der Frist die beiden Ergebnisse. -/
theorem gegenstueck_beginn_mit_erfuellungsfrist :
    verfolgungsfristEnde (some kalender) tatErfuellungsfrist = tagNr 2016 12 1 ∧
    verfolgungszeitig (some kalender) tatErfuellungsfrist [aufforderung] = false := by
  decide

end AustrianLawLean.Praxisfaelle.VStGVerfolgung1
