import AustrianLawLean.MinStG.Steuersaetze
import AustrianLawLean.NEHG.Preis
import AustrianLawLean.UStG.Steuersatz

/-!
# Kraftstoff: Mineralölsteuer, CO2-Kosten und Umsatzsteuer je Liter (§ 3 MinStG 2022, § 10 NEHG 2022, § 4 Abs 1 UStG 1994)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 und vom 2. Jänner 2027 (die Änderung zum 1. Jänner 2027 ist das Auslaufen
des § 64 MinStG, siehe `MinStG.Steuersaetze`). Umsatzsteuergesetz 1994 (UStG 1994) § 4 (`NOR40173881`); die Quellen der Sätze und
der Preise (Anlage 1: `NOR40262200`) stehen in `MinStG.Steuersaetze` (§ 3, § 64 und die Treibstoffpreisabfederungsverordnungen) und `NEHG.Preis` (§§ 10, 19,
Anlage 1).

## Zitate

* **§ 4 Abs 1 UStG 1994:** „Der Umsatz wird im Falle des § 1 Abs. 1 Z 1 nach dem Entgelt bemessen. Entgelt ist alles, was der
  Empfänger einer Lieferung oder sonstigen Leistung aufzuwenden hat, um die Lieferung oder sonstige Leistung zu erhalten
  (Solleinnahme);“
* **§ 10 Abs 1 UStG 1994** (steht im Wortlaut in `UStG.Steuersatz`): Normalsatz 20 Prozent.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Preisaufbau an der Zapfsäule gibt es keine abgefragte Entscheidung: `ris.py judikatur "MinStG 1995 §3" --gericht Vwgh` (2 Treffer, zur
Kennzeichnung von Gasöl, siehe `MinStG.Steuersaetze`) und `"NEHG 2022 §10"` (0 Treffer in allen Gerichten). Der Satz, dass Mineralölsteuer
und CO2-Preis Teil des Entgelts sind, auf das die Umsatzsteuer erhoben wird, folgt aus dem Wortlaut des § 4 Abs 1 UStG
(„alles, was der Empfänger … aufzuwenden hat“), nicht aus einer Entscheidung des RIS, die ich dazu gelesen hätte.

## Befunde

* **Umsatzsteuer auf die Summe (`ust_auf_summe`):** Die Mineralölsteuer und die Kosten der Zertifikate, soweit der Verkäufer sie
  in den Preis rechnet, gehören zum Entgelt (§ 4 Abs 1 UStG): Die Umsatzsteuer von 20 % wird auf Produktpreis, Mineralölsteuer und
  CO2-Kosten gemeinsam erhoben, nicht nur auf den Produktpreis.
* **Der Bruttopreis einer Tankfüllung hat vier Bestandteile (`brutto_ist_summe`):** Produktpreis (mit Marge und Vertrieb), Mineralölsteuer
  (`MinStG.Steuersaetze`, Monat der Steuerentstehung), CO2-Kosten (`NEHG.Preis`) und Umsatzsteuer.
* **Dezember 2026 gegen Jänner 2027 (`jaenner_2027_teurer`):** Die Mineralölsteuer steigt von 467 auf 482 Euro je 1 000 l Benzin
  und von 382 auf 397 Euro je 1 000 l Diesel; der CO2-Preis bleibt bei 55 Euro je Tonne (§ 19 Satz 2). Die Abgaben je Liter steigen
  bei gleichem Produktpreis um 1,5 Cent netto und 1,8 Cent brutto.
* **Abgaben je Liter (`abgaben_je_liter`):** Im Dezember 2026 trägt ein Liter Diesel (mit Beimischung) 38,2 Cent Mineralölsteuer und
  13,75 Cent CO2-Kosten (zusammen 51,95 Cent netto, 62,34 Cent mit Umsatzsteuer); ein Liter Benzin (mit Beimischung) 46,7 Cent und
  12,485 Cent (zusammen 59,185 Cent netto).

**Annahme 1 (Weitergabe):** Das Modell setzt voraus, dass der Verkäufer die Mineralölsteuer und die Zertifikatskosten in voller
Höhe in den Preis einrechnet und sie von der Umsatzsteuer erfasst werden. Das Gesetz schreibt keine Überwälzung vor (`NEHG.Preis`,
Annahme 2).

