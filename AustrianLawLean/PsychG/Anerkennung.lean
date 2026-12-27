import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.PsychG.Berufsliste

/-!
# Anerkennung ausländischer Qualifikationen in Gesundheitspsychologie und Klinischer Psychologie (§§ 12a bis 12g, 12i PlG 2013)

Fassung: RIS, geltende Fassung am 27. Dezember 2026. BGBl. I Nr. 182/2013 (PlG 2013), Gesetzesnummer 20008552.
Dokumentnummern: § 12a `NOR40261883`, § 12b `NOR40261884`, § 12c `NOR40261885`, § 12d `NOR40261886`, § 12e
`NOR40261887`, § 12f `NOR40261888`, § 12g `NOR40261889`, § 12i `NOR40261891`; dazu § 12 `NOR40155198` und § 50
`NOR40271123`. Die §§ 12h und 12j stehen in `PsychG.Dienstleistung`.

## Geltungsbeginn

Die §§ 12a bis 12j traten in der Fassung BGBl. I Nr. 49/2024 mit 1. Jänner 2025 in Kraft (§ 50 Abs 9). Die Funktionen
mit einem Tag geben für frühere Tage `none`. Das Recht davor ist nicht gelesen. § 49a betrifft nur anhängige Verfahren
nach den §§ 21a, 21b, 30a und 30b; eine Übergangsregel für Anerkennungsanträge, die am 1. Jänner 2025 anhängig waren,
steht in den gelesenen §§ 48, 49a und 50 nicht. Für sie sagt das Modell nichts.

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

* **Die Staatsangehörigkeit entscheidet nicht (`staatsangehoerigkeit_unerheblich`):** § 12a Abs 1 nennt Staatsangehörige
  der EU, des EWR und der Schweiz, Abs 6 stellt alle anderen gleich.
* **Drei Antritte zur Ausgleichsmaßnahme, vier zur Abschlussprüfung (`antritte_genau_drei`, `ein_antritt_weniger`):**
  § 12e Abs 1 erlaubt zwei Wiederholungen, § 12 Abs 7 bei der Abschlussprüfung drei.
* **Die Erfüllung der Ausgleichsmaßnahme berechtigt noch nicht (`ohne_eintragung_keine_berechtigung`):** Die
  Berechtigung entsteht erst mit der Eintragung in die Berufsliste (§ 12b Abs 6).
* **Vertrauenswürdigkeit und Gesundheit: Nachweise höchstens drei Monate alt (`zeugnis_drei_monate`):** Bei
  Vorlage darf weder das ärztliche Zeugnis noch die Strafregisterbescheinigung älter sein.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 50 Abs 9 nennt „§§ 12a bis 12k“; die Gesamtfassung am 27. Dezember 2026 enthält nach § 12j keinen § 12k.
* § 12f Abs 2 Z 2 lautet „deutschsprachiges Hochschulstudium in einer der angeführten Sprachen“; eine Aufzählung von
  Sprachen geht nicht voraus. Das Modell führt die Ziffer als Tatsache.
* § 12a Abs 1 verlangt das Niveau (Art 11 ohne lit. a) für die Nachweise des Abs 1; ob es auch für die nach Abs 5 und
  7 gleichgestellten Nachweise gilt, sagt der Text nicht. Das Modell antwortet dort bei Niveau a mit `offen`.
* § 12a Abs 2 Satz 2 sagt nicht, wer bei Niveau b zwischen Lehrgang und Prüfung wählt: `wahlrechtAntragsteller` gibt
  dort `none`.

## Annahmen

Die Praxiszeiten gehen in vollen Monaten in Vollzeit ein (Teilzeit umgerechnet). Behördenfristen rechnet das Modell
nach §§ 32 und 33 AVG (Verschiebung eines Endes an Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember). Beim
Höchstalter von Nachweisen ist offen, ob ein rechnerisches Ende an einem freien Tag auf den nächsten Werktag rückt
(*Lesart* und Gegenlesart).

## Nicht modelliert

* Die Prüfung, ob eine Berufsqualifikation der Richtlinie 2005/36/EG entspricht und welches Niveau sie hat, das
  Sachverständigengutachten und die Verhältnismäßigkeit (§ 12a Abs 4 Satz 1): Wertungen oder Eingaben.
* Strafen: § 47 Abs 4 nennt § 6 Abs 5, die §§ 20, 29 und 31 bis 39 und Verordnungen, nicht die §§ 12a bis 12j. Ob eine
  Verletzung der §§ 12g oder 12h sonst strafbar ist (etwa nach § 47 Abs 1), ist nicht modelliert (`PsychG.Strafen`).
* @nicht-modelliert 20008552/p12b/abs2: Schriftlichkeit, elektronische Einbringung und beglaubigte Kopien: Form.
* @nicht-modelliert 20008552/p12b/abs4: Verweis auf § 6 Dienstleistungsgesetz.
* @nicht-modelliert 20008552/p12b/abs8: Amtshilfe.
* @nicht-modelliert 20008552/p12e/abs2: Bestätigung der Ausbildungseinrichtung mit Unterschrift und Stampiglie.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12a bis 12g, 12i Psychologengesetz 2013 (Anerkennung ausländischer Qualifikationen) | `staatsangehoerigkeit_unerheblich`, `antritte_genau_drei`, `ohne_eintragung_keine_berechtigung`, `zeugnis_drei_monate`

namespace AustrianLawLean.PsychG.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-- § 50 Abs 9: Inkrafttreten der §§ 12a bis 12j (der Tag der Fassung BGBl. I Nr. 49/2024). -/
def inkraft : Datum := PsychG.Berufsliste.inkraft2025

/-- Die Buchstaben des Art 11 der Richtlinie 2005/36/EG, die § 12a nennt. -/
inductive Niveau where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- § 12a Abs 1, 5 und 7: woher der Nachweis kommt. -/
inductive Nachweis where
  /-- Abs 1: Nachweis für den reglementierten Beruf, ausgestellt in der EU, im EWR oder in der Schweiz. -/
  | ewr
  /-- Abs 5: Drittlanddiplom. `berechtigt`: in einem Staat der EU, des EWR oder der Schweiz zur Ausübung berechtigt;
  `monatePraxis`: dort bescheinigte rechtmäßige Ausübung in vollen Monaten. -/
  | drittland (berechtigt : Bool) (monatePraxis : Nat)
  /-- Abs 7: Nachweis aus einem Staat, in dem der Beruf nicht reglementiert ist. `monatePraxis`: Ausübung dort in den
  zehn Jahren davor, in Monaten Vollzeit; `reglementierteAusbildung`: der Nachweis bestätigt eine reglementierte
  Ausbildung. -/
  | nichtReglementiert (monatePraxis : Nat) (reglementierteAusbildung : Bool)
  deriving DecidableEq, Repr

/-- Antragsteller und Nachweis. -/
structure Antrag where
  staatsangehoerigEwrCh : Bool
  nachweis : Nachweis
  niveau : Niveau
  deriving DecidableEq, Repr

/-- Gilt der Nachweis als Qualifikationsnachweis für die Anerkennung? Abs 1: Niveau b bis e. Abs 5: berechtigt und
mindestens drei Jahre Praxis in diesem Staat. Abs 7: mindestens ein Jahr Praxis in den letzten zehn Jahren oder
reglementierte Ausbildung. Ein gleichgestellter Nachweis mit Niveau a ist `offen` (*Lesart*).
@key 20008552/p12a/abs1
@key 20008552/p12a/abs5
@key 20008552/p12a/abs7 -/
def nachweisGilt (a : Antrag) : Wertung :=
  match a.nachweis with
  | .ewr => Wertung.ofBool (a.niveau != .a)
  | .drittland berechtigt monate =>
    if berechtigt && decide (36 ≤ monate) then (if a.niveau = .a then .offen else .ja) else .nein
  | .nichtReglementiert monate reglementiert =>
    if reglementiert || decide (12 ≤ monate) then (if a.niveau = .a then .offen else .ja) else .nein

