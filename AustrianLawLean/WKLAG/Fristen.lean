import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wärme- und Kälteleitungsausbaugesetz: Bau- und Umstellungsfristen (§ 8 Abs 2, § 15 Abs 3)

Fassung: RIS, Gesetzesnummer `20005917`, geltende Fassung am 30. Dezember 2026. § 8 `NOR40236547` (seit 28. 7. 2021),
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
  entscheidet es nicht. Zwischen den beiden Enden ist das Ergebnis `offen`; `nein` erst nach dem Ende der Lesart B.
* **Vor Lesart A ist das Ergebnis sicher `ja`.** Wer bis zum früheren Ende fertig ist, ist unter beiden Lesarten rechtzeitig.
* **Fällt ein Fristende auf einen freien Tag, ist die Verschiebung offen (`wklagEnde`).** § 8 Abs 2 sagt dazu nichts. Zwischen
  dem rechnerischen Tag und dem nach `Grundlagen/Fristende.lean` (Zivilrecht, Art 5 EuFrÜb) verschobenen Tag antwortet das
  Modell `offen`, erst danach `nein`. Die Klemmregel (31. Jänner plus ein Monat ergibt den letzten Tag des Februars) ist die
  Zählweise des Moduls.
* **Lesart C nicht modelliert.** Liest man „36 Monate danach“ als 36 Monate ab dem tatsächlichen Beginn, endet der Abschluss bei
  einem Beginn vor der Zusage früher als hier angegeben. Die Funktionen setzen einen Beginn nach der Zusage voraus (Annahme 5).
* **Die Umstellungsfrist gilt nur für ältere, noch nicht erledigte Ansuchen (`umstellungsplanRueckzug`).** § 15 Abs 3 nennt
  keine Ansuchen-Gruppe ausdrücklich. Das Modell wendet die Regel nur auf Ansuchen an, die vor dem Inkrafttreten (28. 7. 2021)
  eingereicht und noch nicht erledigt sind (Eingabe `erledigt`); für erledigte Ansuchen antwortet es `none`. Beides sind Lesarten.
  Für später eingereichte Ansuchen gilt § 4 Abs 1a unmittelbar (nicht modelliert).
* **Zurückgezogen heißt `ja`, nicht `nein`.** `ja` in `umstellungsplanRueckzug` bedeutet „gilt als zurückgezogen“.

**Annahmen:** (1) Die Zusage ist das Datum des Bescheids oder des Vertrags der Bundesministerin (Eingabe). (2) Das Ende der
Bauarbeiten ist Eingabe. (3) Zählweise der Monate: `Datum.plusMonate` mit der Klemmregel. (4) Lesart B
zählt ab dem spätesten möglichen Ende der Beginnfrist. (5) Der Beginn liegt nach der Zusage (Lesart C oben ist nicht
modelliert).

## Nicht modelliert

* § 8 Abs 1 (Entscheidung der Ministerin unter Bedachtnahme des Beirats, kein Rechtsanspruch): Verfahrensregel ohne Frist.
* § 8 Abs 2 Satz 2 (Mittel fließen den Förderungen des Folgejahres zu): Budgetfolge, keine Rechtsfolge für einen Antragsteller.
* § 4 Abs 1a (Umstellungsplan für Ansuchen nach dem Inkrafttreten): Der Plan ist Bestandteil des Ansuchens, kein Fristtatbestand.
* § 13 Abs 2 Z 2 (Rückzahlung samt Zinsen, wenn das Vorhaben aus Verschulden nicht oder nicht rechtzeitig durchgeführt wird):
  neben dem Ausschluss nach § 8 Abs 2 eine eigene Folge, hier nicht gerechnet; § 12 Abs 3 (Anzeigepflicht) ebenso.

@nicht-modelliert p8/abs1: Entscheidung der Ministerin unter Bedachtnahme auf den Beirat; kein Rechtsanspruch, Verfahren ohne Zahl oder Frist

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 2, 15 Abs 3 Wärme- und Kälteleitungsausbaugesetz | `beginnRechtzeitig`, `abschlussInFrist`, `umstellungsplanRueckzug`

namespace AustrianLawLean.WKLAG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-- § 8 Abs 2 erster Satz: der Beginn ist spätestens zwölf Monate nach der Förderzusage fällig (Klemmregel der Monatsrechnung). -/
def beginnFrist (zusage : Datum) : Datum :=
  Datum.plusMonate zusage 12

