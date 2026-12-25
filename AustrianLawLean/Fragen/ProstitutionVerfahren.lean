import AustrianLawLean.OoeProstG.Verfahren
import AustrianLawLean.StmkProstG.Verfahren
import AustrianLawLean.WrProstG.Verfahren
import AustrianLawLean.KtnProstG.Verfahren
import AustrianLawLean.NOeProstG.Verfahren

/-!
# Fragen: Prostitutionsgesetze der Länder (Verfahren und Übergang)

Beispielfragen an die Verfahrensmodule. Die Antworten gelten im Modell (siehe die Dateiköpfe) für die dort genannten
Fassungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ProstitutionVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ein oberösterreichisches Bordell bestand schon, als das Gesetz 2012 in Kraft trat. Steht eine Schule in
    20 Metern Entfernung seiner Bewilligung entgegen?
    **Antwort:** Nein, für ein beim Inkrafttreten bestehendes Bordell ist der Abstand nach § 6 Abs 1 Z 1 nicht erforderlich
    (§ 19 Abs 4 Satz 3 Oö. SDLG). -/
theorem frage_ooe_bestand :
    AustrianLawLean.OoeProstG.Verfahren.abstandMitBestand ⟨2026, 12, 25⟩ true .offen false (some 20) = some .ja := by decide

/-- **Frage:** Ein Bordell in Oberösterreich ist rechtskräftig bewilligt, wurde aber ein Jahr lang nicht eröffnet
    (Rechtskraft 2. März 2026, heute 3. März 2027). Ist die Bewilligung erloschen?
    **Antwort:** Ja (§ 10 Abs 1 Z 4 Oö. SDLG). -/
theorem frage_ooe_erloschen :
    AustrianLawLean.OoeProstG.Verfahren.erloschen ⟨2026, 3, 2⟩ none none ⟨2027, 3, 3⟩ false false false = some .ja := by
  decide +kernel

/-- **Frage:** Eine Bewerberin für eine steirische Bordellbewilligung wurde 2010, 2011 und 2012 je einmal nach § 15
    Abs 1 Z 1 bis 8 bestraft. Ist sie deshalb 2026 nicht verlässlich?
    **Antwort:** Offen: Der Wortlaut („innerhalb von fünf Jahren mehr als zweimal“) sagt nicht, ob die fünf Jahre vom Tag der
    Prüfung zurück gerechnet werden. Die anderen Gründe sind hier verneint. -/
theorem frage_stmk_alte_strafen :
    AustrianLawLean.StmkProstG.Verfahren.verlaesslich ⟨2026, 1, 1⟩ [] [⟨2010, 1, 1⟩, ⟨2011, 1, 1⟩, ⟨2012, 1, 1⟩] .nein .ja =
      some .offen := by decide +kernel

/-- **Frage:** In der Steiermark wurde eine Bordellbewilligung erteilt, obwohl die Schule schon damals in direktem
    Blickkontakt lag. Kann wegen Wegfalls dieser Voraussetzung nach § 11 vorgegangen werden?
    **Antwort:** Nein, was nie bestanden hat, kann nicht wegfallen (VwGH 2006/09/0050). -/
theorem frage_stmk_nie_bestanden :
    AustrianLawLean.StmkProstG.Verfahren.sachlicherWegfall false false = false := by decide

/-- **Frage:** Sie sind 16 und üben in Wien verbotenerweise Prostitution aus. Werden Sie bestraft?
    **Antwort:** Offen. Hat die Polizei deswegen noch nie ein Verfahren gegen Sie eingeleitet, werden Sie nicht bestraft (§ 17
    Abs 8 WPG 2011). Stattdessen muss Ihnen ein Beratungsgespräch aufgetragen werden. Versäumen Sie es aus eigenem Verschulden,
    droht eine Geldstrafe bis 200 Euro. -/
theorem frage_wr_jugendliche :
    AustrianLawLean.WrProstG.Verfahren.keineStrafe ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ .anbahnungWerbungOderAusuebung false = some true ∧
    AustrianLawLean.WrProstG.Verfahren.strafeOhneGespraech true true false true = some (20000, 2) := by
  decide +kernel

/-- **Frage:** Die Behörde hat in Wien ein Lokal am 2. März 2026 sofort geschlossen und erlässt den schriftlichen Bescheid
    am 3. April 2026. Bleibt die Schließung aufrecht?
    **Antwort:** Nein, der Bescheid kommt nach dem Monat, die Maßnahme gilt als aufgehoben (§ 14 Abs 2 WPG 2011). -/
theorem frage_wr_bescheid :
    AustrianLawLean.WrProstG.Verfahren.bescheidInEinemMonat ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein := by decide +kernel

/-- **Frage:** Ein Kärntner Bordell wird abweichend von der Bewilligung betrieben. Muss die Bewilligung deshalb widerrufen
    werden?
    **Antwort:** Nein, das Bordell ist zu schließen (§ 10 Abs 1 lit b K-PRG); widerrufen wird die Bewilligung nur beim
    nachträglichen Wegfall der persönlichen Voraussetzungen (lit e). -/
theorem frage_ktn_widerruf :
    AustrianLawLean.KtnProstG.Verfahren.widerrufen ⟨2026, 1, 1⟩
      { AustrianLawLean.KtnProstG.Verfahren.beispielLage with abweichend := true } = some false ∧
    AustrianLawLean.KtnProstG.Verfahren.schliessen ⟨2026, 1, 1⟩
      { AustrianLawLean.KtnProstG.Verfahren.beispielLage with abweichend := true } = some true := by decide

/-- **Frage:** Muss bei einer Änderung eines Kärntner Bordells, die keine höhere Höchstzahl an Personen bezweckt, die Lage
    nach § 7 lit b und h neu geprüft werden, wenn diese Voraussetzungen bei der ersten Bewilligung vorlagen?
    **Antwort:** Nein (§ 11 K-PRG). -/
theorem frage_ktn_aenderung :
    AustrianLawLean.KtnProstG.Verfahren.pruefungLitB ⟨2026, 1, 1⟩ true true false = some .nein ∧
    AustrianLawLean.KtnProstG.Verfahren.pruefungLitH ⟨2026, 1, 1⟩ false true true false = some .nein := by decide

/-- **Frage:** Reicht es in Niederösterreich, das Prostitutionslokal der Gemeinde am Tag nach der Aufnahme anzuzeigen?
    **Antwort:** Nein, die Anzeige ist „vorher“ zu erstatten (§ 4 NÖ Prostitutionsgesetz). -/
theorem frage_noe_anzeige :
    AustrianLawLean.NOeProstG.Verfahren.anzeigeVorher (some ⟨2026, 3, 3⟩) ⟨2026, 3, 2⟩ = some .nein := by decide

/-- **Frage:** Wird eine Tat in Niederösterreich, die zugleich gerichtlich strafbar ist, auch als Verwaltungsübertretung mit
    bis zu 3 600 Euro bestraft?
    **Antwort:** Nein, dann liegt keine Verwaltungsübertretung vor (§ 6 Abs 2); das Modell gibt keinen Strafrahmen an. -/
theorem frage_noe_gericht :
    AustrianLawLean.NOeProstG.Verfahren.uebertretungVor ⟨2026, 1, 1⟩ true true = some false ∧
    AustrianLawLean.NOeProstG.Verfahren.hoechststrafeNebenStrafrecht ⟨2026, 1, 1⟩ true false = none := by decide

end AustrianLawLean.Fragen.ProstitutionVerfahren
