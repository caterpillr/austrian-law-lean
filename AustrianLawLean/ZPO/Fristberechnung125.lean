import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Fristberechnung, Fristlauf und Hemmung der Notfristen (§§ 125, 126, 222 ZPO)

Das Modul erfasst die Berechnung nach Tagen, Wochen, Monaten und Jahren samt dem Kalendertag als Fristende (§ 125), den ungehinderten Lauf der gesetzlichen und richterlichen Fristen und das Fristende an einem Samstag, Sonntag, Feiertag oder Karfreitag (§ 126) und die Hemmung der Notfristen im Rechtsmittelverfahren zwischen 15. Juli und 17. August sowie 24. Dezember und 6. Jänner samt ihren Ausnahmen (§ 222). Bausteine aus `Bevollmaechtigte34` (`tagesfristEnde`) und `Grundlagen.Fristende` (`Regel`, `Ende`, `Ende.aus`) werden verwendet, nicht neu gebaut. Die Notfristen rechnen fest nach `Regel.zpo126` (RS0036589); einen offenen Parameter für den Rahmen der Verschiebung gibt es nicht mehr (früher Issue #1176). Die Module mit Notfristen im Rechtsmittelverfahren (`Berufungsbeantwortung468`, `Revisionserhebung505`, `Revisionsverfahren508`, `Rekursverfahren521`, `Notfristen464`) rechnen ihre Fristen mit `notfristEndeTag` über die Lage nach § 222 (`Notfristlage`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 125 (`NOR12020258`), § 126 (`NOR40138482`), § 222 (`NOR40124564`).

Zitate:
* **§ 125 ZPO:**
  * § 125 Abs 1: „Bei Berechnung einer Frist, welche nach Tagen bestimmt ist, wird der Tag nicht mitgerechnet, in welchen der Zeitpunkt oder die Ereignung fällt, nach der sich der Anfang der Frist richten soll.“
  * § 125 Abs 2 Satz 1: „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablaufe desjenigen Tages der letzten Woche oder des letzten Monates, welcher durch seine Benennung oder Zahl dem Tage entspricht, an welchem die Frist begonnen hat.“
  * § 125 Abs 2 Satz 2: „Fehlt dieser Tag in dem letzten Monate, so endet die Frist mit Ablauf des letzten Tages dieses Monates.“
  * § 125 Abs 3: „Das Ende einer Frist kann auch durch Angabe eines bestimmten Kalendertages bezeichnet werden.“
* **§ 126 ZPO:**
  * § 126 Abs 1: „Der Beginn und Lauf von gesetzlichen und richterlichen Fristen werden durch Samstage, Sonntage, Feiertage oder den Karfreitag nicht behindert.“
  * § 126 Abs 2: „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“
* **§ 222 ZPO:**
  * § 222 Abs 1 Satz 1: „Zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner werden die Notfristen im Berufungs- und Revisionsverfahren sowie im Rekurs- und Revisionsrekursverfahren gehemmt.“
  * § 222 Abs 1 Satz 2: „Fällt der Anfang dieses Zeitraums in den Lauf einer solchen Notfrist oder der Beginn einer solchen Notfrist in diesen Zeitraum, so wird die Notfrist um die ganze Dauer oder um den bei ihrem Beginn noch übrigen Teil dieses Zeitraums verlängert.“
  * § 222 Abs 2 Satz 1: „Auf den Anfang und den Ablauf der Notfristen im Berufungs- und Revisionsverfahren gegen Versäumungs- und Anerkenntnisurteile hat der Zeitraum nach Abs. 1 keinen Einfluss.“
  * § 222 Abs 2 Satz 2: „Gleiches gilt für das Berufungs- und Revisionsverfahren sowie das Rekurs- und Revisionsrekursverfahren in“ mit den Ziffern 1 bis 10 (Wechselstreitigkeiten; Fortsetzung eines angefangenen Baues; Besitzstörung; Unterhalt und Pflichten gegenüber der Mutter eines unehelichen Kindes; die in den §§ 35 bis 37 EO bezeichneten Streitigkeiten; einstweilige Verfügungen; Verfahrenshilfesachen; Beweissicherung; Wiedereinsetzung; Ablehnung von Richtern und anderen gerichtlichen Organen).
  * § 222 Abs 3: „Für Tagsatzungen, die in den Zeitraum nach Abs. 1 fallen, ist der Erstreckungsgrund nach § 134 Z 1 verwirklicht, wenn sich die unvertretene Partei oder der Vertreter der Partei zum Zeitpunkt der Tagsatzung auf Urlaub befindet und der Antrag unverzüglich, spätestens binnen einer Woche nach Zustellung der Ladung gestellt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "ZPO §125"`, `"ZPO §126"` und `"ZPO §222"` (Justiz, 19. Dezember 2026; § 125 und § 126: je 10 bzw. 9 Rechtssätze, § 222: 6 Rechtssätze, jeweils gelesen; VwGH und VfGH nicht abgefragt).

* **OGH RS0108338** (`ECLI:AT:OGH0002:1997:RS0108338`): »Die Vorschrift des § 125 Abs 2 ZPO geht von dem Normalfall aus, daß der Tag, in welchen das Ereignis fällt, das den Fristenlauf auslöst, der betreffenden Partei nicht mehr ganz zur Verfügung steht und daher analog der Vorschrift des § 125 Abs 1 ZPO über die Berechnung einer nach Tagen bestimmten Frist nicht mitzurechnen ist (vgl SZ 57/65).« Das Modell rechnet Wochen-, Monats- und Jahresfristen deshalb vom Tag des auslösenden Ereignisses (Beginntag) aus, ohne diesen Tag mitzuzählen.
* **OGH RS0036530** (`ECLI:AT:OGH0002:1984:RS0036530`): »§ 125 ZPO enthält für nach Wochen, Monaten oder Jahren bestimmte Fristen keine Regelung über den Beginn, sondern nur über den Ablauf der Frist und sagt nichts darüber aus, ob der Tag, mit dem die Frist beginnt, mitzuzählen ist. Für den Beginn der Berufungsfrist ist die Aussage aber im § 464 Abs 2 ZPO enthalten: Sie beginnt am Tag der Zustellung der schriftlichen Ausfertigung des Urteils und endet an einem gleich bezeichneten Tag.«
* **OGH RS0036589** (`ECLI:AT:OGH0002:1981:RS0036589`): »§ 126 Abs 2 ZPO gilt auch für die Frist des § 534 Abs 1 ZPO.« Das gilt für eine Notfrist (Klagefrist der Nichtigkeitsklage); das Modell wendet § 126 Abs 2 deshalb auch auf die Notfristen des § 222 an.
* **OGH RS0036576** (`ECLI:AT:OGH0002:1979:RS0036576`): »Die Bestimmung des § 126 Abs 2 ZPO, wonach dann, wenn das Ende einer Frist auf einen Sonntag oder Feiertag fällt, der nächste Werktag als letzter Tag der Frist anzusehen ist, findet in Grundbuchssachen keine Anwendung.« Grundbuchssachen sind nicht modelliert; der Rechtssatz zeigt, dass der Anwendungsbereich von § 126 Abs 2 nach dem Verfahren gefragt wird. Für die Fristen dieses Pakets (Notfristen, § 464 Abs 1, § 248 Abs 2, § 505 Abs 2 und andere gesetzliche Fristen der ZPO) gilt § 126 Abs 2 ohne Frage (RS0036589); ein Parameter dafür ist nicht nötig.
* **OGH RS0127140** (`ECLI:AT:OGH0002:2011:RS0127140`): »Die Verwendung der Präposition "zwischen" in § 222 Abs 1 ZPO (idF Budgetbegleitgesetz 2011) schließt ein Verständnis dahin, dass von dieser Formulierung auch der Anfangs- und Endtermin umfasst ist, keineswegs aus. Der 15. Juli und der 17. August sind daher jeweils mitzuzählen.« Das gilt für den 15. Juli und den 17. August; dass der 24. Dezember und der 6. Jänner ebenso mitzählen, ist eine **Analogie** (gleicher Satz, gleiche Präposition).
* **OGH RS0036272** (`ECLI:AT:OGH0002:1993:RS0036272`): »Die Frist wird in ihrem Ablauf gehemmt, die Zustellung gilt aber sehr wohl als in den Gerichtsferien vollzogen. Es besteht keinerlei Grundlage dafür, erst den ersten Tag nach den Gerichtsferien, als den Tag der Zustellung zu behandeln, von dem an (§ 464 Abs 2 ZPO) die Frist nach § 125 ZPO zu berechnen ist.« Der Rechtssatz erging zur früheren Fassung („Gerichtsferien“); das Modell übernimmt daraus nur, dass der Beginntag der Zustellungstag bleibt.
* **OGH RS0108288** (`ECLI:AT:OGH0002:1997:RS0108288`): »Da gemäß § 224 Abs 1 Z 6 ZPO Angelegenheiten im Zusammenhang mit einstweiligen Verfügungen Ferialsachen kraft Gesetzes sind, tritt durch den Beginn der Sommergerichtsferien am 15. Juli 1997 gemäß § 222 ZPO keine Verlängerung der Rechtsmittelfrist ein.« Der Rechtssatz zählt nach früherem Stand (§ 224); die heutige Ausnahme steht in § 222 Abs 2 Satz 2 Z 6.
* **OGH RS0037393** (`ECLI:AT:OGH0002:1920:RS0037393`): »Für die Anwendung des § 225 Abs 2 ZPO ist nur maßgebend, daß das Urteil I.Instanz ein Versäumnisurteil ist; diese Bestimmung gilt für die Frist zur Erhebung der Revision auch dann, wenn bei der Berufungsverhandlung beide Teile vertreten waren.« Sehr alter Rechtssatz zu § 225; das Modell macht daraus keine Bedingung des heutigen § 222 Abs 2.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginntag bei Wochen-, Monats- und Jahresfristen (§ 125 Abs 2):** Der Text knüpft das Ende an den Tag, ‚an welchem die Frist begonnen hat‘, und sagt nicht, ob der Beginntag mitzählt; der Oberste Gerichtshof rechnet vom Tag des auslösenden Ereignisses aus, ohne ihn mitzuzählen (RS0108338, RS0036530). Das Modell folgt dem; ein Beginntag, der mitzählte, ergäbe ein um einen Tag früheres Ende.
* **Rahmen von § 126 Abs 2:** § 126 Abs 2 gilt für die gesetzlichen Fristen der ZPO, auch die Notfristen (RS0036589); Ausnahmen wie die Grundbuchssachen (RS0036576) sind nicht modelliert. Die Module rechnen deshalb fest nach `Regel.zpo126` und führen keinen offenen Parameter für den Rahmen (der frühere Baustein `endeNachAbs2` wurde entfernt, weil ihn kein Modul benutzte).
* **24. Dezember und 6. Jänner in § 222 Abs 1:** Der Rechtssatz zu „zwischen“ nennt nur den 15. Juli und den 17. August (RS0127140); die Übertragung auf den zweiten Zeitraum ist eine Analogie.
* **‚Anfang dieses Zeitraums‘ bei einem zweiten Zeitraum (§ 222 Abs 1 Satz 2):** Ob der Anfang des Winterzeitraums „in den Lauf“ einer schon um den Sommerzeitraum verlängerten Frist fällt, sagt der Text nicht; das Modell rechnet die Zeiträume nacheinander mit dem jeweils verlängerten Ende (Lesart).
* **Erstreckungsgrund in § 222 Abs 3:** Verwirklicht ist der Grund nach dem Wortlaut „wenn“ Urlaub und rechtzeitiger Antrag vorliegen; ob das Gericht darüber hinaus nach § 134 Z 1 erstrecken darf, regelt Abs 3 nicht (‚nicht geregelt‘).

## Befunde

* **Tagesfristen (`tagesfrist_beginntag_zaehlt_nicht`, `tagesfrist_letzter_tag_zaehlt`):** Der Ereignistag zählt nicht mit, der letzte Tag der Frist ist der `n`-te Tag danach; eine Frist von null Tagen gibt es nicht (`tagesfrist_null_tage_nicht`).
* **Wochen, Monate, Jahre (`wochenfrist_gleiche_benennung`, `monatsfrist_klemmt`, `monatsfrist_beispiele`):** Das Ende fällt auf den gleich benannten Wochentag, bei Monaten und Jahren auf den Tag gleicher Zahl, fehlt er, auf den letzten Tag des Monats.
* **Kalendertag als Ende (`bestimmter_tag_unabhaengig_vom_ereignis`):** Wird das Ende durch einen Kalendertag bezeichnet, ist es unabhängig vom Ereignis.
* **Lauf (`lauf126_unabhaengig_vom_freien_tag`):** Samstage, Sonntage, Feiertage und der Karfreitag verlängern gesetzliche und richterliche Fristen nicht; für andere Fristen regelt Abs 1 nichts.
* **Fristende (`samstag_zpo126_gegen_abgb903`):** Fällt das rechnerische Ende auf Samstag, den 28. November 2026, endet die Frist unter § 126 Abs 2 am Montag, den 30. November; nach § 903 Satz 3 ABGB bliebe es beim Samstag.
* **Hemmung (`hemmung222_sommer_beispiele`, `hemmung222_beginn_im_zeitraum`, `hemmung222_ohne_beruehrung`):** Fällt der Anfang eines Zeitraums in den Lauf, verlängert sich die Notfrist um die ganze Dauer (34 Tage im Sommer, 14 Tage im Winter); beginnt sie im Zeitraum, nur um den übrigen Teil; sonst bleibt sie gleich.
* **Lage und Fristende (`notfristEndeTag_beispiele`, `notfristEndeTag_wie_im_verfahren`, `notfristEndeTag_ohne_hemmung`):** Die Module mit Notfristen im Rechtsmittelverfahren (`Berufungsbeantwortung468`, `Revisionserhebung505`, `Revisionsverfahren508`, `Rekursverfahren521`, `Notfristen464`) rechnen mit `notfristEndeTag` und der `Notfristlage` (Verfahrensart, Versäumungs- oder Anerkenntnisurteil): gehemmt (Zustellung 1. Juli 2026: Ende 1. September), außer in den Ausnahmen des Abs 2 (Ende 29. Juli); der Satz `notfristEndeTag_wie_im_verfahren` zeigt, dass der Tag das Ende von `notfristEndeImVerfahren` ist.
* **Anwendungsbereich (`hemmung222_notfrist_nur_im_rechtsmittelverfahren`, `hemmung222_ausnahmen`):** Nur Notfristen im Berufungs-, Revisions-, Rekurs- und Revisionsrekursverfahren werden gehemmt, nicht gegen Versäumungs- und Anerkenntnisurteile (Berufung, Revision) und nicht in den Verfahren der Z 1 bis 10.
* **Erstreckung (`erstreckung222_beispiele`):** Urlaub und ein Antrag binnen einer Woche verwirklichen den Grund, soweit er unverzüglich gestellt wird (Wertung).

**Annahmen:** Zeiten sind ganze Tage (`Tag`: Tageszahl, `AVG.Fristen.tagNr`, 0 ist der 1. Jänner 1600). Das Ende einer Frist ist der letzte Tag; die Tage der Hemmung zählen nicht mit. Das Fristende nach der Hemmung rückt nach `Regel.zpo126`. Die Verschiebung des Beginns durch einen Antrag auf Beigebung eines Rechtsanwalts (§ 464 Abs 3, § 73 Abs 2) steht in `Notfristen464`.

## Mutationstest

`tools/mutiere.py`: 114 Mutanten, 98 gültig, 93 getötet, 5 überlebt, 16 ungültig (nach Ergänzung der Sätze `hemmung222_grenzen`, `hemmung222_mehrere_zeitraeume`, `zeitraeume_beispiele` und `letzterTag_beispiele`, die im ersten Lauf 16 Überlebende töten). Die fünf Überlebenden sind gleichwertig: (1) `winter`: Monat 0 statt 1 gibt denselben Tag (`tagNr 2027 0 6 = tagNr 2027 1 6`, `Datum.toTag` behandelt Monat 0 wie Jänner); (2) und (3) `zeitraeume`: Ein anderer oder fehlender Sommer des Vorjahres ändert nichts, weil ein Zeitraum vor dem Jahr des Beginns weder den Beginn einschließt noch nach ihm anfängt; (4) `verlaengertUm`: `b < z.2` statt `b ≤ z.2` gibt am letzten Tag des Zeitraums ebenfalls `e` (der übrige Teil ist 0); (5) `b ≤ z.1` statt `b < z.1` in der zweiten Bedingung ändert nichts, weil bei `b = z.1` schon die erste greift. Sätze ohne brechenden Mutanten (2 von 25): `lauf126_unabhaengig_vom_freien_tag`, `lauf126_arten`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `behindertDurchFreienTag` (drei Zweige), `hemmungsende` (Anfangswert und Jahr).

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def notfristEnde --def notfristEndeImVerfahren --def notfristEndeTag`, `-j 2`):** 12 Mutanten, 11 gültig, 11 getötet, 0 überlebt, 1 ungültig (Fehler in einer Definition). `notfristEndeTag_beispiele` und `notfristEndeImVerfahren_beispiele` brechen die Mutanten der Hemmung und der Ausnahmen.

