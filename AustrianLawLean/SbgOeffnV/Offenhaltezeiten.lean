import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburg: Öffnungszeitenverordnung 2008 (§§ 2 bis 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). Öffnungszeitenverordnung 2008 (Salzburg), LGBl. Nr. 109/2007,
zuletzt geändert durch LGBl. Nr. 42/2023 (RIS-Kopf: 26. 6. 2023), Gesetzesnummer 20000537. Dokumentnummern: § 1 (`LSB40008998`),
§ 2 (`LSB40008999`), § 3 (`LSB40011949`), § 4 (`LSB40013703`), § 5 (`LSB40009002`), § 6 (`LSB40009003`), § 7 (`LSB40024702`),
§ 8 (`LSB40027245`), § 9 (`LSB40015998`), § 14 (`LSB40027246`) (In- und Außerkrafttreten). Die Verordnung stützt sich auf
§§ 4a und 5 Abs 2 und 3 des Öffnungszeitengesetzes 2003 (ÖZG).

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2008 (§ 14 Abs 1). Für frühere Stichtage sagt das Modell nichts (`offen`). Spätere
Fassungen: § 3 steht im RIS in der Fassung vom 4. November 2010 (LGBl. Nr. 77/2010), die Veranstaltungsregel zählt ab
diesem Tag; § 4 Abs 1 (Messen) seit 1. Juni 2012 (§ 14 Abs 5); §§ 7 Abs 1, 8 Abs 1 und 9 seit 22. Februar 2014 (§ 14
Abs 6). § 7 Abs 3 und § 8 Abs 3 (Ortslisten) wurden mehrfach geändert, zuletzt mit LGBl. Nr. 42/2023; die Listen sind
Eingaben. § 7 Abs 4 (LGBl. Nr. 8/2021) trat mit dem Tag nach der Kundmachung in Kraft und
mit Ablauf des 30. April 2021 außer Kraft (§ 14 Abs 10); sein Inhalt ist nicht gelesen, das Modell gibt für Wintersportorte vom
1. Jänner bis 30. April 2021 `offen`. Frühere Fassungen sind nicht gelesen.

## Zitate

* **§ 2 Abs 1 Sbg:** „Verkaufsstellen (§ 1) dürfen, soweit im Folgenden nicht anderes bestimmt ist, offen gehalten werden:
  1. an Montagen bis Freitagen von 6:00 bis 21:00 Uhr, 2. an Samstagen von 6:00 bis 18:00 Uhr.“
* **§ 2 Abs 2 Sbg:** „Bäckereibetriebe dürfen ab 5:30 Uhr offen gehalten werden.“
* **§ 2 Abs 3 Sbg** (Auszug): „Folgende Verkaufsstellen dürfen an Samstagen, die Werktage sind, bis 20:00 Uhr offen
  gehalten werden: 1. Verkaufsstellen für Süßwaren, Naturblumen, Obst […] im Gelände oder beim Eingang von Krankenanstalten;
  2. […] auf Camping- und Badeplätzen in der Zeit, während der diese Einrichtungen besucht werden; 3. […] im Gelände von
  pratermäßigen Veranstaltungen in der Zeit, während der solche Veranstaltungen besucht werden.“
* **§ 3 Abs 1 Sbg** (Auszug): „Aus Anlass von Orts(teil)- oder Straßenfesten […] in historischen Orts- oder Stadtkernen …
  dürfen die im Gebiet der Veranstaltung gelegenen Verkaufsstellen an höchstens 12 Werktagen im Kalenderjahr, ausgenommen
  Samstage, und innerhalb einer Kalenderwoche an höchstens zwei aufeinander folgenden Werktagen bis 23:00 Uhr offen
  gehalten werden.“
* **§ 4 Abs 1 Z 4 und 5 Sbg:** Verkaufsstellen im Rahmen von Publikumsmessen an Samstagen während der Sommerzeit bis 19:00
  Uhr; Antiquitätenmessen an Samstagen bis 22:00 Uhr.
