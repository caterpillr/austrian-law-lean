import AustrianLawLean.SchVG.Bund

/-!
# Schülervertretungengesetz: Antwortfrist, Sitzungen, Schülerparlament und Beschlüsse (§§ 4, 30, 30a, 33 und 34 Abs 2 SchVG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 25. Dezember 2026, CC BY 4.0. Schülervertretungengesetz – SchVG,
Gesetzesnummer `10009722`. Dokumentnummern (NOR, RIS „gültig ab“): § 4 `NOR40204215` (ab 1. Jänner 2019), § 30 `NOR40204225`
(ab 1. Jänner 2019), § 30a `NOR40204223` (ab 1. September 2018), § 33 `NOR12122957` (ab 1. September 1990), § 34 `NOR40204229`. Frühere Fassungen,
gelesen: § 4 `NOR12122928` und § 30 `NOR12122954`, `NOR40197183` (andere Behörden, dieselben Zahlen und Daten).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 4 Abs 2 SchVG:** „Der Landesschülervertretung ist auf Eingaben, Vorschläge, Anregungen und Beschwerden an die
  Bildungsdirektion von diesem innerhalb von vier Wochen schriftlich zu antworten.“
* **§ 30 Abs 1 SchVG:** „Die erste interne Sitzung einer Landesschülervertretung ist vom Bildungsdirektor bis spätestens 20.
  September des jeweiligen Schuljahres einzuberufen.“
* **§ 30 Abs 2 SchVG:** „Eine Sitzung, mit Ausnahme der ersten internen Sitzung, ist innerhalb von zwei Wochen einzuberufen, wenn
  dies schriftlich unter Bekanntgabe des Beratungsgegenstandes wenigstens von einem Drittel der Mitglieder verlangt wird.“
* **§ 30 Abs 3 SchVG:** „In einem Schuljahr sind höchstens vier gemeinsame Sitzungen einer Landesschülervertretung mit Vertretern
  der Bildungsdirektion vom Bildungsdirektor, […] einzuberufen.“
* **§ 30a Abs 1 SchVG:** „Ein Mal pro Schuljahr hat der Bundesschulsprecher oder die Bundesschulsprecherin das Schülerparlament
  einzuberufen.“
* **§ 33 Abs 1 SchVG:** „Eine Schülervertretung ist im Rahmen ihrer internen Sitzungen beschlußfähig, wenn mindestens die Hälfte
  der Mitglieder anwesend ist. Für einen Beschluß ist die einfache Mehrheit der abgegebenen gültigen Stimmen erforderlich. Nach dem
  Verstreichen einer Stunde ab Sitzungsbeginn genügt für das Zustandekommen eines Beschlusses die Anwesenheit eines Drittels der
  Mitglieder, wenn mindestens je ein Mitglied aus jedem Schulartbereich anwesend ist sowie die einfache Mehrheit der abgegebenen
  Stimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (Norm „SchVG“ bei VfGH, VwGH, OGH und BVwG): keine Entscheidung zu den §§ 4, 30, 30a und 33. Die Volltextsuche ‚Schülervertretungengesetz‘ findet nur die
drei in `SchVG.Wahl` genannten Entscheidungen des BVwG.

## Befunde

* **Nach einer Stunde können die Lesarten zur Mehrheit auseinandergehen (`nach_einer_stunde_lesarten`):** Vor der Stunde
  verlangt § 33 Abs 1 die einfache Mehrheit der abgegebenen gültigen Stimmen, nach der Stunde beim Drittel die „einfache Mehrheit
  der abgegebenen Stimmen“, ohne ‚gültigen‘. Sechs Ja von zehn gültigen und zwölf abgegebenen Stimmen sind nach den gültigen
  eine Mehrheit, nach allen abgegebenen keine. Das Modell gibt bei Abweichung `offen`.
* **Ein Bereichsausschuss hat die Erleichterung nach der Stunde nicht (`ausschuss_ohne_erleichterung`):** § 33 Abs 2 erklärt nur
  Satz 1 und 2 des Abs 1 für anwendbar.
