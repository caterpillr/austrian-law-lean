import AustrianLawLean.EWG.Begriffe

/-!
# Erneuerbare-Wärme-Gesetz: Fernwärme und qualitätsgesicherte Fernwärme (§ 2 Abs 1 Z 12 bis 14 EWG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Erneuerbare-Wärme-Gesetz (EWG, BGBl. I Nr. 8/2024,
Gesetzesnummer 20012541): § 2 (`NOR40260598`). Eine kundgemachte spätere Fassung gibt es nicht.

Zitate:
* **§ 2 Abs 1 Z 12 EWG:** „Fernwärme die Verteilung thermischer Energie in Form von Dampf oder Flüssigkeiten von zentralen oder
  dezentralen Produktionsquellen über ein Netz an Gebäude zur Bereitstellung von Raumwärme oder Warmwasser oder einer Kombination
  davon oder zur Bereitstellung von Prozesswärme; dies unter der Voraussetzung, dass die Wärme zumindest zur Belieferung von zwei
  räumlich getrennten Gebäuden auf zumindest zwei getrennten Liegenschaften und überwiegend zum Fremdverkauf verwendet wird;“
* **§ 2 Abs 1 Z 13 EWG:** „qualitätsgesicherte Fernwärme eine zumindest die folgenden Kriterien erfüllende Fernwärme: a) sie kann
  mit ausreichender Leistung und Menge zur Versorgung des betreffenden Gebäudes oder der betreffenden Nutzungseinheit
  bereitgestellt werden, b) sie ist entweder der behördlichen Regelung gemäß dem Preisgesetz 1992, BGBl. Nr. 145/1992, oder einer
  festgelegten Regelung zur Preisänderung unterworfen, und c) die Fernwärme aa) stammt zumindest zu 80% aus Energie aus
  erneuerbaren Energieträgern, Wärme aus hocheffizienten Kraft-Wärme-Kopplungsanlagen, aus Abwärme oder einer Kombination davon,
  oder bb) ist mit einem verbindlichen Dekarbonisierungsplan gemäß § 25 Abs. 1 Z 1a lit. b Umweltförderungsgesetz, BGBl. Nr.
  185/1993, ausgestattet, mit dem die dauerhafte Einhaltung der Kriterien gemäß sublit. aa) ab 2035 sichergestellt ist, und keine
  Ausweitung der mit fossilen Brennstoffen erzeugten Anlagenleistung erfolgt;“
* **§ 2 Abs 1 Z 14 EWG:** „Gebiet, in dem qualitätsgesicherte Fernwärme vorhanden ist ein Gebiet, a) das flächenbezogen normativ
  (Gesetz, Verordnung oder Bescheid) festgelegt sowie allgemein und leicht zugänglich veröffentlicht ist, oder b) für das nach
  anderen Kriterien auf normativer Basis (Gesetz, Verordnung oder Bescheid) bestimmt ist, welche Liegenschaften umfasst sind, und
  die auf der jeweiligen Liegenschaft befindlichen Gebäude technisch möglich und zu wirtschaftlich zumutbaren Kosten an
  qualitätsgesicherte Fernwärme angeschlossenen werden können.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EWG §2"` (Justiz und Verwaltungsgerichtshof): kein Treffer zum Erneuerbare-Wärme-Gesetz. Keine
Entscheidung zur Fernwärme im Sinn des EWG.

## Befunde

* **80 Prozent sind genau 80 Prozent (`achtzig_prozent_grenze`):** Fernwärme, die zumindest zu 80 Prozent aus erneuerbaren Energieträgern,
  Wärme aus hocheffizienter Kraft-Wärme-Kopplung, Abwärme oder einer Kombination stammt, erfüllt das Kriterium c aa; 80 von 100
  genügen, 79 von 100 nicht. Mehr Anteil macht es nie schlechter (`mehr_anteil_nie_schlechter`).
* **Der Dekarbonisierungsplan ersetzt den Anteil nur mit Ausbaustopp für Fossiles (`dekarbonisierungsplan_beispiele`):** Das Kriterium c bb
  verlangt beides: einen verbindlichen Dekarbonisierungsplan, der den Anteil von 80 Prozent ab 2035 sichert, **und** dass keine
  Ausweitung der mit fossilen Brennstoffen erzeugten Anlagenleistung erfolgt. Ein Plan allein genügt nicht.
* **Alle drei Kriterien sind kumulativ (`alle_kriterien_noetig`):** Leistung und Menge, Preisregelung und die Herkunft der Energie (aa
  oder bb) müssen zugleich erfüllt sein; fehlt eines, ist die Fernwärme nicht qualitätsgesichert.
