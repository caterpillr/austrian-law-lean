import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Gemeindeverbändegesetz: Verbandsorgane, Wahlfristen und Einwohnerstichtag

Keine Rechtsauskunft. Siehe README.

Gesetz: Oö. Gemeindeverbändegesetz, Gesetzesnummer 10000258 (Gesamtfassung in Kraft am 30. 12. 2026, RIS).
Fassung: Oö. Gemeindeverbändegesetz, Gesetzesnummer `10000258`: § 5a (`LOO40019480`), § 7 (`LOO40019474`), § 8 (`LOO40019475`),
§ 10 (`LOO40019936`); die Fassungen gelten seit 1. 1. 2019 (§ 5a, § 7, § 8) bzw. 13. 7. 2019 (§ 10 Abs 3, LGBl. Nr. 52/2019).

## Geltungsbeginn

Die Regeln oben stehen in dieser Fassung seit 1. 1. 2019; § 10 Abs 3 seit 13. 7. 2019. Frühere Fassungen sind nicht gelesen
(die älteren Fassungen des RIS wurden nicht geprüft). Deshalb ist jede Antwort für einen Stichtag davor `none`
(‚nicht geregelt in der hier modellierten Fassung‘), nie „nein“. Die Zählweise der Fristen ist eine Annahme (siehe unten).

## Zählweise und Verschiebung (Annahmen)

* Das Gesetz sagt nicht, wie eine Frist „innerhalb von vier Monaten“, „sechs Wochen“ oder „zwei Monaten“ zählt. Angenommen:
  Der Tag des Ereignisses zählt nicht; das Ende ist der gleiche Kalendertag des letzten Monats (Klemmregel
  `Datum.plusMonate`, § 32 Abs 2 AVG als Vorbild) bzw. der Tag `n` Tage später (`Datum.plusTage`).
* Ob ein Fristende auf einen Samstag, Sonntag oder Feiertag rückt, sagt das Gesetz nicht. Das Modell rechnet beide Enden:
  den rechnerischen Tag und den nach § 33 Abs 2 AVG verschobenen (`Fristende.fristendeAvg33`). Dazwischen ist das
  Ergebnis `offen`, vor dem frühen Ende `ja`, nach dem späten `nein`.

## Anwendungsbereich

Die Vorstands- und Vertreterregeln gelten für Gemeindeverbände nach dem 2. Abschnitt (§ 4 bis § 11a). Nicht erfasst sind
Verbände nach § 12 bis § 14 (Verordnung; übertragener Wirkungsbereich mit Obmann und Versammlung der Bürgermeister, § 14 Abs 2
und 5) sowie die Vorstandsfristen, wenn die Vereinbarung keinen Verbandsvorstand vorsieht (§ 8 Abs 4). Die Funktionen fragen die
Eingabe dazu nicht ab: der Aufrufer wählt den Verband nach diesen Regeln aus.

## COVID-19-Hemmung 2020

Die Fristen dieses Modells sind Organfristen (Wahl, Sitzung, Vorstandsneuwahl). Die Hemmung vom 22. 3. bis 30. 4. 2020
(COVID-19-VwBG §§ 1, 2; 1. COVID-19-JuBG §§ 1, 2) ist nicht gelesen. Jede Frist, deren Lauf den Zeitraum berührt (Ereignis bis
30. 4. 2020 und Ende ab 22. 3. 2020), gibt deshalb `none` ("nicht geregelt") und nie „nein“.

## Befunde

* **Lücke COVID-19 2020:** Fristen, deren Lauf den Zeitraum 22. 3. bis 30. 4. 2020 berührt, sind `none`, nicht beantwortet (siehe Abschnitt COVID-19).
* **Ob § 33 Abs 2 AVG auf diese Organfristen gilt, sagt das Gesetz nicht:** Das Modell zeigt beide Enden, statt eines zu wählen.

## Nicht modelliert

