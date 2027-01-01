import AustrianLawLean.LAG.Elternkarenz
import AustrianLawLean.MSchG.KarenzErsatzAustritt15m

/-!
# Landarbeitsgesetz 2021: Elternteilzeit, Karenz statt Teilzeit, Austritt (§§ 44 bis 54, 56 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 44 (`NOR40255859`), § 45 (`NOR40255860`), § 46 (`NOR40232665`), § 47 (`NOR40232666`), § 48 (`NOR40255861`), § 49 (`NOR40255862`), § 50 (`NOR40255863`), § 51 (`NOR40232670`), § 52 (`NOR40232671`), § 53 (`NOR40255864`), § 54 (`NOR40232673`), § 56 (`NOR40232675`).

Zitate:
* **§ 44 Abs 1 Satz 4 Z 2 LAG:** „die Arbeitnehmerin bzw. der Arbeitnehmer zu diesem Zeitpunkt in einem Betrieb (§ 276) mit mehr als 20 Arbeitnehmerinnen und Arbeitnehmern beschäftigt ist“.
* **§ 44 Abs 3 Satz 2 LAG:** „In Betrieben mit saisonal schwankender Arbeitnehmerzahl gilt das Erfordernis der Mindestanzahl der Arbeitnehmerinnen und Arbeitnehmer als erfüllt, wenn die Arbeitnehmerzahl im Jahr vor dem Antritt der Teilzeitbeschäftigung durchschnittlich mehr als 20 Arbeitnehmerinnen und Arbeitnehmer betragen hat.“
* **§ 54 Abs 1 LAG:** „Die Mutter bzw. der Vater kann bei Inanspruchnahme einer Karenz nach § 35, § 36, § 38, § 39 oder § 53 bis spätestens sechs Wochen nach Ende der Karenz den vorzeitigen Austritt aus dem Arbeitsverhältnis erklären.“
* **§ 54 Abs 2 Schlussteil LAG:** „innerhalb von drei Monaten ihren Austritt aus dem Arbeitsverhältnis erklären.“
* **§ 430 Abs 8 Satz 3 LAG** (sinngemäß): Die neuen Fassungen der §§ 44 Abs 1, 45, 48 Abs 1 und 50 Abs 2 gelten für Eltern, die die Absicht der Elternteilzeit ab dem 1. November 2023 bekannt geben.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde „LAG §44“ bis „LAG §56“ (Justiz, erste 10 Treffer). Ein Treffer zu § 47 (1957, Zählung eines Vorgängergesetzes) ist nicht eingeflossen.

## Vergleich mit MSchG und VKG

Das Verfahren nach §§ 47 und 48 (Fristen, gerichtlicher Vergleich, Klagen) ist in `MSchG.TeilzeitVerfahren15k` gerechnet und wird hier wiederverwendet; die Schutz- und Anfechtungsregeln in `MSchG.KarenzSchutz`. Abweichend ist der Austritt nach § 54 LAG befristet: bis sechs Wochen **nach** dem Ende der Karenz und drei Monate ab Geburt oder Annahme. Nach § 15r MSchG (`MSchG.KarenzErsatzAustritt15m`) geht er nur während der Schutzfrist nach der Geburt, bis acht Wochen nach der Annahme und bis drei Monate **vor** dem Ende der Karenz (zwei Monate, wenn sie kürzer als drei Monate dauert).

## Annahmen und Lesarten

1. **Alte Fälle:** § 44 Abs 1, § 45, § 48 Abs 1 und § 50 Abs 2 gelten für Bekanntgaben ab dem 1. 11. 2023, § 49 Abs 1 und 2 und § 53 Abs 1 für ab dann geborene Kinder; davor ist die Antwort `offen` oder fehlt.
2. **Wochenstunden** sind in Zehntelstunden erfasst (120 = zwölf Stunden).
3. **„binnen einer Woche“, „drei Monate“, „sechs Wochen“** nach dem Kalender; ein freier letzter Tag bleibt offen.

## Nicht modelliert

