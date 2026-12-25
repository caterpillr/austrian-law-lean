import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.TilgG.Auskunft

/-!
# Strafregistergesetz 1968: Auskünfte und Bescheinigungen (§§ 9, 9a, 9b, 9d, 10, 10a, 10b, 11)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10002116. Dokumentnummern: § 9 `NOR40217827`,
§ 9a `NOR40270698`, § 9b `NOR40270699`, § 9d `NOR40250255`, § 10 `NOR40270701`, § 10a `NOR40270702`,
§ 10b `NOR40270703`, § 11 `NOR40270704`.

Zitate:
* **§ 9 Abs 1:** Auskunft „über die gemäß § 2 Abs. 1 Z 1 bis 6 aufgenommenen Daten“: „allen inländischen Behörden, den
  Dienststellen der Bundespolizei sowie hinsichtlich der Angehörigen des Bundesheeres auch den militärischen Kommanden“,
  „Behörden eines Mitgliedstaates der Europäischen Union für Zwecke der Sicherheitsverwaltung, sowie allen ausländischen
  Behörden, sofern Gegenseitigkeit besteht“, „Behörden eines Mitgliedstaates der Europäischen Union für sonstige Zwecke,
  sofern Gegenseitigkeit besteht“, „allen ausländischen Behörden nach Maßgabe der Bestimmungen des Kapitels V der
  Datenschutz-Grundverordnung“, Kinder- und Jugendhilfeträgern (Z 3) und Vereinen und Einrichtungen nach § 220b StGB (Z 4).
* **§ 9a Abs 3:** „Für Auskünfte gemäß Abs. 1 und 2 gelten die Auskunftsbeschränkungen des § 6 Tilgungsgesetz nicht.“
* **§ 9b Abs 2:** „Die Auskünfte sind unverzüglich, längstens aber innerhalb von zehn Arbeitstagen ab Eingang des
  Ersuchens zu erteilen.“
* **§ 10 Abs 1a (Auszug):** Bescheinigung „über sämtliche gemäß § 2 Abs. 1a gekennzeichneten Verurteilungen des
  Antragstellers, über Daten gemäß § 2 Abs. 1 Z 7 und 8 oder darüber, dass das Strafregister keine solche Verurteilungen
  oder Einträge enthält“.
* **§ 10 Abs 1b (Auszug):** „Einem Antrag nach Abs. 1a hat der Antragsteller eine an ihn ergangene schriftliche
  Aufforderung zur Vorlage einer Bescheinigung nach Abs. 1a anzuschließen“; entsprechend Abs 1d und 1f.
* **§ 10 Abs 2:** „Die örtliche Zuständigkeit zur Ausstellung dieser Bescheinigungen richtet sich nach dem Aufenthaltsort
  des Antragstellers.“
* **§ 10 Abs 2a (Auszug):** Wird der Antrag „automationsunterstützt unter Inanspruchnahme der Funktion E-ID (§§ 4 bis 5
  E-Government-Gesetz – E-GovG, BGBl. I Nr. 10/2004) und Nutzung der dafür vom Verantwortlichen des Strafregisters
  eingerichteten technischen Infrastruktur eingebracht, ist die Landespolizeidirektion Wien zuständig.“
* **§ 10a Abs 2:** „Erfolgt seitens des Herkunftsstaates innerhalb von zwei Monaten ab dem Zeitpunkt des
  Auskunftsersuchens keine Reaktion, so ist der Betroffene von der Landespolizeidirektion Wien davon in Kenntnis zu setzen,
  dass vom angefragten Herkunftsstaat keine Informationen aus dem nationalen Strafregister übermittelt wurden.“
* **§ 10b Abs 1:** Beantwortung „innerhalb von zwanzig Arbeitstagen ab Eingang des Ersuchens“; Abs 2: „innerhalb von zehn
  Arbeitstagen ab Eingang des Ersuchens“.
* **§ 11 Abs 1:** Verurteilungen dürfen nicht mehr aufgenommen werden, „wenn seit dem Tode dieser Person fünf Jahre
  verstrichen sind oder diese Person das 90. Lebensjahr vollendet hat.“
* **§ 11 Abs 3:** Tilgungen ausländischer Verurteilungen sind zu berücksichtigen, „sobald die Tilgung der
  Landespolizeidirektion Wien mit einer öffentlichen Urkunde mitgeteilt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen sind die Fassungen vom 25. Dezember 2026 und frühere: § 9 lautet seit dem 1. Jänner 2020 so, § 9d seit dem
1. März 2023, §§ 9a, 9b, 10a und 10b seit dem 1. November 2025 (BGBl. I Nr. 65/2025, Vereinigtes Königreich). Die
Aufforderung zur Bescheinigung gibt es für Abs 1a seit dem 1. Jänner 2014 (BGBl. I Nr. 195/2013), für Abs 1c seit dem
1. Juli 2020 und für Abs 1e seit dem 1. März 2023. Funktionen mit `stichtag` geben vor ihrem Tag `none`, außer `gesperrt`
(die Grenzen des § 11 Abs 1 standen schon in der Stammfassung; der Stichtag ist dort der Tag, für den nach der Sperre gefragt
wird, und `none` steht für unmögliche Daten). § 11 Abs 1 nennt
in der Stammfassung schon dieselben Grenzen (fünf Jahre, 90. Lebensjahr) für die §§ 9 und 10; die §§ 9a und 9d kamen
später in die Aufzählung.

## Lesarten

* § 11 Abs 1: „fünf Jahre verstrichen“ erst nach dem Ende des fünften Jahrestags (§ 902 Abs 2 ABGB, analog); ohne
  Verschiebung wegen freier Tage (reiner Zeitablauf, Lesart). „Das 90. Lebensjahr vollendet“ nach
  `Grundlagen.Lebensalter`: am Geburtstag selbst offen (VwGH 95/08/0240 gegen 84/03/0354), ab dem Tag danach ja.
  Ist die Person vor ihrem 90. Geburtstag gestorben, sagt der Text nicht, ob das Alter nach dem Tod weiterläuft:
  dann `offen`, bis die fünf Jahre seit dem Tod verstrichen sind.
