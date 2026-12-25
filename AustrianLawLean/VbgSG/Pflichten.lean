import AustrianLawLean.VbgSG.Sammlung

/-!
# Vorarlberger Sammlungsgesetz: Ausnahmen, Zuständigkeit, Aufsicht, Verwalter, Strafen und Verfall (§§ 3, 5 bis 7, 9 VbgSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 25. Dezember 2026, CC BY 4.0. Sammlungsgesetz, LGBl. Nr. 48/1969,
Gesetzesnummer `20000262`: § 3 (`LVB40003576`, seit 11. 12. 2013), § 5 (`LVB40003578`, seit 11. 12. 2013), § 6 (`LVB40003571`),
§ 7 (`LVB40003572`), § 9 (`LVB40003579`, seit 11. 12. 2013).

Zitate (wörtlich, mit […] gekürzt):
* **§ 3 Abs 1 lit a** (`LVB40003576`): „Sammlungen, die für kirchliche Zwecke von einer gesetzlich anerkannten Kirche oder
  Religionsgesellschaft unter ihren Mitgliedern oder in den zum Gottesdienst benützten Räumen durchgeführt werden,“
* **§ 3 Abs 1 lit h** (`LVB40003576`): „Aufforderungen zu Spenden für öffentliche Veranstaltungen, wenn die Spende nach der
  Verkehrsauffassung an die Stelle eines festen Eintrittsgeldes tritt oder wenn die Veranstaltung nicht von Haus zu Haus durchgeführt
  wird und die Aufforderung nicht durch unmittelbare Einwirkung von Person zu Person erfolgt,“
* **§ 3 Abs 1 lit j** (`LVB40003576`): „Aufforderungen zu Spenden, solange sie ganz allgemein gehalten sind, also insbesondere keine
  näheren Angaben über die zur Entgegennahme der Spenden bestimmte Stelle enthalten,“
* **§ 5 Abs 1** (`LVB40003578`): „Zur Erteilung der Sammlungsbewilligung ist zuständig: a) der Bürgermeister, wenn sich die Sammlung
  nur auf den Bereich der Gemeinde erstreckt und der Sammlungsertrag nur in der Gemeinde verwendet werden soll, b) die Landesregierung
  in allen übrigen Fällen.“
* **§ 5 Abs 3 und 4** (`LVB40003578`): „Treten bei der Durchführung einer öffentlichen Sammlung Missstände zu Tage, so kann die
  Bewilligungsbehörde die nach der Sachlage erforderlichen weiteren Anordnungen treffen, wenn nötig eine öffentliche Warnung erlassen
  und die Weiterführung der Sammlung untersagen. (4) Die von der Landesregierung erteilte Sammelbewilligung ist vor Beginn der Sammlung
  den für den örtlichen Sammelbereich zuständigen Bürgermeistern zur Einsichtnahme vorzulegen.“
* **§ 7 Abs 2** (`LVB40003572`): „Wenn sich erhebliche Missstände nicht auf andere Art beseitigen lassen, kann die
  Bewilligungsbehörde die auf der Sammlungsbewilligung beruhenden Befugnisse dem Sammlungsveranstalter und seinen Organen entziehen und
  auf einen Verwalter übertragen, […]“
* **§ 9 Abs 4** (`LVB40003579`): „Der Ertrag einer nicht bewilligten Sammlung oder ein bestimmungswidrig verwendeter Sammlungsertrag
  sind für verfallen zu erklären. Sind sie nicht mehr fassbar, so ist auf eine Geldstrafe in gleicher Höhe zu erkennen.“

## Geltungsbeginn

Jede Funktion mit Datum antwortet vor dem Geltungsbeginn der verwendeten Fassung nicht (`none`): §§ 3, 5 und 9 seit 11. 12. 2013,
§§ 6 und 7 seit 22. 10. 1969 (RIS-Metadaten). Frühere Fassungen sind nicht modelliert.

## Rechtsprechung

Zu den hier modellierten Bestimmungen ist im RIS keine Entscheidung zum Vorarlberger Gesetz verzeichnet (Suchwort ‚Sammlungsgesetz‘,
Rechtssätze und Entscheidungstexte von VwGH, VfGH und Landesverwaltungsgerichten, 25. Dezember 2026).

## Befunde

* `vbg_eintrittsgeld_oder_keine_haussammlung`: Lit h hat zwei selbständige Wege; die Spende an Stelle des Eintrittsgeldes genügt auch
  bei Ansprache von Person zu Person.
* Nach dem Wortlaut des § 9 Abs 4 ist der Verfall zwingend (‚sind für verfallen zu erklären‘), und statt eines nicht mehr fassbaren
  Ertrags ist auf eine Geldstrafe in gleicher Höhe zu erkennen, die nicht an die 700 Euro des Abs 2 gebunden ist.

