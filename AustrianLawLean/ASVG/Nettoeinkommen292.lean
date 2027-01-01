import AustrianLawLean.ASVG.Richtsatz293
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Nettoeinkommen für die Ausgleichszulage (§ 292 Abs 3 bis 13 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 292 (`NOR40270819`). Die
Beträge 2026 stehen in den Anmerkungen 1 bis 3 (BGBl. II Nr. 263/2025), die für 2027 in BGBl. II Nr. 386/2026 (Art. 1, Z 55 bis 57
der Liste zum ASVG). Andere Jahre: `none`.

Zitate:
* **§ 292 Abs 3 ASVG:** „die Summe sämtlicher Einkünfte in Geld oder Geldeswert nach Ausgleich mit Verlusten und vermindert um die
  gesetzlich geregelten Abzüge.“
* **§ 292 Abs 4 lit c ASVG:** „nur in der Höhe des 29,07 € übersteigenden Betrages;“
* **§ 292 Abs 4 lit d ASVG:** „Einkünfte, die wegen des besonderen körperlichen Zustandes gewährt werden (Pflegegeld, Blindenzulagen,
  Schwerstbeschädigtenzulagen, Zuschüsse zu den Kosten für Diätverpflegung und dergleichen);“
* **§ 292 Abs 4 lit p ASVG:** „wenn diese den Betrag von 50 € (Anm. 3) jährlich nicht übersteigen“
* **§ 292 Abs 5 ASVG:** „sind 70 vH des Versicherungswertes (§ 23 des Bauern-Sozialversicherungsgesetzes) dieses Betriebes zugrunde zu
  legen.“
* **§ 292 Abs 8 ASVG:** „sofern die Übergabe (Verpachtung, Überlassung) nicht mehr als zehn Jahre, gerechnet vom Stichtag, zurückliegt.“
  „ein Betrag von 7,5% des jeweiligen Richtsatzes“
* **§ 292 Abs 9 ASVG:** „so hat eine Ermittlung des Einkommens des bisherigen Eigentümers (Verpächters) zu unterbleiben“
* **§ 292 Abs 12 ASVG:** „Einheitswerte aus der Zeit vor dem 1. Jänner 1983 sind mit dem Faktor 1,1575 zu vervielfachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz, ‚ASVG §292‘: 128 Treffer, die ersten 50 gelesen; VwGH und VfGH nicht abgefragt).
* **OGH RS0085360** (`ECLI:AT:OGH0002:1991:RS0085360`): »Die Aufzählung in § 292 Abs 4 ASVG ist mit Ausnahme des Klammerausdrucks in
  lit d taxativ.«
* **OGH RS0085296** (`ECLI:AT:OGH0002:1988:RS0085296`): Alle nicht in Abs 4 aufgezählten Einkünfte sind zu berücksichtigen.
* **OGH RS0128972** (`ECLI:AT:OGH0002:2013:RS0128972`): Der Begriff des Abs 3 gilt auch für das Einkommen des Ehegatten.
* **OGH RS0085274** (`ECLI:AT:OGH0002:1989:RS0085274`): Verluste aus einzelnen Einkunftsarten sind in der Regel einzubeziehen.
* **OGH RS0085101** (`ECLI:AT:OGH0002:1992:RS0085101`): Vermögen ohne Ertrag zählt nicht; nur tatsächlich bezogene Einkünfte vermindern
  den Anspruch.
* **OGH RS0085238** (`ECLI:AT:OGH0002:1989:RS0085238`): Ein Verzicht ist nur beachtlich, wenn er in der Unmöglichkeit oder Unzumutbarkeit
  der Erfüllung durch den Verpflichteten begründet ist.
* **OGH RS0085390** (`ECLI:AT:OGH0002:1996:RS0085390`): Sozialhilfe (lit f) sind nur die Leistungen der öffentlichen Sozialhilfeträger,
  freie Wohlfahrtspflege nur die der anderen Träger.
* **OGH RS0085109** (`ECLI:AT:OGH0002:1990:RS0085109`): Bei Selbständigen ist grundsätzlich vom steuerlichen Gewinn abzüglich der
  gesetzlichen Abzüge auszugehen.

## Spannungen

