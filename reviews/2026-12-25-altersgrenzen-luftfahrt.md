# Paket: Altersgrenzen, Fliegen und Drohnen (25. Dezember 2026)

Kleine Ergänzung der Übersichtsseite „Altersgrenzen“. Durchgesehen von der Hauptsitzung (kein eigener Review-Agent).

## Neu

* Modul `ZLPV/Mindestalter.lean`: § 3 ZLPV 2006, § 31 LFG, Alterswerte aus Teil-FCL, -SFCL, -BFCL und Art 9 der Durchführungsverordnung
  (EU) 2019/947. Neues Gesetzesverzeichnis (Sachgebiet in `site/build.py`, Stand `stand/ZLPV-20004772.json`; § 31 LFG in `stand/LFG-10011306.json`).
* Seite: acht Zeilen (14, 15, 16, 16, 17, 18, 18, 21), zwei Punkte unter ‚Was Sie außerdem wissen sollten‘.
* Bindung in `Altersgrenzen/Uebersicht.lean` (`istFlug`, `flug_ab`, `wirkt_ab`), Seitentest mit den neuen Zeilen und CELEX-Nummern.
* Frage zum Fernpiloten mit 15 und 16 (`frage_fernpilot_15_16`); die Frage zum 17-jährigen Betreiber verweist darauf.

## Geänderte veröffentlichte Ergebnisse

| Modul/Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| Fragen/Drohnen, `frage_betreiber_17` (nur Text) | Fliegen mit einer fremd registrierten Drohne ‚nicht modelliert‘ | dem Alter nach erlaubt, Verweis auf die neue Frage | Art 9 Abs 1 DVO (EU) 2019/947 |
| Seite Altersgrenzen | 67 Zeilen | 75 Zeilen | siehe oben |

## Belege je Funktion

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `zlpvMindestalter` | § 3 Abs 1 ZLPV (`NOR40180637`) | „Es müssen vollendet haben“ (14, 15, 16, 17, 18, 21) |
| `ausbildungDarfBeginnen` | § 3 Abs 3 ZLPV | „im Einzelfall absehen kann“ |
| `imRahmenLFG`, `einverstaendnisGenuegt` | § 31 LFG (`NOR40151576`) | „mindestens 15 und höchstens 21 Jahre“, „Einverständnis ihres gesetzlichen Vertreters“ |
| `euMindestalter` | FCL.020 b, .100, .200, .300, .500; SFCL.120, .125 b; BFCL.120, .125 b | ‚mindestens … Jahre alt‘ |
| `ballonAusgenommen` | Anhang I Nr 1 lit h VO (EU) 2018/1139 | ‚höchstens 1 200 m3 … und 400 m3‘ |
| `fernpilotMindestalter` | Art 9 Abs 1 bis 3 DVO (EU) 2019/947 | ‚Mindestalter von 16 Jahren‘, ‚Kein Mindestalter gilt‘ |

Die Alterszahlen des Unionsrechts sind an den konsolidierten Fassungen von EUR-Lex nachgelesen (1178/2011 Stand 30. April 2026, 2018/1976 und
2018/395 Stand 15. November 2021, 2019/947 Stand 1. Mai 2025, 2018/1139 Stand 2. August 2026). Die Stammfassung von Teil-FCL ist überholt:
Segelflug und Ballon stehen nicht mehr in FCL.020 und FCL.200.

## Spannung

§ 3 ZLPV (Freiballonfahrer 17) und BFCL.120 (16): Art ‚Unionsrecht‘. Lesart: 17 nur für die vom Unionsrecht ausgenommenen Ballone.

## Annahmen und offene Punkte

* Österreich hat das Drohnenalter nach der Suche (LFG § 24j, Bundesrecht nach ‚Fernpiloten‘) nicht gesenkt; Genehmigungen von
  Flugmodell-Vereinen (Art 9 Abs 5) sind nicht geprüft.
* Welche Segel- und Ultraleichtflugzeuge unter Anhang I fallen (Gewichtsgrenzen) und ob die Behörde nach § 1a Abs 7 ZLPV Unionsregeln
  erstreckt hat, ist nicht modelliert.
* Die konsolidierten Texte sind nur zur Information; spätere Änderungen mit künftigem Geltungsbeginn sind nur bei 1178/2011 (30. April 2028) auf
  die Alterszahlen angesehen worden, dort unverändert.
* Vollendung: mit Beginn des Geburtstags (Lesart).
* Rechtsprechung: sechs Abfragen, nichts zu diesen Altersgrenzen.

## Durchsicht

* Die Zeile zu 16 nennt jetzt auch den Ballonschein, mit dem Hinweis auf kleine Ballone (17), und ist an `BFCL.120` gebunden.
* `fernpilotMindestalter`: In der zulassungspflichtigen Kategorie gelten auch die Ausnahmen des Art 9 Abs 2 nicht; vorher gab die Funktion bei
  direkter Aufsicht dort ‚kein Mindestalter‘. Nach diesen Änderungen wurde nicht neu mutiert.

## Prüfungen

Gelaufen: Seitentest samt Probeänderung je neuer Zeile, Bau der drei geänderten Module mit `--wfail`, `tools/stellen.py --streng`,
`tools/hinweise.py --nur-fehler`, `verify/kernlogik.py`, `verify/zitate_gate.py`, `tools/zitate.py`, `verify/test_ris.py`,
`verify/test_gesetze.py`, `verify/hash_gate.py`, `tools/stand_daten.py pruefen`, `tools/module_erzeugen.py --pruefen`. Mutation des neuen
Moduls: 74 gültige, 73 getötet; der Überlebende ist gleichwertig (Freiballon und Motorseglerberechtigung haben beide 17).

Nicht gelaufen: Vollbau, Gate, Bau der Webseite (Linkprüfung, Seitengröße).

## Gate

Volles Gate am 25. Dezember 2026 auf `1b5dd1f2f`: alle Spalten 0, Negativkontrollen gelaufen und grün.
