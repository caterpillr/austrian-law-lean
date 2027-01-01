import AustrianLawLean.NOeGBezG.Amtsbezug

/-!
# NÖ Gemeinde-Bezügegesetz: Bürgermeisterpension, Abfindung und Beitrag (§§ 11 Abs 1, 12 Abs 1, 12 Abs 4, 13 Abs 3, 17 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000131, Gesamttext in Kraft am 1. Jänner 2027.
Fassung (Dokumentnummern): § 11 `LNO40002065`, § 12 `LNO40002066`, § 13 `LNO40002067`, § 17 `LNO40002074`; nach dem RIS-Index seit 1. Jänner 2015.

## Geltungsbereich

Nach § 22 Abs 1 können Pensionsansprüche nur Bürgermeister erwerben, die mit Ablauf des 30. Juni 1998 zehn Jahre Amtszeit haben.
Für sie gilt nach § 22 Abs 3 Z 2 lit a der Abschnitt III (also §§ 12, 13, 17) für Zeiträume nach dem 30. Juni 1998 mit Ausnahme
von § 11 (Abfindung) und § 15 (Ruhen). Für alle anderen Bürgermeister gilt nach § 25 Abs 1 das NÖ Landes- und
Gemeindebezügegesetz 1997 (Dokumentnummern nicht in diesem Modul). Die Funktionen hier verlangen deshalb als Eingabe die
Amtszeit bis zum 30. Juni 1998 (`monateBis1998`) und prüfen die Zugehörigkeit zu diesem Kreis nicht.

Wörtlich (§ 12 Abs 1 Z 1): „mit dem auf das Ausscheiden aus dem Amt folgenden Monatsersten, wenn er das 738. Lebensmonat
(61 Jahre und 6 Monate) vollendet hat;“
Wörtlich (§ 12 Abs 1, Schlussteil): „Bruchteile eines Jahres werden, wenn sie mindestens sechs Monate betragen, als ein volles
Jahr gerechnet, andernfalls bleiben sie unberücksichtigt“

## Annahmen

* **Amtszeit in Monaten:** Eingabe, die anspruchsbegründende Amtszeit nach § 13 Abs 2 (einschließlich der Zeiten nach § 10
  Abs 3 und der Regierungskommissär-Zeiten, ohne die Zeiten, für die eine einmalige Zuwendung nicht zurückgezahlt wurde).
  `monateBis1998` ist dieselbe Zählung bis zum 30. Juni 1998 (§ 22 Abs 1).
* **Lebensalter in Monaten:** Eingabe; die Vollendung des 738. Lebensmonats ist `lebensmonateBeiAusscheiden ≥ 738`.
* **Bruchteile (§ 12 Abs 1 Schlussteil):** Für § 12 Abs 1 und für § 11 Abs 1 (über § 12 Abs 1 letzter Satz) gilt die
  Abrundung ‚ab sechs Monaten volles Jahr‘ wörtlich. Für die Steigerung in § 13 Abs 3 („für jedes weitere Jahr“) wendet
  `pensionsProzent` dieselbe Zählung an; das ist eine **Lesart**. Die Zählung nach vollen Jahren ist als `pensionsProzentVolleJahre`
  daneben gestellt.
* **Bemessungsgrundlage (§ 13 Abs 1):** der zuletzt bezogene Amtsbezug in Cent, eine Eingabe.
* **Geld in Cent** wie in `Amtsbezug`; ohne Rundungsregel gibt es keinen Betrag, wenn der Anteil nicht ohne Rest aufgeht.

## Befunde

* Ein Bürgermeister mit weniger als zehn Amtsjahren bis zum 30. Juni 1998 oder insgesamt hat nach § 22 Abs 1 und § 12 Abs 1
  keinen Pensionsanspruch nach diesem Gesetz (`beginn`, `pensionsProzent`). Die Schwelle liegt bei 114 Monaten: 9 Jahre und
  6 Monate zählen als zehn Jahre (`amtsjahre_zehn_genau_ab_114`).
* Die Pension ist nie höher als 80 v.H. der Bemessungsgrundlage (`pension_hoechstens_80`).
* Beispiel: Nach 126 Monaten Amtszeit ergeben die Rundung und die Lesart 53 v.H., die Zählung nach vollen Jahren 50 v.H.
* Die Abfindung nach § 11 Abs 1 ist nur für Amtszeiten von 5 bis 9 Jahren bestimmt (`abfindung_nur_5_bis_9`); für Zeiträume nach
  dem 30. Juni 1998 ist § 11 nach § 22 Abs 3 Z 2 lit a ausgenommen.
