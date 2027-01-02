import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkische Fischereiaufseherkurse und Fortbildungskurse (Gesetzesnummer 20001187)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001187, Stand 2. Januar 2027 (abgerufen am 1. Januar 2027).
Dokumentnummern: § 1 (`LST40017537`), § 2 (`LST40034314`), § 3 (`LST40017539`), § 4 (`LST40017540`), § 5 (`LST40034315`),
§ 6 (`LST40017542`), § 7 (`LST40017543`), § 8 (`LST40034316`), § 9 (`LST40017545`), § 9a (`LST40034317`).
Frühere Fassungen vom 25. September 2014 bis 31. Mai 2025 (LGBl. Nr. 104/2014): von § 8 die Dokumentnummer `LST40017544`,
von § 5 die Dokumentnummer `LST40017541`. Inkrafttreten der Verordnung: 25. September 2014 (§ 9).

Die Novelle LGBl. Nr. 29/2025 ändert nach § 9a Abs 3 § 2 Abs 1, § 5 und § 8 mit Wirkung vom 1. Juni 2025. Der
Abschlusstest (§ 5 Abs 1) und die neuen Beträge (§ 8) gelten also erst ab diesem Tag. Die geänderten Vorschriften gelten für Kurse, deren Teilnahme oder Test ab diesem Tag liegt
(**Lesart**: maßgeblich ist der Tag des Kurses bzw. des Tests, nicht der Tag der Anmeldung).

Zitate (wörtlich):
* **§ 3 Abs 2:** „Die Dauer des Fischereiaufseherkurses darf acht Stunden, die auch in Modulen absolviert werden können, nicht unterschreiten.“
* **§ 5 Abs 1:** „Der Fischereiaufseherkurs ist mit einem Single-Choice-Test abzuschließen, welcher 20 Fragen aus den in § 4 genannten
  Themengebieten umfasst. Ein positiver Test liegt bei der richtigen Beantwortung von mindestens 16 Fragen vor. Ein negativer Test
  kann ohne Kurswiederholung innerhalb von zwei Monaten einmal wiederholt werden.“
* **§ 6 Abs 2:** „Die Dauer des Fortbildungskurses darf vier Stunden, die auch in Modulen absolviert werden können, nicht unterschreiten.“
* **§ 8:** „Der Kostenbeitrag einschließlich der Kursunterlagen für den Fischereiaufseherkurs darf höchstens 160 Euro, der
  Kostenbeitrag für den Fortbildungskurs einschließlich der Kursunterlagen darf höchstens 100 Euro betragen. Eine Kursteilnahme
  ist erst nach Bezahlung des Kursbeitrages zulässig. Erscheint ein geladener Teilnehmer trotz Bezahlung nicht zum
  Fischereiaufseherkurs oder Fortbildungskurs, hat dieser nur Anspruch auf Rückerstattung der Hälfte des bezahlten Kursbeitrages.“
* **§ 8 in der Fassung bis 31. Mai 2025:** „… darf höchstens 140 Euro, … darf höchstens 80 Euro betragen.“ (gleicher Satzbau)

## Geltungsbeginn

Inkrafttreten am 25. September 2014 (§ 9). Novelle LGBl. Nr. 29/2025 ab 1. Juni 2025 für § 2 Abs 1, § 5 und § 8 (§ 9a Abs 3). Die
Übergangsregeln § 9a Abs 1 und 2 betreffen § 8a, der nicht in Kraft ist. Covid: Fristen im März bis April 2020 werden hier nicht
berührt; die Wiederholungsfrist des § 5 liegt ab 2025. Vor dem 25. September 2014 geben `hoechstbetragCent` und `kostenbeitragZulaessig` `none`, vor dem 1. Juni 2025 auch `testErgebnis` und
`wiederholungOhneKurs`; Dauer, Rückerstattung und Teilnahme prüfen kein Datum und setzen die Geltung voraus.

## Annahmen

