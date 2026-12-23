import AustrianLawLean.ABGB.AuslegungWortlaut

/-!
# Fragen: Eindeutiger Wortlaut

Beispielfragen an `ABGB.AuslegungWortlaut` (Issue #399). Die Antworten gelten im Modell und nur für die dort gelesenen
Rechtssätze. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AuslegungWortlaut

open ABGB.AuslegungWortlaut

/-- **Frage:** Der Wortlaut eines Gesetzes ist klar. Reicht das, damit ein Zivilgericht es nicht mehr nach seinem Zweck anders lesen darf?
    **Antwort:** Offen: Das hängt davon ab, welchem Satz der Rechtsprechung man folgt. Sicher ausgeschlossen ist die Korrektur nach dem Obersten
    Gerichtshof, wenn das Gesetz noch recht jung ist und auch die Erläuterungen zum Gesetz genau zum Wortlaut passen; ob der klare Wortlaut
    allein genügt, sagt dieser Satz nicht. Andere Sätze des Obersten Gerichtshofs zeigen in beide Richtungen. Nächster Schritt: die
    Erläuterungen zur Bestimmung nachlesen und mit dem Wortlaut vergleichen. -/
theorem frage_wortlaut_allein :
    korrekturAusgeschlossen ⟨.offen, .ja, .offen, .nein⟩ = .offen ∧
    korrekturAusgeschlossen ⟨.ja, .ja, .ja, .nein⟩ = .ja := by
  decide

/-- **Frage:** Wörtlich gelesen bliebe eine Bestimmung ohne jeden Anwendungsfall, und die Erläuterungen stützen den Wortlaut nicht.
    Muss ein Zivilgericht trotzdem beim klaren Wortlaut stehen bleiben?
    **Antwort:** Nein, so liest es das Modell: Nach dem Obersten Gerichtshof darf man dann bei der wörtlichen Auslegung nicht stehen bleiben.
    Von einem klaren Wortlaut spricht dieser Satz allerdings nicht. Der Verwaltungsgerichtshof sieht bei klarem Wortlaut grundsätzlich keinen Raum
    für andere Methoden; die Regel, die das Modell daraus für alle Rechtsbereiche bildet, käme hier zum anderen Ergebnis. Nächster Schritt:
    prüfen, ob wirklich kein Fall bleibt, auf den die Bestimmung wörtlich passt. -/
theorem frage_sinnlose_bestimmung :
    korrekturAusgeschlossen ⟨.offen, .ja, .nein, .ja⟩ = .nein := by
  decide

/-- **Frage:** Ein Verwaltungsgesetz ist nach seinem Wortlaut klar und eindeutig. Darf man es dann noch nach anderen Methoden weiter auslegen?
    **Antwort:** Nein, grundsätzlich nicht (Verwaltungsgerichtshof, ECLI:AT:VWGH:2022:RO2018080001.J03). ‚Grundsätzlich‘ lässt Ausnahmen zu,
    die das Modell nicht kennt. Nächster Schritt: in einer Beschwerde darlegen, warum der Wortlaut eben nicht eindeutig ist. -/
theorem frage_vwgh :
    vwghKeinRaum .ja = .ja := by
  decide

/-- **Frage:** Ein Wortlaut ist eindeutig. Darf man trotzdem über ihn hinaus argumentieren?
    **Antwort:** Offen: Das hängt davon ab, ob der wörtliche Sinn zu offenbaren Widersprüchen in der Rechtsordnung führt, dem Konsens der
    Rechtsgemeinschaft widerspricht oder der Natur der Sache zuwiderläuft. Nur wenn nichts davon zutrifft, gilt der Satz des Obersten
    Gerichtshofs nicht, der Wortlaut sei keine unübersteigbare Grenze. Ob eine Analogie zulässig ist, ist damit nicht beantwortet. Nächster
    Schritt: die drei Punkte am Fall durchgehen. -/
theorem frage_grenze_der_argumentation :
    keineGrenze ⟨.offen, .offen, .offen⟩ = .offen ∧ keineGrenze ⟨.ja, .offen, .offen⟩ = .ja ∧
    keineGrenze ⟨.nein, .nein, .nein⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.AuslegungWortlaut
