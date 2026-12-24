import AustrianLawLean.Grundlagen.Datum

/-!
# Schülervertretungengesetz: Landesschülervertretung, Funktionsende und Wahlfristen (§§ 6, 7 und 9 SchVG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 24. Dezember 2026 (Abruf über die Webseite des RIS),
CC BY 4.0. Schülervertretungengesetz – SchVG, BGBl. Nr. 284/1990, Gesetzesnummer `10009722`, zuletzt geändert durch
BGBl. I Nr. 41/2018. Dokumentnummern (NOR) der zitierten Bestimmungen in der Fassung vom 24. Dezember 2026 (RIS „gültig ab“):
§ 6 `NOR40197193` (ab 1. Jänner 2019), § 7 `NOR12122931` (ab 1. September 1990), § 9 `NOR40197177` (ab 1. Jänner 2019),
§ 38 `NOR40204233` (ab 13. Juli 2018).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 6 Abs 1 SchVG:** „Einer Landesschülervertretung gehören mindestens zwölf und höchstens dreißig Mitglieder an, und zwar
  jeweils die gleiche Zahl von Mitgliedern aus folgenden Bereichen […]“
* **§ 7 Abs 2 SchVG:** „Die Funktionsdauer der Mitglieder und der Ersatzmitglieder beträgt grundsätzlich ein Schuljahr. Sie
  beginnt mit dem ersten Tag des der Wahl folgenden Schuljahres.“
* **§ 7 Abs 3 SchVG:** „Die Funktionsdauer eines Mitgliedes und eines Ersatzmitgliedes endet durch Zeitablauf, Rücktritt oder
  Beendigung des Schulbesuches (§ 33 SchUG). Im letztgenannten Fall bei einem Schulwechsel nur, sofern das Mitglied den
  Schulartbereich (§ 6 Abs. 1 Z 1 bis 3) oder den schulbehördlichen Zuständigkeitsbereich wechselt. Das Antreten zur
  Reifeprüfung, Reife- und Befähigungsprüfung, Befähigungs- oder Abschlußprüfung beendet nicht die Funktionsdauer.“
* **§ 9 Abs 1 SchVG:** „Die Wahl der Mitglieder und der Ersatzmitglieder ist von der Wahlkommission (§ 10 Abs. 1) unter
  Bekanntgabe des Wahltages, der Wahlzeit und des Wahlortes spätestens vier Wochen vor dem Wahltag auszuschreiben und den
  Wahlberechtigten (§ 8 Abs. 1 erster Satz) so rechtzeitig bekanntzugeben, daß ihnen die Verständigung spätestens drei Wochen
  vor der Wahl zugestellt werden kann.“
* **§ 9 Abs 2 SchVG (Satz 2):** „Das Wahlverzeichnis ist, gerechnet vom Tag der Wahlausschreibung an, durch mindestens zwei
  Wochen bei der Bildungsdirektion zur Einsicht aufzulegen.“
* **§ 2 Abs 5 SchVG:** „Ausgenommen vom Aufgabenbereich der Schülervertretungen ist die Beratung von Angelegenheiten, die Belange
  der Schüler der Schulen für Berufstätige betreffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim Verwaltungsgerichtshof, Verfassungsgerichtshof und den Landesverwaltungsgerichten mit dem
Suchwort „Schülervertretung“ (Rechtssätze und Entscheidungstexte; Justiz nicht abgefragt). Der einzige Vwgh-Treffer (Ro 2017/15/0012,
18. 12. 2017) betrifft die Umsatzsteuer und erwähnt die Schülervertretung nur im Sachverhalt; die Vfgh-Treffer (V 155/2021,
G 136/2020, G 190/2019) betreffen Schulunterricht und das SchUG, nicht dieses Gesetz; die Landesverwaltungsgerichte: kein Treffer.
Bei dieser Suche gibt es also keine Entscheidung zu diesem Gesetz; das Modul gibt den Wortlaut und die gewählten Lesarten wieder.

## Befunde

* **Die Landesschülervertretung hat nur Zahlen, die sich gleich auf drei Schulartbereiche verteilen lassen (`mitgliederZahlZulaessig`,
  `zulaessige_zahlen`):** Zwölf bis dreißig Mitglieder, und zwar nur durch drei teilbare Zahlen: 12, 15, 18, 21, 24, 27, 30.
  Eine Landesschülervertretung mit 13 Mitgliedern ist nicht zulässig, obwohl sie zwischen zwölf und dreißig liegt; 31 scheitert an der Obergrenze.
