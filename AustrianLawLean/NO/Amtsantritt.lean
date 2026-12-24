import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Angelobung, Amtsantritt und Frist zur Kanzleieröffnung (§§ 14 bis 18 NO)

Wie beginnt das Amt, und was geschieht, wenn der ernannte oder versetzte Notar die Frist versäumt?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 14 (`NOR40114711`), § 15 (`NOR40015664`), § 16 (`NOR40114712`), § 17 (`NOR40072127`), § 18 (`NOR40015667`).

Zitate:
* **§ 14 NO** (`NOR40114711`):
  * § 14 Abs 1 Satz 1: „Nach Genehmigung des Amtssiegels hat der Notar beim Präsidenten des Oberlandesgerichts um seine Angelobung anzusuchen.“
  * § 14 Abs 1 Satz 2: „Diesem Ansuchen sind anzuschließen:“
  * § 14 Abs 1 Z 1: „der Nachweis der Genehmigung des Amtssiegels,“
  * § 14 Abs 1 Z 2: „die erforderliche Anzahl von Siegelabdrucken und von Ausfertigungen der händischen Unterschrift des Notars und“
  * § 14 Abs 1 Z 3: „der Nachweis des Abschlusses der Haftpflichtversicherung (§ 30).“
  * § 14 Abs 2 Satz 1: „Unverzüglich nach der Angelobung hat der Notar die Ausweiskarten für die elektronische Beurkundungssignatur und die elektronische Notarsignatur bei der Notariatskammer zu beheben.“
  * § 14 Abs 2 Satz 2: „Die qualifizierten Zertifikate für die elektronische Beurkundungssignatur und die elektronische Notarsignatur des Notars sind im elektronischen Verzeichnis für die Beurkundungs- und Notarsignaturen ersichtlich zu machen.“
* **§ 15 NO** (`NOR40015664`):
  * § 15: „Die Angelobung ist vor dem Oberlandesgerichtspräsidenten oder vor dem von ihm beauftragten Präsidenten des Gerichtshofes erster Instanz nach folgender Gelöbnisformel zu leisten: „Ich gelobe bei meiner Ehre und bei meinem Gewissen, der Republik Österreich treu zu sein, die Gesetze und alle anderen Vorschriften unverbrüchlich zu beachten und meine Pflichten als öffentlicher Notar gewissenhaft zu erfüllen.““
* **§ 16 NO** (`NOR40114712`):
  * § 16 Satz 1: „Nach der Angelobung hat der Oberlandesgerichtspräsident ein Dekret auszufertigen, in dem die Angelobung des Notars und dessen Ermächtigung zum Antritt seines Amtes beurkundet wird.“
  * § 16 Satz 2: „Der Tag des Amtsantritts ist vom Oberlandesgerichtspräsidenten im Amtsblatt zur „Wiener Zeitung“ kundzumachen und der Notariatskammer sowie den unterstellten Gerichtshöfen erster Instanz unter Anschluß je eines Siegelabdruckes und der Unterschrift des Notars mitzuteilen.“
* **§ 17 NO** (`NOR40072127`):
  * § 17 Abs 1 Satz 1: „Wird der Notar an einen anderen Ort übersetzt, so ist eine neue Angelobung nicht erforderlich.“
  * § 17 Abs 1 Satz 2: „Er hat nur die Genehmigung seines neuen Siegels bei der Notariatskammer sowie die Ausstellung einer neuen Ausweiskarte für seine neue elektronische Beurkundungssignatur und erforderlichenfalls auch für seine elektronische Notarsignatur bei dieser Kammer zu erwirken und die bisherigen Ausweiskarten zurückzustellen.“
  * § 17 Abs 2 Satz 1: „Der Notar hat unter Einhaltung der Vorschriften des § 14 beim Oberlandesgerichtspräsidenten um die Bestimmung des Tages anzusuchen, an dem er von seinem bisherigen Amt abzutreten und an dem er sein neues Amt anzutreten hat.“
  * § 17 Abs 2 Satz 2: „Der Oberlandesgerichtspräsident hat diese Tage nach § 16 bekanntzumachen.“
  * § 17 Abs 2 Satz 3: „Bei Versetzung in den Sprengel eines anderen Oberlandesgerichtes haben die in Betracht kommenden Oberlandesgerichtspräsidenten das Einvernehmen herzustellen.“
