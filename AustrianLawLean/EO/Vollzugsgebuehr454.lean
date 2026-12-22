import AustrianLawLean.EO.Zahlung462
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.EO.Vollzug252a
import AustrianLawLean.EO.Exekutionspaket19

/-!
# Vollzugsgebühr (§§ 454 bis 456 EO)

Wann der betreibende Gläubiger eine Vollzugsgebühr zu entrichten hat (Exekutionsantrag, Antrag auf Neuvollzug, Antrag auf neuerliche Versteigerung), wie hoch sie je Exekutionsmittel ist, was gilt, wenn ein Antrag mehrere Exekutionsmittel nennt, und welche Bestimmungen des Gerichtsgebührengesetzes und des Gerichtlichen Einbringungsgesetzes sinngemäß gelten. Die Gebühr fließt dem Bund zu; die Vergütung des Gerichtsvollziehers rechnen `Zahlung462`, `Verguetung457` und `Handlungsverguetung464`. Beträge in Cent.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 454 (`NOR40233984`), § 455 (`NOR40233985`), § 456 (`NOR40233986`).

Zitate:
* **§ 454 EO:**
  * § 454 Abs 1: „Der betreibende Gläubiger hat mit Einbringung des Exekutionsantrags und bei der Exekution auf bewegliche Sachen auch mit dem Antrag auf Neuvollzug oder auf neuerliche Versteigerung die Vollzugsgebühr nach § 455 zu entrichten.“
  * § 454 Abs 2: „Bei Protokollaranträgen ist die Gebühr mit dem Beginn der Niederschrift zu entrichten.“
  * § 454 Abs 3: „Ein Antrag auf Neuvollzug im Sinne des Abs. 1 ist insbesondere jeder Antrag auf Vollzug in den Fällen des § 252d Abs. 1 Z 2 und 3, nicht jedoch im Fall des § 249a Abs. 1 Z 4.“
* **§ 455 EO:**
  * § 455 Satz 1: „Die Vollzugsgebühr beträgt für 1. die Zwangsverwaltung einer Liegenschaft, eines Superädifikats oder eines Baurechts 20 Euro, 2. die Zwangsversteigerung einer Liegenschaft, eines Superädifikats oder eines Baurechts 20 Euro, 3. die Exekution auf bewegliche Sachen oder auf Forderungen aus Papieren nach § 321 7,50 Euro, 4. die Exekution auf Vermögensrechte 20 Euro, 5. die Exekution zur Herausgabe oder Leistung beweglicher Sachen 9 Euro und 6. die Räumungsexekution 30 Euro.“
  * § 455 Satz 2: „Wenn der betreibende Gläubiger in einem Antrag mehr als ein Exekutionsmittel zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen beantragt, dann ist nur die höhere Gebühr zu entrichten.“
* **§ 456 EO:**
  * § 456 Abs 1 Satz 1: „Auf die Vollzugsgebühren sind sinngemäß anzuwenden“
  * § 456 Abs 1 Z 1: „§ 4 Abs. 1 bis 4 und Abs. 6 GGG über die Art der Gebührenentrichtung,“
  * § 456 Abs 1 Z 2: „§ 7 Abs. 2 bis 4 GGG über die Zahlungspflicht,“
  * § 456 Abs 1 Z 3: „§§ 8 bis 10 sowie 12, 13 und 21 Abs. 1 bis 3 GGG über die Gebührenfreiheit und“
  * § 456 Abs 1 Z 4: „§ 31 Abs. 1 bis 4 GGG über den Gebührenmehrbetrag.“
  * § 456 Abs 2: „Auf die Vollzugsgebühren ist das Gerichtliche Einbringungsgesetz mit Ausnahme des § 6a Abs. 3 anzuwenden.“

Verweisziel § 21 des Gerichtsgebührengesetzes (GGG, RIS `10002667`, `NOR40243696`):
* § 21 Abs 1 GGG: „Im Exekutionsverfahren ist der Verpflichtete zur Zahlung der Gerichtsgebühren, die die gebührenbefreite Partei zu entrichten gehabt hätte, auf jeden Fall verpflichtet, soweit nicht der Antrag des betreibenden Gläubigers abgewiesen wird oder soweit nicht nach § 75 EO die Gebühren dem Gläubiger zur Last fallen.“
* § 21 Abs 3 Satz 1 GGG: „In den Fällen, in denen das Exekutionsverfahren nach § 39 Abs. 1 Z 1 oder 9 EO eingestellt wird, ist der Verpflichtete von den Gerichtsgebühren, die die gebührenbefreite Partei zu entrichten gehabt hätte, auch dann befreit, wenn keine Entscheidung des Exekutionsgerichtes nach § 75 EO ergangen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 454, 455 und 456 (je 0 Treffer). Nicht abgefragt: § 21 GGG, VwGH und VfGH.

## Spannungen und Lesarten

