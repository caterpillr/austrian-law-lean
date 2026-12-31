import AustrianLawLean.OoeSammlG.Sammlung
import AustrianLawLean.SbgKGV.Bauten
import AustrianLawLean.TirPVG.Vermietung
import AustrianLawLean.TirBLV.Bauzeiten

/-!
# Fragen: Sammeln, Kleingarten, Privatzimmer und Baulärm in Oberösterreich, Salzburg und Tirol

Beispielfragen an die Module `OoeSammlG/Sammlung.lean`, `SbgKGV/Bauten.lean`, `TirPVG/Vermietung.lean` und `TirBLV/Bauzeiten.lean`.
Die Antworten gelten im Modell und nur für die modellierten Fassungen (siehe Dateikopf der Module); wo der Text schweigt oder
eine Lesart nötig ist, steht „offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PrivatzimmerKleingarten2

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Sammeln in Oberösterreich -/

open AustrianLawLean.OoeSammlG.Sammlung in
/-- **Frage:** Darf ich in Oberösterreich ohne Bewilligung auf der Straße Geld für einen guten Zweck sammeln, wenn ich kein Verein
    oder Amt bin?
    **Antwort:** Nein. Eine Sammlung, die Sie persönlich von Person zu Person oder von Haus zu Haus erbitten, braucht eine
    Bewilligung der Behörde (§ 2 Abs 1 Oö. Sammlungsgesetz 1996). Ausgenommen sind nur die Sammlungen des Bundes, des Landes,
    einer Gemeinde oder eines Gemeindeverbandes, sowie Sammlungen von Parteien, Kirchen, Rettungsorganisationen und
    Feuerwehren für ihre Aufgaben (§ 1 Abs 2 Z 1 bis 5). -/
theorem frage_sammeln_ohne_bewilligung :
    ausgenommen .andere offen = nein ∧ ausgenommen .oeffentlich offen = ja := by decide

open AustrianLawLean.OoeSammlG.Sammlung AustrianLawLean.Grundlagen in
/-- **Frage:** Ich habe vor zwei Jahren einen Konkurs gehabt, das Verfahren ist abgeschlossen. Darf ich in Oberösterreich
    trotzdem eine Sammlung veranstalten?
    **Antwort:** Nein. Ein rechtskräftig beendeter Konkurs schließt aus, wenn er innerhalb der letzten drei Jahre endete
    (§ 2 Abs 7 Z 2). Ob ein Verfahren, das schon beendet ist, nach Z 1 ausschließt, ist offen, weil der Wortlaut dort keine
    Frist nennt. -/
theorem frage_konkurs_drei_jahre :
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ (some ⟨2025, 6, 1⟩) = ja ∧
    dreiJahreInnerhalb ⟨2027, 1, 1⟩ (some ⟨2023, 12, 31⟩) = nein := by decide

open AustrianLawLean.OoeSammlG.Sammlung in
/-- **Frage:** Wie hoch kann die Strafe sein, wenn jemand in Oberösterreich ohne Bewilligung sammelt?
    **Antwort:** Bis zu 2 200 Euro für Taten ab dem 1. Jänner 2002 (§ 6 Abs 2). Für frühere Taten galt der Betrag in Schilling
    und wird hier nicht umgerechnet. -/
theorem frage_strafe_oe :
    hoechststrafeEuro ⟨2020, 6, 1⟩ = some 2200 ∧ hoechststrafeEuro ⟨2001, 6, 1⟩ = none := by decide

/-! ## Kleingarten in Salzburg -/

open AustrianLawLean.SbgKGV.Bauten in
/-- **Frage:** Ich will im Salzburger Kleingartengebiet eine Holzhütte für Gartengeräte mit 16 m² Grundfläche aufstellen.
    Ist das erlaubt?
    **Antwort:** Nein. Eine Hütte zum Aufenthalt und für Geräte darf höchstens 14 m² Standfläche haben; eine Veranda zählt
    nicht mit, darf aber nicht mehr als 10 m² haben (§ 2 Abs 1 Z 3 lit b und c Kleingartengebietsverordnung). -/
theorem frage_huette_salzburg :
    zulaessig { beispielAufenthalt with standflaecheCm2 := 160000 } = false ∧
    zulaessig beispielAufenthalt = true := by decide

open AustrianLawLean.SbgKGV.Bauten in
/-- **Frage:** Darf ich im Salzburger Kleingartengebiet ein Gewächshaus mit 10 m² Grundfläche aufstellen, aber nicht mit mehr?
    **Antwort:** Ja, bis einschließlich 10 m² Standfläche. Ein größeres Gewächshaus ist nicht erlaubt (§ 2 Abs 1 Z 4). Die
    Verordnung gilt nur für Bauten ab dem 1. März 2011 und nur in einem als Kleingartengebiet ausgewiesenen Gebiet. -/
