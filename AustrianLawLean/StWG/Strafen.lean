import AustrianLawLean.StWG.Gesetze

/-!
# Starkstromwege: Verwaltungsstrafen (§ 26 Bund, § 15 Wien, § 23 Oö, § 22 Stmk, § 23 Bgld, § 23 Vbg)

**Fassungen** (RIS, abgerufen am 28. und 29. Dezember 2026; wo keine Dokumentnummer steht, nach der Gesamtfassung):

* Bund § 26 `NOR40023560` (ab 1. Jänner 2002). Wien § 15 `LWI40013223` (ab 2019). Oö § 23 `LOO40023507` (ab 20. April
  2022). Stmk § 22 `LST40005903` (ab 2002). Bgld § 23 `LBG40015490` (ab 2014). Vbg § 23 `LVB40044986` (ab 1. April 2025).

**Wortlaut** (Bund § 26 Abs 1): „Wer vorsätzlich oder grobfahrlässig der Bestimmung des § 3 zuwiderhandelt, begeht,
sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, eine Verwaltungsübertretung.“ Abs 3:
„so beginnt die Verjährung erst nach Beseitigung des gesetzwidrigen Zustandes.“ Wien § 15 Abs 1: „Wer gegen ein in
diesem Gesetz ausdrücklich normiertes Gebot oder Verbot verstößt, begeht eine Verwaltungsübertretung“ und „Der Versuch
ist strafbar.“ Vorarlberg § 23 Abs 2: „mit einer Geldstrafe bis zu 2.000 Euro, bei besonders erschwerenden Umständen mit
einer Geldstrafe bis zu 7.000 Euro zu bestrafen.“

VStG § 5 Abs 1 (`NOR40205627`): „Wenn eine Verwaltungsvorschrift über das Verschulden nicht anderes bestimmt, genügt zur
Strafbarkeit fahrlässiges Verhalten.“

## Rechtsprechung

Keine Entscheidung zu den Strafbestimmungen der Starkstromwegegesetze unter den jeweils ersten zehn Treffern der
RIS-Suchen „Starkstromwegegesetz“ (OGH, VwGH, VfGH; 28. Dezember 2026).

## Befunde

* Nur Bund und Steiermark verlangen Vorsatz oder grobe Fahrlässigkeit; nach den anderen Gesetzen genügt nach VStG § 5
  Abs 1 Fahrlässigkeit (`leichte_fahrlaessigkeit`).
* Die Höchstgeldstrafe für das Bauen ohne Bewilligung liegt zwischen 2 000 Euro (Vorarlberg, ohne erschwerende Umstände)
  und 7 000 Euro (Vorarlberg, besonders erschwerend) (`hoechststrafe_ohne_bewilligung`).
* Burgenland zählt die strafbaren Unterlassungen auf; der Baubeginn ohne Anzeige steht nicht darin (`bgld_baubeginn_nicht_genannt`).

## Lesarten

Ob der Wiener Betrieb ohne Fertigstellungs- oder Außerbetriebnahmeanzeige ein „ausdrücklich normiertes Gebot“ verletzt,
ist offen (Wien ordnet diese Anzeigen nicht ausdrücklich an).

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung (`fassungAb`) antwortet jede Funktion mit `none`; der Stichtag ist der Tag der Tat.

## Nicht modelliert

Die Strafbemessung; der Verfall (Wien § 15 Abs 2); die Subsidiarität gegenüber strengeren Strafvorschriften als
Tatbestandsmerkmal; § 33a VStG (Wien § 15 Abs 3); die Dokumentationspflichten aller Gesetze; die Wiener
Betriebsbeginnsanzeige (§ 8 Satz 2); die übrigen Tatbestände des Vorarlberger § 23 (lit a, c bis f, h, von lit g die Betriebsunterbrechung, und lit i über
Bewilligungsbescheide hinaus).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Strafbestimmungen der Starkstromwegegesetze (§ 26 Bund, § 15 Wien, § 23 Oö, Bgld, Vbg, § 22 Stmk) | `leichte_fahrlaessigkeit`, `hoechststrafe_ohne_bewilligung`, `bgld_baubeginn_nicht_genannt`

