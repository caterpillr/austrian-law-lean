import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermark: Frist für die Bestellung der Sicherheitsvertrauenspersonen (§§ 11, 12 der Durchführungsverordnung)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Verordnung über die Durchführung des Bedienstetenschutzes im Bereich
der Dienststellen des Landes (LGBl. Nr. 35/2004 zuletzt geändert durch LGBl. Nr. 14/2026, Gesetzesnummer `20000225`):
§ 11 (`LST40003666`), § 12 (`LST40003667`).

§ 11: „Die Bestellung von Sicherheitsvertrauenspersonen hat binnen acht Wochen nach Ablauf der vorangegangenen
Funktionsperiode zu erfolgen.“

§ 12 Abs 1: „Wenn während der Funktionsperiode eine Sicherheitsvertrauensperson vorzeitig abberufen wird oder ihre Funktion
erlischt, hat binnen acht Wochen eine Nachbesetzung zu erfolgen.“

Für Gemeinden und Gemeindeverbände gilt diese Verordnung (außer § 26) nach § 1 der Verordnung LGBl. Nr. 36/2006
(Gesetzesnummer 20000227) sinngemäß; ergänzend gelesen.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Acht Wochen (`bestellung_grenze`):** Die Bestellung ist am 56. Tag nach dem Ablauf der Funktionsperiode noch fristgerecht.

## Annahmen

* Acht Wochen sind 56 Tage ab dem Ablauftag bzw. ab dem Ausscheiden. Ob ein freier Tag das Ende verschiebt, sagt die
  Verordnung nicht: zwischen dem rechnerischen und dem nächsten Werktag `offen`.

## Nicht modelliert

* Die übrigen Bestimmungen der Verordnung: Sie übernehmen Bundesverordnungen, etwa die Arbeitsstättenverordnung
  (§ 17), die Bildschirmarbeitsverordnung (§ 22) und die Verordnung über die Gesundheitsüberwachung 2025 (§ 25, mit den
  Abständen der Untersuchungen nach § 43 Abs 2 St.-BSG).
* @nicht-modelliert 20000225/p12/abs2: Wirkungsbereich und Rest der Funktionsperiode.
* @nicht-modelliert 20000225/p12/abs3: Neubestellung, wenn alle ausscheiden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12 Bedienstetenschutz-Verordnung Steiermark (Bestellfrist) | `bestellung_grenze`

set_option autoImplicit false

namespace AustrianLawLean.StmkBSG.Bestellfrist

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Ist die Bestellung oder Nachbesetzung am Tag `bestellt` innerhalb von acht Wochen nach `anlass` (Ablauf der
    Funktionsperiode bzw. Ausscheiden) erfolgt? Vor dem Anlass liegende Bestellung ist früh genug.
    @key 20000225/p11
    @key 20000225/p12/abs1 -/
def fristgerecht (anlass bestellt : Datum) : Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage anlass 56) bestellt

/-- 56 Tage nach dem 1. März 2027 ist der 26. April (Montag): rechtzeitig, am 27. April nicht mehr. -/
theorem bestellung_grenze :
    fristgerecht ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ fristgerecht ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

end AustrianLawLean.StmkBSG.Bestellfrist
