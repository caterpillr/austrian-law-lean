import AustrianLawLean.ArbVG.AllgemeineBefugnisse89
import AustrianLawLean.ArbVG.SozialeMitwirkung94
import AustrianLawLean.ArbVG.Aufsichtsratsentsendung110
import AustrianLawLean.ArbVG.Wirtschaftseinspruch111
import AustrianLawLean.ArbVG.Organzustaendigkeit113
import AustrianLawLean.ArbVG.Jugendvertretung124

/-!
# Fragen: Rechte des Betriebsrates, Aufsichtsrat und Jugendvertretung (Arbeitsverfassungsgesetz)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 89 (`NOR12112364`),
§ 102 (`NOR12097076`), § 104a (`NOR12097079`), § 110 (`NOR40277166`), § 111 (`NOR12097086`), § 118 (`NOR40188841`), § 126
(`NOR40123106`), § 131 (`NOR12097106`).

Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: ArbVG: acht Fragen (Personalakt, Gehaltslisten, Auflösung mit Betriebsrat, Disziplin, Sitze im Aufsichtsrat, Stilllegung, Bildungsfreistellung, Wählbarkeit Jugendvertrauensrat) | `frage_personalakt`, `frage_sitze_im_aufsichtsrat`, `frage_bildungsfreistellung`

namespace AustrianLawLean.Fragen.BetriebsratRechteUndAufsichtsrat

open AustrianLawLean.ArbVG
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Der Betriebsrat will in meinen Personalakt schauen, ich will das nicht. Darf er trotzdem?
    **Antwort:** Nein. Personalakten sieht der Betriebsrat nur mit Ihrem Einverständnis ein (§ 89 Z 4 ArbVG). -/
theorem frage_personalakt :
    AllgemeineBefugnisse89.einsichtRecht (.personalakt false) = false ∧
    AllgemeineBefugnisse89.einsichtRecht (.personalakt true) = true := by decide

/-- **Frage:** Darf der Betriebsrat die Aufzeichnungen über unsere Gehälter ansehen, ohne uns zu fragen?
    **Antwort:** Ja. Er darf die Aufzeichnungen über die Bezüge und die Unterlagen zu ihrer Berechnung einsehen, prüfen und die
    Auszahlung kontrollieren (§ 89 Z 1 ArbVG). Ein Einverständnis verlangt das Gesetz dafür nicht. -/
theorem frage_gehaltslisten :
    AllgemeineBefugnisse89.einsichtRecht .bezuege = true := by decide

/-- **Frage:** Mein Chef will, dass ich heute eine einvernehmliche Auflösung unterschreibe. Ich habe gesagt, ich will erst mit
    dem Betriebsrat reden. Kann die Unterschrift trotzdem gleich wirksam werden?
    **Antwort:** Nein. Nach Ihrem nachweislichen Verlangen ist die Vereinbarung zwei Arbeitstage lang gesperrt. Schreiben Sie
    innerhalb einer Woche nach Ablauf, dass sie unwirksam ist, und klagen Sie binnen drei Monaten; sonst bleibt sie gültig
    (§ 104a ArbVG). -/
theorem frage_aufloesung_sperre :
    SozialeMitwirkung94.sperreNachP104a true 100 100 = true ∧ SozialeMitwirkung94.sperreNachP104a true 100 101 = false ∧
    SozialeMitwirkung94.auflosungUnwirksam AustrianLawLean.AVG.Fristen.kalender2026 true ⟨2026, 4, 15⟩ ⟨none, none⟩ = nein := by
  decide +kernel

/-- **Frage:** Bei uns gibt es keine Disziplinarordnung in Kollektivvertrag oder Betriebsvereinbarung. Darf mich der Chef mit
    Zustimmung des Betriebsrates trotzdem verwarnen und das als Disziplinarstrafe führen?
    **Antwort:** Nein. Eine Disziplinarmaßnahme im Einzelfall braucht eine Grundlage in Kollektivvertrag oder
    Betriebsvereinbarung und zusätzlich die Zustimmung des Betriebsrates oder eine mit seiner Zustimmung eingerichtete Stelle
    (§ 102 ArbVG). Für Kündigung und Entlassung gilt das nicht. -/
theorem frage_disziplinarmassnahme :
    SozialeMitwirkung94.disziplinar ⟨ja, false, false, false, true⟩ = some nein ∧
    SozialeMitwirkung94.disziplinar ⟨ja, true, false, false, false⟩ = none := by decide

/-- **Frage:** Unsere GmbH hat einen Aufsichtsrat mit fünf von den Eigentümern bestellten Mitgliedern. Bekommt die Belegschaft
    drei Vertreter?
    **Antwort:** Ja. Es ist für je zwei Kapitalvertreter einer zu entsenden, bei ungerader Zahl ein weiterer, also drei (§ 110 Abs 1
    und Abs 5 ArbVG). -/
theorem frage_sitze_im_aufsichtsrat :
    Aufsichtsratsentsendung110.anzahlVertreter 5 = 3 ∧
    Aufsichtsratsentsendung110.rechtsformErfasst .gmbh = true := by decide

/-- **Frage:** Der Betrieb mit 300 Leuten soll stillgelegt werden. Kann der Betriebsrat das verhindern?
    **Antwort:** Nein. Er kann ab dauernd mehr als 200 Arbeitnehmern Einspruch erheben, und der schiebt die Stilllegung höchstens
    vier Wochen ab Mitteilung auf (§ 111 ArbVG). Über den Einspruch kann eine Schlichtung nur beraten oder, wenn beide sich vorher
    unterwerfen, entscheiden. -/
theorem frage_stilllegung :
    Wirtschaftseinspruch111.einspruchGroesse ⟨300, none, 300⟩ = true ∧
    Wirtschaftseinspruch111.aufschiebendeWirkung true true 100 129 = false ∧
    Wirtschaftseinspruch111.schiedsspruchZulaessig true false = false := by decide

/-- **Frage:** Ich bin seit 2024 Betriebsrätin in einem Betrieb mit 30 Leuten. Habe ich pro Funktionsperiode Anspruch auf drei
    Wochen und drei Arbeitstage Bildungsfreistellung mit Entgelt?
    **Antwort:** Ja. Der Betriebsrat ist nach 2016 konstituiert, und ab dauernd 20 Arbeitnehmern wird das Entgelt fortgezahlt (§ 118
    Abs 1 ArbVG). Bei fünf Arbeitstagen je Woche sind das 18 Tage. -/
theorem frage_bildungsfreistellung :
    Organzustaendigkeit113.hoechstArbeitstage ⟨2024, 1, 1⟩ 5 = 18 ∧
    Organzustaendigkeit113.freistellungBezahlt 30 = true := by decide

/-- **Frage:** Ich werde bei der Wahlausschreibung 22 sein und arbeite seit einem Jahr hier. Kann ich in den Jugendvertrauensrat
    gewählt werden, und brauchen Minderjährige dafür die Erlaubnis der Eltern?
    **Antwort:** Ja. Wählbar ist, wer am Tag der Ausschreibung noch nicht 23 ist und am Wahltag seit sechs Monaten im Betrieb
    arbeitet (§ 126 Abs 5 ArbVG). Rechte nach diesem Hauptstück brauchen keine Einwilligung des gesetzlichen Vertreters (§ 131). -/
theorem frage_jugendvertrauensrat :
    Jugendvertretung124.waehlbarJvr 22 12 = true ∧ Jugendvertretung124.waehlbarJvr 23 12 = false ∧
    Jugendvertretung124.einwilligungNoetig true = false := by decide

end AustrianLawLean.Fragen.BetriebsratRechteUndAufsichtsrat