* **§ 5 Abs 1 Sbg:** „Fällt der 24. Dezember auf einen Werktag, dürfen offen gehalten werden: 1. Verkaufsstellen, soweit sie
  nicht unter Z 2 oder 3 fallen, von 6:00 bis 14:00 Uhr, 2. Verkaufsstellen für Süßwaren und Naturblumen von 6:00 bis
  18:00 Uhr, 3. Verkaufsstellen für Christbäume von 6:00 bis 20:00 Uhr.“
* **§ 5 Abs 2 Sbg:** „Fällt der 31. Dezember auf einen Werktag, dürfen offen gehalten werden: 1. Verkaufsstellen, soweit sie
  nicht unter Z 2 oder 3 fallen, von 6:00 bis 17:00 Uhr, 2. Verkaufsstellen für Lebensmittel von 6:00 bis 18:00 Uhr,
  3. Verkaufsstellen für Süßwaren, Naturblumen und Silversterartikel von 6:00 bis 20:00 Uhr.“
* **§ 6 Abs 1 Sbg:** „In der Stadt Salzburg dürfen Verkaufsstellen, 1. die innerhalb des Gebietes der Schutzzonen I und II …
  gelegen sind …, an einem Werktag in der Kalenderwoche, ausgenommen an Samstagen, bis 22:00 Uhr offen gehalten werden.“
* **§ 7 Abs 1 Sbg** (Auszug): „An Sonn- und Feiertagen dürfen während der Wintersaison in den im Abs 3 genannten
  Wintersportorten offen gehalten werden: 1. Verkaufsstellen für Sportartikel oder Sportbekleidung […] in der Zeit zwischen
  8:00 bis 18:00 Uhr; 2. Verkaufsstellen für Lebensmittel, Reiseandenken […] in der Zeit zwischen 8:00 bis 18:00 Uhr bis zu
  vier Stunden.“
* **§ 7 Abs 2 Sbg:** „Die Wintersaison dauert vom 1. Dezember bis (einschließlich) 30. April.“
* **§ 8 Abs 1 und 2 Sbg:** Sommersaisonorte an Sonn- und Feiertagen; Sportartikel 9:00 bis 19:00 Uhr; Lebensmittel,
  Reiseandenken u. a. 9:00 bis 19:00 Uhr bis zu vier Stunden; die Sommersaison dauert vom 15. Juni bis 15. September.
* **§ 9 Abs 1 und 2 Sbg:** In der Stadt Salzburg Innenstadtverkaufsstellen an Sonn- und Feiertagen von 8:00 bis 18:00 Uhr bis
  zu vier Stunden (Abs 1, Lebensmittel u. a.) bzw. ohne Stundenbegrenzung (Abs 2, nur Reiseandenken, Ansichtskarten,
  Kunstgegenstände).

## Lesarten

* **Erweiterung und Grundregel:** § 2 Abs 1 setzt die allgemeinen Zeiten (Montag bis Freitag 6 bis 21 Uhr, Samstag 6 bis
  18 Uhr). Sie stimmen mit dem Bundesrecht überein (§ 4 Abs 1 ÖZG). Das Modell gibt sie als `ja` aus. Außerhalb `offen`.
  Ein `nein` gibt die Verordnung nicht aus.
* **Werktag und Feiertag (Lesart):** Ein Feiertag ist kein Werktag; die Eingabe `feiertag` trägt die Tatsache.
* **„Bis zu vier Stunden“ (§ 7, § 8, § 9 Abs 1):** Die Dauer des Tages ist eine Eingabe (`dauerMinuten`). Das Modell
  prüft nur, dass sie höchstens 240 Minuten beträgt; die Lage innerhalb des Zeitraums bleibt die Grenze der Zeit.
* **Wintersport- und Sommersaisonorte, Innenstadt:** Die Gemeinden der Listen und die Schutzzonen sind Tatsachen der
  Eingabe (`winterListe`, `sommerListe`, `schutzzone`), nicht aus dem Gesetz gelesen.
* **§ 6 Abs 1 Woche:** Die Kalenderwoche ist Tatsache der Eingabe (`wocheGenutzt`).

## Nicht modelliert