* § 10 Abs 1b, 1d, 1f: Ob ein Antrag ohne die Aufforderung abzuweisen ist, sagt der Text nicht ausdrücklich („hat …
  anzuschließen“). Das Modell sagt nur, ob die Pflicht zum Anschluss erfüllt ist, nicht was mit dem Antrag geschieht.
* § 10a Abs 2: Die zwei Monate laufen ab dem Auskunftsersuchen (`Datum.plusMonate`); die Mitteilung ist am Tag danach
  fällig. Ob ein Ende am freien Tag vorrückt, ist offen (Lesart).
* Arbeitstage (§§ 9b, 10b) zählt das Modell nicht: Welche Tage Arbeitstage sind, ist Eingabe (`arbeitstageSeitEingang`).

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

* **VwGH 96/01/0985 (28. 1. 1998, ECLI:AT:VWGH:1998:1996010985.X03):** »Von der Behörde sind iSd § 10 Abs 1 Z 6 StbG 1985
  auch solche von der beschränkten Auskunft umfaßte Verurteilungen zu berücksichtigen, die ihr auf andere Weise als durch
  Angabe des Verleihungswerbers bekannt geworden sind«.
* **VwGH Ro 2018/01/0001 (ECLI:AT:VWGH:2018:RO2018010001.J03):** »Das Einschreiten eines Rechtsanwalts enthebt die Behörde
  nicht von der Verpflichtung gemäß § 10 Abs. 1 bzw. Abs. 3 erster Satz Strafregistergesetz 1968, die Identität des
  Antragstellers bei Ausstellung einer Strafregisterbescheinigung festzustellen.«
* **VwGH 88/01/0265 (23. 11. 1988, ECLI:AT:VWGH:1988:1988010265.X01):** »Auf Grund eines nach § 10 Abs 1 StRegG gestellten Antrages hat
  der Antragsteller Anspruch auf bescheidmäßige Erledigung.«

Abfragen (25. 12. 2026): `ris.py judikatur "StRegG §9"`, `§9a`, `§9d`, `§10`, `§10a`, `§11` bei Vwgh, Justiz, Vfgh. Zu
§ 9a, § 9d, § 10a keine Treffer; zu § 11 keine Entscheidung zu Abs 1.

## Ohne Stichtag

`aufforderungGenuegt`, `inhalt` und `auslandTilgungZuBeruecksichtigen` haben keinen Stichtag und beschreiben nur die gelesene
Fassung.

## Befunde

* **Eine Bescheinigung nach § 10 Abs 1a, 1c oder 1e ist nicht schon dann leer, wenn keine gekennzeichnete Verurteilung
  vorliegt** (`leer_erst_ohne_eintraege`, `tilgg_modell_zaehlt_nur_verurteilungen`): Auch Einträge nach § 2 Abs 1 Z 7 und 8 (bei
  1e Z 7a) gehören hinein. `TilgG.Auskunft.bescheinigung` zählt nur Verurteilungen; bei einem Tätigkeitsverbot ohne
  gekennzeichnete Verurteilung weicht es ab. Das ist eine Grenze jenes Modells.

## Nicht modelliert

* Die Kennzeichnung und die Tilgung selbst (`StRegG.Aufnahme`, `TilgG.Auskunft`), § 10 Abs 3 und 4 (in `TilgG.Auskunft`),
  Abs 5 (Sitten- und Führungszeugnisse) und Abs 6 (maschinenlesbarer Code).
* § 9 Abs 2 (Mitteilungen ohne Verlangen), § 9b Abs 1 und 3 (Formblätter, Zweckbindung), § 9c, § 10a Abs 1 und 3.
* § 11 Abs 2 (Verbote in anderen Gesetzen), Abs 5 (Hinweistext) und Abs 6 (Zweckbindung).
* § 9 Abs 1 beginnt „Von den in anderen Bundesgesetzen und in zwischenstaatlichen Vereinbarungen vorgesehenen Fällen
  abgesehen“: Diese anderen Fälle sind nicht modelliert. `auskunft9Abs1 … = some false` heißt nur, dass § 9 Abs 1 keinen
  Anspruch gibt, nicht dass es gar keinen gibt.
* Die Voraussetzungen der ‚besonderen gesetzlichen Regelungen‘ (§§ 9a Abs 2, 9d Abs 2) und der Gegenseitigkeit: Eingaben.
-/

-- Modultabelle: §§ 9, 9a, 9d, 10, 10a, 10b, 11 StRegG | `leer_erst_ohne_eintraege`, `nach_fuenf_jahren_gesperrt`

namespace AustrianLawLean.StRegG.Auskunft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Wer welche Daten bekommt (§§ 9, 9a, 9d) -/

/-- Daten im Strafregister, nach den Ziffern des § 2 Abs 1. -/
inductive Daten where
  /-- Z 1 bis 6 (Verurteilungen und die sich darauf beziehenden Entscheidungen und Mitteilungen). -/
  | z1bis6
  /-- Verurteilungen, die nach Abs 1a gekennzeichnet sind. -/
  | gekennzeichnet1a
  /-- Verurteilungen, die nach Abs 1b gekennzeichnet sind. -/
  | gekennzeichnet1b
  /-- Gerichtliche Aufsicht nach § 52a StGB und Weisungen (Z 7). -/
  | z7
  /-- Aufsicht und Weisungen bei terroristischen und staatsfeindlichen Strafsachen (Z 7a). -/
  | z7a
  /-- Tätigkeitsverbote (Z 8). -/
  | z8
  deriving DecidableEq, Repr

