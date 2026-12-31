import AustrianLawLean.WeinG.Hoechstmenge

/-!
# Weingesetz 2009: Landwein, Qualitätswein, Kabinett und Prädikatsweine (§§ 9 bis 11)

RIS, Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung am 31. Dezember 2026.
Fassung: § 9 (`NOR40181264`), § 10 (`NOR40254625`), § 11 (`NOR40181266`), Weingesetz 2009 (Gesetzesnummer `20006524`).

## Geltungsbeginn

§ 9 und § 11 gelten in dieser Fassung ab 14. Juni 2016. § 10 wurde danach am 13. Juni 2019 und am 21. Juli 2023
neu gefasst (`NOR40214529`, `NOR40254625`); Abs 1 und 5 blieben gleich, die Änderungen liegen in Abs 7 (DAC).

Alle Prüfungen geben für einen Stichtag vor dem 14. Juni 2016 `nichtGeprueft` aus: frühere Fassungen rechnet das Modell
nicht (`weing_vor_fassungsbeginn`). Gelesen sind sie (§ 9: `NOR40111446`, `NOR40125922`; § 10: `NOR40111447`, `NOR40181265`;
§ 11: `NOR40111448`, `NOR40125923`): Die Fassung von 2009 verlangte bei Landwein noch keine 8,5 % vol (seit 2011); § 10
Abs 1 lautete seit 2009 wie heute, § 10 Abs 5 verlangte 2009 höchstens 9 g/l Zucker ohne Säurebedingung und höchstens
13 % vol Gesamtalkohol; § 11 kannte bis 13. Juni 2016 eine eigene Stufe ‚Ausbruch‘ (Z 4), und Abs 3
betraf die Abgabe an den Verbraucher (1. Jänner und 1. Mai) statt der Einreichung zur Prüfnummer.

## Einheiten

Mostgewicht in Zehntel Grad KMW (19° KMW = 190), Alkoholgehalt in Zehntel % vol (8,5 % = 85), Säure- und Zuckergehalt
in Zehntel Gramm je Liter (4 g/l = 40).

## Was der Text sagt

§ 9 Abs 1: Wein darf unter der Bezeichnung „Landwein“ in Verkehr gebracht werden, wenn sieben Voraussetzungen erfüllt
sind, unter anderem „der Saft der Weintrauben ein Mostgewicht von mindestens 14° KMW aufgewiesen hat und der
vorhandene Alkoholgehalt mindestens 8,5% vol beträgt“ und „der als Weinsäure berechnete Gesamtsäuregehalt mindestens 4
g je Liter beträgt“.

§ 10 Abs 1: für „Qualitätswein“ unter anderem „der Saft der Trauben ein Mostgewicht von mindestens 15° KMW aufgewiesen
hat“ und „der vorhandene Alkoholgehalt mindestens 9,0% vol, bei Prädikatswein mindestens 5,0% vol., beträgt“.

§ 10 Abs 5 (Kabinett): mindestens 17° KMW, keine Anreicherung, keine Süßung, höchstens 12,9 % vol und „der Gehalt an
unvergorenem Zucker höchstens 4 g je Liter beträgt, oder 9 g je Liter, sofern der in Gramm je Liter ausgedrückte
Gesamtsäuregehalt höchstens um 2 g je Liter niedriger ist als der Restzuckergehalt“.

§ 11 Abs 1: Spätlese ab 19° KMW, Auslese ab 21°, Beerenauslese ab 25°, Trockenbeerenauslese ab 30°, Eiswein ab 25°,
Strohwein oder Schilfwein ab 25° nach mindestens drei Monaten Lagerung.

## Annahmen (Lesarten)

* **Eingaben:** Eigenschaften, die Verkostung oder Herkunft verlangen (Eigenart, sensorische Prüfung, Fehlerfreiheit,
  Herkunft aus einer Region oder einem Gebiet, Qualitätsweinrebsorten), sind `Wertung` oder `Bool`-Eingaben; das Modell
  prüft keine Trauben.
* **Hektarhöchstmenge:** Ergebnis von `WeinG.Hoechstmenge.pruefen`. `ueberschritten` steht entgegen, `nichtGeprueft`
  lässt das Ergebnis offen.
* **Kabinett:** Kabinett ist Qualitätswein („Qualitätswein darf unter der Bezeichnung …“), deshalb gelten die
  Voraussetzungen des Abs 1 mit. „Höchstens um 2 g je Liter niedriger“ heißt: Zucker minus Säure höchstens 2 g/l; eine
  höhere Säure als der Zucker erfüllt das.
