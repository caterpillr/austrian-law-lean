# Review: RPflG § 12 und § 18, StAG-DV §§ 27, 28, Fragen (29. 12. 2026)

Vorab aus dem Text beantwortet: Zustellung 2. 3. 2026 → 16. 3.; Zustellung 1. 3. → 15. 3. (Sonntag), verschoben 16. 3.; 200 000 € → Rechtspfleger, 200 000,01 € → Richter (je ohne andere Vorbehalte); Beginn 1. 1. 2017 → 2047 (Abs 1), 2027 (Z 1), 2023 (Z 2). Die Zahlen stimmen mit dem Modell überein; die Funde betreffen, was daneben gilt. Kein Zitat in „…“ der drei Module weicht bei der Sichtprüfung vom Gesetzestext ab.

Klasse 1 = falsches Ergebnis, 2 = sagt mehr als das Gesetz, 3 = Wortlaut oder fehlende Lesart. Zeilen nach dem Stand beim Review.

| Nr | Datei, Zeile/Deklaration | Kl. | Gesetzesstelle und Befund | Änderung |
|---|---|---|---|---|
| 1 | RPflG/Verlassenschaft.lean 11–15, 32–34, 114–115; `zustaendigkeit` | 1 | § 46 Abs 4 letzter Satz: „§ 18 Abs. 2 Z 1 lit. a und d in der Fassung … 98/2016 sind auf Verlassenschaftsverfahren anzuwenden, die nach dem 31. Dezember 2017 bei Gericht oder beim Gerichtskommissär anhängig werden.“ Das Modul behauptet das Gegenteil (lit a nicht genannt, Stichtag offen). Verfahren von 2017, Entscheidung 2026, 180 000 €: Modell mit Entscheidungstag `rechtspfleger`; nach der Vorfassung (NOR40173228: 150 000 €, dazu lit d Nacherbschaft) `richter`. | Stichtag als Tag des Anhängigwerdens festlegen, die drei Textstellen (Kopf, Lesart, Docstring) berichtigen; davor bleibt `fassungNichtModelliert`. |
| 2 | Verlassenschaft.lean 78–79, `zustaendigkeit`, `nicht_ueber_grenze` | 1 | § 16 Abs 2 gilt für jeden Wirkungskreis: dem Richter stets vorbehalten u. a. Z 4 Eid, Z 5 Haft, Z 6 „Entscheidungen, bei denen ausländisches Recht anzuwenden ist“. 100 000 €, ausländisches Erbrecht anzuwenden: Modell `rechtspfleger`. § 16 fehlt auch unter „Nicht modelliert“. | § 16 Abs 2 (mindestens Z 6) als Eingabe aufnehmen oder `rechtspfleger` ausdrücklich auf § 18 Abs 2 Z 1 beschränken und § 16 Abs 2 nennen. |
| 3 | StAGDV/Aufbewahrung.lean 76–77, 122–123; Fragen 50–51 | 1 | § 27 Abs 3 Z 1 nennt „Tagebücher, Behelfe und Unterlagen über Strafsachen“ und „Akten der Oberstaatsanwaltschaften“, nicht die (Ermittlungs-)Akten der Staatsanwaltschaft (anders Z 2 lit d: „Tagebücher, Akten, …“). `beispiel_abs1` lässt „eine Unterlage aus einem Ermittlungsakt“ nach 10 Jahren zu; die Frage nach den Akten antwortet ebenso. | Beispiel und Antwort auf Tagebücher, Behelfe und Unterlagen (bzw. OStA-Akten) umstellen und sagen, dass Z 1 Ermittlungsakten der StA nicht nennt. |
| 4 | Aufbewahrung.lean `ausscheiden`, 44–45, 50–60 | 1 | § 27 Abs 4: „Von einer weiteren Aufbewahrung schriftlicher Unterlagen nach Abs. 1 bis 3 ist abzusehen, soweit diese in elektronischer Form aufbewahrt werden.“ (dazu § 75 StPO für die Löschung). Fehlt ganz, auch unter „Nicht modelliert“; elektronisch gespeicherte Papierunterlage: Modell `pflichtAb` nach 30 Jahren. | Abs 4 als Eingabe aufnehmen oder als nicht modelliert nennen und die Aussagen darauf einschränken. |
| 5 | RPflG/Vorstellung.lean `vorstellungRechtzeitig`, 46–47, 121; Fragen 23 | 1 | § 12 Abs 2 „schriftlich einzubringen“; nach § 89 Abs 1 GOG zählen in gerichtlichen Verfahren die Tage des Postlaufs nicht (aus eigener Kenntnis, GOG lag nicht vor: am RIS prüfen). Postaufgabe am 16. 3., Einlangen 18. 3.: Modell `nein` („steht fest“). | `eingang` als maßgeblichen Tag (bei Post: Aufgabetag) definieren und das in Kopf, Befund und Antwort sagen. |
| 6 | Vorstellung.lean 21, 130; `vorstellungZulaessig` | 2 | Kopf und Docstring: „Für Zustellungen vor diesem Tag … `offen`“. Der Code prüft `stichtag`, nicht `zustellung`: Stichtag 2026, Zustellung 1985 ergibt `ja`/`nein`. | Auf `zustellung` prüfen oder die Sätze auf den Stichtag umschreiben. |
| 7 | Fragen 32–33 (`frage_verlassenschaft_wert`); Verlassenschaft.lean 78 | 2 | „Liegen sie bei genau 200 000 Euro, bleibt es beim Rechtspfleger“ gilt nicht bei lit b, c, Z 2, § 16 Abs 2, § 9 Abs 1, § 10 Abs 1. | „wenn kein anderer Vorbehalt greift“ ergänzen. |
| 8 | Fragen 49–51, 58–60 | 2 | Antworten zur Aufbewahrung nennen § 28 Abs 1 nicht (dauernd aufzubewahren); „Ja“ und „dreißig Jahre“ gelten nur ohne diese Ausnahme. | Ausnahme in beiden Antworten nennen. |
| 9 | Vorstellung.lean 25–29, `vorstellungEnde` | 3 | § 12 schweigt, aber die Verfahrensgesetze (ZPO §§ 125, 126; für Verlassenschaft und Exekution per Verweis, aus eigener Kenntnis, nicht geprüft) regeln Zählung und Verschiebung. Die Lesart „sie gelten unmittelbar“ fehlt; dann wäre der 16. 3. bei Zustellung 1. 3. `ja`, nicht `offen`. | Diese Lesart mit Gegenlesart nennen (nach Prüfung von AußStrG/EO). |
| 10 | Vorstellung.lean 44–45 | 3 | „Werktag → steht fest“ stimmt nicht für Karfreitag (und allenfalls 24. 12.), die `Regel.zpo126` als frei behandelt. | Befund um diese Tage ergänzen. |
| 11 | Vorstellung.lean 20 | 3 | „§ 45 Abs 2 bis 15“: § 45 reicht bis Abs 22 (§ 12 auch dort nicht genannt). | „Abs 2 bis 22“. |
| 12 | Vorstellung.lean 51–55 | 3 | „beim erkennenden Gericht mündlich zu Protokoll … oder schriftlich“ (Ort, Form) und die Wiedereinsetzung (keine Verlängerung) fehlen unter „Nicht modelliert“. | Ergänzen. |
| 13 | Verlassenschaft.lean 11, 46–47 | 3 | § 45 Abs 12 nennt nur lit a (und das Außerkrafttreten von lit d), nicht „lit a bis c in der Fassung 98/2016“. Befund 1 spricht vom Wert über 200 000 € und belegt ihn mit `einzelunternehmer_richter` (lit b); „auch wenn der Wert anders nicht sicher ist“ ist unverständlich. | Satz auf lit a beschränken; Befund in zwei Aussagen mit je passendem Satz teilen. |
| 14 | Aufbewahrung.lean 14 | 3 | „§ 53 … nennen keine Regel für die Aufbewahrung“: § 53 Abs 5, 6, 8 nennen § 27 beim Inkrafttreten; gemeint ist „keine Übergangsregel“. Abs 8 nennt von § 27 nur Abs 3. | Wortlaut anpassen. |
| 15 | Fragen 22–23, 41–42 | 3 | Frist-Antwort „Ja“ setzt Statthaftigkeit voraus, der Satz prüft nur die Rechtzeitigkeit; die Unternehmer-Antwort sagt nicht, dass das „offen“ nur den Fall ohne lit b betrifft. | Satz bzw. Antwort ergänzen. |

