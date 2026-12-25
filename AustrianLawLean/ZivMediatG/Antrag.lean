import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Antrag auf Eintragung in die Liste der Mediatoren, Prüfung, Liste, Fortbildungszeitraum (§§ 8, 9 Abs 2, 11, 12, 20, 33 ZivMediatG)

Zivilrechts-Mediations-Gesetz (ZivMediatG), BGBl. I Nr. 29/2003, Gesetzesnummer 20002753. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 8 (`NOR40041413`), § 9 (`NOR40041414`), § 11 (`NOR40041416`), § 12 (`NOR40041417`), § 20
(`NOR40223004`, ab 1. 1. 2022; die Fassung vom 16. 3. 2020 bis 31. 12. 2021 `NOR40223002`), § 33 (`NOR40240417`).

Zitate:
* **§ 11 Abs 2 Satz 2 ZivMediatG:** „Die Vertrauenswürdigkeit ist, sofern sie nicht gesetzliche Voraussetzung der sonstigen beruflichen Tätigkeit des Bewerbers ist, durch eine Strafregisterbescheinigung nachzuweisen, die nicht älter als drei Monate ist und in der keine Verurteilung aufscheint, die eine verlässliche Tätigkeit als Mediator zweifelhaft erscheinen lässt.“
* **§ 12 Abs 1 Satz 2 und 3 ZivMediatG:** „Erforderlichenfalls hat er den Bewerber zu einer Ergänzung innerhalb einer angemessenen Frist aufzufordern. Die ungerechtfertigte Nichtbefolgung dieser Aufforderung gilt als Zurückziehung des Antrags.“
* **§ 12 Abs 2 ZivMediatG:** „Liegt die Voraussetzung nach § 10 nicht offensichtlich vor, so kann der Bundesminister für Justiz ein Gutachten des Ausschusses für Mediation einholen.“
* **§ 12 Abs 3 Satz 2 ZivMediatG:** „Die ungerechtfertigte Nichtbefolgung der Ladung gilt als Zurückziehung des Antrags.“
* **§ 20 zweiter Satz ZivMediatG** (Fassung `NOR40223002`): „Endet dieser Zeitraum vor dem 1. Jänner 2021, so wird er bis zum 31. Dezember 2021 verlängert.“
* **§ 33 Abs 6 ZivMediatG:** „§ 20 zweiter Satz in der Fassung BGBl. I Nr. 30/2020 tritt mit 16. März 2020 in Kraft und mit Ablauf des 31. Dezember 2021 außer Kraft. Er ist in dieser Fassung auf Fristen anzuwenden, die bis zum Inkrafttreten dieser Bestimmung noch nicht abgelaufen sind.“
* **§ 33 Abs 4 ZivMediatG:** „Anträge nach § 11 können ab 1. März 2004 gestellt und bewilligt werden; die Eintragung in die Liste wird erst ab 1. Mai 2004 wirksam.“

## Geltungsbeginn

Die §§ 8, 9, 11 und 12 gelten seit 1. Mai 2004 in der unveränderten Fassung; Anträge konnten ab 1. März 2004 gestellt werden
(§ 33 Abs 4). § 20 hatte vom 16. März 2020 bis 31. Dezember 2021 einen zweiten Satz (`zeitraumEnde`).

## Lesarten

* **„Nicht älter als drei Monate“** (§ 11 Abs 2): Das Gesetz sagt nicht, an welchem Tag die Bescheinigung nicht älter sein darf. Das
  Modell nimmt den Tag des Antrags (**Lesart**). Es ist ein Alter, keine Frist zu einer Handlung; ein freier Tag verschiebt nichts.
  Ausgestellt am 15. 9. reicht für einen Antrag bis 15. 12. (`Datum.plusMonate`).
* **Fortbildungszeitraum 2020** (§ 20 zweiter Satz, § 33 Abs 6): „auf Fristen anzuwenden, die bis zum Inkrafttreten dieser
  Bestimmung noch nicht abgelaufen sind“: Ein Zeitraum, der am 16. März 2020 oder später endet, ist noch nicht abgelaufen; einer, der am 15. März 2020
  endet, ist abgelaufen (**Lesart**: das Ende des Tages gehört zum Zeitraum). Die Verlängerung wirkt nach dem Außerkrafttreten
  weiter, weil sie das Ende des Zeitraums verschoben hat (**Lesart**). Ob der nächste Fünfjahreszeitraum dann später beginnt, sagt der
  Text nicht; das Modell rechnet ihn nicht.
