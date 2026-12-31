import AustrianLawLean.BAO.Schenkungsmeldung
import AustrianLawLean.FinStrG.Schenkungsmeldung
import AustrianLawLean.EStG.Unentgeltlich
import AustrianLawLean.GrEStG.Steuer

/-!
# Fall 1.10: Hertas Schenkungen, die nicht gemeldete Anzeige und das spätere Erbe

## Sachverhalt

Herta (Wohnsitz in Wien) hat seit Jahren Geld an Menschen verschenkt, die ihr nahestehen. Ihrer
Tochter **Lena** schenkte sie am 10. Februar 2026 **40 000 Euro** Bargeld und am 20. Oktober 2026
nochmals **30 000 Euro**. Dem Nachbarn **Nikolaus** (nicht verwandt) schenkte sie am 10. März 2024
**12 000 Euro** und am 1. Juni 2026 **5 000 Euro**. Gemeldet hat sie nichts; sie wusste, dass es eine
Meldepflicht gibt, und hat sie ignoriert. Heute ist der 5. Dezember 2026.

Herta besitzt außerdem ein Haus in Graz (Grundstückswert **400 000 Euro**, 1995 gekauft). Sie überlegt,
es Lena zu schenken oder sie erben zu lassen. Wird es nach ihrem Tod geerbt und verkauft die Tochter es
später um **500 000 Euro**: Was kostet das an Grunderwerbsteuer, wie wird der Verkauf besteuert, und
muss auch die Erbschaft gemeldet werden?

## Was der Fall zeigt

Eine Schenkung berührt das Abgabenverfahren (BAO), das Finanzstrafrecht (FinStrG) und, wenn es ums
Haus geht, Grunderwerbsteuer und Einkommensteuer.

* **Lena: noch Zeit.** Die ersten 40 000 Euro waren befreit; mit den zweiten 30 000 Euro binnen eines
  Jahres sind es 70 000 Euro (Grenze 50 000 Euro zwischen Angehörigen, § 121a Abs 2 lit a BAO), die
  Anzeigefrist beginnt mit dem zweiten Erwerb am 20. Oktober 2026 und endet am 20. Jänner 2027, also
  nach dem heutigen Tag (`lena_anzeigepflichtig`).
* **Nikolaus: schon zu spät.** Die ersten 12 000 Euro waren befreit (Grenze 15 000 Euro für andere
  Personen); mit den 5 000 Euro vom 1. Juni 2026 sind es 17 000 Euro binnen fünf Jahren: anzeigepflichtig,
  Frist bis 1. September 2026, vorbei (`nikolaus_anzeigepflichtig`). Hätte Herta die Summe an eine
  Angehörige geschenkt, wäre nichts zu melden gewesen, denn dort zählt nur ein Jahr und es gilt die
  höhere Grenze.
* **Finanzordnungswidrigkeit.** Die vorsätzliche Unterlassung gegenüber Nikolaus ist eine
  Finanzordnungswidrigkeit (§ 49a Abs 1 FinStrG): Geldstrafe bis 10 % des Werts, im Modell bis 1 700
  Euro, wenn man die gesamten 17 000 Euro als „nicht angezeigten Vorgang“ rechnet, bis 500 Euro, wenn nur
  die 5 000 Euro zählen (welche Lesart gilt, ist offen). Eine Selbstanzeige ist bis 1. September 2027 nicht
  durch § 49a Abs 2 ausgeschlossen, danach schon (`nikolaus_strafe`). Bei Lena ist die Frist noch offen:
  keine Tat (`lena_noch_keine_strafe`).
* **Erbe: keine Meldung, aber Grunderwerbsteuer.** Die Meldung nach § 121a BAO gilt nur für
  Schenkungen und Zweckzuwendungen unter Lebenden und nicht für Grundstücke; ein Haus, ob geschenkt oder
  geerbt, ist nicht anzuzeigen (`haus_und_erbe_nicht_zu_melden`). Beim Erbanfall gilt der Erwerb als
  unentgeltlich (§ 7 Abs 1 Z 1 lit b GrEStG): Stufentarif vom Grundstückswert, 4 250 Euro
  (`erbe_grunderwerbsteuer`).