## Nicht modelliert

* Die Länge anderer Fristen (§ 128 Abs 1: Verlängerung), die Tagsatzungsfristen der §§ 130 ff. und die Erstreckung der Tagsatzung selbst (§ 134, `TagsatzungErstreckung`).
* Postlauf und Zeitpunkt des Einlangens (RS0127420, RW0000527 zu Telefax und ERV): nicht abgefragt als Teil des Modells.
* Vor den Arbeits- und Sozialgerichten ist § 222 ZPO nicht anzuwenden (§ 39 Abs 4 ASGG, `NOR40124905`): Diese Verfahren rechnet das Modul nicht richtig, wenn
  die Hemmung dort mitgerechnet wird.
* Die früheren Gerichtsferien (RS0036565, RS0036550, RS0036586, RS0036496): Rechtssätze zur früheren Fassung, nur gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 125, 126, 222 ZPO, OGH RS0108338, RS0127140 | `tagesfrist_beginntag_zaehlt_nicht`, `hemmung222_beginn_im_zeitraum`, `samstag_zpo126_gegen_abgb903`

namespace AustrianLawLean.ZPO.Fristberechnung125

open AustrianLawLean.AVG.Fristen (Tag tagNr wtNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag beginnNach)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 125: Berechnung der Fristen -/