/-- Wer eine Auskunft verlangt. Die Bedingungen stehen als Felder am Empfänger. -/
inductive Empfaenger where
  /-- Inländische Behörde oder Dienststelle der Bundespolizei (§ 9 Abs 1 Z 1). -/
  | inlandBehoerde
  /-- Militärisches Kommando, wenn die Person Angehörige des Bundesheeres ist (§ 9 Abs 1 Z 1). -/
  | militaerKommando (angehoerigerHeer : Bool)
  /-- Behörde eines EU-Mitgliedstaats (§ 9 Abs 1 Z 2, 2a). -/
  | euBehoerde (sicherheitsverwaltung gegenseitigkeit : Bool)
  /-- Andere ausländische Behörde (§ 9 Abs 1 Z 2, 2b). -/
  | andereAuslandsbehoerde (gegenseitigkeit kapitelV : Bool)
  /-- Kinder- und Jugendhilfeträger bei konkreter Gefährdung eines Kindes (§ 9 Abs 1 Z 3). -/
  | kjhGefaehrdung (nachBesondererRegel konkreteGefaehrdung : Bool)
  /-- Verein oder Einrichtung nach § 220b StGB (§ 9 Abs 1 Z 4). -/
  | einrichtung220b (nachBesondererRegel konkreteGefaehrdung : Bool)
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Auskunft über Z 1 bis 6 nach dieser Bestimmung. Die kapitel-V-Schiene (Z 2b) steht neben der Gegenseitigkeit.
    `some false` heißt nur ‚nicht nach § 9 Abs 1‘: Andere Bundesgesetze und zwischenstaatliche Vereinbarungen können eine
    Auskunft vorsehen (nicht modelliert). -/
def auskunft9Abs1 (stichtag : Datum) (e : Empfaenger) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then none
  else some (match e with
    | .inlandBehoerde => true
    | .militaerKommando a => a
    | .euBehoerde sicher gegen => sicher || gegen
    | .andereAuslandsbehoerde gegen kv => gegen || kv
    | .kjhGefaehrdung regel gefahr => regel && gefahr
    | .einrichtung220b regel gefahr => regel && gefahr)

/-- Empfänger der Sonderauskunft zu Sexualstraftätern (§ 9a) und zu terroristischen Strafsachen (§ 9d). -/
inductive Sonderempfaenger where
  /-- Ordentliches Gericht in einem der genannten Verfahren (§ 9a Abs 1 Z 1 bzw. § 9d Abs 1 Z 1). -/
  | gericht (genanntesVerfahren : Bool)
  /-- Staatsanwaltschaft, Sicherheitsbehörde oder Sicherheitsdienststelle zu einem der genannten Zwecke (Z 2, 4). -/
  | sicherheit (genannterZweck : Bool)
  /-- Strafvollzugsbehörde für Zwecke des Strafvollzugs (Z 3); `zweckStrafvollzug`: Die Anfrage dient diesem Zweck. -/
  | strafvollzug (zweckStrafvollzug : Bool)
  /-- Behörde nach § 9d Abs 1 Z 5 (Vereine, Versammlungen, Reisedokumente, Pyrotechnik, Sprengmittel, Waffen). -/
  | verwaltung9d5
  /-- Gericht, Staatsanwaltschaft oder Sicherheitsbehörde eines EU-Staats oder des Vereinigten Königreichs in einem
      Strafverfahren (§ 9a Abs 1 Z 5; § 9d Abs 1 Z 6 nennt nur EU-Staaten). -/
  | auslandStrafverfahren (vereinigtesKoenigreich kapitelV : Bool)
  /-- Sonstige ausländische Stellen in Strafverfahren nach Kapitel V der DSGVO. -/
  | drittlandStrafverfahren (kapitelV : Bool)
  /-- § 9a Abs 2 Z 1 (Jugendhilfe, Schulbehörden, Personalstellen der Gebietskörperschaften im Zusammenhang mit Kindern)
      nach besonderer gesetzlicher Regel. -/
  | anstellungKinder (nachBesondererRegel : Bool)
  /-- § 9a Abs 2 Z 2 (Vereine und Einrichtungen nach § 220b StGB, Pflege wehrloser Personen). -/
  | anstellungPflege (nachBesondererRegel : Bool)
  /-- § 9d Abs 2 Z 1 (Personalstellen der Gebietskörperschaften). -/
  | anstellungStaat (nachBesondererRegel : Bool)
  /-- § 9d Abs 2 Z 2 (kritische Infrastruktur oder Sicherheitsgewerbe). -/
  | anstellungKritisch (nachBesondererRegel : Bool)
  deriving DecidableEq, Repr

/-- § 9a Abs 1 und 2: Bekommt der Empfänger die gekennzeichneten Verurteilungen nach Abs 1a und die Daten der Z 7 und 8? -/
def auskunft9a (stichtag : Datum) (e : Sonderempfaenger) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 11, 1⟩ then none
  else some (match e with
    | .gericht v => v
    | .sicherheit z => z
    | .strafvollzug z => z
    | .verwaltung9d5 => false
    | .auslandStrafverfahren _ _ => true
    | .drittlandStrafverfahren kv => kv
    | .anstellungKinder r => r
    | .anstellungPflege r => r
    | .anstellungStaat _ => false
    | .anstellungKritisch _ => false)

/-- § 9d Abs 1 und 2: Bekommt der Empfänger die nach Abs 1b gekennzeichneten Verurteilungen und die Daten der Z 7a?
    § 9d Abs 1 Z 6 nennt, anders als § 9a, das Vereinigte Königreich nicht; dieses fällt unter Z 7 (andere ausländische
    Stellen nach Kapitel V der DSGVO). -/
