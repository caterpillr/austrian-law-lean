import AustrianLawLean.AlkStG.Steuer
import AustrianLawLean.BierStG.SchaumweinWein
import AustrianLawLean.BierStG.Steuer
import AustrianLawLean.BierStG.Zwischenerzeugnisse
import AustrianLawLean.SchaumwStG.Aufhebung
import AustrianLawLean.TabMG.Handelsspanne
import AustrianLawLean.TabStG.Steuer

/-!
# Fall: Der Samstagseinkauf mit Tabak, Bier, Schnaps und Wein

## Sachverhalt

Lena kauft am Samstag, dem 12. Dezember 2026, in einer Trafik (Tabakfachgeschäft) in Linz eine Packung Zigaretten zu 20 Stück (Tabakstrang 8 cm, Kleinverkaufspreis
8,50 Euro, fiktiver Preis). Im Supermarkt nimmt sie einen Kasten Bier mit (20 Flaschen zu 0,5 l, Stammwürze 12 Grad Plato; die Brauerei ist eine kleine unabhängige
Brauerei mit 10 000 hl Jahreserzeugung, fiktive Zahlen), eine Flasche Wodka (0,7 l, 40 % vol), eine Flasche Sekt (0,75 l, 11 % vol, Überdruck 3 bar), eine Flasche
Stillwein (0,75 l, 12 % vol) und eine Flasche aufgespriteten Likörwein (0,75 l, 17 % vol, mit zugesetztem Alkohol). Am 10. Februar 2027 kauft sie dasselbe noch einmal.

Maßgeblich für die Höhe der Steuer ist jeweils der Zeitpunkt der Steuerentstehung (bei Zigaretten, Bier und Alkohol die Wegbringung der Ware aus dem
Steuerlager, bei Sekt und Wein gibt es keine Steuer), nicht der Kauf im Geschäft; der Fall unterstellt, dass die Steuer im Monat des Kaufs entstanden ist.

Wie viel Verbrauchsteuer steckt in jedem Stück? Was ändert sich im Jahr 2027? Wie viel bleibt dem Trafikanten? Und gilt für Sekt und Wein noch das
Schaumweinsteuergesetz?

## Was der Fall zeigt

Der Fall führt durch mehrere Module: Tabaksteuer (`TabStG.Steuer`), Handelsspanne (`TabMG.Handelsspanne`), Biersteuer (`BierStG.Steuer`), Alkoholsteuer
(`AlkStG.Steuer`), Schaumwein, Wein und Zwischenerzeugnisse (`BierStG.SchaumweinWein`, `BierStG.Zwischenerzeugnisse`) und die Überleitung vom Schaumweinsteuergesetz
(`SchaumwStG.Aufhebung`).

* **Die Zigaretten (`zigaretten`):** Tabaksteuer im Dezember 2026 4,43 Euro (32 Prozent des Kleinverkaufspreises plus 85,50 Euro je 1 000 Stück), im Februar 2027
  4,47 Euro (87,50 Euro je 1 000 Stück). Die Umsatzsteuer im Preis ist ein Sechstel des Bruttopreises, 1,42 Euro.
* **Der Trafikant (`trafikant`):** Die Handelsspanne nach § 38 TabMG bei diesem Preis liegt über der Mindestspanne von 0,0369 Euro je Stück: 0,0703 Euro je Stück,
  1,41 Euro je Packung. Von 8,50 Euro bleiben nach Tabaksteuer, Umsatzsteuer und Spanne 1,24 Euro für Hersteller und Großhandel.
* **Das Bier (`bier`):** 2,40 Euro Biersteuer je Kasten (0,1 hl, 12 Grad Plato, 2 Euro je hl und Grad); die Brauerei bekommt auf Antrag 0,96 Euro je Kasten erstattet
  (60 vH, Gesamtjahreserzeugung unter 12 500 hl), ihre Steuer beträgt 1,44 Euro. Das ändert sich 2027 nicht.
* **Der Wodka (`wodka`):** 3,36 Euro Alkoholsteuer im Dezember 2026 (0,28 l reiner Alkohol mal 12 Euro je Liter), 4,37 Euro im Februar 2027 (15,60 Euro je Liter).
* **Sekt und Stillwein (`sekt_stillwein`):** Schaumweinsteuer und Weinsteuer sind 0 Euro (§ 48 BierStG 2022); der Sekt ist Schaumwein, der Stillwein Wein.
* **Der Likörwein (`likoerwein`):** Mit zugesetztem Alkohol ist er mit 17 % vol nach der Lesart des Modells (Obergrenze 10 % vol in § 47 Abs 4 Z 2 auch für die
  Positionen 2204 und 2205, `BierStG.SchaumweinWein` Lesart 1) ein Zwischenerzeugnis: 80 Euro je Hektoliter, 60 Cent für die Flasche. Ohne Zusatz und
  ohne Anreicherung wäre er Wein mit 0 Euro Steuer.
