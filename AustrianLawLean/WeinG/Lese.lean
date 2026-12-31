import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Weingesetz 2009: Lesegutvorschriften (§ 12 Abs 3 bis 6 und 9)

RIS, Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung am 31. Dezember 2026.
Fassung: § 12 (`NOR40111449`), Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung ab 18. November 2009, seither
unverändert.

## Geltungsbeginn

Für Lesetage vor dem 18. November 2009 geben die Funktionen `nichtGeprueft`: das Weingesetz 1999 ist nicht modelliert.

Frühjahr 2020: Die Uhrzeiten des § 12 sind Termine am oder vor dem Lesetag, keine laufenden Fristen; die
COVID-19-Verlängerungen sind nicht anzuwenden.

## Was der Text sagt

§ 12 Abs 3: Wer Trauben erzeugt, aus denen Prädikatswein gewonnen werden soll, hat am Tage der Lese „bis 9 Uhr – falls
landesgesetzlich ein Lesetermin für solche Trauben bestimmt wird, nicht vor diesem Termin –“ die Absicht der Gemeinde zu
melden.

§ 12 Abs 4: Beginnt die Lese mit Traubenvollerntern vor 9 Uhr, ist „zusätzlich zur Meldung gemäß Abs. 3 die
Bundeskellereiinspektion am Tage vor der Lese bis 19 Uhr“ zu verständigen.

§ 12 Abs 5: Bei Betriebsstätte in einer Vorführgemeinde ist das Lesegut am Tage der Lese „in der Zeit von 9 bis 21 Uhr“
vorzuführen.

Die Vorführgemeinden-Verordnung 2018 (BGBl. II Nr. 184/2018, Gesetzesnummer `20010269`, Anlage `NOR40205545`) legt je
Vorführplatz engere Zeiten fest, in Niederösterreich teils nur Viertelstunden, im Burgenland etwa 10.30 bis 19 Uhr.
Deshalb sind die Zeiten des Platzes eine Eingabe.

§ 12 Abs 6: Die Mostwäger-Bestätigung ist unzulässig, wenn die Verwaltungsabgabe für die Lesegutkontrolle im
vorhergehenden Jahr „trotz zweimaliger Mahnung nicht entrichtet worden ist“.

§ 12 Abs 9: Die Verwaltungsabgabe darf „den Mindestbetrag von fünf Euro jedoch nicht unterschreiten“.

## Annahmen (Lesarten)

* **Uhrzeiten** sind Minuten seit Mitternacht (9 Uhr = 540, 19 Uhr = 1140, 21 Uhr = 1260). „Bis 9 Uhr“ schließt 9:00 ein.
* **Lesetermin:** Bestimmt ein Landesgesetz einen Termin, darf die Meldung nicht vor diesem Tag liegen; das Modell
  vergleicht den Tag, die Uhrzeit ist `bis 9 Uhr` des Lesetags. Der Text nennt für die Meldung nur den Lesetag.
* **Verständigung am Vortag (Abs 4):** Nur eine Meldung am Vortag bis 19 Uhr gilt als fristgerecht; eine frühere ist
  `nichtFristgerecht` (Wortlaut „am Tage vor der Lese“). Gegenlesart: „spätestens“ am Vortag.
* **Prädikatswein:** Die Pflichten der Abs 3 bis 5 treffen nur, wer Trauben erzeugt, aus denen Prädikatswein gewonnen
  werden soll. Das ist die Eingabe `praedikatGeplant`; ohne diese Absicht besteht keine dieser Pflichten.
* **Vorführung:** Ob der Betrieb in einer Vorführgemeinde liegt, ist eine Eingabe (Verordnung nach Abs 8).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 über den Reader (Norm „WeinG 2009 § 12“ bei Justiz, Vwgh, Vfgh und Lvwg): keine Treffer.

## Befunde