theorem frage_gewaechshaus_salzburg :
    zulaessig beispielGewaechshaus = true ∧
    zulaessig { beispielGewaechshaus with standflaecheCm2 := 100001 } = false ∧
    ergebnis false ⟨2020, 1, 1⟩ beispielGewaechshaus = none := by decide

/-! ## Privatzimmer in Tirol -/

open AustrianLawLean.TirPVG.Vermietung in
/-- **Frage:** Ich vermiete in Tirol in meiner Wohnung elf Betten an Feriengäste. Darf ich das?
    **Antwort:** Nein. Die Zahl der Gästebetten darf zehn nicht überschreiten (§ 2 Abs 1 lit b Privatzimmervermietungsgesetz).
    Mit zehn Betten ist es nach diesem Punkt möglich, wenn die übrigen Voraussetzungen erfüllt sind. -/
theorem frage_zehn_betten :
    stehtNichtEntgegen { beispielVermietung with betten := 11 } = nein ∧
    stehtNichtEntgegen { beispielVermietung with betten := 10 } = ja := by decide

open AustrianLawLean.TirPVG.Vermietung in
/-- **Frage:** Muss ich meine Privatzimmervermietung in Tirol dem Bürgermeister anzeigen? Was droht, wenn ich es nicht tue?
    **Antwort:** Ja. Die beabsichtigte Vermietung ist vorher schriftlich anzuzeigen (§ 4 Abs 1). Wer nicht oder zu spät anzeigt,
    begeht eine Verwaltungsübertretung mit Geldstrafe bis zu 600 Euro (§ 8 Abs 1, seit dem 1. September 2021). Vom 31. März 2017
    bis 31. August 2021 waren es 300 Euro. -/
theorem frage_anzeige_tirol :
    hoechststrafeEuro ⟨2022, 1, 1⟩ = some 600 ∧ hoechststrafeEuro ⟨2019, 1, 1⟩ = some 300 := by decide

/-! ## Baulärm in Tirol -/

open AustrianLawLean.TirBLV.Bauzeiten in
/-- **Frage:** Darf in Tirol am Sonntag um 10 Uhr auf einer Baustelle gearbeitet werden, die laut ist?
    **Antwort:** Nein, nicht ohne Ausnahmebewilligung. An Sonn- und Feiertagen sind Bauarbeiten, die Lärm verursachen, nur aufgrund einer
    Ausnahmebewilligung zulässig (§ 3 Abs 3 Baulärmverordnung 2016). Das gilt nach der hier gewählten Lesart für den ganzen Tag. -/
theorem frage_sonntag_tirol :
    zulassungZeit .hoch ⟨6, false, 10, false, false⟩ 6000 = .nurAusnahme := by decide

open AustrianLawLean.TirBLV.Bauzeiten in
/-- **Frage:** Ich habe in Tirol eine Baustelle 60 Meter von einem Wohnhaus entfernt. Darf dort an einem Werktag um 20 Uhr gebaut werden?
    **Antwort:** Ja, aber nur mit Maßnahmen zur Lärmminderung. Für Wohngebäude gilt am Abend bei 50 bis 100 Meter Abstand, dass Bauarbeiten
    nur mit Lärmminderung zulässig sind (§ 3 Abs 1 lit b Baulärmverordnung 2016); ist niemand dort dauerhaft, entfällt diese
    Pflicht (§ 5). -/
theorem frage_abend_tirol :
    zulassungZeit .hoch ⟨1, false, 20, false, false⟩ 6000 = .mitLaermminderung ∧
    mitKeinePersonen ja .mitLaermminderung = .uneingeschraenkt := by decide

open AustrianLawLean.TirBLV.Bauzeiten in
/-- **Frage:** Darf am Samstag um 22 Uhr in Tirol gebaut werden?
    **Antwort:** Nein, nicht ohne Ausnahmebewilligung. Die Sonntagsregel beginnt am Vorabend des Sonntags um 22 Uhr
    (§ 3 Abs 3), also schon am Samstag um 22 Uhr. Die Verordnung nennt diese Stunden am Samstag nicht eigens (§ 3 Abs 2). -/
theorem frage_samstag_22_tirol :
    zulassungZeit .hoch ⟨5, false, 22, false, true⟩ 6000 = .nurAusnahme := by decide

end AustrianLawLean.Fragen.PrivatzimmerKleingarten2
