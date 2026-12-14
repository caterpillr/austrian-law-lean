import AustrianLawLean.NOeVAG.Anzeige
import AustrianLawLean.StmkVAG.Anzeige
import AustrianLawLean.KtnVAG.Anzeige

/-!
# Fragen: Landes-Veranstaltungsgesetze (Niederösterreich, Steiermark, Kärnten)

Beispielfragen an `NOeVAG.Anzeige`, `StmkVAG.Anzeige` und `KtnVAG.Anzeige`. Die Antworten gelten im Modell
(siehe Dateikopf der Module: Lesarten für „oder“-Bedingungen, Wochen mit sieben Tagen, Monate mit 28 Tagen).
Alle Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVeranstaltungen

/-! ## Veranstaltungsgesetze der Länder -/

/-- **Frage:** Ich organisiere in Niederösterreich ein Konzert mit 3 500 gleichzeitigen Besuchern, das nur in
einer Gemeinde stattfindet. Muss ich bei der Gemeinde anmelden?
    **Antwort:** Nein: Über 3 000 gleichzeitige Besucher ist die Bezirksverwaltungsbehörde zuständig (§ 4 Abs 1
    Z 2 lit b NÖ Veranstaltungsgesetz). Bei 3 000 Besuchern genau bliebe es bei der Gemeinde. -/
theorem frage_noe_konzert_nicht_gemeinde :
    NOeVAG.Anzeige.zustaendigkeit { NOeVAG.Anzeige.beispielBasis with besucherGleichzeitig := 3500 } ≠
      NOeVAG.Anzeige.Stelle.gemeinde := by
  decide

/-- **Frage:** Ich reiche in Niederösterreich meine Anmeldung bei der Gemeinde 21 Tage vor dem Fest ein. Ist das
rechtzeitig?
    **Antwort:** Nein: Bei der Gemeinde muss die Anmeldung spätestens vier Wochen vor Beginn eingehen (§ 4 Abs 2).
    Mit der Lesart, dass eine Woche sieben Tage sind, sind das 28 Tage; 21 Tage reichen nicht. -/
theorem frage_noe_anmeldung_zu_spaet :
    NOeVAG.Anzeige.anmeldungRechtzeitig .gemeinde 21 = false := by
  decide

/-- **Frage:** Mein Kinderfest in der Steiermark hat höchstens 250 Gäste, auch gleichzeitig, dauert einen Tag
und läuft von 10 bis 20 Uhr. Genügt eine Meldung?
    **Antwort:** Ja: Das ist eine Kleinveranstaltung (§ 2 Z 9 Stmk. Veranstaltungsgesetz). Die Meldung ist
    spätestens zwei Wochen vor Beginn zu erstatten (§ 7 Abs 2). -/
theorem frage_stmk_kinderfest_melden :
    StmkVAG.Anzeige.verfahren ⟨250, 250, 10, 20, 1, false⟩ = StmkVAG.Anzeige.Verfahren.melden := by
  decide

/-- **Frage:** Bei meinem Sommerfest in der Steiermark kommen insgesamt 250 Gäste, aber 350 können gleichzeitig
dort sein. Genügt wieder eine Meldung?
    **Antwort:** Nein: Nach dem Modell (Lesart: beide Zahlen müssen höchstens 300 sein) ist das keine
    Kleinveranstaltung. Es ist eine Anzeige spätestens sechs Wochen vor Beginn (§ 8 Abs 2). Ob die Gesamtzahl allein
    genügt, ist offen (siehe Dateikopf von `StmkVAG/Anzeige.lean`). -/
theorem frage_stmk_fest_anzeigen :
    StmkVAG.Anzeige.verfahren ⟨250, 350, 10, 20, 1, false⟩ = StmkVAG.Anzeige.Verfahren.anzeigen := by
  decide

/-- **Frage:** Ich will in Kärnten eine Veranstaltung der Gruppe lit. d bis h (etwa Peep-Show-Vorführungen oder
Tierschauen) durchführen. Reicht der Antrag drei Wochen vor Beginn?
    **Antwort:** Nein: Der Antrag muss spätestens einen Monat vor dem geplanten Beginn einlangen (§ 15 Abs 1
    lit b). Mit der Lesart, dass ein Monat 28 Tage hat, ist eine Frist von 21 Tagen zu kurz. -/
theorem frage_ktn_antrag_zu_spaet :
    KtnVAG.Anzeige.tageMindest (KtnVAG.Anzeige.antragsfrist .defgh) > 21 := by
  decide

/-- **Frage:** Hat die Kärntner Behörde bei einer Veranstaltung der Gruppe lit. a bis c höchstens sechs Wochen Zeit,
einen Antrag mit Bescheid zu versagen?
    **Antwort:** Ja: Sind die Voraussetzungen zur Versagung gegeben, hat die Behörde innerhalb von sechs Wochen ab
    Einlangen des Antrages mit Bescheid zu versagen (§ 15 Abs 4 lit c Kärntner Veranstaltungsgesetz). -/
theorem frage_ktn_versagung_sechs_wochen :
    KtnVAG.Anzeige.versagungsfrist .abc = KtnVAG.Anzeige.Frist.wochen 6 := by
  decide

end AustrianLawLean.Fragen.LandesVeranstaltungen
