import AustrianLawLean.OoeTanzG.Bewilligung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Tanzschulgesetz 2010: Anzeige, Nachsicht, Untersagung, Räume, Stellvertretung, Übergang, Veranstaltungen, Strafen

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000606, Fassung vom 25. Dezember 2026 (LGBl. Nr. 30/2010 in der Fassung LGBl.
Nr. 59/2024). Geltungsbeginn der modellierten Fassungen: §§ 1, 6, 8 bis 11 und 14 seit 1. Mai 2010, § 13 seit 1. Februar 2013, § 3 seit
21. Juli 2017, §§ 2 und 4 seit 19. Juli 2024.

Zitate (Dokumentnummern `LOO…`):
* **§ 2 Z 2** (`LOO40025128`, Auszug): „sofern die bzw. der Anzeigende während der letzten fünf Jahre vor der Anzeige nicht durchgehend in
  Österreich gemeldet war“ und „diese Bescheinigungen dürfen im Zeitpunkt der Anmeldung nicht älter als drei Monate sein“.
* **§ 3 Abs 2** (`LOO40017968`, Auszug): „Über Antrag ist von der Landesregierung die Nachsicht von der mindestens dreijährigen berufsmäßigen
  Verwendung an einer erwerbsmäßig betriebenen Tanzschule zu erteilen“.
* **§ 4 Abs 1 Satz 2** (`LOO40025129`, Auszug): „dass der Betrieb zur Förderung des verbotenen Spiels, der Hehlerei, der Unsittlichkeit oder der
  Trunksucht missbraucht werden würde.“
* **§ 6 Abs 3** (`LOO40010421`, Auszug): „hat bloß eine Mitteilung über den neuen Standort oder die neuen Räumlichkeiten“.
* **§ 8 Abs 2** (`LOO40010423`, Auszug): „Vereine können das Recht zur erwerbsmäßigen Erteilung von Tanzunterricht nur insoweit erhalten und ausüben,
  als sie hiezu satzungsmäßig berufen sind“.
* **§ 9 Abs 1** (`LOO40010424`, Auszug): „welche entgeltlich oder unentgeltlich weder unter Lebenden noch im Erbgange übertragen werden kann.“
* **§ 10 Abs 1** (`LOO40010425`, Auszug): „durch den Witwer bzw. die Witwe für die Dauer des Witwer- bzw. Witwenstandes, sofern die Ehe nicht aus
  ihrem bzw. seinem Verschulden gerichtlich geschieden war, oder durch die erbberechtigten minderjährigen Nachkommen bis zur erreichten
  Großjährigkeit“.
* **§ 11 Abs 1** (`LOO40010426`): „Jede Veranstaltung in einer Tanzschule muss vorwiegend dem Unterricht und der Übung und darf nicht vorwiegend der
  reinen Unterhaltung dienen.“
* **§ 13 Abs 2** (`LOO40013399`, Auszug): „mit Geldstrafen bis zu 220 Euro oder mit Freiheitsstrafe bis zu zwei Wochen zu bestrafen. Im
  Wiederholungsfall kann zusätzlich die Erteilung von Tanzunterricht für die Dauer eines Jahres strafweise untersagt werden.“
* **§ 14** (`LOO40010429`, Auszug): „gelten als Berechtigungen im Sinn des Oö. Tanzschulgesetzes 2010“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit Stichtag antworten vor dem genannten Geltungsbeginn ihrer Bestimmung mit `none` (§ 2 und § 4: 19. Juli 2024, § 3: 21. Juli 2017,
§ 13: 1. Februar 2013, die übrigen: 1. Mai 2010). Bewilligungen nach dem Tanzschulgesetz LGBl. Nr. 29/1951 gelten als Berechtigungen weiter (§ 14).

## Rechtsprechung

Abgefragt am 25. Dezember 2026: `ris.py judikatur --suchworte "Tanzschulgesetz Oberösterreich"` (VwGH und LVwG: je 0 Treffer) und `--suchworte
Tanzschule --gericht Vwgh` (9 Treffer, andere Gesetze). Keine Entscheidung zu den modellierten Stellen gefunden.

