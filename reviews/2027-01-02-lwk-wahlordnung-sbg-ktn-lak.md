# Review: Salzburger Landwirtschaftskammer-Wahlordnung 2024 und Kärntner Landarbeiterkammerwahlordnung

## Umfang

`SbgLWKWO/{Wahlrecht,Fristen}`, `KtnLAKWO/{Wahlrecht,Fristen}` und `Fragen/WahlkammernSbgKtnLak` gegen die Gesetzestexte (Fassung 2. Jänner 2027). Ohne RIS- und Judikaturabfragen; nichts gebaut. Die Zahlen, Grenztage und das „und“/„oder“ der Fristfunktionen stimmen, soweit unten nichts steht.

## Klasse 1: falsches Ergebnis für einen Menschen

1. `SbgLWKWO/Wahlrecht.lean`, `unterschriftenAusreichend`; Frage `sbg_frage_unterschriften_49`.
   § 20 Abs 2 Satz 2 fehlt: Die Unterschriften können durch die Unterschrift eines gewählten Mitglieds der Vollversammlung der Landwirtschaftskammer ersetzt werden, beim Bezirkswahlvorschlag auch eines Mitglieds der Bezirksbauernkammer.
   Gegenbeispiel: Ein Landeswahlvorschlag mit der Unterschrift eines Mitglieds und sonst keiner ist eingebracht; das Modell kann das nur verneinen (`true 0 = false`).
   Die Antwort „Nein“ bei 49 Unterschriften ist ohne diese Einschränkung falsch. Das Zitat im Kopf bricht vor Satz 2 ab, und „Was nicht modelliert ist“ nennt ihn nicht.

2. `Fragen/WahlkammernSbgKtnLak.lean`, `ktn_frage_unterstuetzung_1_und_19` (mit `KtnLAKWO/Wahlrecht.lean`, `unterstuetzungAusreichend`).
   „Ein Mitglied und 19 weitere Wahlberechtigte: Nein.“ Ist das Mitglied selbst wahlberechtigt (der Regelfall), haben 20 Wahlberechtigte unterschrieben, und § 15 Abs 1 ist erfüllt.
   Das Modell gilt nur, wenn `wahlberechtigte` alle unterzeichnenden Wahlberechtigten zählt, Mitglieder eingeschlossen. Das sagt weder der Docstring noch die Frage.

## Klasse 2: falsche Bezeichnung oder Befund

3. Modultabelle in allen vier Modulen: Die genannten Sätze (`sbg_unterschriften_grenze`, `sbg_wahlvorschlag_13_uhr`, `sbg_mandate_beispiel`, `sbg_auflage_grenze`, `sbg_ergaenzung_grenze`, `sbg_wahlvorschlag_abschluss`, `ktn_lak_*`) gibt es nicht. Die Module enthalten nur `example`.

4. Dateiköpfe „antwortet jede Funktion mit `none`“ bzw. „alle Funktionen“ / „Die Funktionen antworten erst ab …“ stimmt nicht.
   - `SbgLWKWO/Wahlrecht.lean`: `wahlberechtigtNatuerlich`, `waehlbar`, `stichtagRechtens`, `wahltagRechtens`, `unterschriftenAusreichend`, `mandateLandeskammer`, `mandateBezirk` prüfen `geltend` nicht. So liefert `waehlbar` für einen Wahltag 2019 ein `true`, während `wahlberechtigt` `none` gibt.
   - `KtnLAKWO/Wahlrecht.lean`: `unterstuetzungAusreichend`, `mandateKammer`.
   - `KtnLAKWO/Fristen.lean`: `stichtagNichtVorAusschreibung`, `berichtigungRechtzeitig`.

5. `KtnLAKWO/Fristen.lean`, Beispiel „Anker in der Frühjahrshemmung 2020“ (ebenso der Kopfsatz dazu und `rechenbar`): Das `none` kommt allein aus `fassungAb` (1. September 2025). Jeder Tag 2020 ergibt `none`, auch außerhalb der Hemmung. `rechenbar` wirkt nie.

