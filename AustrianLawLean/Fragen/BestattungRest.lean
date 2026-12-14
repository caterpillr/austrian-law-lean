import AustrianLawLean.NOeBestG.Fristen
import AustrianLawLean.SbgLBG.Fristen
import AustrianLawLean.VbgBestG.Fristen

/-!
# Fragen: Bestattungsfristen in Niederösterreich, Salzburg und Vorarlberg

Beispielfragen an die Module der Landesbestattungsgesetze Niederösterreich (NÖ Bestattungsgesetz 2007), Salzburg
(Salzburger Leichen- und Bestattungsgesetz 1986) und Vorarlberg (Bestattungsgesetz, Gesetz über das Leichen- und
Bestattungswesen). Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungRest

/-- **Frage:** In Niederösterreich wurde die Todesbescheinigung am 1. Dezember ausgestellt, die Leiche wird ohne
Kühlung am 6. Dezember bestattet. Ist das noch rechtzeitig? (Der Ausstellungstag zählt nicht mit.)
**Antwort:** Nein, ohne geeignete Kühlung gilt die Frist von vier Tagen nach § 11 Abs 1 NÖ BestG 2007; am fünften Tag
nach der Ausstellung ist sie abgelaufen. -/
theorem frage_noe_fuenfter_tag :
    AustrianLawLean.NOeBestG.Fristen.bestattungRechtzeitig false 5 = false := by
  decide

/-- **Frage:** Wie vorige Frage, aber die Leiche liegt in einem geeigneten Kühlraum. Ist die Bestattung am 6. Dezember
rechtzeitig?
**Antwort:** Ja, mit geeigneter Kühl- oder Konservierungsmöglichkeit gilt die Frist von zehn Tagen nach § 11 Abs 1 NÖ
BestG 2007. -/
theorem frage_noe_kuehlraum_fuenfter_tag :
    AustrianLawLean.NOeBestG.Fristen.bestattungRechtzeitig true 5 = true := by
  decide

/-- **Frage:** In Salzburg stirbt eine Person am Montag um 8 Uhr früh. Darf die Erdbestattung am Mittwoch um 10 Uhr
erfolgen, also 50 Stunden später?
**Antwort:** Ja, 50 Stunden nach dem Tod liegen in der Regel zwischen dem Ablauf von 48 und dem Ablauf von 96 Stunden
(§ 19 Abs 3 Sbg. LBG 1986). Das Gesetz spricht von „in der Regel“; eine frühere Beerdigung bräuchte die Bewilligung
der Bezirksverwaltungsbehörde. -/
theorem frage_sbg_50_stunden :
    AustrianLawLean.SbgLBG.Fristen.erdbestattungW 50 .nein = .ja := by
  decide

/-- **Frage:** In Salzburg soll eine Erdbestattung schon 40 Stunden nach dem Tod stattfinden, ohne Kühlung. Geht das?
**Antwort:** Offen, das Ergebnis hängt von der Bewilligung der Bezirksverwaltungsbehörde ab (§ 19 Abs 3 Satz 2): Ohne
Bewilligung ist das Modell auf `nein` gestellt, mit Bewilligung auf `ja`; hier ist die Bewilligung nicht entschieden. -/
theorem frage_sbg_40_stunden_offen :
    AustrianLawLean.SbgLBG.Fristen.erdbestattungW 40 .offen = .offen := by
  decide

/-- **Frage:** In Vorarlberg ist eine Leiche ohne Kühlung 80 Stunden nach dem Tod noch nicht bestattet, die Todesursache
ist geklärt. Darf sie bestattet werden, wenn der Bürgermeister die Genehmigung nicht erteilt?
**Antwort:** Nein. Die Frist von 72 Stunden ist überschritten (§ 22 Abs 1 Vbg. BestG); ohne offene Klärung braucht es die
Genehmigung des Bürgermeisters, und wird sie nicht erteilt, bleibt die Bestattung unzulässig. -/
theorem frage_vbg_80_stunden_ohne_genehmigung :
    AustrianLawLean.VbgBestG.Fristen.bestattungZulaessigW false 80 false .nein = .nein := by
  decide

/-- **Frage:** Wie vorige Frage, aber die Todesursache ist noch nicht geklärt und die Staatsanwaltschaft hat
keine Einwände. Ist die Bestattung nach 80 Stunden auch ohne Genehmigung zulässig?
**Antwort:** Offen. Nach dem letzten Satz von § 22 Abs 1 Vbg. BestG ist keine Genehmigung nötig, wenn die Klärung
noch nicht abgeschlossen ist; ob der Totenbeschauschein schon ausgestellt werden darf (§ 10 Abs 2), ist im Modell nicht
entschieden. -/
theorem frage_vbg_80_stunden_klaerung_offen :
    AustrianLawLean.VbgBestG.Fristen.bestattungZulaessigW false 80 true .nein = .offen := by
  decide

end AustrianLawLean.Fragen.BestattungRest
