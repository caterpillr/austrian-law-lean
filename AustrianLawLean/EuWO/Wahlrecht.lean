import AustrianLawLean.NRWO.Wahlrecht
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Europawahl: Wahlrecht und Wählbarkeit (Art 23a B-VG, §§ 10, 29 EuWO, §§ 2 bis 5 EuWEG)

Fassung: RIS, geltende Fassungen am 11. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436; Europa-Wählerevidenzgesetz – EuWEG, BGBl. Nr. 118/1996, Gesetzesnummer 10001437).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Art 23a B-VG (`NOR40188239`): „(1) Die Mitglieder des Europäischen Parlaments werden in Österreich auf Grund des
gleichen, unmittelbaren, persönlichen, freien und geheimen Wahlrechtes der Männer und Frauen, die am Wahltag das
16. Lebensjahr vollendet haben und am Stichtag der Wahl entweder die österreichische Staatsbürgerschaft besitzen
und nicht nach Maßgabe des Rechts der Europäischen Union vom Wahlrecht ausgeschlossen sind oder die
Staatsangehörigkeit eines anderen Mitgliedstaates der Europäischen Union besitzen und nach Maßgabe des Rechts der
Europäischen Union wahlberechtigt sind, nach den Grundsätzen der Verhältniswahl gewählt. (2) Das Bundesgebiet
bildet für die Wahlen zum Europäischen Parlament einen einheitlichen Wahlkörper. (3) Wählbar sind die in
Österreich zum Europäischen Parlament Wahlberechtigten, die am Wahltag das 18. Lebensjahr vollendet haben.“

§ 10 EuWO (`NOR40245521`): „Wahlberechtigt sind alle Personen, die am Stichtag die Voraussetzungen für eine
Eintragung in die Europa-Wählerevidenz (§ 2 des Europa-Wählerevidenzgesetzes – EuWEG, BGBl. Nr. 118/1996)
erfüllen und am Tag der Wahl das 16. Lebensjahr vollendet haben.“

§ 29 Abs 1 EuWO (`NOR40254293`): „Wählbar sind alle Wahlberechtigten, die am Tag der Wahl das 18. Lebensjahr
vollendet haben. Nicht wählbar ist, wer durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz
begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig 1. zu einer nicht
bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, 2. zu einer bedingt
nachgesehenen ein Jahr übersteigenden Freiheitsstrafe verurteilt wurde oder 3. zu einer sechs Monate
übersteigenden Freiheitsstrafe verurteilt wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304
bis 307b StGB erfolgt ist. Der Ausschluss von der Wählbarkeit endet nach sechs Monaten. […]“

§ 2 Abs 1 EuWEG (`NOR40251010`): „In die Europa-Wählerevidenz sind aufgrund der im Melderegister enthaltenen
Angaben Unionsbürger einzutragen, die vor dem 1. Jänner des Jahres der Eintragung das 14. Lebensjahr vollendet
haben, vom Wahlrecht zum Europäischen Parlament nicht ausgeschlossen (§ 3) sind und 1. die österreichische
Staatsbürgerschaft besitzen und ihren Hauptwohnsitz in Österreich haben oder die Voraussetzungen des § 4 erfüllen
oder 2. die Voraussetzungen des § 5 erfüllen. […]“ Abs 3: „Erfasste Österreicher, die ihren Hauptwohnsitz in das
Ausland verlegen und diesen Umstand der Gemeinde, in der sie ihren Hauptwohnsitz aufgeben, schriftlich anzeigen,
sind für die Dauer ihres Auslandsaufenthalts, längstens jedoch über einen Zeitraum von zehn Jahren, in der
Europa-Wählerevidenz dieser Gemeinde zu führen. […]“

§ 4 Abs 1 EuWEG (`NOR40251011`): „Österreicher mit Hauptwohnsitz im Ausland, die das 15. Lebensjahr im Jahr der
Eintragung vollenden oder vor dem 1. Jänner des Jahres der Eintragung vollendet haben und vom Wahlrecht nicht
gemäß § 3 ausgeschlossen sind, werden auf Antrag für die Dauer ihres Auslandsaufenthaltes in die
Europa-Wählerevidenz der Gemeinde eingetragen […]“

