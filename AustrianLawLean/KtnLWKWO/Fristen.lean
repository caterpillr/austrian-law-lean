import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LWKammer.Wahlzahl
import AustrianLawLean.KtnLWKWO.Wahlrecht

/-!
# K-LWKWO 1991 (Kärnten): Fristen nach Stichtag und Wahltag, Wählerverzeichnis, Ermittlung und Mandate (§§ 11, 12, 14, 24 bis 28, 40, 57a, 66, 67, 69)

Fassung: RIS, Landesrecht in der geltenden Fassung am 2. Jänner 2027, CC BY 4.0. Kärntner Landwirtschaftskammerwahlordnung 1991
(K-LWKWO 1991, Gesetzesnummer `10000145`). Dokumentnummern: § 11 `LKT40002031`, § 12 `LKT40002032`, § 14 `LKT40002034`,
§ 24 `LKT40010761`, § 25 `LKT40010762`, § 26 `LKT40020449`, § 27 `LKT40010763`, § 28 `LKT40010764`, § 40 `LKT40010769`,
§ 57a `LKT40010775`, § 66 `LKT40012697`, § 67 `LKT40002095`, § 69 `LKT40002091`.

## Geltungsbeginn

* §§ 11, 12, 14 und 67 gelten seit 5. Dezember 1991 unverändert.
* §§ 24, 25, 27, 28, 40 und 57a gelten seit 24. Juni 2016 (davor `none`).
* § 26 (Verständigung, Einwendungen) gilt seit 1. September 2025 (`fassung2025`); davor `none`. Die Fassung von 2014 bis 2025 ist nicht gelesen.
* § 66 (Ermittlung) gilt seit 1. Dezember 2018; davor antwortet `mandateAm` mit `none` (äußeres `none`: nicht gelesen).

Zitate (wörtlich aus dem RIS):
* **§ 11 Abs 1** (`LKT40002031`): „… sind spätestens am 14. Tage nach dem Stichtag (§ 2 Abs l) zu ernennen.“
* **§ 14 Abs 1** (`LKT40002034`): „Spätestens am 28. Tag nach dem Stichtag (§ 2 Abs l) haben die von ihrem Vorsitzenden einzuberufenden Wahlbehörden ihre erste Sitzung abzuhalten.“
* **§ 24 Abs 1** (`LKT40010761`): „Spätestens am zweiunddreißigsten Tag nach dem Stichtag hat die Gemeinde das Wählerverzeichnis … durch zehn Tage zur öffentlichen Einsicht aufzulegen.“
* **§ 25 Abs 2** (`LKT40010762`): „Die Berichtigungsanträge müssen beim Gemeindeamt (Magistrat) noch vor Ablauf der Einsichtsfrist einlangen.“
* **§ 26 Abs 1 Satz 2** (`LKT40020449`): „Den Betroffenen steht es frei, binnen vier Tagen nach Zustellung der Verständigung schriftlich oder mündlich Einwendungen bei der Gemeindewahlbehörde vorzubringen.“
* **§ 27 Abs 1** (`LKT40010763`): „Über einen Berichtigungsantrag hat binnen sechs Tagen nach Ende des Einsichtszeitraums die Gemeindewahlbehörde zu entscheiden.“
* **§ 28 Abs 1** (`LKT40010764`): „… binnen zwei Tagen nach Zustellung der Entscheidung bei der Gemeinde schriftlich eine Beschwerde einbringen.“
* **§ 40 Abs 1** (`LKT40010769`): „Frühestens am 23., spätestens am 21. Tag vor dem Wahltag hat die Wahlbehörde (§ 34 Abs l) die Wahlvorschläge abzuschließen …“
* **§ 57a Abs 1** (`LKT40010775`): „… haben die Gemeindewahlbehörden am neunten Tag vor dem Wahltag während der Wahlzeit in den jeweils festgelegten Wahllokalen zu amtieren.“
* **§ 66 Abs 2** (`LKT40012697`): „Sodann werden die Parteisummen, nach ihrer Größe geordnet, nebeneinander geschrieben, unter jede Parteisumme wird die Hälfte geschrieben, darunter das Drittel, das Viertel und nach Bedarf auch die weiter folgenden Teilzahlen.“
* **§ 66 Abs 3 und 4** (`LKT40012697`): „… bis die Anzahl der zu wählenden Mitglieder … erreicht ist.“ „Auf jede Partei entfallen so viele Mandate, als ihre Parteisummen und deren Teilzahlen Ordnungsziffern erhalten. Wenn nach dieser Berechnung zwei Parteien auf ein Mandat denselben Anspruch haben, entscheidet zwischen ihnen das vom jüngsten Beisitzer zu ziehende Los.“
* **§ 67 Satz 1** (`LKT40002095`): „Binnen einer Woche nach der Verlautbarung des Ergebnisses der Wahl in die Vollversammlung der Landwirtschaftskammer kann … Einspruch erhoben werden.“
* **§ 69 Abs 1 und 2** (`LKT40002091`): „Der Beginn und Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Sonn- und andere öffentliche Ruhetage nicht behindert.“ „Die Tage des Postlaufes werden in die Frist eingerechnet.“

