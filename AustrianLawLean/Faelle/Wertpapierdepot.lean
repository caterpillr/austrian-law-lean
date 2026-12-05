import AustrianLawLean.EStG.Altbestand
import AustrianLawLean.EStG.Wertpapiere
import AustrianLawLean.EStG.Verlustausgleich
import AustrianLawLean.EStG.Wegzug
import AustrianLawLean.InvFG.Ausschuettungsgleich

/-!
# Fall 5.12: Mariannes Depot und der Stichtag 1. Jänner 2011

## Sachverhalt

Marianne hat bei einer inländischen Bank ein Depot. Am 10. März 2009 kaufte sie 100 Aktien der Alpha AG
für 2 000 Euro, am 15. Juni 2015 weitere 100 Aktien derselben Gesellschaft für 3 000 Euro. Am 1. September
2018 kaufte sie 50 Anteile des thesaurierenden Aktienfonds Beta für 5 000 Euro; der Fonds schüttet nichts
aus, bis Ende 2025 sind ausschüttungsgleiche Erträge von insgesamt 600 Euro angefallen (davon 400 Euro für
2025: 100 Euro nicht ausgeschüttete Zinsen und Dividenden und 500 Euro Saldo der Wertsteigerungen). 2022
startete sie einen ETF-Sparplan Gamma: je 10 Stück im Jänner, Juli und Dezember für 1 000, 800 und 1 200
Euro (Spesen je 5 Euro). Im Februar 2020 kaufte sie außerdem Aktien der Delta AG für 2 000 Euro. Im Jahr 2026
erhält sie 400 Euro Dividende von der Alpha AG und 150 Euro Zinsen vom Sparbuch. Am 20. November 2026
verkauft sie: 100 Alpha-Aktien für 5 000 Euro, 10 Gamma-Stück für 1 500 Euro, 20 Beta-Anteile für 2 800
Euro und die Delta-Aktien für 1 300 Euro (Verlust 700 Euro). Welche Einkünfte hat sie, wie viel
Kapitalertragsteuer bleibt nach dem Verlustausgleich der Bank, und was ändert sich, wenn sie Alpha-Aktien
aus dem neuen Bestand verkauft, ihr Depot zu einer anderen Bank überträgt oder ins Ausland zieht?

## Was der Fall zeigt

* **Der Stichtag entscheidet, nicht die Aktie:** Die Aktien von 2009 sind Altbestand (vor dem 1. Jänner
  2011 erworben) und werden heute steuerfrei veräußert, die von 2015 sind Neubestand; Fonds von 2018,
  ETF von 2022 und Delta von 2020 sind Neubestand (`marianne_stichtag`). Für Anleihen und Derivate gilt
  der spätere Stichtag 31. März 2012, für Krypto der 28. Februar 2021: dieselbe Rechenregel
  `nachStichtag` mit anderen Stichtagen (`marianne_gleiche_regel_wie_krypto`).
* **Welcher Teil von Alpha verkauft wird, ist Parameter, mit Voreinstellung FIFO:** Verkauf aus dem
  Altbestand bringt 0 Euro Einkünfte, Verkauf aus dem Neubestand 2 000 Euro und 550 Euro Steuer
  (`marianne_alpha_alt`, `marianne_alpha_neu`). Eine Reihenfolgeregel wie § 3 KryptowährungsVO steht in den
  §§ 27, 27a EStG nicht; die Richtlinie EStR 2000 Rz 6103e (keine Rechtsnorm) geht „grundsätzlich“ davon aus,
  dass die früher erworbenen Wertpapiere zuerst veräußert werden. Danach stammen Mariannes 100 verkaufte
  Alpha-Aktien aus dem Altbestand (`EStG/Wertpapiere`, `fifoAusAltbestand`), solange sie nichts anderes
  belegt.
* **Gleitender Durchschnittspreis:** Beim ETF-Sparplan sind es nach drei Käufen 1 000 Euro je 10 Stück;
  die Spesen zählen nicht (`marianne_etf`): Verkauf von 10 Stück für 1 500 Euro bringt 500 Euro Einkünfte.
* **Ausschüttungsgleiche Erträge:** 2025 sind es 400 Euro, bis Ende 2025 insgesamt 600 Euro. Sie erhöhen die
  Anschaffungskosten der 50 Anteile auf 5 600 Euro; verkauft Marianne 20 Anteile für 2 800 Euro, sind die
  Einkünfte 560 Euro statt 800 Euro (`marianne_fonds`).
* **Verlustausgleich durch die Bank:** Der Verlust von 700 Euro gleicht Dividende und Gewinne aus. Kommt der
  Verlust nach der Dividende und vor den Gewinnen, schreibt die Bank zuerst die Steuer auf die Dividende
  gut (110 Euro) und gleicht den Rest mit den späteren Gewinnen aus; 209 Euro Steuer bleiben, wie beim
  Jahresausgleich (760 Euro Saldo mal 27,5 %), `marianne_verlustausgleich`. Die Sparzinsen bleiben
  außen vor (`marianne_sparzinsen`).
