import AustrianLawLean.BAO.Fristen
import AustrianLawLean.ElAbgG.Abgabe
import AustrianLawLean.Grundlagen.Datum

/-! # Elektrizitätsabgabe: Jahresabrechnung und Bahnstrom

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, ElAbgG § 4 (NOR40246253), § 5 (NOR40258734), § 7 (NOR40273847), BAO § 108 (NOR12043881).

§ 5 Abs 6 und 7 (Auszug): „Beträgt die monatliche Steuerschuld nicht mehr als 50 Euro, so ist sie jahresweise nur einmal für das gesamte Jahr zu entrichten.“ „Ist die gesamte Steuerschuld eines Jahres nicht höher als 50 Euro, so wird die Abgabe nicht erhoben.“

§ 5 Abs 2 Satz 3 (Auszug): „Der Netzbetreiber kann jene Elektrizitätsabgabe, die er als Haftender abgeführt hat und die ihm trotz Geltendmachung der ihm zumutbaren Schritte nicht ersetzt wurde, bei Ermittlung der Jahresabgabenschuld abziehen.“

§ 5 Abs 8 (Auszug): „Anträge auf Vergütung nach § 2 Abs. 1 Z 1 und 2 sowie § 4 Abs. 3 sind nur für volle Kalendermonate zulässig und bei sonstigem Verlust des Anspruchs bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs bei dem nach Abs. 5 zuständigen Finanzamt zu stellen.“

## Was das Modul rechnet

* **Die Jahresabrechnung (`abrechnung`):** Aus den zwölf Monatsmengen eines Kalenderjahres rechnet es die Abgabe mit den Sätzen aus `ElAbgG.Abgabe.satz` und `ElAbgG.Abgabe.bahnstromSatz` (je Monat; die Sätze stehen nur dort), rundet die Jahressumme einmal nach § 204 BAO (`Energieabgaben.Gemeinsam.inCentGerundet`) und wendet § 5 Abs 6 und 7 an (`ElAbgG.Abgabe.jahresabgabeErhoben`, `ElAbgG.Abgabe.nurJaehrlichZuEntrichten`).
* **Der Abzug des Netzbetreibers (§ 5 Abs 2 Satz 3):** Er ist eine Befugnis („kann“). Das Modul nimmt den Betrag, den der Netzbetreiber tatsächlich abzieht, als Eingabe. Fehlt die Eigenschaft Netzbetreiber, nennt der Satz den Abzug nicht für andere Abgabenschuldner: Das Ergebnis ist ‚nicht geregelt‘ (`Ausgang.abzugNichtGeregelt`), nicht ‚unzulässig‘.
* **Die Vergütung für Bahnstrom (§ 4 Abs 3 Satz 2):** Sie und der Satz kommen aus `ElAbgG.Abgabe.bahnstromVerguetung`; das Ende der Antragsfrist (§ 5 Abs 8) rechnet `bahnAntragsende`, mit Kalender nach § 108 BAO (`bahnAntragsendeEffektiv`).

## Spannungen

**Lesart: Abzug vor oder nach der 50-Euro-Grenze.** § 5 Abs 2 Satz 3 lässt den Abzug „bei Ermittlung der Jahresabgabenschuld“ zu; § 5 Abs 7 knüpft an „die gesamte Steuerschuld eines Jahres“. Ob der Abzug die Steuerschuld mindert, bevor die Grenze geprüft wird (Lesart `AbzugLesart.abzugVorGrenze`), oder ob die Grenze an der Schuld vor dem Abzug hängt (`AbzugLesart.abzugNachGrenze`), sagt der Wortlaut nicht, und es gibt keine Rechtsprechung dazu. Das Modul wählt keine Seite: Die Lesart ist Eingabe von `abrechnung`. Sie unterscheiden sich nur dort, wo der Abzug die Schuld auf höchstens 50 Euro drückt (`abzug_lesarten_unterscheiden_sich`); ohne Abzug sind sie gleich (`ohneAbzugLesartGleich`), und der Abzug vor der Grenze belastet nie mehr (`abzugVorGrenzeNieMehr`).

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Befunde