/-- § 12a Abs 1 und 6 am Tag `stichtag`; `none` vor dem 1. Jänner 2025.
@key 20008552/p12a/abs6 -/
def nachweisGiltAm (stichtag : Datum) (a : Antrag) : Option Wertung :=
  abStichtag inkraft stichtag (nachweisGilt a)

/-- § 12a Abs 6: Die Staatsangehörigkeit ändert nichts am Ergebnis. -/
theorem staatsangehoerigkeit_unerheblich (n : Nachweis) (niv : Niveau) :
    nachweisGilt ⟨true, n, niv⟩ = nachweisGilt ⟨false, n, niv⟩ := rfl

example : nachweisGilt ⟨false, .ewr, .d⟩ = .ja ∧ nachweisGilt ⟨true, .ewr, .d⟩ = .ja :=
  ⟨by decide, by decide⟩

/-- Die Grenzen: Niveau a, 35 und 36 Monate Praxis im Drittlandfall, 11 und 12 Monate bei unreglementiertem Beruf,
und der 31. Dezember 2024. -/
theorem nachweis_beispiele :
    nachweisGilt ⟨true, .ewr, .a⟩ = .nein ∧ nachweisGilt ⟨true, .ewr, .b⟩ = .ja ∧
    nachweisGilt ⟨true, .drittland true 36, .d⟩ = .ja ∧ nachweisGilt ⟨true, .drittland true 35, .d⟩ = .nein ∧
    nachweisGilt ⟨true, .drittland false 120, .d⟩ = .nein ∧ nachweisGilt ⟨true, .drittland true 36, .a⟩ = .offen ∧
    nachweisGilt ⟨true, .nichtReglementiert 12 false, .c⟩ = .ja ∧
    nachweisGilt ⟨true, .nichtReglementiert 11 false, .c⟩ = .nein ∧
    nachweisGilt ⟨true, .nichtReglementiert 0 true, .c⟩ = .ja ∧
    nachweisGilt ⟨true, .nichtReglementiert 0 true, .a⟩ = .offen ∧
    nachweisGiltAm ⟨2025, 1, 1⟩ ⟨true, .ewr, .d⟩ = some .ja ∧
    nachweisGiltAm ⟨2024, 12, 31⟩ ⟨true, .ewr, .d⟩ = none := by decide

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

/-- § 12a Abs 2 und 4: Ist die Anerkennung an einen Anpassungslehrgang oder eine Eignungsprüfung zu knüpfen?
@key 20008552/p12a/abs2/satz1
@key 20008552/p12a/abs4 -/
def massnahmeNoetig (v : Vergleich) : Wertung :=
  Wertung.und
    (Wertung.oder v.wesentlichAndereInhalte
      (Wertung.und (Wertung.ofBool v.taetigkeitenFehlenDort) v.abweichungDafuer))
    (Wertung.nicht v.ausgeglichen)

/-- Gleicht die anerkannte Praxis den Unterschied aus, entfällt die Maßnahme. -/
theorem ausgeglichen_keine_massnahme (v : Vergleich) (h : v.ausgeglichen = .ja) : massnahmeNoetig v = .nein := by
  simp only [massnahmeNoetig, h]
  cases Wertung.oder v.wesentlichAndereInhalte
      (Wertung.und (Wertung.ofBool v.taetigkeitenFehlenDort) v.abweichungDafuer) <;> rfl

example : massnahmeNoetig ⟨.ja, false, .nein, .nein⟩ = .ja ∧ massnahmeNoetig ⟨.nein, false, .ja, .nein⟩ = .nein ∧
    massnahmeNoetig ⟨.nein, true, .ja, .nein⟩ = .ja ∧ massnahmeNoetig ⟨.nein, true, .nein, .nein⟩ = .nein ∧
    massnahmeNoetig ⟨.ja, false, .nein, .ja⟩ = .nein ∧ massnahmeNoetig ⟨.ja, false, .nein, .offen⟩ = .offen ∧
    massnahmeNoetig ⟨.offen, false, .nein, .nein⟩ = .offen := by decide

