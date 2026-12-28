# Review NÖ Vater-Karenzurlaubsgesetz 2000 (28. 12. 2026)

`K` = `AustrianLawLean/NOeVKG/Karenzurlaub.lean`, `F` = `AustrianLawLean/Fragen/NoeVaterKarenzurlaub.lean`. Grundlage: RIS-Gesamttext (in Kraft 29. 12. 2026). Nicht gebaut.

## Funde

1. **1** K `spaetestesEnde` (Docstring, `example`, Kopf „Zählweise“): § 4 Abs 4 „spätestens mit dem Ablauf des zweiten Lebensjahres des Kindes“; das Modell rechnet `plusJahre 3`, Tag vor dem DRITTEN Geburtstag (ein Jahr zu spät). Fix: `(geburt.plusJahre 2).vortag`; Geburt 1. 3. 2027 ergibt 28. 2. 2029; Grenztests 28. 2./1. 3. 2029.
2. **1** K `aufschubFrist`, `aufschubFristEingehalten`, `aufschub_frist_beispiele`, Befund 4: § 7 Abs 1 „Aufgeschobener Karenzurlaub kann nur in Anspruch genommen werden, wenn der Karenzurlaub[…]spätestens […] mit Ablauf des 21. Lebensmonates […] beendet wird“, Satz 1 „bis zum Ablauf des siebenten Lebensjahres des Kindes verbraucht“. Befristet ist der (laufende) Karenzurlaub als Voraussetzung des Aufschubs, nicht der aufgeschobene Teil; das Modell verlangt, dass der aufgeschobene Teil bis Monat 21/18 endet. Fix: Parameter als Ende des nicht aufgeschobenen Karenzurlaubs führen und umbenennen (Ergebnis: Aufschub möglich ja/nein); Befund und Docstrings anpassen.
3. **1** F `frage_aufschub_frist`: fragt, ob der AUFGESCHOBENE Karenzurlaub am 1. 12. 2028 noch beendet werden darf, und antwortet „Nein“. Nach § 7 Abs 1 Satz 1 darf er bis zum Ablauf des siebenten Lebensjahres verbraucht werden. Fix: fragen, ob ich noch aufschieben kann, wenn mein Karenzurlaub erst am 1. 12. 2028 endet.
4. **1** (Randfall) K `dauerZweiMonateReicht`, `aufschubFrist`, `spaetestesEnde`: `plusMonate`/`plusJahre` klemmen und ziehen dann noch `vortag` ab. Beginn 31. 12. 2026: Ende 27. 2. 2027 „reicht“ (nach § 902 Abs 2 ABGB als Lesart erst 28. 2.); Geburt 29. 2. 2028: Lebensjahr endet im Modell am 27. statt 28. 2. Fix: bei geklemmtem Tag kein `vortag`, oder Lesart nennen und Beispiel ergänzen.
5. **2** K `anspruchNachParagraph3`, `## Nicht modelliert`: § 3 „eine gleichzeitige Inanspruchnahme von Karenzurlaub durch beide Elternteile ist ausgenommen im Falle des § 6 Abs. 2 nicht zulässig“; fehlt als Eingabe und in der Liste (dort nur § 6 Abs 2), Ergebnis `ja`, auch wenn die Mutter gleichzeitig in Karenz ist. Fix: Feld `mutterGleichzeitigInKarenz` oder ausdrücklich listen.
6. **2** K `## Nicht modelliert`: § 7 Abs 1 Satz 1 „Drei Monate […] bis zum Ablauf des siebenten Lebensjahres“: Höchstmaß drei Monate und Verbrauchsgrenze fehlen im Modell und in der Liste (nur Abs 2, 4, 5 genannt). Fix: modellieren oder listen.
7. **2** K `spaetestesEnde`/Liste: § 6 Abs 2 „endet der Anspruch auf Karenzurlaub einen Monat vor dem im § 4 Abs. 4 erster Fall […] vorgesehenen Zeitpunkt“; die Liste nennt nur den gleichzeitigen Monat, nicht das frühere Ende. Fix: Eingabe `gleichzeitigerMonat` oder listen.
8. **2** K `schutzBeginn`/Liste: § 10 Abs 2 Satz 2 „Für den aufgeschobenen Karenzurlaub beginnt der […] Schutz mit der Bekanntgabe gemäß § 7 Abs. 4 zweiter Satz“; weder im Docstring noch unter „Nicht modelliert“. Fix: nennen, welche Bekanntgabe einzusetzen ist.
9. **2** F `frage_frueheste_karenz`: „keine Früh- oder Mehrlingsgeburt“; § 4 Abs 2 „Früh-, Mehrlings- oder Kaiserschnittgeburten zwölf Wochen“. Bei Kaiserschnitt ist der 27. 4. falsch. Fix: „oder Kaiserschnitt“ ergänzen.
10. **2** K Befund 5: „Wird die Karenz vor der Geburt bekanntgegeben, beginnt der Schutz mit der Geburt“; `schutz_nie_vor_geburt` beweist nur „nicht vor der Geburt“, die Gleichheit zeigt nur ein `example`. Fix: Satz `Datum.le geburt b = false → schutzBeginn geburt b = geburt`.
11. **2** K Befunde 2 und 4, Docstring `dauer_grenze_zwei_monate` („ein Monat nie“): allgemeine Aussagen („verschiebt um vier Wochen“, „endet früher“, „nie“), bewiesen sind nur Beispiele für 1. 3. 2027. Fix: „zum Beispiel“ oder Allsätze.
12. **2** K `## Geltungsbeginn`: „Für Geburten davor ist die Vorfassung maßgeblich“; der Gesetzestext knüpft die Novelle nicht an den Geburtstag (§ 17 Abs 2 regelt nur 1999/2000). Fix: als Annahme kennzeichnen.
13. **2** K `teilungZulaessig`: § 6 Abs 1 Z 1 „mindestens zwei Monate“; Eingabe nur ganze Monate (2,5 Monate nicht darstellbar), und `[]` ergibt `true`. Fix: Teile als Beginn/Ende mit `dauerZweiMonateReicht`, leere Liste ausschließen.
14. **2** K `meldefristFruehesterBeginn`: liefert einen festen Tag, obwohl der Werktagsrahmen laut Liste offen ist (Geburt 6. 3. 2027: Fristende Samstag 1. 5.). Fix: am Wochenende/Feiertag beide Enden ausgeben oder im Befund/Docstring die Folge nennen.
15. **3** K Befund 6: „§ 5 Abs 1 Satz 6“; „Werden diese Fristen versäumt“ ist Satz 5.
16. **3** K `## Nicht modelliert`, Punkt 2: „§ 3 und § 9 … ob ein Ereignis (…) ist, ist nicht als Eingabe geführt“ ist verstümmelt und nennt § 3, der modelliert ist. Fix: „§ 9 (Verhinderungskarenz) nicht modelliert“.
17. **3** K Liste, § 6 Abs 1 Z 2: „unmittelbar nach dem Beginn“; der Text sagt „zu einem in § 4 Abs. 1 oder 2 vorgesehenen Zeitpunkt oder im unmittelbaren Anschluss an einen Karenzurlaub der Mutter“.
18. **3** K Docstring `anspruchNachParagraph3`: „Ohne Dienstverhältnis zum Land“; auch Gemeinde und Gemeindeverband (§ 2).
19. **3** F `frage_frueheste_karenz`/`frage_fruehgeburt`: „Ja, …“ auf „Ab wann“/„Wie ist es“. `frage_ein_monat`: der Satz „Bis zum 30. April 2027 reicht es“ steht nicht im Satz der Frage. Fix: „Ja“ streichen, Konjunktion beweisen.

