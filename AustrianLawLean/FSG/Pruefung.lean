import AustrianLawLean.FSG.Klassen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Fachliche Befähigung, Fahrprüfung und vorläufiger Führerschein (FSG §§ 10, 11, 12, 13)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Führerscheingesetz, Gesetzesnummer 10012723: § 10 `NOR40172239`, § 11 `NOR40277401`, § 12 `NOR40277338`, § 13 `NOR40277339`.

§ 10 Abs 2 FSG: „Kandidaten sind zur theoretischen Fahrprüfung gemäß § 11 Abs. 2 nur zuzulassen, wenn sie 1. verkehrszuverlässig sind, 2. gesundheitlich geeignet sind und 3. die theoretische Ausbildung im
Rahmen einer Fahrschule absolviert haben. […] Zur praktischen Fahrprüfung sind Kandidaten nur zuzulassen, wenn sie den Nachweis gemäß § 3 Abs. 1 Z 5 und den Nachweis über die Absolvierung der gesamten jeweils
erforderlichen Ausbildung in der Fahrschule erbracht haben, wobei diese Ausbildung vor nicht länger als 18 Monaten abgeschlossen worden sein darf.“

§ 10 Abs 4 Sätze 1 und 2: „Der Nachweis der in Abs. 2 genannten Schulung entfällt ferner für Personen, deren Lenkberechtigung erloschen ist. Die Behörde hat außerdem bei Personen, deren Lenkberechtigung durch
Fristablauf oder Verzicht erloschen ist, von der Einholung eines Gutachtens über die fachliche Befähigung abzusehen, wenn 1. der Antrag auf Erteilung einer neuen Lenkberechtigung innerhalb von 18 Monaten seit dem
Erlöschen der Lenkberechtigung gestellt wurde, 2. die Lenkberechtigung für die gleiche Klasse von Kraftfahrzeugen beantragt wurde und 3. anzunehmen ist, dass der Antragsteller die fachliche Befähigung zum Lenken
von Kraftfahrzeugen noch besitzt.“

§ 11 Abs 3 Satz 1: „Die praktische Prüfung darf erst abgenommen werden, wenn die theoretische Prüfung mit Erfolg abgelegt worden ist.“

§ 11 Abs 4 Z 3 (Auszug): „Die praktische Prüfung hat zu umfassen: […] 3. eine Prüfungsfahrt auch auf Straßen mit starkem Verkehr von mindestens 25 Minuten für die Klassen A1, A2, A, B und BE und von mindestens
45 Minuten für die Klassen C(C1), CE(C1E), D(D1), DE(D1E).“

§ 11 Abs 4a Sätze 1 und 3: „Kandidaten für die Fahrprüfung für die Klasse C(C1) und/oder D(D1), die die Grundqualifikation gemäß § 19a Abs. 1 Güterbeförderungsgesetz 1995 […] erwerben wollen, können beantragen,
dass die in Abs. 4 Z 3 genannte Prüfungsfahrt um 45 Minuten auf insgesamt mindestens 90 Minuten ausgedehnt wird. […] Dabei gelten die ersten 45 Minuten dieser Prüfungsfahrt als die in Abs. 4 Z 3 genannte
Prüfungsfahrt für die Erteilung der Lenkberechtigung der jeweiligen Klasse und ist auch gesondert zu beurteilen.“

§ 11 Abs 6: „Wurde einer der beiden Prüfungsteile nicht bestanden, so darf dieser nicht vor Ablauf von zwölf Tagen wiederholt werden. Die theoretische Prüfung ist jedenfalls neuerlich abzulegen, wenn die
praktische Prüfung nicht innerhalb von 18 Monaten nach Bestehen der theoretischen Prüfung bestanden wurde. Kandidaten, die im Rahmen der theoretischen Fahrprüfung 1. unerlaubte technische Hilfsmittel
verwenden oder verwendet haben und 2. sich dabei der Unterstützung durch andere nicht im Prüfungsraum befindlicher Personen bedienen und 3. deren theoretische Fahrprüfung aus diesem Grund abgebrochen
und/oder negativ bewertet wurde, dürfen diese Prüfung nicht vor Ablauf von 18 Monaten wiederholen. […]“

§ 12 Abs 2: „Die Prüfung von Bewerbern um eine Lenkberechtigung, ausgenommen für die Klassen A1, A2, A und F, ist auf Fahrzeugen der angestrebten Klasse abzunehmen, die 1. den Bestimmungen des § 112 Abs. 3
KFG 1967 über Schulfahrzeuge entsprechen und nicht auch in eine andere Klasse fallen, 2. zur Verwendung im Rahmen von Übungsfahrten (§ 122 KFG 1967) oder Ausbildungsfahrten (§ 19 FSG) bestimmt waren. Die
Prüfung für die Klasse C1 kann auch auf einem Kraftfahrzeug der Klasse C und die Prüfung für die Klasse D1 kann auch auf einem Kraftfahrzeug der Klasse D abgelegt werden.“

§ 13 Abs 1 FSG: „Mit der erfolgreichen Absolvierung der praktischen Fahrprüfung gilt die Lenkberechtigung unbeschadet der Bestimmungen des Abs. 7, des § 18 Abs. 2 fünfter Satz, der § 18a Abs. 1 und 2 jeweils
vorletzter Satz und des § 20 Abs. 1 letzter Satz unter den gemäß § 5 Abs. 5 jeweils festgesetzten Befristungen, Beschränkungen oder Auflagen als erteilt. Nach der Fahrprüfung hat der Fahrprüfer dem Kandidaten
den vorläufigen Führerschein für die Klasse(n) auszuhändigen, für die er die praktische Fahrprüfung bestanden hat oder die er bereits besitzt. […] Wurde die Lenkberechtigung unter einer Befristung, Beschränkung
oder Auflage erteilt, kann der Kandidat binnen zwei Wochen nach Ablegung der praktischen Fahrprüfung beantragen, dass ein Feststellungsbescheid über die Erteilung der Lenkberechtigung erlassen wird. […]“

§ 13 Abs 2: „Der vorläufige Führerschein gilt bis zur Zustellung des Führerscheines, unbeschadet der Bestimmung des § 15 Abs. 1 jedoch längstens für die Dauer von vier Wochen ab Aushändigung und berechtigt
zum Lenken von Kraftfahrzeugen für die jeweilige Klasse innerhalb Österreichs. Die vierwöchige Frist kann nicht verlängert werden. Der vorläufige Führerschein ist nur in Verbindung mit einem gültigen,
amtlichen Lichtbildausweis gültig.“

§ 13 Abs 7: „Bei Lehrlingen für den Beruf „Berufskraftfahrer“, die gemäß § 6 Abs. 5 Z 3 die praktische Fahrprüfung für die Klasse C vor dem vollendeten 18. Lebensjahr ablegen, gilt die Lenkberechtigung nicht
mit bestandener Fahrprüfung als erteilt, sondern darf erst nach Vollendung des 18. Lebensjahres erteilt werden. […]“

**Ältere Fassungen (am RIS gelesen):**

* **§ 10 Abs 2:** `NOR12157930` (bis 30. 9. 2002), `NOR40030444` und `NOR40071516` (bis 10. 1. 2008) nahmen Ausbildungen von der 18-Monate-Grenze aus, zuletzt so: „wobei diese Ausbildung, ausgenommen bei der vorgezogenen Lenkberechtigung für die Klasse B gemäß § 19 und der Klasse A gemäß § 18
  Abs. 1a, vor nicht länger als 18 Monaten abgeschlossen worden sein darf“ (`NOR40071516`; die älteren Fassungen nennen nur die Klasse B). Die 18 Monate selbst stehen seit 1997 im Gesetz. § 10 Abs 4 Z 1 (Antrag binnen 18 Monaten) ebenso.
* **§ 11 Abs 6, Theorie:** Bis 30. 9. 2002 (`NOR12157931`): „Wurde die theoretische Prüfung bestanden, so muß diese bei Wiederholungen der praktischen Prüfung innerhalb von zwölf Monaten nach Bestehen der theoretischen Prüfung nicht mehr abgelegt werden.“ Vom 1. 10. 2002 bis 30. 9. 2006
  (`NOR40030445`, `NOR40071517`): „nicht innerhalb von zwölf Monaten nach Bestehen der theoretischen Prüfung bestanden wurde“. Seit 1. 10. 2006 18 Monate (`NOR40071518`). § 41 Abs 8 (`NOR40277419`): „Die mit 1. Oktober 2006 anhängigen Verfahren sind nach der zu diesem Zeitpunkt geltenden Rechtslage
  fortzuführen.“ Welche Fassung damit gemeint ist, sagt der Satz nicht.
