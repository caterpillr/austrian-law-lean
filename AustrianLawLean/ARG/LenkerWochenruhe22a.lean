import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.DHG.Haftung

/-!
# Wöchentliche Ruhe der Lenkerinnen und Lenker (§§ 22a bis 22e ARG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Arbeitsruhegesetz (ARG, Gesetzesnummer `10008541`): § 22a (`NOR40081021`),
§ 22b (`NOR40269390`), § 22c (`NOR40166250`), § 22d (`NOR40192204`), § 22e (`NOR40081024`); die Fassung von § 22b gilt seit 31. Mai 2025. Frühere Fassung von § 22b (bis
30. Mai 2025), historisch: § 22b (`NOR12108825`).

Zitate:
* **§ 22a ARG:**
  * § 22a Abs 1 Satz 1: „Auf die Beschäftigung von Lenkern von Kraftfahrzeugen, die unter die Verordnung (EG) Nr. 561/2006 über die Harmonisierung bestimmter Sozialvorschriften im Straßenverkehr, ABl. Nr. L 102 vom 11.04.2006 S. 1, fallen, sind die §§ 2 bis 5 und 19 nicht anzuwenden, soweit diese auf die Dauer der wöchentlichen Ruhezeit Bezug nehmen.“
  * § 22a Abs 1 Satz 2: „Für diese Lenker gelten Vorschriften über die wöchentliche Ruhezeit nach Maßgabe dieser Verordnung auch auf Fahrtstrecken, die nicht unter Art. 2 Abs. 2 dieser Verordnung fallen.“
  * § 22a Abs 2 Satz 1: „Für den Kraftfahrlinienverkehr mit einer Linienstrecke von nicht mehr als 50 km sind die §§ 2 bis 5 und 19, soweit sie auf die Dauer der wöchentlichen Ruhezeit Bezug nehmen, dann nicht anzuwenden, wenn durch Kollektivvertrag oder Betriebsvereinbarung“
  * § 22a Abs 2 Z 1: „eine Verlängerung der täglichen Lenkzeit auf mehr als zweimal wöchentlich neun Stunden zugelassen wurde (§ 14a Abs. 1 AZG) oder“
  * § 22a Abs 2 Z 2: „eine Verlängerung der wöchentlichen Lenkzeit zugelassen wurde (§ 14a Abs. 2 AZG).“
  * § 22a Abs 2 Schlussteil: „In diesem Fall gelten stattdessen die §§ 22b und 22c.“
* **§ 22b ARG:**
  * § 22b Abs 1 Satz 1: „Der Lenker hat in jeder Woche Anspruch auf eine ununterbrochene wöchentliche Ruhezeit von mindestens 45 Stunden.“
  * § 22b Abs 1 Satz 2: „Diese wöchentliche Ruhezeit kann auf 36 zusammenhängende Stunden verkürzt werden.“
  * § 22b Abs 1 Satz 3: „Durch Kollektivvertrag kann zugelassen werden, daß die wöchentliche Ruhezeit außerhalb des Standortes des Fahrzeuges oder des Heimatortes des Lenkers auf 24 zusammenhängende Stunden verkürzt wird.“
  * § 22b Abs 1 Satz 4: „Jede Verkürzung ist durch eine zusammenhängende Ruhezeit auszugleichen, die vor Ende der auf die betreffende Woche folgenden dritten Woche zu nehmen ist.“
  * § 22b Abs 1 Satz 5: „Diese als Ausgleich zustehende Ruhezeit ist zusammen mit einer anderen mindestens achtstündigen Ruhezeit zu gewähren, und zwar über Verlangen des Lenkers am Aufenthaltsort des Fahrzeugs oder am Heimatort des Lenkers.“
  * § 22b Abs 2: „Eine wöchentliche Ruhezeit, die in einer Woche beginnt und in die darauffolgende Woche reicht, kann auch der zweiten Woche zugerechnet werden.“
  * § 22b Abs 3 Satz 1: „Zwischen zwei wöchentlichen Ruhezeiten dürfen höchstens sechs Tage liegen.“
  * § 22b Abs 3 Satz 2: „Durch Kollektivvertrag kann zugelassen werden, dass im Personengelegenheitsverkehr gemäß Art. 4 lit. na der Verordnung (EG) Nr. 561/2006 zwischen zwei wöchentlichen Ruhezeiten höchstens zwölf Tage liegen dürfen und die wöchentlichen Ruhezeiten in einem Durchrechnungszeitraum von zwei Wochen spätestens am Ende der zweiten Woche zusammen gewährt werden.“
