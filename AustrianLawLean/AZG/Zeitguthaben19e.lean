import AustrianLawLean.AZG.Dienstplan19b

/-!
# Zeitguthaben: Abgeltung am Ende und Abbau (§§ 19e, 19f AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 19e (`NOR12113711`), § 19f
(`NOR40243247`).
§ 19f Abs 1 Z 1 gilt in dieser Fassung ab 1. Juni 2022. `gilt` (Abschnitt 6a) gibt für Tage vor dem 1. September 2018 keine Antwort.

Zitate:
* **§ 19e AZG:**
  * § 19e Abs 1 Satz 1: „Besteht im Zeitpunkt der Beendigung des Arbeitsverhältnisses ein Guthaben des Arbeitnehmers an Normalarbeitszeit oder Überstunden, für die Zeitausgleich gebührt, ist das Guthaben abzugelten, soweit der Kollektivvertrag nicht die Verlängerung der Kündigungsfrist im Ausmaß des zum Zeitpunkt der Beendigung des Arbeitsverhältnisses bestehenden Zeitguthabens vorsieht und der Zeitausgleich in diesem Zeitraum verbraucht wird.“
  * § 19e Abs 1 Satz 2: „Der Beendigung eines Arbeitsverhältnisses ist die Beendigung einer Arbeitskräfteüberlassung gleichzuhalten.“
  * § 19e Abs 2 Satz 1: „Für Guthaben an Normalarbeitszeit gebührt ein Zuschlag von 50%.“
  * § 19e Abs 2 Satz 2: „Dies gilt nicht, wenn der Arbeitnehmer ohne wichtigen Grund vorzeitig austritt.“
  * § 19e Abs 2 Satz 3: „Der Kollektivvertrag kann Abweichendes regeln.“
* **§ 19f AZG:**
  * § 19f Abs 1 Satz 1: „Wird bei Durchrechnung der Normalarbeitszeit (§ 4 Abs. 4 und 6) mit einem Durchrechnungszeitraum von mehr als 26 Wochen der Zeitpunkt des Ausgleichs von Zeitguthaben nicht im Vorhinein festgelegt, und bestehen“
  * § 19f Abs 1 Z 1: „bei einem Durchrechnungszeitraum von bis zu 52 Wochen nach Ablauf des halben Durchrechnungszeitraumes oder“
  * § 19f Abs 1 Z 2: „bei einem längeren Durchrechnungszeitraum nach Ablauf von 26 Wochen“
  * § 19f Abs 1 Schlussteil Satz 1: „Zeitguthaben, ist der Ausgleichszeitpunkt binnen vier Wochen festzulegen oder der Ausgleich binnen 13 Wochen zu gewähren.“
  * § 19f Abs 1 Schlussteil Satz 2: „Anderenfalls kann der Arbeitnehmer den Zeitpunkt des Ausgleichs mit einer Vorankündigungsfrist von vier Wochen selbst bestimmen, sofern nicht zwingende betriebliche Erfordernisse diesem Zeitpunkt entgegen stehen, oder eine Abgeltung in Geld verlangen.“
  * § 19f Abs 1 Schlussteil Satz 3: „Durch Kollektivvertrag oder Betriebsvereinbarung können abweichende Regelungen getroffen werden.“
  * § 19f Abs 2 Satz 1: „Wird bei Überstundenarbeit, für die Zeitausgleich gebührt, der Zeitpunkt des Ausgleichs nicht im Vorhinein vereinbart, ist“
  * § 19f Abs 2 Z 1: „der Zeitausgleich für noch nicht ausgeglichene Überstunden, die bei Durchrechnung der Normalarbeitszeit (§ 4 Abs. 4 und 6) oder gleitender Arbeitszeit (§ 4b) durch Überschreitung der durchschnittlichen Normalarbeitszeit entstehen, binnen sechs Monaten nach Ende des Durchrechnungszeitraumes bzw. der Gleitzeitperiode zu gewähren;“
  * § 19f Abs 2 Z 2: „in sonstigen Fällen der Zeitausgleich für sämtliche in einem Kalendermonat geleistete und noch nicht ausgeglichene Überstunden binnen sechs Monaten nach Ende des Kalendermonats zu gewähren.“
  * § 19f Abs 2 Schlussteil: „Durch Kollektivvertrag können abweichende Regelungen getroffen werden.“
  * § 19f Abs 3: „Wird der Zeitausgleich für Überstunden nicht innerhalb der Frist nach Abs. 2 gewährt, kann der Arbeitnehmer den Zeitpunkt des Zeitausgleichs mit einer Vorankündigungsfrist von vier Wochen einseitig bestimmen, sofern nicht zwingende betriebliche Erfordernisse diesem Zeitpunkt entgegen stehen, oder eine Abgeltung in Geld verlangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz: ‚AZG §19e‘ 6 Treffer, ‚§19f‘ 7; VwGH: ‚§19e‘ 3, ‚§19f‘ 1 (nicht gelesen).

