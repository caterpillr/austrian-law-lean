import AustrianLawLean.NOeLVBG.Beendigung
import AustrianLawLean.OoeLVBG.Beendigung
import AustrianLawLean.SbgLVBG.Beendigung

/-!
# Fragen: Landes-Vertragsbedienstete (Ende des Dienstverhältnisses: Gründe, Fristen, Folgen)

Beispielfragen an `NOeLVBG.Beendigung`, `OoeLVBG.Beendigung` und `SbgLVBG.Beendigung`. Die Antworten gelten im Modell und für privatrechtlich
Bedienstete des jeweiligen Landes (nicht für Beamtinnen, Beamte, Gemeindebedienstete und Vertragslehrpersonen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBeendigung

open AustrianLawLean.Grundlagen (Datum)

/-! ## Oberösterreich -/

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Das Land Oberösterreich will mich wegen einer Umorganisation kündigen. Ich bin am Ende der Kündigungsfrist 52 und seit 15
Jahren beim Land. Geht das mit diesem Grund?
**Antwort:** Nein, mit diesem Grund (§ 53 Abs 2 Z 7 Oö. LVBG) kann Sie das Land Oberösterreich nicht kündigen. Die Liste der Gründe
ist aber nicht abschließend, ein anderer Grund kann tragen. -/
theorem frage_ooe_fuenfzig :
    traegt (.z7 .ja ⟨1975, 3, 1⟩ ⟨2012, 1, 1⟩ ⟨2027, 6, 30⟩) = .nein := by decide

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Ich habe in Oberösterreich einen Vertrag für ein bestimmtes Projekt, der nur fünf Monate dauern soll, mit vereinbarten
Kündigungsgründen. Kann mich das Land kündigen?
**Antwort:** Offen. In Oberösterreich erlaubt § 53 Abs 4 die Vereinbarung auch bei einer bestimmten Arbeit. § 51 Abs 1 Z 7 nennt die
Kündigung aber nur bei mehr als sechs Monaten und bei Vertretungen. -/
theorem frage_ooe_projekt :
    befristetKuendbar ⟨2027, 1, 1⟩ ⟨false, true, false, true⟩ = some .offen := by decide

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Ich werde in Oberösterreich entlassen. Ein Entlassungsgrund liegt nicht vor, aber der im Schreiben angeführte Grund ist ein
Kündigungsgrund. Ist die Entlassung damit einfach unwirksam?
**Antwort:** Nein, in Oberösterreich gilt sie als Kündigung (§ 51 Abs 3). Bis das Gericht entscheidet, wirkt sie wie ausgesprochen.
Wollen Sie die Entlassung anfechten, haben Sie dafür nur einen Monat nach Ende des Dienstverhältnisses (§ 51 Abs 7). -/
theorem frage_ooe_entlassung :
    entlassungFolge ⟨2027, 3, 1⟩ .nein .ja = some .alsKuendigung := by decide

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Mir wurde in Oberösterreich die Kündigung am 7. September 2026 zugestellt. Ist der 8. März 2027 noch rechtzeitig für eine
Klage?
**Antwort:** Ja. Die sechs Monate würden in Oberösterreich am Sonntag, dem 7. März 2027, enden. Darum läuft Ihre Frist erst am Montag,
dem 8. März, ab. -/
theorem frage_ooe_klage :
    (klageEnde false ⟨2026, 9, 7⟩ ⟨2026, 10, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 8⟩)) = some .ja := by decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NOeLVBG.Beendigung in
/-- **Frage:** Ich bin in Niederösterreich Vertragsbediensteter, am 2. Juni 1962 geboren und habe Anspruch auf eine Alterspension. Endet mein
Dienstverhältnis am 65. Geburtstag?
**Antwort:** Nein, in Niederösterreich endet es erst mit dem Ende des Kalenderjahres, also am 31. Dezember 2027 (§ 60 Abs 1 lit f). -/
theorem frage_noe_alter :
    altersende ⟨1962, 6, 2⟩ (some ⟨2027, 6, 2⟩) = some ⟨2027, 12, 31⟩ := by decide

open AustrianLawLean.NOeLVBG.Beendigung in
/-- **Frage:** Ich habe in Niederösterreich die Entlassung am 7. Februar 2027 erhalten und nicht geklagt. Kann ich sie im April noch anfechten?
**Antwort:** Nein. In Niederösterreich ist die Monatsfrist abgelaufen; die Entlassung ist rechtswirksam. Ohne jede Anerkennung ist
auch die Entschädigung nach § 25 Abs 3 ausgeschlossen (§ 63 Abs 6); haben Sie die Entlassung erst nach Ablauf des Monats gegen
Entschädigung anerkannt (§ 60 Abs 5), ist das offen. Über andere Ansprüche ist damit nichts gesagt. -/
theorem frage_noe_anfechtung :
    endgueltigWirksam ⟨2027, 2, 7⟩ false ⟨2027, 4, 1⟩ = some .ja := by decide +kernel

