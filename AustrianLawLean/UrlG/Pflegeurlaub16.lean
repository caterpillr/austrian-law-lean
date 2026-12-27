import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.Grundlagen.Ablaufhemmung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UrlG.Pflegefreistellung

/-!
# Pflegefreistellung: Gründe, zweite Woche, Urlaub ohne Vereinbarung, Kündigung (§§ 16, 18a UrlG)

Wer wegen eines kranken Angehörigen, eines ausgefallenen Betreuers des Kindes oder eines Spitalaufenthalts eines kleinen Kindes
nicht arbeiten kann, bekommt bis zu einer Wochenarbeitszeit je Arbeitsjahr weiter bezahlt, für ein krankes Kind unter Umständen
eine zweite. Ergänzt `UrlG.Pflegefreistellung` (Altersgrenzen).

**Befund:** Die Frist von zwei Wochen nach der Pflegefreistellung kann an einem freien Tag enden; dann bleibt offen, ob sie auf
den nächsten Werktag rückt (`hemmung_zwei_wochen`).

**Befund:** Die Kündigungsanfechtung wegen Pflegefreistellung scheitert, wenn ein anderes Motiv des Arbeitgebers
wahrscheinlicher ist (`anfechtung_anderes_motiv`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, UrlG (Gesetzesnummer `10008376`): § 16 (`NOR40255835`),
§ 18a (`NOR40255837`), § 19 (`NOR40255836`).

Zitate:
* **§ 16 Abs 1 UrlG:** „so hat er Anspruch auf Fortzahlung des Entgelts bis zum Höchstausmaß seiner regelmäßigen wöchentlichen
  Arbeitszeit innerhalb eines Arbeitsjahres.“
* **§ 16 Abs 3 UrlG:** „kann zu einem in Abs. 2 genannten Zweck Urlaub ohne vorherige Vereinbarung mit dem Arbeitgeber
  angetreten werden.“
* **§ 16 Abs 4 UrlG:** „auch jener Arbeitnehmer Anspruch auf Freistellung von der Arbeitsleistung nach Abs. 2 und 3, der nicht
  mit seinem erkrankten Kind (Wahl- oder Pflegekind) im gemeinsamen Haushalt lebt.“
* **§ 16 Abs 5 UrlG:** „Der Arbeitnehmer muss die schriftliche Begründung bei sonstigem Ausschluss des Rechts auf Ausstellung
  binnen fünf Kalendertagen ab dem Zugang der Kündigung verlangen.“
* **§ 18a UrlG:** „bleibt bis zum Ablauf von zwei Wochen nach Ende der Pflegefreistellung gehemmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, OGH, Rechtssätze zu § 16 (7 Treffer).

* OGH **RS0108753** (`ECLI:AT:OGH0002:1997:RS0108753`): »Für die Inanspruchnahme der Pflegefreistellung ist keine Vereinbarung
  mit dem Arbeitgeber und keine Genehmigung durch diesen erforderlich.«
* OGH **RS0077340** (`ECLI:AT:OGH0002:1992:RS0077340`): »Voraussetzung der Pflegefreistellung ist nicht, daß die
  Pflegebedürftigkeit des nahen Angehörigen während der gesamten Zeit besteht, sondern daß die erforderliche Betreuung mit der
  Erbringung der Arbeitsleistung unvereinbar ist. (§ 48 ASGG).«
* OGH **RS0116927** (`ECLI:AT:OGH0002:2002:RS0116927`): »Bei Auftreten eines Pflegebedarfs für Angehörige während des Urlaubs
  ist, soferne die Voraussetzungen nach § 16 UrlG gegeben sind, eine Unterbrechung des Urlaubs analog der Bestimmung des § 5 Abs 1
  UrlG angezeigt.«
* OGH **RS0100005** (`ECLI:AT:OGH0002:1996:RS0100005`), zur damaligen Fassung: »Bei dem Katalog der in dieser Bestimmung
  genannten Personen handelt es sich um eine taxative Aufzählung. Eine analoge Anwendung auf ein Stiefkind ist nicht möglich,
  zumal in der Rechtsordnung anderweitige Regelungen vorgesehen sind, die eine sonst allenfalls als unsachlich empfundene
  Verschiedenbehandlung grundsätzlich gleichartiger Fälle verhindern.« Die geltende Fassung nennt leibliche Kinder des anderen
  Ehegatten, Partners oder Lebensgefährten im Haushalt.

## Annahmen

* § 16 Abs 1 Z 1, Abs 5 und § 18a gelten in dieser Fassung seit 1. November 2023 (§ 19 Abs 14); für frühere Tage antworten
  `grundPflege`, `anfechtungErfolg`, die Fristen nach Abs 5 und `fristEnde` mit offen oder `none`. Abs 2 bis 4 sagen für den
  Anspruch auf die zweite Woche schon davor dasselbe.
* § 18a: Das Ende der Hemmung rechnet `Grundlagen.Ablaufhemmung.ende` (derselbe Kern wie § 9a AngG).
* § 105 Abs 5 ArbVG gilt sinngemäß: Das Motiv rechnet `ArbVG.Kuendigungsanfechtung.motivErfolgreich`; der Kläger macht die
  Kündigung wegen der Pflegefreistellung glaubhaft.
* Die Freistellung ist in Stunden gerechnet: eine Wochenarbeitszeit je Arbeitsjahr.
* „Krank“, „notwendige Pflege“, Ausfall der Betreuung und die Gründe des § 15d Abs 2 MSchG sind Eingaben.
* Die Fristen des Abs 5 (fünf Kalendertage) werden wie Fristen für eine Erklärung nach § 903 ABGB gerechnet: ein Ende am
  Samstag, Sonntag oder Feiertag rückt nach, beim Karfreitag offen (`Regel.zivilrecht`).

## Nicht modelliert

* @nicht-modelliert 10008376/p16/abs5/satz6: ohne Begründung bleibt die Kündigung wirksam; keine Folge für die Rechnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 18a UrlG, OGH RS0108753, RS0116927 | `zweite_woche_beispiele`, `hemmung_zwei_wochen`, `anfechtung_anderes_motiv`

namespace AustrianLawLean.UrlG.Pflegeurlaub16

open Grundlagen (Datum)
open Grundlagen.Wertung
open Grundlagen.Fristende (argKalender Regel Ende)

/-- In welcher Beziehung die kranke Person steht. -/
inductive Person where
  | ehegatte
  | eingetragenerPartner
  | lebensgefaehrte
  /-- in gerader Linie verwandt, etwa Eltern, Kinder, Enkel -/
  | geradeLinie
  | wahlOderPflegekind
  /-- leibliches Kind des Ehegatten, Partners oder Lebensgefährten -/
  | kindDesPartners
  | sonstige
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 2: Ist die Person ein naher Angehöriger? Das Kind des Partners nur im gemeinsamen Haushalt.
@key 10008376/p16/abs1/s1/satz2 -/
def nahAngehoerig (p : Person) (imHaushalt : Bool) : Bool :=
  match p with
  | .kindDesPartners => imHaushalt
  | .sonstige => false
  | _ => true

/-- Seit wann § 16 Abs 1 Z 1, Abs 4 und 5 und § 18a in dieser Fassung gelten (§ 19 Abs 14): 1. November 2023.
@key 10008376/p19/abs14 -/
def neueFassungAb : Datum := ⟨2023, 11, 1⟩

/-- § 16 Abs 1 Z 1: Notwendige Pflege eines erkrankten nahen Angehörigen oder einer im gemeinsamen Haushalt lebenden Person am Tag
`tag`. Vor dem 1. November 2023 `offen` (andere Fassung); `none`: ungültiges Datum.
@key 10008376/p16/abs1/z1 -/
def grundPflege (tag : Datum) (p : Person) (imHaushalt krank pflegeNotwendig : Bool) : Option Wertung :=
  if !tag.gueltig then none
  else if Datum.lt tag neueFassungAb then some .offen
  else some (.ofBool ((nahAngehoerig p imHaushalt || imHaushalt) && krank && pflegeNotwendig))

/-- § 16 Abs 1 Z 2: Betreuung des eigenen, Wahl- oder Pflegekindes, oder des im Haushalt lebenden Kindes des Partners, weil die
ständige Betreuungsperson aus den Gründen des § 15d Abs 2 Z 1 bis 5 MSchG ausfällt.
@key 10008376/p16/abs1/z2 -/
def grundBetreuung (eigenesOderPflegekind partnerKindImHaushalt ausfallDerBetreuung betreuungNotwendig : Bool) : Bool :=
  (eigenesOderPflegekind || partnerKindImHaushalt) && ausfallDerBetreuung && betreuungNotwendig

/-- § 16 Abs 1: Restanspruch der ersten Woche in Stunden. `verhindert` heißt nachweislich aus einem der Gründe Z 1 bis 3.
@key 10008376/p16/abs1/satz1, 10008376/p16/abs1/s1 -/
def restErsteWocheStunden (verhindert : Bool) (wochenStunden verbraucht : Nat) : Nat :=
  if verhindert then wochenStunden - verbraucht else 0

/-- § 16 Abs 2 und 4: Die zweite Woche. Die erste ist verbraucht; das Kind ist erkrankt und pflegebedürftig, es ist das eigene, Wahl-
oder Pflegekind (im gemeinsamen Haushalt oder, nach Abs 4, auch außerhalb) oder das Kind des Partners im Haushalt; es hat das
zwölfte Lebensjahr noch nicht überschritten; es gibt keine andere Entgeltfortzahlung für diesen Zeitraum. Beim Alter von genau
12: offen.
@key 10008376/p16/abs2, 10008376/p16/abs4 -/
def zweiteWoche (ersteVerbraucht eigenesKind partnerKindImHaushalt erkrankt pflegeNotwendig andereEntgeltfortzahlung : Bool)
    (kindAlter : Nat) : Wertung :=
  if ersteVerbraucht && (eigenesKind || partnerKindImHaushalt) && erkrankt && pflegeNotwendig && !andereEntgeltfortzahlung then
    match UrlG.Pflegefreistellung.weitereWoche kindAlter with
    | some true => .ja
    | some false => .nein
    | none => .offen
  else .nein

/-- § 16 Abs 2: Rest der zweiten Woche in Stunden (Höchstausmaß eine weitere Wochenarbeitszeit), wenn `zweiteWoche` sie gibt;
`none`, wenn offen ist, ob es sie gibt.
@key 10008376/p16/abs2 -/
def restZweiteWocheStunden (anspruch : Wertung) (wochenStunden verbraucht : Nat) : Option Nat :=
  match anspruch with
  | .ja => some (wochenStunden - verbraucht)
  | .nein => some 0
  | .offen => none

/-- § 16 Abs 3: Urlaub ohne vorherige Vereinbarung, wenn der Anspruch auf Entgeltfortzahlung aus diesen Gründen erschöpft ist,
zu einem Zweck des Abs 2 (`zweck` wie bei der zweiten Woche, nur ohne die Bedingung zur ersten).
@key 10008376/p16/abs3 -/
def urlaubOhneVereinbarung (anspruchErschoepft : Bool) (zweck : Wertung) : Wertung :=
  if anspruchErschoepft then zweck else .nein

/-- § 16 Abs 5 Satz 1 und 2 mit § 105 Abs 5 ArbVG: Hat die Anfechtung der Kündigung wegen der Pflegefreistellung Erfolg?
`glaubhaft`: Der Arbeitnehmer hat glaubhaft gemacht, dass die Freistellung das Motiv war. `anderesMotivWahrscheinlicher`: Bei
Abwägung aller Umstände ist ein anderes, vom Arbeitgeber glaubhaft gemachtes Motiv wahrscheinlicher; dann ist abzuweisen.
Vor dem 1. November 2023 `offen`; `none`: ungültiges Datum.
@key 10008376/p16/abs5/satz1, 10008376/p16/abs5/satz2 -/
def anfechtungErfolg (kuendigungAm : Datum) (glaubhaft anderesMotivWahrscheinlicher : Wertung) : Option Wertung :=
  if !kuendigungAm.gueltig then none
  else if Datum.lt kuendigungAm neueFassungAb then some .offen
  else some (Wertung.und glaubhaft (ArbVG.Kuendigungsanfechtung.motivErfolgreich
    { monateImBetrieb := 0, brStellung := .keineStellungnahme, motiv := some .anspruchsgeltendmachung,
      anderesMotivWahrscheinlicher }))

/-- § 16 Abs 5 Satz 3 und 4: Wurde die schriftliche Begründung der Kündigung rechtzeitig verlangt? Fünf Kalendertage ab Zugang.
`none`: ungültiges Datum oder Verlangen vor dem Zugang; vor dem 1. November 2023 `offen`.
@key 10008376/p16/abs5/satz3, 10008376/p16/abs5/satz4 -/
def begruendungVerlangtRechtzeitig (zugang verlangt : Datum) (schriftlich : Bool) : Option Wertung :=
  if !(zugang.gueltig && verlangt.gueltig && Datum.le zugang verlangt) then none
  else if Datum.lt zugang neueFassungAb then some .offen
  else if !schriftlich then some .nein
  else some ((Regel.zivilrecht.ende (argKalender .offen) (Datum.toTag (zugang.plusTage 5))).rechtzeitig (Datum.toTag verlangt))

/-- § 16 Abs 5 Satz 5: Der Arbeitgeber muss die Begründung fünf Kalendertage ab Zugang des Verlangens ausstellen. `none`:
ungültiges Datum oder Ausstellung vor dem Verlangen; vor dem 1. November 2023 `offen`.
@key 10008376/p16/abs5/satz5 -/
def begruendungRechtzeitigAusgestellt (zugangVerlangen ausgestellt : Datum) : Option Wertung :=
  if !(zugangVerlangen.gueltig && ausgestellt.gueltig && Datum.le zugangVerlangen ausgestellt) then none
  else if Datum.lt zugangVerlangen neueFassungAb then some .offen
  else some ((Regel.zivilrecht.ende (argKalender .offen) (Datum.toTag (zugangVerlangen.plusTage 5))).rechtzeitig
    (Datum.toTag ausgestellt))

/-- § 18a: Ende einer Verjährungs- oder Verfallsfrist, die am `ablauf` enden würde. Ansprüche, die bei Beginn der Pflegefreistellung
schon erworben waren, verjähren oder verfallen frühestens zwei Wochen nach deren Ende; an einem freien Tag bleibt offen, ob
das Ende auf den nächsten Werktag rückt (`Grundlagen.Ablaufhemmung.ende`). `none`: Freistellung vor dem 1. November 2023
(andere Fassung), ungültiges Datum oder Ende vor dem Beginn.
@key 10008376/p18a/t1 -/
def fristEnde (vorBeginnErworben : Bool) (ablauf beginn ende : Datum) : Option Ende :=
  if !(ablauf.gueltig && beginn.gueltig && ende.gueltig && Datum.le beginn ende) || Datum.lt beginn neueFassungAb then none
  else some (Grundlagen.Ablaufhemmung.ende ablauf vorBeginnErworben beginn ende)

/-! ### Sätze -/

/-- Zweite Woche: unter 12 ja, mit 12 offen, ab 13 nein. Ohne verbrauchte erste Woche, ohne Krankheit oder bei anderer
Entgeltfortzahlung nein; für das Kind des Partners nur im Haushalt. Der Rest ist eine Wochenarbeitszeit ohne Verbrauch. -/
theorem zweite_woche_beispiele :
    zweiteWoche true true false true true false 8 = .ja ∧ zweiteWoche true true false true true false 12 = .offen ∧
    zweiteWoche true true false true true false 13 = .nein ∧ zweiteWoche false true false true true false 8 = .nein ∧
    zweiteWoche true true false true true true 8 = .nein ∧ zweiteWoche true false false true true false 8 = .nein ∧
    zweiteWoche true true false false true false 8 = .nein ∧ zweiteWoche true false true true true false 8 = .ja ∧
    restZweiteWocheStunden .ja 40 30 = some 10 ∧ restZweiteWocheStunden .ja 40 50 = some 0 ∧
    restZweiteWocheStunden .nein 40 0 = some 0 ∧ restZweiteWocheStunden .offen 40 0 = none := by decide

/-- Kein Urlaub ohne Vereinbarung, solange der Anspruch nicht erschöpft ist. -/
theorem vor_erschoepfung_nie (w : Wertung) : urlaubOhneVereinbarung false w = .nein := rfl

/-- Die Verfallsfrist läuft nicht vor zwei Wochen nach Ende der Pflegefreistellung ab; endet die Freistellung am 14. März 2026, ist
der 28. März ein Samstag und das Ende offen bis Montag, dem 30. März. -/
theorem hemmung_zwei_wochen :
    fristEnde true ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some (.am (Datum.toTag ⟨2026, 3, 27⟩)) ∧
    fristEnde true ⟨2026, 4, 30⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some (.am (Datum.toTag ⟨2026, 4, 30⟩)) ∧
    fristEnde true ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 14⟩ =
      some (.offen (Datum.toTag ⟨2026, 3, 28⟩) (Datum.toTag ⟨2026, 3, 30⟩)) ∧
    fristEnde false ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some (.am (Datum.toTag ⟨2026, 3, 10⟩)) ∧
    fristEnde true ⟨2023, 10, 10⟩ ⟨2023, 10, 9⟩ ⟨2023, 10, 13⟩ = none := by decide +kernel

/-- Ein anderes, wahrscheinlicheres Motiv führt zur Abweisung; ohne Glaubhaftmachung kein Erfolg; unbekannt: offen. -/
theorem anfechtung_anderes_motiv :
    anfechtungErfolg ⟨2026, 3, 5⟩ .ja .ja = some .nein ∧ anfechtungErfolg ⟨2026, 3, 5⟩ .ja .nein = some .ja ∧
    anfechtungErfolg ⟨2026, 3, 5⟩ .nein .nein = some .nein ∧ anfechtungErfolg ⟨2026, 3, 5⟩ .ja .offen = some .offen ∧
    anfechtungErfolg ⟨2023, 10, 31⟩ .ja .nein = some .offen ∧ anfechtungErfolg ⟨2023, 11, 1⟩ .ja .nein = some .ja ∧
    anfechtungErfolg ⟨2026, 2, 30⟩ .ja .nein = none := by decide

/-- Das Kind des Partners außerhalb des Haushalts ist kein naher Angehöriger; die Eltern sind es auch ohne gemeinsamen
Haushalt, nach der seit 1. November 2023 geltenden Fassung. -/
theorem pflege_angehoerige :
    nahAngehoerig .kindDesPartners false = false ∧ nahAngehoerig .geradeLinie false = true ∧
    nahAngehoerig .sonstige true = false ∧ grundPflege ⟨2026, 3, 5⟩ .sonstige true true true = some .ja ∧
    grundPflege ⟨2026, 3, 5⟩ .sonstige false true true = some .nein ∧
    grundPflege ⟨2026, 3, 5⟩ .geradeLinie false true true = some .ja ∧
    grundPflege ⟨2020, 3, 5⟩ .geradeLinie false true true = some .offen ∧
    grundPflege ⟨2023, 11, 1⟩ .geradeLinie false true true = some .ja ∧
    grundPflege ⟨2026, 2, 30⟩ .geradeLinie false true true = none := by decide

/-- Pflege und Betreuung verlangen jede ihrer Voraussetzungen; die erste Woche ist eine Wochenarbeitszeit. -/
theorem pflege_gruende_beispiele :
    grundPflege ⟨2026, 3, 5⟩ .ehegatte false false true = some .nein ∧
    grundPflege ⟨2026, 3, 5⟩ .ehegatte false true false = some .nein ∧
    grundBetreuung true false true true = true ∧ grundBetreuung false true true true = true ∧
    grundBetreuung false false true true = false ∧ grundBetreuung true false false true = false ∧
    grundBetreuung true false true false = false ∧ restErsteWocheStunden true 40 16 = 24 ∧
    restErsteWocheStunden false 40 16 = 0 := by decide

/-- Zugang am Donnerstag, 5. März 2026: Am fünften Tag ist das Verlangen noch rechtzeitig, am sechsten nicht; dasselbe für die
Ausstellung. Vor dem Zugang liegt nichts. -/
theorem begruendung_fuenf_tage :
    begruendungVerlangtRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 10⟩ true = some .ja ∧
    begruendungVerlangtRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 11⟩ true = some .nein ∧
    begruendungVerlangtRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 10⟩ false = some .nein ∧
    begruendungVerlangtRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 4⟩ true = none ∧
    begruendungVerlangtRechtzeitig ⟨2020, 3, 5⟩ ⟨2020, 3, 6⟩ true = some .offen ∧
    begruendungRechtzeitigAusgestellt ⟨2026, 3, 5⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    begruendungRechtzeitigAusgestellt ⟨2026, 3, 5⟩ ⟨2026, 3, 11⟩ = some .nein ∧
    begruendungRechtzeitigAusgestellt ⟨2026, 3, 5⟩ ⟨2026, 3, 4⟩ = none ∧
    begruendungRechtzeitigAusgestellt ⟨2020, 3, 5⟩ ⟨2020, 3, 6⟩ = some .offen := by decide +kernel

/-- Grenztage des § 18a: neue Fassung ab 1. November 2023; eine Frist, die am ersten Tag der Freistellung oder am 13. Tag danach
abliefe, läuft erst am 14. ab (27. März 2026, Freitag), eine spätere bleibt; ein Ende vor dem Beginn ist unmöglich. -/
theorem pflege_hemmung_grenztage :
    fristEnde true ⟨2023, 11, 1⟩ ⟨2023, 11, 1⟩ ⟨2023, 11, 3⟩ = some (.am (Datum.toTag ⟨2023, 11, 17⟩)) ∧
    fristEnde true ⟨2023, 11, 1⟩ ⟨2023, 10, 31⟩ ⟨2023, 11, 3⟩ = none ∧
    fristEnde true ⟨2026, 3, 26⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some (.am (Datum.toTag ⟨2026, 3, 27⟩)) ∧
    fristEnde true ⟨2026, 3, 30⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some (.am (Datum.toTag ⟨2026, 3, 30⟩)) ∧
    fristEnde true ⟨2026, 3, 30⟩ ⟨2026, 3, 13⟩ ⟨2026, 3, 9⟩ = none := by decide +kernel

/-- Das Kind des Partners außerhalb des Haushalts gibt keinen Pflegegrund. Endet die Frist von fünf Tagen am Karfreitag, 3. April
2026, ist offen, ob das Verlangen am Dienstag nach Ostern noch rechtzeitig ist. -/
theorem partnerkind_und_karfreitag :
    grundPflege ⟨2026, 3, 29⟩ .kindDesPartners false true true = some .nein ∧
    begruendungVerlangtRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 4, 7⟩ true = some .offen ∧
    begruendungRechtzeitigAusgestellt ⟨2026, 3, 29⟩ ⟨2026, 4, 7⟩ = some .offen := by decide +kernel

/-- Am Tag des Zugangs ist das Verlangen schon möglich und die neue Fassung gilt schon am 1. November 2023; eine
Freistellung von einem Tag hemmt auch. -/
theorem pflege_erste_tage :
    begruendungVerlangtRechtzeitig ⟨2023, 11, 1⟩ ⟨2023, 11, 1⟩ true = some .ja ∧
    begruendungRechtzeitigAusgestellt ⟨2023, 11, 1⟩ ⟨2023, 11, 1⟩ = some .ja ∧
    fristEnde true ⟨2026, 3, 13⟩ ⟨2026, 3, 13⟩ ⟨2026, 3, 13⟩ = some (.am (Datum.toTag ⟨2026, 3, 27⟩)) := by decide +kernel

end AustrianLawLean.UrlG.Pflegeurlaub16
