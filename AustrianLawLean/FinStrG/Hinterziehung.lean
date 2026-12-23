import AustrianLawLean.EStG.VeranlagungBeschraenkt
import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Strafrahmen
import AustrianLawLean.KStG.Koerperschaftsteuer

/-!
# Wann ist die Abgabe verkürzt? Verluste und Zusammentreffen (§§ 33, 34 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 33 `NOR40273559`, § 34 `NOR40273560`. Den Tatbestand selbst prüft `Tatbestand`, die Strafe `Strafrahmen`.

* **§ 33 Abs 3:** Eine Abgabenverkürzung nach Abs 1 oder 2 ist bewirkt, „a) mit Bekanntgabe des Bescheides oder Erkenntnisses, mit dem bescheidmäßig festzusetzende Abgaben zu niedrig festgesetzt wurden oder wenn diese infolge Unkenntnis der
  Abgabenbehörde von der Entstehung des Abgabenanspruches mit dem Ablauf der gesetzlichen Erklärungsfrist (Anmeldefrist, Anzeigefrist) nicht festgesetzt werden konnten, b) wenn Abgaben, die selbst zu berechnen sind, ganz oder teilweise nicht
  entrichtet (abgeführt) wurden, c) mit Bekanntgabe des Bescheides oder Erkenntnisses, mit dem Abgabengutschriften, die bescheidmäßig festzusetzen sind, zu Unrecht oder zu hoch festgesetzt wurden, d) wenn Abgabengutschriften, die nicht
  bescheidmäßig festzusetzen sind, zu Unrecht oder zu hoch geltend gemacht wurden, e) wenn eine Abgabe zu Unrecht erstattet oder vergütet oder eine außergewöhnliche Belastung zu Unrecht abgegolten wurde, oder f) wenn auf einen Abgabenanspruch zu
  Unrecht ganz oder teilweise verzichtet oder eine Abgabenschuldigkeit zu Unrecht ganz oder teilweise nachgesehen wurde.“
* **§ 33 Abs 3a:** „Im Fall zu Unrecht erklärter Verluste ist die Abgabenhinterziehung mit Bekanntgabe des den zu Unrecht erklärten Verlust ausweisenden Bescheides oder Erkenntnisses bewirkt.“
* **§ 33 Abs 5 Satz 2:** „Im Fall zu Unrecht erklärter Verluste gilt als maßgeblicher Verkürzungsbetrag jener Abgabenbetrag, der sich bei sinngemäßer Anwendung des für das Jahr geltenden Tarifs gemäß § 102 Abs. 3 EStG 1988 oder § 22 Abs. 1 KStG 1988 auf
  den Absolutbetrag des zu Unrecht erklärten Verlustes im Sinne des Absatz 1 ergibt.“
* **§ 34 Abs 1:** „§ 33 Abs. 3 und Abs. 3a gelten entsprechend.“

Früher: Bis 31. Dezember 2025 (`NOR40216013`, `NOR40173950`) gab es den Fall der Verluste nicht. Bis 11. Jänner 2013 (`NOR40123218`) stellten lit a und c nicht auf die Bekanntgabe des Bescheides ab, sondern darauf, dass die Abgabe zu niedrig (die
Gutschrift zu hoch) festgesetzt wurde. Das Wort „Erkenntnis“ kam mit 15. August 2018 dazu (`NOR40205277`, davor `NOR40144876`).

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 33 (Justiz 150, VwGH 399 Treffer, je die ersten fünfzig gelesen), § 34 (Justiz 31, VwGH 101, je die ersten zwanzig). Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH RS0087102:** § 33 Abs 3 enthält »bloß Legaldefinationen des Bewirkens« (so im RIS), die Tatbestände stehen in den anderen Absätzen.
* **OGH RS0087066:** Die Tat nach § 33 Abs 2 lit a ist vollendet, wenn die Vorauszahlung »bis zum spätesten nach den abgabenrechtlichen Vorschriften zulässigen Zeitpunkt« nicht entrichtet ist. **VwGH Ra 2024/16/0055:** Der Verkürzungserfolg ist
  »bereits mit dem Fälligkeitstag der Umsatzsteuervorauszahlung bewirkt«.
