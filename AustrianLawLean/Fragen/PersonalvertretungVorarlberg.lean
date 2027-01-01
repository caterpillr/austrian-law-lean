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

/-- **Frage:** Ich arbeite in einer Dienststelle des Landes Vorarlberg mit 120 Bediensteten. Wie viele Personalvertreter werden gewählt?
**Antwort:** Drei Personalvertreter und drei Ersatzmitglieder (§ 22 Abs 3 lit c LPVG: 101 bis 200 Bedienstete). -/
theorem frage_lpvg_120 : VlbgLPVG.Wahl.zuWaehlen 120 = .eigener 3 := by
  decide

/-- **Frage:** Ich arbeite in einer Gemeinde in Vorarlberg, in einer Dienststelle mit 15 Bediensteten. Wird dort überhaupt eine
Personalvertretung gewählt?
**Antwort:** Ja. Zwei Personalvertreter und zwei Ersatzmitglieder (§ 22 Abs 3 lit b GPVG: 11 bis 20 Bedienstete). Das gilt, weil die
Dienststelle mindestens fünf Dienstnehmer hat. -/
theorem frage_gpvg_15 : VlbgGPVG.Wahl.zuWaehlen 15 = .eigener 2 := by
  decide

/-- **Frage:** In Vorarlberg: Wie viele Unterstützungsunterschriften braucht ein Wahlvorschlag, wenn zwei Personalvertreter zu wählen sind?
**Antwort:** Mindestens vier Unterstützer und höchstens sechs Wahlwerber (§ 28 Abs 2 LPVG und GPVG: doppelt so viele Unterstützer, höchstens
das Dreifache an Wahlwerbern). Sieben Wahlwerber sind zu viel, auch wenn alle anderen Voraussetzungen erfüllt sind. -/
theorem frage_vlbg_wahlvorschlag : wahlvorschlagWirksam 2 4 6 .ja .ja = .ja ∧ wahlvorschlagWirksam 2 4 7 .ja .ja = .nein := by
  decide

/-- **Frage:** In Vorarlberg: In meiner Gemeinde sind zwei Wahlkörper. Scheiden zwei von vier gewählten Personalvertretern und Ersatzmitgliedern aus,
muss nachgewählt werden?
**Antwort:** Nein. Bleiben zwei von vier, ist das nicht unter die Hälfte, also gibt es keine Nachwahl (§ 37 Abs 1 GPVG; in Gemeinden mit
mehreren Wahlkörpern). Bleibt nur einer, wäre es unter der Hälfte und es gäbe eine Nachwahl. -/
theorem frage_nachwahl : nachwahlGemeinde true 4 2 = some false ∧ nachwahlGemeinde true 4 1 = some true := by
  decide

/-- **Frage:** In Vorarlberg: Eine Personalvertreterin hat in dieser Funktionsdauer schon drei Tage für Schulungen genommen und beantragt
sechs weitere. Wie viele davon bekommt sie ohne Gehaltskürzung?
**Antwort:** Vier weitere Tage, wenn es Diensttage sind. Ob das Gesetz Kalender- oder Diensttage meint, sagt der Text nicht; das ist offen
(§ 17 Abs 1 LPVG). Die Grenze sind sieben Tage je Funktionsdauer. -/
theorem frage_vlbg_schulung : schulungAnspruch 3 6 = 4 := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungVorarlberg
