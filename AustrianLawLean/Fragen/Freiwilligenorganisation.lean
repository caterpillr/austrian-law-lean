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

/-- **Frage:** Unser Verein klärt die Freiwilligen über die Rahmenbedingungen auf, stellt aber keinen Freiwilligenpass
    aus, obwohl er rechtzeitig verlangt wird. Können wir trotzdem gefördert werden?
    **Antwort:** Offen nach der seit 1. September 2023 geltenden Fassung (§ 3 Abs 3 FreiwG), weil sie nicht sagt, ob
    beide Ziffern zugleich nötig sind; bis 31. August 2023 lautete die Antwort Nein („nur dann“). Ein Anspruch auf
    Förderung besteht in keinem Fall (§ 2 Abs 3). -/
theorem frage_ohne_pass :
    foerderbedingungenAm ⟨2026, 1, 1⟩ true false = some .offen ∧
    foerderbedingungenAm ⟨2023, 8, 31⟩ true false = some .nein := by decide

/-- **Frage:** Ich habe am 26. April 2026 als Freiwillige aufgehört und am 1. Juni den Freiwilligenpass verlangt. Ist er
    am 27. Oktober 2026 noch rechtzeitig ausgestellt?
    **Antwort:** Ja: Die sechs Monate enden rechnerisch am 26. Oktober, dem Nationalfeiertag, und verschieben sich auf
    den 27. (Lesart: wird wie im Zivilrecht gerechnet). Ob der 28. Oktober noch genügt, ist offen, weil der Satz
    die Frist auch nur auf das Verlangen beziehen lässt. -/
theorem frage_pass_feiertag :
    passErfuellt kalender2026 ⟨2026, 4, 26⟩ (some ⟨2026, 6, 1⟩) (some ⟨2026, 10, 27⟩) = some .ja ∧
    passErfuellt kalender2026 ⟨2026, 4, 26⟩ (some ⟨2026, 6, 1⟩) (some ⟨2026, 10, 28⟩) = some .offen := by decide

/-- **Frage:** Wird der Staatspreis für freiwilliges Engagement noch jedes Jahr verliehen?
    **Antwort:** Offen: Seit 1. Oktober 2026 ordnet § 4 Abs 4 FreiwG die Verleihung ohne das Wort „jährlich“ an; bis
    30. September 2026 war sie jährlich vorgeschrieben. Ob sie tatsächlich jedes Jahr stattfindet, sagt das Gesetz
    nicht mehr. -/
theorem frage_staatspreis :
    staatspreisJaehrlich ⟨2026, 9, 30⟩ = some true ∧ staatspreisJaehrlich ⟨2026, 12, 25⟩ = some false := by decide

/-- **Frage:** Bekommt der Auslandsfreiwilligendienst weniger als drei Millionen Euro Bundeszuwendung im Jahr 2022?
    **Antwort:** Ja: Die damals geltende Fassung des § 27a Abs 1 nannte 1,2 Millionen Euro; drei Millionen stehen erst seit
    1. September 2023 im Text. -/
theorem frage_auslandsdienst_2022 :
    zuwendungCent .auslandsdienst ⟨2022, 6, 1⟩ = some 120000000 ∧
    zuwendungCent .auslandsdienst ⟨2026, 1, 1⟩ = some 300000000 := by decide

open FreiwG.Rat in
/-- **Frage:** Der Freiwilligenrat hat 20 Mitglieder, 10 sind anwesend. Reichen 5 Stimmen für einen Beschluss?
    **Antwort:** Nein, nötig ist die Mehrheit der Anwesenden, also 6 (§ 34 Abs 1 und 2 FreiwG). Annahme: alle wurden
    ordnungsgemäß eingeladen. -/
theorem frage_fuenf_stimmen :
    beschlossen true 20 10 5 = false ∧ beschlossen true 20 10 6 = true := by decide

open FreiwG.Rat in
/-- **Frage:** Werden die Mitglieder des Freiwilligenrats für fünf Jahre bestellt?
    **Antwort:** Nein, nicht mehr: Die Fassung bis 31. August 2023 sah fünf Jahre vor, die geltende nennt keine
    Funktionsdauer (§ 32 FreiwG). -/
