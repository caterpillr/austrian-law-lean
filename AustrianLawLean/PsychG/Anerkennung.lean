import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.PsychG.Berufsliste

/-!
# Anerkennung ausländischer Qualifikationen in Gesundheitspsychologie und Klinischer Psychologie (§§ 12a bis 12g, 12i PlG 2013)

Fassung: RIS, geltende Fassung am 27. Dezember 2026. BGBl. I Nr. 182/2013 (PlG 2013), Gesetzesnummer `20008552`.
Dokumentnummern: § 12a (`NOR40261883`), § 12b (`NOR40261884`), § 12c (`NOR40261885`), § 12d (`NOR40261886`), § 12e
(`NOR40261887`), § 12f (`NOR40261888`), § 12g (`NOR40261889`), § 12i (`NOR40261891`); dazu § 12 (`NOR40155198`) und § 50
(`NOR40271123`), § 51 (`NOR40261899`). Die §§ 12h und 12j stehen in `PsychG.Dienstleistung`.

## Geltungsbeginn

Die §§ 12a bis 12j traten in der Fassung BGBl. I Nr. 49/2024 mit 1. Jänner 2025 in Kraft (§ 50 Abs 9). Die Funktionen
mit einem Tag geben für frühere Tage `none`. Das Recht davor ist nicht gelesen. § 49a betrifft nur anhängige Verfahren
nach den §§ 21a, 21b, 30a und 30b; eine Übergangsregel für Anerkennungsanträge, die am 1. Jänner 2025 anhängig waren,
steht in den gelesenen §§ 48, 49a und 50 nicht. Für sie sagt das Modell nichts. Nach § 51 traten das
EWR-Psychologengesetz (BGBl. I Nr. 113/1999) und die EWR-Psychologenverordnung mit Ablauf des 31. Dezember 2024
außer Kraft; beide sind nicht gelesen.

## Wortlaut (Auszug)

* **§ 12a Abs 2 Satz 2:** „Die Wahl zwischen dem Anpassungslehrgang und der Eignungsprüfung steht dem Antragsteller
  (der Antragstellerin) zu, sofern das Niveau der Ausbildung im Herkunftsstaat des Antragstellers (der
  Antragstellerin) dem Art. 11 Buchstabe c, d oder e der Richtlinie 2005/36/EG entspricht.“
* **§ 12a Abs 6:** „Personen, die nicht Staatsangehörige eines Mitgliedstaates der EU oder einer sonstigen
  Vertragspartei des EWR-Abkommens oder der Schweizerischen Eidgenossenschaft sind, sind Staatsangehörigen eines
  Mitgliedstaates der EU oder einer sonstigen Vertragspartei des EWR-Abkommens in Bezug auf die Anwendung der
  Richtlinie 2005/36/EG gleichgestellt.“
* **§ 12b Abs 3 Satz 2:** „Die Entscheidung über die Anerkennung hat innerhalb von vier Monaten ab Einlangen der
  vollständigen erforderlichen Dokumente beim einheitlichen Ansprechpartner oder der für das Gesundheitswesen
  zuständigen Bundesministerin bzw. dem für das Gesundheitswesen zuständigen Bundesminister zu erfolgen.“
* **§ 12b Abs 5 (Auszug):** „Unterbleibt ein Antrag auf Fortsetzung des Verfahrens, ist das Anerkennungsverfahren
  nach Ablauf von zwei Jahren ab Einbringung des Aussetzungsantrags ohne weiteres Verfahren formlos einzustellen.“