* **Fernwärme setzt zwei Liegenschaften voraus (`fernwaerme_beispiele`):** Ein Netz, das nur ein Gebäude oder zwei Gebäude auf einer
  Liegenschaft versorgt, oder dessen Wärme nicht überwiegend (mehr als zur Hälfte, Annahme) zum Fremdverkauf dient, ist „Fernwärme“
  im Sinn des Gesetzes nicht.
* **Z 14 steht im Gesetz, § 3 verwendet den Begriff nicht:** Der Begriff „Gebiet, in dem qualitätsgesicherte Fernwärme vorhanden
  ist“ wird in § 2 definiert; im Text von § 3 (Verbot) und den übrigen Paragraphen des Gesetzes kommt er nicht vor. `gebietVorhanden`
  rechnet die Definition trotzdem aus; eine Rechtsfolge hängt im EWG nach dem gelesenen Wortlaut daran nicht.

**Annahmen:** „Überwiegend zum Fremdverkauf“ heißt mehr als die Hälfte (Parameter `fremdverkaufProzent`, der Wortlaut nennt keine Zahl). Die
Anteile der Herkunft stehen in derselben Einheit (etwa Kilowattstunden je Jahr); ist die Gesamtmenge null, ist das Kriterium nicht
erfüllt. Ob die Preisregelung vorliegt, ob die Leistung ausreicht und ob ein Dekarbonisierungsplan „verbindlich“ ist und den Anteil ab
2035 sichert, sind Angaben des Aufrufers.

## Nicht modelliert

* Die Beurteilung der Preisregelung nach dem Preisgesetz 1992 und der Voraussetzungen des Dekarbonisierungsplans nach § 25 Abs 1 Z 1a
  lit b Umweltförderungsgesetz (andere Gesetze, in der jeweils geltenden Fassung nach § 2 Abs 2 EWG).
* Die Leistungs- und Mengenprüfung im Einzelfall und die „wirtschaftlich zumutbaren Kosten“ (Z 14 lit b): Parameter.
* Wann die Mengen der Herkunft zu messen sind (Jahresdurchschnitt, Bezugsjahr): das Gesetz sagt es nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EWG.Fernwaerme

open Grundlagen
open Begriffe

/-- Ein Wärmenetz, soweit § 2 Abs 1 Z 12 EWG an seine Größe anknüpft. -/
structure Netz where
  /-- Zahl der räumlich getrennten Gebäude, die das Netz beliefert. -/
  gebaeude : Nat
  /-- Zahl der getrennten Liegenschaften, auf denen diese Gebäude stehen. -/
  liegenschaften : Nat
  /-- Anteil der Wärme in Prozent, der zum Fremdverkauf verwendet wird. -/
  fremdverkaufProzent : Nat
  deriving DecidableEq, Repr

/-- Ist es „Fernwärme“ im Sinn von § 2 Abs 1 Z 12 EWG: mindestens zwei räumlich getrennte Gebäude auf mindestens zwei
    getrennten Liegenschaften, überwiegend (mehr als die Hälfte) zum Fremdverkauf? -/
def istFernwaerme (n : Netz) : Bool :=
  2 ≤ n.gebaeude && 2 ≤ n.liegenschaften && 50 < n.fremdverkaufProzent

/-- Die Kriterien der qualitätsgesicherten Fernwärme (§ 2 Abs 1 Z 13 EWG), nach den Buchstaben. -/
inductive Kriterium where
  /-- Lit a: ausreichende Leistung und Menge für das Gebäude oder die Nutzungseinheit. -/
  | leistungUndMenge
  /-- Lit b: behördliche Preisregelung (Preisgesetz 1992) oder festgelegte Regelung zur Preisänderung. -/
  | preisregelung
  /-- Lit c: Herkunft der Energie (aa: 80 Prozent; oder bb: Dekarbonisierungsplan ohne Ausweitung des Fossilen). -/
  | herkunft
  deriving DecidableEq, Repr

/-- Die Angaben zu einer Fernwärme, soweit § 2 Abs 1 Z 13 EWG daran anknüpft. Alle Felder sind Angaben des Aufrufers. -/
structure Angaben where
  /-- Lit a: Sie kann mit ausreichender Leistung und Menge zur Versorgung bereitgestellt werden. -/
  ausreichendeLeistungUndMenge : Bool
  /-- Lit b: Sie unterliegt der behördlichen Preisregelung oder einer festgelegten Regelung zur Preisänderung. -/
  preisregelung : Bool
  /-- Lit c aa: Menge der Wärme aus erneuerbaren Energieträgern, hocheffizienter Kraft-Wärme-Kopplung und Abwärme
      (Einheit beliebig, wie `gesamt`). -/
  erneuerbarOderAbwaerme : Nat
  /-- Lit c aa: Gesamtmenge der Wärme (dieselbe Einheit). -/
  gesamt : Nat
  /-- Lit c bb: Sie ist mit einem verbindlichen Dekarbonisierungsplan ausgestattet, der die Kriterien nach lit aa ab 2035
      sicherstellt. -/
  verbindlicherDekarbonisierungsplan : Bool := false
  /-- Lit c bb: Es erfolgt keine Ausweitung der mit fossilen Brennstoffen erzeugten Anlagenleistung. -/
  keineAusweitungFossilerLeistung : Bool := false
  deriving DecidableEq, Repr

