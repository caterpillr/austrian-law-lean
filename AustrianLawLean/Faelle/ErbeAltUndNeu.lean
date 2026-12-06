import AustrianLawLean.ErbStG.Altrecht
import AustrianLawLean.StiftEG.Fassungen
import AustrianLawLean.GGG.ErwerbVonTodesWegen
import AustrianLawLean.EStG.GeerbteWohnung

/-!
# Fall 1.14: Der Onkel, die Mutter und der Großvater: Erben und Stiften nach altem und neuem Recht

## Sachverhalt

Familie Moser (frei erfunden) aus Linz erbt und stiftet zu verschiedenen Zeiten:

1. **Onkel 2007:** Onkel Karl stirbt am 10. Mai 2007. Seine Nichte Anna erbt eine Wohnung (dreifacher
   Einheitswert 24 000 Euro), Bargeld und Bankguthaben von 60 000 Euro, Hausrat von 3 000 Euro und
   Wertpapiere von 150 000 Euro, die nach § 15 Abs 1 Z 17 ErbStG 1955 steuerfrei sind; abzugsfähig sind
   6 000 Euro Kosten. Wie hoch war die Erbschaftssteuer? Und wie wäre es gewesen, wenn Karl am 1. August 2008
   gestorben wäre? Karls Tochter Lisa macht ihren Pflichtteil von 100 000 Euro erst am 1. September 2008 geltend,
   obwohl Karl 2007 starb. Eine Variante: Anna wäre Karls Kind.
2. **Großvater und die Stiftung:** Großvater Josef widmet einer Privatstiftung 500 000 Euro in Geld am 1. März 2009;
   in einer Variante am 1. März 2026. Ein Grundstück von 800 000 Euro bringt er am 1. Mai 2010 ein, in einer
   Variante am 1. Mai 2013. Eine Urkunde wird nicht offengelegt, in einer Variante.
3. **Mutter 2023:** Annas Mutter Berta stirbt; Anna erbt das Haus (Wert 300 000 Euro, dreifacher
   Einheitswert 60 000 Euro) durch Einantwortung und wird am 10. März 2023 als Eigentümerin einverleibt. Was kostet die
   Eintragung? Und wenn Anna die Ermäßigung erst in der Vorstellung verlangt hätte, bei Eintragung 2021 oder 2023?
   Und wenn die Verlassenschaft das Haus noch vor der Einantwortung weiterübertragen hätte?
4. **Verkauf der geerbten Wohnung:** Anna zieht nach dem Erbfall in Bertas Wohnung ein, wohnt zwölf Monate dort
   (Bertas Besitzzeit: 20 Jahre) und verkauft am 1. Juni 2023. Bei Verkauf am 31. März 2012 wäre es ebenso gewesen.

Was kostet das alles, und wo ist das Recht klar, wo offen?

## Was der Fall zeigt

Vier neue Module wirken zusammen: `ErbStG/Altrecht`, `StiftEG/Fassungen`, `GGG/ErwerbVonTodesWegen`
und `EStG/GeerbteWohnung`. Beträge in Cent.

* **Onkel (`onkel_erbschaftssteuer`):** Anna ist Nichte, also Steuerklasse IV (§ 7 Abs 1). Der steuerpflichtige
  Erwerb ist 79 540 Euro (Hausrat nur bis 1 460 Euro frei), nach dem Freibetrag von 440 Euro 79 100 Euro; die
  Tarifstufe 24 vH ergibt 18 984 Euro, dazu 3,5 vH vom Grundstückswert (840 Euro): zusammen 19 824 Euro. Als
  Kind zahlte sie nur 5 028 Euro (`onkel_als_kind`: Klasse I, Hausrat ganz frei, 2 vH Zuschlag).
* **Stichtag (`onkel_stichtag`):** Starb Karl am 1. August 2008, gibt es keine Steuer: Der VfGH hob § 1 Abs 1
  Z 1 ErbStG mit Ablauf des 31. Juli 2008 auf (G54/06) und `ErbStG/Rest` gibt `aufgehoben`. Gleiches gilt für Lisas
  Pflichtteil, der erst am 1. September 2008 geltend gemacht wurde, obwohl Karl 2007 starb (§ 12 Abs 1 Z 1 lit b;
  `pflichtteil_stichtag`); wurde er am 31. Juli 2008 geltend gemacht, waren es 5 868 Euro. Im Anlassfall nach
  dem Spruch des VfGH ist das Gesetz nicht mehr anzuwenden (`anlassfall`).
* **Stiftung (`stiftung_zeitreihe`):** 500 000 Euro in Geld 2009: 12 500 Euro (2,5 vH); 2026: 17 500 Euro (3,5 vH);
  mit Mangel immer 125 000 Euro (25 vH). Ein Grundstück mit dem maßgebenden Wert von 800 000 Euro (§ 1 Abs 5 StiftEG, § 19
  ErbStG; angenommen) kostet 2010 zusammen 6 vH, 48 000 Euro, 2013 keine Stiftungseingangssteuer, aber
  Grunderwerbsteuer nach § 7 GrEStG in der damaligen Fassung (siehe `StiftEG/Fassungen`).
