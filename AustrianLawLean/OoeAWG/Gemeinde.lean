import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Abfallwirtschaftsgesetz 2009: Abfallordnung, Gebührenpflicht und Abbruchmeldung (§§ 5, 6, 18, 21)

Fassung: RIS, Landesrecht Oberösterreich, abgefragt am 25. Dezember 2026, CC BY 4.0. Oö. Abfallwirtschaftsgesetz 2009 (`LOO`, Gesetzesnummer `20000574`).
§ 5: `LOO40022853`, § 6: `LOO40022854`, § 18: `LOO40022859`, § 21: `LOO40022862`, je ab 18. August 2021 (LGBl. Nr. 86/2021). Frühere Fassung von § 21: `LOO40009684`.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 5 Abs 8 Oö AWG 2009:** „Diese Meldungen sind jeweils bis 15. März für das Vorjahr zu erstatten.“
* **§ 6 Abs 4 Satz 1 und 3 Oö AWG 2009:** „Beschließt der Gemeinderat eine Abfallordnung, mit der ein erweiterter Sonderbereich (Abs. 3) festgelegt wird, der mindestens 25% der Haushalte der Gemeinde umfasst, so ist die Abfallordnung vor Kundmachung des Beschlusses der Landesregierung als Aufsichtsbehörde zur Genehmigung vorzulegen.“ „Eine Genehmigung ist hinsichtlich des betreffenden Teils zu versagen, wenn zumindest eine der Voraussetzungen des Abs. 3 nicht eingehalten wird.“
* **§ 18 Abs 1 Satz 1 Oö AWG 2009:** „Die Gemeinden werden berechtigt und - mit Ausnahme der Städte mit eigenem Statut - verpflichtet, von den Eigentümern oder Eigentümerinnen jener Liegenschaften, auf denen Siedlungsabfälle anfallen und die im Gemeindegebiet liegen, eine Abfallgebühr einzuheben.“
* **§ 18 Abs 10 Oö AWG 2009:** „Die Verpflichtung zur Entrichtung der Abfallgebühr beginnt mit Anfang des Monats nach Inkrafttreten der Abfallordnung, in dem die Sammlung von Abfällen von den jeweiligen Liegenschaften erstmals stattfindet.“
* **§ 21 Abs 2 Oö AWG 2009:** „Personen, die die Ausführung eines nach baurechtlichen Bestimmungen anzeige- oder bewilligungspflichtigen Abbruchvorhabens veranlassen, bei dem insgesamt mehr als 100 Tonnen Abbruchabfälle angefallen sind, haben die Mengen dieses angefallenen Abbruchmaterials und deren Verbleib dem Bezirksabfallverband unverzüglich nach Beendigung des Abbruchvorhabens zu melden.“

## Rechtsprechung

Am 25. Dezember 2026 im RIS nach der Norm ‚AWG OÖ 2009 §21‘ beim Verwaltungsgerichtshof, Verfassungsgerichtshof und den Landesverwaltungsgerichten gesucht (Rechtssätze): 0 Treffer.
Zu §§ 5 und 6 wurde nicht gesucht. Zu § 18 beim VwGH 1 Treffer: **VwGH Ra 2018/16/0011 (27. März 2018), ECLI:AT:VWGH:2018:RA2018160011.L01:** die
Gebühr stellt nicht auf die tatsächliche Inanspruchnahme ab. Die Funktionen rechnen den Wortlaut.

## Geltungsbeginn

§§ 5, 6, 18 und 21 sind in der hier gerechneten Fassung seit dem 18. August 2021 in Kraft. § 21 Abs 2 sah davor (`LOO40009684`) **keine** Mengenschwelle vor: Jede
Person, die ein solches Abbruchvorhaben veranlasste, hatte zu melden; das rechnet `abbruchMeldepflichtig` ab dem 1. August 2009 (Inkrafttreten des Gesetzes,
§ 29). Die übrigen Funktionen geben vor dem 18. August 2021 `none`.

## Befunde

