# Zweite semantische Prüfung: Fristen ab 2028, zurückgerechnete Sammlungsfristen (#1312), Materialien zu § 33 ForstG

Stand 24. 12. 2026. Geprüft: (1) `Grundlagen/FristendeWerktag.lean` und die sieben umgestellten Fristfunktionen, (2) die zurückgerechneten
Fristen der Sammlungsgesetze (Kärnten, Salzburg, Tirol, Wien), (3) der neue Punkt zu den Materialien im Kopf von `ForstG/Betreten.lean`.
Zuerst wurden Grenzfälle aus § 33 Abs 2 AVG (`NOR40254631`), § 84 Abs 1 StPO (`NOR40124598`), § 7 Abs 2 ARG wie im Repository und §§ 3, 4,
10 GRBG gerechnet, dann die Änderung gelesen. Acht Endtage und zwei Rückwärtsfristen wurden zusätzlich mit `#eval` nachgerechnet. Kein ganzes
Gate, keine Mutation. Keine Rechtsauskunft.

**Urteil: nach kleinem Fix.** Kein falsches Rechenergebnis gefunden.

## Eigene Rechnung

| rechnerischer Tag | § 33 Abs 2 AVG | § 84 Abs 1 Z 5 StPO | Modell |
|---|---|---|---|
| Karfreitag 14. 4. 2028 | 18. 4. 2028 | 18. 4. 2028 | gleich |
| Karfreitag 19. 4. 2019 | 23. 4. 2019 | 23. 4. 2019 | gleich |
| Karfreitag 30. 3. 2029 | 3. 4. 2029 | 3. 4. 2029 | gleich |
| Sa 22. 12. 2029 | 27. 12. 2029 | 24. 12. 2029 | gleich |
| Sa 23. 12. 2028 | 27. 12. 2028 | 27. 12. 2028 | gleich |
| Sa 30. 12. 2028 | 2. 1. 2029 | 2. 1. 2029 | gleich |
| zurück, Ostermontag 17. 4. 2028 | offen 13. bis 17. 4. | (nicht anwendbar) | gleich |
| zurück, So 6. 1. 2030 | offen 4. bis 6. 1. | (nicht anwendbar) | gleich |

* **2026 und 2027:** `werktagAvg_wie_liste` und `werktagStPO_wie_liste` decken jeden rechnerischen Endtag dieser Jahre ab. In Teil (1) ändert
  sich dort nur `GRBG.Beschwerde.verbesserungsFrist`, wie angegeben. Die Änderungen in Teil (2) sind eigens ausgewiesen.
* **§ 84 Abs 1 Z 5 StPO auf die Verbesserungsfrist:** § 10 GRBG verweist ‚sinngemäß‘ auf die Vorschriften für das gerichtliche Strafverfahren,
  soweit das GRBG nichts anderes vorsieht; § 3 Abs 2 sagt zum Ende der Wochenfrist nichts. Die Anwendung trägt und ist dieselbe wie bei
  `fristEnde`.
* **Frühere Jahre:** Der Karfreitag steht im Wortlaut beider Vorschriften, die ARG-Änderung 2019 wirkt darum nicht. Frühere Fassungen von
  § 33 AVG und § 84 StPO wurden nicht geprüft.
* **ForstG:** Die wörtlichen Stellen aus ErläutRV 1266 BlgNR XIII. GP (Allgemeiner Teil, Zu § 35) stimmen mit dem Text der gescannten
  Originale überein (OCR, keine Seitenbilder); S. 95 und 96 passen zur Seitenfolge. Zwei und drei Meter in lit c, ‚Lagern über den Tag hinaus‘
  und ‚Zu § 33 Abs. 3‘ im AB 1677 stimmen ebenfalls, der heutige Text sagt ‚Lagern bei Dunkelheit‘ (`NOR12132163`).

## Rechtsprechung (zwei Abfragen, VwGH)

1. Entscheidungstexte, Suchworte ‚Samstag UND "spätestens" UND "vor" UND Anzeige UND Frist UND zurück*‘: 7 Treffer, nach den angezeigten
   Normen keiner zu einer zurückgerechneten Frist; die Texte wurden nicht geholt.
2. Rechtssätze, Norm ‚AVG §33‘, Suchworte ‚zurück* ODER rückgerechnet ODER Rückrechnung ODER spätestens‘: 63 Treffer, 50 gezeigt, nur die
   Stellen zu Samstag und Rückrechnung durchgesehen. Zur Verschiebung eines freien Tages bei zurückgerechneten Fristen nichts gefunden.
   Einschlägig zur Rückrechnung selbst: VwGH 2007/04/0148 (1. 7. 2010), mit 2006/04/0112 (siehe Hinweis A).

## Befunde

### Klasse 1 und 2

Keine Funde.

### Klasse 3

