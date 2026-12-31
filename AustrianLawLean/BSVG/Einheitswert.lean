import AustrianLawLean.BSVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Wertung

/-!
# BSVG: Art der Beitragsgrundlage, Einheitswert, Änderungen und Zuschläge (§§ 23, 23c)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 23 (`NOR40225019`),
§ 23c (`NOR40178532`). *BGBl. I Nr. 146/2026* ändert diese Paragraphen nicht.

Zitate:
* **§ 23 Abs 1 BSVG:** „Treffen mehrere dieser Beitragsgrundlagen zusammen, so ist deren Summe – unter der Voraussetzung der
  Identität der beitragsschuldenden Person – für die Ermittlung der Beitragsgrundlage der Pflichtversicherung maßgebend
  (monatliche Beitragsgrundlage).“
* **§ 23 Abs 3 lit d und e BSVG:** „ein um zwei Drittel des anteilsmäßigen Ertragswertes der gepachteten Fläche erhöhter
  Einheitswert“; „wenn der land(forst)wirtschaftliche Betrieb zur Gänze gepachtet ist, ein um ein Drittel verminderter
  Einheitswert“.
* **§ 23 Abs 3 Schlussteil BSVG:** „dem Pächter, abweichend von lit. d und e, der volle Ertragswert der gepachteten Flächen
  (des gepachteten Betriebes) anzurechnen.“
* **§ 23 Abs 3a Satz 3 BSVG:** „Diese Vermutung gilt bis zum Ersten des Kalendermonates, in dem die förderungswerbende Person
  nachweist, dass die Flächen auf Rechnung und Gefahr einer anderen Person bewirtschaftet werden.“
* **§ 23c Abs 1 Z 4 BSVG:** „ausschließlich auf Grund der Anrechnung derartiger Zuschläge erreicht oder überschritten würde.“

## Rechtsprechung

VwGH-Rechtssätze abgefragt am 31. Dezember 2026 für „BSVG §23“ (135 Treffer, die zehn neuesten gelesen); Justiz, VfGH, BVwG
nicht abgefragt.

* VwGH 20. 11. 2025, Ro 2022/08/0008 (`ECLI:AT:VWGH:2025:RO2022080008.J03`): Die lit h sei »nur dann (auf Zeiträume ab 1. Jänner 2013) anzuwenden, wenn eine oder mehrere Personen zwar Gesellschafter einer Gesellschaft bürgerlichen Rechts, nicht aber Miteigentümer des auf gemeinsame Rechnung und Gefahr geführten land(forst)wirtschaftlichen Betriebs im Sinne des § 23 Abs. 3 lit. b BSVG sind.« Umgesetzt in `gesbrRegel`.
* VwGH 20. 11. 2025, Ro 2022/08/0008 (`ECLI:AT:VWGH:2025:RO2022080008.J09`): Bei der lit b komme es »nicht auf das Eigentum an den land(forst)wirtschaftlichen Flächen, sondern auf das "Eigentum" am Betrieb an«. Der Anteil ist Eingabe.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Wortlautfrage zu § 23 Abs 5 Satz 2:** Eine nicht gemeldete Flächenänderung ist „für die Dauer ihrer Nichtmeldung einer
sonstigen Änderung gleichzuhalten“. Satz 1 kennt „sonstige Flächenänderungen“ (nächster Monatserster), Satz 4 „Sonstige
Änderungen“ (nächstes Quartal nach dem Bescheid). Welche gemeint sind, ist hier nicht entschieden (`aenderungWirksam`).

## Befunde

* **Zugepachtete Flächen zählen mit zwei Dritteln, ein ganz gepachteter Betrieb auch (`pacht_zwei_drittel`):** Zwischen
  Ehegatten und zwischen Eltern und Kindern zählt der volle Ertragswert.
* **Änderungen der Flächen wirken ab dem nächsten Monatsersten, andere Änderungen ab dem nächsten Quartal
  (`aenderung_wirksam`).**

## Annahmen

