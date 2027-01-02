# Review der Lean-Aussagen: Kammerwahlen Salzburg und Kärnten, Aufsichtsorgane, NÖ FLG, Tiroler Jagd, Wiener Energieeffizienz

Datum: 2. Jänner 2027. Geprüft sind nur die Aussagen (Sätze, Docstrings, Dateiköpfe, Modultabellen, Befunde) gegen den Lean-Code,
nicht die Beweise und nicht das Recht. Klasse 2: Prosa und Aussage passen nicht zusammen; Klasse 3 und 4: kleinere Mängel.

Kein Satz mit unerfüllbaren Hypothesen und kein `_gdw` ohne Äquivalenz gefunden.

## Klasse 2

1. `site/beitraege/befunde/APneu.md`, Punkt Niederösterreich: Die Zeile beginnt ohne `- ` und hängt damit am vorigen Punkt. „Innerhalb
   der Grenzen zulässig, bei der 10-%-Grenze nur mit Vorteil“ stimmt nicht mit `verhaeltnisZulaessig` überein (unvermeidlich und Vorteil,
   oder Zustimmung; die übrigen Voraussetzungen des § 17 sind nicht geprüft). „Die Verschiebung ist offen“ bei Samstag, Sonntag oder
   Feiertag ist falsch: `neubewertungAntrag` verschiebt (`neubewertung_pfingstmontag_verschoben`: 18. Mai `ja`), offen bleibt nur, wo
   § 33 Abs 2 AVG und Art 5 EuFrÜb auseinandergehen. Abhilfe: Punkt neu fassen.
2. `NOeFLG/Bewertung.lean`, Kopf „Rahmen der Verschiebung“: „ob ein Fristende … rückt …, ist hier nicht festgelegt“. Die Funktion
   rechnet nur Lesarten, die verschieben. Abhilfe: so sagen, oder die Lesart ohne Verschiebung mitführen.
3. `NOeFLG/Abfindung.lean`, Docstring des Beispiels zu `verhaeltnisZulaessig`: „mit offener Zustimmung `offen`“. Im Beispiel ist der
   Vorteil offen und die Zustimmung `nein`; „ohne Vorteil“ ist dort `unvermeidlich = nein`. Abhilfe: Text anpassen oder Fälle ergänzen.
4. `NOeFLG/Abfindung.lean`, `## Befunde`: „gilt für die Grenzen der Abs 5, 6 Satz 4 und 7“, danach „Abs 1 und 6 sind nicht modelliert“
   und „nur Abs 5 und 7“. Abhilfe: „Abs 1 und Abs 6 Satz 1 bis 3 und 5“; `toleranzstatus` und `verhaeltnisZulaessig` trennen.
5. `StmkFischKursV/Kurs.lean`, `wiederholungOhneKurs`: „gilt nur für Tests ab dem 1. Juni 2025“, die Funktion prüft das nicht und
   antwortet auch davor `ja` oder `nein`. Abhilfe: `Option Wertung` mit `none` davor.
6. `StmkFischKursV/Kurs.lean` und `StmkJagdKursV/Kurs.lean`, Kopf „Vor dem … gibt das Modell kein Ergebnis (`none`)“: `dauerZulaessig`,
   `teilnahmeZulaessig`, `rueckerstattungCent`, `zahlungRechtzeitig` prüfen kein Datum. Abhilfe: Satz auf die Funktionen mit Datum
   einschränken.
7. `StmkFischKursV/Kurs.lean`, Befund „um 20 Euro (Aufseherkurs) bzw. 20 Euro (Fortbildungskurs) (`stmkfischkursv_kostenbeitrag_stichtag`)“ und
   APneu („140 und 80 Euro“): Die Beträge des Fortbildungskurses beweist kein Satz. Abhilfe: 8000 und 10000 in den Satz aufnehmen.