§ 5 Abs 1 EuWEG (`NOR40152908`): „Unionsbürger, die ihren Hauptwohnsitz in einer österreichischen Gemeinde haben
und die österreichische Staatsbürgerschaft nicht besitzen, werden auf Antrag für die Dauer ihres Aufenthalts in
Österreich in die Europa-Wählerevidenz eingetragen, wenn sie bei Antragstellung einen gültigen Identitätsausweis
vorlegen und eine förmliche Erklärung (Europa-Wähleranlageblatt, Muster Anlage) abgeben, dass sie bei Wahlen zum
Europäischen Parlament die Mitglieder im Sinne des Art. 23a B-VG wählen wollen und im Herkunftsmitgliedstaat
ihres aktiven Wahlrechts nicht verlustig gegangen sind.“

§ 3 EuWEG (`NOR40129432`) regelt den Ausschluss vom Wahlrecht wegen gerichtlicher Verurteilung (im Modell ein
Feld).

## Rechtsprechung

Abgefragt (RIS-Website, 11. 12. 2026): VfGH, Suchworte „Europawahlordnung“ (13 Treffer, siehe
`EuWO.Mandatsverteilung`). Keiner der Treffer entscheidet über das Wahlrecht oder die Wählbarkeit nach §§ 10 und 29
EuWO; keine Rechtsprechung zu diesen Bestimmungen gefunden.

## Befunde

* **Wer am Wahltag 16 ist, erfüllt auch die Altersgrenze der Wählerevidenz (`vierzehn_nie_bindend`):** § 10 EuWO
  verlangt am Stichtag die Voraussetzungen der Eintragung, § 2 Abs 1 EuWEG dafür die Vollendung des 14. Lebensjahres
  vor dem 1. Jänner des Jahres der Eintragung. Liegt der Stichtag im Jahr der Wahl oder im Jahr davor, folgt diese
  Grenze für jedes Geburtsdatum aus der Grenze von 16 Jahren am Wahltag (**Lesart**: „Jahr der Eintragung“ ist das
  Jahr des Stichtags). Läge der Stichtag zwei Jahre vor dem Wahltag, wäre das nicht so
  (`vierzehn_bindend_bei_fruehem_stichtag`); § 2 Abs 2 EuWO schließt das nicht aus, denn gegenüber dem Wahltag zieht
  er nur eine Spätestgrenze (der Stichtag darf nicht nach dem 72. Tag vor dem Wahltag liegen; die andere Grenze ist
  die Ausschreibung).
* **Zwei Formulierungen derselben Altersgrenze (`par4_gleich_par2`):** § 4 Abs 1 EuWEG („das 15. Lebensjahr im Jahr
  der Eintragung vollenden oder vor dem 1. Jänner … vollendet haben“) und § 2 Abs 1 EuWEG („vor dem 1. Jänner des
  Jahres der Eintragung das 14. Lebensjahr vollendet“) ergeben für jedes Geburtsdatum dasselbe, wenn man das
  Lebensjahr mit dem Anfang des Geburtstags vollendet rechnet (Lesart wie im übrigen Modell,
  `Datum.vollendetAmAnfang`). Wer am 29. Februar geboren ist, hat in einem Gemeinjahr am 28. Februar Geburtstag
  (§ 902 Abs 2 ABGB, wie in `Datum.geburtstag`); die Sätze „für jedes Geburtsdatum“ rechnen so.
* **Unionsbürger wählen mit, aber nicht zum Nationalrat (`unionsbuerger_europawahl_nicht_nationalrat`):** Eine
  Unionsbürgerin ohne österreichische Staatsbürgerschaft mit Hauptwohnsitz in Österreich, die nach § 5 EuWEG
  eingetragen werden kann, ist bei der Europawahl wahlberechtigt und mit 18 wählbar (als Bewerberin braucht sie zudem
  die förmliche Erklärung nach § 31 Abs 3 EuWO, nicht modelliert), bei der Nationalratswahl nicht (§ 21 NRWO,
  `NRWO.Wahlrecht.wahlberechtigt`).
