# Review: Tirol (20000171) und Salzburg (20001002), 1. Jänner 2027

Geprüft: `TirolStrassenNum/Bezeichnung.lean`, `TirolStrassenNum/Nummerierung.lean`, `SalzburgHebeanlagen/Hebeanlagen.lean`, `Fragen/AltstadtRest.lean`. Maßstab sind die zwischengespeicherten Gesetzestexte. Kein Build, keine RIS-Abfrage.

## Befunde

### Klasse 1: falsche Antwort oder falsche Grenze

1. **Sperre nach § 8 Abs 3** (`Hebeanlagen.lean`, `sperreAnzuordnen` Z. 139, `sperre_nur_bei_nichtbehebung` Z. 143, Kopf Z. 33 f). Text: „Sie hat die Sperre der Hebeanlage mit Bescheid anzuordnen, wenn“, danach Z 1 bis 4. Dieser Satz nennt eigene, abschließend gefasste Voraussetzungen, nicht die Nichtbehebung aus Satz 1. Das Modell verlangt sie zusätzlich: Eine vor der Abnahmeprüfung betriebene oder nie nach § 7 Abs 1 überprüfte Anlage wird `false`, und der Satz beweist das als Rechtsfolge. Auch die Lesart, dass „Sie“ nur an Satz 1 anschließt, dürfte nicht fest verdrahtet sein. Vorschlag: Parameter und Satz streichen.
2. **Inbetriebnahme bei nur einem Ereignis** (`inbetriebnahmeZulaessig` Z. 126; Frage Z. 59 bis 65). § 5 Abs 3: „vor Ausstellung des Prüfzeugnisses und Aufnahme einer Abschrift davon in das Hebeanlagenbuch ist unzulässig“. Beides ist Voraussetzung. Ist das Zeugnis ausgestellt, die Abschrift aber nicht aufgenommen, ist es noch „vor Aufnahme“, also `.nein` und nicht `.offen`. Sonst hätte der zweite Teil des Satzes keine Wirkung. Die Antwort der Frage („ist es offen“) ist damit falsch.
3. **`.ja` bei bloß notwendiger Bedingung** (ebenda). `true, true` liefert „zulässig“. § 5 Abs 3 ist nur ein Verbot. § 5 Abs 1 verlangt ein Zeugnis über die Erfordernisse und die Mängelfreiheit, und § 1 Abs 2 lässt sonstige Vorschriften unberührt. Richtig wäre `.offen` oder ein Name wie „nicht nach § 5 Abs 3 verboten“.
4. **Wer kennzeichnet** (Frage Z. 30 bis 32). Antwort: „ab der Kenntlichmachung durch die Gemeinde“. § 4 Abs 8: „hat die Kenntlichmachung der Bezeichnung … binnen einem Monat ab Kenntlichmachung der Gemeinde mitzuteilen“. „Der Gemeinde“ ist der Empfänger der Mitteilung. Nach § 4 Abs 7 kennzeichnet der Eigentümer („vom Eigentümer vorzunehmen“). Die Antwort setzt den Fristbeginn auf ein falsches Ereignis.
5. **Verkehrter Name** (`Bezeichnung.lean`, `aenderungVerordnungAusgeschlossen` Z. 57, `aenderung_nie_ja` Z. 83). Ohne wichtige Gründe liefert die Funktion `.nein`, dem Namen nach also ‚nicht ausgeschlossen‘. Gemeint ist ‚nicht zulässig‘. Der Satz besagt dem Namen nach, die Änderung sei nie ausgeschlossen. Umbenennen, etwa `aenderungVerordnungZulaessig`.

### Klasse 2: fehlende Voraussetzung oder Ausnahme

