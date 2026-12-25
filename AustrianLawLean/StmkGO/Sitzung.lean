import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.StmkGO.Gemeinderat
import AustrianLawLean.AVG.Angehoerige

/-!
# Steiermärkische Gemeindeordnung 1967: Einberufung auf Verlangen, Tagesordnung, Fragestunde, Befangenheit, Verhandlungsschrift

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, Fassung vom 25. Dezember 2026, CC BY 4.0.
Fassung: § 51 (`LST40032531`), § 54 (`LST40024937`), § 58 (`LST40032533`), § 60 (`LST40027561`).

Zitate (wörtlich, Auszüge):

* **§ 51 Abs 4:** „Der Bürgermeister hat den Gemeinderat einzuberufen, wenn es wenigstens von einem Drittel der
  Gemeinderatsmitglieder oder von der Aufsichtsbehörde schriftlich unter Bekanntgabe mindestens eines Tagesordnungspunktes
  verlangt wird. Diese Sitzung hat binnen drei Wochen ab Einlangen des Antrages beim Gemeindeamt stattzufinden.“
* **§ 51 Abs 5:** „spätestens 24 Stunden vor Beginn der Sitzung sowie Mitgliedern der übrigen Ausschüsse und des
  Prüfungsausschusses für sonstige Sitzungen spätestens eine Woche vor dem Tag des Sitzungstermins zuzukommen hat.“
* **§ 54 Abs 2:** „Der Antrag muß spätestens zwei Wochen vor der Gemeinderatssitzung beim Gemeindeamt eingelangt sein.“
* **§ 54 Abs 4:** „Vor Eingehen in die Tagesordnung einer öffentlichen Gemeinderatssitzung ist eine Fragestunde mit einer
  Höchstdauer von 60 Minuten abzuhalten. Jedes Mitglied des Gemeinderates hat das Recht, höchstens zwei kurze mündliche
  Anfragen“
* **§ 58 Abs 1:** „in Sachen, an denen sie selbst, einer ihrer Angehörigen oder einer ihrer Pflegebefohlenen beteiligt sind;“
* **§ 58 Abs 2b:** „Die durch eine Ehe begründete Eigenschaft einer Person als Angehöriger bleibt aufrecht, auch wenn die Ehe
  nicht mehr besteht.“
* **§ 58 Abs 5:** „Wird durch die Befangenheit in einem Gegenstand der Tagesordnung die Beschlußunfähigkeit eines Ausschusses
  verursacht, geht die Zuständigkeit auf den Gemeindevorstand über.“
* **§ 60 Abs 3:** „Die Verhandlungsschrift ist binnen eines Monats nach der Sitzung in Reinschrift zu übertragen“
* **§ 60 Abs 6:** „längstens aber binnen zwei Wochen nach der Sitzung des Gemeinderates, in der die Genehmigung erfolgte“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung: § 51 ab 18. April 2024 (die Heilung durch begründete Absage kam mit ihr;
davor `LST40024935`), § 54 ab 3. Dezember 2019, § 58 ab 18. April 2024 (davor `LST40024939`: Verweis auf Abs 2 statt 7 in einem
Satz), § 60 ab 18. Dezember 2020 (davor `LST40024942`). Jede Funktion nimmt den Stichtag und antwortet für einen früheren Tag mit
`none`.

## Rechtsprechung

VwGH 22. Oktober 1986, 86/03/0099 (ECLI:AT:VWGH:1986:1986030099.X03): »Von Befangenheit ist dann zu sprechen, wenn die Möglichkeit besteht, dass ein Organ durch seine persönliche Beziehung zu der den Gegenstand einer Beratung und Beschlussfassung bildenden Sache oder zu den an dieser Sache beteiligten Personen in der unparteiischen Amtsführung beeinflusst sein könnte«
VwGH 31. Jänner 2005, 2000/03/0145 (ECLI:AT:VWGH:2005:2000030145.X02): Die Gruppenausnahme des § 58 Abs 3 greift nicht, weil der
Gemeinderat bei der Vergabe der Gemeindejagd selbst entscheidungsbefugtes Organ ist. Das Modell führt die Ausnahme als Wertung
`nurGruppeninteresse`. Abfrage „GdO Stmk 1967 §58“ (VwGH): 16 Rechtssätze (25. Dezember 2026), davon 10 angesehen.

## Befunde

