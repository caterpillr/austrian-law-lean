import AustrianLawLean.GSG.Einrichtung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewebe: Zertifikat der Entnahmeeinrichtung, Pflichten der Anwender und Berichte (§§ 19, 32, 33 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 19 (`NOR40096686`), § 32 (`NOR40203835`), § 33 (`NOR40203836`).

Zitat (RIS, geltende Fassung):
* **§ 19 Abs 5 GSG:** „ein Zertifikat innerhalb von sechs Monaten ab vollständiger Meldung über die Eignung zur Gewinnung von
  Zellen oder Geweben auszustellen.“
* **§ 32 Abs 1 GSG:** Anwender haben jede Verwendung „nach dem Stand der Wissenschaft in einem Datenarchiv zu dokumentieren und
  mindestens 30 Jahre lang aufzubewahren“.
* **§ 32 Abs 2 GSG:** Ärzte und Zahnärzte haben schwerwiegende unerwünschte Reaktionen und Qualitäts- oder Sicherheitsmängel
  „unverzüglich der Gewebebank, von der sie die Zellen oder das Gewebe erhalten haben bzw. im Falle der Direktverwendung der
  Entnahmeeinrichtung“ zu melden; bei Direktverwendung „ist darüber hinaus vom Anwender eine Meldung an das Bundesamt für
  Sicherheit im Gesundheitswesen zu erstatten“.
* **§ 33 Abs 2 GSG:** dem Bundesminister „jährlich bis zum 30. Juni einen Bericht“ über die Meldungen des vorangegangenen
  Kalenderjahres.

## Rechtsprechung

Suchweg: siehe `GSG/Aufsicht.lean`.

## Befunde

* Bei Direktverwendung melden Arzt oder Ärztin an die Entnahmeeinrichtung und der Anwender zusätzlich an das Bundesamt (`direktverwendung_zwei_empfaenger`).
* Sechs Angaben sind in jeder Verwendungsdokumentation Pflicht; der Einheitliche Europäische Code nur, falls vorhanden
  (`code_nur_falls_vorhanden`).

## Geltungsbeginn

Frühere Fassungen, gelesen am 28. Dezember 2026: § 32 bis 28. April 2017 (`NOR40096699`: Dokumentation ohne Aufbewahrungsdauer
und ohne Z 7; Abs 2 wie heute) und bis 24. Mai 2018 (`NOR40188215`); § 33 bis 24. Mai 2018 (`NOR40096700`, Abs 2 wie heute). Ob die
dreißig Jahre auch für Verwendungen vor dem 29. April 2017 gelten, sagt der Text nicht; die Funktion gibt dafür `none`.

Das GSG gilt seit 20. März 2008. § 32 Abs 1 (Dokumentation) wurde mit BGBl. I Nr. 105/2016 am 29. April 2017 neu gefasst
(§ 37a Abs 1); die Dokumentationsfunktionen geben davor `none`.

## Nicht modelliert

* § 19 Abs 2 und 4 (Änderungsmeldung und Unterlagen), § 32 Abs 1a (Zugriffsrechte und Datensicherheit), § 33 Abs 1 und § 34
  (Vigilanzregister, Datenübermittlung).
* §§ 17 und 17a (Meldungen und Unterrichtung der Gewebebanken und Entnahmeeinrichtungen, ohne Frist in Tagen), § 36a
  (EU-Kompendium, mit zehn Arbeitstagen) und § 40 (Berichte der Behörde, alle drei Jahre): Pflichten von Einrichtungen und Behörde,
  nicht gerechnet.
* Ob eine Reaktion schwerwiegend ist und mit der Qualität der Zellen zusammenhängen könnte: Wertungen.
* Die Meldung ist ‚unverzüglich‘ zu erstatten; eine Frist in Tagen nennt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 32, 33 GSG: Zertifikatsfrist, Verwendungsdokumentation, Meldewege der Ärzte, Jahresbericht | `direktverwendung_zwei_empfaenger`, `code_nur_falls_vorhanden`

namespace AustrianLawLean.GSG.Anwender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GSG.Einrichtung (inkrafttreten einfuhrRegelAb)

/-- § 19 Abs 5: ob das Zertifikat am `tag` noch innerhalb von sechs Monaten ab der vollständigen Meldung `meldung` ausgestellt ist.
Endet der Zeitraum an einem freien Tag, ist bis zum nächsten Werktag `offen`. -/
def entnahmeZertifikatFrist (meldung tag : Datum) : Option Wertung :=
  if Datum.lt meldung inkrafttreten then none else some (rechtzeitigMitOderOhneVerschiebung (meldung.plusMonate 6) tag)

/-- Die sieben Angaben des § 32 Abs 1 Z 1 bis 7. -/
structure Dokumentation where
  /-- Z 1: Kennung der Gewebebank oder, bei Direktverwendung, der Entnahmeeinrichtung. -/
  herkunft : Bool
  /-- Z 2: Kennung des Anwenders. -/
  anwender : Bool
  /-- Z 3: Zell- oder Gewebeart. -/
  art : Bool
  /-- Z 4: Produktkennung. -/
  produkt : Bool
  /-- Z 5: Empfängerkennung. -/
  empfaenger : Bool
  /-- Z 6: Datum der Anwendung. -/
  datum : Bool
  /-- Ob es einen Einheitlichen Europäischen Code gibt. -/
  codeVorhanden : Bool
  /-- Z 7: Einheitlicher Europäischer Code vermerkt. -/
  code : Bool
  deriving DecidableEq, Repr

/-- § 32 Abs 1: die Nummern der fehlenden Angaben. `none` vor dem 29. April 2017 (frühere Fassung nicht modelliert). -/
def fehlendeAngaben (anwendung : Datum) (d : Dokumentation) : Option (List Nat) :=
  if Datum.lt anwendung einfuhrRegelAb then none
  else some (
    (if d.herkunft then [] else [1]) ++ (if d.anwender then [] else [2]) ++ (if d.art then [] else [3]) ++
    (if d.produkt then [] else [4]) ++ (if d.empfaenger then [] else [5]) ++ (if d.datum then [] else [6]) ++
    (if d.codeVorhanden && !d.code then [7] else []))

/-- § 32 Abs 1: mindestens dreißig Jahre aufzubewahren, hier gezählt ab der Verwendung (Lesart: den Beginn nennt der Text nicht).
`none` vor dem 29. April 2017. -/
def aufzubewahren (anwendung stichtag : Datum) : Option Bool :=
  if Datum.lt anwendung einfuhrRegelAb then none else some (Datum.le stichtag (anwendung.plusJahre 30))

/-- Empfänger einer Meldung. -/
inductive Empfaenger where
  /-- Die Gewebebank, von der die Zellen stammen. -/
  | gewebebank
  /-- Die Entnahmeeinrichtung, die die Zellen gewonnen hat. -/
  | entnahmeeinrichtung
  /-- Das Bundesamt für Sicherheit im Gesundheitswesen. -/
  | bundesamt
  deriving DecidableEq, Repr

/-- § 32 Abs 2: die Empfänger der Meldungen, die eine Person nach diesem Absatz schuldet. Satz 1 verpflichtet Ärzte und Zahnärzte zur
Meldung an die Gewebebank oder, bei Direktverwendung, an die Entnahmeeinrichtung; Satz 2 den ‚Anwender‘ (§ 2 Z 18: Krankenanstalten
und freiberuflich tätige Ärzte und Zahnärzte, die für die Verwendung verantwortlich sind) bei Direktverwendung zusätzlich zur
Meldung an das Bundesamt. `betroffen` ist die Wertung, dass eine schwerwiegende unerwünschte Reaktion (Z 1) oder ein Qualitäts-
oder Sicherheitsmangel (Z 2) vorliegt, der in Zusammenhang stehen könnte. Die leere Liste heißt nur: Abs 2 verlangt von dieser Person
nichts. `none` bei offener Wertung oder vor dem 20. März 2008. -/
def meldung (stichtag : Datum) (arztOderZahnarzt anwender direktverwendung : Bool) (betroffen : Wertung) : Option (List Empfaenger) :=
  if Datum.lt stichtag inkrafttreten then none
  else match betroffen with
    | .nein => some []
    | .offen => none
    | .ja => some (
        (if arztOderZahnarzt then [if direktverwendung then .entnahmeeinrichtung else .gewebebank] else []) ++
        (if anwender && direktverwendung then [.bundesamt] else []))

/-- § 33 Abs 2: ob der Jahresbericht über `berichtsjahr` bei Vorlage am `abgabe` rechtzeitig ist: bis zum 30. Juni des Folgejahres.
Fällt der 30. Juni auf einen freien Tag, ist bis zum nächsten Werktag `offen`. -/
def vigilanzberichtRechtzeitig (berichtsjahr : Nat) (abgabe : Datum) : Option Wertung :=
  if berichtsjahr < 2008 then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 6, 30⟩ abgabe)