* **Auslese und Beerenauslese:** Auslese ist nach Z 2 Spätlese, verlangt also neben 21° die Merkmale der Spätlese (vollreif)
  und die Auslese der Beeren. Die Merkmale „vollreif“, „überreif oder edelfaul“, „gefroren“ und „sorgfältig
  ausgelesen“ sind eine gemeinsame Eingabe `lesemerkmale` je Stufe.
* **Flüchtige Säure:** Die Grenze von 2,4 g/l steht in Z 5 und nennt Beerenauslese, Eiswein, Ausbruch,
  Trockenbeerenauslese und Strohwein; sie ist hier für diese Stufen geprüft.
* **Keine zusätzliche Bezeichnung** (Eiswein: Z 1 bis 5 oder 7, Strohwein: Z 1 bis 6) wirkt in beide Richtungen; Eingabe
  `zweiteStufe`.
* **Erntejahr (§ 11 Abs 3):** `erntejahr` ist das Kalenderjahr der Ernte; bei einer Eisweinlese im Jänner liegt der
  Termin damit im Jahr darauf. Gegenlesart: Jahrgang der Trauben.
* **Prädikatswein-Alkohol:** Für Prädikatswein genügen 5,0 % vol (§ 10 Abs 1 Z 5).

## Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)

* **Strohwein und Satz 4:** Ob ein Wein, der die Lagerung oder das Mostgewicht verfehlt, als Qualitätswein in Verkehr
  darf, regelt § 11 Abs 1 Z 7 Satz 4 nur für unter 25° KMW und für „mehr als zwei, jedoch weniger als 3 Monaten“ unter
  30°. Für genau zwei Monate mit 25° bis unter 30° ist es kein Strohwein (Sätze 1 und 2), zum Qualitätswein sagt Satz 4
  nichts. Dieser Rückfall ist nicht modelliert.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 über den Reader (Justiz, Vwgh, Vfgh, Lvwg ab 2014; Norm „WeinG 2009 § 9“, „§ 10“ und
„§ 11“; dazu das Wort „Kabinettwein“ bei Vwgh und Lvwg): diese Abfragen ergaben keine
Entscheidung dazu. Die Wortsuche „Prüfnummer Wein“ ergab aber VwGH 21. 1. 2015, 2013/10/0090: Die Abweisung von Anträgen
auf Prüfnummer, weil die Proben nach der sensorischen Prüfung § 10 Abs 1 Z 4 nicht entsprachen, blieb bestehen; die
Fehlerbeschreibungen der Koster sind sachverständige Beschreibungen, keine rechtliche Beurteilung (Fassung BGBl. I
Nr. 111/2010). Das Modell führt die Eigenart als Eingabe.
Die Treffer beim VfGH (V 56/2024, G 161/2026) betreffen eine Verordnung zur Bezeichnung bzw. § 34 Abs 1. Ältere
Rechtssätze zum Weingesetz 1961 und 1985 werden nicht auf die heutige Fassung übertragen.

## Befunde

* Für Prädikatswein reichen 5,0 % vol Alkohol, sonst sind es 9,0 % (§ 10 Abs 1 Z 5, Satz `alkohol_grenzen`).
* Kabinett darf 9 g/l Restzucker haben, wenn die Säure mindestens 7 g/l beträgt; bei 6,9 g/l Säure ist 9 g/l zu viel
  (Satz `kabinett_zucker_saeure`).
* Unter 25° KMW ist Eiswein kein Eiswein, darf aber Qualitätswein sein (Satz `eiswein_unter_25`).

## Nicht modelliert

* DAC-Verordnungen mit eigenen Einreichterminen, teils später als § 11 Abs 3 (etwa Thermenregion 1. März bzw. 1. Juli,
  Eisenberg 1. Juni), und die Weinbezeichnungsverordnung (etwa Rotwein mit „Reserve“ erst ab 1. November).
* § 9 Abs 2 bis 6 (Begriff, Herkunftsregionen, Schriftgröße, Kontrolle, Verordnungen), § 10 Abs 2 bis 4 und 6 bis 10
  (Begriff, Prüfnummer siehe `WeinG.Pruefnummer`, Verordnungen, DAC, kleinere Einheiten, Behörden).
* § 8 (Wein ohne geschützte Angabe): nicht modelliert.
* § 11 Abs 1: „Ruster Ausbruch“ und das Verbot der Bezeichnung „Ausbruch“ bei anderen Weinen (Z 5), die
  Verschnittverbote (Z 6 und 7) und der Rückfall auf Qualitätswein beim Strohwein (Z 7 Satz 4).
