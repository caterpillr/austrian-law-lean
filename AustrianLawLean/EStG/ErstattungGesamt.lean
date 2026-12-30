import AustrianLawLean.EStG.AbsetzbetraegeAllaussagen

/-!
# § 33 Abs 8 Z 5 EStG 1988: Gesamtdeckel der Erstattung bei negativer Steuer

Dieses Modul ändert keine Definition von `EStG.Absetzbetraege`. Es beweist, was die dortige Einzelbegrenzung
(`avab_erstattung_schranken`, `svRueckerstattung_schranken`) **nicht** sichert, und stellt die Gesamtbegrenzung als zweite Lesart daneben.

Fassung: § 33 EStG 1988, geltend ab 30. Juli 2026 (`NOR40279893`, abgerufen im RIS am 22. Dezember 2026; seit 29. Dezember 2026 `NOR40282717`). Wortlaut:

* Abs 8 Z 1: „Ergibt sich nach Abs. 1 und 2 eine Einkommensteuer unter null, ist insoweit der Alleinverdienerabsetzbetrag oder der Alleinerzieherabsetzbetrag zu erstatten.“
* Abs 8 Z 2 (bei Anspruch auf den Verkehrsabsetzbetrag) und Z 3 (bei Anspruch auf den Pensionistenabsetzbetrag): bei Einkommensteuer unter null SV-Rückerstattung (55 % bzw. 80 % der Werbungskosten, mit Höchstbetrag); beide Fälle schließen einander aus (Abs 5 gegen Abs 6), also höchstens ein AVAB plus eine SV-Rückerstattung. Das Modell führt dafür keine eigene Eingabe, der Prozentsatz und der Deckel sind Parameter.
* Abs 8 Z 5: „Die Erstattung erfolgt im Wege der Veranlagung gemäß § 41 und ist mit der nach Abs. 1 und 2 berechneten Einkommensteuer unter null begrenzt.“

## Lesarten

Z 5 spricht von „der Erstattung“ in der Einzahl. Ob damit **jede** Erstattung für sich (Lesart A, `erstattungEinzeln`: AVAB-Erstattung und SV-Rückerstattung je bis zur
negativen Steuer, wie `EStG.Absetzbetraege` sie rechnet) oder **alle Erstattungen zusammen** (Lesart B, `erstattungGesamt`) gemeint sind, sagt der Wortlaut nicht;
die abgefragte Rechtsprechung behandelt das Zusammentreffen nicht (siehe unten), und die Richtlinie entscheidet es ebenso wenig. Auslegungsargument, kein Beleg: Z 1 begrenzt den AVAB schon durch „insoweit“, Z 5 wäre für ihn überflüssig, wenn es nur die Einzelbegrenzung meinte; für Z 2 und Z 3 steht die Begrenzung nur in Z 5. Das Modell entscheidet nicht, sondern zeigt den Unterschied
(`einzeln_gegen_gesamt`); für Lesart B beweist es die Schranken, für Lesart A die Obergrenze `erstattungEinzeln_le_doppelt` (die Einzelschranken kommen aus `avab_erstattung_schranken` und `svRueckerstattung_schranken`). Eine dritte Frage: ob der Kindermehrbetrag (Abs 7: „als Kindermehrbetrag zu erstatten“) in „die Erstattung“ der Z 5 einzurechnen ist, sagt der Wortlaut nicht; das Modell rechnet ihn nicht ein (Lesart, offen), alle Sätze gelten ohne Kindermehrbetrag. Bei Lesart B ist die Reihenfolge der Zuteilung (zuerst AVAB, dann SV) ebenfalls Annahme: Der Gesamtbetrag
hängt davon nicht ab, nur seine Verteilung.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** LStR 2002 Abschnitt 11.12 (BMF-Findok, Fassung 26 ab 18. 12. 2025, GZ 2025-0.951.634; abgerufen am 22. 12. 2026; Register-Ids `bmf-findok/lstr-2002/rz-811a` und `bmf-findok/lstr-2002/rz-811e`; Quelle: Bundesministerium für Finanzen, Findok) wiederholt die Begrenzung an zwei Stellen, ohne das Zusammentreffen von AVAB und SV-Rückerstattung zu behandeln:

* LStR 2002 Rz 811a (nur zur SV-Rückerstattung): „Die Erstattung ist mit dem errechneten Betrag unter null begrenzt.“ Das klingt nach Lesart A.
* LStR 2002 Rz 811e (nach einem Satz über SV-Rückerstattung und AVAB/AEAB zugleich): „Die Erstattung erfolgt im Wege der Veranlagung und ist mit dem nach § 33 Abs. 1 und 2 EStG 1988 berechneten Betrag unter null begrenzt.“ Das lässt auch Lesart B zu.

Ein Rechenbeispiel mit beiden Erstattungen steht in den Rz 811 bis 811g nicht.

## Rechtsprechung

