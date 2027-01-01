import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Gemeinde-Bezügegesetz: Amtsbezug des Bürgermeisters, Sonderzahlung und Verkürzung (§§ 4, 10 Abs 2)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000131, Gesamttext in Kraft am 1. Jänner 2027
(Abruf über den Zwischenspeicher `.ris-cache/GF_LrNO_20000131_2027-01-01.html`).
Fassung: § 4 (`LNO40002057`) und § 10 (`LNO40002064`).

## Geltungsbereich

Das Gesetz gilt nach § 1 für die Mitglieder der Gemeinderäte und die Ortsvorsteher. Für Bürgermeister regelt Abschnitt VI
(§§ 21 bis 25) die Zeit nach dem 30. Juni 1998: Wer erstmals danach betraut wird, oder an diesem Tag mit weniger als zehn
Jahren im Amt war und die Option nach § 23 nicht erklärt, fällt unter das NÖ Landes- und Gemeindebezügegesetz 1997
(§ 25 Abs 1). Für Bürgermeister mit zehn Amtsjahren und für
Optierende bleiben Pensionsbeitrag und Pension auch danach an den Bezügen zu messen, auf die sie „nach diesem Gesetz“ Anspruch
hätten (§ 22 Abs 4, § 24 Abs 1). § 4 ist für diese Altfälle daher nicht bloß historisch. Ob die Regeln für die anderen
Mandatare (§§ 5 bis 8a) nach 1998 noch gelten, ergibt sich aus diesem Gesetzestext nicht und ist hier nicht festgestellt.
Die Funktionen prüfen die Zugehörigkeit zu einem dieser Kreise nicht (siehe `Option`).

Wörtlich (§ 4 Abs 1): „Dem Bürgermeister gebührt ein monatlicher Amtsbezug sowie für jedes Kalendervierteljahr eine Sonderzahlung
in der Höhe von 50 v.H. des Amtsbezuges, der ihm für den Monat der Auszahlung zusteht.“

Wörtlich (§ 10 Abs 2): „Der Amtsbezug des Bürgermeisters wird auf 80 v.H. verkürzt, wenn dieser an der Amtsausübung länger als
ein Monat verhindert ist.“

## Annahmen

* **Einheiten:** Prozentsätze in ganzen Prozent (`prozent`; Zwischenwerte wie 37,5 sind nicht darstellbar), die Stufen nach § 4 Abs 2 in ganzen Prozent des Bezugsgehaltes
  (Gehaltsstufe 7 der Dienstklasse VII der DPL 1972, Markierung „Schlussteil“ im Textabzug). Geld in Cent; das Bezugsgehalt und
  der Amtsbezug sind Eingaben.
* **Gemeinde ohne eigenes Statut (§ 1):** Die Funktionen gelten für die Gemeinden ohne eigenes Statut. Für Städte mit eigenem
  Statut gelten nach § 28 die Regeln der Stadtrechte, die nicht modelliert sind.
* **Einwohnerzahl (§ 4 Abs 2 und 4):** eine Eingabe, die dem endgültigen Ergebnis der letzten Volkszählung entspricht. Die
  Stufen sind inklusiv (bis zu 1.000 Einwohner sind 1.000 Einwohner eingeschlossen).
* **Rundung:** Weder § 4 Abs 1 noch § 10 Abs 2 regelt eine Rundung. Geht der Betrag nicht ohne Rest in Cent auf, ist das
  Ergebnis `rundungOffen`, nie eine gerundete Zahl.
* **„länger als ein Monat“ (§ 10 Abs 2):** die Zählweise (Kalendermonat, 30 Tage) ist nicht geregelt. Die Eingabe ist deshalb eine
  Wertung (`Wertung`), Voreinstellung `offen`.
* **Sonderzahlung nach einer Verkürzung (Lesart):** Der Wortlaut des § 4 Abs 1 stellt auf den Amtsbezug ab, „der ihm für den
  Monat der Auszahlung zusteht“. Gilt § 10 Abs 2, ist dieser der verkürzte Amtsbezug. Der Aufrufer setzt den verkürzten Betrag ein.

## Geltungsbeginn

Nicht festgestellt. Das RIS nennt den 1. Jänner 2015 als Inkrafttretensdatum, doch das ist bei vor diesem Tag geänderten
Vorschriften nur der Erfassungsstichtag. Ein eigener Satz zum Inkrafttreten steht im Gesamttext nicht. Frühere Fassungen
sind nicht modelliert; die Funktionen rechnen den Text, den der Gesamttext zum 1. Jänner 2027 enthält.

## Befunde

* Festsetzung: Ein Gemeinderat, der den Amtsbezug innerhalb der Stufe nach § 4 Abs 2 festsetzt, bleibt im Rahmen
  (`festsetzbar`; so ist die Funktion definiert, kein eigener Satz). Eine Höhe über 125 v.H. ist in keiner Stufe zulässig
  (`festsetzbar_ueber_125`).