* Die Befangenheit nach § 58 gilt nicht bei Wahlen, bei einem Misstrauensvotum gegen den Bürgermeister oder den Obmann des
  Prüfungsausschusses, bei der Abstimmung über eine Befangenheit und in behördlichen Verfahren (dort gelten die
  Verfahrensgesetze).
* § 58 Abs 2b und 2c halten Ehe und eingetragene Partnerschaft nach ihrem Ende fest; zur beendeten Lebensgemeinschaft sagt die
  Steiermärkische Gemeindeordnung nichts, während § 36a Abs 3 AVG sie fortwirken lässt (`lebensgemeinschaft_beendet_offen`).

## Lesarten

* Angehörige nach § 58 Abs 2a: wie `AVG.Angehoerige.istAngehoeriger`, mit der beendeten Lebensgemeinschaft als `offen`.
  Gegenlesart: „Personen, die miteinander in Lebensgemeinschaft leben“ spricht in der Gegenwart, dann wäre die Antwort „nein“.
* „binnen drei Wochen“: 21 Tage ab dem Einlangen; „binnen eines Monats“: ein Kalendermonat.
* „24 Stunden vor Beginn“: Abstand in ganzen Stunden.
* „spätestens eine Woche vor dem Tag des Sitzungstermins“: sieben Tage vor dem Sitzungstag, wie in `StmkGO/Gemeinderat.lean`;
  fällt dieser auf einen freien Tag, ist zwischen dem vorangehenden Werktag und ihm `offen`.
* Die Ausnahme für Gruppeninteressen (§ 58 Abs 3) hebt die Befangenheit als Bevollmächtigte (Z 2) nicht auf.
* Abs 5 nennt die Reihenfolge der Vizebürgermeister; das Modell führt die Befangenheit des Bürgermeisters und aller
  Vizebürgermeister als Eingaben.

## Nicht modelliert

* § 51 Abs 4 Satz 3 (Verkürzung auf 48 Stunden), § 54 Abs 1, 4a und 5.
* `Anlass.misstrauensvotum` steht für die in § 58 Abs 4 Z 3 genannten Voten (Bürgermeister und Prüfungsausschussobmann).
* § 51 Abs 1 bis 3, 6 bis 8 (Sitzungsplan, Ausschussverlangen, Kundmachung; Vorlauf in `StmkGO/Gemeinderat.lean`).
* § 58 Abs 7 und 8 (Aufgaben ohne kollegiale Beratung, Vertretung des Kassiers); § 58a (Sanktionen).
* § 60 Abs 1, 2, 4, 5, 7, 8 (Inhalt, Übermittlung der vorläufigen Verhandlungsschrift, Einsicht).
-/

-- Modultabelle: §§ 51 Abs 4 und 5, 54 Abs 2 bis 4, 58 Abs 1 bis 5, 60 Abs 3 und 6 Stmk GemO | `lebensgemeinschaft_beendet_offen`

namespace AustrianLawLean.StmkGO.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.AVG.Angehoerige (Beziehung istAngehoeriger)

/-- Beginn der modellierten Fassung der §§ 51 und 58. -/
def beginn51 : Datum := ⟨2024, 4, 18⟩
/-- Beginn der modellierten Fassung des § 54. -/
def beginn54 : Datum := ⟨2019, 12, 3⟩
/-- Beginn der modellierten Fassung des § 60. -/
def beginn60 : Datum := ⟨2020, 12, 18⟩

/-! ## § 51: Verlangen und Vorlauf der Ausschüsse -/

/-- § 51 Abs 4 Satz 1: schriftlich, mit mindestens einem Tagesordnungspunkt, von einem Drittel oder der Aufsichtsbehörde. -/
def verlangenGueltig (schriftlich mitTagesordnungspunkt aufsichtsbehoerde : Bool) (verlangende istStand : Nat)
    (stichtag : Datum) : Option Wertung :=
  seit beginn51 stichtag <|
    Wertung.und (Wertung.ofBool (schriftlich && mitTagesordnungspunkt))
      (Wertung.oder (Wertung.ofBool aufsichtsbehoerde)
        (AustrianLawLean.StmkGO.Gemeinderat.verlangenReicht verlangende istStand))

/-- § 51 Abs 4 Satz 2: Die Sitzung findet binnen drei Wochen ab Einlangen beim Gemeindeamt statt. -/
def sitzungRechtzeitig (einlangen sitzung : Datum) : Option Wertung :=
  seit beginn51 einlangen (binnenTagen einlangen sitzung 21)

