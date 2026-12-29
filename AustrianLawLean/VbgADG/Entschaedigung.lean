import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Antidiskriminierungsgesetz (Vbg. ADG): Mindestentschädigung, Bewerbungsersatz, Fristen, Beweislast

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 28. Dezember 2026 (LGBl. Nr. 17/2005, zuletzt geändert durch LGBl. Nr. 44/2025,
Gesetzesnummer 20000085). Quellen (RIS, Landesnormen, CC BY 4.0): § 7 (LVB40043474), § 9 (LVB40043476),
§ 14 (LVB40043481), § 18 (LVB40027564), § 19 (LVB40027565).

## Geltungsbeginn

Das Gesetz ist nach § 19 Abs 1 mit dem auf die Kundmachung folgenden Monatsersten in Kraft getreten (RIS:
1. 6. 2005). Die Novelle LGBl. Nr. 40/2023 gilt seit 13. 7. 2023 für § 7 und § 9 (RIS-Index). Sie hat Verweise und Formulierungen
geändert; in § 9 Abs 3 und 4 kommen Gründe wie Karenz, Nebenbeschäftigung und Fortbildung hinzu. Die Fassung vom
22. 2. 2017 bis 12. 7. 2023 (LVB40027556 und LVB40027558, RIS-Abfrage mit Stichtag 12. 7. 2023) hat dieselben Beträge,
Fristen und dieselbe Beweislast wie die heutige. Das Modell gilt deshalb für Vorgänge ab 22. 2. 2017 (`geltungsbeginn`).
Für frühere Vorgänge sind die Fassungen von 2014 bis 2017 nicht verglichen; das Ergebnis ist dort
`none`.

## Anwendungsbereich des § 9

§ 9 gilt nur für Dienstnehmerinnen und Dienstnehmer nach Landes- oder Gemeindedienstrecht und Bewerbungen darum (§ 2 Abs 8),
nicht für private Arbeitsverhältnisse.

## Befunde

* **Mindestbetrag nur bei Belästigung.** § 7 Abs 3 Satz 2 nennt „in den Fällen des Abs. 2 mindestens 1.000 Euro“.
  Für Ansprüche wegen unmittelbarer oder mittelbarer Diskriminierung (§ 7 Abs 1) gibt das Gesetz keinen Mindestbetrag.
  Der Mindestbetrag setzt voraus, dass der Nachteil nicht nur in einer Vermögenseinbuße besteht (§ 7 Abs 2 Satz 2),
  denn sonst gibt es keine Entschädigung für die persönliche Beeinträchtigung.
* **Bewerbung: zwei Beträge, und beide sind Eingaben.** Nach § 9 Abs 1 beträgt der Ersatz mindestens zwei Monatsentgelte,
  wenn die Person bei diskriminierungsfreier Auswahl die Stelle erhalten hätte (lit a); höchstens 500 Euro, wenn der
  Dienstgeber nachweist, dass nur die Verweigerung der Berücksichtigung der Bewerbung einen Schaden verursacht hat (lit b).
  Sind beide Fälle gegeben, sagt der Wortlaut nicht, welcher Betrag gilt: Das Ergebnis ist `offen`.
* **Beweislast zweistufig.** Die nach § 3 Abs 1 behauptete Diskriminierung muss zuerst glaubhaft gemacht werden (§ 7 Abs 5 Satz 1;
  für Verletzungen nach § 3 Abs 3 nennt Abs 5 die Regel nicht, das ist hier nicht modelliert). Erst dann
  muss die Gegenseite beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass kein unzulässiger Grund
  maßgebend war oder dass die behaupteten Tatsachen zutreffen (§ 7 Abs 5 Satz 2). Dass die Verlagerung nur nach der
  Glaubhaftmachung erfolgt, ist eine Lesart: der Wortlaut knüpft sie nicht ausdrücklich an sie.
