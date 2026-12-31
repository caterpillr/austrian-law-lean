import AustrianLawLean.KtnChancG.Leistungen

/-!
# K-ChG: eigenes Einkommen und Vermögen (§ 6 Abs 4 lit f Z 2 und lit g, Abs 4a, Abs 8 lit b und c, Abs 8a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (Gesetzesnummer 20000218). § 6 (`LKT40019889`), diese Fassung seit 1. 1. 2025.
Für frühere Tage geben die Funktionen `none` (ältere Fassungen nicht verglichen).

## Geltungsbeginn

§ 6 in dieser Fassung seit 1. 1. 2025. Für laufende Dauerleistungen aus früherer Zeit gelten die Übergangsbestimmungen der
Anlage 1 (Neubemessung); sie sind nicht modelliert, die Funktionen rechnen nur mit dem Tag, für den gefragt wird.

## Eingaben

Der Netto-Ausgleichszulagen-Richtsatz für Alleinstehende pro Monat (`richtsatz`, in Cent) wird außerhalb dieses Gesetzes
festgesetzt und ist Eingabe. Freibeträge als Anteil rechnet `KtnChancG.anteil`: ergibt der Anteil keine ganzen Cent, ist das
Ergebnis `none`, denn das Gesetz regelt keine Rundung.

## Befunde

* **Der Kostenbeitrag nennt zwei Freibeträge ohne Wahlregel.** § 6 Abs 4 lit f Z 2 nennt für sonstige Erwerbstätigkeit „60vH des
  Netto-Ausgleichzulagen-Richtsatzes für Alleinstehende pro Monat oder 20vH der sonstigen Einkünfte“, ohne zu sagen, welcher der
  beiden gilt. `freibetragKostenbeitrag` gibt deshalb nur dann einen Betrag, wenn beide gleich sind oder das Gesetz sie nicht
  braucht; sonst bleiben beide Beträge sichtbar (`freibetragSonstige`).
* **Ersparnisse bis zum Zwanzigfachen des Richtsatzes bleiben frei** (§ 6 Abs 8 lit b, 2000 %). In stationären oder teilstationären
  Einrichtungen nach § 13 Abs 1 oder § 13a zählt das Vermögen gar nicht (Abs 8a).
* **Andere Vermögenswerte sind nur vorübergehend frei** (Abs 8 lit c): solange Leistungen nach § 8 nicht länger als sechs
  unmittelbar aufeinanderfolgende Monate bezogen werden; frühere Bezugszeiten ab zwei Monaten werden mitgezählt.

## Rechtsprechung

Abfrage nach dem Gesetzestitel (VwGH, LVwG, VfGH, Justiz) am 29. 12. 2026; zu den hier modellierten Bestimmungen keine
Entscheidung übernommen. Eine Abfrage je Paragraph fehlt.

## Nicht modelliert

* Der erste Fall der lit f Z 2: Beim Kostenbeitrag nach § 17 Abs 1 lit c zählen sämtliche Einkünfte aus Leistungen nach
  diesem Gesetz nicht.
* Ob eine Sache nach Abs 8 lit a (soziale Notlage, Hausrat, erforderliches Kraftfahrzeug) nicht verwertbar ist: eine Wertung.
* Die Liste der Einkünfte, die nicht zählen, in § 6 Abs 4 lit a bis e und h bis l, der Kostenbeitrag nach § 17 (außer dem
  Freibetrag der lit f Z 2) und die Verordnung nach Abs 10. Nach Anlage 1 zählen Heizzuschüsse nach § 14 K-SHG 2021 nicht als
  Einkommen nach § 6.
* Leistungen Dritter und die Pflicht, Ansprüche zu verfolgen (Abs 1, 1a, 2), das Pflegegeld bei teilstationären Leistungen
  (Abs 5), der Einsatz der Arbeitskraft (Abs 7).
