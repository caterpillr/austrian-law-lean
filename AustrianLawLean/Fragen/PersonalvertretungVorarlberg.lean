import AustrianLawLean.VlbgLPVG.Wahl
import AustrianLawLean.VlbgGPVG.Wahl
import AustrianLawLean.VlbgPV.Gemeinsam

/-!
# Fragen: Personalvertretung in Vorarlberg

Beispielfragen zu den Wahlen der Landes- und der Gemeinde-Personalvertretung in Vorarlberg (LPVG Gesetzesnummer 20000107, GPVG Gesetzesnummer
20000304). Die Antworten gelten für die Fassung am 1. Jänner 2027 und nur für Vorarlberg. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PersonalvertretungVorarlberg

open AustrianLawLean.VlbgLPVG.Wahl
open AustrianLawLean.VlbgGPVG.Wahl
open AustrianLawLean.VlbgPV.Gemeinsam
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie arbeiten beim Land Vorarlberg (nicht in einem Betrieb und nicht als Lehrperson an einer Pflichtschule oder einer land- und
forstwirtschaftlichen Schule) und gehören zu einem Wahlkörper mit 120 Dienstnehmern. Wie viele Personalvertreter werden gewählt?
**Antwort:** Drei Personalvertreter und drei Ersatzmitglieder (§ 22 Abs 3 lit c LPVG: 101 bis 200 Dienstnehmer; zum Geltungsbereich § 1 Abs 3). -/
theorem frage_lpvg_120 : VlbgLPVG.Wahl.zuWaehlen 120 = .eigener 3 := by
  decide

/-- **Frage:** Sie arbeiten in einer Gemeinde in Vorarlberg, die dauernd mindestens fünf Dienstnehmer beschäftigt, und gehören zu einem Wahlkörper
mit 15 Dienstnehmern. Wird dort eine Personalvertretung gewählt?
**Antwort:** Ja, zwei Personalvertreter und zwei Ersatzmitglieder (§ 22 Abs 3 lit b GPVG: 11 bis 20 Dienstnehmer). Bei dauernd weniger als fünf
Dienstnehmern der Gemeinde gibt es keine Personalvertretung (§ 1 Abs 1 GPVG). -/
theorem frage_gpvg_15 : VlbgGPVG.Wahl.zuWaehlen 15 = .eigener 2 := by
  decide

/-- **Frage:** Sie wollen in Vorarlberg als Landes- oder Gemeindebedienstete für die Personalvertretung kandidieren, in Ihrem Wahlkörper
sind zwei Personalvertreter zu wählen. Bis wann muss der Wahlvorschlag beim Wahlvorstand sein, und was braucht er?
**Antwort:** Spätestens vier Wochen vor dem Wahltag schriftlich, mit mindestens vier Unterstützern aus den Wahlberechtigten Ihres
Wahlkörpers, höchstens sechs Wahlwerbern, deren Zustimmung und Eintragung in die Wählerliste. Gibt der Wahlvorstand den Vorschlag wegen
Mängeln zurück, beheben Sie diese bis spätestens drei Wochen vor dem Wahltag, sonst gilt er als zurückgezogen. Fällt das Fristende auf ein
Wochenende oder einen Feiertag, reichen Sie schon am Werktag davor ein (§ 28 Abs 1 bis 3 LPVG und GPVG). -/
theorem frage_vlbg_wahlvorschlag : wahlvorschlagAbs2Erfuellt 2 4 6 .ja .ja = .ja ∧ wahlvorschlagAbs2Erfuellt 2 4 7 .ja .ja = .nein ∧
    einbringungRechtzeitig ⟨2027, 3, 17⟩ ⟨2027, 2, 17⟩ = .ja ∧ einbringungRechtzeitig ⟨2027, 3, 17⟩ ⟨2027, 2, 18⟩ = .nein ∧
    behebungRechtzeitig ⟨2027, 3, 17⟩ ⟨2027, 2, 24⟩ = .ja := by
  decide +kernel

/-- **Frage:** In Ihrer Gemeinde in Vorarlberg gibt es zwei Wahlkörper. In Ihrem wurden vier Personalvertreter und Ersatzmitglieder gewählt.
Zwei davon verlieren ihre Mitgliedschaft durch Erlöschen. Muss nachgewählt werden?
**Antwort:** Nein. Zwei von vier sind nicht unter der Hälfte (§ 37 Abs 1 GPVG). Bliebe in diesem Wahlkörper nur eine Person, gäbe es eine Nachwahl. -/
theorem frage_nachwahl : nachwahlGemeinde true 4 2 = some false ∧ nachwahlGemeinde true 4 1 = some true := by
  decide

/-- **Frage:** Sie sind Personalvertreterin oder Personalvertreter beim Land oder in einer Gemeinde in Vorarlberg, haben in dieser Funktionsdauer schon
drei Tage für Schulungen genommen und beantragen für eine Schulung, die Ihrer Funktion dient und so lange dauert, sechs weitere. Wie viele davon
bekommen Sie ohne Kürzung der Bezüge?
**Antwort:** Vier Tage, gezählt wie die drei verbrauchten. Die Grenze sind sieben Tage je Funktionsdauer, und nur die erforderliche Zeit zählt
(§ 17 Abs 1 und 2 der beiden Personalvertretungsgesetze). Ob Kalender- oder Diensttage gemeint sind, sagt der Text nicht. -/
theorem frage_vlbg_schulung : schulungAnspruch 3 6 = 4 := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungVorarlberg
