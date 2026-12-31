# Einarbeitung des Reviews zu Thema C, Teil 1 (29. 12. 2026)

Zu `reviews/2026-12-29-baum-c-review.md`. Jeder Punkt wurde am Normtext geprüft (RIS, Fassung 29. 12. 2026). **Alle 35 Punkte sind eingearbeitet, keiner ist abgelehnt.** Einige sind anders gelöst als vorgeschlagen; das steht beim Punkt.

## K1

| Punkt | Stand | Was geändert ist |
| --- | --- | --- |
| K1-1 Zweiwohnungshaus | erledigt | Modell: Vertragsdatum (§ 49d Abs 2 MRG), Zählregel (Geschäftsräume zählen ab 2002 mit, Dachbodenausbau nicht), alte Z 2 des Abs 4 → Teilanwendung. Fragen in allen Bildern mit „ab 2002“ und Zählregel; Miethöhe Bild 1 nennt „Vertrag vor 2002“ beim Teilbereich. |
| K1-2 Gemeinnützige | erledigt | Die Frage nach der gemeinnützigen Wohnung steht in allen Bildern vor der Ausnahmefrage (gemeinsamer Baustein, gleicher Wortlaut). Modell: gemeinnützig geht der Vollausnahme vor. Kein „Vollbereich“: `gilt .gemeinnuetzig` bleibt unbestimmt. |
| K1-3 kurze Befristung | erledigt | Berufliche Zweitwohnung bis sechs Monate steht in der Ausnahmefrage; Bild 2 fragt zuerst nach gemeinnützig („offen“). |
| K1-4 Verlängerung | erledigt | Neue Frage, ob auch die Verlängerung abgelaufen ist; neues Blatt „läuft“; Seitentext „Weiterwohnen“. |
| K1-5 Übergabsauftrag | erledigt | Bild 2 der Kündigung fragt zuerst danach. |
| K1-6 Fristende | erledigt | „Sicher vorbei?“ mit Wochenende, Feiertag und Reise; „weiß nicht“ führt zu den Einwendungen. |
| K1-7 Räumungsklage | erledigt | Zum Gerichtstermin gehen, ein Brief ersetzt ihn nicht (Kündigung und Befristung). |
| K1-8 Eigenbedarf, Hälfte | erledigt | Frage nur noch nach dem bloßen Miteigentümer mit weniger als der Hälfte, Kasten „Offen“. |
| K1-9 Ersatz | erledigt | „Ersatzangebot oder Vorbehalt“, nur „sicher nein“ führt zum ungünstigen Ast für den Vermieter; Eltern: „offen“, außer der Vertrag nennt den Grund. |
| K1-10 sechs Monate | erledigt | „… oder nachdem der Vertrag unbefristet wurde“. |
| K1-11 Seite Miethöhe | erledigt | Absatz „Zu viel bezahlt“ neu (drei Jahre bei Stelle oder Gericht, Brief reicht nicht, bis zu drei bzw. zehn Jahre). |
| K1-12 Finanzierungsbeitrag | erledigt | Ablöse Bild 2 fragt zuerst danach. |

## K2

| Punkt | Stand | Was geändert ist |
| --- | --- | --- |
| 1 Richtung „weiß nicht“ | erledigt | Neue Pfeile „sicher nein“ / „ja oder weiß nicht“ bei Ausnahme, gemeinnützig, Verlängerung, freier Miete, Ersatz, Erwerb, Finanzierungsbeitrag. |
| 2 Ladung | erledigt | Kasten und Seite. |
| 3 versäumt | erledigt | Einwendungen und Wiedereinsetzung. |
| 4 Nachzahlen | erledigt | Beweislast, Beschluss bei strittigem Betrag. |
| 5 Mitbewohner | erledigt | „wenn Sie nichts dagegen tun, obwohl Sie könnten“. |
| 6 kein festes Ende | erledigt | Eigene Frage und eigener Kasten. |
| 7 Unternehmer | erledigt | Keine Zahl genannt: „bei mehreren Wohnungen kann er einer sein“. |
| 8 freie Miete | erledigt | Um-, Auf-, Ein-, Zubau; sechs Monate bei 130 m²; 25 % bei Befristung. |
| 9 Kategorie D | erledigt | „weiß nicht“ → offen; Meldung und drei Monate. |
| 10 Sperre | erledigt | Frage „Waren Sie schon Mieter?“, Erbgang genannt. |
| 11 § 35 nach Urteil | erledigt | „Beantragen Sie den Aufschub trotzdem“. |
| 12 Makler | erledigt | Satz im Kasten „gilt nicht“. |
| 13 ohne Gegenleistung | erledigt | Kasten nennt „Bearbeitungsgebühr“. |
| 14 Fristenseite | erledigt | `site/beitraege/fristen/MRG.md`, `Alltagsfristen/MRG.lean`, `verify/beitraege/fristen/MRG.json`; die Zeile zu § 16 nennt das Befristungsende. |
| 15 „Was bewiesen ist“ | erledigt | Die Absätze der Seiten sind enger gefasst. |

