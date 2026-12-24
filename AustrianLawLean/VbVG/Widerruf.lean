import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Widerruf

/-!
# Widerruf der bedingten Nachsicht (§ 9 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 9
(`NOR40071340`).

Zitate:
* **§ 9 VbVG:**
  * § 9 Abs 1 Satz 1 VbVG: „Wird der Verband wegen der Verantwortlichkeit für eine während der Probezeit begangene Tat verurteilt, so hat das Gericht die bedingte Nachsicht der Buße zu widerrufen und die Buße oder den Teil der Buße vollziehen zu lassen, wenn dies in Anbetracht der neuerlichen Verurteilung zusätzlich zu dieser geboten erscheint, um die Begehung weiterer Taten, für die der Verband verantwortlich ist (§ 3), zu verhindern.“
  * § 9 Abs 1 Satz 2 VbVG: „Eine Tat, die in der Zeit zwischen der Entscheidung erster Instanz und der Rechtskraft der Entscheidung über die Gewährung der bedingten Nachsicht begangen worden ist, steht einer in der Probezeit begangenen Tat gleich.“
  * § 9 Abs 2 VbVG: „Befolgt der Verband eine Weisung trotz förmlicher Mahnung nicht, so hat das Gericht die bedingte Nachsicht zu widerrufen und die Buße oder den Teil der Buße vollziehen zu lassen, wenn dies nach den Umständen geboten erscheint, um die Begehung weiterer Taten, für die der Verband verantwortlich ist (§ 3), zu verhindern.“
  * § 9 Abs 3 VbVG: „Wird in den Fällen der Abs. 1 und 2 die bedingte Nachsicht nicht widerrufen, so kann das Gericht die Probezeit bis auf höchstens fünf Jahre verlängern und neue Weisungen erteilen.“
  * § 9 Abs 4 Satz 1 VbVG: „Wird der Verband in Anwendung von § 31 StGB nachträglich zu einer Zusatzgeldbuße verurteilt, so kann das Gericht die bedingte Nachsicht der Buße zur Gänze oder zum Teil widerrufen und die Buße oder den Teil der Buße vollziehen lassen, soweit die Geldbußen bei gemeinsamer Aburteilung nicht bedingt nachgesehen worden wären.“
  * § 9 Abs 4 Satz 2 VbVG: „Wird die bedingte Nachsicht nicht widerrufen, so dauert jede der zusammentreffenden Probezeiten bis zum Ablauf der Probezeit, die zuletzt endet, jedoch nicht länger als fünf Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Rechtssätze zu § 9 VbVG: 0 Treffer.

## Befunde

* **Befund:** Eine neue Verurteilung in der Probezeit führt nicht automatisch zum Widerruf; er muss zusätzlich geboten erscheinen
  (`vbvgWiderruf_faelle`).
