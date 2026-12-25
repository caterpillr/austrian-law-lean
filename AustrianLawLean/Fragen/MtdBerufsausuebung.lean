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

/-- **Frage:** Sie sind freiberuflich als Physiotherapeutin tätig und haben in Österreich zwei Praxen, so wie schon am
31. August 2024. Dürfen Sie eine dritte eröffnen?
**Antwort:** Nein. Freiberuflich Tätige dürfen höchstens zwei Berufssitze in Österreich haben. -/
theorem frage_dritte_praxis : Ausuebung.sitzeZulaessig ⟨2026, 12, 25⟩ ⟨2, 2, 1, false⟩ = some false := by decide +kernel

/-- **Frage:** Sie hatten schon am 31. August 2024 drei Praxen. Dürfen Sie alle drei weiterführen?
**Antwort:** Ja. Wer damals mehr als zwei Berufssitze hatte, darf diese behalten. Eine zusätzliche neue Praxis ist damit
wohl nicht erlaubt. -/
theorem frage_bestand : Ausuebung.sitzeZulaessig ⟨2026, 12, 25⟩ ⟨3, 3, 0, false⟩ = some true ∧
    Ausuebung.sitzeZulaessig ⟨2026, 12, 25⟩ ⟨3, 3, 1, false⟩ = some false := by decide +kernel

/-- **Frage:** Sie sind freiberuflich als Diätologin tätig. Dürfen Sie damit werben, dass Sie besser seien als die
Kollegin nebenan?
**Antwort:** Nein. Vergleichende Werbung ist bei freiberuflicher Berufsausübung verboten. -/
theorem frage_werbung : Ausuebung.werbungVerboten true ⟨.offen, .ja, .offen, .offen⟩ = some .ja := by decide

/-- **Frage:** Sie erzählen als Ergotherapeut beim Abendessen von der Krankheit einer Klientin, ohne dass sie Sie davon
entbunden hat. Verletzen Sie Ihre Verschwiegenheitspflicht?
**Antwort:** Ja. Die Verschwiegenheit erfasst alles, was Ihnen im Beruf anvertraut oder bekannt wurde. Ein Plaudern beim
Essen ist durch keinen der gesetzlichen Gründe gedeckt. -/
theorem frage_geheimnis : Ausuebung.verletztVerschwiegenheit ⟨false, .nein, .nein, .nein, .nein⟩ = .ja := by decide

/-- **Frage:** Sie haben Klinische Linguistik studiert und arbeiten seit 1. Jänner 2025 in einem Krankenhaus unter Anordnung
und Aufsicht in der Logopädie, ohne Berufsberechtigung. Gilt Ihre Ausnahme auch noch im Februar 2035?
**Antwort:** Nein. Die Ausnahme läuft mit Ablauf des 1. Jänner 2035 aus. -/
theorem frage_logopaedie : Ausuebung.logopaedieAusgenommen ⟨2035, 2, 1⟩ Ausuebung.musterLogopaedie = some false := by decide +kernel

/-- **Frage:** Ihre ausländische Ausbildung in Physiotherapie unterscheidet sich wesentlich von der österreichischen, und Ihre
Qualifikation liegt über den Stufen a und b der EU-Richtlinie. Können Sie zwischen Lehrgang und Prüfung wählen?
**Antwort:** Ja. Die Wahl zwischen dem Anpassungslehrgang und der Eignungsprüfung steht Ihnen zu. -/
theorem frage_wahl : Anerkennung.ausgleich .ja .hoeher = .bedingung ⟨true, false⟩ := by decide

/-- **Frage:** Sie haben die Eignungsprüfung zweimal nicht bestanden. Dürfen Sie noch einmal antreten?
**Antwort:** Ja. Die Prüfung darf höchstens zweimal wiederholt werden, ein dritter Antritt ist also noch möglich. -/
theorem frage_antritt : Anerkennung.antrittZulaessig 2 = true := by decide

/-- **Frage:** Ihre Anerkennung als Biomedizinische Analytikerin vom 2. März 2026 steht unter der Bedingung eines
Anpassungslehrgangs. Dürfen Sie deshalb noch im April 2028 in der Laborassistenz arbeiten?
**Antwort:** Nein. Dieses Recht gilt nur zwei Jahre ab dem Anerkennungsbescheid und kann nicht verlängert werden. -/
theorem frage_laborassistenz :
    Anerkennung.assistenzAm .biomedizinischeAnalytik true ⟨2026, 3, 2⟩ ⟨2028, 4, 1⟩ .labor = some false := by decide +kernel

/-- **Frage:** Sie sind EWR-Bürgerin, in Deutschland rechtmäßig als Logopädin niedergelassen und haben die nötige
Ausbildung. Am 2. März 2026 haben Sie Ihre Meldung für vorübergehende Arbeit in Österreich vollständig eingebracht und bis
1. Juni nichts gehört. Dürfen Sie beginnen?
**Antwort:** Ja. Ergeht keine Entscheidung, dürfen Sie nach Ablauf der gesetzlichen Fristen beginnen. Die längste Frist
von zwei Monaten ist dann vorbei. -/
theorem frage_dienstleistung :
    Dienstleistung.darfAufgenommenWerden ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ .keine = some .ja := by decide +kernel

end AustrianLawLean.Fragen.MtdBerufsausuebung