## Nicht modelliert

* § 3 Abs 2 (Betteln bleibt nach dem Landes-Sicherheitsgesetz geregelt), § 5 Abs 2 (Inhalt, Mindestalter in `VbgSG.Sammlung`),
  § 6 (Rechenschaft auf Verlangen) außer der Pflicht selbst, § 7 Abs 1 (Einsicht), § 8 (eigener Wirkungsbereich).
* § 9 Abs 1 bis 3 (Tatbestände, Rahmen, Versuch; Rahmen in `VbgSG.Sammlung`), das Verhältnis zur gerichtlichen Strafbarkeit
  (§ 22 Abs 1 VStG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 5 bis 7, 9 Vbg. Sammlungsgesetz (Ausnahmen, Zuständigkeit, Aufsicht, Verwalter, Verfall) | `vbg_eintrittsgeld_oder_keine_haussammlung`, `vbg_verwalter_nur_ultima_ratio`

namespace AustrianLawLean.VbgSG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Sammlungsrecht
open AustrianLawLean.VbgSG.Sammlung (Sammlung verbotRegel)

/-! ## Ausnahmen (§ 3 Abs 1) -/

inductive Ausnahme where
  /-- lit a: anerkannte Kirche für kirchliche Zwecke, unter Mitgliedern oder in Gottesdiensträumen -/
  | kirche (anerkannt kirchlicherZweck unterMitgliedern inGottesdienstraeumen : Bool)
  /-- lit b: Bund, Land, Gemeinde -/
  | gebietskoerperschaft (veranstaltet : Bool)
  /-- lit c: Angehörige einer Schule innerhalb des Schulgebäudes -/
  | schule (angehoerige imSchulgebaeude : Bool)
  /-- lit d: geschlossene Veranstaltung oder Interessengemeinschaft, unter sich (der Text nennt als Beispiel ortsübliche
      Sammlungen für Glückstöpfe) -/
  | gemeinschaft (geschlossen interessen untereinander : Bool)
  /-- lit e: Betrieb, Anstalt, Dienststelle, untereinander -/
  | betrieb (angehoerige untereinander : Bool)
  /-- lit f: Bewohner eines Hauses, Straßenzuges oder einer Siedlung in eigenen Angelegenheiten -/
  | nachbarschaft (bewohner eigeneAngelegenheiten untereinander : Bool)
  /-- lit g: Versenden schriftlicher Aufforderungen oder Aufrufe auf Plakaten, in Presse, Film, Rundfunk -/
  | medium (versandOderMedium : Bool)
  /-- lit h: öffentliche Veranstaltung; Spende an Stelle des festen Eintrittsgeldes (Verkehrsauffassung), oder nicht von Haus
      zu Haus und nicht von Person zu Person -/
  | veranstaltung (statusOeffentlich : Bool) (stattEintritt : Wertung) (vonHausZuHaus vonPersonZuPerson : Bool)
  /-- lit i: übliche Anwerbung unterstützender Mitglieder durch Vereine -/
  | vereinswerbung (verein unterstuetzendeMitglieder : Bool) (ueblich : Wertung)
  /-- lit j: ganz allgemein gehaltene Aufforderung, ohne Angaben zur Empfangsstelle -/
  | allgemeinerAufruf (ganzAllgemein : Wertung) (empfangsstelleGenannt : Bool)
  /-- lit k: Betteln -/
  | betteln (istBetteln : Bool)

def ausnahmeRegel : Ausnahme → Wertung
  | .kirche a z m r => Wertung.ofBool (a && z && (m || r))
  | .gebietskoerperschaft v => Wertung.ofBool v
  | .schule a g => Wertung.ofBool (a && g)
  | .gemeinschaft g i u => Wertung.ofBool ((g || i) && u)
  | .betrieb a u => Wertung.ofBool (a && u)
  | .nachbarschaft b e u => Wertung.ofBool (b && e && u)
  | .medium m => Wertung.ofBool m
  | .veranstaltung o s h p =>
      Wertung.und (Wertung.ofBool o) (Wertung.oder s (Wertung.ofBool (!h && !p)))
  | .vereinswerbung v m u => Wertung.und (Wertung.ofBool (v && m)) u
  | .allgemeinerAufruf a g => Wertung.und a (Wertung.ofBool (!g))
  | .betteln b => Wertung.ofBool b

/-- § 3 am Stichtag `stichtag` (Fassung seit 11. 12. 2013). -/
def ausnahme (stichtag : Datum) (a : Ausnahme) : Option Wertung := abGeltung ⟨2013, 12, 11⟩ stichtag (ausnahmeRegel a)

/-- Befund `vbg_eintrittsgeld_oder_keine_haussammlung`: Der Ersatz des Eintrittsgeldes genügt, auch bei Ansprache von Person zu
    Person; ohne ihn genügt es, wenn weder von Haus zu Haus noch von Person zu Person gesammelt wird. -/
theorem vbg_eintrittsgeld_oder_keine_haussammlung (h p : Bool) :
    ausnahmeRegel (.veranstaltung true .ja h p) = .ja ∧
    ausnahmeRegel (.veranstaltung true .nein false false) = .ja ∧
    ausnahmeRegel (.veranstaltung true .nein true false) = .nein ∧
    ausnahmeRegel (.veranstaltung true .nein false true) = .nein := by
  cases h <;> cases p <;> decide

/-- Wird eine Empfangsstelle genannt, ist die Aufforderung nie mehr allgemein im Sinn der lit j. -/
theorem vbg_empfangsstelle_schadet (a : Wertung) : ausnahmeRegel (.allgemeinerAufruf a true) = .nein := by
  cases a <;> rfl

/-- Die Ausnahme steht im Grundmodul als `ausgenommen`: Greift sie, braucht es keine Bewilligung, auch nicht für eine
    Sammlung im Land. -/
theorem vbg_ausnahme_befreit (a : Ausnahme) (h : ausnahmeRegel a = .ja) (imLand bew : Bool) :
    verbotRegel ⟨true, ausnahmeRegel a == .ja, imLand, false, bew⟩ = .ja := by
  rw [h]; cases imLand <;> cases bew <;> rfl

example : ausnahmeRegel (.kirche true true false true) = .ja ∧ ausnahmeRegel (.kirche true false true true) = .nein ∧
    ausnahmeRegel (.gebietskoerperschaft true) = .ja ∧ ausnahmeRegel (.schule true false) = .nein ∧
    ausnahmeRegel (.gemeinschaft true false true) = .ja ∧ ausnahmeRegel (.betrieb true true) = .ja ∧
    ausnahmeRegel (.nachbarschaft true true true) = .ja ∧ ausnahmeRegel (.medium true) = .ja ∧
    ausnahmeRegel (.veranstaltung false .ja false false) = .nein ∧
    ausnahmeRegel (.veranstaltung true .offen true true) = .offen ∧
    ausnahmeRegel (.vereinswerbung true true .offen) = .offen ∧ ausnahmeRegel (.vereinswerbung false true .ja) = .nein ∧
    ausnahmeRegel (.vereinswerbung true false .ja) = .nein ∧
    ausnahmeRegel (.allgemeinerAufruf .ja false) = .ja ∧ ausnahmeRegel (.betteln true) = .ja ∧
    ausnahme ⟨2013, 12, 10⟩ (.betteln true) = none ∧ ausnahme ⟨2013, 12, 11⟩ (.betteln true) = some .ja := by decide

/-! ## Zuständigkeit und Vorlage (§ 5 Abs 1 und 4) -/

inductive Behoerde where
  | buergermeister
  | landesregierung
  deriving DecidableEq, Repr

def behoerdeRegel (nurGemeindegebiet nurInGemeindeVerwendet : Bool) : Behoerde :=
  if nurGemeindegebiet && nurInGemeindeVerwendet then .buergermeister else .landesregierung

/-- § 5 Abs 1 am Stichtag `stichtag`. -/
def behoerde (stichtag : Datum) (g v : Bool) : Option Behoerde := abGeltung ⟨2013, 12, 11⟩ stichtag (behoerdeRegel g v)

/-- Beide Bedingungen müssen zutreffen; sonst ist die Landesregierung zuständig. -/
theorem vbg_buergermeister_nur_bei_beiden (g v : Bool) : behoerdeRegel g v = .buergermeister ↔ g = true ∧ v = true := by
  cases g <;> cases v <;> decide

/-- § 5 Abs 4: Die Bewilligung der Landesregierung ist den örtlich zuständigen Bürgermeistern vor Beginn vorzulegen. -/
def vorlageGeschuldet (b : Behoerde) : Bool := b == .landesregierung

example : behoerde ⟨2013, 12, 11⟩ true true = some .buergermeister ∧ behoerde ⟨2013, 12, 10⟩ true true = none ∧
    vorlageGeschuldet (behoerdeRegel true false) = true ∧ vorlageGeschuldet (behoerdeRegel true true) = false := by decide

/-! ## Aufsicht (§ 5 Abs 3, § 6, § 7 Abs 2) -/

/-- Was die Behörde bei Missständen darf. -/
structure Befugnisse where
  /-- erforderliche weitere Anordnungen -/
  anordnen : Bool
  /-- öffentliche Warnung und Untersagung der Weiterführung (‚wenn nötig‘) -/
  warnenUntersagen : Wertung
  verwalterEinsetzen : Wertung
  deriving DecidableEq

/-- § 5 Abs 3: bei Missständen, Warnung und Untersagung nur, wenn nötig; § 7 Abs 2: Verwalter nur bei erheblichen, nicht anders zu
    beseitigenden Missständen. Alle drei sind Ermessensbefugnisse (‚kann‘). -/
def befugnisseRegel (missstaende : Bool) (noetig : Wertung) (erheblich : Bool) (nichtAndersBehebbar : Wertung) : Befugnisse :=
  ⟨missstaende, Wertung.und (Wertung.ofBool missstaende) noetig,
    Wertung.und (Wertung.ofBool (missstaende && erheblich)) nichtAndersBehebbar⟩

/-- Ein Verwalter setzt erhebliche Missstände voraus. -/
theorem vbg_verwalter_nur_bei_erheblichen (m : Bool) (n w : Wertung) :
    (befugnisseRegel m n false w).verwalterEinsetzen = .nein := by
  cases m <;> cases n <;> cases w <;> rfl

/-- Lassen sich die Missstände anders beseitigen, gibt es keinen Verwalter. -/
theorem vbg_verwalter_nur_ultima_ratio (m e : Bool) (n : Wertung) :
    (befugnisseRegel m n e .nein).verwalterEinsetzen = .nein := by
  cases m <;> cases e <;> cases n <;> rfl

/-- Ist eine Warnung oder Untersagung nicht nötig, ist sie nicht zulässig. -/
theorem vbg_warnung_nur_wenn_noetig (m e : Bool) (w : Wertung) : (befugnisseRegel m .nein e w).warnenUntersagen = .nein := by
  cases m <;> cases e <;> cases w <;> rfl

example : befugnisseRegel true .ja true .ja = ⟨true, .ja, .ja⟩ ∧ befugnisseRegel true .offen true .offen = ⟨true, .offen, .offen⟩ ∧
    befugnisseRegel false .ja true .ja = ⟨false, .nein, .nein⟩ := by decide

/-! ## Verfall (§ 9 Abs 4; die Geldstrafe bis 700 Euro steht in `VbgSG.Sammlung.geldstrafeMaxCent`) -/

structure Verfall where
  /-- Ertrag, der für verfallen zu erklären ist, in Cent -/
  verfallCent : Nat
  /-- Geldstrafe an Stelle des nicht mehr fassbaren Ertrags -/
  ersatzstrafeCent : Nat
  deriving DecidableEq, Repr

/-- § 9 Abs 4: Ertrag einer bewilligungspflichtigen Sammlung ohne Bewilligung (nicht einer nach § 3 ausgenommenen) oder
    bestimmungswidrig verwendeter Sammlungsertrag. -/
def verfallRegel (pflichtigOhneBewilligung zweckwidrigVerwendet : Bool) (ertragCent : Nat) (fassbar : Bool) : Verfall :=
  if pflichtigOhneBewilligung || zweckwidrigVerwendet then
    if fassbar then ⟨ertragCent, 0⟩ else ⟨0, ertragCent⟩
  else ⟨0, 0⟩

/-- § 9 Abs 4 am Stichtag `stichtag`. -/
def verfall (stichtag : Datum) (n z : Bool) (e : Nat) (f : Bool) : Option Verfall :=
  abGeltung ⟨2013, 12, 11⟩ stichtag (verfallRegel n z e f)

/-- Ausgewiesen (entfaltet `verfallRegel`): Verfall und Ersatzstrafe ergeben zusammen den Ertrag. -/
theorem vbg_verfall_zwingend (z f : Bool) (e : Nat) :
    (verfallRegel true z e f).verfallCent + (verfallRegel true z e f).ersatzstrafeCent = e := by
  cases f <;> simp [verfallRegel]

/-- Ausgewiesen: Die Ersatzstrafe ist nicht an den Rahmen von 700 Euro gebunden, sie folgt dem Ertrag. -/
theorem vbg_ersatzgeldstrafe_ueber_rahmen (e : Nat) (h : 70000 < e) : 70000 < (verfallRegel true false e false).ersatzstrafeCent := by
  simpa [verfallRegel] using h

example : verfall ⟨2013, 12, 11⟩ true false 500000 false = some ⟨0, 500000⟩ ∧
    verfall ⟨2027, 1, 4⟩ false true 500000 true = some ⟨500000, 0⟩ ∧
    verfall ⟨2027, 1, 4⟩ false false 500000 true = some ⟨0, 0⟩ ∧ verfall ⟨2013, 12, 10⟩ true true 1 true = none := by decide

example : 70000 < (verfallRegel true false 500000 false).ersatzstrafeCent := vbg_ersatzgeldstrafe_ueber_rahmen 500000 (by decide)

end AustrianLawLean.VbgSG.Pflichten