* Das Bundesrecht dazu (§§ 3 bis 6 ÖZG, auch der 24. und 31. Dezember) rechnet `OeZG.Offenhaltezeiten`; dieses Modul sagt nur, was die Landesverordnung erlaubt.
* **§ 1 Abs 4 (Automaten, Gastgewerbe, Konditorgewerbe, Tankstellen, Kasernen, Marktverkehr):** von der Verordnung ausgenommen;
  das Modell setzt eine erfasste Verkaufsstelle voraus.
* **§ 2 Abs 4 (72 Stunden je Kalenderwoche):** nicht modelliert.
* **§ 3 Abs 4 (18 Werktage in den Orten des § 7 Abs 3 und § 8 Abs 3) und Abs 5 (Events):** Die Eingabe `veranstaltungRahmen`
  trägt, ob das Fest innerhalb der erlaubten Anzahl liegt; das Modell zählt nicht.
* **§ 4 Abs 1 Z 1 (Bahnhöfe, Flughäfen, Zollfreiläden nach Verkehrszeiten, 80 m²), Z 1a (Hauptbahnhof Salzburg: an
  Werktagen bis 23.00 Uhr und an Sonn- und Feiertagen von 8.00 bis 23.00 Uhr, bis 385 m²; sonst 80 m²), Z 2 (Theater,
  Museen u. a. während der Bedienung) und Z 3 (Zollfreiläden):** nicht modelliert, weil die Flächengrenzen und die
  Verkehrszeiten Tatsachen sind, die hier fehlen. Das Modell gibt dort `offen`.
* **§ 7 Abs 3 und § 8 Abs 3 (Listen der Gemeinden):** Die Listen sind als Eingabe gelesen, nicht als Gemeindeprüfung.
* **§ 10 (Beschäftigung), § 12 (Strafe), § 11 (Straßenhandel):** nicht Offenhalten; nicht modelliert.

## Befunde

* Am Sonntag gibt die Verordnung nur Ausnahmen an bestimmten Orten und Saisonen; allgemeine Läden bleiben in diesem Modell
  `offen`.
* Bei „bis zu vier Stunden“ prüft das Modell das Zeitfenster und die Dauer der Öffnung an diesem Tag.
* Beim Offenhalten gibt das Modell nie `nein` aus (`nie_nein`).
-/

-- Modultabelle: §§ 2 bis 9 Salzburger Öffnungszeitenverordnung 2008 (Zeiten je Ort und Tag) | `nie_nein`

