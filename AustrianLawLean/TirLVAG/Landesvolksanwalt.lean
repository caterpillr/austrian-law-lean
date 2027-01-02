import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Tiroler Landesvolksanwaltsgesetz: Altersgrenze, Prüfpflicht bei Beschwerden, Höchstfrist für Empfehlungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesvolksanwalt, Tiroler, Gesetz (Gesetzesnummer 20000560), Gesamtfassung vom 2. Jänner 2027
(Zwischenspeicher des Projekts, abgerufen am 2. Jänner 2027).
Novelle LGBl. Nr. 93/2026 (Gesetz vom 1. Oktober 2026, kundgemacht 16. November 2026): nach den RIS-Fassungen geändert sind § 2 und § 11
(seit 17. November 2026), nicht § 3 und § 10; die Fassungsliste des RIS ist die Grundlage, der Gesetzestext der Novelle ist nicht gelesen.

Fassung: § 3 (`LTI40053534`), § 10 (`LTI40049094`). Seit 22. November 2025 gilt § 3 in dieser Fassung, seit 25. März 2023 § 10.

Vorfassungen zum Vergleich gelesen:
* § 10 bis 24. März 2023 (`LTI40036250`): „mit dem Ablauf des 31. Dezember des Jahres, in dem er das 65. Lebensjahr vollendet“.
* § 3 Abs 1 bis 23. Juni 2025 (`LTI40040596`): „Der Landesvolksanwalt hat jede Beschwerde unverzüglich zu prüfen“, ohne Betroffenheit
  und ohne Ermessen. Die Drei-Monats-Regel der Empfehlung steht in dieser Fassung als Abs 2.
* § 3 vom 24. Juni bis 21. November 2025 (`LTI40052507`): Abs 1 mit Betroffenheit und Ermessen; die RIS-Fassung dieses Zeitraums enthält nur
  Abs 1 und 2 (Hinwirken auf Abhilfe). Ob die Drei-Monats-Regel in diesem Zeitraum galt, ist **offen**.

**§ 10 Abs 1 lit c:** Die Funktion endet vorzeitig „mit dem Ablauf des Monats, in dem der Landesvolksanwalt sein 65. Lebensjahr vollendet“.
**§ 3 Abs 1:** Jede Beschwerde ist „unverzüglich zu prüfen, sofern der Beschwerdeführer vom behaupteten Missstand betroffen ist“; ist er nicht
betroffen, „steht es im Ermessen“ des Landesvolksanwalts; „jedenfalls“ zu prüfen, wenn „ein öffentliches Interesse“ besteht.
**§ 3 Abs 3:** Die zuständige Stelle hat der Empfehlung „möglichst rasch, längstens aber binnen drei Monaten, zu entsprechen“ oder binnen
derselben Frist schriftlich zu begründen, warum nicht.
**§ 3 Abs 5:** Beschwerden, deren Prüfung nicht in seine Zuständigkeit fällt, werden weitergeleitet.

Rechtsprechung: Keine. Die RIS-Abfrage nach „Landesvolksanwalt“ ergab am 2. Jänner 2027 keinen Treffer (Vwgh, Lvwg, Vfgh, Justiz; Justiz nur in den Rechtssätzen).

## Spannungen

Keine belegte Spannung.

## Befunde

* Nach der Altersregel vom 25. März 2023 endet das Amt mit dem letzten Tag des Monats, in dem das 65. Lebensjahr vollendet wird, nicht am Jahresende.
  Wann ein Lebensjahr vollendet ist, ist umstritten (`Grundlagen/Vollendung`: am Tag vor dem Geburtstag oder am Geburtstag). Wer am 2. März 1960 geboren ist,
  endet nach beiden Lesarten am 31. März 2025. Wer am 1. März 1960 geboren ist, hängt davon ab: `offen`.
* Seit 24. Juni 2025 besteht eine Prüfpflicht nur bei Betroffenheit oder öffentlichem Interesse; sonst steht die Prüfung im Ermessen.
  Ohne Zuständigkeit ist keine Prüfung geschuldet (Weiterleitung nach Abs 5).

## Annahmen

* Die Monatsregel gilt für die Vollendung ab dem 25. März 2023. Bei einer Vollendung bis 2022 hat die Jahresregel der Vorfassung das Amt am
  31. Dezember dieses Jahres beendet. Für eine Vollendung vom 1. Jänner bis 24. März 2023 fehlt eine Übergangsregel: bis 24. März 2023 `ja`,
  nach dem 31. Dezember 2023 `nein`, dazwischen `offen`. Gehen die zwei Lesarten der Vollendung verschieden aus, ist das Ergebnis `offen`.
