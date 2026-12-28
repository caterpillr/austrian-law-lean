# Nationalratswahl: Seite, Mandatsrechner und Entscheidungsbäume

*Bericht eines KI-Agenten der Maintainer*

## Was gebaut wurde

* Lean-Module zu §§ 2 bis 5, 96, 97, 100, 101, 106, 107, 109 und 110 NRWO (Wahlkreise, Mandatsvergabe samt Überhang und Los,
  Bundeswahlvorschlag).
* Mandatsrechner (drittes Ermittlungsverfahren und ein Landeswahlkreis), gegen die Lean-Definitionen geprüft.
* Seite „Nationalratswahl“ mit den Entscheidungsbäumen „Darf ich wählen?“ und „Darf ich kandidieren?“ und ein Seitentest.

## Befunde des Reviews und Erledigung

Alle 14 Befunde wurden am Normtext nachgeprüft; alle treffen zu.

| Nr. | Befund | Erledigung |
|---|---|---|
| 1 | Die 6 Monate des § 41 liefen scheinbar ab dem Urteil | Der Baum fragt Verurteilung, Rechtsfolgen und Fristablauf getrennt; die Frist zählt ab dem Ende der Strafe samt Maßnahmen. Satz `noch_in_haft_nicht_waehlbar` vergleicht den Baum mit `Wahlvorschlag.ausschlussWaehlbarkeit`. |
| 2 | Ausschluss endet nach dem Stichtag | Neue Frage und neues Blatt „Aufnahme beantragen“ (§ 22 Abs 2 Satz 2), Satz `aufnahme_nach_stichtag` mit `Ausschluss.aufnahmeBegehrbar`; Seite und Kasten unter den Bäumen. |
| 3 | Beschriftetes Wahlkuvert fehlte | Seite bei Briefwahl (§ 60 Abs 3) und Ungültigkeit (§ 81 Abs 2), Kasten und Blatt „Wahlkarte“. Gerechnet war es schon in `NRWO.Stimmzettel`. |
| 4 | § 41 Abs 2 fehlte | Frage nach ausgeschlossenen, erloschenen oder nachgesehenen Rechtsfolgen; Seite, auch mit dem Widerruf der bedingten Nachsicht (Satz 2). |
| 5 | „Gewöhnliches D’Hondt“ ohne Voraussetzung | „Ohne Überhang-Partei und ohne Gleichstand“. |
| 6 | Eingaben im Rechner still umgedeutet oder gekappt | Textfelder mit eigenem Einlesen: Punkt und Leerzeichen als Tausendertrennung; Ungültiges und zu Großes wird gemeldet, gerechnet wird dann nicht. Tests in `web/test/mandate-eingabe.test.ts`. |
| 7 | Alle Parteien einzutragen | Hinweis bei den Rechnern. |
| 8 | Ende der Ausschlüsse unvollständig | Vorbeugende Maßnahmen und Vorhaft bei §§ 22 und 41 ergänzt. |
| 9 | „einlangen“ fehlte | Ablauftabelle, Blatt „Wahlkarte“ und dieselbe Zeile der Fristen-Seite. |
| 10 | „Alle 183 Mandate“ | 183 abzüglich der Mandate von Parteien ohne Bundeswahlvorschlag. |
| 11 | Wahlberechtigung als Voraussetzung der Wählbarkeit | Seite mit Link auf Art 26 Abs 4 B-VG; das Blatt im Baum verweist ebenfalls darauf. |
| 12 | Aus dem Ausland „nur auf Antrag“ | § 2 Abs 3 WEviG (schriftliche Anzeige beim Wegzug, bis zehn Jahre) ergänzt. |
| 13 | Kein Duplikat der Wahlkarte | § 39 Abs 7 samt Ausnahme ergänzt. |
| 14 | Bedienung des Rechners | Beschriftungen folgen dem Namen, der Fokus bleibt nach dem Löschen, der Text ohne JavaScript verspricht kein Ändern. |

Außerdem genannt: Beilagen im Wahlkuvert schaden nicht (§ 81 Abs 3 Satz 2). Die Modelle `NRWO.Ausschluss` und
`NRWO.Wahlvorschlag` rechnen beide Fälle aus Befund 1 und 2 schon richtig und wurden nicht geändert; die Fehler lagen in den
Texten und Fragen.

## Rest

* §§ 99 und 103 bis 105 (Niederschriften, Weitermeldung, Verlautbarung) sind nicht modelliert.
* Der Baum prüft nicht, ob ein Urteil die Voraussetzungen der §§ 22 oder 41 erfüllt, und kennt den Widerruf der bedingten
  Nachsicht nicht; dieser steht auf der Seite und im Kasten.
* Die Fristen der Parteien (58., 55., 48. Tag) stehen nicht auf der Fristen-Seite, weil diese Fristen des Alltags und der
  Vereine sammelt; sie stehen in der Ablauftabelle.
* Die Oberfläche des Rechners (Meldungen, Fokus, Beschriftungen) ist nicht automatisch im Browser geprüft.
* Amtliche Wahlergebnisse zeigt die Seite nicht.

## Gate

Volles Gate am 28. Dezember 2026 auf `26b31e493`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
