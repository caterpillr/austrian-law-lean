import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ablaufhemmung: Die Frist endet frühestens zwei Wochen nach der Verhinderung

Gemeinsamer Rechenkern für Bestimmungen, nach denen eine laufende Verjährungs- oder Verfallsfrist „bis zum Ablauf von zwei
Wochen nach Ende“ einer Dienstverhinderung gehemmt bleibt (§ 9a AngG, § 18a UrlG). Dieses Modul zitiert keine Norm; die
Voraussetzungen (Art der Verhinderung, Stichtag) prüft das aufrufende Modul.

**Befund:** Fällt das so bestimmte Ende auf einen freien Tag, ist offen, ob es dort bleibt oder auf den nächsten Werktag rückt
(`ablaufhemmung_am_freien_tag_offen`).

## Annahmen

* Die Verschiebung am Ende einer Verjährungsfrist sagt der Text nicht. Beide Enden werden geführt (das rechnerische und das
  nach Art 5 EuFrÜb verschobene), dazwischen ist das Ergebnis offen. Das gilt auch, wenn die Hemmung nicht greift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: gemeinsamer Rechenkern der Ablaufhemmung (§ 9a AngG, § 18a UrlG) | `ablaufhemmung_am_freien_tag_offen`

namespace AustrianLawLean.Grundlagen.Ablaufhemmung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel Ende)

/-- Ablaufhemmung im Kern: Greift sie, endet die Frist nicht vor `fruehestens`, sonst am `ablauf`. -/
def spaetestes (ablauf : Datum) (greift : Bool) (fruehestens : Datum) : Datum :=
  if greift && Datum.lt ablauf fruehestens then fruehestens else ablauf

/-- Das Ende einer Frist, die am `ablauf` enden würde. `erfasst`: Die Hemmung gilt für den Anspruch und die Verhinderung.
`beginn` und `endeVerhinderung` sind der erste und letzte Tag der Verhinderung. Ein freier letzter Tag gibt `offen`. -/
def ende (ablauf : Datum) (erfasst : Bool) (beginn endeVerhinderung : Datum) : Ende :=
  let letzter := spaetestes ablauf (erfasst && Datum.le beginn ablauf) (endeVerhinderung.plusTage 14)
  Ende.aus letzter.toTag (Regel.zivilrecht.ende (argKalender .offen) letzter.toTag).spaet

/-- Ende am Sonntag, 28. Februar 2027 (nach dem Kern bleibt offen, ob es auf Montag rückt); am Freitag steht es fest. -/
theorem ablaufhemmung_am_freien_tag_offen :
    ende ⟨2027, 2, 28⟩ false ⟨2027, 3, 1⟩ ⟨2027, 3, 12⟩ = .offen (Datum.toTag ⟨2027, 2, 28⟩) (Datum.toTag ⟨2027, 3, 1⟩) ∧
    ende ⟨2027, 3, 1⟩ false ⟨2027, 3, 1⟩ ⟨2027, 3, 12⟩ = .am (Datum.toTag ⟨2027, 3, 1⟩) ∧
    ende ⟨2027, 3, 26⟩ false ⟨2027, 3, 1⟩ ⟨2027, 3, 12⟩ = .offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩) := by
  decide +kernel

/-- Grenztage: Freistellung von 9. bis 13. März 2026. Eine Frist, die am ersten Tag oder bis zum 13. Tag danach abliefe, läuft am
14. Tag ab (27. März, Freitag); war der Anspruch nicht erfasst, bleibt der 10. März. -/
theorem ablaufhemmung_grenztage :
    ende ⟨2026, 3, 9⟩ true ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = .am (Datum.toTag ⟨2026, 3, 27⟩) ∧
    ende ⟨2026, 3, 10⟩ true ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = .am (Datum.toTag ⟨2026, 3, 27⟩) ∧
    ende ⟨2026, 3, 26⟩ true ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = .am (Datum.toTag ⟨2026, 3, 27⟩) ∧
    ende ⟨2026, 3, 10⟩ false ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ = .am (Datum.toTag ⟨2026, 3, 10⟩) := by decide +kernel

end AustrianLawLean.Grundlagen.Ablaufhemmung