* **Die Ausschreibung muss vier Wochen vor dem Wahltag liegen, ohne Verschiebung (`ausschreibung_grenze`):** Für den Wahltag 17. Juni 2027
  ist die Ausschreibung am 20. Mai 2027 (genau 28 Tage vorher) rechtzeitig, am 21. Mai nicht. Ob eine Verschiebung auf einen anderen Tag
  gilt, regelt § 9 Abs 1 nicht; das Modell rechnet ohne Verschiebung und nennt das als Lesart.
* **Die Bekanntgabe muss so früh liegen, dass die Verständigung drei Wochen vor der Wahl zugestellt werden kann (`bekanntgabe_grenze`):**
  Für den 17. Juni 2027 ist die Bekanntgabe am 27. Mai 2027 (21 Tage vorher) noch rechtzeitig, am 28. Mai nicht.
* **Die Auflagefrist hängt an der Zählweise (`auflage_lesarten_verschieden`):** Nach dem Text beginnt die Zwei-Wochen-Frist „gerechnet
  vom Tag der Wahlausschreibung an“. Ob der Tag der Ausschreibung mitzählt, sagt der Wortlaut nicht. Bei Ausschreibung am 20. Mai 2027
  endet die Auflage nach Lesart A (Tag mitgezählt) frühestens am 2. Juni, nach Lesart B frühestens am 3. Juni. Das Modell führt beide
  Lesarten und entscheidet nicht.
* **Von den Gründen des § 7 Abs 3 endet die Funktion nur in einem Fall nicht (`nur_schulwechsel_ohne_bereichswechsel_endet_nicht`):**
  Das Modell führt fünf Gründe auf; nur der Schulwechsel ohne Wechsel des Schulartbereichs oder des Zuständigkeitsbereichs beendet die
  Funktion nicht. Das Antreten zur Reifeprüfung (§ 7 Abs 3 letzter Satz) ist im Modell kein Grund und steht unter „Nicht modelliert“.
* **Die Schulen für Berufstätige sind vom Aufgabenbereich ausgenommen (§ 2 Abs 5 SchVG, Verbindung zu `SchUGBer.Dauer`):** Die
  Schülervertretung berät nicht, was die Schüler der Schulen für Berufstätige betrifft. Der Text sagt nichts darüber, ob die Schüler
  dieser Schulen wählbar oder wahlberechtigt sind; das Modell trifft dazu keine Aussage.

**Annahmen (Lesarten):** (1) „Gleiche Zahl von Mitgliedern“ aus den drei Bereichen (§ 6 Abs 1) heißt, dass die Gesamtzahl durch drei
teilbar ist. (2) „Vier Wochen“ und „drei Wochen“ (§ 9 Abs 1) sind 28 und 21 Kalendertage vor dem Wahltag, ohne Verschiebung auf einen
anderen Tag; ob eine Verschiebung gilt, ist offen. (3) „Zugestellt werden kann“ (§ 9 Abs 1) heißt: die Bekanntgabe liegt spätestens
21 Tage vor der Wahl; Zustellwege und Zustellzeiten sind nicht geprüft. (4) Die Auflagefrist (§ 9 Abs 2) beginnt am Tag der
Ausschreibung; ein anderer Beginn ist nicht geprüft. Ob der Ausschreibungstag mitzählt, ist offen zwischen den beiden Zählweisen
(`Auflagezaehlweise`). (5) Ob ein Ereignis ein „Schulwechsel“ ist, gibt der Aufrufer ein (`Funktionsende`); das Modell leitet es nicht
aus dem Schulbesuch ab. (6) Der Wahltag 17. Juni 2027 ist ein Rechenbeispiel, kein Wahltag, den § 7 Abs 1 als zulässig nachweist.

## Nicht modelliert

* § 4 (Antwortfrist der Bildungsdirektion, vier Wochen; Informationspflichten), § 5 (Bezeichnung), § 8 (Wahlrecht und Wählbarkeit;
  Vertretung im Verhinderungsfall, Tagessprecher an ganzjährigen Berufsschulen), § 9 Abs 3 (Einwendungen gegen das Wahlverzeichnis,
  drei Tage), § 10 (Wahlkommission, Ersatzmitglieder), § 11 bis § 19 (Wählerversammlung, Stimmzettel, Auszählung, Wahlpunkte,
  Anfechtung, Rücktritt).
