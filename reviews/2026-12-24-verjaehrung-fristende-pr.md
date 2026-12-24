# Gegenprüfung: Verjährung, Fristende an einem freien Tag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb)

Gegenstand: `ABGB/Verjaehrung.lean` samt den Änderungen in `Faelle/Geldboerse.lean` und `Fragen/FundUndVerjaehrung.lean`, die Abnehmer des Moduls, das
Prüfblatt und das Review `2026-12-24-verjaehrung-fristende.md`. Zuerst eigene Antworten aus den Gesetzestexten, dann der Diff; strittige Werte mit
`#eval` nachgerechnet. RIS und Netz nicht abgefragt.

## Eigene Antworten (dreijährige Frist) und Vergleich

| Fall | Eigene Antwort | Modell |
|---|---|---|
| Ende Sa 13. 1. 2029 / So 14. 1. 2029 | letzter Tag Mo 15. 1. (Samstag nach Art 5) | gleiche Regel |
| Ende Karfreitag 30. 3. 2029 | 30. 3. oder Di 3. 4. (Notifikation offen) | gleiche Regel |
| Ende Mo 24. 12. 2029 | bleibt | gleiche Regel |
| Beginn 29. 2. 2028 | Fr 28. 2. 2031 | gleiche Regel |
| Anerkenntnis bis zum verschobenen Ende | unterbricht (Anwendung von Art 5), am Werktag danach nicht | gleich |
| § 1494 Abs 3, auch zwei Anerkenntnisse | jedes in der laufenden Zeit unterbricht, Ende nie vor Wegfall plus zwei Jahre | gleich bei `weggefallen`; `dauertAn` siehe Fund 4 |
| Anerkenntnis während des Hindernisses | neue Frist; ob ihr Beginn nach § 1494 Abs 1 und 2 gehemmt ist, ist eine zweite Lesart | siehe Fund 5 |

**Ergebnis:** Kein Fund der Klasse 1. Die Reihenfolge von frühem und spätem Ende lässt sich durch Anerkenntnisse nicht stören: Die späte Lesart nimmt
jedes Anerkenntnis an, das die frühe annimmt, und ein späteres Anerkenntnis führt nie zu einem früheren Ende (Anerkenntnisse in zeitlicher
Reihenfolge, Annahme 4). `klageWirkt`, `stand` und `ausgang` passen bei `dauertAn` zueinander. Die Abnehmer (`BTVG/Haftung`, `ABGB/VerjaehrungHemmung`,
`ABGB/VerjaehrungSchadenersatz`, `Faelle/Mediationsvergleich` u. a.) rechnen mit `endeNach` und werden durch die Änderung nicht falsch. Keine Stelle
behauptet noch, dieses Modul verschiebe nicht. Die Daten in `samstag_klage_am_montag`, `karfreitag_ende_offen`, der neuen Frage und `variante_f`
stimmen.

## Funde

### Klasse 2

1. **Karfreitag bis 2011 ist `offen`, obwohl das Ergebnis feststeht (`letzterTag`, `verschoben`, Annahme 0 „Daten ab dem Jahr 2000“).** Bis
   31. 12. 2011 erfasste das Bundesgesetz BGBl. Nr. 37/1961 den Karfreitag (Kopf von `Grundlagen/Fristende.lean` und `ABGB/VerjaehrungHemmung.lean`).
   Beispiel: Beginn 10. 4. 2006, rechnerisches Ende Karfreitag 10. 4. 2009. Das Modell liefert `offen (10. 4., 14. 4.)`; nach dem Gesetz endete die
   Frist am 14. 4. 2009. Vorschlag: für Enden bis 2011 den Karfreitag als frei rechnen, oder die Annahme auf Enden ab 2012 einschränken und den Fall
   unter „Nicht modelliert“ nennen.
2. **Das Prüfblatt widerspricht dem Code.** Abschnitt 1 nennt das Anerkenntnis im verschobenen Zeitraum „offen“; das Modell lässt es unterbrechen
   (`anerkenntnis_bis_zum_verschobenen_ende`). Die Aussage, keine ältere Rechtslage sei erreichbar, übergeht das Gesetz von 1961 (Fund 1).

### Klasse 3

3. **Befund „Anerkenntnis bis zum verschobenen Ende“ ist zu weit.** „Endet die Frist an einem Samstag, unterbricht auch ein Anerkenntnis am Sonntag
   oder Montag danach, am Dienstag nicht mehr“ gilt nicht, wenn der Montag ein Feiertag ist. Gegenbeispiel: Beginn 24. 10. 2023, Ende Sa 24. 10. 2026,
   Mo 26. 10. Feiertag, `letzterTag` ist Di 27. 10.; ein Anerkenntnis an diesem Dienstag unterbricht (Ende 27. 10. 2029). Vorschlag: „bis zum nächsten
   Werktag“ oder das Datum des Beispiels nennen.
