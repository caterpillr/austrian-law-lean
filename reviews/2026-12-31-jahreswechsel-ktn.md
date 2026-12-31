# Review Kärnten zum Jahreswechsel (K-BO, K-AG, K-FV 2027)

Geprüft gegen LGBl. Kärnten Nr. 73, 87 und 96/2026, die am 31. Dezember 2026 geltenden Fassungen von K-BO (§§ 2, 6, 7, 13) und K-AG (§§ 5, 17) und das EABG in der Fassung ab 1. Jänner 2027 (§§ 2, 5, 6, 9, 10, 13, 14, 62, 63; Anhang 1 **nicht** gelesen). Nichts gebaut.

Q = `AustrianLawLean/KBO/Querschnitt.lean`, D = `AustrianLawLean/Bauordnung/DiagrammKaernten.lean`, F = `AustrianLawLean/KtnFischG/Eignung.lean`.

## Klasse 1 (falsches Ergebnis)

Keine. Grenztage (31. 12. 2026 und 1. 1. 2027), Beträge (47, 9, 19 Euro) und die Erweiterung von § 5 Abs 2 und 3 K-AG stimmen mit den Kundmachungen. Die Wortlautzitate aus LGBl. Nr. 87 und 96/2026 stimmen.

## Klasse 2 (fehlende Bedingung oder irreführend)

- 2 | Q Kopf und `verfahrenAm`, D `pvBaum`, `ktn_pv_weg3` | LGBl. Nr. 96/2026 hat keine Übergangsregel, das EABG aber schon: § 63 Abs 1 (gilt ab 1. Jänner 2027): Das EABG ist nicht anzuwenden, wenn ein erforderliches Genehmigungsverfahren vor dem 1. Jänner 2027 eingeleitet wurde, und „Bereits genehmigte, angezeigte oder gemeldete Energieanlagen bedürfen keiner zusätzlichen Genehmigung oder Anzeige“. Fall: Mitteilung am 31. Dezember 2026, Montage im Jänner 2027. Das Modell verlangt den Tag von Mitteilung **und** Ausführung, das Bild fragt „Mitteilung und Bau noch bis 31. Dezember 2026?“ und führt zu „noch nicht beginnen“. Der Satz im Kopf, das Modell nehme den Tag, an dem mitgeteilt und gebaut wird, nennt § 63 nicht. Vorschlag: § 63 Abs 1 EABG im Kopf und unter „Nicht modelliert“ nennen; im Bild den Fall „schon 2026 mitgeteilt“ eigens führen. Ob die alte Z 20 für diese Anlagen weitergilt, sagt kein gelesener Text, „offen“ kann also bleiben, braucht aber den richtigen Grund.
- 2 | `AustrianLawLean/Bauordnung/EinfriedungPhotovoltaikMonoton.lean`, Befund „Photovoltaik“ und `pv_ohne_groessenabhaengigkeit`; `AustrianLawLean/Bauordnung.lean`, Befund zu `pv_8kw_dach` und dessen Docstring | „in Kärnten ist sie außerhalb der Schutzzone immer mitteilungspflichtig“ und „in der Steiermark und in Kärnten mitteilungspflichtig“ stehen ohne Datum und gelten ab 1. Jänner 2027 nicht mehr. Der Satz im Kopf von `Bauordnung.lean` erreicht diese Stellen nicht, das Monotonie-Modul hat gar keinen Hinweis. Vorschlag: an beiden Stellen „bis 31. Dezember 2026“.

## Klasse 3 (Text nicht gedeckt, Regel des Projekts)

- 3 | `AustrianLawLean/Fragen/Bauen.lean`, `photovoltaik_kaernten_2027` | „2026 reichte die Mitteilung“ ohne Bedingung; bewiesen ist es für `Lage.hausgarten`. In der Schutzzone gibt `verfahren` `none`. Vorschlag: „außerhalb von Schutzzone und geschütztem Ortsbild“ in die Frage.
- 3 | `AustrianLawLean/Fragen/FischereiVertiefung.lean`, `frage_kaernten_abgabe_2027` | Antwort beginnt nicht mit Ja, Nein oder „Das ist offen“ (PAKET.md, Abschnitt 6). „um 4 Euro mehr als 2026“ steht nicht im Satz. Vorschlag: Frage „Kostet die Abgabe 2027 noch 43 Euro?“, Antwort „Nein, 47 Euro“, und `jahresabgabeCent 2026 = some 4300` in den Satz.
- 3 | `AustrianLawLean/Aenderungen.lean`, `stand/` | AGENTS.md (Quelle A) verlangt für eine Aktualisierung einen Änderungstest in `Aenderungen.lean` und die Pflege des Stands. Beides fehlt; die Vorher-Nachher-Sätze stehen nur in den Modulen. Die angekündigten Fassungen (K-BO §§ 2, 7, K-AG § 5, K-FV 2027) sind in `stand/` nicht vermerkt.
- 3 | `site/module.md` | Die neu erzeugten Zeilen zu Q und F liegen nur im Arbeitsverzeichnis, nicht im Commit.

