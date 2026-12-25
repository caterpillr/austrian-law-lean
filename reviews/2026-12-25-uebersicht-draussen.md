# Übersichtsseite ‚Draußen: Zelten, Bäume, Lärm, Betteln‘

Stand 25. Dezember 2026. Seite `draussen.html`; Werte aus `AustrianLawLean/Draussen/Uebersicht.lean`, das die Funktionen der
Landesmodule aufruft. Seitentest `verify/test_uebersicht_draussen.py` (Sätze des Moduls gegen die Zellen, Prüfsumme je Zeile).

## Tabellenzeile → Funktion → Bestimmung

| Tabelle | Land | Funktion | Bestimmung (Dokument) |
|---|---|---|---|
| Zelt | Wald | `ForstG.Betreten.beurteile` | § 33 Abs 3 ForstG (NOR12132163) |
| Zelt | Burgenland | `BgldNG.Draussen.verboten` | § 12 Abs 1 Bgld. NG (LBG12006146) |
| Zelt | Kärnten | `KtnNSG.Draussen.verboten` | § 15 Abs 1 K-NSG (LKT40015748) |
| Zelt | Niederösterreich | `NOeNSchG.Draussen.wohnwagenVerboten`, `NOePolStG.Draussen.campierVerbot` | § 6 Z 3 NSchG (LNO40007760), § 10 PolStG (LNO40069543) |
| Zelt | Oberösterreich | `OoeTourismusG.Campieren.verboten` | § 76 Abs 1, 4 (LOO40022339) |
| Zelt | Salzburg | `SbgCampG.Ausserhalb.verboten` | § 13 (LSB40014888) |
| Zelt | Steiermark | `StLSG.Zelten.verboten` | § 1 Abs 3 (LST40033359) |
| Zelt | Tirol | `TirCampG.Ausserhalb.verboten` | §§ 2, 3 (LTI40051519, LTI40036898) |
| Zelt | Vorarlberg | `VbgCampG.Ausserhalb.verboten` | § 14 (LVB40041568) |
| Zelt | Wien | `WrNSchG.Campieren.verboten` | § 17 Abs 2 Z 2 (LWI40008997) |
| Bäume | Burgenland | `BgldNG.Draussen.baumSchuetzer` | § 27 (LBG12003957) |
| Bäume | Kärnten | `KtnNSG.Draussen.baumSchuetzer` | § 32a (LKT40003631) |
| Bäume | Niederösterreich | `NOeNSchG.Draussen.baumGeschuetzt` | § 15 (LNO40007769) |
| Bäume | Oberösterreich | `OoeNSchG.Baeume` | § 16 (LOO40026508) |
| Bäume | Salzburg | `SbgNSchG.Baeume.geschuetzt` | § 11 (LSB40009039) |
| Bäume | Steiermark | `StmkBaumSchG.Schutz.geschuetzt` | §§ 1, 2 (LST40027987, LST40027988) |
| Bäume | Tirol | `TirNSchG.Baeume` | § 27 (LTI40021043) |
| Bäume | Vorarlberg | `VbgNatSchG.Baeume` | § 29 Abs 2 (LVB40042328) |
| Bäume | Wien | `WrBaumSchG.Schutz.geschuetzt`, `WrBaumSchG.Bewilligung.ersatz` | §§ 1, 6 (LWI40016878, LWI40016881) |
| Lärm | alle | `Draussen.Uebersicht.laerm` (Satz `laerm_alle`) | Bgld § 3, K § 2, NÖ § 1, Oö § 3, Sbg § 28, Stmk § 1, Tir § 1, Vbg § 1, Wien § 1 |
| Betteln | alle | `Draussen.Uebersicht.bettelVerbot` (Sätze `betteln_verboten_tabelle`, `betteln_offen_tabelle`) | Bgld § 5, K § 27, NÖ § 1a, Oö § 1a, Sbg § 29, Stmk § 3a, Tir § 10, Vbg § 7, Wien § 2 |

## Entscheidungen und Lesarten

* Der Entscheidungsbaum ist ‚Darf ich den Baum fällen?‘ statt ‚Darf ich hier übernachten?‘: Beim Übernachten hängt fast jeder Weg
  vom Land und von der Verordnung der Gemeinde ab, der Baum hätte nur ‚siehe Tabelle‘ ergeben. Beim Fällen trennt Wien klar.
* ‚Freie Landschaft‘ (Kärnten, Burgenland), ‚Grünland‘ (Wien) und ‚außerhalb vom Ortsbereich‘ (NÖ) sind eine Eingabe `frei`.
* Niederösterreich: Die Zustimmung nimmt nur unter der Bedingung des § 21 Abs 2 NÖ ROG aus; ohne Prüfung offen.
* Steiermark: Die Funktion rechnet die gesetzmäßige Verordnung mit der Ausnahme bei Zustimmung.
* Oberösterreich: Ob Gewerbsmäßigkeit oder eine organisierte Gruppe allein genügen, bleibt offen (beide Lesarten in
  `OoePolStG.Tatbestaende`).
* Feste Ruhezeiten mit Uhrzeiten: in den Volltexten der neun Gesetze keine gefunden.

## Nicht erfasst

* Ausnahmen der Verbote (nur die wichtigsten auf der Seite), Schutzgebiete, Verordnungen der Gemeinden, Strafen, Abgaben.
* Naturdenkmale und andere Schutzformen neben der genannten Bestimmung (die Seite sagt es).
* Baumfällen im Wald; Ersatz außerhalb Wiens und der Stadt Salzburg nur dem Wortlaut nach.
* Burgenland: die Fassung des § 12 ab 1. Jänner 2027.
* Die Rechtsprechung: nur die VfGH-Entscheidungen G155/10 und G64/11; in den übrigen Modulen nicht recherchiert.

## Korrekturen

An bestehenden Funktionen keine. Bei `StLSG.Tatbestaende` entfällt die Marke ‚nicht modelliert‘ zu § 1 Abs 3 (jetzt in
`StLSG.Zelten`).

## Mutationsprobe des Seitentests

Zwölf Änderungen (Zelle Zelt, Ortsangabe, Erlaubnis, Link, Modulpfad, Baumzelle, Lärm-Ausnahme, Bettelmerkmal, Datum im Text,
entfallene Zeile, Spaltenkopf, Satz im Modul): alle erkannt.
