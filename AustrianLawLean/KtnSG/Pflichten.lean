import AustrianLawLean.KtnSG.Sammlung

/-!
# Kärntner Sammlungsgesetz: Ausnahmen, Ausweise, Aberkennung, Zuständigkeit, Strafen und Verfall (§§ 2, 4 bis 6, 9 K-SG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026, CC BY 4.0. Kärntner Sammlungsgesetz, LGBl. Nr. 4/1984,
Gesetzesnummer `10000095`: § 2 (`LKT12000885`), § 4 (`LKT40009551`, seit 1. 1. 2014), § 5 (`LKT40008264`, seit 1. 9. 2012),
§ 6 (`LKT40009552`, seit 1. 1. 2014), § 9 (`LKT12000892`).

Zitate (wörtlich, mit […] gekürzt):
* **§ 2** (`LKT12000885`): „Einer Sammlungsbewilligung bedürfen nicht: a) Sammlungen, die vom Bund, vom Land, von einer Gemeinde oder
  von einem Gemeindeverband veranstaltet werden; b) Sammlungen, die von Angehörigen einer Schule innerhalb des Schulgebäudes
  veranstaltet werden; c) Sammlungen, die von einer gesetzlich anerkannten Kirche oder Religionsgemeinschaft unter ihren Angehörigen für
  kirchliche Zwecke veranstaltet werden;“ (d bis m: Versand und Medien, gemeinsame Interessen, geschlossene Veranstaltungen, Betriebe,
  Hausbewohner, Festabzeichen, Parteien, Schwarzes Kreuz, Rotes Kreuz, Feuerwehr.)
* **§ 2 lit j** (`LKT12000885`): „Sammlungen, die von politischen Parteien für ihre Zwecke veranstaltet werden, wobei die
  Parteibezeichnung eindeutig erkennbar sein muß;“
* **§ 4 Abs 2** (`LKT40009551`): „Der Inhaber der Sammlungsbewilligung ist verpflichtet, Sammelausweise, Sammellisten (Sammelbücher) und
  Sammelbüchsen vor Beginn der Sammeltätigkeit durch die zuständige Behörde (§ 5) kennzeichnen zu lassen.“
* **§ 5 Abs 1** (`LKT40008264`): „[…] a) dem Bürgermeister bei Sammlungen, die sich auf das Gebiet einer Gemeinde beschränken und deren
  Ergebnis innerhalb derselben Gemeinde verwendet werden soll oder für Zwecke bestimmt ist, die dieser Gemeinde zugute kommen; b) der
  Bezirksverwaltungsbehörde bei Sammlungen, die sich auf das Gebiet eines politischen Bezirkes beschränken, soweit nicht nach lit. a die
  Gemeinde zuständig ist; c) der Landesregierung in allen übrigen Fällen.“
* **§ 6 Abs 3** (`LKT40009552`): „Die zuständige Verwaltungsbehörde kann die erteilte Sammlungsbewilligung mit Bescheid aberkennen und
  die Aberkennung auf Kosten des Inhabers der Sammlungsbewilligung öffentlich kundmachen, wenn bei der Durchführung der Sammlung gegen
  Bestimmungen dieses Gesetzes oder die Bewilligung verstoßen wurde.“
* **§ 9 Abs 4** (`LKT12000892`): „Bei Vorliegen von erschwerenden Umständen, im Falle des Abs 1 lit a auch ohne Vorliegen solcher
  Umstände, kann der Verfall des Sammlungsergebnisses ausgesprochen werden.“

## Geltungsbeginn

Jede Funktion mit Datum antwortet wie `KtnSG.Sammlung` erst ab dem 1. 1. 2014 (`none` davor), dem spätesten Inkrafttreten der
gebrauchten Paragraphen. Das RIS führt §§ 2 und 9 mit 1. 10. 1983, obwohl § 2 lit d Internet und elektronische Post nennt und § 9
Beträge in Euro; dieses Datum wird deshalb nicht verwendet.

## Rechtsprechung

Zu den hier modellierten Bestimmungen ist im RIS keine Entscheidung zum Kärntner Gesetz verzeichnet (Suchwort ‚Sammlungsgesetz‘,
Rechtssätze und Entscheidungstexte von VwGH, VfGH und Landesverwaltungsgerichten, 25. Dezember 2026); zu VfGH K II-4/79 und
VwGH 90/01/0217 siehe `KtnSG.Sammlung`.