theorem frage_fuenf_jahre :
    funktionsdauerJahre ⟨2023, 8, 31⟩ = some 5 ∧ funktionsdauerJahre ⟨2026, 1, 1⟩ = none := by decide

open FreiwG.Rat in
/-- **Frage:** Ich habe meine Enthebung aus dem Freiwilligenrat beantragt. Muss mich die Ministerin oder der Minister
    entheben?
    **Antwort:** Ja: Auf Antrag des Mitglieds ist zu entheben, unabhängig davon, ob etwas vorgeworfen wird
    (§ 32 Abs 5 Z 1 FreiwG). -/
theorem frage_eigene_enthebung :
    ({ eigenerAntrag := true, antragDerStelle := false, vernachlaessigung := .nein,
       voraussetzungenWeg := .nein } : Enthebungsgruende).zuEntheben ⟨2026, 1, 1⟩ = some .ja := by decide

open FreiwG.Fonds in
/-- **Frage:** Darf der Anerkennungsfonds meinem Verein auf Antrag Geld geben, wenn das Projekt das Engagement
    nachhaltig sichert?
    **Antwort:** Ja, soweit es um die Schranken der §§ 36 und 38 FreiwG geht; einen Anspruch darauf gibt es nicht (§ 38
    Abs 1), und die Richtlinien sind zusätzlich zu beachten. Annahmen: inländische juristische Person, gemeinnütziger
    Zweck, Beitrag zum Engagement, Nachweisbindung. -/
theorem frage_fonds_gewaehrung :
    ({ musterZuwendung with beitragZumEngagement := .ja }).gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .ja := by decide

open FreiwG.Fonds in
/-- **Frage:** Unser gefördertes Vorhaben verzögert sich ohne unser Verschulden. Fällt das unter den
    Rückzahlungsvorbehalt des Fonds?
    **Antwort:** Nein, eine unverschuldete Verspätung ist kein Grund nach § 39 Z 2 FreiwG; wird das Vorhaben gar nicht
    durchgeführt, dagegen schon (Lesart, siehe Dateikopf). -/
theorem frage_verspaetet :
    { musterVorfall with verspaetet := true, verschuldenVerspaetung := .nein }.klauselGrund = .nein ∧
    { musterVorfall with nichtDurchgefuehrt := true }.klauselGrund = .ja := by decide

open FreiwG.Fahrtkosten in
/-- **Frage:** Ich habe als Teilnehmer des Sozialjahres das KlimaTicket bekommen und trotzdem eine Fahrkarte gekauft.
    Muss der Bund sie mir ersetzen?
    **Antwort:** Nein: Mit der bundesweiten Netzkarte gilt der Ersatz der Fahrtkosten als abgegolten (§ 13a Abs 3
    FreiwG). -/
theorem frage_karte_und_fahrschein :
    bar ⟨2026, 3, 2⟩ true musterFahrt = some .nein := by decide

open FreiwG.Fahrtkosten in
/-- **Frage:** Ich war während des Sozialjahres krank. Verliere ich den Fahrtkostenersatz?
    **Antwort:** Nein, die Krankheit berührt den Anspruch nicht (§ 13a Abs 5 FreiwG). Annahme: die übrigen
    Voraussetzungen liegen vor. -/
theorem frage_krank :
    voraussetzungen ⟨2026, 3, 2⟩ { musterFahrt with krankOderFreigestellt := true } = some .ja := by decide

open FreiwG.Geltung in
/-- **Frage:** Galt die Regel, dass ein Friedensdienst bei einem Notstand im Inland fortgesetzt wird, auch im März
    2023?
    **Antwort:** Ja: Die Novelle 2023 setzte § 27 Z 2 rückwirkend ab 1. Jänner 2023 in Kraft (§ 46 Abs 15 FreiwG),
    nachdem die Regel Ende 2022 ausgelaufen war. -/
theorem frage_notstand_2023 : notstandsregelGilt ⟨2023, 3, 15⟩ = true := by decide

end AustrianLawLean.Fragen.Freiwilligenorganisation
