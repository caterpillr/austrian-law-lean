import AustrianLawLean.SMG.Geltung
import AustrianLawLean.StGB.VerfallEinziehung

/-!
# Einziehung von Suchtmitteln (§ 34 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 34 (`NOR40164053`),
heutiger Wortlaut seit dem 1. Jänner 2015 (§ 47 Abs 13; frühere Fassung `NOR12141043`, nicht modelliert).

Zitate:
* **§ 34 SMG:**
  * § 34 Abs 1: „Suchtmittel und in § 27 Abs. 1 Z 2 und 3 genannte Pflanzen und Pilze, die den Gegenstand einer mit Strafe bedrohten Handlung nach diesem Bundesgesetz bilden, sind nach Maßgabe des § 26 StGB einzuziehen.“
  * § 34 Abs 2 Satz 1: „Über Suchtmittel und in § 27 Abs. 1 Z 2 und 3 genannte Pflanzen und Pilze, die sichergestellt wurden und nicht für Beweiszwecke benötigt werden, kann die Staatsanwaltschaft nach Durchführung des in § 445a Abs. 1 der Strafprozessordnung, BGBl. 631/1975, vorgesehenen Verfahrens die Einziehung anordnen.“
  * § 34 Abs 2 Satz 2: „Verlangt der Beschuldigte oder ein Haftungsbeteiligter die Entscheidung des Gerichts, so hat der Ankläger einen selbständigen Antrag auf Einziehung zu stellen, über den der Einzelrichter des Landesgerichts im Ermittlungsverfahren mit Beschluss zu entscheiden hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze zu § 34: 3 Treffer (RS0088115, RS0088184, RS0133343). RS0088115 und
RS0088184 ergingen zum Suchtgiftgesetz: Verpackungen und Geräte sind nicht nach der Suchtgiftbestimmung einzuziehen,
sondern nur unter den Voraussetzungen des § 26 StGB; § 34 nennt heute Suchtmittel, Pflanzen und Pilze. VwGH und VfGH nicht
abgefragt.

## Spannungen

Keine gefunden.

## Befunde

* **§ 34 erfasst nur Suchtmittel und die Pflanzen und Pilze des § 27 Abs 1 Z 2 und 3 (`smg34NurGenannte`):** Für andere
  Gegenstände sagt § 34 nichts (§ 26 StGB kann unmittelbar anwendbar sein).
* **Die Maßgabe des § 26 StGB gilt (`smg34NachMassgabeStGB`).**
* **Verlangen des Betroffenen (`smg34Verlangen`):** Verlangt der Beschuldigte oder Haftungsbeteiligte die Entscheidung des
  Gerichts, ordnet die Staatsanwaltschaft nicht mehr selbst an.

**Annahmen:** Der Verweis auf § 445a Abs 1 StPO meint das dort vorgesehene Verfahren mit Anhörung; ob es durchgeführt ist,
ist Eingabewert (§ 45: Verweise in der jeweils geltenden Fassung).

## Nicht modelliert

* Die Entscheidung des Einzelrichters selbst und Rechtsmittel; die Sicherstellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 34 SMG, § 26 StGB, § 445a StPO | `smg34NurGenannte`, `smg34Verlangen`

namespace AustrianLawLean.SMG.Einziehung

open AustrianLawLean.Grundlagen StGB.VerfallEinziehung

/-- Womit die Handlung begangen wurde. -/
inductive Gegenstand where
  | suchtmittel
  /-- Pflanze oder Pilz im Sinne des § 27 Abs 1 Z 2 und 3. -/
  | pflanzeOderPilz
  /-- Etwa Verpackung oder Gerät. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Steht der Gegenstand in § 34? -/
def genannt : Gegenstand → Bool
  | .sonstiger => false
  | _ => true