* **Neuvollzug bei Papieren nach § 321 (§ 454 Abs 1 gegen § 455 Satz 1):** § 454 Abs 1 verlangt die Gebühr für den Neuvollzug ‚bei der Exekution auf bewegliche Sachen‘. § 455 nennt die Forderungen aus Papieren nach § 321 daneben als eigenen Fall, § 249 Abs 1 Satz 3 rechnet sie zur Bewilligung der Exekution auf bewegliche Sachen. Ob der Neuvollzug nur wegen solcher Papiere die Gebühr auslöst, ist offen (`pflicht454_je_mittel`).
* **Antrag auf neuerliche Versteigerung in einem alten Verfahren (§ 502 Abs 9):** Für Exekutionsanträge bis 30. Juni 2021 gilt der Erste Abschnitt nur bei einem späteren Antrag ‚auf Neuvollzug‘. Den Antrag auf neuerliche Versteigerung nennt § 502 Abs 9 nicht; das Modell folgt dem Wortlaut (‚nicht geregelt‘, `pflicht454_uebergang`).

## Befunde

* **Neuvollzug nach der Drittschuldnererklärung ist gebührenfrei (`neuvollzug454_249a`):** Das gilt für alle Werte der übrigen Merkmale, auch wenn ein früherer Vollzug ergebnislos war.
* **Nur die höhere Gebühr (`gebuehr455_nie_mehr_als_20`):** Für jede Kombination von Exekutionsmitteln auf das bewegliche Vermögen zur Hereinbringung einer Geldforderung sind höchstens 20 Euro zu zahlen. Für das unbewegliche Vermögen und für Herausgabe und Räumung gilt das nicht: Zwangsverwaltung und Zwangsversteigerung in einem Antrag kosten 40 Euro (`gebuehr455_beispiele`).
* **Exekutionspakete (`paket455_beispiele`):** Das einfache Paket (§ 19 Abs 2) kostet 7,50 Euro, das erweiterte (§ 20) 20 Euro, weil es auch die Exekution auf Vermögensrechte umfasst.
* **Gebührenbefreiter Gläubiger (`pflicht454_befreiung`, `pflicht454_nie_beide`, `verpflichteter456_genau`):** Er zahlt nicht; ob er befreit ist, ist eine Wertung, dieselbe Eingabe für beide Seiten. Nach dem Modell zahlen nie beide zugleich. Der Verpflichtete zahlt nur dann nicht, wenn der Antrag abgewiesen wird, die Kosten nach § 75 dem Gläubiger zur Last fallen oder nach § 39 Abs 1 Z 1 oder 9 eingestellt wird.

## Modellumfang

**Annahmen:**

* **Übergangsrecht (§ 502 Abs 9):** Der Exekutionsantrag oder der Antrag auf Neuvollzug muss nach dem 30. Juni 2021 bei Gericht einlangen; gerechnet in `pflicht454` über `Uebergang502`. Für ältere Fälle ‚nicht geregelt‘.
* Nennt § 455 für eine Exekution keinen Betrag (etwa für die Exekution auf eine Gehaltsforderung oder die zwangsweise Pfandrechtsbegründung), ist nach §§ 454 und 455 nichts zu entrichten; das Ergebnis ist dann ‚kein Betrag‘ (`none`), nicht 0. Die Pauschalgebühr nach dem GGG (Tarifpost 4) ist eine andere Gebühr.
* Der Begriff ‚zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen‘ erfasst die Exekution auf bewegliche Sachen, auf Papiere nach § 321 und auf Vermögensrechte.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026): 144 Mutanten, 127 gültig, 126 getötet, 1 überlebt, 17 ungültig. Der Überlebende ist gleichwertig: In `paket455` stehen Papiere nach § 321 statt der beweglichen Sachen, beide kosten 7,50 Euro. `weitererAntrag454` hat keinen gültigen Werkzeug-Mutanten; drei Handmutanten sind getötet. Nach dem Review nur `befreiung456` und `pflicht454`: 12 Mutanten, 3 gültig, 3 getötet, 0 überlebt, 9 ungültig; fünf Handmutanten an `befreiung456`, getötet.

## Nicht modelliert

* Der Inhalt der übrigen Verweisziele: §§ 4, 7, 8 bis 10, 12, 13, 21 Abs 2 und 31 GGG und das GEG. `verweis456` sagt nur, ob sie anzuwenden sind.
* Ob mehrere Liegenschaften in einem Antrag die Gebühr vervielfachen: Der Text sagt ‚einer Liegenschaft‘; eine Aussage dazu trifft das Modell nicht. Jeder Eintrag der Liste ist ein Exekutionsmittel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 454 bis 456 EO | `pflicht454_je_mittel`, `pflicht454_uebergang`, `neuvollzug454_249a`, `gebuehr455_nie_mehr_als_20`, `paket455_beispiele`, `pflicht454_nie_beide`, `verpflichteter456_genau`

namespace AustrianLawLean.EO.Vollzugsgebuehr454

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Uebergang502 (nach502)
open AustrianLawLean.EO.Einstellung39 (Grund39)
open AustrianLawLean.EO.Exekutionspaket19 (Antrag19 erfasst19)