/-- § 12a Abs 2 Satz 2: Wählt der Antragsteller zwischen Lehrgang und Prüfung? Bei Niveau c, d und e ja; sonst sagt
der Text nichts (`none`).
@key 20008552/p12a/abs2/satz2 -/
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

/-- Ende einer Frist von `monate` Monaten ab `beginn` im Verfahren vor dem Bundesminister (§§ 32, 33 AVG). -/
def behoerdenfrist (beginn : Datum) (monate : Nat) : Fristende.Ende :=
  Fristende.Regel.avg33.ende Fristende.argKalender (beginn.plusMonate monate).toTag

/-- § 12b Abs 3 Satz 1: Empfangsbestätigung und Mitteilung fehlender Unterlagen binnen eines Monats ab `einlangen`.
`none` vor dem 1. Jänner 2025 und vor dem Einlangen.
@key 20008552/p12b/abs3/satz1 -/
def bestaetigungRechtzeitig (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt tag einlangen then none else
  abStichtag inkraft einlangen ((behoerdenfrist einlangen 1).rechtzeitig tag.toTag)

/-- § 12b Abs 3 Satz 2 und 3: Die Entscheidung hat binnen vier Monaten ab Einlangen der vollständigen Dokumente zu
erfolgen; ein Verlangen beglaubigter Kopien (Abs 2) verschiebt diesen Beginn nicht. `none` vor dem 1. Jänner 2025 und
vor dem Einlangen.
@key 20008552/p12b/abs3/satz2
@key 20008552/p12b/abs3/satz3 -/
def entscheidungRechtzeitig (vollstaendigAm tag : Datum) : Option Wertung :=
  if Datum.lt tag vollstaendigAm then none else
  abStichtag inkraft vollstaendigAm ((behoerdenfrist vollstaendigAm 4).rechtzeitig tag.toTag)

/-- Grenzen: Vollständig am 2. Februar 2026, vier Monate bis Dienstag, 2. Juni; vollständig am 3. Jänner 2026 endet die
Frist rechnerisch am Sonntag, 3. Mai, also am Montag, 4. Mai. -/
theorem fristen_beispiele :
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    entscheidungRechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 5, 4⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 1, 3⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    bestaetigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein ∧
    bestaetigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    entscheidungRechtzeitig ⟨2024, 12, 31⟩ ⟨2025, 1, 2⟩ = none := by decide +kernel

/-- § 12b Abs 5 Satz 1: Aussetzung bis zum Nachholen ist zu beantragen, wenn wesentliche Unterschiede Ausgleichsmaßnahmen
erfordern.
@key 20008552/p12b/abs5/satz1 -/
def aussetzungBeantragbar (v : Vergleich) : Wertung := massnahmeNoetig v

/-- § 12b Abs 5 Satz 3: War das Verfahren länger als sechs Monate ausgesetzt, sind beim Antrag auf Fortsetzung neue
Nachweise zur Gesundheit und Vertrauenswürdigkeit (Z 3, 4) vorzulegen und bei Änderungen die zur Staatsangehörigkeit
und zur Untersagung (Z 1, 5). Sechs Monate sind Zeitablauf und werden nicht verschoben (*Lesart*; Gegenlesart: § 33
Abs 2 AVG). `none` bei unmöglicher Reihenfolge.
@key 20008552/p12b/abs5/satz3 -/
def neueNachweiseNoetig (ausgesetztAm fortsetzungAm : Datum) : Option Bool :=
  if Datum.lt fortsetzungAm ausgesetztAm then none else
  some (Datum.lt (ausgesetztAm.plusMonate 6) fortsetzungAm)

/-- § 12b Abs 5 Satz 3 Z 1 und 2: die neuen Nachweise. `gesundheitUndVertrauen` nach Z 1 immer, `aktualisiert` nach
Z 2 nur bei Änderungen.
@key 20008552/p12b/abs5/satz3 -/
def fortsetzungVollstaendig (lang geaendert gesundheitUndVertrauen aktualisiert : Bool) : Bool :=
  !lang || (gesundheitUndVertrauen && (!geaendert || aktualisiert))

example : neueNachweiseNoetig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some false ∧
    neueNachweiseNoetig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some true ∧
    neueNachweiseNoetig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    fortsetzungVollstaendig true false true false = true ∧ fortsetzungVollstaendig true true true false = false ∧
    fortsetzungVollstaendig true true true true = true ∧ fortsetzungVollstaendig true false false false = false ∧
    fortsetzungVollstaendig false true false false = true := by decide +kernel

/-- § 12b Abs 5 Satz 4: Zwei Jahre ab Einbringung des Aussetzungsantrags; der Antrag auf Fortsetzung ist eine
Handlung, sein Ende rückt nach § 33 Abs 2 AVG. -/
def fortsetzungsfrist (aussetzungsantrag : Datum) : Fristende.Ende := behoerdenfrist aussetzungsantrag 24

/-- § 12b Abs 5 Satz 4: Ist das Verfahren am Tag `tag` formlos einzustellen? Ein Fortsetzungsantrag bis zum Fristende
verhindert das. `none` vor dem 1. Jänner 2025 und wenn der Fortsetzungsantrag oder der Tag `tag` vor dem
Aussetzungsantrag liegt.
@key 20008552/p12b/abs5/satz4 -/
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
theorem einstellung_beispiele :
    einzustellen ⟨2026, 3, 2⟩ none ⟨2028, 3, 2⟩ = some .nein ∧
    einzustellen ⟨2026, 3, 2⟩ none ⟨2028, 3, 3⟩ = some .ja ∧
    einzustellen ⟨2026, 3, 2⟩ (some ⟨2028, 3, 2⟩) ⟨2029, 1, 1⟩ = some .nein ∧
    einzustellen ⟨2026, 3, 2⟩ (some ⟨2028, 3, 3⟩) ⟨2029, 1, 1⟩ = some .ja ∧
    einzustellen ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) ⟨2029, 1, 1⟩ = none ∧
    einzustellen ⟨2024, 3, 2⟩ none ⟨2029, 1, 1⟩ = none ∧
    einzustellen ⟨2026, 3, 2⟩ none ⟨2026, 3, 1⟩ = none ∧
    aerztlichesZeugnisAktuell ⟨1999, 3, 2⟩ ⟨2026, 3, 2⟩ = none := by decide +kernel

