import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Klimabonus 2024: Höhe des Sockelbetrags und des Regionalausgleichs (§§ 3, 4 KliBG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Klimabonusgesetz (KliBG,
Gesetzesnummer 20011819) § 3 (`NOR40269986`), § 4 (`NOR40245075`). Modelliert wird nur das Jahr 2024, das
letzte Anspruchsjahr des Klimabonus (§ 2 Abs 2); die Beträge für 2022 und 2023 stehen nicht in der
geltenden Fassung und sind hier nicht gelesen.

Zitate:
* **§ 3 Abs 1 Satz 1 KliBG:** „Der einer Person für das Jahr 2024 auszuzahlende regionale Klimabonus besteht
  aus einem Sockelbetrag in Höhe von 145 Euro sowie dem Regionalausgleich gemäß § 4.“
* **§ 3 Abs 2 KliBG:** „Personen, an die der regionale Klimabonus nach § 2 ausbezahlt wird und die das 18.
  Lebensjahr im Jahr, für welches die Auszahlung erfolgt, noch nicht vollendet haben, erhalten den regionalen
  Klimabonus in der Höhe von 50 Prozent des Sockelbetrages sowie in Höhe von 50 Prozent des Regionalausgleichs
  gemäß § 4.“
* **§ 3 Abs 3 KliBG:** „Menschen mit Behinderungen, die Inhaber eines Parkausweises gemäß § 29b der
  Straßenverkehrsordnung 1960, BGBl. Nr. 159/1960 sind oder über die Zusatzeintragung ‚Benützung öffentlicher
  Verkehrsmittel wegen dauerhafter Mobilitätseinschränkung aufgrund einer Behinderung nicht zumutbar‘ im
  Behindertenpass gemäß §§ 40 ff des Bundesbehindertengesetzes, BGBl. Nr. 283/1990 verfügen, erhalten den
  Regionalausgleich gemäß § 4 Abs. 1 Z 4. Dabei ist Abs. 2 nicht anzuwenden.“
* **§ 4 Abs 1 KliBG:** „Der Regionalausgleich beträgt 1. für Personen mit Hauptwohnsitz der Kategorie 1: 0
  Prozent des Sockelbetrags, 2. für Personen mit Hauptwohnsitz der Kategorie 2: 33 Prozent des Sockelbetrags,
  3. für Personen mit Hauptwohnsitz der Kategorie 3: 66 Prozent des Sockelbetrags und 4. für Personen mit
  Hauptwohnsitz der Kategorie 4: 100 Prozent des Sockelbetrags.“
* **§ 4 Abs 4 KliBG** (Verordnung, Auszug): „… hat … die Kategorisierung der Hauptwohnsitze gemäß Abs. 1 zumindest
  alle fünf Jahre zu überprüfen und die aktuelle Zuordnung mittels Verordnung festzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Einheit: Hundertstel-Cent (1 Euro = 10 000). Die Halbierung und die Prozentsätze bleiben damit ganzzahlig,
das Gesetz selbst regelt keine Rundung.

Lesarten:
* **Behinderte Minderjährige (§ 3 Abs 3 Satz 2):** „Dabei ist Abs. 2 nicht anzuwenden“ lässt zwei Lesarten zu.
  Weit: Die Halbierung entfällt für die ganze Leistung (`auszahlung2024`). Eng: Nur der Regionalausgleich,
  den der Satz davor nennt, wird nicht halbiert, der Sockelbetrag schon (`auszahlung2024Eng`). Die weite ist
  die Hauptfunktion: Der Satz erklärt den ganzen Abs 2 für nicht anwendbar, und die Erläuterungen sagen es
  ausdrücklich: ‚sollen in jedem Fall sowohl den vollen Sockelbetrag, als auch den vollen Regionalausgleich
  erhalten‘ (ErläutRV 1292 BlgNR XXVII. GP, Allgemeiner Teil), ‚In diesem Fall erfolgt auch kein Abschlag aufgrund
  einer Unterschreitung der Altersgrenze nach § 3 Abs. 2‘ (ebenda, Zu § 3; Abs 3 hatte schon den heutigen
  Wortlaut). `lesarten_behindert_minderjaehrig` zeigt den Unterschied (290 gegen 217,50 Euro in Kategorie 1).
  Eine Entscheidung dazu ist nicht bekannt.
* **Halbe Cent:** Nach der Halbierung kann ein Bruchteil eines Cents entstehen; das Gesetz sagt nichts zur
  Rundung. Das Modell rechnet ohne Rundung.
* **Minderjährig im Jahr (§ 3 Abs 2):** „die das 18. Lebensjahr im Jahr, für welches die Auszahlung erfolgt, noch nicht
  vollendet haben“. Wer spätestens am 31. Dezember 2024 den 18. Geburtstag hat, hat das Lebensjahr im Jahr vollendet (keine
  Halbierung); wer ihn erst am 2. Jänner 2025 oder später hat, hat es nicht vollendet (Halbierung). Am Geburtstag 1. Jänner 2025
  (Geburt am 1. Jänner 2007) gehen die Vollendungsregeln auseinander: Nach § 903 Satz 1 ABGB (`Datum.vollendetAmAnfang`) zählt erst
  der Anfang des 1. Jänner 2025, nach VwGH 95/08/0240 ist das Lebensjahr schon mit Ablauf des Vortags, also noch 2024, vollendet
  (`Datum.vollendetBisAblauf`; Stellen in `Grundlagen/Lebensalter.lean`). Das Modell legt keine Lesart fest: Das Ergebnis ist
  `offen` (`none`), außer die Halbierung ist ohnehin ausgeschlossen (Mobilitätseinschränkung, weite Lesart). Wie in
  `Fischerei/Altersgrenze.lean` bleibt der Grenztag offen.

## Rechtsprechung

Zu §§ 3 und 4 wurde keine Entscheidung gefunden (Abfragen im Kopf von `KliBG.Anspruch`, 23. Dezember 2026).

## Befunde

* **Erwachsene ohne Mobilitätseinschränkung erhalten ganze Centbeträge (`erwachsen_ganze_cent`, `kat3_erwachsen`):** Kategorie 1
  145 Euro, Kategorie 2 192,85 Euro, Kategorie 3 240,70 Euro, Kategorie 4 290 Euro.
* **Eine höhere Kategorie bringt einem Erwachsenen ohne Mobilitätseinschränkung nie weniger
  (`kategorie_monoton`).** Bei Mobilitätseinschränkung wirkt die Kategorie nicht (§ 3 Abs 3, `mobil_kategorie_egal`).
* **Minderjährige ohne Mobilitätseinschränkung erhalten die Hälfte (`minder_haelfte`):** Kategorie 4 mit
  Geburtstag bis 31. Dezember 2006 290 Euro, ab 2. Jänner 2007 145 Euro, am 1. Jänner 2007 offen (für 2024,
  `minder_grenze`).
* **Ein halber Cent entsteht ohne Mobilitätseinschränkung nur bei Minderjährigen in Kategorie 2
  (`halbcent_nur_minderjaehrig_kategorie2`):** 96,425 Euro.
* **Mobilitätseingeschränkte Minderjährige erhalten nach der Hauptlesart, die die Erläuterungen stützen, den vollen Betrag
  von 290 Euro; der Wortlaut allein ließe auch 217,50 Euro in Kategorie 1 zu (`lesarten_behindert_minderjaehrig`).**

**Annahmen:** (1) Der Sockelbetrag ist der Wert 2024 (§ 3 Abs 1 Satz 1; Satz 2 schließt Abs 4 für 2024 aus).
(2) Die Kategorie ist eine Eingabe aus der Verordnung nach § 4 Abs 4 (nicht gelesen).

## Nicht modelliert

* Die Beträge für 2022 und 2023 (frühere Fassungen des § 3 Abs 1 und 4; nicht abgerufen).
* Die Verordnung über die Kategorisierung der Hauptwohnsitze und ihre Gemeinden: Die Kategorie ist eine Eingabe.
* Die Rückforderung nach § 2 Abs 5 und die Auszahlung an die Familienbeihilfebezieherin (§ 2 Abs 3).
* § 4 Abs 2 (Wechsel des Hauptwohnsitzes: es zählt der mit den überwiegenden Kalendertagen) und § 4 Abs 3
  (Kriterien der Kategorisierung). Die Kategorie ist die bereits nach Abs 2 bestimmte.
* § 6 (Hinzurechnung für 2024 bei Einkommen von mehr als 66.612 Euro).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4 KliBG (Sockelbetrag und Regionalausgleich 2024) | `kategorie_monoton`, `halbcent_nur_minderjaehrig_kategorie2`, `lesarten_behindert_minderjaehrig`

namespace AustrianLawLean.KliBG.Hoehe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Hauptwohnsitz-Kategorie nach § 4 Abs 1 Z 1 bis 4 (Eingabe; die Zuordnung steht in der Verordnung nach
§ 4 Abs 4). -/
inductive Kategorie
  | kat1 | kat2 | kat3 | kat4
  deriving DecidableEq, Repr

/-- Einheit des Modells: Hundertstel-Cent. Ein Euro sind 10 000 Einheiten. -/
def euro (e : Nat) : Nat := e * 10000

/-- Sockelbetrag 2024: 145 Euro (§ 3 Abs 1 Satz 1). -/
def sockel2024 : Nat := euro 145

/-- § 4 Abs 1: Regionalausgleich in Prozent des Sockelbetrags je Kategorie. -/
def regionalProzent : Kategorie → Nat
  | .kat1 => 0
  | .kat2 => 33
  | .kat3 => 66
  | .kat4 => 100

/-- Eingaben für die Höhe der Leistung einer Person. Alle Felder ohne Voreinstellung. -/
structure Empfaenger where
  /-- Kategorie des Hauptwohnsitzes (§ 4 Abs 1; Eingabe aus der Verordnung). -/
  kategorie : Kategorie
  /-- Geburtsdatum (§ 3 Abs 2: Vollendung des 18. Lebensjahres im Auszahlungsjahr). -/
  geburtsdatum : Datum
  /-- Parkausweis (§ 29b StVO) oder Zusatzeintragung im Behindertenpass (§ 3 Abs 3). -/
  mobilitaetseingeschraenkt : Bool

/-- § 3 Abs 2: Hat die Person das 18. Lebensjahr im Jahr `jahr` „noch nicht vollendet“ (`ja`)? `nein`, wenn der 18.
Geburtstag spätestens am 31. Dezember liegt; `offen` beim Geburtstag am 1. Jänner danach (Lesarten im Kopf). -/
def minderjaehrig (jahr : Nat) (e : Empfaenger) : Wertung :=
  if Datum.vollendetAmAnfang e.geburtsdatum ⟨jahr, 12, 31⟩ 18 then .nein
  else if Datum.vollendetBisAblauf e.geburtsdatum ⟨jahr, 12, 31⟩ 18 then .offen
  else .ja

/-- Eingabe möglich: gültiges Geburtsdatum, spätestens am 31. Dezember des Jahres. -/
def moeglich (jahr : Nat) (e : Empfaenger) : Bool :=
  e.geburtsdatum.gueltig && Datum.le e.geburtsdatum ⟨jahr, 12, 31⟩

/-- § 3 Abs 3: Mobilitätseingeschränkte erhalten den Regionalausgleich der Kategorie 4 (100 Prozent). -/
def ausgleichProzent (e : Empfaenger) : Nat :=
  if e.mobilitaetseingeschraenkt then 100 else regionalProzent e.kategorie

/-- Auszahlung 2024 in Hundertstel-Cent (§ 3 Abs 1 bis 3, § 4 Abs 1). Mobilitätseingeschränkte erhalten die volle
Leistung („Dabei ist Abs. 2 nicht anzuwenden“, weite Lesart, siehe Kopf). `none`: offen (Geburt am 1. Jänner 2007 ohne
Mobilitätseinschränkung) oder unmögliche Eingabe (ungültiges oder nach 2024 liegendes Geburtsdatum). -/
def auszahlung2024 (e : Empfaenger) : Option Nat :=
  let s := sockel2024
  let a := s * ausgleichProzent e / 100
  if !moeglich 2024 e then none
  else if e.mobilitaetseingeschraenkt then some (s + a)
  else match minderjaehrig 2024 e with
    | .ja => some (s / 2 + a / 2)
    | .nein => some (s + a)
    | .offen => none

/-- Die enge Lesart zu § 3 Abs 3 Satz 2: Der Regionalausgleich der Mobilitätseingeschränkten wird nicht
halbiert, der Sockelbetrag der Minderjährigen aber schon. -/
def auszahlung2024Eng (e : Empfaenger) : Option Nat :=
  if !moeglich 2024 e then none
  else if e.mobilitaetseingeschraenkt then
    let s := sockel2024
    let a := s * ausgleichProzent e / 100
    match minderjaehrig 2024 e with
    | .ja => some (s / 2 + a)
    | .nein => some (s + a)
    | .offen => none
  else auszahlung2024 e

/-! ## Beispiele und Sätze -/

/-- Erwachsene (geboren 1990), ohne Mobilitätseinschränkung, in Kategorie `k`. -/
def erwachsen (k : Kategorie) : Empfaenger :=
  { kategorie := k, geburtsdatum := ⟨1990, 1, 1⟩, mobilitaetseingeschraenkt := false }

/-- Am 15. Mai 2007 geboren (2024 noch nicht 18), in Kategorie `k`. -/
def minderjaehrig17 (k : Kategorie) : Empfaenger :=
  { kategorie := k, geburtsdatum := ⟨2007, 5, 15⟩, mobilitaetseingeschraenkt := false }

/-- § 3 Abs 1 und § 4 Abs 1: Kategorie 1 ergibt genau den Sockelbetrag, 145 Euro. -/
theorem kat1_erwachsen : auszahlung2024 (erwachsen .kat1) = some (euro 145) := by decide

/-- § 4 Abs 1 Z 4: Kategorie 4 ergibt den doppelten Sockelbetrag, 290 Euro. -/
theorem kat4_erwachsen : auszahlung2024 (erwachsen .kat4) = some (euro 290) := by decide

/-- § 4 Abs 1 Z 2: Kategorie 2 ergibt 192,85 Euro (145 Euro und 33 Prozent davon). -/
theorem kat2_erwachsen : auszahlung2024 (erwachsen .kat2) = some 1928500 := by decide

/-- Erwachsene ohne Mobilitätseinschränkung: alle vier Kategorien ergeben ganze Cent. -/
theorem erwachsen_ganze_cent :
    [Kategorie.kat1, .kat2, .kat3, .kat4].all
      (fun k => (auszahlung2024 (erwachsen k)).any (fun b => b % 100 == 0)) = true := by decide

/-- Erwachsene ohne Mobilitätseinschränkung: Eine höhere Kategorie erhält nie weniger (§ 4 Abs 1). -/
theorem kategorie_monoton :
    (auszahlung2024 (erwachsen .kat1)).getD 0 ≤ (auszahlung2024 (erwachsen .kat2)).getD 0 ∧
    (auszahlung2024 (erwachsen .kat2)).getD 0 ≤ (auszahlung2024 (erwachsen .kat3)).getD 0 ∧
    (auszahlung2024 (erwachsen .kat3)).getD 0 ≤ (auszahlung2024 (erwachsen .kat4)).getD 0 := by decide

/-- § 4 Abs 1 Z 3: Kategorie 3 ergibt 240,70 Euro. -/
theorem kat3_erwachsen : auszahlung2024 (erwachsen .kat3) = some 2407000 := by decide

/-- § 3 Abs 2: Minderjährige ohne Mobilitätseinschränkung erhalten in jeder Kategorie die Hälfte. -/
theorem minder_haelfte (k : Kategorie) :
    (auszahlung2024 (minderjaehrig17 k)).map (· * 2) = auszahlung2024 (erwachsen k) := by
  cases k <;> decide

/-- § 3 Abs 3: Bei Mobilitätseinschränkung kommt es auf die Kategorie nicht an. -/
theorem mobil_kategorie_egal (k l : Kategorie) (geb : Datum) :
    auszahlung2024 { kategorie := k, geburtsdatum := geb, mobilitaetseingeschraenkt := true } =
      auszahlung2024 { kategorie := l, geburtsdatum := geb, mobilitaetseingeschraenkt := true } := by
  simp [auszahlung2024, ausgleichProzent, moeglich]

/-- Kategorie 4, nicht mobilitätseingeschränkt, geboren am `geb`. -/
def kategorie4 (geb : Datum) : Empfaenger :=
  { kategorie := .kat4, geburtsdatum := geb, mobilitaetseingeschraenkt := false }

/-- § 3 Abs 2: Grenze beidseitig für 2024. Am 31. Dezember 2006 (und davor) Geborene bekommen 290 Euro, am 2. Jänner
2007 (und danach) Geborene 145 Euro; am 1. Jänner 2007 ist es offen. Wer mobilitätseingeschränkt ist, bekommt auch dann
290 Euro. -/
theorem minder_grenze :
    auszahlung2024 (kategorie4 ⟨2006, 12, 31⟩) = some (euro 290) ∧
    auszahlung2024 (kategorie4 ⟨2007, 1, 1⟩) = none ∧
    auszahlung2024 (kategorie4 ⟨2007, 1, 2⟩) = some (euro 145) ∧
    auszahlung2024 { kategorie4 ⟨2007, 1, 1⟩ with mobilitaetseingeschraenkt := true } = some (euro 290) := by decide

/-- § 3 Abs 2: Wer 2006 geboren ist (im Jahr 2024 18 geworden), erhält die volle Leistung, wer im Jahr 2007 nach dem
1. Jänner geboren ist, die halbe. -/
theorem minderjaehrig_grenztage :
    minderjaehrig 2024 (kategorie4 ⟨2006, 1, 1⟩) = .nein ∧
    minderjaehrig 2024 (kategorie4 ⟨2006, 12, 31⟩) = .nein ∧
    minderjaehrig 2024 (kategorie4 ⟨2007, 1, 1⟩) = .offen ∧
    minderjaehrig 2024 (kategorie4 ⟨2007, 1, 2⟩) = .ja := by decide

/-- Unmögliche Eingaben (Geburt nach 2024, ungültiges Datum) ergeben nichts. -/
theorem geburtsdatum_unmoeglich :
    auszahlung2024 (kategorie4 ⟨2030, 1, 1⟩) = none ∧
    auszahlung2024 (kategorie4 ⟨2025, 1, 1⟩) = none ∧
    auszahlung2024 (kategorie4 ⟨2000, 2, 30⟩) = none ∧
    auszahlung2024Eng (kategorie4 ⟨2030, 1, 1⟩) = none ∧
    auszahlung2024 (kategorie4 ⟨2024, 12, 31⟩) = some (euro 145) ∧
    auszahlung2024Eng { kategorie4 ⟨2025, 1, 1⟩ with mobilitaetseingeschraenkt := true } = none ∧
    auszahlung2024Eng { kategorie4 ⟨2024, 12, 31⟩ with mobilitaetseingeschraenkt := true } = some 2175000 := by decide

/-- Halbe Cent: Ohne Mobilitätseinschränkung ergibt nur minderjährig in Kategorie 2 keinen ganzen Cent
(96,425 Euro); die Rundung ist nicht geregelt. -/
theorem halbcent_nur_minderjaehrig_kategorie2 :
    auszahlung2024 (minderjaehrig17 .kat2) = some 964250 ∧ 964250 % 100 = 50 ∧
    [Kategorie.kat1, .kat3, .kat4].all
      (fun k => (auszahlung2024 (minderjaehrig17 k)).any (fun b => b % 100 == 0)) = true := by decide

/-- Die beiden Lesarten zu § 3 Abs 3 Satz 2 am Beispiel: mobilitätseingeschränkt, 17 Jahre, Kategorie 1:
290 Euro (weit) oder 217,50 Euro (eng). -/
theorem lesarten_behindert_minderjaehrig :
    auszahlung2024 { minderjaehrig17 .kat1 with mobilitaetseingeschraenkt := true } = some (euro 290) ∧
    auszahlung2024Eng { minderjaehrig17 .kat1 with mobilitaetseingeschraenkt := true } = some 2175000 ∧
    auszahlung2024Eng { kategorie4 ⟨2006, 5, 1⟩ with mobilitaetseingeschraenkt := true } = some (euro 290) ∧
    auszahlung2024Eng { kategorie4 ⟨2007, 1, 1⟩ with mobilitaetseingeschraenkt := true } = none ∧
    auszahlung2024Eng (minderjaehrig17 .kat4) = some (euro 145) := by
  decide

end AustrianLawLean.KliBG.Hoehe
