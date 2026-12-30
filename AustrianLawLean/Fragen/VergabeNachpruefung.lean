import AustrianLawLean.NoeVergNG.Fristen

/-!
# Fragen: Nachprüfung von Vergaben in Niederösterreich

Beispielfragen an das Modul `NoeVergNG.Fristen` (NÖ Vergabe-Nachprüfungsgesetz, Fassung in Kraft am 30. Dezember 2026).
Die Antworten gelten für die modellierten Bestimmungen; was nicht modelliert ist, steht im Kopf des Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VergabeNachpruefung

open AustrianLawLean.Grundlagen AustrianLawLean.NoeVergNG.Fristen

/-- **Frage:** Ich habe in Niederösterreich die Entscheidung eines Auftraggebers am 2. Juni 2026 mit der Post erhalten.
Bis wann kann ich einen Nachprüfungsantrag einbringen?
    **Antwort:** Ja, bis 17. Juni 2026. Bei einer Übermittlung über die Post sind es 15 Tage ab der Übermittlung (§ 12 Abs 1 NÖ
    Vergabe-Nachprüfungsgesetz). Käme die Entscheidung elektronisch oder durch Bekanntmachung, wären es zehn Tage, also bis 12. Juni 2026. -/
theorem frage_noe_post_frist :
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) ∧
    antragsEnde ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide

/-- **Frage:** Ich habe am 31. August 2026 vom Zuschlag in Niederösterreich erfahren. Bis wann kann ich einen Feststellungsantrag stellen?
    **Antwort:** Ja, bis 1. März 2027. Die Frist beträgt sechs Monate ab der Kenntnis (§ 12 Abs 5). Der 28. Februar 2027 ist ein Sonntag,
    daher endet sie am nächsten Werktag, dem 1. März 2027 (§ 33 Abs 2 AVG über § 4 Abs 15). Am 2. März 2027 ist ein Antrag verspätet. Für einen verbliebenen Bieter, der die Folgen des § 17 Abs 2 bis 6 will, gilt eine kürzere Frist von 30 Tagen ab der Mitteilung (§ 17 Abs 7 Satz 2). -/
theorem frage_noe_feststellung_frist :
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 1⟩)) = some .ja ∧
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩)) = some .nein := by
  decide

/-- **Frage:** In Niederösterreich hat ein Auftraggeber einen Auftrag mit einem geschätzten Wert von drei Millionen Euro ausgeschrieben.
Darf das Landesverwaltungsgericht einem Antragsteller, der mutwillig einen Nachprüfungsantrag stellt, eine Strafe von 25.000 Euro auferlegen?
    **Antwort:** Nein. Die Mutwillensstrafe ist höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20.000 Euro (§ 20).
    Bei drei Millionen Euro Auftragswert ist also der Höchstbetrag 20.000 Euro. -/
theorem frage_noe_mutwillen :
    mutwillenstrafeImRahmen 300000000 2500000 = false ∧ mutwillenstrafeImRahmen 300000000 2000000 = true := by
  decide

end AustrianLawLean.Fragen.VergabeNachpruefung
