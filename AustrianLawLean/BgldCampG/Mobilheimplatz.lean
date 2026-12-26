import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz: Mobilheimplatz — Widmung, Bauwerke, Gerätehütten, Gestaltung, Freiflächen, Abstellplätze (§§ 21, 23 bis 26, 28 Abs 3)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 23. Dezember 2026 und künftige Fassung vom 1. Jänner 2027 (LGBl. Nr. 91/2026), CC BY 4.0. Gesetzesnummer `10000156`. Dokumentnummern: § 21 `LBG40019961` / ab 2027 `LBG40029899`, § 23 `LBG40019962`, § 24 `LBG40019963`, § 25 `LBG40019964`, § 26 `LBG40003973` / `LBG40029900`, § 28 `LBG40022434`. Ergänzt `BgldCampG.Bewilligung` (Abstand, Höhe, Dachfläche).

Zitate (wörtlich):
* **§ 23 Abs 2 Satz 2:** „An der Straßenfluchtlinie sind zumindest an drei Seiten freistehende Gerätehütten auch in der Abstandsfläche zulässig, wenn zum Mobilheim im engeren Sinn ein Mindestabstand von zwei Meter gewährleistet ist, und die Gerätehütte an der Straßenfluchtlinie steht.“
* **§ 24 Abs 2:** „Mobilheime dürfen nicht unterkellert und nur eingeschossig sein. Dachterrassen sind nicht zulässig. Sonstige Terrassen dürfen nicht über der Fußbodenoberkante des Mobilheimes liegen. Fundamentplatten und Streifenfundamente sind unzulässig.“
* **§ 24 Abs 4:** „Ein neues Mobilheim darf eine Energiekennzahl von 180 kWh/m², die durch einen Energieausweis im Sinne der OIB-Richtlinie 6, Ausgabe März 2015, nachzuweisen ist, nicht überschreiten.“
* **§ 25 Abs 2:** „Aufstellplätze und Gemeinschaftsflächen dürfen zur Abgrenzung untereinander bis zu einer Höhe von einem Meter eingefriedet sein. Lebende Zäune, Hecken und dgl. dürfen nicht höher als zwei Meter sein, wenn hierdurch das einheitliche Erscheinungsbild des Mobilheimplatzes nicht beeinträchtigt wird. Einfriedungen in Massivbauweise sind nicht gestattet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

§§ 23 Abs 2, 24 und 25 Abs 2 seit 17. Juli 2018; § 21 in dieser Fassung seit 17. Juli 2018, die Fassung ab 2027 seit 1. Jänner 2027; § 26 seit 29. Jänner 2004; § 28 Abs 3 in der geltenden Fassung seit 1. Jänner 2022 (frühere Fassungen nicht gelesen). Vorher `none`. Für bestehende Mobilheime gelten §§ 23 Abs 2 und 24 nach § 31 Abs 3 nicht ohne Weiteres (siehe `BgldCampG.Bewilligung`): Die Funktionen zur Gestaltung eines Mobilheims verlangen den Tag seiner Aufstellung.

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden (Abfragen wie in `BgldCampG.Verfahren`; LVwG Burgenland E 217/14/2025.001/004 betrifft die Wasserleitungsgebühr, nicht die Gestaltung).

## Befunde

* **Bauwerke sind die Ausnahme (`bauwerk_erlaubt`):** Auf Mobilheimplätzen dürfen Bauwerke nur den in § 21 Abs 2 genannten Zwecken dienen; ein Mobilheim, das dem Gesetz und den Richtlinien des Betreibers entspricht, gilt nicht als Bauwerk.
* **Lebende Zäune dürfen doppelt so hoch sein wie andere (`einfriedung_grenze`):** 1 m für die Einfriedung, 2 m für Hecken, aber nur, wenn das Erscheinungsbild nicht beeinträchtigt wird; Massivbauweise nie.
* **Die Energiekennzahl gilt nur für neue Mobilheime (`energie_grenze`):** 180 kWh/m² sind zulässig, mehr nicht; für bestehende gibt das Modell `none`.
* **Die Gerätehütte darf in die Abstandsfläche nur an der Straße (`huette_grenze`):** Sie braucht drei freie Seiten, die Lage an der Straßenfluchtlinie und 2 m zum Mobilheim im engeren Sinn.

