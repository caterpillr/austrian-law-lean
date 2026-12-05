/-!
# NoVA-Tarif: CO2-Abzugsbetrag, Malus und Jahreswerte (§ 6 NoVAG)

Fassung: RIS, geltende Fassung vom 5. Dezember 2026, CC BY 4.0. NoVAG § 6 (`NOR40279854`, gilt
unverändert auch am 1. Jänner 2027 und 1. Jänner 2028), § 2 (`NOR40273765`).

Zitate:
* **§ 2 Abs 1 Z 1 und 3 NoVAG** (die zwei Klassen des Tarifs): „Als Kraftfahrzeuge gelten: 1. Krafträder
  und Kraftfahrzeuge mit zwei oder drei Rädern (Klassen L3e, L4e und L5e), jeweils mit einem Hubraum
  von mehr als 125 Kubikzentimetern; […] 3. Personen- und Kombinationskraftwagen der Klasse M1 sowie
  andere Kraftfahrzeuge, die ihrer Beschaffenheit nach hauptsächlich zur Personenbeförderung bestimmt
  sind, unabhängig von ihrer kraftfahrrechtlichen Einordnung.“
* **§ 6 Abs 1 NoVAG** (Krafträder, § 2 Abs 1 Z 1 und 2): „Für Kraftfahrzeuge gemäß § 2 Abs. 1 Z 1 und
  Z 2 bestimmt sich der Steuersatz in Prozent nach der folgenden Formel: (CO2-Emissionswert in g/km
  minus 55 (CO2-Abzugsbetrag) g/km) dividiert durch vier. Die errechneten Steuersätze sind auf volle
  Prozentsätze auf- bzw. abzurunden. Der Höchststeuersatz beträgt 30%. Hat ein Fahrzeug einen
  höheren CO2-Ausstoß als 150 g/km, erhöht sich die Steuer für den die Grenze von 150 g/km
  übersteigenden CO2-Ausstoß um 20 Euro je g/km.“
* **§ 6 Abs 2 NoVAG** (Pkw, § 2 Abs 1 Z 3): „Für Kraftfahrzeuge gemäß § 2 Abs. 1 Z 3 bestimmt sich der
  Steuersatz in Prozent nach der folgenden Formel: (CO2-Emissionswert in g/km minus 112
  (CO2-Abzugsbetrag) g/km) dividiert durch fünf. Die errechneten Steuersätze sind auf volle
  Prozentsätze auf- bzw. abzurunden. Der Höchststeuersatz beträgt 50%. Hat ein Fahrzeug einen
  höheren CO2-Ausstoß als 200 g/km (Malusgrenzwert), erhöht sich die Steuer für den, den
  Malusgrenzwert übersteigenden CO2-Ausstoß um 50 Euro (Malusbetrag) je g/km. Die so errechnete
  Steuer ist um einen Abzugsposten in Höhe von 350 Euro (Abzugsbetrag) zu vermindern. Die Berechnung
  kann zu keiner Steuergutschrift führen.“
* **§ 6 Abs 4 Satz 1 NoVAG:** „Der maßgebliche CO2-Emissionswert ist der kombinierte WLTP-Wert der
  CO2-Emissionen in g/km, bei extern aufladbaren Elektro-Hybridfahrzeugen jedoch der gewichtet
  kombinierte WLTP-Wert der CO2-Emissionen in g/km.“
* **§ 6 Abs 6 Z 1 und 2 Satz 1 NoVAG:** „Liegt für ein Kraftfahrzeug kein CO2-Emissionswert vor, gilt
  Folgendes: 1. Für Kraftfahrzeuge gemäß § 2 Abs. 1 Z 1 und 2 bestimmt sich der Steuersatz in Prozent
  aus dem um 100 Kubikzentimeter verminderten Hubraum in Kubikzentimeter multipliziert mit 0,02. Die
  errechneten Steuersätze sind auf volle Prozentsätze auf- bzw. abzurunden. Der Höchststeuersatz
  beträgt 30%. 2. Für Kraftfahrzeuge gemäß § 2 Abs. 1 Z 3 bestimmt sich der CO2-Emissionswert mit dem
  Zweifachen der Nennleistung des Verbrennungsmotors in Kilowatt.“
