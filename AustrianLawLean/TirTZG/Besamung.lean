import AustrianLawLean.Tierzucht.Besamung

/-!
# Tiroler Tierzuchtgesetz 2019: Natursprung, Samen, Embryonen, Erbfehler, Besamungstechniker (§§ 6 bis 12)

Gesetzesnummer 20000785. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 6 LTI40042362, § 7 LTI40042363, § 8 LTI40042364,
§ 10 LTI40042366, § 11 LTI40042367, § 21 LTI40042377 (seit 1. Mai 2019), § 9 LTI40046697 (seit 1. Jänner 2022), § 12 LTI40050121
(seit 1. Jänner 2024).

§ 8 Abs 3 Tir. TZG 2019 (Schlussteil): „Aufzeichnungen und Besamungsscheine müssen vom Zeitpunkt der Verwendung des Samens an gerechnet fünf Jahre aufbewahrt werden.“

§ 10 lit. b Tir. TZG 2019 (Auszug): „wenn sie von reinrassigen Zuchtrindern, -schweinen, -schafen, -ziegen, -equiden oder Hybridzuchtschweinen entnommen wurden, welche – abgesehen von den reinrassigen Zuchtequiden und Hybridzuchtscheinen – einer Leistungsprüfung oder einer Zuchtwertschätzung unterzogen wurden,“

§ 12 Abs 3 Tir. TZG 2019: „Die Verlässlichkeit ist nicht gegeben, wenn eine Person in den letzten fünf Jahren wegen Tierquälerei oder wegen schwerer Übertretungen tierschutz-, tierzucht- oder veterinärrechtlicher Vorschriften rechtskräftig verurteilt worden ist.“

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2019 in Kraft (§ 23 Abs 1). Für Tage davor antwortet das Modell `none`, für § 9 vor dem 1. Jänner 2022 und
für § 12 vor dem 1. Jänner 2024 ebenso; die früheren Fassungen dieser beiden Paragraphen sind nicht modelliert. Wer beim Inkrafttreten
rechtmäßig nach dem Tiroler Tierzuchtgesetz 2008 als Besamungstechniker oder Eigenbestandsbesamer tätig war, darf die Tätigkeit weiter
ausüben (§ 21 Abs 5).

## Befunde

* Nach § 10 lit. b müssen Embryonen und Eizellen von Zuchtequiden und Hybridzuchtschweinen nie geprüfte Spendertiere haben, auch dann
  nicht, wenn das Zuchtprogramm eine Prüfung fordert. Der Text schreibt „Hybridzuchtscheinen“; gemeint sind offenbar die
  Hybridzuchtschweine (Schreibfehler).
* § 7 verlangt auch bei Zuchtschweinen die Identifizierung des Spendertieres durch Blutgruppe oder gleich verlässliche Methode, ohne
  Rücksicht auf das Zuchtprogramm.

## Lesarten

* „rechtskräftig verurteilt“ in § 12 Abs 3: Eine gerichtliche Verurteilung zählt. Ob eine rechtskräftige Verwaltungsstrafe auch eine
  Verurteilung ist, lässt der Text offen.
* „schwere“ Übertretungen ist eine Wertung.
* Aus dem Fehlen des Grundes folgt nicht, dass die Person verlässlich ist; das Ergebnis heißt `keinAusschlussgrund`.
* Ob für die nach § 21 Abs 5 Weiterberechtigten die Verlässlichkeit weiter verlangt ist, lässt der Text offen.

## Nicht modelliert

* Die Inhalte von Belegschein, Besamungsschein, Embryoübertragungsschein und Aufzeichnungen.
* Das Verfahren zum Samenverbot (§ 9 Abs 3, 4 und 6) und die Verordnungsermächtigungen (§§ 13, 18).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 12 Tir. TZG 2019 (Natursprung, Samen, Embryonen, Samenverbot, Besamungstechniker) | `equidenembryo_nie_pruefpflichtig`

namespace AustrianLawLean.TirTZG.Besamung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Tierzucht.Besamung

/-- Erster Tag der gelesenen Fassungen von §§ 6 bis 8 und 10 bis 11. -/
def inkraft : Datum := ⟨2019, 5, 1⟩
/-- § 9 in der gelesenen Fassung. -/
def inkraftErbfehler : Datum := ⟨2022, 1, 1⟩
/-- § 12 in der gelesenen Fassung. -/
def inkraftBesamer : Datum := ⟨2024, 1, 1⟩

/-- Ein Samenangebot nach § 7 lit. a bis e. -/
structure Samen where
  /-- Die abgebende Stelle ist eine veterinärrechtlich zugelassene Besamungsstation oder ein Samendepot. -/
  zugelasseneStelle : Bool
  spender : Spender
  pruefung : Pruefstand
  identifiziert : Bool
  gekennzeichnet : Bool
  /-- Der Abnehmer verlangt die Bescheinigung, weil die Nachkommen in ein anderes Zuchtbuch sollen. -/
  bescheinigungVerlangt : Bool
  bescheinigungMit : Bool
  /-- § 9 Abs 2 oder 5: Für das Spendertier besteht ein Bescheid oder eine Verordnung mit Verbot. -/
  verbot : Bool
  deriving DecidableEq, Repr

