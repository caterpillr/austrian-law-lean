# Semantische Prüfung: Wiener Landessanitätsrat und Salzburger Sprengelarzt

Geprüft:
* `AustrianLawLean/WrLSRG/Landessanitaetsrat.lean` (im Folgenden W)
* `AustrianLawLean/SbgGemSanG/Sprengelarzt.lean` (S)
* `AustrianLawLean/Fragen/SanitaetsratGemeindearzt.lean` (F)

Verfahren: zuerst Gesetzestext und nur die Signaturen (eigene Antworten), dann Rümpfe, Docstrings und Köpfe.
Klassen: 1 falsches Ergebnis oder falsche Aussage für Nutzer; 2 falsche Prosa oder fehlende Bedingung; 3 Wortlaut und Stil.
Nicht geprüft: Build, Gate, RIS-Abfragen.

## Befunde

1. **S:120, 163, 71; Klasse 1: Erklärung der Altfälle fehlt.** § 5 Abs 2b: Wer vor dem 1. April 2023 begonnen hat, kann bis
   1. September 2023 erklären, „dass auf sie die Bestimmungen des Abs 2 Z 2 und des Abs 2a Z 2 Anwendung finden sollen“, mit Neubemessung ab
   dem folgenden Monatsersten (Widerruf binnen drei Monaten). `grundverguetung` gibt für jeden Altfall fest 13 % aus; der Befund sagt,
   entscheidend sei der Tag der Begründung. Vorschlag: Eingabe zur Erklärung samt Stichtag; ohne sie `none`; Befund einschränken.
2. **S:120, 163; Klasse 1: Mindesthöhe fehlt.** § 5 Abs 3: „Die Grundvergütung gebührt jedoch mindestens in der Höhe, die nach den
   sozialversicherungsrechtlichen Vorschriften Voraussetzung für die Vollversicherungspflicht ist.“ Das Modell liefert den Prozentbetrag als
   Grundvergütung, auch wenn er darunter liegt (bei 13 % naheliegend); „Nicht modelliert“ heilt das Ergebnis nicht.
   Vorschlag: Schwelle als Eingabe, `max` nehmen; Steigerungen darauf rechnen oder die Lesart nennen.
3. **S:229–232; Klasse 1: ausgenommene, anderweitig vergütete Leistung.** § 5 Abs 5: „Dies gilt nicht für [...] Totenbeschau [...], soweit
   hiefür nicht anderweitige öffentliche Vergütungen vorgesehen sind.“ Bei anderweitiger Vergütung greift die Ausnahme nicht, also gilt
   wieder Satz 1. Das Modell gibt sofort `.nein`, auch bei mittelloser unversicherter Person oder unklarer Identität.
   Vorschlag: nur `ausgenommen && !anderweitigVerguetet` gibt `.ja`, sonst Satz 1 prüfen (oder bei anderweitiger Vergütung `.offen`,
   wenn die zweite Lesart gehalten wird). Satz `ausnahme_mit_anderweitiger_verguetung` anpassen.
4. **S:245–258; Klasse 1: Berufssitz im Gesundheitssprengel.** § 9 Abs 7a: „an die Stelle des Erfordernisses des Berufssitzes in der
   Gemeinde das Erfordernis des Berufssitzes im Gesundheitssprengel tritt“. Wer den Sitz in einer anderen Sprengelgemeinde hat, bekommt
   ohne Bescheid `.nein`. § 9 steht nur als „Organisation“ unter „Nicht modelliert“. Vorschlag: Eingaben Sprengel ja/nein und Sitz im Sprengel
   (Sonderfall § 12 Abs 8 nennen).
5. **S:256–258; Klasse 1: Prüfung nicht zwingend.** § 3 Abs 6: „Von der erfolgreichen Ablegung der Prüfung als Anstellungserfordernis kann
   vorläufig abgesehen werden, wenn kein geeigneter Bewerber zur Verfügung steht.“ § 3 Abs 7: bei Physikatsprüfung ist „zur Gänze abzusehen“.
   Mit `pruefung = .nein` antwortet das Modell trotzdem `.nein`. Vorschlag: Eingaben für Abs 6 (Wertung) und Abs 7 (Tatsache).
6. **W:176–186, 53; Klasse 1: verspätete Einberufung nie „nein“.** § 5 Abs 4: „längstens innerhalb von zwei Wochen“. Jede spätere
   Einberufung ist `.offen`, auch Monate danach und wenn das Fristende auf einen Werktag fällt (15. 12. 2026, Dienstag). Feststehend schlägt
   offen. Die Begründung (Wochenende nicht geregelt) betrifft nur freie Endtage; dafür gibt es `Grundlagen/Fristende.lean`.
   Vorschlag: Ende über diesen Baustein (rechnerisch und verschoben), dazwischen `.offen`, danach `.nein`; Sätze anpassen.
