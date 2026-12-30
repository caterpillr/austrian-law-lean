import AustrianLawLean.AVRAG.Familienhospiz14a

/-!
# Pflegekarenz und Pflegeteilzeit (§§ 14c, 14d AVRAG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Arbeitsvertragsrechts-Anpassungsgesetz (Gesetzesnummer `10008872`): § 14c (`NOR40255844`), § 14d
(`NOR40255845`). Die Fassung zum 1. Juli 2027 ist wortgleich.

Zitate:
* **§ 14c Abs 1 Satz 1 AVRAG** (Auszug): „Arbeitnehmer/innen und Arbeitgeber/innen können, sofern das Arbeitsverhältnis ununterbrochen drei Monate gedauert hat, schriftlich eine
  Pflegekarenz … eines/einer nahen Angehörigen im Sinne des § 14a, dem/der zum Zeitpunkt des Antritts der Pflegekarenz Pflegegeld ab der Stufe 3 … gebührt, für die Dauer von
  mindestens einem Monat bis zu drei Monaten vereinbaren.“
* **§ 14c Abs 1 Satz 4 AVRAG:** „Die Vereinbarung der Pflegekarenz ist auch für die Pflege und Betreuung von demenziell erkrankten oder minderjährigen nahen Angehörigen
  zulässig, sofern diesen zum Zeitpunkt des Antritts der Pflegekarenz Pflegegeld ab der Stufe 1 zusteht.“
* **§ 14c Abs 4a Satz 1 AVRAG:** „Unbeschadet der Bestimmungen des Abs. 1 hat der/die Arbeitnehmer/in einen Anspruch auf Pflegekarenz von bis zu zwei Wochen, wenn er/sie zum
  Zeitpunkt des Antritts der Pflegekarenz in einem Betrieb … mit mehr als fünf Arbeitnehmer/innen beschäftigt ist.“
* **§ 14d Abs 1 Satz 2 AVRAG:** „Die in der Pflegeteilzeit vereinbarte wöchentliche Normalarbeitszeit darf zehn Stunden nicht unterschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Annahmen

* Ob die drei Monate des Abs 1 auch für den Rechtsanspruch des Abs 4a gelten („sinngemäß“), sagt der Wortlaut nicht: unter drei Monaten ist der Anspruch `offen`.
* Ob der erweiterte Angehörigenkreis des § 14a Abs 1 Satz 2 auch hier nahe Angehörige im Sinne des § 14a sind, sagt der Wortlaut nicht: `offen`.

## Nicht modelliert

