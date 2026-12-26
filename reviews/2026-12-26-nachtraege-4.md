# Paketbericht: Altersgrenzen-Nachträge und falsche Fristfunktionen

Stand 26. Dezember 2026. Ein neues Modul (`ASGG/Fristen.lean`), sonst Nachträge zu bestehenden Modulen.

## A. Neue Zeilen der Seite Altersgrenzen

| Zeile | Alter | Bestimmung | Funktion, Satz |
| --- | --- | --- | --- |
| Schulstartgeld (Zuschlag für August) | ab 6 bis 15 | § 8 Abs 8 FLAG | `FLAG.Familienbeihilfe.augustzuschlagNachAlter`, `augustzuschlag_alter` |
| Familienbeihilfe selbst beantragen ohne Einwilligung | ab 16 | § 10 Abs 5 FLAG | `FLAG.Familienbeihilfe.ohneEinwilligungDesVertreters`, `ohne_einwilligung_ab_16` |
| Einwilligung bei Online-Diensten | ab 14 | § 4 Abs 4 DSG | `DSG.Grundrecht.einwilligungKindDienste`, `dienste_ab_14` |
| Aufenthaltstitel persönlich ausgefolgt | ab 14 | § 19 Abs 7 NAG | `NAG.Titel.persoenlicheAusfolgung`, `ausfolgung_ab_14` |
| Deutschnachweis vor dem Zuzug | ab 14 | § 21a Abs 4 Z 1 NAG | `NAG.Titel.unmuendigVomDeutschnachweisBefreit`, `deutschnachweis_unmuendige` |

Die Sprungleiste zählt „bis 13“ 19, „14“ 21 und „15 bis 17“ 34 Zeilen.

## B. § 7 Abs 2 S.CampG (Erlöschen der Bewilligung)

Tragende Worte: „nicht binnen fünf Jahren nach Eintritt der Rechtkraft verwirklicht“. `bewilligungErlischt` nimmt jetzt den Tag der
Rechtskraft, den Tag der Verwirklichung (falls es sie gibt) und den Prüftag.

* Grenztage: am fünften Jahrestag besteht die Bewilligung noch, am Tag danach ist sie erloschen.
* Freier letzter Tag: Die Verwirklichung ist eine Handlung des Inhabers innerhalb der Frist, kein bloßer Zeitablauf. Bis zum
  nächsten Werktag ist das Ergebnis daher `offen` (nicht „rechtzeitig“, weil die Anwendung des Europäischen
  Fristenübereinkommens auf diese materielle Frist nicht entschieden ist).
* Verlängerung: § 12 Abs 3 verlängert nur die Frist des § 12, nicht jene des § 7 Abs 2; § 7 sieht keine vor.
* Übergangsrecht: § 16 Abs 2 lässt bestehende Bewilligungen unberührt. Bei Rechtskraft vor dem 1. Juli 2013 ist das Ergebnis `offen`.

## C. Ganze Monate oder Jahre als Eingabe

Gesucht wurden Funktionen mit einer Monats-, Jahres- oder Wocheneingabe und Vergleich gegen eine Zahl. Die Suche war
textuell (638 Treffer, überwiegend vereinbarte oder festgesetzte Dauern, bei denen ganze Monate die richtige Eingabe sind) und
erfasst geklammerte Vergleiche nicht; sie ist daher nicht vollständig.

### Behoben

