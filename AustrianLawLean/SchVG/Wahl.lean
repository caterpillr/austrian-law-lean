import AustrianLawLean.SchVG.Landesvertretung

/-!
# Schülervertretungengesetz: Wahl der Landesschülervertretung und ihre Sprecher (§§ 7 Abs 4, 8, 9 Abs 3 und 10 bis 20 SchVG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 25. Dezember 2026, CC BY 4.0. Schülervertretungengesetz – SchVG,
BGBl. Nr. 284/1990, Gesetzesnummer `10009722`. Dokumentnummern (NOR, RIS „gültig ab“):
§ 7 `NOR12122931` (ab 1. September 1990), § 8 `NOR12122932` (ab 1. September 1990), § 9 `NOR40197177` (ab 1. Jänner 2019),
§ 10 `NOR40197178` (ab 1. Jänner 2019), § 11 `NOR40197179` (ab 1. Jänner 2019), § 12 `NOR12122936`, § 13 `NOR12122937`,
§ 14 `NOR12122938`, § 15 `NOR12122939`, § 16 `NOR12122940` (alle ab 1. September 1990), § 17 `NOR40197180` (ab 1. Jänner 2019), § 18 `NOR40197181` (ab 1. Jänner 2019),
§ 19 `NOR12122943`, § 20 `NOR12122944` (ab 1. September 1990).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 8 Abs 2 SchVG:** „Wählbar sind für den betreffenden Schulartbereich 1. die Schulsprecher und deren Stellvertreter, 2. an
  ganzjährigen Berufsschulen die Schulsprecher und die Tagessprecher und 3. die Mitglieder, die einer Landes-, Bundes- oder
  Zentrallehranstaltenschülervertretung am Tag der Wahlausschreibung (§ 9 Abs. 1) angehören.“
* **§ 9 Abs 3 SchVG:** „Hierüber hat die Wahlkommission innerhalb von drei Tagen nach Beendigung des Auflagezeitraumes zu
  entscheiden.“
* **§ 13 Abs 2 SchVG:** „Der auf dem Stimmzettel an erster Stelle Gereihte erhält so viele Wahlpunkte, als Mitglieder und
  Ersatzmitglieder zu wählen sind. Der an zweiter und weiterer Stelle Gereihte erhält jeweils um einen Wahlpunkt weniger.“
* **§ 13 Abs 3 SchVG:** „Ist derselbe Name auf einem Stimmzettel mehrmals verzeichnet, so ist er bei der Zählung der Wahlpunkte nur
  an der Stelle mit der höchsten Zahl von Wahlpunkten zu berücksichtigen.“
* **§ 16 Abs 1 SchVG:** „Von den Wählbaren sind entsprechend der Zahl der zu wählenden Mitglieder und Ersatzmitglieder die mit der
  höheren Zahl an Wahlpunkten als Mitglieder und die mit der niedrigeren Zahl an Wahlpunkten als Ersatzmitglieder einer
  Landesschülervertretung gewählt.“
* **§ 18 Abs 1 SchVG:** „Die Wahl zu einer Landesschülervertretung kann von jedem Wahlberechtigten innerhalb von zwei Wochen ab der
  Kundmachung der Wahl durch den Bildungsdirektor bei der Bildungsdirektion angefochten werden. Die Anfechtung ist jedoch
  unzulässig, wenn sie sich auf Gründe stützt, die bereits durch Einwendungen gemäß § 9 Abs. 3 hätten geltend gemacht werden
  können oder erfolglos geltend gemacht worden sind.“
* **§ 18 Abs 3 SchVG:** „Auf Grund der Anfechtung ist die Wahl so weit für ungültig zu erklären, als Bestimmungen über das
  Wahlverfahren verletzt worden sind und durch diese Rechtswidrigkeit das Wahlergebnis beeinflußt werden konnte.“
* **§ 20 Abs 1 SchVG:** „In diesem Fall wird jenes Mitglied der Landesschülervertretung neuer Landesschulsprecher
  (Stellvertreter), das dem Schulartbereich des zurückgetretenen Landesschulsprechers (Stellvertreters) angehört und die höchste
  Zahl an Wahlpunkten aufweist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026: Norm „SchVG“ beim VfGH, VwGH und OGH (je kein Rechtssatz) und beim Bundesverwaltungsgericht
(drei Entscheidungstexte, gelesen); Suchworte ‚Landesschülervertretung Wahl Anfechtung‘ beim BVwG (dieselben drei). Volltext
‚Schülervertretungengesetz‘: VwGH 0, VfGH 0, Justiz 0, LVwG 0, BVwG 3 Treffer (dieselben drei).

* BVwG 2. 2. 2021, W224 2234587-1, ECLI:AT:BVWG:2021:W224.2234587.1.00: Prüfung nur im Rahmen der behaupteten Rechtswidrigkeiten
  (`anfechtung` rechnet nur die geltend gemachten Gründe); die Verfahrensverletzung muss das Ergebnis zumindest theoretisch
  beeinflussen können (`Ruege.einfluss`).
* BVwG 28. 1. 2015, W128 2012404-1, ECLI:AT:BVWG:2015:W128.2012404.1.00, und W128 2012478-1,
  ECLI:AT:BVWG:2015:W128.2012478.1.00: Einzelne Mitglieder haben im Anfechtungsverfahren nach § 18 keine Parteistellung; die
  Parteistellung modelliert dieses Modul nicht (es rechnet nur Befugnis, Frist und Gründe).

## Befunde

* **Ein Stimmzettel gibt jedem Namen höchstens einmal Punkte, und nur auf den ersten Zeilen (`punkte`,
  `punkte_ueberzaehlige_namen`):** Bei `n` zu Wählenden je Bereich (Mitglieder und Ersatzmitglieder zusammen) bekommt die erste Zeile
  `n` Punkte; Namen ab Zeile `n + 1` zählen nicht; ein zweimal geschriebener Name zählt nur mit dem höheren Wert.
* **Kein geltend gemachter Grund (`anfechtung`): `offen`.** § 18 Abs 1 und 3 sagen nicht, was bei einer Anfechtung ohne
  Gründe gilt; das BVwG prüft nur die behaupteten Rechtswidrigkeiten.
* **Mehr Gleichstand als Plätze entscheidet das Los, nie das Alter oder die Zeile (`status`):** Fest steht ein Mitglied nur, wenn alle
  mit mindestens gleich vielen Punkten zusammen in die Mitglieder passen; mehr als die zu vergebenden
  Mitgliedsplätze sind nie sicher gewählt (`sichere_mitglieder_le`).
* **Nachfolge bei Rücktritt: Der Wortlaut kann den Zurückgetretenen selbst bestimmen (`nachfolger_wortlaut_ist_ruecktretender`):**
  zum Beispiel beim Rücktritt des Landesschulsprechers mit den meisten Punkten; siehe Wortlautfragen.
