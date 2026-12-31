import AustrianLawLean.BgldLBetrG.Grundversorgung2027

/-!
# Fragen zur Grundversorgung im Burgenland ab 2027

Beispielfragen an `BgldLBetrG.Grundversorgung2027` (LGBl. Nr. 104/2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundversorgungBgld2027

open AustrianLawLean.BgldLBetrG.Grundversorgung2027
open Grundlagen.Wertung.Wertung

/-- **Frage:** Ich habe einen Antrag auf internationalen Schutz gestellt, der noch läuft. Bekomme ich im Burgenland ab 2027 Grundversorgung?
    **Antwort:** Ja, wenn Sie hilfsbedürftig sind, hier Ihren Hauptwohnsitz und tatsächlichen Aufenthalt haben, an Ihrer Adresse erreichbar
    sind, keine andere Stelle für Sie aufkommen muss, Sie nicht vom Bund oder einem anderen Land betreut oder einem anderen Land zugewiesen
    sind, die Zuweisung an das Burgenland abgewartet haben und weder angehalten werden noch ausgereist sind (§§ 3 und 4 Bgld. GvG). -/
theorem frage_asylwerber_2027 : anspruch ⟨2027, 1, 1⟩ beispielFall = ja := by decide

/-- **Frage:** Ich bin Staatsbürger von Norwegen und lebe im Burgenland. Bekomme ich ab 2027 Grundversorgung?
    **Antwort:** Nein. Wer die Staatsbürgerschaft eines Staates der EU oder des Europäischen Wirtschaftsraums oder der Schweiz hat, ist
    ausgeschlossen (§ 3 Abs. 1 Z 2 Bgld. GvG). -/
theorem frage_ewr_2027 : anspruch ⟨2027, 1, 1⟩ { beispielFall with staat := .ewr } = nein := by decide

/-- **Frage:** Ich bekomme im Burgenland Grundversorgung und habe seit 2027 Arbeit gefunden. Reicht es, wenn ich das eine Woche später
    melde?
    **Antwort:** Nein. Sie müssen die Änderung unverzüglich schriftlich mitteilen, spätestens innerhalb von drei Werktagen ab Kenntnis
    (§ 5 Abs. 1 Z 2 Bgld. GvG). -/
theorem frage_meldung_2027 : mitteilungRechtzeitig ⟨2027, 1, 14⟩ ⟨2027, 1, 21⟩ = some nein := by decide +kernel

/-- **Frage:** Ich lebe in einer Unterkunft der Grundversorgung im Burgenland und war im Jänner 2027 vier Tage weg. Kann mir die
    Versorgung gekürzt werden?
    **Antwort:** Ja, das ist möglich: Wer mehr als drei Tage nicht im zugewiesenen Quartier ist, erfüllt einen Grund. Gekürzt wird nur nach
    Anhörung und wenn es verhältnismäßig ist; medizinische Notversorgung und ein angemessener Lebensstandard müssen bleiben
    (§ 8 Abs. 1 Z 5 und Abs. 6 Bgld. GvG). -/
theorem frage_abwesenheit_2027 : grundLiegtVor ⟨2027, 1, 15⟩ (.abwesenheit 4 nein) = ja := by decide

/-- **Frage:** Ich habe 2027 im Burgenland eine Unterkunft der Grundversorgung ohne Erlaubnis betreten. Ist das strafbar?
    **Antwort:** Ja. Die Geldstrafe geht bis 500 Euro, auch der Versuch ist strafbar (§ 18 Bgld. GvG). -/
theorem frage_unbefugt_2027 : strafbar ⟨2027, 5, 1⟩ nein .unbefugt = ja ∧ hoechststrafeCent = 50000 := by decide

end AustrianLawLean.Fragen.GrundversorgungBgld2027