/-- Ein gültiger Kalendertag (`Datum.gueltig`): ein unmögliches Datum (31. Februar) lässt sich nicht eingeben.
    * Keine Stelle des Gesetzes; Baustein. -/
abbrev Kalendertag := { d : Datum // d.gueltig = true }

/-- Zählt der Tag `t` zu einer nach Tagen bestimmten Frist von `tage` Tagen, wenn sich der Anfang der Frist nach einem Ereignis am Tag
    `ereignis` richtet? Der Tag des Ereignisses zählt nicht mit; mitgerechnet werden die `tage` Tage danach.
    * @key p125/abs1 -/
def tagZaehltMit (ereignis tage t : Tag) : Bool := decide (ereignis < t ∧ t ≤ ereignis + tage)

/-- Der letzte Tag einer nach Tagen bestimmten Frist: der `tage`-te Tag nach dem Ereignistag; eine Frist von null Tagen hat keinen
    letzten Tag (`none`, unmögliche Eingabe).
    * @key p125/abs1 -/
def letzterTagNachTagen (ereignis tage : Tag) : Option Tag :=
  if tage = 0 then none else some (ereignis + tage)

/-- Das Ende einer nach Wochen bestimmten Frist, die am Tag `beginn` begonnen hat: der gleich benannte Wochentag in der letzten Woche
    (`7 * wochen` Tage später); null Wochen gibt es nicht (`none`).
    * @key p125/abs2/satz1 -/
def wochenfristEnde (beginn : Tag) (wochen : Nat) : Option Tag :=
  if wochen = 0 then none else some (beginn + 7 * wochen)

/-- Das Ende einer nach Monaten bestimmten Frist, die am Kalendertag `beginn` begonnen hat: der Tag gleicher Zahl im letzten Monat; fehlt
    dieser Tag in dem letzten Monat, der letzte Tag dieses Monats (Klemmregel `Datum.plusMonate`); null Monate gibt es nicht.
    * @key p125/abs2/satz1
    * @key p125/abs2/satz2 -/
def monatsfristEnde (beginn : Kalendertag) (monate : Nat) : Option Datum :=
  if monate = 0 then none else some (Datum.plusMonate beginn.1 monate)

/-- Das Ende einer nach Jahren bestimmten Frist (Klemmregel für den 29. Februar); null Jahre gibt es nicht.
    * @key p125/abs2/satz1
    * @key p125/abs2/satz2 -/
def jahresfristEnde (beginn : Kalendertag) (jahre : Nat) : Option Datum :=
  if jahre = 0 then none else some (Datum.plusJahre beginn.1 jahre)

/-- Wie das Ende einer Frist bezeichnet wird (§ 125 Abs 1 bis 3): nach Tagen, nach Wochen oder durch einen bestimmten Kalendertag. Die Fristen
    nach Monaten und Jahren (Abs 2) hängen vom Beginn als Kalendertag ab und stehen als `monatsfristEnde` und `jahresfristEnde` für sich. -/
inductive Fristbestimmung where
  /-- Nach Tagen ab dem Ereignistag (Abs 1). -/
  | tage (ereignis : Tag) (n : Nat)
  /-- Nach Wochen ab dem Beginntag (Abs 2 Satz 1). -/
  | wochen (beginn : Tag) (n : Nat)
  /-- Durch Angabe eines bestimmten Kalendertages (Abs 3). -/
  | kalendertag (ende : Kalendertag)

/-- Der letzte Tag der Frist als Tageszahl, soweit er bestimmt ist.
    * @key p125/abs3 -/
def Fristbestimmung.letzterTag : Fristbestimmung → Option Tag
  | .tage e n => letzterTagNachTagen e n
  | .wochen b n => wochenfristEnde b n
  | .kalendertag d => some (Datum.toTag d.1)

/-- Der Ereignistag zählt nicht mit. -/
theorem tagesfrist_beginntag_zaehlt_nicht (e n : Tag) : tagZaehltMit e n e = false := by
  simp [tagZaehltMit]

/-- Der letzte Tag der Frist zählt mit, der Tag danach nicht mehr (eine Frist von mindestens einem Tag). -/
theorem tagesfrist_letzter_tag_zaehlt (e n : Tag) (hn : 0 < n) :
    letzterTagNachTagen e n = some (e + n) ∧ tagZaehltMit e n (e + n) = true ∧ tagZaehltMit e n (e + n + 1) = false := by
  simp [letzterTagNachTagen, tagZaehltMit, Nat.pos_iff_ne_zero.mp hn]
  omega

/-- Eine Frist von null Tagen, Wochen, Monaten oder Jahren hat kein Ende (unmögliche Eingabe). -/
theorem tagesfrist_null_tage_nicht (e : Tag) (b : Kalendertag) :
    letzterTagNachTagen e 0 = none ∧ wochenfristEnde e 0 = none ∧ monatsfristEnde b 0 = none ∧ jahresfristEnde b 0 = none := by
  simp [letzterTagNachTagen, wochenfristEnde, monatsfristEnde, jahresfristEnde]

/-- Das Ende einer Wochenfrist hat die gleiche Benennung (denselben Wochentag) wie der Beginntag. -/
theorem wochenfrist_gleiche_benennung (b n : Tag) (hn : 0 < n) :
    (wochenfristEnde b n).map wtNr = some (wtNr b) := by
  simp [wochenfristEnde, Nat.pos_iff_ne_zero.mp hn, wtNr]
  omega

/-- Fehlt der Tag im letzten Monat, endet die Frist am letzten Tag dieses Monats: Das Ende ist ein gültiges Datum, sein Tag ist nicht
    größer als der Tag des Beginns. -/
theorem monatsfrist_klemmt (b : Kalendertag) (n : Nat) (hn : 0 < n) :
    ∃ d, monatsfristEnde b n = some d ∧ d.gueltig = true ∧ d.tag ≤ b.1.tag := by
  refine ⟨Datum.plusMonate b.1 n, by simp [monatsfristEnde, Nat.pos_iff_ne_zero.mp hn], ?_⟩
  exact Datum.plusMonate_klemmt b.1 n b.2

/-- Beispiele: 31. Jänner 2027 plus ein Monat ist der 28. Februar 2027 (der Tag fehlt), 15. März plus ein Monat der 15. April. -/
theorem monatsfrist_beispiele :
    monatsfristEnde ⟨⟨2027, 1, 31⟩, by decide⟩ 1 = some ⟨2027, 2, 28⟩ ∧
    monatsfristEnde ⟨⟨2027, 3, 15⟩, by decide⟩ 1 = some ⟨2027, 4, 15⟩ ∧
    jahresfristEnde ⟨⟨2028, 2, 29⟩, by decide⟩ 1 = some ⟨2029, 2, 28⟩ := by
  decide

/-- Wird das Ende durch einen Kalendertag bezeichnet, hängt es vom Ereignis nicht ab (Abs 3). -/
theorem bestimmter_tag_unabhaengig_vom_ereignis (d : Kalendertag) :
    (Fristbestimmung.kalendertag d).letzterTag = some (Datum.toTag d.1) := rfl

/-! ## § 126: Lauf der Fristen und Fristende -/

/-- Die Art einer Frist für Abs 1. -/
inductive Fristart where
  | gesetzlich
  | richterlich
  /-- Eine andere Frist (etwa vereinbart): Abs 1 nennt sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Behindert ein Samstag, Sonntag, Feiertag oder der Karfreitag Beginn und Lauf der Frist? Für gesetzliche und richterliche Fristen
    `ausgeschlossen`: Beginn und Lauf werden durch solche Tage nicht behindert, gleich ob der Ereignistag oder der laufende Tag frei ist
    (die Parameter `_ereignisTagFrei` und `_tagFrei` ändern das Ergebnis nicht, Satz `lauf126_unabhaengig_vom_freien_tag`); für andere
    Fristen sagt Abs 1 nichts (‚nicht geregelt‘).
    * @key p126/abs1 -/
def behindertDurchFreienTag (art : Fristart) (_ereignisTagFrei _tagFrei : Bool) : Ausgang :=
  match art with
  | .gesetzlich => .ausgeschlossen
  | .richterlich => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- Ein freier Tag verlängert keine gesetzliche oder richterliche Frist, ob am Beginn oder im Lauf. -/
theorem lauf126_unabhaengig_vom_freien_tag (a : Fristart) (e t e' t' : Bool) :
    behindertDurchFreienTag a e t = behindertDurchFreienTag a e' t' := by
  cases a <;> rfl

/-- Für gesetzliche und richterliche Fristen ist der Lauf nicht behindert, für andere Fristen sagt Abs 1 nichts. -/
theorem lauf126_arten :
    behindertDurchFreienTag .gesetzlich true true = .ausgeschlossen ∧
    behindertDurchFreienTag .richterlich false true = .ausgeschlossen ∧
    behindertDurchFreienTag .andere true true = .nichtGeregelt := by
  decide

/-- Samstag, der 28. November 2026: Unter § 126 Abs 2 endet die Frist am Montag, den 30. November; nach § 903 Satz 3 ABGB (der Samstag
    ist kein Feiertag) bliebe es beim Samstag. -/
theorem samstag_zpo126_gegen_abgb903 :
    Regel.zpo126.ende kalender2026 (tagNr 2026 11 28) = .am (tagNr 2026 11 30) ∧
    Regel.abgb903.ende kalender2026 (tagNr 2026 11 28) = .am (tagNr 2026 11 28) := by
  decide

/-! ## § 222: Hemmung der Notfristen -/

/-- Ein Zeitraum der Hemmung: erster und letzter Tag, beide eingeschlossen (RS0127140). -/
abbrev Zeitraum := Tag × Tag

/-- Der Sommerzeitraum des Jahres `j`: 15. Juli bis 17. August.
    * @key p222/abs1/satz1 -/
def sommer (j : Nat) : Zeitraum := (tagNr j 7 15, tagNr j 8 17)

/-- Der Winterzeitraum, der im Jahr `j` beginnt: 24. Dezember bis 6. Jänner des Folgejahres (Analogie zu RS0127140: beide Enden zählen mit).
    * @key p222/abs1/satz1 -/
def winter (j : Nat) : Zeitraum := (tagNr j 12 24, tagNr (j + 1) 1 6)

/-- Die Zeiträume der Jahre `j - 1` bis `j + 1` in zeitlicher Reihenfolge. -/
def zeitraeume (j : Nat) : List Zeitraum :=
  [sommer (j - 1), winter (j - 1), sommer j, winter j, sommer (j + 1), winter (j + 1)]

/-- Verlängert der Zeitraum `z` die Notfrist, die am Tag `b` begonnen hat und derzeit am Tag `e` endet? Beginnt die Notfrist im Zeitraum,
    verlängert sie der noch übrige Teil des Zeitraums (nach dem Beginntag), fällt der Anfang des Zeitraums in den Lauf (nach dem Beginntag
    bis zum Ende), die ganze Dauer des Zeitraums; sonst bleibt das Ende.
    * @key p222/abs1/satz2 -/
def verlaengertUm (b : Tag) (z : Zeitraum) (e : Tag) : Tag :=
  if z.1 ≤ b ∧ b ≤ z.2 then e + (z.2 - b)
  else if b < z.1 ∧ z.1 ≤ e then e + (z.2 - z.1 + 1)
  else e

/-- Das Ende einer Notfrist, die am Tag `b` begonnen hat und rechnerisch am Tag `e` endet, nach Hemmung durch die Zeiträume der Jahre um den
    Beginn (jeder Zeitraum wird nacheinander mit dem bisherigen Ende geprüft). Das ist das Ende **vor** der Verschiebung nach § 126 Abs 2.
    * @key p222/abs1/satz1
    * @key p222/abs1/satz2 -/
def hemmungsende (b e : Tag) : Tag :=
  (zeitraeume (Datum.ofTag b).jahr).foldl (fun e z => verlaengertUm b z e) e

/-- Sommer 2026, Zustellung am Mittwoch, 1. Juli 2026: vier Wochen enden rechnerisch am 29. Juli, der Anfang des Zeitraums (15. Juli) fällt in
    den Lauf, die Notfrist verlängert sich um 34 Tage (15. Juli bis 17. August) auf den 1. September 2026. -/
theorem hemmung222_sommer_beispiele :
    hemmungsende (tagNr 2026 7 1) (tagNr 2026 7 1 + 28) = tagNr 2026 9 1 ∧
    (sommer 2026).2 - (sommer 2026).1 + 1 = 34 := by
  decide

/-- Beginnt die Notfrist im Zeitraum (Zustellung am 20. Juli 2026), verlängert sie nur der übrige Teil (bis 17. August: 28 Tage). -/
theorem hemmung222_beginn_im_zeitraum :
    hemmungsende (tagNr 2026 7 20) (tagNr 2026 7 20 + 28) = tagNr 2026 7 20 + 28 + 28 ∧
    hemmungsende (tagNr 2026 7 20) (tagNr 2026 7 20 + 28) = tagNr 2026 9 14 := by
  decide

/-- Zeiträume ohne Berührung der Frist ändern nichts (Zustellung am 1. September 2026, Ende 29. September). Ebenso der Winter: Zustellung
    am 10. Dezember 2026, vier Wochen enden am 7. Jänner 2027, der 24. Dezember fällt in den Lauf: plus 14 Tage auf den 21. Jänner 2027. -/
theorem hemmung222_ohne_beruehrung :
    hemmungsende (tagNr 2026 9 1) (tagNr 2026 9 1 + 28) = tagNr 2026 9 29 ∧
    hemmungsende (tagNr 2026 12 10) (tagNr 2026 12 10 + 28) = tagNr 2027 1 21 := by
  decide

/-- Grenzen der Zeiträume (beide Enden zählen mit): Beginn am 15. Juli verlängert um 33 Tage (bis 17. August), Beginn am 17. August um nichts; endet
    die Frist am 15. Juli (Anfang des Zeitraums), verlängert sie die ganze Dauer (34 Tage), am 14. Juli nicht; Beginn am 3. Jänner 2027 im
    Winterzeitraum 2026/27 verlängert um die 3 übrigen Tage. -/
theorem hemmung222_grenzen :
    hemmungsende (tagNr 2026 7 15) (tagNr 2026 7 15 + 28) = tagNr 2026 7 15 + 28 + 33 ∧
    hemmungsende (tagNr 2026 6 17) (tagNr 2026 7 15) = tagNr 2026 7 15 + 34 ∧
    hemmungsende (tagNr 2026 6 16) (tagNr 2026 7 14) = tagNr 2026 7 14 ∧
    hemmungsende (tagNr 2026 8 17) (tagNr 2026 8 17 + 28) = tagNr 2026 8 17 + 28 ∧
    hemmungsende (tagNr 2026 8 18) (tagNr 2026 8 18 + 28) = tagNr 2026 8 18 + 28 ∧
    hemmungsende (tagNr 2027 1 3) (tagNr 2027 1 3 + 28) = tagNr 2027 1 3 + 28 + 3 ∧
    hemmungsende (tagNr 2027 1 6) (tagNr 2027 1 6 + 28) = tagNr 2027 1 6 + 28 ∧
    hemmungsende (tagNr 2027 1 7) (tagNr 2027 1 7 + 28) = tagNr 2027 1 7 + 28 := by
  decide

/-- Eine lange Frist durchläuft mehrere Zeiträume nacheinander: Beginn am 1. Dezember 2026, 250 Tage: Winter 2026/27 (14 Tage) und Sommer 2027
    (34 Tage); bei 400 Tagen auch der Winter 2027/28 (weitere 14 Tage). -/
theorem hemmung222_mehrere_zeitraeume :
    hemmungsende (tagNr 2026 12 1) (tagNr 2026 12 1 + 250) = tagNr 2026 12 1 + 250 + 14 + 34 ∧
    hemmungsende (tagNr 2026 12 1) (tagNr 2026 12 1 + 400) = tagNr 2026 12 1 + 400 + 14 + 34 + 14 := by
  decide

/-- Die Zeiträume ändern sich nicht mit der Zahl der Tage: der Sommer 2026 ist der 15. Juli bis 17. August, der Winter 2026/27 der 24. Dezember bis 6. Jänner. -/
theorem zeitraeume_beispiele :
    sommer 2026 = (tagNr 2026 7 15, tagNr 2026 8 17) ∧ winter 2026 = (tagNr 2026 12 24, tagNr 2027 1 6) ∧
    (winter 2026).2 - (winter 2026).1 + 1 = 14 := by
  decide

theorem letzterTag_beispiele :
    (Fristbestimmung.tage 0 5).letzterTag = some 5 ∧ (Fristbestimmung.tage 100 5).letzterTag = some 105 ∧
    (Fristbestimmung.tage 100 0).letzterTag = none ∧ (Fristbestimmung.wochen 100 2).letzterTag = some 114 ∧
    (Fristbestimmung.wochen 100 0).letzterTag = none ∧ (Fristbestimmung.wochen 0 2).letzterTag = some 14 ∧
    (Fristbestimmung.kalendertag ⟨⟨2026, 5, 1⟩, by decide⟩).letzterTag = some (tagNr 2026 5 1) := by
  decide

/-- Die Hemmung macht eine Notfrist nie kürzer. -/
theorem hemmungsende_nie_frueher (b e : Tag) : e ≤ hemmungsende b e := by
  unfold hemmungsende
  have h : ∀ (l : List Zeitraum) (e : Tag), e ≤ l.foldl (fun e z => verlaengertUm b z e) e := by
    intro l
    induction l with
    | nil => intro e; simp
    | cons z zs ih =>
      intro e
      simp only [List.foldl_cons]
      have : e ≤ verlaengertUm b z e := by
        unfold verlaengertUm
        repeat' split
        all_goals first | exact Nat.le_add_right _ _ | exact Nat.le_refl _
      exact Nat.le_trans this (ih _)
  exact h _ e

/-- Das Ende einer Notfrist in einem Rechtsmittelverfahren, die am Tag `b` begonnen hat und `tage` Tage dauert, mit Hemmung (§ 222 Abs 1) und
    Verschiebung nach § 126 Abs 2 (`Regel.zpo126`, RS0036589). Eine Frist, die im Frühjahr 2020 unterbrochen war, läuft ab 1. Mai 2020 neu
    (§ 1 Abs 1 1. COVID-19-JuBG, `Grundlagen.GerichtsfristFruehjahr2020`).
    * @key p222/abs1/satz2
    * @key p126/abs2
    * @key 20011087/p1/abs1 -/
def notfristEnde (k : Fristkalender) (b tage : Tag) : Ende :=
  let a := beginnNach b (Regel.zpo126.verschiebe k false (hemmungsende b (b + tage)))
  Regel.zpo126.ende k (hemmungsende a (a + tage))

/-- Das Rechtsmittelverfahren, in dem die Notfrist läuft (Abs 1 Satz 1). -/
inductive Rechtsmittelverfahren where
  | berufung
  | revision
  | rekurs
  | revisionsrekurs
  /-- Ein anderes Verfahren (Verfahren erster Instanz, Außerstreitverfahren): Abs 1 nennt es nicht. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Verfahrensarten, in denen die Hemmung nach Abs 2 Satz 2 keinen Einfluss hat (Z 1 bis 10), und alle übrigen. -/
inductive Verfahrensart222 where
  /-- * @key p222/abs2/z1 -/
  | wechselstreitigkeit
  /-- * @key p222/abs2/z2 -/
  | fortsetzungBau
  /-- * @key p222/abs2/z3 -/
  | besitzstoerung
  /-- * @key p222/abs2/z4 -/
  | unterhaltUneheliches
  /-- * @key p222/abs2/z5 -/
  | exekutionsstreit35bis37
  /-- * @key p222/abs2/z6 -/
  | einstweiligeVerfuegung
  /-- * @key p222/abs2/z7 -/
  | verfahrenshilfe
  /-- * @key p222/abs2/z8 -/
  | beweissicherung
  /-- * @key p222/abs2/z9 -/
  | wiedereinsetzung
  /-- * @key p222/abs2/z10 -/
  | richterablehnung
  /-- Jedes andere Verfahren. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Werden Notfristen im Verfahren `v` durch den Zeitraum des Abs 1 gehemmt? `besteht`, wenn es eine Notfrist im Berufungs-, Revisions-, Rekurs-
    oder Revisionsrekursverfahren ist und kein Ausschluss greift; `ausgeschlossen` für Berufung und Revision gegen Versäumungs- und
    Anerkenntnisurteile (Abs 2 Satz 1) und für die Verfahren der Z 1 bis 10 (Abs 2 Satz 2); keine Notfrist oder ein anderes Verfahren: Abs 1
    nennt sie nicht (‚nicht geregelt‘).
    * @key p222/abs1/satz1
    * @key p222/abs2/satz1
    * @key p222/abs2/satz2 -/
def hemmung222 (v : Rechtsmittelverfahren) (art : Verfahrensart222) (gegenVersaeumnisOderAnerkenntnisurteil notfrist : Bool) : Ausgang :=
  if !notfrist then .nichtGeregelt
  else match v with
    | .anderes => .nichtGeregelt
    | .berufung | .revision =>
        if gegenVersaeumnisOderAnerkenntnisurteil then .ausgeschlossen
        else if art = .sonstige then .besteht else .ausgeschlossen
    | .rekurs | .revisionsrekurs => if art = .sonstige then .besteht else .ausgeschlossen

/-- Nur Notfristen im Rechtsmittelverfahren werden gehemmt: Keine Notfrist oder ein anderes Verfahren ist ‚nicht geregelt‘. -/
theorem hemmung222_notfrist_nur_im_rechtsmittelverfahren (a : Verfahrensart222) (g : Bool) :
    hemmung222 .berufung a g false = .nichtGeregelt ∧ hemmung222 .anderes a g true = .nichtGeregelt ∧
    hemmung222 .berufung .sonstige false true = .besteht ∧ hemmung222 .rekurs .sonstige false true = .besteht := by
  cases a <;> cases g <;> decide

/-- Die Ausnahmen: Berufung gegen ein Versäumungs- oder Anerkenntnisurteil (Satz 1) und jede Verfahrensart der Z 1 bis 10 (Satz 2). Gegen ein
    Versäumungsurteil gilt der Ausschluss nur für Berufung und Revision (Satz 1), nicht für den Rekurs. -/
theorem hemmung222_ausnahmen (v : Rechtsmittelverfahren) (a : Verfahrensart222) (h : a ≠ .sonstige) (hv : v ≠ .anderes) (g : Bool) :
    hemmung222 v a g true = .ausgeschlossen := by
  cases v <;> cases g <;> simp_all [hemmung222]

theorem hemmung222_versaeumnisurteil :
    hemmung222 .berufung .sonstige true true = .ausgeschlossen ∧
    hemmung222 .revision .sonstige true true = .ausgeschlossen ∧
    hemmung222 .rekurs .sonstige true true = .besteht := by
  decide

/-- Das Ende einer Notfrist unter Beachtung der Ausnahmen des Abs 2: Wird sie nach `hemmung222` gehemmt (`besteht`), gilt `notfristEnde`; sonst
    (ausgeschlossen oder nicht geregelt) bleibt das rechnerische Ende, das nach § 126 Abs 2 verschoben wird. Fristen, die im Frühjahr 2020
    unterbrochen waren, laufen ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG).
    * @key 20011087/p1/abs1
    * @key p222/abs1/satz2
    * @key p222/abs2/satz1
    * @key p222/abs2/satz2 -/
