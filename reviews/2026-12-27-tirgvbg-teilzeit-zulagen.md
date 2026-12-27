# Review G-VBG 2012 Tirol: Überstunden, Herabsetzung der Wochendienstzeit, Zuwendungen (§§ 29, 31 bis 34, 38, 50, 65, 65a, 99, 119)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Zweiter Leser: erst Text und Fragen, dann der Code. Nichts gebaut, Beispiele sind von Hand aus den Definitionen gerechnet.
Nachgelesen: §§ 120, 121, 151 (als ohne Wirkung geführt, bestätigt). § 49 fehlt im Prüfumfang (Befund 3). 8 ObA 67/12d im Volltext: Parteien, § 65,
35 Jahre und Punkt 5.1 stimmen. Entscheidungstextsuchen zu Treueabgeltung und Sterbegeld wiederholt: 0 Treffer.

Pfade: `H` = AustrianLawLean/TirGVBG/Herabsetzung.lean, `M` = …/Mehrleistung.lean, `Z` = …/Zuwendungen.lean, `F` = AustrianLawLean/Fragen/TirGVBGTeilzeit.lean.

## Klasse 1 (falsches Ergebnis)

1. **`H` `pflege`: Die Herabsetzung wird gegen die Vollbeschäftigung geprüft, nicht gegen das eigene Ausmaß.**
   § 32c Abs 1: „eine Herabsetzung der regelmäßigen Wochendienstzeit“. Wer 20 von 40 Stunden arbeitet und 30 verlangt, erhält `ja` (`neu < voll`), obwohl das eine Erhöhung ist.
   Vorschlag: Feld `bisher`, Bedingung `neu < bisher`, Grenzbeispiel.
2. **`H` `beliebig`: `nein` für Restzeiten, die keine vollen Jahre sind.**
   § 34 Abs 3: verkürzte Zeiten „bleiben für eine neuerliche Herabsetzung der Wochendienstzeit gewahrt. Bruchteile eines Jahres können … nur ungeteilt in Anspruch genommen werden.“
   `monate % 12 = 0` und `bisherJahre : Nat` schließen den gewahrten Bruchteil (etwa 6 oder 18 Monate) aus. Vorschlag: `bisherMonate` und gewahrten Rest als Eingaben; ohne Angabe zum Rest bei krummer Dauer `offen`.

## Klasse 2 (fehlende Bedingung, irreführend)

3. **`Z` `treueProzent`, `F` `frage_tir_treueabgeltung`: Kürzung bei Teilzeit fehlt.**
   § 49 Satz 2: Der der Wochendienstzeit entsprechende Teil gilt „für die Treueabgeltung (§ 65a)“. Vorschlag: in Kopf, Docstring und Antwort nennen („bei Teilzeit anteilig“), besser Betragsfunktion mit Ausmaß.
4. **`Z` `treueProzent`: Verbleib und spätere Inanspruchnahme sind eine Zahl.**
   § 65a verlangt beides: Pension „nicht zum frühest möglichen Zeitpunkt zur Gänze“ und „ein Jahr länger im Dienstverhältnis verbleibt“. 50 Monate Aufschub bei 3 Monaten Verbleib ergeben im Modell 300.
   Vorschlag: eigene Eingabe für den Verbleib; in der Antwort die Annahme nennen.
5. **`H` `altersteilzeit`, `bildungsteilzeit`: Sperre während Pensionsteilzeit fehlt.**
   § 32e Abs 6: „Während einer Pensionsteilzeit ist eine Herabsetzung … nach § 32a oder § 32d nicht zulässig.“ Nur die Gegenrichtung steht in `pensionsteilzeit`; der Kopf behauptet die Sperre. Vorschlag: Feld in `Alter` und `Bildung`, Beispiel.
6. **`Z` `sonderzahlung`: Tage mit gekürztem Entgelt zählen null.**
   § 38: ohne ununterbrochenen Anspruch auf das volle Entgelt „nur der entsprechende Teil“. Halbes Quartal voll, halbes mit halbem Entgelt: Modell 50 v. H. der Sonderzahlung, entsprechend wären rund 75.
   Vorschlag: gekürzte Tage anteilig als Eingabe, oder im Docstring die Annahme „sonst gar kein Entgelt“ nennen.
