import AustrianLawLean.WienWIWG.Ersuchen
import AustrianLawLean.WienWIWG.Rechtsschutz
import AustrianLawLean.TirIWG.Verfahren

/-!
# Fragen: Weiterverwendung von Informationen der Länder Wien und Tirol

Beispielfragen an `WienWIWG/Ersuchen.lean`, `WienWIWG/Rechtsschutz.lean` und `TirIWG/Verfahren.lean`. Jede Antwort nennt den
Paragraphen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WeiterverwendungLaender

open AustrianLawLean.AVG.Fristen (kalender2026 tagNr)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wien: Ersuchen um Weiterverwendung -/

open AustrianLawLean.WienWIWG in
/-- **Frage:** Mein Ersuchen um Weiterverwendung eines Dokuments ist am Dienstag, 1. Dezember 2026, bei der Stadt Wien eingelangt. Bis wann
    muss die Stadt antworten?
    **Antwort:** Bis Dienstag, 29. Dezember 2026. Die Stadt hat vier Wochen, wenn nicht eine Zugangsregelung eine eigene Frist
    vorsieht (§ 6 Abs 3 WIWG 2022); ein umfangreiches und komplexes Ersuchen kann länger dauern (§ 6 Abs 5), und nach einer
    verlangten Präzisierung beginnt die Frist neu (§ 6 Abs 2). Das Ende ist ein fester Tag, weil § 18 Abs 2 die Regeln des AVG zur Fristberechnung
    anordnet. -/
theorem frage_wiwg_antwort_bis_29_dezember :
    bearbeitungsEnde kalender2026 (tagNr 2026 12 1) none = tagNr 2026 12 29 := by
  decide

open AustrianLawLean.WienWIWG in
/-- **Frage:** Mein Antrag ist am Sonntag, 6. Dezember 2026, bei der Stadt Wien eingelangt. Bis wann muss sie antworten?
    **Antwort:** Bis Montag, 4. Jänner 2027. Die vier Wochen enden am Sonntag, 3. Jänner 2027; weil dieser Tag frei ist, gilt der
    nächste Werktag (§ 6 Abs 3 WIWG 2022 mit § 18 Abs 2 und § 33 Abs 2 AVG). -/
theorem frage_wiwg_wochenende :
    bearbeitungsEnde kalender2026 (tagNr 2026 12 6) none = tagNr 2027 1 4 := by
  decide

open AustrianLawLean.WienWIWG in
/-- **Frage:** Mein Antrag in Wien ist umfangreich und komplex. Kann die Stadt die Frist verlängern, und bis wann?
    **Antwort:** Ja, wenn sie mich bis Dienstag, 22. Dezember 2026, über die Verlängerung informiert (drei Wochen). Dann gilt die Frist
    von acht Wochen, also bis Dienstag, 26. Jänner 2027 (§ 6 Abs 5 WIWG 2022). Was bei einer späteren Mitteilung, etwa am 23. Dezember, gilt,
    sagt das Gesetz nicht; das ist offen. Ob die Stadt verlängert, ist ihre Befugnis („kann“); das Modell rechnet nur den Fall der Verlängerung. -/
theorem frage_wiwg_verlaengerung :
    verlaengerteBearbeitungsEnde kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) none = some (tagNr 2027 1 26) ∧
    verlaengerteBearbeitungsEnde kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 23) none = none := by
  decide

/-! ## Wien: Rechtsschutz -/

open AustrianLawLean.WienWIWG in
/-- **Frage:** Die Stadt Wien hat meinen Antrag abgelehnt; die Mitteilung ist mir am Dienstag, 1. Dezember 2026, zugegangen. Bis wann kann ich einen Bescheid verlangen?
    **Antwort:** Bis Dienstag, 29. Dezember 2026, bei der Behörde eingelangt oder spätestens an diesem Tag der Post übergeben. Danach ist der Antrag zu spät
    (§ 15 Abs 1 WIWG 2022; § 33 Abs 3 AVG mit § 18 Abs 2). -/
theorem frage_wiwg_ablehnung_antrag :
    antragFrist kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 29 ∧
    antragRechtzeitig (tagNr 2026 12 29) (tagNr 2026 12 29) = true ∧
    antragRechtzeitig (tagNr 2026 12 29) (tagNr 2026 12 30) = false := by
  decide

/-! ## Tirol: Ersuchen und Erledigung -/

open AustrianLawLean.TirIWG in
/-- **Frage:** Mein Antrag auf Weiterverwendung ist am Dienstag, 1. Dezember 2026, bei einer öffentlichen Stelle in Tirol eingelangt. Bis wann muss die Behörde
    erledigen?
    **Antwort:** Bis Dienstag, 29. Dezember 2026; bei umfangreichen und komplexen Anträgen kann sie die Frist auf acht Wochen
    verlängern (§ 5 Abs 5 IWG 2021). -/
theorem frage_iwg_tirol_antwort_bis_29_dezember :
    bearbeitungsFrist kalender2026 (tagNr 2026 12 1) = Ende.am (tagNr 2026 12 29) := by
  decide

open AustrianLawLean.TirIWG in
/-- **Frage:** Mein Antrag in Tirol ist am Sonntag, 6. Dezember 2026, eingelangt. Bis wann muss die Behörde erledigen?
    **Antwort:** Das ist offen. Die vier Wochen enden am Sonntag, 3. Jänner 2027. Ob der Montag, 4. Jänner 2027, als Ende gilt, sagt
    das Tiroler Gesetz nicht (§ 5 Abs 5 IWG 2021); das Modell rechnet beide Tage. -/
theorem frage_iwg_tirol_wochenende_offen :
    bearbeitungsFrist kalender2026 (tagNr 2026 12 6) = Ende.offen (tagNr 2027 1 3) (tagNr 2027 1 4) := by
  decide

open AustrianLawLean.TirIWG in
/-- **Frage:** Die Behörde in Tirol hat meinen Antrag abgelehnt; die Mitteilung habe ich am Dienstag, 1. Dezember 2026, bekommen. Bis
    wann kann ich verlangen, dass ein Bescheid erlassen wird?
    **Antwort:** Bis Dienstag, 15. Dezember 2026, wenn die Behörde die Mitteilung am 1. Dezember zugestellt hat (§ 14 Abs 4 IWG 2021:
    zwei Wochen nach Zustellung). Das Verlangen muss schriftlich eingebracht und begründet werden. -/
theorem frage_iwg_tirol_verlangen :
    verlangenFrist kalender2026 (tagNr 2026 12 1) = Ende.am (tagNr 2026 12 15) := by
  decide

end AustrianLawLean.Fragen.WeiterverwendungLaender