def notfristEndeImVerfahren (k : Fristkalender) (v : Rechtsmittelverfahren) (art : Verfahrensart222)
    (gegenVersaeumnisOderAnerkenntnisurteil : Bool) (b tage : Tag) : Ende :=
  match hemmung222 v art gegenVersaeumnisOderAnerkenntnisurteil true with
  | .besteht => notfristEnde k b tage
  | _ => Regel.zpo126.ende k (beginnNach b (tagesfristEnde k b tage) + tage)

/-- Berufung gegen ein Versäumungsurteil: keine Hemmung (Zustellung 1. Juli 2026, Ende 29. Juli 2026, ein Mittwoch); gegen ein anderes
    Urteil: Hemmung bis 1. September 2026. -/
theorem notfristEndeImVerfahren_beispiele :
    notfristEndeImVerfahren kalender2026 .berufung .sonstige true (tagNr 2026 7 1) 28 = .am (tagNr 2026 7 29) ∧
    notfristEndeImVerfahren kalender2026 .berufung .sonstige false (tagNr 2026 7 1) 28 = .am (tagNr 2026 9 1) ∧
    notfristEndeImVerfahren kalender2026 .berufung .besitzstoerung false (tagNr 2026 7 1) 28 = .am (tagNr 2026 7 29) := by
  decide

