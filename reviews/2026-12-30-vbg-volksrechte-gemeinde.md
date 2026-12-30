# Review: Vbg Landes-Volksabstimmungsgesetz (20000076), Gemeindeebene, Volksbefragung, Kosten, 30. 12. 2026

**Geprüft:** `VbgVolksabstG/Gemeinde.lean`, `VbgVolksabstG/Befragung.lean`, `Fragen/VolksrechteVbg.lean`. Der Prüfer (ein frischer Unteragent)
las zuerst Wortlaut und Signaturen, dann den Diff. Grundlage: gespeicherte Gesamtfassung und Entscheidungstexte, keine neuen RIS-Abfragen.
Die Gegenbeispiele sind mit `#eval` nachgerechnet; `tools/zitate.py` ist für beide Module grün. Befunde: Klasse 1: 1, Klasse 2: 4, Klasse 3: 3,
Klasse 4: 4.

## Befunde

| Nr | Klasse | Stelle | Befund | Vorschlag |
| --- | --- | --- | --- | --- |
| 1 | 1 | `zehnGemeinden` (§ 76 Abs 4) | Geprüft werden nur der erste und der zehnte Antrag. Bei mehr als zehn Anträgen können zehn spätere in sechs Monaten liegen: `zehnGemeinden 11 ⟨2026,1,5⟩ ⟨2027,3,1⟩` gibt `nein`, obwohl die Anträge 2 bis 11 alle im März 2027 liegen können. | Für `10 < anzahl` außerhalb des Zeitraums `offen`, oder Liste der Einbringungstage mit gleitendem Fenster. |
| 2 | 2 | `vorlageRechtzeitig`, `unterschriftGueltig` (§ 60 Abs 2, § 61 Abs 3, § 73 Abs 2) | Am 70. bzw. 56. Tag steht `nein`. Nach dem Wortlaut des § 32 Abs 2 AVG (§ 6 Abs 1) endet eine Wochenfrist am Wochentag, an dem sie begonnen hat, also an Tag 70 bzw. 56. Beginn Mittwoch 10. 3. 2027: Vorlage Mittwoch 19. 5. und Unterschrift Mittwoch 5. 5. geben `nein`. Die Zählung mit Beginntag ist nur eine Lesart. | Ende als Spanne: `ja` bis Tag 69/55, `offen` bis zum (verschobenen) Tag 70/56, dann `nein`; Lesart und Sätze anpassen. |
| 3 | 2 | `zehnGemeinden`, Lesart „Fristen“ in `Befragung` | Der Kopf verspricht `offen` bei einem Ende am freien Tag, die Funktion verschiebt nicht: `zehnGemeinden 10 ⟨2027,4,2⟩ ⟨2027,10,4⟩` (Ende Samstag 2. 10., Eingang Montag) gibt `nein`. | Vom Ende bis zum nächsten Werktag `offen`. |
| 4 | 2 | `durchfuehrungFestzustellen`, `befragungGemeindeDurchzufuehren`, `befragungDurchzufuehren` | `nein` (laut Docstring „Abweisung“) ohne die Nachreichung nach § 62 Abs 2, § 85 Abs 2 letzter Satz, § 75 Abs 2: Sind Erklärungen ungültig, dürfen binnen eines Monats ab Verständigung neue vorgelegt werden, auch nach den zehn Wochen. | Eingabe für die rechtzeitige Nachreichung, oder die Voraussetzung in Docstring, Satz `vbgGem_durchfuehrung` und Kopf nennen. |
| 5 | 2 | `unterschriftGueltig`, `befragungDurchzufuehren`, Kopf (§ 61 Abs 4, § 74 Abs 1 und 2) | Eine Erklärung muss auch in den ersten acht Wochen eingelangt sein (lit a); das prüft nichts, obwohl der Kopf nur „lit b und c“ als nicht modelliert nennt. Im Land sagt § 74 Abs 1 „während der Frist“ (zehn Wochen) unterschrieben, Abs 2 bestätigt nur Unterschrift und Einlangen in acht Wochen. Diese Wortlautfrage fehlt. | Lit a modellieren oder ausweisen; Docstring: die Unterschrift allein genügt nicht; Wortlautfrage zu § 74 in `## Spannungen` als Wortlautfrage. |
| 6 | 3 | Befund „Unterstützer bei der Volksabstimmung“ | „zwischen 10 % und 20 %“ stimmt für die aufgerundete Zahl nicht: 301 von 1 501 sind mehr als 20 %, 1 von 1 ist 100 %. | „höchstens 20 %, aufgerundet“. |
| 7 | 3 | Kopf von `Abstimmung.lean` („Nicht modelliert“, „Rechtsprechung“) | Nennt §§ 24 bis 29 und §§ 58 bis 99 weiter als nicht modelliert. | Auf `Gemeinde` und `Befragung` verweisen. |
| 8 | 3 | „Nicht modelliert“ beider Module | Es fehlen: § 26 Abs 3 (Eintragungsfrist nach § 11), Wochenfrist des § 64 Abs 1, § 61 Abs 4 Zweiwochenfrist, § 62 Abs 1 Satz 3, § 62 Abs 5 (Tagesordnung, Anhörung), § 75 Abs 1 Satz 3, § 76 Abs 3 Satz 1 und die Dreiwochenfrist in Abs 4, § 85 Abs 2 Satz 3, § 90 Abs 2 Satz 2. § 64 Abs 1 lit a steht als „nur als Eingabe“, eine Eingabe gibt es nicht. | Ergänzen und berichtigen. |
| 9 | 4 | `beginnUnterstuetzungZulaessig`, `beginnBefragungZulaessig` | `Bool` ohne Verschiebung, obwohl die Lesart sonst `offen` gibt (15. 3. 2027 + 14 Tage ist Ostermontag, 30. 3. gibt `false`). | `Wertung` oder Lesart nennen. |
| 10 | 4 | Modultabellen | `vbgGem_vertagung` und `vbgBefr_nach_ablehnung` entfalten nur Definitionen (AGENTS: kein Schlüsselsatz, im Docstring ausweisen). | Andere Sätze nennen, z. B. `vbgGem_fristen_grenze`, `vbgBefr_viertel_grenze`. |
| 11 | 4 | `parteistellungZulaessigkeit`, `vbgGem_eigentuemer_keine_partei` | `bevollmaechtigter` und `sonstige` stehen nicht im Rechtssatz. Die Begründung (Rn 14) sagt, der Gesetzgeber habe „nur dieser Person“ Parteistellung geben wollen; der Kopf erwähnt das nicht. | Im Docstring Rechtssatz und Begründung trennen. |
| 12 | 4 | `kautionErstattungBefragungGemeinde`; `broschuereRechtzeitig`, `absageAntragRechtzeitig` | Kein Beispiel für die erste; „vor 2000 `offen`“ steht in keinem Docstring. | Beispiel und Halbsatz ergänzen. |