* **§ 22c ARG:**
  * § 22c Satz 1: „Im Falle des § 22a Abs. 2 kann der Lenker, wenn es mit der Sicherheit im Straßenverkehr vereinbar ist, um einen geeigneten Halteplatz zu erreichen, von § 22b abweichen, soweit dies erforderlich ist, um die Sicherheit der Fahrgäste, des Fahrzeugs oder seiner Ladung zu gewährleisten.“
  * § 22c Satz 2: „Art und Grund der Abweichung sind zu vermerken“
  * § 22c Z 1: „auf dem Schaublatt, wenn das Fahrzeug mit einem analogen Fahrtenschreiber im Sinne von Art. 2 Abs. 2 lit. g der Verordnung (EU) Nr. 165/2014, über den Fahrtenschreiber im Straßenverkehr, ABl. Nr. L 60 vom 28.2.2014 S. 1, in der jeweils geltenden Fassung, ausgerüstet ist,“
  * § 22c Z 2: „auf dem Ausdruck des Kontrollgeräts, wenn das Fahrzeug mit einem digitalen Fahrtenschreiber im Sinne von Art. 2 Abs. 2 lit. h der Verordnung (EU) Nr. 165/2014, ausgerüstet ist,“
  * § 22c Z 3: „im Arbeitszeitplan in den Fällen des Art. 16 Abs. 1 der Verordnung (EG) Nr. 561/2006,“
  * § 22c Z 4: „in den Arbeitszeitaufzeichnungen in den übrigen Fällen.“
* **§ 22d ARG:**
  * § 22d: „Der Dienstzettel gemäß § 2 Abs. 2 Arbeitsvertragsrechts-Anpassungsgesetz (AVRAG), BGBl. Nr. 459/1993, hat neben allen dort genannten Angaben auch einen Hinweis auf die für die Lenkerin/den Lenker geltenden Vorschriften zur wöchentlichen Ruhezeit und Feiertagsruhe sowie auf die Möglichkeiten zur Einsichtnahme zu enthalten.“
* **§ 22e ARG:**
  * § 22e Satz 1: „Bei Schadenersatz- und Regressansprüchen zwischen Arbeitgebern und Lenkern gelten als Grund für die Minderung oder den gänzlichen Ausschluss von Ersatz- oder Regressansprüchen im Sinne des § 2 Abs. 2 Z 4 und 5 des Dienstnehmerhaftpflichtgesetzes, BGBl. Nr. 80/1965,“
  * § 22e Z 1: „ein Verstoß des Arbeitgebers gegen die Informationspflicht gemäß § 22d, oder“
  * § 22e Z 2: „ein Verstoß gegen die Bestimmungen über die wöchentliche Ruhezeit,“
  * § 22e Schlussteil: „es sei denn, dass diese Verstöße auf den Eintritt des Schadens oder die Schadenshöhe keinen Einfluss haben konnten.“
* **§ 22b Abs 3 Satz 2 bis 30. Mai 2025:** „Durch Kollektivvertrag kann zugelassen werden, daß im grenzüberschreitenden Personenverkehr mit Ausnahme des Linienverkehrs zwischen zwei wöchentlichen Ruhezeiten höchstens zwölf Tage liegen dürfen und die wöchentlichen Ruhezeiten in einem Durchrechnungszeitraum von zwei Wochen spätestens am Ende der zweiten Woche zusammen gewährt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Art 3 lit a der Verordnung (EG) Nr. 561/2006 (CELEX 32006R0561,
gelesen) nimmt den Linienverkehr mit einer Linienstrecke bis 50 km von der Verordnung aus.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚ARG §22a‘, ‚§22b‘, ‚§22c‘, ‚§22e‘: je 0 Treffer; ‚ARG §22d‘: 1 Treffer (zur früheren Fassung,
siehe unten). VwGH, Norm ‚ARG §22b‘ und ‚§22e‘: je 0 Treffer; ‚§22a‘: 1 Treffer. Volltext ‚§ 22e Arbeitsruhegesetz‘ (Justiz,
Entscheidungstexte): 0 Treffer. VwGH ‚§22c‘, ‚§22d‘ und VfGH nicht abgefragt.

* VwGH 18. Jänner 2016, Ro 2015/11/0005, `ECLI:AT:VWGH:2016:RO2015110005.J02`: Das Verwaltungsgericht ging unbedenklich davon aus, dass nach
  § 22a Abs 1 ARG die Verordnung (EG) Nr. 561/2006 und nicht das AETR maßgebend war (Zurückweisung; nicht wörtlich zitiert).
