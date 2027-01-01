import AustrianLawLean.LAG.Arbeitsvertrag
import AustrianLawLean.LAG.Entgelt
import AustrianLawLean.LAG.Geltung
import AustrianLawLean.LAG.Schutz
import AustrianLawLean.LAG.Teilzeit

/-!
# Fragen: Arbeitsvertrag und Lohn in der Land- und Forstwirtschaft

Alltagsfragen aus der Arbeit auf Höfen, in Forstbetrieben und Gärtnereien in Österreich nach dem Landarbeitsgesetz 2021 (§§ 1 bis 33, 104 und 112 bis 115): Dienstschein, Probemonat, Vorschuss, Mehrarbeit bei Teilzeit, Zeugnis, Kündigung nach Lohnforderung, Mitarbeit von Familienangehörigen. Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `LAG/`. Für Angestellte in der Land- und Forstwirtschaft gelten andere Regeln. Kollektivverträge können günstiger sein. Helfen kann die Landarbeiterkammer Ihres Bundeslandes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitVertragUndLohn

open AustrianLawLean.Grundlagen

open LAG.Arbeitsvertrag in
/-- **Frage:** Ich helfe für zwei Monate bei der Ernte in Österreich mit, als Gelegenheitsarbeit. Muss mir der Betrieb einen Dienstschein geben? **Antwort:** Nein, bei Gelegenheitsarbeit bis höchstens zwei Monate nicht (§ 6 Abs 4 LAG). Dauert die Arbeit länger, müssen Sie einen Dienstschein bekommen. Ausgenommen ist, wenn Sie schon einen schriftlichen Vertrag mit allen Angaben haben. Die Regel gilt für Verträge ab dem 28. März 2024. -/
theorem frage_dienstschein_erntehilfe :
    dienstscheinPflicht ⟨2027, 7, 1⟩ false true 2 false = .entfaellt ∧ dienstscheinPflicht ⟨2027, 7, 1⟩ false true 3 false = .besteht ∧
    dienstscheinPflicht ⟨2027, 7, 1⟩ true true 3 false = .entfaellt := by decide

open LAG.Arbeitsvertrag in
/-- **Frage:** In meinem Vertrag für einen Hof in Österreich steht eine Probezeit von drei Monaten. Ist das erlaubt? **Antwort:** Nein, länger als ein Monat darf eine Probezeit nicht sein (§ 10 Abs 1 LAG). Innerhalb des Monats können beide Seiten jederzeit lösen. Beginnt die Arbeit am 1. März, ist eine Probezeit bis 31. März zulässig. -/
theorem frage_probezeit_drei_monate :
    probezeitZulaessig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .nein ∧ probezeitZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .ja ∧
    probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 20⟩ = .ja := by decide +kernel

open LAG.Entgelt in
/-- **Frage:** Ich arbeite in Österreich im Forst, werde nach Stunden bezahlt und brauche vor dem Zahltag Geld. Muss mir der Betrieb einen Vorschuss geben? **Antwort:** Ja, wenn Sie ihn verlangen (§ 14 Abs 4 LAG). Er gilt für jede Art der Entlohnung. Er entspricht der schon geleisteten Arbeit und Ihren Auslagen. Nach dem Zahltag geht es nicht mehr um einen Vorschuss, sondern um den Lohn selbst. -/
theorem frage_vorschuss_stundenlohn :
    vorschussCent true false 60000 2000 = some 62000 ∧ vorschussCent false false 60000 2000 = none ∧ vorschussCent true true 60000 2000 = none := by decide

open LAG.Entgelt in
/-- **Frage:** Ich höre auf einem Gutsbetrieb in Österreich ohne wichtigen Grund von einem Tag auf den anderen auf. Bekomme ich den Anteil am Weihnachtsgeld? **Antwort:** Nein, wer ohne wichtigen Grund vorzeitig austritt, verliert den Anteil an den Sonderzahlungen (§ 18 Abs 2 LAG). Endet das Arbeitsverhältnis anders, gebührt er anteilig. Nach 182 von 365 Tagen wären es bei 3 000 Euro im Jahr 1 495,89 Euro. -/
theorem frage_sonderzahlung_austritt :
    sonderzahlungCent .austrittOhneGrund 300000 365 182 = some 0 ∧ sonderzahlungCent .anderes 300000 365 182 = some 149589 := by decide