* **§ 6 Abs 7 NoVAG:** „Beginnend mit 1. Jänner 2024 wird der CO2-Abzugsbetrag nach Abs. 1 alle zwei
  Jahre jeweils um den Wert 2 abgesenkt. Beginnend mit 1. Jänner 2022 und letztmalig mit 1. Jänner
  2024 werden in Abs. 2 jährlich jeweils: – der CO2-Abzugsbetrag um den Wert 5 und – der
  Malusgrenzwert um den Wert 15 abgesenkt sowie – der Malusbetrag um den Wert 10 und – der
  Höchststeuersatz um 10 Prozentpunkte erhöht. Die jährliche Absenkung des CO2-Abzugsbetrages gemäß
  Abs. 2 wird ab 1. Jänner 2025 mit dem Wert 3 fortgesetzt. […] Auf Fahrzeuge, für die ein
  unwiderruflicher schriftlicher Kaufvertrag vor dem 1. Dezember eines Jahres abgeschlossen wurde und
  deren Lieferung gemäß § 1 Z 1 oder deren innergemeinschaftlicher Erwerb gemäß § 1 Z 2 vor dem
  1. April des Folgejahres erfolgt, können die bis zum 31. Dezember eines Jahres geltenden Werte
  weiter angewendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NoVAG 1991 §6" --gericht Vwgh` (14 Treffer, zehn gesichtet). Die
Rechtssätze betreffen nur die Vergütung nach § 6 Abs 9 (früher Abs 7), siehe `NoVAG/Abgabe.lean`. Zum
Tarif nach Abs 1, 2 und 7 steht in diesen zehn Treffern nichts. Das Modell setzt den Wortlaut um.

## Befunde

* **Jahreswerte aus Abs 2 und Abs 7:** Der Wortlaut von Abs 2 nennt Ausgangswerte (112, 200, 50 Euro,
  50 %), Abs 7 beschreibt die Schritte. Eine Jahrestabelle steht nicht im Gesetz. Das Modell
  *wendet die Schritte an* (Anwendung, keine Fortschreibung über das Gesetz hinaus): 2022 bis 2024
  dreimal (−5 beim Abzugsbetrag, −15 bei der Malusgrenze, +10 beim Malusbetrag, +10 Prozentpunkte
  beim Höchststeuersatz), ab 2025 weiter −3 beim Abzugsbetrag. Ergebnis für Pkw: 2025: 94, 2026: 91,
  2027: 88 g/km, Malusgrenze 155 g/km, Malusbetrag 80 Euro, Höchststeuersatz 80 % (`pkw_jahreswerte`).
  Krafträder: Abzugsbetrag 53, 53, 51, 51 für 2024 bis 2027 (`kraftrad_jahreswerte`). **Annahme:**
  Der in Abs 2 genannte Ausgangswert gilt vor dem ersten Schritt am 1. Jänner 2022. Die Werte sind
  gegen eine amtliche Jahrestabelle (BMF) zu prüfen, die im RIS nicht steht.
* **Steuer sinkt nie mit dem CO2-Ausstoß (`steuerPkw_monoton_co2`)** und, für denselben Wagen, **nie
  von Jahr zu Jahr** ab 2025 (`steuerPkw_monoton_jahr`; beides nur schwach monoton, nicht streng):
  Der Abzugsbetrag sinkt, alle übrigen Werte bleiben gleich.
* **Altwerte nie teurer (`altwerte_nie_teurer`):** Wer vor dem 1. Dezember den Kaufvertrag
  unwiderruflich schriftlich abgeschlossen hat und vor dem 1. April des Folgejahres geliefert bekommt,
  darf die Werte des Vorjahres anwenden. Die Steuer nach Vorjahreswerten ist nie höher.
* **Der Abzugsposten wirkt nur bei Pkw:** Bei Krafträdern gibt es ihn nicht; bei Pkw führt er zur
  Steuer null, wenn Satz und Malus zusammen höchstens 350 Euro ergeben (`kleiner_pkw_steuerfrei`).

## Nicht modelliert

* Entstehung der Steuerschuld (§ 7) und Fälligkeit; welches Jahr maßgeblich ist, ist Eingabe.
* Wohnmobile der Aufbauart „SA“ (§ 6 Abs 6 Z 4), NEFZ-Faktor 1,27 (§ 6 Abs 6 Z 2 Satz 2),
  Gebrauchtfahrzeuge aus dem Unionsgebiet (§ 6 Abs 8), Nachweis des CO2-Werts durch den Antragsteller
  (§ 6 Abs 6 Z 3: im Modell ist der Wert einfach Eingabe), Kraftfahrzeuge nach § 2 Abs 1 Z 4.