* OGH 9. September 1999, 8 ObA 116/99p, `ECLI:AT:OGH0002:1999:RS0112423`: »§ 22d ARG wirkt nicht zurück.« Die Entscheidung betrifft § 22d in
  der Fassung BGBl I Nr 5/1997 (Arbeit am Samstag, heute § 22f), nicht die Informationspflicht des heutigen § 22d.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 22b gilt nach § 22a Abs 2 nur für den Kraftfahrlinienverkehr bis 50 km. § 22b Abs 3 Satz 2 erlaubt zwölf Tage aber für den
  Personengelegenheitsverkehr (davor den grenzüberschreitenden Personenverkehr ohne Linienverkehr). Der Satz passt nicht zum Geltungsbereich;
  liegen seine Voraussetzungen vor, bleibt das Ergebnis offen.
* § 22b Abs 2: Die Ruhe ‚kann auch der zweiten Woche zugerechnet werden‘. Ob damit ein Wahlrecht zwischen beiden Wochen gemeint ist oder ob
  dieselbe Ruhe für beide zählt, sagt der Text nicht eindeutig. Das Modell rechnet sie jeder der beiden Wochen einzeln zu; zählt sie schon für
  die andere, bleibt das Ergebnis offen. Art 8 Abs 9 der Verordnung (EG) Nr. 561/2006 (CELEX 32006R0561, gelesen) regelt es für ihren
  Bereich ausdrücklich: für eine der beiden Wochen, nicht für beide.
* § 22b Abs 1 Satz 4: ‚Jede Verkürzung ist … auszugleichen‘. Wie viel auszugleichen ist, sagt der Text nicht ausdrücklich; das Modell nimmt die
  Differenz zu 45 Stunden.
* § 22b Abs 1 Satz 4: ‚vor Ende … zu nehmen‘. Beginnt die Ausgleichsruhe vor Ablauf und endet danach, bleibt das Ergebnis offen.

## Befunde

* **Ein Weg für die Frage nach dem Regelwerk (`arg_lenker_regelwerk`):** Fällt das Fahrzeug unter die Verordnung, gilt ihre Wochenruhe; im
  Linienverkehr bis 50 km gelten die §§ 22b und 22c nur, wenn Kollektivvertrag oder Betriebsvereinbarung längere Lenkzeiten zulassen; sonst
  bleibt es bei den §§ 2 bis 5 und 19.
* **Verkürzung auf 24 Stunden nur unterwegs (`arg_lenker_dauer`):** Mit Kollektivvertrag, und nur außerhalb von Standort und Heimatort.
* **Sechs oder zwölf Tage (`arg_lenker_zwoelf_tage`):** Höchstens sechs Tage zwischen zwei Wochenruhen. Ob ein Kollektivvertrag im
  Linienverkehr bis 50 km zwölf Tage zulassen kann, ist offen.
* **Nur im Fall des § 22a Abs 2 (`arg_lenker_nur_paragraph22b`):** Außerhalb dieses Falls geben die Funktionen zu § 22b keine Antwort.
* **Eine Ruhe über zwei Wochen (`arg_lenker_zweite_woche`):** Sie kann für eine der beiden Wochen zählen; für beide zugleich ist offen.
* **Haftung (`arg_lenker_haftung`):** Ein Verstoß ist nur dort ein Minderungsgrund, wo das Dienstnehmerhaftpflichtgesetz gilt; sonst offen.
* **Beweislast (§ 22e):** Zu ihr sagt das Modell nichts.

**Annahmen:** Zeiten in Minuten; Wochen von Montag bis Sonntag; das Ende einer Frist rückt an freien Tagen nicht weiter. Funktionen ohne Datum
rechnen die gelesene Fassung.

## Nicht modelliert


* Art 8 der Verordnung (EG) Nr. 561/2006 (Wochenruhe der Lenker, die unter die Verordnung fallen).
* Die Regeln des Arbeitszeitgesetzes für Lenkerinnen und Lenker.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22a bis 22e ARG, VwGH Ro 2015/11/0005, OGH 8 ObA 116/99p | `arg_lenker_regelwerk`, `arg_lenker_dauer`, `arg_lenker_ausgleich`, `arg_lenker_zwoelf_tage`, `arg_lenker_haftung`

set_option autoImplicit false

namespace AustrianLawLean.ARG.LenkerWochenruhe22a

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Tag, ab dem die §§ 22a und 22c bis 22f in der gelesenen Fassung gelten (§ 33a Abs 12).
    @key p33a/abs12 -/
def abschnittAb : Datum := ⟨2007, 4, 11⟩

/-! ## § 22a: Welches Regelwerk? -/

/-- Woher die Regel über die Dauer der Wochenruhe kommt. -/
inductive Regelwerk where
  /-- Verordnung (EG) Nr. 561/2006. -/
  | verordnung561
  /-- §§ 22b und 22c ARG. -/
  | paragraph22b
  /-- §§ 2 bis 5 und 19 ARG. -/
  | paragraph2bis5und19
  deriving DecidableEq, Repr