### § 292 Abs 4 lit d: ‚und dergleichen‘ lässt die Aufzählung offen, die übrigen nicht
**Art:** Höchstgericht

**Wortlaut:** Abs 4 zählt auf; lit d endet in Klammer mit „und dergleichen“.

**Rechtsprechung:** OGH RS0085360: »Die Aufzählung in § 292 Abs 4 ASVG ist mit Ausnahme des Klammerausdrucks in lit d taxativ.«

**Modell:** Jede Ausnahme ist ein eigener Fall von `Einkunftsart`; ob eine andere Leistung wegen des körperlichen Zustands gewährt wird,
ist die Einordnung des Aufrufers (Fall ‚koerperlich‘). Was nirgends passt, zählt.

## Befunde

* **Pflegegeld zählt nicht, Miete zählt (`asvg_pflegegeld_nicht_miete_schon`):** Pflegegeld und Familienbeihilfe bleiben außer Betracht,
  Mieteinnahmen nicht: sie sind keine Ausnahme des Abs 4.
* **Zinsen ganz oder gar nicht (`asvg_zinsen_schwelle`):** Bis 82 Euro Zinsen nach Kapitalertragsteuer im Jahr 2027 zählt nichts, ab
  82,01 Euro zählt der ganze Betrag.

## Annahmen und Lesarten

* Beträge in Cent je Monat, nur die Schwellen der lit p im Jahr. Die Rundung in Abs 3 Satz 3, Abs 5 und Abs 8 ist kaufmännisch.
* lit c: Kinderzuschüsse aus der Pensionsversicherung ohne Richtsatzerhöhung bleiben ganz außer Betracht; mit Erhöhung nur der Teil über
  29,07 Euro, sodass bis 29,07 Euro als Einkommen zählen.
* lit i: ‚ein Drittel‘ der Beschädigten- und Witwenrenten nach dem Heeresversorgungsgesetz bleibt außer Betracht (abgerundet).
* Abs 8: Die Zuordnung zu Z 1 oder Z 2 (Richtsatz allein oder Paar) folgt der Frage, ob die Person allein oder mit Ehegatten lebt oder
  eine Hinterbliebenenpension hat; das liegt beim Aufrufer (`Pensionsart`).
* Abs 9: ‚dem Ausgleichszulagenwerber nicht zugerechnet‘ ist eine Wertung.

## Mutation

Gleichwertig: die Grenze 4 400 bei `freieStationHinterbliebene` und der Vergleich mit der Schwelle bei `uebergabeEinkommen` (an der
Grenze ergibt die Verhältnisrechnung den vollen Betrag), die Reihenfolge in `Wertung.oder`, und der Rundungszuschlag um eins nach
oben bei `einheitswertAufgewertet` und `uebergabeEinkommen` (die Produkte sind Vielfache von 25).
Überlebende, die nur die Reihenfolge der Konjunktionsglieder vertauschen oder an nicht erreichbaren Grenzen liegen, sind gleichwertig.

## Nicht modelliert

* Die Bewertung einzelner Sachbezüge nach Lohnsteuerrecht (Abs 3 Satz 2 erster Halbsatz): Eingabe des Geldwerts; nur die freie Station.
* Die Höhe des Versicherungswerts (§ 23 BSVG) und der maßgebliche Einheitswert (Abs 12 Satz 1) sind Eingaben.
* @nicht-modelliert 10008147/p292/abs5/satz2: Ausschluss des § 23 Abs 10 BSVG bei der Ermittlung des Versicherungswerts, der Eingabe ist.
* @nicht-modelliert 10008147/p292/abs5/satz4: Vermerk über die Aufhebung des Abs 6.
* @nicht-modelliert 10008147/p292/abs12/satz1: Begriffsbestimmung des maßgeblichen Einheitswerts, der Eingabe ist.
* @nicht-modelliert 10008147/p292/abs14/satz3: Anmerkung mit den Beträgen; die Beträge stehen in `freieStation`, `lehrlingsFreibetrag` und
  `zinsSchwelle`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 292 Abs 3 bis 13 ASVG, OGH RS0085360, RS0085296, RS0085238 | `asvg_pflegegeld_nicht_miete_schon`, `asvg_zinsen_schwelle`, `asvg_uebergabe_zehn_jahre`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Nettoeinkommen292

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-- § 292 Abs 3 Satz 2 und Abs 14 Anmerkung 1: Wert der vollen freien Station in Cent je Monat.
    @key 10008147/p292/abs3/satz2 -/