* Die Grenzen der Behandlung, die neben den Bezeichnungsbedingungen gelten (§ 2 Abs 2): nach Anreicherung höchstens
  18 g/l Restzucker bei Qualitätswein und Landwein (§ 4 Abs 1), Süßung bis höchstens 15 g/l (§ 5 Abs 1), keine
  Anreicherung bei Kabinett und Prädikatswein (§ 4 Abs 3). Ebenso nicht geprüft: die Gesamtalkoholgrenzen nach
  Anreicherung (§ 4 Abs 2), höchstens 15 % vol Gesamtalkohol bei nicht angereichertem Wein und Landwein (§ 7 Abs 3
  letzter Satz) und das Verbot von Dimethyldicarbonat und von mehr als 15 mg/l Sorbinsäure bei Qualitätswein und
  Landwein (§ 3 Abs 1). `erfuellt` heißt nur: die hier gerechneten Bedingungen der §§ 9 bis 11.
* § 11 Abs 4 (Nachschau in Weingärten) und § 12 siehe `WeinG.Lese`.
* EU-Recht, auf das die Bestimmungen verweisen.

@nicht-modelliert 20006524/p9/abs2: Begriff und Herkunftsregionen; die Herkunft ist Eingabe `herkunft`
@nicht-modelliert 20006524/p9/abs3: Verbot kleinerer Einheiten und anderer Verkehrsbezeichnungen, Aufmachung
@nicht-modelliert 20006524/p9/abs4: Schriftgröße der Gemeindeangabe, Aufmachung
@nicht-modelliert 20006524/p9/abs5: Verordnungsermächtigung
@nicht-modelliert 20006524/p9/abs6: Behördenzuständigkeit
@nicht-modelliert 20006524/p10/abs2: Begriff, Herkunftsgebiete, Verordnungsermächtigung
@nicht-modelliert 20006524/p10/abs3: staatliche Prüfung vor Abgabe an Verbraucher: Prüfnummer (§ 25), hier nicht geprüft
@nicht-modelliert 20006524/p10/abs4: Sitzerfordernis und Zustellung des Bescheids
@nicht-modelliert 20006524/p10/abs6: Verordnung über Qualitätsweinrebsorten
@nicht-modelliert 20006524/p10/abs7: DAC: Bedingungen aus Verordnungen nach § 34
@nicht-modelliert 20006524/p10/abs8: kleinere geografische Einheiten, Verschnittregel
@nicht-modelliert 20006524/p10/abs9: Verordnungsermächtigung
@nicht-modelliert 20006524/p10/abs10: Behördenzuständigkeit
@nicht-modelliert 20006524/p11/abs4: Nachschaurecht der Weinaufsicht

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10 Abs 1 und 5, 11 Abs 1 bis 3 WeinG 2009 | `alkohol_grenzen`, `kabinett_zucker_saeure`, `eiswein_unter_25`

namespace AustrianLawLean.WeinG.Qualitaetsstufen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung von §§ 9 und 11; frühere Fassungen rechnet das Modell nicht. -/
def fassungBeginn : Datum := ⟨2016, 6, 14⟩

/-- Ergebnis einer Voraussetzungsprüfung nach §§ 9 bis 11. -/
inductive Pruefung where
  /-- Alle geprüften Voraussetzungen sind erfüllt. -/
  | erfuellt
  /-- Mindestens eine Voraussetzung fehlt. -/
  | nichtErfuellt
  /-- Keine Voraussetzung fehlt feststellbar, aber mindestens eine Wertung ist offen. -/
  | offen
  /-- Nicht geprüft: Stichtag vor der modellierten Fassung. -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- Feststehendes Fehlen schlägt offen: `zahlen` sind die Tatsachen, `wertungen` die Bewertungen. -/
def bewerte (zahlen : Bool) (wertungen : List Wertung) : Pruefung :=
  if !zahlen || wertungen.contains .nein then .nichtErfuellt
  else if wertungen.contains .offen then .offen
  else .erfuellt

/-- Ergebnis der Hektarhöchstmengenprüfung als Wertung für § 9 Abs 1 Z 6 und § 10 Abs 1 Z 7. -/
def mengeWertung : Hoechstmenge.Ergebnis → Wertung
  | .eingehalten => .ja
  | .ueberschritten => .nein
  | .nichtGeprueft => .offen

/-- Angaben zum Wein nach §§ 9 und 10 Abs 1. -/
structure Wein where
  /-- Mostgewicht des Safts in Zehntel Grad KMW. -/
  kmw : Nat
  /-- Vorhandener Alkoholgehalt in Zehntel % vol. -/
  alkohol : Nat
  /-- Gesamtsäure, als Weinsäure berechnet, in Zehntel g/l. -/
  saeure : Nat
  /-- Trauben aus einer einzigen Region (Landwein) bzw. einem einzigen Gebiet mit Herstellung in der Region oder einer
      angrenzenden (Qualitätswein). -/
  herkunft : Wertung
  /-- Ausschließlich Qualitätsweinrebsorten. -/
  qualitaetsrebsorten : Wertung
  /-- Typische Eigenart (bei Qualitätswein mit den Mindesterfordernissen der sensorischen Prüfung). -/
  eigenart : Wertung
  /-- Frei von Fehlern in Aussehen, Geruch und Geschmack. -/
  fehlerfrei : Wertung
  /-- Ergebnis der Hektarhöchstmengenprüfung. -/
  menge : Hoechstmenge.Ergebnis