/-- Das Organ, dessen Sitzung einberufen wird. -/
inductive Ausschuss where
  | vorstand | pruefungsausschussRechnungsabschluss | pruefungsausschussSonstig | sonstiger
  deriving DecidableEq, Repr

/-- § 51 Abs 5: Gemeindevorstand und Prüfungsausschuss zum Rechnungsabschluss 24 Stunden vor Beginn, die übrigen eine Woche vor
dem Tag. `stunden` zählt bis zum Beginn (nur für die 24 Stunden), `zugekommen` ist der Tag, an dem die Einberufung zukommt.
Fällt der Tag eine Woche vorher auf einen freien Tag, ist zwischen dem vorangehenden Werktag und ihm `offen`. Stichtag ist der
Sitzungstag. -/
def einberufungAusschuss (a : Ausschuss) (stunden : Nat) (zugekommen sitzung : Datum) : Option Wertung :=
  seit beginn51 sitzung <|
    match a with
    | .vorstand | .pruefungsausschussRechnungsabschluss => Wertung.ofBool (decide (24 ≤ stunden))
    | .pruefungsausschussSonstig | .sonstiger => vorDemTagRueckwaerts sitzung zugekommen 7

/-! ## § 54: Tagesordnung, Dringlichkeit, Fragestunde -/

/-- § 54 Abs 2: ein Drittel der Mitglieder verlangt schriftlich, eingelangt spätestens zwei Wochen vor der Sitzung. -/
def aufzunehmen (schriftlich imWirkungsbereich : Bool) (verlangende mitglieder : Nat) (eingelangt sitzung : Datum) :
    Option Wertung :=
  seit beginn54 sitzung <|
    Wertung.und (Wertung.ofBool (schriftlich && imWirkungsbereich))
      (Wertung.und (pruefeZahl verlangende mitglieder (mindestensEinTeil 3 verlangende mitglieder))
        (vorDemTagRueckwaerts sitzung eingelangt 14))

/-- § 54 Abs 3: Ein nicht angekündigter Gegenstand wird behandelt, wenn der Gemeinderat zustimmt. -/
def dringlichkeit (ja anwesend : Nat) (stichtag : Datum) : Option Ergebnis :=
  seit beginn54 stichtag (einfacheMehrheit ja anwesend)

/-- § 54 Abs 4: Fragestunde höchstens 60 Minuten und höchstens zwei Anfragen je Mitglied. Der Satz spricht nur von öffentlichen
Sitzungen; für nicht öffentliche regelt er nichts (`none`). -/
def fragestundeZulaessig (oeffentlich : Bool) (minuten anfragenEinesMitglieds : Nat) (stichtag : Datum) : Option Bool :=
  if oeffentlich then seit beginn54 stichtag (decide (minuten ≤ 60) && decide (anfragenEinesMitglieds ≤ 2)) else none

/-! ## § 58: Befangenheit -/

/-- § 58 Abs 2a bis 2c: Angehörige. Wie § 36a AVG, aber die Gemeindeordnung nennt nur Ehe (Abs 2b) und eingetragene
Partnerschaft (Abs 2c) als fortwirkend: eine beendete Lebensgemeinschaft ist `offen`. -/
def angehoerig (b : Beziehung) (besteht : Bool) : Wertung :=
  match b, besteht with
  | .lebensgemeinschaft, false => .offen
  | .kindOderEnkelLebensgemeinschaft g, false => if g = 1 ∨ g = 2 then .offen else .nein
  | b, besteht => istAngehoeriger b besteht

/-- Wo § 58 nach Abs 4 nicht gilt. -/
inductive Anlass where
  | sachentscheidung | behoerdlichesVerfahren | wahl | misstrauensvotum | abstimmungUeberBefangenheit
  deriving DecidableEq, Repr

/-- Die Umstände eines Mitglieds. -/
structure Lage where
  anlass : Anlass
  /-- Z 1: selbst oder ein Pflegebefohlener beteiligt. -/
  selbstOderPflegebefohlen : Bool
  /-- Z 1: ein Angehöriger beteiligt (`angehoerig`). -/
  angehoerigerBeteiligt : Wertung
  /-- Z 2: Bevollmächtigte einer Partei. -/
  bevollmaechtigt : Bool
  /-- Z 3: wichtige Gründe; im Zweifel entscheidet der Gemeinderat. -/
  wichtigeGruende : Wertung
  /-- Abs 3: nur als Angehöriger einer Berufs- oder Bevölkerungsgruppe beteiligt. -/
  nurGruppeninteresse : Wertung