def auskunft9d (stichtag : Datum) (e : Sonderempfaenger) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 3, 1⟩ then none
  else some (match e with
    | .gericht v => v
    | .sicherheit z => z
    | .strafvollzug z => z
    | .verwaltung9d5 => true
    | .auslandStrafverfahren vk kv => !vk || kv
    | .drittlandStrafverfahren kv => kv
    | .anstellungKinder _ => false
    | .anstellungPflege _ => false
    | .anstellungStaat r => r
    | .anstellungKritisch r => r)

/-- § 9 Abs 1: „Z 1 bis 6“. Die nach Abs 1a und 1b gekennzeichneten Verurteilungen sind solche Einträge nach Z 1 bis 3
    und daher umfasst (die Beschränkungen des § 6 TilgG bleiben bei § 9 unberührt, siehe `TilgG.Auskunft`). -/
def umfasst9 (d : Daten) : Bool := d == .z1bis6 || d == .gekennzeichnet1a || d == .gekennzeichnet1b

def umfasst9a (d : Daten) : Bool := d == .gekennzeichnet1a || d == .z7 || d == .z8

def umfasst9d (d : Daten) : Bool := d == .gekennzeichnet1b || d == .z7a

/-! ## Strafregisterbescheinigung: zuständige Behörde und Beilagen (§ 10) -/

/-- Wo der Antragsteller ist und wie er beantragt. -/
inductive Aufenthalt where
  /-- In einer Gemeinde ohne Landespolizeidirektion als Sicherheitsbehörde erster Instanz. -/
  | gemeinde
  /-- In einem Gemeindegebiet, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist. -/
  | lpdGebiet
  /-- Im Ausland. -/
  | ausland
  deriving DecidableEq, Repr

inductive Behoerde where
  | buergermeister
  | landespolizeidirektion
  | vertretungsbehoerde
  | lpdWien
  deriving DecidableEq, Repr

/-- § 10 Abs 1, 2 und 2a: Wer stellt aus? Ein Antrag mit E-ID über die vom Verantwortlichen eingerichtete Infrastruktur
    geht immer an die Landespolizeidirektion Wien, sonst entscheidet der Aufenthaltsort. Vor dem 1. November 2025 `none`
    (Abs 2a). -/
def zustaendig (stichtag : Datum) (aufenthalt : Aufenthalt) (eidUeberInfrastruktur : Bool) : Option Behoerde :=
  if Datum.lt stichtag ⟨2025, 11, 1⟩ then none
  else some (if eidUeberInfrastruktur then .lpdWien else match aufenthalt with
    | .gemeinde => .buergermeister
    | .lpdGebiet => .landespolizeidirektion
    | .ausland => .vertretungsbehoerde)

open AustrianLawLean.TilgG.Auskunft (Art)

/-- § 10 Abs 1b, 1d, 1f: Ist die Aufforderung anzuschließen, die die Eignungsprüfung bestätigt? Bei der allgemeinen
    Bescheinigung nicht. -/
def aufforderungNoetig (stichtag : Datum) : Art → Option Bool
  | .normal => some false
  | .kinderJugend => if Datum.lt stichtag ⟨2014, 1, 1⟩ then none else some true
  | .pflege => if Datum.lt stichtag ⟨2020, 7, 1⟩ then none else some true
  | .terror => if Datum.lt stichtag ⟨2023, 3, 1⟩ then none else some true

/-- Der Inhalt der Aufforderung: Der Aussteller bestätigt die Eignungsprüfung für eine bestimmte Tätigkeit in seinem
    Verantwortungsbereich. `hauptsaechlich`: die Tätigkeit umfasst hauptsächlich Betreuung Minderjähriger (1b), Pflege
    wehrloser Personen (1d) oder fällt unter die Bereiche des 1f. -/
structure Aufforderung where
  schriftlich : Bool
  anAntragsteller : Bool
  bestimmteTaetigkeitImVerantwortungsbereich : Bool
  taetigkeitDerArt : Bool
  /-- Für 1b und 1d: beruflich oder organisiert ehrenamtlich; 1f nennt nur die berufliche Tätigkeit. -/
  beruflich : Bool
  organisiertEhrenamtlich : Bool

/-- § 10 Abs 1b, 1d, 1f: Entspricht die Aufforderung dem, was für die Art verlangt ist? `none` bei der allgemeinen Bescheinigung (keine Aufforderung
    verlangt). -/
def aufforderungGenuegt (a : Art) (f : Aufforderung) : Option Bool :=
  let grund := f.schriftlich && f.anAntragsteller && f.bestimmteTaetigkeitImVerantwortungsbereich && f.taetigkeitDerArt
  match a with
  | .normal => none
  | .kinderJugend => some (grund && (f.beruflich || f.organisiertEhrenamtlich))
  | .pflege => some (grund && (f.beruflich || f.organisiertEhrenamtlich))
  | .terror => some (grund && f.beruflich)

/-- Muster: berufliche Tätigkeit mit Kindern, alles bestätigt. -/
def musterAufforderung : Aufforderung :=
  { schriftlich := true, anAntragsteller := true, bestimmteTaetigkeitImVerantwortungsbereich := true,
    taetigkeitDerArt := true, beruflich := true, organisiertEhrenamtlich := false }

/-! ## Was in der Bescheinigung steht: leer oder nicht (§ 10 Abs 1a, 1c, 1e; § 11 Abs 4 bis 4b) -/

/-- Zahl der Einträge außer den Verurteilungen, die die Bescheinigung der Art nennt: Z 7 und 8 (1a, 1c), Z 7a (1e). -/
def weitereEintraege (a : Art) (z7 z7a z8 : Nat) : Nat :=
  match a with
  | .normal => 0
  | .kinderJugend => z7 + z8
  | .pflege => z7 + z8
  | .terror => z7a