* **§ 11 Abs 6, Wiederholung und Täuschung:** Zwei Wochen seit 1997 (`NOR12157931`), bis 31. 8. 2019 ohne Sperre nach Täuschung (`NOR40129851`). Vom 1. 9. 2019 bis 23. 4. 2026 (`NOR40216161`) und von da bis 31. 8. 2026 (`NOR40277337`): „nicht vor Ablauf von zwei Wochen wiederholt werden“ und nach Täuschung
  „nicht vor Ablauf von neun Monaten wiederholen“. Die zwölf Tage und die 18 Monate gelten seit 1. 9. 2026 (§ 43 Abs 36, `NOR40277420`, BGBl. I Nr. 18/2026), eine Übergangsregel fehlt dort.
* **§ 13 Abs 1:** Den Feststellungsbescheid gibt es seit 1. 3. 2006 (`NOR40071521`, `NOR40071522`), ohne Frist „auf Wunsch des Kandidaten“; `NOR40030449` davor kennt ihn nicht. Die zwei Wochen stehen seit 11. 1. 2008 im Gesetz (`NOR40096157`).

§ 41b Abs 1 Satz 2 FSG (`NOR40222674`, BGBl. I Nr. 24/2020, in Kraft 14. 3. bis 31. 12. 2020): „Materiellrechtliche Fristen nach diesem Bundesgesetz und den aufgrund dieses Bundesgesetzes erlassenen Verordnungen, die nach dem 13. März 2020 ablaufen würden und die
aufgrund der zur Verhinderung der Verbreitung von COVID-19 erlassenen beschränkenden Maßnahmen nicht verlängert werden können, werden bis zum Ablauf des 31. Mai 2020 gehemmt.“ Nach Abs 2 durfte eine Verordnung den Zeitpunkt „bis längstens 31. Dezember 2020“ verlängern.

**Annahme: Eine solche Verordnung gibt es nicht.** Suchweg am 23. 12. 2026 (RIS, `BgblAuth`, ab 1. 3. 2020): Suchworte ‚"41b Abs. 2" Führerscheingesetz‘ (0 Treffer), ‚Führerscheingesetz COVID-19‘ (bis Ende 2020: nur BGBl. I Nr. 24/2020), Titel ‚Führerscheingesetz‘ (außer diesem Gesetz BGBl. I Nr. 169/2020 und
zwei Novellen der FSG-DV, II Nr. 237/2020 und 570/2020; deren Texte wurden nicht gelesen) und Titel ‚COVID-19 Führerschein*‘ (nur I Nr. 24/2020). Außerhalb des Bundesgesetzblatts Kundgemachtes und Erlässe sind nicht durchsucht. Gäbe es eine Verordnung, wären die Ergebnisse nach der Obergrenze unten zu eng.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „FSG 1997 §10“ (10 von 22 gelesen), „FSG 1997 §11“ (6 Treffer, keiner zu Prüfungsfristen oder Prüfungsfahrt) und „FSG 1997 §13“ am 10. Dezember 2026.

* **VwGH 2000/11/0081** (11. April 2000, `ECLI:AT:VWGH:2000:2000110081.X01`): »Die Frist des § 10 Abs 4 Z 1 FSG 1997 ist demnach keine verfahrensrechtliche Frist. Eine Wiedereinsetzung in den vorigen Stand gegen
  ihre Versäumung ist daher unzulässig.« Anwendung: `ohneGutachtenWiedererteilung` verliert nach 18 Monaten den Anspruch endgültig (Befund `wiedererteilung_grenzen`).
* **VwGH Ra 2015/11/0019** (10. Juni 2015, `ECLI:AT:VWGH:2015:RA2015110019.L05`): »[…] die Abs. 3 und 4 des § 10 FSG 1997 - dem Grundsatz folgend, wonach Ausnahmen im Zweifel restriktiv auszulegen sind - dahin zu
  verstehen, dass sich auf sie nur berufen kann, wer die darin umschriebenen Voraussetzungen erfüllt.« Anwendung: Das Modell kennt nur die Fälle des Abs 4 (`ohneGutachtenWiedererteilung`); Besitzer ausländischer
  Lenkberechtigungen, deren Umschreibung scheiterte, fallen nicht darunter.
* **VwGH Ra 2020/11/0115** (11. September 2020, `ECLI:AT:VWGH:2020:RA2020110115.L02`): Einschränkungen aus dem amtsärztlichen Gutachten, »die - wie etwa eine Befristung derselben - nach der erfolgreichen Absolvierung der Fahrprüfung und der Aushändigung des vorläufigen Führerscheines fortbestehen (§ 13 Abs. 1 erster Satz FSG 1997)«, kann der Kandidat »im Wege des im 4. Satz dieser Bestimmung (ausdrücklich) vorgesehenen
  Feststellungsbegehrens« bekämpfen. Anwendung: `feststellungsantragRechtzeitig`.

* **VwGH 95/18/0786** (14. Dezember 1995): Für eine materiellrechtliche Frist gilt nicht § 33 Abs 2 AVG, wohl aber Art 5 EuFrÜb (Fundstelle und Wortlaut in `Grundlagen.Fristende`). Anwendung auf § 10 Abs 4 Z 1 FSG: `handlungsfrist`.

Zum freien letzten Tag nach dem FSG gesucht am 23. Dezember 2026, jeweils in den Entscheidungstexten (`ris.py judikatur`):
* **VwGH** (`--entscheidungstexte`): ‚Führerscheingesetz UND "zwei Wochen nach Ablegung"‘ (4 Treffer), ‚FSG UND Feststellungsbescheid UND "binnen zwei Wochen"‘ (7), ‚FSG UND "18 Monaten nach Bestehen"‘ (0), ‚FSG UND "nicht länger als 18 Monaten"‘ (2),
  ‚Führerscheingesetz UND Fristenübk‘ (0), ‚FSG UND "Berechnung von Fristen"‘ (1).
* **Landesverwaltungsgerichte:** ‚FSG UND "18 Monaten seit dem Erlöschen"‘ (10 Treffer), ‚FSG UND "theoretischen Prüfung" UND "18 Monaten nach Bestehen"‘ (8), ‚FSG UND "zwei Wochen nach Ablegung"‘ (11), ‚Führerscheingesetz UND "18 Monaten" UND Samstag UND Erlöschen‘ (0).

**§ 41b und die Materialien:** Landesverwaltungsgericht Tirol, **LVwG-2020/39/2119-3** (30. August 2021, `ECLI:AT:LVWGTI:2021:LVwG.2020.39.2119.3`; Text gelesen, zu § 29 Abs 3 FSG, keine dieser Fristen entschieden) gibt die Begründung des Initiativantrags 403/A XXVII. GP so wieder: ‚Auch Fristen, die zwar keiner Verlängerung zugänglich sind,
aber Verfallsfristen darstellen und zu deren Wahrung weitere Nachweise etc. erforderlich sind, fallen darunter (zB die 18-monatige Gültigkeit der theoretischen Fahrprüfung oder von komplett oder teilweise absolvierten Fahrschulausbildungen). Hingegen sind negative oder einschränkende Fristen wie etwa Entziehungen von Lenkberechtigungen
oder andere ähnliche Fristen (Probezeiten etc.) nicht erfasst.‘ Der Antrag selbst ist nicht gelesen. Das stützt die Hemmung bei § 10 Abs 2 und § 11 Abs 6 Satz 2 und spricht gegen sie bei den Sperren. Für § 13 Abs 1 (Antrag ohne beizubringende Nachweise) spricht die Begründung eher gegen eine Hemmung; das `offen` dort ist Vorsicht.
Die Suche ‚FSG UND "§ 41b"‘ bei den Landesverwaltungsgerichten (23. 12. 2026) hat drei Treffer: LVwG-2020/39/2119-3, LVwG-2020/13/2091-2 (Tirol) und LVwG-AV-1535/001-2020 (Niederösterreich); die beiden letzten nicht gelesen.

Die Texte beider Gruppen sind nach „Samstag“, „Sonntag“, „Feiertag“ und „materiellrechtlich“ durchsucht, nicht ganz gelesen: Keiner sagt, ob eine dieser Fristen rückt (VwGH Ra 2020/02/0206 verschiebt nur eine Einspruchsfrist nach dem VStG).

## Fristende an freien Tagen

* **§ 10 Abs 4 Z 1 (Antrag binnen 18 Monaten):** Der Antrag ist eine Handlung vor Ablauf einer Frist, und die Frist ist keine verfahrensrechtliche (VwGH 2000/11/0081). Darum gilt Art 5 EuFrÜb: Ein Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag,
  der Karfreitag ist `offen`. **Folgerung**, zum FSG nicht entschieden.
* **§ 13 Abs 1 Satz 4 (Antrag binnen zwei Wochen):** ebenso eine Handlung. Ob die Frist verfahrensrechtlich ist (§ 33 Abs 2 AVG) oder materiellrechtlich (Art 5 EuFrÜb), ist nicht entschieden. Beide rücken; nur am 24. Dezember und am Karfreitag gehen sie auseinander, dort ist
  es `offen`.
* **§ 10 Abs 2 Satz 3 und § 11 Abs 6 Satz 2 (18 Monate bis zur praktischen Prüfung):** zwei **Lesarten**. Die Prüfung muss vor dem Ende abgelegt sein, das spricht für Art 5. Dagegen spricht, dass § 10 Abs 2 nur ein Höchstalter der Ausbildung nennt und § 11 Abs 6 an den bloßen
  Ablauf den Verfall der Theorie knüpft. Bis zum nächsten Werktag ist es darum `offen`.