6. **§ 9 Abs 1 lit c, zweite Alternative** (`Nummerierung.lean`, `Tat.mitteilungNicht`, Z. 164 bis 181). Es fehlt „oder einer Aufforderung der Gemeinde nach § 4 Abs. 8 zweiter Satz nicht nachkommt“. Das ist weder modelliert noch unter `## Nicht modelliert` genannt.
7. **Verordnung nach § 4 Abs 7** (`mitteilungRechtzeitig` Z. 128; Frage Z. 30). Die Pflicht aus Abs 8 setzt eine bezeichnungspflichtige Einheit voraus, also eine Verordnung für Gebäude mit mehr als einer Einheit. Die Frage antwortet ohne diese Bedingung mit „Ja“. Ebenso gibt `strafbar` für lit b schon bei erlassener Verordnung `.ja`. Dass der Eigentümer die Kennzeichnung unterlassen hat und der in der Verordnung festgelegte Zeitpunkt verstrichen ist („trotz seiner Verpflichtung“), ist weder Eingabe noch genannte Annahme.
8. **Aufzug nach § 2 Z 1** (`istAufzug` Z. 101, Kopf Z. 26 bis 29). Die Bestimmung zu lit a bis c fehlt. Nach lit c ist ein reiner Güterlift nur bei betretbarem Lastträger mit Steuerung ein Aufzug nach Z 1. Das Modell gibt auch sonst `true`. Z 4 („ein Aufzug gemäß Z 1 … wenn die Voraussetzungen der Z 1 lit c nicht gegeben sind“) steht dazu in Spannung. Das ist als Lesart genannt, aber fest verdrahtet, ohne Gegenlesart und ohne Beispiel zum Unterschied.
9. **`gilt`** (Z. 96). Eine leere Ausnahmeliste heißt `true`, ohne dass die Anlage eine Hebeanlage nach § 2 Z 2 sein muss („eine Anlage gemäß den Z 1 oder 3 bis 9“).
10. **§ 8 Abs 3 Z 4** (`sicherheitspruefungFehlt`). Es fehlt die Alternative „oder die erforderlichen Maßnahmen nicht oder nicht fristgerecht gesetzt werden“.
11. **Frage zur Strafe** (`AltstadtRest.lean` Z. 67 bis 70). „wenn ich einen Lift ohne Prüfzeugnis betreibe“ geht weiter als § 13 Abs 1 Z 1. Erfasst ist nur der Betreiber, der eine „neu errichtete oder wesentlich geänderte“ Anlage in Betrieb nimmt oder nehmen lässt. Das Beispiel prüft außerdem nur die Obergrenze.
12. **§ 3 Abs 2** (`anzeigeFrist`, Z. 70). Die Voraussetzungen (Straßentafeln auf Straßengrund, Gemeinde nicht Straßenverwalter) sind nicht als Annahme genannt. Satz 3 („Anderenfalls ist der Straßenverwalter zur Entfernung … berechtigt“) ist weder modelliert noch unter `## Nicht modelliert` angeführt.
13. **§ 4 Abs 3 letzter Satz** (`seitenNummer` Z. 77). Vorbehaltene Nummern für künftige Gebäude fehlen. Das k-te Gebäude hat dann nicht die Nummer 2k-1 bzw. 2k. Nicht ausgewiesen. Auch die Voraussetzung (Verkehrsflächen durch Verordnung benannt) ist keine genannte Annahme.

### Klasse 3: Text geht über den Beweis hinaus

14. `seitenNummer_ungerade_injektiv` (Z. 101): „keine Nummer wird zweimal vergeben“ gilt laut Docstring für ‚eine Seite‘, bewiesen ist nur die ungerade.
15. `Nummerierung.lean` rechnet `mitteilungRechtzeitig` und lit c ab 31. Dezember 2021 mit `ja` oder `nein`, obwohl der Kopf sagt, § 4 Abs 7 und 8 in der Fassung 2021 bis 2023 seien nicht gelesen. `## Geltungsbeginn` behauptet dennoch ‚seit 31. Dezember 2021‘.
16. `Bezeichnung.lean` Z. 11 und 38: ‚seit 1992 unverändert‘ ist mit der Fassung 2018 nicht belegt. Für § 1 Abs 3 ist keine frühere Fassung genannt.

### Klasse 4: nur Prosa oder Tests

17. `Bezeichnung.lean` Z. 29: „soweit erforderlich“ steht so nicht im Gesetz („soweit dies … erforderlich ist“).
18. `Bezeichnung.lean` Z. 39: § 10 spricht von „im Zeitpunkt des Inkrafttretens dieses Gesetzes bestehenden Bezeichnungen“, nicht von Gemeinde-Verordnungen, die vorher bestanden.
19. `AltstadtRest.lean` Z. 25: Nebengebäude stehen in § 4 Abs 1 Satz 4, nicht Satz 3.
20. `Nummerierung.lean` Z. 16: ‚ohne lit b und c).‘ steht doppelt. Z. zu `## Nicht modelliert`: § 5 Abs 1 bis 4 verweist nicht auf § 2 Abs 3; Abs 4 enthält eine eigene Duldungspflicht und Bescheidzuständigkeit. § 6 Abs 3 hat Rechtsfolgen (siehe Prüfblatt).
21. `Hebeanlagen.lean`, `Ausnahme.maschinenzugang`: Es fehlen ‚mit einer Maschine verbunden‘ und ‚ausschließlich‘.
22. Ohne jedes Beispiel: `namensverwendungNichtAusgeschlossen` und `ohnePruefzeugnisStrafbar` (Nicht-Leerheit fehlt). Keine Beispiele am rechnerischen Endtag 15. Mai 2027 und am 17. Mai 2027, keines für 151 mm/s.
23. Keines der drei Module hat einen Abschnitt `## Rechtsprechung`, auch nicht mit dem Suchergebnis aus dem Prüfblatt.

## Geprüft ohne Befund

* Alle übrigen Zitate in „…“ stehen in den Gesetzestexten.
* `anzeigeFrist`: 28 Tage, Grenze 28./29. März 2027, COVID-Überschneidung.
* Mitteilungsfrist: 15. Mai 2027 ist Samstag, Verschiebung auf 18. Mai, dazwischen `offen`, 19. Mai `nein`; Wochenende im Text ungeregelt.
* Ungerade und gerade Reihe, Beginn 1 bzw. 2; `nummerPflicht`.
* Stichtage 1. Mai 2017 und 31. Dezember 2021 bei `strafbar` gegen die Fassungen 2018 und 2022.
* Strafrahmen 720 Euro und 25.000 Euro; 15° strikt, 0,15 m/s einschließlich; Z 1 bis 11 vollzählig.

