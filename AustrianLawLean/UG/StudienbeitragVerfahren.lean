import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UG.Studienbeitrag

/-!
# Studienbeitrag: Studienzeit, Rückerstattung, Nachzahlung und Verfahren (§§ 91, 92 UG, § 4 Studienbeitragsverordnung)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026. § 91
(`NOR40269698`), § 92 (`NOR40269699`).

Fassung: RIS, Studienbeitragsverordnung (Gesetzesnummer `20010724`), gelesen am 31. Dezember 2026: § 4
(`NOR40246755`).

Ergänzt `AustrianLawLean.UG.Studienbeitrag`, das die Höhe des Beitrags, die Erlassgründe und die Meldung der
Fortsetzung rechnet.

Zitate:
* **§ 91 Abs 1 Z 3 und 4 UG:** „eines Erweiterungsstudiums gemäß § 54a, wobei 30 ECTS-Anrechnungspunkte einem Semester
  entsprechen und gegebenenfalls auf ganze Semester aufzurunden ist,“ und „eines Erweiterungsstudiums gemäß § 54b, wobei
  die vorgesehene Studienzeit für das Erweiterungsstudium zur Erweiterung des Bachelorstudiums acht Semester und für das
  Erweiterungsstudium zur Erweiterung des Masterstudiums vier Semester beträgt“.
* **§ 92 Abs 3 Satz 1 UG:** „Studierende, denen gemäß Abs. 1 Z 1 und 2 der Studienbeitrag erlassen wurde und die in
  diesem Semester keine Studien oder Praxiszeiten im Sinne dieser Bestimmungen im Ausland absolviert haben, haben den
  Studienbeitrag nachträglich zu entrichten.“
* **§ 92 Abs 4 Satz 1 UG:** „Sofern Studierende den Erlass des Studienbeitrages durch unvollständige oder unwahre
  Angaben maßgebender Tatsachen schuldhaft veranlasst oder erschlichen haben, haben sie unbeschadet strafrechtlicher
  Verantwortlichkeit den doppelten Studienbeitrag zu entrichten.“
* **§ 92 Abs 5 Satz 2 UG:** „Studierenden, die auf Grund eines unvorhergesehenen und unabwendbaren Eintritts eines
  Beurlaubungsgrundes während des Semesters beurlaubt wurden, ist auf Antrag ein bereits bezahlter Studienbeitrag
  rückzuerstatten, sofern der Zeitraum der Beurlaubung mehr als die Hälfte des betreffenden Semesters umfasst, wobei die
  lehrveranstaltungsfreie Zeit nicht zu berücksichtigen ist.“
* **§ 4 Abs 8 Satz 2 und 3 Studienbeitragsverordnung:** „Für eine solche Rückerstattung hat daher eine Beurlaubung im
  Wintersemester bis spätestens 30. November und im Sommersemester bis spätestens 30. April zu erfolgen. Ein solcher
  Antrag auf Rückerstattung des Studienbeitrages ist für das Wintersemester bis 28. oder 29. Februar, ein Antrag auf
  Rückerstattung des Studienbeitrages für das Sommersemester ist bis 30. September zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Stand 31. Dezember 2026. Die Änderung des § 91 Abs 1 Z 3 und 4 durch BGBl. I Nr. 50/2024 gilt seit 1. Oktober 2024
(§ 143 Abs 94 Z 2).

## Rechtsprechung

VwGH, Rechtssatz (31. Dezember 2026): RS 2011/10/0179 (9. 12. 2013) sieht die Frist für den Antrag auf Rückzahlung
nach § 2b Abs 3 StubeiV 2004 (Vorgängerverordnung) als materiellrechtlich an. Auf die heutige Verordnung ist das nicht
ohne Weiteres übertragen; das Modell gibt nur den Tag aus und rechnet keine Verschiebung.

## Befunde

* **Spätestens 30. November oder 30. April (`beurlaubung_spaet_nicht_sicher`):** Die Verordnung leitet aus der Hälfte
  des Semesters ein Datum ab. Wer später beurlaubt wird und dennoch mehr als die Hälfte erreicht (lehrveranstaltungsfreie
  Zeit abgezogen), bekommt im Modell `offen`.
* **Falsche Angaben kosten doppelt (`falschangabe_doppelt`).**

## Annahmen

* Die Dauer des Zeitraums der Beurlaubung im Verhältnis zum Semester ohne lehrveranstaltungsfreie Zeit ist eine
  Eingabe (mehr als die Hälfte oder nicht).