* **Der 20. September 2026 ist ein Sonntag (`erste_sitzung_2026`):** Ob die Einberufung bis Montag reicht, sagt das Gesetz nicht;
  dort `offen`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 33 Abs 1 Satz 3: „einfache Mehrheit der abgegebenen Stimmen“ gegenüber „gültigen Stimmen“ in Satz 2.
* § 4 Abs 2: Die Antwort schuldet nach dem Wortlaut „die Bildungsdirektion […] von diesem“; die Frist beginnt nach **Lesart** mit
  dem Eingang der Eingabe.

**Annahmen (Lesarten):** (1) „Hälfte“ und „ein Drittel“ der Mitglieder sind aufgerundet: zweimal beziehungsweise dreimal die Zahl
der Anwesenden ist nicht kleiner als die Zahl der Mitglieder. (2) Die vier Wochen des § 4 Abs 2 und die zwei Wochen des § 30 Abs 2
beginnen mit dem Eingang und enden mit offener Verschiebung (`SchVG.Wahl.fristOffen`). (3) Das Schuljahr ist eine Eingabe.

## Nicht modelliert

* § 29 (Beratungen, Bereichsausschüsse, Nichtöffentlichkeit), § 30 Abs 3 Satz 2 (Bekanntgabe von Ort, Zeit, Tagesordnung), § 30a
  Abs 2 und 3 (Vertretung im Schülerparlament, Beratung), § 31 (Leitung), § 32 (Protokoll), § 33a (Tätigkeitsbericht), § 34 außer Abs 2,
  §§ 35 bis 37 (Ehrenamt, Geschäftsordnung, Aufwand).

@nicht-modelliert p30/abs2/satz1: Einberufung durch den Vorsitzenden nach Bedarf, ohne Zahl oder Frist
@nicht-modelliert p30/abs3/satz2: Bekanntgabe von Ort, Zeit und Tagesordnung
@nicht-modelliert p30a/abs1/satz2: Zusammensetzung des Schülerparlaments
@nicht-modelliert p30a/abs1/satz3: Vorsitz im Schülerparlament
@nicht-modelliert p30a/abs2: Vertretung im Schülerparlament durch Beschluss, ohne Zahl oder Frist
@nicht-modelliert p30a/abs3: Beratungsaufgabe des Schülerparlaments
@nicht-modelliert p34/abs1: Einladung von Sachverständigen nach Zweckmäßigkeit und Finanzierung (Wertungen)
@nicht-modelliert p34/abs3: Vertreter der Fachausschüsse in gemeinsamen Sitzungen (Befugnis)
@nicht-modelliert p34/abs4: Einladung von Beobachtern (Befugnis)
@nicht-modelliert p4/abs1: Kontakte mit Schülern in der unterrichtsfreien Zeit ohne Zahl oder Frist
@nicht-modelliert p4/abs3: Information der Vertretung „unverzüglich“ ohne Maß

## Geltungsbeginn

§§ 4 und 30 in der heutigen Fassung seit 1. Jänner 2019 (vorher dieselben Zahlen und Daten mit anderen Behörden), § 33 seit 1.
September 1990. § 30a gilt seit 1. September 2018: `parlamentFaellig` gibt für Schuljahre davor `false`. Die Fristenfunktionen geben für Daten
vor 2000 `offen`.
-/
-- Modultabelle: §§ 4, 30, 30a, 33 und 34 Abs 2 SchVG (Antwortfrist, Sitzungen, Schülerparlament, Beschlüsse) | `ausschuss_ohne_erleichterung`, `nach_einer_stunde_lesarten`, `erste_sitzung_2026`

namespace AustrianLawLean.SchVG.Sitzungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.SchVG.Wahl
open AustrianLawLean.SchVG.Bund

/-- Die Art der Schülervertretung. -/
inductive Vertretung where
  | land
  | bund
  | zentrallehranstalten
  deriving DecidableEq, Repr

