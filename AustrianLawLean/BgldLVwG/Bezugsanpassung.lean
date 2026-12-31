import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Landesverwaltungsgerichtsgesetz: Gehälter und Bezugsanpassung 2027/2028 (§ 24 Abs 4, Abs 7 bis 9, § 37a)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. § 24: LBG40029543 (ab 1. Juli 2026, keine spätere
Fassung bekannt); § 37a: LBG40029547 (ab 1. Juli 2026; die Erhöhungen selbst gelten erst ab 1. August 2027
und 1. September 2028). Beträge in ganzen Cent (Euro × 100).

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* § 25 Abs 1: Für Mitglieder, die am 1. Jänner 2014 als Landesbeamte übernommen wurden und keine Erklärung nach Abs 4
  abgegeben haben, gelten statt § 24 Abs 3 bis 10 die Gehaltsregeln des LBBG 2001. Die Funktionen setzen voraus, dass das
  Mitglied nach § 24 bezahlt wird.

## Geltungsbeginn

Die Tabelle des § 24 Abs 4 und die Zulagen des § 24 Abs 7 bis 9 gelten in der Fassung vom 1. Juli 2026.
Vor dem 1. Juli 2026 liefern `gehaltAm` und `zulageAm` `none` (frühere Fassungen bis 30. Juni 2026 sind nicht
modelliert). § 37a Abs 1 erhöht ab dem 1. August 2027, § 37a Abs 2 ab dem 1. September 2028. Im Zeitraum dazwischen
gilt die Erhöhung des Abs 1 allein.

Suche am 31. Dezember 2026 im RIS (Landesrecht konsolidiert, Stand 15. Jänner 2027) nach Verordnungen und späteren Gesetzen, die an diesen Bezügen etwas ändern: nichts gefunden.

## Gehalt (§ 24 Abs 4)

§ 24 Abs 4: „Das Gehalt der Mitglieder des Landesverwaltungsgerichtes wird durch die Verwendungsgruppe und
in ihr durch die Gehaltsstufe bestimmt. Es beträgt: […]“ (Verwendungsgruppe R, Gehaltsstufen 1 bis 9).
Die Tabelle steht im Modell als `gehaltsstufe`; andere Stufen als 1 bis 9 sind `none`.

## Zulagen und Vergütungen (§ 24 Abs 7 bis 9)

* § 24 Abs 7: Präsidentin oder Präsident, ruhegenussfähige Dienstzulage 2 912,50 Euro.
* § 24 Abs 8: Vizepräsidentin oder Vizepräsident, ruhegenussfähige Dienstzulage 1 321,90 Euro.
* § 24 Abs 9: Mitglieder, Aufwandsentschädigung 46,50 Euro.

Lesart: Die Aufwandsentschädigung ist eine „Vergütung“ im Sinn des § 37a Abs 1 Schlussteil (Wortlaut: „Zulagen und
Vergütungen“) und wird wie die Dienstzulagen um 1,0 % erhöht. Die Kinderzulage nach § 24 Abs 1 ist nicht modelliert;
§ 37a Abs 1 Schlussteil nimmt sie aus.

## Bezugsanpassung 2027 und 2028 (§ 37a)

§ 37a Abs 1 erster und zweiter Satz (Gehälter, ab 1. August 2027): „1. Beträge bis zu 3 010,00 Euro um
58,30 Euro, 2. Beträge von mehr als 3 010,00 Euro bis 6 163,00 Euro um 40,40 Euro und 3. Beträge von mehr
als 6 163,00 Euro um 20,60 Euro.“ Der Betrag ist die Gehaltshöhe vor der Erhöhung; „bis zu“ schließt die Grenze ein.

§ 37a Abs 2 (Gehälter, ab 1. September 2028), gestaffelt nach dem Betrag nach Abs 1: bis 3 068,30 Euro
um 59,20 Euro; über 3 068,30 bis 4 311,00 Euro um 45,20 Euro; über 4 311,00 bis 6 203,40 Euro um 33,20 Euro;
über 6 203,40 Euro um 21,20 Euro.

