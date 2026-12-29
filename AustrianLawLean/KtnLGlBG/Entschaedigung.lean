import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Landes-Gleichbehandlungsgesetz 2022 (K-LGlBG 2022): Mindestentschädigung, Bewerbungsersatz, Fristen, Beweislast

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 28. Dezember 2026 (Gesetzesnummer 20000387, in Kraft seit 1. 1. 2022 laut RIS-Kopf).
Quellen (RIS, Landesnormen, CC BY 4.0): § 18 (LKT40015891), § 27 (LKT40015900), § 30 (LKT40015903),
§ 32 (LKT40015905), § 35 (LKT40015908), § 36 (LKT40015909), § 79 (LKT40015952).

## Geltungsbeginn

Die Fassung ist die des RIS-Abrufs vom 28. 12. 2026; alle genannten Paragraphen gelten seit 1. 1. 2022 (RIS-Index, keine
frühere Fassung). Die Übergangsbestimmung § 79 übernimmt die vor dem Inkrafttreten bei der Gleichbehandlungskommission nach dem
K-LGBG 1994 anhängigen Beschwerden; § 79 Abs 14 und 15 nehmen Stellen aus, für die vor dem Inkrafttreten bereits eine
Ausschreibung erfolgt ist. Für Fälle vor dem 1. 1. 2022 gibt die Funktion `fristAm` kein Ergebnis (`none`).

## Befunde

* **Mindestbetrag von 1 000 Euro für jede persönliche Beeinträchtigung.** § 30 gibt der betroffenen Person Anspruch auf
  angemessenen Schadenersatz, „mindestens jedoch auf einen Schadenersatz in Höhe von € 1.000,-“. Das ist eine allgemeine Vorschrift,
  nicht auf eine Belästigung beschränkt. Für die Belästigung wiederholt § 27 Abs 3 den Betrag, wenn der Nachteil nicht in einer
  Vermögenseinbuße besteht (`mindestSchadenersatz`).
* **Bewerbung: zwei Untergrenzen als Eingaben.** Nach § 18 Abs 2 beträgt der Ersatzanspruch mindestens drei Monatsbezüge, wenn die
  Bewerberin bei diskriminierungsfreier Auswahl die Stelle erhalten hätte (Ziffer 1). Hätte sie die Stelle wegen besserer Eignung der
  anderen Bewerberin auch ohne Diskriminierung nicht erhalten, sind es mindestens ein Monatsbezug der Gehaltsstufe 2 der Dienstklasse V
  (Ziffer 2). Beide Beträge sind Eingaben. Welcher Monatsbezug in Ziffer 1 gemeint ist, sagt der Wortlaut nicht: Lesart, der
  Monatsbezug der Stelle. Ob der Betrag des § 18 Abs 2 neben dem allgemeinen Mindestbetrag des § 30 gilt oder ihn ersetzt, sagt der
  Wortlaut nicht: offen, nicht zusammengerechnet.
* **Beweislast voll beim Beklagten.** Nach § 36 hat die betroffene Person die Tatsachen glaubhaft zu machen, die eine Diskriminierung
  vermuten lassen. Die beklagte Partei hat dann zu beweisen, dass keine Diskriminierung vorgelegen ist. Der Maßstab ist ein anderer
  als im Bgld. GADG, wo es nur auf die überwiegende Wahrscheinlichkeit ankommt.
* **Fristen mit einer Ziffer 3 zweimal.** § 32 Abs 2 zählt im RIS-Text zweimal die Ziffer 3: Ansprüche nach § 25 Abs 3 binnen sechs
  Monaten, Ansprüche wegen Belästigung nach § 27 binnen eines Jahres ab Beendigung der Belästigung. Das Modell führt beide.

## Nicht modelliert