/-! ## Höhe (§ 455) -/

/-- Exekutionsmittel mit Vollzugsgebühr (§ 455 Satz 1) und andere. -/
inductive Mittel455 where
  /-- Zwangsverwaltung einer Liegenschaft, eines Superädifikats oder eines Baurechts. -/
  | zwangsverwaltung
  /-- Zwangsversteigerung einer Liegenschaft, eines Superädifikats oder eines Baurechts. -/
  | zwangsversteigerung
  /-- Exekution auf bewegliche Sachen. -/
  | beweglicheSachen
  /-- Exekution auf Forderungen aus Papieren nach § 321. -/
  | papiere321
  /-- Exekution auf Vermögensrechte. -/
  | vermoegensrechte
  /-- Exekution zur Herausgabe oder Leistung beweglicher Sachen. -/
  | herausgabe
  /-- Räumungsexekution. -/
  | raeumung
  /-- Eine Exekution, die § 455 nicht nennt (etwa auf eine Gehaltsforderung oder durch zwangsweise Pfandrechtsbegründung). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 455 Satz 1:** Die Vollzugsgebühr je Exekutionsmittel; für nicht genannte kein Betrag (`none`).
    * @key 10001700/p455/t1/satz1 -/
def gebuehr455 : Mittel455 → Option Nat
  | .zwangsverwaltung => some 2000
  | .zwangsversteigerung => some 2000
  | .beweglicheSachen => some 750
  | .papiere321 => some 750
  | .vermoegensrechte => some 2000
  | .herausgabe => some 900
  | .raeumung => some 3000
  | .andere => none

/-- **§ 455 Satz 2:** Dient das Exekutionsmittel der Hereinbringung einer Geldforderung auf das bewegliche Vermögen?
    * @key 10001700/p455/t1/satz2 -/
def beweglich455 : Mittel455 → Bool
  | .beweglicheSachen => true
  | .papiere321 => true
  | .vermoegensrechte => true
  | _ => false

/-- Die Gebühren einer Liste: die höchste unter den Mitteln auf das bewegliche Vermögen und die Summe aller anderen.
    * @key 10001700/p455/t1/satz2 -/
def teile455 : List Mittel455 → Nat × Nat
  | [] => (0, 0)
  | m :: rest =>
    let (hoechste, summe) := teile455 rest
    let g := (gebuehr455 m).getD 0
    if beweglich455 m then (max g hoechste, summe) else (hoechste, g + summe)

/-- **§ 455:** Die Vollzugsgebühr für einen Antrag mit mehreren Exekutionsmitteln: je Mittel die Gebühr (Satz 1), unter den Mitteln auf das bewegliche Vermögen nur die höchste (Satz 2). Nennt § 455 keines davon, kein Betrag (`none`).
    * @key 10001700/p455/t1/satz1
    * @key 10001700/p455/t1/satz2 -/
def gebuehrAntrag455 (mittel : List Mittel455) : Option Nat :=
  if mittel.any (fun m => (gebuehr455 m).isSome) then some ((teile455 mittel).1 + (teile455 mittel).2) else none

/-- **§ 455 mit §§ 19 und 20:** Die Vollzugsgebühr für einen Antrag auf ein Exekutionspaket ohne Exekutionsmittel, einfach oder erweitert. Maßgeblich ist, ob das Paket die Exekution auf bewegliche Sachen und auf andere Rechte des beweglichen Vermögens erfasst (`Exekutionspaket19.erfasst19`, der Gläubiger beantragt nichts anderes).
    * @key 10001700/p455/t1/satz2 -/
def paket455 (erweitert : Bool) : Option Nat :=
  let a : Antrag19 := if erweitert then .erweitert true else .ohneMittel true
  gebuehrAntrag455 ((if erfasst19 a .fahrnis = .besteht then [.beweglicheSachen] else []) ++
    (if erfasst19 a .anderesBeweglich = .besteht then [.vermoegensrechte] else []))

/-! ## Gebührenpflicht (§ 454) -/

/-- **§ 454 Abs 3:** Ist der Antrag auf Vollzug ein Antrag auf Neuvollzug? ‚insbesondere‘ in den Fällen des § 252d Abs 1 Z 2 (kein Vollzugsort, Tatsache) und Z 3 (ergebnislos, `Vollzug252a.ergebnislos252e`), gerechnet über `Vollzug252a.anlass252d`; auch in anderen Fällen (Wertung). Nicht im Fall des § 249a Abs 1 Z 4, wenn also neben einer Gehaltsexekution der Vollzug nach Erhalt der Drittschuldnererklärung beantragt wird (`Fahrnis249.z4_249a`). Ist dieser Fall offen, bleibt ein sonst gegebener Neuvollzug offen.
    * @key 10001700/p454/abs3 -/
