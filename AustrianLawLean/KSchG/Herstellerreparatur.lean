import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VGG.Garantie

/-!
# Recht auf Reparatur: Geltung ab 1. Oktober 2026, Begriffe, Bedingungen (§§ 9b, 9c, 41a KSchG)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 9b (`NOR40279534`), § 9c (`NOR40279535`).

Zum Inkrafttreten: Abs 45 des § 41a KSchG (`NOR40280301`). Die Produktliste stammt aus Anhang II der Richtlinie (EU) 2024/1799 (EUR-Lex, CELEX 32024L1799); sie ist nicht im RIS-Text enthalten.

Zitate:
* **§ 41a Abs 45 KSchG:** „§ 5d samt Überschrift, die §§ 9b bis 9d samt Überschriften, § 28a Abs. 1 und der Anhang I in der Fassung des Warenreparaturrichtlinie-Umsetzungsgesetzes, BGBl. I Nr. 60/2026, treten mit 1. Oktober 2026 in Kraft.“
* **§ 9b Abs 2 KSchG:** „Unter „Hersteller“ ist jede natürliche oder juristische Person zu verstehen, die ein Produkt herstellt bzw. entwickeln oder herstellen lässt und dieses unter ihrem eigenen Namen oder ihrer eigenen Marke vermarktet.“
* **§ 9b Abs 4 KSchG:** „Eine Reparatur nach Abs. 1 hat 1. entweder unentgeltlich oder zu einem angemessenen Preis und 2. innerhalb eines angemessenen Zeitraums ab dem Zeitpunkt, ab dem der Hersteller die Ware physisch in Besitz hat, die Ware erhalten hat oder vom Verbraucher Zugang zu der Ware erhalten hat, zu erfolgen.“
* **§ 9b Abs 5 KSchG:** „Der Hersteller kann dem Verbraucher für die Dauer der Reparatur unentgeltlich oder gegen ein angemessenes Entgelt eine Ersatzware zur Verfügung stellen, und er kann in Fällen, in denen die Reparatur unmöglich ist, dem Verbraucher eine überholte Ware anbieten.“
* **§ 9c Abs 1 Satz 2 und Abs 2 Satz 2 und Abs 3 Satz 2 KSchG:** „Ein „Bevollmächtigter“ ist eine in der Europäischen Union ansässige natürliche oder juristische Person, die vom Hersteller schriftlich beauftragt wurde, in dessen Namen bestimmte Aufgaben in Erfüllung der Pflichten des Herstellers gemäß der Verordnung (EU) 2024/1781 zur Schaffung eines Rahmens für die Festlegung von Ökodesign-Anforderungen für nachhaltige Produkte, zur Änderung der Richtlinie (EU) 2020/1828 und der Verordnung (EU) 2023/1542 und zur Aufhebung der Richtlinie 2009/125/EG, ABl. Nr. L 2024/1781 vom 28.06.2024, wahrzunehmen.“ „„Importeur“ ist jede in der Europäischen Union ansässige natürliche oder juristische Person, die ein Produkt aus einem Drittstaat auf dem Unionsmarkt in Verkehr bringt.“ „„Vertreiber“ ist jede natürliche oder juristische Person in der Lieferkette mit Ausnahme des Herstellers und des Importeurs, die ein Produkt auf dem Markt bereitstellt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0, und EUR-Lex.

## Verhältnis zu `VGG.Garantie`

`VGG.Garantie` rechnet die Voraussetzungen des § 9b Abs 1 und 3, das Ablehnungsverbot des Abs 6, die Reihenfolge des § 9c und die §§ 9a. Dieses Modul ergänzt den Zeitpunkt des Inkrafttretens, die Begriffe, die Abs 4 und 5 und die Produktgruppen; die Bedingungen selbst werden nicht wiederholt.

## Rechtsprechung

Keine Judikaturabfrage für §§ 9b und 9c (seit 1. Oktober 2026 in Kraft).

## Spannungen

Keine.

## Befunde

