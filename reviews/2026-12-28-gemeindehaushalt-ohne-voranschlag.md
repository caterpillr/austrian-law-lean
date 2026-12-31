# Review: Gemeindehaushalt ohne Voranschlag (NÖ §§ 73–78, Stmk §§ 76, 77, 79, 79a, 80, 81, Bgld §§ 68–73), 28. 12. 2026

Geprüft: `NOeGO/Haushaltsfuehrung.lean`, `StmkGO/Haushaltsfuehrung.lean`, `BgldGO/Haushaltsfuehrung.lean`,
`Fragen/GemeindeHaushaltsfuehrung.lean`, die geänderten Köpfe der drei `Haushalt.lean` und `site/build.py`.
Zuerst wurden Gesetzestexte (geltende und frühere Fassungen, Übergangsbestimmungen), Fragen und Grenztage für sich gelesen, dann die
Modelle. Nicht mit Lean nachgerechnet; die Ergebnisse unten folgen aus den Definitionen. Kein Mensch hat die rechtliche Richtigkeit
geprüft.

**Ergebnis des ersten Schritts:** Alle sieben Fragen sind wie im Modell beantwortet. Auch die Grenztage stimmen: Bgld § 68 Abs 1
Donnerstag, 4. 3. 2027; Stmk § 76 Abs 4 Donnerstag, 4. 2. 2027; Stmk § 77 Abs 2 Mittwoch, 14. 4. 2027; NÖ § 73 Abs 5 4. 1. 2029
(am Jahrestag selbst `offen`). Die Befunde unten liegen abseits dieser Fälle.

## Klasse 1: falsches Ergebnis

1. **`StmkGO.Haushaltsfuehrung.mehrausgabeAusgeschlossen`, § 79 Abs 4 bei außerplanmäßigen Mittelverwendungen.** Abs 4 erlaubt bei
   mehrjährigen Vorhaben die Bedeckung im Folgejahr nur für „überplanmäßige Mittelverwendungen“. `Mehrausgabe` unterscheidet nicht
   zwischen über- und außerplanmäßig. Eine außerplanmäßige Verwendung mit `mehrjaehrigFortgesetzt := true`,
   `bedecktImLaufendenJahr := .nein`, `bedecktImFolgejahr := .ja` ergibt `nein`; nach Abs 3 Satz 2 ist sie ausgeschlossen.
   Vorschlag: Feld `ueberplanmaessig : Bool`, Abs 4 nur dann anwenden, Beispiel ergänzen.

## Klasse 2: fehlende Voraussetzung oder Ausnahme

2. **`StmkGO.Haushaltsfuehrung.deckt`, Fall `.kassenstaerker`.** § 77 Abs 1 Z 2 erlaubt den Kassenstärker nur „zur Leistung der
   Auszahlungen nach Z 1“. Die Zweckbindung fehlt. Bei „ausschließlich berechtigt“ ergibt ein Kassenstärker für ein neues Vorhaben
   `ja`. `BgldGO` führt dafür `fuerZ1`; hier ebenso.
3. **`StmkGO.Haushaltsfuehrung.eilanordnungAusgeschlossen`.** § 79 Abs 6 erlaubt nur „Mittelverwendungen gemäß Abs. 3“, also
   unabweisbare (mit Bedeckung). Unabweisbarkeit ist keine Eingabe; eine nicht unabweisbare Ausgabe kann `nein` (nicht ausgeschlossen)
   ergeben.