* **Satz und Vergütung gehen im Modell auf (`bahnSatzPlusVerguetung`):** In jedem Monat ab Mai 2022 ist der Normalsatz gleich dem Bahnstromsatz plus dem Vergütungsbetrag (2026: 820 = 180 + 640 Millicent; 2025 und ab 2027: 1 500 = 180 + 1 320; 2022 bis 2024: 100 = 100 + 0). Die Vergütung führt also den Satz nach § 4 Abs 2 auf den ermäßigten Satz des Abs 3 zurück.
* **Die Millicent-Werte (Berichtigung):** 0,0018 Euro sind 180 Millicent, 0,0064 Euro 640 und 0,0132 Euro 1 320 (ein Euro sind 100 000 Millicent). Die früheren Werte 18, 64 und 132 im Grundmodul waren um den Faktor zehn zu klein und sind in `ElAbgG.Abgabe` berichtigt.
* **Die Summe gerundeter Monate ist nicht die einmal gerundete Jahressumme:** Zwölf Monate zu 508 kWh geben monatlich 4,17 Euro und in der Summe 50,04 Euro, einmal gerundet 49,99 Euro (`Faelle.Stromgrenze.stromJahresgrenze`). Das Modul rundet die Jahressumme einmal (Annahme 5 in `ElAbgG.Abgabe`).
* **Antragsfrist nur bei Anspruch (`bahnTerminBrauchtVerguetung`):** Für Monate von Mai 2022 bis Ende 2024 gibt es keinen Vergütungsanspruch (§ 7 Abs 12 Satz 1), also auch keine Antragsfrist (`Antrag.keinVerguetungsanspruch`); unvollständige Monate sind unzulässig (`Antrag.monatNichtVoll`). Der Beginn der Sperre im Mai 2022 hängt an § 7 Abs 12; sie darf nicht auf Vergütungen nach § 2 übertragen werden.

## Annahmen

* **Annahme (Kalender):** Das rechnerische Ende ist der 31. Dezember des Folgejahres. Dass § 108 Abs 3 BAO diese Antragsfrist des ElAbgG auf den nächsten Werktag rückt, ist eine Annahme (die BAO gilt nach ihrem § 2 für die Abgaben des Bundes; eine Entscheidung zu dieser Frist gibt es nicht). Der Kalender ist Parameter (`AVG.Fristen.Kalender`), kein fester Rahmen.
* **Annahme (normaler Satz):** Die Normalmenge einer Lieferung rechnet mit dem Satz für Lieferungen an Personen ohne die Voraussetzungen des SKZG, die Haushaltsmenge mit dem Satz für solche mit ihnen (`Annahme 1` in `ElAbgG.Abgabe`); Verbrauch nach § 1 Abs 1 Z 2 hat in jedem Monat denselben Satz wie die normale Lieferung.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 60 Mutanten, 57 gültig, 51 getötet, 6 überlebt, 3 ungültig (Fehler in einer Definition).
* Die 6 Überlebenden sind gleichwertig: Vertauschen der Faktoren von `abgabe` (Multiplikation, 4 Mutanten), `List.range' 1 13` statt `range' 1 12` (das `zip` mit zwölf Monaten schneidet ab) und der Tag 0. Jänner 2029 im Beispielkalender.
* Sätze ohne brechenden Mutanten: `bahnSatzPlusVerguetung` und `bahnTerminBrauchtVerguetung` sprechen über Definitionen in `ElAbgG.Abgabe` (Satz und Vergütung) bzw. über `bahnAntragsende`, dessen Mutanten die Beispiele töten; `bahnVerguetungCent` hat nur den gleichwertigen Faktorentausch als Überlebenden.

## Nicht modelliert