namespace AustrianLawLean.StWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verstöße, soweit die Strafbestimmungen sie unterscheiden. -/
inductive Delikt where
  /-- Errichtung, Änderung oder Erweiterung (bzw. Betrieb) ohne die erforderliche Bewilligung. -/
  | ohneBewilligung
  /-- Nichtbefolgen des Bewilligungsbescheides (Auflagen). -/
  | bescheidNichtBefolgt
  /-- Baubeginn nicht kundgemacht oder angezeigt. -/
  | baubeginnNichtGemeldet
  /-- Fertigstellung nicht angezeigt. -/
  | fertigstellungNichtAngezeigt
  /-- Dauernde Außerbetriebnahme nicht angezeigt. -/
  | ausserbetriebNichtAngezeigt
  /-- Abtragungspflicht nach dem Erlöschen nicht erfüllt. -/
  | abtragungUnterlassen
  deriving DecidableEq, Repr

/-- Höchststrafe. Beträge in Cent, Arrest in Wochen. -/
structure Rahmen where
  geldMax : Nat
  /-- Höchstdauer des Arrests in Wochen, wenn das Gesetz Arrest nennt. -/
  arrestWochen : Option Nat
  /-- Ist der Arrest nur für den Fall der Uneinbringlichkeit angedroht? -/
  arrestNurErsatz : Bool
  deriving DecidableEq, Repr

/-- Antwort auf die Frage nach dem Strafrahmen. -/
inductive Strafbarkeit where
  | rahmen (r : Rahmen)
  /-- Die Strafbestimmung nennt diesen Verstoß nicht. -/
  | nichtGenannt
  /-- Ob der Verstoß erfasst ist, lässt der Text offen. -/
  | offen
  deriving DecidableEq, Repr

private def primaer (geld wochen : Nat) : Strafbarkeit := .rahmen ⟨geld, some wochen, false⟩
private def ersatz (geld wochen : Nat) : Strafbarkeit := .rahmen ⟨geld, some wochen, true⟩

/-- Wien § 15 Abs 1: Bei erschwerenden Umständen dürfen Geld- und Arreststrafe nebeneinander verhängt werden; der Arrest ist
    dann nicht nur Ersatz. -/
private def wienRahmen (erschwerend : Bool) : Strafbarkeit := .rahmen ⟨210000, some 6, !erschwerend⟩

/-- Die Strafbestimmungen: welcher Rahmen gilt für den Verstoß. `erschwerend` hebt in Vorarlberg den Geldrahmen und erlaubt
    in Wien den Arrest neben der Geldstrafe. Vorarlberg kennt keine gesetzliche Abtragungspflicht: Strafbar ist erst das
    Zuwiderhandeln gegen einen Auftrag der Behörde (§ 23 Abs 1 lit i), den das Delikt nicht angibt (`offen`). Ebenso
    `offen` ist dort die unterlassene Fertigstellungsanzeige: Strafbar ist, wer den Betrieb vor ihr beginnt (lit f). Wien spricht von erschwerenden, Vorarlberg von besonders erschwerenden Umständen; ob sie vorliegen, ist Eingabe. -/