/-! ## Antwortfrist (§ 4 Abs 2, 4 SchVG) -/

/-- @key p4/abs2, p4/abs4
    § 4 Abs 2 und 4: Die Bildungsdirektion (bei Bundes- und Zentrallehranstaltenschülervertretung das Bundesministerium) antwortet
    innerhalb von vier Wochen schriftlich. -/
def antwortRechtzeitig (eingang antwort : Datum) (schriftlich : Bool) : Wertung :=
  if unzaehlbar eingang || unzaehlbar antwort then .offen
  else if Datum.lt antwort eingang then .nein
  else if schriftlich then (fristOffen (eingang.toTag + 28)).rechtzeitig antwort.toTag else .nein

/-- Eingang am 2. November 2026: Antwort bis 30. November rechtzeitig, ab 1. Dezember nicht mehr; mündlich nie. -/
theorem antwort_grenzen :
    antwortRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 30⟩ true = .ja ∧ antwortRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩ true = .nein ∧
      antwortRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 10⟩ false = .nein := by
  decide +kernel

/-! ## Erste Sitzung und Einberufung (§ 30 SchVG) -/

/-- Der Tag, bis zu dem die erste interne Sitzung einzuberufen ist: 20. September (Land), 15. Oktober (Bund und
    Zentrallehranstalten) des Jahres, in dem das Schuljahr beginnt. -/
def ersteSitzungTag (v : Vertretung) (jahr : Nat) : Datum :=
  match v with
  | .land => ⟨jahr, 9, 20⟩
  | .bund => ⟨jahr, 10, 15⟩
  | .zentrallehranstalten => ⟨jahr, 10, 15⟩

/-- @key p30/abs1
    § 30 Abs 1: Einberufung der ersten internen Sitzung „bis spätestens 20. September“ beziehungsweise „bis zum 15. Oktober“.
    `stichtag` ist ein Tag im Kalenderjahr, in dem das Schuljahr beginnt (etwa der Schulbeginn), `einberufung` der Tag der
    Einberufung. Vor 2000 und bei einer Einberufung in einem früheren Kalenderjahr als dem Stichtag (unmöglich) `offen`. -/
def ersteSitzungRechtzeitig (v : Vertretung) (stichtag : Datum) (einberufung : Datum) : Wertung :=
  if unzaehlbar stichtag || unzaehlbar einberufung then .offen else
  if einberufung.jahr < stichtag.jahr then .offen else
  (fristOffen (ersteSitzungTag v stichtag.jahr).toTag).rechtzeitig einberufung.toTag

/-- 2026 ist der 20. September ein Sonntag (am Sonntag `ja`, am Montag `offen`, am Dienstag `nein`); der 15. Oktober 2026 ein
    Donnerstag. -/
theorem erste_sitzung_2026 :
    ersteSitzungRechtzeitig .land ⟨2026, 9, 7⟩ ⟨2026, 9, 20⟩ = .ja ∧ ersteSitzungRechtzeitig .land ⟨2026, 9, 7⟩ ⟨2026, 9, 21⟩ = .offen ∧
      ersteSitzungRechtzeitig .land ⟨2026, 9, 7⟩ ⟨2026, 9, 22⟩ = .nein ∧ ersteSitzungRechtzeitig .bund ⟨2026, 9, 7⟩ ⟨2026, 10, 15⟩ = .ja ∧
      ersteSitzungRechtzeitig .bund ⟨2026, 9, 7⟩ ⟨2026, 10, 16⟩ = .nein ∧
      ersteSitzungRechtzeitig .zentrallehranstalten ⟨2026, 9, 7⟩ ⟨2026, 10, 1⟩ = .ja ∧
      ersteSitzungRechtzeitig .land ⟨1999, 9, 7⟩ ⟨1999, 9, 8⟩ = .offen ∧
      ersteSitzungRechtzeitig .land ⟨2026, 9, 7⟩ ⟨2025, 9, 8⟩ = .offen ∧
      antwortRechtzeitig ⟨1999, 1, 2⟩ ⟨1999, 1, 3⟩ true = .offen := by
  decide +kernel

