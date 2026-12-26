# Review: Tiroler Schischulgesetz (Pflichten, Strafkatalog, Titel, Spartenschischulen), Durchsicht nach den Korrekturen

Datum: 25. Dezember 2026. Gegenstand: `AustrianLawLean/TSchischG/{Pflichten,Strafen,Titel,Sparte}.lean`,
`AustrianLawLean/Fragen/SchischulenPflichten.lean` und die Prosaänderungen in `TSchischG/{Betrieb,Bewilligung,Vorbehalt}.lean`.

Vorgehen: Zuerst wurden eigene Antworten und Grenztage aus dem Gesetzestext und den Fragen notiert, dann das Modell gelesen, erst
danach das frühere Review vom selben Tag. Texte aus dem Zwischenspeicher, keine neuen RIS-Abfragen, keine Lean-Builds (Ausgaben
sind an den Definitionen nachvollzogen, nicht ausgeführt). Inoffiziell, keine Rechtsauskunft.

Klassen nach der Prüfanleitung: 1 verdrehte Ungleichung oder Rundung, 2 direkter sachlicher Widerspruch, 3 überzogene
Behauptung oder fehlender Teil, 4 kleinere Unschärfe.

## Klasse 1

Keine Funde. Die Grenztage der Sätze stimmen mit der eigenen Rechnung überein.

## Klasse 2: sachliche Widersprüche

### 1. Ausflugsverkehr erlaubt im Modell auch ‚Tiroler Schischule‘
`Strafen.lean`, `bezeichnung`, `Befugnis.ausflugMitSchischule`.
`bezeichnung .tirolerSchischule true .ausflugMitSchischule = .nein`. § 4b Abs 3 schreibt aber nur vor, dass die Berufsbezeichnung
„das Wort „Schischule““ und den Namen enthält (oder erlaubt die Bezeichnung des Herkunftslandes, ohne Verwechslung mit jener nach
diesem Gesetz). ‚Tiroler Schischule‘ gibt er einer auswärtigen Schule nicht; lit b nennt diese Bezeichnung eigens. Die Befugnis
reicht im Modell weiter als im Text. Der Fehler stammt aus der Korrektur zu Fund 4 des früheren Reviews.
Vorschlag: für `.tirolerSchischule` mit `.ausflugMitSchischule` `.ja` (oder `.offen`), dazu ein Satz.