* Rundung auf Cent: Das Gesetz rundet nur den Steuersatz auf volle Prozent (kaufmännisch gelesen);
  der Betrag wird im Modell auf ganze Cent abgerundet. Bei negativem Zähler (CO2 unter dem
  Abzugsbetrag) bleibt der Satz null; bei Krafträdern sagt der Wortlaut nichts zur „Steuergutschrift“,
  das Modell setzt null.
* Die Fassungen vor 2022 (bis 30. Juni 2021: Abzugsbetrag 115, Malusgrenze 275, Höchstsatz 32 %).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NoVAG.Tarif

/-- Fahrzeugklasse im Sinne von § 2 Abs 1 NoVAG, soweit der Tarif sie unterscheidet. -/
inductive Klasse where
  /-- § 2 Abs 1 Z 1 und 2: Krafträder und schwere vierrädrige Kraftfahrzeuge über 125 ccm. -/
  | kraftrad
  /-- § 2 Abs 1 Z 3: Pkw und Kombi (Klasse M1) und andere hauptsächlich zur Personenbeförderung
      bestimmte Kraftfahrzeuge. -/
  | pkw
  deriving DecidableEq, Repr

/-- Die Angaben zum Fahrzeug (Typenschein, § 6 Abs 4 Satz 3). -/
structure Fahrzeug where
  /-- Klasse nach § 2 Abs 1. -/
  klasse : Klasse
  /-- CO2-Emissionswert in g/km (WLTP bzw. WMTC, § 6 Abs 4); `none`: kein Wert (§ 6 Abs 6). -/
  co2 : Option Nat
  /-- Hubraum in ccm (§ 6 Abs 6 Z 1, nur Krafträder ohne CO2-Wert). -/
  hubraum : Nat := 0
  /-- Nennleistung des Verbrennungsmotors in kW (§ 6 Abs 6 Z 2, nur Pkw ohne CO2-Wert). -/
  leistungKw : Nat := 0
  /-- Bemessungsgrundlage in Cent (§ 5; die NoVA gehört nicht dazu). -/
  bemessungsgrundlage : Nat
  deriving DecidableEq, Repr

/-! ## Die Werte der Jahre (Abs 2 mit Abs 7) -/

/-- Zahl der Schritte „2022 bis 2024“ nach Abs 7 Satz 2 (höchstens drei). -/
def schritte (jahr : Nat) : Nat := min (jahr - 2021) 3

/-- § 6 Abs 2 mit Abs 7: CO2-Abzugsbetrag für Pkw in g/km. Ausgangswert 112, ab 2022 jährlich −5
    (letztmalig 2024), ab 2025 jährlich −3. Gilt für Jahre ab 2022. -/
def abzugPkw (jahr : Nat) : Nat := 112 - 5 * schritte jahr - 3 * (jahr - 2024)

/-- § 6 Abs 2 mit Abs 7: Malusgrenzwert für Pkw in g/km (Ausgangswert 200, jährlich −15 von 2022 bis
    2024). -/
def malusgrenzePkw (jahr : Nat) : Nat := 200 - 15 * schritte jahr

/-- § 6 Abs 2 mit Abs 7: Malusbetrag für Pkw in Euro je g/km (Ausgangswert 50, jährlich +10 von
    2022 bis 2024). -/
def malusbetragPkw (jahr : Nat) : Nat := 50 + 10 * schritte jahr

/-- § 6 Abs 2 mit Abs 7: Höchststeuersatz für Pkw in Prozent (Ausgangswert 50, jährlich +10
    Prozentpunkte von 2022 bis 2024). -/
def hoechstsatzPkw (jahr : Nat) : Nat := 50 + 10 * schritte jahr

/-- Abzugsposten in Euro (§ 6 Abs 2 Satz 4). -/
def abzugspostenEuro : Nat := 350

/-- § 6 Abs 1 mit Abs 7 Satz 1: CO2-Abzugsbetrag für Krafträder in g/km. Ausgangswert 55, ab 2024
    alle zwei Jahre −2 (2024 und 2025: 53; 2026 und 2027: 51). -/
def abzugKraftrad (jahr : Nat) : Nat :=
  55 - 2 * (if jahr < 2024 then 0 else (jahr - 2024) / 2 + 1)

/-- Befund: die Werte der Jahre 2025 bis 2027 für Pkw (Anwendung der Schritte aus Abs 7 auf den
    Ausgangswert in Abs 2). -/
