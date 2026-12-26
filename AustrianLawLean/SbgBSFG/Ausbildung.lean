import AustrianLawLean.SbgBSFG.Befugnis

/-!
# Salzburger Bergsportführergesetz: Ausbildung und Prüfung (§§ 8 bis 11)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000715`, Fassung vom 26. Dezember 2026 (Abruf). § 8 (`LSB40019488`),
§ 9 (`LSB40015805`), § 10 (`LSB40015806`), § 11 (`LSB40019489`).

## Geltungsbeginn

Das Gesetz trat am 1. April 2011 in Kraft (§ 32 Abs 1); jede Funktion antwortet davor mit `none`. Die Fassung vom 1. Mai 2011
(verglichen am 26. Dezember 2026) nennt in § 8 das Salzburger Berufsanerkennungsgesetz (S.BAG) und § 15 Abs 2 statt des
BQ-AnerG und § 22 Abs 2; nach §§ 9 und 10 Abs 5 war damals gegen den Bescheid des Vorsitzenden die Berufung an die
Landesregierung zulässig (LGBl Nr 107/2012 und 106/2013). Die Altersgrenze, die Praxisdauern und die Zulassungsbedingungen lauten
gleich. Das Modell beurteilt die Zulassung und gibt keinen Rechtsweg an.

## Wortlaut

* **§ 8 Abs 4 Satz 2:** „Den Prüfungskommissionen gehören jeweils drei von der Landesregierung bestellte Mitglieder an, von denen
  jeweils zwei vom Salzburger Bergsportführerverband vorgeschlagen werden.“
* **§ 9 Abs 1 Satz 3:** „Die Teilnehmer eines Ausbildungslehrgangs haben während der Zeit der Ausbildung eine mindestens sechswöchige
  Tätigkeit als Berg- und Schiführeranwärter auszuüben.“
* **§ 9 Abs 3:** „Zu einem Ausbildungslehrgang dürfen nur Personen zugelassen werden, die das 18. Lebensjahr vollendet haben und über
  Fertigkeiten und Kenntnisse im Berg- und Schibergsteigen verfügen, die die erfolgreiche Ablegung der Berg- und Schiführerprüfung
  nach der Teilnahme am Ausbildungslehrgang erwarten lassen.“
* **§ 9 Abs 4:** „Zur Berg- und Schiführerprüfung dürfen nur Personen zugelassen werden, die an einem Ausbildungslehrgang
  teilgenommen haben.“
* **§ 10 Abs 1 Sätze 3 und 4:** „Die Teilnehmer am Ausbildungslehrgang haben während der Zeit der Ausbildung eine mindestens
  zweiwöchige Praxis zu absolvieren. Diese hat in der Ausübung einer Canyoningführertätigkeit unter der unmittelbaren Leitung und
  Aufsicht eines Canyoningführers zu bestehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. 12. 2026 (siehe `SbgBSFG.Umfang`): keine Entscheidung zum Salzburger Gesetz. Kein Rechtssatz in diesem Modul.

## Befunde

* **Die sechs Wochen sind keine eigene Zulassungsbedingung zur Prüfung (`pruefung_praxis_offen`):** § 9 Abs 4 verlangt nur die
  Teilnahme am Lehrgang; die Praxis nennt Abs 1 als Pflicht „während der Zeit der Ausbildung“. Ob eine Teilnahme ohne die volle
  Praxis zählt, sagt der Text nicht; das Modell gibt dort `offen`.
* **Das 18. Lebensjahr ist mit dem Geburtstag vollendet (`lehrgang_alter_grenze`):** **Lesart** (§ 902 ABGB): Die Frist endet am Tag
  vor dem Geburtstag. Bei einem Geburtstag am 29. Februar ist der 28. Februar eines Nichtschaltjahres offen.
* **Die Praxis eines Canyoningführeranwärters zählt nur unter unmittelbarer Leitung und Aufsicht (`canyoning_praxis_grenze`).**

## Nicht modelliert

* § 8 Abs 2 Satz 2 wird nur als Befugnis zum Absehen geführt; Abs 3 (Inhalt, Methode, Dauer der Lehrgänge in Richtlinien) und
  Abs 5 (Inhalt der Prüfungsrichtlinien) sind Verbandsautonomie ohne Rechenregel außer der Genehmigung.
* § 9 Abs 2 und Abs 6, § 10 Abs 2 und Abs 6: Lehrstoff und Prüfungsgegenstände (Katalog).
* § 9 Abs 5 und § 10 Abs 5 (Bescheid über die Zulassung): nur die Zulassung selbst, nicht der Rechtsweg.
* @nicht-modelliert p11/t1: Verweis auf das Salzburger Berufsqualifikationen-Anerkennungsgesetz, das nicht modelliert ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 10 Salzburger Bergsportführergesetz | `lehrgang_alter_grenze`, `pruefung_praxis_offen`, `canyoning_praxis_grenze`, `kommission_genau`