**Annahme 2 (Rundung):** Die Mineralölsteuer wird auf die Menge in ganzen Cent abgerundet (`MinStG.Steuersaetze.steuerCent`), die
CO2-Kosten ebenso (`NEHG.Preis.kostenCent`), die Umsatzsteuer vom Nettobetrag in ganzen Cent abgerundet
(`UStG.Steuersatz.steuer`). Das Gesetz regelt die Rundung der Einzelposten an der Zapfsäule nicht. § 204 BAO (Beträge unter 0,5 Cent werden abgerundet, ab 0,5 Cent aufgerundet, Abs 1; für die Selbstberechnung sinngemäß, Abs 2) gilt für den festgesetzten oder
selbstberechneten Abgabenbetrag, bei der Mineralölsteuer also für die Summe der Steuerschuld des Steuerlagerinhabers, nicht je
Füllung; er ist nicht die Regel für den Preis an der Zapfsäule. Das Modell rundet je Füllung ab; kaufmännisch gerundet wäre die
Umsatzsteuer der Beispielfüllung 10,56 statt 10,55 Euro (10,556) und der Bruttopreis 63,34 statt 63,33 Euro.

**Annahme 3 (Beschaffenheit):** Der Gehalt an biogenen Stoffen in Liter je 1 000 l (`Beschaffenheit.biogenLiterJe1000`) wird für
beides verwendet: die Begünstigung nach § 3 MinStG (mindestens 46 bzw. 66 l) und die Wahl des Faktors in Anlage 1 NEHG (mehr als 46
bzw. 66 l). Die Anlage 1 sagt „Beimischung biogener Stoffe“ ohne Messvorschrift.

## Nicht modelliert

* Der Verkaufspreis im Einzelnen: Marge, Vertrieb, Steuern auf den Produktpreis; Rabatte und Treibstoffkarten.
* Nicht-Kraftstoffe (Heizöl, Flüssiggas, Erdgas, Kohle) und Energieträger der Anlage 1, die keine Kraftstoffe nach § 3 Abs 1 Z 1 und 4
  MinStG sind (`traeger` liefert `none`).
* Die Rechnung des Handelsteilnehmers (Abgabe der Zertifikate bis 31. Juli, § 11 NEHG), Entlastungen und Vergütungen
  (`NEHG.Entlastung`, `MinStG.Agrardiesel`) und der Vorsteuerabzug eines Unternehmers.
* Die Verbringung aus dem Ausland für private Zwecke (§ 43 MinStG, `MinStG.Steuerschuld`): Dann gilt nicht der österreichische Preis.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NEHG.Literpreis

open MinStG.Steuersaetze

/-- Eine Tankfüllung an der Zapfsäule: Ware, Beschaffenheit, Liter, Jahr und Monat der Steuerentstehung und der Produktpreis. -/
structure Tankfuellung where
  /-- Jahr der Steuerentstehung (Entnahme aus dem Steuerlager, § 21 Abs 6 Z 1 MinStG). -/
  jahr : Nat
  /-- Monat 1 bis 12. -/
  monat : Nat
  /-- Die Ware nach § 3 Abs 1 MinStG: Benzin (`benzinZ1`) oder Gasöl (`gasoel`). -/
  ware : Ware
  /-- Beschaffenheit: Bio-Gehalt in l je 1 000 l, Schwefel, gleichmäßige Verteilung. -/
  beschaffenheit : Beschaffenheit
  /-- Die Menge in Litern. -/
  liter : Nat
  /-- Der Preis der Füllung ohne Mineralölsteuer, CO2-Kosten und Umsatzsteuer in Cent (Produkt, Marge, Vertrieb). -/
  produktCent : Nat
  /-- Hat die Bundesregierung für den Monat die Verordnung nach § 5aa Preisgesetz erlassen (§ 64 MinStG)? Eingabe ohne
      Voreinstellung: Sie entscheidet, ob der abgesenkte Satz der Treibstoffpreisabfederungsverordnung des Monats gilt. -/
  preisgesetzVerordnung : Bool
  deriving DecidableEq, Repr

/-- Anlage 1 NEHG: der Energieträger zur Ware (nur Benzin und Gasöl; sonst `none`). -/
def traeger (w : Ware) (b : Beschaffenheit) : Option Preis.Energietraeger :=
  match w with
  | .benzinZ1 => some (Preis.benzinTraeger b.biogenLiterJe1000)
  | .benzinZ2 => some (Preis.benzinTraeger b.biogenLiterJe1000)
  | .gasoel => some (Preis.gasoelTraeger b.biogenLiterJe1000)
  | _ => none

/-- § 3 und § 64 MinStG: die Mineralölsteuer der Füllung in Cent. -/
def moestCent (f : Tankfuellung) : Nat :=
  steuerCent (satzAm f.jahr f.monat f.preisgesetzVerordnung f.ware .treibstoff f.beschaffenheit) f.liter

/-- § 10 NEHG, Anlage 1: die CO2-Kosten der Füllung in Cent (Annahme 1 und 2); 0, wenn für den Monat kein Handel besteht
    oder der Energieträger nicht von Anlage 1 erfasst ist. -/
