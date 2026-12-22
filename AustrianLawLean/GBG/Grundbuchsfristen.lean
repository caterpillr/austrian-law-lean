import AustrianLawLean.WGG.UebergangBestand
import AustrianLawLean.GBG.Rechtfertigung

/-!
# Grundbuchsfristen und Stichtage der Novellen (GBG §§ 81, 82; Stichtage aus § 137)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 81 (`NOR40047036`), § 82 (`NOR12025597`).

Zitate:
* **§ 81 GBG:**
  * § 81 Abs 1: „Die nicht auf einen Kalendertag festgesetzten Fristen beginnen mit dem Tag nach der Zustellung.“
  * § 81 Abs 2: „Bei ihrer Berechnung dürfen die Tage, während deren sich eine bei dem Grundbuchsgericht zu überreichende Schrift auf der Post befindet, nicht abgerechnet werden.“
  * § 81 Abs 3: „Diese Fristen lassen, mit Ausnahme der Frist zur Rechtfertigung einer Vormerkung (§ 43) und der Frist zur Beibringung der Originalurkunde (§ 88) oder der Übersetzung (§ 89), keine Erstreckung zu.“
* **§ 82 GBG:**
  * § 82: „Wegen der Versäumung der in diesem Bundesgesetz bestimmten Fristen ist keine Wiedereinsetzung in den vorigen Stand zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Übergangsrecht (§ 137 Abs 4, 5 und 8 GBG, am RIS gelesen):** Die Stichtage sind hier einmal für alle Module der §§ 53 bis 104 festgelegt (`neuesRecht`).
Der Wortlaut des § 137 stellt für die Formerfordernisse auf das Datum der Urkunde ab; welches Ereignis für eine Verfahrensbestimmung (etwa § 82a oder § 83) zählt, sagt
er nicht. Gelesen wird: der Tag des Einlangens des Gesuches (Lesart; für § 82a ausdrücklich OGH RS0125360).

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* § 81, OGH **RS0060996** (`ECLI:AT:OGH0002:1991:RS0060996`): Lesart zu §§ 81 Abs 1 und 2 (`fristGB`): das Ende rückt auf den nächsten Werktag. »Samstage, Sonntage und gesetzliche Feiertage werden zwar grundsätzlich bei der Berechnung der Frist mitgezählt. Fällt aber der letzte Tag einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen solchen Tag, so wird die Frist dahin verlängert, dass sie den nächstfolgenden Werktag einschließt.«
* § 81, OGH **RS0060994** (`ECLI:AT:OGH0002:1991:RS0060994`): Zu § 81 Abs 2, der Postlauf zählt. »Bei der Fristberechnung werden die Tage, während deren sich eine beim Grundbuchsgericht zu überreichende Schrift auf der Post befindet, nicht abgerechnet.«
* § 81, OGH **RS0060987** (`ECLI:AT:OGH0002:1953:RS0060987`): Ältere Gegenlesart zum freien Tag (zur früheren Rechtslage; siehe Spannungen). »Keine Berücksichtigung des Postenlaufes sowie von Ferialtagen, Sonntagen oder Feiertagen.«
* § 81, OGH **RS0036576** (`ECLI:AT:OGH0002:1979:RS0036576`): § 126 Abs 2 ZPO gilt im Grundbuchsverfahren nicht (zum Stand 1979). »Die Bestimmung des § 126 Abs 2 ZPO, wonach dann, wenn das Ende einer Frist auf einen Sonntag oder Feiertag fällt, der nächste Werktag als letzter Tag der Frist anzusehen ist, findet in Grundbuchssachen keine Anwendung.«
* § 81, OGH **RS0006997** (`ECLI:AT:OGH0002:1981:RS0006997`): Zu § 81 Abs 1, nur zitiert. »Voraussetzung für den Beginn des Laufs der Rechtsmittelfrist ist, dass die Zustellung rechtswirksam war; eine mangelhafte Zustellung setzt die Rechtsmittelfrist nicht in Gang (JBl 1970,263)«
* § 81, OGH **RS0117381** (`ECLI:AT:OGH0002:2002:RS0117381`): Zu § 81 Abs 3, nicht modelliert (Verfahrenshilfe unterbricht die Rekursfrist). »Insoweit § 81 Abs 3 GBG nicht die Einhaltung des Rangprinzips garantieren muss, besteht kein Hindernis im Wege der Analogie zur Anwendbarkeit des § 73 Abs 2 ZPO zu gelangen. Eine Antrag auf Bewilligung der Verfahrenshilfe einschließlich der Beigebung eines Rechtsanwaltes kann daher die Rechtsmittelfrist auch in Grundbuchsverfahren unterbrechen.«
* § 82, OGH **RS0036629** (`ECLI:AT:OGH0002:1977:RS0036629`): Zu § 82 (`wiedereinsetzung82`): »In Grundbuchsachen gibt es keine Wiedereinsetzung in den vorigen Stand (hier: gegen Fehlen einer Vollmacht).«

