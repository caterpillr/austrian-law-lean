import AustrianLawLean.OoeVaeKG.Teilzeit
import AustrianLawLean.OoeVaeKG.Adoption
import AustrianLawLean.OoeBeamteG.Teilzeit

/-!
# Fragen: Väter-Karenz und Teilzeit der Beamten des Landes Oberösterreich

Keine Rechtsauskunft. Siehe README.

Grundlage: Oö. Väter-Karenzgesetz (`OoeVaeKG.Teilzeit`, `OoeVaeKG.Adoption`, `OoeVaeKG.Karenz`) und für die Teilzeit daneben § 67 Oö.
Landesbeamtengesetz (`OoeBeamteG.Teilzeit`). Die Fragen gelten für Beamte im Dienst des Landes Oberösterreich, nicht für
Landeslehrer und nicht für Vertragsbedienstete.
-/

namespace AustrianLawLean.Fragen.OoeVaeterKarenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeVaeKG

/-- **Frage:** Sie sind Beamter des Landes Oberösterreich und Ihr Kind ist am 1. März 2027 geboren. Weder Sie noch die Mutter waren in Karenz,
und Sie möchten in Teilzeit arbeiten. Bis wann geht das?
    **Antwort:** Nach dem Väter-Karenzgesetz bis zum 28. Februar 2031, mit der Mutter gleichzeitig grundsätzlich nur bis zum 28. Februar
    2029 (§ 9 Abs 1 und 2 Oö. VKG). Daneben haben Sie nach § 67 Abs 2 Oö. LBG Anspruch auf Teilzeit bis zum 8. Geburtstag oder
    späteren Schuleintritt, außer wichtige dienstliche Gründe stehen entgegen. Ausmaß und Lage legt die Dienstbehörde unter Abwägung
    fest. -/
theorem frage_oo_teilzeit_ohne_karenz :
    Teilzeit.anspruchBisMonat false .alleinOderAbwechselnd 0 0 0 = some 48 ∧ Teilzeit.anspruchEnde ⟨2027, 3, 1⟩ 48 = some ⟨2031, 2, 28⟩ ∧
    Teilzeit.anspruchBisMonat false .gleichzeitig 0 0 0 = some 24 ∧ Teilzeit.anspruchEnde ⟨2027, 3, 1⟩ 24 = some ⟨2029, 2, 28⟩ ∧
    AustrianLawLean.OoeBeamteG.Teilzeit.anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2035, 2, 28⟩ none .nein .nein = .ja := by
  decide +kernel

/-- **Frage:** Sie sind Beamter des Landes Oberösterreich und Karenz gab es, bei Ihnen oder der Mutter, nur im ersten
Lebensjahr Ihres Kindes. Bis zu welchem Geburtstag
dürfen Sie dann in Teilzeit arbeiten, wenn Sie allein oder abwechselnd mit der Mutter Teilzeit nehmen?
    **Antwort:** Nach dem Väter-Karenzgesetz bis zum dritten Geburtstag; endete jede Karenz vor dem ersten Geburtstag, um die nicht
    genommenen Monate länger, ging sie darüber hinaus, kürzer (§ 9 Abs 3 und 4 Oö. VKG). Daneben haben Sie nach § 67 Abs 2 Oö. LBG
    Anspruch auf Teilzeit bis zum 8. Geburtstag oder späteren Schuleintritt, außer wichtige dienstliche Gründe stehen entgegen. -/
theorem frage_oo_teilzeit_nach_karenz :
    Teilzeit.anspruchBisMonat true .alleinOderAbwechselnd 0 0 0 = some 36 ∧
    Teilzeit.anspruchBisMonat true .alleinOderAbwechselnd 3 0 0 = some 39 ∧
    Teilzeit.anspruchBisMonat true .alleinOderAbwechselnd 0 2 0 = some 34 := by decide +kernel

