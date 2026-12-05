import AustrianLawLean.EStG.Krypto
import AustrianLawLean.EStG.KryptoAbzug
import AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten

/-!
# Fall 5.8: Lenas Bitcoin und der Stichtag 1. März 2021

## Sachverhalt

Lena kaufte im Jänner 2020 bei einer Wiener Kryptobörse 0,5 Bitcoin für 3 000 Euro und im Mai 2022
weitere 0,5 Bitcoin für 20 000 Euro; beide Teile liegen im selben Wallet bei der Börse. Im Dezember 2026
verkauft sie 0,5 Bitcoin für 40 000 Euro. Daneben bekam sie 2025 als Belohnung für das Betreiben eines
Knotens (Mining im Sinn des § 27b Abs 2 Z 2 EStG) Coins im Wert von 800 Euro gutgeschrieben, tauschte im
selben Jahr Ether gegen Solana (Wert 5 000 Euro, Anschaffungskosten 2 000 Euro) und bekam bei einer
Werbeaktion einen Airdrop im Wert von 300 Euro, den sie später für 300 Euro verkauft. Welche Einkünfte
hat sie, wie viel Kapitalertragsteuer behält die Börse ein, was ändert sich, wenn sie der Börse keine
Anschaffungskosten genannt hat, und was bringt ihr ein Verlust bei einer anderen Krypto-Position?

## Was der Fall zeigt

* **Der Stichtag 1. März 2021 entscheidet:** Der Jänner-2020-Teil ist Altbestand (§ 124b Z 384 lit a
  EStG): Nach mehr als einem Jahr Haltedauer ist der Verkauf steuerfrei (`lena_alt_steuerfrei`). Der Teil von
  Mai 2022 ist Neubestand: Der Gewinn von 20 000 Euro (40 000 Euro Erlös minus 20 000 Euro
  Anschaffungskosten) wird mit 27,5 %, also 5 500 Euro, besteuert (`lena_neu_steuerpflichtig`).
* **Welcher Teil zuerst verkauft wird, steuert die Steuer:** Im Zweifel gilt der früher erworbene,
  also der steuerfreie Teil, als zuerst verkauft (§ 3 Z 2 KryptowährungsVO). Lena kann aber den neuen Teil
  zuerst verkaufen lassen (Z 1) und zahlt dann 5 500 Euro (`lena_reihenfolge`).
* **Gleitender Durchschnittspreis:** Läge nur Neubestand im Wallet, wären es bei Käufen für 3 000 und
  20 000 Euro (je 0,5 Bitcoin) 11 500 Euro Anschaffungskosten je halbem Bitcoin (`lena_durchschnitt`);
  mit Altbestand gilt aber die Reihung nach § 3 der Verordnung, nicht der Durchschnitt über alles.
* **Ohne Angaben schätzt die Börse:** Wer der Börse keine Anschaffungskosten nennt, wird mit der Hälfte
  des Erlöses angesetzt (20 000 Euro), der Abzug von 5 500 Euro ist nicht abgeltend (`lena_ohne_angaben`).
  Das Ergebnis ist hier dasselbe wie mit den echten Kosten, weil diese genau die Hälfte des Erlöses
  sind; beim Altbestand (3 000 Euro Kosten, steuerfrei) wäre ein pauschaler Abzug dagegen zu hoch.
* **Mining und Airdrop:** Das Mining-Entgelt von 800 Euro ist laufende Einkunft und zugleich
  Anschaffungskosten; der Airdrop ist beim Erhalt keine Einkunft, beim Verkauf aber der ganze Erlös
  (`lena_mining_und_airdrop`). Der Tausch Ether gegen Solana ist keine Realisierung, auch bei
  3 000 Euro Gewinn (`lena_tausch`).