* **OGH RS0142809:** Lässt der Täter die Frist ohne Verkürzungsvorsatz verstreichen und gibt er erst danach mit diesem Vorsatz eine unrichtige Voranmeldung ab, ist »dieser spätere Zeitpunkt Begehungs- und […] Vollendungszeitpunkt«.
* **OGH RS0087157:** Bei unrichtigen Vorsteuerabzügen ist die Verkürzung »bereits mit der Geltendmachung« bewirkt (lit d).
* **OGH RS0076083:** Für die Kapitalertragsteuer gilt lit b, nicht lit a, weil sie selbst zu berechnen ist.
* **OGH RS0086745:** Der Vorsatz muss nicht auf einen endgültigen Verlust der Abgabe gerichtet sein.
* **OGH RS0086719:** Wird nach falschen Voranmeldungen (Abs 2 lit a) auch die Jahressteuer für denselben Betrag und denselben Zeitraum hinterzogen oder das versucht, geht die erste Tat in der zweiten auf. **VwGH Ro 2015/16/0029** (Volltext): ebenso, aber
  »dann (und nur dann)«, wenn der Strafbarkeit der zweiten Tat »kein Hindernis entgegensteht«. Dort war sie verjährt, also blieb die erste strafbar.

## Befunde

* **Falsche Verluste sind seit 2026 schon strafbar, bevor sie Steuern sparen** (`verluste_grenztage`). Der Rahmen richtet sich nach der Steuer, die auf einen Gewinn in dieser Höhe anfiele (`finanz_verlust_beispiele`): Bei 100 000 Euro erfundenem Verlust
  einer GmbH sind das 23 000 Euro, die Geldstrafe geht bis 46 000 Euro.
* **Die verjährte Jahrestat schützt nicht** (`voranmeldung_faelle`): Kann die Hinterziehung der Jahresumsatzsteuer nicht mehr bestraft werden, sind die falschen Voranmeldungen wieder für sich strafbar.

## Nicht modelliert

