import AustrianLawLean.NOeLVBG.Kuendigung
import AustrianLawLean.OoeLVBG.Kuendigung
import AustrianLawLean.SbgLVBG.Kuendigung

/-!
# Fragen: Landes-Vertragsbedienstete (Kündigung, Frist, Probe, Entlassung)

Beispielfragen an die Module `NOeLVBG.Kuendigung`, `OoeLVBG.Kuendigung` und `SbgLVBG.Kuendigung`. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Vertragsbedienstete

/-! ## Niederösterreich: Kündigung und Frist -/

open AustrianLawLean.NOeLVBG.Kuendigung in
/-- **Frage:** Ich bin in Niederösterreich seit 14 Monaten in Vollzeit beim Land angestellt. Darf mich das Land schriftlich
kündigen, ohne den Grund anzugeben?
**Antwort:** Nein, ohne Angabe des Grundes ist die Kündigung rechtsunwirksam (§ 60 Abs 4 mit § 61 Abs 1). Sie wirkt aber, wenn sie
nicht binnen eines Monats bei Gericht angefochten wird (§ 61 Abs 3). Schwangere, Eltern in Karenz und begünstigte Behinderte sind zusätzlich geschützt. -/
theorem frage_noe_grundangabe :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := false, unkuendbar := false, grundVorliegend := .ja, besondererSchutz := .nein } = .anfechtbar := by
  decide

open AustrianLawLean.NOeLVBG.Kuendigung in
/-- **Frage:** Nach 7 Jahren und 4 Monaten Dienstzeit in Niederösterreich: Darf das Land mit einer Frist von zwei Monaten kündigen?
**Antwort:** Nein, die Kündigungsfrist beträgt drei Monate (§ 62 Abs 1, 60 bis 119 volle Monate). -/
theorem frage_noe_frist :
    kuendigungsfrist 88 = .monate 3 := by
  decide

open AustrianLawLean.NOeLVBG.Kuendigung in
/-- **Frage:** Ich war vorher 24 Monate bei einer niederösterreichischen Gemeinde, die mich gekündigt hat, dann 30 Tage Pause, jetzt
10 Monate beim Land. Zählt die frühere Zeit für die Kündigungsfrist?
**Antwort:** Ja, nach § 62 Abs 1 mit § 40 Abs 10 zählen die 24 Monate; die Frist beträgt dann zwei Monate (34 Monate). -/
theorem frage_noe_vordienst :
    fristMitAnrechnung 10
      (some { monate := 24, luecke := 30, gebietskoerperschaft := true, kuendigungOderZeitablauf := true })
      = .monate 2 := by
  decide

/-! ## Oberösterreich: Probe, Kündigung, Lebensmonate -/

open AustrianLawLean.OoeLVBG.Kuendigung in
/-- **Frage:** Ich bin in Oberösterreich seit drei Wochen im Probemonat beim Land. Darf das Land das Dienstverhältnis
jederzeit ohne Grund auflösen?
**Antwort:** Ja, in der Probe kann jeder Teil jederzeit auflösen (§ 51 Abs 2). -/
theorem frage_ooe_probe :
    probeAufloesung true = some .wirksam := by
  decide

open AustrianLawLean.OoeLVBG.Kuendigung in
/-- **Frage:** Mir wurde in Oberösterreich nach 13 Monaten in einem unbefristeten Dienstverhältnis mündlich gekündigt. Ist die
Kündigung ohne jede Wirkung?
**Antwort:** Nein, sie ist rechtsunwirksam, bleibt aber bis zur gerichtlichen Feststellung wirksam (§ 51 Abs 3). Die Unwirksamkeit ist
binnen sechs Monaten bei Gericht geltend zu machen (§ 51 Abs 6). Schwangere, Eltern in Karenz und begünstigte Behinderte sind zusätzlich geschützt. -/
theorem frage_ooe_muendlich :
    kuendigungsErgebnis { dauerMonate := 13, befristet := false, schriftlich := false, grundAngegeben := false, grundVorliegend := .ja, besondererSchutz := .nein } = .wirksamBisFeststellung := by
  decide

open AustrianLawLean.OoeLVBG.Kuendigung in
/-- **Frage:** Endet mein Dienstverhältnis beim Land Oberösterreich mit Vollendung des 780. Lebensmonats (65 Jahre), wenn ich am 31. März 1960 geboren bin
und keine Fortsetzung rechtzeitig vereinbart wurde?
**Antwort:** Ja, es endet mit diesem Lebensmonat (§ 51 Abs 5 Satz 1), sofern keine Fortsetzung vereinbart ist. -/
theorem frage_ooe_lebensmonat :
    endetOhneFortsetzung ⟨1960, 3, 31⟩ ⟨2025, 3, 31⟩ = some true := by
  decide

/-! ## Salzburg: Schutzfrist, Form, Frist für Ärzte (Geltung bis 30. 6. 2027) -/

open AustrianLawLean.SbgLVBG.Kuendigung in
/-- **Frage:** Ich bin in Salzburg seit sechs Jahren in einem Betrieb beim Land beschäftigt. Greift der Kündigungsschutz nach § 66 Abs 1
schon, sodass das Land nur schriftlich und mit Grund kündigen darf?
**Antwort:** Nein, die Schutzfrist für in Betrieben Beschäftigte beträgt sieben Jahre (§ 66 Abs 1 Z 1). Läuft eine Ausbildung nach
Abs 2 Z 4a, sind es zwei Jahre. Schwangere, Eltern in Karenz und begünstigte Behinderte sind zusätzlich geschützt. -/
theorem frage_sbg_schutzfrist :
    kuendigungsErgebnis { dauerMonate := 72, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := false, nurBildungskarenz := false, grundVorliegend := .nein, besondererSchutz := .nein } = .nichtGeregelt := by
  decide

open AustrianLawLean.SbgLVBG.Kuendigung in
/-- **Frage:** Mir wurde in Salzburg nach 7 Jahren und 6 Monaten in einem Betrieb mündlich gekündigt. Ist die Kündigung
rechtsunwirksam?
**Antwort:** Ja (§ 64 Abs 3 mit § 66 Abs 1). Gilt das Landes-Personalvertretungsgesetz, ist die Kündigung nur innerhalb von sechs
Monaten ab Zugang bei Gericht anfechtbar (§ 66 Abs 4). Schwangere, Eltern in Karenz und begünstigte Behinderte sind zusätzlich geschützt. -/
theorem frage_sbg_muendlich :
    kuendigungsErgebnis { dauerMonate := 90, befristet := false, inBetrieb := true, ausbildungZ4a := false, schriftlich := false, grundAngegeben := true, nurBildungskarenz := false, grundVorliegend := .ja, besondererSchutz := .nein } = .unwirksam := by
  decide

open AustrianLawLean.SbgLVBG.Kuendigung in
/-- **Frage:** Beträgt die Kündigungsfrist eines Arztes in Basisausbildung im ersten Jahr des Dienstverhältnisses in Salzburg einen Monat?
**Antwort:** Ja, § 67 Abs 2 setzt im ersten Jahr einen Monat fest. -/
theorem frage_sbg_arzt :
    fristMitArzt 11 true = .monate 1 := by
  decide

end AustrianLawLean.Fragen.Vertragsbedienstete
