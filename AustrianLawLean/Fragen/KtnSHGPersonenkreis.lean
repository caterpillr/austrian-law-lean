import AustrianLawLean.KtnSHG.Personenkreis

/-!
# Fragen: Wer in Kärnten Sozialhilfe bekommen kann (§ 6 K-SHG 2021)

Beispielfragen zu den Ausnahmen beim persönlichen Kreis. Die Antworten gelten für Fälle in Kärnten im Jahr 2026; Wertungen (Härte,
Gewaltbedrohung, medizinische Notwendigkeit) sind als gegeben angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnSHGPersonenkreis

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG
open AustrianLawLean.KtnSHG.Personenkreis

/-- **Frage:** Sie sind in Kärnten Asylwerberin, rechtmäßig im Land und vor Gewalt bedroht. Kann Ihnen das Land eine vorübergehende
    Wohnmöglichkeit nach dem Sozialhilfegesetz geben?
    **Antwort:** Ja, im Einzelfall, wenn das nötig ist, um die Gewaltbedrohung zu verhindern. Einen Anspruch darauf haben Sie nicht.
    Geld für den Lebensunterhalt bekommen Sie auf diesem Weg nicht (§ 6 Abs 7 K-SHG 2021). -/
theorem frage_gewaltschutz_asylwerberin :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen18bis20 { Anspruch.musterFremd 12 with status := .asylwerber } musterKtn musterOhne ja
      = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 { Anspruch.musterFremd 12 with status := .asylwerber } musterKtn musterOhne ja
      = some nein := by decide

/-- **Frage:** Sie bekommen in Kärnten Kurzzeitpflege. Schließt Sie das von der Sozialhilfe aus?
    **Antwort:** Nein. Kurzzeitpflege und Übergangspflege schließen Sie nicht aus, andere Leistungen nach dem Kärntner Pflege- und
    Betreuungsgesetz dagegen schon (§ 6 Abs 5 Z 6 K-SHG 2021). Die übrigen Voraussetzungen müssen erfüllt sein. -/
theorem frage_kurzzeitpflege :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterKtn
      { musterOhne with pflegeParagraph9 := true } nein = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterKtn
      { musterOhne with pflegeAusserParagraph9 := true } nein = some nein := by decide

/-- **Frage:** Sie wohnen in Kärnten und gehen zur Suchtbehandlung in ein anderes Bundesland. Verlieren Sie deshalb die Sozialhilfe?
    **Antwort:** Nein, solange Ihr Hauptwohnsitz in Kärnten bleibt und die Behandlung medizinisch nötig und bewilligt oder notwendig
    ist (§ 6 Abs 6 K-SHG 2021). -/
theorem frage_behandlung_auswaerts :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger musterBehandlungAuswaerts musterOhne nein
      = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 Anspruch.musterStaatsbuerger
      { musterBehandlungAuswaerts with hauptwohnsitzKtn := false } musterOhne nein = some nein := by decide

/-- **Frage:** Sie leben seit einem Jahr in Kärnten, sind keine Österreicherin und brauchen Hilfe, um Gewalt zu entkommen. Kann Ihnen
    Geld für den Lebensunterhalt gewährt werden?
    **Antwort:** Ja, im Einzelfall und wenn Sie rechtmäßig in Österreich sind. Ein Rechtsanspruch ist das nicht (§ 6 Abs 7 und 8
    K-SHG 2021). -/
theorem frage_gewalt_lebensunterhalt :
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 (Anspruch.musterFremd 12) musterKtn musterOhne ja = some ja ∧
    persoenlich ⟨2026, 3, 1⟩ .paragraphen12bis17 { Anspruch.musterFremd 12 with rechtmaessig := false } musterKtn musterOhne ja
      = some nein := by decide

end AustrianLawLean.Fragen.KtnSHGPersonenkreis
