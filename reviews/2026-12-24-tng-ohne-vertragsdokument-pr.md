# Zweites Review: TNG ohne Vertragsdokument (§ 8 Abs 2 TNG 2011) und zwei Lesarten zu § 12 Abs 5 WKlG

Gegenprüfung ohne RIS-Zugriff. Gelesen: Normtexte aus dem Zwischenspeicher, Diff, Modelle, die Richtlinie 2008/122/EG
(Zwischenspeicher CELLAR), eine Textfassung der ErläutRV 1028 BlgNR XXIV. GP und die gespeicherten RIS-Seiten zur
Rechtsprechung. Einschränkung: Die Fragen wurden zusammen mit ihren Antworten angezeigt; die eigene Rechnung steht vor
dem Vergleich mit den Funktionen, ist aber nicht blind gegenüber den Antworten.

## Eigene Antworten aus dem Normtext

| Frage bzw. Grenzfall | Eigene Antwort | Modell |
|---|---|---|
| Abschluss 10.7.2027, kein Dokument, Rücktritt 20.7. | ja: entweder läuft die Frist ab Abschluss oder sie hat noch nicht begonnen | gleich |
| 14. Tag ist Sa 24.7.2027 | rückt auf Mo 26.7. (Lesart ab Abschluss) | gleich |
| nie Dokument und Formblatt, Höchstfrist ab Abschluss | 10.7.2028 + 14 Tage = Mo 24.7.2028 | gleich; ab 25.7.2028 `offen` |
| dasselbe im Jänner 2030 | offen (§ 8 Abs 2 Z 1 oder Z 2, § 9 Abs 2) | `offen` |
| Vertrag 22.2.2011 / 23.2.2011 | TNG 1997 / TNG 2011 (§ 19) | `none` / Ergebnis |
| Balkon 1,30 m × 4 m | 0,4 m² (Streifen) oder 5,2 m² (ganzer Balkon) | gleich |
| Fall 180 m², Balkon 1,40 m × 5 m (1 bzw. 7 m²), Grenze 45 m² | Haus bis 38 m² sicher, bis 44 m² offen, darüber zu groß | gleich |

Gegenfälle gesucht: § 8 Abs 3 (Tauschvertrag, ausgegeben als `none`), § 6 Abs 1 (Formmangel, als nicht modelliert
ausgewiesen), Information oder Formblatt ohne Vertragsdokument (ergibt `offen`), § 17 (siehe N3), frühere Fassungen des
§ 12 Abs 5 (in der Ausladung von 70 cm und 1,20 m und in „im Ausmaß der Überschreitung“ gleich).

## Geprüft ohne Befund

* Zitate: § 8 Abs 2 und 3, § 9 TNG 2011 und § 12 Abs 5 WKlG stimmen wörtlich. Die Zitate aus den ErläutRV und Art 6 der
  Richtlinie stimmen mit den gelesenen Texten; keine Stelle der Erläuterungen nennt den Fall ohne Dokument ausdrücklich.
  `tools/zitate.py` auf beide Module: OK.
* LVwG Wien VGW-112/067/2255/2025: Zitat in »…«, ECLI, Maße, die Nennung der BO für Wien und »überschreiten die 50 m²
  schon ohne den Vorsprung« stimmen; etwa 10,9 m² nach der Streifen-Rechnung ist richtig nachgerechnet.
* Sätze: `ohneDokument_laeuft_bis_14`, `abschluss_hoechstens_380`, `spaetere_aushaendigung_wortlaut`,
  `flaeche_lesart_offen_gdw`, `flaeche_lesart_entschieden` und `variante_haengt_an_lesart` haben erfüllbare Annahmen und
  Beispiele auf beiden Seiten der Grenzen. Die aus der Definition folgenden Sätze sind als ausgewiesen bezeichnet.
* `Fragen/TimesharingDokument`, `Fragen/Kleingarten` und `Faelle/Kleingarten` bauen mit `--wfail`; die Antworten gehen
  nicht über die Sätze und die genannten Lesarten hinaus.
* Drei Einordnungen »ohne Wirkung« zum TNG, am Text geprüft: § 10 (Form und Absendung, keine Folge für den Fristlauf) und
  § 12 (Fälligkeit hängt am Fristende, nicht umgekehrt) halten; § 17 siehe N3. Die Prüfung zu § 12 Abs 5 WKlG führt keine
  Einordnung »ohne Wirkung«.

## Befunde

Kein Befund der Klassen 1 bis 3.

* **N1 (Klasse 4).** `CORRECTIONS.md`, neue Zeile zu § 12 Abs 5 WKlG: sechs Zellen in einer Tabelle mit fünf Spalten; die
  Quelle steht doppelt (»Issue #1058; `reviews/…`« und »`reviews/…`, Issue #1058«). Vorschlag: die sechste Zelle streichen.
* **N2 (Klasse 4).** `WKlG/Bebauung.lean`, Abschnitt »Spannungen«: Die Angaben sind richtig, der Zusammenhang fehlt. Die
  Zahl von etwa 13 m² steht schon im Ortsaugenschein, den das Erkenntnis aus der Bescheidbegründung wörtlich wiedergibt,
  und ebendort wird die Regel mit »im Ausmaß der Überschreitung« angeführt. Das Gericht übernimmt die Zahl in einem Satz.
  Das spricht dafür, der Entscheidung für die Gegenlesart wenig Gewicht zu geben. Vorschlag, nach »Eine Begründung …«:
  »Die Zahl stammt aus den Feststellungen der Behörde; deren wiedergegebene Begründung führt die Regel selbst mit ‚im Ausmaß
  der Überschreitung‘ an.«
* **N3 (Klasse 4).** `TNG/OhneDokument.lean`: `standOhneDokument` antwortet für jeden Vertrag ab dem 23. 2. 2011, gleich
  welches Recht maßgebend ist. § 17 TNG 2011 regelt, wann der Verbraucher die Rechte bei Recht eines Drittstaats hat; das
  ist also nicht ohne Wirkung auf das Ergebnis. Vorschlag unter »Nicht modelliert«: »Ob österreichisches Recht anwendbar
  ist oder § 17 greift (vorausgesetzt).«
* **N4 (Klasse 4).** `zulaessigkeit`: `maengel` nennt die Streifen-Lesart, der Docstring von `zulaessigkeit` (»`ja` heißt
  also nur …«) nicht. Im Fall mit 44 m² gibt sie bei bejahten übrigen Anforderungen `ja`, `flaecheBeideLesarten` dagegen
  `offen`. Vorschlag: im Docstring »und nach der Streifen-Lesart zu § 12 Abs 5« ergänzen.

Kein voller Gate-Lauf in diesem Review.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| N1 | Überzählige Zelle in `CORRECTIONS.md` gestrichen. |
| N2 | Satz zur Herkunft der Zahl (Ortsaugenschein der Behörde, deren Begründung nennt die Regel) im Abschnitt »Spannungen« ergänzt; am gespeicherten Erkenntnistext geprüft. |
| N3 | `TNG/OhneDokument.lean`, »Nicht modelliert«: anwendbares Recht und § 17 ergänzt. |
| N4 | Docstring von `zulaessigkeit`: Streifen-Lesart und `flaecheBeideLesarten` genannt. |