/-- Welcher Wortlaut der leeren Bescheinigung nach § 11 Abs 4, 4a, 4b gilt. -/
inductive Leertext where
  /-- Abs 4: „scheint keine Verurteilung auf.“ -/
  | allgemein
  /-- Abs 4a: keine gekennzeichneten Verurteilungen wegen Sexualdelikten und keine Einträge nach Z 7 und 8. -/
  | sexualdelikte
  /-- Abs 4b: keine gekennzeichneten Verurteilungen nach den §§ 278b bis 278g und 282a StGB und keine Einträge nach Z 7a. -/
  | terror
  deriving DecidableEq, Repr

def leertext : Art → Leertext
  | .normal => .allgemein
  | .kinderJugend => .sexualdelikte
  | .pflege => .sexualdelikte
  | .terror => .terror

/-- Inhalt der Bescheinigung: `verurteilungen` und die Zahlen `z7`, `z7a`, `z8` der übrigen Einträge sind jeweils die nach
    Tilgung, Beschränkung und § 11 noch aufzunehmenden. -/
inductive Inhalt where
  | leer (text : Leertext)
  | nichtLeer (verurteilungen weitere : Nat)
  deriving DecidableEq, Repr

def inhalt (a : Art) (verurteilungen z7 z7a z8 : Nat) : Inhalt :=
  let w := weitereEintraege a z7 z7a z8
  if verurteilungen = 0 ∧ w = 0 then .leer (leertext a) else .nichtLeer verurteilungen w

/-! ## Die Sperre nach Tod und Alter (§ 11 Abs 1) -/

/-- § 11 Abs 1: Dürfen die Verurteilungen der Person nicht mehr aufgenommen werden? `tod`: Todestag, `none` bei
    Lebenden. `ja` heißt gesperrt. Am 90. Geburtstag selbst ist `offen`: Nach VwGH 95/08/0240 ist das Jahr schon mit
    Ablauf des Vortags vollendet, nach VwGH 84/03/0354 tritt der Rechtsverlust erst mit Ende des Tages ein
    (`Grundlagen/Lebensalter`). Liegt der Todestag nach dem Stichtag, lebt die Person am Stichtag noch.
    Die nach § 11 gesperrten Verurteilungen und die darauf bezogenen Einträge (§ 2 Abs 1 Z 7, 7a, 8) sind nicht aufzunehmen.
    `none` bei unmöglichen Daten: Stichtag oder Todestag vor der Geburt. -/
def gesperrt (stichtag geburt : Datum) (tod : Option Datum) : Option Wertung :=
  if Datum.lt stichtag geburt || (tod.map (Datum.lt · geburt)).getD false then none
  else some (match tod.filter (fun t => !Datum.lt stichtag t) with
  | none =>
    if Datum.vollendetNachAblauf geburt stichtag 90 then .ja
    else if Datum.vollendetAmAnfang geburt stichtag 90 then .offen
    else .nein
  | some t =>
    if Datum.lt (Datum.plusJahre t 5) stichtag then .ja
    else if Datum.vollendetNachAblauf geburt t 90 then .ja
    else if Datum.vollendetAmAnfang geburt stichtag 90 then .offen
    else .nein)

/-! ## Ausländische Tilgung (§ 11 Abs 3) -/

/-- § 11 Abs 3: Ist eine Tilgung nach dem Recht des Urteilsstaates zu berücksichtigen? Erst mit der Mitteilung an die
    Landespolizeidirektion Wien durch öffentliche Urkunde. -/
def auslandTilgungZuBeruecksichtigen (getilgtImUrteilsstaat mitOeffentlicherUrkundeMitgeteilt : Bool) : Bool :=
  getilgtImUrteilsstaat && mitOeffentlicherUrkundeMitgeteilt

/-! ## Fristen (§§ 9b Abs 2, 10a Abs 2, 10b) -/

/-- § 9b Abs 2 und § 10b: Höchstzahl der Arbeitstage ab Eingang. -/
inductive Ersuchen where
  /-- Auskunft an einen anderen Staat über einen Österreicher (§ 9b): 10 Arbeitstage. -/
  | anhang9b
  /-- Abfrage für den betroffenen Österreicher (§ 10b Abs 1, 1a): 20 Arbeitstage. -/
  | fuerBetroffenen
  /-- Abfrage mit Zustimmung für eine Tätigkeit mit Minderjährigen oder wehrlosen Personen (§ 10b Abs 2): 10. -/
  | fuerTaetigkeit
  deriving DecidableEq, Repr

def hoechstArbeitstage : Ersuchen → Nat
  | .anhang9b => 10
  | .fuerBetroffenen => 20
  | .fuerTaetigkeit => 10

/-- Ist die Antwort noch rechtzeitig? Gezählt wird ab Eingang; bei § 9b Abs 2 Satz 2 ab Erhalt der weiteren Informationen,
    wenn die Landespolizeidirektion rückfragen musste (`seitWeitererInformation`, nur für den Anhang beachtet). Vor dem
    1. November 2025 `none`. Das Gebot „unverzüglich“ rechnet das Modell nicht. -/