(1) Beträge in vollen Euro, ein Drittel und zwei Drittel werden vor dem Abrunden auf volle hundert Euro gerechnet. (2) Die
lit a bis h stehen als einzelne Regeln; wie sie zusammen wirken (etwa Anteil und Pacht), rechnet das Modell nicht.
(3) Der Erste des Monats, in dem der Nachweis erfolgt, ist bei der Vermutung offen.

Mutationstest: 119 Mutanten, 114 gültig, 113 getötet (vor der Endkontrolle; danach die geänderten
Funktionen neu, siehe Bericht). Der Überlebende (Tag 0 statt 1 in `flaechenVermutung`) ist für
echte Kalendertage gleichwertig.

## Nicht modelliert

@nicht-modelliert p23c/abs3/satz2: Meldepflicht bei Betriebsaufgabe oder wesentlicher Verringerung, keine eigene Frist oder Rechnung
@nicht-modelliert p23/abs3/litg: Bei der Waldvermutung zählt der anteilige Ertragswert, dieser ist selbst Eingabe
@nicht-modelliert p23/abs1/z3/satz1: Die Auswahl der Berechnung nach Abs 4b oder 4c bis 4e rechnet `nebenGrundlage`
@nicht-modelliert p23/abs2/satz2: Welcher Einheitswert zuletzt festgestellt ist, ist Eingabe der Rechnung
@nicht-modelliert p23/abs5/satz3: Verweis auf Abs 3, dessen Regeln die Änderungen nur mit dem Zeitpunkt berühren
@nicht-modelliert p23/abs2/satz4: Die Hundertsätze sind die Werte 2026 aus `BSVG.Beitragsgrundlage`, der Gesetzestext nennt den Stand vor der Aufwertung
@nicht-modelliert p23/abs2/z2: Die Stufen je 100 Euro rechnet `BSVG.Beitragsgrundlage.versicherungswert`
@nicht-modelliert p23/abs2/s1/satz1: Die Hundertsätze der Stufen stehen als Werte 2026 in `BSVG.Beitragsgrundlage`
@nicht-modelliert p23/abs3/satz1: Einleitung der lit a bis h, die einzeln gerechnet sind

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 Abs 1 bis 3b und 5, 23c BSVG (Art der Grundlage, Einheitswert, Pacht, Vermutung, Zuschläge), VwGH Ro 2022/08/0008 | `pacht_zwei_drittel`, `aenderung_wirksam`, `zuschlag_rollen`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Einheitswert

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 23 Abs 1: welche Grundlage -/

/-- Die Art der Beitragsgrundlage. -/
inductive Art where
  | versicherungswert
  /-- Einkünfte nach Abs 4 (und 4a). -/
  | einkuenfte
  /-- Pauschale Grundlage nach Abs 4b. -/
  | pauschal
  /-- Grundlage nach Abs 4c bis 4e. -/
  | antrag
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Z 1 und 2 und Abs 1a: Grundlage des Betriebs. Ohne festgestellten Einheitswert zählen die Einkünfte; mit
    Option (Abs 1a) ebenso, sonst der Versicherungswert.
    @key p23/abs1/satz1
    @key p23/abs1/z1
    @key p23/abs1/z2 -/
def betriebsGrundlage (einheitswertFestgestellt option1a : Bool) : Art :=
  if !einheitswertFestgestellt then .einkuenfte else if option1a then .einkuenfte else .versicherungswert

/-- § 23 Abs 1 Z 3: Grundlage der betrieblichen Tätigkeiten nach § 2 Abs 1 Z 1 letzter Satz: mit Option die Einkünfte,
    sonst bei Antrag nach Abs 1b Abs 4c bis 4e, sonst die pauschale Grundlage.
    @key p23/abs1/z3/satz2 -/
def nebenGrundlage (option1a antrag1b : Bool) : Art :=
  if option1a then .einkuenfte else if antrag1b then .antrag else .pauschal

/-- § 23 Abs 1 Z 4: Für Gesellschafter einer offenen Gesellschaft und unbeschränkt haftende Gesellschafter einer
    Kommanditgesellschaft die Grundlage nach Abs 4 oder 4a Z 1, sonst keine Aussage dieser Ziffer.
    @key p23/abs1/z4 -/
def gesellschafterGrundlage (unbeschraenktHaftend : Bool) : Option Art :=
  if unbeschraenktHaftend then some .einkuenfte else none