/-- § 22a: Welches Regelwerk gilt für die Dauer der wöchentlichen Ruhezeit? `unterVO561`: Fahrzeug fällt unter die Verordnung (dann nach deren
    Maßgabe, auch auf Strecken, die sie selbst nicht erfasst); `linieBis50km`: Kraftfahrlinienverkehr mit höchstens 50 km; die beiden letzten:
    Kollektivvertrag oder Betriebsvereinbarung lässt die tägliche oder die wöchentliche Lenkzeit nach § 14a AZG länger zu. Linienverkehr bis
    50 km fällt nicht unter die Verordnung: beides zugleich ist unmöglich (`none`), ebenso vor dem 11. April 2007.
    @key p22a/abs1/satz1
    @key p22a/abs1/satz2
    @key p22a/abs2/satz1
    @key p22a/abs2/z1
    @key p22a/abs2/z2
    @key p22a/abs2/s1 -/
def wochenruheRegelwerk (tag : Datum) (unterVO561 linieBis50km taeglichVerlaengert woechentlichVerlaengert : Bool) : Option Regelwerk :=
  if Datum.lt tag abschnittAb || (unterVO561 && linieBis50km) then none
  else if unterVO561 then some .verordnung561
  else if linieBis50km && (taeglichVerlaengert || woechentlichVerlaengert) then some .paragraph22b
  else some .paragraph2bis5und19

/-! ## § 22b: Dauer, Ausgleich, Abstand -/

/-- Art der wöchentlichen Ruhe nach § 22b Abs 1. -/
inductive Ruheart22b where
  | voll
  | verkuerztAuf36
  | verkuerztAuf24
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 22b Abs 1 Satz 1 bis 3: 45 Stunden; Verkürzung auf 36; auf 24 nur, wenn der Kollektivvertrag es zulässt (`kv24`) und die Ruhe außerhalb
    des Standortes des Fahrzeugs oder des Heimatortes verbracht wird (`auswaerts`). § 22b gilt nur im Fall des § 22a Abs 2 (`paragraph22b`),
    sonst `none`.
    @key p22b/abs1/satz1
    @key p22b/abs1/satz2
    @key p22b/abs1/satz3 -/
def ruhezeit22b (regel : Regelwerk) (minuten : Nat) (kv24 auswaerts : Bool) : Option Ruheart22b :=
  if regel ≠ .paragraph22b then none
  else if 45 * 60 ≤ minuten then some .voll
  else if 36 * 60 ≤ minuten then some .verkuerztAuf36
  else if 24 * 60 ≤ minuten ∧ kv24 ∧ auswaerts then some .verkuerztAuf24
  else some .unzulaessig

/-- § 22b Abs 1 Satz 4 (Lesart): auszugleichende Minuten, die Differenz zu 45 Stunden. -/
def ausgleichMinuten (minuten : Nat) : Nat := 45 * 60 - minuten

/-- § 22b Abs 1 Satz 4: Letzter Tag der auf die Woche der Verkürzung folgenden dritten Woche (Sonntag). -/
def ausgleichBis (tagInWoche : Datum) : Datum := Datum.ofTag (tagInWoche.toTag - tagInWoche.wochentag + 27)

/-- § 22b Abs 1 Satz 4: Wurde die Ausgleichsruhe (erster Tag `beginn`, letzter Tag `ende`) rechtzeitig genommen? `none`: Ende vor Beginn oder
    Beginn vor der Woche der Verkürzung oder § 22b gilt nicht (`regel`).
    @key p22b/abs1/satz4 -/
def ausgleichRechtzeitig (regel : Regelwerk) (tagInWoche beginn ende : Datum) : Option Wertung :=
  if regel ≠ .paragraph22b then none
  else if ende.toTag < beginn.toTag ∨ beginn.toTag < tagInWoche.toTag - tagInWoche.wochentag then none
  else some (if ende.toTag ≤ (ausgleichBis tagInWoche).toTag then .ja
    else if (ausgleichBis tagInWoche).toTag < beginn.toTag then .nein else .offen)

/-- § 22b Abs 1 Satz 5: Ein Block von `block` Minuten enthält eine andere Ruhezeit von mindestens acht Stunden und dazu den Ausgleich. `none`:
    § 22b gilt nicht (`regel`). -/
def ausgleichBlockOk (regel : Regelwerk) (block andereRuhe ausgleich : Nat) : Option Bool :=
  if regel ≠ .paragraph22b then none else some (decide (8 * 60 ≤ andereRuhe) && decide (andereRuhe + ausgleich ≤ block))

/-- Ort der Ausgleichsruhe. -/
inductive Ort where
  | fahrzeug
  | heimatort
  | anderer
  deriving DecidableEq, Repr

