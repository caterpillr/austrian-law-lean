import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Tiroler Landesvolksanwaltsgesetz: Altersgrenze, Prüfpflicht bei Beschwerden, Frist für Empfehlungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesvolksanwalt, Tiroler, Gesetz (Gesetzesnummer 20000560), Gesamtfassung vom 2. Jänner 2027
(Zwischenspeicher des Projekts, abgerufen am 2. Jänner 2027).
Fassung: § 3 (`LTI40053534`), § 10 (`LTI40049094`). Seit 22. November 2025 gilt § 3 in dieser Fassung, seit 25. März 2023 § 10.
Vorfassungen zum Vergleich gelesen: § 10 bis 24. März 2023 (`LTI40036250`): „mit dem Ablauf des 31. Dezember des Jahres, in dem er das
65. Lebensjahr vollendet“. § 3 bis 21. November 2025 (`LTI40052507`): die Abfrage zeigt dort nur Abs 1 und 2 (Hinwirken auf Abhilfe);
die Empfehlungsregel mit drei Monaten steht in der Fassung bis 2025 als Abs 2 (`LTI40040596`). Ob der Text bis 21. November 2025
die Regel schon hatte, ist **offen**: die Abfrage dieser Fassung war unvollständig; die Frist hier gilt nach der heutigen Fassung.

**§ 10 Abs 1 lit c:** Die Funktion endet vorzeitig „mit dem Ablauf des Monats, in dem der Landesvolksanwalt sein 65. Lebensjahr vollendet“.
**§ 3 Abs 1:** Jede Beschwerde ist „unverzüglich zu prüfen, sofern der Beschwerdeführer vom behaupteten Missstand betroffen ist“; ist er nicht
betroffen, „steht es im Ermessen“ des Landesvolksanwalts; „jedenfalls“ zu prüfen, wenn „ein öffentliches Interesse“ besteht.
**§ 3 Abs 3:** Die zuständige Stelle hat der Empfehlung „möglichst rasch, längstens aber binnen drei Monaten, zu entsprechen“ oder binnen
derselben Frist schriftlich zu begründen, warum nicht.

Rechtsprechung: Keine. Die RIS-Abfrage nach „Landesvolksanwalt“ (Vwgh, Lvwg, Vfgh, Justiz) ergab am 2. Jänner 2027 keinen Treffer.

## Spannungen

Keine belegte Spannung.

## Befunde

* Nach der Altersregel vom 25. März 2023 endet das Amt mit dem letzten Tag des Monats, in dem das 65. Lebensjahr vollendet wird, nicht am Jahresende.
  Wann ein Lebensjahr vollendet ist, ist umstritten (`Grundlagen/Vollendung`: am Tag vor dem Geburtstag oder am Geburtstag). Wer am 2. März 1960 geboren ist,
  endet nach beiden Lesarten am 31. März 2025. Wer am 1. März 1960 geboren ist, hängt davon ab: `offen`.
* Die Prüfung einer Beschwerde ist nie ausgeschlossen: ohne Betroffenheit und ohne öffentliches Interesse steht sie im Ermessen, das
  der Text nicht näher bestimmt (`offen`).

## Annahmen

* Die Altersregel gilt für die Vollendung ab dem 25. März 2023. Für eine Vollendung davor gibt das Gesetz keine Übergangsregel (§ 12
  regelt nur das Inkrafttreten 2014); das Modell sagt dort `offen`, weil die frühere Jahresregel gelten könnte.
* Der Beginn der Drei-Monats-Frist (§ 3 Abs 3) ist der Zugang der Empfehlung. Der Text nennt keinen Anfang: Lesart.
* Ob ein Fristende auf einen freien Tag rückt, bleibt offen, solange nicht feststeht, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt.
* Andere Gründe für das vorzeitige Ende (Verzicht, Abberufung, Tod; § 10 Abs 1 lit a, b, d) sind Tatsachen außerhalb dieses Moduls.

## Nicht modelliert