* **§ 11 Abs 6 Satz 1 und 3 (Sperren):** **Lesart**: Hier läuft bloß Zeit ab, niemand muss bis dahin handeln, das Ende rückt nicht. **Gegenlesart:** Die Sperre endet erst, wenn die Prüfung wieder abgenommen werden kann, ein freier Tag schöbe sie mit dem nächsten Werktag hinaus. Praktisch wirkt sie nicht, weil an freien Tagen ohnehin nicht geprüft wird.
* **§ 13 Abs 2 (Geltung des vorläufigen Führerscheins):** ebenso bloßer Zeitablauf; das Gesetz sagt selbst: „kann nicht verlängert werden“.
* **Frühjahr 2020:** **Lesart** der Hemmung: Sie verlängert jede Frist, die nach dem 13. 3. 2020 abliefe und vor dem 1. 6. 2020 lief oder begann, höchstens um die 79 Tage vom 14. 3. bis 31. 5. und vier Tage für einen freien letzten Tag (also 83 Tage, `hemmung41b_hoechstens`). Bei Fristen, die zwischen 14. 3. und 31. 5. begannen, folgt das daraus, dass § 41b
  nur nach dem Ablaufen fragt; **Gegenlesart:** Gehemmt werden nur schon laufende Fristen. Ob die Beschränkungen gerade im Weg standen, ist nicht Eingabe; nach dem Ende einer möglicherweise gehemmten Frist ist es `offen` (`hemmung_41b_grenzen`).

## Ältere Fälle: wann `offen`

* **Theorie (§ 11 Abs 6 Satz 2):** Alle Fassungen lassen die Prüfung bis zwölf Monate nach der Theorie zu. Danach entscheidet die Fassung am Prüfungstag: vom 1. 10. 2002 bis 30. 9. 2006 verfallen (`nein`); vor dem 1. 10. 2002 `offen`, weil `NOR12157931` nur die Wiederholung regelt. Ab 1. 10. 2006 gelten 18 Monate. Eine Theorie, deren zwölf Monate
  schon vor dem 1. 10. 2006 sicher abgelaufen waren, lebt nicht wieder auf (**Lesart** zu § 5 ABGB, `NOR12017695`: „Gesetze wirken nicht zurück“). Lief sie am 1. 10. 2006 noch, ist es zwischen zwölf und 18 Monaten `offen` (§ 41 Abs 8 sagt nicht, welche Fassung).
* **Sperre nach Täuschung (§ 11 Abs 6 Satz 3):** **Lesart** zu § 5 ABGB: Eine am 31. 8. 2026 abgelaufene Sperre lebt durch die längere neue nicht wieder auf (`ja`). Lief die alte noch, ist es `offen`, wo die Fassungen auseinandergehen. Bei der Wiederholungssperre stellt sich die Frage nicht, weil die neue (zwölf Tage) kürzer ist als die alte (zwei
  Wochen); eine gemeinsame Funktion (`sperreAbgelaufen`) beantwortet beide. Abbruch vor dem 1. 9. 2019: Damals gab es die Sperre nicht. `offen` ist es von da an, solange neun Monate nicht um sind (der Satz spricht auch von Hilfsmitteln, die jemand „verwendet haben“).
* **Zulassung (§ 10 Abs 2):** Ist die Ausbildung vor dem 11. 1. 2008 abgeschlossen, kann die damalige Ausnahme (Klasse B nach § 19, Klasse A nach § 18 Abs 1a) greifen. Diese ist nicht Eingabe; statt `nein` wegen der 18 Monate ist es dann `offen`.
* **Feststellungsantrag (§ 13 Abs 1):** Prüfungen vor dem 1. 3. 2006: `offen`. Antrag vor dem 11. 1. 2008: ohne Frist `ja`. Prüfung davor, Antrag danach: binnen zwei Wochen `ja`, sonst `offen`.

## Befunde

* **Die Prüfungsfahrt ist nach Klasse gestaffelt** (`pruefungsfahrt_grenzen`): mindestens 25 Minuten (A1, A2, A, B, BE), mindestens 45 Minuten (C1, C, CE, C1E, D1, D, DE, D1E), mit Antrag auf Grundqualifikation 90 Minuten (nur
  C(C1), D(D1), nicht E-Klassen). Für AM und F nennt § 11 Abs 4 Z 3 keine Mindestdauer (`none`; nicht „keine Fahrt“).
* **Zulassung und Reihenfolge** (`zulassung_theorie`, `zulassung_praxis_grenzen`): Theorie nur mit Verkehrszuverlässigkeit, gesundheitlicher Eignung und absolvierter theoretischer Ausbildung; Praxis nur nach bestandener Theorie,
  mit Nachweis nach § 3 Abs 1 Z 5 und Ausbildung, die höchstens 18 Monate zurückliegt (**Lesart** des letzten Tages: `Datum.plusMonate abschluss 18`).
* **Wiederholung nach zwölf Tagen, bis 31. August 2026 nach zwei Wochen** (`wiederholung_grenzen`): Wer vor dem 1. September 2026 nicht bestanden hat und danach wiederholt, für den ist der Unterschied von zwei Tagen `offen`. **Lesart**: Der Tag der nicht bestandenen Prüfung wird nicht mitgezählt; frühester Tag ist `t + 13`: Prüfung am 10. des
  Monats, Wiederholung frühestens am 23. des Monats. Das Gesetz ordnet die Zählweise nicht an; Rechtsprechung dazu nicht gefunden. Ob § 32 AVG („wird der Tag nicht mitgerechnet, in den der Zeitpunkt oder das Ereignis fällt“, `NOR12063019`) oder § 902 ABGB analog („der Tag nicht mitgezählt wird, in welchen das Ereignis fällt“, `NOR12018626`) gilt, ändert
  nichts: Tagesfristen zählen nach beiden gleich, und bei Wochen und Monaten enden beide am Tag derselben Benennung oder Zahl, fehlt er, am Monatsletzten.
* **Die Theorie verfällt nach 18 Monaten** (ältere Fälle oben) (`theorie_verfaellt_grenzen`): Besteht die praktische Prüfung nicht innerhalb von 18 Monaten nach der theoretischen, ist die theoretische Prüfung „jedenfalls neuerlich abzulegen“
  (Lesart des letzten Tages: `Datum.plusMonate theorie 18`).
* **Das Wiedererteilen ohne Gutachten hat drei Voraussetzungen** (`wiedererteilung_grenzen`): Antrag binnen 18 Monaten seit dem Erlöschen (Lesart der Monatszählung; ein freier letzter Tag rückt), gleiche Klasse, und die Annahme, dass die Befähigung noch besteht
  (Wertung); Erlöschen durch Entziehung zählt nicht (nur „Fristablauf oder Verzicht“).
* **Die Lenkberechtigung gilt mit bestandener Prüfung als erteilt** (`gilt_als_erteilt_faelle`), nicht erst mit Zustellung des Führerscheins; Ausnahmen: Berufskraftfahrer-Lehrling unter 18 in der Klasse C (Abs 7) und die in
  Abs 1 genannten Bestimmungen (Parameter `andereAusnahme`).
* **Der vorläufige Führerschein gilt längstens vier Wochen und nicht verlängerbar** (`vorlaeufig_grenzen`): **Lesart**: 28 Tage ab Aushändigung ohne den Tag der Aushändigung; am 28. Tag danach gilt er noch, am 29. nicht;
  nach Zustellung des Führerscheins erlischt er, und ohne Lichtbildausweis gilt er nie.
* **Feststellungsantrag binnen zwei Wochen** (`feststellungsantrag_grenzen`): nur, wenn die Lenkberechtigung unter Befristung, Beschränkung oder Auflage erteilt wurde; **Lesart**: 14 Tage ab dem Tag nach der Prüfung (rechnerischer
  letzter Tag `t + 14`). Das Gesetz sagt „binnen zwei Wochen nach Ablegung“; die Zählweise ist nicht ausdrücklich geregelt.
* **Prüfungsfahrzeug** (`pruefungsfahrzeug_klasse`): Klasse des Fahrzeugs gleich der angestrebten; Ausnahme: C1 auch auf C, D1 auch auf D (§ 12 Abs 2 Satz 2). Für A1, A2, A und F verlangt § 12 Abs 2 die Klasse
  nicht; was das Fahrzeug können muss, sagt für alle Klassen § 7 Fahrprüfungsverordnung (`FSGPV/Pruefungsfahrzeug.lean`). Dort stehen auch die älteren Fassungen (D1 auf D erst seit 1. Oktober 2015). Die Anforderungen des § 12
  Abs 2 Z 1 und 2 (Schulfahrzeug) sind nicht modelliert.

## Nicht modelliert

