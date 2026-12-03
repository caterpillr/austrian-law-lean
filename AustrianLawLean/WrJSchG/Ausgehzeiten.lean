import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.WrJSchG.Begriffe

/-!
# Wiener Jugendschutzgesetz 2002: Ausgehzeiten (§ 8 WrJSchG 2002)

Fassung: RIS, geltende Fassung am 3. Dezember 2026, LWI40013307 (in Kraft seit 19. Februar 2019).

§ 8: „(1) Der Aufenthalt an allgemein zugänglichen Orten und der Besuch von öffentlichen
Veranstaltungen ist jungen Menschen bis zur Vollendung des 14. Lebensjahres nur in der Zeit von 5 Uhr
bis 23 Uhr und von der Vollendung des 14. Lebensjahres bis zur Vollendung des 16. Lebensjahres nur in
der Zeit von 5 Uhr bis 1 Uhr erlaubt.
(2) Außerhalb der im Abs. 1 festgesetzten Zeiten dürfen sich junge Menschen bis zur Vollendung des
16. Lebensjahres an allgemein zugänglichen Orten und bei öffentlichen Veranstaltungen jeweils nur mit
einer Begleitperson aufhalten oder wenn ein rechtfertigender Grund (z. B. Heimweg) vorliegt.
(3) Die Behörde kann durch Verordnung den Besuch von öffentlichen Veranstaltungen oder im Einzelfall
durch Bescheid den Besuch einer bestimmten öffentlichen Veranstaltung hinsichtlich der Altersstufe und
der Besuchszeit noch weiter beschränken, wenn nach Art und Wirkung der Veranstaltung eine nachteilige
Beeinflussung von jungen Menschen mit Grund zu befürchten ist.
(4) Eine Verordnung nach Abs. 3 ist im Amtsblatt der Stadt Wien zu veröffentlichen; sie tritt mit
Ablauf des Tages ihrer Kundmachung in Kraft. Sofern diese Veranstaltung öffentlich angekündigt wird,
ist auf die behördliche Beschränkung hinzuweisen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* „von 5 Uhr bis 1 Uhr“ läuft über Mitternacht. Ob „bis 23 Uhr“ den Zeitpunkt 23:00 einschließt,
  sagt der Text nicht; das Modell schließt beide Grenzen ein (siehe `Grundlagen.Uhrzeit`).
* Öffentliche Einrichtungen, die §§ 11 und 11a nennen, kommen in § 8 nicht vor: Für sie gelten keine
  Ausgehzeiten, sofern sie nicht zugleich allgemein zugänglich sind.
* Ab 16 gibt es keine Ausgehzeiten mehr (`ab_16_keine_ausgehzeit`), und wer älter ist, darf nie
  weniger (`aelter_nie_strenger`).

## Nicht modelliert

* Ob ein „rechtfertigender Grund“ vorliegt (Abs 2): Wertung, daher ein Parameter.
* Verordnungen und Bescheide nach Abs 3 und ihre Kundmachung (Abs 4): Ob eine solche Beschränkung
  greift, ist ein Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrJSchG

open Grundlagen

/-- § 8 Abs 1: die Zeiten, in denen der Aufenthalt ohne Weiteres erlaubt ist. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- Ein Aufenthalt eines jungen Menschen an einem Ort zu einer Uhrzeit. -/
structure Aufenthalt where
  alter : Nat
  ort : Ort
  zeit : Uhrzeit
  /-- In Begleitung (§ 3 Z 3); `none`: allein. -/
  begleitung : Option Begleitung
  /-- § 8 Abs 2: rechtfertigender Grund, z. B. Heimweg. Parameter. -/
  rechtfertigenderGrund : Bool
  /-- § 8 Abs 3: Eine Verordnung oder ein Bescheid beschränkt den Besuch dieser Veranstaltung für dieses
      Alter zu dieser Zeit. Parameter. -/
  behoerdlichBeschraenkt : Bool

/-- In Begleitung einer Begleitperson? -/
def Aufenthalt.begleitet (a : Aufenthalt) : Bool :=
  match a.begleitung with
  | some b => b.istBegleitperson
  | none => false

/-- § 8: Ist der Aufenthalt erlaubt? Die Ausgehzeiten gelten nur an allgemein zugänglichen Orten und
    bei öffentlichen Veranstaltungen. -/