/-- § 22b Abs 1 Satz 5: Verlangt die Person den Aufenthaltsort des Fahrzeugs oder den Heimatort, ist der Ausgleich dort zu gewähren. Ohne
    Verlangen, bei einem anderen verlangten Ort oder wenn § 22b nicht gilt (`regel`), sagt der Satz nichts (`none`).
    @key p22b/abs1/satz5 -/
def ausgleichOrtOk (regel : Regelwerk) (verlangt : Option Ort) (gewaehrtAm : Ort) : Option Bool :=
  if regel ≠ .paragraph22b then none
  else match verlangt with
  | some .fahrzeug => some (decide (gewaehrtAm = .fahrzeug))
  | some .heimatort => some (decide (gewaehrtAm = .heimatort))
  | _ => none

/-- § 22b Abs 2: Eine Ruhe, die in einer Woche beginnt und in die folgende reicht, kann der einen oder der anderen Woche zugerechnet werden.
    `woche`: ein Tag der Woche, nach der gefragt wird; `schonDerAnderenZugerechnet`: Die Ruhe zählt bereits für die andere der beiden Wochen.
    Dass sie dann für beide zählt, sagt der Text nicht eindeutig (`offen`). `none`: Die Ruhe reicht nicht in die folgende Woche oder § 22b gilt
    nicht (`regel`).
    @key p22b/abs2 -/
def zurechenbarZurWoche (regel : Regelwerk) (beginn ende woche : Datum) (schonDerAnderenZugerechnet : Bool) : Option Wertung :=
  if regel = .paragraph22b ∧ ende.toTag - ende.wochentag = beginn.toTag - beginn.wochentag + 7 then
    some (if woche.toTag - woche.wochentag = beginn.toTag - beginn.wochentag ∨
        woche.toTag - woche.wochentag = ende.toTag - ende.wochentag then (if schonDerAnderenZugerechnet then .offen else .ja)
      else .nein)
  else none

/-- Tag, ab dem die heutige Fassung von § 22b Abs 3 gilt (§ 33a Abs 31: Tag nach der Kundmachung).
    @key p33a/abs31/satz1 -/
def abstandNeuAb : Datum := ⟨2025, 5, 31⟩

/-- § 22b Abs 3: Liegen zwischen zwei wöchentlichen Ruhezeiten zulässig viele Tage? Höchstens sechs. Satz 2 lässt mit Kollektivvertrag
    zwölf Tage zu, wenn die Fahrt qualifiziert ist (heute Personengelegenheitsverkehr, vor dem 31. Mai 2025 grenzüberschreitender
    Personenverkehr ohne Linienverkehr) und die Ruhezeiten spätestens am Ende der zweiten Woche zusammen gewährt werden. § 22b selbst gilt aber
    nur im Linienverkehr bis 50 km: Liegen alle Voraussetzungen vor, ist das Ergebnis deshalb `offen`. `none`: vor dem 11. April 2007 oder
    § 22b gilt nicht (`regel`).
    @key p22b/abs3/satz1
    @key p22b/abs3/satz2 -/
def abstandOk (tag : Datum) (regel : Regelwerk) (tage : Nat)
    (kvZwoelfTage zusammenNachZweiWochen gelegenheitsverkehr grenzueberschreitendOhneLinie : Bool) : Option Wertung :=
  if Datum.lt tag abschnittAb || decide (regel ≠ .paragraph22b) then none
  else
    let qualifiziert := if Datum.lt tag abstandNeuAb then grenzueberschreitendOhneLinie else gelegenheitsverkehr
    some (if tage ≤ 6 then .ja
      else if decide (tage ≤ 12) && kvZwoelfTage && zusammenNachZweiWochen && qualifiziert then .offen else .nein)

/-! ## § 22c: Abweichen um einen Halteplatz zu erreichen -/

/-- § 22c Satz 1: Darf die Person von § 22b abweichen? Nur im Fall des § 22a Abs 2 (`paragraph22b`), um einen geeigneten Halteplatz zu
    erreichen, wenn es mit der Verkehrssicherheit vereinbar und für die Sicherheit von Fahrgästen, Fahrzeug oder Ladung erforderlich ist.
    Außerhalb dieses Falls sagt § 22c nichts (`none`).
    @key p22c/t1/satz1 -/
def abweichung22c (regel : Regelwerk) (umHalteplatzZuErreichen : Bool) (sicherheitVereinbar erforderlich : Wertung) : Option Wertung :=
  if regel = .paragraph22b then some (.und (.ofBool umHalteplatzZuErreichen) (.und sicherheitVereinbar erforderlich)) else none

/-- Ausrüstung des Fahrzeugs. -/
inductive Fahrtenschreiber where
  | analog
  | digital
  | keiner
  deriving DecidableEq, Repr

/-- Wo Art und Grund der Abweichung zu vermerken sind. -/
inductive Vermerkort where
  | schaublatt
  | ausdruck
  | arbeitszeitplan
  | arbeitszeitaufzeichnungen
  deriving DecidableEq, Repr