/-- @key p30/abs2/satz2
    § 30 Abs 2 Satz 2: Das Verlangen verpflichtet, wenn es schriftlich, mit Beratungsgegenstand und von wenigstens einem Drittel
    der Mitglieder kommt und nicht die erste interne Sitzung betrifft. Mehr Unterschriften als Mitglieder sind unmöglich
    (`offen`). -/
def verlangenVerpflichtet (mitglieder unterschriften : Nat) (schriftlich mitGegenstand ersteSitzung : Bool) : Wertung :=
  if mitglieder < unterschriften then .offen
  else if !ersteSitzung && schriftlich && mitGegenstand && einDrittel mitglieder unterschriften then .ja else .nein

/-- Bei 29 Mitgliedern sind zehn ein Drittel, neun nicht; ohne Schriftform, ohne Gegenstand oder für die erste Sitzung
    verpflichtet das Verlangen nicht. -/
theorem schvg_verlangen_grenzen :
    verlangenVerpflichtet 29 10 true true false = .ja ∧ verlangenVerpflichtet 29 9 true true false = .nein ∧
      verlangenVerpflichtet 29 10 false true false = .nein ∧ verlangenVerpflichtet 29 10 true false false = .nein ∧
      verlangenVerpflichtet 29 29 true true true = .nein ∧ verlangenVerpflichtet 29 40 true true false = .offen ∧
      verlangenVerpflichtet 30 10 true true false = .ja := by
  decide

/-- @key p30/abs2/satz2
    Die Einberufung erfolgt innerhalb von zwei Wochen ab dem Verlangen. -/
def einberufungRechtzeitig (verlangen einberufung : Datum) : Wertung :=
  if unzaehlbar verlangen || unzaehlbar einberufung then .offen else
  if Datum.lt einberufung verlangen then .nein else
  (fristOffen (verlangen.toTag + 14)).rechtzeitig einberufung.toTag

/-- Verlangen am 2. November 2026: Einberufung am 16. November rechtzeitig, am 17. nicht. -/
theorem einberufung_grenzen :
    einberufungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩ = .ja ∧ einberufungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 17⟩ = .nein ∧
      einberufungRechtzeitig ⟨1999, 11, 2⟩ ⟨1999, 11, 3⟩ = .offen := by
  decide +kernel

/-- @key p30/abs3/satz1
    § 30 Abs 3: höchstens vier gemeinsame Sitzungen einer Schülervertretung mit Vertretern der Behörde je Schuljahr. `bisher` ist
    die Zahl der im Schuljahr schon einberufenen. -/
def weitereGemeinsameZulaessig (bisher : Nat) : Bool := decide (bisher < 4)

/-- Die vierte ist zulässig, die fünfte nicht. -/
theorem gemeinsame_grenze : weitereGemeinsameZulaessig 3 = true ∧ weitereGemeinsameZulaessig 4 = false := by
  decide

/-! ## Schülerparlament (§ 30a SchVG) -/

/-- @key p30a/abs1/satz1
    § 30a Abs 1: Der Bundesschulsprecher beruft das Schülerparlament einmal pro Schuljahr ein. `stichtag` ist der erste Tag des
    Schuljahres, `bisher` die Zahl der im Schuljahr schon einberufenen; für Schuljahre, die vor dem Inkrafttreten am 1. September
    2018 begannen, `false`. -/
def parlamentFaellig (stichtag : Datum) (bisher : Nat) : Bool := Datum.le ⟨2018, 9, 1⟩ stichtag && bisher == 0

/-- Ab 2018 einmal pro Schuljahr, danach nicht mehr; davor nicht. -/
theorem parlament_grenzen :
    parlamentFaellig ⟨2018, 9, 1⟩ 0 = true ∧ parlamentFaellig ⟨2026, 9, 7⟩ 1 = false ∧
      parlamentFaellig ⟨2018, 8, 31⟩ 0 = false := by
  decide +kernel