**Annahmen (Lesarten):** (1) „bis zu einer Höhe von einem Meter“ und „nicht höher als zwei Meter“ schließen die Grenze ein. (2) „bestehende und noch funktionstüchtige Ausgestaltungen der Bodenunterkonstruktion“ sind vom Fundamentverbot ausgenommen; die Ausnahme wird als Eingabe geführt. (3) „Zahl von Abstellplätzen“ rechnet je Aufstellplatz ohne Parkmöglichkeit einen.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

§ 19 Abs 2 (keine Bewilligung nach dem Baugesetz und dem Naturschutz- und Landschaftspflegegesetz für das Aufstellen auf Mobilheimplätzen) und § 30 (eigener Wirkungsbereich der Gemeinde, für den Rechtsweg bedeutsam). Die Anforderungen an Sicherheit, Festigkeit, Brandschutz und Hygiene (§ 24 Abs 4 Satz 1), Lagerung und Kennzeichnung von Flüssiggas (§ 24 Abs 5) und die Verordnung nach § 24 Abs 6, die Aufstellungs- und Gestaltungsrichtlinien (§ 24 Abs 7), der Aufstellplan (§ 22), die Erhaltung der Verkehrswege (§ 26 Abs 3), das Verbot von Bauteilen über die Pachtparzelle und die Zustimmung des Betreibers nach § 27 Abs 1 bis 3. § 28 Abs 4 und 5 (COVID) wurden nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 23 Abs 2, 24 Abs 2, 4 und 6, 25 Abs 2, 26, 28 Abs 3 BgldCampG: Gestaltung des Mobilheimplatzes | `bauwerk_erlaubt`, `huette_grenze`, `energie_grenze`, `einfriedung_grenze`, `abstellplaetze_beispiel`

namespace AustrianLawLean.BgldCampG.Mobilheimplatz

open AustrianLawLean.Grundlagen (Datum)

/-- §§ 23 bis 25 in der geltenden Fassung seit 17. Juli 2018. -/
def vor2018 (d : Datum) : Bool := Datum.lt d ⟨2018, 7, 17⟩

/-! ## Bauwerke auf dem Platz (§ 21 Abs 2) -/

/-- Zweck eines Bauwerks auf dem Mobilheimplatz. -/
inductive Zweck where
  | taeglicheVersorgung
  | trinkwasser
  | energie
  | abwasser
  | zentraleSanitaeranlage
  | abstellenKraftfahrzeuge
  | zentraleGeraeteAufbewahrung
  | einfriedungNachPar25
  | anderer
  deriving DecidableEq

/-- § 21 Abs 2: Darf ein Bauwerk dieses Zwecks errichtet werden? Ein den Regeln entsprechendes Mobilheim gilt nicht als Bauwerk (`entsprechendesMobilheim`). -/
def bauwerkErlaubt (stichtag : Datum) (z : Zweck) (entsprechendesMobilheim : Bool) : Option Bool :=
  if vor2018 stichtag then none else some (entsprechendesMobilheim || z != .anderer)

theorem bauwerk_erlaubt :
    bauwerkErlaubt ⟨2026, 12, 23⟩ .trinkwasser false = some true ∧
      bauwerkErlaubt ⟨2026, 12, 23⟩ .anderer false = some false ∧
      bauwerkErlaubt ⟨2026, 12, 23⟩ .anderer true = some true ∧
      bauwerkErlaubt ⟨2018, 7, 16⟩ .anderer false = none := by
  decide

/-! ## Gerätehütte an der Straßenfluchtlinie (§ 23 Abs 2 Satz 2) -/

/-- § 23 Abs 2 Satz 2: Darf die Gerätehütte in der Abstandsfläche stehen? `freieSeiten`: Zahl der freistehenden Seiten; `abstandZumMobilheimCm`: Abstand zum Mobilheim im engeren Sinn. -/
def huetteInAbstandsflaecheZulaessig (aufgestellt : Datum) (freieSeiten abstandZumMobilheimCm : Nat)
    (anStrassenfluchtlinie : Bool) : Option Bool :=
  if vor2018 aufgestellt then none
  else some (anStrassenfluchtlinie && decide (3 ≤ freieSeiten) && decide (200 ≤ abstandZumMobilheimCm))

theorem huette_grenze :
    huetteInAbstandsflaecheZulaessig ⟨2026, 12, 23⟩ 3 200 true = some true ∧
      huetteInAbstandsflaecheZulaessig ⟨2026, 12, 23⟩ 2 200 true = some false ∧
      huetteInAbstandsflaecheZulaessig ⟨2026, 12, 23⟩ 3 199 true = some false ∧
      huetteInAbstandsflaecheZulaessig ⟨2026, 12, 23⟩ 4 300 false = some false := by
  decide