open LAG.Teilzeit in
/-- **Frage:** Ich arbeite in Österreich in einer Gärtnerei in Teilzeit und mache eine zusätzliche Stunde. Bekomme ich einen Zuschlag? **Antwort:** Ja, grundsätzlich 25 Prozent (§ 30 Abs 5 LAG). Er fällt weg, wenn die Stunde innerhalb des Vierteljahres eins zu eins durch Zeitausgleich ausgeglichen wird. Hat der Kollektivvertrag eine Woche unter 40 Stunden und für die Differenz keinen oder weniger Zuschlag, gilt das auch für Teilzeit. Für Elternteilzeit ist der Zuschlag nicht eindeutig geregelt. -/
theorem frage_teilzeit_zuschlag_gaertnerei :
    zuschlagProzent false false none 0 = some 25 ∧ zuschlagProzent false true none 0 = some 0 ∧ ausgeglichenImQuartal ⟨2027, 5, 3⟩ ⟨2027, 6, 30⟩ true none = .ja ∧
    zuschlagProzent false false (some 0) 0 = some 0 ∧ zuschlagProzent true false none 0 = none := by decide +kernel

open LAG.Schutz in
/-- **Frage:** Mein Arbeitsverhältnis auf einem Hof in Österreich endet. Bekomme ich ein Zeugnis, ohne danach zu fragen? **Antwort:** Ja, der Betrieb muss bei Beendigung ein schriftliches Zeugnis über Dauer und Art der Arbeit ausstellen (§ 112 Abs 1 LAG). Er trägt dafür die Kosten. Ein Zwischenzeugnis während des Arbeitsverhältnisses bekommen Sie nur auf Verlangen und auf eigene Kosten. -/
theorem frage_zeugnis_ohne_verlangen :
    zeugnis true false = .bestehtKostenArbeitgeber ∧ zeugnis false true = .bestehtKostenArbeitnehmer ∧ zeugnis false false = .keines := by decide

open LAG.Schutz in
/-- **Frage:** Ich habe auf einem Hof in Österreich den mir zustehenden Lohn eingefordert und bin danach gekündigt worden. Darf der Betrieb das? **Antwort:** Nein, wenn die Kündigung die Antwort auf das Einfordern war (§ 113 LAG). Das gilt für den zwingenden Lohn aus Gesetz oder Kollektivvertrag und für Kündigungen ab dem 30. Dezember 2025. Ob die Kündigung damit unwirksam ist, sagt diese Bestimmung nicht. Für eine Anfechtung vor Gericht gelten kurze Fristen, lassen Sie sich deshalb sofort beraten. -/
theorem frage_kuendigung_nach_lohnforderung :
    verboten ⟨2027, 3, 1⟩ .zwingendesEntgelt .ja .ja = .ja ∧ verboten ⟨2027, 3, 1⟩ .zwingendesEntgelt .ja .nein = .nein ∧
    verboten ⟨2025, 12, 30⟩ .zwingendesEntgelt .ja .ja = .ja ∧ verboten ⟨2025, 12, 29⟩ .zwingendesEntgelt .ja .ja = .offen := by decide

open LAG.Geltung in
/-- **Frage:** Mein Mann führt einen Hof in Österreich, ich arbeite dort hauptberuflich mit Arbeitsvertrag auf Feld und Stall und wir leben zusammen. Gilt für mich das Urlaubsrecht des Landarbeitsgesetzes? **Antwort:** Nein, für Ehegatten im selben Haushalt mit hauptberuflichem Arbeitsverhältnis gelten dessen Urlaubsregeln nicht (§ 2 Abs 3 LAG). Das heißt nicht, dass Sie keinen Urlaub haben: Vieles spricht dafür, dass dann das allgemeine Urlaubsgesetz gilt, entschieden ist das hier nicht. Einige Teile des Landarbeitsgesetzes gelten trotzdem, etwa die Regel zur Telearbeit. Leben Sie nicht im selben Haushalt, gilt es wie für andere. -/
theorem frage_ehegattin_am_hof :
    anwendbar ⟨2027, 1, 1⟩ { muster with verwandtschaft := .ehegatte, hausgemeinschaft := true, hauptberuflich := .ja } 98 = .nein ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with verwandtschaft := .ehegatte, hausgemeinschaft := true, hauptberuflich := .ja } 13 = .ja ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with verwandtschaft := .ehegatte, hausgemeinschaft := false, hauptberuflich := .ja } 98 = .ja := by decide

end AustrianLawLean.Fragen.LandarbeitVertragUndLohn
