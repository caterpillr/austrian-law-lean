import AustrianLawLean.Grundlagen.Fristende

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim Verwaltungsgerichtshof, Verfassungsgerichtshof und den Landesverwaltungsgerichten mit den
Suchwörtern „Schülervertretung“ (Rechtssätze und Entscheidungstexte) und „Landesschülervertretung“, beim Bundesverwaltungsgericht
mit „Landesschülervertretung“ (Entscheidungstexte, vier Treffer). Die Justiz wurde nicht abgefragt. Der einzige VwGH-Treffer zu
‚Schülervertretung‘ (Ro 2017/15/0012, 18. 12. 2017) betrifft die Umsatzsteuer, der zu ‚Landesschülervertretung‘ (2004/12/0026)
die Bestellung einer Leitung im Landesschulrat; die VfGH-Treffer (V 155/2021, G 136/2020, G 190/2019) betreffen Schulunterricht
und das SchUG; bei den Landesverwaltungsgerichten kein Treffer.

* BVwG 2. 2. 2021, W224 2234587-1, ECLI:AT:BVWG:2021:W224.2234587.1.00: Die Beschwerde gegen die Abweisung einer Anfechtung der Wahl
  zur Landesschülervertretung 2020 (§ 18) wurde abgewiesen; Bestimmungen über das Wahlverfahren waren nicht verletzt.
* BVwG 28. 1. 2015, W128 2012404-1, ECLI:AT:BVWG:2015:W128.2012404.1.00, und W128 2012478-1, ECLI:AT:BVWG:2015:W128.2012478.1.00: Beschwerden
  einzelner gewählter Mitglieder gegen die Aufhebung einer Wahl wurden zurückgewiesen; im Anfechtungsverfahren nach § 18 haben sie keine
  Parteistellung.
* BVwG 4. 7. 2014, W129 2009011-1, ECLI:AT:BVWG:2014:W129.2009011.1.00: Verfahren über eine Berichtigung des Wahlverzeichnisses nach
  Zurückziehung der Beschwerde eingestellt.

In den gelesenen Entscheidungen wird keine der hier gerechneten Regeln (§§ 6, 7, 9) ausgelegt; das Modul gibt den Wortlaut und die
gewählten Lesarten wieder.

## Befunde

* **Die Landesschülervertretung hat nur Zahlen, die sich gleich auf drei Schulartbereiche verteilen lassen (`mitgliederZahlZulaessig`,
  `zulaessige_zahlen`):** Zwölf bis dreißig Mitglieder, und zwar nur durch drei teilbare Zahlen: 12, 15, 18, 21, 24, 27, 30.
  Eine Landesschülervertretung mit 13 Mitgliedern ist nicht zulässig, obwohl sie zwischen zwölf und dreißig liegt; 31 scheitert an der Obergrenze.
* **Zurückgerechnete Wahltermine können an einem Feiertag offen sein (`schvg_verstaendigung_grenze`):** Für den Wahltag 17. Juni 2027 fällt
  der 21. Tag davor auf Fronleichnam (27. Mai 2027). Zustellbar am 26. Mai ist rechtzeitig, am 28. Mai zu spät; der 27. Mai
  ist offen. Für die Ausschreibung ist der 28. Tag davor (20. Mai) ein Werktag (`ausschreibung_grenze`). Fällt der rechnerische Tag
  auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist zwischen dem letzten freien Werktag davor und diesem Tag offen
  (`ausschreibung_wochenende`).
* **Maßgeblich ist die mögliche Zustellung, nicht das Abschicken (`verstaendigungRechtzeitig`):** § 9 Abs 1 verlangt, dass die
  Verständigung drei Wochen vor der Wahl zugestellt werden kann.
* **Die Auflagefrist hängt an der Zählweise (`auflage_lesarten_verschieden`):** Nach dem Text beginnt die Zwei-Wochen-Frist „gerechnet
  vom Tag der Wahlausschreibung an“. Ob der Tag der Ausschreibung mitzählt, sagt der Wortlaut nicht. Bei Ausschreibung am 20. Mai 2027
  reicht nach Lesart A (Tag mitgezählt) ein Ende am 2. Juni, nach Lesart B erst eines am 3. Juni. Das Modell führt beide Lesarten und
  entscheidet nicht.