* Gutschriften (Abzug über der Jahresschuld: `Ausgang.abzugUeberSchuld`), jahresübergreifende Eingaben und andere Vergütungsarten nach § 2 ElAbgG.
* Der Ausgleich zum letzten Fälligkeitstag, die Festsetzung durch das Finanzamt und die Jahresabgabenerklärung (§ 5 Abs 1 bis 5): siehe die Zuordnungen unten.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10005027/p4/abs3/satz4: Vorgänge vor dem 1. Mai 2022: kein Satz im Modell (`Antrag.nichtModelliert`, `Ausgang.saetzeNichtModelliert`).
@nicht-modelliert 10003940/p108/abs1-2: Das Fristende ist hier ein Kalendertag (Ablauf des Kalenderjahres), keine nach Tagen, Wochen, Monaten oder Jahren gerechnete Frist.
@nicht-modelliert 10003940/p108/abs4: Der Postenlauf ist nicht modelliert (siehe `BAO.Fristen`).
@nicht-modelliert 10005027/p5/abs1: Fälligkeit und Zwölftel-Vorauszahlung: siehe `Energieabgaben.Gemeinsam.faelligkeit`; die Jahresabrechnung rechnet nur die Schuld, nicht ihre Fälligkeit.
@nicht-modelliert 10005027/p5/abs2/satz1: Der Ausgleich zum letzten Fälligkeitstag ist die Jahresabrechnung selbst; der Fälligkeitstag wird nicht gerechnet.
@nicht-modelliert 10005027/p5/abs2/satz2: Abweichendes Wirtschaftsjahr: das Modul rechnet das Kalenderjahr.
@nicht-modelliert 10005027/p5/abs3: Festsetzung durch das Finanzamt ist ein eigenes Verfahren.
@nicht-modelliert 10005027/p5/abs4: Veranlagung und Jahresabgabenerklärung bis 30. Juni sind Verfahren, nicht Rechnung.
@nicht-modelliert 10005027/p5/abs5: Örtliche Zuständigkeit ist keine Rechenregel.
@nicht-modelliert 10005027/p5/abs9: Verordnungsermächtigung ohne Rechtsfolge im Modell.
@nicht-modelliert 10005027/p7/abs1-10: Inkrafttreten und Übergangsbestimmungen früherer Fassungen, Beihilfevorbehalte (siehe `ElAbgG.Abgabe`).
@nicht-modelliert 10005027/p7/abs13-15: Beihilfevorbehalt und Inkrafttreten, keine Rechenregel.
-/
-- Modultabelle: Elektrizitätsabgabe und Bahnstrom | `bahnSatzPlusVerguetung`, `bahnTerminBrauchtVerguetung`, `ohneAbzugLesartGleich`, `abzugVorGrenzeNieMehr`, `abzug_lesarten_unterscheiden_sich`

namespace AustrianLawLean.Stromabrechnung
open AustrianLawLean AustrianLawLean.ElAbgG.Abgabe AustrianLawLean.Grundlagen AustrianLawLean.Energieabgaben.Gemeinsam
open AustrianLawLean.AVG.Fristen (Kalender)

/-- Wie die Jahresabgabe eingehoben wird: gar nicht (§ 5 Abs 7), nur einmal für das Jahr (§ 5 Abs 6: alle Monate bis 50 Euro),
    nur monatlich oder gemischt. -/
inductive Modus where | nichtErhoben | jaehrlich | monatlich | gemischt
  deriving DecidableEq, Repr

/-- Die Menge eines Kalendermonats in kWh, getrennt nach dem Satz: allgemeiner Satz, Lieferung an Haushalte mit den Voraussetzungen des
    SKZG (Satz 2026 nach § 7 Abs 16 Z 1) und qualifizierter Bahnstrom (§ 4 Abs 3 Satz 1). Es gibt keine negativen Korrekturen. -/
structure Monat where
  normalKwh : Nat
  skzgKwh : Nat
  bahnKwh : Nat
  deriving Repr