* **Die 100-Tonnen-Schwelle gibt es erst seit dem 18. August 2021 (`abbruch_schwelle`):** Bei 100 t Abbruchabfällen besteht heute keine Meldepflicht der veranlassenden Person, vor dem 18. August 2021 bestand sie.
* **Der erste Monat der Gebühr ist offen, wenn die Sammlung im Monat des Inkrafttretens beginnt (`gebuehr_im_monat_offen`):** „mit Anfang des Monats nach Inkrafttreten der Abfallordnung, in dem die Sammlung … stattfindet“ lässt zwei Lesarten.
* **Der 15. März 2026 war ein Sonntag (`meldung_2025`):** Ob die Frist auf den 16. verschoben ist, sagt der Text nicht.

**Annahmen (Lesarten):** (1) Die Haushaltszahlen nach § 6 Abs 4 sind Eingaben. (2) Die Meldung nach § 5 Abs 8 ist eine Pflicht der Gemeinde gegenüber dem Verband; die Verschiebung nach § 33 Abs 2 AVG ist eine offene Lesart.

## Nicht modelliert

Die Ausnahmen vom Abholbereich (§ 6 Abs 1 Z 1 bis 10, Abs 2), die Inhalte der Abfallordnung, die Genehmigung nach § 6 Abs 5 und 6 (Übergang 2009), die Befristung der Genehmigungen auf höchstens fünf Jahre und die Regeln zum Verlängerungsantrag (§ 6 Abs 7), die Berechnung der Beiträge
(§ 18 Abs 2 bis 9), die Meldung der Gemeinde nach § 21 Abs 1 als Frist („unverzüglich“) und die Meldung der Sammlung sperriger Abfälle (§ 5 Abs 6).
-/

-- Modultabelle: §§ 5 Abs 8, 6 Abs 3 und 4, 18 Abs 1 und 10, 21 Abs 2 Oö AWG 2009 | `meldungRechtzeitig`, `genehmigung`, `gebuehrPflichtig`, `gebuehrBeginn`, `abbruchMeldepflichtig`

namespace AustrianLawLean.OoeAWG.Gemeinde

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender Regel)

/-- Die hier gerechnete Fassung der §§ 5, 6 und 18 gilt ab dem 18. August 2021. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2021, 8, 18⟩ stichtag

/-! ## Jahresmeldung (§ 5 Abs 8) -/

/-- § 5 Abs 8: Ende der Frist für die Meldung über das Jahr `jahr`: der 15. März des Folgejahres, mit offener Verschiebung nach
    § 33 Abs 2 AVG (Ende zwischen dem 15. März und dem nächsten Werktag). Ob die Fassung gilt, richtet sich nach dem rechnerischen
    15. März; `none` davor. -/
def meldungEnde (k : Fristkalender) (jahr : Nat) : Option Ende :=
  let roh := (⟨jahr + 1, 3, 15⟩ : Datum)
  if fassungGilt roh then some (Ende.aus roh.toTag (Regel.avg33.verschiebe k true roh.toTag)) else none

