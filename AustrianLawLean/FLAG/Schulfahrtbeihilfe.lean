import AustrianLawLean.BAO.Fristen

/-!
# Schulfahrtbeihilfe (§§ 30a bis 30e FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 30a (`NOR40143521`), § 30b (`NOR40036147`), § 30c (`NOR40269648`) und
§ 30d (`NOR40269649`, beide ab 1. September 2026, anzuwenden ab dem Schuljahr 2026/27, § 55 Abs 69 Z 3), § 30e
(`NOR40217813`); Gesetzesnummer 10008220.

Zitate:
* **§ 30a Abs 1 (Ende):** „und der kürzeste Weg zwischen der Wohnung im Inland und der Schule (Schule/Praktikum gemäß lit. d und
  e) in einer Richtung (Schulweg) bzw. der kürzeste Weg zwischen der Wohnung im Inland und dem Zweitwohnsitz am Ort oder in der
  Nähe des Ortes der Schule (Schule/Praktikum gemäß lit. d und e) in einer Richtung mindestens 2 km lang ist. Für behinderte
  Schülerinnen und Schüler besteht Anspruch auf Schulfahrtbeihilfe auch dann, wenn dieser Weg weniger als 2 km lang und die
  Zurücklegung dieses Weges ohne Benutzung eines Verkehrsmittels nicht zumutbar ist.“
* **§ 30b Abs 1 Satz 1 und 3:** „Kein Anspruch auf Schulfahrtbeihilfe besteht für den Teil des Schulweges, auf dem der
  Schüler/die Schülerin eine unentgeltliche Beförderung oder die SchülerInnenfreifahrt in Anspruch nehmen kann.“ „Für den
  verbleibenden Teil des Weges besteht Anspruch auf Schulfahrtbeihilfe jeweils dann, wenn dieser Teil des Weges mindestens 2 km
  lang ist“
* **§ 30b Abs 2:** „Kein Anspruch auf Schulfahrtbeihilfe besteht für den Besuch von Lehrveranstaltungen, die nur fallweise
  stattfinden.“
* **§ 30c Abs 1:** „Die Schulfahrtbeihilfe beträgt, wenn der Schulweg nicht länger als 10 km ist und a) an einem Schultag oder an
  zwei Schultagen in der Woche zurückgelegt wird, monatlich 12 €, b) an drei oder vier Schultagen in der Woche zurückgelegt
  wird, monatlich 24 €, c) an mehr als vier Schultagen in der Woche zurückgelegt wird, monatlich … 30 €.“
* **§ 30c Abs 2:** „Die Schulfahrtbeihilfe beträgt, wenn der Schulweg länger als 10 km ist und a) an einem Schultag oder an zwei
  Schultagen in der Woche zurückgelegt wird, monatlich 18 €, b) an drei oder vier Schultagen in der Woche zurückgelegt wird,
  monatlich 36 €, c) an mehr als vier Schultagen in der Woche zurückgelegt wird, monatlich 45 €.“
* **§ 30c Abs 4:** „bei einer Entfernung zwischen der Wohnung im Hauptwohnort und der Zweitunterkunft a) bis einschließlich 50 km
  monatlich 19 €, b) über 50 km bis einschließlich 100 km monatlich 32 €, c) über 100 km bis einschließlich 300 km monatlich
  42 €, d) über 300 km bis einschließlich 600 km monatlich 50 €, e) über 600 km monatlich 58 €.“
* **§ 30d Abs 2 Satz 1:** „Die Schulfahrtbeihilfe wird für jeden Monat gewährt, in dem der Schüler die Schule besucht, in einem
  Schuljahr jedoch höchstens für zehn Monate und in Verbindung mit einem Praktikum (§ 30a Abs. 1 lit. d und e) höchstens elf
  Monate.“
* **§ 30d Abs 3 Satz 1 und 2:** „Für Fahrten im Linienverkehr, die mit einem Verbund-Schülerfahrausweis zu einem bestimmten
  Pauschalpreis pro Schuljahr möglich sind, steht eine Schulfahrtbeihilfe nach § 30c höchstens bis zu jenem, um den pauschalen
  Eigenanteil von 29,60 € reduzierten Betrag zu, welcher für diesen Schülerfahrausweis notwendigerweise zu entrichten ist.“
  „Erstreckt sich der Anspruch auf eine derartige Schulfahrtbeihilfe nicht über das gesamte Schuljahr, steht die
  Schulfahrtbeihilfe pro Anspruchsmonat in Höhe von 1/12 des um 29,60 € verminderten Pauschalpreises für diesen
  Schülerfahrausweis zu.“