**Zählweise (Annahmen).** Eine Frist „binnen N Tagen nach“ einem Ereignis (Zustellung, Verlautbarung, Ende des Einsichtszeitraums) zählt den
Tag des Ereignisses nicht mit (Lesart, wie § 32 Abs 1 AVG). Eine Frist ‚bis zum N. Tag nach dem Stichtag‘ ist das Datum `Stichtag + N`.
Das Ende einer Frist wird nie auf einen Werktag verschoben: § 69 Abs 1 sagt, dass Sonn- und Ruhetage den Lauf nicht behindern und dass die Behörden für ein Ende auf einem solchen Tag vorsorgen. Zu einem Ende auf einen Samstag schweigt er; das Modell rechnet das Kalenderdatum (Lesart aus dem Wortlaut ‚nicht behindert‘). Die Auflagefrist des § 24 Abs 1 (zehn Tage) zählt ihren ersten Tag mit: das
Einsichtsende ist `Auflage + 9`. Das Modell nimmt die Auflage als Tatsache (`auflage`, ein Tag bis zum 32. nach dem Stichtag) und rechnet
das Einsichtsende daraus, nicht aus dem spätesten Tag. Die Entscheidung des § 27 Abs 1 beginnt nach dem Ende des Einsichtszeitraums,
also ist die Frist `Auflage + 15`.

**Nicht modelliert:** § 26 Abs 1 Satz 1 (Verständigung binnen 24 Stunden), § 28 Abs 1 Satz 2 (Stellungnahme der Gegenseite), Wahlbehörden, Bildung und Beschlussfähigkeit (§§ 5 bis 16, außer §§ 11, 14), Wahlsprengel (§ 4), Beisitzer-Vorschläge nach
§ 13 (Berufung durch die Landesregierung und die Wahlbehörden, Los bei Gleichstand; § 12 rechnet dieselbe Regel wie § 11), Wählerverzeichnis und Anlage (§§ 19 bis 23), Mitteilung (§ 22), Gesamtwählerverzeichnis (§ 24 Abs 5),
Berichtigung ohne Einsicht (§ 24 Abs 4, Formgebrechen), Beschwerdeverfahren vor dem Landesverwaltungsgericht (§ 28 Abs 2: acht Tage ist eine
Entscheidungsfrist des Gerichts, keine Frist der Betroffenen), Zustellungen, Wahlkarte-Ausstellung (§ 31 ist in `Wahlrecht.lean`), Wahlzeugen (§ 47),
Stimmabgabe, Wahlzeit und Stimmenzählung (§§ 42 bis 65 außer § 57a), Befragung (§§ 68a bis 68b), Entschädigung (§ 70) und die Pauschale nach § 71 Abs 2
(4 Euro je Wahlberechtigtem, mindestens 1 000 Euro: ab 2017 durch Verordnung veränderbar, § 71 Abs 3). Die Verordnung ‚Höhe des Kostenersatzes bei Landwirtschaftskammerwahlen‘ (Kärnten, Gesetzesnummer 20001044, aufgrund § 71 Abs 3) dürfte diese Beträge setzen; ihr RIS-Volltext enthält nur die Präambel und § 0 ohne Beträge, ob und welche Beträge sie setzt, ist nicht gelesen. Das Modell rechnet daher keine Pauschale.

## Rechtsprechung

