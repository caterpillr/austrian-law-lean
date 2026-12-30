import AustrianLawLean.Tierzucht.Besamung

/-!
# Wiener Tierzuchtgesetz 2021: Natursprung, Samen, Embryonen, Besamungstechniker (§§ 7 bis 12)

Gesetzesnummer 20000666. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 7 LWI40015608, § 8 LWI40015609, § 9 LWI40015610,
§ 10 LWI40015611, § 11 LWI40015612, § 12 LWI40015613, § 20 LWI40015621 (alle seit 5. November 2022).

§ 7 Abs 1 Wr. TZG 2021: „Die Aufzeichnungen und die Belegscheine müssen von der Vatertierhalterin bzw. vom Vatertierhalter und von der Halterin bzw. vom Halter des belegten Tieres für Kontrollen mindestens fünf Jahre ab Belegung aufbewahrt werden.“

§ 9 Abs 5 Wr. TZG 2021: „Abweichend von Abs. 1 darf Samen zur künstlichen Besamung von Tieren verwendet werden, wenn diese Tiere im selben Betrieb gehalten werden wie das Tier, von dem der Samen gewonnen worden ist.“

§ 10 Z 3 Wr. TZG 2021 (Auszug): „sofern die aus diesen Eizellen oder Embryonen erzeugten Nachkommen in ein anderes Zuchtbuch oder Zuchtregister eingetragen werden sollen“

§ 12 Abs 3 Wr. TZG 2021 (Auszug): „wegen Übertretung von tierschutz-, tierzucht- oder veterinärrechtlichen Vorschriften mehr als einmal rechtskräftig von einer Verwaltungsbehörde bestraft worden ist.“

## Geltungsbeginn

Das Gesetz trat mit Ablauf des Tages seiner Kundmachung in Kraft (§ 22 Abs 1); die Fassungen gelten laut RIS seit 5. November 2022. Für
Tage davor antwortet das Modell `none`. Wer beim Inkrafttreten rechtmäßig nach dem Wiener Tierzuchtgesetz LGBl. Nr. 9/2010 als
Besamungstechniker oder Eigenbestandsbesamer tätig war, darf die Tätigkeit weiter ausüben (§ 20 Abs 3 Satz 1).

## Befunde

* § 10 Z 3 verlangt die Tierzuchtbescheinigung für Eizellen und Embryonen schon dann, wenn die Nachkommen in ein anderes Zuchtbuch
  eingetragen werden sollen; bei Samen (§ 8 Z 4) wird sie „auf Verlangen“ der Übernehmerin oder des Übernehmers übergeben.
* § 20 Abs 3 Satz 2 verweist auf „§ 13 Abs. 2 Z 1“ und „§ 13 Abs. 2 Z 2“; § 13 hat keine Absätze. Gemeint ist offenbar § 12 Abs 2
  (Vermutung eines Redaktionsversehens, nicht in den Materialien geprüft). Das Modell führt die alte Ausbildung als Fachkunde (`ausbildung`).

## Lesarten

* „jedenfalls dann nicht gegeben“: Ohne einen der genannten Gründe ist die Verlässlichkeit nicht bewiesen; das Ergebnis heißt
  `keinAusschlussgrund`, nicht „verlässlich“.
* Ob für die nach § 20 Abs 3 Weiterberechtigten die Verlässlichkeit nach § 12 Abs 1 weiter verlangt ist, lässt der Text offen.
* § 12 Abs 4 verlangt nur die Anzeige vor der Aufnahme, nicht die Bescheinigung nach Abs 6.

## Nicht modelliert

* Die Inhalte von Belegschein, Besamungsschein und Embryoübertragungsschein und die Übermittlung an eine bestimmte Stelle.
* Die Anerkennung ausländischer Ausbildungen (§ 13, Wiener Dienstleistungsgesetz).
* Die Verordnungsermächtigungen (§ 17).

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

/-- § 8 Z 1: Die Identifizierung ist erforderlich, außer beim Zuchtschwein, wenn das Programm sie nicht fordert. -/
def identifizierungErfuellt (s : Samen) : Bool :=
  s.identifiziert || (s.spender == .schwein && !s.programmFordertIdentifizierung)

/-- § 8 Wr. TZG 2021: Alle notwendigen Voraussetzungen, Samen in Verkehr zu bringen oder abzugeben, sind erfüllt (die
    veterinärrechtlichen Vorschriften bleiben unberührt). `none` vor dem Geltungsbeginn. -/
def abgabeStehtNichtEntgegen (s : Samen) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (identifizierungErfuellt s && samenPruefungErfuellt s.spender s.pruefung && s.gekennzeichnet
    && (!s.bescheinigungVerlangt || s.bescheinigungMit))

/-- § 9 Abs 1 und 5: Samen darf zur künstlichen Besamung verwendet werden, wenn er den Anforderungen des § 8 entspricht oder das Tier
    im selben Betrieb gehalten wird wie das Spendertier. -/
def verwendungStehtNichtEntgegen (s : Samen) (selberBetrieb : Bool) (tag : Datum) : Option Bool :=
  (abgabeStehtNichtEntgegen s tag).map (fun a => selberBetrieb || a)

/-- § 9 Abs 5: Im selben Betrieb steht § 9 Abs 1 auch ohne jede Voraussetzung des § 8 nicht entgegen. -/
theorem selber_betrieb_immer (s : Samen) (tag : Datum) (h : Datum.lt tag inkraft = false) :
    verwendungStehtNichtEntgegen s true tag = some true := by
  simp [verwendungStehtNichtEntgegen, abgabeStehtNichtEntgegen, h]