/-! ## Beschlüsse (§ 33 SchVG) -/

/-- Sitzungsart: interne Sitzung einer Schülervertretung oder Bereichsausschuss (§ 33 Abs 2). -/
inductive Gremium where
  | interneSitzung
  | bereichsausschuss
  deriving DecidableEq, Repr

/-- @key p33/abs1/satz1, p33/abs1/satz2
    § 33 Abs 1 Satz 1 und 2 (Regelfall, auch für Bereichsausschüsse): mindestens die Hälfte anwesend und Mehrheit der abgegebenen
    gültigen Stimmen. -/
def beschlussRegelfall (mitglieder anwesend ja gueltig : Nat) : Bool :=
  decide (mitglieder ≤ 2 * anwesend) && decide (gueltig < 2 * ja)

/-- Voraussetzungen des Satzes 3 außer der Mehrheit: eine Stunde seit Sitzungsbeginn, ein Drittel anwesend und jeder
    Schulartbereich vertreten; nur in internen Sitzungen. -/
def erleichterung (g : Gremium) (mitglieder anwesend minuten : Nat) (jederBereich : Bool) : Bool :=
  g == .interneSitzung && decide (60 ≤ minuten) && einDrittel mitglieder anwesend && jederBereich

/-- @key p33/abs1/satz3, p33/abs2
    Beschluss: `ja`, wenn der Regelfall oder beide Lesarten der Mehrheit des Satzes 3 ihn tragen, `nein`, wenn keine Regel passt.
    `abgegeben` sind alle abgegebenen, `gueltig` die gültigen Stimmen; die Lesarten sind „Mehrheit der abgegebenen“ (Wortlaut) und
    „der gültigen“ (wie in Satz 2). Unmögliche Zahlen (mehr Anwesende als Mitglieder, mehr Stimmen als Anwesende, mehr gültige
    als abgegebene oder mehr Ja- als gültige Stimmen) sind `offen`. -/
def beschluss (g : Gremium) (mitglieder anwesend minuten ja gueltig abgegeben : Nat) (jederBereich : Bool) : Wertung :=
  if mitglieder < anwesend ∨ anwesend < abgegeben ∨ abgegeben < gueltig ∨ gueltig < ja then .offen
  else if beschlussRegelfall mitglieder anwesend ja gueltig then .ja
  else if erleichterung g mitglieder anwesend minuten jederBereich then
    let wortlaut := decide (abgegeben < 2 * ja)
    let wieSatz2 := decide (gueltig < 2 * ja)
    if wortlaut == wieSatz2 then (if wortlaut then .ja else .nein) else .offen
  else .nein

/-- Alle Ausgänge: Hälfte und Mehrheit ja; unter der Hälfte erst nach 60 Minuten, mit einem Drittel und jedem Bereich; sonst
    nein. -/
theorem schvg_beschluss_grenzen :
    beschluss .interneSitzung 30 15 0 8 15 15 false = .ja ∧ beschluss .interneSitzung 30 14 0 14 14 14 true = .nein ∧
      beschluss .interneSitzung 30 10 60 6 10 10 true = .ja ∧ beschluss .interneSitzung 30 10 59 6 10 10 true = .nein ∧
      beschluss .interneSitzung 30 9 60 9 9 9 true = .nein ∧ beschluss .interneSitzung 30 10 60 6 10 10 false = .nein ∧
      beschluss .interneSitzung 30 20 0 10 20 20 true = .nein ∧ beschluss .interneSitzung 30 31 0 20 30 30 true = .offen ∧
      beschluss .interneSitzung 30 20 0 11 20 21 true = .offen := by
  decide

/-- § 33 Abs 2: Im Bereichsausschuss gilt nur der Regelfall; dieselben Zahlen, die in der internen Sitzung nach einer Stunde
    genügen, genügen dort nicht. -/