## Nicht modelliert

* @nicht-modelliert 20002128/p91/abs5/satz1: Zahlung im Voraus; bis wann, legt der Zeitraum der Universität fest (§ 62 Abs 1, `AustrianLawLean.UG.Studium`).
* @nicht-modelliert 20002128/p91/abs6: Ermächtigung zur Verordnung.
* @nicht-modelliert 20002128/p91/abs5/satz2: Verbleib der Studienbeiträge bei der Universität.
* @nicht-modelliert 20002128/p91/abs5/satz3: Aufteilung zwischen Einrichtungen durch Vereinbarung.
* @nicht-modelliert 20002128/p92/abs2/satz1: Zuständigkeit des Rektorats.
* @nicht-modelliert 20002128/p92/abs2/satz2: Beilage der Nachweise, Formerfordernis.
* @nicht-modelliert 20002128/p92/abs6/satz1: Verordnungsermächtigung.
* @nicht-modelliert 20002128/p92/abs6/satz2: Privatwirtschaftsverwaltung, Weg der Entscheidung.
* @nicht-modelliert 20010724/p4/abs1: Antragstellung je Einrichtung und Erlass von Amts wegen.
* @nicht-modelliert 20010724/p4/abs2: Art der Nachweise.
* @nicht-modelliert 20010724/p4/abs3: Nachweis je Semester.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92 UG, § 4 StubeiV | `beurlaubung_spaet_nicht_sicher`, `falschangabe_doppelt`, `bachelor_180_ects_sechs_semester`

namespace AustrianLawLean.UG.StudienbeitragVerfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UG.Studium (Semesterart Tag)

/-! ## Vorgesehene Studienzeit (§ 91 Abs 1) -/

/-- Art des Studiums für die vorgesehene Studienzeit. -/
inductive Studienart where
  /-- Z 1: Bachelor- oder Masterstudium mit so vielen ECTS. -/
  | bachelorOderMaster (ects : Nat)
  /-- Z 2: Doktorat, kombiniert, oder Abschnitt eines Diplomstudiums mit so vielen Semestern laut Curriculum. -/
  | nachCurriculum (semester : Nat)
  /-- Z 3: Erweiterungsstudium nach § 54a mit so vielen ECTS. -/
  | erweiterung54a (ects : Nat)
  /-- Z 4: Erweiterungsstudium nach § 54b zum Bachelor. -/
  | erweiterung54bBachelor
  /-- Z 4: Erweiterungsstudium nach § 54b zum Master. -/
  | erweiterung54bMaster
  deriving DecidableEq, Repr

/-- § 91 Abs 1 Z 1 bis 4: Vorgesehene Studienzeit in Semestern. Bei Z 1 ergibt nur ein Vielfaches von 30 ECTS eine
    Zahl (das Gesetz rundet dort nicht), bei Z 3 wird aufgerundet.
    * @key 20002128/p91/abs1/z1
    * @key 20002128/p91/abs1/z2
    * @key 20002128/p91/abs1/z3
    * @key 20002128/p91/abs1/z4 -/
def vorgeseheneSemester : Studienart → Option Nat
  | .bachelorOderMaster e => if e % 30 = 0 then some (e / 30) else none
  | .nachCurriculum n => some n
  | .erweiterung54a e => some ((e + 29) / 30)
  | .erweiterung54bBachelor => some 8
  | .erweiterung54bMaster => some 4

/-- § 91 Abs 4: Bei mehreren Studien, auch an mehreren Einrichtungen, ist der Beitrag nur einmal zu entrichten.
    * @key 20002128/p91/abs4/satz1
    * @key 20002128/p91/abs4/satz2 -/
def anzahlBeitraege (zulassungen : Nat) : Nat := min zulassungen 1

/-! ## Erlass, Nachzahlung und Rückerstattung (§ 92) -/

/-- § 92 Abs 3 und 4: Nachzahlung. Nach einem Erlass wegen Mobilität oder Auslandsstudium (Z 1 und 2) ist der Beitrag
    nachzuzahlen, wenn im Semester keine Zeiten im Ausland absolviert wurden.
    * @key 20002128/p92/abs3/satz1
    * @key 20002128/p92/abs3/satz2 -/
def nachzahlung (erlassWegenAusland imAuslandGewesen : Bool) : Wertung :=
  if erlassWegenAusland && !imAuslandGewesen then .ja else .offen