7. **`H` `verlaengerungZulaessig`, `karenzWechselZulaessig`: Voraussetzungen fehlen.**
   § 32b Abs 5: Verlängerung nur, wenn die Teilzeit „aus ärztlicher Sicht weiterhin zweckmäßig“ ist. § 32d Abs 7: „für die restliche Dauer der Rahmenfrist einmalig ein Wechsel“.
   Vorschlag: Eingaben für Zweckmäßigkeit, früheren Wechsel und Rest der Rahmenfrist.
8. **`Z` `monatsanteil`: Nach dem Ende immer 0.**
   § 50 Abs 3 Satz 2: Bei Verschulden des Dienstgebers am Austritt „behält der Vertragsbedienstete seinen Anspruch“. Der Docstring nennt Abs 3, die Funktion hat keine Eingabe dafür. Vorschlag: Annahme „kein solcher Austritt“ nennen oder `none`.
9. **`F` `frage_tir_bildungsteilzeit`: Voraussetzungen unvollständig.**
   Antwort „Ja“ nennt weder § 32d Abs 6 (keine Bildungsteilzeit mit Antritt in den letzten vier Jahren) noch die Dauer (vier Monate bis zwei Jahre, Beispiel: 24), die Schriftform und § 32e Abs 6. Vorschlag: ergänzen.

## Klasse 3 (Wortlaut, Benennung)

10. **`Z` `jubilaeumsAnspruch`, Kopf, `F` `frage_tir_jubilaeum_kann`: „grundsätzlich“ fehlt.** 8 ObA 67/12d, 5.1: »darf vom Dienstgeber grundsätzlich nur dann verweigert werden«. Vorschlag: in Kopf und Antwort übernehmen.
11. **`H` Befunde: „Elternteilzeit unter 30 v. H.“ ist der falsche Begriff.** Der Satz betrifft § 32 (Herabsetzung zur Betreuung); Elternteilzeit ist die nach Mutterschutz- und Karenzrecht (§ 34 Abs 2). Vorschlag: „Herabsetzung zur Betreuung eines Kindes“.
12. **`Z` Kopf zu § 50: „ohne“ steht als Zitat, § 50 sagt „hat die Einrechnung zu unterbleiben“.** Vorschlag: richtig zitieren oder ohne Anführung.
13. **`M` `abzugeltendHundertstel`: offene Lesart ohne Hinweis.** § 29 Abs 10: „Überstunden, die am Ende eines Kalendermonats die Zahl 80 überschreiten“. Ob bewertete oder geleistete Stunden zählen, sagt der Satz nicht ausdrücklich. Vorschlag: unter „Lesarten“ nennen.
14. **`H` `endetVorzeitig`, `spaetestensEnde`: Verhältnis unklar.** § 32a Abs 3 Satz 2 schiebt bei vorzeitiger Alterspension wegen langer Versicherungsdauer das Ende hinaus; `anspruch = true` liefert trotzdem sofort `true`.
    Vorschlag: im Docstring von `anspruch` diese Pension ausnehmen; offen lassen oder nennen, ob Satz 2 auch für Vereinbarungen nach Abs 1a gilt.
15. **`H` `bildungsteilzeit`: Lesart zu § 32d Abs 6 nicht genannt.** Der Text sagt „frühestens nach dem Ablauf von vier Jahren … vereinbart werden“, geprüft wird der Beginn, nicht der Abschluss der Vereinbarung.

## Klasse 4 (Kosmetik)

16. Die Satznamen `kind_grenze` (auch NOeLVBG) und `faktoren` (auch BPGG) sind nicht projektweit eindeutig. Vorschlag: Präfix `tir_`.
17. `H` `verlaengerungZulaessig` nennt im Docstring „Änderungen höchstens zweimal“, modelliert das aber nicht; `pensionsteilzeit` lässt bei kleinem `bisher` auch `neu = 0` zu; „Rechtsprechung: … nicht ausgewertet“ in `H` und `M` besser durch Suchworte und Trefferzahl ersetzen.

