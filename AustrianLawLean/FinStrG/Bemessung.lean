import AustrianLawLean.FinStrG.Strafarten
import AustrianLawLean.StGB.Strafbemessung

/-!
# Strafbemessung, Vorhaft, Jugendliche, Verwarnung (§§ 23, 24, 25 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 23 `NOR40216012`, § 24 `NOR40246339`, § 25 `NOR40088711`.

* **§ 23 Abs 1:** „Grundlage für die Bemessung der Strafe ist die Schuld des Täters.“
* **§ 23 Abs 2:** Erschwerungs- und Milderungsgründe sind abzuwägen, „soweit sie nicht schon die Strafdrohung bestimmen“. „Dabei ist darauf Bedacht zu nehmen, ob es dem Täter darauf angekommen ist, sich oder einem Verband, als dessen Entscheidungsträger er gehandelt hat, durch die wiederkehrende Begehung der Tat eine nicht nur geringfügige fortlaufende Einnahme zu verschaffen. Eine wiederkehrende Begehung liegt vor, wenn der Täter bereits zwei solche Taten begangen hat oder einmal wegen einer solchen Tat bestraft worden ist.“ Seit 23. Juli 2019; davor gab es dafür § 38 (gewerbsmäßige Begehung).
* **§ 23 Abs 4:** „Bei Finanzvergehen, deren Strafdrohung sich nach einem Wertbetrag richtet, hat die Bemessung der Geldstrafe mit mindestens einem Zehntel des Höchstmaßes der angedrohten Geldstrafe zu erfolgen. Die Bemessung einer diesen Betrag unterschreitenden Geldstrafe aus besonderen Gründen ist zulässig, wenn die Ahndung der Finanzvergehen nicht dem Gericht obliegt.“ Vom 5. Juni 2004 bis 31. Dezember 2010 (`NOR40051964`) durfte auch das Gericht aus besonderen Gründen darunter bleiben: „nur zulässig, wenn besondere Gründe vorliegen“. Davor gab es keine solche Untergrenze.
* **§ 23 Abs 5:** Verwahrung und Untersuchungshaft sind anzurechnen, wenn der Täter sie „a) in dem Verfahren wegen des Finanzvergehens, für das er bestraft wird, oder b) sonst nach der Begehung dieser Tat wegen des Verdachts eines Finanzvergehens oder, bei Anrechnung durch das Gericht, wegen des Verdachts einer anderen mit Strafe bedrohten Handlung erlitten hat, jedoch in beiden Fällen nur, soweit die Haft nicht bereits auf eine andere Strafe angerechnet oder der Verhaftete dafür entschädigt worden ist. Wird auf mehrere Strafen erkannt, so hat die Anrechnung zunächst auf diejenigen Strafen zu erfolgen, die nicht bedingt nachgesehen werden, im übrigen zunächst auf die Freiheitsstrafe, sodann auf die Geldstrafe und schließlich auf den Wertersatz.“
* **§ 23 Abs 6:** „Für die Anrechnung der Vorhaft auf die Geldstrafe und den Wertersatz sind die an deren Stelle tretenden Ersatzfreiheitsstrafen maßgebend.“
* **§ 23 Abs 7:** „Hat der Täter für die Tat, derentwegen er im Inland bestraft wird, schon im Ausland eine Strafe verbüßt, so ist sie auf die im Inland verhängte Strafe anzurechnen.“ Seit 1. Jänner 1995.
* **§ 24 Abs 1:** Für Jugendstraftaten vor Gericht gelten „die §§ 5 Z 6, 7, 8 Abs. 1 und 2, und §§ 12 bis 16 des Jugendgerichtsgesetzes 1988 mit der Maßgabe, dass § 204 StPO nicht anzuwenden ist“.
* **§ 24 Abs 2:** „Für Jugendstraftaten, die von der Finanzstrafbehörde zu ahnden sind, gelten die §§ 5 Z 6 und 13 bis 15 des Jugendgerichtsgesetzes 1988 sinngemäß.“
* **§ 25 Abs 1:** „Die Finanzstrafbehörde hat von der Einleitung oder von der weiteren Durchführung eines Finanzstrafverfahrens und von der Verhängung einer Strafe abzusehen, wenn das Verschulden des Täters geringfügig ist und die Tat keine oder nur unbedeutende Folgen nach sich gezogen hat. Sie hat jedoch dem Täter mit Bescheid eine Verwarnung zu erteilen, wenn dies geboten ist, um ihn von weiteren Finanzvergehen abzuhalten.“
* **§ 25 Abs 2:** Unter denselben Voraussetzungen „können“ die Abgabenbehörden „von der Erstattung einer Anzeige (§ 80) absehen“. Abs 3 verwies bis 31. Dezember 2007 für das Gericht auf § 42 StGB.