* Die Diskriminierungsverbote selbst, die Rechtfertigungsgründe, das Benachteiligungsverbot und die Rechtsfolgen der Beendigung: modelliert sind nur Entschädigung, Bewerbungsersatz, Fristdauern und Beweislast.
* Die Hemmung nach § 35 (Antrag auf ein Gutachten der Gleichbehandlungskommission, amtswegiges Tätigwerden) und der Lauf nach der
  Zustellung (mindestens drei Monate, § 35 Abs 2). Die Fristen hier gelten ohne Hemmung.
* Die Verjährung nach § 32 Abs 2 Z 4 (drei Jahre nach § 1486 oder § 1489 ABGB) für die Ansprüche nach §§ 19, 20, 21, 24, 26 und 38
  Abs 3 und 5.
* Das Fristende (Wochenende, Feiertag, § 33 AVG oder § 903 ABGB). Hier wird nur die Dauer genannt.
* Die Höhe der Entschädigung über den Mindestbetrag hinaus (Bemessungsgrundsatz, kein Betrag).
* Die Ansprüche bei vertraglichen Dienstnehmerinnen (§§ 19 bis 25), beim beruflichen Aufstieg (§ 22, § 26) mit ihren Beträgen: nicht
  in diesem Modul.
* Beamtinnen: die Geltendmachung bei der Dienstbehörde (§ 33), bei Belästigung (§ 34) und die Beweislast vor der Dienstbehörde
  (§ 37) sind nicht modelliert; ebenso die Fristen dieser Verfahren.
* Die Ansprüche nach § 28 wegen Verletzung nach § 14 (§ 32 Abs 3, Verjährung drei Jahre): nicht modelliert.
* Die Gemeinde-Förderung nach § 41 und § 42 (Förder- und Gleichstellungsgebot).
* Die Übergangsbestimmung § 79 über anhängige Beschwerden der Gleichbehandlungskommission und die Ausnahmen des § 79 Abs 14
  (Ausschreibung vor dem Inkrafttreten) und Abs 15 (§ 41 bei Gemeinden).
* Die Rechtsprechung zu § 36 ist nicht gesucht.

## Keine Judikatur

Abfrage am 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Landes-Gleichbehandlungsgesetz Kärnten‘, Justiz und
Landesverwaltungsgericht): keine Treffer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 Abs 2, § 27 Abs 3, § 30, § 32 Abs 2 und § 36 K-LGlBG 2022 | `mindestSchadenersatz`, `ersatzBewerbungMindestCent`, `beweisfolge`

namespace AustrianLawLean.KtnLGlBG

open Grundlagen.Wertung

/-- Ansprüche, für die § 32 Abs 2 eine Frist für die gerichtliche Geltendmachung setzt. -/
inductive Anspruch where
  /-- § 18 und § 22, § 32 Abs 2 Z 1: Bewerbung und beruflicher Aufstieg. -/
  | bewerbung
  /-- § 25 Abs 1 und 2, § 32 Abs 2 Z 2: Anfechtung oder Feststellungsklage bei Kündigung, Entlassung, Auflösung. -/
  | anfechtungKuendigung
  /-- § 25 Abs 3, § 32 Abs 2 Z 3 (erste Ziffer 3): übrige Ansprüche aus einer Kündigung. -/
  | kuendigungSonstige
  /-- § 27, § 32 Abs 2 Z 3 (zweite Ziffer 3): Belästigung durch Dienstgeberin oder Belästigerin. -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Dauer einer Frist: in Tagen oder Monaten. -/
