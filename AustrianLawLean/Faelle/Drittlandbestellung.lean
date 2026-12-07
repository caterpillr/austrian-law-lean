import AustrianLawLean.Einfuhr.Einfuhrabgaben
import AustrianLawLean.PakStG.Verfahren

/-!
# Fall: Die Bestellung aus dem Drittland: Zoll, Einfuhrumsatzsteuer, Reisefreimenge und Paketsteuer

**Alle Zahlen und die Personen sind erfunden** (Übungsfall ohne Vorbild in der Rechtsprechung; zum Zoll auf Kleinsendungen seit 1. Juli 2026 und zur Paketsteuer gibt es keine Entscheidung mit Zahlen). Die Sätze und Schwellen
sind die des Rechts; der Pauschalzoll ist Art. 2 der Verordnung (EU) 2026/382 (im Amtsblatt gelesen, nicht im RIS, siehe `Einfuhr.Zoll`). Die Einfuhrumsatzsteuer ist in den Teilen 1 bis 3 und 6 so gerechnet, als nehme die Händlerin nicht an der Sonderregelung nach § 25b UStG (Einfuhr-Versandhandel, IOSS) teil: Bei Teilnahme wäre die Einfuhr nach § 6 Abs 4 Z 9 UStG steuerfrei (Steuer an der Kasse), der Zoll bliebe.

## Sachverhalt

Lena (erfunden) wohnt in Innsbruck und bestellt im Dezember 2026 bei einer Händlerin in einem Drittland ein T-Shirt (Rechnungspreis 5 Euro, Zollsatz 12 Prozent, Beförderungskosten bis zum ersten Bestimmungsort in der Union
2 Euro) und in einer zweiten Sendung eine Uhr (Rechnungspreis 149 Euro, Zollsatz 4,5 Prozent, keine Nebenkosten); beide kommen als Postsendung, je eine Ware. Eine dritte Uhr desselben Typs kostet bei einem anderen Händler
150,01 Euro. Die Bestellung bei der ersten Händlerin läuft über ein großes Versandunternehmen, das im Vorjahr Versandhandelsumsätze mit Paketen im Inland von 100 000 000,01 Euro hatte; Lena zahlt am 10. Dezember 2026, die Ware
kommt in zwei Paketen einer Bestellung. Lenas Freundin Mia (erfunden) kommt im Dezember als Flugreisende aus Dubai zurück und bringt Waren im Wert von 450 Euro (35 Jahre alt, nichtgewerblich) mit.

Was zahlen sie an Zoll, Einfuhrumsatzsteuer und Paketsteuer, und was hätten sie bis 30. Juni 2026 gezahlt?

## Was der Fall zeigt

* **Der Pauschalzoll ist unabhängig vom Wert (`lena_tshirt`, `lena_uhr`):** Das T-Shirt (5 Euro) und die Uhr (149 Euro) zahlen je 3 Euro Zoll (die Pauschale), bis 30. Juni 2026 wären beide zollfrei gewesen; der Regelzoll hätte 0,60 Euro und 6,71 Euro
  betragen. Die Einfuhrumsatzsteuer ist von der Zollfreiheit unberührt, aber der Zoll erhöht ihre Bemessungsgrundlage: Beim T-Shirt steigt die Gesamtbelastung von 1,40 Euro auf 5,00 Euro, bei der Uhr von 29,80 Euro auf 33,40 Euro.
* **Die Grenze von 150 Euro (`lena_grenze`):** Die Uhr für 150,01 Euro liegt über der Grenze und trägt den Regelzoll von 6,75 Euro statt der Pauschale von 3 Euro: Der teurere Artikel zahlt weniger Zoll, wenn er knapp unter der Grenze liegt, und umgekehrt.
  Beim Wert 150,01 Euro wären Zoll 6,75 Euro und Einfuhrumsatzsteuer 31,35 Euro zusammen 38,10 Euro fällig.
* **Die Paketsteuer trifft den Händler, nicht Lena (`lena_paketsteuer`):** Das Versandunternehmen ist Versandhändler (die Schwelle von 100 Millionen Euro ist um einen Cent überschritten), es schuldet 2 Euro je Paket oder je Bestellung; bei der Wahl
  je Bestellung 2 Euro statt 4 Euro. Die Schuld entsteht mit der Annahme der Zahlung (10. Dezember 2026); die Erklärung für das vierte Quartal 2026 ist bis 31. Jänner 2027 einzureichen. Eine Zahlung am 29. September 2026 hätte keine Paketsteuer ausgelöst,
  auch wenn die Zustellung im Oktober erfolgt.
* **Mias Freimenge (`mia_freimenge`):** Für Flugreisende beträgt die Schwelle für andere Waren 430 Euro, 450 Euro liegen darüber; in der Lesart „alles oder nichts“ ist keine der Waren befreit. Die Lesart der Teilbefreiung würde bei zwei Waren (300 und 150 Euro) die erste befreien
  und die zweite besteuern; eine einzelne Ware von 450 Euro wird nicht aufgeteilt (siehe `Einfuhr.Befreiungen`; welche Lesart gilt, ist offen).
