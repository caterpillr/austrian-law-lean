import AustrianLawLean.FreiwG.Organisation
import AustrianLawLean.FreiwG.Rat
import AustrianLawLean.FreiwG.Fonds
import AustrianLawLean.FreiwG.Fahrtkosten
import AustrianLawLean.FreiwG.Geltung

/-!
# Fragen: Freiwilligenorganisationen, Freiwilligenrat, Fonds und Fahrtkosten

Beispielfragen an die Module zum Freiwilligengesetz (`FreiwG/Organisation.lean`, `FreiwG/Rat.lean`,
`FreiwG/Fonds.lean`, `FreiwG/Fahrtkosten.lean`, `FreiwG/Geltung.lean`). Die Antworten gelten im Modell und für die
angegebenen Tage (siehe Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Freiwilligenorganisation

open Grundlagen Grundlagen.Wertung Grundlagen.Fristende
open FreiwG.Organisation

/-- **Frage:** Ihr Verein klärt die Freiwilligen über die Rahmenbedingungen auf. Den verlangten Freiwilligenpass stellt er
    aber nicht aus. Kann er trotzdem gefördert werden?
    **Antwort:** Nein, beides ist nötig. Die Erläuterungen zur Novelle 2023 sagen, dass der Text dabei nur neu formuliert wurde.
    Ein Anspruch auf Förderung besteht ohnehin nicht. -/
theorem frage_ohne_pass :
    foerderbedingungenAm ⟨2026, 1, 1⟩ true false = some .nein ∧
    foerderbedingungenAm ⟨2023, 8, 31⟩ true false = some .nein := by decide

/-- **Frage:** Sie haben am 26. April 2026 Ihre freiwillige Tätigkeit beendet und am 1. Juni den Freiwilligenpass verlangt. Ist er am
    27. Oktober 2026 noch rechtzeitig ausgestellt?
    **Antwort:** Ja. Die sechs Monate enden am Nationalfeiertag und verschieben sich auf den 27. Oktober, wenn man wie im Zivilrecht
    rechnet. Ob der 28. Oktober noch genügt, ist offen, weil man die sechs Monate auch so lesen kann, dass nur das Verlangen in diese
    Zeit fallen muss. -/
theorem frage_pass_feiertag :
    passErfuellt kalender2026 ⟨2026, 4, 26⟩ (some ⟨2026, 6, 1⟩) (some ⟨2026, 10, 27⟩) = some .ja ∧
    passErfuellt kalender2026 ⟨2026, 4, 26⟩ (some ⟨2026, 6, 1⟩) (some ⟨2026, 10, 28⟩) = some .offen := by decide

/-- **Frage:** Sie interessieren sich für den Staatspreis für freiwilliges Engagement. Wird er noch jedes Jahr verliehen?
    **Antwort:** Offen. Das Gesetz sah bis 30. September 2026 eine jährliche Verleihung vor. Seither fehlt das Wort „jährlich“. Ob der
    Preis trotzdem jedes Jahr vergeben wird, sagt das Gesetz nicht. -/
theorem frage_staatspreis :
    staatspreisJaehrlich ⟨2026, 9, 30⟩ = some true ∧ staatspreisJaehrlich ⟨2026, 12, 25⟩ = some false := by decide

/-- **Frage:** Sie fragen nach dem Geld für den Freiwilligendienst im Ausland. Sah das Gesetz 2022 weniger als drei Millionen Euro im
    Jahr vor?
    **Antwort:** Ja. Damals standen 1,2 Millionen Euro im Gesetz. Drei Millionen standen dort ab dem 1. September 2023. 2027 und 2028
    sind es 3,45 Millionen, ab 2029 sind es 3,9 Millionen. -/
theorem frage_auslandsdienst_2022 :
    zuwendungCent .auslandsdienst ⟨2022, 6, 1⟩ none = some 120000000 ∧
    zuwendungCent .auslandsdienst ⟨2026, 1, 1⟩ none = some 300000000 ∧
    zuwendungCent .auslandsdienst ⟨2029, 1, 1⟩ none = some 390000000 ∧
    zuwendungCent .auslandsdienst ⟨2027, 1, 1⟩ none = some 345000000 := by decide

open FreiwG.Rat in
/-- **Frage:** Der Freiwilligenrat hat 20 Mitglieder, 10 sind anwesend. Sie brauchen einen Beschluss: Reichen 5 Stimmen?
    **Antwort:** Nein, nötig sind 6. Es zählt die Mehrheit der Anwesenden. Alle Mitglieder müssen ordnungsgemäß eingeladen worden
    sein. -/
theorem frage_fuenf_stimmen :
    beschlossen true 20 10 5 = false ∧ beschlossen true 20 10 6 = true := by decide

open FreiwG.Rat in
/-- **Frage:** Sie werden in den Freiwilligenrat bestellt. Gilt die Bestellung für fünf Jahre?
    **Antwort:** Nein, seit dem 1. September 2023 nennt das Gesetz keine Dauer. Davor waren es fünf Jahre. -/
theorem frage_fuenf_jahre_freiwilligenrat :
    funktionsdauerJahre ⟨2023, 8, 31⟩ = some 5 ∧ funktionsdauerJahre ⟨2026, 1, 1⟩ = none := by decide

open FreiwG.Rat in
/-- **Frage:** Sie beantragen Ihre Enthebung aus dem Freiwilligenrat. Muss die zuständige Ministerin oder der Minister Sie entheben?
    **Antwort:** Ja, auf Ihren eigenen Antrag sind Sie zu entheben. Ein Grund oder ein Vorwurf ist dafür nicht nötig. -/
theorem frage_eigene_enthebung :
    ({ eigenerAntrag := true, antragDerStelle := false, vernachlaessigung := .nein,
       voraussetzungenWeg := .nein } : Enthebungsgruende).zuEntheben ⟨2026, 1, 1⟩ = some .ja := by decide

open FreiwG.Fonds in
/-- **Frage:** Ihr Verein beantragt Geld aus dem Anerkennungsfonds für ein Projekt, das das freiwillige Engagement nachhaltig sichert.
    Darf der Fonds es geben?
    **Antwort:** Ja, wenn der Verein im Inland sitzt, gemeinnützige Zwecke verfolgt und die Verwendung nachweisen muss. Die
    Richtlinien des Fonds gelten zusätzlich. Einen Anspruch auf das Geld haben Sie nicht. -/
theorem frage_fonds_gewaehrung :
    ({ musterZuwendung with beitragZumEngagement := .ja }).gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .ja := by decide

open FreiwG.Fonds in
/-- **Frage:** Ihr Vorhaben wird vom Anerkennungsfonds gefördert und verzögert sich ohne Ihr Verschulden. Müssen Sie deshalb
    zurückzahlen?
    **Antwort:** Nein, eine unverschuldete Verspätung ist kein Grund dafür. Wird das Vorhaben gar nicht durchgeführt, ist es anders. -/
theorem frage_verspaetet :
    { musterVorfall with verspaetet := true, verschuldenVerspaetung := .nein }.klauselGrund = .nein ∧
    { musterVorfall with nichtDurchgefuehrt := true }.klauselGrund = .ja := by decide

open FreiwG.Fahrtkosten in
/-- **Frage:** Sie machen ein Freiwilliges Sozialjahr, haben das KlimaTicket bekommen und trotzdem eine Fahrkarte gekauft. Muss der Bund
    sie Ihnen ersetzen?
    **Antwort:** Nein. Mit der bundesweiten Netzkarte gelten die Fahrtkosten als abgegolten. -/
theorem frage_karte_und_fahrschein :
    bar ⟨2026, 3, 2⟩ true musterFahrt = some .nein := by decide

open FreiwG.Fahrtkosten in
/-- **Frage:** Sie waren während Ihres Freiwilligen Sozialjahres krank. Verlieren Sie den Ersatz der Fahrtkosten?
    **Antwort:** Nein, eine Krankheit ändert am Anspruch nichts. Die übrigen Voraussetzungen müssen vorliegen. -/
theorem frage_krank :
    voraussetzungen ⟨2026, 3, 2⟩ { musterFahrt with krankOderFreigestellt := true } = some .ja := by decide

open FreiwG.Geltung in
/-- **Frage:** Sie leisten einen Friedensdienst und im Inland tritt ein Notstand ein. Galt im März 2023 die Regel, dass Ihr Dienst
    fortgesetzt wird?
    **Antwort:** Ja. Die Regel war Ende 2022 ausgelaufen. Die Novelle 2023 setzte sie rückwirkend ab dem 1. Jänner 2023 in Kraft. -/
theorem frage_notstand_2023 : notstandsregelGilt ⟨2023, 3, 15⟩ = true := by decide

end AustrianLawLean.Fragen.Freiwilligenorganisation