/-- Die Abgabe eines Monats in Millicent: jede Menge mal ihren Satz aus `ElAbgG.Abgabe.satz` bzw. `ElAbgG.Abgabe.bahnstromSatz`
    (kein zweites Satzwerk hier). `none`: Für den Monat gibt es keinen Satz im Modell (Vorgänge vor dem 1. Mai 2022).
    @key 10005027/p4/abs2, 10005027/p4/abs3/satz1 -/
def millicent (z : Zeitpunkt) (m : Monat) : Option Millicent := do
  let normal ← satz z .lieferung false
  let haushalt ← satz z .lieferung true
  let bahn ← bahnstromSatz z
  return abgabe m.normalKwh normal + abgabe m.skzgKwh haushalt + abgabe m.bahnKwh bahn

/-- Wie ein Abzug nach § 5 Abs 2 Satz 3 mit der Grenze des § 5 Abs 7 zusammenspielt (Lesart, siehe „Spannungen“). -/
inductive AbzugLesart where
  /-- Der Abzug mindert die Jahresabgabenschuld, bevor die 50-Euro-Grenze geprüft wird. -/
  | abzugVorGrenze
  /-- Die Grenze wird an der Schuld vor dem Abzug geprüft; erst dann wird abgezogen. -/
  | abzugNachGrenze
  deriving DecidableEq, Repr

/-- Das Ergebnis der Jahresabrechnung. Jeder Ausgang heißt, was er sagt; keiner steht für einen anderen. -/
inductive Ausgang where
  /-- Die Abgabe des Jahres in Cent und wie sie eingehoben wird. -/
  | abgabe (modus : Modus) (betragCent : Nat)
  /-- Eingabefehler: Es sind nicht zwölf Monate angegeben. -/
  | monateUnvollstaendig
  /-- Für mindestens einen Monat gibt es im Modell keinen Satz (Vorgänge vor dem 1. Mai 2022). -/
  | saetzeNichtModelliert
  /-- Ein Abzug ohne den Netzbetreiber: § 5 Abs 2 Satz 3 nennt nur den Netzbetreiber; für andere sagt der Satz nichts. -/
  | abzugNichtGeregelt
  /-- Der Abzug übersteigt die Jahresschuld: ob eine Gutschrift entsteht, ist nicht modelliert. -/
  | abzugUeberSchuld
  deriving DecidableEq, Repr

/-- Der Teil der Jahresschuld, der erhoben wird, nach der Lesart; `bruttoCent` ist die Jahresschuld vor dem Abzug, `abzugCent` der
    Abzug (höchstens `bruttoCent`).
    @key 10005027/p5/abs7 -/
def jahresabgabe (l : AbzugLesart) (bruttoCent abzugCent : Nat) : Nat :=
  match l with
  | .abzugVorGrenze => jahresabgabeErhoben (bruttoCent - abzugCent)
  | .abzugNachGrenze => if jahresabgabeErhoben bruttoCent = 0 then 0 else bruttoCent - abzugCent

/-- Die Jahresabrechnung für das Kalenderjahr `jahr` aus zwölf Monatsmengen: die Abgabe in Cent und ihr Modus. Der Betrag ist die
    einmal gerundete Jahressumme (§ 204 BAO), gekürzt um den Abzug des Netzbetreibers (§ 5 Abs 2 Satz 3: nur der zulässige, trotz
    zumutbarer Schritte nicht ersetzte Betrag aus der Haftung; `abzugCent` ist der tatsächlich abgezogene Betrag) und auf Null
    gestellt, wenn die Schuld nach der Lesart nicht mehr als 50 Euro ist (§ 5 Abs 7). Sind alle Monatsbeträge höchstens 50 Euro, wird
    nur einmal im Jahr entrichtet (§ 5 Abs 6), sind es einige, ist der Modus gemischt.

    Annahme — Die Lesart zum Abzug und der Abzug selbst sind Eingaben; Gutschriften sind nicht modelliert.
    @key 10005027/p5/abs2/satz3, 10005027/p5/abs6, 10005027/p5/abs7 -/
