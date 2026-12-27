import AustrianLawLean.FSG.Gutachten
import AustrianLawLean.FSG.Stichtag

/-!
# Gesundheitliche Eignung: Ausspruch, Weiterfahren nach Fristablauf, Beobachtungsfahrt (§§ 8, 9 FSG)

Die befristete Lenkberechtigung läuft ab, die neue ist noch nicht da: Darf man weiterfahren? Dazu die Ergänzungen zum ärztlichen Gutachten, die `FSG/Gutachten` noch nicht rechnet.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 8 (`NOR40277336`) FSG (in Kraft seit 24. April 2026), § 9 (`NOR40129849`) FSG, Gesetzesnummer `10012723`. Gelesen sind diese Fassungen; für frühere Zeiten sagt das Modell nichts. Die
militärärztliche Feststellung (in Kraft seit 19. Jänner 2013) und die Gebührenbefreiung des Abs 2a (seit 1. August 2022) antworten davor `offen`.

§ 8 Abs 1 Satz 3 FSG: „Die militärärztliche Feststellung der gesundheitlichen Eignung zum Lenken eines Kraftfahrzeuges einer oder mehrerer Gruppe(n) gilt für die Dauer von 18 Monaten ab ihrer
Ausstellung auch als solches ärztliches Gutachten.“

§ 8 Abs 2 Satz 2 FSG: „Wenn im Rahmen der amtsärztlichen Untersuchung eine sichere Entscheidung im Hinblick auf die gesundheitliche Eignung nicht getroffen werden kann, so ist erforderlichenfalls eine
Beobachtungsfahrt anzuordnen.“

§ 9 Abs 2 FSG: „Wenn das ärztliche Gutachten eine Beobachtung des zu Begutachtenden beim Handhaben von Betätigungsvorrichtungen eines bestimmten, für den Ausgleich einer Körperbehinderung
umgebauten Kraftfahrzeuges erfordert, ist vor Erstellung des ärztlichen Gutachtens eine Beobachtungsfahrt anzuordnen; die erforderlichen entsprechenden technischen Umbauten sind bei der Erteilung der
Lenkberechtigung vorzuschreiben.“

§ 8 Abs 2a FSG: „Personen, die aufgrund einer gesundheitlichen Beeinträchtigung eine befristete Lenkberechtigung erhalten und zu deren Verlängerung ein ärztliches Gutachten erbringen müssen, sind
hinsichtlich der zur Erlangung des ärztlichen Gutachtens erforderlichen Schriften und der Ausstellung des neuen Führerscheines im Zuge dieser Verlängerung von Stempelgebühren und Verwaltungsabgaben
befreit. Für die Ausstellung des Führerscheines ist jedoch ein Kostenersatz zu leisten […].“

§ 8 Abs 3 Z 2 FSG (Schluss): „dies gilt auch für Personen, deren Eignung nur für eine bestimmte Zeit angenommen werden kann und bei denen amtsärztliche Nachuntersuchungen erforderlich sind“

§ 8 Abs 5 FSG: „Eine Person, deren Lenkberechtigung durch den Ablauf einer Befristung erloschen ist und die den Antrag auf Verlängerung der Lenkberechtigung vor Ablauf der Befristung gestellt hat, ist
berechtigt, für längstens drei weitere Monate nach Ablauf der Befristung im Bundesgebiet Kraftfahrzeuge der entsprechenden Klasse zu lenken, wenn die rechtzeitige Verlängerung der Lenkberechtigung
ohne Verschulden der betreffenden Person nicht möglich war. Über die rechtzeitige Einbringung des Antrages ist von der Behörde eine Bestätigung auszustellen, die der Lenker gemäß § 14 Abs. 1 mit sich
zu führen hat. Auf die im ersten Satz genannte Berechtigung sind die Bestimmungen gemäß §§ 24 ff über die Entziehung der Lenkberechtigung sinngemäß anzuwenden. Die Berechtigung erlischt jedenfalls
mit Erlassung eines abweisenden Bescheides über den Antrag auf Verlängerung der Lenkberechtigung.“