/-! ## Unterbau und Geschoße (§ 24 Abs 2) -/

/-- Tatsachen zum Bau eines Mobilheims (§ 24 Abs 2). -/
structure Bauweise where
  unterkellert : Bool
  geschosse : Nat
  dachterrasse : Bool
  terrasseUeberFussbodenoberkante : Bool
  fundamentplatteOderStreifenfundament : Bool
  bestehendeFunktionstuechtigeUnterkonstruktion : Bool
  windkraftanlage : Bool

/-- § 24 Abs 2: Ist die Bauweise zulässig? Punktfundamente sind erlaubt und daher keine Eingabe; die Platte oder das Streifenfundament ist nur als bestehende, funktionstüchtige Unterkonstruktion geduldet. -/
def bauweiseZulaessig (aufgestellt : Datum) (b : Bauweise) : Option Bool :=
  if vor2018 aufgestellt then none
  else some (!b.unterkellert && decide (b.geschosse ≤ 1) && !b.dachterrasse && !b.terrasseUeberFussbodenoberkante &&
    (!b.fundamentplatteOderStreifenfundament || b.bestehendeFunktionstuechtigeUnterkonstruktion) &&
    !b.windkraftanlage)

/-- Ein eingeschoßiges Mobilheim auf Punktfundamenten. -/
def beispielBauweise : Bauweise := ⟨false, 1, false, false, false, false, false⟩

theorem bauweise_beispiel :
    bauweiseZulaessig ⟨2026, 12, 23⟩ beispielBauweise = some true ∧
      bauweiseZulaessig ⟨2026, 12, 23⟩ { beispielBauweise with geschosse := 2 } = some false ∧
      bauweiseZulaessig ⟨2026, 12, 23⟩ { beispielBauweise with fundamentplatteOderStreifenfundament := true }
        = some false ∧
      bauweiseZulaessig ⟨2026, 12, 23⟩
        { beispielBauweise with fundamentplatteOderStreifenfundament := true,
                                bestehendeFunktionstuechtigeUnterkonstruktion := true } = some true ∧
      bauweiseZulaessig ⟨2026, 12, 23⟩ { beispielBauweise with windkraftanlage := true } = some false ∧
      bauweiseZulaessig ⟨2018, 7, 16⟩ beispielBauweise = none := by
  decide

/-! ## Energiekennzahl und Feuerstätten (§ 24 Abs 4 und 6) -/

/-- § 24 Abs 4 Satz 2: Zulässige Energiekennzahl eines neuen Mobilheims. `none`, wenn das Mobilheim nicht neu ist oder vor dem 17. Juli 2018 aufgestellt wurde. `kwhProM2` in ganzen kWh/m². -/
def energiekennzahlEingehalten (aufgestellt : Datum) (neu : Bool) (kwhProM2 : Nat) : Option Bool :=
  if vor2018 aufgestellt || !neu then none else some (decide (kwhProM2 ≤ 180))

theorem energie_grenze :
    energiekennzahlEingehalten ⟨2026, 12, 23⟩ true 180 = some true ∧
      energiekennzahlEingehalten ⟨2026, 12, 23⟩ true 181 = some false ∧
      energiekennzahlEingehalten ⟨2026, 12, 23⟩ false 181 = none := by
  decide

/-- § 24 Abs 6 Satz 2: Feuerstätten mit festen Brennstoffen sind jedenfalls unzulässig. `aufgestellt`: Tag der Aufstellung des Mobilheims; für früher aufgestellte gilt § 24 nach § 31 Abs 3 nur, soweit Brandschutzgründe dagegensprechen: `none`. -/
def feuerstaetteUnzulaessig (aufgestellt : Datum) (festerBrennstoff : Bool) : Option Bool :=
  if vor2018 aufgestellt then none else some festerBrennstoff

theorem feuerstaette_beispiel :
    feuerstaetteUnzulaessig ⟨2026, 12, 23⟩ true = some true ∧
      feuerstaetteUnzulaessig ⟨2026, 12, 23⟩ false = some false ∧
      feuerstaetteUnzulaessig ⟨2018, 7, 16⟩ true = none := by
  decide

/-! ## Einfriedungen (§ 25 Abs 2) -/

/-- Art der Einfriedung. -/
inductive Einfriedung where
  | gewoehnlich
  | lebend
  | massiv
  deriving DecidableEq

