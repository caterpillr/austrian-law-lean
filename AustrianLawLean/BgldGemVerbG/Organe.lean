import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bgld. Gemeindeverbandsgesetz: Verbandsversammlung, Wahlfristen und Beschwerde

Keine Rechtsauskunft. Siehe README.

Gesetz: Bgld. Gemeindeverbandsgesetz, Gesetzesnummer 10000202 (Gesamtfassung in Kraft am 30. 12. 2026, RIS).
Fassung: Bgld. Gemeindeverbandsgesetz, Gesetzesnummer `10000202`: § 8 (`LBG12003154`), § 9 (`LBG12003155`), § 22 (`LBG40015423`), § 1 (`LBG12003147`);
§ 8 und § 9 seit dem Inkrafttreten am 31. 12. 1986 (das RIS führt keine frühere Fassung), § 22 seit 1. 1. 2014.

## Geltungsbeginn

§ 8 und § 9 gelten nach dem RIS seit dem Inkrafttreten am 31. 12. 1986. § 22 gilt in dieser Fassung seit 1. 1. 2014;
für ein Ereignis davor ist das Ende `none` (‚nicht geregelt in der hier modellierten Fassung‘), nie „nein“, weil die Fassungen von
2009 und 1986 nicht gelesen sind.

## Zählweise und Verschiebung (Annahmen)

* Das Gesetz sagt nicht, wie „sechs Wochen“, „sechs Monate“ und „vier Wochen“ zählen. Angenommen: Der Tag des Ereignisses
  zählt nicht; das Ende ist der gleiche Kalendertag des letzten Monats (`Datum.plusMonate`) bzw. der Tag `n` Tage später
  (`Datum.plusTage`). Bei § 22 ist der Tag der Zustellung der Ereignistag (Eingabe); welcher Tag als Tag der Einbringung zählt
  (Postlauf, § 33 Abs 3 AVG), prüft der Aufrufer.
* Ob ein Fristende auf einen Samstag, Sonntag oder Feiertag rückt, sagt das Gesetz nicht. Das Modell rechnet beide Enden:
  den rechnerischen Tag und den nach § 33 Abs 2 AVG verschobenen (`Fristende.fristendeAvg33`). Dazwischen ist das Ergebnis
  `offen`.

## Anwendungsbereich

Die Regeln gelten für Verbände mit Verbandsversammlung und Verbandsvorstand. Nicht erfasst sind die Verbände der §§ 27 bis 29
(Standesamts- und Staatsbürgerschaftsverbände: nur Obfrau oder Obmann und Versammlung der Bürgermeister), die Verbände ohne
Vorstand (§ 7 Abs 3) und die Vorstandsfristen, wenn kein Vorstand zu bestellen ist. Der Aufrufer wählt den Verband nach diesen
Regeln aus; die Funktionen prüfen das nicht.

## COVID-19-Hemmung 2020

Die Fristen der § 8 Abs 2 und § 9 Abs 2 sind Organfristen; § 22 ist eine Frist gegen einen Bescheid. Die Hemmung vom 22. 3. bis
30. 4. 2020 (COVID-19-VwBG § 1) ist nicht gelesen. Jede Frist, deren Lauf den Zeitraum berührt (Ereignis bis 30. 4. 2020 und Ende ab
22. 3. 2020), gibt deshalb `none` ("nicht geregelt") und nie „nein“.

## Befunde

* **Lücke COVID-19 2020:** Fristen, deren Lauf den Zeitraum 22. 3. bis 30. 4. 2020 berührt, sind `none`, nicht beantwortet (siehe Abschnitt COVID-19).
* **Ob § 33 Abs 2 AVG auf die Beschwerde nach § 22 gilt, ist offen:** Der Text sagt dazu nichts; die Verbandsbehörde und die
  Verfahrensart sind nicht am RIS nachgelesen. Das Modell zeigt deshalb beide Enden (offene Lesart).
* **Die Verbandsversammlung hat mindestens neun Gemeindevertreter,** wenn der Vorstand zu bestellen ist (§ 8 Abs 1 Satz 4).
  Ob ein Vorstand zu bestellen ist, ist eine Eingabe (§ 7 Abs 3 lässt ihn entfallen).

## Nicht modelliert

* § 2 bis § 6 (Bildung durch Vereinbarung oder Verordnung, Satzung, Name und Sitz) und § 4 Abs 4 (Genehmigung der
  Aufsichtsbehörde mit der Wertung „zweckmäßig“): Wertungen und Verwaltungsakte, keine Frist.