/-- § 8 Abs 2 Lesart A: der Abschluss ist spätestens 36 Monate nach der Förderzusage fällig. -/
def abschlussFristA (zusage : Datum) : Datum :=
  Datum.plusMonate zusage 36

/-- § 8 Abs 2 Lesart B: der Abschluss ist spätestens 36 Monate nach dem Ende der Beginnfrist fällig (zusammen 48 Monate). -/
def abschlussFristB (zusage : Datum) : Datum :=
  Datum.plusMonate (beginnFrist zusage) 36

/-- Das Ende einer Frist des § 8 Abs 2 am rechnerischen Tag `d`: Ob ein freier Tag es verschiebt, sagt der Text nicht (Lesart);
    offen zwischen dem rechnerischen und dem nach dem Zivilrecht verschobenen Tag. -/
def wklagEnde (d : Datum) : Ende :=
  Ende.aus d.toTag (Regel.zivilrecht.ende (argKalender .offen) d.toTag).spaet

/-- § 8 Abs 2 erster Satz: der Beginn ist rechtzeitig (`ja`) bis zur Beginnfrist, `offen` bis zum verschobenen Tag, danach `nein`.
    Fassung seit 28. 7. 2021: davor `none`. Zusagen vor dem Jahr 2000 rechnet das Modell nicht (`none`).
    @key p8/abs2/satz1 -/
def beginnRechtzeitig (stichtag zusage beginn : Datum) : Option Wertung :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag ∧ 2000 ≤ zusage.jahr ∧ 2000 ≤ beginn.jahr then some ((wklagEnde (beginnFrist zusage)).rechtzeitig beginn.toTag)
  else none

/-- § 8 Abs 2 zweiter Satz: der Abschluss. `ja` bis zur Lesart A, `offen` bis zum (gegebenenfalls verschobenen) Ende der
    Lesart B, danach `nein`: das Projekt ist ausgeschlossen. Fassung seit 28. 7. 2021: davor `none`.
    @key p8/abs2/satz1 -/
def abschlussInFrist (stichtag zusage ende : Datum) : Option Wertung :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag ∧ 2000 ≤ zusage.jahr ∧ 2000 ≤ ende.jahr then
    if Datum.le ende (abschlussFristA zusage) then some .ja
    else
      let spaetesterBeginn := Datum.ofTag (wklagEnde (beginnFrist zusage)).spaet
      if (wklagEnde (Datum.plusMonate spaetesterBeginn 36)).rechtzeitig ende.toTag = .nein then some .nein
      else some .offen
  else none

/-- § 8 Abs 2: Beide Fristen zusammen. „Sofern Projekte diese Fristen nicht erfüllen, sind sie von einer Förderung ausgeschlossen“:
    `nein`, sobald Beginn oder Abschluss zu spät sind; `ja` nur, wenn beide sicher rechtzeitig sind.
    @key p8/abs2/satz2 -/
def fristenEingehalten (stichtag zusage beginn ende : Datum) : Option Wertung :=
  (beginnRechtzeitig stichtag zusage beginn).bind fun a =>
    (abschlussInFrist stichtag zusage ende).map fun b => Wertung.und a b

/-- Ein Beginn nach mehr als zwölf Monaten schließt aus, auch wenn der Bau rechtzeitig fertig ist (Zusage 31. 1. 2022). -/
theorem wklag_spaeter_beginn_schliesst_aus :
    fristenEingehalten ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 3, 1⟩ ⟨2024, 12, 1⟩ = some .nein ∧
    abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2024, 12, 1⟩ = some .ja ∧
    fristenEingehalten ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 1, 31⟩ ⟨2024, 12, 1⟩ = some .ja ∧
    fristenEingehalten ⟨2020, 1, 1⟩ ⟨2022, 1, 31⟩ ⟨2023, 1, 31⟩ ⟨2024, 12, 1⟩ = none := by decide

/-- Ein rechtzeitiger Beginn hilft nicht, wenn der Abschluss sicher zu spät ist. -/
example : fristenEingehalten ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2022, 3, 1⟩ ⟨2028, 1, 1⟩ = some .nein := by decide

/-- Ein Beginn bis zum rechnerischen Fristtag ist immer rechtzeitig, ob ein freier Tag verschiebt oder nicht. -/
theorem wklag_beginn_bis_fristtag (stichtag zusage beginn : Datum) (hf : Datum.le ⟨2021, 7, 28⟩ stichtag = true)
    (hz : 2000 ≤ zusage.jahr) (hb : 2000 ≤ beginn.jahr)
    (h : beginn.toTag ≤ (beginnFrist zusage).toTag) : beginnRechtzeitig stichtag zusage beginn = some .ja := by
  unfold beginnRechtzeitig wklagEnde Ende.aus
  simp only [hf, hz, hb, and_self, ite_true]
  split <;> simp [Ende.rechtzeitig, Wertung.ofBool, h]