* § 10 Abs 1 (Fahrprüfung als Nachweis, Gutachten der Sachverständigen), Abs 3 (Entfall der Schulung bei Landwirtschaftsschulen, öffentlichen Dienststellen, Berufskraftfahrerlehrlingen und Inhabern einer Nicht-EWR-Lenkberechtigung),
  Abs 4 Satz 3 (Absehen von der theoretischen Prüfung bei längerem Erlöschen).
* § 11 Abs 1, 2 (Inhalt der theoretischen Prüfung), Abs 4 Z 1 und 2, Abs 4a Sätze 2 und 4 (Bewertung und Bestätigung), Abs 5 (Mitteilung des Ergebnisses), Abs 6 Sätze 4 ff, Abs 6a, 6b, 7 (Gebühren und Verordnung).
* § 12 Abs 1 (Beistellung des Fahrzeugs), Abs 2 Z 1 und 2 (Schulfahrzeug, Übungsfahrten), § 13 Abs 3 bis 6, 8 (Eintragung im Register, Herstellung des Führerscheins, Neuausstellung).
* § 41b Abs 1 Satz 1 für den vorläufigen Führerschein: `vorlaeufigGilt` gilt nicht für vorläufige Führerscheine, deren vier Wochen zwischen 14. März und 31. Mai 2020 endeten, und nicht für die Zeit vor dem 1. März 2006 (davor kannte § 13 diese Regel nicht).
* Dass ein Fahrprüfer das Ergebnis feststellt (Beweisfragen) und ob die Prüfung „bestanden“ ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 13 FSG (Zulassung, Prüfungsfahrt, Wiederholung nach zwölf Tagen, vorläufiger Führerschein, Feststellungsantrag), VwGH 2000/11/0081, Ra 2020/11/0115 | `pruefungsfahrt_grenzen`, `wiederholung_grenzen`, `vorlaeufig_grenzen`, `wiedererteilung_grenzen`, `wiedererteilung_karfreitag`, `hemmung_41b_grenzen`, `fsg_41b_dokumente_gelten`, `feststellungsantrag_grenzen`

namespace AustrianLawLean.FSG.Pruefung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Klassen (Klasse)
open AustrianLawLean.Grundlagen.Fristende (argKalender rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristVerschiebungOffen neinWirdOffen)

/-! ## Fristen: Verschiebung und § 41b (Frühjahr 2020) -/

/-- § 41b FSG: Kann eine Frist mit dem Beginn `beginn` und dem rechnerischen Ende `ende` gehemmt gewesen und am Tag `tag` deshalb noch offen sein? Die Frist endet nach dem 13. 3. 2020, begann bis zum 31. 5. 2020, und `tag` liegt höchstens
    83 Tage nach dem Ende: 79 Tage vom 14. 3. bis zum 31. 5. 2020 und vier für einen freien letzten Tag. **Annahme**: keine Verordnung nach § 41b Abs 2 (siehe Kopf).
@key 10012723/p41b/abs1/satz2 -/
def hemmung41bMoeglich (beginn ende tag : Datum) : Bool :=
  Datum.lt ⟨2020, 3, 13⟩ ende && Datum.le beginn ⟨2020, 5, 31⟩ && Datum.le tag (Datum.plusTage ende 83)

/-- § 41b Abs 1 Satz 1: Hält § 41b ein Dokument, dessen Gültigkeit nach dem Ablauftag `ablauf` enden würde, am
    Tag `tag` noch gültig? Nur für ein Ende nach dem 13. 3. 2020, nur danach bis längstens 31. 5. 2020 und nur
    im Bundesgebiet, und nur wenn es wegen der COVID-19-Maßnahmen nicht verlängert werden konnte
    (`verlaengerungVerhindert`). `nein` heißt: nicht durch diesen Satz. **Annahme**: keine Verordnung nach Abs 2.
@key 10012723/p41b/abs1/satz1 -/
def gilt41bWeiter (ablauf tag : Datum) (verlaengerungVerhindert : Wertung) (imBundesgebiet : Bool) : Wertung :=
  if Datum.lt ⟨2020, 3, 13⟩ ablauf && Datum.lt ablauf tag && Datum.le tag ⟨2020, 5, 31⟩ && imBundesgebiet then
    verlaengerungVerhindert
  else .nein

/-- Nur ein Ablauf nach dem 13. 3. 2020, nur bis 31. 5. 2020 und nur in Österreich. -/
theorem fsg_41b_dokumente_gelten :
    gilt41bWeiter ⟨2020, 3, 14⟩ ⟨2020, 5, 31⟩ .ja true = .ja ∧
    gilt41bWeiter ⟨2020, 3, 14⟩ ⟨2020, 6, 1⟩ .ja true = .nein ∧
    gilt41bWeiter ⟨2020, 3, 13⟩ ⟨2020, 3, 20⟩ .ja true = .nein ∧
    gilt41bWeiter ⟨2020, 4, 1⟩ ⟨2020, 4, 1⟩ .ja true = .nein ∧
    gilt41bWeiter ⟨2020, 4, 1⟩ ⟨2020, 4, 2⟩ .offen true = .offen ∧
    gilt41bWeiter ⟨2020, 4, 1⟩ ⟨2020, 4, 2⟩ .ja false = .nein := by
  decide

/-- Eine Frist, in der jemand handeln muss (§ 10 Abs 4 Z 1): Ein freier letzter Tag rückt auf den nächsten Werktag, am Karfreitag ist das `offen`; nach dem Ende `offen`, wenn § 41b sie gehemmt haben kann. -/
def handlungsfrist (beginn ende tag : Datum) : Wertung :=
  neinWirdOffen (inFrist (argKalender .offen) ende tag) (hemmung41bMoeglich beginn ende tag)

/-- Eine Frist, bei der nicht geklärt ist, ob ein freier letzter Tag rückt (§ 10 Abs 2, § 11 Abs 6 Satz 2): bis zum rechnerischen Ende `ja`, bis zum nächsten Werktag `offen`, danach `nein`; `offen` auch, wenn § 41b sie gehemmt haben kann. -/
def fristVerschiebungOffen (beginn ende tag : Datum) : Wertung :=
  neinWirdOffen (inFristVerschiebungOffen (argKalender .offen) ende tag) (hemmung41bMoeglich beginn ende tag)

/-- Geltungsbeginn der Fassung BGBl. I Nr. 18/2026 des § 11 Abs 6 (zwölf Tage, 18 Monate nach Täuschung). -/
def geltung2026 : Datum := ⟨2026, 9, 1⟩

/-- Darf an `heute` wiederholt werden, wenn die Sperre bis 31. 8. 2026 am Tag `alt` und seither am Tag `neu` endete (jeweils frühester Tag)? Vor dem 1. 9. 2026 gilt die alte Sperre, für Anlässe ab diesem Tag die neue. Eine vor dem 1. 9. 2026 abgelaufene Sperre lebt nicht wieder auf
    (**Lesart** zu § 5 ABGB). Lief die alte Sperre am 1. 9. 2026 noch, entscheidet das Gesetz nicht ausdrücklich: Dann ist es `offen`, wo die beiden Sperren verschieden ausgehen. -/
def sperreAbgelaufen (anlass alt neu heute : Datum) : Wertung :=
  if Datum.lt heute geltung2026 then ofBool (Datum.le alt heute)
  else if Datum.le geltung2026 anlass then ofBool (Datum.le neu heute)
  else if Datum.lt alt geltung2026 then .ja
  else if Datum.le alt heute && Datum.le neu heute then .ja
  else if Datum.le alt heute || Datum.le neu heute then .offen
  else .nein

/-- § 11 Abs 4 Z 3: Mindestdauer der Prüfungsfahrt in Minuten je Klasse: 25 (A1, A2, A, B, BE), 45 (C1, C, CE, C1E, D1, D, DE, D1E). Für AM und F nennt die Bestimmung keine Mindestdauer (`none`). -/
def pruefungsfahrtMinuten : Klasse → Option Nat
  | .A1 | .A2 | .A | .B | .BE => some 25
  | .C1 | .C1E | .C | .CE | .D1 | .D1E | .D | .DE => some 45
  | .AM | .F => none

/-- § 11 Abs 4a: Mindestdauer der verlängerten Prüfungsfahrt (90 Minuten) für C(C1) und D(D1) bei beantragter Grundqualifikation; für andere Klassen gibt es sie nicht (`none`). -/
def pruefungsfahrtMitGrundqualifikation : Klasse → Option Nat
  | .C1 | .C | .D1 | .D => some 90
  | _ => none

/-- § 11 Abs 4 Z 3: Genügt die Prüfungsfahrt von `minuten` Minuten? „Wahr“ heißt für AM und F nur: Z 3 verlangt dort keine Mindestdauer (`pruefungsfahrtMinuten` ist `none`), nicht, dass die Prüfung sonst bestanden wäre. -/
def pruefungsfahrtGenuegt (k : Klasse) (minuten : Nat) : Bool :=
  match pruefungsfahrtMinuten k with
  | none => true
  | some m => m ≤ minuten

