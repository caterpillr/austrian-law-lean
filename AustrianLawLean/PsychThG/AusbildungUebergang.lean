import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergang von der alten Psychotherapie-Ausbildung (§§ 60, 61, 62, 63 PThG 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer 20012578.
Dokumentnummern: § 60 `NOR40261831`, § 61 `NOR40261832`, § 62 `NOR40261833`, § 63 `NOR40261834`, § 67 `NOR40271125`.

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen; „altes Gesetz“ ist das Psychotherapiegesetz, BGBl. Nr. 361/1990):
* **§ 60 Abs 4 PThG 2024:** „Personen, die 1. vor Inkrafttreten dieses Bundesgesetzes ein psychotherapeutisches Fachspezifikum gemäß
  Psychotherapiegesetz, BGBl. Nr. 361/1990, in der bis zum Ablauf des 31. Dezember 2024 geltenden Fassung, begonnen haben, oder
  2. nach Inkrafttreten dieses Bundesgesetzes das psychotherapeutische Propädeutikum gemäß Psychotherapiegesetz, BGBl. Nr. 361/1990,
  abgeschlossen haben und ein psychotherapeutisches Fachspezifikum gemäß Psychotherapiegesetz, BGBl. Nr. 361/1990, in der bis zum
  Ablauf des 31. Dezember 2024 geltenden Fassung, beginnen, können ihre Ausbildung nach den bei Beginn dieser Ausbildung in Geltung
  stehenden Ausbildungsbestimmungen des Psychotherapiegesetzes, BGBl. Nr. 361/1990, bis längstens 30. September 2038 abschließen.“
* **§ 60 Abs 8 PThG 2024:** „Für Personen, die ein Studium der Psychotherapiewissenschaften mit einem Gesamtausmaß von mindestens
  300 ECTS-Anrechnungspunkten an einer anerkannten inländischen oder ausländischen postsekundären Bildungseinrichtung absolviert
  haben, entfallen bis 30. September 2030 die Voraussetzungen des § 10 Abs. 1 Z 1 und 2.“
* **§ 61 Abs 3 PThG 2024:** „Zur Gewährleistung des rechtzeitigen Abschlusses des psychotherapeutischen Fachspezifikums dürfen
  Personen in das psychotherapeutische Fachspezifikum nur bis längstens 1. Oktober 2030 neu aufgenommen werden.“
* **§ 62 PThG 2024:** „Personen, die eine Ausbildung gemäß §§ 60 und 61 (Übergangsrecht) absolviert haben, können bis längstens
  1. März 2039 einen Antrag zur Eintragung in die Berufsliste (Psychotherapie), mit Ausnahme des Nachweises nach § 22 Abs. 1 Z 3,
  stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Zeitlicher Geltungsbereich

§ 67 Abs 1: Die §§ 60 bis 63 gelten seit 1. Jänner 2025; ihre Fristen (30. September 2030 und 2038, 1. Oktober 2030, 1. März 2039)
sind Endtage, die am Kalendertag selbst gelten. 30. September 2030 (Montag), 1. Oktober 2030 (Dienstag), 30. September 2038
(Donnerstag) und 1. März 2039 (Dienstag) sind Werktage; eine Verschiebung stellt sich nicht. Ein Antragstag nach dem 1. März 2039 ist
nicht mehr vom Übergang erfasst.

## Lesarten

* **Antrag nach § 62:** „mit Ausnahme des Nachweises nach § 22 Abs. 1 Z 3“ lässt nur den Qualifikationsnachweis weg; die übrigen
  Voraussetzungen (§ 22 Abs 1) bleiben. Sie werden hier nicht geprüft (siehe `PsychThG/Eintragung.lean`).
* **Zwei Drittel und Hälfte (§ 60 Abs 7):** je für sich gerechnet, inklusive („zumindest“).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 60 Abs 4 nennt, wer das alte Fachspezifikum noch nach altem Recht abschließen kann: wer es vor dem Inkrafttreten begonnen hat (Z 1)
  oder nach dem Inkrafttreten das Propädeutikum abschließt und das Fachspezifikum beginnt (Z 2). Wer das Propädeutikum schon vor dem
  1. Jänner 2025 abgeschlossen, das Fachspezifikum aber noch nicht begonnen hat, ist in keiner der beiden Ziffern genannt. Das Modell
  antwortet dafür mit „nicht geregelt“ (`fachspezifikumBis`, `vorAbgeschlossenNichtGeregelt`), nicht mit „nein“.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 mit `ris.py judikatur "PThG 2024 §60"` bei VwGH und OGH: keine Treffer.