* **Gutachten (§ 12 Abs 2):** Nur für den Fall, dass § 10 nicht offensichtlich vorliegt, gibt der Text die Befugnis; liegt es
  offensichtlich vor, sagt Abs 2 nichts (`none`, kein Verbot).
* **Nichtbefolgung** (§ 12 Abs 1 und 3): „ungerechtfertigt“ ist eine Wertung.

## Rechtsprechung

Abgefragt am 25. 12. 2026: VwGH zu `ZivMediatG 2003 §11` (2 Rechtssätze: Ra 2020/03/0048 L02 und 2006/06/0220 X03), §12 (0),
§33 (0); VfGH zum ZivMediatG (0); Justiz zum ZivMediatG (0).

* **VwGH 2006/06/0220** (`ECLI:AT:VWGH:2010:2006060220.X03`; § 11 Abs 2): »Auch für einen Antragsteller gemäß § 34 ZivMediatG 2003 gilt gemäß § 11 Abs. 2 leg. cit., dass die Voraussetzung der fachlichen Qualifikation durch entsprechende Urkunden, wie Zeugnisse, Bestätigungen und Berufsdiplome nachzuweisen ist«.

## Befunde

* **Die Strafregisterbescheinigung entfällt nur, wo der andere Beruf die Vertrauenswürdigkeit selbst verlangt**
  (`strafregister_entfaellt`); Verurteilungen, die das Vertrauen nicht in Zweifel ziehen, schaden nicht (`strafregisterGenuegt`).
* **Wessen Fortbildungszeitraum vom 16. März 2020 bis 31. Dezember 2020 endete, hatte bis 31. Dezember 2021 Zeit**
  (`zeitraum_grenzen_mediat`).

## Nicht modelliert

* Welche Urkunden die Voraussetzungen nach §§ 9 und 10 belegen (§ 11 Abs 2 Satz 1): Eingabe `urkunden`.
* Die Angemessenheit der Ergänzungsfrist (§ 12 Abs 1): Eingabe, ob sie versäumt wurde.
* Der Bescheid und die Versagung (§ 13 Abs 1): in `ZivMediatG.Eintragung`.
* § 8 Satz 4 (elektronische Kundmachung): Vollzug.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9 Abs 2, 11, 12, 20, 33 ZivMediatG | `antrag_vollstaendig_gdw`, `strafregister_grenzen`, `zurueckgezogen_gdw`, `zeitraum_grenzen_mediat`

namespace AustrianLawLean.ZivMediatG.Antrag

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Strafregisterbescheinigung (§ 11 Abs 2 Satz 2) -/

/-- Die vorgelegte Bescheinigung. -/
structure Strafregister where
  /-- Tag der Ausstellung. -/
  ausstellung : Datum
  /-- Es scheint eine Verurteilung auf, die eine verlässliche Tätigkeit als Mediator zweifelhaft erscheinen lässt (Wertung). -/
  zweifelhafteVerurteilung : Wertung
  deriving DecidableEq, Repr

/-- Die Bescheinigung ist am Antragstag nicht älter als drei Monate (**Lesart**: Stichtag ist der Antrag). -/
def nichtZuAlt (ausstellung antrag : Datum) : Bool := Datum.le antrag (Datum.plusMonate ausstellung 3)

/-- **§ 11 Abs 2 Satz 2:** Ist die Vertrauenswürdigkeit durch die Bescheinigung nachgewiesen? Ist sie schon gesetzliche Voraussetzung
    der sonstigen Berufstätigkeit, verlangt Abs 2 keine (`gesetzlicheVoraussetzung`, Ergebnis `none`; über die Vertrauenswürdigkeit selbst
    ist damit nichts gesagt). Sonst muss eine vorgelegt sein, nicht zu alt, und keine
    zweifelhafte Verurteilung zeigen. -/