/-- § 12b Abs 6: Die Berechtigung entsteht erst mit der Eintragung in die Berufsliste, nicht schon mit der erfüllten
Ausgleichsmaßnahme.
@key 20008552/p12b/abs6 -/
def berechtigtNachAnerkennung (massnahmeErfuellt eingetragen : Bool) : Bool := massnahmeErfuellt && eingetragen

/-- Ohne Eintragung besteht keine Berechtigung. -/
theorem ohne_eintragung_keine_berechtigung (m : Bool) : berechtigtNachAnerkennung m false = false := by
  cases m <;> rfl

example : berechtigtNachAnerkennung true true = true ∧ berechtigtNachAnerkennung false true = false := by decide

/-- § 12b Abs 7 Satz 1: Wurden gefälschte Nachweise verwendet, ist binnen drei Tagen nach der rechtskräftigen
Entscheidung des ordentlichen Gerichts über das IMI zu informieren (§ 33 Abs 2 AVG).
@key 20008552/p12b/abs7/satz1 -/
def imiMeldungRechtzeitig (rechtskraft tag : Datum) : Option Wertung :=
  if Datum.lt tag rechtskraft then none else
  abStichtag inkraft rechtskraft
    ((Fristende.Regel.avg33.ende Fristende.argKalender (rechtskraft.plusTage 3).toTag).rechtzeitig tag.toTag)

