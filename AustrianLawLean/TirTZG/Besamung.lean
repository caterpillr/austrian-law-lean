import AustrianLawLean.Tierzucht.Besamung

/-!
# Tiroler Tierzuchtgesetz 2019: Natursprung, Samen, Embryonen, Erbfehler, Besamungstechniker (§§ 6 bis 12)

Gesetzesnummer `20000785`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 6 LTI40042362, § 7 LTI40042363, § 8 LTI40042364,
§ 10 LTI40042366, § 11 LTI40042367, § 21 LTI40042377 (seit 1. Mai 2019), § 9 LTI40046697 (seit 1. Jänner 2022), § 12 LTI40050121
(seit 1. Jänner 2024).

§ 8 Abs 3 Tir. TZG 2019 (Schlussteil): „Aufzeichnungen und Besamungsscheine müssen vom Zeitpunkt der Verwendung des Samens an gerechnet fünf Jahre aufbewahrt werden.“

§ 10 lit. b Tir. TZG 2019 (Auszug): „wenn sie von reinrassigen Zuchtrindern, -schweinen, -schafen, -ziegen, -equiden oder Hybridzuchtschweinen entnommen wurden, welche – abgesehen von den reinrassigen Zuchtequiden und Hybridzuchtscheinen – einer Leistungsprüfung oder einer Zuchtwertschätzung unterzogen wurden,“

§ 12 Abs 3 Tir. TZG 2019: „Die Verlässlichkeit ist nicht gegeben, wenn eine Person in den letzten fünf Jahren wegen Tierquälerei oder wegen schwerer Übertretungen tierschutz-, tierzucht- oder veterinärrechtlicher Vorschriften rechtskräftig verurteilt worden ist.“

## Rechtsprechung

Abfragen am 31. Dezember 2026 beim RIS: Suchwort ‚Tierzuchtgesetz‘ in den Entscheidungstexten ergab beim LVwG 3 Treffer (zwei zu § 6
Abs 4 Tir. TZG 2019, einer zum Kärntner Bienenwirtschaftsrecht), beim VwGH 12 und beim VfGH 3; nach den Normangaben der Trefferlisten
betrifft keiner der VwGH- und VfGH-Treffer das hier modellierte Gesetz (frühere Landesgesetze und anderes Recht; Texte nicht gelesen).
Die Normsuche ‚Tir TierzuchtG 2019 §6‘ (LVwG) ergab die beiden Erkenntnisse zu § 6 Abs 4. Die Justiz wurde nicht abgefragt.

**LVwG Tirol 22. 4. 2025, LVwG-2022/12/3456-7** (`ECLI:AT:LVWGTI:2025:LVwG.2022.12.3456.7`, zum Auftrieb von Stieren auf eine
Gemeinschaftsweide, Verfahren nach dem Flurverfassungsgesetz), zu § 6 Abs 4 Tir. TZG 2019: »Zudem gilt es die eindeutige, unabhängig vom Regulierungsplan aus dem Jahr 1981 geltende Vorschrift des § 6 Abs 4 TTZG zu beachten, wonach ein unbeabsichtigtes Decken durch männliche Tiere zu verhindern ist.« (`ECLI:AT:LVWGTI:2025:LVwG.2022.12.3456.7`). Ein Auftrieb ist danach allenfalls im Einvernehmen und unter Einhaltung dieser Vorschrift möglich. Zum Parallelerkenntnis LVwG-2024/37/2765-25 vermerkt das RIS, dass der VfGH die Beschwerde ablehnte und dem VwGH abtrat; dessen Ausgang ist nicht gelesen. Gelesen wurde nur das Erkenntnis LVwG-2022/12/3456-7.

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2019 in Kraft (§ 23 Abs 1). Die Funktionen mit Tageseingabe antworten davor `none`, für § 9 vor dem
1. Jänner 2022 und für § 12 vor dem 1. Jänner 2024 ebenso (die reinen Teilprüfungen wie `anforderungen` und `zuverlaessig` sind
Bausteine dieser Funktionen); die früheren Fassungen dieser beiden Paragraphen sind nicht modelliert. Wer beim Inkrafttreten
rechtmäßig nach dem Tiroler Tierzuchtgesetz 2008 als Besamungstechniker oder Eigenbestandsbesamer tätig war, darf die Tätigkeit weiter
ausüben (§ 21 Abs 5).