## Nicht modelliert

* @nicht-modelliert 20012578/p60/abs6: Anerkennung nach § 78 UG sinngemäß.
* @nicht-modelliert 20012578/p61/abs4: Zulassung zu außerordentlichen Studien bei Kooperationen: Studienrecht.
* @nicht-modelliert 20012578/p61/abs5: wie Abs 4 für das Masterstudium.
* @nicht-modelliert 20012578/p61/abs6: Fachspezifische Einrichtungen gelten als Fachgesellschaften: Organisationsregel.
* @nicht-modelliert 20012578/p63/abs2: Günstigkeitsvergleich bei anhängigen Verfahren.
* @nicht-modelliert 20012578/p63/abs3: Strafen gelten nur für Sachverhalte nach dem Inkrafttreten (Kopf von `PsychThG/Berechtigung.lean`).
* @nicht-modelliert 20012578/p59/abs2: Behalten von mehr als zwei Berufssitzen (Verweisfehler, siehe `PsychThG/Pflichten.lean`).
* § 64 (Dokumentationen), § 65 (Mitteilungen): nicht Gegenstand dieses Moduls.
* Das Ausbildungsrecht des alten Gesetzes selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 61, 62, 63 PThG 2024 | `vorAbgeschlossenNichtGeregelt`, `antrag_ohne_nachweis_bis_maerz_2039`, `neuaufnahme_bis_oktober_2030`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychThG.AusbildungUebergang

