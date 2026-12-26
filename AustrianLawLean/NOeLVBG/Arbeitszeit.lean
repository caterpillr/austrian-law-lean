import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ LVBG: Höchstgrenzen der Dienstzeit, Ruhepausen, Ruhezeiten, Nachtarbeit (§§ 14, 14a bis 14g)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am
25. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 14 (`LNO40006105`), § 14a
(`LNO40071248`, seit 30. Jänner 2024), § 14b (`LNO40006107`), § 14c (`LNO40006108`), § 14d (`LNO40006109`), § 14e
(`LNO40006110`), § 14f (`LNO40006111`), § 14g (`LNO40006112`).

Zitate:
* **§ 14 Abs 6**: „Der Bereitschaftsdienst wird zur Hälfte auf die Dienstzeit angerechnet.“
* **§ 14 Abs 7**: „Rufbereitschaft gilt nicht als Dienstzeit.“
* **§ 14a Abs 1**: „Die regelmäßige Wochendienstzeit (Normalleistung) beträgt 40 Stunden.“
* **§ 14b Abs 1**: „Die Tagesdienstzeit darf 13 Stunden nicht überschreiten.“
* **§ 14b Abs 2**: „Von der Höchstgrenze gemäß Abs. 1 kann bei Tätigkeiten abgewichen werden“ (außerhalb des Dienstortes oder zur
  Kontinuität des Dienstes), wenn „eine Ruhezeit (§ 14d) verlängert wird. Die Ruhezeit ist um das Ausmaß zu verlängern, um das der
  verlängerte Dienst 13 Stunden überstiegen hat.“
* **§ 14b Abs 3**: „Die Wochendienstzeit darf innerhalb eines Durchrechnungszeitraumes von 17 Wochen im Durchschnitt 48 Stunden nicht
  überschreiten.“ Zeiten, in denen der Bedienstete befreit, enthoben oder gerechtfertigt abwesend ist, bleiben außer Betracht.
* **§ 14b Abs 4**: „Über die Höchstgrenze gemäß Abs. 3 hinaus sind längere Dienstzeiten nur mit Zustimmung des Vertragsbediensteten
  zulässig.“
* **§ 14c**: „Beträgt die Gesamtdauer der Tagesdienstzeit mehr als sechs Stunden, so ist eine Ruhepause von einer halben Stunde
  einzuräumen.“
* **§ 14d**: „eine ununterbrochene Ruhezeit von mindestens elf Stunden zu gewähren.“
* **§ 14e**: „eine ununterbrochene wöchentliche Ruhezeit (Wochenruhezeit) von mindestens 35 Stunden einschließlich der täglichen
  Ruhezeit zu gewähren.“ und „ist sie in der nächstfolgenden Kalenderwoche um jenes Ausmaß zu verlängern, um das sie
  unterschritten wurde.“
* **§ 14f Abs 1 und 2**: „Die Dienstzeit des Vertragsbediensteten, der regelmäßig in der Zeit zwischen 22 Uhr und 6 Uhr mindestens
  drei Stunden seiner dienstlichen Tätigkeit nachzugehen hat (Nachtarbeit), darf je 24-Stunden-Zeitraum im Durchschnitt von 14
  Kalendertagen acht Stunden nicht überschreiten.“ Begrenzt ist damit die ganze Dienstzeit der Person; bei Nachtschwerarbeit „in einem 24-Stunden-Zeitraum, während dessen sie Nachtarbeit verrichten, acht Stunden
  nicht überschreiten.“
* **§ 14g Abs 2**: „Für Vertragsbedienstete, die in Betrieben im Sinne des Art. 21 Abs. 2 B-VG beschäftigt sind gelten die §§ 14
  Abs. 1 bis 3, 14b bis 14e und 14f Abs. 1 und 2 nicht.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Funktionen nehmen den Tag des Dienstes und geben vor dem 1. Jänner 2015 `none` (Beginn der im RIS konsolidierten Fassungen
der §§ 14b bis 14g); § 14a Abs 1 steht seit 2015 unverändert.

## Rechtsprechung

