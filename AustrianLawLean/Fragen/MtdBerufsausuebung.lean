import AustrianLawLean.MTDG.Ausuebung
import AustrianLawLean.MTDG.Dienstleistung

/-!
# Fragen: Berufsausübung und Anerkennung in den MTD-Berufen

Beispielfragen an die Module `MTDG.Ausuebung`, `MTDG.Anerkennung` und `MTDG.Dienstleistung` (MTD-Gesetz 2024). Stand der Vorschriften:
25. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MtdBerufsausuebung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.MTDG

/-- **Frage:** Sie sind freiberuflich als Physiotherapeutin tätig und möchten neben zwei Praxen in Österreich eine dritte
    eröffnen. Damals, am 31. August 2024, hatten Sie zwei. Geht das?
    **Antwort:** Nein. Freiberufliche Angehörige eines MTD-Berufs haben höchstens zwei Berufssitze in Österreich
    (§ 30 Abs 2 MTD-Gesetz 2024). -/
theorem frage_dritte_praxis : Ausuebung.sitzeZulaessig ⟨2026, 12, 25⟩ ⟨2, 2, 1, false⟩ = some false := by decide +kernel

/-- **Frage:** Sie hatten schon am 31. August 2024 drei Praxen. Dürfen Sie alle drei weiterführen?
    **Antwort:** Ja. Wer damals mehr als zwei Berufssitze hatte, darf diese behalten (§ 59 Abs 4 MTD-Gesetz 2024). Eine
    neue dürfen Sie dafür nicht zusätzlich eröffnen (Lesart des Modells). -/
theorem frage_bestand : Ausuebung.sitzeZulaessig ⟨2026, 12, 25⟩ ⟨3, 3, 0, false⟩ = some true ∧
    Ausuebung.sitzeZulaessig ⟨2026, 12, 25⟩ ⟨3, 3, 1, false⟩ = some false := by decide +kernel

/-- **Frage:** Darf eine Diätologin in ihrer Praxis mit dem Vergleich werben, sie sei besser als die Kollegin nebenan?
    **Antwort:** Nein. Vergleichende Werbung im Zusammenhang mit der freiberuflichen Ausübung ist verboten (§ 39 Abs 1
    MTD-Gesetz 2024). Angenommen ist, dass die Aussage wirklich vergleichend ist. -/
theorem frage_werbung : Ausuebung.werbungVerboten true ⟨.offen, .ja, .offen, .offen⟩ = some .ja := by decide

/-- **Frage:** Ein Ergotherapeut erzählt ohne Entbindung und ohne einen anderen gesetzlichen Grund beim Abendessen
    von der Krankheit einer Klientin. Verletzt er seine Verschwiegenheit?
    **Antwort:** Ja. Die Verschwiegenheit erfasst alles, was ihm im Beruf anvertraut oder bekannt wurde; keine der
    Ausnahmen greift, und die Auskunft ist auch nicht gegenüber anderen Behandelnden geboten (§ 36 MTD-Gesetz 2024). -/
theorem frage_geheimnis : Ausuebung.verletztVerschwiegenheit ⟨false, .nein, .nein, .nein, .nein⟩ = .ja := by decide

/-- **Frage:** Sie haben Klinische Linguistik studiert und arbeiten seit Jänner 2025 in einem Krankenhaus unter Anordnung und
    Aufsicht in der Logopädie. Gilt Ihre Ausnahme auch noch im Februar 2035?
    **Antwort:** Nein. Die Ausnahme tritt mit Ablauf des 1. Jänner 2035 außer Kraft (§ 60 Abs 5 MTD-Gesetz 2024). -/
theorem frage_logopaedie : Ausuebung.logopaedieAusgenommen ⟨2035, 2, 1⟩ Ausuebung.musterLogopaedie = some false := by decide +kernel

/-- **Frage:** Ihre ausländische Ausbildung in Physiotherapie unterscheidet sich wesentlich von der österreichischen. Ihre
    Qualifikation liegt höher als Art 11 lit a und lit b der Richtlinie 2005/36/EG. Können Sie wählen, ob Sie einen Lehrgang oder
    eine Prüfung machen?
    **Antwort:** Ja. Außer bei einer Qualifikation nach lit b steht Ihnen die Wahl zu (§ 44 Abs 4 MTD-Gesetz 2024). Bei lit a
    kann die Behörde auch beides verlangen. -/
theorem frage_wahl : Anerkennung.ausgleich .ja .hoeher = .bedingung ⟨true, false⟩ := by decide

/-- **Frage:** Sie haben die Eignungsprüfung zweimal nicht bestanden. Dürfen Sie noch einmal antreten?
    **Antwort:** Ja. Die Prüfung darf höchstens zweimal wiederholt werden, ein dritter Antritt ist also noch möglich (§ 47
    Abs 1 MTD-Gesetz 2024). -/
theorem frage_antritt : Anerkennung.antrittZulaessig 2 = true := by decide

/-- **Frage:** Ihre Anerkennung als Biomedizinische Analytikerin vom 2. März 2026 steht unter der Bedingung eines
    Anpassungslehrgangs. Dürfen Sie allein deshalb noch im April 2028 in der Laborassistenz arbeiten?
    **Antwort:** Nein. Diese Berechtigung gilt nur zwei Jahre ab dem Anerkennungsbescheid und ist nicht verlängerbar
    (§ 44 Abs 12 MTD-Gesetz 2024). Eine andere Berechtigung, etwa nach dem MABG, ist nicht geprüft. -/
theorem frage_laborassistenz :
    Anerkennung.assistenzAm .biomedizinischeAnalytik true ⟨2026, 3, 2⟩ ⟨2028, 4, 1⟩ .labor = some false := by decide +kernel

/-- **Frage:** Sie wollen aus Deutschland vorübergehend in Österreich als Logopädin arbeiten, haben am 2. März 2026 die
    vollständige Meldung eingebracht und bis 1. Juni 2026 nichts gehört. Angenommen ist, dass Sie EWR-Staatsbürgerin sind, in
    Deutschland rechtmäßig niedergelassen und Ihr Nachweis die Anforderungen des § 44 erfüllt. Dürfen Sie beginnen?
    **Antwort:** Ja. Ohne Entscheidung darf nach Ablauf der Fristen begonnen werden (§ 50 Abs 7 MTD-Gesetz 2024); die
    Entscheidungsfrist von zwei Monaten ist dann um. Angenommen ist, dass keine negative Entscheidung ergangen ist. -/
theorem frage_dienstleistung :
    Dienstleistung.darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ .keine = some .ja := by decide +kernel

end AustrianLawLean.Fragen.MtdBerufsausuebung
