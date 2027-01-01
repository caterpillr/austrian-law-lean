import AustrianLawLean.WienWIWG.Ersuchen
import AustrianLawLean.WienWIWG.Rechtsschutz
import AustrianLawLean.TirIWG.Verfahren

/-!
# Fragen: Weiterverwendung von Informationen der Länder Wien und Tirol

Fragen zu den Fristen beim Ersuchen um Weiterverwendung (Wiener Informationsweiterverwendungsgesetz 2022, Tiroler
Informationsweiterverwendungsgesetz 2021), Fassung am 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WeiterverwendungLaender

open AustrianLawLean.AVG.Fristen (kalender2026 tagNr)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.WienWIWG in
/-- **Frage:** Ihr Ersuchen um Weiterverwendung eines Dokuments ist am Dienstag, 1. Dezember 2026, bei der Stadt Wien eingelangt. Bis wann
    muss die Stadt antworten, wenn keine Zugangsregelung eine eigene Frist vorsieht?
    **Antwort:** Bis Dienstag, 29. Dezember 2026 (vier Wochen, § 6 Abs 3 WIWG 2022). Fällt das Ende auf einen Samstag, Sonntag oder
    Feiertag, gilt der nächste Werktag (§ 18 Abs 2 mit § 33 Abs 2 AVG). Fordert die Stadt Sie auf, Ihr Ersuchen zu präzisieren, und tun
    Sie das rechtzeitig, beginnt die Frist mit dem Einlangen neu; sonst gilt Ihr Ersuchen als nicht eingebracht (§ 6 Abs 2). -/
theorem frage_wiwg_antwort_bis_29_dezember :
    bearbeitungsEnde kalender2026 (tagNr 2026 12 1) none = tagNr 2026 12 29 := by
  decide

open AustrianLawLean.WienWIWG in
/-- **Frage:** Ihr Ersuchen um Weiterverwendung ist am 1. Dezember 2026 bei der Stadt Wien eingelangt. Darf die Stadt die vier Wochen
    verlängern, und bis wann?
    **Antwort:** Ja, aber nur, wenn das Ersuchen umfangreich und komplex ist. Dann sind es acht Wochen, also bis Dienstag, 26. Jänner 2027,
    und die Stadt muss Sie spätestens drei Wochen nach dem Einlangen, also bis Dienstag, 22. Dezember 2026, darüber verständigen (§ 6 Abs 5
    WIWG 2022). Kommt die Verständigung später, sagt das Gesetz nicht, was dann gilt. Ist Ihr Ersuchen nicht umfangreich und komplex, bleibt
    es bei vier Wochen. Ob es so ist, kann strittig sein. -/
theorem frage_wiwg_verlaengerung :
    verlaengerteBearbeitungsEnde kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) none Wertung.ja = some (tagNr 2027 1 26) ∧
    verlaengerteBearbeitungsEnde kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 23) none Wertung.ja = none ∧
    verlaengerteBearbeitungsEnde kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) none Wertung.nein = some (tagNr 2026 12 29) ∧
    verlaengerteBearbeitungsEnde kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 22) none Wertung.offen = none := by
  decide

open AustrianLawLean.WienWIWG in
/-- **Frage:** Die Stadt Wien hat Ihr Ersuchen um Weiterverwendung abgelehnt; die Mitteilung ist Ihnen am Dienstag, 1. Dezember 2026,
    zugegangen. Bis wann können Sie einen Bescheid beantragen?
    **Antwort:** Bis Dienstag, 29. Dezember 2026 (vier Wochen): Ihr Antrag muss bis dahin bei der Behörde einlangen oder spätestens an diesem
    Tag der Post übergeben werden. Danach ist er zu spät (§ 15 Abs 1 WIWG 2022; § 33 Abs 3 AVG mit § 18 Abs 2). -/
theorem frage_wiwg_ablehnung_antrag :
    antragFrist kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 29 ∧
    antragRechtzeitig (tagNr 2026 12 29) (tagNr 2026 12 29) = true ∧
    antragRechtzeitig (tagNr 2026 12 29) (tagNr 2026 12 30) = false := by
  decide

open AustrianLawLean.TirIWG in
/-- **Frage:** Ihr Antrag auf Weiterverwendung ist am Dienstag, 1. Dezember 2026, bei einer öffentlichen Stelle in Tirol eingelangt. Bis wann
    muss sie ihn erledigen?
    **Antwort:** Bis Dienstag, 29. Dezember 2026 (vier Wochen). Kann die Frist wegen des Umfangs oder der Komplexität nicht eingehalten
    werden, sind es acht Wochen; darüber muss man Sie binnen drei Wochen mit Gründen verständigen (§ 5 Abs 5 IWG 2021). Trägt man Ihnen auf,
    den Antrag zu präzisieren, und tun Sie das rechtzeitig und vollständig, beginnt die Frist neu; sonst gilt Ihr Antrag als nicht
    eingebracht (§ 5 Abs 2). Endet die Frist an einem Wochenende oder Feiertag, sagt das Gesetz nicht, ob der nächste Werktag gilt. -/
theorem frage_iwg_tirol_antwort_bis_29_dezember :
    bearbeitungsFrist kalender2026 (tagNr 2026 12 1) = Ende.am (tagNr 2026 12 29) ∧
    bearbeitungsFristVerlaengert kalender2026 (tagNr 2026 12 1) Wertung.ja = some (Ende.am (tagNr 2027 1 26)) := by
  decide

open AustrianLawLean.TirIWG in
/-- **Frage:** Die Behörde in Tirol hat Ihren Antrag auf Weiterverwendung abgelehnt; die Mitteilung ist Ihnen am Dienstag, 1. Dezember 2026,
    zugestellt worden. Bis wann können Sie einen Bescheid verlangen?
    **Antwort:** Bis Dienstag, 15. Dezember 2026 (zwei Wochen ab der Zustellung). Sie müssen das schriftlich verlangen und begründen
    (§ 14 Abs 4 IWG 2021). -/
theorem frage_iwg_tirol_verlangen :
    verlangenFrist kalender2026 (tagNr 2026 12 1) = Ende.am (tagNr 2026 12 15) := by
  decide

end AustrianLawLean.Fragen.WeiterverwendungLaender
