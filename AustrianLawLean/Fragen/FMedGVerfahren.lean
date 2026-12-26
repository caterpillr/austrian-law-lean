import AustrianLawLean.FMedG.Verfahren

/-!
# Fragen: Beratung und Zustimmung bei der Fortpflanzungsmedizin

Beispielfragen an `FMedG/Verfahren.lean`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls, besonders die Lesart
zum Zeitpunkt der Zustimmung und die Uhrzeit, die das Modell nicht kennt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FMedGVerfahren

/-! ## Zustimmung und Einbringen -/

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Mein Partner hat die Zustimmung am 23. März 2027 unterschrieben, drei Tage nach dem Einbringen am 20. März 2027.
    Ist das Verfahren in Ordnung, wenn alles andere stimmt?
    **Antwort:** Nein. Die Zustimmung muss beim Einbringen schon vorliegen (Lesart zu § 8 Abs 1 Satz 1 und Abs 5 FMedG);
    der Mangel ist `zustimmungNachEinbringen`. -/
theorem frage_zustimmung_nach_einbringen :
    maengel { muster with zustimmungZweiter := ⟨2027, 3, 23⟩ } = [.zustimmungNachEinbringen] := by
  decide

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Wir haben die Zustimmung am selben Tag unterschrieben, an dem das Einbringen stattfindet. Reicht das?
    **Antwort:** Ja, im Modell. Der Tag genügt; wann am Tag die Zustimmung und das Einbringen liegen, erfasst das
    Modell nicht. -/
theorem frage_zustimmung_am_einbringenstag :
    maengel { muster with zustimmungErster := ⟨2027, 3, 20⟩ } = [] := by
  decide

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Die Zustimmung meiner Partnerin ist mehr als drei Jahre alt, das Einbringen soll heute sein. Gilt sie noch?
    **Antwort:** Nein. Nach § 8 Abs 5 FMedG darf die Zustimmung beider beim Einbringen nicht älter als zwei Jahre sein;
    der Mangel ist `zustimmungZuAlt`. -/
theorem frage_zustimmung_zu_alt :
    Mangel.zustimmungZuAlt ∈ maengel { muster with zustimmungErster := ⟨2024, 3, 1⟩ } := by
  decide

end AustrianLawLean.Fragen.FMedGVerfahren
