import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag

/-!
# Mietzins nach der Übertragung ins Eigentum (§ 15h WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 15h (`NOR40244830`) sowie die Vorfassung des § 15h (`NOR40216898`).

Zitate:
* **§ 15h WGG:**
  * § 15h Satz 1: „Bei unter Zuhilfenahme öffentlicher Mittel errichteten oder finanzierten Wohnungen, die gemäß den §§ 15 und 15a sofort in das Eigentum (Miteigentum, Wohnungseigentum) übertragen werden oder die nachträglich gemäß §§ 15b ff in das Eigentum (Miteigentum, Wohnungseigentum) der bisherigen Mieter übertragen werden, gilt für einen Zeitraum von fünfzehn Jahren ab Abschluss des ersten Kaufvertrages der Vollanwendungsbereich des Mietrechtsgesetzes.“
  * § 15h Satz 2: „Bei einem unbefristeten Hauptmietvertrag ist die Mietzinsvereinbarung insoweit unwirksam, als der Hauptmietzins den für das jeweilige Bundesland und die jeweilige Zinsperiode geltenden Richtwert aufgrund des RichtWG, BGBl Nr. 800/1993 überschreitet.“
  * § 15h Satz 3: „Der höchstzulässige Hauptmietzins verringert sich im Fall eines befristeten Hauptmietvertrages (§ 29 Abs. 1 Z 3 MRG) um 25 vH.“

## Übergangsrecht (§ 39, `NOR40268886`)

§ 15h gilt laut den Metadaten der RIS-Dokumente ab 1. August 2019 (idF BGBl. I Nr. 85/2019, `NOR40216898`, nur nachträglich an die bisherigen Mieter übertragene, „errichtete“ Wohnungen) und ab 1. Juli 2022 idF BGBl. I Nr. 88/2022 (auch die sofort nach §§ 15 und 15a übertragenen und die „finanzierten“). Für den 31. Juli 2019 führt das RIS keine Fassung (abgefragt am 22. Dezember 2026).

* **§ 39 Abs 36 Satz 5 WGG:** „§ 15h, idF BGBl. I Nr. 85/2019, ist anzuwenden, wenn nach dessen Inkrafttreten ein Antrag auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15e gestellt oder ein Angebot der Bauvereinigung gemäß § 15c lit. b an die Mieter oder sonstigen Nutzungsberechtigten gelegt worden ist.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §15h“ (1 Treffer). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0134804** (`ECLI:AT:OGH0002:2024:RS0134804`, 5Ob46/24m; 2024-05-27): »Eine Berücksichtigung der in § 15h WGG angeordneten befristeten Mietzinsbegrenzung in Form eines Abschlags bei der Wertermittlung ist nach den klaren Anordnungen des WGG nicht zu rechtfertigen.« (`MietzinsNachEigentumsuebertragung.wertabschlagZulaessig`; stützt auch die Lesart, dass die Begrenzung befristet ist.)

## Spannungen

**Wortlautfragen:**
* Satz 2 nennt den unbefristeten Vertrag, Satz 3 spricht vom höchstzulässigen Mietzins des befristeten; die Unwirksamkeit des Mehrbetrags auch beim befristeten ist Lesart.
* Abs 36 Satz 5 knüpft an den Antrag oder das Angebot an und passt nicht auf die sofort übertragenen Wohnungen, die erst die Fassung BGBl. I Nr. 88/2022 erfasst; eine Übergangsregel dazu enthält § 39 nicht. Das Modell stellt die Anwendung für sofort übertragene erst ab einem ersten Kaufvertrag vom 1. Juli 2022 fest, für ältere gibt es nichts an. Ebenso für nur „finanzierte“, nicht errichtete Wohnungen mit Antrag vor dem 1. Juli 2022.
* Satz 2 und 3 nennen keinen Zeitraum; das Modell bindet sie an den fünfzehnjährigen Zeitraum des Satz 1 (so auch die Bezeichnung als befristete Begrenzung in RS0134804).

## Befunde

* **Deckel (`wirksamer_teil_nie_ueber_hoechstzins`):** Der wirksame Teil übersteigt den Höchstzins nie.
* **Befristungsabschlag:** dieselbe Verminderung um 25 vH wie in § 16 Abs 7 MRG (`MRG.Mietzins.befristungsabschlag`).