* **RS0119871** (`ECLI:AT:OGH0002:2005:RS0119871`): Offene Guthaben an Normalarbeitszeit sind »mit dem im Beendigungszeitpunkt
  gebührenden Entgeltsatz für Normalstunden« abzugelten.
* **RS0119870** (`ECLI:AT:OGH0002:2005:RS0119870`): Auch bei Teilzeit ist Guthaben an Normalarbeitszeit »mit einem Zuschlag von 50 %
  abzugelten. Ausgenommen ist vom Gesetz nur der Fall des ungerechtfertigten Austritts des Arbeitnehmers.«
* **RS0120229** (`ECLI:AT:OGH0002:2005:RS0120229`): Bei Altersteilzeit gebührt der Zuschlag auch bei Lösung in der Vollarbeitsphase.
* **RS0120428** (`ECLI:AT:OGH0002:2005:RS0120428`): betrifft die Einbeziehung des Lohnausgleichs in das Guthaben; nicht modelliert.
* **RS0121637** (`ECLI:AT:OGH0002:2006:RS0121637`): Der Kollektivvertrag kann »auch den Zuschlag für Guthaben an Normalarbeitszeit zur
  Gänze ausschließen.«
* **RS0051784** (`ECLI:AT:OGH0002:1992:RS0051784`): »Der Anspruch aus einer Vereinbarung über Zeitausgleich hat keinen
  Entgeltcharakter, sondern beruht nur auf einer anderen Verteilung der Arbeitszeit.«
* Zur früheren Fassung des § 19f Abs 2 (Umwandlung in Geld durch Fristablauf): **RS0122694**
  (`ECLI:AT:OGH0002:2007:RS0122694`, »§ 19f Abs 2 AZG (hier: idF BGBl I 1997/46) ist unabdingbar.«), **RS0118916**
  (`ECLI:AT:OGH0002:2004:RS0118916`, Verjährungsbeginn) und **RS0117229** (`ECLI:AT:OGH0002:2003:RS0117229`, Fälligkeit). Sie sagen
  nicht, was nach der heutigen Wahl des Abs 3 gilt.
* **RS0120936** und **RS0117230** betreffen Verfall und Insolvenz-Entgeltsicherung; nicht modelliert.

## Spannungen

Keine eigenen. **Wortlautfragen.**
* Abs 2 sagt nicht, wie ‚binnen sechs Monaten‘ ab dem Ende zu rechnen ist, wenn ein Monatsende im Spiel ist (30. Juni: 30. oder
  31. Dezember). Zwischen den beiden Lesarten ist die Frist `offen`.
* Abs 1 sagt nicht, ab wann bei ungeraden Wochenzahlen ‚der halbe Durchrechnungszeitraum‘ abgelaufen ist; gerechnet wird aufgerundet.

## Befunde

* **Befund:** Beim Ausscheiden wird Guthaben an Normalarbeitszeit mit 50 % Zuschlag bezahlt, außer bei grundlosem vorzeitigem Austritt;
  der Grundbetrag bleibt auch dann (`azg_austritt_grundbetrag_bleibt`).
