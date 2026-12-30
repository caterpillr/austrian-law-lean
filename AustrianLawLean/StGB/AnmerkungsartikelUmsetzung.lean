import AustrianLawLean.StGB.Schlussbestimmungen

/-!
# Anmerkungsartikel des StGB: Umsetzungs- und Notifikationshinweise

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgerufen am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, Gesetzesnummer `10002296`). Das RIS führt unter dem StGB neben den Paragraphen Anmerkungsartikel, die in Novellen stehen und beim geänderten Paragraphen als Anmerkung („Anm.: aus BGBl. …, zu den §§ …“) wiedergegeben sind. Die Artikelnummer kommt in der Gesamtfassung mehrfach vor (Art. 3 bis Art. 7 und Art. 12 mehrfach). **Dokumentnummer und Text wurden deshalb gegeneinander geprüft:** Die Dokumentnummer `NOR…` bestimmt die Novelle; die Anmerkung am Kopf des Textes nennt sie (BGBl.-Zusatz in der Spalte „Kundmachung“); ein Gesamtvergleich der Metadaten („Kundmachungsorgan“ der Dokumentseite) mit dieser Anmerkung stimmt bei allen elf Dokumenten überein. Die Einträge in `stand.json` tragen die schlichte Nummer; die Dokumentnummer unterscheidet sie. Die Schlüssel der mehrdeutigen Artikel tragen die Dokumentnummer (`art3@NOR40152333/abs1`), der von Art. 13 nicht, weil dessen Nummer in der Gesamtfassung eindeutig ist.

Dieses Modul behandelt elf Dokumente, die nur sagen, welche Richtlinie mit einem Bundesgesetz umgesetzt oder notifiziert wurde (die Artikel mit Übergangs- und Inkrafttretensregeln stehen in `StGB.AnmerkungsartikelUebergang`):

| Dokument | Artikel | Kundmachung | Richtlinie(n) |
|---|---|---|---|
| `NOR40132536` | Art. 3 | BGBl. I Nr. 103/2011 | 2008/99/EG (Umweltstrafrecht) |
| `NOR40152333` | Art. 3 | BGBl. I Nr. 116/2013 | 2011/93/EU, 2011/36/EU |
| `NOR40194056` | Art. 3 | BGBl. I Nr. 117/2017 | (EU) 2015/849 |
| `NOR40239805` | Art. 3 | BGBl. I Nr. 201/2021 | (EU) 2019/713 |
| `NOR40252087` | Art. 3 | BGBl. I Nr. 40/2023 | (EU) 2017/541 |
| `NOR40270782` | Art. 3 | BGBl. I Nr. 45/2025 | (EU) 2024/1385 |
| `NOR40208387` | Art. 4 | BGBl. I Nr. 70/2018 | 2017/541/EU |
| `NOR40219971` | Art. 5 | BGBl. I Nr. 111/2019 | (EU) 2017/1371 |
| `NOR40235986` | Art. 6 | BGBl. I Nr. 159/2021 | (EU) 2018/1673 |
| `NOR40229318` | Art. 12 | BGBl. I Nr. 148/2020 | Notifikation (EU) 2015/1535, Nr. 2020/547/A und 2020/548/A |
| `NOR40173749` | Art. 13 | BGBl. I Nr. 112/2015 | 2014/42/EU, 2014/62/EU, Richtlinie über Angriffe auf Informationssysteme |

