# Altersgrenzen nach Alter gegliedert (26. 12. 2026)

## Zahl je Abschnitt (vorher eine Tabelle, 132 Zeilen; nachher 139)

| Abschnitt | vorher | nachher |
|---|---|---|
| Bis 13 | 18 | 18 |
| 14 | 18 | 18 |
| 15 bis 17 | 29 | 33 |
| 18 | 31 | 33 |
| 19 bis 28 | 19 | 20 |
| Ab 30 (erste Zeile mit 33) | 17 | 17 |

Reihenfolge der alten Zeilen unverändert. Grenzen und Zahlen stehen im Modul (`abschnitt`, `anzahl_…`, `abschnitte_ergeben_alle`),
Themen in `thema`; der Seitentest vergleicht beides samt Sprungleiste.

## Neue Zeilen

| Alter | Inhalt | Fundstelle (Modul) |
|---|---|---|
| 16 | keine Ausgehzeiten mehr an allgemein zugänglichen Orten | neun Jugendschutzgesetze (`Jugendschutz/Uebersicht`) |
| 16 | Übernachten ohne Aufsicht | § 26 S.JG, § 16 TJG (`SJG/Aufenthalt`, `TJG/Aufenthalt`) |
| 16 | Tiere ohne Einwilligung der Eltern | § 12 Abs 3 TSchG (`TSchG/Hundehaltung`) |
| 16 | Hund halten (OÖ), Hundeführschein (Wien) | § 3 Oö. HundehalteG, § 5a Wiener TierhalteG |
| 18 | gefährlicher oder auffälliger Hund | § 19 S.LSG, § 22 Bgld. LSG |
| 18 | Mitbestimmen über die Bestattung eines Elternteils | § 13, § 14 K-BStG, § 15 Sbg. LBG, § 17 StLBG |
| 21 | Ende der Hilfen für junge Erwachsene | § 33 WKJHG, § 31 StKJHG, § 5 TKJHG, § 48 K-KJHG |

## Sonst geändert

* Kindergartenpflicht: in allen neun Ländern belegt. Neu `WrFFG/Besuchspflicht` (§ 3 Abs 2 Wiener Frühförderungsgesetz) mit
  `stand/`; `kindergarten_alle_neun` prüft ein Beispielkind in allen neun Modulen.
* Fischer- und Jagdkarte verweisen auf `jagd-fischerei.html`; die Ländertabelle unten hat nur noch die Feuerwehr, die Zahlen
  für Jagd und Fischen prüft der Test gegen jene Seite. Der Satz zum Fischerkurs in Niederösterreich (nur hier) blieb.
* Landtag: Verweis auf „Wählen in Land und Gemeinde“; „als Österreicher“ durch „mit österreichischer Staatsbürgerschaft“ ersetzt.
* Spalte „Thema“ mit dem vorhandenen Filter (`web/src/scripts/tabelle.ts`); er wirkt je Abschnittstabelle.

## Geprüft

* RIS-Stand der Normen der geänderten und neuen Zeilen am 26. 12. 2026 (`ris.stand` mit 8 s Pause): 0 offen. Die übrigen
  Zeilen wurden heute nicht erneut abgeglichen.
* Lean: nur `Altersgrenzen.Uebersicht` samt Importen gebaut; kein Gate, kein Vollbau, keine Mutation.
* Datenbau der Webseite ohne API-Index und ohne Astro; Anker und Klassen im erzeugten HTML angesehen, nicht im Browser.

## Verworfen

Wählerevidenz und Sammlungen ab 14, Berufsjäger, Bergführer, Schilehrer, Aufzugbetrieb, Sonderregeln für Bedienstete (selten
im Alltag); Betteln mit Kind unter 14 (Pflicht Erwachsener, keine Grenze für die eigene Person).

## Offen

* Ein gemeinsamer Themenfilter über alle sechs Tabellen: Vorschlag ist eine Auswahl über der Sprungleiste, die in `tabelle.ts`
  denselben Spaltenfilter in allen Tabellen setzt (ohne Skript bleibt die Seite vollständig). Nicht gebaut.
* `tools/stellen.py` nimmt in `@key` als Zusatz nur `@NOR…`. Gesetzesnummer 20000262 gibt es in Wien und Vorarlberg, daher hat
  das Wiener Modul keine `@key`-Zeilen.

## Gate

Volles Gate am 26. Dezember 2026 auf `564d931a6`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