/-- § 11 Abs 4 Z 3 und Abs 4a an den Grenzen: 25 Minuten (B), 45 Minuten (C), 90 Minuten (C mit Grundqualifikation) genügen, eine Minute weniger nicht; die E-Klassen haben keine 90-Minuten-Fahrt; AM und F haben keine Mindestdauer. -/
theorem pruefungsfahrt_grenzen :
    pruefungsfahrtGenuegt .B 25 = true ∧ pruefungsfahrtGenuegt .B 24 = false ∧
    pruefungsfahrtGenuegt .BE 25 = true ∧ pruefungsfahrtGenuegt .C 45 = true ∧ pruefungsfahrtGenuegt .C 44 = false ∧
    pruefungsfahrtGenuegt .DE 44 = false ∧ pruefungsfahrtMitGrundqualifikation .C = some 90 ∧ pruefungsfahrtMitGrundqualifikation .CE = none ∧
    pruefungsfahrtMinuten .AM = none ∧ pruefungsfahrtMinuten .F = none := by
  decide

/-- § 10 Abs 2 Satz 1: Zulassung zur theoretischen Fahrprüfung: verkehrszuverlässig, gesundheitlich geeignet und theoretische Ausbildung in der Fahrschule absolviert; alles Wertungen. -/
def zulassungTheorie (verkehrszuverlaessig gesundheitlichGeeignet theorieAusbildung : Wertung) : Wertung :=
  und verkehrszuverlaessig (und gesundheitlichGeeignet theorieAusbildung)

/-- § 10 Abs 2: Fehlt eine Voraussetzung, keine Zulassung; ist eine nicht beurteilt, bleibt es offen. -/
theorem zulassung_theorie :
    zulassungTheorie .ja .ja .ja = .ja ∧ zulassungTheorie .ja .nein .ja = .nein ∧
    zulassungTheorie .ja .offen .ja = .offen ∧ zulassungTheorie .nein .offen .ja = .nein := by
  decide

/-- § 10 Abs 2 Satz 3 und § 11 Abs 3: Zulassung zur praktischen Fahrprüfung am Tag `heute`: Die theoretische Prüfung ist bestanden, der Nachweis nach § 3 Abs 1 Z 5 liegt vor (Wertung), und die gesamte erforderliche Ausbildung
    in der Fahrschule wurde nicht länger als 18 Monate vorher abgeschlossen (**Lesart**: letzter Tag `Datum.plusMonate abschluss 18`; ist er frei, bleibt es bis zum nächsten Werktag `offen`, siehe Kopf). Ist die Ausbildung vor dem 11. 1. 2008 abgeschlossen, ist ein `nein` wegen der Frist `offen` (Ausnahme nach der alten Fassung, nicht Eingabe). -/
def zulassungPraxis (theorieBestanden : Bool) (unterweisungNachgewiesen : Wertung) (ausbildungAbgeschlossen heute : Datum) : Wertung :=
  und (und (ofBool theorieBestanden) (neinWirdOffen (fristVerschiebungOffen ausbildungAbgeschlossen (Datum.plusMonate ausbildungAbgeschlossen 18) heute)
    (Datum.lt ausbildungAbgeschlossen ⟨2008, 1, 11⟩))) unterweisungNachgewiesen

/-- § 10 Abs 2, beidseitig: Ausbildung am 10. 6. 2025 abgeschlossen: Prüfung am 10. 12. 2026 (genau 18 Monate) zulässig, am 11. 12. 2026 nicht; ohne bestandene Theorie nie. Abschluss am 12. 6. 2025: Die 18 Monate enden am Samstag,
    12. 12. 2026; am Montag ist es `offen`, am Dienstag `nein`. Abschluss am 10. 1. 2008: auch Jahre später `offen`, am 11. 1. 2008 `nein`. -/
theorem zulassung_praxis_grenzen :
    zulassungPraxis true .ja ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧ zulassungPraxis true .ja ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧
    zulassungPraxis false .ja ⟨2026, 11, 1⟩ ⟨2026, 12, 10⟩ = .nein ∧ zulassungPraxis true .offen ⟨2026, 11, 1⟩ ⟨2026, 12, 10⟩ = .offen ∧
    zulassungPraxis true .ja ⟨2025, 6, 12⟩ ⟨2026, 12, 12⟩ = .ja ∧ zulassungPraxis true .ja ⟨2025, 6, 12⟩ ⟨2026, 12, 14⟩ = .offen ∧
    zulassungPraxis true .ja ⟨2025, 6, 12⟩ ⟨2026, 12, 15⟩ = .nein ∧
    zulassungPraxis true .ja ⟨2008, 1, 10⟩ ⟨2026, 1, 1⟩ = .offen ∧ zulassungPraxis true .ja ⟨2008, 1, 11⟩ ⟨2026, 1, 1⟩ = .nein ∧
    zulassungPraxis false .ja ⟨2008, 1, 10⟩ ⟨2026, 1, 1⟩ = .nein := by
  decide +kernel

/-- § 11 Abs 6 Satz 1: Frühester Tag der Wiederholung eines nicht bestandenen Prüfungsteils. **Lesart**: Zwölf Tage ab dem Tag nach der Prüfung (Zählweise des § 32 AVG); frühester Tag ist der dreizehnte Tag nach der Prüfung. -/
def wiederholungFruehestens (nichtBestanden : Datum) : Datum := Datum.plusTage nichtBestanden 13

/-- § 11 Abs 6 Satz 1: Darf der Prüfungsteil am Tag `heute` wiederholt werden? Seit 1. 9. 2026 nach zwölf Tagen, davor nach zwei Wochen (`sperreAbgelaufen`). Die Sperre läuft bloß ab, ein freier Tag verschiebt sie nicht. -/
def wiederholungErlaubt (nichtBestanden heute : Datum) : Wertung :=
  sperreAbgelaufen nichtBestanden (Datum.plusTage nichtBestanden 15) (wiederholungFruehestens nichtBestanden) heute

/-- § 11 Abs 6, beidseitig: Nicht bestanden am 10. 12. 2026: Am 22. 12. 2026 (12. Tag danach) noch nicht, am 23. 12. 2026 ja. Nach der bis 31. 8. 2026 geltenden Fassung (zwei Wochen): nicht bestanden am 1. 6. 2026, am 15. 6. noch nicht,
    am 16. 6. ja. Dazwischen: nicht bestanden am 25. 8. 2026, am 6. 9. nein, am 7. und 8. 9. `offen`, am 9. 9. ja; ein Anlass am 1. 9. 2026 fällt schon unter die neue Fassung (14. 9. ja), einer am 31. 8. nicht (13. 9. `offen`). -/
theorem wiederholung_grenzen :
    wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 22⟩ = .nein ∧ wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2026, 12, 23⟩ = .ja ∧
    wiederholungFruehestens ⟨2026, 12, 25⟩ = ⟨2027, 1, 7⟩ ∧
    wiederholungErlaubt ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .nein ∧ wiederholungErlaubt ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .ja ∧
    wiederholungErlaubt ⟨2026, 8, 18⟩ ⟨2026, 8, 31⟩ = .nein ∧ wiederholungErlaubt ⟨2026, 8, 18⟩ ⟨2026, 9, 1⟩ = .offen ∧
    wiederholungErlaubt ⟨2026, 8, 25⟩ ⟨2026, 9, 6⟩ = .nein ∧ wiederholungErlaubt ⟨2026, 8, 25⟩ ⟨2026, 9, 7⟩ = .offen ∧
    wiederholungErlaubt ⟨2026, 8, 25⟩ ⟨2026, 9, 8⟩ = .offen ∧ wiederholungErlaubt ⟨2026, 8, 25⟩ ⟨2026, 9, 9⟩ = .ja ∧
    wiederholungErlaubt ⟨2026, 9, 1⟩ ⟨2026, 9, 14⟩ = .ja ∧ wiederholungErlaubt ⟨2026, 8, 31⟩ ⟨2026, 9, 13⟩ = .offen := by
  decide +kernel

/-- § 11 Abs 6 Satz 2: Gilt die bestandene theoretische Prüfung am Tag der praktischen Prüfung noch? Bis zwölf Monate nach der Theorie ja (alle Fassungen). Danach: vor dem 1. 10. 2002 `offen`; bis 30. 9. 2006 die zwölf Monate; seit 1. 10. 2006 18 Monate, wobei eine vorher sicher
    abgelaufene Theorie nicht auflebt und eine am 1. 10. 2006 noch laufende zwischen zwölf und 18 Monaten `offen` ist. **Lesart**: Der letzte Tag ist `Datum.plusMonate`; ist er frei, bleibt es bis zum nächsten Werktag `offen` (siehe Kopf). Ein Prüfungstag vor der Theorie wird nicht abgelehnt. -/