* Der Beitrag von 11,75 v.H. ist bei einem Bezug mit ganzzahligem Cent-Ergebnis bestimmt (Beispiel 1.000.000 und 1.000.001 Cent).

## Geltungsbeginn

Die Fassung gilt nach dem RIS-Index seit 1. Jänner 2015. Der Gesamttext endet mit § 29; ein eigener Satz zum Inkrafttreten
steht darin nicht. Die Lebensmonat-Tabelle des § 27 betrifft den Anfall der Pension bis Juni 2007 (720 bis 736 Lebensmonate),
nicht den Amtsbeginn; sie ist nicht modelliert. `beginnStichtag` gibt vor 2015 `none` aus, weil dort dieser Text nicht gilt.

## Rechtsprechung

* Suche nach der Norm (`judikatur "Gemeinde-BezügeG NÖ"`, Vwgh, Vfgh, Justiz: 0 Treffer) und nach dem Wort
  ‚Bürgermeisterpension‘ (Vwgh, Rechtssätze): zwei Treffer, beide zur Vorgängerfassung GdBezügeG NÖ 1975. Der Wortlaut der
  Rechtssätze wurde über die RIS-Suche gelesen; die Entscheidungstexte selbst nicht.
  VwGH ECLI:AT:VWGH:2014:2010120176.X01 (2010/12/0176, 20. Oktober 2014) betrifft Optionsfälle der Vorgängerfassung (§§ 23, 24 GdBezügeG 1975):
  zehn Jahre Amtszeit und nur Zeiten vor dem 1. Juli 1998 für die Bemessung. Das steht nicht für dieses Gesetz und wird hier nicht
  übertragen (Analogie, nicht angewandt).
  VwGH ECLI:AT:VWGH:1997:1994120077.X01 (94/12/0077, 19. März 1997) betrifft die Hinterbliebenenpension (§ 14) der Vorgängerfassung; nicht modelliert.
* Lvwg-Treffer (`Amtsbezug`) betreffen Reisegebühren, nicht die Pension.

## Nicht modelliert

* § 12 Abs 1 Z 3 (Unfähigkeit zur weiteren Amtsausübung): Z 2 und Z 3 bilden einen Satz, der mit dem auf die Vollendung des
  738. Lebensmonats folgenden Monatsersten oder dem Monatsersten nach dem Eintritt der Unfähigkeit beginnt. Z 3 braucht ein
  Datum der Unfähigkeit; § 12 Abs 2 verweist auf § 65 GBDO in älterer Fassung. Kein Ergebnis für Z 3.
* § 12 Abs 2 und 3 (Verweise auf § 65 GBDO in älterer Fassung, Ruhegenuss wegen Dienstunfähigkeit): verweist auf fremde Fassungen.
* § 12 Abs 4 Satz 1 (Pension zwölfmal im Jahr, monatlich im Vorhinein): die Auszahlungsweise wird nicht geprüft; die Sonderzahlung
  nach Satz 2 ist `pensionsSonderzahlung`.
* § 13 Abs 3 Satz 2 (Kürzung um 1/320 je Monat vor dem frühesten Pensionsbeginn, höchstens 72/320; verweist auf § 58 Abs 2 und 3 GBDO):
  die Reichweite der Verweisung ist nicht geklärt, deshalb nicht gerechnet.
* § 11 Abs 1 Sonderzahlungsanteil der Abfindung: der aliquote Anteil der Sonderzahlungen ist nicht als Rechenregel bestimmt.
* § 11 Abs 2 bis 4 (Rückerstattung und Hinterbliebene), § 14 bis § 14c (Hinterbliebenenpension, Waisenpension).
* § 15 (Ruhen bei Amtsbezug, Erlöschen bei Wählbarkeitsverlust), § 16 Abs 2 (erhöhter Beitrag auf Leistungen über der ASVG-Höchstbeitragsgrundlage; die Grundrate stammt aus § 85a GBDO, nicht im Text).
* § 17 Abs 1 Satz 2 (im Fall des § 10 Abs 3 ist der Beitrag von der Entschädigung der Vertretungsperson zu leisten): nicht modelliert.
* § 17a (Beiträge an Interessenvertretungen), §§ 18 bis 29 (Übergangsrecht, §§ 22 bis 25 siehe Geltungsbereich).
-/

-- Modultabelle: §§ 11 Abs 1, 12 Abs 1 und 4, 13 Abs 3, 17 Abs 1 NÖ GBezG | `beginn`, `pensionsProzent`, `abfindungsFaktor`, `beitrag`