Fristen und Stichtage an den Grenzen (Wochenfrist § 29, § 32 Beginn und Ende, Höchstdauer § 32a je Beginnjahr, § 32d Teile und Vierjahresfrist, 42 Monate § 65a) stimmen mit der eigenen Rechnung überein.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | `Herabsetzung.pflege`: neues Feld `bisher`; verlangt `neu < bisher`, Grenzbeispiel in `pflege_grenze`. |
| 2 | `beliebig`: Feld `bruchteil` (§ 34 Abs 3); Beispiele mit und ohne gewahrten Bruchteil. |
| 3 | `Zuwendungen.treueBetrag` mit Teil nach § 49 Satz 2; Frage nennt ihn. |
| 4 | `treueProzent` hat getrennt `monate` (Aufschub) und `verbleib`. |
| 5 | `altersteilzeit` und `bildungsteilzeit`: Feld `pensionsteilzeit` (§ 32e Abs 6). |
| 6 | `sonderzahlung` rechnet im Verhältnis des zustehenden zum vollen Entgelt. |
| 7 | `verlaengerungZulaessig` mit Wertung zur ärztlichen Zweckmäßigkeit; `karenzWechselZulaessig` mit Rahmenrest und Einmaligkeit. |
| 8 | `monatsanteil`: `ende` ist als letzter Tag des Anspruchs beschrieben (§ 50 Abs 3 Satz 2). |
| 9 | Antwort zur Bildungsteilzeit nennt Dauer, Schriftform, Pensionsteilzeit und vier Jahre. |
| 10 | „grundsätzlich“ in Kopf und Antwort ergänzt. |
| 11, 12 | Befund und Zitat berichtigt. |
| 13 | Lesart zu den 80 Stunden im Kopf. |
| 14, 15 | Docstrings von `endetVorzeitig` und `bildungsteilzeit` nennen die Lesarten. |
| 16, 17 | Namen `tir_kind_grenze`, `tir_arzt_faktoren`; `pensionsteilzeit` verlangt `neu > 0`; Suchworte und Trefferzahlen in den Köpfen. |

Nach der Überarbeitung bauen die vier Module mit `--wfail`, die Gesetzeszitate sind gefunden.

## Nachtrag: zweite Runde zu den ergänzten Regeln

Die Stellenprüfung zeigte nicht zugeordnete Absätze; die fehlenden Regeln (§§ 29, 32b bis 34, 50, 65, 119) wurden ergänzt und
von einem zweiten Agenten gegen den Wortlaut gelesen.

| Fund | Erledigung |
|---|---|
| `bereitschaftJedenfalls` galt auch für Ärzte mit Pauschale | Eingabe `arzt` |
| Erstreckte Fristen nach § 29 Abs 3 und 5 ergaben „nicht rechtzeitig“ | Eingabe `erstrecktBis` |
| Abgerundet statt § 51 Abs 4 (kaufmännisch) | `cent`, auch in den älteren Funktionen |
| `aenderungVereinbar` ergab ohne entgegenstehende Interessen `offen` | gibt die Wertung zurück |
| § 33 Abs 2 fehlte in `mehrdienstZulaessig` | Eingabe `ganzeStunden` |
| § 32b Abs 7 und die Eingabe in `monatsanteil` widersprachen sich | Docstring ergänzt |
| `einrechnung` ohne Verschulden und Zeitraum | beide Eingaben, sonst `none` |
| Höchstende in `antrittZulaessig` fest verschoben | dazwischen `offen` |
| Leere Monatsliste ergab 0 Cent; Übergenüsse nicht modelliert | `none`; `uebergenussRueckforderbar` |
| Begründung zu § 29 Abs 7 Satz 1 nannte eine Eingabe, die es nicht gibt | berichtigt |
| Satznummer des Verweises in § 29 Abs 7 | unverändert: die Stellenprüfung führt beide Sätze als einen |
