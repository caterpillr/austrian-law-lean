import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: barrierefreie Gestaltung von Bauwerken (§ 31)

Keine Rechtsauskunft. Siehe README.

Fassungen (RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000726): § 31 `LOO40013721` (1. Juli 2013 bis 31. August 2021),
`LOO40022292` (seit 1. September 2021, Fassung am 31. Dezember 2026) und die bereits kundgemachte Fassung `LOO40027202` (ab 1. März 2027,
LGBl. Nr. 105/2026). Die neue Fassung ersetzt, soweit verglichen, nur ‚Beeinträchtigungen‘ durch ‚Behinderungen‘ in Abs 1, 3 und 6;
Schwellen und Pflichten sind gleich. Vor dem 1. Juli 2013 wird nicht geantwortet.

Zitate (wörtlich):
* **§ 31 Abs 1 Z 8, 9, 12, 13:** „Gastgewerbebetriebe mit mehr als 25 Verabreichungsplätzen“; „Beherbergungsbetriebe mit mehr als 20
  Betten“; „Garagen mit mehr als 1.000 m² Nutzfläche“; „sonstige Bauwerke, die allgemein zugänglich und für mindestens 50 Besucherinnen
  und Besucher oder Kundinnen und Kunden ausgelegt sind“.
* **§ 31 Abs 2:** „In Gebäuden mit mehr als drei Wohnungen, außer bei verdichteter Flachbauweise, sind die Wohnungen so zu planen und
  auszuführen, dass sie gegebenenfalls mit minimalem Aufwand barrierefrei ausgestaltet werden können“.
* **§ 31 Abs 4 Z 2:** „bei Zu- und Umbauten, anzeigepflichtigen Änderungen von Bauwerken sowie bewilligungs- und anzeigepflichtigen
  Verwendungszweckänderungen nur für die jeweils betroffenen Teile.“

## Geltungsbereich

Vorausgesetzt ist, dass für das Vorhaben auch die Oö. Bauordnung 1994 gilt (§ 1 Abs 3).

## Geltungsbeginn

Die Schwellen des Abs 1 sind in allen drei Fassungen gleich. Der Satzteil über die außerhalb der Wohnung gelegenen Gemeinschaftsteile
(Abs 2) steht erst seit 1. September 2021 im Gesetz. Ob die Novellen 2021 und 2026 anhängige Verfahren beim alten Recht lassen, ist
nicht gelesen; der Stichtag ist der Tag, an dem das Vorhaben beurteilt wird.

## Annahmen und Lesarten

1. Die Zahlen sind Eingaben: Verabreichungsplätze, Betten, Garagen-Nutzfläche in m², Personen, für die das Bauwerk ausgelegt ist.
2. **Z 13.** ‚allgemein zugänglich‘ **und** ‚für mindestens 50‘: beide Voraussetzungen.
3. `erfasstNachAbs1` prüft **eine** Ziffer. Erfasst ist ein Bauwerk, wenn irgendeine Ziffer zutrifft; ‚false‘ heißt nur ‚nicht nach
   dieser Ziffer‘. Ob ein Bauwerk zu Z 1 bis 7, 10, 11 gehört (etwa Behörde, Arztpraxis), ist Eingabe, keine Auslegung.
4. Abs 4: Bei Zu- und Umbau, anzeigepflichtiger Änderung und bewilligungs- oder anzeigepflichtiger Verwendungszweckänderung gilt die
   Pflicht nur für die betroffenen Teile.

## Rechtsprechung

Am 31. Dezember 2026 wurde nach § 31 **keine** eigene Normensuche durchgeführt; die Wortsuchen zum Bautechnikgesetz (VwGH, LVwG
Oberösterreich) ergaben nichts zur Barrierefreiheit. Keine Entscheidung ist im Modell verwertet.

## Befunde

* Nach Z 8 ist ein Gasthaus mit 25 Plätzen nicht erfasst, mit 26 schon; nach Z 9 ein Haus mit 20 Betten nicht, mit 21 schon; nach
  Z 12 eine Garage mit genau 1 000 m² nicht (`schwellen_genau`). Ein Bauwerk kann unter eine andere Ziffer fallen (etwa Z 10 oder Z 13).
* Bei Wohngebäuden fängt die anpassbare Bauweise erst bei der vierten Wohnung an (`anpassbar_ab_vier`).

## Nicht modelliert

* Übergangsrecht: Beim Inkrafttreten der Novelle LGBl. Nr. 56/2021 (1. September 2021) anhängige individuelle Verwaltungsverfahren sind nach
  den bisherigen Vorschriften weiterzuführen (Art II Abs 2); das Modell rechnet nach dem Stichtag.