def theorieGiltNoch (theorieBestanden praxisTag : Datum) : Wertung :=
  if Datum.le praxisTag (Datum.plusMonate theorieBestanden 12) then .ja
  else if Datum.lt praxisTag ⟨2002, 10, 1⟩ then .offen
  else if Datum.lt praxisTag ⟨2006, 10, 1⟩ then
    fristVerschiebungOffen theorieBestanden (Datum.plusMonate theorieBestanden 12) praxisTag
  else if Datum.lt theorieBestanden ⟨2006, 10, 1⟩ then
    (if fristVerschiebungOffen theorieBestanden (Datum.plusMonate theorieBestanden 12) ⟨2006, 10, 1⟩ = .nein then .nein
     else und .offen (fristVerschiebungOffen theorieBestanden (Datum.plusMonate theorieBestanden 18) praxisTag))
  else fristVerschiebungOffen theorieBestanden (Datum.plusMonate theorieBestanden 18) praxisTag

/-- § 11 Abs 6 Satz 2, beidseitig: Theorie am 10. 6. 2025 bestanden: Praxis am 10. 12. 2026 noch, am 11. 12. 2026 muss die Theorie neu abgelegt werden. Endet die Frist am Samstag, 12. 12. 2026, ist der Montag `offen`, der Dienstag `nein`. -/
theorem theorie_verfaellt_grenzen :
    theorieGiltNoch ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧ theorieGiltNoch ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧
    theorieGiltNoch ⟨2025, 6, 12⟩ ⟨2026, 12, 14⟩ = .offen ∧ theorieGiltNoch ⟨2025, 6, 12⟩ ⟨2026, 12, 15⟩ = .nein ∧
    theorieGiltNoch ⟨2006, 10, 1⟩ ⟨2008, 4, 1⟩ = .ja ∧ theorieGiltNoch ⟨2006, 10, 1⟩ ⟨2008, 4, 2⟩ = .nein := by
  decide +kernel

/-- **Altfassungen, beidseitig.** Zwölf Monate: Theorie am 30. 9. 2006, am 30. 9. 2007 `ja`, am Tag danach `offen`. Theorie vom 29. 9. 2001 (zwölf Monate bis Sonntag, 29. 9. 2002): am 30. 9. 2002 `offen` (alte Fassung); vom 31. 8. 2001 am 30. 9. 2002 `offen`, am 1. 10. 2002 `nein`.
    Theorie vom 12. 6. 2003 (zwölf Monate bis Samstag, 12. 6. 2004): am Montag `offen`, am Dienstag `nein`. Theorie vom 22. 1. 2005 (bis Sonntag, 22. 1. 2006): am Montag `offen`. Theorie vom 1. 1. 2004, Praxis am 1. 6. 2005: `nein`. Theorie vom 1. 1. 2003, Praxis 2026: `nein`. Übergang 2006: Theorie vom 29. 9. 2005 (zwölf Monate bis Freitag, 29. 9. 2006) lebt nicht auf; vom 30. 9. 2005 (bis Samstag, 30. 9. 2006, also noch nicht sicher abgelaufen) `offen` bis 30. 3. 2007, danach `nein`. -/
theorem theorie_altfassungen :
    theorieGiltNoch ⟨2006, 9, 30⟩ ⟨2007, 9, 30⟩ = .ja ∧ theorieGiltNoch ⟨2006, 9, 30⟩ ⟨2007, 10, 1⟩ = .offen ∧
    theorieGiltNoch ⟨2001, 9, 29⟩ ⟨2002, 9, 30⟩ = .offen ∧ theorieGiltNoch ⟨2001, 8, 31⟩ ⟨2002, 9, 30⟩ = .offen ∧
    theorieGiltNoch ⟨2001, 8, 31⟩ ⟨2002, 10, 1⟩ = .nein ∧ theorieGiltNoch ⟨2001, 8, 31⟩ ⟨2002, 8, 31⟩ = .ja ∧
    theorieGiltNoch ⟨2003, 6, 12⟩ ⟨2004, 6, 14⟩ = .offen ∧ theorieGiltNoch ⟨2003, 6, 12⟩ ⟨2004, 6, 15⟩ = .nein ∧
    theorieGiltNoch ⟨2005, 1, 22⟩ ⟨2006, 1, 23⟩ = .offen ∧
    theorieGiltNoch ⟨2004, 1, 1⟩ ⟨2005, 6, 1⟩ = .nein ∧ theorieGiltNoch ⟨2003, 1, 1⟩ ⟨2026, 12, 23⟩ = .nein ∧
    theorieGiltNoch ⟨2005, 9, 29⟩ ⟨2006, 11, 1⟩ = .nein ∧ theorieGiltNoch ⟨2005, 9, 30⟩ ⟨2006, 11, 1⟩ = .offen ∧
    theorieGiltNoch ⟨2005, 9, 30⟩ ⟨2007, 3, 30⟩ = .offen ∧ theorieGiltNoch ⟨2005, 9, 30⟩ ⟨2007, 4, 3⟩ = .nein := by
  decide +kernel

/-- § 11 Abs 6 Satz 3 (Fassung seit 1. 9. 2026): Frühester Tag der Wiederholung der theoretischen Prüfung nach Abbruch oder negativer Bewertung wegen unerlaubter technischer Hilfsmittel mit Unterstützung Dritter: nicht vor Ablauf von 18 Monaten.
    **Lesart**: frühester Tag ist der Folgetag des Tages, der durch seine Zahl dem Tag des Abbruchs entspricht. -/
def taeuschungWiederholungFruehestens (abbruch : Datum) : Datum :=
  Datum.folgetag (Datum.plusMonate abbruch 18)

/-- § 11 Abs 6 Satz 3: Darf nach einer Täuschung am Tag `heute` wiederholt werden? Seit 1. 9. 2026 nach 18 Monaten, vom 1. 9. 2019 bis 31. 8. 2026 nach neun; eine schon abgelaufene Sperre lebt nicht auf (`sperreAbgelaufen`). Abbruch vor dem 1. 9. 2019: Damals gab es diese Sperre nicht
    (die zwei Wochen nach Satz 1 schon); ab dem 1. 9. 2019 ist es `offen`, solange neun Monate nicht um sind. -/
def taeuschungWiederholungErlaubt (abbruch heute : Datum) : Wertung :=
  let alt := Datum.folgetag (Datum.plusMonate abbruch 9)
  if Datum.lt abbruch ⟨2019, 9, 1⟩ then
    und (wiederholungErlaubt abbruch heute) (if Datum.lt heute ⟨2019, 9, 1⟩ || Datum.le alt heute then .ja else .offen)
  else sperreAbgelaufen abbruch alt (taeuschungWiederholungFruehestens abbruch) heute

/-- § 11 Abs 6 Satz 3, beidseitig: Abbruch am 10. 9. 2026: am 10. 3. 2028 noch nicht, am 11. 3. 2028 ja. Alte Fassung: Abbruch am 10. 6. 2025, am 10. 3. 2026 noch nicht, am 11. 3. 2026 ja, und am 1. 10. 2026 weiter ja (abgelaufen). Abbruch am 30. 11. 2025 (neun Monate bis 30. 8. 2026): am 1. 9. 2026 `ja`;
    am 1. 12. 2025 (frühestens 2. 9. 2026): `offen`. Anlass am 31. 8. 2026 (alte Sperre läuft über den Wechsel): am 1. 6. 2027 `offen`; am 1. 9. 2026: am 2. 6. 2027 `nein`. Abbruch am 31. 8. 2019: zwei Wochen, dann `offen` bis zum Ablauf von neun Monaten. -/
theorem taeuschung_grenzen :
    taeuschungWiederholungFruehestens ⟨2026, 9, 10⟩ = ⟨2028, 3, 11⟩ ∧
    taeuschungWiederholungErlaubt ⟨2026, 9, 10⟩ ⟨2028, 3, 10⟩ = .nein ∧ taeuschungWiederholungErlaubt ⟨2026, 9, 10⟩ ⟨2028, 3, 11⟩ = .ja ∧
    taeuschungWiederholungErlaubt ⟨2025, 6, 10⟩ ⟨2026, 3, 10⟩ = .nein ∧ taeuschungWiederholungErlaubt ⟨2025, 6, 10⟩ ⟨2026, 3, 11⟩ = .ja ∧
    taeuschungWiederholungErlaubt ⟨2025, 6, 10⟩ ⟨2026, 10, 1⟩ = .ja ∧
    taeuschungWiederholungErlaubt ⟨2025, 11, 30⟩ ⟨2026, 9, 1⟩ = .ja ∧ taeuschungWiederholungErlaubt ⟨2025, 12, 1⟩ ⟨2026, 9, 2⟩ = .offen ∧
    taeuschungWiederholungErlaubt ⟨2026, 6, 10⟩ ⟨2027, 3, 10⟩ = .nein ∧ taeuschungWiederholungErlaubt ⟨2026, 6, 10⟩ ⟨2027, 3, 11⟩ = .offen ∧
    taeuschungWiederholungErlaubt ⟨2026, 6, 10⟩ ⟨2027, 12, 10⟩ = .offen ∧ taeuschungWiederholungErlaubt ⟨2026, 6, 10⟩ ⟨2027, 12, 11⟩ = .ja ∧
    taeuschungWiederholungErlaubt ⟨2026, 8, 31⟩ ⟨2027, 6, 1⟩ = .offen ∧ taeuschungWiederholungErlaubt ⟨2026, 9, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    taeuschungWiederholungErlaubt ⟨2019, 8, 1⟩ ⟨2019, 8, 31⟩ = .ja ∧ taeuschungWiederholungErlaubt ⟨2019, 8, 1⟩ ⟨2019, 9, 1⟩ = .offen ∧ taeuschungWiederholungErlaubt ⟨2019, 8, 31⟩ ⟨2019, 8, 31⟩ = .nein ∧
    taeuschungWiederholungErlaubt ⟨2019, 8, 31⟩ ⟨2019, 9, 14⟩ = .nein ∧ taeuschungWiederholungErlaubt ⟨2019, 8, 31⟩ ⟨2019, 9, 15⟩ = .offen ∧
    taeuschungWiederholungErlaubt ⟨2019, 8, 31⟩ ⟨2020, 5, 31⟩ = .offen ∧ taeuschungWiederholungErlaubt ⟨2019, 8, 31⟩ ⟨2020, 6, 1⟩ = .ja ∧
    taeuschungWiederholungErlaubt ⟨2019, 9, 1⟩ ⟨2020, 6, 1⟩ = .nein ∧ taeuschungWiederholungErlaubt ⟨2019, 9, 1⟩ ⟨2020, 6, 2⟩ = .ja := by
  decide +kernel