def abrechnung (l : AbzugLesart) (jahr : Nat) (ms : List Monat) (netzbetreiber : Bool) (abzugCent : Nat) : Ausgang :=
  if ms.length ≠ 12 then .monateUnvollstaendig else
  match ((List.range' 1 12).zip ms).mapM (fun p => millicent ⟨jahr, p.1⟩ p.2) with
  | none => .saetzeNichtModelliert
  | some mcs =>
    let brutto := inCentGerundet mcs.sum
    if abzugCent > 0 ∧ !netzbetreiber then .abzugNichtGeregelt
    else if abzugCent > brutto then .abzugUeberSchuld
    else
      let betrag := jahresabgabe l brutto abzugCent
      let klein := fun mc => nurJaehrlichZuEntrichten (inCentGerundet mc)
      let modus := if betrag = 0 then Modus.nichtErhoben
        else if mcs.all klein then .jaehrlich
        else if mcs.any klein then .gemischt else .monatlich
      .abgabe modus betrag

/-- Bei Abzug 0 entscheidet die Lesart nichts. -/
theorem ohneAbzugLesartGleich (l₁ l₂ : AbzugLesart) (b : Nat) : jahresabgabe l₁ b 0 = jahresabgabe l₂ b 0 := by
  cases l₁ <;> cases l₂ <;> simp only [jahresabgabe, jahresabgabeErhoben, Nat.sub_zero] <;> split <;> simp_all

/-- Der Abzug vor der Grenze belastet nie mehr als die Prüfung der Grenze vor dem Abzug (und ist kleiner, wo der Abzug die Schuld
    unter die Grenze drückt, `abzug_lesarten_unterscheiden_sich`). -/
theorem abzugVorGrenzeNieMehr (b a : Nat) :
    jahresabgabe .abzugVorGrenze b a ≤ jahresabgabe .abzugNachGrenze b a := by
  by_cases h2 : b ≤ 5000
  · have h0 : jahresabgabeErhoben b = 0 := by simp [jahresabgabeErhoben, h2]
    have h3 : jahresabgabeErhoben (b - a) = 0 := by simp [jahresabgabeErhoben]; omega
    simp [jahresabgabe, h0, h3]
  · have h0 : jahresabgabeErhoben b = b := by simp [jahresabgabeErhoben, h2]
    have hb : b ≠ 0 := by omega
    simp only [jahresabgabe, h0, hb, ite_false]
    unfold jahresabgabeErhoben
    split <;> omega

private def probe (m : Nat) : Monat := ⟨m,0,0⟩

/-- Grenzfall: 504 kWh im Jänner, sonst 509 kWh (Normalsatz 2026): Jahresschuld 50,04 Euro, jeder Monat höchstens 50 Euro, also
    einmal im Jahr zu entrichten. Mit Abzug von 4 Cent liegt die Schuld bei 50,00 Euro und wird nach der einen Lesart nicht erhoben,
    nach der anderen (Grenze vor dem Abzug geprüft) in Höhe von 50,00 Euro erhoben. -/
theorem abzug_lesarten_unterscheiden_sich :
    abrechnung .abzugVorGrenze 2026 (probe 504 :: List.replicate 11 (probe 509)) true 4 = .abgabe .nichtErhoben 0 ∧
    abrechnung .abzugNachGrenze 2026 (probe 504 :: List.replicate 11 (probe 509)) true 4 = .abgabe .jaehrlich 5000 := by
  decide +kernel

/-- Der Abzug braucht den Netzbetreiber als Abgabenschuldner nicht zu erfüllen, nur weil der Satz ihn nicht nennt: Das Modul sagt
    dann ‚nicht geregelt‘. -/
example : abrechnung .abzugVorGrenze 2026 (List.replicate 12 (probe 508)) false 4 = .abzugNichtGeregelt := by decide +kernel

/-- Grenzfälle der Ausgänge: Ein Monat fehlt; ein Jahr ohne Satz; der Abzug übersteigt die Schuld. -/
example :
    abrechnung .abzugVorGrenze 2026 (List.replicate 11 (probe 508)) false 0 = .monateUnvollstaendig ∧
    abrechnung .abzugVorGrenze 2021 (List.replicate 12 (probe 508)) false 0 = .saetzeNichtModelliert ∧
    abrechnung .abzugVorGrenze 2026 (List.replicate 12 (probe 508)) true 5000 = .abzugUeberSchuld := by decide +kernel

/-- Jede Menge rechnet mit ihrem Satz: 2026 gibt 1 000 kWh zum Normalsatz 820 000, 1 000 kWh an Haushalte (SKZG) 100 000 und 1 000 kWh
    Bahnstrom 180 000 Millicent; 2025 sind es 1 500 für Normal- und Haushaltsmenge und 180 für Bahnstrom; vor Mai 2022 gibt es keinen
    Satz. -/
example : millicent ⟨2026, 6⟩ ⟨1000, 1000, 1000⟩ = some (820000 + 100000 + 180000) ∧
    millicent ⟨2025, 6⟩ ⟨1, 1, 1⟩ = some (1500 + 1500 + 180) ∧
    millicent ⟨2021, 6⟩ ⟨1, 1, 1⟩ = none := by decide +kernel

/-- Grenzfälle des Abzugs: Ein Abzug von einem Cent ohne Netzbetreiber ist nicht geregelt; ein Abzug in Höhe der Jahresschuld (98,40 Euro)
    lässt nichts mehr zu erheben, einer darüber (ein Cent mehr) ist nicht modelliert. Ist ein Monat über 50 Euro (57,40 Euro) und
    sind die anderen darunter, wird gemischt eingehoben; sind alle darüber, monatlich. -/
example :
    abrechnung .abzugVorGrenze 2026 (List.replicate 12 (probe 1000)) false 1 = .abzugNichtGeregelt ∧
    abrechnung .abzugVorGrenze 2026 (List.replicate 12 (probe 1000)) true 9840 = .abgabe .nichtErhoben 0 ∧
    abrechnung .abzugVorGrenze 2026 (List.replicate 12 (probe 1000)) true 9841 = .abzugUeberSchuld ∧
    abrechnung .abzugVorGrenze 2026 (probe 7000 :: List.replicate 11 (probe 100)) false 0 = .abgabe .gemischt 6642 ∧
    abrechnung .abzugVorGrenze 2026 (List.replicate 12 (probe 7000)) false 0 = .abgabe .monatlich 68880 := by decide +kernel

/-- Der Satz folgt dem Jahr: 2025 gilt ohne Absenkung der Satz von 1 500 Millicent. Dieselbe Menge gibt 7,62 Euro je Monat (508 kWh
    mal 1,5 Cent) und 91,44 Euro im Jahr; jeder Monat ist höchstens 50 Euro, also wird einmal im Jahr entrichtet. -/
example :
    abrechnung .abzugVorGrenze 2025 (List.replicate 12 (probe 508)) false 0 = .abgabe .jaehrlich 9144 := by decide +kernel

/-- Jahresabrechnung 2026: zwölf Monate zu 508 kWh liegen mit einmal gerundeter Summe unter der Grenze, nicht erhoben. -/
example : abrechnung .abzugVorGrenze 2026 (List.replicate 12 (probe 508)) false 0 = .abgabe .nichtErhoben 0 ∧
    abrechnung .abzugVorGrenze 2026 (probe 504 :: List.replicate 11 (probe 509)) false 0 = .abgabe .jaehrlich 5004 := by decide +kernel

/-! ## Bahnstrom -/

/-- Satz und Vergütungsbetrag gehen im Modell auf: In jedem Monat ab Mai 2022 ist der Normalsatz (§ 4 Abs 2, § 7 Abs 11 und 16) gleich
    dem Bahnstromsatz (§ 4 Abs 3 Satz 1) plus dem Vergütungsbetrag (§ 4 Abs 3 Satz 2, § 7 Abs 12 und 17). Das ist ein Satz über
    die Sätze in `ElAbgG.Abgabe`; er bricht, wenn dort ein Wert falsch ist (die Berichtigung 18 auf 180 usw. folgt aus ihm: mit 18
    wäre die Summe 82 statt 820).
    @key 10005027/p4/abs3/satz2, 10005027/p4/abs3/s1/satz1, 10005027/p4/abs3/s1/satz2 -/
theorem bahnSatzPlusVerguetung (z : Zeitpunkt) (n b v : Nat) (hn : satz z .lieferung false = some n)
    (hb : bahnstromSatz z = some b) (hv : bahnstromVerguetung z = some v) : n = b + v := by
  unfold satz bahnstromSatz bahnstromVerguetung Zeitpunkt.nichtVor Zeitpunkt.index at *
  by_cases h1 : 2027 * 12 + 1 ≤ z.jahr * 12 + z.monat <;>
  by_cases h2 : 2026 * 12 + 1 ≤ z.jahr * 12 + z.monat <;>
  by_cases h3 : 2025 * 12 + 1 ≤ z.jahr * 12 + z.monat <;>
  by_cases h4 : 2022 * 12 + 5 ≤ z.jahr * 12 + z.monat <;>
  simp [h1, h2, h3, h4] at hn hb hv <;> omega

/-- Der Vergütungsbetrag in Cent (einmal nach § 204 BAO gerundet) für `kwh` Bahnstrom, der nicht selbst erzeugt und nachweislich
    zum Satz nach Abs 2 versteuert wurde. `none`: kein Satz im Modell (vor Mai 2022). Null heißt: kein Anspruch in diesem Monat
    (§ 7 Abs 12 Satz 1). -/
def bahnVerguetungCent (z : Zeitpunkt) (kwh : Nat) : Option Nat :=
  (bahnstromVerguetung z).map (fun v => inCentGerundet (abgabe kwh v))

/-- Das Ende der Antragsfrist auf Vergütung für Bahnstrom und warum es keines gibt. -/
inductive Antrag where
  /-- Der Antrag ist bis zum Ablauf dieses Tages zu stellen (§ 5 Abs 8). -/
  | endeAm (d : Datum)
  /-- Der Monat ist keiner (nicht 1 bis 12). -/
  | ungueltigerMonat
  /-- Der Antrag ist nur für volle Kalendermonate zulässig (§ 5 Abs 8): Der Monat war nicht voll. -/
  | monatNichtVoll
  /-- Für den Monat besteht kein Vergütungsanspruch (§ 7 Abs 12 Satz 1: Mai 2022 bis Ende 2024). -/
  | keinVerguetungsanspruch
  /-- Kein Satz im Modell: Vorgänge vor dem 1. Mai 2022. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Das rechnerische Ende der Antragsfrist für Bahnstrom, den das Eisenbahnunternehmen im Monat `monat` des Jahres `jahr`
    verwendet hat (nicht selbst erzeugter, nachweislich zum Satz nach Abs 2 versteuerter Bahnstrom): der 31. Dezember des Folgejahres
    („bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs“), wenn der Monat voll ist und es einen Vergütungsanspruch gibt.
    „nur für volle Kalendermonate zulässig“ ist eine notwendige Bedingung: Ein nicht voller Monat ist unzulässig, ein voller
    noch nicht zulässig im Sinn des Anspruchs.
    @key 10005027/p5/abs8, 10005027/p4/abs3/satz3 -/
def bahnAntragsende (jahr monat : Nat) (voll : Bool) : Antrag :=
  if monat = 0 ∨ monat > 12 then .ungueltigerMonat
  else if !voll then .monatNichtVoll
  else match bahnstromVerguetung ⟨jahr, monat⟩ with
    | none => .nichtModelliert
    | some 0 => .keinVerguetungsanspruch
    | some _ => .endeAm ⟨jahr + 1, 12, 31⟩

/-- Ein Antragsende gibt es nur bei positivem Vergütungsbetrag. -/
theorem bahnTerminBrauchtVerguetung (j m : Nat) (d : Datum)
    (h : bahnAntragsende j m true = .endeAm d) :
    ∃ v, bahnstromVerguetung ⟨j, m⟩ = some v ∧ 0 < v := by
  unfold bahnAntragsende at h
  split at h
  · simp at h
  · cases hv : bahnstromVerguetung ⟨j, m⟩ with
    | none => simp [hv] at h
    | some v =>
      refine ⟨v, rfl, Nat.pos_of_ne_zero ?_⟩
      intro hz
      simp [hv, hz] at h

/-- Das Ende der Antragsfrist nach § 108 Abs 3 BAO: fällt der 31. Dezember auf einen Samstag, Sonntag, Feiertag, Karfreitag oder den
    24. Dezember, ist der nächste andere Tag der letzte (`BAO.Fristen.fristEnde`, Frist von null Tagen ab dem rechnerischen Ende).
    Der Kalender ist Eingabe. Annahme, dass § 108 BAO diese Antragsfrist verschiebt: siehe „Annahmen“; `Energieabgaben.Gemeinsam.antragRechtzeitigLesarten` lässt diese Frage offen.
    @key 10005027/p5/abs8, 10003940/p108/abs3 -/
def bahnAntragsendeEffektiv (k : Kalender) (jahr monat : Nat) (voll : Bool) : Antrag :=
  match bahnAntragsende jahr monat voll with
  | .endeAm d => .endeAm (Datum.ofTag (BAO.Fristen.fristEnde k (.tage 0) d))
  | a => a

/-- Beispiele: Für Juni 2026 sind es 6,40 Euro Vergütung je 100 kWh mal 100; Juni 2023 hat keinen Anspruch (Betrag 0, kein Antragsende);
    vor Mai 2022 nichts modelliert. -/
example : bahnVerguetungCent ⟨2026, 6⟩ 10000 = some 6400 ∧ bahnVerguetungCent ⟨2023, 6⟩ 10000 = some 0 ∧
    bahnVerguetungCent ⟨2022, 4⟩ 10000 = none := by decide

/-- Das Antragsende: Juni 2025 gibt den 31. Dezember 2026 (Donnerstag); Juni 2023 keine Frist; ein halber Monat ist unzulässig; ein
    Monat 13 ist keiner; vor Mai 2022 nichts modelliert. -/
example : bahnAntragsende 2025 1 true = .endeAm ⟨2026, 12, 31⟩ ∧ bahnAntragsende 2025 12 true = .endeAm ⟨2026, 12, 31⟩ ∧
    bahnAntragsende 2025 0 true = .ungueltigerMonat ∧
    bahnAntragsende 2025 6 true = .endeAm ⟨2026, 12, 31⟩ ∧
    bahnAntragsende 2023 6 true = .keinVerguetungsanspruch ∧
    bahnAntragsende 2025 6 false = .monatNichtVoll ∧
    bahnAntragsende 2025 13 true = .ungueltigerMonat ∧
    bahnAntragsende 2022 4 true = .nichtModelliert := by decide

/-- Ein Kalender mit dem Neujahrstag 2029 (der 31. Dezember 2028 ist ein Sonntag, der 1. Jänner 2029 ein Montag und Feiertag). -/
private def kalenderNeujahr2029 : Kalender := { freieTage := [AVG.Fristen.tagNr 2029 1 1] }

/-- Grenzfall zum Fristende: Verwendung im Juni 2027, rechnerisches Ende Sonntag 31. Dezember 2028, wegen des Neujahrstags erst
    Dienstag 2. Jänner 2029. -/
example : bahnAntragsende 2027 6 true = .endeAm ⟨2028, 12, 31⟩ ∧
    bahnAntragsendeEffektiv kalenderNeujahr2029 2027 6 true = .endeAm ⟨2029, 1, 2⟩ ∧
    bahnAntragsendeEffektiv kalenderNeujahr2029 2025 6 true = .endeAm ⟨2026, 12, 31⟩ := by decide +kernel

end AustrianLawLean.Stromabrechnung