namespace AustrianLawLean.NOeGBezG.Pension

open Grundlagen.Wertung AustrianLawLean.NOeGBezG.Amtsbezug

/-- Amtsjahre nach dem Schlussteil von § 12 Abs 1: Bruchteile ab sechs Monaten zählen als volles Jahr, kleinere bleiben
    unberücksichtigt. Beispiel: 114 Monate sind 9 Jahre und 6 Monate, also 10 Jahre; 113 Monate sind 9 Jahre. -/
def amtsjahre (monate : Nat) : Nat :=
  monate / 12 + (if 6 ≤ monate % 12 then 1 else 0)

/-- Ab 114 Monaten hat man zehn Amtsjahre, bis 113 Monate sind es höchstens neun (§ 12 Abs 1, Schwelle der zehn Jahre). -/
theorem amtsjahre_zehn_genau_ab_114 (monate : Nat) : 10 ≤ amtsjahre monate ↔ 114 ≤ monate := by
  unfold amtsjahre
  split <;> omega

example : amtsjahre 113 = 9 ∧ amtsjahre 114 = 10 ∧ amtsjahre 119 = 10 ∧ amtsjahre 120 = 10 := by
  decide

/-- Ergebnis von § 12 Abs 1 Z 1 und 2 für einen Bürgermeister, der mit `monate` Amtszeit in dem Lebensalter
    `lebensmonateBeiAusscheiden` aus dem Amt scheidet. -/
inductive Beginn where
  /-- Z 1: Das 738. Lebensmonat ist bei Ausscheiden vollendet; die Pension beginnt mit dem Monatsersten nach dem Ausscheiden. -/
  | monatNachAusscheiden
  /-- Z 2: Früheres Ausscheiden. Die Pension beginnt mit dem Monatsersten nach der Vollendung des 738. Lebensmonats
      (Satzbau von Z 2 und Z 3, siehe Kopf; die Lesart ist im Kopf genannt). -/
  | mitVollendung738
  /-- Kein Anspruch nach Z 1 und 2 (zehn Amtsjahre bis 30. Juni 1998 und insgesamt, § 22 Abs 1 und § 12 Abs 1). Z 3 ist nicht geprüft. -/
  | keinAnspruch
  deriving DecidableEq, Repr

/-- Beginn der Bürgermeisterpension nach § 12 Abs 1 Z 1 und 2. `monateBis1998` ist die Amtszeit bis 30. Juni 1998 (§ 22 Abs 1). -/
def beginn (monateBis1998 monate lebensmonateBeiAusscheiden : Nat) : Beginn :=
  if amtsjahre monateBis1998 < 10 ∨ amtsjahre monate < 10 then .keinAnspruch
  else if 738 ≤ lebensmonateBeiAusscheiden then .monatNachAusscheiden
  else .mitVollendung738

/-- Wie `beginn`, aber nur für Ausscheiden ab der Fassung 2015 (`stichtag` ist das Jahr des Ausscheidens; vor 2015 `none`). -/
def beginnStichtag (stichtag monateBis1998 monate lebensmonateBeiAusscheiden : Nat) : Option Beginn :=
  if stichtag < 2015 then none else some (beginn monateBis1998 monate lebensmonateBeiAusscheiden)

/-- Zehn Amtsjahre bis 30. Juni 1998 (§ 22 Abs 1) als Eingabe-Prüfung: `ja` bei zehn Jahren, sonst `nein`. Die Amtszeit bis
    zu diesem Tag ist eine Tatsache und wird vom Aufrufer geliefert. -/
def altfallZehnJahre (monateBis1998 : Nat) : Wertung :=
  if 10 ≤ amtsjahre monateBis1998 then .ja else .nein

example : beginn 120 120 800 = .monatNachAusscheiden ∧ beginn 120 120 700 = .mitVollendung738 ∧
    beginn 113 113 800 = .keinAnspruch ∧ beginn 120 120 737 = .mitVollendung738 ∧
    beginn 120 120 738 = .monatNachAusscheiden ∧ beginn 120 119 800 = .monatNachAusscheiden ∧
    beginn 113 120 800 = .keinAnspruch := by
  decide

/-- Prozentsatz der Bürgermeisterpension vom Bemessungsgrundlage (§ 13 Abs 3): 50 v.H. nach zehn Jahren, je weiterem Jahr
    3 v.H., höchstens 80 v.H. `none`, wenn es keinen Anspruch gibt. Die Zählung der Jahre ist eine Lesart (Kopf). -/
