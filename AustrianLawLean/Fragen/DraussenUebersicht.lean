import AustrianLawLean.Draussen.Uebersicht

/-!
# Fragen: Draußen (Zelten, Rasenmähen, Betteln, Bäume)

Beispielfragen an `Draussen/Uebersicht.lean`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.DraussenUebersicht

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Draussen Draussen.Uebersicht

/-- **Frage:** Darf ich in Tirol mit Erlaubnis auf der Wiese eines Freundes zelten?
    **Antwort:** Nein, wenn es im Rahmen des Tourismus geschieht und die Gemeinde die Fläche nicht freigegeben hat. Die Erlaubnis des Eigentümers ändert daran nichts (§ 3 TirCampG). -/
theorem frage_tirol_wiese :
    campieren .tirol .zelt (freierGrund true .nein) = .ja ∧
    campieren .tirol .zelt { freierGrund true .nein with gemeindeErlaubt := .ja } = .nein ∧
    campieren .tirol .zelt (freierGrund false .nein) = .ja ∧
    campieren .tirol .zelt { freierGrund true .nein with tourismus := false } = .nein := by
  decide

/-- **Frage:** Wer kann in Tirol Uhrzeiten festlegen, zu denen Sie nicht Rasen mähen dürfen?
    **Antwort:** Die Gemeinde, durch Verordnung für Garten- und Arbeitsgeräte (§ 2 Tiroler Landes-Polizeigesetz). Daneben ist ungebührlich störender Lärm immer verboten (§ 1). -/
theorem frage_tirol_rasen :
    gemeindeLaermVerordnung .tirol = true ∧ laerm .tirol .ja .ja = .ja := by
  decide

/-- **Frage:** Ich will in Vorarlberg ruhig und höflich von Haus zu Haus um Geld bitten. Brauche ich eine Bewilligung?
    **Antwort:** Ja. Betteln von Haus zu Haus, das nicht verboten ist, braucht eine Bewilligung der Behörde (§ 8 Vbg. Landes-Sicherheitsgesetz). -/
theorem frage_vorarlberg_haus :
    bettelVerbot .vorarlberg Merkmal.hausZuHaus.fall = .nein ∧ VbgLSG.Draussen.bewilligungNoetig Merkmal.hausZuHaus.fall = .ja := by
  decide

/-- **Frage:** In Niederösterreich will ich eine Linde im eigenen Garten fällen, die Gemeinde hat keine Baumschutzverordnung. Schützt das Naturschutzgesetz sie trotzdem als Gemeindebaum?
    **Antwort:** Nein: Nach § 15 NÖ Naturschutzgesetz schützt die Gemeinde Bäume nur durch Verordnung. Andere Schutzvorschriften, etwa für Naturdenkmale, sind damit nicht geprüft. -/
theorem frage_noe_linde :
    NOeNSchG.Draussen.baumGeschuetzt .nein .ja = .nein := by
  decide

end AustrianLawLean.Fragen.DraussenUebersicht