## Befunde

* **Standortwechsel ohne neue Anzeige (`standort_nur_mitteilung`):** Für einen neuen Standort oder neue Räume genügt eine Mitteilung; unterbleibt sie,
  ist das eine Verwaltungsübertretung (§ 13 Abs 1 Z 2, `stellvertretung_faelle`).
* **Witwen und Nachkommen (`ooe_fortsetzung_grenze`):** Das Übergangsrecht endet für die Witwe mit der Wiederverheiratung, für Nachkommen mit dem
  18. Geburtstag; ohne gleichzeitig bestellte Stellvertretung oder verspätete Anzeige besteht es nicht.
* **Höchststrafe (`ooe_strafrahmen_werte`):** 220 Euro oder zwei Wochen Freiheitsstrafe; ein Jahr Untersagung nur im Wiederholungsfall.

**Annahmen und Lesarten:**
* *Offene Lesart (§ 2 Z 2):* Die Dreimonatsgrenze steht im Halbsatz über die Ersatzbescheinigungen; für die behördliche ist sie offen.
* *Lesart (§ 2 Z 2):* „nicht älter als drei Monate“ heißt: vom Ausstellungstag bis zur Anzeige höchstens drei Monate (Ende nach `Datum.plusMonate`).
  Am rechnerischen Ende selbst `ja`; liegt das Ende an einem freien Tag, ist der Zwischenraum `offen`.
* *Fristen (§ 10 Abs 1):* Die zwei Monate der Anzeige laufen nach dem Modell ab dem Tod (der Text nennt den Beginn nicht: **Lesart**); ob das Ende
  verschoben wird, ist offen.
* *Frühjahr 2020:* Ob das COVID-19-VwBG (BGBl. I Nr. 16/2020) solche Anzeigen erfasst, ist offen. Berührt die Frist die Zeit vom 22. März bis
  30. April 2020, ist eine sonst verspätete Anzeige bis zu dem nach § 2 Abs 1 Z 2 verlängerten spätesten Ende `offen` (`ooe_anzeige_2020`).
* *Verwitwung:* ‚Witwerstand‘ endet mit der Wiederverheiratung; eingetragene Partnerschaften nennt § 10 nicht.

## Nicht modelliert

§ 1 (Anzeigepflicht, Formen; Gesellschafts- und Volkstanz), § 3 Abs 1 Satz 3 (Qualifikationsniveau), § 4 Abs 2 (Datenverarbeitung), § 5
(Anerkennung ausländischer Nachweise), § 6 Abs 1 und 2 (Eignung der Räume), § 7 Abs 3 (Anhörung), § 11 Abs 2 (Verordnung), § 12 (Zuständigkeit),
§ 13 Abs 2 im Übrigen. § 3 Abs 1 Satz 2, § 10 Abs 2 und § 13 Abs 1 Z 1 und 4 stehen in `OoeTanzG.Befugnis`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 6, 8, 9, 10, 11, 13, 14 Oö. Tanzschulgesetz 2010 | `standort_nur_mitteilung`, `ooe_fortsetzung_grenze`, `ooe_tanz_bescheinigung_grenze`, `ooe_strafrahmen_werte`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.OoeTanzG.Betrieb

/-! ## Fassungen -/

/-- `some x`, wenn der Stichtag nicht vor `ab` liegt, sonst `none`. -/
def abFassung {α : Type} (ab stichtag : Datum) (x : α) : Option α :=
  if Datum.le ab stichtag then some x else none

def ab2010 : Datum := ⟨2010, 5, 1⟩
def ab2013 : Datum := ⟨2013, 2, 1⟩
def ab2017 : Datum := ⟨2017, 7, 21⟩
def ab2024 : Datum := ⟨2024, 7, 19⟩

/-- Vor dem 1. 5. 2010 keine Antwort. (§ 14: eine damals aufrechte Bewilligung nach dem Tanzschulgesetz 1951 gilt als Berechtigung; das ist keine
Rechnung.) -/
theorem ooe_tanz_fassung_grenze : abFassung ab2010 ⟨2010, 4, 30⟩ true = none ∧ abFassung ab2010 ⟨2010, 5, 1⟩ true = some true := by decide