* **Eine Rüge, die schon mit Einwendungen gegen das Wahlverzeichnis erhoben werden konnte, macht die Anfechtung nicht allein
  zulässig (`anfechtung_gemischt_offen`):** Sind alle Gründe ausgeschlossen, ist die Anfechtung unzulässig; sind nur manche
  ausgeschlossen, sagt der Text nicht, ob die ganze Anfechtung oder nur der ausgeschlossene Grund fällt. Ob die Wahl für ungültig
  zu erklären ist, kann trotzdem feststehen (`ungueltigZuErklaeren`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 20 Abs 1: Neuer Landesschulsprecher (Stellvertreter) wird das Mitglied des Bereichs mit der höchsten Zahl an Wahlpunkten. Das ist
  beim Rücktritt des Landesschulsprechers dieser selbst (er bleibt nach Abs 2 Mitglied) und beim Rücktritt des Stellvertreters der
  Landesschulsprecher. Das Modell führt die Lesart ‚ohne den Zurückgetretenen und ohne das höhere Amt‘ (`nachfolger`) und zeigt
  den Unterschied (`nachfolger_wortlaut_ist_ruecktretender`). Offen bleibt auch, was bei einem schon vakanten Amt und bei früher
  Zurückgetretenen gilt.
* § 8 Abs 2: Ob an ganzjährigen Berufsschulen auch die Stellvertreter der Schulsprecher (Z 1) wählbar sind oder Z 2 (Schulsprecher und
  Tagessprecher) an die Stelle von Z 1 tritt, sagt der Text nicht: `waehlbar` gibt dort `offen`.
* § 8 Abs 1: Die Bestätigung des Verhinderungsfalls gilt nach dem Satzbau für den Stellvertreter und den Tagessprecher; dass an
  ganzjährigen Berufsschulen der Tagessprecher anstelle des Stellvertreters wahlberechtigt ist, ist Lesart. Welcher von mehreren
  Stellvertretern wählt, sagt der Text nicht.
* Zwei Verweise scheinen ins Leere zu gehen: § 15 Abs 1 nennt „§ 8 Abs. 2 zweiter Satz“ für die Vertretung, die in § 8 Abs 1
  geregelt ist, und § 27 Abs 1 (`NOR40204220`) ersetzt „der Bildungsdirektion und der Stellvertreter“, wo die Fassung davor (`NOR40204219`)
  den Landesschulsprecher nennt
  (zu § 15 die Fassungsgeschichte, zu beiden die Kundmachungen nicht geprüft).

**Annahmen (Lesarten):** (1) „Zahl der zu wählenden Mitglieder und Ersatzmitglieder“ ist je Schulartbereich gleich der doppelten
Zahl der Mitglieder des Bereichs (§ 7 Abs 1: gleiche Anzahl Ersatzmitglieder). (2) Ein Name auf einem Stimmzettel für eine nicht
wählbare Person bringt keine Punkte, die übrigen Zeilen rücken nicht nach (§ 13 Abs 4). (3) Fristen (drei Tage, zwei Wochen) enden
nach § 32 Abs 2, § 33 Abs 2 AVG; ob das AVG hier gilt, ist nicht entschieden (beim Einspruch der Wahlkommission offen zwischen dem
rechnerischen Tag und dem nächsten Werktag). Die Tage sind Eingaben, der Tag des Einlangens ist
Eingabe; bei Aufgabe zur Post zählt der Aufgabetag (§ 33 Abs 3 AVG). Die Beispiele liegen in 2026 und 2027.

## Nicht modelliert

* Die Zusendung von Stimmzettel und Wahlkuvert (§ 12 Abs 1 und 2), die Gestaltung der Zeilen (§ 12 Abs 3 außer der Zahl und den
  Punkten), die Wählerversammlung und die Stimmabgabe selbst (§ 11 außer der Höchstfrist), die Zählung und Vermerke (§ 15), die
  Niederschrift, Bekanntgabe und Aktenaufbewahrung (§ 17 außer der Anfechtungsfrist, § 18 Abs 2 als Zuständigkeit).
* Die Bundesschülervertretung und die Zentrallehranstaltenschülervertretung: `SchVG.Bund`; Sitzungen und Beschlüsse: `SchVG.Sitzungen`.
* § 10 Abs 2 letzter Satz (Wahlzeugen ohne Stimmrecht) und Abs 3 (Berufung der Ersatzmitglieder in gleicher Weise).

@nicht-modelliert p7/abs4/satz2: Nachwahl und Ruhen der Funktion, nicht gerechnet
@nicht-modelliert p7/abs4/satz3: Nachrücken der Ersatzmitglieder in weiteren Fällen, nicht gerechnet
@nicht-modelliert p9/abs3/satz3: Berichtigung des Wahlverzeichnisses durch die Wahlkommission
@nicht-modelliert p9/abs3/satz4: Widerspruch gegen die Entscheidung der Wahlkommission
@nicht-modelliert p10/abs2/satz3: Wahlzeugen ohne Stimmrecht
@nicht-modelliert p10/abs3/satz2: Berufung der Ersatzmitglieder in gleicher Weise
@nicht-modelliert p11/abs2/satz1: Ort und Zeit der Stimmabgabe
@nicht-modelliert p11/abs2/satz2: Verordnung zur Stimmabgabe an Schulen
@nicht-modelliert p13/abs1/satz1: Gestaltung der Eintragung (Familien- und Vorname)
@nicht-modelliert p13/abs1/satz2: keine Trennung nach Mitgliedern und Ersatzmitgliedern
@nicht-modelliert p16/abs2/satz2: Los durch den Vorsitzenden bei Gleichstand der Ersatzmitglieder
@nicht-modelliert p19/abs1/satz1: Zahl und Zusammensetzung der Sprecher
@nicht-modelliert p10/abs1: Bildung der Wahlkommission ohne Zahl oder Frist
@nicht-modelliert p20/abs2: Zurückgetretene bleiben Mitglieder, Verweis auf § 7 Abs 3
@nicht-modelliert p11/abs1: Wählerversammlung, Räume und Verständigung ohne Zahl oder Frist
@nicht-modelliert p12: Zustellung und Gestaltung von Stimmzettel und Wahlkuvert
@nicht-modelliert p15/abs1: Vermerke im Wahlverzeichnis und Niederschrift
@nicht-modelliert p17: Niederschrift, Einsicht, Bekanntgabe
@nicht-modelliert p18/abs2: Zuständigkeit der Bildungsdirektion

## Geltungsbeginn

§§ 8, 13, 14, 16, 19 und 20 unverändert seit 1. September 1990. §§ 10, 11, 17 und 18 in der heutigen Fassung seit 1. Jänner 2019
(davor Landesschulrat statt Bildungsdirektion; die Frist des § 18 Abs 1 und die Höchstfrist des § 11 Abs 2 von einer Woche sind
in den früheren Fassungen gleich, § 18 Abs 2 hatte bis 31. Dezember 2013 einen Satz über ordentliche Rechtsmittel). § 9 Abs 3 in
der heutigen Fassung seit 1. Jänner 2014 (davor „ordentliches Rechtsmittel“ statt „Widerspruch“, die drei Tage gleich). Für Daten vor 2000 geben die Fristenfunktionen `offen`; die Beispiele liegen in 2026 und 2027.
-/
-- Modultabelle: §§ 7 Abs 4, 8 bis 20 SchVG (Wahl der Landesschülervertretung) | `punkte_ueberzaehlige_namen`, `sichere_mitglieder_le`, `anfechtung_gemischt_offen`

namespace AustrianLawLean.SchVG.Wahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Schulartbereiche und Rollen (§§ 6 Abs 1, 8 SchVG) -/

/-- Die drei Schulartbereiche des § 6 Abs 1 Z 1 bis 3. -/
inductive Bereich where
  | ahs
  | bmhs
  | berufsschule
  deriving DecidableEq, Repr

/-- Funktion einer Person an ihrer Schule. -/
inductive Rolle where
  | schulsprecher
  | stellvertreter
  | tagessprecherDesWahltags
  /-- Tagessprecher eines anderen Tages. -/
  | tagessprecher
  | keine
  deriving DecidableEq, Repr

/-- Wie der Verhinderungsfall des Schulsprechers bestätigt ist (§ 8 Abs 1 Sätze 2 und 3). -/
inductive Bestaetigung where
  /-- Vom Verhinderten schriftlich bestätigt und vom Schulleiter beglaubigt. -/
  | vomVerhindertenBeglaubigt
  /-- Vom Verhinderten schriftlich bestätigt, aber nicht beglaubigt. -/
  | vomVerhindertenOhneBeglaubigung
  /-- Der Verhinderte ist nicht imstande; der Schulleiter hat schriftlich bestätigt. -/
  | vomSchulleiterWeilNichtImstande
  | keine
  deriving DecidableEq, Repr

/-- Ob die Bestätigung nach § 8 Abs 1 genügt. -/
def bestaetigungGenuegt : Bestaetigung → Bool
  | .vomVerhindertenBeglaubigt => true
  | .vomSchulleiterWeilNichtImstande => true
  | .vomVerhindertenOhneBeglaubigung => false
  | .keine => false

/-- @key p8/abs1
    § 8 Abs 1: wer bei der Wahl abstimmen darf. Der verhinderte Schulsprecher bleibt Wahlberechtigter (§ 15 Abs 1, §§ 9 Abs 3,
    18), darf aber nicht selbst abstimmen; an seiner Stelle der Stellvertreter, an
    ganzjährigen Berufsschulen der Tagessprecher des Wahltages (**Lesart**: anstelle des Stellvertreters), wenn die Verhinderung
    bestätigt ist. `bereich = none` heißt: keine Schule der drei Bereiche. `ganzjaehrig` zählt nur im Bereich der Berufsschulen. -/
def darfAbstimmen (bereich : Option Bereich) (rolle : Rolle) (ganzjaehrig schulsprecherVerhindert : Bool)
    (bestaetigung : Bestaetigung) : Bool :=
  match bereich with
  | none => false
  | some b =>
    let vertreter : Rolle := if ganzjaehrig && b == .berufsschule then .tagessprecherDesWahltags else .stellvertreter
    match rolle with
    | .schulsprecher => !schulsprecherVerhindert
    | r => schulsprecherVerhindert && r == vertreter && bestaetigungGenuegt bestaetigung

/-- Außerhalb der drei Bereiche stimmt niemand ab; ein nicht verhinderter Schulsprecher darf es. -/
theorem darfAbstimmen_schulsprecher (b : Bereich) (g : Bool) (best : Bestaetigung) :
    darfAbstimmen (some b) .schulsprecher g false best = true ∧ darfAbstimmen none .schulsprecher g false best = false := by
  cases b <;> cases g <;> cases best <;> decide

/-- Der Stellvertreter ohne beglaubigte Bestätigung darf nicht abstimmen; an der ganzjährigen Berufsschule tritt der
    Tagessprecher an seine Stelle. -/
theorem darfAbstimmen_vertretung :
    darfAbstimmen (some .ahs) .stellvertreter false true .vomVerhindertenBeglaubigt = true ∧
      darfAbstimmen (some .ahs) .stellvertreter false true .vomSchulleiterWeilNichtImstande = true ∧
      darfAbstimmen (some .ahs) .stellvertreter false true .vomVerhindertenOhneBeglaubigung = false ∧
      darfAbstimmen (some .ahs) .stellvertreter false false .vomVerhindertenBeglaubigt = false ∧
      darfAbstimmen (some .berufsschule) .tagessprecherDesWahltags true true .vomVerhindertenBeglaubigt = true ∧
      darfAbstimmen (some .berufsschule) .stellvertreter true true .vomVerhindertenBeglaubigt = false ∧
      darfAbstimmen (some .berufsschule) .stellvertreter false true .vomVerhindertenBeglaubigt = true := by
  decide

/-- @key p8/abs2
    § 8 Abs 2 für den betreffenden Bereich: Schulsprecher, deren Stellvertreter (Z 1), an ganzjährigen Berufsschulen die
    Tagessprecher (Z 2) und Mitglieder einer Landes-, Bundes- oder Zentrallehranstaltenschülervertretung am Tag der
    Wahlausschreibung (Z 3). Z 2 gilt nur an ganzjährigen Berufsschulen; `ganzjaehrigeBerufsschule` zählt deshalb nur im
    Bereich `berufsschule`. `offen` für den Stellvertreter an einer ganzjährigen Berufsschule, weil Z 2 ihn nicht nennt.
    `bereich = none` (keine Schule der drei Bereiche): nur noch Z 3 (**Lesart**: „für den betreffenden Schulartbereich“). -/
def waehlbar (bereich : Option Bereich) (rolle : Rolle) (ganzjaehrigeBerufsschule mitgliedEinerVertretung : Bool) : Wertung :=
  if mitgliedEinerVertretung then .ja
  else if bereich = none then .nein
  else
    let gz := ganzjaehrigeBerufsschule && bereich == some .berufsschule
    match rolle with
    | .schulsprecher => .ja
    | .stellvertreter => if gz then .offen else .ja
    | .tagessprecherDesWahltags => if gz then .ja else .nein
    | .tagessprecher => if gz then .ja else .nein
    | .keine => .nein

/-- Ein Mitglied einer Schülervertretung ist immer wählbar, ein Schulsprecher auch. -/
theorem waehlbar_mitglied_oder_sprecher (b : Bereich) (r : Rolle) (g : Bool) :
    waehlbar (some b) r g true = .ja ∧ waehlbar (some b) .schulsprecher g false = .ja := by
  cases b <;> cases r <;> cases g <;> decide

/-- Grenzfälle: Stellvertreter an der ganzjährigen Berufsschule offen, sonst ja; ein Tagessprecher ohne ganzjährige
    Berufsschule nein. -/
theorem waehlbar_grenzen :
    waehlbar (some .berufsschule) .stellvertreter true false = .offen ∧ waehlbar (some .ahs) .stellvertreter false false = .ja ∧
      waehlbar (some .berufsschule) .tagessprecher true false = .ja ∧
      waehlbar (some .berufsschule) .tagessprecherDesWahltags false false = .nein ∧
      waehlbar (some .ahs) .keine false false = .nein ∧ waehlbar none .schulsprecher false false = .nein ∧
      waehlbar none .keine false true = .ja ∧ waehlbar (some .ahs) .tagessprecher true false = .nein ∧
      waehlbar (some .bmhs) .tagessprecher true false = .nein ∧ waehlbar (some .ahs) .stellvertreter true false = .ja := by
  decide

/-! ## Wahlkommission und Stimmabgabefrist (§§ 10, 11 Abs 2 SchVG) -/

/-- @key p10/abs2/satz1, p10/abs3/satz1
    § 10 Abs 2 Satz 1 und Abs 3 Satz 1: drei Mitglieder aus dem Kreis der Beamten der Bildungsdirektion, für jedes ein
    Ersatzmitglied. -/
def kommissionRichtigBesetzt (mitglieder ersatzmitglieder beamte beamteErsatz : Nat) : Bool :=
  mitglieder == 3 && ersatzmitglieder == 3 && beamte == mitglieder && beamteErsatz == ersatzmitglieder

/-- Grenzen: drei Mitglieder und drei Ersatzmitglieder; zwei oder vier nicht, und ein Mitglied, das kein Beamter ist, auch nicht. -/
theorem kommission_grenzen :
    kommissionRichtigBesetzt 3 3 3 3 = true ∧ kommissionRichtigBesetzt 2 2 2 2 = false ∧
      kommissionRichtigBesetzt 3 2 3 2 = false ∧ kommissionRichtigBesetzt 4 4 4 4 = false ∧
      kommissionRichtigBesetzt 3 3 2 3 = false ∧ kommissionRichtigBesetzt 3 3 3 2 = false := by
  decide

/-- @key p10/abs2/satz2
    § 10 Abs 2 Satz 2: Vorsitzender mit einfacher Stimmenmehrheit (hier: mehr als die Hälfte der abgegebenen Stimmen;
    **Lesart** von „einfach“). Die Kommission hat drei Mitglieder: mehr Stimmen als abgegeben oder mehr als drei abgegebene
    Stimmen sind unmöglich (`offen`). -/
def vorsitzGewaehlt (stimmen abgegeben : Nat) : Wertung :=
  if abgegeben < stimmen ∨ 3 < abgegeben then .offen else if abgegeben < 2 * stimmen then .ja else .nein

/-- Zwei von drei Stimmen genügen, eine nicht; unmögliche Zahlen sind `offen`. -/
theorem vorsitz_grenzen :
    vorsitzGewaehlt 2 3 = .ja ∧ vorsitzGewaehlt 1 3 = .nein ∧ vorsitzGewaehlt 4 3 = .offen ∧
      vorsitzGewaehlt 1 2 = .nein ∧ vorsitzGewaehlt 5 8 = .offen := by
  decide

/-- @key p11/abs2/satz3
    § 11 Abs 2: Lässt die Verordnung der Bildungsdirektion die Stimmabgabe an Schulen zu, darf die darin festgelegte Frist nicht
    länger als eine Woche sein. `tage` ist die Dauer in Kalendertagen. -/
def stimmabgabeFristZulaessig (tage : Nat) : Bool := decide (tage ≤ 7)

/-- Sieben Tage sind zulässig, acht nicht. -/
theorem stimmabgabe_grenze : stimmabgabeFristZulaessig 7 = true ∧ stimmabgabeFristZulaessig 8 = false := by
  decide

/-! ## Einwendungen gegen das Wahlverzeichnis (§ 9 Abs 3 SchVG) -/

/-- Die Tageszählung der Fristen beginnt am 1. Jänner 2000: Für frühere Tage gibt es kein Ergebnis (`offen`). -/
def unzaehlbar (stichtag : Datum) : Bool := Datum.lt stichtag ⟨2000, 1, 1⟩

/-- Eine vorwärts laufende Frist, deren Verschiebung der Text nicht regelt: offen zwischen dem rechnerischen letzten Tag und dem
    nächsten Tag, der nach § 33 Abs 2 AVG nicht frei ist (**Lesart**). -/
def fristOffen (rechnerisch : AustrianLawLean.AVG.Fristen.Tag) : Ende :=
  Ende.aus rechnerisch (Regel.avg33.verschiebe (argKalender .offen) true rechnerisch)

/-- @key p9/abs3/satz1
    § 9 Abs 3 Satz 1: Einwendungen können Wahlberechtigte und Wählbare während des Auflagezeitraumes erheben. `beginn` ist der
    erste, `ende` der letzte Tag der Auflage; endet sie an einem freien Tag, ist ein Einlangen bis zum nächsten Werktag `offen`
    (**Lesart**, `fristOffen`). Vor 2000 und bei einem Ende vor dem Beginn (unmöglich) `offen`. -/
def einwendungRechtzeitig (wahlberechtigtOderWaehlbar : Bool) (beginn ende einlangen : Datum) : Wertung :=
  if !wahlberechtigtOderWaehlbar then .nein
  else if unzaehlbar beginn || unzaehlbar ende || unzaehlbar einlangen then .offen
  else if Datum.lt ende beginn then .offen
  else if Datum.lt einlangen beginn then .nein
  else (fristOffen ende.toTag).rechtzeitig einlangen.toTag

/-- Am ersten und letzten Auflagetag rechtzeitig, davor nicht; endet die Auflage am Samstag, 5. Juni 2027, ist der Montag offen;
    ohne Wahlberechtigung oder Wählbarkeit nie. -/
theorem schvg_einwendung_grenzen :
    einwendungRechtzeitig true ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ ⟨2027, 5, 20⟩ = .ja ∧
      einwendungRechtzeitig true ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ ⟨2027, 6, 2⟩ = .ja ∧
      einwendungRechtzeitig true ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ ⟨2027, 6, 3⟩ = .nein ∧
      einwendungRechtzeitig true ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ ⟨2027, 5, 19⟩ = .nein ∧
      einwendungRechtzeitig true ⟨2027, 5, 20⟩ ⟨2027, 6, 5⟩ ⟨2027, 6, 7⟩ = .offen ∧
      einwendungRechtzeitig false ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ ⟨2027, 5, 25⟩ = .nein ∧
      einwendungRechtzeitig true ⟨2027, 6, 2⟩ ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = .offen := by
  decide +kernel

/-- @key p9/abs3/satz2
    § 9 Abs 3 Satz 2: Entscheidung der Wahlkommission innerhalb von drei Tagen nach Beendigung des Auflagezeitraumes. Vor dem
    Ende `nein`, am letzten Auflagetag selbst `offen` (noch nicht „nach Beendigung“). -/
def entscheidungRechtzeitig (auflageEnde entscheidung : Datum) : Wertung :=
  if unzaehlbar auflageEnde || unzaehlbar entscheidung then .offen
  else if Datum.lt entscheidung auflageEnde then .nein
  else if entscheidung = auflageEnde then .offen
  else (fristOffen (auflageEnde.toTag + 3)).rechtzeitig entscheidung.toTag

/-- Auflageende Mittwoch, 2. Juni 2027: Der dritte Tag ist Samstag, der 5. Juni: am 5. rechtzeitig, am Montag, 7. Juni, offen, am
    8. Juni zu spät. -/
theorem entscheidung_wochenende :
    entscheidungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 5⟩ = .ja ∧
      entscheidungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 7⟩ = .offen ∧
      entscheidungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 8⟩ = .nein ∧
      entscheidungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 1⟩ = .nein ∧
      entscheidungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 2⟩ = .offen := by
  decide +kernel

/-! ## Wahlpunkte (§§ 12, 13, 14 SchVG) -/

variable {α : Type} [DecidableEq α]

/-- @key p13/abs1/satz3, p13/abs2, p13/abs3, p13/abs4
    Punkte, die ein Stimmzettel mit den Namen `namen` (in der Reihenfolge der Zeilen) der Person `x` gibt: `zahl` ist die Zahl der
    zu wählenden Mitglieder und Ersatzmitglieder des Bereichs. Nur die ersten `zahl` Zeilen zählen (Abs 1), die erste gibt `zahl`
    Punkte, jede weitere einen weniger (Abs 2), ein mehrmals geschriebener Name zählt nur an der besten Zeile (Abs 3), Stimmen für
    nicht Wählbare sind ungültig (Abs 4, **Lesart**: die anderen Zeilen rücken nicht nach). -/
def punkte (zahl : Nat) (waehlbarP : α → Bool) (namen : List α) (x : α) : Nat :=
  if waehlbarP x then
    match (namen.take zahl).idxOf? x with
    | some i => zahl - i
    | none => 0
  else 0

/-- Kein Name bekommt auf einem Stimmzettel mehr Punkte, als Personen zu wählen sind. -/
theorem punkte_le_zahl (zahl : Nat) (w : α → Bool) (namen : List α) (x : α) : punkte zahl w namen x ≤ zahl := by
  unfold punkte
  split
  · split
    · exact Nat.sub_le _ _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- § 13 Abs 1 Satz 3: Namen ab der Zeile `zahl + 1` ändern nichts. -/
theorem punkte_ueberzaehlige_namen (zahl : Nat) (w : α → Bool) (namen mehr : List α) (x : α) (h : zahl ≤ namen.length) :
    punkte zahl w (namen ++ mehr) x = punkte zahl w namen x := by
  unfold punkte
  rw [List.take_append_of_le_length h]

/-- Wer nicht wählbar ist, bekommt keine Punkte. -/
theorem punkte_nicht_waehlbar (zahl : Nat) (w : α → Bool) (namen : List α) (x : α) (h : w x = false) :
    punkte zahl w namen x = 0 := by
  simp [punkte, h]

/-- Beispiel mit vier zu Wählenden (Namen als Nummern, 9 nicht wählbar): 1 steht zweimal da und zählt mit 4 Punkten; 2 steht in
    Zeile 2 und bekommt 3; die 5 in der fünften Zeile zählt nicht; 9 bekommt nichts, und die Zeile darunter rückt nicht nach. -/
theorem punkte_beispiel :
    punkte 4 (fun n => n != 9) [1, 2, 1, 3, 5] 1 = 4 ∧ punkte 4 (fun n => n != 9) [1, 2, 1, 3, 5] 2 = 3 ∧
      punkte 4 (fun n => n != 9) [1, 2, 1, 3, 5] 3 = 1 ∧ punkte 4 (fun n => n != 9) [1, 2, 1, 3, 5] 5 = 0 ∧
      punkte 4 (fun n => n != 9) [9, 2] 9 = 0 ∧ punkte 4 (fun n => n != 9) [9, 2] 2 = 3 := by
  decide

/-- @key p13/abs1/satz4
    § 13 Abs 1 Satz 4: Auch ein Stimmzettel mit weniger Namen zählt; ein einzelner wählbarer Name bekommt die volle Zahl. -/
theorem punkte_weniger_namen (zahl : Nat) (w : α → Bool) (x : α) (h : 0 < zahl) (hw : w x = true) :
    punkte zahl w [x] x = zahl := by
  obtain ⟨n, rfl⟩ : ∃ n, zahl = n + 1 := ⟨zahl - 1, by omega⟩
  simp [punkte, hw, List.idxOf?_cons]

/-- @key p15/abs2
    Summe der Punkte aus allen Stimmzetteln (§ 15 Abs 2). -/
def gesamtpunkte (zahl : Nat) (waehlbarP : α → Bool) (zettel : List (List α)) (x : α) : Nat :=
  (zettel.map fun z => punkte zahl waehlbarP z x).sum

/-- Jeder weitere Stimmzettel erhöht die Summe höchstens um `zahl` und senkt sie nie. -/
theorem gesamtpunkte_cons (zahl : Nat) (w : α → Bool) (z : List α) (zettel : List (List α)) (x : α) :
    gesamtpunkte zahl w zettel x ≤ gesamtpunkte zahl w (z :: zettel) x ∧
      gesamtpunkte zahl w (z :: zettel) x ≤ gesamtpunkte zahl w zettel x + zahl := by
  have h := punkte_le_zahl zahl w z x
  simp only [gesamtpunkte, List.map_cons, List.sum_cons]
  omega

/-- @key p14
    § 14: ungültig ist ein anderer als der zugestellte Stimmzettel; sonst zählt, ob trotz Beschädigung oder Bemerkungen
    eindeutig hervorgeht, wem der Wähler seine Stimme geben wollte (`willeEindeutig`, Wertung). -/
def stimmzettelGueltig (zugestellter : Bool) (willeEindeutig : Wertung) : Wertung :=
  if zugestellter then willeEindeutig else .nein

/-- Ein anderer Stimmzettel ist ungültig, gleich was darauf steht; beim zugestellten entscheidet die Wertung. -/
theorem stimmzettel_faelle :
    stimmzettelGueltig false .ja = .nein ∧ stimmzettelGueltig true .ja = .ja ∧ stimmzettelGueltig true .nein = .nein ∧
      stimmzettelGueltig true .offen = .offen := by
  decide

/-! ## Mitglieder, Ersatzmitglieder und Los (§§ 7 Abs 4, 16 SchVG) -/

/-- Ergebnis nach § 16 für eine wählbare Person. -/
inductive Status where
  | mitglied
  | ersatzmitglied
  | nichtGewaehlt
  /-- Gleichstand über eine Grenze hinweg: Das vom Vorsitzenden gezogene Los entscheidet. -/
  | losEntscheidet
  /-- Die Punktzahl der Person steht nicht in der Liste (unmögliche Eingabe). -/
  | nichtInListe
  deriving DecidableEq, Repr

/-- @key p16/abs1, p16/abs2/satz1
    § 16: `plaetze` ist die Zahl der Mitglieder des Bereichs (ebenso viele Ersatzmitglieder, § 7 Abs 1), `alle` sind die
    Wahlpunkte aller Wählbaren des Bereichs (auch 0 Punkte zählen; **Lesart**), `p` die der betrachteten Person (selbst in `alle` enthalten). `hoeher` zählt die mit mehr, `gleich`
    die mit ebenso vielen Punkten: Passt der ganze Block in die Mitglieder, ist sie Mitglied; liegt er ganz darunter in den
    Ersatzplätzen, Ersatzmitglied; ganz darunter, nicht gewählt; sonst entscheidet das Los. Steht `p` nicht in `alle`:
    `nichtInListe`. -/
def status (plaetze : Nat) (alle : List Nat) (p : Nat) : Status :=
  let hoeher := alle.countP (fun q => decide (p < q))
  let gleich := alle.countP (fun q => q == p)
  if !alle.contains p then .nichtInListe
  else if hoeher + gleich ≤ plaetze then .mitglied
  else if plaetze ≤ hoeher ∧ hoeher + gleich ≤ 2 * plaetze then .ersatzmitglied
  else if 2 * plaetze ≤ hoeher then .nichtGewaehlt
  else .losEntscheidet

/-- Vier Wählbare, ein Mitgliedsplatz (also zwei Plätze mit Ersatz): 30 Punkte Mitglied, 20 Ersatz, 10 und 5 nicht gewählt. -/
theorem schvg_status_beispiel :
    status 1 [30, 20, 10, 5] 30 = .mitglied ∧ status 1 [30, 20, 10, 5] 20 = .ersatzmitglied ∧
      status 1 [30, 20, 10, 5] 10 = .nichtGewaehlt ∧ status 1 [30, 20, 10, 5] 5 = .nichtGewaehlt := by
  decide

/-- Gleichstand an jeder der beiden Grenzen geht ans Los, ebenso ein Block, der beide überdeckt; Gleichstand, der ganz in den
    Plätzen bleibt, braucht kein Los. -/
theorem status_los :
    status 1 [20, 20, 5] 20 = .losEntscheidet ∧ status 2 [9, 8, 5, 5, 5] 5 = .losEntscheidet ∧
      status 2 [9, 9, 8, 7] 9 = .mitglied ∧ status 2 [9, 8, 5, 5] 5 = .ersatzmitglied ∧
      status 1 [7, 7, 7] 7 = .losEntscheidet := by
  decide

/-- Eine Punktzahl, die nicht in der Liste steht, ergibt keine Einordnung. -/
theorem status_nicht_in_liste :
    status 2 [30, 20] 25 = .nichtInListe ∧ status 1 [] 0 = .nichtInListe := by
  decide

private theorem zaehlung_hoeher (alle : List Nat) (p q : Nat) (hpq : p < q) :
    alle.countP (fun r => decide (q < r)) + alle.countP (fun r => r == q) ≤ alle.countP (fun r => decide (p < r)) := by
  induction alle with
  | nil => simp
  | cons a t ih =>
    have hkopf : (if decide (q < a) = true then 1 else 0) + (if (a == q) = true then 1 else 0)
        ≤ (if decide (p < a) = true then 1 else 0) := by
      by_cases h1 : q < a
      · have h3 : p < a := Nat.lt_trans hpq h1
        have h2 : a ≠ q := Nat.ne_of_gt h1
        simp [h1, h2, h3]
      · by_cases h2 : a = q
        · have h3 : p < a := h2 ▸ hpq
          simp [h2, hpq]
        · simp [h1, h2]
    simp only [List.countP_cons]
    omega

/-- Wer mit mehr Punkten als ein sicheres Mitglied gewählt ist, ist auch sicheres Mitglied. -/
theorem mitglied_monoton (plaetze : Nat) (alle : List Nat) (p q : Nat) (hpq : p < q) (hq : q ∈ alle)
    (hp : status plaetze alle p = .mitglied) :
    status plaetze alle q = .mitglied := by
  have hle := zaehlung_hoeher alle p q hpq
  have hp' : alle.countP (fun r => decide (p < r)) + alle.countP (fun r => r == p) ≤ plaetze := by
    unfold status at hp
    simp only at hp
    split at hp
    · exact absurd hp (by decide)
    · split at hp
      · assumption
      · split at hp
        · exact absurd hp (by decide)
        · split at hp <;> exact absurd hp (by decide)
  have hc : alle.contains q = true := List.contains_iff_mem.mpr hq
  unfold status
  simp only [hc, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  rw [ite_eq_left]
  omega

private theorem zaehlung_ab (alle : List Nat) (m : Nat) :
    alle.countP (fun q => decide (m ≤ q)) = alle.countP (fun q => decide (m < q)) + alle.countP (fun q => q == m) := by
  induction alle with
  | nil => rfl
  | cons a t ih =>
    have hkopf : (if decide (m ≤ a) = true then 1 else 0)
        = (if decide (m < a) = true then 1 else 0) + (if (a == m) = true then 1 else 0) := by
      by_cases h1 : m < a
      · have h2 : a ≠ m := Nat.ne_of_gt h1
        simp [h1, h2, Nat.le_of_lt h1]
      · by_cases h2 : a = m
        · simp [h2]
        · have h3 : ¬ m ≤ a := fun h => h1 (Nat.lt_of_le_of_ne h (Ne.symm h2))
          simp [h1, h2, h3]
    simp only [List.countP_cons]
    omega

private theorem status_mitglied_iff (plaetze : Nat) (alle : List Nat) (p : Nat) (h : p ∈ alle) :
    status plaetze alle p = .mitglied ↔ alle.countP (fun q => decide (p ≤ q)) ≤ plaetze := by
  have hc : alle.contains p = true := List.contains_iff_mem.mpr h
  rw [zaehlung_ab]
  unfold status
  simp only [hc, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  split
  · simp [*]
  · split
    · simp [*]
    · split <;> simp [*]

/-- **Nie sind mehr Personen sicher gewählt, als Mitgliedsplätze da sind** (für jede Punkteliste und jede Platzzahl). -/
theorem sichere_mitglieder_le (plaetze : Nat) (alle : List Nat) :
    alle.countP (fun p => status plaetze alle p == .mitglied) ≤ plaetze := by
  cases hfs : alle.filter (fun p => status plaetze alle p == .mitglied) with
  | nil => simp [List.countP_eq_length_filter, hfs]
  | cons a t =>
    have hmin : ∃ m ∈ a :: t, ∀ x ∈ a :: t, m ≤ x := by
      have : ∀ (l : List Nat), l ≠ [] → ∃ m ∈ l, ∀ x ∈ l, m ≤ x := by
        intro l
        induction l with
        | nil => simp
        | cons b r ih =>
          intro _
          by_cases hr : r = []
          · exact ⟨b, by simp, by simp [hr]⟩
          · obtain ⟨m, hm, hx⟩ := ih hr
            by_cases h : b ≤ m
            · exact ⟨b, by simp, fun x hxm => by
                rcases List.mem_cons.mp hxm with rfl | h'
                · exact Nat.le_refl _
                · exact Nat.le_trans h (hx x h')⟩
            · exact ⟨m, by simp [hm], fun x hxm => by
                rcases List.mem_cons.mp hxm with rfl | h'
                · omega
                · exact hx x h'⟩
      exact this (a :: t) (by simp)
    obtain ⟨m, hm, hall⟩ := hmin
    have hmf : m ∈ alle.filter (fun p => status plaetze alle p == .mitglied) := by rw [hfs]; exact hm
    have hmst : status plaetze alle m = .mitglied := by
      have := (List.mem_filter.mp hmf).2
      simpa using this
    have hzahl : alle.countP (fun q => decide (m ≤ q)) ≤ plaetze := (status_mitglied_iff plaetze alle m (List.mem_filter.mp hmf).1).mp hmst
    have hmono : alle.countP (fun p => status plaetze alle p == .mitglied) ≤ alle.countP (fun q => decide (m ≤ q)) := by
      refine List.countP_mono_left fun x hx hxm => ?_
      have hxf : x ∈ alle.filter (fun p => status plaetze alle p == .mitglied) := List.mem_filter.mpr ⟨hx, hxm⟩
      rw [hfs] at hxf
      simpa using hall x hxf
    exact Nat.le_trans hmono hzahl

/-- @key p7/abs4/satz1
    § 7 Abs 4 Satz 1: Endet die Funktion eines Mitglieds während des Schuljahres, rücken die Gewählten des Bereichs nach der
    Reihenfolge ihrer Wahl auf. `ersatz` ist die Reihenfolge der Ersatzmitglieder (bei Gleichstand durch das Los bestimmt,
    § 16 Abs 2 Satz 2), `vakant` die Zahl der bisher frei gewordenen Plätze (die erste Lücke hat 1). Ohne Ersatzmitglied `none`
    (nicht geregelt). -/
def nachruecker (ersatz : List α) (vakant : Nat) : Option α :=
  if vakant = 0 then none else ersatz[vakant - 1]?

/-- Die erste Lücke füllt das erste Ersatzmitglied, die zweite das zweite; danach keines. -/
theorem nachruecker_beispiel :
    nachruecker [5, 3] 1 = some 5 ∧ nachruecker [5, 3] 2 = some 3 ∧ nachruecker [5, 3] 3 = none ∧
      nachruecker [5, 3] 0 = none := by
  decide

/-! ## Landesschulsprecher, Stellvertreter, Vorsitz und Rücktritt (§§ 19, 20 SchVG) -/

/-- Die Personen mit der höchsten Punktzahl der Liste (bei Gleichstand mehrere). -/
def spitze (mitglieder : List (α × Nat)) : List α :=
  let hoechst := (mitglieder.map Prod.snd).foldl Nat.max 0
  (mitglieder.filter (fun m => m.2 == hoechst)).map Prod.fst

/-- @key p19/abs1/satz2, p19/abs1/satz3
    § 19 Abs 1: Landesschulsprecher ist im Bereich das Mitglied mit der höchsten, Stellvertreter das mit der zweithöchsten Zahl an
    Wahlpunkten. `mitglieder` sind die Mitglieder **eines** Bereichs mit ihren Punkten. `none`, wenn die Spitze nicht eindeutig ist
    (nicht geregelt). -/
def sprecher (mitglieder : List (α × Nat)) : Option α × Option α :=
  match spitze mitglieder with
  | [s] =>
    let rest := mitglieder.filter (fun m => m.1 ≠ s)
    (some s, match spitze rest with | [v] => some v | _ => none)
  | _ => (none, none)

/-- Drei Mitglieder mit 40, 30, 10 Punkten: Sprecher die erste, Stellvertreter die zweite; bei Gleichstand an der Spitze keine
    Festlegung, bei Gleichstand auf Platz zwei nur der Sprecher. -/
theorem sprecher_beispiel :
    sprecher [(1, 40), (2, 30), (3, 10)] = (some 1, some 2) ∧ sprecher [(1, 40), (2, 40)] = (none, none) ∧
      sprecher [(1, 40), (2, 30), (3, 30)] = (some 1, none) ∧ sprecher [(1, 40)] = (some 1, none) := by
  decide

/-- @key p19/abs2/satz1, p19/abs2/satz2
    § 19 Abs 2: Der Vorsitz wechselt nach jeder internen Sitzung zwischen den drei Landesschulsprechern in der Reihenfolge ihrer
    Punkte; die Reihenfolge bleibt während der Funktionsdauer. `reihenfolge` ist nach Punkten absteigend, `sitzung` zählt ab 0. -/
def vorsitz (reihenfolge : List α) (sitzung : Nat) : Option α := reihenfolge[sitzung % reihenfolge.length]?

omit [DecidableEq α] in
/-- Die vierte Sitzung hat wieder denselben Vorsitz wie die erste. -/
theorem vorsitz_wechsel (a b c : α) (k : Nat) :
    vorsitz [a, b, c] 0 = some a ∧ vorsitz [a, b, c] 1 = some b ∧ vorsitz [a, b, c] 2 = some c ∧
      vorsitz [a, b, c] (k + 3) = vorsitz [a, b, c] k := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  simp only [vorsitz, List.length_cons, List.length_nil, Nat.zero_add]
  rw [show (k + 3) % 3 = k % 3 from by omega]

/-- § 20 Abs 1 nach dem Wortlaut: das Mitglied des Bereichs mit den höchsten Wahlpunkten. -/
def nachfolgerWortlaut (mitglieder : List (α × Nat)) : List α := spitze mitglieder

/-- @key p20/abs1
    § 20 Abs 1 (**Lesart**): das Mitglied des Bereichs mit den höchsten Wahlpunkten unter jenen, die weder zurückgetreten sind
    noch das höhere Amt innehaben. `hoeheresAmt` ist beim Rücktritt des Stellvertreters der Landesschulsprecher, beim Rücktritt
    des Landesschulsprechers `none` (der Stellvertreter rückt auf). `none` bei Gleichstand oder ohne Kandidaten. -/
def nachfolger (mitglieder : List (α × Nat)) (ruecktretender : α) (hoeheresAmt : Option α) : Option α :=
  match spitze (mitglieder.filter (fun m => m.1 ≠ ruecktretender ∧ some m.1 ≠ hoeheresAmt)) with
  | [s] => some s
  | _ => none

/-- Tritt der Landesschulsprecher (1) zurück, nennt der Wortlaut ihn selbst; die Lesart rückt den Stellvertreter (2) auf.
    Tritt der Stellvertreter (2) zurück, nennt der Wortlaut den Sprecher (1); die Lesart den Dritten. -/
theorem nachfolger_wortlaut_ist_ruecktretender :
    nachfolgerWortlaut [(1, 40), (2, 30), (3, 10)] = [1] ∧
      nachfolger [(1, 40), (2, 30), (3, 10)] 1 none = some 2 ∧
      nachfolger [(1, 40), (2, 30), (3, 10)] 2 (some 1) = some 3 ∧
      nachfolger [(1, 40), (2, 30), (3, 30)] 1 none = none := by
  decide

/-! ## Anfechtung (§ 18 SchVG) -/

/-- Ein Anfechtungsgrund. -/
structure Ruege where
  /-- Bestimmungen über das Wahlverfahren wurden verletzt. -/
  verletzt : Wertung
  /-- Durch diese Rechtswidrigkeit konnte das Wahlergebnis (zumindest theoretisch, BVwG W224 2234587-1) beeinflusst werden. -/
  einfluss : Wertung
  /-- Der Grund hätte mit Einwendungen nach § 9 Abs 3 geltend gemacht werden können. -/
  einwendungMoeglich : Wertung
  /-- Er wurde mit Einwendungen erfolglos geltend gemacht. -/
  erfolglosEingewendet : Bool

/-- @key p18/abs1/satz2
    § 18 Abs 1 Satz 2: Der Grund ist ausgeschlossen, wenn er mit Einwendungen hätte geltend gemacht werden können oder erfolglos
    geltend gemacht wurde. -/
def Ruege.ausgeschlossen (r : Ruege) : Wertung :=
  if r.erfolglosEingewendet then .ja else r.einwendungMoeglich

/-- @key p18/abs3
    § 18 Abs 3: verletzt und geeignet, das Ergebnis zu beeinflussen. -/
def Ruege.erheblich (r : Ruege) : Wertung := r.verletzt.und r.einfluss

/-- @key p18/abs1/satz1
    § 18 Abs 1 Satz 1: innerhalb von zwei Wochen ab der Kundmachung der Wahl durch den Bildungsdirektor (§ 32 Abs 2,
    § 33 Abs 2 AVG; **Lesart**: Das AVG gilt für die Anfechtung bei der Bildungsdirektion). `einlangen` ist der Tag des
    Einlangens, `post` der Tag der Aufgabe zur Post, wenn so eingebracht (dann zählt er, § 33 Abs 3 AVG). Eine Aufgabe nach dem
    Einlangen ist unmöglich (`offen`). -/
def anfechtungRechtzeitig (kundmachung einlangen : Datum) (post : Option Datum) : Wertung :=
  let massgeblich := post.getD einlangen
  if unzaehlbar kundmachung || unzaehlbar massgeblich then .offen
  else if Datum.lt einlangen massgeblich then .offen
  else if Datum.lt massgeblich kundmachung then .nein
  else (Regel.avg33.ende (argKalender .offen) (kundmachung.toTag + 14)).rechtzeitig massgeblich.toTag

/-- Ergebnis der Anfechtung. -/
inductive Ergebnis where
  /-- Nicht Wahlberechtigte, verspätet oder nur ausgeschlossene Gründe. -/
  | unzulaessig
  /-- Kein zulässiger Grund führt zur Ungültigkeit. -/
  | abgewiesen
  /-- Die Wahl ist, so weit der Grund reicht, für ungültig zu erklären. -/
  | soweitUngueltig
  /-- Eine Voraussetzung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Alle Gründe sind ausgeschlossen (`ja`), keiner (`nein`) oder das steht nicht fest (`offen`). -/
def alleAusgeschlossen (ruegen : List Ruege) : Wertung :=
  ruegen.foldr (fun r w => r.ausgeschlossen.und w) .ja

/-- Mindestens ein Grund ist sicher nicht ausgeschlossen und mindestens ein anderer ist oder könnte ausgeschlossen sein
(`ja` oder `offen`). -/
def gemischt (ruegen : List Ruege) : Bool :=
  ruegen.any (fun r => r.ausgeschlossen != .nein) && ruegen.any (fun r => r.ausgeschlossen == .nein)

/-- @key p18/abs1, p18/abs3
    Anfechtung: nur Wahlberechtigte (§ 8 Abs 1) und rechtzeitig. Ohne geltend gemachten Grund `offen` (der Text sagt es nicht).
    Sind alle Gründe ausgeschlossen, ist sie unzulässig; ist nur bei manchen der Ausschluss möglich oder entschieden, sagt der Text nicht, ob die ganze Anfechtung oder nur diese fallen (`offen`). Sonst
    entscheidet § 18 Abs 3 über die nicht ausgeschlossenen Gründe. Die Prüfung ist auf die geltend gemachten Gründe beschränkt
    (BVwG W224 2234587-1). -/
def anfechtung (wahlberechtigt : Bool) (rechtzeitig : Wertung) (ruegen : List Ruege) : Ergebnis :=
  if wahlberechtigt = false ∨ rechtzeitig = .nein then .unzulaessig
  else if ruegen.isEmpty then .offen
  else if alleAusgeschlossen ruegen = .ja then .unzulaessig
  else if gemischt ruegen then .offen
  else match rechtzeitig, alleAusgeschlossen ruegen with
    | .ja, .nein =>
      match ruegen.foldr (fun r w => (r.ausgeschlossen.nicht.und r.erheblich).oder w) .nein with
      | .ja => .soweitUngueltig
      | .nein => .abgewiesen
      | .offen => .offen
    | _, _ => .offen

/-- @key p18/abs3
    Ob die Wahl (soweit) für ungültig zu erklären ist, unabhängig davon, warum nicht: Die Prüfung ist `nein`, wenn keine Lesart
    zur Ungültigkeit führt. Bei gemischten Gründen (teils ausgeschlossen) wird aus `ja` `offen`. -/
def ungueltigZuErklaeren (wahlberechtigt : Bool) (rechtzeitig : Wertung) (ruegen : List Ruege) : Wertung :=
  if wahlberechtigt = false then .nein
  else
    let w := rechtzeitig.und (ruegen.foldr (fun r w => (r.ausgeschlossen.nicht.und r.erheblich).oder w) .nein)
    if gemischt ruegen then w.und .offen else w

/-- Muster: verletzt und geeignet, nicht durch Einwendungen erhebbar. -/
def musterRuege : Ruege := ⟨.ja, .ja, .nein, false⟩

/-- Ein nicht ausgeschlossener, erheblicher Grund neben einem offen ausgeschlossenen: Ob die ganze Anfechtung fällt, hängt am
offenen Ausschluss und an der offenen Lesart zu gemischten Gründen, also steht nichts fest. -/
theorem schvg_anfechtung_offener_ausschluss :
    anfechtung true .ja [musterRuege, ⟨.ja, .ja, .offen, false⟩] = .offen ∧
      ungueltigZuErklaeren true .ja [musterRuege, ⟨.ja, .ja, .offen, false⟩] = .offen := by
  decide

/-- Kundmachung Freitag, 25. Juni 2027: Die zwei Wochen enden am Freitag, 9. Juli; am 10. ist es zu spät. Kundmachung Samstag,
    26. Juni: Der 10. Juli ist ein Samstag, also reicht Montag, der 12. Juli. -/
theorem anfechtung_frist :
    anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 7, 9⟩ none = .ja ∧
      anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 7, 10⟩ none = .nein ∧
      anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 7, 13⟩ (some ⟨2027, 7, 9⟩) = .ja ∧
      anfechtungRechtzeitig ⟨2027, 6, 26⟩ ⟨2027, 7, 12⟩ none = .ja ∧
      anfechtungRechtzeitig ⟨2027, 6, 26⟩ ⟨2027, 7, 13⟩ none = .nein ∧
      anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 6, 24⟩ none = .nein ∧
      anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 7, 12⟩ (some ⟨2027, 7, 10⟩) = .nein ∧
      anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 7, 5⟩ (some ⟨2027, 7, 6⟩) = .offen ∧
      anfechtungRechtzeitig ⟨1999, 6, 25⟩ ⟨1999, 7, 1⟩ none = .offen ∧ entscheidungRechtzeitig ⟨1999, 6, 2⟩ ⟨1999, 6, 3⟩ = .offen := by
  decide +kernel

/-- Alle Ausgänge der Anfechtung. -/
theorem anfechtung_faelle :
    anfechtung true .ja [musterRuege] = .soweitUngueltig ∧
      anfechtung false .ja [musterRuege] = .unzulaessig ∧
      anfechtung true .nein [musterRuege] = .unzulaessig ∧
      anfechtung true .ja [⟨.ja, .ja, .ja, false⟩] = .unzulaessig ∧
      anfechtung true .ja [⟨.ja, .ja, .nein, true⟩] = .unzulaessig ∧
      anfechtung true .ja [] = .offen ∧
      anfechtung true .ja [⟨.ja, .nein, .nein, false⟩] = .abgewiesen ∧
      anfechtung true .ja [⟨.nein, .ja, .nein, false⟩] = .abgewiesen ∧
      anfechtung true .ja [⟨.offen, .ja, .nein, false⟩] = .offen ∧
      anfechtung true .offen [musterRuege] = .offen ∧
      anfechtung true .ja [⟨.ja, .ja, .offen, false⟩] = .offen := by
  decide

/-- Ein erheblicher Grund, dessen Ausschluss offen ist, neben einem unerheblichen: `offen`, nicht ungültig. -/
theorem anfechtung_ausschluss_offen :
    anfechtung true .ja [⟨.ja, .nein, .nein, false⟩, ⟨.ja, .ja, .offen, false⟩] = .offen := by
  decide

/-- Gemischte oder offene Gründe können trotzdem feststehend nicht zur Ungültigkeit führen. -/
theorem ungueltig_faelle :
    ungueltigZuErklaeren true .ja [musterRuege] = .ja ∧
      ungueltigZuErklaeren true .ja [⟨.nein, .ja, .nein, false⟩, ⟨.ja, .ja, .nein, true⟩] = .nein ∧
      ungueltigZuErklaeren true .offen [⟨.nein, .ja, .nein, false⟩] = .nein ∧
      ungueltigZuErklaeren true .ja [musterRuege, ⟨.ja, .ja, .ja, false⟩] = .offen ∧
      ungueltigZuErklaeren false .ja [musterRuege] = .nein := by
  decide

/-- Ein ausgeschlossener und ein zulässiger Grund: offen. -/
theorem anfechtung_gemischt_offen :
    anfechtung true .ja [musterRuege, ⟨.ja, .ja, .ja, false⟩] = .offen ∧
      anfechtung true .ja [⟨.nein, .ja, .nein, false⟩, ⟨.ja, .ja, .nein, true⟩] = .offen := by
  decide

/-! ## Ränder -/

/-- Vorsitz: drei von drei gewählt, vier abgegebene Stimmen unmöglich; ganzjährige Berufsschule: Tagessprecher des Wahltages
wählbar. -/
theorem schvg_vorsitz_raender :
    vorsitzGewaehlt 3 3 = .ja ∧ vorsitzGewaehlt 3 4 = .offen ∧
      waehlbar (some .berufsschule) .tagessprecherDesWahltags true false = .ja := by
  decide

/-- Jeder einzelne Tag vor 2000 macht die Frist `offen`; eine eintägige Auflage ist möglich; der Tag der Kundmachung zählt mit;
drei Tage nach Montag, 7. Juni 2027, ist der Freitag zu spät. -/
theorem schvg_frist_raender :
    einwendungRechtzeitig true ⟨1999, 5, 20⟩ ⟨2027, 6, 2⟩ ⟨2027, 5, 25⟩ = .offen ∧
      einwendungRechtzeitig true ⟨2027, 5, 20⟩ ⟨1999, 6, 2⟩ ⟨2027, 5, 25⟩ = .offen ∧
      einwendungRechtzeitig true ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ ⟨1999, 5, 25⟩ = .offen ∧
      einwendungRechtzeitig true ⟨2027, 6, 2⟩ ⟨2027, 6, 2⟩ ⟨2027, 6, 2⟩ = .ja ∧
      entscheidungRechtzeitig ⟨1999, 6, 2⟩ ⟨2027, 6, 5⟩ = .offen ∧
      entscheidungRechtzeitig ⟨2027, 6, 2⟩ ⟨1999, 6, 5⟩ = .offen ∧
      entscheidungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 11⟩ = .nein ∧
      anfechtungRechtzeitig ⟨1999, 6, 25⟩ ⟨2027, 7, 1⟩ none = .offen ∧
      anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨1999, 7, 1⟩ none = .offen ∧
      anfechtungRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 6, 25⟩ none = .ja := by
  decide +kernel

end AustrianLawLean.SchVG.Wahl