Der Parameter `recht` ist der Tag, dessen Fassung gilt.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 23 (Justiz 43, VwGH 119, VfGH 2 Treffer), § 24 (Justiz 1), § 25 (VwGH 37); in Entscheidungstexten der Justiz ‚§ 23 Abs 2 FinStrG UND wiederkehrende‘ (24). Gelesen sind je Abfrage bis zu zwanzig. Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH RS0086302, RS0086318:** Die Höhe des Wertbetrags bestimmt schon die Strafdrohung und darf nicht zusätzlich erschweren. **OGH RS0085962:** Dasselbe gilt für das Zusammentreffen zweier Finanzvergehen, wenn es die Drohung erhöht hat. Dagegen lässt RS0086300 die Begehung zweier verschiedener Finanzvergehen durch eine Tat als erschwerend gelten. Ob ein Umstand die Drohung bestimmt, ist deshalb eine Eingabe.
* **OGH 13 Os 27/20z:** Die Absicht wiederkehrender Begehung ist seit 23. Juli 2019 nur noch ein Erschwerungsgrund und hebt den Strafrahmen nicht mehr.
* **OGH RS0125615** (zur Fassung von 2004 bis 2010): § 23 Abs 4 ändert nicht den Strafsatz. **OGH RS0132216:** Treffen Taten vor und nach 1. Jänner 2011 zusammen, gilt Abs 4 in der neuen Fassung. **VfGH G 49/2017:** Die Höchstdrohung der Abgabenhinterziehung ist nicht unsachlich, die Mindeststrafe nicht unverhältnismäßig.
* **VwGH 2008/15/0284:** Dass der Täter kein Vermögen hat, steht einer Bestrafung nicht entgegen; eine unverhältnismäßig lange Verfahrensdauer mildert.
* **VwGH 91/13/0210:** Die beiden Voraussetzungen des § 25 müssen zugleich vorliegen; Beträge mehrerer Jahre werden nicht aufgeteilt; die Begünstigung der Wiedergutmachung in § 42 StGB lässt sich nicht übertragen. **VwGH 2002/16/0151:** Spätere Entrichtung macht die Folgen nicht unbedeutend; bei Vorsatz ist das Verschulden nur unter besonderen Umständen geringfügig.
* **VwGH 98/16/0199:** Bei rund 23 000 S Verkürzung (rund 1 670 Euro) sind die Folgen nicht mehr unbedeutend, ebenso bei rund 37 000 Euro (**2010/16/0201**) und 43 000 Euro (**2011/16/0161**). Eine untere Grenze ist nicht gefunden. `folgenUnbedeutendNachBetrag` sagt erst ab 1 700 Euro `nein`: Die Entscheidung nennt den Betrag nur ungefähr, deshalb ist aufgerundet; darunter bleibt es `offen`.
* **OGH RS0087532** (1978, zum früheren Jugendgerichtsgesetz, § 13 Abs 1 JGG 1961): Bei Jugendlichen können Ausspruch und Vollziehung des Wertersatzes aufgeschoben werden, nicht aber der Ausspruch des Verfalls.

## Befunde

* **Das Gericht darf seit 2011 nie unter das Zehntel** (`mindest_drei_fassungen`), die Finanzstrafbehörde aus besonderen Gründen schon.
* **Ein Tag Haft tilgt zuerst die unbedingte Strafe** (`anrechnung_reihenfolge`): Auch eine unbedingte Geldstrafe geht einer bedingten Freiheitsstrafe vor.

**Annahme (`wiederkehrend`):** Die ‚bereits zwei‘ Taten sind frühere Taten; die nun zu bestrafende zählt nicht mit. Gegenlesart: Sie zählt mit, dann genügt schon eine frühere (`wiederkehrend_gegenlesart`).

## Nicht modelliert