def freieStation : Nat → Option Nat
  | 2026 => some 38643
  | 2027 => some 39957
  | _ => none

/-- § 292 Abs 3 Satz 3 (letzter Halbsatz: gilt entsprechend für sonstige Sachbezüge; `wert` ist dann deren Geldwert): Bei Hinterbliebenenpension, wenn beim Verstorbenen Abs 8 galt (oder gegolten hätte), die
    hinterbliebene Person nicht (Mit-)Eigentümer war und der Einheitswert unter 4 400 Euro liegt, im Verhältnis des Einheitswerts
    zu 4 400 Euro, auf Cent gerundet.
    @key 10008147/p292/abs3/satz3 -/
def freieStationHinterbliebene (wert einheitswertEuro : Nat) (hinterbliebenenpension abs8BeimVerstorbenen
    warEigentuemer : Bool) : Nat :=
  if hinterbliebenenpension && abs8BeimVerstorbenen && !warEigentuemer && decide (einheitswertEuro < 4400) then
    (wert * einheitswertEuro + 2200) / 4400
  else wert

theorem asvg_freie_station :
    freieStation 2027 = some 39957 ∧ freieStation 2026 = some 38643 ∧ freieStation 2028 = none ∧
    freieStationHinterbliebene 39957 2200 true true false = 19979 ∧
    freieStationHinterbliebene 39957 4399 true true false = 39948 ∧
    freieStationHinterbliebene 39957 4400 true true false = 39957 ∧
    freieStationHinterbliebene 39957 2200 true true true = 39957 ∧
    freieStationHinterbliebene 39957 2200 false true false = 39957 ∧
    freieStationHinterbliebene 39957 2200 true false false = 39957 := by decide

/-- § 292 Abs 4 lit h: Freibetrag von der Lehrlingsentschädigung in Cent je Monat. -/
def lehrlingsFreibetrag : Nat → Option Nat
  | 2026 => some 29843
  | 2027 => some 31216
  | _ => none

/-- § 292 Abs 4 lit p: Jahresschwelle für Zins- und Kapitalerträge nach Kapitalertragsteuer in Cent. -/
def zinsSchwelle : Nat → Option Nat
  | 2026 => some 7800
  | 2027 => some 8200
  | _ => none

/-- Die Einkünfte, nach den Ausnahmen des § 292 Abs 4 geordnet; was keine Ausnahme ist, ist `sonstige`. -/
inductive Einkunftsart where
  /-- Nicht in Abs 4 genannt, etwa Lohn, Pacht, Miete, Betriebsgewinn: zählt. -/
  | sonstige
  /-- lit a: Wohnbeihilfen und Mietzinsbeihilfen von Bund, Ländern oder Gemeinden. -/
  | wohnbeihilfe
  /-- lit b: Familienbeihilfe, Studien- und Schülerbeihilfe. -/
  | familienUndStudienbeihilfe
  /-- lit c: Kinderzuschüsse (nicht aus der Pensionsversicherung) und Sonderzahlungen aus der Sozialversicherung. -/
  | sonderzahlung
  /-- lit c: Kinderzuschuss aus der Pensionsversicherung; `richtsatzErhoeht`: ob das Kind den Richtsatz erhöht. -/
  | kinderzuschussPension (richtsatzErhoeht : Bool)
  /-- lit d: wegen des besonderen körperlichen Zustandes, etwa Pflegegeld. -/
  | koerperlich
  /-- lit e: privater Unterhalt, den § 294 berücksichtigt. -/
  | unterhaltNach294
  /-- lit f: Sozialhilfe öffentlicher Träger und Leistungen freier Wohlfahrtspflege. -/
  | sozialhilfe
  /-- lit g: einmalige Unterstützungen der Vertretungen, Gewerkschafts-, Betriebsratsunterstützungen, Gnadenpensionen. -/
  | unterstuetzung
  /-- lit h: Lehrlingsentschädigung. -/
  | lehrling
  /-- lit i: Grund- und Elternrenten (KOVG, Opferfürsorge), Elternrenten (HVG), ausländische Renten aus Kampf gegen den
      Nationalsozialismus. -/
  | grundUndElternrente
  /-- lit i: Beschädigten- und Witwenrenten nach dem Heeresversorgungsgesetz: ein Drittel bleibt außer Betracht. -/
  | heeresBeschaedigtenrente
  /-- lit k: österreichisch-deutscher Finanz- und Ausgleichsvertrag. -/
  | finanzvertrag
  /-- lit l: Leistungen aus übergebenem Betrieb, wenn Abs 8 oder 9 gilt (`abs8Oder9`). -/
  | ausgedinge (abs8Oder9 : Bool)
  /-- lit m: Hilfeleistungen für Verbrechensopfer. -/
  | verbrechensopfer
  /-- lit n: Kinderbetreuungsgeld. -/
  | kinderbetreuungsgeld
  /-- lit o: Versehrtenrente, Versehrtengeld, Integritätsabgeltung. -/
  | versehrtenrente
  /-- lit p: Zins- und Kapitalerträge nach KESt; `jahresbetrag` in Cent. -/
  | kapitalertrag (jahresbetrag : Nat)
  /-- lit r: Taschengeld nach dem Freiwilligengesetz. -/
  | freiwilligenTaschengeld
  /-- lit s: Ausgleichszulagen- und Pensionsbonus (§ 299a). -/
  | pensionsbonus
  /-- lit t: SV-Rückerstattung nach § 33 Abs 8 Z 3 EStG. -/
  | svRueckerstattung
  deriving DecidableEq, Repr

