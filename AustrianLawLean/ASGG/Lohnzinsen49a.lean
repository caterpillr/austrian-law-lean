import AustrianLawLean.UGB.Zahlungsverzug

/-!
# Zinsen aus dem Arbeitsverhältnis (§§ 49, 49a ASGG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 49 (`NOR12011309`), § 49a (`NOR40148637`); frühere Fassung § 49a (`NOR40034188`).

Übergang: § 49a mit 9,2 Prozentpunkten gilt für Forderungen, die ab dem 16. März 2013 entstehen (§ 98 Abs 28, RIS `NOR40279873`); für früher entstandene gilt die frühere Fassung mit acht Prozentpunkten weiter, die seit dem 1. August 2002 in Kraft ist (§ 98 Abs 12). Fassungen davor sind nicht gelesen.

**Befund** (`asgg_stichtag_nicht_halbjahr`): Der Basiszinssatz ist der vom Tag nach der Fälligkeit, nicht wie nach § 456 UGB der des Halbjahresbeginns.

**Befund** (`asgg_vertretbare_rechtsansicht`): Zahlt der Schuldner wegen einer vertretbaren Rechtsansicht verspätet, bleibt es bei vier vom Hundert.

Zitate:
* § 49 ASGG: „Für Arbeitsrechtssachen gelten neben dem I. Abschnitt die Besonderheiten dieses Abschnitts.“
* § 49a ASGG: „Die gesetzlichen Zinsen für Forderungen im Zusammenhang mit einem Arbeitsverhältnis (§ 50 Abs. 1) betragen 9,2 vom Hundert pro Jahr über dem am Tag nach dem Eintritt der Fälligkeit geltenden Basiszinssatz. Beruht aber die Verzögerung der Zahlung auf einer vertretbaren Rechtsansicht des Schuldners, so sind nur die sonstigen Bestimmungen über die gesetzlichen Zinsen anzuwenden.“
* § 49a ASGG, frühere Fassung (`NOR40034188`): „betragen acht vom Hundert pro Jahr über dem am Tag nach dem Eintritt der Fälligkeit geltenden Basiszinssatz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH-Rechtssätze zu `ASGG §49a` (8 Treffer, alle gelesen) und `ASGG §49` (0 Treffer), abgefragt am 28. Dezember 2026; VwGH und VfGH nicht abgefragt.
* § 49a Satz 2, OGH **RS0125438** (`ECLI:AT:OGH0002:2009:RS0125438`, 8ObA10/09t; bis 9ObA39/25p): Beispiele vertretbarer Ansicht: fehlende Rechtsprechung zu vergleichbaren Fällen; komplexe Materie, die die Vorinstanzen anders sahen als der OGH. Die Vertretbarkeit ist im Modell eine Wertung.
* § 49a, OGH **RS0125763** (`ECLI:AT:OGH0002:2010:RS0125763`, 9ObA49/09k): »Die Bestimmung des § 49a ASGG erstreckt sich nicht auf arbeitnehmerähnliche Personen. Soweit diese als Unternehmer (hier: Tankstellenpächter) einem anderen Unternehmer gegenüberstehen, bemisst sich der Zinsenzuspruch nach § 1333 Abs 2 ABGB bzw § 352 UGB.« Gerechnet in `satzBp`.
* § 49a, OGH **RS0116030** (`ECLI:AT:OGH0002:2001:RS0116030`, 8ObA306/01k): »Allein der Umstand, dass sich der Schuldner auf unzutreffende Tatsachenbehauptungen stützt, kann an dem Anspruch auf Zinsen nach § 49a ASGG erster Satz nichts ändern.«
* § 49a, OGH **RS0108916** (`ECLI:AT:OGH0002:1997:RS0108916`, 8ObA217/97p): »Auch aus dem Bruttobetrag können Zinsen begehrt werden, die sich dann auf den sich jeweils ergebenden Nettobetrag beziehen.«
* § 49a, OGH **RS0111495** (`ECLI:AT:OGH0002:1999:RS0111495`, 8ObS11/99x): Zinsen ohne originären Anspruch gegen den Arbeitgeber im Insolvenz-Entgelt fallen nicht unter § 49a. Nicht gerechnet (IESG).