* **Befund:** Bleibt der Zeitausgleich für Überstunden über die Frist aus, wählt der Arbeitnehmer Zeitpunkt oder Geld
  (`azg_wahlrecht_nach_frist`).

**Annahmen:** Zeiten in Minuten, Geld in Cent (abgerundet). Ein Guthaben an Überstunden wird nach § 10 AZG bewertet, nicht hier.
Die Fristen des § 19f (‚binnen vier Wochen festzulegen‘, ‚binnen 13 Wochen zu gewähren‘, ‚binnen sechs Monaten … zu gewähren‘) verlangen eine
Erklärung oder Leistung des Arbeitgebers; endet eine an einem freien Tag, tritt der nächste Werktag an seine Stelle (§ 903 Satz 3 ABGB,
`Grundlagen.Fristende`, Regel `zivilrecht`: Art 5 EuFrÜb, samstags wie in der Rechtsprechung; `Regel` ist ein Parameter). Der Karfreitag bleibt
dabei zwischen beiden Lesarten `offen`. Ob der Ablauf eines Durchrechnungszeitraums selbst verschoben wird, stellt sich nicht: Er ist bloßer
Zeitablauf. **Eingangsprüfung:** Funktionen, die etwas für ein Arbeitsverhältnis feststellen, fragen `Dienstplan19b.gilt` (§ 19b). Die reine Rechnung
`abgeltungCent` setzt das voraus. Verjährung und Verfall (§ 1486 ABGB, § 26 AZG) sind nicht geprüft.

## Nicht modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19e, 19f AZG, OGH RS0119870, RS0119871, RS0121637 | `azg_austritt_grundbetrag_bleibt`, `azg_wahlrecht_nach_frist`, `azg_abbau_durchrechnung`, `azg_abbau_freier_tag`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Zeitguthaben19e

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Ende Regel argKalender)
open Dienstplan19b (Verhaeltnis gilt)

/-! ## § 19e: Abgeltung beim Ende -/

/-- Wie das Arbeitsverhältnis (oder die Überlassung) endet. -/
inductive Beendigung where
  | sonstige
  | vorzeitigerAustritt (wichtigerGrund : Wertung)
  deriving DecidableEq, Repr

/-- § 19e Abs 1: Abzugeltende Minuten: das Guthaben, abzüglich dessen, was während einer vom Kollektivvertrag vorgesehenen
    Verlängerung der Kündigungsfrist verbraucht wurde. Gilt ebenso beim Ende einer Überlassung. `none`: Abschnitt 6a oder §§ 19e, 19f
    gelten nicht (§ 19b).
    @key p19e/abs1/satz1
    @key p19e/abs1/satz2 -/
def abzugeltendeMinuten (tag : Datum) (v : Verhaeltnis) (guthaben : Nat) (kvVerlaengertKuendigungsfrist : Bool) (darinVerbraucht : Nat) :
    Option Nat :=
  if gilt tag v .p19e != .ja then none
  else some (guthaben - (if kvVerlaengertKuendigungsfrist then min darinVerbraucht guthaben else 0))

/-- § 19e Abs 2: Zuschlag in Prozent für Guthaben an Normalarbeitszeit. `kvProzent`: abweichende Regel des Kollektivvertrags.
    `none` = `offen` (Abschnitt 6a nicht anwendbar oder wichtiger Grund ungeklärt).
    @key p19e/abs2/satz1
    @key p19e/abs2/satz2
    @key p19e/abs2/satz3 -/
def zuschlagNormal (tag : Datum) (v : Verhaeltnis) (ende : Beendigung) (kvProzent : Option Nat) : Option Nat :=
  if gilt tag v .p19e != .ja then none
  else match kvProzent with
    | some p => some p
    | none => match ende with
      | .sonstige => some 50
      | .vorzeitigerAustritt .ja => some 50
      | .vorzeitigerAustritt .nein => some 0
      | .vorzeitigerAustritt .offen => none

/-- Abgeltung in Cent mit dem Normallohn je Stunde bei Beendigung (RS0119871). Reine Rechnung; setzt voraus, dass § 19e gilt. -/
def abgeltungCent (normallohnJeStundeCent minuten prozent : Nat) : Nat := normallohnJeStundeCent * minuten * (100 + prozent) / 6000