/-- § 34 Abs 1: Einziehung nach Maßgabe des § 26 StGB; `none`, wenn § 34 den Fall nicht erfasst (kein genannter
    Gegenstand oder nicht Gegenstand einer mit Strafe bedrohten Handlung nach dem SMG).

    * @key p34/abs1 -/
def abs1 (g : Gegenstand) (gegenstandEinerSmgTat : Bool) (e : Einziehung) : Option Anordnung :=
  if genannt g && gegenstandEinerSmgTat then some (einziehung e) else none

/-- Wer über die Einziehung sichergestellter Gegenstände entscheidet (§ 34 Abs 2). -/
inductive Weg where
  /-- § 34 Abs 2 erfasst den Fall nicht. -/
  | nichtErfasst
  /-- Die Staatsanwaltschaft kann anordnen (Ermessen). -/
  | staatsanwaltschaftKann
  /-- Selbständiger Antrag des Anklägers, Beschluss des Einzelrichters. -/
  | antragAnDasGericht
  deriving DecidableEq, Repr

/-- § 34 Abs 2.

    * @key p34/abs2/satz1
    * @key p34/abs2/satz2 -/
def abs2 (g : Gegenstand) (sichergestellt fuerBeweiszwecke verfahrenNach445aDurchgefuehrt verlangtGericht : Bool) : Weg :=
  if !genannt g || !sichergestellt || fuerBeweiszwecke then .nichtErfasst
  else if verlangtGericht then .antragAnDasGericht
  else if verfahrenNach445aDurchgefuehrt then .staatsanwaltschaftKann
  else .nichtErfasst

/-- § 34 Abs 1 und 2 am Tag der Entscheidung; vor dem 1. Jänner 2015 keine Antwort. -/
def ergebnisAbs2 (tag : Datum) (g : Gegenstand) (s b v w : Bool) : Option Weg :=
  Geltung.ab Geltung.ab2015 tag (abs2 g s b v w)

/-! ## Sätze -/

/-- Andere Gegenstände erfasst § 34 nicht. -/
theorem smg34NurGenannte (t : Bool) (e : Einziehung) : abs1 .sonstiger t e = none ∧ abs2 .sonstiger true false true false = .nichtErfasst := by
  exact ⟨rfl, rfl⟩

/-- Die Einziehung richtet sich nach § 26 StGB. -/
theorem smg34NachMassgabeStGB (e : Einziehung) : abs1 .suchtmittel true e = some (einziehung e) := rfl

/-- Mit dem Verlangen des Betroffenen entscheidet das Gericht. -/
theorem smg34Verlangen :
    abs2 .suchtmittel true false true true = .antragAnDasGericht ∧
    abs2 .pflanzeOderPilz true false true false = .staatsanwaltschaftKann ∧
    abs2 .suchtmittel true true true false = .nichtErfasst ∧
    abs2 .suchtmittel false false true false = .nichtErfasst ∧
    abs2 .suchtmittel true false false false = .nichtErfasst ∧
    ergebnisAbs2 ⟨2014, 12, 31⟩ .suchtmittel true false true false = none ∧
    ergebnisAbs2 ⟨2015, 1, 1⟩ .suchtmittel true false true false = some .staatsanwaltschaftKann := by decide

/-- § 34 Abs 1 am Tag der Entscheidung; vor dem 1. Jänner 2015 keine Antwort. -/
def ergebnisAbs1 (tag : Datum) (g : Gegenstand) (gegenstandEinerSmgTat : Bool) (e : Einziehung) :
    Option (Option Anordnung) :=
  Geltung.ab Geltung.ab2015 tag (abs1 g gegenstandEinerSmgTat e)

/-- Vor 2015 keine Antwort zu Abs 1. -/
theorem smg34StichtagAbs1 (g : Gegenstand) (t : Bool) (e : Einziehung) :
    ergebnisAbs1 ⟨2014, 12, 31⟩ g t e = none ∧ ergebnisAbs1 ⟨2015, 1, 1⟩ g t e = some (abs1 g t e) := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.SMG.Einziehung
