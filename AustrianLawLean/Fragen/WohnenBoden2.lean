import AustrianLawLean.WohnInsG.Kern
import AustrianLawLean.LBewG.Kern

/-!
# Fragen: Wohnungsinteressenten im Insolvenzfall und Liegenschaftsbewertung

Beispielfragen an die Module WohnInsG (§§ 1 bis 3) und LBewG (§§ 1, 2, 9, 10, Art. 4). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnenBoden2

open AustrianLawLean.WohnInsG

/-- **Frage:** Ich habe dem Bauträger schriftlich eine Wohnung zugesichert bekommen, die er erst noch baut, und ihm Geld dafür bezahlt. Er
    ist auch Eigentümer des Grundstücks. Vor meinem Einzug wird über sein Vermögen der Konkurs eröffnet. Habe ich ein Pfandrecht am Grundstück?
    **Antwort:** Ja, ein Pfandrecht an der Liegenschaft, wenn die Zusage Mietrechte an der noch zu errichtenden Wohnung betrifft, Sie Geld
    bezahlt haben und die Wohnung vor der Eröffnung noch nicht übergeben war (§ 1 WohnInsG). -/
theorem frage_pfandrecht_liegenschaft :
    pfandrecht musterWohnung = .entsteht .liegenschaft := by
  decide

/-- **Frage:** Der Bauträger besitzt nur das Baurecht und nicht das Grundstück. Gilt für mich dann auch ein Pfandrecht?
    **Antwort:** Ja, aber das Pfandrecht haftet dann am Baurecht und nicht an der Liegenschaft (§ 3 WohnInsG). -/
theorem frage_pfandrecht_baurecht :
    pfandrecht { musterWohnung with eigentuemer := false, bauberechtigter := true } = .entsteht .baurecht := by
  decide

/-- **Frage:** Im Konkurs des Bauträgers hat der Masseverwalter nicht erklärt, die Zusagen zu erfüllen. Kann das Gericht mein Pfandrecht
    trotzdem löschen lassen, wenn Finanzierung und Ausführung gesichert sind?
    **Antwort:** Nein. Im Konkurs braucht das Gericht die Erklärung des Masseverwalters (§ 2 WohnInsG). -/
theorem frage_konkurs_ohne_erklaerung :
    erloeschen .konkurs true .ja .ja false = .nein := by
  decide

/-- **Frage:** Der Bauträger ist im Ausgleichsverfahren und nicht im Konkurs. Braucht das Gericht dort auch die Erklärung des
    Ausgleichsverwalters, bevor es mein Pfandrecht für erloschen erklärt?
    **Antwort:** Nein. § 2 WohnInsG verlangt die Erklärung nur im Konkurs. Im Ausgleich genügen ein Antrag und die gesicherte Finanzierung
    und Ausführung (wörtliche Lesart). -/
theorem frage_ausgleich_ohne_erklaerung :
    erloeschen .ausgleich true .ja .ja false = .ja := by
  decide

open AustrianLawLean.LBewG in
/-- **Frage:** Ein Gericht braucht ein Gutachten über den Wert meines Hauses. Welche Angaben muss das Gutachten enthalten?
    **Antwort:** Zweck, Bewertungsstichtag, Tag der Besichtigung mit den anwesenden Personen, die Unterlagen, der Befund, das angewendete
    Verfahren und die Gründe für seine Auswahl (§ 9 Abs 1 LBG). Sind Rechte oder Lasten mit dem Haus verbunden, auch deren Einfluss auf den
    Wert (§ 9 Abs 2 LBG). -/
theorem frage_gutachten_angaben :
    fehlend musterGutachten = [] := by
  decide

open AustrianLawLean.LBewG in
/-- **Frage:** Das Gutachten nennt den Ertragswert, begründet aber den Zinssatz nicht. Ist es vollständig?
    **Antwort:** Nein. Beim Ertragswert ist die Wahl des Kapitalisierungszinssatzes zu begründen (§ 10 Abs 2 LBG). -/
theorem frage_ertragswert_zinssatz :
    fehlend { musterGutachten with verfahren := [.ertrag], methoden := { musterAngaben with ertrag := false } } = [.methode] := by
  decide

open AustrianLawLean.LBewG in
/-- **Frage:** Eine Verwaltungsbehörde entscheidet nach Bundesrecht über einen Bescheid, der mit der Anrufung eines Gerichts außer Kraft
    tritt. Gilt für die Bewertung des Hauses das Liegenschaftsbewertungsgesetz?
    **Antwort:** Ja, wenn die Verwaltungsvorschriften nichts anderes bestimmen (§ 1 Abs 2 LBG). Gilt die Vorschrift dagegen nach Landesrecht,
    sagt das Gesetz dazu nichts; das ist offen. -/
theorem frage_verwaltung_bundesrecht :
    geltungsbereich musterVerwaltung = .ja ∧
    geltungsbereich { musterVerwaltung with bundesrecht := false } = .offen := by
  decide

end AustrianLawLean.Fragen.WohnenBoden2