Zitate (aus den NOR-Dokumenten, jeweils der erste Satz, der Titel der Richtlinie und die Fundstelle im Amtsblatt stehen im RIS):
* **Art. 3 (BGBl. I Nr. 103/2011, `NOR40132536`):** „Artikel 1 Z 2 bis 10 dieses Bundesgesetzes dient der Umsetzung der Richtlinie 2008/99/EG über den Schutz der Umwelt durch das Strafrecht, ABl. L 328 vom 6.12.2008, S. 28.“
* **Art. 3 (BGBl. I Nr. 116/2013, `NOR40152333`):** Abs. 1: „Artikel 1 Z 3, 4, 12 bis 18 sowie 22 und Artikel 2 Z 1 dieses Bundesgesetzes dienen der Umsetzung der Richtlinie 2011/93/EU zur Bekämpfung des sexuellen Missbrauchs und der sexuellen Ausbeutung von Kindern sowie der Kinderpornografie sowie zur Ersetzung des Rahmenbeschlusses 2004/68/JI, ABl. Nr. L 335 vom 17.12.2011 S. 1, in der Fassung der Berichtigung ABl. Nr. L 18 vom 21.1.2012 S. 7.“ Abs. 2: „Artikel 1 Z 5 dieses Bundesgesetzes dient der Umsetzung der Richtlinie 2011/36/EU zur Verhütung und Bekämpfung des Menschenhandels und zum Schutz seiner Opfer sowie zur Ersetzung des Rahmenbeschlusses 2002/629/JI, ABl. Nr. L 101 vom 15.4.2011 S. 1.“
* **Art. 3 (BGBl. I Nr. 117/2017, `NOR40194056`):** „§ 165 Abs. 1 und § 278c Abs. 1 Z 2 StGB in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2017 dienen der Umsetzung der Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung, zur Änderung der Verordnung (EU) Nr. 648/2012 und zur Aufhebung der Richtlinie 2005/60/EG und der Richtlinie 2006/70/EG, ABl. Nr. L 141 vom 05.06.2015 S. 73.“
* **Art. 3 (BGBl. I Nr. 201/2021, `NOR40239805`):** „Dieses Bundesgesetz dient der Umsetzung der Richtlinie (EU) 2019/713 zur Bekämpfung von Betrug und Fälschung im Zusammenhang mit unbaren Zahlungsmitteln und zur Ersetzung des Rahmenbeschlusses 2001/413/JI des Rates, ABl. Nr. L 123 vom 10.05.2019 S. 18.“
* **Art. 3 (BGBl. I Nr. 40/2023, `NOR40252087`):** „Dieses Bundesgesetz dient der Umsetzung der Richtlinie (EU) 2017/541 zur Terrorismusbekämpfung, ABl. Nr. L 88 vom 31.3.2017, S. 6.“
* **Art. 3 (BGBl. I Nr. 45/2025, `NOR40270782`):** „Art. 1 Z 3 dieses Bundesgesetzes dient der Umsetzung der Richtlinie (EU) 2024/1385 zur Bekämpfung von Gewalt gegen Frauen und häuslicher Gewalt, ABl. Nr. L 2024/1358 vom 24.05.2024.“
* **Art. 4 (BGBl. I Nr. 70/2018, `NOR40208387`):** „Z 1 bis 3 und 6 bis 11 dieses Bundesgesetzes dient der Umsetzung der Richtlinie 2017/541/EU des Europäischen Parlaments und des Rates vom 15. März 2017 zur Terrorismusbekämpfung und zur Ersetzung des Rahmenbeschlusses 2002/475/JI des Rates und zur Änderung des Beschlusses 2005/671/JI des Rates, ABl. Nr. L 88 vom 31.03.2017 S 6.“
* **Art. 5 (BGBl. I Nr. 111/2019, `NOR40219971`):** „Dieses Bundesgesetz dient der Umsetzung der Richtlinie (EU) 2017/1371 über die strafrechtliche Bekämpfung von gegen die finanziellen Interessen der Union gerichtetem Betrug, ABl. Nr. L 198 vom 28.07.2017 S 29, in der Fassung der Berichtigung ABl. Nr. L 350 vom 29.12.2017 S. 50.“
* **Art. 6 (BGBl. I Nr. 159/2021, `NOR40235986`):** „Z 4 und 8 dieses Bundesgesetzes dient der Umsetzung der Richtlinie (EU) 2018/1673 über die strafrechtliche Bekämpfung der Geldwäsche, ABl. Nr. L 284 vom 12.11.2018 S 22.“
* **Art. 12 (BGBl. I Nr. 148/2020, `NOR40229318`):** „Der Inhalt dieser Vorschrift wurde nach den Bestimmungen der Richtlinie (EU) 2015/1535 des Europäischen Parlaments und des Rates vom 9. September 2015 über ein Informationsverfahren auf dem Gebiet der technischen Vorschriften und der Vorschriften für die Dienste der Informationsgesellschaft zu den Notifizierungsnummern 2020/547/A und 2020/548/A notifiziert.“
* **Art. 13 (BGBl. I Nr. 112/2015, `NOR40173749`):** Abs. 1: „Artikel 1 Z 2 und Artikel 3 Z 28 dieses Bundesgesetzes dient der Umsetzung der Richtlinie 2014/42/EU des Europäischen Parlaments und des Rates über die Sicherstellung und Einziehung von Erträgen aus Straftaten in der EU ABl. Nr. L 127 vom 29.04.2014 S 39 in der Fassung der Berichtigung ABl. Nr. L 138 vom 13.05.2014 S 114.“ Abs. 2: „Artikel 1 Z 13 und 182 dieses Bundesgesetzes dienen der Umsetzung der Richtlinie 2014/62/EU des Europäischen Parlaments und des Rates zum strafrechtlichen Schutz des Euro und anderer Währungen gegen Geldfälschung und zur Ersetzung des Rahmenbeschlusses 2000/383/JI des Rates, ABl. Nr. L 151 vom 21.05.2014 S 1.“ Abs. 3: „Artikel 1 Z 6, 54, 65 bis 69 dieses Bundesgesetzes dienen der Umsetzung Richtlinie des Europäischen Parlaments und des Rates über Angriffe auf Informationssysteme und zur Aufhebung des Rahmenbeschlusses 2005/222/JI des Rates ABl. Nr. L 218 vom 14.08.2013 S 8.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026 (`tools/paket_vorbereiten.py`, je Nummer die ersten zehn Treffer, Abfrage „StGB Art<Nummer>“): 0 Treffer für alle Nummern. Die Abfrage kann die Artikel verschiedener Novellen nicht unterscheiden und erfasst Rechtssätze nicht, die das RIS unter dem Änderungsgesetz selbst verschlagwortet; sie ist deshalb kein Beleg dafür, dass es keine Rechtsprechung zu den Umsetzungshinweisen gibt. Es wurde kein Rechtssatz gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung gelesen wurde.