6. `KtnLAKWO/Wahlrecht.lean`, `wahlberechtigt`: § 4 Abs 2 fehlt (bei Zweifeln an der Zugehörigkeit gilt die Wahlberechtigung als gegeben, wenn für den Monat vor der Ausschreibung die Kammerumlage entrichtet oder vorgeschrieben wurde). Er steht auch nicht unter „Was nicht modelliert ist“. Mit `kammerzugehoerig = false` kommt ein sicheres „nein“.

7. `Fragen/…`, `ktn_frage_wahlalter_16`: Die Antwort „Ja“ gilt nur, weil `landtagAusgeschlossen = false` eingegeben ist. Die Frage nennt diese Voraussetzung (§ 4 Abs 1 lit b) nicht, anders als die Salzburger Frage.

8. `SbgLWKWO/Fristen.lean`, `konstituierungRechtzeitig`: § 52 Abs 1 Satz 1 sagt „Spätestens vier Wochen nach der Wahl … wird die Vollversammlung … zur konstituierenden Sitzung einberufen“. Die Frist kann die Einberufung meinen, nicht den Sitzungstag. Das Modell misst den Sitzungstag, ohne die zweite Lesart zu nennen. Gegenbeispiel: Einberufung in Woche 3 für eine Sitzung in Woche 5 ergibt `some false`.

## Klasse 3: Stil und kleine Unschärfen

9. `KtnLAKWO/Wahlrecht.lean`, `mandateKammer`: § 28 Abs 2 verlangt drei Dezimalstellen. Die Reihung ändert sich dadurch nicht, das Teilen durch eine gerundete Wahlzahl kann es aber (200/3 → 66,667, darin ist 200 nur zweimal enthalten). „Lesart“ ist ausgewiesen, ein Beispiel zum Unterschied fehlt.

10. Docstrings ohne „spätestens“: `verlangenFruehzeitig` („erhält die Ausfertigung am ersten Tag“), `abschlussBezirkRechtzeitig` und `abschlussHauptRechtzeitig` („abgeschlossen werden … am 23./20. Tag“).
    `namhaftmachungRechtzeitig` lässt die „Verzichtserklärung“ als zweiten Anlass weg (§ 54 Abs 4).

11. `SbgLWKWO/Wahlrecht.lean`, Kopf: „§ 26 bis § 48“ gilt als nicht modelliert, § 46 ist aber gerechnet. `SbgLWKWO/Fristen.lean`: Die Bezirksvollversammlung ist „gerechnet wie die Landeskammer, aber nicht gesondert formalisiert“, also nicht gerechnet.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 (§ 20 Abs 2 Satz 2 Sbg) | `unterschriftenAusreichend` nimmt `mitgliedUnterschrieben` als Eingabe; Zitat im Kopf ergänzt; Frage und Beispiele angepasst |
| 2 (Ktn Mitglied plus 19) | Frage auf 19 Wahlberechtigte ohne Mitglied umgestellt; Lesart, ob Mitglieder in den 20 zählen, im Docstring als offen benannt |
| 3 (Modultabelle) | Beispielnamen aus den Tabellenzeilen entfernt |
| 4 (`geltend` fehlt) | `waehlbar` prüft jetzt `geltend`; Unterschriften, Mandate und Vergleiche zweier Eingaben sind ausdrücklich als datumsunabhängig beschrieben |
| 5 (Frühjahr 2020) | Kopfsatz korrigiert: ohne Wirkung, weil die Rechnung ab 1. September 2025 beginnt; Beispiel auf 2024 (`none`) gesetzt |
| 6 (§ 4 Abs 2 Ktn) | im Kopf unter „Was nicht modelliert ist“; `kammerzugehoerig` ist die Feststellung, nicht eine Zweifelslage |
| 7 (Frage Ktn Landtag) | Frage nennt den Landtagsausschluss |
| 8 (§ 52 Sbg) | Lesart „Tag der Sitzung“ im Docstring als offen benannt |
| 9 (Dezimalstellen § 28 Ktn) | unverändert; als Lesart im Dateikopf und im Docstring von `mandateKammer` genannt, kein Gegenbeispiel im Modul (offen) |
| 10 (Docstrings ohne „spätestens“) | unverändert; Fristinhalt steht in den Zitaten und im Beispiel |
| 11 (§ 26 bis § 48 Kopf) | Kopf präzisiert: von § 46 nur die Wahlzahl gerechnet |
