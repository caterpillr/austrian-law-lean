import AustrianLawLean.FMedG.Verfahren

/-!
# Fragen: Beratung und Zustimmung bei der Fortpflanzungsmedizin

Beispielfragen an `FMedG/Verfahren.lean`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls, besonders die Lesart
zum Zeitpunkt der Zustimmung und die Uhrzeit, die das Modell nicht kennt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FMedGVerfahren

/-! ## Zustimmung und Einbringen -/

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Mein Partner hat die Zustimmung am 19. März 2027 unterschrieben, einen Tag nach dem Beginn der Behandlung am
    18. März 2027 (dem Tag der ersten Methode, hier der Befruchtung außerhalb des Körpers). Ist das Verfahren in Ordnung,
    wenn alles andere stimmt?
    **Antwort:** Nein. Die Zustimmung muss vor der Behandlung vorliegen (Lesart zu § 8 Abs 1 Satz 1 FMedG); der Mangel ist
    `zustimmungNachBeginn`. -/
theorem frage_zustimmung_nach_beginn :
    maengel { muster with zustimmungZweiter := ⟨2027, 3, 19⟩ } = [.zustimmungNachBeginn] := by
  decide

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Wir haben die Zustimmung am selben Tag unterschrieben, an dem die Behandlung beginnt. Reicht das?
    **Antwort:** Ja, wenn sie vor dem Beginn unterschrieben wird (Lesart). Das Modell vergleicht nur Tage und prüft die
    Uhrzeit nicht; eine erst nach dem Beginn unterschriebene Zustimmung reicht auch am selben Tag nicht. -/
theorem frage_zustimmung_am_beginntag :
    maengel { muster with zustimmungErster := ⟨2027, 3, 18⟩ } = [] := by
  decide

open AustrianLawLean.FMedG.Verfahren in
/-- **Frage:** Die Zustimmung meiner Partnerin stammt vom 1. März 2024, das Einbringen soll am 20. März 2027 sein. Gilt sie
    noch?
    **Antwort:** Nein. Nach § 8 Abs 5 FMedG darf die Zustimmung beider beim Einbringen nicht älter als zwei Jahre sein;
    der Mangel ist `zustimmungZuAlt`. -/
theorem frage_zustimmung_zu_alt :
    Mangel.zustimmungZuAlt ∈ maengel { muster with zustimmungErster := ⟨2024, 3, 1⟩ } := by
  decide

end AustrianLawLean.Fragen.FMedGVerfahren
