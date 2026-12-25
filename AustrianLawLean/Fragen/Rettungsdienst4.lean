import AustrianLawLean.BgldRDG.Kosten
import AustrianLawLean.BgldRDG.Strafen

/-!
# Fragen zum Burgenländischen Rettungsgesetz 2024

Keine Rechtsauskunft. Siehe README.

Jede Antwort ist eine Prüfung am Modell, nicht die Auskunft eines Gerichts. Die Fassung ist die vom 25. Dezember 2026; für Einsätze
und Taten vor dem 1. Juli 2024 gilt das Gesetz nicht (§ 21 Abs 1). Wo das Gesetz schweigt, steht „Offen“, nie „Nein“.

Jede Frage ist ein Beispiel, das die Antwort des Modells prüft.
-/

namespace AustrianLawLean.Fragen.Rettungsdienst4

open AustrianLawLean.BgldRDG

/-- Muss ich die Kosten eines Rettungseinsatzes zahlen, wenn ich selbst gestürzt bin und Hilfe gebraucht habe?
    Ja: Ohne besondere Regelung trägt der Begünstigte die Kosten (§ 13 Bgld. RettungsG 2024). -/
example : Kosten.ergebnisAm ⟨2025, 3, 1⟩ (Kosten.Lage.mk false .ja) = .kostenpflichtig := rfl

/-- Muss ich zahlen, wenn der Einsatz nur der Allgemeinheit diente und niemand einzeln begünstigt war?
    Offen: § 13 nennt dann keinen Zahlungspflichtigen; ob jemand begünstigt ist, ist hier offen. Das Modell sagt „offen“, nicht „nein“. -/
example : Kosten.ergebnisAm ⟨2025, 3, 1⟩ (Kosten.Lage.mk false .offen) = .offen := rfl

/-- Darf die Behörde für eine Behinderung des Rettungseinsatzes mit 3 000 Euro bestrafen?
    Nein: Der Höchstbetrag nach § 20 Abs 2 ist 2 200 Euro, wenn die Tat nicht gerichtlich strafbar ist. -/
example : (Strafen.mkTat .einsatzBehindert .ja .nein ⟨2025, 3, 1⟩).ergebnis = .verwaltungsuebertretung 2200 := rfl

end AustrianLawLean.Fragen.Rettungsdienst4
