import AustrianLawLean.FSG.Entziehung

/-!
# Alkohol am Steuer (StVO §§ 5, 99; FSG §§ 4, 14, 20, 26, 37a)

Fassung: RIS, geltende Fassung am 4. Dezember 2026.
* StVO 1960 § 5 (`NOR40276965`), § 99 (`NOR40280099`)
* FSG § 4 (`NOR40277333`), § 14 (`NOR40277402`), § 20 (`NOR40277410`), § 26 (`NOR40277412`),
  § 37a (`NOR40108946`), § 7 (`NOR40236370`)

Zitate:
* **StVO § 5 Abs 1:** „Wer sich in einem durch Alkohol oder Suchtgift beeinträchtigten Zustand
  befindet, darf ein Fahrzeug weder lenken noch in Betrieb nehmen. Bei einem Alkoholgehalt des
  Blutes von 0,8 g/l (0,8 Promille) oder darüber oder bei einem Alkoholgehalt der Atemluft von
  0,4 mg/l oder darüber gilt der Zustand einer Person jedenfalls als von Alkohol beeinträchtigt.“
* **StVO § 99 Abs 1 lit a:** Geldstrafe „von 1600 Euro bis 5900 Euro“ für den, der „ein Fahrzeug
  lenkt oder in Betrieb nimmt, obwohl der Alkoholgehalt seines Blutes 1,6 g/l (1,6 Promille) oder
  mehr oder der Alkoholgehalt seiner Atemluft 0,8 mg/l oder mehr beträgt“.
* **StVO § 99 Abs 1a:** Geldstrafe „von 1200 Euro bis 4400 Euro“, wenn der Alkoholgehalt „seines
  Blutes 1,2 g/l (1,2 Promille) oder mehr, aber weniger als 1,6 g/l (1,6 Promille) oder der
  Alkoholgehalt seiner Atemluft 0,6 mg/l oder mehr, aber weniger als 0,8 mg/l beträgt“.
* **StVO § 99 Abs 1b:** Geldstrafe „von 800 Euro bis 3700 Euro“ für den, der „in einem durch
  Alkohol oder Suchtgift beeinträchtigten Zustand ein Fahrzeug lenkt oder in Betrieb nimmt“.
* **FSG § 14 Abs 8:** „Ein Kraftfahrzeug darf nur in Betrieb genommen oder gelenkt werden, wenn
  beim Lenker der Alkoholgehalt des Blutes weniger als 0,5 g/l (0,5 Promille) oder der
  Alkoholgehalt der Atemluft weniger als 0,25 mg/l beträgt. Bestimmungen, die für den betreffenden
  Lenker geringere Alkoholgrenzwerte festsetzen, bleiben unberührt.“
* **FSG § 37a:** Wer entgegen § 14 Abs 8 ein Kraftfahrzeug in Betrieb nimmt oder lenkt, ist,
  „sofern nicht auch ein Verstoß gegen § 99 Abs. 1 bis 1b StVO 1960 vorliegt, mit einer Geldstrafe
  von 300 Euro bis 3700 Euro“ zu bestrafen.
* **FSG § 4 Abs 7:** „Während der Probezeit darf der Lenker ein Kraftfahrzeug nur in Betrieb nehmen
  und lenken, wenn der Alkoholgehalt des Blutes nicht mehr als 0,1 g/l (0,1 Promille) oder der
  Alkoholgehalt der Atemluft nicht mehr als 0,05 mg/l beträgt. […] Verstöße gegen diese
  Bestimmungen sind nur mit der Anordnung einer Nachschulung (Abs. 3) zu ahnden, sofern nicht auch
  ein Verstoß gegen die StVO 1960 oder § 14 Abs. 8 vorliegt.“
* **FSG § 20 Abs 4:** „Fahrzeuge der Klasse C und D dürfen nur von einem Lenker in Betrieb genommen
  und gelenkt werden, bei dem der Alkoholgehalt des Blutes nicht mehr als 0,1 g/l (0,1 Promille)
  oder der Alkoholgehalt der Atemluft nicht mehr als 0,05 mg/l beträgt.“
* **FSG § 26 Abs 1 und 2** (Entziehung, Auszug): erstmalige Übertretung nach § 99 Abs 1b StVO: „für
  die Dauer von einem Monat“ (außer Klasse C oder D und außer nach früherer Übertretung nach § 7
  Abs 3 Z 1 und 2), mindestens drei Monate bei zusätzlicher Übertretung nach § 7 Abs 3 Z 4 bis 6 oder
  verschuldetem Verkehrsunfall, mindestens sechs Monate bei Übertretung nach § 7 Abs 3 Z 3;
  § 99 Abs 1 erstmalig mindestens sechs, § 99 Abs 1a erstmalig mindestens vier Monate; Wiederholung
  binnen fünf Jahren: Abs 1 nach Abs 1 mindestens zwölf, Abs 1a oder 1b nach Abs 1 mindestens acht,
  Abs 1 nach Abs 1a mindestens zehn, Abs 1a nach Abs 1a mindestens acht, Abs 1b nach Abs 1a
  mindestens sechs Monate (Z 1 bis 7). § 26 Abs 5: „Eine Übertretung gemäß Abs. 1 oder 2 gilt als
  erstmalig, wenn eine vorher begangene Übertretung der gleichen Art zum Zeitpunkt der Begehung
  bereits länger als fünf Jahre zurückliegt.“