* Abs 2 letzter Halbsatz (Aufzug nach § 25 Abs 3, Modul `Aufzug`); Abs 5 (die vier Anforderungen, keine Zahlen: Mindestbreiten
  und Zahl der Sanitärräume stehen in Verordnungen) und Abs 6 (Bauten für Menschen mit Behinderungen: Art der Beeinträchtigung).
* Bauerleichterungen nach § 53 Abs 1 Z 6 und Abs 3 (Ausnahmen der Baubehörde im Einzelfall): jede Pflicht gilt vorbehaltlich eines solchen Bescheids.

## Stellen ohne Modell

@nicht-modelliert 20000726/p31/abs5: Ausführungsanforderungen (Eingang, Verbindungswege, Breiten, Sanitärräume) mit technischen Maßen außerhalb des Gesetzes, noch nicht modelliert
@nicht-modelliert 20000726/p31/abs6: Anforderung an Anlagen für Menschen mit Beeinträchtigungen, richtet sich nach der Art der Beeinträchtigung, noch nicht modelliert
-/

-- Modultabelle: Oö. BauTG § 31 (barrierefreie Bauwerke mit Schwellen, anpassbarer Wohnbau, anpassbare Arbeitsstätte, Geltung beim Umbau) | `schwellen_genau`, `anpassbar_ab_vier`

namespace AustrianLawLean.OoeBauTG.Barrierefreiheit

open AustrianLawLean.Grundlagen (Datum)

/-- Beginn des Gesetzes. -/
def beginn : Datum := ⟨2013, 7, 1⟩

/-- Beginn der Fassung mit den Gemeinschaftsteilen (Abs 2). -/
def beginnGemeinschaftsteile : Datum := ⟨2021, 9, 1⟩

/-- Bauwerksart nach Abs 1. -/
inductive Zweck where
  /-- Z 1 bis 7: öffentliche Zwecke, Bildung, Handel mit Konsumgütern, Banken, Gesundheit und Soziales, Arztpraxen und Apotheken,
      öffentliche Toiletten. -/
  | z1bis7
  /-- Z 8: Gastgewerbe mit `plaetze` Verabreichungsplätzen. -/
  | gastgewerbe (plaetze : Nat)
  /-- Z 9: Beherbergung mit `betten` Betten. -/
  | beherbergung (betten : Nat)
  /-- Z 10, 11: Betriebs- und Bürogebäude, Kultur- und Sportstätten. -/
  | z10oder11
  /-- Z 12: Garage mit `nutzflaecheQm` m². -/
  | garage (nutzflaecheQm : Nat)
  /-- Sonstiges Bauwerk (Z 13), für `personen` Besucher ausgelegt. -/
  | sonstiges (allgemeinZugaenglich : Bool) (personen : Nat)
  deriving DecidableEq, Repr

/-- Erfasst die angegebene Ziffer des Abs 1 das Bauwerk (die für Besucher und Kunden bestimmten Teile barrierefrei)? `false`
    sagt nichts über die anderen Ziffern.
    @key 20000726/p31/abs1 -/
def erfasstNachAbs1 : Zweck → Bool
  | .z1bis7 => true
  | .gastgewerbe p => decide (25 < p)
  | .beherbergung b => decide (20 < b)
  | .z10oder11 => true
  | .garage f => decide (1000 < f)
  | .sonstiges a p => a && decide (50 ≤ p)

/-- Anpassbarer Wohnbau (Abs 2): mehr als drei Wohnungen, außer verdichtete Flachbauweise.
    @key 20000726/p31/abs2 -/
def anpassbarerWohnbau (wohnungen : Nat) (verdichteteFlachbauweise : Bool) : Bool :=
  decide (3 < wohnungen) && !verdichteteFlachbauweise

/-- Müssen die gemeinsamen Teile (Zugänge, Gänge, Gemeinschaftsanlagen, Tiefgaragen) barrierefrei sein? Seit 1. September 2021 im
    Gesetz; davor nennt Abs 2 sie nicht (`none`). -/
def gemeinsameTeileBarrierefrei (stichtag : Datum) (wohnungen : Nat) (verdichteteFlachbauweise : Bool) : Option Bool :=
  if stichtag.lt beginn then none
  else if !anpassbarerWohnbau wohnungen verdichteteFlachbauweise then some false
  else if stichtag.lt beginnGemeinschaftsteile then none
  else some true

/-- Anpassbare Arbeitsstätte (Abs 3): Gebäudeteile, in denen die Beschäftigung von Menschen mit Beeinträchtigungen (ab 1. März 2027: Behinderungen) in Betracht kommt, bei
    Bauwerken mit Arbeitsplätzen.
    @key 20000726/p31/abs3 -/
