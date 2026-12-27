import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UrlG.Pflegefreistellung

/-!
# Pflegefreistellung: Gründe, zweite Woche, Urlaub ohne Vereinbarung, Kündigung (§§ 16, 18a UrlG)

Wer wegen eines kranken Angehörigen, eines ausgefallenen Betreuers des Kindes oder eines Spitalaufenthalts eines kleinen Kindes
nicht arbeiten kann, bekommt bis zu einer Wochenarbeitszeit je Arbeitsjahr weiter bezahlt, für ein krankes Kind unter Umständen
eine zweite. Ergänzt `UrlG.Pflegefreistellung` (Altersgrenzen).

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

* Die Freistellung ist in Stunden gerechnet: eine Wochenarbeitszeit je Arbeitsjahr.
* „Krank“, „notwendige Pflege“, Ausfall der Betreuung und die Gründe des § 15d Abs 2 MSchG sind Eingaben.
* Die Fristen des Abs 5 (fünf Kalendertage) werden wie Fristen für eine Erklärung nach § 903 ABGB gerechnet: ein Ende am
  Samstag, Sonntag oder Feiertag rückt nach, beim Karfreitag offen (`Regel.zivilrecht`).

## Nicht modelliert

Die Einzelheiten der Anfechtung (§ 105 Abs 5 ArbVG) sind nicht gerechnet. Vor dem 1. November 2023 galten andere Fassungen;
für diese Zeit antworten die Funktionen mit offen.

* @nicht-modelliert 10008376/p16/abs5/satz2: Verweis auf § 105 Abs 5 ArbVG (Anfechtungsverfahren)
* @nicht-modelliert 10008376/p16/abs5/satz6: ohne Begründung bleibt die Kündigung wirksam; keine Folge für die Rechnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 18a UrlG, OGH RS0108753, RS0116927 | `zweite_woche_beispiele`, `hemmung_zwei_wochen`

namespace AustrianLawLean.UrlG.Pflegeurlaub16

open Grundlagen (Datum)
open Grundlagen.Wertung
open Grundlagen.Fristende (argKalender Regel)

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

/-- § 16 Abs 1 Z 1: Notwendige Pflege eines erkrankten nahen Angehörigen oder einer im gemeinsamen Haushalt lebenden Person.
@key 10008376/p16/abs1/z1 -/
def grundPflege (p : Person) (imHaushalt krank pflegeNotwendig : Bool) : Bool :=
  (nahAngehoerig p imHaushalt || imHaushalt) && krank && pflegeNotwendig

/-- § 16 Abs 1 Z 2: Betreuung des eigenen, Wahl- oder Pflegekindes, oder des im Haushalt lebenden Kindes des Partners, weil die
ständige Betreuungsperson aus den Gründen des § 15d Abs 2 Z 1 bis 5 MSchG ausfällt.
@key 10008376/p16/abs1/z2 -/
def grundBetreuung (eigenesOderPflegekind partnerKindImHaushalt ausfallDerBetreuung betreuungNotwendig : Bool) : Bool :=
  (eigenesOderPflegekind || partnerKindImHaushalt) && ausfallDerBetreuung && betreuungNotwendig

/-- § 16 Abs 1: Restanspruch der ersten Woche in Stunden. `verhindert` heißt nachweislich aus einem der Gründe Z 1 bis 3.
@key 10008376/p16/abs1/satz1, 10008376/p16/abs1/s1 -/
def restErsteWocheStunden (verhindert : Bool) (wochenStunden verbraucht : Nat) : Nat :=
  if verhindert then wochenStunden - verbraucht else 0

/-- § 16 Abs 2 und 4: Die zweite Woche. Die erste ist verbraucht; das kranke, pflegebedürftige Kind ist das eigene, Wahl- oder Pflegekind (im
gemeinsamen Haushalt oder, nach Abs 4, auch außerhalb) oder das Kind des Partners im Haushalt; es hat das zwölfte Lebensjahr
noch nicht überschritten; es gibt keine andere Entgeltfortzahlung für diesen Zeitraum. Beim Alter von genau 12: offen.
@key 10008376/p16/abs2, 10008376/p16/abs4 -/
def zweiteWoche (ersteVerbraucht eigenesKind partnerKindImHaushalt pflegeNotwendig andereEntgeltfortzahlung : Bool)
    (kindAlter : Nat) : Wertung :=
  if ersteVerbraucht && (eigenesKind || partnerKindImHaushalt) && pflegeNotwendig && !andereEntgeltfortzahlung then
    match UrlG.Pflegefreistellung.weitereWoche kindAlter with
    | some true => .ja
    | some false => .nein
    | none => .offen
  else .nein