theorem pkw_jahreswerte :
    abzugPkw 2025 = 94 ∧ abzugPkw 2026 = 91 ∧ abzugPkw 2027 = 88 ∧
    malusgrenzePkw 2025 = 155 ∧ malusgrenzePkw 2026 = 155 ∧ malusgrenzePkw 2027 = 155 ∧
    malusbetragPkw 2027 = 80 ∧ hoechstsatzPkw 2027 = 80 ∧
    abzugPkw 2024 = 97 ∧ abzugPkw 2022 = 107 := by
  decide

/-- Befund: die Werte der Jahre 2024 bis 2027 für Krafträder. -/
theorem kraftrad_jahreswerte :
    abzugKraftrad 2024 = 53 ∧ abzugKraftrad 2025 = 53 ∧ abzugKraftrad 2026 = 51 ∧
    abzugKraftrad 2027 = 51 := by
  decide

/-! ## Der Steuersatz und die Steuer -/

/-- Kaufmännisch gerundeter Quotient `zaehler / nenner` (§ 6 Abs 1, 2: die Steuersätze sind auf
    volle Prozentsätze auf- bzw. abzurunden). -/
def gerundet (zaehler nenner : Nat) : Nat := (2 * zaehler + nenner) / (2 * nenner)

/-- § 6 Abs 2: Steuersatz für Pkw in Prozent, gedeckelt durch den Höchststeuersatz. Liegt der
    CO2-Wert unter dem Abzugsbetrag, ist der Satz null. -/
def satzPkw (jahr co2 : Nat) : Nat :=
  min (hoechstsatzPkw jahr) (gerundet (co2 - abzugPkw jahr) 5)

/-- § 6 Abs 2: NoVA für Pkw in Cent. Satz mal Bemessungsgrundlage, dazu der Malus je g/km über dem
    Malusgrenzwert, abzüglich des Abzugspostens; nie negativ („keine Steuergutschrift“). Der
    Betrag wird auf ganze Cent abgerundet (Annahme). -/
def steuerPkw (jahr co2 bmg : Nat) : Nat :=
  bmg * satzPkw jahr co2 / 100 + 100 * malusbetragPkw jahr * (co2 - malusgrenzePkw jahr)
    - 100 * abzugspostenEuro

/-- § 6 Abs 1: Steuersatz für Krafträder in Prozent, höchstens 30. -/
def satzKraftrad (jahr co2 : Nat) : Nat := min 30 (gerundet (co2 - abzugKraftrad jahr) 4)

/-- § 6 Abs 1: NoVA für Krafträder in Cent. Satz mal Bemessungsgrundlage, dazu 20 Euro je g/km über
    150 g/km. Einen Abzugsposten gibt es nicht. -/
def steuerKraftrad (jahr co2 bmg : Nat) : Nat :=
  bmg * satzKraftrad jahr co2 / 100 + 2000 * (co2 - 150)

/-- § 6 Abs 6 Z 1: Steuersatz für Krafträder ohne CO2-Wert in Prozent: (Hubraum − 100) mal 0,02,
    gerundet, höchstens 30. -/
def satzKraftradOhneCo2 (hubraum : Nat) : Nat := min 30 (gerundet (2 * (hubraum - 100)) 100)

/-- § 6 Abs 4 und Abs 6 Z 2: der maßgebliche CO2-Wert eines Pkw: der Wert laut Typenschein, sonst
    das Zweifache der Nennleistung in kW. -/
def co2Pkw (f : Fahrzeug) : Nat := f.co2.getD (2 * f.leistungKw)

/-- Die Steuer in Cent nach Abs 1, 2 und 6, für ein Jahr der Werte. -/
def steuer (jahr : Nat) (f : Fahrzeug) : Nat :=
  match f.klasse, f.co2 with
  | .pkw, _ => steuerPkw jahr (co2Pkw f) f.bemessungsgrundlage
  | .kraftrad, some c => steuerKraftrad jahr c f.bemessungsgrundlage
  | .kraftrad, none => f.bemessungsgrundlage * satzKraftradOhneCo2 f.hubraum / 100

/-- § 6 Abs 7 letzter Satz: Das Jahr, dessen Werte gelten. Wurde der unwiderrufliche schriftliche
    Kaufvertrag vor dem 1. Dezember eines Jahres abgeschlossen und erfolgt die Lieferung vor dem
    1. April des Folgejahres, können die bis zum 31. Dezember dieses Jahres geltenden Werte weiter
    angewendet werden (Wahlrecht, hier als Eingabe `altwerte`). Eingabe: Jahr und Monat (1 bis 12)
    des Vertrags und der Lieferung. -/
