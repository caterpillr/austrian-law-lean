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

* § 17a Abs 2 (Sperre der Auflösung), § 13 (die Regeln gelten auch für Verordnungsverbände) und § 11a (Sitz in Salzburg).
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

* @nicht-modelliert 10000258/p5a/abs1/satz1: Begriff des Zusammenschlusses durch Gesamtrechtsnachfolge; keine eigene Voraussetzung.
* @nicht-modelliert 10000258/p5a/abs2: Genehmigung durch die Aufsichtsbehörde nach § 5 (Verwaltungsakt mit Wertungen).
* @nicht-modelliert 10000258/p5a/abs3: Voranschlag und Rechnungsabschluss: Haushaltsrecht ohne Zahl.
* @nicht-modelliert 10000258/p5a/abs4/satz2: Zuständigkeit für die Einberufung.
* @nicht-modelliert 10000258/p5a/abs4/satz3: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p5a/abs4/satz4: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p7/abs1/satz1: Wahl der Vertreter: Wahlakt der Gemeinden.
* @nicht-modelliert 10000258/p7/abs1/satz2: Wahl einer Stellvertretung je Vertreter: Wahlakt ohne Frist.
* @nicht-modelliert 10000258/p7/abs1/satz3: Wählbarkeit der Vertreter (Gemeinderats- oder Ersatzmitgliedschaft): Tatsache ohne Rechnung.
* @nicht-modelliert 10000258/p7/abs1/satz5: Verweis auf die Gemeindeordnung und das Sozialhilfegesetz.
* @nicht-modelliert 10000258/p7/abs1/satz6: Verweis auf die Gemeindeordnung.
* @nicht-modelliert 10000258/p7/abs1/satz7: Verweis auf die Gemeindeordnung.
* @nicht-modelliert 10000258/p7/abs1a/satz2: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p7/abs1a/satz3: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p7/abs2/satz1: Parteienproporz: Zurechnung der Vertreter zu Fraktionen ist eine Tatfrage aus Wahlergebnissen.
* @nicht-modelliert 10000258/p7/abs2/satz3: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p7/abs2/satz4: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p7/abs3: Entsendungsrecht bei mehreren Gemeinden: Vereinbarung oder stärkste Fraktion, ohne Frist.
* @nicht-modelliert 10000258/p7/abs3a: Fraktionsbildung ohne Rechtsfolge im Modell.
* @nicht-modelliert 10000258/p7/abs4: Verweis: Nachwahl nach Abs 1 sinngemäß.
* @nicht-modelliert 10000258/p7/abs5: Zuständigkeitskatalog der Verbandsversammlung.
* @nicht-modelliert 10000258/p7/abs6: Ausschüsse nach der Gemeindeordnung.
* @nicht-modelliert 10000258/p8/abs1/satz1: Zusammensetzung des Vorstandes; die Zahl der übrigen Mitglieder bestimmt die Vereinbarung.
* @nicht-modelliert 10000258/p8/abs1/satz3: Wahl aus der Mitte der Verbandsversammlung: Wahlakt.
* @nicht-modelliert 10000258/p8/abs1/satz4: Verweis auf die Gemeindeordnung.
* @nicht-modelliert 10000258/p8/abs1/satz5: Verweis auf die Gemeindeordnung.
* @nicht-modelliert 10000258/p8/abs1/satz6: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p8/abs1/satz7: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p8/abs1a: Beratende Fraktionsvertretung ohne Stimmrecht; Entsendung ohne Frist.
* @nicht-modelliert 10000258/p8/abs2: Zuständigkeitskatalog des Verbandsvorstandes.
* @nicht-modelliert 10000258/p8/abs3/satz2: Vorsitz in der Wahlsitzung: Ordnungsregel.
* @nicht-modelliert 10000258/p8/abs3/satz3: Verweis auf die Gemeindeordnung.
* @nicht-modelliert 10000258/p8/abs3/satz4: Verweis auf die Gemeindeordnung.
* @nicht-modelliert 10000258/p8/abs3/satz5: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p8/abs3/satz6: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p8/abs4: Ausnahme vom Vorstand (Wertung nach Art, Umfang und Zahl der Gemeinden); ohne Vorstand antwortet `vorstandGroesseZulaessig` nicht.
* @nicht-modelliert 10000258/p10/abs1: Deckung des Aufwandes: Geldfluss ohne Zahl.
* @nicht-modelliert 10000258/p10/abs2: Kostenersatz nach der Vereinbarung; Vorauszahlungen in angemessener Höhe.
* @nicht-modelliert 10000258/p10/abs3/satz1: Aufteilungsschlüssel der Vereinbarung (Wahl der Vereinbarung).
* @nicht-modelliert 10000258/p10/abs3/z1: Aufteilungsmaßstab Umfang.
* @nicht-modelliert 10000258/p10/abs3/z2: Aufteilungsmaßstab Finanzkraft.
* @nicht-modelliert 10000258/p10/abs3/z3: Aufteilungsmaßstab Einwohnerzahl; nur der Stichtag ist gerechnet.
* @nicht-modelliert 10000258/p10/abs3/s1/satz1: Satzrest der Aufzählung.
* @nicht-modelliert 10000258/p10/abs3/s1/satz3: Jährliche Feststellung durch den Obmann: Zuständigkeit ohne Frist.
* @nicht-modelliert 10000258/p10/abs3/s1/satz4: Finanzkraft nach dem Bezirksumlagengesetz 1960.
* @nicht-modelliert 10000258/p10/abs3/s1/satz5: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p10/abs3/s1/satz6: Novellenvermerk der RIS-Ausgabe, kein Normtext.
* @nicht-modelliert 10000258/p10/abs4: Mahnung und Vorschreibung durch die Landesregierung ohne Frist in Zahlen.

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