def rechtzeitig (stichtag : Datum) (e : Ersuchen) (arbeitstageSeitEingang : Nat)
    (seitWeitererInformation : Option Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 11, 1⟩ then none
  else some (match e, seitWeitererInformation with
    | .anhang9b, some k => k ≤ hoechstArbeitstage e
    | _, _ => arbeitstageSeitEingang ≤ hoechstArbeitstage e)

/-- § 10b Abs 1 verweist auf den Ablehnungsgrund der Fahndung (§ 10 Abs 3 Satz 2), Abs 2 nimmt die Ablehnungsgründe aus.
    Für den Anhang nach § 9b sagt weder § 9b noch § 10b etwas dazu: `none`. -/
def fahndungsAblehnungGilt : Ersuchen → Option Bool
  | .anhang9b => none
  | .fuerBetroffenen => some true
  | .fuerTaetigkeit => some false

/-- § 10a Abs 2: Ist der Betroffene zu verständigen, dass keine Informationen kamen? `ersuchenAm`: Zeitpunkt des
    Auskunftsersuchens; `reaktionAm`: Tag der Reaktion, falls eine kam. Eine Reaktion nach Ablauf der zwei Monate ändert
    nichts daran, dass innerhalb der Frist keine kam (Lesart). Ob ein Fristende am freien Tag vorrückt, ist offen (§ 903 ABGB,
    Art 5 EuFrÜb): Zwischen rechnerischem und verschobenem Ende `none`. Vor dem 1. November 2025 `none`, ebenso bei unmöglichen
    Daten (Stichtag oder Reaktion vor dem Ersuchen). -/
def keineAntwortMitzuteilen (stichtag ersuchenAm : Datum) (reaktionAm : Option Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 11, 1⟩ || Datum.lt stichtag ersuchenAm
      || (reaktionAm.map (Datum.lt · ersuchenAm)).getD false then none
  else
    let ende := Datum.plusMonate ersuchenAm 2
    let laeuft := rechtzeitigMitOderOhneVerschiebung ende stichtag
    let reaktion := match reaktionAm with
      | some r => rechtzeitigMitOderOhneVerschiebung ende r
      | none => Wertung.nein
    if laeuft == .ja || reaktion == .ja then some false
    else if laeuft == .offen || reaktion == .offen then none
    else some true

/-! ## Beispiele und Sätze -/

/-- § 9 Abs 1 umfasst weder Aufsicht und Weisungen noch Tätigkeitsverbote: Wer diese braucht, muss nach § 9a oder § 9d
    berechtigt sein. -/
theorem auskunft9_ohne_sonderdaten : umfasst9 .z7 = false ∧ umfasst9 .z7a = false ∧ umfasst9 .z8 = false := by
  decide

example : umfasst9a .z8 = true ∧ umfasst9a .z7a = false ∧ umfasst9d .z7a = true ∧ umfasst9d .z8 = false := by decide

/-- Eine inländische Behörde hat ab dem Geltungsbeginn dem Grunde nach Anspruch auf Auskunft; den Inhalt begrenzen § 6 TilgG
    und § 11. -/
theorem auskunft_inland_immer (s : Datum) (h : Datum.lt s ⟨2020, 1, 1⟩ = false) : auskunft9Abs1 s .inlandBehoerde = some true := by
  simp [auskunft9Abs1, h]

example : auskunft9Abs1 ⟨2026, 12, 25⟩ .inlandBehoerde = some true := auskunft_inland_immer _ (by decide)

-- EU-Behörde: Sicherheitsverwaltung ohne Gegenseitigkeit, sonstige Zwecke nur mit ihr.
example : auskunft9Abs1 ⟨2026, 12, 25⟩ (.euBehoerde true false) = some true ∧
    auskunft9Abs1 ⟨2026, 12, 25⟩ (.euBehoerde false false) = some false ∧
    auskunft9Abs1 ⟨2026, 12, 25⟩ (.euBehoerde false true) = some true := by decide
example : auskunft9Abs1 ⟨2026, 12, 25⟩ (.andereAuslandsbehoerde false true) = some true ∧
    auskunft9Abs1 ⟨2026, 12, 25⟩ (.andereAuslandsbehoerde false false) = some false := by decide
-- Kinder- und Jugendhilfe: besondere Regel und konkrete Gefährdung.
example : auskunft9Abs1 ⟨2026, 12, 25⟩ (.kjhGefaehrdung true true) = some true ∧
    auskunft9Abs1 ⟨2026, 12, 25⟩ (.kjhGefaehrdung true false) = some false ∧
    auskunft9Abs1 ⟨2026, 12, 25⟩ (.einrichtung220b false true) = some false ∧
    auskunft9Abs1 ⟨2026, 12, 25⟩ (.militaerKommando false) = some false ∧
    auskunft9Abs1 ⟨2019, 12, 31⟩ .inlandBehoerde = none := by decide

/-- § 9a und § 9d im Vergleich (Stichtag 2026): Schulbehörden bekommen nur 9a, Arbeitgeber der kritischen Infrastruktur nur
    9d, und das Vereinigte Königreich steht in 9a ausdrücklich, in 9d nur über Kapitel V. -/
theorem sonderauskunft_trennung :
    auskunft9a ⟨2026, 12, 25⟩ (.anstellungKinder true) = some true ∧
    auskunft9d ⟨2026, 12, 25⟩ (.anstellungKinder true) = some false ∧
    auskunft9a ⟨2026, 12, 25⟩ (.anstellungKritisch true) = some false ∧
    auskunft9d ⟨2026, 12, 25⟩ (.anstellungKritisch true) = some true ∧
    auskunft9a ⟨2026, 12, 25⟩ (.auslandStrafverfahren true false) = some true ∧
    auskunft9d ⟨2026, 12, 25⟩ (.auslandStrafverfahren true false) = some false ∧
    auskunft9d ⟨2026, 12, 25⟩ (.auslandStrafverfahren true true) = some true ∧
    auskunft9d ⟨2026, 12, 25⟩ (.auslandStrafverfahren false false) = some true := by
  decide

example : auskunft9a ⟨2026, 12, 25⟩ (.gericht false) = some false ∧
    auskunft9d ⟨2026, 12, 25⟩ .verwaltung9d5 = some true ∧ auskunft9a ⟨2026, 12, 25⟩ .verwaltung9d5 = some false ∧
    auskunft9a ⟨2025, 10, 31⟩ (.strafvollzug true) = none ∧ auskunft9d ⟨2023, 2, 28⟩ (.strafvollzug true) = none ∧
    auskunft9a ⟨2026, 12, 25⟩ (.strafvollzug true) = some true ∧ auskunft9a ⟨2026, 12, 25⟩ (.strafvollzug false) = some false ∧
    auskunft9d ⟨2026, 12, 25⟩ (.strafvollzug false) = some false := by decide

/-- Mit E-ID über die eingerichtete Infrastruktur ist stets die Landespolizeidirektion Wien zuständig, wo immer der
    Antragsteller ist. -/
theorem eid_immer_wien (s : Datum) (h : Datum.lt s ⟨2025, 11, 1⟩ = false) (a : Aufenthalt) :
    zustaendig s a true = some .lpdWien := by simp [zustaendig, h]

example : zustaendig ⟨2026, 12, 25⟩ .ausland true = some .lpdWien := eid_immer_wien _ (by decide) _
example : zustaendig ⟨2026, 12, 25⟩ .gemeinde false = some .buergermeister ∧
    zustaendig ⟨2026, 12, 25⟩ .lpdGebiet false = some .landespolizeidirektion ∧
    zustaendig ⟨2026, 12, 25⟩ .ausland false = some .vertretungsbehoerde ∧
    zustaendig ⟨2025, 10, 31⟩ .gemeinde true = none := by decide

-- Aufforderung: Terrorbescheinigung nur für berufliche Tätigkeit, die anderen auch ehrenamtlich.
example : aufforderungGenuegt .terror { musterAufforderung with beruflich := false, organisiertEhrenamtlich := true } =
    some false := by decide
example : aufforderungGenuegt .kinderJugend
    { musterAufforderung with beruflich := false, organisiertEhrenamtlich := true } = some true := by decide
example : aufforderungGenuegt .pflege { musterAufforderung with schriftlich := false } = some false := by decide
example : aufforderungGenuegt .normal musterAufforderung = none := by decide
example : aufforderungNoetig ⟨2020, 6, 30⟩ .pflege = none ∧ aufforderungNoetig ⟨2020, 7, 1⟩ .pflege = some true ∧
    aufforderungNoetig ⟨2014, 1, 1⟩ .kinderJugend = some true ∧ aufforderungNoetig ⟨2013, 12, 31⟩ .kinderJugend = none ∧
    aufforderungNoetig ⟨2023, 3, 1⟩ .terror = some true ∧ aufforderungNoetig ⟨2000, 1, 1⟩ .normal = some false := by decide

/-- Die Bescheinigung ist genau dann leer, wenn weder aufzunehmende Verurteilungen noch einer der Einträge ihrer Art
    vorliegen. -/
theorem leer_erst_ohne_eintraege (a : Art) (v z7 z7a z8 : Nat) :
    (∃ t, inhalt a v z7 z7a z8 = .leer t) ↔ v = 0 ∧ weitereEintraege a z7 z7a z8 = 0 := by
  unfold inhalt
  by_cases h : v = 0 ∧ weitereEintraege a z7 z7a z8 = 0
  · simp [h]
  · simp only [ite_eq_right h]
    constructor
    · rintro ⟨t, ht⟩; cases ht
    · exact fun hh => absurd hh h

example : ∃ t, inhalt .kinderJugend 0 0 3 0 = .leer t := (leer_erst_ohne_eintraege _ _ _ _ _).2 (by decide)
example : inhalt .kinderJugend 0 0 0 1 = .nichtLeer 0 1 ∧ inhalt .normal 0 4 4 4 = .leer .allgemein ∧
    inhalt .terror 0 3 0 3 = .leer .terror ∧ inhalt .pflege 0 0 0 0 = .leer .sexualdelikte ∧
    inhalt .terror 0 0 1 0 = .nichtLeer 0 1 := by decide

/-- Grenze des Modells in `TilgG.Auskunft`: Es hat keine Eingabe für ein Tätigkeitsverbot (Z 8), das nach § 10 Abs 1a in die
    Bescheinigung gehört; ohne Verurteilungen sagt es „keine Verurteilung“. -/
theorem tilgg_modell_zaehlt_nur_verurteilungen :
    AustrianLawLean.TilgG.Auskunft.bescheinigung 100 .kinderJugend true false [] =
      .keineVerurteilung ∧ inhalt .kinderJugend 0 0 0 1 = .nichtLeer 0 1 := by
  decide

/-- Nach Ablauf von fünf Jahren seit dem Tod sind die Verurteilungen immer gesperrt, gleich wie alt die Person war. -/
theorem nach_fuenf_jahren_gesperrt (s geburt t : Datum) (h : Datum.lt (Datum.plusJahre t 5) s = true)
    (hl : Datum.lt s t = false) (hg : Datum.lt s geburt = false) (ht : Datum.lt t geburt = false) :
    gesperrt s geburt (some t) = some .ja := by
  simp [gesperrt, Option.filter, hl, h, hg, ht]

example : gesperrt ⟨2026, 12, 25⟩ ⟨1970, 1, 1⟩ (some ⟨2021, 12, 24⟩) = some .ja :=
  nach_fuenf_jahren_gesperrt _ _ _ (by decide) (by decide) (by decide) (by decide)

-- Lebende: am Vortag des 90. Geburtstags nein, am Geburtstag offen, ab dem Tag danach ja.
example : gesperrt ⟨2020, 1, 1⟩ ⟨1935, 1, 1⟩ (some ⟨2030, 1, 1⟩) = some .nein := by decide
example : gesperrt ⟨2026, 3, 9⟩ ⟨1936, 3, 10⟩ none = some .nein := by decide
example : gesperrt ⟨2026, 3, 10⟩ ⟨1936, 3, 10⟩ none = some .offen := by decide
example : gesperrt ⟨2026, 3, 11⟩ ⟨1936, 3, 10⟩ none = some .ja := by decide
-- Tod: der fünfte Jahrestag zählt noch.
example : gesperrt ⟨2026, 6, 1⟩ ⟨1970, 1, 1⟩ (some ⟨2021, 6, 1⟩) = some .nein := by decide
example : gesperrt ⟨2026, 6, 2⟩ ⟨1970, 1, 1⟩ (some ⟨2021, 6, 1⟩) = some .ja := by decide
-- Mit 89 gestorben, rechnerisch heute über 90: offen; mit über 90 gestorben: gesperrt.
example : gesperrt ⟨2026, 6, 1⟩ ⟨1935, 1, 1⟩ (some ⟨2024, 6, 1⟩) = some .offen := by decide
example : gesperrt ⟨2026, 6, 1⟩ ⟨1933, 1, 1⟩ (some ⟨2024, 6, 1⟩) = some .ja := by decide
-- Unmögliche Daten: Tod vor der Geburt, Stichtag vor der Geburt.
example : gesperrt ⟨2026, 6, 1⟩ ⟨1970, 1, 1⟩ (some ⟨1969, 12, 31⟩) = none ∧
    gesperrt ⟨1969, 12, 31⟩ ⟨1970, 1, 1⟩ none = none := by decide

/-- § 11 Abs 3: Ohne die Mitteilung mit öffentlicher Urkunde wird die ausländische Tilgung nicht berücksichtigt. -/
theorem ohne_urkunde_nicht (g : Bool) : auslandTilgungZuBeruecksichtigen g false = false := by
  cases g <;> decide

example : auslandTilgungZuBeruecksichtigen true true = true ∧ auslandTilgungZuBeruecksichtigen true false = false ∧
    auslandTilgungZuBeruecksichtigen false true = false := by decide

-- Arbeitstage: am zehnten noch, am elften nicht; für den Betroffenen zwanzig; nach Rückfrage zählt der Eingang der
-- weiteren Informationen.
example : rechtzeitig ⟨2026, 12, 25⟩ .anhang9b 10 none = some true ∧
    rechtzeitig ⟨2026, 12, 25⟩ .anhang9b 11 none = some false ∧
    rechtzeitig ⟨2026, 12, 25⟩ .anhang9b 15 (some 5) = some true ∧
    rechtzeitig ⟨2026, 12, 25⟩ .anhang9b 30 (some 11) = some false ∧
    rechtzeitig ⟨2026, 12, 25⟩ .fuerBetroffenen 20 none = some true ∧
    rechtzeitig ⟨2026, 12, 25⟩ .fuerBetroffenen 21 (some 1) = some false ∧
    rechtzeitig ⟨2026, 12, 25⟩ .fuerTaetigkeit 11 none = some false ∧
    rechtzeitig ⟨2025, 10, 31⟩ .anhang9b 1 none = none ∧
    fahndungsAblehnungGilt .fuerTaetigkeit = some false ∧ fahndungsAblehnungGilt .fuerBetroffenen = some true ∧
    fahndungsAblehnungGilt .anhang9b = none := by decide

/-- Mit einer Reaktion innerhalb der zwei Monate ist nie mitzuteilen, dass keine Information kam. -/
theorem reaktion_keine_mitteilung (s e r : Datum)
    (hr : rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate e 2) r = .ja) (b : Bool)
    (h : keineAntwortMitzuteilen s e (some r) = some b) : b = false := by
  unfold keineAntwortMitzuteilen at h
  split at h
  · cases h
  · simp [hr] at h; exact h

example : ∀ b, keineAntwortMitzuteilen ⟨2027, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 5, 1⟩) = some b → b = false :=
  fun b h => reaktion_keine_mitteilung _ _ _ (by decide +kernel) b h

