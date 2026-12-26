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

-- Modultabelle: ArbVG: neun Fragen (Personalakt, Gehaltslisten, Auflösung mit Betriebsrat, Disziplin, Sitze im Aufsichtsrat, Stilllegung, Bildungsfreistellung, Wählbarkeit Jugendvertrauensrat, Erlaubnis der Eltern) | `frage_personalakt`, `frage_sitze_im_aufsichtsrat`, `frage_bildungsfreistellung`

namespace AustrianLawLean.Fragen.BetriebsratRechteUndAufsichtsrat

open AustrianLawLean.ArbVG
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Der Betriebsrat will in meinen Personalakt schauen, ich will das nicht. Darf er trotzdem?
    **Antwort:** Nein. Den Personalakt darf der Betriebsrat nur ansehen, wenn Sie einverstanden sind. -/
theorem frage_personalakt :
    AllgemeineBefugnisse89.einsichtRecht (.personalakt false) = false ∧
    AllgemeineBefugnisse89.einsichtRecht (.personalakt true) = true := by decide

/-- **Frage:** Darf der Betriebsrat die Aufzeichnungen über unsere Gehälter ansehen, ohne uns zu fragen?
    **Antwort:** Ja. Er darf die Aufzeichnungen über die Bezüge und die Unterlagen zu ihrer Berechnung ansehen und prüfen. Er darf
    auch die Auszahlung kontrollieren. Ihr Einverständnis braucht er dafür nicht. -/
theorem frage_gehaltslisten :
    AllgemeineBefugnisse89.einsichtRecht .bezuege = true := by decide

/-- **Frage:** Mein Chef will, dass ich heute eine einvernehmliche Auflösung unterschreibe. Ich habe gesagt, ich will erst mit
    dem Betriebsrat reden. Kann die Unterschrift trotzdem gleich wirksam werden?
    **Antwort:** Nicht unbedingt. Gibt es einen Betriebsrat, ist eine Vereinbarung nach Ihrem nachweislichen Verlangen zwei
    Arbeitstage lang gesperrt. Haben Sie trotzdem unterschrieben, müssen Sie binnen einer Woche nach Ablauf der zwei Arbeitstage
    schriftlich erklären, dass das unwirksam ist. Außerdem müssen Sie binnen drei Monaten nach deren Ablauf klagen. Sonst bleibt
    die Vereinbarung gültig. -/
theorem frage_aufloesung_sperre :
    SozialeMitwirkung94.sperreNachP104a true true 98 100 100 = true ∧
    SozialeMitwirkung94.sperreNachP104a true true 98 100 101 = false ∧
    SozialeMitwirkung94.auflosungUnwirksam AustrianLawLean.AVG.Fristen.kalender2026 true ⟨2026, 4, 15⟩
      (AustrianLawLean.AVG.Fristen.tagNr 2026 4 23) ⟨none, none⟩ = nein := by
  decide +kernel

/-- **Frage:** Bei uns gibt es keine Disziplinarordnung in Kollektivvertrag oder Betriebsvereinbarung. Darf mich der Chef mit
    Zustimmung des Betriebsrates trotzdem mit einer Disziplinarstrafe belegen?
    **Antwort:** Nein. Eine Disziplinarmaßnahme braucht eine Grundlage im Kollektivvertrag oder in einer Betriebsvereinbarung,
    dazu die Zustimmung des Betriebsrates. Eine bloße Verwarnung ohne Nachteil muss aber keine Disziplinarmaßnahme sein, das
    hängt vom Einzelfall ab. Für Kündigung und Entlassung gilt diese Regel nicht. -/
theorem frage_disziplinarmassnahme :
    SozialeMitwirkung94.disziplinar ⟨ja, false, false, false, true, offen⟩ = some nein ∧
    SozialeMitwirkung94.disziplinar ⟨ja, true, false, false, false, offen⟩ = none := by decide

