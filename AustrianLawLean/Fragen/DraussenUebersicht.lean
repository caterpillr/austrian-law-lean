import AustrianLawLean.Draussen.Uebersicht

/-!
# Fragen: Draußen (Zelten, Rasenmähen, Betteln, Bäume)

Beispielfragen an `Draussen/Uebersicht.lean`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.DraussenUebersicht

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Draussen Draussen.Uebersicht

/-- **Frage:** Sie wollen im Urlaub in Tirol auf der Wiese von Freunden zelten, mit deren Erlaubnis. Dürfen Sie das?
    **Antwort:** Nein, außer die Gemeinde hat die Fläche freigegeben. Die Erlaubnis Ihrer Freunde reicht in Tirol nicht (§ 3 Tiroler Campinggesetz). -/
theorem frage_tirol_wiese :
    campieren .tirol .zelt (freierGrund true .nein) = .ja ∧
    campieren .tirol .zelt { freierGrund true .nein with gemeindeErlaubt := .ja } = .nein ∧
    campieren .tirol .zelt (freierGrund false .nein) = .ja ∧
    campieren .tirol .zelt { freierGrund true .nein with tourismus := false } = .nein := by
  decide

/-- **Frage:** Wer kann in Tirol Uhrzeiten festlegen, zu denen Sie nicht Rasen mähen dürfen?
    **Antwort:** Die Gemeinde, durch Verordnung für Garten- und Arbeitsgeräte (§ 2 Tiroler Landes-Polizeigesetz). Daneben ist
    ungebührlich störender Lärm nach § 1 verboten. -/
theorem frage_tirol_rasen :
    gemeindeLaermVerordnung .tirol = true ∧ laerm .tirol .ja .ja = .ja := by
  decide

/-- **Frage:** Sie wollen in Vorarlberg ruhig und höflich von Haus zu Haus um Geld bitten. Brauchen Sie eine Bewilligung?
    **Antwort:** Ja. Betteln von Haus zu Haus, das nicht verboten ist, braucht eine Bewilligung der Behörde (§ 8 Vbg. Landes-Sicherheitsgesetz). -/
theorem frage_vorarlberg_haus :
    bettelVerbot .vorarlberg Merkmal.hausZuHaus.fall = .nein ∧ VbgLSG.Draussen.bewilligungNoetig Merkmal.hausZuHaus.fall = .ja := by
  decide

/-- **Frage:** Sie wollen in Niederösterreich eine Linde im eigenen Garten fällen. Die Gemeinde hat keine Baumschutzverordnung.
    Ist die Linde trotzdem als Gemeindebaum geschützt?
    **Antwort:** Nein. In Niederösterreich schützt die Gemeinde Bäume nur durch Verordnung (§ 15 NÖ Naturschutzgesetz). Anderes
    gilt, wenn der Baum ein Naturdenkmal ist. -/
theorem frage_noe_linde :
    NOeNSchG.Draussen.baumGeschuetzt .nein = .nein := by
  decide

end AustrianLawLean.Fragen.DraussenUebersicht
