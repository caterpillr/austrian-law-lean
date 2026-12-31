import AustrianLawLean.ASVG.Fortwirkend617
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Übergangsregeln zu Beiträgen, Befreiung und Selbstversicherung (§§ 311, 327, 339, 359)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. § 311 (`NOR40080817`),
§ 327 (`NOR40110441`), § 339 (`NOR40174396`), § 359 (`NOR40174399`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Gerechnet ist, was für heute lebende Personen noch einen Unterschied macht: alte, unwirksam gewesene Beiträge, die seit 2006 zählen;
die Erstattung eines Aufschlags auf nachgekaufte Zeiten; die Erstattung nicht berücksichtigter Kindererziehungs-Beiträge; die
Befreiung neuer Pflichtversicherter über 50 von 2016 und die weiterlaufende Selbstversicherung nach dem ASVG.

Personenkreis: Versicherte und Pensionisten nach dem GSVG, jeweils mit dem genannten Jahrgang oder Stichtag.

Zitate:
* **§ 311 Abs 3 Satz 2 GSVG:** „Beiträge, die nach den bis zum Ablauf des 31. Dezember 2005 geltenden Bestimmungen unwirksam
  (§ 115 Abs. 1 Z 1) entrichtet wurden, gelten ab 1. Jänner 2006 als wirksam entrichtet.“
* **§ 311 Abs 4 Satz 2 GSVG:** „sind ihnen die auf die Vervielfachung entfallenden Beitragsteile bei Anfall einer
  Direktpensionsleistung – aufgewertet mit dem der zeitlichen Lagerung entsprechenden Aufwertungsfaktor (§ 47) – von Amts wegen
  zu erstatten; auf Antrag hat die Erstattung schon vor Pensionsanfall zu erfolgen.“
* **§ 327 Abs 3 GSVG:** „endet die Selbstversicherung in der Krankenversicherung nach § 16 ASVG weder bei Eintritt einer
  Pflichtversicherung nach diesem oder einem anderen Bundesgesetz, Verlegung des Wohnsitzes in das Ausland, noch bei
  Zahlungsverzug (§ 16 Abs. 6 Z 2 ASVG); ein Austritt ist nicht möglich.“
* **§ 339 Abs 8 GSVG:** „in dem Umfang vom leistungspflichtigen Versicherungsträger zu erstatten, als die Berücksichtigung dieser
  Ersatzzeiten als Beitragsmonate nicht eintritt. Die Erstattung hat von Amts wegen innerhalb eines Jahres nach Eintritt der
  Rechtskraft der Entscheidung über die Zuerkennung der Leistung zu erfolgen.“
* **§ 359 Abs 3 GSVG:** „sind auf Antrag von der Pflichtversicherung in der Pensionsversicherung zu befreien, wenn dieser Antrag
  binnen einem Jahr ab Verständigung durch den Versicherungsträger, spätestens jedoch bis 31. Dezember 2019, beim
  Versicherungsträger gestellt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Rechtssätze: `GSVG §311`, `§339`, `§359` je Justiz und VwGH 0 Treffer; `GSVG §327` Justiz 0, VwGH 1
(Ra 2020/08/0178 zu § 327 Abs 4, siehe `GSVG.KvAnspruch`). VfGH und BVwG nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 311 Abs 3 Satz 1 schließt Bezieher einer Pension mit Stichtag vor 2006 von den neuen §§ 35 Abs 5a, 40a, 115 Abs 1 Z 1 und
  Abs 2 aus; Satz 2 nennt diese Ausnahme nicht. Für solche Personen gibt `wirksamNach311` darum offen aus.
* § 359 Abs 3 verlangt, dass die Person ‚am 1. Jänner 2016 das 50. Lebensjahr bereits vollendet‘ hat. Wer am 2. Jänner 1966 geboren
  ist, vollendet es mit Ablauf dieses Tages; dafür ist `befreiung359` offen.

## Befunde

* Wer die Voraussetzungen der Befreiung erfüllt, den Antrag aber nach 2019 stellt, wird nicht befreit (`befreiung_frist_2019`).

## Annahmen

* Der Aufschlag beim Nachkauf und die Erstattung werden wie in § 625 Abs 5 ASVG gerechnet (`ASVG.Fortwirkend617.nachkaufErstattung`
  ist wortgleich). Die Höhe (Aufwertung mit § 47) ist nicht gerechnet.
* Ob der Antrag binnen einem Jahr ab der Verständigung kam, ist Eingabe.

## Nicht modelliert

@nicht-modelliert p311/abs1: Inkrafttreten der 31. Novelle; § 306 Abs 3, 3a und 6 rechnet `GSVG.UebergangPflicht`
@nicht-modelliert p311/abs2: Außerkrafttreten der §§ 115 Abs 3 und 132 Abs 4 mit Ende 2005; nur am 31. Dezember 2005 anhängige Verfahren, erledigt
@nicht-modelliert p311/abs4/satz1: Faktoren 1,66, 2,22 und 2,34 zu § 32a Abs 1 in der Fassung 2005, die BGBl. I Nr. 111/2010 neu gefasst hat; Anträge davor deckt § 339 Abs 5
@nicht-modelliert p311/abs5: Richtsätze für 2006 nicht vervielfacht; wirkt nur noch als Teil heutiger Beträge
@nicht-modelliert p311/abs6: Amtsdauer der Verwaltungskörper 2005 bis 2007
@nicht-modelliert p327/abs1: Inkrafttreten der 35. Novelle
@nicht-modelliert p327/abs2: Außerkrafttreten mit Ende Juli 2009
@nicht-modelliert p327/abs4: Angehörige vom 31. Juli 2009 trotz Pension, gerechnet in `GSVG.KvAnspruch.auslandsausschluss`
@nicht-modelliert p339/abs1: Inkrafttreten der 37. Novelle
@nicht-modelliert p339/abs2: Außerkrafttreten des § 157 Abs 2
@nicht-modelliert p339/abs3: Prozentsatz 72 statt 75 zu § 27e Z 2 nur für 2011 bis 2015, erledigt
@nicht-modelliert p339/abs4: Prozentsätze zu § 29 Abs 2 nur für 2011 bis 2015, erledigt
@nicht-modelliert p339/abs5: Anträge auf Beitragsentrichtung vor der Kundmachung 2010, erledigt
@nicht-modelliert p339/abs6: gestaffelte Pensionsanpassung nur für 2011; wirkt nur noch als Teil heutiger Pensionshöhen
@nicht-modelliert p339/abs6a: Anrechnungssätze 2011 bis 2013 bei der Ausgleichszulage, erledigt
@nicht-modelliert p339/abs7: Weitergeltung des § 298 Abs 12 in der Fassung 2010, gerechnet in `GSVG.UebergangAlter.langzeit298`
@nicht-modelliert p339/abs8/satz3: Höhe der Aufwertung nach § 108 Abs 4 ASVG; die Faktoren sind nicht gerechnet
@nicht-modelliert p359/abs1: Inkrafttreten
@nicht-modelliert p359/abs2: Außerkrafttreten des § 4 Abs 1 Z 6
@nicht-modelliert p359/abs3a: Mindestbeitragsgrundlagen 2016 bis 2021, ausgelaufen (`GSVG.Beitragsgrundlage`)
@nicht-modelliert p359/abs4: Finanzierung der Senkung der Mindestbeitragsgrundlage

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 311, 327, 339, 359 GSVG | `befreiung_frist_2019`, `ereignisse_327`, `erstattung339_beispiele`

namespace AustrianLawLean.GSVG.UebergangBeitrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 311: alte Beiträge und Nachkauf -/

/-- § 311 Abs 3 Satz 1: Gelten die neuen §§ 35 Abs 5a, 40a, 115 Abs 1 Z 1 und Abs 2? Nicht für Personen mit Anspruch auf eine
    Pension mit Stichtag vor dem 1. Jänner 2006 (`none`: keine Pension).
    @key p311/abs3/satz1 -/
def neuesBeitragsrecht311 (pensionStichtag : Option Datum) : Bool :=
  pensionStichtag.all (fun s => !s.lt ⟨2006, 1, 1⟩)

/-- § 311 Abs 3 Satz 2: Zählt ein Beitrag, der nach dem Recht bis Ende 2005 nur wegen § 115 Abs 1 Z 1 unwirksam war, am Tag
    `am` als wirksam entrichtet? Für Bezieher einer älteren Pension (Stichtag vor 2006) offen, für andere Unwirksamkeit offen.
    @key p311/abs3/satz2 -/
def wirksamNach311 (nurNach115Unwirksam : Bool) (am : Datum) (pensionStichtag : Option Datum) : Wertung :=
  if !nurNach115Unwirksam then offen
  else if am.lt ⟨2006, 1, 1⟩ then nein
  else if neuesBeitragsrecht311 pensionStichtag then ja else offen

/-- § 311 Abs 4 Satz 2: Erstattung des Aufschlags auf vor 2005 nachgekaufte Zeiten (§ 116 Abs 9) für ab 1955 Geborene; `none`,
    wenn die Regel nicht greift. Wortgleich mit § 625 Abs 5 Satz 2 ASVG, darum dessen Funktion.
    @key p311/abs4/satz2 -/
def nachkaufErstattung311 (geburtsjahr : Nat) (bezahltAm : Datum) (mitFaktor direktpensionAngefallen antrag : Bool) :
    Option ASVG.Fortwirkend617.Erstattung :=
  ASVG.Fortwirkend617.nachkaufErstattung geburtsjahr bezahltAm mitFaktor direktpensionAngefallen antrag

/-! ## § 327 Abs 3: Selbstversicherung nach § 16 ASVG -/

/-- Ereignisse, die eine Selbstversicherung sonst beenden könnten. -/
inductive Ereignis327 where
  /-- Eine Pflichtversicherung nach diesem oder einem anderen Bundesgesetz tritt ein. -/
  | pflichtversicherung
  /-- Der Wohnsitz wird ins Ausland verlegt. -/
  | wohnsitzAusland
  /-- Beiträge werden nicht rechtzeitig entrichtet. -/
  | zahlungsverzug
  /-- Die versicherte Person erklärt den Austritt. -/
  | austritt
  /-- Alles andere. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 327 Abs 3: Endet die Selbstversicherung in der Krankenversicherung nach § 16 ASVG durch das Ereignis? Die Regel gilt für
    Personen, die am 31. Juli 2009 nach Art II Abs 11 der 10. Novelle von der Krankenversicherung nach dem GSVG ausgenommen waren.
    Für andere und für andere Ereignisse ordnet Abs 3 nichts an (offen).
    @key p327/abs3 -/
def selbstversicherungEndet327 (erfasst : Bool) (e : Ereignis327) : Wertung :=
  if !erfasst then offen
  else match e with
    | .anderes => offen
    | _ => nein

/-! ## § 339 Abs 8: Beiträge für Ersatzzeiten der Kindererziehung -/

/-- § 339 Abs 8 Satz 1: Für wie viele Monate sind die nach § 298 Abs 12 fünfter Teilstrich entrichteten Beiträge zu erstatten
    (an die versicherte Person oder die anspruchsberechtigten Hinterbliebenen)? Für die Monate, die nicht als Beitragsmonate
    berücksichtigt werden.
    @key p339/abs8/satz1 -/
def erstattungsMonate339 (bezahlteMonate beruecksichtigteMonate : Nat) : Nat := bezahlteMonate - beruecksichtigteMonate

/-- § 339 Abs 8 Satz 2: Bis wann von Amts wegen zu erstatten ist: ein Jahr ab Rechtskraft der Entscheidung über die Leistung.
    @key p339/abs8/satz2 -/
def erstattungBis339 (rechtskraft : Datum) : Datum := rechtskraft.plusMonate 12

/-- § 339 Abs 8 Satz 4: Bestehen nach der Erstattung noch Ansprüche aus diesen Beiträgen? Vor der Erstattung ordnet Satz 4 nichts
    an.
    @key p339/abs8/satz4 -/
def ansprueche339 (erstattet : Bool) : Wertung := if erstattet then nein else offen

/-! ## § 359 Abs 3: Befreiung von der Pensionsversicherung -/

/-- § 359 Abs 3 Satz 1: Befreiung für Personen, die erst durch § 4 Abs 1 Z 5 in der Fassung 2015 der Pensionsversicherung
    unterliegen (`neuDurchZ5`), am 1. Jänner 2016 50 Jahre alt waren und damals weniger als 180 Beitragsmonate hatten, auf
    Antrag binnen einem Jahr ab der Verständigung und spätestens am 31. Dezember 2019.
    @key p359/abs3/satz1 -/
def befreiung359 (neuDurchZ5 : Bool) (geburt : Datum) (beitragsmonate : Nat) (antrag : Option Datum) (binnenJahr : Bool) :
    Wertung :=
  if !(neuDurchZ5 && decide (beitragsmonate < 180) && antrag.any (fun a => a.le ⟨2019, 12, 31⟩) && binnenJahr) then nein
  else if Datum.vollendetBisAblauf geburt ⟨2015, 12, 31⟩ 50 then ja
  else if Datum.vollendetBisAblauf geburt ⟨2016, 1, 1⟩ 50 then offen
  else nein

/-- § 359 Abs 3 Satz 2: Die Befreiung gilt rückwirkend ab 1. Jänner 2016. `befreit` ist das Ergebnis nach Satz 1, `zeit` ein Tag,
    an dem die Person sonst pflichtversichert wäre.
    @key p359/abs3/satz2 -/
def befreitAm359 (befreit : Wertung) (zeit : Datum) : Wertung := if zeit.lt ⟨2016, 1, 1⟩ then nein else befreit

/-! ## Sätze und Beispiele -/

/-- Die Befreiung nach § 359 Abs 3 setzt einen Antrag bis 31. Dezember 2019 voraus. -/
theorem befreiung_frist_2019 (z : Bool) (g : Datum) (m : Nat) (a : Datum) (j : Bool) (h : Datum.lt ⟨2019, 12, 31⟩ a = true) :
    befreiung359 z g m (some a) j = nein := by
  have : a.le ⟨2019, 12, 31⟩ = false := Datum.le_eq_false_of_lt a ⟨2019, 12, 31⟩ h
  simp [befreiung359, this]

theorem befreiung359_beispiele :
    befreiung359 true ⟨1966, 1, 1⟩ 179 (some ⟨2019, 12, 31⟩) true = ja ∧
    befreiung359 true ⟨1966, 1, 2⟩ 179 (some ⟨2016, 6, 1⟩) true = offen ∧
    befreiung359 true ⟨1966, 1, 3⟩ 179 (some ⟨2016, 6, 1⟩) true = nein ∧
    befreiung359 true ⟨1960, 1, 1⟩ 180 (some ⟨2016, 6, 1⟩) true = nein ∧
    befreiung359 true ⟨1960, 1, 1⟩ 100 (some ⟨2020, 1, 1⟩) true = nein ∧
    befreiung359 true ⟨1960, 1, 1⟩ 100 none true = nein ∧
    befreiung359 true ⟨1960, 1, 1⟩ 100 (some ⟨2016, 6, 1⟩) false = nein ∧
    befreiung359 false ⟨1960, 1, 1⟩ 100 (some ⟨2016, 6, 1⟩) true = nein ∧
    befreitAm359 ja ⟨2016, 1, 1⟩ = ja ∧ befreitAm359 ja ⟨2015, 12, 31⟩ = nein ∧ befreitAm359 offen ⟨2026, 1, 1⟩ = offen := by
  decide +kernel

theorem wirksam311_beispiele :
    wirksamNach311 true ⟨2006, 1, 1⟩ none = ja ∧ wirksamNach311 true ⟨2005, 12, 31⟩ none = nein ∧
    wirksamNach311 true ⟨2026, 1, 1⟩ (some ⟨2006, 1, 1⟩) = ja ∧
    wirksamNach311 true ⟨2026, 1, 1⟩ (some ⟨2005, 12, 1⟩) = offen ∧ wirksamNach311 false ⟨2026, 1, 1⟩ none = offen ∧
    neuesBeitragsrecht311 none = true ∧ neuesBeitragsrecht311 (some ⟨2005, 12, 31⟩) = false ∧
    neuesBeitragsrecht311 (some ⟨2006, 1, 1⟩) = true := by decide +kernel

theorem nachkauf311_beispiele :
    nachkaufErstattung311 1955 ⟨2004, 12, 31⟩ true true false = some .vonAmtsWegen ∧
    nachkaufErstattung311 1955 ⟨2004, 12, 31⟩ true false true = some .aufAntrag ∧
    nachkaufErstattung311 1960 ⟨2004, 6, 1⟩ true false false = some .nochNicht ∧
    nachkaufErstattung311 1954 ⟨2004, 6, 1⟩ true true true = none ∧
    nachkaufErstattung311 1960 ⟨2005, 1, 1⟩ true true true = none ∧
    nachkaufErstattung311 1960 ⟨2004, 1, 1⟩ false true true = none := by decide +kernel

theorem ereignisse_327 :
    selbstversicherungEndet327 true .pflichtversicherung = nein ∧ selbstversicherungEndet327 true .wohnsitzAusland = nein ∧
    selbstversicherungEndet327 true .zahlungsverzug = nein ∧ selbstversicherungEndet327 true .austritt = nein ∧
    selbstversicherungEndet327 true .anderes = offen ∧ selbstversicherungEndet327 false .wohnsitzAusland = offen := by decide

theorem erstattung339_beispiele :
    erstattungsMonate339 24 10 = 14 ∧ erstattungsMonate339 24 24 = 0 ∧ erstattungsMonate339 24 30 = 0 ∧
    erstattungBis339 ⟨2026, 3, 15⟩ = ⟨2027, 3, 15⟩ ∧
    ansprueche339 true = nein ∧ ansprueche339 false = offen := by decide +kernel

end AustrianLawLean.GSVG.UebergangBeitrag
