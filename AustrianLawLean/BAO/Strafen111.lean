import AustrianLawLean.FinStrG.Zeugen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zwangs-, Ordnungs- und Mutwillensstrafen (§§ 111 bis 112a BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026 und Fassung ab 1. Jänner 2027, CC BY 4.0, Bundesabgabenordnung
(Gesetzesnummer `10003940`): § 111 (`NOR40263544`, bis 31. 12. 2026; `NOR40274638`, ab 2027), § 112 (`NOR40093316`),
§ 112a (`NOR40093317`, bis 31. 12. 2026; `NOR40274639`, ab 2027).

Zitate:
* **§ 111 Abs 1 und 2 BAO:** „Die Abgabenbehörden sind berechtigt, die Befolgung ihrer Anordnungen zur Erbringung von Leistungen, die sich wegen ihrer besonderen Beschaffenheit durch einen Dritten nicht bewerkstelligen lassen, durch Verhängung einer Zwangsstrafe zu erzwingen.“ „Zu solchen Leistungen gehört auch die elektronische Übermittlung von Anbringen und Unterlagen, wenn eine diesbezügliche Verpflichtung besteht.“ (nur bis 2026) „Bevor eine Zwangsstrafe festgesetzt wird, muß der Verpflichtete unter Androhung der Zwangsstrafe mit Setzung einer angemessenen Frist zur Erbringung der von ihm verlangten Leistung aufgefordert werden. Die Aufforderung und die Androhung müssen schriftlich erfolgen, außer wenn Gefahr im Verzug ist.“
* **§ 111 Abs 3 BAO:** „Die einzelne Zwangsstrafe darf den Betrag von 5 000 Euro nicht übersteigen.“
* **§ 112 Abs 1, 3 und 4 BAO:** „Das Organ einer Abgabenbehörde, das eine Amtshandlung leitet, hat für die Aufrechterhaltung der Ordnung und für die Wahrung des Anstandes zu sorgen.“ „Die gleiche Ordnungsstrafe kann die Abgabenbehörde gegen Personen verhängen, die sich in schriftlichen Eingaben einer beleidigenden Schreibweise bedienen.“ „Die Verhängung einer Ordnungsstrafe schließt die strafgerichtliche Verfolgung wegen derselben Handlung nicht aus.“
* **§ 112a BAO** (bis 31. 12. 2026) und **§ 112a Abs 1 BAO** (ab 2027): „Gegen Personen, die offenbar mutwillig die Tätigkeit der Abgabenbehörde in Anspruch nehmen oder in der Absicht der Verschleppung der Angelegenheit unrichtige Angaben machen, kann die Abgabenbehörde eine Mutwillensstrafe bis 700 Euro verhängen.“
* **§ 112a Abs 2 BAO** (ab 1. 1. 2027): „Gegen Personen, die ein Anbringen entgegen der ausdrücklichen Verpflichtung zur elektronischen Übermittlung zwar auf einem gemäß § 85 zugelassenen Weg aber nicht elektronisch übermitteln, kann die Abgabenbehörde im Wiederholungsfall eine Mutwillensstrafe bis 700 Euro verhängen. Bevor eine Mutwillensstrafe festgesetzt wird, muss der Verpflichtete unter Androhung der Mutwillensstrafe im Wiederholungsfall schriftlich zur Einhaltung seiner Verpflichtung aufgefordert worden sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 112 Abs 2 und 5 (Ermahnung, Ordnungsstrafe, Disziplinaranzeige) und den Höchstbetrag der Zwangsstrafe rechnet
`FinStrG.Zeugen`; hier werden beide verwendet. Die Zwangsstrafe wegen Ausbleibens nach § 91 Abs 3 steht dort
(`BAO.Bescheid91`).

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §111`) am 26. Dezember 2026; gelesen wurden die ersten zehn von 89 Treffern. Zu
§§ 112 und 112a wurde nichts eigens abgefragt.

* VwGH Ra 2023/13/0017 (ECLI:AT:VWGH:2024:RA2023130017.L07): »Der Zweck der Zwangsstrafe liegt nicht in der Bestrafung einer Person«.
* VwGH Ra 2023/13/0017 (ECLI:AT:VWGH:2024:RA2023130017.L01): »ist daher zu prüfen, ob derartige gesetzliche Befugnisse vorliegen und ob allenfalls Verweigerungsrechte der Anordnung der Behörde entgegenstehen«.
* VwGH Ra 2026/16/0055 (ECLI:AT:VWGH:2026:RA2026160055.L04): »Die Strittigkeit des Bestehens einer Abgabepflicht steht der Verhängung einer Zwangsstrafe nicht entgegen«.

## Befunde

* **Vor jeder Zwangsstrafe braucht es eine Aufforderung mit angemessener Frist und Androhung; mehr als 5 000 Euro darf eine einzelne Strafe nie betragen (`bao_zwangsstrafe_nur_nach_androhung`, `bao_zwangsstrafe_grenze`).**
* **Ab 1. Jänner 2027 droht für das wiederholte Nicht-elektronisch-Einreichen eine Mutwillensstrafe bis 700 Euro (`bao_elektronisch_2027`).**

## Annahmen und Lesarten

* Ob die Androhung einen Betrag nennen muss, ist offen: Der VwGH hat es in einem Disziplinarfall verlangt (90/09/0181); ohne
  Betrag antwortet das Modell `offen`, ebenso bei mehr als angedroht.
* Ob eine Frist angemessen ist und ob eine Leistung durch Dritte erbracht werden kann, sind Wertungen.
* Die Mutwillensstrafe und die Ordnungsstrafe wegen Schreibweise sind Ermessen: Das Modell sagt, ob die Behörde sie bis zum
  Höchstbetrag verhängen darf, nicht, ob sie es tut.

## Nicht modelliert

@nicht-modelliert p112/abs1: Aufgabe des Amtsorgans ohne eigene Rechtsfolge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111, 112, 112a BAO (Zwangsstrafe, Ordnungsstrafe für Schreibweise, Mutwillensstrafe) | `bao_zwangsstrafe_nur_nach_androhung`, `bao_zwangsstrafe_grenze`, `bao_elektronisch_2027`, `bao_ordnungsstrafe_stufen`

namespace AustrianLawLean.BAO.Strafen111

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FinStrG.Zeugen (Androhung zwangsstrafeHoechstens)

/-- Die beiden Fassungen: bis 31. Dezember 2026 und ab 1. Jänner 2027. -/
inductive Fassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-! ## Zwangsstrafe (§ 111) -/

/-- § 111 Abs 1 Satz 1: Lässt sich die Anordnung durch Zwangsstrafe durchsetzen? Nur wenn eine gesetzliche Befugnis besteht und
    die Leistung sich durch Dritte nicht erbringen lässt.
    @key 10003940/p111/abs1/satz1 -/
def erzwingbar (befugnis durchDritteErsetzbar : Wertung) : Wertung :=
  Wertung.und befugnis (Wertung.nicht durchDritteErsetzbar)

/-- § 111 Abs 1 Satz 2 (bis 2026): Gehört die elektronische Übermittlung zu den erzwingbaren Leistungen? Wenn dazu eine
    Verpflichtung besteht. Ab 2027 fehlt der Satz, und was Satz 1 dazu sagt, bleibt offen (`none`).
    @key 10003940/p111/abs1/satz2 -/
def elektronischeUebermittlungErzwingbar (f : Fassung) (verpflichtet : Bool) : Option Bool :=
  if f == .bis2026 && verpflichtet then some true else none

/-- Was der Festsetzung vorausging. -/
structure Aufforderung where
  angedroht : Androhung
  angemesseneFrist : Wertung
  schriftlich : Bool
  gefahrImVerzug : Bool
  deriving DecidableEq, Repr

/-- § 111 Abs 2 und 3: Darf eine Zwangsstrafe von `euro` festgesetzt werden? Nach Androhung mit angemessener Frist,
    schriftlich außer bei Gefahr im Verzug, höchstens 5 000 Euro. Wie in `FinStrG.Zeugen` bleibt eine Androhung ohne Betrag und
    eine höhere als die angedrohte Strafe offen (VwGH 90/09/0181).
    @key 10003940/p111/abs2/satz1
    @key 10003940/p111/abs2/satz2
    @key 10003940/p111/abs3 -/
def festsetzungZulaessig (a : Aufforderung) (euro : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool ((a.schriftlich || a.gefahrImVerzug) && decide (euro ≤ zwangsstrafeHoechstens))) <|
    Wertung.und a.angemesseneFrist <| match a.angedroht with
      | .keine => .nein
      | .ohneBetrag => .offen
      | .mitBetrag b => if euro ≤ b then .ja else .offen

/-- Eine ordentliche Aufforderung. -/
def musterAufforderung : Aufforderung := ⟨.mitBetrag 5001, .ja, true, false⟩

theorem bao_zwangsstrafe_beispiele :
    erzwingbar .ja .nein = .ja ∧ erzwingbar .nein .nein = .nein ∧ erzwingbar .ja .ja = .nein ∧ erzwingbar .ja .offen = .offen ∧
    elektronischeUebermittlungErzwingbar .bis2026 true = some true ∧ elektronischeUebermittlungErzwingbar .bis2026 false = none ∧
    elektronischeUebermittlungErzwingbar .ab2027 true = none ∧
    festsetzungZulaessig { musterAufforderung with schriftlich := false } 500 = .nein ∧
    festsetzungZulaessig { musterAufforderung with schriftlich := false, gefahrImVerzug := true } 500 = .ja ∧
    festsetzungZulaessig { musterAufforderung with angemesseneFrist := .nein } 500 = .nein ∧
    festsetzungZulaessig { musterAufforderung with angemesseneFrist := .offen } 500 = .offen ∧
    festsetzungZulaessig { musterAufforderung with angedroht := .ohneBetrag } 500 = .offen ∧
    festsetzungZulaessig { musterAufforderung with angedroht := .mitBetrag 500 } 500 = .ja ∧
    festsetzungZulaessig { musterAufforderung with angedroht := .mitBetrag 500 } 501 = .offen ∧
    festsetzungZulaessig { musterAufforderung with angedroht := .keine } 500 = .nein := by
  decide

/-- **Befund (§ 111 Abs 3):** 5 000 Euro sind noch zulässig, ein Euro mehr nicht. -/
theorem bao_zwangsstrafe_grenze :
    festsetzungZulaessig musterAufforderung 5000 = .ja ∧ festsetzungZulaessig musterAufforderung 5001 = .nein := by
  decide

/-- **Satz (§ 111 Abs 2):** Ohne Androhung keine Zwangsstrafe, in keiner Höhe. -/
theorem bao_zwangsstrafe_nur_nach_androhung (a : Aufforderung) (euro : Nat) (h : a.angedroht = .keine) :
    festsetzungZulaessig a euro = .nein := by
  cases hf : a.angemesseneFrist <;> cases hs : (a.schriftlich || a.gefahrImVerzug) && decide (euro ≤ zwangsstrafeHoechstens) <;>
    simp [festsetzungZulaessig, h, hf, hs, Wertung.ofBool, Wertung.und]

/-! ## Ordnungsstrafe (§ 112) -/

/-- § 112 Abs 3: Höchstbetrag der Ordnungsstrafe für beleidigende Schreibweise in Eingaben; ohne sie keine (`none`).
    @key 10003940/p112/abs3 -/
def schreibweiseStrafeBis (beleidigend : Bool) : Option Nat := if beleidigend then some 700 else none

/-- § 112 Abs 4: Ist die strafgerichtliche Verfolgung noch möglich? Ja, soweit die Handlung strafbar ist, auch wenn schon eine
    Ordnungsstrafe verhängt wurde.
    @key 10003940/p112/abs4 -/
def gerichtlichVerfolgbar (_ordnungsstrafeVerhaengt strafbar : Bool) : Bool := strafbar

/-- **Befund (§ 112):** Ermahnen, androhen, dann bis 700 Euro oder Anzeige an die Disziplinarbehörde; die Strafverfolgung bleibt.
    @key 10003940/p112/abs2
    @key 10003940/p112/abs5 -/
theorem bao_ordnungsstrafe_stufen :
    AustrianLawLean.FinStrG.Zeugen.ordnungsstrafe ⟨true, true, false⟩ = .strafeBis 700 ∧
    AustrianLawLean.FinStrG.Zeugen.ordnungsstrafe ⟨true, true, true⟩ = .anzeige ∧
    schreibweiseStrafeBis true = some 700 ∧ schreibweiseStrafeBis false = none ∧
    gerichtlichVerfolgbar true true = true ∧ gerichtlichVerfolgbar false true = true ∧
    gerichtlichVerfolgbar true false = false := by
  decide

/-! ## Mutwillensstrafe (§ 112a) -/

/-- Höchstbetrag der Mutwillensstrafe in Euro. -/
def mutwillensstrafeHoechstens : Nat := 700

/-- § 112a (Abs 1 ab 2027): Darf eine Mutwillensstrafe von `euro` verhängt werden? Bei offenbar mutwilliger Inanspruchnahme oder
    unrichtigen Angaben in Verschleppungsabsicht, höchstens 700 Euro.
    @key 10003940/p112a/t1 -/
def mutwillensstrafeZulaessig (mutwillig verschleppungsFalschangaben : Wertung) (euro : Nat) : Wertung :=
  Wertung.und (Wertung.oder mutwillig verschleppungsFalschangaben) (Wertung.ofBool (decide (euro ≤ mutwillensstrafeHoechstens)))

/-- Die Voraussetzungen der Mutwillensstrafe für nicht elektronisch übermittelte Anbringen (ab 2027). -/
structure Papierfall where
  verpflichtetElektronisch : Bool
  zugelassenerWeg : Bool
  elektronisch : Bool
  wiederholung : Bool
  /-- Vorher schriftlich unter Androhung der Strafe im Wiederholungsfall aufgefordert. -/
  vorherAufgefordert : Bool
  deriving DecidableEq, Repr

/-- § 112a Abs 2 (ab 2027): Darf die Strafe von `euro` verhängt werden? Bis 2026 gibt es die Regel nicht (`none`). -/
def elektronischStrafeZulaessig (f : Fassung) (p : Papierfall) (euro : Nat) : Option Bool :=
  match f with
  | .bis2026 => none
  | .ab2027 => some (p.verpflichtetElektronisch && p.zugelassenerWeg && !p.elektronisch && p.wiederholung &&
      p.vorherAufgefordert && decide (euro ≤ mutwillensstrafeHoechstens))

/-- Ein Wiederholungsfall nach schriftlicher Aufforderung. -/
def musterPapierfall : Papierfall := ⟨true, true, false, true, true⟩

/-- **Befund (ab 2027):** Alle Voraussetzungen müssen zusammenkommen; die Grenze liegt bei 700 Euro. -/
theorem bao_elektronisch_2027 :
    elektronischStrafeZulaessig .bis2026 musterPapierfall 100 = none ∧
    elektronischStrafeZulaessig .ab2027 musterPapierfall 700 = some true ∧
    elektronischStrafeZulaessig .ab2027 musterPapierfall 701 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with verpflichtetElektronisch := false } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with zugelassenerWeg := false } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with elektronisch := true } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with wiederholung := false } 100 = some false ∧
    elektronischStrafeZulaessig .ab2027 { musterPapierfall with vorherAufgefordert := false } 100 = some false := by
  decide

theorem bao_mutwillen_beispiele :
    mutwillensstrafeZulaessig .ja .nein 700 = .ja ∧ mutwillensstrafeZulaessig .nein .ja 1 = .ja ∧
    mutwillensstrafeZulaessig .ja .nein 701 = .nein ∧ mutwillensstrafeZulaessig .nein .nein 100 = .nein ∧
    mutwillensstrafeZulaessig .offen .nein 100 = .offen := by
  decide

end AustrianLawLean.BAO.Strafen111
