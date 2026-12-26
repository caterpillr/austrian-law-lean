import AustrianLawLean.AlVG.Arbeitslosengeld
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notstandshilfe: Voraussetzungen und Ausmaß (§§ 33, 36 AlVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitslosenversicherungsgesetz 1977
(Gesetzesnummer 10008407): § 33 (`NOR40099685`), § 36 (`NOR40210704`).

Zitate:
* **§ 33 Abs 1 bis 4 AlVG:** „(1) Arbeitslosen, die den Anspruch auf Arbeitslosengeld oder Übergangsgeld
  erschöpft haben, kann auf Antrag Notstandshilfe gewährt werden. (2) Notstandshilfe ist nur zu
  gewähren, wenn der (die) Arbeitslose der Vermittlung zur Verfügung steht (§ 7 Abs. 2 und 3) und sich
  in Notlage befindet. (3) Notlage liegt vor, wenn dem Arbeitslosen die Befriedigung der notwendigen
  Lebensbedürfnisse unmöglich ist. (4) Notstandshilfe kann nur gewährt werden, wenn sich der Arbeitslose
  innerhalb von fünf Jahren nach Erschöpfung des Anspruches auf Arbeitslosengeld oder Übergangsgeld um
  die Notstandshilfe bewirbt. Die vorstehende Frist verlängert sich darüber hinaus um Zeiträume gemäß
  § 15 und gemäß § 81 Abs. 10.“
* **§ 36 Abs 1 AlVG:** „Vorbehaltlich einer Minderung des Anspruches durch anzurechnendes Einkommen
  beträgt das Ausmaß der täglichen Notstandshilfe: 1. 95 vH des Grundbetrages zuzüglich 95 vH des
  Ergänzungsbetrages des jeweils gebührenden täglichen Arbeitslosengeldes, kaufmännisch gerundet auf
  einen Cent, wenn der tägliche Grundbetrag ein Dreißigstel des Richtsatzes gemäß § 293 Abs. 1 lit. a
  sublit. bb ASVG, kaufmännisch gerundet auf einen Cent, nicht übersteigt; 2. 92 vH des Grundbetrages
  des jeweils gebührenden täglichen Arbeitslosengeldes, kaufmännisch gerundet auf einen Cent, in den
  übrigen Fällen, wobei 95 vH eines Dreißigstels des Richtsatzes gemäß § 293 Abs. 1 lit. a sublit. bb
  ASVG, kaufmännisch gerundet auf einen Cent, nicht unterschritten werden dürfen; zuzüglich gebühren
  Familienzuschläge gemäß § 20 AlVG, soweit dadurch die Obergrenze gemäß § 21 Abs. 5 nicht überschritten
  wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "AlVG 1977 §33" --gericht Vwgh` (159 Treffer, die ersten zehn gesehen).
VwGH 27. 5. 2025, Ra 2024/08/0048 (ECLI:AT:VWGH:2025:RA2024080048.L04), wörtlich: »§ 33 Abs. 2 AlVG verlangt neben dem Vorliegen einer Notlage (§ 33 Abs. 3 AlVG), dass - nicht anders als beim Anspruch auf Arbeitslosengeld - Verfügbarkeit nach § 7 Abs. 2 und 3 AlVG gegeben ist.« und »Zu den materiellen
Voraussetzungen des Notstandshilfeanspruches zählt im Übrigen nach § 33 Abs. 1 AlVG auch die Erschöpfung
des Anspruches auf Arbeitslosengeld« (das Modell bildet beides ab). VwGH 18. 9. 2026, Ro 2025/08/0011
(ECLI:AT:VWGH:2026:RO2025080011.J02): Die Bemessung nach § 36 Abs. 1 knüpfe »an den vorangegangenen und
nunmehr erschöpften (§ 33 Abs. 1 AlVG) Bezug von Arbeitslosengeld« an; für eine fiktive Neuberechnung des
Grundbetrages fehle die gesetzliche Grundlage (das Modell nimmt Grundbetrag und Ergänzungsbetrag als
Eingabe aus dem früheren Arbeitslosengeld).

## Befunde

* **Notstandshilfe nie höher als das Arbeitslosengeld (`notstandshilfe_nie_hoeher`):** Ohne
  Familienzuschläge beträgt die Notstandshilfe nie mehr als Grundbetrag plus Ergänzungsbetrag des
  Arbeitslosengeldes.
* **Zwei Fälle (`notstandshilfe_beispiele`):** Liegt der Grundbetrag bis zum Dreißigstel des Richtsatzes
  (43,61 Euro), sind es 95 % von Grundbetrag und Ergänzungsbetrag; darüber 92 % des Grundbetrages, aber
  mindestens 95 % des Dreißigstels (41,43 Euro).
* **Voraussetzungen (`notstandshilfe_braucht_alles`):** Ohne erschöpften Anspruch, ohne Verfügbarkeit,
  ohne Notlage oder nach Fristablauf (fünf Jahre, verlängert um Zeiten nach § 15 und § 81 Abs 10) sind die
  Voraussetzungen nicht erfüllt.

**Annahmen:** (1) § 33 Abs 1 sagt „kann“; das Modell prüft nur die Voraussetzungen
(`voraussetzungenErfuellt`), ob und wie die Behörde Ermessen übt, ist nicht abgefragt. (2) Die fünf Jahre des § 33 Abs 4 rechnen in Kalendertagen; COVID-Sonderrecht ist nicht gerechnet. Verfügbarkeit
und Notlage sind Parameter (unbestimmte Begriffe). (3) Beträge in Cent, kaufmännische Rundung wie bei
`prozent`.

## Nicht modelliert

* Die Anrechnung von Einkommen (§ 36 Abs 2 bis 4, § 36a, Partnereinkommen), die Deckelung nach
  § 36 Abs 5 (Richtsatz oder Existenzminimum nach § 291a EO nach 20 bzw. 30 Wochen Arbeitslosengeld),
  Ruhen, Ausschluss und Ende der Notstandshilfe, Zuverdienst (§ 36 Abs 6 mit § 21a).
* Die Berechnung der Familienzuschläge (§ 20); Parameter wie beim Arbeitslosengeld.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 36 AlVG, VwGH Ra 2024/08/0048 | `notstandshilfe_nie_hoeher`, `notstandshilfe_beispiele`

namespace AustrianLawLean.AlVG.Notstandshilfe

open Arbeitslosengeld
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Voraussetzungen des § 33 AlVG: Anspruch auf Arbeitslosengeld oder Übergangsgeld erschöpft (Abs 1),
    Verfügbarkeit für die Vermittlung (Abs 2), Notlage (Abs 2 und 3), Bewerbung innerhalb von fünf
    Jahren nach der Erschöpfung, verlängert um `verlaengerungTage` Tage (Abs 4). Die Bewerbung ist eine Handlung; ein freier
    letzter Tag rückt nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb (`rechtzeitigAvgOderArt5`). -/
def voraussetzungenErfuellt (erschoepft verfuegbar notlage : Bool) (erschoepfungstag bewerbung : Datum)
    (verlaengerungTage : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (erschoepft && verfuegbar && notlage))
    (rechtzeitigAvgOderArt5 (Datum.plusTage (Datum.plusJahre erschoepfungstag 5) verlaengerungTage) bewerbung)

/-- Tägliche Notstandshilfe ohne Einkommensanrechnung in Cent (§ 36 Abs 1 AlVG). `grundbetrag` und
    `ergaenzung` sind die Bestandteile des gebührenden täglichen Arbeitslosengeldes, `richtsatz` der
    Richtsatz nach § 293 Abs 1 lit a sublit bb ASVG, `netto` das tägliche Nettoeinkommen (für die
    Obergrenze des Familienzuschlags, § 21 Abs 5) und `fz` der Familienzuschlag (`none`: kein
    Anspruch). Der Familienzuschlag gebührt nur, soweit die Obergrenze nicht überschritten wird. -/
def ausmass (richtsatz grundbetrag ergaenzung netto : Nat) (fz : Option Nat) : Nat :=
  let basis :=
    if grundbetrag ≤ mindestTag richtsatz then prozent 95 (grundbetrag + ergaenzung)
    else max (prozent 92 grundbetrag) (prozent 95 (mindestTag richtsatz))
  max basis (min (basis + fz.getD 0) (obergrenze fz.isSome netto))

/-- Befund: Ohne Familienzuschlag ist die Notstandshilfe nie höher als das Arbeitslosengeld
    (Grundbetrag plus Ergänzungsbetrag; im zweiten Fall des § 36 Abs 1 gibt es keinen Ergänzungsbetrag
    und der Grundbetrag liegt über dem Dreißigstel des Richtsatzes). -/
theorem notstandshilfe_nie_hoeher (richtsatz g e netto : Nat) (hz : g ≤ mindestTag richtsatz ∨ e = 0) :
    ausmass richtsatz g e netto none ≤ g + e := by
  have key : ∀ b x : Nat, max b (min b x) = b := by intro b x; omega
  have hm : mindestTag richtsatz = (richtsatz + 15) / 30 := rfl
  simp only [ausmass, Option.getD_none, Nat.add_zero, key, prozent]
  by_cases h : g ≤ mindestTag richtsatz
  · simp only [h, ite_true]; omega
  · simp only [h, ite_false]
    rcases hz with hz | hz
    · exact absurd hz h
    · omega

/-- Befund: Beispiele (Richtsatz 2026, Dreißigstel 43,61 Euro). Grundbetrag 30,00 Euro mit Ergänzungsbetrag
    13,61 Euro (Arbeitslosengeld 43,61 Euro): 95 % = 41,43 Euro. Grundbetrag 50,00 Euro: 92 % = 46,00 Euro.
    Grundbetrag 44,00 Euro: 92 % wären 40,48 Euro, es gilt die Untergrenze 95 % des Dreißigstels, 41,43
    Euro. -/
theorem notstandshilfe_beispiele :
    ausmass ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 3000 1361 6000 none = 4143 ∧
    ausmass ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 5000 0 9000 none = 4600 ∧
    ausmass ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 4400 0 8000 none = 4143 := by
  decide

/-- Befund: Mit Familienzuschlag (`fz = some ..`). Grundbetrag 50,00 Euro (92 % = 46,00 Euro), Netto
    90,00 Euro täglich: mit Familienzuschlag 0,97 Euro gebühren 46,97 Euro, mit 20,00 Euro 66,00 Euro; ein
    Familienzuschlag von 30,00 Euro wird durch die Obergrenze (hier 72,00 Euro) auf 72,00 Euro
    begrenzt. -/
theorem notstandshilfe_mit_familienzuschlag :
    ausmass ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 5000 0 9000 (some 97) = 4697 ∧
    ausmass ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 5000 0 9000 (some 2000) = 6600 ∧
    ausmass ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 5000 0 9000 (some 3000) = 7200 := by
  decide

/-- Befund: Ohne eine der Voraussetzungen oder nach Fristablauf gibt es keine Notstandshilfe. Erschöpfung am 10. 3. 2027:
    letzter Tag der Bewerbung ist der 10. 3. 2032; Erschöpfung am 13. 3. 2027: der 13. 3. 2032 ist ein Samstag, das Ende
    rückt auf Montag, 15. 3. 2032; eine Verlängerung um 30 Tage schiebt das Ende um 30 Tage. -/
theorem notstandshilfe_braucht_alles :
    voraussetzungenErfuellt true true true ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ 0 = .ja ∧
    voraussetzungenErfuellt false true true ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ 0 = .nein ∧
    voraussetzungenErfuellt true false true ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ 0 = .nein ∧
    voraussetzungenErfuellt true true false ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ 0 = .nein ∧
    voraussetzungenErfuellt true true true ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ 0 = .ja ∧
    voraussetzungenErfuellt true true true ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ 0 = .nein ∧
    voraussetzungenErfuellt true true true ⟨2027, 3, 13⟩ ⟨2032, 3, 15⟩ 0 = .ja ∧
    voraussetzungenErfuellt true true true ⟨2027, 3, 13⟩ ⟨2032, 3, 16⟩ 0 = .nein ∧
    voraussetzungenErfuellt true true true ⟨2027, 3, 10⟩ ⟨2032, 4, 9⟩ 30 = .ja ∧
    voraussetzungenErfuellt true true true ⟨2027, 3, 10⟩ ⟨2032, 4, 10⟩ 30 = .nein := by
  decide +kernel

end AustrianLawLean.AlVG.Notstandshilfe
