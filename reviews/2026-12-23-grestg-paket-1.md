# GrEStG Paket 1: Verfahren (23. Dezember 2026)

Branch `grestg-1`. Kein Gate, kein Vollbau, kein Seitenbau und keine Linkprüfung.

## Umfang

| Modul | Bestimmungen |
|---|---|
| `GrEStG/Grundstueck` | § 2 |
| `GrEStG/Steuerschuld` | §§ 8, 9 |
| `GrEStG/Uebergang` | § 18, Art 1 (1994), Art 5 § 1 (2013), Art 79 (2009); § 0 als nicht modelliert |
| `GrEStG/Erklaerung` | § 10 |
| `GrEStG/Selbstberechnung` | §§ 11, 12, 13, 15, 16 |
| `GrEStG/Rueckabwicklung` | § 17 |
| `Fragen/Wohnungskauf` | zwei Fragen: Rückabwicklung, Erklärungsfrist |

**§ 14 GrEStG gibt es im RIS nicht** (`ris.py` findet nichts; er ist nicht unter den 21 Bestimmungen).

## Lesarten

* **§ 8:** Tod vor dem 1. 8. 2008, Erbanfall und Vermächtnis vor dem 1. 6. 2014 bleiben offen. Sind Bedingung und Genehmigung nötig, zählt der spätere Tag (Lesart).
* **§ 10 Abs 2 nF:** Ab 2027 entfällt die Erklärung der Zusatzleistung bei Selbstberechnung (Lesart).
* **§ 10 Abs 3:** »jedenfalls« gegen den Entfall bei Selbstberechnung: offen in der alten Fassung.
* **§ 13 Abs 4:** Die Haftung ist materielles Recht. Selbstberechnung und Fälligkeit 2026: Haftung; Fälligkeit 2027 oder Selbstberechnung ab 2027: offen (BGBl. I Nr. 97/2025 Art 5 Z 8 enthält keinen Haftungssatz).
* **§ 17 Abs 1 Z 4:** »und dieses beim Empfänger …« nur für den zweiten Fall oder auch für die Schenkung: beide Lesarten, offen bei Abweichung.
* **§ 17 Abs 2:** Z 3 ist nicht genannt, keine Antwort.
* **§ 17 Abs 3:** Die zwei Ziffern sind als Alternativen gelesen.
* **§ 108 Abs 3 BAO** wird auf die Erklärungsfrist und die Antragsfrist angewendet (Annahme). Bei den drei Jahren des § 17 bleibt die Verschiebung offen.
* **Wertungen:** Verfügungsmacht beim Rückgängigmachen (VwGH Ra 2025/16/0028), grobe Fahrlässigkeit, Glaubhaftmachung sind Eingaben.

## Übergangsrecht

Die Übergangsregeln des § 18 entscheidet `Uebergang.neu`, die Fassung der §§ 10 bis 16 `Uebergang.verfahrensfassung` (über `neu .verfahren2027`). Weitere Stichtage stehen an ihrem Tatbestand (`entstehung`, `schuldner`, `erklaerungsFrist`, `nichtfestsetzung`).

Grundlage ohne Anwendungsregel: VwGH Ra 2019/13/0111 (ECLI:AT:VWGH:2021:RA2019130111.L10): materielles Recht nach dem Zeitpunkt der Entstehung, Verfahrensrecht ab Inkrafttreten auch für frühere Vorgänge. Die Zuordnung der einzelnen Stellen ist eine Folgerung.