Nicht übernommen: RS0134240 (bei § 55/56), RS0118176 (Rekursfrist nach Streitanmerkung), RS0061005 und RS0002624 (Rekursfrist in der Exekution, `EO.Pfandrecht88`), RS0002135 (Wiedereinsetzung in der Exekution).

**VwGH und VfGH:** siehe Paketbericht (Abfrage „GBG § n“).

## Spannungen

**Wortlautfragen und Rechtsprechung** (nicht als Spannung geführt):
* § 81 Abs 2 sagt nur, dass der Postlauf nicht abgerechnet wird; zum freien Endtag sagt er nichts. Die neuere Linie (RS0060996) lässt das Ende auf den nächsten Werktag rücken,
  zwei ältere Rechtssätze (RS0060987, RS0036576) berücksichtigen Feiertage nicht. Gerechnet wird die neuere Linie.

## Befunde

* **Postaufgabe genügt nicht (`postlauf_zaehlt`):** Maßgeblich ist der Tag des Einlangens beim Grundbuchsgericht (§ 81 Abs 2, RS0060994); anders als § 89 Abs 1 GOG.
* **Nur drei Fristen sind erstreckbar (`erstreckbar_nur_drei`).**

## Annahmen

* Der Zustellungstag zählt nicht mit (§ 81 Abs 1). Für Tage vor 2000 wird mit dem um 400 Jahre verschobenen Kalender gerechnet (`GmbHG.Uebergang1980`).
* ‚Fristen‘ sind die nicht auf einen Kalendertag festgesetzten; ob das Ende einer auf einen Kalendertag festgesetzten Frist rückt, entscheidet § 81 nicht.

## Nicht modelliert

Die Unterbrechung der Rekursfrist durch Verfahrenshilfe (RS0117381).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 82 GBG, OGH RS0060996, RS0060994, RS0036629 | `frist_81_grenzen`, `erstreckbar_nur_drei`, `postlauf_zaehlt`

namespace AustrianLawLean.GBG.Grundbuchsfristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.GmbHG.Uebergang1980 (kalender1980 tag1980)
open AustrianLawLean.GBG.Rechtfertigung (tageSpaeter)

/-- Die Stichtage, an denen die hier gerechneten Novellen in Kraft getreten sind (§ 137 Abs 4, 5 und 8). -/
inductive Stichtag where
  /-- GB-Novelle 2008, unter anderem § 82a. -/
  | jaenner2009
  /-- GB-Novelle 2012 (§§ 53 Abs 4, 54, 56 Abs 1, 57 Abs 3, 57a, 82a Abs 3, 6 und 7, 84, 86). -/
  | mai2012
  /-- GB-Novelle 2012, § 83. -/
  | november2012
  /-- GB-Novelle 2020 (§§ 57a Abs 2a, 5 und 6, 76a). -/
  | oktober2020
  deriving DecidableEq, Repr

/-- Der Tag des Inkrafttretens.
    * Keine Stelle des Pakets (§ 137 gehört zu Paket 3). -/
def Stichtag.datum : Stichtag → Datum
  | .jaenner2009 => ⟨2009, 1, 1⟩
  | .mai2012 => ⟨2012, 5, 1⟩
  | .november2012 => ⟨2012, 11, 1⟩
  | .oktober2020 => ⟨2020, 10, 1⟩

/-- Gilt an diesem Tag schon die Fassung der Novelle? Die einzige Stelle, an der das zeitliche Regime entschieden wird.
    * Keine Stelle des Pakets. -/
def neuesRecht (s : Stichtag) (tag : Datum) : Bool := Datum.le s.datum tag

/-- Der Tag, mit dem eine nicht auf einen Kalendertag festgesetzte Frist beginnt (§ 81 Abs 1).
    @key 10001941/p81/abs1 -/
def fristBeginn81 (zustellung : Datum) : Datum := tageSpaeter zustellung 1

/-- Ist eine beim Grundbuchsgericht zu überreichende Schrift am Tag `tag` noch rechtzeitig, wenn die Frist rechnerisch mit `letzter` endet? Bis
    `letzter` ja; ein Ende auf einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (OGH RS0060996), beim Karfreitag offen.
    `tag` ist der Tag des Einlangens: der Postlauf wird nicht abgerechnet (§ 81 Abs 2; eine Postaufgabe hat die Funktion nicht als Eingabe).
    @key 10001941/p81/abs2 -/
def fristGB (letzter tag : Datum) : Wertung :=
  if Datum.le tag letzter then .ja
  else if letzter.jahr < 2000 then (Regel.zivilrecht.ende kalender1980 (tag1980 letzter)).rechtzeitig (tag1980 tag)
  else (Regel.zivilrecht.ende (argKalender .offen) letzter.toTag).rechtzeitig tag.toTag

/-- Ist eine Handlung bis zum Tag `letzter` rechtzeitig, wenn für das Rücken des Endes kein Beleg vorliegt (Klagefristen, Fristende nach § 55)?
    Bis `letzter` ja, bis zum Ende, das ein freier Tag ergäbe, offen, danach nein.
    * Keine Stelle; Baustein. -/