/-- Die Lage einer Notfrist im Rechtsmittelverfahren, soweit § 222 sie unterscheidet: die Verfahrensart (Abs 2 Satz 2 Z 1 bis 10 oder jede andere)
    und ob das Rechtsmittel sich gegen ein Versäumungs- oder Anerkenntnisurteil richtet (Abs 2 Satz 1). Die Module mit Notfristen fragen sie als
    Eingabe, weil die Hemmung davon abhängt; das Verfahren (`Rechtsmittelverfahren`) steht im Modul fest. Ohne Voreinstellung. -/
structure Notfristlage where
  art : Verfahrensart222
  gegenVersaeumnisOderAnerkenntnisurteil : Bool
  deriving DecidableEq, Repr

/-- Eine Lage ohne Hemmung: ein Verfahren über eine einstweilige Verfügung (Abs 2 Satz 2 Z 6), in dem die Notfristen im Berufungs-, Revisions-,
    Rekurs- und Revisionsrekursverfahren nicht gehemmt werden. Sie dient den Beispielen, die den reinen Fristlauf prüfen (Beispiel, keine Voreinstellung). -/
def Notfristlage.ohneHemmung : Notfristlage := ⟨.einstweiligeVerfuegung, false⟩

/-- Eine Lage mit Hemmung: ein gewöhnliches Verfahren (keine Ausnahme der Z 1 bis 10), nicht gegen ein Versäumungs- oder Anerkenntnisurteil
    (Beispiel, keine Voreinstellung). -/