| Funktion | Tragende Worte | Vorher | Nachher |
| --- | --- | --- | --- |
| `AsylG.Aufenthaltsberechtigung.antragsart` | „längstens aber innerhalb von drei Jahren“ (§ 59 Abs 1a) | drei Jahre und einige Tage: Verlängerung | Erstantrag; freier letzter Tag: neue Antragsart `fristOffen` |
| `DSGVO.Betroffenenrechte.innerhalbFrist` | „innerhalb eines Monats nach Eingang“ (Art 12 Abs 3) | ein Monat und fünf Tage: rechtzeitig | verspätet; freier letzter Tag: `none`. Ohne mitgeteilte Verlängerung nach mehr als drei Monaten jetzt `some false` |
| `DSGVO.Betroffenenrechte.unterrichtungNichtTaetigRechtzeitig` | „spätestens aber innerhalb eines Monats“ (Art 12 Abs 4) | wie oben | wie oben |
| `VGG.Garantie.herstellerAnspruch` | „während dieses Zeitraums“ (§ 9a Abs 2 KSchG) | Zeitraum plus einige Tage: Anspruch | kein Anspruch; kein Verschieben (Zeitraum, keine Handlungsfrist, Lesart) |
| `TSchG.Hundehaltung.kennzeichnungRechtzeitig` | „spätestens mit einem Alter von drei Monaten, jedenfalls aber vor der ersten Weitergabe“ (§ 24a Abs 3) | drei Monate und zwei Wochen: rechtzeitig; Weitergabe fehlte | verspätet; nach der Weitergabe `nein`, am selben Tag `offen` |
| `SbgCampG.Begriff.leerstandErloeschen` | „über mehr als drei Jahre“ (§ 12 Abs 1 lit c) | drei Jahre und ein Tag: nicht erloschen | erfüllt |
| `DSG.Grundrecht.bvwgAnrufbar` | „nicht innerhalb von drei Monaten“ (§ 24 Abs 8) | drei Monate und 20 Tage: nicht anrufbar | anrufbar; freier letzter Tag: `offen` |
| `UVG.Hoehe.weitergewaehrung` | „innerhalb von drei Monaten nach Ablauf des Monats“ (§ 18 Abs 1) | einige Tage zu spät: rechtzeitig | verspätet |

Dazu `bewilligungErlischt` (Abschnitt B).

### Derselbe Fehler, noch offen

| Funktion | Wortlaut | Befund |
| --- | --- | --- |
| `VGG.Frist.beweislageDigitalesElement` | „innerhalb eines Jahres nach Übergabe“ | 12 Monate und einige Tage zählen noch mit |
| `VerG.Organe.ohneVertreterAufzuloesen` | „nicht innerhalb eines Jahres ab seiner Entstehung“ | wie oben |
| `VerG.Organe.mitteilungRechtzeitig` | „binnen vier Wochen nach der Auflösung“ | angefangene Woche |
| `WGG.Eigentum.einwendungRechtzeitig`, `erklaerungRechtzeitig` | „binnen sechs Monaten“ | sechs Monate und einige Tage sind rechtzeitig |
| `WGG.Mietrecht.ersatz`, `ersatzVoraussetzungen` | „in den letzten zwanzig Jahren vor Beendigung“ | nur die Ausschlussgrenze; die Abschreibung je vollendetem Jahr ist richtig |
| `AVRAG.Betriebsuebergang.gesperrtNachAbs1Satz2` | „innerhalb eines Jahres nach dem …“ | angefangener Monat |
| `AVRAG.Betriebsuebergang.veraeussererHaftungAbfertigung` | „fünf Jahre nach dem Betriebsübergang“ | angefangener Monat |
| `StGB.Taetigkeitsverbot.pruefungUeberfaellig` | „mindestens alle fünf Jahre“ (§ 220b Abs 3) | 60 Monate und einige Tage sind nicht überfällig |
| `EisbG.Betrieb.pruefstand` | „in einem Zeitraum von jeweils fünf Jahren“ | wie oben |
| `VZKG.Basiskonto.zahlungsvorgangGrund` | „in mehr als 24 aufeinanderfolgenden Monaten“ | 24 Monate und einige Tage zählen nicht |
| `DSG.Grundrecht.beschwerdeRechtzeitig` | „binnen eines Jahres“ (§ 24 Abs 4) | Monate seit einem Bezugspunkt |

`AlVG.Altersteilzeit82` wurde nicht abschließend beurteilt.

Belassen, weil die Eingabe als vollendete Monate oder Jahre beschrieben ist und am Grenztag richtig antwortet, etwa:
`TSchG.Hundehaltung.praxiseinheit`, `AlVG.erfuellungSchadetNicht`, `AVRAG.Ausbildungskosten.rueckersatz`.