def neuvollzug454 (nachErklaerung249a : Wertung) (keinVollzugsort : Bool) (ergebnislos sonst : Wertung) : Wertung :=
  (nachErklaerung249a.nicht).und ((Vollzug252a.anlass252d false keinVollzugsort ergebnislos false false).oder sonst)

/-- Der gebührenpflichtige Vorgang (§ 454 Abs 1), mit den Tagen, an denen die Anträge bei Gericht eingelangt sind. -/
inductive Vorgang454 where
  /-- Einbringung des Exekutionsantrags. -/
  | exekutionsantrag (eingelangt : KalenderTag)
  /-- Antrag auf Vollzug; ob er ein Neuvollzug ist, sagt die Wertung (`neuvollzug454`). -/
  | neuvollzug (exekutionsantrag eingelangt : KalenderTag) (istNeuvollzug : Wertung)
  /-- Antrag auf neuerliche Versteigerung. -/
  | neuerlicheVersteigerung (exekutionsantrag eingelangt : KalenderTag)
  deriving DecidableEq, Repr

/-- Ist der Vorgang zeitlich möglich? Der weitere Antrag kann nicht vor dem Exekutionsantrag einlangen.
    * Keine Stelle des Gesetzes; Baustein. -/
def moeglich454 : Vorgang454 → Bool
  | .exekutionsantrag _ => true
  | .neuvollzug e n _ => !Datum.lt n.val e.val
  | .neuerlicheVersteigerung e n => !Datum.lt n.val e.val

/-- Löst ein weiterer Antrag (Neuvollzug, neuerliche Versteigerung) bei diesem Exekutionsmittel die Gebühr aus? Bei beweglichen Sachen ja, bei Papieren nach § 321 offen, sonst nicht geregelt.
    * @key 10001700/p454/abs1 -/
def weitererAntrag454 : Mittel455 → Ausgang
  | .beweglicheSachen => .besteht
  | .papiere321 => .offen
  | _ => .nichtGeregelt

/-- **§ 456 Abs 1 Z 3:** Die Gebührenpflicht des Gläubigers unter Beachtung einer Gebührenfreiheit nach §§ 8 bis 10, 12, 13 oder 21 GGG (Wertung): befreit `ausgeschlossen`, ungeklärt `offen`. Besteht schon sonst keine Pflicht, bleibt es dabei.
    * @key 10001700/p456/abs1/z3 -/
def befreiung456 (glaeubigerBefreit : Wertung) (pflicht : Ausgang) : Ausgang :=
  if pflicht = .nichtGeregelt then .nichtGeregelt
  else match glaeubigerBefreit with
    | .nein => pflicht
    | .ja => .ausgeschlossen
    | .offen => if pflicht = .ausgeschlossen then .ausgeschlossen else .offen

/-- **§ 454 Abs 1 mit § 502 Abs 9:** Hat der betreibende Gläubiger für den Vorgang die Vollzugsgebühr zu entrichten? Mit dem Exekutionsantrag für jedes Mittel, für das § 455 einen Betrag nennt; mit dem Antrag auf Neuvollzug oder neuerliche Versteigerung nur für das, was `weitererAntrag454` ergibt. Anwendbar, wenn der Exekutionsantrag oder der Antrag auf Neuvollzug nach dem 30. Juni 2021 eingelangt ist. Ist der Gläubiger von den Gebühren befreit (§ 456 Abs 1 Z 3, dieselbe Eingabe wie in `verpflichteter456`), entfällt seine Pflicht (`ausgeschlossen`); ist die Befreiung ungeklärt, `offen`. Zeitlich unmöglich: `none`.
    * @key 10001700/p454/abs1
    * @key 10001700/p456/abs1/z3 -/
def pflicht454 (v : Vorgang454) (m : Mittel455) (glaeubigerBefreit : Wertung) : Option Ausgang :=
  if !moeglich454 v then none
  else some (befreiung456 glaeubigerBefreit (match v with
    | .exekutionsantrag e => nach502 (.vollzugsgebuehr e none) (if (gebuehr455 m).isSome then .besteht else .nichtGeregelt)
    | .neuvollzug e n ist => nach502 (.vollzugsgebuehr e (some n))
        (match ist with
          | .ja => weitererAntrag454 m
          | .nein => .nichtGeregelt
          | .offen => if weitererAntrag454 m = .nichtGeregelt then .nichtGeregelt else .offen)
    | .neuerlicheVersteigerung e _ => nach502 (.vollzugsgebuehr e none) (weitererAntrag454 m)))

/-- Wie der Antrag eingebracht wird (§ 454 Abs 1 und 2). -/
inductive Einbringung454 where
  /-- Durch Schriftsatz oder elektronisch, am Tag der Einbringung. -/
  | eingebracht (tag : KalenderTag)
  /-- Zu Protokoll: Tag des Beginns und des Endes der Niederschrift. -/
  | protokoll (beginn ende : KalenderTag)
  deriving DecidableEq, Repr