## Nicht geprüft

- Kein `lake`-Lauf: Beweise und Kalenderrechnung nicht ausgeführt.
- Kein RIS-Abruf: die Aussagen „keine Treffer“ in den Abschnitten Rechtsprechung sind nicht nachgeprüft.
- GOG § 89, AußStrG, EO, ZPO § 222 (verhandlungsfreie Zeit), 1. COVID-19-JuBG nicht am Text gelesen.
- NOR-Nummern und Geltungsdaten von § 12 und StAG-DV § 27 nicht gegen die Einzeldokumente geprüft.
- NOR40173228 (nicht in der Auftragsliste) wurde aus dem Zwischenspeicher gelesen, nur für Fund 1.
- Stellen-Tags, Modultabelle, Gate und `Grundlagen`-Bausteine nicht geprüft (außer den aufgerufenen Signaturen).

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben. § 46 Abs 4 letzter Satz nennt lit a (und d) ausdrücklich; Stichtag ist der Tag der Anhängigkeit, Vorfassung bleibt `fassungNichtModelliert`. Kopf, Lesart und Docstring geändert. |
| 2 | Behoben. § 16 Abs 2 Z 6 als Eingabe `auslaendischesRecht` (Pflichtfeld); Z 1, 3, 4, 5 unter „Nicht modelliert“. |
| 3 | Behoben. Art `zehnJahre` ohne Ermittlungsakten beschrieben; Beispiel auf Tagebuch oder Behelf geändert; Frage 4 nennt das. |
| 4 | Behoben. § 27 Abs 4 (elektronische Aufbewahrung) unter „Nicht modelliert“ mit Einschränkung auf Papier. |
| 5 | Teilweise. Eingang ist das Einlangen; ob die Postaufgabe zählt (GOG § 89) ist offen, im Text nicht geprüft. Offener Punkt in PR.md. |
| 6 | Behoben. Die Prüfung läuft jetzt auf `zustellung`. |
| 7 | Behoben. Frage 2 mit „wenn kein anderer Vorbehalt greift“. |
| 8 | Behoben. Fragen 4 und 5 nennen die Ausnahme des § 28 Abs 1. |
| 9 | Teilweise. Die unmittelbare Geltung von §§ 125, 126 ZPO ist als Lesart mit Gegenlesart genannt; die Verfahrensgesetze (AußStrG, EO) sind nicht geprüft. |
| 10 | Behoben. Befund auf gewöhnlichen Werktag, Karfreitag genannt. |
| 11 | Behoben. „Abs 2 bis 22“. |
| 12 | Behoben. Form, Ort und Wiedereinsetzung unter „Nicht modelliert“. |
| 13 | Behoben. Geltungsbeginn nennt für lit a § 45 Abs 12; lit b und c nicht als eigene Frist; Befund 1 auf lit a, Befund 2 mit eigenem Satz. |
| 14 | Behoben. § 53 Abs 5, 6 und 8 nennen § 27 nur beim Inkrafttreten einzelner Änderungen. |
| 15 | Behoben. Frage 1 nennt die Statthaftigkeit; Frage 3 mit „wenn kein anderer Vorbehalt greift“. |

