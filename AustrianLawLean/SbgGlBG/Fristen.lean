import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Gleichbehandlungsgesetz: Fristen für Ansprüche (§ 20), Antrag an die Gleichbehandlungskommission (§ 36), COVID-19-Sonderregel (§ 55)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20000441). Quellen (RIS, Landesnormen, CC BY 4.0): § 20 (LSB40020441, seit
1. 2. 2018; davor die Fassungen von 2009 und 2006), § 36 (LSB40028257, seit 1. 9. 2024; davor die Fassung von 2018), § 55
(LSB40023798, in Kraft seit 4. 4. 2020). Die Fristen der §§ 12 und 16 (neun Monate) gelten in dieser Fassung.

## Geltungsbeginn

Die Fristen des § 20 gelten seit 1. 2. 2018 (`fassungAb20`); die Rechnungen hier prüfen die Fassung nicht, und für einen Vorgang
davor sind sie nicht zu verwenden. Die Fassung des § 36 seit 1. 9. 2024 gilt für Anträge ab diesem Tag; ältere Fassungen sind nicht modelliert.
Die COVID-19-Sonderregel des § 55 Abs 1 betrifft Ereignisse vom 16. 3. 2020 bis zum 30. 4. 2020 und gilt nach dem Wortlaut für
alle Fristen des § 20 Abs 1 bis 3 sowie des § 36 Abs 4, 7 und 8; gerechnet ist hier nur § 20 (die Fristen der Kommission sind ohne die Sonderregel
gerechnet, siehe Nicht modelliert); das Gesetz ist erst am 4. 4. 2020 in Kraft getreten, die Regel gilt also nach ihrem Text auch
für frühere Ereignisse dieses Zeitraums (Lesart: die Rückwirkung folgt aus dem Wortlaut des § 55 Abs 1).

## Lesarten und Annahmen

* **Zählweise.** Monate und Jahre werden vom Tag der Kenntnis (oder des Zugangs) an gezählt, die Frist endet am Tag mit derselben
  Zahl im Zielmonat (`Datum.plusMonate`, Klemmregel am Monatsende); Tage werden in `Datum.plusTage` gezählt. Das ist die Annahme für
  ‚ab Ablauf des Tages‘ (§ 20 Abs 1 Z 1, 2, 3 und 4).
* **Unterlassen (§ 20 Abs 1 Z 1 Satz 2).** Die neunmonatige Frist beginnt nach sechs Monaten ab Einbringung. Ob die sechs Monate
  mitzuzählen sind, ist im Modell als Verschiebung des Beginns gerechnet (`neunMonateNachUnterlassen`).
* **Verschiebung an freien Tagen.** Für die gerichtlichen Fristen ist offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt
  (`rechtzeitigAvgOderArt5` aus `Grundlagen.Fristende`); die Gleichbehandlungskommission setzt die Höchstfristen ohne
  Verschiebungsregel.
* **Hemmung nach § 20 Abs 4.** Die Einbringung eines Antrags auf Prüfung bei der Gleichbehandlungskommission hemmt die Fristen des
  Abs 1 bis 3. Der Text nennt kein Ende der Hemmung: Ist die Hemmung eingetreten, ist eine Handlung nach dem rechnerischen Ende
  `offen` (`rechtzeitigMitHemmung`), nicht `nein`.

* **Unterlassen und COVID-19 (Lesart).** Bei einem Unterlassen beginnt die Frist erst sechs Monate nach der Einbringung. Das Modell
  behandelt diesen Beginn als das fristauslösende Ereignis des § 55 Abs 1 (`endeUnterlassenCovid`), nicht den Tag der Einbringung.
* **Freie Tage und § 55.** Die Sonderregel wird auf das rechnerische Ende angewandt. Eine Frist, die am Sonntag, dem 15. 3. 2020,
  geendet und nach § 33 Abs 2 AVG bis 16. 3. gereicht hätte, behandelt das Modell nicht als gehemmt.

## Befunde

* **Die COVID-19-Sonderregel setzt den Lauf einer Frist neu an, wenn sie am 16. 3. 2020 noch lief.** Ein Ereignis vom 16. 3. bis
  30. 4. 2020 wird so behandelt, als wäre es am 30. 4. 2020 eingetreten (§ 55 Abs 1 Z 1); eine Frist, die am 16. 3. 2020 noch lief,
  verlängert sich um die 46 Tage bis zum 30. 4. 2020 (Z 2, `hemmungstage`). Ein Ereignis am 30. 4. 2020 und eines am 1. 5. 2020
  führen so zu verschiedenen Enden (`fristEndeCovid`, Grenzbeispiel).
