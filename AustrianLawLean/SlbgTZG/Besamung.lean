import AustrianLawLean.Tierzucht.Besamung

/-!
# Salzburger Tierzuchtgesetz 2021: Natursprung, Samen, Embryonen, Besamungstechniker (§§ 10 bis 15)

Gesetzesnummer `20001330`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 10 LSB40025160, § 11 LSB40025161, § 12 LSB40025162,
§ 13 LSB40025163, § 14 LSB40025164, § 15 LSB40025165, § 27 LSB40025177 (alle seit 1. August 2021).

§ 12 Abs 3 Sbg. TZG 2021 (Schlussteil): „Die Daten über die Besamung müssen vom Zeitpunkt der Verwendung des Samens an gerechnet mindestens fünf Jahre aufbewahrt werden.“

§ 14 Abs 1 Sbg. TZG 2021 (Auszug): „und die Übertragung von zur Berufsausübung berechtigten Tierärztinnen oder Tierärzten (Embryo-Überträgerin oder Embryo-Überträger) durchgeführt wird.“

§ 15 Abs 3 Sbg. TZG 2021 (Auszug): „rechtskräftig von einem ordentlichen Gericht verurteilt worden ist.“

## Rechtsprechung

Abfragen am 31. Dezember 2026 beim RIS: Suchwort ‚Tierzuchtgesetz‘ in den Entscheidungstexten ergab beim LVwG 3 Treffer (zwei zu § 6
Abs 4 Tir. TZG 2019, einer zum Kärntner Bienenwirtschaftsrecht), beim VwGH 12 und beim VfGH 3; nach den Normangaben der Trefferlisten
betrifft keiner der VwGH- und VfGH-Treffer das hier modellierte Gesetz (frühere Landesgesetze und anderes Recht; Texte nicht gelesen).
Die Normsuchen ‚Sbg TierzuchtG 2021‘ und ‚Slbg TierzuchtG 2021‘ (VwGH-Rechtssätze und LVwG) ergaben 0 Treffer. Die Justiz wurde nicht abgefragt.

## Geltungsbeginn

Das Gesetz trat mit dem auf die Kundmachung folgenden Monatsersten in Kraft (§ 28 Abs 1); die Fassungen gelten laut RIS seit 1. August
2021. Die Funktionen mit Tageseingabe antworten davor `none`; die reinen Teilprüfungen sind Bausteine dieser Funktionen. Wer beim Inkrafttreten rechtmäßig nach dem Salzburger Tierzuchtgesetz 2009 als
Besamungstechnikerin, Besamungstechniker oder Eigenbestandsbesamer tätig war, darf die Tätigkeit weiter ausüben (§ 27 Abs 3 Satz 1).

Die Aufbewahrungsfunktionen antworten `none`, wenn der Beginn vor dem Inkrafttreten liegt (die alten Pflichten gelten in der bisherigen
Form weiter) oder der Stichtag vor dem Beginn.

## Befunde

* Embryonen darf im Land Salzburg nur eine zur Berufsausübung berechtigte Tierärztin oder ein Tierarzt übertragen (§ 14 Abs 1). In den
  gelesenen Gesetzen von Wien (§ 11) und Tirol (§ 11) steht eine solche Beschränkung nicht.
* Für die Verlässlichkeit zählt nach § 15 Abs 3 nur die Verurteilung durch ein ordentliches Gericht wegen Tierquälerei oder
  tierschutz- oder veterinärrechtlicher Vorschriften; tierzuchtrechtliche Vorschriften nennt Abs 3 nicht, Verwaltungsstrafen auch nicht.

## Lesarten

* Aus dem Fehlen des gesetzlichen Grundes folgt nicht, dass die Person verlässlich ist; das ist die Eingabe `verlaesslich`.
* Ob für die nach § 27 Abs 3 Weiterberechtigten § 15 Abs 1 weiter gilt, lässt der Text offen.
* Bei Verurteilungen nach vergleichbaren Vorschriften eines anderen Staates ist die Vergleichbarkeit eine Wertung; sie ist in der
  Eingabe `gerichtsurteil` schon mitgedacht.

