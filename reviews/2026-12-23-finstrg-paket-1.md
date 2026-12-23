# Bericht: FinStrG Paket 1, §§ 1 bis 14 (Allgemeiner Teil), 23. 12. 2026

Branch `finstrg-paket-1`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Die Liste aller 13 Pakete steht in `reviews/finstrg-pakete.json` (303 Dokumente).

## Was dazukommt

* `FinStrG/Geltung.lean`: gemeinsame Stelle für alle FinStrG-Module. Fassungstage der §§ 1 bis 14, Fortgeltung nach § 265 Abs 1h und 1p, Selbstanzeigen nach Abs 1w und der Günstigkeitsvergleich des § 4 Abs 2 als eine Funktion.
* `FinStrG/Anwendungsbereich.lean`: §§ 1, 2, 3, 5.
* `FinStrG/Schuld.lean`: §§ 6 bis 10.
* `FinStrG/Versuch.lean`: §§ 11 bis 14.
* `Fragen/FinanzstrafrechtAllgemein.lean`: fünf Fragen.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `rechtNachParagraph4` | § 4 Abs 2 | „es sei denn, dass das zur Zeit der Entscheidung […] geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre“ |
| `strafeZulaessig` | § 4 Abs 1 und 2 | „wenn die Tat schon zur Zeit ihrer Begehung mit Strafe bedroht war“ |
| `fortgeltung` | § 265 Abs 1h, 1p | „auf vor Inkrafttreten […] begangene Finanzvergehen weiterhin anzuwenden“ |
| `fassungSelbstanzeige` | § 265 Abs 1w | „auf Selbstanzeigen, die nach dem 30. September 2014 erstattet werden“ |
| `istFinanzvergehen` | § 1 Abs 1 | „wenn sie in einem Bundesgesetz als Finanzvergehen oder als Finanzordnungswidrigkeiten bezeichnet sind“ |
| `istVerbrechen` | § 1 Abs 3 | „Vorsätzliche Finanzvergehen, die mit einer zwingend zu verhängenden Freiheitsstrafe von mehr als drei Jahren bedroht sind“ |
| `istAbgabe` | § 2 Abs 1 und 2 | „soweit diese Abgaben und Beiträge bei Erhebung im Inland von Abgabenbehörden des Bundes zu erheben sind“; lit b bis d; „mit Ausnahme der Wettgebühren“ |
| `istMonopol` | § 2 Abs 3 | „Monopol im Sinne dieses Artikels ist das Tabakmonopol.“ |
| `tatortImInland` | § 5 Abs 2 Satz 1 | „im Inland gehandelt hat oder hätte handeln sollen oder wenn der dem Tatbild entsprechende Erfolg im Inland eingetreten ist“ |
| `giltAlsInland` | § 5 Abs 2 Satz 2 | „im Zollgebiet der Europäischen Union begangen und im Inland entdeckt“; „von einem österreichischen Staatsangehörigen“; „einschreitenden Organ einer Abgabenbehörde“ |
| `auslieferungErlaubt` | § 5 Abs 3 | „in zwischenstaatlichen Verträgen oder in Bundesgesetzen anderes vorgesehen ist“ |
| `alterSchliesstAus` | § 7 Abs 2 und 3 | „das 14. Lebensjahr noch nicht vollendet“; „zwar 14, aber noch nicht 18 Jahre alt“; „noch nicht reif genug“ |
| `nichtSchuldfaehig` | § 7 Abs 1 | „unfähig ist, das Unrecht seiner Tat einzusehen oder nach dieser Einsicht zu handeln“ |
| `schuldform` | § 8 | „ernstlich für möglich hält und sich mit ihr abfindet“; „ihn aber nicht herbeiführen will“; „ungewöhnlich und auffallend sorgfaltswidrig“ |
| `altfahrlaessigkeitStrafbar` | § 34 Abs 1 bis 2015, § 4 Abs 2 | „wer die im § 33 Abs. 1 bezeichnete Tat fahrlässig begeht“ |
| `zurechnung` | § 9 | „weder Vorsatz noch Fahrlässigkeit“; „ist der Irrtum unentschuldbar, so ist dem Täter grobe Fahrlässigkeit zuzurechnen“; „Fahrlässigkeit auch dann nicht zugerechnet“ |
| `nachParagraph10Straflos` | § 10 | „durch Notstand (§ 10 StGB) entschuldigt oder […] vom Gesetz geboten oder erlaubt“ |
| `ergebnisBeteiligter` | §§ 11, 12 | „jeder von ihnen nach seiner Schuld“ |
| `versuchStrafbar` | § 13 | „durch eine der Ausführung unmittelbar vorangehende Handlung“; „unter keinen Umständen möglich war“ |
| `ruecktrittshandlung` | § 14 Abs 1 | „wenn er die Ausführung aufgibt oder, falls mehrere daran beteiligt sind, verhindert oder wenn er den Erfolg abwendet“ |
| `gesperrt` | § 14 Abs 1 Satz 2, Abs 2 | „bei Betretung auf frischer Tat ausgeschlossen“; „gesetzt waren und dies dem Täter, einem anderen an der Tat Beteiligten oder einem Hehler bekannt war“; „Erklärung über ein- oder auszuführende Waren“ |
| `istVerfolgungshandlung` | § 14 Abs 3, bis 2025 mit § 89 Abs 2 | „jede nach außen erkennbare Amtshandlung“; „gegen eine bestimmte Person als den eines Finanzvergehens Verdächtigen, Beschuldigten oder Angeklagten“ |

