import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum

/-!
# Niederösterreich: NÖ Öffnungszeitenverordnung 2003 (§§ 1 bis 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). NÖ Öffnungszeitenverordnung 2003, LGBl. 7010/1-2,
zuletzt geändert durch LGBl. Nr. 56/2026 (Verordnung vom 24. November 2026, RIS-Kundmachung 26. 11. 2026),
Gesetzesnummer 20000919. Dokumentnummern: § 1 (`LNO40009149`), § 2 (`LNO40009150`), § 3 (`LNO40070488`),
§ 4 (`LNO40009152`), § 5 (`LNO40009153`), § 6 (`LNO40009154`), § 7 (`LNO40053732`), Anlage 1 `LNO40088348` (PDF).

## Geltungsbeginn

Jede Regel ist mit dem Fassungsbeginn ihres Paragraphen im RIS datiert: §§ 2 und 5 ab 1. Jänner 2015 (RIS-
Erfassungsstichtag für ältere Fassungen), § 3 ab 30. Dezember 2023 (LGBl. Nr. 79/2023), die Anlage 1 ab
26. November 2026 (LGBl. Nr. 56/2026). Vor diesen Tagen ist die frühere Fassung nicht gelesen; das Modell gibt `offen`.
§ 3 Abs 4 (Samstag-Ausnahme) ist nach § 7 Abs 2 am 19. Dezember 2020 außer Kraft getreten und nicht modelliert.

## Zitate

* **§ 1 Abs 1 NÖ:** „Die Bestimmungen dieser Verordnung regeln die über die durch das Öffnungszeitengesetz 2003 …
  festgelegten allgemeinen Offenhaltezeiten hinausgehenden besonderen Offenhaltezeiten an Werktagen und treffen
  Sonderregelungen für das Wochenende und für Feiertage sowie für Verkaufsstellen bestimmter Art.“
* **§ 2 Abs 1 NÖ:** „An Montagen bis Freitagen dürfen alle Verkaufsstellen ab 5.00 Uhr offen gehalten werden.“
* **§ 2 Abs 2 NÖ** (Auszug): „An Montagen bis Freitagen dürfen nach 21.00 Uhr offen gehalten werden:“ Es folgt eine Tabelle: ‚Badeplätze (Betriebszeit), Praterveranstaltungen (Veranstaltung)‘.
* **§ 2 Abs 3 NÖ:** „An Montagen bis Freitagen dürfen aus Anlass von Orts- und Straßenfesten in historischen Orts- und
  Stadtkernen alle Verkaufsstellen in diesem Gebiet an maximal vier Werktagen im Kalenderjahr bis 23.00 Uhr offen
  gehalten werden.“
* **§ 2 Abs 4 NÖ:** „An Samstagen dürfen nach 18.00 Uhr offen gehalten werden: 1. Verkaufsstellen für Naturblumen und
  Verkaufsstellen für Obst, die im Gelände oder beim Eingang von Krankenanstalten gelegen sind, bis 19.30 Uhr 2.
  Verkaufsstellen für Süßwaren bis 20.30 Uhr.“
* **§ 3 Abs 1 NÖ** (Auszug): „An Samstagen nach 18.00 Uhr dürfen offen gehalten werden:“ Es folgt eine Tabelle: ‚Badeplätze (Betriebszeit), Praterveranstaltungen (Veranstaltung), Campingplätze bis 19.30 Uhr, Wallfahrtsorte bis 19.00 Uhr‘.
* **§ 3 Abs 2 NÖ** (Auszug): „An Sonn- und Feiertagen dürfen alle Verkaufsstellen offen gehalten werden:“ Es folgt eine Tabelle: ‚Alle Gemeinden laut Anlage 1 von 8.00 Uhr bis 20.00 Uhr; … am 8. Dezember von 8.00 Uhr bis 20.00 Uhr‘ (weitere Zeilen nicht modelliert).
* **§ 3 Abs 3 NÖ** (Auszug): „An Sonn- und Feiertagen dürfen die folgenden Verkaufsstellen offen gehalten werden:“ Es folgt eine Tabelle: ‚Naturblumen, alle Gemeinden, 8.00 bis 12.00 Uhr; gebratene Kartoffel, alle Gemeinden, 1. Oktober bis 30. April, 8.00 bis 20.00 Uhr‘.
* **§ 5 NÖ:** „Die zulässige Fläche von im § 7 Z 1 Öffnungszeitengesetz 2003 […] genannten Verkaufsstellen am Flughafen
  Wien-Schwechat darf pro Verkaufsstelle 800 m² nicht übersteigen.“