/-- § 23 Abs 1 Schlussteil: Die Summe mehrerer Grundlagen (Cent) zählt nur bei derselben beitragsschuldenden Person; sonst
    sagt der Satz nichts (`none`).
    @key p23/abs1/s1 -/
def summe (identischeSchuldnerin : Bool) (grundlagen : List Nat) : Option Nat :=
  if identischeSchuldnerin then some grundlagen.sum else none

/-! ## § 23 Abs 3 bis 3b: Einheitswert -/

/-- § 23 Abs 3 Schlussteil Satz 3: Die Summe wird auf volle hundert Euro abgerundet.
    @key p23/abs3/s1/satz3 -/
def abgerundet (ew : Nat) : Nat := BSVG.Beitragsgrundlage.abrunden100 ew

/-- § 23 Abs 3 lit a: Mehrere Betriebe: die Summe der Einheitswerte.
    @key p23/abs3/lita -/
def mehrereBetriebe (einheitswerte : List Nat) : Nat := abgerundet einheitswerte.sum

/-- § 23 Abs 3 lit b, Schlussteil Satz 1 und Abs 3b: Der nach dem Eigentumsanteil am Betrieb geteilte Einheitswert; führen
    Ehegatten (oder eingetragene Partner) den Betrieb gemeinsam, wird nicht geteilt.
    @key p23/abs3/litb
    @key p23/abs3/s1/satz1
    @key p23/abs3b -/
def anteil (ew zaehler nenner : Nat) (ehegattenOderPartner : Bool) : Nat :=
  BSVG.Beitragsgrundlage.ewAnteil ew zaehler nenner ehegattenOderPartner

/-- § 23 Abs 3 lit c: Bei Verpachtung einer Fläche ein um ihren anteiligen Ertragswert verminderter Einheitswert.
    @key p23/abs3/litc -/
def verpachtet (ew ertragswert : Nat) : Nat := abgerundet (ew - ertragswert)

/-- § 23 Abs 3 lit d und Schlussteil Satz 2: Zugepachtete Flächen erhöhen um zwei Drittel ihres Ertragswertes; zwischen
    Ehegatten oder zwischen Kindern (§ 2 Abs 1 Z 2) und Eltern um den vollen.
    @key p23/abs3/litd -/
def zugepachtet (ew ertragswert : Nat) (vonNahenAngehoerigen : Bool) : Nat :=
  abgerundet (if vonNahenAngehoerigen then ew + ertragswert else (3 * ew + 2 * ertragswert) / 3)

/-- § 23 Abs 3 lit e und Schlussteil Satz 2: Ein zur Gänze gepachteter Betrieb zählt um ein Drittel vermindert, zwischen
    nahen Angehörigen voll. Bei mehreren Pächtern nach Anteilen gilt `anteil`.
    @key p23/abs3/lite
    @key p23/abs3/s1/satz2 -/
def ganzGepachtet (ew : Nat) (vonNahenAngehoerigen : Bool) : Nat :=
  abgerundet (if vonNahenAngehoerigen then ew else 2 * ew / 3)

/-- § 23 Abs 3 lit f: Erwerb oder Veräußerung ohne neue Einheitswertfeststellung: um den Ertragswert erhöht und vermindert.
    @key p23/abs3/litf -/
def erwerbVeraeusserung (ew erworben veraeussert : Nat) : Nat := abgerundet (ew + erworben - veraeussert)

/-- Regel der Aufteilung bei einer Gesellschaft bürgerlichen Rechts. -/
inductive Teilung where
  /-- Nach dem Verhältnis der Gesellschafter (lit h). -/
  | nachGesellschaftern
  /-- Nach dem Eigentumsanteil am Betrieb (lit b). -/
  | nachEigentumsanteil
  deriving DecidableEq, Repr

/-- § 23 Abs 3 lit h: Die lit h gilt nur, wenn nicht alle Gesellschafter Miteigentümer sind; sonst lit b (Ro 2022/08/0008).
    @key p23/abs3/lith -/
def gesbrRegel (alleMiteigentuemer : Bool) : Teilung :=
  if alleMiteigentuemer then .nachEigentumsanteil else .nachGesellschaftern

