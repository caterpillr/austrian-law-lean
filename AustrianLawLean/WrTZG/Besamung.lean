import AustrianLawLean.Tierzucht.Besamung

/-!
# Wiener Tierzuchtgesetz 2021: Natursprung, Samen, Embryonen, Besamungstechniker (§§ 7 bis 12)

Gesetzesnummer `20000666`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 7 LWI40015608, § 8 LWI40015609, § 9 LWI40015610,
§ 10 LWI40015611, § 11 LWI40015612, § 12 LWI40015613, § 20 LWI40015621 (alle seit 5. November 2022).

§ 7 Abs 1 Wr. TZG 2021: „Die Aufzeichnungen und die Belegscheine müssen von der Vatertierhalterin bzw. vom Vatertierhalter und von der Halterin bzw. vom Halter des belegten Tieres für Kontrollen mindestens fünf Jahre ab Belegung aufbewahrt werden.“

§ 9 Abs 5 Wr. TZG 2021: „Abweichend von Abs. 1 darf Samen zur künstlichen Besamung von Tieren verwendet werden, wenn diese Tiere im selben Betrieb gehalten werden wie das Tier, von dem der Samen gewonnen worden ist.“

§ 10 Z 3 Wr. TZG 2021 (Auszug): „sofern die aus diesen Eizellen oder Embryonen erzeugten Nachkommen in ein anderes Zuchtbuch oder Zuchtregister eingetragen werden sollen“

§ 12 Abs 3 Wr. TZG 2021 (Auszug): „wegen Übertretung von tierschutz-, tierzucht- oder veterinärrechtlichen Vorschriften mehr als einmal rechtskräftig von einer Verwaltungsbehörde bestraft worden ist.“

## Rechtsprechung

Abfragen am 31. Dezember 2026 beim RIS: Suchwort ‚Tierzuchtgesetz‘ in den Entscheidungstexten ergab beim LVwG 3 Treffer (zwei zu § 6
Abs 4 Tir. TZG 2019, einer zum Kärntner Bienenwirtschaftsrecht), beim VwGH 12 und beim VfGH 3; nach den Normangaben der Trefferlisten
betrifft keiner der VwGH- und VfGH-Treffer das hier modellierte Gesetz (frühere Landesgesetze und anderes Recht; Texte nicht gelesen).
Die Normsuche ‚Wr TierzuchtG 2021‘ (VwGH-Rechtssätze und LVwG) ergab 0 Treffer. Die Justiz wurde nicht abgefragt.

## Geltungsbeginn

Das Gesetz trat mit Ablauf des Tages seiner Kundmachung in Kraft (§ 22 Abs 1); die Fassungen gelten laut RIS seit 5. November 2022.
Die Funktionen mit Tageseingabe antworten davor `none`; die reinen Teilprüfungen (Identifizierung, Prüfung, Verlässlichkeit) kennen
keinen Tag oder nur den Stichtag und sind Bausteine dieser Funktionen. Wer beim Inkrafttreten rechtmäßig nach dem Wiener Tierzuchtgesetz LGBl. Nr. 9/2010 als
Besamungstechniker oder Eigenbestandsbesamer tätig war, darf die Tätigkeit weiter ausüben (§ 20 Abs 3 Satz 1).

Die Aufbewahrungsfunktionen antworten `none`, wenn der Beginn vor dem Inkrafttreten liegt (die alten Pflichten gelten in der bisherigen
Form weiter) oder der Stichtag vor dem Beginn.

## Befunde

* § 10 Z 3 verlangt die Tierzuchtbescheinigung für Eizellen und Embryonen schon dann, wenn die Nachkommen in ein anderes Zuchtbuch
  eingetragen werden sollen; bei Samen (§ 8 Z 4) wird sie „auf Verlangen“ der Übernehmerin oder des Übernehmers übergeben.
* § 20 Abs 3 Satz 2 verweist auf „§ 13 Abs. 2 Z 1“ und „§ 13 Abs. 2 Z 2“; § 13 hat keine Absätze. Gemeint ist offenbar § 12 Abs 2
  (Vermutung eines Redaktionsversehens, nicht in den Materialien geprüft). Das Modell führt die alte Ausbildung als Fachkunde (`ausbildung`).
* § 9 Abs 2 lässt die Besamung „nach Maßgabe der §§ 13 und 14“ zu; die Voraussetzungen für Besamungstechniker und
  Eigenbestandsbesamer stehen in § 12, § 14 regelt die Behörden. Das Modell wendet § 12 an, der nach seinem Abs 1 ohnehin für beide gilt
  (dieselbe Vermutung).

