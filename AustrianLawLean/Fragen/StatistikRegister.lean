import AustrianLawLean.RZG.Stichtag
import AustrianLawLean.BStatG.Klassifikation

/-!
# Fragen: Registerzählung und Klassifizierung nach dem Bundesstatistikgesetz

Beispielfragen an `RZG/Stichtag.lean` (Registerzählungsgesetz, §§ 1 und 7) und `BStatG/Klassifikation.lean` (Bundesstatistikgesetz 2000,
§ 21). Jede Antwort nennt den Paragraphen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StatistikRegister

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Zählung 2021: Zuzug aus dem Ausland -/

open AustrianLawLean.RZG.Stichtag in
/-- **Frage:** Ich bin aus dem Ausland nach Österreich gezogen. Am Stichtag der Registerzählung (31. Oktober 2021) habe ich hier einen
    Hauptwohnsitz, der den Stichtag ununterbrochen einschließt. Ab wie vielen Tagen zähle ich bei der Zählung mit?
    **Antwort:** Ja, ab 91 Tagen mit Hauptwohnsitz im Inland, die den Stichtag einschließen. Bis 89 Tage zählt man nicht mit (Nein). Bei genau
    90 Tagen ist es offen, weil der Wortlaut „mindestens über 90“ sowohl 90 als auch 91 Tage meinen kann. Ergibt die Prüfung des
    Hauptwohnsitzes, dass Sie ihn in Wahrheit nicht hatten, ändert das die Antwort (§ 7 Abs 3 und § 5 Abs 4 RZG). -/
theorem frage_zuzug_ab_91_tagen :
    zuzugAusAuslandZaehlt 91 = .ja ∧ zuzugAusAuslandZaehlt 90 = .offen ∧ zuzugAusAuslandZaehlt 89 = .nein := by
  decide

open AustrianLawLean.RZG.Stichtag in
/-- **Frage:** Mein Hauptwohnsitz war am Stichtag nicht in Österreich. Ich hatte ihn vor dem Stichtag 90 Tage hier und nach dem Stichtag
    90 Tage, und zwischen Abmeldung und Anmeldung liegen 89 Tage. Zählt man mich trotzdem bei der Registerzählung?
    **Antwort:** Ja. Die Zeiten vor und nach dem Stichtag müssen je mindestens 90 Tage sein, und die Lücke weniger als 90 Tage (§ 7 Abs 4 RZG).
    Mit einer Lücke von 90 Tagen oder mehr zählt man nicht nach diesem Absatz (Nein). -/
theorem frage_ohne_stichtag_luecke_89 :
    ohneStichtagHauptwohnsitzZaehlt 90 90 89 = .ja ∧ ohneStichtagHauptwohnsitzZaehlt 90 90 90 = .nein := by
  decide

/-! ## Klassifizierung: Einspruch gegen die Zuordnung -/

open AustrianLawLean.BStatG.Klassifikation in
/-- **Frage:** Die Statistik Austria hat meiner Firma in Österreich eine andere Wirtschaftsklasse zugeordnet, die Mitteilung wurde am Sonntag,
    1. März 2026, versandt. Bis wann kann ich einen Antrag auf einen Bescheid stellen?
    **Antwort:** Ja, bis Montag, 30. März 2026. Am Dienstag, 31. März 2026, ist der Antrag zu spät (Nein). Der Sonntag als letzter Tag der vier
    Wochen verschiebt die Frist auf den nächsten Werktag. Das gilt, wenn der Tag der Versendung zählt und der Antrag am genannten Tag
    bei der Statistik Austria einlangt; ob der Postweg eingerechnet wird, ist offen (§ 21 Abs 4 BStatG). -/
theorem frage_einspruch_bis_30_maerz :
    antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide +kernel

open AustrianLawLean.BStatG.Klassifikation in
/-- **Frage:** Die Mitteilung wurde in Österreich am 26. November 2026 versandt. Kann ich den Antrag noch bis Weihnachten einbringen?
    **Antwort:** Ja, bis zum 24. Dezember 2026 ist der Antrag jedenfalls rechtzeitig. Langt er erst nach dem 28. Dezember 2026 ein, ist er zu spät, außer Zugang oder Postweg verschieben den Beginn oder das Ende, was
    offen ist. Dazwischen
    hängt es davon ab, ob der freie Tag des § 33 Abs 2 AVG (24. Dezember) gilt, und das ist nicht geklärt (§ 21 Abs 4 BStatG). -/
theorem frage_einspruch_heiligabend :
    antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 24⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 25⟩ = .offen ∧
    antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 29⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.StatistikRegister