* **Frist sechs Monate, Monat bei Kündigung.** § 7 Abs 7 Satz 1 setzt sechs Monate ab Kenntnis für die Ersatzansprüche
  nach § 7 Abs 1 und 2; § 9 Abs 1 und 2 nennen Ersatzansprüche nach § 7 Abs 1, daher gilt dort dieselbe Frist (Lesart).
  § 9 Abs 4 Satz 2 setzt für die gerichtliche Geltendmachung der Unwirksamkeit einer Kündigung einen Monat ab Kenntnis.
  Den Beginn gibt `beginnFuer`. Solange die Antidiskriminierungsstelle auf Beschwerde prüft, ist der Lauf der Frist des § 7 Abs 7
  Satz 1 höchstens sechs Monate gehemmt (§ 7 Abs 7 Satz 2); diese Hemmung ist nicht gerechnet: `fristFuer` gilt ohne sie.

## Nicht modelliert

* Die Diskriminierungsverbote selbst, die Rechtfertigungsgründe, das Benachteiligungsverbot und die Rechtsfolgen der Beendigung: modelliert sind nur Entschädigung, Bewerbungsersatz, Fristdauern und Beweislast.
* Die Hemmung nach § 7 Abs 7 Satz 2 (Prüfung durch die Antidiskriminierungsstelle nach § 14) und das Fristende,
  wenn es auf einen Samstag, Sonntag oder Feiertag fällt (§ 33 AVG oder § 903 ABGB). Hier wird nur die Dauer genannt.
* Die Ansprüche des § 9 Abs 2 (beruflicher Aufstieg: Entgeltdifferenz für mindestens drei Monate, höchstens 500 Euro), des
  § 9 Abs 5 (Vermögensschaden statt Anfechtung) und des § 9 Abs 7 (Beamtinnen und Beamte: Dienstbehörde, Beschwerde beim
  Landesverwaltungsgericht). Die Frist des § 9 Abs 3 nach § 7 Abs 7 ist nicht eigens modelliert.
* Die Verletzung nach § 3 Abs 3 (seit der Novelle LGBl. Nr. 40/2023 vom Anspruch des § 7 Abs 1 mit umfasst): die Fassung vor
  dem 13. 7. 2023 hat diesen Fall nicht; das Modell trennt ihn nicht.
* Die Höhe der Entschädigung über den Mindestbetrag hinaus (§ 7 Abs 3 Satz 1, Bemessungsgrundsatz) und die Mehrfach-
  diskriminierung (§ 7 Abs 4): kein Betrag.
* Die Ansprüche nach § 9 Abs 3 (freiwillige Sozialleistungen, Aus- und Weiterbildung): Verfahren nach dem Dienstrecht,
  § 7 Abs 5 bis 7 gilt sinngemäß. Die Frist des § 9 Abs 3 ist nicht eigens modelliert.
* Die Rechtsfolge des § 9 Abs 4 Satz 1 (Unwirksamkeit der Kündigung, Verlängerung des befristeten Dienstverhältnisses):
  nur die Frist ist erfasst.
* Die Verwaltungsstrafen nach § 18 (Stellenausschreibung entgegen § 5, Verstoß gegen das Verbot des § 8 Abs 2): keine
  Rechtsfolge für die Betroffenen in diesem Modul.
* Die Gemeindezuständigkeit nach § 17 (eigener Wirkungsbereich) und die Dienstverhältnisse der Landeslehrer und der land-
  und forstwirtschaftlichen Dienstnehmer (§ 15: bundesrechtliche Vorschriften).

## Keine Judikatur

Abfrage am 29. 12. 2026 beim RIS nach der Norm ‚Antidiskriminierungsgesetz Vorarlberg‘ (Rechtssätze bei VwGH, Justiz und
Landesverwaltungsgerichten, Entscheidungstexte bei VwGH und Landesverwaltungsgerichten): keine Treffer.
-/

-- Modultabelle: § 7 Abs 2, 3, 5 und 7, § 9 Abs 1, 2 und 4 Vbg. ADG | `mindestEntschaedigung`, `bewerbungsersatz`, `beweisfolge`

namespace AustrianLawLean.VbgADG

open Grundlagen.Wertung