* Die Abwägung selbst, die persönlichen Verhältnisse nach Abs 3, die Umrechnung einer ausländischen Strafe (Abs 7), die Regeln des JGG im Einzelnen (siehe `JGG`), die Fassungen des § 24 vor 2011, die Einstellung durch die Staatsanwaltschaft (§ 191 StPO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 25 FinStrG (Doppelverwertung, wiederkehrende Begehung, Zehntel als Untergrenze, Vorhaft, Jugendstraftaten, Absehen und Verwarnung), OGH RS0086302, RS0085962, RS0132216, 13 Os 27/20z, VwGH 91/13/0210, 98/16/0199 | `mindest_drei_fassungen`, `anrechnung_reihenfolge`, `jgg_verweis_faelle`, `verwarnung_faelle`

namespace AustrianLawLean.FinStrG.Bemessung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Erschwerungs- und Milderungsgründe (§ 23 Abs 2) -/

/-- § 23 Abs 2 Satz 3: Liegt eine wiederkehrende Begehung vor? `fruehereTaten`: solche Taten vor der nun zu bestrafenden; `bestraft`: Bestrafungen wegen einer solchen Tat. -/
def wiederkehrend (fruehereTaten bestraft : Nat) : Bool := decide (2 ≤ fruehereTaten) || decide (1 ≤ bestraft)

/-- § 23 Abs 2 Satz 2: Ist die Absicht, sich oder dem Verband durch wiederkehrende Begehung eine nicht nur geringfügige fortlaufende Einnahme zu verschaffen, bei der Bemessung zu berücksichtigen? Seit 23. Juli 2019, davor `offen` (§ 38 alt). -/
def einnahmeabsichtZaehlt (recht : Datum) (absicht : Wertung) (fruehereTaten bestraft : Nat) : Wertung :=
  if !seit .umsatzsteuerbetrug2019 recht then .offen else if wiederkehrend fruehereTaten bestraft then absicht else .nein

/-- Zwei frühere Taten oder eine Bestrafung genügen; eine frühere Tat allein nicht. -/
theorem einnahmeabsicht_faelle :
    einnahmeabsichtZaehlt ⟨2024, 3, 1⟩ .ja 2 0 = .ja ∧ einnahmeabsichtZaehlt ⟨2024, 3, 1⟩ .ja 1 0 = .nein ∧ einnahmeabsichtZaehlt ⟨2024, 3, 1⟩ .ja 0 1 = .ja ∧ einnahmeabsichtZaehlt ⟨2024, 3, 1⟩ .nein 2 1 = .nein ∧
    einnahmeabsichtZaehlt ⟨2019, 7, 23⟩ .ja 2 0 = .ja ∧ einnahmeabsichtZaehlt ⟨2019, 7, 22⟩ .ja 2 0 = .offen := by
  decide +kernel

/-- **Lesart mit Gegenlesart:** Eine frühere Tat ohne Bestrafung. Die Tat, um die es geht, zählt nicht mit, also keine wiederkehrende Begehung; zählte sie mit, wären es zwei. -/
theorem wiederkehrend_gegenlesart : wiederkehrend 1 0 = false ∧ wiederkehrend (1 + 1) 0 = true := by
  decide

/-- § 23 Abs 2 Satz 1: Darf der Umstand gewogen werden? Wie nach § 32 Abs 2 StGB nur, soweit er nicht schon die Strafdrohung bestimmt. -/
def zuWaegen (u : StGB.Strafbemessung.Umstand) : Bool := StGB.Strafbemessung.zuBeruecksichtigen u

/-- Die Höhe des Wertbetrags (bestimmt die Drohung) zählt nicht noch einmal, eine lange Verfahrensdauer schon (OGH RS0086302, VwGH 2008/15/0284). -/
theorem doppelverwertung_finstrg : zuWaegen ⟨false, true⟩ = false ∧ zuWaegen ⟨true, false⟩ = true := by
  decide

/-! ## Untergrenze der Geldstrafe (§ 23 Abs 4 mit § 16) -/

/-- § 23 Abs 4 mit § 16: Geringste zulässige Geldstrafe in Cent nach der Fassung des Tages. `hoechstCent`: Höchstmaß der angedrohten Geldstrafe, bei mehreren Vergehen das der einheitlichen. Vor 2002 `none` (Schilling). -/
def mindestAm (recht : Datum) (wertabhaengig : Bool) (hoechstCent : Nat) (gericht besondereGruende : Bool) : Option Nat :=
  (Strafarten.mindestgeldstrafeAm recht).map fun m =>
    if seit .novelle2004 recht && wertabhaengig && ((gericht && seit .novelle2011 recht) || !besondereGruende) then max m ((hoechstCent + 9) / 10) else m

/-- **Befund:** Höchstmaß 200 000 Euro, besondere Gründe: Das Gericht durfte bis Ende 2010 bis zur Mindestgeldstrafe hinuntergehen, seit 2011 nicht unter 20 000 Euro; die Behörde darf es weiterhin. Vor dem 5. Juni 2004 gab es kein Zehntel. -/
theorem mindest_drei_fassungen :
    mindestAm ⟨2011, 1, 1⟩ true 20000000 true true = some 2000000 ∧ mindestAm ⟨2010, 12, 31⟩ true 20000000 true true = some 2000 ∧ mindestAm ⟨2011, 1, 1⟩ true 20000000 false true = some 2000 ∧
    mindestAm ⟨2011, 1, 1⟩ true 20000000 false false = some 2000000 ∧ mindestAm ⟨2010, 12, 31⟩ true 20000000 true false = some 2000000 ∧ mindestAm ⟨2004, 6, 5⟩ true 20000000 true false = some 2000000 ∧
    mindestAm ⟨2004, 6, 4⟩ true 20000000 true false = some 725 ∧ mindestAm ⟨2024, 3, 1⟩ false 500000 true false = some 2000 ∧ mindestAm ⟨2001, 12, 31⟩ true 20000000 true false = none := by
  decide +kernel

/-- **Satz:** Seit 2011 stimmt die Untergrenze mit `Strafrahmen.geldstrafeMindestCent` überein. -/
theorem mindest_wie_strafrahmen (recht : Datum) (h04 : seit .novelle2004 recht = true) (h07 : seit .mindestgeldstrafe2007 recht = true) (h02 : seit .euro2002 recht = true) (h11 : seit .novelle2011 recht = true) (d : Strafrahmen.Delikt) (w : Nat) (g b : Bool) :
    mindestAm recht d.wertabhaengig (Strafrahmen.geldstrafeHoechstCent d w) g b = some (Strafrahmen.geldstrafeMindestCent d w g b) := by
  simp [mindestAm, Strafarten.mindestgeldstrafeAm, Strafrahmen.geldstrafeMindestCent, h02, h04, h07, h11]

/-! ## Vorhaft (§ 23 Abs 5 und 6) -/

/-- Weswegen der Täter in Haft war. -/
inductive Haftgrund where
  /-- lit a: im Verfahren wegen des Finanzvergehens, für das er bestraft wird. -/
  | diesesVerfahren
  /-- lit b: nach der Tat, Verdacht eines (anderen) Finanzvergehens. -/
  | nachTatFinanzvergehen
  /-- lit b: nach der Tat, Verdacht einer anderen strafbaren Handlung. -/
  | nachTatAndereStraftat
  /-- Haft vor der Tat in anderer Sache. -/
  | vorDerTat
  deriving DecidableEq, Repr

/-- § 23 Abs 5 Satz 1: Ist die Haft anzurechnen? `verbraucht`: schon auf eine andere Strafe angerechnet oder entschädigt. -/
def haftAnrechenbar (g : Haftgrund) (gericht verbraucht : Bool) : Bool :=
  !verbraucht && (match g with | .diesesVerfahren | .nachTatFinanzvergehen => true | .nachTatAndereStraftat => gericht | .vorDerTat => false)

/-- Jeder Haftgrund; die andere Straftat zählt nur beim Gericht. -/
theorem haft_faelle :
    haftAnrechenbar .diesesVerfahren false false = true ∧ haftAnrechenbar .nachTatFinanzvergehen false false = true ∧ haftAnrechenbar .nachTatAndereStraftat true false = true ∧ haftAnrechenbar .nachTatAndereStraftat false false = false ∧
    haftAnrechenbar .vorDerTat true false = false ∧ haftAnrechenbar .diesesVerfahren true true = false := by
  decide

/-- Strafarten in der Reihenfolge der Anrechnung. -/
inductive Strafart where
  | freiheitsstrafe | geldstrafe | wertersatz
  deriving DecidableEq, Repr

/-- Eine verhängte Strafe. `tage`: Dauer der Freiheitsstrafe oder der Ersatzfreiheitsstrafe (Abs 6) in Tagen. -/
structure Verhaengt where
  art : Strafart
  bedingt : Bool
  tage : Nat
  deriving DecidableEq, Repr

/-- § 23 Abs 5 Satz 2: Reihenfolge: zuerst die unbedingten Strafen, jeweils Freiheitsstrafe, Geldstrafe, Wertersatz. -/
def reihenfolge (vs : List Verhaengt) : List Verhaengt :=
  [false, true].flatMap fun b => [Strafart.freiheitsstrafe, .geldstrafe, .wertersatz].flatMap fun a => vs.filter fun v => v.bedingt = b && v.art = a

/-- Verteilt `haft` Tage der Reihe nach; je Strafe die angerechneten Tage. -/
def verteile : Nat → List Verhaengt → List (Verhaengt × Nat)
  | _, [] => []
  | haft, v :: vs => (v, min haft v.tage) :: verteile (haft - v.tage) vs

/-- § 23 Abs 5 und 6: Anrechnung von `haft` Tagen auf die verhängten Strafen. -/
def anrechnung (haft : Nat) (vs : List Verhaengt) : List (Verhaengt × Nat) := verteile haft (reihenfolge vs)

/-- **Befund:** 40 Tage Haft: Sie decken zuerst die unbedingte Geldstrafe (30 Tage Ersatzfreiheitsstrafe), der Rest geht auf den unbedingten Wertersatz; die bedingte Freiheitsstrafe bleibt unberührt. Ohne bedingte Nachsicht kommt die Freiheitsstrafe zuerst. -/
theorem anrechnung_reihenfolge :
    anrechnung 40 [⟨.freiheitsstrafe, true, 90⟩, ⟨.wertersatz, false, 20⟩, ⟨.geldstrafe, false, 30⟩] = [(⟨.geldstrafe, false, 30⟩, 30), (⟨.wertersatz, false, 20⟩, 10), (⟨.freiheitsstrafe, true, 90⟩, 0)] ∧
    anrechnung 100 [⟨.wertersatz, false, 20⟩, ⟨.geldstrafe, false, 30⟩, ⟨.freiheitsstrafe, false, 90⟩] = [(⟨.freiheitsstrafe, false, 90⟩, 90), (⟨.geldstrafe, false, 30⟩, 10), (⟨.wertersatz, false, 20⟩, 0)] := by
  decide

/-- **Satz:** Es wird nie mehr angerechnet als die erlittene Haft. -/
theorem verteile_nie_mehr (vs : List Verhaengt) : ∀ haft, ((verteile haft vs).map (·.2)).sum ≤ haft := by
  induction vs with
  | nil => intro h; simp [verteile]
  | cons v r ih =>
    intro h
    have := ih (h - v.tage)
    simp only [verteile, List.map_cons, List.sum_cons]
    omega

/-- § 23 Abs 7: Ist eine im Ausland für dieselbe Tat verbüßte Strafe anzurechnen? Seit 1. Jänner 1995, davor `offen`. -/
def auslandsstrafeAnrechenbar (recht : Datum) (dieselbeTat verbuesst : Bool) : Wertung := if seit .eu1995 recht then Wertung.ofBool (dieselbeTat && verbuesst) else .offen

/-- Nur die verbüßte Strafe für dieselbe Tat. -/
theorem auslandsstrafe_faelle :
    auslandsstrafeAnrechenbar ⟨1995, 1, 1⟩ true true = .ja ∧ auslandsstrafeAnrechenbar ⟨1994, 12, 31⟩ true true = .offen ∧ auslandsstrafeAnrechenbar ⟨2024, 3, 1⟩ true false = .nein ∧ auslandsstrafeAnrechenbar ⟨2024, 3, 1⟩ false true = .nein := by
  decide +kernel

/-! ## Jugendstraftaten (§ 24) -/

/-- Bestimmungen des JGG, auf die es bei § 24 ankommt; `andere` für alle übrigen. -/
inductive JGGStelle where
  | p5Z6 | p7 | p8Abs1 | p8Abs2 | p12 | p13 | p14 | p15 | p16 | andere
  deriving DecidableEq, Repr

/-- § 24: Gilt die Bestimmung des JGG für ein Finanzvergehen eines Jugendlichen? Verweis in dieser Fassung seit 1. Jänner 2011, davor `offen`. Für nicht genannte Bestimmungen (`andere`) sagt § 24 nichts: `offen`. Genannte, die für die Behörde nicht genannt sind, gelten dort nicht, weil Abs 2 für sie eine eigene Liste hat. -/
def jggGilt (recht : Datum) (gericht : Bool) (s : JGGStelle) : Wertung :=
  if !seit .novelle2011 recht then .offen else
  match s with
  | .p5Z6 | .p13 | .p14 | .p15 => .ja
  | .p7 | .p8Abs1 | .p8Abs2 | .p12 | .p16 => Wertung.ofBool gericht
  | .andere => .offen

/-- Beide Absätze: Diversion (§§ 7, 8) gibt es nur beim Gericht, Schuldspruch ohne Strafe und Strafvorbehalt (§§ 12, 13) teils auch bei der Behörde. -/
theorem jgg_verweis_faelle :
    ([JGGStelle.p5Z6, .p7, .p8Abs1, .p8Abs2, .p12, .p13, .p14, .p15, .p16].all fun s => jggGilt ⟨2024, 3, 1⟩ true s = .ja) = true ∧ ([JGGStelle.p5Z6, .p13, .p14, .p15].all fun s => jggGilt ⟨2024, 3, 1⟩ false s = .ja) = true ∧
    ([JGGStelle.p7, .p8Abs1, .p8Abs2, .p12, .p16].all fun s => jggGilt ⟨2024, 3, 1⟩ false s = .nein) = true ∧ jggGilt ⟨2024, 3, 1⟩ true .andere = .offen ∧ jggGilt ⟨2024, 3, 1⟩ false .andere = .offen ∧
    jggGilt ⟨2011, 1, 1⟩ true .p7 = .ja ∧ jggGilt ⟨2010, 12, 31⟩ true .p7 = .offen := by
  decide +kernel

/-! ## Absehen von der Strafe und Verwarnung (§ 25) -/

/-- VwGH 98/16/0199: Sind die Folgen einer Verkürzung dieser Höhe unbedeutend? Ab 1 700 Euro nein, darunter `offen`. Spätere Zahlung ändert nichts (VwGH 2002/16/0151). -/
def folgenUnbedeutendNachBetrag (verkuerzungCent : Nat) : Wertung := if 170000 ≤ verkuerzungCent then .nein else .offen

/-- Was die Finanzstrafbehörde nach § 25 Abs 1 zu tun hat. -/
inductive Absehen where
  | absehen
  /-- Absehen und mit Bescheid verwarnen. -/
  | absehenMitVerwarnung
  | strafverfahren
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 1: Beide Voraussetzungen zugleich; dann muss die Behörde absehen, und sie muss verwarnen, wenn es geboten ist. -/
def absehenVonStrafe (geringfuegigesVerschulden unbedeutendeFolgen verwarnungGeboten : Wertung) : Absehen :=
  match Wertung.und geringfuegigesVerschulden unbedeutendeFolgen, verwarnungGeboten with
  | .nein, _ => .strafverfahren
  | .ja, .ja => .absehenMitVerwarnung
  | .ja, .nein => .absehen
  | _, _ => .offen

/-- Alle Ausgänge; 43 000 Euro Verkürzung schließen das Absehen auch bei geringem Verschulden aus (VwGH 2011/16/0161). -/
theorem verwarnung_faelle :
    absehenVonStrafe .ja .ja .nein = .absehen ∧ absehenVonStrafe .ja .ja .ja = .absehenMitVerwarnung ∧ absehenVonStrafe .nein .ja .ja = .strafverfahren ∧ absehenVonStrafe .ja .nein .nein = .strafverfahren ∧
    absehenVonStrafe .offen .ja .nein = .offen ∧ absehenVonStrafe .ja .ja .offen = .offen ∧ absehenVonStrafe .ja (folgenUnbedeutendNachBetrag 4300000) .nein = .strafverfahren ∧
    folgenUnbedeutendNachBetrag 170000 = .nein ∧ folgenUnbedeutendNachBetrag 169999 = .offen := by
  decide

end AustrianLawLean.FinStrG.Bemessung