/-- § 292 Abs 4: Was von einem Einkunftsposten `betrag` (Cent je Monat) als Einkommen zählt; `none`, wenn die Schwelle des
    Jahres nicht belegt ist.
    @key 10008147/p292/abs4/satz1
    @key 10008147/p292/abs4/lita
    @key 10008147/p292/abs4/litb
    @key 10008147/p292/abs4/litc
    @key 10008147/p292/abs4/litd
    @key 10008147/p292/abs4/litf
    @key 10008147/p292/abs4/litg
    @key 10008147/p292/abs4/lith
    @key 10008147/p292/abs4/liti
    @key 10008147/p292/abs4/litk
    @key 10008147/p292/abs4/litl
    @key 10008147/p292/abs4/litm
    @key 10008147/p292/abs4/litn
    @key 10008147/p292/abs4/lito
    @key 10008147/p292/abs4/litp
    @key 10008147/p292/abs4/litr
    @key 10008147/p292/abs4/lits
    @key 10008147/p292/abs4/litt -/
def angerechnet (jahr : Nat) (art : Einkunftsart) (betrag : Nat) : Option Nat :=
  match art with
  | .sonstige => some betrag
  | .wohnbeihilfe => some 0
  | .familienUndStudienbeihilfe => some 0
  | .sonderzahlung => some 0
  | .kinderzuschussPension false => some 0
  | .kinderzuschussPension true => some (min betrag 2907)
  | .koerperlich => some 0
  | .unterhaltNach294 => some 0
  | .sozialhilfe => some 0
  | .unterstuetzung => some 0
  | .lehrling => (lehrlingsFreibetrag jahr).map (betrag - ·)
  | .grundUndElternrente => some 0
  | .heeresBeschaedigtenrente => some (betrag - betrag / 3)
  | .finanzvertrag => some 0
  | .ausgedinge abs8Oder9 => some (if abs8Oder9 then 0 else betrag)
  | .verbrechensopfer => some 0
  | .kinderbetreuungsgeld => some 0
  | .versehrtenrente => some 0
  | .kapitalertrag j => if j < betrag then none else (zinsSchwelle jahr).map (fun s => if j ≤ s then 0 else betrag)
  | .freiwilligenTaschengeld => some 0
  | .pensionsbonus => some 0
  | .svRueckerstattung => some 0

/-- Ein Posten: Art und Betrag in Cent je Monat. -/
structure Posten where
  art : Einkunftsart
  betrag : Nat
  deriving DecidableEq, Repr

/-- Summe der angerechneten Posten; `none`, wenn einer nicht bewertbar ist. -/
def summeAngerechnet (jahr : Nat) : List Posten → Option Nat
  | [] => some 0
  | p :: ps =>
    match angerechnet jahr p.art p.betrag, summeAngerechnet jahr ps with
    | some a, some s => some (a + s)
    | _, _ => none