* Die Meldung am Lesetag ist mit 9:00 Uhr noch rechtzeitig, mit 9:01 Uhr nicht (Satz `absicht_grenze`).
* Wer vor 9 Uhr mit dem Vollernter beginnt, muss am Vortag bis 19:00 Uhr verständigen; bei Beginn um 9:00 oder
  später entfällt diese zusätzliche Verständigung (Satz `vollernter_grenze`).

## Nicht modelliert

* Für welche Prädikatsweine der Vollernter erlaubt ist: § 12 Abs 5 Satz 3 gestattet ihn für Spätlese- und Eiswein;
  andere Stufen prüft das Modell nicht.
* § 12 Abs 1, 2, 7 und 8 (Kontrollpflichten der Behörde, Duldung, Vorführgemeinden), Inhalt der Meldung, die Höhe der
  Abgabe (Verordnung).
* Strafe: § 61 Abs 3 Z 3 (siehe `WeinG.Strafen`).

@nicht-modelliert 20006524/p12/abs1: Kontrollpflichten der Weinaufsicht
@nicht-modelliert 20006524/p12/abs2: Duldungspflicht ohne Frist oder Betrag
@nicht-modelliert 20006524/p12/abs7: Duldungs- und Auskunftspflichten
@nicht-modelliert 20006524/p12/abs8: Verordnungsermächtigung (Vorführgemeinden)
@nicht-modelliert 20006524/p12/abs6/satz1: Pflicht des Organs, die Mostwäger-Bestätigung auszustellen; unzulässig ist sie nur im Fall des Satz 2
@nicht-modelliert 20006524/p12/abs9/satz1: Pflicht zur Entrichtung der Verwaltungsabgabe; die Höhe setzt die Verordnung fest, hier nur der Mindestbetrag
@nicht-modelliert 20006524/p12/abs9/satz3: Vorgabe an die Festsetzung (Aufwand der Organe); keine Zahl
@nicht-modelliert 20006524/p12/abs9/satz4: Vorschreibung an den, der zur Zeit der Absichtsmeldung über den Wein verfügungsberechtigt war; er zahlt, auch wenn er den Wein später abgibt
@nicht-modelliert 20006524/p12/abs9/satz5: Die Abgabe fließt dem Bund zu

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 3 bis 6 und 9 WeinG 2009 | `absicht_grenze`, `vollernter_grenze`, `vorfuehrung_grenzen`

namespace AustrianLawLean.WeinG.Lese

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung von § 12. -/
def fassungBeginn : Datum := ⟨2009, 11, 18⟩

/-- Ergebnis einer Meldung. -/
inductive Meldung where
  /-- Die Meldung genügt der Frist. -/
  | rechtzeitig
  /-- Die Meldung ist zu spät oder zu früh. -/
  | nichtFristgerecht
  /-- Keine solche Pflicht nach dem Sachverhalt. -/
  | keinePflicht
  /-- Lesetag vor dem 18. November 2009. -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- § 12 Abs 3: Ist die Absichtsmeldung an die Gemeinde fristgerecht? `meldetag` und `minute` sind Tag und Uhrzeit des
    Eingangs; `lesetermin` ist ein landesgesetzlich bestimmter Lesetermin (`none`: keiner).

@key 20006524/p12/abs3 -/
def absichtsmeldung (praedikatGeplant : Bool) (lesetag meldetag : Datum) (minute : Nat) (lesetermin : Option Datum) : Meldung :=
  if Datum.lt lesetag fassungBeginn then .nichtGeprueft
  else if !praedikatGeplant then .keinePflicht
  else if (match lesetermin with | some t => Datum.lt meldetag t | none => false) then .nichtFristgerecht
  else if meldetag = lesetag ∧ minute ≤ 540 then .rechtzeitig
  else .nichtFristgerecht

/-- § 12 Abs 4: Muss zusätzlich die Bundeskellereiinspektion verständigt werden, und ist die Verständigung am Tag
    `meldetag` um `minute` rechtzeitig? `vollernter`: Lese mit Traubenvollerntern; `beginnMinute`: Beginn der Lese.