namespace AustrianLawLean.SbgOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verkaufsstellen und Orte, auf die die Verordnung Zeiten knüpft. -/
inductive Ort where
  /-- Sonstige Verkaufsstelle. -/
  | allgemein
  /-- Bäckereibetrieb (§ 2 Abs 2). -/
  | baeckerei
  /-- Süßwaren, Naturblumen oder Obst am Gelände oder Eingang von Krankenanstalten (§ 2 Abs 3 Z 1). -/
  | krankenhausGelaende
  /-- Camping- oder Badeplatz (§ 2 Abs 3 Z 2). -/
  | campingBadeplatz
  /-- Prater- oder ähnliche Veranstaltung (§ 2 Abs 3 Z 3). -/
  | praterVeranstaltung
  /-- Verkaufsstelle für Süßwaren und Naturblumen am 24. und 31. Dezember (§ 5). -/
  | suessNaturFeiertag
  /-- Silvesterartikel am 31. Dezember (§ 5 Abs 2 Z 3). -/
  | silvesterartikel
  /-- Christbäume am 24. Dezember (§ 5 Abs 1 Z 3). -/
  | christbaum
  /-- Lebensmittel am 31. Dezember (§ 5 Abs 2 Z 2). -/
  | lebensmittel
  /-- Publikumsmesse am Samstag in der Sommerzeit (§ 4 Abs 1 Z 4). -/
  | publikumsmesse
  /-- Antiquitätenmesse am Samstag (§ 4 Abs 1 Z 5). -/
  | antiquitaetenmesse
  /-- Sportartikel im Wintersportort (§ 7 Abs 1 Z 1). -/
  | wintersportSport
  /-- Lebensmittel und Reiseandenken im Wintersportort (§ 7 Abs 1 Z 2). -/
  | wintersportLebensmittel
  /-- Sportartikel im Sommersaisonort (§ 8 Abs 1 Z 1). -/
  | sommersaisonSport
  /-- Lebensmittel und Reiseandenken im Sommersaisonort (§ 8 Abs 1 Z 2). -/
  | sommersaisonLebensmittel
  /-- Innenstadt der Stadt Salzburg, Lebensmittel u. a. (§ 9 Abs 1). -/
  | innenstadtLebensmittel
  /-- Innenstadt der Stadt Salzburg, nur Reiseandenken und Kunst (§ 9 Abs 2). -/
  | innenstadtReiseandenken
  deriving DecidableEq, Repr

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle oder des Ortes. -/
  ort : Ort
  /-- Gesetzlicher Feiertag (Werktag: nicht Feiertag). -/
  feiertag : Bool
  /-- Der Ort steht in der Liste der Wintersportorte (§ 7 Abs 3). -/
  winterListe : Bool
  /-- Der Ort steht in der Liste der Sommersaisonorte (§ 8 Abs 3). -/
  sommerListe : Bool
  /-- Die Verkaufsstelle liegt in den Schutzzonen I oder II der Stadt Salzburg oder an deren Grenze (§ 6 Abs 1). -/
  schutzzone : Bool
  /-- In dieser Kalenderwoche wurde schon nach § 3 offen gehalten oder die Ausnahme des § 6 genutzt. -/
  wocheGenutzt : Bool
  /-- Die Veranstaltung (§ 3) liegt innerhalb der erlaubten Zahl von Tagen. -/
  veranstaltungRahmen : Bool
  /-- Die Betriebs- oder Veranstaltungszeit (Camping, Prater) läuft gerade. -/
  zeitlaufend : Bool
  /-- Die Sommerzeit nach dem Zeitzählungsgesetz (Messen am Samstag bis 19.00 Uhr). -/
  sommerzeit : Bool
  /-- Öffnungsdauer des Tages in Minuten (für „bis zu vier Stunden“). -/
  dauerMinuten : Nat

/-- Monat und Tag als Zahl `MMTT` (1. Mai ist 501), damit Zeiträume über den Jahreswechsel einfach sind. -/
def mmtt (d : Datum) : Nat := d.monat * 100 + d.tag

/-- Liegt der Tag im Zeitraum von `von` bis `bis` (beide eingeschlossen, MMTT)? -/
def imZeitraum (d : Datum) (von bis : Nat) : Bool :=
  decide (von ≤ mmtt d ∧ mmtt d ≤ bis)

/-- Die Verordnung gilt seit 1. Jänner 2008 (§ 14 Abs 1). -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2008, 1, 1⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn sie gilt, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- § 2 Abs 1 und 2: Montag bis Freitag von 6.00 bis 21.00 Uhr, Samstag von 6.00 bis 18.00 Uhr; Bäckerei ab 5.30 Uhr. -/
def allgemeinWerktag (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  let beginn := if l.ort == .baeckerei then Uhrzeit.um 5 30 else Uhrzeit.um 6 0
  if stichtag.wochentag == 5 then Uhrzeit.zwischen beginn (Uhrzeit.um 18 0) t
  else Uhrzeit.zwischen beginn (Uhrzeit.um 21 0) t

/-- Der 24. und der 31. Dezember: § 5 regelt diese Tage abschließend (Lesart: Spezialregel vor § 2). -/
def sonderTag (stichtag : Datum) : Bool :=
  stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31)

/-- § 5 (24. und 31. Dezember, Werktag): Z 2 und Z 3 (Süßwaren, Naturblumen, Christbäume, am 31. Lebensmittel und
    Silvesterartikel) vor Z 1
    (alle übrigen Verkaufsstellen). -/
def sonderZeit (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  if stichtag.tag == 24 then
    (if l.ort == .suessNaturFeiertag then Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) t
     else if l.ort == .christbaum then Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) t
     else Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 14 0) t)
  else
    (if l.ort == .suessNaturFeiertag || l.ort == .silvesterartikel then
       Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 20 0) t
     else if l.ort == .lebensmittel then Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 18 0) t
     else Uhrzeit.zwischen (Uhrzeit.um 6 0) (Uhrzeit.um 17 0) t)