/-- Ob die Meldung über `jahr`, eingegangen am `tag`, rechtzeitig ist. `none` für einen Tag vor dem Ende des gemeldeten Jahres. -/
def meldungRechtzeitig (k : Fristkalender) (jahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨jahr + 1, 1, 1⟩ then none else (meldungEnde k jahr).map (·.rechtzeitig tag.toTag)

/-! ## Erweiterter Sonderbereich (§ 6 Abs 3 und 4) -/

/-- § 6 Abs 4 Satz 1: Genehmigungspflichtig ist die Abfallordnung, wenn der erweiterte Sonderbereich mindestens 25 % der Haushalte umfasst.
    `none`, wenn keine Haushalte angegeben sind oder mehr betroffene als vorhandene. -/
def genehmigungNoetig (betroffen haushalte : Nat) : Option Bool :=
  if haushalte = 0 || haushalte < betroffen then none else some (decide (haushalte ≤ 4 * betroffen))

/-- § 6 Abs 3 Z 1 bis 3: die Voraussetzungen im erweiterten Sonderbereich. -/
structure Sonderbereich where
  /-- Z 1: Liegt die Sammeleinrichtung in angemessener Entfernung im Gemeindegebiet? -/
  angemesseneEntfernung : Wertung := .offen
  /-- Z 1: für die Sammlung eingerichtet und während der Abgabezeiten ständig überwacht. -/
  ueberwacht : Bool
  /-- Z 2: Namen, Adressen und Abgabezeiten werden nachweislich festgehalten. -/
  aufzeichnungen : Bool
  /-- Z 3: Abholung für jene, die nicht bringen können oder wollen. -/
  abholung : Bool

/-- § 6 Abs 4 Satz 3: Die Genehmigung ist zu versagen, wenn zumindest eine Voraussetzung nicht eingehalten wird; `ja`: nichts spricht gegen die
    Genehmigung (eine Befugnis zur Versagung aus anderem Grund sagt das Gesetz nicht). -/
def genehmigung (s : Sonderbereich) : Wertung :=
  (if s.ueberwacht && s.aufzeichnungen && s.abholung then Wertung.ja else Wertung.nein).und s.angemesseneEntfernung

/-! ## Gebührenpflicht (§ 18 Abs 1 und 10) -/

/-- § 18 Abs 1 Satz 1: Muss die Gemeinde die Abfallgebühr einheben? `none` vor der Fassung. -/
def gebuehrPflichtig (stichtag : Datum) (statutarstadt : Bool) : Option Bool :=
  if fassungGilt stichtag then some (!statutarstadt) else none

/-- Der Beginn der Gebührenpflicht. -/
inductive Beginn where
  | ab (tag : Datum)
  /-- Die Sammlung beginnt im Monat des Inkrafttretens: Der Wortlaut lässt den ersten dieses Monats oder den ersten des nächsten Sammlungsmonats zu. -/
  | offen
  deriving DecidableEq, Repr

/-- § 18 Abs 10: Beginn mit Anfang des Monats, in dem die Sammlung erstmals stattfindet (nach Inkrafttreten der Abfallordnung). `none`, wenn die erste
    Sammlung vor dem Inkrafttreten liegt oder die Abfallordnung vor der Fassung in Kraft trat. -/
def gebuehrBeginn (inkraft ersteSammlung : Datum) : Option Beginn :=
  if !fassungGilt inkraft || Datum.lt ersteSammlung inkraft then none
  else if ersteSammlung.jahr == inkraft.jahr && ersteSammlung.monat == inkraft.monat then some .offen
  else some (.ab ⟨ersteSammlung.jahr, ersteSammlung.monat, 1⟩)

/-! ## Abbruchmeldung (§ 21 Abs 2) -/

/-- § 21 Abs 2: Muss die veranlassende Person Menge und Verbleib melden? `beendet`: Tag der Beendigung des Abbruchvorhabens; `bauanzeigeOderBewilligung`:
    anzeige- oder bewilligungspflichtig; `kg`: insgesamt angefallene Abbruchabfälle. `none` vor dem 1. August 2009. -/
def abbruchMeldepflichtig (beendet : Datum) (bauanzeigeOderBewilligung : Bool) (kg : Nat) : Option Bool :=
  if fassungGilt beendet then some (bauanzeigeOderBewilligung && decide (100000 < kg))
  else if Datum.le ⟨2009, 8, 1⟩ beendet then some bauanzeigeOderBewilligung
  else none

/-! ## Sätze -/

/-- 100 t: heute keine Meldepflicht, ein Kilo mehr schon; vor dem 18. August 2021 auch bei weniger. -/
theorem abbruch_schwelle :
    abbruchMeldepflichtig ⟨2026, 5, 1⟩ true 100000 = some false ∧
      abbruchMeldepflichtig ⟨2026, 5, 1⟩ true 100001 = some true ∧
      abbruchMeldepflichtig ⟨2026, 5, 1⟩ false 500000 = some false ∧
      abbruchMeldepflichtig ⟨2021, 8, 17⟩ true 1 = some true ∧
      abbruchMeldepflichtig ⟨2021, 8, 18⟩ true 1 = some false ∧
      abbruchMeldepflichtig ⟨2009, 7, 31⟩ true 500000 = none := by
  decide

/-- Wer heute melden muss, musste es vor der Novelle auch (bei gleicher Menge). -/
theorem abbruch_alt_weiter (b n : Datum) (h : Datum.le ⟨2009, 8, 1⟩ b = true) (h' : fassungGilt b = false) (a : Bool) (kg : Nat)
    (hn : abbruchMeldepflichtig n a kg = some true) (hg : fassungGilt n = true) : abbruchMeldepflichtig b a kg = some true := by
  unfold abbruchMeldepflichtig at hn ⊢
  simp [hg] at hn
  simp [h, h', hn.1]

example : abbruchMeldepflichtig ⟨2020, 1, 1⟩ true 200000 = some true :=
  abbruch_alt_weiter _ ⟨2026, 1, 1⟩ (by decide) (by decide) _ _ (by decide) (by decide)

theorem genehmigung_grenze :
    genehmigungNoetig 249 1000 = some false ∧ genehmigungNoetig 250 1000 = some true ∧
      genehmigungNoetig 0 0 = none ∧ genehmigungNoetig 5 4 = none := by
  decide

/-- Fehlt eine feststellbare Voraussetzung, ist zu versagen, auch wenn die Entfernung offen ist. -/
theorem fehlende_ueberwachung_versagt (s : Sonderbereich) (h : s.ueberwacht = false ∨ s.aufzeichnungen = false ∨ s.abholung = false) :
    genehmigung s = .nein := by
  cases s with
  | mk w a b c => cases w <;> cases a <;> cases b <;> cases c <;> simp_all [genehmigung, Wertung.und]

example : genehmigung ⟨.offen, false, true, true⟩ = .nein := fehlende_ueberwachung_versagt _ (Or.inl rfl)

theorem ooe_genehmigung_beispiele :
    genehmigung ⟨.ja, true, true, true⟩ = .ja ∧ genehmigung ⟨.nein, true, true, true⟩ = .nein ∧
      genehmigung ⟨.offen, true, true, true⟩ = .offen := by
  decide

theorem gebuehrpflicht_statutarstadt :
    gebuehrPflichtig ⟨2026, 1, 1⟩ true = some false ∧ gebuehrPflichtig ⟨2026, 1, 1⟩ false = some true ∧
      gebuehrPflichtig ⟨2021, 8, 17⟩ false = none := by
  decide

theorem gebuehr_beginn_beispiele :
    gebuehrBeginn ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ = some .offen ∧
      gebuehrBeginn ⟨2026, 3, 10⟩ ⟨2026, 5, 20⟩ = some (.ab ⟨2026, 5, 1⟩) ∧
      gebuehrBeginn ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = none ∧
      gebuehrBeginn ⟨2021, 8, 1⟩ ⟨2021, 9, 1⟩ = none := by
  decide

theorem gebuehr_im_monat_offen :
    gebuehrBeginn ⟨2026, 3, 10⟩ ⟨2026, 3, 20⟩ = some .offen := by
  decide

/-- Der 15. März 2026 war ein Sonntag: am 15. rechtzeitig, am 16. offen, am 17. verspätet. -/
theorem meldung_2025 :
    meldungRechtzeitig Grundlagen.Fristende.kalender2026 2025 ⟨2026, 3, 15⟩ = some .ja ∧
      meldungRechtzeitig Grundlagen.Fristende.kalender2026 2025 ⟨2026, 3, 16⟩ = some .offen ∧
      meldungRechtzeitig Grundlagen.Fristende.kalender2026 2025 ⟨2026, 3, 17⟩ = some .nein ∧
      meldungRechtzeitig Grundlagen.Fristende.kalender2026 2020 ⟨2021, 3, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.OoeAWG.Gemeinde