/-- § 12b Abs 7 Satz 3: Wird die Meldung als rechtswidrig festgestellt, ist sie richtigzustellen oder zurückzuziehen.
@key 20008552/p12b/abs7/satz3 -/
def meldungZuKorrigieren (rechtswidrigFestgestellt : Bool) : Bool := rechtswidrigFestgestellt

/-- Rechtskraft am Mittwoch, 1. April 2026: der dritte Tag ist Samstag, 4. April; Ostermontag, 6. April, ist frei. -/
example : imiMeldungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    imiMeldungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 8⟩ = some .nein ∧
    imiMeldungRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ = none ∧
    meldungZuKorrigieren true = true ∧ meldungZuKorrigieren false = false := by decide +kernel

/-! ## Anpassungslehrgang und Eignungsprüfung (§§ 12c bis 12e) -/

/-- § 12c Abs 2: Zustimmung zum Lehrgang, wenn die Leistungen die Kompetenzen vermitteln (Z 1) und die anleitende
Person fachlich und pädagogisch geeignet ist (Z 2).
@key 20008552/p12c/abs2 -/
def zustimmungZuErteilen (vermitteltKompetenzen anleitungGeeignet : Wertung) : Wertung :=
  Wertung.und vermitteltKompetenzen anleitungGeeignet

/-- § 12c Abs 3 Satz 1 und Abs 4: Während des Lehrgangs nur Tätigkeiten mit unmittelbarem Zusammenhang mit den zu
erlernenden Kompetenzen und nur unselbständig unter Anleitung und Aufsicht.
@key 20008552/p12c/abs1
@key 20008552/p12c/abs3/satz1
@key 20008552/p12c/abs4 -/
def taetigkeitImLehrgangErlaubt (unmittelbarerZusammenhang : Wertung) (unselbstaendig unterAnleitung : Bool) :
    Wertung :=
  Wertung.und unmittelbarerZusammenhang (Wertung.ofBool (unselbstaendig && unterAnleitung))

/-- § 12c Abs 1 Z 2: Die Zusatzausbildung an einer Ausbildungseinrichtung tritt dazu, wenn sie fachlich erforderlich
ist.
@key 20008552/p12c/abs1 -/
def zusatzausbildungNoetig (fachlichErforderlich : Wertung) : Wertung := fachlichErforderlich

/-- § 12c Abs 3 Satz 2: Aufzeichnungen über die Tätigkeiten, abgezeichnet mit Kurzbeurteilung.
@key 20008552/p12c/abs3/satz2 -/
def aufzeichnungenOrdentlich (gefuehrt abgezeichnetMitKurzbeurteilung : Bool) : Bool :=
  gefuehrt && abgezeichnetMitKurzbeurteilung

example : zustimmungZuErteilen .ja .ja = .ja ∧ zustimmungZuErteilen .ja .nein = .nein ∧
    zustimmungZuErteilen .offen .ja = .offen ∧
    taetigkeitImLehrgangErlaubt .ja true true = .ja ∧ taetigkeitImLehrgangErlaubt .ja false true = .nein ∧
    taetigkeitImLehrgangErlaubt .ja true false = .nein ∧ taetigkeitImLehrgangErlaubt .nein true true = .nein ∧
    zusatzausbildungNoetig .ja = .ja ∧ zusatzausbildungNoetig .offen = .offen ∧
    aufzeichnungenOrdentlich true true = true ∧ aufzeichnungenOrdentlich true false = false := by decide

/-- § 12d Abs 2: Ein Sachgebiet wird geprüft, wenn die eigene Ausbildung es nicht abdeckt (Z 1) und seine Kenntnis
Voraussetzung der Berufsausübung ist (Z 2).
@key 20008552/p12d/abs1
@key 20008552/p12d/abs2 -/
def sachgebietZuPruefen (nichtAbgedeckt voraussetzungDerAusuebung : Wertung) : Wertung :=
  Wertung.und nichtAbgedeckt voraussetzungDerAusuebung