/-- § 23 Abs 3a: Werden die Flächen durch die Datenübermittlung bekannt und wurde die Melde- oder Auskunftspflicht verletzt,
    wird die Bewirtschaftung auf eigene Rechnung ab dem Ersten des Monats der Antragstellung vermutet, bis zum Ersten des
    Monats des Nachweises. Der Tag dieses Ersten selbst ist offen.
    @key p23/abs3a/satz1
    @key p23/abs3a/satz3 -/
def flaechenVermutung (bekanntDurchDatenuebermittlung meldepflichtVerletzt : Bool) (antragAma : Datum)
    (nachweis : Option Datum) (tag : Datum) : Wertung :=
  let beginn : Datum := ⟨antragAma.jahr, antragAma.monat, 1⟩
  if !bekanntDurchDatenuebermittlung || !meldepflichtVerletzt || tag.lt beginn then .nein
  else match nachweis with
    | none => .ja
    | some n =>
      let ende : Datum := ⟨n.jahr, n.monat, 1⟩
      if tag.lt ende then .ja else if ende.lt tag then .nein else .offen

/-- § 23 Abs 3a Satz 2: Unter denselben Voraussetzungen darf der Träger den anteiligen Ertragswert selbst berechnen.
    @key p23/abs3a/satz2 -/
def ertragswertBerechnungZulaessig (bekanntDurchDatenuebermittlung meldepflichtVerletzt : Bool) : Bool :=
  bekanntDurchDatenuebermittlung && meldepflichtVerletzt

/-! ## § 23 Abs 5: wann eine Änderung wirkt -/

/-- Art der Änderung des Einheitswertes. -/
inductive Aenderung where
  /-- Änderungen nach Abs 3 lit b, c, d, f und sonstige Flächenänderungen. -/
  | flaeche
  /-- Eine entgegen § 16 Abs 2 nicht gemeldete Flächenänderung, solange sie nicht gemeldet ist (Satz 2). -/
  | flaecheNichtGemeldet
  /-- Sonstige Änderungen: maßgeblich ist die Zustellung des Bescheids des Finanzamtes. -/
  | bescheid
  deriving DecidableEq, Repr