## Klasse 4 (Prosa)

- 4 | Q Kopf, „Neu ab 1. Jänner 2027“ | Zum EABG lässt sich mehr sagen als „nicht modelliert“: Eine Dachanlage auf dem Haus ist eine Energieanlage (§ 5 Z 8), aber nicht gebäudeintegriert (§ 5 Z 9a); maßgeblich sind § 13 Abs 4 und 6 mit Anhang 1. Außerdem nannte Z 20 bisher auch Stromspeicher, die ebenfalls entfallen.
- 4 | `AustrianLawLean/KtnJG/Abschuss.lean`, „Nicht modelliert“ | Die Aufzählung zu LGBl. Nr. 73/2026 lässt das Rackelhuhn (§ 6 Abs 3) weg.
- 4 | F, „Die Abgabensätze“ | Die K-FV 2027 ist nicht befristet. `none` ab 2028 ist vorsichtig und wie bisher gehandhabt; der Text sollte sagen, dass sie weitergilt, bis neu verordnet wird.
- 4 | `AustrianLawLean/Fragen/AufzuegeKaernten.lean`, `frage_notfallverfahren` | Keine Anrede mit „Sie“.
- 4 | `site/bauen-kaernten-diagramm.md` | „Stand 30. Dezember 2026“, der neue Absatz stammt vom 31. Dezember.

## Geprüft ohne Fund

- „Keine Wirkung“: Die K-ROG-Stellen der Bibliothek (§§ 13, 29, 35, § 27 Abs 2) sind von Art I nicht geändert. Die K-NSG-Module (§§ 14, 15, 23 bis 28, 32a, 50a bis 50d) sind von Art VI nicht berührt. Zum K-ElWOG (Art V) gibt es kein Modul.
- LGBl. Nr. 73/2026: §§ 6 und 11 der Durchführungsverordnung sind in `KtnJG` nicht nachgebaut; die Modulköpfe weisen das aus.
- K-AG: Treppenschrägaufzüge nach § 1 Abs 4 (nur § 5 Abs 1) sind von der Ergänzung nicht erfasst.
- Rechtsprechung nicht neu abgefragt: für Texte, die erst am 1. Jänner 2027 gelten, vertretbar. Die Abfragen der Modulköpfe wurden hier nicht wiederholt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (§ 63 EABG) | Am RIS-Text geprüft (`NOR40278922`). Kopf von `KBO/Querschnitt.lean` und „Nicht modelliert“ nennen § 63 Abs 1; das Bild hat für die Zeit ab 2027 einen eigenen Kasten mit dem Hinweis für schon Gemeldetes; die Seite zum Bild auch. Das Ergebnis bleibt offen. |
| 2 (Kärnten „immer mitteilungspflichtig“) | Datum in `Bauordnung.lean` und `Bauordnung/EinfriedungPhotovoltaikMonoton.lean` ergänzt. |
| 3 (Schutzzone) | In der Frage ergänzt. |
| 4 (Frage zur Abgabe) | Umgestellt, beginnt mit „Nein“, der Wert 2026 steht im Satz. |
| 5 (Änderungstest, Stand) | Sätze in `Aenderungen.lean`; Notiz am Stand der K-FV 2024. |
| 6 (Modultabelle) | Neu erzeugt und eingecheckt. |
| 7 (Stromspeicher) | Im Kopf ergänzt; Anhang 1 EABG nicht gelesen, die Antwort bleibt offen. |
| 8 (Rackelhuhn) | Ergänzt. |
| 9 (K-FV 2027 unbefristet) | Im Kopf gesagt. |
| 10 (Anrede, Stand der Seite) | Geändert. |
