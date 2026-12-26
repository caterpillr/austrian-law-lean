import AustrianLawLean.GemeindeAbg.Kanal
import AustrianLawLean.GemeindeAbg.Abfall
import AustrianLawLean.GemeindeAbg.Aufschliessung
import AustrianLawLean.GemeindeAbg.Ausgleichsabgaben

/-!
# Fragen: Gemeindeabgaben II (Kanal, Wasser, Abfall, Aufschließung, Ausgleichsabgaben)

Beispielfragen an die Module von AP 127. Die Antworten gelten im Modell (siehe Dateikopf der Module): Der Satz der Gemeinde ist Eingabe, das Landesgesetz gibt den Rahmen. Wo kein Landesgesetz gefunden wurde, steht „nicht gefunden“, nicht „gibt es nicht“.
Stand 7.12.2026, die gelesenen Gesetze sind in der Fassung ab 1.1.2027 gleich. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindeabgaben2

/-! ## Der Kanalanschlussbeitrag in Kärnten -/

open GemeindeAbg.Kanal in
/-- **Frage:** Darf eine Kärntner Gemeinde für den Kanalanschluss 4.000 Euro je Bewertungseinheit verlangen?
    **Antwort:** Nein: Nach § 14 des Kärntner Gemeindekanalisationsgesetzes darf der Beitragssatz 3.500 Euro je Bewertungseinheit nicht übersteigen. 3.500 Euro sind gerade noch zulässig. Ein Haus mit 120 m² Wohnfläche hat 1,2 Bewertungseinheiten, also 4.200 Euro bei 3.500 Euro je Einheit; ein sehr kleines Haus mindestens die Grundeinheit 1. -/
theorem frage_kanal_kaernten :
    beitragGeprueft .kaernten kosten false haus 400000 = .satzUnzulaessig ∧ beitragGeprueft .kaernten kosten false haus 350000 = .betrag 420000 := by
  decide

/-! ## Die unbebaute Fläche bei der Kanalabgabe in Niederösterreich -/

open GemeindeAbg.Kanal in
/-- **Frage:** Zählt bei der Kanaleinmündungsabgabe in Niederösterreich die ganze unbebaute Fläche eines Grundstücks mit 900 m², auf dem ein Haus mit 100 m² bebauter Fläche steht?
    **Antwort:** Nein: Die unbebaute Fläche zählt nur bis 500 m² (§ 1a Kanalgesetz 1977), und nur zu 15 vH der Fläche in die Berechnungsfläche. Bei 800 m² unbebauter Fläche und zwei angeschlossenen Geschoßen sind es 225 m² Berechnungsfläche (150 plus 75), nicht 270 m². -/
theorem frage_kanal_noe_unbebaut :
    noeBerechnungsflaeche { haus with unbebaut := 800 } = 225 ∧ noeBerechnungsflaeche { haus with unbebaut := 500 } = 225 := by
  decide

/-! ## Wer von der Müllabfuhr befreit ist, in Salzburg -/

open GemeindeAbg.Abfall in
/-- **Frage:** Darf eine Salzburger Gemeinde von einem Eigentümer, der von der Teilnahme an der Müllabfuhr befreit ist, die Hälfte der Abfallwirtschaftsgebühr verlangen?
    **Antwort:** Nein: Nach § 19 Abs 7 des Salzburger Abfallwirtschaftsgesetzes 1998 sind es mindestens 20 und höchstens 40 vH der Gebühr ohne Befreiung. Bei 100 Euro ohne Befreiung sind 20 bis 40 Euro zulässig, 50 Euro nicht. -/
theorem frage_abfall_salzburg :
    sbgBefreite 10000 5000 = .unzulaessig ∧ sbgBefreite 10000 2000 = .zulaessig ∧ sbgBefreite 10000 4000 = .zulaessig := by
  decide

/-! ## Die Ausgleichsabgabe für einen Stellplatz in Wien -/

open GemeindeAbg.Ausgleichsabgaben in
/-- **Frage:** Darf Wien je fehlendem Stellplatz 30.000 Euro Ausgleichsabgabe verlangen?
    **Antwort:** Nein: Nach § 54 des Wiener Garagengesetzes 2008 beträgt der Einheitssatz je Stellplatz höchstens 25.000 Euro; die Verordnung setzt ihn auf 16.320 Euro fest. Bei zwei fehlenden Stellplätzen sind das 32.640 Euro. -/
theorem frage_stellplatz_wien :
    wienAusgleich ⟨2026, 1, 1⟩ 3000000 3 1 = some .satzUnzulaessig ∧ wienAusgleich ⟨2026, 1, 1⟩ wienEinheitssatz 4 2 = some (.betrag 3264000) := by
  decide

/-! ## Der Aufschließungsbeitrag in Oberösterreich -/

open GemeindeAbg.Aufschliessung in
/-- **Frage:** Darf eine oberösterreichische Gemeinde den Aufschließungsbeitrag für den Kanal auf 60 Cent je Quadratmeter festsetzen, weil ihre Kosten niedrig sind?
    **Antwort:** Nein: Das Gesetz setzt 1,45 Euro je Quadratmeter fest (§ 26 Abs 2 Oö. Raumordnungsgesetz 1994); die Gemeinde darf nur bis auf die Hälfte herabsetzen, also nicht unter 72,5 Cent. Das Modell rechnet nur in ganzen Cent: 73 Cent sind zulässig, 72 Cent nicht (die Hälfte selbst, 72,5 Cent, ist im Gesetz zulässig, im Modell aber nicht darstellbar). -/
theorem frage_aufschliessung_ooe :
    ooeAufschliessung .abwasser false 800 2000 60 = .satzUnzulaessig ∧ ooeAufschliessung .abwasser false 800 2000 73 = .betrag (800 * 73) ∧
    ooeAufschliessung .abwasser false 800 2000 72 = .satzUnzulaessig := by
  decide

end AustrianLawLean.Fragen.Gemeindeabgaben2
