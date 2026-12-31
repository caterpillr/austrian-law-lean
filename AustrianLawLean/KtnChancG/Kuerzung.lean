import AustrianLawLean.KtnChancG.Leistungen

/-!
# K-ChG: Kürzung von Leistungen (§ 6a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (Gesetzesnummer 20000218). § 6a (`LKT40018033`), diese Fassung seit 1. 5. 2023.
Für frühere Tage geben die Funktionen `none`.

## Geltungsbeginn

§ 6a in dieser Fassung seit 1. 5. 2023. Funktionen mit Stichtag geben vorher `none`; `nochKuerzbar` ist bei einem Beginn der Kürzung
vorher `offen`, `verwirkungsRahmen` hat keinen Tag und gibt den geltenden Wortlaut. Die Übergangsbestimmungen der Anlage 1 zur Neubemessung sind nicht modelliert.

## Lesarten

* Die Kürzung ist eine Befugnis („dürfen“): Das Ergebnis sagt nie ‚ist zu kürzen‘, nur ob eine Kürzung in Betracht kommt und
  wie weit sie höchstens gehen darf.
* Mehr als 50 vH sind nur „in Ausnahmefällen aufgrund besonderer Umstände“ zulässig: eine Wertung (`ausnahmefall`). Die drei
  Ermahnungen bei lit d sind ein Beispiel („insbesondere“), keine Bedingung.
* „innerhalb der letzten drei Jahre vor Bezug“ (Abs 5): Ein Tag genau drei Jahre vor Bezugsbeginn ist `offen`.
* „höchstens jedoch für zehn Jahre“: Die Zeit läuft ab Beginn der Kürzung; der Jahrestag selbst ist `offen`.

## Befunde

* **Vor den meisten Kürzungen muss gemahnt werden.** Die Kürzung nach Abs 1 lit b bis d setzt eine schriftliche Ermahnung voraus
  (Abs 3); für lit a (Notlage selbst herbeigeführt) und lit e (Integrationsgesetz) nennt das Gesetz keine.
* **In der Regel höchstens die Hälfte, bei Schenkung höchstens ein Viertel.** Stufenweise höchstens 50 vH, darüber nur in
  Ausnahmefällen (Abs 4); bei verschenktem Vermögen oder
  nicht angetretenem Erbe höchstens 25 vH (Abs 5), bis der Wert abzüglich des Freibetrags erreicht ist, höchstens zehn Jahre.

## Rechtsprechung

Abfrage nach dem Gesetzestitel (VwGH, LVwG, VfGH, Justiz) am 29. 12. 2026; zu den hier modellierten Bestimmungen keine
Entscheidung übernommen. Eine Abfrage je Paragraph fehlt.

## Nicht modelliert

* Die Beschränkung „auf das für die unmittelbare Bedarfsdeckung unerlässliche Ausmaß“ (Abs 1) und der Schutz von Wohnbedarf und
  unterhaltsberechtigten Angehörigen (Abs 2): Wertungen ohne Rechenregel.
* Die Stufen der „stufenweisen“ Kürzung: das Gesetz nennt keine.
* Wie eine Kürzung nach Abs 4 und eine nach Abs 5 zusammentreffen.
* @nicht-modelliert 20000218/p6a/abs2: Schutz von Wohnbedarf und Angehörigen; Wertung
-/

-- Modultabelle: § 6a K-ChG: Kürzung der Hilfe zum Lebensunterhalt | `ohne_ermahnung_keine_kuerzung`, `schenkung_hoechstens_ein_viertel`

namespace AustrianLawLean.KtnChancG.Kuerzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung des § 6a. -/
def fassung6a : Datum := ⟨2023, 5, 1⟩

/-- Die Kürzungsgründe des § 6a Abs 1. -/
inductive Grund where
  /-- lit a: Notlage vorsätzlich oder grob fahrlässig selbst herbeigeführt. -/
  | selbstVerschuldet (verschuldet : Wertung)
  /-- lit b: mit den Mitteln nicht sparsam umgegangen und Sachleistungen nicht zielführend. -/
  | nichtSparsam (nichtSparsam : Wertung) (sachleistungZielfuehrend : Wertung)
  /-- lit c: nicht alle gebotenen Handlungen zur Durchsetzung von Ansprüchen (§ 6 Abs 2). -/
  | anspruecheNichtVerfolgt (verletzt : Wertung)
  /-- lit d: nicht zum zumutbaren Einsatz der Arbeitskraft bereit (§ 6 Abs 7). -/
  | arbeitsunwillig (unwillig : Wertung)
  /-- lit e: schuldhaft Pflichten nach § 16c Integrationsgesetz verletzt. -/
  | integrationspflicht (schuldhaftVerletzt : Wertung)
  deriving Repr

