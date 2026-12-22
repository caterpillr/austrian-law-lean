# Maintainer-Review zu PR #1266: HOG, Verfahren und Beträge

Erledigung der Befunde aus `2026-12-22-hog-verfahren-review.md`. Jeder Befund wurde am Normtext geprüft; alle 13 tragen.
Keine Rechtsauskunft.

## Befunde

| Befund | Erledigung |
|---|---|
| K2-1 (‚nichts gefunden‘) | Suche mit 50 Treffern je Seite wiederholt: 14 Justiz-Texte. OGH 10 ObS 148/20t Rz 26 ist als beiläufig genannt; die VfGH-Texte (4, darunter G 209/2021 zu § 5 Abs 1 Satz 2 und 3) sind nachgetragen. Kopf, `Anspruch.lean`, `Rente.lean`, Stand und Berichte berichtigt. |
| K3-1 (§ 5 Abs 7 Stichtag) | `feststellung` hat den Antragstag als Eingabe; vor dem 15. 8. 2018 `nochKeineRegel` (Fassung `NOR40206248` ab diesem Tag). Grenztage in `abs7_grenze`. |
| K3-2 (Ende der Grundleistung) | Neue Eingabe `Grundlage` (`besteht`, `endetMit`, `unbekannt`) in `imBezug`; Ergebnis ist eine `Wertung`. `unbekannt_nie_ja`: unbekannt gibt nie `ja`. |
| K3-3 (Jahresfrist) | Am Wortlaut geklärt, Ergebnis angepasst (siehe unten). `offen` bleibt nur, wo § 33 Abs 2 AVG und Art 5 EuFrÜb auseinandergehen. |
| K3-4 (Test ‚nicht vor dem Anfall‘) | `nicht_vor_dem_anfall` (ja und offen), `abs3a_grenzen` mit spätem Anfall und Anfall im Kundmachungsjahr. `beginnAus` liefert einen Tag, wenn beide Enden gleich sind. |
| K3-5 (Stand) | `judikatur` um HOG §§ 5, 7, 8, 9, 19b, HOG §1 (VfGH) und ASVG § 101 ergänzt (`stand/ASVG-10008147.json`). |
| K4-1 (Satzname) | `anzeige_grenze_hog`. |
| K4-2 (frühere Fassung § 5 Abs 3, § 8) | Gelesen (`NOR40193694`, `NOR40193697`): statt ‚(§ 1034 ABGB)‘ der Sachwalter; sonst gleich. Einschränkung auf Sachverhalte ab 1. 7. 2018 gestrichen. |
| K4-3 (Angehöriger als Vertreter) | Docstring ergänzt. |
| K4-4 (Rentenkommission) | Lesart mit Gegenlesart, Satz `kommission_lesart`. |
| K4-5 (`rentenCent`) | Docstring und Kopf: nur eine einzelne Anpassung; Jahresbeträge ab 2019 gibt `betragCent`. Kein veröffentlichtes Ergebnis geändert, keine Zeile für CORRECTIONS.md. |
| K4-6 (Notiz im Stand) | berichtigt. |
| K4-7 (VfGH in `Anspruch.lean`) | berichtigt. |

## Zu K3-3

§ 360b Abs 1 ASVG schließt die §§ 32 und 33 AVG nicht aus; das Bundesamt führt nach Art I EGVG das AVG. Ist die Frist
verfahrensrechtlich, gilt § 33 Abs 2 AVG; ist sie materiellrechtlich, gilt nach VwGH 95/18/0786 Art 5 EuFrÜb
(`Grundlagen/Fristende.lean`, `endeAvgOderArt5`; Österreichs Erklärung nach Art 1 Abs 2 schließt nur Wahlen,
Volksabstimmungen und Volksbegehren aus). Beide verschieben den Jahrestag 1. 7. 2018 (Sonntag) auf den 2. 7. Auch ein Ende
am Vortag (Samstag, 30. 6.) rückte auf den 2. 7. Darum ist der 2. 7. 2018 jetzt `ja`. Ob HOG-Sachen Leistungssachen nach
§ 354 ASVG sind, muss dafür nicht entschieden werden. Die Lesart ohne Verschiebung bleibt als Gegenlesart im Kopf.
Gezählt wird bis zum Jahrestag (§ 32 Abs 2 AVG, Art 4 Abs 2 EuFrÜb); der Vortag als Ende entfällt, beim
Kundmachungsjahr ist damit bis 26. 2. 2024 rechtzeitig.

## Geänderte Signaturen

* `imBezug`: neue Eingabe `Grundlage`, Ergebnis `Wertung` statt `Bool`.
* `feststellung`: neue erste Eingabe Antragstag; neuer Ausgang `nochKeineRegel`.
* `jahresfristEnde`: Ergebnis nach `endeAvgOderArt5`.
* `anzeige_grenze` heißt `anzeige_grenze_hog`.

## Prüfungen

Geänderte Module und ihre Aufrufer mit `--wfail` gebaut; kein Gate, kein Vollbau. Grün: `check_sources.sh --ohne-tests`,
`hinweise.py --nur-fehler`, `stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`,
`module_erzeugen.py --pruefen`, `zitate.py` für die drei HOG-Module. `zitate_gate.py` meldet 4 Zitate in
`EKEG/Eigenkapitalersatz.lean` (nicht Teil dieser Änderung), nichts zum HOG.

## Mutation

`HOG/Verfahren.lean` (`tools/mutiere.py`, `-j 1`): 168 Mutanten, 137 gültig, 129 getötet, 8 überlebt, 31 ungültig. Alle
Überlebenden sind gleichwertig:

* Vertauschte Argumente bei `spaeterer`, `Wertung.und` und `Wertung.oder` (in `beginnAus`, `beginnAbs3a`, `ablehnung`,
  `herstellen`, `ersatz`) und `lt` statt `le` in `spaeterer`: Bei Gleichheit sind beide Tage derselbe.
* `fristbeginnNeueRechtslage` 30. 6. statt 1. 7. 2018 und `kundmachung2023` 25. statt 24. 2. 2023: Der Jahrestag ist dann ein
  Sonntag und rückt auf denselben Montag; kein Ergebnis ändert sich. Die Tage selbst stehen so im Gesetz bzw. BGBl.

`angehoeriger_ja_gdw` und `herstellung_ohne_ursache` werden von keinem Mutanten gebrochen; beide entfalten die Definition
bzw. halten nur den offenen Ausgang fest.

## Gate

Volles Gate am 22. 12. 2026 auf 98c3c082 (gemeinsam mit den PRs #1265, #1266 und #1267): alle Prüfungen grün, auch die Negativkontrollen.