§ 9 Abs 4 FSG: „Während der Beobachtungsfahrt muß, wenn möglich, neben dem zu beobachtenden Lenker ein Besitzer eines Fahrlehrer- oder Fahrschullehrerausweises gemäß § 114 Abs. 1 KFG 1967, ein im
§ 120 Abs. 1 KFG 1967 angeführter Ausbildner, ein Besitzer einer im § 122 Abs. 1 KFG 1967 angeführten Bewilligung zur Durchführung von Übungsfahrten oder ein von der Behörde bestellter technischer
Sachverständiger sitzen, der gegebenenfalls durch entsprechendes Eingreifen einem Unfall vorbeugen können muß. Ist die Beobachtungsfahrt auch zur Beurteilung technischer Fragen erforderlich, so hat
der im Abs. 1 angeführte technische Sachverständige daran teilzunehmen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssätze zur Norm „FSG 1997 §8 Abs5“ (9 Treffer am 27. Dezember 2026, gelesen, was hier zitiert ist). Zur Entscheidung 2001/11/0165 siehe `FSG/Gutachten`.

* **VwGH 2008/11/0068** (20. Mai 2008, `ECLI:AT:VWGH:2008:2008110068.X02`): Auf eine abgelaufene Lenkberechtigung aus einem Staat außerhalb des EWR, die umgeschrieben werden soll, ist Abs 5 nicht, auch nicht
  sinngemäß, anzuwenden. Das Modell verlangt eine erloschene österreichische Befristung.
* **VwGH 2004/11/0203** (16. November 2004, `ECLI:AT:VWGH:2004:2004110203.X02`): Der rechtzeitige Verlängerungsantrag zählt für das Weiterfahren; über die Voraussetzungen, auch die Gesundheit, ist
  zum Zeitpunkt der Entscheidung zu befinden.
* **LVwG Oberösterreich LVwG-653228/3/JP** (26. August 2024, `ECLI:AT:LVWGOB:2024:LVwG.653228.3.JP`): War die befristete Lenkberechtigung zum Entscheidungszeitpunkt des Gerichts schon erloschen, darf über ihre
  Entziehung nicht mehr abgesprochen werden; der Entziehungsbescheid wurde aufgehoben. Die Bestätigung nach § 8 Abs 5 war bis 21. Juli 2024 gültig, die Befristung endete am 21. Juni 2024. Die Entscheidung erörtert Abs 5 Satz 3 nicht.

## Spannungen

### Weiterfahren nach Ablauf: Gilt das auch für die gesetzliche Fünfjahresfrist der Klassen C und D?
**Art:** Höchstgericht

**Wortlaut:** § 8 Abs 5 FSG: „durch den Ablauf einer Befristung erloschen“ (`NOR40277336`); die Klassen C(C1), CE(C1E), D(D1) und DE(D1E) darf man nach § 17a Abs 2 FSG nur für fünf Jahre erteilen.

**Rechtsprechung:** VwGH 2008/11/0068, 20. Mai 2008 (`ECLI:AT:VWGH:2008:2008110068.X00`), zu einer ausländischen Lenkberechtigung: »In dieser Bestimmung sind die Voraussetzungen geregelt, unter denen Personen,
deren Lenkberechtigung durch den Ablauf einer aus gesundheitlichen Gründen verfügten Befristung erloschen ist, noch für eine bestimmte Zeit berechtigt sind, Kraftfahrzeuge weiter zu lenken.«

**Modell:** `FSG.Gesundheit8.weiterfahrRecht` folgt dem Wortlaut und unterscheidet den Grund der Befristung nicht. Ob der Satz auch die gesetzliche Befristung der Klassen C und D meint, ist nicht entschieden.

### Entziehung nach Ablauf der Befristung: Die Entscheidungen nennen Abs 5 Satz 3 nicht
**Art:** Gerichte

**Wortlaut:** § 8 Abs 5 Satz 3 FSG: „Auf die im ersten Satz genannte Berechtigung sind die Bestimmungen gemäß §§ 24 ff über die Entziehung der Lenkberechtigung sinngemäß anzuwenden.“ (`NOR40277336`)

**Rechtsprechung:** LVwG Oberösterreich LVwG-653228/3/JP, 26. August 2024 (`ECLI:AT:LVWGOB:2024:LVwG.653228.3.JP`): Nach dem Ablauf wird über die Entziehung nicht mehr abgesprochen. VwGH 2001/11/0284, 28. Mai 2002
(`ECLI:AT:VWGH:2002:2001110284.X00`), zur damaligen Fassung ohne diesen Satz: »Am Erlöschen der Lenkberechtigung durch Zeitablauf hat auch die rechtzeitige Einbringung eines Verlängerungsantrages gemäß § 8 Abs. 5 FSG nichts geändert.« VwGH Ra 2018/11/0018, 8. Juli 2020
(`ECLI:AT:VWGH:2020:RA2018110018.L00`): Verbietet der Entziehungsbescheid auch die Neuerteilung, »besteht nach wie vor ein rechtliches Interesse der Revisionswerberin an einer meritorischen Entscheidung über den Entziehungsbescheid«.