/-- § 9 Abs 1: Darf der Wein als „Landwein“ in Verkehr gebracht werden?

@key 20006524/p9/abs1 -/
def landwein (stichtag : Datum) (w : Wein) : Pruefung :=
  if Datum.lt stichtag fassungBeginn then .nichtGeprueft
  else bewerte (decide (140 ≤ w.kmw) && decide (85 ≤ w.alkohol) && decide (40 ≤ w.saeure))
    [w.herkunft, w.qualitaetsrebsorten, w.eigenart, w.fehlerfrei, mengeWertung w.menge]

/-- § 10 Abs 1 Z 1 bis 8: Darf der Wein als „Qualitätswein“ in Verkehr gebracht werden? `praedikat` sagt, ob es um
    Prädikatswein geht (dann genügen 5,0 % vol).

@key 20006524/p10/abs1 -/
def qualitaetswein (stichtag : Datum) (praedikat : Bool) (w : Wein) : Pruefung :=
  if Datum.lt stichtag fassungBeginn then .nichtGeprueft
  else bewerte (decide (150 ≤ w.kmw) && decide ((if praedikat then 50 else 90) ≤ w.alkohol) && decide (40 ≤ w.saeure))
    [w.herkunft, w.qualitaetsrebsorten, w.eigenart, w.fehlerfrei, mengeWertung w.menge]

/-- Restzucker nach § 10 Abs 5 Z 3: höchstens 4 g/l, oder höchstens 9 g/l, wenn die Säure höchstens um 2 g/l niedriger
    ist als der Zucker.

@key 20006524/p10/abs5/z3 -/
def zuckerZulaessig (zucker saeure : Nat) : Bool :=
  decide (zucker ≤ 40) || (decide (zucker ≤ 90) && decide (zucker ≤ saeure + 20))

/-- Zusätzliche Angaben für Kabinett (§ 10 Abs 5). -/
structure KabinettAngaben where
  /-- Unvergorener Zucker in Zehntel g/l. -/
  zucker : Nat
  /-- Es hat eine Anreicherung stattgefunden. -/
  angereichert : Bool
  /-- Es hat eine Süßung stattgefunden. -/
  gesuesst : Bool

/-- § 10 Abs 5 mit Abs 1: Darf der Wein als „Kabinett“ in Verkehr gebracht werden?

@key 20006524/p10/abs5 -/
def kabinett (stichtag : Datum) (w : Wein) (k : KabinettAngaben) : Pruefung :=
  match qualitaetswein stichtag false w with
  | .nichtGeprueft => .nichtGeprueft
  | q =>
    if decide (170 ≤ w.kmw) && !k.angereichert && zuckerZulaessig k.zucker w.saeure && decide (w.alkohol ≤ 129)
        && !k.gesuesst then q
    else .nichtErfuellt

/-- Die Prädikatsstufen des § 11 Abs 1 (Z 4 ist aufgehoben; „Ausbruch“ steht in Z 5). -/
inductive Stufe where
  /-- Spätlese (Z 1). -/
  | spaetlese
  /-- Auslese (Z 2). -/
  | auslese
  /-- Beerenauslese (Z 3). -/
  | beerenauslese
  /-- Trockenbeerenauslese (Z 5). -/
  | trockenbeerenauslese
  /-- Eiswein (Z 6). -/
  | eiswein
  /-- Strohwein oder Schilfwein (Z 7). -/
  | strohwein
  deriving DecidableEq, Repr

/-- Mindestmostgewicht der Stufe in Zehntel Grad KMW; beim Strohwein für die Lagerung ab drei Monaten. -/
def mindestKmw : Stufe → Nat
  | .spaetlese => 190
  | .auslese => 210
  | .beerenauslese => 250
  | .trockenbeerenauslese => 300
  | .eiswein => 250
  | .strohwein => 250

/-- Stufen, für die § 11 Abs 1 Z 5 die flüchtige Säure auf 2,4 g/l begrenzt. -/
def fluechtigBegrenzt : Stufe → Bool
  | .spaetlese | .auslese => false
  | .beerenauslese | .trockenbeerenauslese | .eiswein | .strohwein => true

/-- Lagerung vor der Kelterung (Strohwein). -/
inductive Lagerung where
  /-- Weniger als zwei Monate. -/
  | unterZwei
  /-- Genau zwei Monate. -/
  | genauZwei
  /-- Mehr als zwei, weniger als drei Monate. -/
  | ueberZweiUnterDrei
  /-- Mindestens drei Monate. -/
  | abDrei
  deriving DecidableEq, Repr