**Wortlautfragen** (nicht als Spannung geführt):
* Art. 13 (BGBl. I Nr. 112/2015) Abs. 3 nennt die Richtlinie über Angriffe auf Informationssysteme ohne Nummer („Umsetzung Richtlinie des Europäischen Parlaments und des Rates über Angriffe auf Informationssysteme und zur Aufhebung des Rahmenbeschlusses 2005/222/JI“). § 327 Z 3 nennt dieselbe Richtlinie mit dem Titel Richtlinie 2013/40/EU über Angriffe auf Informationssysteme und zur Aufhebung des Rahmenbeschlusses 2005/222/JI des Rates und der Fundstelle ABl. Nr. L 218 vom 14.08.2013 S. 8. Das Modell setzt beide gleich (Zuordnung aus Titel und Fundstelle, die in beiden Dokumenten stimmen; Annahme).
* Die Fundstelle der Richtlinie (EU) 2024/1385 im Amtsblatt lautet im Wortlaut „Nr. L 2024/1358 vom 24.05.2024“ (Art. 3, BGBl. I Nr. 45/2025). Die Nummer 2024/1358 und die Richtlinie 2024/1385 sind verschieden; das Modell führt die Richtlinie nach der im Wortlaut ausdrücklich genannten Nummer (2024/1385) und merkt die Abweichung der Amtsblatt-Nummer an, ohne sie zu bewerten.
* Art. 3 (BGBl. I Nr. 40/2023) und Art. 4 (BGBl. I Nr. 70/2018) nennen dieselbe Richtlinie (EU) 2017/541; sie gehören zu verschiedenen Novellen und werden getrennt geführt.
* Die Hinweise nennen bei einigen Novellen einzelne Artikel und Ziffern („Artikel 1 Z 2 bis 10“), bei anderen das ganze Bundesgesetz („Dieses Bundesgesetz“). Das Modell führt nur die Richtlinie je Bundesgesetz, nicht die Ziffern.

## Befunde

* **Zuordnung (`umsetzungen`, `umsetzungen_anzahl`, `umsetzung_zuordnung_beispiele`):** Zehn Bundesgesetze nennen insgesamt dreizehn Richtlinien (zwölf verschiedene; (EU) 2017/541 wird zweimal genannt). Art. 12 (BGBl. I Nr. 148/2020) ist eine Notifikation (`notifikation148_2020`).
* **Abgleich mit § 327 (`abgleich_327`, `ohne_paragraph_327`):** Zehn der zwölf Richtlinien aus § 327 stehen in einem der zehn Umsetzungshinweise; (EU) 2024/1712 (Z 11) und (EU) 2024/1226 (Z 12, seit BGBl. I Nr. 109/2026, für dieses Gesetz ist im StGB kein Umsetzungshinweis gelesen) stehen in keinem. Zwei Richtlinien der Umsetzungshinweise stehen nicht in § 327: 2008/99/EG (BGBl. I Nr. 103/2011) und (EU) 2024/1385 (BGBl. I Nr. 45/2025).
* **Keine Aussage für Unbekanntes (`richtlinie_unbekannt`):** Für ein nicht genanntes Bundesgesetz sagt das Modell nichts (`none`), nicht „keine Richtlinie“.