* § 5a Abs 1 (Beschlussquoren des Zusammenschlusses), § 17a Abs 2 (Sperre der Auflösung), § 13 (die Regeln gelten auch für
  Verordnungsverbände) und § 11a (Sitz in Salzburg).
* § 4 Abs 2 (Inhalt der Vereinbarung, Austritt), § 5 Abs 1 bis 5, § 11 und § 11a (Genehmigung, Auflösung, Länder überschreitende Verbände): Genehmigungs- und
  Verordnungsrecht der Aufsichtsbehörde mit Wertungen (Funktion als Selbstverwaltungskörper, Zweckmäßigkeit). Kein Fristrechnen.
* § 7 Abs 2 (Parteienproporz: jede Partei im Landtag und Gemeinderat ist vertreten): Die Zurechnung der Vertreter zu den Fraktionen
  ist eine Tatfrage aus den Wahlergebnissen, nicht modelliert.
* § 8 Abs 1 Satz 3 (Wahl der Mitglieder des Verbandsvorstandes aus der Mitte der Verbandsversammlung, Anwendung der Gemeindeordnung)
  und § 8 Abs 1a (Fraktionsvertreter mit beratender Stimme): Verweise auf die Oö. Gemeindeordnung 1990, nicht abgebildet.
* § 10 Abs 1, 2 und 4 (Kostenersatz, Vorauszahlungen, Mahnung durch die Landesregierung): Ermessen und Zahlungsfristen ohne Zahl.
  Die Aufteilung nach § 10 Abs 3 Z 1 bis 3 (Umfang, Finanzkraft, Einwohnerzahl) ist eine Wahl der Vereinbarung und nicht modelliert.
* § 10 Abs 3 Einwohnerzahl: nur der Stichtag ist modelliert (`einwohnerStichtag`). Wie die Statistik Austria die Zahl feststellt,
  und die Finanzkraft nach § 3 Abs 1 Bezirksumlagengesetz 1960, sind nicht modelliert.
* § 17 (Aufwandsentschädigung und Reisekosten, Festsetzung durch Verordnung der Landesregierung): Höhen stehen nicht im Gesetz.
* § 20 (Haushaltsrecht nach der Oö. Gemeindeordnung 1990 und der VRV 2015): nicht modelliert. Art. 6 Abs 3 (Eröffnungsbilanz 2020,
  Korrekturfrist von fünf Jahren ab der Veröffentlichung): Übergangsrecht zur Haushaltsführung, nicht modelliert.
* Art. 2 Abs 2 (Anpassungsfrist für Vereinbarungen bis ein Jahr nach 1. 1. 2019): nicht modelliert.
* § 1 Abs 2 (Vorrang besonderer Landesgesetze), § 12 (Verordnung der Landesregierung), § 14 (übertragener Wirkungsbereich) und
  § 19 (Instanzenzug): Zuständigkeitsregeln, keine Rechtsfolge, die ein Fristende hat.
* § 5 Abs 3 Schlussteil (Gleichlauf der Änderungen): als Regel nicht abgebildet, weil die Zahl der Änderungen keine Frist ist.
* § 18 Abs 1 (Kundmachung der Verordnungen des Verbandes, zwei Wochen Bekanntgabe): wirkt nicht auf die modellierten Fristen; nicht modelliert.

## Keine Rechtsprechung

Titelsuche 'Oö. Gemeindeverbändegesetz' (Vwgh, Lvwg, Vfgh) ohne Rechtssatz (RIS, 30. 12. 2026). Eine Suche je Norm ist
nicht gemacht; das Ergebnis der Titelsuche ist keine Aussage über Auslegung.
-/

-- Modultabelle: §§ 5a, 7, 8, 10 Oö. Gemeindeverbändegesetz: Wahl- und Sitzungsfristen, Vorstandsgröße, Vertretung, Einwohnerstichtag | `nachwahlRechtzeitig`, `vorstandGroesseZulaessig`, `einwohnerStichtag`

