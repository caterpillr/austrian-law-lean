import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Energiearmut: objektive Indikatoren (§ 5 Abs 1 Z 1 Energiearmuts-Definitions-Gesetz)

Fassung: RIS, Gesetzesnummer 20013067, geltende Fassung am 30. Dezember 2026 (in Kraft seit 24. 12. 2025,
`NOR40274127`).

Zitate:
* **§ 5 Abs 1 Z 1 lit a EnergiearmutsG:** „Haushalte mit Einkommen unter der Armutsgefährdungsschwelle und gleichzeitig
  überdurchschnittlich hohen Energiekosten (definiert als 140% der medianen äquivalisierten Energiekosten)“.
* **§ 5 Abs 1 Z 1 lit b EnergiearmutsG:** „Haushalte mit Einkommen unter der Armutsgefährdungsschwelle und gleichzeitig
  besonders niedrigen Energiekosten (definiert als Energiekostenanteil von höchstens 7% am Haushaltseinkommen oder
  definiert als höchstens 70% der medianen äquivalisierten Energiekosten)“.
* **§ 5 Abs 1 Z 1 lit c EnergiearmutsG:** „Haushalte mit einem Energiekostenanteil über 10% und 15% des
  Haushaltseinkommens“.
* **§ 5 Abs 1 EnergiearmutsG:** „Für die Messung von Energiearmut sind insbesondere folgende Indikatoren heranzuziehen“.
* **§ 5 Abs 2 EnergiearmutsG:** „Aus den Indikatoren gemäß Abs. 1 Z 1 lit. a, Z 2 lit. a und b, sowie Z 3 lit. a ist
  ein Gesamtindikator zu berechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 5 gilt in dieser Fassung seit 24. 12. 2025 (§ 14 Abs 3: Tag nach der Kundmachung). Die Funktion `objektivAm`
antwortet für einen Stichtag davor mit `none`: Die Fassung vor diesem Tag ist nicht gelesen.

## Rechtsprechung

Keine. Suche nach dem Gesetzestitel im RIS (Vwgh, Lvwg, Vfgh) ohne Rechtssatz (Stand 29. 12. 2026). Der Wortlaut ist die einzige Grundlage.

## Befunde

* **Lit a und b verlangen Einkommen unter der Schwelle:** Liegt das Einkommen auf oder über der
  Armutsgefährdungsschwelle, erfüllen lit a und lit b nie (`litA_nein_ab_schwelle`, `litB_nein_ab_schwelle`); nur lit c bleibt
  (`objektiv_ab_schwelle`).
* **Die Grenze von 140 % ist offen, wo das Gesetz nicht sagt, ob sie hineingehört (`grenze_140_offen`):** Der Text
  nennt 140 % nur als Definition von ‚überdurchschnittlich hohen Energiekosten‘, ohne ‚über‘ oder ‚mindestens‘. Genau
  140 % ist deshalb `offen`; darüber `ja`, darunter `nein`.
* **Lit c hat ein Zwischenband (`anteil_band_offen`):** Der Text sagt „über 10% und 15%“. Lesart A (‚über 10 %‘ genügt)
  und Lesart B (über 15 % nötig) gehen zwischen 10 % und 15 % auseinander. Dieses Band ist deshalb `offen`, nicht
  `nein` und nicht `ja`. Über 15 % ist `ja`, bis 10 % einschließlich `nein` (beide Lesarten sind sich dort einig).
* **Null Einkommen (`einkommen_null_offen`):** Ein Energiekostenanteil am Einkommen von null ist nicht berechenbar;
  lit c ist dann `offen`.

**Annahmen:** (1) Einkommen und Energiekosten stehen in Cent für denselben Zeitraum (z. B. ein Jahr); der Anteil ist
dann zeitunabhängig. (2) ‚Energiekosten‘ sind die Ausgaben für Haushaltsenergie nach § 4; für den Vergleich mit dem Median gehen sie äquivalisiert
ein (Eingabe `energieAequiv`), für den Anteil am Einkommen roh (Eingabe `energie`). (3) Die Armutsgefährdungsschwelle
und der Median der äquivalisierten Energiekosten sind Eingaben: Sie kommen aus den Statistiken von Statistik Austria
(§ 6) und ändern sich; das Modell setzt keinen Wert.

## Nicht modelliert

* Die Eingaben (Einkommen, Energiekosten roh und äquivalisiert, Schwelle, Median) werden nicht aus Rohdaten abgeleitet.
* § 5 Abs 1 Z 2 (subjektive Indikatoren: nicht angemessen warmhalten, Zahlungsrückstände) und Z 3 (ergänzende
  Indikatoren): Wertungen über die Lage des Haushalts, Eingaben.
