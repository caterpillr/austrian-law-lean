import AustrianLawLean.NoeVergNG.Fristen

/-!
# Fragen: Nachprüfung von Vergaben in Niederösterreich

Beispielfragen an das Modul `NoeVergNG.Fristen` (NÖ Vergabe-Nachprüfungsgesetz, Fassung in Kraft am 30. Dezember 2026).
Die Antworten gelten für die modellierten Bestimmungen; was nicht modelliert ist, steht im Kopf des Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VergabeNachpruefung

open AustrianLawLean.Grundlagen AustrianLawLean.NoeVergNG.Fristen

/-- **Frage:** In Niederösterreich habe ich die Entscheidung eines Auftraggebers am 2. Juni 2026 mit der Post erhalten; es ist keine Direktvergabe,
    und der Zuschlag ist noch nicht erteilt. Kann ich noch am 17. Juni 2026 die Nachprüfung beantragen?
    **Antwort:** Ja. Auf dem Postweg sind es 15 Tage ab der Übermittlung (§ 12 Abs 1 NÖ Vergabe-Nachprüfungsgesetz), also bis
    17. Juni 2026; elektronisch oder bei einer Bekanntmachung wären es nur zehn Tage, bis 12. Juni 2026. Bei einer Direktvergabe
    gelten zehn Tage ab dem Tag, an dem man davon wusste oder wissen konnte (§ 12 Abs 3), und nach dem Zuschlag oder Widerruf
    ist keine Nachprüfung mehr möglich (§ 4 Abs 2). -/
theorem frage_noe_post_frist :
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) ∧
    antragsEnde ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide

/-- **Frage:** Ich habe am 31. August 2026 vom Zuschlag in Niederösterreich erfahren. Wahrt ein Feststellungsantrag am 1. März 2027 die
    Frist des § 12 Abs 5?
    **Antwort:** Ja. Die Frist beträgt sechs Monate ab der Kenntnis; der 28. Februar 2027 ist ein Sonntag, daher endet sie am
    1. März 2027 (§ 33 Abs 2 AVG über § 4 Abs 15), am 2. März 2027 ist der Antrag verspätet. Die gewahrte Frist allein macht den
    Antrag nicht zulässig: Unzulässig ist er etwa, wenn der Verstoß in einer Nachprüfung hätte geltend gemacht werden können
    (§ 11 Abs 2). Lief schon eine Nachprüfung und wurde inzwischen zugeschlagen, gilt für die Fortsetzung eine kürzere Frist von sechs
    Wochen (§ 7 Abs 5). -/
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
