import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LandesProstitution.Gemeinsam

/-!
# Wiener Prostitutionsgesetz 2011 (Verfahren: Schließung, Jugendschutz im Strafrecht, Absehen von Strafe)

Fassung: RIS, Landesrecht konsolidiert Wien, „Fassung vom 25.12.2026“; Gesetzesnummer 20000170. Dokumentnummern:
§ 9 LWI40016029, § 14 LWI40016034, § 17 LWI40016036 (je in Kraft seit 1. Juni 2023). Abgefragt am 25. Dezember 2026.

§ 14 Abs 1 WPG 2011: „Besteht auf Grund konkreter Tatsachen der begründete Verdacht einer Verwaltungsübertretung nach § 17 Abs. 1,
2, 4 lit. c) oder 5 lit. a), und ist anzunehmen, dass der gesetz- oder bescheidwidrige Betrieb des Prostitutionslokals fortgesetzt
wird, so hat die Behörde ohne vorausgegangenes Verfahren und vor Erlassung eines Bescheides das gesamte der Rechtsordnung nicht
entsprechende Prostitutionslokal an Ort und Stelle zu schließen.“

§ 14 Abs 2 WPG 2011: „Über die Schließung gemäß Abs. 1 ist binnen einem Monat ein schriftlicher Bescheid zu erlassen, widrigenfalls
die getroffene Maßnahme als aufgehoben gilt.“

§ 14 Abs 4 WPG 2011: „Weist die oder der Betroffene nach, dass der rechtswidrige Zustand des Prostitutionslokals nicht mehr besteht,
ist die Schließung oder der Bescheid gemäß Abs. 2 auf Antrag aufzuheben.“

§ 17 Abs 7 WPG 2011: „Keine Verwaltungsübertretung liegt vor, wenn die jeweilige Tathandlung (Unterlassung) zugleich den Tatbestand
einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

§ 17 Abs 8 WPG 2011: „Gegen Personen, die zur Zeit der Beanstandung zwar 14, aber noch nicht 18 Jahre alt waren und gegen welche noch
nicht wegen einer Verwaltungsübertretung gemäß § 17 Abs. 4, 4a oder Abs. 5 durch die Landespolizeidirektion Wien ein
Verwaltungsstrafverfahren eingeleitet worden ist, ist wegen einer Verwaltungsübertretung gemäß § 17 Abs. 4, 4a oder Abs. 5 keine
Strafe zu verhängen.“

§ 17 Abs 8 WPG 2011: „Nehmen diese Personen aus eigenem Verschulden nicht an dem Beratungs- und Informationsgespräch teil, so sind sie
für die ursprüngliche Verwaltungsübertretung mit einer Geldstrafe bis 200 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis
zu zwei Tagen, zu bestrafen.“

§ 17 Abs 9a WPG 2011: „Erfolgt die Anbahnung oder Ausübung der Prostitution im Fahrzeug der die Prostitution anbietenden Person, kann
die Behörde von der weiteren Verfolgung oder Verhängung einer Strafe nach diesem Gesetz absehen, wenn die Tathandlung in einem
Bereich gemäß § 9 Abs. 1 gesetzt wurde und die Schutzinteressen dieses Gesetzes diesem Vorgehen nicht entgegenstehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH 25. 6. 2025, Ra 2024/03/0002, ECLI:AT:VWGH:2025:RA2024030002.L08 (§ 14 Abs 1): »Voraussetzung für die Schließung eines
  Prostitutionslokals nach § 14 Abs. 1 WPG 2011 der bloße Verdacht einer bestimmten Verwaltungsübertretung (durch den Betreiber
  des Lokals) ist«. Das Modell führt den Verdacht als Wertung; eine rechtskräftige Bestrafung verlangt es nicht.
* Zu § 17 Abs 7 bis 9a ergab die Abfrage nach ‚ProstG Wr 2011 §17‘ (25. Dezember 2026, 12 Rechtssätze) keinen Treffer.

## Geltungsbeginn

* §§ 14 und 17 gelten in der heutigen Fassung seit 1. Juni 2023. Die Fassungen davor sind nicht gelesen; die Funktionen mit
  Stichtag geben davor `none`.

## Befunde

* **Jugendliche ohne früheres Verfahren werden nicht bestraft** (§ 17 Abs 8): Wer 14, aber noch nicht 18 Jahre alt ist und gegen wen
  die Landespolizeidirektion Wien noch kein Verfahren nach Abs 4, 4a oder 5 eingeleitet hat, ist wegen der Übertretungen nach Abs 4, 4a und 5 nicht zu bestrafen; wer aus eigenem Verschulden das
  Beratungsgespräch versäumt, ist mit Geldstrafe bis 200 Euro zu bestrafen (`jugendliche_grenze`). Das gilt nicht für das Betreiben eines
  Lokals (Abs 1 bis 2) und nicht für Freier (Abs 3).
