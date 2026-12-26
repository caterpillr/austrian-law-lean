# Übersichtsseite ‚Draußen: Zelten, Bäume, Lärm, Betteln‘

Stand 26. Dezember 2026, nach Erledigung des Reviews. Zwei Seiten, `zelten-baeume.html` und `laerm-betteln.html`; Werte aus
`AustrianLawLean/Draussen/Uebersicht.lean`, das die Funktionen der Landesmodule aufruft. Seitentest
`verify/test_uebersicht_draussen.py` (Sätze des Moduls gegen die Zellen, Schwelle und Bild, RIS-Adressen aller Diagramme,
Prüfsumme je Zeile).

## Tabellenzeile → Funktion → Bestimmung

| Tabelle | Land | Funktion | Bestimmung (Dokument) |
|---|---|---|---|
| Zelt | Wald | `ForstG.Betreten.beurteile` | § 33 Abs 3 ForstG (NOR12132163) |
| Zelt | Burgenland | `BgldNG.Draussen.verboten` | §§ 11, 12 Bgld. NG (LBG40022999, LBG12006146; ab 2027 LBG40029906) |
| Zelt | Kärnten | `KtnNSG.Draussen.verboten` | §§ 5, 15 K-NSG (LKT40016632, LKT40015748) |
| Zelt | Niederösterreich | `NOeNSchG.Draussen.wohnwagenVerboten`, `NOePolStG.Draussen.campierVerbot` | § 6 Z 3 NSchG, § 10 PolStG, § 21 Abs 2 ROG (LNO40012631) |
| Zelt | Oberösterreich | `OoeTourismusG.Campieren.verboten` | §§ 70, 76 |
| Zelt | Salzburg | `SbgCampG.Ausserhalb.verboten` | § 13 (LSB40014888) |
| Zelt | Steiermark | `StLSG.Zelten.verboten` | § 1 Abs 3 (LST40033359) |
| Zelt | Tirol | `TirCampG.Ausserhalb.verboten` | §§ 2, 3 (LTI40051519, LTI40036898) |
| Zelt | Vorarlberg | `VbgCampG.Ausserhalb.verboten` | § 14 (LVB40041568) |
| Zelt | Wien | `WrNSchG.Campieren.verboten`, `WrKampierV.Verbot.verboten` | § 17 Abs 2 Z 2 NSchG (LWI40008997); Kampierverordnung §§ 1, 2 |
| Auto | alle | `*.autoSchlafen` (Satz `auto_tabelle`) | wie Zelt |
| Bäume | alle | `*.baumSchuetzer`, `*.ersatzRegel` (Sätze `baum_tabelle`, `ersatz_tabelle`) | Bgld §§ 27, 31, 32; K §§ 28, 32a; NÖ §§ 12, 15; Oö § 16; Sbg §§ 6, 11; Stmk BaumschutzG §§ 1, 2, 2a, StNSchG § 11; Tir § 27; Vbg §§ 28, 29; Wien §§ 1, 6, 7 |
| Lärm | alle | `Draussen.Uebersicht.laerm` (`laerm_alle`) | Bgld § 3, K § 2, NÖ § 1, Oö § 3, Sbg § 28, Stmk § 1, Tir § 1, Vbg § 1, Wien § 1 |
| Betteln | alle | `Draussen.Uebersicht.bettelVerbot` (`betteln_verboten_tabelle`, `betteln_offen_tabelle`) | Bgld § 5, K § 27, NÖ § 1a, Oö § 1a, Sbg § 29, Stmk § 3a, Tir § 10, Vbg §§ 7, 8, Wien § 2 |

## Entscheidungen und Lesarten

* Der Entscheidungsbaum ist ‚Darf ich den Baum fällen?‘. Außerhalb Wiens führt er ohne weitere Frage zum Nachfragen bei Gemeinde
  und Behörde; die Schwelle und die Regel für Ersatzbäume in Wien kommen aus `WrBaumSchG.Draussen`.
* ‚Freie Landschaft‘, ‚Grünland‘ und ‚außerhalb vom Ortsbereich‘ sind eine Eingabe `frei`; die Begriffe je Land stehen auf der Seite.
* Burgenland, Garten beim Haus in freier Lage: offen (Lesart zu § 11 Z 2). Stichtag der Übersicht 26. Dezember 2026.
* Niederösterreich: Die Zustimmung nimmt vom Verbot der Gemeinde aus, außer beim Lager über eine Woche mit mehr als zehn Personen.
* Wien: Die Kampierverordnung steht nicht im konsolidierten Landesrecht des RIS; Wortlaut aus dem Antrag des VGW an den VfGH
  (VGW-001/016/2971/2018) und oesterreich.gv.at, VfGH V11/2019.
* Oberösterreich: Ob Gewerbsmäßigkeit oder eine organisierte Gruppe allein genügen, bleibt offen.

## Nicht erfasst

* Ausnahmen der Verbote (nur die wichtigsten auf der Seite), Schutzgebiete, Verordnungen der Gemeinden, Strafen, Abgaben.
* Baumfällen im Wald, Ufer, Artenschutz: nur als Hinweis im Kasten.
* Offenes Feuer, Grillen, Feuerwerk.

## Korrekturen

An veröffentlichten Ergebnissen keine. `Grundlagen.DiagrammLinks.risUrl` baut für Landesnormen jetzt die Adresse unter
`Landesnormen`; unter den eingecheckten Bildern betraf der Fehler nur `baum-faellen.dot` (mit diesem Paket neu).

## Mutationsprobe des Seitentests

Erste Fassung: zwölf Änderungen (Zelle Zelt, Ortsangabe, Erlaubnis, Link, Modulpfad, Baumzelle, Lärm-Ausnahme, Bettelmerkmal, Datum im Text,
entfallene Zeile, Spaltenkopf, Satz im Modul): alle erkannt.

## Gate

Volles Gate am 26. Dezember 2026 auf `0bd1d39f2`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