* @nicht-modelliert 10008872/p14c/abs2/satz1: Inhalt der Vereinbarung (Beginn und Dauer).
* @nicht-modelliert 10008872/p14c/abs2/satz2: Rücksicht auf Interessen und Betrieb; offene Wertung.
* @nicht-modelliert 10008872/p14c/abs2/satz3: Betriebsrat.
* @nicht-modelliert 10008872/p14c/abs2/satz4: Begründung der Ablehnung.
* @nicht-modelliert 10008872/p14c/abs4/satz1: Saisonbetrieb.
* @nicht-modelliert 10008872/p14c/abs4/satz2: Zusammenrechnung im Saisonbetrieb.
* @nicht-modelliert 10008872/p14c/abs4a/satz2: Zählung der Beschäftigten nach § 15h Abs 3 MSchG.
* @nicht-modelliert 10008872/p14c/abs4a/satz3: Pflicht zur Mitteilung des Beginns.
* @nicht-modelliert 10008872/p14c/abs4a/satz4: Bescheinigung binnen einer Woche.
* @nicht-modelliert 10008872/p14c/abs4a/satz7: sinngemäße Anwendung der Abs 1 bis 4.
* @nicht-modelliert 10008872/p14c/abs5: Verweis auf § 11 Abs 2 bis 4.
* @nicht-modelliert 10008872/p14d/abs2/satz1: Inhalt der Vereinbarung.
* @nicht-modelliert 10008872/p14d/abs2/satz2: Betriebsrat.
* @nicht-modelliert 10008872/p14d/abs2/satz3: Begründung der Ablehnung.
* @nicht-modelliert 10008872/p14d/abs2/satz4: keine Änderung des Ausmaßes.
* @nicht-modelliert 10008872/p14d/abs4: Sonderzahlungen.
* @nicht-modelliert 10008872/p14d/abs4a/satz2: Zählung der Beschäftigten.
* @nicht-modelliert 10008872/p14d/abs4a/satz3: Mitteilung.
* @nicht-modelliert 10008872/p14d/abs4a/satz4: Bescheinigung.
* @nicht-modelliert 10008872/p14d/abs4a/satz6: Anrechnung wie bei der Pflegekarenz.
* @nicht-modelliert 10008872/p14d/abs4a/satz7: sinngemäße Anwendung.
* @nicht-modelliert 10008872/p14d/abs5: Verweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14c, 14d AVRAG (Pflegekarenz und Pflegeteilzeit: Vereinbarung, Anspruch, Dauer, Rückkehr) | `pflegekarenz_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.AVRAG.Pflegekarenz14c

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVRAG.Familienhospiz14a (Kreis)

/-- **§ 14c Abs 1 Satz 1:** Für wen die Karenz vereinbart werden kann (nahe Angehörige im Sinne des § 14a).
    @key 10008872/p14c/abs1/satz1 -/
def angehoerig : Kreis → Wertung
  | .urlg16 => .ja
  | .erweitert => .offen
  | .andere => .nein

/-- **§ 14c Abs 1 Satz 1 und 4:** Pflegegeld beim Antritt: ab Stufe 3, bei Demenz oder Minderjährigen ab Stufe 1.
    @key 10008872/p14c/abs1/satz1
    @key 10008872/p14c/abs1/satz4 -/
def stufeReicht (stufe : Nat) (demenzOderMinderjaehrig : Bool) : Bool := decide (3 ≤ stufe) || (demenzOderMinderjaehrig && decide (1 ≤ stufe))

/-- **§ 14c Abs 1 Satz 1:** Die Vereinbarung ist möglich (nicht erzwingbar): drei Monate Arbeitsverhältnis, Pflegegeldstufe, naher Angehöriger.
    @key 10008872/p14c/abs1/satz1 -/
def vereinbarungMoeglich (monateDienst : Nat) (stufe : Nat) (demenzOderMinderjaehrig : Bool) (k : Kreis) : Wertung :=
  if decide (3 ≤ monateDienst) && stufeReicht stufe demenzOderMinderjaehrig then angehoerig k else .nein

/-- **§ 14c Abs 4a Satz 1, § 14d Abs 4a Satz 1:** Rechtsanspruch auf zunächst bis zu zwei Wochen: mehr als fünf Beschäftigte im Betrieb.
    @key 10008872/p14c/abs4a/satz1
    @key 10008872/p14d/abs4a/satz1 -/
def rechtsanspruch (beschaeftigte monateDienst stufe : Nat) (demenzOderMinderjaehrig : Bool) (k : Kreis) : Wertung :=
  if decide (5 < beschaeftigte) && stufeReicht stufe demenzOderMinderjaehrig then
    (if decide (3 ≤ monateDienst) then angehoerig k else match angehoerig k with | .nein => .nein | _ => .offen)
  else .nein

/-- **§ 14c Abs 4a Satz 1 und 5, § 14d Abs 4a Satz 1 und 5:** Wochen des Rechtsanspruchs: zwei, weitere zwei, wenn keine Vereinbarung zustande kommt.
    @key 10008872/p14c/abs4a/satz5
    @key 10008872/p14d/abs4a/satz5 -/
def rechtsanspruchWochen (vereinbart : Bool) : Nat := if vereinbart then 2 else 4

/-- **§ 14c Abs 4a Satz 6:** Die Zeiten des Rechtsanspruchs werden auf die Dauer der vereinbarten Karenz angerechnet (höchstens drei Monate insgesamt).
    @key 10008872/p14c/abs4a/satz6 -/
def angerechnet (rechtsanspruchWochenVerbraucht restWochenVereinbar : Nat) : Nat := restWochenVereinbar - rechtsanspruchWochenVerbraucht

/-- **§ 14c Abs 1 Satz 1, § 14d Abs 1 Satz 1:** Dauer der Vereinbarung: ein bis drei Monate.
    @key 10008872/p14d/abs1/satz1 -/
def dauerZulaessig (monate : Nat) : Bool := decide (1 ≤ monate) && decide (monate ≤ 3)

/-- **§ 14d Abs 1 Satz 2:** Mindestens zehn Stunden in der Woche.
    @key 10008872/p14d/abs1/satz2 -/
def teilzeitStundenZulaessig (stundenWoche : Nat) : Bool := decide (10 ≤ stundenWoche)

/-- **§ 14c Abs 1 Satz 2 und 3, § 14d Abs 1 Satz 3 und 4:** Je Angehörigem nur einmal, außer einmalig bei Erhöhung um mindestens eine Pflegegeldstufe.
    @key 10008872/p14c/abs1/satz2
    @key 10008872/p14c/abs1/satz3
    @key 10008872/p14d/abs1/satz3
    @key 10008872/p14d/abs1/satz4 -/
def erneutVereinbar (bisherVereinbarungen : Nat) (stufeErhoeht : Bool) : Bool :=
  decide (bisherVereinbarungen = 0) || (decide (bisherVereinbarungen = 1) && stufeErhoeht)

/-- **§ 14c Abs 1 Satz 5, § 14d Abs 1 Satz 5:** Wer Karenz angetreten hat, kann für dieselbe Person keine Teilzeit vereinbaren und umgekehrt.
    @key 10008872/p14c/abs1/satz5
    @key 10008872/p14d/abs1/satz5 -/
def wechselZulaessig (andereSchonAngetreten dieselbePerson : Bool) : Bool := !(andereSchonAngetreten && dieselbePerson)

/-- **§ 14c Abs 3, § 14d Abs 3:** Vorzeitige Rückkehr frühestens zwei Wochen nach der Meldung, bei Heimaufnahme, dauerhafter Übernahme durch andere oder Tod.
    @key 10008872/p14c/abs3/satz1
    @key 10008872/p14c/abs3/z1
    @key 10008872/p14c/abs3/z2
    @key 10008872/p14c/abs3/z3
    @key 10008872/p14c/abs3/s1/satz1
    @key 10008872/p14c/abs3/s1/satz2
    @key 10008872/p14d/abs3/satz1
    @key 10008872/p14d/abs3/z1
    @key 10008872/p14d/abs3/z2
    @key 10008872/p14d/abs3/z3
    @key 10008872/p14d/abs3/s1/satz1
    @key 10008872/p14d/abs3/s1/satz2 -/
def rueckkehrFruehestensNachTagen (heim dauerhaftUebernommen tod : Bool) : Option Nat := if heim || dauerhaftUebernommen || tod then some 14 else none

/-- Beispiele für alle Funktionen. -/
theorem pflegekarenz_beispiele :
    vereinbarungMoeglich 3 3 false .urlg16 = .ja ∧ vereinbarungMoeglich 2 3 false .urlg16 = .nein ∧ vereinbarungMoeglich 12 2 false .urlg16 = .nein ∧
    vereinbarungMoeglich 12 1 true .urlg16 = .ja ∧ vereinbarungMoeglich 12 0 true .urlg16 = .nein ∧ vereinbarungMoeglich 12 4 false .erweitert = .offen ∧
    rechtsanspruch 6 12 3 false .urlg16 = .ja ∧ rechtsanspruch 5 12 3 false .urlg16 = .nein ∧ rechtsanspruch 6 1 3 false .urlg16 = .offen ∧
    vereinbarungMoeglich 12 3 false .andere = .nein ∧
    rechtsanspruch 6 3 3 false .urlg16 = .ja ∧ rechtsanspruch 6 2 3 false .urlg16 = .offen ∧ rechtsanspruch 6 12 1 true .urlg16 = .ja ∧
    rechtsanspruch 6 12 3 false .erweitert = .offen ∧ rechtsanspruch 6 1 3 false .erweitert = .offen ∧ rechtsanspruch 6 1 3 false .andere = .nein ∧
    dauerZulaessig 0 = false ∧ dauerZulaessig 3 = true ∧ teilzeitStundenZulaessig 10 = true ∧
    rueckkehrFruehestensNachTagen false true false = some 14 ∧ rueckkehrFruehestensNachTagen false false true = some 14 ∧
    rechtsanspruchWochen true = 2 ∧ rechtsanspruchWochen false = 4 ∧ angerechnet 4 12 = 8 ∧
    dauerZulaessig 1 = true ∧ dauerZulaessig 4 = false ∧ teilzeitStundenZulaessig 9 = false ∧
    erneutVereinbar 0 false = true ∧ erneutVereinbar 1 true = true ∧ erneutVereinbar 1 false = false ∧ erneutVereinbar 2 true = false ∧
    wechselZulaessig true true = false ∧ wechselZulaessig false true = true ∧ wechselZulaessig true false = true ∧ rueckkehrFruehestensNachTagen true false false = some 14 ∧ rueckkehrFruehestensNachTagen false false false = none := by
  decide

end AustrianLawLean.AVRAG.Pflegekarenz14c
