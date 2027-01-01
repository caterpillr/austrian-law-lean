import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landes- und Gemeindebezügegesetz 1997: Bezug des Bürgermeisters (§ 15 Abs 1, § 14 Abs 1), Sonderzahlung (§ 5, § 17 Abs 2), Verkürzung (§ 19 Abs 4) und Bezugsfortzahlung (§ 6, § 17 Abs 3)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000052, Gesamttext in Kraft am 1. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrNO_20000052_2027-01-01.html`).
Fassung (Dokumentnummern): § 15 `LNO40070517` (seit 31. Jänner 2024), § 17 `LNO40070519` (seit 31. Jänner 2024),
§ 19 `LNO40067589` (seit 1. Jänner 2024), § 14 `LNO40067584` (seit 1. Jänner 2024), § 5 `LNO40000712` und § 6
`LNO40000713` (seit 1. Jänner 2015).

Wörtlich (§ 15 Abs 1): „Der Bezug des Bürgermeisters einer Gemeinde beträgt in den Gemeinden mit“ (dann die Stufen nach der
Einwohnerzahl, je als Anteil des Ausgangsbetrages nach § 2).

Wörtlich (§ 5): „Neben den Bezügen gebührt dem Landesorgan für jedes Kalendervierteljahr eine Sonderzahlung in der Höhe
von einem Sechstel der Summe der Bezüge, die ihm nach diesem Gesetz für das betreffende Kalendervierteljahr tatsächlich
zustehen (13. und 14. Monatsbezug).“

Wörtlich (§ 19 Abs 4): „Der Bezug des Bürgermeisters gemäß § 14 Abs. 1 bzw. § 15 Abs. 1 wird auf 80 v.H. gekürzt, wenn
dieser an der Amtsausübung länger als zwei Monate verhindert ist.“

## Geltungsbereich und Geltungsbeginn

Dieser Teil gilt für die Gemeindeorgane (§ 1 Abs 2) und, nach § 26 Abs 1 Z 2, seit 1. Juli 1998. Die hier gerechnete
Tabelle des § 15 Abs 1 gilt in der Fassung ab 31. Jänner 2024 (`LNO40070517`). Frühere Stichtage: `bezugCentStichtag`
gibt `none`, weil die Fassungen vor dem 31. Jänner 2024 (`LNO40067585`, `LNO40013421`, `LNO40000722`) hier nicht modelliert sind.
Städte mit eigenem Statut (§ 14) sind getrennt behandelt (`statutProzentFestsetzbar`).

## Annahmen

* **Ausgangsbetrag (§ 2):** Der Betrag ist eine Eingabe in Cent. Die Anpassungen des § 26 Abs 3 und 10 bis 13 (Übergangsregeln für bestimmte Jahre) sind nicht gerechnet; der Aufrufer setzt den Betrag ein, der gilt. Der Text nennt 7.267,3 Euro als Ausgangswert der Fassung bei
  Inkrafttreten; die jährliche Anpassung nach § 2 Abs 2 und die Kundmachung nach Abs 3 sind nicht im Gesamttext. Der
  Aufrufer setzt den Betrag ein, der am Stichtag gilt.
* **Einwohnerzahl (§ 15 Abs 2):** Eingabe, die der Summe aus Haupt- und weiteren Wohnsitzen am 30. November entspricht.
  Die Stufen sind inklusiv: bis zu 1.000 Einwohner sind 1.000 Einwohner eingeschlossen.
* **Rundung:** Weder § 5 noch § 15 noch § 19 Abs 4 regeln eine Rundung. Geht der Betrag nicht ohne Rest in Cent auf,
  ist das Ergebnis `rundungOffen`, nie eine gerundete Zahl.
* **Sonderzahlung (Lesart):** Die Summe der Bezüge eines Kalendervierteljahres ist die Eingabe. Für drei gleich hohe
  Monatsbezüge ergibt sich die Hälfte eines Monatsbezuges; die Rechnung selbst verlangt das Gesetz.
* **„länger als zwei Monate“ (§ 19 Abs 4):** Die Zählweise ist nicht geregelt. Die Eingabe ist deshalb eine Wertung, ohne
  Voreinstellung.
* **Bezugsfortzahlung (§ 17 Abs 3, mit § 6):** „je vollem Jahr der zusammenhängenden Funktionsausübung“ zählt nur ganze Jahre; ein
  Bruchteil eines Jahres zählt nicht (anders als in § 13 Abs 3 des OÖ Bürgermeisterbezügegesetzes, hier nicht modelliert).

## Befunde

* Der Bürgermeisterbezug sinkt mit der Einwohnerzahl nie (`bezugProzent_monoton`): eine größere Gemeinde hat nie einen kleineren Prozentsatz.
* Die Sonderzahlung ist bei ungeraden Monatsbeträgen ohne Rundungsregel nicht bestimmt (`sonderzahlung_drei_ungerade`).
* Die Bezugsfortzahlung ist eine Höchstdauer: drei Monate, je volles Jahr ein Monat mehr, höchstens sechs (§ 17 Abs 3, `fortzahlungMonate_grenzen`). Eine Untergrenze nennt der Text nicht.

## Rechtsprechung

* LVwG Niederösterreich, 4. Mai 2021, LVwG-AV-104/001-2021, ECLI:AT:LVWGNI:2021:LVwG.AV.104.001.2021 (Normen § 6, § 17 Abs 3),
  Rechtssatz zu § 6 Abs 1: »ein Antrag auf Bezugsfortzahlung innerhalb der gesetzlich vorgesehenen Anspruchsfrist zu stellen
  ist und diese Zeitspanne eine Verfallsfrist darstellt«. Das ist eine Auslegung des Antragserfordernisses (Verfallsfrist);
  die Länge der Frist steht nicht im Rechtssatz. Die Voraussetzung „Antrag bei Beendigung“ ist deshalb eine Wertung
  (`fortzahlung`, Parameter `antragRechtzeitig`), die das Modell nicht selbst prüft.
* Keine weiteren Rechtssätze zu §§ 5, 14, 15 und 19 Abs 4 in dieser Fassung gefunden. Suche nach der Norm im Bestand:
  Vwgh 20. Oktober 2014, 2010/12/0176 (Treffer ohne Normangabe, nicht gelesen; nicht ausgewertet), LVwG Niederösterreich,
  11. Mai 2021, LVwG-AV-1030/001-2020 (Normen § 22 Abs 3 Z 2 lit a und § 16 Abs 1, nicht diese Bestimmungen).

## Nicht modelliert

* § 2 Abs 1 bis 3 (Höhe und Anpassung des Ausgangsbetrages): Eingabe, siehe Annahmen.
* § 14 Abs 2 und 3 (Vize- und Stadtratsbezüge in Städten mit eigenem Statut) und § 15 Abs 3 bis 4 (Vize-, Stadtrats- und
  Gemeinderatsentschädigungen und Sitzungsgeld, Prozentsätze des Ausgangsbetrages, und Höchstgrenzen zum Bürgermeisterbezug): nicht in diesem Modul.
* § 18 (Festsetzung durch Verordnung) und § 26 Abs 7 (Verordnungen vor der Fassung 2024, nicht gerechnet).
* § 19 Abs 1 bis 3 (aliquote Anteile bei Beginn und Ende der Funktion), Abs 4 Satz 2 (Vertretungsentschädigung), Abs 4a bis 4b
  (Mutterschutz, Karenzzeit mit Kürzung auf 50 v.H.).
* § 6 Abs 1a (Anrechnung anderer Einkünfte und Bezüge auf die Fortzahlung), Abs 2 (Ende der Fortzahlung bei neuer Funktion
  oder Pension), Abs 4 (Ausschluss bei Verzicht oder unterlassenem Pensionsantrag), Abs 5 (Anrechnung früherer Leistungen).
* § 16 (Kommissionsgebühr), § 17 Abs 1 (Vorrang des höchsten Bezuges).
-/

-- Modultabelle: § 15 Abs 1 und 2, § 19 Abs 4, § 17 Abs 2 und 3 NÖ LBG 1997 | `bezugProzent_monoton`, `sonderzahlung_drei_ungerade`, `fortzahlungMonate_grenzen`

namespace AustrianLawLean.NOeLGBezG.Bezug

open Grundlagen.Wertung

/-- Ergebnis einer Geldrechnung. `cent n`: der Betrag in Cent. `rundungOffen`: der Betrag geht nicht ohne Rest in Cent auf,
    und das Gesetz regelt keine Rundung. `nichtAnwendbar`: der Tatbestand der Norm liegt nicht vor (kein Bezug dieser Art).
    `offen`: eine Voraussetzung der Rechnung ist offen. -/
inductive Geld where
  | cent (betrag : Nat)
  | rundungOffen
  | nichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- Anteil `hundertstelProzent / 10000` eines Betrags in Cent, nur wenn er ohne Rest aufgeht (keine Rundungsregel im Gesetz).
    Beispiel: 36 v.H. sind `hundertstelProzent = 3600`. -/
def anteil (betrag hundertstelProzent : Nat) : Geld :=
  if (betrag * hundertstelProzent) % 10000 = 0 then .cent (betrag * hundertstelProzent / 10000) else .rundungOffen

/-- § 15 Abs 1: Bezug des Bürgermeisters einer Gemeinde ohne eigenes Statut in ganzen v.H. des Ausgangsbetrages, nach der
    Einwohnerzahl (§ 15 Abs 2). Die Stufen sind inklusiv: bis 1.000, von 1.001 bis 2.500, von 2.501 bis 3.500, von 3.501 bis
    5.000, von 5.001 bis 10.000, von 10.001 bis 15.000, von 15.001 bis 20.000 und über 20.000 Einwohner. -/
def bezugProzent (einwohner : Nat) : Nat :=
  if einwohner ≤ 1000 then 36
  else if einwohner ≤ 2500 then 42
  else if einwohner ≤ 3500 then 48
  else if einwohner ≤ 5000 then 53
  else if einwohner ≤ 10000 then 61
  else if einwohner ≤ 15000 then 72
  else if einwohner ≤ 20000 then 76
  else 91

/-- Der Bezug wächst mit der Einwohnerzahl nicht: eine größere Gemeinde hat nie einen kleineren Prozentsatz. -/
theorem bezugProzent_monoton {a b : Nat} (h : a ≤ b) : bezugProzent a ≤ bezugProzent b := by
  unfold bezugProzent
  repeat' split
  all_goals omega

example : bezugProzent 1000 = 36 ∧ bezugProzent 1001 = 42 ∧ bezugProzent 2500 = 42 ∧ bezugProzent 2501 = 48 ∧
    bezugProzent 20000 = 76 ∧ bezugProzent 20001 = 91 := by
  decide

/-- Bezug des Bürgermeisters in Cent bei dem Ausgangsbetrag `ausgangCent` (§ 15 Abs 1 mit § 2). -/
def bezugCent (ausgangCent einwohner : Nat) : Geld :=
  anteil ausgangCent (bezugProzent einwohner * 100)

/-- Beispiel: bei 10.000 Euro Ausgangsbetrag (1.000.000 Cent) sind 36 v.H. genau 3.600 Euro. Bei 7.267,30 Euro
    (726.730 Cent) geht 36 v.H. nicht ohne Rest in Cent auf: das Ergebnis ist offen, nicht gerundet. -/
example : bezugCent 1000000 1000 = .cent 360000 ∧ bezugCent 726730 1000 = .rundungOffen := by
  decide

/-- Ob der Bezug nach der Fassung ab 31. Jänner 2024 gerechnet wird (`LNO40070517`). -/
def nachFassung2024 (jahr monat tag : Nat) : Bool :=
  jahr > 2024 || (jahr = 2024 && (monat > 1 || (monat = 1 && 31 ≤ tag)))

/-- Bezug für einen Stichtag. Vor dem 31. Jänner 2024 gibt es kein Ergebnis (`none`), weil die früheren Fassungen hier nicht
    modelliert sind. -/
def bezugCentStichtag (jahr monat tag ausgangCent einwohner : Nat) : Option Geld :=
  if nachFassung2024 jahr monat tag then some (bezugCent ausgangCent einwohner) else none

example : bezugCentStichtag 2023 12 31 1000000 1000 = none ∧ bezugCentStichtag 2024 1 31 1000000 1000 = some (.cent 360000) ∧
    bezugCentStichtag 2024 1 30 1000000 1000 = none := by
  decide

/-- Sonderzahlung für ein Kalendervierteljahr nach § 5 (mit § 17 Abs 2): ein Sechstel der Summe der Bezüge dieses Quartals.
    `summeCent` ist diese Summe; geht das Sechstel nicht ohne Rest auf, ist das Ergebnis `rundungOffen`. -/
def sonderzahlungQuartal (summeCent : Nat) : Geld :=
  if summeCent % 6 = 0 then .cent (summeCent / 6) else .rundungOffen

/-- Drei gleich hohe, gerade Monatsbezüge `b` ergeben eine Sonderzahlung von `b / 2`. -/
theorem sonderzahlung_drei_gerade (b : Nat) (h : b % 2 = 0) : sonderzahlungQuartal (3 * b) = .cent (b / 2) := by
  unfold sonderzahlungQuartal
  have h1 : (3 * b) % 6 = 0 := by omega
  have h2 : 3 * b / 6 = b / 2 := by omega
  simp [h1, h2]

/-- Drei ungerade Monatsbezüge ergeben ein Sechstel, das nicht ohne Rest aufgeht: ohne Rundungsregel bleibt es offen. -/
theorem sonderzahlung_drei_ungerade (b : Nat) (h : b % 2 = 1) : sonderzahlungQuartal (3 * b) = .rundungOffen := by
  unfold sonderzahlungQuartal
  have h1 : ¬ (3 * b) % 6 = 0 := by omega
  simp [h1]

example : sonderzahlungQuartal 300000 = .cent 50000 ∧ sonderzahlungQuartal 300001 = .rundungOffen := by
  decide

/-- Bezug des Bürgermeisters nach § 19 Abs 4: 80 v.H., wenn er länger als zwei Monate verhindert ist. Ohne diese Voraussetzung
    (`nein`) bleibt der Bezug unverkürzt; ist sie offen, bleibt das Ergebnis offen. -/
def nachVerhinderung (bezugCentWert : Nat) (laengerAlsZweiMonate : Wertung) : Geld :=
  match laengerAlsZweiMonate with
  | .ja => anteil bezugCentWert 8000
  | .nein => .cent bezugCentWert
  | .offen => .offen

example : nachVerhinderung 100000 .ja = .cent 80000 ∧ nachVerhinderung 100001 .ja = .rundungOffen ∧
    nachVerhinderung 100000 .nein = .cent 100000 ∧ nachVerhinderung 100000 .offen = .offen := by
  decide

/-- Eine Stadt mit eigenem Statut setzt den Bezug des Bürgermeisters nach § 14 Abs 1 zwischen 65 und 140 v.H. fest.
    Innerhalb dieser Spanne `ja`, sonst `nein`. Die Höhe innerhalb der Spanne ist die Entscheidung des Gemeinderates. -/
def statutProzentFestsetzbar (prozent : Nat) : Wertung :=
  if 65 ≤ prozent ∧ prozent ≤ 140 then .ja else .nein

example : statutProzentFestsetzbar 65 = .ja ∧ statutProzentFestsetzbar 140 = .ja ∧
    statutProzentFestsetzbar 64 = .nein ∧ statutProzentFestsetzbar 141 = .nein := by
  decide

/-- Bezugsfortzahlung nach § 17 Abs 3 mit § 6: Dauer in Monaten. Drei Monate, je volles Jahr der zusammenhängenden
    Funktionsausübung ein Monat mehr, höchstens sechs Monate. `vollerJahre` sind ganze Jahre. -/
def fortzahlungMonate (vollerJahre : Nat) : Nat :=
  min 6 (3 + vollerJahre)

/-- Die Höchstdauer der Bezugsfortzahlung liegt bei jeder Funktionsdauer zwischen drei und sechs Monaten (§ 17 Abs 3: „höchstens drei Monate“, je Jahr einen mehr, „höchstens jedoch … auf die Dauer von sechs Monaten“). Eine Untergrenze ist das nicht. -/
theorem fortzahlungMonate_grenzen (j : Nat) : 3 ≤ fortzahlungMonate j ∧ fortzahlungMonate j ≤ 6 := by
  unfold fortzahlungMonate
  omega

example : fortzahlungMonate 0 = 3 ∧ fortzahlungMonate 2 = 5 ∧ fortzahlungMonate 3 = 6 ∧ fortzahlungMonate 10 = 6 := by
  decide

/-- Bezugsfortzahlung in Höhe von 75 v.H. des monatlichen Bezuges nach § 6 Abs 1 (für Bürgermeister über § 17 Abs 3). Die anteiligen
    Sonderzahlungen (§ 6 Abs 1) sind nicht in `bezugCentWert` enthalten; der Aufrufer setzt den Bezug ein, der gilt.
    Voraussetzungen, alle als Wertung: kein Anspruch auf die Fortsetzung einer Erwerbstätigkeit (§ 6 Abs 1), Antrag
    rechtzeitig bei Beendigung der Funktion (Verfallsfrist, siehe Rechtsprechung). Ist eine Voraussetzung `nein`, gibt es
    keine Fortzahlung (`nichtAnwendbar`); ist sie offen, bleibt das Ergebnis offen. -/
def fortzahlung (bezugCentWert : Nat) (keinAnspruchErwerb antragRechtzeitig : Wertung) : Geld :=
  match Wertung.und keinAnspruchErwerb antragRechtzeitig with
  | .ja => anteil bezugCentWert 7500
  | .nein => .nichtAnwendbar
  | .offen => .offen

example : fortzahlung 100000 .ja .ja = .cent 75000 ∧ fortzahlung 100000 .ja .nein = .nichtAnwendbar ∧
    fortzahlung 100000 .ja .offen = .offen ∧ fortzahlung 100001 .ja .ja = .rundungOffen := by
  decide

end AustrianLawLean.NOeLGBezG.Bezug