Abfrage der Rechtssätze zur Norm ‚EStG 1988 §33 Abs8‘ im RIS am 22. Dezember 2026: VwGH 5 Treffer (Ro 2021/15/0009, 2010/15/0155 zweimal, 99/14/0280, 99/14/0124), VfGH 1 (G 261/2017), LVwG 2 (zur Sozialhilfe), Justiz und BVwG 0. Keiner der gelesenen Rechtssätze sagt, wie Z 5 das Zusammentreffen von Absetzbetrag und SV-Rückerstattung begrenzt. Das Bundesfinanzgericht ist nicht abgefragt.

## Befunde

* **Einzelbegrenzung reicht für den Gesamtdeckel nicht (`einzeln_gegen_gesamt`):** Veranlagung 2026: Bei 1 000 Euro negativer Steuer, 612 Euro AVAB, 2 400 Euro SV-Beiträgen (55 % ergeben 1 320 Euro) und 1 300 Euro Deckel erstattet Lesart A 612 Euro AVAB plus 1 000 Euro SV (begrenzt durch die negative Steuer), zusammen 1 612 Euro, Lesart B 1 000 Euro.
* **Obergrenze der Einzelsumme (`erstattungEinzeln_le_doppelt`):** Die Summe der einzeln begrenzten Erstattungen ist höchstens das Doppelte der negativen Steuer; das Doppelte wird im Beispiel mit 500 Euro negativer Steuer erreicht (erstes `example` nach `einzeln_gegen_gesamt`: 500 plus 500 Euro); ein Satz über alle solchen Eingaben ist nicht bewiesen.
* **Wann beide Lesarten gleich sind (`erstattungGesamt_eq_einzeln_gdw`):** genau dann, wenn die Einzelsumme die negative Steuer nicht übersteigt; im Beispiel des Ausgangsmoduls
  (`beispiel_negativsteuer_2026`, negative Steuer 1 912 Euro, Erstattungen 612 und 1 300 Euro) ist das der Fall, mit Gleichheit an der Grenze.
* **Gesamtdeckel (`erstattungGesamt_le`):** In Lesart B übersteigt die Erstattung nie die negative Steuer, bei Steuer ab null ist sie null, und sie sinkt mit größerer
  negativer Steuer nie (`erstattungGesamt_mono`).

## Nicht modelliert