## Befunde

* `ktn_partei_ohne_bezeichnung_nicht_ausgenommen`: Ohne eindeutig erkennbare Parteibezeichnung greift lit j nicht; eine andere
  Ausnahme (etwa lit d, e oder f) kann trotzdem greifen.
* `ktn_kirche_nur_kirchliche_zwecke`: Die Kirchenausnahme gilt nur für kirchliche Zwecke; gemeinnützige oder wohltätige Sammlungen
  der Kirche unter ihren Angehörigen erfasst lit c, anders als in Tirol, nicht.
* `ktn_verfall_nur_mit_erschwerung_oder_lit_a`: Wie in Tirol; den Verfall ohne verfolgbare Person regelt das K-SG aber nicht
  selbst (dafür § 17 Abs 3 VStG, nicht modelliert).

## Nicht modelliert

* Verhältnis zur gerichtlichen Strafbarkeit (§ 9 Abs 1 nennt sie nicht; dazu § 22 Abs 1 VStG), die Kundmachung der Aberkennung auf
  Kosten des Inhabers (§ 6 Abs 3), § 4 Abs 2 (Kennzeichnung vor Beginn).
* § 4 Abs 1 außer den Angaben selbst (Form des Ausweises), § 5 Abs 2 (Verständigungen), § 6 Abs 1 (in `KtnSG.Sammlung`) und Abs 2
  (Einsicht), § 7, § 8 (Mitwirkung der Bundespolizei).
