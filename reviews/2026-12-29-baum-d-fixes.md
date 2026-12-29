# Nacharbeit zum Review Thema D „Ende der Arbeit“ (29. 12. 2026)

Zu `reviews/2026-12-29-baum-d-review.md`. Jeder Punkt wurde am Normtext nachgeprüft. **Widerspruch: keiner.** Bei K1-11 ist die Korrektur genauer als der Vorschlag
(§ 15 Abs 3, § 29 Abs 3 GlBG: nach der Zustellung mindestens drei Monate, bei ursprünglich kürzerer Frist nur diese).

## Modelländerungen
- `MSchG.Mutterschutz`: neu `aufloesung` (Probezeit: kein Sonderschutz) mit `probezeit_kein_sonderschutz`, neu `anfechtbarFrei` (§ 10 Abs 8) mit `freie_beispiele`. Nur ergänzt; bisherige Definitionen unverändert.
- `AlVG.Arbeitslosigkeit`: Parameter in `nachBezug`, `nachBezugBesonders` heißt `bezugstageBeiAufnahme`; neuer Satz `aufnahme_vor_365_nicht`. Verwender: nur `DiagrammArbeitslosengeld`.
- K1-9 (Konzernwechsel): das Modell hatte die Bedingung schon, falsch war nur der Baum.
- Kein Modul unter `Pruefungen/` hängt daran.

## K1
| Punkt | Geändert |
|---|---|
| 1 | „ab 16 Jahren“. |
| 2 | Kasten: 1 Woche ab Verständigung, klagen „sicher binnen 2 Wochen ab Zugang“; Beispiel mit früher Verständigung in `widerspruch_sicherer_tag`. |
| 3 | Frage Probezeit vorne; Kasten nennt 14 Tage (6 Monate Schadenersatz). Modell ergänzt. RIS: RS0052728 (mit Beisatz 9 ObA 4/05m). |
| 4 | Frage „freie Dienstnehmerin“, Kasten 2 Wochen ab Ausspruch. Modell ergänzt. |
| 5 | Frage nur noch nach Kündigung **nach** der Fehlgeburt. |
| 6 | Alle Zeitfragen bei Schwangerschaft, Karenz, Teilzeit messen am Zugang der Kündigung. |
| 7 | Heer/Zivildienst: „Ende höchstens 1 Monat her (unter 2 Monaten halbe Dauer)“. |
| 8 | Eigene Frage „sicher Mitglied“; Ersatzmitglied und Wahlwerber „Offen“ mit Bedingungen und 2 Wochen. |
| 9 | Frage nach Konzernwechsel. |
| 10 | „Befristung nicht verlängert“ in beiden ersten Fragen, Frist ab Ende. |
| 11 | Seitentext neu (Kommission; bei §§ 17 ff auch Verlangen der Anwaltschaft; Beratung hemmt nichts; Restfrist). |
| 12 | Neue Frage „arbeiten Sie sicher nirgends mehr“, Kasten „Offen“ zum laufenden geringfügigen Job. |
| 13 | Fragen verlangen „erst nach 365 Tagen **begonnen**“ (ebenso 52 Wochen Krankheit). |
| 14 | Erste Frage Beschwerdevorentscheidung, Kasten Vorlageantrag 2 Wochen. |

## K2
| Punkt | Geändert |
|---|---|
| 1 | Folgefristen und „schon lange her: zur AK“ im Kasten. |
| 2 | Reha-Begleitung in der Frage, Modultabelle berichtigt. |
| 3 | Frage „stellen selbst ein, ganzer Betrieb“; „Im Zweifel trotzdem binnen 2 Wochen klagen“. |
| 4 | „schriftlich verlangen“ in Kästen, AVRAG-Kommentaren und Fristenzeile (Prüfsumme neu). |
| 5 | `m-meld` unterscheidet, ob die fünf Arbeitstage vorbei sind. |
| 6 | 2 Wochen im Kasten. |
| 7 | Frage nennt Unfallversicherung; Behindertenpass zählt nicht. |
| 8 | „Klage binnen 14 Tagen“. |
| 9 | „Das AMS entscheidet“, Vorschuss genannt (auch auf der Seite). |
| 10 | Behindertenpass in der Frage. |
| 11 | Wiedereinsetzung binnen 2 Wochen im Kasten. |
| 12 | Anfechtung, Arbeitslosengeld, Sperre, Diskriminierung: Sätze werten die Bäume aus (`zwei_wochen_wie_modell`, `ohne_br_wie_modell`, `nicht_sozialwidrig_wie_modell`, `andere_wie_modell`, `zuverdienst_wie_modell`, `neben_wie_modell`, `gleich_wie_modell`, `behinderung_wie_modell`, `vorlage_wie_modell`, `behindert_wie_modell`); `kurz_wie_modell` entfernt. „Was bewiesen ist“ auf den Seiten zurückgenommen, wo nur Modell oder Beispiel geprüft ist. |

