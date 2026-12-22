import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Mietzins

/-!
# Mietzins nach der Übertragung ins Eigentum (§ 15h WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 15h (`NOR40244830`).

Zitate:
* **§ 15h WGG:**
  * § 15h Satz 1: „Bei unter Zuhilfenahme öffentlicher Mittel errichteten oder finanzierten Wohnungen, die gemäß den §§ 15 und 15a sofort in das Eigentum (Miteigentum, Wohnungseigentum) übertragen werden oder die nachträglich gemäß §§ 15b ff in das Eigentum (Miteigentum, Wohnungseigentum) der bisherigen Mieter übertragen werden, gilt für einen Zeitraum von fünfzehn Jahren ab Abschluss des ersten Kaufvertrages der Vollanwendungsbereich des Mietrechtsgesetzes.“
  * § 15h Satz 2: „Bei einem unbefristeten Hauptmietvertrag ist die Mietzinsvereinbarung insoweit unwirksam, als der Hauptmietzins den für das jeweilige Bundesland und die jeweilige Zinsperiode geltenden Richtwert aufgrund des RichtWG, BGBl Nr. 800/1993 überschreitet.“
  * § 15h Satz 3: „Der höchstzulässige Hauptmietzins verringert sich im Fall eines befristeten Hauptmietvertrages (§ 29 Abs. 1 Z 3 MRG) um 25 vH.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §15h“ (1 Treffer). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0134804** (`ECLI:AT:OGH0002:2024:RS0134804`, 5Ob46/24m; 2024-05-27): »Eine Berücksichtigung der in § 15h WGG angeordneten befristeten Mietzinsbegrenzung in Form eines Abschlags bei der Wertermittlung ist nach den klaren Anordnungen des WGG nicht zu rechtfertigen.« (`MietzinsNachEigentumsuebertragung.wertabschlagZulaessig`; stützt auch die Lesart, dass die Begrenzung befristet ist.)

## Spannungen

**Wortlautfragen:**
* Satz 2 nennt den unbefristeten Vertrag, Satz 3 spricht vom höchstzulässigen Mietzins des befristeten; die Unwirksamkeit des Mehrbetrags auch beim befristeten ist Lesart.
* Satz 2 und 3 nennen keinen Zeitraum; das Modell bindet sie an den fünfzehnjährigen Zeitraum des Satz 1 (so auch die Bezeichnung als befristete Begrenzung in RS0134804).

## Befunde

* **Deckel (`wirksamer_teil_nie_ueber_hoechstzins`):** Der wirksame Teil übersteigt den Höchstzins nie.
* **Befristungsabschlag:** dieselbe Verminderung um 25 vH wie in § 16 Abs 7 MRG (`MRG.Mietzins.befristungsabschlag`).

**Annahmen:** Richtwert und Nutzfläche sind Eingaben (Cent je Quadratmeter, Hundertstel Quadratmeter); Zuschläge und Abschläge nennt § 15h nicht. Der Zeitraum ist Zeitablauf, am letzten Tag läuft er noch.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 30 Mutanten, 24 gültig, 23 getötet, 1 überlebt, 6 ungültig. Überlebt: die vertauschten Faktoren im Monatsbetrag (Produkt, gleichwertig).

## Nicht modelliert

