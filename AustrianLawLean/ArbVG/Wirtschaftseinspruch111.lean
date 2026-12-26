import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Einspruch gegen die Wirtschaftsführung und Staatliche Wirtschaftskommission (§§ 111 und 112 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 111
(`NOR12097086`), § 112 (`NOR12112282`), § 169 (`NOR12112274`). Die §§ 32 und 33 AVG stehen in `AVG.Fristen`. Der Begriff der
Betriebsänderung (§ 109) steht in `ArbVG.Mitwirkung`. Nach §§ 132 und 133 ArbVG sind die §§ 111 und 112 in Theaterunternehmen,
beim ORF und in kircheninternen Verwaltungen nicht anzuwenden; dies ist hier nicht gerechnet.

Zitate:
* **§ 111 Abs 1 Satz 1 ArbVG:** „In Betrieben, in denen dauernd mehr als 200 Arbeitnehmer beschäftigt sind, kann der Betriebsrat“
* **§ 111 Abs 1 Z 2 ArbVG:** „gegen andere wirtschaftliche Maßnahmen, sofern sie wesentliche Nachteile für die Arbeitnehmer mit sich bringen,“
* **§ 111 Abs 1 Schlussteil Satz 1 ArbVG:** „binnen drei Tagen ab Kenntnisnahme beim Betriebsinhaber Einspruch erheben.“
* **§ 111 Abs 1 Schlussteil Satz 2 ArbVG:** „Diese Bestimmung gilt sinngemäß für Unternehmen der in § 40 Abs. 4 bezeichneten Art, wenn die Zahl der im Unternehmen beschäftigten Arbeitnehmer dauernd mehr als 400 beträgt und von der wirtschaftlichen Maßnahme mehr als 200 Arbeitnehmer betroffen sind.“
* **§ 111 Abs 2 ArbVG:** „Richtet sich der Einspruch des Betriebsrates gegen eine geplante Betriebsstillegung, so hat er für einen Zeitraum von längstens vier Wochen vom Tage der Mitteilung des Betriebsinhabers an den Betriebsrat gerechnet, aufschiebende Wirkung.“
* **§ 111 Abs 3 ArbVG:** „Kommt zwischen Betriebsinhaber und Betriebsrat binnen einer Woche ab Erhebung des Einspruches eine Einigung nicht zustande, so kann über einen binnen weiterer drei Tage von einem der Streitteile zu stellenden Antrag eine von den zuständigen kollektivvertragsfähigen Körperschaften der Arbeitgeber und Arbeitnehmer paritätisch besetzte Schlichtungskommission Schlichtungsverhandlungen einleiten.“
* **§ 111 Abs 4 Satz 2 ArbVG:** „Die Schlichtungskommission kann zur Beilegung der Streitigkeiten einen Schiedsspruch nur fällen, wenn die beiden Streitteile vorher die schriftliche Erklärung abgeben, daß sie sich dem Schiedsspruch unterwerfen.“
* **§ 111 Abs 5 ArbVG:** „Schiedssprüche sowie vor der Schlichtungskommission abgeschlossene Schriftliche Vereinbarungen gelten als Betriebsvereinbarungen im Sinne des § 29.“
* **§ 112 Abs 1 Satz 1 ArbVG:** „In Betrieben, in denen dauernd mehr als 400 Arbeitnehmer beschäftigt sind, kann der Betriebsrat gegen Maßnahmen im Sinne des § 111 Abs. 1“
* **§ 112 Abs 1 Z 1 ArbVG:** „binnen einer weiteren Woche einen Einspruch bei der Staatlichen Wirtschaftskommission erheben, wenn innerhalb von zwei Wochen ab Antragstellung bei der Schlichtungskommission eine Einigung oder ein Schiedsspruch nicht zustande kommt, oder“
* **§ 112 Abs 1 Z 2 Satz 1 ArbVG:** „wenn eine Schlichtungskommission im Sinne des § 111 Abs. 3 nicht errichtet ist und zwischen Betriebsrat und Betriebsinhaber binnen einer Woche ab Erhebung des Einspruches gemäß § 111 Abs. 1 eine Einigung nicht zustande kommt, binnen einer weiteren Woche über den Österreichischen Gewerkschaftsbund einen Einspruch bei der Staatlichen Wirtschaftskommission erheben, wenn es sich um eine Angelegenheit von gesamtwirtschaftlicher Bedeutung handelt.“
* **§ 112 Abs 3 Satz 2 ArbVG:** „Die Staatliche Wirtschaftskommission hat in Form eines Gutachtens festzustellen, ob der Einspruch berechtigt ist.“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz): zu § 111 und § 112 keine Rechtssätze unter der jeweiligen Norm. Entscheidungen der
Schlichtungskommission und der Staatlichen Wirtschaftskommission wurden nicht abgefragt.