example : sachgebietZuPruefen .ja .ja = .ja ∧ sachgebietZuPruefen .nein .ja = .nein ∧
    sachgebietZuPruefen .ja .nein = .nein ∧ sachgebietZuPruefen .offen .ja = .offen := by decide

/-- § 12e Abs 1 Satz 1: die zwei Beurteilungsstufen.
@key 20008552/p12e/abs1/satz1 -/
inductive Beurteilung where
  | bestanden
  | nichtBestanden
  deriving DecidableEq, Repr

/-- § 12e Abs 1 Satz 2: Nach `fehlversuche` nicht bestandenen Antritten ist ein weiterer zulässig, solange höchstens
zwei Wiederholungen entstehen.
@key 20008552/p12e/abs1/satz2 -/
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
    aerztlichesZeugnisAktuell ⟨2024, 10, 1⟩ ⟨2024, 12, 31⟩ = none := by decide +kernel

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
@key 20008552/p12f/abs2/satz2 -/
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
  /-- Nachweis in einem Teilgebiet, in diesem Staat ohne Einschränkung zur Tätigkeit qualifiziert. -/
  teilqualifikationUneingeschraenkt : Bool
  /-- Z 1: Ausgleichsmaßnahmen kämen dem ganzen österreichischen Ausbildungsprogramm gleich. -/
  ausgleichWieVollausbildung : Wertung
  /-- Z 2: Die Tätigkeiten lassen sich objektiv von den übrigen trennen. -/
  trennbar : Wertung
  /-- Z 3: zwingende Gründe des Allgemeininteresses stehen entgegen. -/
  zwingendeGruendeDagegen : Wertung

/-- § 12g Abs 1: Ist der partielle Zugang zu gewähren?
@key 20008552/p12g/abs1 -/
def teilzugangZuGewaehren (t : Teilzugang) : Wertung :=
  Wertung.und (Wertung.ofBool t.teilqualifikationUneingeschraenkt)
    (Wertung.und t.ausgleichWieVollausbildung
      (Wertung.und t.trennbar (Wertung.nicht t.zwingendeGruendeDagegen)))

example : teilzugangZuGewaehren ⟨true, .ja, .ja, .nein⟩ = .ja ∧ teilzugangZuGewaehren ⟨false, .ja, .ja, .nein⟩ = .nein ∧
    teilzugangZuGewaehren ⟨true, .nein, .ja, .nein⟩ = .nein ∧ teilzugangZuGewaehren ⟨true, .ja, .nein, .nein⟩ = .nein ∧
    teilzugangZuGewaehren ⟨true, .ja, .ja, .ja⟩ = .nein ∧ teilzugangZuGewaehren ⟨true, .ja, .offen, .nein⟩ = .offen := by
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
Gleichwertigkeit anerkannt hat und allfällige Bedingungen erfüllt sind.
@key 20008552/p12i/abs1 -/
def zugangZurAbschlusspruefung (unterPar12aOder12g postgraduell gleichwertigkeitAnerkannt bedingungenErfuellt : Bool) :
    Option Bool :=
  if unterPar12aOder12g then none else some (postgraduell && gleichwertigkeitAnerkannt && bedingungenErfuellt)

/-- Fällt die Urkunde unter §§ 12a oder 12g, sagt § 12i nichts (`none`, nicht `nein`). -/
example : zugangZurAbschlusspruefung true true true true = none ∧
    zugangZurAbschlusspruefung false true true true = some true ∧
    zugangZurAbschlusspruefung false false true true = some false ∧
    zugangZurAbschlusspruefung false true false true = some false ∧
    zugangZurAbschlusspruefung false true true false = some false := by decide

end AustrianLawLean.PsychG.Anerkennung