/-- Außerhalb desselben Betriebs schließt ein Zuchtstier ohne Zuchtwertschätzung, aber mit Leistungsprüfung, die Verwendung aus, was
    auch immer sonst gegeben ist. -/
theorem samen_anderer_betrieb_ohne_pruefung (s : Samen) (tag : Datum) (h : Datum.lt tag inkraft = false)
    (hr : s.spender = .rind) (hl : s.pruefung.leistungsgeprueft = true) (hz : s.pruefung.zuchtwertgeschaetzt = false) :
    verwendungStehtNichtEntgegen s false tag = some false := by
  obtain ⟨sp, ⟨l, z, e, f⟩, i, pi, g, v, m⟩ := s
  simp only at hr hl hz
  subst hr hl hz
  simp [verwendungStehtNichtEntgegen, abgabeStehtNichtEntgegen, h, samenPruefungErfuellt]

/-- Ein Samenangebot vom Zuchtschwein ohne Identifizierung, weil das Programm sie nicht fordert. -/
def beispielSchweinesamen : Samen :=
  ⟨.schwein, ⟨true, false, false, false⟩, false, false, true, false, false⟩

example : abgabeStehtNichtEntgegen beispielSchweinesamen ⟨2026, 3, 1⟩ = some true
    ∧ abgabeStehtNichtEntgegen { beispielSchweinesamen with programmFordertIdentifizierung := true } ⟨2026, 3, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen { beispielSchweinesamen with spender := .ziege } ⟨2026, 3, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen { beispielSchweinesamen with bescheinigungVerlangt := true } ⟨2026, 3, 1⟩ = some false
    ∧ abgabeStehtNichtEntgegen beispielSchweinesamen ⟨2022, 11, 4⟩ = none
    ∧ abgabeStehtNichtEntgegen beispielSchweinesamen ⟨2022, 11, 5⟩ = some true
    ∧ verwendungStehtNichtEntgegen { beispielSchweinesamen with gekennzeichnet := false } false ⟨2026, 3, 1⟩ = some false
    ∧ verwendungStehtNichtEntgegen { beispielSchweinesamen with gekennzeichnet := false } true ⟨2026, 3, 1⟩ = some true := by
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
    Nachkommen in ein anderes Zuchtbuch eingetragen werden sollen, auch ohne Verlangen. -/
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
  /-- § 12 Abs 6 oder § 16 Abs 3 Z 6: Die Behörde hat die Tätigkeit mit Bescheid untersagt. -/
  untersagt : Bool
  /-- § 20 Abs 3: war beim Inkrafttreten rechtmäßig nach dem Gesetz LGBl. Nr. 9/2010 tätig. -/
  altberechtigt : Bool
  deriving DecidableEq, Repr

/-- Anzahl der Verwaltungsstrafen, die am Tag `tag` sicher bzw. möglicherweise in den letzten fünf Jahren liegen. -/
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

/-- § 12 Abs 3 Z 1 und 2: ein Gerichtsurteil oder mehr als eine Verwaltungsstrafe in den letzten fünf Jahren. -/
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

/-- § 12 Abs 1, 4 und 6, § 20 Abs 3: steht § 12 der Tätigkeit am Tag `tag` entgegen? `none` vor dem Geltungsbeginn. -/
def taetigkeit (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else some <|
    if p.untersagt then .unzulaessig
    else if p.altberechtigt then
      (if verlaesslichkeit p tag == .keinAusschlussgrund then .keinHindernis else .offen)
    else if p.ausbildung == .nein || verlaesslichkeit p tag == .nicht || !p.angezeigt then .unzulaessig
    else if p.ausbildung == .offen || verlaesslichkeit p tag == .offen then .offen
    else .keinHindernis

/-- Zwei Verwaltungsstrafen in den letzten fünf Jahren genügen, eine nicht; ein einziges Gerichtsurteil genügt. -/
def beispielPerson : Person :=
  ⟨.ja, none, [⟨2024, 1, 10⟩], true, false, false⟩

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

/-- § 9 Abs 2: Wer die künstliche Besamung durchführen darf: der Tierarzt ohne Prüfung nach § 12, die anderen nur nach § 12. -/
def besamen (wer : Besamer) (p : Person) (tag : Datum) : Option Taetigkeit :=
  if Datum.lt tag inkraft then none
  else match wer with
    | .tierarzt => some .keinHindernis
    | .techniker | .eigenbestand => taetigkeit p tag

example : besamen .tierarzt { beispielPerson with ausbildung := .nein, angezeigt := false } ⟨2026, 3, 1⟩ = some .keinHindernis
    ∧ besamen .eigenbestand { beispielPerson with angezeigt := false } ⟨2026, 3, 1⟩ = some .unzulaessig
    ∧ besamen .tierarzt beispielPerson ⟨2022, 11, 4⟩ = none := by
  decide +kernel

/-- § 7 Abs 1 und 2: Ist ein Belegschein auszufolgen? Nicht, wenn weibliche Tiere mit Vatertieren in gemeinsamer Herde gehalten werden. -/
def belegscheinNoetig (gemeinsameHerde : Bool) : Bool := !gemeinsameHerde

/-- § 7 Abs 1 (Belegung), § 9 Abs 3 (Verwendung des Samens) und § 11 Abs 2 (Verwendung des Embryos): Die Aufzeichnungen sind am Tag
    `tag` noch aufzubewahren. `beginn` ist der jeweilige Tag, von dem an gerechnet wird. -/
def aufzubewahren (beginn tag : Datum) : Bool := fuenfJahreLaufen beginn tag

example : belegscheinNoetig false = true ∧ belegscheinNoetig true = false
    ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false := by
  decide +kernel

end AustrianLawLean.WrTZG.Besamung