/-! ## Anzeige (§ 2 Z 2) -/

/-- § 2 Z 2: Die Bescheinigung der Verlässlichkeit ist nötig, wenn die anzeigende Person in den letzten fünf Jahren vor der Anzeige nicht durchgehend in
Österreich gemeldet war. -/
def bescheinigungNoetig (stichtag : Datum) (durchgehendGemeldetFuenfJahre : Bool) : Option Bool :=
  abFassung ab2024 stichtag (!durchgehendGemeldetFuenfJahre)

/-- § 2 Z 2: War die Bescheinigung bei der Anzeige nicht zu alt? „diese Bescheinigungen dürfen im Zeitpunkt der Anmeldung nicht älter als drei Monate
sein“ steht im Halbsatz über die Ersatzbescheinigungen (eidesstattliche oder feierliche Erklärung); ob es auch für die Bescheinigung der Behörde gilt,
ist offen. Für die Ersatzbescheinigung: binnen drei Monaten ab Ausstellung `ja`; für die andere darüber hinaus `offen`. -/
def bescheinigungAktuell (stichtag : Datum) (ersatz : Bool) (ausgestellt anzeige : Datum) : Option Wertung :=
  abFassung ab2024 stichtag <|
    let w := Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ausgestellt 3) anzeige
    if ersatz then w else if w = .ja then .ja else .offen

/-- Ersatzbescheinigung, ausgestellt Montag, 1. 3. 2027: am 1. 6. gültig, am 2. 6. nicht; die behördliche ist am 2. 6. offen; ohne durchgehende
Meldung ist eine Bescheinigung nötig. -/
theorem ooe_tanz_bescheinigung_grenze :
    bescheinigungAktuell ⟨2027, 8, 1⟩ true ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    bescheinigungAktuell ⟨2027, 8, 1⟩ true ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein ∧
    bescheinigungAktuell ⟨2027, 8, 1⟩ false ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .offen ∧
    bescheinigungNoetig ⟨2027, 1, 1⟩ false = some true ∧ bescheinigungNoetig ⟨2027, 1, 1⟩ true = some false := by decide +kernel

/-! ## Nachsicht (§ 3 Abs 2) -/

/-- § 3 Abs 2: Nachsicht von der dreijährigen Verwendung ist zu erteilen, wenn auf Grund der bisherigen Tätigkeit die Kenntnisse, Fähigkeiten und
Erfahrungen angenommen werden können (Wertung) und die übrigen Voraussetzungen erfüllt sind. -/
def nachsichtZuErteilen (stichtag : Datum) (antrag : Bool) (kenntnisse : Wertung) (uebrige : Bool) : Option Wertung :=
  abFassung ab2017 stichtag (Wertung.und (Wertung.ofBool (antrag && uebrige)) kenntnisse)

/-- Ohne Antrag oder ohne die übrigen Voraussetzungen nein; mit offener Annahme offen. -/
theorem nachsicht_faelle :
    nachsichtZuErteilen ⟨2027, 1, 1⟩ true .ja true = some .ja ∧ nachsichtZuErteilen ⟨2027, 1, 1⟩ false .ja true = some .nein ∧
    nachsichtZuErteilen ⟨2027, 1, 1⟩ true .ja false = some .nein ∧ nachsichtZuErteilen ⟨2027, 1, 1⟩ true .offen true = some .offen := by decide

/-! ## Untersagung wegen Missbrauchsgefahr (§ 4 Abs 1 Satz 2) -/

/-- § 4 Abs 1 Satz 2: Die Erteilung ist zu untersagen, wenn Tatsachen die Annahme rechtfertigen, dass der Betrieb zur Förderung des verbotenen Spiels,
der Hehlerei, der Unsittlichkeit oder der Trunksucht missbraucht werden würde (je Merkmal eine Wertung). -/
def untersagungMissbrauch (stichtag : Datum) (spiel hehlerei unsittlichkeit trunksucht : Wertung) : Option Wertung :=
  abFassung ab2024 stichtag (Wertung.oder spiel (Wertung.oder hehlerei (Wertung.oder unsittlichkeit trunksucht)))

