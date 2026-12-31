import AustrianLawLean.ASVG.RehaKur154a
import AustrianLawLean.ASVG.Vorsorge132
import AustrianLawLean.GSVG.KvAnspruch

/-!
# GSVG: Mehrfache Versicherung, Vorsorge, Gesundheit und Kur (§§ 87 bis 89a, 99b, 100 und 101)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 87 (`NOR40061373`),
§ 88 (`NOR40176679`), § 89 (`NOR40210901`), § 89a (`NOR12098567`), § 99b (`NOR40150969`), § 100 (`NOR40264397`),
§ 101 (`NOR40150970`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 87 Abs 1 GSVG:** „von dem Träger der Krankenversicherung, den die/der Versicherte zuerst in Anspruch nimmt“.
* **§ 89 Abs 1 GSVG:** „Anspruch auf jährlich eine Vorsorge(Gesunden)untersuchung“.
* **§ 100 Abs 1 GSVG:** „kann … Maßnahmen zur Festigung der Gesundheit gewähren“.
* **§ 100 Abs 3 GSVG:** „deren Höhe sich nach § 99a Abs. 7 zweiter bis vierter Satz richtet“.

Die Regeln zu Jugendlichen, sonstigen Maßnahmen, Kur und Zuzahlung entsprechen denen des ASVG und sind importiert
(`ASVG.Vorsorge132`, `ASVG.RehaKur154a`). Die Zuzahlungsstufen hängen am Richtsatz nach § 150 Abs 1 lit a sublit bb
GSVG; er ist 2026 (1.308,39 Euro) und 2027 (1.351,57 Euro, BGBl. II Nr. 386/2026) derselbe wie im ASVG.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (RIS Justiz): `GSVG §87`, `§88`, `§89`, `§89a`, `§99b`, `§100`, `§101` je 0 Treffer. VwGH,
VfGH und BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Wortlautfrage zu § 100 Abs 3:** Die Verweisung nennt den zweiten bis vierten Satz des § 99a Abs 7; die Grenze von
28 Tagen steht in einem weiteren Satz. Nach dem Wortlaut gilt sie für die Kur daher nicht; liest man sie mit, endet die
Zuzahlung nach 28 Tagen. Das Modell lässt jenseits von 28 Tagen offen (Gegenlesart wie in `ASVG.RehaKur154a`).

**Unionsrecht:** Die VO (EG) 883/2004 wurde nicht gelesen.

## Befunde

* **Eine Vorsorgeuntersuchung im Jahr, ohne Kostenanteil (`gsvg_vorsorge_ohne_anteil`).**
* **Kur und Landaufenthalt sind kein Anspruch (`gsvg_festigung_nie_ja`).**

**Annahmen:** (1) „jährlich eine“ Untersuchung: die Zahl der bereits im Zeitraum gemachten ist eine Eingabe; ob das
Kalenderjahr oder zwölf Monate gemeint sind, sagt der Text nicht. (2) Geldbeträge in Cent.

## Nicht modelliert

@nicht-modelliert p88/abs1/satz2: Aufzählung möglicher Stellen (‚insbesondere‘) für die Untersuchung; keine Folge für den Anspruch
@nicht-modelliert p88/abs3/satz1: Fahrtkosten nach § 103; der Ersatz steht dem Jugendlichen zu, Höhe und Einschränkungen (Satzung § 19) sind nicht gerechnet
@nicht-modelliert p88/abs3/satz2: Anmerkung des RIS zur Aufhebung des Abs 4, kein Normtext
@nicht-modelliert p89/abs1/satz2: Durchführung nach den Richtlinien zu § 132b Abs 2 ASVG; der Umfang der Untersuchung folgt daraus und ist nicht gerechnet
@nicht-modelliert p89/abs2: Ersatz der Fahrtkosten nach § 103 Abs 6; Höhe in Satzung § 19, nicht gerechnet
@nicht-modelliert p89a/abs1/satz1: Aufgabe des Trägers, sonstige Maßnahmen durchzuführen; kein Anspruch Einzelner
@nicht-modelliert p89a/abs2: Ersatz der Fahrtkosten nach § 103 Abs 6; Höhe in Satzung § 19, nicht gerechnet
@nicht-modelliert p99b/abs1/satz1: Aufgabe des Trägers, aufzuklären und zu beraten; kein Anspruch Einzelner
@nicht-modelliert p99b/abs1/satz2: Aufgabe, Programme anzubieten; kein Anspruch auf eine bestimmte Maßnahme
@nicht-modelliert p99b/abs2: Ermächtigung zu Vereinbarungen mit anderen Einrichtungen
@nicht-modelliert p99b/abs3: Ermächtigung zur Beteiligung an Einrichtungen
@nicht-modelliert p100/abs3/satz2: Die Zuzahlung ist bei Antritt im Voraus zu leisten; Fälligkeit ohne eigene Rechtsfolge bei Verspätung
@nicht-modelliert p100/abs4: Die Maßnahmen können auch als Zuschüsse erbracht werden; Höhe nach Richtlinien des Dachverbandes, nicht gelesen
@nicht-modelliert p101/abs2: Ermächtigung zu Vereinbarungen mit anderen Einrichtungen
@nicht-modelliert p101/abs3: Ermächtigung zur Beteiligung an Einrichtungen

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py`: 33 von 33 gültigen Mutanten getötet. `gsvg_pandemie_nur_bei_who` und `gsvg_festigung_nie_ja` halten
importierte Regeln und eine Allaussage fest; `traegerFuerSachleistung` und `massnahmeVerfuegbar` sind Weiterleitungen ohne
gültigen Mutanten.
-/

-- Modultabelle: §§ 87 bis 89a, 99b, 100, 101 GSVG | `gsvg_vorsorge_ohne_anteil`, `gsvg_festigung_nie_ja`, `gsvg_kurzuzahlung_2027`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.KvVorsorge

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 87: Mehrfache Versicherung -/

/-- § 87 Abs 1 Satz 1: Sachleistungen (und Kostenerstattung an ihrer Stelle) gewährt der Träger, den die versicherte Person
    zuerst in Anspruch nimmt.
    @key p87/abs1/satz1 -/
def traegerFuerSachleistung {α : Type} (inanspruchnahmen : List α) : Option α :=
  KvAnspruch.leistungspflichtig inanspruchnahmen

/-- § 87 Abs 1 Satz 1 und 2: Wie oft wird eine Leistung für denselben Versicherungsfall gewährt, wenn `versicherungen`
    Krankenversicherungen in Betracht kommen? Sachleistungen einmal, sonstige Geldleistungen aus jeder.
    @key p87/abs1/satz2 -/
def anzahlLeistungen (sachleistungOderKostenerstattung : Bool) (versicherungen : Nat) : Nat :=
  if sachleistungOderKostenerstattung then Nat.min 1 versicherungen else versicherungen

/-- § 87 Abs 2: Zusätzlich gebührt bei Anstaltspflege, was die Leistung nach § 96 Abs 2 über das Ausmaß des anderen
    Trägers hinausgeht (Cent).
    @key p87/abs2 -/
def zusatzNach96 (anspruchNach96Abs2 : Bool) (leistungNach96 leistungAndererTraeger : Nat) : Nat :=
  if anspruchNach96Abs2 then leistungNach96 - leistungAndererTraeger else 0

theorem gsvg_mehrfach_sach_einmal :
    anzahlLeistungen true 2 = 1 ∧ anzahlLeistungen false 2 = 2 ∧ anzahlLeistungen true 0 = 0 ∧
    traegerFuerSachleistung ["GSVG", "ASVG"] = some "GSVG" ∧ traegerFuerSachleistung ([] : List String) = none ∧
    zusatzNach96 true 50000 30000 = 20000 ∧ zusatzNach96 true 30000 50000 = 0 ∧ zusatzNach96 false 50000 30000 = 0 := by
  decide

/-! ## §§ 88 und 89: Untersuchungen -/

/-- § 88 Abs 1 Satz 1 und Abs 2: Jährliche Jugendlichenuntersuchung für pflichtversicherte Jugendliche ab 15 (bei Vollendung
    vor dem Ende der Schulpflicht: nach dem letzten Schuljahr) bis vor dem 18. Geburtstag.
    @key p88/abs1/satz1
    @key p88/abs2 -/
def jugendlichenuntersuchung (pflichtversichert : Bool) (geb tag : Datum) (schulende : Option Datum) : Bool :=
  ASVG.Vorsorge132.jugendlichenuntersuchung pflichtversichert geb tag schulende

theorem gsvg_jugendliche_grenzen :
    jugendlichenuntersuchung true ⟨2011, 3, 1⟩ ⟨2026, 3, 1⟩ none = true ∧
    jugendlichenuntersuchung true ⟨2011, 3, 1⟩ ⟨2026, 2, 28⟩ none = false ∧
    jugendlichenuntersuchung true ⟨2008, 3, 1⟩ ⟨2026, 2, 28⟩ none = true ∧
    jugendlichenuntersuchung true ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ none = false ∧
    jugendlichenuntersuchung false ⟨2010, 3, 1⟩ ⟨2026, 6, 1⟩ none = false ∧
    jugendlichenuntersuchung true ⟨2011, 3, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 7, 3⟩) = false := by decide +kernel

/-- § 89 Abs 1 Satz 1: Versicherte und Angehörige haben jährlich Anspruch auf eine Vorsorge(Gesunden)untersuchung;
    `schonGemacht` zählt die im Zeitraum schon gemachten.
    @key p89/abs1/satz1 -/
def vorsorgeuntersuchung (versichertOderAngehoerig : Wertung) (schonGemacht : Nat) : Wertung :=
  und versichertOderAngehoerig (ofBool (decide (schonGemacht = 0)))

/-- Für die Untersuchungen der §§ 88, 89 und 89a fällt kein Kostenanteil an (§ 86 Abs 5 lit a). -/
theorem gsvg_vorsorge_ohne_anteil :
    vorsorgeuntersuchung ja 0 = ja ∧ vorsorgeuntersuchung ja 1 = nein ∧ vorsorgeuntersuchung nein 0 = nein ∧
    vorsorgeuntersuchung offen 0 = offen ∧
    KvAnspruch.befreit (fun g => if g = .vorsorgeOderMutterschaft then ja else nein) nein = ja := by decide

/-! ## § 89a: Volksgesundheit -/

/-- § 89a Abs 1 Satz 2: § 132c ASVG gilt entsprechend; insbesondere gibt es die Pandemieimpfung nur, solange die WHO eine
    Influenzapandemie ausgerufen hat.
    @key p89a/abs1/satz2 -/
def massnahmeVerfuegbar (m : ASVG.Vorsorge132.Volksgesundheit) (whoPandemie : Wertung) : Wertung :=
  ASVG.Vorsorge132.verfuegbar m whoPandemie

theorem gsvg_pandemie_nur_bei_who :
    massnahmeVerfuegbar .pandemieImpfung nein = nein ∧ massnahmeVerfuegbar .pandemieImpfung ja = ja ∧
    massnahmeVerfuegbar .humangenetisch nein = ja ∧ massnahmeVerfuegbar .fsmeImpfung offen = ja := by decide

/-! ## § 100: Festigung der Gesundheit -/

/-- Maßnahme nach § 100 Abs 2 (‚insbesondere‘). -/
inductive Festigung where
  /-- Landaufenthalt, Kurort (Z 1). -/
  | landaufenthaltOderKurort
  /-- Kuranstalt gegen drohende Krankheit oder Verschlimmerung (Z 2). -/
  | kuranstalt
  /-- Betriebshelfer (Z 4). -/
  | betriebshelfer
  deriving DecidableEq, Repr

/-- § 100 Abs 1 und 2: Der Träger ‚kann‘ gewähren: nie ein Anspruch. Der Betriebshelfer setzt besondere soziale
    Schutzbedürftigkeit voraus.
    @key p100/abs1
    @key p100/abs2/satz1
    @key p100/abs2/z1
    @key p100/abs2/z2/satz1
    @key p100/abs2/z2/lita
    @key p100/abs2/z2/litb
    @key p100/abs2/z4 -/
def festigung (art : Festigung) (finanziellVertretbar schutzbeduerftig : Wertung) : Wertung :=
  match art with
  | .betriebshelfer => if schutzbeduerftig = nein then nein else ASVG.RehaKur154a.kur finanziellVertretbar
  | _ => ASVG.RehaKur154a.kur finanziellVertretbar

theorem gsvg_festigung_nie_ja (a : Festigung) (f s : Wertung) : festigung a f s ≠ ja := by
  cases a <;> cases f <;> cases s <;> decide

theorem gsvg_festigung_grenzen :
    festigung .kuranstalt nein ja = nein ∧ festigung .kuranstalt ja nein = offen ∧
    festigung .landaufenthaltOderKurort offen ja = offen ∧
    festigung .betriebshelfer ja nein = nein ∧ festigung .betriebshelfer ja offen = offen ∧
    festigung .betriebshelfer nein ja = nein := by decide

/-- § 100 Abs 2 Z 3: Reisekosten nur in den Fällen der Z 1 und 2, nach der Satzung unter Bedachtnahme auf die
    wirtschaftlichen Verhältnisse.
    @key p100/abs2/z3 -/
def reisekostenFestigung (art : Festigung) : Wertung :=
  if art = .betriebshelfer then nein else offen

theorem gsvg_reisekosten_festigung :
    reisekostenFestigung .kuranstalt = offen ∧ reisekostenFestigung .landaufenthaltOderKurort = offen ∧
    reisekostenFestigung .betriebshelfer = nein := by decide

/-- § 100 Abs 3 Satz 1 mit § 99a Abs 7 Satz 2 bis 4: Zuzahlung für die zu Kassenrechnung untergebrachten Tage in Kurort oder
    Kuranstalt (Cent). Beim bloßen Zuschuss keine; bei besonderer sozialer Schutzbedürftigkeit nach Richtlinien weniger
    (`none`); über 28 Tage je Kalenderjahr offen (`none`), weil die Verweisung die 28-Tage-Grenze nicht nennt.
    @key p100/abs3/satz1 -/
def kurZuzahlung (jahr einkommenMonat bisherImJahr neu : Nat) (nurZuschuss schutzbeduerftig : Bool) : Option Nat :=
  if nurZuschuss then some 0
  else if schutzbeduerftig then none
  else if 28 < bisherImJahr + neu then none
  else ((ASVG.RehaKur154a.stufe jahr einkommenMonat).bind (ASVG.RehaKur154a.zuzahlungTag jahr)).map (· * neu)

/-- Beispiele 2027: 1.933 Euro Einkommen sind noch die erste Stufe (Richtsatz plus 581,38 Euro); 14 Tage kosten dort
    161,98 Euro. -/
theorem gsvg_kurzuzahlung_2027 :
    kurZuzahlung 2027 193295 0 14 false false = some 16198 ∧ kurZuzahlung 2027 193296 0 14 false false = some 27762 ∧
    kurZuzahlung 2027 300000 0 28 false false = some 78708 ∧ kurZuzahlung 2027 300000 0 29 false false = none ∧
    kurZuzahlung 2027 300000 14 15 false false = none ∧ kurZuzahlung 2027 300000 0 14 true false = some 0 ∧
    kurZuzahlung 2027 300000 0 14 false true = none ∧ kurZuzahlung 2025 100000 0 14 false false = some 14434 ∧
    kurZuzahlung 2028 100000 0 14 false false = none := by decide

/-! ## § 101: Krankheitsverhütung -/

/-- Art der Maßnahme nach § 101 Abs 1. -/
inductive Verhuetung where
  /-- Fürsorge, Bekämpfung der Volkskrankheiten, Gesundheitskompetenz (Z 1 bis 3, ‚insbesondere‘). -/
  | massnahme
  /-- Reisekosten (Z 4); `inFaellenDerZ1bis3`. -/
  | reisekosten (inFaellenDerZ1bis3 : Bool)
  deriving DecidableEq, Repr

/-- § 101 Abs 1: freiwillige Leistungen (‚können‘), kein Anspruch; Reisekosten nur in den Fällen der Z 1 bis 3.
    @key p101/abs1/satz1
    @key p101/abs1/z1
    @key p101/abs1/z2
    @key p101/abs1/z3
    @key p101/abs1/z4 -/
def freiwilligeLeistung : Verhuetung → Wertung
  | .massnahme => offen
  | .reisekosten b => if b then offen else nein

theorem gsvg_verhuetung_nie_ja (a : Verhuetung) : freiwilligeLeistung a ≠ ja := by
  cases a with
  | massnahme => decide
  | reisekosten b => cases b <;> decide

theorem gsvg_verhuetung_reisekosten :
    freiwilligeLeistung (.reisekosten false) = nein ∧ freiwilligeLeistung (.reisekosten true) = offen ∧
    freiwilligeLeistung .massnahme = offen := by decide

end AustrianLawLean.GSVG.KvVorsorge
