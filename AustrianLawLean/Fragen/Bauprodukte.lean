import AustrianLawLean.WrBauprodG.Strafen
import AustrianLawLean.VbgBauprodG.Strafen

/-!
# Fragen: Bauprodukte (Strafen in Wien und Vorarlberg)

Beispielfragen an `WrBauprodG/Strafen.lean` (Art. 1 § 24 Wiener Bauproduktegesetz 2013) und `VbgBauprodG/Strafen.lean`
(§ 36 Bauproduktegesetz Vorarlberg). Die Antworten gelten für Taten ab dem Inkrafttreten der jeweils modellierten Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauprodukte

/-- **Frage:** Ich bringe in Wien ein Bauprodukt ohne die nötige CE-Kennzeichnung auf den Markt. Sieht das Gesetz dafür mindestens 2.500 Euro Geldstrafe vor?
    **Antwort:** Ja, wenn die Tat keine gerichtlich strafbare Handlung ist: In Wien liegt der gesetzliche Rahmen zwischen 2.500 und 50.000 Euro (Art. 1 § 24 Abs 1 Z 5 und Abs 2 Wiener Bauproduktegesetz 2013). Ob die Behörde im Einzelfall darunter bleiben kann (§ 20 VStG), ist nicht modelliert. -/
theorem frage_wien_ce_kennzeichnung :
    WrBauprodG.Strafen.ergebnis ⟨2026, 3, 1⟩ 5 false = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- **Frage:** Ich habe in Wien einem Bescheid der Marktüberwachungsbehörde nicht Folge geleistet. Beginnt der gesetzliche Strafrahmen dafür bei 2.500 Euro?
    **Antwort:** Ja, in Wien beginnt der gesetzliche Rahmen bei 2.500 Euro, weil diese Übertretung zu den Ziffern 5 bis 26 gehört (Art. 1 § 24 Abs 1 Z 12 und Abs 2). Ob die Behörde im Einzelfall darunter bleibt, regelt diese Bestimmung nicht. -/
theorem frage_wien_bescheid_mindest :
    WrBauprodG.Strafen.rahmenZ 12 = some ⟨some 2500, 50000⟩ := by
  decide

/-- **Frage:** Ich habe als Händler mit Sitz in Vorarlberg die Nutzer eines Produkts entgegen den Pflichten nach § 21 nicht unterrichtet. Kann die Strafe über 14.000 Euro liegen?
    **Antwort:** Nein, in Vorarlberg reicht sie bis höchstens 14.000 Euro (§ 36 Abs 1 lit t und Abs 2 Bauproduktegesetz Vorarlberg). -/
theorem frage_vorarlberg_nutzer_unterrichten :
    VbgBauprodG.Strafen.ergebnis ⟨2026, 3, 1⟩ 't' false false = .hoechstStrafe 14000 := by
  decide

/-- **Frage:** Ich stelle in Vorarlberg ein Bauprodukt entgegen § 3 auf den Markt. Kann man es mir wegnehmen lassen?
    **Antwort:** Ja, in Vorarlberg kann die Behörde das Produkt für verfallen erklären, wenn Sie nicht sicherstellen, dass es nicht auf den Markt kommt (§ 36 Abs 1 lit a und Abs 5). Die Geldstrafe reicht bis zu 50.000 Euro. -/
theorem frage_vorarlberg_verfall :
    VbgBauprodG.Strafen.ergebnis ⟨2026, 3, 1⟩ 'a' false false = .hoechstStrafe 50000 ∧
    VbgBauprodG.Strafen.verfallMoeglich 'a' = true := by
  decide

end AustrianLawLean.Fragen.Bauprodukte