* **Depotübertrag:** Mit Auftrag zur Mitteilung der Anschaffungskosten ist der Übertrag keine Veräußerung, ohne
  Auftrag sind die 20 restlichen Gamma-Stück bei 2 600 Euro Wert und 2 000 Euro Kosten eine Entnahme mit
  600 Euro Einkünften (`marianne_uebertrag`).
* **Wegzug:** Zieht Marianne nach Deutschland, sind die 30 restlichen Beta-Anteile (Wert 4 200 Euro, Kosten
  3 360 Euro) eine Veräußerung mit 840 Euro Einkünften, die Festsetzung kann auf Antrag unterbleiben; die
  Altbestandsaktien lösen nichts aus (`marianne_wegzug`). Einzelheiten: AP 88.
* **Ausländische Dividende:** Zahlt eine ausländische Gesellschaft 1 000 Euro Dividende und behält 15 %
  Quellensteuer ein, bleibt bei einer Höchstanrechnung von 150 Euro (Parameter, nicht im EStG) ein Rest von
  125 Euro österreichischer Steuer (`marianne_ausland`).
* **Keine neue Behaltefrist:** Im RIS ist zu den §§ 27, 27a, 124b EStG zum 1. Jänner 2027 und 2028 keine
  Behaltefrist für Wertpapiere kundgemacht (Stand 5. Dezember 2026); der Fall rechnet nach geltendem Recht.

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
EStG 1988 § 27 (`NOR40278425`), § 27a (`NOR40263362`), § 93 (`NOR40254915`), § 97 (`NOR40254919`), § 124b
Z 185 (`NOR40280839`), § 30 in der Fassung vom 31. Dezember 2011 (`NOR40124303`); InvFG 2011 § 186
(`NOR40263477`).

## Nicht modelliert

* Ob Mariannes Beteiligung an der Alpha AG am 31. März 2012 eine wesentliche im Sinn von § 31 alt war (angenommen:
  nein), Stückzinsen, Kapitalmaßnahmen, Nachweis ausschüttungsgleicher Erträge, Meldung durch einen
  steuerlichen Vertreter, die Bewertung des gemeinen Werts (jeweils als Eingabe).
* Steuerabgeltung (§ 97), Regelbesteuerungsoption (siehe `Kapitalertraege.optionLohnt`), die
  Verlustausgleichsoption bei mehreren Banken, Einkommensteuererklärung; das Doppelbesteuerungsabkommen
  und die Anrechnung im Einzelnen.
* Mehrere Alpha-Käufe im Neubestand (der Durchschnittspreis ist in `EStG/Wertpapiere` modelliert, der Fall
  verwendet ihn nur beim ETF).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Wertpapierdepot

open EStG Altbestand Wertpapiere Verlustausgleich Grundlagen

/-- Teil 1: Der Stichtag trennt Alpha (2009 alt, 2015 neu); Fonds 2018, Delta 2020 und ETF 2022 sind
    Neubestand. Veräußerungstag ist der 20. November 2026. -/
theorem marianne_stichtag :
    behandlung .koerperschaftsanteil ⟨2009, 3, 10⟩ ⟨2026, 11, 20⟩ false = .steuerfreiAltbestand ∧
    behandlung .koerperschaftsanteil ⟨2015, 6, 15⟩ ⟨2026, 11, 20⟩ false = .kapitalvermoegen ∧
    behandlung .fondsanteil ⟨2018, 9, 1⟩ ⟨2026, 11, 20⟩ false = .kapitalvermoegen ∧
    behandlung .fondsanteil ⟨2022, 1, 15⟩ ⟨2026, 11, 20⟩ false = .kapitalvermoegen ∧
    behandlung .koerperschaftsanteil ⟨2020, 2, 10⟩ ⟨2026, 11, 20⟩ false = .kapitalvermoegen := by
  decide

/-- Teil 2: Dieselbe Regel `nachStichtag` für Aktien und Krypto, mit anderen Stichtagen: Eine Aktie vom März
    2009 ist alt, Bitcoin vom Jänner 2020 ebenso, Bitcoin vom Mai 2022 nicht. -/
theorem marianne_gleiche_regel_wie_krypto :
    nachStichtag stichtagAnteile ⟨2009, 3, 10⟩ = false ∧
    nachStichtag stichtagKrypto ⟨2020, 1, 15⟩ = false ∧
    nachStichtag stichtagKrypto ⟨2022, 5, 1⟩ = true ∧
    Krypto.altbestand 2020 1 = true ∧ Krypto.altbestand 2022 5 = false := by decide