* `@nicht-modelliert p46/abs5/satz1, p46/abs6/satz1: je Seite nur ein Verlangen auf Änderung und eines auf Beendigung`
* `@nicht-modelliert p48/abs1/satz1: Beiziehung des Betriebsrats auf Verlangen`
* `@nicht-modelliert p46/abs9: vorzeitiges Ende durch Karenz oder Teilzeit für ein weiteres Kind`
* `@nicht-modelliert p46/abs10: auch außerhalb der Bandbreite vereinbarte Teilzeit ist eine nach § 44 oder § 45`
* `@nicht-modelliert p44/abs1/satz4: Einleitung „nur dann, wenn“, mit Z 1 bis 3 gerechnet`
* `@nicht-modelliert p44/abs1/s1/satz1: Beginn, Dauer, Ausmaß und Lage sind zu vereinbaren, Abwägung der Interessen ohne Rechtsfolge hier`
* `@nicht-modelliert p44/abs2/satz1: Vordienstzeiten beim selben Arbeitgeber in die Dienstzeit der Eingabe einzurechnen`
* `@nicht-modelliert p44/abs2/satz2: ebenso Zeiten mit Wiedereinstellungszusage, in die Eingabe einzurechnen`
* `@nicht-modelliert p44/abs3/satz1: die Arbeitnehmerzahl ist die regelmäßige, Eingabe`
* `@nicht-modelliert p44/abs4/satz3: Wirkung der Kündigung der Betriebsvereinbarung auf laufende Teilzeit, Betriebsverfassung`
* `@nicht-modelliert p46/abs2/satz2: Zurückziehen verwirkt das Recht nicht, als Eingabe ‚noch nicht in Anspruch genommen‘`
* `@nicht-modelliert p46/abs3/s1/satz3: Verweis auf § 35 Abs 4 zweiter Satz (Betriebshilfe nach GSVG/BSVG), in `lag_teilzeitFruehestens``
* `@nicht-modelliert p46/abs8/satz1: Bestätigung über Beginn und Dauer auf Verlangen, Ausstellungspflicht`
* `@nicht-modelliert p46/abs8/satz2: Mitunterfertigung der Bestätigung`
* `@nicht-modelliert p47/abs1/satz1: Beiziehung des Betriebsrats, `MSchG.TeilzeitVerfahren15k.betriebsratBeizuziehen``
* `@nicht-modelliert p47/abs1/satz3: schriftliche Aufzeichnung des Ergebnisses, Dokumentationspflicht`
* `@nicht-modelliert p47/abs1/satz4: Unterzeichnung und Kopie, Dokumentationspflicht`
* `@nicht-modelliert p47/abs2/satz2: das Ergebnis ist dem Antrag anzuschließen, Verfahren`
* `@nicht-modelliert p47/abs9/satz1: kein Kostenersatz, Prozessrecht`
* `@nicht-modelliert p47/abs9/satz2: eingeschränkte Rechtsmittel, Prozessrecht`
* `@nicht-modelliert p48/abs8: Verweis auf § 47 Abs 9, Prozessrecht`
* `@nicht-modelliert p50/abs1/satz4: der Schutz gilt auch im Verfahren nach §§ 47, 48; Eingabe des Verfahrensstandes in `MSchG.KarenzSchutz.teilzeitSchutz``
* `@nicht-modelliert p50/abs2/satz2: sinngemäße Anwendung des § 354 Abs 8 (Paket 6)`
* `@nicht-modelliert p50/abs2/satz6: fehlende Begründung berührt die Beendigung nicht`
* `@nicht-modelliert p53/abs2: Bekanntgabe unverzüglich und Nachweis, Meldepflicht ohne Rechtsfolge hier`
* `@nicht-modelliert p56/t1: sinngemäße Geltung der §§ 34 bis 55 in der Fassung für Väter für Frauen als Elternteil nach § 144 ABGB; die Eingaben wählen die Rolle`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44 bis 54 LAG (Elternteilzeit, Verfahren, Schutz, Karenz statt Teilzeit, Austritt) | `lag_teilzeit_betrieb`, `lag_austritt_karenz`, `lag_teilzeit_schutz_ende`

namespace AustrianLawLean.LAG.Elternteilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.LAG.Elternkarenz (neuesKarenzrecht bisZum)

/-- § 430 Abs 8 Satz 3: Neue Regeln für Bekanntgaben ab dem 1. 11. 2023. -/
def neuesTeilzeitrecht (bekanntgabe : Datum) : Bool := Datum.le ⟨2023, 11, 1⟩ bekanntgabe

/-! ### §§ 44, 45: Anspruch und Vereinbarung -/

/-- Die Voraussetzungen des § 44 Abs 1 und 3. Wochenstunden in Zehntelstunden. -/
structure Lage where
  /-- Monate ununterbrochener Dienstzeit beim Antritt, einschließlich anzurechnender Vordienstzeiten (Abs 2). -/
  dienstMonate : Nat
  /-- Regelmäßige Zahl der Beschäftigten im Betrieb (§ 276). -/
  beschaeftigte : Nat
  /-- Bei saisonal schwankender Zahl: Durchschnitt im Jahr vor dem Antritt. -/
  saisonDurchschnitt : Option Nat
  vorherZehntel : Nat
  nachherZehntel : Nat
  lehrling : Bool
  deriving DecidableEq, Repr

/-- § 44 Abs 1 Z 2, Abs 3: mehr als 20; im Saisonbetrieb genügt ein Jahresdurchschnitt von mehr als 20.
    @key p44/abs1/z2, p44/abs3/satz2 -/
def lag_betriebGross (l : Lage) : Bool := decide (20 < l.beschaeftigte) || l.saisonDurchschnitt.any (fun d => decide (20 < d))

/-- § 44 Abs 1 Z 3, § 45: Reduktion um mindestens 20 % und nicht unter zwölf Stunden.
    @key p44/abs1/z3 -/