/-- @key 10000258/p5a/abs4/satz1

§ 5a Abs 4: Die Sitzung zur Neubestellung des Verbandsvorstandes, des Obmanns und der Stellvertretung hat innerhalb von zwei Monaten
    nach dem Wirksamwerden des Zusammenschlusses zu erfolgen. Zählweise: `wirksam` plus zwei Monate (Annahme). -/
def sitzungFrist (wirksam : Datum) : Option Fristende.Ende :=
  ende wirksam (wirksam.plusMonate 2)

/-- @key 10000258/p7/abs1a/satz1

§ 7 Abs 1a: Nach jeder Gemeinderatswahl sind die Vertreter innerhalb von vier Monaten neu zu wählen und neu zu entsenden. -/
def vertreterNeuwahlFrist (gemeinderatswahl : Datum) : Option Fristende.Ende :=
  ende gemeinderatswahl (gemeinderatswahl.plusMonate 4)

/-- @key 10000258/p7/abs2/satz2

§ 7 Abs 2: Ist die Mindestvertretung der Parteien nach den Wahlen gemäß Abs 1 nicht gegeben, hat die betroffene Gemeinde innerhalb von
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

/-- @key 10000258/p8/abs3/satz1

§ 8 Abs 3: Die Neuwahl des Verbandsvorstandes ist spätestens innerhalb von sechs Monaten nach jeder allgemeinen Gemeinderatswahl
    vorzunehmen. -/
def vorstandNeuwahlFrist (gemeinderatswahl : Datum) : Option Fristende.Ende :=
  ende gemeinderatswahl (gemeinderatswahl.plusMonate 6)

/-- Ob eine Handlung am Tag `tag` innerhalb der Frist liegt: `ja` bis zum frühen Ende, `nein` nach dem späten, sonst `offen`.
    `none`, wenn das Ende nicht geregelt ist. -/
def rechtzeitig (e : Option Fristende.Ende) (tag : Datum) : Option Wertung :=
  e.map (fun f => f.rechtzeitig tag.toTag)

/-- @key 10000258/p8/abs1/satz2

§ 8 Abs 1 Satz 2: Die Gesamtzahl der Mitglieder des Verbandsvorstandes hat zwischen 3 und 9 zu betragen.
    `anzahl` ist die in der Vereinbarung festgelegte Zahl (Eingabe); `0` heißt: kein Verbandsvorstand vorgesehen (§ 8 Abs 4), dann `none`. -/
def vorstandGroesseZulaessig (stichtag : Datum) (anzahl : Nat) : Option Bool :=
  if Datum.lt stichtag fassungAb || decide (anzahl = 0) then none
  else some (decide (3 ≤ anzahl) && decide (anzahl ≤ 9))

/-- @key 10000258/p7/abs1/satz4

§ 7 Abs 1 Satz 4: Jede verbandsangehörige Gemeinde muss in der Verbandsversammlung zumindest mit einem Sitz und einer Stimme
    vertreten sein. `sitzeJeGemeinde` listet die Sitze je Gemeinde (Eingabe). -/
def jedeGemeindeVertreten (stichtag : Datum) (sitzeJeGemeinde : List Nat) : Option Bool :=
  if Datum.lt stichtag fassungAb || sitzeJeGemeinde.isEmpty then none
  else some (sitzeJeGemeinde.all (fun s => decide (1 ≤ s)))

/-- @key 10000258/p10/abs3/s1/satz2

§ 10 Abs 3 zweiter Satz: Die Einwohnerzahl bestimmt sich nach dem Ergebnis zum Stichtag 31. Oktober des zweitvorangegangenen
    Kalenderjahres. Für das Kalenderjahr `jahr` ist das der 31. Oktober des Jahres `jahr - 2`. Vor `stichtagFassungAb` und für Kalenderjahre vor 2020
    ist der Stichtag nicht geregelt (`none`). -/
def einwohnerStichtag (stichtag : Datum) (jahr : Nat) : Option Datum :=
  if Datum.lt stichtag stichtagFassungAb || decide (jahr < 2020) then none
  else some ⟨jahr - 2, 10, 31⟩

/-- Die Abstimmung einer Verbandsversammlung über einen Zusammenschluss: Zahl der verbandsangehörigen Gemeinden, der vertretenen
    Gemeinden, der abgegebenen Stimmen und der Ja-Stimmen. -/
