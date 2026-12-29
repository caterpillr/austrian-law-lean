import AustrianLawLean.VVG.Zwangsmittel
import AustrianLawLean.VEG.Einziehung
import AustrianLawLean.KraftlG.Aufgebot

/-!
# Fragen: Verwaltungsvollstreckung, Verwahrung und Kraftloserklärung

Beispielfragen an die Module `VVG.Zwangsmittel`, `VEG.Einziehung` und `KraftlG.Aufgebot`. Die Antworten gelten im Modell; die Annahmen
(Lesarten, Fassungen, Eingaben) stehen in den Kopfteilen der Module. Die Fassungen der RIS-Abfragen vom 29. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verwaltungsvollstreckung

/-! ## Zwangsgeld und Haft nach dem Verwaltungsvollstreckungsgesetz -/

open AustrianLawLean.VVG.Zwangsmittel in
/-- **Frage:** Die Behörde in Österreich droht Ihnen am 15. März 2026 ein Zwangsgeld von 2 500 Euro an, weil Sie etwas nicht dulden.
    Ist das zulässig?
    **Antwort:** Nein. Je Fall sind höchstens 2 000 Euro erlaubt (§ 5 Abs 3 VVG). Etwas anderes gilt nur, wenn eine Vorschrift zum
    jeweiligen Fachgebiet einen anderen Betrag festlegt. -/
theorem frage_zwangsgeld_hoechst : zwangsgeldBetragZulaessig ⟨2026, 3, 15⟩ 250000 .nein = .nein := by decide

open AustrianLawLean.VVG.Zwangsmittel in
/-- **Frage:** Im Jänner 2021 will eine Behörde in Österreich Sie dazu bringen, etwas zu unterlassen. Konnte sie dafür Haft einsetzen?
    **Antwort:** Ja, das Gesetz sah damals die Haft vor (§ 5 Abs 1 VVG). Je Fall waren es höchstens vier Wochen. Ob die Haft in Ihrem
    Fall verhängt werden durfte, ist damit nicht gesagt. -/
theorem frage_haft_2021 : haftAlsZwangsmittelVorgesehen ⟨2021, 1, 15⟩ .unterlassung = .ja := by decide

/-! ## Gerichtliche Verwahrung und Einziehung -/

open AustrianLawLean.VEG.Einziehung in
/-- **Frage:** Ein Gericht in Österreich verwahrt seit dem 1. Mai 2025 Bargeld von 10 000 Euro, die Bekanntmachung erschien am
    1. Februar 2026. Darf der Bund das Geld am 5. Mai 2026 einziehen?
    **Antwort:** Das steht noch nicht fest. Das Jahr ab der Hinterlegung und die drei Monate ab der Bekanntmachung sind vorbei (§ 7
    Abs 1 und § 11 Abs 4 VEG). Die Einziehung braucht aber noch weitere Schritte des Gerichts. Hat etwas die Frist angehalten, ist sie
    noch nicht abgelaufen. -/
theorem frage_einziehung_ein_jahr :
    einziehungFristErfuellt ⟨2025, 5, 1⟩ ⟨2026, 5, 5⟩ 1000000 false = .ja ∧
    einziehungAusgesprochenZulaessig ⟨2026, 2, 1⟩ ⟨2026, 5, 5⟩ = .offen := by decide

open AustrianLawLean.VEG.Einziehung in
/-- **Frage:** Bei einem Gericht in Österreich liegen für Sie zwei Teile zu je 5 000 Euro. Kann der Bund sie schon nach einem Jahr
    einziehen?
    **Antwort:** Ja, es gilt die Frist von einem Jahr. Die Werte der Teile werden zusammengezählt, und 10 000 Euro liegen noch an der
    Grenze (§ 7 Abs 1 VEG). -/
theorem frage_zwei_teile : einziehungsfristJahre (wertGesamt [500000, 500000]) = 1 := by decide

/-! ## Aufgebot und Kraftloserklärung -/

open AustrianLawLean.KraftlG.Aufgebot in
/-- **Frage:** Ein Wertpapier, das auf den Inhaber lautet und das Sie besitzen, soll in Österreich für kraftlos erklärt werden. Die erste
    Kundmachung im Anzeiger war am 16. März 2026, die Frist ist ein Jahr. Können Sie sich am 16. März 2027 noch melden?
    **Antwort:** Ja, die Meldung ist noch rechtzeitig. Die Frist beginnt bei solchen Papieren mit der ersten Kundmachung im Anzeiger
    und dauert ein Jahr (§§ 7 und 8 KraftlG). -/
theorem frage_aufgebot_anmeldung : anmeldungFristgerecht .inhaberpapier 12 ⟨2026, 3, 16⟩ ⟨2027, 3, 16⟩ = .ja := by decide +kernel

open AustrianLawLean.KraftlG.Aufgebot in
/-- **Frage:** Die Bekanntmachung zu Ihrer verlorenen Urkunde erschien in Österreich am 15. März 2026 mit sechs Monaten Frist. Darf das
    Gericht die Urkunde am 15. September 2026 schon für kraftlos erklären?
    **Antwort:** Nein. An diesem Tag läuft die Frist von sechs Monaten noch (§ 7 KraftlG). Erst wenn sie abgelaufen ist, darf das
    Gericht entscheiden (§ 12 Abs 2). -/
theorem frage_kraftlos_zu_frueh : kraftloserklaerungFristAbgelaufen .sonstige 6 ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .nein := by decide

open AustrianLawLean.KraftlG.Aufgebot in
/-- **Frage:** Eine Verlustanzeige läuft seit März 2026 in Österreich. Darf sie am 1. Juni 2026 noch erscheinen?
    **Antwort:** Nein. Die Bekanntmachung darf höchstens bis zum Ende des zweiten Kalendermonats nach ihrem Beginn laufen, also bis
    31. Mai 2026 (§ 14 Abs 2 KraftlG). -/
theorem frage_verlustanzeige_zu_spaet : verlustanzeigeLaeuft ⟨2026, 3, 15⟩ ⟨2026, 6, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.Verwaltungsvollstreckung