def strafrahmen (g : Gesetz) (stichtag : Datum) (d : Delikt) (erschwerend : Bool) : Option Strafbarkeit :=
  if giltAm .strafe g stichtag = false then none
  else some (match g, d with
    | .bund, .ohneBewilligung => primaer 218000 6
    | .bund, .bescheidNichtBefolgt => primaer 72600 2
    | .bund, .baubeginnNichtGemeldet => primaer 72600 2
    | .bund, .fertigstellungNichtAngezeigt => primaer 72600 2
    | .bund, .ausserbetriebNichtAngezeigt => primaer 72600 2
    | .bund, .abtragungUnterlassen => .nichtGenannt
    | .ooe, .ohneBewilligung => primaer 220000 6
    | .ooe, .bescheidNichtBefolgt => primaer 72000 2
    | .ooe, .baubeginnNichtGemeldet => primaer 72000 2
    | .ooe, .fertigstellungNichtAngezeigt => primaer 72000 2
    | .ooe, .ausserbetriebNichtAngezeigt => primaer 72000 2
    | .ooe, .abtragungUnterlassen => .nichtGenannt
    | .stmk, .ohneBewilligung => primaer 218000 6
    | .stmk, .bescheidNichtBefolgt => primaer 72700 2
    | .stmk, .baubeginnNichtGemeldet => .nichtGenannt
    | .stmk, .fertigstellungNichtAngezeigt => primaer 72700 2
    | .stmk, .ausserbetriebNichtAngezeigt => primaer 72700 2
    | .stmk, .abtragungUnterlassen => .nichtGenannt
    | .wien, .ohneBewilligung => wienRahmen erschwerend
    | .wien, .bescheidNichtBefolgt => .offen
    | .wien, .baubeginnNichtGemeldet => wienRahmen erschwerend
    | .wien, .fertigstellungNichtAngezeigt => .offen
    | .wien, .ausserbetriebNichtAngezeigt => .offen
    | .wien, .abtragungUnterlassen => wienRahmen erschwerend
    | .bgld, .ohneBewilligung => ersatz 220000 6
    | .bgld, .bescheidNichtBefolgt => ersatz 220000 6
    | .bgld, .baubeginnNichtGemeldet => .nichtGenannt
    | .bgld, .fertigstellungNichtAngezeigt => .nichtGenannt
    | .bgld, .ausserbetriebNichtAngezeigt => ersatz 73000 2
    | .bgld, .abtragungUnterlassen => ersatz 73000 2
    | .vbg, .baubeginnNichtGemeldet => .nichtGenannt
    | .vbg, .fertigstellungNichtAngezeigt => .offen
    | .vbg, .abtragungUnterlassen => .offen
    | .vbg, _ => .rahmen ⟨if erschwerend then 700000 else 200000, none, false⟩)

/-- Der Grad des Verschuldens, soweit er eine Rolle spielt. -/
inductive Schuld where
  | vorsatz
  | grobeFahrlaessigkeit
  | leichteFahrlaessigkeit
  | keines
  deriving DecidableEq, Repr

/-- § 26 Bund und § 22 Stmk verlangen Vorsatz oder grobe Fahrlässigkeit; sonst genügt Fahrlässigkeit (VStG § 5 Abs 1). -/
def verschuldenReicht (g : Gesetz) (stichtag : Datum) (s : Schuld) : Option Bool :=
  if giltAm .strafe g stichtag = false then none
  else some (match s with
    | .vorsatz | .grobeFahrlaessigkeit => true
    | .leichteFahrlaessigkeit => !(g = .bund || g = .stmk)
    | .keines => false)

/-- Wien § 15 Abs 1, Vbg § 23 Abs 3: Der Versuch ist strafbar. Die anderen Gesetze erklären ihn nicht für strafbar, und ohne
    ausdrückliche Anordnung ist er es nicht (VStG § 8 Abs 1). -/
def versuchStrafbar (g : Gesetz) (stichtag : Datum) : Option Wertung :=
  if giltAm .strafe g stichtag = false then none
  else some (if g = .wien ∨ g = .vbg then .ja else .nein)

/-- § 26 Abs 3 (Bund), § 22 Abs 3 (Stmk), § 23 Abs 3 (Bgld): Bei ohne Bewilligung errichteten Anlagen beginnt die
    Verjährung erst nach Beseitigung des gesetzwidrigen Zustands. -/
def verjaehrungErstNachBeseitigung (g : Gesetz) (stichtag : Datum) (ohneBewilligungErrichtet : Bool) : Option Wertung :=
  if giltAm .strafe g stichtag = false then none
  else if ohneBewilligungErrichtet = false then some .offen
  else some (if g = .bund ∨ g = .stmk ∨ g = .bgld then .ja else .offen)

/-- Leichte Fahrlässigkeit genügt nur dort nicht, wo das Gesetz grobes Verschulden verlangt. -/
theorem leichte_fahrlaessigkeit (g : Gesetz) (stichtag : Datum) (hs : giltAm .strafe g stichtag = true) :
    verschuldenReicht g stichtag .leichteFahrlaessigkeit = some false ↔ g = .bund ∨ g = .stmk := by
  cases g <;> simp [verschuldenReicht, hs]