/-- Lagerdauer aus dem Beginn der Lagerung und dem Tag der Kelterung; Monate nach `Datum.plusMonate`. -/
def lagerung (beginn kelterung : Datum) : Lagerung :=
  if Datum.le (Datum.plusMonate beginn 3) kelterung then .abDrei
  else if Datum.lt (Datum.plusMonate beginn 2) kelterung then .ueberZweiUnterDrei
  else if Datum.plusMonate beginn 2 = kelterung then .genauZwei
  else .unterZwei

/-- § 11 Abs 1 Z 7: Mostgewicht und Lagerdauer des Strohweins. Nach drei Monaten genügen 25°, nach mindestens zwei
    Monaten 30°.

@key 20006524/p11/abs1/z7 -/
def strohweinReif (dauer : Lagerung) (kmw : Nat) : Bool :=
  match dauer with
  | .abDrei => decide (250 ≤ kmw)
  | .ueberZweiUnterDrei | .genauZwei => decide (300 ≤ kmw)
  | .unterZwei => false

/-- Angaben zur Prädikatsstufe. -/
structure Praedikat where
  /-- Die Stufe, unter der der Wein in Verkehr kommen soll. -/
  stufe : Stufe
  /-- Lesemerkmale der Stufe (vollreif; sorgfältig ausgelesen; überreif oder edelfaul; gefroren bei Lese und
      Kelterung; Beeren zuckerreich). -/
  lesemerkmale : Wertung
  /-- Flüchtige Säure in Zehntel g/l. -/
  fluechtigeSaeure : Nat
  /-- Eine weitere angegebene Prädikatsbezeichnung (`none`: keine); neben oder als Eiswein und Strohwein verboten. -/
  zweiteStufe : Option Stufe
  /-- Lagerung beim Strohwein; bei anderen Stufen nicht gelesen. -/
  lagerung : Lagerung

/-- Messbare Grenzen einer Stufe: Mindestmostgewicht (beim Strohwein mit der Lagerung) und, wo Z 5 sie begrenzt, die
    flüchtige Säure. -/
def grenzenErfuellt (kmw : Nat) (p : Praedikat) (s : Stufe) : Bool :=
  (match s with
    | .strohwein => strohweinReif p.lagerung kmw
    | s => decide (mindestKmw s ≤ kmw)) &&
  (!fluechtigBegrenzt s || decide (p.fluechtigeSaeure ≤ 24))

/-- § 11 Abs 1: Erfüllt der Wein die Merkmale der Stufe? Z 6 und 7 schließen eine zweite Bezeichnung aus. Eine
    zulässige zweite Bezeichnung muss die Grenzen ihrer Stufe ebenfalls erfüllen (Abs 2 Z 1); `lesemerkmale` steht für
    die Lesemerkmale aller angegebenen Bezeichnungen.

@key 20006524/p11/abs1 -/
def stufeErfuellt (stichtag : Datum) (kmw : Nat) (p : Praedikat) : Pruefung :=
  if Datum.lt stichtag fassungBeginn then .nichtGeprueft
  else
    let zweitOk := match p.zweiteStufe with
      | none => true
      | some z => z == p.stufe || (p.stufe != .eiswein && p.stufe != .strohwein && z != .eiswein && z != .strohwein
          && grenzenErfuellt kmw p z)
    bewerte (grenzenErfuellt kmw p p.stufe && zweitOk) [p.lesemerkmale]

/-- Weitere Voraussetzungen des § 11 Abs 2 Z 2 bis 4. -/
structure Verkehr where
  /-- Mostwäger-Bestätigung nach § 12 Abs 6 ausgestellt. -/
  mostwaeger : Bool
  /-- Eine Süßung hat stattgefunden. -/
  gesuesst : Bool
  /-- Eine vorhandene Restsüße wurde nur durch Gärungsunterbrechung hergestellt (ohne Restsüße: `ja`). -/
  restsuesseNurDurchUnterbrechung : Wertung
  /-- Eine Anreicherung hat stattgefunden. -/
  angereichert : Bool

/-- § 11 Abs 2: Darf Qualitätswein als Prädikatswein oder unter der Bezeichnung der Stufe in Verkehr? Vorausgesetzt sind
    Qualitätswein (§ 10 Abs 1, ab 5,0 % vol), die Merkmale der Stufe (Abs 1) und Abs 2 Z 2 bis 4.

