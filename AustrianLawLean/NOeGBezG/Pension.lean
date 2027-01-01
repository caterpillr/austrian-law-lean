import AustrianLawLean.NOeGBezG.Amtsbezug

/-!
# NÖ Gemeinde-Bezügegesetz: Bürgermeisterpension, Abfindung und Beitrag (§§ 11 Abs 1, 12 Abs 1, 13 Abs 3, 17 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000131, Gesamttext in Kraft am 1. Jänner 2027.
Fassung (Dokumentnummern): § 11 `LNO40002065`, § 12 `LNO40002066`, § 13 `LNO40002067`, § 17 `LNO40002074`, beide seit 1. Jänner 2015.
Die Übergangsbestimmungen (§§ 21 bis 29: Option 1998, Lebensmonat 720 bis 736 für Amtsbeginne bis 2007, Vorrang des
Landes- und Gemeindebezügegesetzes 1997) sind **nicht modelliert**. Die Funktionen gelten für Amtszeiten nach der Fassung
2015 und kennen kein Datum; für Bürgermeister nach § 23 oder vor 2007 ist das Ergebnis `offen`, es wird nicht gerechnet.

Wörtlich (§ 12 Abs 1 Z 1): „mit dem auf das Ausscheiden aus dem Amt folgenden Monatsersten, wenn er das 738. Lebensmonat
(61 Jahre und 6 Monate) vollendet hat;“
Wörtlich (§ 12 Abs 1, Schlussteil): „Bruchteile eines Jahres werden, wenn sie mindestens sechs Monate betragen, als ein volles
Jahr gerechnet, andernfalls bleiben sie unberücksichtigt“

## Geltungsbeginn

Die Fassung gilt nach dem RIS seit 1. Jänner 2015 (Dokumentnummern oben). Der Gesamttext endet mit § 29; ein eigener Satz zum Inkrafttreten steht darin nicht. Frühere Fassungen sind nicht modelliert. Für Festsetzungen vor 2015 gibt `festsetzbarStichtag` `none` aus.

## Annahmen

* **Amtszeit in Monaten:** Eingabe, die anspruchsbegründende Amtszeit nach § 13 Abs 2 (einschließlich der Zeiten nach § 10
  Abs 3 und der Regierungskommissär-Zeiten, ohne die Zeiten, für die eine einmalige Zuwendung nicht zurückgezahlt wurde).
* **Lebensalter in Monaten:** Eingabe; die Vollendung des 738. Lebensmonats ist `lebensmonateBeiAusscheiden ≥ 738`.
* **Bruchteile (§ 12 Abs 1 Schlussteil):** Für § 12 Abs 1 und für § 11 Abs 1 (über § 12 Abs 1 letzter Satz) gilt die
  Abrundung ‚ab sechs Monaten volles Jahr‘ wörtlich. Für die Steigerung in § 13 Abs 3 („für jedes weitere Jahr“) wendet das Modell
  dieselbe Zählung an. Das ist eine **Lesart**: Der Text sagt es für § 13 Abs 3 nicht ausdrücklich.
* **Bemessungsgrundlage (§ 13 Abs 1):** der zuletzt bezogene Amtsbezug in Cent, eine Eingabe. Änderungen des Gehaltes nach
  § 4 Abs 2 sind vom Aufrufer einzurechnen.
* **Geld in Cent** wie in `Amtsbezug`; ohne Rundungsregel gibt es keinen Betrag, wenn der Anteil nicht ohne Rest aufgeht.

## Befunde

* Ein Bürgermeister mit weniger als zehn anspruchsbegründenden Amtsjahren hat keinen Pensionsanspruch nach § 12 Abs 1
  (`beginn`, `pensionsProzent`). Die Schwelle liegt bei 114 Monaten: 9 Jahre und 6 Monate zählen als zehn Jahre
  (`amtsjahre_zehn_genau_ab_114`).
* Die Pension steigt um 3 v.H. je weiterem Jahr und ist bei 80 v.H. gedeckelt (`pension_hoechstens_80`).
* Die Abfindung gibt es nur für 5 bis 9 Amtsjahre; darunter ist es die Rückerstattung (§ 11 Abs 2), darüber die Pension.
* Der Beitrag von 11,75 v.H. ist nur bei einem Bezug mit ganzzahligem Cent-Ergebnis bestimmt.

## Rechtsprechung