/-- § 92 Abs 4: Bei schuldhaft durch falsche oder unvollständige Angaben erreichtem Erlass ist der doppelte Beitrag
    zu entrichten. `beitrag`: der Studienbeitrag des Semesters in Cent. Ist das Verschulden offen, ist es der Betrag
    auch.
    * @key 20002128/p92/abs4/satz1
    * @key 20002128/p92/abs4/satz2 -/
def beitragNachFalschangabe (falscheAngaben : Bool) (schuldhaft : Wertung) (beitrag : Nat) : Option Nat :=
  if !falscheAngaben then none
  else match schuldhaft with
    | .ja => some (2 * beitrag)
    | _ => none

/-- § 4 Abs 8 Satz 2 Studienbeitragsverordnung: letzter Tag der Beurlaubung, ab der die Rückerstattung möglich ist.
    * @key 20010724/p4/abs8/satz2 -/
def beurlaubungBisFuerRueckerstattung : Semesterart → Tag
  | .winter => ⟨11, 30⟩
  | .sommer => ⟨4, 30⟩

/-- § 92 Abs 5 Satz 2 UG mit § 4 Abs 8 Studienbeitragsverordnung: Rückerstattung eines bezahlten Beitrags nach
    Beurlaubung während des Semesters. `unvorhergesehen`: der Beurlaubungsgrund trat unvorhergesehen und unabwendbar
    ein. `mehrAlsDieHaelfte`: die Beurlaubung umfasst mehr als die Hälfte des Semesters ohne lehrveranstaltungsfreie
    Zeit. `bisStichtag`: die Beurlaubung erfolgte bis zum Stichtag der Verordnung.
    * @key 20002128/p92/abs5/satz2
    * @key 20010724/p4/abs8/satz1 -/
def rueckerstattungNachBeurlaubung (antrag bezahlt : Bool) (unvorhergesehen : Wertung) (mehrAlsDieHaelfte bisStichtag : Bool) :
    Wertung :=
  if !antrag || !bezahlt || !mehrAlsDieHaelfte then .nein
  else Wertung.und unvorhergesehen (if bisStichtag then .ja else .offen)

/-- § 4 Abs 8 Satz 3 Studienbeitragsverordnung: Antrag auf diese Rückerstattung bis 28. oder 29. Februar (Winter) und
    bis 30. September (Sommer), wie in § 4 Abs 7.
    * @key 20010724/p4/abs8/satz3 -/
def antragRueckerstattungBeurlaubungBis (s : Semesterart) : Tag := AustrianLawLean.UG.Studienbeitrag.rueckerstattungAntragBis s

/-- § 92 Abs 5a: Rückerstattung bei erfüllter Vereinbarung über die Studienleistung, wenn diese sie vorsieht.
    * @key 20002128/p92/abs5a -/
def rueckerstattungNachVereinbarung (antrag bezahlt verpflichtungenErfuellt vereinbarungSiehtVor : Bool) : Bool :=
  antrag && bezahlt && verpflichtungenErfuellt && vereinbarungSiehtVor

/-- § 92 Abs 6 Satz 4: Auf die Befreiung nach Abs 6 besteht kein Rechtsanspruch. Ergebnis: ob das Ergebnis eines
    Antrags feststeht, nur wenn die Verordnung den Staat nicht nennt (dann `nein`).
    * @key 20002128/p92/abs6/satz4 -/
def befreiungAbs6 (staatInVerordnung : Bool) : Wertung := if staatInVerordnung then .offen else .nein

/-- § 92 Abs 6 Satz 3: Das Rektorat hat binnen vier Wochen ab Antragstellung zu entscheiden. `tage` seit dem Antrag.
    * @key 20002128/p92/abs6/satz3 -/
def befreiungsfristAbgelaufen (tage : Nat) : Bool := decide (28 < tage)

/-! ## Dauer eines Erlasses (§ 4 Abs 4 Studienbeitragsverordnung) -/

/-- Grund des Erlasses, soweit er die Dauer bestimmt. -/
inductive Erlassdauergrund where
  /-- § 92 Abs 1 Z 4 oder 7: Krankheit, Schwangerschaft, Betreuung oder Studienbeihilfe. -/
  | gehindertOderBeihilfe
  /-- Z 6: Behinderung von mindestens 50 Prozent. -/
  | behinderung
  /-- Alle anderen. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 4 Abs 4: höchstens so viele Semester, in denen der Erlass gewährt werden kann; `none` heißt für die gesamte
    Studiendauer.
    * @key 20010724/p4/abs4 -/
