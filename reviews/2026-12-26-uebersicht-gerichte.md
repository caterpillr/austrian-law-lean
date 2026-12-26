# Übersicht „Welches Gericht ist zuständig?“ (26. Dezember 2026)

Seite `site/gerichte.md`, Werte in `AustrianLawLean/Gerichte/Uebersicht.lean` (`tabelle_werte`), Liste der Gerichte in `site/gerichte.json`, Prüfung `verify/test_uebersicht_gerichte.py`.

## Tabellenzeile → Funktion → Bestimmung → RIS-Nummer

| Zeile | Funktion | Bestimmung | RIS |
|---|---|---|---|
| geld_bis, geld_ueber | `zivil` (`JN.Zustaendigkeit.sachlichZustaendig`) | § 49, § 66 JN | NOR40229287, NOR12020845 |
| miete | `zivil .bestand`, `bestandGerichtsstand` | § 49, § 83 JN | NOR40229287, NOR12020865 |
| wohnungseigentum | `wegGericht` (`WEG.VerfahrenGebuehren.zustaendig52`) | § 52 WEG | NOR40240622 |
| grenze_besitz | `zivil .grenzen`, `.besitzstoerung` | § 49, § 81 JN | NOR40229287, NOR12020863 |
| ehe | `zivil .ehesache`, `gerichtsstand76` | § 49, § 76 JN | NOR40229287, NOR40112805 |
| obsorge, erwachsenenvertretung | `ausserStreit`, `pflegschaftsgericht` | § 104a, § 109 JN | NOR12020894, NOR40192657 |
| unterhalt | `zivil .unterhalt`, `unterhaltsgericht`, `ausschliesslich76a` | § 49, § 114, § 76a JN | NOR40229287, NOR40046895, NOR40112806 |
| verlassenschaft | `ausserStreit`, `abhandlungsgericht` | § 104a, § 105 JN | NOR12020894, NOR40173204 |
| arbeit | `arbeit` (`ersteInstanz`), `DHG.Arbeitsgericht.zustaendig` | § 3, § 4 ASGG | NOR12014409, NOR40214642 |
| sozial | `arbeit`, `sozialZustaendig` | § 3, § 7, § 65 ASGG | NOR12014409, NOR40119934, NOR40257215 |
| firmenstreit_bis, _ueber | `handel` (`JN.Handelssachen`) | § 51, § 52 JN | NOR40165312, NOR40165313 |
| grundbuch | `grundbuch`, `buchgericht118` | § 118 JN | NOR40243726 |
| firmenbuch | `firmenbuch`, `oertlichZustaendig` | § 120 JN | NOR40105036 |
| privatkonkurs, unternehmensinsolvenz | `insolvenz` (`IO.Insolvenzgericht`) | § 63, § 181, § 182 IO | NOR40236927, NOR40193996, NOR40193997 |
| pfaendung | `pfaendung` (`EO.Zustaendigkeit3`) | § 3, § 4 EO | NOR40233490, NOR40233491 |
| straf_bg | `strafGerichte`, `strafRechtsmittel`, `ortHauptverfahren` | § 30, § 36 StPO | NOR40256408, NOR40267155 |
| straf_einzelrichter, _schoeffen, _geschworene | wie oben | § 31, § 36 StPO | NOR40279849, NOR40267155 |
| Jugendliche | `oertlich29`, `geschworenengericht27` (nur `oertlich_straf`, `ausnahmen`) | § 27, § 29 JGG | NOR40177401, NOR40093026 |
| verkehrsstrafe | `verwaltung`, `nachVerwaltungsgericht` | Art 131, Art 11 B-VG | NOR40260257, NOR40261486 |
| gemeindebescheid | `verwaltung`, `BVG.Gemeinde.instanzenzug` | Art 131, Art 118 B-VG | NOR40260257, NOR40211953 |
| bundesbescheid | `verwaltung` | Art 131 B-VG, § 7 BFA-VG | NOR40260257, NOR40278179 |
| steuerbescheid | `verwaltung` | Art 131 B-VG | NOR40260257 |
| Grundrecht | ohne Modellwert, Modul `BVG.Beschwerde` verlinkt | Art 144 B-VG | NOR40139706 |

Neue Entscheidungsfunktionen: `ASGG.Zustaendigkeit.ersteInstanz` und `sozialZustaendig`, `BVG.Verwaltungsgerichtszustaendigkeit.verwaltungsgericht`. Dazu der Baum `Gerichte.Diagramm` und drei Fragen in `Fragen/Gerichte.lean`.

## Auslegungen und Setzungen

* „Nächste Instanz“ ist das Gericht für das Rechtsmittel in der Sache; die Zulässigkeit weiterer Stufen wird nicht gesagt.
* „Klage gegen eine Firma aus einem Geschäft für ihr Unternehmen“ ist die einfache Fassung von § 51 Abs 1 Z 1 JN; die übrigen Handelssachen stehen nicht in der Tabelle.
* „Verfassungsgerichtshof“ als weiterer Weg nach dem Verwaltungsgericht und die Zeile zum Grundrecht sind gesetzt, nicht aus einer Funktion berechnet.
* Im Baum kommt die Frage nach Arbeit und Sozialversicherung vor der nach dem Behördenbescheid, weil gegen Bescheide der Sozialversicherung beim Arbeits- und Sozialgericht geklagt wird.
* § 7 ASGG hat zum 1. Jänner 2027 eine neue Fassung (NOR40279872). Abs 1 ist gleich; der Link der Seite zeigt auf die heute geltende Fassung und ist dann nachzuziehen.

## Was fehlt

* Gerichtsgebühren (nur Verweis), Arbeitslosengeld, Sonderzuständigkeiten (etwa Kartell-, Marken- und Medienverfahren).
* Gemeindelisten der Sprengel: Die Seite verlinkt die Verordnung.
* Webadressen und Anschriften der einzelnen Gerichte: nicht belegt, stattdessen die Gerichtssuche der Justiz.
* Sprengeländerungen ab 2027 sind nur für Kärnten angegeben (BGVO 2026).

## Berichtigungen

Keine Änderung an einem schon veröffentlichten Ergebnis. Geprüft gegen heutiges RIS: § 49 JN, § 14 KSchG, § 4 EO (übereinstimmend); die übrigen älteren Module sind nicht neu abgeglichen.

## Mutation

* `ASGG/Zustaendigkeit`: 4 von 4 erkannt. `BVG/Verwaltungsgerichtszustaendigkeit`: 1 von 1.
* `Gerichte/Diagramm`: 8 von 8 gültigen erkannt (nach `weg_folgt_kanten`), 4 ungültig.
* `Gerichte/Uebersicht`: Überlebende geben für die geänderte Eingabe dasselbe Ergebnis (Werte beiderseits derselben Seite der Grenze, wirkungslose Merkmale, gleichlautende Hilfsfunktionen, ungenutzte Zweige). Nach dem Ergänzen weiterer Aussagen in `oertlich_zivil`, `oertlich_familie` und `ausnahmen` nicht neu gelaufen.
* Test der Seite, 13 eigene Änderungen, alle erkannt: Betrag in einer Zelle, erste Instanz, nächste Instanz, Zellentext, Zahl in einer Notiz, Zeile gelöscht, RIS-Nummer, Modulpfad, Modulwert, Land, Gerichtsname in der Liste, doppelter Eintrag, Listenlink gelöscht.