/-- **Frage:** Sie sind Beamter des Landes Oberösterreich mit 40 Wochenstunden und möchten auf 16 Stunden reduzieren. Ihr Kind wird am 1. März 2030
drei Jahre alt. Geht das an diesem Tag noch?
    **Antwort:** Nach dem Väter-Karenzgesetz nicht: Weniger als die halbe Zeit ist nur bis zum 36. Lebensmonat erlaubt, also bis 28.
    Februar 2030 (§ 9 Abs 1 und 1a Oö. VKG). Nach § 67 Abs 2 Oö. LBG können Sie aber eine Teilzeit fürs Kind beantragen; ein
    Mindestausmaß nennt das Gesetz nicht. Die Dienstbehörde wägt beim Ausmaß ab und darf aus wichtigen dienstlichen Gründen ablehnen. -/
theorem frage_oo_teilzeit_sechzehn_stunden :
    Teilzeit.ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ 2400 960 = some false ∧
    Teilzeit.ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2030, 2, 28⟩ 2400 960 = some true ∧
    Teilzeit.ausmassZulaessig ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ 2400 1200 = some true ∧
    AustrianLawLean.OoeBeamteG.Teilzeit.anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ none .nein .nein = .ja := by decide +kernel

/-- **Frage:** Sie und die Mutter Ihres Kindes sind beide beim Land Oberösterreich. Sie möchten beide auf 15 von 40 Stunden reduzieren.
Geht das gleichzeitig?
    **Antwort:** Nach dem Väter-Karenzgesetz nicht: Zusammen muss mindestens eine volle Wochendienstzeit übrig bleiben, hier 40
    Stunden, und 15 und 15 ergeben nur 30 (§ 9 Abs 7 Oö. VKG). Für eine Teilzeit fürs Kind nach § 67 Abs 2 Oö. LBG nennt das Gesetz
    keine solche Zusammenrechnung. -/
theorem frage_oo_teilzeit_beide_im_landesdienst :
    Teilzeit.zusammenDeckt true 2400 900 900 = false ∧ Teilzeit.zusammenDeckt true 2400 1200 1200 = true ∧
    AustrianLawLean.OoeBeamteG.Teilzeit.anspruch .eigenes ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ none .nein .nein = .ja := by decide +kernel

/-- **Frage:** Ihre Dienstbehörde in Oberösterreich möchte Ihre Teilzeit nach dem Väter-Karenzgesetz ablehnen, weil Sie auf Ihrem jetzigen Arbeitsplatz nicht gebraucht
werden können. Auf einem anderen gleichwertigen Posten wäre Teilzeit aber möglich. Darf sie ablehnen?
    **Antwort:** Nein. Abgelehnt werden darf nur, wenn Sie weder auf dem bisherigen noch auf einem gleichwertigen anderen Arbeitsplatz
    verwendet werden könnten (§ 9 Abs 8 Oö. VKG). -/
theorem frage_oo_teilzeit_ablehnung :
    Teilzeit.ablehnungNichtAusgeschlossen .ja .nein = .nein := by decide +kernel

/-- **Frage:** Die Dienstbehörde in Oberösterreich lehnt Ihre Teilzeit nach dem Väter-Karenzgesetz am 8. April 2027 ab, die Meldung war am 1. April. Bis wann müssen Sie
sagen, ob Sie stattdessen Karenz nehmen?
    **Antwort:** Das ist offen, sicher rechtzeitig sind Sie bis 22. April. Das Gesetz sagt nicht, ab wann die weiteren zwei Wochen laufen;
    nach dem 29. April ist es jedenfalls zu spät (§ 9 Abs 6 Oö. VKG). -/
theorem frage_oo_nach_ablehnung :
    Teilzeit.nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨2027, 4, 22⟩ = some .ja ∧
    Teilzeit.nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨2027, 4, 26⟩ = some .offen ∧
    Teilzeit.nachAblehnung .art5 Fristende.kalender2026 ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ ⟨2027, 4, 30⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie sind Beamter des Landes Oberösterreich und nehmen ein Kind im Alter von 20 Monaten an Kindes statt an. Wie lange können Sie Karenz nehmen?
    **Antwort:** Das ist bis zu sechs Monate möglich, auch über den zweiten Geburtstag des Kindes hinaus, wenn die übrigen Voraussetzungen wie der
    gemeinsame Haushalt erfüllt sind (§ 5 Abs 4 Oö. VKG). -/