**Modell:** `FSG.Gesundheit8.weiterfahrRecht` nimmt „nicht entzogen“ als Eingabe (`fsg_weiterfahren_grenzen`); ob nach dem Ablauf noch entzogen werden kann, rechnet es nicht.

## Befunde

**Befund:** Ein Gutachten, das die Beobachtung am umgebauten Fahrzeug verlangt, führt zur Beobachtungsfahrt, auch wenn die Eignung sonst schon sicher beurteilt ist (`fsg_gebuehren_und_auflagen`).

**Befund:** Wer nur für eine bestimmte Zeit geeignet ist, ist nur dann „bedingt geeignet“, wenn dazu amtsärztliche Nachuntersuchungen erforderlich sind (`fsg_ausspruch_befristet`).

## Annahmen

* Ein abweisender Bescheid, der am Tag der Fahrt erlassen wird, lässt offen, ob die Fahrt davor lag.
* Die Bestätigung dient dem Nachweis; fehlt sie, ist das Mitführen verletzt, die Berechtigung aber nach dem Wortlaut nicht.

## Nicht modelliert

* @nicht-modelliert 10012723/p8/abs1/satz1: Die Vorlage des Gutachtens vor der Erteilung rechnet `FSG/Gutachten` (`tragtErteilung`).
* @nicht-modelliert 10012723/p8/abs1/satz2: Alter von höchstens 18 Monaten und Ersteller rechnet `FSG/Gutachten` (`gutachtenAktuell`, `gutachterNoetig`).
* @nicht-modelliert 10012723/p8/abs2/satz1: Den Amtsarzt rechnet `FSG/Gutachten` (`gutachterNoetig`).
* @nicht-modelliert 10012723/p8/abs2a/satz3: Verordnungsermächtigung zur Höhe des Kostenersatzes.
* @nicht-modelliert 10012723/p8/abs3/satz1: Die vier Aussprüche sind der Typ `FSG.Gutachten.Ausspruch`.
* @nicht-modelliert 10012723/p8/abs3a/satz1: Die Dauer ab Ausfertigung rechnet `FSG/Gutachten` (`befristungsEnde`).
* @nicht-modelliert 10012723/p8/abs3a/satz2: Wahl der Behörde im Bundesgebiet für den Verlängerungsantrag, ohne Bedingung.
* @nicht-modelliert 10012723/p8/abs6/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p8/abs6/z1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p8/abs6/z2: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p8/abs6/z3: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p8/abs6/z4: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p8/abs6/z5: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p8/abs6/s1: Einvernehmensregel für die Verordnung.
* @nicht-modelliert 10012723/p9/abs1: Ob das Gutachten eine technische Beurteilung voraussetzt, ist selbst die Bedingung; die Folge ist das Sachverständigengutachten.
* § 9 Abs 2 zweiter Halbsatz: Die technischen Umbauten schreibt die Behörde bei der Erteilung vor.
* @nicht-modelliert 10012723/p9/abs3/satz1: Das Fahrzeug der Beobachtungsfahrt rechnet `FSG/Gutachten` (`beobachtungsfahrzeugErlaubt`).
* @nicht-modelliert 10012723/p9/abs5/satz1: Nachtrag von Kennzeichen und Fahrgestellnummer im Gutachten und Vermerk im Führerschein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9 FSG (militärärztliche Feststellung, Ausspruch, Gebühren, Auflagen, Weiterfahren, Beobachtungsfahrt) | `fsg_weiterfahren_grenzen`, `fsg_ausspruch_befristet`, `fsg_beifahrer_faelle`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Gesundheit8

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Gutachten (Ausspruch ausspruchVon)
open AustrianLawLean.FSGGV.Eignung (Teil)

/-- § 8 Abs 1 Satz 3: Gilt die militärärztliche Feststellung am `tag` noch als ärztliches Gutachten? 18 Monate ab der Ausstellung, gerechnet wie beim Gutachten; vor dem 19. Jänner 2013 `offen`.

