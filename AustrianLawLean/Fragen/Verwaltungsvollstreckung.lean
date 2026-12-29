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
/-- **Frage:** Die Behörde droht mir am 15. März 2026 ein Zwangsgeld von 2 500 Euro an, weil ich eine Duldung nicht erfülle. Ist das zulässig?
    **Antwort:** Nein, nach § 5 Abs 3 VVG sind es je Fall höchstens 2 000 Euro, soweit keine Verwaltungsvorschrift etwas anderes bestimmt. -/
theorem frage_zwangsgeld_hoechst : zwangsgeldBetragZulaessig ⟨2026, 3, 15⟩ 250000 .nein = .nein := by decide

open AustrianLawLean.VVG.Zwangsmittel in
/-- **Frage:** Im Jänner 2021 soll mich die Vollstreckungsbehörde zu einer Unterlassung anhalten. Ist dafür Haft als Zwangsmittel
    vorgesehen?
    **Antwort:** Ja, § 5 Abs 1 VVG in der Fassung von 2008 bis 2021 nennt die Haft; je Fall höchstens vier Wochen (§ 5 Abs 3). Ob sie
    im Einzelfall verhängt werden darf, ist damit nicht gesagt. -/
theorem frage_haft_2021 : haftAlsZwangsmittelVorgesehen ⟨2021, 1, 15⟩ .unterlassung = .ja := by decide

/-! ## Gerichtliche Verwahrung und Einziehung -/

open AustrianLawLean.VEG.Einziehung in
/-- **Frage:** Ein Gericht hat am 1. Mai 2025 Bargeld von 10 000 Euro verwahrt, das Edikt wurde am 1. Februar 2026 kundgemacht.
    Darf der Bund es am 5. Mai 2026 einziehen?
    **Antwort:** Offen. Die Frist von einem Jahr (§ 7 Abs 1 VEG) ist abgelaufen, sofern sie nicht nach § 8 gehemmt war, und die drei
    Monate seit der Kundmachung im Edikt (§ 11 Abs 4) sind vorbei. Beides genügt nicht für ein Ja: Die weiteren Voraussetzungen, etwa
    nach § 11 Abs 1 bis 3 und 5, prüft das Modell nicht. -/
theorem frage_einziehung_ein_jahr :
    einziehungFristErfuellt ⟨2025, 5, 1⟩ ⟨2026, 5, 5⟩ 1000000 false = .ja ∧
    einziehungAusgesprochenZulaessig ⟨2026, 2, 1⟩ ⟨2026, 5, 5⟩ = .offen := by decide

open AustrianLawLean.VEG.Einziehung in
/-- **Frage:** Die Verwahrung besteht aus zwei Teilen zu je 5 000 Euro. Gilt die Einjahresfrist?
    **Antwort:** Ja, die Teile werden zusammengerechnet (§ 7 Abs 1 Satz 2 VEG); die Summe von 10 000 Euro liegt noch in der Einjahresfrist. -/
theorem frage_zwei_teile : einziehungsfristJahre (wertGesamt [500000, 500000]) = 1 := by decide

/-! ## Aufgebot und Kraftloserklärung -/

open AustrianLawLean.KraftlG.Aufgebot in
/-- **Frage:** Ich halte ein auf den Inhaber lautendes Wertpapier, das aufgeboten ist; das Edikt nennt ein Jahr, die erste Kundmachung im Anzeiger war am
    16. März 2026. Kann ich mich am 16. März 2027 noch rechtzeitig melden?
    **Antwort:** Ja, die Aufgebotsfrist beträgt ein Jahr (§ 7 Z 1 KraftlG) und läuft bei diesen Urkunden ab der ersten Kundmachung im
    Anzeiger (§ 8). Der 16. März 2027 ist kein freier Tag. -/
theorem frage_aufgebot_anmeldung : anmeldungFristgerecht .inhaberpapier 12 ⟨2026, 3, 16⟩ ⟨2027, 3, 16⟩ = .ja := by decide +kernel

open AustrianLawLean.KraftlG.Aufgebot in
/-- **Frage:** Das Aufgebot einer sonstigen Urkunde begann am 15. März 2026, das Edikt nennt sechs Monate. Darf das Gericht die Urkunde am 15. September 2026 schon für
    kraftlos erklären?
    **Antwort:** Nein, die Frist von sechs Monaten (§ 7 Z 3 KraftlG) läuft an diesem Tag noch; der Beschluss setzt den fruchtlosen Ablauf voraus (§ 12 Abs 2). -/
theorem frage_kraftlos_zu_frueh : kraftloserklaerungFristAbgelaufen .sonstige 6 ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .nein := by decide

open AustrianLawLean.KraftlG.Aufgebot in
/-- **Frage:** Der Anzeiger soll am 1. Juni 2026 noch eine Verlustanzeige bringen, die im März 2026 begonnen hat. Ist das noch zulässig?
    **Antwort:** Nein, nach § 14 Abs 2 KraftlG läuft die Bekanntmachung höchstens bis zum Ende des zweiten Kalendermonats nach ihrem Beginn, also bis 31. Mai 2026. -/
theorem frage_verlustanzeige_zu_spaet : verlustanzeigeLaeuft ⟨2026, 3, 15⟩ ⟨2026, 6, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.Verwaltungsvollstreckung
