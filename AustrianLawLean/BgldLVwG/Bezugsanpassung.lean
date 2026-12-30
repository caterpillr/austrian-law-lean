import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Landesverwaltungsgerichtsgesetz: Gehälter und Bezugsanpassung 2027/2028 (§ 24 Abs 4, Abs 7 bis 9, § 37a)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. § 24: LBG40029543 (ab 1. Juli 2026, keine spätere
Fassung bekannt); § 37a: LBG40029547 (ab 1. Juli 2026; die Erhöhungen selbst gelten erst ab 1. August 2027
und 1. September 2028). Beträge in ganzen Cent (Euro × 100).

## Geltungsbeginn

Die Tabelle des § 24 Abs 4 und die Zulagen des § 24 Abs 7 bis 9 gelten in der Fassung vom 1. Juli 2026.
§ 37a Abs 1 erhöht ab dem 1. August 2027, § 37a Abs 2 ab dem 1. September 2028. Im Zeitraum dazwischen
gilt die Erhöhung des Abs 1, nicht die des Abs 2. Die Funktionen `gehaltFuer` und `zulageFuer` nehmen
den Zeitraum als `Zeitraum` entgegen; ein Betrag vor dem 1. Juli 2026 ist nicht modelliert (frühere Fassungen bis 30. Juni 2026 sind nicht modelliert).

## Gehalt (§ 24 Abs 4)

§ 24 Abs 4: „Das Gehalt der Mitglieder des Landesverwaltungsgerichtes wird durch die Verwendungsgruppe und
in ihr durch die Gehaltsstufe bestimmt. Es beträgt: […]“ (Verwendungsgruppe R, Gehaltsstufen 1 bis 9).
Die Tabelle steht im Modell als `gehaltsstufe`; andere Stufen als 1 bis 9 sind `none`.

## Zulagen und Vergütungen (§ 24 Abs 7 bis 9)

* § 24 Abs 7: Präsidentin oder Präsident, ruhegenussfähige Dienstzulage 2 912,50 Euro.
* § 24 Abs 8: Vizepräsidentin oder Vizepräsident, ruhegenussfähige Dienstzulage 1 321,90 Euro.
* § 24 Abs 9: Mitglieder, Aufwandsentschädigung 46,50 Euro.

Die Kinderzulage nach § 24 Abs 1 (Monatsbezug) ist nicht modelliert; § 37a Abs 1 Schlussteil nimmt sie aus.

## Bezugsanpassung 2027 und 2028 (§ 37a)

§ 37a Abs 1 erster und zweiter Satz (Gehälter, Ab 1. August 2027): „1. Beträge bis zu 3 010,00 Euro um
58,30 Euro, 2. Beträge von mehr als 3 010,00 Euro bis 6 163,00 Euro um 40,40 Euro und 3. Beträge von mehr
als 6 163,00 Euro um 20,60 Euro.“ Der Betrag ist die Gehaltshöhe vor der Erhöhung.

§ 37a Abs 2 (Gehälter, ab 1. September 2028), gestaffelt nach dem Betrag nach Abs 1: bis 3 068,30 Euro
um 59,20 Euro; über 3 068,30 bis 4 311,00 Euro um 45,20 Euro; über 4 311,00 bis 6 203,40 Euro um 33,20 Euro;
über 6 203,40 Euro um 21,20 Euro.

§ 37a Abs 1 und 2 Schlussteil (Zulagen und Vergütungen ohne Kinderzulage): je 1,0 % für Zeiten ab
1. August 2027 und ab 1. September 2028 (der zweite Schritt auf den ersten erhöhten Betrag).

§ 37a Abs 3: „Die Gehälter sowie die Zulagen und Vergütungen werden nach der Erhöhung gemäß Abs. 1 und 2
jeweils kaufmännisch auf ganze 10 Cent gerundet.“ Die Gehälter sind in der Tabelle schon auf 10 Cent und
jede Stufe der Gehaltserhöhung ist ein Vielfaches von 10 Cent, deshalb rundet die Gehaltsfunktion nie.

Lesart (Rundung der Zulagen): Der Abs 3 rundet einmal nach beiden Erhöhungen; die Zwischenstufe von
2027 wird nicht gerundet. Im Modell ist das `zulage2027` (nur eine Erhöhung, gerundet) und
`zulage2028` (zwei Erhöhungen, einmal gerundet). Ob die Zwischenrundung einen Cent ausmacht, ist nicht
geprüft; das Beispiel unten rundet beide Wege auf denselben Betrag.