* **Verkauf des Erben.** Verkauft Lena das Haus, wird auf den Anschaffungszeitpunkt der Mutter
  abgestellt (§ 30 Abs 1 EStG, VwGH Ra 2022/13/0086): Angenommen, 1995 war es am 31. März 2012 nicht mehr
  steuerverfangen, gilt der pauschale Ansatz der Anschaffungskosten mit 80 % des Erlöses (bei Verkauf ab 2027; bis 2026 sind es 86 %); bei 500 000
  Euro sind das Einkünfte von 100 000 Euro und 30 000 Euro Immobilienertragsteuer (`lena_verkauft`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: BAO § 121a
(`NOR40217477`; ab 2028 künftige Fassung `NOR40274641`), BAO § 25 (`NOR40112945`); FinStrG § 49a
(`NOR40123234`); EStG § 6 (`NOR40254928`), § 30 (`NOR40279891`); GrEStG § 1 (`NOR40269926`), § 7
(`NOR40273538`).

## Nicht modelliert

* Der Schenkungsbegriff (ABGB), der gemeine Wert, Zusammenrechnung ab dem ersten Erwerb statt rückwärts
  vom letzten (siehe `BAO/Schenkungsmeldung`), die Befreiungen der lit c und d.
* Strafbemessung im Rahmen (Mindeststrafe, § 23 FinStrG), Verjährung, wer außer Herta Täter ist (Lena und
  Nikolaus als Erwerber sind selbst anzeigepflichtig, Abs 3), Verband.
* Die Grunderwerbsteuer-Befreiungen (etwa § 3 Abs 1 Z 7 GrEStG, Ehegatte und Hauptwohnsitz), die Höhe der
  Anschaffungskosten des Erben bei der Ermittlung nach § 30 Abs 3, Hauptwohnsitzbefreiung für Lena,
  Grundbuchgebühren (`GGG/Eintragungsgebuehr`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.10: § 121a BAO, § 49a FinStrG, § 30 EStG, § 7 GrEStG | `lena_anzeigepflichtig`, `nikolaus_anzeigepflichtig`, `nikolaus_strafe`, `haus_und_erbe_nicht_zu_melden`, `lena_verkauft`

namespace AustrianLawLean.Faelle.HertasSchenkungen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Schenkungsmeldung
open AustrianLawLean.EStG

/-- Die Schenkung an Lena vom Februar 2026 (40 000 Euro). -/
def lena1 : Erwerb :=
  { vorgang := .schenkungUnterLebenden, gegenstand := .bargeldForderungenAnteile, wertCent := 4000000,
    beziehung := .verwandtGerade, inlandsbezug := true, erwerbstag := ⟨2026, 2, 10⟩ }

/-- Die Schenkung an Lena vom Oktober 2026 (30 000 Euro) mit dem Vorerwerb vom Februar. -/
def lena2 : Erwerb :=
  { lena1 with wertCent := 3000000, erwerbstag := ⟨2026, 10, 20⟩, vorerwerbe := [⟨⟨2026, 2, 10⟩, 4000000⟩] }

/-- Die erste Schenkung an Nikolaus (12 000 Euro, 10. 3. 2024). -/
def nikolaus1 : Erwerb :=
  { lena1 with beziehung := .sonstige, wertCent := 1200000, erwerbstag := ⟨2024, 3, 10⟩ }

/-- Die zweite Schenkung an Nikolaus (5 000 Euro, 1. 6. 2026) mit dem Vorerwerb von 2024. -/
def nikolaus2 : Erwerb :=
  { nikolaus1 with wertCent := 500000, erwerbstag := ⟨2026, 6, 1⟩,
                   vorerwerbe := [⟨⟨2024, 3, 10⟩, 1200000⟩] }

/-- Teil 1: Lena. 40 000 Euro für sich befreit; mit den 30 000 Euro 70 000 Euro, anzeigepflichtig; die
    Frist läuft ab dem zweiten Erwerb und endet am 20. 1. 2027, nach dem heutigen 5. 12. 2026. -/
theorem lena_anzeigepflichtig :
    beurteile lena1 = .befreit .angehoerigeGrenze ∧ beurteile lena2 = .anzeigepflichtig ∧
    zusammengerechnet lena2 = 7000000 ∧ fristBeginn lena2 = some ⟨2026, 10, 20⟩ ∧
    fristEndeTag {} ⟨2026, 10, 20⟩ = tagNr 2027 1 20 ∧
    rechtzeitig {} ⟨2026, 10, 20⟩ (tagNr 2026 12 5) = true := by
  decide

/-- Teil 2: Nikolaus. 12 000 Euro für sich befreit; mit den 5 000 Euro 17 000 Euro in fünf Jahren:
    anzeigepflichtig; Frist bis 1. 9. 2026 (ein Dienstag), am 5. 12. 2026 vorbei. Dieselben Beträge an eine
    Angehörige wären befreit gewesen, weil dort nur ein Jahr zurückgerechnet wird: Der Vorerwerb von 2024
    zählt nicht mit. -/
theorem nikolaus_anzeigepflichtig :
    beurteile nikolaus1 = .befreit .andereGrenze ∧ beurteile nikolaus2 = .anzeigepflichtig ∧
    zusammengerechnet nikolaus2 = 1700000 ∧ fristBeginn nikolaus2 = some ⟨2026, 6, 1⟩ ∧
    fristEndeTag {} ⟨2026, 6, 1⟩ = tagNr 2026 9 1 ∧
    rechtzeitig {} ⟨2026, 6, 1⟩ (tagNr 2026 12 5) = false ∧
    beurteile { nikolaus2 with beziehung := .verwandtGerade } = .befreit .angehoerigeGrenze := by
  decide

open AustrianLawLean.FinStrG.Schenkungsmeldung (Sachverhalt Beurteilung selbstanzeige Selbstanzeige) in
/-- Teil 3: Strafe. Bei Nikolaus ist die Frist abgelaufen, Herta handelte vorsätzlich: Finanzordnungswidrigkeit,
    Höchststrafe 1 700 Euro (Rechnung über 17 000 Euro) oder 500 Euro (nur die zweite Schenkung); die
    Selbstanzeige ist bis 1. 9. 2027 nicht durch § 49a Abs 2 ausgeschlossen, ab 2. 9. 2027 schon. Bei Lena
    läuft die Frist noch. -/
theorem nikolaus_strafe :
    let s : Sachverhalt :=
      { ergebnis := beurteile nikolaus2, schuld := .vorsatz, fristEnde := tagNr 2026 9 1, angezeigtAm := none,
        heute := tagNr 2026 12 5, nichtAngezeigtCent := 1700000 }
    FinStrG.Schenkungsmeldung.beurteile s = .finanzordnungswidrigkeit 170000 ∧
    FinStrG.Schenkungsmeldung.beurteile { s with nichtAngezeigtCent := 500000 } = .finanzordnungswidrigkeit 50000 ∧
    selbstanzeige s.fristEnde (tagNr 2027 9 1) = .nichtDurchAbs2Ausgeschlossen ∧
    selbstanzeige s.fristEnde (tagNr 2027 9 2) = .ausgeschlossen := by
  decide

open AustrianLawLean.FinStrG.Schenkungsmeldung (Sachverhalt Beurteilung selbstanzeige Selbstanzeige) in
/-- Bei Lena: Die Frist läuft noch, keine Finanzordnungswidrigkeit. -/
theorem lena_noch_keine_strafe :
    FinStrG.Schenkungsmeldung.beurteile
      { ergebnis := beurteile lena2, schuld := .vorsatz, fristEnde := tagNr 2027 1 20, angezeigtAm := none,
        heute := tagNr 2026 12 5, nichtAngezeigtCent := 7000000 } = .keinTatbestand .fristNochOffen := by
  decide

/-- Teil 4: Haus und Erbe. Weder die Schenkung des Hauses noch ein Erbanfall noch ein geerbter Bargeldbetrag
    (hier angenommen: 80 000 Euro) sind nach § 121a BAO anzuzeigen (Grundstück, Erwerb von Todes wegen); der Beispielerwerb
    unter Lebenden von Bargeld wäre es. -/
theorem haus_und_erbe_nicht_zu_melden :
    beurteile { lena1 with gegenstand := .grundstueck, wertCent := 40000000 }
      = .nichtErfasst .gegenstandNichtErfasst ∧
    beurteile { lena1 with vorgang := .erwerbVonTodesWegen, wertCent := 8000000 }
      = .nichtErfasst .keinVorgangUnterLebenden ∧
    beurteile { lena1 with wertCent := 8000000 } = .anzeigepflichtig := by
  decide

/-- Teil 5: Grunderwerbsteuer. Der Erbanfall gilt als unentgeltlich (§ 7 Abs 1 Z 1 lit b GrEStG),
    Stufentarif vom Grundstückswert 400 000 Euro: 4 250 Euro; die Schenkung zu Lebzeiten kostete bei Lena
    dasselbe, weil sie im begünstigten Personenkreis ist. -/
theorem erbe_grunderwerbsteuer :
    let e : GrEStG.Steuer.Erwerb :=
      { gegenleistung := 0, grundstueckswert := 40000000, verhaeltnis := .geradeLinie }
    GrEStG.Steuer.einstufung e = .unentgeltlich ∧ GrEStG.Steuer.steuer e ⟨2026, 2, 10⟩ = some 425000 := by
  decide

/-- Teil 6: Verkauf durch Lena. Der Erbe wird wie die Mutter behandelt (Anschaffung 1995, Annahme: am
    31. 3. 2012 nicht steuerverfangen): pauschal. Erlös 500 000 Euro, Einkünfte 100 000 Euro, Steuer
    30 000 Euro. Hätte Herta 2010 gekauft, würde Lena nach § 30 Abs 3 ermittelt. -/
theorem lena_verkauft :
    let a : Unentgeltlich.Anschaffung :=
      .unentgeltlich (Unentgeltlich.monatNr 2027 3) (.entgeltlich (Unentgeltlich.monatNr 1995 6))
    let v : Immobilienertragsteuer.Veraeusserung :=
      { privat := true, verkaufNach2026 := true, erloes := 50000000, anschaffungskosten := 0,
        hauptwohnsitz := ⟨false, false, 0, 0, false⟩,
        ermittlung := Unentgeltlich.ermittlung Unentgeltlich.beispielStichtag false a }
    v.ermittlung = .altPauschal ∧
    Immobilienertragsteuer.beurteile v = .steuerpflichtig 10000000 3000000 := by
  decide

end AustrianLawLean.Faelle.HertasSchenkungen