* **Die Reparaturpflicht der §§ 9b, 9c gilt seit 1. Oktober 2026; für frühere Tage gibt das Modell keine Antwort (`vor_oktober_2026_keine_antwort`, `ab_oktober_2026_pflicht`).**
* **§ 9b Abs 2: Ob schon das bloße Herstellen genügt oder auch dafür die Vermarktung unter eigenem Namen verlangt ist, lässt sich lesen (`hersteller_lesarten_weichen_ab`).**
* **§ 9b Abs 4: Unentgeltlich oder zu angemessenem Preis, und in angemessener Zeit (`unentgeltlich_braucht_nur_zeit`, `unangemessener_preis_ungenuegend`).**
* **§ 9b Abs 5: Eine überholte Ware darf angeboten werden, wenn die Reparatur unmöglich ist (`ueberholte_ware_nur_wenn_unmoeglich`).**
* **Anhang II nennt zehn Produktgruppen, darunter ‚Haushaltswaschmaschinen und Haushaltswaschtrockner‘; nur für diese gibt es die Pflicht (`ab_oktober_2026_pflicht`, `fahrrad_nicht_genannt`).**

**Annahmen:** (1) Maßgeblich für das Inkrafttreten ist der Tag, an dem der Verbraucher die Reparatur verlangt; eine Übergangsvorschrift über den Kaufzeitpunkt enthält § 41a Abs 45 nicht. (2) Angemessenheit ist eine Wertung.

## Nicht modelliert