8. `StmkJagdKursV/Kurs.lean`, Befund „nur dann …“ und „für bestellte Organe offen“ (`stmkjagdkursv_geltungsbereich_grenze`): nur Beispiele mit einem
   Prüfungstag. Abhilfe: allgemeiner Satz über `imSinneDerVerordnung`.
9. `OoNaturwacheV/Eignung.lean`, Befund „oder 21 noch nicht vollendet hat, … auch wenn Eignung und Prüfung noch offen sind“: Für das
   Alter gibt es weder einen allgemeinen Satz noch ein Beispiel mit offenen Wertungen. Abhilfe: Satz
   `oonaturwachev_unter_21_nein`. `fakt_schlaegt_offen` („jedes Urteil“) sind zwei Beispiele.
10. `SbgLWKWO/Wahlrecht.lean` (`## Geltungsbeginn`, Docstring `geltend`: „alle Funktionen“) und `KtnLAKWO/Fristen.lean`
    (`## Geltungsbeginn`: „jede Funktion mit `none`“): `stichtagRechtens`, `wahltagRechtens`, `unterschriftenAusreichend`,
    `mandate…` bzw. `stichtagNichtVorAusschreibung`, `berichtigungRechtzeitig` geben `Bool` oder Mandate ohne Datumsprüfung. Abhilfe:
    Sätze einschränken.
11. `Fragen/WahlkammernSbgKtnLak.lean`, `sbg_frage_unterschriften_49`: „Nein“ gilt nur ohne Unterschrift eines Mitglieds der
    Vollversammlung (§ 20 Abs 2 Satz 2, im Satz `false`). Abhilfe: in Frage oder Antwort nennen.
12. APneu, Kammerwahlen: „Kärnten: Wahlvorschlag 38 Tage …“ meint die Landarbeiterkammer; ein anderer Punkt nennt für die Kärntner
    Landwirtschaftskammer 37 Tage. Abhilfe: „Kärntner Landarbeiterkammer“, Nicht-Verschieben dort als Lesart kennzeichnen.
13. `KtnLAKWO/Wahlrecht.lean`, `unterstuetzungAusreichend`: Der Docstring nennt die Zählung der Mitglieder „offen (Dateikopf)“, der
    Dateikopf sagt dazu nichts, und der `Bool` entscheidet sie (ein Mitglied und 20 Wahlberechtigte, es selbst mitgezählt: `true`).
    Abhilfe: Lesart in den Kopf; `Wertung` oder eigene Eingabe für die Mitglieder unter den Wahlberechtigten.
14. `TirJagdG/Fuetterung.lean`, Kopf „Die Funktionen geben `none` vor …“: `vorschreibungPflicht`, `nachfristZulaessig`,
    `fristZulaessig`, `untersagungZwingend`, `zaehlung`, `einzaeunungPflicht`, `auflagenNachtraeglich`, `auftrag` haben kein Datum.
15. `TirJagdG/Leitung.lean`, `alsBestaetigt`: „Sind die Unterlagen nicht feststehend vollständig, bleibt es `offen`“. Bei `.nein`
    kommt `nein`, bei `.offen` vor Fristablauf ebenfalls `nein` (so auch im Befund). Abhilfe: „bei `offen` nach Fristablauf `offen`“.
16. `TirJagdG/Leitung.lean`, Befund zu `bestraft_im_fenster_nein`: nennt auch die Auflösung des Pachtvertrags; allgemein bewiesen ist
    nur die Bestrafung. Abhilfe: Gegenstück für `aufgeloest`.
17. `WrEEffG/Oeffentliche.lean`, Modultabelle: In der Spalte „Beispiele für Sätze“ stehen Definitionen (`einsparzielErreicht`,
    `renovierungsquoteErfuellt`, `uebertragGilt`, `strafe`, `pruefpflichtNach10`). Abhilfe: Sätze nennen
    (`wien_kumulativ_impliziert_je_jahr`, `wien_quote_monoton`).

## Klasse 3

