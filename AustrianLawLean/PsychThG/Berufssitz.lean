import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Berufssitz, Hausbesuch, Online-Psychotherapie und Beendigung (§§ 37 bis 39, § 52 Abs 2 bis 4, § 59 Abs 2 PThG 2024)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer 20012578.
Dokumentnummern: § 37 `NOR40261808`, § 38 `NOR40261809`, § 39 `NOR40261810`, § 52 `NOR40261823`, § 59 `NOR40261830`, § 67 `NOR40271125`.

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 37 Abs 2 PThG 2024:** „Jede bzw. jeder Berufsangehörige hat mindestens einen Berufssitz oder Arbeitsort in Österreich zu
  bestimmen. Berufsangehörige dürfen nur zwei Berufssitze haben.“
* **§ 59 Abs 2 PThG 2024:** „Berufsangehörige, die mit Ablauf des 31. Dezember 2024 mehr als zwei Berufssitze haben, dürfen diese
  entgegen der Bestimmung des § 37 Abs. 1 behalten.“
* **§ 37 Abs 4 PThG 2024:** „Die Durchführung einzelner psychotherapeutischer Interventionen kann auch außerhalb des
  Berufssitzes oder Arbeitsortes stattfinden, soweit dies für die psychotherapeutische Leistung notwendig und die Einhaltung aller
  Berufspflichten gewährleistet ist.“
* **§ 37 Abs 5 PThG 2024:** „Berufsangehörige dürfen bei fachlich begründeter Notwendigkeit, insbesondere bei eingeschränkter
  Mobilität der Patientin bzw. des Patienten, Hausbesuche durchführen, sofern hierbei die Einhaltung aller Berufspflichten
  gewährleistet ist.“
* **§ 38 Abs 1 bis 3 PThG 2024:** „Die freiberufliche Ausübung der Psychotherapie ohne Berufssitz ist verboten.“ „Für die
  vorübergehende Erbringung von Dienstleistungen in der Psychotherapie im Rahmen des freien Dienstleistungsverkehrs ist die
  Begründung eines Berufssitzes in Österreich nicht erforderlich.“ „Berufsangehörige haben ihre Tätigkeit an einem entsprechend
  räumlich und sachlich ausgestatteten Ort, der von einem allfälligen privaten Wohnbereich klar und eindeutig getrennt ist,
  auszuüben.“
* **§ 38 Abs 5 PThG 2024:** „Der Berufssitz ist durch Anbringung zumindest des Namens der bzw. des Berufsangehörigen und der
  verpflichtenden Berufsbezeichnung gemäß § 8 Abs. 1 samt Angabe des zutreffenden psychotherapeutischen Clusters zu
  kennzeichnen.“
* **§ 39 PThG 2024:** „Berufsangehörige dürfen psychotherapeutische Leistungen bei fachlich oder örtlich begründeter
  Notwendigkeit im Einvernehmen mit Patientinnen bzw. Patienten IT-gestützt (Informationstechnologie-gestützt) oder fernmündlich
  jeweils synchron audio- und videobasiert erbringen, sofern hierbei die Einhaltung aller Berufspflichten, der Verschwiegenheit
  sowie der bestmöglichen Barrierefreiheit im digitalen Raum gewährleistet ist.“ Abs 2: „Die Begründung der Notwendigkeit von
  Online-Psychotherapie gemäß Abs. 1 ist zu dokumentieren.“
* **§ 52 Abs 2 PThG 2024:** „Eine Beendigung der Berufstätigkeit liegt auch dann vor, wenn bei fehlendem Berufssitz bzw.
  Arbeitsort in Österreich trotz behördlicher Aufforderung keine Mitteilung über eine Beendigung der Berufstätigkeit gemäß Abs. 1
  erfolgt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Zeitlicher Geltungsbereich

Seit 1. Jänner 2025 (§ 67 Abs 1), Stammfassung. Die Funktionen rechnen das geltende Recht; für frühere Sachverhalte gilt das
Psychotherapiegesetz BGBl. Nr. 361/1990 (nicht modelliert). Die Mitteilung der Beendigung binnen eines Monats (§ 52 Abs 1)
steht in `PsychThG.Pflichten`.

## Lesarten

* **„fernmündlich jeweils synchron audio- und videobasiert“ (§ 39 Abs 1):** „jeweils“ bezieht „audio- und videobasiert“ auf
  beide Wege, auch auf das Fernmündliche. Ein Telefonat ohne Bild ist daher nicht zulässig (`nein`).