* § 7 Abs 1 (Wahltag im Zeitraum „von Donnerstag der vorletzten Woche bis Donnerstag der letzten Woche des Unterrichtsjahres“):
  „Woche“ ist im Gesetz nicht bestimmt (Kalenderwoche oder Schulwoche); deshalb keine Berechnung. Das Ende des Unterrichtsjahres ist
  eine Eingabe, die das Modell nicht kennt.
* § 7 Abs 3 letzter Satz (Antritt zur Reifeprüfung beendet die Funktion nicht); § 7 Abs 4 (Nachrücken und Vertretung).
* Die Bundesschülervertretung (§§ 21 bis 24), die Zentrallehranstaltenschülervertretung (§§ 25 bis 28), das Verfahren der
  Schülervertretungen (§§ 29 bis 33, darunter Sitzungen und Beschlussfassung), das Schülerparlament (§ 30a), Sachverständige,
  Ehrenamt und Sachaufwand (§§ 34 bis 36).
* Übergangsbestimmungen und Fassungen vor den genannten Tagen (§ 38 Abs 5 und 6).

## Geltungsbeginn

Die Prüfungen gelten für die Fassung vom 24. Dezember 2026. Nach den Angaben des RIS zur Fassungsgeschichte gilt:
§ 6 seit 1. Jänner 2019 (davor vom 16. September 2017 bis 31. Dezember 2018 und ab 1. September 1990 bis 15. September 2017),
§ 9 seit 1. Jänner 2019 (davor vom 1. Jänner 2014 bis 31. Dezember 2018 und ab 1. September 1990 bis 31. Dezember 2013),
§ 7 unverändert seit 1. September 1990. Die Funktionen `mitgliederZahlZumDatum`, `ausschreibungZumDatum` und `auflageStichtag`
geben für Ereignisse vor dem 1. Jänner 2019 kein Ergebnis aus (`none`); die früheren Fassungen sind nicht geprüft.
-/
-- Modultabelle: §§ 6, 7, 9 SchVG (Landesschülervertretung, Wahlfristen, Funktionsende) | `zulaessige_zahlen`, `ausschreibung_grenze`, `nur_schulwechsel_ohne_bereichswechsel_endet_nicht`

namespace AustrianLawLean.SchVG.Landesvertretung

open AustrianLawLean.Grundlagen

/-! ## Zusammensetzung (§ 6 Abs 1 SchVG) -/

/-- § 6 Abs 1 Satz 1: mindestens zwölf und höchstens dreißig Mitglieder, „jeweils die gleiche Zahl“ aus den drei
    Schulartbereichen (Z 1 bis 3). Lesart: gleiche Zahl je Bereich, also ist die Gesamtzahl durch drei teilbar. -/
def mitgliederZahlZulaessig (n : Nat) : Bool :=
  decide (12 ≤ n) && decide (n ≤ 30) && n % 3 == 0

/-- Fassungsgrenze: § 6 und § 9 gelten in der heutigen Fassung ab dem 1. Jänner 2019 (RIS „gültig ab 01.01.2019“).
    Vor diesem Tag gibt es kein Ergebnis; die früheren Fassungen sind hier nicht geprüft. -/
def ab2019 (ereignis : Datum) (ergebnis : Bool) : Option Bool :=
  if Datum.le ⟨2019, 1, 1⟩ ereignis then some ergebnis else none

/-- Zusammensetzung nach dem Stichtag der Fassung (Tag der Wahl oder der Festlegung der Zahl). -/
def mitgliederZahlZumDatum (ereignis : Datum) (n : Nat) : Option Bool :=
  ab2019 ereignis (mitgliederZahlZulaessig n)

/-- Die zulässigen Zahlen unter 40 sind genau 12, 15, 18, 21, 24, 27 und 30. -/
theorem zulaessige_zahlen :
    (List.range 40).filter mitgliederZahlZulaessig = [12, 15, 18, 21, 24, 27, 30] := by
  decide