* § 1 Abs 1 und 2 (sechs Jahre, Wiederwahl, Ausschreibung, Anhörung der Präsidialkonferenz, Gelöbnis): Wahlverfahren, keine Rechnung mit Daten.
  Die Dauer von sechs Jahren steht im Text; ob sie ab Wahl oder ab Angelobung läuft, sagt er nicht.
* § 2 (Beratung, Beschwerden, Anregungen, Akteneinsicht, Abs 4 Meldestelle nach dem Hinweisgeberrecht): Aufgaben ohne Frist.
* § 3 Abs 2, 4, 5 (Hinwirken, Mitteilung an den Beschwerdeführer, Weiterleitung): ohne Zahl und Frist.
* § 4 (Sprechtage), § 5 (Jahresbericht an den Landtag, Teilnahme an Ausschüssen), § 6 (Abgabenfreiheit), § 7 (Büro, Stellvertretung,
  Personalanforderung bis 1. Juli), § 8 (Geschäftsordnung), § 9 (Dienstverhältnis, Diensthoheit des Landtagspräsidenten): ohne Rechtsfolge, die
  dieses Modul rechnet.
* § 10 Abs 1 lit a, b, d und Abs 2 (Verzicht, Abberufung, Tod, Neuausschreibung): Tatsachen oder Verfahren außerhalb der Altersregel.
* § 11 (Datenschutz mit Ausnahmen für Akten und Dokumente): kein Fristbezug.
* § 12 (Inkrafttreten 1. Juli 2014): Geltung seit diesem Tag, im Modell vorausgesetzt.

## Geltungsbeginn

Inkrafttreten nach § 12: 1. Juli 2014. Die Altersregel gilt in der Fassung seit 25. März 2023; davor `offen` (siehe Annahmen). Die Drei-Monats-Frist gilt in der heutigen Fassung.

-/

-- Modultabelle: §§ 3, 10 Landesvolksanwalt, Tiroler, Gesetz: Altersgrenze, Prüfpflicht bei Beschwerden, Empfehlungsfrist | `pruefung_nie_nein`

namespace AustrianLawLean.TirLVAG

open AustrianLawLean.Grundlagen

/-- Der letzte Tag des Monats, in dem das 65. Lebensjahr nach der Lesart `l` vollendet wird (§ 10 Abs 1 lit c, Fassung seit 25. März 2023:
    „mit dem Ablauf des Monats, in dem … vollendet“). Welcher Tag die Vollendung ist, entscheidet `Vollendung.tag`: die Lesart `ablaufVortag` (Tag vor dem Geburtstag) oder `geburtstag`;
    nur bei Geburt am Monatsersten unterscheiden sie sich (`ablaufVortag`: am Vortag des Geburtstags). @key 20000560/p10/abs1/litc -/
def endeMonatsende (l : Vollendung.Lesart) (geburt : Datum) : Datum :=
  let v := Vollendung.tag l geburt 65
  Datum.mk v.jahr v.monat (Datum.tageImMonat v.jahr v.monat)

/-- Beginn der Fassung der Altersregel (LTI40049094). -/
def altersregelSeit : Datum := ⟨2023, 3, 25⟩

/-- Der erste Tag des Monats, in dem das 65. Lebensjahr nach der frühesten Lesart vollendet wird. -/
def vollendungMonatsanfang (geburt : Datum) : Datum :=
  let v := Vollendung.tag .ablaufVortag geburt 65
  Datum.mk v.jahr v.monat 1

/-- Besteht das Amt am `stichtag` noch, soweit nur die Altersregel zählt? `ja`: ja, es besteht noch. `nein`: die Altersregel hat es beendet.
    `offen`, wenn die Vollendung vor dem 25. März 2023 liegt (dann könnte die Jahresregel der Vorfassung gelten; eine Übergangsregel fehlt)
    oder wenn die zwei Lesarten der Vollendung verschieden ausgehen. Die übrigen Gründe des § 10 Abs 1 stehen nicht hier.
    @key 20000560/p10/abs1/litc -/