def anpassbareArbeitsstaette (arbeitsplaetze beschaeftigungKommtInBetracht : Bool) : Bool :=
  arbeitsplaetze && beschaeftigungKommtInBetracht

/-- Art des Vorhabens. -/
inductive Vorhaben where
  /-- Neubau. -/
  | neubau
  /-- Zu- oder Umbau, anzeigepflichtige Änderung oder bewilligungs- oder anzeigepflichtige Verwendungszweckänderung. -/
  | aenderung
  /-- Anderes (etwa bewilligungsfreie Instandhaltung). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Welche Teile die Pflichten der Abs 1 bis 3 treffen. -/
inductive Umfang where
  /-- Das ganze Bauwerk. -/
  | ganz
  /-- Nur die betroffenen Teile. -/
  | betroffeneTeile
  /-- Abs 4 verlangt nichts. -/
  | keiner
  /-- Vor dem Gesetz. -/
  | offen
  deriving DecidableEq, Repr

/-- Umfang der Pflicht (Abs 4).
    @key 20000726/p31/abs4 -/
def umfang (stichtag : Datum) (v : Vorhaben) : Umfang :=
  if stichtag.lt beginn then .offen
  else match v with
    | .neubau => .ganz
    | .aenderung => .betroffeneTeile
    | .sonstiges => .keiner

/-! ## Sätze und Beispiele -/

/-- Befund: die Schwellen der Z 8, 9, 12 und 13 auf beiden Seiten. -/
theorem schwellen_genau :
    erfasstNachAbs1 (.gastgewerbe 25) = false ∧ erfasstNachAbs1 (.gastgewerbe 26) = true ∧
    erfasstNachAbs1 (.beherbergung 20) = false ∧ erfasstNachAbs1 (.beherbergung 21) = true ∧
    erfasstNachAbs1 (.garage 1000) = false ∧ erfasstNachAbs1 (.garage 1001) = true ∧
    erfasstNachAbs1 (.sonstiges true 49) = false ∧ erfasstNachAbs1 (.sonstiges true 50) = true ∧
    erfasstNachAbs1 (.sonstiges false 500) = false := by decide

/-- Gastgewerbe: erfasst genau bei mehr als 25 Plätzen. -/
theorem gastgewerbe_genau (p : Nat) : erfasstNachAbs1 (.gastgewerbe p) = true ↔ 25 < p := by
  simp [erfasstNachAbs1]

example : erfasstNachAbs1 (.gastgewerbe 40) = true := (gastgewerbe_genau 40).2 (by decide)

/-- Befund: Anpassbarer Wohnbau erst ab der vierten Wohnung, nie bei verdichteter Flachbauweise. -/
theorem anpassbar_ab_vier (n : Nat) (v : Bool) : anpassbarerWohnbau n v = true ↔ 4 ≤ n ∧ v = false := by
  unfold anpassbarerWohnbau
  cases v <;> simp <;> omega

example : anpassbarerWohnbau 4 false = true := (anpassbar_ab_vier 4 false).2 ⟨by decide, rfl⟩

example : anpassbarerWohnbau 3 false = false ∧ anpassbarerWohnbau 40 true = false := by decide

/-- Bei Änderungen sind nur die betroffenen Teile anzupassen (ausgewiesen: entfaltet die Definition). -/
theorem umbau_nur_betroffene_teile (s : Datum) (hs : s.lt beginn = false) : umfang s .aenderung = .betroffeneTeile := by
  unfold umfang
  rw [hs]
  rfl

example : umfang ⟨2026, 1, 1⟩ .aenderung = .betroffeneTeile := umbau_nur_betroffene_teile _ (by decide)

example : umfang ⟨2026, 1, 1⟩ .neubau = .ganz ∧ umfang ⟨2026, 1, 1⟩ .sonstiges = .keiner ∧ umfang ⟨2013, 6, 30⟩ .neubau = .offen := by
  decide

example : gemeinsameTeileBarrierefrei ⟨2021, 9, 1⟩ 4 false = some true ∧ gemeinsameTeileBarrierefrei ⟨2021, 8, 31⟩ 4 false = none ∧
    gemeinsameTeileBarrierefrei ⟨2021, 9, 1⟩ 3 false = some false ∧ gemeinsameTeileBarrierefrei ⟨2013, 6, 30⟩ 4 false = none ∧
    anpassbareArbeitsstaette true true = true ∧ anpassbareArbeitsstaette false true = false ∧
    anpassbareArbeitsstaette true false = false := by decide

end AustrianLawLean.OoeBauTG.Barrierefreiheit
