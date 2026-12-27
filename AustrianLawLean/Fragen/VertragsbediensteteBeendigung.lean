import AustrianLawLean.NOeLVBG.Beendigung
import AustrianLawLean.OoeLVBG.Beendigung
import AustrianLawLean.SbgLVBG.Beendigung

/-!
# Fragen: Landes-Vertragsbedienstete (Ende des Dienstverhältnisses: Gründe, Fristen, Folgen)

Beispielfragen an `NOeLVBG.Beendigung`, `OoeLVBG.Beendigung` und `SbgLVBG.Beendigung`. Die Antworten gelten im Modell und für privatrechtlich
Bedienstete des jeweiligen Landes (nicht für Beamtinnen, Beamte und Gemeindebedienstete). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBeendigung

open AustrianLawLean.Grundlagen (Datum)

/-! ## Oberösterreich -/

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Das Land Oberösterreich will mich wegen einer Umorganisation kündigen. Ich bin am Ende der Kündigungsfrist 52 und seit 15
Jahren beim Land. Geht das mit diesem Grund?
**Antwort:** Nein, mit diesem Grund (§ 53 Abs 2 Z 7) nicht. Die Liste der Gründe ist aber nicht abschließend, ein anderer Grund kann tragen. -/
theorem frage_ooe_fuenfzig :
    traegt (.z7 .ja ⟨1975, 3, 1⟩ ⟨2012, 1, 1⟩ ⟨2027, 6, 30⟩) = .nein := by decide

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Ich habe in Oberösterreich einen Vertrag für ein bestimmtes Projekt, der nur fünf Monate dauern soll, mit vereinbarten
Kündigungsgründen. Kann mich das Land kündigen?
**Antwort:** Offen: § 53 Abs 4 erlaubt die Vereinbarung auch bei einer bestimmten Arbeit, § 51 Abs 1 Z 7 nennt die Kündigung aber nur
bei mehr als sechs Monaten und bei Vertretungen. -/
theorem frage_ooe_projekt :
    befristetKuendbar ⟨2027, 1, 1⟩ ⟨false, true, false, true⟩ = some .offen := by decide

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Ich werde in Oberösterreich entlassen, ein Entlassungsgrund liegt nicht vor, wohl aber ein Kündigungsgrund. Bin ich damit
die Stelle sofort los, obwohl die Entlassung falsch war?
**Antwort:** Nein, sofort nicht endgültig: die Entlassung gilt als Kündigung (§ 51 Abs 3); bis zur gerichtlichen Feststellung wirkt sie aber
wie ausgesprochen. -/
theorem frage_ooe_entlassung :
    entlassungFolge ⟨2027, 3, 1⟩ .nein .ja = some .alsKuendigung := by decide

open AustrianLawLean.OoeLVBG.Beendigung in
/-- **Frage:** Mir wurde in Oberösterreich die Kündigung am 7. September 2026 zugestellt. Ist der 8. März 2027 noch rechtzeitig für eine
Klage?
**Antwort:** Ja. Die sechs Monate würden am Sonntag, dem 7. März 2027, enden; das Modell verschiebt auf Montag, den 8. März. -/
theorem frage_ooe_klage :
    (klageEnde false ⟨2026, 9, 7⟩ ⟨2026, 10, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 8⟩)) = some .ja := by decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NOeLVBG.Beendigung in
/-- **Frage:** Ich bin in Niederösterreich Vertragsbediensteter, am 2. Juni 1962 geboren und habe Anspruch auf eine Alterspension. Endet mein
Dienstverhältnis am 65. Geburtstag?
**Antwort:** Nein, erst mit dem Ende des Kalenderjahres, also am 31. Dezember 2027 (§ 60 Abs 1 lit f). -/
theorem frage_noe_alter :
    altersende ⟨1962, 6, 2⟩ (some ⟨2027, 6, 2⟩) = some ⟨2027, 12, 31⟩ := by decide

open AustrianLawLean.NOeLVBG.Beendigung in
/-- **Frage:** Ich habe in Niederösterreich die Entlassung am 7. Februar 2027 erhalten und nicht geklagt. Kann ich im April noch etwas tun?
**Antwort:** Nein, die Monatsfrist ist abgelaufen; die Entlassung wirkt jedenfalls, auch wenn sie unberechtigt war (§ 63 Abs 6). -/
theorem frage_noe_anfechtung :
    endgueltigWirksam ⟨2027, 2, 7⟩ false ⟨2027, 4, 1⟩ = some .ja := by decide +kernel

open AustrianLawLean.NOeLVBG.Beendigung in
/-- **Frage:** Ich wurde in Niederösterreich gekündigt und habe 40 Stunden in der Woche gearbeitet. Bekomme ich während der
Kündigungsfrist frei, um eine neue Stelle zu suchen?
**Antwort:** Ja, auf Ansuchen mindestens acht Stunden je Woche (ein Fünftel, § 62 Abs 2). -/
theorem frage_noe_sonderurlaub :
    sonderurlaubMinuten true true (40 * 60) = 8 * 60 := by decide

/-! ## Salzburg -/

open AustrianLawLean.SbgLVBG.Beendigung in
/-- **Frage:** Das Land Salzburg hat mir eine Weiterbildung um 4 800 € bezahlt (Schwelle: 2 100 €, angefallen nach dem Stichtag des
Gesetzes). Ein Jahr danach kündige ich selbst. Muss ich alles zurückzahlen?
**Antwort:** Nein, drei Viertel: 3 600 €, je vollem Monat fällt ein Achtundvierzigstel weg (§ 64 Abs 5). -/
theorem frage_sbg_ausbildung :
    ausbildungskostenErsatz ⟨2027, 3, 1⟩ true 480000 300000 12 .sonstigeKuendigung = some 360000 := by decide

open AustrianLawLean.SbgLVBG.Beendigung in
/-- **Frage:** Ich bin in Salzburg eine Frau, noch nicht im Regelpensionsalter der Männer, und werde wegen Erreichens des Pensionsalters
gekündigt. Die Pension ist noch nicht angefallen. Ende ich trotzdem mit dem Ablauf der Kündigungsfrist?
**Antwort:** Nein, die Kündigung wirkt erst mit dem tatsächlichen Anfall der Pension (§ 66 Abs 2b). -/
theorem frage_sbg_frau :
    wirksamAb ⟨2027, 1, 15⟩ ⟨2027, 3, 31⟩ true true true none = some .nochNicht := by decide

open AustrianLawLean.SbgLVBG.Beendigung in
/-- **Frage:** Kann mich das Land Salzburg kündigen, weil ich eine Bildungskarenz nehmen will?
**Antwort:** Nein, das ist kein Grund (§ 66 Abs 3a). -/
theorem frage_sbg_bildungskarenz :
    grundAus true (.z5 true) = .nein := by decide

end AustrianLawLean.Fragen.VertragsbediensteteBeendigung
