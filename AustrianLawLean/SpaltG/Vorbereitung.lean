import AustrianLawLean.SpaltG.Spaltungsplan
import AustrianLawLean.AktG.HauptversammlungVerschmelzung221

/-!
# Spaltung: Bericht, Prüfung und Unterlagen vor dem Beschluss (§§ 4 bis 7 und 16a SpaltG)

Fassung: RIS, Bundesgesetz über die Spaltung von Kapitalgesellschaften (Gesetzesnummer `10003416`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 4 (`NOR40130167`), § 5 (`NOR40109019`), § 6 (`NOR40130168`), § 7 (`NOR40195758`), § 16a (`NOR40130175`), § 17 (`NOR40130173`), § 19 (`NOR40248524`).

* **Bericht:** Der Vorstand erklärt die Spaltung schriftlich. **Prüfung:** Ein Spaltungsprüfer prüft den Plan. **Aufsichtsrat:** Er prüft beides und berichtet.
* **Verzichten** können darauf nur alle Gesellschafter gemeinsam. Geht der Teil an eine bestehende Gesellschaft und ist eine AG beteiligt, müssen auch die Gesellschafter der anderen Gesellschaften verzichten. Beim Aufsichtsrat braucht es eine eigene Erklärung.
* **Bleibt die Beteiligung überall gleich,** fallen Bericht, Prüfung, Bericht des Aufsichtsrats und Zwischenbilanz von selbst weg. Wechselt dabei die Rechtsform, wird trotzdem geprüft.
* **Veröffentlichung:** Der Plan muss mindestens einen Monat vor dem Beschluss beim Gericht liegen oder in der Ediktsdatei stehen.
* **GmbH:** Die Unterlagen gehen mindestens 14 Tage vor dem Beschluss an alle Gesellschafter.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 19 SpaltG (Justiz, VwGH, VfGH), gelesen als Rechtssätze: keiner zu §§ 4 bis 7 oder 16a in der geltenden Fassung. Zu § 17 siehe `SpaltG.Aufnahme`.

**Materialien** (1252 BlgNR XXIV. GP, Erläuterungen zu BGBl. I Nr. 53/2011): Auf die Zwischenbilanz können die Gesellschafter nicht verzichten, ‚weil diese auch dem Gläubigerschutz dient‘. Die Erleichterungen des § 16a setzen die Richtlinie um, die sie ‚bei einer verhältniswahrenden Spaltung zur Neugründung‘ verlangt. Auf die Prüfung bei einem Wechsel der Rechtsform können alle Gesellschafter gemeinsam verzichten.

## Befunde

* **Ein Verzicht ersetzt die Zwischenbilanz nicht** (`spaltg_zwischenbilanz_kein_verzicht`): Bei allen anderen Unterlagen genügt es, dass alle verzichten.
* **Ob die Erleichterungen auch bei einer Spaltung auf eine bestehende Gesellschaft gelten, ist offen** (`spaltg_entbehrlich`): § 17 verweist nur auf die §§ 2 bis 16, nicht auf § 16a.

## Auslegung

* **§ 6 Abs 2:** Der Verzicht auf den Bericht des Aufsichtsrats braucht eine gesonderte schriftliche Erklärung. Ein Satz im Protokoll der Versammlung genügt hier nicht. Umgekehrt genügt eine gesonderte Erklärung auch für Bericht und Prüfung.
* **§ 7 Abs 1 und 1a:** Vor der Einreichung bei Gericht muss der Aufsichtsrat prüfen. Ob das auch gilt, wenn der Plan stattdessen in der Ediktsdatei steht, sagt Abs 1a nicht: `offen`. Gibt es keinen Aufsichtsrat oder entfällt seine Prüfung, kommt es darauf nicht an.
* **§ 17 Z 5 Satz 2:** Er regelt den Verzicht nur bei Beteiligung einer AG. Sonst gilt für die übernehmende Gesellschaft das Verschmelzungsrecht, bei der GmbH also § 100 GmbHG. Ob dort alle Gesellschafter aller Gesellschaften gemeint sind, ist auch bei der Verschmelzung ungeklärt (`GmbHG.Verschmelzung96.bericht100`).
* **§ 7 Abs 1, freier Tag:** Fällt der letzte Tag, zurückgerechnet, auf einen freien Tag, ist das Ergebnis dazwischen `offen`, wie bei der Verschmelzung (`AktG.HauptversammlungVerschmelzung221`).
* **§ 7 Abs 4:** Ob zwischen Absendung und Beschluss 14 volle Tage liegen müssen, ist am Grenztag `offen` (`GmbHG.Verschmelzung96`).
* **§ 16a und § 17:** Für die Spaltung zur Aufnahme ist `offen`, ob die Erleichterungen gelten.

## Zeitlicher Bereich

`veroeffentlicht` rechnet für Beschlüsse und `versandRechtzeitig` für Sendungen ab 1. August 2011. Wurden die Unterlagen früher bereitgestellt oder übersendet, gilt altes Recht (§ 19 Abs 5): kein Ergebnis; ohne Angabe des Tages ist es `offen`. `zwischenbilanzNoetig` und `zwischenbilanzStichtag` rechnen ab 3. Jänner 2018; davor kein Ergebnis. Die übrigen Funktionen haben kein Datum und geben den heutigen Text wieder, der in diesen Teilen seit August 2011 gilt.

## Nicht modelliert

* @nicht-modelliert p4/abs1/satz1: Was der Bericht im Einzelnen erläutern muss.
* @nicht-modelliert p4/abs1/satz2: Hinweise im Bericht auf die Bewertung und die Gründungsprüfung.
* @nicht-modelliert p4/abs1/satz3: Geheime Angaben im Bericht (§ 118 Abs 3 AktG).
* @nicht-modelliert p5/abs3/satz1: Auswahl, Auskunftsrecht und Verantwortung des Prüfers nach dem UGB.
* @nicht-modelliert p5/abs3/satz2: Wem der Prüfer haftet.
* @nicht-modelliert p5/abs4/s1: Der Prüfer legt den Bericht dem Vorstand und dem Aufsichtsrat vor.
* @nicht-modelliert p5/abs5: Fassung des Prüfberichts ohne Geheimnisse.
* @nicht-modelliert p7/abs1a/satz2: Verordnung über die technischen Einzelheiten.
* @nicht-modelliert p7/abs3/satz1: Regeln für die Zwischenbilanz.
* @nicht-modelliert p7/abs3/satz2: Keine Inventur für die Zwischenbilanz.
* @nicht-modelliert p7/abs3/satz3: Übernahme der letzten Werte.
* @nicht-modelliert p7/abs3/satz4: Abschreibungen und wesentliche Veränderungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7, 16a, 17 Z 5 und 19 Abs 5 SpaltG (Spaltungsbericht, Spaltungsprüfer, Bericht des Aufsichtsrats, Zwischenbilanz; wann sie entfallen; Veröffentlichung einen Monat vor dem Beschluss; Unterlagen für Gesellschafter, Gläubiger und Betriebsrat) | `spaltg_entbehrlich`, `spaltg_verzicht_aller`, `spaltg_verhaeltniswahrend`, `spaltg_zwischenbilanz_kein_verzicht`, `spaltg_information`, `spaltg_pruefer`, `spaltg_veroeffentlichung`, `spaltg_aufsichtsrat_zuerst`, `spaltg_altes_recht`, `spaltg_unterlagen`, `spaltg_versand`, `spaltg_zwischenbilanz`

namespace AustrianLawLean.SpaltG.Vorbereitung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-- Beginn der geltenden Fassung der §§ 4, 6, 7 Abs 1a und 16a. -/
def ab2011 : Datum := ⟨2011, 8, 1⟩

/-! ## Was entfallen kann (§§ 4 bis 6, 16a) -/

/-- Schritte vor dem Beschluss. -/
inductive Schritt where
  /-- § 4: Bericht des Vorstands. -/
  | bericht
  /-- § 5: Prüfung durch den Spaltungsprüfer. -/
  | pruefung
  /-- § 6: Prüfung und Bericht des Aufsichtsrats. -/
  | aufsichtsrat
  /-- § 7 Abs 2 Z 3: Zwischenbilanz, falls der letzte Abschluss zu alt ist. -/
  | zwischenbilanz
  deriving DecidableEq, Repr

/-- Wie alle Gesellschafter gemeinsam verzichtet haben. -/
inductive Verzicht where
  | keiner
  /-- Schriftlich, aber nicht in einer gesonderten Erklärung. -/
  | schriftlich
  /-- In der Niederschrift der Versammlung. -/
  | niederschrift
  /-- Schriftlich in einer gesonderten Erklärung. -/
  | gesonderteErklaerung
  deriving DecidableEq, Repr

/-- Auf wen gespalten wird. -/
inductive Ziel where
  | neueGesellschaften
  /-- Auch oder nur auf bestehende Gesellschaften (§ 17). `agBeteiligt`: Mindestens eine beteiligte Gesellschaft ist eine AG. `auchDortVerzichtet`: Auch alle Gesellschafter der übernehmenden Gesellschaften verzichten auf Bericht und Prüfung. -/
  | bestehende (agBeteiligt auchDortVerzichtet : Bool)
  deriving DecidableEq, Repr

/-- **§ 17 Z 5 Satz 2:** Ist bei einer Spaltung auf eine bestehende Gesellschaft wirksam auf Bericht und Prüfung verzichtet? Ist eine AG beteiligt, müssen alle Gesellschafter aller Gesellschaften verzichten. Sind nur GmbH beteiligt, richtet sich der Verzicht bei der übernehmenden nach dem Verschmelzungsrecht. Fehlt er nur dort, ist das Ergebnis `offen`.
    * @key p17/z5/satz2 -/
def verzichtWirksam (agBeteiligt alleDerUebertragenden alleDerUebernehmenden : Bool) : Wertung :=
  if !alleDerUebertragenden then .nein else if alleDerUebernehmenden then .ja else if agBeteiligt then .nein else .offen

/-- **§§ 4 Abs 2, 5 Abs 6, 6 Abs 2 Satz 1:** Entfällt der Schritt, weil alle Gesellschafter der übertragenden Gesellschaft verzichten? Bei bestehenden Gesellschaften entscheidet über Bericht und Prüfung `verzichtWirksam`.
    * @key p4/abs2
    * @key p5/abs6
    * @key p6/abs2/satz1 -/
def durchVerzicht : Schritt → Verzicht → Ziel → Wertung
  | .bericht, v, z | .pruefung, v, z => match z with
    | .neueGesellschaften => ofBool (v != .keiner)
    | .bestehende ag auchDort => verzichtWirksam ag (v != .keiner) auchDort
  | .aufsichtsrat, v, _ => ofBool (v == .gesonderteErklaerung)
  | .zwischenbilanz, _, _ => .nein

/-- **§ 16a Abs 1, § 11 Abs 2, § 17:** Entfällt der Schritt, weil alle Gesellschafter überall im selben Verhältnis beteiligt bleiben? Wechselt die Rechtsform, bleibt die Prüfung nötig. Bei bestehenden Gesellschaften ist es `offen`.
    * @key p16a/abs1
    * @key p11/abs2 -/
def durchVerhaeltnis (s : Schritt) (z : Ziel) (verhaeltniswahrend rechtsformuebergreifend : Bool) : Wertung :=
  if !verhaeltniswahrend || (s == .pruefung && rechtsformuebergreifend) then .nein
  else match z with
    | .neueGesellschaften => .ja
    | .bestehende _ _ => .offen

/-- **§ 6 Abs 1, § 16a:** Entfällt der Schritt aus einem der beiden Gründe? Sonst ist er nötig; der Aufsichtsrat muss die Spaltung dann prüfen und schriftlich berichten.
    * @key p6/abs1 -/
def entbehrlich (s : Schritt) (v : Verzicht) (z : Ziel) (verhaeltniswahrend rechtsformuebergreifend : Bool) : Wertung :=
  oder (durchVerzicht s v z) (durchVerhaeltnis s z verhaeltniswahrend rechtsformuebergreifend)

/-- Worüber der Vorstand den Aufsichtsrat stattdessen informieren muss. -/
inductive Information where
  | geplanteSpaltung
  /-- Arbeitsplätze, Bedingungen und Standorte. -/
  | folgenFuerArbeitnehmer
  deriving DecidableEq, Repr

/-- **§ 6 Abs 2 Satz 2 und 3, § 16a Abs 2:** Was muss der Vorstand dem Aufsichtsrat sofort mitteilen, wenn dieser nicht berichten soll? `vomBetriebsratEntsandt`: Im Aufsichtsrat sitzen Mitglieder nach § 110 ArbVG.
    * @key p6/abs2/satz2
    * @key p6/abs2/satz3
    * @key p16a/abs2 -/
def informieren (berichtetDerAufsichtsrat vomBetriebsratEntsandt : Bool) : List Information :=
  if berichtetDerAufsichtsrat then [] else .geplanteSpaltung :: (if vomBetriebsratEntsandt then [.folgenFuerArbeitnehmer] else [])

/-! ## Altes oder neues Recht (§ 19 Abs 5) -/

/-- **§ 19 Abs 5 Satz 2:** Rechnet das Modell mit den Regeln vom 1. August 2011? `bereitgestellt`: der Tag, an dem die Unterlagen bereitgestellt oder übersendet wurden. Vor diesem Datum gilt altes Recht: kein Ergebnis. Ist der Tag nicht angegeben, kommt statt des Ergebnisses `unbekannt` heraus.
    * @key p19/abs5/satz2 -/
def nachNeuemRecht {α : Type} (bereitgestellt : Option KalenderTag) (unbekannt : α) (ergebnis : Option α) : Option α :=
  match bereitgestellt with
  | none => ergebnis.map fun _ => unbekannt
  | some tag => if Datum.lt tag.1 ab2011 then none else ergebnis

/-! ## Der Spaltungsprüfer (§ 5) -/

/-- Wer den Prüfer bestellt. -/
inductive Organ where
  | aufsichtsrat
  | vorstand
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1 und 2:** Wer bestellt den Spaltungsprüfer?
    * @key p5/abs1
    * @key p5/abs2 -/
def bestellt (aufsichtsratVorhanden : Bool) : Organ := if aufsichtsratVorhanden then .aufsichtsrat else .vorstand

/-- Was im Prüfbericht steht. -/
inductive Prueferteil where
  | ergebnis
  /-- Erklärung, ob Umtauschverhältnis, Aufteilung und Barabfindung angemessen sind. -/
  | angemessenheit
  /-- Methoden der Bewertung, ihre Begründung, Ergebnisse und Gewichtung. -/
  | methoden
  deriving DecidableEq, Repr

/-- **§ 5 Abs 4:** Was muss der schriftliche Prüfbericht enthalten? Die Erklärung zur Angemessenheit samt Methoden verlangt das Gesetz nur, wenn die Anteile anders verteilt werden als bisher.
    * @key p5/abs4/satz1
    * @key p5/abs4/satz2
    * @key p5/abs4/satz3
    * @key p5/abs4/z1
    * @key p5/abs4/z2
    * @key p5/abs4/z3 -/
def pruefbericht (nichtVerhaeltniswahrend : Bool) : List Prueferteil := if nichtVerhaeltniswahrend then [.ergebnis, .angemessenheit, .methoden] else [.ergebnis]

/-! ## Veröffentlichung (§ 7 Abs 1 und 1a) -/

/-- Wie der Plan bekannt gemacht wurde. -/
inductive Bekanntmachung where
  /-- Beim Gericht am Sitz am Tag `eingereicht`; Hinweis darauf nach § 18 AktG veröffentlicht am Tag `hinweis`. -/
  | gericht (eingereicht hinweis : KalenderTag)
  /-- Plan und Hinweis in der Ediktsdatei. -/
  | ediktsdatei (veroeffentlicht : KalenderTag)
  deriving DecidableEq, Repr

/-- Ob der Aufsichtsrat die Spaltung geprüft hat, bevor der Plan bekannt gemacht wurde. -/
inductive Pruefungsstand where
  | geprueft
  | nichtGeprueft
  /-- Es gibt keinen Aufsichtsrat, wie oft bei einer GmbH, oder seine Prüfung entfällt (§ 6 Abs 2, § 16a). -/
  | nichtNoetig
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1 und 1a:** Ist der Plan richtig und mindestens einen Monat vor dem Beschluss bekannt gemacht? `rechteGenannt`: Der Hinweis nennt Gesellschaftern, Gläubigern und Betriebsrat ihre Rechte. `aufsichtsrat`: Er muss vorher geprüft haben, wenn der Plan bei Gericht eingereicht wird. Für die Ediktsdatei wiederholt das Gesetz das nicht; fehlt die Prüfung dort, ist es `offen`. `bereitgestellt`: siehe `nachNeuemRecht`. Beschluss vor August 2011: kein Ergebnis.
    * @key p7/abs1/satz1
    * @key p7/abs1/satz2
    * @key p7/abs1a/satz1 -/
def veroeffentlicht (k : Fristkalender) (beschluss : KalenderTag) (bereitgestellt : Option KalenderTag) (b : Bekanntmachung) (aufsichtsrat : Pruefungsstand) (rechteGenannt : Bool) : Option Wertung :=
  if Datum.lt beschluss.1 ab2011 then none
  else
    let vorher := AktG.HauptversammlungVerschmelzung221.einMonatVorher221a k beschluss
    nachNeuemRecht bereitgestellt .offen (some (und (ofBool rechteGenannt) (match b with
      | .gericht eingereicht hinweis => und (ofBool (aufsichtsrat != .nichtGeprueft)) (und (vorher eingereicht) (vorher hinweis))
      | .ediktsdatei tag => und (if aufsichtsrat = .nichtGeprueft then .offen else .ja) (vorher tag))))

/-! ## Unterlagen (§ 7 Abs 2 bis 6) -/

/-- Unterlagen vor dem Beschluss (§ 7 Abs 2 Z 1 bis 6). -/
inductive Unterlage where
  | spaltungsplan
  /-- Jahresabschlüsse und Lageberichte der letzten drei Jahre, allenfalls die Schlussbilanz. -/
  | abschluesse
  | zwischenbilanz
  | spaltungsbericht
  | pruefbericht
  | berichtDesAufsichtsrats
  deriving DecidableEq, Repr

/-- Wer Unterlagen haben will. -/
inductive Empfaenger where
  | gesellschafter
  /-- Gläubiger oder Betriebsrat. -/
  | glaeubigerOderBetriebsrat
  deriving DecidableEq, Repr

/-- **§ 7 Abs 2, 4, 5 und 6 Satz 1:** Welche Unterlagen bekommt diese Person? Gesellschafter alle, soweit sie zu erstellen waren. Gläubiger und Betriebsrat auf Verlangen gratis nur Plan und Bilanzen, und nur, wenn nicht ohnehin alles auf der Internetseite steht.
    * @key p7/abs2/satz1
    * @key p7/abs2/z1
    * @key p7/abs2/z2
    * @key p7/abs2/z4
    * @key p7/abs2/z5
    * @key p7/abs2/z6
    * @key p7/abs4/satz1
    * @key p7/abs5
    * @key p7/abs6/satz1 -/
def unterlagen (e : Empfaenger) (imInternet : Bool) (erstellt : List Unterlage) : List Unterlage :=
  match e with
  | .gesellschafter => erstellt
  | .glaeubigerOderBetriebsrat => if imInternet then [] else erstellt.filter fun u => [Unterlage.spaltungsplan, .abschluesse, .zwischenbilanz].contains u

/-- **§ 7 Abs 4 Satz 2:** Hat die GmbH die Unterlagen früh genug zur Post gegeben? Zwischen Absendung und Beschluss müssen mindestens 14 Tage liegen. Absendung vor August 2011 oder nach dem Beschluss: kein Ergebnis.
    * @key p7/abs4/satz2 -/
def versandRechtzeitig (k : Fristkalender) (post beschluss : KalenderTag) : Option Wertung :=
  if Datum.lt post.1 ab2011 || Datum.lt beschluss.1 post.1 then none else some (GmbHG.Verschmelzung96.beschlussRechtzeitig97 k post beschluss)

/-- **§ 7 Abs 2 Z 3 und Abs 3a:** Ist eine Zwischenbilanz nötig, soweit sie nicht nach § 16a entfällt? Wenn das letzte Geschäftsjahr bei Aufstellung des Plans länger als sechs Monate vorbei ist und es keinen Halbjahresfinanzbericht nach dem Börsegesetz gibt.
    * @key p7/abs2/z3
    * @key p7/abs3a/satz1
    * @key p7/abs3a/satz2 -/
def zwischenbilanzNoetig (geschaeftsjahrEnde plan : KalenderTag) (halbjahresfinanzbericht : Bool) : Option Bool :=
  AktG.HauptversammlungVerschmelzung221.zwischenbilanzNoetig221a geschaeftsjahrEnde plan halbjahresfinanzbericht

/-- **§ 7 Abs 2 Z 3:** Ist die Zwischenbilanz aktuell genug? Ihr Stichtag darf nicht vor dem ersten Tag des dritten Monats vor der Aufstellung des Plans liegen. `ausgeschlossen`: zu alt.
    * @key p7/abs2/z3 -/
def zwischenbilanzStichtag (plan stichtag : KalenderTag) : Option Ausgang := AktG.HauptversammlungVerschmelzung221.stichtagZwischenbilanz221a plan stichtag

/-- **§ 7 Abs 6 Satz 2 und 3:** Muss der Vorstand die Versammlung informieren? Den Plan muss er immer erläutern; darüber hinaus über jede wesentliche Änderung von Vermögen oder Ertrag seit dem Plan.
    * @key p7/abs6/satz2
    * @key p7/abs6/satz3 -/
def unterrichten (wesentlicheAenderung : Wertung) : Ausgang := folgeWenn wesentlicheAenderung

/-! ## Beispiele und Sätze -/

/-- **§§ 4 bis 6, 16a, 17:** Ein Verzicht im Protokoll genügt für Bericht und Prüfung, nicht aber für den Aufsichtsrat. Bleibt die Beteiligung gleich, fällt bei neuen Gesellschaften alles weg. Bei bestehenden Gesellschaften ist das `offen`. -/
theorem spaltg_entbehrlich :
    entbehrlich .bericht .niederschrift .neueGesellschaften false false = .ja ∧ entbehrlich .pruefung .schriftlich .neueGesellschaften false false = .ja ∧ entbehrlich .aufsichtsrat .niederschrift .neueGesellschaften false false = .nein ∧
    entbehrlich .aufsichtsrat .schriftlich .neueGesellschaften false false = .nein ∧ entbehrlich .aufsichtsrat .gesonderteErklaerung .neueGesellschaften false false = .ja ∧ entbehrlich .bericht .keiner .neueGesellschaften false false = .nein ∧
    entbehrlich .bericht .keiner (.bestehende true true) true false = .offen ∧ entbehrlich .pruefung .keiner .neueGesellschaften true true = .nein ∧ entbehrlich .pruefung .keiner .neueGesellschaften true false = .ja ∧
    entbehrlich .pruefung .niederschrift .neueGesellschaften true true = .ja ∧ entbehrlich .bericht .keiner .neueGesellschaften true true = .ja := by
  decide

/-- **§ 17 Z 5 Satz 2:** Ist eine AG beteiligt, genügt es nicht, wenn nur die Gesellschafter der übertragenden Gesellschaft verzichten. Sind nur GmbH beteiligt, ist das `offen`. Verzichten alle überall, entfallen Bericht und Prüfung. -/
theorem spaltg_verzicht_aller :
    entbehrlich .bericht .niederschrift (.bestehende true false) false false = .nein ∧ entbehrlich .pruefung .schriftlich (.bestehende true false) false false = .nein ∧
    entbehrlich .bericht .niederschrift (.bestehende true true) false false = .ja ∧ entbehrlich .pruefung .schriftlich (.bestehende false true) false false = .ja ∧
    entbehrlich .bericht .niederschrift (.bestehende false false) false false = .offen ∧ entbehrlich .bericht .keiner (.bestehende false true) false false = .nein ∧
    entbehrlich .aufsichtsrat .gesonderteErklaerung (.bestehende true false) false false = .ja := by
  decide

/-- **§ 16a Abs 1:** Bleiben alle überall gleich beteiligt und wechselt die Rechtsform nicht, entfällt bei neuen Gesellschaften jeder der vier Schritte ohne Verzicht. -/
theorem spaltg_verhaeltniswahrend (s : Schritt) (v : Verzicht) : entbehrlich s v .neueGesellschaften true false = .ja := by
  cases s <;> cases v <;> decide

/-- **§ 7 Abs 2 Z 3:** Werden die Anteile anders verteilt, hilft bei der Zwischenbilanz kein Verzicht. -/
theorem spaltg_zwischenbilanz_kein_verzicht (v : Verzicht) (z : Ziel) (r : Bool) : entbehrlich .zwischenbilanz v z false r = .nein := by
  cases z <;> rfl

/-- **§ 6 Abs 2, § 16a Abs 2:** Berichtet der Aufsichtsrat nicht, muss er wenigstens informiert werden, bei Mitgliedern vom Betriebsrat auch über die Folgen für die Beschäftigten. -/
theorem spaltg_information :
    informieren false true = [.geplanteSpaltung, .folgenFuerArbeitnehmer] ∧ informieren false false = [.geplanteSpaltung] ∧ informieren true true = [] ∧ unterrichten .ja = .besteht ∧ unterrichten .nein = .nichtGeregelt ∧ unterrichten .offen = .offen := by
  decide

/-- **§ 5:** Gibt es keinen Aufsichtsrat, bestellt der Vorstand den Prüfer selbst. -/
theorem spaltg_pruefer : bestellt false = .vorstand ∧ bestellt true = .aufsichtsrat ∧ pruefbericht true = [.ergebnis, .angemessenheit, .methoden] ∧ pruefbericht false = [.ergebnis] := by
  decide

/-- **§ 7 Abs 1 und 1a:** Für einen Beschluss am Donnerstag, 30. April 2026, muss der Plan spätestens am Montag, 30. März 2026, bekannt gemacht sein, bei Gericht samt dem Hinweis. -/
theorem spaltg_veroeffentlichung :
    let bekannt := veroeffentlicht (argKalender .offen) (kt 2026 4 30) (some (kt 2026 3 30))
    bekannt (.ediktsdatei (kt 2026 3 30)) .geprueft true = some .ja ∧ bekannt (.ediktsdatei (kt 2026 3 31)) .geprueft true = some .nein ∧
    bekannt (.gericht (kt 2026 3 30) (kt 2026 3 30)) .geprueft true = some .ja ∧ bekannt (.gericht (kt 2026 3 30) (kt 2026 3 31)) .geprueft true = some .nein ∧
    bekannt (.gericht (kt 2026 3 31) (kt 2026 3 30)) .geprueft true = some .nein ∧ bekannt (.ediktsdatei (kt 2026 3 30)) .geprueft false = some .nein := by
  decide +kernel

/-- **§ 7 Abs 1:** Hat der Aufsichtsrat vor der Einreichung bei Gericht nicht geprüft, genügt sie nicht. Eine GmbH ohne Aufsichtsrat betrifft das nicht. -/
theorem spaltg_aufsichtsrat_zuerst :
    let bekannt := veroeffentlicht (argKalender .offen) (kt 2026 4 30) (some (kt 2026 3 30))
    bekannt (.gericht (kt 2026 3 30) (kt 2026 3 30)) .nichtGeprueft true = some .nein ∧ bekannt (.gericht (kt 2026 3 30) (kt 2026 3 30)) .nichtNoetig true = some .ja ∧
    bekannt (.ediktsdatei (kt 2026 3 30)) .nichtGeprueft true = some .offen ∧ bekannt (.ediktsdatei (kt 2026 3 30)) .nichtNoetig true = some .ja := by
  decide +kernel

/-- **§ 19 Abs 5 Satz 2:** Wurden die Unterlagen im Juli 2011 bereitgestellt, gilt für den Beschluss im September noch altes Recht. Fehlt dieser Tag, bleibt das Ergebnis `offen`. -/
theorem spaltg_altes_recht :
    let bekannt := fun beschluss bereitgestellt => veroeffentlicht (argKalender .offen) beschluss bereitgestellt (.ediktsdatei (kt 2011 7 1)) .geprueft true
    bekannt (kt 2011 9 1) (some (kt 2011 7 31)) = none ∧ bekannt (kt 2011 9 1) (some (kt 2011 8 1)) = some .ja ∧ bekannt (kt 2011 9 1) none = some .offen ∧
    bekannt (kt 2011 8 1) (some (kt 2011 8 1)) = some .ja ∧ bekannt (kt 2011 7 31) none = none := by
  decide +kernel

/-- **§ 7 Abs 2 und 5:** Gläubiger bekommen Plan und Bilanzen, aber nicht die Berichte. Steht alles im Internet, müssen sie dort nachsehen. -/
theorem spaltg_unterlagen :
    unterlagen .glaeubigerOderBetriebsrat false [.spaltungsplan, .abschluesse, .zwischenbilanz, .spaltungsbericht, .pruefbericht, .berichtDesAufsichtsrats] = [.spaltungsplan, .abschluesse, .zwischenbilanz] ∧
    unterlagen .glaeubigerOderBetriebsrat true [.spaltungsplan, .abschluesse] = [] ∧ unterlagen .gesellschafter true [.spaltungsplan, .pruefbericht] = [.spaltungsplan, .pruefbericht] := by
  decide

/-- **§ 7 Abs 4:** Gehen die Unterlagen am Montag, 2. März 2026, zur Post, ist ein Beschluss am 18. März früh genug, am 13. März zu früh. -/
theorem spaltg_versand :
    versandRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2026 3 18) = some .ja ∧ versandRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2026 3 13) = some .nein ∧ versandRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2026 3 16) = some .offen ∧
    versandRechtzeitig (argKalender .offen) (kt 2011 7 31) (kt 2011 9 1) = none ∧ versandRechtzeitig (argKalender .offen) (kt 2011 8 1) (kt 2011 9 1) = some .ja ∧
    versandRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2026 3 1) = none ∧ versandRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2026 3 2) = some .nein := by
  decide +kernel

/-- **§ 7 Abs 2 Z 3 und Abs 3a:** Das Geschäftsjahr endet am 31. Dezember 2025. Wird der Plan am 1. Juli 2026 aufgestellt, braucht es eine Zwischenbilanz, am 30. Juni noch nicht. Ihr Stichtag darf dann nicht vor dem 1. April 2026 liegen. -/
theorem spaltg_zwischenbilanz :
    zwischenbilanzNoetig (kt 2025 12 31) (kt 2026 7 1) false = some true ∧ zwischenbilanzNoetig (kt 2025 12 31) (kt 2026 6 30) false = some false ∧ zwischenbilanzNoetig (kt 2025 12 31) (kt 2026 7 1) true = some false ∧
    zwischenbilanzStichtag (kt 2026 7 1) (kt 2026 4 1) = some .nichtGeregelt ∧ zwischenbilanzStichtag (kt 2026 7 1) (kt 2026 3 31) = some .ausgeschlossen ∧ zwischenbilanzNoetig (kt 2016 12 31) (kt 2018 1 2) false = none := by
  decide +kernel

end AustrianLawLean.SpaltG.Vorbereitung
