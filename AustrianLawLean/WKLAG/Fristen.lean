import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wärme- und Kälteleitungsausbaugesetz: Bau- und Umstellungsfristen (§ 8 Abs 2, § 15 Abs 3)

Fassung: RIS, Gesetzesnummer 20005917, geltende Fassung am 30. Dezember 2026. § 8 `NOR40236547` (seit 28. 7. 2021),
§ 15 `NOR40236554` (seit 28. 7. 2021). Die Fassungen davor sind nicht gelesen.

Zitate:
* **§ 8 Abs 2:** „Ein Bauvorhaben ist spätestens 12 Monate nach Förderzusage zu beginnen und spätestens 36 Monate danach
  abzuschließen. Sofern Projekte diese Fristen nicht erfüllen, sind sie von einer Förderung ausgeschlossen ...“
* **§ 15 Abs 3:** „Förderansuchen, für die innerhalb von zwölf Monaten nach Inkrafttreten des Bundesgesetzes BGBl. I Nr. 150/2021
  kein Umstellungsplan gemäß § 4 Abs. 1a vorgelegt wird, gelten als zurückgezogen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassungen von § 8 und § 15 gelten seit 28. 7. 2021 (Fassungsliste des RIS; das Bundesgesetzblatt BGBl. I Nr. 150/2021
ist nicht im Wortlaut gelesen). Die Funktionen antworten für ein Beurteilungsdatum davor mit `none`.

**Hemmung 2020 nicht geprüft:** § 8 Abs 2 ist eine Frist des materiellen Rechts (Beginn und Abschluss des Baus), keine Frist
vor einer Behörde oder einem Gericht; die COVID-19-Hemmungen vom 22. 3. bis 30. 4. 2020 sind deshalb hier nicht angewandt.

## Rechtsprechung

Keine. Suche im RIS nach dem Gesetzestitel, ohne Treffer (siehe `Foerderhoehe.lean`).

## Befunde

* **Die Abschlussfrist hat zwei Lesarten (`abschlussInFrist`).** „spätestens 36 Monate danach“ kann nach der Förderzusage
  zählen (Lesart A: Zusage plus 36 Monate) oder nach dem Ende der Beginnfrist (Lesart B: Zusage plus 48 Monate). Der Wortlaut
  entscheidet es nicht. Zwischen den beiden Enden ist das Ergebnis `offen`; erst nach Lesart B ist es `nein`.
* **Vor Lesart A ist das Ergebnis sicher `ja`.** Wer vor dem früheren Ende fertig ist, ist unter beiden Lesarten rechtzeitig.
* **Die Beginnfrist ist einfach (`beginnRechtzeitig`).** „spätestens 12 Monate nach Förderzusage“: Der Beginn am Fristtag selbst
  zählt noch. Die Klemmregel (31. Jänner plus ein Monat ergibt den letzten Tag des Februars) ist die Zählweise des Moduls.
* **Die Umstellungsfrist gilt nur für ältere Ansuchen (`umstellungsplanRueckzug`).** § 15 Abs 3 nennt keine Ansuchen-Gruppe
  ausdrücklich. Das Modell wendet die Regel nur auf Ansuchen an, die vor dem Inkrafttreten (28. 7. 2021) eingereicht wurden.
  Diese Lesart steht als Annahme; für später eingereichte Ansuchen gilt § 4 Abs 1a unmittelbar (nicht modelliert).
* **Zurückgezogen heißt `ja`, nicht `nein`.** `ja` in `umstellungsplanRueckzug` bedeutet „gilt als zurückgezogen“.

**Annahmen:** (1) Die Zusage ist das Datum des Bescheids oder des Vertrags der Bundesministerin (Eingabe). (2) Das Ende der
Bauarbeiten ist Eingabe. (3) Ein Verschiebungsspielraum in Tagen (etwa bei einem Samstag, Sonntag oder Feiertag als letztem Tag)
ist Eingabe; das Modell kennt keinen Feiertagskalender und wendet § 903 ABGB nicht von selbst an. (4) Zählweise der Monate:
`Datum.plusMonate` mit der Klemmregel.

## Nicht modelliert

* § 8 Abs 1 (Entscheidung der Ministerin unter Bedachtnahme des Beirats, kein Rechtsanspruch): Verfahrensregel ohne Frist.
* § 8 Abs 2 Satz 2 (Mittel fließen den Förderungen des Folgejahres zu): Budgetfolge, keine Rechtsfolge für einen Antragsteller.
* § 4 Abs 1a (Umstellungsplan für Ansuchen nach dem Inkrafttreten): Der Plan ist Bestandteil des Ansuchens, kein Fristtatbestand.
* § 13 Abs 2 (Rückforderung mit Verzinsung über dem Leitzinssatz): Zinssatz ist keine feste Größe im Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 2, 15 Abs 3 Wärme- und Kälteleitungsausbaugesetz | `beginnRechtzeitig`, `abschlussInFrist`, `umstellungsplanRueckzug`