example : keineAntwortMitzuteilen ⟨2027, 1, 1⟩ ⟨2026, 3, 1⟩ none = some true ∧
    keineAntwortMitzuteilen ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ none = some false ∧
    keineAntwortMitzuteilen ⟨2026, 5, 2⟩ ⟨2026, 3, 1⟩ none = none ∧
    keineAntwortMitzuteilen ⟨2026, 5, 5⟩ ⟨2026, 3, 1⟩ none = some true ∧
    keineAntwortMitzuteilen ⟨2027, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 5, 2⟩) = none ∧
    keineAntwortMitzuteilen ⟨2027, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 5, 5⟩) = some true ∧
    keineAntwortMitzuteilen ⟨2027, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 2, 28⟩) = none ∧
    keineAntwortMitzuteilen ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ none = none := by decide +kernel

-- Die ersten Tage der Fassungen und die Empfänger, die nach §§ 9a und 9d nicht genannt sind.
example : auskunft9a ⟨2025, 11, 1⟩ (.strafvollzug true) = some true ∧ auskunft9d ⟨2023, 3, 1⟩ (.strafvollzug true) = some true ∧
    auskunft9a ⟨2026, 12, 25⟩ (.anstellungStaat true) = some false ∧
    auskunft9d ⟨2026, 12, 25⟩ (.anstellungPflege true) = some false := by decide
-- § 11 Abs 1 bei Verstorbenen: mit 90 gestorben; am Stichtag 89 oder 90 Jahre seit der Geburt.
example : gesperrt ⟨2026, 6, 1⟩ ⟨1935, 1, 1⟩ (some ⟨2025, 6, 1⟩) = some .ja ∧
    gesperrt ⟨2026, 6, 1⟩ ⟨1937, 1, 1⟩ (some ⟨2024, 6, 1⟩) = some .nein ∧
    gesperrt ⟨2026, 6, 1⟩ ⟨1936, 1, 1⟩ (some ⟨2024, 6, 1⟩) = some .offen := by decide
-- Ersuchen, Reaktion und Stichtag am ersten Tag der Fassung; davor keine Antwort.
example : keineAntwortMitzuteilen ⟨2025, 11, 1⟩ ⟨2025, 11, 1⟩ none = some false ∧
    keineAntwortMitzuteilen ⟨2025, 11, 1⟩ ⟨2025, 11, 1⟩ (some ⟨2025, 11, 1⟩) = some false ∧
    keineAntwortMitzuteilen ⟨2025, 10, 31⟩ ⟨2025, 10, 1⟩ none = none := by decide +kernel

end AustrianLawLean.StRegG.Auskunft
