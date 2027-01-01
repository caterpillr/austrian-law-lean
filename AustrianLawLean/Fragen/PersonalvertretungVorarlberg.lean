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

/-- **Frage:** Ich arbeite beim Land Vorarlberg (nicht in einem Betrieb und nicht als Lehrperson an einer Pflichtschule oder einer land- und
forstwirtschaftlichen Schule) und gehöre zu einem Wahlkörper mit 120 Dienstnehmern. Wie viele Personalvertreter werden gewählt?
**Antwort:** Drei Personalvertreter und drei Ersatzmitglieder (§ 22 Abs 3 lit c LPVG: 101 bis 200 Dienstnehmer; zum Geltungsbereich § 1 Abs 3). -/
theorem frage_lpvg_120 : VlbgLPVG.Wahl.zuWaehlen 120 = .eigener 3 := by
  decide

/-- **Frage:** Ich arbeite in einer Gemeinde in Vorarlberg, die dauernd mindestens fünf Dienstnehmer beschäftigt, und gehöre zu einem Wahlkörper
mit 15 Dienstnehmern. Wird dort eine Personalvertretung gewählt?
**Antwort:** Ja, zwei Personalvertreter und zwei Ersatzmitglieder (§ 22 Abs 3 lit b GPVG: 11 bis 20 Dienstnehmer). Bei dauernd weniger als fünf
Dienstnehmern der Gemeinde gibt es keine Personalvertretung (§ 1 Abs 1 GPVG). -/
theorem frage_gpvg_15 : VlbgGPVG.Wahl.zuWaehlen 15 = .eigener 2 := by
  decide

/-- **Frage:** In Vorarlberg: Wie viele Unterstützungsunterschriften braucht ein Wahlvorschlag, wenn zwei Personalvertreter zu wählen sind?
**Antwort:** Mindestens vier Unterstützer und höchstens sechs Wahlwerber (§ 28 Abs 2 LPVG und GPVG: doppelt so viele Unterstützer, höchstens
das Dreifache an Wahlwerbern). Sieben Wahlwerber sind zu viel, auch wenn alle anderen Voraussetzungen erfüllt sind. -/
theorem frage_vlbg_wahlvorschlag : wahlvorschlagWirksam 2 4 6 .ja .ja = .ja ∧ wahlvorschlagWirksam 2 4 7 .ja .ja = .nein := by
  decide

/-- **Frage:** In Vorarlberg: In meiner Gemeinde sind zwei Wahlkörper. In meinem wurden vier Personalvertreter und Ersatzmitglieder gewählt.
Zwei davon verlieren ihre Mitgliedschaft durch Erlöschen. Muss nachgewählt werden?
**Antwort:** Nein. Zwei von vier sind nicht unter der Hälfte (§ 37 Abs 1 GPVG). Bliebe in diesem Wahlkörper nur eine Person, gäbe es eine Nachwahl. -/
theorem frage_nachwahl : nachwahlGemeinde true 4 2 = some false ∧ nachwahlGemeinde true 4 1 = some true := by
  decide

/-- **Frage:** In Vorarlberg: Eine Personalvertreterin hat in dieser Funktionsdauer schon drei Tage für Schulungen genommen und beantragt
für eine Schulung, die ihrer Funktion dient und so lange dauert, sechs weitere. Wie viele davon bekommt sie ohne Gehaltskürzung?
**Antwort:** Vier Tage, gezählt wie die drei verbrauchten. Die Grenze sind sieben Tage je Funktionsdauer, und nur die erforderliche Zeit zählt
(§ 17 Abs 1 und 2 LPVG). Ob Kalender- oder Diensttage gemeint sind, sagt der Text nicht. -/
theorem frage_vlbg_schulung : schulungAnspruch 3 6 = 4 := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungVorarlberg
