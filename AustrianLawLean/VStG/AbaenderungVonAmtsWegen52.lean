import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.Verjaehrung

/-!
# Wiederaufnahme nach Einstellung und Aufhebung von Amts wegen (§§ 52, 52a VStG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 52 (`NOR40147735`),
§ 52a (`NOR40205650`). § 52 seit 1. Juli 2013 (§ 69 Abs 19 Z 3); § 52a Abs 1 seit 1. Jänner 2014 (§ 69 Abs 19 Z 4), Abs 2
letzter Satz seit 1. Jänner 2019 (§ 69 Abs 20 Z 2).

Zitate:
* **§ 52 VStG:**
  * § 52: „Die Wiederaufnahme eines durch Einstellung abgeschlossenen Strafverfahrens ist nur innerhalb der in § 31 Abs. 1 bezeichneten Frist zulässig.“
* **§ 52a VStG:**
  * § 52a Abs 1 Satz 1: „Von Amts wegen können der Beschwerde beim Verwaltungsgericht nicht mehr unterliegende Bescheide, durch die das Gesetz zum Nachteil des Bestraften offenkundig verletzt worden ist, sowohl von der Behörde als auch in Ausübung des Aufsichtsrechtes von der sachlich in Betracht kommenden Oberbehörde aufgehoben oder abgeändert werden.“
  * § 52a Abs 1 Satz 2: „§ 68 Abs. 7 AVG gilt sinngemäß.“
  * § 52a Abs 2 Satz 1: „Die Folgen der Bestrafung sind wiedergutzumachen.“
  * § 52a Abs 2 Satz 2: „Soweit dies nicht möglich ist, ist gemäß dem Strafrechtlichen Entschädigungsgesetz 2005 (StEG 2005), BGBl. I Nr. 125/2004, zu entschädigen.“
  * § 52a Abs 2 Satz 3: „Die Ersatzpflicht trifft jenen Rechtsträger, in dessen Namen die Behörde in der Angelegenheit gehandelt hat.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 26. Dezember 2026, je die ersten zehn Treffer: VwGH zu „VStG §52“ (18 Treffer) und „VStG §52a“ (64);
VfGH und LVwG nicht abgefragt.

* **VwGH 99/04/0115 (8. 11. 2000):** `ECLI:AT:VWGH:2000:1999040115.X01`: Nach der Einstellung darf wegen derselben Tat nicht mehr bestraft werden; wiederaufgenommen werden darf »nur gemäß § 52 VStG iZm § 69 AVG«.
* **VwGH 97/03/0010 (28. 10. 1998, zu einer früheren Fassung):** `ECLI:AT:VWGH:1998:1997030010.X01`: Der Rechtssatz nennt noch die Frist des § 31 Abs 2 (frühere Gliederung); geltend ist die Frist des § 31 Abs 1.
* **VwGH Ra 2017/17/0932:** `ECLI:AT:VWGH:2018:RA2017170932.L01`: »die Aufhebung von Erkenntnissen der Verwaltungsgerichte durch die Verwaltungsbehörden ausgeschlossen«.
* **VwGH 2012/02/0291:** `ECLI:AT:VWGH:2013:2012020291.X01`: »räumt das Gesetz niemandem ein subjektives öffentliches Recht auf Aufhebung eines rechtskräftigen Straferkenntnisses ein«.
* **VwGH 2010/02/0161:** `ECLI:AT:VWGH:2013:2010020161.X02`: Eine unrichtige verletzte Vorschrift oder Strafnorm im Spruch ist »eine offenkundige Verletzung des Gesetzes zum Nachteil des Bestraften«.
* **VwGH Ro 2015/11/0012:** `ECLI:AT:VWGH:2015:RO2015110012.J04`: »der Abänderungsbescheid tritt an die Stelle der früheren Entscheidung«.
* **VwGH 2012/08/0126 (zu einer früheren Fassung):** `ECLI:AT:VWGH:2012:2012080126.X01`: Wäre eine Abänderung wegen Verjährung rechtswidrig, bleibt »nur die ersatzlose Aufhebung«.

## Annahmen

* Der Tag, an dem die Wiederaufnahme verfügt wird, ist die Eingabe. Die Frist des § 31 Abs 1 (ein Jahr ab Abschluss
  der Tat) rechnet `VStG.Verjaehrung.verfolgungsfristEnde` mit der Verschiebung nach § 33 Abs 2 AVG.
