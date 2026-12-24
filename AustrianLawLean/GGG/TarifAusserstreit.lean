import AustrianLawLean.GGG.TarifBetraege

/-!
# Tarifposten 12 und 12a: außerstreitige Verfahren (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Zitate:
* **TP 12 Anm 2a GGG:** „Wird der Antrag auf Scheidung der Ehe im Einvernehmen nach § 55a EheG während eines zwischen den Ehegatten
  anhängigen Rechtsstreits wegen Ehescheidung gestellt, so entfällt die Zahlungspflicht nach Tarifpost 12 lit. a Z 2, sofern
  zwischen der Einbringung der Scheidungsklage und jener des Scheidungsantrags nicht mehr als drei Jahre verstrichen sind.“
* **TP 12 Anm 3 GGG:** „Für die Vereinbarung nach § 55a Abs. 2 EheG ist – unabhängig davon, ob sie dem Gericht unterbreitet oder
  vor Gericht geschlossen wurde – neben der Gebühr nach Tarifpost 12 lit. a Z 2 eine weitere Pauschalgebühr von 312 Euro … zu
  entrichten. Ist Gegenstand der Vereinbarung die Übertragung des Eigentums an einer unbeweglichen Sache oder die Begründung
  sonstiger bücherlicher Rechte, so beträgt die Pauschalgebühr 468 Euro“.
* **TP 12 Anm 3a GGG:** „Verfahren über die Scheidung einer Ehe nach § 55a EheG und Vereinbarungen nach § 55a Abs. 2 EheG sind auf
  Antrag für diejenige Partei gebührenfrei, deren Vermögen den Wert von 4 944 Euro … und deren jährliche Einkünfte 14 834 Euro …
  nicht übersteigen.“
* **TP 12 Anm 11 GGG:** „Gebührenfrei sind, soweit nicht ausdrücklich anders angeordnet: a) Verfahren nach dem UbG und dem HeimAufG,
  b) Verfahren nach dem Tuberkulosegesetz und dem Epidemiegesetz, c) Verfahren über die Abstammung (§§ 81 ff AußStrG), d) Verfahren
  über die Annahme minderjähriger Wahlkinder …“.
* **TP 12a GGG:** „a) für Rechtsmittelverfahren zweiter Instanz (Rekursverfahren) das Doppelte … b) für Rechtsmittelverfahren
  dritter Instanz (Revisionsrekursverfahren und Rekursverfahren) das Dreifache der für das Verfahren erster Instanz vorgesehenen
  Pauschalgebühren“.

## Befund

**Befund:** Die einvernehmliche Scheidung mit Vereinbarung kostet ohne Liegenschaft zusammen für beide 812 Euro
(`ggg32_tp12_scheidung_mit_vereinbarung`); wer wenig Vermögen und Einkommen hat, zahlt auf Antrag nichts.

## Lesarten

* lit h und i ('für jede weiteren begonnenen zwölf bzw. drei Monate'): Die Z 1 (erste Gebühr) ist aufgehoben; gezählt werden die
  begonnenen Perioden nach Ablauf von sechs bzw. fünf Monaten.