## Lesarten

* „jedenfalls dann nicht gegeben“: Ohne einen der genannten Gründe ist die Verlässlichkeit nicht bewiesen; das Ergebnis heißt
  `keinAusschlussgrund`, nicht „verlässlich“.
* Ob für die nach § 20 Abs 3 Weiterberechtigten die Verlässlichkeit nach § 12 Abs 1 weiter verlangt ist, lässt der Text offen.
* § 12 Abs 4 verlangt nur die Anzeige vor der Aufnahme, nicht die Bescheinigung nach Abs 6.

## Nicht modelliert

* Die Nachweise, die der Anzeige anzuschließen sind, und die Grenze von drei Monaten für ihr Alter (`hoechstensDreiMonateAlt` rechnet
  nur das Alter); `angezeigt` meint die Anzeige mit den verlangten Nachweisen.
* Die Inhalte von Belegschein, Besamungsschein und Embryoübertragungsschein und die Übermittlung an eine bestimmte Stelle.
* Die Anerkennung ausländischer Ausbildungen (§ 13, Wiener Dienstleistungsgesetz).
* Die Verordnungsermächtigungen (§ 17).
* Tierzuchtbescheinigungen nach Belegung und Besamung (§ 7 Abs 3, § 9 Abs 4), die Vorsorge gegen unbeabsichtigtes Decken (§ 7
  Abs 4), die Verwendung von Embryonen und die Unterlagen dazu (§ 11 Abs 1 und 3).
