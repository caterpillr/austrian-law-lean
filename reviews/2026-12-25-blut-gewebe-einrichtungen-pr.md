Methode: Schritt 1 eingeschränkt blind, Schritt 2 Vergleich

# Zweite Prüfung: Blutspendeeinrichtungen und Gewebebanken (BSG, GSG), 25. 12. 2026

Keine Rechtsauskunft.

Schritt 1: Gesetzestexte, Fragen und Signaturen, eigene Antworten und Grenztage. Nicht ganz blind: Die Liste der Fragen zeigte auch die
Antworten und Sätze, und das Prüfblatt mit seinen Grenztagen war vorher gelesen. Schritt 2: Vergleich mit den Modulen
`BSG/Einrichtung.lean`, `BSG/Spender.lean`, `BSG/Dokumentation.lean`, `GSG/Einrichtung.lean`, `GSG/Dokumentation.lean` und
`Fragen/BlutEinrichtungen.lean`. Die frühere Prüfung wurde erst danach gelesen.

Nachgelesen: GSG §§ 4, 11, 37, 38 und BSG § 17 (nichts Neues außer Fund 2; dass § 11 GSG für Gewebebanken keine Aufbewahrungsfrist der
Vereinbarungen nennt, trifft zu). Wiederholte Abfrage Suchwort ‚Gewebebank‘ (`Vwgh`): Ro 2016/11/0002 J02 und J03 wie angegeben. Norm
‚GSG §22‘ (`Vwgh`): 0 Rechtssätze. Die Ergebnisse zu den Funden 1 und 2 wurden mit einer kleinen Testdatei ausgewertet. Das ganze Projekt
wurde nicht gebaut.

## Klasse 1: falsches Ergebnis

1. `GSG/Einrichtung.lean` `meldungGedeckt`: Die Ausnahme des § 3 Abs 1a gilt nur für die Notwendigkeit „zur späteren autologen
   Verwendung“. Die Funktion prüft `verwendung` dafür nicht: `meldungGedeckt ⟨2026,12,25⟩ .allogen false false false .ja` ergibt
   `some .ja`, eine nicht gemeldete Einrichtung dürfte also für Dritte gewinnen. Vorschlag: `ausnahme` ist `.nein`, wenn
   `verwendung != .autologAusserhalb`; in `ausnahme_grenze` den Fall `.allogen`, ungemeldet, `.ja` mit `some .nein` aufnehmen.

## Klasse 2: Lesart zu fest

2. `GSG/Einrichtung.lean` `altbetriebFristEnde`: Die sechs Monate des § 37 Abs 1 enden rechnerisch am 20. September 2008, einem Samstag.
   Ob § 33 Abs 2 AVG die Meldefrist auf Montag, den 22. September, verschiebt, entscheidet das Modell still mit „nein“: am 21. und
   22. September ergibt ein Altbetrieb ohne Meldung `some .nein`. Vorschlag: `offen` bis zum 22. September 2008, `nein` ab dem 23.;
   Grenztage in `ausnahme_grenze` und Docstring nachziehen.

## Klasse 3: überzogen oder nicht mitbewiesen

3. `Fragen/BlutEinrichtungen.lean` `frage_entbunden`: „Darf eine Mitarbeiterin … über mich reden … Ja.“ Geprüft ist nur die Pflicht nach
   § 13 BSG; andere Verschwiegenheitspflichten und Datenschutz sind nicht geprüft. Vorschlag: Frage „Bindet die Verschwiegenheitspflicht
   des Blutsicherheitsgesetzes eine Mitarbeiterin noch, wenn ich sie davon entbunden habe?“, Antwort „Nein. … Andere Pflichten können
   weiter gelten.“
4. `BSG/Dokumentation.lean` `verschwiegen` und `GSG/Dokumentation.lean` `verschwiegen`: § 13 Abs 1 BSG und § 18 Abs 1 GSG begründen die
   Pflicht nur, „sofern ihr nicht schon nach anderen gesetzlichen oder dienstrechtlichen Vorschriften eine solche … auferlegt ist“. Ohne
   diese Eingabe heißt `some .ja` mehr, als geprüft ist. Vorschlag: im Docstring sagen, dass `ja` voraussetzt, dass keine andere
   Verschwiegenheitspflicht besteht (oder Eingabe ergänzen).
5. `BSG/Einrichtung.lean` `festgestellteVertragsmaengel`: § 11a Abs 5 verlangt die Bewilligung „und“ dass der Auftragnehmer einer
   Inspektion unterliegt. Die zweite Hälfte fehlt, und `musterVertrag` gilt ohne sie als mangelfrei. Vorschlag: Feld
   `auftragnehmerInspiziert` mit eigenem Mangel. Außerdem Abs 1 Satz 2, Abs 2 Satz 2 und 3 und Abs 4 unter „Nicht modelliert“ nennen.
