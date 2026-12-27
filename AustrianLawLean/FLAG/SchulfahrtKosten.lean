import AustrianLawLean.FLAG.Schulfahrtbeihilfe

/-!
# Schulfahrtbeihilfe: hohe Fahrtkosten, Verbundausweis, Reststrecken (§§ 30c Abs 3, 30d Abs 1 bis 4, 30e FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 30c (`NOR40269648`) und § 30d (`NOR40269649`), beide ab dem Schuljahr 2026/27, § 30e (`NOR40217813`), § 30a (`NOR40143521`), § 30b (`NOR40036147`). Für Schuljahre bis 2025/26 gilt § 30c in der Fassung `NOR40036148` (1. September 2002 bis 31. August 2026) mit einem Selbstbehalt von 19,60 Euro.

* **Teurer als der Pauschbetrag?** Wer das nachweist, bekommt die notwendigen Kosten des öffentlichen Verkehrsmittels, abzüglich 29,60 Euro je Schuljahr (bis zum Schuljahr 2025/26: 19,60 Euro).
* **Verbundausweis möglich?** Dann wird höchstens sein Preis ohne die 29,60 Euro ersetzt.
* **Rest des Weges:** Bleibt daneben ein Schulweg von mehr als 2 km, kommt der Pauschbetrag für diesen Rest dazu.
* **Auszahlung** auf Antrag, einmal nach dem Unterrichtsjahr. Nur der Ersatz höherer Kosten kann auf eigenen Antrag monatlich kommen.

Grundanspruch und Pauschbeträge rechnet `FLAG.Schulfahrtbeihilfe`.

## Rechtsprechung

* **VwGH 92/14/0004, 19. 9. 1995** (`ECLI:AT:VWGH:1995:1992140004.X03`): Eine Pauschale gereicht dem Anspruchsberechtigten »in manchen Fällen zum Vorteil, in anderen Fällen wegen höherer Kosten zum Nachteil«.
* **VwGH 97/14/0149, 23. 6. 1998** (`ECLI:AT:VWGH:1998:1997140149.X04`): Die Wohnung, von der aus der Schulweg zählt, »kann [...] auch ein Heim oder Internat sein«.

## Zweifel

* **Knapp höhere Kosten (§ 30c Abs 3):** Liegen die Kosten nur wenig über dem Pauschbetrag, bleibt nach dem Selbstbehalt weniger übrig als die Pauschale. Ob man dann trotzdem bei der Pauschale bleiben kann, indem man die Kosten nicht nachweist, sagt das Gesetz nicht. Der Satz `schulfahrt_kosten_knapp` zeigt nur die Rechnung.

## Nicht modelliert

* @nicht-modelliert 10008220/p30d/abs1: Nur eine Schulfahrtbeihilfe je Kind. `hoehererBetrag` wählt nur zwischen zwei Pauschbeträgen, einen zweiten Antrag für dasselbe Kind prüft es nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 30c Abs 3, 30d, 30e FLAG 1967: Schulfahrtbeihilfe bei höheren Kosten, Verbundausweis und Reststrecken | `schulfahrt_kosten_knapp`, `schulfahrt_reststrecke`

namespace AustrianLawLean.FLAG.SchulfahrtKosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.FLAG.Schulfahrtbeihilfe