Abgefragt am 25. 12. 2026 mit ‚NÖ LVBG‘ (Justiz sieben, Vwgh zwei Rechtssätze). Einschlägig: OGH RS0132154 (ECLI:AT:OGH0002:2018:RS0132154,
9 ObA 29/18g), zu § 14 Abs 1: »Umkleidezeiten und die damit verbundenen innerbetrieblichen Wegzeiten sind immer dann als
Arbeitszeit (hier iSd Bestimmungen § 2 Z 1 KA-AZG, § 32 Abs 1 NÖ L-BG, § 14 Abs 1 Nö LVBG) anzusehen, wenn sie aufgrund der
Notwendigkeit, Arbeitskleidung ausschließlich im Betrieb (hier: Krankenhaus) zu wechseln, ein solches Maß an Fremdbestimmung
aufweisen, dass eine arbeitsleistungsspezifische Tätigkeit oder Aufgabenerfüllung für den Arbeitgeber vorliegt.«

## Befunde

* **Die tägliche Höchstgrenze ist 13 Stunden**, mit Verlängerung bei zwei Tätigkeitsarten (mit längerer Ruhezeit), bei außergewöhnlichen
  Ereignissen (§ 14b Abs 5) und ohne Grenze, wo § 14g die Vorschriften ausschließt
  (`tagesgrenze_beispiele`, `ruhezeit_mindestens`).
* **Der 48-Stunden-Schnitt rechnet Abwesenheiten heraus**: Wer in den 17 Wochen fehlt, darf in der übrigen Zeit nicht entsprechend mehr arbeiten
  (`wochenschnitt_beispiel`).
* **In Betrieben nach Art 21 Abs 2 B-VG gelten die Grenzen nicht** (`betrieb_nicht_geregelt`); dort sagt dieses Gesetz nichts, nicht
  „alles erlaubt“.

## Lesarten

* Der Durchrechnungszeitraum wird in Minuten je gezähltem Kalendertag gerechnet: 48 Stunden je sieben gezählte Tage.
* § 14g Abs 1 (Katastrophenschutz): Steht die Besonderheit nicht fest, ist das Ergebnis offen.

## Nicht modelliert

* § 14c Satz 2 (Teilung in höchstens drei Pausen bei Interesse oder Notwendigkeit): `pause` prüft nur die Summe. § 14e Abs 1
  Satz 2 (die Wochenruhezeit schließt grundsätzlich den Sonntag ein).
* § 14a Abs 2 bis 7 (Durchrechnung, Turnus- und Wechseldienst, Feiertage, Kindergärten, Saisonverwendung).
* Die Verordnung nach § 14f Abs 2; § 14f Abs 3 (zumutbarer Arbeitsplatz); welche anderen Gesetze für Betriebe nach Art 21 Abs 2
  B-VG gelten.
* § 14b Abs 5 (außergewöhnliche Ereignisse) nur als Wertung `aussergewoehnlich`.
-/

-- Modultabelle: §§ 14, 14a Abs 1, 14b bis 14g NÖ LVBG (Dienstzeitgrenzen, Pausen, Ruhezeiten, Nachtarbeit), ein Rechtssatz des OGH | `tagesgrenze_beispiele`, `ruhezeit_mindestens`, `wochenschnitt_beispiel`, `betrieb_nicht_geregelt`

namespace AustrianLawLean.NOeLVBG.Arbeitszeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der konsolidierten Fassungen. -/
def fassungsbeginn : Datum := ⟨2015, 1, 1⟩

/-- Wer den Dienst leistet, für die Ausnahmen des § 14g. -/
structure Rahmen where
  /-- Beschäftigt in einem Betrieb nach Art 21 Abs 2 B-VG (Abs 2)? -/
  betrieb : Bool
  /-- Stehen Besonderheiten einer spezifischen staatlichen Tätigkeit (Katastrophenschutz) der Anwendung zwingend entgegen (Abs 1)? -/
  besonderheitStaatlich : Wertung

/-- Ergebnis einer Grenzprüfung. -/
inductive Ergebnis where
  /-- Die Grenze ist eingehalten. -/
  | eingehalten
  /-- Die Grenze ist verletzt. -/
  | verletzt
  /-- Die §§ 14b bis 14f gelten hier nicht (§ 14g). -/
  | nichtAnwendbar
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 14g und die Feststellung `ok`: Betriebe und zwingende Besonderheiten schließen die Anwendung aus. -/
def pruefe (stichtag : Datum) (r : Rahmen) (ok : Bool) : Option Ergebnis :=
  if Datum.lt stichtag fassungsbeginn then none else
  some <|
    if r.betrieb then .nichtAnwendbar
    else if ok then .eingehalten
    else match r.besonderheitStaatlich with
      | .ja => .nichtAnwendbar
      | .offen => .offen
      | .nein => .verletzt