**Annahmen:** Richtwert und Nutzfläche sind Eingaben (Cent je Quadratmeter, Hundertstel Quadratmeter); Zuschläge und Abschläge nennt § 15h nicht. Der Zeitraum ist Zeitablauf, am letzten Tag läuft er noch.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 43 Mutanten, 37 gültig, 36 getötet, 1 überlebt, 6 ungültig. Überlebt: die vertauschten Faktoren im Monatsbetrag (Produkt, gleichwertig).

## Nicht modelliert

* Die Kundmachung des Richtwerts nach dem RichtWG und die Folgen des Vollanwendungsbereichs im Einzelnen (siehe MRG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15h WGG, OGH RS0134804 | `richtwert_und_befristung`, `wirksamer_teil_nie_ueber_hoechstzins`, `erfasst_und_zeitraum`, `uebergang_grenzen`

namespace AustrianLawLean.WGG.MietzinsNachEigentumsuebertragung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.MRG.Anwendungsbereich (Bereich)
open AustrianLawLean.MRG.Mietzins (befristungsabschlag monatsbetrag)
open AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag (inkrafttreten85von2019 inkrafttreten88von2022)

/-! ## § 15h: Anwendungsbereich nach der Eigentumsübertragung -/

/-- Wie die Wohnung in das Eigentum gelangt ist. -/
inductive Erwerbsweg where
  /-- Gemäß §§ 15 und 15a sofort. -/
  | sofort15oder15a
  /-- Nachträglich gemäß §§ 15b ff an die bisherigen Mieter; Tag des Antrags nach § 15e oder des Angebots nach § 15c lit b. -/
  | nachtraeglichBisherigeMieter (antragOderAngebot : Datum)
  | nachtraeglichAndere
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Merkmale der Wohnung. -/
structure Lage where
  oeffentlicheMittel : Bool
  weg : Erwerbsweg
  ersterKaufvertrag : Datum
  /-- Mit öffentlichen Mitteln nur finanziert, nicht errichtet (erst BGBl. I Nr. 88/2022). -/
  nurOeffentlichFinanziert : Bool
  deriving Repr

/-- § 15h Satz 1: Erfasst sind unter Zuhilfenahme öffentlicher Mittel errichtete oder finanzierte Wohnungen, sofort oder nachträglich an die
    bisherigen Mieter übertragen.

    @key p15h/t1/satz1 -/
def erfasst (l : Lage) : Bool :=
  l.oeffentlicheMittel && match l.weg with
    | .sofort15oder15a | .nachtraeglichBisherigeMieter _ => true
    | .nachtraeglichAndere | .sonstiger => false

/-- § 39 Abs 36 Satz 5 mit den Inkrafttretensdaten: Steht fest, dass § 15h zeitlich anzuwenden ist? Nachträglich: Antrag oder Angebot ab
    1. August 2019 (bei nur finanzierten Wohnungen ab 1. Juli 2022); sofort übertragen: erster Kaufvertrag ab 1. Juli 2022. false heißt:
    dieses Modul gibt nichts an.

    @key p15h/t1/satz1 p39/abs36/satz5 -/
def zeitlichFestgestellt (l : Lage) : Bool :=
  match l.weg with
  | .sofort15oder15a => Datum.le inkrafttreten88von2022 l.ersterKaufvertrag
  | .nachtraeglichBisherigeMieter antrag =>
    Datum.le inkrafttreten85von2019 antrag && (!l.nurOeffentlichFinanziert || Datum.le inkrafttreten88von2022 antrag)
  | .nachtraeglichAndere | .sonstiger => false

/-- Der fünfzehnjährige Zeitraum ab Abschluss des ersten Kaufvertrages: Zeitablauf, am letzten Tag läuft er noch. -/
def imZeitraum (l : Lage) (tag : Datum) : Bool :=
  Datum.le l.ersterKaufvertrag tag && Datum.le tag (Datum.plusJahre l.ersterKaufvertrag 15)

/-- § 15h Satz 1: Für die erfasste Wohnung gilt im Zeitraum der Vollanwendungsbereich des MRG (`MRG.Anwendungsbereich.Bereich.voll`);
    außerhalb sagt der Satz nichts (none).

    @key p15h/t1/satz1 -/
def anwendungsbereich (l : Lage) (tag : Datum) : Option Bereich :=
  if erfasst l && zeitlichFestgestellt l && imZeitraum l tag then some .voll else none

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

/-- § 15h Satz 2: Der unwirksame Teil des Hauptmietzinses in Cent („insoweit“); nur für erfasste Wohnungen, für die die Anwendung feststeht, im Zeitraum, sonst none. Für
    den befristeten Vertrag ist der Teil über dem verminderten Höchstzins gerechnet (Lesart: „höchstzulässig“ begrenzt auch hier).

    @key p15h/t1/satz2 -/
def unwirksamerTeil (l : Lage) (tag : Datum) (m : Miete) : Option Nat :=
  if erfasst l && zeitlichFestgestellt l && imZeitraum l tag then some (m.hauptmietzinsCent - hoechstzins m) else none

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
def musterLage : Lage :=
  { oeffentlicheMittel := true, weg := .sofort15oder15a, ersterKaufvertrag := ⟨2026, 6, 1⟩, nurOeffentlichFinanziert := false }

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

/-- Grenztage des Übergangs: Antrag am 1. August 2019 erfasst, am Vortag nicht; sofort übertragen erst ab 1. Juli 2022; nur finanzierte
    erst bei Antrag ab 1. Juli 2022. -/
theorem uebergang_grenzen :
    zeitlichFestgestellt { musterLage with weg := .nachtraeglichBisherigeMieter ⟨2019, 7, 31⟩, ersterKaufvertrag := ⟨2020, 1, 1⟩ } = false ∧
    zeitlichFestgestellt { musterLage with weg := .nachtraeglichBisherigeMieter ⟨2019, 8, 1⟩, ersterKaufvertrag := ⟨2020, 1, 1⟩ } = true ∧
    zeitlichFestgestellt { musterLage with ersterKaufvertrag := ⟨2022, 6, 30⟩ } = false ∧
    zeitlichFestgestellt { musterLage with ersterKaufvertrag := ⟨2022, 7, 1⟩ } = true ∧
    zeitlichFestgestellt { musterLage with weg := .nachtraeglichBisherigeMieter ⟨2022, 6, 30⟩, nurOeffentlichFinanziert := true } = false ∧
    zeitlichFestgestellt { musterLage with weg := .nachtraeglichBisherigeMieter ⟨2022, 7, 1⟩, nurOeffentlichFinanziert := true } = true ∧
    zeitlichFestgestellt { musterLage with weg := .nachtraeglichAndere } = false ∧
    anwendungsbereich { musterLage with ersterKaufvertrag := ⟨2022, 6, 30⟩ } ⟨2030, 1, 1⟩ = none ∧
    unwirksamerTeil { musterLage with weg := .nachtraeglichBisherigeMieter ⟨2019, 7, 31⟩ } ⟨2030, 1, 1⟩ musterMiete = none := by
  decide +kernel

/-- Erfasst sind nur öffentlich geförderte Wohnungen auf den zwei Wegen; die Grenztage der fünfzehn Jahre. -/
theorem erfasst_und_zeitraum :
    anwendungsbereich musterLage ⟨2026, 6, 1⟩ = some .voll ∧ anwendungsbereich musterLage ⟨2026, 5, 31⟩ = none ∧
    anwendungsbereich musterLage ⟨2041, 6, 1⟩ = some .voll ∧ anwendungsbereich musterLage ⟨2041, 6, 2⟩ = none ∧
    anwendungsbereich { musterLage with weg := .nachtraeglichBisherigeMieter ⟨2025, 1, 1⟩ } ⟨2030, 1, 1⟩ = some .voll ∧
    anwendungsbereich { musterLage with weg := .nachtraeglichAndere } ⟨2030, 1, 1⟩ = none ∧
    anwendungsbereich { musterLage with weg := .sonstiger } ⟨2030, 1, 1⟩ = none ∧
    erfasst { musterLage with weg := .nachtraeglichAndere } = false ∧ erfasst { musterLage with weg := .sonstiger } = false ∧
    anwendungsbereich { musterLage with oeffentlicheMittel := false } ⟨2030, 1, 1⟩ = none ∧
    unwirksamerTeil musterLage ⟨2041, 6, 2⟩ musterMiete = none ∧
    unwirksamerTeil { musterLage with oeffentlicheMittel := false } ⟨2030, 1, 1⟩ musterMiete = none ∧
    wertabschlagZulaessig .mietzinsbegrenzung15h = .nein ∧ wertabschlagZulaessig .sonstiger = .offen := by decide +kernel

end AustrianLawLean.WGG.MietzinsNachEigentumsuebertragung
