import AustrianLawLean.Draussen.Begriffe
import AustrianLawLean.WrBaumSchG.Bewilligung
import AustrianLawLean.WrBaumSchG.Schutz

/-!
# Wiener Baumschutzgesetz: die Übersicht ‚Zelten und Bäume‘

Fassung: RIS, Landesrecht Wien, Gesetzesnummer `20000294`, Stand 26. Dezember 2026: § 1 (`LWI40016878`), § 6 (`LWI40016881`),
§ 7 (`LWI40016882`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 7 Abs 2:** „Die im Zuge von Ersatzpflanzungen gepflanzten Bäume gelten als Baumbestand im Sinne des § 1.“

## Rechtsprechung

Siehe `WrBaumSchG.Schutz` (VwGH zum geschützten Baumbestand); zu § 7 Abs 2 nicht recherchiert.

## Befunde

* **Befund:** Ein Ersatzbaum ist auch unter 40 cm Stammumfang geschützt (`ersatzbaum_unter_40`).

## Nicht modelliert

* Ein Ersatzbaum, der zugleich ein Obstbaum der Liste ist: Ergebnis `offen` (*Lesart*: § 1 Abs 2 Z 3 schließt Obstbäume aus dem
  Gesetz aus, § 7 Abs 2 erklärt Ersatzbäume zum Baumbestand).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wiener Ersatzbäume (§ 7 Abs 2) und Schutzschwelle für die Übersicht | `ersatzbaum_unter_40`

set_option autoImplicit false

namespace AustrianLawLean.WrBaumSchG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Draussen

/-- § 1 Abs 1 mit § 7 Abs 2: geschützt ein Bestandsbaum ab 40 cm (`Schutz.geschuetzt`, ohne Ausnahmegrund) und jeder Ersatzbaum.

@key 20000294/p7/abs2

@nicht-modelliert 20000294/p7/abs1: Meldung der durchgeführten Ersatzpflanzung

@nicht-modelliert 20000294/p7/abs3: Anwuchs der Ersatzpflanzung über zehn Jahre und nochmalige Pflanzung -/
def geschuetzt (ersatzbaum : Bool) (umfangCm : Nat) (art : Schutz.Art) : Wertung :=
  if ersatzbaum then (if art.obstbaum then .offen else .ja) else Schutz.geschuetzt umfangCm art Schutz.Ausnahmen.keine

/-- **Satz:** Ein Ersatzbaum von 20 cm ist geschützt, ein gewöhnlicher nicht; ein Obstbaum als Ersatz ist offen. -/
theorem ersatzbaum_unter_40 :
    geschuetzt true 20 .andere = .ja ∧ geschuetzt false 20 .andere = .nein ∧ geschuetzt true 20 .walnuss = .offen := by
  decide

/-- Die Schwelle des § 1 Abs 1 in Zentimetern (`schwelle_stimmt`). -/
def schwelleCm : Nat := 40

/-- **Satz:** `schwelleCm` ist die Schwelle, mit der `Schutz.geschuetzt` rechnet. -/
theorem schwelle_stimmt :
    Schutz.geschuetzt schwelleCm .andere Schutz.Ausnahmen.keine = .ja ∧
    Schutz.geschuetzt (schwelleCm - 1) .andere Schutz.Ausnahmen.keine = .nein := by
  decide

/-- Wer den Baum schützt: das Gesetz selbst. -/
def baumSchuetzer : List Schuetzer := [.gesetz]

/-- § 6: Die Zahl der Ersatzbäume rechnet `Bewilligung.ersatz`. -/
def ersatzRegel : Ersatzregel := .gesetzStaffel

end AustrianLawLean.WrBaumSchG.Draussen