* **FSG § 26 Abs 2a:** „Im Falle der erstmaligen Begehung einer in § 7 Abs. 3 Z 3 genannten
  Übertretung hat die Entziehungsdauer mindestens sechs Monate zu betragen, sofern nicht gemäß Abs. 2
  eine längere Entziehungsdauer auszusprechen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Wie aus der gesetzlichen Dauer des § 26 die ausgesprochene Dauer wird (VwGH Ra 2025/11/0054,
  `ECLI:AT:VWGH:2026:RA2025110054.L01`, und Ra 2025/11/0097, `ECLI:AT:VWGH:2026:RA2025110097.L02`),
  steht in `FSG/Entziehung.lean`.
* Verweigerung der Untersuchung, Entziehung bei Geschwindigkeit nach § 26 Abs 3 erst nach dem Strafbescheid
  erster Instanz, Fristen nach Tattagen: `FSG/Entziehungsdauer26.lean`.

## Befunde

* **Umrechnungsfaktor 2 in allen fünf Grenzwerten (`blutwert_ist_doppelter_atemluftwert`):**
  0,1 ‰ ↔ 0,05 mg/l, 0,5 ‰ ↔ 0,25 mg/l, 0,8 ‰ ↔ 0,4 mg/l, 1,2 ‰ ↔ 0,6 mg/l, 1,6 ‰ ↔ 0,8 mg/l.
* **Fahrrad gegen Auto zwischen 0,5 und 0,8 ‰ (`rad_und_auto_bei_0_6_promille`):** § 14 Abs 8 FSG
  gilt nur für **Kraftfahrzeuge**, § 5 und § 99 StVO für jedes **Fahrzeug**. Mit 0,6 ‰ (und ohne
  sonstige Beeinträchtigung) begeht der Autofahrer eine Übertretung nach § 37a FSG, der Radfahrer
  keine der hier modellierten.
* **Die Stufen sind monoton (`hoeherer_wert_nie_mildere_stufe`):** Ein höherer Blutalkoholwert führt
  bei sonst gleichen Umständen nie zu einer milderen Stufe.
* **Strafrahmen gestaffelt (`strafrahmen_gestaffelt`):** Untergrenzen 300 < 800 < 1200 < 1600 Euro,
  Obergrenzen 3700 = 3700 < 4400 < 5900 Euro. § 37a FSG und § 99 Abs 1b StVO haben dieselbe
  Obergrenze.
* **Mehr als 0,1 ‰ in der Probezeit ist „nur“ Nachschulung (`probezeit_0_3_promille`):** Mit 0,3 ‰
  (ohne Beeinträchtigung) wird ein Probeführerscheinbesitzer nach § 4 Abs 7 Satz 3 FSG nicht
  bestraft, sondern zur Nachschulung geschickt; ab 0,5 ‰ kommt die Geldstrafe nach § 37a FSG dazu.
  Genau 0,1 ‰ ist noch kein Verstoß („nicht mehr als 0,1 g/l“).
* **Wiederholung verschärft (`wiederholung_nie_kuerzer`):** Mit einer Vortat nach § 99 Abs 1 bis 1b
  StVO innerhalb von fünf Jahren ist die Mindestdauer der Entziehung nach § 26 FSG nie kürzer als
  beim ersten Mal (für dieselbe neue Tat und dieselben Begleitumstände). Gilt nur, soweit beide Fälle
  in § 26 geregelt sind.

**Annahmen:** (1) Zwischen § 99 Abs 1, 1a und 1b StVO verdrängt im Modell die jeweils höhere Stufe
die niedrigere (Spezialität); der Wortlaut von Abs 1b erfasst jede Beeinträchtigung. (2) Gemessen
wird entweder der Blut- oder der Atemluftwert; das Modell nimmt **eine** Messung entgegen.

## Nicht modelliert

* Beeinträchtigung durch **Suchtgift** und die Untersuchungspflichten nach § 5 Abs 2 bis 12 StVO,
  wann eine Untersuchung geduldet werden muss (§ 5 StVO; siehe `StVO.AlkoholKontrolle`), der Versuch (§ 99 Abs 5 StVO; siehe `StVO.Strafkatalog`).
