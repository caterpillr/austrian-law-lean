import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: K-TBWG, Wettterminals und Verjährung (§§ 9a Abs 5, 12g)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000213, geltende Fassung am 29. Dezember 2026.
§ 9a (`LKT40014417`), § 12g (`LKT40014413`); beide in Kraft seit 17. Dezember 2019. §§ 31 und 32 VStG: `VStG.Verjaehrung`.

Zitate:
* **§ 9a Abs 5**: „Erfolgt innerhalb von sechs Wochen ab Einlangen der vollständigen Anzeige gemäß Abs. 3 keine Untersagung der Aufstellung oder eine Mitteilung der Landesregierung, dass die Entscheidungsfrist verlängert wird, gilt die Genehmigung zur Aufstellung von Gesetzes wegen als erteilt (Genehmigungsfiktion). Die Genehmigungsfiktion tritt nicht ein, wenn eine fristgerechte rechtswirksame Zustellung der Untersagung der Aufstellung aufgrund von Umständen, die der Antragsteller zu vertreten hat, nicht bewirkt werden kann.“
* **§ 12g**: „Bei Verwaltungsübertretungen gemäß § 12e und § 12f gilt anstelle der Frist für die Verfolgungs-verjährung (§ 31 Abs. 1 VStG) eine Frist von drei Jahren. Die Frist für die Strafbarkeitsverjährung (§ 31 Abs. 2 VStG) beträgt in diesen Fällen fünf Jahre.“

## Geltungsbeginn

Beide Vorschriften gelten in dieser Fassung ab 17. Dezember 2019. Für frühere Anzeigen und für frühere
Geldwäsche-Übertretungen `none`; die Fristen für andere Taten folgen allein § 31 VStG.

## Lesarten

* **Ende der sechs Wochen.** Fällt das Ende auf ein Wochenende oder einen Feiertag, ist zwischen dem rechnerischen Ende und
  dem nächsten Werktag offen, ob die Frist noch läuft (§ 33 Abs 2 AVG betrifft Fristen nach dem AVG; ob er diese
  Entscheidungsfrist erfasst, ist nicht belegt). Reicht die Frist in die Zeit vom 22. März bis 30. April 2020, ist das
  Ergebnis bis zum 31. Juli 2020 offen (§ 2 COVID-19-VwBG verlängerte Entscheidungsfristen um höchstens sechs Wochen).
  Eine Zustellung innerhalb der rechnerischen sechs Wochen sperrt die Fiktion in jedem Fall.
* **Verjährung.** § 12g ersetzt nur die Dauer der Fristen; Beginn, Hemmung 2020 und Verschiebung folgen `VStG.Verjaehrung`.

## Rechtsprechung

Die Suche nach dem Titel des Gesetzes (29. Dezember 2026, VwGH, LVwG, VfGH, Justiz) fand 5 Rechtssätze beim LVwG
Kärnten, keinen zu § 9a Abs 5 oder § 12g.

## Befunde

* Für Verstöße gegen die Geldwäschepflichten (§§ 12e und 12f) laufen die Verjährungsfristen länger als sonst im
  Verwaltungsstrafrecht: drei statt ein Jahr und fünf statt drei Jahre.

## Nicht modelliert

* § 9a Abs 1 bis 4a (Begriff, Anzeige, Anforderungen): in `KrntTBWG.Wettschutz` nur die Sperrzeit.
* § 9a Abs 5 Satz 3 und 4 (Auflagen nach § 10, Bestätigung).
* § 31 Abs 3 VStG (Vollstreckungsverjährung), von § 12g nicht geändert.
* Anlage 1 Artikel II: Übergang für bestehende Wettterminals.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9a Abs 5, 12g K-TBWG (Genehmigungsfiktion, Verjährung) | `fiktion_nur_vollstaendig`

namespace AustrianLawLean.KrntTBWG.Terminals

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag verschiebe maxVerschiebung tagNr plusJahre kalender2026)
open AustrianLawLean.VStG.Verjaehrung (Tat covidTage)

/-- Beginn der Fassung der §§ 9a und 12g. -/
def fassungAb : Datum := ⟨2019, 12, 17⟩

/-- Was nach der Anzeige geschah. -/
structure Anzeige where
  /-- Tag des Einlangens. -/
  eingelangt : Datum
  /-- Ist die Anzeige vollständig? -/
  vollstaendig : Wertung
  /-- Tag der Zustellung einer Untersagung oder einer Mitteilung über die Verlängerung. -/
  behoerde : Option Datum
  /-- Konnte eine fristgerechte Untersagung wegen Umständen, die der Antragsteller zu vertreten hat, nicht zugestellt werden? -/
  zustellungVereitelt : Wertung

