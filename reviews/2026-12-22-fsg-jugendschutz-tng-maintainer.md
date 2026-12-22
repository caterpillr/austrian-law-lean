# Maintainer-Review PR #1257: Erledigung der Befunde

Zum Bericht [2026-12-22-fsg-jugendschutz-tng-review.md](2026-12-22-fsg-jugendschutz-tng-review.md). Alle zwölf Befunde wurden am Normtext geprüft und angenommen.
Inoffiziell, keine Rechtsauskunft.

| Nr. | Erledigung |
| --- | --- |
| 1 | `FSG/Vormerksystem` rechnet mit Kalendertagen; am Jahrestag ist das Ergebnis `offen`. Monatsraster, `FSG/VormerksystemFenster` und `Fragen/VormerkungenTage` sind entfallen. `VormerksystemAllaussagen`, `Fragen/Vormerkungen` und `Faelle/Verkehrskontrolle` sind angepasst; Zeile in `CORRECTIONS.md`. |
| 2 | Anfang und Ende der Sperrzeit sind getrennte Parameter; keine Zuordnung Land → Lesart. Tirols „zwischen“ ist genannt. Außerhalb der Grenzminuten ist das Ergebnis in jeder Lesart gleich, an ihnen `offen`. |
| 3 | `gesamtende` nimmt das TNG-Ende als `TNG.Ruecktritt.Fristende`, also auch offen. Die 273 Tage stehen im Modulkopf nur mit der Lesart `kumulativ`; neues Beispiel ohne Formblatt. |
| 4 | § 41 Abs 10 und § 43 Abs 14 FSG sind zitiert und gerechnet (1. März 2011, 1. Juli 2005), mit Sätzen zu den Grenztagen. |
| 5 | Gegenstandslos: `lesartFassung` ist entfernt. |
| 6 | § 902 Abs 2 ABGB und § 32 Abs 2 AVG sind als Argument für den Jahrestag angeführt, der Deliktszeitraum als Gegenargument; bleibt `offen`. |
| 7 | Die Frage gibt den sicheren Weg (vor der Uhrzeit daheim sein) und nennt Ausnahmen; der Satz zeigt `offen`. |
| 8 | Umbenannt in `frage_grenzminute_um_2230`. |
| 9 | Die Antwort nennt zuerst den sicheren Tag (15. September 2028). |
| 10 | Der Satz aus dem Formblatt der Richtlinie steht bei der Spannung. |
| 11 | Die Antwort zum dritten Delikt nennt die rechtskräftige Bestrafung. |
| 12 | Die drei Einträge in `site/befunde.md` sind in Alltagssprache ohne Code-Schrift. |

## Geänderte veröffentlichte Antworten

- Zweites Delikt genau 24 Monate später am selben Tag: bisher ‚Ja‘, jetzt ‚Offen‘.
- 1. Jänner 2024 und 31. Jänner 2026: bisher tagesgenau nicht entschieden, jetzt ‚Nein‘.
- Drittes Delikt: bisher ‚bis 36 Monate‘, jetzt sicher bis 14. Jänner 2030, am Jahrestag offen.
- Nachschulung bei Z 15 und Fall 6.3: mit Tagen statt Monaten.

## Mutation

`tools/mutiere.py`, ein Lauf zur Zeit.

- `FSG/Vormerksystem` gegen die eigenen Sätze und `VormerksystemAllaussagen`: erster Lauf mit zusätzlich `Fragen/Vormerkungen` 20 Überlebende (dabei zählten die Sätze
  des Zwischenmoduls nicht). Ergänzt: `verlaengerung_grenztage`, `rang_ordnung`, `abstand_je_fuer_sich`, `bestimmteTatsache_faelle`. Danach 112 gültige, 112 getötet.
- `Jugendschutz/AusgehzeitenGrenzminute`: 75 gültige, 74 getötet. Überlebt `lo ≤ hi` → `lo < hi` in `zeitG`: anders nur, wenn Beginn und Ende gleich sind; kein Land hat
  eine solche Zeit.
- `TNG/Abgrenzung`: ergänzt `versvg_schliesst_kschg_aus` und `endeFuerVertrag_haengt_am_fagg`. Danach 46 gültige, 33 getötet. Die 13 Überlebenden ändern nur Daten und
  Beträge der Beispielsachverhalte (`ohneInformationen`, `ohneFormblatt`, `zehnJahre`, `hotelVerkauf`), bei denen das Ergebnis dasselbe bleibt. Für `tngRuecktrittsrecht`,
  `kschgLage`, `kschgEnde` und `gesamtende` erzeugte das Werkzeug keinen gültigen Mutanten; dort ist nichts durch Mutation geprüft.

## Offen

- Für `Folge` ist keine Exaktheit bewiesen, nur die Monotonie.
- Rechtsprechung zur Grenzminute beim Jugendschutz wurde nicht gesucht.
- Die Lesart des gemischten Falls zu § 41 Abs 10 bleibt `offen`; § 43 Abs 14 für früher rechtskräftige Delikte ist Anwendung.
- Im Fall 6.3 ist der Tag des ersten Delikts (10. Oktober 2025) eine Annahme.
- Der Bericht vom 18. 12. zum Vormerkfenster beschreibt das entfallene Modul und bleibt als Zeitdokument stehen.

Gate und Vollbau wurden nicht ausgeführt.

## Gate

Volles Gate am 22. 12. 2026 auf 4145424e (main bis a5bdc05a, zusammen mit PR #1258 und den Fehlerseiten zu §§ 391 und 409 EO): alle 18 Prüfungen grün, samt Negativkontrollen.