* **Mit 16 und 17 wählen, aber nicht kandidieren (`wahlalter_luecke`):** wie beim Nationalrat.

## Nicht modelliert

* Der Ausschluss vom Wahlrecht (§ 3 EuWEG) und von der Wählbarkeit (§ 29 Abs 1 Satz 2 und 3, Abs 2 EuWO) im Einzelnen;
  beide sind Felder (Tatsachen aus dem Urteil und der Strafregisterauskunft).
* Ob ein nach § 2 Abs 3 EuWEG weitergeführter Auslandsösterreicher (Wegzug angezeigt, höchstens zehn Jahre) „die
  Voraussetzungen für eine Eintragung“ im Sinn des § 10 EuWO erfüllt, sagt der Wortlaut nicht ausdrücklich; das Modell
  zählt ihn als eigenen Weg mit (**Lesart**: § 10 verweist auf den ganzen § 2). Keine Rechtsprechung dazu gefunden.
* Ob die Voraussetzungen des § 4 EuWEG (Antrag, Lebensbeziehungen, Erklärung bei Hauptwohnsitz in einem anderen
  Mitgliedstaat, § 4 Abs 6) und des § 5 EuWEG (Antrag, Identitätsausweis, förmliche Erklärung) erfüllt sind: ein Feld
  je Weg. Ob eine Person tatsächlich eingetragen ist und das Berichtigungs- und Beschwerdeverfahren (§§ 7 bis 11
  EuWEG, §§ 16 bis 21 EuWO) sind nicht modelliert; § 10 EuWO knüpft an die Voraussetzungen der Eintragung an.
* Das Wählerverzeichnis, Wahlkarten und die Ausübung des Wahlrechts (§§ 11 bis 28, 39 bis 62 EuWO), die förmliche
  Erklärung eines Bewerbers aus einem anderen Mitgliedstaat (§ 31 Abs 3 EuWO) und das Verbot, in zwei Mitgliedstaaten
  zu wählen.
* Die im RIS für den 1. Mai 2029 ausgewiesene Fassung der EuWO unterscheidet sich von der heutigen nur in § 39 Abs 7
  (barrierefreie Wahllokale; nach § 91 Abs 18 tritt § 39 Abs 7 und 8 im Wortlaut der Z 36 des
  Wahlrechtsänderungsgesetzes 2023 mit Ablauf des 31. Dezember 2027 außer Kraft und im Wortlaut der Z 37 mit
  1. Jänner 2028 in Kraft); keine hier modellierte Bestimmung ist betroffen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EuWO.Wahlrecht

open Grundlagen Grundlagen.Datum

/-- Was über eine Person für eine bestimmte Europawahl bekannt sein muss (alle Tatsachen am Stichtag, außer dem
    Geburtsdatum). -/