/-- Berührt die Frist vom Einlangen bis `ende` das Frühjahr 2020? -/
def beruehrt2020 (eingelangt : Datum) (ende : Tag) : Bool :=
  decide (eingelangt.toTag ≤ tagNr 2020 4 30) && decide (tagNr 2020 3 22 ≤ ende)

/-- § 9a Abs 5 Satz 1 und 2 K-TBWG: Gilt die Genehmigung zur Aufstellung am Tag `tag` als erteilt?
    @key 10000213/p9a/abs5/satz1 @key 10000213/p9a/abs5/satz2 -/
def genehmigt (k : Kalender) (stichtag : Datum) (a : Anzeige) : Option Wertung :=
  if Datum.lt a.eingelangt fassungAb then none
  else
    let roh := a.eingelangt.toTag + 42
    let spaet := verschiebe k maxVerschiebung roh
    let covid := beruehrt2020 a.eingelangt roh
    let grenze := if covid then max spaet (tagNr 2020 7 31) else spaet
    let ergebnis : Wertung :=
      if stichtag.toTag ≤ roh ∨ a.behoerde.any (fun b => decide (b.toTag ≤ roh)) then .nein
      else if stichtag.toTag ≤ grenze then .offen
      else if a.behoerde.any (fun b => decide (b.toTag ≤ grenze)) then .offen
      else .ja
    some (Wertung.und a.vollstaendig (Wertung.und (Wertung.nicht a.zustellungVereitelt) ergebnis))

/-- § 12g K-TBWG: Dauer der Verfolgungsverjährung in Jahren (`geldwaesche`: Übertretung nach § 12e oder § 12f).
    @key 10000213/p12g -/
def verfolgungJahre (geldwaesche : Bool) : Nat := if geldwaesche then 3 else 1

/-- § 12g K-TBWG: Dauer der Strafbarkeitsverjährung in Jahren.
    @key 10000213/p12g -/
def strafbarkeitJahre (geldwaesche : Bool) : Nat := if geldwaesche then 5 else 3

/-- Letzter Tag einer Frist von `jahre` Jahren ab dem Abschluss der Tat, um die nicht eingerechneten Tage und die Zeit
    2020 verlängert, dann nach § 33 Abs 2 AVG verschoben. -/
def fristEnde (k : Kalender) (t : Tat) (jahre nichtEingerechnet : Nat) : Tag :=
  let roh := (plusJahre t.beginn jahre).toTag + nichtEingerechnet
  verschiebe k maxVerschiebung (roh + covidTage t.beginn roh)

/-- § 31 Abs 1 VStG mit § 12g K-TBWG: Letzter Tag für eine Verfolgungshandlung; `none` für Taten vor dem Geltungsbeginn
    bei Geldwäsche-Übertretungen.
    @key 10000213/p12g -/
def verfolgungsEnde (k : Kalender) (t : Tat) (geldwaesche : Bool) : Option Tag :=
  if geldwaesche ∧ Datum.lt t.beginn fassungAb then none
  else some (fristEnde k t (verfolgungJahre geldwaesche) 0)

/-- § 31 Abs 2 VStG mit § 12g K-TBWG: Letzter Tag für das Straferkenntnis.
    @key 10000213/p12g -/
def strafbarkeitsEnde (k : Kalender) (t : Tat) (geldwaesche : Bool) (nichtEingerechnet : Nat) : Option Tag :=
  if geldwaesche ∧ Datum.lt t.beginn fassungAb then none
  else some (fristEnde k t (strafbarkeitJahre geldwaesche) nichtEingerechnet)

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 10000213/p9a/abs1: Begriffsbestimmung des Wettterminals; die Einordnung eines Geräts ist Tatfrage.
@nicht-modelliert 10000213/p9a/abs2: Aufstellung nur durch Bewilligungsinhaber am bewilligten Standort; nicht Teil
dieses Moduls (Fiktion und Verjährung).
@nicht-modelliert 10000213/p9a/abs3: Anzeigepflicht und Beilagen; die Vollständigkeit ist die Eingabe `vollstaendig`.
@nicht-modelliert 10000213/p9a/abs4: Technische Anforderungen; die Sperrzeit der Z 6 steht in `KrntTBWG.Wettschutz`,
die übrigen sind durch Gutachten nachzuweisende Eigenschaften.
@nicht-modelliert 10000213/p9a/abs4a: Zur Sperrzeit; in `KrntTBWG.Wettschutz`.
@nicht-modelliert 10000213/p9a/abs5/satz3: Verweis auf die Auflagen nach § 10 (Ermessen).
@nicht-modelliert 10000213/p9a/abs5/satz4: Schriftliche Bestätigung; Verfahrenspflicht der Behörde.
-/

