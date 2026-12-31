import AustrianLawLean.BgldLBetrG.Grundversorgung2027
import AustrianLawLean.BgldLBetrG.Grundversorgungsverordnung

/-!
# Fragen zur Grundversorgung im Burgenland ab 2027

Beispielfragen an `BgldLBetrG.Grundversorgung2027` (LGBl. Nr. 104/2026) und `BgldLBetrG.Grundversorgungsverordnung`
(LGBl. Nr. 93/2023). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundversorgungBgld2027

open AustrianLawLean.BgldLBetrG.Grundversorgung2027
open AustrianLawLean.BgldLBetrG.Grundversorgungsverordnung
open Grundlagen.Wertung.Wertung

/-- **Frage:** Sie haben einen Antrag auf internationalen Schutz gestellt, der noch läuft. Bekommen Sie im Burgenland ab 2027 Grundversorgung?
    **Antwort:** Ja, wenn Sie hilfsbedürftig sind, hier Ihren Hauptwohnsitz und tatsächlichen Aufenthalt haben, an Ihrer Adresse erreichbar
    sind, keine andere Stelle für Sie aufkommen muss, Sie nicht vom Bund oder einem anderen Land betreut oder einem anderen Land zugewiesen
    sind, die Zuweisung an das Burgenland abgewartet haben und weder angehalten werden noch ausgereist sind (§§ 3 und 4 Bgld. GvG). -/
theorem frage_asylwerber_2027 : anspruch ⟨2027, 1, 1⟩ beispielFall = ja := by decide

/-- **Frage:** Sie sind Staatsbürger von Norwegen und leben im Burgenland. Bekommen Sie ab 2027 Grundversorgung?
    **Antwort:** Nein. Wer die Staatsbürgerschaft eines Staates der EU oder des Europäischen Wirtschaftsraums oder der Schweiz hat, ist
    ausgeschlossen (§ 3 Abs. 1 Z 2 Bgld. GvG). -/
theorem frage_ewr_2027 : anspruch ⟨2027, 1, 1⟩ { beispielFall with staat := .ewr } = nein := by decide

/-- **Frage:** Sie bekommen im Burgenland Grundversorgung und haben 2027 Arbeit gefunden. Reicht es, wenn Sie das eine Woche später
    melden?
    **Antwort:** Nein. Sie müssen die Änderung unverzüglich schriftlich mitteilen, spätestens innerhalb von drei Werktagen ab Kenntnis
    (§ 5 Abs. 1 Z 2 Bgld. GvG). -/
theorem frage_meldung_2027 : mitteilungRechtzeitig ⟨2027, 1, 14⟩ ⟨2027, 1, 21⟩ = some nein := by decide +kernel

/-- **Frage:** Sie leben in einer Unterkunft der Grundversorgung im Burgenland und waren im Jänner 2027 vier Tage weg. Kann Ihnen die
    Versorgung gekürzt werden?
    **Antwort:** Ja, das ist möglich: Wer mehr als drei Tage nicht im zugewiesenen Quartier ist, erfüllt einen Grund. Gekürzt wird nur nach
    Anhörung und wenn es verhältnismäßig ist; medizinische Notversorgung und ein angemessener Lebensstandard müssen bleiben
    (§ 8 Abs. 1 Z 5 und Abs. 6 Bgld. GvG). -/
theorem frage_abwesenheit_2027 : grundLiegtVor ⟨2027, 1, 15⟩ (.abwesenheit 4 nein) = ja := by decide

/-- **Frage:** Sie haben 2027 im Burgenland eine Unterkunft der Grundversorgung ohne Erlaubnis betreten. Ist das strafbar?
    **Antwort:** Ja. Die Geldstrafe geht bis 500 Euro, auch der Versuch ist strafbar (§ 18 Bgld. GvG). -/
theorem frage_unbefugt_2027 : strafbar ⟨2027, 5, 1⟩ nein .unbefugt = ja ∧ hoechststrafeCent = 50000 := by decide

/-- **Frage:** Sie bekommen im Burgenland Grundversorgung und arbeiten 2027 nebenbei. Wie viel dürfen Sie vom Verdienst behalten,
    ohne dass es angerechnet wird?
    **Antwort:** Nach der bisherigen Verordnung bleiben Ihnen je Monat 110 Euro frei, dazu 80 Euro für jedes weitere
    Familienmitglied im Haushalt. Bei Vertriebenen aus der Ukraine wird die Leistung um 65 Prozent des Betrags darüber
    gekürzt. Ob die Verordnung 2027 weitergilt, sagt das neue Gesetz nicht ausdrücklich; fragen Sie bei der Grundversorgungsstelle
    nach und melden Sie die Arbeit unverzüglich, spätestens innerhalb von drei Werktagen (§ 2 Grundversorgungs-Verordnung, § 5 Abs. 1 Z 2 Bgld. GvG). -/
theorem frage_freibetrag_2027 :
    freibetragCent ⟨2027, 1, 1⟩ 0 = some 11000 ∧ freibetragCent ⟨2027, 1, 1⟩ 1 = some 19000 ∧
    kuerzungVertriebeneCent ⟨2027, 1, 1⟩ true 50000 0 = some 25350 ∧ weitergeltungGesichert ⟨2027, 1, 1⟩ = offen := by decide

end AustrianLawLean.Fragen.GrundversorgungBgld2027