namespace AustrianLawLean.SbgBSFG.Ausbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgBSFG.Befugnis (ab inkraft)

/-! ## Alter (§ 9 Abs 3, § 10 Abs 3) -/

/-- Ist das 18. Lebensjahr am `tag` vollendet? Der Geburtstag zählt. Wurde die Person am 29. Februar geboren, ist der 28. Februar
eines Nichtschaltjahres offen. -/
def achtzehnVollendet (geburt tag : Datum) : Wertung :=
  if geburt.monat = 2 && geburt.tag = 29 && !Datum.schaltjahr (geburt.jahr + 18) && decide (tag = ⟨geburt.jahr + 18, 2, 28⟩) then .offen
  else if Datum.le (Datum.plusJahre geburt 18) tag then .ja else .nein

/-- § 9 Abs 3 und § 10 Abs 3: Zulassung zum Ausbildungslehrgang. Alter und die durch eine Eignungsprüfung nachgewiesenen Fertigkeiten
sind beide notwendig („nur … die“); eine bestandene Eignungsprüfung ist der Nachweis.
@key p9/abs3
@key p10/abs3 -/
def lehrgangZulassung (geburt tag : Datum) (eignungspruefungBestanden : Bool) : Option Wertung :=
  ab tag (if !eignungspruefungBestanden then .nein else achtzehnVollendet geburt tag)

/-- Beide Seiten des Geburtstags; ohne Eignungsprüfung nie. -/
theorem lehrgang_alter_grenze :
    lehrgangZulassung ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true = some .nein ∧
    lehrgangZulassung ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ true = some .ja ∧
    lehrgangZulassung ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ false = some .nein ∧
    lehrgangZulassung ⟨2008, 2, 29⟩ ⟨2026, 2, 27⟩ true = some .nein ∧
    lehrgangZulassung ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ true = some .offen ∧
    lehrgangZulassung ⟨2008, 2, 29⟩ ⟨2026, 3, 1⟩ true = some .ja ∧
    lehrgangZulassung ⟨1990, 1, 1⟩ ⟨2011, 3, 31⟩ true = none := by decide +kernel

/-! ## Praxis (§ 9 Abs 1, § 10 Abs 1) -/

/-- § 9 Abs 1 Satz 3: mindestens sechs Wochen, das sind 42 Tage Tätigkeit als Berg- und Schiführeranwärter während der Ausbildung.
@key p9/abs1/satz3 -/
def anwaerterPraxisErfuellt (tag : Datum) (tageTaetigkeit : Nat) : Option Bool :=
  ab tag (decide (42 ≤ tageTaetigkeit))

/-- Beide Seiten der sechs Wochen. -/
theorem anwaerter_praxis_grenze :
    anwaerterPraxisErfuellt ⟨2026, 1, 1⟩ 41 = some false ∧ anwaerterPraxisErfuellt ⟨2026, 1, 1⟩ 42 = some true := by decide

/-- § 10 Abs 1 Sätze 3 und 4: mindestens zwei Wochen Canyoningpraxis unter unmittelbarer Leitung und Aufsicht eines Canyoningführers;
`tageUnterAufsicht` sind nur die Tage, an denen diese Aufsicht bestand.
@key p10/abs1/satz3
@key p10/abs1/satz4 -/
def canyoningPraxisErfuellt (tag : Datum) (tageUnterAufsicht : Nat) : Option Bool :=
  ab tag (decide (14 ≤ tageUnterAufsicht))

/-- Beide Seiten der zwei Wochen. -/
theorem canyoning_praxis_grenze :
    canyoningPraxisErfuellt ⟨2026, 1, 1⟩ 13 = some false ∧ canyoningPraxisErfuellt ⟨2026, 1, 1⟩ 14 = some true ∧
    canyoningPraxisErfuellt ⟨2011, 3, 31⟩ 30 = none := by decide

/-! ## Zulassung zur Prüfung (§ 9 Abs 4, § 10 Abs 4) -/

/-- § 9 Abs 4: Zulassung zur Berg- und Schiführerprüfung. Ohne Teilnahme am Lehrgang nein. Ob eine Teilnahme ohne die volle Praxis
genügt, ist offen.
@key p9/abs4 -/
def bergfuehrerPruefungZulassung (tag : Datum) (teilgenommen : Bool) (tageTaetigkeit : Nat) : Option Wertung :=
  ab tag (if !teilgenommen then .nein else if tageTaetigkeit < 42 then .offen else .ja)