def erlassLaengstensSemester : Erlassdauergrund → Option Nat
  | .gehindertOderBeihilfe => some 2
  | .behinderung => none
  | .anderer => some 1

/-! ## Sätze und Beispiele -/

/-- Befund: Wird nach dem Stichtag beurlaubt, ist die Rückerstattung im Modell nicht sicher, auch wenn die Hälfte
    erreicht wäre. -/
theorem beurlaubung_spaet_nicht_sicher (u : Wertung) : rueckerstattungNachBeurlaubung true true u true false ≠ .ja := by
  cases u <;> decide

/-- Befund: Schuldhaft falsche Angaben verdoppeln den Beitrag. -/
theorem falschangabe_doppelt :
    beitragNachFalschangabe true .ja AustrianLawLean.UG.Studienbeitrag.beitragStandardCent = some 72672 := by
  decide

/-- Befund: Ein Bachelorstudium mit 180 ECTS hat sechs Semester. -/
theorem bachelor_180_ects_sechs_semester : vorgeseheneSemester (.bachelorOderMaster 180) = some 6 := by
  decide

/-- Beispiele zur Studienzeit und zur Zahl der Beiträge. -/
example :
    vorgeseheneSemester (.bachelorOderMaster 120) = some 4 ∧ vorgeseheneSemester (.bachelorOderMaster 100) = none ∧
    vorgeseheneSemester (.nachCurriculum 6) = some 6 ∧ vorgeseheneSemester (.erweiterung54a 30) = some 1 ∧
    vorgeseheneSemester (.erweiterung54a 31) = some 2 ∧ vorgeseheneSemester .erweiterung54bBachelor = some 8 ∧
    vorgeseheneSemester .erweiterung54bMaster = some 4 ∧ anzahlBeitraege 0 = 0 ∧ anzahlBeitraege 1 = 1 ∧
    anzahlBeitraege 3 = 1 := by
  decide

/-- Beispiele zur Nachzahlung, Falschangabe, Rückerstattung. -/
example :
    nachzahlung true false = .ja ∧ nachzahlung true true = .offen ∧ nachzahlung false false = .offen ∧
    beitragNachFalschangabe false .ja 36336 = none ∧ beitragNachFalschangabe true .offen 36336 = none ∧
    beitragNachFalschangabe true .nein 36336 = none ∧
    rueckerstattungNachBeurlaubung true true .ja true true = .ja ∧
    rueckerstattungNachBeurlaubung true true .nein true true = .nein ∧
    rueckerstattungNachBeurlaubung true true .offen true true = .offen ∧
    rueckerstattungNachBeurlaubung true true .ja false true = .nein ∧
    rueckerstattungNachBeurlaubung true false .ja true true = .nein ∧
    rueckerstattungNachBeurlaubung false true .ja true true = .nein ∧
    rueckerstattungNachBeurlaubung true true .ja true false = .offen ∧
    rueckerstattungNachVereinbarung true true true true = true ∧ rueckerstattungNachVereinbarung true true true false = false ∧
    rueckerstattungNachVereinbarung true true false true = false ∧ rueckerstattungNachVereinbarung true false true true = false ∧
    rueckerstattungNachVereinbarung false true true true = false ∧
    befreiungAbs6 true = .offen ∧ befreiungAbs6 false = .nein ∧ befreiungsfristAbgelaufen 28 = false ∧
    befreiungsfristAbgelaufen 29 = true := by
  decide

/-- Beispiele zu den Stichtagen und zur Dauer des Erlasses. -/
example :
    beurlaubungBisFuerRueckerstattung .winter = ⟨11, 30⟩ ∧ beurlaubungBisFuerRueckerstattung .sommer = ⟨4, 30⟩ ∧
    antragRueckerstattungBeurlaubungBis .winter = ⟨2, 28⟩ ∧ antragRueckerstattungBeurlaubungBis .sommer = ⟨9, 30⟩ ∧
    erlassLaengstensSemester .gehindertOderBeihilfe = some 2 ∧ erlassLaengstensSemester .behinderung = none ∧
    erlassLaengstensSemester .anderer = some 1 := by
  decide

/-- Randbeispiel: 900 ECTS sind 30 Semester. -/
example : vorgeseheneSemester (.bachelorOderMaster 900) = some 30 := by
  decide

end AustrianLawLean.UG.StudienbeitragVerfahren