7. **W:192–208, 55; Klasse 1: Fristende am Sonntag als sicher abgelaufen.** § 9 Abs 2: „nicht innerhalb von drei Monaten ab Einlangen der
   Anzeige untersagt“. Beim Einlangen am 30. 11. 2026 fällt das Ende auf Sonntag, 28. 2. 2027; das Modell (und das Beispiel W:207) sagt am
   1. 3. `.ja`. Nach Art 5 EuFrÜb bzw. § 33 Abs 2 AVG kann eine Untersagung am 1. 3. noch rechtzeitig sein. Die Frist ist von Hand
   gerechnet. Vorschlag: `Grundlagen/Fristende.lean`, am 1. 3. `.offen`, erst ab 2. 3. `.ja`.
8. **W:161–167, 67; Klasse 1: geheime Abstimmung „nur“ in § 1 Abs 2.** § 6 Abs 3: „Die Abstimmung geschieht in der Regel durch Erheben
   der Hand.“ Satz 2 verpflichtet zur geheimen Abstimmung, verbietet sie sonst aber nicht. § 3 Abs 1 schreibt sogar für die Wahl von
   Vorsitz und Stellvertretung „geheim mit Stimmzettel“ vor. Befund („kommt nur ... vor, sonst durch Handzeichen“), Docstring und
   `geheim_nie_ohne_personal` sind falsch. Auch „Personalangelegenheiten“ ist weiter als § 1 Abs 2. Vorschlag: `geheimVerpflichtend`
   nennen (oder Wertung, sonst `.offen`), Befund neu fassen, § 3 Abs 1 erwähnen.
9. **W:48, 129; Klasse 1: Stellvertreter neben dem Vorsitzenden.** § 6 Abs 1: „des Vorsitzenden oder seines Stellvertreters sowie von
   mindestens acht weiteren ordentlichen Mitgliedern“. Sind beide da, ist der Stellvertreter nach dem Satzbau ein weiteres ordentliches
   Mitglied. Die Lesart zählt ihn nie mit und verneint so bei Vorsitz, Stellvertretung und sieben weiteren die Beschlussfähigkeit; kein Satz
   zeigt den Unterschied. Vorschlag: Stellvertreter in `weitere` zählen, wenn der Vorsitzende da ist, oder diesen Fall `.offen`.
10. **S:163; Klasse 2: Zusammenlegung fehlt im Monatsentgelt.** § 5 Abs 3a verdoppelt die Grundvergütung; § 5 Abs 1 macht sie zum Teil
    des Monatsentgelts. `monatsentgelt` kennt die Zusammenlegung nicht. Vorschlag: Eingabe ergänzen; ob Steigerungen mitverdoppeln, offen.
11. **F:25–27; Klasse 2:** „Erst dann steigt die Grundvergütung um 12 %“. Nach § 5 Abs 2a „gebühren“ Steigerungsbeträge „im Ausmaß von je
    12 % der Grundvergütung“; die Grundvergütung steigt nicht. Vorschlag: „Erst dann kommt ein Steigerungsbetrag von 12 % der
    Grundvergütung dazu.“
12. **F:33–35; Klasse 2:** „Gebühren gibt es nur für ...“ lässt § 5 Abs 5 Satz 2 weg (Totenbeschau, Erhebungen, Amtshandlungen,
    öffentliche Impfungen). Vorschlag: Ausnahme nennen.
13. **F:48–50; Klasse 2:** Die Grenze von drei Perioden gilt nach § 2 Abs 3 nur für „Ein ordentliches Mitglied“. Frage und Antwort sagen
    „Mitglied“. Vorschlag: „ordentliches Mitglied“.
14. **S:63, 141; Klasse 2: Beginn am Monatsersten.** § 5 Abs 2a Z 2: „folgenden Monatsersten“. Bei Beginn am 1. April 2023 rechnet das
    Modell ab 1. Mai 2023; ob der Beginnstag selbst zählt, ist eine Lesart, die weder genannt noch am Beispiel gezeigt wird
    (S:183 zeigt nur den 1. 5. 2027). Vorschlag: nennen, Beispiel am 1. 4. und 1. 5. 2027, oder `.offen`.
15. **S:256; Klasse 2:** `anstellungsfaehig = .ja` aus notwendigen Bedingungen („darf nur ... angestellt werden“); § 3 Abs 4 Satz 2:
    „Die sonstigen Anstellungserfordernisse für Gemeindevertragsbedienstete werden hiedurch nicht berührt.“ Vorschlag: im Docstring und
    Namen sagen, dass nur die Erfordernisse dieses Gesetzes geprüft sind.