Der Wortlaut legt keine Rundung zwischen den Schritten fest; der Abs 3 nennt „nach der Erhöhung gemäß Abs. 1
und 2“. Das ist eine Lesart, kein Befund.

## Modell

Gehälter in Cent. `erhoehung2027 b` und `erhoehung2028 b` sind die Schwellen des § 37a, `gehalt2027`,
`gehalt2028` die Gehaltshöhe nach den Erhöhungen. Zulagen sind in Cent und werden mit Tausendstel-Cent
(`10000` je Cent, also Zehntausendstel) multipliziert, bevor `runde10` kaufmännisch auf ganze 10 Cent rundet.
-/

namespace AustrianLawLean.BgldLVwG.Bezugsanpassung

/-- Zeitraum nach § 37a: vor dem 1. August 2027, ab 1. August 2027 (Abs 1), ab 1. September 2028 (Abs 1 und 2). -/
inductive Zeitraum where
  | vor2027
  | ab2027
  | ab2028
  deriving DecidableEq, Repr

/-- § 24 Abs 4: Gehaltstabelle der Verwendungsgruppe R in Cent (Gehaltsstufen 1 bis 9). `none` für andere Stufen. -/
def gehaltsstufe : Nat → Option Nat
  | 1 => some 587250
  | 2 => some 587250
  | 3 => some 630190
  | 4 => some 698890
  | 5 => some 780490
  | 6 => some 850380
  | 7 => some 896710
  | 8 => some 934870
  | 9 => some 948320
  | _ => none

/-- § 37a Abs 1 (ab 1. August 2027): Erhöhung in Cent, gestaffelt nach der Gehaltshöhe in Cent vor der Erhöhung.
Grenzen (inklusive oben): 3 010,00 Euro = 301000 Cent, 6 163,00 Euro = 616300 Cent. -/
def erhoehung2027 (b : Nat) : Nat :=
  if b ≤ 301000 then 5830 else if b ≤ 616300 then 4040 else 2060

/-- § 37a Abs 2 (ab 1. September 2028): Erhöhung in Cent, gestaffelt nach der Gehaltshöhe nach Abs 1.
Grenzen: 3 068,30 Euro = 306830, 4 311,00 Euro = 431100, 6 203,40 Euro = 620340 Cent. -/
def erhoehung2028 (b : Nat) : Nat :=
  if b ≤ 306830 then 5920 else if b ≤ 431100 then 4520 else if b ≤ 620340 then 3320 else 2120

/-- Gehalt nach der Erhöhung des § 37a Abs 1 (ohne Rundung; Abs 3 erübrigt sich für Gehälter, s. unten). -/
def gehalt2027 (g : Nat) : Nat := g + erhoehung2027 g

/-- Gehalt nach beiden Erhöhungen des § 37a (Abs 2 auf den Betrag nach Abs 1). -/
def gehalt2028 (g : Nat) : Nat := gehalt2027 g + erhoehung2028 (gehalt2027 g)

/-- Gehalt in dem Zeitraum: vor 2027 unverändert, dann nach Abs 1, dann nach Abs 1 und 2. -/
def gehaltFuer : Zeitraum → Nat → Nat
  | .vor2027 => fun g => g
  | .ab2027 => gehalt2027
  | .ab2028 => gehalt2028

/-- Kaufmännische Rundung auf ganze 10 Cent, Eingabe in Zehntausendstel-Cent (1 Cent = 10000). -/
def runde10 (x : Nat) : Nat := (x + 50000) / 100000 * 10

/-- Zulage nach einer Erhöhung um 1,0 % (§ 37a Abs 1 Schlussteil), in ganzen 10 Cent gerundet (Abs 3).
Eingabe in Cent; `z * 10100` sind 1,01 mal z in Zehntausendstel-Cent. -/
def zulage2027 (z : Nat) : Nat := runde10 (z * 10100)

/-- Zulage nach zwei Erhöhungen um je 1,0 % (§ 37a Abs 1 und Abs 2 Schlussteil), einmal gerundet (Abs 3).
Eingabe in Cent; `z * 10201` ist 1,01 mal 1,01 mal z in Zehntausendstel-Cent. -/
def zulage2028 (z : Nat) : Nat := runde10 (z * 10201)