/-! ## § 19f Abs 1: Abbau bei langer Durchrechnung -/

/-- Der Tag, an dem nach Ablauf des halben Durchrechnungszeitraums (bis 52 Wochen) bzw. von 26 Wochen die Frist zu laufen beginnt:
    letzter Tag dieses Abschnitts. `none`, wenn der Zeitraum höchstens 26 Wochen hat.
    @key p19f/abs1/z1
    @key p19f/abs1/z2 -/
def abschnittsEnde (beginn : Datum) (wochen : Nat) : Option Nat :=
  if wochen ≤ 26 then none
  else some (beginn.toTag + (if wochen ≤ 52 then (7 * wochen + 1) / 2 else 182) - 1)

/-- Der Sachverhalt nach Ablauf des Abschnitts. -/
structure Durchrechnung where
  beginn : Datum
  wochen : Nat
  zeitpunktImVorhineinFestgelegt : Bool
  guthabenBesteht : Bool
  /-- Tag, an dem der Ausgleichszeitpunkt festgelegt wurde. -/
  festgelegtAm : Option Datum
  /-- Tag, an dem der Ausgleich gewährt war. -/
  gewaehrtAm : Option Datum
  /-- Kollektivvertrag oder Betriebsvereinbarung regeln es anders. -/
  abweichendGeregelt : Bool
  deriving Repr

/-- Ende einer Frist des § 19f nach der Regel `r` (Feiertage des ARG, Karfreitag offen). -/
def fristEnde (r : Regel) (t : Nat) : Ende := r.ende (argKalender .offen) t

/-- War das Ereignis bis zum Ende `e`? Ohne Tag: nein. -/
def bisEnde (e : Ende) : Option Datum → Wertung
  | none => .nein
  | some d => e.rechtzeitig d.toTag

/-- § 19f Abs 1: Hat der Arbeitnehmer am Tag `heute` die Wahl? Erst, wenn weder binnen vier Wochen der Zeitpunkt festgelegt noch binnen
    13 Wochen der Ausgleich gewährt wurde. Endet eine der beiden Fristen an einem freien Tag, rückt ihr Ende nach der Regel `r` auf den
    nächsten Werktag (§ 903 ABGB).
    @key p19f/abs1/satz1
    @key p19f/abs1/s1/satz1
    @key p19f/abs1/s1/satz3 -/