/-- § 14 Abs 6 und 7: angerechnete Minuten aus Dienst, Bereitschaft (halb) und Rufbereitschaftseinsätzen. Die bloße
Rufbereitschaft zählt nicht und ist daher keine Eingabe. -/
def dienstzeitMinuten (dienst bereitschaft einsatzAusRufbereitschaft : Nat) : Nat :=
  dienst + bereitschaft / 2 + einsatzAusRufbereitschaft

/-- Acht Stunden Dienst und vier Stunden Bereitschaft sind zehn Stunden Dienstzeit. -/
theorem dienstzeit_beispiel : dienstzeitMinuten 480 240 0 = 600 := by decide

/-- Verlängerungsgrund nach § 14b Abs 2 und Abs 5. -/
structure Verlaengerung where
  /-- Tätigkeit außerhalb des Dienstortes oder zur Kontinuität des Dienstes (Abs 2)? -/
  abs2Taetigkeit : Bool
  /-- Außergewöhnliches Ereignis oder unvorhersehbarer Umstand, Anordnung geboten (Abs 5)? -/
  aussergewoehnlich : Wertung

/-- § 14b Abs 1, 2 und 5: Die Tagesdienstzeit von `minuten` mit anschließender Ruhezeit `ruheMinuten`. -/
def tagesgrenze (stichtag : Datum) (r : Rahmen) (v : Verlaengerung) (minuten ruheMinuten : Nat) : Option Ergebnis :=
  if minuten ≤ 780 then pruefe stichtag r true
  else if v.abs2Taetigkeit && decide (660 + (minuten - 780) ≤ ruheMinuten) then pruefe stichtag r true
  else match v.aussergewoehnlich with
    | .ja => pruefe stichtag r true
    | .offen => (pruefe stichtag r true).map (fun e => if e = .eingehalten then .offen else e)
    | .nein => pruefe stichtag r false

/-- § 14b Abs 2 Satz 2 und § 14d: die Mindestruhezeit nach einem Dienst von `minuten`. -/
def mindestRuheMinuten (minuten : Nat) : Nat := 660 + (minuten - 780)

/-- Nie unter elf Stunden, und jede Minute über 13 Stunden verlängert die Ruhezeit um eine Minute. -/
theorem ruhezeit_mindestens (m : Nat) : 660 ≤ mindestRuheMinuten m ∧ (780 ≤ m → mindestRuheMinuten m + 120 = m) := by
  unfold mindestRuheMinuten
  omega

/-- § 14d mit § 14b Abs 2 Satz 2: Reicht die Ruhezeit nach einem Dienst von `minuten`? Die Verlängerung der Ruhezeit ordnet der Text nur
für die Verlängerung nach Abs 2 an. Ohne sie ist unter elf Stunden `verletzt`, und bei einem Dienst über 13 Stunden ist zwischen elf
Stunden und dem verlängerten Maß `offen`. `tagesgrenze` prüft nur den Dienst. -/
def ruhezeit (stichtag : Datum) (r : Rahmen) (v : Verlaengerung) (minuten ruheMinuten : Nat) : Option Ergebnis :=
  if v.abs2Taetigkeit && v.aussergewoehnlich == .nein then pruefe stichtag r (decide (mindestRuheMinuten minuten ≤ ruheMinuten))
  else if ruheMinuten < 660 then pruefe stichtag r false
  else if mindestRuheMinuten minuten ≤ ruheMinuten then pruefe stichtag r true
  else (pruefe stichtag r true).map (fun e => if e = .eingehalten then .offen else e)

/-- Ein Regelfall ohne Betrieb und ohne Besonderheit. -/
def beispielRahmen : Rahmen := ⟨false, .nein⟩

/-- Ohne Verlängerungsgrund: 13 Stunden gehen, 13 Stunden und eine Minute nicht; mit Abs 2 nur mit verlängerter Ruhe. -/
theorem tagesgrenze_beispiele :
    tagesgrenze ⟨2026, 3, 2⟩ beispielRahmen ⟨false, .nein⟩ 780 660 = some .eingehalten ∧
    tagesgrenze ⟨2026, 3, 2⟩ beispielRahmen ⟨false, .nein⟩ 781 661 = some .verletzt ∧
    tagesgrenze ⟨2026, 3, 2⟩ beispielRahmen ⟨true, .nein⟩ 840 720 = some .eingehalten ∧
    tagesgrenze ⟨2026, 3, 2⟩ beispielRahmen ⟨true, .nein⟩ 840 719 = some .verletzt ∧
    tagesgrenze ⟨2026, 3, 2⟩ beispielRahmen ⟨false, .offen⟩ 840 720 = some .offen ∧
    tagesgrenze ⟨2014, 12, 31⟩ beispielRahmen ⟨false, .nein⟩ 600 660 = none := by decide