* Die Prüfpflicht des § 3 Abs 1 hängt am Stichtag 24. Juni 2025 (Eingang der Beschwerde): davor galt sie für jede zuständige Beschwerde.
* Der Beginn der Drei-Monats-Frist (§ 3 Abs 3) ist der Zugang der Empfehlung. Der Text nennt keinen Anfang: Lesart.
* Ein Fristende an Samstag, Sonntag oder Feiertag rückt nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb gleich und steht fest; nur wo die beiden
  Regeln auseinandergehen (Karfreitag, 24. Dezember), bleibt es offen.
* Andere Gründe für das vorzeitige Ende (Verzicht, Abberufung, Tod; § 10 Abs 1 lit a, b, d) sind Tatsachen außerhalb dieses Moduls.

## Nicht modelliert

* § 1 Abs 1 und 2 (sechs Jahre, Wiederwahl, Ausschreibung, Anhörung der Präsidialkonferenz, Gelöbnis): Wahlverfahren. Die Amtsdauer von sechs Jahren
  wird nicht gerechnet, weil der Beginn (Wahl oder Angelobung) im Text nicht steht.
* § 2 (Beratung, Beschwerden, Anregungen, Akteneinsicht, Abs 4 Meldestelle nach dem Hinweisgeberrecht): Aufgaben ohne Frist.
* § 4 (Sprechtage), § 5 (Jahresbericht an den Landtag, Teilnahme an Ausschüssen), § 6 (Abgabenfreiheit), § 7 (Büro, Stellvertretung;
  Abs 3 Bekanntgabe des Personalbedarfs bis 1. Juli ist ein Termin der Landesorganisation ohne Rechtsfolge für Beschwerdeführer),
  § 8 (Geschäftsordnung), § 9 (Dienstverhältnis, Diensthoheit des Landtagspräsidenten): ohne Rechtsfolge, die dieses Modul rechnet.
* § 10 Abs 1 lit a, b, d und Abs 2 (Verzicht, Abberufung, Tod, Neuausschreibung): Tatsachen oder Verfahren außerhalb der Altersregel.
* § 11 (Datenschutz mit Ausnahmen für Akten und Dokumente): kein Fristbezug.
* § 12 (Inkrafttreten 1. Juli 2014): Geltung seit diesem Tag, im Modell vorausgesetzt.

## Geltungsbeginn

Inkrafttreten nach § 12: 1. Juli 2014. Die Monatsregel der Altersgrenze gilt in der Fassung seit 25. März 2023, davor die Jahresregel (siehe Annahmen); vor dem 1. Juli 2014 ist
das Ergebnis `offen`. Die Prüfpflicht gilt in der Fassung seit 24. Juni 2025, davor die Fassung seit 1. Juli 2018. Die Drei-Monats-Frist ist für
Empfehlungen vor dem 1. Juli 2018 (frühere Fassung nicht gelesen) und vom 24. Juni bis 21. November 2025 `offen`.

-/

-- Modultabelle: §§ 3, 10 Landesvolksanwalt, Tiroler, Gesetz: Altersgrenze, Prüfpflicht bei Beschwerden, Höchstfrist für Empfehlungen | `pruefung_ohne_zustaendigkeit`

namespace AustrianLawLean.TirLVAG

open AustrianLawLean.Grundlagen

/-- Der letzte Tag des Monats, in dem das 65. Lebensjahr nach der Lesart `l` vollendet wird (§ 10 Abs 1 lit c, Fassung seit 25. März 2023:
    „mit dem Ablauf des Monats, in dem … vollendet“). Welcher Tag die Vollendung ist, entscheidet `Vollendung.tag`: die Lesart `ablaufVortag` (Tag vor dem Geburtstag) oder `geburtstag`;
    nur bei Geburt am Monatsersten unterscheiden sie sich (`ablaufVortag`: am Vortag des Geburtstags). @key 20000560/p10/abs1/litc -/
def endeMonatsende (l : Vollendung.Lesart) (geburt : Datum) : Datum :=
  -- Vollendung.tag rechnet `ablaufVortag` (am Vortag des Geburtstags) oder `geburtstag`
  let v := Vollendung.tag l geburt 65
  Datum.mk v.jahr v.monat (Datum.tageImMonat v.jahr v.monat)

/-- Beginn der Fassung der Altersregel (LTI40049094). -/
def altersregelSeit : Datum := ⟨2023, 3, 25⟩

/-- Die früheste Lesart der Vollendung des 65. Lebensjahres (am Tag vor dem Geburtstag). -/
def vollendungFruehest (geburt : Datum) : Datum :=
  Vollendung.tag .ablaufVortag geburt 65

/-- Ergebnis der Altersregel nach einer Lesart der Vollendung. Vollendung bis 2022: Jahresregel der Vorfassung (`LTI40036250`); vom 1. Jänner bis
    24. März 2023: Übergang ohne Regel; ab 25. März 2023: Monatsregel. -/
