import AustrianLawLean.BSG.Spende
import AustrianLawLean.GSG.Spende

/-!
# Fragen: Blut und Gewebe spenden (BSG 1999 und GSG)

Beispielfragen an die Module `BSG/Spende.lean` und `GSG/Spende.lean`, vor allem für Menschen, die spenden. Die Antworten gelten
im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Stellen). Zu Strafen und zum Entzug einer
Bewilligung siehe `BSG/Strafen.lean` und `GSG/Strafen.lean`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Koerpermaterial

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open BSG.Spende in
/-- **Frage:** Darf ich für eine Vollblutspende Geld bekommen, wenn mein Blut direkt für Transfusionen gedacht ist?
**Antwort:** Nein, im Normalfall nicht. Die Spende muss dann ganz unbezahlt sein. Eine Ausnahme gibt es nur im akuten Notfall,
wenn die Spendeeinrichtung Sie zur sofortigen Spende gerufen hat. Auch dann darf es nur ein Ersatz Ihrer Kosten sein, kein
Gewinn (§ 8 Abs 4 BSG 1999). -/
theorem frage_vollblut_zahlung :
    ergebnis (beispiel .vollblutDirekteTransfusion .offen 2000 false) = .unbezahltVerletzt := by decide

open BSG.Spende in
/-- **Frage:** Darf ich für eine Plasmaspende Geld bekommen, zum Beispiel 15 Euro?
**Antwort:** Das ist offen. Einen Gewinn darf man Ihnen nicht geben, und ob Ihr Kostenersatz ein Gewinn ist, sagt das Gesetz
nicht (§ 8 Abs 4 BSG 1999). In einem Wettbewerbsstreit hielt ein Gericht 25 Euro pauschal je Plasmaspende für
vertretbar, und der Oberste Gerichtshof hat das nicht beanstandet (4 Ob 183/20w, Rn 11 bis 19). Der Betrag muss dabei zum wirklichen Aufwand passen (Rn 14
und 18). Zusätzliche ‚Prämien‘ als Gewinn hatten die Gerichte davor verboten (Rn 4 bis 6). -/
theorem frage_plasma_aufwand :
    ergebnis (beispiel .andere .offen 1500 false) = .offen := by decide

open GSG.Spende in
/-- **Frage:** Ich spende zu Lebzeiten Zellen oder Gewebe: Was darf man mir ersetzen?
**Antwort:** Ihren Verdienstausfall und Ihre Kosten, soweit sie angemessen sind und durch die Spende entstehen. Außerdem darf man
Ihnen Schadenersatz zahlen, wenn Ihnen durch die Entnahme ein Schaden entsteht (§ 4 Abs 7 GSG). Ob ein Betrag angemessen ist,
muss im Einzelfall beurteilt werden; im Beispiel ist er angemessen. -/
theorem frage_ersatz_lebendspende :
    zahlung true .auslagen .ja = .erlaubt ∧ zahlung true .verdienstentgang .ja = .erlaubt ∧
      zahlung true .schaden .offen = .erlaubt := by decide

open GSG.Spende in
/-- **Frage:** Eine Klinik will mir für meine Stammzellenspende zusätzlich 2 000 Euro als Belohnung zahlen. Ist das erlaubt?
**Antwort:** Nein, wenn das ein Gewinn ist. Einen finanziellen Gewinn oder einen ähnlichen Vorteil darf man Ihnen nicht geben
oder versprechen. Ein Vertrag darüber ist nichtig (§ 4 Abs 6 GSG). Wo die Grenze zum erlaubten Kostenersatz liegt, sagt das
Gesetz nicht. Für Stammzellen, die als Blutbestandteil gelten, gilt stattdessen das Blutsicherheitsgesetz. -/
theorem frage_gewinn_nichtig :
    zahlung true .gewinn .ja = .nichtig := by decide

open GSG.Spende in
/-- **Frage:** Ich lasse meine Stammzellen für später einlagern. Gilt dafür das Gewebesicherheitsgesetz?
**Antwort:** Ja, wenn die Zellen keine Blutbestandteile sind. Ausgenommen ist nur, was Ihnen im selben Eingriff entnommen und
wieder eingesetzt wird (§ 1 Abs 3 Z 1 GSG). Der Oberste Gerichtshof liest es ebenso, ohne dass daraus ein Rechtssatz wurde
(6 Ob 230/23a, Rn 32). -/
theorem frage_stammzellen_erfasst :
    erfasst .autologAusserhalb = true := by decide

end AustrianLawLean.Fragen.Koerpermaterial
