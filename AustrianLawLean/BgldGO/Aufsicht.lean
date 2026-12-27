import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländische Gemeindeordnung 2003: Staatliche Aufsicht

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, Fassung vom 27. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LBG…`):

* **§ 86 Abs 3** (`LBG40028819`): „Aufsichtsbehörde ist, sofern die Gesetze nicht anderes bestimmen, die Bezirkshauptmannschaft,
  soweit es sich jedoch um die Aufsicht über Gemeindeverbände (§ 20), um Angelegenheiten der Gemeindewirtschaft und
  Haushaltsführung (4. Hauptstück) sowie um die Bestellung der Gemeindeorgane und die Funktionsfähigkeit derselben handelt, die
  Landesregierung.“
* **§ 86b** (`LBG40018464`): „Aufsichtsbeschwerden sind schriftlich bei der Aufsichtsbehörde einzubringen.“ Die Erledigung
  „soll ohne Verzug, nach Möglichkeit innerhalb von sechs Monaten nach dem Einlangen bei der Aufsichtsbehörde, erfolgen“. Ein
  beschwerdeführendes Gemeinderatsmitglied darf sich „innerhalb von zwei Wochen ab Zustellung der Mitteilung“ äußern. Nicht
  weiter zu behandeln sind Beschwerden in bereits erledigten Angelegenheiten und offenbar mutwillige (Abs 3).
* **§ 87 Abs 3 und 4** (`LBG40021531`): „Die Genehmigung darf in den Fällen des Abs. 2 nur versagt werden, wenn durch das
  beabsichtigte Rechtsgeschäft gesetzliche Vorschriften verletzt, die Aufrechterhaltung oder Wiederherstellung des
  Haushaltsgleichgewichts verhindert oder die ordnungsgemäße Erfüllung der der Gemeinde gesetzmäßig obliegenden Aufgaben oder
  ihrer privatrechtlichen Verpflichtungen gefährdet würden oder wenn das beabsichtigte Rechtsgeschäft für die Gemeinde mit einem
  finanziellen Nachteil oder Risiko verbunden ist.“ Schriftliche Geschäfte wirken Dritten gegenüber „erst durch die Beurkundung
  der aufsichtsbehördlichen Genehmigung auf dem Schriftstück“, andere „mit der schriftlich erteilten Genehmigung“ (Abs 4).
* **§ 89 Abs 2** (`LBG40004193`): „Die Aufsichtsbehörde hat Verordnungen, die gesetzwidrig sind, durch Verordnung aufzuheben“;
  „Vor Erlassung einer solchen Verordnung ist der Gemeinde Gelegenheit zur Äußerung zu geben.“
* **§ 90 Abs 2 und 3** (`LBG40018452`): „Beschlüsse, die Gesetze und Verordnungen verletzen, können von der Aufsichtsbehörde
  aufgehoben werden.“ „Ist eine alsbaldige Entscheidung über die Gesetzmäßigkeit nicht möglich und ist Gefahr im Verzug“, kann
  das Innehalten mit der Durchführung angeordnet werden.
* **§ 91** (`LBG40015592`): Rechtskräftige Bescheide des eigenen Wirkungsbereichs können nur aus vier Gründen aufgehoben werden;
  „Nach Ablauf von drei Jahren nach Erlassung eines solchen Bescheids ist eine Aufhebung aus den Gründen des Abs. 1 Z 1 nicht
  mehr zulässig.“
* **§ 92** (`LBG40021532`): „Nach fruchtlosem Ablauf der nach Abs. 1 festgesetzten Frist oder bei Gefahr im Verzug kann die
  Aufsichtsbehörde anstelle und im Namen der Gemeinde sowie auf deren Kosten und Gefahr die erforderlichen Maßnahmen treffen.“
  „Zur Erlassung von Bescheiden anstelle säumiger Gemeindeorgane ist die Aufsichtsbehörde nicht berufen.“
* **§ 92a** (`LBG40021533`): Ordnungsstrafen gegen den Bürgermeister „bei wiederholten Ordnungswidrigkeiten im Verfahren, soweit
  nicht gerichtlich strafbar“, bis zu 750 Euro, erst nach Rechtskraft des Feststellungsbescheids.
* **§ 93** (`LBG40018454`): Auflösung möglich bei andauernder Arbeits- oder Beschlussunfähigkeit, wenn eine geordnete Führung
  nicht mehr gewährleistet ist oder gesetzliche Aufgaben nicht erfüllt werden; Pflicht, wenn durch Mandatsverzicht „die Zahl der
  verbleibenden Mitglieder des Gemeinderats unter die Hälfte“ sinkt. Die Selbstauflösung „bedarf der Zweidrittelmehrheit“.
  „Nach der Auflösung ist innerhalb von sechs Monaten die Neuwahl des Gemeinderats und des Bürgermeisters von der
  Landesregierung auszuschreiben.“
* **§ 86 Abs 6** (`LBG40028819`): „Das Aufsichtsrecht ist unter möglichster Bedachtnahme auf die Eigenverantwortlichkeit der
  Gemeinde und unter möglichster Schonung erworbener Rechte Dritter auszuüben.“
* **§ 43** (`LBG40010439`): Beschlüsse unter Nichtbeachtung der §§ 37, 38 Abs 2 und 41 Abs 1 und 2 „sind mit Nichtigkeit
  bedroht und von der Aufsichtsbehörde innerhalb von drei Jahren nach Beschlussfassung als nichtig zu erklären“.

## Annahme zum Anwendungsbereich

Alle Funktionen setzen eine Angelegenheit des eigenen Wirkungsbereichs aus dem Bereich der Landesvollziehung voraus
(§ 86 Abs 1 Bgld. GemO, `LBG40028819`). Das Aufsichtsrecht sichert die Gesetzmäßigkeit „bei Besorgung des eigenen Wirkungsbereichs aus dem Bereich der
Landesvollziehung“.

## Geltungsbeginn

§ 86 ab dem 12. Dezember 2025, § 86b und § 90 ab dem 2. Oktober 2017, § 87 ab dem 1. Jänner 2020, § 43 ab dem 29. Mai 2010, § 89 ab dem 13. August 2003,
§ 91 ab dem 1. Jänner 2014, §§ 92 und 92a ab dem 1. Jänner 2020, § 93 ab dem 2. Oktober 2017. Die Funktionen nehmen den Tag der
Aufsichtsmaßnahme und geben für einen früheren Tag `none`. Ältere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 in den Rechtssätzen (VwGH, VfGH) zu `GdO Bgld 2003` §§ 90, 91 und 93.

* **VwGH 10. April 2012, 2011/06/0213** (`ECLI:AT:VWGH:2012:2011060213.X04`): Die Nichtigerklärung ist eine
  Ermessensentscheidung; die nachteiligen Wirkungen des Bescheids sind gegen die Rechtssicherheit abzuwägen. `ja` von
  `bescheidAufhebbar` heißt deshalb nur, dass die Aufhebung zulässig sein kann, nie dass sie zu erfolgen hat. »Für eine Nichtigerklärung auf Grund ihres
  Charakters als Ermessensentscheidung reicht es nicht aus, dass die Tatbestandsmerkmale des § 68 Abs. 4 AVG erfüllt sind.«
* §§ 90 und 93: keine weitere Entscheidung verarbeitet; zu § 93 ohne Treffer.

* **VwGH 1. Dezember 2015, Ra 2015/06/0107** (`ECLI:AT:VWGH:2015:RA2015060107.L01`, Beschluss über die aufschiebende Wirkung):
  Befristungen der Nichtigerklärung im verwiesenen Gesetz gelten »auch in den Fällen des § 91 Abs. 1 Z 4«.

## Lesarten

* **Verhältnismäßigkeit** ist eine Wertung der Aufsichtsbehörde (`verhaeltnismaessig`) bei der Aufhebung von Bescheiden und
  Beschlüssen und bei der Auflösung als Ermessensentscheidung, nicht dort, wo das Gesetz die Aufhebung oder Auflösung vorschreibt.

* **Drei Jahre (§ 91 Abs 2):** Endet die Frist an einem freien Tag, ist der Zeitraum bis zum nächsten Werktag `offen`.
* **Unschriftliche oder nicht so eingebrachte Beschwerde:** § 86b Abs 1 verlangt die schriftliche Einbringung bei der
  Aufsichtsbehörde und gilt für Beschwerden über die Amtsführung von Gemeindeorganen; Abs 3 nennt beides nicht als
  Ausschlussgrund; das Modell gibt `offen`.
* **Ordnungswidrigkeiten:** Der Katalog des § 92a Abs 1 wird als Liste geführt; ob anderes Verhalten darunter fallen kann, lässt
  das Modell `offen`.
* **Zweidrittelmehrheit (§ 93 Abs 2):** Der Satz sagt nicht, wovon; reichen die Ja-Stimmen für zwei Drittel aller Mitglieder, ist
  es `ja`, reichen sie nicht für zwei Drittel der Anwesenden, `nein`, dazwischen `offen`.

## Befunde

* **Innehalten nur bei beidem (`innehalten_braucht_beides`).** Ein Beschluss darf nur dann vorläufig gestoppt werden, wenn eine
  Entscheidung nicht bald möglich ist und Gefahr im Verzug ist.
* **Nach drei Jahren bleiben drei Gründe (`nichtigkeit_ohne_frist_der_gemo`).**

## Nicht modelliert

* § 86 Abs 1, 2, 5 und 6 (Aufgabe der Aufsicht, kein Rechtsanspruch, Ermächtigung der Bezirkshauptmannschaft, Schonung),
  § 86a (Prüfbefugnis des Rechnungshofs), § 88 (Auskunftspflicht), § 89 Abs 1 und 3 (Mitteilung und Bekanntmachung),
  § 90 Abs 1, § 93 Abs 3 bis 5 und 7 (Beirat, Regierungskommissär, Kosten), §§ 94 und 95 (Parteistellung,
  Interessenvertretung). § 87 Abs 1 und 2 steht in `BgldGO/Haushalt.lean`.
-/

-- Modultabelle: §§ 86, 86b, 87 und 89 bis 93 Bgld. GemO (Burgenland, Aufsicht) | `innehalten_braucht_beides`, `nichtigkeit_ohne_frist_der_gemo`, `unter_haelfte_muss`

namespace AustrianLawLean.BgldGO.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## §§ 86 und 86b: Behörde und Aufsichtsbeschwerde -/

/-- Worum es in der Aufsicht geht (§ 86 Abs 3). -/
inductive Gegenstand where
  | gemeindeverband
  | wirtschaftHaushalt
  | organeFunktionsfaehigkeit
  /-- Genehmigungen nach § 87 Abs 2. -/
  | genehmigung87
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Antwort auf die Frage nach der Aufsichtsbehörde. -/
inductive Behoerde where
  | bezirkshauptmannschaft
  | landesregierung
  | anderesGesetz
  deriving DecidableEq, Repr

/-- § 86 Abs 3: Aufsichtsbehörde. Bestimmt ein anderes Gesetz etwas anderes (`sondergesetz`), sagt das Modell nur das. Eine Verordnung nach § 86 Abs 5,
die Zuständigkeiten verschiebt, ist mit `sondergesetz` erfasst. -/
def aufsichtsbehoerde (g : Gegenstand) (sondergesetz : Bool) (stichtag : Datum) : Option Behoerde :=
  seit ⟨2025, 12, 12⟩ stichtag
    (if sondergesetz then .anderesGesetz
     else match g with
       | .gemeindeverband | .wirtschaftHaushalt | .organeFunktionsfaehigkeit | .genehmigung87 => .landesregierung
       | .sonstiges => .bezirkshauptmannschaft)

/-- Ohne Sondergesetz entscheidet über alles Übrige die Bezirkshauptmannschaft, über Haushalt und Organe die Landesregierung. -/
theorem behoerde_haushalt (s : Datum) (h : Datum.le ⟨2025, 12, 12⟩ s = true) :
    aufsichtsbehoerde .wirtschaftHaushalt false s = some .landesregierung ∧
    aufsichtsbehoerde .sonstiges false s = some .bezirkshauptmannschaft := by
  simp [aufsichtsbehoerde, seit, h]

example : aufsichtsbehoerde .gemeindeverband false ⟨2026, 3, 2⟩ = some .landesregierung ∧
    aufsichtsbehoerde .organeFunktionsfaehigkeit false ⟨2026, 3, 2⟩ = some .landesregierung ∧
    aufsichtsbehoerde .sonstiges true ⟨2026, 3, 2⟩ = some .anderesGesetz ∧
    aufsichtsbehoerde .sonstiges false ⟨2025, 12, 11⟩ = none := by decide +kernel

/-- Eine Aufsichtsbeschwerde über die Amtsführung von Gemeindeorganen. -/
structure Beschwerde where
  schriftlich : Bool
  /-- Abs 1: bei der Aufsichtsbehörde eingebracht und über die Amtsführung von Gemeindeorganen. -/
  beiAufsichtUeberAmtsfuehrung : Bool
  vonDerselbenPersonErledigt : Bool
  offenbarMutwillig : Wertung := .offen

/-- § 86b Abs 1 und 3: Ist die Beschwerde weiter zu behandeln? Bereits erledigt oder offenbar mutwillig: nein. Unschriftlich
oder nicht bei der Aufsichtsbehörde über die Amtsführung: `offen` (Lesart). -/
def weiterBehandeln (b : Beschwerde) (stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ stichtag
    ((Wertung.und (Wertung.ofBool (!b.vonDerselbenPersonErledigt)) b.offenbarMutwillig.nicht).und
      (if b.schriftlich && b.beiAufsichtUeberAmtsfuehrung then .ja else .offen))

/-- Eine bereits erledigte Beschwerde wird nie weiter behandelt, gleich wie die übrigen Angaben sind. -/
theorem erledigt_nie (b : Beschwerde) (h : b.vonDerselbenPersonErledigt = true) (s : Datum) : weiterBehandeln b s ≠ some .ja := by
  unfold weiterBehandeln seit
  rw [h]
  split
  · cases b.offenbarMutwillig <;> cases b.schriftlich <;> cases b.beiAufsichtUeberAmtsfuehrung <;>
      simp [Wertung.und, Wertung.nicht, Wertung.ofBool]
  · simp

example : weiterBehandeln ⟨true, true, false, .nein⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    weiterBehandeln ⟨false, true, false, .nein⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    weiterBehandeln ⟨true, false, false, .nein⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    weiterBehandeln ⟨true, true, true, .nein⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, .ja⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, .nein⟩ ⟨2017, 10, 1⟩ = none := by decide +kernel

example : weiterBehandeln ⟨true, true, false, .nein⟩ ⟨2017, 10, 2⟩ = some .ja := by decide +kernel

/-- § 86b Abs 2 Z 2: Äußerung eines beschwerdeführenden Gemeinderatsmitglieds binnen zwei Wochen ab Zustellung der Mitteilung. -/
def aeusserungRechtzeitig (zustellung tag stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ stichtag (binnenTagen zustellung tag 14)

/-- § 86b Abs 1 Z 4: Ist die Erledigung innerhalb der Sollfrist von sechs Monaten ab Einlangen erfolgt? „Soll“ und „nach
Möglichkeit“: Ein `nein` ist keine Rechtswidrigkeit. -/
def sollfristGewahrt (einlangen erledigung stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ stichtag (binnenMonaten einlangen erledigung 6)

example : aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    sollfristGewahrt ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ ⟨2027, 7, 4⟩ = some .ja ∧
    sollfristGewahrt ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ ⟨2027, 7, 5⟩ = some .offen ∧
    sollfristGewahrt ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ ⟨2027, 7, 6⟩ = some .nein := by decide +kernel

/-! ## § 87 Abs 3 und 4: Versagung und Wirksamkeit der Genehmigung -/

/-- Die vier Versagungsgründe des § 87 Abs 3. -/
structure Versagungsgruende where
  gesetzVerletzt : Wertung := .offen
  haushaltsgleichgewichtVerhindert : Wertung := .offen
  aufgabenGefaehrdet : Wertung := .offen
  nachteilOderRisiko : Wertung := .offen

/-- § 87 Abs 3: Darf die Genehmigung versagt werden (in den Fällen des Abs 2)? `ja` heißt: ein Versagungsgrund liegt vor. -/
def versagungsgrundLiegtVor (g : Versagungsgruende) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (g.gesetzVerletzt.oder (g.haushaltsgleichgewichtVerhindert.oder (g.aufgabenGefaehrdet.oder g.nachteilOderRisiko)))

/-- Liegt kein Grund vor, darf nicht versagt werden. -/
theorem ohne_grund_keine_versagung_bgld (s : Datum) (h : Datum.le ⟨2020, 1, 1⟩ s = true) :
    versagungsgrundLiegtVor ⟨.nein, .nein, .nein, .nein⟩ s = some .nein := by
  simp [versagungsgrundLiegtVor, seit, h, Wertung.oder]

/-- Schon ein bloßes finanzielles Risiko genügt, auch wenn alle anderen Gründe ausgeschlossen sind. -/
theorem risiko_genuegt (s : Datum) (h : Datum.le ⟨2020, 1, 1⟩ s = true) :
    versagungsgrundLiegtVor ⟨.nein, .nein, .nein, .ja⟩ s = some .ja := by
  simp [versagungsgrundLiegtVor, seit, h, Wertung.oder]

example : versagungsgrundLiegtVor ⟨.nein, .ja, .offen, .nein⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    versagungsgrundLiegtVor ⟨.nein, .offen, .nein, .nein⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    versagungsgrundLiegtVor ⟨.nein, .nein, .nein, .nein⟩ ⟨2019, 12, 31⟩ = none := by decide +kernel

/-- § 87 Abs 4: Wirkt ein genehmigungspflichtiges Rechtsgeschäft Dritten gegenüber? `schriftformNoetig`: Nach Gesetz oder
Vereinbarung wird es in Schriftform abgeschlossen. -/
def gegenDrittenWirksam (schriftformNoetig genehmigungBeurkundetAufSchriftstueck schriftlichGenehmigt : Bool)
    (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag (if schriftformNoetig then genehmigungBeurkundetAufSchriftstueck else schriftlichGenehmigt)

/-- Bei Schriftform genügt die schriftliche Genehmigung allein nicht: Sie muss auf dem Schriftstück beurkundet sein. -/
theorem schriftform_braucht_beurkundung (g : Bool) (s : Datum) (h : Datum.le ⟨2020, 1, 1⟩ s = true) :
    gegenDrittenWirksam true false g s = some false := by
  simp [gegenDrittenWirksam, seit, h]

example : gegenDrittenWirksam true true false ⟨2026, 1, 1⟩ = some true ∧
    gegenDrittenWirksam false false true ⟨2026, 1, 1⟩ = some true ∧
    gegenDrittenWirksam false true false ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-! ## §§ 89 und 90: Verordnungen und Beschlüsse -/

/-- Wie die Verordnungsprüfung ausgeht. -/
inductive Verordnungsergebnis where
  | aufzuheben
  | erstAnhoeren
  | keineAufhebung
  | offen
  deriving DecidableEq, Repr

/-- § 89 Abs 2: Eine gesetzwidrige Verordnung ist aufzuheben, aber erst, nachdem die Gemeinde Gelegenheit zur Äußerung hatte. -/
def verordnungsPruefung (gesetzwidrig : Wertung) (gelegenheitZurAeusserung : Bool) (stichtag : Datum) :
    Option Verordnungsergebnis :=
  seit ⟨2003, 8, 13⟩ stichtag
    (match gesetzwidrig with
     | .nein => .keineAufhebung
     | .ja => if gelegenheitZurAeusserung then .aufzuheben else .erstAnhoeren
     | .offen => .offen)

/-- Ohne Gelegenheit zur Äußerung wird nie aufgehoben. -/
theorem ohne_anhoerung_nie_aufzuheben (w : Wertung) (s : Datum) : verordnungsPruefung w false s ≠ some .aufzuheben := by
  unfold verordnungsPruefung seit
  split <;> cases w <;> simp

example : verordnungsPruefung .ja true ⟨2026, 1, 1⟩ = some .aufzuheben ∧
    verordnungsPruefung .ja false ⟨2026, 1, 1⟩ = some .erstAnhoeren ∧
    verordnungsPruefung .nein false ⟨2026, 1, 1⟩ = some .keineAufhebung ∧
    verordnungsPruefung .offen true ⟨2026, 1, 1⟩ = some .offen ∧
    verordnungsPruefung .ja true ⟨2003, 8, 12⟩ = none := by decide +kernel

/-- § 90 Abs 2: Kann die Aufsichtsbehörde den Beschluss (nicht Verordnung oder Bescheid) aufheben? Sie „kann“, muss nicht.
`verhaeltnismaessig`: Schonung erworbener Rechte Dritter ist gewahrt (§ 86 Abs 6). Nicht für die Verfahrensverstöße des § 43,
die zur Nichtigerklärung verpflichten: siehe `nichtigerklaerungPflicht`. -/
def beschlussAufhebbar (verletztGesetzOderVerordnung verhaeltnismaessig : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ stichtag (verletztGesetzOderVerordnung.und verhaeltnismaessig)

/-- § 90 Abs 3: Darf die Aufsichtsbehörde das Innehalten mit der Durchführung anordnen? -/
def innehaltenZulaessig (baldigeEntscheidungUnmoeglich gefahrImVerzug : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ stichtag (baldigeEntscheidungUnmoeglich.und gefahrImVerzug)

/-- Fehlt die Gefahr im Verzug, darf nicht innegehalten werden, auch wenn eine baldige Entscheidung unmöglich ist. -/
theorem innehalten_braucht_beides (s : Datum) (h : Datum.le ⟨2017, 10, 2⟩ s = true) (w : Wertung) :
    innehaltenZulaessig w .nein s = some .nein ∧ innehaltenZulaessig .nein w s = some .nein := by
  cases w <;> simp [innehaltenZulaessig, seit, h, Wertung.und]

example : innehaltenZulaessig .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧ innehaltenZulaessig .ja .offen ⟨2026, 1, 1⟩ = some .offen ∧
    beschlussAufhebbar .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧ beschlussAufhebbar .ja .ja ⟨2017, 10, 1⟩ = none := by decide +kernel

/-! ## § 91: Rechtskräftige Bescheide -/

/-- Die vier Gründe des § 91 Abs 1. -/
structure Bescheidmaengel where
  unzustaendigOderFalschBesetzt : Wertung := .offen
  strafgesetzwidrigerErfolg : Wertung := .offen
  undurchfuehrbar : Wertung := .offen
  mitNichtigkeitBedroht : Wertung := .offen
  /-- Zu Z 4: Die Befristung im verwiesenen Gesetz (etwa zwei Jahre nach § 20 Abs 6 Bgld. RPG) ist gewahrt
  (VwGH Ra 2015/06/0107). -/
  nichtigkeitsfristGewahrt : Wertung := .offen

/-- § 91: Kann der Bescheid am Tag `tag` von Amts wegen aufgehoben werden? Erlassen am Tag `erlassen`. Nur rechtskräftige
Bescheide des eigenen Wirkungsbereichs; der erste Grund ist nach drei Jahren verbraucht (Abs 2). `verhaeltnismaessig`: die
Abwägung nach § 86 Abs 6 (VwGH 2011/06/0213) fällt für die Aufhebung aus. -/
def bescheidAufhebbar (rechtskraeftig eigenerWirkungsbereich : Bool) (m : Bescheidmaengel) (verhaeltnismaessig : Wertung)
    (erlassen tag : Datum) :
    Option Wertung :=
  seit ⟨2014, 1, 1⟩ tag
    (((Wertung.ofBool (rechtskraeftig && eigenerWirkungsbereich)).und verhaeltnismaessig).und
      ((m.unzustaendigOderFalschBesetzt.und (binnenMonaten erlassen tag 36)).oder
        (m.strafgesetzwidrigerErfolg.oder (m.undurchfuehrbar.oder (m.mitNichtigkeitBedroht.und m.nichtigkeitsfristGewahrt)))))

/-- § 91 Abs 1 Z 4 selbst befristet die Gemeindeordnung nicht: Ist die Frist des verwiesenen Gesetzes gewahrt (oder hat es
keine), trägt die Nichtigkeit die Aufhebung auch nach beliebig langer Zeit. -/
theorem nichtigkeit_ohne_frist_der_gemo (m : Bescheidmaengel) (h : m.mitNichtigkeitBedroht = .ja)
    (hf : m.nichtigkeitsfristGewahrt = .ja) (e t : Datum)
    (hs : Datum.le ⟨2014, 1, 1⟩ t = true) : bescheidAufhebbar true true m .ja e t = some .ja := by
  have hr : ∀ x : Wertung, x.oder .ja = .ja := fun x => by cases x <;> rfl
  simp [bescheidAufhebbar, seit, hs, h, hf, hr, Wertung.ofBool, Wertung.und]

/-- Beispiel: Ein Bescheid einer unzuständigen Behörde vom Montag, 4. Jänner 2027, ist am 4. Jänner 2030 noch aufhebbar, am
8. Jänner 2030 nicht mehr. -/
example :
    bescheidAufhebbar true true ⟨.ja, .nein, .nein, .nein, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = some .ja ∧
    bescheidAufhebbar true true ⟨.ja, .nein, .nein, .nein, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .nein ∧
    bescheidAufhebbar false true ⟨.ja, .ja, .ja, .ja, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    bescheidAufhebbar true false ⟨.ja, .ja, .ja, .ja, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    bescheidAufhebbar true true ⟨.nein, .offen, .nein, .nein, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .offen ∧
    bescheidAufhebbar true true ⟨.ja, .nein, .nein, .nein, .ja⟩ .ja ⟨2012, 1, 4⟩ ⟨2013, 12, 31⟩ = none := by decide +kernel

/-! ## § 92 und § 92a: Ersatzvornahme und Ordnungsstrafe -/

/-- § 92 Abs 2: Kann die Aufsichtsbehörde anstelle der Gemeinde handeln? Die Gemeinde erfüllt eine Verpflichtung nicht, und
entweder ist die mit Bescheid gesetzte Frist fruchtlos abgelaufen oder es ist Gefahr im Verzug. Für Bescheide anstelle säumiger
Organe (Abs 3) nie. `unbedingtNotwendig`: § 92 nennt diese Schranke nicht, sie folgt aus Art 119a Abs 7 Satz 2 B-VG
(`NOR40139689`): „Die Zulässigkeit der Ersatzvornahme als Aufsichtsmittel ist auf die Fälle unbedingter Notwendigkeit zu
beschränken.“ -/
def ersatzvornahmeZulaessig (pflichtNichtErfuellt fristFruchtlosAbgelaufen gefahrImVerzug unbedingtNotwendig : Wertung)
    (bescheidAnstelle : Bool) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (if bescheidAnstelle then .nein
     else pflichtNichtErfuellt.und ((fristFruchtlosAbgelaufen.oder gefahrImVerzug).und unbedingtNotwendig))

/-- Ohne unbedingte Notwendigkeit nie, auch bei abgelaufener Frist oder Gefahr im Verzug. -/
theorem ersatzvornahme_nie_ohne_notwendigkeit (a b c : Wertung) (d : Bool) (s : Datum) :
    ersatzvornahmeZulaessig a b c .nein d s ≠ some .ja := by
  unfold ersatzvornahmeZulaessig seit
  split
  · cases d <;> cases a <;> cases b <;> cases c <;> simp [Wertung.und, Wertung.oder]
  · simp

/-- Bei Gefahr im Verzug braucht es keinen Fristablauf. -/
theorem gefahr_ersetzt_frist (s : Datum) (h : Datum.le ⟨2020, 1, 1⟩ s = true) :
    ersatzvornahmeZulaessig .ja .nein .ja .ja false s = some .ja := by
  simp [ersatzvornahmeZulaessig, seit, h, Wertung.und, Wertung.oder]

example : ersatzvornahmeZulaessig .ja .ja .nein .ja false ⟨2026, 1, 1⟩ = some .ja ∧
    ersatzvornahmeZulaessig .ja .nein .nein .ja false ⟨2026, 1, 1⟩ = some .nein ∧
    ersatzvornahmeZulaessig .ja .ja .ja .ja true ⟨2026, 1, 1⟩ = some .nein ∧
    ersatzvornahmeZulaessig .nein .ja .ja .ja false ⟨2026, 1, 1⟩ = some .nein ∧
    ersatzvornahmeZulaessig .ja .ja .nein .nein false ⟨2026, 1, 1⟩ = some .nein ∧
    ersatzvornahmeZulaessig .ja .ja .nein .offen false ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-- Die Ordnungswidrigkeiten des § 92a Abs 1. -/
inductive Ordnungswidrigkeit where
  | sitzungNichtEinberufen
  | punktNichtAufgenommen
  | akteneinsichtVerweigert
  | anfrageNichtBeantwortet
  | befangenheitMissachtet
  | haushaltsunterlagenZuSpaet
  | kassenkreditUeberschritten
  | kassenkreditZuSpaetZurueck
  | zahlungAlleineGeleistet
  | kompetenzUeberschritten
  | stellungnahmeZumPruefberichtFehlt
  | genehmigungspflichtigesOhneGenehmigungVollzogen
  | auskunftVerweigert
  | verordnungNichtVorgelegt
  | anderes
  deriving DecidableEq, Repr

/-- Die Lage, in der eine Ordnungsstrafe nach § 92a verhängt werden soll. -/
structure Ordnungslage where
  buergermeister : Bool
  widrigkeit : Ordnungswidrigkeit
  wiederholt : Wertung := .offen
  gerichtlichStrafbar : Bool
  feststellungRechtskraeftig : Bool
  betragCent : Nat

/-- § 92a: Ist diese Ordnungsstrafe zulässig? Höchstens 750 Euro, nur gegen den Bürgermeister, nur bei wiederholter
Ordnungswidrigkeit, nicht bei gerichtlich strafbarem Verhalten, erst nach Rechtskraft des Feststellungsbescheids. -/
def ordnungsstrafeZulaessig (l : Ordnungslage) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (if l.buergermeister && !l.gerichtlichStrafbar && l.feststellungRechtskraeftig && l.betragCent ≤ 75000 then
       (if l.widrigkeit = .anderes then Wertung.offen.und l.wiederholt else l.wiederholt)
     else .nein)

/-- Mehr als 750 Euro sind nie zulässig. -/
theorem nie_ueber_750_bgld (l : Ordnungslage) (h : 75000 < l.betragCent) (s : Datum) : ordnungsstrafeZulaessig l s ≠ some .ja := by
  have hb : decide (l.betragCent ≤ 75000) = false := by simp; omega
  unfold ordnungsstrafeZulaessig seit
  rw [hb]
  split <;> simp

example : ordnungsstrafeZulaessig ⟨true, .akteneinsichtVerweigert, .ja, false, true, 75000⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    ordnungsstrafeZulaessig ⟨true, .akteneinsichtVerweigert, .ja, false, true, 75001⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    ordnungsstrafeZulaessig ⟨true, .akteneinsichtVerweigert, .ja, false, false, 100⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    ordnungsstrafeZulaessig ⟨true, .akteneinsichtVerweigert, .ja, true, true, 100⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    ordnungsstrafeZulaessig ⟨false, .akteneinsichtVerweigert, .ja, false, true, 100⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    ordnungsstrafeZulaessig ⟨true, .anderes, .ja, false, true, 100⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    ordnungsstrafeZulaessig ⟨true, .anderes, .nein, false, true, 100⟩ ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

/-! ## § 93: Auflösung des Gemeinderats -/

/-- Die Lage zur Auflösung. `soll` ist die Zahl der Mitglieder nach § 15 Abs 1, `verbleibend` die nach Verzicht und anderen
Mandatsenden ohne Ersatz; `verzichtBeteiligt`: Das Absinken beruht (mit) auf Verzichten. -/
structure Aufloesungslage where
  andauerndUnfaehig : Wertung := .offen
  geordneteFuehrungNichtGewaehrleistet : Wertung := .offen
  aufgabenNichtErfuellt : Wertung := .offen
  /-- Schonung erworbener Rechte und Eigenverantwortlichkeit (§ 86 Abs 6); zählt nur, wo die Auflösung Ermessen ist. -/
  verhaeltnismaessig : Wertung := .offen
  soll : Nat
  verbleibend : Nat
  verzichtBeteiligt : Bool

/-- Wie die Aufsicht mit dem Gemeinderat verfahren darf oder muss. -/
inductive Aufloesung where
  | muss
  | darf
  | nicht
  | offen
  deriving DecidableEq, Repr

/-- § 93 Abs 1: Unter die Hälfte durch Verzicht: muss. Sonst darf aus den Gründen des Satzes 1. Mehr verbleibende als vorgesehene
Mitglieder sind eine unmögliche Eingabe (`offen`). -/
def aufloesung (l : Aufloesungslage) (stichtag : Datum) : Option Aufloesung :=
  seit ⟨2017, 10, 2⟩ stichtag
    (if l.soll < l.verbleibend then .offen
     else if l.verzichtBeteiligt && 2 * l.verbleibend < l.soll then .muss
     else match (l.andauerndUnfaehig.oder (l.geordneteFuehrungNichtGewaehrleistet.oder l.aufgabenNichtErfuellt)).und
         l.verhaeltnismaessig with
       | .ja => .darf
       | .nein => .nicht
       | .offen => .offen)

/-- Sinkt der Gemeinderat durch Verzicht unter die Hälfte, muss er aufgelöst werden, gleich was sonst vorliegt. -/
theorem unter_haelfte_muss (l : Aufloesungslage) (hz : l.verzichtBeteiligt = true) (h : 2 * l.verbleibend < l.soll)
    (s : Datum) (hs : Datum.le ⟨2017, 10, 2⟩ s = true) : aufloesung l s = some .muss := by
  have h1 : ¬ l.soll < l.verbleibend := by omega
  simp [aufloesung, seit, hs, h1, hz, h]

example : aufloesung ⟨.nein, .nein, .nein, .ja, 19, 9, true⟩ ⟨2026, 1, 1⟩ = some .muss ∧
    aufloesung ⟨.nein, .nein, .nein, .ja, 19, 10, true⟩ ⟨2026, 1, 1⟩ = some .nicht ∧
    aufloesung ⟨.nein, .nein, .nein, .ja, 19, 9, false⟩ ⟨2026, 1, 1⟩ = some .nicht ∧
    aufloesung ⟨.nein, .ja, .nein, .ja, 19, 19, false⟩ ⟨2026, 1, 1⟩ = some .darf ∧
    aufloesung ⟨.nein, .offen, .nein, .ja, 19, 19, false⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    aufloesung ⟨.nein, .nein, .nein, .ja, 19, 20, false⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    aufloesung ⟨.ja, .ja, .ja, .ja, 19, 9, true⟩ ⟨2017, 10, 1⟩ = none := by decide +kernel

/-- § 93 Abs 2: Trägt die Zweidrittelmehrheit die Selbstauflösung? `ja` Ja-Stimmen, `anwesend` Anwesende, `mitglieder` besetzte
Mandate (§ 41 Abs 1 Bgld. GemO; Lesart für die Mehrheit). Beschlussfähig sind zwei Drittel, in einer neuerlichen Sitzung die
Hälfte (§ 41 Abs 2): dazwischen `offen`, darunter nie. -/
def selbstaufloesungBeschlossen (ja anwesend mitglieder : Nat) (stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ stichtag
    (if mitglieder = 0 ∨ anwesend < ja ∨ mitglieder < anwesend then .offen
     else if 2 * anwesend < mitglieder then .nein
     else if 3 * anwesend < 2 * mitglieder then .offen
     else if 2 * mitglieder ≤ 3 * ja then .ja
     else if 3 * ja < 2 * anwesend then .nein
     else .offen)

example : selbstaufloesungBeschlossen 14 20 21 ⟨2026, 1, 1⟩ = some .ja ∧
    selbstaufloesungBeschlossen 13 19 21 ⟨2026, 1, 1⟩ = some .offen ∧
    selbstaufloesungBeschlossen 12 19 21 ⟨2026, 1, 1⟩ = some .nein ∧
    selbstaufloesungBeschlossen 22 21 21 ⟨2026, 1, 1⟩ = some .offen ∧
    selbstaufloesungBeschlossen 5 5 21 ⟨2026, 1, 1⟩ = some .nein ∧ selbstaufloesungBeschlossen 0 0 0 ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-- § 93 Abs 6: Ausschreibung der Neuwahl innerhalb von sechs Monaten nach der Auflösung. -/
def neuwahlRechtzeitig (aufloesung ausschreibung stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ stichtag (binnenMonaten aufloesung ausschreibung 6)

example : neuwahlRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ ⟨2027, 7, 4⟩ = some .ja ∧
    neuwahlRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ ⟨2027, 7, 5⟩ = some .offen ∧
    neuwahlRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ ⟨2027, 7, 6⟩ = some .nein := by decide +kernel

/-! ## § 43: Nichtigerklärung bei Verfahrensverstößen -/

/-- § 43: Muss die Aufsichtsbehörde den Beschluss für nichtig erklären? Verstoß gegen § 37, § 38 Abs 2 oder § 41 Abs 1 und 2;
„innerhalb von drei Jahren nach Beschlussfassung“. Nach Ablauf `offen`: Ob das Ermessen des § 90 Abs 2 dann noch greift, sagt
der Text nicht. -/
def nichtigerklaerungPflicht (verfahrensverstoss : Wertung) (beschlossen tag : Datum) : Option Wertung :=
  seit ⟨2017, 10, 2⟩ tag
    (match verfahrensverstoss with
     | .nein => .nein
     | w => if binnenMonaten beschlossen tag 36 = .ja then w else .offen)

/-- Innerhalb der drei Jahre ist bei einem Verstoß für nichtig zu erklären, gleich wie verhältnismäßig das ist. -/
theorem verstoss_binnen_frist_muss (b t : Datum) (h : binnenMonaten b t 36 = .ja) (hs : Datum.le ⟨2017, 10, 2⟩ t = true) :
    nichtigerklaerungPflicht .ja b t = some .ja := by
  simp [nichtigerklaerungPflicht, seit, hs, h]

example : nichtigerklaerungPflicht .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = some .ja ∧
    nichtigerklaerungPflicht .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .offen ∧
    nichtigerklaerungPflicht .nein ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-! ## § 86 Abs 6: Schonung erworbener Rechte -/

/-- Fällt die Abwägung gegen die Aufhebung aus, unterbleibt sie, gleich welcher Mangel vorliegt (VwGH 2011/06/0213). -/
theorem unverhaeltnismaessig_nie_bgld (r e : Bool) (m : Bescheidmaengel) (z t : Datum) :
    bescheidAufhebbar r e m .nein z t ≠ some .ja := by
  unfold bescheidAufhebbar seit
  split
  · have h : ∀ x : Wertung, x.und .nein = .nein := fun x => by cases x <;> rfl
    have h' : ∀ x : Wertung, Wertung.und .nein x = .nein := fun x => by cases x <;> rfl
    simp [h, h']
  · simp

example : bescheidAufhebbar true true ⟨.ja, .ja, .ja, .ja, .ja⟩ .nein ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ ≠ some .ja :=
  unverhaeltnismaessig_nie_bgld true true ⟨.ja, .ja, .ja, .ja, .ja⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩

end AustrianLawLean.BgldGO.Aufsicht
