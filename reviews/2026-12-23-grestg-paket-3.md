# GrEStG Paket 3: Bemessung, Gegenleistung, Wert, Tarif (§§ 4 bis 7, Rest § 18)

## Umfang

| Modul | Inhalt |
|---|---|
| `GrEStG/Gegenleistung` | § 5 (alle Fälle des Abs 1, Abs 2, 3, 4), finale Verknüpfung und Hypothek nach VwGH |
| `GrEStG/Grundstueckswert` | § 6 (Einheitswert, Untereinheit, besonderer Einheitswert, Grundstückswert, Nachweis) |
| `GrEStG/Bemessungsgrundlage` | § 4 (Abs 1 bis 5), Fassungen 2016, 1. 7. 2025, 24. 12. 2025 |
| `GrEStG/Tarif` | § 7 (Entgeltlichkeit lit a bis d, Stufentarif, Zusammenrechnung, Gesellschaften, Nacherhebung, Stiftungen, Jahresbeträge), § 204 BAO |
| `GrEStG/Uebergang` | § 18 Abs 2g (`nachlassteilungAlt`), Regeln `novelle2025` und `jahresbetraege2026`; Marke zu Abs 2t Z 1 |
| `GrEStG/Betriebsfreibetrag` | Deckel 0,5 Prozent (§ 7 Abs 1 Z 2 lit b) in drei Lesarten (`steuerBetrieb`, `steuerRest`) |
| `GrEStG/Steuer`, `GrEStG/Anteile`, `UmgrStG/Grunderwerbsteuer`, `PSG/Grunderwerb` | eine Rundung nach § 204 BAO, Stichtage, offene Immobiliengesellschaft; Stellen-Marken |
| `Fragen/Wohnungskauf` | zwei Fragen: Tausch zweier Wohnungen, Übernahme eines Kredits |

**Streng geprüfte Gesetze:** Eine Liste dafür gibt es im Projekt nicht (gesucht in `tools/`, `verify/`, `site/`, `.github/`, `stand/`); die Berichte
zu GBG und LiegTeilG führen nur den Lauf `tools/stellen.py --streng` über ihre Module. Ergebnis hier über `GrEStG/*.lean`:
96/96 Absätze, 349/349 Sätze, 0 Fehler, 0 Warnungen. `UmgrStG/Grunderwerbsteuer` hat keine GrEStG-Marken bekommen: Sie würden die dort
zitierten UmgrStG-Paragrafen in die strenge Prüfung ziehen; alle GrEStG-Stellen sind in den GrEStG-Modulen zugeordnet.

## Lesarten

* **Land- und Forstwirtschaft außerhalb des Personenkreises:** 3,5 Prozent (§ 7 Abs 1 Z 3); 2 Prozent vom Einheitswert nur in den Fällen des § 4 Abs 2.
* **lit b „vom Grundstückswert“:** Hauptlesart der unentgeltlich erworbene Grundstückswert ohne Abzug des Freibetrags (ErlRV 684 BlgNR 25. GP);
  Gegenlesarten: ganzer Wert, nur der steuerpflichtige Rest (`Betriebsfreibetrag.Deckellesart`).
* **§ 4 Abs 4 Land- und Forstwirtschaft:** bis 23. 12. 2025 Einheitswert (Wortlaut „von Abs. 3“), ab 24. 12. 2025 gemeiner Wert; Gegenlesart über
  `Sachverhalt.abs4Lesart`.
* **§ 7 Abs 1 Z 2 lit a „letzte fünf Jahre“:** der Tag fünf Jahre vorher zählt (vom 29. Februar zurück: der 28. Februar).
* **§ 4 Abs 5 Tausch:** jeder Erwerber für sich über `bemessung`, mit Personenkreis, Land- und Forstwirtschaft und Fassung.
* **§ 7 Abs 3:** bis 31. 3. 2026 (§ 18 Abs 2x Satz 3), maßgebend der Tag der Abgabenerklärung (Folgerung). BGBl. II Nr. 75/2026 verschiebt nur die
  §§ 10 bis 13, 15 und 16.
