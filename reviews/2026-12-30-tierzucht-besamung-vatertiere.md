# Review: Tierzuchtgesetze NÖ, Kärnten, Vorarlberg, OÖ (Besamung, Zucht, Gemeinden)

Unabhängige Gegenprüfung: Fragen zuerst nur aus den Gesetzestexten beantwortet, dann das Modell verglichen.
Klassen: 1 falsches Ergebnis, 2 irreführend/fehlende Bedingung, 3 Lesart/Prosa, 4 Kleinigkeit.

## Befunde

1. **Klasse 1**, `Fragen.TierzuchtHaltung.frage_kaernten_ueberpruefung`: „Nein“ für „51 Tage nach Erhalt“ gilt nicht allgemein. Fällt der 50. Tag auf
   einen Sonntag (Erhalt 7. 3. 2026, 50. Tag 26. 4.), ist der 27. 4. rechtzeitig; `verweigerungsUeberpruefungRechtzeitig` gibt selbst `.ja`.
   Die Antwort braucht die Daten oder den Vorbehalt zum freien Tag.
2. **Klasse 1**, `ueberpruefungRechtzeitig` (alle vier `Zucht`), `entscheidungsfristLaeuft` (NÖ, K, OÖ), `OoeTZG.Zucht.mitteilungsfristLaeuft`,
   `KTZG.Zucht.verweigerungsUeberpruefungRechtzeitig`: keine Prüfung des Inkrafttretens. Für 2018 kommt `.nein` bzw. `.ja` nach einem Gesetz, das noch nicht galt;
   der Kopf von `Tierzucht.Halter` verspricht dafür `offen`. Der COVID-Zweig in K (19. 6. 2020) ist dadurch nur vor dem Inkrafttreten erreichbar
   und weicht um einen Tag vom Muster in `Halter` ab (1. 5. + 50 Tage = 20. 6.).
3. **Klasse 1**, `NOeTZG/VlbgTZG.Besamung.voruebergehend` und `Halter.voruebergehend`: weder fachliche Eignung noch Verlässlichkeit. Eine verurteilte oder
   unausgebildete Person erhält `.keinHindernis`, obwohl § 12 Abs 1 NÖ bzw. § 13 Abs 1 Vlbg für alle Besamungstechniker gilt (NÖ Abs 10 Z 2 verlangt den Eignungsnachweis).
4. **Klasse 1**, `frage_kaernten_samen` / `KTZG.Gemeinden.samenBeitrag`: „Ja“ auf „Muss Ihnen die Gemeinde 5 Euro zahlen?“ ist zu weit. § 14 Abs 2 nennt nur
   „landwirtschaftliche Betriebe“, und die Gemeinde kann stattdessen den Jahresbeitrag wählen. Die Betriebseigenschaft fehlt als Bedingung, auch in der Antwort.
5. **Klasse 2**, `frage_kaernten_tierzuchtrecht` und `frage_noe_tierquaelerei`: Die Frage sagt „von einem Gericht“, beide Gesetze verlangen ein **ordentliches** Gericht.
   Bei einem Verwaltungsgericht (bei Tierzuchtverstößen naheliegend) gibt das Modell `.keinHindernis`. Frage und Antwort ergänzen.
6. **Klasse 2**, `frage_noe_ohne_anzeige`, `frage_noe_tierquaelerei`, `frage_kaernten_tierzuchtrecht`: Das „Nein“ verschweigt das Übergangsrecht (§ 23 Abs 3 NÖ, § 21 Abs 7 K).
   Wer beim Inkrafttreten rechtmäßig tätig war, erhält im Modell ohne Anzeige `.keinHindernis` (bei Verurteilung `.offen`).
7. **Klasse 2**, `VlbgTZG.Besamung.samenVerwendbar`: § 15 Abs 5 und 6 Vlbg erlauben ein Verbot der „Abgabe und Verwendung“ des Samens eines Spendertiers (Erbfehler).
   Das Modell gibt für den eigenen Betrieb trotzdem `.ja`; weder Eingabe noch „Nicht modelliert“ nennen es.