* **Das Gesetz (`schaumweinsteuergesetz`):** Für den Sekt und den Wein gilt nicht mehr das Schaumweinsteuergesetz 1995, sondern seit 1. Jänner 2022 das
  Biersteuergesetz 2022 (Teil 2 und 3); § 48k SchaumwStG 1995 setzt es mit Ablauf des 31. Dezember 2021 außer Kraft (Altfälle ausgenommen). Die Sätze sind gleich.
* **Die Summe (`summe`):** Verbrauchsteuern (ohne Umsatzsteuer) im Dezember 2026: 4,43 + 2,40 + 3,36 + 0 + 0 + 0,60 = 10,79 Euro; im Februar 2027
  4,47 + 2,40 + 4,37 + 0,60 = 11,84 Euro (1,05 Euro mehr, davon 0,04 Euro Tabak und 1,01 Euro Wodka). Der Kastenpreis des Biers und die Preise von Wodka, Sekt und Wein sind nicht
  Teil des Falls.

## Verwendete Normen

RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: TabStG 2022 § 4 (`NOR40273490`, bis 31. Jänner 2027) und § 5
(`NOR40273472`); TabMG 1996 § 38 (`NOR40273446`); UStG 1994 § 10 (`NOR40278068`); BierStG 2022 § 3 (`NOR40240562`), § 45 (`NOR40240590`), § 47 (`NOR40240600`) und
§ 48 (`NOR40240601`); AlkStG 2022 § 2 (`NOR40240781`, bis 31. Dezember 2026, und `NOR40279856`, ab 1. Jänner 2027); SchaumwStG 1995 § 48k (`NOR40240464`).

## Nicht modelliert

* Alle Preisbestandteile außer den Verbrauchsteuern (Marge, Vertrieb); die Umsatzsteuer ist nur für die Zigaretten gerechnet. Die Preise sind erfunden, die Zahlen
  zeigen die Steuer, nicht die Preise im Handel. Der Kastenpreis des Biers, der Preis von Wodka, Sekt und Wein sind nicht angesetzt.
* Rabatte und Aktionen bei Tabakwaren (das Verbot des § 5 TabStG), Pfand, die Rundung der Umsatzsteuer im Kassenbon. Die Tabaksteuer rundet das Modell
  kaufmännisch auf ganze Cent (§ 204 BAO als Annahme).
* Der Zeitpunkt der Steuerentstehung: Der Fall setzt ihn mit dem Monat des Kaufs gleich; tatsächlich entsteht die Steuer bei der Wegbringung aus dem Steuerlager
  (TabStG, BierStG, AlkStG), also vor dem Kauf im Handel, und Ware aus dem Lager des Handels wurde unter Umständen schon 2026 versteuert.
* Der Durchschnittspreis für Zigaretten ab 1. Februar 2027 (die Kundmachung ist noch nicht ergangen): das Modell rechnet mit 0,3126 Euro weiter; er wirkt hier
  nicht, weil die Mindeststeuer bei diesem Preis nicht greift.
* Der Weg der Waren vom Hersteller zum Handel (Steuerlager, Steueraussetzung) und wer Steuerschuldner ist (für Tabak siehe `TabStG.Steuerschuld`, für Alkohol
  `AlkStG.Steuerschuld`, für Bier `BierStG.Steuerschuld`); Lena schuldet nichts, sie zahlt die weitergegebene Steuer im Preis.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Genussmittelkauf

/-- Die Umsatzsteuer, die in einem Bruttopreis von `brutto` Cent steckt: 20 vH des Nettopreises sind ein Sechstel des Bruttopreises, kaufmännisch gerundet. -/
def ustAusBruttoCent (brutto : Nat) : Nat := (brutto + 3) / 6

open TabStG.Steuer in
/-- Lenas Packung Zigaretten: Kleinverkaufspreis 8,50 Euro (fiktiv), 20 Stück, Durchschnittspreis 0,3126 Euro, Tabakstrang 80 mm; Tabaksteuer je Packung in Cent
    für den Monat `k`. -/
def zigarettenSteuerCent (k : Nat) : Option Nat := (zigaretteU k (kvpAusPackung20 850) 3126 80 20).map inCent