/-- Die Umstellungsfrist des § 15 Abs 3: zwölf Monate ab dem Inkrafttreten (28. 7. 2021). -/
def umstellungsplanFrist : Datum :=
  Datum.plusMonate ⟨2021, 7, 28⟩ 12

/-- § 15 Abs 3 (Lesarten: nur Ansuchen vor dem 28. 7. 2021, nur nicht erledigte). `ja`: gilt als zurückgezogen; `nein`:
    nicht zurückgezogen; `offen`: die Frist läuft noch und es liegt kein Plan vor. `none` vor dem 28. 7. 2021, für Ansuchen
    ab dem 28. 7. 2021 und für erledigte Ansuchen.
    @key p15/abs3 -/
def umstellungsplanRueckzug (eingereicht : Datum) (erledigt : Bool) (planVorgelegt : Option Datum) (stichtag : Datum) :
    Option Wertung :=
  if !Datum.le ⟨2021, 7, 28⟩ stichtag then none
  else if Datum.le ⟨2021, 7, 28⟩ eingereicht || erledigt then none
  else match planVorgelegt with
    | some d => some (if Datum.le d umstellungsplanFrist then .nein else .ja)
    | none => some (if Datum.le stichtag umstellungsplanFrist then .offen else .ja)

/-! ## Beispiele (Fristtage auf beiden Seiten; Klemmregel) -/

-- Zusage 31. 1. 2022: Beginnfrist am Dienstag, 31. 1. 2023; der 1. 2. 2023 ist zu spät.
example : beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 1, 31⟩ = some .ja := by decide
example : beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2023, 2, 1⟩ = some .nein := by decide
example : beginnRechtzeitig ⟨2021, 7, 27⟩ ⟨2022, 1, 31⟩ ⟨2023, 2, 1⟩ = none := by decide

-- Klemmregel: zwölf Monate nach dem 29. 2. 2024 sind der 28. 2. 2025.
example : beginnFrist ⟨2024, 2, 29⟩ = ⟨2025, 2, 28⟩ := by decide

-- Freier Tag: die Frist zur Zusage vom 30. 4. 2022 endet rechnerisch am Sonntag, 30. 4. 2023, verschoben (nach dem 1. Mai) am
-- Dienstag, 2. 5. 2023: dazwischen offen.
example : beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 4, 30⟩ ⟨2023, 4, 30⟩ = some .ja := by decide
example : beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 4, 30⟩ ⟨2023, 5, 2⟩ = some .offen := by decide
example : beginnRechtzeitig ⟨2026, 12, 30⟩ ⟨2022, 4, 30⟩ ⟨2023, 5, 3⟩ = some .nein := by decide

-- Abschluss: bis 31. 1. 2025 sicher ja (Lesart A), danach offen. Lesart B endet rechnerisch am Samstag, 31. 1. 2026,
-- verschoben am Montag, 2. 2. 2026; erst der 3. 2. 2026 ist sicher zu spät.
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2025, 1, 31⟩ = some .ja := by decide
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2025, 2, 1⟩ = some .offen := by decide
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2026, 2, 2⟩ = some .offen := by decide
example : abschlussInFrist ⟨2026, 12, 30⟩ ⟨2022, 1, 31⟩ ⟨2026, 2, 3⟩ = some .nein := by decide

-- Umstellungsplan: Frist 28. 7. 2022. Ein Plan am Fristtag hält das Ansuchen, einer danach nicht.
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ false none ⟨2022, 7, 28⟩ = some .offen := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ false none ⟨2022, 7, 29⟩ = some .ja := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ false (some ⟨2022, 7, 28⟩) ⟨2026, 12, 30⟩ = some .nein := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ false (some ⟨2022, 8, 1⟩) ⟨2026, 12, 30⟩ = some .ja := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ true none ⟨2026, 12, 30⟩ = none := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 28⟩ false none ⟨2026, 12, 30⟩ = none := by decide
example : umstellungsplanRueckzug ⟨2021, 7, 1⟩ false none ⟨2020, 1, 1⟩ = none := by decide

end AustrianLawLean.WKLAG.Fristen
