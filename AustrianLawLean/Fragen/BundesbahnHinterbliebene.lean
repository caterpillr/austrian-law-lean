import AustrianLawLean.BBPG.Witwen
import AustrianLawLean.BBPG.Waisen
import AustrianLawLean.BBPG.Hinterbliebene

/-!
# Fragen: Hinterbliebene von Bundesbahnbeamten

Beispielfragen an die Module `AustrianLawLean.BBPG.Witwen`, `AustrianLawLean.BBPG.Waisen` und
`AustrianLawLean.BBPG.Hinterbliebene`. Sie gelten in Österreich für Angehörige von Beamten der Österreichischen
Bundesbahnen nach dem Bundesbahn-Pensionsgesetz; der Verstorbene hatte Anspruch auf Ruhegenuss oder hätte ihn gehabt.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BundesbahnHinterbliebene

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.BBPG.Witwen in
/-- **Frage:** Ihre Frau oder Ihr Mann war Bundesbahnbeamter in Österreich und ist am 1. Juni 2026 gestorben. Sie sind 30
    Jahre alt, waren seit zwei Jahren verheiratet und nie vorher miteinander. Es gibt kein Kind, Sie sind nicht schwanger,
    in Ihrem Haushalt lebt kein Kind des Verstorbenen, und der Tod war weder Dienstunfall noch Berufskrankheit. Bekommen Sie eine
    Witwen- oder Witwerversorgung?
    **Antwort:** Nein. In Österreich braucht es unter 35 Jahren eine Ausnahme, etwa ein Kind oder zehn Jahre Ehe. -/
theorem frage_unter_35 : anspruch musterfall ⟨2026, 6, 2⟩ = .nein := by decide

open AustrianLawLean.BBPG.Witwen in
/-- **Frage:** Ihr Einkommen in den letzten zwei Kalenderjahren war genau so hoch wie das Ihres verstorbenen Ehegatten, eines
    Bundesbahnbeamten in Österreich (Tod 2026), und bei ihm liegt kein Grund vor, vier Jahre heranzuziehen (§ 14 Abs 3).
    Beträgt der Prozentsatz für Ihre Witwen- oder Witwerversorgung 40?
    **Antwort:** Ja. Bei gleichen Berechnungsgrundlagen sind es 40 Prozent, und zwar vom Ruhegenuss oder, bei
    Parallelrechnung, von der Gesamtpension. Erhöhung und Verminderung nach §§ 14b und 14c BB-PG sind dabei nicht
    berücksichtigt. -/
theorem frage_gleiches_einkommen : prozentsatz ⟨2026, 1, 1⟩ 300000 300000 = some 4000 := by decide

open AustrianLawLean.BBPG.Waisen in
/-- **Frage:** Ihr Vater, ein Bundesbahnbeamter in Österreich, ist gestorben. Sie sind 22, studieren zielstrebig, haben den
    nötigen Leistungsnachweis für das vorige Studienjahr erbracht und den Antrag gestellt. Steht Ihnen die Waisenversorgung zu?
    **Antwort:** Ja. Zwischen 18 und 27 gebührt sie in Österreich auf Antrag während einer Ausbildung. Reicht Ihr eigenes
    Einkommen zum Leben, ruht sie allerdings. -/
theorem frage_waise_studium : anspruch musterkind ⟨2026, 6, 1⟩ = .ja := by decide

open AustrianLawLean.BBPG.Waisen in
/-- **Frage:** Sie werden in Österreich 27 und studieren noch. Bekommen Sie die Waisenversorgung nach Ihrem Vater, einem
    Bundesbahnbeamten, weiter, wenn Sie nicht erwerbsunfähig sind?
    **Antwort:** Nein. Mit dem 27. Geburtstag endet der Anspruch wegen Ausbildung. -/
theorem frage_waise_27 : anspruch musterkind ⟨2031, 3, 1⟩ = .nein := by decide

open AustrianLawLean.BBPG.Hinterbliebene in
/-- **Frage:** Sie heiraten in Österreich wieder, während Sie eine Witwenversorgung nach einem Bundesbahnbeamten von
    1 000 Euro im Monat (ohne Ergänzungszulage) beziehen. Bekommen Sie dafür einmalig 70 000 Euro?
    **Antwort:** Ja. Die Abfindung ist das Siebzigfache des Versorgungsbezugs ohne Ergänzungszulage. -/
theorem frage_abfindung : abfindung 100000 = 7000000 := by decide

open AustrianLawLean.BBPG.Hinterbliebene in
/-- **Frage:** Sie waren von einem Bundesbahnbeamten in Österreich geschieden. Er schuldete Ihnen bei seinem Tod laut Urteil
    500 Euro Unterhalt im Monat, und das Scheidungsurteil enthält keinen Ausspruch nach § 61 Abs 3 Ehegesetz. Kann Ihr
    Versorgungsbezug ohne Ergänzungszulage 900 Euro betragen?
    **Antwort:** Nein. In Österreich ist er dann mit der geschuldeten Unterhaltsleistung begrenzt. -/
theorem frage_geschieden :
    fruehererBezug ⟨2026, 1, 1⟩ 90000 50000 false ⟨2000, 1, 1⟩ ⟨2020, 1, 1⟩ true = some 50000 := by decide

open AustrianLawLean.BBPG.Hinterbliebene in
/-- **Frage:** Ihr früherer Ehegatte, Bundesbahnbeamter in Österreich im Dienst, ist am 10. April 2026 gestorben; Sie waren
    geschieden und haben Unterhalt bekommen. Ist ein Antrag am Montag, dem 12. Oktober 2026, noch rechtzeitig, damit die Versorgung
    ab Mai läuft?
    **Antwort:** Offen. Die sechs Monate enden an einem Samstag, und der Text sagt nicht, ob sich die Frist verschiebt. -/
theorem frage_antrag_wochenende : beginn18 ⟨2026, 4, 10⟩ ⟨2026, 10, 12⟩ = none := by decide

open AustrianLawLean.BBPG.Waisen in
/-- **Frage:** Ein Kind erhält nach seinem verstorbenen Vater, einem Bundesbahnbeamten in Österreich, die Waisenversorgung.
    Fällt der Vater unter die Parallelrechnung (geboren 1955 bis 1975 und Ende 2004 im Dienst), ist der Prozentsatz dann derselbe wie sonst?
    **Antwort:** Nein. Statt 9,96 Prozent der Ruhegenussberechnungsgrundlage sind es bei einer Halbwaise 24 Prozent der
    Gesamtpension. -/
theorem frage_waise_parallel : genussParallel ⟨2026, 1, 1⟩ 10000 false = some 2400 ∧
    genuss ⟨2026, 1, 1⟩ 10000 false = some 996 := by decide

end AustrianLawLean.Fragen.BundesbahnHinterbliebene
