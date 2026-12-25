# Übersichtsseite „Wählen in Land und Gemeinde“

Seite `site/wahlen-land-gemeinde.md`, zwei Tabellen (Landtag, Gemeinde) mit je neun Ländern; Vergleich in `Wahlen/Uebersicht.lean`.
Neu: `Wahlrecht.lean` für die Landtagswahlen in Burgenland, Niederösterreich, Oberösterreich, Steiermark und Vorarlberg, die
Wiener Gemeindewahlordnung und die Gemeindewahlen in Kärnten, Niederösterreich, Oberösterreich, Tirol, Vorarlberg und Graz;
`Wahlen/Waehler.lean`, `Wahlen/DiagrammGemeinde.lean`, `Fragen/WahlenLandGemeinde.lean` (4 Fragen). Ergänzt: Burgenland, Salzburg,
Steiermark (Wahlperiode, Bürgermeisterwahl); Altersgrenzen um Gemeindewahl (16 und 18).

## Tabellenzeile → Funktion → Paragraf

### Landtag

| Zeile | Funktion | Paragraf und RIS-Nummer |
|---|---|---|
| Burgenland | `BgldLTWO.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | §§ 20, 24 LTWO LBG40024369, § 24 LBG40005517 |
| Kärnten | `KtnLWO.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | § 17 K-LTWO LKT40014935 |
| Niederösterreich | `NOeLTWO.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | § 21 NÖ LWO LNO40060718 |
| Oberösterreich | `OoeLTWO.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | § 20 Oö. LWO LOO40021887 |
| Salzburg | `SbgLTWO.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | § 20 LTWO LSB40026587 |
| Steiermark | `StmkLTWO.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | § 20 LTWO LST40024623 |
| Tirol | `TirLTWO.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | § 2 TLWO LTI40039983 |
| Vorarlberg | `VbgLTWG.wahlberechtigt`/`waehlbar`, `Uebersicht.landtagWaehlt` | § 19 LTWG LVB40000881 |
| Wien | `WrGWO.Wahlrecht.wahlberechtigtGemeinderat`/`waehlbarGemeinderat`, `Uebersicht.landtagWaehlt` | § 16 GWO LWI40005972 |

### Gemeinde

| Zeile | Funktion | Paragraf und RIS-Nummer |
|---|---|---|
| Burgenland | `BgldGWO.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 16 GemWO LBG40024267, § 1 LBG40028842 |
| Kärnten | `KtnGBWO.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 17 K-GBWO LKT40014970, § 19 K-AGO LKT40015002 |
| Niederösterreich | `NOeGRWO.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 17 NÖ GRWO LNO40060847, § 26 GO LNO40001695 |
| Oberösterreich | `OoeKWO.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 17 Oö. KWO LOO40021611, § 2 LOO12006822 |
| Salzburg | `SbgGWO.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 19 SGWO LSB40006350, § 22 GdO LSB40023437 |
| Steiermark | `StmkGWO.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 22 GWO LST40024698, § 23 GemO LST40003423 |
| Tirol | `TirGWO.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 7 TGWO LTI40040064, § 27 TGO LTI40016992 |
| Vorarlberg | `VbgGWG.wahlberechtigt`/`waehlbar`, `Uebersicht.gemeindeWaehlt` | § 7 GWG LVB40000973, § 2 LVB40035795 |
| Wien | `WrGWO.Wahlrecht.wahlberechtigtGemeinderat`/`waehlbarGemeinderat`, `Uebersicht.gemeindeWaehlt` | § 16 GWO LWI40005972, § 31 WStV LWI40005625 |

Wahlperiode des Landtages: `Landesverfassung.Wahlrecht.wahlperiode`.

## Auslegungen

- Die älteren Module rechnen mit Geburtstag und Wahltag: verglichen wird eine Person, die am gedachten Wahltag genau `alter` Jahre
  alt ist und am 1. Jänner Geburtstag hat. Der Geburtstag am Tag nach der Wahl kommt so nicht vor.