## D. Notfristen in Arbeits- und Sozialrechtssachen

Neu: `ASGG.Fristen.notfristEndeArbeitsUndSozialsache` (§ 39 Abs 4 ASGG: „§ 222 ZPO ist nicht anzuwenden“), mit
`asg_sommer_keine_hemmung`, `asg_wochenende`, `asg_weihnachten_keine_hemmung`. Die übrigen Absätze von § 39 sind
`@nicht-modelliert`. `ZPO/Fristberechnung125` ist unverändert.

## E. § 2 Z 2 S.CampG (`mengenErfuellt`)

Die Schwelle hat sich geändert, daher ist der Stichtag jetzt Eingabe (`none` vor dem 1. Juli 2013):

| Zeitraum | Fassung | Stellplätze |
| --- | --- | --- |
| 1. Juli 2013 bis 30. September 2022 | `LSB40014877` | keine Mindestzahl |
| 1. Oktober 2022 bis 31. Juli 2026 | `LSB40026097` | sechs, Mobilheimplätze mitgezählt |
| ab 1. August 2026 | `LSB40031099` | sechs, oder ein Mobilheim-Stellplatz genügt |

Die Übergangsbestimmungen für anhängige Verfahren (§ 16 Abs 10 und 11) sind nicht modelliert.

## Geänderte Signaturen

`bewilligungErlischt`, `leerstandErloeschen`, `mengenErfuellt`, `antragsart`, `innerhalbFrist` und
`unterrichtungNichtTaetigRechtzeitig` (DSGVO), `herstellerAnspruch`, `kennzeichnungRechtzeitig`, `bvwgAnrufbar`,
`weitergewaehrung`. Die Aufrufer in `Faelle/` und `Fragen/` sind nachgezogen. Die veröffentlichten Änderungen stehen in
`CORRECTIONS.md`.

## Rechtsprechung (abgefragt am 26. Dezember 2026, Trefferzahlen)

| Abfrage | Gericht: Treffer |
| --- | --- |
| ASGG § 39 | Justiz 20, LVwG 0 |
| FamLAG § 10 Abs 5; § 8 Abs 8 | VwGH 0; VwGH 0 |
| NAG § 19 Abs 7 | VwGH 2, LVwG 0 |
| NAG § 21a Abs 4 | VwGH 19 |
| DSG § 4 Abs 4 | VwGH 0, Justiz 0 |
| DSG § 24 Abs 8 | VwGH 0 |
| DSGVO Art 12 Abs 3 | VwGH 0, Justiz 0 |
| AsylG 2005 § 59 Abs 1a | VwGH 0 |
| UVG § 18 | Justiz 6 |
| TierschutzG § 24a | VwGH 0, LVwG 51 |
| KSchG § 9a | Justiz 0 |
| S.CampG § 7; § 2 | VwGH 0, LVwG 0; VwGH 0, LVwG 0 |

Die Treffer sind nicht ausgewertet; keine Entscheidung wird neu zitiert. Offen zur Durchsicht: die LVwG-Entscheidungen zu
§ 24a TierschutzG, die Rechtssätze zu § 39 ASGG und § 18 UVG sowie die VwGH-Treffer zum NAG.

## Prüfungen

* `lake build --wfail` der geänderten Module samt direkten Aufrufern: erfolgreich.
* Mutation der geänderten Funktionen: ein Überlebender, `UVG.Hoehe.weitergewaehrung` (Monatstag 1 durch 0 ersetzt). Er ist
  gleichwertig: `Datum.vortag` liefert für beide Tage den Vormonatsletzten.
* Die Skriptprüfungen (Stellen, Hinweise, Zitate, Kernlogik, Quellen, Übersichtsseiten) laufen ohne Fehler.
* Kein Gate, kein Vollbau.

Keine Rechtsauskunft. Siehe README.

## Gate

Volles Gate am 26. Dezember 2026 auf `60b67cdfe`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