## Spannungen

## Befunde

* **Schwellen (`arbvg_einspruch_schwellen`):** Einspruch ab dauernd 201 Arbeitnehmern (Unternehmen mit ferneren Betrieben ab 401 und
  mehr als 200 Betroffenen), Staatliche Wirtschaftskommission erst ab 401.
* **Schiedsspruch nur freiwillig (`arbvg_schiedsspruch_unterwerfung`):** Ohne vorherige schriftliche Unterwerfungserklärung beider
  Teile kann die Schlichtungskommission nicht entscheiden, nur vermitteln.
* **Aufschiebende Wirkung höchstens vier Wochen (`arbvg_aufschub_grenzen`):** ab der Mitteilung des Betriebsinhabers, nicht ab dem
  Einspruch; ohne Einspruchsrecht (Betrieb bis 200) oder bei verspätetem Einspruch gar nicht.

**Annahmen:** Die Einspruchsfrist von drei Tagen, die Wochen- und die weiteren Fristen werden nach §§ 32, 33 AVG (§ 169 ArbVG)
gezählt. Die aufschiebende Wirkung wird ohne Verschiebung an freien Tagen als Zeitraum von 28 Tagen nach der Mitteilung gerechnet
(Lesart). Die zwei Wochen ab Antragstellung des § 112 Abs 1 Z 1 werden wie die übrigen Wochenfristen nach § 33 Abs 2 AVG
verschoben (Lesart). Ob die Staatliche Wirtschaftskommission heute eingerichtet ist, wurde nicht am RIS nachgewiesen (Abs 4 nennt
Bundesministerien in der Fassung des Bundesministeriengesetzes 1973).

## Nicht modelliert

* @nicht-modelliert p111/abs4/satz1: Vermittlungsauftrag der Schlichtungskommission; Aufgabe ohne Entscheidungsfolge.
* @nicht-modelliert p112/abs2: Vermittlungsauftrag der Staatlichen Wirtschaftskommission; Aufgabe.
* @nicht-modelliert p112/abs3/satz1: Vorlagepflicht des Betriebsinhabers; Pflicht ohne Rechenfolge.
* @nicht-modelliert p112/abs4/satz1: Errichtung der Kommission bei Bundesministerien; Organisation, Fassung des Bundesministeriengesetzes 1973.
* @nicht-modelliert p112/abs4/satz2: Entsendung der übrigen Mitglieder; Organisation.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111, 112 ArbVG | `arbvg_einspruch_schwellen`, `arbvg_aufschub_grenzen`, `arbvg_einspruch_fristen`, `arbvg_schiedsspruch_unterwerfung`

namespace AustrianLawLean.ArbVG.Wirtschaftseinspruch111

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender fristEndeTage fristEndeWochen kalender2026 tagNr)

/-- Größe von Betrieb oder Unternehmen für den Einspruch. -/
structure Groesse where
  /-- Dauernd Beschäftigte des Betriebes. -/
  betrieb : Nat
  /-- Unternehmen der in § 40 Abs 4 bezeichneten Art: dauernd Beschäftigte im Unternehmen. -/
  unternehmen : Option Nat
  /-- Von der Maßnahme betroffene Arbeitnehmer. -/
  betroffene : Nat

/-- **§ 111 Abs 1:** Darf der Betriebsrat Einspruch erheben? Betrieb mit mehr als 200, sonst Unternehmen nach § 40 Abs 4 mit mehr als
    400 und mehr als 200 Betroffenen.
    @key 10008329/p111/abs1/satz1
    @key 10008329/p111/abs1/s1/satz2 -/
def einspruchGroesse (g : Groesse) : Bool :=
  200 < g.betrieb || (match g.unternehmen with | some n => 400 < n && 200 < g.betroffene | none => false)