Ausgelassene Gesetze (Begründung je Gesetz, weil die Familie sechs Gesetze umfasst): StAG (Berichte, Weisungen, Tagebuch: keine
Rechtsfolge für Privatpersonen mit Frist oder Betrag), BVwGG (Senate, Geschäftsverteilung: keine Frist oder Betrag gefunden), OGH-Gesetz
(Organisation; einzige Frist ist die Einsicht in den Geschäftsverteilungsplan, 15. bis 30. November), FinPrG (Dienstrecht und Mandatsregeln;
Karenz nur für Bedienstete).

## Zweiter Durchgang: Wirkungskreise

Gegenstand: `RPflG/Wirkungskreis.lean` und die fünf Fragen `frage_rpfl_*` in `Fragen/JustizOrganisation.lean`; Gesetzestext zuerst, dann Modell.
Nachgerechnet ohne Abweichung: die Grenzen 150 000 € („übersteigt“), 100 000 € („ab“) und 10 000 € („nicht übersteigt“), die Stichtage
(1.5.2011, 1.8.2018, 23.5.2019, 1.1.2024, 1.9.2024, 19.2.2026) und die Zuordnung der Ziffern in §§ 19 und 22. Kein Fund der Klasse 1.

| Nr | Datei/Deklaration | Klasse | Befund (Gesetzesstelle) | Änderung |
|---|---|---|---|---|
| 1 | Fragen `frage_rpfl_gmbh`; Wirkungskreis `kapital_unter_grenze` (Docstring) | 2 | „Erst ab 100 000 Euro … vorbehalten“: § 22 Abs 2 Z 4 behält auch unter der Grenze vor. Beispiel: GmbH mit 35 000 € Stammkapital, gegründet durch Einbringung eines Betriebs (Z 4 lit c), durch Umwandlung oder Spaltung (lit b, d): Richter. Die Funktion nimmt nur eine `FirmenbuchSache`, der gleichzeitige zweite Vorbehalt geht verloren. | Antwort: „Ja, bei einer gewöhnlichen Gründung; Richter auch darunter etwa bei Einbringung eines Betriebs, Umwandlung oder Spaltung (Z 4).“ Docstring: „wenn auch Z 4 nicht greift“; im Kopf nennen, dass je Aufruf nur eine Sache geprüft wird. |
| 2 | `allgemeiner_vorbehalt` | 2 | Docstring „Ab dem Beginn der jeweiligen Fassung“; die Hypothesen h2 bis h5 verlangen für jedes der fünf Ergebnisse zugleich alle Beginntage, also mindestens 1.9.2024 (für DriBeG und Zwangsstrafe 19.2.2026). Für eine Pflegschaftssache 2019 beweist der Satz nichts. | Docstring: „Ab dem spätesten der Beginntage“, oder je Funktion ein Satz mit nur ihrem Stichtag. |
| 3 | `zustaendigPflegschaft`, Tag `@key 10002703/p19/abs1` | 3 | Der Tag beansprucht ganz § 19 Abs 1; die Z 2, 3 und 5 sind laut Kopf nicht modelliert (§ 19 Abs 1 Z 3 hat zudem eine eigene Bedingung: Hauptsache beim Rechtspfleger). | `@key p19/abs1/z1`, `z4`; `@nicht-modelliert` für z2, z3, z5. |
| 4 | `zustaendigGrundbuch` | 3 | Docstring „Grundbuchssachen: Dem Richter bleiben die Anträge nach § 6b GUG“. § 21 Abs 1 Z 2 gibt im Anlegungs- und Ergänzungsverfahren Einwendungen nur dann dem Rechtspfleger, wenn die Berichtigung offenbarer Unrichtigkeiten begehrt wird; eine andere Einwendung mit `antragNach6bGUG = false` ergäbe `rechtspfleger`. | Docstring auf § 21 Abs 1 Z 1 und Abs 3 beschränken (Anlegungsverfahren ausdrücklich nicht erfasst). |
| 5 | Prüfblatt, Zeile § 46 | 3 | „Abs 4 nennt § 18 nicht“ ist falsch: § 46 Abs 4 letzter Satz nennt § 18 Abs 2 Z 1 lit a und d (Fund 1 des ersten Durchgangs, im Modul behoben, im Prüfblatt nicht). | Zeile berichtigen. |