* Der Umfang und die Dauer der Reparierbarkeit nach den einzelnen Rechtsakten (etwa Fristen für Ersatzteile), die sind nicht gelesen.
* § 9d (Informationspflicht; siehe `KSchG.Reparaturinformation`), § 9a (siehe `VGG.Garantie`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9b, 9c, 41a KSchG, Anhang II RL (EU) 2024/1799 (Reparatur ab Oktober 2026, Begriffe, Bedingungen, Produktgruppen) | `ab_oktober_2026_pflicht`, `unangemessener_preis_ungenuegend`, `fahrrad_nicht_genannt`

namespace AustrianLawLean.KSchG.Herstellerreparatur

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.VGG.Garantie (Reparaturlage Reparaturpflicht reparaturpflicht pflichtLage)

/-! ## Anhang II der Richtlinie (EU) 2024/1799 -/

/-- Eine Ware, nach ihrer Produktgruppe. -/
inductive Produktgruppe where
  | waschmaschineOderWaschtrockner
  | geschirrspueler
  | kuehlgeraet
  | elektronischesDisplay
  | schweissgeraet
  | staubsauger
  | serverOderDatenspeicher
  /-- Mobiltelefone, schnurlose Telefone und Slate-Tablets. -/
  | mobiltelefonOderSlateTablet
  | waeschetrockner
  | batterieLeichtesVerkehrsmittel
  /-- Alles andere, etwa ein Fahrrad ohne Batterie. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ist die Gruppe in Anhang II genannt (Stand der Richtlinie bei Kundmachung)? -/
def inAnhangII : Produktgruppe → Bool
  | .sonstige => false
  | _ => true

/-! ## Inkrafttreten (§ 41a Abs 45) -/

/-- Die Reparaturpflicht für ein Verlangen am Tag `verlangenAm`: `none` vor dem 1. Oktober 2026 (nach dem neuen Recht wird
    nicht geantwortet; § 41a Abs 45 KSchG). Die Ware muss zu einer Gruppe des Anhangs II gehören (`inAnhangII`): Für andere
    Waren zählt `rechtsaktMitReparierbarkeit` der Lage nicht (`VGG.Garantie.Ablehnungsgrund.keinRechtsakt`).
    * @nicht-modelliert 10002462/p9b/abs1/satz1: Vertragsschlusspflicht, gerechnet in `VGG.Garantie.reparaturpflicht`.
    * @nicht-modelliert 10002462/p9b/abs1/satz2: Dauer der Reparierbarkeit, in `VGG.Garantie.reparaturpflicht` Eingabe.
    * @nicht-modelliert 10002462/p9b/abs3/satz1: Voraussetzungen, gerechnet in `VGG.Garantie.reparaturpflicht`.
    * @nicht-modelliert 10002462/p9b/abs3/z1: Erwerb durch Verbraucher, in `VGG.Garantie.reparaturpflicht`.
    * @nicht-modelliert 10002462/p9b/abs3/z2: Defekt außerhalb der Gewährleistung, in `VGG.Garantie.ausserhalbGewaehrleistung`.
    * @nicht-modelliert 10002462/p9b/abs4/satz1: Einleitung zu den Z 1 und 2.
    * @nicht-modelliert 10002462/p9b/abs6: Ablehnungsverbot, gerechnet in `VGG.Garantie.ablehnungZulaessig`.
    * @nicht-modelliert 10002462/p9c/abs1/satz1: Reihenfolge der Verpflichteten, gerechnet in `VGG.Garantie.verpflichteter`.
    * @nicht-modelliert 10002462/p9c/abs2/satz1: Importeur an nächster Stelle, in `VGG.Garantie.verpflichteter`.
    * @nicht-modelliert 10002462/p9c/abs3/satz1: Vertreiber zuletzt, in `VGG.Garantie.verpflichteter`.
    * @key 10002462/p41a/abs45
    * @nicht-modelliert 10002462/p41a/abs1-32: Inkrafttreten und Übergang früherer Novellen; kein Datum wird geprüft.
    * @nicht-modelliert 10002462/p41a/abs33: Rücktrittsrecht ab 2019, gerechnet in `KSchG.RuecktrittFristende.neueFassung` (dort ohne Stellen-Tags).
    * @nicht-modelliert 10002462/p41a/abs34-44: Inkrafttreten anderer Bestimmungen; hier nicht gerechnet. -/
def pflichtAm (verlangenAm : Datum) (g : Produktgruppe) (l : Reparaturlage) : Option Reparaturpflicht :=
  if Datum.lt verlangenAm ⟨2026, 10, 1⟩ then none
  else some (reparaturpflicht { l with rechtsaktMitReparierbarkeit := l.rechtsaktMitReparierbarkeit && inAnhangII g })

/-- **Befund:** Am 30. September 2026 gibt es keine Antwort. -/
theorem vor_oktober_2026_keine_antwort : pflichtAm ⟨2026, 9, 30⟩ .waschmaschineOderWaschtrockner pflichtLage = none := by decide

/-- **Befund:** Ab dem 1. Oktober 2026 besteht bei einer Waschmaschine die Vertragsschlusspflicht. -/
theorem ab_oktober_2026_pflicht :
    pflichtAm ⟨2026, 10, 1⟩ .waschmaschineOderWaschtrockner pflichtLage = some .vertragsschlussPflicht := by decide

/-- **Befund:** Ein Fahrrad ohne Batterie steht nicht im Anhang II: keine Pflicht, mag die Lage sonst passen. -/
theorem fahrrad_nicht_genannt :
    pflichtAm ⟨2026, 10, 1⟩ .sonstige pflichtLage = some (.keinePflicht .keinRechtsakt) := by decide

/-! ## Begriffe (§§ 9b Abs 2, 9c) -/

/-- Zwei Lesarten zur Vermarktung unter eigenem Namen in § 9b Abs 2 Satz 1. -/
inductive LesartHersteller where
  /-- Die Vermarktung unter eigenem Namen gilt für beide Fälle (wie im Unionsrecht üblich). -/
  | vermarktenFuerBeide
  /-- Sie gilt nur für den, der entwickeln oder herstellen lässt. -/
  | vermarktenNurBeiAuftrag
  deriving DecidableEq, Repr

/-- § 9b Abs 2 Satz 1: Ist die Person Hersteller?
    * @key 10002462/p9b/abs2/satz1
    * @nicht-modelliert 10002462/p9b/abs2/satz2: Begriff der Reparierbarkeitsanforderungen, Verweis auf Rechtsakte.
    * @nicht-modelliert 10002462/p9b/abs2/satz3: Begriff der Reparatur. -/
def istHersteller (l : LesartHersteller) (stelltHer laesstEntwickelnOderHerstellen unterEigenemNamen : Bool) : Bool :=
  match l with
  | .vermarktenFuerBeide => (stelltHer || laesstEntwickelnOderHerstellen) && unterEigenemNamen
  | .vermarktenNurBeiAuftrag => stelltHer || (laesstEntwickelnOderHerstellen && unterEigenemNamen)

/-- **Befund:** Nur beim bloßen Hersteller ohne eigene Marke weichen die Lesarten ab. -/
theorem hersteller_lesarten_weichen_ab :
    istHersteller .vermarktenFuerBeide true false false = false ∧ istHersteller .vermarktenNurBeiAuftrag true false false = true ∧
    istHersteller .vermarktenFuerBeide false true true = true ∧ istHersteller .vermarktenNurBeiAuftrag false true false = false := by
  decide

/-- § 9c Abs 1 Satz 2: Bevollmächtigter. `schriftlichFuerOekodesignAufgabenBeauftragt`: vom Hersteller schriftlich beauftragt,
    in dessen Namen bestimmte Aufgaben in Erfüllung der Pflichten des Herstellers gemäß der Verordnung (EU) 2024/1781 (Ökodesign)
    wahrzunehmen; ein anderer schriftlicher Auftrag genügt nicht.
    * @key 10002462/p9c/abs1/satz2 -/
def istBevollmaechtigter (inDerEU schriftlichFuerOekodesignAufgabenBeauftragt : Bool) : Bool :=
  inDerEU && schriftlichFuerOekodesignAufgabenBeauftragt

/-- § 9c Abs 2 Satz 2: Importeur.
    * @key 10002462/p9c/abs2/satz2 -/
def istImporteur (inDerEU bringtAusDrittstaatInVerkehr : Bool) : Bool := inDerEU && bringtAusDrittstaatInVerkehr

/-- § 9c Abs 3 Satz 2: Vertreiber.
    * @key 10002462/p9c/abs3/satz2 -/
def istVertreiber (inDerLieferkette istHerstellerOderImporteur stelltAufDemMarktBereit : Bool) : Bool :=
  inDerLieferkette && !istHerstellerOderImporteur && stelltAufDemMarktBereit

/-- **Befund:** Ohne schriftlichen Auftrag für diese Aufgaben kein Bevollmächtigter; ein Importeur ist kein Vertreiber. -/
theorem begriffe_grenzen :
    istBevollmaechtigter true false = false ∧ istBevollmaechtigter true true = true ∧ istImporteur false true = false ∧
    istImporteur true true = true ∧ istVertreiber true true true = false ∧ istVertreiber true false true = true := by
  decide

/-! ## Wie zu reparieren ist (§ 9b Abs 4 und 5) -/

/-- § 9b Abs 4: Genügt die Reparatur?
    * @key 10002462/p9b/abs4/z1
    * @key 10002462/p9b/abs4/z2
    * @key 10002462/p9b/abs4/s1 -/
def reparaturGehoerig (unentgeltlich : Bool) (preisAngemessen zeitraumAngemessen : Wertung) : Wertung :=
  (if unentgeltlich then .ja else preisAngemessen).und zeitraumAngemessen

/-- **Befund:** Unentgeltlich ist der Preis kein Thema, die Zeit schon. -/
theorem unentgeltlich_braucht_nur_zeit :
    reparaturGehoerig true .nein .ja = .ja ∧ reparaturGehoerig true .nein .nein = .nein := by decide

/-- **Befund:** Ein unangemessener Preis genügt nicht. -/
theorem unangemessener_preis_ungenuegend :
    reparaturGehoerig false .nein .ja = .nein ∧ reparaturGehoerig false .offen .ja = .offen := by decide

/-- § 9b Abs 5: Darf der Hersteller eine überholte Ware anbieten? Ja, wenn die Reparatur unmöglich ist; sonst sagt Abs 5
    dazu nichts (`offen`). Eine Ersatzware während der Reparatur kann er immer stellen (Ermessen, keine Pflicht).
    * @key 10002462/p9b/abs5 -/
def ueberholteWareAnbietbar (reparaturUnmoeglich : Bool) : Wertung := if reparaturUnmoeglich then .ja else .offen

/-- **Befund:** Überholte Ware nur bei unmöglicher Reparatur geregelt. -/
theorem ueberholte_ware_nur_wenn_unmoeglich :
    ueberholteWareAnbietbar true = .ja ∧ ueberholteWareAnbietbar false = .offen := by decide

/-- **Befund:** Wer weder herstellt noch herstellen lässt, ist in keiner Lesart Hersteller, auch mit eigener Marke; wer
    selbst herstellt und vermarktet, in beiden. -/
theorem nur_marke_kein_hersteller :
    istHersteller .vermarktenFuerBeide false false true = false ∧ istHersteller .vermarktenNurBeiAuftrag false false true = false ∧
    istHersteller .vermarktenFuerBeide true false true = true ∧ istHersteller .vermarktenNurBeiAuftrag true false true = true := by
  decide

end AustrianLawLean.KSchG.Herstellerreparatur