/-- Maßnahme, gegen die Einspruch erhoben wird. -/
inductive Massnahme where
  /-- Betriebsänderung nach § 109 Abs 1. -/
  | betriebsaenderung
  /-- Andere wirtschaftliche Maßnahme mit wesentlichen Nachteilen. -/
  | andere (wesentlicheNachteile : Wertung)

/-- **§ 111 Abs 1 Z 1 und 2:** Ist die Maßnahme einspruchsfähig?
    @key 10008329/p111/abs1/z1
    @key 10008329/p111/abs1/z2 -/
def massnahmeFaehig : Massnahme → Wertung
  | .betriebsaenderung => ja
  | .andere n => n

/-- **§ 111 Abs 1:** Einspruchsrecht: Größe und Maßnahme.
    @key 10008329/p111/abs1/s1/satz1 -/
def einspruchRecht (g : Groesse) (m : Massnahme) : Wertung := und (ofBool (einspruchGroesse g)) (massnahmeFaehig m)

/-- Letzter Tag des Einspruchs: drei Tage ab Kenntnisnahme.
    @key 10008329/p169/t1 -/
def einspruchBis (k : Kalender) (kenntnis : Nat) : Nat := fristEndeTage k kenntnis 3

/-- Letzter Tag, an dem eine Einigung die Kommission überflüssig macht: eine Woche ab Erhebung des Einspruches. -/
def einigungBis (k : Kalender) (einspruch : Nat) : Nat := fristEndeWochen k einspruch 1

/-- Letzter Tag des Antrags an die Schlichtungskommission: drei Tage nach Ablauf der Einigungswoche.
    @key 10008329/p111/abs3 -/
def antragBis (k : Kalender) (einspruch : Nat) : Nat := fristEndeTage k (einigungBis k einspruch) 3

/-- **§ 111 Abs 2:** Aufschiebende Wirkung an diesem Tag? Nur wenn der Betriebsrat Einspruch erheben darf (Abs 1, die Stilllegung
    ist eine Betriebsänderung), rechtzeitig gegen eine geplante Stillegung Einspruch erhoben hat, und längstens vier Wochen ab der
    Mitteilung.
    @key 10008329/p111/abs2 -/
def aufschiebendeWirkung (k : Kalender) (g : Groesse) (stillegung : Bool) (kenntnis : Nat) (einspruch : Option Nat)
    (mitteilung tag : Nat) : Bool :=
  einspruchGroesse g && stillegung && (einspruch.map (fun e => decide (e ≤ einspruchBis k kenntnis))).getD false &&
    mitteilung ≤ tag && tag ≤ mitteilung + 28

/-- **§ 111 Abs 4 Satz 2:** Schiedsspruch nur nach vorheriger schriftlicher Unterwerfung beider Streitteile.
    @key 10008329/p111/abs4/satz2 -/
def schiedsspruchZulaessig (erklaerungBetriebsinhaber erklaerungBetriebsrat : Bool) : Bool :=
  erklaerungBetriebsinhaber && erklaerungBetriebsrat

/-- **§ 111 Abs 5:** Schiedsspruch und schriftliche Vereinbarung vor der Kommission gelten als Betriebsvereinbarung.
    @key 10008329/p111/abs5 -/
def giltAlsBetriebsvereinbarung (schiedsspruch vorDerKommissionSchriftlich : Bool) : Bool :=
  schiedsspruch || vorDerKommissionSchriftlich

/-- Stand der Schlichtung. -/
inductive Schlichtungsstand where
  /-- Kommission errichtet, Antrag gestellt, nach zwei Wochen Einigung oder Schiedsspruch. -/
  | beigelegt
  /-- Kommission errichtet, nach zwei Wochen ab Antragstellung weder Einigung noch Schiedsspruch. -/
  | zweiWochenErfolglos
  /-- Keine Kommission errichtet; binnen einer Woche ab Einspruch keine Einigung. -/
  | keineKommission (gesamtwirtschaftlicheBedeutung : Wertung)

/-- **§ 112 Abs 1:** Einspruch bei der Staatlichen Wirtschaftskommission: mehr als 400 Beschäftigte (Unternehmen nach § 40 Abs 4:
    mehr als 400 und mehr als 200 Betroffene) und eine der beiden Lagen.
    @key 10008329/p112/abs1/satz1
    @key 10008329/p112/abs1/z1
    @key 10008329/p112/abs1/z2/satz1
    @key 10008329/p112/abs1/z2/satz2 -/