def Notfristlage.gewoehnlich : Notfristlage := ⟨.sonstige, false⟩

/-- Der letzte Tag einer Notfrist von `tage` Tagen ab dem Beginntag `b` im Verfahren `v` unter Beachtung der Hemmung nach § 222 (Abs 1 und Abs 2):
    wird sie gehemmt (`hemmung222` ist `besteht`), gilt das Ende nach der Verlängerung (`hemmungsende`), verschoben nach § 126 Abs 2; sonst das
    rechnerische Ende, verschoben nach § 126 Abs 2 (`tagesfristEnde`). War die Frist im Frühjahr 2020 unterbrochen, rechnet sie ab 1. Mai 2020 neu
    (§ 1 Abs 1 1. COVID-19-JuBG, `letzterTag`). Der Wert ist ein Tag, weil `Regel.zpo126` nie ein offenes Ende liefert.
    * @key 20011087/p1/abs1
    * @key p222/abs1/satz2
    * @key p222/abs2/satz1
    * @key p222/abs2/satz2
    * @key p126/abs2 -/
def notfristEndeTag (k : Fristkalender) (v : Rechtsmittelverfahren) (l : Notfristlage) (b tage : Tag) : Tag :=
  letzterTag (fun a =>
    match hemmung222 v l.art l.gegenVersaeumnisOderAnerkenntnisurteil true with
    | .besteht => Regel.zpo126.verschiebe k false (hemmungsende a (a + tage))
    | _ => tagesfristEnde k a tage) b

