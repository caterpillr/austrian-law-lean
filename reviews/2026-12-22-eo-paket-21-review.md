# Review EO Paket 21 (§§ 382j bis 402), PR #1238

Geprüft: `main...HEAD` im Worktree `austrian-law-lean-p1238` (Stand `bc13d7b2`), nur gelesen. Keine RIS-Abfragen.

## Befunde

1. **Klasse 1 (falsches Recht)**, § 402 Abs 1 Satz 2 mit § 528 Abs 2 Z 2 ZPO, Schlüssel `10001700/p402/abs1/satz2`, `AustrianLawLean/EO/Verfuegungsrekurs402.lean:198-211` (Beispiel Zeile 339).
   Falsch: `prozesshindernis := true` nimmt in der Sicht der Rechtsprechung Satz 2 weg, und `revisionsrekursZ2_528` läuft dann mit `lage528Muster`, also fest `klageAusFormellenGruendenZurueckgewiesen := .nein`. Das Ergebnis ist `.ausgeschlossen`, auch wenn das Prozesshindernis **bejaht** wurde (Antrag aus formellen Gründen zurückgewiesen und bestätigt), obwohl gerade Z 2 diesen Fall ausnimmt; RS0097225 begründet den Ausschluss ausdrücklich nur für das übereinstimmend **verneinte** Hindernis.
   Richtig: verneint und bejaht trennen bzw. die Zurückweisung aus formellen Gründen als Eingabe an Z 2 durchreichen; bei bestätigter Zurückweisung nicht `.ausgeschlossen`.
2. **Klasse 2 (zwei Antworten auf dieselbe Frage)**, § 397 Abs 2, `AustrianLawLean/EO/Unterlassung355.lean:493` gegen `AustrianLawLean/EO/Widerspruch397.lean:159-166`.
   Falsch: Am verschobenen Randtag ist `erhoben358` `.offen`, `ordnungsgemaess397` `.ja`, für dieselbe Frist desselben Widerspruchs.
   Richtig: eine Antwort; der Vorschlag des Autors (§ 126 Abs 2 ZPO auch in `erhoben358`) trägt, siehe unten Frage 5. Der Autor hat das offengelegt und bewusst nicht geändert.
3. **Klasse 4 (Prosa)**, § 402 Abs 3a, `AustrianLawLean/EO/Verfuegungsrekurs402.lean:275`.
   Falsch: Der Doc-Kommentar fragt „Ist die Rechtsmittelschrift ohne Unterschrift eines Rechtsanwalts mangelhaft?“, der Ausgang ist aber umgekehrt gepolt: `.ausgeschlossen` heißt „mangelhaft“ (wie `rekursbeantwortungMitAnwalt521a`), ein Leser liest es als „nein“.
   Richtig: Die Frage als „Ist die Rechtsmittelschrift in Ordnung?“ stellen oder die Polung nennen.
4. **Klasse 4 (Prosa)**, veraltete Texte in älteren Modulen.
   Falsch: `EO/VorlaeufigerUnterhalt382a.lean:103` nennt §§ 399a, 399b und das Rekursverfahren noch nicht modelliert (ebenso Zeile 30 zu RS0006135 „Rekursverfahren, nicht modelliert“); `EO/Rekurs65.lean:58` (RS0002445, § 402) und `ZPO/Berufungsmitteilung473a.lean:94` (RS0097225, § 402) ebenso.
   Richtig: auf `Unterhaltsaufhebung399a` und `Verfuegungsrekurs402` verweisen, wie bei den sechs schon angepassten Modulen.

## Antworten auf die Zusatzfragen

