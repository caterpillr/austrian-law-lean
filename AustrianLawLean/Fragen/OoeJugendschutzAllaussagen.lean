import AustrianLawLean.OoeJSchG.QuerschnittAllaussagen

/-!
# Fragen: Jugendschutz in Oberösterreich (Ausgehzeit, Alkohol, Tabak)

Beispielfragen an `OoeJSchG/QuerschnittAllaussagen.lean`. Die Antworten gelten im Modell (siehe
Dateikopf der Module, besonders die Modellentscheidung, dass „bis 22.00 Uhr“ die Minute 22:00 noch
einschließt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeJugendschutzAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeJSchG

/-- **Frage:** Mein Sohn ist 13 und kommt um 22:30 Uhr allein auf der Straße nach Hause. Ist das in
    Oberösterreich erlaubt? Und um 22:00 Uhr?
    **Antwort:** Nein um 22:30, Ja um 22:00. Bis zum vollendeten 14. Lebensjahr ist der Aufenthalt allein von 5.00 bis
    22.00 Uhr erlaubt (§ 5 Abs 1 Z 1 lit a Oö. JSchG 2001); im Modell zählt die Minute 22:00 noch dazu. Das gilt für jede Minute des
    Tages (`erlaubteZeit_unter14_gdw`). -/
theorem frage_dreizehn_um_halb_elf :
    erlaubteZeit 13 (Uhrzeit.um 22 30) = false ∧ erlaubteZeit 13 (Uhrzeit.um 22 0) = true := by
  decide

/-- **Frage:** Meine Tochter ist 15. Darf sie in Oberösterreich um 0:30 Uhr allein auf der Straße sein, und mit ihrer
    Mutter?
    **Antwort:** Allein Nein; in Begleitung der Mutter Ja, wenn keine behördliche Beschränkung besteht (Modell). Von 14 bis 16 ist allein nur bis 24.00 Uhr erlaubt
    (§ 5 Abs 1 Z 1 lit b); in Begleitung einer Aufsichtsperson gibt es bis 16 keine zeitliche Begrenzung (Z 2), sofern das mit den
    Zielen des Gesetzes vereinbar ist und das Wohl nicht gefährdet wird; diese Bedingung ist im Modell nicht geprüft
    (`begleitet_erziehungsberechtigt_erlaubt`). -/
theorem frage_fuenfzehn_halb_eins :
    aufenthaltErlaubt ⟨15, Ort.strasse, Uhrzeit.um 0 30, none, false, false⟩ = false ∧
    aufenthaltErlaubt ⟨15, Ort.strasse, Uhrzeit.um 0 30, some ⟨40, true, false, false⟩, false, false⟩ = true := by
  decide

/-- **Frage:** Darf ein 16-Jähriger in Oberösterreich ein Bier trinken, einen Schnaps aber nicht? Und mit 17 ein
    Mischgetränk mit Wodka?
    **Antwort:** Bier Ja, Schnaps Nein; das Mischgetränk mit Wodka Nein (im Modell als gebrannter Alkohol, `.spirituose`, eingestuft). Bis zum vollendeten 16. Lebensjahr ist alles
    Alkoholische verboten, ab 16 nur noch gebrannter Alkohol, auch in Mischgetränken (§ 8 Abs 1 Oö. JSchG 2001); das Verbot
    für gebrannten Alkohol endet mit 18 (`stoffVerboten_gdw`). -/
theorem frage_bier_schnaps_wodka :
    stoffVerboten 16 .bierWein .konsumieren Ort.strasse false = false ∧
    stoffVerboten 16 .spirituose .konsumieren Ort.strasse false = true ∧
    stoffVerboten 17 .spirituose .konsumieren Ort.strasse false = true ∧
    stoffVerboten 18 .spirituose .konsumieren Ort.strasse false = false := by
  decide

end AustrianLawLean.Fragen.OoeJugendschutzAllaussagen