def lag_bandbreite (vorher nachher : Nat) : Bool := decide (5 * nachher ≤ 4 * vorher ∧ 120 ≤ nachher)

/-- Ergebnis zu §§ 44, 45. -/
inductive Teilzeitrecht where
  /-- § 44 Abs 1: Anspruch. -/
  | anspruch
  /-- § 45: Kein Anspruch, nur Vereinbarung. -/
  | nurVereinbarung
  deriving DecidableEq, Repr

/-- § 44 Abs 1 und 4, § 45: Welches Recht auf Teilzeit besteht, bei einer Bekanntgabe ab dem 1. 11. 2023? `none`: ältere Bekanntgabe. `betriebsvereinbarung`: eine Betriebsvereinbarung nach § 345 Abs 1 Z 26 gibt den Anspruch.
    Nötig sind drei Jahre Dienstzeit, mehr als 20 Beschäftigte oder die Betriebsvereinbarung, die Bandbreite und kein Lehrverhältnis. Ohne Anspruch bleibt die Vereinbarung nach § 45, auch im kleinen Betrieb; auch sie muss die Bandbreite einhalten.
    @key p44/abs1/satz1, p44/abs1/z1, p44/abs1/s1/satz2, p44/abs4/satz1, p44/abs4/satz2, p45/t1 -/
def lag_teilzeitrecht (bekanntgabe : Datum) (l : Lage) (betriebsvereinbarung : Bool) : Option Teilzeitrecht :=
  if neuesTeilzeitrecht bekanntgabe then
    some (if decide (36 ≤ l.dienstMonate) && !l.lehrling && lag_bandbreite l.vorherZehntel l.nachherZehntel &&
        (lag_betriebGross l || betriebsvereinbarung) then .anspruch else .nurVereinbarung)
  else none

/-- Befund (§ 44 Abs 1 Z 1 bis 3, Abs 3, 4): 36 Monate, mehr als 20 oder Saisonschnitt über 20, mindestens 20 % weniger und 12 Stunden; 20 Beschäftigte geben nur mit Betriebsvereinbarung einen Anspruch. -/
theorem lag_teilzeit_betrieb :
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 21, none, 400, 320, false⟩ false = some .anspruch ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨35, 21, none, 400, 320, false⟩ false = some .nurVereinbarung ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 20, none, 400, 320, false⟩ false = some .nurVereinbarung ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 20, none, 400, 320, false⟩ true = some .anspruch ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨35, 20, none, 400, 320, false⟩ true = some .nurVereinbarung ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 20, some 21, 400, 320, false⟩ false = some .anspruch ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 20, some 20, 400, 320, false⟩ true = some .anspruch ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 21, none, 400, 321, false⟩ false = some .nurVereinbarung ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 21, none, 200, 119, false⟩ false = some .nurVereinbarung ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 21, none, 200, 120, false⟩ false = some .anspruch ∧
    lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 21, none, 400, 320, true⟩ false = some .nurVereinbarung ∧
    lag_teilzeitrecht ⟨2023, 10, 31⟩ ⟨36, 21, none, 400, 320, false⟩ false = none := by decide

/-- § 44 Abs 1 Satz 1 bis 3: Höchstausmaß in Monaten: sieben Jahre, abzüglich der Zeit von der Geburt bis zum frühesten Beginn und der Elternkarenz beider, zuzüglich der Zeit zwischen siebtem Geburtstag und späterem Schuleintritt.
    @key p44/abs1/satz2, p44/abs1/satz3 -/
def lag_hoechstausmassMonate (bisFruehestens karenzBeider nachSiebtemBisSchule : Nat) : Nat :=
  84 + nachSiebtemBisSchule - (bisFruehestens + karenzBeider)

/-- § 44 Abs 1 Satz 1: Anspruch nur bis zum Ablauf des achten Lebensjahres des Kindes. -/
def lag_imZeitraum (geburt tag : Datum) : Bool := Datum.lt tag (geburt.plusJahre 8)

/-! ### § 46: Gemeinsame Bestimmungen -/

/-- § 46 Abs 1, Abs 2 Satz 1 und 3: Gemeinsamer Haushalt oder Obsorge, anderer Elternteil nicht gleichzeitig in Karenz, noch nicht für dieses Kind genutzt, Dauer mindestens zwei Monate.
    @key p46/abs1, p46/abs2/satz1, p46/abs2/satz3 -/
def lag_teilzeitZulaessig (haushaltOderObsorge andererInKarenz schonGenutzt : Bool) (dauerMonate : Nat) : Bool :=
  haushaltOderObsorge && !andererInKarenz && !schonGenutzt && decide (2 ≤ dauerMonate)

/-- § 46 Abs 3: Erster möglicher Tag: nach dem Beschäftigungsverbot der Mutter (`endeVerbot`); ist die Mutter nicht Arbeitnehmerin, für den Vater nach 8 oder 12 Wochen (`lag_vaterFruehestensTag`).
    @key p46/abs3/satz1, p46/abs3/z1, p46/abs3/z2, p46/abs3/s1/satz1 -/