* **Für Unternehmer wäre die Einfuhrumsatzsteuer neutral (`lena_unternehmerin`):** Würde Lena das T-Shirt voll für ihr Unternehmen einführen und die Steuer entrichten, zöge sie die 2,00 Euro als Vorsteuer ab und trüge nur den Zoll von 3 Euro.

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: ZollR-DG §§ 2 Abs 4, 4, 86, 87 (`NOR40178620`, `NOR40218122`, `NOR40178683`, `NOR40218152`; siehe `Einfuhr.Zoll`), UStG § 1 Abs 1 Z 3 (`NOR40273698`), § 5 (`NOR40219092`), § 6 Abs 5 (`NOR40273856`),
§ 10 (`NOR40278068`), § 12 Abs 1 Z 2 (`NOR40263528`), PakStG §§ 1 bis 7, 10, 17 (`NOR40280306` bis `NOR40280312`, `NOR40280315`, `NOR40280322`). Der Pauschalzoll beruht auf Art. 2 der Verordnung (EU) 2026/382, die nicht im RIS steht (siehe `Einfuhr.Zoll`).

## Nicht modelliert

* Die Bestimmung des Zollsatzes nach dem Zolltarif, die Zollschuld und der Zeitpunkt ihrer Entstehung, Verbrauchsteuern, das Verfahren der Zollanmeldung (Postdienstleister, Abfertigung), Gebühren des Postunternehmens und Umrechnung von Währungen.
* Die Prüfung der Voraussetzungen der Versandhandelsumsätze im Einzelnen (Abnehmerkreis nach Art. 3 Abs 4 Anhang UStG, Fernabsatzvertrag, siehe `PakStG.Steuer`), die Wahl der Berechnung je Bestellung (hier angenommen) und wer das Paket als „zugestellt“ nachweist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Drittlandbestellung

open AustrianLawLean.Einfuhr
open AustrianLawLean.Einfuhr.Einfuhrabgaben (Zuschlaege eust gesamt)
open AustrianLawLean.PakStG

/-- T-Shirt: 5 Euro Zollwert, Zollsatz 12 Prozent, eine Ware, Postsendung (`Einfuhr.Zoll.tshirt`); Zuschläge: 2 Euro Beförderung bis zum ersten Bestimmungsort, Normalsatz. -/
def zuschlagTshirt : Zuschlaege := ⟨0, 0, 200, .normal⟩

/-- Teil 1: T-Shirt (Cent). Pauschale 3 Euro (statt Regelzoll 0,60 Euro, bis 30. Juni 2026 0); Einfuhrumsatzsteuer: Bemessungsgrundlage 5 + 3 + 2 = 10 Euro, 2,00 Euro (vorher 7 Euro, 1,40 Euro);
    Gesamtbelastung 5,00 Euro, vorher 1,40 Euro. -/
theorem lena_tshirt :
    Zoll.zoll .pauschale Zoll.tshirt = 300 ∧ Zoll.zoll .befreiungBis150 Zoll.tshirt = 0 ∧ Zoll.regelzoll Zoll.tshirt = 60 ∧
    eust .pauschale Zoll.tshirt zuschlagTshirt false = 200 ∧ eust .befreiungBis150 Zoll.tshirt zuschlagTshirt false = 140 ∧
    gesamt .pauschale Zoll.tshirt zuschlagTshirt false = 500 ∧ gesamt .befreiungBis150 Zoll.tshirt zuschlagTshirt false = 140 := by
  decide

/-- Teil 2: Uhr (Cent): Pauschale 3 Euro (Regelzoll 6,71 Euro); Einfuhrumsatzsteuer: Bemessungsgrundlage 152 Euro, 30,40 Euro (vorher 149 Euro: 29,80 Euro); Gesamtbelastung 33,40 Euro, vorher 29,80 Euro. -/
theorem lena_uhr :
    Zoll.zoll .pauschale Zoll.uhr = 300 ∧ Zoll.zoll .befreiungBis150 Zoll.uhr = 0 ∧ Zoll.regelzoll Zoll.uhr = 671 ∧
    eust .pauschale Zoll.uhr ⟨0, 0, 0, .normal⟩ false = 3040 ∧ eust .befreiungBis150 Zoll.uhr ⟨0, 0, 0, .normal⟩ false = 2980 ∧
    gesamt .pauschale Zoll.uhr ⟨0, 0, 0, .normal⟩ false = 3340 ∧ gesamt .befreiungBis150 Zoll.uhr ⟨0, 0, 0, .normal⟩ false = 2980 := by
  decide