* Suche nach der Norm (`judikatur "Gemeinde-BezügeG NÖ"`, Vwgh, Vfgh, Justiz: 0 Treffer) und nach dem Wort
  ‚Bürgermeisterpension‘ (Vwgh, Rechtssätze): zwei Treffer, beide zur Vorgängerfassung GdBezügeG NÖ 1975, nicht zu
  diesem Gesetz. VwGH ECLI:AT:VWGH:2014:2010120176.X01 (2010/12/0176, 20. Oktober 2014) betrifft den Optionsfall (§§ 23, 24 der
  Vorgängerfassung): zehn Jahre Amtszeit auch im Optionsfall, nur Zeiten vor dem 1. Juli 1998 bemessen die Pension. Dieser
  Rechtssatz steht für die Optionsfälle, die das Modell nicht rechnet; er wird hier nicht auf § 12 dieser Fassung übertragen
  (Analogie, nicht angewandt). VwGH ECLI:AT:VWGH:1997:1994120077.X01 (94/12/0077, 19. März 1997) betrifft die
  Hinterbliebenenpension (§ 14) der Vorgängerfassung; nicht modelliert.
* Lvwg-Treffer (`Amtsbezug`) betreffen Reisegebühren, nicht die Pension.

## Nicht modelliert

* § 12 Abs 1 Z 3 (Eintritt der Unfähigkeit zur weiteren Amtsausübung, Monatserster nach diesem Ereignis): braucht ein Datum
  der Unfähigkeit, das der Aufrufer liefert.
* § 12 Abs 1 Z 2 Wortlaut: Der Text nennt für den Fall des früheren Ausscheidens „mit dem auf die Vollendung des 738. Lebensmonats
  (61 Jahre und 6 Monate) oder“ und bricht dort ab; der Monatserste ist im Wortlaut nicht genannt. Das Modell gibt nur den
  Grund an, nicht den Monat (`mitVollendung738`). Lesart offen.
* § 12 Abs 2 und 3 (Verweise auf § 65 GBDO in älterer Fassung, Ruhegenuss wegen Dienstunfähigkeit): verweist auf fremde Fassungen.
* § 22 bis § 25 (Übergangsrecht für Amtszeiten nach dem 30. Juni 1998, Optionsrecht 1998, Vollübergang auf das Landes- und
  Gemeindebezügegesetz 1997): nicht modelliert; für Bürgermeister nach § 23 gibt es kein Ergebnis.
* § 13 Abs 3 Satz 2 (Kürzung um 1/320 je Monat vor dem frühesten Pensionsbeginn, höchstens 72/320; verweist auf § 58 Abs 2 und 3 GBDO):
  die Reichweite der Verweisung ist nicht geklärt, deshalb nicht gerechnet.
* § 11 Abs 1 Sonderzahlungsanteil der Abfindung: der aliquote Anteil der Sonderzahlungen ist nicht als Rechenregel bestimmt.
* § 12 Abs 4 Satz 1 (Pension zwölfmal im Jahr, monatlich im Vorhinein): die Auszahlungsweise wird nicht geprüft; die Sonderzahlung
  nach Satz 2 ist `pensionsSonderzahlung`.
* § 11 Abs 2 bis 4 (Rückerstattung und Hinterbliebene), § 14 bis § 14c (Hinterbliebenenpension, Waisenpension).
* § 15 (Ruhen bei Amtsbezug, Erlöschen bei Wählbarkeitsverlust), § 16 Abs 2 (erhöhter Beitrag auf Leistungen über der ASVG-Höchstbeitragsgrundlage; die Grundrate stammt aus § 85a GBDO, nicht im Text).
* § 17a (Beiträge an Interessenvertretungen), §§ 18 bis 29 (Übergangsrecht).

-/

-- Modultabelle: §§ 11 Abs 1, 12 Abs 1, 13 Abs 3, 17 Abs 1 NÖ GBezG | `beginn`, `pensionsProzent`, `abfindungsFaktor`, `beitrag`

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
  /-- Z 2: Früheres Ausscheiden. Die Pension beginnt mit der Vollendung des 738. Lebensmonats; der Monatserste ist im
      Wortlaut nicht genannt (siehe Kopf, Lesart offen). -/
  | mitVollendung738
  /-- Weniger als zehn Amtsjahre: kein Anspruch nach Z 1 und 2. -/
  | keinAnspruch
  deriving DecidableEq, Repr