@key 20006524/p11/abs2 -/
def praedikatImVerkehr (stichtag : Datum) (w : Wein) (p : Praedikat) (v : Verkehr) : Pruefung :=
  match qualitaetswein stichtag true w, stufeErfuellt stichtag w.kmw p with
  | .nichtGeprueft, _ | _, .nichtGeprueft => .nichtGeprueft
  | .nichtErfuellt, _ | _, .nichtErfuellt => .nichtErfuellt
  | q, r =>
    if !v.mostwaeger || v.gesuesst || v.angereichert || v.restsuesseNurDurchUnterbrechung == .nein then .nichtErfuellt
    else if q == .offen || r == .offen || v.restsuesseNurDurchUnterbrechung == .offen then .offen
    else .erfuellt

/-- § 11 Abs 3: frühester Tag, an dem zur Erlangung der staatlichen Prüfnummer eingereicht werden darf.

@key 20006524/p11/abs3 -/
def fruehesteEinreichung (s : Stufe) (erntejahr : Nat) : Datum :=
  match s with
  | .spaetlese | .auslese => ⟨erntejahr + 1, 1, 1⟩
  | _ => ⟨erntejahr + 1, 4, 1⟩

/-- § 11 Abs 3: Steht diese Bestimmung einer Einreichung am Tag `tag` nicht entgegen? `true` sagt nur das: Eine
    DAC-Verordnung kann für ihren Wein einen späteren Tag bestimmen. Vor dem 14. Juni 2016 `none`. -/
def einreichbar (s : Stufe) (erntejahr : Nat) (tag : Datum) : Option Bool :=
  if Datum.lt tag fassungBeginn then none
  else some (Datum.le (fruehesteEinreichung s erntejahr) tag)

/-- Muster: ein fehlerfreier Wein mit ausreichenden Werten. -/
def musterWein : Wein :=
  { kmw := 200, alkohol := 120, saeure := 55, herkunft := .ja, qualitaetsrebsorten := .ja, eigenart := .ja,
    fehlerfrei := .ja, menge := .eingehalten }

/-- Muster: die Angaben eines Prädikatsweins der Stufe `s`. -/
def musterPraedikat (s : Stufe) : Praedikat :=
  { stufe := s, lesemerkmale := .ja, fluechtigeSaeure := 10, zweiteStufe := none, lagerung := .abDrei }

/-- Landwein: 14,0° KMW, 8,5 % vol und 4,0 g/l Säure reichen; ein Zehntel weniger bei jeder der drei Größen nicht. -/
theorem landwein_grenzen :
    landwein ⟨2026, 9, 1⟩ { musterWein with kmw := 140, alkohol := 85, saeure := 40 } = .erfuellt ∧
    landwein ⟨2026, 9, 1⟩ { musterWein with kmw := 139, alkohol := 85, saeure := 40 } = .nichtErfuellt ∧
    landwein ⟨2026, 9, 1⟩ { musterWein with kmw := 140, alkohol := 84, saeure := 40 } = .nichtErfuellt ∧
    landwein ⟨2026, 9, 1⟩ { musterWein with kmw := 140, alkohol := 85, saeure := 39 } = .nichtErfuellt ∧
    landwein ⟨2026, 9, 1⟩ { musterWein with menge := .ueberschritten } = .nichtErfuellt ∧
    landwein ⟨2026, 9, 1⟩ { musterWein with menge := .nichtGeprueft } = .offen ∧
    landwein ⟨2026, 9, 1⟩ { musterWein with herkunft := .offen, kmw := 130 } = .nichtErfuellt := by decide +kernel

/-- Qualitätswein: 15,0° KMW; 9,0 % vol, bei Prädikatswein 5,0 % (§ 10 Abs 1 Z 3 und 5). -/
theorem alkohol_grenzen :
    qualitaetswein ⟨2026, 9, 1⟩ false { musterWein with kmw := 150, alkohol := 90 } = .erfuellt ∧
    qualitaetswein ⟨2026, 9, 1⟩ false { musterWein with kmw := 149, alkohol := 90 } = .nichtErfuellt ∧
    qualitaetswein ⟨2026, 9, 1⟩ false { musterWein with alkohol := 89 } = .nichtErfuellt ∧
    qualitaetswein ⟨2026, 9, 1⟩ true { musterWein with alkohol := 50 } = .erfuellt ∧
    qualitaetswein ⟨2026, 9, 1⟩ true { musterWein with alkohol := 49 } = .nichtErfuellt ∧
    qualitaetswein ⟨2026, 9, 1⟩ false { musterWein with saeure := 39 } = .nichtErfuellt := by decide +kernel

/-- Kabinett: 9 g/l Zucker nur mit mindestens 7 g/l Säure; 4 g/l ohne Säurebedingung; 9,1 g/l nie. -/
theorem kabinett_zucker_saeure :
    zuckerZulaessig 90 70 = true ∧ zuckerZulaessig 90 69 = false ∧ zuckerZulaessig 40 0 = true ∧
    zuckerZulaessig 41 0 = false ∧ zuckerZulaessig 41 21 = true ∧ zuckerZulaessig 91 200 = false := by decide