def wirtschaftskommissionRecht (g : Groesse) (m : Massnahme) (s : Schlichtungsstand) : Wertung :=
  und (ofBool (400 < g.betrieb || (match g.unternehmen with | some n => 400 < n && 200 < g.betroffene | none => false)))
    (und (massnahmeFaehig m)
      (match s with
       | .beigelegt => nein
       | .zweiWochenErfolglos => ja
       | .keineKommission b => b))

/-- **§ 112 Abs 3:** Erst nach erfolgloser Einigung das Gutachten über die Berechtigung.
    @key 10008329/p112/abs3/satz2 -/
def gutachtenZuErstatten (einigung : Bool) : Bool := !einigung

/-- **§ 112 Abs 1 Z 1:** Letzter Tag der zwei Wochen ab Antragstellung bei der Schlichtungskommission. -/
def schlichtungZweiWochenBis (k : Kalender) (antrag : Nat) : Nat := fristEndeWochen k antrag 2

/-- **§ 112 Abs 1 Z 1:** Letzter Tag des Einspruches bei der Staatlichen Wirtschaftskommission: eine weitere Woche.
    @key 10008329/p112/abs1/z1 -/
def swkEinspruchBisMitKommission (k : Kalender) (antrag : Nat) : Nat := fristEndeWochen k (schlichtungZweiWochenBis k antrag) 1

/-- **§ 112 Abs 1 Z 2:** Ohne errichtete Schlichtungskommission: eine Woche ab Erhebung des Einspruches ohne Einigung, dann eine
    weitere Woche.
    @key 10008329/p112/abs1/z2/satz1 -/
def swkEinspruchBisOhneKommission (k : Kalender) (einspruch : Nat) : Nat := fristEndeWochen k (einigungBis k einspruch) 1

/-! ## Grenzfälle -/

/-- **Satz (Schwellen):** 200 Beschäftigte nicht, 201 ja; Unternehmen 401 mit 201 Betroffenen ja, mit 200 nicht; Kommission erst ab
    401. -/
theorem arbvg_einspruch_schwellen :
    einspruchGroesse ⟨200, none, 500⟩ = false ∧ einspruchGroesse ⟨201, none, 0⟩ = true ∧
    einspruchGroesse ⟨100, some 401, 201⟩ = true ∧ einspruchGroesse ⟨100, some 401, 200⟩ = false ∧
    einspruchGroesse ⟨100, some 400, 201⟩ = false ∧
    wirtschaftskommissionRecht ⟨400, none, 0⟩ .betriebsaenderung .zweiWochenErfolglos = nein ∧
    wirtschaftskommissionRecht ⟨401, none, 0⟩ .betriebsaenderung .zweiWochenErfolglos = ja ∧
    wirtschaftskommissionRecht ⟨401, none, 0⟩ .betriebsaenderung .beigelegt = nein ∧
    wirtschaftskommissionRecht ⟨401, none, 0⟩ .betriebsaenderung (.keineKommission offen) = offen := by decide

/-- **Satz (Maßnahme):** Ohne wesentliche Nachteile nur die Betriebsänderung. -/
theorem arbvg_massnahme_faelle :
    einspruchRecht ⟨300, none, 0⟩ .betriebsaenderung = ja ∧ einspruchRecht ⟨300, none, 0⟩ (.andere nein) = nein ∧
    einspruchRecht ⟨300, none, 0⟩ (.andere offen) = offen ∧ einspruchRecht ⟨100, none, 0⟩ .betriebsaenderung = nein := by
  decide

/-- **Satz (§ 111 Abs 2):** Am 28. Tag nach der Mitteilung noch, am 29. nicht mehr; ohne Stillegung, ohne Einspruch, bei
    verspätetem Einspruch oder in einem Betrieb mit 100 Leuten nie. -/
