import AustrianLawLean.NOeLVBG.Dienstverhinderung
import AustrianLawLean.NOeLVBG.Urlaub
import AustrianLawLean.NOeLVBG.Arbeitszeit
import AustrianLawLean.NOeLVBG.Laufbahn
import AustrianLawLean.NOeLVBG.Ausbildungskosten

/-!
# Fragen: Vertragsbedienstete des Landes Niederösterreich (Krankenstand, Urlaub, Arbeitszeit, Jubiläum, Ausbildungskosten)

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten für Vertragsbedienstete, auf die das NÖ Landes-Vertragsbedienstetengesetz anwendbar ist (nicht nach § 70a in
das NÖ Landes-Bedienstetengesetz gewechselt), und nach den Fassungen, die in den Modulen genannt sind.
-/

namespace AustrianLawLean.Fragen.NOeLandesbedienstete

open AustrianLawLean.NOeLVBG

/-- **Frage:** Bekomme ich als Vertragsbediensteter des Landes Niederösterreich nach drei Jahren Dienst bei Grippe länger als
sechs Wochen das volle Entgelt? **Antwort:** Nein. Unter fünf Jahren sind es 42 Kalendertage voll (angerechnet werden auch frühere
Krankenstände), danach 40 v.H. -/
theorem frage_krankenstand :
    Dienstverhinderung.hoeheAmTag 36 0 42 = .voll ∧ Dienstverhinderung.hoeheAmTag 36 0 43 = .vierzig := by decide

/-- **Frage:** Habe ich als Vertragsbediensteter des Landes Niederösterreich im Jahr 2027 schon 240 Urlaubsstunden, wenn ich 1984
geboren bin und erst im Dezember 43 werde? **Antwort:** Ja. Maßgeblich ist, dass die Voraussetzung im Urlaubsjahr eintritt (bei
Vollbeschäftigung; nicht für Altfälle nach § 71 Abs 11). -/
theorem frage_urlaub_43 : Urlaub.jahresstunden Urlaub.beispielPerson 2027 = some 240 := by decide

/-- **Frage:** Darf mein Dienst beim Land Niederösterreich 14 Stunden dauern, wenn es weder um Kontinuität des Dienstes noch um eine
auswärtige Tätigkeit geht und nichts Außergewöhnliches passiert? **Antwort:** Nein. Die Grenze sind 13 Stunden (nicht für Betriebe
nach Art 21 Abs 2 B-VG). -/
theorem frage_vierzehn_stunden :
    Arbeitszeit.tagesgrenze ⟨2026, 3, 2⟩ Arbeitszeit.beispielRahmen ⟨false, .nein⟩ 840 720 = some .verletzt := by decide

/-- **Frage:** Ist das Umziehen im Krankenhaus Dienstzeit, wenn ich die Dienstkleidung nur dort wechseln darf? **Antwort:** Offen.
Ja, soweit dadurch die nötige Fremdbestimmung entsteht (RS0132154); ob das so ist, beurteilt das Gericht im Einzelfall. -/
theorem frage_umkleiden :
    Arbeitszeit.umkleidezeitDienstzeit true .offen = .offen ∧ Arbeitszeit.umkleidezeitDienstzeit true .ja = .ja := by decide

/-- **Frage:** Gibt es nach 25 Dienstjahren beim Land Niederösterreich drei Monatsentgelte als Jubiläumsbelohnung? **Antwort:** Ja,
300 v.H. der Bezüge samt Familienbeihilfebetrag, außer bei unbegründetem Austritt oder verschuldeter Entlassung. -/
theorem frage_jubilaeum :
    Laufbahn.jubilaeum ⟨2026, 11, 1⟩ Laufbahn.beispielStand = some (.betrag 900000) := by decide

/-- **Frage:** Muss ich dem Land Niederösterreich eine Ausbildung um genau 2 500 Euro ersetzen, wenn ich gleich danach kündige?
**Antwort:** Nein. Erst Kosten über der Freigrenze von 2 500 Euro sind zu ersetzen. -/
theorem frage_freigrenze :
    Ausbildungskosten.ersatz ⟨2026, 1, 20⟩ ⟨2026, 2, 15⟩ 250000 Ausbildungskosten.beispielLage = some .keiner := by decide

/-- **Frage:** Muss ich bei einer Ausbildung um 6 000 Euro ein Jahr nach ihrem Ende noch alles ersetzen, wenn ich kündige?
**Antwort:** Nein. Nach zwölf vollendeten Monaten sind es 48 Sechzigstel, also 4 800 Euro (ohne die Ausnahmen des § 60a Abs 3). -/
theorem frage_ausbildung_ein_jahr :
    Ausbildungskosten.ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 Ausbildungskosten.beispielLage =
      some (.ersatz (480000 * 60)) := by decide

end AustrianLawLean.Fragen.NOeLandesbedienstete