/-! ## Sätze und Beispiele -/

/-- Die Fristen für Geldwäsche-Übertretungen sind um zwei Jahre länger (ausgewiesen: entfaltet die Definition). -/
theorem verjaehrung_laenger : verfolgungJahre true = verfolgungJahre false + 2 ∧
    strafbarkeitJahre true = strafbarkeitJahre false + 2 := by decide

/-- Tat am 15. März 2021 (Montag): Verfolgung bis 15. März 2024 (Freitag), ohne § 12g bis 15. März 2022. -/
example : verfolgungsEnde kalender2026 { abgeschlossen := ⟨2021, 3, 15⟩ } true = some (tagNr 2024 3 15) ∧
    verfolgungsEnde kalender2026 { abgeschlossen := ⟨2021, 3, 15⟩ } false = some (tagNr 2022 3 15) ∧
    strafbarkeitsEnde kalender2026 { abgeschlossen := ⟨2021, 3, 15⟩ } true 0 = some (tagNr 2026 3 16) ∧
    verfolgungsEnde kalender2026 { abgeschlossen := ⟨2019, 12, 16⟩ } true = none := by decide +kernel

/-- Ohne vollständige Anzeige gibt es keine Genehmigungsfiktion. -/
theorem fiktion_nur_vollstaendig (k : Kalender) (tag : Datum) (a : Anzeige) (w : Wertung)
    (h : genehmigt k tag { a with vollstaendig := .nein } = some w) : w = .nein := by
  unfold genehmigt at h
  split at h
  · cases h
  · simpa [Wertung.und] using h.symm

/-- Muster: vollständige Anzeige am 1. Juni 2026, keine Reaktion der Behörde. -/
def muster : Anzeige := ⟨⟨2026, 6, 1⟩, .ja, none, .nein⟩

/-- Sechs Wochen ab dem 1. Juni 2026 enden am Montag, dem 13. Juli; genehmigt ist erst ab dem 14. Juli. -/
example : genehmigt kalender2026 ⟨2026, 7, 13⟩ muster = some .nein ∧
    genehmigt kalender2026 ⟨2026, 7, 14⟩ muster = some .ja ∧
    genehmigt kalender2026 ⟨2026, 7, 14⟩ { muster with behoerde := some ⟨2026, 7, 13⟩ } = some .nein ∧
    genehmigt kalender2026 ⟨2026, 7, 14⟩ { muster with behoerde := some ⟨2026, 7, 14⟩ } = some .ja ∧
    genehmigt kalender2026 ⟨2026, 7, 14⟩ { muster with zustellungVereitelt := .ja } = some .nein ∧
    genehmigt kalender2026 ⟨2026, 7, 14⟩ { muster with vollstaendig := .offen } = some .offen ∧
    genehmigt kalender2026 ⟨2019, 12, 30⟩ { muster with eingelangt := ⟨2019, 12, 16⟩ } = none := by decide +kernel

/-- Einlangen am 30. Mai 2026: Die sechs Wochen enden rechnerisch am Samstag, dem 11. Juli; bis Montag, den 13. Juli,
    ist offen. -/
example : genehmigt kalender2026 ⟨2026, 7, 12⟩ { muster with eingelangt := ⟨2026, 5, 30⟩ } = some .offen ∧
    genehmigt kalender2026 ⟨2026, 7, 13⟩ { muster with eingelangt := ⟨2026, 5, 30⟩ } = some .offen ∧
    genehmigt kalender2026 ⟨2026, 7, 14⟩ { muster with eingelangt := ⟨2026, 5, 30⟩ } = some .ja ∧
    genehmigt kalender2026 ⟨2026, 7, 12⟩ { muster with eingelangt := ⟨2026, 5, 30⟩, behoerde := some ⟨2026, 7, 1⟩ } = some .nein ∧
    genehmigt kalender2026 ⟨2020, 6, 1⟩ { muster with eingelangt := ⟨2020, 3, 1⟩ } = some .offen ∧
    genehmigt kalender2026 ⟨2026, 6, 1⟩ { muster with eingelangt := ⟨2020, 3, 1⟩ } = some .ja := by decide +kernel

end AustrianLawLean.KrntTBWG.Terminals