structure Europawaehler where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- § 2 Abs 1 Z 1 EuWEG, erster Fall: österreichische Staatsbürgerschaft und Hauptwohnsitz in Österreich. -/
  oesterreicherImInland : Bool
  /-- § 2 Abs 1 Z 1 EuWEG, zweiter Fall: Österreicher mit Hauptwohnsitz im Ausland, die übrigen Voraussetzungen
      des § 4 EuWEG sind erfüllt (Antrag samt Belegen; die Erklärung nach § 4 Abs 6 nur bei Hauptwohnsitz in einem
      anderen Mitgliedstaat der Europäischen Union). -/
  auslandsoesterreicherNachPar4 : Bool
  /-- § 2 Abs 3 EuWEG: erfasster Österreicher, der den Hauptwohnsitz ins Ausland verlegt und das angezeigt hat,
      innerhalb von zehn Jahren weitergeführt (Lesart: ein Weg im Sinn des § 10 EuWO). -/
  weitergefuehrtNachAbs3 : Bool
  /-- § 2 Abs 1 Z 2 EuWEG: Unionsbürger ohne österreichische Staatsbürgerschaft mit Hauptwohnsitz in Österreich,
      die übrigen Voraussetzungen des § 5 EuWEG (Antrag, Identitätsausweis, förmliche Erklärung) sind erfüllt. -/
  unionsbuergerNachPar5 : Bool
  /-- Vom Wahlrecht ausgeschlossen (§ 3 EuWEG: Ausschluss durch das Gericht nach den Umständen des Einzelfalls;
      im Modell die Tatsache, ob ein solcher Ausschluss vorliegt). -/
  ausgeschlossen : Bool
  /-- Von der Wählbarkeit ausgeschlossen (§ 29 Abs 1 Satz 2 bis 4, Abs 2 EuWO). -/
  vonWaehlbarkeitAusgeschlossen : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1 EuWEG: Das 14. Lebensjahr ist vor dem 1. Jänner des Jahres `jahr` vollendet. Lesart: Das
    Lebensjahr ist mit dem Anfang des Geburtstags vollendet (`Datum.vollendetAmAnfang`, gleich dem Ablauf des
    Vortags nach VwGH 95/08/0240, siehe `Grundlagen.Lebensalter`), also vollendet „vor dem 1. Jänner“, wer den
    14. Geburtstag spätestens am 1. Jänner hat. -/
def vierzehnVorJahr (geb : Datum) (jahr : Nat) : Bool :=
  vollendetAmAnfang geb ⟨jahr, 1, 1⟩ 14

/-- § 4 Abs 1 EuWEG: das 15. Lebensjahr im Jahr der Eintragung vollenden oder vorher vollendet haben, das heißt
    bis zum Ablauf des 31. Dezember dieses Jahres (gleiche Lesart). -/
def fuenfzehnImJahr (geb : Datum) (jahr : Nat) : Bool :=
  vollendetAmAnfang geb ⟨jahr + 1, 1, 1⟩ 15

/-- § 2 Abs 1 EuWEG: Voraussetzungen der Eintragung in einem Jahr `jahr` (Lesart für § 10 EuWO: das Jahr des
    Stichtags), dazu die Weiterführung nach § 2 Abs 3 (Lesart). -/
def eintragungsvoraussetzungen (p : Europawaehler) (jahr : Nat) : Bool :=
  vierzehnVorJahr p.geburt jahr && !p.ausgeschlossen &&
    (p.oesterreicherImInland || p.auslandsoesterreicherNachPar4 || p.weitergefuehrtNachAbs3 ||
      p.unionsbuergerNachPar5)

/-- § 10 EuWO: am Stichtag die Voraussetzungen der Eintragung erfüllt (Jahr des Stichtags) und am Tag der Wahl das
    16. Lebensjahr vollendet (Anfang des Geburtstags). -/
def wahlberechtigt (p : Europawaehler) (stichtag wahltag : Datum) : Bool :=
  eintragungsvoraussetzungen p stichtag.jahr && vollendetAmAnfang p.geburt wahltag 16

/-- § 29 Abs 1 EuWO, Art 23a Abs 3 B-VG: wahlberechtigt, am Tag der Wahl das 18. Lebensjahr vollendet, nicht von
    der Wählbarkeit ausgeschlossen. -/
def waehlbar (p : Europawaehler) (stichtag wahltag : Datum) : Bool :=
  wahlberechtigt p stichtag wahltag && vollendetAmAnfang p.geburt wahltag 18 &&
    !p.vonWaehlbarkeitAusgeschlossen

/-- Beispiel (nur für Sätze und Fragen): eine Österreicherin mit Hauptwohnsitz im Inland, weder vom Wahlrecht noch
    von der Wählbarkeit ausgeschlossen, nur im Geburtsdatum verschieden. -/
def inlaenderin (geb : Datum) : Europawaehler :=
  { geburt := geb, oesterreicherImInland := true, auslandsoesterreicherNachPar4 := false,
    weitergefuehrtNachAbs3 := false, unionsbuergerNachPar5 := false, ausgeschlossen := false,
    vonWaehlbarkeitAusgeschlossen := false }

