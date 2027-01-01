import AustrianLawLean.BgldFTG.Fristen
import AustrianLawLean.TirAFG.Fristen

/-!
# Fragen: Förderungen und ihre Transparenz in Burgenland und Tirol

Beispielfragen zum Burgenländischen Förderungstransparenzgesetz und zum Tiroler Arbeitnehmerförderungsgesetz. Die Antworten gelten für die
Fassung am 2. Januar 2027 und setzen die Annahmen der Module voraus (Zählweise in Tagen und Jahren, Verschiebung an freien Tagen offen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FoerdertransparenzRest

open AustrianLawLean
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie haben eine Förderung des Landes Burgenland erhalten, die am 1. Juni 2026 vollständig abgewickelt wurde. Müssen Ihre
    personenbezogenen Daten am 4. Juni 2036 gelöscht sein?
    **Antwort:** Ja, wenn keine rechtliche Verpflichtung dagegensteht (§ 12 Abs 8 Bgld FTG). Am 3. Juni 2036 ist das noch offen: Der Jahrestag ist
    ein Sonntag, der Montag ist Pfingstmontag. -/
theorem frage_bgld_loeschung_zehn_jahre :
    BgldFTG.Fristen.loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .nein = .ja ∧
    BgldFTG.Fristen.loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 6, 3⟩ .nein = .offen := by decide +kernel

/-- **Frage:** Das Förderverfahren des Landes Tirol, für das Sie Daten angegeben haben, endete am 1. Juni 2026. Müssen diese Daten am 2. Juni 2033
    gelöscht sein, wenn kein Verfahren mehr anhängig ist und keine längere Aufbewahrung vorgeschrieben ist?
    **Antwort:** Ja. Sieben Jahre nach dem Ende ist die Löschung fällig (§ 12 Abs 4 Tir AN-FöG). Am Jahrestag selbst, dem 1. Juni 2033, ist es offen. -/
theorem frage_tir_loeschung_sieben_jahre :
    TirAFG.Fristen.loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .nein = .ja ∧
    TirAFG.Fristen.loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ .nein = .offen ∧
    TirAFG.Fristen.loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .ja = .nein := by decide +kernel

end AustrianLawLean.Fragen.FoerdertransparenzRest