4. **Stmk, Übergang zum Haushaltsjahr 2019.** § 106e Abs 4 wendet §§ 76, 77, 79 und 80 in der Fassung LGBl. 131/2014 für das
   Haushaltsjahr 2019 weiter an. `auflageZuKurz`, `vorlageAufsichtRechtzeitig`, `zweckaenderungAusgeschlossen`,
   `mehrausgabeAusgeschlossen`, `eilanordnungAusgeschlossen`, `nachholung`, `darlehenAusgeschlossen` und `ansparungUnvollstaendig`
   antworten ab dem 1. 7. 2019 nach neuem Recht, ohne nach dem Haushaltsjahr zu fragen. Beispiel:
   `darlehenAusgeschlossen .investivesEinzelvorhaben .nein ⟨2019, 7, 1⟩` gibt `some .nein`. Der Kopf nennt den Übergang, das Modell
   setzt ihn nicht um. Vorschlag: Beginn 1. 1. 2020 (vorher `none`) oder Haushaltsjahr als Eingabe.
5. **`StmkGO.Haushaltsfuehrung.haftungAusgeschlossen`, Feld `istHaftung`.** § 81 Abs 1 nennt Haftungen, Schuldbeitritt und
   -übernahme und Wechselverbindlichkeiten nebeneinander; Abs 2 verlangt Befristung und Betrag nur für die „Übernahme von
   Haftungen“. Das Modell fasst alles unter `istHaftung` zusammen, sodass etwa eine unbefristete Schuldübernahme `ja` ergibt.
   Vorschlag: für die drei anderen Geschäfte `offen`, oder die Lesart mit Gegenlesart und Beispiel ausweisen.
6. **`NOeGO.Haushaltsfuehrung`, § 76 Abs 3 Satz 4.** „Auszahlungen an den Bürgermeister dürfen nur vom Stellvertreter gemäß § 27
   angeordnet werden.“ Der Satz steht im Kopf, ist aber weder modelliert noch unter ‚Nicht modelliert‘ genannt. Im Burgenland gibt es
   dafür `anordner`.
7. **Bgld § 69 Abs 3 Satz 2** (der Bürgermeister hat die Aufsichtsbehörde unverzüglich von der unterbliebenen Beschlussfassung in
   Kenntnis zu setzen) fehlt in `BgldGO.Haushaltsfuehrung` und `BgldGO.Haushalt` und steht auch nicht unter ‚Nicht modelliert‘. Das
   steirische Gegenstück ist modelliert (`berichtRechtzeitigOhneVoranschlag`).
8. **`BgldGO.Haushaltsfuehrung.darlehenAusgeschlossen`, 2020 bis 2022.** § 72 hatte in diesen Jahren zeitweise einen Abs 5
   (LGBl. 34/2020, 5/2021, 18/2022; § 99 Abs 7, 9 und 12). Sein Text wurde nicht gelesen, die gespeicherte Vorfassung gilt erst ab
   1. 1. 2023. Die Funktion antwortet trotzdem ab 2020, zum Beispiel `ja` für ein nicht investives Darlehen. Vorschlag: Abs 5 lesen
   oder erst ab 1. 1. 2023 antworten.

## Klasse 3: kleiner

9. **Eilfälle** (`NOeGO` und `BgldGO`, `eilanordnungAusgeschlossen`): Die Beschränkung auf „die dringend notwendigen“ Ausgaben (NÖ
   zusätzlich „unvorhergesehenen zwingenden“, Satz 1) ist weder Eingabe noch ausgewiesene Annahme. Die nachträgliche Genehmigung nach
   Bgld § 71 Abs 4 wird nirgends erwähnt.
10. **Allgemeine Regel ohne Eilausnahme:** `mehrausgabeAusgeschlossen` (NÖ, Stmk) und `bedeckungAusgeschlossen` (Bgld) geben ohne
    vorherigen Beschluss `ja`. Die Docstrings sollten auf § 76 Abs 5, § 79 Abs 6 bzw. § 71 Abs 4 verweisen.
11. **`StmkGO…mehrausgabeAusgeschlossen`, Verfügungsmittel:** `nein` heißt nur, dass Abs 3 nicht greift. Die Bindung nach § 79 Abs 1
    bleibt ungeprüft, und das sollte im Docstring stehen.