/-- § 10 Abs 4: ebenso für die Canyoningführerprüfung.
@key p10/abs4 -/
def canyoningPruefungZulassung (tag : Datum) (teilgenommen : Bool) (tageUnterAufsicht : Nat) : Option Wertung :=
  ab tag (if !teilgenommen then .nein else if tageUnterAufsicht < 14 then .offen else .ja)

/-- Die Praxis allein genügt nie, die Teilnahme ohne Praxis bleibt offen. -/
theorem pruefung_praxis_offen :
    bergfuehrerPruefungZulassung ⟨2026, 1, 1⟩ true 41 = some .offen ∧
    bergfuehrerPruefungZulassung ⟨2026, 1, 1⟩ true 42 = some .ja ∧
    bergfuehrerPruefungZulassung ⟨2026, 1, 1⟩ false 100 = some .nein ∧
    canyoningPruefungZulassung ⟨2026, 1, 1⟩ true 13 = some .offen ∧
    canyoningPruefungZulassung ⟨2026, 1, 1⟩ true 14 = some .ja ∧
    canyoningPruefungZulassung ⟨2026, 1, 1⟩ false 100 = some .nein := by decide

/-! ## Verband und Prüfungskommission (§ 8) -/

/-- § 8 Abs 1 und 2: Darf der Verband von der Durchführung eines Ausbildungslehrgangs absehen? Nur wenn die Interessierten an einer
Ausbildung einer anderen Einrichtung teilnehmen können und diese samt Prüfungen von der Landesregierung allgemein anerkannt ist.
@key p8/abs1
@key p8/abs2 -/
def lehrgangEntfallDarf (tag : Datum) (teilnahmeMoeglich allgemeinAnerkannt : Bool) : Option Bool :=
  ab tag (teilnahmeMoeglich && allgemeinAnerkannt)

/-- Beide Bedingungen sind nötig. -/
theorem lehrgang_entfall :
    lehrgangEntfallDarf ⟨2026, 1, 1⟩ true true = some true ∧ lehrgangEntfallDarf ⟨2026, 1, 1⟩ true false = some false ∧
    lehrgangEntfallDarf ⟨2026, 1, 1⟩ false true = some false := by decide

/-- § 8 Abs 4: Zusammensetzung einer Prüfungskommission: drei von der Landesregierung bestellte Mitglieder, davon zwei auf Vorschlag
des Verbands.
@key p8/abs4 -/
def kommissionRichtig (tag : Datum) (mitglieder vomVerbandVorgeschlagen : Nat) : Option Bool :=
  ab tag (decide (mitglieder = 3) && decide (vomVerbandVorgeschlagen = 2))

/-- „jeweils drei“ und „jeweils zwei“ sind feste Zahlen. -/
theorem kommission_genau :
    kommissionRichtig ⟨2026, 1, 1⟩ 3 2 = some true ∧ kommissionRichtig ⟨2026, 1, 1⟩ 4 2 = some false ∧
    kommissionRichtig ⟨2026, 1, 1⟩ 3 3 = some false ∧ kommissionRichtig ⟨2026, 1, 1⟩ 2 2 = some false := by decide

/-- Ausgang der Genehmigung einer Richtlinie. -/
inductive Genehmigung where
  /-- zu versagen. -/
  | zuVersagen
  /-- kein Versagungsgrund des § 8. -/
  | keinVersagungsgrund
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 3 und 5: Die Richtlinien bedürfen der Genehmigung; sie ist zu versagen, wenn sie gegen gesetzliche Bestimmungen verstoßen
oder für die Interessen eines geordneten Bergsportwesens nachteilig wären (Abs 3: „Bergsportführerwesens“).
@key p8/abs3
@key p8/abs5 -/
def richtlinienGenehmigung (tag : Datum) (gesetzwidrig : Bool) (nachteilig : Wertung) : Option Genehmigung :=
  ab tag <|
    if gesetzwidrig then .zuVersagen
    else match nachteilig with
      | .ja => .zuVersagen
      | .nein => .keinVersagungsgrund
      | .offen => .offen

/-- Ein Gesetzesverstoß genügt, auch wenn die Nachteiligkeit offen ist. -/
theorem richtlinien_grenzen :
    richtlinienGenehmigung ⟨2026, 1, 1⟩ true .offen = some .zuVersagen ∧
    richtlinienGenehmigung ⟨2026, 1, 1⟩ false .ja = some .zuVersagen ∧
    richtlinienGenehmigung ⟨2026, 1, 1⟩ false .nein = some .keinVersagungsgrund ∧
    richtlinienGenehmigung ⟨2026, 1, 1⟩ false .offen = some .offen := by decide

end AustrianLawLean.SbgBSFG.Ausbildung