* @key 10012723/p8/abs1/satz3 -/
def militaerfeststellungGilt (ausstellung tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2013, 1, 19⟩ tag (ofBool (FSG.Gutachten.gutachtenAktuell ausstellung tag))

/-- § 8 Abs 2 Satz 2 und § 9 Abs 2: Ist eine Beobachtungsfahrt anzuordnen? Wenn keine sichere Entscheidung möglich und die Fahrt erforderlich ist, oder wenn das ärztliche Gutachten die Beobachtung am
    umgebauten Kraftfahrzeug erfordert (`umbauBeobachtung`).

* @key 10012723/p8/abs2/satz2
* @key 10012723/p9/abs2 -/
def beobachtungsfahrtAnzuordnen (sichereEntscheidung erforderlich umbauBeobachtung : Wertung) : Wertung :=
  oder (und (nicht sichereEntscheidung) erforderlich) umbauBeobachtung

/-- § 8 Abs 2a: Trifft die Befreiung zu? Bei der Verlängerung einer wegen der Gesundheit befristeten Lenkberechtigung, zu der ein Gutachten nötig ist. Befreit sind nur die Schriften für das Gutachten
    und die Ausstellung des neuen Führerscheins, nicht andere Gebühren. -/
def gebuehrenfrei (befristetWegenGesundheit gutachtenZurVerlaengerung : Bool) : Bool := befristetWegenGesundheit && gutachtenZurVerlaengerung

/-- § 8 Abs 2a Satz 1: Fallen für die Schriften zum Gutachten und die Ausstellung des neuen Führerscheins Stempelgebühren an? In den befreiten Fällen nicht; sonst sagt der Absatz nichts, ebenso vor dem
    1. August 2022 (`verlaengerung`: Tag der Verlängerung).

* @key 10012723/p8/abs2a/satz1 -/
def stempelgebuehrPflicht (befristetWegenGesundheit gutachtenZurVerlaengerung : Bool) (verlaengerung : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2022, 8, 1⟩ verlaengerung (if gebuehrenfrei befristetWegenGesundheit gutachtenZurVerlaengerung then .nein else .offen)

/-- § 8 Abs 2a Satz 2: Der Kostenersatz für den neuen Führerschein bleibt auch in den befreiten Fällen zu leisten.

* @key 10012723/p8/abs2a/satz2 -/
def kostenersatzPflicht (befristetWegenGesundheit gutachtenZurVerlaengerung : Bool) (verlaengerung : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2022, 8, 1⟩ verlaengerung (if gebuehrenfrei befristetWegenGesundheit gutachtenZurVerlaengerung then .ja else .offen)

/-- § 8 Abs 3 Z 2 letzter Halbsatz: Wer nur für eine bestimmte Zeit geeignet ist und amtsärztlich nachuntersucht werden muss (`nachuntersuchung`), ist „bedingt“ und nicht „geeignet“; ist die
    Nachuntersuchung nicht festgestellt, bleibt es offen. -/
def teilBeiBefristeterAnnahme (t : Teil) (nurFuerBestimmteZeit : Bool) (nachuntersuchung : Wertung) : Teil :=
  if t == .erfuellt && nurFuerBestimmteZeit then
    match nachuntersuchung with
    | .ja => .unterBedingungen
    | .nein => t
    | .offen => .offen
  else t

/-- § 8 Abs 3 Satz 2 Z 1 bis 4: der Ausspruch.

* @key 10012723/p8/abs3/satz2
* @key 10012723/p8/abs3/z1
* @key 10012723/p8/abs3/z2
* @key 10012723/p8/abs3/z3
* @key 10012723/p8/abs3/z4 -/
def ausspruch8 (t : Teil) (nurFuerBestimmteZeit : Bool) (nachuntersuchung : Wertung) (nurBestimmtesFahrzeug : Bool) : Option Ausspruch :=
  ausspruchVon (teilBeiBefristeterAnnahme t nurFuerBestimmteZeit nachuntersuchung) nurBestimmtesFahrzeug

/-- § 8 Abs 4: Werden beim Lenken die vorgeschriebenen Auflagen verletzt?

* @key 10012723/p8/abs4 -/
def auflageVerletzt (lenkt auflageVorgeschrieben befolgt : Bool) : Bool := lenkt && auflageVorgeschrieben && !befolgt

/-- § 8 Abs 5 Satz 4: Hat ein abweisender Bescheid (Tag seiner Erlassung) die Berechtigung beendet? Am Tag der Erlassung selbst ist offen, ob die Fahrt davor lag.

* @key 10012723/p8/abs5/satz4 -/
def besteht (abweisung : Option Datum) (tag : Datum) : Wertung :=
  match abweisung with
  | none => .ja
  | some b => if Datum.lt b tag then .nein else if b == tag then .offen else .ja

/-- § 8 Abs 5 Satz 1, 3 und 4: Besteht nach dem Ablauf der Befristung die Berechtigung weiterzufahren? Antrag vor Ablauf, kein Verschulden, höchstens drei Monate, nur im Bundesgebiet und nur für die
    entsprechende Klasse, keine Entziehung, kein abweisender Bescheid. Vor Ablauf der Befristung sagt die Regel `nein`: Dann gilt noch die Lenkberechtigung selbst.

* @key 10012723/p8/abs5/satz1
* @key 10012723/p8/abs5/satz3 -/
def weiterfahrRecht (ende antrag tag : Datum) (ohneVerschulden : Wertung) (imBundesgebiet entsprechendeKlasse entzogen : Bool)
    (abweisung : Option Datum) : Wertung :=
  und (ofBool (imBundesgebiet && entsprechendeKlasse && !entzogen))
    (und (besteht abweisung tag) (FSG.Gutachten.weiterlenken ende antrag tag ohneVerschulden false))

/-- § 8 Abs 5 Satz 2: Ist die Bestätigung über die Einbringung auszustellen? Ja, wenn der Antrag rechtzeitig, also spätestens am letzten Tag der Befristung, gestellt wurde.

* @key 10012723/p8/abs5/satz2 -/
def bestaetigungAuszustellen (ende antrag : Datum) : Bool := Datum.le antrag ende

/-- § 9 Abs 3 Satz 2: Muss der Begutachtete das Ausgleichfahrzeug bereitstellen?

* @key 10012723/p9/abs3/satz2 -/
def ausgleichfahrzeugBereitzustellen (a : Ausspruch) : Bool := a == .beschraenktGeeignet

/-- Wer bei der Beobachtungsfahrt daneben sitzt. -/
inductive Beifahrer where
  | fahrlehrer
  | ausbildner120
  | bewilligungUebungsfahrten
  | technischerSachverstaendiger
  | sonstige
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 1: Ist die Begleitung erfüllt? Ist sie nicht möglich, ja; sonst eine der genannten Personen, die eingreifen kann.

* @key 10012723/p9/abs4/satz1 -/
def begleitungErfuellt (moeglich : Wertung) (beifahrer : Option Beifahrer) (kannEingreifen : Wertung) : Wertung :=
  oder (nicht moeglich) (und (ofBool (beifahrer.any (fun b => b != .sonstige))) kannEingreifen)

/-- § 9 Abs 4 Satz 2: Bei technischen Fragen hat der technische Sachverständige teilzunehmen.

* @key 10012723/p9/abs4/satz2 -/
def sachverstaendigerTeilnahmeErfuellt (technischeFragen nimmtTeil : Bool) : Bool := !technischeFragen || nimmtTeil

/-- § 9 Abs 5 Satz 2: Sind die Angaben im Führerschein beim Fahrzeugwechsel zu berichtigen? Wenn der Sachverständige die gleichen Umbauten bestätigt.

* @key 10012723/p9/abs5/satz2 -/
def angabenZuBerichtigen (fahrzeugwechsel : Bool) (sachverstaendigerBestaetigt : Wertung) : Wertung :=
  und (ofBool fahrzeugwechsel) sachverstaendigerBestaetigt

/-- Befristung bis 12. 7.: am 13. 7. und am 12. 10. ja, am 13. 10. nein; im Ausland, bei anderer Klasse, bei Entziehung oder nach dem abweisenden Bescheid nein. -/
theorem fsg_weiterfahren_grenzen :
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 12⟩ ⟨2026, 7, 13⟩ .ja true true false none = .ja ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 12⟩ ⟨2026, 10, 12⟩ .ja true true false none = .ja ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 12⟩ ⟨2026, 10, 13⟩ .ja true true false none = .nein ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 13⟩ ⟨2026, 7, 14⟩ .ja true true false none = .nein ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ .offen true true false none = .offen ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ .ja false true false none = .nein ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ .ja true false false none = .nein ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ .ja true true true none = .nein ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 2⟩ .ja true true false (some ⟨2026, 8, 1⟩) = .nein ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ .ja true true false (some ⟨2026, 8, 1⟩) = .offen ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 7, 31⟩ .ja true true false (some ⟨2026, 8, 1⟩) = .ja ∧
    weiterfahrRecht ⟨2026, 7, 12⟩ ⟨2026, 7, 1⟩ ⟨2026, 7, 12⟩ .ja true true false none = .nein := by
  decide

/-- Militärärztliche Feststellung: am Tag nach 18 Monaten nicht mehr. -/
theorem fsg_militaer_18_monate :
    militaerfeststellungGilt ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧ militaerfeststellungGilt ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧
    militaerfeststellungGilt ⟨2012, 1, 1⟩ ⟨2013, 1, 18⟩ = .offen ∧ militaerfeststellungGilt ⟨2012, 1, 1⟩ ⟨2013, 1, 19⟩ = .ja := by
  decide

/-- Nur befristet geeignet heißt „bedingt geeignet“; „nicht geeignet“ und offen bleiben. -/
theorem fsg_ausspruch_befristet :
    ausspruch8 .erfuellt true .ja false = some .bedingtGeeignet ∧ ausspruch8 .erfuellt true .nein false = some .geeignet ∧
    ausspruch8 .erfuellt true .offen false = none ∧ ausspruch8 .erfuellt false .ja false = some .geeignet ∧
    ausspruch8 .unterBedingungen false .nein true = some .beschraenktGeeignet ∧ ausspruch8 .nichtErfuellt true .ja false = some .nichtGeeignet ∧
    ausspruch8 .offen true .ja false = none := by
  decide

/-- Gebühren, Auflagen, Bestätigung. -/
theorem fsg_gebuehren_und_auflagen :
    stempelgebuehrPflicht true true ⟨2026, 1, 1⟩ = .nein ∧ kostenersatzPflicht true true ⟨2026, 1, 1⟩ = .ja ∧ stempelgebuehrPflicht false true ⟨2026, 1, 1⟩ = .offen ∧
    stempelgebuehrPflicht true false ⟨2026, 1, 1⟩ = .offen ∧ kostenersatzPflicht true false ⟨2026, 1, 1⟩ = .offen ∧
    stempelgebuehrPflicht true true ⟨2022, 7, 31⟩ = .offen ∧ kostenersatzPflicht true true ⟨2022, 8, 1⟩ = .ja ∧ auflageVerletzt true true false = true ∧
    auflageVerletzt true true true = false ∧ auflageVerletzt false true false = false ∧ auflageVerletzt true false false = false ∧
    bestaetigungAuszustellen ⟨2026, 7, 12⟩ ⟨2026, 7, 12⟩ = true ∧ bestaetigungAuszustellen ⟨2026, 7, 12⟩ ⟨2026, 7, 13⟩ = false ∧
    beobachtungsfahrtAnzuordnen .nein .ja .nein = .ja ∧ beobachtungsfahrtAnzuordnen .ja .ja .nein = .nein ∧ beobachtungsfahrtAnzuordnen .nein .offen .nein = .offen ∧
    beobachtungsfahrtAnzuordnen .ja .nein .ja = .ja ∧ beobachtungsfahrtAnzuordnen .ja .ja .offen = .offen := by
  decide

/-- Beobachtungsfahrt: Begleitung, Sachverständiger, Ausgleichfahrzeug, Fahrzeugwechsel. -/
theorem fsg_beifahrer_faelle :
    begleitungErfuellt .ja (some .fahrlehrer) .ja = .ja ∧ begleitungErfuellt .ja (some .sonstige) .ja = .nein ∧
    begleitungErfuellt .ja (some .ausbildner120) .nein = .nein ∧ begleitungErfuellt .ja none .ja = .nein ∧ begleitungErfuellt .nein none .nein = .ja ∧
    sachverstaendigerTeilnahmeErfuellt true false = false ∧ sachverstaendigerTeilnahmeErfuellt true true = true ∧
    sachverstaendigerTeilnahmeErfuellt false false = true ∧ ausgleichfahrzeugBereitzustellen .beschraenktGeeignet = true ∧
    ausgleichfahrzeugBereitzustellen .bedingtGeeignet = false ∧ angabenZuBerichtigen true .ja = .ja ∧ angabenZuBerichtigen false .ja = .nein ∧
    angabenZuBerichtigen true .offen = .offen := by
  decide

/-- § 8 Abs 2a in der Fassung ab 1. August 2022: am ersten Tag befreit, am Tag davor offen. -/
theorem fsg_gebuehren_stichtag :
    stempelgebuehrPflicht true true ⟨2022, 8, 1⟩ = .nein ∧ stempelgebuehrPflicht true true ⟨2022, 7, 31⟩ = .offen ∧
    kostenersatzPflicht true true ⟨2022, 8, 1⟩ = .ja ∧ kostenersatzPflicht true true ⟨2022, 7, 31⟩ = .offen := by
  decide +kernel

end AustrianLawLean.FSG.Gesundheit8