/-! ## Sätze -/

theorem zertifikat_sechs_monate :
    entnahmeZertifikatFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = some .ja ∧
    entnahmeZertifikatFrist ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = some .nein ∧
    entnahmeZertifikatFrist ⟨2008, 3, 19⟩ ⟨2008, 4, 1⟩ = none := by decide +kernel

/-- Vollständig ohne Code, wenn es keinen gibt; fehlt der vorhandene Code, fehlt Z 7. -/
theorem code_nur_falls_vorhanden :
    fehlendeAngaben ⟨2026, 1, 1⟩ ⟨true, true, true, true, true, true, false, false⟩ = some [] ∧
    fehlendeAngaben ⟨2026, 1, 1⟩ ⟨true, true, true, true, true, true, true, false⟩ = some [7] ∧
    fehlendeAngaben ⟨2026, 1, 1⟩ ⟨false, false, false, false, false, false, true, true⟩ = some [1, 2, 3, 4, 5, 6] ∧
    fehlendeAngaben ⟨2017, 4, 28⟩ ⟨true, true, true, true, true, true, false, false⟩ = none := by decide +kernel

/-- Dreißig Jahre: am Jahrestag noch Pflicht, am Tag danach nicht. -/
theorem anwender_dreissig_jahre :
    aufzubewahren ⟨2020, 6, 30⟩ ⟨2050, 6, 30⟩ = some true ∧ aufzubewahren ⟨2020, 6, 30⟩ ⟨2050, 7, 1⟩ = some false ∧
    aufzubewahren ⟨2017, 4, 28⟩ ⟨2030, 1, 1⟩ = none := by decide

