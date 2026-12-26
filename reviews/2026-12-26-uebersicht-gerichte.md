# Übersicht „Welches Gericht ist zuständig?“ (26. Dezember 2026)

Seite `site/gerichte.md`, Werte in `AustrianLawLean/Gerichte/Uebersicht.lean` (`tabelle_werte`), Liste der Gerichte in `site/gerichte.json`, Prüfung `verify/test_uebersicht_gerichte.py`.

## Tabellenzeile → Funktion → Bestimmung → RIS-Nummer

| Zeile | Funktion | Bestimmung | RIS |
|---|---|---|---|
| geld_bis, geld_ueber | `zivil` (`JN.Zustaendigkeit.sachlichZustaendig`) | § 49, § 66 JN | NOR40229287, NOR12020845 |
| miete | `zivil .bestand`, `bestandGerichtsstand` | § 49, § 83 JN | NOR40229287, NOR12020865 |
| wohnungseigentum | `wegGericht` (`WEG.VerfahrenGebuehren.zustaendig52`) | § 52 WEG | NOR40240622 |
| mahnklage | `zivil`, `zweite` | § 244, § 248 ZPO | NOR40106062, NOR40030230 |
| grenze_besitz | `zivil .grenzen`, `.besitzstoerung` | § 49, § 81 JN | NOR40229287, NOR12020863 |
| ehe | `zivil .ehesache`, `gerichtsstand76` | § 49, § 76 JN | NOR40229287, NOR40112805 |
| gewaltschutz | `gewaltschutz` (`EO.Verfuegungsgericht387.zustaendig387`) | § 382b, § 382c, § 387 EO | NOR40233896, NOR40233899, NOR40233907 |
| obsorge, erwachsenenvertretung | `ausserStreit`, `pflegschaftsgericht` | § 104a, § 109 JN | NOR12020894, NOR40192657 |
| unterhalt_gerade | `ausserStreit`, `unterhaltsgericht` | § 104a, § 114 JN | NOR12020894, NOR40046895 |
| unterhalt_partner | `zivil .unterhalt`, `ausschliesslich76a` | § 49, § 76a JN | NOR40229287, NOR40112806 |
| verlassenschaft | `ausserStreit`, `abhandlungsgericht` | § 104a, § 105 JN | NOR12020894, NOR40173204 |
| unterbringung | `unterbringung` (eingetragen) | § 12 UbG | NOR40245850 |
| arbeit | `arbeit` (`ersteInstanz`), `DHG.Arbeitsgericht.zustaendig` | § 3, § 4 ASGG | NOR12014409, NOR40214642 |
| sozial | `arbeit`, `sozialZustaendig` | § 3, § 7, § 65 ASGG | NOR12014409, NOR40119934, NOR40257215 |
| firmenstreit | `handel` (`JN.Handelssachen`) | § 51, § 52 JN | NOR40165312, NOR40165313 |
| grundbuch | `grundbuch`, `buchgericht118` | § 118 JN | NOR40243726 |
| firmenbuch | `firmenbuch`, `oertlichZustaendig` | § 120 JN | NOR40105036 |
| privatkonkurs, unternehmensinsolvenz | `insolvenz` (`IO.Insolvenzgericht`) | § 63, § 181, § 182 IO | NOR40236927, NOR40193996, NOR40193997 |
| pfaendung | `pfaendung` (`EO.Zustaendigkeit3`) | § 3, § 4 EO | NOR40233490, NOR40233491 |
| straf_bg | `strafGerichte`, `strafRechtsmittel`, `ortHauptverfahren` | § 30, § 36 StPO | NOR40256408, NOR40267155 |
| straf_einzelrichter, _schoeffen, _geschworene | wie oben | § 31, § 36 StPO | NOR40279849, NOR40267155 |
| Jugendliche | `oertlich29`, `geschworenengericht27` (nur `oertlich_straf`, `gericht_ausnahmen`) | § 27, § 29 JGG | NOR40177401, NOR40093026 |
| verkehrsstrafe | `verwaltung`, `wienerAbgabe`, `nachVerwaltungsgericht` | Art 131, Art 11 B-VG, § 5 WAOR | NOR40260257, NOR40261486, LWI40015641 |
| gemeindebescheid | `verwaltung`, `wienerAbgabe` | Art 131, Art 118 B-VG, § 5 WAOR | NOR40260257, NOR40211953, LWI40015641 |
| bundesbescheid | `verwaltung` | Art 131 B-VG, § 16 BFA-VG | NOR40260257, NOR40278188 |
| arbeitslosengeld | `verwaltung` | § 56 AlVG, § 7 VwGVG | NOR40168302, NOR40235305 |
| steuerbescheid | `verwaltung` | Art 131 B-VG, § 5 WAOR, § 249 BAO | NOR40260257, LWI40015641, NOR40145087 |
| amtshaftung | `amtshaftung` (`AHG.Haftung.zustaendig`) | § 8, § 9 AHG | NOR40270761, NOR12014359 |
| Grundrecht | ohne Modellwert, Modul `BVG.Beschwerde` verlinkt | Art 144 B-VG | NOR40139706 |