* **Die Klage der Beamtin oder des Beamten gegen die Belästigerin oder den Belästiger hat eine dreijährige Frist, der Antrag an die
  Dienstbehörde gegen die Dienstgeberin oder den Dienstgeber bei § 16 neun Monate** (§ 20 Abs 2). Die beiden Fristen unterscheiden
  sich nach der Art des Anspruchs.
* **Die Frist für die Ersteinschätzung ist kürzer als die für das Gutachten.** Drei Wochen (§ 36 Abs 4 Z 2) gegenüber sechs Monaten
  (Z 1 lit a). Der Antrag auf Ersteinschätzung ist nur zulässig, solange die Bestellungs- oder Anstellungsentscheidung noch nicht
  getroffen ist (§ 36 Abs 4 Schlusssatz).

## Rechtsprechung

Abgefragt am 31. 12. 2026 im RIS: Justiz und Landesverwaltungsgerichte mit dem Titel des Gesetzes als Wortfolge, keine Treffer. Andere Schreibweisen und Abkürzungen,
Verwaltungsgerichtshof und Verfassungsgerichtshof sind nicht abgefragt. Zu den Lesarten dieses Moduls steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Der Antrag der provisorischen Beamtin oder des provisorischen Beamten nach § 20 Abs 3 (14 Tage, neun Monate für den
  Ersatz) ist nicht eigens gerechnet. Der Beginn mit Ablauf des Tages der Kenntnis (Satz 3) gilt nach der hier gewählten Lesart für beide.
* Die Fristen des § 36 Abs 4, 7 und 8 (Kommission) mit der Sonderregel des § 55 Abs 1: ohne die Sonderregel gerechnet (`gutachtenAntragFrist`,
  `gutachtenFrist`), ein Ereignis zwischen 16. 3. und 30. 4. 2020 ist hier nicht verschoben.
* Die Verordnungsermächtigung der Landesregierung in § 55 Abs 2 (abweichende Regelung je nach Ausbreitung): ihr Inhalt ist nicht im Modell.
* Die Pflicht der Dienststellenleitung zur Berichterstattung nach § 36 Abs 8 (zwei Monate, je Gutachten): nicht in diesem Modul.
* Die Hemmung durch die Frist für das Gutachten selbst und ihr Ende: der Text nennt keines.
-/

-- Modultabelle: § 20 Abs 1 bis 4, § 36 Abs 4 und 7, § 55 Abs 1 Salzburger Gleichbehandlungsgesetz | `fristEndeCovid`, `rechtzeitigMitHemmung`, `gutachtenFrist`, `ersteinschaetzungAntragFrist`

namespace AustrianLawLean.SbgGlBG.Fristen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassung des § 20 (LSB40020441, 1. 2. 2018). -/
def fassungAb20 : Datum := ⟨2018, 2, 1⟩

/-- Neun Monate ab dem Tag der Kenntnis der Ablehnung (§ 20 Abs 1 Z 1 Satz 1; Abs 2 und 3 für Beamte). -/
def neunMonate (kenntnis : Datum) : Datum := kenntnis.plusMonate 9

/-- Neun Monate nach dem Unterlassen: der Lauf beginnt nach sechs Monaten ab Einbringung (§ 20 Abs 1 Z 1 Satz 2). Lesart. -/
def neunMonateNachUnterlassen (einbringung : Datum) : Datum := (einbringung.plusMonate 6).plusMonate 9

/-- Vierzehn Tage ab Zugang der Kündigung (§ 20 Abs 1 Z 2: Anfechtung). Die Feststellungsklage (Z 3) läuft vierzehn Tage ab dem Ende des
Dienstverhältnisses; für sie ist die Eingabe das Ende, dieselbe Rechnung. Der Antrag des provisorischen Beamten nach Abs 3 Satz 1 läuft
ebenso lang, ab Ablauf des Tages der Kenntnis (Lesart: Satz 3 gilt auch für Satz 1). -/
def vierzehnTage (zugang : Datum) : Datum := zugang.plusTage 14

/-- Drei Jahre (§ 20 Abs 1 Z 5 mit § 1486 ABGB; § 20 Abs 2 für Belästigung). -/
def dreiJahre (ereignis : Datum) : Datum := ereignis.plusJahre 3