/-- § 22c Satz 2: Wo wird vermerkt? `art16Abs1`: Fall des Art 16 Abs 1 der Verordnung (EG) Nr. 561/2006.
    @key p22c/t1/satz2
    @key p22c/z1
    @key p22c/z2
    @key p22c/z3
    @key p22c/z4 -/
def vermerkOrt (f : Fahrtenschreiber) (art16Abs1 : Bool) : Vermerkort :=
  match f with
  | .analog => .schaublatt
  | .digital => .ausdruck
  | .keiner => if art16Abs1 then .arbeitszeitplan else .arbeitszeitaufzeichnungen

/-! ## § 22d und § 22e -/

/-- Tag, ab dem § 22d in der gelesenen Fassung gilt (§ 33a Abs 24).
    @key p33a/abs24/satz1 -/
def dienstzettelAb : Datum := ⟨2017, 7, 1⟩

/-- § 22d: Enthält der Dienstzettel die zusätzlichen Hinweise (Vorschriften zur Wochen- und Feiertagsruhe, Möglichkeiten der Einsicht)?
    `lenker`: Person fällt unter Abschnitt 5a. Vor dem 1. Juli 2017 oder für andere `none`.
    @key p22d/t1 -/
def dienstzettelHinweiseOk (tag : Datum) (lenker ruheVorschriften einsicht : Bool) : Option Bool :=
  if Datum.lt tag dienstzettelAb || !lenker then none else some (ruheVorschriften && einsicht)

/-- § 22e: Ist ein Verstoß des Arbeitgebers gegen die Informationspflicht (§ 22d) oder gegen die Wochenruhe ein Grund, Ersatz- oder
    Regressansprüche nach § 2 Abs 2 Z 4 und 5 DHG zu mindern oder auszuschließen? Ja, außer er konnte den Schaden nicht beeinflussen
    (`konnteBeeinflussen`). Wo das DHG nicht gilt (`DHG.Haftung.geltung`), sagt § 22e nichts Sicheres (`offen`). Ohne Verstoß oder vor dem
    11. April 2007 `none`.
    @key p22e/t1/satz1
    @key p22e/z1
    @key p22e/z2
    @key p22e/s1 -/
def minderungsgrund22e (tag : Datum) (person : DHG.Haftung.Person) (organInVollziehung beiDienstleistung : Bool)
    (verstossInfo verstossRuhe : Bool) (konnteBeeinflussen : Wertung) : Option Wertung :=
  if Datum.lt tag abschnittAb || !(verstossInfo || verstossRuhe) then none
  else some (if (DHG.Haftung.geltung person organInVollziehung beiDienstleistung).gilt then konnteBeeinflussen else .offen)

/-! ## Sätze -/

/-- Die Entscheidung über das Regelwerk in allen Fällen. -/
theorem arg_lenker_regelwerk :
    wochenruheRegelwerk ⟨2026, 9, 1⟩ true false true true = some .verordnung561 ∧
    wochenruheRegelwerk ⟨2026, 9, 1⟩ false true true false = some .paragraph22b ∧
    wochenruheRegelwerk ⟨2026, 9, 1⟩ false true false true = some .paragraph22b ∧
    wochenruheRegelwerk ⟨2026, 9, 1⟩ false true false false = some .paragraph2bis5und19 ∧
    wochenruheRegelwerk ⟨2026, 9, 1⟩ false false true true = some .paragraph2bis5und19 ∧
    wochenruheRegelwerk ⟨2026, 9, 1⟩ true true true true = none ∧
    wochenruheRegelwerk ⟨2007, 4, 11⟩ true false false false = some .verordnung561 ∧
    wochenruheRegelwerk ⟨2007, 4, 10⟩ true false false false = none := by
  decide +kernel

/-- Dauer an den Grenzen; 24 Stunden nur mit Kollektivvertrag und auswärts. -/
theorem arg_lenker_dauer :
    ruhezeit22b .paragraph22b (45 * 60) false false = some .voll ∧
    ruhezeit22b .paragraph22b (45 * 60 - 1) false false = some .verkuerztAuf36 ∧
    ruhezeit22b .paragraph22b (36 * 60) false false = some .verkuerztAuf36 ∧
    ruhezeit22b .paragraph22b (36 * 60 - 1) false false = some .unzulaessig ∧
    ruhezeit22b .paragraph22b (24 * 60) true true = some .verkuerztAuf24 ∧
    ruhezeit22b .paragraph22b (24 * 60) true false = some .unzulaessig ∧
    ruhezeit22b .paragraph22b (24 * 60) false true = some .unzulaessig ∧
    ruhezeit22b .paragraph22b (24 * 60 - 1) true true = some .unzulaessig ∧
    ausgleichMinuten (36 * 60) = 9 * 60 ∧ ausgleichMinuten (45 * 60) = 0 := by
  decide