/-- § 292 Abs 3 Satz 1: Nettoeinkommen: angerechnete Einkünfte (Geld oder Geldeswert) nach Ausgleich mit Verlusten und
    vermindert um die gesetzlichen Abzüge; kein Vermögen ohne Ertrag (RS0085101). Unter null gibt es kein Einkommen.
    @key 10008147/p292/abs3/satz1 -/
def nettoeinkommen (jahr : Nat) (posten : List Posten) (verluste abzuege : Nat) : Option Nat :=
  (summeAngerechnet jahr posten).map (fun s => s - verluste - abzuege)

/-- Befund: Pflegegeld und Familienbeihilfe zählen nicht, Mieteinnahmen schon. -/
theorem asvg_pflegegeld_nicht_miete_schon :
    nettoeinkommen 2027 [⟨.koerperlich, 60000⟩, ⟨.familienUndStudienbeihilfe, 30000⟩, ⟨.sonstige, 40000⟩] 0 0 = some 40000 ∧
    angerechnet 2027 .sonstige 40000 = some 40000 ∧ angerechnet 2027 .koerperlich 60000 = some 0 ∧
    angerechnet 2027 .wohnbeihilfe 10000 = some 0 ∧ angerechnet 2027 .sozialhilfe 10000 = some 0 := by decide

theorem asvg_ausnahmen_faelle :
    angerechnet 2027 (.kinderzuschussPension false) 5000 = some 0 ∧ angerechnet 2027 (.kinderzuschussPension true) 5000 = some 2907 ∧
    angerechnet 2027 (.kinderzuschussPension true) 2000 = some 2000 ∧ angerechnet 2027 .lehrling 100000 = some 68784 ∧
    angerechnet 2027 .lehrling 31216 = some 0 ∧ angerechnet 2026 .lehrling 100000 = some 70157 ∧
    angerechnet 2028 .lehrling 100000 = none ∧ angerechnet 2027 .heeresBeschaedigtenrente 30001 = some 20001 ∧
    angerechnet 2027 (.ausgedinge true) 20000 = some 0 ∧ angerechnet 2027 (.ausgedinge false) 20000 = some 20000 ∧
    angerechnet 2027 .versehrtenrente 9000 = some 0 ∧ angerechnet 2027 .unterhaltNach294 9000 = some 0 ∧
    angerechnet 2027 .unterstuetzung 9000 = some 0 ∧ angerechnet 2027 .grundUndElternrente 9000 = some 0 ∧
    angerechnet 2027 .finanzvertrag 9000 = some 0 ∧ angerechnet 2027 .verbrechensopfer 9000 = some 0 ∧
    angerechnet 2027 .kinderbetreuungsgeld 9000 = some 0 ∧ angerechnet 2027 .sonderzahlung 9000 = some 0 ∧
    angerechnet 2027 .freiwilligenTaschengeld 9000 = some 0 ∧ angerechnet 2027 .pensionsbonus 9000 = some 0 ∧
    angerechnet 2027 .svRueckerstattung 9000 = some 0 := by decide

/-- Befund: Zinsen bis 82 Euro im Jahr (2027; 2026: 78 Euro) zählen gar nicht, ein Cent mehr, und sie zählen ganz. -/
theorem asvg_zinsen_schwelle :
    angerechnet 2027 (.kapitalertrag 8200) 683 = some 0 ∧ angerechnet 2027 (.kapitalertrag 683) 683 = some 0 ∧
    angerechnet 2027 (.kapitalertrag 682) 683 = none ∧ angerechnet 2027 (.kapitalertrag 8201) 683 = some 683 ∧
    angerechnet 2026 (.kapitalertrag 7800) 650 = some 0 ∧ angerechnet 2026 (.kapitalertrag 7801) 650 = some 650 ∧
    angerechnet 2028 (.kapitalertrag 1) 0 = none := by decide

theorem asvg_verluste_und_abzuege :
    nettoeinkommen 2027 [⟨.sonstige, 100000⟩, ⟨.sonstige, 20000⟩] 30000 10000 = some 80000 ∧
    nettoeinkommen 2027 [⟨.sonstige, 10000⟩] 30000 0 = some 0 ∧
    nettoeinkommen 2028 [⟨.lehrling, 10000⟩] 0 0 = none ∧ nettoeinkommen 2028 [] 0 0 = some 0 := by decide