/-- § 10 Abs 4 Sätze 1 und 2: Ist von einem Gutachten über die fachliche Befähigung abzusehen? Die Lenkberechtigung muss durch Fristablauf oder Verzicht erloschen sein (nicht durch Entziehung), der Antrag innerhalb von
    18 Monaten seit dem Erlöschen gestellt (**Lesart**: rechnerischer letzter Tag `Datum.plusMonate erloschen 18`; ein freier rückt auf den nächsten Werktag, `handlungsfrist`), für die gleiche Klasse, und die Befähigung noch anzunehmen
    (Wertung `befaehigungNochAnzunehmen`). **Lesart**: Ein Antrag vor dem Erlöschen (etwa ein Verlängerungsantrag vor Fristablauf) zählt hier als rechtzeitig, die Prüfung `erloschen ≤ antrag` fehlt; der Wortlaut „seit dem Erlöschen“ spricht für einen
    Antrag erst nach dem Erlöschen, ob die Erleichterung auch den früheren Antrag erfasst, ist offen (Issue-Kandidat im Review). Nach VwGH 2004/11/0203 (Rechtssatz X02) führt auch das auf einen rechtzeitigen Verlängerungsantrag eingeleitete Verfahren zur (Wieder)Erteilung. -/
def ohneGutachtenWiedererteilung (durchFristablaufOderVerzicht : Bool) (erloschen antrag : Datum) (gleicheKlasse : Bool) (befaehigungNochAnzunehmen : Wertung) : Wertung :=
  und (und (ofBool (durchFristablaufOderVerzicht && gleicheKlasse)) (handlungsfrist erloschen (Datum.plusMonate erloschen 18) antrag)) befaehigungNochAnzunehmen

/-- § 10 Abs 4, beidseitig: Erloschen am 12. 7. 2023: Die 18 Monate enden am Sonntag, 12. 1. 2025; der Antrag am Montag, 13. 1., genügt, am 14. 1. nicht mehr (nach VwGH 2000/11/0081 ohne Wiedereinsetzung). Endet die Frist an einem Werktag
    (erloschen am 10. 6. 2025, Ende Donnerstag, 10. 12. 2026), ist der Tag danach zu spät. Nach Entziehung oder für eine andere Klasse nie; ist die Annahme der noch vorhandenen Befähigung offen, ist es offen. -/
theorem wiedererteilung_grenzen :
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 12⟩ true .ja = .ja ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 13⟩ true .ja = .ja ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 14⟩ true .ja = .nein ∧
    ohneGutachtenWiedererteilung true ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ true .ja = .ja ∧
    ohneGutachtenWiedererteilung true ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ true .ja = .nein ∧
    ohneGutachtenWiedererteilung false ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ true .ja = .nein ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ false .ja = .nein ∧
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ true .offen = .offen := by
  decide +kernel

/-- **Karfreitag:** Erloschen am 26. 9. 2025, die 18 Monate enden am Karfreitag, 26. 3. 2027: Der Antrag am Dienstag nach Ostern (30. 3.) ist `offen`, am 31. 3. zu spät. -/
theorem wiedererteilung_karfreitag :
    ohneGutachtenWiedererteilung true ⟨2025, 9, 26⟩ ⟨2027, 3, 26⟩ true .ja = .ja ∧
    ohneGutachtenWiedererteilung true ⟨2025, 9, 26⟩ ⟨2027, 3, 30⟩ true .ja = .offen ∧
    ohneGutachtenWiedererteilung true ⟨2025, 9, 26⟩ ⟨2027, 3, 31⟩ true .ja = .nein := by
  decide +kernel

/-- **§ 41b FSG (Frühjahr 2020), beidseitig:** Rechnerisches Ende am 13. 3. 2020: keine Hemmung, der Antrag am 16. 3. ist zu spät. Ende am 14. 3. 2020 (Samstag): Am 16. 3. rechtzeitig, danach bis 5. 6. 2020 (83 Tage) `offen`, am 6. 6. zu spät. Erloschen
    am 31. 5. 2020: nach dem Ende (30. 11. 2021) `offen`; erloschen am 1. 6. 2020: am 2. 12. 2021 zu spät. -/
theorem hemmung_41b_grenzen :
    ohneGutachtenWiedererteilung true ⟨2018, 9, 13⟩ ⟨2020, 3, 16⟩ true .ja = .nein ∧
    ohneGutachtenWiedererteilung true ⟨2018, 9, 14⟩ ⟨2020, 3, 16⟩ true .ja = .ja ∧
    ohneGutachtenWiedererteilung true ⟨2018, 9, 14⟩ ⟨2020, 3, 17⟩ true .ja = .offen ∧
    ohneGutachtenWiedererteilung true ⟨2018, 9, 14⟩ ⟨2020, 6, 5⟩ true .ja = .offen ∧
    ohneGutachtenWiedererteilung true ⟨2018, 9, 14⟩ ⟨2020, 6, 6⟩ true .ja = .nein ∧
    ohneGutachtenWiedererteilung true ⟨2020, 5, 31⟩ ⟨2021, 12, 1⟩ true .ja = .offen ∧
    ohneGutachtenWiedererteilung true ⟨2020, 6, 1⟩ ⟨2021, 12, 2⟩ true .ja = .nein ∧
    theorieGiltNoch ⟨2018, 9, 14⟩ ⟨2020, 6, 2⟩ = .offen ∧ zulassungPraxis true .ja ⟨2018, 9, 14⟩ ⟨2020, 6, 2⟩ = .offen := by
  decide +kernel

/-- Dasselbe für die 18 Monate der Theorie: Ende am Freitag, 13. 3. 2020: am 16. 3. verfallen, keine Hemmung. Ende am 14. 3. 2020: bis 5. 6. 2020 `offen`, am 6. 6. verfallen. Ende am Karfreitag, 26. 3. 2027: am 30. 3. `offen`, am 31. 3. verfallen. -/
theorem theorie_41b_grenzen :
    theorieGiltNoch ⟨2018, 9, 13⟩ ⟨2020, 3, 13⟩ = .ja ∧ theorieGiltNoch ⟨2018, 9, 13⟩ ⟨2020, 3, 16⟩ = .nein ∧
    theorieGiltNoch ⟨2018, 9, 14⟩ ⟨2020, 6, 5⟩ = .offen ∧ theorieGiltNoch ⟨2018, 9, 14⟩ ⟨2020, 6, 6⟩ = .nein ∧
    theorieGiltNoch ⟨2025, 9, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧ theorieGiltNoch ⟨2025, 9, 26⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

/-- § 13 Abs 1 Satz 1 und Abs 7: Gilt die Lenkberechtigung mit bestandener praktischer Fahrprüfung als erteilt? Nicht, wenn ein Lehrling für den Beruf „Berufskraftfahrer“ die Prüfung für die Klasse C vor dem vollendeten 18. Lebensjahr
    ablegt (Abs 7) oder eine der in Abs 1 genannten anderen Ausnahmen zutrifft (`andereAusnahme`: § 18 Abs 2 fünfter Satz, § 18a Abs 1 und 2 jeweils vorletzter Satz, § 20 Abs 1 letzter Satz). -/
def giltAlsErteilt (k : Klasse) (praxisBestanden : Bool) (alterJahre : Nat) (berufskraftfahrerLehrling andereAusnahme : Bool) : Bool :=
  praxisBestanden && !(berufskraftfahrerLehrling && k = .C && alterJahre < 18) && !andereAusnahme