namespace AustrianLawLean.OoeGemVerbG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung der § 5a Abs 4, § 7 Abs 1 Satz 4, Abs 1a und 2 sowie § 8 Abs 1 und 3 gilt seit diesem Tag (LGBl. Nr. 94/2018). -/
def fassungAb : Datum := ⟨2019, 1, 1⟩

/-- Die Fassung des § 10 Abs 3 mit dem Stichtag 31. Oktober gilt seit diesem Tag (LOO40019936, LGBl. Nr. 52/2019). -/
def stichtagFassungAb : Datum := ⟨2019, 7, 13⟩

/-- Berührt der Lauf der Frist den Zeitraum 22. 3. bis 30. 4. 2020? Geprüft wird das späteste in Betracht kommende Ende, also
    auch das nach § 33 Abs 2 AVG verschobene (ein Ende am Samstag, 21. 3. 2020 rückt auf Montag, 23. 3. 2020). -/
def covidBeruehrt (stichtag rechnerisch : Datum) : Bool :=
  Datum.le stichtag ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (Fristende.fristendeAvg33 rechnerisch)

/-- Das Fristende für ein Ereignis am Tag `stichtag` mit dem rechnerischen letzten Tag `rechnerisch`. Liegt das Ereignis vor `fassungAb`
    oder läuft die Frist durch den COVID-Zeitraum 22. 3. bis 30. 4. 2020, ist das Ende nicht geregelt (`none`). Sonst liefert die Funktion den festen Tag (`am`), wenn der rechnerische Tag nicht verschoben wird, andernfalls beide möglichen
    Enden (`offen`: rechnerisch und nach § 33 Abs 2 AVG). -/
def ende (stichtag rechnerisch : Datum) : Option Fristende.Ende :=
  if Datum.lt stichtag fassungAb || covidBeruehrt stichtag rechnerisch then none
  else some (Fristende.Ende.aus rechnerisch.toTag (Fristende.fristendeAvg33 rechnerisch).toTag)

/-- § 5a Abs 4: Die Sitzung zur Neubestellung des Verbandsvorstandes, des Obmanns und der Stellvertretung hat innerhalb von zwei Monaten
    nach dem Wirksamwerden des Zusammenschlusses zu erfolgen. Zählweise: `wirksam` plus zwei Monate (Annahme). -/
def sitzungFrist (wirksam : Datum) : Option Fristende.Ende :=
  ende wirksam (wirksam.plusMonate 2)

/-- § 7 Abs 1a: Nach jeder Gemeinderatswahl sind die Vertreter innerhalb von vier Monaten neu zu wählen und neu zu entsenden. -/
def vertreterNeuwahlFrist (gemeinderatswahl : Datum) : Option Fristende.Ende :=
  ende gemeinderatswahl (gemeinderatswahl.plusMonate 4)

/-- § 7 Abs 2: Ist die Mindestvertretung der Parteien nach den Wahlen gemäß Abs 1 nicht gegeben, hat die betroffene Gemeinde innerhalb von
    sechs Wochen nachträglich eine Vertreterin oder einen Vertreter zu wählen. Der Text nennt keinen Anfangstag. Lesart: Gerechnet wird
    das früheste in Betracht kommende Ende, 42 Tage nach dem Tag `wahlen` der Wahl gemäß Abs 1. Ein späterer Beginn (etwa erst, wenn
    die Lücke feststeht) ist nicht ausgeschlossen; deshalb gibt `nachwahlRechtzeitig` nie `nein`. -/
def nachwahlFrist (wahlen : Datum) : Option Fristende.Ende :=
  ende wahlen (wahlen.plusTage 42)

/-- § 7 Abs 2: Bis zum Ende von `nachwahlFrist` ist die Nachwahl unter jeder Lesart des Beginns rechtzeitig (`ja`); danach ist sie
    `offen`, weil der Text keinen Anfangstag nennt. -/