/-- Ein Merkmal genügt; ohne jede Annahme nein; mit einer offenen offen. -/
theorem missbrauch_faelle :
    untersagungMissbrauch ⟨2027, 1, 1⟩ .nein .nein .nein .ja = some .ja ∧
    untersagungMissbrauch ⟨2027, 1, 1⟩ .nein .nein .nein .nein = some .nein ∧
    untersagungMissbrauch ⟨2027, 1, 1⟩ .nein .offen .nein .nein = some .offen := by decide

/-! ## Räume (§ 6 Abs 3) und Mitteilung -/

/-- Was für eine Änderung der Räume nötig ist (§ 6 Abs 3). -/
inductive Schritt where
  /-- Mitteilung an die Landesregierung genügt. -/
  | mitteilung
  /-- § 6 Abs 3 nennt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Verlegung einer ständigen Tanzschule oder vorübergehender Unterricht in einer weiteren, nicht angezeigten Räumlichkeit, je innerhalb
Oberösterreichs. -/
def raumaenderung (stichtag : Datum) (verlegungOderWeitererRaum innerhalbOoe : Bool) : Option Schritt :=
  abFassung ab2010 stichtag (if verlegungOderWeitererRaum && innerhalbOoe then .mitteilung else .nichtGeregelt)

/-- Ein Standortwechsel innerhalb des Landes braucht nur die Mitteilung. -/
theorem standort_nur_mitteilung :
    raumaenderung ⟨2027, 1, 1⟩ true true = some .mitteilung ∧ raumaenderung ⟨2027, 1, 1⟩ true false = some .nichtGeregelt ∧
    raumaenderung ⟨2027, 1, 1⟩ false true = some .nichtGeregelt := by decide

/-! ## Juristische Personen und Stellvertretung (§§ 8, 9) -/

/-- § 8: Eine juristische Person kann das Recht erhalten, wenn sie eine Vertreterin bestellt, die den Anforderungen der §§ 3 und 4 entspricht; ein
Verein außerdem nur, soweit er satzungsmäßig dazu berufen ist. -/
def juristischeKannErhalten (stichtag : Datum) (verein satzungsmaessigBerufen vertreterGeeignet : Bool) : Option Bool :=
  abFassung ab2010 stichtag (vertreterGeeignet && (!verein || satzungsmaessigBerufen))

/-- Der Verein braucht Satzung und Vertretung, die sonstige juristische Person nur die Vertretung. -/
theorem juristische_faelle :
    juristischeKannErhalten ⟨2027, 1, 1⟩ false false true = some true ∧ juristischeKannErhalten ⟨2027, 1, 1⟩ true false true = some false ∧
    juristischeKannErhalten ⟨2027, 1, 1⟩ true true true = some true ∧ juristischeKannErhalten ⟨2027, 1, 1⟩ false true false = some false := by decide

/-- § 9 Abs 2: Vertreten lassen darf sich die Inhaberin durch eine eigenberechtigte und vertrauenswürdige Person mit Befähigung nach § 3, deren
Bestellung angezeigt ist. § 7 Abs 1 und 2 gelten sinngemäß: Wurde untersagt, sagt der Text nicht, was das bewirkt (`offen`). -/
def stellvertretungWirksam (stichtag : Datum) (eigenberechtigt vertrauenswuerdig befaehigt angezeigt untersagt : Bool) : Option Wertung :=
  abFassung ab2010 stichtag <|
    if eigenberechtigt && vertrauenswuerdig && befaehigt && angezeigt then (if untersagt then .offen else .ja) else .nein

