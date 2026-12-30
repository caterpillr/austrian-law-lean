import AustrianLawLean.GenSpaltG.Spaltung
import AustrianLawLean.GenInsG.Beitraege

/-!
# Fragen: Genossenschaftsspaltung und Genossenschaftsinsolvenz

Beispielfragen an `GenSpaltG.Spaltung` (Genossenschaftsspaltungsgesetz) und `GenInsG.Beitraege` (Genossenschaftsinsolvenzgesetz). Die Antworten gelten im
Modell (Fassung am 30. Dezember 2026, Lesarten im Kopf der Module). Beträge in Cent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GenossenschaftenSpaltungInsolvenz

open AustrianLawLean.GenSpaltG.Spaltung AustrianLawLean.GenInsG.Beitraege
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel)

/-- **Frage:** In Österreich will unsere Genossenschaft sich spalten. Die Schlussbilanz ist auf den 29. März 2026 gestellt, die Spaltung wird am 29. Dezember 2026 angemeldet. Ist die Bilanz rechtzeitig?
    **Antwort:** Ja. Nach § 2 Abs 3 des Genossenschaftsspaltungsgesetzes darf der Stichtag höchstens neun Monate vor der Anmeldung liegen; der 29. März ist genau neun Monate davor. Ein Stichtag am 28. März wäre zu alt. -/
theorem frage_schlussbilanz :
    schlussbilanzRechtzeitig ⟨2026, 3, 29⟩ ⟨2026, 12, 29⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 3, 28⟩ ⟨2026, 12, 29⟩ = some .nein := by
  decide

/-- **Frage:** In Österreich stimmen bei der Generalversammlung über die Spaltung 60 von 90 abgegebenen Stimmen zu. Reicht das?
    **Antwort:** Ja, wenn die Anteile im bisherigen Verhältnis zugeteilt werden, der Revisor nicht widersprochen hat und der Genossenschaftsvertrag nicht mehr verlangt: Zwei Drittel der abgegebenen Stimmen genügen (§ 8 Abs 1 des Genossenschaftsspaltungsgesetzes). Sonst nicht ohne Weiteres: Bei anderer Zuteilung braucht es neun Zehntel und je Gruppe zwei Drittel (§ 8 Abs 3), bei Widerspruch des Revisors zwei Versammlungen (§ 8 Abs 2). -/
theorem frage_mehrheit :
    zweiDrittel 60 90 = some .ja ∧ neunZehntel 60 90 = some .nein ∧ zweiDrittel 59 90 = some .nein := by
  decide

/-- **Frage:** In Österreich wurde die Spaltung am 15. März 2026 im Firmenbuch eingetragen. Kann ein Mitglied, das nicht zustimmen wollte, am 15. September 2026 noch kündigen?
    **Antwort:** Ja, die Frist ist gewahrt: Kündigung und Wahlrecht müssen innerhalb von sechs Monaten seit der Eintragung erklärt werden (§ 9 Abs 3 des Genossenschaftsspaltungsgesetzes), und der 15. September ist der letzte Tag. Ein Kündigungsrecht haben Sie nur, wenn Sie nicht zugestimmt haben und entweder die Spaltung nicht verhältniswahrend war und Sie nicht an allen beteiligten Genossenschaften im selben Verhältnis wie bisher beteiligt sind oder der Revisor sich gegen die Spaltung ausgesprochen hat (§ 9 Abs 1 und 4); das ist nicht geprüft. -/
theorem genspaltg_frage_kuendigung :
    kuendigungRechtzeitig Regel.zivilrecht ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .ja := by
  decide

/-- **Frage:** In Österreich will ein Gläubiger der Genossenschaft nach der Spaltung eine Sicherheit verlangen. Die Veröffentlichung der Eintragung war am 2. März 2026. Bis wann kann er sich melden?
    **Antwort:** Bis zum 2. September 2026: Die Gläubiger haben sechs Monate ab der Veröffentlichung, soweit sie nicht Befriedigung verlangen können (§ 18 Abs 2 des Genossenschaftsspaltungsgesetzes). Ob das Recht besteht, hängt davon ab, dass die Erfüllung der Forderung durch die Spaltung gefährdet ist. Das ist eine Tatsachenfrage und nicht geprüft. -/
theorem frage_glaeubiger :
    glaeubigerMeldungRechtzeitig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    glaeubigerMeldungRechtzeitig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein := by
  decide

/-- **Frage:** In Österreich wurde die Beitragsberechnung in einer insolventen Genossenschaft am 2. März 2026 öffentlich bekanntgemacht. Kann ich bis 16. März 2026 noch Erinnerung erheben? Und die Genehmigung der Berechnung wurde am 9. März 2026 bekanntgemacht: ab wann darf sie vollstreckt werden?
    **Antwort:** Ja, bis zum 16. März 2026 (§ 6 Abs 1 des Genossenschaftsinsolvenzgesetzes: 14 Tage ab der Bekanntmachung der Berechnung). Vollstreckbar wird die genehmigte Berechnung nach Ablauf des 14. Tages ab der Bekanntmachung des Genehmigungsbeschlusses (§ 8 Abs 3), also ab dem 24. März 2026; bis zum 23. März nein. Ob das Gericht einen Aufschub anordnet, ist nicht geprüft. -/
theorem frage_erinnerung_vollstreckung :
    erinnerungRechtzeitig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧
    vollstreckbarAb Regel.zivilrecht ⟨2026, 3, 9⟩ ⟨2026, 3, 23⟩ = .nein ∧
    vollstreckbarAb Regel.zivilrecht ⟨2026, 3, 9⟩ ⟨2026, 3, 24⟩ = .ja := by
  decide

/-- **Frage:** In Österreich besitze ich ein Drittel der Geschäftsanteile, der Abgang beträgt 9 Euro, meine Haftung ist 2 Euro. Muss ich 3 Euro Nachschuss zahlen?
    **Antwort:** Nein. Nach § 3 Abs 2 des Genossenschaftsinsolvenzgesetzes zahlt man nach dem Verhältnis der Geschäftsanteile, höchstens bis zur Haftung; das sind hier 2 Euro. Ein noch offener Teil Ihres Geschäftsanteils ist vorher zusätzlich einzuzahlen (§ 3 Abs 1). Vorausgesetzt ist, dass Ihre Haftung bei der Auflösung noch bestand; Beiträge früher Ausgeschiedener werden noch angerechnet. Ein Statut mit anderer Verteilung ist nicht geprüft. -/
theorem frage_nachschuss :
    nachschussNachVerhaeltnis 900 1 3 200 = some 200 ∧
    nachschussNachVerhaeltnis 900 1 3 500 = some 300 := by
  decide

/-- **Frage:** In Österreich darf der Masseverwalter das Verfahren einstellen, weil die Kosten nicht gedeckt sind, wenn die Nachschüsse die Kosten decken?
    **Antwort:** Nein. Nach § 15 Abs 2 des Genossenschaftsinsolvenzgesetzes darf das Konkursverfahren nur dann unterbleiben oder aufgehoben werden, wenn die Nachschüsse die Kosten nicht decken; das entscheidet das Gericht, nicht der Masseverwalter. Decken die Nachschüsse die Kosten nicht, ist es offen, denn die weiteren Voraussetzungen der §§ 71 und 123a IO sind nicht geprüft. -/
theorem frage_unterbleiben :
    unterbleibenMoeglich .ja = .nein ∧ unterbleibenMoeglich .nein = .offen := by
  decide

end AustrianLawLean.Fragen.GenossenschaftenSpaltungInsolvenz