/-- Braucht der Grund eine vorherige schriftliche Ermahnung (Abs 3: lit b bis d)? -/
def brauchtErmahnung : Grund → Bool
  | .nichtSparsam .. | .anspruecheNichtVerfolgt .. | .arbeitsunwillig .. => true
  | _ => false

/-- Ob der Tatbestand selbst erfüllt ist. -/
def tatbestand : Grund → Wertung
  | .selbstVerschuldet v => v
  | .nichtSparsam n z => n.und z.nicht
  | .anspruecheNichtVerfolgt v => v
  | .arbeitsunwillig u => u
  | .integrationspflicht v => v

/-- **§ 6a Abs 1 und 3:** Kommt eine Kürzung in Betracht? `ja`: Tatbestand erfüllt und, wo nötig, schriftlich ermahnt. Es ist nur
    eine Befugnis; gekürzt werden muss nicht. `none` vor dem 1. 5. 2023.
    @key 20000218/p6a/abs1
    @key 20000218/p6a/abs3 -/
def kuerzungMoeglich (stichtag : Datum) (g : Grund) (schriftlichErmahnt : Bool) : Option Wertung :=
  if Datum.lt stichtag fassung6a then none
  else some (if brauchtErmahnung g && !schriftlichErmahnt then .nein else tatbestand g)

/-- Wie weit eine Kürzung nach Abs 4 gehen darf. -/
inductive Ausmass where
  /-- Zulässig. -/
  | zulaessig
  /-- Nur in Ausnahmefällen aufgrund besonderer Umstände; ob einer vorliegt, ist offen. -/
  | offen
  /-- Nicht zulässig. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- **§ 6a Abs 4:** Eine Kürzung um `prozent` vH des Betrags nach § 8. Bis 50 vH zulässig, darüber nur im Ausnahmefall; mehr als
    100 vH ist keine Kürzung (`unzulaessig`). Die gänzliche Streichung (100 vH) bleibt auch im Ausnahmefall `offen`, weil Abs 1
    nur bis zum unerlässlichen Ausmaß kürzen lässt. Gilt für Abs 1, nicht für die Fälle des Abs 5. Die Funktion sagt nur
    etwas zur Höhe: Ob ein Grund des Abs 1 vorliegt und dass stufenweise gekürzt wird (Abs 4 Satz 1), prüft sie nicht.
    @key 20000218/p6a/abs4 -/
def ausmass (stichtag : Datum) (prozent : Nat) (ausnahmefall : Wertung) : Option Ausmass :=
  if Datum.lt stichtag fassung6a then none
  else some <|
    if prozent ≤ 50 then .zulaessig
    else if decide (100 < prozent) then .unzulaessig
    else match ausnahmefall with
      | .ja => if prozent = 100 then .offen else .zulaessig
      | .offen => .offen
      | .nein => .unzulaessig

/-- Die Tatsachen zu einer Schenkung oder einem nicht angetretenen Erbe (Abs 5). Beträge in Cent. -/
structure Vermoegensaufgabe where
  /-- Tag der Schenkung oder des Nichtantritts. -/
  tag : Datum
  /-- Beginn des Bezugs von Leistungen nach § 8. -/
  bezugsbeginn : Datum
  /-- Die Ursächlichkeit: vor dem Bezug ist die Notlage dadurch herbeigeführt („indem“), während des Bezugs wird sie dadurch
      verstärkt oder verlängert. -/
  notlageDadurch : Wertung
  /-- Glaubhaft gemacht, dass nicht, um einen Anspruch herbeizuführen oder zu erhöhen. -/
  glaubhaftOhneAbsicht : Wertung
  /-- Die Kürzung wäre eine soziale Härte. -/
  sozialeHaerte : Wertung

/-- Fällt die Handlung unter Abs 5? Immer nur, wenn die Notlage dadurch herbeigeführt, verstärkt oder verlängert wird. Vor Bezug
    innerhalb der drei Jahre, genau drei Jahre davor `offen`, früher `nein`. Ein Bezugsende prüft die Funktion nicht: Nach dem
    Ende des Bezugs wird die Notlage nicht mehr verstärkt oder verlängert (`notlageDadurch := .nein`). -/
