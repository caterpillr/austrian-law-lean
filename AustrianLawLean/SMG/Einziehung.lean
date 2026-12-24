import AustrianLawLean.SMG.Geltung
import AustrianLawLean.StGB.VerfallEinziehung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Einziehung von Suchtmitteln (§ 34 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 34 (`NOR40164053`),
heutiger Wortlaut seit dem 1. Jänner 2015 (§ 47 Abs 13; frühere Fassung `NOR12141043`, nicht modelliert).

Zitate:
* **§ 445a Abs 2 StPO** (`NOR40106020`): „In den Fällen, in denen das Verfahren durch die Staatsanwaltschaft nach den Bestimmungen des 10. oder 11. Hauptstücks, anderen auf sie verweisenden Vorschriften oder gemäß § 35 SMG beendet wird, hat die Staatsanwaltschaft nach Durchführung des in Abs. 1 vorgesehenen Verfahrens die Einziehung anzuordnen und das in § 408 Abs. 2 vorgesehene Verfahren durchzuführen, soweit nicht ein Haftungsbeteiligter die Entscheidung des Gerichts verlangt.“
* **§ 34 SMG:**
  * § 34 Abs 1: „Suchtmittel und in § 27 Abs. 1 Z 2 und 3 genannte Pflanzen und Pilze, die den Gegenstand einer mit Strafe bedrohten Handlung nach diesem Bundesgesetz bilden, sind nach Maßgabe des § 26 StGB einzuziehen.“
  * § 34 Abs 2 Satz 1: „Über Suchtmittel und in § 27 Abs. 1 Z 2 und 3 genannte Pflanzen und Pilze, die sichergestellt wurden und nicht für Beweiszwecke benötigt werden, kann die Staatsanwaltschaft nach Durchführung des in § 445a Abs. 1 der Strafprozessordnung, BGBl. 631/1975, vorgesehenen Verfahrens die Einziehung anordnen.“
  * § 34 Abs 2 Satz 2: „Verlangt der Beschuldigte oder ein Haftungsbeteiligter die Entscheidung des Gerichts, so hat der Ankläger einen selbständigen Antrag auf Einziehung zu stellen, über den der Einzelrichter des Landesgerichts im Ermittlungsverfahren mit Beschluss zu entscheiden hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze zu § 34: 3 Treffer (RS0088115, RS0088184, RS0133343). RS0088115 und
RS0088184 ergingen zum Suchtgiftgesetz. RS0088184: Der Verfall erfasst nicht die Umschließungen des Suchtgifts; ohne die
Voraussetzungen des § 26 StGB können sie auch nicht eingezogen werden. RS0088115: Ein Suchtgift betreffendes
Einziehungserkenntnis bleibt von der Aufhebung des zugrunde liegenden Schuldspruchs unberührt, weil Suchtgift jedenfalls
einzuziehen ist (Rechtsmittelverfahren, nicht modelliert). § 34 nennt heute Suchtmittel, Pflanzen und Pilze. VwGH und VfGH
nicht abgefragt.

## Spannungen

Keine gefunden.

## Befunde

* **§ 34 erfasst nur Suchtmittel und die Pflanzen und Pilze des § 27 Abs 1 Z 2 und 3 (`smg34NurGenannte`):** Für andere
  Gegenstände sagt § 34 nichts (§ 26 StGB kann unmittelbar anwendbar sein).
* **Die Maßgabe des § 26 StGB gilt (`smg34NachMassgabeStGB`).**
* **Verlangen des Betroffenen (`smg34Verlangen`):** Verlangt der Beschuldigte oder Haftungsbeteiligte die Entscheidung des
  Gerichts, ordnet die Staatsanwaltschaft nicht mehr selbst an.

**Annahmen:** Der Verweis auf § 445a Abs 1 StPO meint das dort vorgesehene Verfahren mit Anhörung; ob es durchgeführt ist
und ob das Verfahren auf eine der Arten des § 445a Abs 2 StPO beendet ist, sind Eingabewerte (§ 45: Verweise in der jeweils
geltenden Fassung). Ob die Gegenstände für Beweiszwecke benötigt werden, ist eine Wertung.

## Nicht modelliert

* Die Entscheidung des Einzelrichters selbst und Rechtsmittel; die Sicherstellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 34 SMG, § 26 StGB, § 445a StPO | `smg34NurGenannte`, `smg34Verlangen`

namespace AustrianLawLean.SMG.Einziehung

open AustrianLawLean.Grundlagen StGB.VerfallEinziehung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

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
  /-- Offen, ob die Gegenstände für Beweiszwecke benötigt werden. -/
  | offen
  /-- § 34 Abs 2 erfasst den Fall, aber noch kein Verfahren nach § 445a StPO. -/
  | verfahren445aFehlt
  /-- Die Staatsanwaltschaft kann anordnen (Ermessen). -/
  | staatsanwaltschaftKann
  /-- § 445a Abs 2 StPO: Die Staatsanwaltschaft hat anzuordnen. -/
  | staatsanwaltschaftMuss
  /-- Selbständiger Antrag des Anklägers, Beschluss des Einzelrichters. -/
  | antragAnDasGericht
  deriving DecidableEq, Repr

/-- § 34 Abs 2 mit § 445a Abs 2 StPO. `beendetNach445aAbs2`: Die Staatsanwaltschaft hat das Verfahren nach dem 10. oder
    11. Hauptstück der StPO, einer darauf verweisenden Vorschrift oder § 35 SMG beendet.

    * @key p34/abs2/satz1
    * @key p34/abs2/satz2 -/
def abs2 (g : Gegenstand) (sichergestellt : Bool) (beweisBenoetigt : Wertung)
    (beendetNach445aAbs2 verfahrenNach445aDurchgefuehrt verlangtGericht : Bool) : Weg :=
  if !genannt g || !sichergestellt then .nichtErfasst
  else match beweisBenoetigt with
    | .ja => .nichtErfasst
    | .offen => .offen
    | .nein =>
      if verlangtGericht then .antragAnDasGericht
      else if !verfahrenNach445aDurchgefuehrt then .verfahren445aFehlt
      else if beendetNach445aAbs2 then .staatsanwaltschaftMuss
      else .staatsanwaltschaftKann

instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Weg :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Weg.offen

/-- Entscheidet die Verfeinerung die offene Beweisfrage, verfeinert sich nur der offene Ausgang. -/
theorem smg34Monoton (g : Gegenstand) (s b v w : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun beweis : Wertung => abs2 g s beweis b v w) := by
  intro a a' h
  rcases h with h | h
  · subst h
    show abs2 g s .offen b v w = .offen ∨ abs2 g s .offen b v w = abs2 g s a' b v w
    cases g <;> cases s <;> cases a' <;> simp [abs2, genannt]
  · subst h
    exact Or.inr rfl

/-- § 34 Abs 1 und 2 am Tag der Entscheidung; vor dem 1. Jänner 2015 keine Antwort. -/
def ergebnisAbs2 (tag : Datum) (g : Gegenstand) (s : Bool) (beweis : Wertung) (b v w : Bool) : Option Weg :=
  Geltung.ab Geltung.ab2015 tag (abs2 g s beweis b v w)

/-! ## Sätze -/

/-- Andere Gegenstände erfasst § 34 nicht. -/
theorem smg34NurGenannte (t : Bool) (e : Einziehung) :
    abs1 .sonstiger t e = none ∧ abs2 .sonstiger true .nein false true false = .nichtErfasst := by
  exact ⟨rfl, rfl⟩

/-- Die Einziehung richtet sich nach § 26 StGB. -/
theorem smg34NachMassgabeStGB (e : Einziehung) : abs1 .suchtmittel true e = some (einziehung e) := rfl

/-- Mit dem Verlangen des Betroffenen entscheidet das Gericht; ohne Verfahren nach § 445a StPO ist noch nichts
    anzuordnen; nach einer Beendigung nach § 445a Abs 2 StPO muss die Staatsanwaltschaft anordnen. -/
theorem smg34Verlangen :
    abs2 .suchtmittel true .nein false true true = .antragAnDasGericht ∧
    abs2 .suchtmittel true .nein true true true = .antragAnDasGericht ∧
    abs2 .pflanzeOderPilz true .nein false true false = .staatsanwaltschaftKann ∧
    abs2 .suchtmittel true .nein true true false = .staatsanwaltschaftMuss ∧
    abs2 .suchtmittel true .nein false false false = .verfahren445aFehlt ∧
    abs2 .suchtmittel true .nein true false false = .verfahren445aFehlt ∧
    abs2 .suchtmittel true .ja false true false = .nichtErfasst ∧
    abs2 .suchtmittel true .offen false true false = .offen ∧
    abs2 .suchtmittel false .nein false true false = .nichtErfasst ∧
    ergebnisAbs2 ⟨2014, 12, 31⟩ .suchtmittel true .nein false true false = none ∧
    ergebnisAbs2 ⟨2015, 1, 1⟩ .suchtmittel true .nein false true false = some .staatsanwaltschaftKann := by decide

/-- § 34 Abs 1 am Tag der Entscheidung; vor dem 1. Jänner 2015 keine Antwort. -/
def ergebnisAbs1 (tag : Datum) (g : Gegenstand) (gegenstandEinerSmgTat : Bool) (e : Einziehung) :
    Option (Option Anordnung) :=
  Geltung.ab Geltung.ab2015 tag (abs1 g gegenstandEinerSmgTat e)

/-- Vor 2015 keine Antwort zu Abs 1. -/
theorem smg34StichtagAbs1 (g : Gegenstand) (t : Bool) (e : Einziehung) :
    ergebnisAbs1 ⟨2014, 12, 31⟩ g t e = none ∧ ergebnisAbs1 ⟨2015, 1, 1⟩ g t e = some (abs1 g t e) := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.SMG.Einziehung
