import AustrianLawLean.UGB.AnteilmaessigeKonsolidierungAssoziierteAllaussagen

/-!
# Fragen: Unterschiedsbetrag bei assoziierten Unternehmen (§ 264 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 264 (`NOR40167697`).

Beispielfragen zu `UGB/AnteilmaessigeKonsolidierungAssoziierteAllaussagen.lean`. Die Antworten gelten im Modell des Ausgangsmoduls (Zuordnung der Reihe nach, höchstens bis zum Mehrwert, nur bei
gleichem Vorzeichen; Lesarten, die der Text nicht festlegt). Beträge in Cent. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: UGB §§ 262 bis 264: drei Fragen (Reihenfolge der Zuordnung, nichts übrig, Anteil in ganzen Cent) | `frage_reihenfolge_zuordnung`, `frage_nichts_uebrig`, `frage_anteil_ganze_cent`

namespace AustrianLawLean.Fragen.AssoziierteAllaussagen

open AustrianLawLean.UGB.AnteilmaessigeKonsolidierungAssoziierte

/-- **Frage:** Beim Erwerb einer Beteiligung an einem assoziierten Unternehmen beträgt der Unterschiedsbetrag 1 000 Euro; die Wertansätze haben Mehrwerte von 300, −200 und 500 Euro. Ändert sich der
    verbleibende Unterschiedsbetrag, wenn ich die Posten in anderer Reihenfolge zuordne?
    **Antwort:** Offen im Gesetz, nein im Modell. § 264 Abs 2 Satz 1 sagt zur Reihenfolge nichts; das Modell ordnet der Reihe nach, höchstens bis zum Mehrwert und nur bei gleichem Vorzeichen
    (Lesart: Der Text spricht von ‚höher oder niedriger‘. Gegenlesart: Auch der niedrigere Zeitwert wird zugeordnet, dann verblieben 1 000 − 600 = 400 Euro; letztes Glied unten). Dann verbleibt bei positivem
    Unterschiedsbetrag der Betrag abzüglich der Summe der positiven Mehrwerte (hier 1 000 − 800 = 200 Euro), für jede Umordnung gleich; der negative Mehrwert ordnet nichts zu. Verschieden kann nur die Verteilung auf
    die einzelnen Posten sein. -/
theorem frage_reihenfolge_zuordnung :
    restNachZuordnung 100000 [30000, -20000, 50000] = 20000 ∧
    restNachZuordnung 100000 [50000, 30000, -20000] = 20000 ∧
    restNachZuordnung 100000 [-20000, 50000, 30000] = 20000 ∧
    (∀ ns : List Int, [30000, -20000, 50000].Perm ns → restNachZuordnung 100000 ns = 20000) ∧
    100000 - ([30000, -20000, 50000] : List Int).sum = 40000 := by
  refine ⟨by decide, by decide, by decide, fun ns h => ?_, by decide⟩
  rw [← rest_perm_pos 100000 _ ns (by decide) h]; decide

/-- **Frage:** Der Unterschiedsbetrag beträgt 1 000 Euro, die Wertansätze haben Mehrwerte von 600 und 400 Euro. Bleibt ein Geschäfts(Firmen)wert übrig, der nach § 261 zu behandeln wäre?
    **Antwort:** Nein, im Modell: Die positiven Mehrwerte erreichen zusammen genau den Unterschiedsbetrag, der Rest ist null (`.keiner`). Schon bei 999,99 Euro Mehrwerten bliebe ein Cent übrig
    (Geschäftswert). Im Modell bleibt allgemein bei positivem Unterschiedsbetrag genau dann nichts übrig, wenn die positiven Mehrwerte zusammen den Betrag erreichen. -/
theorem frage_nichts_uebrig :
    restart 100000 [60000, 40000] = .keiner ∧ restart 100000 [60000, 39999] = .geschaeftswert ∧
    (∀ (u : Int) (ms : List Int), 0 < u → (restart u ms = .keiner ↔ u ≤ summePositive ms)) :=
  ⟨by decide, by decide, fun u ms hu => restart_keiner_gdw u ms hu⟩

/-- **Frage:** Das Mutterunternehmen hält 25 % am assoziierten Unternehmen; das Zwischenergebnis beträgt 1 Cent. Darf es nach § 264 Abs 5 Satz 4 genau den anteiligen Betrag weglassen?
    **Antwort:** Offen im Gesetz; im Modell gibt es keinen exakten Anteil in ganzen Cent: Der Text nennt keine Rundung, und das Modell rundet nicht; ein exakter Anteil in ganzen Cent existiert nur, wenn 1 000 das Produkt aus
    Zwischenergebnis und Promille teilt (hier 1 · 250 = 250: nicht teilbar). Bei 100 Cent wären es genau 25 Cent. Ob das Gesetz einen gerundeten Betrag meint, sagt es nicht. -/
theorem frage_anteil_ganze_cent :
    anteiligWeggelassenKorrekt 25 100 250 = true ∧
    (¬ ∃ b : Int, anteilsbetragKorrekt b 1 250 = true) := by
  refine ⟨by decide, fun h => ?_⟩
  have := (anteilsbetrag_existiert_gdw 1 250).1 h
  revert this; decide

end AustrianLawLean.Fragen.AssoziierteAllaussagen