/-- Kabinett: 17,0° KMW und höchstens 12,9 % vol; Anreicherung oder Süßung schließen es aus. -/
theorem kabinett_grenzen :
    kabinett ⟨2026, 9, 1⟩ { musterWein with kmw := 170, alkohol := 129 } ⟨30, false, false⟩ = .erfuellt ∧
    kabinett ⟨2026, 9, 1⟩ { musterWein with kmw := 169, alkohol := 129 } ⟨30, false, false⟩ = .nichtErfuellt ∧
    kabinett ⟨2026, 9, 1⟩ { musterWein with kmw := 170, alkohol := 130 } ⟨30, false, false⟩ = .nichtErfuellt ∧
    kabinett ⟨2026, 9, 1⟩ { musterWein with kmw := 170 } ⟨30, true, false⟩ = .nichtErfuellt ∧
    kabinett ⟨2026, 9, 1⟩ { musterWein with kmw := 170 } ⟨30, false, true⟩ = .nichtErfuellt ∧
    kabinett ⟨2026, 9, 1⟩ { musterWein with kmw := 170, eigenart := .offen } ⟨30, false, false⟩ = .offen := by
  decide +kernel

/-- Die Mindestgrade der Stufen, je an der Grenze (§ 11 Abs 1). -/
theorem stufen_mindestgrade :
    ∀ s ∈ [Stufe.spaetlese, .auslese, .beerenauslese, .trockenbeerenauslese, .eiswein, .strohwein],
      stufeErfuellt ⟨2026, 9, 1⟩ (mindestKmw s) (musterPraedikat s) = .erfuellt ∧
      stufeErfuellt ⟨2026, 9, 1⟩ (mindestKmw s - 1) (musterPraedikat s) = .nichtErfuellt := by decide +kernel

/-- Eiswein unter 25° ist kein Eiswein, kann aber Qualitätswein sein (§ 11 Abs 1 Z 6). -/
theorem eiswein_unter_25 :
    stufeErfuellt ⟨2026, 9, 1⟩ 249 (musterPraedikat .eiswein) = .nichtErfuellt ∧
    qualitaetswein ⟨2026, 9, 1⟩ false { musterWein with kmw := 249 } = .erfuellt := by decide +kernel

/-- Flüchtige Säure: 2,4 g/l sind zulässig, 2,5 g/l nicht (ab Beerenauslese); für Spätlese gilt die Grenze nicht. -/
theorem fluechtige_saeure_grenze :
    stufeErfuellt ⟨2026, 9, 1⟩ 260 { musterPraedikat .beerenauslese with fluechtigeSaeure := 24 } = .erfuellt ∧
    stufeErfuellt ⟨2026, 9, 1⟩ 260 { musterPraedikat .beerenauslese with fluechtigeSaeure := 25 } = .nichtErfuellt ∧
    stufeErfuellt ⟨2026, 9, 1⟩ 200 { musterPraedikat .spaetlese with fluechtigeSaeure := 25 } = .erfuellt := by
  decide +kernel

/-- Eiswein und Strohwein dürfen keine weitere Prädikatsbezeichnung tragen (§ 11 Abs 1 Z 6 und 7). -/
theorem keine_zweite_bezeichnung :
    stufeErfuellt ⟨2026, 9, 1⟩ 260 { musterPraedikat .eiswein with zweiteStufe := some .auslese } = .nichtErfuellt ∧
    stufeErfuellt ⟨2026, 9, 1⟩ 260 { musterPraedikat .strohwein with zweiteStufe := some .spaetlese } = .nichtErfuellt ∧
    stufeErfuellt ⟨2026, 9, 1⟩ 260 { musterPraedikat .beerenauslese with zweiteStufe := some .spaetlese } = .erfuellt ∧
    stufeErfuellt ⟨2026, 9, 1⟩ 260 { musterPraedikat .beerenauslese with zweiteStufe := some .eiswein } = .nichtErfuellt := by
  decide +kernel

/-- Eine zweite Bezeichnung braucht ihre eigenen Grenzen: Trockenbeerenauslese neben Spätlese erst ab 30° KMW. -/
theorem zweite_bezeichnung_grenzen :
    stufeErfuellt ⟨2026, 9, 1⟩ 190 { musterPraedikat .spaetlese with zweiteStufe := some .trockenbeerenauslese }
      = .nichtErfuellt ∧
    stufeErfuellt ⟨2026, 9, 1⟩ 300 { musterPraedikat .spaetlese with zweiteStufe := some .trockenbeerenauslese }
      = .erfuellt := by
  decide +kernel