4. **Die Behebung von Fund 2 des früheren Reviews greift nur bei `weggefallen` (`grundEnde`; der Zweig war schon vorher so).** Beginn 5. 12. 2023,
   `dauertAn`, Anerkenntnis 1. 6. 2027: Eine Klage am 10. 1. 2028 ergibt `offen`, der Stand `hindernisDauertAn`. Solange das Hindernis besteht, kann die
   Zeit nach § 1494 Abs 3 nicht geendet haben, das Anerkenntnis unterbricht also, und die neue Frist läuft bis mindestens 2030. Vorschlag: als
   Grenze nennen oder in einem Folgebeitrag beheben.
5. **Neubeginn während des Hindernisses ist fest entschieden (schon vorher so).** Beginn 5. 12. 2023, Anerkenntnis 1. 6. 2025, Hindernis weggefallen
   am 1. 1. 2029: Das Modell rechnet das Ende 1. 1. 2031. Hemmt § 1494 Abs 1 und 2 den Anfang der neuen Frist, liefe sie drei Jahre ab Wegfall.
   Annahme 5 verweist für den verschobenen Beginn auf den Parameter `beginn`; für die Frist nach einem Anerkenntnis kann der Aufrufer ihn nicht
   setzen. Vorschlag: als Lesart im Kopf nennen.

### Klasse 4

6. **`ende` ist am Karfreitag die frühe Lesart, ohne es zu sagen.** Beginn 26. 3. 2024, Anerkenntnis 30. 3. 2027: `ende` liefert 26. 3. 2027, während
   `letzterTag` bis 2030 offen ist. Vorschlag: Docstring „ohne den Karfreitag als freien Tag“.
7. **Docstring von `Stand.klageFortsetzungOffen`** beginnt mit „Rechtzeitige, nicht unstatthafte Klage liegt vor“ und nennt dann die offene
   Rechtzeitigkeit. Vorschlag: wie bei `Ausgang.klageFortsetzungOffen` ohne „Rechtzeitige“.
8. **Anerkenntnis am freien Tag ist eine Lesart.** Der Befund sagt „Anwendung“ und „nicht belegt“, nennt aber die Gegenlesart nicht (Art 5 verlängert
   nur für die Handlung des Berechtigten), und kein Satz zeigt den Unterschied. Vorschlag: als Lesart mit Gegenlesart bezeichnen.
9. **Aussage zur Suche im Modulkopf.** Sie nennt „Samstag“, „Sonntag“, „Feiertag“ neben „Anerkenntnis“. Die gespeicherten Trefferseiten bestätigen
   55 Treffer für § 1497 mit „Anerkenntnis“ und 2 für § 903 mit „Verjährung“; die Mehrwortsuchen mit „Sonntag“ und „Feiertag“ waren leer, und das
   Leseprotokoll hält Mehrwortsuchen selbst für nicht verlässlich. Belastbar ist nur, dass die gelesenen Listen die Frage nicht beantworten.
10. **Unausgesprochene Annahme zu § 1494 Abs 3.** Anerkenntnisse bis Wegfall plus zwei Jahre zählen auch dann, wenn die Grundfrist schon vor Beginn
    des Hindernisses abgelaufen wäre; das Modell kennt dessen Beginn nicht. Vorschlag: Annahme 5 um „das Hindernis trat während der laufenden Frist
    ein“ ergänzen.

## Früheres Review

Die Behebungen der Funde 1, 3, 4, 5, 6, 7, 8 und 9 halten (zu 4 siehe noch Fund 7 oben, zu 9 Fund 9). Fund 2 ist für das weggefallene Hindernis
behoben, für das fortdauernde nicht (Fund 4).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Unter „Nicht modelliert“ in `ABGB/Verjaehrung.lean` ausgewiesen (Antwort bleibt `offen`, nicht falsch). |
| 2 | Das betraf ein Arbeitsblatt außerhalb des Beitrags; berichtigt. |
| 3 | Befund auf „bis zum nächsten Werktag“ gefasst, die Tage als Beispiel genannt. |
| 4 | Befund auf den weggefallenen Fall begrenzt; `dauertAn` unter „Nicht modelliert“ genannt. Bestand schon vorher, Antwort `offen`. |
| 5 | Als Lesart mit Gegenlesart in Annahme 5 genannt, Beispiel mit dem Unterschied ergänzt. |
| 6 | Docstring von `ende` ergänzt. |
| 7 | Docstring von `Stand.klageFortsetzungOffen` berichtigt. |
| 8 | Gegenlesart im Befund genannt, Beispiel ergänzt. |
| 9 | Absatz zur Suche berichtigt. |
| 10 | Annahme 5 ergänzt. |