* Die bis zum Ablauf ihrer fünf Jahre fortgeltenden Aufbewahrungspflichten aus dem früheren Gesetz (§ 20 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 12 Wr. TZG 2021 (Natursprung, Samen, Embryonen, Besamungstechniker) | `samen_anderer_betrieb_ohne_pruefung`

namespace AustrianLawLean.WrTZG.Besamung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Tierzucht.Besamung

/-- Erster Tag, für den die Fassung gelesen ist. -/
def inkraft : Datum := ⟨2022, 11, 5⟩

/-- Ein Samenangebot: was § 8 Z 1 bis 4 verlangt. -/
structure Samen where
  spender : Spender
  pruefung : Pruefstand
  /-- Das Spendertier ist durch Blutgruppe oder eine mindestens so verlässliche Methode identifiziert. -/
  identifiziert : Bool
  /-- Bei Zuchtschweinen: Das Zuchtprogramm fordert die Identifizierung. -/
  programmFordertIdentifizierung : Bool
  /-- Gekennzeichnet, sodass er den Tierzuchtdokumenten und Verwendungsnachweisen zugeordnet werden kann. -/
  gekennzeichnet : Bool
  /-- Die Übernehmerin oder der Übernehmer verlangt die Bescheinigung (Nachkommen sollen in ein anderes Zuchtbuch). -/
  bescheinigungVerlangt : Bool
  /-- Die Bescheinigung oder das Tierzuchtdokument wird mitgegeben. -/
  bescheinigungMit : Bool
  deriving DecidableEq, Repr

/-- § 8 Z 1: Identifizierung, außer beim Zuchtschwein, wenn das Programm sie nicht fordert. Ob „Zuchtschweine“ auch die
    Hybridzuchtschweine meint, ist offen.
    @nicht-modelliert p12/abs2: die Ausbildung ist eine Eingabe (Wertung `ausbildung`), ihr Inhalt steht in der Verordnung
    @key p8/z1 -/
def identifizierungErfuellt (s : Samen) : Wertung :=
  if s.identifiziert then .ja
  else if s.programmFordertIdentifizierung then .nein
  else match s.spender with
    | .schwein => .ja
    | .hybridschwein => .offen
    | _ => .nein

/-- § 8 Wr. TZG 2021: Alle notwendigen Voraussetzungen, Samen in Verkehr zu bringen oder abzugeben, sind erfüllt (die
    veterinärrechtlichen Vorschriften bleiben unberührt). `none` vor dem Geltungsbeginn.
    @key p8 -/
def abgabeStehtNichtEntgegen (s : Samen) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (Wertung.und (identifizierungErfuellt s) (Wertung.ofBool (samenPruefungErfuellt s.spender s.pruefung
    && s.gekennzeichnet && (!s.bescheinigungVerlangt || s.bescheinigungMit))))

/-- § 9 Abs 1 und 5: Samen darf zur künstlichen Besamung verwendet werden, wenn er den Anforderungen des § 8 entspricht oder das Tier
    im selben Betrieb gehalten wird wie das Spendertier.
    @key p9/abs1
    @key p9/abs5
    @nicht-modelliert p9/abs4: Tierzuchtbescheinigung nach der Besamung auf Verlangen, Dokumentenpflicht ohne Rechnung -/
def verwendungStehtNichtEntgegen (s : Samen) (selberBetrieb : Bool) (tag : Datum) : Option Wertung :=
  (abgabeStehtNichtEntgegen s tag).map (fun a => Wertung.oder (Wertung.ofBool selberBetrieb) a)

/-- § 9 Abs 5: Im selben Betrieb steht § 9 Abs 1 auch ohne jede Voraussetzung des § 8 nicht entgegen. -/
theorem selber_betrieb_immer (s : Samen) (tag : Datum) (h : Datum.lt tag inkraft = false) :
    verwendungStehtNichtEntgegen s true tag = some .ja := by
  simp only [verwendungStehtNichtEntgegen, abgabeStehtNichtEntgegen, h, Bool.false_eq_true, ite_false, Option.map_some,
    Option.some.injEq, Wertung.ofBool]
  generalize Wertung.und _ _ = a
  cases a <;> rfl

/-- Außerhalb desselben Betriebs schließt ein Zuchtstier ohne Zuchtwertschätzung, aber mit Leistungsprüfung, die Verwendung aus, was
    auch immer sonst gegeben ist. -/
theorem samen_anderer_betrieb_ohne_pruefung (s : Samen) (tag : Datum) (h : Datum.lt tag inkraft = false)
    (hr : s.spender = .rind) (hl : s.pruefung.leistungsgeprueft = true) (hz : s.pruefung.zuchtwertgeschaetzt = false) :
    verwendungStehtNichtEntgegen s false tag = some .nein := by
  obtain ⟨sp, ⟨l, z, e, f⟩, i, pi, g, v, m⟩ := s
  simp only at hr hl hz
  subst hr hl hz
  simp only [verwendungStehtNichtEntgegen, abgabeStehtNichtEntgegen, h, samenPruefungErfuellt, Bool.false_eq_true, ite_false,
    Option.map_some, Option.some.injEq, Bool.false_and, Bool.not_false, Bool.not_true, Bool.or_false]
  generalize identifizierungErfuellt _ = a
  cases a <;> rfl

/-- Ein Samenangebot vom Zuchtschwein ohne Identifizierung, weil das Programm sie nicht fordert. -/
def beispielSchweinesamen : Samen :=
  ⟨.schwein, ⟨true, false, false, false⟩, false, false, true, false, false⟩

example : abgabeStehtNichtEntgegen beispielSchweinesamen ⟨2026, 3, 1⟩ = some .ja
    ∧ abgabeStehtNichtEntgegen { beispielSchweinesamen with spender := .hybridschwein } ⟨2026, 3, 1⟩ = some .offen
    ∧ abgabeStehtNichtEntgegen { beispielSchweinesamen with programmFordertIdentifizierung := true } ⟨2026, 3, 1⟩ = some .nein
    ∧ abgabeStehtNichtEntgegen { beispielSchweinesamen with spender := .ziege } ⟨2026, 3, 1⟩ = some .nein
    ∧ abgabeStehtNichtEntgegen { beispielSchweinesamen with bescheinigungVerlangt := true } ⟨2026, 3, 1⟩ = some .nein
    ∧ abgabeStehtNichtEntgegen beispielSchweinesamen ⟨2022, 11, 4⟩ = none
    ∧ abgabeStehtNichtEntgegen beispielSchweinesamen ⟨2022, 11, 5⟩ = some .ja
    ∧ verwendungStehtNichtEntgegen { beispielSchweinesamen with gekennzeichnet := false } false ⟨2026, 3, 1⟩ = some .nein
    ∧ verwendungStehtNichtEntgegen { beispielSchweinesamen with gekennzeichnet := false } true ⟨2026, 3, 1⟩ = some .ja := by
  decide +kernel

/-- Ein Angebot von Eizellen oder Embryonen (§ 10). -/
structure Embryonen where
  spender : Spender
  /-- Die Spendertiere sind leistungsgeprüft oder zuchtwertgeschätzt. -/
  geprueft : Bool
  /-- Das Zuchtprogramm fordert die Prüfung (nur für Equiden und Hybridzuchtschweine erheblich). -/
  programmFordert : Bool
  gekennzeichnet : Bool
  /-- Die Nachkommen sollen in ein anderes Zuchtbuch oder Zuchtregister eingetragen werden. -/
  anderesZuchtbuch : Bool
  bescheinigungMit : Bool
  deriving DecidableEq, Repr

/-- § 10 Z 1: Rinder, Schweine, Schafe und Ziegen müssen geprüft sein, Equiden und Hybridzuchtschweine nur, wenn das Programm es
    fordert. -/
def embryoPruefungErfuellt (e : Embryonen) : Bool :=
  match e.spender with
  | .rind | .schwein | .schaf | .ziege => e.geprueft
  | .equide | .hybridschwein => !e.programmFordert || e.geprueft

/-- § 10 Wr. TZG 2021: notwendige Voraussetzungen der Abgabe von Eizellen und Embryonen. Die Bescheinigung ist nötig, sobald die
    Nachkommen in ein anderes Zuchtbuch eingetragen werden sollen, auch ohne Verlangen.
    @nicht-modelliert p11/abs1: Verwendung von Embryonen verlangt § 10, nicht als eigene Funktion modelliert
    @nicht-modelliert p11/abs3: Bescheinigung bei der Übertragung auf Verlangen, Dokumentenpflicht
    @key p10 -/
def embryoAbgabeStehtNichtEntgegen (e : Embryonen) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (embryoPruefungErfuellt e && e.gekennzeichnet && (!e.anderesZuchtbuch || e.bescheinigungMit))

/-- Ohne Bescheinigung steht § 10 Z 3 entgegen, sobald die Nachkommen in ein anderes Zuchtbuch sollen. -/
theorem embryo_ohne_bescheinigung (e : Embryonen) (tag : Datum) (h : Datum.lt tag inkraft = false)
    (ha : e.anderesZuchtbuch = true) (hb : e.bescheinigungMit = false) :
    embryoAbgabeStehtNichtEntgegen e tag = some false := by
  simp [embryoAbgabeStehtNichtEntgegen, h, ha, hb]

/-- Ein geprüfter Rinderembryo für ein anderes Zuchtbuch. -/
def beispielEmbryo : Embryonen := ⟨.rind, true, false, true, true, true⟩

example : embryoAbgabeStehtNichtEntgegen beispielEmbryo ⟨2026, 3, 1⟩ = some true
    ∧ embryoAbgabeStehtNichtEntgegen { beispielEmbryo with bescheinigungMit := false } ⟨2026, 3, 1⟩ = some false
    ∧ embryoAbgabeStehtNichtEntgegen { beispielEmbryo with geprueft := false } ⟨2026, 3, 1⟩ = some false
    ∧ embryoAbgabeStehtNichtEntgegen { beispielEmbryo with spender := .equide, geprueft := false } ⟨2026, 3, 1⟩ = some true
    ∧ embryoAbgabeStehtNichtEntgegen beispielEmbryo ⟨2022, 11, 4⟩ = none := by
  decide +kernel

/-- Die Lage einer Person, die als Besamungstechniker oder Eigenbestandsbesamer tätig werden will (§ 12 Abs 2 bis 4). -/
structure Person where
  /-- § 12 Abs 2: Ausbildung nach der Verordnung oder gleichwertige Ausbildung. -/
  ausbildung : Wertung
  /-- Rechtskraft einer gerichtlichen Verurteilung wegen Tierquälerei oder Übertretung sonstiger tierschutz-, tierzucht- oder
      veterinärrechtlicher Vorschriften. -/
  gerichtsurteil : Option Datum
  /-- Rechtskraft der Verwaltungsstrafen wegen Übertretung tierschutz-, tierzucht- oder veterinärrechtlicher Vorschriften. -/
  verwaltungsstrafen : List Datum
  /-- § 12 Abs 4: Die Aufnahme der Tätigkeit wurde der Behörde angezeigt. -/
  angezeigt : Bool
  /-- Ob die Person im Übrigen verlässlich ist (Abs 1). Die gesetzlichen Ausschlussgründe gehen vor. -/
  verlaesslich : Wertung
  /-- § 12 Abs 6 oder § 16 Abs 3 Z 6: Die Behörde hat die Tätigkeit mit Bescheid untersagt. -/
  untersagt : Bool
  /-- § 20 Abs 3: war beim Inkrafttreten rechtmäßig nach dem Gesetz LGBl. Nr. 9/2010 tätig. -/
  altberechtigt : Bool
  deriving DecidableEq, Repr

/-- Anzahl der Verwaltungsstrafen, die am Tag `tag` sicher bzw. möglicherweise in den letzten fünf Jahren liegen.
    @key p12/abs3 -/
def strafenInFuenfJahren (p : Person) (tag : Datum) (w : Wertung) : Nat :=
  (p.verwaltungsstrafen.filter (fun d => innerhalbFuenfJahren d tag == w)).length

/-- Ergebnis der Prüfung der Verlässlichkeit nach § 12 Abs 3. -/
inductive Verlaesslichkeit where
  /-- § 12 Abs 3: jedenfalls nicht verlässlich. -/
  | nicht
  /-- Keiner der genannten Gründe; ob die Person verlässlich ist, entscheidet sich nicht daraus allein. -/
  | keinAusschlussgrund
  /-- Eine Verurteilung oder Strafe liegt genau fünf Jahre zurück. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 3 Z 1 und 2: ein Gerichtsurteil oder mehr als eine Verwaltungsstrafe in den letzten fünf Jahren.
    @key p12/abs3 -/
def verlaesslichkeit (p : Person) (tag : Datum) : Verlaesslichkeit :=
  let g := match p.gerichtsurteil with
    | none => Wertung.nein
    | some d => innerhalbFuenfJahren d tag
  if g == .ja || decide (1 < strafenInFuenfJahren p tag .ja) then .nicht
  else if g == .offen || decide (1 < strafenInFuenfJahren p tag .ja + strafenInFuenfJahren p tag .offen) then .offen
  else .keinAusschlussgrund

/-- Ausgang für die Tätigkeit als Besamungstechniker oder Eigenbestandsbesamer. -/
inductive Taetigkeit where
  /-- § 12 steht nicht entgegen. -/
  | keinHindernis
  /-- § 12 steht entgegen. -/
  | unzulaessig
  /-- Aus dem Gesetz nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 3: Die Verlässlichkeit. Ein gesetzlicher Ausschlussgrund verneint sie; sonst entscheidet die Wertung. -/
def zuverlaessig (p : Person) (tag : Datum) : Wertung :=
  match verlaesslichkeit p tag with
  | .nicht => .nein
  | .offen => Wertung.und .offen p.verlaesslich
  | .keinAusschlussgrund => p.verlaesslich

/-- § 12 Abs 1, 4 und 6, § 20 Abs 3: steht § 12 der Tätigkeit am Tag `tag` entgegen? `none` vor dem Geltungsbeginn.
    @key p12/abs1
    @key p12/abs4
    @key p12/abs6
    @key p20/abs3
    @nicht-modelliert p12/abs5: Art der Nachweise der Verlässlichkeit, nicht modelliert
    @nicht-modelliert p12/abs7: Weitergabe von Daten an den Landeshauptmann, Behördenpflicht
    @nicht-modelliert p12/abs8: Weitergabe von Daten an den Landeshauptmann, Behördenpflicht
    @nicht-modelliert p20/abs1: genehmigte Zuchtprogramme nach altem Recht, im Kopf des Verfahrensmoduls genannt
    @nicht-modelliert p20/abs2: fortgeltende Aufbewahrungspflichten nach altem Recht, Fristbeginn steht im aufgehobenen Gesetz
    @nicht-modelliert p20/abs4: Fortgeltung von Leistungsprüfungen, als Eingabe im Prüfstand mitgedacht
    @nicht-modelliert p20/abs5: Fortgeltung alter Eintragungen und Dokumente, keine Rechnung -/
def taetigkeit (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else some <|
    if p.untersagt then .unzulaessig
    else if p.altberechtigt then (if zuverlaessig p tag == .ja then .keinHindernis else .offen)
    else if p.ausbildung == .nein || zuverlaessig p tag == .nein || !p.angezeigt then .unzulaessig
    else if p.ausbildung == .offen || zuverlaessig p tag == .offen then .offen
    else .keinHindernis

/-- Ohne feststehende Verlässlichkeit steht § 12 nie sicher nicht entgegen (entfaltet die Definition). -/
theorem wrtzg_ohne_verlaesslichkeit_nie_frei (p : Person) (tag : Datum) (h : zuverlaessig p tag ≠ .ja) :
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

/-- Zwei Verwaltungsstrafen in den letzten fünf Jahren genügen, eine nicht; ein einziges Gerichtsurteil genügt. -/
def beispielPerson : Person :=
  ⟨.ja, none, [⟨2024, 1, 10⟩], true, .ja, false, false⟩

example : taetigkeit beispielPerson ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit { beispielPerson with verwaltungsstrafen := [⟨2024, 1, 10⟩, ⟨2025, 5, 5⟩] } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with gerichtsurteil := some ⟨2025, 1, 1⟩ } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with gerichtsurteil := some ⟨2021, 3, 1⟩ } ⟨2026, 3, 1⟩ = some .offen
    ∧ taetigkeit { beispielPerson with gerichtsurteil := some ⟨2021, 2, 28⟩ } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with angezeigt := false, altberechtigt := true } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ taetigkeit { beispielPerson with untersagt := true, altberechtigt := true } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit { beispielPerson with ausbildung := .offen } ⟨2026, 3, 1⟩ = some .offen
    ∧ taetigkeit { beispielPerson with ausbildung := .nein } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ taetigkeit beispielPerson ⟨2022, 11, 4⟩ = none := by
  decide +kernel

