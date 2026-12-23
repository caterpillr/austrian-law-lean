import AustrianLawLean.ABGB.AuslegungWortlaut

/-!
# Fragen: Eindeutiger Wortlaut

Beispielfragen an `ABGB.AuslegungWortlaut` (Issue #399). Die Antworten gelten im Modell und nur für die dort gelesenen
Rechtssätze. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AuslegungWortlaut

open ABGB.AuslegungWortlaut

/-- **Frage:** Der Wortlaut eines Gesetzes ist klar. Genügt das allein, damit nach der Rechtsprechung des OGH eine
    ‚korrigierende‘ Auslegung nach dem Zweck ausgeschlossen ist?
    **Antwort:** Offen, soweit es um die gelesenen Rechtssätze geht: RS0008768 schließt die Korrektur aus, wenn außerdem das
    Gesetz relativ jung ist und die Materialien mit dem Wortlaut vollkommen übereinstimmen; ob der Wortlaut allein genügt, sagt er nicht. Die allgemeinen Rechtssätze zum klaren
    Wortlaut zeigen in beide Richtungen (RS0031382, RS0008788; siehe `ABGB.AuslegungWortlaut`) und sind hier nicht abgebildet. -/
theorem frage_wortlaut_allein :
    korrekturAusgeschlossen ⟨.offen, .ja, .offen, .nein⟩ = .offen ∧
    korrekturAusgeschlossen ⟨.ja, .ja, .ja, .nein⟩ = .ja := by
  decide

/-- **Frage:** Wörtlich gelesen bliebe eine Bestimmung des Gesetzes ohne jedes Anwendungsgebiet. Die Materialien decken den
    Wortlaut nicht. Bleibt ein Zivilgericht trotzdem beim klaren Wortlaut stehen?
    **Antwort:** Nein, in der Lesart des Modells: Nach OGH RS0010053 darf bei der wörtlichen Auslegung dann nicht stehengeblieben werden;
    von einem klaren Wortlaut und von einer Korrektur spricht der Rechtssatz selbst nicht. -/
theorem frage_sinnlose_bestimmung :
    korrekturAusgeschlossen ⟨.offen, .ja, .nein, .ja⟩ = .nein := by
  decide

/-- **Frage:** Ein Verwaltungsgesetz ist nach seinem Wortlaut klar und eindeutig. Ist nach dem Verwaltungsgerichtshof noch Raum
    für eine weitergehende Auslegung nach anderen Methoden?
    **Antwort:** Nein, grundsätzlich nicht (VwGH, ECLI:AT:VWGH:2022:RO2018080001.J03). ‚Grundsätzlich‘ lässt Ausnahmen offen, die
    das Modell nicht kennt. -/
theorem frage_vwgh :
    vwghKeinRaum .ja = .ja := by
  decide

/-- **Frage:** Ein Wortlaut ist eindeutig. Gilt dann der Satz des OGH, er sei keine unübersteigbare Grenze juristischer
    Argumentation?
    **Antwort:** Offen ohne Wertung: RS0008765 sagt es, nach dem Beisatz T2 gilt das aber nicht, wenn der Wortlaut keine
    offenbaren Wertungswidersprüche provoziert, mit dem Wertungskonsens nicht unvereinbar ist und der Natur der Sache nicht
    zuwiderläuft. Ob eine Analogie zulässig ist, ist damit nicht beantwortet. -/
theorem frage_grenze_der_argumentation :
    keineGrenze ⟨.offen, .offen, .offen⟩ = .offen ∧ keineGrenze ⟨.ja, .offen, .offen⟩ = .ja ∧
    keineGrenze ⟨.nein, .nein, .nein⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.AuslegungWortlaut