/-- RS0085238: Ein Verzicht auf einen Anspruch bleibt nur beachtlich, wenn die Erfüllung unmöglich oder unzumutbar war; sonst wird
    der entgangene Betrag angerechnet. -/
def verzichtBeachtlich (unmoeglich unzumutbar : Wertung) : Wertung := Wertung.oder unmoeglich unzumutbar

/-- Angerechneter Betrag eines Verzichts; `none`, solange offen ist, ob er beachtlich ist. -/
def verzichtAnrechnung (unmoeglich unzumutbar : Wertung) (entgangen : Nat) : Option Nat :=
  match verzichtBeachtlich unmoeglich unzumutbar with
  | ja => some 0
  | nein => some entgangen
  | offen => none

theorem asvg_verzicht :
    verzichtAnrechnung nein nein 5000 = some 5000 ∧ verzichtAnrechnung ja nein 5000 = some 0 ∧
    verzichtAnrechnung nein ja 5000 = some 0 ∧ verzichtAnrechnung offen nein 5000 = none ∧
    verzichtAnrechnung offen ja 5000 = some 0 := by decide

/-- § 292 Abs 5 und 7: Monatliches Nettoeinkommen aus Land- und Forstwirtschaft: 70 vH des Versicherungswerts (§ 23 BSVG),
    auf Cent gerundet, bei mehreren Bewirtschaftern nur der eigene Anteil (`anteil`/`ganz`); `none` bei unmöglichem Anteil.
    @key 10008147/p292/abs5/satz1
    @key 10008147/p292/abs5/satz3
    @key 10008147/p292/abs7 -/
def landwirtschaftEinkommen (versicherungswertCent anteil ganz : Nat) : Option Nat :=
  if ganz = 0 ∨ ganz < anteil then none
  else some ((versicherungswertCent * 70 * anteil + 50 * ganz) / (100 * ganz))

theorem asvg_landwirtschaft :
    landwirtschaftEinkommen 100000 1 1 = some 70000 ∧ landwirtschaftEinkommen 100000 1 2 = some 35000 ∧
    landwirtschaftEinkommen 101 1 1 = some 71 ∧ landwirtschaftEinkommen 100000 0 2 = some 0 ∧
    landwirtschaftEinkommen 100000 3 2 = none ∧ landwirtschaftEinkommen 100000 0 0 = none := by decide

/-- § 292 Abs 12 Satz 2: Einheitswerte aus der Zeit vor 1983 mal 1,1575 (in Cent, kaufmännisch).
    @key 10008147/p292/abs12/satz2 -/
def einheitswertAufgewertet (cent : Nat) (vor1983 : Bool) : Nat :=
  if vor1983 then (cent * 11575 + 5000) / 10000 else cent

theorem asvg_einheitswert_faktor :
    einheitswertAufgewertet 400000 true = 463000 ∧ einheitswertAufgewertet 400000 false = 400000 := by decide

/-- § 292 Abs 11: Einheitswert eines Monats: eigener Wert zuzüglich verpachteter, ohne zugepachtete Flächen.
    @key 10008147/p292/abs11 -/
def monatsEinheitswert (eigen verpachtet zugepachtet : Nat) : Option Nat :=
  if eigen + verpachtet < zugepachtet then none else some (eigen + verpachtet - zugepachtet)

/-- § 292 Abs 10: Durchschnittlicher Einheitswert: Summe der Monatswerte der letzten 120 Monate vor dem Stichtag durch die Zahl der
    Monate, in denen noch nicht (ganz) übergeben war; `none` ohne solche Monate.
    @key 10008147/p292/abs10 -/
def durchschnittEinheitswert (summeMonatswerte monateNichtUebergeben : Nat) : Option Nat :=
  if monateNichtUebergeben = 0 then none else some ((summeMonatswerte + monateNichtUebergeben / 2) / monateNichtUebergeben)

