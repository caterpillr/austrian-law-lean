import AustrianLawLean.BgldKAG.Kostenbeitrag
import AustrianLawLean.NOeKAG.Kostenbeitrag
import AustrianLawLean.WrKAG.Kostenbeitrag

/-!
# Fragen: Kostenbeitrag im Spital im Burgenland, in Niederösterreich und in Wien

Alle Fragen betreffen eine erwachsene Person in der allgemeinen Gebührenklasse eines öffentlichen Spitals, für deren Behandlung die
Kasse oder der Gesundheitsfonds aufkommt. Gemeint ist nur der Kostenbeitrag, nicht die weiteren kleinen Beiträge je Tag. Die
Antworten gelten im Modell, Einzelheiten stehen in den Modulen `BgldKAG/`, `NOeKAG/` und `WrKAG/`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 5 Fragen zum Kostenbeitrag im Spital im Burgenland, in Niederösterreich und in Wien | `frage_bgld_zehn_tage_2027`, `frage_wien_ermaessigt`

namespace AustrianLawLean.Fragen.SpitalBeitragOst

/-! ## Burgenland -/

open BgldKAG.Kostenbeitrag in
/-- **Frage:** Ich liege 2027 im Burgenland zehn Tage im Spital. Was zahle ich als Kostenbeitrag? **Antwort:** 110 Euro, das sind 11 Euro je Tag, auch für den Aufnahme- und den Entlassungstag (§ 57 Bgld. KAG 2000). Höchstens 28 Tage im Jahr sind zu zahlen. Nichts zahlen Sie unter 18, bei Mutterschaft und Geburt, bei Organspende, mit Befreiung von der Rezeptgebühr oder Selbstbehalt Ihrer Versicherung, bei besonderer sozialer Schutzbedürftigkeit oder wenn Sie oder Dritte die Spitalsgebühr selbst bezahlen. -/
theorem frage_bgld_zehn_tage_2027 :
    betrag 2027 musterPflicht musterAusnahmen false 10 0 = .cent 11000 ∧
    betrag 2027 musterPflicht { musterAusnahmen with rezeptgebuehrBefreit := true } false 10 0 = .cent 0 ∧
    betrag 2027 musterPflicht musterAusnahmen false 40 0 = .cent 30800 := by decide

open BgldKAG.Kostenbeitrag in
/-- **Frage:** Für mich wird im Burgenland schon ein Kostenbeitrag nach einem anderen Bundesgesetz bezahlt. Muss ich auch den Spitalsbeitrag zahlen? **Antwort:** Das ist offen. Das Grundsatzgesetz des Bundes nimmt Sie aus, das Gesetz des Burgenlands nennt diese Gruppe nicht (§ 57 Abs 2 Bgld. KAG 2000, § 27a KAKuG). Legen Sie dem Spital den Nachweis über den anderen Beitrag vor. -/
theorem frage_bgld_anderer_beitrag :
    betrag 2027 musterPflicht { musterAusnahmen with bundesrecht := true } false 3 0 = .offen := by decide

/-! ## Wien -/

open WrKAG.Kostenbeitrag in
/-- **Frage:** Ich verdiene wenig. Was zahle ich 2027 in Wien bei zehn Tagen im Spital? **Antwort:** 102,50 Euro, wenn Ihr Nettoeinkommen im Monat 853,06 Euro nicht übersteigt, sonst 138,90 Euro (§ 46a Abs 2a Wr. KAG, LGBl. für Wien Nr. 52/2026). Als Paar gilt das gemeinsame Einkommen bis 1 200 Euro, je Angehörigem mit Familienbeihilfe 127 Euro mehr; Familienbeihilfe, Kinderabsetzbetrag und Pflegegeld zählen nicht mit. Das gilt, wenn Sie nicht befreit sind und in diesem Jahr noch keine Beitragstage hatten (höchstens 28). -/
theorem frage_wien_ermaessigt :
    betrag 2027 musterPflicht keineAusnahme geringesEinkommen false 10 0 = .cent 10250 ∧
    betrag 2027 musterPflicht keineAusnahme hohesEinkommen false 10 0 = .cent 13890 ∧
    betrag 2027 musterPflicht keineAusnahme ⟨true, 120000, 0⟩ false 10 0 = .cent 10250 ∧
    betrag 2027 musterPflicht keineAusnahme ⟨false, 98006, 1⟩ false 10 0 = .cent 10250 := by decide

open WrKAG.Kostenbeitrag in
/-- **Frage:** Ich war in Wien zur Geburt im Spital und bekomme trotzdem eine Rechnung über den Kostenbeitrag. Ist das richtig? **Antwort:** Ja, solange die Befreiung weder von Ihnen nachgewiesen noch von Ihrer Kasse bekanntgegeben ist (§ 46a Abs 3 Wr. KAG). Legen Sie den Nachweis vor, dann entfällt der Beitrag (§ 46a Abs 2 Wr. KAG). -/
theorem frage_wien_geburt_ohne_nachweis :
    betrag 2027 musterPflicht { keineAusnahme with mutterschaft := true } hohesEinkommen false 3 0 = .cent 4167 ∧
    betrag 2027 musterPflicht { keineAusnahme with mutterschaft := true, nachgewiesenOderBekanntgegeben := true }
      hohesEinkommen false 3 0 = .cent 0 := by decide

/-! ## Niederösterreich -/

open NOeKAG.Kostenbeitrag in
/-- **Frage:** Ich halte in Niederösterreich die Rechnung über den Kostenbeitrag für falsch. Was mache ich? **Antwort:** Beantragen Sie binnen zwei Wochen nach Zustellung der Rechnung bei der Bezirksverwaltungsbehörde eine Entscheidung (§§ 45a und 47 NÖ KAG). Gegen deren Bescheid können Sie Beschwerde an das Landesverwaltungsgericht erheben. Wer nicht bestreitet, riskiert, dass die Forderung vollstreckt wird (§ 48 NÖ KAG). Fällt das Ende auf ein Wochenende oder einen Feiertag, haben Sie bis zum nächsten Werktag Zeit. -/
theorem frage_noe_rechnung_bestreiten :
    antragRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = true ∧ antragRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = false ∧
    antragRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 1, 25⟩ = true := by decide +kernel

end AustrianLawLean.Fragen.SpitalBeitragOst