/-- `notfristEndeTag` ist das Ende von `notfristEndeImVerfahren`. -/
theorem notfristEndeTag_wie_im_verfahren (k : Fristkalender) (v : Rechtsmittelverfahren) (l : Notfristlage) (b tage : Tag) :
    notfristEndeImVerfahren k v l.art l.gegenVersaeumnisOderAnerkenntnisurteil b tage = .am (notfristEndeTag k v l b tage) := by
  have h : ∀ t, Regel.zpo126.ende k t = .am (Regel.zpo126.verschiebe k false t) := fun t => by
    have := Bevollmaechtigte34.tagesfristEnde_ist_zpo126_ende k t 0
    simpa [tagesfristEnde] using this
  unfold notfristEndeImVerfahren notfristEndeTag notfristEnde
  cases hh : hemmung222 v l.art l.gegenVersaeumnisOderAnerkenntnisurteil true <;>
    simp only [letzterTag, beginnNach] <;> split <;> simp [h, tagesfristEnde]

/-- Ohne Hemmung (Ausnahme des Abs 2, anderes Verfahren oder keine Notfrist) ist das Ende das der Tagesfrist (`tagesfristEnde`), mit dem Neubeginn
    nach § 1 1. COVID-19-JuBG (`letzterTag`). -/
theorem notfristEndeTag_ohne_hemmung (k : Fristkalender) (v : Rechtsmittelverfahren) (l : Notfristlage) (b tage : Tag)
    (h : hemmung222 v l.art l.gegenVersaeumnisOderAnerkenntnisurteil true ≠ .besteht) :
    notfristEndeTag k v l b tage = letzterTag (fun a => tagesfristEnde k a tage) b := by
  unfold notfristEndeTag
  cases hh : hemmung222 v l.art l.gegenVersaeumnisOderAnerkenntnisurteil true <;> simp_all

