import AustrianLawLean.GSVG.UebergangSchluss

/-!
# BSVG: Schlussbestimmungen der jüngsten Novellen (§§ 378, 406, 413, 417, 419, 419a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 378 (`NOR40269480`),
§ 413 (`NOR40269481`), § 417 (`NOR40275082`), § 419 (`NOR40280825`), § 419a (`NOR40280826`). § 406 (`NOR40259164`). BGBl. I Nr. 146/2026 ändert keine
dieser Bestimmungen.

Außer Kraft, nur ergänzend gelesen: § 24g in der Fassung vom 31. Dezember 2025, nicht im Stand geführt.

Personenkreis: je Funktion nach Zeitraum.

Zitate:
* **§ 378 Abs 2 BSVG:** „ein pauschales Honorar in Höhe von 15 Euro zu bezahlen. Zuzahlungen der Patientinnen und Patienten sind
  unzulässig.“
* **§ 413 Abs 2 BSVG:** „§ 378 samt Überschrift tritt mit 31. März 2027 außer Kraft.“
* **§ 406 Abs 3 BSVG:** „in Fällen, in denen die Pflichtversicherung oder die Beitragspflicht in der Pensionsversicherung nach
  diesem Bundesgesetz für die Jahre 2024 und 2025 erst nach dem 31. Dezember 2025 festgestellt wird, bleibt davon unberührt.“
* **§ 419 Abs 4 BSVG:** „§ 134 in der am 31. Dezember 2026 geltenden Fassung ist auf Zeiten einer die Pflichtversicherung
  begründenden Erwerbstätigkeit vor dem 1. Jänner 2027 weiterhin anzuwenden.“
* **§ 419a Abs 2 BSVG:** „für die Kalendermonate Oktober und November zu entrichten sind und bis zum 31. Jänner 2027 fällig werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 413 Abs 2 sagt ‚tritt mit 31. März 2027 außer Kraft‘. Das Modell zählt den 31. März 2027 noch mit (Außerkrafttreten mit
  Ablauf); für den Tag selbst ist die Lesart nicht ganz sicher.

## Befunde

* **Keine Beitragsgutschrift für Dezember 2026 (`bsvg_419a_gutschrift`):** Obwohl das vierte Quartal gemeint ist, zählen nur
  Oktober und November.

## Annahmen

* Ob eine Person vollversicherte Betriebsführerin, Betriebsführer oder persönlich haftende Gesellschafterin ist und ob die
  Beiträge für nach § 2 Abs 1 Z 1, 1a oder 2 bis 4 Pflichtversicherte sind, sind Eingaben.
* Beträge in Cent.

## Nicht modelliert

@nicht-modelliert p378/abs1: Berechtigung der Ärztinnen, Ärzte, Gruppenpraxen und Ambulatorien, auf Rechnung der Sozialversicherungsanstalt zu impfen; als Eingabe vorausgesetzt
@nicht-modelliert p378/abs2/satz3: Kostenersatz des Bundes an die Sozialversicherungsanstalt
@nicht-modelliert p419/abs1-3: Inkrafttreten und Außerkrafttreten
@nicht-modelliert p419/abs5: Evaluierung 2030
@nicht-modelliert p419a/abs5: Ersatz des Bundes an die Anstalt bis Februar 2028

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 378, 406, 413, 417, 419, 419a BSVG | `bsvg_419a_gutschrift`, `bsvg_378_frist`

namespace AustrianLawLean.BSVG.UebergangNovellen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 378 mit § 413 Abs 2: Impfung gegen SARS-CoV-2 bis 31. März 2027 -/

/-- § 378 Abs 2 und 3: Honorar in Cent für eine Impfung samt Aufklärung und Dokumentation, durch niedergelassene Ärztinnen und
    Ärzte oder eine öffentliche Impfstelle; `none` außerhalb des Zeitraums 1. April 2025 bis 31. März 2027 (§ 413 Abs 1 Z 4 und
    Abs 2) oder für andere Stellen.
    @key p378/abs2/satz1
    @key p378/abs3
    @key p413/abs2 -/