12. **Umkehrschluss ohne „ausschließlich“** (AGENTS.md, „Schweigen des Textes“): In NÖ und Bgld ist `.anderes` `offen`, aber
    `.abgabe false .nein` (NÖ, Bgld), `.laufendeMittelverwendung .nein` bzw. `.laufendeAusgabe .nein` und `.kassenkredit false` sind
    `nein`. Entweder `offen`, oder als Lesart ausweisen.
13. **`NOeGO…haftungAusgeschlossen`, `gemeindeKannZahlen` beim bloßen Darlehen:** Die Lesart ist fest verdrahtet. Der Kopf nennt sie,
    aber kein Satz oder Beispiel zeigt den Unterschied (das vorhandene Beispiel nutzt eine Haftung).
14. **Befunde sagen mehr als bewiesen:** `rest_nie_mehr_als_vorjahr` zeigt nur `r ≤ vorjahr` (Eigenschaft der Subtraktion), nicht „nur
    der Rest ist verfügbar“. Im Befund zu `interesse_fehlt_vertrag_bleibt` fehlt die Bedingung „bei beachtetem § 90“.
15. **Stmk § 80 Abs 6** gilt nur für Geschäfte, die auch „wirtschaftliches Eigentum der Gemeinde begründet“. Kopf und Docstring
    lassen diese Bedingung weg.
16. **`frage_bgld_konsolidierung`:** Die wichtigste Schranke der Konsolidierung, ein Darlehen je fünf Jahre (§ 72 Abs 1a Satz 2,
    `BgldGO.Haushalt.fuenfjahresgrenzeEingehalten`), steht nicht in der Antwort.
17. **Bgld § 70 Abs 4 Satz 1** (Abs 3 gilt sinngemäß für finanzierungswirksame Erträge und Aufwendungen) ist nicht modelliert und
    nicht genannt, obwohl der Kopf § 70 Abs 4 als behandelt führt.

## Klasse 4: Text

18. `StmkGO/Haushaltsfuehrung.lean`, ‚Geltungsbeginn‘: Der Übergang steht in **§ 106e Abs 4**; § 106g ist die Übergangsbestimmung zur
    Novelle LGBl. 19/2026. „Die Funktionen mit Haushaltsjahr beginnen 2020“ stimmt nicht, `ermaechtigt` und
    `berichtRechtzeitigOhneVoranschlag` beginnen 2021. Der Satz zu § 77 Abs 1 und 2 mischt den Voranschlag 2020 und den 18. 4. 2024.
19. `StmkGO…ansparungUnvollstaendig`: Der Docstring sagt „`nein` heißt: Die Pflicht ist nicht erfüllt“. Es ist umgekehrt, `true`
    heißt unvollständig.
20. `frage_stmk_neues_vorhaben`: „gedrängt“ ist nicht der Begriff des Gesetzes („unaufschiebbar“).
21. `NOeGO…parteiAusfertigungRechtzeitig`: Das Zitat beginnt im Gesetz groß („Spätestens bei Beginn …“).
22. Kein Modul hat einen Rechtsprechungssatz (AGENTS.md 2, Mindestumfang). Die Suche ergab nichts Einschlägiges; das sollte im
    Paketbericht ausdrücklich stehen.

## Prüfblatt und Abfragen

- **NÖ § 126** („keine Regel zu §§ 74–78 gefunden“) trifft nicht zu. Abs 2 regelt das Inkrafttreten der Fassung LGBl. 17/2019:
  § 78 mit Ablauf des Tages der Kundmachung, das Übrige am 1. 1. 2020, und für Maßnahmen, die das Haushaltsjahr 2019 betreffen, gilt
  die alte Fassung. Die Beginndaten im Modell passen dazu; die Zeile im Prüfblatt ist zu berichtigen.
- **NÖ § 72a** (nicht modelliert): Neben Abs 7 wirkt Abs 9 auf den Vollzug (Vorhaben mit Einzelnachweis erst bei gesicherter
  Mittelaufbringung beginnen). Er liegt außerhalb der §§ 73–78, gehört aber unter ‚Nicht modelliert‘.