/-- § 9 Abs 2: Wer die künstliche Besamung durchführen darf: der Tierarzt ohne Prüfung nach § 12, die anderen nur nach § 12.
    @key p9/abs2 -/
def besamen (wer : Besamer) (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else match wer with
    | .tierarzt => some .keinHindernis
    | .techniker | .eigenbestand => taetigkeit p tag

example : besamen .tierarzt { beispielPerson with ausbildung := .nein, angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ besamen .eigenbestand { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ besamen .tierarzt beispielPerson ⟨2022, 11, 4⟩ = none := by
  decide +kernel

/-- § 7 Abs 1 und 2: Ist über die Belegung am Tag `tag` ein Belegschein auszufolgen? Nicht, wenn weibliche Tiere mit Vatertieren in
    gemeinsamer Herde gehalten werden (die Funktion gibt nur Abs 2 wieder). `none` vor dem Geltungsbeginn. -/
def belegscheinNoetig (gemeinsameHerde : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (!gemeinsameHerde)

/-- § 9 Abs 3 (Daten über die Besamung, ab der Verwendung des Samens) und § 11 Abs 2 (Daten über die Embryoübertragung, ab der
    Verwendung des Embryos): Die Daten sind am Tag `tag` noch aufzubewahren. `beginn` ist der jeweilige Tag, von dem an gerechnet wird.
    Belegschein und Aufzeichnung zur Belegung rechnet `belegAufzubewahren` (mit der gemeinsamen Herde).
    @key p9/abs3
    @key p11/abs2 -/
def aufzubewahren (beginn tag : Datum) : Option Bool :=
  if Datum.lt beginn inkraft || Datum.lt tag beginn then none else some (fuenfJahreLaufen beginn tag)

example : belegscheinNoetig false ⟨2026, 3, 10⟩ = some true ∧ belegscheinNoetig true ⟨2026, 3, 10⟩ = some false
    ∧ belegscheinNoetig false ⟨2022, 11, 4⟩ = none ∧ belegscheinNoetig false ⟨2022, 11, 5⟩ = some true
    ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false
    ∧ aufzubewahren ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = none
    ∧ aufzubewahren ⟨2022, 11, 5⟩ ⟨2022, 11, 5⟩ = some true := by
  decide +kernel

/-- § 7 Abs 1 und 2: Belegschein und Aufzeichnung über die Belegung sind am Tag `tag` noch aufzubewahren; in der gemeinsamen Herde gibt es sie
    nicht.
    @key p7/abs1
    @key p7/abs2
    @nicht-modelliert p7/abs3: Tierzuchtbescheinigung nach der Belegung auf Verlangen, Dokumentenpflicht
    @nicht-modelliert p7/abs4: Vorsorge gegen unbeabsichtigtes Decken, unbestimmte Pflicht ohne Rechnung -/
def belegAufzubewahren (gemeinsameHerde : Bool) (belegung tag : Datum) : Option Bool :=
  if Datum.lt belegung inkraft || Datum.lt tag belegung then none else some (!gemeinsameHerde && fuenfJahreLaufen belegung tag)

example : belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true
    ∧ belegAufzubewahren true ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ = some false ∧ belegAufzubewahren false ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.WrTZG.Besamung