@key 20006524/p12/abs4 -/
def vollernterMeldung (praedikatGeplant : Bool) (lesetag meldetag : Datum) (vollernter : Bool) (beginnMinute minute : Nat) : Meldung :=
  if Datum.lt lesetag fassungBeginn then .nichtGeprueft
  else if !praedikatGeplant || !vollernter || decide (540 ≤ beginnMinute) then .keinePflicht
  else if meldetag = Datum.vortag lesetag ∧ minute ≤ 1140 then .rechtzeitig
  else .nichtFristgerecht

/-- § 12 Abs 5: Ist die Vorführung in loser Schüttung um `minute` fristgerecht? `keinePflicht`: keine Pflicht, in loser
    Schüttung vorzuführen, nämlich außerhalb einer Vorführgemeinde (dort ist die Kontrolle zu ermöglichen) oder bei
    ohne geplanten Prädikatswein oder bei Spätlesetrauben aus Traubenvollerntern (Satz 3; ob sie anders vorzuführen sind, sagt die Funktion nicht).

`platzzeiten` sind die Vorführzeiten des Vorführplatzes (in Minuten seit Mitternacht), wie sie die
    Vorführgemeinden-Verordnung nach § 12 Abs 8 festlegt; `nichtGeprueft`, wenn keine angegeben sind.

@key 20006524/p12/abs5/satz1
@key 20006524/p12/abs5/satz3
@nicht-modelliert 20006524/p12/abs5/satz2: außerhalb der Vorführgemeinde Kontrolle ermöglichen, ohne Zeitfenster
@nicht-modelliert 20006524/p12/abs5/satz4: Kontrolle der Vollernterlese im Weingarten
@nicht-modelliert 20006524/p12/abs5/satz5: Kostenersatz an den Bund -/
def vorfuehrung (praedikatGeplant : Bool) (lesetag vorfuehrtag : Datum) (inVorfuehrgemeinde spaetleseAusVollernter : Bool)
    (platzzeiten : List (Nat × Nat)) (minute : Nat) : Meldung :=
  if Datum.lt lesetag fassungBeginn then .nichtGeprueft
  else if !praedikatGeplant || !inVorfuehrgemeinde || spaetleseAusVollernter then .keinePflicht
  else if platzzeiten.isEmpty then .nichtGeprueft
  else if vorfuehrtag = lesetag ∧ 540 ≤ minute ∧ minute ≤ 1260 ∧ platzzeiten.any (fun z => z.1 ≤ minute && minute ≤ z.2) then
    .rechtzeitig
  else .nichtFristgerecht

/-- Spätlesetrauben aus dem Vollernter müssen nicht lose vorgeführt werden (§ 12 Abs 5 Satz 3). -/
theorem vorfuehrung_spaetlese_vollernter :
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true true [] 1300 = .keinePflicht := by decide +kernel

/-- § 12 Abs 6 Satz 2: Ist die Mostwäger-Bestätigung unzulässig? `vorjahrBezahlt`: Abgabe des Vorjahres entrichtet;
    `mahnungen`: Zahl der Mahnungen.

@key 20006524/p12/abs6/satz2 -/
def bestaetigungUnzulaessig (vorjahrBezahlt : Bool) (mahnungen : Nat) : Bool :=
  !vorjahrBezahlt && decide (2 ≤ mahnungen)

/-- § 12 Abs 9 Satz 2: Unterschreitet ein Betrag (in Cent) den Mindestbetrag der Verwaltungsabgabe nicht?

@key 20006524/p12/abs9/satz2 -/
def abgabeNichtUnterMindestbetrag (cent : Nat) : Bool := decide (500 ≤ cent)

/-- Absichtsmeldung: 9:00 rechtzeitig, 9:01 nicht, der Vortag nicht; vor einem Lesetermin des Landes nicht; ohne geplanten
    Prädikatswein keine Pflicht. -/