* **Die Sofortschließung ist gebunden, das Absehen im Fahrzeug Ermessen.**

## Nicht modelliert

* § 14 Abs 1a und 3 (Schlösser, Vollstreckbarkeit, Wechsel der verantwortlichen Person), § 17 Abs 9 (Milderung) und Abs 10 bis 12 (
  Fortsetzung nach Betretung, Organstrafverfügung, § 33a VStG), der Inhalt der Verdachtsgründe (§ 14 Abs 1) und die Zeit der
  angemessenen Frist für das Beratungsgespräch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 17 Abs 7, 8 und 9a Wiener Prostitutionsgesetz 2011 | `jugendliche_grenze`, `schliessung_monat_grenze`

namespace AustrianLawLean.WrProstG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge unter18)

/-- §§ 14 und 17 gelten in der heutigen Fassung seit 1. Juni 2023. -/
def ab2023 (t : Datum) : Bool := zeitfolge ⟨2023, 6, 1⟩ t

/-- § 14 Abs 1: Die Gruppen der Übertretungen, deren Verdacht die Sofortschließung trägt: § 17 Abs 1, 2, 4 lit c und 5 lit a. -/
inductive Verdacht where
  | abs1
  | abs2
  | abs4litC
  | abs5litA
  /-- Ein anderer Tatbestand des § 17. -/
  | andere
  deriving DecidableEq

def Verdacht.traegtSchliessung : Verdacht → Bool
  | .andere => false
  | _ => true

/-- § 14 Abs 1: Hat die Behörde sofort zu schließen? `begruendet`: begründeter Verdacht auf Grund konkreter Tatsachen;
`fortsetzung`: anzunehmen, dass der Betrieb fortgesetzt wird (beide Wertungen). `none` vor dem 1. Juni 2023. -/
def sofortSchliessen (stichtag : Datum) (v : Verdacht) (begruendet fortsetzung : Wertung) : Option Wertung :=
  if ab2023 stichtag then
    some (Wertung.und (Wertung.ofBool v.traegtSchliessung) (Wertung.und begruendet fortsetzung))
  else none

example : sofortSchliessen ⟨2026, 1, 1⟩ .abs2 .ja .ja = some .ja := by decide
example : sofortSchliessen ⟨2026, 1, 1⟩ .abs2 .ja .offen = some .offen := by decide
example : sofortSchliessen ⟨2026, 1, 1⟩ .andere .offen .offen = some .nein := by decide
example : sofortSchliessen ⟨2023, 5, 31⟩ .abs2 .ja .ja = none := by decide

/-- § 14 Abs 2: Wird der schriftliche Bescheid binnen einem Monat erlassen? Sonst gilt die Maßnahme als aufgehoben. Ob ein Ende
auf einem freien Tag verschoben wird, ist offen. `none`: Maßnahme vor dem 1. Juni 2023 oder unmögliche Zeitfolge. -/
def bescheidInEinemMonat (massnahme bescheid : Datum) : Option Wertung :=
  if ab2023 massnahme && zeitfolge massnahme bescheid then
    some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate massnahme 1) bescheid)
  else none

/-- Am Beispiel: Maßnahme am 2. März 2026: der 2. April ist der letzte Tag (ein Donnerstag). -/
theorem schliessung_monat_grenze :
    bescheidInEinemMonat ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    bescheidInEinemMonat ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein := by decide +kernel

/-- § 14 Abs 4: Aufzuheben ist die Schließung auf Antrag, wenn nachgewiesen ist, dass der rechtswidrige Zustand nicht mehr
besteht. -/
def aufhebung (antrag nachgewiesen : Bool) : Bool := antrag && nachgewiesen

example : aufhebung true true = true := by decide
example : aufhebung false true = false ∧ aufhebung true false = false := by decide

/-- Die Gruppe der Tat in § 17. -/
inductive Tatgruppe where
  /-- Abs 4, 4a oder 5: Anbahnung und Ausübung. -/
  | anbahnungWerbungOderAusuebung
  /-- Alle anderen Absätze (Lokal betreiben, Freier und so weiter). -/
  | sonstige
  deriving DecidableEq