def strafregisterGenuegt (gesetzlicheVoraussetzung : Bool) (b : Option Strafregister) (antrag : Datum) : Option Wertung :=
  if gesetzlicheVoraussetzung then none
  else match b with
    | none => some .nein
    | some s => some <| Wertung.und (Wertung.ofBool (nichtZuAlt s.ausstellung antrag)) (Wertung.nicht s.zweifelhafteVerurteilung)

/-- **Ohne gesetzliche Voraussetzung des Berufs braucht es die Bescheinigung**, mit ihr nicht. -/
theorem strafregister_entfaellt (antrag : Datum) :
    strafregisterGenuegt true none antrag = none ∧ strafregisterGenuegt false none antrag = some .nein := by
  simp [strafregisterGenuegt]

/-- Eine einwandfreie Bescheinigung vom 15. September 2026. -/
def musterBescheinigung : Strafregister := { ausstellung := ⟨2026, 9, 15⟩, zweifelhafteVerurteilung := .nein }

/-- **Grenze von drei Monaten (beide Seiten):** Antrag am 15. 12. 2026 reicht, am 16. 12. nicht; eine zweifelhafte Verurteilung
    schadet, eine offene lässt offen. -/
theorem strafregister_grenzen :
    strafregisterGenuegt false (some musterBescheinigung) ⟨2026, 12, 15⟩ = some .ja ∧
    strafregisterGenuegt false (some musterBescheinigung) ⟨2026, 12, 16⟩ = some .nein ∧
    strafregisterGenuegt false (some { musterBescheinigung with zweifelhafteVerurteilung := .ja }) ⟨2026, 9, 20⟩ = some .nein ∧
    strafregisterGenuegt false (some { musterBescheinigung with zweifelhafteVerurteilung := .offen }) ⟨2026, 9, 20⟩ = some .offen := by
  decide

/-- **Die Lesart „Antragstag“ macht einen Unterschied:** Eine Bescheinigung vom 15. 9. 2026 ist beim Antrag am 15. 12. 2026 nicht zu
    alt, am 20. 1. 2027 (möglicher Tag der Entscheidung) wäre sie es. -/
theorem lesart_antragstag :
    nichtZuAlt ⟨2026, 9, 15⟩ ⟨2026, 12, 15⟩ = true ∧ nichtZuAlt ⟨2026, 9, 15⟩ ⟨2027, 1, 20⟩ = false := by decide

/-! ## Inhalt und Beilagen des Antrags (§ 8, § 9 Abs 2, § 11) -/

/-- Der Antrag auf Eintragung; die Angaben nach § 8 (Satz 2), § 9 Abs 2 und die Beilagen nach § 11. -/
structure Antrag where
  /-- § 11 Abs 1: Der Antrag ist schriftlich. -/
  schriftlich : Bool
  /-- § 8: Vor- und Familienname, Geburtstag. -/
  nameUndGeburtstag : Bool
  /-- § 8: Bezeichnung des sonstigen Berufs. -/
  sonstigerBeruf : Bool
  /-- § 8: Arbeitsanschrift. -/
  arbeitsanschrift : Bool
  /-- § 8: Der Bewerber führt einen akademischen Grad. -/
  hatGrad : Bool
  /-- § 8: Der akademische Grad ist angegeben. -/
  gradAngegeben : Bool
  /-- § 9 Abs 2: Die Räumlichkeiten der Mediation sind angegeben. -/
  raeumlichkeiten : Bool
  /-- § 11 Abs 2 Satz 1: Urkunden zu den Voraussetzungen nach §§ 9 und 10 liegen bei. -/
  urkunden : Bool
  /-- § 11 Abs 3: Darstellung der bisherigen beruflichen Tätigkeit. -/
  berufsdarstellung : Bool
  /-- § 11 Abs 3: Darstellung des Ausbildungsweges als Mediator. -/
  ausbildungsweg : Bool
  /-- § 11 Abs 3: Aufstellung der Einrichtungen, bei denen die Ausbildung absolviert wurde. -/
  einrichtungen : Bool
  deriving DecidableEq, Repr

/-- Was an einem Antrag fehlen kann. -/
inductive Mangel where
  | schriftform
  | name
  | beruf
  | anschrift
  | grad
  | raeumlichkeiten
  | urkunden
  | berufsdarstellung
  | ausbildungsweg
  | einrichtungen
  deriving DecidableEq, Repr

