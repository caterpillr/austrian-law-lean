import AustrianLawLean.SlbgWettUG.Zuverlaessigkeit
import AustrianLawLean.SlbgWettUG.Bewilligung
import AustrianLawLean.SlbgWettUG.Wettkunden

/-!
# Fragen: Wetten und Wettunternehmen in Salzburg

Beispielfragen an die Module `SlbgWettUG.Wettkunden`, `SlbgWettUG.Bewilligung` und `SlbgWettUG.Zuverlaessigkeit`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WettenSalzburgKunden

open AustrianLawLean.SlbgWettUG AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie wollen in Salzburg 600 Euro auf ein Fußballspiel setzen. Darf das Wettbüro die Wette annehmen?
    **Antwort:** Nein. Mehr als 500 Euro Einsatz pro Wettabschluss darf ein Wettunternehmer nicht annehmen (§ 15 Z 1 S.WuG). -/
theorem frage_salzburg_einsatz :
    verboteneWette { musterWette with einsatzCent := 60000 } ⟨2026, 12, 30⟩ = .ja := by
  decide

/-- **Frage:** Sie haben sich in Salzburg bei einem Wettunternehmer selbst sperren lassen. Müssen Sie sechs Monate warten, bis Sie
die Sperre aufheben können?
    **Antwort:** Nein. Die Selbstsperre heben Sie durch eine schriftliche Mitteilung an den Wettunternehmer wieder auf. Die
    sechs Monate gelten nur für die Sperre, die der Wettunternehmer selbst verhängt (§ 21 Abs 2 und 4 S.WuG). -/
theorem frage_salzburg_selbstsperre :
    aufhebungMoeglich .selbst ⟨2026, 4, 1⟩ .ja .offen .offen = .ja := by
  decide

/-- **Frage:** Ihr Wettbüro in Salzburg hat der Landesregierung am 10. März 2026 mitgeteilt, dass es die Sperre eines Kunden
aufheben will, samt allen Unterlagen und Gründen, und bis Ende Mai kam keine Antwort. Gilt die Zustimmung als erteilt?
    **Antwort:** Ja. Untersagt die Landesregierung die Aufhebung nicht innerhalb von zwei Monaten, gilt ihre Zustimmung als erteilt.
    Die Sperre muss trotzdem schon sechs Monate gedauert haben (§ 21 Abs 4 und 8 S.WuG). -/
theorem frage_salzburg_zustimmung :
    zustimmungsfiktion .ja ⟨2026, 3, 10⟩ none ⟨2026, 5, 31⟩ = .ja := by
  decide

/-- **Frage:** Der Betriebsleiter Ihres Wettunternehmens in Salzburg ist am 15. Jänner 2026 ausgeschieden. Dürfen Sie im August
2026 ohne Nachfolger weiterarbeiten?
    **Antwort:** Nein. Ohne Betriebsleiter darf die Tätigkeit höchstens sechs Monate weiter ausgeübt werden, danach erst wieder nach
    der rechtskräftigen Genehmigung eines neuen Betriebsleiters (§ 12 Abs 2 und 4 S.WuG). -/
theorem frage_salzburg_betriebsleiter :
    weiterAusueben ⟨⟨2026, 1, 15⟩, none, .nein, none⟩ ⟨2026, 8, 1⟩ = .nein := by
  decide

/-- **Frage:** Ein Bewerber um eine Wettbewilligung in Salzburg wurde vor Jahren zu genau drei Monaten Freiheitsstrafe verurteilt,
die Verurteilung ist noch nicht getilgt. Ist er deshalb allein schon unzuverlässig?
    **Antwort:** Nein. Erst eine Freiheitsstrafe von mehr als drei Monaten schließt die Zuverlässigkeit aus. Andere Gründe, etwa eine
    Verurteilung wegen verbotenen Glücksspiels, können trotzdem dagegen stehen (§ 7 Abs 1 Z 1 und 2 S.WuG). -/
theorem frage_salzburg_zuverlaessigkeit :
    grundZ1 ⟨3, 0, 0, .nein, .nein⟩ = .nein := by
  decide

/-- **Frage:** Darf ein Wettbüro in Salzburg eine Wette auf ein Spiel der dritten Fußballliga annehmen, in dem überwiegend
    Amateure spielen?
    **Antwort:** Nein. Die Ligagrenze lässt Fußball bis zur dritten Liga zu, Spiele mit überwiegend Amateuren bleiben aber
    verboten. Nehmen Sie als Wettunternehmen solche Wetten nicht an (§ 15 Z 7 Salzburger Wettunternehmergesetz). -/
theorem frage_salzburg_amateurfussball :
    verboteneWette
      { musterWette with fussballLiga := some 3, amateureOderJugend := .ja } ⟨2026, 12, 30⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.WettenSalzburgKunden
