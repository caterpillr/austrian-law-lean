# Semantische Gegenprüfung: Nacharbeit PH, Integration, Fischerei, Tierärzte, Ziviltechniker (22. 12. 2026)

Geprüft wurden `HG/*`, `IntG/*`, `StmkFischG/*`, `TAeG/Berufsberechtigung`, `ZTG/Befugnis`, die vier Fragen-Module und die Fälle
`Integrationspflicht` und `Mindeststudienleistung`, gegen die Normtexte im Zwischenspeicher. Rechtssatz-Zitate wurden nicht geprüft
(eigene Prüfung), es wurde nichts am RIS abgerufen. Keine Datei außer diesem Bericht wurde geändert.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine Funde.

## Klasse 2 (Widerspruch zwischen Text, Modell und Prosa)

1. **`AustrianLawLean/TAeG/Berufsberechtigung.lean`, `ergebnis` (Dienstleistung ohne Ausweis).** Kopf, ‚Nicht modelliert‘: Für eine
   Dienstleistung sagt das Modell ‚nicht modelliert‘. Die erste Abfrage (`!b.eingetragen || !b.ausweisErhalten || …`) greift aber vor
   der Dienstleistung. § 9 Abs 2 nimmt Personen nach § 7 Abs 1 ausdrücklich vom Tierärzteausweis aus; § 9 Abs 5 knüpft bei § 7 Abs 2
   an eine Meldebestätigung, nicht an den Ausweis. Gegenbeispiel:
   `ergebnis { tierarztin with berufssitzInland := false, dienstleistung := true, ausweisErhalten := false } .ja = .nichtBefugt`,
   also `befugtW = .nein` statt ‚nicht modelliert‘. Gerade der typische Dienstleister erhält so ein falsches Nein. Das Beispiel
   ‚alle Ausgänge‘ prüft nur den Fall mit Ausweis. Ebenso rechnet `eintragungErfordernisse` für Dienstleister die Erfordernisse des § 6,
   obwohl § 5 Abs 2 dort auf § 7 verweist. Behebung: die Dienstleistung vor der Ausweisabfrage behandeln (Erlöschen und Ruhen dürfen
   vorgehen).
2. **`AustrianLawLean/HG/Fristen.lean`, Kopf, `## Befunde`, ‚Offen, wo das Gesetz offen lässt‘.** ‚Nach dem 31. Oktober bzw. 31. März
   ist es „nein“ (`nach_nachfrist_nein`)‘ stimmt seit der Verschiebungslogik nicht mehr: Am 1. und 2. 11. 2026 ist `zulassungMoeglich`
   `.offen` (`beispiel_zulassungMoeglich`). Der Satz verlangt `bisStichtag … = .nein`, also nach dem nächsten Werktag. Auch ‚vor dem Ende
   der Nachfrist‘ ist entsprechend zu fassen.
3. **`AustrianLawLean/ZTG/Befugnis.lean`, Kopf, Annahme (6).** ‚Praxis außerhalb des Masterstudiums oder des letzten Abschnitts des
   Diplomstudiums zählt nicht‘ sagt wörtlich, dass auch die Praxis nach dem Studium nicht zählt. Das Modell (`nachStudium`) zählt sie
   voll, wie § 6 Abs 1 es verlangt. Gemeint ist Praxis **während oder vor** dem Studium außerhalb dieser Abschnitte. Dafür taugt auch
   der Hinweis ‚`imStudium` ist entsprechend zu setzen‘ nicht: Mit `false` zählt ein solcher Block ungedeckelt, mit `true` gedeckelt.
   Ausschließen kann man ihn nur, indem man ihn weglässt (oder über `zaehlendeArt`, das etwas anderes bedeutet).

## Klasse 3 (überzogene Aussagen, verdeckte Voraussetzungen, fehlende Fälle)