* **Die Auflage muss auch an den Schulen lang genug sein (`auflage_schule_zu_kurz`):** Nach § 9 Abs 2 Satz 3 legen auch alle Schulen der
  drei Bereiche das Wahlverzeichnis durch denselben Zeitraum auf.

**Annahmen (Lesarten):** (1) „Gleiche Zahl von Mitgliedern“ aus den drei Bereichen (§ 6 Abs 1) heißt, dass die Gesamtzahl durch drei
teilbar ist. (2) „Vier Wochen“ und „drei Wochen“ (§ 9 Abs 1) sind 28 und 21 Kalendertage vor dem Wahltag. Kein gefundener Text sagt,
ob ein zurückgerechneter Termin an einem freien Tag vorrückt; Ausschreiben, Verständigen und Auflegen sind Handlungen der
Wahlkommission bzw. Behörde ohne eigene Verschiebungsregel. Das Modell nimmt deshalb für alle drei Fristen den weitesten Rahmen der
freien Tage (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember, wie § 33 Abs 2 AVG) und lässt den Zwischenraum offen: rückwärts
zwischen dem letzten nicht freien Tag davor und dem rechnerischen Tag (`Fristende.Fristfunktion.rueckwaertsBehoerde`), bei der Auflage
zwischen dem rechnerischen letzten Tag und dem nächsten nicht freien Tag. Ob § 903 ABGB, der den Samstag nicht nennt, gilt, ist
nicht entschieden. (3) Wann eine Verständigung zugestellt werden kann, ist eine Eingabe; Zustellwege sind nicht geprüft. (4) Die Auflagefrist
(§ 9 Abs 2) beginnt am Tag der Ausschreibung; ein anderer Beginn ist nicht geprüft. Ob der Ausschreibungstag mitzählt, ist offen
zwischen den beiden Zählweisen (`Auflagezaehlweise`). Die Auflage an den Schulen (Satz 3) wird nach derselben Regel geprüft; Tage, an
denen eine Schule geschlossen ist, werden nicht geprüft.
(5) Ob ein Ereignis ein „Schulwechsel“ ist, gibt der Aufrufer ein (`Funktionsende`); das Modell leitet es nicht aus dem Schulbesuch ab.
(6) Der Wahltag 17. Juni 2027 ist ein Rechenbeispiel, kein Wahltag, den § 7 Abs 1 als zulässig nachweist.

## Nicht modelliert

* § 6 Abs 2 (die Zahl der Mitglieder bestimmt die Bildungsdirektion durch Verordnung; das Modell prüft nur den Rahmen des Abs 1),
  § 2 (Aufgaben; nach Abs 5 ist die Beratung in Angelegenheiten, die Schüler der Schulen für Berufstätige betreffen, ausgenommen),
  § 4 (Antwortfrist der Bildungsdirektion, vier Wochen; Informationspflichten), § 5 (Bezeichnung), § 8 (Wahlrecht und Wählbarkeit;
  Vertretung im Verhinderungsfall, Tagessprecher an ganzjährigen Berufsschulen), § 9 Abs 3 (Einwendungen gegen das Wahlverzeichnis,
  drei Tage), § 10 (Wahlkommission, Ersatzmitglieder), § 11 bis § 19 (Wählerversammlung, Stimmzettel, Auszählung, Wahlpunkte,
  Anfechtung, Rücktritt).
* § 7 Abs 1 (Wahltag an einem Schultag „von Donnerstag der vorletzten Woche bis Donnerstag der letzten Woche des Unterrichtsjahres“):
  „Woche“ ist im Gesetz nicht bestimmt (Kalenderwoche oder Schulwoche); deshalb keine Berechnung. Ob ein Tag ein Schultag ist, ist
  nicht geprüft.
* § 7 Abs 2 (Funktionsdauer grundsätzlich ein Schuljahr, Beginn mit dem ersten Tag des der Wahl folgenden Schuljahres);
  § 7 Abs 3 letzter Satz (Antritt zur Reifeprüfung beendet die Funktion nicht); § 7 Abs 4 (Nachrücken und Vertretung).
* § 9 Abs 1: die Bekanntgabe von Wahltag, Wahlzeit und Wahlort als Pflichtangaben der Ausschreibung. § 9 Abs 2 Satz 1 (Anfertigung
  des Wahlverzeichnisses) und in Satz 3 die gleichzeitige Übermittlung an die Schulen.