/-- Beispieltermine (fiktiv): Stichtag Dienstag, 20. März 2029, Wahltag Sonntag, 10. Juni 2029 (82 Tage
    später, also zulässig nach § 2 Abs 2 EuWO). -/
def stichtag2029 : Datum := ⟨2029, 3, 20⟩
/-- Siehe `stichtag2029`. -/
def wahltag2029 : Datum := ⟨2029, 6, 10⟩

/-- Grenze von 16 Jahren am Wahltag beidseitig (§ 10 EuWO): Wer am 10. Juni 2013 geboren ist, darf am
    10. Juni 2029 wählen, wer einen Tag später geboren ist, nicht. -/
theorem wahlalter_grenze :
    wahlberechtigt (inlaenderin ⟨2013, 6, 10⟩) stichtag2029 wahltag2029 = true ∧
    wahlberechtigt (inlaenderin ⟨2013, 6, 11⟩) stichtag2029 wahltag2029 = false := by
  decide

/-- Grenze von 18 Jahren am Wahltag beidseitig (§ 29 Abs 1 EuWO). -/
theorem waehlbarkeit_grenze :
    waehlbar (inlaenderin ⟨2011, 6, 10⟩) stichtag2029 wahltag2029 = true ∧
    waehlbar (inlaenderin ⟨2011, 6, 11⟩) stichtag2029 wahltag2029 = false := by
  decide

/-- Grenze des § 2 Abs 1 EuWEG beidseitig: Wer am 1. Jänner 2015 geboren ist, hat das 14. Lebensjahr vor dem
    1. Jänner 2029 vollendet (Lesart, siehe `vierzehnVorJahr`), wer am 2. Jänner 2015 geboren ist, nicht. -/
theorem vierzehn_grenze :
    vierzehnVorJahr ⟨2015, 1, 1⟩ 2029 = true ∧ vierzehnVorJahr ⟨2015, 1, 2⟩ 2029 = false := by
  decide

/-- Ausgewiesen (entfaltet die Definition von `waehlbar`): Wer wählbar ist, ist wahlberechtigt (für alle Personen und
    Termine). -/
theorem waehlbar_dann_wahlberechtigt (p : Europawaehler) (s w : Datum) (h : waehlbar p s w = true) :
    wahlberechtigt p s w = true := by
  simp only [waehlbar, Bool.and_eq_true] at h
  exact h.1.1

/-- Mit 16 und 17 wählen, aber nicht kandidieren: Wer am 10. Juni 2012 geboren ist, ist 17. -/
theorem wahlalter_luecke :
    wahlberechtigt (inlaenderin ⟨2012, 6, 10⟩) stichtag2029 wahltag2029 = true ∧
    waehlbar (inlaenderin ⟨2012, 6, 10⟩) stichtag2029 wahltag2029 = false := by
  decide

/-- Liegt der Stichtag im Jahr der Wahl oder im Jahr davor, folgt die Altersgrenze des § 2 Abs 1 EuWEG (14 Jahre
    vor dem 1. Jänner) für jedes Geburtsdatum aus der Grenze von 16 Jahren am Wahltag: Wer am Wahltag 16 ist,
    scheitert nie an der Grenze der Wählerevidenz. -/
theorem vierzehn_nie_bindend (geb stichtag wahltag : Datum) (hj : wahltag.jahr ≤ stichtag.jahr + 1)
    (h16 : vollendetAmAnfang geb wahltag 16 = true) : vierzehnVorJahr geb stichtag.jahr = true := by
  unfold vierzehnVorJahr
  have hy : geb.jahr + 16 ≤ wahltag.jahr := by
    by_cases hc : geb.jahr + 16 ≤ wahltag.jahr
    · exact hc
    · have hf : vollendetAmAnfang geb wahltag 16 = false := by
        simp [vollendetAmAnfang, le, geburtstag]
        refine ⟨?_, fun h => absurd h (by omega)⟩
        exact decide_eq_false (by omega)
      rw [hf] at h16; exact absurd h16 (by decide)
  have hlt : geb.jahr + 14 < stichtag.jahr := by omega
  simp [vollendetAmAnfang, le, geburtstag, hlt]