* Dauer: die Summe aller Module eines Kurses in Minuten (ganze Stunden sind ein Sonderfall). Die Module müssen zum selben Kurs gehören.
* Wiederholung (§ 5 Abs 1 Satz 3): Die Frist „innerhalb von zwei Monaten“ endet zwei Monate nach dem Tag des negativen Tests
  (`Datum.plusMonate`). Fällt der Tag des Tests auf einen Tag, den der Zielmonat nicht hat (31. eines Monats), gilt das Monatsende;
  das Ende mit demselben Tag ist die andere Lesart. Zwischen beiden ist das Ergebnis `offen`.
  Das Fristende rechnet `Grundlagen/Fristende` (Art 5 EuFrÜb als Lesart für eine Frist der Verordnung; Feiertage aus dem Kalender
  `argKalender`). Wo die Verschiebung offen ist, ist das Ergebnis `offen`.
* Der Höchstbetrag gilt für den Kostenbeitrag einschließlich der Kursunterlagen, in ganzen Cent.
* Rückerstattung: die Hälfte des bezahlten Betrags. Bei ungeradem Cent-Betrag schweigt der Text; das Ergebnis ist dann `none`.
* Der Test gilt nur für den Fischereiaufseherkurs (§ 5 Abs 1), nicht für den Fortbildungskurs.

## Befunde

* **Die Mindestdauer gilt für die Summe aller Module eines Kurses (`stmkfischkursv_dauer_grenze`).** „Die auch in Modulen absolviert werden
  können“ stellt die Summe aller Module auf die Mindestdauer.
* **Ab 1. Juni 2025 steigt der Höchstbetrag um je 20 Euro (Aufseher- und Fortbildungskurs) (`stmkfischkursv_kostenbeitrag_stichtag`).**
  Frühere Beträge stehen nur in der früheren Fassung von § 8, nicht in der geltenden.
* **Der Abschlusstest gilt erst ab 1. Juni 2025 (`stmkfischkursv_test_grenze`).** Vor diesem Tag gibt es in der Verordnung keinen Test; `none`.
* **Eine zweite Wiederholung ohne Kurs gibt es nicht (`zweite_wiederholung_nein`).**
* **Die Rückerstattung ist genau die Hälfte, nie mehr (`rueckerstattung_haelfte`).**

## Nicht modelliert

* § 1 (Gegenstand): Überschrift und Aufzählung der Regelungsgegenstände.
* § 2 Abs 1 (Anmeldung beim Landesfischereiverband, Kurseinladung spätestens zwei Wochen vor Kursbeginn): die Fassung vor dem 1. Juni 2025
  ist nicht gelesen, daher keine Frist im Modell. Die Frist selbst ist ein Satz des Textes, aber sie hängt an der Fassung.
* § 2 Abs 2 (Identitätsnachweis zu Kursbeginn), § 5 Abs 2 (Ausstellung der Kursbescheinigung nach einem positiven Test: Pflicht, nicht als Funktion modelliert) und § 7 (Inhalt der Kursbescheinigung): Angabenlisten ohne Rechtsfolge.
* § 3 Abs 1 (Bestellung geeigneter Vortragender) und § 6 Abs 1 (gilt entsprechend): keine Rechtsfolge, die man rechnen könnte.
* § 4 (Inhalte des Fischereiaufseherkurses, sieben Punkte) und § 6 Abs 3 (Inhalte des Fortbildungskurses): **Katalog** im Sinne des
  Regelungsgehalts (was zu vermitteln ist), nicht Lean-Logik.
* § 8a (in den Fassungen vom 1. Mai bis 31. Dezember 2020 und vom 19. Dezember 2020 bis 31. Oktober 2021): nicht in Kraft, also
  ohne Text im Modell.
* § 9a Abs 1 und 2: Übergangsregeln für die Fassungen 2020 und 2021 (nicht in Kraft, siehe § 8a).

## Nebenvorschriften (nicht modelliert)

* Steiermärkisches Fischereigesetz 2000 (20000870): die Grundlage der Verordnung (§ 8 Abs 4). Gelesen ist nur § 8: Den Nachweis kann auch eine einschlägige
  Berufsausbildung oder eine gleichwertige Ausbildung erbringen (Abs 2 Z 2), und die Bestellung erlischt, wenn nicht alle fünf Jahre eine
  Bescheinigung über einen Fortbildungskurs vorgelegt wird (Abs 3). Nicht modelliert; das Modell folgt nur dem Wortlaut der Verordnung.