* **§ 18 NO** (`NOR40015667`):
  * § 18 Abs 1: „Jeder neu ernannte oder an einen anderen Amtssitz versetzte Notar muß binnen der Frist von drei Monaten, von dem Tage der Zustellung des Ernennungs- oder Versetzungsdecretes, oder binnen der über sein Ansuchen durch den Oberlandesgerichtspräsidenten ihm etwa erweiterten Frist, den gesetzlichen Vorschriften Genüge leisten und seine Kanzlei an seinem Amtssitze eröffnen, widrigens er als auf die ihm verliehene Stelle verzichtend angesehen wird.“
  * § 18 Abs 2 Satz 1: „Der Eintritt dieser Rechtsfolge ist durch das Bundesministerium für Justiz nach Anhörung der Notariatskammer festzustellen.“
  * § 18 Abs 2 Satz 2: „Zugleich ist die Enthebung vom bisherigen Amt auszusprechen.“
  * § 18 Abs 2 Satz 3: „Die Notariatskammer hat dem Bundesministerium für Justiz anzuzeigen, wenn die Frist nach dem ersten Absatz nicht eingehalten wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: §§ 14 bis 17 0 Treffer; § 18 1 Treffer (RS0028318, betrifft Notariatskandidaten nach dem Angestelltengesetz, nicht § 18). Nicht abgefragt: VwGH, VfGH.

## Spannungen

**Wortlautfragen:**
* § 16 Satz 2 nennt das ‚Amtsblatt zur Wiener Zeitung‘. Nach § 12 Abs 2 WZEVI-Gesetz (BGBl. I Nr. 46/2023, in Kraft seit 1. Juli 2023) haben in Bundesgesetzen angeordnete Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung auf EVI zu erfolgen; gerechnet wird der Ort nach dem Tag der Kundmachung (`kundmachungsort16`).
* § 18 Abs 2 spricht vom ‚Bundesministerium für Justiz‘, § 10 vom ‚Bundesminister‘.

## Befunde

* **Frist versäumt, Stelle weg:** Wer nicht binnen drei Monaten beginnt, gilt als auf die neue Stelle verzichtend; wer versetzt wurde, ist auch vom bisherigen Amt zu entheben (`no_verzicht_und_feststellung`).
* **Wer versetzt wird, wird nicht neu angelobt** (`no_versetzung_schritte`).

## Annahmen

* Die drei Monate laufen nach § 902 Abs 2 ABGB bis zum gleich bezeichneten Tag; fällt er auf einen Samstag, Sonntag oder Feiertag, rückt das Ende auf den nächsten Werktag (`Regel.zivilrecht`, Art 5 EuFrÜb als Lesart des Projekts). Offen bleibt nur, wo das Ende vom Karfreitag abhängt.
* Die Verlängerung durch den Oberlandesgerichtspräsidenten wird als neuer Endtag eingegeben.
* Rechtzeitig ist, wer alle Vorschriften erfüllt und die Kanzlei bis zum Endtag eröffnet; das Datum, an dem beides erledigt ist, ist Eingabe.
* § 14 gilt in der Fassung BGBl. I Nr. 141/2009 für Ernennungen nach dem 31. Dezember 2009 (Art. XI § 5 BGBl. I Nr. 141/2009).

## Nicht modelliert