/-- § 30c Abs 3 Satz 1: Selbstbehalt in Cent für das Schuljahr, in das der Stichtag fällt: 29,60 Euro ab dem Schuljahr 2026/27, davor 19,60 Euro. `none`: vor dem 1. September 2002, ältere Fassungen nicht gelesen. -/
def selbstbehaltCent (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 9, 1⟩ then none else if Datum.lt stichtag abFassung then some 1960 else some 2960

/-- Wonach sich die Beihilfe für eine Strecke richtet. -/
inductive Bemessung where
  | pauschbetrag
  /-- Nachgewiesene höhere Kosten (§ 30c Abs 3). -/
  | kostenersatz
  /-- Preis des Verbundausweises ohne Eigenanteil (§ 30d Abs 3), weil die Fahrt zum Pauschalpreis möglich ist. -/
  | verbundausweis
  deriving DecidableEq, Repr

/-- §§ 30c Abs 3 Satz 1, 30d Abs 4 Satz 1: Wonach richtet sich die Beihilfe auf dieser Strecke in diesem Monat? Ist die Fahrt zum Pauschalpreis möglich, gibt es weder Pauschbetrag noch Kostenersatz nach § 30c.
    * @key 10008220/p30c/abs3/satz1
    * @key 10008220/p30d/abs4/satz1 -/
def bemessung (pauschalpreisMoeglich nachgewiesen : Bool) (kostenMonat pauschbetrag : Nat) : Bemessung :=
  if pauschalpreisMoeglich then .verbundausweis else if nachgewiesen && decide (pauschbetrag < kostenMonat) then .kostenersatz else .pauschbetrag

/-- § 30c Abs 3: Kostenersatz in Cent für ein Schuljahr. `kosten`: notwendige tarifmäßige Kosten je Monat. `verrechnungstarif`: Obergrenze je Monat. `schonGeleistet`: Eigenanteil, den der Schüler für das Schuljahr schon gezahlt hat. `none`: Stichtag zu früh oder mehr Monate, als § 30d Abs 2 zulässt.
    * @key 10008220/p30c/abs3/satz2 -/
def kostenersatzCent (stichtag : Datum) (praktikum : Bool) (kosten : List Nat) (verrechnungstarif schonGeleistet : Nat) : Option Nat :=
  if monateHoechstens praktikum < kosten.length then none
  else (selbstbehaltCent stichtag).map fun s => (kosten.map (min verrechnungstarif)).sum - (s - schonGeleistet)

/-- § 30d Abs 2 Satz 2 und 3: Kommen in einem Monat zwei Pauschbeträge für dieselbe Art von Fahrt in Frage, gilt nur der höhere.
    * @key 10008220/p30d/abs2/satz2
    * @key 10008220/p30d/abs2/satz3 -/
def hoehererBetrag (a b : Nat) : Nat := max a b

/-- § 30d Abs 3 Satz 3: Jahresbetrag für den Verbundausweis in Cent. Ist der Eigenanteil schon bezahlt, wird er nicht noch einmal abgezogen.
    * @key 10008220/p30d/abs3/satz3 -/
def verbundJahrCent (stichtag : Datum) (preisCent : Nat) (eigenanteilSchonBezahlt : Bool) : Option Nat :=
  if Datum.lt stichtag abFassung then none
  else if eigenanteilSchonBezahlt then some preisCent else verbundHoechstensCent stichtag preisCent

/-- § 30d Abs 4 Satz 2: Aufstockung im Monat für den restlichen Schulweg, den der Fahrausweis nicht abdeckt.
    * @key 10008220/p30d/abs4/satz2 -/
def restSchulwegCent (stichtag : Datum) (restMeter tageProWoche : Nat) : Option Nat :=
  if restMeter ≤ 2000 then some 0 else pauschbetragCent stichtag restMeter tageProWoche

/-- § 30d Abs 4 Satz 3 und 4: Aufstockung im Monat für die restliche Strecke der Heimfahrt.
    * @key 10008220/p30d/abs4/satz3
    * @key 10008220/p30d/abs4/satz4 -/
def restHeimfahrtCent (stichtag : Datum) (restMeter : Nat) : Option Nat :=
  if restMeter ≤ 2000 then some 0 else if restMeter ≤ 10000 then some 500 else zweitunterkunftCent stichtag restMeter

/-- §§ 30a Abs 1, 30b Abs 1 Satz 2 und 3: Gibt es Schulfahrtbeihilfe für die Heimfahrt zwischen Hauptwohnort und Zweitunterkunft? Wie beim Schulweg zählt nur der Teil, der nicht gratis ist. Unter 2 km genügt es bei Behinderung, wenn der Weg ohne Verkehrsmittel nicht zumutbar ist und kein Teil davon gratis ist. `grund`: die übrigen Voraussetzungen, ohne Weg.
    * @key 10008220/p30b/abs1/satz2 -/
def heimfahrtAnspruch (grund notwendigeZweitunterkunft behindertUnzumutbar : Bool) (wegMeter freiMeter : Nat) : Bool :=
  grund && notwendigeZweitunterkunft && (decide (2000 ≤ wegMeter - freiMeter) || (behindertUnzumutbar && decide (freiMeter = 0) && decide (0 < wegMeter)))

/-- Wie die Beihilfe ausgezahlt wird. -/
inductive Auszahlung where
  /-- Einmal, nach dem Unterrichtsjahr. -/
  | einmal
  /-- Monatlich, frühestens ab Beginn des Schuljahres. Das Finanzamt kann das bewilligen. -/
  | monatlichMoeglich
  deriving DecidableEq, Repr

/-- § 30e Abs 1 und 4: Welche Auszahlung ist vorgesehen? Ohne Antrag oder ohne Schulbestätigung keine.
    * @key 10008220/p30e/abs1/satz1
    * @key 10008220/p30e/abs1/satz3
    * @key 10008220/p30e/abs3
    * @key 10008220/p30e/abs4 -/
def auszahlung (antrag schulbestaetigung : Bool) (b : Bemessung) (antragMonatlich : Bool) : Option Auszahlung :=
  if !antrag || !schulbestaetigung then none else if b = .kostenersatz && antragMonatlich then some .monatlichMoeglich else some .einmal

/-! ### Sätze -/

/-- Kostenersatz gibt es nur, wenn höhere Kosten nachgewiesen sind und die Fahrt nicht zum Pauschalpreis möglich ist. -/
theorem schulfahrt_kosten_statt_pauschale :
    bemessung false true 3001 3000 = .kostenersatz ∧ bemessung false true 3000 3000 = .pauschbetrag ∧ bemessung false false 9000 3000 = .pauschbetrag ∧ bemessung true true 9000 3000 = .verbundausweis := by
  decide

/-- Der Selbstbehalt fällt einmal im Schuljahr an. Was schon gezahlt ist, zählt mit, und der Verrechnungstarif begrenzt jeden Monat. Ersetzt werden höchstens zehn Monate, mit Praktikum elf. -/
theorem schulfahrt_selbstbehalt :
    let k := kostenersatzCent ⟨2026, 9, 1⟩
    k false (List.replicate 10 5000) 6000 0 = some 47040 ∧ k false (List.replicate 10 5000) 6000 2960 = some 50000 ∧ k false (List.replicate 10 5000) 6000 1000 = some 48040 ∧
    k false (List.replicate 10 7000) 6000 0 = some 57040 ∧ k false (List.replicate 11 5000) 6000 0 = none ∧ k true (List.replicate 11 5000) 6000 0 = some 52040 := by
  decide

/-- Bis zum Schuljahr 2025/26 beträgt der Selbstbehalt 19,60 Euro, ab 2026/27 29,60 Euro. -/
theorem schulfahrt_selbstbehalt_frueher :
    selbstbehaltCent ⟨2026, 8, 31⟩ = some 1960 ∧ selbstbehaltCent ⟨2026, 9, 1⟩ = some 2960 ∧ selbstbehaltCent ⟨2002, 9, 1⟩ = some 1960 ∧ selbstbehaltCent ⟨2002, 8, 31⟩ = none ∧
    kostenersatzCent ⟨2026, 8, 31⟩ false (List.replicate 10 5000) 6000 0 = some 48040 := by
  decide

/-- Befund: Knapp höhere Kosten bringen im Jahr weniger als die Pauschale. Bei 31 Euro im Monat bleiben 280,40 Euro, die Pauschale von 30 Euro ergibt in zehn Monaten 300 Euro. -/
theorem schulfahrt_kosten_knapp :
    bemessung false true 3100 3000 = .kostenersatz ∧ kostenersatzCent ⟨2026, 9, 1⟩ false (List.replicate 10 3100) 10000 0 = some 28040 ∧
    pauschbetragCent ⟨2026, 9, 1⟩ 8000 5 = some 3000 ∧ monateHoechstens false * 3000 = 30000 := by
  decide

/-- Von zwei Pauschbeträgen im selben Monat gilt der höhere. -/
theorem schulfahrt_hoeherer_betrag : hoehererBetrag 1200 3000 = 3000 ∧ hoehererBetrag 3000 1200 = 3000 := by decide

/-- Der schon bezahlte Eigenanteil wird beim Verbundausweis nicht noch einmal abgezogen. -/
theorem schulfahrt_verbundausweis :
    verbundJahrCent ⟨2026, 9, 1⟩ 9960 false = some 7000 ∧ verbundJahrCent ⟨2026, 9, 1⟩ 9960 true = some 9960 ∧ verbundJahrCent ⟨2026, 8, 31⟩ 9960 true = none := by
  decide

/-- Befund: Neben dem Verbundausweis zählt erst ein Rest von mehr als 2 km. Ohne Ausweis genügen genau 2 km. -/
theorem schulfahrt_reststrecke :
    restSchulwegCent ⟨2026, 9, 1⟩ 2000 5 = some 0 ∧ restSchulwegCent ⟨2026, 9, 1⟩ 2001 5 = some 3000 ∧ restSchulwegCent ⟨2026, 9, 1⟩ 10001 5 = some 4500 ∧ anspruch { musterLage with wegMeter := 2000 } = true ∧
    [2000, 2001, 10000, 10001].map (restHeimfahrtCent ⟨2026, 9, 1⟩) = [some 0, some 500, some 500, some 1900] := by
  decide

/-- Bei einer notwendigen Zweitunterkunft zählt für die Heimfahrt der Teil, der nicht gratis ist, ab 2 km. Bei Behinderung kann auch ein kürzerer Weg genügen. -/
theorem schulfahrt_heimfahrt :
    heimfahrtAnspruch true true false 60000 58000 = true ∧ heimfahrtAnspruch true true false 60000 58001 = false ∧ heimfahrtAnspruch true false true 60000 0 = false ∧ heimfahrtAnspruch false true true 60000 0 = false ∧
    heimfahrtAnspruch true true true 1999 0 = true ∧ heimfahrtAnspruch true true false 1999 0 = false ∧ heimfahrtAnspruch true true true 1999 1 = false ∧ heimfahrtAnspruch true true true 1 0 = true ∧ heimfahrtAnspruch true true true 0 0 = false := by
  decide

/-- Monatlich gibt es nur den Ersatz höherer Kosten, und nur auf eigenen Antrag. -/
theorem schulfahrt_auszahlung :
    auszahlung true true .pauschbetrag true = some .einmal ∧ auszahlung true true .verbundausweis true = some .einmal ∧ auszahlung true true .kostenersatz true = some .monatlichMoeglich ∧ auszahlung true true .kostenersatz false = some .einmal ∧
    auszahlung false true .kostenersatz true = none ∧ auszahlung true false .kostenersatz true = none := by
  decide

/-- Der Antrag für das Schuljahr 2027/28 endet nicht am Samstag, 30. Juni 2029, sondern am Montag danach. -/
theorem schulfahrt_antragsfrist_wochenende : antragsfristEnde {} 2028 = AVG.Fristen.tagNr 2029 7 2 := by decide +kernel

end AustrianLawLean.FLAG.SchulfahrtKosten