4. **`ZTG/Befugnis.lean`, `praxisErfuellt` / `Praxisblock`.** § 6 Abs 1 Satz 1 verlangt, dass die Praxis geeignet ist, die erforderlichen
   Kenntnisse zu vermitteln. Dafür gibt es weder ein Feld noch eine Annahme noch einen Eintrag unter ‚Nicht modelliert‘; die Bedingung
   steht nur im Zitat. `praxisErfuellt = .ja` und `verleihbar` gelten damit stillschweigend für geeignete Praxis.
5. **`ZTG/Befugnis.lean`, `fachpraxisMonate` / `fachpraxisErfuellt`.** § 6 Abs 2: ‚Von der praktischen Betätigung‘ muss ein Jahr auf die
   Fachpraxis entfallen. Das Feld ist von der Liste `praxis` unabhängig und zählt Kalendermonate; die verhältnismäßige Anrechnung,
   Zeitraum und Art (§ 6 Abs 1) sind nicht verlangt und nicht als Annahme genannt. 72 Monate zu 50 Prozent mit `fachpraxisMonate := some 12`
   (dieselbe Teilzeit, also sechs Vollzeitmonate) ergeben `.ja`.
6. **`IntG/Zielgruppen.lean`, `mitwirkungspflichtParagraph6`.** § 6 Abs 1 spricht von den ‚angebotenen und zumutbaren‘ Kursmaßnahmen
   ‚gemäß den §§ 4 und 5‘. Eingabe ist nur `zumutbar`; das Angebot fehlt ohne Annahme, und es gibt keinen Stichtag und keine
   Altersprüfung, obwohl die Kurse erst ab 15 zustehen. Ein zehnjähriges asylberechtigtes Kind mit `zumutbar = .ja` erhält `.ja`.
7. **`Fragen/Integration.lean`, `frage_zertifikat_reicht_nicht`.** Das ‚Nein‘ für ein B1-Zertifikat eines Sprachinstituts ist
   uneingeschränkt. Nach § 28 Abs 5 bleiben Nachweise nach der früheren Z 2 aus dem Zertifizierungszeitraum gültig (Eingabe
   `altNachweis`, mit `.ja` in `modul1Erfuellt`). Die Antwort braucht den Vorbehalt; der Satz prüft nur `altNachweis := false`.
8. **`HG/Erloeschen.lean`, Befund zur Fortsetzungsmeldung (`rechtzeitig_gdw_beide`).** ‚Sie ist rechtzeitig genau dann, wenn … bis zum
   31. Oktober bzw. 31. März eingelangt sind‘: Der Satz beschreibt nur `= .ja`. Bis zum nächsten Werktag ist das Ergebnis `.offen`, nicht
   ‚nicht rechtzeitig‘. Richtig: ‚steht genau dann als rechtzeitig fest‘.

## Klasse 4 (Kleinigkeiten)

9. `IntG/Zielgruppen.lean`, Befund ‚Die Mitwirkungspflicht hängt an der Zumutbarkeit, die Erklärung nicht‘: Dass die Erklärung bei
   Unzumutbarkeit bleibt, sagt keiner der beiden genannten Sätze (`mitwirkung_setzt_erklaerung_voraus` geht nur von der Mitwirkung zur
   Erklärung). Es folgt aus der Signatur von `erklaerungspflichtParagraph6`.
10. `IntG/Vereinbarung.lean`, Docstring `modul1_ohne_nachweis_nicht_erfuellt`: In der Aufzählung der Wege fehlt § 28 Abs 5.
11. `HG/Fristen.lean`, Docstring `zulassungMoeglich`: ‚Gemeint ist der Tag der Zulassung, nicht der Antragstellung‘. Die erste Stufe
    verwendet die allgemeine Zulassungsfrist, die nach § 51 Abs 1 Satz 2 die Frist für Anträge und Beiträge ist. Wer rechtzeitig
    beantragt und nach dem 5. 9. zugelassen wird, erhält `.offen`; das sollte dort stehen.
12. `HG/Zulassung.lean`, `Neuzulassung`: `dasselbeStudiumDieselbeHochschule` und `dieselbeHochschule` überschneiden sich. Die unmögliche
    Kombination `true`/`false` wird angenommen und liefert bei `.mindeststudienleistung` `gesperrtZweiStudienjahre`.