/-- Ein Beispiel für jede Seite: Zustellung am Mittwoch, 1. Juli 2026, vier Wochen: gewöhnliches Verfahren mit Hemmung (Ende 1. September 2026),
    Verfahren ohne Hemmung (Ende 29. Juli 2026) und Berufung gegen ein Versäumungsurteil (Ende 29. Juli 2026); der Rekurs wird
    gegen ein Versäumungsurteil trotzdem gehemmt; Winter: Zustellung 27. November 2026 (Ende 25. Dezember, Weihnachtstag, also bis 28. Dezember
    ohne Hemmung, mit Hemmung bis 8. Jänner 2027). -/
theorem notfristEndeTag_beispiele :
    notfristEndeTag kalender2026 .berufung .gewoehnlich (tagNr 2026 7 1) 28 = tagNr 2026 9 1 ∧
    notfristEndeTag kalender2026 .berufung .ohneHemmung (tagNr 2026 7 1) 28 = tagNr 2026 7 29 ∧
    notfristEndeTag kalender2026 .berufung ⟨.sonstige, true⟩ (tagNr 2026 7 1) 28 = tagNr 2026 7 29 ∧
    notfristEndeTag kalender2026 .rekurs ⟨.sonstige, true⟩ (tagNr 2026 7 1) 28 = tagNr 2026 9 1 ∧
    notfristEndeTag kalender2026 .anderes .gewoehnlich (tagNr 2026 7 1) 28 = tagNr 2026 7 29 ∧
    notfristEndeTag kalender2026 .revision .ohneHemmung (tagNr 2026 11 27) 28 = tagNr 2026 12 28 ∧
    notfristEndeTag kalender2026 .revision .gewoehnlich (tagNr 2026 11 27) 28 = tagNr 2027 1 8 := by
  decide

/-- Der Erstreckungsgrund nach § 134 Z 1 für eine Tagsatzung im Zeitraum des Abs 1: `besteht`, wenn die unvertretene Partei oder der Vertreter
    zum Zeitpunkt der Tagsatzung auf Urlaub ist, der Antrag spätestens binnen einer Woche (7 Tage) nach Zustellung der Ladung gestellt wird und
    unverzüglich war (Wertung `unverzueglich`); ist die Woche verstrichen oder die Tagsatzung nicht im Zeitraum oder kein Urlaub, regelt Abs 3
    nichts (‚nicht geregelt‘: der Grund kann sich aus § 134 Z 1 selbst ergeben); ist die Unverzüglichkeit offen, `offen`.
    * @key p222/abs3 -/
def erstreckungsgrund222 (tagsatzungImZeitraum urlaub : Bool) (antragTageNachZustellungDerLadung : Nat) (unverzueglich : Wertung) : Ausgang :=
  if tagsatzungImZeitraum && urlaub && decide (antragTageNachZustellungDerLadung ≤ 7) then Ausgang.ausWertung unverzueglich
  else .nichtGeregelt

theorem erstreckung222_beispiele :
    erstreckungsgrund222 true true 7 .ja = .besteht ∧
    erstreckungsgrund222 true true 8 .ja = .nichtGeregelt ∧
    erstreckungsgrund222 true false 3 .ja = .nichtGeregelt ∧
    erstreckungsgrund222 false true 3 .ja = .nichtGeregelt ∧
    erstreckungsgrund222 true true 3 .offen = .offen ∧
    erstreckungsgrund222 true true 3 .nein = .nichtGeregelt := by
  decide

/-- **Frühjahr 2020 (§ 1 Abs 1 1. COVID-19-JuBG), Notfrist ohne Hemmung:** 14 Tage ab 6. 3.: 20. 3. (abgelaufen); ab 7. 3. und ab 30. 4.: 15. 5.; vier Wochen ab 1. 3.: 29. 5. (OGH 10 ObS 45/20w rechnet so bei der Revisionsbeantwortung). -/
theorem notfrist_fruehjahr2020_beispiele :
    notfristEndeTag (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung (AustrianLawLean.AVG.Fristen.tagNr 2020 3 6) 14 = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    notfristEndeTag (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung (AustrianLawLean.AVG.Fristen.tagNr 2020 3 7) 14 = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    notfristEndeTag (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) 14 = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    notfristEndeTag (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung (AustrianLawLean.AVG.Fristen.tagNr 2020 3 1) 28 = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 29) := by decide +kernel

/-- **Frühjahr 2020, Hemmung nach § 222 ZPO im Rechtsmittelverfahren:** 80 Tage ab 20. 12. 2019 enden rechnerisch am 9. 3., mit der Winterhemmung am 23. 3., also noch offen: Die Frist läuft ab 1. 5. neu, bis 20. 7., und wird im Sommer noch einmal gehemmt. -/
theorem notfristEnde_hemmung_fruehjahr2020 :
    (notfristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2019 12 20) 80).frueh = (AustrianLawLean.AVG.Fristen.tagNr 2020 8 24) ∧
    (notfristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2019 12 20) 66).frueh = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) := by decide +kernel

end AustrianLawLean.ZPO.Fristberechnung125
