# GrEStG Paket 3: Bemessung, Gegenleistung, Wert, Tarif (§§ 4 bis 7, Rest § 18)

## Umfang

| Modul | Inhalt |
|---|---|
| `GrEStG/Gegenleistung` | § 5 (alle Fälle des Abs 1, Abs 2, 3, 4), finale Verknüpfung und Hypothek nach VwGH |
| `GrEStG/Grundstueckswert` | § 6 (Einheitswert, Untereinheit, besonderer Einheitswert, Grundstückswert, Nachweis) |
| `GrEStG/Bemessungsgrundlage` | § 4 (Abs 1 bis 5), Fassungen 2016, 1. 7. 2025, 24. 12. 2025 |
| `GrEStG/Tarif` | § 7 (Entgeltlichkeit lit a bis d, Stufentarif, Zusammenrechnung, Gesellschaften, Nacherhebung, Stiftungen, Jahresbeträge), § 204 BAO |
| `GrEStG/Uebergang` | § 18 Abs 2g (`nachlassteilungAlt`); Marke zu Abs 2t Z 1 |
| `GrEStG/Betriebsfreibetrag` | Deckel 0,5 Prozent (§ 7 Abs 1 Z 2 lit b) in `steuerNachFreibetrag` |
| `GrEStG/Steuer`, `GrEStG/Anteile` | Stellen-Marken |
| `Fragen/Wohnungskauf` | zwei Fragen: Tausch zweier Wohnungen, Übernahme eines Kredits |

**Streng geprüfte Gesetze:** Eine Liste dafür gibt es im Projekt nicht (gesucht in `tools/`, `verify/`, `site/`, `.github/`, `stand/`); die Berichte
zu GBG und LiegTeilG führen nur den Lauf `tools/stellen.py --streng` über ihre Module. Ergebnis hier über `GrEStG/*.lean`:
96/96 Absätze, 349/349 Sätze, 0 Fehler, 0 Warnungen. `UmgrStG/Grunderwerbsteuer` hat keine GrEStG-Marken bekommen: Sie würden die dort
zitierten UmgrStG-Paragrafen in die strenge Prüfung ziehen; alle GrEStG-Stellen sind in den GrEStG-Modulen zugeordnet.

## Lesarten

* **lit a und Land- und Forstwirtschaft:** Der Stufentarif gilt für den Grundstückswert nach § 6 Abs 1 Z 2. Ein unentgeltlich an Nicht-Angehörige
  erworbenes land- und forstwirtschaftliches Grundstück: kein Ergebnis (`Tarif.steuer`).
* **lit b „vom Grundstückswert“:** der ganze Wert, nicht der steuerpflichtige Teil.
* **§ 4 Abs 4 Land- und Forstwirtschaft:** bis 23. 12. 2025 Einheitswert (Wortlaut „von Abs. 3“), ab 24. 12. 2025 gemeiner Wert.
* **§ 7 Abs 1 Z 2 lit a „letzte fünf Jahre“:** der Tag fünf Jahre vorher zählt (Klemmregel für den 29. Februar).
* **§ 4 Abs 5 Tausch:** je Erwerber Gegenleistung gleich Hingegebenem, mindestens Grundstückswert des Erhaltenen.
* **§ 7 Abs 3:** bis 31. 12. 2026, maßgebend der Tag der Abgabenerklärung.
* **Rundung:** `Tarif` rundet nach § 204 Abs 1 BAO kaufmännisch.

## Übergangsrecht

| Regel | Grundlage | Verhalten |
|---|---|---|
| §§ 4, 7 ab 2016 | § 18 Abs 2p Satz 1, Verwirklichung oder Tod | davor `none`; Wahl nach Satz 3 über `gewaehlt2016` |
| Grundstückswert | ebenso | davor `none` |
| § 4 Abs 4, § 7 lit c (3,5 %) | § 18 Abs 2w, Entstehung ab 1. 7. 2025 | davor Wert, 0,5 % |
| § 4 Abs 4 bei Land- und Forstwirtschaft | § 18 Abs 2x Satz 1, ab 24. 12. 2025 | davor Einheitswert |
| § 1 Abs 2a alt | bis 30. 6. 2025 | danach `none` |
| § 7 Abs 2 | 2,5 % bis 2025; StiftEG-Bedingung ab 24. 12. 2025; 3,5 % ab 1. 1. 2026 (§ 18 Abs 2v) | vor 2016 `none` |
| § 7 Abs 3 | Aufhebung 1. 1. 2027 | ab 2027 `none` |
| § 3 Abs 1 Z 3 alt | § 18 Abs 2g, Tod vor dem 1. 8. 2008 | `Uebergang.nachlassteilungAlt` |