namespace AustrianLawLean.WKLAG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 8 Abs 2 erster Satz: der Beginn ist spätestens zwölf Monate nach der Förderzusage fällig (Klemmregel der Monatsrechnung). -/
def beginnFrist (zusage : Datum) : Datum :=
  Datum.plusMonate zusage 12

/-- § 8 Abs 2 Lesart A: der Abschluss ist spätestens 36 Monate nach der Förderzusage fällig. -/
def abschlussFristA (zusage : Datum) : Datum :=
  Datum.plusMonate zusage 36

/-- § 8 Abs 2 Lesart B: der Abschluss ist spätestens 36 Monate nach dem Ende der Beginnfrist fällig (zusammen 48 Monate). -/
def abschlussFristB (zusage : Datum) : Datum :=
  Datum.plusMonate (beginnFrist zusage) 36

/-- § 8 Abs 2 erster Satz: der Beginn ist rechtzeitig, wenn er nicht nach der Beginnfrist liegt. Fassung seit 28. 7. 2021:
    davor `none`. -/
def beginnRechtzeitig (stichtag zusage beginn : Datum) : Option Bool :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag then some (Datum.le beginn (beginnFrist zusage)) else none

/-- § 8 Abs 2 zweiter Satz: der Abschluss. `ja` bis zur Lesart A, `offen` bis zur Lesart B (mit einem Spielraum in Tagen,
    etwa durch Verschiebung auf einen Werktag, Eingabe), danach `nein`: das Projekt ist ausgeschlossen. Fassung seit
    28. 7. 2021: davor `none`. -/
def abschlussInFrist (stichtag zusage ende : Datum) (spielraumTage : Nat) : Option Wertung :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag then
    if Datum.le ende (abschlussFristA zusage) then some .ja
    else if Datum.le ende (Datum.plusTage (abschlussFristB zusage) spielraumTage) then some .offen
    else some .nein
  else none

/-- Die Umstellungsfrist des § 15 Abs 3: zwölf Monate ab dem Inkrafttreten (28. 7. 2021). -/
def umstellungsplanFrist : Datum :=
  Datum.plusMonate ⟨2021, 7, 28⟩ 12

/-- § 15 Abs 3 (Lesart: nur Ansuchen vor dem 28. 7. 2021). `ja`: gilt als zurückgezogen; `nein`: nicht zurückgezogen;
    `offen`: die Frist läuft noch und es liegt kein Plan vor. `none` für Ansuchen ab dem 28. 7. 2021. -/
def umstellungsplanRueckzug (eingereicht : Datum) (planVorgelegt : Option Datum) (stichtag : Datum) :
    Option Wertung :=
  if Datum.le ⟨2021, 7, 28⟩ eingereicht then none
  else match planVorgelegt with
    | some d => some (if Datum.le d umstellungsplanFrist then .nein else .ja)
    | none => some (if Datum.le stichtag umstellungsplanFrist then .offen else .ja)

/-! ## Beispiele (Fristtage auf beiden Seiten; Klemmregel) -/

-- Zusage 31. 1. 2022: der Beginn ist bis 31. 1. 2023 rechtzeitig, am 1. 2. 2023 nicht mehr.
example : beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 1, 31⟩ = some true := by decide
example : beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 2, 1⟩ = some false := by decide
example : beginnRechtzeitig ⟨2021, 7, 27⟩ ⟨2022, 1, 31⟩ ⟨2023, 2, 1⟩ = none := by decide

-- Klemmregel: zwölf Monate nach dem 29. 2. 2024 sind der 28. 2. 2025.
example : beginnFrist ⟨2024, 2, 29⟩ = ⟨2025, 2, 28⟩ := by decide

-- Abschluss: bis 31. 1. 2025 sicher ja (Lesart A), bis 31. 1. 2026 offen (Lesart B), danach nein.
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2025, 1, 31⟩ 0 = some .ja := by decide
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2025, 2, 1⟩ 0 = some .offen := by decide
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2026, 1, 31⟩ 0 = some .offen := by decide
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2026, 2, 1⟩ 0 = some .nein := by decide
-- Spielraum von drei Tagen (Verschiebung): der 3. 2. 2026 ist noch offen, der 4. 2. 2026 nicht mehr.
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2026, 2, 3⟩ 3 = some .offen := by decide
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2026, 2, 4⟩ 3 = some .nein := by decide

-- Umstellungsplan: Frist 28. 7. 2022. Ein Plan am Fristtag hält das Ansuchen, einer danach nicht.
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ none ⟨2022, 7, 28⟩ = some .offen := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ none ⟨2022, 7, 29⟩ = some .ja := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ (some ⟨2022, 7, 28⟩) ⟨2026, 12, 30⟩ = some .nein := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ (some ⟨2022, 8, 1⟩) ⟨2026, 12, 30⟩ = some .ja := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 28⟩ none ⟨2026, 12, 30⟩ = none := by decide

end AustrianLawLean.WKLAG.Fristen
