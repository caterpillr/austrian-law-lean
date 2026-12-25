import AustrianLawLean.FreiwG.Dienste
import AustrianLawLean.Grundlagen.Datum

/-!
# Ersatz der Fahrtkosten (§ 13a FreiwG)

Freiwilligengesetz (FreiwG), BGBl. I Nr. 17/2012, Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 13a (`NOR40254798`, in Kraft seit 1. 10. 2023, § 46 Abs 17).

Zitate:
* **§ 13a Abs 1 FreiwG:** „Dies gilt für die Benützung des öffentlichen Personenverkehrs im Inland für Fahrten
  zwischen dem Hauptwohnsitz und dem Einsatzort, außerdem für Fahrten im Auftrag der Einsatzstelle gemäß § 9 oder
  des gemäß § 8 anerkannten Trägers. Auf die Benützung von Flugzeugen besteht kein Anspruch.“
* **§ 13a Abs 3 FreiwG:** „Der Ersatz der Fahrtkosten gem. Abs. 1 gilt mit der Zurverfügungstellung einer
  bundesweit gültigen Netzkarte des öffentlichen Personenverkehrs (wie insbesondere dem KlimaTicket Ö FSJ/FUJ) als
  abgegolten.“
* **§ 13a Abs 4 FreiwG:** „Lagen die Voraussetzungen für eine kostenlose Benützung nach Abs. 1 nicht vor, so hat
  der Teilnehmer bzw. die Teilnehmerin dem Bund den hierfür geleisteten Fahrpreis zu ersetzen.“
* **§ 13a Abs 5 FreiwG:** „Der Anspruch auf Fahrtkostenvergütung nach Abs. 1 wird durch eine Dienstverhinderung
  infolge Krankheit oder eine Freistellung im Sinne des § 13 nicht berührt.“

## Geltungsbeginn

§ 13a gilt seit 1. 10. 2023 (§ 46 Abs 17); für frühere Tage geben die Funktionen `none`.

## Lesarten

* **„Anspruchsberechtigten Teilnehmenden“:** Wer anspruchsberechtigt ist, sagt § 13a nicht; das ist eine Wertung.
* **„Notwendigen Fahrtkosten“:** Ob eine Fahrt notwendig ist, ist eine Wertung.
* **Netzkarte:** Ist eine bundesweit gültige Netzkarte zur Verfügung gestellt, gilt der Ersatz als abgegolten:
  `bar` (ein weiterer Geldersatz) ist dann ausgeschlossen.
* **Private Fahrt mit der Netzkarte:** § 13a Abs 4 nennt nur den »hierfür geleisteten Fahrpreis«. Ob für eine Fahrt mit
  der zur Verfügung gestellten Netzkarte etwas zu ersetzen ist, sagt der Text nicht; das Modell entscheidet es nicht
  (`aufKostenDesBundes` meint einen je Fahrt geleisteten Fahrpreis).
* **Vor dem 1. 10. 2023** gab es § 13a in diesem Gesetz nicht: `none`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG §13a"` bei Justiz, VwGH und BVwG (je 0 Treffer). Keine Rechtsprechung gefunden.

## Befunde

* **Netzkarte ersetzt den Geldersatz (`netzkarte_kein_bargeld`).** Für jede Fahrt: mit Netzkarte gibt es daneben
  kein Geld.
* **Krankheit und Freistellung ändern nichts (`krankheit_unerheblich`).**

## Nicht modelliert