def pensionsProzent (monateBis1998 monate : Nat) : Option Nat :=
  if amtsjahre monateBis1998 < 10 ∨ amtsjahre monate < 10 then none
  else some (min 80 (50 + 3 * (amtsjahre monate - 10)))

/-- Gegenstück zu `pensionsProzent` mit der Zählung nach vollen Jahren (ohne Abrundung ab sechs Monaten). Sie ist die andere
    Lesart von § 13 Abs 3 und weicht ab, sobald ein Bruchteil ab sechs Monaten vorliegt. -/
def pensionsProzentVolleJahre (monate : Nat) : Option Nat :=
  if monate / 12 < 10 then none
  else some (min 80 (50 + 3 * (monate / 12 - 10)))

example : pensionsProzent 120 120 = some 50 ∧ pensionsProzent 132 132 = some 53 ∧
    pensionsProzent 240 240 = some 80 ∧ pensionsProzent 360 360 = some 80 ∧ pensionsProzent 108 108 = none ∧
    pensionsProzent 126 126 = some 53 ∧ pensionsProzentVolleJahre 126 = some 50 := by
  decide

/-- Die Pension ist nie höher als 80 v.H. der Bemessungsgrundlage. -/
theorem pension_hoechstens_80 (monateBis1998 monate p : Nat) (h : pensionsProzent monateBis1998 monate = some p) :
    p ≤ 80 := by
  unfold pensionsProzent at h
  split at h
  · simp at h
  · have h' := Option.some.inj h
    subst h'
    omega

/-- Bürgermeisterpension in Cent (§ 13 Abs 3), `none` ohne Anspruch. -/
def pensionsBetrag (bemessungCent monateBis1998 monate : Nat) : Option Geld :=
  (pensionsProzent monateBis1998 monate).map (fun p => anteil bemessungCent (p * 100))

example : pensionsBetrag 400000 120 120 = some (.cent 200000) ∧ pensionsBetrag 400000 108 108 = none := by
  decide

/-- Sonderzahlung auf die Bürgermeisterpension: 50 v.H. der Pension je Kalendervierteljahr (§ 12 Abs 4), mit dem Betrag des
    Auszahlungsmonats. Ohne Rest in Cent, sonst `rundungOffen`. -/
def pensionsSonderzahlung (pensionCent : Nat) : Geld :=
  anteil pensionCent 5000

example : pensionsSonderzahlung 200000 = .cent 100000 ∧ pensionsSonderzahlung 200001 = .rundungOffen := by
  decide

/-- Faktor der Abfindung nach § 11 Abs 1: 5 Jahre das Vierfache, 6 das Fünffache, …, 9 das Achtfache des Amtsbezuges.
    Unter fünf Jahren gibt es keinen Faktor (§ 11 Abs 2, Rückerstattung), ab zehn Jahren den Pensionsanspruch.
    Für Zeiträume nach dem 30. Juni 1998 ist § 11 nach § 22 Abs 3 Z 2 lit a nicht anzuwenden. -/
def abfindungsFaktor (monate : Nat) : Option Nat :=
  if 5 ≤ amtsjahre monate ∧ amtsjahre monate ≤ 9 then some (amtsjahre monate - 1) else none

/-- Ein Faktor steht nur bei 5 bis 9 Amtsjahren. -/
theorem abfindung_nur_5_bis_9 (monate f : Nat) (h : abfindungsFaktor monate = some f) :
    5 ≤ amtsjahre monate ∧ amtsjahre monate ≤ 9 := by
  unfold abfindungsFaktor at h
  split at h
  · rename_i hc
    exact hc
  · simp at h

example : abfindungsFaktor 60 = some 4 ∧ abfindungsFaktor 113 = some 8 ∧ abfindungsFaktor 119 = none ∧
    abfindungsFaktor 48 = none := by
  decide

/-- Beitrag des Bürgermeisters (§ 17 Abs 1): 11,75 v.H. von Amtsbezug und Sonderzahlungen, im Abzugsweg einbehalten.
    Der Fall des § 10 Abs 3 (Beitrag der Vertretungsperson) ist nicht modelliert. -/
def beitrag (amtsbezugUndSonderzahlungenCent : Nat) : Geld :=
  anteil amtsbezugUndSonderzahlungenCent 1175

example : beitrag 1000000 = .cent 117500 ∧ beitrag 1000001 = .rundungOffen := by
  decide

end AustrianLawLean.NOeGBezG.Pension