theorem ausschuss_ohne_erleichterung (mitglieder anwesend minuten ja gueltig abgegeben : Nat) (b : Bool)
    (h : anwesend ≤ mitglieder ∧ abgegeben ≤ anwesend ∧ gueltig ≤ abgegeben ∧ ja ≤ gueltig) :
    beschluss .bereichsausschuss mitglieder anwesend minuten ja gueltig abgegeben b =
      (if beschlussRegelfall mitglieder anwesend ja gueltig then .ja else .nein) := by
  have e : ¬ (mitglieder < anwesend ∨ anwesend < abgegeben ∨ abgegeben < gueltig ∨ gueltig < ja) := by omega
  simp [beschluss, erleichterung, e]

/-- Nach der Stunde: sechs Ja von zehn gültigen und elf abgegebenen tragen beide Lesarten; fünf von neun gültigen und elf
    abgegebenen nur die der gültigen (`offen`); fünf von zehn und elf keine (`nein`); sechs von zehn und zwölf wieder `offen`. -/
theorem nach_einer_stunde_lesarten :
    beschluss .interneSitzung 30 12 60 6 10 11 true = .ja ∧ beschluss .interneSitzung 30 12 60 5 9 11 true = .offen ∧
      beschluss .interneSitzung 30 12 60 5 10 11 true = .nein ∧
      beschluss .interneSitzung 30 12 60 6 10 12 true = .offen := by
  decide

/-! ## Jugendorganisationen (§ 34 Abs 2 SchVG) -/

/-- @key p34/abs2
    § 34 Abs 2, nur der Beschluss (`ja` heißt nicht, dass eingeladen werden darf; die Voraussetzungen des Abs 1 sind nicht
    modelliert): Der Beschluss über die Einladung eines Vertreters von Jugendorganisationen als Sachverständigen braucht Anwesenheit von mindestens der
    Hälfte der Mitglieder und einfache Mehrheit. Ob die Erleichterung des § 33 Abs 1 Satz 3 (ein Drittel nach einer Stunde) hier
    gilt, sagt der Text nicht: dann `offen`. Unmögliche Zahlen sind `offen`. -/
def jugendvertreterBeschluss (mitglieder anwesend minuten ja gueltig : Nat) (jederBereich : Bool) : Wertung :=
  if mitglieder < anwesend ∨ anwesend < gueltig ∨ gueltig < ja then .offen
  else if beschlussRegelfall mitglieder anwesend ja gueltig then .ja
  else if erleichterung .interneSitzung mitglieder anwesend minuten jederBereich && decide (gueltig < 2 * ja) then .offen
  else .nein

/-- Die Hälfte genügt; ein Drittel nach der Stunde ist offen; ohne Mehrheit nein. -/
theorem jugendvertreter_grenzen :
    jugendvertreterBeschluss 30 15 0 8 15 false = .ja ∧ jugendvertreterBeschluss 30 10 60 6 10 true = .offen ∧
      jugendvertreterBeschluss 30 10 59 6 10 true = .nein ∧ jugendvertreterBeschluss 30 20 0 10 20 true = .nein ∧
      jugendvertreterBeschluss 30 31 0 20 30 true = .offen := by
  decide

/-! ## Ränder -/

/-- Ein Stichtag vor 2000 macht die erste Sitzung `offen`; alle Mitglieder anwesend und alle gültigen Stimmen dafür sind
möglich. -/
theorem schvg_sitzungen_raender :
    ersteSitzungRechtzeitig .land ⟨1999, 9, 7⟩ ⟨2026, 9, 8⟩ = .offen ∧
      jugendvertreterBeschluss 30 30 0 20 30 true = .ja ∧ jugendvertreterBeschluss 30 15 0 15 15 true = .ja ∧
      jugendvertreterBeschluss 30 10 60 5 10 true = .nein := by
  decide +kernel

end AustrianLawLean.SchVG.Sitzungen
