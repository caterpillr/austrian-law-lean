# Review vor dem PR: Oö. GemO 1990, Zuständigkeit, Entschädigungen, Geschäftsgang (§§ 34, 43, 55 bis 59, 63a, 91)

Unabhängige Durchsicht. Keine Rechtsauskunft. Zuerst Normtext, Fragen (ohne Antworten) und Signaturen gelesen und die Ergebnisse selbst
bestimmt, dann Modell und Prüfskill. Nachgeprüft: `tools/zitate.py` über die drei Module (in Ordnung), die Zitate aus VwGH 95/17/0206
und OGH RS0014664 im RIS (wörtlich), Art V der Übergangsbestimmungen zu LGBl. Nr. 38/2025, drei als wirkungslos vermerkte
Übergangsartikel. Nicht getan: Build und Gate, Wortlaut der §§ 37 und 43 vor 2019.

## Ergebnis

Kein Fund der Klassen 1 und 2 (verdrehte Ungleichung, Widerspruch zwischen Text und Ergebnis). Zwei Funde der Klasse 3, drei der
Klasse 4.

## Funde

| Nr | Kl. | Datei, Deklaration | Fund und Vorschlag |
|----|-----|--------------------|--------------------|
| 1 | 3 | `OoeGO/Geschaeftsgang.lean`, `verlangenReicht` | § 55 Abs 2 letzter Satz erklärt „§ 45 Abs. 2 vorletzter und letzter Satz“ für anwendbar: Das Verlangen auf Einberufung eines Ausschusses muss schriftlich sein und den Gegenstand umschreiben, die Sitzung ist spätestens innerhalb eines Monats anzuberaumen. Über § 91 Abs 5 gilt das sinngemäß auch für den Prüfungsausschuss. Die Funktion gibt ohne diese Eingaben `ja`, und `## Nicht modelliert` nennt die Regel nicht. Vorschlag: dort ergänzen (oder Eingabe `schriftlich` für Ausschuss und Prüfungsausschuss) und den Docstring auf „reicht die Zahl der Verlangenden“ einschränken. |
| 2 | 3 | `OoeGO/Zustaendigkeit.lean`, `aufnahme`, `Stelle.stellvertretung` | `aufnahme .stellvertretung … none` ergibt `gemeinderat`. § 37 Abs 1 gibt dem Gemeinderat die Bestellung zur Stellvertretung; die Aufnahme in ein privatrechtliches Dienstverhältnis steht nach § 56 Abs 2 Z 5 beim Vorstand, und dessen Ausnahmen lit b und c nennen die Stellvertretung nicht. Der Docstring von `Stelle` („lit a bis c“) trifft auf sie nicht zu. Vorschlag: für die längere Aufnahme `none` mit Eintrag unter `## Lesarten`, oder ausdrücklich nur die Bestellung modellieren; Beispiel anpassen. |
| 3 | 4 | `OoeGO/Bezuege.lean`, Kopf `## Geltungsbeginn` | Laut Kopf nehmen die Funktionen zu Abs 8 den Stichtag und antworten sonst mit `none`. `verzicht` und `verzichtOhneWiderruf` haben keine solche Schranke, nur `verzichtZulaessig`. Vorschlag: Satz berichtigen (Abs 8 ist seit der Vorfassung gleich). |
| 4 | 4 | `Fragen/GemeindeOrganeOberoesterreich.lean`, `frage_anfrage` | Die Frage nennt nicht, dass die Anfrage den eigenen Wirkungsbereich betrifft (§ 63a Abs 1); der Satz setzt das mit `true` voraus. Vorschlag: „in einer Angelegenheit des eigenen Wirkungsbereichs“ in die Frage. |
| 5 | 4 | `Fragen/GemeindeOrganeOberoesterreich.lean`, `frage_gemeindeorganeoberoesterreich_verzicht` | `verzicht` setzt eine formgerechte Erklärung voraus (schriftlich, begründet, mit Unterlagen, § 34 Abs 8); die Frage sagt nur „die Erklärung“. Vorschlag: „schriftlich, begründet und mit den Unterlagen“. |

## Übergangsrecht und frühere Fassungen

* Art V zu LGBl. Nr. 38/2025 (Inkrafttreten 1. Juli 2025; begonnene Kundmachungen; Verordnungen nach dem Oö. ROG): ohne Wirkung auf
  die modellierten Stellen.
* Art V zu LGBl. Nr. 91/2018 (Abs 3: bisheriger § 37 für bereits bestellte Amtsleitungen; Abs 5: anhängige Verfahren), Art VI zu
  LGBl. Nr. 1/2012 (§§ 69a, 84) und Art II zu LGBl. Nr. 152/2001 (§§ 18, 18b, 91a, Geschäftsordnung des Prüfungsausschusses): ohne
  Wirkung bestätigt. `aufnahme` betrifft neue Besetzungen ab 2020.
* Art III Abs 3 zu LGBl. Nr. 92/2018 und Art II Abs 2 zu LGBl. Nr. 16/2019: `anwendbar` bildet sie bei § 34 Abs 2 bis 4 richtig ab.
* Beträge durch Verordnung: nur § 34 Abs 7 (Verdienstentgang, Landesregierung), nicht modelliert und so ausgewiesen.

## Blind bestimmte Grenzfälle

| Fall | Eigenes Ergebnis | Modell |
|------|------------------|--------|
| Einzahlungen 3 Mio €, Auftrag 2 500 € | nicht Bürgermeister, sondern Vorstand (2 000 bis 30 000 €) | stimmt |
| Förderung 2 500 € | Gemeinderat, bei jeder Höhe der Einzahlungen | stimmt |
| 1. Vizebürgermeister, 3 000 Einwohner, angelobt nach der Wahl 2021 | 17 % | stimmt |
| Sitzungsgeld 4 % | unzulässig | stimmt |
| Verzicht 10. März, Vorlage 15. März 2027 | ab 1. April, bis 12. April noch angreifbar | stimmt |
| Vorstand 4 von 8, Ausschuss 4 von 8 | ja, nein | stimmt |
| Anfrage 4. Jänner 2027, keine Sitzung bis 4. März | schriftlich bis 4. März | stimmt |
| Prüfbericht vom 4. Jänner 2027: Behandlung am 29. März (Ostermontag) | noch rechtzeitig | stimmt |
| Ausschuss: ein Viertel verlangt mündlich | keine Pflicht zur Einberufung | weicht ab, Fund 1 |

Die Antworten der sieben Fragen stimmen im Ergebnis mit den eigenen überein (Vorbehalte: Funde 4 und 5).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Doc-Kommentar von `verlangenReicht` auf die Zahl eingeschränkt; Form und Frist des Verlangens unter „Nicht modelliert“. |
| 2 | `aufnahme .stellvertretung` gibt bei länger als drei Monaten `none`; Lesart im Kopf, Beispiel angepasst. |
| 3 | Kopf nennt `verzicht` und `verzichtOhneWiderruf` als Rechenschritte ohne Stichtag. |
| 4 | Frage um den eigenen Wirkungsbereich ergänzt. |
| 5 | Frage nennt die schriftliche, begründete Erklärung samt Unterlagen. |
