# Review: Patientenschutz und Pflegeanwaltschaften in Kärnten, der Steiermark und Wien, 1. 1. 2027

Geprüft: Diff (`AustrianLawLean/KrntPPAG/Anwaltschaft.lean`, `StmkPPOG/Vertretung.lean`, `WrPPAG/Anwaltschaft.lean`,
`Fragen/PatientenPflegeLaender.lean`, `site/beitraege/befunde/APneu.md`) gegen den Gesamttext der Gesetze 10000127 (Kärnten),
20000303 (Steiermark) und 20000307 (Wien) in der Fassung am 1. 1. 2027. Nur gelesen; kein `lake`, keine RIS-Abfrage. Die
Rechtsprechungssuche wurde nicht wiederholt. Keine Rechtsauskunft.

## Antworten vor dem Lesen des Modells

Aus dem Gesetzestext und den Fragen gebildet. Einschränkung: Beim Ausgeben der Fragen standen die Antworttexte der Datei mit
auf dem Bildschirm; die Probe ist daher nur gegenüber den Modulen ganz blind.

| Frage | Eigene Antwort | Grenztage, Gegenfälle | Vergleich mit dem Modell |
|---|---|---|---|
| Kärnten, Beschwerde Krankenhaus | Ja (§ 1 Abs 1, § 2b Abs 1 Z 1) | Maßgeblich ist das Recht beim Vorbringen, nicht der Tag der Behandlung | Ja; Abweichung beim Zeitsatz (3.1) |
| Kärnten, Pflege im Krankenhaus | Nein (§ 4 Abs 2) | Beschwerde über Behandlung: Patientenanwaltschaft | gleich |
| Kärnten, 65 im Jahr 2027 | Nicht am Geburtstag; Ende mit 31. 12. 2027 | früher durch Zeitablauf, Abberufung, Verzicht, Tod (§ 5 Abs 4 lit a, b, d); Geburt am 1. 1. je nach Lesart | Abweichungen (3.2, 3.3) |
| Stmk, Sprechstunde 1. 3. für 15. 3. | rechtzeitig | 14. 3. zu spät; fällt der Vortagestermin auf ein Wochenende, ist die Verschiebung offen | Abweichung nur beim Wochenende (4.1) |
| Stmk, keine Auskunft | strafbar bis 5 000 Euro, Pflicht bleibt | mobile Dienste: § 2 Abs 4 nennt sie nicht | Abweichung (3.5) |
| Stmk, Abberufung Gesundheit | zulässig (§ 3 Abs 7 Z 3) | Befugnis, keine Pflicht | gleich |
| Wien, Verzicht am 10. 5. | ab 11. 5., wenn schriftlich und nicht schon früher erloschen | 10. 5. noch im Amt | gleich; Schriftform nur unklar ausgewiesen (4.2) |
| Wien, Bericht 30. 9. | ja | 30. 9. am Wochenende: Montag offen | gleich |

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine. 14 Tage, Jahresende mit 65, Ende des Tages des Einlangens, 30. September, 5 000 Euro und die und/oder-Struktur der
Ausnahmen in § 4 Abs 2 stimmen.

## Klasse 2 (Widerspruch zu Text oder Theorem)

1. `site/beitraege/befunde/APneu.md`, Zeile ‚Kärnten: Die Pflegeanwaltschaft …‘: „Die Pflegeanwaltschaft endet mit dem Jahr
   des 65. Geburtstags“. Nach § 5 Abs 4 lit c endet die **Bestellung** der Person; die Pflegeanwaltschaft (§ 4 Abs 1) besteht
   weiter. Behebung: ‚Kärnten: Das Amt als Pflegeanwalt endet durch das Alter erst mit Ablauf des Jahres, nicht am 65.
   Geburtstag‘; dazu ‚sofern es nicht früher endet‘; die Beschwerden mit § 2b Abs 1 Z 1 belegen.

## Klasse 3 (überzogen, nicht mitbewiesen, fehlende Teile)

1. `Fragen`, `frage_ktn_krankenhaus_beschwerde`: „Für Behandlungen vor dem 1. September 2025 ist die Antwort offen.“ Der
   Parameter `d` von `patientenZustaendig` ist der Tag des Vorgangs (Beschwerde), nicht der Behandlung. Wer sich heute über
   eine Behandlung von 2024 beschwert, fällt unter den geltenden § 1. Behebung: ‚Für Beschwerden, die vor dem 1. September
   2025 vorgebracht wurden, …‘.
