import AustrianLawLean.WohnInsG.Kern
import AustrianLawLean.LBewG.Kern

/-!
# Fragen: Wohnungsinteressenten im Insolvenzfall und Liegenschaftsbewertung

Beispielfragen an die Module WohnInsG (§§ 1 bis 3) und LBewG (§§ 1, 2, 9, 10, Art. 4). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnenBoden2

open AustrianLawLean.WohnInsG

/-- **Frage:** Sie haben in Österreich vom Bauträger schriftlich eine Wohnung zugesichert bekommen, die er erst noch baut, und ihm Geld dafür
    bezahlt. Er ist auch Eigentümer des Grundstücks. Vor Ihrem Einzug wird über sein Vermögen der Konkurs eröffnet. Haben Sie ein Pfandrecht am
    Grundstück?
    **Antwort:** Ja, ein Pfandrecht an der Liegenschaft, wenn die Zusage Mietrechte an der noch zu errichtenden Wohnung betrifft, Sie Geld
    bezahlt haben und die Wohnung vor der Eröffnung noch nicht übergeben war (§ 1 WohnInsG). -/
theorem frage_pfandrecht_liegenschaft :
    pfandrecht musterWohnung = .entsteht .liegenschaft := by
  decide

/-- **Frage:** Der Bauträger Ihrer künftigen Wohnung in Österreich hat nur das Baurecht und nicht das Grundstück. Haben Sie auch dann ein Pfandrecht?
    **Antwort:** Ja, unter denselben Voraussetzungen wie beim Eigentümer. Das Pfandrecht haftet dann am Baurecht und nicht an der
    Liegenschaft (§ 3 WohnInsG). -/
theorem frage_pfandrecht_baurecht :
    pfandrecht { musterWohnung with eigentuemer := false, bauberechtigter := true } = .entsteht .baurecht := by
  decide

/-- **Frage:** Im Konkurs eines Bauträgers in Österreich hat der Masseverwalter nicht erklärt, die Zusagen zu erfüllen. Kann das Gericht Ihr
    Pfandrecht trotzdem löschen lassen, wenn Finanzierung und Ausführung gesichert sind?
    **Antwort:** Nein. Im Konkurs braucht das Gericht die Erklärung des Masseverwalters (§ 2 WohnInsG). -/
theorem frage_konkurs_ohne_erklaerung :
    erloeschen .konkurs true .ja .ja false = .nein := by
  decide

/-- **Frage:** Über das Vermögen Ihres Bauträgers in Österreich wurde vor dem 1. Juli 2010 ein Ausgleichsverfahren eröffnet. Braucht das
    Gericht die Erklärung des Ausgleichsverwalters, bevor es Ihr Pfandrecht für erloschen erklärt?
    **Antwort:** Nein. Es genügen ein Antrag und die gesicherte Finanzierung und Ausführung; die Erklärung verlangt das Gesetz nur im Konkurs.
    Ein neues Ausgleichsverfahren gibt es seit 1. Juli 2010 nicht mehr. Für das Sanierungsverfahren sagt § 2 nichts; das ist offen (§ 2 WohnInsG). -/
theorem frage_ausgleich_ohne_erklaerung :
    erloeschen .ausgleich true .ja .ja false = .ja := by
  decide

open AustrianLawLean.LBewG in
/-- **Frage:** Ein Gericht in Österreich braucht ein Gutachten über den Wert Ihres Hauses. Welche Angaben muss das Gutachten enthalten?
    **Antwort:** Zweck, Bewertungsstichtag, Tag der Besichtigung mit den anwesenden Personen, die Unterlagen, der Befund, das angewendete
    Verfahren und die Gründe für seine Auswahl (§ 9 Abs 1 LBG). Sind Rechte oder Lasten mit dem Haus verbunden, auch deren Einfluss auf den
    Wert. Je nach Verfahren kommen die besonderen Angaben dazu, etwa beim Ertragswert die Begründung des Zinssatzes (§§ 9 und 10 LBG). -/
theorem frage_gutachten_angaben :
    fehlend musterGutachten = [] := by
  decide

open AustrianLawLean.LBewG in
/-- **Frage:** Ein Liegenschaftsgutachten in Österreich nennt den Ertragswert, begründet aber den Zinssatz nicht. Ist es vollständig?
    **Antwort:** Nein. Beim Ertragswert ist die Wahl des Kapitalisierungszinssatzes zu begründen (§ 10 Abs 2 LBG). -/
theorem frage_ertragswert_zinssatz :
    fehlend { musterGutachten with verfahren := [.ertrag], methoden := { musterAngaben with ertrag := false } } = [.methode] := by
  decide

open AustrianLawLean.LBewG in
/-- **Frage:** Eine Verwaltungsbehörde in Österreich entscheidet nach Bundesrecht über einen Bescheid, der mit der Anrufung eines Gerichts außer Kraft
    tritt. Gilt für die Bewertung des Hauses das Liegenschaftsbewertungsgesetz?
    **Antwort:** Ja, wenn die Verwaltungsvorschriften nichts anderes bestimmen. Vor einem Gericht, auch einem Verwaltungsgericht, gilt das
    Gesetz ebenfalls. Für die Behörde nach Landesrecht sagt es dazu nichts; das ist offen (§ 1 LBG). -/
theorem frage_verwaltung_bundesrecht :
    geltungsbereich musterVerwaltung = .ja ∧
    geltungsbereich { musterVerwaltung with bundesrecht := false } = .offen ∧
    geltungsbereich { musterVerwaltung with bundesrecht := false, gerichtsverfahren := true, verwaltungsverfahren := false } = .ja := by
  decide

end AustrianLawLean.Fragen.WohnenBoden2