1. **§ 391 Abs 2:** Beide Lesarten sind sauber gerechnet. Wörtlich trifft nur § 382b: § 382e regelt heute die Dauer (`NOR40233916`), § 382g die Abgabestelle (`NOR40233918`) und hat keinen Abs 1 Z 1 bis 8. Die alte Zählung ergibt §§ 382b, 382c, 382d. Das ist ein klarer Redaktionsfehler der GREx und ein Kandidat für die Fehlerliste (Wortlaut: „außer bei einstweiligen Verfügungen nach §§ 382b, 382e oder 382g Abs. 1 Z 1 bis 8“; heutige Zählung: §§ 382b, 382c, 382d). `site/befunde.md` führt ihn nicht. Zu bedenken: § 382e Abs 4 spricht heute für § 382b (und die gemeinsam erlassene Verfügung nach § 382c) vom „Verfahren in der Hauptsache im Sinn des § 391 Abs. 2“; das ändert am Fehler in der Aufzählung nichts.
2. **§ 391 Abs 1:** 7 Ob 157/07z liegt im Zwischenspeicher und deckt das Modell: Kein Erlöschen ohne Aufhebung, das heißt aber nur, dass für Verstöße vor dem Endtermin noch Exekution bewilligt werden kann; das Verbot endet mit dem bestimmten Zeitpunkt; Verlängerungsantrag innerhalb der Frist. Ergangen zu einer Gewaltschutzverfügung, allgemein formuliert. Kein Widerspruch zu `Gewaltschutz382b.gilt382eNach` (Satz `verbotGilt391_gewalt`, ohne Hauptverfahren) und zu `Verfuegung378`.
3. **§ 399 Abs 1:** Antragsberechtigung Dritter, Zeitablauf (Wortlaut offen, Rechtsprechung Grund), Z 4 mit Rechtskraft bei Aberkennung und Erlöschen (nicht bei Berichtigung) und Amtswegigkeit (nur Klagefrist; § 39-Gründe ohne Antragsbindung nicht geregelt) sind stimmig. 6 Ob 222/20w liegt nicht als Volltext im Zwischenspeicher: nicht nachgeprüft.
4. **§ 402:** Vierzehn Tage für Rekurs und Beantwortung, Verschiebung nach § 126 Abs 2 ZPO, ohne Hemmung: in Ordnung. Zweiseitigkeit (Abs 1, Abs 2, RS0010757): in Ordnung. Abs 3a mit § 6 AußStrG (im Rekursverfahren nur Vertretungsbefugnis, keine Pflicht; Pflicht im Revisionsrekurs): in Ordnung. Zur aufschiebenden Wirkung sagt § 402 nichts, das Modul behauptet auch nichts. Befunde 1 und 3.
5. **§ 397:** 14 Tage ab Zustellung, Zustelltag nicht mitgezählt, § 126 Abs 2 ZPO, Gegner und Drittschuldner: in Ordnung; „vor der Zustellung offen“ vertretbar. Der Vorschlag zu `erhoben358` trägt (prozessuale Frist, § 78 EO, gleiche Behandlung wie § 402 Abs 3 und § 65). Es ändern sich: `Unterlassung355.erhoben358` samt Doc-Kommentar, der Satz `erhoben358_feiertag` (9. 12. 2026: `.offen` wird `.ja`) samt seinem Kommentar, `Widerspruch397.erhoben358_ordnungsgemaess397` (wird zur Gleichheit, der lange Beweis entfällt) und dessen Kopftext. Aufrufer von `erhoben358` sind nur diese Sätze (`folge358` bekommt die Wertung als Eingabe; die zwei `folge358`-Beispiele in `erhoben358_feiertag` ändern sich nicht). Ein Eintrag in `CORRECTIONS.md` gehört dazu (veröffentlichter Satz ändert seine Aussage); derzeit steht dort und in `site/befunde.md` nichts zu § 358. Mitzuentscheiden: `rechtzeitig54c` (§ 54c, auch über `Kosten74`) lässt dieselbe Tagesfrist weiter offen; bleibt das so, sollte der Kopf den Unterschied begründen.
6. **§§ 382k, 384 Abs 3, 385, 386, 390, 393, 394, 399a:** kein Befund. § 385 Abs 4 rechnet die vier Wochen mit `erklaerungRechtzeitig301`, also wie § 301. § 386: Höchstdauer (§ 361) wird nicht neu gerechnet, der Kopf verweist auf `Haft360`; Kosten in Ordnung.
7. **Typische Fehler:** Grenztage (§§ 391, 396, 400, 402, 397, 382j) stichprobenweise richtig; Umkehrschlüsse bei „wenn/sofern“ durchwegs „nicht geregelt“; Wertungen als `Wertung`. Zwei Antworten: Befund 2. Rechtssatz weiter gerechnet als sein Wortlaut: Befund 1; bei § 397 (Einvernahme schließt den Gegner aus) ist es offen als Folgerung benannt. Gegenüber Paket 20 kein Widerspruch gefunden (nur stichprobenweise, veraltete Texte siehe Befund 4).

## Werkzeuge

* `stellen --streng` (zwölf Module): 73/73 Absätze, 112/112 Sätze, 0 Fehler, 0 Warnungen. Die zwei `@nicht-modelliert` (§ 395 Abs 2 Satz 2 aufgehoben; § 394 Abs 2 Satz 2 bis 4 RIS-Anmerkung) tragen.
* `hinweise` (zwölf Module): 0 Fehler, 0 Hinweise; 217 Rechtssatz-Zitate geprüft, 1 nicht prüfbar.
* `mutiere`: nicht nachgerechnet (auf der Maschine lief ein anderer Mutationslauf); Paketbericht und Modulköpfe gelesen. 737 Mutanten laut den zwölf Zeilen des Berichts, Überlebende je Modulkopf als gleichwertig begründet, Sätze und Definitionen ohne Killer durch Handmutanten gedeckt. Keine unbehandelte Zeile gefunden.

## Satz für Satz

| Paragraph | Ergebnis |
| --- | --- |
| § 382j, § 382k | in Ordnung |
| §§ 383, 384, 385 | in Ordnung |
| § 386 | in Ordnung |
| §§ 387, 388 | in Ordnung |
| §§ 389, 389a, 390 | in Ordnung |
| §§ 391, 392, 395, 396 | in Ordnung |
| §§ 393, 394, 400 | in Ordnung |
| § 397 | Befund 2 |
| § 398 | in Ordnung |
| §§ 399, 399c, 401 | in Ordnung |
| §§ 399a, 399b | in Ordnung (Befund 4 betrifft nur das ältere Modul) |
| § 402 | Befunde 1, 3 |

## Eigene Mutanten

* `EO/Ehewohnung382j.lean:228`, `rechtskraft` und `beendet` in `dauer382j` vertauscht: getötet.
* `EO/Verfuegungsvollzug383.lean:230`, in `wirkung384Nach` `≤` durch `<` beim Geschäft am Tag der Anmerkung: getötet.

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

* Volltexte 6 Ob 222/20w und 10 Ob 4/24x (nicht im Zwischenspeicher); Rechtssätze über die in den Modulen zitierten hinaus.
* Beispielsätze nur in einem Teil der Module gelesen. Kein Gate, kein Vollbau, keine Mutationsläufe mit dem Werkzeug.
* `stand/`, `site/module.md`, Paketliste.

## Behebung

Commit e5010e9a, alle vier Befunde. Abweichung zu Befund 1, übernommen: Wurde der Sicherungsantrag ohne Anhörung des Gegners zurückgewiesen, bleibt der Revisionsrekurs nach RS0117002 ausgeschlossen; sonst stützt RS0097162 den Befund.

## Gate

22. 12. 2026, Stand a30aeb61 nach der Behebung: 17 Prüfungen grün, Negativkontrollen übersprungen (kein Prüfcode geändert).