/-- § 7 Tir. TZG 2019, dazu das Verbot nach § 9 Abs 2 und 5 (§ 19 Abs 1 Z 18): notwendige Voraussetzungen der Abgabe. `none` vor
    dem Geltungsbeginn (bei bestehendem Verbot vor dem 1. Jänner 2022). -/
def abgabeStehtNichtEntgegen (s : Samen) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else if s.verbot && Datum.lt tag inkraftErbfehler then none
  else some (s.zugelasseneStelle && s.identifiziert && samenPruefungErfuellt s.spender s.pruefung && s.gekennzeichnet
    && (!s.bescheinigungVerlangt || s.bescheinigungMit) && !s.verbot)

/-- § 8 Abs 1 und 5: Verwendung zur künstlichen Besamung. Die Ausnahme für den selben Betrieb hebt ein Verbot nach § 9 nicht auf
    (Lesart: § 8 Abs 5 weicht nur von Abs 1 ab). -/
def verwendungStehtNichtEntgegen (s : Samen) (selberBetrieb : Bool) (tag : Datum) : Option Bool :=
  (abgabeStehtNichtEntgegen s tag).map (fun a => (selberBetrieb && !s.verbot) || a)

/-- Ein Verbot nach § 9 schließt Abgabe und Verwendung aus, auch im selben Betrieb. -/
theorem verbot_schliesst_aus (s : Samen) (b : Bool) (tag : Datum) (h : Datum.lt tag inkraftErbfehler = false)
    (h0 : Datum.lt tag inkraft = false) (hv : s.verbot = true) :
    abgabeStehtNichtEntgegen s tag = some false ∧ verwendungStehtNichtEntgegen s b tag = some false := by
  simp [verwendungStehtNichtEntgegen, abgabeStehtNichtEntgegen, h, h0, hv]

/-- Ein Stiersamen aus der zugelassenen Station. -/
def beispielStiersamen : Samen := ⟨true, .rind, ⟨false, true, false, true⟩, true, true, false, false, false⟩

example : abgabeStehtNichtEntgegen beispielStiersamen ⟨2026, 3, 1⟩ = some true
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with zugelasseneStelle := false } ⟨2026, 3, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with spender := .schwein, identifiziert := false } ⟨2026, 3, 1⟩ = some false
    ∧ verwendungStehtNichtEntgegen { beispielStiersamen with zugelasseneStelle := false } true ⟨2026, 3, 1⟩ = some true
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with verbot := true } ⟨2021, 12, 31⟩ = none
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with verbot := true } ⟨2022, 1, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen beispielStiersamen ⟨2019, 4, 30⟩ = none := by
  decide +kernel

/-- § 9 Abs 1: Tierhalter und Besamer müssen wichtige züchterische Vorkommnisse unverzüglich berichten, an die Behörde und an die
    abgebende Stelle. -/
def berichtPflicht (tierhalterOderBesamer wichtigesVorkommnis : Bool) : Bool :=
  tierhalterOderBesamer && wichtigesVorkommnis

/-- § 9 Abs 2: Ob die Behörde die Abgabe von Samen verbieten kann: Das Spendertier ist Träger genetisch bedingter Eigenschaften, die
    die Nutzung seiner Nachkommen erheblich beeinträchtigen können. Die Wertung bleibt bei der Behörde. -/
def verbotBefugnis (traeger erheblich : Wertung) : Wertung := Wertung.und traeger erheblich

example : berichtPflicht true true = true ∧ berichtPflicht true false = false
    ∧ verbotBefugnis .ja .offen = .offen ∧ verbotBefugnis .nein .offen = .nein ∧ verbotBefugnis .ja .ja = .ja := by
  decide

/-- Eizellen und Embryonen nach § 10 lit. a bis d. -/
structure Embryonen where
  /-- Zugelassene Embryo-Entnahmeeinheit, Besamungsstation oder Samendepot. -/
  zugelasseneStelle : Bool
  spender : Spender
  geprueft : Bool
  gekennzeichnet : Bool
  bescheinigungVerlangt : Bool
  bescheinigungMit : Bool
  deriving DecidableEq, Repr

/-- § 10 lit. b: Nur Rinder, Schweine, Schafe und Ziegen müssen geprüft sein. -/
def embryoPruefungErfuellt (e : Embryonen) : Bool :=
  match e.spender with
  | .rind | .schwein | .schaf | .ziege => e.geprueft
  | .equide | .hybridschwein => true

/-- § 10 Tir. TZG 2019: notwendige Voraussetzungen der Abgabe; § 11 Abs 1 verlangt für die Verwendung dieselben. -/
def embryoAbgabeStehtNichtEntgegen (e : Embryonen) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (e.zugelasseneStelle && embryoPruefungErfuellt e && e.gekennzeichnet
    && (!e.bescheinigungVerlangt || e.bescheinigungMit))

