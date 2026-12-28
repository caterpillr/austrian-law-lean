import AustrianLawLean.KFG.Kindersitz
import AustrianLawLean.KFG.Mitfahren
import AustrianLawLean.KFG.GurtUndHelm
import AustrianLawLean.KFG.Beladung
import AustrianLawLean.KFG.Anhaenger
import AustrianLawLean.KFG.VorDerFahrt

/-!
# Fragen: Kinder, Hunde, Ladung und Anhänger

Alltagsfragen dazu, wer und was in Österreich im Auto, am Motorrad und auf dem Anhänger mitfahren darf (§§ 101, 102, 104 und 106 KFG). Die Antworten gelten im Modell (siehe Dateikopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MitfahrenUndLadung

open AustrianLawLean.KFG

open Kindersitz in
/-- **Frage:** Bis wann braucht mein Kind in Österreich einen Kindersitz, und wo darf die Babyschale stehen?
    **Antwort:** Unter 14 Jahren braucht es einen Kindersitz, solange es kleiner als 135 cm ist (§ 106 Abs 5 KFG). Ab 135 cm genügt der Gurt. Eine Babyschale gegen die Fahrtrichtung dürfen Sie nicht auf einen Sitz mit aktivem Airbag vorne stellen. Schalten Sie den Airbag aus oder nehmen Sie die Rückbank. -/
theorem frage_kindersitz_airbag :
    sicherung 8 134 = .rueckhalteeinrichtung ∧ sicherung 8 135 = .gurt ∧ sicherung 14 134 = .nichtGeregelt ∧ airbagErlaubtSitz true .aktiv = false ∧ airbagErlaubtSitz true .ausgeschaltet = true ∧ airbagErlaubtSitz true .keiner = true := by decide

open Kindersitz in
/-- **Frage:** Brauche ich für mein Kind im Taxi einen Kindersitz?
    **Antwort:** Nein, bei einer bezahlten Taxifahrt in Österreich nicht (§ 106 Abs 6 KFG). Ohne Kindersitz muss das Kind aber hinten sitzen. Anschnallen muss es sich trotzdem, außer es ist für den Gurt zu klein (§ 106 Abs 2 und 3). Die Ausnahme gilt nicht für Schülertransporte und nicht, wenn jemand das Taxi privat fährt (VwGH Ro 2015/02/0002). Sicherer ist immer ein Kindersitz. -/
theorem frage_taxi_kindersitz :
    befreit (.taxi true false) = .ja ∧ ungesichertVorne (.taxi true false) = some false ∧ befreit (.taxi true true) = .nein ∧ befreit (.taxi false false) = .nein ∧
    GurtUndHelm.gurtpflichtKind (befreit (.taxi true false) != .ja) true .keiner = some .ja ∧ GurtUndHelm.gurtpflichtKind (befreit (.taxi true false) != .ja) true .koerperlichUnmoeglich = some .nein := by decide

open Mitfahren in
/-- **Frage:** Ab welchem Alter darf mein Kind in Österreich am Motorrad, Moped oder Traktor mitfahren?
    **Antwort:** Am Motorrad ab 12, und nur wenn die Füße die Rasten erreichen (§ 106 Abs 12 KFG). Am Moped geht es früher, unter 8 Jahren aber nur in einem Kindersitz. Am Traktor darf ein Kind ab 5 auf dem Beifahrersitz mitfahren, unter 12 nur in einer geschlossenen Kabine. Auf Motorrad und Moped braucht es einen Helm. -/
theorem frage_kind_motorrad :
    zweiradMitfahren (.motorrad true) 11 = false ∧ zweiradMitfahren (.motorrad true) 12 = true ∧ zweiradMitfahren (.motorrad false) 12 = false ∧ zweiradMitfahren (.moped false) 7 = false ∧ zweiradMitfahren (.moped true) 7 = true ∧ zweiradMitfahren (.moped false) 8 = true ∧
    traktorsitzErlaubt 4 true = false ∧ traktorsitzErlaubt 5 true = true ∧ traktorsitzErlaubt 11 false = false ∧ traktorsitzErlaubt 12 false = true ∧ GurtUndHelm.helmpflicht .kraftrad .keine = .ja := by decide

open Mitfahren in
/-- **Frage:** Darf ich in meinem Fünfsitzer sechs Personen mitnehmen, wenn zwei davon kleine Kinder sind?
    **Antwort:** Nein. Im Auto zählt in Österreich jedes Kind als ganze Person, und mehr Leute als im Zulassungsschein stehen dürfen nicht mitfahren (§ 106 Abs 1 KFG). Neben Ihnen am Steuer dürfen also vier Personen im Fünfsitzer sitzen. Auch in größeren Autos sind es nie mehr als acht. Nur in Linienbussen zählen Kinder weniger. -/
theorem frage_zu_viele :
    anzahlErlaubt false false 4 4 = true ∧ anzahlErlaubt false false 4 5 = false ∧ anzahlErlaubt false false 9 9 = false ∧ linienbusReicht 2 [6, 10, 13] = true := by decide

open Beladung in
/-- **Frage:** Muss ich meinen Hund im Auto sichern?
    **Antwort:** Ja, wenn er sonst jemanden gefährden oder aus dem Laderaum kommen kann. In Österreich gelten Tiere hier als Ladung, und die Sicherung muss auch eine Vollbremsung aushalten (§ 101 KFG, VwGH Ra 2020/02/0212 und Ra 2018/02/0001). Das Gesetz schreibt kein bestimmtes Mittel vor, etwa eine Box oder ein Trenngitter. Mit dem Hund auf dem Schoß dürfen Sie nicht fahren (VwGH 96/03/0079). -/
theorem frage_hund_im_auto :
    gesichert verzurrt = .ja ∧ gesichert { verzurrt with haelt := .nein } = .nein ∧ gesichert { verzurrt with gefaehrdet := .ja } = .nein ∧ VorDerFahrt.platzUndSicht false .ja = .nein := by decide

open Beladung in
/-- **Frage:** Wie weit dürfen Bretter in Österreich hinten aus meinem Auto ragen?
    **Antwort:** Höchstens ein Viertel der Länge des Autos, bei 4 Metern also einen Meter (§ 101 KFG). Ragt die Ladung vorne und hinten hinaus, zählt beides zusammen. Alles über einem Meter müssen Sie gut erkennbar kennzeichnen. Die Bretter dürfen das Kennzeichen und die Lichter nicht verdecken. -/
theorem frage_bretter :
    bretter.laenge = 400 ∧ masseEingehalten bretter = true ∧ masseEingehalten { bretter with ueberstandHinten := 101 } = false ∧ masseEingehalten { bretter with ueberstandVorne := 1 } = false ∧ kennzeichnen { bretter with laenge := 480, ueberstandHinten := 101 } none = true ∧
    kennzeichnen bretter none = false ∧ VorDerFahrt.kennzeichenInOrdnung false true false false false false = false := by decide

open Anhaenger in
/-- **Frage:** Wie schwer darf ein Anhänger ohne Bremse sein, den ich in Österreich mit dem Auto ziehe?
    **Antwort:** Samt Ladung weniger als die Hälfte von Eigengewicht des Autos plus 75 kg, und nie mehr als 750 kg (§ 104 KFG). Bei einem Auto mit 1200 kg sind das höchstens 637 kg. Darf der Anhänger nach seiner Zulassung mehr als 750 kg wiegen, braucht er immer eine Bremse, auch wenn er leer ist. Laut Zulassungsschein kann Ihr Auto weniger ziehen dürfen, das prüft diese Antwort nicht. Der Anhänger muss in der Regel zugelassen sein; welchen Führerschein Sie brauchen, ist eine eigene Frage. -/
theorem frage_anhaenger_ohne_bremse :
    ohneBremseErlaubt 1200 750 637 = true ∧ ohneBremseErlaubt 1200 750 638 = false ∧ ohneBremseErlaubt 2000 750 750 = true ∧ ohneBremseErlaubt 2000 750 751 = false ∧ ohneBremseErlaubt 2000 751 300 = false ∧ ziehenErlaubt .pkw (.nicht false false) false = false ∧ ziehenErlaubt .pkw .zugelassen false = true := by decide

end AustrianLawLean.Fragen.MitfahrenUndLadung