def lag_teilzeitFruehestens (vater mutterArbeitnehmerin besondereGeburt betriebshilfeVerkuerzt : Bool) (geburt endeVerbot : Datum) : Option Datum :=
  AustrianLawLean.LAG.Elternkarenz.lag_vaterFruehestensTag (!vater || mutterArbeitnehmerin) besondereGeburt betriebshilfeVerkuerzt geburt endeVerbot

/-- § 46 Abs 3 Satz 2, Abs 4: Bis wann muss die Teilzeit schriftlich bekannt gegeben werden? Beim frühesten Antritt die Mutter bis Ende Schutzfrist, der Vater acht Wochen nach der Geburt; später drei Monate vor Beginn; ist der Zeitraum bis zum Beginn kürzer als drei Monate, wieder bis Ende Schutzfrist bzw. acht Wochen.
    @key p46/abs3/s1/satz2, p46/abs4/satz1, p46/abs4/satz2 -/
def lag_bekanntgabeRechtzeitig (mutter fruehesterAntritt : Bool) (geburt endeSchutzfrist beginn am : Datum) : Wertung :=
  if fruehesterAntritt || Datum.lt beginn (endeSchutzfrist.plusMonate 3) then
    AustrianLawLean.LAG.Elternkarenz.lag_karenzMeldung mutter geburt endeSchutzfrist am
  else Wertung.ofBool (Datum.le am (monateZurueck beginn 3))

/-- § 46 Abs 5 Satz 2 und Abs 6 Satz 2: Vorlauf für eine Änderung oder vorzeitige Beendigung: drei Monate, bei einer Teilzeit unter drei Monaten zwei.
    @key p46/abs5/satz2, p46/abs6/satz2 -/
def lag_aenderungVorlaufMonate (teilzeitMonate : Nat) : Nat := if teilzeitMonate < 3 then 2 else 3

/-- § 46 Abs 7: Sonderzahlungen im Kalenderjahr mit Teilzeit im Verhältnis von Voll- und Teilzeit (Zähler, Nenner); `teilzeitMonate` ≤ 12.
    @key p46/abs7 -/
def lag_sonderzahlungen (voll teilzeitPromille teilzeitMonate : Nat) : Option (Nat × Nat) :=
  if 12 < teilzeitMonate ∨ 1000 < teilzeitPromille then none
  else some (voll * (1000 * (12 - teilzeitMonate) + teilzeitPromille * teilzeitMonate), 12000)

theorem lag_elternteilzeit_raender :
    lag_teilzeitZulaessig true false false 2 = true ∧ lag_teilzeitZulaessig true false false 1 = false ∧
    lag_teilzeitZulaessig false false false 6 = false ∧ lag_teilzeitZulaessig true true false 6 = false ∧
    lag_teilzeitZulaessig true false true 6 = false ∧ lag_hoechstausmassMonate 3 12 5 = 74 ∧ lag_hoechstausmassMonate 40 46 5 = 3 ∧
    lag_imZeitraum ⟨2025, 4, 1⟩ ⟨2033, 3, 31⟩ = true ∧ lag_imZeitraum ⟨2025, 4, 1⟩ ⟨2033, 4, 1⟩ = false ∧
    lag_teilzeitFruehestens true false true false ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some ⟨2027, 5, 25⟩ ∧
    lag_teilzeitFruehestens false false true false ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some ⟨2027, 4, 27⟩ ∧
    lag_aenderungVorlaufMonate 2 = 2 ∧ lag_aenderungVorlaufMonate 3 = 3 ∧ lag_sonderzahlungen 1200 500 6 = some (10800000, 12000) ∧
    lag_sonderzahlungen 1200 500 13 = none ∧ lag_sonderzahlungen 1200 1001 6 = none ∧
    lag_bekanntgabeRechtzeitig false false ⟨2027, 3, 1⟩ ⟨2027, 5, 10⟩ ⟨2027, 12, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    lag_bekanntgabeRechtzeitig false false ⟨2027, 3, 1⟩ ⟨2027, 5, 10⟩ ⟨2027, 12, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    lag_bekanntgabeRechtzeitig false false ⟨2027, 3, 1⟩ ⟨2027, 5, 10⟩ ⟨2027, 8, 9⟩ ⟨2027, 4, 26⟩ = .ja ∧
    lag_bekanntgabeRechtzeitig false false ⟨2027, 3, 1⟩ ⟨2027, 5, 10⟩ ⟨2027, 8, 9⟩ ⟨2027, 4, 27⟩ = .nein ∧
    lag_bekanntgabeRechtzeitig true true ⟨2027, 3, 1⟩ ⟨2027, 5, 10⟩ ⟨2027, 12, 1⟩ ⟨2027, 5, 10⟩ = .ja  := by decide +kernel

/-! ### §§ 47, 48: Verfahren (wie §§ 15k, 15l MSchG) -/