* Die Bundesschülervertretung (§§ 21 bis 24), die Zentrallehranstaltenschülervertretung (§§ 25 bis 28), das Verfahren der
  Schülervertretungen (§§ 29 bis 33, darunter Sitzungen und Beschlussfassung), das Schülerparlament (§ 30a), Sachverständige,
  Ehrenamt und Sachaufwand (§§ 34 bis 36).
* Übergangsbestimmungen und Fassungen vor den genannten Tagen (§ 38 Abs 5 und 6).

@nicht-modelliert p6/abs2: die Zahl bestimmt die Bildungsdirektion durch Verordnung
@nicht-modelliert p7/abs1: „Woche“ und Schultag nicht bestimmt
@nicht-modelliert p7/abs2: Funktionsdauer und Beginn
@nicht-modelliert p7/abs3/satz3: Antreten zur Reifeprüfung beendet die Funktion nicht (kein Grund im Typ)
@nicht-modelliert p7/abs4: Nachrücken und Vertretung
@nicht-modelliert p9/abs2/satz1: Anfertigung des Wahlverzeichnisses
@nicht-modelliert p9/abs3: Einwendungen gegen das Wahlverzeichnis
@nicht-modelliert p38: Übergangsbestimmungen; nur als Fassungsgrenze verwendet

## Geltungsbeginn

Die Prüfungen gelten für die Fassung vom 24. Dezember 2026. Nach den Angaben des RIS zur Fassungsgeschichte gilt:
§ 6 in der heutigen Fassung seit 1. Jänner 2019 (davor vom 16. September 2017 bis 31. Dezember 2018 und ab 1. September 1990 bis 15. September 2017),
§ 9 seit 1. Jänner 2019 (davor vom 1. Jänner 2014 bis 31. Dezember 2018 und ab 1. September 1990 bis 31. Dezember 2013),
§ 7 unverändert seit 1. September 1990. Vor dem 1. Jänner 2019 geben `mitgliederZahlZumDatum` `none` und `ausschreibungRechtzeitig`,
`verstaendigungRechtzeitig` und `auflageAusreichend` `offen`; die früheren Fassungen sind nicht geprüft.
-/
-- Modultabelle: §§ 6, 7, 9 SchVG (Landesschülervertretung, Wahlfristen, Funktionsende) | `zulaessige_zahlen`, `schvg_verstaendigung_grenze`, `auflage_lesarten_verschieden`

namespace AustrianLawLean.SchVG.Landesvertretung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Zusammensetzung (§ 6 Abs 1 SchVG) -/

/-- @key p6/abs1
    § 6 Abs 1 Satz 1: mindestens zwölf und höchstens dreißig Mitglieder, „jeweils die gleiche Zahl“ aus den drei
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

/-- Ab dem Stichtag liefert die Funktion auch ein Nein. -/
theorem mitglieder_zum_datum_nein : mitgliederZahlZumDatum ⟨2019, 1, 1⟩ 13 = some false := by
  decide +kernel

/-- Grenzen: 12 und 30 sind zulässig, 9 und 33 nicht. -/
theorem mitglieder_grenzen :
    mitgliederZahlZulaessig 12 = true ∧ mitgliederZahlZulaessig 30 = true ∧
      mitgliederZahlZulaessig 9 = false ∧ mitgliederZahlZulaessig 33 = false := by
  decide

/-- Innerhalb der Grenzen fällt eine Zahl ohne gleiche Aufteilung heraus (13 liegt innerhalb der Grenzen; 31 liegt zugleich über der Obergrenze). -/
theorem mitglieder_drittel :
    mitgliederZahlZulaessig 13 = false ∧ mitgliederZahlZulaessig 31 = false := by
  decide

/-! ## Wahlausschreibung und Bekanntgabe (§ 9 Abs 1 SchVG) -/

/-- Zurückgerechneter Termin („spätestens … vor“): `ja` bis zum letzten nicht freien Tag an oder vor dem rechnerischen Tag, `nein` nach
    dem rechnerischen Tag, dazwischen `offen`, weil weder § 9 noch ein gefundener Rechtssatz sagt, ob ein Termin an einem freien Tag
    vorrückt (**Lesart**, freie Tage wie in § 33 Abs 2 AVG: auch Samstag, Karfreitag und 24. Dezember). -/