/-- Werktag Montag bis Samstag, nicht am 24. und 31. Dezember: § 2 Abs 1 und 2, § 2 Abs 3 (Samstag bis 20.00 Uhr),
    § 3 Abs 1 (Fest bis 23.00 Uhr, nicht am Samstag), § 4 Abs 1 Z 4 und 5 (Messen am Samstag), § 6 (Schutzzone bis
    22.00 Uhr einmal in der Woche, nicht am Samstag). -/
def allgemeinErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  allgemeinWerktag l stichtag t
    || (stichtag.wochentag == 5 && l.ort == .krankenhausGelaende && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 0) t)
    || (stichtag.wochentag == 5 && l.ort == .campingBadeplatz && l.zeitlaufend
          && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 0) t)
    || (stichtag.wochentag == 5 && l.ort == .praterVeranstaltung && l.zeitlaufend
          && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 20 0) t)
    || (stichtag.wochentag == 5 && l.ort == .publikumsmesse && l.sommerzeit && Datum.le ⟨2012, 6, 1⟩ stichtag
          && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) t)
    || (stichtag.wochentag == 5 && l.ort == .antiquitaetenmesse && Datum.le ⟨2012, 6, 1⟩ stichtag && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 22 0) t)
    || (stichtag.wochentag != 5 && Datum.le ⟨2010, 11, 4⟩ stichtag && l.veranstaltungRahmen
          && Uhrzeit.zwischen (Uhrzeit.um 21 1) (Uhrzeit.um 23 0) t)
    || (stichtag.wochentag != 5 && l.schutzzone && !l.wocheGenutzt
          && Uhrzeit.zwischen (Uhrzeit.um 21 1) (Uhrzeit.um 22 0) t)

/-- Werktag (Montag bis Samstag, kein Feiertag): je nach Tag die Regeln von § 5 oder die allgemeinen Regeln. -/
def werktagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && !l.feiertag && decide (stichtag.wochentag ≤ 5)
    && (if sonderTag stichtag then sonderZeit l stichtag t else allgemeinErlaubt l stichtag t)

/-- § 7 Abs 1 in der modellierten Fassung: ab 22. Februar 2014 (§ 14 Abs 6), ohne 1. Jänner bis 30. April 2021 (der nicht gelesene
    § 7 Abs 4, § 14 Abs 10). -/
def giltWinter (stichtag : Datum) : Bool :=
  Datum.le ⟨2014, 2, 22⟩ stichtag && !(Datum.le ⟨2021, 1, 1⟩ stichtag && Datum.le stichtag ⟨2021, 4, 30⟩)

/-- Sonn- und Feiertag: § 7 (Wintersport), § 8 (Sommersaison), § 9 (Innenstadt). Die Begrenzung „bis zu vier Stunden“
    prüft die Eingabe `dauerMinuten`. -/
def sonnFeiertagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && (l.feiertag || stichtag.wochentag == 6) &&
    (match l.ort with
     | .wintersportSport =>
         giltWinter stichtag && l.winterListe && (imZeitraum stichtag 1201 1231 || imZeitraum stichtag 101 430)
           && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .wintersportLebensmittel =>
         giltWinter stichtag && l.winterListe && (imZeitraum stichtag 1201 1231 || imZeitraum stichtag 101 430)
           && l.dauerMinuten ≤ 240 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sommersaisonSport =>
         Datum.le ⟨2014, 2, 22⟩ stichtag && l.sommerListe && imZeitraum stichtag 615 915
           && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) t
     | .sommersaisonLebensmittel =>
         Datum.le ⟨2014, 2, 22⟩ stichtag && l.sommerListe && imZeitraum stichtag 615 915 && l.dauerMinuten ≤ 240
           && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 19 0) t
     | .innenstadtLebensmittel =>
         Datum.le ⟨2014, 2, 22⟩ stichtag && l.schutzzone && l.dauerMinuten ≤ 240 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .innenstadtReiseandenken => Datum.le ⟨2014, 2, 22⟩ stichtag && l.schutzzone && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | _ => false)

