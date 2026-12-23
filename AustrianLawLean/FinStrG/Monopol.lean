import AustrianLawLean.FinStrG.Eingangsabgaben

/-!
# Tabakmonopol: verbotene Herstellung, Eingriff und Monopolhehlerei (§§ 43 bis 46 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 43 `NOR40264218`, § 44 `NOR40123231`, § 45 `NOR40216017`, § 46 `NOR40216018`; ab 1. Jänner 2027 § 43 `NOR40279949`, § 44 `NOR40279950`, § 46 `NOR40279951`. Der Rückfall (§ 47) steht in `Qualifikation`.

* **§ 43 Abs 1:** Strafbar ist, wer „vorsätzlich ohne die nach dem TabStG 2022 erforderliche Bewilligung gewerblich im Steuergebiet Tabakwaren herstellt“. **Abs 2:** ebenso, wer dafür Räume, Geräte, Rohstoffe oder Verpackungen, „die nach ihrer besonderen Beschaffenheit dazu bestimmt sind“, „errichtet, anfertigt, von einem anderen übernimmt, sich oder einem anderen verschafft, einem anderen überlässt oder sonst besitzt“. **Abs 4:** „Wer die im Abs. 1 bezeichnete Tat fahrlässig begeht, ist mit Geldstrafe bis zu 50 000 Euro zu bestrafen.“
* **§ 44 Abs 1:** Strafbar ist, wer „zu seinem oder eines anderen Vorteil vorsätzlich die in den Vorschriften über das Tabakmonopol enthaltenen Gebote oder Verbote hinsichtlich des Handels mit Monopolgegenständen verletzt; hievon ausgenommen ist der Handel mit Tabakerzeugnissen, für die Tabaksteuer entrichtet wurde oder die von der Tabaksteuer befreit sind“.
* **§ 44 Abs 2:** „Die Bemessungsgrundlage ist für Monopolgegenstände, für die ein Kleinverkaufspreis festgesetzt ist, nach diesem, für andere Monopolgegenstände nach dem Kleinverkaufspreis der nach Beschaffenheit und Qualität am nächsten kommenden Monopolgegenstände und, wenn ein solcher Vergleich nicht möglich ist, nach dem gemeinen Wert zu berechnen.“
* **§ 45 Abs 2:** „Der grob fahrlässige Eingriff in Monopolrechte wird mit einer Geldstrafe bis zur Hälfte der Bemessungsgrundlage nach § 44 Abs. 2 geahndet.“
* **§ 46 Abs 4:** „Die Monopolhehlerei ist ohne Rücksicht darauf strafbar, ob der Eingriff in Monopolrechte geahndet werden kann.“

Früher: Bis 22. Juli 2019 war bei §§ 45 und 46 Abs 3 jede Fahrlässigkeit strafbar (`NOR40123232`, `NOR40144877`). § 43 gilt seit 2011 (bis 19. Juli 2024 `NOR40123245`, mit Verweis auf das Tabaksteuergesetz 1995). Vor 2011 waren mehr Monopole geschützt (§ 44 `NOR12055228`): `offen`.

## Materialien (Auslegungshilfe, keine Rechtsprechung)

* **ErläutRV 523 BlgNR XXVIII. GP, Zu Z 3, 4, 5, 6, 7** (§ 43 ab 2027): Die Tatbestände knüpfen bislang nur an ‚Tabakwaren‘ an. ‚Zur Vermeidung von Strafbarkeitslücken soll der Tatbestand auf „tabakverwandte Produkte“ ausgeweitet werden, sodass auch deren verbotene Herstellung in gleicher Weise erfasst ist.‘

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 43 (VwGH 0 Treffer), § 44 (Justiz 16, VwGH 7), § 45 (VwGH 0), § 46 (Justiz 4, VwGH 3). Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH RS0119558:** Seit 2002 enthält das Tabakmonopolgesetz weder ein Ausfuhrverbot noch das Verbot, Tabakerzeugnisse zu gewerblichen Zwecken in den zollrechtlich freien Verkehr überzuführen.
* **OGH RS0120331:** Übergibt der Schmuggler die Ware einem Dritten zum Verkauf, kann das Handel nach § 44 sein. Der erste Übernehmer ist dann nicht Hehler, sondern kommt als Beteiligter am Eingriff in Betracht; Folgeübernehmer können Hehler sein.
* **OGH RS0086515:** Abgabenhehlerei und Monopolhehlerei können zugleich vorliegen.

