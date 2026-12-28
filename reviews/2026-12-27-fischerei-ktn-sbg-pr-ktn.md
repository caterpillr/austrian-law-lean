# Inoffiziell, keine Rechtsauskunft

Semantisches Review Kärnten (KtnFischG, K-RMBV 2026, Kärntner Fragen), 27. Dezember 2026. Geprüft gegen den zwischengespeicherten RIS-Text.

## Funde

1. **K1** `KtnFischG/Pacht.lean`, `Paechter.karteSeit`, `geeignet`, `genehmigungZuVersagen`. § 17 Abs 1 lit b: „… ununterbrochen Inhaber … waren“; Abs 2 lit b: „nicht während mindestens drei Jahren ununterbrochen Inhaber … war“. Verlangt ist ein dreijähriger ununterbrochener Zeitraum, der vergangen sein darf; die aktuelle Karte verlangt lit a. Das Modell verlangt Besitz seit drei Jahren bis zum Vertragstag: Wer 2010 bis 2015 eine Karte hatte und erst 2025 wieder, ist `some false` bzw. „zu versagen“ (`ja`).
   Vorschlag: Eingabe „dreijähriger Zeitraum erfüllt“ (oder Zeiträume); falls die Lesart „noch laufend“ bleibt, offen ausgeben und benennen. Frage `frage_ktn_pacht_drei_jahre`: „früher keine Karte“ ergänzen.
2. **K1** `KtnFischG/Bewirtschaftung.lean`, `uebertretung46`. § 46 Abs 1 Satz 2: bei störfallbedingten Änderungen gilt Satz 1 „sobald und soweit der Betreiber der Anlage Kenntnis davon hat“; § 63 Abs 2 lit h: strafbar, wer dann „trotz Kennntis davon unterlässt“. Verständigt der Betreiber beim Störfall sofort, kann aber nicht mehr geborgen werden, liefert `rechtzeitig = nein` („so dass geborgen werden konnte“) eine Übertretung.
   Vorschlag: Störfall als eigene Eingabe; dort zählt „ab Kenntnis ohne Verzug verständigt“ (Wertung). Im Docstring auch: verständigt heißt Ausübungsberechtigter **und** Revierverband.
3. **K3** `KtnFischG/Pacht.lean`, `unterverpachtungZulaessig`. § 18 Abs 2: „Die §§ 15 und 16 gelten für Unterpachtverträge sinngemäß.“ Also auch Schriftform, Gesamtheit/Revierteile, mindestens fünf Jahre, Anzeige. Die Funktion sagt `ja` etwa für eine einjährige Unterpacht; § 18 Abs 2 steht weder im Modell noch unter „Nicht modelliert“.
   Vorschlag: Voraussetzungen aus §§ 15, 16 als Eingaben (oder `pachtdauerGenuegt` einbinden), sonst höchstens `offen` und Abs 2 ausweisen.
4. **K2** `Fragen/FischereiPachtKtnSbg.lean`, `frage_ktn_mindestbeitrag` („Nein, es sind 22 Euro“). § 52 Abs 5: Die erste Festsetzung per Bescheid „auch für die folgenden Jahre gilt“; neu nur bei wesentlicher Änderung. Wer einen früheren Bescheid hat, schuldet nicht schon deshalb 2026 22 Euro (ob die Verordnung alte Bescheide überlagert, sagt der Text nicht).
   Vorschlag: Frage auf eine 2026 neu ergehende Festsetzung einschränken; im Modulkopf vermerken.
5. **K2** `frage_ktn_speichersee` („Ja. Der See überschreitet 10 Hektar.“), `fangfaehigeFischeOhneGenehmigung`. § 22 Abs 4: „Die Fische iSd Abs. 1 bis 3 müssen von standortgerechten Arten und Populationen desselben Einzugsgebietes stammen“, und sie müssen genetisch entsprechen; Abs 5 verlangt die Mitteilung, Abs 7 erlaubt Beschränkungen durch Bescheid.
   Vorschlag: Antwort „Ja, ohne Genehmigung, aber nur …, nach Mitteilung, soweit kein Bescheid beschränkt“; Abs 4 im Docstring nennen.