- Niederösterreich: Nach dem Wortlaut von § 41 NÖ LWO sind alle nach § 21 Wahlberechtigten wählbar, also auch die eingetragenen
  Auslandsniederösterreicher.
- Burgenland: Unionsbürger gelten im Vergleich als in die Gemeinde-Wählerevidenz eingetragen; auf der Seite steht die Bedingung.
- Ausschluss nach Verurteilungen ist in allen neuen Modulen Eingabe.
- Vorarlberg: Der Ausschluss wegen kurzen vorübergehenden Aufenthalts steht beim Wahlrecht (§ 8 GWG), nicht bei der Wählbarkeit
  (§ 9); das Modell trennt beides.

## Fehlt

- Tabelle zu Wahlkarte und Vorwahltag: die Vorschriften wurden nicht vollständig gelesen.
- Berichtigung des Wählerverzeichnisses je Land, Wahltermine.
- Stichtag außer in Oberösterreich; Wählbarkeit zum Bürgermeister; zusätzliche Voraussetzungen für Unionsbürger als Kandidaten
  (nur als Hinweis mit Link); Ausnahmen der direkten Bürgermeisterwahl (nur als Hinweis mit Beispiel Kärnten).

## Korrekturen

An den bestehenden Modulen ist beim Lesen kein Fehler aufgefallen; sie wurden ergänzt, nicht berichtigt. In der neuen Seite wurde
vor dem Abschluss nur die Einleitung auf „Als Österreicher mit Hauptwohnsitz“ eingeschränkt.

## Rechtsprechung

Abfragen vom 25. Dezember 2026, die Treffer und die Suchen ohne Treffer stehen mit Suchworten im Abschnitt
`## Rechtsprechung` jedes neuen Moduls.

## Prüfungen

Seitentest `verify/test_uebersicht_wahlen.py` mit 13 Testmutationen an Seite und Modul (Wohnsitzart, Zahl in Zelle, NOR-Nummer,
Paragraf, Modulpfad, Periode, Bürgermeister, Zahl im Hinweis, Wahlalter im Text, Länder getauscht, Zeile gelöscht, Periode und
Satz im Modul): alle erkannt.

## Mutationsprüfung (`tools/mutiere.py -j 1`)

Geprüft: die neuen Landesmodule, `Waehler`, `Uebersicht`, `DiagrammGemeinde` und die zwei neuen Definitionen in Burgenland,
Salzburg und Steiermark. Überlebende Mutanten beim Wiener Bezirkswahlrecht, beim Grazer Wahlalter und bei der niederösterreichischen
Auslandsfrist wurden mit neuen Sätzen getötet (`bezirk_grenzen`, `graz_waehlbar_alter`, `eintragung_allein_nicht`); dazu kam
`ausgeschlossen_nirgends`. Danach bleiben nur diese, alle begründet:

- `Uebersicht` (16): Wahltag ±1 und Geburtstag am 1. Jänner (Tag, Monat) ändern kein Alter am 10. Oktober; 11 statt 12 Monate je
  Jahr trennt 10 und 11 Jahre ebenso; die Vorgabe `getD` wirkt nur ohne Auslandsaufenthalt, wo die Schalter aus sind; die
  Schalter zum Ende des Ausschlusses und zum Antrag ändern kein `.ja`; bei den Lebensbereichen zählt nur die Schwelle zwei.
- `DiagrammGemeinde` (21): alle in `lagen`, der Testmenge des Satzes `baum_wie_module`.
- `Waehler` (5): Schalter, die bei diesem Konstruktor nichts bewirken.
- `OoeLTWO` (2): die 82 Tage des Stichtags; sie bindet der Seitentest.
- `StmkLTWO` (1): `wahlberechtigt` statt `landesbuerger` bei der Wählbarkeit, gleichwertig wegen „ab 18“.