theorem asvg_einheitswert_durchschnitt :
    monatsEinheitswert 500000 20000 30000 = some 490000 ∧ monatsEinheitswert 10 5 16 = none ∧
    monatsEinheitswert 10 5 15 = some 0 ∧ durchschnittEinheitswert 60000000 120 = some 500000 ∧
    durchschnittEinheitswert 10 4 = some 3 ∧ durchschnittEinheitswert 10 0 = none := by decide

/-- § 292 Abs 13: Nach § 100 Abs 2 erster Satz (bzw. bei Hinterbliebenen, die Eigentümer des übergebenen Betriebs waren) bleibt
    der Stichtag der erloschenen Pension maßgebend.
    @key 10008147/p292/abs13/satz1
    @key 10008147/p292/abs13/satz2 -/
def massgebenderStichtag (neuer erloschener : Nat) (fallNach100Abs2 hinterbliebenenpension warEigentuemer : Bool) : Nat :=
  if fallNach100Abs2 || (hinterbliebenenpension && warEigentuemer) then erloschener else neuer

theorem asvg_stichtag_erloschen :
    massgebenderStichtag 2 1 true false false = 1 ∧ massgebenderStichtag 2 1 false true true = 1 ∧
    massgebenderStichtag 2 1 false true false = 2 ∧ massgebenderStichtag 2 1 false false true = 2 := by decide

/-- § 292 Abs 8 Satz 2: Welcher Einheitswert gilt: bei Übergabe vor dem Stichtag der Durchschnitt, sonst der Wert im
    Zeitpunkt der Übergabe.
    @key 10008147/p292/abs8/satz2 -/
def einheitswertAbs8 (vorStichtag : Bool) (durchschnitt beiUebergabe : Nat) : Nat :=
  if vorStichtag then durchschnitt else beiUebergabe

/-- Was Abs 8 und 9 für den bisherigen Eigentümer oder Verpächter ergeben. -/
inductive Abs8 where
  /-- Die Übergabe liegt mehr als zehn Jahre vor dem Stichtag: Abs 8 gilt nicht, die tatsächlichen Leistungen zählen. -/
  | nicht
  /-- Abs 9: Keine Ermittlung des Einkommens. -/
  | unterbleibt
  /-- Abs 8: monatliches Einkommen in Cent. -/
  | pauschal (cent : Nat)
  /-- Ob die Ausgedingsleistung dem Werber zuzurechnen ist, ist nicht beurteilt. -/
  | offenBleibt
  deriving DecidableEq, Repr

/-- § 292 Abs 8 Satz 3 mit Schlussteil und Abs 9: `einheitswert` in Euro, `monateVorStichtag` seit der Übergabe (0, wenn nach
    dem Stichtag), `alleinstehend`: Person nach Z 1 oder allein lebend (Schwelle 3 900 Euro, Richtsatz bb) statt mit Ehegatten
    im Haushalt (5 600 Euro, Richtsatz aa); `ausgeschlossen`: Ausgedingsleistungen aus Gründen ausgeschlossen, die der
    Werber nicht beeinflussen konnte; `zugerechnet`: ob ihm die Unterlassung trotzdem zuzurechnen ist. `richtsatz` ist der
    jeweilige Richtsatz in Cent. Die 7,5 vH sind bei kleinerem Einheitswert anteilig, je auf Cent gerundet. Das Ergebnis gilt
    für den ganzen Betrieb; bei mehreren Eigentümern folgt `uebergabeAnteil`.
    @key 10008147/p292/abs8/satz1
    @key 10008147/p292/abs8/satz3
    @key 10008147/p292/abs8/z1
    @key 10008147/p292/abs8/z2
    @key 10008147/p292/abs8/s1/satz1
    @key 10008147/p292/abs8/s1/satz2
    @key 10008147/p292/abs9 -/
def uebergabeEinkommen (uebergabe stichtag : Grundlagen.Datum) (einheitswert : Nat) (alleinstehend : Bool) (richtsatzCent : Nat)
    (ausgeschlossen : Bool) (zugerechnet : Wertung) : Abs8 :=
  if !Grundlagen.Datum.le stichtag (Grundlagen.Datum.plusJahre uebergabe 10) then .nicht
  else
    let voll := (richtsatzCent * 75 + 500) / 1000
    let schwelle := if alleinstehend then 3900 else 5600
    let betrag := if schwelle ≤ einheitswert then voll else (voll * einheitswert + schwelle / 2) / schwelle
    if ausgeschlossen then
      match zugerechnet with
      | ja => .pauschal betrag
      | nein => .unterbleibt
      | offen => .offenBleibt
    else .pauschal betrag