* § 9 Abs 4 Satz 2 (Empfänger des Verfallenen), § 10 (überholt), § 11 (Inkrafttreten, Aufhebung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 4 bis 6, 9 K-SG (Ausnahmen, Ausweise, Aberkennung, Zuständigkeit, Strafen, Verfall) | `ktn_partei_ohne_bezeichnung_nicht_ausgenommen`, `ktn_verfall_nur_mit_erschwerung_oder_lit_a`

namespace AustrianLawLean.KtnSG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Sammlungsrecht
open AustrianLawLean.KtnSG.Sammlung (Sammlung verbotRegel)

/-! ## Ausnahmen (§ 2) -/

inductive Ausnahme where
  /-- lit a: Bund, Land, Gemeinde, Gemeindeverband -/
  | gebietskoerperschaft (veranstaltet : Bool)
  /-- lit b: Schulangehörige im Schulgebäude -/
  | schule (angehoerige imSchulgebaeude : Bool)
  /-- lit c: anerkannte Kirche oder Religionsgemeinschaft unter Angehörigen, für kirchliche Zwecke -/
  | kirche (anerkannt unterAngehoerigen kirchlicherZweck : Bool)
  /-- lit d: Versand (auch elektronische Post), Plakate, Presse, Film, Rundfunk, Internet -/
  | medium (versandOderMedium : Bool)
  /-- lit e: gemeinsame Interessen, untereinander -/
  | interessen (zusammengeschlossen untereinander : Bool)
  /-- lit f: geschlossene Veranstaltung, untereinander -/
  | veranstaltung (geschlossen untereinander : Bool)
  /-- lit g: Betrieb, Anstalt, Dienststelle, untereinander -/
  | betrieb (angehoerige untereinander : Bool)
  /-- lit h: Hausbewohner in eigenen Angelegenheiten, untereinander -/
  | haus (bewohner eigeneAngelegenheiten untereinander : Bool)
  /-- lit i: Verkauf von Festabzeichen ‚u. ä.‘ -/
  | festabzeichen (abzeichenOderAehnlich : Wertung)
  /-- lit j: politische Partei für ihre Zwecke, Bezeichnung eindeutig erkennbar -/
  | partei (partei eigeneZwecke bezeichnungErkennbar : Bool)
  /-- lit k: Österreichisches Schwarzes Kreuz, Betreuung von Kriegsgräbern -/
  | schwarzesKreuz (verein kriegsgraeber : Bool)
  /-- lit l: Österreichisches Rotes Kreuz, Erfüllung seiner Aufgaben -/
  | rotesKreuz (gesellschaft eigeneAufgaben : Bool)
  /-- lit m: Freiwillige Feuerwehr, Anschaffung von Ausrüstung -/
  | feuerwehr (freiwillig anschaffungAusruestung : Bool)

def ausnahmeRegel : Ausnahme → Wertung
  | .gebietskoerperschaft v => Wertung.ofBool v
  | .schule a g => Wertung.ofBool (a && g)
  | .kirche a u z => Wertung.ofBool (a && u && z)
  | .medium m => Wertung.ofBool m
  | .interessen z u => Wertung.ofBool (z && u)
  | .veranstaltung g u => Wertung.ofBool (g && u)
  | .betrieb a u => Wertung.ofBool (a && u)
  | .haus b e u => Wertung.ofBool (b && e && u)
  | .festabzeichen w => w
  | .partei p z k => Wertung.ofBool (p && z && k)
  | .schwarzesKreuz v k => Wertung.ofBool (v && k)
  | .rotesKreuz g a => Wertung.ofBool (g && a)
  | .feuerwehr f a => Wertung.ofBool (f && a)

/-- § 2 am Stichtag `stichtag` (ab 1. 1. 2014, Kopf). -/
def ausnahme (stichtag : Datum) (a : Ausnahme) : Option Wertung := abGeltung ⟨2014, 1, 1⟩ stichtag (ausnahmeRegel a)

/-- Befund `ktn_partei_ohne_bezeichnung_nicht_ausgenommen`. -/
theorem ktn_partei_ohne_bezeichnung_nicht_ausgenommen (p z : Bool) : ausnahmeRegel (.partei p z false) = .nein := by
  cases p <;> cases z <;> rfl

/-- Befund `ktn_kirche_nur_kirchliche_zwecke`. -/
theorem ktn_kirche_nur_kirchliche_zwecke (a u : Bool) : ausnahmeRegel (.kirche a u false) = .nein := by
  cases a <;> cases u <;> rfl

/-- Die Ausnahme steht im Grundmodul als `ausgenommen`: Greift sie, braucht es keine Bewilligung. -/
theorem ktn_ausnahme_befreit (a : Ausnahme) (h : ausnahmeRegel a = .ja) (bew : Bool) :
    verbotRegel ⟨true, .ja, false, ausnahmeRegel a == .ja, bew⟩ = .ja := by
  rw [h]; cases bew <;> rfl

example : ausnahmeRegel (.gebietskoerperschaft true) = .ja ∧ ausnahmeRegel (.schule false true) = .nein ∧
    ausnahmeRegel (.kirche true true true) = .ja ∧ ausnahmeRegel (.medium true) = .ja ∧
    ausnahmeRegel (.interessen true true) = .ja ∧ ausnahmeRegel (.veranstaltung true false) = .nein ∧
    ausnahmeRegel (.betrieb true true) = .ja ∧ ausnahmeRegel (.haus true true false) = .nein ∧
    ausnahmeRegel (.festabzeichen .offen) = .offen ∧ ausnahmeRegel (.partei true true true) = .ja ∧
    ausnahmeRegel (.schwarzesKreuz true false) = .nein ∧ ausnahmeRegel (.rotesKreuz true true) = .ja ∧
    ausnahmeRegel (.feuerwehr true false) = .nein ∧ ausnahme ⟨2013, 12, 31⟩ (.medium true) = none ∧
    ausnahme ⟨2014, 1, 1⟩ (.medium true) = some .ja := by decide

/-! ## Ausweise und Kennzeichnung (§ 4) -/

/-- Angaben, die der Ausweis (und eine Sammelliste) trägt. -/
structure Ausweis where
  veranstalter : Bool
  zahlUndDatum : Bool
  ortUndZeit : Bool
  zweck : Bool

def ausweisVollstaendig (a : Ausweis) : Bool := a.veranstalter && a.zahlUndDatum && a.ortUndZeit && a.zweck

/-- Ohne Zweck ist der Ausweis nie vollständig. -/
theorem ktn_ausweis_ohne_zweck (a : Ausweis) (h : a.zweck = false) : ausweisVollstaendig a = false := by
  simp [ausweisVollstaendig, h]

example : ausweisVollstaendig ⟨true, true, true, true⟩ = true ∧ ausweisVollstaendig ⟨true, false, true, true⟩ = false := by decide

/-! ## Zuständigkeit (§ 5 Abs 1) -/

inductive Behoerde where
  | buergermeister
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

def behoerdeRegel (eineGemeinde einBezirk verwendetInGemeinde kommtGemeindeZugute : Bool) : Behoerde :=
  if eineGemeinde && (verwendetInGemeinde || kommtGemeindeZugute) then .buergermeister
  else if einBezirk || eineGemeinde then .bezirksverwaltungsbehoerde
  else .landesregierung

/-- § 5 am Stichtag `stichtag` (ab 1. 1. 2014, Kopf). -/
def behoerde (stichtag : Datum) (g b v z : Bool) : Option Behoerde := abGeltung ⟨2014, 1, 1⟩ stichtag (behoerdeRegel g b v z)

/-- Beschränkt sich die Sammlung weder auf eine Gemeinde noch auf einen Bezirk, ist die Landesregierung zuständig. -/
theorem ktn_ueber_bezirk_landesregierung (v z : Bool) : behoerdeRegel false false v z = .landesregierung := by
  cases v <;> cases z <;> rfl

example : behoerde ⟨2014, 1, 1⟩ true true false true = some .buergermeister ∧ behoerde ⟨2013, 12, 31⟩ true true false true = none ∧
    behoerdeRegel true true false false = .bezirksverwaltungsbehoerde ∧
    behoerdeRegel false true true true = .bezirksverwaltungsbehoerde := by decide

/-! ## Aberkennung (§ 6 Abs 3) -/

inductive Aberkennung where
  /-- Die Behörde kann aberkennen (Ermessen). -/
  | ermessen
  /-- Kein Grund nach § 6 Abs 3; andere Bestimmungen sind damit nicht geprüft. -/
  | keinGrund
  deriving DecidableEq, Repr

def aberkennungRegel (verstossBeiDurchfuehrung : Bool) : Aberkennung :=
  if verstossBeiDurchfuehrung then .ermessen else .keinGrund

/-- § 6 Abs 3 am Stichtag `stichtag` (Fassung seit 1. 1. 2014). -/
def aberkennung (stichtag : Datum) (v : Bool) : Option Aberkennung := abGeltung ⟨2014, 1, 1⟩ stichtag (aberkennungRegel v)

example : aberkennung ⟨2014, 1, 1⟩ true = some .ermessen ∧ aberkennung ⟨2013, 12, 31⟩ true = none ∧
    aberkennung ⟨2027, 1, 4⟩ false = some .keinGrund := by decide

/-! ## Strafen und Verfall (§ 9) -/

inductive Verstoss where
  | ohneBewilligung
  | auflagen
  | ausweise
  | rechnung
  | einsichtVerweigert
  | falscheAngabenGegenueberBehoerde
  | irrefuehrendeMitteilungen
  | stoerungDurchIrrefuehrung
  deriving DecidableEq, Repr

structure Ahndung where
  geldstrafeMaxCent : Nat
  verfallImErmessen : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 1 bis 4: bis 800 Euro, der Versuch wie die Tat. -/
def strafRegel (v : Verstoss) (_versuch erschwerend : Bool) : Ahndung := ⟨80000, erschwerend || v == .ohneBewilligung⟩

/-- § 9 Abs 3: Der Versuch ändert den Rahmen nicht (ausgewiesen). -/
theorem ktn_versuch_wie_tat (v : Verstoss) (e : Bool) : strafRegel v true e = strafRegel v false e := rfl

/-- § 9 am Stichtag `stichtag`. -/
def strafe (stichtag : Datum) (v : Verstoss) (versuch erschwerend : Bool) : Option Ahndung :=
  abGeltung ⟨2014, 1, 1⟩ stichtag (strafRegel v versuch erschwerend)

/-- Befund `ktn_verfall_nur_mit_erschwerung_oder_lit_a`. -/
theorem ktn_verfall_nur_mit_erschwerung_oder_lit_a (v : Verstoss) (u : Bool) :
    (strafRegel v u false).verfallImErmessen = true ↔ v = .ohneBewilligung := by
  cases v <;> simp [strafRegel]

example : strafe ⟨2014, 1, 1⟩ .rechnung false false = some ⟨80000, false⟩ ∧ strafe ⟨2013, 12, 31⟩ .rechnung false false = none ∧
    strafe ⟨2027, 1, 4⟩ .auflagen true true = some ⟨80000, true⟩ := by decide

end AustrianLawLean.KtnSG.Pflichten