16. **W:53, 171–176; Klasse 2:** § 5 Abs 4 verlangt „In dringenden Fällen oder auf Antrag von drei ordentlichen Mitgliedern“; die
    Voraussetzung ist weder Eingabe noch Annahme, und für dringende Fälle ist offen, ab wann die Frist läuft. Ebenso ungenannt: ob
    „einzuberufen“ die Einladung oder den Sitzungstag bis zum Fristende meint. Vorschlag: beides als Annahme nennen.
17. **W:71 und S:71; Klasse 2: Namen ohne Deklaration.** `geschaeftsordnungGenehmigt` (heißt `geschaeftsordnungFiktiv`) und
    `grundverguetungsSatz` (heißt `grundverguetungsPromille`) gibt es nicht; die Linkprüfung der Webseite wird sie melden.
18. **W:40–42 und S:54; Klasse 2:** Der Abschnitt „Rechtsprechung“ verweist auf eine „Berichtsdatei des Pakets“, die es unter `reviews/`
    nicht gibt. Vorschlag: Suchbegriffe, Datum und Ergebnis in den Kopf schreiben.
19. **S (Kopf, „Geltungsbeginn“); Klasse 3:** „bzw 1. Jänner bzw 1. Juli“ steht in „…“, der Text lautet „folgenden 1. Jänner bzw 1. Juli“.
    W:48 und W:55: eigene bzw. umgestellte Wörter („Weitere“, „Ab Einlangen“) gehören in ‚…‘.
20. **S:150; Klasse 3:** Die Grenze von neunzehn Steigerungen steht nicht im Gesetz; danach liefert das Modell still 19 statt `none`.

## Keine Befunde

* 13 % vor und 38,5 % ab einschließlich 1. April 2023 (Richtung und Grenztag); 12 %, vier Jahre; Tag des Termins zählt.
* § 5 Abs 5 Satz 1: Klammerung von und/oder. „nur dann“ mit `.ja` bei erfüllter Voraussetzung ist wegen § 5 Abs 1 vertretbar.
* § 8 Abs 8 und 9: 400 %, 20 % samt Sonderzahlungen, 25 % vom Rest; `none` bei Beiträgen über dem Erfordernis.
* § 4 Abs 1: 28 Tage, „wenigstens“ einschließlich.
* § 2 Abs 3: drei Perioden in Folge, neue Reihe nach einer Pause.
* § 6 Abs 2: Mehrheit, Gleichstand, Vorsitz stimmt nur dann; keine Enthaltung.
* § 9 Abs 2 an Werktagen: 10. 4. 2026 noch offen, 11. 4. genehmigt; Untersagung und offene Eingabe richtig.
* „Keine Rechtsauskunft“ in allen drei Dateien; die Gesetzeszitate der Köpfe stimmen mit dem Text überein (Ausnahmen in Befund 19).

## Erledigung

Der Bericht prüft zwei Gesetze. Das Salzburger Gemeindesanitätsgesetz (S) ist aus diesem Paket genommen: es hat neun Befunde der Klasse 1 und wird als Entwurf auf einem eigenen Zweig gehalten, nicht eingereicht. Die Befunde zu W:

| Befund | Erledigung |
| --- | --- |
| 6 (verspätete Einberufung) | Nicht geändert. Das Modell antwortet `offen`, nie `nein`, weil das Landesrecht die Verschiebung nicht regelt (Annahme im Kopf). Offener Punkt im PR. |
| 7 (Ende am Sonntag) | Behoben: `geschaeftsordnungFiktiv` gibt bis sieben Tage nach dem Ende `offen`; Beispiele angepasst (`WrLSRG`-Satz für 18. April 2026 und 8. März 2027). |
| 8 (geheime Abstimmung „nur“) | Behoben: Befund und Kommentar sagen, dass das Handzeichen in der Regel gilt; die Wahl des Vorsitzes (§ 3 Abs 1) ist nicht modelliert. |
| 9 (Stellvertreter) | Nicht geändert: Lesart, im Kopf benannt. Offener Punkt im PR. |
| 13 (drei Perioden) | Behoben: die Frage spricht vom ordentlichen Mitglied. |
| 16 (Antrag oder dringend) | Behoben im Kopf: der Fall ist Eingabe, nicht modelliert. |
| 17 (Name `geschaeftsordnungGenehmigt`) | Behoben: Befund heißt `geschaeftsordnungFiktiv`. |
| 18 (Verweis auf Berichtsdatei) | Behoben: Rechtsprechung als „noch nicht abgefragt“ benannt. |

Nachtrag: Die Zeilen zu 6, 7, 9 und 18 sind überholt; der heutige Stand steht in `reviews/2026-12-30-sanitaetsrat-sprengelarzt-wien-pr.md`.