## K3

1 (Strafbar), 2 (§ 33a), 3 (Amtstag), 4 (Mahnung umformuliert), 5 (weitere Gründe), 6 („frühestens zum ersten erlaubten Termin“), 7 (Zitate in `Mietvertrag.lean` getrennt), 8 (Bilder schmäler): erledigt.

## Weitere Funde beim Durchgehen der Endkästen

* Befristung Bild 3 fragte nicht, ob das Mietrechtsgesetz gilt: In einer Ausnahme hätte „Sie müssen nicht räumen“ erscheinen können. Die Frage lautet jetzt „Gilt das Mietrechtsgesetz, und ist die Befristung sicher wirksam?“.
* Befristung Bild 2, Kasten „zu kurz“: nennt jetzt, dass das nicht in Ausnahmen vom Mietrecht gilt (wer direkt Bild 2 liest, hat die Ausnahmefrage aus Bild 1 nicht gesehen).
* Eigener Fehler beim Einarbeiten: Das Zitat aus § 20 WGG war umgestellt; `tools/zitate.py` hat es gefunden, es ist korrigiert.

## Bilder

Alle Fragen und Kästen sind auf etwa 30 Zeichen je Zeile umbrochen (Schriftgröße gleich). Vier Bilder sind zusätzlich geteilt: Ablöse 1 / 1b, Miethöhe 2 / 2b, Befristung 3 / 3b und 4 / 4b. Je ein Satz (`…_geteilt`) zeigt, dass die Teilung kein Ergebnis ändert. Breite jetzt 489 bis 1007 pt (vorher bis über 1500). Am breitesten bleiben Befristung Bild 2 (1007 pt) und Zeit zum Ausziehen (937 pt). Auf dem Handy muss man auch diese noch vergrößern.

## Änderungen am Modell und ihre Folgen

`MRG/Anwendungsbereich.lean`: neue Felder `geschaeftsraeume`, `vertragsschluss` (Vorgabe 1. 1. 2010), Funktionen `nachNovelle2001`, `zweiwohnungshausAlt`; Reihenfolge in `bereich`: gemeinnützig vor Vollausnahme.

Ergebnisse, die sich ändern:

* Zweiwohnungshaus mit Vertrag bis 31. 12. 2001: Teilanwendung statt Vollausnahme. `Pruefungen/Mietvertragscheck.lean` gibt dafür das Datum des Vertrags (`abschluss`) weiter.
* `EO/Mietzins382k.lean` (Datei unverändert): Bei solchen Objekten mit Neubau und altem Vertrag kann nach der Rechtsprechungsansicht jetzt „besteht“ herauskommen. Die Beispiele dort haben die Vorgabe 2010 und sind unverändert.
* Gemeinnützige Objekte, auf die auch eine Ausnahme passt: „gemeinnützig“ statt „Vollausnahme“.
* `Pruefungen/Mietzins.lean` bekommt den Bereich als Eingabe und ist unverändert.

`stand/MRG-10002531.json`: Die Altfassung `NOR12037203` ist als historisch eingetragen.

## Gelesen