def nachwahlRechtzeitig (wahlen tag : Datum) : Option Wertung :=
  (nachwahlFrist wahlen).map (fun f => match f.rechtzeitig tag.toTag with
    | .nein => .offen
    | w => w)

/-- § 8 Abs 3: Die Neuwahl des Verbandsvorstandes ist spätestens innerhalb von sechs Monaten nach jeder allgemeinen Gemeinderatswahl
    vorzunehmen. -/
def vorstandNeuwahlFrist (gemeinderatswahl : Datum) : Option Fristende.Ende :=
  ende gemeinderatswahl (gemeinderatswahl.plusMonate 6)

/-- Ob eine Handlung am Tag `tag` innerhalb der Frist liegt: `ja` bis zum frühen Ende, `nein` nach dem späten, sonst `offen`.
    `none`, wenn das Ende nicht geregelt ist. -/
def rechtzeitig (e : Option Fristende.Ende) (tag : Datum) : Option Wertung :=
  e.map (fun f => f.rechtzeitig tag.toTag)

/-- § 8 Abs 1 Satz 2: Die Gesamtzahl der Mitglieder des Verbandsvorstandes hat zwischen 3 und 9 zu betragen.
    `anzahl` ist die in der Vereinbarung festgelegte Zahl (Eingabe); `0` heißt: kein Verbandsvorstand vorgesehen (§ 8 Abs 4), dann `none`. -/
def vorstandGroesseZulaessig (stichtag : Datum) (anzahl : Nat) : Option Bool :=
  if Datum.lt stichtag fassungAb || decide (anzahl = 0) then none
  else some (decide (3 ≤ anzahl) && decide (anzahl ≤ 9))

/-- § 7 Abs 1 Satz 4: Jede verbandsangehörige Gemeinde muss in der Verbandsversammlung zumindest mit einem Sitz und einer Stimme
    vertreten sein. `sitzeJeGemeinde` listet die Sitze je Gemeinde (Eingabe). -/
def jedeGemeindeVertreten (stichtag : Datum) (sitzeJeGemeinde : List Nat) : Option Bool :=
  if Datum.lt stichtag fassungAb || sitzeJeGemeinde.isEmpty then none
  else some (sitzeJeGemeinde.all (fun s => decide (1 ≤ s)))

/-- § 10 Abs 3 zweiter Satz: Die Einwohnerzahl bestimmt sich nach dem Ergebnis zum Stichtag 31. Oktober des zweitvorangegangenen
    Kalenderjahres. Für das Kalenderjahr `jahr` ist das der 31. Oktober des Jahres `jahr - 2`. Vor `stichtagFassungAb` und für Kalenderjahre vor 2020
    ist der Stichtag nicht geregelt (`none`). -/
def einwohnerStichtag (stichtag : Datum) (jahr : Nat) : Option Datum :=
  if Datum.lt stichtag stichtagFassungAb || decide (jahr < 2020) then none
  else some ⟨jahr - 2, 10, 31⟩

/-! ## Beispiele und Sätze -/

/-- Beispiel: Gemeinderatswahl am Sonntag, 28. 3. 2027. Die Neuwahl des Verbandsvorstandes (§ 8 Abs 3) endet rechnerisch am
    Dienstag, 28. 9. 2027, also an einem Werktag: ein fester Tag. -/
example : vorstandNeuwahlFrist ⟨2027, 3, 28⟩ = some (Fristende.Ende.am (Datum.toTag ⟨2027, 9, 28⟩)) := by decide +kernel

/-- Beispiel: Vertreter gewählt am Montag, 28. 6. 2027; die Nachwahl nach § 7 Abs 2 endet am Montag, 9. 8. 2027 (fest). -/
example : nachwahlRechtzeitig ⟨2027, 6, 28⟩ ⟨2027, 8, 9⟩ = some .ja := by decide +kernel

example : nachwahlRechtzeitig ⟨2027, 6, 28⟩ ⟨2027, 8, 10⟩ = some .offen := by decide +kernel

