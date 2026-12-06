import AustrianLawLean.ASVG.BemessungKrankengeld
import AustrianLawLean.ASVG.BemessungUnfall
import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Versehrtenrente

/-!
# Fall 2.18: Was der Verdienst im Krankenstand und nach dem Unfall zählt

## Sachverhalt

Tobias ist Elektriker (Dienstnehmer), seit Jahren durchgehend versichert, und verdient 2025 wie 2026
laufend 7 500 Euro brutto im Monat, dazu zwei Sonderzahlungen im Jahr zu je 7 500 Euro (13. und 14.
Monatsbezug). Im Oktober 2026 erkrankt er schwer; sein voller Entgeltanspruch endet nach der
Entgeltfortzahlung, und im Monat davor hat er 7 500 Euro verdient. Er bekommt Krankengeld; wie hoch
ist es am 100. Tag, und was ändert sich, wenn die Satzung einen Zuschlag für Sonderzahlungen vorsieht?

Im Dezember 2026 hat er außerdem einen Arbeitsunfall und behält eine Minderung der Erwerbsfähigkeit von
30 v. H. (über drei Monate). Wie hoch ist seine Versehrtenrente im Jahr? Sein Kollege Jan ist erst seit
1. November 2025 beim selben Betrieb (60 Tage Versicherung im Jahr 2025, zwei Monate zu je 5 000 Euro)
und verunglückt im Jahr 2026 ebenso; wie wird seine Bemessungsgrundlage ermittelt? Und die
16jährige Mia verletzt sich 2026 beim Schulsport so schwer, dass sie dauernd zu 50 v. H.
erwerbsgemindert bleibt: Was ist ihre Jahresrente, und was ändert sich mit 18?

## Was der Fall zeigt

Drei Bemessungsgrundlagen, die in den bisherigen Modulen nur Eingabe waren, werden berechnet:

* **Krankengeld (§ 125 ASVG, `tobias_krankengeld`):** Es zählt der Monat vor dem Ende des vollen
  Entgeltanspruchs, aber nur bis zur Höchstbeitragsgrundlage (2026: 231 Euro je Tag, 6 930 Euro je
  Monat; das sagen die Materialien zu § 125 Abs 1, ErläutRV 1183 BlgNR 21. GP): Aus 7 500 Euro werden 6 930 Euro, 231 Euro je Kalendertag. Am 100. Tag
  beträgt das Krankengeld 60 Prozent davon, 138,60 Euro. Der Satzungszuschlag der ÖGK für
  Sonderzahlungen (ein Sechstel für Versicherungsfälle ab 1. März 2026, davor 17 Prozent; höchstens ein
  Sechstel der Höchstbeitragsgrundlage, 38,50 Euro) erhöht die Grundlage auf 269,50 Euro, das Krankengeld
  am 100. Tag auf 161,70 Euro. Werden dem Versicherten die
  Sonderzahlungen aber ungeschmälert weiterbezahlt, entfällt er nach OGH RS0135219
  (`tobias_zuschlag`; siehe Spannungen in `ASVG/BemessungKrankengeld.lean`).
* **Versehrtenrente (§§ 178, 179, 205 ASVG, `tobias_unfall`):** Maßgeblich sind die Beitragsgrundlagen
  des letzten Kalenderjahres vor dem Unfall (2025), mit dem Anpassungsfaktor 2026 (1,027) vervielfacht
  und bei der Höchstbeitragsgrundlage des letzten Kalenderjahres (2025: 215 Euro, also das 360fache
  77 400 Euro, die Sonderzahlungen höchstens 12 900 Euro) gekappt. Die Grundlage beträgt 90 300 Euro; bei
  30 v. H. Minderung ergibt sich eine Jahresrente von 18 060 Euro (die Vollrente wären zwei Drittel,
  60 200 Euro). Der Anpassungsfaktor verpufft bei ihm: Er lag schon an der Grenze.
* **Kurze Versicherung (`jan_hochrechnung`):** Sechs Wochen oder mehr im letzten Kalenderjahr genügen
  (§ 179 Abs 2): Jans 10 000 Euro in 60 Tagen werden auf das ganze Jahr hochgerechnet, 60 000 Euro,
  mit dem Faktor 61 620 Euro.
* **Schülerin (§ 181b ASVG, `mia_rente`):** Für Schüler gilt ein fester Betrag nach dem Alter: mit 16
  sind es 2026 13 424,03 Euro und die Jahresrente bei 50 v. H. 4 474,67 Euro (447 467 Cent); mit 18
  steigt die Grundlage auf 17 900,44 Euro (Rente 5 966,81 Euro), weil es auf das Alter bei der
  Leistung ankommt. Unter 15 nennt das Gesetz keinen Betrag.
* **Beträge:** Die festen Beträge 2026 stehen in der Kundmachung BGBl. II Nr. 263/2025 und sind die
  Beträge 2025 mal 1,027 (`festbetraege_2026_aus_2025`). Für 2027 steht der Faktor fest (1,034,
  BGBl. II Nr. 308/2026), nicht aber die Beträge.

## Verwendete Normen

RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: ASVG § 125 (`NOR40190884`), § 138 (`NOR40276435`), § 141 (`NOR40188781`), § 178
(`NOR40190891`), § 179 (`NOR40034247`), § 181b (`NOR40188791`), § 205 (`NOR12093698`), § 108
(`NOR40248131`); Kundmachung BGBl. II Nr. 263/2025 (`NOR40272989`).

## Nicht modelliert

* Die Satzungen der anderen Träger (BVAEB, SVS) für Sonderzahlungen, die Entgeltfortzahlung vor dem Krankengeld (siehe Fall 2.16), die Zählweise der Versicherungstage in
  30-Tage-Monaten.
* Die Reihenfolge von Anpassung und Kappung bei der Unfallrente ist eine Lesart (`kappung_reihenfolge`
  in `ASVG/BemessungUnfall.lean`); Rente in Teilbeträgen, Anpassung der laufenden Rente.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Bemessungsgrundlagen

open ASVG

/-- Tobias' Krankengeld am 100. Tag: Der Monat vor dem Ende des vollen Entgelts (7 500 Euro) wird bei
    6 930 Euro gekappt, 231 Euro je Tag; ab dem 43. Tag 60 Prozent, 13 860 Cent. -/
theorem tobias_krankengeld :
    let bgl := BemessungKrankengeld.bemessung 23100 .dienstnehmer [750000] 750000 ⟨0, 100⟩ false
    bgl = 23100 ∧
    Krankengeld.tagesErgebnis { bemessungsgrundlage := bgl } 0 100 = .gebuehrt 13860 := by
  decide

/-- Mit dem Satzungszuschlag der ÖGK: Tobias erkrankt im Oktober 2026, die Satzung gilt für ihn in der Fassung
    der 2. Änderung (ein Sechstel; 17 Prozent wären 39,27 Euro, der Zuschlag ist aber auf ein Sechstel der
    Höchstbeitragsgrundlage, 38,50 Euro, gedeckelt): 26 950 Cent Grundlage, am 100. Tag 16 170 Cent. Bei
    ungeschmälert fortgezahlten Sonderzahlungen entfällt der Zuschlag. -/
theorem tobias_zuschlag :
    let mit := BemessungKrankengeld.bemessung 23100 .dienstnehmer [750000] 750000
      BemessungKrankengeld.satzAbMaerz2026 false
    let ohne := BemessungKrankengeld.bemessung 23100 .dienstnehmer [750000] 750000
      BemessungKrankengeld.satzAbMaerz2026 true
    mit = 26950 ∧ ohne = 23100 ∧
    BemessungKrankengeld.bemessung 23100 .dienstnehmer [750000] 750000
      BemessungKrankengeld.satzBisFebruar2026 false = 26950 ∧
    Krankengeld.tagesErgebnis { bemessungsgrundlage := mit } 0 100 = .gebuehrt 16170 := by
  decide

/-- Tobias' Arbeitsunfall 2026: Beitragsgrundlagen 2025 (12 mal 6 450 Euro und 12 900 Euro
    Sonderbeiträge), Anpassung 1,027 und Kappung ergeben 90 300 Euro; 30 v. H. Minderung ergibt 18 060
    Euro im Jahr, die Vollrente 60 200 Euro. -/
theorem tobias_unfall :
    let j : BemessungUnfall.Jahr := { laufend := 7740000, sonder := 1290000, tage := 360 }
    let e := BemessungUnfall.unselbstaendig BemessungUnfall.hbgTag2025
      BemessungUnfall.anpassungsfaktor2026 j { laufend := 0, tage := 0 } 360
    e = .betrag 9030000 ∧ BemessungUnfall.rente e 30 = some 1806000 ∧
    BemessungUnfall.rente e 100 = some 6020000 ∧
    Versehrtenrente.anspruch false 30 4 = true := by
  decide

/-- Jan: 60 Tage Versicherung 2025 (mindestens sechs Wochen), 10 000 Euro Beitragsgrundlagen,
    hochgerechnet auf 60 000 Euro, mal 1,027 sind 61 620 Euro. -/
theorem jan_hochrechnung :
    BemessungUnfall.unselbstaendig BemessungUnfall.hbgTag2025 BemessungUnfall.anpassungsfaktor2026
      { laufend := 1000000, tage := 60 } { laufend := 0, tage := 0 } 60 = .betrag 6162000 := by
  decide

/-- Mia: 16 Jahre, 50 v. H.: Jahresrente 447 467 Cent; mit 18 Jahren 596 681 Cent; unter 15 gibt es
    keinen Betrag. Die Schwelle für Schüler liegt bei 50 v. H. (§ 203 Abs 2 ASVG). -/
theorem mia_rente :
    BemessungUnfall.rente (BemessungUnfall.schueler2026 16) 50 = some 447467 ∧
    BemessungUnfall.rente (BemessungUnfall.schueler2026 18) 50 = some 596681 ∧
    BemessungUnfall.rente (BemessungUnfall.schueler2026 14) 50 = none ∧
    Versehrtenrente.anspruch true 50 4 = true ∧ Versehrtenrente.anspruch true 40 4 = false := by
  decide

end AustrianLawLean.Faelle.Bemessungsgrundlagen