def erfasst (v : Vermoegensaufgabe) : Wertung :=
  v.notlageDadurch.und <|
    if Datum.le v.bezugsbeginn v.tag then .ja
    else if Datum.lt v.bezugsbeginn (Datum.plusJahre v.tag 3) then .ja
    else if Datum.lt (Datum.plusJahre v.tag 3) v.bezugsbeginn then .nein
    else .offen

/-- **§ 6a Abs 5:** Darf wegen der Vermögensaufgabe gekürzt werden? Beide Entlastungen (keine Absicht, soziale Härte) wirken
    allein.
    @key 20000218/p6a/abs5 -/
def schenkungKuerzbar (stichtag : Datum) (v : Vermoegensaufgabe) : Option Wertung :=
  if Datum.lt stichtag fassung6a then none
  else some ((erfasst v).und ((v.glaubhaftOhneAbsicht.oder v.sozialeHaerte).nicht))

/-- Höchstbetrag der Kürzung in einem Monat nach Abs 5 in Cent: 25 vH des Betrags nach § 8, höchstens der Rest des Werts (Wert
    abzüglich Freibetrag nach § 6 Abs 8, abzüglich des schon Gekürzten). `none`, wenn 25 vH keine ganzen Cent sind. -/
def monatsKuerzungHoechstens (betrag wert freibetrag bisher : Nat) : Option Nat :=
  match anteil betrag 25 with
  | some a => some (min a (wert - freibetrag - bisher))
  | none => none

/-- **§ 6a Abs 5, Dauer:** Darf im Monat mit Tag `tag` noch gekürzt werden? Ende, wenn der Wert erreicht ist oder zehn Jahre seit
    Beginn der Kürzung vorbei sind. -/
def nochKuerzbar (kuerzungsbeginn tag : Datum) (wert freibetrag bisher : Nat) : Wertung :=
  if Datum.lt kuerzungsbeginn fassung6a then .offen
  else if decide (wert - freibetrag ≤ bisher) then .nein
  else if Datum.lt tag (Datum.plusJahre kuerzungsbeginn 10) then .ja
  else if Datum.lt (Datum.plusJahre kuerzungsbeginn 10) tag then .nein
  else .offen

/-- **§ 6a Abs 6:** Hat man durch eigenes Verhalten einen Anspruch nach anderen Gesetzen verwirkt, die für die Situation
    ausreichend Vorsorge treffen (Voraussetzung, die die Funktion nicht prüft), gibt es nur die Leistung, die
    ohne den Anspruchsverlust gebührte (`ohneVerlust`); bei sozialer Härte darf höchstens die Hälfte des Unterschieds zu
    `mitVerlust` ausgeglichen werden. Ergebnis: Untergrenze und Obergrenze in Cent; `none`, wenn die Eingaben nicht passen oder die
    Hälfte keine ganzen Cent ergibt.
    @key 20000218/p6a/abs6 -/
def verwirkungsRahmen (ohneVerlust mitVerlust : Nat) (sozialeHaerte : Wertung) : Option (Nat × Nat) :=
  if decide (mitVerlust < ohneVerlust) then none
  else
    let d := mitVerlust - ohneVerlust
    if sozialeHaerte = .nein then some (ohneVerlust, ohneVerlust)
    else if d % 2 = 0 then some (ohneVerlust, ohneVerlust + d / 2) else none

/-! ## Sätze -/

/-- Ohne schriftliche Ermahnung darf wegen mangelnder Sparsamkeit, nicht verfolgter Ansprüche oder Arbeitsunwilligkeit nicht
    gekürzt werden. -/
theorem ohne_ermahnung_keine_kuerzung (s : Datum) (g : Grund) (hs : Datum.lt s fassung6a = false)
    (h : brauchtErmahnung g = true) : kuerzungMoeglich s g false = some .nein := by
  simp [kuerzungMoeglich, hs, h]

/-- Die monatliche Kürzung wegen Schenkung ist nie mehr als ein Viertel des Betrags. -/
theorem schenkung_hoechstens_ein_viertel (b w f x k : Nat) (h : monatsKuerzungHoechstens b w f x = some k) : 4 * k ≤ b := by
  unfold monatsKuerzungHoechstens at h
  cases hb : anteil b 25 with
  | none => simp [hb] at h
  | some a =>
    have := anteil_exakt b 25 a hb
    simp [hb] at h
    omega

