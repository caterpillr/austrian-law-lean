import AustrianLawLean.StGFG2017.Beschlussfassung
import AustrianLawLean.OoGFG2013.Beschlussfassung

/-!
# Fragen: Gesundheitsfonds Steiermark und Oberösterreich (Beschlüsse)

Beispielfragen an `StGFG2017/Beschlussfassung.lean` (StGFG 2017 §§ 13 bis 15 und 20) und
`OoGFG2013/Beschlussfassung.lean` (Oö. Gesundheitsfonds-Gesetz 2013 §§ 9 und 12).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gesundheitsfonds

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Steiermark -/

namespace Steiermark

open AustrianLawLean.StGFG2017.Beschlussfassung

/-- **Frage:** Sie vertreten die Sozialversicherung in der Gesundheitsplattform in der Steiermark: Kann das Land in
    Angelegenheiten des Fonds auch gegen Ihre Stimmen beschließen?
    **Antwort:** Ja, denn jedes Mitglied des Landes hat dort sechs Stimmen. Bei der Vergabe der Mittel für
    krankenhausentlastende Maßnahmen, bei Einschränkungen des Leistungsangebots und bei der Übertragung von Aufgaben
    braucht es dagegen das Einvernehmen mit der Sozialversicherung (§ 15 Abs 4 Z 1, 3 und 4 StGFG 2017). Gegen
    rechtswidrige Beschlüsse hat der Bund ein Veto (Z 5). -/
theorem frage_stmk_land_allein :
    beschluss ⟨2026, 12, 30⟩ .fonds ⟨6, 0, 0, 6, 0, 0, 0, 0⟩ .nein vollzaehlig = .ja ∧
      beschluss ⟨2026, 12, 30⟩ .einvernehmen ⟨6, 0, 0, 6, 0, 0, 0, 0⟩ .nein vollzaehlig = .nein := by
  decide

/-- **Frage:** Ist die vollzählig besetzte und ordnungsgemäß geladene Gesundheitsplattform in der Steiermark beschlussfähig, wenn nur elf
    Stimmberechtigte da sind, darunter je fünf vom Land und von der Sozialversicherung, und das Mitglied ohne Stimmrecht fehlt?
    **Antwort:** Das ist offen. Es hängt davon ab, ob das Mitglied ohne Stimmrecht zu den Mitgliedern zählt, von denen
    mehr als die Hälfte vertreten sein muss (§ 15 Abs 3 StGFG 2017). -/
theorem frage_stmk_quorum_elf :
    beschlussfaehigkeit ⟨2026, 12, 30⟩ .ja vollzaehlig 11 5 5 false = .offen := by
  decide

/-- **Frage:** Sieben Mitglieder der Gesundheitsplattform in der Steiermark verlangen gemeinsam schriftlich und mit
    Begründung eine Sitzung: Muss sie einberufen werden?
    **Antwort:** Ja. Sechs Mitglieder genügen dafür nicht (§ 13 Abs 1 StGFG 2017). -/
theorem frage_stmk_einberufung :
    einberufungVerlangt 7 true true = some true ∧ einberufungVerlangt 6 true true = some false := by
  decide

end Steiermark

/-! ## Oberösterreich -/

namespace Oberoesterreich

open AustrianLawLean.OoGFG2013.Beschlussfassung

/-- **Frage:** Kann in Oberösterreich die Sozialversicherung im Gesundheitsfonds einen Beschluss über
    Angelegenheiten des Fonds verhindern, indem sie dagegen stimmt?
    **Antwort:** Nein, dort stimmen nur die Mitglieder des Landes mit einfacher Mehrheit. Anders ist es bei der Vergabe
    der gesondert ausgewiesenen Mittel, für die auch die Mehrheit der Sozialversicherung nötig ist (§ 9 Abs 2 Z 1 und 3
    Oö. Gesundheitsfonds-Gesetz 2013). -/
theorem frage_oo_land_allein :
    beschluss ⟨2026, 12, 30⟩ .fonds ⟨4, 2, 0, 6, 0, 1⟩ = .ja ∧
      beschluss ⟨2026, 12, 30⟩ .vergabeAnteil ⟨4, 2, 0, 6, 0, 1⟩ = .nein := by
  decide

/-- **Frage:** Reicht in der Gesundheitsplattform in Oberösterreich bei allgemeinen gesundheitspolitischen Fragen ein
    Abstimmungsergebnis von acht zu vier Stimmen?
    **Antwort:** Nein. Dafür braucht es mindestens drei Viertel der abgegebenen Stimmen (§ 9 Abs 2 Z 2
    Oö. Gesundheitsfonds-Gesetz 2013). -/
theorem frage_oo_drei_viertel :
    beschluss ⟨2026, 12, 30⟩ .gesundheitspolitisch ⟨6, 0, 2, 4, 0, 0⟩ = .nein := by
  decide

/-- **Frage:** Kann das zuständige Regierungsmitglied in Oberösterreich einen Beschluss in
    derselben Angelegenheit des Fonds auch in der nächsten Sitzung noch einmal durch Veto verhindern?
    **Antwort:** Nein. Nach einem Veto kann frühestens in der nächsten Sitzung beschlossen werden, und dann ist ein
    neuerliches Veto nicht mehr zulässig (§ 9 Abs 2 Z 5 Oö. Gesundheitsfonds-Gesetz 2013). Ob das auch für die Vergabe
    der gesondert ausgewiesenen Mittel (§ 8 Abs 3) gilt, lässt das Modell offen. -/
theorem frage_oo_zweites_veto :
    wirksamPlattform .fonds .ja .nein .nein true .fruehereSitzung = .ja := by
  decide

end Oberoesterreich

end AustrianLawLean.Fragen.Gesundheitsfonds