/-- Die Mängel des Antrags. Der Tätigkeitsbereich ist freiwillig (§ 8 Satz 3) und fehlt nie. -/
def Antrag.maengel (a : Antrag) : List Mangel :=
  (if a.schriftlich then [] else [.schriftform]) ++
  (if a.nameUndGeburtstag then [] else [.name]) ++
  (if a.sonstigerBeruf then [] else [.beruf]) ++
  (if a.arbeitsanschrift then [] else [.anschrift]) ++
  (if a.hatGrad && !a.gradAngegeben then [.grad] else []) ++
  (if a.raeumlichkeiten then [] else [.raeumlichkeiten]) ++
  (if a.urkunden then [] else [.urkunden]) ++
  (if a.berufsdarstellung then [] else [.berufsdarstellung]) ++
  (if a.ausbildungsweg then [] else [.ausbildungsweg]) ++
  (if a.einrichtungen then [] else [.einrichtungen])

/-- Ein vollständiger Antrag ohne akademischen Grad. -/
def musterAntrag : Antrag :=
  { schriftlich := true, nameUndGeburtstag := true, sonstigerBeruf := true, arbeitsanschrift := true, hatGrad := false,
    gradAngegeben := false, raeumlichkeiten := true, urkunden := true, berufsdarstellung := true, ausbildungsweg := true,
    einrichtungen := true }

/-- **Vollständigkeit:** Ohne Mängel ist der Antrag genau dann, wenn alles Verlangte da ist; der Grad nur, wenn es einen gibt. -/
theorem antrag_vollstaendig_gdw (a : Antrag) :
    a.maengel = [] ↔ a.schriftlich = true ∧ a.nameUndGeburtstag = true ∧ a.sonstigerBeruf = true ∧ a.arbeitsanschrift = true ∧
      (a.hatGrad = true → a.gradAngegeben = true) ∧ a.raeumlichkeiten = true ∧ a.urkunden = true ∧
      a.berufsdarstellung = true ∧ a.ausbildungsweg = true ∧ a.einrichtungen = true := by
  obtain ⟨s, n, b, an, h, g, r, u, bd, aw, e⟩ := a
  cases s <;> cases n <;> cases b <;> cases an <;> cases h <;> cases g <;> cases r <;> cases u <;> cases bd <;> cases aw <;>
    cases e <;> decide

/-- Ein fehlender Grad ist nur dann ein Mangel, wenn es einen gibt; jede andere fehlende Angabe ist einer. -/
theorem antrag_maengel_beispiele :
    musterAntrag.maengel = [] ∧ { musterAntrag with hatGrad := true }.maengel = [.grad] ∧
    { musterAntrag with hatGrad := true, gradAngegeben := true }.maengel = [] ∧
    { musterAntrag with raeumlichkeiten := false, einrichtungen := false }.maengel = [.raeumlichkeiten, .einrichtungen] := by
  decide

/-! ## Aufforderung und Ladung (§ 12 Abs 1 und 3) -/

/-- § 12 Abs 1 und 3: Gilt der Antrag als zurückgezogen? Nur, wenn die Aufforderung (Ergänzung) oder Ladung (Anhörung) nicht befolgt
    wurde und die Nichtbefolgung ungerechtfertigt ist. -/
def giltAlsZurueckgezogen (befolgt : Bool) (gerechtfertigt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!befolgt)) (Wertung.nicht gerechtfertigt)

/-- **Zurückziehung genau bei ungerechtfertigter Nichtbefolgung.** -/
theorem zurueckgezogen_gdw (befolgt : Bool) (g : Wertung) :
    giltAlsZurueckgezogen befolgt g = .ja ↔ befolgt = false ∧ g = .nein := by
  cases befolgt <;> cases g <;> decide

/-- Befolgt: nie zurückgezogen; offene Rechtfertigung: offen. -/
theorem zurueckgezogen_beispiele :
    giltAlsZurueckgezogen true .nein = .nein ∧ giltAlsZurueckgezogen false .ja = .nein ∧
    giltAlsZurueckgezogen false .offen = .offen ∧ giltAlsZurueckgezogen false .nein = .ja := by decide