/-- Strohwein: Lagerung ab 1. November 2025: die Kelterung am 1. Februar 2026 sind drei Monate, am 31. Jänner 2026 noch
    nicht; bei mindestens zwei Monaten braucht es 30°. -/
theorem strohwein_lagerung :
    lagerung ⟨2025, 11, 1⟩ ⟨2026, 2, 1⟩ = .abDrei ∧
    lagerung ⟨2025, 11, 1⟩ ⟨2026, 1, 31⟩ = .ueberZweiUnterDrei ∧
    lagerung ⟨2025, 11, 1⟩ ⟨2026, 1, 1⟩ = .genauZwei ∧
    lagerung ⟨2025, 11, 1⟩ ⟨2025, 12, 31⟩ = .unterZwei ∧
    strohweinReif .abDrei 250 = true ∧ strohweinReif .abDrei 249 = false ∧
    strohweinReif .ueberZweiUnterDrei 300 = true ∧ strohweinReif .ueberZweiUnterDrei 299 = false ∧
    strohweinReif .genauZwei 300 = true ∧ strohweinReif .unterZwei 350 = false := by decide +kernel

/-- § 11 Abs 2: Ohne Mostwäger-Bestätigung, mit Süßung oder Anreicherung kein Prädikatswein. -/
theorem praedikat_verkehr_bedingungen :
    praedikatImVerkehr ⟨2026, 9, 1⟩ musterWein (musterPraedikat .spaetlese) ⟨true, false, .ja, false⟩ = .erfuellt ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ musterWein (musterPraedikat .spaetlese) ⟨false, false, .ja, false⟩ = .nichtErfuellt ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ musterWein (musterPraedikat .spaetlese) ⟨true, true, .ja, false⟩ = .nichtErfuellt ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ musterWein (musterPraedikat .spaetlese) ⟨true, false, .ja, true⟩ = .nichtErfuellt ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ musterWein (musterPraedikat .spaetlese) ⟨true, false, .offen, false⟩ = .offen ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ musterWein (musterPraedikat .spaetlese) ⟨true, false, .nein, false⟩ = .nichtErfuellt ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ { musterWein with kmw := 189 } (musterPraedikat .spaetlese) ⟨true, false, .offen, false⟩ = .nichtErfuellt ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ { musterWein with saeure := 39 } (musterPraedikat .spaetlese) ⟨true, false, .ja, false⟩ = .nichtErfuellt ∧
    praedikatImVerkehr ⟨2026, 9, 1⟩ { musterWein with fehlerfrei := .offen } (musterPraedikat .spaetlese) ⟨true, false, .ja, false⟩ = .offen := by
  decide +kernel

/-- § 11 Abs 3: Spätlese und Auslese ab 1. Jänner, die übrigen Stufen ab 1. April des Folgejahres. -/
theorem weing_einreichung_grenzen :
    einreichbar .spaetlese 2025 ⟨2025, 12, 31⟩ = some false ∧
    einreichbar .spaetlese 2025 ⟨2026, 1, 1⟩ = some true ∧
    einreichbar .auslese 2025 ⟨2026, 1, 1⟩ = some true ∧
    einreichbar .beerenauslese 2025 ⟨2026, 3, 31⟩ = some false ∧
    einreichbar .beerenauslese 2025 ⟨2026, 4, 1⟩ = some true ∧
    einreichbar .eiswein 2025 ⟨2026, 3, 31⟩ = some false ∧
    einreichbar .strohwein 2025 ⟨2026, 4, 1⟩ = some true ∧
    einreichbar .trockenbeerenauslese 2025 ⟨2026, 1, 1⟩ = some false ∧
    einreichbar .spaetlese 2015 ⟨2016, 6, 13⟩ = none := by decide +kernel

/-- Vor dem 14. Juni 2016 wird nichts geprüft, gleich was eingegeben ist. -/
theorem weing_vor_fassungsbeginn (w : Wein) (k : KabinettAngaben) (kmw : Nat) (p : Praedikat) (v : Verkehr) (b : Bool) :
    landwein ⟨2016, 6, 13⟩ w = .nichtGeprueft ∧ qualitaetswein ⟨2016, 6, 13⟩ b w = .nichtGeprueft ∧
    kabinett ⟨2016, 6, 13⟩ w k = .nichtGeprueft ∧ stufeErfuellt ⟨2016, 6, 13⟩ kmw p = .nichtGeprueft ∧
    praedikatImVerkehr ⟨2016, 6, 13⟩ w p v = .nichtGeprueft := by
  have h : Datum.lt ⟨2016, 6, 13⟩ fassungBeginn = true := by decide
  simp [landwein, qualitaetswein, kabinett, stufeErfuellt, praedikatImVerkehr, h]

end AustrianLawLean.WeinG.Qualitaetsstufen