* Sonderzahlung: Ohne Rundung ist sie nur bei einem Amtsbezug mit gerader Centzahl bestimmt (`sonderzahlung_gerade`,
  `sonderzahlung_ungerade`). Das ist ein Befund über die Rechenregel, nicht über die Höhe.

## Rechtsprechung

* `judikatur "Gemeinde-BezügeG NÖ"`, Lvwg: 3 Treffer. LVwG Niederösterreich, LVwG-AV-928/001-2021, 14. Juni 2021,
  ECLI:AT:LVWGNI:2021:LVwG.AV.928.001.2021: Reisegebühren, betrifft § 2 und das NÖ LBG 2006, nicht die hier modellierten
  Bestimmungen. Die beiden anderen Treffer betreffen § 2 bzw. § 14 Abs 4 (Normenliste der Treffer) und ändern nichts an §§ 4, 10.
* Keine Rechtssätze zu §§ 4 und 10 dieser Fassung gefunden (Vwgh, Vfgh, Justiz: 0 Treffer zu ‚Gemeinde-BezügeG NÖ‘; Wortsuche
  ‚Bürgermeisterpension‘ Vwgh: nur die Vorgängerfassung, siehe `Pension`).

## Nicht modelliert

* § 4 Abs 3 (Ermessen innerhalb der Stufe: Arbeitsbelastung, Einwohnerzahl): Ermessen, nicht prüfbar.
* § 4 Abs 4 (Neuberechnung ab dem Monatsersten nach der Verlautbarung): ein Datum, das der Aufrufer liefert.
* §§ 5 bis 8a und 9 (Entschädigungen der anderen Mandatare, Entstehen und Erlöschen).
* § 10 Abs 1 (Ruhen der Entschädigungen nach §§ 5 bis 8 bei Nichtausübung) und Abs 3 (Entschädigung der Vertretungsperson).

@nicht-modelliert 20000131/p4@LNO40002057/abs3: Ermessen innerhalb der Stufe; Folge: die Höhe in der Spanne bestimmt der Gemeinderat
@nicht-modelliert 20000131/p4@LNO40002057/abs4/satz1: Einwohnerzahl ist eine Eingabe (letzte Volkszählung)
@nicht-modelliert 20000131/p4@LNO40002057/abs4/satz2: Neuberechnung ab dem Monatsersten nach der Verlautbarung; Folge: bis dahin gilt der alte Betrag
@nicht-modelliert 20000131/p10@LNO40002064/abs1: Ruhen der Entschädigung anderer Mandatare bei langer Nichtausübung; Folge: keine Entschädigung
@nicht-modelliert 20000131/p10@LNO40002064/abs3: Entschädigung der Vertretungsperson in der Höhe des Bürgermeisterbezugs; Folge: ihre eigene Entschädigung ruht
-/

-- Modultabelle: §§ 4 Abs 1 und 2, 10 Abs 2 NÖ GBezG | `festsetzbar_ueber_125`, `sonderzahlung_gerade`, `nachVerhinderung`

namespace AustrianLawLean.NOeGBezG.Amtsbezug

open Grundlagen.Wertung

/-- Ergebnis einer Geldrechnung. `cent n`: der Betrag in Cent. `rundungOffen`: der Betrag geht nicht ohne Rest in Cent auf,
    und das Gesetz regelt keine Rundung. `offen`: eine Voraussetzung der Rechnung ist offen. -/
inductive Geld where
  | cent (betrag : Nat)
  | rundungOffen
  | offen
  deriving DecidableEq, Repr

/-- Anteil `hundertstelProzent / 10000` eines Betrags in Cent, nur wenn er ohne Rest aufgeht (§ 4 Abs 1 und § 10 Abs 2 regeln
    keine Rundung). Beispiel: 50 v.H. sind `hundertstelProzent = 5000`. -/
def anteil (betrag hundertstelProzent : Nat) : Geld :=
  if (betrag * hundertstelProzent) % 10000 = 0 then .cent (betrag * hundertstelProzent / 10000) else .rundungOffen

/-- Spanne des Amtsbezuges in ganzen Prozent des Bezugsgehaltes nach der Einwohnerzahl (§ 4 Abs 2, Stufen inklusiv).
    @key 20000131/p4@LNO40002057/abs2 -/
def spanne (einwohner : Nat) : Nat × Nat :=
  if einwohner ≤ 1000 then (25, 35)
  else if einwohner ≤ 2500 then (35, 50)
  else if einwohner ≤ 5000 then (50, 70)
  else if einwohner ≤ 10000 then (70, 90)
  else if einwohner ≤ 20000 then (90, 115)
  else (115, 125)

