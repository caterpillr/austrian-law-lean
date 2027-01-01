import AustrianLawLean.GSVG.Anpassung
import AustrianLawLean.GSVG.UebergangArtikel

/-!
# Fragen: Pensionserhöhung und alte Versicherungen der Selbständigen

Beispielfragen an die Module `GSVG/Anpassung.lean` und `GSVG/UebergangArtikel.lean`. Wo der Text schweigt, ist die Antwort
offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichAnpassung

open AustrianLawLean.GSVG.Anpassung
open AustrianLawLean.GSVG.UebergangArtikel

/-! ## Pensionserhöhung ab 2028 -/

/-- **Frage:** Ihre eigene österreichische Pension aus der Versicherung der Selbständigen beginnt 2027. Wird sie 2028 voll erhöht?
    **Antwort:** Nein, nur um die Hälfte der Erhöhung, die sich aus dem Anpassungsfaktor ergäbe (§ 50 Abs 1a GSVG). Das gilt nach dem Stand von Dezember 2026, ein späteres Gesetz für 2028 ginge vor. Bei einer angenommenen Erhöhung von 3 % steigen 2 000 € auf 2 030 € statt auf 2 060 €. -/
theorem frage_erste_erhoehung_2028 :
    angepasst50 2028 ⟨2027, 3, 1⟩ false none 1030 200000 = some 203000 ∧
    angepasst50 2028 ⟨2026, 3, 1⟩ false none 1030 200000 = some 206000 := by decide +kernel

/-- **Frage:** Sie bekommen ab 2027 eine Witwen- oder Witwerpension. Die verstorbene Person war in Österreich seit 2020 in Pension. Wird Ihre Pension 2028 voll erhöht?
    **Antwort:** Ja, nach dem Stand von Dezember 2026. Bei einer Pension, die aus einer schon zuerkannten Pension abgeleitet ist, zählt für die erste Erhöhung deren Beginn (§ 50 Abs 1a GSVG). Hat die Pension der verstorbenen Person erst 2027 begonnen, gibt es 2028 nur die Hälfte. -/
theorem frage_witwenpension_erhoehung :
    angepasst50 2028 ⟨2027, 3, 1⟩ true (some ⟨2020, 3, 1⟩) 1030 200000 = some 206000 ∧
    angepasst50 2028 ⟨2027, 3, 1⟩ true (some ⟨2027, 1, 1⟩) 1030 200000 = some 203000 := by decide +kernel

/-! ## Verpächter von früher -/

/-- **Frage:** Sie sind in Österreich als Verpächter noch aus der alten Regelung von 1986 krankenversichert. Können Sie die Versicherung beenden?
    **Antwort:** Ja, auf Antrag bei der Sozialversicherung. Das Ausscheiden wirkt ab dem nächsten Ersten eines Kalendervierteljahres nach dem Antrag, bei einem Antrag am 15. Februar also ab 1. April. -/
theorem frage_verpaechter_ausscheiden :
    verpaechterAusscheidenAb true (some ⟨2027, 2, 15⟩) = some ⟨2027, 4, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.GewerblichAnpassung