* **§ 30e Abs 1 Satz 2:** „Der Antrag ist beim Finanzamt Österreich bis 30. Juni des Kalenderjahres einzubringen, das dem
  Kalenderjahr folgt, in dem das Schuljahr endet, für welches die Schulfahrtbeihilfe begehrt wird.“
* **§ 30d Abs 4 Satz 1:** „Die mögliche Inanspruchnahme einer Beförderung im Linienverkehr zum Pauschalpreis schließt den
  Anspruch auf eine Schulfahrtbeihilfe nach § 30c auf dieser Strecke aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 30c Abs 1 bis 3 und 30d Abs 3 in der Fassung BGBl. I Nr. 25/2025 gelten ab dem Schuljahr 2026/27 (§ 55 Abs 69 Z 3). Die
Funktionen `monatlichCent`, `pauschbetragCent`, `zweitunterkunftCent`, `verbundHoechstensCent` und `verbundAnteilCent` geben
für Stichtage vor dem 1. September 2026 `none` (frühere Fassungen der §§ 30c und 30d nicht gelesen; § 30c Abs 4 und § 30d
Abs 2 wurden von § 55 Abs 69 Z 3 nicht als geändert genannt, sind aber aus demselben Grund erst ab diesem Tag gerechnet).
`anspruch`, `monateHoechstens` und `antragsfristEnde` haben keinen Stichtag.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamLAG 1967 §30b" --gericht Vwgh` (6 Treffer), `§30c` (8), `§30a` (6).
**VwGH 92/14/0004, 19. 9. 1995** (`ECLI:AT:VWGH:1995:1992140004.X01`): Kein Anspruch auch dann, wenn der Schüler aus anderen
Gründen als nach § 30f freie Fahrt auf einem zumutbaren Verkehrsmittel zwischen Wohnort und Schulort hat. **VwGH 97/14/0149,
23. 6. 1998** (`ECLI:AT:VWGH:1998:1997140149.X01`, ältere Fassung): § 30c Abs 1 bis 3 gelten nicht für die Strecke zwischen
Hauptwohnort und Zweitunterkunft; dort gilt Abs 4. **VwGH 92/14/0004** (`ECLI:AT:VWGH:1995:1992140004.X02`): Für die Pauschbeträge muss der Aufwand den
Anspruchsberechtigten tatsächlich belasten; dafür steht `Lage.aufwandEntstanden`.
## Befunde

* **Grenzen (`zehn_km_grenze`, `zweitunterkunft_grenzen`):** Genau 10 km zählt zur niedrigen Stufe, genau 50 km zur ersten
  Stufe der Zweitunterkunft.
* **Freie Teilstrecke (`rest_unter_zwei_km_nichts`):** Bleiben nach der freien Strecke unter 2 km, gibt es nichts, auch für
  behinderte Schüler (§ 30b Abs 1; die Ausnahme des § 30a gilt dort nach dem Wortlaut nicht, **Lesart**).

## Nicht modelliert

* @nicht-modelliert 10008220/p30b/abs1/satz2: Freie Strecke zwischen Hauptwohnort und Zweitunterkunft; der Weg zur
  Zweitunterkunft wird in `anspruch` nicht geprüft (`monatlichCent` gibt dann ohne Anspruch für den Schulweg `none`).