Prüfblatt, drei Zeilen „no effect“ nachgelesen (§§ 1 bis 7: §§ 2 bis 7; §§ 13 bis 15: Text; §§ 23 bis 43: §§ 23 bis 28): kein Einfluss
auf die modellierten Ergebnisse. Nicht nachgelesen: §§ 29 bis 43. Kein `lake`-Lauf, kein RIS-Abruf (Zwischenspeicher).

### Erledigung (zweiter Durchgang)

| Nr | Erledigung |
| --- | --- |
| 1 | Frage `frage_rpfl_gmbh` und Docstring `kapital_unter_grenze` eingeschränkt (Z 4); Lesart „eine Sache je Aufruf“ im Kopf |
| 2 | Docstring von `allgemeiner_vorbehalt` nennt den spätesten Beginntag |
| 3 | `@key` auf Abs 1 Z 1 und Z 4 beschränkt, Z 2, 3, 5 als nicht modelliert mit Grund |
| 4 | Docstring von `zustaendigGrundbuch` auf Abs 1 Z 1 und Abs 3 beschränkt |
| 5 | Zeile § 46 im Prüfblatt berichtigt |

Die Nebenpunkte (Stand-Einträge, § 21 Abs 1 Satz 1) sind mit dem Integrationscommit und dem `@key` erledigt.
