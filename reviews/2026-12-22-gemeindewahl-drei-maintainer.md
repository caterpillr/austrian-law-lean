# PR #1265: Erledigung der Befunde durch die Maintainer

Zum Review `2026-12-22-gemeindewahl-drei-review.md` (K1 0, K2 2, K3 3, K4 6). Alle Befunde am RIS-Normtext (Fassung
18. 12. 2026) und an den genannten Entscheidungen nachgeprüft; alle tragen.

| Befund | Erledigung |
|---|---|
| K2-1 | Beide Aussagen berichtigt (`BgldGWO/Wahlrecht`): B 123/08 erging zur geltenden Fassung des § 17 (seit 24. 6. 2002), B 2515/97 hielt die Zweierregel (zur früheren Fassung) für unbedenklich. Die Formel vom ‚Anknüpfungspunkt von Lebensbeziehungen‘ und die Spannung dazu stehen im Kopf. Entscheidung: **bei einem Lebensbereich weiter `nein`**. B 123/08 gibt die Zweierbedingung selbst wieder und beanstandet nur, dass die Behörde den einzigen Mittelpunkt suchte; die Zahl stand nicht in Frage. § 17 ist eine Verfassungsbestimmung. B 1904/07 und B 2003/07 heben wegen mangelnder Begründung auf und entscheiden die Zahl nicht. |
| K2-2 | `einbringung` rechnet beide Enden: vor dem 58. Tag `rechtzeitig`, am 58. Tag Uhrzeit offen, danach bis zum nach § 106 Abs 1 verschobenen Tag `verschiebungOffen`, danach `verspaetet`. Beide Lesarten stehen im Kopf; Grenzen beidseitig belegt (25. bis 31. 3. 2027 und 14. bis 16. 1. 2027). Die Frage zum Ostermontag antwortet jetzt mit ‚Offen‘ und nennt den sicheren Tag, der Befund auf der Webseite ist nachgezogen. |
| K3-1 | WII1/2025 im Volltext gelesen und angeführt, die vier übrigen eingeordnet (Leitsatz und Normen). Zusätzlich für die Steiermark und das Burgenland alle Bezeichnungen abgefragt: Die Aussage ‚zur Steiermark keine Treffer‘ war falsch; unter ‚GdWO Stmk‘ gibt es 14 Treffer beim VfGH und drei beim VwGH, darunter WI10/2020 und WI12/2020 zur Ordnung 2009 (beide nicht zu den modellierten §§). Beim Burgenland sind die Zahlen und der Lesestand neu angegeben. |
| K3-2 | Je Modul `giltAb` aus den Fassungsdaten des RIS und den Inkrafttretensbestimmungen: Salzburg 1. 12. 2023 (§ 122 Abs 4), Steiermark 30. 1. 2024 (§ 99a Abs 6), Burgenland 19. 2. 2025 (§ 110 Abs 13). Wahltage davor: `offen` bzw. `Einbringung.vorGiltAb`; beide Seiten jeder Grenze belegt. Der Vorbehalt für schon ausgeschriebene Wahlen (Sbg § 121 Abs 14, Stmk § 98 Abs 2) und Bgld § 110 Abs 3 sind genannt. |
| K3-3 | Beispiele ergänzt: Unionsbürgerin mit Eintragung (Gemeinderat ja, Bürgermeister nein), Grenze zum 18. Lebensjahr im Burgenland, Drittstaatsangehörige in allen drei Ländern. |
| K4-1 | 13 mehrfach vergebene Satznamen mit `sbg_`, `bgld_`, `stmk_` bzw. `gemeindewahl_` versehen. |
| K4-2 | Normbezeichnungen in ‚…‘. |
| K4-3 | Steiermark: Wahl des Bürgermeisters durch den Gemeinderat genannt (§ 23 Abs 1 GemO 1967). |
| K4-4 | Burgenland: Mängelbehebung bis zum 44. Tag (§ 41 Abs 1) unter ‚Nicht modelliert‘ genannt. |
| K4-5 | `frist_werktag_unverschoben` gestrichen; `bgld_frist_werktag` bleibt. |
| K4-6 | Gliederungsdateien und Listeneinträge für `Bgld. GWO 1992`, `Sbg. GWO 1998` und `Stmk. GWO 2009` ergänzt. |

Neu im Rechtsstand (`stand/`): Bgld §§ 41, 110; Sbg §§ 121, 122; Stmk §§ 98, 99, 99a; StGO 1967 § 23.

## Offen

* Salzburg, Wahlalter am Tag nach der Wahl: Die Frage antwortet ‚Ja‘ nach der Lesart des Moduls mit genannter Gegenlesart. Das
  Review hat das als vertretbar beurteilt; eine Umstellung auf `offen` wäre eine eigene Entscheidung.
* Wahlen mit Ausschreibung vor und Wahltag nach dem Inkrafttreten prüft das Modell nicht gesondert; es stellt
  auf den Wahltag ab (Lesart im Kopf).

## Prüfungen

Nur die geänderten Module samt `Fragen/Gemeindewahl` mit `--wfail` gebaut; kein Gate, kein Vollbau.
`check_sources.sh --ohne-tests`, `zitate.py` (die acht Gemeindewahl-Dateien), `hinweise.py --nur-fehler`, `stellen.py --streng`,
`kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`: in Ordnung. `zitate_gate.py` endet mit Fehler wegen Zitaten in
sechs Dateien, die dieser Stand gegenüber `main` nicht ändert (BRPG, EKEG, Faelle/Fachhochschulstudium, HbG, HeimarbG);
die Gemeindewahl-Module sind nicht darunter.

Mutation der neuen und geänderten Definitionen (`-j 1`): Fünf Überlebende mit neuen Grenzbeispielen getötet (Alter 16 in der
Burgenländer und steirischen Wahlberechtigung, Alter 18 in der steirischen Wählbarkeit, Stichtag am Tag der Ausschreibung). Ein
Überlebender bleibt und ist gleichwertig: Der Karfreitag-Schalter in `fristEnde` wirkt bei § 126 Abs 2 ZPO nicht, weil dort der
Karfreitag ohnehin frei ist.

## Gate

Volles Gate am 22. 12. 2026 auf 98c3c082 (gemeinsam mit den PRs #1265, #1266 und #1267): alle Prüfungen grün, auch die Negativkontrollen.
