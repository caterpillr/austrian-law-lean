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

/-- **Frage (Oberösterreich):** Ich habe am 2. Juni 2026 die Entscheidung des Auftraggebers per Post erhalten. Bis wann kann ich in
Oberösterreich einen Nachprüfungsantrag einbringen?
    **Antwort:** Ja, bis 17. Juni 2026. Bei Übermittlung über den Postweg sind es 15 Tage ab der Übermittlung (§ 4 Abs 1 Oö.
    Vergaberechtsschutzgesetz 2006). Käme die Entscheidung elektronisch oder durch Bekanntmachung, wären es zehn Tage, also bis 12. Juni 2026. -/
theorem frage_oo_post_frist :
    OoeVergaberechtsschutz.Fristen.antragsEnde ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) ∧
    OoeVergaberechtsschutz.Fristen.antragsEnde ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide

/-- **Frage (Oberösterreich):** Ich bin als verbliebener Bieter im Vergabeverfahren und habe die Mitteilung der Zuschlagsentscheidung
am 2. März 2026 erhalten, der Zuschlag war am selben Tag. Bis wann muss ich einen Antrag einbringen, wenn ich die Folgen einer
Nichtigerklärung des Vertrags will?
    **Antwort:** Ja, bis 1. April 2026. Für einen verbliebenen Bieter sind es 30 Tage ab der Mitteilung (§ 16 Abs 9 Satz 2 Z 1 Oö.
    Vergaberechtsschutzgesetz 2006); die Sechs-Monats-Frist gilt für Sie nicht mehr. Am 11. April 2026 ist ein Antrag verspätet. -/
theorem frage_oo_bieter_30_tage :
    OoeVergaberechtsschutz.Fristen.abs9Rechtzeitig .bieterZ2bis4 .nein ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ = .ja ∧
    OoeVergaberechtsschutz.Fristen.abs9Rechtzeitig .bieterZ2bis4 .nein ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .nein := by
  decide

/-- **Frage (Tirol):** Ich habe am 2. Juni 2026 in Tirol eine Entscheidung auf elektronischem Weg erhalten. Bis wann kann ich
einen Nachprüfungsantrag stellen?
    **Antwort:** Ja, bis 12. Juni 2026. Auf elektronischem Weg sind es zehn Tage ab der Übermittlung (§ 10 Abs 1 Tiroler
    Vergabenachprüfungsgesetz 2018), bei der Post 15 Tage. Die Frist gilt für ein Vergabeverfahren, das nach dem 22. August 2018
    eingeleitet wurde. -/
theorem frage_ti_elektronisch :
    TirVergabenachpruefung.Fristen.antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide

/-- **Frage (Tirol):** Ich habe am 31. August 2026 vom Zuschlag in Tirol erfahren. Bis wann kann ich einen Feststellungsantrag stellen?
    **Antwort:** Ja, bis 1. März 2027. Die Frist beträgt sechs Monate ab der Kenntnis (§ 19 Abs 2 Tiroler Vergabenachprüfungsgesetz
    2018). Der 28. Februar 2027 ist ein Sonntag, daher endet die Frist am nächsten Werktag. Am 2. März 2027 ist der Antrag verspätet. -/
theorem frage_ti_feststellung :
    (TirVergabenachpruefung.Fristen.feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩).map
      (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 1⟩)) = some .ja ∧
    (TirVergabenachpruefung.Fristen.feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩).map
      (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩)) = some .nein := by
  decide

/-- **Frage (Wien):** Ich habe am 2. Juni 2026 in Wien einen Nichtigerklärungsantrag gestellt. Bis wann muss das Verwaltungsgericht
entscheiden, wenn die Einwendungsfrist am 15. Juni 2026 abgelaufen ist?
    **Antwort:** Ja, sechs Wochen nach dem Ende der Einwendungsfrist (§ 24 WVRG 2020), das ist der 27. Juli 2026 (Montag). Die Frist
    ist gewahrt, wenn die Entscheidung bis dahin abgesendet ist; am 28. Juli 2026 ist sie verspätet. Eine Rechtsfolge einer Verspätung nennt das Gesetz nicht. -/
theorem frage_wien_entscheidung :
    WienVergaberechtsschutz.Fristen.entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 6, 15⟩ ⟨2026, 7, 27⟩ = .ja ∧
    WienVergaberechtsschutz.Fristen.entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 6, 15⟩ ⟨2026, 7, 28⟩ = .nein := by
  decide

/-- **Frage (Wien):** Ich habe in Wien eine Mutwillensstrafe von 25.000 Euro vorgeschrieben bekommen, der geschätzte Auftragswert war
3 Millionen Euro. Ist das zulässig?
    **Antwort:** Nein. Die Strafe ist höchstens ein Prozent des geschätzten Auftragswertes, also höchstens 30.000 Euro, und zugleich
    höchstens 20 000 Euro (§ 17 Abs 1 WVRG 2020). 20.000 Euro wären zulässig. -/
theorem frage_wien_mutwillen :
    WienVergaberechtsschutz.Fristen.mutwillenstrafeImRahmen 300000000 2500000 = false ∧
    WienVergaberechtsschutz.Fristen.mutwillenstrafeImRahmen 300000000 2000000 = true := by
  decide

end AustrianLawLean.Fragen.VergabeNachpruefungLaender