13. `HG/Anerkennung.lean`, Befund zu `ausgeschlossenNachAbs8`: ‚ohne vorherige Genehmigung‘ lässt die Bedingung weg, unter der die
    Genehmigung hilft (Nichtmöglichkeit an der eigenen Hochschule).
14. `ZTG/Befugnis.lean`, Befund ‚Unter der Hälfte nie ein Ja‘: Bewiesen ist nur ein einzelner Block (`praxis_unter_halb_nie_ja`), nicht
    mehrere Blöcke unter 50 Prozent.
15. `Fragen/FreieBerufeZugang.lean`, `frage_ohne_eintragung_nein`: Der Satz zum Ausweis (§ 9 Abs 5) ist nicht Teil des Theorems.
16. `Fragen/PaedagogischeHochschule.lean`: `frage_fortsetzung_zu_spaet` nennt den 1. und 2. November als offen, das Theorem prüft nur
    den 2.
17. `StmkFischG/Fangregeln.lean`, Docstring `verfallAuszusprechen`: ‚ob schon das Fehlen eines einzelnen genügt, entscheidet der Aufrufer
    nicht durch dieses Modell‘ ist unverständlich. Die Lesart ist: Der Parameter ist nur wahr, wenn keines der drei Papiere vorliegt.
18. `Faelle/Integrationspflicht.lean`: ‚Einen Werte- und Orientierungskurs wäre ihm‘, richtig ‚Ein … Kurs‘.

## Ohne Befund

Die dreiwertigen Fristen in HG (Erlöschen, Stichtage, Entscheidungsfrist), IntG (`abgelaufen`, Verzug) und TÄG (`bisEnde`) lassen `offen`
nur zwischen den beiden Enden. `verweigern` und `sperreZ2`, Abgaben, Gastkarte und Schonzeiten passen zu den Normtexten und ihren Sätzen.
`insolvenzAusschluss` und der Studiendeckel im ZTG passen ebenfalls. Verweise auf umbenannte oder entfernte Deklarationen wurden in
`AustrianLawLean/` und `site/` nicht gefunden.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `TAeG.ergebnis`: Erlöschen und Ruhen zuerst, dann die Dienstleistung (`nichtModelliert`), erst dann Eintragung und Ausweis; `eintragungErfordernisse` gilt laut Docstring nicht für § 7; `ohne_eintragung_nicht_befugt` setzt das voraus; Beispiel ohne Ausweis. |
| 2 | Befund in `HG/Fristen.lean` auf die Verschiebung und `offen` umgestellt. |
| 3 | ZTG Annahme (6) neu gefasst: nur Praxis vor oder während des Studiums außerhalb der Abschnitte des § 6 Abs 4; sie wird nicht eingegeben. |
| 4 | Annahme (7): In `praxis` stehen nur geeignete Zeiten. |
| 5 | Annahme (8) und Docstring: `fachpraxisMonate` sind angerechnete, zählende Monate aus `praxis`. |
| 6 | `mitwirkungspflichtParagraph6` verlangt am `stichtag` das 15. Lebensjahr; das Angebot der Kurse ist Annahme. |
| 7 | Vorbehalt § 28 Abs 5 in der Antwort und im Satz (`altNachweis := true`). |
| 8 | „steht genau dann als rechtzeitig fest“. |
| 9 | Befund nennt die Signatur als Grund. |
| 10, 11 | Docstrings ergänzt. |
| 12 | Docstring: `dieselbeHochschule` wird nur für Z 3 gelesen, die Gegenkombination ist keine mögliche Eingabe. |
| 13 | Befund nennt die Nichtmöglichkeit an der eigenen Hochschule. |
| 14 | `praxis_unter_halb_nie_ja` gilt jetzt für beliebig viele Blöcke unter 50 Prozent. |
| 15, 16 | Die Sätze prüfen auch den Ausweis bzw. den 1. November. |
| 17, 18 | Docstring und Falltext berichtigt. |