theorem arbvg_aufschub_grenzen :
    aufschiebendeWirkung kalender2026 ⟨300, none, 0⟩ true (tagNr 2026 4 1) (some (tagNr 2026 4 7)) 100 128 = true ∧
    aufschiebendeWirkung kalender2026 ⟨300, none, 0⟩ true (tagNr 2026 4 1) (some (tagNr 2026 4 7)) 100 129 = false ∧
    aufschiebendeWirkung kalender2026 ⟨300, none, 0⟩ false (tagNr 2026 4 1) (some (tagNr 2026 4 7)) 100 110 = false ∧
    aufschiebendeWirkung kalender2026 ⟨300, none, 0⟩ true (tagNr 2026 4 1) none 100 110 = false ∧
    aufschiebendeWirkung kalender2026 ⟨300, none, 0⟩ true (tagNr 2026 4 1) (some (tagNr 2026 4 8)) 100 110 = false ∧
    aufschiebendeWirkung kalender2026 ⟨100, none, 0⟩ true (tagNr 2026 4 1) (some (tagNr 2026 4 7)) 100 110 = false := by
  decide +kernel

/-- **Satz (§ 112 Abs 1):** Antrag an die Schlichtungskommission am Freitag, 17. April 2026: die zwei Wochen enden am Montag,
    4. Mai (1. Mai Feiertag), der Einspruch bei der Staatlichen Wirtschaftskommission ist bis 11. Mai möglich. Ohne Kommission:
    Einspruch am 7. April, Einigungswoche bis 14. April, Einspruch bis 21. April. -/
theorem arbvg_wirtschaftskommission_fristen :
    schlichtungZweiWochenBis kalender2026 (tagNr 2026 4 17) = tagNr 2026 5 4 ∧
    swkEinspruchBisMitKommission kalender2026 (tagNr 2026 4 17) = tagNr 2026 5 11 ∧
    swkEinspruchBisOhneKommission kalender2026 (tagNr 2026 4 7) = tagNr 2026 4 21 := by decide +kernel

/-- **Satz (Fristen, § 169):** Kenntnis am Mittwoch, 1. April 2026: Einspruch bis Dienstag, 7. April (der 4. ist Samstag, 6. April
    Ostermontag); Einigung bis 14. April, Antrag bis Freitag, 17. April. -/
theorem arbvg_einspruch_fristen :
    einspruchBis kalender2026 (tagNr 2026 4 1) = tagNr 2026 4 7 ∧
    einigungBis kalender2026 (tagNr 2026 4 7) = tagNr 2026 4 14 ∧
    antragBis kalender2026 (tagNr 2026 4 7) = tagNr 2026 4 17 := by decide +kernel

/-- **Satz (§ 111 Abs 4):** Ein Teil allein genügt nicht; die Folge ist eine Betriebsvereinbarung. -/
theorem arbvg_schiedsspruch_unterwerfung :
    schiedsspruchZulaessig true true = true ∧ schiedsspruchZulaessig true false = false ∧
    giltAlsBetriebsvereinbarung false true = true ∧ gutachtenZuErstatten false = true := by decide

/-- **Satz (§ 112 Abs 1 Z 2 Satz 2):** Unternehmen: mehr als 400 Beschäftigte und mehr als 200 Betroffene, je beidseitig. -/
theorem arbvg_kommission_unternehmen :
    wirtschaftskommissionRecht ⟨0, some 401, 201⟩ .betriebsaenderung .zweiWochenErfolglos = ja ∧
    wirtschaftskommissionRecht ⟨0, some 400, 201⟩ .betriebsaenderung .zweiWochenErfolglos = nein ∧
    wirtschaftskommissionRecht ⟨0, some 401, 200⟩ .betriebsaenderung .zweiWochenErfolglos = nein := by decide

/-- **Satz (§ 111 Abs 1, 2 und 5):** Ohne freie Tage endet die Einspruchsfrist am dritten Tag; die aufschiebende Wirkung beginnt am
    Tag der Mitteilung; ohne Schiedsspruch und Vereinbarung keine Betriebsvereinbarung. -/
theorem arbvg_einspruch_weitere :
    einspruchBis kalender2026 (tagNr 2026 4 13) = tagNr 2026 4 16 ∧
    aufschiebendeWirkung kalender2026 ⟨201, none, 0⟩ true 90 (some 91) 100 100 = true ∧
    aufschiebendeWirkung kalender2026 ⟨201, none, 0⟩ true 90 (some 91) 100 99 = false ∧
    giltAlsBetriebsvereinbarung true false = true ∧ giltAlsBetriebsvereinbarung false false = false := by decide +kernel


end AustrianLawLean.ArbVG.Wirtschaftseinspruch111