/-- § 12 Abs 2: Darf der Bundesminister für Justiz ein Gutachten des Ausschusses einholen? `some true`, wenn § 10 nicht offensichtlich
    vorliegt; sonst `none` (Abs 2 sagt dazu nichts). -/
def gutachtenBefugnis (offensichtlich : Bool) : Option Bool := if offensichtlich then none else some true

theorem gutachten_faelle_mediat : gutachtenBefugnis false = some true ∧ gutachtenBefugnis true = none := by decide

/-! ## Wirksamkeit der Eintragung (§ 33 Abs 4) -/

/-- § 33 Abs 4: Ab wann wirkt eine am `bewilligt` bewilligte Eintragung? Nie vor dem 1. Mai 2004; `none` für eine Bewilligung vor
    dem 1. März 2004, die das Gesetz nicht vorsieht. -/
def wirksamAb (bewilligt : Datum) : Option Datum :=
  if Datum.lt bewilligt ⟨2004, 3, 1⟩ then none
  else if Datum.lt bewilligt ⟨2004, 5, 1⟩ then some ⟨2004, 5, 1⟩ else some bewilligt

theorem wirksam_grenzen_mediat :
    wirksamAb ⟨2004, 2, 29⟩ = none ∧ wirksamAb ⟨2004, 3, 1⟩ = some ⟨2004, 5, 1⟩ ∧ wirksamAb ⟨2004, 4, 30⟩ = some ⟨2004, 5, 1⟩ ∧
    wirksamAb ⟨2004, 5, 1⟩ = some ⟨2004, 5, 1⟩ ∧ wirksamAb ⟨2026, 12, 14⟩ = some ⟨2026, 12, 14⟩ := by decide

/-! ## Fortbildungszeitraum: Verlängerung 2020 (§ 20 zweiter Satz, § 33 Abs 6) -/

/-- Das Ende des Fünfjahreszeitraums der Fortbildung, das nach § 20 zweiter Satz (Fassung 2020) gilt: Zeiträume, die am 16. März 2020
    noch nicht abgelaufen waren und vor dem 1. Jänner 2021 endeten, enden am 31. Dezember 2021. -/
def zeitraumEnde (ende : Datum) : Datum :=
  if Datum.le ⟨2020, 3, 16⟩ ende && Datum.lt ende ⟨2021, 1, 1⟩ then ⟨2021, 12, 31⟩ else ende

/-- **Grenzen (beide Seiten):** 15. 3. 2020 (abgelaufen) und 1. 1. 2021 bleiben; 16. 3. 2020 und 31. 12. 2020 werden bis
    31. 12. 2021 verlängert. -/
theorem zeitraum_grenzen_mediat :
    zeitraumEnde ⟨2020, 3, 15⟩ = ⟨2020, 3, 15⟩ ∧ zeitraumEnde ⟨2020, 3, 16⟩ = ⟨2021, 12, 31⟩ ∧
    zeitraumEnde ⟨2020, 12, 31⟩ = ⟨2021, 12, 31⟩ ∧ zeitraumEnde ⟨2021, 1, 1⟩ = ⟨2021, 1, 1⟩ ∧
    zeitraumEnde ⟨2026, 6, 30⟩ = ⟨2026, 6, 30⟩ := by decide

/-- Der Zeitraum ist am `stichtag` abgelaufen (mit der Verlängerung 2020): der Stichtag liegt nach dem letzten Tag. Damit lässt sich
    das Feld `fortbildungszeitraumAbgelaufen` in `ZivMediatG.Eintragung` füllen. -/
def zeitraumAbgelaufen (ende stichtag : Datum) : Bool := Datum.lt (zeitraumEnde ende) stichtag

theorem abgelaufen_beispiele :
    zeitraumAbgelaufen ⟨2020, 6, 30⟩ ⟨2021, 12, 31⟩ = false ∧ zeitraumAbgelaufen ⟨2020, 6, 30⟩ ⟨2022, 1, 1⟩ = true ∧
    zeitraumAbgelaufen ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = true ∧ zeitraumAbgelaufen ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = false := by
  decide

end AustrianLawLean.ZivMediatG.Antrag