def altwerteAnwendbar (vertragJahr vertragMonat lieferJahr lieferMonat : Nat) : Bool :=
  decide (vertragMonat < 12) && decide (vertragJahr ≤ lieferJahr) &&
    decide (lieferJahr * 12 + lieferMonat < (vertragJahr + 1) * 12 + 4)

/-- Das für die Steuer maßgebliche Jahr der Werte: das Vorjahr, wenn die Altwerte gewählt werden
    dürfen und gewählt werden, sonst das Jahr der Steuerschuld. -/
def werteJahr (jahr : Nat) (altwerte : Bool) : Nat := if altwerte then jahr - 1 else jahr

/-! ## Beispiele (alle Ausgänge) -/

/-- Pkw mit 130 g/km, 2026, Bemessungsgrundlage 30 000 Euro: Satz (130−91)/5 = 7,8, also 8 %,
    das sind 2 400 Euro; Malus (130−155 < 0): keiner; minus 350 Euro Abzugsposten = 2 050 Euro. -/
example : satzPkw 2026 130 = 8 ∧ steuerPkw 2026 130 3000000 = 205000 := by decide

/-- Pkw mit 180 g/km, 2026: Satz (180−91)/5 = 17,8, also 18 %, 5 400 Euro; Malus (180−155) mal 80 =
    2 000 Euro; minus 350 Euro: 7 050 Euro. -/
example : satzPkw 2026 180 = 18 ∧ steuerPkw 2026 180 3000000 = 705000 := by decide

/-- Der Höchststeuersatz greift: 300 g/km, 2026: (300−91)/5 = 41,8 ergibt 42 < 80, daher nicht;
    aber bei 600 g/km: 102 > 80, also 80 %. -/
example : satzPkw 2026 300 = 42 ∧ satzPkw 2026 600 = 80 := by decide

/-- Kein Satz, keine Steuer: unter dem Abzugsbetrag gibt es keinen Satz, und 350 Euro Abzugsposten
    führen zu keiner Gutschrift. -/
example : satzPkw 2026 80 = 0 ∧ steuerPkw 2026 80 3000000 = 0 := by decide

/-- Ein Motorrad mit 100 g/km (2026): (100−51)/4 = 12,25, also 12 %; bei 160 g/km 20 Euro je g/km
    über 150 (200 Euro) und der Satz auf 30 begrenzt (27,25 ergibt 27). -/
example : satzKraftrad 2026 100 = 12 ∧ satzKraftrad 2026 160 = 27 ∧
    satzKraftrad 2026 400 = 30 ∧ steuerKraftrad 2026 160 1000000 = 270000 + 20000 := by decide

/-- Ohne CO2-Wert: Motorrad mit 600 ccm: (600−100) mal 0,02 = 10 %; Pkw mit 100 kW: 200 g/km. -/
example : satzKraftradOhneCo2 600 = 10 ∧
    steuer 2026 { klasse := .kraftrad, co2 := none, hubraum := 600, bemessungsgrundlage := 1000000 }
      = 100000 ∧
    co2Pkw { klasse := .pkw, co2 := none, leistungKw := 100, bemessungsgrundlage := 0 } = 200 := by
  decide

/-- Altwerte: Vertrag im November 2026, Lieferung im Jänner 2027 ja; Vertrag im Dezember 2026 nein;
    Lieferung erst im April 2027 nein. -/
example : altwerteAnwendbar 2026 11 2027 1 = true ∧ altwerteAnwendbar 2026 12 2027 1 = false ∧
    altwerteAnwendbar 2026 11 2027 4 = false ∧ altwerteAnwendbar 2026 11 2027 3 = true := by
  decide

/-! ## Sätze -/

private theorem gerundet_mono {a b : Nat} (n : Nat) (h : a ≤ b) :
    gerundet a n ≤ gerundet b n := by
  unfold gerundet
  apply Nat.div_le_div_right
  omega