def amtNachLesart (l : Vollendung.Lesart) (geburt stichtag : Datum) : Wertung.Wertung :=
  let v := Vollendung.tag l geburt 65
  if v.jahr ≤ 2022 then Wertung.Wertung.ofBool (Datum.le stichtag ⟨v.jahr, 12, 31⟩)
  else if Datum.lt v altersregelSeit then
    if Datum.lt stichtag altersregelSeit then .ja else if Datum.lt ⟨2023, 12, 31⟩ stichtag then .nein else .offen
  else Wertung.Wertung.ofBool (Datum.le stichtag (endeMonatsende l geburt))

/-- Besteht das Amt am `stichtag` noch, soweit nur die Altersregel zählt? `ja`: es besteht noch. `nein`: die Altersregel hat es beendet.
    `offen`: vor dem Inkrafttreten (1. Juli 2014), im Übergang 2023 oder wenn die zwei Lesarten der Vollendung verschieden ausgehen. Die übrigen
    Gründe des § 10 Abs 1 stehen nicht hier.
    @key 20000560/p10/abs1/litc
    @nicht-modelliert 20000560/p10/abs1/lita: Verzicht, wirksam mit dem Einlangen in der Landtagsdirektion; das Amt kann dadurch früher enden.
    @nicht-modelliert 20000560/p10/abs1/litb: Abberufung durch den Landtag nach Art 59 Abs 6 TLO; das Amt kann dadurch früher enden.
    @nicht-modelliert 20000560/p10/abs1/litd: Tod; das Amt endet dadurch früher.
    @nicht-modelliert 20000560/p10/abs2: Neuausschreibung und Betrauung bis zur Wahl: keine Frist im Text. -/