/-- Offenhalten nach dieser Verordnung: `ja`, wenn eine Regel der Verordnung die Zeit erlaubt, sonst `offen`. -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if l.feiertag || stichtag.wochentag == 6 then ausgabe (sonnFeiertagErlaubt l stichtag t)
  else ausgabe (werktagErlaubt l stichtag t)

/-! ## Beispiele und Sätze -/

/-- Ein allgemeiner Laden in der Stadt außerhalb der Schutzzonen. -/
def beispielLaden : Lage :=
  { ort := .allgemein, feiertag := false, winterListe := false, sommerListe := false, schutzzone := false, wocheGenutzt := false,
    veranstaltungRahmen := false, zeitlaufend := false, sommerzeit := false, dauerMinuten := 0 }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 19. Dezember 2026. -/
def samstag : Datum := ⟨2026, 12, 19⟩

/-- Sonntag, 20. Dezember 2026. -/
def sonntag : Datum := ⟨2026, 12, 20⟩

/-- Samstag, 20. Juni 2026. -/
def samstagSommer : Datum := ⟨2026, 6, 20⟩

/-- **Satz (Allgemeine Zeit):** Montag bis 21.00 Uhr erlaubt, 21.01 Uhr nicht (ohne Ausnahme). -/
example : offenhalten beispielLaden montag (Uhrzeit.um 21 0) = Wertung.ja := by decide

example : offenhalten beispielLaden montag (Uhrzeit.um 21 1) = Wertung.offen := by decide

/-- **Beispiel (Samstag):** 18.00 Uhr erlaubt, 18.01 Uhr nicht. -/
example : offenhalten beispielLaden samstag (Uhrzeit.um 18 0) = Wertung.ja := by decide

example : offenhalten beispielLaden samstag (Uhrzeit.um 18 1) = Wertung.offen := by decide

/-- **Beispiel (Bäckerei):** Ab 5.30 Uhr am Werktag. -/
example : offenhalten { beispielLaden with ort := .baeckerei } montag (Uhrzeit.um 5 30) = Wertung.ja := by decide

/-- **Beispiel (Schutzzone, einmal in der Woche):** Montag 21.30 Uhr erlaubt, wenn die Woche frei ist. -/
example : offenhalten { beispielLaden with schutzzone := true } montag (Uhrzeit.um 21 30) = Wertung.ja := by decide

example : offenhalten { beispielLaden with schutzzone := true, wocheGenutzt := true } montag (Uhrzeit.um 21 30)
    = Wertung.offen := by decide

/-- **Beispiel (Wintersport, vier Stunden):** Sonntag im Dezember bis 18.00 Uhr erlaubt, bei mehr als vier Stunden
    Öffnung nicht. -/
example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, dauerMinuten := 240 } sonntag (Uhrzeit.um 10 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .wintersportLebensmittel, winterListe := true, dauerMinuten := 241 } sonntag (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (Ende der Wintersaison):** Am Sonntag, dem 26. April, ist die Saison noch offen (§ 7 Abs 2); am Sonntag, dem 3. Mai, gilt die Regel nicht mehr. -/
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true }
    ⟨2026, 4, 26⟩ (Uhrzeit.um 10 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true }
    ⟨2026, 5, 3⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (Winter 2021):** Am Sonntag, dem 7. Februar 2021, `offen` (§ 7 Abs 4 nicht gelesen); am 6. Februar 2022 erlaubt. -/
example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true }
    ⟨2021, 2, 7⟩ (Uhrzeit.um 10 0) = Wertung.offen := by decide

example : offenhalten { beispielLaden with ort := .wintersportSport, winterListe := true }
    ⟨2022, 2, 6⟩ (Uhrzeit.um 10 0) = Wertung.ja := by decide

/-- **Beispiel (24. Dezember, § 5):** Ein Werktag: Allgemeine Läden bis 14.00 Uhr, danach nichts (nicht 21.00 Uhr). -/
example : offenhalten beispielLaden ⟨2026, 12, 24⟩ (Uhrzeit.um 14 0) = Wertung.ja := by decide