## Befunde

* **Hehler und Händler zahlen dasselbe:** höchstens den Kleinverkaufspreis, bei grober Fahrlässigkeit die Hälfte, nie Freiheitsstrafe (`monopol_strafen`, `bemessungsgrundlage_beispiel`). Die Strafe wegen Schmuggels oder Abgabenhehlerei kommt dazu.
* **Verbotene Herstellung ist auch leicht fahrlässig strafbar** (`tabakherstellung_faelle`), anders als die übrigen Monopolvergehen.
* **§ 43 passt ab 2027 bei tabakverwandten Produkten nicht zusammen** (`produktErfasst`). Ergebnis `offen`.
  **Lesart:** Ihre Herstellung ohne Bewilligung ist strafbar. Überschrift und Strafsatz nennen sie, und die Erläuterungen wollen genau diese Lücke schließen.
  **Gegenlesart:** Sie ist nicht strafbar, weil die Tathandlung in Abs 1 weiter nur „Tabakwaren herstellt“ lautet und eine Strafe eine Tat verlangt, die das Gesetz nennt; die Absicht des Gesetzgebers ersetzt den Text nicht. Beispiel: Wer ohne Bewilligung gewerblich Nikotinbeutel herstellt, dem drohen nach der ersten Lesart bis 100 000 Euro, nach der zweiten nach § 43 nichts.

## Nicht modelliert