/-- § 25 Abs 2: Zulässigkeit nach Art und Höhe in Zentimetern; `erscheinungsbildBeeinträchtigt` zählt nur für lebende Zäune. -/
def einfriedungZulaessig (stichtag : Datum) (art : Einfriedung) (hoeheCm : Nat) (erscheinungsbildBeeintraechtigt : Bool) :
    Option Bool :=
  if vor2018 stichtag then none
  else some (match art with
    | .gewoehnlich => decide (hoeheCm ≤ 100)
    | .lebend => decide (hoeheCm ≤ 100) || (decide (hoeheCm ≤ 200) && !erscheinungsbildBeeintraechtigt)
    | .massiv => false)

theorem einfriedung_grenze :
    einfriedungZulaessig ⟨2026, 12, 23⟩ .gewoehnlich 100 false = some true ∧
      einfriedungZulaessig ⟨2026, 12, 23⟩ .gewoehnlich 101 false = some false ∧
      einfriedungZulaessig ⟨2026, 12, 23⟩ .lebend 200 false = some true ∧
      einfriedungZulaessig ⟨2026, 12, 23⟩ .lebend 201 false = some false ∧
      einfriedungZulaessig ⟨2026, 12, 23⟩ .lebend 150 true = some false ∧
      einfriedungZulaessig ⟨2026, 12, 23⟩ .massiv 50 false = some false := by
  decide

/-! ## Anschlüsse, Abstellen und Sperre (§ 26 Abs 1, 4 und 5, § 28 Abs 3) -/

/-- § 26 Abs 1: Jeder Aufstellplatz braucht Wasser und eine bewilligte Abwasseranlage. -/
def aufschliessungErfuellt (stichtag : Datum) (wasser bewilligteAbwasseranlage : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2004, 1, 29⟩ then none else some (wasser && bewilligteAbwasseranlage)

theorem aufschliessung_beispiel :
    aufschliessungErfuellt ⟨2026, 12, 23⟩ true true = some true ∧
      aufschliessungErfuellt ⟨2026, 12, 23⟩ true false = some false := by
  decide

/-- § 26 Abs 4, ohne Stichtag: Abstellen auf Verkehrswegen während einer Ladetätigkeit, wenn der Aufstellplan nichts anderes vorsieht und die Zufahrt der Einsatzfahrzeuge gewährleistet ist. `false` sagt nur, dass diese Erlaubnis nicht greift. -/
def abstellenAufVerkehrswegErlaubt (waehrendLadetaetigkeit aufstellplanSiehtAnderesVor zufahrtEinsatzfahrzeugeFrei : Bool) :
    Bool :=
  waehrendLadetaetigkeit && !aufstellplanSiehtAnderesVor && zufahrtEinsatzfahrzeugeFrei

theorem ladetaetigkeit_beispiel :
    abstellenAufVerkehrswegErlaubt true false true = true ∧
      abstellenAufVerkehrswegErlaubt true true true = false ∧
      abstellenAufVerkehrswegErlaubt true false false = false ∧
      abstellenAufVerkehrswegErlaubt false false true = false := by
  decide

/-- § 26 Abs 5, ohne Stichtag: Zahl der Abstellplätze, die außerhalb der Aufstellplätze nötig sind: je Aufstellplatz, auf dem das Abstellen nicht gestattet ist, einer. -/
def abstellplaetzeNoetig (aufstellplaetze mitAbstellenAufDemPlatz : Nat) : Nat :=
  aufstellplaetze - mitAbstellenAufDemPlatz

theorem abstellplaetze_beispiel :
    abstellplaetzeNoetig 40 25 = 15 ∧ abstellplaetzeNoetig 40 40 = 0 := by
  decide

/-- § 28 Abs 3: Bei Nichtbefolgung von Aufträgen darf neben der Sperre des ganzen Mobilheimplatzes auch die Sperre einzelner Aufstellplätze verfügt werden. -/
def sperreEinzelnerPlaetzeMoeglich (stichtag : Datum) (auftraegeNichtBefolgt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 1, 1⟩ then none else some auftraegeNichtBefolgt

theorem sperre_beispiel :
    sperreEinzelnerPlaetzeMoeglich ⟨2026, 12, 23⟩ true = some true ∧
      sperreEinzelnerPlaetzeMoeglich ⟨2021, 12, 31⟩ true = none := by
  decide

end AustrianLawLean.BgldCampG.Mobilheimplatz