Im Volltext: 8 Ob 207/02b, 7 Ob 603/85, 5 Ob 188/19m, 1 Ob 688/85, 6 Ob 178/97p, 6 Ob 9/02w, 1 Ob 17/98a; 5 Ob 211/22y (möglicherweise gekürzt nach Rz 24); 6 Ob 542/91 nur in den einschlägigen Teilen. Nicht gelesen: 4 Ob 535/83, 5 Ob 570/80 (deshalb keine Zahl zum Unternehmer), 3 Ob 22/84, 8 Ob 79/22h erneut.

## Offene Zweifel

* Fruchtnießer: gestützt auf das „Nutzungsberechtigte“ in 7 Ob 603/85; der Kasten bleibt „Offen“.
* Die Zweifel (a) bis (c) des Reviews bleiben offen und im Bild als „offen“ gezeigt.
* Fristenzeile zu § 27: Die Hemmung während eines Verfahrens über die Mietzinshöhe rechnet das Modell nicht; die Zeile sagt „meist verjährt“.

## Prüfungen

Alles nach der letzten Änderung:

* Bau der geänderten Module, ihrer Verwender und der Bild-Module: erfolgreich. `tools/dot_export.sh --pruefen`: stimmt.
* 68 Prüfungen ohne Lean (Seitenbau mit `--check-only`, `check_sources.sh`, `verify/test_*.py`, Zitate-, Hash-, Modul-Prüfung, `stellen.py`): alle mit Status 0 (`stellen.py`: 0 Fehler, 204 Warnungen).
* `tools/zitate.py`: in `Anwendungsbereich.lean` bleiben 5 Zitate aus der Rechtsprechung nicht auffindbar; alle stehen so schon auf `origin/main`. Die anderen geänderten Dateien: OK.
* `tools/vorpruefung.py --gegen origin/main`: 9 Hinweise. „uebersicht“: Module mit Fristen ohne Verweis von einer Übersichtsseite (die Bild-Module und MRG-Modelle; die Fristen selbst stehen in `site/fristen.md` bzw. im neuen Beitrag). „satzname“: gleiche Satznamen in anderen Namensräumen.
* Mutation (`-j 1`):
  * `Anwendungsbereich.lean` (geänderte Definitionen): 76 von 76 gültigen getötet, nach dem Zusatzsatz `beispiel_stichtage`.
  * `Alltagsfristen/MRG.lean`: 2 von 2.
  * Bild-Module, voller Lauf: Kündigung 86 von 159, Befristung 96 von 107, Miethöhe 41 von 76, Ablöse 35 von 36 getötet. Die Überlebenden sind fast alle vertauschte Verweis-Links (Ziel in der Moduldoku). Für die inhaltlichen Lücken (Pfeilbeschriftungen, Fragenwortlaut, vier Randfälle) kamen Sätze dazu; gezielt nachgeprüft: `nurJa`/`sicherNein` 17 von 17, `abDatum`/`altBaum` und `rechtzeitig` ohne Überlebende. Bewusst offen: die Links, `modellBedarf` 9 → 8 (gleichwertig), `blattAus` für Fälle, die eine gemietete Wohnung nicht erreicht, `basis` (gleichwertig).
  * Die Sätze des vollen Laufs kamen vor den Zusatzsätzen; der volle Lauf wurde danach nicht wiederholt.

## Nicht gelaufen

Kein Gate, kein Vollbau, kein npm-Bau, keine Ansicht der gerenderten Website, kein Push, kein PR. `origin/main` hat seit dem Einmischen neue Commits (ASVG, Pakete 14 und 15); sie sind nicht eingemischt.

## Kontrolle vor dem PR
* Alle Bilder, Seitentexte und die Änderung in `MRG/Anwendungsbereich.lean` gegen das Review gelesen; keine weitere Korrektur nötig.
* `origin/main` (999af30f9, ASVG Pakete 14 und 15, Bäume zur Sozialversicherung) eingemischt; Konflikte nur in `site/diagramme.md` und `site/suche.json`, beide Seiten behalten.
* Danach neu gelaufen: Bau aller Bild-Module und der direkten Verwender der geänderten MRG-Module (ohne `Fragen.lean` und `Aenderungen.lean`), 68 von 68 Prüfungen, `dot_export.sh --pruefen`, `vorpruefung.py` (zu MRG dieselben 9 Hinweise und Hinweise zu ASVG aus `main`). Keine neue Mutation.