6. `BSG/Spender.lean` `entnahmeZulaessig`: geprüft ist nur die Zustimmung (§ 8 Abs 1), nicht Eignung, Aufklärung oder Bewilligung.
   Vorschlag: `zustimmungGedeckt`, wie bei den anderen umbenannten Funktionen.

## Klasse 4: Prosa

7. `BSG/Spender.lean` Befund „nicht über andere Spenden (`eignung_durch_pflege_gdw`)“: Der Satz sagt nur, dass ohne Arzt `pflegeDarf`
   entscheidet. Den Ausschluss anderer Spenden zeigt `eignung_grenze`. Vorschlag: diesen Satz nennen und `eignung_durch_pflege_gdw` ohne
   `_gdw` benennen.
8. `Fragen/BlutEinrichtungen.lean` `frage_aufklaerung_13_monate`: Die Frage beginnt mit „Muss ich … jedes Jahr neu aufgeklärt werden“
   (das ist nach § 8 Abs 2 ein Ja), die Antwort „Offen“ betrifft nur den Zeitpunkt. Vorschlag: „Muss die Aufklärung schon vor dieser
   Spende wiederholt werden, wenn die letzte 13 Monate zurückliegt?“
9. `frage_blut_unterlagen`: Das feste „Nein“ gilt für Dokumentationen ab dem 31. Dezember 2004; für ältere ist es nach zwölf Jahren
   `offen` (`alt_offen`). Vorschlag: „Unterlagen von heute“ fragen oder die Grenze nennen.
10. `frage_knochen_unerwartet`: Belegt ist nur, dass es an der fehlenden Meldung nicht scheitert; die Einwilligung (§ 4 GSG) ist nicht
    geprüft. Vorschlag: „Ja, an der fehlenden Meldung scheitert es nicht …“.
11. `frage_bus_ohne_arzt`: Die Frage nennt eine „diplomierte“ Pflegeperson, das Gesetz verlangt eine „hiefür qualifizierte“. Vorschlag:
    „dafür qualifizierte diplomierte Pflegeperson“.
12. `GSG/Einrichtung.lean` „Nicht modelliert“: § 19 Abs 2 (Änderungsmeldung) und Abs 5 (Zertifikat binnen sechs Monaten) fehlen.
    `BSG/Spender.lean`: § 12 Abs 3 Satz 1 (nur ein Ausweis) ist zitiert, aber weder modelliert noch als nicht modelliert genannt.
13. `GSG/Einrichtung.lean` Befund zum zweiten Standort nennt den als ausgewiesen gekennzeichneten Satz `zweiter_standort`, ohne das zu
    sagen. Vorschlag: „(ausgewiesen, `zweiter_standort`)“.

## Fixes der ersten Prüfung

Die zwölf Erledigungen sind im Code vorhanden. Bei den Funden 1 und 3 bleiben die Funde 2 und 1 dieses Berichts offen. Grenztage sonst
nachgerechnet und übereinstimmend: § 7 Abs 6 BSG (31. Juli und 1. August 2019), § 8 Abs 2 (5. und 6. Juli 2005), § 11 Abs 5 (Jahrestage,
29. Februar), § 14 Abs 6 (Feiertage 2026), § 11a (21. und 22. Jänner 2010), § 22 Abs 3 und 4 (28. und 29. April 2017), § 16 Abs 6
(Berichte 2016 und 2021). Die site-Zeile zur Blutspende im Bus reicht nicht weiter als der Satz. Sie gilt wie das Modul nur für die
Ausnahme vom Arzterfordernis.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `meldungGedeckt`: Ausnahme nur bei `.autologAusserhalb`; Fall in `ausnahme_grenze`. |
| 2 | `altbetriebFristEnde` = 22. September 2008 (§ 33 Abs 2 AVG); Beispiele 22. (offen) und 23. (nein). |
| 3 | `frage_entbunden` fragt nur noch nach der Pflicht aus dem BSG. |
| 4 | Annahme (keine andere Verschwiegenheitsvorschrift) im Docstring beider `verschwiegen`. |
| 5 | Kein Feld: Dass der Auftragnehmer einer Inspektion unterliegt, ist eine gesetzliche Folge und kein möglicher Vertragsmangel; unter „Nicht modelliert“ mit den übrigen Sätzen des § 11a. |
| 6 | Umbenannt in `zustimmungGedeckt`, Umfang im Docstring. |
| 7 | Umbenannt in `eignung_durch_pflege`; Befund und Modultabelle nennen `eignung_grenze`. |
| 8 bis 11 | Fragen und Antworten wie vorgeschlagen geschärft. |
| 12 | „Nicht modelliert“ ergänzt. |
| 13 | `zweiter_standort` im Befund als ausgewiesen bezeichnet. |

Nachtrag vor dem PR: `bescheidRechtzeitig` beachtete die Verlängerung der Entscheidungsfristen im Frühjahr 2020 nicht (§ 2 Abs 1 Z 2
COVID-19-VwBG); ein sonst verspäteter Bescheid ist dort jetzt `offen` (`bescheid_2020`). Diese Änderung hat kein weiterer Agent geprüft.