/-- § 292 Abs 8 Schlussteil letzter Satz mit Abs 7: Bei mehreren Eigentümern zählt vom pauschalen Betrag nur der eigene Anteil
    (`anteil`/`ganz`), erst nach Abs 8 gedeckelt, dann geteilt (RS0085946, RS0109053 zu § 140 Abs 7 BSVG), kaufmännisch auf Cent
    gerundet; `none` bei unmöglichem Anteil.
    @key 10008147/p292/abs7
    @key 10008147/p292/abs8/s1/satz2 -/
def uebergabeAnteil (ganzerBetrieb : Abs8) (anteil ganz : Nat) : Option Abs8 :=
  if ganz = 0 ∨ ganz < anteil then none
  else match ganzerBetrieb with
    | .pauschal c => some (.pauschal ((c * anteil + ganz / 2) / ganz))
    | e => some e

theorem asvg_uebergabe_anteil :
    uebergabeAnteil (.pauschal 10137) 1 1 = some (.pauschal 10137) ∧ uebergabeAnteil (.pauschal 10137) 1 2 = some (.pauschal 5069) ∧
    uebergabeAnteil (.pauschal 10137) 2 3 = some (.pauschal 6758) ∧ uebergabeAnteil (.pauschal 10137) 2 1 = none ∧
    uebergabeAnteil (.pauschal 10137) 0 0 = none ∧ uebergabeAnteil .unterbleibt 1 2 = some .unterbleibt := by decide

/-- § 292 Abs 8 Z 1 und 2: der Richtsatz, von dem 7,5 vH gerechnet werden. -/
def richtsatzAbs8 (jahr : Nat) (alleinstehend : Bool) : Option Nat :=
  Richtsatz293.grundrichtsatz jahr (.eigene (!alleinstehend))

/-- Befund: Übergabe zählt nur zehn Jahre lang (auf den Tag genau, gerechnet vom Stichtag); 2027 sind es bei Alleinstehenden ab 3 900 Euro
    Einheitswert 101,37 Euro im Monat (7,5 vH von 1 351,57 Euro), darunter anteilig. -/
theorem asvg_uebergabe_zehn_jahre :
    richtsatzAbs8 2027 true = some 135157 ∧ richtsatzAbs8 2027 false = some 213224 ∧
    uebergabeEinkommen ⟨2017, 1, 1⟩ ⟨2027, 1, 1⟩ 3900 true 135157 false nein = .pauschal 10137 ∧
    uebergabeEinkommen ⟨2016, 12, 31⟩ ⟨2027, 1, 1⟩ 3900 true 135157 false nein = .nicht ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 1950 true 135157 false nein = .pauschal 5069 ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5600 false 213224 false nein = .pauschal 15992 ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5599 false 213224 false nein = .pauschal 15989 ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5000 true 135157 false nein = .pauschal 10137 := by decide

theorem asvg_ausgedinge_unterbleibt :
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5000 true 135157 true nein = .unterbleibt ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5000 true 135157 true ja = .pauschal 10137 ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5000 true 135157 true offen = .offenBleibt ∧
    uebergabeEinkommen ⟨2016, 12, 31⟩ ⟨2027, 1, 1⟩ 5000 true 135157 true nein = .nicht ∧
    einheitswertAbs8 true 1 2 = 1 ∧ einheitswertAbs8 false 1 2 = 2 := by decide

/-- Halbe Cent werden aufgerundet, weniger als halbe nicht. -/
theorem asvg_rundung_292 :
    freieStationHinterbliebene 2199 1 true true false = 0 ∧ landwirtschaftEinkommen 5 1 1 = some 4 ∧
    landwirtschaftEinkommen 7 1 10 = some 0 ∧ landwirtschaftEinkommen 8 1 10 = some 1 ∧
    landwirtschaftEinkommen 100000 2 4 = some 35000 ∧ einheitswertAufgewertet 200 true = 232 ∧ freieStationHinterbliebene 10000 2200 true true false = 5000 ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 3900 true 20 false nein = .pauschal 2 := by decide

end AustrianLawLean.ASVG.Nettoeinkommen292