* Die Kundmachung des Richtwerts nach dem RichtWG und die Folgen des Vollanwendungsbereichs im Einzelnen (siehe MRG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15h WGG, OGH RS0134804 | `richtwert_und_befristung`, `wirksamer_teil_nie_ueber_hoechstzins`, `erfasst_und_zeitraum`

namespace AustrianLawLean.WGG.MietzinsNachEigentumsuebertragung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.MRG.Anwendungsbereich (Bereich)
open AustrianLawLean.MRG.Mietzins (befristungsabschlag monatsbetrag)

/-! ## § 15h: Anwendungsbereich nach der Eigentumsübertragung -/

/-- Wie die Wohnung in das Eigentum gelangt ist. -/
inductive Erwerbsweg where
  /-- Gemäß §§ 15 und 15a sofort. -/
  | sofort15oder15a
  /-- Nachträglich gemäß §§ 15b ff an die bisherigen Mieter. -/
  | nachtraeglichBisherigeMieter
  | nachtraeglichAndere
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Merkmale der Wohnung. -/
structure Lage where
  oeffentlicheMittel : Bool
  weg : Erwerbsweg
  ersterKaufvertrag : Datum
  deriving Repr

/-- § 15h Satz 1: Erfasst sind unter Zuhilfenahme öffentlicher Mittel errichtete oder finanzierte Wohnungen, sofort oder nachträglich an die
    bisherigen Mieter übertragen.

    @key p15h/t1/satz1 -/
def erfasst (l : Lage) : Bool :=
  l.oeffentlicheMittel && (l.weg == .sofort15oder15a || l.weg == .nachtraeglichBisherigeMieter)

/-- Der fünfzehnjährige Zeitraum ab Abschluss des ersten Kaufvertrages: Zeitablauf, am letzten Tag läuft er noch. -/
def imZeitraum (l : Lage) (tag : Datum) : Bool :=
  Datum.le l.ersterKaufvertrag tag && Datum.le tag (Datum.plusJahre l.ersterKaufvertrag 15)

/-- § 15h Satz 1: Für die erfasste Wohnung gilt im Zeitraum der Vollanwendungsbereich des MRG (`MRG.Anwendungsbereich.Bereich.voll`);
    außerhalb sagt der Satz nichts (none).

    @key p15h/t1/satz1 -/
def anwendungsbereich (l : Lage) (tag : Datum) : Option Bereich :=
  if erfasst l && imZeitraum l tag then some .voll else none

/-! ## § 15h Satz 2 und 3: Richtwert und Befristungsabschlag -/

/-- Der Hauptmietvertrag: Befristung nach § 29 Abs 1 Z 3 MRG, vereinbarter Hauptmietzins in Cent im Monat, der für Bundesland und
    Zinsperiode geltende Richtwert in Cent je Quadratmeter und die Nutzfläche in Hundertstel Quadratmetern. -/
structure Miete where
  befristet : Bool
  hauptmietzinsCent : Nat
  richtwertCentJeM2 : Nat
  nutzflaecheHundertstel : Nat
  deriving Repr

/-- § 15h Satz 2 und 3: der höchstzulässige Hauptmietzins: der Richtwert (abgerundet auf ganze Cent), bei Befristung um 25 vH vermindert
    (`MRG.Mietzins.befristungsabschlag`).

    @key p15h/t1/satz3 -/
def hoechstzins (m : Miete) : Nat :=
  let voll := monatsbetrag m.richtwertCentJeM2 m.nutzflaecheHundertstel
  if m.befristet then befristungsabschlag voll else voll

/-- § 15h Satz 2: Der unwirksame Teil des Hauptmietzinses in Cent („insoweit“); nur für erfasste Wohnungen im Zeitraum, sonst none. Für
    den befristeten Vertrag ist der Teil über dem verminderten Höchstzins gerechnet (Lesart: „höchstzulässig“ begrenzt auch hier).

    @key p15h/t1/satz2 -/
def unwirksamerTeil (l : Lage) (tag : Datum) (m : Miete) : Option Nat :=
  if erfasst l && imZeitraum l tag then some (m.hauptmietzinsCent - hoechstzins m) else none

/-- Abschlagsgründe bei der Wertermittlung, soweit der Rechtssatz sie nennt. -/
inductive Abschlagsgrund where
  | mietzinsbegrenzung15h
  | sonstiger
  deriving DecidableEq, Repr

/-- RS0134804: Ein Abschlag wegen der befristeten Mietzinsbegrenzung des § 15h ist bei der Wertermittlung nicht gerechtfertigt; über andere
    Gründe sagt der Rechtssatz nichts. -/
def wertabschlagZulaessig : Abschlagsgrund → Wertung
  | .mietzinsbegrenzung15h => .nein
  | .sonstiger => .offen

/-! ## Sätze -/

/-- Eine geförderte, sofort übertragene Wohnung, erster Kaufvertrag am 1. Juni 2026. -/
def musterLage : Lage := { oeffentlicheMittel := true, weg := .sofort15oder15a, ersterKaufvertrag := ⟨2026, 6, 1⟩ }

/-- Fläche 60 m², Richtwert 7,00 Euro je m², Mietzins 500 Euro. -/
def musterMiete : Miete := { befristet := false, hauptmietzinsCent := 50000, richtwertCentJeM2 := 700, nutzflaecheHundertstel := 6000 }

/-- Unbefristet: 80 Euro unwirksam; befristet: Höchstzins 315 Euro, 185 Euro unwirksam. -/
theorem richtwert_und_befristung :
    hoechstzins musterMiete = 42000 ∧ hoechstzins { musterMiete with befristet := true } = 31500 ∧
    unwirksamerTeil musterLage ⟨2030, 1, 1⟩ musterMiete = some 8000 ∧
    unwirksamerTeil musterLage ⟨2030, 1, 1⟩ { musterMiete with befristet := true } = some 18500 ∧
    unwirksamerTeil musterLage ⟨2030, 1, 1⟩ { musterMiete with hauptmietzinsCent := 42000 } = some 0 ∧
    unwirksamerTeil musterLage ⟨2030, 1, 1⟩ { musterMiete with hauptmietzinsCent := 42001 } = some 1 := by decide +kernel

/-- Der wirksame Teil übersteigt nie den Höchstzins. -/
theorem wirksamer_teil_nie_ueber_hoechstzins (l : Lage) (tag : Datum) (m : Miete) (u : Nat)
    (h : unwirksamerTeil l tag m = some u) : m.hauptmietzinsCent - u ≤ hoechstzins m := by
  unfold unwirksamerTeil at h
  split at h
  · simp only [Option.some.injEq] at h; omega
  · exact absurd h (by simp)

/-- Erfasst sind nur öffentlich geförderte Wohnungen auf den zwei Wegen; die Grenztage der fünfzehn Jahre. -/
theorem erfasst_und_zeitraum :
    anwendungsbereich musterLage ⟨2026, 6, 1⟩ = some .voll ∧ anwendungsbereich musterLage ⟨2026, 5, 31⟩ = none ∧
    anwendungsbereich musterLage ⟨2041, 6, 1⟩ = some .voll ∧ anwendungsbereich musterLage ⟨2041, 6, 2⟩ = none ∧
    anwendungsbereich { musterLage with weg := .nachtraeglichBisherigeMieter } ⟨2030, 1, 1⟩ = some .voll ∧
    anwendungsbereich { musterLage with weg := .nachtraeglichAndere } ⟨2030, 1, 1⟩ = none ∧
    anwendungsbereich { musterLage with weg := .sonstiger } ⟨2030, 1, 1⟩ = none ∧
    anwendungsbereich { musterLage with oeffentlicheMittel := false } ⟨2030, 1, 1⟩ = none ∧
    unwirksamerTeil musterLage ⟨2041, 6, 2⟩ musterMiete = none ∧
    unwirksamerTeil { musterLage with oeffentlicheMittel := false } ⟨2030, 1, 1⟩ musterMiete = none ∧
    wertabschlagZulaessig .mietzinsbegrenzung15h = .nein ∧ wertabschlagZulaessig .sonstiger = .offen := by decide +kernel

end AustrianLawLean.WGG.MietzinsNachEigentumsuebertragung