/-- § 47 Abs 1 Satz 2 und § 47 Abs 2 Satz 1: Stand am Tag `am` nach der Bekanntgabe beim Anspruch auf Teilzeit: vier Wochen zur Einigung, dann zwei Wochen für den Antrag des Betriebs nach § 433 Abs 1 ZPO, sonst Antritt zu den bekannt gegebenen Bedingungen.
    @key p47/abs1/satz2, p47/abs2/satz1 -/
def lag_nachBekanntgabe (regel : Regel) (bekanntgabe beginn am : Datum) (einig : Bool)
    (antrag : Option AustrianLawLean.MSchG.TeilzeitVerfahren15k.Antrag) : Option AustrianLawLean.MSchG.TeilzeitVerfahren15k.Stand :=
  AustrianLawLean.MSchG.TeilzeitVerfahren15k.nachBekanntgabe regel bekanntgabe beginn am einig antrag

/-- § 47 Abs 3: Letzter Tag für die Klage des Betriebs: vier Wochen ab Einlangen des Antrags und eine weitere Woche; findet der Vergleichsversuch erst danach statt, eine Woche ab dem folgenden Tag.
    @key p47/abs3/satz1, p47/abs3/satz2 -/
def lag_klagsfristEnde (regel : Regel) (einlangen : Datum) (vergleich : AustrianLawLean.MSchG.TeilzeitVerfahren15k.Vergleich) : Option Ende :=
  AustrianLawLean.MSchG.TeilzeitVerfahren15k.klagsfristEnde regel einlangen vergleich

/-- § 47 Abs 4: Der Klage des Betriebs ist stattzugeben, wenn die betrieblichen Erfordernisse überwiegen; sonst wird die Teilzeit mit Rechtskraft wirksam.
    @key p47/abs4/satz1, p47/abs4/satz2 -/
def lag_teilzeitWirksam (ueberwiegen : Wertung) (rechtskraft : Bool) : Wertung :=
  AustrianLawLean.MSchG.TeilzeitVerfahren15k.teilzeitWirksam ueberwiegen rechtskraft

/-- § 48 Abs 1 Satz 2, Abs 2 und 3: Bei der vereinbarten Teilzeit kann der Elternteil nach zwei Wochen ohne Einigung klagen; die Klage ist abzuweisen, soweit sachliche Gründe die Ablehnung tragen. Die Ablehnung ist schriftlich zu begründen (Bekanntgaben ab 1. 11. 2023).
    @key p48/abs1/satz2, p48/abs2, p48/abs3 -/
def lag_klageVereinbart (bekanntgabe am : Datum) (einig : Bool) (voraussetzungen sachlicheGruende : Wertung) :
    AustrianLawLean.MSchG.TeilzeitVerfahren15k.Klage :=
  AustrianLawLean.MSchG.TeilzeitVerfahren15k.klageVereinbart bekanntgabe am einig voraussetzungen sachlicheGruende

/-- § 48 Abs 1 Satz 2: Die Ablehnung der begehrten Teilzeit nach § 45 ist schriftlich zu begründen; `none`: Bekanntgabe vor dem 1. 11. 2023. -/
def lag_ablehnungSchriftlich (bekanntgabe : Datum) (abgelehnt : Bool) : Option Bool :=
  AustrianLawLean.MSchG.TeilzeitVerfahren15k.schriftlicheBegruendung bekanntgabe abgelehnt

/-- § 47 Abs 5 bis 8, § 48 Abs 4 bis 7: Änderung oder vorzeitige Beendigung: wer muss klagen, bis wann, und was gilt ohne Klage (Einigung: vier Wochen beim Anspruch, zwei bei der Vereinbarung, dann eine Woche).
    @key p47/abs5/satz1, p47/abs5/satz2, p47/abs5/satz3, p47/abs7/satz1, p47/abs7/satz2, p48/abs4/satz1, p48/abs4/satz2, p48/abs6/satz1, p48/abs6/satz2 -/
def lag_aenderungKlage (regel : Regel) (g : AustrianLawLean.MSchG.TeilzeitVerfahren15k.Grundlage)
    (a : AustrianLawLean.MSchG.TeilzeitVerfahren15k.Antragsteller) (bekanntgabe : Datum) :
    AustrianLawLean.MSchG.TeilzeitVerfahren15k.Antragsteller × Ende × AustrianLawLean.MSchG.TeilzeitVerfahren15k.OhneKlage :=
  (AustrianLawLean.MSchG.TeilzeitVerfahren15k.klagender g a,
   AustrianLawLean.MSchG.TeilzeitVerfahren15k.aenderungsKlageEnde regel g bekanntgabe,
   AustrianLawLean.MSchG.TeilzeitVerfahren15k.ohneKlage g a)

/-- § 47 Abs 6 und 8, § 48 Abs 5 und 7: Urteil über Änderung oder Beendigung: die betrieblichen Erfordernisse müssen überwiegen; beantragt der Elternteil, gewinnt er, wenn sie nicht überwiegen.
    @key p47/abs6, p47/abs8, p48/abs5, p48/abs7 -/
def lag_aenderungNachUrteil (wer : AustrianLawLean.MSchG.TeilzeitVerfahren15k.Antragsteller) (ueberwiegen : Wertung) : Wertung :=
  AustrianLawLean.MSchG.TeilzeitVerfahren15k.aenderungNachUrteil wer ueberwiegen

/-! ### §§ 49, 53: Karenz statt Teilzeit -/

/-- § 49 Abs 1 und 2: Bekanntgabe, statt der Teilzeit oder bis zur Entscheidung Karenz zu nehmen: binnen einer Woche nach Scheitern der Einigung, oder binnen einer Woche nach Zugang des verlorenen Urteils. `none`: Kind vor dem 1. 11. 2023.
    @key p49/abs1/satz1, p49/abs1/z1, p49/abs1/z2, p49/abs1/s1, p49/abs2 -/
def lag_karenzStattTeilzeit (kindTag ereignis meldung : Datum) : Option Wertung :=
  if neuesKarenzrecht kindTag then
    some (if Datum.lt meldung ereignis then .offen else bisZum (ereignis.plusTage 7) meldung)
  else none

/-- § 53 Abs 1: Lehnt der Arbeitgeber eines Elternteils ab und nimmt dieser keine Karenz, kann der andere Karenz nehmen, längstens bis zur Höchstgrenze nach § 35 Abs 1, 1a, 8, § 36 Abs 1. `none`: Kind vor dem 1. 11. 2023.
    @key p53/abs1 -/
def lag_karenzErsatz (abgelehnt andererNimmtKarenz : Bool) (beginn ende : Datum)
    (kind : AustrianLawLean.MSchG.AdoptionKarenzRechte15c.Karenzfall) : Option AustrianLawLean.MSchG.KarenzErsatzAustritt15m.Ersatz :=
  if neuesKarenzrecht kind.geburt then
    some (AustrianLawLean.MSchG.KarenzErsatzAustritt15m.karenzErsatz abgelehnt andererNimmtKarenz beginn ende kind)
  else none

/-! ### § 50: Kündigungs- und Entlassungsschutz -/

/-- § 50 Abs 1: Schutz ab Bekanntgabe, frühestens vier Monate vor Antritt und nicht vor Geburt, bis vier Wochen nach Ende, höchstens vier Wochen nach dem vierten Geburtstag.
    @key p50/abs1/satz1, p50/abs1/satz2 -/
def lag_teilzeitSchutz (z : AustrianLawLean.MSchG.KarenzSchutz.Teilzeit) (tag : Datum) : Option Wertung :=
  AustrianLawLean.MSchG.KarenzSchutz.teilzeitSchutz z tag .steht

/-- § 50 Abs 1 Satz 3: Entlassung nur mit Zustimmung des Gerichts aus den Gründen des § 109 Abs 2.
    @key p50/abs1/satz3 -/
def lag_entlassungTeilzeit (zustimmungGericht grund109 : Bool) : Bool := zustimmungGericht && grund109

/-- § 50 Abs 2 Satz 1: Dauert die Teilzeit über den vierten Geburtstag hinaus oder beginnt sie danach, ist eine Kündigung wegen der Teilzeit anfechtbar. `none`: Bekanntgabe vor dem 1. 11. 2023 oder unmögliche Daten.
    @key p50/abs2/satz1 -/
def lag_anfechtbarAbs2 (z : AustrianLawLean.MSchG.KarenzSchutz.Teilzeit) (wegenTeilzeit : Wertung) : Option Wertung :=
  if neuesTeilzeitrecht z.bekanntgabe then AustrianLawLean.MSchG.KarenzSchutz.anfechtbarAbs2 z wegenTeilzeit else none

/-- § 50 Abs 2 Satz 3 bis 5: Schriftliche Begründung auf Verlangen: fünf Kalendertage zum Verlangen, fünf zum Ausstellen (`lag_begruendungFristgerecht`). `schriftlich`: das Verlangen ist schriftlich.
    @key p50/abs2/satz3, p50/abs2/satz4, p50/abs2/satz5 -/
def lag_begruendungVerlangen (z : AustrianLawLean.MSchG.KarenzSchutz.Teilzeit) (schriftlich : Bool) (zugang verlangen : Datum) : Option Wertung :=
  if neuesTeilzeitrecht z.bekanntgabe then
    some (if schriftlich then AustrianLawLean.LAG.Elternkarenz.lag_begruendungFristgerecht zugang verlangen else .nein)
  else none

/-- § 50 Abs 3: Weitere Erwerbstätigkeit ohne Zustimmung: Kündigung deswegen binnen acht Wochen ab Kenntnis.
    @key p50/abs3 -/
def lag_nebentaetigkeitKuendigung (geburt : Datum) (elternteilzeit : Wertung) (aufgenommen zustimmung : Bool) (kenntnis zugang : Datum) : Option Wertung :=
  AustrianLawLean.MSchG.KarenzSchutz.nebentaetigkeitKuendigung geburt elternteilzeit aufgenommen zustimmung kenntnis zugang

