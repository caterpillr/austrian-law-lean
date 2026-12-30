import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wertansätze von Passivposten (§ 211 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 211 (`NOR40214163`), § 908 Abs 11 (`NOR40275592`).

Künftige Fassung (Geschäftsjahre nach dem 31. Dezember 2026): § 211 `NOR40275558`, BGBl. I Nr. 6/2026.

Zitate:
* **§ 211 UGB:**
  * § 211 Abs 1 Satz 1: „Verbindlichkeiten sind zu ihrem Erfüllungsbetrag, Rentenverpflichtungen zum Barwert der zukünftigen Auszahlungen anzusetzen.“
  * § 211 Abs 1 Satz 2: „Rückstellungen sind mit dem Erfüllungsbetrag anzusetzen, der bestmöglich zu schätzen ist.“
  * § 211 Abs 1 Satz 3: „Rückstellungen für Pensionen oder vergleichbare langfristig fällige Verpflichtungen sind mit dem sich nach versicherungsmathematischen Grundsätzen ergebenden Betrag anzusetzen.“
  * § 211 Abs 1 Satz 4: „Für Rückstellungen für Abfertigungsverpflichtungen, Jubiläumsgeldzusagen oder vergleichbare langfristig fällige Verpflichtungen kann der Betrag auch durch eine finanzmathematische Berechnung ermittelt werden, sofern dagegen im Einzelfall keine erheblichen Bedenken bestehen.“
  * § 211 Abs 2 Satz 1: „Rückstellungen mit einer Restlaufzeit von mehr als einem Jahr sind mit einem marktüblichen Zinssatz abzuzinsen.“
  * § 211 Abs 2 Satz 2: „Bei Rückstellungen für Abfertigungsverpflichtungen, Pensionen, Jubiläumsgeldzusagen oder vergleichbare langfristig fällige Verpflichtungen kann ein durchschnittlicher Marktzinssatz angewendet werden, der sich bei einer angenommenen Restlaufzeit von 15 Jahren ergibt, sofern dagegen im Einzelfall keine erheblichen Bedenken bestehen.“

* **§ 211 Abs 1 Satz 2 in der Fassung `NOR40275558`** (die folgenden Sätze rücken um eins):
  „Wesentliche Aufwendungen, die in unmittelbarem funktionalem Zusammenhang mit der Fremdkapitalaufnahme stehen, wie insbesondere ein Unterschiedsbetrag zwischen dem Rückzahlungsbetrag und dem Ausgabebetrag, sind bei der Ermittlung des Erfüllungsbetrags auf systematische Weise über die erwartete Laufzeit zu berücksichtigen.“
* **§ 908 Abs 11 Satz 2:** „§ 211 Abs. 1 zweiter Satz in der Fassung des Nachhaltigkeitsberichtsgesetzes tritt am 1. Jänner 2027 in Kraft und ist erstmals auf Jahresabschlüsse für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2026 beginnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 211 (0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm ist im RIS (Justiz) nichts verzeichnet;
**keine Rechtsprechung gefunden** (nicht: es gibt keine).

## Spannungen

* **Wortlautfrage zu § 211 Abs 2 Satz 1 („mehr als einem Jahr“):** Die Restlaufzeit ist länger als ein Jahr, wenn die Fälligkeit nach dem entsprechenden Tag des Folgejahres liegt (am 29. 2. beginnend: nach dem 28. 2. des Folgejahres, wie § 902 Abs 2 ABGB für Jahresfristen). Eine Rückrechnung ist das nicht.
* **Wortlautfrage zu § 211 Abs 1 Satz 3 und 4:** Abfertigungs- und Jubiläumsgeldverpflichtungen sind „vergleichbare langfristig fällige Verpflichtungen“ im Sinn des Satzes 3, Satz 4 lässt für sie (zusätzlich) die finanzmathematische Berechnung zu; das Modell wählt zwischen beiden nach dem Wahlrecht.
* **Wortlautfrage zu § 211 Abs 2 Satz 1:** Von der Abzinsung der Verbindlichkeiten steht nichts im Text; sie ist nicht geregelt (`none`), nicht verboten.
* **Wortlautfrage zu § 211 Abs 2 Satz 1:** Der „marktübliche Zinssatz“ und seine Ermittlung sind nicht bestimmt; das Modell erhält ihn als Eingabe (je Tausend).

## Befunde

* **Ansatz je Art (`ansatz_je_art`):** Abs 1: Verbindlichkeiten zum Erfüllungsbetrag, Renten zum Barwert, Rückstellungen zum bestmöglich geschätzten Betrag, Pensionen versicherungsmathematisch, Abfertigungen auch finanzmathematisch.
* **Abzinsung (`abzinsung_grenze`, `barwert_beispiel`):** Abs 2 Satz 1: bei einer Restlaufzeit von mehr als einem Jahr, an der Grenze beidseitig.
* **Kann-Regeln (`kann_regeln`):** Abs 1 Satz 4 und Abs 2 Satz 2.
* **Finanzierungsaufwand (`aufwand_ueber_laufzeit_2027`):** Für Geschäftsjahre nach dem 31. Dezember 2026 gehört ein wesentlicher Aufwand im unmittelbaren Zusammenhang mit der Fremdkapitalaufnahme, etwa ein Disagio, über die erwartete Laufzeit in den Erfüllungsbetrag.

**Annahmen:** Beträge in ganzen Cent; der Zinssatz in Tausendsteln. Der Barwert rechnet mit ganzen Jahren und Ganzzahldivision (nach unten); der Text nennt keine Rundung.

## Nicht modelliert

* Die systematische Verteilung über die Laufzeit (der Text nennt kein Verfahren) und die Fortführung alter Verbindlichkeiten nach § 908 Abs 11 Satz 3 (`UebergangNachhaltigkeitsbericht.fortfuehrungErlaubt`).
* Die versicherungsmathematischen Verfahren und die Ermittlung des marktüblichen Zinssatzes; der Durchschnittszins bei 15 Jahren Restlaufzeit rechnet der Aufrufer.

## Mutationstest

Alle Mutanten wurden getötet; `beispielBetraege` ist ein Beispielwert und nicht mutiert.

Keine Rechtsauskunft. Siehe README.

`tools/mutiere.py` (30. Dezember 2026, nur `aufwandUeberLaufzeit`): 11 Mutanten, 9 gültig, 8 getötet, 1 überlebt (vertauschte Argumente von `Wertung.und`, gleichwertig), 2 ungültig.
-/

-- Modultabelle: § 211 UGB (Wertansätze von Passivposten, Abzinsung) | `ansatz_je_art`, `abzinsung_grenze`, `barwert_beispiel`, `kann_regeln`, `aufwand_ueber_laufzeit_2027`

namespace AustrianLawLean.UGB.PassivpostenWertansaetze

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 211 Abs 1: Ansatz -/

/-- Die Art des Passivpostens. -/
inductive Art where
  | verbindlichkeit
  | rentenverpflichtung
  | rueckstellung
  /-- Pension oder vergleichbare langfristig fällige Verpflichtung. -/
  | pension
  /-- Abfertigung, Jubiläumsgeld oder vergleichbare langfristig fällige Verpflichtung (Satz 4). -/
  | abfertigung
  deriving DecidableEq, Repr

/-- Die möglichen Beträge einer Verpflichtung. -/
structure Betraege where
  erfuellungsbetrag : Nat
  barwertAuszahlungen : Nat
  bestmoeglichGeschaetzt : Nat
  versicherungsmathematisch : Nat
  finanzmathematisch : Nat
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1 bis 4: Der Ansatz je Art; bei Abfertigung und Verwandtem nach dem Wahlrecht des Satzes 4 finanzmathematisch, sonst versicherungsmathematisch.
    @key 10001702/p211/abs1/satz1, 10001702/p211/abs1/satz2, 10001702/p211/abs1/satz3, 10001702/p211/abs1/satz4 -/
def ansatz (art : Art) (b : Betraege) (finanzmathematischGewaehlt : Bool) : Nat :=
  match art with
  | .verbindlichkeit => b.erfuellungsbetrag
  | .rentenverpflichtung => b.barwertAuszahlungen
  | .rueckstellung => b.bestmoeglichGeschaetzt
  | .pension => b.versicherungsmathematisch
  | .abfertigung => if finanzmathematischGewaehlt then b.finanzmathematisch else b.versicherungsmathematisch

/-- Abs 1 Satz 4: Ob die finanzmathematische Berechnung gewählt werden kann (`ja`): nur für Abfertigungen, Jubiläumsgeld und Verwandtes, und wenn keine erheblichen Bedenken bestehen (Wertung).
    @key 10001702/p211/abs1/satz4 -/
def finanzmathematischMoeglich (art : Art) (erheblicheBedenken : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (art == .abfertigung)) (Wertung.nicht erheblicheBedenken)

/-- Abs 1 Satz 2 in der Fassung ab 2027: Ist ein Aufwand bei der Ermittlung des Erfüllungsbetrags über die erwartete Laufzeit zu
    berücksichtigen? Er muss wesentlich sein und in unmittelbarem funktionalem Zusammenhang mit der Fremdkapitalaufnahme stehen.
    `gjBeginn`: Beginn des Geschäftsjahres; bis 31. Dezember 2026 gibt es den Satz nicht (`none`, § 908 Abs 11 Satz 2). -/
def aufwandUeberLaufzeit (gjBeginn : Datum) (wesentlich unmittelbarerZusammenhang : Wertung) : Option Wertung :=
  if Datum.lt ⟨2026, 12, 31⟩ gjBeginn then
    some (Wertung.und wesentlich unmittelbarerZusammenhang)
  else none

/-! ## § 211 Abs 2: Abzinsung -/

/-- Abs 2 Satz 1: Ob eine Rückstellung (auch für Pensionen, Abfertigungen und Verwandtes, Abs 1 Satz 3 und 4) abzuzinsen ist: Restlaufzeit von mehr als einem Jahr (die Fälligkeit liegt nach dem entsprechenden Tag des Folgejahres). Für andere Arten sagt der Text nichts (`none`).
    @key 10001702/p211/abs2/satz1 -/
def abzinsungErforderlich (art : Art) (stichtag faellig : Datum) : Option Bool :=
  match art with
  | .rueckstellung => some (decide ((stichtag.plusMonate 12).toTag < faellig.toTag))
  | .pension => some (decide ((stichtag.plusMonate 12).toTag < faellig.toTag))
  | .abfertigung => some (decide ((stichtag.plusMonate 12).toTag < faellig.toTag))
  | .verbindlichkeit => none
  | .rentenverpflichtung => none

/-- Der Barwert eines Betrags nach `jahre` ganzen Jahren bei einem Zinssatz von `promille` Tausendsteln, mit Ganzzahldivision (nach unten). -/
def barwert (betrag promille jahre : Nat) : Nat := betrag * 1000 ^ jahre / (1000 + promille) ^ jahre

/-- Abs 2 Satz 2: Ob der durchschnittliche Marktzinssatz bei 15 Jahren Restlaufzeit angewendet werden kann (`ja`): für Abfertigungen, Pensionen, Jubiläumsgeld und Verwandtes, wenn keine erheblichen Bedenken bestehen.
    @key 10001702/p211/abs2/satz2 -/
def durchschnittszinsMoeglich (art : Art) (erheblicheBedenken : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (art == .abfertigung || art == .pension)) (Wertung.nicht erheblicheBedenken)

/-! ## Sätze -/

/-- Beträge für die Beispiele; jede Art hat einen eigenen Betrag. -/
def beispielBetraege : Betraege := ⟨100, 200, 300, 400, 500⟩

/-- Abs 1: Jede Art liefert ihren Betrag; bei Abfertigung entscheidet die Wahl. -/
theorem ansatz_je_art :
    ansatz .verbindlichkeit beispielBetraege false = 100 ∧ ansatz .rentenverpflichtung beispielBetraege false = 200 ∧
    ansatz .rueckstellung beispielBetraege false = 300 ∧ ansatz .pension beispielBetraege false = 400 ∧
    ansatz .abfertigung beispielBetraege false = 400 ∧ ansatz .abfertigung beispielBetraege true = 500 ∧
    ansatz .pension beispielBetraege true = 400 := by decide

/-- Abs 2 Satz 1: Stichtag 31. 12. 2026: Fälligkeit 31. 12. 2027 genau ein Jahr, nicht mehr; 1. 1. 2028 mehr. Stichtag 29. 2. 2028: 28. 2. 2029 ein Jahr, 1. 3. 2029 mehr. Verbindlichkeiten: nicht geregelt. -/
theorem abzinsung_grenze :
    abzinsungErforderlich .rueckstellung ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ = some false ∧
    abzinsungErforderlich .rueckstellung ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ = some true ∧
    abzinsungErforderlich .rueckstellung ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = some false ∧
    abzinsungErforderlich .rueckstellung ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = some true ∧
    abzinsungErforderlich .pension ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ = some true ∧ abzinsungErforderlich .pension ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ = some false ∧
    abzinsungErforderlich .abfertigung ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ = some true ∧ abzinsungErforderlich .abfertigung ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ = some false ∧
    abzinsungErforderlich .verbindlichkeit ⟨2026, 12, 31⟩ ⟨2040, 1, 1⟩ = none ∧ abzinsungErforderlich .rentenverpflichtung ⟨2026, 12, 31⟩ ⟨2040, 1, 1⟩ = none := by decide +kernel

/-- Der Barwert: 1000 in zwei Jahren bei 10 Prozent (100 Tausendstel) sind 826 (1000 * 1000000 / 1210000, nach unten); ohne Zins oder Laufzeit unverändert. -/
theorem barwert_beispiel :
    barwert 1000 100 2 = 826 ∧ barwert 1000 0 5 = 1000 ∧ barwert 1000 100 0 = 1000 := by decide

/-- Abs 1 Satz 4 und Abs 2 Satz 2: Die Kann-Regeln, nur für die genannten Arten und ohne erhebliche Bedenken. -/
theorem kann_regeln :
    finanzmathematischMoeglich .abfertigung .nein = .ja ∧ finanzmathematischMoeglich .abfertigung .ja = .nein ∧ finanzmathematischMoeglich .abfertigung .offen = .offen ∧
    finanzmathematischMoeglich .rueckstellung .nein = .nein ∧ finanzmathematischMoeglich .pension .nein = .nein ∧
    durchschnittszinsMoeglich .pension .nein = .ja ∧ durchschnittszinsMoeglich .abfertigung .nein = .ja ∧ durchschnittszinsMoeglich .rueckstellung .nein = .nein ∧
    durchschnittszinsMoeglich .pension .ja = .nein ∧ durchschnittszinsMoeglich .pension .offen = .offen := by decide

/-- Abs 1 Satz 2 neu: erst für Geschäftsjahre nach dem 31. Dezember 2026, und nur für wesentlichen Aufwand mit unmittelbarem
    Zusammenhang. -/
theorem aufwand_ueber_laufzeit_2027 :
    aufwandUeberLaufzeit ⟨2027, 1, 1⟩ .ja .ja = some .ja ∧ aufwandUeberLaufzeit ⟨2027, 1, 1⟩ .nein .ja = some .nein ∧
    aufwandUeberLaufzeit ⟨2027, 1, 1⟩ .ja .nein = some .nein ∧ aufwandUeberLaufzeit ⟨2027, 1, 1⟩ .offen .ja = some .offen ∧
    aufwandUeberLaufzeit ⟨2026, 12, 31⟩ .ja .ja = none := by decide

end AustrianLawLean.UGB.PassivpostenWertansaetze