private def monatsErsterNach (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

private def quartalsErsterNach (d : Datum) : Datum :=
  if d.monat ≤ 3 then ⟨d.jahr, 4, 1⟩
  else if d.monat ≤ 6 then ⟨d.jahr, 7, 1⟩
  else if d.monat ≤ 9 then ⟨d.jahr, 10, 1⟩
  else ⟨d.jahr + 1, 1, 1⟩

/-- § 23 Abs 5 Satz 1, 2 und 4: Ab welchem Tag wirkt die Änderung? Flächenänderungen mit dem ersten Tag des folgenden
    Monats, andere mit dem ersten Tag des Kalendervierteljahres nach der Zustellung. Eine nicht gemeldete Flächenänderung ist
    »einer sonstigen Änderung gleichzuhalten«: Ob damit die sonstigen Flächenänderungen des Satzes 1 oder die sonstigen
    Änderungen des Satzes 4 (erst mit einem Bescheid) gemeint sind, sagt der Satz nicht (`none`).
    @key p23/abs5/satz1
    @key p23/abs5/satz2
    @key p23/abs5/satz4 -/
def aenderungWirksam (a : Aenderung) (tag : Datum) : Option Datum :=
  match a with
  | .flaeche => some (monatsErsterNach tag)
  | .flaecheNichtGemeldet => none
  | .bescheid => some (quartalsErsterNach tag)

/-! ## § 23c: Zu- und Abschläge -/

/-- Wer die Fläche bewirtschaftet, deren Zuschlag in Frage steht. -/
inductive Rolle where
  /-- Für diese Person ist der Einheitswertbescheid ausgestellt. -/
  | adressat
  /-- Rechtsnachfolge in das Eigentum am ganzen Betrieb. -/
  | rechtsnachfolgerGanz
  /-- Pächterin oder Pächter der bewerteten Fläche. -/
  | paechter
  deriving DecidableEq, Repr

/-- Die Umstände nach § 23c. -/
structure Zuschlag where
  /-- Flächenbezogener Zuschlag nach § 40 BewG (etwa Dauerkulturen). -/
  flaechenbezogen : Bool
  rolle : Rolle
  /-- Werden Flächen auf eigene Rechnung und Gefahr bewirtschaftet? -/
  flaechenBewirtschaftet : Bool
  /-- Würde bei Aufgabe oder wesentlicher Verringerung eine Grenze nur wegen solcher Zuschläge erreicht? -/
  grenzeNurDurchZuschlag : Bool
  /-- Antrag bei der AMA oder abweichende Bewirtschaftung nach der Aufgabe, oder eine Mitteilung mit Zuschlägen. -/
  amaOderMitteilung : Bool
  /-- Ist ein Einheitswertbescheid mit Stichtag nach der Aufgabe erlassen? -/
  neuerBescheid : Bool
  /-- Ist die Fläche, auf die sich der Zuschlag bezieht, verpachtet? -/
  flaecheVerpachtet : Bool

/-- § 23c Abs 1 bis 5: Ist der Zuschlag beim Versicherungswert dieser Person zu berücksichtigen? Flächenbezogene Zuschläge
    zählen für die Dauer der Verpachtung beim Pächter statt beim Verpächter (Abs 2) und sind trotz Abs 1 Z 4 zu
    berücksichtigen (Abs 4). Ohne bewirtschaftete Fläche
    wird nicht berücksichtigt (Z 3). Ein zur Gänze übernommener Betrieb nimmt die Zuschläge mit (Z 2).
    @key p23c/abs1/satz1
    @key p23c/abs1/z1
    @key p23c/abs1/z2
    @key p23c/abs1/z3
    @key p23c/abs1/z4
    @key p23c/abs2
    @key p23c/abs3/satz1
    @key p23c/abs4
    @key p23c/abs5 -/
def zuschlagBeruecksichtigt (z : Zuschlag) : Bool :=
  if !z.flaechenBewirtschaftet then false
  else if z.rolle = .paechter then z.flaechenbezogen
  else if z.flaechenbezogen then !z.flaecheVerpachtet
  else !(z.grenzeNurDurchZuschlag && !z.amaOderMitteilung && !z.neuerBescheid)

/-- Befund: Zugepachtete Flächen mit zwei Dritteln, ein ganz gepachteter Betrieb um ein Drittel vermindert, unter nahen
    Angehörigen voll. -/
theorem pacht_zwei_drittel :
    zugepachtet 10000 3000 false = 12000 ∧ zugepachtet 10000 3000 true = 13000 ∧
    ganzGepachtet 9000 false = 6000 ∧ ganzGepachtet 9000 true = 9000 ∧
    verpachtet 10000 3000 = 7000 ∧ erwerbVeraeusserung 10000 2000 500 = 11500 := by
  decide

/-- Befund: Flächenänderungen wirken ab dem folgenden Monatsersten, Bescheidänderungen ab dem folgenden Quartal. -/
theorem aenderung_wirksam :
    aenderungWirksam .flaeche ⟨2026, 3, 15⟩ = some ⟨2026, 4, 1⟩ ∧
    aenderungWirksam .flaeche ⟨2026, 12, 1⟩ = some ⟨2027, 1, 1⟩ ∧
    aenderungWirksam .bescheid ⟨2026, 3, 31⟩ = some ⟨2026, 4, 1⟩ ∧
    aenderungWirksam .bescheid ⟨2026, 4, 1⟩ = some ⟨2026, 7, 1⟩ ∧
    aenderungWirksam .bescheid ⟨2026, 6, 30⟩ = some ⟨2026, 7, 1⟩ ∧
    aenderungWirksam .bescheid ⟨2026, 7, 1⟩ = some ⟨2026, 10, 1⟩ ∧
    aenderungWirksam .bescheid ⟨2026, 9, 30⟩ = some ⟨2026, 10, 1⟩ ∧
    aenderungWirksam .bescheid ⟨2026, 10, 1⟩ = some ⟨2027, 1, 1⟩ ∧
    aenderungWirksam .flaecheNichtGemeldet ⟨2026, 3, 15⟩ = none := by
  decide

/-- Befund: Die Zuschläge folgen der Person, außer sie sind flächenbezogen. -/
theorem zuschlag_rollen :
    zuschlagBeruecksichtigt ⟨false, .adressat, true, false, false, false, false⟩ = true ∧
    zuschlagBeruecksichtigt ⟨false, .paechter, true, false, false, false, false⟩ = false ∧
    zuschlagBeruecksichtigt ⟨true, .paechter, true, true, false, false, false⟩ = true ∧
    zuschlagBeruecksichtigt ⟨false, .rechtsnachfolgerGanz, true, false, false, false, false⟩ = true ∧
    zuschlagBeruecksichtigt ⟨false, .adressat, false, false, false, false, false⟩ = false ∧
    zuschlagBeruecksichtigt ⟨false, .adressat, true, true, false, false, false⟩ = false ∧
    zuschlagBeruecksichtigt ⟨false, .adressat, true, true, true, false, false⟩ = true ∧
    zuschlagBeruecksichtigt ⟨false, .adressat, true, true, false, true, false⟩ = true ∧
    zuschlagBeruecksichtigt ⟨true, .adressat, true, true, false, false, false⟩ = true ∧
    zuschlagBeruecksichtigt ⟨true, .adressat, true, false, false, false, true⟩ = false ∧
    zuschlagBeruecksichtigt ⟨true, .paechter, true, false, false, false, true⟩ = true ∧
    zuschlagBeruecksichtigt ⟨false, .adressat, true, false, false, false, true⟩ = true := by
  decide

/-- Beispiele zur Art der Grundlage (Nicht-Leerheit). -/
example :
    betriebsGrundlage true false = .versicherungswert ∧ betriebsGrundlage true true = .einkuenfte ∧
    betriebsGrundlage false false = .einkuenfte ∧ nebenGrundlage false false = .pauschal ∧
    nebenGrundlage false true = .antrag ∧ nebenGrundlage true true = .einkuenfte ∧
    gesellschafterGrundlage true = some .einkuenfte ∧ gesellschafterGrundlage false = none ∧
    summe true [100, 200] = some 300 ∧ summe false [100] = none := by
  decide

/-- Beispiele zum Einheitswert und zur Vermutung: Der Erste des Nachweismonats ist offen. -/
example :
    mehrereBetriebe [5050, 1060] = 6100 ∧ anteil 10000 1 3 false = 3300 ∧ anteil 10000 1 3 true = 10000 ∧
    gesbrRegel true = .nachEigentumsanteil ∧ gesbrRegel false = .nachGesellschaftern ∧
    abgerundet 12345 = 12300 ∧
    flaechenVermutung true true ⟨2026, 4, 17⟩ none ⟨2026, 4, 1⟩ = .ja ∧
    flaechenVermutung true true ⟨2026, 4, 17⟩ none ⟨2026, 3, 31⟩ = .nein ∧
    flaechenVermutung false true ⟨2026, 4, 17⟩ none ⟨2026, 5, 1⟩ = .nein ∧
    flaechenVermutung true false ⟨2026, 4, 17⟩ none ⟨2026, 5, 1⟩ = .nein ∧
    flaechenVermutung true true ⟨2026, 4, 17⟩ (some ⟨2026, 8, 9⟩) ⟨2026, 7, 31⟩ = .ja ∧
    flaechenVermutung true true ⟨2026, 4, 17⟩ (some ⟨2026, 8, 9⟩) ⟨2026, 8, 1⟩ = .offen ∧
    flaechenVermutung true true ⟨2026, 4, 17⟩ (some ⟨2026, 8, 9⟩) ⟨2026, 8, 2⟩ = .nein ∧
    ertragswertBerechnungZulaessig true true = true ∧ ertragswertBerechnungZulaessig true false = false ∧
    ertragswertBerechnungZulaessig false true = false := by
  decide

/-- Flächenänderungen wirken am nächsten Monatsersten, nicht erst am Quartalsersten. -/
example : aenderungWirksam .flaeche ⟨2026, 2, 10⟩ = some ⟨2026, 3, 1⟩ := by decide

end AustrianLawLean.BSVG.Einheitswert
