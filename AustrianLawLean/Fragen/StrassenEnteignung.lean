import AustrianLawLean.BgldStrG.Enteignung
import AustrianLawLean.SbgStrG.Enteignung
import AustrianLawLean.VbgStrG.Enteignung

/-!
# Fragen: Enteignung für Landesstraßen in Niederösterreich, Burgenland, Salzburg und Vorarlberg

Beispielfragen an die Module `NOeStrG.Enteignung`, `BgldStrG.Enteignung`, `SbgStrG.Enteignung` und `VbgStrG.Enteignung`. Die Antworten
gelten im Modell (siehe Dateikopf der Module), Stand der Landesgesetze laut RIS am 24. 12. 2026. Samstage, Sonntage und Feiertage
werden nur mit dem leeren Feiertagskalender der Beispiele berücksichtigt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenEnteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.NOeStrG.Enteignung (beispielKalender)

/-- **Frage:** Ihr Grundstück in Niederösterreich wurde im März 2016 rechtskräftig enteignet, die Straße wurde nie gebaut. Können Sie im
    März 2027 noch verlangen, das Grundstück zurückzubekommen (Rückübereignung)? **Antwort:** Nein, ohne Ausführungsfrist ist das Recht nach
    zehn Jahren erloschen. (§ 11a Abs 2 NÖ Straßengesetz 1999) -/
theorem frage_noe_zehn_jahre :
    AustrianLawLean.NOeStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨2016, 3, 1⟩ none 0 none ⟨2027, 3, 1⟩ = some .erloschen := by
  decide

/-- **Frage:** Derselbe Fall, aber die Landesregierung hat dem Straßenerhalter ein Jahr Zeit zur Ausführung gegeben, und er hat es nicht
    genutzt. Ist Ihr Antrag am 1. März 2027 noch rechtzeitig? **Antwort:** Ja, in Niederösterreich zählt diese Ausführungsfrist nicht in die
    zehn Jahre. (§ 11a Abs 2 NÖ Straßengesetz 1999) -/
theorem frage_noe_ausfuehrungsfrist :
    AustrianLawLean.NOeStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨2016, 3, 1⟩ none 365 (some .nein) ⟨2027, 3, 1⟩
      = some .stattzugeben := by decide

/-- **Frage:** Kann die Behörde im Burgenland dem Straßenerhalter 13 Monate Zeit geben, die Straße auszuführen? **Antwort:** Nein, diese
    Frist darf höchstens ein Jahr dauern. (§ 31 Abs 1 Bgld. Straßengesetz 2005) -/
theorem frage_bgld_frist :
    AustrianLawLean.BgldStrG.Enteignung.ausfuehrungsfristZulaessig ⟨2026, 1, 15⟩ ⟨2027, 2, 15⟩ = some false := by decide

/-- **Frage:** Im Burgenland wird Ihr Hauptwohnsitz enteignet. Der Schaden wird mit 150 000 Euro bewertet, eine nach Größe und
    Ausstattung ausreichende Wohnung kostet 220 000 Euro. Bekommen Sie wenigstens 220 000 Euro? **Antwort:** Ja, die Entschädigung muss so
    hoch sein, dass Sie eine solche Wohnung erwerben können. (§ 28 Abs 3 Bgld. Straßengesetz 2005) -/
theorem frage_bgld_wohnung :
    AustrianLawLean.BgldStrG.Enteignung.entschaedigungMindestens true 15000000 22000000 = 22000000 := by decide

/-- **Frage:** Ihr Grundstück in Salzburg wurde 1990 enteignet und nie verwendet. Konnten Sie 2012 noch verlangen, es zurückzubekommen?
    **Antwort:** Nein, für solche alten Fälle begannen die Fristen am 1. Oktober 2001, und das Recht erlosch spätestens nach zehn Jahren.
    (§§ 15a Abs 1, 47 Abs 3 Salzburger Landesstraßengesetz 1972) -/
theorem frage_sbg_alt :
    AustrianLawLean.SbgStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨1990, 5, 2⟩ ⟨1991, 1, 1⟩ none none ⟨2012, 1, 9⟩
      = some .erloschen := by decide

/-- **Frage:** Nach Vorarbeiten für eine Straße in Salzburg bemerken Sie einen Schaden. Können Sie ihn noch sieben Monate später bei der
    Bezirksverwaltungsbehörde geltend machen? **Antwort:** Nein, dafür haben Sie nur sechs Monate, ab dem Tag, an dem Sie vom Schaden
    erfahren. (§ 16 Abs 2 Salzburger Landesstraßengesetz 1972) -/
theorem frage_sbg_vorarbeiten :
    AustrianLawLean.SbgStrG.Enteignung.vorarbeitenAnspruchRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 8, 7⟩ = some .nein := by decide

/-- **Frage:** In Vorarlberg werden Sie enteignet, die Entschädigung wird mit 1 Million Euro festgesetzt. Bekommen Sie für Ihre Kosten
    1,5 Prozent davon, also 15 000 Euro? **Antwort:** Nein, die Pauschale beträgt höchstens 7 500 Euro. (§ 52 Abs 5 Vorarlberger
    Straßengesetz) -/
theorem frage_vbg_pauschale :
    AustrianLawLean.VbgStrG.Enteignung.kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .nein 100000000
      = some (.pauschal (750000 * 1000)) := by decide

/-- **Frage:** In Vorarlberg wurde Ihr Grundstück 2022 enteignet, die Straße muss bis 2028 gebaut sein. Können Sie 2026 schon verlangen, es
    zurückzubekommen? **Antwort:** Nein, erst wenn diese Frist abgelaufen ist. (§ 52 Vorarlberger Straßengesetz mit § 37 Abs 1 EisbEG) -/
theorem frage_vbg_frueh :
    AustrianLawLean.VbgStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨2022, 3, 1⟩ (some ⟨2028, 3, 1⟩) none ⟨2026, 3, 2⟩
      = some .zuFrueh := by decide

end AustrianLawLean.Fragen.StrassenEnteignung