/-- Inkrafttreten (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-- Wann eine alte Ausbildung begonnen und das Propädeutikum abgeschlossen wurde (`none`: nicht). -/
structure Ausbildung where
  propaedeutikumBeginn : Option Datum
  propaedeutikumAbschluss : Option Datum
  fachspezifikumBeginn : Option Datum
  /-- § 61 Abs 3: Tag der Neuaufnahme in das Fachspezifikum (`none`: nicht bekannt). -/
  fachspezifikumAufnahme : Option Datum

/-- § 60 Abs 1: Das Propädeutikum kann nach altem Recht bis 30. September 2030 abgeschlossen werden (Z 1 und 3 decken
    Beginn vor und nach dem Inkrafttreten; Z 2 ist ein Sonderfall von Z 3).
    @key 20012578/p60/abs1 -/
def propaedeutikumBis : Datum := ⟨2030, 9, 30⟩

/-- Kann das Propädeutikum am Tag `abschluss` noch nach altem Recht abgeschlossen werden? `none`, wenn es nicht begonnen ist. -/
def propaedeutikumAbschliessbar (a : Ausbildung) (abschluss : Datum) : Option Bool :=
  a.propaedeutikumBeginn.map fun _ => Datum.le abschluss propaedeutikumBis

/-- § 60 Abs 2, 3: Wer ab dem Inkrafttreten das alte Propädeutikum absolviert, braucht die Handlungsfähigkeit und die
    Voraussetzungen eines Bachelorstudiums; Personen nach Abs 1 Z 1 und 2 (Beginn vorher oder Voraussetzungen nach altem § 10
    Abs 1 Z 2, 4 oder 5) brauchen die zweite nicht. `tag` ist der Tag des Absolvierens; `none` vor dem Inkrafttreten, nach dem
    30. September 2030 `some false` (§ 60 Abs 1).
    @key 20012578/p60/abs2
    @key 20012578/p60/abs3 -/
def propaedeutikumVoraussetzungenErfuellt (tag beginn : Datum) (handlungsfaehig bachelorReif altVoraussetzungen : Bool) :
    Option Bool :=
  if Datum.lt tag inkraft then none
  else some (Datum.le tag propaedeutikumBis && handlungsfaehig && (bachelorReif || Datum.lt beginn inkraft || altVoraussetzungen))

/-- Ergebnis für den Abschluss des Fachspezifikums nach altem Recht. -/
inductive Erfasst where
  | bis (d : Datum)
  /-- § 61 Abs 3: Die Neuaufnahme zu diesem Tag ist nicht mehr zulässig. -/
  | aufnahmeUnzulaessig
  | nichtGeregelt
  deriving DecidableEq

/-- § 60 Abs 4: Bis wann kann die Ausbildung nach altem Recht abgeschlossen werden? Die Sperre des § 61 Abs 3 wird an der
    Aufnahme gemessen; ohne bekannte Aufnahme und mit Beginn nach dem 1. Oktober 2030 ist es `nichtGeregelt`. Ein Propädeutikum
    nach dem 30. September 2030 oder nach dem Beginn des Fachspezifikums und ein Beginn nach dem 30. September 2038 sind nicht
    erfasst (`nichtGeregelt`).
    @key 20012578/p60/abs4 -/
def fachspezifikumBis (a : Ausbildung) : Erfasst :=
  match a.fachspezifikumBeginn with
  | none => .nichtGeregelt
  | some f =>
    if Datum.lt f inkraft then .bis ⟨2038, 9, 30⟩
    else
      let weiter : Erfasst :=
        match a.propaedeutikumAbschluss with
        | some p =>
          if Datum.le inkraft p && Datum.le p propaedeutikumBis && Datum.le p f && Datum.le f ⟨2038, 9, 30⟩ then
            .bis ⟨2038, 9, 30⟩
          else .nichtGeregelt
        | none => .nichtGeregelt
      match a.fachspezifikumAufnahme with
      | some d => if Datum.le d ⟨2030, 10, 1⟩ then weiter else .aufnahmeUnzulaessig
      | none => if Datum.lt ⟨2030, 10, 1⟩ f then .nichtGeregelt else weiter

/-- § 60 Abs 5: Das Fachspezifikum darf ab Inkrafttreten nur absolvieren, wer handlungsfähig ist und das Propädeutikum
    erfolgreich abgeschlossen hat.
    @key 20012578/p60/abs5 -/
def fachspezifikumVoraussetzungenErfuellt (handlungsfaehig propaedeutikumErfolgreich : Bool) : Bool :=
  handlungsfaehig && propaedeutikumErfolgreich

/-- Stand des alten Curriculums in Stunden. -/
structure Stand where
  praktikum : Nat
  praktikumSoll : Nat
  selbsterfahrung : Nat
  selbsterfahrungSoll : Nat
  theorie : Nat
  theorieSoll : Nat

/-- § 60 Abs 7: Am 1. Oktober 2026 zumindest zwei Drittel Praktikum und je die Hälfte Selbsterfahrung und Theorie:
    zu melden und in die Berufsliste (Fachausbildung) einzutragen.
    @key 20012578/p60/abs7 -/
def meldungNach60Abs7 (s : Stand) : Bool :=
  0 < s.praktikumSoll && 0 < s.selbsterfahrungSoll && 0 < s.theorieSoll && s.praktikum * 3 ≥ s.praktikumSoll * 2 && s.selbsterfahrung * 2 ≥ s.selbsterfahrungSoll && s.theorie * 2 ≥ s.theorieSoll

/-- § 60 Abs 8: Bei 300 ECTS Studium der Psychotherapiewissenschaften „an einer anerkannten inländischen oder ausländischen
    postsekundären Bildungseinrichtung“ (`anerkannteEinrichtung`) entfallen § 10 Abs 1 Z 1 und 2 bis 30. September 2030.
    @key 20012578/p60/abs8 -/
def studiumErsetzt (ects : Nat) (anerkannteEinrichtung : Bool) (tag : Datum) : Bool :=
  anerkannteEinrichtung && ects ≥ 300 && Datum.le inkraft tag && Datum.le tag ⟨2030, 9, 30⟩

/-- § 61 Abs 1: Anbieten des Propädeutikums bis 30. September 2030, Abs 2: des Fachspezifikums bis 30. September 2038.
    `anerkannt` heißt: nach Z 1 anerkannt, oder nach Z 2 im Verfahren und binnen sechs Monaten ab der Anerkennung mit der
    Ausbildung begonnen (diese Frist ist Teil der Eingabe). `none` vor dem Inkrafttreten.
    @key 20012578/p61/abs1
    @key 20012578/p61/abs2 -/
def angebotZulaessig (fachspezifikum anerkannt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (anerkannt && Datum.le tag (if fachspezifikum then ⟨2038, 9, 30⟩ else ⟨2030, 9, 30⟩))

/-- § 61 Abs 3: Neuaufnahme in das Fachspezifikum nur bis längstens 1. Oktober 2030.
    @key 20012578/p61/abs3 -/
def neuaufnahmeZulaessig (tag : Datum) : Bool := Datum.le tag ⟨2030, 10, 1⟩

/-- § 62: Antrag ohne den Qualifikationsnachweis nur für Absolventinnen einer Übergangsausbildung und bis 1. März 2039.
    @key 20012578/p62 -/
def antragOhneQualifikationsnachweis (uebergangsausbildungAbsolviert : Bool) (antrag : Datum) : Bool :=
  uebergangsausbildungAbsolviert && Datum.le inkraft antrag && Datum.le antrag ⟨2039, 3, 1⟩

/-- § 63 Abs 1: Neuanträge in Verfahren nach altem Recht sind ab Inkrafttreten unzulässig; anhängige Verfahren laufen weiter.
    @key 20012578/p63/abs1 -/
def altesVerfahrenZulaessig (antrag : Datum) : Bool := Datum.lt antrag inkraft

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition): Ein begonnenes Propädeutikum ist genau bis zum 30. September 2030 abschließbar. -/
theorem propaedeutikum_bis_2030 (a : Ausbildung) (b : Datum) (h : a.propaedeutikumBeginn = some b) (t : Datum) :
    propaedeutikumAbschliessbar a t = some (Datum.le t ⟨2030, 9, 30⟩) := by
  simp [propaedeutikumAbschliessbar, propaedeutikumBis, h]

/-- Lücke des Wortlauts: Propädeutikum vor 2025 abgeschlossen, Fachspezifikum erst danach begonnen: nicht genannt. -/
theorem vorAbgeschlossenNichtGeregelt (a : Ausbildung) (p f : Datum) (hp : a.propaedeutikumAbschluss = some p)
    (hf : a.fachspezifikumBeginn = some f) (hpa : Datum.le inkraft p = false) (hfa : Datum.lt f inkraft = false)
    (hfe : Datum.lt ⟨2030, 10, 1⟩ f = false) (ha : a.fachspezifikumAufnahme = none) : fachspezifikumBis a = .nichtGeregelt := by
  simp [fachspezifikumBis, hf, hp, hfa, hfe, hpa, ha]

/-- Neuaufnahme nach dem 1. Oktober 2030 ist nicht mehr zulässig, am Tag selbst schon. -/
theorem neuaufnahme_bis_oktober_2030 :
    neuaufnahmeZulaessig ⟨2030, 10, 1⟩ = true ∧ neuaufnahmeZulaessig ⟨2030, 10, 2⟩ = false := by decide

/-- Der Antrag ohne Qualifikationsnachweis geht bis 1. März 2039, danach nicht. -/
theorem antrag_ohne_nachweis_bis_maerz_2039 :
    antragOhneQualifikationsnachweis true ⟨2039, 3, 1⟩ = true ∧ antragOhneQualifikationsnachweis true ⟨2039, 3, 2⟩ = false := by
  decide

/-- Wer das Fachspezifikum vor dem Inkrafttreten begonnen hat, hat bis 30. September 2038 Zeit (§ 60 Abs 4 Z 1). -/
theorem vor_2025_begonnen (a : Ausbildung) (f : Datum) (hf : a.fachspezifikumBeginn = some f)
    (h : Datum.lt f inkraft = true) : fachspezifikumBis a = .bis ⟨2038, 9, 30⟩ := by
  simp [fachspezifikumBis, hf, h]

/-! ## Beispiele -/

example : propaedeutikumAbschliessbar ⟨some ⟨2024, 1, 1⟩, none, none, none⟩ ⟨2030, 9, 30⟩ = some true := by
  rw [propaedeutikum_bis_2030 _ ⟨2024, 1, 1⟩ rfl]; decide
example : propaedeutikumAbschliessbar ⟨some ⟨2024, 1, 1⟩, none, none, none⟩ ⟨2030, 10, 1⟩ = some false := by decide
example : propaedeutikumAbschliessbar ⟨none, none, none, none⟩ ⟨2026, 1, 1⟩ = none := by decide
example : propaedeutikumVoraussetzungenErfuellt ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ true true false = some true ∧
    propaedeutikumVoraussetzungenErfuellt ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ true false true = some true ∧
    propaedeutikumVoraussetzungenErfuellt ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ true false false = some false ∧
    propaedeutikumVoraussetzungenErfuellt ⟨2025, 3, 1⟩ ⟨2024, 10, 1⟩ true false false = some true ∧
    propaedeutikumVoraussetzungenErfuellt ⟨2025, 3, 1⟩ ⟨2024, 10, 1⟩ false true true = some false ∧
    propaedeutikumVoraussetzungenErfuellt ⟨2024, 12, 31⟩ ⟨2024, 10, 1⟩ true true true = none := by decide
example : propaedeutikumVoraussetzungenErfuellt ⟨2030, 9, 30⟩ ⟨2025, 1, 1⟩ true true false = some true ∧
    propaedeutikumVoraussetzungenErfuellt ⟨2030, 10, 1⟩ ⟨2025, 1, 1⟩ true true false = some false := by decide
example : fachspezifikumBis ⟨none, some ⟨2024, 6, 1⟩, some ⟨2025, 6, 1⟩, none⟩ = .nichtGeregelt :=
  vorAbgeschlossenNichtGeregelt _ _ _ rfl rfl (by decide) (by decide) (by decide) rfl
example : fachspezifikumBis ⟨none, some ⟨2025, 6, 1⟩, some ⟨2025, 9, 1⟩, none⟩ = .bis ⟨2038, 9, 30⟩ := by decide
example : fachspezifikumBis ⟨none, none, some ⟨2024, 9, 1⟩, none⟩ = .bis ⟨2038, 9, 30⟩ :=
  vor_2025_begonnen _ _ rfl (by decide)
example : fachspezifikumBis ⟨none, some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, none⟩ = .bis ⟨2038, 9, 30⟩ := by decide
example : fachspezifikumBis ⟨none, none, none, none⟩ = .nichtGeregelt := by decide
-- § 61 Abs 3 zählt die Aufnahme, nicht den Beginn.
example : fachspezifikumBis ⟨none, some ⟨2029, 1, 1⟩, some ⟨2030, 10, 15⟩, some ⟨2030, 9, 30⟩⟩ = .bis ⟨2038, 9, 30⟩ ∧
    fachspezifikumBis ⟨none, some ⟨2029, 1, 1⟩, some ⟨2030, 10, 15⟩, some ⟨2030, 10, 1⟩⟩ = .bis ⟨2038, 9, 30⟩ ∧
    fachspezifikumBis ⟨none, some ⟨2029, 1, 1⟩, some ⟨2030, 10, 15⟩, some ⟨2030, 10, 2⟩⟩ = .aufnahmeUnzulaessig ∧
    fachspezifikumBis ⟨none, some ⟨2029, 1, 1⟩, some ⟨2030, 10, 15⟩, none⟩ = .nichtGeregelt := by decide
-- Propädeutikum nach dem 30. September 2030 oder erst nach dem Beginn des Fachspezifikums.
example : fachspezifikumBis ⟨none, some ⟨2031, 1, 1⟩, some ⟨2029, 1, 1⟩, none⟩ = .nichtGeregelt ∧
    fachspezifikumBis ⟨none, some ⟨2026, 1, 1⟩, some ⟨2025, 6, 1⟩, none⟩ = .nichtGeregelt := by decide
example : fachspezifikumVoraussetzungenErfuellt true true = true ∧ fachspezifikumVoraussetzungenErfuellt true false = false := by decide
example : meldungNach60Abs7 ⟨200, 300, 100, 200, 300, 600⟩ = true ∧ meldungNach60Abs7 ⟨199, 300, 100, 200, 300, 600⟩ = false ∧
    meldungNach60Abs7 ⟨200, 300, 99, 200, 300, 600⟩ = false ∧ meldungNach60Abs7 ⟨200, 300, 100, 200, 299, 600⟩ = false := by
  decide
example : studiumErsetzt 300 true ⟨2030, 9, 30⟩ = true ∧ studiumErsetzt 300 true ⟨2030, 10, 1⟩ = false ∧
    studiumErsetzt 299 true ⟨2026, 1, 1⟩ = false ∧ studiumErsetzt 300 false ⟨2030, 9, 30⟩ = false := by decide
example : studiumErsetzt 300 true ⟨2025, 1, 1⟩ = true ∧ studiumErsetzt 300 true ⟨2024, 12, 31⟩ = false := by decide
example : angebotZulaessig false true ⟨2030, 9, 30⟩ = some true ∧ angebotZulaessig false true ⟨2030, 10, 1⟩ = some false ∧
    angebotZulaessig true true ⟨2038, 9, 30⟩ = some true ∧ angebotZulaessig true false ⟨2030, 1, 1⟩ = some false ∧
    angebotZulaessig true true ⟨2024, 12, 31⟩ = none := by decide
example : antragOhneQualifikationsnachweis false ⟨2030, 1, 1⟩ = false := by decide
example : altesVerfahrenZulaessig ⟨2024, 12, 31⟩ = true ∧ altesVerfahrenZulaessig ⟨2025, 1, 1⟩ = false := by decide

end AustrianLawLean.PsychThG.AusbildungUebergang