example : offenhalten beispielLaden ⟨2026, 12, 24⟩ (Uhrzeit.um 19 0) = Wertung.offen := by decide

/-- **Beispiel (Sommersaison):** Am Sonntag im Juli 9.00 bis 19.00 Uhr in einem Ort der Liste. -/
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true }
    ⟨2026, 7, 5⟩ (Uhrzeit.um 9 0) = Wertung.ja := by decide

/-- **Beispiel (Innenstadt, Stichtag):** Sonntag 8.00 Uhr erlaubt; 2010 nicht (§ 14 Abs 6 datiert § 9 auf 22. 2. 2014). -/
example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } sonntag (Uhrzeit.um 8 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } ⟨2010, 6, 6⟩ (Uhrzeit.um 10 0)
    = Wertung.offen := by decide

/-- **Beispiel (Innenstadt):** Sonntag 18.00 Uhr erlaubt, 18.01 Uhr `offen`. -/
example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } sonntag (Uhrzeit.um 18 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .innenstadtReiseandenken, schutzzone := true } sonntag (Uhrzeit.um 18 1)
    = Wertung.offen := by decide

/-- **Beispiel (Ortslisten):** Die Sommerliste hilft im Winter nicht. -/
example : offenhalten { beispielLaden with ort := .wintersportSport, sommerListe := true } sonntag (Uhrzeit.um 10 0)
    = Wertung.offen := by decide

/-- **Beispiel (Sommersaison, Ende):** 15. September 2024 (Sonntag) erlaubt, 22. September nicht. -/
example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2024, 9, 15⟩
    (Uhrzeit.um 9 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .sommersaisonSport, sommerListe := true } ⟨2024, 9, 22⟩
    (Uhrzeit.um 9 0) = Wertung.offen := by decide

/-- **Beispiel (31. Dezember 2026):** allgemein bis 17.00, Lebensmittel bis 18.00, Silvesterartikel bis 20.00 Uhr. -/
example : offenhalten beispielLaden ⟨2026, 12, 31⟩ (Uhrzeit.um 17 0) = Wertung.ja := by decide

example : offenhalten beispielLaden ⟨2026, 12, 31⟩ (Uhrzeit.um 17 1) = Wertung.offen := by decide

example : offenhalten { beispielLaden with ort := .lebensmittel } ⟨2026, 12, 31⟩ (Uhrzeit.um 18 0) = Wertung.ja := by
  decide

example : offenhalten { beispielLaden with ort := .silvesterartikel } ⟨2026, 12, 31⟩ (Uhrzeit.um 20 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .christbaum } ⟨2026, 12, 24⟩ (Uhrzeit.um 20 0) = Wertung.ja := by
  decide

/-- **Beispiel (Krankenhaus, Messen, Veranstaltung):** -/
example : offenhalten { beispielLaden with ort := .krankenhausGelaende } samstag (Uhrzeit.um 20 0) = Wertung.ja := by
  decide

example : offenhalten { beispielLaden with ort := .antiquitaetenmesse } samstag (Uhrzeit.um 22 0) = Wertung.ja := by
  decide

example : offenhalten { beispielLaden with ort := .publikumsmesse, sommerzeit := true } samstagSommer
    (Uhrzeit.um 19 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with veranstaltungRahmen := true } ⟨2013, 6, 3⟩ (Uhrzeit.um 22 0)
    = Wertung.ja := by decide

/-- **Beispiel (Sonntag, allgemeiner Laden):** Die Verordnung erlaubt nichts; `offen`. -/
example : offenhalten beispielLaden sonntag (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- `ausgabe` gibt nur `ja` oder `offen` (ausgewiesen). -/
theorem ausgabe_ne_nein (b : Bool) : ausgabe b ≠ Wertung.nein := by cases b <;> decide

/-- **Satz (Schweigen ist nicht nein):** Beim Offenhalten gibt das Modell nie `nein` aus. -/
theorem nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten
  repeat' split
  all_goals first | exact ausgabe_ne_nein _ | decide

end AustrianLawLean.SbgOeffnV