* Fachausbildungs- und Fortbildungskurse für sachverständige Fischereiberechtigte (20001885) und Schulungskurse für
  Fischereiberechtigte (20001884): eigene Verordnungen für andere Personen, nicht gelesen.

## Geltungsbereich und Fassungen

Welche Funktion den Tag prüft, steht unter „Geltungsbeginn“.

## Fragen: siehe `AustrianLawLean/Fragen/AufsichtsorganeKurse.lean`.
-/

namespace AustrianLawLean.StmkFischKursV.Kurs

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

-- Modultabelle: § 3 Abs 2, § 5 Abs 1, § 6 Abs 2, § 8 Steiermark Fischereiaufseherkurse (Gesetzesnummer 20001187, Novelle 29/2025) | `stmkfischkursv_dauer_grenze`, `stmkfischkursv_test_grenze`, `stmkfischkursv_kostenbeitrag_stichtag`

/-- Inkrafttreten der Verordnung (§ 9): der Tag nach der Kundmachung, der 25. September 2014.
    @key 20001187/p9 -/
def inkraft : Datum := ⟨2014, 9, 25⟩

/-- Beginn der Novelle LGBl. Nr. 29/2025 für § 2 Abs 1, § 5 und § 8 (§ 9a Abs 3): 1. Juni 2025.
    @key 20001187/p9a/abs3 -/
def novelle2025 : Datum := ⟨2025, 6, 1⟩

/-- Die beiden Kursarten der Verordnung.
    @nicht-modelliert 20001187/p1: Gegenstand der Verordnung, Überschrift und Aufzählung.
    @nicht-modelliert 20001187/p2: Anmeldung und Einladung zwei Wochen vor Kursbeginn; die Fassung vor dem 1. Juni 2025 ist nicht gelesen.
    @nicht-modelliert 20001187/p2/abs2: Identitätsnachweis zu Kursbeginn, ohne Rechtsfolge.
    @nicht-modelliert 20001187/p3@LST40017539/abs1: Bestellung der Vortragenden, formlos.
    @nicht-modelliert 20001187/p4@LST40017540: Katalog der Inhalte des Fischereiaufseherkurses (Lehrstoff, kein Rechenwert).
    @nicht-modelliert 20001187/p5/abs2: Ausstellungspflicht nach positivem Test, nicht als Funktion modelliert.
    @nicht-modelliert 20001187/p6@LST40017542/abs1: Anmeldung und Durchführung wie in § 2 und § 3 Abs 1.
    @nicht-modelliert 20001187/p6@LST40017542/abs3: Katalog der Inhalte des Fortbildungskurses.
    @nicht-modelliert 20001187/p7@LST40017543: Angaben der Kursbescheinigung des Fortbildungskurses, ohne Rechtsfolge.
    @nicht-modelliert 20001187/p9a/abs1: Übergangsregel der Fassung 2020 (§ 8a, nicht in Kraft).
    @nicht-modelliert 20001187/p9a/abs2: Übergangsregel der Fassung 2021 (§ 8a, nicht in Kraft). -/
inductive Kursart where
  /-- Fischereiaufseherkurs (§ 3, § 4, § 5, § 8). -/
  | aufseher
  /-- Fortbildungskurs (§ 6, § 7, § 8). -/
  | fortbildung
  deriving DecidableEq, Repr

/-- § 3 Abs 2 (Fischereiaufseherkurs: 8 Stunden) und § 6 Abs 2 (Fortbildungskurs: 4 Stunden): Die Minuten aller Module eines Kurses
    dürfen die Mindestdauer nicht unterschreiten. Die Fassung ist seit dem Inkrafttreten dieselbe (Novellenliste § 9a).
    @key 20001187/p3@LST40017539/abs2
    @key 20001187/p6@LST40017542/abs2 -/
