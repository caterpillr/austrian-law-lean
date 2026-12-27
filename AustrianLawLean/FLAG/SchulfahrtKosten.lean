import AustrianLawLean.FLAG.Schulfahrtbeihilfe

/-!
# Schulfahrtbeihilfe: hohe Fahrtkosten, Verbundausweis, Reststrecken (§§ 30c Abs 3, 30d Abs 1 bis 4, 30e FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 30c (`NOR40269648`) und § 30d (`NOR40269649`), beide ab dem Schuljahr 2026/27, § 30e (`NOR40217813`).

* **Teurer als der Pauschbetrag?** Wer das nachweist, bekommt die notwendigen Kosten des öffentlichen Verkehrsmittels, abzüglich 29,60 Euro je Schuljahr.
* **Verbundausweis möglich?** Dann wird höchstens sein Preis ohne die 29,60 Euro ersetzt.
* **Rest des Weges:** Bleibt daneben ein Schulweg von mehr als 2 km, kommt der Pauschbetrag für diesen Rest dazu.
* **Auszahlung** auf Antrag, einmal nach dem Unterrichtsjahr. Nur der Ersatz höherer Kosten kann auf eigenen Antrag monatlich kommen.

Grundanspruch und Pauschbeträge rechnet `FLAG.Schulfahrtbeihilfe`.

## Rechtsprechung

* **VwGH 92/14/0004, 19. 9. 1995** (`ECLI:AT:VWGH:1995:1992140004.X03`): Eine Pauschale gereicht dem Anspruchsberechtigten »in manchen Fällen zum Vorteil, in anderen Fällen wegen höherer Kosten zum Nachteil«.
* **VwGH 97/14/0149, 23. 6. 1998** (`ECLI:AT:VWGH:1998:1997140149.X04`): Die Wohnung, von der aus der Schulweg zählt, »kann [...] auch ein Heim oder Internat sein«.

## Zweifel

* **Knapp höhere Kosten (§ 30c Abs 3):** Liegen die Kosten nur wenig über dem Pauschbetrag, bleibt nach dem Selbstbehalt weniger übrig als die Pauschale. Ob man dann trotzdem bei der Pauschale bleiben kann, indem man die Kosten nicht nachweist, sagt das Gesetz nicht. Der Satz `schulfahrt_kosten_knapp` zeigt nur die Rechnung.
* **Heimfahrt unter 2 km bei Behinderung:** § 30a Abs 1 lässt bei Behinderung auch einen kürzeren Weg gelten. `heimfahrtAnspruch` rechnet diese Ausnahme nicht; bei einer Zweitunterkunft am Schulort kommt sie kaum vor.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 30c Abs 3, 30d, 30e FLAG 1967: Schulfahrtbeihilfe bei höheren Kosten, Verbundausweis und Reststrecken | `schulfahrt_kosten_knapp`, `schulfahrt_reststrecke`

namespace AustrianLawLean.FLAG.SchulfahrtKosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.FLAG.Schulfahrtbeihilfe

/-- Selbstbehalt und Eigenanteil je Schuljahr in Cent. -/
def eigenanteilCent : Nat := 2960

/-- § 30c Abs 3 Satz 1: Zählt in diesem Monat der Kostenersatz statt des Pauschbetrags? Nur bei nachgewiesenen höheren Kosten.
    * @key 10008220/p30c/abs3/satz1 -/
def kostenersatzStattPauschale (nachgewiesen : Bool) (kostenMonat pauschbetrag : Nat) : Bool := nachgewiesen && decide (pauschbetrag < kostenMonat)

/-- § 30c Abs 3: Kostenersatz in Cent für ein Schuljahr. `kosten`: notwendige tarifmäßige Kosten je Monat. `verrechnungstarif`: Obergrenze je Monat. `schonGeleistet`: Eigenanteil, den der Schüler für das Schuljahr schon gezahlt hat.
    * @key 10008220/p30c/abs3/satz2 -/
def kostenersatzCent (kosten : List Nat) (verrechnungstarif schonGeleistet : Nat) : Nat :=
  (kosten.map (min verrechnungstarif)).sum - (eigenanteilCent - schonGeleistet)

/-- § 30d Abs 1, Abs 2 Satz 2 und 3: Kommen in einem Monat zwei Pauschbeträge für dieselbe Art von Fahrt in Frage, gilt nur der höhere.
    * @key 10008220/p30d/abs1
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

/-- §§ 30a Abs 1, 30b Abs 1 Satz 2 und 3: Gibt es Schulfahrtbeihilfe für die Heimfahrt zwischen Hauptwohnort und Zweitunterkunft? Wie beim Schulweg zählt nur der Teil, der nicht gratis ist. `grund`: die übrigen Voraussetzungen, ohne Weg.
    * @key 10008220/p30b/abs1/satz2 -/
def heimfahrtAnspruch (grund notwendigeZweitunterkunft : Bool) (wegMeter freiMeter : Nat) : Bool :=
  grund && notwendigeZweitunterkunft && decide (2000 ≤ wegMeter - freiMeter)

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
def auszahlung (antrag schulbestaetigung kostenersatz antragMonatlich : Bool) : Option Auszahlung :=
  if !antrag || !schulbestaetigung then none else if kostenersatz && antragMonatlich then some .monatlichMoeglich else some .einmal

/-! ### Sätze -/

/-- Kostenersatz gibt es nur, wenn höhere Kosten nachgewiesen sind. -/
theorem schulfahrt_kosten_statt_pauschale :
    kostenersatzStattPauschale true 3001 3000 = true ∧ kostenersatzStattPauschale true 3000 3000 = false ∧ kostenersatzStattPauschale false 9000 3000 = false := by
  decide

/-- Der Selbstbehalt fällt einmal im Schuljahr an. Was schon gezahlt ist, zählt mit, und der Verrechnungstarif begrenzt jeden Monat. -/
theorem schulfahrt_selbstbehalt :
    kostenersatzCent (List.replicate 10 5000) 6000 0 = 47040 ∧ kostenersatzCent (List.replicate 10 5000) 6000 2960 = 50000 ∧ kostenersatzCent (List.replicate 10 5000) 6000 1000 = 48040 ∧
    kostenersatzCent (List.replicate 10 7000) 6000 0 = 57040 := by
  decide

/-- Befund: Knapp höhere Kosten bringen im Jahr weniger als die Pauschale. Bei 31 Euro im Monat bleiben 280,40 Euro, die Pauschale von 30 Euro ergibt in zehn Monaten 300 Euro. -/
theorem schulfahrt_kosten_knapp :
    kostenersatzStattPauschale true 3100 3000 = true ∧ kostenersatzCent (List.replicate 10 3100) 10000 0 = 28040 ∧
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

/-- Bei einer notwendigen Zweitunterkunft zählt für die Heimfahrt der Teil, der nicht gratis ist, ab 2 km. -/
theorem schulfahrt_heimfahrt :
    heimfahrtAnspruch true true 60000 58000 = true ∧ heimfahrtAnspruch true true 60000 58001 = false ∧ heimfahrtAnspruch true false 60000 0 = false ∧ heimfahrtAnspruch false true 60000 0 = false := by
  decide

/-- Monatlich gibt es nur den Ersatz höherer Kosten, und nur auf eigenen Antrag. -/
theorem schulfahrt_auszahlung :
    auszahlung true true false true = some .einmal ∧ auszahlung true true true true = some .monatlichMoeglich ∧ auszahlung true true true false = some .einmal ∧
    auszahlung false true true true = none ∧ auszahlung true false true true = none := by
  decide

end AustrianLawLean.FLAG.SchulfahrtKosten