theorem direktverwendung_zwei_empfaenger :
    meldung ⟨2026, 1, 1⟩ true true true .ja = some [.entnahmeeinrichtung, .bundesamt] ∧
    meldung ⟨2026, 1, 1⟩ true false true .ja = some [.entnahmeeinrichtung] ∧
    meldung ⟨2026, 1, 1⟩ false true true .ja = some [.bundesamt] ∧
    meldung ⟨2026, 1, 1⟩ true true false .ja = some [.gewebebank] ∧
    meldung ⟨2026, 1, 1⟩ false true false .ja = some [] ∧
    meldung ⟨2026, 1, 1⟩ true true false .nein = some [] ∧
    meldung ⟨2026, 1, 1⟩ true true false .offen = none ∧
    meldung ⟨2008, 3, 19⟩ true true true .ja = none := by decide

/-- Der 30. Juni 2026 ist ein Dienstag; der 30. Juni 2024 ein Sonntag. -/
theorem bericht_juni_grenze :
    vigilanzberichtRechtzeitig 2025 ⟨2026, 6, 30⟩ = some .ja ∧ vigilanzberichtRechtzeitig 2025 ⟨2026, 7, 1⟩ = some .nein ∧
    vigilanzberichtRechtzeitig 2023 ⟨2024, 7, 1⟩ = some .offen ∧ vigilanzberichtRechtzeitig 2023 ⟨2024, 7, 2⟩ = some .nein ∧
    vigilanzberichtRechtzeitig 2007 ⟨2008, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.GSG.Anwender