Titelsuche ohne Treffer; nach ‚K-LWKWO 1991‘ Vwgh 0, Vfgh 0, Lvwg 8 (Nichtaufnahme in das Wählerverzeichnis, Oktober 2016, zur
damaligen Fassung). Zu den Fristen: LVwG Kärnten 4. Oktober 2016, KLVwG-2091/4/2016 (ECLI:AT:LVWGKA:2016:KLVwG.2091.4.2016): Ein
Berichtigungsantrag, der nach dem Ende der kundgemachten Einsichtszeit einlangt, ist verspätet, auch wenn der Kalendertag noch läuft
(§ 25 Abs 2); siehe `berichtigungRechtzeitig`. Die übrigen sieben betreffen nach ihren Schlusserwägungen das Wahlrecht
(`Wahlrecht.lean`); ihre Texte sind nicht ganz gelesen.

## Frühjahr 2020

Die Hemmung durch COVID-19-VwBG (§§ 1, 2, 6) und 1. COVID-19-JuBG (§§ 1, 2) ist nicht gerechnet. Jede Funktion, die ein Datum oder eine Frist prüft, antwortet mit `none`, wenn ihr Anker zwischen dem 1. Februar und dem 30. Juni 2020 liegt (`rechenbarTag`); so fällt keine Frist, die in den Zeitraum
vom 22. März bis 30. April 2020 reicht, in eine Rechnung ohne Hemmung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 14, 24 bis 28, 40, 57a, 66, 67 K-LWKWO 1991 (Fristen, Wählerverzeichnis, Ermittlung, Mandate) | `ktn_berichtigung_grenze`, `ktn_abschluss_fenster`, `ktn_mandate_beispiel`

namespace AustrianLawLean.KtnLWKWO.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnLWKWO.Wahlrecht (gilt fassung2016 fassung2018 mitglieder)

/-- Rechnet das Modell am Tag `t`? Nicht vor 2000 und nicht für Anker vom 1. Februar bis 30. Juni 2020
(Frühjahr 2020, Dateikopf). -/
def rechenbarTag (t : Datum) : Bool :=
  decide (2000 ≤ t.jahr) && !(Datum.le ⟨2020, 2, 1⟩ t && Datum.le t ⟨2020, 6, 30⟩)

/-- Gilt eine Fassung, die am Tag `beginn` in Kraft trat, am Tag `t`, und rechnet das Modell am Tag `t`? -/
def geltend (beginn t : Datum) : Bool := decide (2000 ≤ t.jahr) && rechenbarTag t && Datum.le beginn t

/-- Erster Tag der geltenden Fassung von § 26 (1. September 2025, `LKT40020449`). -/
def fassung2025 : Datum := ⟨2025, 9, 1⟩

/-- § 11 Abs 1 und § 12 Abs 1: Die nach §§ 7 bis 9 zu bestellenden Wahlleiter (§ 11) und die Vorschläge für die Beisitzer (§ 12) liegen spätestens am 14. Tag nach dem Stichtag.
Die Regel gilt seit 1991 unverändert. `some false` gilt vorbehaltlich § 10 Abs 5 (die Landeswahlbehörde kann eine Überschreitung für zulässig
erklären). -/
def vierzehnTageNachStichtag (stichtag tag : Datum) : Option Bool :=
  if !rechenbarTag stichtag then none else some (decide (tag.toTag ≤ stichtag.toTag + 14))

/-- § 14 Abs 1: die erste Sitzung der Wahlbehörden spätestens am 28. Tag nach dem Stichtag (seit 1991 unverändert). -/
def ersteSitzungRechtzeitig (stichtag sitzung : Datum) : Option Bool :=
  if !rechenbarTag stichtag then none else some (decide (sitzung.toTag ≤ stichtag.toTag + 28))

/-- § 24 Abs 1: die Auflage des Wählerverzeichnisses beginnt spätestens am 32. Tag nach dem Stichtag (`none` vor der Fassung von 2016). -/
def auflageRechtzeitig (stichtag auflage : Datum) : Option Bool :=
  if !geltend fassung2016 stichtag then none else some (decide (auflage.toTag ≤ stichtag.toTag + 32))

/-- Ende des Einsichtszeitraums bei einer Auflage am Tag `auflage`: durch zehn Tage, der erste Tag zählt mit (`Auflage + 9`, Lesart). -/
def einsichtsfristEnde (auflage : Datum) : Datum := Datum.plusTage auflage 9