open TabStG.Steuer in
/-- Die Zigaretten: Tabaksteuer 4,43 Euro im Dezember 2026 und bis Jänner 2027, 4,47 Euro ab Februar 2027; Umsatzsteuer im Preis 1,42 Euro; die Mindeststeuer greift nicht. -/
theorem zigaretten :
    zigarettenSteuerCent (monat 2026 12) = some 443 ∧ zigarettenSteuerCent (monat 2027 2) = some 447 ∧
    ustAusBruttoCent 850 = 142 ∧
    zigaretteJe1000 (monat 2026 12) (kvpAusPackung20 850) 3126 = some (belastungJe1000 320 8550 (kvpAusPackung20 850)) := by
  decide

open TabStG.Steuer in
/-- Der Trafikant: Spanne 0,0703 Euro je Stück (703 133 `u`), je Packung 141 Cent, über der Mindestspanne von 369 000 `u`. Rest für Hersteller und Großhandel:
    850 − 443 − 142 − 141 = 124 Cent. -/
theorem trafikant :
    TabMG.Handelsspanne.spanneU .tabakfachgeschaeft (monat 2026 12) 4250000 2215000 = some 703133 ∧
    inCent (703133 * 20) = 141 ∧
    (369000 : Int) ≤ 703133 ∧
    850 - 443 - 142 - 141 = 124 := by
  decide

open BierStG.Steuer in
/-- Das Bier: 2,40 Euro Biersteuer je Kasten, 0,96 Euro Erstattung, 1,44 Euro ermäßigte Steuer der kleinen Brauerei. -/
theorem bier :
    inCent (steuerHc 100 10 12) = 240 ∧ inCent (erstattungHc kleineBrauerei true false 10 12) = 96 ∧
    inCent (ermaessigtHc kleineBrauerei true false 10 12) = 144 := by
  decide

open AlkStG.Steuer in
/-- Der Wodka: 3,36 Euro Alkoholsteuer im Dezember 2026, 4,37 Euro im Februar 2027 (genau 4,368 Euro). -/
theorem wodka :
    inCent (steuerU 2026 .regel 700 400) = 336 ∧ inCent (steuerU 2027 .regel 700 400) = 437 := by
  decide

open BierStG.SchaumweinWein in
/-- Sekt (Schaumwein) und Stillwein (Wein): 0 Euro. -/
theorem sekt_stillwein :
    klasse sekt = .schaumwein ∧ klasse stillwein = .wein ∧
    inCent (steuerMilliCent (klasse sekt) 750) = 0 ∧ inCent (steuerMilliCent (klasse stillwein) 750) = 0 := by
  decide

open BierStG.SchaumweinWein in
/-- Der aufgespritete Likörwein (17 % vol, Alkoholzusatz): Zwischenerzeugnis, 60 Cent je Flasche zu 0,75 l; ohne Zusatz und ohne Anreicherung Wein mit 0 Euro. -/
theorem likoerwein :
    klasse { dessertwein with nurGaerung := false } = .zwischenerzeugnis ∧
    inCent (steuerMilliCent (klasse { dessertwein with nurGaerung := false }) 750) = 60 ∧
    klasse dessertwein = .wein := by
  decide

open SchaumwStG.Aufhebung in
/-- Das Gesetz: Am 12. Dezember 2026 und am 10. Februar 2027 gilt das Biersteuergesetz 2022; das Schaumweinsteuergesetz 1995 nur bis 31. Dezember 2021. -/
theorem schaumweinsteuergesetz :
    gesetz 20261212 = .bierStG2022 ∧ gesetz 20270210 = .bierStG2022 ∧ gesetz 20211231 = .schaumwStG1995 := by
  decide

open BierStG.Steuer AlkStG.Steuer in
/-- Die Summe der Verbrauchsteuern ohne Umsatzsteuer: im Dezember 2026 4,43 + 2,40 + 3,36 + 0 + 0 + 0,60 = 10,79 Euro, im Februar 2027 4,47 + 2,40 + 4,37 + 0,60 = 11,84 Euro;
    die Differenz 1,05 Euro besteht aus 4 Cent Tabak und 1,01 Euro Wodka. -/
theorem summe :
    443 + BierStG.Steuer.inCent (steuerHc 100 10 12) + AlkStG.Steuer.inCent (steuerU 2026 .regel 700 400) + 0 + 0 + 60 = 1079 ∧
    447 + BierStG.Steuer.inCent (steuerHc 100 10 12) + AlkStG.Steuer.inCent (steuerU 2027 .regel 700 400) + 0 + 0 + 60 = 1184 ∧
    1184 - 1079 = 105 ∧ (447 - 443) + (437 - 336) = 105 := by
  decide

end AustrianLawLean.Faelle.Genussmittelkauf