**Annahmen:** (1) Die Hinweise haben keinen Inhalt für Rechtssubjekte; das Modell führt nur, welche Richtlinie je Bundesgesetz genannt ist. (2) Die Richtlinie ohne Nummer in Art. 13 Abs. 3 ist 2013/40/EU (siehe Wortlautfragen). (3) Eine Richtlinie ist durch Jahr und laufende Nummer bestimmt; die Rechtsform („EU“, „EG“) bleibt außer Betracht.

## Nicht modelliert

* Die Hinweise nennen Teile der Novellen („Artikel 1 Z 2 bis 10“, „Z 4 und 8“, „§ 165 Abs. 1 und § 278c Abs. 1 Z 2“), die diese Richtlinien umsetzen; welche Bestimmung des StGB das ist, steht in den Novellen, nicht im Modell.
* Die Fundstellen im Amtsblatt, die Titel und der Inhalt der Richtlinien, die Frage der richtigen Umsetzung und das Notifikationsverfahren nach der Richtlinie (EU) 2015/1535 (Art. 12 sagt nur, dass notifiziert wurde).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 11 Anmerkungsartikel des StGB mit Umsetzungs- und Notifikationshinweisen zu Richtlinien (Dokumentnummer und BGBl. geprüft) | `umsetzungen_anzahl`, `umsetzung_zuordnung_beispiele`, `ohne_paragraph_327`

namespace AustrianLawLean.StGB.AnmerkungsartikelUmsetzung

open AustrianLawLean.StGB.Schlussbestimmungen

/-- Die Kundmachung eines Bundesgesetzes im BGBl. I (Nummer und Jahr). -/
structure Kundmachung where
  /-- Nummer, zum Beispiel 116 für BGBl. I Nr. 116/2013. -/
  nummer : Nat
  /-- Jahr. -/
  jahr : Nat
  deriving DecidableEq, Repr

/-- Je Bundesgesetz die Richtlinien, deren Umsetzung der Anmerkungsartikel nennt (Art. 3, 4, 5, 6 und 13 der Dokumente dieses Moduls; ohne die Notifikation).
    @key art13/abs1, art13/abs2, art13/abs3, art3@NOR40132536/t1, art3@NOR40152333/abs1, art3@NOR40152333/abs2, art3@NOR40194056/t1, art3@NOR40239805/t1, art3@NOR40252087/t1, art3@NOR40270782/t1, art4@NOR40208387/t1, art5@NOR40219971/t1, art6@NOR40235986/t1 -/
def umsetzungen : List (Kundmachung × List Richtlinie) :=
  [(⟨103, 2011⟩, [⟨2008, 99⟩]),
   (⟨116, 2013⟩, [⟨2011, 93⟩, ⟨2011, 36⟩]),
   (⟨112, 2015⟩, [⟨2014, 42⟩, ⟨2014, 62⟩, ⟨2013, 40⟩]),
   (⟨117, 2017⟩, [⟨2015, 849⟩]),
   (⟨70, 2018⟩, [⟨2017, 541⟩]),
   (⟨111, 2019⟩, [⟨2017, 1371⟩]),
   (⟨159, 2021⟩, [⟨2018, 1673⟩]),
   (⟨201, 2021⟩, [⟨2019, 713⟩]),
   (⟨40, 2023⟩, [⟨2017, 541⟩]),
   (⟨45, 2025⟩, [⟨2024, 1385⟩])]

/-- **Befund (Zuordnung):** Der Wortlaut der Zuordnung, Bundesgesetz für Bundesgesetz. -/
theorem umsetzungen_wortlaut :
    umsetzungen = [(⟨103, 2011⟩, [⟨2008, 99⟩]), (⟨116, 2013⟩, [⟨2011, 93⟩, ⟨2011, 36⟩]),
      (⟨112, 2015⟩, [⟨2014, 42⟩, ⟨2014, 62⟩, ⟨2013, 40⟩]), (⟨117, 2017⟩, [⟨2015, 849⟩]), (⟨70, 2018⟩, [⟨2017, 541⟩]),
      (⟨111, 2019⟩, [⟨2017, 1371⟩]), (⟨159, 2021⟩, [⟨2018, 1673⟩]), (⟨201, 2021⟩, [⟨2019, 713⟩]),
      (⟨40, 2023⟩, [⟨2017, 541⟩]), (⟨45, 2025⟩, [⟨2024, 1385⟩])] := by
  decide