def dauerZulaessig (kursart : Kursart) (minuten : Nat) : Bool :=
  match kursart with
  | .aufseher => decide (480 ≤ minuten)
  | .fortbildung => decide (240 ≤ minuten)

/-- § 5 Abs 1 Sätze 1 und 2 in der Fassung LGBl. Nr. 29/2025 (ab 1. Juni 2025): 20 Fragen, positiv ab 16 richtigen Antworten.
    Vor diesem Tag gibt es keinen Abschlusstest: `none`. Mehr als 20 richtige Antworten sind keine mögliche Eingabe: `none`.
    @key 20001187/p5/abs1 -/
def testErgebnis (tag : Datum) (richtig : Nat) : Option Bool :=
  if Datum.lt tag novelle2025 then none
  else if 20 < richtig then none
  else some (decide (16 ≤ richtig))

/-- § 5 Abs 1 Satz 3: Ein negativer Test kann ohne Kurswiederholung „innerhalb von zwei Monaten einmal“ wiederholt werden.
    Frist: zwei Monate nach dem Tag des negativen Tests (Annahme, siehe Kopf). `bisher` zählt die Wiederholungen ohne Kurs, die es
    schon gab. Endet die Frist in einem Monat, der den Tag des Tests nicht hat, ist das Ergebnis `offen` (nie `nein`).
    Für Tests vor dem 1. Juni 2025 und für eine Wiederholung vor dem Test ist das Ergebnis `none`; die Pflicht, den Wiederholungstermin rechtzeitig mitzuteilen (§ 5 Abs 1 Satz 4),
    ist nicht modelliert.
    Das Fristende rechnet `Grundlagen/Fristende` mit Art 5 EuFrÜb (Wochenende und Feiertag verschieben auf den nächsten Werktag)
    als Lesart; wo der Kalender die Verschiebung nicht sicher gibt (Karfreitag), ist das Ergebnis `offen`. Der Zeitpunkt des
    Monatsendes (‚gleicher Tag oder Monatsende‘) liefert die zweite Grenze: Zwischen dem früheren und dem späteren Ende `offen`.
    @key 20001187/p5/abs1 -/
def wiederholungOhneKurs (negativ wieder : Datum) (bisher : Nat) : Option Wertung :=
  let frist := Datum.plusMonate negativ 2
  let frueh := AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht.ende
    AustrianLawLean.Grundlagen.Fristende.argKalender (Datum.toTag frist)
  let spaetTag := Datum.toTag (Datum.plusTage frist (negativ.tag - frist.tag))
  let spaet := AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht.ende
    AustrianLawLean.Grundlagen.Fristende.argKalender spaetTag
  if Datum.lt negativ novelle2025 || Datum.lt wieder negativ then none
  else if 1 ≤ bisher then some nein
  else if Datum.toTag wieder ≤ AustrianLawLean.Grundlagen.Fristende.Ende.frueh frueh then some ja
  else if AustrianLawLean.Grundlagen.Fristende.Ende.spaet spaet < Datum.toTag wieder then some nein
  else some offen

/-- § 8 Satz 1: Höchstbetrag des Kostenbeitrags einschließlich der Kursunterlagen, in Cent.
    Fassung bis 31. Mai 2025 (LGBl. Nr. 104/2014; frühere § 8 `LST40017544`): 140 Euro und 80 Euro.
    Fassung ab 1. Juni 2025 (LGBl. Nr. 29/2025; § 8 `LST40034316`): 160 Euro und 100 Euro.
    Vor dem Inkrafttreten: `none`.
    @key 20001187/p8@LST40034316 -/
def hoechstbetragCent (kursart : Kursart) (tag : Datum) : Option Nat :=
  if Datum.lt tag inkraft then none
  else if Datum.lt tag novelle2025 then
    some (match kursart with
      | .aufseher => 14000
      | .fortbildung => 8000)
  else
    some (match kursart with
      | .aufseher => 16000
      | .fortbildung => 10000)