§ 37a Abs 1 und 2 Schlussteil (Zulagen und Vergütungen ohne Kinderzulage): je 1,0 % für Zeiten ab
1. August 2027 und ab 1. September 2028 (der zweite Schritt auf den ersten erhöhten Betrag).

§ 37a Abs 3: „Die Gehälter sowie die Zulagen und Vergütungen werden nach der Erhöhung gemäß Abs. 1 und 2
jeweils kaufmännisch auf ganze 10 Cent gerundet.“ „jeweils“ verstehen wir so: nach jeder Erhöhung wird auf
10 Cent gerundet, bevor die nächste angewandt wird. Das Modell rundet deshalb für Gehälter und Zulagen nach
der Erhöhung 2027 und erneut nach der Erhöhung 2028. Halbe Cent gehen nach oben (kaufmännisch).

Lesart: Der Betrag nach Abs 1 wird gerundet, bevor Abs 2 darauf die Staffel anwendet (Rundung je Stufe). Ob
„jeweils“ so gemeint ist, ist eine Lesart; der Unterschied zeigt `aufwand_beispiel` (47,50 Euro statt 47,40 Euro).

## Modell

Gehälter in Cent. `erhoehung2027 b` und `erhoehung2028 b` sind die Staffeln des § 37a, `gehalt2027` und
`gehalt2028` die Gehaltshöhe nach den Erhöhungen, jeweils gerundet. Zulagen sind in Cent; `zulage2027` rechnet
`z * 10100` in Zehntausendstel-Cent und rundet, `zulage2028` wendet darauf noch einmal 1,01 an und rundet erneut.
## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Normsuche § 24 und Wortsuchen bei Vwgh, Lvwg, Vfgh): keine Entscheidung zu
den modellierten Stellen gefunden.

## Stellen

@nicht-modelliert 20000946/p24/abs1: Verweis auf das Besoldungsrecht.
@nicht-modelliert 20000946/p24/abs2: Entfallen.
@nicht-modelliert 20000946/p24/abs3: Planstellen und Verwendungsgruppen.
@key 20000946/p24/abs4
@nicht-modelliert 20000946/p24/abs5-6: Vorrückung und Abgeltung der Mehrleistungen; die Vorrückung ist nicht gerechnet.
@key 20000946/p24/abs7-9
@nicht-modelliert 20000946/p24/abs10-12: Überleitung, Ausschlüsse und Verwendung nach der Enthebung; keine Beträge.
@key 20000946/p37a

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

/-- Kaufmännische Rundung auf ganze 10 Cent, Eingabe in Cent (§ 37a Abs 3). -/
def rundeCent (c : Nat) : Nat := (c + 5) / 10 * 10

/-- Gehalt nach der Erhöhung des § 37a Abs 1, auf 10 Cent gerundet (Abs 3 „jeweils“). -/
def gehalt2027 (g : Nat) : Nat := rundeCent (g + erhoehung2027 g)

/-- Gehalt nach beiden Erhöhungen: Abs 2 auf den gerundeten Betrag nach Abs 1, danach erneut gerundet. -/
def gehalt2028 (g : Nat) : Nat := rundeCent (gehalt2027 g + erhoehung2028 (gehalt2027 g))

/-- Gehalt in dem Zeitraum: vor 2027 unverändert, dann nach Abs 1, dann nach Abs 1 und 2. -/
def gehaltFuer : Zeitraum → Nat → Nat
  | .vor2027 => fun g => g
  | .ab2027 => gehalt2027
  | .ab2028 => gehalt2028

/-- Kaufmännische Rundung auf ganze 10 Cent, Eingabe in Zehntausendstel-Cent (1 Cent = 10000); Ergebnis in Cent. -/
def runde10 (x : Nat) : Nat := (x + 50000) / 100000 * 10

/-- Zulage nach einer Erhöhung um 1,0 % (§ 37a Abs 1 Schlussteil), auf 10 Cent gerundet (Abs 3). Eingabe in Cent;
`z * 10100` ist 1,01 mal z in Zehntausendstel-Cent. -/
def zulage2027 (z : Nat) : Nat := runde10 (z * 10100)

