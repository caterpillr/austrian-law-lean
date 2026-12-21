import AustrianLawLean.UGB.OGBeteiligungAllaussagen

/-!
# Fragen: Nachschüsse in der offenen Gesellschaft

Beispielfragen an das Modul `UGB/OGBeteiligungAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OGNachschuss

open AustrianLawLean.UGB.OGAnmeldungBeteiligung
open AustrianLawLean.UGB.OGBeteiligungAllaussagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Die Gesellschafter einer offenen Gesellschaft beschließen mit Mehrheit Nachschüsse von 100 Euro; der Gesellschaftsvertrag sagt dazu nichts, ohne den Nachschuss
    wäre die Fortführung nicht möglich. Verteilen sich 100 Euro bei drei gleichen Kapitalanteilen immer ohne Rest?
    **Antwort:** Im Modell nein. Nach § 109 Abs 4 Satz 1 UGB verteilen sich die Nachschüsse „im Verhältnis ihrer Kapitalanteile“; der Text nennt keine Rundung. Rechnet man ganzzahlig in Cent
    und rundet ab (Lesart), bleiben bei drei gleichen Anteilen 1 Cent übrig (3 mal 33,33 Euro); bei `n` Gesellschaftern nie mehr als `n - 1` Cent (`nachschuss_rest_lt`), und
    nie wird mehr verteilt als beschlossen (`nachschuss_summe_le`). Annahme: Die Summe der Kapitalanteile ist größer als null. -/
theorem frage_rest :
    (nachschussVerteilung 10000 [1, 1, 1]).sum = 9999 ∧ 10000 < 9999 + 3 := by decide

/-- **Frage:** Die Mehrheit für den Nachschussbeschluss ist zustande gekommen; ob die Fortführung der Gesellschaft sonst nicht möglich wäre, ist offen. Besteht die Pflicht zum Nachschuss?
    **Antwort:** Offen, solange die Unmöglichkeit der Fortführung offen ist (`nachschusspflicht_offen_gdw`). Steht dagegen fest, dass die Fortführung auch ohne Nachschuss möglich ist,
    ist die Antwort Nein, auch wenn die Mehrheit offen wäre (`nachschusspflicht_nein_schlaegt_offen`). Annahme: Die Pflicht steht nicht im Gesellschaftsvertrag (Abs 3 als Grundregel; Lesart); die Stimmenmehrheit
    ist hier eingegeben, nicht gerechnet. -/
theorem frage_pflicht_offen :
    nachschusspflicht false .ja .offen = .offen ∧ nachschusspflicht false .offen .nein = .keine := by decide

/-- **Frage:** Ich habe dem Nachschussbeschluss nicht zugestimmt, aber den Nachschuss geleistet. Kann ich nach § 109 Abs 4 Satz 2 UGB austreten?
    **Antwort:** Nein, nicht nach Satz 2. Satz 2 gibt das Recht dem, der dem Beschluss nicht zugestimmt hat und den Nachschuss nicht leistet; wer geleistet hat, gehört nicht dazu
    (`austritt_gdw`). Das Modell gibt dafür `none` (‚Satz 2 gibt das Recht nicht‘), nicht ‚der Austritt ist ausgeschlossen‘: Ein Austrittsrecht aus einem anderen Grund ist hier nicht modelliert. -/
theorem frage_austritt_geleistet :
    austrittNachSatz2 false true .ja = none ∧ austrittNachSatz2 false false .ja = some .ja := by decide

end AustrianLawLean.Fragen.OGNachschuss