open AustrianLawLean.NOeLVBG.Beendigung in
/-- **Frage:** Ich bin in Niederösterreich entlassen worden (Zugang 7. Februar 2027), habe aber schon am 20. Februar schriftlich erklärt,
dass ich die Entlassung gegen Entschädigung hinnehme. Geklagt habe ich nicht. Ist die Entschädigung damit verloren?
**Antwort:** Nein. Wer die unberechtigte Entlassung innerhalb der Monatsfrist gegen Entschädigung anerkennt, muss sie nicht anfechten
(§ 60 Abs 5; OGH 9 ObA 28/25w). Vorausgesetzt ist, dass die Entlassung nach § 60 Abs 4 rechtsunwirksam war. -/
theorem frage_noe_anerkennung :
    entschaedigungAusgeschlossen .entlassung ⟨2027, 2, 7⟩ false (some ⟨2027, 2, 20⟩) ⟨2027, 4, 1⟩ = some .nein := by decide +kernel

open AustrianLawLean.NOeLVBG.Beendigung in
/-- **Frage:** Ich wurde in Niederösterreich gekündigt und habe 40 Stunden in der Woche gearbeitet. Bekomme ich während der
Kündigungsfrist frei, um eine neue Stelle zu suchen?
**Antwort:** Ja, in Niederösterreich bekommen Sie auf Ansuchen mindestens acht Stunden je Woche frei (ein Fünftel, § 62 Abs 2). -/
theorem frage_noe_sonderurlaub :
    sonderurlaubMinuten true true (40 * 60) = 8 * 60 := by decide

/-! ## Salzburg -/

open AustrianLawLean.SbgLVBG.Beendigung in
/-- **Frage:** Das Land Salzburg hat mir eine Weiterbildung um 4 800 € bezahlt (Schwelle: 2 100 €, Ausbildung nach der Novelle von 2020).
Ich kündige selbst, und mein Dienstverhältnis endet zwölf volle Monate nach der Weiterbildung. Muss ich alles zurückzahlen?
**Antwort:** Nein, höchstens drei Viertel, also 3 600 €. In Salzburg zählt die Zeit bis zum Ende des Dienstverhältnisses, und je vollem
Monat fällt ein Achtundvierzigstel weg (§ 64 Abs 5). Ob auch Ihre eigene Kündigung zum Ersatz führt, ist nicht sicher: § 66 regelt nur die
Kündigung durch das Land. Das gilt bis 30. 6. 2027. -/
theorem frage_sbg_ausbildung :
    ausbildungskostenErsatz ⟨2027, 3, 1⟩ true 480000 300000 12 .sonstigeKuendigung = some 360000 := by decide

open AustrianLawLean.SbgLVBG.Beendigung in
/-- **Frage:** Ich bin in Salzburg eine Frau, noch nicht im Regelpensionsalter der Männer, und werde wegen Erreichens des Pensionsalters
gekündigt. Die Pension ist noch nicht angefallen. Endet mein Dienstverhältnis trotzdem mit dem Ablauf der Kündigungsfrist?
**Antwort:** Nein, die Kündigung wirkt in Salzburg erst mit dem tatsächlichen Anfall Ihrer Pension (§ 66 Abs 2b). Eine Kündigung allein
wegen des Frauenpensionsalters kann aber nach dem Unionsrecht unzulässig sein (EuGH C-356/09, Kleist). Das Salzburger Gesetz gilt bis
30. 6. 2027. -/
theorem frage_sbg_frau :
    wirksamAb ⟨2027, 1, 15⟩ ⟨2027, 3, 31⟩ true true true none = some .nochNicht := by decide

open AustrianLawLean.SbgLVBG.Beendigung in
/-- **Frage:** Ist eine geplante Bildungskarenz in Salzburg für das Land ein Kündigungsgrund?
**Antwort:** Nein, in Salzburg darf die Bildungskarenz nicht als Kündigungsgrund dienen (§ 66 Abs 3a). Was das vor Ablauf der
Frist des § 66 Abs 1 (zwei beziehungsweise sieben Jahre) bewirkt, sagt das Gesetz nicht. Das gilt bis 30. 6. 2027. -/
theorem frage_sbg_bildungskarenz :
    grundAus true (.z5 true) = .nein := by decide

end AustrianLawLean.Fragen.VertragsbediensteteBeendigung