/-- Die Richtlinien, die der Anmerkungsartikel des Bundesgesetzes nennt; für ein nicht genanntes Bundesgesetz sagt das Modell nichts (`none`). -/
def richtlinienVon (k : Kundmachung) : Option (List Richtlinie) :=
  (umsetzungen.find? (fun p => p.1 == k)).map (·.2)

/-- **Befund (Zuordnung):** Zehn Bundesgesetze, dreizehn Nennungen. -/
theorem umsetzungen_anzahl :
    umsetzungen.length = 10 ∧ (umsetzungen.map (fun p => p.2.length)).foldl (· + ·) 0 = 13 := by
  decide

/-- **Befund (Zuordnung):** Die Novelle 2013 nennt zwei Richtlinien (Kinder- und Menschenhandel), die Novelle 2015 drei, 2011 genau eine (Umweltstrafrecht), 2025 die Richtlinie 2024/1385. -/
theorem umsetzung_zuordnung_beispiele :
    richtlinienVon ⟨116, 2013⟩ = some [⟨2011, 93⟩, ⟨2011, 36⟩] ∧
    richtlinienVon ⟨112, 2015⟩ = some [⟨2014, 42⟩, ⟨2014, 62⟩, ⟨2013, 40⟩] ∧
    richtlinienVon ⟨103, 2011⟩ = some [⟨2008, 99⟩] ∧ richtlinienVon ⟨45, 2025⟩ = some [⟨2024, 1385⟩] ∧
    richtlinienVon ⟨70, 2018⟩ = richtlinienVon ⟨40, 2023⟩ := by
  decide

/-- **Befund (unbekanntes Bundesgesetz):** Für ein Bundesgesetz ohne Umsetzungshinweis (hier BGBl. I Nr. 92/2026) sagt das Modell nichts. -/
theorem richtlinie_unbekannt : richtlinienVon ⟨92, 2026⟩ = none := by decide

/-- Die Notifikation in Art. 12 (BGBl. I Nr. 148/2020): Richtlinie (EU) 2015/1535, Notifizierungsnummern 2020/547/A und 2020/548/A.
    @key art12@NOR40229318/t1 -/
def notifikation148_2020 : Richtlinie × List (Nat × Nat) := (⟨2015, 1535⟩, [(2020, 547), (2020, 548)])

/-- **Befund (Notifikation):** Zwei Notifizierungsnummern aus 2020. -/
theorem notifikation_beispiel :
    notifikation148_2020.1 = ⟨2015, 1535⟩ ∧ notifikation148_2020.2 = [(2020, 547), (2020, 548)] := by
  decide

/-- Wird die Richtlinie in einem der Anmerkungsartikel dieses Moduls genannt? -/
def inAnmerkungsartikeln (r : Richtlinie) : Bool := umsetzungen.any (fun p => p.2.contains r)

/-- **Befund (Abgleich mit § 327):** Von den zwölf Richtlinien in § 327 steht jede außer (EU) 2024/1712 und (EU) 2024/1226 in einem Umsetzungshinweis. -/
theorem abgleich_327 :
    (richtlinien327.filter inAnmerkungsartikeln).length = 10 ∧
    (richtlinien327.filter (fun r => !inAnmerkungsartikeln r)) = [⟨2024, 1712⟩, ⟨2024, 1226⟩] := by
  decide

/-- **Befund (Abgleich mit § 327):** 2008/99/EG und (EU) 2024/1385 stehen in Umsetzungshinweisen, nicht in § 327. -/
theorem ohne_paragraph_327 :
    inAnmerkungsartikeln ⟨2008, 99⟩ = true ∧ inParagraph327 ⟨2008, 99⟩ = false ∧
    inAnmerkungsartikeln ⟨2024, 1385⟩ = true ∧ inParagraph327 ⟨2024, 1385⟩ = false := by
  decide

end AustrianLawLean.StGB.AnmerkungsartikelUmsetzung