* § 5 Abs 2 (Gesamtindikator): Das Gesetz sagt nicht, wie die Indikatoren zu einem Gesamtindikator verbunden werden
  (keine Formel im Wortlaut). Nicht berechnet.
* § 5 Abs 3 (Anpassung der Indikatoren durch Verordnung): Eine spätere Verordnung kann die Grenzen ändern; diese
  Funktionen gelten für den Wortlaut von 2026.
* § 4 (Definition der Energiearmut): ein Ziel, keine Rechtsfolge, daher nicht als Funktion geführt.

@nicht-modelliert 20013067/p5/abs1/satz1: Einleitung der Indikatorenliste.
@nicht-modelliert 20013067/p5/abs1/z1/satz1: Überschrift ‚Objektive Indikatoren‘, ohne Regel.
@nicht-modelliert 20013067/p5/abs1/z2: Subjektive Indikatoren: Befragungsmerkmale ohne Schwelle.
@nicht-modelliert 20013067/p5/abs1/z3: Ergänzende Indikatoren ohne Schwelle.
@nicht-modelliert 20013067/p5/abs2: Gesamtindikator ohne Formel.
@nicht-modelliert 20013067/p5/abs3: Überprüfung der Indikatoren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 1 Z 1 EnergiearmutsG | `objektiv_ab_schwelle`, `grenze_140_offen`, `anteil_band_offen`

namespace AustrianLawLean.EnergiearmutsG.Indikatoren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eingaben eines Haushalts für § 5 Abs 1 Z 1 in Cent (gleicher Zeitraum). -/
structure Haushaltsdaten where
  /-- Haushaltseinkommen. -/
  einkommen : Nat
  /-- Energiekosten des Haushalts (Haushaltsenergie nach § 4), roh: für den Anteil am Einkommen (lit b erster Teil, lit c). -/
  energie : Nat
  /-- Energiekosten, äquivalisiert (Umrechnung der Haushaltsgröße ist Eingabe): für den Vergleich mit dem Median
      (lit a, lit b zweiter Teil). -/
  energieAequiv : Nat
  /-- Armutsgefährdungsschwelle (Eingabe, Statistik Austria). -/
  schwelle : Nat
  /-- Median der äquivalisierten Energiekosten (Eingabe, Statistik Austria). -/
  medianEnergie : Nat
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 1 lit a, Teil ‚überdurchschnittlich hohen Energiekosten‘: über 140 % des Medians ist `ja`,
    genau 140 % ist `offen` (ob ‚über‘ oder ‚mindestens‘ gemeint ist, sagt der Text nicht), darunter `nein`. -/
def energieHoch (d : Haushaltsdaten) : Wertung :=
  if 140 * d.medianEnergie < 100 * d.energieAequiv then .ja
  else if 100 * d.energieAequiv < 140 * d.medianEnergie then .nein
  else .offen

/-- § 5 Abs 1 Z 1 lit a: Einkommen unter der Schwelle und überdurchschnittlich hohe Energiekosten.
    @key 20013067/p5/abs1/z1/lita -/
def litA (d : Haushaltsdaten) : Wertung :=
  if d.einkommen < d.schwelle then energieHoch d else .nein

/-- § 5 Abs 1 Z 1 lit b, Teil ‚besonders niedrigen Energiekosten‘: Anteil höchstens 7 % oder höchstens 70 % des Medians. -/
def energieNiedrig (d : Haushaltsdaten) : Bool :=
  100 * d.energie ≤ 7 * d.einkommen || 100 * d.energieAequiv ≤ 70 * d.medianEnergie

/-- § 5 Abs 1 Z 1 lit b: Einkommen unter der Schwelle und besonders niedrige Energiekosten.
    @key 20013067/p5/abs1/z1/litb -/
def litB (d : Haushaltsdaten) : Wertung :=
  if d.einkommen < d.schwelle then Wertung.ofBool (energieNiedrig d) else .nein

/-- § 5 Abs 1 Z 1 lit c: Energiekostenanteil über 15 % ist `ja`, bis 10 % `nein`, dazwischen `offen`
    (Lesart A ‚über 10 %‘, Lesart B ‚über 15 %‘). Ohne Einkommen ist der Anteil nicht berechenbar: `offen`.
    @key 20013067/p5/abs1/z1/litc -/
def anteilC (d : Haushaltsdaten) : Wertung :=
  if d.einkommen = 0 then .offen
  else if 15 * d.einkommen < 100 * d.energie then .ja
  else if 100 * d.energie ≤ 10 * d.einkommen then .nein
  else .offen