* @nicht-modelliert 10008220/p30d/abs2/satz2: Mehrere Pauschbeträge in einem Monat, nicht modelliert.
* @nicht-modelliert 10008220/p30d/abs2/satz3: Mehrere Pauschbeträge in einem Monat, nicht modelliert.
* @nicht-modelliert 10008220/p30d/abs3/satz3: Anrechnung eines schon bezahlten Eigenanteils, nicht modelliert.
* @nicht-modelliert 10008220/p30d/abs4/satz2: Restschulweg neben der Beförderung zum Pauschalpreis, nicht modelliert.
* @nicht-modelliert 10008220/p30d/abs4/satz3: Familienheimfahrten auf Reststrecken, nicht modelliert.
* @nicht-modelliert 10008220/p30d/abs4/satz4: Anrechnung bei Reststrecken über 10 km, nicht modelliert.
* @nicht-modelliert 10008220/p30e/abs1/satz1: Antragserfordernis; nur die Antragsfrist ist gerechnet.
* @nicht-modelliert 10008220/p30e/abs1/satz3: Monatliche Auszahlung auf gesonderten Antrag, nicht modelliert.
* @nicht-modelliert 10008220/p30e/abs1/satz4: Sinngemäße Anwendung des § 10 Abs 5, nicht modelliert.
* @nicht-modelliert 10008220/p30a/abs2: Vollwaisen: Anspruch unter denselben Voraussetzungen, `Lage.familienbeihilfeGewaehrt` ist die Eingabe; keine eigene Prüfung.
* @nicht-modelliert 10008220/p30a/abs3: Gleichgestellte Schulen: Teil der Eingabe `Lage.schulbesuchErfasst`.
* @nicht-modelliert 10008220/p30a/abs4: Außerordentliche Schüler, die als ordentliche gelten: Teil der Eingabe `Lage.schulbesuchErfasst`.
* @nicht-modelliert 10008220/p30a/abs5: Berufsschüler: Teil der Eingabe `Lage.schulbesuchErfasst`.
* @nicht-modelliert 10008220/p30c/abs3: Höherer Kostenersatz nach nachgewiesenen Fahrtkosten mit Selbstbehalt; braucht Tarif und Monatskosten, nicht modelliert.
* @nicht-modelliert 10008220/p30d/abs1: Nur einmal je Kind: die Funktionen rechnen je Kind, Doppelbezug ist keine Eingabe.
* @nicht-modelliert 10008220/p30e/abs2: Zuständigkeit und Bescheid, ohne Rechtsfolge für die Höhe.
* @nicht-modelliert 10008220/p30e/abs3: Schulbestätigung als Nachweis, nicht modelliert.
* @nicht-modelliert 10008220/p30e/abs4: Einmalige Gewährung nach Ablauf des Unterrichtsjahres: im Kopf genannt, keine eigene Rechnung.
* Schularten und Ausbildungen nach § 30a Abs 1 lit a bis e und Abs 3 bis 5 (Eingabe `schulbesuchErfasst`), Vollwaisen (Abs 2),
  der höhere Kostenersatz nach § 30c Abs 3, die Rechnung nach § 30d Abs 3 und 4 bei möglicher Beförderung zum
  Pauschalpreis (`monatlichCent` gibt dann `none`), mehrere Pauschbeträge in einem Monat (Abs 2 Satz 2
  und 3: es gilt der höhere), die Schulbestätigung und Zuständigkeit nach § 30e Abs 2 und 3. Die Freifahrten (§§ 30f ff) stehen in
  `AustrianLawLean.FLAG.Freifahrten`.
* Die Beträge bis 31. August 2026 (frühere Fassungen der §§ 30c und 30d nicht gelesen): `monatlichCent` gibt `none`.
* § 30e Abs 4: Die Schulfahrtbeihilfe wird für ein Schuljahr nur einmal, nach Ablauf des Unterrichtsjahres gewährt;
  `monatlichCent` ist der Monatssatz, keine monatliche Zahlung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 30a, 30b, 30c Abs 1, 2 und 4, 30d Abs 2 und 3, 30e Abs 1 FLAG 1967: Schulfahrtbeihilfe | `zehn_km_grenze`, `rest_unter_zwei_km_nichts`

namespace AustrianLawLean.FLAG.Schulfahrtbeihilfe

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr)

/-- §§ 30c und 30d in dieser Fassung ab dem Schuljahr 2026/27 (1. September 2026). -/
def abFassung : Datum := ⟨2026, 9, 1⟩

/-- Die Voraussetzungen des § 30a Abs 1 und des § 30b Abs 2. Längen in Metern. -/
structure Lage where
  familienbeihilfeGewaehrt : Bool
  nurWegenAuslandsbeihilfeKeine : Bool
  schulbesuchErfasst : Bool
  nurFallweise : Bool
  behindert : Bool
  ohneVerkehrsmittelUnzumutbar : Bool
  wegMeter : Nat
  freiMeter : Nat
  /-- Entsteht dem Anspruchsberechtigten tatsächlich ein Aufwand (VwGH 92/14/0004)? -/
  aufwandEntstanden : Bool
  /-- Ist auf der Strecke eine Beförderung im Linienverkehr zum Pauschalpreis möglich (§ 30d Abs 4)? -/
  pauschalpreisMoeglich : Bool
  /-- Zweitwohnsitz am Ort oder in der Nähe der Schule (§ 30a Abs 1, „bzw.“; § 30b Abs 1 Satz 2): Dieser zweite Weg wird nicht
      geprüft. -/
  zweitunterkunftAmSchulort : Bool

/-- Die Länge des Weges, nach der sich die Beihilfe richtet (§ 30b Abs 1: ohne den freien Teil). -/
def restMeter (l : Lage) : Nat := l.wegMeter - l.freiMeter

/-- § 30a Abs 1 und § 30b: Besteht ein Anspruch?

    @key 10008220/p30a/abs1
    @key 10008220/p30b/abs1/satz1
    @key 10008220/p30b/abs1/satz3
    @key 10008220/p30b/abs2 -/
