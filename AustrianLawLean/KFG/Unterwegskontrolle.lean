import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Technische Unterwegskontrolle von Lkw und Bussen (§ 58a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 58a (`NOR40277035`).

* **Welche Fahrzeuge:** Busse, Lkw über 3,5 Tonnen, schwere Anhänger und schnelle Traktoren im gewerblichen Verkehr. Es zählt nicht, wo sie zugelassen sind.
* **Zwei Stufen:** zuerst die einfache Kontrolle mit Papieren und Sichtprüfung, bei Bedarf die gründliche in einer Prüfstelle oder mit einem mobilen Prüfzug.
* **Mangel:** Ein erheblicher oder gefährlicher Mangel ist zu beheben, bevor das Fahrzeug weiterfährt. Zur nächsten Werkstatt kann die Fahrt erlaubt werden.
* **Doppelt geprüft wird nicht:** Was in den letzten drei Monaten schon kontrolliert wurde, bleibt ungeprüft, außer der Mangel ist offensichtlich.
* **Seit wann:** § 58a gilt in dieser Fassung seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §58a` beim VwGH, nur Rechtssätze): kein Treffer.

## Zweifel

* **Begriffe:** § 58a spricht von erheblichen und gefährlichen Mängeln, die §§ 57 und 57a von schweren Mängeln und Gefahr im Verzug. Das Modell verwendet hier die Wörter des § 58a. Den Kostenersatz knüpft Abs 8 Satz 6 aber an „schwere Mängel“. Ob ein erheblicher Mangel dazu zählt, ist `offen`. Einen gefährlichen Mangel liest das Modell als Mangel mit Gefahr im Verzug, weil Abs 8 Satz 2 ihn mit einer direkten und unmittelbaren Gefahr beschreibt.
* **Beheben oder Frist:** Abs 8 Satz 1 verlangt das Beheben vor jeder weiteren Fahrt. Satz 4 lässt bei Mängeln, die nicht unverzüglich zu beseitigen sind, eine Frist der Behörde zu. Das Modell liest Satz 4 als Ausnahme.
* **Drei Monate:** Ob der Tag drei Monate nach der letzten Kontrolle noch zählt, sagt das Gesetz nicht. Das Modell zählt ihn mit.

## Nicht modelliert

* @nicht-modelliert 10011384/p58a/abs2/satz1: Die zwei Arten der Kontrolle.
* @nicht-modelliert 10011384/p58a/abs2/satz3: Bevorzugt kontrolliert werden Unternehmen mit hohem Risiko.
* @nicht-modelliert 10011384/p58a/abs2/satz4: Auswahl nach Zufall oder Verdacht.
* @nicht-modelliert 10011384/p58a/abs4/satz1: Aufzeichnungen über die Kontrollen.
* @nicht-modelliert 10011384/p58a/abs4/satz2: Übermittlung an den Minister.
* @nicht-modelliert 10011384/p58a/abs4/satz3: Aufschlüsselung der Daten.
* @nicht-modelliert 10011384/p58a/abs4/z1: Anzahl der Fahrzeuge.
* @nicht-modelliert 10011384/p58a/abs4/z2: Anzahl mit Mängeln.
* @nicht-modelliert 10011384/p58a/abs4/z3: Fahrzeugklasse.
* @nicht-modelliert 10011384/p58a/abs4/z4: Land der Zulassung.
* @nicht-modelliert 10011384/p58a/abs5: Wo und was gründlich geprüft wird.
* @nicht-modelliert 10011384/p58a/abs7/satz1: Prüfbericht.
* @nicht-modelliert 10011384/p58a/abs7/satz2: Durchschrift für den Lenker.
* @nicht-modelliert 10011384/p58a/abs7/satz4: Verordnung über den Prüfbericht.
* @nicht-modelliert 10011384/p58a/abs9: Verständigung der Zulassungsbehörde, auch im Ausland.
* Kontrolle aller anderen Fahrzeuge: `KFG.Ueberpruefung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 58a KFG: technische Unterwegskontrolle von Lkw, Bussen und schnellen Traktoren, Weiterfahren mit Mängeln | `unterwegskontrolle_klassen`, `unterwegs_erst_beheben`, `unterwegs_drei_monate`

namespace AustrianLawLean.KFG.Unterwegskontrolle

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Fahrzeugklassen, soweit § 58a Abs 1 sie nennt. -/
inductive Klasse where
  /-- M2 oder M3: Busse. -/
  | bus
  /-- N2 oder N3: Lkw über 3,5 Tonnen. -/
  | schwererLkw
  /-- O3 oder O4: Anhänger über 3,5 Tonnen. -/
  | schwererAnhaenger
  /-- Traktor der Klassen T1b, T2b, T3b, T4.1b, T4.2b oder T4.3b. -/
  | schnellerTraktor
  /-- Pkw, Lieferwagen, Motorräder und andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 58a Abs 1: Gehört das Fahrzeug zur technischen Unterwegskontrolle? `kmh`: Höchstgeschwindigkeit nach der Bauart, `gewerblich`: hauptsächlich im gewerblichen Kraftverkehr genutzt; beides zählt nur beim Traktor.
    * @key 10011384/p58a/abs1 -/
def erfasst (k : Klasse) (kmh : Nat) (gewerblich : Bool) : Bool :=
  match k with
  | .bus | .schwererLkw | .schwererAnhaenger => true
  | .schnellerTraktor => gewerblich && decide (40 < kmh)
  | .andere => false

/-- § 58a Abs 2 Satz 2: Sind in einem Kalenderjahr genug einfache Kontrollen gemacht worden (mindestens 5 % der in Österreich zugelassenen Fahrzeuge dieser Klassen)?
    * @key 10011384/p58a/abs2/satz2 -/
def genugKontrollen (kontrollen zugelassen : Nat) : Bool := decide (5 * zugelassen ≤ 100 * kontrollen)

/-- Schritte der einfachen Kontrolle. -/
inductive Schritt where
  | papierePruefen
  | sichtpruefung
  | ladungSichten
  | technischePruefung
  /-- Sind die Mängel aus dem letzten Bericht behoben? -/
  | alteMaengel
  deriving DecidableEq, Repr

/-- § 58a Abs 3: Muss der Prüfer den Schritt machen? `offen`: Er kann. Die alten Mängel überprüft er, soweit es ihm möglich ist.
    * @key 10011384/p58a/abs3/satz1
    * @key 10011384/p58a/abs3/satz2
    * @key 10011384/p58a/abs3/z1
    * @key 10011384/p58a/abs3/z2
    * @key 10011384/p58a/abs3/z3
    * @key 10011384/p58a/abs3/z4
    * @key 10011384/p58a/abs3/z5
    * @key 10011384/p58a/abs3/s1 -/
def pflichtschritt (s : Schritt) (moeglich : Bool) : Wertung :=
  match s with
  | .papierePruefen | .sichtpruefung => .ja
  | .ladungSichten | .technischePruefung => .offen
  | .alteMaengel => Wertung.ofBool moeglich

/-- § 58a Abs 6: Prüft der Prüfer eine Position bei der gründlichen Kontrolle noch einmal? `letzte`: Tag der letzten Kontrolle dieser Position laut Pickerl-Gutachten oder Bericht.
    * @key 10011384/p58a/abs6 -/
def nochmalsPruefen (letzte : Option Datum) (heute : Datum) (offensichtlicherMangel : Bool) : Bool :=
  match letzte with
  | none => true
  | some l => offensichtlicherMangel || !Datum.le heute (l.plusMonate 3)

/-- Mängel nach § 58a Abs 8. -/
inductive Mangel where
  | keiner
  /-- Weder erheblich noch gefährlich. -/
  | geringfuegig
  /-- Erheblich, aber nicht sofort zu beseitigen. -/
  | erheblich
  /-- Direkte und unmittelbare Gefahr für die Verkehrssicherheit. -/
  | gefaehrlich
  deriving DecidableEq, Repr

/-- Was nach der Kontrolle mit dem Fahrzeug passieren darf. -/
inductive Weiter where
  | freieFahrt
  /-- Fahrt nach den Bedingungen und in der Frist der Behörde, falls sie eine festlegt; sonst erst nach dem Beheben. -/
  | erstBehebenOderFrist
  /-- Fahrt nur bis zu einer der nächsten Werkstätten, wenn es erlaubt wird. -/
  | nurZurWerkstatt
  /-- Das Fahrzeug darf nicht mehr fahren. Es kann zu einem Ort gebracht werden, wo es repariert wird. -/
  | nurAbtransport
  deriving DecidableEq, Repr

/-- § 58a Abs 8 Satz 1 und 3 bis 5: Wie es nach der Kontrolle weitergeht. `soweitBehoben`: Der gefährliche Mangel ist so weit behoben, dass das Fahrzeug die Werkstatt ohne unmittelbare Gefahr erreicht.
    * @key 10011384/p58a/abs8/satz1
    * @key 10011384/p58a/abs8/satz3
    * @key 10011384/p58a/abs8/satz4
    * @key 10011384/p58a/abs8/satz5 -/
def weiter (m : Mangel) (soweitBehoben : Bool) : Weiter :=
  match m with
  | .keiner | .geringfuegig => .freieFahrt
  | .erheblich => .erstBehebenOderFrist
  | .gefaehrlich => if soweitBehoben then .nurZurWerkstatt else .nurAbtransport

/-- § 58a Abs 8 Satz 2: Können Zulassungsschein und Kennzeichentafeln abgenommen werden, bis der Mangel behoben ist? `offen`: Der Prüfer kann. Das `nein` gilt nur für § 58a; die Abnahme nach § 58 (`KFG.Ueberpruefung.sofortAbnehmen`) bleibt daneben möglich.
    * @key 10011384/p58a/abs8/satz2 -/
def tafelnAbnehmen (m : Mangel) : Wertung := if m = .gefaehrlich then .offen else .nein

/-- § 58a Abs 8 Satz 6: Ist ein Kostenersatz zu zahlen? Nur für die Benützung zur Verfügung gestellter Einrichtungen (§ 58 Abs 4).
    * @key 10011384/p58a/abs8/satz6 -/
def kostenersatz (einrichtungenBenuetzt : Bool) (m : Mangel) : Wertung :=
  if !einrichtungenBenuetzt then .nein else match m with
  | .gefaehrlich => .ja
  | .erheblich => .offen
  | .keiner | .geringfuegig => .nein

/-- § 58a Abs 7 Satz 3: Bis wann muss der Prüfbericht mindestens gespeichert bleiben?
    * @key 10011384/p58a/abs7/satz3 -/
def berichtMindestensBis (eingang : Datum) : Datum := eingang.plusMonate 36

/-- § 58a Abs 4 letzter Satz: Letzter Tag für den Bericht des Innenministeriums über ein Halbjahr. `erstes`: Jänner bis Juni des Jahres `j`.
    * @key 10011384/p58a/abs4/s1 -/
def halbjahresbericht (j : Nat) (erstes : Bool) : Datum := if erstes then ⟨j, 8, 31⟩ else ⟨j + 1, 2, 28⟩

/-! ### Sätze -/

/-- **Welche Fahrzeuge:** Busse, schwere Lkw und Anhänger immer. Traktoren nur über 40 km/h und gewerblich. Pkw nie. -/
theorem unterwegskontrolle_klassen :
    (∀ v g, erfasst .bus v g = true ∧ erfasst .schwererLkw v g = true ∧ erfasst .schwererAnhaenger v g = true ∧ erfasst .andere v g = false) ∧
    erfasst .schnellerTraktor 41 true = true ∧ erfasst .schnellerTraktor 40 true = false ∧ erfasst .schnellerTraktor 60 false = false := by
  refine ⟨fun v g => ⟨rfl, rfl, rfl, rfl⟩, by decide, by decide, by decide⟩

/-- **Fünf Prozent:** Bei 100 000 Fahrzeugen sind mindestens 5 000 Kontrollen im Jahr nötig. -/
theorem unterwegskontrolle_fuenf_prozent : genugKontrollen 5000 100000 = true ∧ genugKontrollen 4999 100000 = false := by decide

/-- **Einfache Kontrolle:** Papiere und Sichtprüfung sind Pflicht, die Ladung und technische Prüfungen nicht. -/
theorem unterwegskontrolle_schritte (m : Bool) :
    pflichtschritt .papierePruefen m = .ja ∧ pflichtschritt .sichtpruefung m = .ja ∧ pflichtschritt .ladungSichten m = .offen ∧ pflichtschritt .technischePruefung m = .offen ∧
    pflichtschritt .alteMaengel true = .ja ∧ pflichtschritt .alteMaengel false = .nein := by cases m <;> decide

/-- **Drei Monate:** Bremsen, die am 10. Jänner 2027 geprüft wurden, werden am 10. April nicht noch einmal geprüft, am 11. April schon. Ein offensichtlicher Mangel wird immer geprüft. -/
theorem unterwegs_drei_monate :
    nochmalsPruefen (some ⟨2027, 1, 10⟩) ⟨2027, 4, 10⟩ false = false ∧ nochmalsPruefen (some ⟨2027, 1, 10⟩) ⟨2027, 4, 11⟩ false = true ∧ nochmalsPruefen (some ⟨2027, 1, 10⟩) ⟨2027, 1, 11⟩ true = true ∧
    nochmalsPruefen none ⟨2027, 1, 11⟩ false = true := by decide +kernel

/-- **Weiterfahren:** Mit einem erheblichen oder gefährlichen Mangel gibt es nie freie Fahrt. -/
theorem unterwegs_erst_beheben (b : Bool) :
    weiter .erheblich b = .erstBehebenOderFrist ∧ weiter .gefaehrlich true = .nurZurWerkstatt ∧ weiter .gefaehrlich false = .nurAbtransport ∧ weiter .geringfuegig b = .freieFahrt ∧ weiter .keiner b = .freieFahrt := by
  cases b <;> decide

/-- **Kennzeichen:** Der Prüfer kann sie nach § 58a nur bei einem gefährlichen Mangel abnehmen. Kosten gibt es nur, wenn Prüfeinrichtungen benützt wurden. -/
theorem unterwegs_kennzeichen :
    tafelnAbnehmen .gefaehrlich = .offen ∧ tafelnAbnehmen .erheblich = .nein ∧ tafelnAbnehmen .geringfuegig = .nein ∧ tafelnAbnehmen .keiner = .nein ∧ kostenersatz true .gefaehrlich = .ja ∧ kostenersatz true .erheblich = .offen ∧ kostenersatz true .geringfuegig = .nein ∧ kostenersatz true .keiner = .nein ∧
    (∀ m, kostenersatz false m = .nein) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, fun m => rfl⟩

/-- **Fristen der Verwaltung:** Berichte bleiben mindestens 36 Monate gespeichert. Das Innenministerium berichtet bis 31. August und 28. Februar. -/
theorem unterwegs_berichte :
    berichtMindestensBis ⟨2027, 1, 10⟩ = ⟨2030, 1, 10⟩ ∧ halbjahresbericht 2027 true = ⟨2027, 8, 31⟩ ∧ halbjahresbericht 2027 false = ⟨2028, 2, 28⟩ := by decide +kernel

end AustrianLawLean.KFG.Unterwegskontrolle
