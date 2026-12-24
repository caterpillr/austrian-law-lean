/-!
# Schutz der Persönlichkeitsrechte (§ 1 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 1 (`NOR40245840`).

Zitate:
* **§ 1 UbG:**
  * § 1 Abs 1 Satz 1: „Die Persönlichkeitsrechte psychisch Kranker, die in eine Krankenanstalt aufgenommen werden, sind besonders zu schützen.“
  * § 1 Abs 1 Satz 2: „Die Menschenwürde psychisch Kranker ist unter allen Umständen zu achten und zu wahren.“
  * § 1 Abs 2: „Beschränkungen von Persönlichkeitsrechten sind nur zulässig, soweit sie im Verfassungsrecht, in diesem Bundesgesetz oder in anderen gesetzlichen Vorschriften ausdrücklich vorgesehen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH), zu § 1: 2 Treffer. Nicht abgefragt: VwGH, VfGH, LVwG. Die Sätze sind älter als die Fassung
ab 1. Juli 2023; der Wortlaut des § 1 ist gleich geblieben.
* **RS0131240** (`ECLI:AT:OGH0002:2017:RS0131240`, 7Ob146/16w; 2017-01-25): »Es besteht kein generelles Gebot, psychiatrisch untergebrachte Jugendliche von in Vollziehung strafrechtlicher Bestimmungen untergebrachten Jugendlichen zu trennen. Ob eine solche Trennung im Einzelfall erforderlich ist, bestimmt sich nach dem Schutzgebot (§ 1 Abs 1 UbG) und der Notwendigkeit der Gefahrenabwehr (§ 3 Z 1 UbG).«
* **RS0107537** (`ECLI:AT:OGH0002:1997:RS0107537`, 2Ob25/97h; 4Ob17/98y; 1Ob235/06z; 7Ob119/14x; 7Ob82/25x; 2025-08-07): »Das Gericht ist auch berufen, die Zulässigkeit der Unterbringung bereits für die Zeit zwischen Einlieferung in die Krankenanstalt und dem Abschluß der fachärztlichen Untersuchungen (§ 10 UbG) zu prüfen.«

## Befunde

* **Ohne ausdrückliche Grundlage keine Beschränkung** (`ubgPersoenlichkeit_ohne_grundlage_ausgeschlossen`); eine Grundlage allein macht sie aber noch
  nicht zulässig.

**Annahmen:**

* **Ausdrückliche Grundlage** (Abs 2) ist eine Eingabe: Ob eine Bestimmung im Verfassungsrecht, im UbG oder in einem anderen Gesetz die
  Beschränkung ausdrücklich vorsieht, prüft das Modul nicht.
* **„nur zulässig, soweit“** ist eine notwendige Bedingung: Mit Grundlage ist die Beschränkung nicht schon zulässig, die Grundlage kann
  weitere Voraussetzungen haben (etwa §§ 33 bis 34a UbG).

## Nicht modelliert

* @nicht-modelliert p1/abs1/satz1: Programmsatz („besonders zu schützen“) ohne eigene Rechtsfolge, die sich aus Tatsachen berechnen lässt.
* @nicht-modelliert p1/abs1/satz2: Programmsatz zur Menschenwürde; gilt unter allen Umständen, es gibt keinen Fall zu unterscheiden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 2 UbG (Beschränkung von Persönlichkeitsrechten) | `ubgPersoenlichkeit_ohne_grundlage_ausgeschlossen`, `ubgPersoenlichkeit_mit_grundlage_nicht_entschieden`

namespace AustrianLawLean.UbG.Persoenlichkeitsrechte

/-- Wo die Beschränkung ausdrücklich vorgesehen ist (§ 1 Abs 2). -/
structure Grundlage where
  /-- Im Verfassungsrecht. -/
  verfassungsrecht : Bool
  /-- In diesem Bundesgesetz. -/
  ubg : Bool
  /-- In anderen gesetzlichen Vorschriften. -/
  anderesGesetz : Bool
  deriving DecidableEq, Repr

/-- Was § 1 Abs 2 über eine Beschränkung sagt. -/
inductive Ergebnis where
  /-- Ohne ausdrückliche Grundlage ist die Beschränkung nicht zulässig. -/
  | ausgeschlossen
  /-- § 1 Abs 2 schließt sie nicht aus; ob sie zulässig ist, regelt die Grundlage selbst. -/
  | nichtNachAbs2Ausgeschlossen
  deriving DecidableEq, Repr

/-- § 1 Abs 2 UbG.

    @key 10002936/p1/abs2 -/
def beschraenkung (g : Grundlage) : Ergebnis :=
  if g.verfassungsrecht = true ∨ g.ubg = true ∨ g.anderesGesetz = true then .nichtNachAbs2Ausgeschlossen else .ausgeschlossen

/-- § 1 Abs 2: Ohne ausdrückliche Grundlage ist jede Beschränkung ausgeschlossen. -/
theorem ubgPersoenlichkeit_ohne_grundlage_ausgeschlossen : beschraenkung ⟨false, false, false⟩ = .ausgeschlossen := by
  decide

/-- § 1 Abs 2: Jede der drei Grundlagen genügt, damit Abs 2 nicht ausschließt. -/
theorem ubgPersoenlichkeit_mit_grundlage_nicht_entschieden (g : Grundlage)
    (h : g.verfassungsrecht = true ∨ g.ubg = true ∨ g.anderesGesetz = true) : beschraenkung g = .nichtNachAbs2Ausgeschlossen := by
  exact ite_eq_left h

end AustrianLawLean.UbG.Persoenlichkeitsrechte
