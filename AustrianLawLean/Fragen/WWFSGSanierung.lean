import AustrianLawLean.WWFSG.Grundbegriffe
import AustrianLawLean.WWFSG.Neubau
import AustrianLawLean.WWFSG.Sanierung

/-!
# Fragen zu Begriffen, Neubauförderung und Wohnhaussanierung nach dem WWFSG

Beispielfragen an die Module `WWFSG/Grundbegriffe`, `WWFSG/Neubau` und `WWFSG/Sanierung`. Die Antworten gelten für das Wiener
Gesetz in der Fassung vom 26. Dezember 2026 und für Förderungen, die noch nicht oder erst unter dieser Fassung
zugesichert sind. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WWFSGSanierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.WWFSG.Grundbegriffe in
/-- **Frage:** Ihr Wiener Paar will als Jungfamilie gelten, und einer von Ihnen hat heute, am 10. März 2026, den 40.
    Geburtstag. Sind Sie noch eine Jungfamilie?
    **Antwort:** Nein. Kein Mitglied darf das 40. Lebensjahr vollendet haben, und das ist mit Beginn des 40. Geburtstags
    der Fall. Am 9. März waren Sie es noch. -/
theorem jungfamilie_am_vierzigsten :
    jungfamilie .paar [⟨1986, 3, 10⟩, ⟨1995, 1, 1⟩] ⟨2026, 3, 10⟩ = false ∧
    jungfamilie .paar [⟨1986, 3, 10⟩, ⟨1995, 1, 1⟩] ⟨2026, 3, 9⟩ = true := by decide

open AustrianLawLean.WWFSG.Grundbegriffe in
/-- **Frage:** In Ihrem Wiener Haushalt lebt neben Ihrem Ehegatten auch Ihr Enkelkind, für das Sie nicht sorgeberechtigt sind.
    Zählt das Enkelkind zur Haushaltsgröße?
    **Antwort:** Nein. Enkel zählen nur, wenn den Großeltern das Sorgerecht zugesprochen wurde. -/
theorem enkel_ohne_sorgerecht :
    haushaltsgroesse [⟨.ehegatte, false, false, false, false⟩, ⟨.geradeLinie, false, false, true, false⟩] = 2 := by decide

open AustrianLawLean.WWFSG.Neubau in
/-- **Frage:** Ihre Baubewilligung für ein Wohnhaus in Wien wurde am 1. März 2023 rechtskräftig, und Sie stellen den
    Förderungsantrag am Montag, dem 2. März 2026. Ist sie noch jung genug?
    **Antwort:** Offen. Sie darf höchstens drei Jahre alt sein; der dritte Jahrestag ist ein Sonntag, und ob sich das Ende auf
    Montag verschiebt, sagt das Gesetz nicht. Am 3. März wäre es zu spät. -/
theorem baubewilligung_am_montag :
    baubewilligungFrisch ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    baubewilligungFrisch ⟨2023, 3, 1⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel

open AustrianLawLean.WWFSG.Neubau in
/-- **Frage:** Sie wollen nur ein Eigenmittelersatzdarlehen und dazu eine Bürgschaft des Landes. Kann Wien das so gewähren?
    **Antwort:** Nein. Das Eigenmittelersatzdarlehen darf weder allein noch nur zusammen mit der Bürgschaft gewährt werden. -/
theorem nur_ersatzdarlehen_und_buergschaft :
    zusammenstellungZulaessig [.z5, .z4] = false ∧ zusammenstellungZulaessig [.z5, .z1] = true := by decide

open AustrianLawLean.WWFSG.Sanierung in
/-- **Frage:** Ihr Haus in Wien wurde am 4. Mai 2006 bewilligt. Können Sie am 4. Mai 2026 Sanierungsförderung für das Dach
    beantragen?
    **Antwort:** Ja, was das Alter betrifft: Die Bewilligung liegt dann 20 Jahre zurück. Eine bloße Reparatur des Dachs wird
    aber nur zusammen mit thermischer Sanierung oder einem Energiesystem gefördert, und außer bei diesen nur der Teil, den die
    Mieteinnahmen nicht decken. Auch Flächenwidmung und Wirtschaftlichkeit zählen, ansuchen dürfen nur die in § 35
    Genannten, und vor dem Baubeginn braucht es die Bewertung durch den Wohnfonds Wien (§ 58). -/
theorem sanierung_nach_zwanzig_jahren :
    altGenug ⟨2026, 9, 1⟩ ⟨2006, 5, 4⟩ ⟨2026, 5, 4⟩ false = some true ∧
    altGenug ⟨2026, 9, 1⟩ ⟨2006, 5, 4⟩ ⟨2026, 5, 3⟩ false = some false := by
  decide

open AustrianLawLean.WWFSG.Sanierung in
/-- **Frage:** Sie mieten eine Wiener Wohnung und wollen innen sanieren. Dürfen Sie selbst um Förderung ansuchen?
    **Antwort:** Ja, für Maßnahmen innerhalb der Wohnung. Für Maßnahmen am Gebäude nicht. Sie müssen zusätzlich das
    Mietverhältnis und die Zustimmung des Vermieters nachweisen. -/
theorem mieter_in_der_wohnung :
    werberZulaessig ⟨2026, 1, 1⟩ .wohnung .mieter false = some true ∧
    werberZulaessig ⟨2026, 1, 1⟩ .gebaeude .mieter false = some false := by decide

open AustrianLawLean.WWFSG.Sanierung in
/-- **Frage:** Ein Vermieter in Wien lässt zehn leere Wohnungen mit Förderung sanieren. Bekommt die Stadt Wien drei davon zur
    Vergabe?
    **Antwort:** Ja: die zweite, sechste und zehnte, und zwar mit unbefristeten Mietverträgen. -/
theorem zehn_leere_wohnungen : stadtWienWohnungen 10 = 3 := by decide

end AustrianLawLean.Fragen.WWFSGSanierung