* Ob die Abgabe zu niedrig, die Gutschrift zu hoch ist: Die Höhe der Abgabe kommt aus dem Steuerrecht. Die Tarife für Verluste aus Jahren vor 2026 (Einkommensteuer) und vor 2023 (Körperschaftsteuer) sind nicht hinterlegt (`none`).
* Wann eine Abgabe selbst zu berechnen oder bescheidmäßig festzusetzen ist, und die Verjährung (`Verjaehrung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 Abs 3, 3a, 5, 34 Abs 1 FinStrG (Zeitpunkt der Verkürzung, erfundene Verluste, Voranmeldung und Jahressteuer), OGH RS0087066, RS0086719, RS0142809, VwGH Ro 2015/16/0029 | `bewirkt_je_litera`, `verluste_grenztage`, `finanz_verlust_beispiele`, `voranmeldung_faelle`

namespace AustrianLawLean.FinStrG.Hinterziehung

open AustrianLawLean.Grundlagen (Datum)
open Geltung (seit)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Zeitpunkt der Verkürzung (§ 33 Abs 3 und 3a) -/

/-- Auf welchem Weg die Verkürzung eintritt, mit dem Tag, auf den es ankommt. `none`: Dieses Ereignis ist (noch) nicht eingetreten. -/
inductive Bewirkung where
  /-- lit a erster Fall: Bekanntgabe des Bescheides oder Erkenntnisses, mit dem die Abgabe zu niedrig festgesetzt wurde. -/
  | zuNiedrigFestgesetzt (bekanntgabe : Option Datum)
  /-- lit a zweiter Fall: Keine Festsetzung bis zum Ablauf der gesetzlichen Erklärungsfrist; `unkenntnis`: weil die Behörde vom Abgabenanspruch nichts wusste. -/
  | nichtFestgesetzt (fristende : Datum) (unkenntnis : Bool)
  /-- lit b: Selbst zu berechnende Abgabe; Fälligkeitstag, an dem sie nicht ganz entrichtet war. -/
  | nichtEntrichtet (faelligkeit : Option Datum)
  /-- lit c: Bekanntgabe des Bescheides oder Erkenntnisses mit der zu hohen Gutschrift. -/
  | gutschriftFestgesetzt (bekanntgabe : Option Datum)
  /-- lit d: Geltendmachung der zu hohen Gutschrift, die nicht bescheidmäßig festzusetzen ist. -/
  | gutschriftGeltendGemacht (tag : Option Datum)
  /-- lit e: Erstattung, Vergütung oder Abgeltung zu Unrecht. -/
  | erstattet (tag : Option Datum)
  /-- lit f: Verzicht oder Nachsicht zu Unrecht. -/
  | verzichtetOderNachgesehen (tag : Option Datum)
  /-- Abs 3a: Bekanntgabe des Bescheides oder Erkenntnisses, das den zu Unrecht erklärten Verlust ausweist. -/
  | verlustAusgewiesen (bekanntgabe : Option Datum)
  deriving DecidableEq, Repr

/-- Antwort auf die Frage, wann die Verkürzung bewirkt ist. -/
inductive Zeitpunkt where
  | am (tag : Datum)
  /-- Das maßgebende Ereignis ist nicht eingetreten; es kann ein Versuch vorliegen (§ 13). -/
  | nichtBewirkt
  /-- Die Fassung des maßgebenden Tages regelt den Zeitpunkt nicht. -/
  | offen
  deriving DecidableEq, Repr

private def ausOption : Option Datum → Zeitpunkt
  | some d => .am d
  | none => .nichtBewirkt

/-- § 33 Abs 3 und 3a: Wann ist die Verkürzung bewirkt? `recht` ist der Tag, dessen Fassung gilt (`Geltung.anzuwendendesRecht`). Bis 11. Jänner 2013 nannte das Gesetz bei Bescheiden keinen Tag: `offen`. Vor 2026 gab es Abs 3a nicht. -/
def bewirktAm (recht : Datum) : Bewirkung → Zeitpunkt
  | .zuNiedrigFestgesetzt b | .gutschriftFestgesetzt b => if b = none then .nichtBewirkt else if seit .bescheid2013 recht then ausOption b else .offen
  | .nichtFestgesetzt fristende unkenntnis => if unkenntnis then .am fristende else .nichtBewirkt
  | .nichtEntrichtet t | .gutschriftGeltendGemacht t | .erstattet t | .verzichtetOderNachgesehen t => ausOption t
  | .verlustAusgewiesen b => if seit .zuschlag2026 recht then ausOption b else .nichtBewirkt

/-- Jede Litera mit einem Beispiel; ohne das Ereignis ist nichts bewirkt. -/
theorem bewirkt_je_litera :
    let r : Datum := ⟨2026, 6, 1⟩
    let t : Datum := ⟨2026, 5, 4⟩
    bewirktAm r (.zuNiedrigFestgesetzt (some t)) = .am t ∧ bewirktAm r (.zuNiedrigFestgesetzt none) = .nichtBewirkt ∧ bewirktAm r (.nichtFestgesetzt t true) = .am t ∧ bewirktAm r (.nichtFestgesetzt t false) = .nichtBewirkt ∧
    bewirktAm r (.nichtEntrichtet (some t)) = .am t ∧ bewirktAm r (.nichtEntrichtet none) = .nichtBewirkt ∧ bewirktAm r (.gutschriftFestgesetzt (some t)) = .am t ∧ bewirktAm r (.gutschriftGeltendGemacht (some t)) = .am t ∧
    bewirktAm r (.erstattet (some t)) = .am t ∧ bewirktAm r (.verzichtetOderNachgesehen (some t)) = .am t ∧ bewirktAm r (.verlustAusgewiesen (some t)) = .am t := by
  decide +kernel

/-- Grenztage: Die Bekanntgabe zählt seit 12. Jänner 2013, der Verlustbescheid seit 1. Jänner 2026. -/
theorem bewirkt_grenztage :
    let t : Datum := ⟨2012, 5, 4⟩
    bewirktAm ⟨2013, 1, 11⟩ (.zuNiedrigFestgesetzt (some t)) = .offen ∧ bewirktAm ⟨2013, 1, 12⟩ (.zuNiedrigFestgesetzt (some t)) = .am t ∧ bewirktAm ⟨2013, 1, 11⟩ (.zuNiedrigFestgesetzt none) = .nichtBewirkt ∧
    bewirktAm ⟨2025, 12, 31⟩ (.verlustAusgewiesen (some t)) = .nichtBewirkt ∧ bewirktAm ⟨2026, 1, 1⟩ (.verlustAusgewiesen (some t)) = .am t := by
  decide +kernel

/-! ## Zu Unrecht erklärte Verluste (§ 33 Abs 1 zweiter Fall, Abs 5 Satz 2) -/

/-- § 33 Abs 1 zweiter Fall mit § 4 Abs 1: War es am Tag der Tat schon strafbar, Verluste zu Unrecht zu erklären? -/
def verlusteStrafbar (tat : Datum) : Bool := seit .zuschlag2026 tat

/-- Grenztage: strafbar seit 1. Jänner 2026. -/
theorem verluste_grenztage : verlusteStrafbar ⟨2025, 12, 31⟩ = false ∧ verlusteStrafbar ⟨2026, 1, 1⟩ = true := by
  decide +kernel

/-- § 33 Abs 5 Satz 2: Maßgeblicher Verkürzungsbetrag in Cent für einen zu Unrecht erklärten Verlust von `verlustCent`: die Steuer des Jahres auf diesen Betrag, bei Körperschaften nach § 22 Abs 1 KStG 1988, sonst nach § 102 Abs 3 EStG 1988 (Tarif mit
    Hinzurechnungsbetrag, in vollen Euro). `none`: Für das Jahr ist kein Tarif hinterlegt. -/
def verlustWertbetragCent (jahr : Nat) (koerperschaft : Bool) (verlustCent : Nat) : Option Nat :=
  if koerperschaft then KStG.Koerperschaftsteuer.steuerJahr jahr verlustCent else (EStG.VeranlagungBeschraenkt.steuerBeschraenkt jahr verlustCent).map (100 * ·)

/-- 100 000 Euro erfundener Verlust für 2026: bei einer GmbH 23 000 Euro Wertbetrag und 46 000 Euro Höchststrafe, bei einer natürlichen Person 39 259 Euro und 78 518 Euro. Ein kleiner Verlust einer natürlichen Person kann einen Wertbetrag von null haben. -/
theorem finanz_verlust_beispiele :
    verlustWertbetragCent 2026 true 10000000 = some 2300000 ∧ (verlustWertbetragCent 2026 true 10000000).map (Strafrahmen.geldstrafeHoechstCent .hinterziehung) = some 4600000 ∧
    verlustWertbetragCent 2026 false 10000000 = some 3925900 ∧ (verlustWertbetragCent 2026 false 10000000).map (Strafrahmen.geldstrafeHoechstCent .hinterziehung) = some 7851800 ∧
    verlustWertbetragCent 2026 false 200000 = some 0 ∧ verlustWertbetragCent 2025 false 10000000 = none := by
  decide +kernel

/-! ## Voranmeldung und Jahressteuer -/

/-- OGH RS0086719 und VwGH Ro 2015/16/0029: Tritt die Hinterziehung der Vorauszahlung (Abs 2 lit a) hinter die der Jahresumsatzsteuer (Abs 1, auch nur versucht) zurück? Nur bei demselben Betrag und demselben Zeitraum, und nur, wenn der Bestrafung der
    zweiten Tat kein Hindernis wie die Verjährung entgegensteht (`jahrestatStrafbar`). -/
def voranmeldungVerdraengt (selberBetragUndZeitraum : Bool) (jahrestatStrafbar : Wertung) : Wertung := if selberBetragUndZeitraum then jahrestatStrafbar else .nein

/-- **Befund:** Ist die Hinterziehung der Jahressteuer verjährt, lebt die Strafbarkeit der falschen Voranmeldungen auf (VwGH Ro 2015/16/0029). -/
theorem voranmeldung_faelle :
    voranmeldungVerdraengt true .ja = .ja ∧ voranmeldungVerdraengt true .nein = .nein ∧ voranmeldungVerdraengt true .offen = .offen ∧ voranmeldungVerdraengt false .ja = .nein := by
  decide

end AustrianLawLean.FinStrG.Hinterziehung