/-- Befund (§ 50 Abs 1, Abs 2): Eine Teilzeit bis zum siebten Geburtstag (geboren am 15. 3. 2024) ist vier Jahre und vier Wochen geschützt, danach nur anfechtbar. -/
theorem lag_teilzeit_schutz_ende :
    lag_teilzeitSchutz ⟨⟨2024, 3, 15⟩, ⟨2025, 1, 10⟩, ⟨2025, 9, 1⟩, ⟨2031, 3, 14⟩, .ja⟩ ⟨2028, 4, 10⟩ = some .ja ∧
    lag_teilzeitSchutz ⟨⟨2024, 3, 15⟩, ⟨2025, 1, 10⟩, ⟨2025, 9, 1⟩, ⟨2031, 3, 14⟩, .ja⟩ ⟨2028, 4, 20⟩ = some .nein ∧
    lag_anfechtbarAbs2 ⟨⟨2024, 3, 15⟩, ⟨2025, 1, 10⟩, ⟨2025, 9, 1⟩, ⟨2031, 3, 14⟩, .ja⟩ .ja = some .ja ∧
    lag_anfechtbarAbs2 ⟨⟨2022, 3, 15⟩, ⟨2023, 1, 10⟩, ⟨2023, 9, 1⟩, ⟨2029, 3, 14⟩, .ja⟩ .ja = none ∧
    lag_begruendungVerlangen ⟨⟨2024, 3, 15⟩, ⟨2025, 1, 10⟩, ⟨2025, 9, 1⟩, ⟨2031, 3, 14⟩, .ja⟩ true ⟨2027, 6, 2⟩ ⟨2027, 6, 7⟩ = some .ja ∧
    lag_begruendungVerlangen ⟨⟨2024, 3, 15⟩, ⟨2025, 1, 10⟩, ⟨2025, 9, 1⟩, ⟨2031, 3, 14⟩, .ja⟩ false ⟨2027, 6, 2⟩ ⟨2027, 6, 7⟩ = some .nein ∧
    lag_entlassungTeilzeit true true = true ∧ lag_entlassungTeilzeit true false = false ∧
    lag_entlassungTeilzeit false true = false := by decide +kernel

/-! ### §§ 51, 52: Adoption, Lage der Arbeitszeit -/

/-- § 51: Für Adoptiv- und Pflegeeltern beginnt die Teilzeit frühestens mit der Annahme oder Übernahme; beim frühesten Beginn ist unverzüglich bekannt zu geben. `none`: nicht zum frühesten Zeitpunkt.
    @key p51/t1/satz1, p51/t1/satz2 -/
def lag_adoptionTeilzeit (aufnahme beginn : Datum) (unverzueglich : Wertung) : Bool × Option Wertung :=
  (AustrianLawLean.MSchG.KarenzErsatzAustritt15m.teilzeitBeginnErlaubt aufnahme beginn,
   AustrianLawLean.MSchG.KarenzErsatzAustritt15m.bekanntgabeTeilzeitSofort (decide (beginn = aufnahme)) unverzueglich)

/-- § 52: Für die Änderung nur der Lage der Arbeitszeit gelten §§ 44 bis 51, ohne dass das Ausmaß zählt: der Anspruch hängt dann nicht an der Bandbreite.
    @key p52/t1 -/
def lag_lageAnspruch (bekanntgabe : Datum) (l : Lage) (betriebsvereinbarung : Bool) : Option Teilzeitrecht :=
  lag_teilzeitrecht bekanntgabe { l with vorherZehntel := 400, nachherZehntel := 320 } betriebsvereinbarung

/-! ### § 54: Austritt -/

/-- § 54 Abs 1: Austritt bei Karenz ab `beginn` bis `letzter`, bis spätestens sechs Wochen nach ihrem Ende; vor Beginn der Karenz offen.
    @key p54/abs1 -/
def lag_austrittKarenz (beginn letzter erklaerung : Datum) : Wertung :=
  if Datum.lt erklaerung beginn then .offen else bisZum (letzter.plusTage 42) erklaerung

/-- § 54 Abs 2: Die Mutter kann nach der Geburt eines lebenden Kindes oder nach Annahme oder Übernahme eines Kindes unter zwei Jahren innerhalb von drei Monaten austreten (`ereignis`: Geburt oder Übernahme).
    @key p54/abs2/satz1, p54/abs2/z1, p54/abs2/z2, p54/abs2/s1 -/
def lag_austrittMutter (mutter lebendOderUnter2 : Bool) (ereignis erklaerung : Datum) : Wertung :=
  if !mutter || !lebendOderUnter2 || Datum.lt erklaerung ereignis then .nein
  else bisZum (ereignis.plusMonate 3) erklaerung

