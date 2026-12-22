import AustrianLawLean.EStG.ErstattungGesamt

/-!
# Fragen: Erstattung bei negativer Steuer (§ 33 Abs 8 EStG 1988)

Beispielfragen an das Modul `EStG.ErstattungGesamt`. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ErstattungGesamt

open EStG.Absetzbetraege

/-- **Frage:** Meine Einkommensteuer nach Abs 1 und 2 ergibt minus 1 000 Euro. Veranlagung 2026: Ich habe Anspruch auf den Alleinverdienerabsetzbetrag (612 Euro) und die SV-Rückerstattung
(55 % von 2 400 Euro, Deckel 1 300 Euro). Bekomme ich 1 612 Euro erstattet?
**Antwort:** Offen. § 33 Abs 8 Z 5 EStG begrenzt „die Erstattung“ mit der Einkommensteuer unter null; ob das jede Erstattung für sich oder alle zusammen meint, sagt der Wortlaut nicht
(Rechtsprechung dazu ist nicht gesucht; die LStR 2002 behandeln das Zusammentreffen in den Rz 811 bis 811g nicht). Im Modell ergeben die Einzelbegrenzungen 1 612 Euro, die Gesamtbegrenzung 1 000 Euro; mehr als 1 612 Euro ergibt keine der beiden Lesarten. Annahmen: die 1 000 Euro negativer Steuer sind die Steuer nach Abs 1 und 2 (Absetzbeträge schon abgezogen); kein Kindermehrbetrag; die Voraussetzungen des Zuschlags, mit dem der Höchstbetrag 1 300 Euro ist, sind erfüllt. -/
theorem frage_avab_und_sv_zusammen :
    erstattungEinzeln (-100000) 61200 55 240000 130000 = 161200 ∧
    erstattungGesamt (-100000) 61200 55 240000 130000 = 100000 := by
  decide

/-- **Frage:** Kann die Summe der beiden Erstattungen mehr als das Doppelte meiner negativen Steuer betragen?
**Antwort:** Nein, im Modell nie, für jede negative Steuer und alle Beträge, auch nicht bei der großzügigeren Lesart (Einzelbegrenzung jeder Erstattung). Annahme: AVAB und eine SV-Rückerstattung, ohne Kindermehrbetrag. -/
theorem frage_doppelt (s : Int) (a p sv d : Nat) :
    (erstattungEinzeln s a p sv d : Int) ≤ 2 * max 0 (-s) :=
  erstattungEinzeln_le_doppelt s a p sv d

end AustrianLawLean.Fragen.ErstattungGesamt