/-- Befund: Mehr CO2 bedeutet nie weniger NoVA (Pkw, gleiches Jahr, gleiche Bemessungsgrundlage). -/
theorem steuerPkw_monoton_co2 (jahr bmg : Nat) {c d : Nat} (h : c ≤ d) :
    steuerPkw jahr c bmg ≤ steuerPkw jahr d bmg := by
  unfold steuerPkw satzPkw
  have h1 : gerundet (c - abzugPkw jahr) 5 ≤ gerundet (d - abzugPkw jahr) 5 :=
    gerundet_mono 5 (by omega)
  have h2 : min (hoechstsatzPkw jahr) (gerundet (c - abzugPkw jahr) 5)
      ≤ min (hoechstsatzPkw jahr) (gerundet (d - abzugPkw jahr) 5) := by omega
  have h3 := Nat.div_le_div_right (c := 100) (Nat.mul_le_mul_left bmg h2)
  have h4 : 100 * malusbetragPkw jahr * (c - malusgrenzePkw jahr)
      ≤ 100 * malusbetragPkw jahr * (d - malusgrenzePkw jahr) :=
    Nat.mul_le_mul_left _ (by omega)
  omega

/-- Für Jahre ab 2024 sind Malusgrenze, Malusbetrag und Höchststeuersatz fest; nur der
    Abzugsbetrag sinkt. -/
private theorem werte_ab_2025 (j : Nat) (hj : 2025 ≤ j) :
    schritte j = 3 ∧ abzugPkw j = 97 - 3 * (j - 2024) := by
  have hs : schritte j = 3 := by
    unfold schritte
    omega
  refine ⟨hs, ?_⟩
  unfold abzugPkw
  omega

/-- Befund: Ab 2025 wird derselbe Pkw von Jahr zu Jahr nie billiger: Der Abzugsbetrag sinkt, die
    übrigen Werte bleiben gleich. -/
theorem steuerPkw_monoton_jahr (co2 bmg : Nat) {j k : Nat} (hj : 2025 ≤ j) (hjk : j ≤ k) :
    steuerPkw j co2 bmg ≤ steuerPkw k co2 bmg := by
  have ⟨hs, ha⟩ := werte_ab_2025 j hj
  have ⟨hs', ha'⟩ := werte_ab_2025 k (by omega)
  unfold steuerPkw satzPkw
  unfold hoechstsatzPkw malusbetragPkw malusgrenzePkw
  rw [hs, hs', ha, ha']
  have h1 : gerundet (co2 - (97 - 3 * (j - 2024))) 5 ≤ gerundet (co2 - (97 - 3 * (k - 2024))) 5 :=
    gerundet_mono 5 (by omega)
  have h2 : min (50 + 10 * 3) (gerundet (co2 - (97 - 3 * (j - 2024))) 5)
      ≤ min (50 + 10 * 3) (gerundet (co2 - (97 - 3 * (k - 2024))) 5) := by omega
  have h3 := Nat.div_le_div_right (c := 100) (Nat.mul_le_mul_left bmg h2)
  omega

/-- Befund: Die Steuer nach den Werten des Vorjahres ist nie höher als die nach den Werten des
    laufenden Jahres (der Satz fordert `2026 ≤ j`; für frühere Jahre sagt er nichts). -/
theorem altwerte_nie_teurer (co2 bmg : Nat) {j : Nat} (hj : 2026 ≤ j) :
    steuerPkw (werteJahr j true) co2 bmg ≤ steuerPkw (werteJahr j false) co2 bmg := by
  unfold werteJahr
  simp only [ite_true, Bool.false_eq_true, ite_false]
  exact steuerPkw_monoton_jahr co2 bmg (by omega) (by omega)

/-- Beispiel zu `altwerte_nie_teurer`: Der Pkw mit 133 g/km kostet 2027 nach den Werten 2027 mehr
    (9 % statt 8 %) als nach den Altwerten 2026 (Vertrag im November 2026, Lieferung im Jänner 2027):
    2 350 gegen 2 050 Euro bei 30 000 Euro Bemessungsgrundlage. -/
example :
    altwerteAnwendbar 2026 11 2027 1 = true ∧
    steuerPkw (werteJahr 2027 true) 133 3000000 = 205000 ∧
    steuerPkw (werteJahr 2027 false) 133 3000000 = 235000 := by
  decide

/-- Befund: Ein Pkw, dessen Satz höchstens 1 % ergibt (Bemessungsgrundlage 20 000 Euro, Satz 1 %
    gleich 200 Euro) und der unter der Malusgrenze liegt, zahlt wegen des Abzugspostens nichts. -/
theorem kleiner_pkw_steuerfrei :
    steuerPkw 2026 96 2000000 = 0 ∧ satzPkw 2026 96 = 1 := by
  decide

end AustrianLawLean.NoVAG.Tarif