* § 8 Abs 2 Satz 2 (Ersatzmitglieder bis zur Neuwahl im Amt): Fortdauer der Funktion, nicht als Frist modelliert.
* § 8 Abs 4 (Aufgaben der Verbandsversammlung), § 9 Abs 4 und § 10 (Aufgaben von Obmann und Vorstand): Zuständigkeiten ohne Zahl.
* § 8 Abs 4 lit h, § 8 Abs 6 (Aufwandsentschädigung und Ersatz des Verdienstentgangs): Höhen werden beschlossen, nicht gesetzt.
* § 8 Abs 1 Satz 3 (Vertretung jeder Gemeinde): die Sitzzahl je Gemeinde ist eine Eingabe; die Wahl der Gemeindevertreter nach
  der Gemeindeordnung ist nicht modelliert.
* § 9 Abs 3 (Ersatzwahl beim Ausscheiden): Nachbestellung ohne Frist.
* § 21 Abs 1 (Kundmachung der Verordnungen mit zwei Wochen Anschlag): wirkt nicht auf die modellierten Fristen; nicht modelliert.
* § 30 (Kostenaufteilung nach der Einwohnerzahl): steht im 6. Abschnitt, der für Standesamts- und Staatsbürgerschaftsverbände gilt
  (§ 27 Abs 1 ff.). Für andere Verbände regelt § 13 Abs 2 den Maßstab durch die Satzung. Die Berechnung ist nicht modelliert.
* § 11 und § 23 (Geschäftsführung und Haushalt nach der Bgld. Gemeindeordnung 2003): Verweise, nicht abgebildet.
* § 13 (Kostenersatz, Aufteilungsmaßstäbe Nutzen, Verwaltungsakte, Einwohner, Finanzkraft): die Wahl des Maßstabs ist eine
  Regelung der Satzung; nicht modelliert.
* § 14 bis § 16, § 17 bis § 20 (Streit, Vermögen, Beitritt, Auflösung): Entscheidungen der Landesregierung ohne Frist oder mit
  Wertungen (Zweckmäßigkeit, Funktion). Nicht modelliert.
* § 19 (übertragener Wirkungsbereich, Beschwerde an das Landesverwaltungsgericht): Zuständigkeitsregel ohne Frist im Gesetz.
* § 31 Abs 1 bis 5 (Übergang, rückwirkender 6. Abschnitt für Standesamtsverbände, Inkrafttreten 1. 1. 2014 und 1. 1. 2020):
  abgelaufen bzw. nur für einen Verband; nicht modelliert.

* @nicht-modelliert 10000202/p8/abs1/satz1: Zusammensetzung aus gewählten Gemeindevertretern: Wahlakt.
* @nicht-modelliert 10000202/p8/abs1/satz2: Wahl eines Ersatzmitglieds je Mitglied: Wahlakt ohne eigene Rechtsfolge im Modell.
* @nicht-modelliert 10000202/p8/abs2/satz1: Funktionsdauer nach der des Gemeinderates: keine eigene Zahl.
* @nicht-modelliert 10000202/p8/abs2/satz2: Fortdauer bis zur Neuwahl: keine Frist.
* @nicht-modelliert 10000202/p8/abs3: Nachwahl beim Ausscheiden ohne Frist.
* @nicht-modelliert 10000202/p8/abs4: Zuständigkeitskatalog der Verbandsversammlung.
* @nicht-modelliert 10000202/p8/abs5: Einberufung zur ersten Bestellung der Organe durch die Aufsichtsbehörde: Zuständigkeit ohne Frist.
* @nicht-modelliert 10000202/p8/abs6: Ehrenamt und Vergütung; die Höhe wird beschlossen, Streit entscheidet die Versammlung.
* @nicht-modelliert 10000202/p9/abs1/satz2: Wählbarkeit aus der Mitte der Verbandsversammlung: Tatsache.
* @nicht-modelliert 10000202/p9/abs3: Nachbestellung beim Ausscheiden ohne Frist.
* @nicht-modelliert 10000202/p9/abs4: Zuständigkeitskatalog des Verbandsvorstandes.
* @nicht-modelliert 10000202/p9/abs5: Verantwortlichkeit und Abberufung (Befugnis ohne Frist).
* @nicht-modelliert 10000202/p22/t1/satz2: Einbringungsort; die Rechtzeitigkeit prüft der Aufrufer am Tag der Einbringung beim Verband.

## Keine Rechtsprechung

Titelsuche 'Bgld. Gemeindeverbandsgesetz' (Vwgh, Lvwg, Vfgh) ohne Rechtssatz (RIS, 30. 12. 2026). Eine Suche je Norm ist nicht
gemacht; das Ergebnis der Titelsuche ist keine Aussage über Auslegung.
-/

-- Modultabelle: §§ 1 Abs 3, 8, 9, 22 Bgld. Gemeindeverbandsgesetz: Mindestbesetzung der Verbandsversammlung, Wahlfristen, Beschwerdefrist | `beschwerdeFrist`, `versammlungMindestbesetzung`

