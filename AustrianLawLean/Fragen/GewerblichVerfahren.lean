import AustrianLawLean.GSVG.Verfahren
import AustrianLawLean.GSVG.Mitwirkung

/-!
# Fragen: Verfahren und Datenaustausch für Selbständige (GSVG)

Beispielfragen an die Module `GSVG/Verfahren.lean` und `GSVG/Mitwirkung.lean`. Wo der Text
schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichVerfahren

open AustrianLawLean.GSVG
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verfahren -/

/-- **Frage:** Sie sind in Österreich selbständig und streiten mit der Versicherung über Beiträge. Können Sie beim Bundesverwaltungsgericht beantragen, dass ein Senat entscheidet?
    **Antwort:** Nein. Den Senatsantrag, den Angestellte in bestimmten Versicherungssachen stellen können, gibt es für Sie nicht (§ 194 Z 5 GSVG). Ihre Beschwerde an das Gericht bleibt davon unberührt. -/
theorem frage_kein_senat :
    Verfahren.senatsantragMoeglich = nein ∧ ASVG.Verwaltungsverfahren410.senat true true = true ∧
    ASVG.Verwaltungsverfahren410.beschwerdeBvwg true true = true := by decide

/-- **Frage:** Ihre Erwerbsunfähigkeitspension wurde in Österreich abgelehnt, weil Sie noch arbeiten könnten. Wann können Sie sie neu beantragen?
    **Antwort:** Erst 18 Monate nach Rechtskraft, außer Sie bescheinigen glaubhaft, dass sich Ihr Zustand wesentlich geändert hat. Eine Ausnahme gilt nach der Rechtsprechung, wenn das Gesetz die Voraussetzungen der Pension inzwischen erleichtert hat. Die neueren Ausnahmen für Angestellte, etwa nach einer Feststellung des Arbeitsmarktservice, gelten für Sie nicht. -/
theorem frage_neuer_antrag :
    Verfahren.neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 9, 9⟩ nein false = ja ∧
    Verfahren.neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 9, 11⟩ nein false = nein ∧
    Verfahren.neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ ja false = nein ∧
    Verfahren.neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ nein true = nein := by
  decide +kernel

/-! ## Daten vom Finanzamt -/

/-- **Frage:** Sie haben in Österreich ein Gewerbe und vermieten nebenbei eine Wohnung. Erfährt Ihre Versicherung auch die Mieteinkünfte vom Finanzamt?
    **Antwort:** Ja. Wer mit Einkünften aus Gewerbebetrieb oder selbständiger Arbeit veranlagt wird, über den meldet das Finanzamt unaufgefordert alle Einkunftsarten, auch Vermietung und Kapitalvermögen (§ 229a GSVG). Ob Mieteinkünfte Ihre Beiträge erhöhen, ist eine andere Frage, die diese Regel nicht beantwortet. -/
theorem frage_daten_miete :
    Mitwirkung.mussUebermitteln229a false false true .vermietungVerpachtung = ja ∧
    Mitwirkung.mussUebermitteln229a false false true .kapitalvermoegen = ja := by decide

end AustrianLawLean.Fragen.GewerblichVerfahren
