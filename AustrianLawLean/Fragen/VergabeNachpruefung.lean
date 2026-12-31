import AustrianLawLean.NoeVergNG.Fristen
import AustrianLawLean.NoeVergNG.Gebuehren

/-!
# Fragen: Nachprüfung von Vergaben in Niederösterreich

Beispielfragen an die Module `NoeVergNG.Fristen` und `NoeVergNG.Gebuehren` (NÖ Vergabe-Nachprüfungsgesetz und
Pauschalgebührenverordnung, Stand 31. Dezember 2026).
Die Antworten gelten für die modellierten Bestimmungen; was nicht modelliert ist, steht im Kopf des Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VergabeNachpruefung

open AustrianLawLean.Grundlagen AustrianLawLean.NoeVergNG.Fristen

/-- **Frage:** Sie haben am 2. Juni 2026 in Niederösterreich mit der Post eine Entscheidung eines Auftraggebers in einem offenen
    Verfahren über Lieferungen unter dem EU-Schwellenwert erhalten; der Zuschlag ist noch nicht erteilt. Können Sie sie noch am
    17. Juni 2026 beim Landesverwaltungsgericht anfechten?
    **Antwort:** Ja. Auf dem Postweg haben Sie 15 Tage ab der Übermittlung, also bis 17. Juni 2026; elektronisch oder bei einer
    Bekanntmachung wären es nur zehn Tage, und nach Zuschlag oder Widerruf geht es nicht mehr (§§ 4 Abs 2, 12 Abs 1 NÖ
    Vergabe-Nachprüfungsgesetz). Bei einer Direktvergabe zählen zehn Tage ab dem Tag, an dem Sie davon wissen konnten
    (§ 12 Abs 3). Zahlen Sie gleichzeitig die Pauschalgebühr von 800 Euro, für eine einstweilige Verfügung die Hälfte; ohne Zahlung
    trotz Aufforderung ist der Antrag unzulässig (§§ 10 Abs 2, 21). -/
theorem frage_noe_post_frist :
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) ∧
    antragsEnde ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) ∧
    AustrianLawLean.NoeVergNG.Gebuehren.pauschalgebuehr ⟨2026, 6, 2⟩ .sonstigeLieferDienstWettbewerbUnter none
      .nichtigerklaerung false .keinOderSpaet = some 80000 ∧
    AustrianLawLean.NoeVergNG.Gebuehren.pauschalgebuehr ⟨2026, 6, 2⟩ .sonstigeLieferDienstWettbewerbUnter none
      .einstweiligeVerfuegung false .keinOderSpaet = some 40000 := by
  decide

/-- **Frage:** Sie haben am 31. August 2026 vom Zuschlag in Niederösterreich erfahren. Wahren Sie mit einem Feststellungsantrag am
    1. März 2027 die Frist?
    **Antwort:** Ja, die sechs Monate ab Kenntnis enden am 1. März 2027, weil der 28. Februar ein Sonntag ist (§ 12 Abs 5 NÖ
    Vergabe-Nachprüfungsgesetz). Unzulässig ist der Antrag trotzdem etwa, wenn Sie den Verstoß in einer Nachprüfung hätten geltend
    machen können oder die Gebühr trotz Aufforderung nicht zahlen (§ 11 Abs 2). Lief schon Ihre Nachprüfung, gilt für die
    Fortsetzung eine kürzere Frist: sechs Wochen ab Kenntnis, längstens sechs Monate ab Zuschlag oder Widerruf, ohne die Zeit vor
    dem Verfassungs- oder Verwaltungsgerichtshof, sonst wird das Verfahren eingestellt (§ 7 Abs 5). Stellen Sie den Antrag
    deshalb sofort. -/
theorem frage_noe_feststellung_frist :
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 1⟩)) = some .ja ∧
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩)) = some .nein ∧
    (weiterfuehrungsEnde ⟨2026, 3, 2⟩ ⟨2026, 8, 31⟩ 0).map (fun e => e.rechtzeitig (Datum.toTag ⟨2026, 9, 3⟩)) = some .nein := by
  decide +kernel

/-- **Frage:** Sie stellen mutwillig einen Nachprüfungsantrag zu einem Auftrag in Niederösterreich mit geschätzten drei Millionen
    Euro. Darf das Landesverwaltungsgericht Ihnen 25.000 Euro Strafe auferlegen?
    **Antwort:** Nein. Die Mutwillensstrafe ist höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20.000 Euro (§ 20).
    Bei drei Millionen Euro Auftragswert ist also der Höchstbetrag 20.000 Euro. -/
theorem frage_noe_mutwillen :
    mutwillenstrafeImRahmen 300000000 2500000 = false ∧ mutwillenstrafeImRahmen 300000000 2000000 = true := by
  decide

end AustrianLawLean.Fragen.VergabeNachpruefung
