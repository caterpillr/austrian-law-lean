import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landes- und Gemeindebezügegesetz 1997: Bezug des Bürgermeisters (§ 15 Abs 1, § 14 Abs 1), Sonderzahlung (§ 5, § 17 Abs 2), Verkürzung (§ 19 Abs 4) und Bezugsfortzahlung (§ 6, § 17 Abs 3)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000052, Gesamttext in Kraft am 1. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrNO_20000052_2027-01-01.html`).
Fassung (Dokumentnummern): § 15 `LNO40070517` (seit 31. Jänner 2024; Abs 1 gleichlautend schon in der Fassung vom
1. bis 30. Jänner 2024), § 17 `LNO40070519` (seit 31. Jänner 2024),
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

Dieser Teil gilt für die Gemeindeorgane (§ 1 Abs 2) und, nach § 26 Abs 1 Z 2, seit 1. Juli 1998. Die §§ 15 und 19 Abs 4
in der Fassung des LGBl. Nr. 36/2023 gelten seit 1. Jänner 2024 (§ 26 Abs 6), ebenso § 17 Abs 3 für die Beendigung von
Funktionsausübungen, die ab diesem Tag wirksam werden. Für frühere Stichtage geben `bezugCentStichtag`,
`nachVerhinderung`, `karenzBezugCent` und `fortzahlungMonateStichtag` `none`. Für Bürgermeister, die unter §§ 22 bis 24
des NÖ Gemeinde-Bezügegesetzes (Gesetzesnummer 20000131) fallen, gelten Sonderregeln: mit zehn Jahren Amtszeit bis
30. Juni 1998 dieses Gesetz ohne seinen § 22 (dort § 22 Abs 3 Z 1), nach einer Option für Ruhe- und Versorgungsbezüge
die Regeln des älteren Gesetzes (dort § 22 Abs 3 Z 2 mit § 24 Abs 1 bis 8); die Bezüge nach diesem Gesetz sind dann nach § 24
Abs 8 allenfalls verringert. Wer welche Regel hat, prüfen die Funktionen dieses Moduls nicht.

## Annahmen

* **Ausgangsbetrag (§ 2):** Der Betrag ist eine Eingabe in Cent. Die Anpassungen des § 26 Abs 3 und 10 bis 13 (Übergangsregeln für bestimmte Jahre) sind nicht gerechnet; der Aufrufer setzt den Betrag ein, der gilt. Der Text nennt 7.267,3 Euro als Ausgangswert der Fassung bei
  Inkrafttreten; die jährliche Anpassung nach § 2 Abs 2 und die Kundmachung nach Abs 3 sind nicht im Gesamttext.
* **Einwohnerzahl (§ 15 Abs 2):** Eingabe, die der Summe aus Haupt- und weiteren Wohnsitzen am 30. November entspricht.
  Die Stufen sind inklusiv: bis zu 1.000 Einwohner sind 1.000 Einwohner eingeschlossen.
* **Rundung:** Weder § 5 noch § 15 noch § 19 Abs 4 regeln eine Rundung. Geht der Betrag nicht ohne Rest in Cent auf,
  ist das Ergebnis `rundungOffen`, nie eine gerundete Zahl.
* **Sonderzahlung (Lesart):** Die Summe der Bezüge eines Kalendervierteljahres ist die Eingabe. Für drei gleich hohe
  Monatsbezüge ergibt sich die Hälfte eines Monatsbezuges; die Rechnung selbst verlangt das Gesetz.
* **„länger als zwei Monate“ (§ 19 Abs 4):** Die Zählweise ist nicht geregelt. Die Eingabe ist deshalb eine Wertung, ohne
  Voreinstellung.
* **Anrechnung (§ 6 Abs 1a):** Der monatliche Abzug (ein Zwölftel der Jahreseinkünfte und andere monatliche Bezüge) ist
  eine Eingabe in Cent; übersteigt er die Fortzahlung, bleibt null.
* **Bezugsfortzahlung (§ 17 Abs 3, mit § 6):** „je vollem Jahr der zusammenhängenden Funktionsausübung“ zählt nur ganze Jahre; ein
  Bruchteil eines Jahres zählt nicht (anders als in § 13 Abs 3 des OÖ Bürgermeisterbezügegesetzes, hier nicht modelliert).

## Befunde

* Der Bürgermeisterbezug sinkt mit der Einwohnerzahl nie (`bezugProzent_monoton`): eine größere Gemeinde hat nie einen kleineren Prozentsatz.
* Die Sonderzahlung ist bei ungeraden Monatsbeträgen ohne Rundungsregel nicht bestimmt (`sonderzahlung_drei_ungerade`).
* Die Bezugsfortzahlung ist eine Höchstdauer: drei Monate, je volles Jahr ein Monat mehr, höchstens sechs (§ 17 Abs 3, `fortzahlungMonate_grenzen`). Eine Untergrenze nennt der Text nicht.
* Während einer Karenzzeit wird nicht auf 80, sondern auf 50 v.H. oder weniger gekürzt (§ 19 Abs 4b, `karenzBezugCent`).

## Rechtsprechung

* LVwG Niederösterreich, 4. Mai 2021, LVwG-AV-104/001-2021, ECLI:AT:LVWGNI:2021:LVwG.AV.104.001.2021 (Normen § 6, § 17 Abs 3),
  Rechtssatz zu § 6 Abs 1: »ein Antrag auf Bezugsfortzahlung innerhalb der gesetzlich vorgesehenen Anspruchsfrist zu stellen
  ist und diese Zeitspanne eine Verfallsfrist darstellt«. Das ist eine Auslegung des Antragserfordernisses (Verfallsfrist);
  die Länge der Frist steht nicht im Rechtssatz. In den Entscheidungsgründen spricht das Gericht für den dortigen Fall
  (Ausscheiden 2017) von einer Frist von drei Monaten. Ob der Antrag rechtzeitig ist, ist deshalb eine Wertung
  (`fortzahlung`, Parameter `antragRechtzeitig`); `noeLbg_antragFristNachLvwg` rechnet die drei Monate des Gerichts als
  Rechtsprechung, nicht als Normtext.
* Keine weiteren Rechtssätze zu §§ 5, 14, 15 und 19 Abs 4 in dieser Fassung gefunden. Suche nach der Norm im Bestand:
  Vwgh 20. Oktober 2014, 2010/12/0176 (Treffer ohne Normangabe, nicht gelesen; nicht ausgewertet), LVwG Niederösterreich,
  11. Mai 2021, LVwG-AV-1030/001-2020 (Normen § 22 Abs 3 Z 2 lit a und § 16 Abs 1, nicht diese Bestimmungen).

## Nicht modelliert

* § 2 Abs 1 bis 3 (Höhe und Anpassung des Ausgangsbetrages): Eingabe, siehe Annahmen.
* § 14 Abs 2 und 3 (Vize- und Stadtratsbezüge in Städten mit eigenem Statut) und § 15 Abs 3 bis 4 (Vize-, Stadtrats- und
  Gemeinderatsentschädigungen und Sitzungsgeld, Prozentsätze des Ausgangsbetrages, und Höchstgrenzen zum Bürgermeisterbezug): nicht in diesem Modul.
* § 18 (Festsetzung durch Verordnung) und § 26 Abs 7 (Verordnungen vor der Fassung 2024, nicht gerechnet).
* § 19 Abs 1 bis 3 (aliquote Anteile bei Beginn und Ende der Funktion), Abs 4 Satz 2 (Vertretungsentschädigung), Abs 4a
  (Zeiten des Mutterschutzes gelten auf schriftliche Bekanntgabe als Verhinderung: Teil der Wertung) und Abs 4b bis auf die
  Höhe (Beginn und Ende der Karenzzeit).
* § 6 Abs 5 (Anrechnung früherer gleichartiger Leistungen auf den gesamten Anspruch), § 6 Abs 6.
* § 16 (Kommissionsgebühr), § 17 Abs 1 (Vorrang des höchsten Bezuges).
* § 22 Abs 2 mit § 13 Abs 2 Z 1 (freiwillige Pensionsvorsorge): Nach einer solchen Erklärung verringern sich Bezüge und
  Sonderzahlungen auf zehn Elftel. Alle Beträge dieses Moduls gelten ohne diese Erklärung.
-/

-- Modultabelle: § 15 Abs 1 und 2, § 19 Abs 4 und 4b, § 17 Abs 2 und 3, § 6 NÖ LBG 1997 | `bezugProzent_monoton`, `sonderzahlung_drei_ungerade`, `fortzahlungMonate_grenzen`

/-! ## Stellen ohne eigene Rechnung

@nicht-modelliert 20000052/p15@LNO40070517/abs1/satz2: die übrigen Entschädigungen setzt der Gemeinderat fest; Sie bekommen hier keinen Betrag dafür
@nicht-modelliert 20000052/p15@LNO40070517/abs2: welche Einwohner zählen und wann angepasst wird, bestimmt die Gemeinde; die Einwohnerzahl ist anzugeben
@nicht-modelliert 20000052/p15@LNO40070517/abs3: Entschädigungen für Vizebürgermeister, Gemeindevorstand und Gemeinderat werden nicht beziffert
@nicht-modelliert 20000052/p15@LNO40070517/abs4: Sitzungsgeld beschließt der Gemeinderat; kein Betrag
@nicht-modelliert 20000052/p19@LNO40067589/abs1: anteiliger Bezug bei Beginn innerhalb eines Monats wird nicht berechnet
@nicht-modelliert 20000052/p19@LNO40067589/abs2: Kommissionsgebühr wird nicht berechnet
@nicht-modelliert 20000052/p19@LNO40067589/abs3: Erlöschen und anteiliger Bezug am Ende der Funktion werden nicht berechnet
@nicht-modelliert 20000052/p19@LNO40067589/abs4/satz2: die Entschädigung der Vertretung wird nicht berechnet
@nicht-modelliert 20000052/p19@LNO40067589/abs4a: ob Mutterschutzzeiten als Verhinderung gelten, ist beim Merkmal „länger als zwei Monate verhindert“ anzugeben
@nicht-modelliert 20000052/p19@LNO40067589/abs4b/satz1-3: Erklärung, Beginn und Ende der Karenz werden nicht geprüft; ob eine Karenz läuft, ist anzugeben
@nicht-modelliert 20000052/p19@LNO40067589/abs4b/satz6: die Meldung einer Sozialleistung an die Gemeinde ist eine Pflicht ohne eigene Rechnung
@nicht-modelliert 20000052/p19@LNO40067589/abs5: die Entschädigung bei unbesetztem Ausschussvorsitz wird nicht berechnet
@nicht-modelliert 20000052/p14@LNO40067584/abs2: Höchstgrenzen für Vizebürgermeister und Stadtsenat werden nicht geprüft
@nicht-modelliert 20000052/p14@LNO40067584/abs3: Höchstgrenzen für Gemeinderäte werden nicht geprüft
@nicht-modelliert 20000052/p6@LNO40000713/abs1a: den Abzug anderer Einkünfte müssen Sie selbst ermitteln; nur der fertige Betrag wird abgezogen
@nicht-modelliert 20000052/p6@LNO40000713/abs3: die Höchstdauer für Bürgermeister kommt aus § 17 Abs 3; die Dauer des Abs 3 wird nicht angewandt
@nicht-modelliert 20000052/p6@LNO40000713/abs5: die Anrechnung einer früheren Fortzahlung wird nicht berechnet; der Anspruch kann kleiner sein
@nicht-modelliert 20000052/p6@LNO40000713/abs6: die sinngemäße Geltung der Bezugsregeln wird nicht eigens berechnet
@nicht-modelliert 20000052/p17/abs1: bei mehreren Bezügen gebührt nur einer; das wird nicht geprüft
-/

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
    5.000, von 5.001 bis 10.000, von 10.001 bis 15.000, von 15.001 bis 20.000 und über 20.000 Einwohner.
    @key 20000052/p15@LNO40070517/abs1/satz1 -/
def bezugProzent (einwohner : Nat) : Nat :=
  if einwohner ≤ 1000 then 36
  else if einwohner ≤ 2500 then 42
  else if einwohner ≤ 3500 then 48
  else if einwohner ≤ 5000 then 53
  else if einwohner ≤ 10000 then 61
  else if einwohner ≤ 15000 then 72
  else if einwohner ≤ 20000 then 76
  else 91

/-- Der Bezug sinkt mit der Einwohnerzahl nie: eine größere Gemeinde hat nie einen kleineren Prozentsatz. -/
theorem bezugProzent_monoton {a b : Nat} (h : a ≤ b) : bezugProzent a ≤ bezugProzent b := by
  unfold bezugProzent
  repeat' split
  all_goals omega

example : bezugProzent 1000 = 36 ∧ bezugProzent 1001 = 42 ∧ bezugProzent 2500 = 42 ∧ bezugProzent 2501 = 48 ∧
    bezugProzent 3500 = 48 ∧ bezugProzent 3501 = 53 ∧ bezugProzent 5000 = 53 ∧ bezugProzent 5001 = 61 ∧
    bezugProzent 10000 = 61 ∧ bezugProzent 10001 = 72 ∧ bezugProzent 15000 = 72 ∧ bezugProzent 15001 = 76 ∧
    bezugProzent 20000 = 76 ∧ bezugProzent 20001 = 91 := by
  decide

/-- Bezug des Bürgermeisters in Cent bei dem Ausgangsbetrag `ausgangCent` (§ 15 Abs 1 mit § 2), ohne Erklärung nach § 22
    Abs 2 (sonst zehn Elftel, nicht gerechnet). -/
def bezugCent (ausgangCent einwohner : Nat) : Geld :=
  anteil ausgangCent (bezugProzent einwohner * 100)

/-- Beispiel: bei 10.000 Euro Ausgangsbetrag (1.000.000 Cent) sind 36 v.H. genau 3.600 Euro. Bei 7.267,30 Euro
    (726.730 Cent) geht 36 v.H. nicht ohne Rest in Cent auf: das Ergebnis ist offen, nicht gerundet. -/
example : bezugCent 1000000 1000 = .cent 360000 ∧ bezugCent 726730 1000 = .rundungOffen := by
  decide

/-- Bezug für ein Jahr des Stichtags. § 15 Abs 1 in der Fassung des LGBl. Nr. 36/2023 gilt seit 1. Jänner 2024 (§ 26 Abs 6);
    davor gibt es kein Ergebnis (`none`), weil die früheren Fassungen hier nicht modelliert sind. -/
def bezugCentStichtag (jahr ausgangCent einwohner : Nat) : Option Geld :=
  if 2024 ≤ jahr then some (bezugCent ausgangCent einwohner) else none

example : bezugCentStichtag 2023 1000000 1000 = none ∧ bezugCentStichtag 2024 1000000 1000 = some (.cent 360000) := by
  decide

/-- Sonderzahlung für ein Kalendervierteljahr nach § 5 (mit § 17 Abs 2): ein Sechstel der Summe der Bezüge dieses Quartals.
    `summeCent` ist diese Summe; geht das Sechstel nicht ohne Rest auf, ist das Ergebnis `rundungOffen`.
    @key 20000052/p5@LNO40000712
    @key 20000052/p17/abs2 -/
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

/-- Bezug des Bürgermeisters nach § 19 Abs 4: 80 v.H., wenn er länger als zwei Monate verhindert ist; ohne diese
    Voraussetzung (`nein`) wird nach diesem Absatz nicht gekürzt (aliquote Anteile nach Abs 1 und 3 bleiben außer Betracht).
    Während einer Karenzzeit (`karenzzeit`, § 19 Abs 4b) gilt diese Rechnung nicht (`nichtAnwendbar`, siehe
    `karenzBezugCent`). Vor 2024 `none`.
    @key 20000052/p19@LNO40067589/abs4/satz1 -/
def nachVerhinderung (jahr bezugCentWert : Nat) (karenzzeit : Bool) (laengerAlsZweiMonate : Wertung) : Option Geld :=
  if jahr < 2024 then none
  else if karenzzeit then some .nichtAnwendbar
  else some (match laengerAlsZweiMonate with
    | .ja => anteil bezugCentWert 8000
    | .nein => .cent bezugCentWert
    | .offen => .offen)

example : nachVerhinderung 2027 100000 false .ja = some (.cent 80000) ∧
    nachVerhinderung 2027 100001 false .ja = some .rundungOffen ∧
    nachVerhinderung 2027 100000 false .nein = some (.cent 100000) ∧
    nachVerhinderung 2027 100000 false .offen = some .offen ∧
    nachVerhinderung 2027 100000 true .ja = some .nichtAnwendbar ∧
    nachVerhinderung 2023 100000 false .ja = none := by
  decide

/-- Bezug während der Karenzzeit (§ 19 Abs 4b): 50 v.H. Nimmt der Bürgermeister eine Sozialleistung mit niedrigerer
    Zuverdienstgrenze in Anspruch, sinkt der Bezug auf den höchstzulässigen monatlichen Zuverdienst
    (`zuverdienstCent`; `none`: keine solche Leistung). Vor 2024 `none`.
    @key 20000052/p19@LNO40067589/abs4b/satz4-5 -/
def karenzBezugCent (jahr bezugCentWert : Nat) (zuverdienstCent : Option Nat) : Option Geld :=
  if jahr < 2024 then none
  else some (match zuverdienstCent with
    | some g => if 2 * g ≤ bezugCentWert then .cent g else anteil bezugCentWert 5000
    | none => anteil bezugCentWert 5000)

example : karenzBezugCent 2027 100000 none = some (.cent 50000) ∧ karenzBezugCent 2027 100000 (some 40000) = some (.cent 40000) ∧
    karenzBezugCent 2027 100000 (some 60000) = some (.cent 50000) ∧ karenzBezugCent 2023 100000 none = none := by
  decide

/-- Eine Stadt mit eigenem Statut setzt den Bezug des Bürgermeisters nach § 14 Abs 1 zwischen 65 und 140 v.H. fest.
    Innerhalb dieser Spanne `ja`, sonst `nein`, für die Fassung ab 1. Jänner
    2024 (§ 26 Abs 6); ein Stichtag wird hier nicht geprüft. Die Höhe innerhalb der Spanne ist die Entscheidung des Gemeinderates.
    @key 20000052/p14@LNO40067584/abs1 -/
def statutProzentFestsetzbar (prozent : Nat) : Wertung :=
  if 65 ≤ prozent ∧ prozent ≤ 140 then .ja else .nein

example : statutProzentFestsetzbar 65 = .ja ∧ statutProzentFestsetzbar 140 = .ja ∧
    statutProzentFestsetzbar 64 = .nein ∧ statutProzentFestsetzbar 141 = .nein := by
  decide

/-- Bezugsfortzahlung nach § 17 Abs 3 mit § 6: Dauer in Monaten. Drei Monate, je volles Jahr der zusammenhängenden
    Funktionsausübung ein Monat mehr, höchstens sechs Monate. `vollerJahre` sind ganze Jahre.
    @key 20000052/p17/abs3 -/
def fortzahlungMonate (vollerJahre : Nat) : Nat :=
  min 6 (3 + vollerJahre)

/-- Die Höchstdauer der Bezugsfortzahlung liegt bei jeder Funktionsdauer zwischen drei und sechs Monaten (§ 17 Abs 3).
    Eine Untergrenze der tatsächlichen Dauer ist das nicht. -/
theorem fortzahlungMonate_grenzen (j : Nat) : 3 ≤ fortzahlungMonate j ∧ fortzahlungMonate j ≤ 6 := by
  unfold fortzahlungMonate
  omega

example : fortzahlungMonate 0 = 3 ∧ fortzahlungMonate 2 = 5 ∧ fortzahlungMonate 3 = 6 ∧ fortzahlungMonate 10 = 6 := by
  decide

/-- Höchstdauer nach dem Jahr, in dem die Beendigung der Funktionsausübung wirksam wird: § 17 Abs 3 in der Fassung des
    LGBl. Nr. 36/2023 gilt für Beendigungen ab 1. Jänner 2024 (§ 26 Abs 6 Satz 2), davor `none`. -/
def fortzahlungMonateStichtag (beendigungJahr vollerJahre : Nat) : Option Nat :=
  if beendigungJahr < 2024 then none else some (fortzahlungMonate vollerJahre)

example : fortzahlungMonateStichtag 2023 2 = none ∧ fortzahlungMonateStichtag 2024 2 = some 5 := by
  decide

/-- Bezugsfortzahlung für einen Monat: 75 v.H. des monatlichen Bezuges nach § 6 Abs 1 (für Bürgermeister über § 17 Abs 3),
    abzüglich des Betrags nach § 6 Abs 1a (`abzugCent`). `grundlageCent` ist der monatliche Bezug einschließlich des
    Anteils der Sonderzahlungen („unter anteilmäßiger Berücksichtigung der Sonderzahlungen“, § 6 Abs 1); den Anteil
    rechnet der Aufrufer ein. Voraussetzungen, alle als Wertung: kein Anspruch auf Fortsetzung einer Erwerbstätigkeit (§ 6 Abs 1),
    rechtzeitiger Antrag (siehe Rechtsprechung), kein Anspruch auf Geldleistungen aus einer neuen Funktion nach § 3 Abs 1 oder
    einer vergleichbaren, aus sonstiger Erwerbstätigkeit oder Pension (§ 6 Abs 2; Bezüge aus Funktionen des 6. Abschnitts, etwa
    als Gemeinderat, führen nach § 6 Abs 1a Satz 3 nur zum Abzug und gehören in `abzugCent`), kein Ausschluss wegen Verzichts oder unterlassenen Pensionsantrags
    (§ 6 Abs 4). Ist eine Voraussetzung `nein`, gibt es keine Fortzahlung (`nichtAnwendbar`); sonst bleibt eine offene
    Voraussetzung offen.
    @key 20000052/p6@LNO40000713/abs1
    @key 20000052/p6@LNO40000713/abs2
    @key 20000052/p6@LNO40000713/abs4 -/
def fortzahlung (grundlageCent abzugCent : Nat)
    (keinAnspruchErwerb antragRechtzeitig keineGeldleistung keinAusschluss : Wertung) : Geld :=
  match Wertung.und keinAnspruchErwerb (Wertung.und antragRechtzeitig (Wertung.und keineGeldleistung keinAusschluss)) with
  | .ja =>
    match anteil grundlageCent 7500 with
    | .cent n => .cent (n - abzugCent)
    | g => g
  | .nein => .nichtAnwendbar
  | .offen => .offen

example : fortzahlung 100000 0 .ja .ja .ja .ja = .cent 75000 ∧ fortzahlung 100000 20000 .ja .ja .ja .ja = .cent 55000 ∧
    fortzahlung 100000 80000 .ja .ja .ja .ja = .cent 0 ∧ fortzahlung 100000 0 .ja .nein .ja .ja = .nichtAnwendbar ∧
    fortzahlung 100000 0 .ja .ja .nein .offen = .nichtAnwendbar ∧ fortzahlung 100000 0 .ja .ja .ja .nein = .nichtAnwendbar ∧
    fortzahlung 100000 0 .ja .offen .ja .ja = .offen ∧ fortzahlung 100001 0 .ja .ja .ja .ja = .rundungOffen := by
  decide

/-- Antragsfrist der Bezugsfortzahlung **nach der Rechtsprechung** (LVwG-AV-104/001-2021): Der Antrag muss drei Monate ab dem Ende der
    Funktion (`ende`) gestellt sein, die Frist verfällt. Die Länge steht nicht im Gesetz und nicht im Rechtssatz, nur in den Gründen
    der Entscheidung für den dortigen Fall. Antrag vor dem Ende und Ende vor 2024 (Fassung): `offen`. Ein freier letzter Tag bleibt
    zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb offen, wo beide auseinandergehen. -/
def noeLbg_antragFristNachLvwg (ende antrag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt ende ⟨2024, 1, 1⟩ || AustrianLawLean.Grundlagen.Datum.lt antrag ende then .offen
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigAvgOderArt5 (AustrianLawLean.Grundlagen.Datum.plusMonate ende 3) antrag

/-- Ende der Funktion am 31. März 2027: Antrag am 30. Juni rechtzeitig (drei Monate), am 1. Juli nicht mehr. -/
theorem noeLbg_antragFrist_drei_monate :
    noeLbg_antragFristNachLvwg ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = .ja ∧ noeLbg_antragFristNachLvwg ⟨2027, 3, 31⟩ ⟨2027, 7, 1⟩ = .nein ∧
    noeLbg_antragFristNachLvwg ⟨2027, 3, 31⟩ ⟨2027, 3, 30⟩ = .offen := by decide +kernel

/-- Die Stufe von 36 auf 42 v.H. liegt zwischen 1.000 und 1.001 Einwohnern (§ 15 Abs 1). -/
theorem noeLbg_bezug_stufe_1001 : bezugProzent 1000 = 36 ∧ bezugProzent 1001 = 42 := by decide

/-! ## Grenzfälle -/

example : noeLbg_antragFristNachLvwg ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ = .ja ∧
    noeLbg_antragFristNachLvwg ⟨2023, 12, 31⟩ ⟨2023, 12, 31⟩ = .offen := by decide +kernel

end AustrianLawLean.NOeLGBezG.Bezug
