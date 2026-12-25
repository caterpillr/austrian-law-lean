import AustrianLawLean.BgldLBG.Grab
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Kärntner Bestattungsgesetz: Exhumierung, Benützungsrecht an Grabstätten, Aufsicht und Auflassung (K-BStG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Bestattungsgesetz – K-BStG, LGBl. Nr. 61/1971 (Gesetzesnummer 10000046), Fassung vom 25. Dezember 2026,
CC BY 4.0. § 8 (`LKT40013034`), § 20 (`LKT40013040`), § 24 (`LKT40013043`), § 25 (`LKT12000298`), § 26
(`LKT40013044`), § 26a (`LKT40012606`), § 27a (`LKT40009205`).

**§ 25 Abs 1:** „Abgesehen von den auf Grund bundesrechtlicher Vorschriften angeordneten Exhumierungen bedarf jede
Enterdigung von Leichen, Leichenteilen oder Leichenresten der Bewilligung des Bürgermeisters. Antragsberechtigt ist, wer
ein Interesse an der Enterdigung glaubhaft macht.“ Abs 2 Satz 1: „Die Bewilligung ist nur zum Zwecke der Umbettung, der
Feuerbestattung oder aus sonstigen wichtigen Gründen und nur dann zu erteilen, wenn eine Gefährdung der Gesundheit
ausgeschlossen ist.“

**§ 26 Abs 4:** „Die Benützungsdauer ist für Gräber mit mindestens zehn Jahren, für Grüfte mit mindestens 25 Jahren
festzulegen.“ Abs 5: „Der Rechtsträger der Bestattungsanlage hat dem Benützungsberechtigten das Erlöschen des
Benützungsrechtes durch Zeitablauf oder durch Auflassung oder Stilllegung der Bestattungsanlage mindestens sechs Monate
vorher mitzuteilen.“ Abs 6 Satz 1: „In der Friedhofs- oder Urnenstättenordnung darf vorgesehen werden, dass nach dem
Erlöschen des Benützungsrechtes Leichenreste und Aschereste (Urnen), sofern sie der bisher Benützungsberechtigte nicht
innerhalb einer Frist von sechs Monaten anderweitig beisetzen oder beerdigen lässt oder innerhalb dieser Frist kein
Rechtsnachfolger ermittelt werden kann, vom Rechtsträger der Bestattungsanlage in einem Gemeinschaftsgrab beerdigt oder
beigesetzt werden können.“

**§ 24 Abs 1** (Auszug): „Bestattungsanlagen im Sinne des § 17 Abs. 2 lit. a und lit. b sowie Sonderbestattungsanlagen,
die der Beerdigung von Leichen dienen (§ 19 Abs. 7), sind mindestens jedes fünfte Jahr und Sonderbestattungsanlagen, die
der Beisetzung oder Verwahrung von Leichenasche dienen (§ 19 Abs. 8), sind mindestens jedes zehnte Jahr zu überprüfen.“
Abs 1a Satz 2: „Die Gemeinde hat die Bezirksverwaltungsbehörde von einer geplanten Überprüfung, an der der Amtsarzt als
ärztlicher Sachverständiger mitwirken soll, rechtzeitig, mindestens jedoch sechs Wochen vor der geplanten Überprüfung, zu
informieren.“ Abs 4 Satz 1: „Der Wechsel der Rechtsträgerschaft einer Bestattungsanlage im Sinne des § 17 Abs. 2 lit. a
oder lit. b ist dem Bürgermeister mindestens sechs Monate, der Wechsel der Rechtsträgerschaft einer Bestattungsanlage im
Sinne des § 17 Abs. 2 lit. c mindestens einen Monat vorher schriftlich anzuzeigen.“

**§ 20 Abs 6:** „Die Bewilligung zur Auflassung oder Stilllegung einer Bestattungsanlage im Sinne des § 17 Abs. 2 lit. a
und lit. b, deren Rechtsträger nicht die Gemeinde ist, darf nur verweigert werden, wenn ein Weiterbetrieb der
Bestattungsanlage aus Gründen der öffentlichen Ordnung oder der öffentlichen Gesundheit erforderlich ist und der Bedarf
nicht anderweitig gedeckt werden kann. Die Verpflichtung zum Weiterbetrieb darf zwei Jahre nicht übersteigen. Die
Bewilligung zur Auflassung oder Stilllegung einer Bestattungsanlage im Sinne des § 17 Abs. 2 lit. c darf nicht verweigert
werden.“

**§ 26a Abs 5:** „Bei Auflassung der Bestattungsanlage sind das Verzeichnis und der Übersichtsplan über die
Bestattungsstätten vom Rechtsträger oder von dessen Rechtsnachfolger entweder selbst durch mindestens 30 Jahre weiter zu
verwahren oder der Gemeinde (§ 24 Abs. 1) zur Verwahrung zu übergeben.“ **§ 8 Abs 3:** „Der Totenbeschauschein ist vom
Bürgermeister mindestens 20 Jahre lang aufzubewahren.“

**§ 27a Abs 1** (Auszug): „doch kann jeder der beiden Teile, wenn er sich durch den Bescheid über die Entschädigung
benachteiligt erachtet, innerhalb eines Jahres nach Zustellung des Bescheides der Landesregierung die Entscheidung über die
Höhe der Entschädigung beim Landesgericht beantragen.“

**§ 2 1. COVID-19-JuBG** (`NOR40221458`): „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020
wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht
eingerechnet.“ Das Modell liest den Antrag beim Landesgericht nach § 27a Abs 1 als solchen Antrag (Inkrafttreten am 22. März
2020).

## Geltungsbeginn

Frühere Fassungen: § 26 Abs 4 lautete schon in `LKT40007308` (Fassung am 1. Jänner 2019) gleich, die Abs 5 und 6 gab es dort
nicht; § 24 verlangte damals für alle Anlagen eine Überprüfung jedes fünfte Jahr (`LKT40007307`). § 25 gilt laut RIS seit 1. Jänner 1972, die hier verwendeten Fassungen der §§ 8, 20, 24 und 26 seit 1. August 2019, § 26a
seit 1. Dezember 2018, § 27a seit 1. Jänner 2014. Jede Funktion sagt für Tage davor nichts (`none`); maßgeblich ist der Tag
der Handlung, bei Fristen der Tag, der geprüft wird.

## Rechnung (Lesarten)

* § 25 Abs 2: „nur … und nur dann“ nennt notwendige Bedingungen. Sind sie erfüllt, sagt das Modell nur `moeglich`, nicht,
  dass zu erteilen ist; die Auflagen (Satz 2) sind nicht modelliert.
* § 26 Abs 6: Die Bedingung liest das Modell als ‚nicht anderweitig beigesetzt‘. Die zweite Alternative (kein
  Rechtsnachfolger ermittelbar) wird dann nicht gesondert gebraucht; ein Rechtsnachfolger, der die Reste anderweitig
  beisetzen lässt, fällt unter die erste. Ohne den Hinweis auf die Rechtsfolge (Satz 2) ist das Ergebnis `offen`: Das Gesetz
  ordnet den Hinweis an, sagt aber nicht, was ohne ihn gilt.
* „Mindestens … vorher“: `BgldLBG.Grab.mindestensMonateVor` (`offen`, wenn das zurückgerechnete Ende auf einen Werktag
  rücken könnte). Für die sechs Wochen in Tagen rechnet `mindestensTageVor` ebenso.
* Fristende: Ob es nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt das Gesetz nicht (`offen` dazwischen,
  `BgldLBG.Grab.nachFristende`).
* § 24 Abs 1 „mindestens jedes fünfte Jahr“: Das Modell rechnet nach Kalenderjahren und Jahrestagen. Bis zum fünften
  Jahrestag `ja`, ab dem sechsten Kalenderjahr `nein`, dazwischen (im fünften Kalenderjahr nach dem Jahrestag) `offen`.
* Altfälle ohne Übergangsregel sind `offen`: Aschen-Sonderanlagen, deren frühere Fünfjahresfrist vor dem 1. August 2019 ablief
  (§ 24 Abs 1), und Verzeichnisse von Anlagen, die vor dem 1. Dezember 2018 aufgelassen wurden (§ 26a Abs 5).

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden: Abfragen am 25. Dezember 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach
‚Kärntner Bestattungsgesetz‘.

## Befunde

* **Gruft länger als Grab (`benuetzungsdauer_grenzen_ktn`):** Die Friedhofsordnung muss für Grüfte mindestens 25, für Gräber mindestens
  zehn Jahre festlegen.
* **Auflassung einer Sonderanlage nie versagbar (`sonderanlage_nie_versagen`).**

## Nicht modelliert

* § 17 (Arten der Anlagen), § 18 (Pflicht der Gemeinden zur Bereitstellung), § 19 (Lage und Ausstattung), § 20 Abs 1 bis 5
  und 7 bis 9 (Bewilligungsverfahren, Auflagen, Nachsorge), § 21 und § 22 (Verwendung und Beisetzung in Sonderanlagen).
* § 22 Abs 2 bis 4 (Antrag auf Beisetzung in Sonderanlagen), § 24 Abs 2 und 3 (Mängelbescheid), § 26 Abs 1 bis 3 und 7, § 26a Abs 1 bis 4 (Führung der Verzeichnisse), § 27
  (Entgelt), § 27a sonst (Enteignungsverfahren).
-/

-- Modultabelle: §§ 8, 20, 24, 25, 26, 26a, 27a K-BStG (Kärnten) | `benuetzungsdauer_grenzen_ktn`, `sonderanlage_nie_versagen`, `gemeinschaftsgrab_grenze_ktn`

namespace AustrianLawLean.KtnBStG.Grab

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldLBG.Grab (nachFristende mindestensMonateVor zaehlbar)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (beruehrt2020 verlaengertAntrag)

/-- Inkrafttreten der Fassung des § 25. -/
def inKraft25 : Datum := ⟨1972, 1, 1⟩

/-- Inkrafttreten der Fassungen der §§ 8, 20, 24 und 26. -/
def inKraft2019 : Datum := ⟨2019, 8, 1⟩

/-- Inkrafttreten der Fassung des § 26a. -/
def inKraft26a : Datum := ⟨2018, 12, 1⟩

/-- Inkrafttreten der Fassung des § 27a. -/
def inKraft27a : Datum := ⟨2014, 1, 1⟩

/-- Ergebnis nur für Tage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

/-! ## § 25: Exhumierung -/

/-- § 25 Abs 2: der Zweck der Enterdigung. -/
inductive Zweck where
  | umbettung
  | feuerbestattung
  /-- Ein sonstiger Grund; ob er „wichtig“ ist, ist eine Wertung. -/
  | sonstiger (wichtig : Wertung)
  deriving DecidableEq, Repr

/-- Ergebnis eines Antrags auf Enterdigung. -/
inductive Exhumierung where
  /-- Nach Bundesrecht angeordnet: keine Bewilligung des Bürgermeisters nötig. -/
  | keineBewilligungNoetig
  /-- Eine notwendige Voraussetzung fehlt. -/
  | versagen
  /-- Die genannten Voraussetzungen sind erfüllt; das Gesetz sagt nicht, dass zu erteilen ist. -/
  | moeglich
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 2 Satz 1: Zweck als Wertung. -/
def zweckZulaessig : Zweck → Wertung
  | .umbettung => .ja
  | .feuerbestattung => .ja
  | .sonstiger w => w

/-- § 25 Abs 1 und 2: Exhumierung am Tag `stichtag`. `interesse` ist das glaubhaft gemachte Interesse (Antragsberechtigung),
`gefahrAusgeschlossen` der Ausschluss der Gesundheitsgefährdung. -/
def exhumierung (stichtag : Datum) (bundesrechtlich : Bool) (interesse : Wertung) (zweck : Zweck)
    (gefahrAusgeschlossen : Wertung) : Option Exhumierung :=
  ab inKraft25 stichtag <|
    if bundesrechtlich then .keineBewilligungNoetig
    else match Wertung.und interesse (Wertung.und (zweckZulaessig zweck) gefahrAusgeschlossen) with
      | .ja => .moeglich
      | .nein => .versagen
      | .offen => .offen

/-! ## § 26 Abs 4 bis 6: Benützungsrecht -/

/-- Art der Bestattungsstätte für § 26 Abs 4. -/
inductive Staette where
  | grab
  | gruft
  deriving DecidableEq, Repr

/-- § 26 Abs 4: Darf die Friedhofsordnung für diese Stätte eine Benützungsdauer von `jahre` Jahren festlegen? -/
def dauerZulaessig (stichtag : Datum) (s : Staette) (jahre : Nat) : Option Bool :=
  ab inKraft2019 stichtag (decide ((match s with | .grab => 10 | .gruft => 25) ≤ jahre))

/-- § 26 Abs 5: Wurde das Erlöschen rechtzeitig (mindestens sechs Monate vorher) mitgeteilt? Geprüft wird der Tag der
Mitteilung. Lesart für Altfälle: Erlischt das Recht früher als sechs Monate nach dem 1. August 2019, sagt das Modell `offen`
(die Vorfassung kannte die Pflicht nicht, eine Übergangsregel fehlt). -/
def mitteilungRechtzeitig (mitteilung erloeschen : Datum) : Option Wertung :=
  ab inKraft2019 mitteilung
    (if Datum.lt erloeschen (inKraft2019.plusMonate 6) then .offen else mindestensMonateVor 6 mitteilung erloeschen)

/-- § 26 Abs 6: Darf der Rechtsträger die Reste am Tag `stichtag` in ein Gemeinschaftsgrab geben? `vorgesehen`: die Ordnung sieht es
vor; `andersBeigesetzt`: die Reste wurden anderweitig beigesetzt; `hingewiesen`: die Mitteilung wies auf die Rechtsfolge hin. War
das Recht schon vor dem 1. August 2019 erloschen, sagt das Modell `offen` (Lesart wie bei Abs 5). -/
def gemeinschaftsgrabZulaessig (stichtag erloschen : Datum) (vorgesehen andersBeigesetzt hingewiesen : Bool) : Option Wertung :=
  ab inKraft2019 stichtag <|
    if Datum.lt erloschen inKraft2019 then .offen
    else Wertung.und (Wertung.ofBool (vorgesehen && !andersBeigesetzt))
      (Wertung.und (nachFristende (erloschen.plusMonate 6) stichtag) (if hingewiesen then .ja else .offen))

/-! ## § 24: Aufsicht -/

/-- § 24 Abs 1: Art der Anlage für das Überprüfungsintervall. -/
inductive Anlage where
  /-- Friedhof, Urnenstätte oder Sonderanlage zur Beerdigung von Leichen. -/
  | friedhofUrnenstaetteOderErdSonderanlage
  /-- Sonderanlage für die Beisetzung oder Verwahrung von Leichenasche. -/
  | ascheSonderanlage
  deriving DecidableEq, Repr

/-- § 24 Abs 1: das Intervall in Jahren. -/
def intervall : Anlage → Nat
  | .friedhofUrnenstaetteOderErdSonderanlage => 5
  | .ascheSonderanlage => 10

/-- § 24 Abs 1: Ist die Überprüfung am Tag `naechste` nach der letzten am Tag `letzte` rechtzeitig? Aschen-Sonderanlagen: War die
frühere Frist (jedes fünfte Jahr) schon vor dem 1. August 2019 abgelaufen, sagt das Modell statt `ja` nur `offen`. -/
def ueberpruefungRechtzeitig (a : Anlage) (letzte naechste : Datum) : Option Wertung :=
  ab inKraft2019 naechste <|
    if Datum.lt naechste letzte then .offen
    else if Datum.le naechste (letzte.plusJahre (intervall a)) then
      (if a = .ascheSonderanlage && Datum.lt (letzte.plusJahre 5) inKraft2019 then .offen else .ja)
    else if decide (letzte.jahr + intervall a < naechste.jahr) then .nein
    else .offen

/-- ‚Mindestens `n` Tage vorher‘ (wie `BgldLBG.Grab.mindestensMonateVor`): `offen`, wenn das zurückgerechnete Ende auf einen
Werktag rücken könnte, und bei Tagen vor dem Jahr 2000 (die Tageszählung beginnt dort). -/
def mindestensTageVor (n : Nat) (tag ende : Datum) : Wertung :=
  if !(zaehlbar tag && zaehlbar ende) then .offen
  else if tag.toTag + n ≤ ende.toTag then .ja
  else if decide ((Fristende.Regel.avg33.ende (Fristende.argKalender .offen) (ende.toTag - n)).spaet < tag.toTag) then .nein
  else .offen

/-- Ergebnis zur Information über eine geplante Überprüfung. -/
inductive Information where
  /-- Bei Aschen-Sonderanlagen wirkt kein Amtsarzt mit; die Informationspflicht greift nicht. -/
  | keinePflicht
  | rechtzeitig (w : Wertung)
  deriving DecidableEq, Repr

/-- § 24 Abs 1a: Die Gemeinde informiert die Bezirksverwaltungsbehörde von einer Überprüfung, an der der Amtsarzt mitwirken soll,
mindestens sechs Wochen vorher. -/
def informationRechtzeitig (a : Anlage) (information pruefung : Datum) : Option Information :=
  ab inKraft2019 information
    (match a with
      | .ascheSonderanlage => .keinePflicht
      | _ => .rechtzeitig (mindestensTageVor 42 information pruefung))

/-- § 24 Abs 4 Satz 1: Anzeige des Wechsels der Rechtsträgerschaft. `sonderanlage`: § 17 Abs 2 lit. c. -/
def wechselAnzeigeRechtzeitig (sonderanlage : Bool) (anzeige wechsel : Datum) : Option Wertung :=
  ab inKraft2019 anzeige (mindestensMonateVor (if sonderanlage then 1 else 6) anzeige wechsel)

/-! ## § 20 Abs 6: Auflassung und Stilllegung -/

/-- Ergebnis zur Verweigerung der Bewilligung zur Auflassung oder Stilllegung. -/
inductive Verweigerung where
  | darfNicht
  /-- Die notwendige Bedingung ist erfüllt; das Gesetz sagt nicht, dass verweigert werden muss oder darf. -/
  | moeglich
  | offen
  /-- Die Gemeinde ist Rechtsträgerin einer Anlage nach lit. a oder b: § 20 Abs 6 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 20 Abs 6: Darf die Bewilligung zur Auflassung oder Stilllegung verweigert werden? `erforderlich`: Weiterbetrieb aus Gründen
der öffentlichen Ordnung oder Gesundheit; `anderweitigDeckbar`: der Bedarf kann anderweitig gedeckt werden. -/
def verweigern (stichtag : Datum) (sonderanlage gemeindeIstTraeger : Bool) (erforderlich anderweitigDeckbar : Wertung) :
    Option Verweigerung :=
  ab inKraft2019 stichtag <|
    if sonderanlage then .darfNicht
    else if gemeindeIstTraeger then .nichtGeregelt
    else match Wertung.und erforderlich (Wertung.nicht anderweitigDeckbar) with
      | .ja => .moeglich
      | .nein => .darfNicht
      | .offen => .offen

/-- § 20 Abs 6 Satz 2: Eine Weiterbetriebspflicht für `monate` Monate hält die Grenze von zwei Jahren ein. -/
def weiterbetriebImRahmen (stichtag : Datum) (monate : Nat) : Option Bool :=
  ab inKraft2019 stichtag (decide (monate ≤ 24))

/-! ## §§ 26a, 8, 27a: Aufbewahrung und Antrag -/

/-- § 26a Abs 5: Ist am Tag `stichtag` die Mindestzeit um, für die der Rechtsträger Verzeichnis und Plan nach der Auflassung am Tag
`auflassung` verwahren muss? `uebergeben`: nach der Auflassung der Gemeinde zur Verwahrung übergeben; dann trifft ihn die Pflicht nicht mehr.
Auflassung vor dem 1. Dezember 2018: vor Ablauf der 30 Jahre `offen` (keine Übergangsregel). Eine Übergabe an einem Tag vor der
Auflassung: `none`. -/
def verwahrungEndet (stichtag auflassung : Datum) (uebergeben : Bool) : Option Wertung :=
  if uebergeben && Datum.lt stichtag auflassung then none else ab inKraft26a stichtag
    (if uebergeben then .ja
      else Wertung.oder (nachFristende (auflassung.plusJahre 30) stichtag)
        (if Datum.lt auflassung inKraft26a then .offen else .nein))

/-- § 8 Abs 3: Sind die 20 Jahre Aufbewahrung eines am Tag `ausstellung` ausgestellten Totenbeschauscheins am Tag `stichtag` um? -/
def scheinAufbewahrungEndet (stichtag ausstellung : Datum) : Option Wertung :=
  ab inKraft2019 stichtag (nachFristende (ausstellung.plusJahre 20) stichtag)

/-- § 27a Abs 1: Antrag beim Landesgericht zur Höhe der Entschädigung, binnen einem Jahr nach Zustellung. Berührt die Frist den
22. März bis 30. April 2020, zählt diese Zeit nicht mit (§ 2 1. COVID-19-JuBG). -/
def entschaedigungsantragRechtzeitig (zustellung antrag : Datum) : Option Wertung :=
  ab inKraft27a zustellung <|
    let jahr := zustellung.plusJahre 1
    let ende := if beruehrt2020 zustellung jahr then verlaengertAntrag zustellung jahr else jahr
    Wertung.und (Wertung.ofBool (Datum.le zustellung antrag))
      (Fristende.rechtzeitigMitOderOhneVerschiebung ende antrag)

/-! ## Sätze und Beispiele -/

/-- Grenztage: Übergabe am Tag der Auflassung und davor; Antrag am Tag der Zustellung. -/
example : verwahrungEndet ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true = some .ja ∧
    verwahrungEndet ⟨2027, 1, 3⟩ ⟨2027, 1, 4⟩ true = none ∧
    verwahrungEndet ⟨2027, 1, 3⟩ ⟨2027, 1, 4⟩ false = some .nein ∧
    entschaedigungsantragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .ja := by decide +kernel

/-- § 25 Abs 2: Ohne ausgeschlossene Gesundheitsgefährdung wird nie bewilligt. -/
theorem gefahr_versagt (d : Datum) (i : Wertung) (z : Zweck) (h : Datum.le inKraft25 d = true) :
    exhumierung d false i z .nein = some .versagen := by
  have e : Wertung.und i (Wertung.und (zweckZulaessig z) .nein) = .nein := by
    cases i <;> cases h' : zweckZulaessig z <;> rfl
  simp [exhumierung, ab, h, e]

/-- Umbettung mit Interesse ohne Gefahr ist möglich; ein sonstiger, nicht wichtiger Grund wird versagt; eine bundesrechtlich
angeordnete Exhumierung braucht keine Bewilligung. -/
example : exhumierung ⟨2026, 12, 25⟩ false .ja .umbettung .ja = some .moeglich ∧
    exhumierung ⟨2026, 12, 25⟩ false .ja (.sonstiger .nein) .ja = some .versagen ∧
    exhumierung ⟨2026, 12, 25⟩ false .ja (.sonstiger .offen) .ja = some .offen ∧
    exhumierung ⟨2026, 12, 25⟩ false .nein .feuerbestattung .ja = some .versagen ∧
    exhumierung ⟨2026, 12, 25⟩ true .nein .umbettung .nein = some .keineBewilligungNoetig ∧
    exhumierung ⟨1971, 12, 31⟩ false .ja .umbettung .ja = none := by decide

/-- § 26 Abs 4: Grab zehn Jahre, Gruft 25 Jahre, jeweils an der Grenze. -/
theorem benuetzungsdauer_grenzen_ktn :
    dauerZulaessig ⟨2026, 12, 25⟩ .grab 9 = some false ∧ dauerZulaessig ⟨2026, 12, 25⟩ .grab 10 = some true ∧
    dauerZulaessig ⟨2026, 12, 25⟩ .gruft 24 = some false ∧ dauerZulaessig ⟨2026, 12, 25⟩ .gruft 25 = some true := by decide

/-- § 26 Abs 6: An den sechs Monaten nach dem Erlöschen am 1. März 2026 (1. September 2026, Dienstag). -/
theorem gemeinschaftsgrab_grenze_ktn :
    gemeinschaftsgrabZulaessig ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ true false true = some .nein ∧
    gemeinschaftsgrabZulaessig ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ true false true = some .ja ∧
    gemeinschaftsgrabZulaessig ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ false false true = some .nein ∧
    gemeinschaftsgrabZulaessig ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ true true true = some .nein ∧
    gemeinschaftsgrabZulaessig ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ true false false = some .offen ∧
    gemeinschaftsgrabZulaessig ⟨2026, 9, 2⟩ ⟨2019, 1, 1⟩ true false true = some .offen := by decide +kernel

/-- § 26 Abs 5: Die Mitteilung zum Erlöschen am 1. März 2027 bis zum 1. September 2026 ist rechtzeitig, am Tag danach nicht. -/
example : mitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    mitteilungRechtzeitig ⟨2026, 9, 3⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    mitteilungRechtzeitig ⟨2026, 9, 2⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    mitteilungRechtzeitig ⟨2019, 8, 1⟩ ⟨2019, 9, 1⟩ = some .offen ∧
    mitteilungRechtzeitig ⟨2019, 7, 31⟩ ⟨2027, 3, 1⟩ = none := by decide +kernel

/-- § 24 Abs 1: Friedhof letzte Prüfung am 1. März 2021; bis 1. März 2026 rechtzeitig, später im Jahr 2026 offen, 2027 nicht
mehr. Aschen-Sonderanlage: zehn Jahre. -/
example :
    ueberpruefungRechtzeitig .friedhofUrnenstaetteOderErdSonderanlage ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    ueberpruefungRechtzeitig .friedhofUrnenstaetteOderErdSonderanlage ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    ueberpruefungRechtzeitig .friedhofUrnenstaetteOderErdSonderanlage ⟨2021, 3, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ueberpruefungRechtzeitig .ascheSonderanlage ⟨2021, 3, 1⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ueberpruefungRechtzeitig .ascheSonderanlage ⟨2014, 7, 31⟩ ⟨2020, 3, 2⟩ = some .offen ∧
    ueberpruefungRechtzeitig .ascheSonderanlage ⟨2014, 8, 1⟩ ⟨2020, 3, 2⟩ = some .ja ∧
    ueberpruefungRechtzeitig .friedhofUrnenstaetteOderErdSonderanlage ⟨2020, 2, 29⟩ ⟨2025, 2, 28⟩ = some .ja ∧
    ueberpruefungRechtzeitig .friedhofUrnenstaetteOderErdSonderanlage ⟨2020, 2, 29⟩ ⟨2025, 3, 1⟩ = some .offen ∧
    ueberpruefungRechtzeitig .ascheSonderanlage ⟨2021, 3, 1⟩ ⟨2020, 1, 1⟩ = some .offen := by decide +kernel

/-- § 24 Abs 1a und 4: die Vorlaufzeiten an ihren Grenzen. -/
example : informationRechtzeitig .friedhofUrnenstaetteOderErdSonderanlage ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩ = some (.rechtzeitig .ja) ∧
    informationRechtzeitig .friedhofUrnenstaetteOderErdSonderanlage ⟨2026, 3, 4⟩ ⟨2026, 4, 14⟩ = some (.rechtzeitig .nein) ∧
    informationRechtzeitig .ascheSonderanlage ⟨2026, 4, 13⟩ ⟨2026, 4, 14⟩ = some .keinePflicht ∧
    wechselAnzeigeRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some .ja ∧
    wechselAnzeigeRechtzeitig false ⟨2026, 9, 1⟩ ⟨2026, 9, 2⟩ = some .nein ∧
    wechselAnzeigeRechtzeitig true ⟨2026, 8, 2⟩ ⟨2026, 9, 2⟩ = some .ja ∧
    wechselAnzeigeRechtzeitig true ⟨2026, 8, 4⟩ ⟨2026, 9, 2⟩ = some .nein := by decide +kernel

/-- § 20 Abs 6: Eine Sonderanlage darf immer aufgelassen werden. -/
theorem sonderanlage_nie_versagen (d : Datum) (g : Bool) (e a : Wertung) (h : Datum.le inKraft2019 d = true) :
    verweigern d true g e a = some .darfNicht := by
  simp [verweigern, ab, h]

/-- Friedhof eines privaten Trägers: verweigern nur bei Erforderlichkeit ohne anderweitige Deckung; Gemeindefriedhof nicht
geregelt. -/
example : verweigern ⟨2026, 12, 25⟩ false false .ja .nein = some .moeglich ∧
    verweigern ⟨2026, 12, 25⟩ false false .ja .ja = some .darfNicht ∧
    verweigern ⟨2026, 12, 25⟩ false false .nein .nein = some .darfNicht ∧
    verweigern ⟨2026, 12, 25⟩ false false .offen .nein = some .offen ∧
    verweigern ⟨2026, 12, 25⟩ false true .ja .nein = some .nichtGeregelt := by decide

/-- § 20 Abs 6 Satz 2: zwei Jahre sind die Grenze. -/
example : weiterbetriebImRahmen ⟨2026, 12, 25⟩ 24 = some true ∧
    weiterbetriebImRahmen ⟨2026, 12, 25⟩ 25 = some false := by decide

/-- § 26a Abs 5 und § 8 Abs 3: 30 und 20 Jahre (Auflassung 4. Jänner 2027, das Ende 2057 ist ein Donnerstag). -/
example : verwahrungEndet ⟨2057, 1, 4⟩ ⟨2027, 1, 4⟩ false = some .nein ∧
    verwahrungEndet ⟨2057, 1, 5⟩ ⟨2027, 1, 4⟩ false = some .ja ∧
    verwahrungEndet ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ true = some .ja ∧
    verwahrungEndet ⟨2026, 3, 2⟩ ⟨2018, 11, 30⟩ false = some .offen ∧
    verwahrungEndet ⟨2026, 3, 2⟩ ⟨2018, 12, 1⟩ false = some .nein ∧
    scheinAufbewahrungEndet ⟨2046, 3, 1⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    scheinAufbewahrungEndet ⟨2046, 3, 2⟩ ⟨2026, 3, 1⟩ = some .ja := by decide +kernel

/-- § 27a Abs 1: ein Jahr ab Zustellung (1. März 2026 bis 1. März 2027, Montag). -/
example : entschaedigungsantragRechtzeitig ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    entschaedigungsantragRechtzeitig ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    entschaedigungsantragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = some .nein := by decide +kernel

/-- § 2 1. COVID-19-JuBG: vor, in und nach dem Zeitraum. -/
example : entschaedigungsantragRechtzeitig ⟨2019, 3, 1⟩ ⟨2020, 3, 1⟩ = some .ja ∧
    entschaedigungsantragRechtzeitig ⟨2019, 3, 1⟩ ⟨2020, 3, 2⟩ = some .offen ∧
    entschaedigungsantragRechtzeitig ⟨2019, 3, 1⟩ ⟨2020, 3, 3⟩ = some .nein ∧
    entschaedigungsantragRechtzeitig ⟨2019, 4, 1⟩ ⟨2020, 5, 11⟩ = some .ja ∧
    entschaedigungsantragRechtzeitig ⟨2019, 4, 1⟩ ⟨2020, 5, 12⟩ = some .nein ∧
    entschaedigungsantragRechtzeitig ⟨2020, 5, 4⟩ ⟨2021, 5, 4⟩ = some .ja ∧
    entschaedigungsantragRechtzeitig ⟨2020, 5, 4⟩ ⟨2021, 5, 5⟩ = some .nein := by decide +kernel

end AustrianLawLean.KtnBStG.Grab