## In Ordnung

Staffel und Aufrundung, 25 %, Kautionen (360 und 720 Euro, halbe Schwellen), 2 500 und 5 000, zwölf Wochen mit Wahltag, Rückwärtsfristen
(zwei Wochen, zehnter Tag), Monats- und Dreimonatsfrist, Pauschale samt VIII. Hauptstück, Zehn-Prozent-Grenze, weniger als 20 Bürger,
Fassungsdaten und Dokumentnummern (gegen INDEX), Rechtssatz-Zitat LVwG-375-1/2020 (erging zur Fassung LGBl. Nr. 34/2018; § 60 Abs 1 lautet
gleich), die vier neuen Fragen.

## Erledigung

| Fund | Klasse | Erledigt |
|---|---|---|
| 1 `zehnGemeinden`, mehr als zehn Anträge | 1 | außerhalb des Zeitraums bei mehr als zehn Anträgen `offen`, Beispiel im Satz |
| 2 Wochenfristen (§ 32 Abs 2 AVG) | 2 | `wochenfrist`: bis zum 69. bzw. 55. Tag `ja`, der folgende Tag `offen`; Lesart angepasst |
| 3 `zehnGemeinden` ohne Verschiebung | 2 | Ende an einem freien Tag: bis zum nächsten Werktag `offen`, Beispiel |
| 4 Nachreichung (§ 62 Abs 2, § 75 Abs 2) | 2 | Eingabe `nachreichungMoeglich`: dann `offen` statt `nein` |
| 5 Einlangen in acht Wochen | 2 | `einlangenRechtzeitig`; Wortlautfrage § 74 Abs 1 gegen Abs 2 im Kopf von `Befragung` |
| 6 Befund Staffel | 3 | neu gefasst: wenigstens 10 %, höchstens 20 % aufgerundet |
| 7 Kopf von `Abstimmung` | 3 | Verweise auf `Gemeinde` und `Befragung` |
| 8 „Nicht modelliert“ unvollständig | 3 | ergänzt; § 64 Abs 1 lit a nicht mehr als Eingabe bezeichnet |
| 9 Fristbeginn als `Bool` | 4 | jetzt `Wertung` mit Verschiebung offen |
| 10 Schlüsselsätze in der Modultabelle | 4 | durch Fristen- und Grenzsätze ersetzt; Entfaltung ausgewiesen |
| 11 Zuschreibung an den Rechtssatz | 4 | Rechtssatz und Begründung getrennt |
| 12 Beispiel und Zweig vor 2000 | 4 | Beispiel ergänzt, Zweig dokumentiert |