/-- § 16 Abs 3: Urlaub ohne vorherige Vereinbarung, wenn der Anspruch auf Entgeltfortzahlung aus diesen Gründen erschöpft ist,
zu einem Zweck des Abs 2 (`zweck` wie bei der zweiten Woche, nur ohne die Bedingung zur ersten).
@key 10008376/p16/abs3 -/
def urlaubOhneVereinbarung (anspruchErschoepft : Bool) (zweck : Wertung) : Wertung :=
  if anspruchErschoepft then zweck else .nein

/-- § 16 Abs 5 Satz 1: Ist eine Anfechtung der Kündigung wegen der Pflegefreistellung möglich? Ja, wenn die Kündigung wegen der
beabsichtigten oder genommenen Freistellung erfolgt; sonst gibt diese Bestimmung nichts.
@key 10008376/p16/abs5/satz1 -/
def anfechtbarWegenPflege (wegenPflegefreistellung : Bool) : Wertung :=
  if wegenPflegefreistellung then .ja else .offen

/-- § 16 Abs 5 Satz 3 und 4: Wurde die schriftliche Begründung der Kündigung rechtzeitig verlangt? Fünf Kalendertage ab Zugang.
@key 10008376/p16/abs5/satz3, 10008376/p16/abs5/satz4 -/
def begruendungVerlangtRechtzeitig (zugang verlangt : Datum) (schriftlich : Bool) : Wertung :=
  if !schriftlich then .nein
  else (Regel.zivilrecht.ende (argKalender .offen) (Datum.toTag (zugang.plusTage 5))).rechtzeitig (Datum.toTag verlangt)

/-- § 16 Abs 5 Satz 5: Der Arbeitgeber muss die Begründung fünf Kalendertage ab Zugang des Verlangens ausstellen.
@key 10008376/p16/abs5/satz5 -/
def begruendungRechtzeitigAusgestellt (zugangVerlangen ausgestellt : Datum) : Wertung :=
  (Regel.zivilrecht.ende (argKalender .offen) (Datum.toTag (zugangVerlangen.plusTage 5))).rechtzeitig (Datum.toTag ausgestellt)

/-- Seit wann § 16 Abs 1 Z 1, Abs 4 und 5 und § 18a in dieser Fassung gelten (§ 19 Abs 14): 1. November 2023.
@key 10008376/p19/abs14 -/
def neueFassungAb : Datum := ⟨2023, 11, 1⟩

/-- § 18a: Frühestes Ende einer Verjährungs- oder Verfallsfrist. Ansprüche, die bei Beginn der Pflegefreistellung schon erworben
waren, verjähren oder verfallen frühestens zwei Wochen nach deren Ende. `none` für eine Pflegefreistellung vor dem 1. November
2023 (andere Fassung).
@key 10008376/p18a/t1 -/
def fristEnde (vorBeginnErworben : Bool) (ablauf beginn ende : Datum) : Option Datum :=
  if Datum.lt beginn neueFassungAb then none
  else if vorBeginnErworben && Datum.le beginn ablauf && Datum.lt ablauf (ende.plusTage 14) then some (ende.plusTage 14)
  else some ablauf

/-! ### Sätze -/

/-- Zweite Woche: unter 12 ja, mit 12 offen, ab 13 nein. Ohne verbrauchte erste Woche oder bei anderer Entgeltfortzahlung nein;
für das Kind des Partners nur im Haushalt. -/
theorem zweite_woche_beispiele :
    zweiteWoche true true false true false 8 = .ja ∧ zweiteWoche true true false true false 12 = .offen ∧
    zweiteWoche true true false true false 13 = .nein ∧ zweiteWoche false true false true false 8 = .nein ∧
    zweiteWoche true true false true true 8 = .nein ∧ zweiteWoche true false false true false 8 = .nein := by decide

