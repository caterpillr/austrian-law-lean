import AustrianLawLean.GSVG.BeginnEnde
import AustrianLawLean.GSVG.Beitrag
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Krankenversicherung der freien Berufe trotz oder nach der Ausnahme nach § 5 (§§ 14a bis 14h)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 14a (`NOR40210877`), § 14b
(`NOR40210878`), § 14c (`NOR40178447`), § 14d (`NOR40178448`), § 14e (`NOR40146856`), § 14f (`NOR40218732`), § 14g
(`NOR12117776`), § 14h (`NOR40146869`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 14b Abs 1 GSVG:** „unterliegen dann auf Grund ihrer freiberuflichen Erwerbstätigkeit in der Krankenversicherung der
  Pflichtversicherung, wenn sie“ eine andere krankenversicherungspflichtige Tätigkeit ausüben oder bestimmte Leistungen
  beziehen „und kein Leistungsanspruch gegenüber einer Krankenvorsorgeeinrichtung ihrer gesetzlichen beruflichen Vertretung
  besteht.“
* **§ 14f Abs 1 GSVG:** „als Beitrag 7,65% der Beitragsgrundlage“.
* **§ 14e Z 2 GSVG:** „jedoch höchstens in der Höhe von 80% der höchstmöglichen gesetzlichen Pensionsbemessungsgrundlage“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "GSVG §14b" --gericht Vwgh` (20 Treffer, alle im Text).
* VwGH 3. 9. 2026, Ra 2025/08/0025 (ECLI:AT:VWGH:2026:RA2025080025.L07): Mit einer anderen krankenversicherungspflichtigen
  Erwerbstätigkeit trete die Pflichtversicherung nur ein, wenn kein Leistungsanspruch gegenüber der Krankenvorsorgeeinrichtung
  infolge eines Beitritts bestehe.
* VwGH 1. 2. 2024, Ra 2024/08/0008: Ob die Voraussetzungen der Gegenausnahme auf freiwilligen Entscheidungen beruhten, sei
  nach dem Wortlaut unerheblich (Abs 1 und 3).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Die beiden Sätze des § 14f Abs 1 lauten im RIS gleich (Befund zum Text).

## Befunde

* **Ein Leistungsanspruch gegenüber der Krankenvorsorgeeinrichtung der Kammer verhindert die Pflichtversicherung
  (`vorsorge_verhindert`).**
* **Beitrag wie bei den gewerblich Selbständigen (`beitragssatz_wie_27`):** 7,65 Prozent, davon 6,8 Prozent selbst und 0,85
  Prozent vom Bund.

## Annahmen

(1) Die höchstmögliche gesetzliche Pensionsbemessungsgrundlage ist Parameter (nicht gelesen). (2) Die Funktionen unterscheiden
die Personen nach § 14a Abs 3 bis 5 als Automatik (kein Antrag).

## Mutationstest

`tools/mutiere.py`: 51 Mutanten, alle gültig, 48 getötet. Drei Überlebende des ersten Laufs: die Verknüpfung in
`aufAntrag14a` (seither durch ein Beispiel gebunden) und zwei Vertauschungen der Argumente von `Beitrag.beitrag` in
`beitrag14f`, die gleichwertig sind (Produkt). Darum hat `beitragssatz_wie_27` keinen brechenden Mutanten; die Sätze
stammen aus `GSVG.Beitrag`. `selbstversicherung_ende` ebenso: `endeSelbst` hat keinen gültigen Mutanten.

## Nicht modelliert

* Die Berufssatzungen der Kammern (Krankenvorsorgeeinrichtungen), die besonderen Pensionsleistungen der §§ 20c bis 20e FSVG im
  Einzelnen (nur die Gleichsetzung des § 14h).

@nicht-modelliert p14f/abs2/s1: Bevorschussung des Bundesanteils durch den Bund, betrifft nur die Zahlung zwischen Bund und Träger

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a bis 14h GSVG, VwGH Ra 2025/08/0025, Ra 2024/08/0008 | `vorsorge_verhindert`, `beitragssatz_wie_27`, `selbstversicherung_ende`, `bgl_deckel`

namespace AustrianLawLean.GSVG.Selbstversicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.GSVG.BeginnEnde (monatsende spaeterer)

/-- Sachverhalt zu §§ 14a und 14b. -/
structure Freiberuf where
  /-- Auf Antrag der Kammer nach § 5 von der Krankenversicherung ausgenommen. -/
  ausgenommenKv : Bool
  /-- War es, ist es aber nicht mehr. -/
  warAusgenommenKv : Bool
  /-- Übt eine freiberufliche Erwerbstätigkeit aus. -/
  freiberuflich : Bool
  /-- Übt eine andere Erwerbstätigkeit aus, die die Krankenversicherung begründet. -/
  andereKvTaetigkeit : Bool
  /-- Bezieht eine die Krankenversicherung begründende Pensions- oder Ruhegenussleistung. -/
  kvPension : Bool
  /-- Bezieht Kinderbetreuungsgeld oder Weiterbildungsgeld (§ 26 AlVG). -/
  kvLeistungKbgOderWeiterbildung : Bool
  /-- Leistungsanspruch gegenüber der Krankenvorsorgeeinrichtung der Kammer. -/
  vorsorgeAnspruch : Bool
  /-- Bezieht eine nicht krankenversicherungspflichtige Pension (GSVG, FSVG, Notar) oder eine Versorgungsleistung der Kammer. -/
  pensionOderVersorgung : Bool
  deriving DecidableEq, Repr

/-- § 14a Abs 1: Selbstversicherung auf Antrag.
    @key p14a/abs1/satz1, p14a/abs1/z1, p14a/abs1/z2/satz1, p14a/abs1/z2/satz2 -/
def aufAntrag14a (f : Freiberuf) : Bool :=
  (f.ausgenommenKv && f.freiberuflich) || (f.warAusgenommenKv && f.pensionOderVersorgung)

/-- § 14a Abs 2: Selbstversicherung auf Antrag nach Ausnahme in der Pensionsversicherung mit früherer Versicherung nach § 2
    Abs 1 Z 4 und Versorgungsleistung der Kammer.
    @key p14a/abs2/satz1, p14a/abs2/satz2 -/
def aufAntrag14aAbs2 (ausgenommenPv warZ4 versorgungsleistungKammer : Bool) : Bool :=
  ausgenommenPv && warZ4 && versorgungsleistungKammer

/-- Wodurch die Versicherung nach § 14a Abs 3 bis 5 ohne Antrag eintritt. -/
inductive Automatik where
  /-- Abs 3: war nach § 14b Abs 1 Z 1 oder 3 pflichtversichert. -/
  | nach14b
  /-- Abs 4: war nach § 16 ASVG selbstversichert. -/
  | nach16Asvg
  /-- Abs 5: Pensionsfall mit aufgegebener Tätigkeit nach § 14b Abs 2. -/
  | pensionNach14bAbs2
  deriving DecidableEq, Repr

/-- § 14a Abs 3 bis 5: Wer ohne Beitritt zu einer Krankenvorsorgeeinrichtung der Kammer (`beigetreten`) eine dieser
    Voraussetzungen erfüllt (`merkmale`: Weitere Tätigkeit ausgeübt, Grundlage weggefallen, je nach Fall), ist
    selbstversichert.
    @key p14a/abs3, p14a/abs4, p14a/abs5 -/
def automatischSelbstversichert (_a : Automatik) (merkmale beigetreten : Bool) : Bool := merkmale && !beigetreten

/-- § 14b Abs 1: Pflichtversicherung trotz Ausnahme bei zweiter krankenversicherungspflichtiger Tätigkeit oder Leistung, ohne
    Anspruch gegenüber der Vorsorgeeinrichtung.
    @key p14b/abs1/satz1, p14b/abs1/z1, p14b/abs1/z2, p14b/abs1/z3, p14b/abs1/s1/satz1, p14b/abs1/s1/satz2 -/
def pflicht14bAbs1 (f : Freiberuf) : Bool :=
  f.ausgenommenKv && f.freiberuflich && (f.andereKvTaetigkeit || f.kvPension || f.kvLeistungKbgOderWeiterbildung) &&
    !f.vorsorgeAnspruch

/-- § 14b Abs 2: Pension aus der freiberuflichen Tätigkeit und eine krankenversicherungspflichtige Erwerbstätigkeit, ohne
    Vorsorgeeinrichtung.
    @key p14b/abs2/satz1, p14b/abs2/satz2 -/
def pflicht14bAbs2 (f : Freiberuf) : Bool :=
  f.warAusgenommenKv && f.pensionOderVersorgung && f.andereKvTaetigkeit && !f.vorsorgeAnspruch

/-- § 14b Abs 3: Versorgungsleistung der Kammer und zusätzlich eine die Pensionisten-Krankenversicherung begründende Pension,
    ohne Vorsorgeeinrichtung.
    @key p14b/abs3/satz1, p14b/abs3/satz2 -/
def pflicht14bAbs3 (warAusgenommen versorgungsleistung zusatzPension vorsorge : Bool) : Bool :=
  warAusgenommen && versorgungsleistung && zusatzPension && !vorsorge

/-- § 14c Abs 1: Beginn der Selbstversicherung nach § 14a: gewählter Zeitpunkt, in den Fällen der Abs 3 bis 5 im Anschluss an
    die frühere Versicherung.
    @key p14c/abs1/satz1, p14c/abs1/z1, p14c/abs1/z2, p14c/abs1/z3, p14c/abs1/z4 -/
def beginnSelbst (gewaehlt : Datum) (endeVorversicherung : Option Datum) : Datum :=
  match endeVorversicherung with
  | some e => e.folgetag
  | none => gewaehlt

/-- Wodurch die Selbstversicherung nach § 14c Abs 2 endet. -/
inductive Endgrund where
  /-- Z 1: Ende der Kammermitgliedschaft (§ 14a Abs 1 Z 1 und Abs 3, 4). -/
  | kammerEnde (tag : Datum)
  /-- Z 2: Wegfall der Pension oder Versorgungsleistung. -/
  | leistungWegfall (tag : Datum)
  /-- Z 3: Eintritt einer Pflichtversicherung nach § 14b. -/
  | eintritt14b (tag : Datum)
  deriving DecidableEq, Repr

/-- § 14c Abs 2: Ende der Selbstversicherung: Monatsende bei Z 1 und 2, mit Eintritt der Pflichtversicherung nach Z 3.
    @key p14c/abs2/satz1, p14c/abs2/z1, p14c/abs2/z2, p14c/abs2/z3 -/
def endeSelbst : Endgrund → Datum
  | .kammerEnde t => monatsende t
  | .leistungWegfall t => monatsende t
  | .eintritt14b t => t.vortag

/-- § 14d Abs 1: Beginn der Pflichtversicherung nach § 14b: Aufnahme der Tätigkeit, Anfall der Leistung oder Beginn des Bezugs.
    @key p14d/abs1/satz1, p14d/abs1/z1, p14d/abs1/z2, p14d/abs1/z3 -/
def beginnPflicht14b (ereignis : Datum) : Datum := ereignis

/-- § 14d Abs 2: Ende: letzter Tag des Monats, in dem die Tätigkeit aufgegeben wird oder die Leistung wegfällt.
    @key p14d/abs2/satz1, p14d/abs2/z1, p14d/abs2/z2, p14d/abs2/z3 -/
def endePflicht14b (wegfall : Datum) : Datum := monatsende wegfall

/-- Bezüge zur Beitragsgrundlage nach § 14e. -/
inductive Bezug where
  /-- Z 1: ausschließlich eine Pension. -/
  | nurPension
  /-- Z 2: ausschließlich eine Versorgungsleistung der Kammer. -/
  | nurVersorgung
  /-- Z 3: alle übrigen Fälle; `pensionUndVersorgung`: beides bezogen. -/
  | uebrige (pensionUndVersorgung : Bool)
  deriving DecidableEq, Repr

/-- § 14e: Beitragsgrundlage nach den §§ 25 ff. Z 1: die Pension; Z 2: die Versorgungsleistung, höchstens 80 % der höchstmöglichen
    gesetzlichen Pensionsbemessungsgrundlage (`hbmg`, Cent); Z 3: die Summe der Einkünfte und Leistungen, bei Pension und
    Versorgungsleistung höchstens 80 % (nur auf diese Summe angewendet, Lesart).
    @key p14e/t1/satz1, p14e/z1, p14e/z2, p14e/z3 -/
def beitragsgrundlage (b : Bezug) (summe hbmg : Nat) : Nat :=
  match b with
  | .nurPension => summe
  | .nurVersorgung => min summe (hbmg * 80 / 100)
  | .uebrige beides => if beides then min summe (hbmg * 80 / 100) else summe

/-- § 14f Abs 1 und 2: Beitrag in der Krankenversicherung: Versichertenanteil (6,8 %) und Bundesanteil (0,85 %) in Cent.
    @key p14f/abs1/satz1, p14f/abs1/satz2, p14f/abs2/satz1, p14f/abs2/z1, p14f/abs2/z2 -/
def beitrag14f (bgl : Nat) : Nat × Nat := (Beitrag.beitrag bgl Beitrag.kvSelbst, Beitrag.beitrag bgl Beitrag.kvBund)

/-- § 14g Abs 2: Die Selbstversicherung steht einer Pflichtversicherung gleich; Abs 1: die Vorschriften über die
    Pflichtversicherung gelten für die Durchführung, soweit nichts anderes bestimmt ist.
    @key p14g/abs1, p14g/abs2 -/
def alsPflichtversichert (selbstversichert pflichtversichert : Bool) : Bool := pflichtversichert || selbstversichert

/-- § 14h: Besondere Pensionsleistungen nach §§ 20c bis 20e FSVG gelten für §§ 14a bis 14g als Versorgungsleistung.
    @key p14h/t1 -/
def alsVersorgungsleistung (versorgungKammer besonderePension20cBis20e : Bool) : Bool :=
  versorgungKammer || besonderePension20cBis20e

/-! ## Sätze -/

/-- Befund: Mit Anspruch gegenüber der Vorsorgeeinrichtung der Kammer entsteht keine Pflichtversicherung nach § 14b, ohne
    schon; ohne Ausnahme nach § 5 auch nicht. -/
theorem vorsorge_verhindert :
    pflicht14bAbs1 ⟨true, false, true, true, false, false, false, false⟩ = true ∧
    pflicht14bAbs1 ⟨true, false, true, true, false, false, true, false⟩ = false ∧
    pflicht14bAbs1 ⟨true, false, true, false, false, false, false, false⟩ = false ∧
    pflicht14bAbs1 ⟨false, false, true, true, false, false, false, false⟩ = false ∧
    pflicht14bAbs1 ⟨true, false, true, false, true, false, false, false⟩ = true ∧
    pflicht14bAbs1 ⟨true, false, true, false, false, true, false, false⟩ = true := by decide

/-- Befund: Der Beitrag ist 7,65 %, 6,8 % trägt die Person und 0,85 % der Bund. -/
theorem beitragssatz_wie_27 :
    Beitrag.kvSelbst + Beitrag.kvBund = 765 ∧ beitrag14f 1000000 = (68000, 8500) := by decide

/-- Befund: Die Selbstversicherung endet am Monatsende, bei Eintritt einer Pflichtversicherung am Tag davor. -/
theorem selbstversicherung_ende :
    endeSelbst (.kammerEnde ⟨2026, 3, 5⟩) = ⟨2026, 3, 31⟩ ∧ endeSelbst (.leistungWegfall ⟨2026, 3, 5⟩) = ⟨2026, 3, 31⟩ ∧
    endeSelbst (.eintritt14b ⟨2026, 3, 5⟩) = ⟨2026, 3, 4⟩ := by decide

/-- Befund: Eine Versorgungsleistung allein zählt höchstens bis 80 % der Höchstbemessungsgrundlage, die Pension allein
    ungedeckelt. -/
theorem bgl_deckel :
    beitragsgrundlage .nurVersorgung 900000 1000000 = 800000 ∧ beitragsgrundlage .nurPension 900000 1000000 = 900000 ∧
    beitragsgrundlage (.uebrige true) 900000 1000000 = 800000 ∧ beitragsgrundlage (.uebrige false) 900000 1000000 = 900000 ∧
    beitragsgrundlage .nurVersorgung 800000 1000000 = 800000 := by decide

example : aufAntrag14a ⟨true, false, true, false, false, false, false, false⟩ = true ∧
    aufAntrag14a ⟨false, true, false, false, false, false, false, true⟩ = true ∧
    aufAntrag14a ⟨false, true, false, false, false, false, false, false⟩ = false ∧
    aufAntrag14aAbs2 true true true = true ∧ aufAntrag14aAbs2 true false true = false := by decide

example : automatischSelbstversichert .nach14b true false = true ∧ automatischSelbstversichert .nach16Asvg true true = false ∧
    automatischSelbstversichert .pensionNach14bAbs2 false false = false := by decide

example : pflicht14bAbs2 ⟨false, true, false, true, false, false, false, true⟩ = true ∧
    pflicht14bAbs2 ⟨false, true, false, false, false, false, false, true⟩ = false ∧
    pflicht14bAbs3 true true true false = true ∧ pflicht14bAbs3 true true false false = false ∧
    pflicht14bAbs3 true true true true = false := by decide

example : beginnSelbst ⟨2026, 5, 1⟩ none = ⟨2026, 5, 1⟩ ∧ beginnSelbst ⟨2026, 5, 1⟩ (some ⟨2026, 2, 28⟩) = ⟨2026, 3, 1⟩ ∧
    beginnPflicht14b ⟨2026, 2, 3⟩ = ⟨2026, 2, 3⟩ ∧ endePflicht14b ⟨2026, 2, 3⟩ = ⟨2026, 2, 28⟩ := by decide

example : alsPflichtversichert true false = true ∧ alsPflichtversichert false false = false ∧
    alsVersorgungsleistung false true = true ∧ alsVersorgungsleistung false false = false := by decide

example : aufAntrag14a ⟨true, false, false, false, false, false, false, false⟩ = false := by decide

end AustrianLawLean.GSVG.Selbstversicherung