* **Verlustausgleich:** Ein Krypto-Verlust darf mit dem Krypto-Gewinn ausgeglichen werden, nicht mit
  Sparzinsen bei der Bank (`lena_verlust`). Ein Verlust von 8 000 Euro neben dem Gewinn von 20 000 Euro
  lässt 12 000 Euro steuerpflichtig. Entsteht der Verlust erst nach dem Gewinn, schreibt die Börse die
  schon einbehaltene Steuer gut, höchstens 27,5 % des Verlusts, also 2 200 Euro (`lena_gutschrift`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
EStG 1988 § 27 (`NOR40278425`), § 27a (`NOR40263362`), § 27b (`NOR40254900`), § 31 (`NOR40137548`),
§ 93 (`NOR40254915`), § 95 (`NOR40274900`), § 124b Z 384 (`NOR40280839`); Kryptowährungsverordnung
§§ 1 bis 4 (`NOR40248953`, `NOR40248954`, `NOR40248955`, `NOR40248956`).

## Nicht modelliert

* Ob Bitcoin eine Kryptowährung im Sinn des § 27b Abs 4 ist (angenommen: ja), ob das Mining
  vorwiegend Staking ist, Bewertung der Coins nach § 4 KryptowährungsVO (angenommen: 800 Euro am
  Tag des Zuflusses), Werbungskosten und Börsengebühren (unbeachtlich beim Tausch Krypto gegen Krypto nach
  § 27b Abs 3, sonst nach § 20 Abs 2 Z 3 lit a EStG).
* Die Freigrenze von 440 Euro des § 31 Abs 3 (der Altbestand ist steuerfrei, weil die Haltefrist
  abgelaufen ist), Steuerabgeltung nach § 97 im Einzelnen, Regelbesteuerungsoption (siehe
  `Kapitalertraege.optionLohnt`), Einkommensteuererklärung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Kryptowaehrungen

open EStG Krypto KryptoAbzug KryptowaehrungsVO.Anschaffungskosten

/-- Teil 1: Der Altbestand (Jänner 2020, bis Dezember 2026 gehalten, also 83 Monate) ist steuerfrei, gleich wie hoch der Gewinn ist. -/
theorem lena_alt_steuerfrei :
    altbestand 2020 1 = true ∧ veraeusserungEinkuenfte 2020 1 83 4000000 300000 = 0 := by decide

/-- Teil 2: Der Neubestand (Mai 2022): Gewinn 20 000 Euro, Steuer 5 500 Euro. -/
theorem lena_neu_steuerpflichtig :
    altbestand 2022 5 = false ∧ veraeusserungEinkuenfte 2022 5 55 4000000 2000000 = 2000000 ∧
      steuer 2000000 = 550000 := by decide

/-- Teil 3: Reihenfolge nach § 3 KryptowährungsVO. Ohne Wahl der Altbestand zuerst (steuerfrei), mit
    Wahl des Neubestands zuerst steuerpflichtig. -/
theorem lena_reihenfolge :
    massgebend none = .altbestandZuerst ∧ massgebend (some .neubestandZuerst) = .neubestandZuerst := by
  decide

/-- Teil 4: Der gleitende Durchschnittspreis, wenn nur Neubestand im Wallet läge (3 000 und 20 000
    Euro für je 500 Milli-Bitcoin; verkauft werden 500). -/
theorem lena_durchschnitt :
    verkauf (kauf (kauf { menge := 0, kosten := 0 } 500 300000) 500 2000000) 500
      = some (1150000, { menge := 500, kosten := 1150000 }) := by decide

/-- Teil 5: Ohne Angaben setzt die Börse die Hälfte des Erlöses an (20 000 Euro): Abzug 5 500 Euro,
    keine Abgeltung. Mit Angaben (Mai 2022, 20 000 Euro) derselbe Abzug, diesmal abgeltend. Bei
    Altbestand (Jänner 2020, 3 000 Euro) wird nach diesem Modell nichts einbehalten. -/
theorem lena_ohne_angaben :
    kestAbzug {} 4000000 = some 550000 ∧ (ansatz {} 4000000).abgeltung = false ∧
      kestAbzug { zeitpunkt := some (2022, 5), kosten := some 2000000 } 4000000 = some 550000 ∧
      (ansatz { zeitpunkt := some (2022, 5), kosten := some 2000000 } 4000000).abgeltung = true ∧
      kestAbzug { zeitpunkt := some (2020, 1), kosten := some 300000 } 4000000 = none := by decide

/-- Teil 6: Die Börse ist ein inländischer Dienstleister, der Abzug ist 2026 Pflicht. -/
theorem lena_abzug_pflicht :
    inlaendisch .realisiert false true = true ∧ abzug true 2026 = .pflicht := by decide

/-- Teil 7: Mining (800 Euro) ist laufende Einkunft und zugleich Anschaffungskosten; der Airdrop
    (300 Euro) beim Erhalt keine Einkunft und beim Verkauf für 300 Euro voll steuerpflichtig. -/
theorem lena_mining_und_airdrop :
    erwerbEinkuenfte .transaktionsverarbeitung 80000 = 80000 ∧
      erwerbAnschaffungskosten .transaktionsverarbeitung 80000 = 80000 ∧
      erwerbEinkuenfte .airdrop 30000 = 0 ∧
      realisierung .veraeusserung 30000 (erwerbAnschaffungskosten .airdrop 30000) 0
        = .einkuenfte 30000 := by decide

/-- Teil 8: Ether gegen Solana: keine Realisierung, obwohl der Wert um 3 000 Euro gestiegen ist. -/
theorem lena_tausch :
    realisierung .tauschGegenKrypto 500000 200000 0 = .keineRealisierung := by decide

/-- Teil 9: Verlustausgleich: Ein Krypto-Verlust gegen Krypto-Gewinn ja, gegen Sparzinsen nein. -/
theorem lena_verlust :
    ausgleichbar .realisierung .realisierung = true ∧
      ausgleichbar .realisierung (.ertrag .geldeinlageKreditinstitut) = false := by decide

/-- Teil 10: 8 000 Euro Verlust neben 20 000 Euro Gewinn: 12 000 Euro bleiben steuerpflichtig.
    Kommt der Verlust erst nach dem Gewinn, gibt es statt des Ausgleichs die Gutschrift der bereits
    einbehaltenen 5 500 Euro, höchstens 27,5 % des Verlusts (2 200 Euro). -/
theorem lena_gutschrift :
    ausgleich 800000 2000000 = (1200000, 0) ∧ gutschrift 550000 800000 = 220000 := by decide

end AustrianLawLean.Faelle.Kryptowaehrungen