8. **Klasse 2**, `KTZG.Gemeinden.Tier.andere` (und `besamen` in allen Ländern): Der Geltungsbereich fehlt (§ 1 Abs 2 K, § 1 Abs 1 NÖ, OÖ und Vlbg: Rinder, Schweine,
   Schafe, Ziegen, Equiden). `.andere` gibt 4,50 Euro für jedes beliebige Tier.
9. **Klasse 2**, `NOeTZG.Gemeinden.anschaffungsAnteil_viertel`: Der Docstring sagt „ein Viertel bzw. ein Achtel“, bewiesen ist nur das Viertel (`100 ≤ b`).
10. **Klasse 3**, `Halter.durchSchweigen`, `frage_vorarlberg_schweigen`, `frage_ooe_schweigen`: „Unterlagen vollständig“ steht so in keinem Text (§ 7 Vlbg verlangt
    gar keine Unterlagen) und ist nicht als Lesart gekennzeichnet. Zudem hindern nach NÖ, K und OÖ nur **begründete** Einwände; das sagt der Docstring von `einwand` nicht.
11. **Klasse 3**, `site/beitraege/befunde/APneu.md` („Tierzucht in vier Ländern“): „schließt jedenfalls aus“ ohne Fünfjahresfrist, ohne ordentliches Gericht (K)
    und ohne Übergangsrecht; Genehmigung ohne „wenn keine begründeten Einwände kommen“ sollte geprüft bzw. so gesagt werden.
12. **Klasse 3**, `Besamung`-Module: Das Tilgungsgesetz (getilgte Verurteilung innerhalb der fünf Jahre) ist offen, steht aber nicht unter „Nicht modelliert“.
13. **Klasse 4**: `anschaffungsAnteil`/`anschaffungMindestbeitrag`: Der Parameter `gemeinschaftlich` meint auch die öffentliche Zuchtverwendung; der Name verleitet zu `false`.
14. **Klasse 4**: Docstring `Halter.besamen` nennt Eigentümer; § 12 Abs 2 lit c Vlbg nennt nur Tierhalter und Betriebsangehörige.

## Übereinstimmung

Fragen 3, 4 (mit Deckel), 6, 9, 10, 11, 12: gleiches Ergebnis wie aus dem Text (bei 10/11 siehe Befund 10). Wörtliche Zitate: `tools/zitate.py` über alle vier Länderordner OK.

## Prüfblatt

Nachgelesen: K §§ 1, 4, 5; Vlbg §§ 1, 2, 4 bis 6, 8, 15; NÖ § 6. „Kein Einfluss“ hält für K §§ 4, 5, Vlbg §§ 2, 4 bis 6, 8 und NÖ § 6.
Es hält nicht für § 1 (K und Vlbg, Geltungsbereich, Befund 8). § 15 Vlbg: Die Einordnung nennt die Lücke, das Modul nicht (Befund 7).
Titelsuche der Rechtsprechung nicht wiederholt (RIS nicht abgerufen); Wortsuchen stehen laut Prüfblatt noch aus.

## Nicht geprüft

