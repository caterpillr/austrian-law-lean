import AustrianLawLean.OoeVergaberechtsschutz.Fristen
import AustrianLawLean.TirVergabenachpruefung.Fristen
import AustrianLawLean.WienVergaberechtsschutz.Fristen

/-!
# Fragen: Nachprüfung von Vergaben in Oberösterreich, Tirol und Wien

Beispielfragen an die Module `OoeVergaberechtsschutz.Fristen`, `TirVergabenachpruefung.Fristen` und
`WienVergaberechtsschutz.Fristen` (Fassungen in Kraft am 30. Dezember 2026). Die Antworten gelten nur für die modellierten
Bestimmungen; was nicht modelliert ist, steht im Kopf des jeweiligen Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VergabeNachpruefungLaender

open AustrianLawLean.Grundlagen

/-- **Frage (Oberösterreich):** Sie haben sich um einen Auftrag einer Gemeinde in Oberösterreich beworben. Die Entscheidung, wer den
Zuschlag bekommen soll, kommt am 2. Juni 2026 per Post. Können Sie sie noch am 17. Juni 2026 anfechten?
    **Antwort:** Ja, wenn der Zuschlag bis dahin nicht erteilt ist: Nach der Zustellung per Post haben Sie 15 Tage
    (§§ 3 und 4 Oö. Vergaberechtsschutzgesetz 2006). -/
theorem frage_oo_post_frist :
    OoeVergaberechtsschutz.Fristen.antragsEnde ⟨2026, 6, 2⟩ .postOderAnders none ⟨2026, 6, 17⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 6, 17⟩))) := by
  decide

/-- **Frage (Oberösterreich):** Sie waren in Oberösterreich bis zum Schluss im Vergabeverfahren. Der Auftrag ging an ein anderes
Unternehmen, ohne dass man Ihnen vorher mitgeteilt hat, wen man beauftragen will; die Nachricht vom Zuschlag kommt am 2. März 2026.
Kann der Vertrag noch aufgehoben werden, wenn Sie Ihren Antrag erst am 11. April 2026 zur Post geben?
    **Antwort:** Nein. Als Bieterin oder Bieter, der bis zum Schluss dabei war, müssen Sie den Antrag binnen 30 Tagen ab dieser
    Nachricht einbringen (§ 16 Abs 9 Oö. Vergaberechtsschutzgesetz 2006). -/
theorem frage_oo_bieter_30_tage :
    OoeVergaberechtsschutz.Fristen.abs9Rechtzeitig .z3 true .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 4, 11⟩ = .nein := by
  decide +kernel

/-- **Frage (Tirol):** In Tirol wird Ihnen am 2. Juni 2026 die Entscheidung, wer den Zuschlag bekommen soll, per E-Mail übermittelt.
Sind Sie noch rechtzeitig, wenn Sie den Antrag auf Nachprüfung am 13. Juni 2026 zur Post geben?
    **Antwort:** Nein. Elektronisch übermittelte Entscheidungen sind binnen zehn Tagen anzufechten, hier bis 12. Juni 2026
    (§ 10 Abs 1 Tiroler Vergabenachprüfungsgesetz 2018). -/
theorem frage_ti_elektronisch :
    TirVergabenachpruefung.Fristen.antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 13⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) := by
  decide

/-- **Frage (Tirol):** Sie erfahren am 31. August 2026, dass ein Tiroler Auftrag vergeben wurde, und wollen die Rechtswidrigkeit
feststellen lassen. Ist die Frist dafür am 1. März 2027 noch offen?
    **Antwort:** Ja. Sie haben sechs Monate ab der Kenntnis; das Ende fällt auf einen Sonntag und rückt auf Montag, 1. März 2027
    (§ 19 Abs 2 Tiroler Vergabenachprüfungsgesetz 2018). -/
theorem frage_ti_feststellung :
    TirVergabenachpruefung.Fristen.feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩ .nichtBeantragt =
      some (.am (Datum.toTag ⟨2027, 3, 1⟩)) := by
  decide +kernel

/-- **Frage (Wien):** Ihr Antrag auf Nichtigerklärung liegt beim Verwaltungsgericht Wien, die Frist für Einwendungen endet am
15. Juni 2026. Reicht es, wenn das Gericht erst am 28. Juli 2026 entscheidet?
    **Antwort:** Nein. Es hat höchstens sechs Wochen nach Ablauf der Einwendungsfrist Zeit, hier bis 27. Juli 2026
    (§ 24 Wiener Vergaberechtsschutzgesetz 2020). -/
theorem frage_wien_entscheidung :
    WienVergaberechtsschutz.Fristen.entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 6, 15⟩ ⟨2026, 7, 28⟩ = .nein := by
  decide +kernel

/-- **Frage (Wien):** Ein Unternehmen stellt beim Verwaltungsgericht Wien einen offensichtlich mutwilligen Antrag zu einem Auftrag von
3 Millionen Euro. Ist eine Mutwillensstrafe von 25.000 Euro möglich?
    **Antwort:** Nein. Sie ist höchstens ein Prozent des geschätzten Auftragswerts, aber nie mehr als 20.000 Euro
    (§ 17 Abs 1 Wiener Vergaberechtsschutzgesetz 2020). -/
theorem frage_wien_mutwillen :
    WienVergaberechtsschutz.Fristen.mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ 300000000 2500000 = some false := by
  decide

end AustrianLawLean.Fragen.VergabeNachpruefungLaender