## Lesarten

* **Ergänzen, nicht ersetzen:** § 1 Abs 1 nennt die Verordnung ausdrücklich eine Regelung der Zeiten ‚über die allgemeinen hinaus‘ (Paraphrase des Satzteils). Das Modell liest sie deshalb als Erweiterung: eine Zeit, die sie erlaubt, ist `ja`; sonst ist
  das Ergebnis `offen` (das Bundesrecht entscheidet). Beim Offenhalten gibt das Modell kein `nein` aus (nur die
  Flächengrenze des § 5 gibt `nein`).
* **‚Ab 5.00 Uhr‘ (§ 2 Abs 1):** Die Verordnung sagt nicht, bis wann. Das Modell nimmt den Zeitraum 5.00 bis 5.59 Uhr
  (Montag bis Freitag) als Erweiterung; ab 6.00 Uhr gilt das Bundesrecht (§ 4 Abs 1 ÖZG). Die Grenze 5.59 Uhr ist
  eine Modellentscheidung (Minuten).
* **24. und 31. Dezember:** § 1 Abs 2 lässt die Sonderregeln des Öffnungszeitengesetzes für diese Tage unberührt; das
  Modell gibt dort an Werktagen, bis zur Klärung, `offen` für alle Zeiten aus, auch für die Erweiterungen dieser
  Verordnung. Fällt der Tag auf einen Sonn- oder Feiertag, gelten die Regeln des § 3 (§ 6 ÖZG erfasst nur Werktage).
* **Feiertag und Sonntag:** § 3 erfasst Sonn- und Feiertage zusammen; das Modell behandelt sie so. An einem Feiertag,
  der auf einen Samstag fällt, gilt auch § 3 Abs 1 (Lesart: ‚An Samstagen‘ in der Bestimmung über Wochenenden und
  Feiertage); § 2 Abs 4 gilt dort nicht, weil § 2 nach seiner Überschrift nur Werktage regelt (Ergebnis `offen`).
* **Anlage 1 (Gemeindeliste):** Die Liste ist eine PDF-Anlage ohne RIS-Text. Ob eine Gemeinde darin steht, ist eine
  Tatsache der Eingabe `anlage1`, nicht aus dem Gesetz gelesen.
* **Ausnahmen „während der Betriebszeit“ und „während der Veranstaltung“:** Ob die Zeit gerade läuft, ist eine
  Tatsache der Eingabe `inBetriebszeit`.

## Nicht modelliert

* Das Bundesrecht dazu (§§ 3 bis 6 ÖZG, auch der 24. und 31. Dezember) rechnet `OeZG.Offenhaltezeiten`; dieses Modul sagt nur, was die Landesverordnung erlaubt.
* **§ 2 Abs 5 (Süßwaren, 75 Stunden) und die Gesamtoffenhaltezeit des ÖZG:** nicht modelliert.
* **§ 2 Abs 3 (Orts- und Straßenfeste):** Die Höchstzahl von vier Werktagen ist eine Eingabe (`festRahmen`); das
  Modell zählt nicht.
* **§ 3 Abs 2 Z 2 bis 6 und § 3 Abs 3 Z 3 und 4:** Gemeinden mit Landesausstellung, Schollach, Märkte,
  Messen, Kirchweihfeste, Zillingdorf-Bergwerk, Münchendorf, Multiplex Wiener Neudorf: Das Modell gibt `offen`.
* **§ 4 (Beschäftigung von Arbeitnehmern):** Nicht Offenhalten, sondern Beschäftigungsrecht; nicht modelliert.
* **§ 6 (Strafe):** Die Strafe folgt der Gewerbeordnung und dem Arbeitsruhegesetz; nicht modelliert.

## Befunde

* Die Verordnung erweitert nur: Beim Offenhalten gibt das Modell nie `nein` aus (`nie_nein`).
* Ob an einem gewöhnlichen Sonntag alle Verkaufsstellen von 8.00 bis 20.00 Uhr offen sein dürfen, hängt an der
  Gemeindeliste der Anlage 1; sie ist nur als PDF kundgemacht und daher eine Eingabe.
-/

-- Modultabelle: §§ 2, 3 und 5 NÖ Öffnungszeitenverordnung 2003 (Zeiten je Ort und Tag, Fläche am Flughafen) | `nie_nein`