/-- Beginn der Bürgermeisterpension nach § 12 Abs 1 Z 1 und 2 (Z 3, die Unfähigkeit, ist nicht modelliert). -/
def beginn (monate lebensmonateBeiAusscheiden : Nat) : Beginn :=
  if amtsjahre monate < 10 then .keinAnspruch
  else if 738 ≤ lebensmonateBeiAusscheiden then .monatNachAusscheiden
  else .mitVollendung738

example : beginn 120 800 = .monatNachAusscheiden ∧ beginn 120 700 = .mitVollendung738 ∧
    beginn 113 800 = .keinAnspruch ∧ beginn 119 800 = .monatNachAusscheiden ∧
    beginn 120 737 = .mitVollendung738 ∧ beginn 120 738 = .monatNachAusscheiden := by
  decide

/-- Wie `beginn`, aber nur für Ausscheiden ab der Fassung 2015 (`stichtag` ist das Jahr des Ausscheidens; vor 2015 `none`). -/
def beginnStichtag (stichtag monate lebensmonateBeiAusscheiden : Nat) : Option Beginn :=
  if stichtag < 2015 then none else some (beginn monate lebensmonateBeiAusscheiden)

/-- Prozentsatz der Bürgermeisterpension vom Bemessungsgrundlage (§ 13 Abs 3): 50 v.H. nach zehn Jahren, je weiterem Jahr
    3 v.H., höchstens 80 v.H. `none`, wenn es keinen Anspruch gibt. Die Zählung der Jahre ist eine Lesart (Kopf). -/
def pensionsProzent (monate : Nat) : Option Nat :=
  if amtsjahre monate < 10 then none
  else some (min 80 (50 + 3 * (amtsjahre monate - 10)))

example : pensionsProzent 120 = some 50 ∧ pensionsProzent 132 = some 53 ∧
    pensionsProzent 240 = some 80 ∧ pensionsProzent 360 = some 80 ∧ pensionsProzent 108 = none := by
  decide

/-- Die Pension ist nie höher als 80 v.H. der Bemessungsgrundlage. -/
theorem pension_hoechstens_80 (monate p : Nat) (h : pensionsProzent monate = some p) : p ≤ 80 := by
  unfold pensionsProzent at h
  split at h
  · simp at h
  · have h' := Option.some.inj h
    subst h'
    omega

/-- Bürgermeisterpension in Cent (§ 13 Abs 3), `none` ohne Anspruch. -/
def pensionsBetrag (bemessungCent monate : Nat) : Option Geld :=
  (pensionsProzent monate).map (fun p => anteil bemessungCent (p * 100))

example : pensionsBetrag 400000 120 = some (.cent 200000) ∧ pensionsBetrag 400000 108 = none := by
  decide

/-- Sonderzahlung auf die Bürgermeisterpension: 50 v.H. der Pension je Kalendervierteljahr (§ 12 Abs 4), mit dem Betrag des
    Auszahlungsmonats. Ohne Rest in Cent, sonst `rundungOffen`. -/
def pensionsSonderzahlung (pensionCent : Nat) : Geld :=
  anteil pensionCent 5000

example : pensionsSonderzahlung 200000 = .cent 100000 ∧ pensionsSonderzahlung 200001 = .rundungOffen := by
  decide

/-- Faktor der Abfindung nach § 11 Abs 1: 5 Jahre das Vierfache, 6 das Fünffache, …, 9 das Achtfache des Amtsbezuges.
    Unter fünf Jahren gibt es keinen Faktor (§ 11 Abs 2, Rückerstattung), ab zehn Jahren den Pensionsanspruch. -/
def abfindungsFaktor (monate : Nat) : Option Nat :=
  if 5 ≤ amtsjahre monate ∧ amtsjahre monate ≤ 9 then some (amtsjahre monate - 1) else none

example : abfindungsFaktor 60 = some 4 ∧ abfindungsFaktor 113 = some 8 ∧ abfindungsFaktor 119 = none ∧
    abfindungsFaktor 48 = none := by
  decide

/-- Beitrag des Bürgermeisters (§ 17 Abs 1): 11,75 v.H. von Amtsbezug und Sonderzahlungen, im Abzugsweg einbehalten. -/
def beitrag (amtsbezugUndSonderzahlungenCent : Nat) : Geld :=
  anteil amtsbezugUndSonderzahlungenCent 1175

example : beitrag 1000000 = .cent 117500 ∧ beitrag 1000001 = .rundungOffen := by
  decide

end AustrianLawLean.NOeGBezG.Pension