18. Reine Entfaltungen, als Befund verkauft und nicht „ausgewiesen“: `wien_renovierung_einsparung_ohne_strafe`,
    `neubewertung_ohne_ereignis_nein`, `zweite_wiederholung_nein`, `stmkfischkursv_dauer_grenze`, `stmkjagdkursv_dauer_grenze`,
    `schneefall_im_winter_gewoehnlich` (als Rechtsprechungssatz geführt; das Modell dehnt „ab Mitte November“ bis 15. Mai aus).
    Ebenso allgemein, aber unmarkiert: `wien_uebertrag_ab_2027`, `ohne_regelfall`. Abhilfe: Docstring „(ausgewiesen)“.
19. Fehlende Beispiele: `toleranzstatusAm`, `istWirtschaftswald`, `toleranzstatus` mit offener Zustimmung innerhalb der Grenze (Befund
    „auch wenn offen“); `rueckerstattungCent` (`rueckerstattung_haelfte` ohne Zeugen, „16 000 / 16 001“ unbelegt);
    `stichtagNichtVorAusschreibung`, `berichtigungRechtzeitig` (Kärnten); `mandateBezirk` mit gültigem Bezirk.
20. `SbgLWKWO/Fristen.lean`, Kopf: nennt `vorWahltag`, die Deklaration gibt es nicht.
21. `tirjagdg_voraussetzungen_beispiele`: „jeder Mangel allein genügt“, aber `nahe = .nein` fehlt und `verlaesslich = .nein` steht nur
    zusammen mit offener Nähe.
22. `gast_braucht_pirschfuehrer`: „immer“, bewiesen für einen Tag. Abhilfe: über den Tag ab 31. März 2017 quantifizieren.
23. `TirJagdG/Leitung.lean`, Geltungsbeginn: `versagungZulaessig`, `widerrufPflicht`, `pirschfuehrerZulaessig` betreffen eine Person
    und haben kein `none`.
24. `WrEEffG`: `gilt` wird von keiner Funktion benutzt; alle antworten auch vor dem 17. Juli 2026. Abhilfe: im Kopf sagen.
25. `SbgLWKWO/Wahlrecht.lean`, `wahlberechtigt`: Die Kammerzugehörigkeit ist weder Eingabe noch im Modulkopf als Annahme genannt
    (nur in den Fragen).

## Klasse 4

26. `auflageRechtzeitig` (Tirol): Docstring „`none` vor dem 1. April 2022“, der Code gibt für das ganze Jahr 2022 `none`.
27. `TirJagdG/Versteigerung.lean`, Befund: „Die zwei Dritteln“.
28. `NOeFLG/Abfindung.lean` und `Bewertung.lean` haben keine Zeile `-- Modultabelle:`; die benannten Beispielsätze der Kammerwahlmodule
    haben keinen Docstring.
29. `hoechstdauerEingehalten`: Ein Ende vor dem Beginn gilt als eingehalten (unmögliche Eingabe nicht abgefangen).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 bis 4, NÖ | Befund, Fristrahmen, Beispiele und Kopf berichtigt. |
| 5 bis 9 | `wiederholungOhneKurs` mit `none`, Köpfe berichtigt, Beträge im Satz, allgemeine Sätze `stmkjagd_zu_bestellen_gdw` und `oonaturwachev_unter_21_nein`. |
| 10 bis 14 | Köpfe, Frage, Befund und Docstrings berichtigt. |
| 15 und 16 | Docstring berichtigt, Satz `aufloesung_im_fenster_nein` ergänzt. |
| 17, 18, 20 bis 24 | Modultabelle, Kennzeichnung „ausgewiesen“, Beispiele und Texte nachgezogen; nicht jede Entfaltung ist einzeln gekennzeichnet. |
| 19, 25 bis 29 | Teilweise: Beispiele zu `rueckerstattungCent`, Kammerzugehörigkeit als Eingabe, Ende vor Beginn `offen`; die übrigen fehlenden Beispiele und Docstrings bleiben. |