/-- Für das Bauen ohne Bewilligung liegt der Höchstbetrag zwischen 2 000 und 7 000 Euro. -/
theorem hoechststrafe_ohne_bewilligung (g : Gesetz) (stichtag : Datum) (e : Bool)
    (hs : giltAm .strafe g stichtag = true) :
    ∃ r, strafrahmen g stichtag .ohneBewilligung e = some (.rahmen r) ∧ 200000 ≤ r.geldMax ∧ r.geldMax ≤ 700000 := by
  cases g <;> cases e <;> simp [strafrahmen, hs, primaer, ersatz, wienRahmen]

/-- Burgenland nennt den unterlassenen Hinweis auf den Baubeginn nicht. -/
theorem bgld_baubeginn_nicht_genannt (stichtag : Datum) (e : Bool) (hs : giltAm .strafe .bgld stichtag = true) :
    strafrahmen .bgld stichtag .baubeginnNichtGemeldet e = some .nichtGenannt := by
  simp [strafrahmen, hs]

example : strafrahmen .bund ⟨2026, 3, 2⟩ .ohneBewilligung false = some (.rahmen ⟨218000, some 6, false⟩) := by decide
example : strafrahmen .stmk ⟨2026, 3, 2⟩ .bescheidNichtBefolgt false = some (.rahmen ⟨72700, some 2, false⟩) := by decide
example : strafrahmen .wien ⟨2026, 3, 2⟩ .abtragungUnterlassen false = some (.rahmen ⟨210000, some 6, true⟩) := by decide
example : strafrahmen .wien ⟨2026, 3, 2⟩ .ohneBewilligung true = some (.rahmen ⟨210000, some 6, false⟩) := by decide
example : strafrahmen .vbg ⟨2026, 3, 2⟩ .abtragungUnterlassen false = some .offen := by decide

/-- Vorarlberg: Ohne Fertigstellungsanzeige hängt die Strafbarkeit davon ab, ob der Betrieb schon begonnen hat (lit f). -/
example : strafrahmen .vbg ⟨2026, 3, 2⟩ .fertigstellungNichtAngezeigt false = some .offen := by decide
example : strafrahmen .wien ⟨2026, 3, 2⟩ .bescheidNichtBefolgt false = some .offen := by decide
example : strafrahmen .bgld ⟨2026, 3, 2⟩ .abtragungUnterlassen false = some (.rahmen ⟨73000, some 2, true⟩) := by decide
example : strafrahmen .vbg ⟨2026, 3, 2⟩ .ohneBewilligung false = some (.rahmen ⟨200000, none, false⟩) := by decide
example : strafrahmen .vbg ⟨2026, 3, 2⟩ .ohneBewilligung true = some (.rahmen ⟨700000, none, false⟩) := by decide
example : strafrahmen .ooe ⟨2026, 3, 2⟩ .abtragungUnterlassen false = some .nichtGenannt := by decide
example : strafrahmen .ooe ⟨1960, 1, 1⟩ .ohneBewilligung false = none := by decide
example : verschuldenReicht .bund ⟨2026, 3, 2⟩ .grobeFahrlaessigkeit = some true := by decide
example : verschuldenReicht .wien ⟨2026, 3, 2⟩ .leichteFahrlaessigkeit = some true := by decide
example : verschuldenReicht .wien ⟨2026, 3, 2⟩ .keines = some false := by decide
example : versuchStrafbar .vbg ⟨2026, 3, 2⟩ = some .ja := by decide
example : versuchStrafbar .bund ⟨2026, 3, 2⟩ = some .nein := by decide
example : verjaehrungErstNachBeseitigung .bgld ⟨2026, 3, 2⟩ true = some .ja := by decide
example : verjaehrungErstNachBeseitigung .ooe ⟨2026, 3, 2⟩ true = some .offen := by decide
example : verjaehrungErstNachBeseitigung .bund ⟨2026, 3, 2⟩ false = some .offen := by decide

end AustrianLawLean.StWG