/-- Ansprüche, für die das Vbg. ADG eine Frist oder einen Mindestbetrag setzt. -/
inductive Anspruch where
  /-- § 7 Abs 2: Belästigung (Ersatz gegenüber der belästigenden Person). -/
  | belaestigung
  /-- § 7 Abs 1: unmittelbare oder mittelbare Diskriminierung, Beschränkung (gegen den Rechtsträger); seit 13. 7. 2023 mit § 3 Abs 3. -/
  | diskriminierung
  /-- § 9 Abs 1: Dienstverhältnis wegen Diskriminierung nicht begründet (Bewerbung). -/
  | bewerbung
  /-- § 9 Abs 2: beruflicher Aufstieg wegen Diskriminierung nicht erfolgt. -/
  | aufstieg
  /-- § 9 Abs 4: Kündigung, vorzeitige Beendigung oder Nichtverlängerung (gerichtliche Geltendmachung). -/
  | kuendigung
  deriving DecidableEq, Repr

/-- Dauer einer Frist: in Tagen oder Monaten (keine Fristberechnung, siehe Befunde). -/
inductive Frist where
  | tage (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Frist zur Geltendmachung ab Kenntnis. § 7 Abs 7 Satz 1 (sechs Monate) für § 7 Abs 1 und 2; für § 9 Abs 1 und 2
die Lesart, dass deren Ersatzansprüche solche nach § 7 Abs 1 sind; § 9 Abs 4 Satz 2 (ein Monat) für die Kündigung. Die Hemmung
(Prüfung durch die Antidiskriminierungsstelle) des § 7 Abs 7 Satz 2 ist nicht berücksichtigt; für § 9 Abs 4 gilt sie nach dem Wortlaut ohnehin nicht (§ 9 Abs 4 verweist nur auf § 7
Abs 5 und 6). -/
def fristFuer : Anspruch → Frist
  | .belaestigung => .monate 6
  | .diskriminierung => .monate 6
  | .bewerbung => .monate 6
  | .aufstieg => .monate 6
  | .kuendigung => .monate 1

/-- Womit eine Frist beginnt (gleiche Werte in den vier Ländermodulen). -/
inductive Fristbeginn where
  /-- Mit Ablauf des Tages der Kenntnis. -/
  | ablaufDesTagesDerKenntnis
  /-- Ab Kenntnis (der Text nennt keinen Ablauf des Tages). -/
  | kenntnis
  /-- Ab Zugang der Kündigung, Entlassung oder Auflösung. -/
  | zugang
  /-- Ab Zugang; beim befristeten Dienstverhältnis, das durch Zeitablauf endet, ab dieser Beendigung. -/
  | zugangOderZeitablauf
  /-- Ab der Beendigung der Belästigung. -/
  | beendigungDerBelaestigung
  /-- Das Gesetz nennt keinen Beginn (Verjährung nach § 1486 ABGB oder Antragsfrist ohne Beginn). -/
  | imGesetzNichtGenannt
  deriving DecidableEq, Repr

/-- Beginn der Frist: § 7 Abs 7 Satz 1 und § 9 Abs 4 Satz 2 knüpfen an die Kenntnis. -/
def beginnFuer : Anspruch → Fristbeginn
  | .belaestigung => .kenntnis
  | .diskriminierung => .kenntnis
  | .bewerbung => .kenntnis
  | .aufstieg => .kenntnis
  | .kuendigung => .kenntnis

/-- Auch bei der Kündigung zählt die Kenntnis, nicht die Beendigung des Dienstverhältnisses. -/
example : beginnFuer .kuendigung = .kenntnis := rfl

/-- Ausgewiesen (Entfaltung der Tabelle): § 9 Abs 4 Satz 2 setzt für die Kündigung einen Monat, § 7 Abs 7 für die
übrigen Ansprüche sechs Monate. -/
theorem kuendigung_kuerzer_als_diskriminierung :
    fristFuer .kuendigung = .monate 1 ∧ fristFuer .diskriminierung = .monate 6 := by
  constructor <;> rfl

/-- Nicht-Leerheit: eine Frist in Monaten, die die Kündigungsfrist nicht ist. -/
example : ∃ a, fristFuer a = .monate 6 ∧ a ≠ .kuendigung := ⟨.belaestigung, rfl, by decide⟩

/-- § 7 Abs 3 Satz 2: Mindestbetrag der Entschädigung in Cent (100 000 Cent = 1 000 Euro). -/
def belaestigungMindestCent : Nat := 100000

/-- Ergebnis des Mindestbetrags. `keiner`: das Gesetz setzt für diesen Anspruch keinen Mindestbetrag (keine
Aussage, ob eine Entschädigung zusteht). `nichtFaellig`: der Nachteil besteht nur in einer Vermögenseinbuße, dann gibt es
nach § 7 Abs 2 Satz 2 keine Entschädigung für die persönliche Beeinträchtigung. `offen`: unklar. -/
inductive Mindestbetrag where
  | cent (n : Nat)
  | keiner
  | nichtFaellig
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 2 Satz 2 und Abs 3 Satz 2 Vbg. ADG. `persoenlicheBeeintraechtigung` (Eingabe): besteht der Nachteil nicht
nur in einer Vermögenseinbuße (`ja`), so gilt bei Belästigung der Mindestbetrag von 1 000 Euro. -/
def mindestEntschaedigung : Anspruch → Wertung → Mindestbetrag
  | .belaestigung, .ja => .cent belaestigungMindestCent
  | .belaestigung, .nein => .nichtFaellig
  | .belaestigung, .offen => .offen
  | _, _ => .keiner

/-- Beispiele: die Belästigung mit persönlicher Beeinträchtigung hat den Mindestbetrag, ohne sie nicht. -/
example : mindestEntschaedigung .belaestigung .ja = .cent 100000 := rfl
example : mindestEntschaedigung .belaestigung .nein = .nichtFaellig := rfl
example : mindestEntschaedigung .diskriminierung .ja = .keiner := rfl

/-- Ergebnis des Ersatzes für eine verweigerte Bewerbung nach § 9 Abs 1. `mindestens n`: lit a, mindestens zwei
Monatsentgelte; `hoechstens n`: lit b, höchstens 500 Euro; `nachAllgemeinem`: weder lit a noch lit b, dann gilt der
allgemeine Ersatz nach § 7 Abs 1 (Vermögensschaden und Entschädigung für die persönliche Beeinträchtigung) (keine Pauschale); `offen`: der Wortlaut entscheidet es nicht. -/
inductive Bewerbungsersatz where
  | mindestens (n : Nat)
  | hoechstens (n : Nat)
  | nachAllgemeinem
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Vbg. ADG in Cent. `hatteErhalten` (Eingabe): hätte die Person bei diskriminierungsfreier Auswahl die Stelle
erhalten (lit a). `nachweis` (Eingabe): hat der Dienstgeber nachgewiesen, dass nur die verweigerte Berücksichtigung der
Bewerbung einen Schaden verursacht hat (lit b). `monatsentgeltCent` (Eingabe): das Monatsentgelt der Stelle.
Lesart: Sind lit a und lit b zugleich erfüllt, nennt der Text keinen Vorrang, also `offen`. -/
def bewerbungsersatz (hatteErhalten nachweis : Wertung) (monatsentgeltCent : Nat) : Bewerbungsersatz :=
  match hatteErhalten, nachweis with
  | .ja, .nein => .mindestens (2 * monatsentgeltCent)
  | .nein, .ja => .hoechstens 50000
  | .nein, .nein => .nachAllgemeinem
  | .ja, .ja => .offen
  | .ja, .offen => .offen
  | .nein, .offen => .offen
  | .offen, _ => .offen

/-- Beispiele für alle Ausgänge außer den offenen Fällen (zwei Monatsentgelte zu je 3 000 Euro). -/
example : bewerbungsersatz .ja .nein 300000 = .mindestens 600000 := rfl
example : bewerbungsersatz .nein .ja 300000 = .hoechstens 50000 := rfl
example : bewerbungsersatz .nein .nein 300000 = .nachAllgemeinem := rfl
example : bewerbungsersatz .ja .ja 300000 = .offen := rfl

/-- Ausgewiesen (folgt aus der Definition). Grenzfall: ohne Nachweis des Dienstgebers gilt lit a, und der Mindestbetrag ist das Doppelte des Monatsentgelts. -/
theorem bewerbung_nachweis_nein_mindestens (m : Nat) :
    bewerbungsersatz .ja .nein m = .mindestens (2 * m) := rfl

/-- § 7 Abs 5 Vbg. ADG: Ergebnis der Glaubhaftmachung für die Beweislast. `gegenseiteMussBeweisen`: die Gegenseite muss
beweisen, dass es wahrscheinlicher ist, dass kein unzulässiger Grund maßgebend war (Maßstab „wahrscheinlicher“).
`keineVerlagerung`: ohne Glaubhaftmachung keine Verlagerung (Lesart). -/
inductive Beweisfolge where
  | gegenseiteMussBeweisen
  | keineVerlagerung
  | offen
  deriving DecidableEq, Repr

/-- Die Beweisfolge hängt davon ab, ob die Diskriminierung glaubhaft gemacht ist (`ja`), nicht (`nein`) oder ob das offen
ist. -/
def beweisfolge : Wertung → Beweisfolge
  | .ja => .gegenseiteMussBeweisen
  | .nein => .keineVerlagerung
  | .offen => .offen

/-- Ausgewiesen (folgt aus der Definition): die Beweislast verlagert sich nur nach einer Glaubhaftmachung. -/
theorem gegenbeweis_nur_bei_glaubhaft_vbg (w : Wertung)
    (h : beweisfolge w = .gegenseiteMussBeweisen) : w = .ja := by
  cases w with
  | ja => rfl
  | nein => simp [beweisfolge] at h
  | offen => simp [beweisfolge] at h

/-- Nicht-Leerheit: alle drei Ausgänge kommen vor. -/
example : beweisfolge .ja = .gegenseiteMussBeweisen := rfl
example : beweisfolge .nein = .keineVerlagerung := rfl
example : beweisfolge .offen = .offen := rfl

/-- Erster Tag, für den die Beträge und Fristen der §§ 7 und 9 geprüft sind: 22. 2. 2017 (RIS-Fassung bis 12. 7. 2023,
Wortlaut gleich; Kopf, Geltungsbeginn). Vorgänge davor sind nicht geprüft. -/
def geltungsbeginn : Grundlagen.Datum := ⟨2017, 2, 22⟩

/-- Ergebnis am `stichtag`: `none`, wenn der Vorgang vor dem Geltungsbeginn liegt (diese Fassung sagt dazu nichts). -/
def amStichtag {α : Type} (stichtag : Grundlagen.Datum) (x : α) : Option α :=
  if Grundlagen.Datum.le geltungsbeginn stichtag then some x else none

/-- Frist am `stichtag` (siehe `fristFuer`). -/
def fristAm (stichtag : Grundlagen.Datum) (a : Anspruch) : Option Frist :=
  amStichtag stichtag (fristFuer a)

/-- Mindestbetrag am `stichtag` (siehe `mindestEntschaedigung`). -/
def mindestAm (stichtag : Grundlagen.Datum) (a : Anspruch) (w : Wertung) : Option Mindestbetrag :=
  amStichtag stichtag (mindestEntschaedigung a w)

/-- Grenzfall: der Tag vor dem 22. 2. 2017 ist nicht geprüft, der Tag selbst gilt. -/
example : fristAm ⟨2017, 2, 21⟩ .kuendigung = none := by decide
example : fristAm ⟨2017, 2, 22⟩ .kuendigung = some (.monate 1) := by decide
example : mindestAm ⟨2017, 2, 22⟩ .belaestigung .ja = some (.cent 100000) := by decide

/-- Der Fristbeginn je Anspruch, wie er im Gesetz steht. -/
theorem beginn_tabelle_vbg :
    beginnFuer .belaestigung = .kenntnis ∧
    beginnFuer .diskriminierung = .kenntnis ∧
    beginnFuer .bewerbung = .kenntnis ∧
    beginnFuer .aufstieg = .kenntnis ∧
    beginnFuer .kuendigung = .kenntnis := by decide

end AustrianLawLean.VbgADG
