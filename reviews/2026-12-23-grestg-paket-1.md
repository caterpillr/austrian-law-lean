# GrEStG Paket 1: Verfahren (23. Dezember 2026)

Branch `grestg-1`. Kein Gate, kein Vollbau, kein Seitenbau und keine Linkprüfung.

## Umfang

| Modul | Bestimmungen |
|---|---|
| `GrEStG/Gesetzeskopf` | § 0 |
| `GrEStG/Grundstueck` | § 2 |
| `GrEStG/Steuerschuld` | §§ 8, 9 |
| `GrEStG/Uebergang` | § 18, Art 1 (1994), Art 5 § 1 (2013), Art 79 (2009) |
| `GrEStG/Erklaerung` | § 10 |
| `GrEStG/Selbstberechnung` | §§ 11, 12, 13, 15, 16 |
| `GrEStG/Rueckabwicklung` | § 17 |
| `Fragen/Wohnungskauf` | zwei Fragen: Rückabwicklung, Erklärungsfrist |

**§ 14 GrEStG gibt es im RIS nicht** (`ris.py` findet nichts; er ist nicht unter den 21 Bestimmungen).

## Lesarten

* **§ 8:** Tod vor dem 1. 8. 2008, Erbanfall und Vermächtnis vor dem 1. 6. 2014 bleiben offen. Bedingung und Genehmigung an verschiedenen Tagen: offen.
* **§ 10 Abs 3:** »jedenfalls« gegen den Entfall bei Selbstberechnung: offen in der alten Fassung.
* **§ 13 Abs 4:** Die Fassung ab 2027 enthält keinen Haftungssatz; `haftet` bleibt dort offen.
* **§ 17 Abs 1 Z 4:** »und dieses beim Empfänger …« nur für den zweiten Fall oder auch für die Schenkung: beide Lesarten, offen bei Abweichung.
* **§ 17 Abs 2:** Z 3 ist nicht genannt, keine Antwort.
* **§ 17 Abs 3:** Die zwei Ziffern sind als Alternativen gelesen.
* **§ 108 Abs 3 BAO** wird auf die Erklärungsfrist und die Antragsfrist angewendet (Annahme). Bei den drei Jahren des § 17 bleibt die Verschiebung offen.
* **Wertungen:** Verfügungsmacht beim Rückgängigmachen (VwGH Ra 2025/16/0028), grobe Fahrlässigkeit, Glaubhaftmachung sind Eingaben.

## Übergangsrecht

Eine Funktion entscheidet je Regel: `Uebergang.neu`. Für §§ 10 bis 16 zusätzlich `Uebergang.verfahrensfassung`.

| § 18 | Anknüpfung | ab |
|---|---|---|
| Abs 1, 2 | Verwirklichung | 1. 7. 1987 |
| Abs 2a | Selbstberechnung | 1. 7. 1999 |
| Abs 2b | Verwirklichung | 1. 1. 2000 |
| Abs 2c | Verwirklichung | 1. 1. 2001 |
| Abs 2d | Verwirklichung | 1. 1. 2002 |
| Abs 2e | Steuerschuld (Sonderfrist Jänner 2002: 15. 4. 2002) | 1. 1. 2002 |
| Abs 2f Satz 1 | Steuerschuld | 1. 8. 2008 |
| Abs 2f Satz 3, 2g | Tod | 1. 8. 2008 |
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
| Abs 2t | Inkrafttreten (Z 2) | 1. 1. 2020 |
| Abs 2u Satz 1 | Steuerschuld | 1. 1. 2024 |
| Abs 2v | Steuerschuld | 1. 1. 2026 |
| Abs 2w | Steuerschuld; Altbestand 75 % | 1. 7. 2025 |
| Abs 2x, Anm. 1 | Inkrafttreten (§ 9 Z 3: 1. 1. 2026; §§ 10 bis 16: 1. 1. 2027) | |

Art 1 Z 6 (1994): Ziffer 3 nach dem Ereignis ab 1. 1. 1994, sonst Verwirklichung ab 1. 7. 1995.

**Offener Grenzfall 2027:** Die §§ 10, 11, 12, 13, 15 und 16 ändern sich am 1. 1. 2027 (BGBl. I Nr. 97/2025, verschoben durch BGBl. II Nr. 75/2026). Es gibt keine Anwendungsregel. Liegt die Steuerschuld davor und die Handlung danach, liefert `verfahrensfassung` keine Fassung.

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

`tools/mutiere.py` über die sieben neuen Module, `-j 1`: 490 gültige Mutanten, 472 getötet, 18 überlebt, keine Definition ohne Killer. Ein erster Lauf ließ vor allem Grenztage ungebunden; dafür kamen Grenzfall-Sätze dazu. `Fragen/Wohnungskauf` wurde nicht mutiert.

Die 18 Überlebenden sind nach Durchsicht gleichwertig zum Original:

* 7 in `Uebergang`: eine Regel durch eine andere mit demselben Stichtag ersetzt (`befreiungZ7a2016`/`reform2016`, `erbschaft2008`/`schenkungsmeldegesetz2008`, `selbstberechnungsverfahren2015`/`landwirtschaft2015`).
* 1 in `Uebergang`: vertauschte Argumente von `wahlrecht2014` (symmetrisch).
* 2 in `Erklaerung`: der Tag vor `plusMonate` in `zweitfolgender15` wird durch 15 ersetzt.
* 8 in `Selbstberechnung` und `Rueckabwicklung`: vertauschte Argumente von `Wertung.und`/`oder`.

Sätze ohne brechenden Mutanten: `zugehoer_nach_buergerlichem_recht`, `aufloesende_bedingung_hindert_nicht`, `fristtag_nicht_von_der_fassung_abhaengig`, `selbstberechnungsfrist_nicht_erstreckbar`, `unrichtige_angaben_leben_auf`, `faelligkeit_beispiele`, `summe_mal` (Hilfssatz), `herabgesetzte_steuer` (rechnet mit `GrEStG/Steuer`). Ohne gültigen Mutanten: `neu`, `erklaerungTrotzSelbstberechnung`, `faelligkeit`.

## Geänderte Ergebnisse und Signaturen

Keine. Alle Änderungen sind neue Module und zwei neue Sätze in `Fragen/Wohnungskauf`.

## Rechtsprechung

VwGH-Rechtssätze abgefragt zu §§ 2, 8, 9, 10 bis 13, 15 bis 18; VfGH-Rechtssätze (Treffer nur G 202/2014 und G 57/2013, beide Zurückweisungen); OGH aus der Vorbereitung. Nicht alle Treffer gelesen (§ 17: 94 geholt, ausgewählte gelesen).

## Nicht geprüft

* Gate, Vollbau, Seitenbau, Linkprüfung (`verify/ApiIndex.lean`, `site/build.py --check-only`).
* VwGH-Entscheidungstexte (nur Rechtssätze; `--entscheidungstexte` für § 17 nur auf Trefferliste angesehen).
* Rechtsprechung zu den Übergangsbestimmungen: die Suche nach den Novellen-BGBl ergab keine VwGH-Treffer.
* Fassungen vor 2010 zu § 10 und vor 1994 zu § 17.
* Freie Tage außerhalb des Kalenders 2026/27.
* Verordnungen zu §§ 11 bis 13.