2. `KrntPPAG`, `pflegeanwaltAltersEnde`: Bei Geburt am 1. Jänner ist jeder Tag `offen`, auch 2020 oder 2040. Offen ist nur
   das Jahr `geburt.jahr + 65`; bis `geburt.jahr + 64` sagen beide Lesarten `nein`, ab `geburt.jahr + 66` beide `ja`
   (feststehend schlägt offen). Behebung: `offen` nur für `d.jahr = geburt.jahr + 65`, Docstring, Kopf und
   `beispiel_altersende_erster_januar` mit Fällen davor und danach.
3. `Fragen`, `frage_ktn_pflegeanwalt_alter`: „Am 31. Dezember 2027 ist er noch im Amt“ gilt nur, wenn die Bestellung nicht
   durch Ablauf der fünf Jahre, Abberufung oder Verzicht früher endet (§ 5 Abs 4 lit a, b, d). Die Funktion prüft nur das
   Alter. Behebung: in der Antwort ‚durch das Alter nicht beendet‘.
4. `KrntPPAG`, `pflegeBeschwerdeZustaendig`: Der Parameter `s : Pflegestelle` ändert nichts (vier gleiche Zweige, Scheinparameter).
   Zugleich fehlt die Voraussetzung des § 6 Abs 1 Z 2 „in Angelegenheiten der Pflege“: Eine Beschwerde über eine andere
   Sache gibt `ja`. Behebung: `Pflegestelle` streichen, Eingabe `pflegeangelegenheit : Wertung` mit `Wertung.und`, Beispiele anpassen.
5. `StmkPPOG`, `strafbarkeit` und `## Befunde`: Der Befund sagt, es sei offen, ob Träger mobiler Dienste die Pflicht nach § 2
   Abs 4 trifft; die Funktion gibt für sie mit drei `ja` dennoch `ja` (die offene Lesart wird dem Aufrufer als Tatsache
   überlassen). Behebung: Art des Trägers als Eingabe, für mobile Dienste höchstens `offen` (die übrigen Verneinungen bleiben
   `nein`), oder eine `Wertung` ‚Pflicht trifft den Träger‘ mit Beispiel.
6. `KrntPPAG`, `## Nicht modelliert`: Es fehlen § 1 Abs 2 (Liste beginnt bei Abs 3), § 2b Abs 1 Z 2 und Z 4 bis 7, § 5 Abs 4
   lit a, b und d, § 6 Abs 2 bis 7 (Auskunftspflicht, Akteneinsicht, Stellungnahme, Betreten und Einsicht mit Zustimmung,
   Sprechstunden, anonym). Behebung: nachtragen.

## Klasse 4 (Unschärfen)

1. `StmkPPOG`, `sprechstundeRechtzeitig`: Der Befund nennt die Verschiebung am Wochenende ‚offen‘, die Funktion gibt aber
   `nein` (Termin So 14. 3. 2027, Ankündigung Mo 1. 3.). Entweder dort `offen` (AGENTS.md, Rückwärtsfristen; so verfährt auch
   das Wien-Modul) oder im Befund ‚Lesart: keine Verschiebung‘ ohne das Wort offen, mit Beispiel.
2. `WrPPAG`, `## Befunde`, erster Punkt: verstümmelter Satz („… nicht als Bedingung gerechnet ohne genannte Rechtsfolge und hier
   nicht als Bedingung gerechnet.“). Die Schriftform (§ 4 Abs 2 Satz 2) als Annahme nennen (‚die Erklärung ist schriftlich‘),
   auch im Docstring von `verzichtImAmt` und in `frage_wr_verzicht`. `verzichtImAmt` prüft zudem Zeitablauf und Tod nicht; `ja`
   heißt nur ‚durch den Verzicht noch nicht erloschen‘.
3. `WrPPAG`, Kopf: Titel nennt „§ 2 Abs 1“, § 2 hat keine Absätze (ebenso im Prüfblatt). `## Nicht modelliert`
   führt „§ 1“ an, obwohl `zustaendig` § 1 umsetzt, und nennt § 3 Abs 2 nicht ausdrücklich; bei § 3 Abs 1 fehlt der gewichtige
   Satz 3 (Verschwiegenheitspflichten gegenüber der Anwaltschaft nicht wirksam).