/-- Ohne die Annahme über das Jahr des Stichtags gilt das nicht: Läge der Stichtag (20. März 2027) über zwei Jahre
    vor dem Wahltag (10. Juni 2029), wäre eine Person, die am 1. März 2013 geboren ist, am Wahltag 16, erfüllte am
    Stichtag aber die Altersgrenze der Wählerevidenz nicht und wäre nicht wahlberechtigt. -/
theorem vierzehn_bindend_bei_fruehem_stichtag :
    vollendetAmAnfang ⟨2013, 3, 1⟩ wahltag2029 16 = true ∧
    wahlberechtigt (inlaenderin ⟨2013, 3, 1⟩) ⟨2027, 3, 20⟩ wahltag2029 = false := by
  decide

/-- § 4 Abs 1 und § 2 Abs 1 EuWEG formulieren dieselbe Altersgrenze verschieden; für jedes Geburtsdatum und
    jedes Jahr ergeben sie dasselbe (unter der Lesart `Datum.vollendetAmAnfang` für beide). -/
theorem par4_gleich_par2 (geb : Datum) (jahr : Nat) :
    fuenfzehnImJahr geb jahr = vierzehnVorJahr geb jahr := by
  unfold fuenfzehnImJahr vierzehnVorJahr
  simp only [vollendetAmAnfang, le, geburtstag]
  by_cases h1 : geb.jahr + 14 < jahr
  · have h2 : geb.jahr + 15 < jahr + 1 := by omega
    simp [h1, h2]
  · have h2 : ¬ geb.jahr + 15 < jahr + 1 := by omega
    by_cases h3 : geb.jahr + 14 = jahr
    · have h4 : geb.jahr + 15 = jahr + 1 := by omega
      by_cases hm : geb.monat = 1
      · simp [h3, h4, hm, tageImMonat]
      · have e : (geb.monat == 1) = false := by simpa using hm
        simp [h3, h4, e]
    · have h4 : ¬ geb.jahr + 15 = jahr + 1 := by omega
      have e1 : (geb.jahr + 14 == jahr) = false := by simpa using h3
      have e2 : (geb.jahr + 15 == jahr + 1) = false := by simpa using h4
      simp [h1, h2, e1, e2]

/-- Eine Unionsbürgerin ohne österreichische Staatsbürgerschaft mit Hauptwohnsitz in Österreich (§ 5 EuWEG). -/
def unionsbuergerin : Europawaehler :=
  { geburt := ⟨1990, 4, 2⟩, oesterreicherImInland := false, auslandsoesterreicherNachPar4 := false,
    weitergefuehrtNachAbs3 := false, unionsbuergerNachPar5 := true, ausgeschlossen := false,
    vonWaehlbarkeitAusgeschlossen := false }

/-- **Vergleich mit der Nationalratswahl** (Anwendung beider Modelle): Die Unionsbürgerin ist bei der Europawahl
    2029 wahlberechtigt und wählbar; bei einer Nationalratswahl ist sie ohne österreichische Staatsbürgerschaft nicht
    wahlberechtigt (§ 21 Abs 1 NRWO), obwohl sie 39 Jahre alt ist. -/
theorem unionsbuerger_europawahl_nicht_nationalrat :
    wahlberechtigt unionsbuergerin stichtag2029 wahltag2029 = true ∧
    waehlbar unionsbuergerin stichtag2029 wahltag2029 = true ∧
    NRWO.Wahlrecht.wahlberechtigt ⟨false, 39, false⟩ = false := by
  decide

/-- Jeder der vier Wege reicht allein (für § 2 Abs 3 EuWEG eine Lesart): eine Österreicherin im Inland, eine nach
    § 4 EuWEG eingetragene Auslandsösterreicherin, eine nach § 2 Abs 3 weitergeführte Auslandsösterreicherin und eine
    Unionsbürgerin nach § 5 EuWEG sind je für sich wahlberechtigt; dieselbe Person ohne jeden Weg nicht. -/