* **Drei Berufssitze:** „nur zwei“ ist eine Höchstzahl; Arbeitsorte (in einem Arbeitsverhältnis) zählen nicht dazu.
* **Altbestand (§ 59 Abs 2):** Der Verweis auf § 37 Abs 1 meint offenbar § 37 Abs 2 (Seite „Fehler“); das Modell liest ihn so.
  „diese … behalten“ deckt höchstens so viele Sitze wie am 31. Dezember 2024. Ob nach Aufgabe eines alten Sitzes ein neuer an
  seine Stelle treten darf, solange es mehr als zwei sind, ist `offen`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 beim OGH und beim VwGH mit ‚PThG 2024 §38‘ und ‚§39‘: keine Treffer. Die Rechtsprechung zum
Berufssitz nach dem Gesetz von 1990 wurde nicht untersucht.

## Befunde

* **Ohne Berufssitz keine freiberufliche Praxis (`ohne_berufssitz_nicht`):** Ein Arbeitsort genügt für die Ausübung im
  Arbeitsverhältnis, nicht für die freiberufliche.
* **Online nur bei Notwendigkeit (`online_ohne_notwendigkeit`):** Der Wunsch der Patientin allein genügt nach dem Wortlaut
  nicht; es braucht eine fachlich oder örtlich begründete Notwendigkeit und das Einvernehmen.

## Nicht modelliert

* Aus anderen Teilen des Gesetzes, mit Rechtsfolgen, in keinem Modul abgebildet: § 23 Abs 4 (fakultative Daten), Abs 6 und 10
  (Aufbewahrung und Löschung), § 64 (Vernichtung von Dokumentationen nach dem Gesetz von 1990) und § 65 (Verständigungs- und
  Auskunftspflichten der Behörden und Gerichte).

* @nicht-modelliert 20012578/p37/abs1: Begriff der Berufsausübung, Verweis auf §§ 6 und 7.
* @nicht-modelliert 20012578/p37/abs3: Einzel-, Paar- oder Gruppensetting: erlaubt, ohne Voraussetzung.
* @nicht-modelliert 20012578/p52/abs2/satz2: Feststellung durch Bescheid der Landeshauptfrau bzw. des Landeshauptmanns und
  Benachrichtigung.
* @nicht-modelliert 20012578/p52/abs5: Wahrnehmung von Amts wegen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 38, 39, 52, 59 PThG 2024 | `ohne_berufssitz_nicht`, `online_ohne_notwendigkeit`, `berufssitze_grenzen`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychThG.Berufssitz