4. `stand/Wr-PPAG-20000307.json`: kein Eintrag für Art. 1 § 1, obwohl `zustaendig` ihn umsetzt und der Kopf für die
   Dokumentnummern auf `stand/` verweist. Die Fassung „19. August 2011“ von § 1 bei der Nachführung bestätigen.
5. `StmkPPOG`, `## Geltungsbeginn`: „Jede Funktion mit Tag gibt `offen`“ stimmt für `aufgabeZustaendig` nicht: mit `mutwillig = .ja`
   ergibt sich auch vor dem Stichtag `nein`. `aufgabeZustaendig` hat außerdem kein einziges Beispiel (Ausnahme der mutwilligen
   Anbringen ungeprüft). Beispiele ergänzen, Stichtag vorziehen.
6. `WrPPAG`, `berichtRechtzeitig`: Der Sonntagszweig (30. 9. 2029) hat kein Beispiel.
7. `altePatientenanwaltschaftGiltNoch` ist nur `Wertung.nicht`; `uebergang_endet_mit_bestellung` entfaltet bloß die Definition.
   Im Docstring als ausgewiesen kennzeichnen.
8. `KrntPPAG`, Befund ‚Das Alter wirkt am Jahresende‘: Die Ausnahme Geburt am 1. Jänner (Hypothese `hgeb` des Satzes) fehlt.
   Docstring von `beispiel_pflege_beschwerde`: „eine eine andere“.
9. `Fragen`, `frage_wr_bericht`: „Wiener Patientenanwaltschaft“ ist der Name der früheren Einrichtung (§ 9 Abs 3 und 4);
   richtig ‚Wiener Pflege-, Patientinnen- und Patientenanwaltschaft‘.

## Stichprobe Prüfblatt (‚ohne Wirkung‘)

* Kärnten § 2b Abs 2 bis 8: Unterstützung, Einladung, Betreten, anonyme Inanspruchnahme ändern die Zuständigkeit nicht. Bestätigt.
* Steiermark §§ 4b bis 6: nur Bezeichnungen und Inkrafttreten; die Stichtage 7. 2. 2009, 1. 1. 2014 und 21. 3. 2019 stimmen mit
  § 6 Abs 1, 5 und 8. Bestätigt. § 2 Abs 4 wurde nach § 6 Abs 8 und 9 zweimal geändert; `strafbarkeit` nimmt die Verletzung der
  jeweiligen Pflicht als Eingabe.
* Wien § 3: Abs 1 und 2 teilen nur die Befugnisse nach Landes- und Bundesverwaltung; die Zuständigkeit nach § 1 bleibt. Bestätigt
  (zur Aufzählung siehe 4.3).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | Befundzeile neu gefasst: Das Alter beendet die Bestellung erst mit Jahresablauf; § 2b Abs 1 Z 1 genannt. |
| 3.1 | Frage spricht von Beschwerden, die vor dem 1. September 2025 vorgebracht wurden. |
| 3.2 | `offen` bei Geburt am 1. Jänner nur im Jahr `geburt.jahr + 65`; Beispiel ergänzt. |
| 3.3 | Antwort sagt nur, was das Alter bewirkt. |
| 3.4 | `Pflegestelle` gestrichen, neue Eingabe `pflegeangelegenheit`. |
| 3.5 | Neue Eingabe `mobil`: für Träger mobiler Dienste höchstens `offen`; Beispiel ergänzt. |
| 3.6 | Unter „Nicht modelliert“ nachgetragen. |
| 4.1 | Befund nennt keine Verschiebung als Lesart, ohne „offen“. |
| 4.2 | Befund neu geschrieben, Schriftform als Annahme im Befund, Docstring und in der Frage. |
| 4.3 | Kopf und „Nicht modelliert“ berichtigt. |
| 4.4 | Eintrag für Art. 1 § 1 in `stand/` ergänzt, mit Hash. |
| 4.5 | Stichtag vor die Mutwilligkeit gezogen, Beispiele ergänzt. |
| 4.6 | Beispiel für den Sonntag ergänzt. |
| 4.7 | Als ausgewiesen gekennzeichnet. |
| 4.8 | Befund nennt den 1. Jänner; Tippfehler entfällt. |
| 4.9 | Heutiger Name der Anwaltschaft. |