def honorar378 (berechtigteStelle : Bool) (tag : Datum) : Option Nat :=
  if berechtigteStelle && Datum.le ⟨2025, 4, 1⟩ tag && tag.le ⟨2027, 3, 31⟩ then some 1500 else none

/-- § 378 Abs 2 Satz 2: Darf von Patientinnen und Patienten eine Zuzahlung verlangt werden? Im Zeitraum `nein`; außerhalb sagt
    die Bestimmung nichts.
    @key p378/abs2/satz2 -/
def zuzahlung378 (tag : Datum) : Wertung :=
  if Datum.le ⟨2025, 4, 1⟩ tag && tag.le ⟨2027, 3, 31⟩ then nein else offen

/-! ## § 406 Abs 3 mit § 24g in der Fassung 2025: Beitragsübernahme für Pensionsbezieher 2024 und 2025 -/

/-- § 406 Abs 3 mit § 24g alt: Vom Bund übernommener Teil des Pensionsversicherungsbeitrags eines Jahres in Cent; für 2024 und 2025
    auch dann, wenn die Pflichtversicherung erst nach 2025 festgestellt wird. Wortgleich mit § 27g GSVG, von dort. `none` vor 2024.
    @key p406/abs3
 -/
def uebernahme24g (jahr : Nat) (eigenePension abMonatserstenNachRegelalter pflichtversicherteTaetigkeit : Bool)
    (versichertenAnteil geringfuegig : Nat) : Option Nat :=
  GSVG.UebergangSchluss.uebernahme27g jahr eigenePension abMonatserstenNachRegelalter pflichtversicherteTaetigkeit
    versichertenAnteil geringfuegig

/-- § 24g Abs 2 Satz 1 und 2 alt: Bei mehreren gleichzeitigen Erwerbstätigkeiten ist die Übernahme für den Monat auf Abs 1
    begrenzt; nicht gedeckte und nicht entrichtete Teile sind nachzuentrichten (Cent). `none`, wenn der Fall nicht vorliegt.
 -/
def nachentrichtung24g (jahr : Nat) (mehrereTaetigkeiten eigenePension abMonatserstenNachRegelalter pflichtversicherteTaetigkeit : Bool)
    (versichertenAnteil geringfuegig entrichtet : Nat) : Option Nat :=
  GSVG.UebergangSchluss.nachentrichtung27g jahr mehrereTaetigkeiten eigenePension abMonatserstenNachRegelalter
    pflichtversicherteTaetigkeit versichertenAnteil geringfuegig entrichtet

/-! ## § 417: Minderung der Überweisungen 2026 bis 2030 -/

/-- § 417: Um so viele Cent werden die nach § 26 Abs 2 zu überweisenden Beträge eines Jahres reduziert; `none` außerhalb von 2026
    bis 2030.
    @key p417 -/
def kuerzung417 (jahr : Nat) : Option Nat :=
  match jahr with
  | 2026 => some 6470000000
  | 2027 => some 6720000000
  | 2028 => some 6930000000
  | 2029 => some 7080000000
  | 2030 => some 7350000000
  | _ => none

/-! ## § 419 Abs 4: besondere Höherversicherung für Tätigkeit vor 2027 -/

/-- § 419 Abs 4: Gilt § 134 (Fassung vom 31. Dezember 2026) für Zeiten einer die Pflichtversicherung begründenden Erwerbstätigkeit?
    Nur vor 2027.
    @key p419/abs4 -/
def p134Weiter (erwerbstaetigkeitAm : Datum) : Bool := erwerbstaetigkeitAm.lt ⟨2027, 1, 1⟩

/-! ## § 419a: Beitragsgutschrift für Oktober und November 2026 -/

