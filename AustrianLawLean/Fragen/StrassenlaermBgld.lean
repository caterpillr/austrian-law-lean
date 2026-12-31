import AustrianLawLean.BgldStrG.Umgebungslaerm

/-!
# Fragen: Straßenverlauf und Straßenlärm im Burgenland

Beispielfragen an die Module `BgldStrG.Verlauf` und `BgldStrG.Umgebungslaerm` (§§ 6 und 37a bis 37d Burgenländisches Straßengesetz
2005, Stand laut RIS am 30. 12. 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenlaermBgld

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Im Burgenland soll eine neue Straße gebaut werden, und die Pläne liegen vom 3. März bis 14. April 2025 auf. Sie sind
    davon berührt und schreiben der zuständigen Gemeinde am 14. April. Ist das noch rechtzeitig? **Antwort:** Ja, am letzten Tag der
    Auflage dürfen Sie sich schriftlich äußern, wenn Sie Ihr berechtigtes Interesse glaubhaft machen. (§ 6 Abs 3 Bgld. Straßengesetz 2005) -/
theorem frage_bgld_verlauf_letzter_tag :
    AustrianLawLean.BgldStrG.Verlauf.aeusserungsrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨.ja, true, true⟩ ⟨2025, 3, 3⟩ ⟨2025, 4, 14⟩ ⟨2025, 4, 14⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Eine bestehende Straße im Burgenland wird um 20 Meter verlegt. Muss der neue Verlauf vorher öffentlich aufgelegt werden?
    **Antwort:** Nein, das gilt bei Umlegungen erst, wenn die Straßenachse um mehr als 25 Meter abweicht.
    (§ 6 Abs 1 Bgld. Straßengesetz 2005) -/
theorem frage_bgld_umlegung_20m :
    AustrianLawLean.BgldStrG.Verlauf.darstellungNoetig ⟨2025, 3, 3⟩ (.umlegung 2000) = some false := by decide

/-- **Frage:** Im Burgenland liegt der Entwurf eines Aktionsplans gegen Straßenlärm auf. Sie wohnen weit weg und haben kein besonderes
    Interesse. Dürfen Sie trotzdem schriftlich Stellung nehmen? **Antwort:** Ja, während der Auflage darf das jede Person.
    (§ 37d Abs 2 Bgld. Straßengesetz 2005) -/
theorem frage_bgld_laermplan_jeder :
    AustrianLawLean.BgldStrG.Umgebungslaerm.stellungnahmerecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true ⟨2025, 3, 3⟩ ⟨2025, 4, 14⟩ ⟨2025, 4, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Auf einer Landesstraße im Burgenland fahren genau drei Millionen Kraftfahrzeuge im Jahr. Zählt sie beim Lärmschutz als
    Hauptverkehrsstraße mit mehr als drei Millionen? **Antwort:** Nein, es müssen mehr als drei Millionen sein.
    (§ 37a Abs 2 Bgld. Straßengesetz 2005) -/
theorem frage_bgld_drei_millionen :
    AustrianLawLean.BgldStrG.Umgebungslaerm.ueberSchwelle ⟨2025, 3, 3⟩ false .ueberDrei 3000000 = some false := by decide

end AustrianLawLean.Fragen.StrassenlaermBgld
