import AustrianLawLean.WrBauprodG.Strafen
import AustrianLawLean.VbgBauprodG.Strafen

/-!
# Fragen: Bauprodukte (Strafen in Wien und Vorarlberg)

Beispielfragen an `WrBauprodG/Strafen.lean` (Art. 1 § 24 Wiener Bauproduktegesetz 2013) und `VbgBauprodG/Strafen.lean`
(§ 36 Bauproduktegesetz Vorarlberg). Die Antworten gelten für Taten, die nach dem Stand der jeweiligen Fassung
begangen werden oder noch andauern.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauprodukte

/-- **Frage:** Ich bringe in Wien ein Bauprodukt ohne die nötige CE-Kennzeichnung auf den Markt. Sieht das Gesetz dafür mindestens 2.500 Euro Geldstrafe vor?
    **Antwort:** Ja, wenn die Tat nicht gerichtlich strafbar ist: Der Rahmen in Wien reicht von 2.500 bis 50.000 Euro (Art. 1 § 24 Abs 1 Z 5 und Abs 2 Wiener Bauproduktegesetz 2013). Nur wenn die Milderungsgründe beträchtlich überwiegen oder Sie jugendlich sind, kann die Strafe bis zur Hälfte der Mindeststrafe sinken (§ 20 VStG). Das gilt für Taten, die am 13. Juli 2022 oder später noch andauern; für früher beendete ist die Antwort offen. -/
theorem frage_wien_ce_kennzeichnung :
    WrBauprodG.Strafen.ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 5 false = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- **Frage:** Ich habe in Wien einer Anordnung in einem Bescheid der Marktüberwachungsbehörde nicht Folge geleistet. Beginnt der Strafrahmen dafür bei 2.500 Euro?
    **Antwort:** Ja, wenn die Tat nicht gerichtlich strafbar ist: Der Rahmen in Wien reicht von 2.500 bis 50.000 Euro (Art. 1 § 24 Abs 1 Z 12 und Abs 2). Nur wenn die Milderungsgründe beträchtlich überwiegen oder Sie jugendlich sind, kann die Strafe bis zur Hälfte der Mindeststrafe sinken (§ 20 VStG). Das gilt, wenn Sie der Anordnung ab dem 13. Juli 2022 nicht gefolgt sind; für früher begonnene Taten ist die Antwort offen. -/
theorem frage_wien_bescheid_mindest :
    WrBauprodG.Strafen.ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 12 false = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- **Frage:** Ich habe als Herstellerin eines energieverbrauchsrelevanten Bauprodukts mit Ökodesign-Anforderungen, mit Sitz in Vorarlberg, nicht dafür gesorgt, dass die Nutzer unterrichtet werden. Kann die Strafe über 14.000 Euro liegen?
    **Antwort:** Nein, sie reicht höchstens bis 14.000 Euro, wenn die Tat nicht gerichtlich strafbar ist (§ 21 und § 36 Abs 1 lit t und Abs 2 Bauproduktegesetz Vorarlberg). Diese Pflicht trifft Herstellerinnen und Hersteller, nicht Händler. Das gilt für Taten, die am 25. Februar 2025 oder später noch andauern; für früher beendete ist die Antwort offen. -/
theorem frage_vorarlberg_nutzer_unterrichten :
    VbgBauprodG.Strafen.ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 't' false false = .hoechstStrafe 14000 := by
  decide

/-- **Frage:** Ich stelle in Vorarlberg ein Bauprodukt entgegen § 3 auf den Markt. Kann man es mir wegnehmen lassen?
    **Antwort:** Ja, die Behörde kann es für verfallen erklären, wenn Sie nicht sicherstellen, dass es nicht auf den Markt kommt, und die Tat nicht gerichtlich strafbar ist (§ 36 Abs 1 lit a und Abs 5 Bauproduktegesetz Vorarlberg). Sie können dafür auch bis zu 50.000 Euro Geldstrafe bekommen. Das gilt für Taten, die am 25. Februar 2025 oder später noch andauern. -/
theorem frage_vorarlberg_verfall :
    VbgBauprodG.Strafen.ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 'a' false false = .hoechstStrafe 50000 ∧
    VbgBauprodG.Strafen.verfall 'a' false .nein = .ja := by
  decide

end AustrianLawLean.Fragen.Bauprodukte