## Nicht modelliert

* Die Nachweise, die der Anzeige anzuschließen sind, und die Grenze von drei Monaten für ihr Alter (`hoechstensDreiMonateAlt` rechnet
  nur das Alter); `angezeigt` meint die Anzeige mit den verlangten Nachweisen.
* Die Inhalte der Scheine und Aufzeichnungen, die Dienstleistungsfreiheit (§ 16), die Anerkennung von Berufsausbildungen (§§ 17, 18).
* Wie die Behörde die Verlässlichkeit prüft (§ 15 Abs 5: Strafregisterauskunft, ausländische Nachweise, Erklärung).

* Tierzuchtbescheinigungen nach Belegung und Besamung (§ 10 Abs 3, § 12 Abs 4), die Vorsorge gegen unbeabsichtigtes Decken (§ 10
  Abs 4).
* Die fortgeltenden Aufbewahrungspflichten aus dem Gesetz 2009 (§ 27 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 15 Sbg. TZG 2021 (Natursprung, Samen, Embryonen, Besamungstechniker) | `embryo_nur_tierarzt`

namespace AustrianLawLean.SlbgTZG.Besamung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Tierzucht.Besamung

/-- Erster Tag der gelesenen Fassungen. -/
def inkraft : Datum := ⟨2021, 8, 1⟩

/-- Ein Samenangebot nach § 11 Z 1 bis 5. -/
structure Samen where
  zugelasseneStelle : Bool
  spender : Spender
  pruefung : Pruefstand
  identifiziert : Bool
  /-- Bei Zuchtschweinen: Das Zuchtprogramm fordert die Identifizierung. -/
  programmFordertIdentifizierung : Bool
  gekennzeichnet : Bool
  bescheinigungVerlangt : Bool
  bescheinigungMit : Bool
  deriving DecidableEq, Repr

/-- § 11 Z 2: Identifizierung, außer beim Zuchtschwein, wenn das Programm sie nicht fordert. Ob „Zuchtschweine“ auch die
    Hybridzuchtschweine meint, ist offen.
    @key p11/z2 -/
def identifizierungErfuellt (s : Samen) : Wertung :=
  if s.identifiziert then .ja
  else if s.programmFordertIdentifizierung then .nein
  else match s.spender with
    | .schwein => .ja
    | .hybridschwein => .offen
    | _ => .nein

/-- § 11 Sbg. TZG 2021: notwendige Voraussetzungen der Abgabe.
    @key p11 -/
def abgabeStehtNichtEntgegen (s : Samen) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (Wertung.und (identifizierungErfuellt s) (Wertung.ofBool (s.zugelasseneStelle
    && samenPruefungErfuellt s.spender s.pruefung && s.gekennzeichnet && (!s.bescheinigungVerlangt || s.bescheinigungMit))))

/-- § 12 Abs 1 und 5: Verwendung zur künstlichen Besamung, im selben Betrieb auch ohne die Voraussetzungen des § 11.
    @key p12/abs1
    @key p12/abs5
    @nicht-modelliert p12/abs4: Tierzuchtbescheinigung auf Verlangen, Dokumentenpflicht -/
def verwendungStehtNichtEntgegen (s : Samen) (selberBetrieb : Bool) (tag : Datum) : Option Wertung :=
  (abgabeStehtNichtEntgegen s tag).map (fun a => Wertung.oder (Wertung.ofBool selberBetrieb) a)

/-- Ohne zugelassene Station ist die Abgabe ausgeschlossen, auch wenn sonst alles erfüllt ist; im selben Betrieb steht § 12 Abs 1
    der Verwendung dennoch nicht entgegen. -/
theorem ohne_station (s : Samen) (tag : Datum) (h : Datum.lt tag inkraft = false) (hz : s.zugelasseneStelle = false) :
    abgabeStehtNichtEntgegen s tag = some .nein ∧ verwendungStehtNichtEntgegen s true tag = some .ja := by
  simp only [verwendungStehtNichtEntgegen, abgabeStehtNichtEntgegen, h, hz, Bool.false_eq_true, ite_false, Option.map_some,
    Option.some.injEq, Bool.false_and]
  generalize identifizierungErfuellt s = a
  cases a <;> exact ⟨rfl, rfl⟩

/-- Ein Schafsamen aus der zugelassenen Station. -/
def beispielSamen : Samen := ⟨true, .schaf, ⟨true, false, false, false⟩, true, false, true, false, false⟩

example : abgabeStehtNichtEntgegen beispielSamen ⟨2026, 3, 1⟩ = some .ja
    ∧ abgabeStehtNichtEntgegen { beispielSamen with identifiziert := false } ⟨2026, 3, 1⟩ = some .nein
    ∧ abgabeStehtNichtEntgegen { beispielSamen with identifiziert := false, spender := .schwein } ⟨2026, 3, 1⟩ = some .ja
    ∧ abgabeStehtNichtEntgegen { beispielSamen with bescheinigungVerlangt := true } ⟨2026, 3, 1⟩ = some .nein
    ∧ abgabeStehtNichtEntgegen beispielSamen ⟨2021, 7, 31⟩ = none
    ∧ abgabeStehtNichtEntgegen beispielSamen ⟨2021, 8, 1⟩ = some .ja := by
  decide +kernel

/-- Eizellen und Embryonen nach § 13 Z 1 bis 4. -/
structure Embryonen where
  zugelasseneStelle : Bool
  spender : Spender
  geprueft : Bool
  programmFordert : Bool
  gekennzeichnet : Bool
  bescheinigungVerlangt : Bool
  bescheinigungMit : Bool
  deriving DecidableEq, Repr

/-- § 13 Z 2: Rinder, Schweine, Schafe und Ziegen geprüft; Equiden und Hybridzuchtschweine nur, wenn das Programm es fordert. -/
def embryoPruefungErfuellt (e : Embryonen) : Bool :=
  match e.spender with
  | .rind | .schwein | .schaf | .ziege => e.geprueft
  | .equide | .hybridschwein => !e.programmFordert || e.geprueft

/-- § 13 Sbg. TZG 2021: notwendige Voraussetzungen der Abgabe.
    @key p13 -/
def embryoAbgabeStehtNichtEntgegen (e : Embryonen) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (e.zugelasseneStelle && embryoPruefungErfuellt e && e.gekennzeichnet
    && (!e.bescheinigungVerlangt || e.bescheinigungMit))

/-- § 14 Abs 1: Die Übertragung verlangt Embryonen nach § 13 und eine berechtigte Tierärztin oder einen Tierarzt.
    @key p14/abs1 -/
def uebertragungStehtNichtEntgegen (e : Embryonen) (tierarzt : Bool) (tag : Datum) : Option Bool :=
  (embryoAbgabeStehtNichtEntgegen e tag).map (fun a => a && tierarzt)

/-- § 14 Abs 1: Ohne Tierärztin oder Tierarzt ist die Übertragung ausgeschlossen, wie gut der Embryo auch ist. -/
theorem embryo_nur_tierarzt (e : Embryonen) (tag : Datum) (h : Datum.lt tag inkraft = false) :
    uebertragungStehtNichtEntgegen e false tag = some false := by
  simp [uebertragungStehtNichtEntgegen, embryoAbgabeStehtNichtEntgegen, h]

/-- § 14 Abs 3: Die Bescheinigung ist auszuhändigen oder zu übermitteln, wenn das Empfängertier ein Zuchttier ist und die Halterin
    oder der Halter es verlangt. `tag` ist der Tag der Übertragung; `none` vor dem Geltungsbeginn.
    @key p14/abs3 -/
def bescheinigungSchuldig (empfaengerZuchttier verlangt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (empfaengerZuchttier && verlangt)

/-- Ein geprüfter Rinderembryo. -/
def beispielEmbryo : Embryonen := ⟨true, .rind, true, false, true, false, false⟩

example : uebertragungStehtNichtEntgegen beispielEmbryo true ⟨2026, 3, 1⟩ = some true
    ∧ uebertragungStehtNichtEntgegen beispielEmbryo false ⟨2026, 3, 1⟩ = some false
    ∧ embryoAbgabeStehtNichtEntgegen { beispielEmbryo with spender := .equide, geprueft := false, programmFordert := true } ⟨2026, 3, 1⟩ = some false
    ∧ embryoAbgabeStehtNichtEntgegen { beispielEmbryo with spender := .equide, geprueft := false } ⟨2026, 3, 1⟩ = some true
    ∧ embryoAbgabeStehtNichtEntgegen beispielEmbryo ⟨2021, 7, 31⟩ = none
    ∧ bescheinigungSchuldig true true ⟨2026, 3, 1⟩ = some true ∧ bescheinigungSchuldig false true ⟨2026, 3, 1⟩ = some false
    ∧ bescheinigungSchuldig true false ⟨2026, 3, 1⟩ = some false ∧ bescheinigungSchuldig true true ⟨2021, 7, 31⟩ = none
    ∧ bescheinigungSchuldig true true ⟨2021, 8, 1⟩ = some true := by
  decide +kernel

/-- Die Lage einer Person, die als Besamungstechnikerin oder -techniker bzw. Eigenbestandsbesamerin oder -besamer tätig werden will
    (§ 15). -/
structure Person where
  /-- § 15 Abs 2: Ausbildung nach der Verordnung, anerkannte Ausbildung oder anerkannter Ausbildungsnachweis. -/
  ausbildung : Wertung
  /-- Rechtskraft einer Verurteilung durch ein ordentliches Gericht wegen Tierquälerei oder sonstiger tierschutz- oder
      veterinärrechtlicher Vorschriften (auch vergleichbare ausländische). -/
  gerichtsurteil : Option Datum
  angezeigt : Bool
  /-- Ob die Person im Übrigen verlässlich ist (Abs 1). Die gesetzlichen Ausschlussgründe gehen vor. -/
  verlaesslich : Wertung
  /-- § 15 Abs 6 oder § 21 Abs 3 Z 6: mit Bescheid untersagt. -/
  untersagt : Bool
  /-- § 27 Abs 3: beim Inkrafttreten rechtmäßig nach dem Gesetz 2009 tätig. -/
  altberechtigt : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 3: Liegt am Tag `tag` eine Verurteilung in den letzten fünf Jahren vor?
    @key p15/abs3 -/
def verurteilt (p : Person) (tag : Datum) : Wertung :=
  match p.gerichtsurteil with
  | none => .nein
  | some d => innerhalbFuenfJahren d tag

/-- Ausgang für die Tätigkeit. -/
inductive Taetigkeit where
  | keinHindernis
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 3: Die Verlässlichkeit. Der Grund des Abs 3 verneint sie; sonst entscheidet die Wertung. -/
def zuverlaessig (p : Person) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.nicht (verurteilt p tag)) p.verlaesslich

/-- § 15 Abs 1, 4 und 6, § 27 Abs 3: steht § 15 der Tätigkeit am Tag `tag` entgegen?
    @key p15/abs1
    @key p15/abs4
    @key p15/abs6
    @key p27/abs3
    @nicht-modelliert p15/abs2: die Ausbildung ist eine Eingabe (Wertung `ausbildung`)
    @nicht-modelliert p15/abs5: Art der Prüfung der Verlässlichkeit und der Nachweise, nicht modelliert
    @nicht-modelliert p15/abs7: Weitergabe von Daten, Behördenpflicht
    @nicht-modelliert p27/abs1: genehmigte Zuchtprogramme nach altem Recht, im Kopf des Verfahrensmoduls genannt
    @nicht-modelliert p27/abs2: fortgeltende Aufbewahrungspflichten nach altem Recht, Fristbeginn steht im aufgehobenen Gesetz
    @nicht-modelliert p27/abs4: Fortgeltung von Leistungsprüfungen und Veröffentlichung dritter Stellen
    @nicht-modelliert p27/abs5: Fortgeltung alter Eintragungen und Dokumente -/
def taetigkeit (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else some <|
    if p.untersagt then .unzulaessig
    else if p.altberechtigt then (if zuverlaessig p tag == .ja then .keinHindernis else .offen)
    else if p.ausbildung == .nein || zuverlaessig p tag == .nein || !p.angezeigt then .unzulaessig
    else if p.ausbildung == .offen || zuverlaessig p tag == .offen then .offen
    else .keinHindernis

/-- Ohne feststehende Verlässlichkeit steht § 15 nie sicher nicht entgegen (entfaltet die Definition). -/
theorem slbgtzg_ohne_verlaesslichkeit_nie_frei (p : Person) (tag : Datum) (h : zuverlaessig p tag ≠ .ja) :
    taetigkeit p tag ≠ some .keinHindernis := by
  unfold taetigkeit
  generalize zuverlaessig p tag = w at h ⊢
  generalize p.ausbildung = a
  generalize p.untersagt = u
  generalize p.altberechtigt = b
  generalize p.angezeigt = z
  split
  · simp
  · revert h
    cases w <;> cases a <;> cases u <;> cases b <;> cases z <;> decide

/-- § 12 Abs 2: Tierärztinnen und Tierärzte brauchen § 15 nicht.
    @key p12/abs2 -/
def besamen (wer : Besamer) (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else match wer with
    | .tierarzt => some .keinHindernis
    | .techniker | .eigenbestand => taetigkeit p tag

/-- Eine ausgebildete, angezeigte Person ohne Vorstrafen. -/
def beispielPerson : Person := ⟨.ja, none, true, .ja, false, false⟩

example : taetigkeit beispielPerson ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit { beispielPerson with gerichtsurteil := some ⟨2022, 1, 1⟩ } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with gerichtsurteil := some ⟨2021, 3, 1⟩ } ⟨2026, 3, 1⟩ = some .offen
    ∧ taetigkeit { beispielPerson with ausbildung := .nein } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with untersagt := true } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with altberechtigt := true, angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit beispielPerson ⟨2021, 7, 31⟩ = none
    ∧ besamen .tierarzt { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ besamen .eigenbestand { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with verlaesslich := .offen } ⟨2026, 3, 1⟩ = some .offen
    ∧ taetigkeit { beispielPerson with verlaesslich := .nein } ⟨2026, 3, 1⟩ = some .unzulaessig := by
  decide +kernel

/-- § 12 Abs 3 und § 14 Abs 2: Die Daten über Besamung und Embryoübertragung sind am Tag `tag` noch aufzubewahren. Die Belegung
    rechnet `belegAufzubewahren` (mit der gemeinsamen Herde).
    @key p12/abs3
    @key p14/abs2 -/
def aufzubewahren (beginn tag : Datum) : Option Bool :=
  if Datum.lt beginn inkraft || Datum.lt tag beginn then none else some (fuenfJahreLaufen beginn tag)

example : aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false
    ∧ aufzubewahren ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = none
    ∧ aufzubewahren ⟨2021, 8, 1⟩ ⟨2021, 8, 1⟩ = some true := by
  decide +kernel

/-- § 10 Abs 1 und 2: Belegschein und Aufzeichnung über die Belegung sind am Tag `tag` noch aufzubewahren; in der gemeinsamen Herde gibt es sie
    nicht.
    @key p10/abs1
    @key p10/abs2
    @nicht-modelliert p10/abs3: Tierzuchtbescheinigung auf Verlangen, Dokumentenpflicht
    @nicht-modelliert p10/abs4: Vorsorge gegen unbeabsichtigtes Decken, unbestimmte Pflicht -/
def belegAufzubewahren (gemeinsameHerde : Bool) (belegung tag : Datum) : Option Bool :=
  if Datum.lt belegung inkraft || Datum.lt tag belegung then none else some (!gemeinsameHerde && fuenfJahreLaufen belegung tag)

example : belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true
    ∧ belegAufzubewahren true ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ = some false ∧ belegAufzubewahren false ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.SlbgTZG.Besamung