/-- § 9 Abs 1 und § 13 Abs 1 Z 3: Ist die Abwesenheit oder fehlende persönliche Leitung während der Unterrichtszeit eine Verwaltungsübertretung? Nicht,
wenn eine wirksam angezeigte Stellvertretung vertritt. -/
def abwesenheitUebertretung (stichtag : Datum) (anwesendUndLeitet stellvertreterVertritt : Bool) : Option Bool :=
  abFassung ab2013 stichtag (!anwesendUndLeitet && !stellvertreterVertritt)

/-- § 13 Abs 1 Z 2: Keine Mitteilung nach § 6 Abs 3, obwohl sie nötig war. -/
def mitteilungUnterlassen (stichtag : Datum) (schritt : Schritt) (erstattet : Bool) : Option Bool :=
  abFassung ab2013 stichtag (schritt == .mitteilung && !erstattet)

/-- Die Stellvertretung braucht alle vier Voraussetzungen; sie erspart die Anwesenheit. Die unterlassene Mitteilung ist eine Übertretung. -/
theorem stellvertretung_faelle :
    stellvertretungWirksam ⟨2027, 1, 1⟩ true true true true false = some .ja ∧
    stellvertretungWirksam ⟨2027, 1, 1⟩ true true true false false = some .nein ∧
    stellvertretungWirksam ⟨2027, 1, 1⟩ false true true true false = some .nein ∧
    stellvertretungWirksam ⟨2027, 1, 1⟩ true true true true true = some .offen ∧
    abwesenheitUebertretung ⟨2027, 1, 1⟩ false false = some true ∧ abwesenheitUebertretung ⟨2027, 1, 1⟩ false true = some false ∧
    abwesenheitUebertretung ⟨2027, 1, 1⟩ true false = some false ∧
    mitteilungUnterlassen ⟨2027, 1, 1⟩ .mitteilung false = some true ∧ mitteilungUnterlassen ⟨2027, 1, 1⟩ .mitteilung true = some false ∧
    mitteilungUnterlassen ⟨2027, 1, 1⟩ .nichtGeregelt false = some false := by decide

/-! ## Übergang auf Witwe und Nachkommen (§ 10 Abs 1) -/

/-- § 10 Abs 1: War die Anzeige binnen zwei Monaten (ab dem Tod, **Lesart**) rechtzeitig? -/
def anzeigeRechtzeitig (stichtag tod anzeige : Datum) : Option Wertung :=
  abFassung ab2010 stichtag (GrundverkehrFrist.behoerdenfrist tod (Datum.plusMonate tod 2) anzeige)

/-- Tod am 10. März 2020: Die zwei Monate enden rechnerisch am 10. Mai 2020 und berühren das Frühjahr 2020; am 12. Mai ist die Anzeige `offen`, am
31. Juli noch, am 1. August (nach der Verlängerung) verspätet. -/
theorem ooe_anzeige_2020 :
    anzeigeRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 3, 10⟩ ⟨2020, 5, 12⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 3, 10⟩ ⟨2020, 7, 31⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2020, 8, 1⟩ ⟨2020, 3, 10⟩ ⟨2020, 8, 1⟩ = some .nein := by decide +kernel

/-- Wer fortsetzt. -/
inductive Fortsetzer where
  /-- Witwer oder Witwe: ob wiederverheiratet und ob die Ehe aus dem eigenen Verschulden gerichtlich geschieden war. -/
  | witwe (wiederverheiratet geschiedenAusVerschulden : Bool)
  /-- Erbberechtigter Nachkomme mit Geburtstag. -/
  | nachkomme (erbberechtigt : Bool) (geburt : Datum)
  deriving Repr

/-- § 10 Abs 1: Darf am `stichtag` fortgesetzt werden? Voraussetzungen neben dem Status: rechtzeitige Anzeige (`anzeige`) und gleichzeitig
bestellte Stellvertretung (`stellvertreter`). Nachkommen bis zur erreichten Großjährigkeit (18. Geburtstag; am Tag selbst offen). -/
def fortsetzungErlaubt (stichtag : Datum) (f : Fortsetzer) (anzeige : Wertung) (stellvertreter : Bool) : Option Wertung :=
  abFassung ab2010 stichtag <|
    let status : Wertung :=
      match f with
      | .witwe wv gv => Wertung.ofBool (!wv && !gv)
      | .nachkomme erb geburt =>
        Wertung.und (Wertung.ofBool erb)
          (if !Datum.vollendetAmAnfang geburt stichtag 18 then .ja
           else if !Datum.vollendetNachAblauf geburt stichtag 18 then .offen
           else .nein)
    Wertung.und status (Wertung.und anzeige (Wertung.ofBool stellvertreter))

