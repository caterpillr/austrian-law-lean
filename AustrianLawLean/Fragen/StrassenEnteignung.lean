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

/-- Mein Grundstück wurde in Niederösterreich im März 2016 rechtskräftig enteignet, die Straße wurde nie gebaut. Kann ich im März 2027
    noch die Rückübereignung beantragen? **Nein**, ohne Ausführungsfrist ist der Anspruch nach zehn Jahren erloschen. -/
theorem frage_noe_zehn_jahre :
    AustrianLawLean.NOeStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨2016, 3, 1⟩ none 0 none ⟨2027, 3, 1⟩ = some .erloschen := by
  decide

/-- Derselbe Fall, aber die Landesregierung hatte dem Straßenerhalter eine Ausführungsfrist von einem Jahr bestimmt, die er nicht
    eingehalten hat. Ist der Antrag am 1. März 2027 noch rechtzeitig? **Ja**, die Ausführungsfrist zählt in Niederösterreich nicht in die
    zehn Jahre. -/
theorem frage_noe_ausfuehrungsfrist :
    AustrianLawLean.NOeStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨2016, 3, 1⟩ none 365 (some .nein) ⟨2027, 3, 1⟩
      = some .stattzugeben := by decide

/-- Kann das Burgenland dem Straßenerhalter eine Ausführungsfrist von 13 Monaten setzen? **Nein**, höchstens ein Jahr. -/
theorem frage_bgld_frist :
    AustrianLawLean.BgldStrG.Enteignung.ausfuehrungsfristZulaessig ⟨2026, 1, 15⟩ ⟨2027, 2, 15⟩ = some false := by decide

/-- Im Burgenland wird mein Hauptwohnsitz enteignet. Der Schaden wird mit 150 000 Euro bewertet, eine nach Größe und Ausstattung ausreichende Wohnung kostet
    220 000 Euro. Bekomme ich wenigstens 220 000 Euro? **Ja**. -/
theorem frage_bgld_wohnung :
    AustrianLawLean.BgldStrG.Enteignung.entschaedigungMindestens true 15000000 22000000 = 22000000 := by decide

/-- In Salzburg wurde 1990 enteignet und die Fläche nie verwendet. Konnte ich 2012 noch die Rückübereignung beantragen? **Nein**, die
    Fristen begannen am 1. Oktober 2001 und endeten nach zehn Jahren. -/
theorem frage_sbg_alt :
    AustrianLawLean.SbgStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨1990, 5, 2⟩ ⟨1991, 1, 1⟩ none none ⟨2012, 1, 9⟩
      = some .erloschen := by decide

/-- In Salzburg habe ich nach Vorarbeiten für eine Straße einen Schaden bemerkt. Kann ich ihn sieben Monate später noch bei der
    Bezirksverwaltungsbehörde geltend machen? **Nein**, die Frist ist sechs Monate. -/
theorem frage_sbg_vorarbeiten :
    AustrianLawLean.SbgStrG.Enteignung.vorarbeitenAnspruchRechtzeitig beispielKalender ⟨2026, 1, 7⟩ ⟨2026, 8, 7⟩ = some .nein := by decide

/-- In Vorarlberg werde ich enteignet, die Entschädigung wird mit 1 Million Euro festgesetzt. Bekomme ich als
    Enteigneter 1,5 Prozent (15 000 Euro) als Pauschale? **Nein**, höchstens 7 500 Euro. -/
theorem frage_vbg_pauschale :
    AustrianLawLean.VbgStrG.Enteignung.kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .nein 100000000
      = some (.pauschal (750000 * 1000)) := by decide

/-- Vorarlberg: Die Frist zur Durchführung läuft noch. Kann ich vier Jahre nach der rechtskräftigen Enteignung schon die
    Rückübereignung verlangen, wenn die Frist sechs Jahre beträgt? **Nein**, erst nach ihrem Ablauf. -/
theorem frage_vbg_frueh :
    AustrianLawLean.VbgStrG.Enteignung.rueckuebereignung beispielKalender .ja ⟨2022, 3, 1⟩ (some ⟨2028, 3, 1⟩) none ⟨2026, 3, 2⟩
      = some .zuFrueh := by decide

end AustrianLawLean.Fragen.StrassenEnteignung