/-- Inkrafttreten (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-- Wo jemand arbeitet. -/
structure Praxis where
  /-- Zahl der Berufssitze in Österreich (freiberuflich). -/
  berufssitze : Nat
  /-- Zahl der Arbeitsorte in Österreich (Arbeitsverhältnis). -/
  arbeitsorte : Nat
  /-- Zahl der Berufssitze mit Ablauf des 31. Dezember 2024 (§ 59 Abs 2). -/
  berufssitze2024 : Nat
  /-- Unter den heutigen Berufssitzen sind solche, die es Ende 2024 noch nicht gab. -/
  neuSeit2025 : Bool
  /-- Mit dem Antrag auf Eintragung wurde die Nichtausübung gemeldet und die Aufnahme noch nicht (§ 24 Abs 2). -/
  nichtausuebungGemeldet : Bool

/-- § 37 Abs 2 mit § 59 Abs 2: mindestens ein Berufssitz oder Arbeitsort, höchstens zwei Berufssitze, außer es handelt sich um
    den behaltenen Altbestand von mehr als zwei. Ohne jeden Ort offen, wenn die Nichtausübung gemeldet ist: Dann „kann“ nach
    § 24 Abs 2 auf die Bekanntgabe verzichtet werden.
    @key 20012578/p37/abs2
    @key 20012578/p59/abs2 -/
def ortsZahlZulaessig (p : Praxis) : Wertung :=
  if p.berufssitze + p.arbeitsorte == 0 then (if p.nichtausuebungGemeldet then .offen else .nein)
  else if p.berufssitze ≤ 2 then .ja
  else if p.berufssitze2024 < p.berufssitze then .nein
  else if p.neuSeit2025 then .offen
  else .ja

/-- § 38 Abs 1, 2: Steht der Ausübung das Fehlen eines Berufssitzes entgegen? `true`, wenn nicht: nicht freiberuflich, oder ein
    Berufssitz, oder vorübergehende Dienstleistung nach § 34.
    @key 20012578/p38/abs1
    @key 20012578/p38/abs2 -/
def berufssitzErfordernisErfuellt (freiberuflich voruebergehendeDienstleistung : Bool) (p : Praxis) : Bool :=
  !freiberuflich || voruebergehendeDienstleistung || 1 ≤ p.berufssitze

/-- § 38 Abs 3: ausgestattet und vom privaten Wohnbereich klar getrennt.
    @key 20012578/p38/abs3 -/
def ortGeeignet (ausgestattet : Wertung) (getrenntVomWohnbereich : Wertung) : Wertung :=
  Wertung.und ausgestattet getrenntVomWohnbereich

/-- § 38 Abs 4: besondere Anforderungen der Behandlung, Präsenz und Erreichbarkeit, bestmöglicher barrierefreier Zugang.
    @key 20012578/p38/abs4 -/
def sitzAnforderungen (genuegtBehandlung erreichbar barrierefrei : Wertung) : Wertung :=
  Wertung.und genuegtBehandlung (Wertung.und erreichbar barrierefrei)

example : sitzAnforderungen .ja .ja .ja = .ja ∧ sitzAnforderungen .ja .ja .offen = .offen ∧
    sitzAnforderungen .nein .ja .ja = .nein := by decide

/-- § 38 Abs 5: Kennzeichnung mit Name, Berufsbezeichnung und Cluster („zumindest“).
    @key 20012578/p38/abs5 -/
def kennzeichnungGenuegt (name berufsbezeichnung cluster : Bool) : Bool := name && berufsbezeichnung && cluster

/-- § 37 Abs 4: einzelne Interventionen außerhalb: nur soweit notwendig und alle Berufspflichten gewährleistet. Sagt nur, ob
    Abs 4 das deckt.
    @key 20012578/p37/abs4 -/
def ausserhalbGedeckt (einzelneIntervention : Bool) (notwendig pflichtenGewahrt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool einzelneIntervention) (Wertung.und notwendig pflichtenGewahrt)

/-- § 37 Abs 5: Hausbesuch bei fachlich begründeter Notwendigkeit, sofern die Berufspflichten gewährleistet sind. Die
    eingeschränkte Mobilität ist nur ein Beispiel; die Notwendigkeit bleibt Wertung.
    @key 20012578/p37/abs5 -/
def hausbesuchZulaessig (notwendig pflichtenGewahrt : Wertung) : Wertung := Wertung.und notwendig pflichtenGewahrt

/-- Die Art der Übertragung. -/
inductive Uebertragung where
  /-- IT-gestützt mit Ton und Bild, gleichzeitig. -/
  | videoSynchron
  /-- Telefonat ohne Bild. -/
  | telefon
  /-- zeitversetzt (E-Mail, Sprachnachricht) oder schriftlicher Chat. -/
  | schriftlichOderZeitversetzt
  deriving DecidableEq

/-- Die Lage einer Online-Stunde. -/
structure Online where
  art : Uebertragung
  /-- fachlich oder örtlich begründete Notwendigkeit. -/
  notwendig : Wertung := .offen
  /-- Einvernehmen mit der Patientin bzw. dem Patienten. -/
  einvernehmen : Bool
  /-- Berufspflichten, Verschwiegenheit und bestmögliche Barrierefreiheit gewährleistet. -/
  pflichtenGewahrt : Wertung := .offen

/-- § 39 Abs 1: Dürfen psychotherapeutische Leistungen so erbracht werden?
    @key 20012578/p39/abs1 -/
def onlineZulaessig (o : Online) : Wertung :=
  let form : Wertung := match o.art with
    | .videoSynchron => .ja
    | .telefon => .nein
    | .schriftlichOderZeitversetzt => .nein
  Wertung.und form (Wertung.und o.notwendig (Wertung.und (Wertung.ofBool o.einvernehmen) o.pflichtenGewahrt))

/-- § 39 Abs 2: Die Begründung der Notwendigkeit ist zu dokumentieren.
    @key 20012578/p39/abs2 -/
def onlineDokumentationErfuellt (begruendungDokumentiert : Bool) : Bool := begruendungDokumentiert

/-- § 52 Abs 2: Fiktion der Beendigung: kein Berufssitz und Arbeitsort, behördliche Aufforderung, keine Mitteilung.
    @key 20012578/p52/abs2/satz1 -/
def giltAlsBeendet (p : Praxis) (aufgefordert mitgeteilt : Bool) : Bool :=
  p.berufssitze + p.arbeitsorte == 0 && aufgefordert && !mitgeteilt

/-- § 52 Abs 3, 4: Nach der Streichung sind die Daten zehn Jahre aufzubewahren, länger, wenn der Schutz der öffentlichen
    Gesundheit es erfordert. Ergebnis ist der frühestmögliche Tag des Fristablaufs. Streichung und nichtöffentliche Evidenz selbst sind nicht
    abgebildet.
    @key 20012578/p52/abs3
    @key 20012578/p52/abs4 -/
def aufbewahrungsendeNachStreichung (gestrichen : Datum) : Datum := gestrichen.plusJahre 10

/-! ## Mit Stichtag -/

/-- `ortsZahlZulaessig` für den Tag `stichtag`; `none` vor dem Inkrafttreten. -/
def ortsZahlZulaessigAm (stichtag : Datum) (p : Praxis) : Option Wertung :=
  if Datum.lt stichtag inkraft then none else some (ortsZahlZulaessig p)

/-- `onlineZulaessig` für eine Leistung am Tag `stichtag`; `none` vor dem Inkrafttreten. -/
def onlineZulaessigAm (stichtag : Datum) (o : Online) : Option Wertung :=
  if Datum.lt stichtag inkraft then none else some (onlineZulaessig o)

example : ortsZahlZulaessigAm ⟨2024, 12, 31⟩ ⟨1, 0, 0, false, false⟩ = none ∧
    ortsZahlZulaessigAm ⟨2025, 1, 1⟩ ⟨1, 0, 0, false, false⟩ = some .ja ∧
    onlineZulaessigAm ⟨2024, 12, 31⟩ ⟨.telefon, .ja, true, .ja⟩ = none ∧
    onlineZulaessigAm ⟨2025, 1, 1⟩ ⟨.telefon, .ja, true, .ja⟩ = some .nein := by decide

/-! ## Sätze -/

/-- Freiberuflich ohne Berufssitz geht nicht, auch mit Arbeitsort; vorübergehende Dienstleistung braucht keinen (entfaltet nur
    die Definition). -/
theorem ohne_berufssitz_nicht (n m : Nat) (b : Bool) :
    berufssitzErfordernisErfuellt true false ⟨0, n, m, b, false⟩ = false ∧
    berufssitzErfordernisErfuellt true true ⟨0, n, m, b, false⟩ = true ∧
    berufssitzErfordernisErfuellt false false ⟨0, n, m, b, false⟩ = true := by
  exact ⟨rfl, rfl, rfl⟩

/-- Zwei Berufssitze ja, drei neue nein; drei alte bleiben, vier statt drei nicht. -/
theorem berufssitze_grenzen :
    ortsZahlZulaessig ⟨2, 3, 0, false, false⟩ = .ja ∧ ortsZahlZulaessig ⟨3, 0, 2, false, false⟩ = .nein ∧
    ortsZahlZulaessig ⟨3, 0, 3, false, false⟩ = .ja ∧ ortsZahlZulaessig ⟨4, 0, 3, false, false⟩ = .nein ∧
    ortsZahlZulaessig ⟨3, 0, 4, true, false⟩ = .offen ∧ ortsZahlZulaessig ⟨0, 1, 0, false, false⟩ = .ja ∧
    ortsZahlZulaessig ⟨0, 0, 3, false, false⟩ = .nein ∧
    ortsZahlZulaessig ⟨0, 0, 0, false, true⟩ = .offen := by decide

/-- Ohne Notwendigkeit oder ohne Einvernehmen keine Online-Psychotherapie, was auch sonst gilt. -/
theorem online_ohne_notwendigkeit (o : Online) (h : o.notwendig = .nein ∨ o.einvernehmen = false) :
    onlineZulaessig o = .nein := by
  obtain ⟨a, n, e, p⟩ := o
  cases a <;> cases n <;> cases e <;> cases p <;> simp at h <;> rfl

/-- Video ja, Telefon und Schriftliches nein. -/
theorem online_formen :
    onlineZulaessig ⟨.videoSynchron, .ja, true, .ja⟩ = .ja ∧
    onlineZulaessig ⟨.telefon, .ja, true, .ja⟩ = .nein ∧
    onlineZulaessig ⟨.schriftlichOderZeitversetzt, .ja, true, .ja⟩ = .nein := by decide

example : giltAlsBeendet ⟨0, 0, 0, false, false⟩ true false = true ∧ giltAlsBeendet ⟨0, 0, 0, false, false⟩ false false = false ∧
    giltAlsBeendet ⟨1, 0, 0, false, false⟩ true false = false ∧ giltAlsBeendet ⟨0, 0, 0, false, false⟩ true true = false := by decide

example : aufbewahrungsendeNachStreichung ⟨2027, 3, 1⟩ = ⟨2037, 3, 1⟩ := by decide +kernel

example : ortGeeignet .ja .nein = .nein ∧ ortGeeignet .ja .ja = .ja := by decide
example : kennzeichnungGenuegt true true true = true ∧ kennzeichnungGenuegt true true false = false := by decide
example : ausserhalbGedeckt true .ja .ja = .ja ∧ ausserhalbGedeckt false .ja .ja = .nein := by decide
example : hausbesuchZulaessig .ja .ja = .ja ∧ hausbesuchZulaessig .nein .ja = .nein := by decide
example : onlineDokumentationErfuellt false = false := by decide

end AustrianLawLean.PsychThG.Berufssitz