namespace AustrianLawLean.BgldGemVerbG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassung des § 22 (Beschwerde) seit 1. 1. 2014 (LGBl. Nr. 79/2013). -/
def beschwerdeFassungAb : Datum := ⟨2014, 1, 1⟩

/-- Berührt der Lauf der Frist den Zeitraum 22. 3. bis 30. 4. 2020? Geprüft wird das späteste in Betracht kommende Ende, also
    auch das nach § 33 Abs 2 AVG verschobene (ein Ende am Samstag, 21. 3. 2020 rückt auf Montag, 23. 3. 2020). -/
def covidBeruehrt (stichtag rechnerisch : Datum) : Bool :=
  Datum.le stichtag ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (Fristende.fristendeAvg33 rechnerisch)

/-- Das Fristende für ein Ereignis am Tag `stichtag` mit dem rechnerischen letzten Tag `rechnerisch`, wenn die Fassung ab
    `fassung` gilt. Davor ist das Ende nicht geregelt (`none`), ebenso bei Berührung des COVID-19-Zeitraums. Sonst liefert die Funktion den festen Tag
    (`am`), wenn der rechnerische Tag nicht verschoben wird, andernfalls beide möglichen Enden (`offen`: rechnerisch und nach § 33 Abs 2 AVG). -/
def ende (fassung stichtag rechnerisch : Datum) : Option Fristende.Ende :=
  if Datum.lt stichtag fassung || covidBeruehrt stichtag rechnerisch then none
  else some (Fristende.Ende.aus rechnerisch.toTag (Fristende.fristendeAvg33 rechnerisch).toTag)

/-- @key 10000202/p8/abs2/satz3

§ 8 Abs 2: Die Neuwahl der Mitglieder und Ersatzmitglieder der Verbandsversammlung ist binnen sechs Wochen nach der
    konstituierenden Sitzung des Gemeinderates vorzunehmen. Zählweise: `stichtag` plus 42 Tage (Annahme). -/
def neuwahlFrist (stichtag : Datum) : Option Fristende.Ende :=
  ende (⟨1986, 12, 31⟩ : Datum) stichtag (stichtag.plusTage 42)

/-- @key 10000202/p9/abs2

§ 9 Abs 2: Die Funktionsdauer des Verbandsvorstandes endet mit der Bestellung des neuen Vorstandes, die spätestens innerhalb von
    sechs Monaten nach jeder allgemeinen Gemeinderatswahl vorzunehmen ist. Zählweise: `wahl` plus sechs Monate (Annahme). -/
def vorstandNeuwahlFrist (wahl : Datum) : Option Fristende.Ende :=
  ende (⟨1986, 12, 31⟩ : Datum) wahl (wahl.plusMonate 6)

/-- @key 10000202/p22/t1/satz1

§ 22: Wer durch einen Bescheid des Verbandsvorstandes in seinen Rechten verletzt zu sein behauptet, kann innerhalb von vier
    Wochen nach Zustellung Beschwerde erheben. `zustellung` ist der Tag der Zustellung (Eingabe). Zählweise: 28 Tage (Annahme). -/
def beschwerdeFrist (zustellung : Datum) : Option Fristende.Ende :=
  ende beschwerdeFassungAb zustellung (zustellung.plusTage 28)

/-- Ob eine Handlung am Tag `tag` innerhalb der Frist liegt: `ja` bis zum frühen Ende, `nein` nach dem späten, sonst `offen`.
    `none`, wenn das Ende nicht geregelt ist. -/
def rechtzeitig (e : Option Fristende.Ende) (tag : Datum) : Option Wertung :=
  e.map (fun f => f.rechtzeitig tag.toTag)

/-- @key 10000202/p8/abs1/satz3
@key 10000202/p8/abs1/satz4

§ 1 Abs 3 und § 8 Abs 1 Satz 3 und 4: Ein Verband besteht aus zwei oder mehreren Gemeinden; jede verbandsangehörige Gemeinde ist mit wenigstens einer Stimme vertreten; ist ein Verbandsvorstand zu
    bestellen, besteht die Verbandsversammlung aus zumindest neun Gemeindevertretern. `vorstandBestellt` und `sitzeJeGemeinde`
    sind Eingaben (kein Standardwert). Geprüft werden nur diese drei Bedingungen, nicht die übrige Zusammensetzung. -/
def versammlungMindestbesetzung (vorstandBestellt : Bool) (sitzeJeGemeinde : List Nat) : Bool :=
  decide (2 ≤ sitzeJeGemeinde.length) && sitzeJeGemeinde.all (fun s => decide (1 ≤ s)) && (!vorstandBestellt || decide (9 ≤ sitzeJeGemeinde.sum))

/-- @key 10000202/p9/abs1/satz1