/-- Beginn des COVID-19-Zeitraums nach § 55 Abs 1 (16. 3. 2020). -/
def covidBeginn : Datum := ⟨2020, 3, 16⟩

/-- Ende des COVID-19-Zeitraums nach § 55 Abs 1 (30. 4. 2020). -/
def covidEnde : Datum := ⟨2020, 4, 30⟩

/-- Die Tage vom 16. 3. bis zum 30. 4. 2020, beide eingeschlossen (46). -/
def hemmungstage : Nat := 46

/-- Das Ende einer Frist mit der COVID-19-Sonderregel des § 55 Abs 1. `ende d` ist das rechnerische Ende ab dem Tag `d`
(ohne die Sonderregel). Ereignis im Zeitraum: die Frist läuft ab 1. 5. 2020, also wie ab dem 30. 4. 2020 (Z 1). Frist, die am 16. 3. 2020
noch lief: Verlängerung um die Hemmungstage (Z 2). Sonst das rechnerische Ende. -/
def fristEndeCovid (ereignis : Datum) (ende : Datum → Datum) : Datum :=
  if Datum.le covidBeginn ereignis && Datum.le ereignis covidEnde then ende covidEnde
  else if Datum.lt ereignis covidBeginn && Datum.le covidBeginn (ende ereignis) then (ende ereignis).plusTage hemmungstage
  else ende ereignis

/-- Das Ende bei Unterlassen mit § 55 Abs 1: die Sonderregel setzt am Beginn der Frist an (sechs Monate nach der Einbringung). Lesart. -/
def endeUnterlassenCovid (einbringung : Datum) : Datum := fristEndeCovid (einbringung.plusMonate 6) neunMonate

/-- Das Ende nach § 55 für einen Vorgang am Tag `stichtag`; vor der Fassung des § 20 vom 1. 2. 2018 nicht gerechnet (`none`). -/
def fristEndeCovidAb (stichtag ereignis : Datum) (ende : Datum → Datum) : Option Datum :=
  if Datum.le fassungAb20 stichtag then some (fristEndeCovid ereignis ende) else none

/-- Rechtzeitigkeit einer Handlung am Tag `handlung` bei einem rechnerischen Ende `ende`, wenn eine Hemmung nach § 20 Abs 4 offen oder
eingetreten ist (`hemmung`). Ist die Handlung nach der gewöhnlichen Rechnung rechtzeitig (`ja`), bleibt es dabei. Ist sie es nicht und
gibt es keine Hemmung (`nein`), bleibt es bei `nein`. Sonst `offen`: der Text nennt kein Ende der Hemmung. -/
def rechtzeitigMitHemmung (ende handlung : Datum) (hemmung : Wertung) : Wertung :=
  match rechtzeitigAvgOderArt5 ende handlung, hemmung with
  | .ja, _ => .ja
  | b, .nein => b
  | _, _ => .offen

/-- Art des Anspruchs bei der Gleichbehandlungskommission (§ 36 Abs 4 Z 1). -/
inductive Antragsart where
  /-- Diskriminierung nach den §§ 4 bis 8, Verletzung des Frauenförderungsgebots: sechs Monate (lit a). -/
  | diskriminierung
  /-- Belästigung oder sexuelle Belästigung nach § 9: drei Jahre (lit b). -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Die letzte Möglichkeit, das Gutachten zu beantragen, ab Kenntnis (§ 36 Abs 4 Z 1). -/
def gutachtenAntragFrist : Antragsart → Datum → Datum
  | .diskriminierung, kenntnis => kenntnis.plusMonate 6
  | .belaestigung, kenntnis => kenntnis.plusJahre 3

/-- Der Antrag auf Ersteinschätzung ist nur binnen drei Wochen ab Kenntnis zulässig (§ 36 Abs 4 Z 2). -/
def ersteinschaetzungAntragFrist (kenntnis : Datum) : Datum := kenntnis.plusTage 21

/-- Das Gutachten ist spätestens sechs Monate nach dem Einlangen des Antrags zu übermitteln (§ 36 Abs 7, Höchstfrist; ob sie sich
an einem freien Tag verschiebt, ist offen: `rechtzeitigMitOderOhneVerschiebung`). Das ist der rechnerische Tag. -/
def gutachtenFrist (einlangen : Datum) : Datum := einlangen.plusMonate 6

