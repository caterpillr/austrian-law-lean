import AustrianLawLean.LAG.Lehrverhaeltnis
import AustrianLawLean.LAG.LehreEnde

/-!
# Fragen: Lehre in Land- und Forstwirtschaft

Beispielfragen an die Module `LAG/` zu den §§ 266 bis 275 LAG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitLehrlinge

open AustrianLawLean.Grundlagen
open AustrianLawLean.LAG

/-! ## Anfang und Ende der Lehre -/

/-- **Frage:** Ich habe am 1. März 2027 eine Lehre auf einem Hof in Österreich begonnen. Kann der Betrieb das Lehrverhältnis am 15. Mai ohne Angabe von Gründen lösen?
    **Antwort:** Ja. In den ersten drei Monaten kann jeder Teil das Lehrverhältnis ohne Grund lösen (§ 267 Abs 1 LAG). Das gilt auch für Sie. -/
theorem frage_lehre_probezeit :
    Lehrverhaeltnis.lag_probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 5, 15⟩ = .ja := by decide +kernel

/-- **Frage:** Meine Lehre auf einem Hof in Österreich endet am 30. Juni 2027 und ich beginne keine weitere Lehre. Muss mich der Betrieb im August noch beschäftigen?
    **Antwort:** Ja. Nach der Lehrzeit ist der Lehrling noch drei Monate im erlernten Beruf weiterzuverwenden (§ 266 Abs 7 LAG). Aus wirtschaftlichen Gründen kann der Betrieb davon befreit werden. -/
theorem frage_lehre_behaltezeit :
    Lehrverhaeltnis.lag_behaltezeitLaeuft false ⟨2027, 6, 30⟩ ⟨2027, 8, 2⟩ = .ja ∧
      Lehrverhaeltnis.lag_befreiungZuErteilen true .ja = .ja := by decide +kernel

/-- **Frage:** Ich mache eine Lehre auf einem Hof in Österreich und trete zum ersten Mal zur Facharbeiterprüfung an, noch während der Lehrzeit. Muss der Betrieb mir die Prüfungsgebühr ersetzen?
    **Antwort:** Ja. Beim ersten Antritt während der Lehrzeit oder der Behaltepflicht ersetzt der Betrieb die Prüfungstaxe (§ 270 Abs 8 LAG). -/
theorem frage_lehre_pruefungstaxe :
    Lehrverhaeltnis.lag_pruefungstaxeErsatz .lehrzeit .facharbeiterErstmalig = .ja := by decide

/-- **Frage:** Ich bin 17 und in Österreich in einer landwirtschaftlichen Lehre, aber nicht im Betrieb meiner Eltern. Wir unterschreiben mit Zustimmung meiner Eltern eine einvernehmliche Auflösung, ohne Bestätigung eines Gerichts oder der Arbeitnehmervertretung. Ist sie wirksam?
    **Antwort:** Nein. Nötig ist zusätzlich eine Bestätigung eines Gerichts oder der Arbeitnehmer-Interessenvertretung, dass Sie über die Auflösung belehrt wurden (§ 273 LAG). Bei der Heimlehre im elterlichen Betrieb gilt das nicht. -/
theorem frage_lehre_einvernehmlich :
    LehreEnde.lag_einvernehmlichWirksam false true true true false = .nein ∧
      LehreEnde.lag_einvernehmlichWirksam false true true true true = .ja := by decide

/-- **Frage:** Ich bin 19, meine Lehre auf einem Hof in Österreich dauert drei Jahre. Kann ich sie schriftlich im 23. Lehrmonat zum Ende des 24. Lehrmonats beenden, um in eine andere Ausbildung zu wechseln?
    **Antwort:** Ja. Bei mindestens dreijähriger Lehrzeit ist das Ende des 24. Lehrmonats ein zulässiger Termin, mit einem Monat Frist und in Schriftform (§ 275 Abs 1 LAG). -/
theorem frage_lehre_uebertritt :
    LehreEnde.lag_uebertrittWirksam { LehreEnde.muster with vonLehrberechtigten := false, terminMonat := 24, erklaerungLehrmonat := 23 } = .ja ∧
      LehreEnde.lag_uebertrittWirksam { LehreEnde.muster with vonLehrberechtigten := false, terminMonat := 24, erklaerungLehrmonat := 23, lehrzeitMonate := 30 } = .nein := by decide

end AustrianLawLean.Fragen.LandarbeitLehrlinge