/-- Außerhalb des § 22a Abs 2 (Verordnung oder §§ 2 bis 5 und 19) geben die Funktionen zu § 22b keine Antwort, auch nicht zu zwölf Tagen. -/
theorem arg_lenker_nur_paragraph22b :
    ruhezeit22b .verordnung561 (45 * 60) false false = none ∧ ruhezeit22b .paragraph2bis5und19 (45 * 60) false false = none ∧
    ausgleichRechtzeitig .verordnung561 ⟨2026, 9, 9⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 4⟩ = none ∧
    ausgleichBlockOk .verordnung561 (17 * 60) (8 * 60) (9 * 60) = none ∧
    ausgleichOrtOk .paragraph2bis5und19 (some .heimatort) .heimatort = none ∧
    zurechenbarZurWoche .verordnung561 ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ ⟨2026, 9, 8⟩ false = none ∧
    abstandOk ⟨2026, 9, 1⟩ .verordnung561 12 true true true false = none ∧
    abstandOk ⟨2026, 9, 1⟩ .paragraph2bis5und19 3 false false false false = none := by
  decide +kernel

/-- Frist des Ausgleichs: Verkürzung in der Woche vom 7. bis 13. September 2026, Ausgleich bis Sonntag, 4. Oktober 2026. -/
theorem arg_lenker_ausgleich :
    ausgleichBis ⟨2026, 9, 7⟩ = ⟨2026, 10, 4⟩ ∧ ausgleichBis ⟨2026, 9, 13⟩ = ⟨2026, 10, 4⟩ ∧
    ausgleichRechtzeitig .paragraph22b ⟨2026, 9, 9⟩ ⟨2026, 10, 3⟩ ⟨2026, 10, 4⟩ = some .ja ∧
    ausgleichRechtzeitig .paragraph22b ⟨2026, 9, 9⟩ ⟨2026, 10, 4⟩ ⟨2026, 10, 5⟩ = some .offen ∧
    ausgleichRechtzeitig .paragraph22b ⟨2026, 9, 9⟩ ⟨2026, 10, 5⟩ ⟨2026, 10, 6⟩ = some .nein ∧
    ausgleichRechtzeitig .paragraph22b ⟨2026, 9, 9⟩ ⟨2026, 9, 7⟩ ⟨2026, 9, 8⟩ = some .ja ∧
    ausgleichRechtzeitig .paragraph22b ⟨2026, 9, 9⟩ ⟨2026, 9, 6⟩ ⟨2026, 9, 8⟩ = none ∧
    ausgleichRechtzeitig .paragraph22b ⟨2026, 9, 9⟩ ⟨2026, 9, 20⟩ ⟨2026, 9, 19⟩ = none ∧
    ausgleichRechtzeitig .paragraph22b ⟨2026, 9, 9⟩ ⟨2026, 9, 20⟩ ⟨2026, 9, 20⟩ = some .ja := by
  decide +kernel

/-- Zusammen mit mindestens acht Stunden Ruhe; Ort nur bei Verlangen. -/
theorem arg_lenker_ausgleich_block :
    ausgleichBlockOk .paragraph22b (17 * 60) (8 * 60) (9 * 60) = some true ∧
    ausgleichBlockOk .paragraph22b (17 * 60 - 1) (8 * 60) (9 * 60) = some false ∧
    ausgleichBlockOk .paragraph22b (20 * 60) (8 * 60 - 1) (9 * 60) = some false ∧
    ausgleichOrtOk .paragraph22b (some .heimatort) .heimatort = some true ∧
    ausgleichOrtOk .paragraph22b (some .heimatort) .fahrzeug = some false ∧
    ausgleichOrtOk .paragraph22b (some .fahrzeug) .fahrzeug = some true ∧
    ausgleichOrtOk .paragraph22b (some .fahrzeug) .anderer = some false ∧
    ausgleichOrtOk .paragraph22b none .anderer = none ∧ ausgleichOrtOk .paragraph22b (some .anderer) .anderer = none := by
  decide

/-- Eine Ruhe von Samstag, 12. September, bis Montag, 14. September 2026, kann für die eine oder die andere Woche zählen; für beide ist offen. -/
theorem arg_lenker_zweite_woche :
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ ⟨2026, 9, 8⟩ false = some .ja ∧
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ ⟨2026, 9, 18⟩ false = some .ja ∧
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ ⟨2026, 9, 18⟩ true = some .offen ∧
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ ⟨2026, 9, 8⟩ true = some .offen ∧
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ ⟨2026, 9, 21⟩ false = some .nein ∧
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 14⟩ ⟨2026, 9, 21⟩ true = some .nein ∧
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 13⟩ ⟨2026, 9, 8⟩ false = none := by
  decide +kernel