theorem weitergefuehrt_wahlberechtigt :
    wahlberechtigt (inlaenderin ⟨1980, 1, 1⟩) stichtag2029 wahltag2029 = true ∧
    wahlberechtigt { inlaenderin ⟨1980, 1, 1⟩ with
      oesterreicherImInland := false, auslandsoesterreicherNachPar4 := true } stichtag2029 wahltag2029 = true ∧
    wahlberechtigt { inlaenderin ⟨1980, 1, 1⟩ with
      oesterreicherImInland := false, weitergefuehrtNachAbs3 := true } stichtag2029 wahltag2029 = true ∧
    wahlberechtigt { inlaenderin ⟨1980, 1, 1⟩ with
      oesterreicherImInland := false, unionsbuergerNachPar5 := true } stichtag2029 wahltag2029 = true ∧
    wahlberechtigt { inlaenderin ⟨1980, 1, 1⟩ with oesterreicherImInland := false } stichtag2029 wahltag2029 =
      false := by
  decide

/-- Ausgewiesen (entfaltet die Definition von `wahlberechtigt`): Wer keinen der Wege des § 2 Abs 1 EuWEG erfüllt und nicht nach § 2 Abs 3 weitergeführt wird (etwa eine
    Staatsangehörige eines Drittstaats), ist nicht wahlberechtigt, für jedes Alter und alle Termine; ebenso wer nach
    § 3 EuWEG ausgeschlossen ist. -/
theorem ohne_weg_kein_wahlrecht (p : Europawaehler) (s w : Datum)
    (h : p.oesterreicherImInland = false ∧ p.auslandsoesterreicherNachPar4 = false ∧
      p.weitergefuehrtNachAbs3 = false ∧ p.unionsbuergerNachPar5 = false ∨ p.ausgeschlossen = true) :
    wahlberechtigt p s w = false := by
  rcases h with ⟨h1, h2, h4, h3⟩ | h
  · simp [wahlberechtigt, eintragungsvoraussetzungen, h1, h2, h3, h4]
  · simp [wahlberechtigt, eintragungsvoraussetzungen, h]

/-- Anwendung von `vierzehn_nie_bindend`: Wer am 10. Juni 2013 geboren ist, ist am Wahltag 10. Juni 2029 16 und hat
    daher das 14. Lebensjahr vor dem 1. Jänner 2029, dem Jahr des Stichtags, vollendet. -/
example : vierzehnVorJahr ⟨2013, 6, 10⟩ stichtag2029.jahr = true :=
  vierzehn_nie_bindend ⟨2013, 6, 10⟩ stichtag2029 wahltag2029 (by decide) (by decide)

/-- Anwendung von `par4_gleich_par2`: für ein Geburtsdatum am 1. Jänner und eines am 2. Jänner, Jahr 2029. -/
example : fuenfzehnImJahr ⟨2015, 1, 1⟩ 2029 = true ∧ fuenfzehnImJahr ⟨2015, 1, 2⟩ 2029 = false := by
  rw [par4_gleich_par2, par4_gleich_par2]; exact vierzehn_grenze

/-- Anwendung von `waehlbar_dann_wahlberechtigt` auf die Unionsbürgerin. -/
example : wahlberechtigt unionsbuergerin stichtag2029 wahltag2029 = true :=
  waehlbar_dann_wahlberechtigt _ _ _ (by decide)

/-- Anwendung von `ohne_weg_kein_wahlrecht`: eine Drittstaatsangehörige mit Hauptwohnsitz in Wien. -/
example : wahlberechtigt { unionsbuergerin with unionsbuergerNachPar5 := false } stichtag2029 wahltag2029 = false :=
  ohne_weg_kein_wahlrecht _ _ _ (.inl ⟨rfl, rfl, rfl, rfl⟩)

end AustrianLawLean.EuWO.Wahlrecht
