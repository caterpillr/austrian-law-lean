/-!
# Klimabonus 2024: Höhe des Sockelbetrags und des Regionalausgleichs (§§ 3, 4 KliBG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Klimabonusgesetz (KliBG,
Gesetzesnummer 20011819) § 3 (`NOR40269986`), § 4 (`NOR40245075`). Modelliert wird nur das Jahr 2024, der
letzte Auszahlungsjahr des Klimabonus (§ 2 Abs 2); die Beträge für 2022 und 2023 stehen nicht in der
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
* **Behinderte Minderjährige (§ 3 Abs 3 Satz 2):** „Dabei ist Abs. 2 nicht anzuwenden“ wird so gelesen, dass
  die Halbierung für die ganze Leistung entfällt, also auch für den Sockelbetrag. Der Wortlaut nennt nur den
  Regionalausgleich ausdrücklich; die engere Lesart (nur der Regionalausgleich entfällt) ist nicht gewählt.
* **Halbe Cent:** Ergibt sich nach der Halbierung ein Bruchteil eines Cents, sagt das Gesetz nichts zur Rundung.
  Das Modell rechnet ohne Rundung und zeigt den Fall (`halbcent_nur_minderjaehrig_kategorie2`), es entscheidet
  die Rundung nicht.
* **Minderjährig im Jahr (§ 3 Abs 2):** „das 18. Lebensjahr im Jahr … noch nicht vollendet haben“ wird als
  Geburtsjahr plus 18 größer als das Auszahlungsjahr gelesen. Wer im Auszahlungsjahr 18 wird, hat das 18.
  Lebensjahr in diesem Jahr vollendet (keine Halbierung).

## Rechtsprechung

Keine. Zu §§ 3 und 4 KliBG ist im RIS keine Rechtsprechung gefunden (Abfragen am 23. Dezember 2026, siehe
`KliBG/Anspruch.lean`).

## Befunde

* **Der Betrag für einen Erwachsenen ist in allen vier Kategorien ganzzahlig in Cent (`erwachsen_ganze_cent`):**
  Kategorie 1 ergibt 145 Euro, Kategorie 4 290 Euro, Kategorie 2 192,85 Euro, Kategorie 3 240,70 Euro.
* **Die Kategorie wirkt nur über den Regionalausgleich, und zwar nicht abnehmend (`kategorie_monoton`):** Je
  höher die Kategorie, desto höher der Betrag; der Sockelbetrag bleibt allen gemeinsam.
* **Der Sockelbetrag wird für Minderjährige halbiert, der Regionalausgleich ebenfalls (`minder_grenze`):**
  Kategorie 4 mit 18 Jahren 290 Euro, mit 17 Jahren 145 Euro. Die Grenze liegt beim Geburtsjahr 2006 (erwachsen)
  und 2007 (minderjährig für 2024).
* **Ein halber Cent entsteht nur in einem Fall (`halbcent_nur_minderjaehrig_kategorie2`):** Minderjährig in
  Kategorie 2 ergibt 96,425 Euro. Das Gesetz sagt nicht, wie auf volle Cent gerundet wird, die Rundung ist offen.
* **Behinderte Minderjährige erhalten den vollen Betrag (`behindert_nicht_halbiert`):** Kategorie 1 mit
  Mobilitätseinschränkung und 17 Jahren erhält 290 Euro, weil der Regionalausgleich dann 100 Prozent ist und die
  Halbierung nach der Lesart entfällt.

**Annahmen:** (1) Der Sockelbetrag ist der Wert 2024; eine Anpassung ist nicht vorgesehen, der Text nennt keine.
(2) Die Kategorie ist eine Eingabe aus der Verordnung nach § 4 Abs 4 (`Verordnung über die Klimabonus-
Regionalkategorisierung`, nicht gelesen), das Modell kennt die Zuordnung der Gemeinden nicht.

## Nicht modelliert