/-- § 25 Abs 2: Berichtigungsanträge müssen noch innerhalb der Einsichtsfrist einlangen. Am letzten Tag (`Auflage + 9`) kommt es
darauf an, ob der Antrag noch in der kundgemachten Einsichtszeit eingelangt ist (`inEinsichtszeit`, nur an diesem Tag gelesen): das
LVwG Kärnten hat einen nach deren Ende eingelangten Antrag als verspätet behandelt (KLVwG-2091/4/2016). Dass ein Einlangen außerhalb
der Einsichtszeit an einem früheren Tag nicht schadet, ist eine Lesart. Vor dem Beginn der Auflage ist `offen` (die Einsicht hat noch
nicht begonnen; Lesart). `none` vor der Fassung von 2016. -/
def berichtigungRechtzeitig (auflage eingang : Datum) (inEinsichtszeit : Wertung) : Option Wertung :=
  if !geltend fassung2016 auflage then none
  else some (if decide (eingang.toTag < auflage.toTag) then .offen
    else if decide (eingang.toTag < auflage.toTag + 9) then .ja
    else if decide (eingang.toTag = auflage.toTag + 9) then inEinsichtszeit else .nein)

/-- § 26 Abs 1 Satz 2: Einwendungen binnen vier Tagen nach Zustellung der Verständigung (Zustellungstag nicht mitgezählt, Lesart).
Vor der Verständigung ist `offen`. `none` vor der Fassung von 2025. -/
def einwendungRechtzeitig (verstaendigung eingang : Datum) : Option Wertung :=
  if !geltend fassung2025 verstaendigung then none
  else some (if decide (eingang.toTag < verstaendigung.toTag) then .offen
    else if decide (eingang.toTag ≤ verstaendigung.toTag + 4) then .ja else .nein)

/-- § 27 Abs 1: die Gemeindewahlbehörde entscheidet binnen sechs Tagen nach Ende des Einsichtszeitraums. Das Ende ist `einsichtsfristEnde`;
die Frist endet am sechsten Tag danach (`Auflage + 15`). `none` vor der Fassung von 2016. -/
def entscheidungsfristBis (auflage : Datum) : Option Datum :=
  if !geltend fassung2016 auflage then none else some (Datum.plusTage (einsichtsfristEnde auflage) 6)

/-- § 28 Abs 1: die Beschwerde binnen zwei Tagen nach Zustellung der Entscheidung (Lesart wie oben). Vor der Zustellung ist `offen`.
`none` vor der Fassung von 2016. -/
def beschwerdeRechtzeitig (zustellung eingang : Datum) : Option Wertung :=
  if !geltend fassung2016 zustellung then none
  else some (if decide (eingang.toTag < zustellung.toTag) then .offen
    else if decide (eingang.toTag ≤ zustellung.toTag + 2) then .ja else .nein)

/-- § 40 Abs 1: die Wahlbehörde schließt die Wahlvorschläge frühestens am 23. und spätestens am 21. Tag vor dem Wahltag ab.
Ergebnis: ob `tag` in diesem Fenster liegt (`none` vor der Fassung von 2016). -/
def abschlussZulaessig (wahltag tag : Datum) : Option Bool :=
  if !geltend fassung2016 wahltag then none
  else some (decide (wahltag.toTag - 23 ≤ tag.toTag) && decide (tag.toTag ≤ wahltag.toTag - 21))

/-- § 57a Abs 1: die Gemeindewahlbehörden amtieren am neunten Tag vor dem Wahltag (vorgezogene Stimmabgabe). `none` vor der Fassung von 2016. -/
def vorgezogeneStimmabgabeTag (wahltag : Datum) : Option Datum :=
  if !geltend fassung2016 wahltag then none else some (Datum.ofTag (wahltag.toTag - 9))

/-- § 67 Satz 1: der Einspruch innerhalb einer Woche nach der Verlautbarung (einspruchsberechtigt ist nur der zustellungsbevollmächtigte Vertreter einer
Partei mit rechtzeitig eingebrachtem Wahlvorschlag, nicht geprüft; Fassung seit 1991; der Verlautbarungstag zählt nicht mit, Lesart).
Vor der Verlautbarung ist `offen`. -/
def anfechtungRechtzeitig (verlautbarung eingang : Datum) : Option Wertung :=
  if !rechenbarTag verlautbarung then none
  else some (if decide (eingang.toTag < verlautbarung.toTag) then .offen
    else if decide (eingang.toTag ≤ verlautbarung.toTag + 7) then .ja else .nein)