theorem frage_oo_adoption_zwanzig_monate :
    Adoption.karenzStufe ⟨2027, 3, 1⟩ ⟨2028, 11, 1⟩ = some .bisSechsMonate ∧
    Adoption.endeBeiBeginnMitUebernahme ⟨2027, 3, 1⟩ ⟨2028, 11, 1⟩ = some ⟨2029, 4, 30⟩ := by decide +kernel

/-- **Frage:** Gibt es in Oberösterreich eine Väter-Karenz, wenn Sie als Beamter ein fünfjähriges Kind in unentgeltliche Pflege nehmen, um
    es zu adoptieren?
    **Antwort:** Ja, sechs Monate aus Anlass der Übernahme in unentgeltliche Pflege, wenn die übrigen Voraussetzungen erfüllt sind. Ab dem siebten Geburtstag gibt
    es diesen Anspruch nicht mehr (§ 5 Abs 5 Oö. VKG). -/
theorem frage_oo_pflegekind_fuenf :
    Adoption.karenzStufe ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ = some .sechsMonate ∧ Adoption.karenzStufe ⟨2020, 3, 1⟩ ⟨2027, 3, 1⟩ = some .keiner := by
  decide +kernel

/-- **Frage:** Die Mutter Ihres Kindes muss für längere Zeit ins Krankenhaus und Sie sind Beamter in Oberösterreich. Bekommen Sie dann Karenz,
auch wenn Sie schon Ihre Karenz verbraucht haben?
    **Antwort:** Ja, wenn Sie mit dem Kind im gemeinsamen Haushalt leben, für die Dauer der Verhinderung, längstens bis zum zweiten
    Geburtstag, wenn die Mutter nicht selbst noch danach in Karenz ist. Dass Sie schon Karenz hatten, schadet nicht (§ 6 Oö. VKG). -/
theorem frage_oo_verhinderung_spital :
    Adoption.verhinderungsAnspruch ⟨.heilanstalt, .ja, .ja, true, true, true⟩ = .ja := by decide +kernel

/-- **Frage:** Sie sind als Beamter in Oberösterreich das ganze Jahr in Karenz und möchten daneben mehr als geringfügig arbeiten. Wie viele
Wochen sind höchstens möglich?
    **Antwort:** Das sind 13 Wochen im Kalenderjahr, also 91 Tage. Sind Sie nur einen Teil des Jahres in Karenz, wird entsprechend weniger
    bewilligt, und beantragen heißt nicht, dass Sie einen Anspruch haben (§ 8a Abs 2 Oö. VKG). -/
theorem frage_oo_beschaeftigung_karenz :
    Adoption.beschaeftigungNichtUeberAliquot 91 365 365 = some true ∧ Adoption.beschaeftigungNichtUeberAliquot 92 365 365 = some false := by
  decide +kernel

/-- **Frage:** Ihr Kündigungsschutz als provisorischer Beamter in Oberösterreich endet am 28. Jänner 2029. Kann man in den folgenden Monaten
schon die Definitivstellung verlangen?
    **Antwort:** Nein, erst nach Ablauf von vier Monaten, also nach dem 28. Mai 2029. Die Definitivstellung wirkt dann auf den Zeitpunkt zurück,
    zu dem sie ohne den Aufschub erfolgt wäre (§ 12 Abs 3 und 4 Oö. VKG). -/
theorem frage_oo_definitivstellung :
    Adoption.definitivstellungGesperrtBis ⟨2029, 1, 28⟩ = some ⟨2029, 5, 28⟩ := by decide +kernel

end AustrianLawLean.Fragen.OoeVaeterKarenz