§ 9 Abs 1: Der Verbandsvorstand besteht aus Obmann, Stellvertreter und zumindest drei weiteren Mitgliedern, also aus mindestens fünf
Mitgliedern. `anzahl` ist die Gesamtzahl; `0` heißt: kein Vorstand bestellt, dann `none`, ebenso vor dem 31. 12. 1986. -/
def vorstandGroesseZulaessig (stichtag : Datum) (anzahl : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨1986, 12, 31⟩ || decide (anzahl = 0) then none
  else some (decide (5 ≤ anzahl))

/-! ## Beispiele und Sätze -/

/-- Beispiel: Gemeinderat konstituiert am Samstag, 10. 4. 2027. Die Neuwahl (§ 8 Abs 2) endet rechnerisch am Samstag, 22. 5. 2027;
    das Gesetz sagt zur Verschiebung nichts, also ist das Ende nicht fest: der Montag, 24. 5. 2027, ist das späte Ende. -/
example : neuwahlFrist ⟨2027, 4, 10⟩ = some (Fristende.Ende.aus (Datum.toTag ⟨2027, 5, 22⟩) (Datum.toTag ⟨2027, 5, 24⟩)) := by decide +kernel

/-- Beispiel: Beschwerde gegen einen Bescheid, zugestellt am Donnerstag, 4. 3. 2027, rechnerisch bis Donnerstag, 1. 4. 2027: ein
    Werktag, also ein fester Tag. Am 1. 4. ist die Beschwerde rechtzeitig, am 2. 4. nicht. -/
example : rechtzeitig (beschwerdeFrist ⟨2027, 3, 4⟩) ⟨2027, 4, 1⟩ = some .ja := by decide +kernel

example : rechtzeitig (beschwerdeFrist ⟨2027, 3, 4⟩) ⟨2027, 4, 2⟩ = some .nein := by decide +kernel

/-- Gegenbeispiel: Eine Zustellung vor dem 1. 1. 2014 ist nicht geregelt, also `none` und nicht `nein`. -/
example : beschwerdeFrist ⟨2013, 6, 1⟩ = none := by decide +kernel

/-- COVID-Zeitraum: Eine Beschwerdefrist, die am 22. 3. 2020 noch läuft, ist `none`. -/
example : beschwerdeFrist ⟨2020, 3, 1⟩ = none := by decide +kernel

/-- Beispiel: Wahl am Sonntag, 28. 3. 2027: die Neuwahl des Vorstandes endet rechnerisch am Dienstag, 28. 9. 2027. -/
example : vorstandNeuwahlFrist ⟨2027, 3, 28⟩ = some (Fristende.Ende.am (Datum.toTag ⟨2027, 9, 28⟩)) := by decide +kernel

/-- Beispiel: Ein Vorstand mit einer Verbandsversammlung aus neun Gemeindevertretern (je eine Stimme aus neun Gemeinden) ist zulässig,
    mit acht Gemeindevertretern nicht. -/
example : versammlungMindestbesetzung true [1, 1, 1, 1, 1, 1, 1, 1, 1] = true := by decide +kernel

example : versammlungMindestbesetzung true [2, 2, 2, 2] = false := by decide +kernel

/-- Beispiel: Ohne Vorstand genügen zwei Gemeinden mit je einer Stimme. -/
example : versammlungMindestbesetzung false [1, 1] = true := by decide +kernel

/-- § 9 Abs 1: fünf Mitglieder genügen, vier nicht. -/
theorem bgld_vorstand_mindestens_fuenf :
    vorstandGroesseZulaessig ⟨2027, 1, 1⟩ 5 = some true ∧ vorstandGroesseZulaessig ⟨2027, 1, 1⟩ 4 = some false ∧
    vorstandGroesseZulaessig ⟨2027, 1, 1⟩ 0 = none ∧ vorstandGroesseZulaessig ⟨1986, 12, 30⟩ 5 = none := by decide +kernel

example : vorstandGroesseZulaessig ⟨1986, 12, 31⟩ 5 = some true := by decide +kernel

/-- Hilfssatz, entfaltet nur `ende`: Außerhalb des COVID-19-Zeitraums und innerhalb der Fassung ist das früheste Ende der rechnerische Tag. -/
theorem bgld_fruehestes_ende_rechnerisch (fassung stichtag rechnerisch : Datum)
    (h : Datum.lt stichtag fassung = false) (hc : covidBeruehrt stichtag rechnerisch = false) :
    (ende fassung stichtag rechnerisch).map Fristende.Ende.frueh = some rechnerisch.toTag := by
  unfold ende
  simp only [h, hc, Bool.false_eq_true, Bool.or_false, ↓reduceIte, Option.map_some]
  unfold Fristende.Ende.aus
  split <;> simp [Fristende.Ende.frueh]

end AustrianLawLean.BgldGemVerbG