structure Abstimmung where
  gemeinden : Nat
  anwesendeGemeinden : Nat
  abgegeben : Nat
  ja : Nat

/-- @key 10000258/p5a/abs1/satz2
@key 10000258/p5a/abs1/satz3

§ 5a Abs 1 Satz 2 und 3: ob der Beschluss einer Verbandsversammlung die Quoren erreicht und die Vereinbarung umfasst. Vertreter von
mindestens zwei Drittel der Gemeinden müssen anwesend sein. „Mehrheit von drei Viertel der abgegebenen Stimmen“ liest das Modell als
mindestens drei Viertel (Lesart). `none`: vor dem 1. 1. 2019 oder bei unmöglichen Zahlen. -/
def zusammenschlussBeschluss (stichtag : Datum) (a : Abstimmung) (vereinbarungUmfasst : Bool) : Option Bool :=
  if Datum.lt stichtag fassungAb || decide (a.gemeinden = 0 ∨ a.gemeinden < a.anwesendeGemeinden ∨ a.abgegeben < a.ja) then none
  else some (decide (2 * a.gemeinden ≤ 3 * a.anwesendeGemeinden ∧ 0 < a.abgegeben ∧ 3 * a.abgegeben ≤ 4 * a.ja) && vereinbarungUmfasst)

/-- § 5a Abs 1 Satz 2: alle Verbandsversammlungen der beteiligten Verbände (mindestens zwei) und die Gemeinderäte aller Gemeinden.
`true` heißt nur, dass das Beschlusserfordernis erfüllt ist; die Genehmigung (Abs 2) kommt dazu. `none`: weniger als zwei
Versammlungen oder unmögliche Eingaben. -/
def beschlusserfordernisErfuellt (stichtag : Datum) (versammlungen : List (Abstimmung × Bool))
    (alleGemeinderaeteZugestimmt : Bool) : Option Bool :=
  if versammlungen.length < 2 then none
  else (versammlungen.mapM (fun v => zusammenschlussBeschluss stichtag v.1 v.2)).map
    (fun l => l.all id && alleGemeinderaeteZugestimmt)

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

/-- § 5a Abs 1: genau zwei Drittel der Gemeinden anwesend und genau drei Viertel Ja genügen; eines weniger nicht. -/
theorem ooe_quoren_grenze :
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨6, 4, 8, 6⟩ true = some true ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨6, 3, 8, 6⟩ true = some false ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨6, 4, 8, 5⟩ true = some false ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨6, 4, 8, 6⟩ false = some false ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨7, 5, 100, 75⟩ true = some true ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨7, 4, 100, 75⟩ true = some false ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨7, 5, 100, 74⟩ true = some false ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨6, 4, 0, 0⟩ true = some false ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨6, 7, 8, 6⟩ true = none ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨6, 4, 8, 9⟩ true = none ∧
    zusammenschlussBeschluss ⟨2027, 1, 1⟩ ⟨0, 0, 0, 0⟩ true = none ∧
    zusammenschlussBeschluss ⟨2018, 12, 31⟩ ⟨6, 4, 8, 6⟩ true = none := by decide +kernel

/-- Am 1. 1. 2019 gilt die Fassung schon, am Tag davor nicht; eine einzige abgegebene Ja-Stimme erfüllt drei Viertel. -/
example : zusammenschlussBeschluss ⟨2019, 1, 1⟩ ⟨6, 4, 1, 1⟩ true = some true ∧
    zusammenschlussBeschluss ⟨2018, 12, 31⟩ ⟨6, 4, 1, 1⟩ true = none := by decide +kernel

example : beschlusserfordernisErfuellt ⟨2027, 1, 1⟩ [(⟨3, 2, 4, 3⟩, true), (⟨3, 3, 4, 4⟩, true)] true = some true ∧
    beschlusserfordernisErfuellt ⟨2027, 1, 1⟩ [(⟨3, 2, 4, 3⟩, true), (⟨3, 1, 4, 4⟩, true)] true = some false ∧
    beschlusserfordernisErfuellt ⟨2027, 1, 1⟩ [(⟨3, 2, 4, 3⟩, true), (⟨3, 3, 4, 4⟩, true)] false = some false ∧
    beschlusserfordernisErfuellt ⟨2027, 1, 1⟩ [(⟨3, 2, 4, 3⟩, true)] true = none := by decide +kernel

/-- Hilfssatz, entfaltet nur `ende`: Außerhalb des COVID-19-Zeitraums und innerhalb der Fassung ist das früheste Ende der rechnerische Tag. -/
theorem ooe_fruehestes_ende_rechnerisch (stichtag rechnerisch : Datum)
    (h : Datum.lt stichtag fassungAb = false) (hc : covidBeruehrt stichtag rechnerisch = false) :
    (ende stichtag rechnerisch).map Fristende.Ende.frueh = some rechnerisch.toTag := by
  unfold ende
  simp only [h, hc, Bool.false_eq_true, Bool.or_false, ↓reduceIte, Option.map_some]
  unfold Fristende.Ende.aus
  split <;> simp [Fristende.Ende.frueh]

end AustrianLawLean.OoeGemVerbG