/-- Die Ersteinschätzung ist innerhalb von vier Wochen zu erstatten (§ 36 Abs 7 Satz 1). Rechnerischer Tag. -/
def ersteinschaetzungFrist (einlangen : Datum) : Datum := einlangen.plusTage 28

/-! ## Beispiele und Grenzfälle -/

/-- Kenntnis 1. 1. 2020: das rechnerische Ende 1. 10. 2020 liegt nach dem 16. 3., also 46 Tage später (16. 11. 2020). -/
example : fristEndeCovid ⟨2020, 1, 1⟩ neunMonate = ⟨2020, 11, 16⟩ := by decide +kernel

/-- Ereignis 20. 3. 2020 (im Zeitraum): die Frist läuft ab 1. 5. 2020, also neun Monate ab dem 30. 4. 2020 (30. 1. 2021). -/
example : fristEndeCovid ⟨2020, 3, 20⟩ neunMonate = ⟨2021, 1, 30⟩ := by decide +kernel

/-- Grenzfall: Ereignis am 30. 4. 2020 läuft wie vom 30. 4. aus (30. 1. 2021); am 1. 5. 2020 beginnt die Frist einen Tag später (1. 2. 2021). -/
example : fristEndeCovid ⟨2020, 4, 30⟩ neunMonate = ⟨2021, 1, 30⟩ := by decide +kernel
example : fristEndeCovid ⟨2020, 5, 1⟩ neunMonate = ⟨2021, 2, 1⟩ := by decide +kernel

/-- Nach dem Zeitraum gilt die gewöhnliche Rechnung: Ereignis 1. 6. 2020 führt zum 1. 3. 2021. -/
example : fristEndeCovid ⟨2020, 6, 1⟩ neunMonate = ⟨2021, 3, 1⟩ := by decide +kernel

/-- Unterlassen: Einbringung 1. 1. 2020, Beginn 1. 7. 2020 (nach dem Zeitraum): Ende 1. 4. 2021, ohne Verlängerung. -/
example : endeUnterlassenCovid ⟨2020, 1, 1⟩ = ⟨2021, 4, 1⟩ := by decide +kernel

/-- Unterlassen: Einbringung 20. 3. 2020, Beginn 20. 9. 2020: Ende 20. 6. 2021. -/
example : endeUnterlassenCovid ⟨2020, 3, 20⟩ = ⟨2021, 6, 20⟩ := by decide +kernel

/-- Hemmung: am Donnerstag 28. 1. 2021 endet die Frist; am Freitag 29. 1. ist die Handlung ohne Hemmung `nein`, mit eingetretener
Hemmung `offen`; am 27. 1. ist sie `ja`. -/
example : rechtzeitigMitHemmung ⟨2021, 1, 28⟩ ⟨2021, 1, 29⟩ .nein = .nein := by decide +kernel
example : rechtzeitigMitHemmung ⟨2021, 1, 28⟩ ⟨2021, 1, 29⟩ .ja = .offen := by decide +kernel
example : rechtzeitigMitHemmung ⟨2021, 1, 28⟩ ⟨2021, 1, 27⟩ .ja = .ja := by decide +kernel

/-- Die Hemmung kann nur an einer Frist etwas ändern, die ohne sie nicht mehr läuft: ist die Handlung rechtzeitig, ist die Hemmung unwirksam. -/
example : rechtzeitigMitHemmung ⟨2021, 1, 28⟩ ⟨2021, 1, 27⟩ .offen = .ja := by decide +kernel

/-- Antrag an die Kommission: Diskriminierung sechs Monate, Belästigung drei Jahre ab Kenntnis (1. 2. 2027: 1. 8. 2027, ein Sonntag, bzw. 1. 2. 2030). -/
example : gutachtenAntragFrist .diskriminierung ⟨2027, 2, 1⟩ = ⟨2027, 8, 1⟩ := by decide
example : gutachtenAntragFrist .belaestigung ⟨2027, 2, 1⟩ = ⟨2030, 2, 1⟩ := by decide

/-- Ersteinschätzung: drei Wochen ab Kenntnis (1. 2. 2027 + 21 Tage = 22. 2. 2027). -/
example : ersteinschaetzungAntragFrist ⟨2027, 2, 1⟩ = ⟨2027, 2, 22⟩ := by decide +kernel

end AustrianLawLean.SbgGlBG.Fristen