/-- Darf der Gemeinderat den Amtsbezug mit `prozent` v.H. festsetzen (§ 4 Abs 2)? Die Höhe innerhalb der Spanne ist Ermessen
    (§ 4 Abs 3) und wird nicht geprüft. `ja` innerhalb der Spanne, sonst `nein`. -/
def festsetzbar (einwohner prozent : Nat) : Wertung :=
  if (spanne einwohner).1 ≤ prozent ∧ prozent ≤ (spanne einwohner).2 then .ja else .nein

theorem spanne_obergrenze (einwohner : Nat) : (spanne einwohner).2 ≤ 125 := by
  unfold spanne
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> decide

/-- Kein Gemeinderat darf über 125 v.H. festsetzen, in keiner Stufe. -/
theorem festsetzbar_ueber_125 (einwohner prozent : Nat) (h : 125 < prozent) :
    festsetzbar einwohner prozent = .nein := by
  unfold festsetzbar
  have h2 := spanne_obergrenze einwohner
  split
  · rename_i hc
    omega
  · rfl

/-- Beispiele: In einer Gemeinde mit 1.000 Einwohnern reicht die Spanne bis 35 v.H., mit 1.001 bis 50 v.H. -/
example : festsetzbar 1000 35 = .ja ∧ festsetzbar 1000 36 = .nein ∧ festsetzbar 1001 36 = .ja ∧
    festsetzbar 1001 51 = .nein := by
  decide

/-- Jede Grenze der Stufen nach § 4 Abs 2, auf beiden Seiten: 1.000 und 1.001 Einwohner, 2.500 und 2.501, und so weiter. -/
example : spanne 1000 = (25, 35) ∧ spanne 1001 = (35, 50) ∧ spanne 2500 = (35, 50) ∧ spanne 2501 = (50, 70) ∧
    spanne 5000 = (50, 70) ∧ spanne 5001 = (70, 90) ∧ spanne 10000 = (70, 90) ∧ spanne 10001 = (90, 115) ∧
    spanne 20000 = (90, 115) ∧ spanne 20001 = (115, 125) := by
  decide

/-- In einer Gemeinde mit 1.200 Einwohnern sind 40 v.H. zulässig, 55 v.H. nicht (§ 4 Abs 2). -/
theorem noeGBezG_festsetzung_bis2500 : festsetzbar 1200 40 = .ja ∧ festsetzbar 1200 55 = .nein := by
  decide

/-- Sonderzahlung für ein Kalendervierteljahr: 50 v.H. des Amtsbezuges des Auszahlungsmonats (§ 4 Abs 1).
    @key 20000131/p4@LNO40002057/abs1 -/
def sonderzahlungQuartal (amtsbezugCent : Nat) : Geld :=
  anteil amtsbezugCent 5000

/-- Ist der Amtsbezug gerade in Cent, so ist die Sonderzahlung genau seine Hälfte. -/
theorem sonderzahlung_gerade (a : Nat) (h : a % 2 = 0) : sonderzahlungQuartal a = .cent (a / 2) := by
  unfold sonderzahlungQuartal anteil
  have h1 : (a * 5000) % 10000 = 0 := by omega
  have h2 : a * 5000 / 10000 = a / 2 := by omega
  simp [h1, h2]

/-- Ist er ungerade in Cent, geht die Sonderzahlung nicht ohne Rest auf, und ohne Rundungsregel gibt es keinen Betrag. -/
theorem sonderzahlung_ungerade (a : Nat) (h : a % 2 = 1) : sonderzahlungQuartal a = .rundungOffen := by
  unfold sonderzahlungQuartal anteil
  have h1 : ¬ (a * 5000) % 10000 = 0 := by omega
  simp [h1]

example : sonderzahlungQuartal 300000 = .cent 150000 ∧ sonderzahlungQuartal 300001 = .rundungOffen := by
  decide

/-- Amtsbezug nach § 10 Abs 2: 80 v.H., wenn der Bürgermeister länger als ein Monat verhindert ist; sonst unverkürzt.
    Die Sonderzahlung folgt dem verkürzten Betrag (Lesart, siehe Kopf).
    @key 20000131/p10@LNO40002064/abs2 -/
def nachVerhinderung (amtsbezugCent : Nat) (laengerAlsEinMonat : Wertung) : Geld :=
  match laengerAlsEinMonat with
  | .ja => anteil amtsbezugCent 8000
  | .nein => .cent amtsbezugCent
  | .offen => .offen

example : nachVerhinderung 100000 .ja = .cent 80000 ∧ nachVerhinderung 100001 .ja = .rundungOffen ∧
    nachVerhinderung 100000 .nein = .cent 100000 ∧ nachVerhinderung 100000 .offen = .offen := by
  decide

end AustrianLawLean.NOeGBezG.Amtsbezug