def spaetestens (stichtag tag : Datum) : Wertung :=
  (Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) stichtag.toTag).rechtzeitig tag.toTag

/-- @key p9/abs1
    § 9 Abs 1 erster Teil: die Ausschreibung „spätestens vier Wochen vor dem Wahltag“, gerechnet als 28 Kalendertage. Vor der
    Fassung ab 1. Jänner 2019 `offen` (nicht geprüft). -/
def ausschreibungRechtzeitig (wahltag ausschreibung : Datum) : Wertung :=
  if Datum.lt ausschreibung ⟨2019, 1, 1⟩ then .offen
  else spaetestens (Datum.ofTag (wahltag.toTag - 28)) ausschreibung

/-- @key p9/abs1
    § 9 Abs 1 zweiter Teil: bekanntzugeben ist so rechtzeitig, „daß ihnen die Verständigung spätestens drei Wochen vor der Wahl
    zugestellt werden kann“. Maßgeblich ist deshalb der Tag, an dem die Verständigung zugestellt werden kann (`zustellbar`), nicht
    der Tag, an dem sie abgeschickt wird; welcher Tag das ist, ist eine Eingabe. -/
def verstaendigungRechtzeitig (wahltag zustellbar : Datum) : Wertung :=
  if Datum.lt zustellbar ⟨2019, 1, 1⟩ then .offen
  else spaetestens (Datum.ofTag (wahltag.toTag - 21)) zustellbar

/-- Der Wahltag 17. Juni 2027 (ein Donnerstag) als Rechenbeispiel, kein nachgewiesener Wahltag. -/
def beispielWahltag : Datum := ⟨2027, 6, 17⟩

/-- Rechnerischer Tag am Samstag oder Karfreitag: Der 19. Juni 2027 ist ein Rechenbeispiel (kein nachgewiesener Schultag), der 28. Tag
    davor der 22. Mai, ein Samstag: am 21. Mai rechtzeitig, am 22. Mai offen, am 23. Mai zu spät. Für den 23. April 2027 ist der 28. Tag
    davor Karfreitag (26. März). -/
theorem ausschreibung_wochenende :
    ausschreibungRechtzeitig ⟨2027, 6, 19⟩ ⟨2027, 5, 21⟩ = .ja ∧
      ausschreibungRechtzeitig ⟨2027, 6, 19⟩ ⟨2027, 5, 22⟩ = .offen ∧
      ausschreibungRechtzeitig ⟨2027, 6, 19⟩ ⟨2027, 5, 23⟩ = .nein ∧
      ausschreibungRechtzeitig ⟨2027, 4, 23⟩ ⟨2027, 3, 25⟩ = .ja ∧
      ausschreibungRechtzeitig ⟨2027, 4, 23⟩ ⟨2027, 3, 26⟩ = .offen := by
  decide +kernel

/-- Grenze der Ausschreibung: am 20. Mai 2027 (28 Tage vorher, ein Werktag) rechtzeitig, am 21. Mai nicht mehr. -/
theorem ausschreibung_grenze :
    ausschreibungRechtzeitig beispielWahltag ⟨2027, 5, 20⟩ = .ja ∧
      ausschreibungRechtzeitig beispielWahltag ⟨2027, 5, 21⟩ = .nein := by
  decide +kernel

/-- Der 21. Tag vor dem 17. Juni 2027 ist der 27. Mai 2027, Fronleichnam: Zustellbar am 26. Mai ist rechtzeitig, am 27. Mai ist es offen,
    am 28. Mai zu spät. -/
theorem schvg_verstaendigung_grenze :
    verstaendigungRechtzeitig beispielWahltag ⟨2027, 5, 26⟩ = .ja ∧
      verstaendigungRechtzeitig beispielWahltag ⟨2027, 5, 27⟩ = .offen ∧
      verstaendigungRechtzeitig beispielWahltag ⟨2027, 5, 28⟩ = .nein := by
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

/-- Der rechnerisch früheste letzte Tag der Auflage nach der gewählten Zählweise. -/
def auflageLetzterTag (z : Auflagezaehlweise) (ausschreibung : Datum) : Datum :=
  match z with
  | .ausschreibungstagMitgezaehlt => Datum.plusTage ausschreibung 13
  | .ausschreibungstagNichtMitgezaehlt => Datum.plusTage ausschreibung 14