| § 18 | Anknüpfung | ab |
|---|---|---|
| Abs 1, 2 | Verwirklichung | 1. 7. 1987 |
| Abs 2a | Selbstberechnung | 1. 7. 1999 |
| Abs 2b | Verwirklichung | 1. 1. 2000 |
| Abs 2c | Verwirklichung | 1. 1. 2001 |
| Abs 2d | Verwirklichung | 1. 1. 2002 |
| Abs 2e | Steuerschuld (Sonderfrist Jänner 2002: 15. 4. 2002) | 1. 1. 2002 |
| Abs 2f Satz 1 | Steuerschuld | 1. 8. 2008 |
| Abs 2f Satz 3 | Tod | 1. 8. 2008 |
| Abs 2f Satz 4 bis 6 | Übergabe bzw. Tod (eigene Funktionen) | 1. 8. 2008 |
| Abs 2h | Inkrafttreten | 1. 1. 2011 |
| Abs 2i | Steuerschuld | 1. 1. 2012 |
| Abs 2j, 2k | Steuerschuld | 1. 1. 2013 |
| Abs 2l | Selbstberechnung | 1. 1. 2013 |
| Abs 2m | Verwirklichung oder Steuerschuld; Wahlrecht | 1. 6. 2014 |
| Abs 2n | Verwirklichung oder Steuerschuld; Wahlrechte | 1. 1. 2015 |
| Abs 2o | Selbstberechnung | 1. 1. 2015 |
| Abs 2p | Verwirklichung oder Tod; Wahlrecht; Altbestand 95 % | 1. 1. 2016 |
| Abs 2q | Steuerschuld | 1. 1. 2016 |
| Abs 2s | Inkrafttreten | 1. 7. 2020 |
| Abs 2t Z 2 | Steuerschuld (materiell) | 1. 1. 2020 |
| Abs 2u Satz 1 | Steuerschuld | 1. 1. 2024 |
| Abs 2v | Steuerschuld | 1. 1. 2026 |
| Abs 2w | Steuerschuld; Altbestand 75 % | 1. 7. 2025 |
| Abs 2x Satz 2 | Steuerschuld (§ 9 Z 3, materiell) | 1. 1. 2026 |
| Abs 2x Satz 3, Anm. 1 | Tag der Handlung (§§ 10 bis 16) | 1. 1. 2027 |

Art 1 Z 6 (1994): Ziffer 3 nach dem Ereignis ab 1. 1. 1994, sonst Verwirklichung ab 1. 7. 1995.

**Jahreswechsel 2027:** Die §§ 10, 11, 12, 13, 15 und 16 ändern sich am 1. Jänner 2027 (BGBl. I Nr. 97/2025, verschoben durch BGBl. II Nr. 75/2026) ohne Anwendungsregel. Maßgeblich ist der Tag der Handlung. Offen bleibt die Haftung bei Selbstberechnung 2026 mit Fälligkeit 2027.

## Nicht modelliert

Je Stelle mit Grund in den Modulen (`@nicht-modelliert`), im Kern: Form und Übermittlung, Urkundenarchiv, Verordnungsermächtigungen, Behördenpflichten (§ 11 Abs 2 Satz 3, § 15 Abs 2, § 16 Abs 1), Befreiungsrecht und Anteilsvereinigung in § 18.

### Fehlt in §§ 1 und 3 bis 7 (Vorlage für Paket 2)

Stand nach den Köpfen von `GrEStG/Steuer` und `GrEStG/Anteile`; nicht Satz für Satz nachgeprüft.

| Bestimmung | Fehlt |
|---|---|
| § 1 Abs 1 Z 3 bis 5 | Abtretung von Übereignungs- und Meistbotansprüchen u. a. |
| § 1 Abs 2 | Verwertungsbefugnis |
| § 1 Abs 3 | in `Anteile` gerechnet; Genossenschaften, Umgründungen in der Erwerbergruppe, Übergangsbestand fehlen |
| § 1 Abs 4, 5 | Anrechnung bei aufeinanderfolgenden Vorgängen |
| § 3 Abs 1 Z 1 lit a | nur die Grenze 1 100 Euro in `Steuer` |
| § 3 Abs 1 Z 1 lit b | 2 000 Euro (Liegenschaftsteilung); nur als Eingabe in `Erklaerung` |
| § 3 Abs 1 Z 2 | Betriebsübergabe, Freibetrag 900 000 Euro, Nacherhebung |
| § 3 Abs 1 Z 2a | land- und forstwirtschaftliche Grundstücke, 365 000 Euro |
| § 3 Abs 1 Z 3 bis 9 | gemeinnützige Erwerber, Flurbereinigung, Bauland, fremder Staat, Ehewohnung (Z 7, 7a), behördlicher Eingriff, Körperschaften |
| § 3 Abs 2 | Realteilung |
| § 4 Abs 2 | land- und forstwirtschaftliche Grundstücke |
| § 4 Abs 3 Z 2, Abs 4 | nur im Rahmen von `Anteile`; Umgründungen fehlen (teils `UmgrStG/Grunderwerbsteuer`) |
| § 4 Abs 5 | Tausch |
| § 5 Abs 1 Z 2 bis 7 und folgende Sätze, Abs 2 bis 4 | Gegenleistung im Einzelnen |
| § 6 Abs 1 bis 5 | Einheitswert, Grundstückswert (Eingabe) |
| § 7 Abs 1 Z 1 lit b, d | Erwerbe von Todes wegen u. a., nicht ermittelbare Gegenleistung |
| § 7 Abs 1 Z 2 lit b bis d, Abs 2, 3 | Umgründungen, land- und forstwirtschaftlich, Stiftungszuschlag, Abs 3 nicht geprüft |