EU-Verordnung 2016/1012, Veterinärrecht, De-minimis, frühere Fassung § 12 K-TZG (2020 bis 2024).

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 | Frage mit Daten gestellt (Erhalt 2. März, Verlangen 22. April 2026). |
| 2 | Alle Fristfunktionen antworten für Sachverhalte vor dem Inkrafttreten `offen`, mit Beispielen in den vier `Zucht`; der unerreichbare Sonderfall 2020 in Kärnten ist entfernt. |
| 3 | `voruebergehend` hat Eignung und Verlässlichkeit als Eingaben; dass beides auch hier gilt, ist als Lesart genannt. |
| 4 | `samenBeitrag` verlangt den landwirtschaftlichen Betrieb; Frage und Antwort nennen ihn und den Jahresbeitrag. |
| 5, 6 | Fragen nennen das ordentliche Gericht und den Neubeginn; die Antwort zur Anzeige nennt die Übergangsregel. |
| 7 | `VlbgTZG.Besamung.samenVerwendbar` hat das Verbot nach § 15 Abs 5 und 6 als Eingabe, mit Stand-Eintrag zu § 15. |
| 8 | `Tier` unterscheidet Schwein, Schaf, Ziege und Tiere außerhalb des Geltungsbereichs; die Besamungsmodule nennen den Geltungsbereich unter „Nicht modelliert“. |
| 9 | Docstring auf das Viertel beschränkt. |
| 10 | Docstring von `Halter.durchSchweigen` nennt die Lesart und die Begründetheit der Einwände. |
| 11 | Befundzeile um Fünfjahresfrist, ordentliches Gericht, Neubeginn und begründete Einwände ergänzt. |
| 12 | Tilgungsgesetz unter „Nicht modelliert“. |
| 13 | Parameter in `oeffentlichOderGemeinschaftlich` umbenannt. |
| 14 | Docstring von `Halter.besamen` berichtigt. |

## Zweite Durchsicht

Zweite Gegenprüfung aus den Gesetzestexten. Befund 11 der ersten Durchsicht war als erledigt gemeldet, die Befundzeile aber unverändert.

| Nr | Klasse | Befund | Erledigung |
| --- | --- | --- | --- |
| 1 | 2 | Befundzeile ohne Fünfjahresfrist, ordentliches Gericht, Übergangsrecht, begründete Einwände. | Neu geschrieben. |
| 2 | 2 | `entscheidungsfristLaeuft` (K, OÖ) ohne den fristgerechten Antrag. | Eingabe `fristgerecht`. |
| 3 | 2 | Vorarlberg: bloße Gleichwertigkeit genügte der fachlichen Eignung. | `VlbgTZG.Besamung.besamen` verlangt Ausbildung, Berufsausweis oder Anerkennung. |
| 4 | 2 | Kärnten: Gewinnung nach Veterinärrecht ist Voraussetzung der Ausnahme im eigenen Betrieb. | Eingabe `veterinaerEingehalten`. |
| 5 | 2 | Esel fehlten in der Tierart. | Eigene Tierart, Beitrag und Vatertierpflicht offen. |
| 6 | 2 | Wahl des Jahresbeitrags keine Eingabe; Übersichtszeile ohne Alternative und Pferdezucht. | Eingabe `jahresbeitrag`; Zeilen ergänzt. Die De-minimis-Grenzen bleiben ungeprüft. |
| 7 | 2 | NÖ vorübergehende Tätigkeit: kein Bundesland. | Docstrings. |
| 8 | 2 | Kärnten: Dienstleister nach § 12 Abs 7 ohne Vorbehalt. | Im Docstring genannt. |
| 9 | 2 | Fragen zum Schweigen: Lesarten nicht gekennzeichnet. | In den Antworten gekennzeichnet. |
| 10 | 2 | Rechtmäßige Durchführung im anderen Land weder Eingabe noch Annahme. | Als Annahme genannt. |
| 11 | 2 | Zusage „vor Inkrafttreten offen“ zu weit. | Kopf von `Tierzucht.Halter` berichtigt. |
| 12 bis 18 | 3 | Prosa zu Anschaffungsbeitrag unter 50 Belegungen, Umlage, Übergang NÖ, Eigenbestand, Frage zum Stier, Geltungsbereich K, Zitatzeichen. | Berichtigt. |
| 19 bis 21 | 4 | Sätze der Modultabelle, Wortwahl in Fragen und Docstrings. | Berichtigt; neue Sätze `samenBeitrag_pferd_nie`, `kaernten_anerkennung_ohne_sitz`, `ooe_anerkennung_ohne_sitz`. |

Nicht geprüft: Verordnung (EU) 2016/1012, K-BQAG, Veterinärrecht, De-minimis.