/-- Beispiel: Vertreterwahl am Samstag, 27. 3. 2027. Die sechs Wochen enden rechnerisch am Samstag, 8. 5. 2027; das Gesetz sagt nicht,
    ob sie auf den Montag, 10. 5. 2027 rücken. Am 10. 5. ist die Frist `offen`, am 11. 5. `nein`. -/
example : rechtzeitig (nachwahlFrist ⟨2027, 3, 27⟩) ⟨2027, 5, 10⟩ = some .offen := by decide +kernel

example : rechtzeitig (nachwahlFrist ⟨2027, 3, 27⟩) ⟨2027, 5, 11⟩ = some .nein := by decide +kernel

/-- Beispiel: Vertreterneuwahl nach § 7 Abs 1a: Gemeinderatswahl am Sonntag, 28. 3. 2027; die vier Monate enden am Mittwoch, 28. 7. 2027 (fest). -/
example : rechtzeitig (vertreterNeuwahlFrist ⟨2027, 3, 28⟩) ⟨2027, 7, 28⟩ = some .ja := by decide +kernel

example : rechtzeitig (vertreterNeuwahlFrist ⟨2027, 3, 28⟩) ⟨2027, 7, 29⟩ = some .nein := by decide +kernel

/-- Beispiel: Zusammenschluss wirksam am 1. 1. 2027 (Jahresbeginn nach § 5a Abs 2); die Sitzung nach Abs 4 endet am Montag, 1. 3. 2027. -/
example : rechtzeitig (sitzungFrist ⟨2027, 1, 1⟩) ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

example : rechtzeitig (sitzungFrist ⟨2027, 1, 1⟩) ⟨2027, 3, 2⟩ = some .nein := by decide +kernel

/-- Gegenbeispiel: Ein Ereignis vor dem 1. 1. 2019 ist nicht geregelt, also `none` und nicht `nein`. -/
example : vorstandNeuwahlFrist ⟨2018, 10, 14⟩ = none := by decide +kernel

/-- COVID-Zeitraum: Eine Frist, die am 22. 3. 2020 noch läuft, ist `none`, nicht `nein`. -/
example : sitzungFrist ⟨2020, 3, 1⟩ = none := by decide +kernel

/-- Beispiel: Stichtag 31. 10. 2025 für das Kalenderjahr 2027 (zweitvorangegangenes Kalenderjahr). -/
example : einwohnerStichtag ⟨2026, 12, 30⟩ 2027 = some ⟨2025, 10, 31⟩ := by decide +kernel

/-- Beispiel: Der Verbandsvorstand mit 10 Mitgliedern ist unzulässig, mit 3 Mitgliedern zulässig. -/
example : vorstandGroesseZulaessig ⟨2027, 1, 1⟩ 10 = some false := by decide +kernel

example : vorstandGroesseZulaessig ⟨2027, 1, 1⟩ 3 = some true := by decide +kernel

/-- Beispiel: Eine Gemeinde ohne Sitz verletzt § 7 Abs 1 Satz 4. -/
example : jedeGemeindeVertreten ⟨2027, 1, 1⟩ [2, 0, 1] = some false := by decide +kernel

/-- Hilfssatz, entfaltet nur `ende`: Außerhalb des COVID-19-Zeitraums und innerhalb der Fassung ist das früheste Ende der rechnerische Tag. -/
theorem ooe_fruehestes_ende_rechnerisch (stichtag rechnerisch : Datum)
    (h : Datum.lt stichtag fassungAb = false) (hc : covidBeruehrt stichtag rechnerisch = false) :
    (ende stichtag rechnerisch).map Fristende.Ende.frueh = some rechnerisch.toTag := by
  unfold ende
  simp only [h, hc, Bool.false_eq_true, Bool.or_false, ↓reduceIte, Option.map_some]
  unfold Fristende.Ende.aus
  split <;> simp [Fristende.Ende.frueh]

end AustrianLawLean.OoeGemVerbG