* **Frühjahr 2020:** Ob die Jahresfrist eine ‚Verjährungsfrist‘ im Sinn des § 2 Abs 1 Z 3 COVID-19-VwBG ist und die Zeit
  vom 22. März bis 30. April 2020 nicht einrechnet, ist nicht entschieden. Berührt die Frist diesen Zeitraum und liegt die
  Wiederaufnahme nach dem rechnerischen Ende, aber höchstens 40 Tage danach, sagt das Modell `offen`.

## Nicht modelliert

* Die Wiederaufnahmsgründe (§ 24 VStG mit § 69 AVG, siehe `AVG/WiederaufnahmeVerfahrens.lean`).
* Die Höhe der Entschädigung nach dem StEG 2005.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 52a VStG, VwGH zur Aufhebung von Amts wegen | `wiederaufnahme_zeit_beispiele`, `kein_anspruch_auf_aufhebung`, `wiedergutmachung_beispiele`

namespace AustrianLawLean.VStG.AbaenderungVonAmtsWegen52

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VStG.Verjaehrung

/-! ## Wiederaufnahme nach Einstellung (§ 52) -/

/-- Erster Tag des im Frühjahr 2020 nicht eingerechneten Zeitraums. -/
def covidVon : Tag := tagNr 2020 3 22

/-- Letzter Tag dieses Zeitraums. -/
def covidBis : Tag := tagNr 2020 4 30

/-- § 52: Ist die Wiederaufnahme am Tag `tag` zulässig? Nur innerhalb der Frist des § 31 Abs 1, gerechnet ab dem Beginn
    der Tat. `offen` bei Berührung des Frühjahrs 2020, wenn nur diese Frage entscheidet.
    @key 10005770/p52/t1 -/
def wiederaufnahmeZeitgerecht (k : Kalender) (t : Tat) (tag : Tag) : Wertung :=
  let ende := verfolgungsfristEnde (some k) t
  if tag ≤ ende then .ja
  else if decide (t.beginn.toTag ≤ covidBis) && decide (covidVon ≤ ende) && decide (tag ≤ ende + 40) then .offen
  else .nein

/-- Beispiele: Die Jahresfrist zur Tat vom 4. Dezember 2026 endet am Montag, dem 6. Dezember 2027 (der 4. Dezember
    2027 ist ein Samstag): an diesem Tag noch zulässig, am 7. nicht mehr. Die Tat vom 1. Oktober 2019 (ein Jahr: 1.
    Oktober 2020) berührt das Frühjahr 2020: bis 40 Tage danach offen, dann unzulässig. -/
theorem wiederaufnahme_zeit_beispiele :
    wiederaufnahmeZeitgerecht kalender2026 tat20261204 (tagNr 2027 12 6) = .ja ∧
    wiederaufnahmeZeitgerecht kalender2026 tat20261204 (tagNr 2027 12 7) = .nein ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2019, 10, 1⟩ } (tagNr 2020 10 1) = .ja ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2019, 10, 1⟩ } (tagNr 2020 10 2) = .offen ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2019, 10, 1⟩ } (tagNr 2020 11 10) = .offen ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2019, 10, 1⟩ } (tagNr 2020 11 11) = .nein ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2019, 3, 19⟩ } (tagNr 2020 3 20) = .nein ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2019, 3, 23⟩ } (tagNr 2020 3 24) = .offen ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2020, 4, 30⟩ } (tagNr 2021 5 1) = .offen ∧
    wiederaufnahmeZeitgerecht kalender2026 { abgeschlossen := ⟨2020, 5, 1⟩ } (tagNr 2021 5 4) = .nein := by
  decide

/-! ## Aufhebung und Abänderung von Amts wegen (§ 52a) -/

/-- Wer die Entscheidung erlassen hat. -/
inductive Erlassen where
  /-- Bescheid einer Verwaltungsbehörde. -/
  | behoerde
  /-- Erkenntnis eines Verwaltungsgerichts. -/
  | verwaltungsgericht
  deriving DecidableEq, Repr

/-- § 52a Abs 1 Satz 1: Darf eine Behörde von Amts wegen aufheben oder abändern? Nur bei Bescheiden, die der Beschwerde
    nicht mehr unterliegen, bei offenkundiger Gesetzesverletzung zum Nachteil des Bestraften; Erkenntnisse der
    Verwaltungsgerichte sind ausgeschlossen (VwGH Ra 2017/17/0932). `ja` heißt: erlaubt (‚können‘), nicht geschuldet.
    @key 10005770/p52a/abs1/satz1 -/
