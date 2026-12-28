import AustrianLawLean.EuWO.Wahlbehoerden
import AustrianLawLean.EuWO.Wahlvorschlag

/-!
# Nationalratswahl: Wahlbehörden und ihre Aufsicht (§§ 6 bis 13 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 6 (`NOR40271263`), § 7
(`NOR40250812`), § 8 (`NOR40250813`), § 9 (`NOR40250814`), § 10 (`NOR40116244`), § 11 (`NOR40116245`), § 12
(`NOR40152556`), § 13 (`NOR40250815`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 6 Abs 1: „Zur Leitung und Durchführung der Wahl sind Wahlbehörden berufen. Sie werden vor jeder Wahl neu gebildet.“

§ 6 Abs 4: „Das Amt des Mitgliedes einer Wahlbehörde ist ein öffentliches Ehrenamt, zu dessen Annahme jeder
Wahlberechtigte verpflichtet ist, der in der Gemeinde, in der die betreffende Wahlbehörde ihren Sitz hat, seinen
Hauptwohnsitz hat.“

§ 12 Abs 5: „Die Bundeswahlbehörde führt, unbeschadet des ihr nach § 7 Abs. 1 zukommenden Wirkungskreises, die
Oberaufsicht über alle anderen Wahlbehörden. Im Rahmen dieses Aufsichtsrechts kann die Bundeswahlbehörde insbesondere
rechtswidrige Entscheidungen und Verfügungen der nachgeordneten Wahlbehörden aufheben oder abändern.“

§ 12 Abs 6: „Die Bundeswahlbehörde kann auch eine Überschreitung der in den §§ 13, 14, 16, 39, 47, 61, 106, 109, 111,
112 und 124 Abs. 3 festgesetzten Termine für zulässig erklären, falls deren Einhaltung infolge von Störungen des
Verkehrs oder aus sonstigen unabweislichen Gründen nicht möglich ist.“

§ 13 Abs 2: „Vor Antritt ihres Amtes haben die bestellten Organe ihre strenge Unparteilichkeit und gewissenhafte
Erfüllung ihrer Pflichten gegenüber demjenigen, der ihre Bestellung vorgenommen hat, oder einem von diesem
Beauftragten durch die Worte „ich gelobe“ oder durch ein Zeichen der Zustimmung zu geloben.“

## Geltungsbeginn

Die §§ 6 Abs 6, 7 Abs 2, 8 Abs 1 bis 3, 9 Abs 3 und 13 Abs 2 gelten in der Fassung des Wahlrechtsänderungsgesetzes
2023 seit 1. Jänner 2024, § 6 Abs 7 in der des Informationsfreiheits-Anpassungsgesetzes seit 1. September 2025
(§ 129 Abs 14 und 18). Funktionen ohne Datum geben die geltende Fassung wieder.

## Rechtsprechung

* **VfGH WI6/2016** (ECLI:AT:VFGH:2016:WI6.2016, VfSlg 20071, 1. 7. 2016; zum Bundespräsidentenwahlgesetz, das die
  NRWO sinngemäß anwendet): Zu Hilfskräften und Wahlleiter siehe `NRWO.Auszaehlung` und `NRWO.Beschluesse`.

Abfragen im VfGH zu § 6 (1 Treffer, oben), § 115 (0 Treffer) im Rechtssatzbestand, 28. 12. 2026; zu §§ 7 bis 13
nicht abgefragt.

## Spannungen

**Wortlautfrage:** § 12 Abs 5 Satz 2 sagt „insbesondere rechtswidrige“; ob andere Entscheidungen aufgehoben werden
dürfen, sagt der Text nicht.

## Annahmen

Die Zahl der Beisitzer ist die im Text genannte; § 10 Abs 5 wird als Unvereinbarkeit geprüft, nicht als Teil der Zahl.

## Nicht modelliert

* @nicht-modelliert 10001199/p6/abs1/satz1: Zuständigkeit der Wahlbehörden.
* @nicht-modelliert 10001199/p6/abs1/satz2: Neubildung vor jeder Wahl; keine Bedingung.
* @nicht-modelliert 10001199/p7/abs1: Aufgaben der Wahlbehörden und der Wahlleiter ohne eigene Bedingung.
* @nicht-modelliert 10001199/p7/abs2: Zuweisung von Hilfskräften und Kostentragung.
* @nicht-modelliert 10001199/p8/abs4: Ein nach Landesrecht eingesetzter Organwalter handelt an Stelle des
  Bürgermeisters; Vertretungsregel ohne Voraussetzungen im Text.
* @nicht-modelliert 10001199/p10/abs1: Wo Bezirkswahlbehörden bestehen und ihre örtliche Zuständigkeit: Organisation.
* @nicht-modelliert 10001199/p10/abs4: Sitz der Bezirkswahlbehörde.
* @nicht-modelliert 10001199/p11/abs1: Einsetzung und Sitz der Landeswahlbehörde.
* @nicht-modelliert 10001199/p12/abs1: Einsetzung und Sitz der Bundeswahlbehörde.
* @nicht-modelliert 10001199/p12/abs5/satz1: Oberaufsicht als solche; die Befugnis steht in `aufhebung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 13 NRWO 1992, VfGH WI6/2016 | `beisitzer_je_behoerde`, `nrwo_aufhebung_wie_europawahl`, `nrwo_termine_grenzen`

namespace AustrianLawLean.NRWO.Wahlbehoerden

open AustrianLawLean.Grundlagen.Wertung

/-- Die Wahlbehörden nach ihrer Ebene. -/
inductive Behoerde where
  | sprengel | gemeinde | bezirk | land | bund
  deriving DecidableEq, Repr

/-- § 8 Abs 2, § 9 Abs 2, § 10 Abs 2, § 11 Abs 2, § 12 Abs 2: Zahl der Beisitzer neben dem Vorsitzenden.
    @key 10001199/p8/abs2
    @key 10001199/p9/abs2
    @key 10001199/p10/abs2
    @key 10001199/p11/abs2
    @key 10001199/p12/abs2
    @key 10001199/p6/abs2/satz1 -/
def beisitzer : Behoerde → Nat
  | .sprengel => 3
  | .gemeinde => 9
  | .bezirk => 9
  | .land => 9
  | .bund => 17

/-- § 12 Abs 2: Zahl der Richter des Dienst- oder Ruhestandes unter den 17 Beisitzern der Bundeswahlbehörde.
    @key 10001199/p12/abs2 -/
def bundRichter : Nat := 2

theorem beisitzer_je_behoerde :
    beisitzer .sprengel = 3 ∧ beisitzer .gemeinde = 9 ∧ beisitzer .bezirk = 9 ∧ beisitzer .land = 9 ∧
    beisitzer .bund = 17 ∧ bundRichter ≤ beisitzer .bund := by decide

/-- § 6 Abs 2 Satz 2: Für jeden Beisitzer ist auch ein Ersatzbeisitzer zu berufen: Zahl der zu Berufenden.
    @key 10001199/p6/abs2/satz2 -/
def berufene (b : Behoerde) : Nat × Nat := (beisitzer b, beisitzer b)

theorem je_beisitzer_ein_ersatz (b : Behoerde) : (berufene b).1 = (berufene b).2 := rfl

/-- Die Rolle eines Organs in der Wahlbehörde. -/
inductive Rolle where
  | wahlleiter | stellvertreter | beisitzer | ersatzbeisitzer
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Mitglied kann nur sein, wer das Wahlrecht zum Nationalrat besitzt; wer es nicht mehr hat, scheidet aus.
    Satz 3 stellt die nicht den Vorsitz führenden Stellvertreter und die Ersatzbeisitzer den Mitgliedern gleich,
    die Rolle ändert also nichts (`rolle_unerheblich`).
    @key 10001199/p6/abs3/satz1
    @key 10001199/p6/abs3/satz2
    @key 10001199/p6/abs3/satz3 -/
def mitgliedZulaessig (_r : Rolle) (wahlberechtigt : Bool) : Bool := wahlberechtigt

theorem rolle_unerheblich (r s : Rolle) (w : Bool) : mitgliedZulaessig r w = mitgliedZulaessig s w := rfl

/-- § 6 Abs 4: Verpflichtung zur Annahme des Ehrenamtes. Verpflichtet ist der Wahlberechtigte mit Hauptwohnsitz in der
    Sitzgemeinde; für andere sagt der Satz nichts (`none`, nicht „nein“).
    @key 10001199/p6/abs4 -/
def annahmepflicht (wahlberechtigt hauptwohnsitzInSitzgemeinde : Bool) : Option Bool :=
  if wahlberechtigt && hauptwohnsitzInSitzgemeinde then some true else none

theorem annahmepflicht_faelle :
    annahmepflicht true true = some true ∧ annahmepflicht true false = none ∧ annahmepflicht false true = none := by
  decide

/-- § 6 Abs 6: Höchstens eine Funktion je Person in derselben Wahlbehörde.
    @key 10001199/p6/abs6 -/
def funktionenZulaessig (anzahlInDerselbenBehoerde : Nat) : Bool := anzahlInDerselbenBehoerde ≤ 1

theorem hoechstens_eine_funktion : funktionenZulaessig 1 = true ∧ funktionenZulaessig 2 = false := by decide

/-- § 6 Abs 7 (seit 1. September 2025): Geheimhaltung. `ausschliesslichAusTaetigkeit` sagt, ob die Information
    ausschließlich in Ausübung der Tätigkeit bekannt wurde; `erforderlich` ist die Wertung, ob die Geheimhaltung aus
    den in Art 22a Abs 2 B-VG genannten Gründen erforderlich und verhältnismäßig ist („soweit und solange“). Für
    andere Informationen und für frühere Tage sagt der Text nichts (`none`).
    @key 10001199/p6/abs7 -/
def geheimhaltung (tag : Nat) (ausschliesslichAusTaetigkeit : Bool) (erforderlich : Wertung) : Option Wertung :=
  if tag < AVG.Fristen.tagNr 2025 9 1 ∨ !ausschliesslichAusTaetigkeit then none else some erforderlich

theorem geheimhaltung_faelle :
    geheimhaltung (AVG.Fristen.tagNr 2029 9 30) true .ja = some .ja ∧
    geheimhaltung (AVG.Fristen.tagNr 2029 9 30) true .nein = some .nein ∧
    geheimhaltung (AVG.Fristen.tagNr 2029 9 30) false .ja = none ∧
    geheimhaltung (AVG.Fristen.tagNr 2025 8 31) true .ja = none ∧
    geheimhaltung (AVG.Fristen.tagNr 2025 9 1) true .ja = some .ja := by decide

/-- Wer an die Stelle der Gemeindewahlbehörde tritt. -/
inductive Gemeindeebene where
  | gemeindewahlbehoerde | bezirkswahlbehoerde | magistrat
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Gemeindewahlbehörde, in Statutarstädten die Bezirkswahlbehörde, in Wien der Magistrat, soweit er
    zuständig ist.
    @key 10001199/p8/abs1 -/
def gemeindeebene (statutarstadt wien magistratZustaendig : Bool) : Gemeindeebene :=
  if wien && magistratZustaendig then .magistrat
  else if statutarstadt || wien then .bezirkswahlbehoerde
  else .gemeindewahlbehoerde

theorem gemeindeebene_faelle :
    gemeindeebene false false false = .gemeindewahlbehoerde ∧ gemeindeebene true false false = .bezirkswahlbehoerde ∧
    gemeindeebene true true false = .bezirkswahlbehoerde ∧ gemeindeebene true true true = .magistrat := by decide

/-- § 8 Abs 3, § 9 Abs 3: ein oder zwei Stellvertreter des Gemeinde- oder Sprengelwahlleiters; bei zwei ist die
    Reihenfolge zu bestimmen.
    @key 10001199/p8/abs3
    @key 10001199/p9/abs3 -/
def stellvertreterOertlich (zahl : Nat) (reihenfolgeBestimmt : Bool) : Bool :=
  decide (1 ≤ zahl ∧ zahl ≤ 2) && (zahl != 2 || reihenfolgeBestimmt)

/-- § 10 Abs 3, § 11 Abs 3, § 12 Abs 4: mehrere Stellvertreter mit bestimmter Reihenfolge.
    @key 10001199/p10/abs3
    @key 10001199/p11/abs3
    @key 10001199/p12/abs4 -/
def stellvertreterHoeher (zahl : Nat) (reihenfolgeBestimmt : Bool) : Bool := decide (2 ≤ zahl) && reihenfolgeBestimmt

theorem stellvertreter_grenzen :
    stellvertreterOertlich 0 true = false ∧ stellvertreterOertlich 1 false = true ∧
    stellvertreterOertlich 2 false = false ∧ stellvertreterOertlich 2 true = true ∧
    stellvertreterOertlich 3 true = false ∧ stellvertreterHoeher 1 true = false ∧ stellvertreterHoeher 2 true = true ∧
    stellvertreterHoeher 2 false = false := by decide

/-- § 9 Abs 1: In Gemeinden mit Wahlsprengeln ist je Sprengel eine Sprengelwahlbehörde einzusetzen.
    @key 10001199/p9/abs1/satz1 -/
def sprengelbehoerdenEinzusetzen (inSprengelEingeteilt : Bool) (sprengel : Nat) : Nat :=
  if inSprengelEingeteilt then sprengel else 0

/-- § 9 Abs 1 Satz 2: Außerhalb Wiens kann in einem der Sprengel auch die Gemeindewahlbehörde die Geschäfte der
    Sprengelwahlbehörde versehen. `bereitsSo` ist die Zahl der Sprengel, in denen sie es schon tut. In Wien sagt
    der Satz nichts.
    @key 10001199/p9/abs1/satz2 -/
def gemeindebehoerdeAlsSprengel (wien : Bool) (bereitsSo : Nat) : Option Bool :=
  if wien then none else some (bereitsSo == 0)

theorem sprengel_faelle :
    sprengelbehoerdenEinzusetzen true 4 = 4 ∧ sprengelbehoerdenEinzusetzen false 4 = 0 ∧
    gemeindebehoerdeAlsSprengel false 0 = some true ∧ gemeindebehoerdeAlsSprengel false 1 = some false ∧
    gemeindebehoerdeAlsSprengel true 0 = none := by decide

/-- § 10 Abs 5 und § 12 Abs 3: Gleichzeitige Mitgliedschaften. Außerhalb Wiens nicht Bezirks- und
    Gemeindewahlbehörde, in Wien nicht Bezirks- und Landeswahlbehörde; die Bundeswahlbehörde mit keiner anderen.
    Für die übrigen Paare sagen diese Sätze nichts (`none`).
    @key 10001199/p10/abs5
    @key 10001199/p12/abs3 -/
def doppelmitgliedschaftVerboten (wien : Bool) (a b : Behoerde) : Option Bool :=
  if a = .bund ∨ b = .bund then some true
  else if (a = .bezirk ∧ b = .gemeinde) ∨ (a = .gemeinde ∧ b = .bezirk) then (if wien then none else some true)
  else if (a = .bezirk ∧ b = .land) ∨ (a = .land ∧ b = .bezirk) then (if wien then some true else none)
  else none

theorem doppelmitgliedschaft_faelle :
    doppelmitgliedschaftVerboten false .bezirk .gemeinde = some true ∧
    doppelmitgliedschaftVerboten true .bezirk .gemeinde = none ∧
    doppelmitgliedschaftVerboten true .bezirk .land = some true ∧
    doppelmitgliedschaftVerboten false .bezirk .land = none ∧
    doppelmitgliedschaftVerboten false .bund .land = some true ∧
    doppelmitgliedschaftVerboten false .sprengel .land = none := by decide

/-- § 12 Abs 5 Satz 2 und 3: Aufheben oder abändern. Rechtswidrige Entscheidungen nachgeordneter Behörden kann die
    Bundeswahlbehörde aufheben oder abändern („insbesondere“); bei anderen sagt der Text nichts Abschließendes
    (`offen`). Entscheidungen im Berichtigungs- und Beschwerdeverfahren gegen die Wählerverzeichnisse können nicht
    abgeändert werden; ob auch das Aufheben ausgeschlossen ist, sagt Satz 3 nicht (`offen`).
    @key 10001199/p12/abs5/satz2
    @key 10001199/p12/abs5/satz3 -/
def aufhebung (aufheben rechtswidrig berichtigungOderBeschwerde : Bool) : Wertung :=
  if berichtigungOderBeschwerde then (if aufheben then .offen else .nein)
  else if rechtswidrig then .ja
  else .offen

/-- Die Europawahlordnung ordnet dasselbe an: für Wahltage ab 2024 antworten beide gleich. -/
theorem nrwo_aufhebung_wie_europawahl (w : Nat) (h : BPraesWG.Briefwahl.inkrafttreten ≤ w) (a r b : Bool) :
    EuWO.Wahlbehoerden.aufhebungMoeglich w a r b = some (aufhebung a r b) := by
  have h' : ¬ w < BPraesWG.Briefwahl.inkrafttreten := by omega
  cases a <;> cases r <;> cases b <;> simp [EuWO.Wahlbehoerden.aufhebungMoeglich, aufhebung, h']

/-- § 12 Abs 6: Paragraphen, deren Termine die Bundeswahlbehörde überschreiten lassen kann (§ 124 nur Abs 3,
    in `paragraf` als 124 mit `absatz` 3). -/
def terminParagrafen : List Nat := [13, 14, 16, 39, 47, 61, 106, 109, 111, 112]

/-- § 12 Abs 6: Darf die Bundeswahlbehörde die Überschreitung für zulässig erklären? Nur bei unabweislichen Gründen,
    und die Verfügung darf keine anderen Termine oder Fristen beeinträchtigen (Satz 2). Für nicht genannte
    Paragraphen gibt Abs 6 keine Befugnis (`none`).
    @key 10001199/p12/abs6/satz1
    @key 10001199/p12/abs6/satz2 -/
def terminverlaengerung (paragraf absatz : Nat) (unabweislich beeintraechtigtAndere : Wertung) : Option Wertung :=
  if paragraf ∈ terminParagrafen ∨ (paragraf = 124 ∧ absatz = 3) then
    some (unabweislich.und beeintraechtigtAndere.nicht)
  else none

theorem nrwo_termine_grenzen :
    terminverlaengerung 14 1 .ja .nein = some .ja ∧ terminverlaengerung 14 1 .nein .nein = some .nein ∧
    terminverlaengerung 14 1 .ja .ja = some .nein ∧ terminverlaengerung 124 3 .ja .nein = some .ja ∧
    terminverlaengerung 124 2 .ja .nein = none ∧ terminverlaengerung 25 1 .ja .nein = none := by decide

/-- § 13 Abs 1: Die Sprengelwahlleiter, ständigen Vertreter und Stellvertreter sind spätestens am siebenten Tag nach
    dem Stichtag zu ernennen; ausgenommen bei Behörden, deren Bildung erst nachträglich unabweislich geworden ist (dann
    `none`: Satz gibt keine Frist). Fristlauf nach § 123, ohne Hemmung.
    @key 10001199/p13/abs1 -/
def ernennungRechtzeitig (stichtag tag : Nat) (nachtraeglich : Bool) : Option Bool :=
  if nachtraeglich then none else some (EuWO.Wahlvorschlag.imFristende stichtag 7 tag)

theorem ernennung_grenzen (s : Nat) :
    ernennungRechtzeitig s (s + 7) false = some true ∧ ernennungRechtzeitig s (s + 8) false = some false ∧
    ernennungRechtzeitig s (s + 8) true = none := by
  simp [ernennungRechtzeitig, EuWO.Wahlvorschlag.imFristende_eq]

/-- § 13 Abs 2: Das Gelöbnis durch die Worte „ich gelobe“ oder durch ein Zeichen der Zustimmung.
    @key 10001199/p13/abs2 -/
def geloebnisAbgelegt (worte zeichen : Bool) : Bool := worte || zeichen

/-- § 13 Abs 3 und 4: Darf der Vorsitzende die Sache allein besorgen? Bis zur Konstituierung die unaufschiebbaren
    Geschäfte der Behörde, nachher alle, die nicht der Behörde nach § 7 Abs 1 zur Entscheidung vorbehalten sind.
    @key 10001199/p13/abs3
    @key 10001199/p13/abs4 -/
def vorsitzZustaendig (konstituiert : Bool) (unaufschiebbar vorbehalten : Wertung) : Wertung :=
  if konstituiert then vorbehalten.nicht else unaufschiebbar

theorem vorsitz_faelle :
    vorsitzZustaendig false .ja .ja = .ja ∧ vorsitzZustaendig false .nein .nein = .nein ∧
    vorsitzZustaendig true .ja .ja = .nein ∧ vorsitzZustaendig true .nein .nein = .ja ∧
    geloebnisAbgelegt false true = true ∧ geloebnisAbgelegt false false = false := by decide

/-- Die im Text genannten Zahlen und Fälle: zwei Richter, die aufgezählten §§ und das Wahlrecht als einzige Bedingung
    der Mitgliedschaft. -/
theorem nrwo_behoerden_randfaelle :
    bundRichter = 2 ∧ terminParagrafen = [13, 14, 16, 39, 47, 61, 106, 109, 111, 112] ∧
    mitgliedZulaessig .beisitzer true = true ∧ mitgliedZulaessig .beisitzer false = false := by decide

end AustrianLawLean.NRWO.Wahlbehoerden