/-- Die Uhr für 150,01 Euro (Zollwert gleich Rechnungspreis, 4,5 Prozent). -/
def uhrUeberGrenze : Zoll.Sendung := { Zoll.uhr with rechnungspreis := some 15001, zollwert := 15001 }

/-- Teil 3: 150,01 Euro sind über der Grenze: Regelzoll 6,75 Euro (nicht 3 Euro Pauschale); Einfuhrumsatzsteuer: Bemessungsgrundlage 156,76 Euro, 31,35 Euro; zusammen 38,10 Euro. Die Uhr für 149 Euro
    trägt in Summe 33,40 Euro: die Uhr für 1,01 Euro mehr trägt 4,70 Euro mehr. -/
theorem lena_grenze :
    Zoll.unterGrenze uhrUeberGrenze = false ∧ Zoll.zoll .pauschale uhrUeberGrenze = 675 ∧
    eust .pauschale uhrUeberGrenze ⟨0, 0, 0, .normal⟩ false = 3135 ∧ gesamt .pauschale uhrUeberGrenze ⟨0, 0, 0, .normal⟩ false = 3810 ∧
    gesamt .pauschale Zoll.uhr ⟨0, 0, 0, .normal⟩ false + 470 = gesamt .pauschale uhrUeberGrenze ⟨0, 0, 0, .normal⟩ false := by
  decide

/-- Der Versandhändler: Vorjahr 80 000 000 Euro eigene und 20 000 000,01 Euro über eine elektronische Schnittstelle unterstützte Versandhandelsumsätze (Cent). -/
def eigeneUmsaetze : Nat := 8000000000
def unterstuetzteUmsaetze : Nat := 2000000001

/-- Teil 4: Paketsteuer. Das Versandunternehmen ist Versandhändler (100 000 000,01 Euro überschreiten die Schwelle); die Lieferung ist steuerbar; Zahlung am 10. Dezember 2026 (Monat 202612): anwendbar; zwei Pakete einer Bestellung:
    je Paket 4 Euro, je Bestellung 2 Euro; bei Zahlung im September 2026 keine Steuer; Frist für das vierte Quartal 2026: 31. Jänner 2027; Schuldner ist der Händler, nicht Lena. -/
theorem lena_paketsteuer :
    Steuer.versandhaendler true eigeneUmsaetze unterstuetzteUmsaetze = true ∧
    Steuer.steuerDerZustellung (Einfuhr.Zoll.monat 2026 12) Steuer.beispielLieferung .jePaket [2] = 400 ∧
    Steuer.steuerDerZustellung (Einfuhr.Zoll.monat 2026 12) Steuer.beispielLieferung .jeBestellung [2] = 200 ∧
    Steuer.steuerDerZustellung (Einfuhr.Zoll.monat 2026 9) Steuer.beispielLieferung .jeBestellung [2] = 0 ∧
    Verfahren.fristTag (Verfahren.quartalVon 2026 12) = (2027, 1, 31) ∧
    Steuer.steuerschuldner .versandhaendler = true ∧ Steuer.steuerschuldner .empfaenger = false := by
  decide

/-- Teil 5: Mia, 35 Jahre, Flugreisende, nichtgewerblich, Waren zu 450 Euro in einer Ware: Schwelle 430 Euro, nicht befreit; als zwei Waren (300 und 150 Euro) in der Lesart „alles oder nichts“ ebenfalls nicht befreit, in der Lesart
    der Teilbefreiung die erste befreit (300 Euro), die zweite steuerpflichtig (150 Euro); eine einzelne Ware wird nicht aufgeteilt (nichts befreit, 450 Euro steuerpflichtig). -/
theorem mia_freimenge :
    Befreiungen.schwelle 35 true = 43000 ∧
    Befreiungen.andereWarenBefreit ⟨true, true, true⟩ 35 true [45000] = false ∧
    Befreiungen.andereWarenBefreit ⟨true, true, true⟩ 35 true [30000, 15000] = false ∧
    Befreiungen.teilbefreit 43000 [30000, 15000] = (30000, 15000) ∧
    Befreiungen.teilbefreit 43000 [45000] = (0, 45000) := by
  decide

/-- Teil 6: Lena als Unternehmerin: Sie führt das T-Shirt voll für ihr Unternehmen ein und entrichtet die Einfuhrumsatzsteuer von 2,00 Euro: Sie zieht 2,00 Euro ab (Pkw nicht); die Last ist der Zoll von 3 Euro. -/
theorem lena_unternehmerin :
    Einfuhrumsatzsteuer.vorsteuerAbzug (eust .pauschale Zoll.tshirt zuschlagTshirt false) false true false 100 false .keines = .abziehbar 200 ∧
    gesamt .pauschale Zoll.tshirt zuschlagTshirt false - 200 = Zoll.zoll .pauschale Zoll.tshirt := by
  decide

end AustrianLawLean.Faelle.Drittlandbestellung