def aufhebungErlaubt (art : Erlassen) (beschwerdeNochMoeglich : Bool) (offenkundigVerletzt zumNachteilDesBestraften : Wertung) :
    Wertung :=
  match art with
  | .verwaltungsgericht => .nein
  | .behoerde =>
    if beschwerdeNochMoeglich then .nein
    else Wertung.und offenkundigVerletzt zumNachteilDesBestraften

/-- Wer die Aufhebung verfügen darf. -/
inductive Organ where
  | erlassendeBehoerde
  | sachlicheOberbehoerde
  | andere
  deriving DecidableEq, Repr

/-- § 52a Abs 1 Satz 1: Die erlassende Behörde oder, in Ausübung des Aufsichtsrechts, die sachlich in Betracht
    kommende Oberbehörde. -/
def aufhebungBefugt (o : Organ) : Bool := o == .erlassendeBehoerde || o == .sachlicheOberbehoerde

/-- § 52a Abs 1 Satz 2 mit § 68 Abs 7 AVG: Auf die Aufhebung hat niemand ein Recht (VwGH 2012/02/0291).
    @key 10005770/p52a/abs1/satz2 -/
def anspruchAufAufhebung : Bool := false

/-- **Satz (kein Anspruch):** Weder der Bestrafte noch sonst wer kann die Aufhebung erzwingen; auch wenn alle
    Voraussetzungen vorliegen, bleibt sie eine Befugnis. -/
theorem kein_anspruch_auf_aufhebung : anspruchAufAufhebung = false := rfl

/-- Beispiele: alle Ausschlüsse; feststehend schlägt offen. -/
theorem aufhebung52a_beispiele :
    aufhebungErlaubt .behoerde false .ja .ja = .ja ∧ aufhebungErlaubt .behoerde true .ja .ja = .nein ∧
    aufhebungErlaubt .verwaltungsgericht false .ja .ja = .nein ∧ aufhebungErlaubt .behoerde false .offen .nein = .nein ∧
    aufhebungErlaubt .behoerde false .nein .offen = .nein ∧ aufhebungErlaubt .behoerde false .ja .offen = .offen ∧
    aufhebungBefugt .sachlicheOberbehoerde = true ∧ aufhebungBefugt .erlassendeBehoerde = true ∧
    aufhebungBefugt .andere = false := by
  decide

/-- Was die Behörde tun kann, wenn die Voraussetzungen vorliegen. -/
inductive Mittel where
  /-- Abändern oder aufheben. -/
  | abaendernOderAufheben
  /-- Nur ersatzlos aufheben. -/
  | nurErsatzlosAufheben
  deriving DecidableEq, Repr

/-- VwGH 2012/08/0126 (zur früheren Fassung): Wäre eine abändernde Bestrafung wegen Verjährung rechtswidrig, bleibt nur
    die ersatzlose Aufhebung. -/
def moeglichesMittel (abaenderungVerjaehrt : Bool) : Mittel :=
  if abaenderungVerjaehrt then .nurErsatzlosAufheben else .abaendernOderAufheben

/-- Wie die Folgen der Bestrafung gutzumachen sind. -/
inductive Gutmachung where
  /-- Die Folgen selbst rückgängig machen. -/
  | wiederherstellen
  /-- Entschädigung nach dem StEG 2005. -/
  | entschaedigenStEG
  /-- Offen, ob die Gutmachung in Natur möglich ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 52a Abs 2 Satz 1 und 2: Die Folgen sind wiedergutzumachen; soweit das nicht möglich ist, ist zu entschädigen. Die
    Ersatzpflicht trifft den Rechtsträger, in dessen Namen die Behörde gehandelt hat (Satz 3).
    @key 10005770/p52a/abs2/satz1
    @key 10005770/p52a/abs2/satz2
 -/
def gutmachung (inNaturMoeglich : Wertung) : Gutmachung :=
  match inNaturMoeglich with
  | .ja => .wiederherstellen
  | .nein => .entschaedigenStEG
  | .offen => .offen

-- @nicht-modelliert 10005770/p52a/abs2/satz3: ordnet den zahlungspflichtigen Rechtsträger zu (für den die Behörde gehandelt hat), ohne eigene Voraussetzung

/-- Beispiele: Natur vor Geld; ohne Klärung offen; nur Aufhebung bei bloß ersatzlosem Weg. -/
theorem wiedergutmachung_beispiele :
    gutmachung .ja = .wiederherstellen ∧ gutmachung .nein = .entschaedigenStEG ∧ gutmachung .offen = .offen ∧
    moeglichesMittel true = .nurErsatzlosAufheben ∧ moeglichesMittel false = .abaendernOderAufheben := by
  decide

end AustrianLawLean.VStG.AbaenderungVonAmtsWegen52