## Prüfblatt

* Wiederholt: Tirol § 6, ‚keine Wirkung: keine Frist‘. **Trifft nicht zu.** Abs 1 und 2 erklären § 5 Abs 4 und 5 für sinngemäß anwendbar (Duldung, Kostenbeitrag). Abs 3 gibt dem Eigentümer eine Berechtigung zur Entfernung (das Entfernen ist dann nicht „unbefugt“ nach § 9 Abs 1 lit a) und verpflichtet ihn, „unverzüglich“ anzuzeigen oder wieder anzubringen. Richtig wäre ‚nicht modelliert‘.
* Nebenbei: Bei Salzburg § 2 steht, Z 2 und Z 4 bis 12 seien ‚im Geltungsbeginn ausgewiesen‘. Das stimmt nicht; weder `## Geltungsbeginn` noch `## Nicht modelliert` nennt sie.
* Abschnitt 4 führt den 15. Mai 2027 als `offen`. Nach der Definition ist er `.ja` (rechnerischer Tag).

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | `sperreAnzuordnen` ohne Vorbedingung; die vier Gründe sind eigenständig. Satz `sperre_nur_bei_nichtbehebung` entfernt. Vorbedingung im Kopf als nicht modelliert genannt. |
| 2 | Offen gelassen: die Lesart „nur vor beiden Ereignissen“ bleibt; die Gegenlesart ist im Kopf und in `inbetriebnahmeVerboten` genannt. Für Rückfrage beim Eigentümer (offener Punkt). |
| 3 | Umbenannt in `inbetriebnahmeVerboten`: `nein` heißt kein Verbot, `ja` Verbot, `offen` gemischt. |
| 4 | Frage umformuliert: Kenntlichmachung als Eingabe; wer den Beginn setzt, steht als nicht ausdrücklich geregelt. |
| 5 | `aenderungVerordnungAusgeschlossen` → `aenderungZulaessig`, `aenderung_nie_ja` → `aenderung_nie_sicher`; Doc angepasst. |
| 6 | § 9 lit c zweiter Teil und Verordnung nach § 4 Abs 7 als nicht modelliert genannt. |
| 7 | Bedingung Verordnung nach § 4 Abs 7 und Unterlassen bei lit b als Eingabe und Hinweis; `mitteilungRechtzeitig` prüft die Verordnung nicht (offen genannt). |
| 8 | Lesart Güteraufzug (Z 4, Z 5) und fehlende Unterscheidung lit a bis c genannt. |
| 9 | `gilt` im Doc: prüft nur die Ausnahmen, nicht den Hebeanlagenbegriff. |
| 10 | Z 4, zweiter Fall („Maßnahmen“) als nicht modelliert genannt. |
| 11 | Frage auf Neuerrichtung und Inbetriebnahme durch den Betreiber eingegrenzt; Beispiel zu Z 1 ergänzt. |
| 12 | Entfernungsrecht nach § 3 Abs 2 und Inhalt der Anzeige als nicht modelliert genannt. |
| 13 | Vorbehaltene Nummern und Plätze nach Lage als nicht modelliert genannt; benannte Verkehrsfläche als Voraussetzung im Doc. |
| 14 | Injektivität nur für die ungerade Seite im Satz und im Doc; gerade Seite ausdrücklich nicht bewiesen. |
| 15 | Offen: die Fassung § 4 Abs 7 und 8 2021 bis 2023 ist nicht im Wortlaut gelesen; im Kopf genannt. |
| 16 | „seit 1992 unverändert“ durch die belegte Aussage ersetzt (Fassung 2018 und heute gleich). |
| 17 | „soweit erforderlich“ als Zitat entfernt, Wortlaut ‚…‘. |
| 18 | § 10 wörtlich umschrieben. |
| 19 | Nebengebäude als § 4 Abs 1 Satz 4 angegeben. |
| 20 | Doppelter Satz im Kopf entfernt; Nicht-modelliert-Liste für § 5 und § 6 berichtigt. |
| 21 | Doc zu Z 9 um „verbunden“ und „ausschließlich“ ergänzt. |
| 22 | Beispiele für `namensverwendungNichtAusgeschlossen`, `ohnePruefzeugnisStrafbar` und 151 mm/s ergänzt. Offen: Grenzfälle 15. und 17. Mai 2027 (im Prüfblatt nun richtig: 15. Mai ist `ja`, kein eigenes Beispiel). |
| 23 | Abschnitt `## Rechtsprechung` in allen drei Modulen ergänzt. |

Prüfblatt: Zeile 15. Mai korrigiert (ja, nicht offen); § 6 als nicht modelliert (nicht „keine Wirkung“); Salzburg § 2 Z 2 und Z 4 bis 12 im Kopf genannt.
