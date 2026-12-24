import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Voraussetzungen

/-!
# Unterbringung nach Aufnahme ohne Beschränkung oder auf Verlangen (§ 11 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 11 (`NOR40245849`).

Zitate:
* **§ 11 UbG:**
  * § 11 Satz 1: „§ 10 ist auch anzuwenden, wenn“
  * § 11 Z 1: „bei einem sonst in die psychiatrische Abteilung aufgenommenen, in seiner Bewegungsfreiheit nicht beschränkten Menschen Grund für die Annahme besteht, dass die Voraussetzungen der Unterbringung vorliegen, oder“
  * § 11 Z 2: „ein auf Verlangen Untergebrachter das Verlangen widerruft oder nach Ablauf von sechs Wochen nicht erneut erklärt oder die zulässige Gesamtdauer der Unterbringung auf Verlangen abgelaufen ist und jeweils Grund für die Annahme besteht, dass die Voraussetzungen der Unterbringung weiterhin vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH) zu § 11: 2 Treffer, VwGH: 11 Treffer (nicht gelesen), VfGH: 0. Nicht abgefragt: LVwG. Die OGH-Sätze
sind zur alten Fassung.
* **RS0133299** (`ECLI:AT:OGH0002:2020:RS0133299`, 1Ob153/20m; 1Ob78/26s; 2026-08-27): »Sowohl die Durchführung des ersten Schritts im Verfahren nach § 11 Z 1 UbG als auch die pflichtwidrige Entscheidung, trotz Vorliegens der Voraussetzungen für eine Unterbringung davon abzusehen, gehören bereits zum Unterbringungsverfahren und damit zum hoheitlichen Aufgabenbereich.«
* **RS0133300** (`ECLI:AT:OGH0002:2020:RS0133300`, 1Ob153/20m; 2020-09-24): »Die Betreiberin der Krankenanstalt ist im Zusammenhang mit der Durchführung der Aufnahmeuntersuchung und der Entscheidung über die Unterbringung eines Patienten nach dem UbG nicht selbst Organ.«

## Befunde

* **Ein Widerruf genügt sofort** (`ubgNachtraeglich_widerruf`): Wer auf eigenes Verlangen untergebracht ist und widerruft, kann ab dem ersten Tag
  nach § 10 aufgenommen werden, wenn es Grund für die Annahme der Voraussetzungen gibt.

**Annahmen:**

* **„Grund für die Annahme“** ist eine Wertung.
* **Minderjährige:** Die §§ 40 ff ändern § 11 nicht.
* **Widerruf, erneute Erklärung nach sechs Wochen und Gesamtdauer** (Z 2) sind drei Auslöser. Der Ablauf wird mit
  `UbG.Voraussetzungen.pruefeDauer` aus Beginn und heutigem Tag berechnet (§ 7): Ohne erneutes Verlangen ist nach sechs Wochen,
  mit erneutem Verlangen nach zehn Wochen „überschritten“. Damit sind der zweite und dritte Auslöser zusammengefasst.
* **Nur die neue Fassung** (§ 42 Abs 5 Z 2).

## Nicht modelliert

* Was § 10 im Einzelnen verlangt (`UbG.Aufnahme`); die alte Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 UbG (§ 10 auch nach Aufnahme) | `ubgNachtraeglich_widerruf`, `ubgNachtraeglich_sechsWochen`, `ubgNachtraeglich_ohne_grund_nicht`

namespace AustrianLawLean.UbG.NachtraeglicheAufnahme

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.UbG.Voraussetzungen (Dauer pruefeDauer)

/-- Ob § 10 (Aufnahme ohne Verlangen) nach § 11 auch anzuwenden ist. -/
inductive Anwendung where
  /-- § 10 ist anzuwenden. -/
  | paragraf10
  /-- § 11 erfasst den Fall nicht. -/
  | nichtNachParagraf11
  /-- Offen, ob es Grund für die Annahme gibt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Z 1 UbG: sonst aufgenommen, nicht in der Bewegungsfreiheit beschränkt, Grund für die Annahme der Voraussetzungen.

    @key 10002936/p11/t1/satz1
    @key 10002936/p11/z1 -/
def sonstAufgenommen (l : Lage) (beschraenkt : Bool) (grundFuerVoraussetzungen : Wertung) : Zeitlich Anwendung :=
  anwenden .ereignis l (if beschraenkt = true then .nichtNachParagraf11 else match grundFuerVoraussetzungen with
    | .ja => .paragraf10
    | .nein => .nichtNachParagraf11
    | .offen => .offen)

/-- § 11 Z 2 UbG: auf Verlangen untergebracht; Widerruf oder Ablauf (§ 7) und Grund für die Annahme, dass die Voraussetzungen weiter
    bestehen.

    @key 10002936/p11/z2 -/
def aufVerlangenUntergebracht (l : Lage) (widerrufen : Bool) (beginn heute : Nat) (erneutesVerlangen : Bool)
    (grundFuerVoraussetzungen : Wertung) : Zeitlich Anwendung :=
  anwenden .ereignis l
    (if widerrufen = true ∨ pruefeDauer beginn heute erneutesVerlangen = .ueberschritten then
      (match grundFuerVoraussetzungen with
      | .ja => .paragraf10
      | .nein => .nichtNachParagraf11
      | .offen => .offen)
    else .nichtNachParagraf11)

/-- § 11 Z 2: Der Widerruf genügt auch am ersten Tag. -/
theorem ubgNachtraeglich_widerruf (beginn : Nat) (e : Bool) :
    aufVerlangenUntergebracht Geltung.neu true beginn beginn e .ja = .geprueft .paragraf10 := by
  unfold aufVerlangenUntergebracht anwenden
  rw [ite_eq_left (Or.inl rfl)]
  rfl

/-- § 11 Z 2: Ohne erneutes Verlangen endet die Zeit nach sechs Wochen, mit erneutem Verlangen nicht. -/
theorem ubgNachtraeglich_sechsWochen :
    aufVerlangenUntergebracht Geltung.neu false 1000 1042 false .ja = .geprueft .nichtNachParagraf11 ∧
    aufVerlangenUntergebracht Geltung.neu false 1000 1043 false .ja = .geprueft .paragraf10 ∧
    aufVerlangenUntergebracht Geltung.neu false 1000 1043 true .ja = .geprueft .nichtNachParagraf11 ∧
    aufVerlangenUntergebracht Geltung.neu false 1000 1071 true .ja = .geprueft .paragraf10 := by
  decide

/-- § 11: Ohne Grund für die Annahme der Voraussetzungen kein § 10; und Z 1 nur für nicht beschränkte Menschen. -/
theorem ubgNachtraeglich_ohne_grund_nicht :
    sonstAufgenommen Geltung.neu false .nein = .geprueft .nichtNachParagraf11 ∧
    sonstAufgenommen Geltung.neu false .ja = .geprueft .paragraf10 ∧
    sonstAufgenommen Geltung.neu false .offen = .geprueft .offen ∧
    sonstAufgenommen Geltung.neu true .ja = .geprueft .nichtNachParagraf11 ∧
    aufVerlangenUntergebracht Geltung.neu true 1000 1001 false .nein = .geprueft .nichtNachParagraf11 ∧
    aufVerlangenUntergebracht Geltung.neu true 1000 1001 false .offen = .geprueft .offen ∧
    aufVerlangenUntergebracht Geltung.neu false 1000 1001 false .offen = .geprueft .nichtNachParagraf11 := by
  decide

end AustrianLawLean.UbG.NachtraeglicheAufnahme