/-- Grenzen: Witwe bis zur Wiederverheiratung; geschieden aus Verschulden nein; Nachkomme (geboren 1. 3. 2011) bis zum Vortag des 18. Geburtstags `ja`,
am 1. 3. 2029 `offen`, danach `nein`; ohne Stellvertretung nein. Anzeige (Tod Montag, 1. 3. 2027): am 3. 5. 2027 (Montag nach dem Ende am Samstag,
1. 5.) `offen`, am 4. 5. `nein`. -/
theorem ooe_fortsetzung_grenze :
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe false false) .ja true = some .ja ∧
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe true false) .ja true = some .nein ∧
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe false true) .ja true = some .nein ∧
    fortsetzungErlaubt ⟨2029, 2, 28⟩ (.nachkomme true ⟨2011, 3, 1⟩) .ja true = some .ja ∧
    fortsetzungErlaubt ⟨2029, 3, 1⟩ (.nachkomme true ⟨2011, 3, 1⟩) .ja true = some .offen ∧
    fortsetzungErlaubt ⟨2029, 3, 2⟩ (.nachkomme true ⟨2011, 3, 1⟩) .ja true = some .nein ∧
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.nachkomme false ⟨2011, 3, 1⟩) .ja true = some .nein ∧
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe false false) .ja false = some .nein ∧
    anzeigeRechtzeitig ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = some .nein ∧
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe false false) .nein true = some .nein := by decide +kernel

/-! ## Veranstaltungen (§ 11 Abs 1) und Strafen (§ 13) -/

/-- § 11 Abs 1: Ist die Veranstaltung zulässig? Beide Voraussetzungen nach dem Schwerpunkt (Wertungen): vorwiegend Unterricht und Übung, nicht
vorwiegend reine Unterhaltung. Zulässigkeit im Sinn dieser Bestimmung. -/
def veranstaltungVorwiegendUnterricht (stichtag : Datum) (vorwiegendUnterricht vorwiegendUnterhaltung : Wertung) : Option Wertung :=
  abFassung ab2010 stichtag (Wertung.und vorwiegendUnterricht (Wertung.nicht vorwiegendUnterhaltung))

/-- Vorwiegend Unterricht ja, reine Unterhaltung nein. -/
theorem veranstaltung_faelle :
    veranstaltungVorwiegendUnterricht ⟨2027, 1, 1⟩ .ja .nein = some .ja ∧
    veranstaltungVorwiegendUnterricht ⟨2027, 1, 1⟩ .nein .ja = some .nein ∧
    veranstaltungVorwiegendUnterricht ⟨2027, 1, 1⟩ .offen .nein = some .offen := by decide

/-- Höchststrafe: Geldstrafe in Cent und Freiheitsstrafe in Tagen; strafweise Untersagung für ein Jahr nur im Wiederholungsfall (Ermessen). -/
structure Rahmen where
  geldCent : Nat
  freiheitTage : Nat
  untersagungMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 2. -/
def strafrahmen (stichtag : Datum) (wiederholung : Bool) : Option Rahmen :=
  abFassung ab2013 stichtag ⟨22000, 14, wiederholung⟩

/-- 220 Euro, zwei Wochen; die Untersagung nur im Wiederholungsfall. -/
theorem ooe_strafrahmen_werte :
    strafrahmen ⟨2027, 1, 1⟩ false = some ⟨22000, 14, false⟩ ∧ strafrahmen ⟨2027, 1, 1⟩ true = some ⟨22000, 14, true⟩ ∧
    strafrahmen ⟨2013, 1, 31⟩ true = none := by decide

end AustrianLawLean.OoeTanzG.Betrieb