* Ob der Freibetrag der lit g und der des Abs 4a auf dasselbe Einkommen angewandt werden: Abs 4a gilt für Einkommen aus einer
  Erwerbstätigkeit, lit g für Einkünfte aus Leistungen nach diesem Gesetz; die Funktionen rechnen jeden für sich.
* @nicht-modelliert 20000218/p6/abs1: Subsidiarität; Wertung des Bedarfs
* @nicht-modelliert 20000218/p6/abs1a: freiwillige Leistungen Dritter; Wertung
* @nicht-modelliert 20000218/p6/abs2: Ansprüche gegen Dritte verfolgen; Wertungen
* @nicht-modelliert 20000218/p6/abs3: Begriff der eigenen Mittel
* @nicht-modelliert 20000218/p6/abs5: Pflegegeld bei teilstationären Leistungen; Verordnung
* @nicht-modelliert 20000218/p6/abs6: entfallen
* @nicht-modelliert 20000218/p6/abs7: Einsatz der Arbeitskraft; Verweis auf § 10 K-SHG 2021
* @nicht-modelliert 20000218/p6/abs9: entfallen
* @nicht-modelliert 20000218/p6/abs10: Verordnungsermächtigung
-/

-- Modultabelle: § 6 Abs 4 lit f, g, Abs 4a, 8, 8a K-ChG: Freibeträge für Einkommen und Vermögen | `ersparnisse_unter_freibetrag`, `stationaer_vermoegen_frei`

namespace AustrianLawLean.KtnChancG.Einkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung des § 6. -/
def fassung6 : Datum := ⟨2025, 1, 1⟩

/-- Ergebnis nur für die Fassung ab 1. 1. 2025. -/
def abFassung {α : Type} (stichtag : Datum) (x : Option α) : Option α :=
  if Datum.lt stichtag fassung6 then none else x

/-- Freibetrag von 10 vH des Richtsatzes für Einkünfte, die im Rahmen von Leistungen nach diesem Gesetz erworben werden.
    @key 20000218/p6/abs4/litg -/