/-- Zulage in dem Zeitraum. Vor 2027 unverändert (Eingabe in Cent). -/
def zulageFuer : Zeitraum → Nat → Nat
  | .vor2027 => fun z => z
  | .ab2027 => zulage2027
  | .ab2028 => zulage2028

/-- Zeitraum am Stichtag (Tag, an dem der Betrag gilt): ab dem 1. September 2028 `ab2028`, ab dem 1. August 2027
`ab2027`, sonst `vor2027`. Die Erhöhung gilt also ab dem ersten Tag des Monats (§ 37a Abs 1 und 2). -/
def zeitraumAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Zeitraum :=
  if AustrianLawLean.Grundlagen.Datum.le ⟨2028, 9, 1⟩ stichtag then .ab2028
  else if AustrianLawLean.Grundlagen.Datum.le ⟨2027, 8, 1⟩ stichtag then .ab2027
  else .vor2027

/-- Gehalt am Stichtag (Tabelle § 24 Abs 4, Bezugsanpassung § 37a). -/
def gehaltAm (stichtag : AustrianLawLean.Grundlagen.Datum) (g : Nat) : Nat :=
  gehaltFuer (zeitraumAm stichtag) g

/-- Zulage am Stichtag (§ 37a Abs 1 und 2 Schlussteil). -/
def zulageAm (stichtag : AustrianLawLean.Grundlagen.Datum) (z : Nat) : Nat :=
  zulageFuer (zeitraumAm stichtag) z

/-- Präsidentin oder Präsident, Dienstzulage nach § 24 Abs 7 (2 912,50 Euro) in Cent. -/
def zulagePraesident : Nat := 291250

/-- Vizepräsidentin oder Vizepräsident, Dienstzulage nach § 24 Abs 8 (1 321,90 Euro) in Cent. -/
def zulageVizepraesident : Nat := 132190

/-- Mitglieder, Aufwandsentschädigung nach § 24 Abs 9 (46,50 Euro) in Cent. -/
def aufwandsentschaedigung : Nat := 4650

/-! ## Sätze -/

/-- Die Zeiträume beginnen am 1. August 2027 und am 1. September 2028 (je beide Seiten der Grenze). -/
theorem zeitraum_stichtag_grenzen :
    zeitraumAm ⟨2027, 7, 31⟩ = .vor2027 ∧ zeitraumAm ⟨2027, 8, 1⟩ = .ab2027 ∧
    zeitraumAm ⟨2028, 8, 31⟩ = .ab2027 ∧ zeitraumAm ⟨2028, 9, 1⟩ = .ab2028 := by
  decide

/-- Am Stichtag 1. August 2027 gilt die Erhöhung: 5 872,50 Euro werden 5 912,90 Euro. -/
theorem gehalt_am_stichtag : gehaltAm ⟨2027, 8, 1⟩ 587250 = 591290 ∧ gehaltAm ⟨2027, 7, 31⟩ 587250 = 587250 := by
  decide

/-- Die Schwellen des § 37a Abs 1 und 2 an ihren Grenzen: beide Seiten der Grenze, inklusive oben.
Eine Gehaltshöhe von genau 3 010,00 Euro bekommt noch 58,30 Euro, 0,01 Euro mehr schon 40,40 Euro. -/
theorem erhoehung2027_grenzen :
    erhoehung2027 301000 = 5830 ∧ erhoehung2027 301001 = 4040 ∧
    erhoehung2027 616300 = 4040 ∧ erhoehung2027 616301 = 2060 := by
  decide

theorem erhoehung2028_grenzen :
    erhoehung2028 306830 = 5920 ∧ erhoehung2028 306831 = 4520 ∧
    erhoehung2028 431100 = 4520 ∧ erhoehung2028 431101 = 3320 ∧
    erhoehung2028 620340 = 3320 ∧ erhoehung2028 620341 = 2120 := by
  decide