/-- **§ 454 Abs 1 und 2:** Der Tag, an dem die Gebühr zu entrichten ist: mit der Einbringung, bei Protokollaranträgen schon mit dem Beginn der Niederschrift. Endet die Niederschrift vor ihrem Beginn, unmöglich (`none`).
    * @key 10001700/p454/abs1
    * @key 10001700/p454/abs2 -/
def entrichtung454 : Einbringung454 → Option KalenderTag
  | .eingebracht t => some t
  | .protokoll b e => if Datum.lt e.val b.val then none else some b

/-! ## Anwendbarkeit anderer Vorschriften (§ 456) -/

/-- Eine Bestimmung des Gerichtsgebührengesetzes (Paragraph, Absatz) oder des Gerichtlichen Einbringungsgesetzes. -/
inductive Norm456 where
  /-- GGG: Paragraph und Absatz. -/
  | ggg (paragraph absatz : Nat)
  /-- GEG: § 6a mit Absatz. -/
  | geg6a (absatz : Nat)
  /-- GEG: jeder andere Paragraph. -/
  | gegSonst
  deriving DecidableEq, Repr

/-- **§ 456:** Ist die Bestimmung auf Vollzugsgebühren (sinngemäß) anzuwenden? Vom GGG § 4 Abs 1 bis 4 und 6, § 7 Abs 2 bis 4, §§ 8, 9, 10, 12 und 13, § 21 Abs 1 bis 3 (mit Abs 2a) und § 31 Abs 1 bis 4; andere Bestimmungen des GGG nennt § 456 nicht. Vom GEG alles außer § 6a Abs 3.
    * @key 10001700/p456/abs1/satz1
    * @key 10001700/p456/abs1/z1
    * @key 10001700/p456/abs1/z2
    * @key 10001700/p456/abs1/z3
    * @key 10001700/p456/abs1/z4
    * @key 10001700/p456/abs2 -/
def verweis456 : Norm456 → Ausgang
  | .ggg p a =>
    if (p = 4 ∧ a ∈ [1, 2, 3, 4, 6]) ∨ (p = 7 ∧ a ∈ [2, 3, 4]) ∨ p ∈ [8, 9, 10, 12, 13] ∨ (p = 21 ∧ a ∈ [1, 2, 3]) ∨ (p = 31 ∧ a ∈ [1, 2, 3, 4])
    then .besteht else .nichtGeregelt
  | .geg6a a => if a = 3 then .ausgeschlossen else .besteht
  | .gegSonst => .besteht

/-- **§ 456 Abs 1 Z 3 mit § 21 Abs 1 und 3 GGG:** Hat der Verpflichtete die Vollzugsgebühr zu zahlen, weil der betreibende Gläubiger davon befreit ist? Ist der Gläubiger nicht befreit, sagt § 21 nichts. Sonst ja, außer der Antrag wird abgewiesen, es wird nach § 39 Abs 1 Z 1 oder 9 eingestellt oder die Kosten fallen nach § 75 dem Gläubiger zur Last (Ausgang von `Kosten74.aberkennungBeide75`, dort `ausgeschlossen`; offen bleibt offen).
    * @key 10001700/p456/abs1/z3 -/
def verpflichteter456 (glaeubigerBefreit : Wertung) (abgewiesen : Bool) (eingestellt : Option Grund39) (nach75 : Ausgang) : Ausgang :=
  match glaeubigerBefreit with
  | .nein => .nichtGeregelt
  | w =>
    if abgewiesen || eingestellt = some .z1 || eingestellt = some .z9 || nach75 = .ausgeschlossen then .ausgeschlossen
    else if nach75 = .offen then .offen
    else folgeWenn w

/-! ## Sätze -/

/-- **§ 455 Satz 1:** Alle Beträge. -/
theorem gebuehr455_werte :
    gebuehr455 .zwangsverwaltung = some 2000 ∧ gebuehr455 .zwangsversteigerung = some 2000 ∧ gebuehr455 .beweglicheSachen = some 750 ∧
    gebuehr455 .papiere321 = some 750 ∧ gebuehr455 .vermoegensrechte = some 2000 ∧ gebuehr455 .herausgabe = some 900 ∧
    gebuehr455 .raeumung = some 3000 ∧ gebuehr455 .andere = none := by decide

/-- **§ 455:** Bewegliche Sachen und Vermögensrechte: 20 Euro, in jeder Reihenfolge. Zwangsverwaltung und Zwangsversteigerung: 40 Euro. Herausgabe und Räumung: 39 Euro. Zwangsversteigerung und bewegliche Sachen: 27,50 Euro. Nur eine nicht genannte Exekution oder kein Mittel: kein Betrag; neben beweglichen Sachen ändert sie nichts. -/
theorem gebuehr455_beispiele :
    gebuehrAntrag455 [.beweglicheSachen, .vermoegensrechte] = some 2000 ∧ gebuehrAntrag455 [.vermoegensrechte, .papiere321] = some 2000 ∧
    gebuehrAntrag455 [.zwangsverwaltung, .zwangsversteigerung] = some 4000 ∧ gebuehrAntrag455 [.herausgabe, .raeumung] = some 3900 ∧
    gebuehrAntrag455 [.zwangsversteigerung, .beweglicheSachen] = some 2750 ∧ gebuehrAntrag455 [.beweglicheSachen, .papiere321] = some 750 ∧
    gebuehrAntrag455 [.andere] = none ∧ gebuehrAntrag455 [] = none ∧ gebuehrAntrag455 [.beweglicheSachen, .andere] = some 750 := by decide