* **Rundung:** einmal am Ende je Steuerfall, kaufmännisch (§ 204 Abs 1 und 2 BAO, `Steuer.runden`); der Stiftungszuschlag erhöht „diese Steuer“ und
  wird mit ihr gerundet.

## Übergangsrecht

| Regel | Grundlage | Verhalten |
|---|---|---|
| §§ 4, 7 ab 2016 | § 18 Abs 2p Satz 1, Verwirklichung oder Tod | davor `none`; Wahl nach Satz 3 über `gewaehlt2016` |
| Grundstückswert | ebenso | davor `none` |
| § 4 Abs 4, § 7 lit c (3,5 %) | § 18 Abs 2w, Entstehung ab 1. 7. 2025 | `Tarif`: davor Wert, 0,5 %; `Anteile`, `UmgrStG`: davor `none` |
| § 4 Abs 4 bei Land- und Forstwirtschaft | § 18 Abs 2x Satz 1, ab 24. 12. 2025 | davor Einheitswert |
| § 1 Abs 2a alt | bis 30. 6. 2025 | danach `none` |
| § 7 Abs 2 | 2,5 % bis 2025; StiftEG-Bedingung ab 24. 12. 2025; 3,5 % ab 1. 1. 2026 (§ 18 Abs 2v) | vor 2016 `none` |
| § 7 Abs 3 | Aufhebung 1. 4. 2026 | ab 1. 4. 2026 `none` |
| § 3 Abs 1 Z 3 alt | § 18 Abs 2g, Tod vor dem 1. 8. 2008 | `Uebergang.nachlassteilungAlt` |

## Geänderte Ergebnisse

Gegenüber `main`; je Modul eine Zeile in `CORRECTIONS.md`.

| Modul | vorher | nachher |
|---|---|---|
| `GrEStG/Steuer` | je Teil abgeschnitten, jeder Tag | einmal gerundet; `steuer` vor 2016 `none` |
| `GrEStG/Anteile`, `UmgrStG/Grunderwerbsteuer` | jeder Tag, abgeschnitten | vor 1. 7. 2025 `none`, gerundet, offene Immobiliengesellschaft ohne Ergebnis |
| `PSG/Grunderwerb` | 3,5 % Zuschlag für jeden Tag | Satz und StiftEG-Bedingung je Fassung, vor 2016 `none` |
| `GrEStG/Betriebsfreibetrag` | kein Deckel; auch auf Z 2a anwendbar | Deckel 0,5 % (7 500 statt 11 250 Euro); nur Z 2 |

Die Beträge der bestehenden Beispiele und Fragen mit heutigem Tag bleiben.

## Geänderte Signaturen

* `GrEStG.Steuer.steuer (e) (verwirklicht) : Option Nat`; neu `betrag`, `milli`, `runden`, `stufenMilli`.
* `GrEStG.Anteile.Gesellschaft` mit `sonstigerSchwerpunkt`; `immobiliengesellschaft : Wertung`; `bemessung`, `satzPromille : Option Nat`;
  `steuer (v) (steuerschuld) : Option Nat`.
* `UmgrStG.Grunderwerbsteuer.Erwerb.immobiliengesellschaft : Wertung`; `grundlage`, `bemessung : Option _`; `steuer (e) (steuerschuld)`.
* `PSG.Grunderwerb.aequivalent (e) (steuerschuld)`, `steuerStiftung (e) (stiftEG) (verwirklicht) (steuerschuld)`, beide `Option Nat`.
* `Betriebsfreibetrag.steuerNachFreibetrag` entfällt: `steuerBetrieb (b) (lesart)`, `steuerRest (e) (befreit) (lesart)`.
* `Vermoegen.Belastung.stiftungGrundstueck (g) (vorerwerbe) (tag)`.
* Neu in den Paket-3-Modulen: `Gegenleistung.Hoehe`, `Sachverhalt.abs4Lesart`, `Tarif.zuschlagMilli`, `Tarif.vorerwerbeSumme : Option Nat`,
  `Tarif.nacherhebung (e) (verwirklicht) (erhoben)`, `Bemessungsgrundlage.tausch (a b : Sachverhalt)`.