* Welche Gebote und Verbote das Tabakmonopolgesetz enthält, was Tabakwaren sind und wann Tabaksteuer entrichtet ist: Eingaben. Verfall: `Verfallsdrohung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 44, 45, 46 FinStrG (verbotene Herstellung von Tabakwaren, Eingriff in Monopolrechte, Bemessungsgrundlage, Monopolhehlerei), OGH RS0119558, RS0120331, RS0086515 | `tabakherstellung_faelle`, `eingriff_faelle`, `bemessungsgrundlage_beispiel`, `monopolhehlerei_faelle`, `monopol_strafen`

namespace AustrianLawLean.FinStrG.Monopol

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Eingangsabgaben (Hehlerhandlung)
open Geltung (seit)
open Strafrahmen (Delikt)
open Tatbestand (Schuldform)

/-- Ergebnis nach §§ 43 bis 46. -/
inductive Ergebnis where
  /-- Vorsätzlich begangen. -/
  | vorsaetzlich
  /-- Fahrlässig begangen und auch so strafbar. -/
  | fahrlaessig
  | keines
  /-- Nicht entschieden, oder die Fassung ist nicht hinterlegt. -/
  | offen
  deriving DecidableEq, Repr

/-! ## Verbotene Herstellung (§ 43) -/

/-- Was hergestellt wird. -/
inductive Produkt where
  /-- Tabakwaren nach § 2 TabStG 2022. -/
  | tabakware
  /-- Tabakverwandte Produkte nach § 3 TabStG 2022 in der Fassung ab 2027. -/
  | tabakverwandt
  | anderes
  deriving DecidableEq, Repr

/-- Erfasst § 43 das Produkt? Tabakwaren immer. Tabakverwandte Produkte nennt § 43 ab 2027 in Überschrift, Abs 1 bis 3, die Tathandlung des Abs 1 lautet aber weiter „Tabakwaren herstellt“: dann `offen`. -/
def produktErfasst (recht : Datum) : Produkt → Wertung
  | .tabakware => .ja
  | .tabakverwandt => if seit .tabakprodukte2027 recht then .offen else .nein
  | .anderes => .nein

/-- § 43 Abs 1 und 4: Herstellen „im Steuergebiet“ ohne Bewilligung; auch leichte Fahrlässigkeit ist strafbar. Vor 2011 nicht hinterlegt. -/
def herstellung (recht : Datum) (p : Produkt) (gewerblich imSteuergebiet ohneBewilligung : Wertung) (schuld : Schuldform) : Ergebnis :=
  if !seit .novelle2011 recht then .offen
  else match Wertung.und (produktErfasst recht p) (Wertung.und (Wertung.und gewerblich imSteuergebiet) ohneBewilligung) with
    | .ja => if schuld.istVorsatz then .vorsaetzlich else .fahrlaessig
    | .nein => .keines
    | .offen => .offen

/-- § 43 Abs 2: Wer besonders beschaffene Räume, Geräte, Rohstoffe oder Verpackungen errichtet, beschafft, überlässt oder besitzt (`besitz`), um sich oder einem anderen die Herstellung zu ermöglichen (`vorsatz`). Fahrlässig ist das nicht strafbar. -/
def vorbereitung (recht : Datum) (p : Produkt) (besitz vorsatz : Wertung) : Ergebnis :=
  if !seit .novelle2011 recht then .offen
  else match Wertung.und (produktErfasst recht p) (Wertung.und besitz vorsatz) with
    | .ja => .vorsaetzlich
    | .nein => .keines
    | .offen => .offen

/-- Herstellung und Vorbereitung, alle Ausgänge und Grenztage. -/
theorem tabakherstellung_faelle :
    let r : Datum := ⟨2026, 6, 1⟩
    herstellung r .tabakware .ja .ja .ja .vorsatz = .vorsaetzlich ∧ herstellung r .tabakware .ja .ja .ja .leichtFahrlaessig = .fahrlaessig ∧ herstellung r .tabakware .nein .ja .ja .vorsatz = .keines ∧ herstellung r .tabakware .ja .nein .ja .vorsatz = .keines ∧ herstellung r .tabakware .ja .ja .nein .vorsatz = .keines ∧
    herstellung r .anderes .ja .ja .ja .vorsatz = .keines ∧ vorbereitung r .tabakware .ja .ja = .vorsaetzlich ∧ vorbereitung r .tabakware .ja .nein = .keines ∧ vorbereitung r .tabakware .nein .ja = .keines ∧ vorbereitung r .tabakware .ja .offen = .offen ∧
    herstellung ⟨2026, 12, 31⟩ .tabakverwandt .ja .ja .ja .vorsatz = .keines ∧ herstellung ⟨2027, 1, 1⟩ .tabakverwandt .ja .ja .ja .vorsatz = .offen ∧ vorbereitung ⟨2027, 1, 1⟩ .tabakverwandt .ja .ja = .offen ∧
    herstellung ⟨2010, 12, 31⟩ .tabakware .ja .ja .ja .vorsatz = .offen ∧ herstellung ⟨2011, 1, 1⟩ .tabakware .ja .ja .ja .vorsatz = .vorsaetzlich ∧ vorbereitung ⟨2010, 12, 31⟩ .tabakware .ja .ja = .offen ∧ vorbereitung ⟨2011, 1, 1⟩ .tabakware .ja .ja = .vorsaetzlich := by
  decide +kernel

/-! ## Eingriff in Monopolrechte (§§ 44, 45) -/

/-- Der Sachverhalt des Eingriffs. -/
structure Eingriff where
  /-- Ein Gebot oder Verbot der Vorschriften über das Tabakmonopol zum Handel ist verletzt; bis 2026 mit Monopolgegenständen, ab 2027 mit „Waren nach § 1“ TabMG 1996. -/
  handelsvorschriftVerletzt : Wertung
  /-- „zu seinem oder eines anderen Vorteil“. -/
  vorteil : Wertung
  /-- Ausnahme: Für die Tabakerzeugnisse wurde Tabaksteuer entrichtet, oder sie sind davon befreit. -/
  versteuertOderBefreit : Wertung
  schuld : Schuldform
  deriving DecidableEq, Repr

/-- Musterfall: Jemand verkauft unversteuerte Zigaretten auf der Straße. -/
def musterStrassenverkauf : Eingriff := { handelsvorschriftVerletzt := .ja, vorteil := .ja, versteuertOderBefreit := .nein, schuld := .vorsatz }

/-- §§ 44 Abs 1, 45 Abs 1: Eingriff in Monopolrechte. Seit 23. Juli 2019 ist nur mehr grobe Fahrlässigkeit strafbar, davor jede. Vor 2011 nicht hinterlegt. -/
def eingriff (recht : Datum) (e : Eingriff) : Ergebnis :=
  if !seit .novelle2011 recht then .offen
  else if !e.schuld.istVorsatz && !(e.schuld = .grobFahrlaessig || !seit .umsatzsteuerbetrug2019 recht) then .keines
  else match Wertung.und (Wertung.und e.handelsvorschriftVerletzt e.vorteil) (Wertung.nicht e.versteuertOderBefreit) with
    | .ja => if e.schuld.istVorsatz then .vorsaetzlich else .fahrlaessig
    | .nein => .keines
    | .offen => .offen

/-- Jedes Merkmal einmal verneint, die Schuldformen und die Grenztage. -/
theorem eingriff_faelle :
    let r : Datum := ⟨2026, 6, 1⟩
    let m := musterStrassenverkauf
    eingriff r m = .vorsaetzlich ∧ eingriff r { m with handelsvorschriftVerletzt := .nein } = .keines ∧ eingriff r { m with vorteil := .nein } = .keines ∧ eingriff r { m with versteuertOderBefreit := .ja } = .keines ∧ eingriff r { m with versteuertOderBefreit := .offen } = .offen ∧
    eingriff r { m with schuld := .grobFahrlaessig } = .fahrlaessig ∧ eingriff ⟨2019, 7, 22⟩ { m with schuld := .leichtFahrlaessig } = .fahrlaessig ∧ eingriff ⟨2019, 7, 23⟩ { m with schuld := .leichtFahrlaessig } = .keines ∧
    eingriff ⟨2010, 12, 31⟩ m = .offen ∧ eingriff ⟨2011, 1, 1⟩ m = .vorsaetzlich := by
  decide +kernel

/-- § 44 Abs 2 Satz 2: Die Bemessungsgrundlage in Cent. Zuerst der festgesetzte Kleinverkaufspreis, sonst der des nächstkommenden Erzeugnisses, sonst der gemeine Wert. -/
def bemessungsgrundlageCent (festgesetzt vergleichbar : Option Nat) (gemeinerWertCent : Nat) : Nat := festgesetzt.getD (vergleichbar.getD gemeinerWertCent)

/-- Zehn Stangen Zigaretten (100 Packungen, angenommener Kleinverkaufspreis 6,50 Euro): Strafe bis 650 Euro bei Vorsatz und bis 325 Euro bei grober Fahrlässigkeit, auch wenn sie um 300 Euro verkauft wurden. -/
theorem bemessungsgrundlage_beispiel :
    bemessungsgrundlageCent (some 65000) (some 60000) 30000 = 65000 ∧ bemessungsgrundlageCent none (some 60000) 30000 = 60000 ∧ bemessungsgrundlageCent none none 30000 = 30000 ∧
    Strafrahmen.geldstrafeHoechstCent .monopoleingriff 65000 = 65000 ∧ Strafrahmen.geldstrafeHoechstCent .grobFahrlaessigerMonopoleingriff 65000 = 32500 := by
  decide

/-! ## Monopolhehlerei (§ 46) -/

/-- § 46 Abs 1, 3 und 4: Monopolhehlerei. `eingriffBegangen`: Hinsichtlich der Ware wurde in Monopolrechte eingegriffen; ob dieser Eingriff bestraft werden kann, ist gleichgültig (Abs 4) und deshalb keine Eingabe. `anEingriffBeteiligt`: Wer am Eingriff selbst beteiligt war, etwa als erster Übernehmer, ist nicht Hehler (OGH RS0120331). -/
def monopolhehlerei (recht : Datum) (eingriffBegangen anEingriffBeteiligt : Wertung) (h : Hehlerhandlung) (schuld : Schuldform) : Ergebnis :=
  if !seit .novelle2011 recht then .offen
  else if h = .anderes then .keines
  else if !schuld.istVorsatz && !(schuld = .grobFahrlaessig || !seit .umsatzsteuerbetrug2019 recht) then .keines
  else match Wertung.und eingriffBegangen (Wertung.nicht anEingriffBeteiligt) with
    | .ja => if schuld.istVorsatz then .vorsaetzlich else .fahrlaessig
    | .nein => .keines
    | .offen => .offen

/-- Jede Handlung einmal, der Beteiligte am Eingriff, die Schuldformen und die Grenztage. -/
theorem monopolhehlerei_faelle :
    let r : Datum := ⟨2026, 6, 1⟩
    (([.gekauft, .zumPfandGenommen, .anSichGebracht, .verheimlicht, .verhandelt, .taeterUnterstuetzt] : List Hehlerhandlung).all fun h => monopolhehlerei r .ja .nein h .vorsatz = .vorsaetzlich) = true ∧ monopolhehlerei r .ja .nein .anderes .vorsatz = .keines ∧
    monopolhehlerei r .nein .nein .gekauft .vorsatz = .keines ∧ monopolhehlerei r .offen .nein .gekauft .vorsatz = .offen ∧ monopolhehlerei r .ja .nein .gekauft .grobFahrlaessig = .fahrlaessig ∧
    monopolhehlerei ⟨2019, 7, 22⟩ .ja .nein .gekauft .leichtFahrlaessig = .fahrlaessig ∧ monopolhehlerei ⟨2019, 7, 23⟩ .ja .nein .gekauft .leichtFahrlaessig = .keines ∧ monopolhehlerei ⟨2010, 12, 31⟩ .ja .nein .gekauft .vorsatz = .offen ∧ monopolhehlerei ⟨2011, 1, 1⟩ .ja .nein .gekauft .vorsatz = .vorsaetzlich ∧
    monopolhehlerei r .ja .ja .gekauft .vorsatz = .keines ∧ monopolhehlerei r .ja .offen .gekauft .vorsatz = .offen := by
  decide +kernel

/-! ## Strafrahmen -/

/-- Die drei Gruppen der Monopolvergehen. -/
inductive Gruppe where
  /-- § 43. -/
  | herstellung
  /-- §§ 44, 45. -/
  | eingriff
  /-- § 46. -/
  | hehlerei
  deriving DecidableEq, Repr

/-- Das Delikt mit dem heutigen Strafrahmen. -/
def Ergebnis.delikt (g : Gruppe) : Ergebnis → Option Delikt
  | .keines | .offen => none
  | .vorsaetzlich => some (match g with | .herstellung => .tabakherstellung true | .eingriff => .monopoleingriff | .hehlerei => .monopolhehlerei true)
  | .fahrlaessig => some (match g with | .herstellung => .tabakherstellung false | .eingriff => .grobFahrlaessigerMonopoleingriff | .hehlerei => .monopolhehlerei false)

/-- Die sechs Strafdrohungen bei einer Bemessungsgrundlage von 1 000 Euro. Eine Freiheitsstrafe gibt es bei keiner. -/
theorem monopol_strafen :
    let s := fun g (e : Ergebnis) => (e.delikt g).map (Strafrahmen.geldstrafeHoechstCent · 100000)
    s .herstellung .vorsaetzlich = some 10000000 ∧ s .herstellung .fahrlaessig = some 5000000 ∧ s .eingriff .vorsaetzlich = some 100000 ∧ s .eingriff .fahrlaessig = some 50000 ∧ s .hehlerei .vorsaetzlich = some 100000 ∧ s .hehlerei .fahrlaessig = some 50000 ∧
    s .eingriff .keines = none ∧ s .eingriff .offen = none := by
  decide

end AustrianLawLean.FinStrG.Monopol