def wahlrechtAbs1 (tag : Datum) (v : Verhaeltnis) (d : Durchrechnung) (heute : Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  if gilt tag v .p19f != .ja || d.abweichendGeregelt then .offen
  else if d.zeitpunktImVorhineinFestgelegt || !d.guthabenBesteht then .nein
  else match abschnittsEnde d.beginn d.wochen with
    | none => .nein
    | some ende =>
      let festlegen := fristEnde r (ende + 28)
      let gewaehren := fristEnde r (ende + 91)
      .und (.nicht (gewaehren.rechtzeitig heute.toTag))
        (.und (.nicht (bisEnde festlegen d.festgelegtAm)) (.nicht (bisEnde gewaehren d.gewaehrtAm)))

/-- § 19f Abs 1 und Abs 3: Selbst bestimmter Zeitpunkt: vier Wochen Vorankündigung und keine zwingenden betrieblichen Erfordernisse.
    Statt dessen kann immer Geld verlangt werden. `offen`, wenn §§ 19e, 19f nicht gelten.
    @key p19f/abs1/s1/satz2 -/
def zeitpunktWirksam (tag : Datum) (v : Verhaeltnis) (angekuendigtAm beginnAusgleich : Datum) (zwingendeErfordernisse : Wertung) :
    Wertung :=
  if gilt tag v .p19f != .ja then .offen
  else .und (.ofBool (decide (angekuendigtAm.toTag + 28 ≤ beginnAusgleich.toTag))) (.nicht zwingendeErfordernisse)

/-! ## § 19f Abs 2 und 3: Überstunden -/

/-- Woraus die Überstunden stammen (§ 19f Abs 2). -/
inductive Herkunft where
  /-- Überschreitung der durchschnittlichen Normalarbeitszeit bei Durchrechnung oder Gleitzeit: Ende des Zeitraums. -/
  | zeitraum (ende : Datum)
  /-- Sonstige Überstunden eines Kalendermonats. -/
  | kalendermonat (jahr monat : Nat)
  deriving DecidableEq, Repr

def bezugsEnde : Herkunft → Datum
  | .zeitraum e => e
  | .kalendermonat j m => ⟨j, m, Datum.tageImMonat j m⟩

/-- § 19f Abs 2: Letzter Tag, an dem der Zeitausgleich zu gewähren ist; an einem freien Tag rückt er nach der Regel `r` weiter.
    @key p19f/abs2/satz1
    @key p19f/abs2/z1
    @key p19f/abs2/z2 -/
def fristAusgleich (h : Herkunft) (r : Regel := Regel.zivilrecht) : Ende :=
  let e := bezugsEnde h
  let a := fristEnde r (Datum.plusMonate e 6).toTag
  let b := fristEnde r (Datum.vortag (Datum.plusMonate (Datum.folgetag e) 6)).toTag
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- § 19f Abs 2 und 3: Kann der Arbeitnehmer am Tag `heute` Zeitpunkt oder Geld wählen? `zeitausgleichGebuehrt`: Für die Überstunden
    gebührt Zeitausgleich (sonst Geld, § 19f Abs 2 gilt dann nicht). `gewaehrt`: Tag, an dem vollständig ausgeglichen war. Nur bei
    Überstunden, für die der Zeitpunkt nicht im Vorhinein vereinbart ist. Abweichender Kollektivvertrag: `offen`.
    @key p19f/abs2/s1
    @key p19f/abs3 -/
def wahlrechtAbs3 (tag : Datum) (v : Verhaeltnis) (h : Herkunft) (zeitausgleichGebuehrt : Wertung) (vorabVereinbart kvAbweichend : Bool)
    (gewaehrt : Option Datum) (heute : Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  if gilt tag v .p19f != .ja || kvAbweichend then .offen
  else if vorabVereinbart then .nein
  else
    let e := fristAusgleich h r
    .und zeitausgleichGebuehrt
      (.und (match gewaehrt with | none => .ja | some g => .nicht (e.rechtzeitig g.toTag)) (.nicht (e.rechtzeitig heute.toTag)))

/-! ## Sätze -/

def muster : Verhaeltnis := Dienstplan19b.muster

/-- **Satz:** Guthaben an Normalarbeitszeit: 50 % Zuschlag, bei grundlosem vorzeitigem Austritt keiner, aber der Grundbetrag bleibt. -/
theorem azg_austritt_grundbetrag_bleibt :
    zuschlagNormal ⟨2027, 1, 1⟩ muster .sonstige none = some 50 ∧
    zuschlagNormal ⟨2027, 1, 1⟩ muster (.vorzeitigerAustritt .ja) none = some 50 ∧
    zuschlagNormal ⟨2027, 1, 1⟩ muster (.vorzeitigerAustritt .nein) none = some 0 ∧
    zuschlagNormal ⟨2027, 1, 1⟩ muster (.vorzeitigerAustritt .offen) none = none ∧
    zuschlagNormal ⟨2027, 1, 1⟩ muster .sonstige (some 0) = some 0 ∧
    abgeltungCent 2000 600 50 = 30000 ∧ abgeltungCent 2000 600 0 = 20000 ∧
    abzugeltendeMinuten ⟨2027, 1, 1⟩ muster 600 false 600 = some 600 ∧
    abzugeltendeMinuten ⟨2027, 1, 1⟩ muster 600 true 200 = some 400 ∧
    abzugeltendeMinuten ⟨2027, 1, 1⟩ muster 600 true 700 = some 0 ∧
    abzugeltendeMinuten ⟨2027, 1, 1⟩ ⟨.landGemeindeOderVerband, [], []⟩ 600 false 0 = none := by
  decide +kernel

/-- **Satz:** Lange Durchrechnung: erst nach 13 Wochen ohne Festlegung binnen vier Wochen und ohne Ausgleich. -/
theorem azg_abbau_durchrechnung :
    let d : Durchrechnung := ⟨⟨2027, 1, 1⟩, 52, false, true, none, none, false⟩
    abschnittsEnde ⟨2027, 1, 1⟩ 52 = some (Datum.mk 2027 7 1).toTag ∧ abschnittsEnde ⟨2027, 1, 1⟩ 26 = none ∧
    abschnittsEnde ⟨2027, 1, 1⟩ 104 = some (Datum.mk 2027 7 1).toTag ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster d ⟨2027, 9, 30⟩ = .nein ∧ wahlrechtAbs1 ⟨2027, 1, 1⟩ muster d ⟨2027, 10, 1⟩ = .ja ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster { d with festgelegtAm := some ⟨2027, 7, 29⟩ } ⟨2027, 12, 1⟩ = .nein ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster { d with festgelegtAm := some ⟨2027, 7, 30⟩ } ⟨2027, 12, 1⟩ = .ja ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster { d with gewaehrtAm := some ⟨2027, 9, 30⟩ } ⟨2027, 12, 1⟩ = .nein ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster { d with guthabenBesteht := false } ⟨2027, 12, 1⟩ = .nein ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster { d with abweichendGeregelt := true } ⟨2027, 12, 1⟩ = .offen ∧
    zeitpunktWirksam ⟨2027, 1, 1⟩ muster ⟨2027, 10, 1⟩ ⟨2027, 10, 29⟩ .nein = .ja ∧
    zeitpunktWirksam ⟨2027, 1, 1⟩ muster ⟨2027, 10, 1⟩ ⟨2027, 10, 28⟩ .nein = .nein ∧
    zeitpunktWirksam ⟨2027, 1, 1⟩ muster ⟨2027, 10, 1⟩ ⟨2027, 10, 29⟩ .ja = .nein ∧
    zeitpunktWirksam ⟨2027, 1, 1⟩ ⟨.landGemeindeOderVerband, [], []⟩ ⟨2027, 10, 1⟩ ⟨2027, 10, 29⟩ .nein = .offen := by
  decide +kernel

/-- **Satz:** Überstunden: sechs Monate nach Monats- oder Zeitraumende; danach Wahlrecht, am Monatsende zwischen den Lesarten offen. -/
theorem azg_wahlrecht_nach_frist :
    fristAusgleich (.kalendermonat 2027 3) = .am (Datum.mk 2027 9 30).toTag ∧
    wahlrechtAbs3 ⟨2027, 1, 1⟩ muster (.kalendermonat 2027 3) .ja false false none ⟨2027, 9, 30⟩ = .nein ∧
    wahlrechtAbs3 ⟨2027, 1, 1⟩ muster (.kalendermonat 2027 3) .ja false false none ⟨2027, 10, 1⟩ = .ja ∧
    wahlrechtAbs3 ⟨2027, 1, 1⟩ muster (.kalendermonat 2027 6) .ja false false none ⟨2027, 12, 31⟩ = .offen ∧
    wahlrechtAbs3 ⟨2027, 1, 1⟩ muster (.kalendermonat 2027 6) .ja false false (some ⟨2027, 12, 30⟩) ⟨2028, 2, 1⟩ = .nein ∧
    wahlrechtAbs3 ⟨2027, 1, 1⟩ muster (.zeitraum ⟨2027, 3, 15⟩) .ja false false none ⟨2027, 9, 16⟩ = .ja ∧
    wahlrechtAbs3 ⟨2027, 1, 1⟩ muster (.kalendermonat 2027 3) .ja true false none ⟨2028, 1, 1⟩ = .nein ∧
    wahlrechtAbs3 ⟨2027, 1, 1⟩ muster (.kalendermonat 2027 3) .ja false true none ⟨2028, 1, 1⟩ = .offen := by
  decide +kernel

/-- **Satz:** Grenzen 26 und 52 Wochen und der Frist von 13 Wochen. -/
theorem azg_abschnitt_grenzen :
    abschnittsEnde ⟨2027, 1, 1⟩ 27 = some ((Datum.mk 2027 1 1).toTag + 94) ∧
    abschnittsEnde ⟨2027, 1, 1⟩ 51 = some ((Datum.mk 2027 1 1).toTag + 178) ∧
    abschnittsEnde ⟨2027, 1, 1⟩ 52 = some ((Datum.mk 2027 1 1).toTag + 181) ∧
    abschnittsEnde ⟨2027, 1, 1⟩ 53 = some ((Datum.mk 2027 1 1).toTag + 181) ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster ⟨⟨2027, 1, 1⟩, 26, false, true, none, none, false⟩ ⟨2028, 1, 1⟩ = .nein ∧
    wahlrechtAbs1 ⟨2027, 1, 1⟩ muster ⟨⟨2027, 1, 1⟩, 52, false, true, none, some ⟨2027, 10, 1⟩, false⟩ ⟨2027, 12, 1⟩ = .ja := by
  decide +kernel

/-- **Satz:** Endet eine Frist des § 19f an einem freien Tag, rückt sie auf den nächsten Werktag: April 2027 läuft die Frist am
    Samstag, 30. Oktober (bzw. Sonntag, 31. Oktober) ab, der 1. November ist Feiertag, also bis Dienstag, 2. November. Die vier Wochen
    nach einem Abschnittsende am Sonntag, 4. Juli, enden erst Montag, 2. August, die 13 Wochen Montag, 4. Oktober. Geld statt
    Zeitausgleich: keine Wahl nach Abs 3. -/
theorem azg_abbau_freier_tag :
    let t : Datum := ⟨2027, 1, 1⟩
    fristAusgleich (.kalendermonat 2027 4) = .am (Datum.mk 2027 11 2).toTag ∧
    wahlrechtAbs3 t muster (.kalendermonat 2027 4) .ja false false none ⟨2027, 11, 1⟩ = .nein ∧
    wahlrechtAbs3 t muster (.kalendermonat 2027 4) .ja false false none ⟨2027, 11, 2⟩ = .nein ∧
    wahlrechtAbs3 t muster (.kalendermonat 2027 4) .ja false false none ⟨2027, 11, 3⟩ = .ja ∧
    wahlrechtAbs3 t muster (.kalendermonat 2027 4) .ja false false (some ⟨2027, 11, 2⟩) ⟨2027, 12, 1⟩ = .nein ∧
    wahlrechtAbs3 t muster (.kalendermonat 2027 4) .nein false false none ⟨2027, 12, 1⟩ = .nein ∧
    wahlrechtAbs3 t muster (.kalendermonat 2027 4) .offen false false none ⟨2027, 12, 1⟩ = .offen ∧
    abschnittsEnde ⟨2027, 1, 4⟩ 52 = some (Datum.mk 2027 7 4).toTag ∧
    (fristEnde .zivilrecht (Datum.mk 2027 3 26).toTag).rechtzeitig (Datum.mk 2027 3 30).toTag = .offen ∧
    wahlrechtAbs1 t muster ⟨⟨2027, 1, 4⟩, 52, false, true, some ⟨2027, 8, 2⟩, none, false⟩ ⟨2027, 12, 1⟩ = .nein ∧
    wahlrechtAbs1 t muster ⟨⟨2027, 1, 4⟩, 52, false, true, some ⟨2027, 8, 3⟩, none, false⟩ ⟨2027, 12, 1⟩ = .ja ∧
    wahlrechtAbs1 t muster ⟨⟨2027, 1, 4⟩, 52, false, true, none, none, false⟩ ⟨2027, 10, 4⟩ = .nein ∧
    wahlrechtAbs1 t muster ⟨⟨2027, 1, 4⟩, 52, false, true, none, none, false⟩ ⟨2027, 10, 5⟩ = .ja := by
  decide +kernel

end AustrianLawLean.AZG.Zeitguthaben19e