## Mutation

`tools/mutiere.py`, `-j 1`. Erster Stand (vor dem Review, sieben neue Module): 490 gültige Mutanten, 472 getötet, 18 überlebt, keine Definition ohne Killer; die Überlebenden waren nach Durchsicht gleichwertig (7 Regeln mit demselben Stichtag, 1 symmetrisches Argument in `wahlrecht2014`, 2 in `zweitfolgender15`: der Tag 1 vor `plusMonate` wird durch 0 bzw. 2 ersetzt, 8 vertauschte Argumente von `Wertung.und`/`oder`).

Nach der Behebung wurden nur die geänderten Definitionen neu mutiert:

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `Uebergang` | 87 | 82 | 5 (gleichwertig: Regeln mit demselben Stichtag, symmetrische Argumente) |
| `Anteile` (`schuldner`) | 16 | 16 | 0 |
| `Steuerschuld` | 49 | 48 | 1 (`lt` gegen `le` beim späteren Tag) |
| `Erklaerung` | 12 | 12 | 0 |
| `Selbstberechnung` | 32 | 27 | 5 (`haftet`: kein Fälligkeitstag liegt um den 1. Jänner 2027) |
| `Rueckabwicklung` (`innerhalbDreiJahren`) | 9 | 9 | 0 |

Keine mutierte Definition ist ohne Killer. `Fragen/Wohnungskauf` wurde nicht mutiert.

## Geänderte veröffentlichte Ergebnisse (Vorlage für CORRECTIONS.md)

Nur Module und Antworten, die schon auf `main` waren.

| Stelle | Bisher | Jetzt |
|---|---|---|
| `GrEStG/Anteile.schuldner` | `schuldner z1 z2 : Schuldner`; bei Z 1 und Z 2 immer die vereinigende Person, ohne zeitliche Grenze | `schuldner z1 z2 entstanden : Option Schuldner`; bei Z 1 und Z 2 bis 31. 12. 2025 die Gesellschaft, ab 1. 1. 2026 die vereinigende Person; vor dem 1. 7. 2025 `none` |
| `GrEStG/Anteile.schuldner_z1_nur_gesellschaft`, `schuldner_z2_erwerber` | ohne Datum | mit Datum; neu `schuldner_vor_2026` |
| `Faelle/Zinshaus.anteile_an_kinder`, `variante_stiftung_anteile` | Schuldner ohne Datum | Schuldner für Dezember 2028; dieselben Antworten |

Alle anderen Änderungen betreffen Module und Fragen, die erst mit diesem Paket dazukommen.

## Rechtsprechung

VwGH-Rechtssätze abgefragt zu §§ 2, 8, 9, 10 bis 13, 15 bis 18; VfGH-Rechtssätze (Treffer nur G 202/2014 und G 57/2013, beide Zurückweisungen); OGH aus der Vorbereitung. Nicht alle Treffer gelesen (§ 17: 94 geholt, ausgewählte gelesen).

## Nicht geprüft

* Gate, Vollbau, Seitenbau, Linkprüfung (`verify/ApiIndex.lean`, `site/build.py --check-only`).
* VwGH-Entscheidungstexte (nur Rechtssätze; `--entscheidungstexte` für § 17 nur auf Trefferliste angesehen).
* Rechtsprechung zu den Übergangsbestimmungen des GrEStG selbst: die Suche nach den Novellen-BGBl ergab keine VwGH-Treffer; zur Zeitbezogenheit allgemein siehe oben. Keine Rechtssätze zur Zeitbezogenheit der Haftung gefunden.
* ErläutRV 294 BlgNR 28. GP.
* Fassungen vor 2010 zu § 10 und vor 1994 zu § 17.
* Freie Tage außerhalb des Kalenders 2026/27.
* Verordnungen zu §§ 11 bis 13.

## Gate

Volles Gate auf `a1bc5d96` (23. Dezember 2026): 17 Spalten grün, Negativkontrollen übersprungen (kein Prüfcode geändert). Ein erster Lauf auf `137110fa` war in `links` und `size` rot, weil der Satzname `antragsfrist_beispiele` auch im KflG vorkommt; die doppelten Satznamen sind seither umbenannt.