1. **`CORRECTIONS.md`: Die Zeile zu den Sammlungsgesetzen fehlt.** `monatsfristRueckwaerts`, `KtnSG.Sammlung.antragRechtzeitig` und
   `SbgSG.Sammlung.anzeigeRechtzeitig` (und damit die Ansuchen in Tirol und Wien) antworten jetzt `offen`, wo veröffentlicht `ja` oder `nein`
   stand. Die ‚Erledigung‘ in `reviews/2026-12-24-rueckfristen-sammlungen.md` (Fund 3) nennt eine Zeile, die es nicht gibt. Der bestehende
   Eintrag zu #1312 weiter unten betrifft Heimgesetze und K-PRG, nicht die Sammlungsgesetze. Vorschlag: Tabellenzeile ergänzen (vorher:
   Samstag, Karfreitag und 24. Dezember zählten rückwärts als Werktag; nachher: `rueckwaertsBehoerde`, dort `offen`).

### Klasse 4

2. **`CORRECTIONS.md`, Tabelle ‚Korrigierte Modellfehler‘:** Zwischen der Trennzeile `| --- |` und der ersten Datenzeile steht jetzt eine
   Leerzeile. Damit endet die Tabelle, und alle Zeilen werden als Fließtext dargestellt. Leerzeile streichen (an ihrer Stelle passt die Zeile
   aus Fund 1).
3. **`CORRECTIONS.md`, neue Zeile zu den Fristen:** ‚für 2026 und 2027 dieselben Tage wie bisher‘ gilt für die Verbesserungsfrist nicht
   (Zurückstellung am 18. 12. 2026: bisher 25. 12., jetzt 28. 12.). Vorschlag: ‚… außer bei `verbesserungsFrist`‘.
4. **`Grundlagen/FristendeWerktag.lean`, ‚Nicht modelliert‘:** Genannt ist nur, dass der Feiertagskatalog des ARG zeitlich nicht unterschieden
   wird. Dasselbe gilt für die Fassungen von § 33 AVG und § 84 StPO. ‚Für jedes Jahr‘ heißt außerdem: ab 2000 (`Tag` zählt ab dem 1. 1. 2000).
5. **`ForstG/Betreten.lean`, Punkt ‚Materialien zu Abs 2 und 3‘:** „Abs 2 geht vor“ sind eigene Wörter und stehen nach dem Hausstil in ‚…‘,
   nicht in den Zeichen für Normwortlaut.
6. **`BFAVG/Schubhaftkontrolle.lean`, Docstring `entscheidungSpaetestens` (vorbestehend):** ‚Verschiebung auf den nächsten freien Tag‘ sagt das
   Gegenteil des Gemeinten. Richtig: ‚auf den nächsten Werktag‘.

## Hinweise außerhalb der Änderung (vorbestehend)

* **A. Zählweise der zurückgerechneten Fristen.** Der Rechtssatz zu VwGH 2007/04/0148 verlangt bei ‚bis spätestens sieben Tage vor‘ einem
  Ereignis (OÖ Vergaberecht), dass sieben volle Tage davor verbleiben, und rechnet diese verfahrensrechtliche Frist nach §§ 32, 33 AVG. Auf
  `KtnSG` (28 Tage) und `SbgSG` (14 Tage) übertragen, wäre der letzte Tag einen Tag früher als im Modell, wo der 28. bzw. 14. Tag vor Beginn
  noch `ja` ist. Ob das auf Wochenfristen vor dem Beginn einer Sammlung passt, ist nicht geprüft (nur Rechtssatz gelesen). Vorschlag: als
  Gegenlesart nachprüfen. Auch Annahme 11 in `Grundlagen/Fristende.lean` (Rechtsprechung ‚nicht bekannt‘) kann die Entscheidung nennen; zum
  freien Tag sagt der gelesene Rechtssatz nichts.
* **B. `GRBG.Beschwerde.verbesserungsFrist`** rechnet ab dem Tag der Zurückstellung. Der Text nennt den Fristbeginn nicht; läuft die Woche erst
  ab Zustellung, ist der Parameter dieser Tag. Der Docstring sollte das als Lesart nennen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Zeile zu den Sammlungsgesetzen in `CORRECTIONS.md` ergänzt. |
| 2 | Leerzeile in der Tabelle gestrichen. |
| 3 | ‚außer bei `verbesserungsFrist`‘ ergänzt. |
| 4 | ‚Nicht modelliert‘ nennt die Fassungen von § 33 AVG und § 84 StPO und den Beginn 2000. |
| 5 | Auf ‚…‘ umgestellt. |
| 6 | Docstring sagt ‚auf den nächsten Werktag‘. |
| Hinweis A | Nicht geändert (vorbestehend, Übertragung aus dem Vergaberecht ungeprüft); im Text des Beitrags unter den offenen Fragen. |
| Hinweis B | Docstring von `verbesserungsFrist` nennt den Fristbeginn als Lesart. |