### 2. „Strafbar“ ohne den Vorrang der gerichtlichen Strafbarkeit (§ 22 Abs 1 VStG)
`Strafen.lean`, `ahndung`, `bezeichnung`, Kopf „Geltungsbeginn“ und „Nicht modelliert“; `Fragen`, `frage_lawine_tirol_pflichten`.
§ 22 Abs 1 VStG (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als
Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
strafbaren Handlung bildet.“ Der Kopf erwähnt den Vorbehalt nur als Merkmal der Fassung 2015, was so klingt, als gelte er heute
nicht. „Nicht modelliert“ beschreibt § 22 nur als Zusammenrechnung. Gegenbeispiel: Eine Lehrkraft unterlässt nach einem Unfall
die Erste Hilfe und erfüllt damit einen gerichtlichen Tatbestand (etwa §§ 94, 95 StGB). Das Modell sagt `strafbar .f`, die
Antwort „diese Verletzung ist bewehrt“.
Vorschlag: § 22 Abs 1 VStG als Annahme in Kopf, Docstring und Antwort nennen („soweit die Tat nicht gerichtlich strafbar ist“),
oder als Eingabe führen.

## Klasse 3: überzogen oder unvollständig

### 3. Unter 25 Wochen „nein“, auch bei anerkannter EU-Befähigung
`Sparte.lean`, `befaehigt`, `wochen_grenze_tirol_pflichten`.
§ 5 Abs 6a Satz 3 und Abs 6b Satz 2 erklären „Abs. 6 zweiter und dritter Satz“ für sinngemäß anwendbar. Nach Abs 6 Satz 3
entfallen Tätigkeit und Fortbildung bei einer nach dem Tiroler EU-Berufsangelegenheiten-Gesetz anerkannten Befähigung (mit
Nachweis der dort allenfalls vorgeschriebenen Praxis). Das Modell antwortet solchen Antragstellern fest `.nein`. „Nicht
modelliert“ nennt die Anerkennung, der Docstring („Unter 25 Wochen nein“) und das Ergebnis tragen die Einschränkung aber nicht.
Vorschlag: Eingabe zur Anerkennung (dann `.offen`), oder die Annahme „ohne anerkannte EU-Befähigung“ in Docstring und
`frage_langlaufschule` nennen.

### 4. `frage_zeugnis_alt` antwortet weiter, als § 5 Abs 10 reicht
`Fragen/SchischulenPflichten.lean`.
„Kann ich ihn am 1. Dezember 2026 noch einreichen? Ja … Am 2. Dezember nicht mehr.“ Geprüft wird nur das Alter des Zeugnisses,
eine von vielen Voraussetzungen. Einen Antrag kann man auch am 2. Dezember einreichen, nur ist dieses Zeugnis dann zu alt.
Vorschlag: „Ist mein Zeugnis bei Antragstellung am 1. Dezember noch jung genug? Ja. Am 2. Dezember nicht mehr.“

### 5. Lit h: fest „ja“ auch im Ausflugsverkehr
`Strafen.lean`, `titelfuehrungAm`, `titel_ohne_pruefung`.
Ohne Tiroler Nachweis ist jedes Führen „tatbestandsmäßig“. § 4b Abs 3 erlaubt im Ausflugsverkehr die Berufsbezeichnung des
Herkunftslandes, sofern eine Verwechslung ausgeschlossen ist; sie kann ein Wort wie ‚Snowboardlehrer‘ enthalten. Anders als
`bezeichnung` hat die Funktion dafür keine Eingabe.
Vorschlag: Fall als Eingabe mit `.offen`, oder unter „Nicht modelliert“ und am Satz nennen.

### 6. Name „entspricht“ ohne Prüfung der Verwechslungsgefahr
`Sparte.lean`, `nameEntspricht`.
`.ja` folgt aus Worten, Ort, Name und Hinweis. § 5 Abs 9 Satz 2 verlangt zusätzlich, eine Verwechslung mit bestehenden Schischulen
zu vermeiden. Das steht unter „Nicht modelliert“, das Ergebnis heißt trotzdem „entspricht“.
Vorschlag: Eingabe als `Wertung` mit Voreinstellung `.offen`, oder die Funktion auf die Bestandteile des Namens beschränken.

## Klasse 4: kleinere Unschärfen

* `Fragen`: Nur `frage_online_buchung` nennt Tirol. Die übrigen Fragen setzen ‚TSchischG‘, ‚lit b‘ oder gar keinen Ort voraus
  (Jahresmeldung, Snowboard-Titel, Ergänzungsprüfung, Langlauf, Zeugnis). Jede Frage sollte „in Tirol“ sagen.
* `frage_langlaufschule`: Die 25 Wochen müssen eine Tätigkeit „als Diplomlanglauflehrer an einer inländischen Schischule oder
  einer Sportanstalt des Bundes“ sein; die Antwort sagt nur „Tätigkeit“.
* `frage_skischule` und Kopf von `Strafen.lean`: Der Spruch zu LVwG-2013/31/2488-3 betraf ‚Skischulbüro - T‘, nicht die
  Bezeichnung ‚Skischule‘ allein; die Antwort sagt „in einem Fall mit ‚Skischule‘“.
* `bezeichnung`, `.fortbetrieb`: Die Lesart ergibt fest `.nein`, obwohl lit b nur den Bewilligungsinhaber ausnimmt. Ein Satz, der
  den Unterschied zum Wortlaut zeigt, fehlt.
* Sätze, die nur eine Definition ablesen (`online_buchung_ueberall`, `persoenlich_ausserhalb_gebiet`,
  `rettung_und_betriebsordnung_nicht_im_katalog`, `verein_nur_sorgfalt`, `kinderbetreuung_hilfe_offen`, `skischule_offen`), stehen
  als Befunde und in der Modultabelle, ohne als ausgewiesen gekennzeichnet zu sein.
* `Pflichten.lean`, Befund „Online buchen geht von überall“: Er stützt sich auf eine Entscheidung eines Landesverwaltungsgerichts,
  die nach dem eigenen Kopf nur den entschiedenen Fall bindet; die Überschrift sollte das Gericht nennen.

## Geprüft ohne Befund

* Zuordnung der lit c bis g und j in `ahndung` (einschließlich Kinderbetreuung und § 9 Abs 7), § 11 Abs 2 Satz 3.
* § 36 Abs 2 bis 7 und § 58 Abs 2 in `darfTitel`; § 56d Abs 1 und 2; Alter der Unterlagen an den Monatsgrenzen.
* LVwG-2024/47/1223-5: Sachverhalt und der zitierte Satz.
* Stichproben aus dem Prüfblatt „ohne Wirkung“: § 6 (samt Abs 1c und 4), § 7, § 40; keine Wirkung auf die neuen Ergebnisse.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: `bezeichnung` ergibt im Ausflugsverkehr für ‚Tiroler Schischule‘ `ja`, Satz `ausflug_nicht_tiroler`. |
| 2 | § 22 Abs 1 VStG als Annahme im Kopf und in der Antwort genannt. |
| 3 | Annahme ‚ohne anerkannte EU-Befähigung‘ am Doc-Kommentar. |
| 4 | Frage auf das Alter des Zeugnisses beschränkt. |
| 5, 6 | Grenze am Doc-Kommentar genannt. |
| Klasse 4 | Fragen nennen Tirol, Antworten zu Langlauf und Skischulbüro ergänzt, Sätze ausgewiesen. Die Lesart zum Fortbetrieb bleibt ohne eigenen Satz. |