/-- Teil 3: Alpha aus dem Altbestand verkauft (Erlös 5 000 Euro, Kosten 2 000 Euro): null. -/
theorem marianne_alpha_alt :
    einkuenfteNachRegime
      (behandlung .koerperschaftsanteil ⟨2009, 3, 10⟩ ⟨2026, 11, 20⟩ false) 500000 200000 = some 0 := by
  decide

/-- Teil 4: Alpha aus dem Neubestand verkauft (Kosten 3 000 Euro): 2 000 Euro Einkünfte, 550 Euro Steuer. -/
theorem marianne_alpha_neu :
    einkuenfteNachRegime
      (behandlung .koerperschaftsanteil ⟨2015, 6, 15⟩ ⟨2026, 11, 20⟩ false) 500000 300000 = some 200000 ∧
    (einkuenfteNachRegime .kapitalvermoegen 500000 300000).bind (steuerBesonders (.besonderer 275))
      = some 55000 := by decide

/-- Teil 5: ETF-Sparplan: 3 Käufe zu je 10 Stück (Spesen von 5 Euro bleiben außer Ansatz), Verkauf
    von 10 Stück für 1 500 Euro: Anschaffungskosten 1 000 Euro, Einkünfte 500 Euro. -/
theorem marianne_etf :
    verkauf (kauf (kauf (kauf ⟨0, 0⟩ 10 (ansatzKosten 100000 500 false)) 10 (ansatzKosten 80000 500 false))
      10 (ansatzKosten 120000 500 false)) 10 = some (100000, ⟨20, 200000⟩) ∧
    einkuenfte 150000 100000 500 false = 50000 := by decide

/-- Teil 6: Fonds Beta: ausschüttungsgleiche Erträge 2025 (400 Euro), insgesamt 600 Euro, neue
    Anschaffungskosten 5 600 Euro. Verkauf von 20 Anteilen (2/5) für 2 800 Euro: 560 Euro Einkünfte, ohne
    Erhöhung wären es 800 Euro. -/
theorem marianne_fonds :
    InvFG.Ausschuettungsgleich.ausschuettungsgleich 10000 50000 false = 40000 ∧
    InvFG.Ausschuettungsgleich.anschaffungskostenNach 500000 60000 0 = 560000 ∧
    InvFG.Ausschuettungsgleich.veraeusserungEinkuenfte 280000 (560000 * 20 / 50) = 56000 ∧
    InvFG.Ausschuettungsgleich.veraeusserungEinkuenfte 280000 (500000 * 20 / 50) = 80000 := by decide

/-- Teil 7: Verlustausgleich der Bank, Reihenfolge Dividende (400 Euro), Delta (minus 700 Euro), ETF
    (plus 500 Euro), Fonds (plus 560 Euro): 110 Euro Gutschrift, 209 Euro bleiben. Derselbe Betrag wie
    der Jahresausgleich des Gesetzes (146 000 Cent Gewinne, 70 000 Cent Verlust). -/
theorem marianne_verlustausgleich :
    lauf [40000, -70000, 50000, 56000] = { verlustOffen := 0, kest := 20900, gutschrift := 11000 } ∧
    steuerJahr 70000 146000 = 20900 := by decide

/-- Teil 8: Sparzinsen werden nicht mit dem Verlust ausgeglichen, Dividenden schon. -/
theorem marianne_sparzinsen :
    ausgleichbar (.ertrag .geldeinlageKreditinstitut) = false ∧ ausgleichbar (.ertrag .dividende) = true := by
  decide

/-- Teil 9: Depotübertrag der restlichen 20 Gamma-Stück (Wert 2 600 Euro, Kosten 2 000 Euro): mit
    Auftrag nichts, ohne Auftrag 600 Euro. -/
theorem marianne_uebertrag :
    Wegzug.einkuenfte (.inlandZuInland true) 260000 200000 = 0 ∧
    Wegzug.einkuenfte (.inlandZuInland false) 260000 200000 = 60000 := by decide

/-- Teil 10: Wegzug nach Deutschland: Beta-Anteile (30 Stück, Kosten 5 600 Euro mal 3/5 = 3 360 Euro, Wert
    4 200 Euro): 840 Euro Einkünfte, Festsetzung auf Antrag nicht; Altbestand ohne Einkünfte. -/
theorem marianne_wegzug :
    Wegzug.einkuenfteBeiBehandlung .kapitalvermoegen (.wegzug true) 420000 (560000 * 30 / 50) = some 84000 ∧
    Wegzug.nichtFestgesetzt (.wegzug true) true = true ∧
    Wegzug.einkuenfteBeiBehandlung .steuerfreiAltbestand (.wegzug true) 500000 200000 = some 0 := by decide

/-- Teil 11: Ausländische Dividende von 1 000 Euro, 150 Euro Quellensteuer, Höchstanrechnung 150 Euro
    (Parameter): Rest 125 Euro. -/
theorem marianne_ausland :
    restsSteuerAuslandsdividende 100000 15000 15000 = 12500 := by decide

end AustrianLawLean.Faelle.Wertpapierdepot
