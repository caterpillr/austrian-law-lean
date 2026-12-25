import AustrianLawLean.GSG.Einrichtung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewebe: Aufbewahrungsfristen, Jahresbericht und Verschwiegenheit (§§ 5, 6, 16, 18 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 5 (`NOR40203831`), § 6 (`NOR40188205`), § 16 (`NOR40203833`), § 18 (`NOR40203834`).

Frühere Fassungen, gelesen am 25. Dezember 2026: § 16 bis 28. April 2017 (`NOR40096683`, `NOR40153063`): Bericht bis 30. Juni.
§§ 5, 6 und 18 haben in den gelesenen früheren Fassungen (`NOR40096672`, `NOR40096673`, `NOR40096685`) dieselben Fristen und Gründe.

Zitat (RIS, geltende Fassung):
* **§ 5 Abs 4 GSG** (Entnahmeeinrichtung): „Die Dokumentation ist durch mindestens zehn Jahre – jene Teile, die für die lückenlose
  Rückverfolgbarkeit unerlässlich sind, durch mindestens 30 Jahre – aufzubewahren“. § 16 Abs 5 bestimmt dasselbe für Gewebebanken.
* **§ 6 Abs 4 GSG:** Vereinbarungen „sind nach dem Ende ihrer Wirksamkeit durch mindestens 10 Jahre aufzubewahren“.
* **§ 16 Abs 6 GSG:** „bis zum 30. April jährlich einen Bericht über ihre Tätigkeit im vorangegangenen Kalenderjahr vorzulegen“.
* **§ 18 Abs 2 GSG:** „Die Verschwiegenheitspflicht besteht nicht, wenn 1. die durch die Offenbarung des Geheimnisses bedrohte
  Person die in der Entnahmeeinrichtung bzw. in der Gewebebank tätige oder tätig gewesene Person von der Geheimhaltung entbunden hat,
  2. die Offenbarung des Geheimnisses nach Art und Inhalt zum Schutz höherwertiger Interessen der öffentlichen Gesundheitspflege oder
  der Rechtspflege unbedingt erforderlich ist, oder 3. Meldeverpflichtungen hinsichtlich übertragbarer Krankheiten eingehalten werden.“

## Rechtsprechung

Suchweg am 25. Dezember 2026: siehe `GSG/Einrichtung.lean`; zu §§ 5, 6, 16 und 18 keine Entscheidung gefunden.

## Geltungsbeginn

Das GSG gilt seit 20. März 2008; die Berichtsfrist 30. April seit 29. April 2017, davor 30. Juni. Der Bericht über 2016 fällt in den
Übergang (beide Lesarten). Fristenden auf freien Tagen sind `offen` bis zum nächsten Werktag (die Frage, ob § 33 Abs 2 AVG für diese
Berichtspflicht gilt, ist nicht entschieden).

## Befunde

* Die Vereinbarungsfrist der Entnahmeeinrichtung läuft ab dem Ende der Wirksamkeit, nicht ab dem Abschluss (`vereinbarung_grenze`).
* Für den Bericht über 2016 ist jeder Abgabetag vom 1. Mai bis zum 30. Juni 2017 offen
  (`bericht_2016`).
* Gegenüber dem BSG kennt § 18 Abs 2 GSG einen dritten Grund: die Meldepflicht bei übertragbaren Krankheiten (`meldung_hebt_auf`).

## Nicht modelliert

* Beginn der Zehn- und Dreißigjahresfrist der Dokumentation: Das Gesetz nennt ihn nicht; `beginn` ist eine Eingabe.
* § 18 Abs 3 (Angaben über Spender und Empfänger sind vom Auskunftsrecht ausgenommen; keine Voraussetzung), § 5 Abs 1 bis 3 und 6,
  § 16 Abs 1 bis 3 (Inhalt und Form).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 16, 18 GSG: Aufbewahrung von Dokumentation und Vereinbarungen, Jahresbericht der Gewebebank, Verschwiegenheit | `vereinbarung_grenze`, `bericht_2016`

namespace AustrianLawLean.GSG.Dokumentation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GSG.Einrichtung (inkrafttreten)

/-- Mindestdauer in Jahren: dreißig für die Teile der Rückverfolgbarkeit, sonst zehn (§ 5 Abs 4, § 16 Abs 5). -/
def jahre (rueckverfolgbarkeit : Bool) : Nat := if rueckverfolgbarkeit then 30 else 10

/-- § 5 Abs 4 und § 16 Abs 5: Muss die ab `beginn` aufzubewahrende Dokumentation am `stichtag` noch bereitgehalten werden? `none`
für Dokumentationen vor dem 20. März 2008. -/
def aufzubewahren (beginn stichtag : Datum) (rueckverfolgbarkeit : Bool) : Option Bool :=
  if Datum.lt beginn inkrafttreten then none
  else some (Datum.le stichtag (beginn.plusJahre (jahre rueckverfolgbarkeit)))

/-- § 6 Abs 4 (nur Entnahmeeinrichtungen; für Gewebebanken nennt § 11 keine Frist): Muss eine Vereinbarung am `stichtag` noch aufbewahrt werden? `ende` ist das Ende ihrer Wirksamkeit; `none`, solange
sie wirkt, ist die Aufbewahrung Pflicht (`some true`). -/
def vereinbarungAufzubewahren (ende : Option Datum) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag inkrafttreten then none
  else match ende with
    | none => some true
    | some e => if Datum.lt e inkrafttreten then none else some (Datum.le stichtag (e.plusJahre 10))

/-- § 16 Abs 6: Ob der Bericht über das Kalenderjahr `berichtsjahr` bei Abgabe am `abgabe` rechtzeitig ist. Für 2008 bis 2015 der
30. Juni des Folgejahres, ab 2017 der 30. April, für 2016 beide (dazwischen `offen`). `none` vor 2008. Ob die Regeln
über Fristen im Frühjahr 2020 (COVID-19-VwBG) den am 30. April 2020 fälligen Bericht über 2019 erfassen, ist nicht modelliert. -/
def berichtRechtzeitig (berichtsjahr : Nat) (abgabe : Datum) : Option Wertung :=
  if berichtsjahr < 2008 then none
  else
    let april := rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 4, 30⟩ abgabe
    let juni := rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 6, 30⟩ abgabe
    some (if berichtsjahr < 2016 then juni
      else if 2016 < berichtsjahr then april
      else if april == .ja then .ja else if juni == .nein then .nein else .offen)

/-- § 18: ob die Verschwiegenheitspflicht gegenüber der Offenbarung besteht. `meldung` heißt, dass mit der Offenbarung eine
Meldeverpflichtung hinsichtlich übertragbarer Krankheiten eingehalten wird. `none` vor dem 20. März 2008. Annahme: Keine andere Vorschrift verlangt schon Verschwiegenheit (nur dann greift diese Pflicht nach dem Wortlaut); `nein`
heißt nur, dass nach diesem Gesetz keine besteht. -/
def verschwiegen (stichtag : Datum) (inEinrichtung entbunden : Bool) (hoeherwertig : Wertung) (meldung : Bool) : Option Wertung :=
  if Datum.lt stichtag inkrafttreten then none
  else some (if !inEinrichtung || entbunden || meldung then .nein else hoeherwertig.nicht)

/-! ## Sätze -/

/-- 10 und 30 Jahre: am Jahrestag noch Pflicht, am Tag danach nicht. -/
theorem gsg_aufbewahrung_grenze :
    aufzubewahren ⟨2016, 5, 10⟩ ⟨2026, 5, 10⟩ false = some true ∧ aufzubewahren ⟨2016, 5, 10⟩ ⟨2026, 5, 11⟩ false = some false ∧
    aufzubewahren ⟨2016, 5, 10⟩ ⟨2046, 5, 10⟩ true = some true ∧ aufzubewahren ⟨2016, 5, 10⟩ ⟨2046, 5, 11⟩ true = some false ∧
    aufzubewahren ⟨2008, 3, 19⟩ ⟨2010, 1, 1⟩ false = none ∧ aufzubewahren ⟨2008, 3, 20⟩ ⟨2010, 1, 1⟩ false = some true := by
  decide

/-- Die Vereinbarung ist zehn Jahre über ihr Ende hinaus aufzubewahren; solange sie wirkt, ohnehin. -/
theorem vereinbarung_grenze :
    vereinbarungAufzubewahren none ⟨2060, 1, 1⟩ = some true ∧
    vereinbarungAufzubewahren (some ⟨2020, 6, 30⟩) ⟨2030, 6, 30⟩ = some true ∧
    vereinbarungAufzubewahren (some ⟨2020, 6, 30⟩) ⟨2030, 7, 1⟩ = some false := by decide

/-- Der 30. April 2027 ist ein Freitag; der 30. April 2022 ein Samstag, bis zum Montag ist offen. -/
theorem gsg_bericht_grenze :
    berichtRechtzeitig 2026 ⟨2027, 4, 30⟩ = some .ja ∧ berichtRechtzeitig 2026 ⟨2027, 5, 3⟩ = some .nein ∧
    berichtRechtzeitig 2021 ⟨2022, 5, 2⟩ = some .offen ∧ berichtRechtzeitig 2021 ⟨2022, 5, 3⟩ = some .nein ∧
    berichtRechtzeitig 2015 ⟨2016, 6, 30⟩ = some .ja ∧ berichtRechtzeitig 2007 ⟨2008, 6, 30⟩ = none := by decide +kernel

/-- Der Bericht über 2016: bis zum 30. April 2017 rechtzeitig, nach dem 30. Juni 2017 verspätet, dazwischen offen. -/
theorem bericht_2016 :
    berichtRechtzeitig 2016 ⟨2017, 4, 30⟩ = some .ja ∧ berichtRechtzeitig 2016 ⟨2017, 5, 1⟩ = some .offen ∧ berichtRechtzeitig 2016 ⟨2017, 6, 30⟩ = some .offen ∧
    berichtRechtzeitig 2016 ⟨2017, 7, 1⟩ = some .nein ∧ berichtRechtzeitig 2017 ⟨2018, 6, 30⟩ = some .nein := by decide +kernel

/-- Die Meldepflicht hebt die Verschwiegenheit auf, auch wenn die Erforderlichkeit verneint ist. -/
theorem meldung_hebt_auf :
    verschwiegen ⟨2026, 1, 1⟩ true false .nein true = some .nein ∧ verschwiegen ⟨2026, 1, 1⟩ true false .nein false = some .ja ∧
    verschwiegen ⟨2026, 1, 1⟩ true true .nein false = some .nein ∧ verschwiegen ⟨2026, 1, 1⟩ true false .offen false = some .offen ∧
    verschwiegen ⟨2026, 1, 1⟩ false false .nein false = some .nein ∧ verschwiegen ⟨2008, 3, 19⟩ true false .nein false = none := by
  decide

end AustrianLawLean.GSG.Dokumentation