/-- § 58 Abs 1, 3 und 4 (die Ausnahme des Abs 3 greift nicht für die Bevollmächtigung, Lesart): ausgeschlossen von Beratung und
Beschlussfassung; `none` vor dem Beginn und dort, wo § 58 nicht gilt
(behördliche Verfahren: die Verfahrensgesetze). -/
def befangen (l : Lage) (stichtag : Datum) : Option Wertung :=
  match l.anlass with
  | .behoerdlichesVerfahren => none
  | .wahl | .misstrauensvotum | .abstimmungUeberBefangenheit => seit beginn51 stichtag .nein
  | .sachentscheidung =>
      seit beginn51 stichtag <|
        Wertung.oder (Wertung.ofBool l.bevollmaechtigt)
          (Wertung.und (Wertung.nicht l.nurGruppeninteresse)
            (Wertung.oder (Wertung.ofBool l.selbstOderPflegebefohlen)
              (Wertung.oder l.angehoerigerBeteiligt l.wichtigeGruende)))

/-- Organe, an die die Zuständigkeit nach § 58 Abs 5 gehen kann. -/
inductive Organ where
  | ausschuss | gemeindevorstand | gemeinderat | buergermeister | vizebuergermeister
  /-- Das an Jahren älteste, nicht befangene Gemeinderatsmitglied „aus der Fraktion des ersten Vizebürgermeisters“ (Abs 5
  Satz 3). -/
  | aeltestesMitglied
  deriving DecidableEq, Repr

/-- § 58 Abs 5: Wohin die Zuständigkeit geht, wenn die Befangenheit das Organ beschlussunfähig macht. -/
def zustaendigNach (o : Organ) (buergermeisterBefangen vizeBefangen : Bool) (stichtag : Datum) : Option Organ :=
  match o with
  | .ausschuss => seit beginn51 stichtag .gemeindevorstand
  | .gemeindevorstand => seit beginn51 stichtag .gemeinderat
  | .gemeinderat =>
      seit beginn51 stichtag <|
        if !buergermeisterBefangen then .buergermeister
        else if !vizeBefangen then .vizebuergermeister
        else .aeltestesMitglied
  | _ => none

/-! ## § 60: Verhandlungsschrift -/

/-- § 60 Abs 3: Reinschrift binnen eines Monats nach der Sitzung. -/
def reinschriftRechtzeitig (sitzung reinschrift : Datum) : Option Wertung :=
  seit beginn60 sitzung (binnenMonaten sitzung reinschrift 1)

/-- § 60 Abs 6: Übermittlung der Verhandlungsschrift der öffentlichen Sitzung an die Fraktionsvorsitzenden längstens binnen zwei
Wochen nach der genehmigenden Sitzung (geprüft ist nur die Höchstfrist, nicht „ohne unnötigen Aufschub“). Für nicht öffentliche
Sitzungen gilt der Satz nicht (`none`). -/
def ausfertigungRechtzeitig (oeffentlich : Bool) (genehmigendeSitzung uebermittelt : Datum) : Option Wertung :=
  if oeffentlich then seit beginn60 genehmigendeSitzung (binnenTagen genehmigendeSitzung uebermittelt 14) else none

/-! ## Sätze und Beispiele -/

/-- Die beendete Lebensgemeinschaft: nach § 36a AVG Angehörige, nach der Gemeindeordnung offen.
Ausgewiesen an festen Werten. -/
theorem lebensgemeinschaft_beendet_offen :
    istAngehoeriger .lebensgemeinschaft false = .ja ∧ angehoerig .lebensgemeinschaft false = .offen ∧
    angehoerig .lebensgemeinschaft true = .ja ∧ angehoerig .ehegatte false = .ja ∧
    angehoerig (.kindOderEnkelLebensgemeinschaft 3) false = .nein := by decide

/-- Schriftliches Verlangen mit Punkt: ein Drittel von 21 sind 7; die Sitzung binnen 21 Tagen. -/
example : verlangenGueltig true true false 7 21 ⟨2027, 3, 1⟩ = some .ja ∧
    verlangenGueltig true true false 6 21 ⟨2027, 3, 1⟩ = some .nein ∧
    verlangenGueltig false true false 21 21 ⟨2027, 3, 1⟩ = some .nein ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein := by decide +kernel