* Die Beträge für 2022 und 2023 (frühere Fassungen des § 3 Abs 1 und 4; nicht abgerufen).
* Die Verordnung über die Kategorisierung der Hauptwohnsitze und ihre Gemeinden: Die Kategorie ist eine Eingabe.
* Die Rückforderung nach § 2 Abs 5 und die Auszahlung an die Familienbeihilfebezieherin (§ 2 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4 KliBG (Sockelbetrag und Regionalausgleich 2024) | `kat2_erwachsen`, `halbcent_nur_minderjaehrig_kategorie2`

namespace AustrianLawLean.KliBG.Hoehe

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
  /-- Geburtsjahr (§ 3 Abs 2: Vollendung des 18. Lebensjahres im Auszahlungsjahr). -/
  geburtsjahr : Nat
  /-- Parkausweis (§ 29b StVO) oder Zusatzeintragung im Behindertenpass (§ 3 Abs 3). -/
  mobilitaetseingeschraenkt : Bool

/-- § 3 Abs 2: Minderjährig im Jahr, wenn das 18. Lebensjahr im Jahr nicht vollendet ist. Nach der Lesart
des Kopfs: Geburtsjahr plus 18 liegt nach dem Jahr. -/
def minderjaehrig (jahr : Nat) (e : Empfaenger) : Bool :=
  decide (jahr < e.geburtsjahr + 18)

/-- § 3 Abs 3: Mobilitätseingeschränkte erhalten den Regionalausgleich der Kategorie 4 (100 Prozent). -/
def ausgleichProzent (e : Empfaenger) : Nat :=
  if e.mobilitaetseingeschraenkt then 100 else regionalProzent e.kategorie

/-- § 3 Abs 2 Satz 1 ohne § 3 Abs 3 („Dabei ist Abs. 2 nicht anzuwenden“): Halbierung nur für Minderjährige,
die nicht mobilitätseingeschränkt sind. Lesart, siehe Kopf. -/
def halbiert (jahr : Nat) (e : Empfaenger) : Bool :=
  minderjaehrig jahr e && !e.mobilitaetseingeschraenkt

/-- Auszahlung 2024 in Hundertstel-Cent (§ 3 Abs 1 bis 3, § 4 Abs 1). -/
def auszahlung2024 (e : Empfaenger) : Nat :=
  let s := sockel2024
  let a := s * ausgleichProzent e / 100
  if halbiert 2024 e then s / 2 + a / 2 else s + a

/-! ## Beispiele und Sätze -/

/-- Erwachsene (geboren 1990), ohne Mobilitätseinschränkung, in Kategorie `k`. -/
def erwachsen (k : Kategorie) : Empfaenger :=
  { kategorie := k, geburtsjahr := 1990, mobilitaetseingeschraenkt := false }

/-- Minderjährige (geboren 2007, 2024 noch nicht 18), in Kategorie `k`. -/
def minderjaehrig17 (k : Kategorie) : Empfaenger :=
  { kategorie := k, geburtsjahr := 2007, mobilitaetseingeschraenkt := false }

/-- § 3 Abs 1 und § 4 Abs 1: Kategorie 1 ergibt genau den Sockelbetrag, 145 Euro. -/
theorem kat1_erwachsen : auszahlung2024 (erwachsen .kat1) = euro 145 := by decide

/-- § 4 Abs 1 Z 4: Kategorie 4 ergibt den doppelten Sockelbetrag, 290 Euro. -/
theorem kat4_erwachsen : auszahlung2024 (erwachsen .kat4) = euro 290 := by decide

/-- § 4 Abs 1 Z 2: Kategorie 2 ergibt 192,85 Euro (145 Euro und 33 Prozent davon). -/
theorem kat2_erwachsen : auszahlung2024 (erwachsen .kat2) = 1928500 := by decide

/-- Erwachsene: alle vier Kategorien ergeben ganze Cent. -/
theorem erwachsen_ganze_cent :
    [Kategorie.kat1, .kat2, .kat3, .kat4].all
      (fun k => auszahlung2024 (erwachsen k) % 100 == 0) = true := by decide

/-- Kategorie aufsteigend: Eine höhere Kategorie erhält nie weniger (§ 4 Abs 1). -/
theorem kategorie_monoton :
    auszahlung2024 (erwachsen .kat1) ≤ auszahlung2024 (erwachsen .kat2) ∧
    auszahlung2024 (erwachsen .kat2) ≤ auszahlung2024 (erwachsen .kat3) ∧
    auszahlung2024 (erwachsen .kat3) ≤ auszahlung2024 (erwachsen .kat4) := by decide

/-- § 3 Abs 2: Grenze beidseitig. Geboren 2006 ist im Jahr 2024 nicht minderjährig (volle 290 Euro in
Kategorie 4), geboren 2007 schon (halbiert, 145 Euro). -/
theorem minder_grenze :
    auszahlung2024 { kategorie := .kat4, geburtsjahr := 2006, mobilitaetseingeschraenkt := false } = euro 290 ∧
    auszahlung2024 (minderjaehrig17 .kat4) = euro 145 := by decide

/-- Halbe Cent: Nur minderjährig in Kategorie 2 ergibt keinen ganzen Cent (96,425 Euro); die Rundung
ist nicht geregelt. -/
theorem halbcent_nur_minderjaehrig_kategorie2 :
    auszahlung2024 (minderjaehrig17 .kat2) = 964250 ∧ auszahlung2024 (minderjaehrig17 .kat2) % 100 = 50 ∧
    [Kategorie.kat1, .kat3, .kat4].all
      (fun k => auszahlung2024 (minderjaehrig17 k) % 100 == 0) = true := by decide

/-- § 3 Abs 3: Mobilitätseingeschränkt, 17 Jahre, Kategorie 1: Regionalausgleich 100 Prozent, keine
Halbierung (Lesart, siehe Kopf): 290 Euro. -/
theorem behindert_nicht_halbiert :
    auszahlung2024 { kategorie := .kat1, geburtsjahr := 2007, mobilitaetseingeschraenkt := true } = euro 290 := by
  decide

end AustrianLawLean.KliBG.Hoehe