## Gegengeprüft ohne Fund

- Frühester Beginn ohne Anspruch der Mutter: 27. 4. 2027, Früh-/Mehrlings-/Kaiserschnitt 25. 5. 2027; mit Anspruch Tag nach dem Verbot; GSVG/BSVG-Verschiebung als offen gelistet.
- Zwei Monate ab 1. 3. 2027 bis 30. 4. 2027; Meldefrist 26. 4. 2027 einschließlich; Schutzende 28. 7. 2027 nach Karenzende 30. 6.; Schutzbeginn 1. 3. 2027 bei Meldung 1. 12. 2026.
- `anspruch_nie_bei_bundesrecht` allgemein; `versaeumnisHindertNicht` passt zu „kann … sofern nicht“.
- Zitate im Kopf (§§ 2, 3, 4, 5, 6, 7, 10) gegen den Gesamttext gelesen: wortgleich (einschließlich „Karenzurlaubspätestens“).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Klasse 1) | Geprüft: „Ablauf des zweiten Lebensjahres“ endet am Tag vor dem zweiten Geburtstag (Lesart wie beim Lebensmonat). `spaetestesEnde` = `plusJahre 2`, Beispiel 28. 2. 2029. |
| 2 (Klasse 1) | Geprüft: § 7 Abs 1 Satz 2 nennt den vorangehenden Karenzurlaub, nicht den aufgeschobenen Teil. `aufschubFrist` und `aufschubFristEingehalten` umbenannt in der Beschreibung; Befund 4 und Übersicht angepasst. |
| 3 (Klasse 1) | Frage 4 neu gefasst: Karenzurlaub vor dem Aufschub bis 1. 12. 2028 ist „Nein“ (`aufschubFristEingehalten … = false`). |
| 4 (Klasse 1, Randfall) | Lesart bleibt; die Klemmregel bei 29. bis 31. und 29. 2. ist ausdrücklich unter „Nicht modelliert“ genannt, nicht geprüft. |
| 5 | § 3 Satz 2 (gleichzeitige Karenz) als „Nicht modelliert“ genannt. |
| 6 | § 7 Abs 1 Höchstmaß und Verbrauchsgrenze als „Nicht modelliert“ genannt. |
| 7 | § 6 Abs 2 als „Nicht modelliert“ genannt. |
| 8 | § 10 Abs 2 Satz 2 als „Nicht modelliert“ genannt. |
| 9 | Frage 1 und 2 nennen Kaiserschnitt; Frage 1 beweist „Nein“ für den 26. 4. 2027. |
| 10 | `schutz_vor_geburt_bekanntgabe` ergänzt (Fall „vor der Geburt bekanntgegeben“). |
| 11 | Befunde als Beispiele gefasst („zum Beispiel“, „nicht“ statt „nie“). |
| 12 | Vorfassungs-Vorbehalt als Annahme gekennzeichnet. |
| 13 | `teilungZulaessig` verlangt nun eine nichtleere Liste; `[]` ist „nein“ (Theorem). Ganze Monate bleiben Eingabe. |
| 14 | Fristen auf Wochenende und Feiertag als „Nicht modelliert“ genannt. |
| 15 | Befund: „letzter Satz“ von § 5 Abs 1. |
| 16 | Verstümmelten Punkt zu § 3 und § 9 neu gefasst. |
| 17 | § 6 Abs 1 Ziffer 2 wörtlich. |
| 18 | `anspruchNachParagraph3`-Docstring nennt Gemeinde und Gemeindeverband. |
| 19 | Fragen neu gefasst als Ja/Nein-Fragen; jede Antwort wird durch einen Satz bewiesen (Gegenbeispiel mit beiden Seiten). |