theorem absicht_grenze :
    absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 540 none = .rechtzeitig ∧
    absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 541 none = .nichtFristgerecht ∧
    absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ 540 none = .nichtFristgerecht ∧
    absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 540 (some ⟨2026, 9, 2⟩) = .nichtFristgerecht ∧
    absichtsmeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 540 (some ⟨2026, 9, 1⟩) = .rechtzeitig ∧
    absichtsmeldung false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 541 none = .keinePflicht ∧
    absichtsmeldung true ⟨2009, 11, 17⟩ ⟨2009, 11, 17⟩ 1 none = .nichtGeprueft := by decide +kernel

/-- Vollernter: Verständigung am Vortag bis 19:00; bei Beginn ab 9:00 oder ohne geplanten Prädikatswein keine zusätzliche Pflicht. -/
theorem vollernter_grenze :
    vollernterMeldung true ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ true 539 1140 = .rechtzeitig ∧
    vollernterMeldung true ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ true 539 1141 = .nichtFristgerecht ∧
    vollernterMeldung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true 539 0 = .nichtFristgerecht ∧
    vollernterMeldung true ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ true 540 1140 = .keinePflicht ∧
    vollernterMeldung true ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ false 400 1140 = .keinePflicht ∧
    vollernterMeldung false ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ true 539 1140 = .keinePflicht ∧
    vollernterMeldung true ⟨2009, 11, 17⟩ ⟨2009, 11, 16⟩ true 400 1000 = .nichtGeprueft := by decide +kernel

/-- Vorführung nur von 9:00 bis 21:00 am Lesetag, nur in einer Vorführgemeinde und nur bei geplantem Prädikatswein. -/
theorem vorfuehrung_grenzen :
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(540, 1260)] 540 = .rechtzeitig ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(540, 1260)] 1260 = .rechtzeitig ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(540, 1260)] 539 = .nichtFristgerecht ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(540, 1260)] 1261 = .nichtFristgerecht ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 2⟩ true false [(540, 1260)] 600 = .nichtFristgerecht ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ false false [(540, 1260)] 600 = .keinePflicht ∧
    vorfuehrung false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(540, 1260)] 600 = .keinePflicht ∧
    vorfuehrung true ⟨2009, 11, 17⟩ ⟨2009, 11, 17⟩ true false [(540, 1260)] 600 = .nichtGeprueft ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(630, 1140)] 600 = .nichtFristgerecht ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(630, 1140)] 630 = .rechtzeitig ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(630, 1140)] 1141 = .nichtFristgerecht ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [] 600 = .nichtGeprueft := by decide +kernel

/-- Mostwäger-Bestätigung: erst nach zwei Mahnungen unzulässig; Mindestabgabe fünf Euro. -/
theorem abgabe_grenzen :
    bestaetigungUnzulaessig false 2 = true ∧ bestaetigungUnzulaessig false 1 = false ∧
    bestaetigungUnzulaessig true 5 = false ∧
    abgabeNichtUnterMindestbetrag 500 = true ∧ abgabeNichtUnterMindestbetrag 499 = false := by decide

/-- Am ersten Tag der Fassung wird schon gerechnet; die Vorführzeit gilt nur zwischen 9 und 21 Uhr, auch wenn die
Verordnungszeiten weiter wären. -/
example : absichtsmeldung true ⟨2009, 11, 18⟩ ⟨2009, 11, 18⟩ 540 none = .rechtzeitig ∧
    vollernterMeldung true ⟨2009, 11, 18⟩ ⟨2009, 11, 17⟩ true 500 1140 = .rechtzeitig ∧
    vorfuehrung true ⟨2009, 11, 18⟩ ⟨2009, 11, 18⟩ true false [(0, 1440)] 600 = .rechtzeitig ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(0, 1440)] 539 = .nichtFristgerecht ∧
    vorfuehrung true ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true false [(0, 1440)] 1261 = .nichtFristgerecht := by decide +kernel

end AustrianLawLean.WeinG.Lese