def anspruch (l : Lage) : Bool :=
  (l.familienbeihilfeGewaehrt || l.nurWegenAuslandsbeihilfeKeine) && l.schulbesuchErfasst && !l.nurFallweise &&
  l.aufwandEntstanden &&
  (if l.freiMeter = 0 then
     decide (2000 ≤ l.wegMeter) || (l.behindert && l.ohneVerkehrsmittelUnzumutbar && decide (0 < l.wegMeter))
   else decide (2000 ≤ restMeter l))

/-- § 30c Abs 1 und 2: Monatlicher Pauschbetrag in Cent nach Schultagen in der Woche und Weglänge.
    `none`: vor dem Schuljahr 2026/27 oder kein Schultag.

    @key 10008220/p30c/abs1
    @key 10008220/p30c/abs2 -/
def pauschbetragCent (stichtag : Datum) (meter tageProWoche : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung || tageProWoche = 0 then none
  else
    let kurz := decide (meter ≤ 10000)
    if tageProWoche ≤ 2 then some (if kurz then 1200 else 1800)
    else if tageProWoche ≤ 4 then some (if kurz then 2400 else 3600)
    else some (if kurz then 3000 else 4500)

/-- § 30c Abs 4: Zweitunterkunft, nach der Entfernung in Metern; `none` vor dem Schuljahr 2026/27.

    @key 10008220/p30c/abs4 -/
def zweitunterkunftCent (stichtag : Datum) (meter : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung then none
  else some (if meter ≤ 50000 then 1900 else if meter ≤ 100000 then 3200 else if meter ≤ 300000 then 4200
    else if meter ≤ 600000 then 5000 else 5800)

/-- Die monatliche Schulfahrtbeihilfe für den Schulweg in Cent: nichts ohne Anspruch, sonst nach der Restlänge.
    `none`: vor dem Schuljahr 2026/27, ohne Schultag, ohne Anspruch für den Schulweg bei einem Zweitwohnsitz am Schulort oder wenn eine Beförderung zum Pauschalpreis möglich ist (dann gilt § 30d
    Abs 3 und 4, nicht der Pauschbetrag des § 30c).

    @key 10008220/p30d/abs4/satz1 -/
def monatlichCent (stichtag : Datum) (l : Lage) (tageProWoche : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung then none
  else if anspruch l then
    (if l.pauschalpreisMoeglich then none else pauschbetragCent stichtag (restMeter l) tageProWoche)
  else if l.zweitunterkunftAmSchulort then none
  else some 0

/-- § 30d Abs 2 Satz 1: Höchstzahl der Monate je Schuljahr.

    @key 10008220/p30d/abs2/satz1 -/
def monateHoechstens (praktikum : Bool) : Nat := if praktikum then 11 else 10

/-- § 30d Abs 3: Obergrenze für das ganze Schuljahr bei einem Verbund-Schülerfahrausweis (Cent); `none` vor dem Schuljahr
    2026/27.

    @key 10008220/p30d/abs3/satz1 -/
def verbundHoechstensCent (stichtag : Datum) (passCent : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung then none else some (passCent - 2960)

/-- § 30d Abs 3 Satz 2: Bei Teilanspruch je Anspruchsmonat ein Zwölftel. Die Rundung regelt das Gesetz nicht: `none` bei Rest.

    @key 10008220/p30d/abs3/satz2 -/
def verbundAnteilCent (stichtag : Datum) (passCent monate : Nat) : Option Nat :=
  match verbundHoechstensCent stichtag passCent with
  | none => none
  | some h => if (h * monate) % 12 ≠ 0 then none else some (h * monate / 12)

/-- § 30e Abs 1 Satz 2: Letzter Tag des Antrags, mit Verschiebung nach § 108 Abs 3 BAO (**Lesart**).
    `schuljahrEndetIn` ist das Kalenderjahr, in dem das Schuljahr endet.

    @key 10008220/p30e/abs1/satz2 -/
def antragsfristEnde (k : Kalender) (schuljahrEndetIn : Nat) : Tag :=
  AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung (tagNr (schuljahrEndetIn + 1) 6 30)

/-- Genau 10 km ist noch die niedrige Stufe. -/
theorem zehn_km_grenze :
    pauschbetragCent ⟨2026, 9, 1⟩ 10000 5 = some 3000 ∧ pauschbetragCent ⟨2026, 9, 1⟩ 10001 5 = some 4500 := by decide

/-- Die Stufen der Zweitunterkunft schließen ihre Obergrenze ein. -/
theorem zweitunterkunft_grenzen :
    let z := zweitunterkunftCent ⟨2026, 9, 1⟩
    z 50000 = some 1900 ∧ z 50001 = some 3200 ∧ z 100000 = some 3200 ∧ z 100001 = some 4200 ∧ z 300000 = some 4200 ∧
    z 300001 = some 5000 ∧ z 600000 = some 5000 ∧ z 600001 = some 5800 := by decide

/-- Nach Abzug einer freien Strecke unter 2 km Rest gibt es nichts, auch für behinderte Schüler. -/
theorem rest_unter_zwei_km_nichts (l : Lage) (hf : l.freiMeter ≠ 0) (h : restMeter l < 2000) : anspruch l = false := by
  have : ¬ 2000 ≤ restMeter l := by omega
  simp [anspruch, hf, this]

/-- Ein Schüler mit Familienbeihilfe, 12 km Schulweg ohne freie Strecke. -/
def musterLage : Lage := ⟨true, false, true, false, false, false, 12000, 0, true, false, false⟩

example : monatlichCent ⟨2026, 9, 1⟩ musterLage 5 = some 4500 := by decide
example : monatlichCent ⟨2026, 8, 31⟩ musterLage 5 = none := by decide
example : monatlichCent ⟨2026, 12, 25⟩ { musterLage with wegMeter := 2000 } 1 = some 1200 := by decide
example : monatlichCent ⟨2026, 12, 25⟩ { musterLage with wegMeter := 1999 } 1 = some 0 := by decide
example : anspruch { musterLage with wegMeter := 500, behindert := true, ohneVerkehrsmittelUnzumutbar := true } = true := by
  decide
example : anspruch { musterLage with wegMeter := 500, behindert := true } = false := by decide
example : anspruch { musterLage with wegMeter := 0, behindert := true, ohneVerkehrsmittelUnzumutbar := true } = false ∧
    anspruch { musterLage with wegMeter := 1, behindert := true, ohneVerkehrsmittelUnzumutbar := true } = true := by decide
example : anspruch { musterLage with familienbeihilfeGewaehrt := false, nurWegenAuslandsbeihilfeKeine := true } = true := by
  decide
example : anspruch { musterLage with familienbeihilfeGewaehrt := false } = false := by decide
example : anspruch { musterLage with schulbesuchErfasst := false } = false := by decide
example : anspruch { musterLage with nurFallweise := true } = false := by decide
example : monatlichCent ⟨2026, 12, 25⟩ { musterLage with freiMeter := 5000 } 3 = some 2400 := by decide
example : anspruch ⟨true, false, true, false, true, true, 3000, 1001, true, false, false⟩ = false :=
  rest_unter_zwei_km_nichts _ (by decide) (by decide)
example :
    let p := pauschbetragCent ⟨2026, 12, 25⟩
    p 5000 0 = none ∧ p 5000 2 = some 1200 ∧ p 5000 3 = some 2400 ∧ p 5000 4 = some 2400 ∧ p 20000 2 = some 1800 ∧
    p 20000 4 = some 3600 ∧ pauschbetragCent ⟨2026, 8, 31⟩ 5000 5 = none := by decide
example : zweitunterkunftCent ⟨2026, 8, 31⟩ 1 = none ∧ verbundHoechstensCent ⟨2026, 8, 31⟩ 9600 = none ∧
    verbundAnteilCent ⟨2026, 8, 31⟩ 9960 3 = none := by decide
example : anspruch { musterLage with aufwandEntstanden := false } = false := by decide
example : monatlichCent ⟨2026, 12, 25⟩ { musterLage with pauschalpreisMoeglich := true } 5 = none := by decide
example : monatlichCent ⟨2026, 12, 25⟩ { musterLage with wegMeter := 1900, zweitunterkunftAmSchulort := true } 5 = none := by decide
example : monateHoechstens false = 10 ∧ monateHoechstens true = 11 := by decide
example : verbundHoechstensCent ⟨2026, 9, 1⟩ 9600 = some 6640 ∧ verbundHoechstensCent ⟨2026, 9, 1⟩ 1000 = some 0 := by decide
example : verbundAnteilCent ⟨2026, 9, 1⟩ 9960 3 = some 1750 ∧ verbundAnteilCent ⟨2026, 9, 1⟩ 9961 3 = none := by decide
/-- Der 30. Juni 2027 ist ein Mittwoch und bleibt das Ende. -/
example : antragsfristEnde AVG.Fristen.kalender2026 2026 = tagNr 2027 6 30 := by decide +kernel

end AustrianLawLean.FLAG.Schulfahrtbeihilfe