* **Mutter (`mutter_eintragung`):** Die Eintragung kostet 660 Euro (1,1 vH von 60 000 Euro) statt 3 300 Euro bei
  einem Fremden. Wer die Ermäßigung erst in der Vorstellung verlangt, bekommt sie bei Eintragung 2023, nicht bei
  Eintragung 2021 (§ 26a Abs 2 in der Fassung ab 1. 5. 2022; `mutter_vorstellung`). Überträgt die Verlassenschaft
  vor der Einantwortung, zahlt Anna den vollen Satz (`mutter_verlassenschaft`).
* **Verkauf (`wohnung_verkauf`):** Nach dem neuen Recht ist die Frage offen: Zählt Bertas Besitzzeit, ist Anna nach lit a
  befreit; zählt nur ihre eigene Wohnzeit von zwölf Monaten, nicht. Bis 31. 3. 2012 stand es im Gesetz
  (Besitzzeiten zusammenrechnen, keine Aufgabe nötig).

## Verwendete Normen

RIS, Wortlaut in den Modulen: ErbStG 1955 §§ 1, 2, 7, 8, 12, 14, 15, 19, 20, 28 (Fassung bis 31. 7. 2008, `NOR12042592`
für § 1), BAO § 204; StiftEG §§ 1, 2, 5 (`NOR40099504`, `NOR40105886`, `NOR40133328`, `NOR40217982`, `NOR40269910`); GGG
§ 2 Z 4, § 26a, Art VI Z 74 (`NOR40214122`, `NOR40243698`, `NOR40279825`); EStG 1988 § 30 (`NOR40124303`, `NOR40279891`),
§ 124b Z 215 (`NOR40280839`); VfGH G54/06, G23/07; VwGH Ra 2024/16/0006, Ra 2025/16/0085; BFG RV/7105679/2015.

## Nicht modelliert

* Zusammenrechnung von Vorerwerben, land- und forstwirtschaftliches Vermögen, Familienstiftung nach § 8 Abs 3
  lit c ErbStG, Zwischensteuer (§ 13 Abs 3 KStG), Verlassenschaftsverfahren, Notar, Grunderwerbsteuer beim Erbe.
* Immobilienertragsteuer selbst und Anschaffungskosten des Erben (siehe `EStG/Immobilienertragsteuer`),
  wirtschaftliches Eigentum, Größe des Grundstücks.
* Ob die Verlassenschaft oder der Erbe Verkäufer ist, und wie die Rechtsprechung die neue Fassung von
  § 26a Abs 2 auslegt: dazu fehlen Entscheidungen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.ErbeAltUndNeu

open Grundlagen

/-- Teil 1: Anna als Nichte zahlte 19 824 Euro (Erwerb 79 540 Euro, Tarif 18 984 Euro, Zuschlag 840 Euro);
    Klasse IV, nach altem Recht bei Tod am 10. Mai 2007. -/
theorem onkel_erbschaftssteuer :
    ErbStG.Altrecht.klasse .nichteNeffe = .vier ∧
    ErbStG.Altrecht.erwerbCent ErbStG.Altrecht.nichteErbt = 7954000 ∧
    ErbStG.Altrecht.tarifCent .vier 7954000 = 1898400 ∧
    ErbStG.Altrecht.zuschlagCent .nichteNeffe 2400000 = 84000 ∧
    ErbStG.Altrecht.beurteile ErbStG.Altrecht.nichteErbt (.tod ⟨2007, 5, 10⟩) = .steuer 1982400 := by
  decide

/-- Variante: Anna wäre Kind: Hausrat ganz frei, Zuschlag 2 vH (480 Euro), Tarif der Klasse I: nur 5 028 Euro. -/
theorem onkel_als_kind :
    ErbStG.Altrecht.beurteile { ErbStG.Altrecht.nichteErbt with verhaeltnis := .kind } (.tod ⟨2007, 5, 10⟩)
      = .steuer 502800 := by
  decide

/-- Teil 1, Stichtag: Tod am 1. August 2008: aufgehoben (`ErbStG/Rest`); Todestag am 31. Juli 2008: noch Steuer. -/
theorem onkel_stichtag :
    ErbStG.Altrecht.beurteile ErbStG.Altrecht.nichteErbt (.tod ⟨2008, 8, 1⟩)
      = .nachNeuemRecht .aufgehoben ∧
    ErbStG.Altrecht.beurteile ErbStG.Altrecht.nichteErbt (.tod ⟨2008, 7, 31⟩) = .steuer 1982400 := by
  decide

/-- Teil 1, Pflichtteil: Lisa (Kind, 100 000 Euro Geld). Geltendmachung am 1. 9. 2008: aufgehoben, obwohl der
    Todestag 2007 liegt (§ 12 Abs 1 Z 1 lit b); am 31. 7. 2008: 5 868 Euro. -/