Neue Entscheidungsfunktionen: `ASGG.Zustaendigkeit.ersteInstanz` und `sozialZustaendig`, `BVG.Verwaltungsgerichtszustaendigkeit.verwaltungsgericht`, `WAOR.Abgabenbeschwerde.beschwerdegericht`. Dazu der Baum `Gerichte.Diagramm` und drei Fragen in `Fragen/Gerichte.lean`.

## Auslegungen und Setzungen

* „Nächste Instanz“ ist das Gericht für das Rechtsmittel in der Sache; die Zulässigkeit weiterer Stufen wird nicht gesagt.
* „Klage gegen eine Firma aus einem Geschäft für ihr Unternehmen“ ist die einfache Fassung von § 51 Abs 1 Z 1 JN; die übrigen Handelssachen stehen nicht in der Tabelle.
* „Verfassungsgerichtshof“ als weiterer Weg nach dem Verwaltungsgericht und die Zeile zum Grundrecht sind gesetzt, nicht aus einer Funktion berechnet.
* Im Baum kommt das Schreiben einer Behörde zuerst (nicht: Sozialversicherung), weil Rechtsmittel dort bei der Behörde anfangen.
* § 7 ASGG hat zum 1. Jänner 2027 eine neue Fassung (NOR40279872). Abs 1 ist gleich; geändert ist nur Abs 2 Z 4. Die Seite verlinkt beide Fassungen.

## Was fehlt

* Gerichtsgebühren (nur Verweis), Sonderzuständigkeiten (etwa Kartell-, Marken- und Medienverfahren).
* Gemeindelisten der Sprengel: Die Seite verlinkt die Verordnung.
* Zuordnung der Bezirksgerichte zu Landesgerichten und Vorschriften, die Landes- und Oberlandesgerichte einrichten: keine am RIS belegt, daher ohne Link.
* Webadressen und Anschriften der einzelnen Gerichte: nicht belegt, stattdessen die Gerichtssuche der Justiz.
* Sprengeländerungen ab 2027 sind nur für Kärnten angegeben (BGVO 2026).

## Berichtigungen

Keine Änderung an einem schon veröffentlichten Ergebnis. Geprüft gegen heutiges RIS: § 49 JN, § 14 KSchG, § 4 EO (übereinstimmend); die übrigen älteren Module sind nicht neu abgeglichen.

## Mutation

`tools/mutiere.py -j 1` nach der Erledigung des Reviews:

* `WAOR/Abgabenbeschwerde`: 18 von 18 gültigen erkannt, 6 ungültig.
* `ASGG/Zustaendigkeit`: 4 von 4 gültigen erkannt, 4 ungültig. Für `massgebend` und `sozialZustaendig` bildet das Werkzeug keine Mutanten.
* `Gerichte/Diagramm`: 20 von 22 gültigen erkannt, 7 ungültig.
* `Gerichte/Uebersicht`: 120 von 201 gültigen erkannt, 36 ungültig.
* Die Überlebenden sind nach Durchsicht gleichwertig, je Art ein Beispiel:
  * Datum `stand` um einen Tag oder ein Jahr verschoben (4): keine der gelesenen Regeln wechselt in diesem Zeitraum das Gericht.
  * Ungenutzter Zweig (2): `ofGericht .bezirksgericht`, `ofStufe .bezirksgericht` kommen in keiner Zeile als zweite Instanz vor.
  * Unerheblicher Schalter (`zweite … false` → `true`): „im Sprengel des Handelsgerichtes“ wirkt nur beim Bezirksgericht für Handelssachen und beim Handelsgericht.
  * Betrag auf derselben Seite der Grenze (`1500001` → `1500002`) oder bei Sachen, die ohne Rücksicht auf den Betrag dem Bezirksgericht gehören.
  * Gleichwertige Funktion (`ausserStreit` → `unterbringung`, `verkehrsstrafe` → `gemeindebescheid`): beide liefern dasselbe Gericht.
  * Andere Merkmale mit demselben Gericht (`verwaltung ⟨false, false, true⟩` → `⟨true, false, true⟩`), Strafmaß in derselben Stufe (`61` → `62`), Ortsnummer (`amtshaftung 7` → `8`, auch `erwartet` im Baum), Reihenfolge der beiden Merkmale von `firmenbuch` (beide `true`).
* Test der Seite: an einer Kopie geprüft, dass „15 000“ → „25 000“ in den Fragen und im DOT, „Landesgericht“ → „Bezirksgericht“ im SVG und `.ausgeschlossen` → `.besteht` in der Übersicht jeweils rot werden.

## Gate

Volles Gate am 26. Dezember 2026 auf `f8acac5d1`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün; ein erster Lauf scheiterte an der Spalte karte, die Einordnung ist nachgetragen).