/-- Elf Stunden Ruhe nach jedem Dienst; nach 14 Stunden Dienst zwölf. -/
theorem ruhezeit_beispiele :
    ruhezeit ⟨2026, 3, 2⟩ beispielRahmen ⟨false, .nein⟩ 780 660 = some .eingehalten ∧
    ruhezeit ⟨2026, 3, 2⟩ beispielRahmen ⟨false, .nein⟩ 480 659 = some .verletzt ∧
    ruhezeit ⟨2026, 3, 2⟩ beispielRahmen ⟨true, .nein⟩ 840 719 = some .verletzt ∧
    ruhezeit ⟨2026, 3, 2⟩ beispielRahmen ⟨false, .ja⟩ 840 660 = some .offen ∧
    ruhezeit ⟨2026, 3, 2⟩ beispielRahmen ⟨false, .ja⟩ 840 659 = some .verletzt ∧
    ruhezeit ⟨2026, 3, 2⟩ beispielRahmen ⟨true, .ja⟩ 840 660 = some .offen := by decide

/-- § 14g: Betriebe sind nicht geregelt, nicht erlaubt; beim Katastrophenschutz hängt das Ergebnis an der Wertung. -/
theorem betrieb_nicht_geregelt :
    tagesgrenze ⟨2026, 3, 2⟩ ⟨true, .nein⟩ ⟨false, .nein⟩ 900 0 = some .nichtAnwendbar ∧
    tagesgrenze ⟨2026, 3, 2⟩ ⟨false, .offen⟩ ⟨false, .nein⟩ 900 0 = some .offen ∧
    tagesgrenze ⟨2026, 3, 2⟩ ⟨false, .ja⟩ ⟨false, .nein⟩ 900 0 = some .nichtAnwendbar := by decide

/-- § 14b Abs 3 und 4: `minuten` Dienstzeit in `tage` gezählten Kalendertagen des 17-Wochen-Zeitraums (Abwesenheiten sind
herausgerechnet). Mit Zustimmung ist mehr zulässig. `none` bei unmöglichen Eingaben (mehr als 119 Tage in 17 Wochen, mehr
Minuten als die Tage haben). -/
def wochenschnitt (stichtag : Datum) (r : Rahmen) (minuten tage : Nat) (zustimmung : Bool) : Option Ergebnis :=
  if 119 < tage ∨ tage * 1440 < minuten then none else pruefe stichtag r (zustimmung || decide (minuten * 7 ≤ 2880 * tage))

/-- 17 Wochen voll: 816 Stunden gehen, eine Minute mehr nicht (außer mit Zustimmung); bei nur zehn gezählten Wochen sind es 480. -/
theorem wochenschnitt_beispiel :
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 48960 119 false = some .eingehalten ∧
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 48961 119 false = some .verletzt ∧
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 48961 119 true = some .eingehalten ∧
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 28800 70 false = some .eingehalten ∧
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 28801 70 false = some .verletzt ∧
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 100 120 false = none ∧
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 1441 1 true = none ∧
    wochenschnitt ⟨2026, 3, 2⟩ beispielRahmen 1440 1 true = some .eingehalten := by decide

/-- § 14c: mehr als sechs Stunden verlangen zusammen mindestens 30 Minuten Pause. -/
def pause (stichtag : Datum) (r : Rahmen) (minuten pausenMinuten : Nat) : Option Ergebnis :=
  pruefe stichtag r (decide (minuten ≤ 360 ∨ 30 ≤ pausenMinuten))

/-- Sechs Stunden ohne Pause gehen, eine Minute mehr braucht die halbe Stunde. -/
theorem pause_grenze :
    pause ⟨2026, 3, 2⟩ beispielRahmen 360 0 = some .eingehalten ∧ pause ⟨2026, 3, 2⟩ beispielRahmen 361 29 = some .verletzt ∧
    pause ⟨2026, 3, 2⟩ beispielRahmen 361 30 = some .eingehalten := by decide

/-- § 14e: die nötige Wochenruhe in Minuten, `fehlbetrag` die Unterschreitung der Vorwoche. -/
def mindestWochenruhe (fehlbetrag : Nat) : Nat := 2100 + fehlbetrag