/-- § 10 lit. b: Ein Embryo eines Zuchtpferds wird an der fehlenden Prüfung nie gehindert. -/
theorem equidenembryo_nie_pruefpflichtig (e : Embryonen) (b : Bool) (tag : Datum) (h : e.spender = .equide) :
    embryoAbgabeStehtNichtEntgegen { e with geprueft := b } tag = embryoAbgabeStehtNichtEntgegen { e with geprueft := true } tag := by
  obtain ⟨z, sp, g, k, v, m⟩ := e
  simp only at h
  subst h
  rfl

/-- Ein Embryo vom Zuchtpferd ohne Prüfung aus der zugelassenen Station. -/
def beispielPferdeembryo : Embryonen := ⟨true, .equide, false, true, false, false⟩

example : embryoAbgabeStehtNichtEntgegen beispielPferdeembryo ⟨2026, 3, 1⟩ = some true
    ∧ embryoAbgabeStehtNichtEntgegen { beispielPferdeembryo with spender := .rind } ⟨2026, 3, 1⟩ = some false
    ∧ embryoAbgabeStehtNichtEntgegen { beispielPferdeembryo with bescheinigungVerlangt := true } ⟨2026, 3, 1⟩ = some false
    ∧ embryoAbgabeStehtNichtEntgegen beispielPferdeembryo ⟨2019, 4, 30⟩ = none := by
  decide +kernel

/-- Die Lage einer Person, die als Besamungstechniker oder Eigenbestandsbesamer tätig werden will (§ 12). -/
structure Person where
  /-- § 12 Abs 2: Ausbildung nach der Verordnung, anerkannte oder gleichwertige Ausbildung. -/
  ausbildung : Wertung
  /-- Rechtskraft einer gerichtlichen Verurteilung wegen Tierquälerei oder schwerer tierschutz-, tierzucht- oder veterinärrechtlicher
      Übertretungen. -/
  gerichtsurteil : Option Datum
  /-- Rechtskraft einer Verwaltungsstrafe wegen einer solchen schweren Übertretung. -/
  verwaltungsstrafe : Option Datum
  /-- § 12 Abs 4: Die Aufnahme der Tätigkeit wurde der Behörde angezeigt. -/
  angezeigt : Bool
  /-- § 12 Abs 7: mit Bescheid untersagt. -/
  untersagt : Bool
  /-- § 21 Abs 5: beim Inkrafttreten rechtmäßig nach dem Gesetz 2008 tätig. -/
  altberechtigt : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 3: Ist die Verlässlichkeit am Tag `tag` verneint? Eine Verwaltungsstrafe allein lässt das offen. -/
def unzuverlaessig (p : Person) (tag : Datum) : Wertung :=
  let im (d : Option Datum) : Wertung := match d with
    | none => .nein
    | some v => innerhalbFuenfJahren v tag
  Wertung.oder (im p.gerichtsurteil) (Wertung.und .offen (im p.verwaltungsstrafe))

/-- Ausgang für die Tätigkeit. -/
inductive Taetigkeit where
  | keinHindernis
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 1, 4 und 7, § 21 Abs 5: steht § 12 der Tätigkeit am Tag `tag` entgegen? `none` vor dem 1. Jänner 2024. -/
def taetigkeit (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraftBesamer then none
  else some <|
    if p.untersagt then .unzulaessig
    else if p.altberechtigt then (if unzuverlaessig p tag == .nein then .keinHindernis else .offen)
    else if p.ausbildung == .nein || unzuverlaessig p tag == .ja || !p.angezeigt then .unzulaessig
    else if p.ausbildung == .offen || unzuverlaessig p tag == .offen then .offen
    else .keinHindernis

/-- § 8 Abs 2: Tierärzte brauchen § 12 nicht. -/
def besamen (wer : Besamer) (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else match wer with
    | .tierarzt => some .keinHindernis
    | .techniker | .eigenbestand => taetigkeit p tag

/-- Eine ausgebildete, angezeigte Person ohne Vorstrafen. -/
def beispielPerson : Person := ⟨.ja, none, none, true, false, false⟩

example : taetigkeit beispielPerson ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit { beispielPerson with gerichtsurteil := some ⟨2025, 1, 1⟩ } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with verwaltungsstrafe := some ⟨2025, 1, 1⟩ } ⟨2026, 3, 1⟩ = some .offen
    ∧ taetigkeit { beispielPerson with verwaltungsstrafe := some ⟨2020, 1, 1⟩ } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with angezeigt := false, altberechtigt := true } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit { beispielPerson with ausbildung := .offen } ⟨2026, 3, 1⟩ = some .offen
    ∧ taetigkeit beispielPerson ⟨2023, 12, 31⟩ = none
    ∧ besamen .tierarzt { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ besamen .techniker { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig := by
  decide +kernel

/-- § 6 Abs 1, § 8 Abs 3 und § 11 Abs 2: Die Aufzeichnungen sind am Tag `tag` noch aufzubewahren (Beginn: Belegung, Verwendung des
    Samens, Übertragung des Embryos). -/
def aufzubewahren (beginn tag : Datum) : Bool := fuenfJahreLaufen beginn tag

example : aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false := by
  decide +kernel

end AustrianLawLean.TirTZG.Besamung