/-- Grenzen: 12 und 30 sind zulässig, 9 und 33 nicht. -/
theorem mitglieder_grenzen :
    mitgliederZahlZulaessig 12 = true ∧ mitgliederZahlZulaessig 30 = true ∧
      mitgliederZahlZulaessig 9 = false ∧ mitgliederZahlZulaessig 33 = false := by
  decide

/-- Innerhalb der Grenzen fällt eine Zahl ohne gleiche Aufteilung heraus (13 und 31 sind nicht zulässig; 31 liegt über der Grenze). -/
theorem mitglieder_drittel :
    mitgliederZahlZulaessig 13 = false ∧ mitgliederZahlZulaessig 31 = false := by
  decide

/-! ## Wahlausschreibung und Bekanntgabe (§ 9 Abs 1 SchVG) -/

/-- § 9 Abs 1 erster Teil: die Ausschreibung „spätestens vier Wochen vor dem Wahltag“. Eine Ausschreibung am Tag
    `ausschreibung` ist rechtzeitig, wenn sie höchstens 28 Tage vor dem Wahltag liegt; ohne Verschiebung auf einen anderen Tag. -/
def ausschreibungRechtzeitig (wahltag ausschreibung : Datum) : Bool :=
  Datum.le (Datum.plusTage ausschreibung 28) wahltag

/-- § 9 Abs 1 zweiter Teil: die Bekanntgabe muss so rechtzeitig erfolgen, dass die Verständigung „spätestens drei Wochen
    vor der Wahl“ zugestellt werden kann. Lesart: die Bekanntgabe liegt höchstens 21 Tage vor dem Wahltag. -/
def bekanntgabeRechtzeitig (wahltag bekanntgabe : Datum) : Bool :=
  Datum.le (Datum.plusTage bekanntgabe 21) wahltag

/-- Ausschreibung nach dem Stichtag der Fassung von § 9 Abs 1 (ab 1. Jänner 2019). -/
def ausschreibungZumDatum (wahltag ausschreibung : Datum) : Option Bool :=
  ab2019 ausschreibung (ausschreibungRechtzeitig wahltag ausschreibung)

/-- Der Wahltag 17. Juni 2027 (ein Donnerstag) als Rechenbeispiel, kein nachgewiesener Wahltag. -/
def beispielWahltag : Datum := ⟨2027, 6, 17⟩

/-- Grenze der Ausschreibung: am 20. Mai 2027 (28 Tage vorher) rechtzeitig, am 21. Mai nicht mehr. -/
theorem ausschreibung_grenze :
    ausschreibungRechtzeitig beispielWahltag ⟨2027, 5, 20⟩ = true ∧
      ausschreibungRechtzeitig beispielWahltag ⟨2027, 5, 21⟩ = false := by
  decide +kernel

/-- Grenze der Bekanntgabe: am 27. Mai 2027 (21 Tage vorher) noch möglich, am 28. Mai nicht mehr. -/
theorem bekanntgabe_grenze :
    bekanntgabeRechtzeitig beispielWahltag ⟨2027, 5, 27⟩ = true ∧
      bekanntgabeRechtzeitig beispielWahltag ⟨2027, 5, 28⟩ = false := by
  decide +kernel

/-! ## Auflage des Wahlverzeichnisses (§ 9 Abs 2 Satz 2 SchVG) -/

/-- Zählweise der Auflagefrist „gerechnet vom Tag der Wahlausschreibung an, durch mindestens zwei Wochen“.
    Lesart A: der Tag der Ausschreibung zählt mit, die Auflage endet frühestens am Tag + 13.
    Lesart B: der Tag der Ausschreibung zählt nicht mit, die Auflage endet frühestens am Tag + 14.
    Der Wortlaut entscheidet das nicht; das Modell führt beide Lesarten. -/
inductive Auflagezaehlweise where
  | ausschreibungstagMitgezaehlt
  | ausschreibungstagNichtMitgezaehlt
  deriving DecidableEq, Repr

/-- Die Auflage, die am Tag der Ausschreibung beginnt (Annahme 4), endet nach der gewählten Zählweise frühestens an `auflageEnde`
    zwei Wochen später. Andere Beginntage prüft die Funktion nicht. -/
def auflageMindestens2Wochen (z : Auflagezaehlweise) (ausschreibung auflageEnde : Datum) : Bool :=
  match z with
  | .ausschreibungstagMitgezaehlt => Datum.le (Datum.plusTage ausschreibung 13) auflageEnde
  | .ausschreibungstagNichtMitgezaehlt => Datum.le (Datum.plusTage ausschreibung 14) auflageEnde

