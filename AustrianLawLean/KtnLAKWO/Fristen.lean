import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KtnLAKWO.Wahlrecht

/-!
# Kärntner Landarbeiterkammerwahlordnung (KtnLAKWO): Fristen nach Stichtag und Ende der Einlauffrist

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000183`, am 2. Jänner 2027 in Geltung; die Rechnung beginnt am 1. September 2025
(`KtnLAKWO.Wahlrecht.fassungAb`, Dateikopf dort). Dokumentnummern: § 3 `LKT40004546`, § 11 `LKT40004554`, § 12 `LKT40009395`
(seit 1. Jänner 2014), § 15 `LKT40004558`, § 17 `LKT40004560`, § 18 `LKT40004563`, § 19 `LKT40004564`, § 28 `LKT40004573`,
§ 31 `LKT40004576`.

Zitate (wörtlich aus dem RIS):
* **§ 3 Abs 1 Satz 2 und 3** (`LKT40004546`): „Die Wahlausschreibung hat den Stichtag sowie das Ende der Frist, innerhalb der die Wahlkuverts für eine gültige Stimmabgabe bei der Wahlbehörde einlangen müssen, festzulegen. Der Stichtag darf nicht vor dem Tag der Wahlausschreibung liegen.“
* **§ 11 Abs 1** (`LKT40004554`): „… spätestens am 31. Tag nach dem Stichtag durch zwei Wochen … zur Einsichtnahme aufzulegen.“
* **§ 12 Abs 2** (`LKT40009395`): „Die Berichtigungsanträge müssen bei der Wahlbehörde noch vor Ablauf der Einsichtsfrist einlangen.“
* **§ 15 Abs 1** (`LKT40004558`): „… spätestens am 38. Tag vor Ablauf der Frist gemäß § 3 Abs. 1 bis 13.00 Uhr der Wahlbehörde schriftlich vorzulegen …“
* **§ 17 Abs 4** (`LKT40004560`): „… ist er spätestens am 30. Tag vor dem Ablauf der Frist gemäß § 3 Abs. 1 von der Wahlbehörde zurückzuweisen.“
* **§ 17 Abs 6 und 7** (`LKT40004560`): „… müssen spätestens am 31. Tag vor dem Ablauf der Frist gemäß § 3 Abs. 1 bis 16.00 Uhr bei der Wahlbehörde einlangen.“
* **§ 18 Abs 1 Satz 1** (`LKT40004563`): „Spätestens am 30. Tag vor dem Ende der Frist gemäß § 3 Abs. 1 hat die Wahlbehörde die Wahlvorschläge abzuschließen.“
* **§ 19 Abs 1 Satz 1** (`LKT40004564`): „Die Versendung hat spätestens zwei Wochen vor Ablauf der Frist gemäß § 3 Abs. 1 zu …“
* **§ 28 Abs 1** (`LKT40004573`): „Die Wahlbehörde hat spätestens am zehnten Tag nach dem Ende der Frist für das Einlangen der Rücksendekuverts …“

## Geltungsbeginn

Die hier gerechneten Regeln gelten in der Fassung, die das RIS seit 2010 bzw. 2014 führt; die Rechnung beginnt am 1. September 2025
(`KtnLAKWO.Wahlrecht.fassungAb`, Dateikopf dort). Davor und für Anker in der Frühjahrshemmung 2020 antworten die Funktionen mit `Option`-Ergebnis mit `none`;
`stichtagNichtVorAusschreibung` und `berichtigungRechtzeitig` vergleichen nur zwei Eingaben.

## Zählweise (Annahmen)

* ‚Spätestens am N. Tag vor dem Ablauf der Frist‘ heißt: Einlangen + N ist nicht nach dem Ende (gleichwertig mit Einlangen ≤ Ende − N).
  Das Ende ist der Tag, den die Wahlausschreibung nennt (§ 3 Abs 1). Die Funktionen rechnen vorwärts, nie mit einem Tag zurück.
* „Innerhalb von zwei Wochen“ und „zehnter Tag nach dem Ende“ zählen den Bezugstag nicht mit: `Ende + 10`.
* Fristen enden nicht auf einen Werktag verschoben (kein Schritt zurück auf einen Werktag): § 31 Abs 1 und 3 sagen, dass Sonntage, Feiertage, Samstage und der Karfreitag den
  Lauf nicht hindern und die Wahlbehörde vorsorgt. Die Funktionen verschieben nie. Der Postlauf zählt mit (§ 31 Abs 4).
* Das Einsichtsende (§ 11 Abs 1: zwei Wochen) ist eine Eingabe. Wie Tages- und Wochenfristen zählen, sagt § 31 Abs 2; das Ende der Einsicht
  rechnet das Modell nicht.
* Am letzten Tag der Einsicht entscheidet die Eingabe `inEinsichtszeit`, ob ein Berichtigungsantrag noch rechtzeitig ist: Aufgelegt wird
  während der Amtsstunden (§ 11 Abs 1), und ob die Frist mit ihnen oder erst mit dem Kalendertag endet, sagt § 12 Abs 2 nicht.

## Was nicht modelliert ist

§ 12 Abs 1, 3 und 4 (Form und Mutwilligkeit), §§ 12a bis 12c (Verständigung, Entscheidung und Beschwerde über Berichtigungsanträge:
andere Fristen, nicht gerechnet), § 13 (Abschluss des Wählerverzeichnisses), § 17 Abs 5 (Entscheidung bei gleichem Namen), § 18 Abs 2
bis 3 (Reihung nach der letzten Wahl), § 19 Abs 2 bis 4 (Wahlkarte), § 23 und § 24 (Öffnung der Kuverts), § 26 Abs 2 (Ablauf der
Wahl), § 27 (außergewöhnliche Ereignisse), § 28 Abs 6 (Anschlag eine Woche), § 32 (Kosten). Die Einlauffrist selbst ist nicht
gerechnet: die Wahlausschreibung legt sie fest, das Modell nimmt das Ende als Eingabe.
Der Frühjahr-2020-Vorbehalt (COVID-19-VwBG, 1. COVID-19-JuBG; `KtnLAKWO.Wahlrecht.rechenbar`) hat keine eigene Wirkung, weil die Rechnung erst ab 1. September 2025 beginnt.

## Rechtsprechung

Im RIS kein Rechtssatz zur Landarbeiterkammerwahlordnung (Titelsuche ohne Treffer, Vwgh, Vfgh, Lvwg). Zur Kärntner
Landwirtschaftskammer-Wahlordnung: LVwG Kärnten 4. Oktober 2016, KLVwG-2091/4/2016 (ECLI:AT:LVWGKA:2016:KLVwG.2091.4.2016): Ein Berichtigungsantrag,
der nach dem Ende der kundgemachten Einsichtszeit einlangt, ist verspätet, auch wenn der Kalendertag noch läuft. Für die
Landarbeiterkammer ist das nur eine **Analogie**; siehe `berichtigungRechtzeitig`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 11, 12, 15, 17, 18, 19, 28 KtnLAKWO (Fristen nach Stichtag und Ende der Einlauffrist) | `ktn_lak_fristen_auflage`, `ktn_lak_fristen_wahlvorschlag`

namespace AustrianLawLean.KtnLAKWO.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnLAKWO.Wahlrecht (geltend)

/-- § 3 Abs 1 Satz 3: der Stichtag liegt nicht vor dem Tag der Wahlausschreibung. Ohne Datumsfassung: vergleicht zwei Eingaben. -/
def stichtagNichtVorAusschreibung (ausschreibung stichtag : Datum) : Bool :=
  Datum.le ausschreibung stichtag

/-- § 11 Abs 1: die Auflage beginnt spätestens am 31. Tag nach dem Stichtag. `none` vor der Fassung oder bei einem Anker in der Frühjahrshemmung. -/
def auflageRechtzeitig (stichtag auflage : Datum) : Option Bool :=
  if !geltend stichtag then none else some (Datum.le auflage (stichtag.plusTage 31))

/-- § 12 Abs 2: Berichtigungsanträge müssen noch vor Ablauf der Einsichtsfrist einlangen (`einsichtsende`, der letzte Tag der Einsicht, ist eine
Eingabe). Am letzten Tag kommt es auf `inEinsichtszeit` an: ob der Antrag noch in der kundgemachten Einsichtszeit eingelangt ist oder diese
nicht zählt (Dateikopf, Rechtsprechung: nur Analogie). Ohne Datumsfassung: vergleicht zwei Eingaben. -/
def berichtigungRechtzeitig (einsichtsende einlangen : Datum) (inEinsichtszeit : Wertung) : Wertung :=
  if Datum.lt einlangen einsichtsende then .ja
  else if einlangen == einsichtsende then inEinsichtszeit else .nein

/-- § 15 Abs 1: der Wahlvorschlag liegt spätestens am 38. Tag vor dem Ende der Frist bis 13:00 Uhr bei der Wahlbehörde.
`vor13Uhr` ist die Eingabe, ob am Einbringungstag bis 13:00 Uhr eingelangt. -/
def wahlvorschlagRechtzeitig (ende einlangen : Datum) (vor13Uhr : Bool) : Option Bool :=
  if !geltend ende then none
  else some (Datum.lt (einlangen.plusTage 38) ende || (einlangen.plusTage 38 == ende && vor13Uhr))

/-- § 17 Abs 4: die Wahlbehörde weist einen mangelhaften Wahlvorschlag spätestens am 30. Tag vor dem Ende der Frist zurück. -/
def zurueckweisungRechtzeitig (ende entscheidung : Datum) : Option Bool :=
  if !geltend ende then none else some (Datum.le (entscheidung.plusTage 30) ende)

/-- § 17 Abs 6 und 7: Ergänzungen und die Zurückziehung müssen spätestens am 31. Tag vor dem Ende der Frist bis 16:00 Uhr einlangen.
`vor16Uhr` ist die Eingabe, ob am Tag bis 16:00 Uhr eingelangt. -/
def ergaenzungOderZurueckziehungRechtzeitig (ende einlangen : Datum) (vor16Uhr : Bool) : Option Bool :=
  if !geltend ende then none
  else some (Datum.lt (einlangen.plusTage 31) ende || (einlangen.plusTage 31 == ende && vor16Uhr))

/-- § 18 Abs 1: die Wahlbehörde schließt die Wahlvorschläge spätestens am 30. Tag vor dem Ende der Frist ab. -/
def abschlussRechtzeitig (ende abschluss : Datum) : Option Bool :=
  if !geltend ende then none else some (Datum.le (abschluss.plusTage 30) ende)

/-- § 19 Abs 1: die Wahlkarten werden spätestens zwei Wochen (14 Tage) vor Ablauf der Frist versendet. -/
def versandRechtzeitig (ende versand : Datum) : Option Bool :=
  if !geltend ende then none else some (Datum.le (versand.plusTage 14) ende)

/-- § 28 Abs 1: die Mandatsverteilung spätestens am zehnten Tag nach dem Ende der Frist für das Einlangen der Rücksendekuverts. -/
def mandatsverteilungRechtzeitig (ende verteilung : Datum) : Option Bool :=
  if !geltend ende then none else some (Datum.le verteilung (ende.plusTage 10))

/-! ## Beispiele und Grenzen

Ende der Frist am 30. April 2027 (Eingabe aus der Wahlausschreibung). -/

-- Stichtag am 1. März 2027: Auflage am 1. April ja; am 2. April nein (31. Tag).
theorem ktn_lak_fristen_auflage : auflageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some true := by decide +kernel
example : auflageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some false := by decide +kernel
-- Anker vor der Fassung (vor 1. September 2025): `none`, nicht `true`.
example : auflageRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 4, 1⟩ = none := by decide +kernel

/-- Berichtigungsantrag, Ende der Einsicht am 15. April 2027: am Tag davor rechtzeitig, am Tag danach verspätet; am letzten Tag entscheidet
die Einsichtszeit. -/
theorem ktn_lak_berichtigung_letzter_tag (w : Wertung) :
    berichtigungRechtzeitig ⟨2027, 4, 15⟩ ⟨2027, 4, 14⟩ w = .ja ∧ berichtigungRechtzeitig ⟨2027, 4, 15⟩ ⟨2027, 4, 15⟩ w = w ∧
      berichtigungRechtzeitig ⟨2027, 4, 15⟩ ⟨2027, 4, 16⟩ w = .nein := by
  cases w <;> decide +kernel

-- Wahlvorschlag: 38. Tag vor dem 30. April 2027 ist der 23. März; 13:00 Uhr ja, 14:00 Uhr nein, der 24. März nein.
theorem ktn_lak_fristen_wahlvorschlag : wahlvorschlagRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 23⟩ true = some true := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 23⟩ false = some false := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 22⟩ false = some true := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 24⟩ true = some false := by decide +kernel

-- Zurückweisung (30. Tag: 31. März) ja, 1. April nein.
example : zurueckweisungRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 31⟩ = some true := by decide +kernel
example : zurueckweisungRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 4, 1⟩ = some false := by decide +kernel

-- Ergänzung und Zurückziehung (31. Tag: 30. März bis 16:00 Uhr): ja; 17:00 Uhr nein; 31. März nein.
example : ergaenzungOderZurueckziehungRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 30⟩ true = some true := by decide +kernel
example : ergaenzungOderZurueckziehungRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 30⟩ false = some false := by decide +kernel
example : ergaenzungOderZurueckziehungRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 31⟩ true = some false := by decide +kernel

-- Abschluss (30. Tag: 31. März) ja, 1. April nein.
example : abschlussRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 3, 31⟩ = some true := by decide +kernel
example : abschlussRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 4, 1⟩ = some false := by decide +kernel

-- Versand (14 Tage vor dem Ende: 16. April) ja, 17. April nein.
example : versandRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 4, 16⟩ = some true := by decide +kernel
example : versandRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 4, 17⟩ = some false := by decide +kernel

-- Mandatsverteilung: zehnter Tag nach dem Ende (10. Mai 2027) ja, 11. Mai nein.
example : mandatsverteilungRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 5, 10⟩ = some true := by decide +kernel
example : mandatsverteilungRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 5, 11⟩ = some false := by decide +kernel

end AustrianLawLean.KtnLAKWO.Fristen