def fristOffen (letzter tag : Datum) : Wertung :=
  AustrianLawLean.WGG.UebergangBestand.fristBis (tageSpaeter letzter 1) letzter tag

/-- Die Fristen, für die § 81 Abs 3 eine Ausnahme von der Unerstreckbarkeit nennt, und alle anderen. -/
inductive FristArt where
  /-- Rechtfertigung einer Vormerkung (§ 43). -/
  | rechtfertigung43
  /-- Beibringung der Originalurkunde (§ 88). -/
  | originalurkunde88
  /-- Beibringung der Übersetzung (§ 89). -/
  | uebersetzung89
  | andere
  deriving DecidableEq, Repr

/-- § 81 Abs 3: Kann die Frist erstreckt werden?
    @key 10001941/p81/abs3 -/
def erstreckbar : FristArt → Bool
  | .andere => false
  | _ => true

/-- § 82: Gibt es gegen die Versäumung einer in diesem Gesetz bestimmten Frist eine Wiedereinsetzung? Für diese Fristen nein, für andere sagt § 82 nichts.
    @key 10001941/p82/t1 -/
def wiedereinsetzung82 (fristDiesesGesetzes : Bool) : Wertung :=
  if fristDiesesGesetzes then .nein else .offen

/-- § 81 Abs 1 und 2: Zustellung am 1. 12. 2026, Beginn am 2. 12.; eine Frist bis Samstag, den 5. 12., läuft bis Montag, den 7. 12.; bis Donnerstag, den 3. 12.,
    bleibt es dabei. Vor 2000: Samstag, 4. 3. 1995, rückt auf Montag, den 6. 3. -/
theorem frist_81_grenzen :
    fristBeginn81 ⟨2026, 12, 1⟩ = ⟨2026, 12, 2⟩ ∧ fristGB ⟨2026, 12, 3⟩ ⟨2026, 12, 3⟩ = .ja ∧
      fristGB ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩ = .nein ∧ fristGB ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ = .ja ∧
      fristGB ⟨2026, 12, 5⟩ ⟨2026, 12, 9⟩ = .nein ∧ fristGB ⟨1995, 3, 4⟩ ⟨1995, 3, 6⟩ = .ja ∧
      fristGB ⟨1995, 3, 4⟩ ⟨1995, 3, 7⟩ = .nein ∧ fristGB ⟨1999, 12, 25⟩ ⟨1999, 12, 27⟩ = .ja ∧
      fristGB ⟨1999, 12, 25⟩ ⟨1999, 12, 28⟩ = .nein ∧ fristGB ⟨2000, 4, 21⟩ ⟨2000, 4, 25⟩ = .offen ∧
      fristGB ⟨2000, 12, 30⟩ ⟨2001, 1, 2⟩ = .ja ∧ fristGB ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧
      fristOffen ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩ = .nein := by decide

/-- § 81 Abs 2: Ein Einlangen nach dem Ende ist auch dann verspätet, wenn die Sendung in der Frist auf der Post war (hier: Einlangen Mittwoch nach Ende am Montag). -/
theorem postlauf_zaehlt : fristGB ⟨2026, 12, 14⟩ ⟨2026, 12, 16⟩ = .nein ∧ fristOffen ⟨2026, 12, 14⟩ ⟨2026, 12, 14⟩ = .ja := by decide

/-- Ohne Beleg rückt das Ende nicht sicher: Ende am Samstag, 5. 12. 2026, der Montag ist offen, der Dienstag zu spät. -/
theorem fristOffen_grenzen :
    fristOffen ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ = .ja ∧ fristOffen ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ = .offen ∧
      fristOffen ⟨2026, 12, 5⟩ ⟨2026, 12, 9⟩ = .nein := by decide

/-- § 81 Abs 3: Nur die drei genannten Fristen sind erstreckbar. -/
theorem erstreckbar_nur_drei :
    erstreckbar .rechtfertigung43 = true ∧ erstreckbar .originalurkunde88 = true ∧ erstreckbar .uebersetzung89 = true ∧
      erstreckbar .andere = false := by decide

/-- § 82. -/
theorem keine_wiedereinsetzung : wiedereinsetzung82 true = .nein ∧ wiedereinsetzung82 false = .offen := by decide

/-- § 137: beide Grenztage jedes Stichtags. -/
theorem stichtage_grenzen :
    neuesRecht .jaenner2009 ⟨2008, 12, 31⟩ = false ∧ neuesRecht .jaenner2009 ⟨2009, 1, 1⟩ = true ∧
      neuesRecht .mai2012 ⟨2012, 4, 30⟩ = false ∧ neuesRecht .mai2012 ⟨2012, 5, 1⟩ = true ∧
      neuesRecht .november2012 ⟨2012, 10, 31⟩ = false ∧ neuesRecht .november2012 ⟨2012, 11, 1⟩ = true ∧
      neuesRecht .oktober2020 ⟨2020, 9, 30⟩ = false ∧ neuesRecht .oktober2020 ⟨2020, 10, 1⟩ = true := by decide

end AustrianLawLean.GBG.Grundbuchsfristen