* Wie der Fahrpreis bei Abs 4 „wie ein Übergenuss“ hereingebracht wird, der Begriff des öffentlichen
  Personenverkehrs nach dem Klimaticketgesetz (§ 13a Abs 2; Eingabe `Verkehrsmittel`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13a FreiwG | `netzkarte_kein_bargeld`, `krankheit_unerheblich`, `flug_nie`

namespace AustrianLawLean.FreiwG.Fahrtkosten

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.FreiwG.Dienste (Dienst Ort freifahrt)

/-- Womit gefahren wird. -/
inductive Verkehrsmittel where
  /-- Öffentlicher Personenverkehr im Sinn des Klimaticketgesetzes (§ 13a Abs 2). -/
  | oeffentlich
  /-- Flugzeug. -/
  | flugzeug
  /-- Sonstiges (etwa ein eigenes Fahrzeug). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Wozu gefahren wird. -/
inductive Zweck where
  /-- Zwischen Hauptwohnsitz und Einsatzort. -/
  | wohnsitzEinsatzort
  /-- Im Auftrag der Einsatzstelle oder des Trägers. -/
  | auftrag
  /-- Privat. -/
  | privat
  deriving DecidableEq, Repr

/-- Eine Fahrt während des Einsatzes. -/
structure Fahrt where
  /-- Dienst. -/
  dienst : Dienst
  /-- Ort des Einsatzes. -/
  ort : Ort
  /-- Fortsetzung im Inland nach einem Notstand (§ 27 Z 2). -/
  notstandFortsetzung : Bool
  /-- Anspruchsberechtigt (Wertung). -/
  berechtigt : Wertung := .offen
  /-- Abs 1: Die Fahrtkosten sind »notwendig« (Wertung). -/
  notwendig : Wertung := .offen
  /-- Der Bund hat für diese Fahrt den Fahrpreis geleistet (»hierfür geleisteten Fahrpreis«, Abs 4). -/
  aufKostenDesBundes : Bool
  /-- Verkehrsmittel. -/
  verkehrsmittel : Verkehrsmittel
  /-- Zweck. -/
  zweck : Zweck
  /-- Fahrt im Inland. -/
  imInland : Bool
  /-- Fahrt während des Einsatzes. -/
  waehrendEinsatz : Bool
  /-- Krank oder freigestellt (§ 13a Abs 5: unerheblich). -/
  krankOderFreigestellt : Bool
  deriving DecidableEq, Repr

/-- § 13a Abs 1 (mit § 27 Z 2): Sind die Voraussetzungen für den Ersatz dieser Fahrt am Tag `stichtag` erfüllt?
    `none` vor dem 1. 10. 2023. -/
def voraussetzungen (stichtag : Datum) (f : Fahrt) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 10, 1⟩ then none
  else some (
    if freifahrt f.dienst f.ort f.notstandFortsetzung && f.waehrendEinsatz && f.imInland &&
        f.verkehrsmittel == .oeffentlich && f.zweck != .privat then Wertung.und f.berechtigt f.notwendig
    else .nein)

/-- § 13a Abs 3: Ist ein Geldersatz neben einer Netzkarte zu leisten? Mit Netzkarte nie; sonst wie die
    Voraussetzungen. -/
def bar (stichtag : Datum) (netzkarte : Bool) (f : Fahrt) : Option Wertung :=
  (voraussetzungen stichtag f).map fun w => if netzkarte then .nein else w

/-- § 13a Abs 4: Fahrpreis in Cent, den die Teilnehmerin oder der Teilnehmer dem Bund ersetzen muss. Ersetzt wird nur
    der »hierfür geleistete« Fahrpreis: Wurde die Fahrt nicht auf Kosten des Bundes benützt, ist nichts zu ersetzen.
    `none`, solange die Voraussetzungen offen sind oder vor dem 1. 10. 2023. -/
def rueckersatzCent (stichtag : Datum) (f : Fahrt) (preisCent : Nat) : Option Nat :=
  match voraussetzungen stichtag f with
  | some .nein => some (if f.aufKostenDesBundes then preisCent else 0)
  | some .ja => some 0
  | _ => none

/-- Eine Fahrt eines Sozialjahres vom Wohnsitz zur Einsatzstelle. -/
def musterFahrt : Fahrt :=
  { dienst := .sozialjahr, ort := .inland, notstandFortsetzung := false, berechtigt := .ja, notwendig := .ja, aufKostenDesBundes := true,
    verkehrsmittel := .oeffentlich, zweck := .wohnsitzEinsatzort, imInland := true, waehrendEinsatz := true,
    krankOderFreigestellt := false }

/-- **Satz:** Neben der Netzkarte wird nie bar ersetzt. -/
theorem netzkarte_kein_bargeld (t : Datum) (f : Fahrt) (w : Wertung) (h : bar t true f = some w) : w = .nein := by
  unfold bar at h
  cases hv : voraussetzungen t f <;> simp [hv] at h
  exact h.symm

/-- **Satz:** Krankheit und Freistellung ändern die Voraussetzungen nicht. -/
theorem krankheit_unerheblich (t : Datum) (f : Fahrt) :
    voraussetzungen t { f with krankOderFreigestellt := true } =
      voraussetzungen t { f with krankOderFreigestellt := false } := rfl

/-- **Satz:** Für Flüge besteht nie ein Anspruch (soweit § 13a gilt). -/
theorem flug_nie (t : Datum) (f : Fahrt) (h : f.verkehrsmittel = .flugzeug) :
    voraussetzungen t f ≠ some .ja ∧ voraussetzungen t f ≠ some .offen := by
  unfold voraussetzungen
  split <;> simp_all

example : voraussetzungen ⟨2023, 9, 30⟩ musterFahrt = none ∧
    voraussetzungen ⟨2023, 10, 1⟩ musterFahrt = some .ja ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with zweck := .auftrag } = some .ja ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with zweck := .privat } = some .nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with verkehrsmittel := .sonstiges } = some .nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with imInland := false } = some .nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with waehrendEinsatz := false } = some .nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with berechtigt := .offen } = some .offen ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with notwendig := .offen } = some .offen ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with notwendig := .nein } = some .nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with dienst := .gedenkdienst, ort := .ausland } = some .nein ∧
    voraussetzungen ⟨2026, 1, 1⟩ { musterFahrt with dienst := .friedensdienst, notstandFortsetzung := true } =
      some .ja := by decide

example : bar ⟨2026, 1, 1⟩ false musterFahrt = some .ja ∧ bar ⟨2026, 1, 1⟩ true musterFahrt = some .nein ∧
    rueckersatzCent ⟨2026, 1, 1⟩ musterFahrt 500 = some 0 ∧
    rueckersatzCent ⟨2026, 1, 1⟩ { musterFahrt with zweck := .privat } 500 = some 500 ∧
    rueckersatzCent ⟨2026, 1, 1⟩ { musterFahrt with zweck := .privat, aufKostenDesBundes := false } 500 = some 0 ∧
    rueckersatzCent ⟨2026, 1, 1⟩ { musterFahrt with berechtigt := .offen } 500 = none ∧
    rueckersatzCent ⟨2023, 9, 30⟩ musterFahrt 500 = none := by decide

end AustrianLawLean.FreiwG.Fahrtkosten