* Die 0,1-‰-Grenze des § 6 Abs 3 FSG für Ausbildungsfahrten und für Inhaber der Klasse F bis zum 20. Geburtstag kennt `stufe` nicht; sie rechnet `FSG/Mindestalter6` (`verletztAlkoholGrenze`).
* Ob jemand **unter 0,8 ‰ beeinträchtigt** ist (§ 5 Abs 1 Satz 1 StVO), ist Wertung und ein
  Parameter (`sonstBeeintraechtigt`).
* Verhältnis zwischen Atemluft- und Blutwert, wenn beide gemessen wurden.
* Die Strafe für Verstöße gegen § 20 Abs 4 FSG (§ 37 FSG, siehe `FSG/Strafen37`), das
  Alkoholverbot während der Fahrt (§ 4 Abs 7 Satz 2 FSG), Strafbemessung im Rahmen,
  Ersatzfreiheitsstrafen, Vormerkung (siehe `FSG/Vormerksystem.lean`), gerichtliche Strafbarkeit
  (§ 99 Abs 6 lit c StVO, §§ 81, 89 StGB; siehe `StGB/FahrlaessigeToetung.lean` und `StGB/Verkehrsunfall.lean`
  mit der Mindestentziehung nach § 26 Abs 2 FSG auch ohne Verwaltungsübertretung, VwGH Ra 2019/11/0061) und
  zivilrechtliche Folgen (§ 5 Abs 1a StVO).