Verteilung des Gesamtbetrags auf AVAB und SV-Rückerstattung bei Lesart B; Kürzung der Pensionisten-Rückerstattung um steuerfreie Zulagen (Abs 8 Z 3 Satz 2); Einrechnung des Kindermehrbetrags (Abs 7) in den Gesamtdeckel (offene Lesart, siehe oben); Abs 8 Z 4: „Auf Grund zwischenstaatlicher oder anderer völkerrechtlicher Vereinbarungen steuerfreie Einkünfte sind für Zwecke der Berechnung der Einkommensteuer gemäß Z 1 bis 3 wie steuerpflichtige Einkünfte zu behandeln.“ (dazu VwGH Ro 2021/15/0009; das Modell nimmt die negative Steuer als Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33 Abs 8 Z 1, 2, 3, 5 EStG (Gesamtdeckel der Erstattung) | `einzeln_gegen_gesamt`, `erstattungGesamt_le`, `erstattungGesamt_eq_einzeln_gdw`

namespace AustrianLawLean.EStG.Absetzbetraege

/-- Lesart A von Abs 8 Z 5: Summe der einzeln begrenzten Erstattungen (AVAB nach Z 1, SV-Rückerstattung nach Z 2 oder 3), so wie das Ausgangsmodul sie rechnet. -/
def erstattungEinzeln (steuerCent : Int) (avabCent prozent svBeitraegeCent deckelCent : Nat) : Nat :=
  avabErstattungCent steuerCent avabCent + svRueckerstattungCent steuerCent prozent svBeitraegeCent deckelCent

/-- Lesart B von Abs 8 Z 5 („Die Erstattung … ist mit der … Einkommensteuer unter null begrenzt“, alle Erstattungen zusammen): die Einzelsumme, höchstens die negative Steuer. -/
def erstattungGesamt (steuerCent : Int) (avabCent prozent svBeitraegeCent deckelCent : Nat) : Nat :=
  if steuerCent < 0 then
    min (erstattungEinzeln steuerCent avabCent prozent svBeitraegeCent deckelCent) (-steuerCent).toNat
  else 0

/-- **Satz (Lesart B, Schranken, für alle Eingaben):** Die Gesamterstattung übersteigt weder die negative Steuer noch die Einzelsumme und ist bei Steuer ab null gleich null. -/
theorem erstattungGesamt_le (steuerCent : Int) (a p sv d : Nat) :
    (erstattungGesamt steuerCent a p sv d : Int) ≤ max 0 (-steuerCent) ∧
    erstattungGesamt steuerCent a p sv d ≤ erstattungEinzeln steuerCent a p sv d ∧
    (0 ≤ steuerCent → erstattungGesamt steuerCent a p sv d = 0) := by
  unfold erstattungGesamt
  refine ⟨?_, ?_, ?_⟩
  · split <;> omega
  · split <;> omega
  · intro h
    have : ¬ steuerCent < 0 := by omega
    simp [this]

/-- **Satz (Einzelsumme höchstens doppelt so groß wie die negative Steuer, für alle Eingaben):** Lesart A kann den Gesamtdeckel höchstens um die negative Steuer selbst überschreiten. -/
theorem erstattungEinzeln_le_doppelt (steuerCent : Int) (a p sv d : Nat) :
    (erstattungEinzeln steuerCent a p sv d : Int) ≤ 2 * max 0 (-steuerCent) := by
  have h1 := (avab_erstattung_schranken steuerCent a).2
  have h2 := (svRueckerstattung_schranken steuerCent p sv d).2.1
  unfold erstattungEinzeln
  omega

/-- **Satz (wann die Lesarten übereinstimmen, für alle Eingaben):** Die Gesamterstattung ist genau dann gleich der Einzelsumme, wenn diese die negative Steuer nicht übersteigt. -/
theorem erstattungGesamt_eq_einzeln_gdw (steuerCent : Int) (a p sv d : Nat) :
    erstattungGesamt steuerCent a p sv d = erstattungEinzeln steuerCent a p sv d ↔
      (erstattungEinzeln steuerCent a p sv d : Int) ≤ max 0 (-steuerCent) := by
  have h1 := (avab_erstattung_schranken steuerCent a).2
  have h2 := (svRueckerstattung_schranken steuerCent p sv d)
  have h3 := h2.2.1
  have h4 := h2.2.2
  unfold erstattungGesamt erstattungEinzeln at *
  unfold avabErstattungCent at *
  split
  · omega
  · rename_i hn
    have hs : svRueckerstattungCent steuerCent p sv d = 0 := h4 (by omega)
    simp [hn] at *
    omega

/-- **Satz (Monotonie, für alle Eingaben):** Bei gleichen Beträgen erstattet Lesart B bei größerer negativer Steuer nie weniger. -/
theorem erstattungGesamt_mono (s s' : Int) (a p sv d : Nat) (h : s' ≤ s) :
    erstattungGesamt s a p sv d ≤ erstattungGesamt s' a p sv d := by
  by_cases hn : s < 0
  · unfold erstattungGesamt erstattungEinzeln avabErstattungCent svRueckerstattungCent
    have hn' : s' < 0 := by omega
    simp only [hn, hn', ite_true]
    omega
  · have : erstattungGesamt s a p sv d = 0 := (erstattungGesamt_le s a p sv d).2.2 (by omega)
    omega

/-- **Satz und Gegenbeispiel (Einzelbegrenzung gegen Gesamtdeckel):** Bei 1 000 Euro negativer Steuer, 612 Euro AVAB, 55 % von 2 400 Euro SV-Beiträgen und 1 300 Euro Deckel
erstattet Lesart A 1 612 Euro, Lesart B 1 000 Euro; die Lesarten gehen also auseinander. -/
theorem einzeln_gegen_gesamt :
    erstattungEinzeln (-100000) 61200 55 240000 130000 = 161200 ∧
    erstattungGesamt (-100000) 61200 55 240000 130000 = 100000 ∧
    erstattungEinzeln (-100000) 61200 55 240000 130000 ≠
      erstattungGesamt (-100000) 61200 55 240000 130000 := by
  decide

/-- Beispiel zu `erstattungGesamt_eq_einzeln_gdw`, beide Seiten der Grenze: Bei 1 912 Euro negativer Steuer (Beispiel des Ausgangsmoduls) sind 612 plus 1 300 Euro genau die negative
Steuer, beide Lesarten erstatten 1 912 Euro; bei einem Cent weniger negativer Steuer erstattet Lesart A weiter 1 912 Euro, Lesart B einen Cent weniger. -/
example :
    erstattungEinzeln (-191200) 61200 55 240000 130000 = 191200 ∧
    erstattungGesamt (-191200) 61200 55 240000 130000 = 191200 ∧
    erstattungEinzeln (-191199) 61200 55 240000 130000 = 191200 ∧
    erstattungGesamt (-191199) 61200 55 240000 130000 = 191199 := by
  decide

/-- Beispiel zu `erstattungEinzeln_le_doppelt` (Schärfe): AVAB und SV-Betrag je größer als die negative Steuer ergeben bei Lesart A genau das Doppelte; ohne negative Steuer ist alles null. -/
example :
    erstattungEinzeln (-50000) 61200 55 240000 130000 = 100000 ∧
    erstattungGesamt (-50000) 61200 55 240000 130000 = 50000 ∧
    erstattungEinzeln 0 61200 55 240000 130000 = 0 ∧
    erstattungGesamt 0 61200 55 240000 130000 = 0 := by
  decide

/-- Beispiel zu `erstattungGesamt_mono`: Bei 500 Euro negativer Steuer 500 Euro, bei 1 000 Euro 1 000 Euro (Beträge wie oben). -/
example :
    erstattungGesamt (-50000) 61200 55 240000 130000 ≤ erstattungGesamt (-100000) 61200 55 240000 130000 :=
  erstattungGesamt_mono (-50000) (-100000) _ _ _ _ (by decide)

end AustrianLawLean.EStG.Absetzbetraege