/-- § 14e: Prüfung der Wochenruhe von `ruhe` Minuten. Eine Unterschreitung ohne Fehlbetrag aus der Vorwoche ist `offen`: Abs 2 lässt
sie in der nächsten Kalenderwoche nachholen (**Lesart**). Wird ein Fehlbetrag der Vorwoche nicht nachgeholt, ist Abs 2 verletzt. -/
def wochenruhe (stichtag : Datum) (r : Rahmen) (ruhe fehlbetrag : Nat) : Option Ergebnis :=
  if fehlbetrag = 0 ∧ ruhe < 2100 then
    (pruefe stichtag r true).map (fun e => if e = .eingehalten then .offen else e)
  else pruefe stichtag r (decide (mindestWochenruhe fehlbetrag ≤ ruhe))

/-- 35 Stunden sind 2 100 Minuten; eine Unterschreitung um zwei Stunden verlängert die nächste Woche auf 37. -/
theorem wochenruhe_beispiele :
    wochenruhe ⟨2026, 3, 2⟩ beispielRahmen 2100 0 = some .eingehalten ∧
    wochenruhe ⟨2026, 3, 2⟩ beispielRahmen 2099 0 = some .offen ∧
    wochenruhe ⟨2026, 3, 2⟩ beispielRahmen 2100 120 = some .verletzt ∧
    wochenruhe ⟨2026, 3, 2⟩ beispielRahmen 2220 120 = some .eingehalten := by decide

/-- § 14f Abs 1 und 2: `minuten14` ist die gesamte Dienstzeit der Person in 14 Kalendertagen (auch Tagdienste), `maxTag` der
längste 24-Stunden-Zeitraum mit Nachtarbeit (vorausgesetzt, die Person leistet Nachtarbeit nach Abs 1: regelmäßig mindestens drei
Stunden zwischen 22 und 6 Uhr), `schwer` Nachtschwerarbeit (Abs 2 tritt zu Abs 1 hinzu). `none` bei unmöglichen Eingaben (mehr
Dienstzeit als 14 Tage haben, ein Zeitraum länger als 24 Stunden oder länger als die Dienstzeit). -/
def nachtarbeit (stichtag : Datum) (r : Rahmen) (schwer : Bool) (minuten14 maxTag : Nat) : Option Ergebnis :=
  if 14 * 1440 < minuten14 ∨ 1440 < maxTag ∨ minuten14 < maxTag then none
  else pruefe stichtag r (decide (minuten14 ≤ 14 * 480) && (!schwer || decide (maxTag ≤ 480)))

/-- Bei Nachtarbeit zählt der Schnitt; bei Nachtschwerarbeit zusätzlich jeder einzelne 24-Stunden-Zeitraum. -/
theorem nachtarbeit_unterschied :
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen false 6720 600 = some .eingehalten ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen false 6721 600 = some .verletzt ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen true 6720 481 = some .verletzt ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen true 6720 480 = some .eingehalten ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen true 9000 480 = some .verletzt ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen false 20161 600 = none ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen false 20160 1441 = none ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen false 599 600 = none ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen false 600 600 = some .eingehalten ∧
    nachtarbeit ⟨2026, 3, 2⟩ beispielRahmen false 20160 1440 = some .verletzt := by decide

/-- § 14 Abs 1 mit RS0132154: Ist die Umkleidezeit Dienstzeit? Der Rechtssatz nennt eine hinreichende Bedingung: Wechsel nur im
Betrieb und dadurch die nötige Fremdbestimmung. Fehlt sie, sagt er nicht nein. In Betrieben nach § 14g Abs 2 gilt § 14 Abs 1
nicht: offen. -/
def umkleidezeitDienstzeit (betrieb nurImBetrieb : Bool) (fremdbestimmt : Wertung) : Wertung :=
  if !betrieb && nurImBetrieb && fremdbestimmt = .ja then .ja else .offen

/-- Mit Zwang zum Wechsel im Betrieb und der nötigen Fremdbestimmung ja; sonst offen, nie nein. -/
theorem umkleiden_beispiele :
    umkleidezeitDienstzeit false true .ja = .ja ∧ umkleidezeitDienstzeit false true .nein = .offen ∧
    umkleidezeitDienstzeit false false .ja = .offen ∧ umkleidezeitDienstzeit true true .ja = .offen := by decide

end AustrianLawLean.NOeLVBG.Arbeitszeit