namespace AustrianLawLean.NOeOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verkaufsstellen, auf die die Verordnung Zeiten knüpft. -/
inductive Ort where
  /-- Sonstige Verkaufsstelle ohne besondere Regel. -/
  | allgemein
  /-- Gekennzeichneter Badeplatz (§ 2 Abs 2 Z 1, § 3 Abs 1 Z 1). -/
  | badeplatz
  /-- Praterveranstaltung (§ 2 Abs 2 Z 2, § 3 Abs 1 Z 2). -/
  | prater
  /-- Campingplatz (§ 3 Abs 1 Z 3). -/
  | campingplatz
  /-- Wallfahrtsort (§ 3 Abs 1 Z 4). -/
  | wallfahrtsort
  /-- Naturblumen oder Obst am Gelände oder am Eingang von Krankenanstalten (§ 2 Abs 4 Z 1). Für Naturblumen an
      Sonn- und Feiertagen (§ 3 Abs 3 Z 1, überall) ist `naturblumen` einzugeben. -/
  | naturblumenKrankenhaus
  /-- Verkaufsstelle für Süßwaren (§ 2 Abs 4 Z 2). -/
  | suesswaren
  /-- Naturblumen, überall (§ 3 Abs 3 Z 1). -/
  | naturblumen
  /-- Gebratene Kartoffel und gebratene Früchte auf der Straße (§ 3 Abs 3 Z 2). -/
  | gebratenes
  deriving DecidableEq, Repr

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle. -/
  ort : Ort
  /-- Gesetzlicher Feiertag. -/
  feiertag : Bool
  /-- Die Gemeinde steht in der Anlage 1 (PDF, nicht im RIS-Text). -/
  anlage1 : Bool
  /-- Betriebszeit des Badeplatzes oder Veranstaltung des Praters läuft gerade (§ 2 Abs 2, § 3 Abs 1). -/
  inBetriebszeit : Bool
  /-- Orts- oder Straßenfest in einem historischen Orts- oder Stadtkern, innerhalb der vier Werktage (§ 2 Abs 3). -/
  festRahmen : Bool
  /-- Verkaufsstelle am Flughafen Wien-Schwechat im Sinn des § 7 Z 1 ÖZG (§ 5). -/
  flughafenWienSchwechat : Bool

/-- Fassungsbeginn der §§ 2 und 5 laut RIS (Erfassungsstichtag). -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2015, 1, 1⟩ stichtag

/-- Fassungsbeginn des § 3 (LGBl. Nr. 79/2023). -/
def giltP3 (stichtag : Datum) : Bool :=
  Datum.le ⟨2023, 12, 30⟩ stichtag

/-- Fassungsbeginn der Anlage 1 (LGBl. Nr. 56/2026). -/
def giltAnlage1 (stichtag : Datum) : Bool :=
  Datum.le ⟨2026, 11, 26⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn sie gilt, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- § 2 Abs 1: Montag bis Freitag ab 5.00 Uhr (als Erweiterung bis 5.59 Uhr modelliert). -/
def fruehMoFr (t : Uhrzeit) : Bool :=
  Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 5 59) t

/-- § 2 Abs 2 und § 3 Abs 1 Z 1 und 2: nach 21.00 Uhr Montag bis Freitag an Badeplätzen und Praterveranstaltungen,
    während der Betriebszeit; am Samstag nach 18.00 Uhr dort ebenso. -/
def ausnahmeNachZeit (l : Lage) (t : Uhrzeit) : Bool :=
  match l.ort with
  | .badeplatz | .prater => l.inBetriebszeit && Uhrzeit.zwischen (Uhrzeit.um 21 1) (Uhrzeit.um 23 59) t
  | _ => false

/-- § 2 Abs 3: Montag bis Freitag bis 23.00 Uhr in historischen Orts- und Stadtkernen, wenn der Rahmen gilt. -/
def festMoFr (l : Lage) (t : Uhrzeit) : Bool :=
  l.festRahmen && Uhrzeit.zwischen (Uhrzeit.um 21 0) (Uhrzeit.um 23 0) t

/-- Montag bis Freitag: § 2 Abs 1 bis 3. -/
def moFrErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && (fruehMoFr t || ausnahmeNachZeit l t || festMoFr l t)

/-- Samstag: § 2 Abs 4 (Naturblumen und Obst am Krankenhaus bis 19.30 Uhr, Süßwaren bis 20.30 Uhr) und § 3 Abs 1
    (Badeplatz und Prater während der Betriebszeit, Camping bis 19.30 Uhr, Wallfahrtsort bis 19.00 Uhr). -/
def samstagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  match l.ort with
  | .naturblumenKrankenhaus => gilt stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) t
  | .suesswaren => gilt stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 30) t
  | .campingplatz => giltP3 stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) t
  | .wallfahrtsort => giltP3 stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) t
  | .badeplatz | .prater =>
      giltP3 stichtag && l.inBetriebszeit && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 23 59) t
  | _ => false

/-- Die Samstagsregeln des § 3 Abs 1 allein (ohne § 2 Abs 4): sie gelten auch, wenn der Samstag ein Feiertag ist. -/
def samstagP3Erlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  l.ort != .naturblumenKrankenhaus && l.ort != .suesswaren && samstagErlaubt l stichtag t

/-- Sonn- und Feiertag: § 3 Abs 2 (Anlage 1 von 8.00 bis 20.00 Uhr, am 8. Dezember überall), Abs 3 (Naturblumen
    von 8.00 bis 12.00 Uhr überall; gebratene Kartoffel vom 1. Oktober bis 30. April von 8.00 bis 20.00 Uhr). -/
def sonnFeiertagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  giltP3 stichtag &&
    ((((l.anlage1 && giltAnlage1 stichtag) || (stichtag.monat == 12 && stichtag.tag == 8))
        && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) t)
      || (l.ort == .naturblumen && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 12 0) t)
      || (l.ort == .gebratenes && (decide (10 ≤ stichtag.monat) || decide (stichtag.monat ≤ 4))
            && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 20 0) t))

/-- Offenhalten nach dieser Verordnung: `ja`, wenn eine Regel der Verordnung die Zeit erlaubt, sonst `offen`. -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if l.feiertag || stichtag.wochentag == 6 then
    ausgabe (sonnFeiertagErlaubt l stichtag t || (stichtag.wochentag == 5 && samstagP3Erlaubt l stichtag t))
  else if stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31) then Wertung.offen
  else if stichtag.wochentag == 5 then ausgabe (samstagErlaubt l stichtag t)
  else ausgabe (moFrErlaubt l stichtag t)

/-- Flächengrenze des § 5 für Verkaufsstellen am Flughafen Wien-Schwechat: bis 800 m² `ja`, darüber `nein`,
    für andere Verkaufsstellen nicht geregelt (`offen`). -/
def flaeche (l : Lage) (stichtag : Datum) (m2 : Nat) : Wertung :=
  if !(gilt stichtag) || !l.flughafenWienSchwechat then Wertung.offen
  else if m2 ≤ 800 then Wertung.ja else Wertung.nein

/-! ## Beispiele und Sätze -/

/-- Ein allgemeiner Laden, nicht am Flughafen, ohne besondere Lage. -/
def beispielLaden : Lage :=
  { ort := .allgemein, feiertag := false, anlage1 := false, inBetriebszeit := false,
    festRahmen := false, flughafenWienSchwechat := false }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 19. Dezember 2026. -/
def samstag : Datum := ⟨2026, 12, 19⟩

/-- Sonntag, 20. Dezember 2026. -/
def sonntag : Datum := ⟨2026, 12, 20⟩

/-- **Satz (Erweiterung vor 6 Uhr):** Montag 5.30 Uhr ist erlaubt, 6.00 Uhr nicht von dieser Verordnung. -/
example : offenhalten beispielLaden montag (Uhrzeit.um 5 30) = Wertung.ja := by decide

example : offenhalten beispielLaden montag (Uhrzeit.um 6 0) = Wertung.offen := by decide

/-- **Beispiel (Badeplatz nach 21 Uhr):** Während der Betriebszeit ist 21.30 Uhr am Montag erlaubt, sonst nicht. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } montag (Uhrzeit.um 21 30)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := false } montag (Uhrzeit.um 21 30)
    = Wertung.offen := by decide

/-- **Beispiel (Samstag, Süßwaren):** Bis 20.30 Uhr erlaubt, 20.31 Uhr nicht. -/
example : offenhalten { beispielLaden with ort := .suesswaren } samstag (Uhrzeit.um 20 30) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .suesswaren } samstag (Uhrzeit.um 20 31) = Wertung.offen := by decide

/-- **Beispiel (8. Dezember):** Am Feiertag Mariä Empfängnis dürfen alle Verkaufsstellen von 8.00 bis 20.00 Uhr offen
    sein, auch ohne Eintrag in der Anlage 1. -/
example : offenhalten { beispielLaden with feiertag := true } ⟨2026, 12, 8⟩ (Uhrzeit.um 20 0) = Wertung.ja := by decide

/-- **Beispiel (Anlage 1):** Ohne Eintrag in der Anlage 1 am Sonntag ist 10.00 Uhr nicht geregelt. -/
example : offenhalten beispielLaden sonntag (Uhrzeit.um 10 0) = Wertung.offen := by decide