/-- **§ 455 Satz 2 (für alle Listen):** Betreffen alle Exekutionsmittel das bewegliche Vermögen, ist die Gebühr höchstens 20 Euro. -/
theorem gebuehr455_nie_mehr_als_20 (l : List Mittel455) (h : ∀ m ∈ l, beweglich455 m = true) (g : Nat) (hg : gebuehrAntrag455 l = some g) :
    g ≤ 2000 := by
  have hs : ∀ l : List Mittel455, (∀ m ∈ l, beweglich455 m = true) → (teile455 l).1 ≤ 2000 ∧ (teile455 l).2 = 0 := by
    intro l
    induction l with
    | nil => intro _; exact ⟨by decide, rfl⟩
    | cons m r ih =>
      intro hl
      have hm := hl m (List.mem_cons_self ..)
      have hr := ih (fun x hx => hl x (List.mem_cons_of_mem _ hx))
      have hw : (gebuehr455 m).getD 0 ≤ 2000 := by cases m <;> simp_all [gebuehr455, beweglich455]
      simp only [teile455, hm, ite_true]
      exact ⟨Nat.max_le.mpr ⟨hw, hr.1⟩, hr.2⟩
  unfold gebuehrAntrag455 at hg
  split at hg
  · have := hs l h
    simp only [Option.some.injEq] at hg
    omega
  · simp at hg

/-- **§ 455 mit §§ 19 und 20:** Einfaches Paket 7,50 Euro, erweitertes 20 Euro. -/
theorem paket455_beispiele : paket455 false = some 750 ∧ paket455 true = some 2000 := by decide

/-- **§ 454 Abs 3 (für alle Merkmale):** Im Fall des § 249a Abs 1 Z 4 nie Neuvollzug. -/
theorem neuvollzug454_249a (kein : Bool) (e s : Wertung) : neuvollzug454 .ja kein e s = .nein := by
  cases kein <;> cases e <;> cases s <;> decide

/-- **§ 454 Abs 3:** Kein Vollzugsort oder ergebnisloser Vollzug: Neuvollzug; ein anderer Grund nach Wertung; nichts davon: nein. Ungeklärter Fall des § 249a Abs 1 Z 4 oder ungeklärtes Ergebnis: offen. -/
theorem neuvollzug454_beispiele :
    neuvollzug454 .nein true .nein .nein = .ja ∧ neuvollzug454 .nein false .ja .nein = .ja ∧ neuvollzug454 .nein false .nein .ja = .ja ∧
    neuvollzug454 .nein false .nein .nein = .nein ∧ neuvollzug454 .offen true .nein .nein = .offen ∧
    neuvollzug454 .nein false .offen .nein = .offen := by decide

/-- **§ 454 Abs 3 mit §§ 249a und 252e (Beispiel):** Drittschuldnererklärung am 2. März 2026 erhalten, Vollzug am 3. März beantragt, ein früherer Versuch war ergebnislos: kein Neuvollzug. Kommt die Erklärung erst am 4. März: Neuvollzug. -/
theorem neuvollzug454_mit_249a :
    neuvollzug454 (Fahrnis249.z4_249a (some (kt 2026 3 2)) (kt 2026 3 3)) false (Vollzug252a.ergebnislos252e true .nein) .nein = .nein ∧
    neuvollzug454 (Fahrnis249.z4_249a (some (kt 2026 3 4)) (kt 2026 3 3)) false (Vollzug252a.ergebnislos252e true .nein) .nein = .ja := by decide

/-- **§ 454 Abs 1 (für alle Exekutionsmittel):** Mit dem Exekutionsantrag vom 1. Juli 2021 oder später genau dann, wenn § 455 einen Betrag nennt; mit dem Neuvollzug und der neuerlichen Versteigerung bei beweglichen Sachen, bei Papieren offen, sonst nicht geregelt. -/
theorem pflicht454_je_mittel (m : Mittel455) :
    (pflicht454 (.exekutionsantrag (kt 2021 7 1)) m .nein = some .besteht ↔ m ≠ .andere) ∧
    pflicht454 (.neuvollzug (kt 2026 1 7) (kt 2026 3 2) .ja) m .nein = some (weitererAntrag454 m) ∧
    pflicht454 (.neuerlicheVersteigerung (kt 2026 1 7) (kt 2026 3 2)) m .nein = some (weitererAntrag454 m) ∧
    (weitererAntrag454 m = .besteht ↔ m = .beweglicheSachen) ∧ (weitererAntrag454 m = .offen ↔ m = .papiere321) := by
  cases m <;> decide