## K3
| Punkt | Geändert |
|---|---|
| 1 | „§ 34“ aus dem Kasten. |
| 2 | „zum Beispiel“. |
| 3 | Aus-, Fort- und Weiterbildung ergänzt, Teilzeit eingeschränkt. |
| 4 | Hinweis auf der Seite Kündigungsschutz (Wirkung des Antrags, § 14 Abs 2). |
| 5 | Höhere Stufen: „Sind es mehr Jahre? Dann länger.“ |
| 6 | Weltanschauung ergänzt. |
| 7 | Fristbeginn in den Kästen. |
| 8 | „Kind bis 10“, Feiertag. |
| 9 | Frage nach „wichtigem Grund“ statt nach Zumutbarkeit der Stelle. |
| 10 | Hinweis zu befristeten Verträgen (§ 10a) auf der Seite. |
| 11 | BEinstG-Fristenzeile auf dieses Gesetz eingeschränkt (Prüfsumme neu). |

## Endkästen (Auftrag Punkt 5)
Durchgesehen: laufende Fristen (2 Wochen, 14 Tage, 5 Arbeitstage, 4 Wochen Bescheid) stehen jetzt in den Kästen. Zuletzt ergänzt: Sterbebegleitung „vorsorglich binnen 2 Wochen anfechten“.
Wegen der Breite (unter 800 pt) sind es im Kündigungsschutz jetzt sechs Bilder; `schutz_geteilt` zeigt, dass die Teilung kein Ergebnis ändert.

## Offene Zweifel
- Freie Dienstnehmerin: Die Bilder fragen zuerst nach der Probezeit; ob der Probezeit-Kasten (14 Tage) auch für freie Verträge passt, ist nicht geprüft.
- K3-4: Was die Rückwirkung des Antrags für eine schon ausgesprochene Kündigung bedeutet, ist nicht geklärt; die Seite sagt das.
- K1-3: Die Rechtsprechung betrifft die Probezeit allgemein; 8 ObA 124/04z nur teilweise gelesen.
- `dienst_wie_modell` und `karenz_wie_modell` prüfen Baumweg und Modell nebeneinander, nicht in einer Gleichung; Heer/Zivildienst nur mit Beispiel.

## Prüfungen
- Bau: alle geänderten Module samt Verwendern und Bild-Modulen, grün.
- `tools/dot_export.sh`, danach `--pruefen` grün; `stufenbau.svg` und `zpo-verweise.svg` (nur neu gerendert) zurückgesetzt. Alle Bilder unter 800 pt. Als PNG angesehen (graphviz, nicht der fertige Seitenbau im Browser): die Bilder zum Kündigungsschutz, Arbeitslosengeld 1 und 3, Anfechtung Weg, Betriebsrat, andere Gesetze, Frist 1, Sperre 2 und 3, Diskriminierung 1.
- `werk2/alle.sh`: 68 Prüfungen, alle 0 (Stellenprüfung 0 Fehler). `tools/zitate.py` über die geänderten Dateien OK, `module_erzeugen.py --pruefen` OK.
- `vorpruefung.py --gegen origin/main`: drei Hinweise, so gewollt: `ausnahmen_beispiele` gab es schon; `AngG.DiagrammKuendigungsfrist` und `GlBG.DiagrammDiskriminierung` stellen Fristen dar, die die Übersichtsseiten aus den Modellmodulen führen.
- Mutation (`-j 1`): `aufloesung`, `anfechtbarFrei` 16 von 16 getötet (im ersten Lauf 10; Sätze danach verschärft), `geringfuegigVereinbar` 32 von 32.
- Nicht gelaufen: Gate, Vollbau, fertiger Seitenbau mit Sichtprüfung im Browser, `check_snapshots.sh` (kein Modul unter `Pruefungen/` betroffen).

## Kontrolle vor dem PR (nach dem Einmischen von `main` 97e5789c7)
- Bilder und Seitentexte gegen das Review gelesen. Ergänzt: Die „unwirksam“-Kästen bei Karenz, Heer, Behinderung, Schwangerschaft und Fehlgeburt erreicht man auch mit „weiß nicht“; sie nennen jetzt für Unsichere auch die zwei Wochen. Der Kasten zur Sperre nach Selbstkündigung sagt jetzt, dass man einen möglichen guten Grund dem AMS nennt.
- Danach neu gebaut: geänderte Module und alle Bild-Module, ohne Fehler und Warnungen. `dot_export.sh --pruefen` OK, breitestes Bild 796 pt. `werk2/alle.sh`: 69 Prüfungen, alle 0. `vorpruefung.py`: dieselben drei Hinweise wie oben.
- Die Mutationsläufe stammen von vor dieser Kontrolle; geändert wurden seither nur Kastentexte.