/-- Kein Urlaub ohne Vereinbarung, solange der Anspruch nicht erschöpft ist. -/
theorem vor_erschoepfung_nie (w : Wertung) : urlaubOhneVereinbarung false w = .nein := rfl

/-- Die Verfallsfrist läuft nicht vor zwei Wochen nach Ende der Pflegefreistellung ab. -/
theorem hemmung_zwei_wochen :
    fristEnde true ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some ⟨2026, 3, 27⟩ ∧
    fristEnde true ⟨2026, 4, 30⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some ⟨2026, 4, 30⟩ ∧
    fristEnde true ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some ⟨2026, 3, 1⟩ ∧
    fristEnde false ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some ⟨2026, 3, 10⟩ ∧
    fristEnde true ⟨2023, 10, 10⟩ ⟨2023, 10, 9⟩ ⟨2023, 10, 13⟩ = none := by decide +kernel

/-- Das Kind des Partners außerhalb des Haushalts ist kein naher Angehöriger; die Eltern sind es auch ohne gemeinsamen
Haushalt. -/
theorem angehoerige :
    nahAngehoerig .kindDesPartners false = false ∧ nahAngehoerig .geradeLinie false = true ∧
    nahAngehoerig .sonstige true = false ∧ grundPflege .sonstige true true true = true ∧
    grundPflege .sonstige false true true = false := by decide

/-- Pflege und Betreuung verlangen jede ihrer Voraussetzungen; die erste Woche ist eine Wochenarbeitszeit. -/
theorem gruende_beispiele :
    grundPflege .ehegatte false false true = false ∧ grundPflege .ehegatte false true false = false ∧
    grundBetreuung true false true true = true ∧ grundBetreuung false true true true = true ∧
    grundBetreuung false false true true = false ∧ grundBetreuung true false false true = false ∧
    grundBetreuung true false true false = false ∧ restErsteWocheStunden true 40 16 = 24 ∧
    restErsteWocheStunden false 40 16 = 0 ∧ anfechtbarWegenPflege true = .ja ∧ anfechtbarWegenPflege false = .offen := by
  decide

/-- Zugang am Donnerstag, 5. März 2026: Am fünften Tag ist das Verlangen noch rechtzeitig, am sechsten nicht; dasselbe für die
Ausstellung. -/
theorem begruendung_fuenf_tage :
    begruendungVerlangtRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 10⟩ true = .ja ∧
    begruendungVerlangtRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 11⟩ true = .nein ∧
    begruendungVerlangtRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 3, 10⟩ false = .nein ∧
    begruendungRechtzeitigAusgestellt ⟨2026, 3, 5⟩ ⟨2026, 3, 10⟩ = .ja ∧
    begruendungRechtzeitigAusgestellt ⟨2026, 3, 5⟩ ⟨2026, 3, 11⟩ = .nein := by decide +kernel

/-- Grenztage des § 18a: neue Fassung ab 1. November 2023; eine Frist, die am ersten Tag der Freistellung oder am 13. Tag danach
abliefe, läuft erst am 14. ab, eine spätere bleibt. -/
theorem hemmung_grenztage :
    fristEnde true ⟨2023, 11, 1⟩ ⟨2023, 11, 1⟩ ⟨2023, 11, 3⟩ = some ⟨2023, 11, 17⟩ ∧
    fristEnde true ⟨2023, 11, 1⟩ ⟨2023, 10, 31⟩ ⟨2023, 11, 3⟩ = none ∧
    fristEnde true ⟨2026, 3, 26⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some ⟨2026, 3, 27⟩ ∧
    fristEnde true ⟨2026, 3, 28⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = some ⟨2026, 3, 28⟩ := by decide +kernel

/-- Das Kind des Partners außerhalb des Haushalts gibt keinen Pflegegrund. Endet die Frist von fünf Tagen am Karfreitag, 3. April
2026, ist offen, ob das Verlangen am Dienstag nach Ostern noch rechtzeitig ist. -/
theorem partnerkind_und_karfreitag :
    grundPflege .kindDesPartners false true true = false ∧
    begruendungVerlangtRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 4, 7⟩ true = .offen ∧
    begruendungRechtzeitigAusgestellt ⟨2026, 3, 29⟩ ⟨2026, 4, 7⟩ = .offen := by decide +kernel

end AustrianLawLean.UrlG.Pflegeurlaub16