## Nicht modelliert

* Grundstückswertverordnung (Pauschalwertmodell, Immobilienpreisspiegel): Beträge sind Eingaben, die Tabellen sind zu umfangreich.
* Bewertung der Leistungen nach dem BewG, Feststellung der Einheitswerte, Zerlegung.
* §§ 4 und 7 vor 2016 (dreifacher Einheitswert).
* Fälligkeiten der Jahresbeträge (§ 7 Abs 3 Satz 3 und 4).
* Zusammenrechnung, wenn Erwerbe nur von derselben Person und nur an derselben Einheit zusammentreffen (`vorerwerbeSumme = none`).
* Steuer auf den Rest nach der Befreiung der Z 2a; „gemischte Nutzung“ und „insbesondere“ des § 4 Abs 4 (dreiwertige Eingabe).
* Höhe der Nacherhebung bei § 3 Abs 1 Z 7 nur über den Vergleich mit der erhobenen Steuer (`Tarif.nacherhebung`); Berechnung der befreiten Teile
  liegt in `GrEStG/Ehewohnung`.

## Offen

* BMF-Praxis zum Deckel und zu § 7 Abs 3 nicht geprüft (Findok nicht abgefragt).
* `Grundstueckswert.grundstueckswertAm` kennt das Wahlrecht des § 18 Abs 2p Satz 3 nicht.
* § 7 Abs 3: die Gegenlesart, die an die Entstehung statt an die Abgabenerklärung anknüpft, wird nicht gerechnet.

## Rechtsprechung

Am 23. 12. 2026: VwGH-Rechtssätze zu § 4 (234, neueste 50 gelesen), § 5 (325, neueste 50, dazu Suchworte Umsatzsteuer, dauernde Lasten,
Meistbot), § 6 (13, alle), § 7 (14, alle); VfGH zu § 4 (5), § 5 (0), § 6 (5), § 7. Entscheidungstexte nicht durchsucht. OGH nur aus der
Vorbereitung eingeordnet.

## Mutation

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026, geänderte und neue Definitionen nach der Erledigung des Reviews, mit den ergänzenden Sätzen.

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `GrEStG/Steuer` | 29 | 28 | 1 |
| `GrEStG/Anteile` | 24 | 24 | 0 |
| `GrEStG/Bemessungsgrundlage` | 43 | 42 | 1 |
| `GrEStG/Gegenleistung` | 6 | 6 | 0 |
| `GrEStG/Betriebsfreibetrag` | 22 | 22 | 0 |
| `GrEStG/Tarif` | 84 | 82 | 2 |
| `PSG/Grunderwerb` | 3 | 3 | 0 |
| `UmgrStG/Grunderwerbsteuer` | 11 | 11 | 0 |
| `GrEStG/Uebergang` (`stichtag`, `anknuepfung`) | 119 | 119 | 0 |

Ohne gültigen Mutanten: `tausch`, `Hoehe.ausBeurteilung`, `UmgrStG…bemessung`. Überlebende, alle ohne Wirkung auf ein Ergebnis:
* `Steuer.milli`: 1 statt 0 Tausendstel Cent unter der Freigrenze (wird auf 0 gerundet).
* `familieLuf`: anderer Wert für Vorgänge, die kein Erwerb sind (dort nicht gefragt).
* `fuenfJahreVor` (zwei): Monatslänge eines anderen Jahres; für gültige Tage dasselbe Datum.

Aus Paket 3 unverändert: `GrEStG/Grundstueckswert` 10 von 11 (vertauschte Argumente von `Wertung.und`).

## Nicht geprüft

* Gate, Vollbau, Website, Linkprüfung (nicht Teil des Auftrags).
* Alte Fassungen nur so weit, wie die Stichtage sie brauchen.

## Gate

23. Dezember 2026, Stand `711a9eb4`: `verify/gate.sh` mit allen Spalten grün; die Negativkontrollen sind übersprungen (kein Prüfcode geändert).