def co2Cent (f : Tankfuellung) : Nat :=
  match traeger f.ware f.beschaffenheit with
  | none => 0
  | some t => (Preis.kostenCent f.jahr f.monat t f.liter).getD 0

/-- § 4 Abs 1 UStG: das Entgelt ohne Umsatzsteuer (Nettopreis): Produktpreis, Mineralölsteuer und CO2-Kosten. -/
def nettoCent (f : Tankfuellung) : Nat := f.produktCent + moestCent f + co2Cent f

/-- § 10 Abs 1 UStG: die Umsatzsteuer von 20 % auf den Nettopreis. -/
def ustCent (f : Tankfuellung) : Nat := UStG.Steuersatz.steuer .normal (nettoCent f)

/-- Der Bruttopreis, den der Kunde an der Zapfsäule zahlt. -/
def bruttoCent (f : Tankfuellung) : Nat := UStG.Steuersatz.brutto .normal (nettoCent f)

/-- Die Abgaben ohne Umsatzsteuer: Mineralölsteuer und CO2-Kosten. -/
def abgabenCent (f : Tankfuellung) : Nat := moestCent f + co2Cent f

/-- Die Füllung eines Kunden im Dezember 2026: 40 Liter Diesel mit Beimischung (70 l biogene Stoffe je 1 000 l, 10 mg/kg Schwefel,
    gleichmäßig verteilt), Produktpreis 32 Euro (fiktiv); die Verordnung nach § 5aa Preisgesetz ist erlassen
    (`preisgesetzVerordnung`, Eingabe). -/
def diesel40Dezember : Tankfuellung :=
  { jahr := 2026, monat := 12, ware := .gasoel, beschaffenheit := ausreichend, liter := 40, produktCent := 3200,
    preisgesetzVerordnung := true }

/-- Dieselbe Füllung im Jänner 2027 (Steuerschuld nach dem 31. Dezember 2026). -/
def diesel40Jaenner : Tankfuellung := { diesel40Dezember with jahr := 2027, monat := 1 }

/-- Die Füllung 40 Liter Benzin mit Beimischung (100 l biogene Stoffe je 1 000 l, E10), Produktpreis 30 Euro (fiktiv), Dezember
    2026; die Verordnung nach § 5aa Preisgesetz ist erlassen (`preisgesetzVerordnung`, Eingabe). -/
def benzin40Dezember : Tankfuellung :=
  { jahr := 2026, monat := 12, ware := .benzinZ1, beschaffenheit := ⟨100, 10, true⟩, liter := 40, produktCent := 3000,
    preisgesetzVerordnung := true }

/-! ## Sätze und Beispiele -/

/-- Befund: Der Bruttopreis ist die Summe aus Produktpreis, Mineralölsteuer, CO2-Kosten und Umsatzsteuer. -/
theorem brutto_ist_summe (f : Tankfuellung) :
    bruttoCent f = f.produktCent + moestCent f + co2Cent f + ustCent f := by
  simp [bruttoCent, ustCent, nettoCent, UStG.Steuersatz.brutto]

/-- Befund: Die Umsatzsteuer wird auf die Summe aus Produktpreis, Mineralölsteuer und CO2-Kosten erhoben (nicht nur auf den
    Produktpreis): Sie ist nie kleiner als die Umsatzsteuer auf den Produktpreis allein; dass sie bei positiven Abgaben größer ist, zeigt
    `diesel_dezember_2026_ust_groesser`. -/
theorem ust_auf_summe (f : Tankfuellung) :
    ustCent f = UStG.Steuersatz.steuer .normal (f.produktCent + abgabenCent f) ∧
    UStG.Steuersatz.steuer .normal f.produktCent ≤ ustCent f := by
  refine ⟨?_, ?_⟩
  · simp only [ustCent, nettoCent, abgabenCent, Nat.add_assoc]
  · exact UStG.Steuersatz.steuer_monoton _ (by unfold nettoCent; omega)

/-- Beispiel Dezember 2026, 40 Liter Diesel: Mineralölsteuer 15,28 Euro (40 l zu 382 Euro je 1 000 l: 1 528 Cent), CO2-Kosten 5,50
    Euro (550 Cent), Netto 32 + 15,28 + 5,50 = 52,78 Euro, Umsatzsteuer 10,55 Euro (1 055 Cent, abgerundet von 10,556), brutto 63,33
    Euro. -/
theorem diesel_dezember_2026 :
    moestCent diesel40Dezember = 1528 ∧ co2Cent diesel40Dezember = 550 ∧ nettoCent diesel40Dezember = 5278 ∧
    ustCent diesel40Dezember = 1055 ∧ bruttoCent diesel40Dezember = 6333 := by
  decide