/-- @key p9/abs2/satz2
    § 9 Abs 2 Satz 2: Die Auflage beginnt am Tag der Ausschreibung (Annahme 4) und dauert mindestens zwei Wochen. `ja`, wenn
    `auflageEnde` auch bei einer Verschiebung des letzten Tages (weitester Rahmen: § 33 Abs 2 AVG, also auch Samstag, Karfreitag
    und 24. Dezember) reicht, `nein` vor dem rechnerischen
    letzten Tag, dazwischen `offen` (**Lesart**: ob § 903 ABGB oder § 33 Abs 2 AVG hier verschiebt, sagt das Gesetz nicht). Vor der Fassung ab
    1. Jänner 2019 `offen`. -/
def auflageAusreichend (z : Auflagezaehlweise) (ausschreibung auflageEnde : Datum) : Wertung :=
  if Datum.lt ausschreibung ⟨2019, 1, 1⟩ then .offen
  else
    let letzter := (auflageLetzterTag z ausschreibung).toTag
    if Fristende.Regel.avg33.verschiebe (Fristende.argKalender .offen) true letzter ≤ auflageEnde.toTag then .ja
    else if auflageEnde.toTag < letzter then .nein else .offen

/-- Beispiel: Ausschreibung am 20. Mai 2027. Lesart A verlangt das Ende am 2. Juni (Tag + 13), Lesart B am 3. Juni (Tag + 14).
    Am 1. Juni (Tag + 12) reicht keine der beiden Zählweisen. -/
theorem auflage_lesarten_verschieden :
    auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 1⟩ = .nein ∧
      auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = .ja ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 1⟩ = .nein ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ = .nein ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 3⟩ = .ja := by
  decide +kernel

/-- Endet die rechnerische Frist am Fronleichnamstag (27. Mai 2027, Ausschreibung am 14. Mai, Lesart A), ist ein Ende an diesem
    Tag offen, am 28. Mai reicht es, am 26. Mai nicht. -/
theorem auflage_feiertag :
    auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2027, 5, 14⟩ ⟨2027, 5, 26⟩ = .nein ∧
      auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2027, 5, 14⟩ ⟨2027, 5, 27⟩ = .offen ∧
      auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2027, 5, 14⟩ ⟨2027, 5, 28⟩ = .ja := by
  decide +kernel

/-- Lesart B mit dem rechnerischen letzten Tag am Samstag, 29. Mai 2027 (Ausschreibung am 15. Mai): am Freitag zu kurz, am Samstag offen,
    am Montag, 31. Mai, ausreichend. -/
theorem auflage_wochenende :
    auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 15⟩ ⟨2027, 5, 28⟩ = .nein ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 15⟩ ⟨2027, 5, 29⟩ = .offen ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 5, 15⟩ ⟨2027, 5, 31⟩ = .ja := by
  decide +kernel

/-- Rechnerischer letzter Tag am 24. Dezember 2027 (Ausschreibung am 10. Dezember, Lesart B): dort offen, am 27. Dezember ausreichend. -/
theorem auflage_heiligabend :
    auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 12, 10⟩ ⟨2027, 12, 23⟩ = .nein ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 12, 10⟩ ⟨2027, 12, 24⟩ = .offen ∧
      auflageAusreichend .ausschreibungstagNichtMitgezaehlt ⟨2027, 12, 10⟩ ⟨2027, 12, 27⟩ = .ja := by
  decide +kernel

/-! ## Auflage an den Schulen (§ 9 Abs 2 Satz 3 SchVG) -/

/-- @key p9/abs2/satz3
    § 9 Abs 2 Satz 3: Alle Schulen der drei Schulartbereiche legen das Verzeichnis „gleichfalls durch den vorbezeichneten Zeitraum“
    auf. `enden` sind die letzten Auflagetage aller dieser Schulen; fehlen die Angaben (leere Liste), ist das Ergebnis `offen`.
    Die Übermittlung an die Schulen und deren Vollständigkeit werden nicht geprüft. -/
def auflageInSchulen (z : Auflagezaehlweise) (ausschreibung : Datum) : List Datum → Wertung
  | [] => .offen
  | [ende] => auflageAusreichend z ausschreibung ende
  | ende :: rest => (auflageAusreichend z ausschreibung ende).und (auflageInSchulen z ausschreibung rest)