/-- § 17 Abs 8 Satz 1: War die Person zur Zeit der Beanstandung 14, aber noch nicht 18 Jahre alt, und ist noch kein Verfahren
wegen Abs 4, 4a oder 5 durch die Landespolizeidirektion Wien eingeleitet, ist wegen einer solchen Übertretung keine Strafe zu
verhängen. `verfahrenBisher`: ein solches Verfahren der Landespolizeidirektion Wien ist bereits eingeleitet. Bei `sonstige` greift Abs 8 nicht (`some false`, ohne Altersprüfung). `none` = das Modell trifft keine Aussage (vor
dem 1. Juni 2023; bei Anbahnung, Werbung oder Ausübung auch unmögliche Zeitfolge oder unter 14 Jahren). -/
def keineStrafe (geburt beanstandung : Datum) (t : Tatgruppe) (verfahrenBisher : Bool) : Option Bool :=
  if !ab2023 beanstandung then none
  else if t ≠ .anbahnungWerbungOderAusuebung then some false
  else
    match unter18 geburt beanstandung with
    | none => none
    | some false => some false
    | some true =>
      if Datum.vollendetAmAnfang geburt beanstandung 14 then some (!verfahrenBisher) else none

theorem jugendliche_grenze :
    keineStrafe ⟨2012, 3, 1⟩ ⟨2026, 3, 1⟩ .anbahnungWerbungOderAusuebung false = some true ∧
    keineStrafe ⟨2012, 3, 2⟩ ⟨2026, 3, 1⟩ .anbahnungWerbungOderAusuebung false = none ∧
    keineStrafe ⟨2009, 3, 1⟩ ⟨2027, 2, 28⟩ .anbahnungWerbungOderAusuebung false = some true ∧
    keineStrafe ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ .anbahnungWerbungOderAusuebung false = some false ∧
    keineStrafe ⟨2012, 3, 1⟩ ⟨2026, 3, 1⟩ .anbahnungWerbungOderAusuebung true = some false ∧
    keineStrafe ⟨2012, 3, 1⟩ ⟨2026, 3, 1⟩ .sonstige false = some false := by decide +kernel

/-- § 17 Abs 8 Satz 4: Höchstbetrag der Geldstrafe in Cent und Höchstdauer der Ersatzfreiheitsstrafe in Tagen, wenn die
Jugendliche oder der Jugendliche aus eigenem Verschulden nicht am Beratungsgespräch teilnimmt; `none`: keine Strafe nach
diesem Satz. -/
def strafeOhneGespraech (keineStrafeNachSatz1 aufgetragen teilgenommen verschulden : Bool) : Option (Nat × Nat) :=
  if keineStrafeNachSatz1 && aufgetragen && !teilgenommen && verschulden then some (20000, 2) else none

example : strafeOhneGespraech true true false true = some (20000, 2) := by decide
example : strafeOhneGespraech true true false false = none := by decide
example : strafeOhneGespraech true true true true = none := by decide
example : strafeOhneGespraech true false false true = none := by decide
example : strafeOhneGespraech false true false true = none := by decide

/-- § 17 Abs 9a: Kann die Behörde von Verfolgung oder Strafe absehen? `imFahrzeug`: Anbahnung oder Ausübung im Fahrzeug der
anbietenden Person; `erlaubterBereich`: Tathandlung in einem Bereich des § 9 Abs 1; `schutzinteressenNichtEntgegen`: Wertung.
`ja` heißt „kann“ (Ermessen), nicht „ist abzusehen“. `none` vor dem 1. Juni 2023. -/
def absehenMoeglich (tat : Datum) (imFahrzeug erlaubterBereich : Bool) (schutzinteressenNichtEntgegen : Wertung) :
    Option Wertung :=
  if ab2023 tat then
    some (Wertung.und (Wertung.ofBool (imFahrzeug && erlaubterBereich)) schutzinteressenNichtEntgegen)
  else none

example : absehenMoeglich ⟨2026, 1, 1⟩ true true .ja = some .ja := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ true true .offen = some .offen := by decide
example : absehenMoeglich ⟨2026, 1, 1⟩ false true .offen = some .nein := by decide

/-- § 17 Abs 7: Liegt überhaupt eine Verwaltungsübertretung vor? Nein, wenn die Tat zugleich einen gerichtlich strafbaren
Tatbestand bildet. `tatbestandNach17`: die Tat erfüllt einen Tatbestand des § 17 (Tatsache). -/
def verwaltungsuebertretung (tat : Datum) (tatbestandNach17 gerichtlichStrafbar : Bool) : Option Bool :=
  if ab2023 tat then some (tatbestandNach17 && !gerichtlichStrafbar) else none

example : verwaltungsuebertretung ⟨2026, 1, 1⟩ true true = some false := by decide
example : verwaltungsuebertretung ⟨2026, 1, 1⟩ true false = some true := by decide

end AustrianLawLean.WrProstG.Verfahren