## Spannungen

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 49a Satz 2 nennt ‚die sonstigen Bestimmungen über die gesetzlichen Zinsen‘; das Modell liest vier vom Hundert des § 1000 Abs 1 ABGB.
* § 49a sagt nichts zu einem Verschulden am Verzug; das Modell verlangt keines.

## Befunde

* **Zinssatz (`asgg_zinssatz_fassungen`):** 9,2 Prozentpunkte über dem Basiszinssatz; für vor dem 16. März 2013 entstandene Forderungen acht; vor dem 1. August 2002 kein Ergebnis.
* **Stichtag (`asgg_stichtag_nicht_halbjahr`):** Maßgebend ist der Tag nach der Fälligkeit; spätere Änderungen des Basiszinssatzes ändern den Satz nicht.
* **Vertretbare Rechtsansicht (`asgg_vertretbare_rechtsansicht`):** Dann gelten vier vom Hundert; ist offen, ob die Ansicht vertretbar war, steht der Satz nicht fest.
* **Anwendungsbereich (`asgg_nur_arbeitsverhaeltnis`):** Nur Forderungen im Zusammenhang mit einem Arbeitsverhältnis, in beide Richtungen; nicht für arbeitnehmerähnliche Personen.
* **Zinsen (`asgg_zinsen_tageweise`):** Tageweise auf 365 Tage.

## Annahmen

* Beträge in Cent, Zinssätze in Basispunkten, 365 Tage je Jahr, abgerundet. Der Basiszinssatz ist eine Eingabe je Tag; die Zahlen der Beispiele sind erfunden.
* Der Stichtag ist der Kalendertag nach der Fälligkeit, auch wenn er ein freier Tag ist.
* Die Forderung des Arbeitgebers gegen den Arbeitnehmer fällt nach dem Wortlaut ebenso darunter.

## Nicht modelliert

* @nicht-modelliert 10000813/p49/t1: § 49 erklärt nur, welche Abschnitte für Arbeitsrechtssachen gelten.

Zinseszinsen, Netto- und Bruttoberechnung, der Zinsbeginn und die Insolvenz-Entgelt-Sicherung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49, 49a ASGG (Zinsen aus dem Arbeitsverhältnis, Stichtag des Basiszinssatzes), OGH RS0125438, RS0125763, RS0116030 | `asgg_stichtag_nicht_halbjahr`, `asgg_vertretbare_rechtsansicht`, `asgg_zinssatz_fassungen`

namespace AustrianLawLean.ASGG.Lohnzinsen49a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

structure Forderung where
  /-- Tag, an dem die Forderung entstanden ist -/
  entstanden : Datum
  faellig : Datum
  /-- im Zusammenhang mit einem Arbeitsverhältnis (§ 50 Abs 1) -/
  ausArbeitsverhaeltnis : Bool
  /-- Gläubiger oder Schuldner ist nur arbeitnehmerähnlich (RS0125763) -/
  arbeitnehmeraehnlich : Bool
  vertretbareRechtsansicht : Wertung

/-- Der Zuschlag in Basispunkten nach dem Entstehen der Forderung; `none` vor dem 1. August 2002 (§ 98 Abs 12 und 28). -/
def zuschlagBp (entstanden : Datum) : Option Int :=
  if Datum.lt entstanden ⟨2002, 8, 1⟩ then none
  else some (if Datum.lt entstanden ⟨2013, 3, 16⟩ then 800 else 920)

/-- § 49a: Der Zinssatz in Basispunkten; `basis` liefert den Basiszinssatz, der an einem Tag gilt. `none`: § 49a regelt die Forderung
    nicht (kein Arbeitsverhältnis, arbeitnehmerähnlich, zu alt), die Vertretbarkeit ist offen oder die Summe ist negativ.
    @key 10000813/p49a@NOR40148637/t1/satz1
    @key 10000813/p49a@NOR40148637/t1/satz2
    @key 10000813/p49a@NOR40034188/t1/satz1
    @key 10000813/p49a@NOR40034188/t1/satz2 -/