* **Befund:** Anders als beim Menschen kann das Gericht bei einer Zusatzgeldbuße auch nur einen Teil der Nachsicht widerrufen
  (`vbvgZusatz_faelle`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Ab wann zählen die fünf Jahre (Abs 4 Satz 2)?** Der Satz nennt „höchstens fünf Jahre“, aber nicht den Beginn.
  `vbvgProbezeitZusammentreffend` übernimmt die Lesart von `StGB.Widerruf.endeZusammentreffend`: ab Beginn der jeweiligen
  Probezeit, und nie kürzer als ihr eigenes Ende. Eine andere Lesart (ab Beginn der ersten) ist möglich.
* **Abs 2 ohne „mutwillig“.** Anders als § 53 Abs 2 StGB verlangt § 9 Abs 2 nicht, dass die Weisung mutwillig nicht befolgt wird.
  Das Modell überträgt nichts aus dem StGB.

**Annahmen:** Die Einordnung der Tatzeit (Probezeit, zwischen Entscheidung erster Instanz und Rechtskraft, sonst) ist eine Eingabe;
ob der Tag der Entscheidung erster Instanz selbst dazwischen liegt, lässt der Wortlaut offen.

## Nicht modelliert

Verfahren und Zuständigkeit des Widerrufs (§ 25, `VbVG.Hauptverfahren`); die Probezeit selbst und ihr Ablauf (§ 6); der Widerruf nach
der Diversion.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 VbVG (Widerruf und Verlängerung der Probezeit) | `vbvgWiderruf_faelle`

namespace AustrianLawLean.VbVG.Widerruf

open Grundlagen Grundlagen.Wertung

/-- Zeitpunkt der neuen Tat im Verhältnis zur Probezeit. -/
inductive Tatzeit where
  | inProbezeit
  /-- zwischen der Entscheidung erster Instanz und der Rechtskraft der Gewährung (Abs 1 Satz 2) -/
  | zwischenErsterInstanzUndRechtskraft
  | ausserhalb
  deriving DecidableEq, Repr

/-- Abs 1 Satz 2: Steht die Tat einer Probezeittat gleich? @key 20004425/p9/abs1/satz2 -/
def vbvgProbezeittat : Tatzeit → Bool
  | .inProbezeit | .zwischenErsterInstanzUndRechtskraft => true
  | .ausserhalb => false

/-- Der Anlass des Widerrufs nach Abs 1 oder 2. -/
inductive Anlass where
  /-- Abs 1: der Verband wird wegen Verantwortlichkeit für eine Tat verurteilt. -/
  | neueVerurteilung (verurteilt : Bool) (tatzeit : Tatzeit)
  /-- Abs 2: Weisung trotz förmlicher Mahnung nicht befolgt. -/
  | weisung (nichtBefolgt foermlichGemahnt : Bool)
  deriving DecidableEq, Repr

/-- Liegt der Tatbestand des Abs 1 oder 2 vor (ohne die Wertung, ob der Vollzug geboten ist)? -/
def vbvgWiderrufFall : Anlass → Bool
  | .neueVerurteilung verurteilt tatzeit => verurteilt && vbvgProbezeittat tatzeit
  | .weisung nichtBefolgt gemahnt => nichtBefolgt && gemahnt

/-- Abs 1 und 2: Hat das Gericht die bedingte Nachsicht zu widerrufen? `geboten`: der Vollzug erscheint geboten, um weitere Taten
    zu verhindern (Wertung; bei Abs 1 zusätzlich zur neuen Verurteilung). Fehlt der Tatbestand, wird nach Abs 1 und 2 nicht widerrufen.
    @key 20004425/p9/abs1/satz1, 20004425/p9/abs2 -/
def vbvgWiderruf (anlass : Anlass) (geboten : Wertung) : Wertung :=
  if vbvgWiderrufFall anlass then geboten else .nein

/-- Abs 3: Darf das Gericht die Probezeit auf `neuMonate` verlängern, weil es in einem Fall der Abs 1 oder 2 nicht widerruft?
    Höchstens fünf Jahre (60 Monate), länger als bisher.
    @key 20004425/p9/abs3 -/
def vbvgProbezeitVerlaengerung (anlass : Anlass) (widerrufen : Bool) (altMonate neuMonate : Nat) : Bool :=
  vbvgWiderrufFall anlass && !widerrufen && decide (altMonate < neuMonate) && decide (neuMonate ≤ 60)

/-- Abs 3: Dürfen neue Weisungen erteilt werden? Ebenso nur in einem Fall der Abs 1 oder 2 ohne Widerruf.
    @key 20004425/p9/abs3 -/
def vbvgNeueWeisungen (anlass : Anlass) (widerrufen : Bool) : Bool := vbvgWiderrufFall anlass && !widerrufen

/-- Abs 4 Satz 1: Bis zu wie vielen Tagessätzen darf das Gericht nach nachträglicher Verurteilung zu einer Zusatzgeldbuße (§ 31 StGB)
    widerrufen? `nachgesehen`: bedingt nachgesehene Tagessätze; `beiGemeinsamerNichtNachgesehen`: wie viele von den nachgesehenen
    Tagessätzen bei gemeinsamer Aburteilung nicht bedingt nachgesehen worden wären (Wertung des Gerichts, hypothetisch; der schon
    unbedingte Teil zählt nicht mit). `0`: kein Widerruf nach Abs 4.
    @key 20004425/p9/abs4/satz1 -/
def vbvgWiderrufZusatz (zusatzverurteilt : Bool) (nachgesehen beiGemeinsamerNichtNachgesehen : Nat) : Nat :=
  if zusatzverurteilt then min nachgesehen beiGemeinsamerNichtNachgesehen else 0

/-- Abs 4 Satz 2: Ende einer der zusammentreffenden Probezeiten, wenn nicht widerrufen wird: bis zum Ende der zuletzt endenden,
    jedoch nicht länger als fünf Jahre (Beginn: Lesart, siehe Spannungen). `none`: die Nachsicht wird widerrufen, der Satz greift nicht.
    @key 20004425/p9/abs4/satz2 -/
def vbvgProbezeitZusammentreffend (widerrufen : Bool) (beginn eigenesEnde zuletztEndend : Datum) : Option Datum :=
  if widerrufen then none else some (StGB.Widerruf.endeZusammentreffend beginn eigenesEnde zuletztEndend)

/-- **Satz (Abs 1, 2):** Ohne Tatbestand nie, mit Tatbestand entscheidet das Gebotensein, offen bleibt offen. -/
theorem vbvgWiderruf_faelle :
    vbvgWiderruf (.neueVerurteilung true .inProbezeit) .ja = .ja ∧
    vbvgWiderruf (.neueVerurteilung true .zwischenErsterInstanzUndRechtskraft) .ja = .ja ∧
    vbvgWiderruf (.neueVerurteilung true .ausserhalb) .ja = .nein ∧
    vbvgWiderruf (.neueVerurteilung false .inProbezeit) .ja = .nein ∧
    vbvgWiderruf (.weisung true true) .offen = .offen ∧ vbvgWiderruf (.weisung true false) .ja = .nein := by
  decide

/-- **Satz (Abs 3):** Die Verlängerung geht bis 60 Monate, nicht 61, und nie nach einem Widerruf. -/
theorem vbvgVerlaengerung_grenze :
    vbvgProbezeitVerlaengerung (.weisung true true) false 36 60 = true ∧
    vbvgProbezeitVerlaengerung (.weisung true true) false 36 61 = false ∧
    vbvgProbezeitVerlaengerung (.weisung true true) false 36 36 = false ∧
    vbvgProbezeitVerlaengerung (.weisung true true) true 36 48 = false ∧
    vbvgProbezeitVerlaengerung (.weisung false true) false 36 48 = false ∧
    vbvgNeueWeisungen (.neueVerurteilung true .inProbezeit) false = true ∧
    vbvgNeueWeisungen (.neueVerurteilung true .inProbezeit) true = false := by
  decide

/-- **Satz (Abs 4):** Widerrufen wird höchstens das Nachgesehene und höchstens, soweit bei gemeinsamer Aburteilung nicht nachgesehen
    worden wäre; die verlängerte Probezeit endet spätestens nach fünf Jahren. -/
theorem vbvgZusatz_faelle :
    vbvgWiderrufZusatz true 40 25 = 25 ∧ vbvgWiderrufZusatz true 40 50 = 40 ∧ vbvgWiderrufZusatz false 40 50 = 0 ∧
    vbvgProbezeitZusammentreffend false ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = some ⟨2029, 3, 1⟩ ∧
    vbvgProbezeitZusammentreffend true ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = none := by
  decide

end AustrianLawLean.VbVG.Widerruf