def Aufenthalt.erlaubt (a : Aufenthalt) : Bool :=
  if !(a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung) then true
  else if jung a.alter && a.ort.oeffentlicheVeranstaltung && a.behoerdlichBeschraenkt then false
  else erlaubteZeit a.alter a.zeit || a.begleitet || a.rechtfertigenderGrund

/-- Die Zeiträume des Abs 1, ausgerechnet in Minuten. -/
theorem erlaubteZeit_minuten (alter : Nat) (t : Uhrzeit) :
    erlaubteZeit alter t = true ↔
      (alter < 14 ∧ 300 ≤ t.minute ∧ t.minute ≤ 1380) ∨
      (14 ≤ alter ∧ alter < 16 ∧ (300 ≤ t.minute ∨ t.minute ≤ 60)) ∨
      16 ≤ alter := by
  unfold erlaubteZeit Uhrzeit.zwischen Uhrzeit.um
  by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;> simp [h14, h16] <;> omega

/-- Wer älter ist, darf zu jeder Uhrzeit mindestens das, was Jüngere dürfen. -/
theorem erlaubteZeit_monoton {a b : Nat} (t : Uhrzeit) (hab : a ≤ b) (h : erlaubteZeit a t = true) :
    erlaubteZeit b t = true := by
  rw [erlaubteZeit_minuten] at *
  omega

/-- Ab 16 gibt es keine Ausgehzeiten mehr (vorbehaltlich einer Beschränkung nach Abs 3). -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter)
    (hb : a.behoerdlichBeschraenkt = false) : a.erlaubt = true := by
  have : erlaubteZeit a.alter a.zeit = true := by rw [erlaubteZeit_minuten]; omega
  simp [Aufenthalt.erlaubt, hb, this]

/-- Wer älter ist, darf nie weniger: Ist der Aufenthalt für ein Alter erlaubt, dann auch für jedes
    höhere, bei sonst gleichen Umständen. -/
theorem aelter_nie_strenger (a : Aufenthalt) (b : Nat) (hab : a.alter ≤ b) (h : a.erlaubt = true) :
    ({ a with alter := b } : Aufenthalt).erlaubt = true := by
  -- Was vom Alter abhängt: die erlaubte Zeit (monoton) und „junger Mensch“ (fällt mit dem Alter weg).
  have hz := erlaubteZeit_monoton a.zeit hab
  have hj : jung b = true → jung a.alter = true := by simp [jung]; omega
  have hbeg : ({ a with alter := b } : Aufenthalt).begleitet = a.begleitet := rfl
  revert h
  simp only [Aufenthalt.erlaubt, hbeg]
  revert hz hj
  -- Der Rest ist reine Aussagenlogik über neun Wahrheitswerte; `decide` prüft alle 512 Fälle.
  generalize erlaubteZeit a.alter a.zeit = e1
  generalize erlaubteZeit b a.zeit = e2
  generalize jung a.alter = j1
  generalize jung b = j2
  generalize a.ort.allgemeinZugaenglich = x
  generalize a.ort.oeffentlicheVeranstaltung = v
  generalize a.behoerdlichBeschraenkt = be
  generalize a.begleitet = m
  generalize a.rechtfertigenderGrund = g
  revert e1 e2 j1 j2 x v be m g
  decide

/-- Mit einer Begleitperson ist der Aufenthalt immer erlaubt (vorbehaltlich Abs 3). -/
theorem begleitet_erlaubt (a : Aufenthalt) (hbeg : a.begleitet = true)
    (hb : a.behoerdlichBeschraenkt = false) : a.erlaubt = true := by
  simp [Aufenthalt.erlaubt, hbeg, hb]

/-- Zu Hause gelten keine Ausgehzeiten. -/
theorem privat_keine_ausgehzeit (a : Aufenthalt) (h : a.ort = Ort.privat) : a.erlaubt = true := by
  simp [Aufenthalt.erlaubt, h, Ort.privat]

/-- Grenzfälle: 13 Jahre, allein auf der Straße, um 23:00 erlaubt, um 23:01 nicht. -/
example : erlaubteZeit 13 (Uhrzeit.um 23 0) = true ∧ erlaubteZeit 13 (Uhrzeit.um 23 1) = false := by
  decide

/-- 15 Jahre: um 0:30 erlaubt, um 1:30 nicht. -/
example : erlaubteZeit 15 (Uhrzeit.um 0 30) = true ∧ erlaubteZeit 15 (Uhrzeit.um 1 30) = false := by
  decide

end AustrianLawLean.WrJSchG