/-- Sechs Tage; mit Kollektivvertrag und allen Voraussetzungen des zweiten Satzes ist zwölf offen, seit 31. Mai 2025 im Gelegenheitsverkehr. -/
theorem arg_lenker_zwoelf_tage :
    abstandOk ⟨2026, 9, 1⟩ .paragraph22b 6 false false false false = some .ja ∧
    abstandOk ⟨2026, 9, 1⟩ .paragraph22b 7 false true true true = some .nein ∧
    abstandOk ⟨2026, 9, 1⟩ .paragraph22b 12 true true true false = some .offen ∧
    abstandOk ⟨2026, 9, 1⟩ .paragraph22b 13 true true true false = some .nein ∧
    abstandOk ⟨2026, 9, 1⟩ .paragraph22b 12 true false true false = some .nein ∧
    abstandOk ⟨2026, 9, 1⟩ .paragraph22b 12 true true false true = some .nein ∧
    abstandOk ⟨2025, 5, 30⟩ .paragraph22b 12 true true true false = some .nein ∧
    abstandOk ⟨2025, 5, 30⟩ .paragraph22b 12 true true false true = some .offen ∧
    abstandOk ⟨2025, 5, 31⟩ .paragraph22b 12 true true true false = some .offen ∧
    abstandOk ⟨2007, 4, 10⟩ .paragraph22b 1 true true true true = none := by
  decide +kernel

/-- Abweichung nur im Fall des § 22a Abs 2; Vermerk je nach Fahrtenschreiber. -/
theorem arg_lenker_abweichung :
    abweichung22c .paragraph22b true .ja .ja = some .ja ∧ abweichung22c .paragraph22b false .ja .ja = some .nein ∧
    abweichung22c .paragraph22b true .nein .ja = some .nein ∧ abweichung22c .paragraph22b true .ja .offen = some .offen ∧
    abweichung22c .verordnung561 true .ja .ja = none ∧
    vermerkOrt .analog false = .schaublatt ∧ vermerkOrt .digital false = .ausdruck ∧
    vermerkOrt .keiner true = .arbeitszeitplan ∧ vermerkOrt .keiner false = .arbeitszeitaufzeichnungen := by
  decide

/-- Dienstzettel und Minderungsgrund: ohne Verstoß keine Aussage, ohne möglichen Einfluss kein Grund, außerhalb des DHG offen. -/
theorem arg_lenker_haftung :
    dienstzettelHinweiseOk ⟨2026, 9, 1⟩ true true true = some true ∧ dienstzettelHinweiseOk ⟨2026, 9, 1⟩ true true false = some false ∧
    dienstzettelHinweiseOk ⟨2026, 9, 1⟩ true false true = some false ∧ dienstzettelHinweiseOk ⟨2026, 9, 1⟩ false true true = none ∧
    dienstzettelHinweiseOk ⟨2017, 6, 30⟩ true true true = none ∧
    minderungsgrund22e ⟨2026, 9, 1⟩ .dienstnehmer false true true false .ja = some .ja ∧
    minderungsgrund22e ⟨2026, 9, 1⟩ .dienstnehmer false true false true .nein = some .nein ∧
    minderungsgrund22e ⟨2026, 9, 1⟩ .dienstnehmer false true false true .offen = some .offen ∧
    minderungsgrund22e ⟨2026, 9, 1⟩ .sonstige false true true true .ja = some .offen ∧
    minderungsgrund22e ⟨2026, 9, 1⟩ .dienstnehmer true true true true .ja = some .offen ∧
    minderungsgrund22e ⟨2026, 9, 1⟩ .dienstnehmer false false true true .nein = some .offen ∧
    minderungsgrund22e ⟨2026, 9, 1⟩ .dienstnehmer false true false false .ja = none ∧
    minderungsgrund22e ⟨2007, 4, 10⟩ .dienstnehmer false true true true .ja = none := by
  decide +kernel

/-- Die ersten Tage, für die eine Antwort kommt, und eine Ruhe bis Dienstag. -/
theorem arg_lenker_stichtage :
    abstandOk ⟨2007, 4, 11⟩ .paragraph22b 6 false false false false = some .ja ∧
    minderungsgrund22e ⟨2007, 4, 11⟩ .dienstnehmer false true true false .ja = some .ja ∧
    dienstzettelHinweiseOk ⟨2017, 7, 1⟩ true true true = some true ∧
    zurechenbarZurWoche .paragraph22b ⟨2026, 9, 12⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 18⟩ false = some .ja := by
  decide +kernel

end AustrianLawLean.ARG.LenkerWochenruhe22a