* Die Entziehung außerhalb des § 26 FSG (§§ 24, 25 FSG, siehe `FSG/Massnahmen24` und `FSG/EntziehungEnde27`)
  und die Verlängerung nach § 25 Abs 3 Satz 2 FSG (Vormerkungen; sie rechnet `FSG/EntziehungEnde27.verlaengerungWochen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 99 Abs 1–1b StVO, §§ 4 Abs 7, 14 Abs 8, 20 Abs 4, 26 Abs 1, 2, 2a, 5, 37a FSG | `blutwert_ist_doppelter_atemluftwert`, `rad_und_auto_bei_0_6_promille`, `hoeherer_wert_nie_mildere_stufe`, `probezeit_0_3_promille`, `wiederholung_nie_kuerzer`

namespace AustrianLawLean.StVO.Alkohol

open FSG.Entziehung

/-! ## Messung und Grenzwerte -/

/-- Ein Messergebnis: Blutalkohol in Hundertstel Promille (0,01 g/l) oder Atemalkohol in Hundertstel
    mg/l. Beispiel: 0,5 ‰ ist `.blut 50`, 0,25 mg/l ist `.atemluft 25`. -/
inductive Messung where
  | blut (hundertstelPromille : Nat)
  | atemluft (hundertstelMgProLiter : Nat)
  deriving DecidableEq, Repr

/-- Die fünf gesetzlichen Grenzwerte. -/
inductive Grenzwert where
  /-- 0,1 ‰ bzw. 0,05 mg/l (§ 4 Abs 7, § 20 Abs 4 FSG). -/
  | nullKommaEins
  /-- 0,5 ‰ bzw. 0,25 mg/l (§ 14 Abs 8 FSG). -/
  | nullKommaFuenf
  /-- 0,8 ‰ bzw. 0,4 mg/l (§ 5 Abs 1 StVO). -/
  | nullKommaAcht
  /-- 1,2 ‰ bzw. 0,6 mg/l (§ 99 Abs 1a StVO). -/
  | einsKommaZwei
  /-- 1,6 ‰ bzw. 0,8 mg/l (§ 99 Abs 1 lit a StVO). -/
  | einsKommaSechs
  deriving DecidableEq, Repr

/-- Grenzwert im Blut in Hundertstel Promille. -/
def Grenzwert.blut : Grenzwert → Nat
  | .nullKommaEins => 10
  | .nullKommaFuenf => 50
  | .nullKommaAcht => 80
  | .einsKommaZwei => 120
  | .einsKommaSechs => 160

/-- Grenzwert in der Atemluft in Hundertstel mg/l. -/
def Grenzwert.atemluft : Grenzwert → Nat
  | .nullKommaEins => 5
  | .nullKommaFuenf => 25
  | .nullKommaAcht => 40
  | .einsKommaZwei => 60
  | .einsKommaSechs => 80

/-- Befund: In allen fünf Grenzwerten ist der Blutwert (‰) genau das Doppelte des
    Atemluftwerts (mg/l). -/
theorem blutwert_ist_doppelter_atemluftwert (g : Grenzwert) : g.blut = 2 * g.atemluft := by
  cases g <;> rfl

/-- „… oder mehr“ / „… oder darüber“: Die Messung erreicht den Grenzwert. -/
def erreicht (m : Messung) (g : Grenzwert) : Bool :=
  match m with
  | .blut w => g.blut ≤ w
  | .atemluft w => g.atemluft ≤ w

/-- „nicht mehr als …“ verletzt: Die Messung übersteigt den Grenzwert (§ 4 Abs 7, § 20 Abs 4 FSG). -/
def uebersteigt (m : Messung) (g : Grenzwert) : Bool :=
  match m with
  | .blut w => g.blut < w
  | .atemluft w => g.atemluft < w

/-! ## Lenker und Stufe -/

/-- Art des gelenkten Fahrzeugs: § 5 und § 99 StVO gelten für jedes Fahrzeug, § 4 Abs 7, § 14
    Abs 8 und § 20 Abs 4 FSG nur für Kraftfahrzeuge. -/
inductive Fahrzeugart where
  | kraftfahrzeug
  /-- Etwa ein Fahrrad. -/
  | sonstigesFahrzeug
  deriving DecidableEq, Repr

/-- Die Umstände beim Lenken, soweit sie für die Grenzwerte zählen. -/
structure Lenker where
  fahrzeug : Fahrzeugart := .kraftfahrzeug
  /-- § 4 Abs 7 FSG: Lenker in der Probezeit. -/
  probezeit : Bool := false
  /-- § 20 Abs 4 FSG: Das gelenkte Fahrzeug gehört zur Klasse C oder D. -/
  fahrzeugKlasseCoderD : Bool := false
  /-- § 5 Abs 1 Satz 1 StVO: Beeinträchtigung durch Alkohol auch unter 0,8 ‰ (Wertung, Parameter). -/
  sonstBeeintraechtigt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Alkoholprüfung, von mild zu streng. -/
inductive Stufe where
  | keinVerstoss
  /-- Mehr als 0,1 ‰ in der Probezeit (§ 4 Abs 7 FSG) oder mit Klasse C oder D (§ 20 Abs 4 FSG). -/
  | nullKommaEinsUeberschritten
  /-- § 14 Abs 8 FSG verletzt, aber keine Übertretung nach § 99 Abs 1 bis 1b StVO (§ 37a FSG). -/
  | fsg14Abs8
  /-- § 99 Abs 1b StVO: beeinträchtigt (jedenfalls ab 0,8 ‰). -/
  | stvo99Abs1b
  /-- § 99 Abs 1a StVO: 1,2 bis unter 1,6 ‰. -/
  | stvo99Abs1a
  /-- § 99 Abs 1 lit a StVO: 1,6 ‰ oder mehr. -/
  | stvo99Abs1
  deriving DecidableEq, Repr

/-- Rang einer Stufe, zum Vergleichen. -/
def Stufe.rang : Stufe → Nat
  | .keinVerstoss => 0
  | .nullKommaEinsUeberschritten => 1
  | .fsg14Abs8 => 2
  | .stvo99Abs1b => 3
  | .stvo99Abs1a => 4
  | .stvo99Abs1 => 5

/-- Gilt für den Lenker die 0,1-‰-Grenze (§ 4 Abs 7 oder § 20 Abs 4 FSG)? -/
def Lenker.nullKommaEinsGrenze (l : Lenker) : Bool :=
  l.fahrzeug == .kraftfahrzeug && (l.probezeit || l.fahrzeugKlasseCoderD)

/-- Stufe aus den einzelnen Schwellenvergleichen, von oben nach unten geprüft (höhere Stufe
    verdrängt niedrigere, siehe Annahmen im Dateikopf). -/
def stufeAus (ab160 ab120 ab80 beeintraechtigt kfz ab50 grenze01 ueber01 : Bool) : Stufe :=
  if ab160 then .stvo99Abs1
  else if ab120 then .stvo99Abs1a
  else if ab80 || beeintraechtigt then .stvo99Abs1b
  else if kfz && ab50 then .fsg14Abs8
  else if grenze01 && ueber01 then .nullKommaEinsUeberschritten
  else .keinVerstoss

/-- Stufe nach § 5 Abs 1, § 99 Abs 1 bis 1b StVO, § 14 Abs 8, § 37a, § 4 Abs 7 und § 20 Abs 4 FSG. -/
def stufe (l : Lenker) (m : Messung) : Stufe :=
  stufeAus (erreicht m .einsKommaSechs) (erreicht m .einsKommaZwei) (erreicht m .nullKommaAcht)
    l.sonstBeeintraechtigt (l.fahrzeug == .kraftfahrzeug) (erreicht m .nullKommaFuenf)
    l.nullKommaEinsGrenze (uebersteigt m .nullKommaEins)

/-- Wird eine Nachschulung nach § 4 Abs 3 FSG wegen eines Verstoßes gegen § 4 Abs 7 FSG angeordnet?
    Das gilt neben jeder Strafe; „nur“ Nachschulung ist es, wenn sonst kein Verstoß vorliegt. -/
def nachschulungWegen4Abs7 (l : Lenker) (m : Messung) : Bool :=
  l.fahrzeug == .kraftfahrzeug && l.probezeit && uebersteigt m .nullKommaEins

/-- Strafrahmen in Euro (Unter- und Obergrenze). -/
structure Strafrahmen where
  mindestEuro : Nat
  hoechstEuro : Nat
  deriving DecidableEq, Repr

/-- Rechtsfolge auf der Strafseite. -/
inductive Sanktion where
  | keine
  | geldstrafe (r : Strafrahmen)
  /-- § 4 Abs 7 Satz 3 FSG: nur Anordnung einer Nachschulung. -/
  | nurNachschulung
  /-- Verstoß gegen § 20 Abs 4 FSG: Strafe nach § 37 FSG (`FSG/Strafen37`). -/
  | nachParagraf37
  deriving DecidableEq, Repr

/-- Strafrahmen nach § 99 Abs 1, 1a, 1b StVO und § 37a FSG.
@key 10012723/p37a/t1/satz1
@nicht-modelliert 10012723/p37a/t1/satz2: Strafbemessung nach Grad und Häufigkeit, eine Wertung der Behörde. -/
def sanktion (l : Lenker) (m : Messung) : Sanktion :=
  match stufe l m with
  | .stvo99Abs1 => .geldstrafe ⟨1600, 5900⟩
  | .stvo99Abs1a => .geldstrafe ⟨1200, 4400⟩
  | .stvo99Abs1b => .geldstrafe ⟨800, 3700⟩
  | .fsg14Abs8 => .geldstrafe ⟨300, 3700⟩
  | .nullKommaEinsUeberschritten => if l.probezeit then .nurNachschulung else .nachParagraf37
  | .keinVerstoss => .keine

/-- § 99 Abs 1 lit b und c StVO: Strafe für den, der eine Untersuchung der Atemluft, das Vorführen, die ärztliche Untersuchung oder
    die Blutabnahme verweigert, obwohl er sie nach § 5 StVO dulden muss (`mussDulden`). Der Rahmen ist derselbe wie ab 1,6 ‰ (lit a). -/
def strafeVerweigerung (mussDulden : Bool) : Sanktion := if mussDulden then .geldstrafe ⟨1600, 5900⟩ else .keine

/-- Befund: Wer den Alkomattest verweigert, für den gilt derselbe Strafrahmen wie für einen Lenker mit 1,6 ‰, nicht der mildere ab 1,2 ‰. -/
theorem verweigerung_wie_1_6_promille :
    strafeVerweigerung true = sanktion {} (.blut 160) ∧ strafeVerweigerung true ≠ sanktion {} (.blut 159) ∧ strafeVerweigerung false = .keine := by
  decide

/-- Befund: Die Strafrahmen sind gestaffelt; § 37a FSG und § 99 Abs 1b StVO haben dieselbe
    Obergrenze. -/
theorem strafrahmen_gestaffelt :
    (300 < 800 ∧ 800 < 1200 ∧ 1200 < 1600) ∧ (3700 = 3700 ∧ 3700 < 4400 ∧ 4400 < 5900) ∧
    sanktion {} (.blut 60) = .geldstrafe ⟨300, 3700⟩ ∧
    sanktion {} (.blut 90) = .geldstrafe ⟨800, 3700⟩ ∧
    sanktion {} (.blut 130) = .geldstrafe ⟨1200, 4400⟩ ∧
    sanktion {} (.atemluft 80) = .geldstrafe ⟨1600, 5900⟩ := by
  decide

/-- Befund: Mit 0,6 ‰ und ohne sonstige Beeinträchtigung begeht der Autofahrer eine Übertretung nach
    § 14 Abs 8 und § 37a FSG, der Radfahrer keine der modellierten Übertretungen. Ab 0,8 ‰ sind
    beide gleich. -/
theorem rad_und_auto_bei_0_6_promille :
    stufe {} (.blut 60) = .fsg14Abs8 ∧
    stufe { fahrzeug := .sonstigesFahrzeug } (.blut 60) = .keinVerstoss ∧
    stufe {} (.blut 80) = .stvo99Abs1b ∧
    stufe { fahrzeug := .sonstigesFahrzeug } (.blut 80) = .stvo99Abs1b := by
  decide

/-- Allgemein: Wer kein Kraftfahrzeug lenkt, nicht sonst beeinträchtigt ist und unter 0,8 ‰ bleibt,
    verletzt keine der modellierten Bestimmungen. -/
theorem kein_kfz_unter_0_8_kein_verstoss (l : Lenker) (w : Nat)
    (hf : l.fahrzeug = .sonstigesFahrzeug) (hb : l.sonstBeeintraechtigt = false) (hw : w < 80) :
    stufe l (.blut w) = .keinVerstoss := by
  have h1 : ¬ (160 ≤ w) := by omega
  have h2 : ¬ (120 ≤ w) := by omega
  have h3 : ¬ (80 ≤ w) := by omega
  simp [stufe, stufeAus, erreicht, Grenzwert.blut, hf, hb, h1, h2, h3, Lenker.nullKommaEinsGrenze]

/-- Befund: In der Probezeit führen 0,3 ‰ (ohne Beeinträchtigung) nur zur Nachschulung; mit 0,6 ‰
    kommt die Geldstrafe nach § 37a FSG dazu, die Nachschulung bleibt. -/
theorem probezeit_0_3_promille :
    sanktion { probezeit := true } (.blut 30) = .nurNachschulung ∧
    nachschulungWegen4Abs7 { probezeit := true } (.blut 30) = true ∧
    sanktion { probezeit := true } (.blut 60) = .geldstrafe ⟨300, 3700⟩ ∧
    nachschulungWegen4Abs7 { probezeit := true } (.blut 60) = true ∧
    stufe { probezeit := true } (.blut 10) = .keinVerstoss := by
  decide

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Werden Schwellen nur zusätzlich erreicht, sinkt der Rang nie (er steigt oder bleibt
    gleich). -/
private theorem stufeAus_monoton : ∀ a b c d e a' b' c' d' e' s k g : Bool,
    (a = true → a' = true) → (b = true → b' = true) → (c = true → c' = true) →
    (d = true → d' = true) → (e = true → e' = true) →
    (stufeAus a b c s k d g e).rang ≤ (stufeAus a' b' c' s k d' g e').rang := by
  decide

/-- Befund: Ein höherer Blutalkoholwert führt bei sonst gleichen Umständen nie zu einer milderen
    Stufe. -/
theorem hoeherer_wert_nie_mildere_stufe (l : Lenker) (w₁ w₂ : Nat) (h : w₁ ≤ w₂) :
    (stufe l (.blut w₁)).rang ≤ (stufe l (.blut w₂)).rang := by
  unfold stufe
  apply stufeAus_monoton <;> intro hx <;> simp [erreicht, uebersteigt, Grenzwert.blut] at hx ⊢ <;>
    exact decide_eq_true (by have := of_decide_eq_true hx; omega)

/-! ## Entziehung der Lenkberechtigung (§ 26 Abs 1, 2, 2a und 5 FSG) -/

/-- Alkoholdelikte nach § 99 Abs 1 bis 1b StVO (bestimmte Tatsachen nach § 7 Abs 3 Z 1 FSG). -/
inductive Delikt where
  | abs1b
  | abs1a
  | abs1
  deriving DecidableEq, Repr

/-- Das Delikt zu einer Stufe, falls es eines nach § 99 Abs 1 bis 1b StVO ist. -/
def Stufe.delikt? : Stufe → Option Delikt
  | .stvo99Abs1 => some .abs1
  | .stvo99Abs1a => some .abs1a
  | .stvo99Abs1b => some .abs1b
  | _ => none

/-- Vorgeschichte des Lenkers. -/
structure Vorgeschichte where
  /-- Alle früheren Delikte nach § 99 Abs 1 bis 1b StVO, die innerhalb von fünf Jahren vor der neuen
      Tat begangen wurden (§ 26 Abs 2 „innerhalb von fünf Jahren“, Abs 5); leer, wenn es keine gibt.
      Welche das sind, rechnet `FSG.Entziehungsdauer26` aus den Tattagen. -/
  fruehereDelikteBinnenFuenfJahren : List Delikt := []
  /-- § 26 Abs 1: Zuvor wurde eine andere Übertretung nach § 7 Abs 3 Z 1 und 2 FSG begangen. Der
      Wortlaut nennt keine Frist, daher ein eigener Parameter. -/
  fruehereUebertretungZ1oderZ2 : Bool := false
  deriving DecidableEq, Repr

/-- Begleitumstände der neuen Tat. -/
structure Begleitumstaende where
  /-- § 26 Abs 1: Lenker eines Kraftfahrzeugs der Klasse C oder D. -/
  lenkerKlasseCoderD : Bool := false
  /-- § 26 Abs 1 Z 1: auch eine Übertretung nach § 7 Abs 3 Z 4 bis 6 FSG. -/
  auchZ4bisZ6 : Bool := false
  /-- § 26 Abs 1 Z 2: Verkehrsunfall verschuldet. -/
  unfallVerschuldet : Bool := false
  /-- § 26 Abs 1 Satz 3, Abs 2a: auch eine Übertretung nach § 7 Abs 3 Z 3 FSG. -/
  auchZ3 : Bool := false
  /-- § 26 Abs 2a: Die Übertretung nach § 7 Abs 3 Z 3 ist erstmalig (sonst gilt Abs 2a nicht). -/
  z3Erstmalig : Bool := true
  deriving DecidableEq, Repr

/-- § 26 Abs 2a neben Abs 2: mindestens sechs Monate bei erstmaliger Z-3-Übertretung, „sofern nicht
    gemäß Abs. 2 eine längere Entziehungsdauer auszusprechen ist“. -/
def mitAbs2a (b : Begleitumstaende) (n : Nat) : EntziehungsDauer :=
  if b.auchZ3 && b.z3Erstmalig then .mindestens (max n 6) else .mindestens n

/-- Abs 2a in den Fällen, für die § 26 Abs 1 nichts anordnet: Bei erstmaliger Z-3-Übertretung gelten
    auch dort mindestens sechs Monate. -/
def nurAbs2a (b : Begleitumstaende) : EntziehungsDauer :=
  if b.auchZ3 && b.z3Erstmalig then .mindestens 6 else .nichtIn26Geregelt

/-- Gesetzliche Entziehungsdauer nach § 26 Abs 1, 2, 2a und 5 FSG für ein Alkoholdelikt, begangen
    beim Lenken oder Inbetriebnehmen eines **Kraftfahrzeugs** (für andere Fahrzeuge siehe
    `entziehungsdauerNachStufe`). Setzt die geltende Fassung des § 26 voraus (ab 1. September 2026; einen
    Tag nimmt die Funktion nicht). Liegen mehrere Vortaten vor, gilt die längste Mindestdauer, die eine
    von ihnen auslöst. `.abs1` steht auch für die Verweigerung (§ 99 Abs 1 lit b und c StVO).
@key 10012723/p26/abs1/satz1
@key 10012723/p26/abs1/satz2
@key 10012723/p26/abs1/z1
@key 10012723/p26/abs1/z2
@key 10012723/p26/abs1/s1/satz1
@key 10012723/p26/abs1/s1/satz2
@key 10012723/p26/abs2/satz1
@key 10012723/p26/abs2/z1
@key 10012723/p26/abs2/z2
@key 10012723/p26/abs2/z3
@key 10012723/p26/abs2/z4
@key 10012723/p26/abs2/z5
@key 10012723/p26/abs2/z6
@key 10012723/p26/abs2/z7/satz1
@key 10012723/p26/abs2a/satz1 -/
def entziehungsdauer (jetzt : Delikt) (v : Vorgeschichte) (b : Begleitumstaende) :
    EntziehungsDauer :=
  let frueher1 := v.fruehereDelikteBinnenFuenfJahren.contains .abs1
  let frueher1a := v.fruehereDelikteBinnenFuenfJahren.contains .abs1a
  let frueher1b := v.fruehereDelikteBinnenFuenfJahren.contains .abs1b
  match jetzt with
  -- Abs 2 Z 1, Z 2 und Z 5 (eine Vortat nach Abs 1b ist nicht „der gleichen Art“)
  | .abs1 => mitAbs2a b (if frueher1 then 12 else if frueher1a then 10 else 6)
  -- Abs 2 Z 3, Z 4 und Z 6
  | .abs1a => mitAbs2a b (if frueher1 || frueher1a then 8 else 4)
  | .abs1b =>
    -- Abs 2 Z 3 und Z 7
    if frueher1 then mitAbs2a b 8
    else if frueher1a then mitAbs2a b 6
    -- Abs 1b nach Abs 1b binnen fünf Jahren: in § 26 nur über Abs 2a geregelt
    else if frueher1b then nurAbs2a b
    -- Abs 1: erstmalig Abs 1b
    else if b.lenkerKlasseCoderD || v.fruehereUebertretungZ1oderZ2 then nurAbs2a b
    else if b.auchZ3 then .mindestens 6
    else if b.auchZ4bisZ6 || b.unfallVerschuldet then .mindestens 3
    else .fix 1

/-- § 26 Abs 1 und 2 gelten nur „beim Lenken oder Inbetriebnehmen eines Kraftfahrzeuges“: Aus
    Fahrzeugart und Messwert gerechnet. Für ein anderes Fahrzeug (etwa ein Fahrrad) und ohne Delikt
    nach § 99 Abs 1 bis 1b StVO regelt § 26 keine Dauer; ob die Verkehrszuverlässigkeit sonst
    wegfällt (§ 7 FSG), sagt das Ergebnis nicht. -/
def entziehungsdauerNachStufe (l : Lenker) (m : Messung) (v : Vorgeschichte)
    (b : Begleitumstaende) : EntziehungsDauer :=
  match (stufe l m).delikt? with
  | some d => if l.fahrzeug = .kraftfahrzeug then entziehungsdauer d v b else .nichtIn26Geregelt
  | none => .nichtIn26Geregelt

/-- Beispiele: erstmalig 0,9 ‰ ohne Begleitumstände ein Monat fix; erstmalig 1,7 ‰ mindestens sechs
    Monate; 1,7 ‰ zum zweiten Mal binnen fünf Jahren mindestens zwölf Monate; als Lkw-Lenker
    (Klasse C) mit 0,9 ‰ greift § 26 Abs 1 nicht. -/
example :
    entziehungsdauer .abs1b {} {} = .fix 1 ∧
    entziehungsdauer .abs1 {} {} = .mindestens 6 ∧
    entziehungsdauer .abs1 { fruehereDelikteBinnenFuenfJahren := [.abs1] } {} = .mindestens 12 ∧
    entziehungsdauer .abs1b {} { lenkerKlasseCoderD := true } = .nichtIn26Geregelt ∧
    entziehungsdauer .abs1b {} { unfallVerschuldet := true } = .mindestens 3 ∧
    entziehungsdauer .abs1a {} { auchZ3 := true } = .mindestens 6 := by
  decide

/-- Eine ältere Vortat zählt auch dann, wenn danach noch ein leichteres Delikt begangen wurde: nach
    1,6 ‰ und 0,8 ‰ sind es beim neuerlichen 0,8 ‰ mindestens acht Monate (Z 3), beim neuerlichen
    1,2 ‰ ebenfalls. -/
theorem fsg_aeltere_vortat_zaehlt :
    entziehungsdauer .abs1b { fruehereDelikteBinnenFuenfJahren := [.abs1, .abs1b] } {}
      = .mindestens 8 ∧
    entziehungsdauer .abs1a { fruehereDelikteBinnenFuenfJahren := [.abs1b, .abs1] } {}
      = .mindestens 8 := by decide

/-- § 26 Abs 2 Z 1 bis 7 als Tabelle: ohne Vortat und nach je einer Vortat nach Abs 1, Abs 1a und Abs 1b.
    Dazu § 26 Abs 1 Schlussteil: Kommt eine Übertretung nach § 7 Abs 3 Z 3 dazu, sind es auch dann sechs
    Monate, wenn sie nicht erstmalig ist. -/
theorem fsg_dauer_tabelle :
    ([[], [.abs1], [.abs1a], [.abs1b]].map fun v : List Delikt =>
      [Delikt.abs1, .abs1a, .abs1b].map fun d =>
        entziehungsdauer d { fruehereDelikteBinnenFuenfJahren := v } {}) =
    [[.mindestens 6, .mindestens 4, .fix 1],
     [.mindestens 12, .mindestens 8, .mindestens 8],
     [.mindestens 10, .mindestens 8, .mindestens 6],
     [.mindestens 6, .mindestens 4, .nichtIn26Geregelt]] ∧
    entziehungsdauer .abs1b {} { auchZ3 := true, z3Erstmalig := false } = .mindestens 6 := by decide

/-- § 26 Abs 2a gilt auch, wenn § 26 Abs 1 nicht greift: Lenker der Klasse C oder D, frühere
    Übertretung oder ein zweites Delikt nach § 99 Abs 1b. -/
theorem fsg_abs2a_ohne_abs1 :
    entziehungsdauer .abs1b {} { lenkerKlasseCoderD := true, auchZ3 := true } = .mindestens 6 ∧
    entziehungsdauer .abs1b { fruehereDelikteBinnenFuenfJahren := [.abs1b] } { auchZ3 := true }
      = .mindestens 6 := by decide

/-- Wer mit 1,7 ‰ Rad fährt, fällt nicht unter § 26 Abs 2; dieselbe Fahrt mit dem Auto schon. -/
theorem fsg_entziehung_nur_kraftfahrzeug :
    entziehungsdauerNachStufe { fahrzeug := .sonstigesFahrzeug } (.blut 170) {} {}
      = .nichtIn26Geregelt ∧
    entziehungsdauerNachStufe {} (.blut 170) {} {} = .mindestens 6 := by decide

/-- Befund: Vortaten nach § 99 Abs 1 bis 1b StVO binnen fünf Jahren machen die Mindestdauer der
    Entziehung für dieselbe neue Tat und dieselben Begleitumstände nie kürzer als beim ersten Mal,
    soweit beide Fälle in § 26 FSG geregelt sind. -/
theorem wiederholung_nie_kuerzer (jetzt : Delikt) (vor : List Delikt) (fr : Bool)
    (b : Begleitumstaende) (m₀ m : Nat)
    (h₀ : (entziehungsdauer jetzt { fruehereUebertretungZ1oderZ2 := fr } b).untergrenze = some m₀)
    (h : (entziehungsdauer jetzt
      { fruehereDelikteBinnenFuenfJahren := vor, fruehereUebertretungZ1oderZ2 := fr } b).untergrenze
      = some m) :
    m₀ ≤ m := by
  unfold entziehungsdauer at h₀ h
  simp only [List.contains_nil] at h₀
  generalize vor.contains Delikt.abs1 = x at h
  generalize vor.contains Delikt.abs1a = y at h
  generalize vor.contains Delikt.abs1b = z at h
  obtain ⟨c, z4, u, z3, z3e⟩ := b
  cases jetzt <;> cases x <;> cases y <;> cases z <;> cases c <;> cases z4 <;> cases u <;>
    cases z3 <;> cases z3e <;> cases fr <;>
    simp_all [mitAbs2a, nurAbs2a, EntziehungsDauer.untergrenze] <;> omega

end AustrianLawLean.StVO.Alkohol