/-- Der Kostenbeitrag übersteigt den Höchstbetrag des Tages nicht (§ 8 Satz 1). `none`, wenn der Höchstbetrag an dem Tag nicht gilt.
    @key 20001187/p8@LST40034316 -/
def kostenbeitragZulaessig (kursart : Kursart) (tag : Datum) (betragCent : Nat) : Option Bool :=
  (hoechstbetragCent kursart tag).map (fun h => decide (betragCent ≤ h))

/-- § 8 Satz 3: Bei Nichterscheinen trotz Bezahlung hat der Teilnehmer „nur Anspruch auf Rückerstattung der Hälfte des bezahlten
    Kursbeitrages“. Vorausgesetzt sind geladen, bezahlt und nicht erschienen; die Funktion rechnet nur den Betrag. Bei ungeradem Cent-Betrag schweigt der Text über die Rundung: `none`.
    @key 20001187/p8@LST40034316 -/
def rueckerstattungCent (bezahltCent : Nat) : Option Nat :=
  if bezahltCent % 2 = 0 then some (bezahltCent / 2) else none

/-- § 8 Satz 2 („Eine Kursteilnahme ist erst nach Bezahlung des Kursbeitrages zulässig.“): Die Zahlung muss am Tag der Teilnahme oder
    früher erfolgt sein (**Lesart**: die Uhrzeit ist nicht erfasst). Ohne Zahlung keine Teilnahme.
    @key 20001187/p8@LST40034316 -/
def teilnahmeZulaessig (bezahltAm : Option Datum) (teilnahme : Datum) : Bool :=
  match bezahltAm with
  | none => false
  | some b => Datum.le b teilnahme

/-- Ausgewiesen (entfaltet `dauerZulaessig`): Die Mindestdauer gilt für Kurse mit Modulen: 479 Minuten sind zu kurz, 480 genügen (§ 3 Abs 2). -/
theorem stmkfischkursv_dauer_grenze :
    dauerZulaessig .aufseher 479 = false ∧ dauerZulaessig .aufseher 480 = true ∧
    dauerZulaessig .fortbildung 239 = false ∧ dauerZulaessig .fortbildung 240 = true := by
  decide +kernel

/-- Die Beispiele: Ein Test mit 15 richtigen Antworten ist negativ, einer mit 16 positiv; ab 21 richtigen gibt es keine mögliche
    Eingabe. Vor dem 1. Juni 2025 gibt es keinen Test. -/
theorem stmkfischkursv_test_grenze :
    testErgebnis ⟨2025, 6, 1⟩ 15 = some false ∧ testErgebnis ⟨2025, 6, 1⟩ 16 = some true ∧
    testErgebnis ⟨2025, 6, 1⟩ 20 = some true ∧ testErgebnis ⟨2025, 6, 1⟩ 21 = none ∧
    testErgebnis ⟨2025, 5, 31⟩ 20 = none := by
  decide +kernel

/-- Der Höchstbetrag wechselt am 1. Juni 2025 (§ 8 in zwei Fassungen). Beispiel: 160 Euro ist am 31. Mai 2025 zu viel, am 1. Juni
    2025 zulässig; 140 Euro ist am 31. Mai 2025 zulässig. Vor dem Inkrafttreten (25. September 2014) gibt es keinen Höchstbetrag. -/
theorem stmkfischkursv_kostenbeitrag_stichtag :
    hoechstbetragCent .aufseher ⟨2025, 5, 31⟩ = some 14000 ∧ hoechstbetragCent .aufseher ⟨2025, 6, 1⟩ = some 16000 ∧
    kostenbeitragZulaessig .aufseher ⟨2025, 5, 31⟩ 16000 = some false ∧
    kostenbeitragZulaessig .aufseher ⟨2025, 6, 1⟩ 16000 = some true ∧
    hoechstbetragCent .fortbildung ⟨2014, 9, 24⟩ = none ∧
    hoechstbetragCent .fortbildung ⟨2025, 5, 31⟩ = some 8000 ∧ hoechstbetragCent .fortbildung ⟨2025, 6, 1⟩ = some 10000 := by
  decide +kernel