example : offenhalten { beispielLaden with anlage1 := true } sonntag (Uhrzeit.um 10 0) = Wertung.ja := by decide

/-- **Beispiel (Gebratene Kartoffel, Jahreszeit):** Am Sonntag, dem 20. Juni 2027, gilt die Regel nicht (Zeitraum 1. Oktober bis 30. April); am Sonntag, dem 20. Dezember 2026, gilt sie. -/
example : offenhalten { beispielLaden with ort := .gebratenes } sonntag (Uhrzeit.um 10 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .gebratenes } ⟨2027, 6, 20⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide

/-- **Beispiel (Flughafen, § 5):** 800 m² sind erlaubt, 801 m² nicht. -/
example : flaeche { beispielLaden with flughafenWienSchwechat := true } montag 800 = Wertung.ja := by decide

example : flaeche { beispielLaden with flughafenWienSchwechat := true } montag 801 = Wertung.nein := by decide

/-- **Beispiel (Badeplatz am Samstag nach 18 Uhr):** Während der Betriebszeit ist 19.00 Uhr erlaubt, sonst nicht. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } samstag (Uhrzeit.um 19 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := false } samstag (Uhrzeit.um 19 0)
    = Wertung.offen := by decide

/-- **Beispiel (Fassungsbeginn):** Badeplatz am Mittwoch, dem 1. Juli 2026, nach § 2 Abs 2 erlaubt; 2014 sagt das Modell
    nichts. Die Anlage 1 zählt erst ab dem 26. November 2026. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2026, 7, 1⟩
    (Uhrzeit.um 21 30) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true } ⟨2014, 7, 1⟩
    (Uhrzeit.um 21 30) = Wertung.offen := by decide

example : offenhalten { beispielLaden with anlage1 := true } ⟨2026, 11, 22⟩ (Uhrzeit.um 10 0) = Wertung.offen := by
  decide

/-- **Beispiel (Feiertag am Samstag, 15. August 2037):** Süßwaren (§ 2 Abs 4, nur Werktage) sind `offen`. -/
example : offenhalten { beispielLaden with ort := .suesswaren, feiertag := true } ⟨2037, 8, 15⟩
    (Uhrzeit.um 19 0) = Wertung.offen := by decide

/-- **Beispiel (Feiertag am Samstag, 15. August 2037):** Die Samstagsregel des Badeplatzes (§ 3 Abs 1) gilt weiter. -/
example : offenhalten { beispielLaden with ort := .badeplatz, inBetriebszeit := true, feiertag := true } ⟨2037, 8, 15⟩
    (Uhrzeit.um 19 0) = Wertung.ja := by decide

/-- **Beispiel (Campingplatz und Wallfahrtsort am Samstag):** bis 19.30 bzw. 19.00 Uhr. -/
example : offenhalten { beispielLaden with ort := .campingplatz } samstag (Uhrzeit.um 19 30) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .campingplatz } samstag (Uhrzeit.um 19 31) = Wertung.offen := by
  decide

example : offenhalten { beispielLaden with ort := .wallfahrtsort } samstag (Uhrzeit.um 19 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .wallfahrtsort } samstag (Uhrzeit.um 19 1) = Wertung.offen := by
  decide

/-- **Beispiel (Krankenhaus, Prater, Fest):** -/
example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } samstag (Uhrzeit.um 19 30) = Wertung.ja := by
  decide

example : offenhalten { beispielLaden with ort := .prater, inBetriebszeit := true } montag (Uhrzeit.um 22 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with festRahmen := true } montag (Uhrzeit.um 23 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with festRahmen := true } montag (Uhrzeit.um 23 1) = Wertung.offen := by decide

/-- **Beispiel (Naturblumen am Sonntag):** bis 12.00 Uhr. -/
example : offenhalten { beispielLaden with ort := .naturblumen } sonntag (Uhrzeit.um 12 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .naturblumen } sonntag (Uhrzeit.um 12 1) = Wertung.offen := by decide

/-- `ausgabe` gibt nur `ja` oder `offen` (ausgewiesen). -/
theorem ausgabe_ne_nein (b : Bool) : ausgabe b ≠ Wertung.nein := by cases b <;> decide

/-- **Satz (Schweigen ist nicht nein):** Beim Offenhalten gibt das Modell nie `nein` aus. -/
theorem nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten
  repeat' split
  all_goals first | exact ausgabe_ne_nein _ | decide

end AustrianLawLean.NOeOeffnV