* @nicht-modelliert p14/abs2/satz2: Ersichtlichmachung der Zertifikate im Verzeichnis; Pflicht des Anbieters bzw. der Kammer.
* Die Haftpflichtversicherung selbst (`NO/Haftpflicht.lean`), die Siegelgenehmigung (`NO/SiegelUndSignatur.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 18 NO (Angelobung, Dekret, Versetzung, Dreimonatsfrist) | `no_angelobung_gesuch`, `no_angelobungsstelle`, `no_versetzung_schritte`, `no_frist18_grenzen`, `no_verzicht_und_feststellung`, `no_amtsantritt_grenzen`

namespace AustrianLawLean.NO.Amtsantritt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 14: Angelobungsansuchen -/

/-- Die Beilagen des § 14 Abs 1. -/
inductive Beilage14 where
  | siegelgenehmigung
  | siegelabdrueckeUndUnterschriften
  | haftpflichtnachweis
  deriving DecidableEq, Repr

/-- **§ 14 Abs 1:** Was einem Ansuchen noch fehlt, nachdem das Siegel genehmigt ist: ohne Genehmigung ist nicht anzusuchen (`none`), sonst die fehlenden Beilagen. Nur für Ernennungen nach dem
    31. Dezember 2009.
    * @key p14/abs1/satz1
    * @key p14/abs1/satz2
    * @key p14/abs1/z1
    * @key p14/abs1/z2
    * @key p14/abs1/z3 -/
def fehlendeBeilagen14 (ernannt : Datum) (siegelGenehmigt : Bool) (beigelegt : List Beilage14) : Option (List Beilage14) :=
  if Datum.le ernannt ⟨2009, 12, 31⟩ || !siegelGenehmigt then none
  else some ([Beilage14.siegelgenehmigung, .siegelabdrueckeUndUnterschriften, .haftpflichtnachweis].filter (fun b => !beigelegt.contains b))

/-- Die Pflichten nach der Angelobung. -/
inductive Pflicht14 where
  | ausweiskartenBeheben
  deriving DecidableEq, Repr

/-- **§ 14 Abs 2 Satz 1:** Unverzüglich nach der Angelobung sind die Ausweiskarten bei der Kammer zu beheben. Vor der Angelobung nicht.
    * @key p14/abs2/satz1 -/
def nachAngelobung14 (angelobt : Bool) : List Pflicht14 := if angelobt then [.ausweiskartenBeheben] else []

theorem no_angelobung_gesuch :
    fehlendeBeilagen14 ⟨2026, 1, 5⟩ true [.siegelgenehmigung, .siegelabdrueckeUndUnterschriften, .haftpflichtnachweis] = some [] ∧
    fehlendeBeilagen14 ⟨2026, 1, 5⟩ true [.siegelgenehmigung] = some [.siegelabdrueckeUndUnterschriften, .haftpflichtnachweis] ∧
    fehlendeBeilagen14 ⟨2026, 1, 5⟩ false [] = none ∧ fehlendeBeilagen14 ⟨2009, 12, 31⟩ true [] = none ∧
    nachAngelobung14 true = [.ausweiskartenBeheben] ∧ nachAngelobung14 false = [] := by decide

/-! ## §§ 15 und 16: Angelobung und Dekret -/

/-- Vor wem die Angelobung geleistet wird. -/
inductive Angelobungsstelle where
  | praesidentOLG
  /-- Präsident eines Gerichtshofs erster Instanz, `beauftragt` sagt, ob er vom OLG-Präsidenten beauftragt ist. -/
  | praesidentGerichtshofErsterInstanz (beauftragt : Bool)
  | andere
  deriving DecidableEq, Repr

/-- **§ 15:** Ist die Angelobung vor dieser Stelle nach der Gelöbnisformel zu leisten?
    * @key p15/t1 -/
def angelobungVor15 : Angelobungsstelle → Bool
  | .praesidentOLG => true
  | .praesidentGerichtshofErsterInstanz b => b
  | .andere => false

/-- Der Ort der Verlautbarung. -/
inductive Kundmachungsort where
  | amtsblattZurWienerZeitung
  | evi
  deriving DecidableEq, Repr

/-- **§ 16 Satz 2 mit § 12 Abs 2 WZEVI-Gesetz:** Wo der Tag des Amtsantritts kundzumachen ist: bis 30. Juni 2023 im Amtsblatt, ab 1. Juli 2023 auf EVI. `none` vor dem 1. Jänner 2010.
    * @key p16/t1/satz2 -/
def kundmachungsort16 (tag : Datum) : Option Kundmachungsort :=
  if Datum.lt tag ⟨2010, 1, 1⟩ then none else some (if Datum.lt tag ⟨2023, 7, 1⟩ then .amtsblattZurWienerZeitung else .evi)

/-- Die Mitteilungen und Akte des Oberlandesgerichtspräsidenten nach der Angelobung. -/
inductive Akt16 where
  | dekretAusfertigen
  | kundmachen
  | kammerMitteilen
  | gerichtshoefeMitteilen
  deriving DecidableEq, Repr

/-- **§ 16 Satz 1 und 2:** Nach der Angelobung: Dekret, Kundmachung des Antrittstags, Mitteilung an Kammer und unterstellte Gerichtshöfe.
    * @key p16/t1/satz1 -/
def akteNachAngelobung16 (angelobt : Bool) : List Akt16 :=
  if angelobt then [.dekretAusfertigen, .kundmachen, .kammerMitteilen, .gerichtshoefeMitteilen] else []

theorem no_angelobungsstelle :
    angelobungVor15 .praesidentOLG = true ∧ angelobungVor15 (.praesidentGerichtshofErsterInstanz true) = true ∧
    angelobungVor15 (.praesidentGerichtshofErsterInstanz false) = false ∧ angelobungVor15 .andere = false ∧
    kundmachungsort16 ⟨2023, 6, 30⟩ = some .amtsblattZurWienerZeitung ∧ kundmachungsort16 ⟨2023, 7, 1⟩ = some .evi ∧
    kundmachungsort16 ⟨2009, 12, 31⟩ = none ∧ akteNachAngelobung16 false = [] ∧ Akt16.gerichtshoefeMitteilen ∈ akteNachAngelobung16 true := by decide

/-! ## § 17: Versetzung -/

/-- Die Schritte bei Versetzung eines Notars. -/
inductive Schritt17 where
  | neuesSiegelGenehmigen
  | neueKarteBeurkundung
  | neueKarteNotar
  | alteKartenZurueck
  | tageBeantragen
  /-- Der Oberlandesgerichtspräsident macht die Tage nach § 16 bekannt. -/
  | tageBekanntmachen
  | einvernehmenDerPraesidenten
  deriving DecidableEq, Repr

/-- **§ 17:** Die Schritte bei Übersetzung: neues Siegel, neue Ausweiskarte der Beurkundungssignatur, die der Notarsignatur nur erforderlichenfalls, Rückgabe der bisherigen; Ansuchen um die Tage und deren Bekanntmachung;
    bei Wechsel in einen anderen Oberlandesgerichtssprengel das Einvernehmen der Präsidenten.
    * @key p17/abs1/satz2
    * @key p17/abs2/satz1
    * @key p17/abs2/satz2
    * @key p17/abs2/satz3 -/
def schritte17 (notarsignaturNoetig andererOLGSprengel : Bool) : List Schritt17 :=
  [.neuesSiegelGenehmigen, .neueKarteBeurkundung] ++ (if notarsignaturNoetig then [.neueKarteNotar] else []) ++ [.alteKartenZurueck, .tageBeantragen, .tageBekanntmachen] ++
    (if andererOLGSprengel then [.einvernehmenDerPraesidenten] else [])

/-- **§ 17 Abs 1 Satz 1:** Bei Übersetzung an einen anderen Ort ist eine neue Angelobung nicht erforderlich; zu anderen Fällen sagt der Satz nichts (`none`).
    * @key p17/abs1/satz1 -/
def neueAngelobungNoetig17 (uebersetzt : Bool) : Option Bool := if uebersetzt then some false else none

theorem no_versetzung_schritte :
    neueAngelobungNoetig17 true = some false ∧ neueAngelobungNoetig17 false = none ∧
    schritte17 false false = [.neuesSiegelGenehmigen, .neueKarteBeurkundung, .alteKartenZurueck, .tageBeantragen, .tageBekanntmachen] ∧
    Schritt17.neueKarteNotar ∈ schritte17 true false ∧ Schritt17.einvernehmenDerPraesidenten ∈ schritte17 false true ∧
    Schritt17.einvernehmenDerPraesidenten ∉ schritte17 true false := by decide

/-! ## § 18: Dreimonatsfrist -/

/-- Der rechnerische letzte Tag: drei Monate ab Zustellung des Ernennungs- oder Versetzungsdekrets oder der erstreckte Tag. -/
def letzterTag18 (zustellung : Datum) (erstrecktBis : Option Datum) : Datum := erstrecktBis.getD (zustellung.plusMonate 3)

/-- **§ 18 Abs 1:** Wurde rechtzeitig alles erfüllt und die Kanzlei eröffnet? `none` vor 2000 (Tageszählung). Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, rückt das Ende auf den nächsten Werktag;
    offen nur, wenn das Ende vom Karfreitag abhängt.
    * @key p18/abs1 -/
def rechtzeitig18 (zustellung : Datum) (erstrecktBis : Option Datum) (erledigt : Datum) : Option Wertung :=
  if Datum.lt zustellung ⟨2000, 1, 1⟩ then none
  else some ((Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) (letzterTag18 zustellung erstrecktBis).toTag).rechtzeitig erledigt.toTag)

/-- 5. Dezember 2026 (Samstag) als Ende der drei Monate nach Zustellung am 5. September 2026. -/
theorem no_frist18_grenzen :
    letzterTag18 ⟨2026, 9, 5⟩ none = ⟨2026, 12, 5⟩ ∧ letzterTag18 ⟨2026, 11, 30⟩ none = ⟨2027, 2, 28⟩ ∧
    rechtzeitig18 ⟨2026, 9, 5⟩ none ⟨2026, 12, 4⟩ = some .ja ∧ rechtzeitig18 ⟨2026, 9, 5⟩ none ⟨2026, 12, 7⟩ = some .ja ∧
    rechtzeitig18 ⟨2026, 9, 5⟩ none ⟨2026, 12, 8⟩ = some .nein ∧ rechtzeitig18 ⟨2026, 9, 5⟩ (some ⟨2027, 1, 15⟩) ⟨2027, 1, 15⟩ = some .ja ∧
    rechtzeitig18 ⟨1999, 9, 5⟩ none ⟨1999, 12, 1⟩ = none := by decide

/-- Was aus dem Verstreichen der Frist folgt. -/
structure Folge18 where
  /-- Abs 1: gilt als auf die Stelle verzichtend. -/
  verzichtetAngesehen : Wertung
  /-- Abs 2 Satz 1: Das Bundesministerium hat die Rechtsfolge nach Anhörung der Kammer festzustellen. -/
  feststellung : Wertung
  /-- Abs 2 Satz 2: Enthebung vom bisherigen Amt. -/
  enthebungBisherigesAmt : Wertung
  /-- Abs 2 Satz 3: Anzeige der Kammer. -/
  anzeigeDerKammer : Wertung
  deriving DecidableEq, Repr

/-- **§ 18 Abs 1 und 2:** Die Folgen aus der Rechtzeitigkeit. `bisherigesAmt` sagt, ob der Notar versetzt wurde und also ein bisheriges Amt hat.
    * @key p18/abs1
    * @key p18/abs2/satz1
    * @key p18/abs2/satz2
    * @key p18/abs2/satz3 -/
def folge18 (rechtzeitig : Wertung) (bisherigesAmt : Bool) : Folge18 :=
  let n := Wertung.nicht rechtzeitig
  { verzichtetAngesehen := n, feststellung := n, enthebungBisherigesAmt := Wertung.und n (Wertung.ofBool bisherigesAmt), anzeigeDerKammer := n }

theorem no_verzicht_und_feststellung :
    folge18 .nein true = { verzichtetAngesehen := .ja, feststellung := .ja, enthebungBisherigesAmt := .ja, anzeigeDerKammer := .ja } ∧
    folge18 .nein false = { verzichtetAngesehen := .ja, feststellung := .ja, enthebungBisherigesAmt := .nein, anzeigeDerKammer := .ja } ∧
    folge18 .ja true = { verzichtetAngesehen := .nein, feststellung := .nein, enthebungBisherigesAmt := .nein, anzeigeDerKammer := .nein } ∧
    (folge18 .offen true).verzichtetAngesehen = .offen := by decide

/-- Grenztage, die ganze Liste der Akte und der offene Karfreitag (26. März 2027). -/
theorem no_amtsantritt_grenzen :
    fehlendeBeilagen14 ⟨2010, 1, 1⟩ true [] = some [.siegelgenehmigung, .siegelabdrueckeUndUnterschriften, .haftpflichtnachweis] ∧
    kundmachungsort16 ⟨2010, 1, 1⟩ = some .amtsblattZurWienerZeitung ∧
    akteNachAngelobung16 true = [.dekretAusfertigen, .kundmachen, .kammerMitteilen, .gerichtshoefeMitteilen] ∧
    rechtzeitig18 ⟨2000, 1, 1⟩ none ⟨2000, 1, 1⟩ = some .ja ∧
    rechtzeitig18 ⟨1999, 12, 31⟩ none ⟨2000, 1, 1⟩ = none ∧
    rechtzeitig18 ⟨2026, 12, 26⟩ none ⟨2027, 3, 30⟩ = some .offen := by decide

end AustrianLawLean.NO.Amtsantritt