* TP 12 lit d: Der Hundertsatz wird auf den vollen Euro aufgerundet (§ 6), Mindest- und Höchstbetrag gelten danach.

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP12` beim VwGH 23 Treffer, die ersten 10 im Volltext gelesen.

* VwGH 4. November 2020, Ro 2020/16/0006: Die Entschädigung nach TP 12 lit d Z 2 fällt unter die außerstreitigen Verfahren; wer
  zahlt, richtet sich nach § 28.
* VwGH 28. März 2023, Ra 2022/16/0021 (zur Fassung vor der GGN 2014): Die Gebühr für den Kinderbeistand knüpft an den
  Bestellungsbeschluss und die daran anschließenden Zeiträume an; das Bestellungsverfahren ist gebührenrechtlich ein eigenes
  Verfahren.

## Nicht modelliert

* TP 12 Anm 5 letzter Satz (Gebühr statt Eingabengebühr bei Bestellung von Amts wegen) und Anm 8 (Rückerstattung bei Aufhebung der
  Bestellung); Anm 9 (aufgehoben).
* Welche Entscheidungen „über den Gegenstand“ (TP 12a Anm 1) gehen: Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifposten 12 und 12a | `ggg32_tp12_scheidung_mit_vereinbarung`

namespace AustrianLawLean.GGG.TarifAusserstreit

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- Die festen Verfahren nach TP 12 lit a bis c, e, f und j. -/
inductive Verfahren where
  /-- a Z 1: Aufteilung (§§ 81 bis 98 EheG). -/
  | aufteilung
  /-- a Z 2: Scheidung nach § 55a EheG. -/
  | einvernehmlicheScheidung
  /-- a Z 3: Anerkennung ausländischer Entscheidungen. -/
  | anerkennung
  /-- b Z 1, 3, 5 und 6: Ausstattung, Grenzberichtigung, Gemeinschaft, Abgeltung der Mitwirkung. -/
  | litB287
  /-- b Z 4, 7, 8 und c Z 1 bis 7 (Landpacht, Wohnungnahme, Volljährigenadoption, ECG, Todeserklärung, Kraftloserklärung,
      MRG, Tausch, Notweg, Erlag). -/
  | litBC87
  /-- e: Privatstiftungsgesetz. -/
  | privatstiftung
  /-- f Z 1: Schiedsrichter vor dem Gerichtshof. -/
  | schiedsrichterGerichtshof
  /-- f Z 2: vor dem OGH. -/
  | schiedsrichterOgh
  /-- j: sonstige Anträge. -/
  | sonstigerAntrag
  deriving DecidableEq, Repr

/-- @key 10002667/art1p32/lita/z1, art1p32/lita/z2, art1p32/lita/z3, art1p32/lite, art1p32/litf
    @key 10002667/art1p32/z11/s1, art1p32/z11/lith/satz2 -/
def betrag : Verfahren → Betrag
  | .aufteilung => ⟨35800, 44000, 46500⟩
  | .einvernehmlicheScheidung => ⟨31200, 38400, 40600⟩
  | .anerkennung => ⟨14300, 17600, 18600⟩
  | .litB287 => ⟨28700, 35300, 37300⟩
  | .litBC87 => ⟨8700, 10700, 11300⟩
  | .privatstiftung => ⟨47200, 58100, 61400⟩
  | .schiedsrichterGerichtshof => ⟨47200, 58100, 61400⟩
  | .schiedsrichterOgh => ⟨236500, 291000, 307600⟩
  | .sonstigerAntrag => ⟨27300, 33600, 35500⟩

/-- Antrag nach § 98 EheG (TP 12 Anm 2) oder einvernehmliche Scheidung während eines Scheidungsprozesses (Anm 2a). -/
structure Besonderheit where
  /-- Antrag nach § 98 EheG in einem Verfahren über die Scheidung nach § 55a. -/
  paragraph98ImScheidungsverfahren : Bool
  /-- Scheidungsklage anhängig und seit ihrer Einbringung bis zum Scheidungsantrag nicht mehr als drei Jahre. -/
  klageInnerhalbDreiJahren : Bool
  deriving DecidableEq, Repr

/-- Die Gebühr erster Instanz mit Anm 2 und 2a.
    @key 10002667/art1p32/t1/satz8, art1p32/t1/satz11 -/
def gebuehr (v : Verfahren) (b : Besonderheit) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if v = .aufteilung ∧ b.paragraph98ImScheidungsverfahren then some 0
  else if v = .einvernehmlicheScheidung ∧ b.klageInnerhalbDreiJahren then some 0
  else (betrag v).am tag

/-- Anm 3: die weitere Pauschalgebühr für die Vereinbarung nach § 55a Abs 2 EheG, mit Liegenschaft oder bücherlichem Recht höher.
    @key 10002667/art1p32/t1/satz9 -/
def vereinbarung (liegenschaftOderBuecherlich : Bool) (tag : Datum) : Option Nat :=
  if liegenschaftOderBuecherlich then (⟨46800, 57600, 60900⟩ : Betrag).am tag
  else (⟨31200, 38400, 40600⟩ : Betrag).am tag

/-- Anm 3a (eine eigene Befreiung, nicht die Verfahrenshilfe): gebührenfrei auf Antrag für die Partei mit Vermögen bis 4 944 Euro (6 083, 6 430) und jährlichen Einkünften bis
    14 834 Euro (18 251, 19 293).
    @key 10002667/art1p32/t1/satz10 -/
def einkommensschwachFrei (beantragt : Bool) (vermoegen einkuenfte : Nat) (tag : Datum) : Option Bool :=
  match (⟨494400, 608300, 643000⟩ : Betrag).am tag, (⟨1483400, 1825100, 1929300⟩ : Betrag).am tag with
  | some v, some e => some (beantragt && decide (vermoegen ≤ v) && decide (einkuenfte ≤ e))
  | _, _ => none

/-- Die Kosten der einvernehmlichen Scheidung für beide Gebühren zusammen: Antrag (TP 12 lit a Z 2) und Vereinbarung (Anm 3), ohne
    Befreiung; `mitVereinbarung`: nach § 55a Abs 2 wurde eine Vereinbarung unterbreitet oder geschlossen. -/
def scheidung (b : Besonderheit) (mitVereinbarung liegenschaft : Bool) (tag : Datum) : Option Nat :=
  match gebuehr .einvernehmlicheScheidung b tag, vereinbarung liegenschaft tag with
  | some a, some v => some (a + (if mitVereinbarung then v else 0))
  | _, _ => none

/-- Die Verfahren nach lit d: `z` = 1 (Umtauschverhältnis), 2 bis 4 (Entschädigung, WRG, Wertpapierbereinigung). -/
structure LitD where
  /-- Ziffer 1 (Überprüfung nach AktG, GesAusG, EU-UmgrG). -/
  ziffer1 : Bool
  /-- Betrifft eine börsenotierte Gesellschaft (nur Z 1, Anm 4). -/
  boersenotiert : Bool
  /-- Ermittelter oder verglichener Gesamt- oder Ersatzbetrag; `none`: keiner. -/
  betrag : Option Nat
  /-- Instanz: 1, 2 (Rekurs) oder 3 (Revisionsrekurs). -/
  instanz : Nat
  deriving DecidableEq, Repr

/-- TP 12 lit d mit Anm 4 und 6: 1,5 vH (1,6 im Rekurs, 1,7 im Revisionsrekurs), Mindestbetrag nur in Z 1 (10 000, börsenotiert
    20 000; im Rekurs 11 000 bzw. 22 000, im Revisionsrekurs 12 000 bzw. 24 000), Höchstbetrag 450 000 (480 000, 510 000).
    Ohne ermittelten Betrag: Z 1 der Mindestbetrag, Z 2 bis 4 143 (157, 191) Euro. Beträge nach den Fußnoten.
    @key 10002667/art1p32/litd -/
def litD (a : LitD) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn ∨ (a.instanz ≠ 1 ∧ a.instanz ≠ 2 ∧ a.instanz ≠ 3) then none
  else
    let i := a.instanz
    let mindest1 : Betrag := if i = 1 then ⟨1000000, 1230300, 1300500⟩ else if i = 2 then ⟨1100000, 1353400, 1430600⟩
      else ⟨1200000, 1476400, 1560700⟩
    let mindestB : Betrag := if i = 1 then ⟨2000000, 2460700, 2601100⟩ else if i = 2 then ⟨2200000, 2706800, 2861300⟩
      else ⟨2400000, 2952800, 3121300⟩
    let hoechst : Betrag := if i = 1 then ⟨45000000, 55365600, 58525500⟩ else if i = 2 then ⟨48000000, 59056700, 62427300⟩
      else ⟨51000000, 62747700, 66329000⟩
    let ohne : Betrag := if i = 1 then ⟨14300, 17600, 18600⟩ else if i = 2 then ⟨15700, 19300, 20400⟩ else ⟨19100, 23500, 24800⟩
    let satz := if i = 1 then 15 else if i = 2 then 16 else 17
    match (if a.boersenotiert then mindestB else mindest1).am tag, hoechst.am tag, ohne.am tag with
    | some m, some h, some o =>
      match a.betrag with
      | none => some (if a.ziffer1 then m else o)
      | some b => some (if a.ziffer1 then min (max (anteil b satz 1000) m) h else min (anteil b satz 1000) h)
    | _, _, _ => none

/-- Anm 4 und 10 sowie lit h und i: Zahl der Gebühren; `begonnenePerioden` nach Ablauf der ersten Frist, je Partei; mehrere Kinder
    oder mehrere Beistände und Besuchsmittler zählen nur einmal (Anm 10). `monate`: angefangene Monate seit Bestellung oder
    Beauftragung. -/
def begonnenePerioden (monate frist periode : Nat) : Nat := if monate ≤ frist then 0 else (monate - frist + periode - 1) / periode

/-- lit h (Kinderbeistand, nach 6 Monaten je 12 Monate 309 Euro) und lit i (Besuchsmittler, nach 5 Monaten je 3 Monate 236 Euro),
    je Partei.
    @key 10002667/art1p32/z2, art1p32/z3 -/
def beistandGebuehr (besuchsmittler : Bool) (monate : Nat) (tag : Datum) : Option Nat :=
  if besuchsmittler then ((⟨23600, 29000, 30700⟩ : Betrag).am tag).map (· * begonnenePerioden monate 5 3)
  else ((⟨30900, 38000, 40200⟩ : Betrag).am tag).map (· * begonnenePerioden monate 6 12)

/-- Anm 11: gebührenfreie Verfahren, „soweit nicht ausdrücklich anders angeordnet“. -/
inductive Frei where
  | ubgHeimAufG
  | tuberkuloseEpidemie
  | abstammung
  | adoptionMinderjaehrig
  | obsorgeKontaktrecht
  | haager
  | erwachsenenschutz
  | ehemuendigkeit
  deriving DecidableEq, Repr

/-- Anm 11: Die dort genannten Verfahren sind frei, soweit nicht ausdrücklich anders angeordnet; sonst gilt der Betrag der
    sonstigen Anträge (lit j).
    @key 10002667/art1p32/z11/lita, art1p32/z11/litb, art1p32/z11/litc, art1p32/z11/litd, art1p32/z11/lite, art1p32/z11/litf, art1p32/z11/litg, art1p32/z11/lith/satz1 -/
def gebuehrNachAnm11 (f : Option Frei) (ausdruecklichAndersAngeordnet : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if f.isSome && !ausdruecklichAndersAngeordnet then some 0
  else (betrag .sonstigerAntrag).am tag

/-- Anm 1: Neben der Pauschalgebühr nach TP 12 fallen keine weiteren Gerichtsgebühren an, ausgenommen (`ausgenommen`) die Gebühr
    für die Vereinbarung nach § 55a Abs 2 EheG, die Vergleichsgebühr nach Anm 3b und nach TP 1 Anm 2a. -/
def nebenTp12 (ausgenommen : Bool) (gebuehr : Nat) : Nat := if ausgenommen then gebuehr else 0

/-- Anm 3b: Für sonstige Vereinbarungen, die bei selbständiger Geltendmachung in ein anderes außerstreitiges Verfahren gehörten,
    kommt dessen Pauschal- oder Vergleichsgebühr dazu; die schon entrichtete wird nicht eingerechnet. -/
def gebuehrMitSonstigerVereinbarung (eigene andere : Nat) : Nat := eigene + andere

/-- TP 12a: Rekurs das Doppelte, Revisionsrekurs das Dreifache der erstinstanzlichen Gebühr (Anm 2: nach den bei Rechtsmittel-
    erhebung geltenden Bestimmungen); Zwischenentscheidungen nicht (Anm 1); nicht für TP 12 lit d.
    @key 10002667/art1p32/t1/satz12 -/
def rechtsmittel (dritte : Bool) (ersteInstanz : Verfahren) (b : Besonderheit) (zwischenentscheidung : Bool) (tag : Datum) :
    Option Nat :=
  if zwischenentscheidung then (if Datum.lt tag beginn then none else some 0)
  else (gebuehr ersteInstanz b tag).map (fun x => x * (if dritte then 3 else 2))

theorem ggg32_tp12_scheidung_mit_vereinbarung :
    scheidung ⟨false, false⟩ true false ⟨2026, 12, 24⟩ = some (40600 + 40600) ∧
    scheidung ⟨false, false⟩ true true ⟨2026, 12, 24⟩ = some (40600 + 60900) := by decide

example : (betrag .aufteilung).am ⟨2023, 8, 1⟩ = some 35800 := by decide
example : (betrag .aufteilung).am ⟨2025, 4, 1⟩ = some 44000 := by decide
example : (betrag .aufteilung).am ⟨2026, 12, 24⟩ = some 46500 := by decide
example : (betrag .einvernehmlicheScheidung).am ⟨2023, 8, 1⟩ = some 31200 := by decide
example : (betrag .einvernehmlicheScheidung).am ⟨2025, 4, 1⟩ = some 38400 := by decide
example : (betrag .einvernehmlicheScheidung).am ⟨2026, 12, 24⟩ = some 40600 := by decide
example : (betrag .anerkennung).am ⟨2023, 8, 1⟩ = some 14300 := by decide
example : (betrag .anerkennung).am ⟨2025, 4, 1⟩ = some 17600 := by decide
example : (betrag .anerkennung).am ⟨2026, 12, 24⟩ = some 18600 := by decide
example : (betrag .litB287).am ⟨2023, 8, 1⟩ = some 28700 := by decide
example : (betrag .litB287).am ⟨2025, 4, 1⟩ = some 35300 := by decide
example : (betrag .litB287).am ⟨2026, 12, 24⟩ = some 37300 := by decide
example : (betrag .litBC87).am ⟨2023, 8, 1⟩ = some 8700 := by decide
example : (betrag .litBC87).am ⟨2025, 4, 1⟩ = some 10700 := by decide
example : (betrag .litBC87).am ⟨2026, 12, 24⟩ = some 11300 := by decide
example : (betrag .privatstiftung).am ⟨2023, 8, 1⟩ = some 47200 := by decide
example : (betrag .privatstiftung).am ⟨2025, 4, 1⟩ = some 58100 := by decide
example : (betrag .privatstiftung).am ⟨2026, 12, 24⟩ = some 61400 := by decide
example : (betrag .schiedsrichterGerichtshof).am ⟨2023, 8, 1⟩ = some 47200 := by decide
example : (betrag .schiedsrichterGerichtshof).am ⟨2025, 4, 1⟩ = some 58100 := by decide
example : (betrag .schiedsrichterGerichtshof).am ⟨2026, 12, 24⟩ = some 61400 := by decide
example : (betrag .schiedsrichterOgh).am ⟨2023, 8, 1⟩ = some 236500 := by decide
example : (betrag .schiedsrichterOgh).am ⟨2025, 4, 1⟩ = some 291000 := by decide
example : (betrag .schiedsrichterOgh).am ⟨2026, 12, 24⟩ = some 307600 := by decide
example : (betrag .sonstigerAntrag).am ⟨2023, 8, 1⟩ = some 27300 := by decide
example : (betrag .sonstigerAntrag).am ⟨2025, 4, 1⟩ = some 33600 := by decide
example : (betrag .sonstigerAntrag).am ⟨2026, 12, 24⟩ = some 35500 := by decide
example : gebuehr .aufteilung ⟨false, false⟩ ⟨2026, 12, 24⟩ = some 46500 := by decide
example : gebuehr .aufteilung ⟨true, false⟩ ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehr .einvernehmlicheScheidung ⟨true, false⟩ ⟨2026, 12, 24⟩ = some 40600 := by decide
example : gebuehr .einvernehmlicheScheidung ⟨false, true⟩ ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehr .aufteilung ⟨false, true⟩ ⟨2026, 12, 24⟩ = some 46500 := by decide
example : gebuehr .aufteilung ⟨false, false⟩ ⟨2023, 7, 31⟩ = none := by decide
example : vereinbarung false ⟨2023, 8, 1⟩ = some 31200 := by decide
example : vereinbarung false ⟨2025, 4, 1⟩ = some 38400 := by decide
example : vereinbarung false ⟨2026, 12, 24⟩ = some 40600 := by decide
example : vereinbarung true ⟨2023, 8, 1⟩ = some 46800 := by decide
example : vereinbarung true ⟨2025, 4, 1⟩ = some 57600 := by decide
example : vereinbarung true ⟨2026, 12, 24⟩ = some 60900 := by decide
example : scheidung ⟨false, false⟩ false false ⟨2026, 12, 24⟩ = some 40600 := by decide
example : scheidung ⟨false, false⟩ false false ⟨2024, 1, 1⟩ = some 31200 := by decide
example : scheidung ⟨false, false⟩ false false ⟨2023, 7, 31⟩ = none := by decide
example : scheidung ⟨false, true⟩ true false ⟨2026, 12, 24⟩ = some 40600 := by decide
example : einkommensschwachFrei true 494400 1483400 ⟨2023, 8, 1⟩ = some true := by decide
example : einkommensschwachFrei true 494401 1483400 ⟨2023, 8, 1⟩ = some false := by decide
example : einkommensschwachFrei true 494400 1483401 ⟨2023, 8, 1⟩ = some false := by decide
example : einkommensschwachFrei true 608300 1825100 ⟨2025, 4, 1⟩ = some true := by decide
example : einkommensschwachFrei true 608301 1825100 ⟨2025, 4, 1⟩ = some false := by decide
example : einkommensschwachFrei true 608300 1825101 ⟨2025, 4, 1⟩ = some false := by decide
example : einkommensschwachFrei true 643000 1929300 ⟨2026, 12, 24⟩ = some true := by decide
example : einkommensschwachFrei true 643001 1929300 ⟨2026, 12, 24⟩ = some false := by decide
example : einkommensschwachFrei true 643000 1929301 ⟨2026, 12, 24⟩ = some false := by decide
example : einkommensschwachFrei false 0 0 ⟨2026, 12, 24⟩ = some false := by decide
example : einkommensschwachFrei true 0 0 ⟨2023, 7, 31⟩ = none := by decide
example : litD ⟨true, false, none, 1⟩ ⟨2023, 8, 1⟩ = some 1000000 := by decide
example : litD ⟨true, true, none, 1⟩ ⟨2023, 8, 1⟩ = some 2000000 := by decide
example : litD ⟨false, false, none, 1⟩ ⟨2023, 8, 1⟩ = some 14300 := by decide
example : litD ⟨true, false, some 100, 1⟩ ⟨2023, 8, 1⟩ = some 1000000 := by decide
example : litD ⟨true, true, some 100, 1⟩ ⟨2023, 8, 1⟩ = some 2000000 := by decide
example : litD ⟨false, false, some 9000000000000, 1⟩ ⟨2023, 8, 1⟩ = some 45000000 := by decide
example : litD ⟨true, false, some 9000000000000, 1⟩ ⟨2023, 8, 1⟩ = some 45000000 := by decide
example : litD ⟨true, false, none, 1⟩ ⟨2025, 4, 1⟩ = some 1230300 := by decide
example : litD ⟨true, true, none, 1⟩ ⟨2025, 4, 1⟩ = some 2460700 := by decide
example : litD ⟨false, false, none, 1⟩ ⟨2025, 4, 1⟩ = some 17600 := by decide
example : litD ⟨true, false, some 100, 1⟩ ⟨2025, 4, 1⟩ = some 1230300 := by decide
example : litD ⟨true, true, some 100, 1⟩ ⟨2025, 4, 1⟩ = some 2460700 := by decide
example : litD ⟨false, false, some 9000000000000, 1⟩ ⟨2025, 4, 1⟩ = some 55365600 := by decide
example : litD ⟨true, false, some 9000000000000, 1⟩ ⟨2025, 4, 1⟩ = some 55365600 := by decide
example : litD ⟨true, false, none, 1⟩ ⟨2026, 12, 24⟩ = some 1300500 := by decide
example : litD ⟨true, true, none, 1⟩ ⟨2026, 12, 24⟩ = some 2601100 := by decide
example : litD ⟨false, false, none, 1⟩ ⟨2026, 12, 24⟩ = some 18600 := by decide
example : litD ⟨true, false, some 100, 1⟩ ⟨2026, 12, 24⟩ = some 1300500 := by decide
example : litD ⟨true, true, some 100, 1⟩ ⟨2026, 12, 24⟩ = some 2601100 := by decide
example : litD ⟨false, false, some 9000000000000, 1⟩ ⟨2026, 12, 24⟩ = some 58525500 := by decide
example : litD ⟨true, false, some 9000000000000, 1⟩ ⟨2026, 12, 24⟩ = some 58525500 := by decide
example : litD ⟨false, false, some 100000000, 1⟩ ⟨2026, 12, 24⟩ = some 1500000 := by decide
example : litD ⟨true, false, some 200000000, 1⟩ ⟨2026, 12, 24⟩ = some 3000000 := by decide
example : litD ⟨true, false, none, 2⟩ ⟨2023, 8, 1⟩ = some 1100000 := by decide
example : litD ⟨true, true, none, 2⟩ ⟨2023, 8, 1⟩ = some 2200000 := by decide
example : litD ⟨false, false, none, 2⟩ ⟨2023, 8, 1⟩ = some 15700 := by decide
example : litD ⟨true, false, some 100, 2⟩ ⟨2023, 8, 1⟩ = some 1100000 := by decide
example : litD ⟨true, true, some 100, 2⟩ ⟨2023, 8, 1⟩ = some 2200000 := by decide
example : litD ⟨false, false, some 9000000000000, 2⟩ ⟨2023, 8, 1⟩ = some 48000000 := by decide
example : litD ⟨true, false, some 9000000000000, 2⟩ ⟨2023, 8, 1⟩ = some 48000000 := by decide
example : litD ⟨true, false, none, 2⟩ ⟨2025, 4, 1⟩ = some 1353400 := by decide
example : litD ⟨true, true, none, 2⟩ ⟨2025, 4, 1⟩ = some 2706800 := by decide
example : litD ⟨false, false, none, 2⟩ ⟨2025, 4, 1⟩ = some 19300 := by decide
example : litD ⟨true, false, some 100, 2⟩ ⟨2025, 4, 1⟩ = some 1353400 := by decide
example : litD ⟨true, true, some 100, 2⟩ ⟨2025, 4, 1⟩ = some 2706800 := by decide
example : litD ⟨false, false, some 9000000000000, 2⟩ ⟨2025, 4, 1⟩ = some 59056700 := by decide
example : litD ⟨true, false, some 9000000000000, 2⟩ ⟨2025, 4, 1⟩ = some 59056700 := by decide
example : litD ⟨true, false, none, 2⟩ ⟨2026, 12, 24⟩ = some 1430600 := by decide
example : litD ⟨true, true, none, 2⟩ ⟨2026, 12, 24⟩ = some 2861300 := by decide
example : litD ⟨false, false, none, 2⟩ ⟨2026, 12, 24⟩ = some 20400 := by decide
example : litD ⟨true, false, some 100, 2⟩ ⟨2026, 12, 24⟩ = some 1430600 := by decide
example : litD ⟨true, true, some 100, 2⟩ ⟨2026, 12, 24⟩ = some 2861300 := by decide
example : litD ⟨false, false, some 9000000000000, 2⟩ ⟨2026, 12, 24⟩ = some 62427300 := by decide
example : litD ⟨true, false, some 9000000000000, 2⟩ ⟨2026, 12, 24⟩ = some 62427300 := by decide
example : litD ⟨false, false, some 100000000, 2⟩ ⟨2026, 12, 24⟩ = some 1600000 := by decide
example : litD ⟨true, false, some 200000000, 2⟩ ⟨2026, 12, 24⟩ = some 3200000 := by decide
example : litD ⟨true, false, none, 3⟩ ⟨2023, 8, 1⟩ = some 1200000 := by decide
example : litD ⟨true, true, none, 3⟩ ⟨2023, 8, 1⟩ = some 2400000 := by decide
example : litD ⟨false, false, none, 3⟩ ⟨2023, 8, 1⟩ = some 19100 := by decide
example : litD ⟨true, false, some 100, 3⟩ ⟨2023, 8, 1⟩ = some 1200000 := by decide
example : litD ⟨true, true, some 100, 3⟩ ⟨2023, 8, 1⟩ = some 2400000 := by decide
example : litD ⟨false, false, some 9000000000000, 3⟩ ⟨2023, 8, 1⟩ = some 51000000 := by decide
example : litD ⟨true, false, some 9000000000000, 3⟩ ⟨2023, 8, 1⟩ = some 51000000 := by decide
example : litD ⟨true, false, none, 3⟩ ⟨2025, 4, 1⟩ = some 1476400 := by decide
example : litD ⟨true, true, none, 3⟩ ⟨2025, 4, 1⟩ = some 2952800 := by decide
example : litD ⟨false, false, none, 3⟩ ⟨2025, 4, 1⟩ = some 23500 := by decide
example : litD ⟨true, false, some 100, 3⟩ ⟨2025, 4, 1⟩ = some 1476400 := by decide
example : litD ⟨true, true, some 100, 3⟩ ⟨2025, 4, 1⟩ = some 2952800 := by decide
example : litD ⟨false, false, some 9000000000000, 3⟩ ⟨2025, 4, 1⟩ = some 62747700 := by decide
example : litD ⟨true, false, some 9000000000000, 3⟩ ⟨2025, 4, 1⟩ = some 62747700 := by decide
example : litD ⟨true, false, none, 3⟩ ⟨2026, 12, 24⟩ = some 1560700 := by decide
example : litD ⟨true, true, none, 3⟩ ⟨2026, 12, 24⟩ = some 3121300 := by decide
example : litD ⟨false, false, none, 3⟩ ⟨2026, 12, 24⟩ = some 24800 := by decide
example : litD ⟨true, false, some 100, 3⟩ ⟨2026, 12, 24⟩ = some 1560700 := by decide
example : litD ⟨true, true, some 100, 3⟩ ⟨2026, 12, 24⟩ = some 3121300 := by decide
example : litD ⟨false, false, some 9000000000000, 3⟩ ⟨2026, 12, 24⟩ = some 66329000 := by decide
example : litD ⟨true, false, some 9000000000000, 3⟩ ⟨2026, 12, 24⟩ = some 66329000 := by decide
example : litD ⟨false, false, some 100000000, 3⟩ ⟨2026, 12, 24⟩ = some 1700000 := by decide
example : litD ⟨true, false, some 200000000, 3⟩ ⟨2026, 12, 24⟩ = some 3400000 := by decide
example : litD ⟨true, false, none, 4⟩ ⟨2026, 12, 24⟩ = none := by decide
example : litD ⟨true, false, none, 1⟩ ⟨2023, 7, 31⟩ = none := by decide
example : begonnenePerioden 6 6 12 = 0 := by decide
example : begonnenePerioden 7 6 12 = 1 := by decide
example : begonnenePerioden 18 6 12 = 1 := by decide
example : begonnenePerioden 19 6 12 = 2 := by decide
example : beistandGebuehr false 6 ⟨2026, 12, 24⟩ = some 0 := by decide
example : beistandGebuehr false 19 ⟨2026, 12, 24⟩ = some 80400 := by decide
example : beistandGebuehr true 5 ⟨2026, 12, 24⟩ = some 0 := by decide
example : beistandGebuehr true 6 ⟨2026, 12, 24⟩ = some 30700 := by decide
example : beistandGebuehr true 9 ⟨2026, 12, 24⟩ = some 61400 := by decide
example : beistandGebuehr false 7 ⟨2023, 8, 1⟩ = some 30900 := by decide
example : beistandGebuehr true 6 ⟨2023, 8, 1⟩ = some 23600 := by decide
example : beistandGebuehr false 7 ⟨2025, 4, 1⟩ = some 38000 := by decide
example : beistandGebuehr true 6 ⟨2025, 4, 1⟩ = some 29000 := by decide
example : beistandGebuehr false 7 ⟨2026, 12, 24⟩ = some 40200 := by decide
example : beistandGebuehr true 6 ⟨2026, 12, 24⟩ = some 30700 := by decide
example : gebuehrNachAnm11 (some .abstammung) false ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehrNachAnm11 (some .abstammung) true ⟨2026, 12, 24⟩ = some 35500 := by decide
example : gebuehrNachAnm11 none false ⟨2026, 12, 24⟩ = some 35500 := by decide
example : gebuehrNachAnm11 none false ⟨2023, 7, 31⟩ = none := by decide
example : nebenTp12 true 100 = 100 := by decide
example : nebenTp12 false 100 = 0 := by decide
example : gebuehrMitSonstigerVereinbarung 40600 11300 = 51900 := by decide
example : rechtsmittel false .einvernehmlicheScheidung ⟨false, false⟩ false ⟨2026, 12, 24⟩ = some 81200 := by decide
example : rechtsmittel true .einvernehmlicheScheidung ⟨false, false⟩ false ⟨2026, 12, 24⟩ = some 121800 := by decide
example : rechtsmittel true .aufteilung ⟨false, false⟩ true ⟨2026, 12, 24⟩ = some 0 := by decide
example : rechtsmittel true .aufteilung ⟨false, false⟩ true ⟨2023, 7, 31⟩ = none := by decide

/-! ### Grenzfälle -/

example : gebuehr .einvernehmlicheScheidung ⟨false, false⟩ ⟨2023, 8, 1⟩ = some 31200 := by decide
example : rechtsmittel false .einvernehmlicheScheidung ⟨false, false⟩ true ⟨2023, 8, 1⟩ = some 0 := by decide
example : beistandGebuehr true 5 ⟨2026, 12, 24⟩ = some 0 := by decide
example : beistandGebuehr true 8 ⟨2026, 12, 24⟩ = some 30700 := by decide
example : beistandGebuehr false 6 ⟨2026, 12, 24⟩ = some 0 := by decide
example : beistandGebuehr false 18 ⟨2026, 12, 24⟩ = some 40200 := by decide

example : gebuehrNachAnm11 (some .abstammung) false ⟨2023, 8, 1⟩ = some 0 := by decide

end AustrianLawLean.GGG.TarifAusserstreit