/-- Zulage nach zwei Erhöhungen um je 1,0 % (§ 37a Abs 1 und Abs 2 Schlussteil), nach jeder Erhöhung gerundet
(Abs 3 „jeweils“). Eingabe in Cent. -/
def zulage2028 (z : Nat) : Nat := runde10 (zulage2027 z * 10100)

/-- Zulage in dem Zeitraum. Vor 2027 unverändert (Eingabe in Cent). -/
def zulageFuer : Zeitraum → Nat → Nat
  | .vor2027 => fun z => z
  | .ab2027 => zulage2027
  | .ab2028 => zulage2028

/-- Zeitraum am Stichtag (Tag, an dem der Betrag gilt): ab dem 1. September 2028 `ab2028`, ab dem 1. August 2027
`ab2027`, sonst `vor2027`. -/
def zeitraumAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Zeitraum :=
  if AustrianLawLean.Grundlagen.Datum.le ⟨2028, 9, 1⟩ stichtag then .ab2028
  else if AustrianLawLean.Grundlagen.Datum.le ⟨2027, 8, 1⟩ stichtag then .ab2027
  else .vor2027

/-- Gehalt am Stichtag. `none` bis einschließlich 30. Juni 2026, vor der geprüften Fassung. -/
def gehaltAm (stichtag : AustrianLawLean.Grundlagen.Datum) (g : Nat) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.le stichtag ⟨2026, 6, 30⟩ then none
  else some (gehaltFuer (zeitraumAm stichtag) g)

/-- Zulage am Stichtag. `none` bis einschließlich 30. Juni 2026. -/
def zulageAm (stichtag : AustrianLawLean.Grundlagen.Datum) (z : Nat) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.le stichtag ⟨2026, 6, 30⟩ then none
  else some (zulageFuer (zeitraumAm stichtag) z)

/-- Präsidentin oder Präsident, Dienstzulage nach § 24 Abs 7 (2 912,50 Euro) in Cent. -/
def zulagePraesident : Nat := 291250

/-- Vizepräsidentin oder Vizepräsident, Dienstzulage nach § 24 Abs 8 (1 321,90 Euro) in Cent. -/
def zulageVizepraesident : Nat := 132190

/-- Mitglieder, Aufwandsentschädigung nach § 24 Abs 9 (46,50 Euro) in Cent. -/
def aufwandsentschaedigung : Nat := 4650

/-! ## Sätze -/

/-- Die Staffeln des § 37a Abs 1 und 2 an ihren Grenzen, inklusive oben. -/
theorem erhoehung2027_grenzen :
    erhoehung2027 301000 = 5830 ∧ erhoehung2027 301001 = 4040 ∧
    erhoehung2027 616300 = 4040 ∧ erhoehung2027 616301 = 2060 := by
  decide

theorem erhoehung2028_grenzen :
    erhoehung2028 306830 = 5920 ∧ erhoehung2028 306831 = 4520 ∧
    erhoehung2028 431100 = 4520 ∧ erhoehung2028 431101 = 3320 ∧
    erhoehung2028 620340 = 3320 ∧ erhoehung2028 620341 = 2120 := by
  decide

/-- Die Erhöhung des § 37a Abs 1 ist nicht stetig: Ein Gehalt von 3 010,00 Euro wird 3 068,30 Euro, ein Gehalt
von 3 010,01 Euro wird nach Rundung 3 050,40 Euro. An der Grenze 6 163,00 Euro ist es genauso
(6 203,40 gegen 6 183,60 Euro). Die Reihenfolge der Beträge kehrt sich also um. Das gilt für beliebige Beträge;
für die Tabelle gilt es nicht (`tabelle_monoton`). -/
theorem gehalt2027_nicht_monoton :
    gehalt2027 301001 < gehalt2027 301000 ∧ gehalt2027 616301 < gehalt2027 616300 := by
  decide