Die Aufbewahrungsfunktionen antworten `none`, wenn der Beginn vor dem Inkrafttreten liegt (die alten Pflichten gelten in der bisherigen
Form weiter) oder der Stichtag vor dem Beginn.

## Befunde

* Nach § 10 lit. b brauchen Embryonen und Eizellen von Zuchtequiden und Hybridzuchtschweinen keine geprüften Spendertiere, auch dann
  nicht, wenn das Zuchtprogramm eine Prüfung fordert (§ 10 lit. b; die Bindung des Verbands an sein Zuchtprogramm nach § 3 Abs 2 bleibt). Der Text schreibt „Hybridzuchtscheinen“; gemeint sind offenbar die
  Hybridzuchtschweine (Schreibfehler).
* § 7 verlangt auch bei Zuchtschweinen die Identifizierung des Spendertieres durch Blutgruppe oder gleich verlässliche Methode, ohne
  Rücksicht auf das Zuchtprogramm.

## Lesarten

* „rechtskräftig verurteilt“ in § 12 Abs 3: Eine gerichtliche Verurteilung zählt. Ob eine rechtskräftige Verwaltungsstrafe auch eine
  Verurteilung ist, lässt der Text offen.
* „schwere“ Übertretungen ist eine Wertung.
* Aus dem Fehlen des gesetzlichen Grundes folgt nicht, dass die Person verlässlich ist; das ist die Eingabe `verlaesslich`.
* Ob für die nach § 21 Abs 5 Weiterberechtigten die Verlässlichkeit weiter verlangt ist, lässt der Text offen.

## Nicht modelliert

* Die Nachweise, die der Anzeige anzuschließen sind, und die Grenze von drei Monaten für ihr Alter (`hoechstensDreiMonateAlt` rechnet
  nur das Alter); `angezeigt` meint die Anzeige mit den verlangten Nachweisen.
* Die Inhalte von Belegschein, Besamungsschein, Embryoübertragungsschein und Aufzeichnungen.
* Das Verfahren zum Samenverbot (§ 9 Abs 3, 4 und 6) und die Verordnungsermächtigungen (§§ 13, 18).

* Tierzuchtbescheinigungen nach Belegung und Besamung (§ 6 Abs 3, § 8 Abs 4, § 11 Abs 3), die Vorsorge gegen unbeabsichtigtes Decken
  (§ 6 Abs 4).