6. **K2** `KtnFischG/Reviere.lean`, `revierfaehig_kuenstlich`. § 5 Abs 3 Satz 2 sagt „Künstliche Wasseransammlungen … nicht miteinzubeziehen“, § 22 Abs 2 und 3 sprechen aber von „künstlichen Speicherseen“ als „Fischereireviere iSd Abs. 2“, und § 4 lit h kennt künstliche Fischgewässer. Das Modell sagt fest `nein`, während das Schwestermodul Speicherseen im Revier voraussetzt.
   Vorschlag: Spannung im Kopf nennen (Lesart: Satz 2 betrifft nur das Miteinbeziehen oder die Ausnahmen des § 2 Abs 2).
7. **K2** `grundeigentuemerDuerfenFangen`. § 45 Abs 2 nennt keinen Beginn der Woche; die Berechtigung nach Abs 1 besteht schon „bei Überflutung“. Das Modell zählt ab dem Ablaufen des Wassers, ausgewiesen ist als Lesart nur die Nichtverschiebung. Vorschlag: Beginn als Lesart nennen (Gegenlesart: Beginn der Überflutung).
8. **K4** `elektroBefristungZulaessig` nimmt Daten und liefert `Bool` ohne `abGeltung`; der Kopf sagt „Funktionen mit Datum … Davor `none`“. Vorschlag: `Option Bool` mit `abGeltung beginn`, oder Kopf berichtigen.
9. **K4** Fragen ohne Land im Text: `frage_ktn_nichtigkeit_zu_spaet`, `frage_ktn_mindestbeitrag`, `frage_ktn_speichersee`, `frage_ktn_ueberflutung`. Vorschlag: „in Kärnten“ ergänzen.
10. **K4** `Reviere.lean`, Befund „Ein Gemeinschaftsrevier braucht Gewässer, die allein nicht genügen“: § 7 Abs 2 bezieht auch eigenrevierfähige Gewässer ohne Antrag in ein Gemeinschaftsrevier ein. Vorschlag: „Die Festlegung nach § 7 Abs 1 braucht …“.

## Ohne Fund bzw. nicht geprüft

Grenztage (§§ 9, 10, 12, 15, 16, 21 bis 23, 35, 52, 63) stimmen mit dem Wortlaut; K-RMBV § 1 stimmt. Nachgelesen zu „ohne Wirkung“: §§ 3, 4, 64a (§ 4 lit h siehe Fund 6, sonst keine Wirkung). Die Rechtssatztexte (VwGH 2006/03/0167, Ra 2023/03/0014) fand ich nicht im `.ris-cache`; ihre Zitate sind ungeprüft.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `karten`-Zeiträume statt `karteSeit`; früherer Dreijahreszeitraum genügt (`paechterEignung_frueher`). Frage ergänzt. |
| 2 | `uebertretung46` trennt Störfall (ab Kenntnis ohne Verzug) und geplante Maßnahme; Docstring nennt Ausübungsberechtigten und Revierverband. |
| 3 | `unterverpachtungZulaessig` verlangt Schriftform, Umfang und Mindestdauer (§ 18 Abs 2); Anzeige als nicht gerechnet genannt. |
| 4 | Frage auf eine 2026 erstmalige Festsetzung eingeschränkt; Docstring und Befund nennen die Fortgeltung alter Bescheide. |
| 5 | Frage und Docstring nennen § 22 Abs 4, 5 und 7. |
| 6 | Als Wortlautfrage im Kopf von `Reviere.lean` ausgewiesen; die Einordnung des Sees bleibt Eingabe. |
| 7 | Beide Lesarten zum Wochenbeginn gerechnet, bei Abweichung `offen` (`ueberflutung_wochenbeginn`). |
| 8 | `elektroBefristungZulaessig` liefert `Option Bool` mit Geltungsbeginn. |
| 9 | Land in allen vier Fragen ergänzt. |
| 10 | Befund auf § 7 Abs 1 beschränkt. |

## Nachprüfung

Geprüft: nur die Kärntner Teile der Korrekturen, gegen den Wortlaut gelesen (nicht gebaut). Funde 1 bis 4 und 6 bis 10 sind gelöst; neue Rechenfehler sah ich nicht.

* **Offen, K4** (Rest zu Fund 5), `frage_ktn_speichersee`: Die Antwort nennt aus § 22 Abs 4 nicht, dass nur Fische eingesetzt werden dürfen, „welche dem ursprünglichen Fischbestand in dem betroffenen Fischereirevier genetisch entsprechen“. Vorschlag: „… desselben Einzugsgebietes stammen und dem ursprünglichen Bestand genetisch entsprechen“.