/-- Die Hälfte ist genau die Rückerstattung: das Ergebnis ist nie mehr als die Hälfte, und es ist genau die Hälfte, wo es eine gibt
    (§ 8 Satz 3). Bei 16 000 Cent (160 Euro) sind es 8 000 Cent; bei 16 001 Cent schweigt der Text. -/
theorem rueckerstattung_haelfte (b r : Nat) (h : rueckerstattungCent b = some r) : 2 * r = b := by
  unfold rueckerstattungCent at h
  split at h
  · have := Option.some.inj h
    omega
  · simp at h

example : 2 * 8000 = 16000 := rueckerstattung_haelfte 16000 8000 (by decide)

/-- Ein zweites Mal ohne Kurs gibt es nie (§ 5 Abs 1 Satz 3: „einmal“). -/
theorem zweite_wiederholung_nein (negativ wieder : Datum) (bisher : Nat) (h : 1 ≤ bisher)
    (hn : Datum.lt negativ novelle2025 = false) (hw : Datum.lt wieder negativ = false) :
    wiederholungOhneKurs negativ wieder bisher = some nein := by
  simp [wiederholungOhneKurs, h, hn, hw]

example : wiederholungOhneKurs ⟨2025, 10, 1⟩ ⟨2025, 11, 1⟩ 1 = some nein :=
  zweite_wiederholung_nein _ _ _ (by decide) (by decide +kernel) (by decide +kernel)
example : wiederholungOhneKurs ⟨2020, 10, 1⟩ ⟨2020, 11, 1⟩ 0 = none := by decide +kernel
example : wiederholungOhneKurs ⟨2025, 10, 1⟩ ⟨2025, 9, 30⟩ 0 = none := by decide +kernel
example : rueckerstattungCent 16000 = some 8000 := by decide
example : rueckerstattungCent 16001 = none := by decide

/-- Beispiele zur Frist: zwei Monate nach dem 1. Oktober 2025 endet die Frist am 1. Dezember 2025 (Montag); der 2. Dezember ist
    `nein`. Am 31. Dezember 2025 endet der Februar 2026 ohne den 31.: das Monatsende ist Samstag, der 28. Februar 2026; die Frist
    verschiebt sich auf Montag, den 2. März 2026 (Lesart Art 5 EuFrÜb). Am 1. März 2026 ist es `ja`; am 3. März 2026 `offen` (gleicher
    Tag), am 4. März 2026 `nein`. -/
theorem stmkfischkursv_wiederholung_beispiele :
    wiederholungOhneKurs ⟨2025, 10, 1⟩ ⟨2025, 12, 1⟩ 0 = some ja ∧
    wiederholungOhneKurs ⟨2025, 10, 1⟩ ⟨2025, 12, 2⟩ 0 = some nein ∧
    wiederholungOhneKurs ⟨2025, 10, 1⟩ ⟨2025, 12, 9⟩ 0 = some nein ∧
    wiederholungOhneKurs ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩ 0 = some ja ∧
    wiederholungOhneKurs ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩ 0 = some ja ∧
    wiederholungOhneKurs ⟨2025, 12, 31⟩ ⟨2026, 3, 3⟩ 0 = some offen ∧
    wiederholungOhneKurs ⟨2025, 12, 31⟩ ⟨2026, 3, 4⟩ 0 = some nein ∧
    wiederholungOhneKurs ⟨2025, 10, 1⟩ ⟨2025, 11, 1⟩ 1 = some nein := by
  decide +kernel

/-- Teilnahme nur nach Zahlung: ohne Zahlung nie, mit Zahlung am Tag der Teilnahme zulässig (Lesart). -/
theorem stmkfischkursv_teilnahme_beispiele :
    teilnahmeZulaessig none ⟨2026, 1, 5⟩ = false ∧
    teilnahmeZulaessig (some ⟨2026, 1, 5⟩) ⟨2026, 1, 5⟩ = true ∧
    teilnahmeZulaessig (some ⟨2026, 1, 6⟩) ⟨2026, 1, 5⟩ = false := by
  decide +kernel

end AustrianLawLean.StmkFischKursV.Kurs