* Die fortgeltenden Aufbewahrungspflichten aus dem Gesetz 2008 (§ 21 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 12 Tir. TZG 2019 (Natursprung, Samen, Embryonen, Samenverbot, Besamungstechniker) | `verbot_schliesst_aus`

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
  /-- § 9 Abs 2: Ein Bescheid verbietet der gewinnenden Besamungsstation die Abgabe von Samen dieses Spendertieres. -/
  verbotBescheid : Bool
  /-- Die abgebende Stelle ist die gewinnende Besamungsstation. -/
  gewinnendeStation : Bool
  /-- § 9 Abs 5: Eine Verordnung verbietet Abgabe und Verwendung des Samens. -/
  verbotVerordnung : Bool
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 7 lit. a bis e.
    @key p7 -/
def anforderungen (s : Samen) : Bool :=
  s.zugelasseneStelle && s.identifiziert && samenPruefungErfuellt s.spender s.pruefung && s.gekennzeichnet
    && (!s.bescheinigungVerlangt || s.bescheinigungMit)

/-- § 7 Tir. TZG 2019 mit den Verboten nach § 9 Abs 2 und 5 (§ 19 Abs 1 Z 18): notwendige Voraussetzungen der Abgabe. Der Bescheid
    trifft nur die gewinnende Station, die Verordnung jede Abgabe. `none` vor dem Geltungsbeginn (bei behauptetem Verbot vor dem
    1. Jänner 2022).
    @key p7
    @key p9/abs5 -/
def abgabeStehtNichtEntgegen (s : Samen) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else if (s.verbotBescheid || s.verbotVerordnung) && Datum.lt tag inkraftErbfehler then none
  else some (anforderungen s && !(s.verbotBescheid && s.gewinnendeStation) && !s.verbotVerordnung)

/-- § 8 Abs 1 und 5: Verwendung zur künstlichen Besamung. Der Bescheid nach § 9 Abs 2 verbietet die Verwendung nicht, erst die
    Verordnung nach Abs 5; die Ausnahme für denselben Betrieb weicht nur von § 8 Abs 1 ab. Sie verlangt, dass der Samen „unter
    Einhaltung der veterinärrechtlichen Vorschriften gewonnen worden ist“ (`rechtmaessigGewonnen`).
    @key p8/abs1
    @key p8/abs5
    @nicht-modelliert p8/abs4: Tierzuchtbescheinigung auf Verlangen, Dokumentenpflicht -/
def verwendungStehtNichtEntgegen (s : Samen) (selberBetrieb rechtmaessigGewonnen : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else if s.verbotVerordnung && Datum.lt tag inkraftErbfehler then none
  else some (((selberBetrieb && rechtmaessigGewonnen) || anforderungen s) && !s.verbotVerordnung)

/-- Die Verordnung nach § 9 Abs 5 schließt Abgabe und Verwendung aus, auch im selben Betrieb. -/
theorem verbot_schliesst_aus (s : Samen) (b g : Bool) (tag : Datum) (h : Datum.lt tag inkraftErbfehler = false)
    (h0 : Datum.lt tag inkraft = false) (hv : s.verbotVerordnung = true) :
    abgabeStehtNichtEntgegen s tag = some false ∧ verwendungStehtNichtEntgegen s b g tag = some false := by
  simp [verwendungStehtNichtEntgegen, abgabeStehtNichtEntgegen, h, h0, hv]

/-- Ein Stiersamen aus der zugelassenen Station. -/
def beispielStiersamen : Samen := ⟨true, .rind, ⟨false, true, false, true⟩, true, true, false, false, false, false, false⟩

example : abgabeStehtNichtEntgegen beispielStiersamen ⟨2026, 3, 1⟩ = some true
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with zugelasseneStelle := false } ⟨2026, 3, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with spender := .schwein, identifiziert := false } ⟨2026, 3, 1⟩ = some false
    ∧ verwendungStehtNichtEntgegen { beispielStiersamen with zugelasseneStelle := false } true true ⟨2026, 3, 1⟩ = some true
    ∧ verwendungStehtNichtEntgegen { beispielStiersamen with zugelasseneStelle := false } true false ⟨2026, 3, 1⟩ = some false
    ∧ verwendungStehtNichtEntgegen { beispielStiersamen with zugelasseneStelle := false } false true ⟨2026, 3, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with verbotVerordnung := true } ⟨2021, 12, 31⟩ = none
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with verbotVerordnung := true } ⟨2022, 1, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with verbotBescheid := true, gewinnendeStation := true } ⟨2026, 3, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen { beispielStiersamen with verbotBescheid := true } ⟨2026, 3, 1⟩ = some true
    ∧ verwendungStehtNichtEntgegen { beispielStiersamen with verbotBescheid := true, gewinnendeStation := true } false false ⟨2026, 3, 1⟩ = some true
    ∧ abgabeStehtNichtEntgegen beispielStiersamen ⟨2019, 4, 30⟩ = none := by
  decide +kernel

/-- § 9 Abs 1: Tierhalter und Besamer müssen wichtige züchterische Vorkommnisse unverzüglich berichten, an die Behörde und an die
    abgebende Stelle. `tag` ist der Tag des Vorkommnisses; `none` vor dem 1. Jänner 2022.
    @key p9/abs1 -/