/-- § 419a Abs 1 bis 4: Gilt ein Beitrag (KV samt Zusatzbeitrag, PV oder UV) im Ausmaß der Gutschrift als entrichtet? Nur
    Anspruchsberechtigte (`berechtigt`: nach § 2 Abs 1 vollversicherte Betriebsführer oder persönlich haftende Gesellschafter),
    für Beiträge für im vierten Quartal 2026 nach § 2 Abs 1 Z 1, 1a, 2 bis 4 Pflichtversicherte, für Oktober oder November 2026,
    fällig bis 31. Jänner 2027. Spätere Änderungen des Sachverhalts ändern nichts (Abs 3). Ergebnis: gutgeschriebener Betrag in
    Cent.
    @key p419a/abs1
    @key p419a/abs2
    @key p419a/abs3
    @key p419a/abs4 -/
def gutschrift419a (berechtigt versicherteGruppe : Bool) (jahr monat : Nat) (faellig : Datum) (beitragCent : Nat) : Nat :=
  if berechtigt && versicherteGruppe && jahr == 2026 && (monat == 10 || monat == 11) && faellig.le ⟨2027, 1, 31⟩ then
    beitragCent
  else 0

/-! ## Sätze -/

/-- § 378: 15 Euro vom 1. April 2025 bis 31. März 2027, keine Zuzahlung. -/
theorem bsvg_378_frist :
    honorar378 true ⟨2025, 3, 31⟩ = none ∧ honorar378 true ⟨2025, 4, 1⟩ = some 1500 ∧ honorar378 true ⟨2027, 3, 31⟩ = some 1500 ∧
    honorar378 true ⟨2027, 4, 1⟩ = none ∧ honorar378 false ⟨2026, 1, 1⟩ = none ∧ zuzahlung378 ⟨2025, 4, 1⟩ = nein ∧
    zuzahlung378 ⟨2027, 3, 31⟩ = nein ∧ zuzahlung378 ⟨2027, 4, 1⟩ = offen ∧ zuzahlung378 ⟨2025, 3, 31⟩ = offen := by decide

/-- § 419a: Oktober und November 2026, fällig bis 31. Jänner 2027; Dezember nicht. -/
theorem bsvg_419a_gutschrift :
    gutschrift419a true true 2026 10 ⟨2027, 1, 31⟩ 30000 = 30000 ∧ gutschrift419a true true 2026 11 ⟨2027, 1, 31⟩ 30000 = 30000 ∧
    gutschrift419a true true 2026 12 ⟨2027, 1, 31⟩ 30000 = 0 ∧ gutschrift419a true true 2026 9 ⟨2027, 1, 31⟩ 30000 = 0 ∧
    gutschrift419a true true 2027 10 ⟨2027, 1, 31⟩ 30000 = 0 ∧ gutschrift419a true true 2026 10 ⟨2027, 2, 1⟩ 30000 = 0 ∧
    gutschrift419a false true 2026 10 ⟨2027, 1, 31⟩ 30000 = 0 ∧ gutschrift419a true false 2026 10 ⟨2027, 1, 31⟩ 30000 = 0 := by
  decide

theorem bsvg_uebergang_novellen_beispiele :
    uebernahme24g 2025 true true true 100000 55000 = GSVG.UebergangSchluss.uebernahme27g 2025 true true true 100000 55000 ∧
    uebernahme24g 2025 true true true 100000 55000 = some 11275 ∧ uebernahme24g 2025 false true true 100000 55000 = some 0 ∧
    uebernahme24g 2023 true true true 100000 55000 = none ∧
    nachentrichtung24g 2025 true true true true 100000 55000 2000 = some 86725 ∧
    nachentrichtung24g 2025 false true true true 100000 55000 2000 = none ∧
    kuerzung417 2025 = none ∧ kuerzung417 2026 = some 6470000000 ∧ kuerzung417 2027 = some 6720000000 ∧
    kuerzung417 2028 = some 6930000000 ∧ kuerzung417 2029 = some 7080000000 ∧ kuerzung417 2030 = some 7350000000 ∧
    kuerzung417 2031 = none ∧ p134Weiter ⟨2026, 12, 31⟩ = true ∧ p134Weiter ⟨2027, 1, 1⟩ = false := by decide

end AustrianLawLean.BSVG.UebergangNovellen