/-- Befund (§ 54, abweichend von § 15r MSchG): Nach einer Karenz bis 31. 3. 2027 ist der Austritt bis 12. 5. erklärt rechtzeitig; die Mutter hat nach der Geburt drei Monate. -/
theorem lag_austritt_karenz :
    lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 12⟩ = .ja ∧ lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 13⟩ = .nein ∧
    lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2025, 12, 31⟩ = .offen ∧ lag_austrittMutter true true ⟨2027, 3, 2⟩ ⟨2027, 6, 2⟩ = .ja ∧
    lag_austrittMutter true true ⟨2027, 3, 2⟩ ⟨2027, 6, 3⟩ = .nein ∧ lag_austrittMutter false true ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein ∧
    lag_austrittMutter true false ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein ∧ lag_austrittMutter true true ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .nein := by decide +kernel

theorem lag_teilzeit_verfahren_beispiele :
    lag_nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 13⟩ false none = some .warten ∧
    lag_nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false none = some .antreten ∧
    lag_klagsfristEnde .zivilrecht ⟨2026, 3, 2⟩ .keiner = some (.am (Datum.toTag ⟨2026, 4, 7⟩)) ∧
    lag_teilzeitWirksam .nein true = .ja ∧ lag_teilzeitWirksam .ja true = .nein ∧
    lag_klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ false .ja .nein = .zuFrueh ∧
    lag_ablehnungSchriftlich ⟨2023, 10, 31⟩ true = none ∧ lag_ablehnungSchriftlich ⟨2023, 11, 1⟩ true = some true ∧
    lag_aenderungNachUrteil .dienstnehmerin .nein = .ja ∧ lag_aenderungNachUrteil .dienstgeber .nein = .nein ∧
    (lag_aenderungKlage .zivilrecht .vereinbart .dienstnehmerin ⟨2026, 3, 2⟩).1 = .dienstnehmerin := by decide +kernel

theorem lag_teilzeit_adoption_lage :
    lag_adoptionTeilzeit ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ .ja = (true, some .ja) ∧ lag_adoptionTeilzeit ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ .ja = (false, none) ∧
    lag_lageAnspruch ⟨2027, 1, 1⟩ ⟨36, 21, none, 200, 200, false⟩ false = some .anspruch ∧
    lag_karenzStattTeilzeit ⟨2025, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    lag_karenzStattTeilzeit ⟨2025, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    lag_karenzStattTeilzeit ⟨2025, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = some .offen ∧
    lag_karenzStattTeilzeit ⟨2023, 10, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = none ∧
    lag_karenzErsatz true false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨⟨2023, 10, 31⟩, none, false, false, false⟩ = none ∧
    lag_karenzErsatz true false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = some (.bis ⟨2026, 6, 1⟩) ∧
    lag_nebentaetigkeitKuendigung ⟨2025, 1, 1⟩ .ja true false ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some .ja := by decide +kernel

/-- Weitere Ränder: Stichtag 1. November 2023, Betriebsgröße 20 und 21, Sonderzahlungen an den Grenzen, Austritt am Anfangstag. -/
theorem lag_teilzeit_weitere_raender :
    neuesTeilzeitrecht ⟨2023, 11, 1⟩ = true ∧ neuesTeilzeitrecht ⟨2023, 10, 31⟩ = false ∧
    lag_betriebGross ⟨36, 20, none, 400, 320, false⟩ = false ∧ lag_betriebGross ⟨36, 21, none, 400, 320, false⟩ = true ∧
    lag_betriebGross ⟨36, 5, some 20, 400, 320, false⟩ = false ∧ lag_betriebGross ⟨36, 5, some 21, 400, 320, false⟩ = true ∧
    lag_sonderzahlungen 100 1000 12 = some (100 * 12000, 12000) ∧ lag_sonderzahlungen 100 1001 6 = none ∧
    lag_sonderzahlungen 100 500 13 = none ∧
    lag_bekanntgabeRechtzeitig false false ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    lag_karenzStattTeilzeit ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    lag_karenzStattTeilzeit ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ = some .nein ∧
    lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 1, 1⟩ = .ja ∧
    lag_austrittMutter true true ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧
    lag_lageAnspruch ⟨2027, 1, 1⟩ ⟨36, 21, none, 1, 1, false⟩ false = some .anspruch := by
  decide +kernel

/-- Karenz statt Teilzeit: der siebente Tag zählt noch. Die Lage der Arbeitszeit: bei 20 Beschäftigten ein Anspruch nur mit Betriebsvereinbarung. -/
theorem lag_teilzeit_lage_raender :
    lag_karenzStattTeilzeit ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ = some .ja ∧
    lag_lageAnspruch ⟨2027, 1, 1⟩ ⟨36, 20, none, 1, 1, false⟩ false = some .nurVereinbarung ∧
    lag_lageAnspruch ⟨2027, 1, 1⟩ ⟨36, 20, none, 1, 1, false⟩ true = some .anspruch := by
  decide +kernel

end AustrianLawLean.LAG.Elternteilzeit