/-- **§ 454 mit § 502 Abs 9 (bewegliche Sachen):** Exekutionsantrag vom 30. Juni 2021: nicht geregelt. Mit Antrag auf Neuvollzug vom 1. Juli 2021 besteht die Pflicht, vom 30. Juni 2021 nicht. Ein späterer Antrag auf neuerliche Versteigerung im alten Verfahren ist nicht erfasst. Weiterer Antrag vor dem Exekutionsantrag unmöglich, am selben Tag möglich. -/
theorem pflicht454_uebergang :
    pflicht454 (.exekutionsantrag (kt 2021 6 30)) .beweglicheSachen .nein = some .nichtGeregelt ∧
    pflicht454 (.neuvollzug (kt 2021 6 1) (kt 2021 7 1) .ja) .beweglicheSachen .nein = some .besteht ∧
    pflicht454 (.neuvollzug (kt 2021 6 1) (kt 2021 6 30) .ja) .beweglicheSachen .nein = some .nichtGeregelt ∧
    pflicht454 (.neuerlicheVersteigerung (kt 2021 6 1) (kt 2026 3 2)) .beweglicheSachen .nein = some .nichtGeregelt ∧
    pflicht454 (.neuvollzug (kt 2026 3 2) (kt 2026 3 1) .ja) .beweglicheSachen .nein = none ∧
    pflicht454 (.neuerlicheVersteigerung (kt 2026 3 2) (kt 2026 3 1)) .beweglicheSachen .nein = none ∧
    pflicht454 (.neuvollzug (kt 2026 3 2) (kt 2026 3 2) .ja) .beweglicheSachen .nein = some .besteht ∧
    pflicht454 (.neuerlicheVersteigerung (kt 2026 3 2) (kt 2026 3 2)) .beweglicheSachen .nein = some .besteht := by decide

/-- **§ 454 Abs 1 und 3:** Kein Neuvollzug: nicht geregelt; ungeklärt: offen bei beweglichen Sachen, bei Vermögensrechten nicht geregelt. -/
theorem pflicht454_wertung :
    pflicht454 (.neuvollzug (kt 2026 1 7) (kt 2026 3 2) .nein) .beweglicheSachen .nein = some .nichtGeregelt ∧
    pflicht454 (.neuvollzug (kt 2026 1 7) (kt 2026 3 2) .offen) .beweglicheSachen .nein = some .offen ∧
    pflicht454 (.neuvollzug (kt 2026 1 7) (kt 2026 3 2) .offen) .vermoegensrechte .nein = some .nichtGeregelt := by decide

/-- **§ 454 Abs 2:** Niederschrift vom 2. bis 3. März 2026: zu entrichten am 2. März. Ende vor Beginn unmöglich. -/
theorem entrichtung454_beispiele :
    entrichtung454 (.eingebracht (kt 2026 3 3)) = some (kt 2026 3 3) ∧ entrichtung454 (.protokoll (kt 2026 3 2) (kt 2026 3 3)) = some (kt 2026 3 2) ∧
    entrichtung454 (.protokoll (kt 2026 3 2) (kt 2026 3 2)) = some (kt 2026 3 2) ∧ entrichtung454 (.protokoll (kt 2026 3 3) (kt 2026 3 2)) = none := by decide

/-- **§ 456 (Grenzen der Verweise):** Je Paragraph die genannten Absätze und die, die nicht genannt sind. -/
theorem verweis456_umfang :
    (∀ a ∈ [1, 2, 3, 4, 6], verweis456 (.ggg 4 a) = .besteht) ∧ (∀ a ∈ [5, 7], verweis456 (.ggg 4 a) = .nichtGeregelt) ∧
    (∀ a ∈ [2, 3, 4], verweis456 (.ggg 7 a) = .besteht) ∧ (∀ a ∈ [1, 5], verweis456 (.ggg 7 a) = .nichtGeregelt) ∧
    (∀ p ∈ [8, 9, 10, 12, 13], verweis456 (.ggg p 1) = .besteht) ∧ (∀ p ∈ [6, 11, 14], verweis456 (.ggg p 1) = .nichtGeregelt) ∧
    (∀ a ∈ [1, 2, 3], verweis456 (.ggg 21 a) = .besteht) ∧ verweis456 (.ggg 21 4) = .nichtGeregelt ∧
    (∀ a ∈ [1, 2, 3, 4], verweis456 (.ggg 31 a) = .besteht) ∧ verweis456 (.ggg 31 5) = .nichtGeregelt ∧
    verweis456 (.geg6a 2) = .besteht ∧ verweis456 (.geg6a 3) = .ausgeschlossen ∧ verweis456 (.geg6a 4) = .besteht ∧ verweis456 .gegSonst = .besteht := by
  decide