- **Stmk §§ 81a, 81b** (nicht modelliert, „zusätzliche Verbote“): trifft zu. Ein `nein` in `darlehenAusgeschlossen` oder
  `haftungAusgeschlossen` heißt deshalb nicht „erlaubt“; die steirischen Docstrings sagen das nicht.
- **Judikatur:** `tools/ris.py judikatur` lässt die Schleuse im Web-Modus nicht zu, die Abfrage wurde nicht wiederholt. Die
  gespeicherten Trefferlisten passen zu den Köpfen (VwGH 16 und 0, VfGH 8, OGH 37, VwGH Steiermark 406; Norm-Abfragen als Stichprobe
  ohne Treffer). Nicht alle Volltexte wurden gelesen.
- **Zitate und Nummern:** Die Zitate der drei Köpfe stehen in den gespeicherten Gesamtfassungen (bis auf Befund 21). Die
  Dokumentnummern stehen in den gespeicherten Seiten; `LST40024910` (§ 79a) wurde eigens über die Schleuse abgerufen und passt.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 | `Mehrausgabe.ueberplanmaessig` ergänzt; § 79 Abs 4 wirkt nur bei überplanmäßigen Verwendungen, Beispiel dazu. |
| 2 | `Handlung.kassenstaerker` verlangt jetzt auch die Zweckbindung `fuerZ1`, Beispiele. |
| 3 | `eilanordnungAusgeschlossen` (Stmk) hat die Eingabe `gemaessAbs3`. |
| 4 | Stmk §§ 76, 79, 80 antworten erst ab 1. 1. 2020; § 79a bleibt ab 1. 7. 2019. |
| 5 | `Geschaeft` unterscheidet Darlehen, Haftung und Schuldbeitritt/Übernahme/Wechsel; für die letzten bei fehlender Befristung oder Bezifferung `offen`. |
| 6 | § 76 Abs 3 Satz 4 NÖ steht unter ‚Nicht modelliert‘. |
| 7 | § 69 Abs 3 Satz 2 Bgld steht unter ‚Nicht modelliert‘. |
| 8 | `BgldGO…darlehenAusgeschlossen` antwortet erst ab 1. 1. 2023, Kopf nennt den Grund. |
| 9 | Eilanordnung in NÖ und Bgld hat die Eingabe zur dringend notwendigen Ausgabe; Bgld-Nachgenehmigung im Docstring. |
| 10, 11 | Docstrings verweisen auf die Eilausnahme und sagen, was `nein` bei Verfügungsmitteln heißt. |
| 12 | `deckt` in NÖ und Bgld verneint nicht mehr, sondern gibt `offen`. |
| 13 | NÖ: Beispiel mit bloßem Darlehen und fehlender Zahlungsfähigkeit. |
| 14 | Befunde auf das Bewiesene zurückgenommen. |
| 15 | Bedingung ‚wirtschaftliches Eigentum‘ in Kopf und Docstring. |
| 16 | Antwort zu `frage_bgld_konsolidierung` nennt die Fünfjahresgrenze. |
| 17 | § 70 Abs 4 Satz 1 Bgld steht unter ‚Nicht modelliert‘. |
| 18–21 | Übergang § 106e Abs 4, Beginnjahre, Docstring `ansparungUnvollstaendig`, Fragetext und Zitat berichtigt. |
| 22 | Kein Rechtsprechungssatz: Die Abfragen ergaben keine Entscheidung zu diesen Bestimmungen; das steht in den Köpfen und im Paketbericht. |
| NÖ § 72a Abs 9 | Unter ‚Nicht modelliert‘ ergänzt. |
| NÖ § 126 (Prüfblatt) | Abs 2 (Inkrafttreten 2020, Haushaltsjahr 2019) passt zu den Beginndaten des Modells. |
| §§ 81a, 81b | Docstrings sagen, dass `nein` nicht „erlaubt“ heißt. |