* **§ 12e Abs 1 Satz 2:** „Ein Anpassungslehrgang oder eine Eignungsprüfung, die mit „nicht bestanden“ beurteilt
  wird, darf höchstens zweimal wiederholt werden.“

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "PlG 2013 §12a"` (Justiz und Vwgh, Rechtssätze; Vwgh, BVwG und
LVwG, Entscheidungstexte) und `"Psychologengesetz 2013"` (Vwgh, Rechtssätze): je 0 Treffer.

## Befunde

* **Beim Nachweis entscheidet die Staatsangehörigkeit nicht (ausgewiesen):** § 12a Abs 1 nennt Staatsangehörige
  der EU, des EWR und der Schweiz, Abs 6 stellt alle anderen gleich.
* **Drei Antritte zur Ausgleichsmaßnahme, vier zur Abschlussprüfung (`antritte_genau_drei`, `ein_antritt_weniger`):**
  § 12e Abs 1 erlaubt höchstens zwei Wiederholungen, § 12 Abs 7 bei der Abschlussprüfung drei.
* **Die Erfüllung der Ausgleichsmaßnahme berechtigt noch nicht (ausgewiesen):** Die
  Berechtigung entsteht erst mit der Eintragung in die Berufsliste (§ 12b Abs 6).
* **Beim Einheitlichen Ansprechpartner kann die Entscheidungsfrist später beginnen (`ansprechpartner_offen`):**
  § 12b Abs 3 rechnet ab dem Einlangen, Abs 4 verweist auf § 6 DLG, nach dessen Abs 4 Entscheidungsfristen später
  beginnen. Wo beides auseinandergeht, ist das Ergebnis `offen`.
* **Vertrauenswürdigkeit und Gesundheit: Nachweise höchstens drei Monate alt (`zeugnis_drei_monate`):** Bei
  Vorlage darf weder das ärztliche Zeugnis noch die Strafregisterbescheinigung älter sein.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 50 Abs 9 nennt „§§ 12a bis 12k“; die Gesamtfassung am 27. Dezember 2026 enthält nach § 12j keinen § 12k. So steht
  es schon in BGBl. I Nr. 49/2024 (Novellierungsanordnung 27; Novellierungsanordnung 9 fügt nur §§ 12a bis 12j ein).
* § 12f Abs 2 Z 2 lautet „deutschsprachiges Hochschulstudium in einer der angeführten Sprachen“; eine Aufzählung von
  Sprachen geht nicht voraus. Das Modell führt die Ziffer als Tatsache.
* § 12a Abs 1 verlangt das Niveau (Art 11 ohne lit. a) für die Nachweise des Abs 1; ob es auch für die nach Abs 5 und
  7 gleichgestellten Nachweise gilt, sagt der Text nicht. Das Modell antwortet dort bei Niveau a mit `offen`.
* § 12a Abs 2 Satz 2 sagt nicht, wer bei Niveau b zwischen Lehrgang und Prüfung wählt: `wahlrechtAntragsteller` gibt
  dort `none`.

## Annahmen

§ 6 Abs 4 Dienstleistungsgesetz ist in der Fassung des RIS-Dokuments NOR40202675 gelesen.

Die Praxiszeiten gehen in vollen Monaten ein. Nach Abs 7 ist Teilzeit in Vollzeit umgerechnet; Abs 5 sagt zur Teilzeit
nichts, dort ist sie `offen`. Bei Höchstfristen der Behörde und beim Höchstalter von Nachweisen ist offen, ob ein
rechnerisches Ende an einem freien Tag auf den nächsten Werktag rückt (*Lesart* nach § 33 Abs 2 AVG und Gegenlesart).
Die Frist des Antragstellers zur Fortsetzung (§ 12b Abs 5) rückt nach § 33 Abs 2 AVG. Ob die Entscheidungsfrist
während einer Aussetzung läuft, sagt § 12b nicht.

## Nicht modelliert

* Die Prüfung, ob eine Berufsqualifikation der Richtlinie 2005/36/EG entspricht und welches Niveau sie hat, das
  Sachverständigengutachten: Wertungen oder Eingaben.
* Die Folge, wenn über den Antrag nicht fristgerecht entschieden wird (§ 12b Abs 3): Säumnisbeschwerde nach § 8 Abs 1
  VwGVG; `entscheidungRechtzeitig` sagt nur, ob die Höchstfrist eingehalten ist, nicht, was dann zu tun ist.
* @nicht-modelliert 20008552/p12/abs1-4: Prüfungen und Nachweise der Ausbildung im Inland.
* @nicht-modelliert 20008552/p12/abs5-6: Abschlussprüfung und Prüfungskommission.
* @nicht-modelliert 20008552/p12/abs8-10: Öffentlichkeit, Zertifikat und Wechsel der Einrichtung.
* @nicht-modelliert 20008552/p50/abs1-8: Vollziehung und Inkrafttreten anderer Bestimmungen.
* @nicht-modelliert 20008552/p50/abs10: Inkrafttreten des § 43 Abs 2.
* @nicht-modelliert 20008552/p12b/abs5/satz2: Fortsetzung auf Antrag; die Folge des Unterbleibens steht in `einzustellen`.
* @nicht-modelliert 20008552/p12b/abs7/satz2: Unterrichtung und Antrag auf Überprüfung der Meldung.
* @nicht-modelliert 20008552/p12b/abs7/satz3: Richtigstellung einer rechtswidrigen Meldung, ohne weitere Voraussetzung.
* @nicht-modelliert 20008552/p12c/abs1/z2: Zusatzausbildung, „sofern dies fachlich erforderlich ist“: eine Wertung ohne weitere Folge.
* @nicht-modelliert 20008552/p12d/abs1: Umschreibung der Eignungsprüfung.
* @nicht-modelliert 20008552/p51/t1: Außerkrafttreten des früheren Rechts.
* Strafen: § 47 Abs 4 nennt § 6 Abs 5, die §§ 20, 29 und 31 bis 39 und Verordnungen, nicht die §§ 12a bis 12j. Ob eine
  Verletzung der §§ 12g oder 12h sonst strafbar ist (etwa nach § 47 Abs 1), ist nicht modelliert (`PsychG.Strafen`).
* @nicht-modelliert 20008552/p12b/abs2: Schriftlichkeit, elektronische Einbringung und beglaubigte Kopien: Form.
* @nicht-modelliert 20008552/p12b/abs8: Amtshilfe.
* @nicht-modelliert 20008552/p12e/abs2: Bestätigung der Ausbildungseinrichtung mit Unterschrift und Stampiglie.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12a bis 12g, 12i Psychologengesetz 2013 (Anerkennung ausländischer Qualifikationen) | `ansprechpartner_offen`, `antritte_genau_drei`, `einstellung_beispiele_plg12`, `zeugnis_drei_monate`

namespace AustrianLawLean.PsychG.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-- § 50 Abs 9: Inkrafttreten der §§ 12a bis 12j (der Tag der Fassung BGBl. I Nr. 49/2024).
@key 20008552/p50/abs9 -/
def inkraft : Datum := PsychG.Berufsliste.inkraft2025

/-- Die Buchstaben des Art 11 der Richtlinie 2005/36/EG, die § 12a nennt. -/
inductive Niveau where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Staat, aus dem ein Nachweis kommt. -/
inductive Staat where
  /-- Mitgliedstaat der EU, Vertragspartei des EWR-Abkommens oder Schweiz. -/
  | euEwrCh
  | drittstaat
  deriving DecidableEq, Repr

/-- § 12a Abs 1, 5 und 7: woher der Nachweis kommt. -/
inductive Nachweis where
  /-- Abs 1: Nachweis für den reglementierten Beruf, ausgestellt in der EU, im EWR oder in der Schweiz. -/
  | ewr
  /-- Abs 5: Drittlanddiplom. `berechtigt`: in einem Staat der EU, des EWR oder der Schweiz zur Ausübung berechtigt;
  `monatePraxis`: dort bescheinigte rechtmäßige Ausübung in vollen Monaten; `teilzeit`: ganz oder teilweise in
  Teilzeit (Abs 5 sagt dazu nichts). -/
  | drittland (berechtigt : Bool) (monatePraxis : Nat) (teilzeit : Bool)
  /-- Abs 7: Nachweis aus einem Staat, in dem der Beruf nicht reglementiert ist. `staat`: ob dieser Staat der EU, dem
  EWR oder der Schweiz angehört; `monatePraxis`: Ausübung dort in den zehn Jahren davor, in Monaten Vollzeit;
  `reglementierteAusbildung`: der Nachweis bestätigt eine reglementierte Ausbildung. -/
  | nichtReglementiert (staat : Staat) (monatePraxis : Nat) (reglementierteAusbildung : Bool)
  deriving DecidableEq, Repr

/-- Antragsteller und Nachweis. -/
structure Antrag where
  staatsangehoerigEwrCh : Bool
  nachweis : Nachweis
  niveau : Niveau
  deriving DecidableEq, Repr

/-- Gilt der Nachweis als Qualifikationsnachweis für die Anerkennung? Abs 1: Niveau b bis e. Abs 5: berechtigt und
mindestens drei Jahre Praxis in diesem Staat. Abs 7: mindestens ein Jahr Praxis in den letzten zehn Jahren oder
reglementierte Ausbildung. Ein gleichgestellter Nachweis mit Niveau a ist `offen` (*Lesart*). Abs 7 gilt nur für
Nachweise aus der EU, dem EWR oder der Schweiz; bei einem Drittstaat bleibt hier `offen` (dort kommen nur die anderen
Wege in Betracht, etwa Abs 5).
@key 20008552/p12a/abs1
@key 20008552/p12a/abs5
@key 20008552/p12a/abs7 -/
def nachweisGilt (a : Antrag) : Wertung :=
  match a.nachweis with
  | .ewr => Wertung.ofBool (a.niveau != .a)
  | .drittland berechtigt monate teilzeit =>
    if berechtigt && decide (36 ≤ monate) then (if teilzeit || a.niveau == .a then .offen else .ja) else .nein
  | .nichtReglementiert .drittstaat _ _ => .offen
  | .nichtReglementiert .euEwrCh monate reglementiert =>
    if reglementiert || decide (12 ≤ monate) then (if a.niveau = .a then .offen else .ja) else .nein

/-- § 12a Abs 1 und 6 am Tag `stichtag`; `none` vor dem 1. Jänner 2025. -/
def nachweisGiltAm (stichtag : Datum) (a : Antrag) : Option Wertung :=
  abStichtag inkraft stichtag (nachweisGilt a)

/-- § 12a Abs 6 (ausgewiesen): Die Staatsangehörigkeit ändert am Nachweis nichts.
@key 20008552/p12a/abs6 -/
theorem staatsangehoerigkeit_unerheblich (n : Nachweis) (niv : Niveau) :
    nachweisGilt ⟨true, n, niv⟩ = nachweisGilt ⟨false, n, niv⟩ := rfl

example : nachweisGilt ⟨false, .ewr, .d⟩ = .ja ∧ nachweisGilt ⟨true, .ewr, .d⟩ = .ja :=
  ⟨by decide, by decide⟩

/-- Die Grenzen: Niveau a, 35 und 36 Monate Praxis im Drittlandfall, 11 und 12 Monate bei unreglementiertem Beruf,
und der 31. Dezember 2024. -/
theorem nachweis_beispiele_plg12 :
    nachweisGilt ⟨true, .ewr, .a⟩ = .nein ∧ nachweisGilt ⟨true, .ewr, .b⟩ = .ja ∧
    nachweisGilt ⟨true, .drittland true 36 false, .d⟩ = .ja ∧ nachweisGilt ⟨true, .drittland true 35 false, .d⟩ = .nein ∧
    nachweisGilt ⟨true, .drittland false 120 false, .d⟩ = .nein ∧ nachweisGilt ⟨true, .drittland true 36 false, .a⟩ = .offen ∧
    nachweisGilt ⟨true, .drittland true 36 true, .d⟩ = .offen ∧
    nachweisGilt ⟨true, .nichtReglementiert .euEwrCh 12 false, .c⟩ = .ja ∧
    nachweisGilt ⟨true, .nichtReglementiert .euEwrCh 11 false, .c⟩ = .nein ∧
    nachweisGilt ⟨true, .nichtReglementiert .euEwrCh 0 true, .c⟩ = .ja ∧
    nachweisGilt ⟨true, .nichtReglementiert .euEwrCh 0 true, .a⟩ = .offen ∧
    nachweisGilt ⟨true, .nichtReglementiert .drittstaat 120 true, .c⟩ = .offen ∧
    nachweisGiltAm ⟨2025, 1, 1⟩ ⟨true, .ewr, .d⟩ = some .ja ∧
    nachweisGiltAm ⟨2024, 12, 31⟩ ⟨true, .ewr, .d⟩ = none := by decide

/-- § 12a Abs 3: Ein Unterschied ist wesentlich, wenn Kenntnisse, Fertigkeiten und Kompetenzen eine wesentliche
Voraussetzung der Berufsausübung sind und die Ausbildung darin inhaltlich wesentlich abweicht.
@key 20008552/p12a/abs3 -/
def wesentlicherUnterschied (wesentlicheVoraussetzung inhaltlichAbweichend : Wertung) : Wertung :=
  Wertung.und wesentlicheVoraussetzung inhaltlichAbweichend

example : wesentlicherUnterschied .ja .ja = .ja ∧ wesentlicherUnterschied .nein .ja = .nein ∧
    wesentlicherUnterschied .ja .nein = .nein ∧ wesentlicherUnterschied .offen .ja = .offen := by decide

/-- § 12a Abs 2 und 4: was für die Ausgleichsmaßnahme zählt. -/
structure Vergleich where
  /-- Z 1: Die Ausbildung deckt wesentlich andere Inhalte ab als die österreichische (wesentlich: Abs 3). -/
  wesentlichAndereInhalte : Wertung
  /-- Z 2 erster Teil: Der Beruf umfasst hier reglementierte Tätigkeiten, die im Herkunftsstaat nicht dazugehören. -/
  taetigkeitenFehlenDort : Bool
  /-- Z 2 zweiter Teil: Die dafür verlangte Ausbildung weicht in Inhalten wesentlich ab. -/
  abweichungDafuer : Wertung
  /-- Abs 4: Berufspraxis oder lebenslanges Lernen, von einer einschlägigen Stelle formell anerkannt, gleicht den
  Unterschied ganz aus. -/
  ausgeglichen : Wertung
  /-- Abs 4 Satz 1: Die Vorschreibung wahrt die Verhältnismäßigkeit. -/
  verhaeltnismaessig : Wertung

/-- § 12a Abs 2 und 4: Ist die Anerkennung an einen Anpassungslehrgang oder eine Eignungsprüfung zu knüpfen?
@key 20008552/p12a/abs2/satz1
@key 20008552/p12a/abs2/z1
@key 20008552/p12a/abs2/z2
@key 20008552/p12a/abs4 -/
def massnahmeNoetig (v : Vergleich) : Wertung :=
  Wertung.und
    (Wertung.oder v.wesentlichAndereInhalte
      (Wertung.und (Wertung.ofBool v.taetigkeitenFehlenDort) v.abweichungDafuer))
    (Wertung.und (Wertung.nicht v.ausgeglichen) v.verhaeltnismaessig)

/-- Gleicht die anerkannte Praxis den Unterschied aus, entfällt die Maßnahme. -/
theorem ausgeglichen_keine_massnahme (v : Vergleich) (h : v.ausgeglichen = .ja) : massnahmeNoetig v = .nein := by
  simp only [massnahmeNoetig, h]
  cases Wertung.oder v.wesentlichAndereInhalte
      (Wertung.und (Wertung.ofBool v.taetigkeitenFehlenDort) v.abweichungDafuer) <;>
    cases v.verhaeltnismaessig <;> rfl

example : massnahmeNoetig ⟨.ja, false, .nein, .nein, .ja⟩ = .ja ∧ massnahmeNoetig ⟨.nein, false, .ja, .nein, .ja⟩ = .nein ∧
    massnahmeNoetig ⟨.nein, true, .ja, .nein, .ja⟩ = .ja ∧ massnahmeNoetig ⟨.nein, true, .nein, .nein, .ja⟩ = .nein ∧
    massnahmeNoetig ⟨.ja, false, .nein, .ja, .ja⟩ = .nein ∧ massnahmeNoetig ⟨.ja, false, .nein, .offen, .ja⟩ = .offen ∧
    massnahmeNoetig ⟨.offen, false, .nein, .nein, .ja⟩ = .offen ∧
    massnahmeNoetig ⟨.ja, false, .nein, .nein, .nein⟩ = .nein ∧
    massnahmeNoetig ⟨.ja, false, .nein, .nein, .offen⟩ = .offen := by decide

/-- § 12a Abs 2 Satz 2: Wählt der Antragsteller zwischen Lehrgang und Prüfung? Bei Niveau c, d und e ja; sonst sagt
der Text nichts (`none`).
@key 20008552/p12a/abs2/s1/satz1 -/
def wahlrechtAntragsteller : Niveau → Option Bool
  | .c | .d | .e => some true
  | .a | .b => none

example : wahlrechtAntragsteller .c = some true ∧ wahlrechtAntragsteller .d = some true ∧
    wahlrechtAntragsteller .e = some true ∧ wahlrechtAntragsteller .b = none ∧
    wahlrechtAntragsteller .a = none := by decide

/-- § 12a Abs 2 Satz 1: Der Anpassungslehrgang dauert höchstens drei Jahre.
@key 20008552/p12a/abs2/satz1 -/
def lehrgangHoechstdauerEingehalten (monate : Nat) : Bool := decide (monate ≤ 36)

example : lehrgangHoechstdauerEingehalten 36 = true ∧ lehrgangHoechstdauerEingehalten 37 = false := by decide

/-! ## Unterlagen und Fristen (§ 12b) -/

/-- § 12b Abs 1 Z 1 bis 6: die Nachweise zum Antrag. -/
structure Unterlagen where
  staatsangehoerigkeit : Bool
  /-- Z 2: Qualifikationsnachweis, Berufsberechtigung im Herkunftsstaat und gegebenenfalls Berufserfahrung. -/
  qualifikationUndBerechtigung : Bool
  gesundheit : Bool
  vertrauenswuerdigkeit : Bool
  keineUntersagung : Bool
  wohnsitzOderZustellbevollmaechtigter : Bool

/-- § 12b Abs 1: Sind alle Nachweise vorgelegt?
@key 20008552/p12b/abs1 -/
def vollstaendig (u : Unterlagen) : Bool :=
  u.staatsangehoerigkeit && u.qualifikationUndBerechtigung && u.gesundheit && u.vertrauenswuerdigkeit &&
    u.keineUntersagung && u.wohnsitzOderZustellbevollmaechtigter

/-- Ein vollständiger Satz von Nachweisen. -/
def musterUnterlagen : Unterlagen := ⟨true, true, true, true, true, true⟩

example : vollstaendig musterUnterlagen = true ∧ vollstaendig { musterUnterlagen with gesundheit := false } = false ∧
    vollstaendig { musterUnterlagen with staatsangehoerigkeit := false } = false ∧
    vollstaendig { musterUnterlagen with qualifikationUndBerechtigung := false } = false ∧
    vollstaendig { musterUnterlagen with vertrauenswuerdigkeit := false } = false ∧
    vollstaendig { musterUnterlagen with keineUntersagung := false } = false ∧
    vollstaendig { musterUnterlagen with wohnsitzOderZustellbevollmaechtigter := false } = false := by decide

/-- Ende einer Frist von `monate` Monaten ab `beginn` mit der Verschiebung nach §§ 32, 33 AVG. -/
def behoerdenfrist (beginn : Datum) (monate : Nat) : Fristende.Ende :=
  Fristende.Regel.avg33.ende Fristende.argKalender (beginn.plusMonate monate).toTag

/-- Höchstfrist der Behörde: `ja` bis zum rechnerischen Ende, `nein` nach dem nach § 33 Abs 2 AVG verschobenen,
dazwischen offen (*Lesart* und Gegenlesart). -/
def hoechstfrist (beginn : Datum) (monate : Nat) (tag : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (beginn.plusMonate monate) tag

/-- § 12b Abs 3 Satz 1: Empfangsbestätigung und Mitteilung fehlender Unterlagen binnen eines Monats ab `einlangen`.
`none` vor dem 1. Jänner 2025 und vor dem Einlangen.
@key 20008552/p12b/abs3/satz1 -/
def bestaetigungRechtzeitig (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt tag einlangen then none else
  abStichtag inkraft einlangen (hoechstfrist einlangen 1 tag)

/-- § 12b Abs 3 Satz 2 und 3: Die Entscheidung hat binnen vier Monaten ab Einlangen der vollständigen Dokumente zu
erfolgen; ein Verlangen beglaubigter Kopien verschiebt diesen Beginn nicht. Wurde beim Einheitlichen Ansprechpartner
eingebracht, ist `beginnNachDlg` der Tag, mit dem nach § 6 Abs 4 DLG (über § 12b Abs 4) die Frist beginnt; wo das
Ergebnis davon abhängt, ist es `offen`. `ausgesetzt`: Das Verfahren wurde nach Abs 5 ausgesetzt; wie die Frist dann
läuft, sagt § 12b nicht: Nach dem Ende der nicht ausgesetzten Frist ist das Ergebnis `offen`; innerhalb
dieser Frist `ja` (Annahme: eine Aussetzung verkürzt die Frist nicht). `none` vor dem 1. Jänner 2025 und vor dem Einlangen.
@key 20008552/p12b/abs3/satz2
@nicht-modelliert 20008552/p12b/abs3/satz3: ohne eigene Rechenfolge, der Beginn bleibt `vollstaendigAm`
@key 20008552/p12b/abs4 -/
def entscheidungRechtzeitig (vollstaendigAm : Datum) (ausgesetzt : Bool) (beginnNachDlg : Option Datum) (tag : Datum) :
    Option Wertung :=
  if Datum.lt tag vollstaendigAm then none else
  let direkt := hoechstfrist vollstaendigAm 4 tag
  let ergebnis := match beginnNachDlg with
    | none => direkt
    | some b =>
      let spaeter := hoechstfrist (if Datum.lt vollstaendigAm b then b else vollstaendigAm) 4 tag
      if direkt = spaeter then direkt else .offen
  abStichtag inkraft vollstaendigAm (if ausgesetzt && ergebnis != .ja then .offen else ergebnis)

/-- Grenzen: Vollständig am 2. Februar 2026, vier Monate bis Dienstag, 2. Juni; vollständig am 3. Jänner 2026 endet die
Frist rechnerisch am Sonntag, 3. Mai. -/
theorem fristen_beispiele_plg12 :
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ false none ⟨2026, 6, 2⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ false none ⟨2026, 6, 3⟩ = some .nein ∧
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ true none ⟨2026, 6, 2⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ true none ⟨2026, 6, 3⟩ = some .offen ∧
    entscheidungRechtzeitig ⟨2026, 1, 3⟩ false none ⟨2026, 5, 3⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 1, 3⟩ false none ⟨2026, 5, 4⟩ = some .offen ∧
    entscheidungRechtzeitig ⟨2026, 1, 3⟩ false none ⟨2026, 5, 5⟩ = some .nein ∧
    bestaetigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    bestaetigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    entscheidungRechtzeitig ⟨2024, 12, 31⟩ false none ⟨2025, 1, 2⟩ = none := by decide +kernel

/-- Vollständig am 2. Februar 2026 beim Einheitlichen Ansprechpartner, Beginn nach § 6 Abs 4 DLG am 5. Februar: Am
3. Juni ist offen, ob die Frist um ist; nach dem 5. Juni ist sie es nach beiden Lesarten. -/
theorem ansprechpartner_offen :
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ false (some ⟨2026, 2, 5⟩) ⟨2026, 6, 2⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ false (some ⟨2026, 2, 5⟩) ⟨2026, 6, 3⟩ = some .offen ∧
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ false (some ⟨2026, 2, 5⟩) ⟨2026, 6, 8⟩ = some .nein := by decide +kernel

/-- § 12b Abs 5 Satz 1: Erfordern wesentliche Unterschiede Ausgleichsmaßnahmen, ist der Antragsteller berechtigt, die
Aussetzung zu beantragen.
@key 20008552/p12b/abs5/satz1 -/
def aussetzungBeantragbar (v : Vergleich) : Wertung := massnahmeNoetig v

/-- § 12b Abs 5 Satz 3: War das Verfahren länger als sechs Monate ausgesetzt, sind beim Antrag auf Fortsetzung neue
Nachweise zur Gesundheit und Vertrauenswürdigkeit (Z 3, 4) vorzulegen und bei Änderungen die zur Staatsangehörigkeit
und zur Untersagung (Z 1, 5), jeweils zusätzlich zu den ergänzenden Qualifikationsnachweisen und Nachweisen über
Berufserfahrung. Sechs Monate sind Zeitablauf und werden nicht verschoben (*Lesart*; Gegenlesart: § 33
Abs 2 AVG). `none` bei unmöglicher Reihenfolge und bei Aussetzung vor dem 1. Jänner 2025.
@key 20008552/p12b/abs5/satz3 -/
def neueNachweiseNoetig (ausgesetztAm fortsetzungAm : Datum) : Option Bool :=
  if Datum.lt fortsetzungAm ausgesetztAm || Datum.lt ausgesetztAm inkraft then none else
  some (Datum.lt (ausgesetztAm.plusMonate 6) fortsetzungAm)

/-- § 12b Abs 5 Satz 3 Z 1 und 2: Sind die Zusatznachweise erfüllt, die dieser Satz verlangt? Nach einer Aussetzung bis
sechs Monate verlangt er keine; `true` heißt dann nicht, dass der Antrag im Übrigen vollständig ist. `gesundheitUndVertrauen` nach Z 1 immer, `aktualisiert` nach
Z 2 nur bei Änderungen.
@key 20008552/p12b/abs5/satz3
@key 20008552/p12b/abs5/z1
@key 20008552/p12b/abs5/z2
@key 20008552/p12b/abs5/s1/satz1 -/
def zusatznachweiseErfuellt (lang geaendert ergaenzendeNachweise gesundheitUndVertrauen aktualisiert : Bool) : Bool :=
  !lang || (ergaenzendeNachweise && gesundheitUndVertrauen && (!geaendert || aktualisiert))

example : neueNachweiseNoetig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some false ∧
    neueNachweiseNoetig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some true ∧
    neueNachweiseNoetig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    zusatznachweiseErfuellt true false true true false = true ∧ zusatznachweiseErfuellt true true true true false = false ∧
    zusatznachweiseErfuellt true true true true true = true ∧ zusatznachweiseErfuellt true false true false false = false ∧
    zusatznachweiseErfuellt false true true false false = true ∧
    zusatznachweiseErfuellt true false false true false = false ∧
    neueNachweiseNoetig ⟨2019, 1, 1⟩ ⟨2020, 1, 1⟩ = none := by decide +kernel

/-- § 12b Abs 5 Satz 4: Zwei Jahre ab Einbringung des Aussetzungsantrags; der Antrag auf Fortsetzung ist eine
Handlung, sein Ende rückt nach § 33 Abs 2 AVG. -/
def fortsetzungsfrist (aussetzungsantrag : Datum) : Fristende.Ende := behoerdenfrist aussetzungsantrag 24

/-- § 12b Abs 5 Satz 4: Ist das Verfahren am Tag `tag` formlos einzustellen? Ein Fortsetzungsantrag bis zum Fristende
verhindert das. `none` vor dem 1. Jänner 2025 und wenn der Fortsetzungsantrag oder der Tag `tag` vor dem
Aussetzungsantrag liegt.
@key 20008552/p12b/abs5/s1/satz2 -/
def einzustellen (aussetzungsantrag : Datum) (fortsetzungsantrag : Option Datum) (tag : Datum) : Option Wertung :=
  if Datum.lt tag aussetzungsantrag then none else
  match fortsetzungsantrag with
  | some f =>
    if Datum.lt f aussetzungsantrag then none else
    abStichtag inkraft aussetzungsantrag
      (Wertung.und (Wertung.nicht ((fortsetzungsfrist aussetzungsantrag).rechtzeitig f.toTag))
        (Wertung.nicht ((fortsetzungsfrist aussetzungsantrag).rechtzeitig tag.toTag)))
  | none =>
    abStichtag inkraft aussetzungsantrag (Wertung.nicht ((fortsetzungsfrist aussetzungsantrag).rechtzeitig tag.toTag))

/-- Aussetzung am 2. März 2026: eingestellt wird erst nach dem 2. März 2028, und nie, wenn rechtzeitig fortgesetzt
wird. -/
theorem einstellung_beispiele_plg12 :
    einzustellen ⟨2026, 3, 2⟩ none ⟨2028, 3, 2⟩ = some .nein ∧
    einzustellen ⟨2026, 3, 2⟩ none ⟨2028, 3, 3⟩ = some .ja ∧
    einzustellen ⟨2026, 3, 2⟩ (some ⟨2028, 3, 2⟩) ⟨2029, 1, 1⟩ = some .nein ∧
    einzustellen ⟨2026, 3, 2⟩ (some ⟨2028, 3, 3⟩) ⟨2029, 1, 1⟩ = some .ja ∧
    einzustellen ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) ⟨2029, 1, 1⟩ = none ∧
    einzustellen ⟨2024, 3, 2⟩ none ⟨2029, 1, 1⟩ = none ∧
    einzustellen ⟨2026, 3, 2⟩ none ⟨2026, 3, 1⟩ = none := by decide +kernel

/-- § 12b Abs 6: Die Berechtigung entsteht erst mit der Eintragung in die Berufsliste. Vorausgesetzt ist die
Anerkennung, und eine vorgeschriebene Ausgleichsmaßnahme muss nachgewiesen sein. `true` heißt nur, dass die
Berechtigung mit der Eintragung entstanden ist; spätere Entziehung oder Ruhen sind nicht geprüft.
@key 20008552/p12b/abs6 -/
def entstehungNachAnerkennung (anerkannt massnahmeVorgeschrieben massnahmeErfuellt eingetragen : Bool) : Bool :=
  anerkannt && (!massnahmeVorgeschrieben || massnahmeErfuellt) && eingetragen

/-- Ohne Eintragung besteht keine Berechtigung (ausgewiesen). -/
theorem ohne_eintragung_keine_berechtigung (a v m : Bool) : entstehungNachAnerkennung a v m false = false := by
  simp [entstehungNachAnerkennung]

example : entstehungNachAnerkennung true true true true = true ∧ entstehungNachAnerkennung true false false true = true ∧
    entstehungNachAnerkennung true true false true = false ∧ entstehungNachAnerkennung false false true true = false := by
  decide

/-- § 12b Abs 7 Satz 1: Wurden gefälschte Nachweise verwendet, ist binnen drei Tagen nach der rechtskräftigen
Entscheidung des ordentlichen Gerichts über das IMI zu informieren (Höchstfrist der Behörde).
@key 20008552/p12b/abs7/satz1 -/
def imiMeldungRechtzeitig (rechtskraft tag : Datum) : Option Wertung :=
  if Datum.lt tag rechtskraft then none else
  abStichtag inkraft rechtskraft
    (Fristende.rechtzeitigMitOderOhneVerschiebung (rechtskraft.plusTage 3) tag)

/-- Rechtskraft am Mittwoch, 1. April 2026: Der dritte Tag ist Samstag, 4. April; der Ostermontag, 6. April, ist frei. -/
example : imiMeldungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 4⟩ = some .ja ∧
    imiMeldungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 7⟩ = some .offen ∧
    imiMeldungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    imiMeldungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ = none := by decide +kernel

/-! ## Anpassungslehrgang und Eignungsprüfung (§§ 12c bis 12e) -/

/-- § 12c Abs 2: Zustimmung zum Lehrgang, wenn die Leistungen die Kompetenzen vermitteln (Z 1) und die anleitende
Person fachlich und pädagogisch geeignet ist (Z 2).
@key 20008552/p12c/abs2 -/
def zustimmungZuErteilen (vermitteltKompetenzen anleitungGeeignet : Wertung) : Wertung :=
  Wertung.und vermitteltKompetenzen anleitungGeeignet

/-- § 12c Abs 3 Satz 1 und Abs 4: Während des Lehrgangs nur Tätigkeiten mit unmittelbarem Zusammenhang mit den zu
erlernenden Kompetenzen und nur unselbständig unter Anleitung und Aufsicht.
@nicht-modelliert 20008552/p12c/abs1: die Funktion bildet nur die Abs 3 und 4 ab
@key 20008552/p12c/abs3/satz1
@key 20008552/p12c/abs4 -/
def taetigkeitImLehrgangErlaubt (unmittelbarerZusammenhang : Wertung) (unselbstaendig unterAnleitung : Bool) :
    Wertung :=
  Wertung.und unmittelbarerZusammenhang (Wertung.ofBool (unselbstaendig && unterAnleitung))

/-- § 12c Abs 3 Satz 2: Aufzeichnungen über die Tätigkeiten, abgezeichnet mit Kurzbeurteilung.
@key 20008552/p12c/abs3/satz2 -/
def aufzeichnungenOrdentlich (gefuehrt abgezeichnetMitKurzbeurteilung : Bool) : Bool :=
  gefuehrt && abgezeichnetMitKurzbeurteilung

example : zustimmungZuErteilen .ja .ja = .ja ∧ zustimmungZuErteilen .ja .nein = .nein ∧
    zustimmungZuErteilen .offen .ja = .offen ∧
    taetigkeitImLehrgangErlaubt .ja true true = .ja ∧ taetigkeitImLehrgangErlaubt .ja false true = .nein ∧
    taetigkeitImLehrgangErlaubt .ja true false = .nein ∧ taetigkeitImLehrgangErlaubt .nein true true = .nein ∧
    aufzeichnungenOrdentlich true true = true ∧ aufzeichnungenOrdentlich true false = false := by decide

/-- § 12d Abs 2: Ein Sachgebiet wird geprüft, wenn die eigene Ausbildung es nicht abdeckt (Z 1) und seine Kenntnis
Voraussetzung der Berufsausübung ist (Z 2).
@key 20008552/p12d/abs2 -/
def sachgebietZuPruefen (nichtAbgedeckt voraussetzungDerAusuebung : Wertung) : Wertung :=
  Wertung.und nichtAbgedeckt voraussetzungDerAusuebung

example : sachgebietZuPruefen .ja .ja = .ja ∧ sachgebietZuPruefen .nein .ja = .nein ∧
    sachgebietZuPruefen .ja .nein = .nein ∧ sachgebietZuPruefen .offen .ja = .offen := by decide

/-- § 12e Abs 1 Satz 1 mit Z 1 und 2 und Schlussteil: die zwei Beurteilungsstufen.
@key 20008552/p12e/abs1/satz1
@key 20008552/p12e/abs1/z1
@key 20008552/p12e/abs1/z2
@key 20008552/p12e/abs1/s1/satz1 -/
inductive Beurteilung where
  | bestanden
  | nichtBestanden
  deriving DecidableEq, Repr

/-- § 12e Abs 1 Satz 2: Nach `fehlversuche` nicht bestandenen Antritten ist ein weiterer zulässig, solange höchstens
zwei Wiederholungen entstehen („höchstens zweimal“).
@key 20008552/p12e/abs1/s1/satz2 -/
def weitererAntrittZulaessig (fehlversuche : Nat) : Bool := decide (fehlversuche ≤ 2)

/-- Zur Ausgleichsmaßnahme gibt es genau drei Antritte. -/
theorem antritte_genau_drei (n : Nat) : weitererAntrittZulaessig n = true ↔ n < 3 := by
  unfold weitererAntrittZulaessig
  rw [decide_eq_true_iff]
  omega

/-- § 12 Abs 7: Die kommissionelle mündliche Abschlussprüfung darf dreimal wiederholt werden.
@key 20008552/p12/abs7 -/
def abschlusspruefungWeitererAntritt (fehlversuche : Nat) : Bool := decide (fehlversuche ≤ 3)

/-- Nach drei Fehlversuchen gibt es zur Abschlussprüfung noch einen Antritt, zur Ausgleichsmaßnahme nicht mehr. -/
theorem ein_antritt_weniger :
    abschlusspruefungWeitererAntritt 3 = true ∧ weitererAntrittZulaessig 3 = false ∧
    abschlusspruefungWeitererAntritt 4 = false := by decide

example : weitererAntrittZulaessig 0 = true ∧ weitererAntrittZulaessig 2 = true ∧
    weitererAntrittZulaessig 3 = false ∧ Beurteilung.bestanden ≠ .nichtBestanden := by decide

/-! ## Gesundheit, Vertrauenswürdigkeit, Sprache (§ 12f) -/

/-- Höchstalter eines Nachweises bei Vorlage: `ja` bis zum rechnerischen Ende, `nein` nach dem nach § 33 Abs 2 AVG
verschobenen, dazwischen offen. -/
def nichtAelterAls (monate : Nat) (ausgestellt vorlage : Datum) : Option Wertung :=
  if ausgestellt.jahr < 2000 || Datum.lt vorlage ausgestellt then none else
  abStichtag inkraft vorlage
    (Fristende.rechtzeitigMitOderOhneVerschiebung (ausgestellt.plusMonate monate) vorlage)

/-- § 12f Abs 1 Z 1: ärztliches Zeugnis, bei Vorlage nicht älter als drei Monate; auch eines aus dem Herkunftsstaat
genügt. `none` vor dem 1. Jänner 2025, bei Ausstellung nach der Vorlage und bei Ausstellung vor 2000 (dort rechnet der
Kalender nicht).
@key 20008552/p12f/abs1 -/
def aerztlichesZeugnisAktuell (ausgestellt vorlage : Datum) : Option Wertung := nichtAelterAls 3 ausgestellt vorlage

/-- § 12f Abs 1 Z 2: Strafregisterbescheinigung, ebenso höchstens drei Monate alt.
@key 20008552/p12f/abs1 -/
def strafregisterAktuell (ausgestellt vorlage : Datum) : Option Wertung := nichtAelterAls 3 ausgestellt vorlage

/-- Ausgestellt am 2. März 2026: Vorlage am 2. Juni noch aktuell, am 3. Juni nicht mehr. Ausgestellt am
2. Mai 2026: das rechnerische Ende ist Sonntag, 2. August; am Montag, 3. August, ist es offen. -/
theorem zeugnis_drei_monate :
    aerztlichesZeugnisAktuell ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    aerztlichesZeugnisAktuell ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    strafregisterAktuell ⟨2026, 5, 2⟩ ⟨2026, 8, 2⟩ = some .ja ∧
    strafregisterAktuell ⟨2026, 5, 2⟩ ⟨2026, 8, 3⟩ = some .offen ∧
    strafregisterAktuell ⟨2026, 5, 2⟩ ⟨2026, 8, 4⟩ = some .nein ∧
    strafregisterAktuell ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩ = none ∧
    aerztlichesZeugnisAktuell ⟨2024, 10, 1⟩ ⟨2024, 12, 31⟩ = none ∧
    aerztlichesZeugnisAktuell ⟨1999, 3, 2⟩ ⟨2026, 3, 2⟩ = none := by decide +kernel

/-- § 12f Abs 2: die vier Ausnahmen vom Sprachnachweis. -/
structure Sprachausnahmen where
  /-- Z 1: Ausbildung in Gesundheitspsychologie oder Klinischer Psychologie in deutscher Sprache in Österreich oder
  im sonstigen deutschsprachigen Raum. -/
  deutscheFachausbildung : Bool
  /-- Z 2: deutschsprachiges Hochschulstudium „in einer der angeführten Sprachen“ (siehe Spannungen). -/
  deutschsprachigesStudium : Bool
  /-- Z 3: Studium der deutschen Sprachen. -/
  studiumDeutsch : Bool
  /-- Z 4: deutschsprachige Matura oder gleichwertiger Abschluss. -/
  deutscheMatura : Bool

/-- § 12f Abs 2: Muss das C2-Zertifikat vorgelegt werden? Ergeben sich die Kenntnisse aus den Personal- und
Ausbildungsnachweisen, nein. Trifft eine Ausnahme zu, ‚kann‘ der Nachweis entfallen: `offen`.
@key 20008552/p12f/abs2/satz1
@key 20008552/p12f/abs2/satz2
@key 20008552/p12f/abs2/z1
@key 20008552/p12f/abs2/z2
@key 20008552/p12f/abs2/z3
@key 20008552/p12f/abs2/z4 -/
def zertifikatNoetig (ausNachweisen : Bool) (a : Sprachausnahmen) : Wertung :=
  if ausNachweisen then .nein
  else if a.deutscheFachausbildung || a.deutschsprachigesStudium || a.studiumDeutsch || a.deutscheMatura then .offen
  else .ja

/-- Keine der Ausnahmen. -/
def keineSprachausnahme : Sprachausnahmen := ⟨false, false, false, false⟩

example : zertifikatNoetig false keineSprachausnahme = .ja ∧ zertifikatNoetig true keineSprachausnahme = .nein ∧
    zertifikatNoetig false { keineSprachausnahme with deutscheFachausbildung := true } = .offen ∧
    zertifikatNoetig false { keineSprachausnahme with deutschsprachigesStudium := true } = .offen ∧
    zertifikatNoetig false { keineSprachausnahme with studiumDeutsch := true } = .offen ∧
    zertifikatNoetig false { keineSprachausnahme with deutscheMatura := true } = .offen := by decide

/-! ## Partieller Berufszugang (§ 12g) und Drittstaaten (§ 12i) -/

/-- § 12g Abs 1: die Voraussetzungen des partiellen Berufszugangs. -/
structure Teilzugang where
  /-- Staat, in dem der Nachweis erworben wurde. -/
  herkunftsstaat : Staat
  /-- Nachweis in einem Teilgebiet, in diesem Staat ohne Einschränkung zur Tätigkeit qualifiziert. -/
  teilqualifikationUneingeschraenkt : Bool
  /-- Z 1: Ausgleichsmaßnahmen kämen dem ganzen österreichischen Ausbildungsprogramm gleich. -/
  ausgleichWieVollausbildung : Wertung
  /-- Z 2: Die Tätigkeiten lassen sich objektiv von den übrigen trennen. -/
  trennbar : Wertung
  /-- Z 3: zwingende Gründe des Allgemeininteresses stehen entgegen. -/
  zwingendeGruendeDagegen : Wertung

/-- § 12g Abs 1: Ist der partielle Zugang zu gewähren? Nach Abs 2 sind die §§ 12a bis 12f anzuwenden; die
Funktionen dieses Moduls gelten dafür ebenso. Verlangt ist ein Nachweis aus einem anderen Mitgliedstaat der EU,
des EWR oder der Schweiz.
@key 20008552/p12g/abs1
@nicht-modelliert 20008552/p12g/abs2: Verweis, es gelten die Funktionen zu den §§ 12a bis 12f -/
def teilzugangZuGewaehren (t : Teilzugang) : Wertung :=
  Wertung.und (Wertung.ofBool (t.herkunftsstaat == .euEwrCh && t.teilqualifikationUneingeschraenkt))
    (Wertung.und t.ausgleichWieVollausbildung
      (Wertung.und t.trennbar (Wertung.nicht t.zwingendeGruendeDagegen)))

example : teilzugangZuGewaehren ⟨.euEwrCh, true, .ja, .ja, .nein⟩ = .ja ∧
    teilzugangZuGewaehren ⟨.drittstaat, true, .ja, .ja, .nein⟩ = .nein ∧
    teilzugangZuGewaehren ⟨.euEwrCh, false, .ja, .ja, .nein⟩ = .nein ∧
    teilzugangZuGewaehren ⟨.euEwrCh, true, .nein, .ja, .nein⟩ = .nein ∧
    teilzugangZuGewaehren ⟨.euEwrCh, true, .ja, .nein, .nein⟩ = .nein ∧
    teilzugangZuGewaehren ⟨.euEwrCh, true, .ja, .ja, .ja⟩ = .nein ∧
    teilzugangZuGewaehren ⟨.euEwrCh, true, .ja, .offen, .nein⟩ = .offen := by
  decide

/-- § 12g Abs 3: Bezeichnung und Information. `herkunftsbezeichnungMitHinweis`: Berufsbezeichnung des Herkunftsstaats mit
Hinweis auf den partiellen Zugang; `deutsche`: die im Bescheid festgelegte deutschsprachige Bezeichnung, nur wenn
erforderlich; `informiert`: Patienten und Dienstgeber über den Umfang der Tätigkeit.
@key 20008552/p12g/abs3 -/
def teilzugangPflichtenErfuellt (herkunftsbezeichnungMitHinweis deutscheErforderlich deutsche informiert : Bool) : Bool :=
  herkunftsbezeichnungMitHinweis && (!deutscheErforderlich || deutsche) && informiert

example : teilzugangPflichtenErfuellt true false false true = true ∧ teilzugangPflichtenErfuellt true true false true = false ∧
    teilzugangPflichtenErfuellt false false false true = false ∧ teilzugangPflichtenErfuellt true false false false = false := by
  decide

/-- § 12i Abs 1: Eine im Ausland erworbene Urkunde über eine postgraduelle Ausbildung eröffnet den Zugang zur
mündlichen Abschlussprüfung (§ 12 Abs 5), wenn sie nicht unter §§ 12a oder 12g fällt, die Ausbildungseinrichtung die
Gleichwertigkeit anerkannt hat und allfällige Bedingungen erfüllt sind. `none`, wo § 12i nichts sagt (keine im Ausland
erworbene postgraduelle Urkunde, oder §§ 12a, 12g); `some false` heißt nur, dass § 12i den Zugang nicht eröffnet.
@key 20008552/p12i/abs1 -/
def zugangZurAbschlusspruefung
    (imAusland unterPar12aOder12g postgraduell gleichwertigkeitAnerkannt bedingungenErfuellt : Bool) : Option Bool :=
  if !imAusland || unterPar12aOder12g || !postgraduell then none
  else some (gleichwertigkeitAnerkannt && bedingungenErfuellt)

/-- Fällt die Urkunde unter §§ 12a oder 12g, sagt § 12i nichts (`none`, nicht `nein`). -/
example : zugangZurAbschlusspruefung true true true true true = none ∧
    zugangZurAbschlusspruefung false false true true true = none ∧
    zugangZurAbschlusspruefung true false false true true = none ∧
    zugangZurAbschlusspruefung true false true true true = some true ∧
    zugangZurAbschlusspruefung true false true false true = some false ∧
    zugangZurAbschlusspruefung true false true true false = some false := by decide

end AustrianLawLean.PsychG.Anerkennung
