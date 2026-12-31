# Nacharbeit zum Review ASVG Paket 26 und 27

Stand 30. Dezember 2026. Inoffiziell, keine Rechtsauskunft. Alle 9 Funde bearbeitet, keiner abgelehnt.

| Fund | Erledigung |
| --- | --- |
| K2-1 | `zurueckerworben` hat eine dreiwertige Eingabe `Zahlstand` (nichts, teilweise, vollständig); teilweise ergibt `offen`. |
| K3-1 | 484/1984 Abs 5 und 14 gerechnet (`beginnAlt`). |
| K3-2 | 294/1990 Abs 9 (`beitragsgrundlage294`, Beträge als Eingabe) und Abs 10 (`beginn294`). Der Text sagt nur „ab 1. Juli 1990“ und nichts zu späten Anträgen: nach dem 1. Juli 1990 `offen`. |
| K3-3 | 684/1978 Abs 7 und 9, 609/1987 Abs 10, 642/1989 Abs 7 und 11 sowie zusätzlich Abs 6 gerechnet. Die gleich gelagerten Stellen nennen jetzt die Folge und warum nicht gerechnet wird. |
| K3-4 | Ursache in `tools/stellen.py` behoben (Test 7b in `verify/test_stellen.py`), Bilanz im ersten Bericht berichtigt. |
| K3-5 | Siehe unten. |
| K4-1 bis K4-3 | Texte wie vorgeschlagen. |

Gemeinsamer Baustein: `fristBeginn`; `beginn`, `beginn502` und `beginnAlt` verwenden ihn.

## Überlebende Mutanten

Der erste Lauf hatte zehn: `offenBis502` viermal (Monat ±1, Tag ±1), `beginn502` zweimal (Monat 13, Tag 32), `integritaetAltfall`,
`rueckerwerbMoeglich`, `zurueckerworben` und `fortbestand` (je vertauschte Argumente). Neuer Lauf (vor Ergänzung eines Beispiels):

| Datei (`AustrianLawLean/ASVG/`), Zeile, Mutant | Grund |
| --- | --- |
| `NachtraegeNovellen.lean:402`, `offenBis502` Monat oder Tag −1 | gleichwertig: der 31. Dezember wird vorher als rechtzeitig erkannt, die frühere Grenze wirkt nie |
| `NachtraegeNovellen.lean:402`, `offenBis502` Monat 13 oder Tag 32 | gleichwertig: dazwischen liegt kein Kalendertag |
| `NachtraegeNovellen.lean:423`, `beginn502` Monat 13 oder Tag 32 | ebenso |
| `NachtraegeNovellen.lean:564`, `integritaetAltfall` | gleichwertig: „und“ ist vertauschbar |
| `RueckerwerbErstattung17.lean:150`, `rueckerwerbMoeglich` | gleichwertig: „oder“ ist vertauschbar |
| `GeringfuegigFortbestand704.lean:192`, `fortbestand` | gleichwertig: „und“ ist vertauschbar |
| `NachtraegeNovellen.lean:492`, `fristEndeAlt` 1. Jänner 1989 | **nicht** gleichwertig; durch das Beispiel `beginnAlt .a1987abs10 .ja ⟨1989, 1, 1⟩ = .offen` getötet |

Zahlen: `NachtraegeNovellen` 264 gültig, 256 getötet; `RueckerwerbErstattung17` 24/23; `GeringfuegigFortbestand704` 36/35.

## Prüfungen

Bau der geänderten Module und der Importeure mit `--wfail`; `stellen.py` (0 Fehler) und `--streng` für die drei Module (0 Fehler);
`check_sources.sh` mit Exitcode 0; `zitate_gate`, `kernlogik`, `hash_gate`, `test_stellen`, `test_ris`, `test_gesetze`,
`test_rechtsprechung`, alle Übersichtstests und `hinweise.py` grün. Die Vorprüfung meldet weiter den Hinweis zu `fristEnde`
(abgelaufene Fristen, keine Übersichtsseite).

## Offen und nicht geprüft

- Zweiter § 828 (`NOR40281494`) nicht zugeordnet, siehe erster Bericht.
- Alte Antragsrechte ohne Endfrist, die nur begründet sind (184/1963, 320/1963, 67/1967, 17/1969 Abs 9, 9. Novelle Abs 16 und 26,
  6/1968, 446/1969, 385/1970, 31/1973 Art. XI, 775/1974, 32. Novelle Abs 15, 684/1978 Art. XXI). Gesucht nur nach den im Modulkopf
  genannten Formeln.
- 642/1989 Abs 7 nennt für die Erhöhung „ab 1. Jänner 1989“, die Nachbarabsätze 1990. So übernommen; gegen die Kundmachung nicht
  geprüft.
- Kein Gate, kein Vollbau, keine Linkprüfung. Rechtsprechung nicht neu abgefragt.

## Endkontrolle

Die Nacharbeit ganz gelesen. Am Normtext verglichen: 484/1984 Abs 5 und 14, 684/1978 Abs 7 und 9, 609/1987 Abs 10, 642/1989 Abs 6, 7 und 11,
294/1990 Abs 9 und 10, 17/1969 Abs 15 und § 213a Abs 1 ASVG; Fristen und Beginn stimmen. Geändert: Kleinschreibung in einer Begründung und
der erste Satz des Befunds zur Berufskrankheit (die Krankheit wurde in die Liste aufgenommen, nicht der einzelne Fall anerkannt).
Nicht nachgelesen: die Übergangsabsätze zur Anerkennung vor 1977 und die Gründe der übrigen nicht gerechneten Dokumente (dazu das Review).

## Gate

Volles Gate am 30. Dezember 2026 auf `acb031552`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