Nicht aus dem Gesetz, sondern aus der Rechtsprechung: Eine Verfolgungshandlung muss wegen der bestimmten Tat gesetzt sein, und der Rücktritt muss nicht freiwillig sein (OGH RS0087318). Der vorgestellte Erfolg zählt nur beim Versuch (VwGH 91/16/0084). Nach beendetem oder fehlgeschlagenem Versuch hilft Aufgeben nicht (VwGH 93/14/0178).

## Auslegungen, bitte prüfen

* **Gleichstand der Rechtslagen (§ 4 Abs 2):** Es gilt das Recht der Tatzeit, anders als nach § 61 StGB. Nur aus dem Wortlaut.
* **Fehlleistung neben unentschuldbarem Irrtum (§ 9 Satz 2):** Sie hebt nach dem Modell auch die zugerechnete grobe Fahrlässigkeit auf; die Gegenlesart steht im Kopf.
* **Leichte Fahrlässigkeit mit unentschuldbarem Irrtum (§ 9):** Nach dem Text wird grobe Fahrlässigkeit zugerechnet.
* **14. Geburtstag (§ 7 Abs 2):** gezählt wie zum JGG (OGH RS0103987). Zum FinStrG ist keine Entscheidung gefunden.

## Bestehende Definitionen

* `FinStrG/Tatbestand.lean`: § 8 Abs 2 war nur mit dem ersten Satz zitiert, der zweite (bewusste Fahrlässigkeit) ist ergänzt. `hinterziehungsversuch` prüft Untauglichkeit und Rücktritt nicht; das steht jetzt dabei, und `hinterziehungsversuch_strafbar` verbindet beide Module. Keine Definition geändert, daher keine Zeile in `CORRECTIONS.md`.
* `FinStrG/Selbstanzeige.lean`: `verfolgungVorher` stellt eine andere Frage als § 14 Abs 2 lit a (Kenntnis nicht nötig). Beide stehen im Satz `verfolgung_unbekannt_ruecktritt_ja_selbstanzeige_nein` nebeneinander.

## Gesucht

OGH, VwGH und VfGH nach Norm und im Volltext, rund 90 Rechtssätze gelesen. Suchworte und Trefferzahlen stehen in den Modulköpfen. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok; dafür gibt es noch kein Werkzeug.

## Nicht enthalten

* Übergangsregeln der Novellen 1975 und 1985 sowie § 265 im Übrigen (Paket 13); Strafrahmen und Wertgrenzen kommen mit den Paketen 2 und 3 in das Modul Geltung.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

Keine. Fünf Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren: ohne Fehler und Warnung.
* **Mutation nach dem Review:** Schuld 72 von 72 gültigen Mutanten getötet, Versuch 67 von 68; der überlebende klammert nur `Wertung.und` um. Von Geltung und Anwendungsbereich lief nur die jeweils geänderte Definition: `fortgeltung` 13 von 13, `auslieferungErlaubt` 2 von 2. Der volle Lauf davor ergab dort 70 von 71 und 55 von 56; auch diese beiden vertauschen nur die Seiten von `Wertung.und`. Ohne brechenden Mutanten bleiben `form_unerheblich` und `jeder_nach_seiner_schuld`: Ihre Definition `ergebnisBeteiligter` hat keinen gültigen Mutanten.
* **Skripte:** `check_sources.sh --ohne-tests` und alle Python-Tests in `verify/` ohne Fehler; `zitate.py` für die vier neuen Module und Tatbestand ohne Fehlzitat. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Tabelle oben:** Alle Zitate wurden maschinell gegen die RIS-Texte abgeglichen.
* **Doppelte Satznamen:** keine.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.

## Review

Alle 15 Befunde und der Nebenpunkt des Reviews zu PR #1294 sind behoben, keiner ist abgelehnt.

## Gate

Gate am 23. 12. 2026 auf Stand f009ad83: alle ausgeführten Prüfungen grün. Die Negativkontrollen liefen nicht, weil kein Prüfcode geändert wurde.