/-- Lit c aa: Die Fernwärme stammt zumindest zu 80 Prozent aus erneuerbaren Energieträgern, hocheffizienter
    Kraft-Wärme-Kopplung, Abwärme oder einer Kombination (Kreuzmultiplikation, Gesamtmenge größer null). -/
def anteilErreicht (a : Angaben) : Bool :=
  0 < a.gesamt && 80 * a.gesamt ≤ 100 * a.erneuerbarOderAbwaerme

/-- Lit c: aa (80 Prozent) oder bb (Dekarbonisierungsplan und keine Ausweitung des Fossilen). -/
def herkunftErfuellt (a : Angaben) : Bool :=
  anteilErreicht a || (a.verbindlicherDekarbonisierungsplan && a.keineAusweitungFossilerLeistung)

/-- Die Kriterien des § 2 Abs 1 Z 13 EWG, die nicht erfüllt sind (leer: qualitätsgesichert). -/
def fehlendeKriterien (a : Angaben) : List Kriterium :=
  (if a.ausreichendeLeistungUndMenge then [] else [Kriterium.leistungUndMenge]) ++
  (if a.preisregelung then [] else [Kriterium.preisregelung]) ++
  (if herkunftErfuellt a then [] else [Kriterium.herkunft])

/-- Bewertung eines Wärmenetzes nach § 2 Abs 1 Z 12 und 13 EWG. -/
inductive Bewertung where
  /-- Es ist keine „Fernwärme“ im Sinn von Z 12 (zu klein oder nicht überwiegend zum Fremdverkauf). -/
  | keineFernwaermeImSinnDesGesetzes
  /-- Es ist Fernwärme und erfüllt alle Kriterien der Z 13. -/
  | qualitaetsgesichert
  /-- Es ist Fernwärme, aber nicht qualitätsgesichert; diese Kriterien fehlen. -/
  | nichtQualitaetsgesichert (fehlend : List Kriterium)
  deriving DecidableEq, Repr

/-- Bewertung eines Netzes mit den gegebenen Angaben nach § 2 Abs 1 Z 12 und 13 EWG. -/
def bewerte (n : Netz) (a : Angaben) : Bewertung :=
  if istFernwaerme n then
    match fehlendeKriterien a with
    | [] => .qualitaetsgesichert
    | f => .nichtQualitaetsgesichert f
  else .keineFernwaermeImSinnDesGesetzes

/-- Angaben zu einem „Gebiet, in dem qualitätsgesicherte Fernwärme vorhanden ist“ (§ 2 Abs 1 Z 14 EWG). -/
structure Gebiet where
  /-- Lit a: flächenbezogen normativ (Gesetz, Verordnung oder Bescheid) festgelegt. -/
  flaechenbezogenNormativFestgelegt : Bool
  /-- Lit a: allgemein und leicht zugänglich veröffentlicht. -/
  allgemeinZugaenglichVeroeffentlicht : Bool
  /-- Lit b: Nach anderen Kriterien auf normativer Basis ist bestimmt, welche Liegenschaften umfasst sind. -/
  liegenschaftenNormativBestimmt : Bool
  /-- Lit b: Die Gebäude können technisch möglich und zu wirtschaftlich zumutbaren Kosten angeschlossen werden. -/
  technischMoeglichUndZumutbar : Bool
  deriving DecidableEq, Repr

/-- Ist es ein Gebiet nach Z 14: lit a (festgelegt und veröffentlicht) oder lit b (Liegenschaften bestimmt und Anschluss
    möglich und zumutbar)? -/
def gebietVorhanden (g : Gebiet) : Bool :=
  (g.flaechenbezogenNormativFestgelegt && g.allgemeinZugaenglichVeroeffentlicht) ||
  (g.liegenschaftenNormativBestimmt && g.technischMoeglichUndZumutbar)

/-- Befund: Genau 80 von 100 genügen dem Kriterium c aa, 79 von 100 nicht, bei Gesamtmenge null ist es nie erfüllt. -/
theorem achtzig_prozent_grenze :
    anteilErreicht { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 80, gesamt := 100 }
      = true ∧
    anteilErreicht { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 79, gesamt := 100 }
      = false ∧
    anteilErreicht { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 0, gesamt := 0 }
      = false := by
  decide

