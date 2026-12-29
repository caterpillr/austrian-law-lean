import AustrianLawLean.HebG.Zugang
import AustrianLawLean.HebG.Strafen
import AustrianLawLean.HebG.Uebergang

/-!
# Fragen: Hebammenberuf – Berufszugang, Strafen, Praxis

Beispielfragen an die Module `HebG.Zugang`, `HebG.Strafen` und `HebG.Uebergang`. Stand der Vorschriften: 29. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HebammenZugang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG

/-- **Frage:** Sie haben das Hebammendiplom, sind gesund, vertrauenswürdig und sprechen Deutsch, stehen aber noch nicht im
    Hebammenregister. Dürfen Sie als Hebamme arbeiten?
    **Antwort:** Nein. Die Eintragung in das Hebammenregister ist eine von fünf Voraussetzungen (§ 10 Z 5 Hebammengesetz).
    Ausnahmen gibt es etwa für vorübergehende Dienstleistungen aus dem EWR oder der Schweiz (§ 21) und für die Fortbildung mit
    Bewilligung (§ 17). -/
theorem frage_ohne_register :
    Zugang.berechtigtNachP10 ⟨2026, 12, 29⟩ ⟨.ja, .ja, .ja, .ja, .ja, false⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihre ausländische Qualifikation wird in Österreich automatisch anerkannt. Können Sie trotzdem nur einen
    eingeschränkten („partiellen“) Berufszugang beantragen?
    **Antwort:** Nein. Wer eine Qualifikation mit automatischer Anerkennung hat, erfüllt eine der Bedingungen nicht
    (§ 12 Abs 2a Z 2 Hebammengesetz). -/
theorem frage_partiell :
    Zugang.teilzugangZuGewaehren ⟨2026, 12, 29⟩ { Zugang.musterTeilzugang with automatischAnerkennbar := .ja } = some .nein := by
  decide +kernel

/-- **Frage:** Jemand arbeitet ohne Berechtigung als Hebamme, und die Tat ist nicht gerichtlich strafbar. Ist das eine
    Verwaltungsübertretung mit bis zu 3 600 Euro Geldstrafe?
    **Antwort:** Ja. Eine Tätigkeit ohne Berechtigung ist nach § 54a Abs 1 Z 1 Hebammengesetz strafbar, bis zu
    3 600 Euro. -/
theorem frage_ohne_berechtigung :
    Strafen.befund ⟨2026, 12, 29⟩ (.ohneBerechtigung .ja .nein .nein) .nein = some (.uebertretung 3600) := by decide +kernel

/-- **Frage:** Eine Hebamme zeigt einen begründeten Verdacht einer Kindesunterschiebung nicht an (geschehen 2026). Nennt
    § 54a Abs 1 Z 4 Hebammengesetz diese Pflicht?
    **Antwort:** Nein. Die Pflicht steht seit 30. Oktober 2019 in § 6a, und Z 4 nennt § 6 und § 7 Abs 1, aber nicht § 6a
    (§ 54a Abs 1 Z 4 Hebammengesetz). Ob der Verstoß trotzdem über § 6 Abs 1 strafbar ist, ist offen. -/
theorem frage_anzeige_hebamme :
    Strafen.genannt .neu (Strafen.anzeigeAnordnung ⟨2026, 12, 29⟩) = false ∧
    Strafen.befund ⟨2026, 12, 29⟩ (.zuwiderhandeln .p6aAnzeige .ja) .nein = some .offen := by
  refine ⟨?_, by decide +kernel⟩
  rw [Strafen.anzeige_2019_nicht_mehr_genannt]; decide +kernel

/-- **Frage:** Darf eine Hebammenpraxis sechs Betten haben?
    **Antwort:** Nein. Die Obergrenze ist fünf Betten; das ist eine Vorgabe an die Landesgesetze, die weniger zulassen dürfen
    (§ 56 Abs 2 Hebammengesetz). -/
theorem frage_betten : Uebergang.bettenzahlImRahmen ⟨2026, 12, 29⟩ 6 = some .nein := by decide +kernel

/-- **Frage:** Bei Ihrer Praxis wurden Hygienemängel festgestellt, aber noch nicht zur Behebung mit Frist aufgetragen. Wird die
    Bewilligung schon zurückgenommen?
    **Antwort:** Nein. Zurückzunehmen ist sie erst, wenn die aufgetragene Frist versäumt wurde (§ 56 Abs 4 Hebammengesetz; eine Grundsatzbestimmung, die
    die Landesgesetze ausführen). -/
theorem frage_maengel : Uebergang.bewilligungZurueckzunehmen ⟨2026, 12, 29⟩ .ja false .nein = some .nein := by decide +kernel

end AustrianLawLean.Fragen.HebammenZugang
