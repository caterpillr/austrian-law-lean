import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.Zwangsbehandlung
import AustrianLawLean.StGB.VorbeugendeMassnahmen

/-!
# Freiheitsstrafen und vorbeugende Maßnahmen nebeneinander (§ 178a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 178a (`NOR40250234`). Frühere Fassung: `NOR12028343` (bis 28. Februar 2023).

Zitate:
* **§ 178a StVG:**
  * § 178a Abs 1: „Bei der Unterbringung in einem forensisch-therapeutischen Zentrum und in einer Anstalt für gefährliche Rückfallstäter ist die im § 24 des Strafgesetzbuches bestimmte Reihenfolge des Vollzuges gegenüber einer an demselben Rechtsbrecher zu vollziehenden Freiheitsstrafe auch dann einzuhalten, wenn die Freiheitsstrafe nicht zugleich mit der Anordnung der Unterbringung verhängt worden ist.“
  * § 178a Abs 2: „Sind an derselben Person die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher und eine oder mehrere Freiheitsstrafen, deren Strafzeit insgesamt zwei Jahre übersteigt, zu vollziehen, so ist nach § 68a Abs. 1 lit. b vorzugehen.“
  * § 178a Abs 3: „Die Zeit der Anhaltung in einem forensisch-therapeutischen Zentrum oder einer Anstalt für entwöhnungsbedürftige Rechtsbrecher ist auch auf Strafen anzurechnen, die nicht zugleich mit der Unterbringung angeordnet worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): § 178a 0 Treffer als Rechtssatz. OLG Wien 20Bs34/26k (9. Februar 2026) nennt § 178a StVG neben § 24 StGB (Entscheidungstext, nur ausschnittsweise gelesen).

## Spannungen

Keine.

## Befunde

* **Rückfallstäter bei der Anrechnung (`stvgAnrechnung`):** Abs 3 nennt das forensisch-therapeutische Zentrum und die Entwöhnungsanstalt, die Anstalt für gefährliche Rückfallstäter nicht.
* **Zwei Jahre (`stvgEntwoehnungNebenStrafe`):** Erst wenn die Strafzeit zwei Jahre übersteigt, wird nach § 68a Abs 1 lit b vorgegangen; bei genau zwei Jahren regelt der Absatz nichts.

**Annahmen:** Die Strafzeit ist die Summe aller Freiheitsstrafen (vom Aufrufer gebildet). Vor dem 1. März 2023 hieß das forensisch-therapeutische Zentrum ‚Anstalt für geistig abnorme Rechtsbrecher‘; an den Regeln ändert das nichts. Vor dem 1. Jänner 2015 (ältester gelesener Stand) gibt das Modul keine Antwort.

## Nicht modelliert

* Die Reihenfolge nach § 24 StGB selbst (`StGB.VorbeugendeMassnahmen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 178a StVG (Reihenfolge und Anrechnung bei Freiheitsstrafe und vorbeugender Maßnahme) | `stvgAnrechnung`, `stvgEntwoehnungNebenStrafe`

namespace AustrianLawLean.StVG.Zusammentreffen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.VorbeugendeMassnahmen (Massnahme vorDerStrafe)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Strafzeit (Strafzeit)

/-- Frühester gelesener Stand des § 178a. -/
def standP178a : Datum := ⟨2015, 1, 1⟩

/-- § 178a Abs 1: Die Reihenfolge des § 24 StGB gilt beim forensisch-therapeutischen Zentrum und bei den Rückfallstätern auch gegenüber einer später verhängten Freiheitsstrafe. `some true`: die Maßnahme geht der Strafe voran.
    `none` für die Entwöhnungsanstalt (Abs 1 nennt sie nicht) und vor dem 1. Jänner 2015.
@key p178a/abs1 -/
def massnahmeVorStrafe (tag : Datum) (m : Massnahme) : Option Bool :=
  if !seit standP178a tag then none
  else match m with
    | .forensisch | .rueckfall => some (vorDerStrafe m)
    | .entwoehnung => none

/-- § 178a Abs 2: Bei der Entwöhnungsanstalt und einer Strafzeit von insgesamt mehr als zwei Jahren wird nach § 68a Abs 1 lit b vorgegangen (Behandlung im Strafvollzug, § 68a Abs 2: nicht bei Aussichtslosigkeit).
@key p178a/abs2 -/
def entwoehnungNebenStrafe (tag : Datum) (gesamt : Strafzeit) (aussichtslosOderOhneErfolg : Wertung) : Option Folge :=
  if !seit standP178a tag then none
  else some (if gesamt.uebersteigt 24 then
      AustrianLawLean.StVG.Zwangsbehandlung.entwoehnungsbehandlung .nein .nein .ja aussichtslosOderOhneErfolg gesamt
    else .nichtGeregelt)

/-- § 178a Abs 3: Die Anhaltezeit wird auch auf Strafen angerechnet, die nicht zugleich mit der Unterbringung angeordnet wurden. Genannt sind das forensisch-therapeutische Zentrum und die Entwöhnungsanstalt.
@key p178a/abs3 -/
def anhaltungAnzurechnen (tag : Datum) (m : Massnahme) : Option Folge :=
  if !seit standP178a tag then none
  else some (match m with
    | .forensisch | .entwoehnung => .besteht
    | .rueckfall => .nichtGeregelt)

/-! ## Grenzfälle -/

/-- Reihenfolge: forensisch vor der Strafe, Rückfall nach ihr. -/
theorem stvgReihenfolge :
    massnahmeVorStrafe ⟨2026, 12, 1⟩ .forensisch = some true ∧ massnahmeVorStrafe ⟨2026, 12, 1⟩ .rueckfall = some false
      ∧ massnahmeVorStrafe ⟨2026, 12, 1⟩ .entwoehnung = none ∧ massnahmeVorStrafe ⟨2014, 12, 31⟩ .forensisch = none := by decide

/-- § 178a Abs 2: Genau zwei Jahre reichen nicht. -/
theorem stvgEntwoehnungNebenStrafe :
    entwoehnungNebenStrafe ⟨2026, 12, 1⟩ ⟨24, 0⟩ .nein = some .nichtGeregelt ∧ entwoehnungNebenStrafe ⟨2026, 12, 1⟩ ⟨24, 1⟩ .nein = some .besteht
      ∧ entwoehnungNebenStrafe ⟨2026, 12, 1⟩ ⟨36, 0⟩ .ja = some .ausgeschlossen ∧ entwoehnungNebenStrafe ⟨2026, 12, 1⟩ ⟨36, 0⟩ .offen = some .offen
      ∧ entwoehnungNebenStrafe ⟨2014, 12, 31⟩ ⟨36, 0⟩ .nein = none := by decide

/-- § 178a Abs 3: Rückfallstäter sind nicht genannt. -/
theorem stvgAnrechnung :
    anhaltungAnzurechnen ⟨2026, 12, 1⟩ .forensisch = some .besteht ∧ anhaltungAnzurechnen ⟨2026, 12, 1⟩ .entwoehnung = some .besteht
      ∧ anhaltungAnzurechnen ⟨2026, 12, 1⟩ .rueckfall = some .nichtGeregelt ∧ anhaltungAnzurechnen ⟨2014, 12, 31⟩ .forensisch = none := by decide

/-- Am ersten Tag des ältesten gelesenen Stands gibt es eine Antwort. -/
theorem stvgZusammentreffenStand :
    massnahmeVorStrafe ⟨2015, 1, 1⟩ .forensisch = some true := by decide

end AustrianLawLean.StVG.Zusammentreffen