def freibetragLeistungseinkommen (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  abFassung stichtag (anteil richtsatz 10)

/-- Wie die Erwerbstätigkeit aufgenommen wird (§ 6 Abs 4a). -/
inductive Aufnahme where
  /-- Noch während des Bezuges von Leistungen nach § 8. -/
  | waehrendDesBezuges
  /-- Nach längerer Erwerbslosigkeit (Wertung: was länger ist, sagt das Gesetz nicht). -/
  | nachErwerbslosigkeit (laenger : Wertung)
  /-- Erstmalig. -/
  | erstmalig
  deriving Repr

/-- Die Tatsachen zu § 6 Abs 4a. `bezugMonate` zählt die vollen Monate des ununterbrochenen Bezugs von Hilfe zum
    Lebensunterhalt; `monat` ist der Monat der Erwerbstätigkeit ab ihrem Beginn (1 = der erste). -/
structure Erwerb where
  /-- Volle Monate des ununterbrochenen Bezugs vor der Aufnahme. -/
  bezugMonate : Nat
  /-- Mehr als sechs volle Monate sind es auch, wenn der sechste um Tage überschritten ist; sonst `nein`. -/
  ueberSechsDurchResttage : Bool
  aufnahme : Aufnahme
  /-- Der Freibetrag gibt es nur auf Antrag. -/
  antrag : Bool
  /-- Monat der Erwerbstätigkeit, ab 1. -/
  monat : Nat

/-- Mehr als sechs Monate ununterbrochener Bezug. -/
def ueberSechsMonate (e : Erwerb) : Bool :=
  decide (6 < e.bezugMonate) || (e.bezugMonate == 6 && e.ueberSechsDurchResttage)

/-- **§ 6 Abs 4a.** Freibetrag von 35 vH des Richtsatzes aus dem Erwerbseinkommen für die ersten zwölf Monate. `some 0`, wenn eine
    Voraussetzung fehlt (kein Antrag, Bezug nicht über sechs Monate, Monat außerhalb 1 bis 12), `none` bei offener Wertung oder
    nicht ganzen Cent und vor dem 1. 1. 2025. Die Voraussetzung „mehr als sechs Monate“ ist als Bedingung für alle drei Arten der
    Aufnahme gelesen (Lesart: der Nebensatz steht vor der Aufzählung).
    @key 20000218/p6/abs4a -/
def freibetragNeueErwerbstaetigkeit (stichtag : Datum) (richtsatz : Nat) (e : Erwerb) : Option Nat :=
  abFassung stichtag <|
    if !e.antrag || !ueberSechsMonate e || e.monat == 0 || decide (12 < e.monat) then some 0
    else match e.aufnahme with
      | .nachErwerbslosigkeit .offen => none
      | .nachErwerbslosigkeit .nein => some 0
      | _ => anteil richtsatz 35

/-- **§ 6 Abs 4 lit f Z 2, zweiter Fall:** die beiden Freibeträge für sonstige Erwerbstätigkeit, 60 vH des Richtsatzes und 20 vH
    der sonstigen Einkünfte, nebeneinander. Gilt nur für die Bemessung des Kostenbeitrages nach § 17 Abs 1 lit c; dort zählen
    Einkünfte aus Leistungen nach diesem Gesetz gar nicht (nicht gerechnet). -/
def freibetragSonstige (stichtag : Datum) (richtsatz einkuenfte : Nat) : Option (Nat × Nat) :=
  abFassung stichtag <|
    match anteil richtsatz 60, anteil einkuenfte 20 with
    | some a, some b => some (a, b)
    | _, _ => none

/-- Der Freibetrag beim Kostenbeitrag, wenn er ohne Wahlregel feststeht: nur wenn beide Beträge gleich sind.
    @key 20000218/p6/abs4/litf/z2 -/
def freibetragKostenbeitrag (stichtag : Datum) (richtsatz einkuenfte : Nat) : Option Nat :=
  match freibetragSonstige stichtag richtsatz einkuenfte with
  | some (a, b) => if a = b then some a else none
  | none => none

/-- **Freibetrag für Ersparnisse** (Abs 8 lit b): 2000 vH des Richtsatzes, das sind 20 Monatsrichtsätze. -/
def freibetragErsparnisse (richtsatz : Nat) : Nat := 20 * richtsatz

/-- **§ 6 Abs 8 lit b und Abs 8a.** Der anrechenbare Teil von Ersparnissen in Cent. In stationären oder teilstationären
    Einrichtungen (§ 13 Abs 1, § 13a) ist das Vermögen nicht verwertbar (Abs 8a); bei Kostenzuschüssen bleibt es außer Ansatz
    (§ 18 Abs 1 Satz 2, `kostenzuschuss`).
    @key 20000218/p6/abs8/litb
    @key 20000218/p6/abs8a -/
def anrechenbareErsparnisse (stichtag : Datum) (richtsatz ersparnisse : Nat) (inEinrichtung kostenzuschuss : Bool) :
    Option Nat :=
  abFassung stichtag (some (if inEinrichtung || kostenzuschuss then 0 else ersparnisse - freibetragErsparnisse richtsatz))

/-- Eine frühere ununterbrochene Bezugszeit nach § 8. -/
structure Bezugszeit where
  monate : Nat
  beginn : Datum
  ende : Datum

/-- Zählt eine frühere Bezugszeit bei einem neuerlichen Bezug ab `neu`? Nur Zeiten von mindestens zwei Monaten; ‚nicht länger als
    zwei Jahre vor dem neuerlichen Bezugsbeginn‘: liegt die ganze Zeit innerhalb, `ja`, ganz davor `nein`, sonst (sie reicht über
    die Grenze) `offen`. -/
def zaehlt (neu : Datum) (z : Bezugszeit) : Wertung :=
  if decide (z.monate < 2) then .nein
  else if Datum.le neu (Datum.plusJahre z.beginn 2) then .ja
  else if Datum.lt (Datum.plusJahre z.ende 2) neu then .nein
  else .offen

/-- Untergrenze und Obergrenze der anzurechnenden Bezugsmonate (aktueller Bezug `aktuell` plus frühere Zeiten). -/
def bezugsmonate (neu : Datum) (aktuell : Nat) (frueher : List Bezugszeit) : Nat × Nat :=
  frueher.foldl (fun (lo, hi) z =>
    match zaehlt neu z with
    | .ja => (lo + z.monate, hi + z.monate)
    | .offen => (lo, hi + z.monate)
    | .nein => (lo, hi)) (aktuell, aktuell)

/-- Ergebnis zu den sonstigen Vermögenswerten (ohne Immobilien). -/
inductive Sonstiges where
  /-- Nicht verwertbar. -/
  | frei
  /-- Nur der Teil über dem Freibetrag zählt (Cent). -/
  | ueberschuss (cent : Nat)
  /-- Der Schutz der lit c ist abgelaufen: der Wert zählt, soweit nicht anderes ihn schützt. -/
  | zaehlt (cent : Nat)
  /-- Nicht entschieden: Bezugsdauer oder Zusammenrechnung mit den Ersparnissen offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 6 Abs 8 lit c.** Sonstige Vermögenswerte ohne Immobilien: frei bis zum Freibetrag nach lit b, solange Leistungen nach § 8
    nicht länger als sechs Monate bezogen werden (`aktuell`: begonnene Monate, aufgerundet). Übersteigen Ersparnisse und sonstige
    Werte zusammen den Freibetrag und gibt es beides, ist offen, ob er einmal für beide oder je einmal gilt (Lesart).
    @key 20000218/p6/abs8/litc -/
def sonstigeVermoegenswerte (stichtag neu : Datum) (richtsatz wert ersparnisse aktuell : Nat) (frueher : List Bezugszeit)
    (inEinrichtung : Bool) : Option Sonstiges :=
  abFassung stichtag <| some <|
    if inEinrichtung then .frei
    else
      let (lo, hi) := bezugsmonate neu aktuell frueher
      if decide (6 < lo) then .zaehlt wert
      else if decide (6 < hi) then .offen
      else if wert = 0 then .frei
      else if decide (freibetragErsparnisse richtsatz < wert + ersparnisse) then
        if ersparnisse = 0 then .ueberschuss (wert - freibetragErsparnisse richtsatz) else .offen
      else .frei

/-! ## Sätze -/

/-- Ersparnisse bis zum Freibetrag sind nicht anzurechnen. -/
theorem ersparnisse_unter_freibetrag (s : Datum) (r e : Nat) (hs : Datum.lt s fassung6 = false)
    (h : e ≤ 20 * r) : anrechenbareErsparnisse s r e false false = some 0 := by
  have : e - 20 * r = 0 := by omega
  simp [anrechenbareErsparnisse, abFassung, freibetragErsparnisse, hs, this]

/-- In stationären oder teilstationären Einrichtungen ist auch ein beliebig großes Vermögen nicht anzurechnen. -/
theorem stationaer_vermoegen_frei (s : Datum) (r e : Nat) (hs : Datum.lt s fassung6 = false) :
    anrechenbareErsparnisse s r e true false = some 0 := by
  simp [anrechenbareErsparnisse, abFassung, hs]

/-- Ohne Antrag gibt es den Freibetrag des Abs 4a nicht. (Entfaltet nur die Definition.) -/
theorem ohne_antrag_kein_freibetrag (s : Datum) (r : Nat) (e : Erwerb) (hs : Datum.lt s fassung6 = false)
    (h : e.antrag = false) : freibetragNeueErwerbstaetigkeit s r e = some 0 := by
  simp [freibetragNeueErwerbstaetigkeit, abFassung, hs, h]

/-- Beispiele: Richtsatz 1 300 Euro (nur Beispielbetrag). 10 vH sind 130 Euro. -/
example : freibetragLeistungseinkommen ⟨2027, 1, 1⟩ 130000 = some 13000 := by decide
example : freibetragLeistungseinkommen ⟨2024, 12, 31⟩ 130000 = none := by decide

/-- 35 vH von 1 300 Euro sind 455 Euro, im zwölften Monat noch, im dreizehnten nicht mehr. -/
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .waehrendDesBezuges, true, 12⟩ = some 45500 := by decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .waehrendDesBezuges, true, 13⟩ = some 0 := by decide
/-- Genau sechs Monate sind nicht mehr als sechs; ein Tag darüber reicht. -/
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨6, false, .erstmalig, true, 1⟩ = some 0 := by decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨6, true, .erstmalig, true, 1⟩ = some 45500 := by decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .nachErwerbslosigkeit .offen, true, 1⟩ = none := by
  decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .erstmalig, false, 1⟩ = some 0 := by decide

/-- 60 vH von 1 300 Euro sind 780 Euro, 20 vH von 500 Euro sind 100 Euro: beide stehen nebeneinander, keiner steht fest. -/
example : freibetragSonstige ⟨2027, 1, 1⟩ 130000 50000 = some (78000, 10000) := by decide
example : freibetragKostenbeitrag ⟨2027, 1, 1⟩ 130000 50000 = none := by decide
/-- Gleich sind beide nur bei Einkünften in dreifacher Höhe des Richtsatzes. -/
example : freibetragKostenbeitrag ⟨2027, 1, 1⟩ 130000 390000 = some 78000 := by decide

/-- Freibetrag 26 000 Euro: 26 000 Euro sind frei, 26 001 Euro nicht ganz. -/
example : anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 2600000 false false = some 0 := by decide
example : anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 2600100 false false = some 100 := by decide
example : anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 9000000 false true = some 0 := by decide
/-- Wert allein über dem Freibetrag, dazu Ersparnisse: offen. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 3000000 1000000 1 [] false = some .offen := by decide

/-- Eine frühere Zeit von zwei Monaten zählt, eine von einem Monat nicht. -/
example : zaehlt ⟨2027, 3, 1⟩ ⟨2, ⟨2026, 1, 1⟩, ⟨2026, 3, 1⟩⟩ = .ja := by decide
example : zaehlt ⟨2027, 3, 1⟩ ⟨1, ⟨2026, 1, 1⟩, ⟨2026, 2, 1⟩⟩ = .nein := by decide
example : zaehlt ⟨2027, 3, 1⟩ ⟨3, ⟨2024, 1, 1⟩, ⟨2024, 4, 1⟩⟩ = .nein := by decide
example : zaehlt ⟨2027, 3, 1⟩ ⟨3, ⟨2025, 1, 1⟩, ⟨2025, 4, 1⟩⟩ = .offen := by decide

/-- Sechs Monate Bezug: noch geschützt; sieben: nicht mehr. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 0 6 [] false = some .frei := by decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 0 7 [] false = some (.zaehlt 2000000) := by decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 3000000 0 1 [] false = some (.ueberschuss 400000) := by
  decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 1000000 1 [] false = some .offen := by decide
/-- Vier Monate jetzt und drei frühere Monate: über sechs. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 0 4
    [⟨3, ⟨2026, 1, 1⟩, ⟨2026, 4, 1⟩⟩] false = some (.zaehlt 2000000) := by decide
example : bezugsmonate ⟨2027, 3, 1⟩ 4 [⟨3, ⟨2025, 1, 1⟩, ⟨2025, 4, 1⟩⟩] = (4, 7) := by decide

end AustrianLawLean.KtnChancG.Einkommen
