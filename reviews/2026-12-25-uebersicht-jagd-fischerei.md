# Übersicht „Jagen und Fischen in den Bundesländern“ (25. 12. 2026)

Seite `site/jagd-fischerei.md`, Modul `AustrianLawLean/JagdFischerei/Uebersicht.lean`, Bild `fischen-darf-ich`, Test
`verify/test_uebersicht_jagd-fischerei.py`. Kein Gate, kein Vollbau; gebaut wurden nur die neuen Module samt Importen.

## Neue Module

| Modul | Bestimmungen | Dokumentnummern |
|---|---|---|
| `BgldFischG/Karte` | Bgld. FischG 2022 §§ 25, 26, 27, 29 | `LBG40025837`, `LBG40024442`, `LBG40024443`, `LBG40024445` |
| `BgldJagdG/Grund` | § 20 | `LBG40018908` |
| `KtnJG/Grund` | §§ 5, 15 | `LKT40004176`, `LKT40020187` |
| `NOeJagdG/Grund` | §§ 6, 17, 107 | `LNO40003862`, `LNO40085722`, `LNO40003975` |
| `OoeJagdG/Grund` | §§ 7, 9, 67 | `LOO40024731`, `LOO40024733`, `LOO40024791` |
| `SbgJagdG/Grund` | §§ 10, 11 | `LSB12008335`, `LSB40016894` |
| `StmkJagdG/Grund` | § 55 | `LST40032045` |
| `TirJagdG/Grund` | § 10 | `LTI40037535` |
| `VbgJagdG/Grund` | §§ 6, 28 | `LVB40007362`, `LVB40007371` |
| `WrJagdG/Grund` | §§ 5, 9 | `LWI40008187`, `LWI40008191` |
| `JagdFischerei/{Grundstueck,Uebersicht,DiagrammFischen}`, `Fragen/JagdGrundstueck` | keine eigene Norm | |

## Zeilen der Tabellen (je neun Länder)

| Tabelle | Spalte | Funktion |
|---|---|---|
| Fischen | Alter der Karte | `fischKarteAb`, Sätze `karte_*` |
| Fischen | Kinder ohne eigene Karte | `kindOhneKarte`, Sätze `kind_*` |
| Fischen | Gastkarte | `fischGastTage`, `fischGastMonate` |
| Jagen | Mindestalter | `jagdAlter` |
| Jagen | Gastkarte | `jagdGastTage`, `jagdGastMonate` |
| Grundbesitz | Eigenjagd | `eigenjagdHa` |
| Grundbesitz | Ruhen (Hausgarten, Zaun) | `ruhenIn`, Satz `jagdfrei_tabelle` |
| Grundbesitz | Meldefrist | `meldefrist`, Sätze `wildschaden_*` |

Die Textspalten (Kartenart, Prüfung, Bedingungen der Gastkarte) sind nicht aus dem Modul gerechnet; sie stehen mit RIS-Link
und sind im Test je Zeile mit Prüfsumme festgehalten.

## Auslegungen

* Niederösterreich: Auch Unmündige brauchen eigene Fischereidokumente (Lesart des Moduls `NOeFischG.Fischerkarte`, gestützt auf
  Gesetzesmaterialien, keine Entscheidung).
* Steiermark: Das Ruhen nach § 55 Abs 3 gilt nur im Gemeindejagdgebiet.
* Vorarlberg: kein Ruhen der Jagd im Gesetz gefunden; § 28 Abs 3 verlangt die Zustimmung zum Betreten eingefriedeter Flächen.
* Ein Antrag auf Jagdfreistellung allein aus Überzeugung wurde in den neun Jagdgesetzen nicht gefunden.
* „Unverzüglich, spätestens“ (Oberösterreich, Steiermark): Gerechnet ist die Höchstfrist.

## Rechtsprechung

Die Abfragen stehen in den Modulköpfen (VwGH und Landesverwaltungsgerichte je Norm). Zitiert ist VwGH Ra 2018/03/0031 zur
Jagdfreistellung; die übrigen Treffer sind nicht ausgewertet.

## Offen

* Schonzeiten nur als Links auf die Verordnungsermächtigungen.
* Wien: Lizenzpflicht (§ 55 Wr. FischereiG) steht im Einleitungssatz ohne Modell.
* Seite und `tools/dot_export.sh --pruefen` brauchen den Vollbau und sind nicht geprüft.

## Korrekturen

An den vorhandenen Modulen wurde nichts geändert.

## Mutation

15 Änderungen an der Seite (Alter, Gastkartentage, Eigenjagd, Meldefrist, Ruhen, NOR-Nummer, Schonzeit-Link, Modulpfad,
Stand-Datum, Land, gelöschte Zeile): alle vom Test gemeldet.