/-- § 66 Abs 2 bis 4 mit § 3 (36 Mitglieder): die Mandate je Partei nach den Teilzahlen `s / k` (D’Hondt), über
`LWKammer.Wahlzahl.mandate`. Das äußere `none`: nicht gelesen (Wahltag vor der Fassung von 2018). Das innere `none`: Gleichstand an der Grenze (§ 66 Abs 4: Los des jüngsten Beisitzers, das Modell rechnet das nicht); ebenso bei einer leeren Liste oder lauter Nullstimmen, weil dann keine Grenze entsteht. -/
def mandateAm (wahltag : Datum) (summen : List Nat) : Option (Option (List Nat)) :=
  if !gilt fassung2018 wahltag then none
  else some (LWKammer.Wahlzahl.mandate mitglieder summen)

/-! ## Beispiele und Grenzen -/

theorem ktn_stichtag_fristen_beispiel :
    vierzehnTageNachStichtag ⟨2027, 1, 10⟩ ⟨2027, 1, 24⟩ = some true
    ∧ vierzehnTageNachStichtag ⟨2027, 1, 10⟩ ⟨2027, 1, 25⟩ = some false
    ∧ ersteSitzungRechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 2, 7⟩ = some true
    ∧ ersteSitzungRechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 2, 8⟩ = some false := by decide

theorem ktn_auflage_grenze :
    auflageRechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = some true
    ∧ auflageRechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 2, 12⟩ = some false := by decide

theorem ktn_einsichtsfrist_ende_beispiel : einsichtsfristEnde ⟨2027, 2, 11⟩ = ⟨2027, 2, 20⟩ := by decide +kernel

/-- § 25 Abs 2. Rechtsprechung: Am letzten Tag ist ein nach dem Ende der kundgemachten Einsichtszeit eingelangter Antrag verspätet
(LVwG Kärnten 4. Oktober 2016, ECLI:AT:LVWGKA:2016:KLVwG.2091.4.2016). -/
theorem ktn_berichtigung_grenze :
    berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 20⟩ .ja = some .ja
    ∧ berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 20⟩ .nein = some .nein
    ∧ berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 20⟩ .offen = some .offen
    ∧ berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 19⟩ .nein = some .ja
    ∧ berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 21⟩ .ja = some .nein
    ∧ berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 10⟩ .ja = some .offen := by decide

theorem ktn_entscheidung_frist_beispiel :
    entscheidungsfristBis ⟨2027, 2, 11⟩ = some ⟨2027, 2, 26⟩ := by decide +kernel

theorem ktn_einwendung_grenze :
    einwendungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 15⟩ = some .ja
    ∧ einwendungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 16⟩ = some .nein := by decide

theorem ktn_einwendung_vor_fassung : einwendungRechtzeitig ⟨2025, 8, 1⟩ ⟨2025, 8, 2⟩ = none := by decide

theorem ktn_abschluss_fenster :
    abschlussZulaessig ⟨2027, 4, 25⟩ ⟨2027, 4, 2⟩ = some true
    ∧ abschlussZulaessig ⟨2027, 4, 25⟩ ⟨2027, 4, 4⟩ = some true
    ∧ abschlussZulaessig ⟨2027, 4, 25⟩ ⟨2027, 4, 1⟩ = some false
    ∧ abschlussZulaessig ⟨2027, 4, 25⟩ ⟨2027, 4, 5⟩ = some false := by decide

theorem ktn_vorgezogen_beispiel : vorgezogeneStimmabgabeTag ⟨2027, 4, 25⟩ = some ⟨2027, 4, 16⟩ := by decide +kernel

theorem ktn_anfechtung_grenze :
    anfechtungRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 5, 2⟩ = some .ja
    ∧ anfechtungRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 5, 3⟩ = some .nein := by decide

theorem ktn_mandate_vor_fassung : mandateAm ⟨2018, 11, 30⟩ [1000, 0] = none := by decide

theorem ktn_mandate_beispiel : mandateAm ⟨2027, 4, 25⟩ [1000, 0] = some (some [36, 0]) := by decide

/-- Beispiel: Zustellung am 1. März 2027, Beschwerde bis 3. März rechtzeitig, am 4. März verspätet. -/
example : beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ = some .ja ∧
    beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = some .nein := by decide +kernel

/-- Beispiel: Gleichstand um das letzte Mandat, das Los rechnet das Modell nicht. -/
example : mandateAm ⟨2027, 4, 25⟩ [0, 0] = some none := by decide +kernel

end AustrianLawLean.KtnLWKWO.Fristen