/-- **§ 21 Abs 1 und 3 GGG (für alle Fälle eines befreiten Gläubigers):** Der Verpflichtete zahlt genau dann, wenn der Antrag nicht abgewiesen, nicht nach § 39 Abs 1 Z 1 oder 9 eingestellt und die Kostenlast nach § 75 weder beim Gläubiger noch offen ist. -/
theorem verpflichteter456_genau (ab : Bool) (g : Option Grund39) (k : Ausgang) :
    verpflichteter456 .ja ab g k = .besteht ↔ ab = false ∧ g ≠ some .z1 ∧ g ≠ some .z9 ∧ k ≠ .ausgeschlossen ∧ k ≠ .offen := by
  unfold verpflichteter456
  cases ab <;> cases k <;> by_cases h1 : g = some .z1 <;> by_cases h9 : g = some .z9 <;> simp_all [folgeWenn]

/-- **§ 21 GGG (Beispiele):** Nicht befreiter Gläubiger: nicht geregelt. Befreiung ungeklärt: offen, aber bei Abweisung zahlt der Verpflichtete jedenfalls nicht. Einstellung nach § 39 Abs 1 Z 9: nein, nach Z 8: ja. Kostenlast nach § 75 offen: offen. -/
theorem verpflichteter456_beispiele :
    verpflichteter456 .nein false none .nichtGeregelt = .nichtGeregelt ∧ verpflichteter456 .offen false none .nichtGeregelt = .offen ∧
    verpflichteter456 .offen true none .nichtGeregelt = .ausgeschlossen ∧ verpflichteter456 .ja false (some .z9) .nichtGeregelt = .ausgeschlossen ∧
    verpflichteter456 .ja false (some .z1) .nichtGeregelt = .ausgeschlossen ∧ verpflichteter456 .ja false (some .z8) .nichtGeregelt = .besteht ∧
    verpflichteter456 .ja false none .offen = .offen := by decide

/-- **§ 454 mit § 456 Abs 1 Z 3 (Befreiung):** Exekutionsantrag auf bewegliche Sachen: nicht befreit zahlt der Gläubiger, befreit nicht, ungeklärt offen. Im alten Verfahren und ohne Betrag nach § 455 bleibt es auch dann bei nicht geregelt. -/
theorem pflicht454_befreiung :
    pflicht454 (.exekutionsantrag (kt 2026 3 2)) .beweglicheSachen .nein = some .besteht ∧
    pflicht454 (.exekutionsantrag (kt 2026 3 2)) .beweglicheSachen .ja = some .ausgeschlossen ∧
    pflicht454 (.exekutionsantrag (kt 2026 3 2)) .beweglicheSachen .offen = some .offen ∧
    pflicht454 (.neuvollzug (kt 2026 1 7) (kt 2026 3 2) .ja) .papiere321 .ja = some .ausgeschlossen ∧
    pflicht454 (.exekutionsantrag (kt 2021 6 30)) .beweglicheSachen .ja = some .nichtGeregelt ∧
    pflicht454 (.exekutionsantrag (kt 2026 3 2)) .andere .ja = some .nichtGeregelt := by decide

/-- Wo schon sonst keine Pflicht besteht, ändert die Befreiung nichts, ob sie feststeht oder nicht. -/
theorem befreiung456_ohne_pflicht (b : Wertung) :
    befreiung456 b .ausgeschlossen = .ausgeschlossen ∧ befreiung456 b .nichtGeregelt = .nichtGeregelt := by cases b <;> decide

/-- Eine Pflicht bleibt nur bestehen, wenn der Gläubiger nicht befreit ist. -/
theorem befreiung456_nur_ohne (b : Wertung) (p : Ausgang) (h : befreiung456 b p = .besteht) : b = .nein := by
  cases b <;> cases p <;> revert h <;> decide

/-- **§ 454 mit § 21 Abs 1 und 3 GGG (für alle Fälle und jede Befreiung):** Nach dem Modell zahlen nie beide zugleich: Besteht die Pflicht des Gläubigers, besteht die des Verpflichteten nach § 21 GGG nicht. -/
theorem pflicht454_nie_beide (v : Vorgang454) (m : Mittel455) (b : Wertung) (ab : Bool) (g : Option Grund39) (k : Ausgang)
    (h : pflicht454 v m b = some .besteht) : verpflichteter456 b ab g k = .nichtGeregelt := by
  have hb : b = .nein := by
    unfold pflicht454 at h
    split at h
    · simp at h
    · exact befreiung456_nur_ohne b _ (Option.some.inj h)
  subst hb; rfl

/-- **§ 21 Abs 1 GGG mit § 75 EO:** Wird nach einer Klage nach § 36 eingestellt, fallen die Kosten dem Gläubiger zur Last; der Verpflichtete zahlt die Gebühr des befreiten Gläubigers nicht. -/
theorem verpflichteter456_mit_75 :
    verpflichteter456 .ja false none (Kosten74.aberkennungBeide75 .besteht .impugnationsklage36 .nein .nein .nein) = .ausgeschlossen := by decide

end AustrianLawLean.EO.Vollzugsgebuehr454
