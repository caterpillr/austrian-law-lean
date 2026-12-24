import AustrianLawLean.ZPO.Verbrauchersachen617

/-!
# Notare: Schiedsgerichte bei den Kammern (§ 188 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, NO (Gesetzesnummer `10001677`): § 188 (`NOR40030072`).

Zitate:
* **§ 188 NO:**
  * § 188 Abs 1: „Bei den Notariatskammern können durch Beschluss der Kollegiumsversammlung, bei der Österreichischen Notariatskammer durch Beschluss des Delegiertentags jeweils Schiedsgerichte für Streitigkeiten im Sinne der §§ 577 ff ZPO errichtet werden.“
  * § 188 Abs 2: „Der Delegiertentag der Österreichischen Notariatskammer hat für die Schiedsgerichte nach Abs. 1 eine einheitliche Schiedsgerichtsordnung zu erlassen.“
  * § 188 Abs 3: „Die Organe der Schiedsgerichte sind bei der Ausübung ihrer Funktion unabhängig und an keine Weisungen gebunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze `NO §188`: 1 Treffer (RS0006104, zu einer früheren Fassung des § 188; nicht übernommen).

## Spannungen

**Wortlautfragen:**
* § 188 Abs 1 verweist auf ‚Streitigkeiten im Sinne der §§ 577 ff ZPO‘. Für Verbraucher gilt § 617 ZPO mit: Eine Schiedsvereinbarung zwischen Unternehmer und Verbraucher ist nur für
  bereits entstandene Streitigkeiten wirksam (`no188_verbraucher_vorab_ausgeschlossen`, `ZPO.Verbrauchersachen617`).

## Befunde

* Die Errichtung ist eine Befugnis der Kollegiumsversammlung bzw. des Delegiertentags; die Schiedsgerichtsordnung zu erlassen ist dagegen eine Pflicht des Delegiertentags.
* Ob eine Kammer ein Schiedsgericht errichtet hat oder die Schiedsgerichtsordnung besteht, sagt das Gesetz nicht; das steht in Beschlüssen der Kammern.

**Annahmen:**
* Ein anderes Organ als das genannte errichtet kein Schiedsgericht nach § 188; das Gesetz sagt das nicht ausdrücklich, die Funktion antwortet ‚nicht geregelt‘.

## Nicht modelliert

* Das Schiedsverfahren selbst (§§ 577 ff ZPO, eigene Module) und die Schiedsgerichtsordnung der Notariatskammer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 188 NO mit §§ 577 ff, 617 ZPO (Errichtung der Schiedsgerichte, Schiedsgerichtsordnung, Unabhängigkeit) | `no188_errichtung_nur_vom_eigenen_organ`, `no188_verbraucher_vorab_ausgeschlossen`

namespace AustrianLawLean.NO.Schiedsgerichte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verbrauchersachen617

/-- Bei welcher Kammer das Schiedsgericht errichtet wird. -/
inductive Kammer188 where
  | notariatskammer
  | oesterreichischeNotariatskammer
  deriving DecidableEq, Repr

/-- Wer den Beschluss fasst. -/
inductive Organ188 where
  | kollegiumsversammlung
  | delegiertentag
  | anderes
  deriving DecidableEq, Repr

/-- § 188 Abs 1: Kann dieses Organ bei dieser Kammer ein Schiedsgericht errichten? Die Kollegiumsversammlung bei der Notariatskammer, der
    Delegiertentag bei der Österreichischen Notariatskammer.
    @key 10001677/p188/abs1 -/
def errichtung188 : Kammer188 → Organ188 → Ausgang
  | .notariatskammer, .kollegiumsversammlung => .besteht
  | .oesterreichischeNotariatskammer, .delegiertentag => .besteht
  | _, _ => .nichtGeregelt

/-- § 188 Abs 2: Ist der Delegiertentag zum Erlass der einheitlichen Schiedsgerichtsordnung verpflichtet? Er hat sie zu erlassen; die Frage ist,
    ob sie noch aussteht.
    @key 10001677/p188/abs2 -/
def schiedsgerichtsordnungAusstehend188 (erlassen : Bool) : Bool := !erlassen

/-- § 188 Abs 3: Ist eine Weisung an ein Organ des Schiedsgerichts verbindlich? Bei der Ausübung der Funktion nicht.
    @key 10001677/p188/abs3 -/
def weisungVerbindlich188 (betrifftAusuebungDerFunktion : Bool) : Ausgang :=
  if betrifftAusuebungDerFunktion then .ausgeschlossen else .nichtGeregelt

/-- Jede Kammer errichtet nur durch ihr eigenes Organ. -/
theorem no188_errichtung_nur_vom_eigenen_organ :
    errichtung188 .notariatskammer .delegiertentag = .nichtGeregelt ∧
    errichtung188 .oesterreichischeNotariatskammer .kollegiumsversammlung = .nichtGeregelt ∧
    errichtung188 .notariatskammer .kollegiumsversammlung = .besteht := by
  decide

/-- Für Streitigkeiten zwischen Unternehmer und Verbraucher, die noch nicht entstanden sind, ist die Vereinbarung auch vor einem Schiedsgericht
    der Kammer ausgeschlossen (§ 617 Abs 1 ZPO). -/
theorem no188_verbraucher_vorab_ausgeschlossen (ps : List Beteiligter617) (h : zwischenUnternehmerUndVerbraucher617 ps = .ja) :
    wirksamAbgeschlossen617 ps false = .ausgeschlossen := by
  unfold wirksamAbgeschlossen617
  rw [h]
  rfl

example : schiedsgerichtsordnungAusstehend188 false = true ∧ schiedsgerichtsordnungAusstehend188 true = false ∧
    weisungVerbindlich188 true = .ausgeschlossen ∧ weisungVerbindlich188 false = .nichtGeregelt := by
  decide

end AustrianLawLean.NO.Schiedsgerichte