## Geänderte Ergebnisse

| Modul/Norm | vorher | nachher | Vorschrift |
|---|---|---|---|
| `Betriebsfreibetrag.steuerNachFreibetrag`, § 3 Abs 1 Z 2, etwa Grundstückswert 1 500 000 Euro, Freibetrag 900 000 Euro, Angehörige | 11 250 Euro | 7 500 Euro | § 7 Abs 1 Z 2 lit b Satz 1 |
| dieselbe Funktion mit Freibetrag und Bemessungsgrundlage bis 1 100 Euro | Stufentarif (Cent-Beträge) | 0 | § 3 Abs 1 Z 1 lit a |

Die veröffentlichten Beispiele (etwa die Frage zum Betrieb der Mutter, 500 Euro) bleiben. Alle Fälle mit Rest bis 250 000 Euro bleiben.

## Geänderte Signaturen

* `Betriebsfreibetrag.steuerNachFreibetrag` hat den Parameter `z2 : Bool` (Z 2 mit Deckel, Z 2a ohne).

## Nicht modelliert

* Grundstückswertverordnung (Pauschalwertmodell, Immobilienpreisspiegel): Beträge sind Eingaben, die Tabellen sind zu umfangreich.
* Bewertung der Leistungen nach dem BewG, Feststellung der Einheitswerte, Zerlegung.
* §§ 4 und 7 vor 2016 (dreifacher Einheitswert).
* Fälligkeiten der Jahresbeträge (§ 7 Abs 3 Satz 3 und 4).
* Höhe der Nacherhebung bei § 3 Abs 1 Z 7 nur über den Vergleich mit der erhobenen Steuer (`Tarif.nacherhebung`); Berechnung der befreiten Teile
  liegt in `GrEStG/Ehewohnung`.

## Offen

* **Rundung in `GrEStG/Steuer` und den älteren Modulen** schneidet ab (§ 204 Abs 1 BAO rundet kaufmännisch). `Tarif` rundet richtig; beide liegen
  höchstens 1 Cent auseinander (`grest_rundung_gegen_abrunden`). Angleichung als eigener Schritt, weil sie Beispiele anderer Module berührt.
* `PSG/Grunderwerb.steuerStiftung` hat keinen Stichtag und gibt 3,5 Prozent auch für frühere Vorgänge aus; `Tarif.zuschlag` rechnet nach Fassung
  (`grest_stiftung_wie_psg` für 2026). Das ältere Modul ist nicht geändert.
* `Anteile.steuer` und `UmgrStG/Grunderwerbsteuer.steuer` haben keinen Stichtag; `Bemessungsgrundlage` ist ab 1. 7. 2025 mit ihnen gleich
  (`grest_bemessung_wie_anteile`, `grest_bemessung_wie_umgruendung`), davor gilt `Tarif.steuer`.

## Rechtsprechung

Am 23. 12. 2026: VwGH-Rechtssätze zu § 4 (234, neueste 50 gelesen), § 5 (325, neueste 50, dazu Suchworte Umsatzsteuer, dauernde Lasten,
Meistbot), § 6 (13, alle), § 7 (14, alle); VfGH zu § 4 (5), § 5 (0), § 6 (5), § 7. Entscheidungstexte nicht durchsucht. OGH nur aus der
Vorbereitung eingeordnet.

## Mutation

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026, nach den ergänzenden Sätzen.

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| Gegenleistung | 29 | 29 | 0 |
| Grundstueckswert | 11 | 10 | 1 |
| Bemessungsgrundlage | 57 | 54 | 3 |
| Tarif | 110 | 107 | 3 |
| Betriebsfreibetrag, nur `steuerNachFreibetrag` | 27 | 26 | 1 |
| Uebergang, nur `nachlassteilungAlt` | 6 | 6 | 0 |

Überlebende:
* Grundstueckswert: vertauschte Argumente von `Wertung.und` (symmetrisch).
* Bemessungsgrundlage: vertauschte Tage in `wahlrecht2016` (symmetrisch); weggelassene Steuerschuld in `neu .reform2016` (die Regel knüpft an
  Verwirklichung oder Tod an); angenommene Gegenleistung 1 statt 0 (unter der Mindestbemessung).
* Tarif: drei Mutanten am Testhelfer `schenkung` (ohne rechtlichen Gehalt).
* Betriebsfreibetrag: `befreit = 1` statt 0 (beide Zweige liefern dort dasselbe).

## Nicht geprüft

* Gate, Vollbau, Website, Linkprüfung (nicht Teil des Auftrags).
* Alte Fassungen nur so weit, wie die Stichtage sie brauchen.