/-- Befund (Monotonie): Mehr Energie aus erneuerbaren Quellen oder Abwärme macht die Fernwärme nie schlechter: Wird die
    Menge bei gleicher Gesamtmenge größer, bleibt das Kriterium c aa erfüllt. -/
theorem mehr_anteil_nie_schlechter (a : Angaben) (mehr : Nat) (h : anteilErreicht a = true) :
    anteilErreicht { a with erneuerbarOderAbwaerme := a.erneuerbarOderAbwaerme + mehr } = true := by
  simp only [anteilErreicht, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have := h.2
  omega

/-- Befund: Ein Dekarbonisierungsplan ersetzt den Anteil nur zusammen mit dem Verzicht auf mehr fossile Anlagenleistung: Mit
    Plan und ohne Ausweitung genügt auch ein Anteil von 50 Prozent (lit c bb); mit Plan, aber mit Ausweitung nicht. -/
theorem dekarbonisierungsplan_beispiele :
    herkunftErfuellt { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 50, gesamt := 100,
                       verbindlicherDekarbonisierungsplan := true, keineAusweitungFossilerLeistung := true } = true ∧
    herkunftErfuellt { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 50, gesamt := 100,
                       verbindlicherDekarbonisierungsplan := true, keineAusweitungFossilerLeistung := false } = false ∧
    herkunftErfuellt { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 50, gesamt := 100,
                       verbindlicherDekarbonisierungsplan := false, keineAusweitungFossilerLeistung := true } = false := by
  decide

/-- Befund: Qualitätsgesichert ist eine Fernwärme nur, wenn alle drei Kriterien erfüllt sind (`fehlendeKriterien` leer);
    fehlt eines, nennt das Ergebnis genau dieses. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem alle_kriterien_noetig (a : Angaben) :
    fehlendeKriterien a = [] ↔
      (a.ausreichendeLeistungUndMenge = true ∧ a.preisregelung = true ∧ herkunftErfuellt a = true) := by
  unfold fehlendeKriterien
  by_cases h1 : a.ausreichendeLeistungUndMenge = true <;> by_cases h2 : a.preisregelung = true <;>
    by_cases h3 : herkunftErfuellt a = true <;> simp [h1, h2, h3]

/-- Nicht-Leerheit: Alle Ausgänge der Bewertung und jedes fehlende Kriterium: Ein Netz mit drei Gebäuden auf drei Liegenschaften
    und 90 Prozent Fremdverkauf ist Fernwärme; mit 82 Prozent erneuerbarer Energie, Preisregelung und ausreichender Leistung
    qualitätsgesichert, ohne Preisregelung nicht (fehlt `preisregelung`), mit 70 Prozent und ohne Plan nicht (fehlt `herkunft`),
    mit ungenügender Leistung nicht. Ein Netz mit zwei Gebäuden auf derselben Liegenschaft ist keine Fernwärme. -/
theorem fernwaerme_beispiele :
    let netz : Netz := ⟨3, 3, 90⟩
    let gut : Angaben :=
      { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 82, gesamt := 100 }
    bewerte netz gut = .qualitaetsgesichert ∧
    bewerte netz { gut with preisregelung := false } = .nichtQualitaetsgesichert [.preisregelung] ∧
    bewerte netz { gut with erneuerbarOderAbwaerme := 70 } = .nichtQualitaetsgesichert [.herkunft] ∧
    bewerte netz { gut with ausreichendeLeistungUndMenge := false } = .nichtQualitaetsgesichert [.leistungUndMenge] ∧
    bewerte ⟨2, 1, 90⟩ gut = .keineFernwaermeImSinnDesGesetzes ∧
    bewerte ⟨3, 3, 50⟩ gut = .keineFernwaermeImSinnDesGesetzes ∧
    bewerte ⟨1, 1, 100⟩ gut = .keineFernwaermeImSinnDesGesetzes := by
  decide

/-- Nicht-Leerheit für Z 14: lit a nur mit Festlegung und Veröffentlichung, lit b nur mit Bestimmung der Liegenschaften und
    möglichem, zumutbarem Anschluss; ein Gebiet ohne beides ist keines. -/
theorem gebiet_beispiele :
    gebietVorhanden ⟨true, true, false, false⟩ = true ∧
    gebietVorhanden ⟨true, false, false, false⟩ = false ∧
    gebietVorhanden ⟨false, false, true, true⟩ = true ∧
    gebietVorhanden ⟨false, false, true, false⟩ = false ∧
    gebietVorhanden ⟨false, false, false, false⟩ = false := by
  decide

end AustrianLawLean.EWG.Fernwaerme