/-- Die objektiven Indikatoren des § 5 Abs 1 Z 1 (lit a oder lit b oder lit c). -/
def objektiv (d : Haushaltsdaten) : Wertung :=
  Wertung.oder (Wertung.oder (litA d) (litB d)) (anteilC d)

/-- Geltungsbeginn der Fassung von § 5 (Tag nach der Kundmachung, 24. 12. 2025). -/
def geltungsbeginn : Datum := ⟨2025, 12, 24⟩

/-- Die objektiven Indikatoren am Stichtag `s`: vor dem Geltungsbeginn `none`, sonst das Ergebnis. -/
def objektivAm (s : Datum) (d : Haushaltsdaten) : Option Wertung :=
  if s.lt geltungsbeginn then none else some (objektiv d)

theorem litA_nein_ab_schwelle (d : Haushaltsdaten) (h : d.schwelle ≤ d.einkommen) :
    litA d = .nein := by
  simp [litA, Nat.not_lt.mpr h]

theorem litB_nein_ab_schwelle (d : Haushaltsdaten) (h : d.schwelle ≤ d.einkommen) :
    litB d = .nein := by
  simp [litB, Nat.not_lt.mpr h]

/-- Liegt das Einkommen auf oder über der Armutsgefährdungsschwelle, bleibt nur lit c (die Bedingung ‚unter der
    Schwelle‘ von lit a und lit b ist dann nicht erfüllt). -/
theorem objektiv_ab_schwelle (d : Haushaltsdaten) (h : d.schwelle ≤ d.einkommen) :
    objektiv d = anteilC d := by
  unfold objektiv
  rw [litA_nein_ab_schwelle d h, litB_nein_ab_schwelle d h]
  generalize anteilC d = x
  cases x <;> rfl

/-- Das Zwischenband 10 % bis 15 % (ohne 10 %, mit 15 %) ist `offen` (Lesart A und Lesart B gehen dort auseinander). -/
theorem anteil_band_offen (d : Haushaltsdaten) (h0 : d.einkommen ≠ 0)
    (h1 : 10 * d.einkommen < 100 * d.energie) (h2 : 100 * d.energie ≤ 15 * d.einkommen) :
    anteilC d = .offen := by
  have h3 : ¬ (15 * d.einkommen < 100 * d.energie) := by omega
  have h4 : ¬ (100 * d.energie ≤ 10 * d.einkommen) := by omega
  simp [anteilC, h0, h3, h4]

/-- Ohne Einkommen ist der Energiekostenanteil nicht berechenbar. -/
theorem einkommen_null_offen (energie schwelle med : Nat) :
    anteilC ⟨0, energie, energie, schwelle, med⟩ = .offen := by
  simp [anteilC]

/-- Grenze 140 % (Median 1 000 Euro): 1 400 Euro sind `offen`, 1 400,01 Euro `ja`, 1 399,99 Euro `nein`. -/
theorem grenze_140_offen :
    energieHoch ⟨0, 140000, 140000, 0, 100000⟩ = .offen ∧
    energieHoch ⟨0, 140001, 140001, 0, 100000⟩ = .ja ∧
    energieHoch ⟨0, 139999, 139999, 0, 100000⟩ = .nein := by
  decide

/-- Lit c an den Grenzen (Einkommen 100 Euro, Energie 10 Euro = 10 %, 15 Euro = 15 %, 15,01 Euro). -/
theorem anteil_c_beispiele_energiearmut :
    anteilC ⟨10000, 1000, 1000, 0, 0⟩ = .nein ∧
    anteilC ⟨10000, 1500, 1500, 0, 0⟩ = .offen ∧
    anteilC ⟨10000, 1501, 1501, 0, 0⟩ = .ja := by
  decide

/-- Lit b bei genau 7 % des Einkommens: `ja`; ein Cent mehr: `nein` (Median 1 000 Euro, Schwelle 2 000 Euro). -/
theorem grenze_lit_b :
    litB ⟨10000, 700, 700, 20000, 1000⟩ = .ja ∧ litB ⟨10000, 701, 701, 20000, 1000⟩ = .nein := by
  decide

/-- Beispiel: Einkommen 1 000 Euro unter einer Schwelle von 2 000 Euro, Energie 1 501 Euro bei einem Median von
    1 000 Euro: lit a `ja`, lit c ebenso, also objektiv `ja`. -/
theorem beispiel_objektiv_ja :
    objektiv ⟨100000, 150100, 150100, 200000, 100000⟩ = .ja := by
  decide

end AustrianLawLean.EnergiearmutsG.Indikatoren