/-- **Frage:** Unsere GmbH hat einen Aufsichtsrat mit fünf von den Eigentümern bestellten Mitgliedern. Bekommt die Belegschaft
    drei Vertreter?
    **Antwort:** Ja, wenn es einen Betriebsrat gibt. Für je zwei Eigentümervertreter wird ein Arbeitnehmervertreter entsandt, bei
    ungerader Zahl noch einer. Entsandt werden nur Betriebsratsmitglieder, die den Betriebsrat mitwählen dürfen. -/
theorem frage_sitze_im_aufsichtsrat :
    Aufsichtsratsentsendung110.anzahlVertreter 5 = 3 ∧
    Aufsichtsratsentsendung110.rechtsformErfasst .gmbh = true ∧
    Aufsichtsratsentsendung110.entsendbar true false = false := by decide

/-- **Frage:** Der Betrieb mit 300 Leuten soll stillgelegt werden. Kann der Betriebsrat das verhindern?
    **Antwort:** Nein. Bei dauernd mehr als 200 Arbeitnehmern kann er Einspruch erheben. Er muss den Einspruch binnen drei Tagen
    ab Kenntnis erheben. Der Einspruch schiebt die Stilllegung höchstens vier Wochen ab der Mitteilung auf. Eine Schlichtungsstelle
    kann nur entscheiden, wenn sich beide Seiten vorher unterwerfen. -/
theorem frage_stilllegung :
    Wirtschaftseinspruch111.einspruchGroesse ⟨300, none, 300⟩ = true ∧
    Wirtschaftseinspruch111.aufschiebendeWirkung AustrianLawLean.AVG.Fristen.kalender2026 ⟨300, none, 300⟩ true 90 (some 91)
      100 129 = false ∧
    Wirtschaftseinspruch111.schiedsspruchZulaessig true false = false := by decide +kernel

/-- **Frage:** Ich bin seit 2024 Betriebsrätin in einem Betrieb mit 30 Leuten. Habe ich pro Funktionsperiode Anspruch auf drei
    Wochen und drei Arbeitstage Bildungsfreistellung mit Entgelt?
    **Antwort:** Ja, bis zu diesem Ausmaß. Es gilt nur für anerkannte Schulungen. Bei fünf Arbeitstagen je Woche sind das höchstens
    18 Arbeitstage. In Betrieben mit dauernd mindestens 20 Arbeitnehmern wird das Entgelt weitergezahlt. -/
theorem frage_bildungsfreistellung :
    Organzustaendigkeit113.hoechstArbeitstage ⟨2024, 1, 1⟩ 5 = 18 ∧
    Organzustaendigkeit113.freistellungBezahlt 30 = true := by decide

/-- **Frage:** Ich werde bei der Wahlausschreibung 22 sein und arbeite seit einem Jahr hier. Kann ich in den Jugendvertrauensrat
    gewählt werden?
    **Antwort:** Ja, außer Sie sind eine nahe Angehörige des Betriebsinhabers oder der Geschäftsführung oder arbeiten in
    Heimarbeit. Sie dürfen am Tag der Ausschreibung noch nicht 23 sein. Am Wahltag müssen Sie seit sechs Monaten im Betrieb sein. -/
theorem frage_jugendvertrauensrat :
    Jugendvertretung124.waehlbarJvr ⟨22, 12, nein, false, false⟩ = ja ∧
    Jugendvertretung124.waehlbarJvr ⟨23, 12, nein, false, false⟩ = nein ∧
    Jugendvertretung124.waehlbarJvr ⟨22, 12, nein, true, false⟩ = nein ∧
    Jugendvertretung124.waehlbarJvr ⟨22, 12, nein, false, true⟩ = nein := by decide

/-- **Frage:** Ich bin 16. Brauche ich die Erlaubnis meiner Eltern, um in der Jugendvertretung mitzumachen?
    **Antwort:** Nein. Für Ihre Rechte und Pflichten in der Jugendvertretung brauchen Sie keine Einwilligung Ihrer Eltern. -/
theorem frage_erlaubnis_der_eltern :
    Jugendvertretung124.einwilligungNoetig true true = some false := by decide

end AustrianLawLean.Fragen.BetriebsratRechteUndAufsichtsrat