/-- Die Erhöhung des § 37a Abs 1 ist nicht stetig: Wer 0,01 Euro mehr hat, bekommt nach der Erhöhung weniger.
Beispiel: 3 010,00 Euro werden 3 068,30 Euro; 3 010,01 Euro werden 3 050,41 Euro. An der Grenze 6 163,00 Euro
ist es genauso (6 203,40 gegen 6 183,61 Euro). Die Reihenfolge der Gehälter kehrt sich also um. -/
theorem gehalt2027_nicht_monoton :
    gehalt2027 301001 < gehalt2027 301000 ∧ gehalt2027 616301 < gehalt2027 616300 := by
  decide

/-- Dasselbe für die zweite Erhöhung: 3 068,30 Euro werden 3 127,50 Euro, 3 068,31 Euro werden 3 113,51 Euro. -/
theorem erhoehung2028_nicht_stetig :
    306831 + erhoehung2028 306831 < 306830 + erhoehung2028 306830 := by
  decide

theorem erhoehung2027_zehn_cent (b : Nat) : erhoehung2027 b % 10 = 0 := by
  unfold erhoehung2027
  split <;> (try split) <;> omega

theorem erhoehung2028_zehn_cent (b : Nat) : erhoehung2028 b % 10 = 0 := by
  unfold erhoehung2028
  split <;> (try split) <;> (try split) <;> omega

/-- Gehälter bleiben nach beiden Erhöhungen auf ganze 10 Cent: die Erhöhungen sind Vielfache von 10 Cent,
die Tabelle auch, daher braucht die Gehaltsfunktion keine Rundung. -/
theorem gehalt2027_zehn_cent (g : Nat) (h : g % 10 = 0) : gehalt2027 g % 10 = 0 := by
  have h1 := erhoehung2027_zehn_cent g
  unfold gehalt2027
  omega

theorem gehalt2028_zehn_cent (g : Nat) (h : g % 10 = 0) : gehalt2028 g % 10 = 0 := by
  have h1 := gehalt2027_zehn_cent g h
  have h2 := erhoehung2028_zehn_cent (gehalt2027 g)
  unfold gehalt2028
  omega

/-- Jede gerundete Zulage ist ein Vielfaches von 10 Cent (Abs 3). -/
theorem runde10_zehn_cent (x : Nat) : runde10 x % 10 = 0 := by
  unfold runde10
  omega

/-- Beispiel: Die Dienstzulage der Präsidentin oder des Präsidenten (291 250 Cent) wird 2027 auf 294 160 Cent
(2 941,60 Euro) und 2028 auf 297 100 Cent (2 971,00 Euro). Die Zwischenrundung 2027 ändert hier nichts. -/
theorem zulage_praesident_beispiel :
    zulage2027 zulagePraesident = 294160 ∧ zulage2028 zulagePraesident = 297100 := by
  decide

/-- Beispiel: Die Gehaltsstufe 1 (5 872,50 Euro, 587 250 Cent) liegt im zweiten Band: +40,40 Euro ab 1. August 2027
(5 912,90 Euro); ab 1. September 2028 liegt 5 912,90 Euro im dritten Band (+33,20 Euro): 5 946,10 Euro. -/
theorem gehalt_stufe1_beispiel :
    gehaltFuer .ab2027 587250 = 591290 ∧ gehaltFuer .ab2028 587250 = 594610 := by
  decide

/-- Vor dem 1. August 2027 bleibt alles wie in der Tabelle. Beispiel: Gehaltsstufe 9 (948 320 Cent) und die
Aufwandsentschädigung 4 650 Cent. -/
theorem vor2027_unveraendert :
    gehaltFuer .vor2027 948320 = 948320 ∧ zulageFuer .vor2027 aufwandsentschaedigung = 4650 := by
  decide

/-- Ausgeschlossen durch Festlegung: Eine Gehaltsstufe außerhalb von 1 bis 9 gibt es nicht (`none`). -/
theorem stufe_zehn_nicht_geregelt : gehaltsstufe 10 = none := by
  decide

/-- Beispiel: Die Gehaltsstufe 2 (5 872,50 Euro) liegt im zweiten Band (4 040 Cent), die Gehaltsstufe 3
(6 301,90 Euro) über 6 163,00 Euro im dritten (2 060 Cent). -/
theorem stufen_beispiel :
    erhoehung2027 587250 = 4040 ∧ erhoehung2027 630190 = 2060 := by
  decide

end AustrianLawLean.BgldLVwG.Bezugsanpassung