/-- Ist der Wert erreicht, endet die Kürzung. (Entfaltet nur die Definition.) -/
theorem wert_erreicht_ende (b t : Datum) (w f x : Nat) (hb : Datum.lt b fassung6a = false) (h : w - f ≤ x) : nochKuerzbar b t w f x = .nein := by
  simp [nochKuerzbar, hb, h]

example : kuerzungMoeglich ⟨2027, 1, 1⟩ (.selbstVerschuldet .ja) false = some .ja := by decide
example : kuerzungMoeglich ⟨2027, 1, 1⟩ (.arbeitsunwillig .ja) false = some .nein := by decide
example : kuerzungMoeglich ⟨2027, 1, 1⟩ (.arbeitsunwillig .ja) true = some .ja := by decide
example : kuerzungMoeglich ⟨2027, 1, 1⟩ (.nichtSparsam .ja .ja) true = some .nein := by decide
example : kuerzungMoeglich ⟨2027, 1, 1⟩ (.nichtSparsam .ja .nein) true = some .ja := by decide
example : kuerzungMoeglich ⟨2027, 1, 1⟩ (.integrationspflicht .offen) false = some .offen := by decide
example : kuerzungMoeglich ⟨2023, 4, 30⟩ (.selbstVerschuldet .ja) true = none := by decide

example : ausmass ⟨2027, 1, 1⟩ 50 .nein = some .zulaessig := by decide
example : ausmass ⟨2027, 1, 1⟩ 51 .nein = some .unzulaessig := by decide
example : ausmass ⟨2027, 1, 1⟩ 51 .offen = some .offen := by decide
example : ausmass ⟨2027, 1, 1⟩ 75 .ja = some .zulaessig := by decide
example : ausmass ⟨2027, 1, 1⟩ 101 .ja = some .unzulaessig := by decide

/-- Schenkung zwei Jahre vor Bezug: erfasst, außer eine Entlastung liegt vor. -/
example : schenkungKuerzbar ⟨2027, 1, 1⟩ ⟨⟨2025, 1, 1⟩, ⟨2027, 1, 1⟩, .ja, .nein, .nein⟩ = some .ja := by decide
example : schenkungKuerzbar ⟨2027, 1, 1⟩ ⟨⟨2025, 1, 1⟩, ⟨2027, 1, 1⟩, .ja, .ja, .nein⟩ = some .nein := by decide
example : schenkungKuerzbar ⟨2027, 1, 1⟩ ⟨⟨2025, 1, 1⟩, ⟨2027, 1, 1⟩, .ja, .nein, .ja⟩ = some .nein := by decide
example : erfasst ⟨⟨2024, 1, 1⟩, ⟨2027, 1, 1⟩, .ja, .nein, .nein⟩ = .offen := by decide
example : erfasst ⟨⟨2023, 12, 31⟩, ⟨2027, 1, 1⟩, .ja, .nein, .nein⟩ = .nein := by decide
example : erfasst ⟨⟨2027, 2, 1⟩, ⟨2027, 1, 1⟩, .offen, .nein, .nein⟩ = .offen := by decide

/-- Ohne Ursächlichkeit keine Kürzung. -/
example : schenkungKuerzbar ⟨2027, 1, 1⟩ ⟨⟨2025, 1, 1⟩, ⟨2027, 1, 1⟩, .nein, .nein, .nein⟩ = some .nein := by decide
example : ausmass ⟨2027, 1, 1⟩ 100 .ja = some .offen := by decide

/-- 25 vH von 1 000 Euro sind 250 Euro; ist nur noch 100 Euro Wert übrig, wird nur das gekürzt. -/
example : monatsKuerzungHoechstens 100000 3000000 2600000 0 = some 25000 := by decide
example : monatsKuerzungHoechstens 100000 3000000 2600000 390000 = some 10000 := by decide
example : nochKuerzbar ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ 100 0 0 = .ja := by decide
example : nochKuerzbar ⟨2027, 1, 1⟩ ⟨2037, 1, 1⟩ 100 0 0 = .offen := by decide
example : nochKuerzbar ⟨2027, 1, 1⟩ ⟨2037, 1, 2⟩ 100 0 0 = .nein := by decide

example : verwirkungsRahmen 50000 90000 .ja = some (50000, 70000) := by decide
example : verwirkungsRahmen 50000 90000 .nein = some (50000, 50000) := by decide
example : verwirkungsRahmen 90000 50000 .ja = none := by decide

end AustrianLawLean.KtnChancG.Kuerzung