def satzBp (f : Forderung) (basis : Datum → Int) : Option Int :=
  if !f.ausArbeitsverhaeltnis || f.arbeitnehmeraehnlich then none else
  match zuschlagBp f.entstanden with
  | none => none
  | some z =>
    match f.vertretbareRechtsansicht with
    | .ja => some AustrianLawLean.UGB.Zahlungsverzug.gesetzlicherZinssatzBp
    | .offen => none
    | .nein => if 0 ≤ basis (f.faellig.plusTage 1) + z then some (basis (f.faellig.plusTage 1) + z) else none

/-- Die Zinsen in Cent für `tage` Tage Verzug: Kapital mal Satz mal Tage durch 365, abgerundet. -/
def zinsenCent (f : Forderung) (basis : Datum → Int) (kapitalCent tage : Nat) : Option Nat :=
  (satzBp f basis).map fun s => kapitalCent * s.toNat * tage / (10000 * 365)

/-- Ein Beispiel: fällig am 29. Juni 2026. -/
def musterForderung : Forderung := ⟨⟨2026, 6, 1⟩, ⟨2026, 6, 29⟩, true, false, .nein⟩

/-- Erfundene Basiszinssätze: 100 Basispunkte bis 30. Juni 2026, 150 ab 1. Juli 2026. -/
def musterBasis (d : Datum) : Int := if Datum.lt d ⟨2026, 7, 1⟩ then 100 else 150

theorem asgg_zinssatz_fassungen :
    satzBp musterForderung musterBasis = some 1020 ∧
    satzBp { musterForderung with entstanden := ⟨2013, 3, 16⟩ } musterBasis = some 1020 ∧
    satzBp { musterForderung with entstanden := ⟨2013, 3, 15⟩ } musterBasis = some 900 ∧
    satzBp { musterForderung with entstanden := ⟨2002, 8, 1⟩ } musterBasis = some 900 ∧
    satzBp { musterForderung with entstanden := ⟨2002, 7, 31⟩ } musterBasis = none := by decide

/-- **Befund:** § 49a nimmt den Basiszinssatz vom Tag nach der Fälligkeit, § 456 UGB den vom Beginn des Halbjahres: fällig am
    30. Juni gilt nach § 49a schon der neue Satz vom 1. Juli. -/
theorem asgg_stichtag_nicht_halbjahr :
    satzBp { musterForderung with faellig := ⟨2026, 6, 30⟩ } musterBasis = some 1070 ∧
    AustrianLawLean.UGB.Zahlungsverzug.verzugszinssatzBp
      (AustrianLawLean.UGB.Zahlungsverzug.massgeblicherBasiszinssatzBp musterBasis ⟨2026, 6, 30⟩) = 1020 ∧
    satzBp musterForderung musterBasis = some 1020 := by decide

theorem asgg_vertretbare_rechtsansicht :
    satzBp { musterForderung with vertretbareRechtsansicht := .ja } musterBasis = some 400 ∧
    satzBp { musterForderung with vertretbareRechtsansicht := .offen } musterBasis = none ∧
    satzBp musterForderung (fun _ => -920) = some 0 ∧ satzBp musterForderung (fun _ => -921) = none ∧
    satzBp musterForderung (fun d => if d = ⟨2026, 6, 30⟩ then -921 else 0) = none := by decide +kernel

theorem asgg_nur_arbeitsverhaeltnis :
    satzBp { musterForderung with ausArbeitsverhaeltnis := false } musterBasis = none ∧
    satzBp { musterForderung with arbeitnehmeraehnlich := true } musterBasis = none := by decide

/-- 1 000 Euro, ein Jahr: 102 Euro; 30 Tage: 8,38 Euro; bei vertretbarer Ansicht 40 Euro im Jahr. -/
theorem asgg_zinsen_tageweise :
    zinsenCent musterForderung musterBasis 100000 365 = some 10200 ∧ zinsenCent musterForderung musterBasis 100000 30 = some 838 ∧
    zinsenCent { musterForderung with vertretbareRechtsansicht := .ja } musterBasis 100000 365 = some 4000 ∧
    zinsenCent { musterForderung with vertretbareRechtsansicht := .offen } musterBasis 100000 365 = none := by decide

end AustrianLawLean.ASGG.Lohnzinsen49a