theorem pflichtteil_stichtag :
    ErbStG.Altrecht.beurteile { verhaeltnis := .kind, sonstigesCent := 10000000 }
      (.pflichtteilGeltendGemacht ⟨2008, 9, 1⟩) = .nachNeuemRecht .aufgehoben ∧
    ErbStG.Altrecht.beurteile { verhaeltnis := .kind, sonstigesCent := 10000000 }
      (.pflichtteilGeltendGemacht ⟨2008, 7, 31⟩) = .steuer 586800 := by
  decide

/-- Teil 1, Anlassfall: Ist der Fall ein Anlassfall der Aufhebung (VfGH G54/06, Spruch), ist das Gesetz nicht mehr
    anzuwenden: kein Betrag. -/
theorem anlassfall :
    ErbStG.Altrecht.beurteile ErbStG.Altrecht.nichteErbt (.tod ⟨2007, 5, 10⟩) true = .anlassfall := by
  decide

/-- Teil 2: 500 000 Euro Geld an die Stiftung: 2009 12 500 Euro, 2026 17 500 Euro, mit Mangel 125 000 Euro;
    Grundstück von 800 000 Euro 2010: 48 000 Euro, 2013: 0. -/
theorem stiftung_zeitreihe :
    StiftEG.Fassungen.steuerAm ⟨2009, 3, 1⟩ 50000000 0 false = some 1250000 ∧
    StiftEG.Fassungen.steuerAm ⟨2026, 3, 1⟩ 50000000 0 false = some 1750000 ∧
    StiftEG.Fassungen.steuerAm ⟨2009, 3, 1⟩ 50000000 0 true = some 12500000 ∧
    StiftEG.Fassungen.steuerAm ⟨2026, 3, 1⟩ 50000000 0 true = some 12500000 ∧
    StiftEG.Fassungen.steuerAm ⟨2010, 5, 1⟩ 0 80000000 false = some 4800000 ∧
    StiftEG.Fassungen.steuerAm ⟨2013, 5, 1⟩ 0 80000000 false = some 0 := by
  decide

/-- Das Haus der Mutter. -/
def hausDerMutter : GGG.ErwerbVonTodesWegen.Erwerb :=
  { verhaeltnis := .geradeLinie, eintragung := ⟨2023, 3, 10⟩, wertCent := 30000000,
    dreifacherEinheitswertCent := 6000000 }

/-- Teil 3: Die Eintragung kostet 660 Euro statt 3 300 Euro bei einem Fremden. -/
theorem mutter_eintragung :
    GGG.ErwerbVonTodesWegen.behandlung hausDerMutter = .ermaessigt ∧
    GGG.ErwerbVonTodesWegen.gebuehr hausDerMutter = 66000 ∧
    GGG.ErwerbVonTodesWegen.gebuehr { hausDerMutter with verhaeltnis := .sonstige } = 330000 := by
  decide

/-- Teil 3, Vorstellung: Erst in der Vorstellung verlangt: bei Eintragung 2023 ermäßigt, bei Eintragung 2021 nicht. -/
theorem mutter_vorstellung :
    GGG.ErwerbVonTodesWegen.behandlung { hausDerMutter with geltend := .erstInVorstellung } = .ermaessigt ∧
    GGG.ErwerbVonTodesWegen.behandlung
      { hausDerMutter with geltend := .erstInVorstellung, eintragung := ⟨2021, 3, 10⟩ }
      = .voll .nichtRechtzeitig := by
  decide

/-- Teil 3, Verlassenschaft: Überträgt sie vor der Einantwortung, ist die Ermäßigung weg. -/
theorem mutter_verlassenschaft :
    GGG.ErwerbVonTodesWegen.behandlung { hausDerMutter with weg := .ueberVerlassenschaft }
      = .voll .verlassenschaftInKette ∧
    GGG.ErwerbVonTodesWegen.gebuehr { hausDerMutter with weg := .ueberVerlassenschaft } = 330000 := by
  decide

/-- Annas Verkauf der geerbten Wohnung. -/
def annasWohnung : EStG.GeerbteWohnung.Sachverhalt :=
  { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240, erbeDurchgehendSeitErbfall := true,
    erbeMonateSeitErbfall := 12, erbeLaengsterIn10Jahren := 12, aufgegeben := true }

/-- Teil 4: Nach dem neuen Recht: befreit nach Lesart A (Bertas Besitzzeit zählt), nicht nach Lesart B. Bei
    Verkauf am 31. 3. 2012 steht die Zusammenrechnung der Besitzzeiten im Gesetz: befreit. -/
theorem wohnung_verkauf :
    EStG.GeerbteWohnung.beurteile .erblasserZaehlt annasWohnung = .befreit .litA ∧
    EStG.GeerbteWohnung.beurteile .nurErbe annasWohnung = .nichtBefreit ∧
    EStG.GeerbteWohnung.beurteile .nurErbe { annasWohnung with veraeusserung := ⟨2012, 3, 31⟩ }
      = .befreit .altesRecht := by
  decide

end AustrianLawLean.Faelle.ErbeAltUndNeu