/-- @key p9/abs2/satz2, p9/abs2/satz3
    Auflage nach Satz 2 (Bildungsdirektion, letzter Tag `behoerde`) und Satz 3 (Schulen, `schulen`) zusammen. -/
def auflageGesamt (z : Auflagezaehlweise) (ausschreibung behoerde : Datum) (schulen : List Datum) : Wertung :=
  (auflageAusreichend z ausschreibung behoerde).und (auflageInSchulen z ausschreibung schulen)

/-- Eine zu kurze Auflage an einer einzigen Schule macht das Ergebnis `nein`, auch wenn die Auflage bei der Bildungsdirektion reicht;
    ohne Angaben zu den Schulen steht `ja` nicht fest. -/
theorem auflage_schule_zu_kurz :
    auflageGesamt .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ [⟨2027, 6, 2⟩, ⟨2027, 6, 1⟩] = .nein ∧
      auflageGesamt .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ [⟨2027, 6, 2⟩, ⟨2027, 6, 2⟩] = .ja ∧
      auflageGesamt .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 2⟩ [] = .offen ∧
      auflageGesamt .ausschreibungstagMitgezaehlt ⟨2027, 5, 20⟩ ⟨2027, 6, 1⟩ [⟨2027, 6, 2⟩] = .nein := by
  decide +kernel

/-- Vor dem 1. Jänner 2019 geben die Fristfunktionen `offen`, die Zusammensetzung `none`; am 1. Jänner 2019 rechnen sie. -/
theorem stichtag_vor_2019 :
    mitgliederZahlZumDatum ⟨2018, 12, 31⟩ 12 = none ∧ mitgliederZahlZumDatum ⟨2019, 1, 1⟩ 12 = some true ∧
      ausschreibungRechtzeitig beispielWahltag ⟨2018, 12, 31⟩ = .offen ∧
      verstaendigungRechtzeitig beispielWahltag ⟨2018, 12, 31⟩ = .offen ∧
      auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2018, 12, 1⟩ ⟨2018, 12, 20⟩ = .offen ∧
      ausschreibungRechtzeitig ⟨2019, 6, 6⟩ ⟨2019, 1, 1⟩ = .ja ∧
      verstaendigungRechtzeitig ⟨2019, 6, 6⟩ ⟨2019, 1, 1⟩ = .ja ∧
      auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2019, 1, 1⟩ ⟨2019, 2, 1⟩ = .ja ∧
      auflageAusreichend .ausschreibungstagMitgezaehlt ⟨2018, 12, 31⟩ ⟨2019, 2, 1⟩ = .offen := by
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

/-- @key p7/abs3/satz1-2
    Ob die Funktion mit diesem Grund endet. Nur ein Schulwechsel ohne Wechsel des Schulartbereichs oder des
    Zuständigkeitsbereichs beendet sie nicht (§ 7 Abs 3: „Im letztgenannten Fall bei einem Schulwechsel nur, sofern …“). -/
def endetFunktion : Funktionsende → Bool
  | .zeitablauf => true
  | .ruecktritt => true
  | .beendigungDesSchulbesuches => true
  | .schulwechselOhneBereichswechsel => false
  | .schulwechselMitBereichswechsel => true

/-- Ausgewiesen (entfaltet die Definition): Der einzige der fünf Gründe, der die Funktion nicht beendet, ist der Schulwechsel ohne Bereichs- oder Zuständigkeitswechsel. -/
theorem nur_schulwechsel_ohne_bereichswechsel_endet_nicht (g : Funktionsende)
    (h : endetFunktion g = false) : g = .schulwechselOhneBereichswechsel := by
  cases g <;> simp_all [endetFunktion]

/-- Beispiele: Rücktritt beendet die Funktion, ein Schulwechsel mit Wechsel des Zuständigkeitsbereichs ebenfalls, ein Schulwechsel ohne
    Bereichswechsel nicht. -/
theorem beispiel_ruecktritt_und_wechsel :
    endetFunktion .ruecktritt = true ∧ endetFunktion .schulwechselMitBereichswechsel = true ∧
      endetFunktion .schulwechselOhneBereichswechsel = false := by
  decide

end AustrianLawLean.SchVG.Landesvertretung