def berichtPflicht (tierhalterOderBesamer wichtigesVorkommnis : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraftErbfehler then none else some (tierhalterOderBesamer && wichtigesVorkommnis)

/-- § 9 Abs 2: Ob die Behörde die Abgabe von Samen verbieten kann: Das Spendertier ist Träger genetisch bedingter Eigenschaften, die
    die Nutzung seiner Nachkommen erheblich beeinträchtigen können. Die Wertung bleibt bei der Behörde. `tag` ist der Tag des
    Bescheids; `none` vor dem 1. Jänner 2022.
    @key p9/abs2
    @nicht-modelliert p9/abs3: Gutachten und Information anderer Länder, Verfahren
    @nicht-modelliert p9/abs4: keine aufschiebende Wirkung der Beschwerde, Verfahren
    @nicht-modelliert p9/abs6: Bekanntmachung der Verordnung, Behördenpflicht -/
def verbotBefugnis (traeger erheblich : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraftErbfehler then none else some (Wertung.und traeger erheblich)

example : berichtPflicht true true ⟨2022, 1, 1⟩ = some true ∧ berichtPflicht true false ⟨2026, 3, 1⟩ = some false
    ∧ berichtPflicht false true ⟨2026, 3, 1⟩ = some false ∧ berichtPflicht true true ⟨2021, 12, 31⟩ = none
    ∧ verbotBefugnis .ja .offen ⟨2026, 3, 1⟩ = some .offen ∧ verbotBefugnis .nein .offen ⟨2026, 3, 1⟩ = some .nein
    ∧ verbotBefugnis .ja .ja ⟨2022, 1, 1⟩ = some .ja ∧ verbotBefugnis .ja .ja ⟨2021, 12, 31⟩ = none := by
  decide +kernel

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

/-- § 10 Tir. TZG 2019: notwendige Voraussetzungen der Abgabe; § 11 Abs 1 verlangt für die Verwendung dieselben.
    @key p11/abs1
    @nicht-modelliert p11/abs3: Bescheinigung bei der Übertragung, Dokumentenpflicht
    @key p10 -/
def embryoAbgabeStehtNichtEntgegen (e : Embryonen) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (e.zugelasseneStelle && embryoPruefungErfuellt e && e.gekennzeichnet
    && (!e.bescheinigungVerlangt || e.bescheinigungMit))

/-- § 10 lit. b: Ein Embryo eines Zuchtpferds wird an der fehlenden Prüfung nie gehindert (entfaltet die Definition). -/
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
  /-- Rechtskraft einer Verwaltungsstrafe wegen Tierquälerei oder wegen einer solchen schweren Übertretung. Ob eine Verwaltungsstrafe
      eine Verurteilung im Sinn des § 12 Abs 3 ist, ist offen. -/
  verwaltungsstrafe : Option Datum
  /-- § 12 Abs 4: Die Aufnahme der Tätigkeit wurde der Behörde angezeigt. -/
  angezeigt : Bool
  /-- Ob die Person im Übrigen verlässlich ist (Abs 1). Die gesetzlichen Ausschlussgründe gehen vor. -/
  verlaesslich : Wertung
  /-- § 12 Abs 7: mit Bescheid untersagt. -/
  untersagt : Bool
  /-- § 21 Abs 5: beim Inkrafttreten rechtmäßig nach dem Gesetz 2008 tätig. -/
  altberechtigt : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 3: Ist die Verlässlichkeit am Tag `tag` verneint? Eine Verwaltungsstrafe allein lässt das offen.
    @key p12/abs3 -/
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

/-- § 12 Abs 1 und 3: Die Verlässlichkeit. Der Grund des Abs 3 verneint sie; sonst entscheidet die Wertung. -/
def zuverlaessig (p : Person) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.nicht (unzuverlaessig p tag)) p.verlaesslich

/-- § 12 Abs 1, 4 und 7, § 21 Abs 5: steht § 12 der Tätigkeit am Tag `tag` entgegen? `none` vor dem 1. Jänner 2024.
    @key p12/abs1
    @key p12/abs4
    @key p12/abs7
    @key p21/abs5
    @nicht-modelliert p12/abs2: die Ausbildung ist eine Eingabe (Wertung `ausbildung`)
    @nicht-modelliert p12/abs5: Art der Nachweise der Verlässlichkeit, nicht modelliert
    @nicht-modelliert p12/abs6: sinngemäße Anwendung auf Angehörige anderer Staaten, als dieselbe Anzeige gerechnet
    @nicht-modelliert p12/abs8: Weitergabe von Daten, Behördenpflicht
    @nicht-modelliert p21/abs1: befristete Anerkennungen nach altem Recht, im Kopf des Verfahrensmoduls genannt
    @nicht-modelliert p21/abs2: genehmigte Zuchtprogramme nach altem Recht, im Kopf des Verfahrensmoduls genannt
    @nicht-modelliert p21/abs3: fortgeltende Aufbewahrungspflichten nach altem Recht, Fristbeginn steht im aufgehobenen Gesetz
    @nicht-modelliert p21/abs4: erster Bericht nach altem Berichtstermin, Termin nicht gelesen
    @nicht-modelliert p21/abs6: Fortgeltung von Leistungsprüfungen und Benennung dritter Stellen
    @nicht-modelliert p21/abs7: Fortgeltung alter Eintragungen und Dokumente
    @nicht-modelliert p21/abs8: anhängige Strafverfahren, Verfahrensrecht alter Fälle
    @nicht-modelliert p21/abs9: Einstellung alter Verfahren, Verfahrensrecht alter Fälle
    @nicht-modelliert p21/abs10: alte Ausbildungen gelten weiter, in der Eingabe `ausbildung` mitgedacht -/
def taetigkeit (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraftBesamer then none
  else some <|
    if p.untersagt then .unzulaessig
    else if p.altberechtigt then (if zuverlaessig p tag == .ja then .keinHindernis else .offen)
    else if p.ausbildung == .nein || zuverlaessig p tag == .nein || !p.angezeigt then .unzulaessig
    else if p.ausbildung == .offen || zuverlaessig p tag == .offen then .offen
    else .keinHindernis

/-- Ohne feststehende Verlässlichkeit steht § 12 nie sicher nicht entgegen (entfaltet die Definition). -/
theorem tirtzg_ohne_verlaesslichkeit_nie_frei (p : Person) (tag : Datum) (h : zuverlaessig p tag ≠ .ja) :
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

/-- § 8 Abs 2: Tierärzte brauchen § 12 nicht.
    @key p8/abs2 -/
def besamen (wer : Besamer) (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else match wer with
    | .tierarzt => some .keinHindernis
    | .techniker | .eigenbestand => taetigkeit p tag

/-- Eine ausgebildete, angezeigte Person ohne Vorstrafen. -/
def beispielPerson : Person := ⟨.ja, none, none, true, .ja, false, false⟩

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

/-- § 8 Abs 3 und § 11 Abs 2: Die Aufzeichnungen sind am Tag `tag` noch aufzubewahren (Beginn: Verwendung des Samens, Übertragung des
    Embryos). Die Belegung rechnet `belegAufzubewahren` (mit der gemeinsamen Herde).
    @key p8/abs3
    @key p11/abs2 -/
def aufzubewahren (beginn tag : Datum) : Option Bool :=
  if Datum.lt beginn inkraft || Datum.lt tag beginn then none else some (fuenfJahreLaufen beginn tag)

example : aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false
    ∧ aufzubewahren ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = none
    ∧ aufzubewahren ⟨2019, 5, 1⟩ ⟨2019, 5, 1⟩ = some true := by
  decide +kernel

/-- § 6 Abs 1 und 2: Belegschein und Aufzeichnung über die Belegung sind am Tag `tag` noch aufzubewahren; in der gemeinsamen Herde gibt es sie
    nicht.
    @key p6/abs1
    @key p6/abs2
    @nicht-modelliert p6/abs3: Tierzuchtbescheinigung auf Verlangen, Dokumentenpflicht
    @nicht-modelliert p6/abs4: Vorsorge gegen unbeabsichtigtes Decken, unbestimmte Pflicht -/
def belegAufzubewahren (gemeinsameHerde : Bool) (belegung tag : Datum) : Option Bool :=
  if Datum.lt belegung inkraft || Datum.lt tag belegung then none else some (!gemeinsameHerde && fuenfJahreLaufen belegung tag)

example : belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true
    ∧ belegAufzubewahren true ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ = some false ∧ belegAufzubewahren false ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.TirTZG.Besamung