/-- Stichtag der Fassung von § 9 Abs 2 (ab 1. Jänner 2019): vor diesem Tag gibt es kein Ergebnis (`none`). -/
def auflageStichtag (z : Auflagezaehlweise) (ausschreibung auflageEnde : Datum) : Option Bool :=
  ab2019 ausschreibung (auflageMindestens2Wochen z ausschreibung auflageEnde)

/-- Beispiel: Ausschreibung am 20. Mai 2027. Lesart A verlangt das Ende am 2. Juni (Tag + 13), Lesart B am 3. Juni (Tag + 14).
    Am 1. Juni (Tag + 12) reicht keine der beiden Zählweisen. -/
theorem auflage_lesarten_verschieden :
    auflageMindestens2Wochen .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 1⟩ = false ∧
      auflageMindestens2Wochen .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = true ∧
      auflageMindestens2Wochen .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = false ∧
      auflageMindestens2Wochen .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 3⟩ = true := by
  decide +kernel

/-- Vor dem 1. Jänner 2019 kein Ergebnis, danach das Ergebnis der gewählten Zählweise. -/
theorem auflage_stichtag_beispiel :
    auflageStichtag .ausschreibungstagMitgezaehlt ⟨2018, 12, 1⟩ ⟨2018, 12, 20⟩ = none ∧
      auflageStichtag .ausschreibungstagMitgezaehlt ⟨2019, 1, 1⟩ ⟨2019, 1, 15⟩ = some true := by
  decide +kernel

/-- Die Stichtage ziehen durch: vor dem 1. Jänner 2019 gibt es für die Zusammensetzung und die Ausschreibung kein Ergebnis. -/
theorem stichtag_vor_2019 :
    mitgliederZahlZumDatum ⟨2018, 12, 31⟩ 12 = none ∧ mitgliederZahlZumDatum ⟨2019, 1, 1⟩ 12 = some true ∧
      ausschreibungZumDatum beispielWahltag ⟨2018, 12, 31⟩ = none := by
  decide +kernel

/-! ## Funktionsende (§ 7 Abs 3 SchVG) -/

/-- Gründe, aus denen die Funktionsdauer eines Mitglieds endet (§ 7 Abs 3 Sätze 1 und 2). Das Antreten zur Reifeprüfung
    ist nicht aufgeführt, weil es die Funktion nach dem Wortlaut nie beendet. Der Schulwechsel ist eine Eingabe
    (`schulwechselOhneBereichswechsel` oder `schulwechselMitBereichswechsel`). -/
inductive Funktionsende where
  | zeitablauf
  | ruecktritt
  | beendigungDesSchulbesuches
  | schulwechselOhneBereichswechsel
  | schulwechselMitBereichswechsel
  deriving DecidableEq, Repr

/-- Ob die Funktion mit diesem Grund endet. Nur ein Schulwechsel ohne Wechsel des Schulartbereichs oder des
    Zuständigkeitsbereichs beendet sie nicht (§ 7 Abs 3: „Im letztgenannten Fall bei einem Schulwechsel nur, sofern …“). -/
def endetFunktion : Funktionsende → Bool
  | .zeitablauf => true
  | .ruecktritt => true
  | .beendigungDesSchulbesuches => true
  | .schulwechselOhneBereichswechsel => false
  | .schulwechselMitBereichswechsel => true

/-- Der einzige der fünf Gründe, der die Funktion nicht beendet, ist der Schulwechsel ohne Bereichs- oder Zuständigkeitswechsel. -/
theorem nur_schulwechsel_ohne_bereichswechsel_endet_nicht (g : Funktionsende)
    (h : endetFunktion g = false) : g = .schulwechselOhneBereichswechsel := by
  cases g <;> simp_all [endetFunktion]

/-- Beispiele: Rücktritt beendet die Funktion, ein Schulwechsel mit Wechsel des Zuständigkeitsbereichs ebenfalls. -/
theorem beispiel_ruecktritt_und_wechsel :
    endetFunktion .ruecktritt = true ∧ endetFunktion .schulwechselMitBereichswechsel = true := by
  decide

end AustrianLawLean.SchVG.Landesvertretung