def amtNachAltersgrenze (geburt stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt (vollendungMonatsanfang geburt) altersregelSeit then .offen
  else Vollendung.einig (fun l => Datum.le stichtag (endeMonatsende l geburt))

/-- Beispiele. Geboren am 2. März 1960: die Vollendung fällt nach beiden Lesarten in den März 2025, im Amt bis 31. März 2025.
    Geboren am 1. März 1960: nach „Tag vor dem Geburtstag“ endet das Amt am 28. Februar 2025, nach „Geburtstag“ am 31. März 2025: `offen`.
    Vollendung im Juni 2015, also vor der Fassung 2023: `offen`. -/
example : amtNachAltersgrenze ⟨1960, 3, 2⟩ ⟨2025, 3, 31⟩ = .ja ∧ amtNachAltersgrenze ⟨1960, 3, 2⟩ ⟨2025, 4, 1⟩ = .nein ∧
    amtNachAltersgrenze ⟨1960, 3, 1⟩ ⟨2025, 3, 1⟩ = .offen ∧ amtNachAltersgrenze ⟨1950, 6, 10⟩ ⟨2026, 1, 1⟩ = .offen := by
  decide

/-- Ob der Landesvolksanwalt eine Beschwerde prüfen muss (§ 3 Abs 1): `ja`, wenn der Beschwerdeführer betroffen ist oder ein öffentliches
    Interesse besteht. Sonst steht die Prüfung im Ermessen des Landesvolksanwalts: `offen`, weil der Text dafür kein Kriterium nennt.
    @key 20000560/p3/abs1 -/
def pruefungPflicht (betroffen oeffentlichesInteresse : Bool) : Wertung.Wertung :=
  if betroffen || oeffentlichesInteresse then .ja else .offen

/-- Eine Prüfung ist nie ausgeschlossen: das Modell sagt nie „nein“. -/
theorem pruefung_nie_nein (b o : Bool) : pruefungPflicht b o ≠ .nein := by
  cases b <;> cases o <;> decide

/-- Beispiele: betroffen, ja; nicht betroffen, aber öffentliches Interesse, ja; weder noch, Ermessen, offen. -/
example : pruefungPflicht true false = .ja ∧ pruefungPflicht false true = .ja ∧ pruefungPflicht false false = .offen := by
  decide

/-- Frist, binnen der die zuständige Stelle einer Empfehlung entspricht oder schriftlich begründet, warum nicht (§ 3 Abs 3: „längstens aber
    binnen drei Monaten“). Der Text nennt den Anfang nicht; `zugang` (Zugang der Empfehlung) ist Lesart. Zählweise: drei Kalendermonate
    nach dem Tag (`Datum.plusMonate`, fehlt der Tag, der letzte des Zielmonats). Das Ende hängt an der offenen Frage eines freien Tags.
    @key 20000560/p3/abs3 -/
def empfehlungsfrist (zugang : Datum) : Fristende.Ende :=
  Fristende.endeAvgOderArt5 (Datum.plusMonate zugang 3)

/-- Ob eine Frist von `beginn` bis `ende` den Zeitraum 22. März bis 30. April 2020 berührt (COVID-19-Gesetze): dann ist das Ende `offen`. -/
def beruehrtFruehjahr2020 (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Ob die Stelle am Tag `tag` noch rechtzeitig entspricht oder begründet (§ 3 Abs 3). Vor 2000 rechnet das Modell nicht (`Datum.toTag`
    zählt ab 2000); eine Frist im Zeitraum 22. März bis 30. April 2020 ist `offen`. -/
def empfehlungRechtzeitig (zugang tag : Datum) : Wertung.Wertung :=
  if Datum.lt zugang ⟨2000, 1, 1⟩ || Datum.lt tag ⟨2000, 1, 1⟩ || beruehrtFruehjahr2020 zugang (Datum.plusMonate zugang 3) then .offen
  else (empfehlungsfrist zugang).rechtzeitig tag.toTag

/-- Beispiel: Zugang Montag, 2. März 2026. Drei Monate später ist Dienstag, 2. Juni 2026 (kein freier Tag); am 3. Juni ist es zu spät. -/
example : empfehlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧ empfehlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein := by
  decide

end AustrianLawLean.TirLVAG