/-- § 13 Abs 1 und 7: Mit bestandener Prüfung gilt die Lenkberechtigung als erteilt; für den Berufskraftfahrer-Lehrling mit 17 Jahren in Klasse C nicht, mit 18 Jahren ja; ohne bestandene Prüfung nie. -/
theorem gilt_als_erteilt_faelle :
    giltAlsErteilt .B true 18 false false = true ∧ giltAlsErteilt .C true 17 true false = false ∧
    giltAlsErteilt .C true 18 true false = true ∧ giltAlsErteilt .B true 17 true false = true ∧
    giltAlsErteilt .B false 18 false false = false ∧ giltAlsErteilt .B true 18 false true = false := by
  decide

/-- § 13 Abs 2: Letzter Tag der Geltung des vorläufigen Führerscheins längstens: vier Wochen (28 Tage) ab Aushändigung. **Lesart**: Der Tag der Aushändigung wird nicht mitgezählt. -/
def vorlaeufigLetzterTag (aushaendigung : Datum) : Datum := Datum.plusTage aushaendigung 28

/-- § 13 Abs 2: Gilt der vorläufige Führerschein am Tag `heute`? Ab Aushändigung, längstens bis `vorlaeufigLetzterTag`, solange der Führerschein nicht zugestellt ist, und nur mit gültigem amtlichen Lichtbildausweis. -/
def vorlaeufigGilt (aushaendigung heute : Datum) (fuehrerscheinZugestellt lichtbildausweis : Bool) : Bool :=
  Datum.le aushaendigung heute && Datum.le heute (vorlaeufigLetzterTag aushaendigung) && !fuehrerscheinZugestellt && lichtbildausweis

set_option maxRecDepth 100000 in
/-- § 13 Abs 2, beidseitig: Aushändigung am 10. 12. 2026: Am 7. 1. 2027 (28. Tag danach) gilt er noch, am 8. 1. 2027 nicht; nach Zustellung des Führerscheins oder ohne Lichtbildausweis nie. -/
theorem vorlaeufig_grenzen :
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 7⟩ false true = true ∧ vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 8⟩ false true = false ∧
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2026, 12, 20⟩ true true = false ∧ vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2026, 12, 20⟩ false false = false ∧
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ false true = false := by
  decide

/-- § 13 Abs 1 Satz 4: Kann der Feststellungsantrag noch gestellt werden? Nur, wenn die Lenkberechtigung unter Befristung, Beschränkung oder Auflage erteilt wurde (`eingeschraenkt`), und binnen zwei Wochen nach Ablegung der
    praktischen Prüfung. **Lesart**: 14 Tage ab dem Tag nach der Prüfung, rechnerischer letzter Tag `Datum.plusTage pruefung 14`. Ein freier rückt auf den nächsten Werktag; am 24. Dezember und am Karfreitag ist es `offen` (§ 33 Abs 2 AVG oder Art 5 EuFrÜb,
    siehe Kopf). Ältere Fälle: Prüfung vor dem 1. 3. 2006 (den Bescheid gab es nicht): `offen`; Antrag vor dem 11. 1. 2008: ohne Frist `ja`; Prüfung davor, Antrag danach: binnen der zwei Wochen `ja`, sonst `offen`. -/
def feststellungsantragRechtzeitig (eingeschraenkt : Bool) (pruefung antrag : Datum) : Wertung :=
  if !eingeschraenkt || Datum.lt antrag pruefung then .nein
  else if Datum.lt pruefung ⟨2006, 3, 1⟩ then .offen
  else if Datum.lt antrag ⟨2008, 1, 11⟩ then .ja
  else
    let ende := Datum.plusTage pruefung 14
    if Datum.lt pruefung ⟨2008, 1, 11⟩ then (if rechtzeitigAvgOderArt5 ende antrag = .ja then .ja else .offen)
    else neinWirdOffen (rechtzeitigAvgOderArt5 ende antrag) (hemmung41bMoeglich pruefung ende antrag)

/-- § 13 Abs 1 Satz 4, beidseitig: Prüfung am 9. 12. 2026: Antrag bis Mittwoch, 23. 12., rechtzeitig, am 24. 12. zu spät. Prüfung am Samstag, 5. 12. 2026: Das Ende rückt von Samstag, 19. 12., auf Montag, 21. 12. Prüfung am 10. 12. 2026: Die Frist endet
    am 24. 12.; bis Montag, 28. 12., ist es `offen`, am 29. 12. zu spät. Ohne Einschränkung und vor der Prüfung gibt es den Antrag nicht. Frühjahr 2020: Prüfung am 31. 5. 2020 (Ende am Sonntag, 14. 6., auf Montag) am 16. 6. `offen`, Prüfung am 1. 6. am 16. 6. zu spät. -/
theorem feststellungsantrag_grenzen :
    feststellungsantragRechtzeitig true ⟨2026, 12, 9⟩ ⟨2026, 12, 23⟩ = .ja ∧ feststellungsantragRechtzeitig true ⟨2026, 12, 9⟩ ⟨2026, 12, 24⟩ = .nein ∧
    feststellungsantragRechtzeitig true ⟨2026, 12, 5⟩ ⟨2026, 12, 21⟩ = .ja ∧ feststellungsantragRechtzeitig true ⟨2026, 12, 5⟩ ⟨2026, 12, 22⟩ = .nein ∧
    feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ = .ja ∧ feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = .offen ∧
    feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = .nein ∧
    feststellungsantragRechtzeitig false ⟨2026, 12, 10⟩ ⟨2026, 12, 11⟩ = .nein ∧ feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ = .nein ∧
    feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧
    feststellungsantragRechtzeitig true ⟨2020, 3, 3⟩ ⟨2020, 4, 1⟩ = .offen ∧
    feststellungsantragRechtzeitig true ⟨2020, 5, 31⟩ ⟨2020, 6, 16⟩ = .offen ∧ feststellungsantragRechtzeitig true ⟨2020, 6, 1⟩ ⟨2020, 6, 16⟩ = .nein := by
  decide +kernel

/-- **Ältere Fälle, beidseitig:** Prüfung am 28. 2. 2006: `offen`, am 1. 3. 2006 `ja`; Antrag am 10. 1. 2008 ohne Frist `ja`; Prüfung am 10. 1. 2008, Antrag am 11. 1. (in den zwei Wochen) `ja`, am 25. 1. `offen`; Prüfung am 11. 1. 2008, Antrag am 26. 1. `nein`. -/
theorem feststellungsantrag_altfassungen :
    feststellungsantragRechtzeitig true ⟨2006, 2, 28⟩ ⟨2006, 3, 2⟩ = .offen ∧ feststellungsantragRechtzeitig true ⟨2006, 3, 1⟩ ⟨2007, 12, 1⟩ = .ja ∧
    feststellungsantragRechtzeitig true ⟨2007, 1, 1⟩ ⟨2008, 1, 10⟩ = .ja ∧ feststellungsantragRechtzeitig true ⟨2007, 1, 1⟩ ⟨2008, 1, 11⟩ = .offen ∧
    feststellungsantragRechtzeitig true ⟨2008, 1, 10⟩ ⟨2008, 1, 11⟩ = .ja ∧ feststellungsantragRechtzeitig true ⟨2008, 1, 10⟩ ⟨2008, 1, 25⟩ = .offen ∧
    feststellungsantragRechtzeitig true ⟨2008, 1, 11⟩ ⟨2008, 1, 12⟩ = .ja ∧ feststellungsantragRechtzeitig true ⟨2008, 1, 11⟩ ⟨2008, 1, 26⟩ = .nein := by
  decide +kernel

/-- § 12 Abs 2 Satz 2: Ist die Klasse des Prüfungsfahrzeugs zulässig? Die angestrebte Klasse; die Prüfung für C1 auch auf C, die für D1 auch auf D. Geltende Fassung; D1 auf D ist erst seit 1. Oktober 2015 zulässig.
    Vorbehalt: Für A1, A2, A und F verlangt § 12 Abs 2 die Klasse nicht, das Ergebnis `false` sagt dort nichts über das Gesetz. Diese Klassen beantworten `motorradGenuegt` und `fGenuegt` in `FSGPV/Pruefungsfahrzeug.lean`. -/
def pruefungsfahrzeugKlasse (angestrebt fahrzeug : Klasse) : Bool :=
  fahrzeug = angestrebt || (angestrebt = .C1 && fahrzeug = .C) || (angestrebt = .D1 && fahrzeug = .D)

/-- § 12 Abs 2: Klasse gleich; C1 auf C und D1 auf D zulässig, nicht umgekehrt und nicht C auf B. -/
theorem pruefungsfahrzeug_klasse :
    pruefungsfahrzeugKlasse .B .B = true ∧ pruefungsfahrzeugKlasse .C1 .C = true ∧ pruefungsfahrzeugKlasse .D1 .D = true ∧
    pruefungsfahrzeugKlasse .C .C1 = false ∧ pruefungsfahrzeugKlasse .C .B = false ∧ pruefungsfahrzeugKlasse .D1 .C = false := by
  decide

end AustrianLawLean.FSG.Pruefung