/-- Dasselbe für die zweite Staffel, ohne Rundung: 3 068,30 Euro + 59,20 Euro liegen über 3 068,31 Euro + 45,20 Euro. -/
theorem erhoehung2028_nicht_stetig :
    306831 + erhoehung2028 306831 < 306830 + erhoehung2028 306830 := by
  decide

/-- Die Gehaltstabelle bleibt nach beiden Erhöhungen aufsteigend: jede Stufe liegt über der vorigen. -/
theorem tabelle_monoton :
    gehalt2028 587250 < gehalt2028 630190 ∧ gehalt2028 630190 < gehalt2028 698890 ∧
    gehalt2028 698890 < gehalt2028 780490 ∧ gehalt2028 780490 < gehalt2028 850380 ∧
    gehalt2028 850380 < gehalt2028 896710 ∧ gehalt2028 896710 < gehalt2028 934870 ∧
    gehalt2028 934870 < gehalt2028 948320 := by
  decide

/-- Jedes Gehalt nach der Erhöhung ist ein Vielfaches von 10 Cent (Abs 3). -/
theorem gehalt2027_zehn_cent (g : Nat) : gehalt2027 g % 10 = 0 := by
  unfold gehalt2027 rundeCent
  omega

theorem gehalt2028_zehn_cent (g : Nat) : gehalt2028 g % 10 = 0 := by
  unfold gehalt2028 rundeCent
  omega

/-- Jede gerundete Zulage ist ein Vielfaches von 10 Cent (Abs 3). -/
theorem runde10_zehn_cent (x : Nat) : runde10 x % 10 = 0 := by
  unfold runde10
  omega

/-- Beispiel Präsident: 2 912,50 Euro werden 2027 auf 2 941,60 Euro (2 941,625 gerundet) und 2028 auf
2 971,00 Euro. -/
theorem zulage_praesident_beispiel :
    zulage2027 zulagePraesident = 294160 ∧ zulage2028 zulagePraesident = 297100 := by
  decide

/-- Beispiel Aufwandsentschädigung: 46,50 Euro werden 2027 auf 47,00 Euro gerundet (46,965) und 2028 auf
47,50 Euro (47,47 gerundet). Ohne Rundung nach der ersten Erhöhung käme 47,40 Euro heraus. -/
theorem aufwand_beispiel :
    zulage2027 aufwandsentschaedigung = 4700 ∧ zulage2028 aufwandsentschaedigung = 4750 := by
  decide

/-- Beispiel Gehaltsstufe 1 (5 872,50 Euro) im zweiten Band: 5 912,90 Euro ab 1. August 2027, 5 946,10 Euro ab
1. September 2028. -/
theorem gehalt_stufe1_beispiel :
    gehaltAm ⟨2027, 8, 1⟩ 587250 = some 591290 ∧ gehaltAm ⟨2028, 9, 1⟩ 587250 = some 594610 := by
  decide

/-- Die Zeiträume beginnen am 1. August 2027 und am 1. September 2028 (je beide Seiten der Grenze). -/
theorem zeitraum_stichtag_grenzen :
    zeitraumAm ⟨2027, 7, 31⟩ = .vor2027 ∧ zeitraumAm ⟨2027, 8, 1⟩ = .ab2027 ∧
    zeitraumAm ⟨2028, 8, 31⟩ = .ab2027 ∧ zeitraumAm ⟨2028, 9, 1⟩ = .ab2028 := by
  decide

/-- Vor dem 1. Juli 2026 gibt das Modell keine Antwort (`none`), am 1. Juli 2026 die Tabelle. -/
theorem bgld_vor_fassung_offen :
    gehaltAm ⟨2026, 6, 30⟩ 587250 = none ∧ gehaltAm ⟨2026, 7, 1⟩ 587250 = some 587250 := by
  decide

/-- Die Gehaltsstufe 10 gibt es in der Tabelle nicht. -/
theorem stufe_zehn_nicht_geregelt : gehaltsstufe 10 = none := by
  decide

end AustrianLawLean.BgldLVwG.Bezugsanpassung