inductive Frist where
  | tage (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 32 Abs 2 Z 1 bis 3: Dauer der Frist zur gerichtlichen Geltendmachung. Der Beginn richtet sich nach dem Absatz: Ablauf des
Tages der Kenntnis (Z 1), Zugang (Z 2), Zeitpunkt der Beendigung (Z 3). Die Hemmung nach § 35 ist nicht berücksichtigt. -/
def fristFuer : Anspruch → Frist
  | .bewerbung => .monate 6
  | .anfechtungKuendigung => .tage 14
  | .kuendigungSonstige => .monate 6
  | .belaestigung => .monate 12

/-- Ausgewiesen (Entfaltung der Tabelle): 14 Tage für die Anfechtung, sechs Monate für die übrige Kündigung. -/
example : fristFuer .anfechtungKuendigung = .tage 14 := rfl

/-- Nicht-Leerheit: die Frist für Anfechtung ist kürzer als die für die übrige Kündigung. -/
example : fristFuer .anfechtungKuendigung ≠ fristFuer .kuendigungSonstige := by decide

/-- Nicht-Leerheit: die Belästigung hat eine längere Frist (ein Jahr) als die Bewerbung (sechs Monate). -/
example : fristFuer .belaestigung = .monate 12 ∧ fristFuer .bewerbung = .monate 6 := ⟨rfl, rfl⟩

/-- § 30 Satz 2 und § 27 Abs 3: Mindestbetrag des Schadenersatzes für die persönliche Beeinträchtigung in Cent
(100 000 Cent = 1 000 Euro). -/
def mindestSchadenersatzCent : Nat := 100000

/-- Ergebnis des Mindestbetrags. `cent n`: der Mindestbetrag gilt. `nichtFaellig`: der Nachteil besteht nur in einer
Vermögenseinbuße, dann gibt es keinen Anspruch auf Ersatz der persönlichen Beeinträchtigung. `offen`: unklar. -/
inductive Mindestbetrag where
  | cent (n : Nat)
  | nichtFaellig
  | offen
  deriving DecidableEq, Repr

/-- § 30 Satz 2 und § 27 Abs 3: `persoenlicheBeeintraechtigung` (Eingabe) ist `ja`, wenn eine persönliche
Beeinträchtigung vorliegt. Bei der Belästigung verlangt § 27 Abs 3, dass der Nachteil nicht nur in einer Vermögenseinbuße
besteht; § 30 nennt diese Einschränkung nicht. Gilt nach dem Wortlaut des § 30 („die betroffene Person“) für alle Ansprüche des Gesetzes; wie er neben
§ 18 Abs 2 wirkt, ist offen (Kopf). -/
def mindestSchadenersatz : Wertung → Mindestbetrag
  | .ja => .cent mindestSchadenersatzCent
  | .nein => .nichtFaellig
  | .offen => .offen

/-- Beispiele: der Mindestbetrag gilt bei persönlicher Beeinträchtigung, sonst nicht. -/
example : mindestSchadenersatz .ja = .cent 100000 := rfl
example : mindestSchadenersatz .nein = .nichtFaellig := rfl

/-- § 18 Abs 2 Ziffern 1 und 2: die Fälle des Bewerbungsersatzes. Ziffer 1 (hätte die Stelle erhalten), Ziffer 2
(im Aufnahmeverfahren diskriminiert, aber die Stelle wegen besserer Eignung auch ohne Diskriminierung nicht erhalten).
Die Zuordnung ist eine Tatfrage und Eingabe. -/
inductive Bewerbungsfall where
  /-- Ziffer 1: bei diskriminierungsfreier Auswahl hätte die Bewerberin die Stelle erhalten. -/
  | haetteStelleErhalten
  /-- Ziffer 2: im Aufnahmeverfahren diskriminiert, die Stelle wegen besserer Eignung aber auch ohne Diskriminierung nicht erhalten. -/
  | bessereEignungAnderer
  deriving DecidableEq, Repr

/-- § 18 Abs 2 in Cent. `monatsbezugCent` (Eingabe): der Monatsbezug der Stelle (Lesart für Ziffer 1); `gehaltsstufe2Cent`
(Eingabe): der Betrag der Gehaltsstufe 2 der Dienstklasse V. Ziffer 1: mindestens drei Monatsbezüge; Ziffer 2: mindestens ein
Betrag der Gehaltsstufe 2. -/
def ersatzBewerbungMindestCent (f : Bewerbungsfall) (monatsbezugCent gehaltsstufe2Cent : Nat) : Nat :=
  match f with
  | .haetteStelleErhalten => 3 * monatsbezugCent
  | .bessereEignungAnderer => gehaltsstufe2Cent

/-- Nicht-Leerheit: beide Fälle geben verschiedene Beträge, wenn die Eingaben es verlangen. -/
example : ersatzBewerbungMindestCent .haetteStelleErhalten 300000 120000 = 900000 := rfl
example : ersatzBewerbungMindestCent .bessereEignungAnderer 300000 120000 = 120000 := rfl

/-- § 36: Ergebnis der Glaubhaftmachung. -/
inductive Beweisfolge where
  /-- Die beklagte Partei muss beweisen, dass keine Diskriminierung vorgelegen ist (voller Beweis). -/
  | beklagteMussBeweisen
  /-- Ohne Glaubhaftmachung keine Verlagerung (Lesart: der Wortlaut knüpft die Beweislast an die Glaubhaftmachung). -/
  | keineVerlagerung
  | offen
  deriving DecidableEq, Repr

/-- § 36 Satz 1 und 2: die Beweislast verlagert sich erst mit der Glaubhaftmachung der Tatsachen. -/
def beweisfolge : Wertung → Beweisfolge
  | .ja => .beklagteMussBeweisen
  | .nein => .keineVerlagerung
  | .offen => .offen

/-- Ausgewiesen (folgt aus der Definition): die volle Beweislast des Beklagten gibt es nur nach gelungener Glaubhaftmachung. -/
theorem gegenbeweis_nur_bei_glaubhaft_ktn (w : Wertung)
    (h : beweisfolge w = .beklagteMussBeweisen) : w = .ja := by
  cases w with
  | ja => rfl
  | nein => simp [beweisfolge] at h
  | offen => simp [beweisfolge] at h

/-- Nicht-Leerheit: alle drei Ausgänge kommen vor. -/
example : beweisfolge .ja = .beklagteMussBeweisen := rfl
example : beweisfolge .nein = .keineVerlagerung := rfl
example : beweisfolge .offen = .offen := rfl

/-- Erster Tag der geprüften Fassung: 1. 1. 2022 (RIS, Inkrafttreten des K-LGlBG 2022; Kopf, Geltungsbeginn). -/
def geltungsbeginn : Grundlagen.Datum := ⟨2022, 1, 1⟩

/-- Ergebnis am `stichtag`: `none`, wenn der Vorgang vor dem Geltungsbeginn liegt (diese Fassung sagt dazu nichts). -/
def amStichtag {α : Type} (stichtag : Grundlagen.Datum) (x : α) : Option α :=
  if Grundlagen.Datum.le geltungsbeginn stichtag then some x else none

/-- Frist am `stichtag` (siehe `fristFuer`). -/
def fristAm (stichtag : Grundlagen.Datum) (a : Anspruch) : Option Frist :=
  amStichtag stichtag (fristFuer a)

/-- Mindestbetrag am `stichtag` (siehe `mindestSchadenersatz`). -/
def mindestAm (stichtag : Grundlagen.Datum) (w : Wertung) : Option Mindestbetrag :=
  amStichtag stichtag (mindestSchadenersatz w)

/-- Grenzfall: der Tag vor dem Geltungsbeginn ist nicht geprüft, der 1. 1. 2022 gilt. -/
example : fristAm ⟨2021, 12, 31⟩ .bewerbung = none := by decide
example : fristAm ⟨2022, 1, 1⟩ .bewerbung = some (.monate 6) := by decide
example : mindestAm ⟨2021, 12, 31⟩ .ja = none := by decide
example : mindestAm ⟨2022, 1, 1⟩ .ja = some (.cent 100000) := by decide

end AustrianLawLean.KtnLGlBG