/-- Beispiel: Auf den Produktpreis allein (32 Euro) wären 6,40 Euro Umsatzsteuer, auf die Summe sind es 10,55 Euro. -/
theorem diesel_dezember_2026_ust_groesser :
    UStG.Steuersatz.steuer .normal diesel40Dezember.produktCent = 640 ∧
    UStG.Steuersatz.steuer .normal diesel40Dezember.produktCent < ustCent diesel40Dezember := by
  decide

/-- Beispiel Jänner 2027, dieselbe Füllung: Mineralölsteuer 15,88 Euro (397 Euro je 1 000 l), CO2 gleich 5,50 Euro, Netto 53,38
    Euro, Umsatzsteuer 10,67 Euro (1 067 Cent), brutto 64,05 Euro. -/
theorem diesel_jaenner_2027 :
    moestCent diesel40Jaenner = 1588 ∧ co2Cent diesel40Jaenner = 550 ∧ nettoCent diesel40Jaenner = 5338 ∧
    ustCent diesel40Jaenner = 1067 ∧ bruttoCent diesel40Jaenner = 6405 := by
  decide

/-- Beispiel Benzin Dezember 2026, 40 Liter: Mineralölsteuer 18,68 Euro (467 Euro je 1 000 l), CO2-Kosten 4,99 Euro (499 Cent,
    abgerundet), Netto 30 + 18,68 + 4,99 = 53,67 Euro, Umsatzsteuer 10,73 Euro (1 073 Cent), brutto 64,40 Euro. -/
theorem benzin_dezember_2026 :
    moestCent benzin40Dezember = 1868 ∧ co2Cent benzin40Dezember = 499 ∧ nettoCent benzin40Dezember = 5367 ∧
    ustCent benzin40Dezember = 1073 ∧ bruttoCent benzin40Dezember = 6440 := by
  decide

/-- Befund: Dezember 2026 gegen Jänner 2027: Die Mineralölsteuer steigt, die CO2-Kosten bleiben, Netto und Brutto steigen bei gleichem
    Produktpreis (Diesel 40 Liter: um 0,60 Euro netto, 0,72 Euro brutto; Benzin ebenso um 0,60 Euro netto). -/
theorem jaenner_2027_teurer :
    moestCent diesel40Dezember < moestCent diesel40Jaenner ∧ co2Cent diesel40Dezember = co2Cent diesel40Jaenner ∧
    nettoCent diesel40Dezember < nettoCent diesel40Jaenner ∧ bruttoCent diesel40Dezember < bruttoCent diesel40Jaenner ∧
    moestCent { benzin40Dezember with jahr := 2027, monat := 1 } = moestCent benzin40Dezember + 60 := by
  decide

/-- Befund: Abgaben je Liter im Dezember 2026 (für 1 000 Liter, in Cent): Diesel 38 200 Cent Mineralölsteuer und 13 750 Cent CO2,
    Benzin 46 700 und 12 485 Cent. -/
theorem abgaben_je_liter :
    moestCent { diesel40Dezember with liter := 1000 } = 38200 ∧ co2Cent { diesel40Dezember with liter := 1000 } = 13750 ∧
    moestCent { benzin40Dezember with liter := 1000 } = 46700 ∧ co2Cent { benzin40Dezember with liter := 1000 } = 12485 := by
  decide

/-- Ohne Verordnung nach § 5aa Preisgesetz gilt auch im Dezember 2026 der Grundsatz (397 Euro je 1 000 l Diesel): 40 l kosten 15,88
    Euro Mineralölsteuer. Eine Ware außerhalb von Anlage 1 und kein Handel (vor Oktober 2022) geben 0 CO2-Kosten. -/
example :
    moestCent { diesel40Dezember with preisgesetzVerordnung := false } = 1588 ∧
    co2Cent { diesel40Dezember with ware := .heizoel } = 0 ∧
    co2Cent { diesel40Dezember with jahr := 2022, monat := 9 } = 0 := by decide

/-- Befund: Entsteht die Steuerschuld in einem Monat 2026 oder in einem Monat 2027, rechnen sich für dieselbe Menge dieselben CO2-Kosten
    (gleicher Ausgabewert von 55 Euro je Tonne, § 19 Satz 2). -/
theorem co2_2026_gleich_2027 (n : Nat) (f : Tankfuellung) (hf : f.jahr = 2026) :
    co2Cent f = co2Cent { f with jahr := 2027, monat := n } := by
  simp only [co2Cent]
  cases traeger f.ware f.beschaffenheit with
  | none => rfl
  | some t =>
    have a : Preis.ausgabewert 2026 f.monat = some 5500 := by
      simp [Preis.ausgabewert, Preis.phaseAm]
    have b : Preis.ausgabewert 2027 n = some 5500 := by
      simp [Preis.ausgabewert, Preis.phaseAm]
    simp [Preis.kostenCent, hf, a, b]

end AustrianLawLean.NEHG.Literpreis