/-- Vorstand 24 Stunden, sonstiger Ausschuss eine Woche vor Mittwoch, 17. März 2027. -/
example : einberufungAusschuss .vorstand 24 ⟨2027, 3, 16⟩ ⟨2027, 3, 17⟩ = some .ja ∧
    einberufungAusschuss .vorstand 23 ⟨2027, 3, 16⟩ ⟨2027, 3, 17⟩ = some .nein ∧
    einberufungAusschuss .sonstiger 0 ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩ = some .ja ∧
    einberufungAusschuss .sonstiger 0 ⟨2027, 3, 11⟩ ⟨2027, 3, 17⟩ = some .nein ∧
    einberufungAusschuss .pruefungsausschussSonstig 170 ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩ = some .ja := by decide +kernel

/-- Vor dem 18. April 2024 gibt die Funktion keine Antwort. -/
example : einberufungAusschuss .vorstand 24 ⟨2024, 4, 16⟩ ⟨2024, 4, 17⟩ = none ∧
    einberufungAusschuss .vorstand 24 ⟨2024, 4, 17⟩ ⟨2024, 4, 18⟩ = some .ja := by decide +kernel

/-- Die Woche endet an einem Sonntag (14. März 2027, Sitzung am 21. März): offen. -/
example : einberufungAusschuss .sonstiger 0 ⟨2027, 3, 12⟩ ⟨2027, 3, 21⟩ = some .ja ∧
    einberufungAusschuss .sonstiger 0 ⟨2027, 3, 14⟩ ⟨2027, 3, 21⟩ = some .offen ∧
    einberufungAusschuss .sonstiger 0 ⟨2027, 3, 15⟩ ⟨2027, 3, 21⟩ = some .nein := by decide +kernel

example : aufzunehmen true true 7 21 ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    aufzunehmen true true 7 21 ⟨2027, 3, 3⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    fragestundeZulaessig true 60 2 ⟨2027, 3, 16⟩ = some true ∧ fragestundeZulaessig true 61 2 ⟨2027, 3, 16⟩ = some false ∧
    fragestundeZulaessig true 60 3 ⟨2027, 3, 16⟩ = some false ∧ dringlichkeit 11 21 ⟨2027, 3, 16⟩ = some .angenommen := by
  decide +kernel

/-- Ein Schwager (zweiter Grad der Seitenlinie) befangen in der Sachentscheidung, nicht bei der Wahl; im behördlichen Verfahren
gelten die Verfahrensgesetze. -/
def beispielSchwager : Lage := ⟨.sachentscheidung, false, angehoerig (.verschwaegert .ehe (.seite 2)) true, false, .nein, .nein⟩

example : befangen beispielSchwager ⟨2027, 3, 16⟩ = some .ja ∧
    befangen { beispielSchwager with anlass := .wahl } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielSchwager with anlass := .behoerdlichesVerfahren } ⟨2027, 3, 16⟩ = none ∧
    befangen { beispielSchwager with angehoerigerBeteiligt := .nein, wichtigeGruende := .offen } ⟨2027, 3, 16⟩ = some .offen ∧
    zustaendigNach .gemeinderat true true ⟨2027, 3, 16⟩ = some .aeltestesMitglied ∧
    zustaendigNach .gemeinderat false true ⟨2027, 3, 16⟩ = some .buergermeister ∧
    zustaendigNach .ausschuss false false ⟨2027, 3, 16⟩ = some .gemeindevorstand := by decide +kernel

/-- Reinschrift binnen eines Monats; Übermittlung binnen zwei Wochen nach der Genehmigung. -/
example : reinschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 4, 16⟩ = some .ja ∧
    reinschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 4, 17⟩ = some .nein ∧
    reinschriftRechtzeitig ⟨2027, 3, 17⟩ ⟨2027, 4, 19⟩ = some .offen ∧
    reinschriftRechtzeitig ⟨2027, 3, 17⟩ ⟨2027, 4, 20⟩ = some .nein ∧
    ausfertigungRechtzeitig true ⟨2027, 3, 16⟩ ⟨2027, 3, 30⟩ = some .ja ∧
    ausfertigungRechtzeitig true ⟨2027, 3, 16⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    ausfertigungRechtzeitig false ⟨2027, 3, 16⟩ ⟨2027, 3, 30⟩ = none ∧
    reinschriftRechtzeitig ⟨2020, 12, 17⟩ ⟨2020, 12, 30⟩ = none ∧
    sitzungRechtzeitig ⟨2024, 4, 17⟩ ⟨2024, 4, 30⟩ = none ∧
    fragestundeZulaessig false 30 1 ⟨2027, 3, 16⟩ = none := by decide +kernel

end AustrianLawLean.StmkGO.Sitzung
