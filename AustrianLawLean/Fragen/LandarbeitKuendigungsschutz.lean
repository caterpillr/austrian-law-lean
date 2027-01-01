import AustrianLawLean.LAG.Kuendigungsanfechtung
import AustrianLawLean.LAG.Betriebsratsschutz
import AustrianLawLean.LAG.PersonelleMitwirkung

/-!
# Fragen: Kündigung und Kündigungsschutz in Land- und Forstwirtschaft

Beispielfragen an die Module `LAG/` zu den §§ 346 bis 356 und 367 bis 368 LAG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitKuendigungsschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.LAG

/-! ## Kündigung -/

/-- **Frage:** Mein Arbeitgeber in Österreich, ein Gutsbetrieb mit Betriebsrat, hat den Betriebsrat am 7. Juni 2027 über meine Kündigung verständigt und sie schon am 10. Juni ausgesprochen. Der Betriebsrat hatte noch nichts gesagt. Ist die Kündigung unwirksam?
    **Antwort:** Ja. Der Betriebsrat hat acht Tage zur Stellungnahme, und eine vor Ablauf ausgesprochene Kündigung ist rechtsunwirksam, solange keine Stellungnahme vorliegt (§ 354 Abs 1 und 2 LAG). In Betrieben außerhalb der Land- und Forstwirtschaft ist die Frist eine Woche. -/
theorem frage_kuendigung_vor_acht_tagen :
    Kuendigungsanfechtung.lag_vorverfahrenUnwirksam true (some ⟨2027, 6, 7⟩) false ⟨2027, 6, 10⟩ = .ja := by decide +kernel

/-- **Frage:** Ich bin in unserem Forstbetrieb in Österreich mit Betriebsrat gekündigt worden. Der Betriebsrat hat sich zur Absicht gar nicht geäußert, die Kündigung ist mir am 7. Juni 2027 zugegangen. Kann ich am 22. Juni noch selbst klagen?
    **Antwort:** Nein. Ohne Stellungnahme des Betriebsrats können Sie die Kündigung nur binnen zwei Wochen nach Zugang selbst anfechten, also bis 21. Juni 2027 (§ 354 Abs 6 LAG). -/
theorem frage_anfechtung_ohne_stellungnahme :
    Kuendigungsanfechtung.lag_anfechtungArbeitnehmer .keineStellungnahme false false ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = .nein := by
  decide +kernel

/-- **Frage:** In unserem kleinen Bauernhof in Österreich ist kein Betriebsrat zu wählen. Ich wurde offensichtlich deshalb gekündigt, weil ich mich in der gesetzlichen Interessenvertretung engagiere. Die Kündigung kam am 7. Juni 2027 an. Reicht eine Klage am 5. Juli?
    **Antwort:** Ja. Wo keine Betriebsräte zu bestellen sind, haben Sie für eine offensichtlich wegen dieser Tätigkeit erfolgte Kündigung vier Wochen Zeit (§ 356 Abs 2 LAG). Im Arbeitsverfassungsgesetz für andere Betriebe gibt es diese Regel nicht. -/
theorem frage_anfechtung_ohne_betriebsrat :
    Kuendigungsanfechtung.lag_anfechtungOhneErrichtungspflicht .ja ⟨2027, 6, 7⟩ ⟨2027, 7, 5⟩ = .ja := by decide +kernel

/-- **Frage:** Ich war bei meiner Einstellung in einem Weinbaubetrieb in Österreich schon 52 Jahre alt und arbeite seit eineinhalb Jahren dort. Zählt bei der Kündigung mein höheres Alter besonders zu meinen Gunsten?
    **Antwort:** Nein. Bei Beschäftigten, die bei der Einstellung 50 Jahre alt waren, ist der besondere Altersschutz erst ab Vollendung des zweiten Beschäftigungsjahres zu berücksichtigen (§ 354 Abs 4 LAG). Danach gilt er auch für Sie. -/
theorem frage_altersschutz :
    Kuendigungsanfechtung.lag_altersschutz .ja true 1 = .nein ∧ Kuendigungsanfechtung.lag_altersschutz .ja true 2 = .ja := by decide

/-- **Frage:** Ich will mich mit meinem Arbeitgeber in Österreich, einem Gartenbaubetrieb mit Betriebsrat, einvernehmlich trennen und habe vorher nachweislich eine Beratung mit dem Betriebsrat verlangt. Darf er noch am selben Tag mit mir unterschreiben?
    **Antwort:** Nein. Nach Ihrem Verlangen ist zwei Arbeitstage lang keine wirksame einvernehmliche Auflösung möglich (§ 353 Abs 1 LAG). -/
theorem frage_einvernehmlich_sperre :
    PersonelleMitwirkung.lag_einvernehmlichGesperrt PersonelleMitwirkung.lag_montagBisFreitag true true ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ = true := by
  decide +kernel

/-! ## Besonderer Schutz des Betriebsrats -/

/-- **Frage:** Ich war Betriebsrätin eines Forstbetriebs in Österreich und bin am 10. März 2028 aus dem Betriebsrat ausgeschieden, der Betrieb läuft weiter. Bin ich Anfang Juni 2028 noch besonders geschützt?
    **Antwort:** Ja. Der Schutz endet erst drei Monate nach dem Erlöschen Ihrer Mitgliedschaft (§ 367 Abs 3 LAG). Bis dahin braucht eine Kündigung grundsätzlich die vorherige Zustimmung des Gerichts. -/
theorem frage_br_schutz_nachlaufend :
    Betriebsratsschutz.lag_mitgliedSchutz ⟨2027, 1, 10⟩ (some ⟨2028, 3, 10⟩) false ⟨2032, 1, 9⟩ ⟨2028, 6, 5⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.LandarbeitKuendigungsschutz