def amtNachAltersgrenze (geburt stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag ⟨2014, 7, 1⟩ then .offen
  else
    let a := amtNachLesart .ablaufVortag geburt stichtag
    if a = amtNachLesart .geburtstag geburt stichtag then a else .offen

/-- Beispiele. Geboren am 2. März 1960: die Vollendung fällt nach beiden Lesarten in den März 2025, im Amt bis 31. März 2025.
    Geboren am 1. März 1960: nach „Tag vor dem Geburtstag“ endet das Amt am 28. Februar 2025, nach „Geburtstag“ am 31. März 2025: `offen`.
    Vollendung im Juni 2015: nach der Jahresregel am
    31. Dezember 2015 beendet. Geboren am 10. Mai 1957: im Juni 2022 noch im Amt. Geboren am 28. März 1958: die Vollendung fällt auf den 27. oder 28. März 2023,
    also in die Fassung 2023; im März 2023 noch im Amt. -/
example : amtNachAltersgrenze ⟨1960, 3, 2⟩ ⟨2025, 3, 31⟩ = .ja ∧ amtNachAltersgrenze ⟨1960, 3, 2⟩ ⟨2025, 4, 1⟩ = .nein ∧
    amtNachAltersgrenze ⟨1960, 3, 1⟩ ⟨2025, 3, 1⟩ = .offen ∧ amtNachAltersgrenze ⟨1950, 6, 10⟩ ⟨2026, 1, 1⟩ = .nein ∧
    amtNachAltersgrenze ⟨1957, 5, 10⟩ ⟨2022, 6, 1⟩ = .ja ∧ amtNachAltersgrenze ⟨1958, 2, 10⟩ ⟨2023, 6, 1⟩ = .offen ∧
    amtNachAltersgrenze ⟨1958, 3, 28⟩ ⟨2023, 3, 31⟩ = .ja := by
  decide

/-- Ob der Landesvolksanwalt eine Beschwerde prüfen muss (§ 3 Abs 1 und 5). Nein, wenn die Beschwerde nicht in seine Zuständigkeit fällt
    (Weiterleitung nach Abs 5). Vor dem 1. Juli 2018 `offen` (frühere Fassung nicht gelesen). Sonst ja, wenn der Beschwerdeführer betroffen ist. Sonst entscheidet das öffentliche Interesse: es ist „jedenfalls“
    zu prüfen (ja); ohne es steht die Prüfung im Ermessen (nein: keine Pflicht, das Ermessen wird nicht gerechnet). Bis 23. Juni 2025 (`stichtag`)
    galt die Pflicht für jede zuständige Beschwerde (Fassung 2018, `LTI40040596`).
    @key 20000560/p3/abs1
    @key 20000560/p3/abs5
    @nicht-modelliert 20000560/p3/abs2: Hinwirken auf Abhilfe: ohne Frist und ohne Zahl.
    @nicht-modelliert 20000560/p3/abs4: Mitteilung des Ergebnisses an den Beschwerdeführer: ohne Frist. -/
def pruefungPflicht (stichtag : Datum) (zustaendig betroffen : Bool) (oeffentlich : Wertung.Wertung) : Wertung.Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 1⟩ then .offen
  else if !zustaendig then .nein
  else if Datum.lt stichtag ⟨2025, 6, 24⟩ then .ja
  else if betroffen then .ja
  else oeffentlich

/-- Ab dem 1. Juli 2018 besteht ohne Zuständigkeit keine Prüfpflicht, unabhängig von Betroffenheit und öffentlichem Interesse. -/
theorem pruefung_ohne_zustaendigkeit (s : Datum) (b : Bool) (o : Wertung.Wertung) (h : Datum.lt s ⟨2018, 7, 1⟩ = false) :
    pruefungPflicht s false b o = .nein := by
  simp [pruefungPflicht, h]

/-- Anwendung auf einen Tag. -/
example : pruefungPflicht ⟨2026, 1, 1⟩ false true .ja = .nein := pruefung_ohne_zustaendigkeit _ _ _ (by decide)

/-- Beispiele: betroffen, ja; öffentliches Interesse, ja; weder noch, nein (Ermessen); vor dem 24. Juni 2025, ja für jede zuständige Beschwerde. -/
example : pruefungPflicht ⟨2026, 1, 1⟩ true false .ja = .ja ∧ pruefungPflicht ⟨2026, 1, 1⟩ true false .nein = .nein ∧
    pruefungPflicht ⟨2026, 1, 1⟩ true false .offen = .offen ∧ pruefungPflicht ⟨2026, 1, 1⟩ true true .nein = .ja ∧
    pruefungPflicht ⟨2024, 1, 1⟩ true false .nein = .ja := by
  decide

/-- Frist, binnen der die zuständige Stelle einer Empfehlung entspricht oder schriftlich begründet, warum nicht (§ 3 Abs 3: „längstens aber
    binnen drei Monaten“). Das ist eine Höchstfrist; „möglichst rasch“ wird nicht gerechnet. Der Text nennt den Anfang nicht; `zugang`
    (Zugang der Empfehlung) ist Lesart. Zählweise: drei Kalendermonate nach dem Tag (`Datum.plusMonate`, fehlt der Tag, der letzte des Zielmonats).
    Das Ende hängt an der offenen Frage eines freien Tags.
    @key 20000560/p3/abs3 -/
def empfehlungsfrist (zugang : Datum) : Fristende.Ende :=
  Fristende.endeAvgOderArt5 (Datum.plusMonate zugang 3)

/-- Ob eine Frist von `beginn` bis `ende` den Zeitraum 22. März bis 30. April 2020 berührt (COVID-19-Gesetze): dann ist das Ende `offen`. -/
def beruehrtFruehjahr2020 (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Ob die Stelle am Tag `tag` noch rechtzeitig entspricht oder begründet (§ 3 Abs 3). Für Empfehlungen vor dem 1. Juli 2018 und vom
    24. Juni bis 21. November 2025 `offen` (siehe Geltungsbeginn); eine Frist im Zeitraum 22. März bis 30. April 2020 ist `offen`. -/
def empfehlungRechtzeitig (zugang tag : Datum) : Wertung.Wertung :=
  if Datum.lt zugang ⟨2018, 7, 1⟩ || Datum.lt tag zugang
      || (Datum.le ⟨2025, 6, 24⟩ zugang && Datum.lt zugang ⟨2025, 11, 22⟩) || beruehrtFruehjahr2020 zugang (Datum.plusMonate zugang 3) then .offen
  else (empfehlungsfrist zugang).rechtzeitig tag.toTag

/-- Beispiel: Zugang Montag, 2. März 2026. Drei Monate später ist Dienstag, 2. Juni 2026 (kein freier Tag); am 3. Juni ist es zu spät. -/
example : empfehlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧ empfehlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein := by
  decide

/-- Ränder der nicht gelesenen bzw. offenen Zeiträume. -/
example : empfehlungRechtzeitig ⟨2025, 6, 23⟩ ⟨2025, 7, 1⟩ = .ja ∧ empfehlungRechtzeitig ⟨2025, 6, 24⟩ ⟨2025, 7, 1⟩ = .offen ∧
    empfehlungRechtzeitig ⟨2025, 11, 21⟩ ⟨2025, 12, 1⟩ = .offen ∧ empfehlungRechtzeitig ⟨2025, 11, 22⟩ ⟨2025, 12, 1⟩ = .ja ∧
    empfehlungRechtzeitig ⟨2018, 6, 30⟩ ⟨2018, 7, 2⟩ = .offen := by
  decide

end AustrianLawLean.TirLVAG
