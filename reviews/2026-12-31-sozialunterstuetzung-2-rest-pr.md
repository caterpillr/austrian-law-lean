# Semantische Prüfung: Sonderbedarfe Salzburg und NÖ Wohnbeihilfenverordnung 1990

Geprüft: `AustrianLawLean/SbgSUVSB/Sonderbedarfe.lean`, `AustrianLawLean/NOeWBV1990/{Wohnbeihilfe,Tabelle}.lean`,
`AustrianLawLean/Fragen/Sozialunterstuetzung2Rest.lean`, gegen die gespeicherten RIS-Texte (geltende und frühere
Fassungen) und die gespeicherten Entscheidungstexte. Zuerst wurden Antworten und Randtage allein aus dem Text notiert,
dann wurde das Modell gelesen. Kein Lean-Lauf.

## Abgeglichen und in Ordnung

* Anmietungsobergrenzen § 5 Abs 4 Z 2: alle 72 Werte gleich dem Text.
* NÖ Anlage 1: alle 616 Zellen und 56 Spannen maschinell mit dem Text verglichen, keine Abweichung, keine Lücke.
* Grenzen: Miete 585,00 ja / 585,01 nein; § 1 Abs 3 (7 Euro nein); § 5 (20,00 nein, 20,01 ja); Schulmittel 30.6. nein,
  1.7. ja, 31.10.2026 (Samstag) ja, 1.11. und 2.11. offen, 3.11. nein; Geburt 15.3.2026: 1.5. nein.
* § 1 Abs 2 früher (bis 8.5.2025): nur der Verweis Z 4 statt Z 6 SUG. Dass das Modell ohne Stichtag rechnet, ist richtig.
* Die drei Stellen ohne Wirkung (beide § 0, § 2 Salzburg bzw. § 8): § 0 ohne Regel; § 2 nur Form (ausgewiesen); § 8
  hat Wirkung (Geltung ab 1.1.2021), siehe 2.2.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zu Text oder Prosa)

1. `SbgSUVSB.beibehaltung`: § 7 sagt „nur dann“. `beibehaltung ja = ja` macht die notwendige Bedingung hinreichend,
   gegen den eigenen Docstring. Richtig: `nein => nein`, sonst `offen`; Beispiel `beibehaltung ja = offen`.
2. Kopf `Sonderbedarfe`, „Geltungsbeginn“: „für Daten davor sagt das Modell nichts“ stimmt nicht.
   `schulmittelAntragszeit ⟨2020, 8, 1⟩` ist `ja`. Richtig: vor 2021 kein Ergebnis, oder den Satz auf die Funktionen
   beschränken, die einen Stichtag prüfen (`geburtAntragFrist`, `haftungUebernehmbar`).
3. Derselbe Kopf sagt, § 1 in der früheren Fassung sei gelesen und gleich; „Nicht modelliert“ sagt „nicht gelesen“, der
   Docstring von `haftungUebernehmbar` ebenso zu § 5. Beide Fassungen liegen vor; die zwei Stellen berichtigen.
4. Kopf `Wohnbeihilfe`: „Rechtsprechung: keine Entscheidung zu dieser Verordnung gefunden … nicht abgefragt“ ist falsch.
   Einzuarbeiten (Abschnitt `## Rechtsprechung`):
   * VwGH 27.2.1996, 93/05/0231, ECLI:AT:VWGH:1996:1993050231.X00: gibt § 2 Abs 4 (Fassung LGBl 8304/2-0, gleich dem
     heutigen Wortlaut: tatsächliche Laufzeit, mindestens 20 Jahre) wieder; Aufhebung wegen Verletzung des
     Parteiengehörs, keine Auslegung des Abs 4. Der Sachverhalt zeigt die Umlegung nach Fläche (Aufwand je m² mal
     angemessene Fläche) und stützt damit die Lesart von `umgelegt`, ohne sie als Rechtssatz zu tragen.
   * VwGH 27.2.1996, 93/05/0230, ECLI:AT:VWGH:1996:1993050230.X00: nennt die „in § 4 VO geregelte
     Höchstbewilligungsdauer von einem Jahr“ und hält es deshalb für sachgerecht, eine Einmalzahlung auf die Periode
     zu verteilen (Einkommen nach dem WFG). Ändert `bewilligungsdauerZulaessig` nicht.
   * VwGH 1999/05/0062 (27.4.1999) zitiert im Kopf § 5 Abs 2 der Verordnung; den gibt es heute nicht. Also gab es
     andere Fassungen; „das RIS nennt keine frühere“ so stehen lassen, aber nicht als „es gab keine“ lesen.
5. Kopf `Tabelle`: „Die Funktionen in `…Wohnbeihilfe` geben für einen Stichtag vor diesem Tag `none`“. Nur
   `bewilligtAm` hat einen Stichtag.
6. `frage_sbg_haftung_hallein_zwei_personen`: Das Ermessen wird mit „§ 5 Abs 4 Schlussteil“ belegt. Der Schlussteil
   betrifft die Schadloshaltung. Richtig: § 5 Abs 4 Eingang („können“) und § 1 Abs 1 (kein Rechtsanspruch).
7. Docstrings `geburtAntragFrist`, `schulmittelAntragszeit`: „Der Kalender reicht für 2026 bis 2027“. `fristendeAvg33`
   nutzt `argKalender`, der für jedes Jahr rechnet. Satz streichen.

## Klasse 3 (nicht oder zu weit modelliert)

1. § 5 frühere Fassung (1.1.2021 bis 18.1.2023) liegt vor und ist nicht eingearbeitet. Nur die Spalte Tamsweg weicht
   ab (Cent, 1 bis 11 und ab 12): 40700, 48100, 59200, 66600, 74000, 81400, 85100, 88800, 92500, 96200, 99900, 103600.
   Für Anträge von 1.1.2021 bis 31.12.2022 damit rechnen (§ 9 Abs 1), davor `none`. Sätze: Tamsweg 1 Person 2022 bei
   40700 ja, 40701 nein; 2023 bei 44000 ja. Heute gibt das Modell auch bei Vertragsschluss vor der Zusage `none`,
   obwohl § 5 Abs 2 gleich geblieben ist.
2. § 1 Abs 2 Satz 1 (Subsidiarität: keine Leistung, soweit durch Hilfen, Einkommen, Vermögen oder Dritte gedeckt) ist
   weder Eingabe von `haftungUebernehmbar`/`hausratLeistung` noch unter „Nicht modelliert“ genannt. Ausweisen oder als
   Wertung führen.
3. `nurAnteilig` ist die Identität (wie auch `beibehaltung`): kein Modell. § 6 Abs 4 sagt „nicht in voller Höhe“; entweder
   streichen und unter „Nicht modelliert“ führen oder eine echte Folge („volle Höhe“ `nein`) angeben.
4. NÖ § 2 Abs 4 (mindestens 20 Jahre) und Abs 7 (Kürzung im Verhältnis der Zahlung) stehen als „nicht modelliert“
   beim NÖ WFG bzw. ohne tragenden Grund. Beide sind rechenbar (`max laufzeit 20`; anteilig, mit `none` bei Rest wie
   sonst). § 2 Abs 4 steht in dieser Verordnung.
5. `beihilfe`: `nahestehend` ist von `personen` unabhängig; `personen = 1, nahestehend = 5` ergibt still 100 m².
   Unmögliche Eingabe (`personen ≤ nahestehend`) mit `none` abfangen.
6. `frage_noe1990_kuerzung_jungfamilie_ja`: Alter unter 35 und versorgungsberechtigtes Kind stehen nur in der Frage;
   der Satz rechnet bloß `.um30`. Die Antwort „Ja“ so fassen, dass das Modell die Einstufung als Eingabe nimmt, oder
   die Voraussetzungen der lit a modellieren.
7. Fristende: Nach § 1 Abs 1 handelt der Träger als Träger von Privatrechten; näher als § 33 Abs 2 AVG liegt § 903
   ABGB, den der Kopf „nicht erwogen“ nennt. Das Ergebnis `offen` kann bleiben, die Begründung sollte beide nennen.
8. § 3 und § 4 Abs 2: nur „obsorgeberechtigte Personen“ können ansuchen; bei § 3 weder Eingabe noch ausgewiesen.
   Ebenso nicht ausgewiesen: § 6 Abs 1 erfasst auch Möbel und „unbedingt erforderliche“ Reparaturen.

## Klasse 4 (Unschärfen)

1. `geburt_schwelle`, `waschmaschine_gdw`, `uebersiedlung_hoechstens_richtsatz` entfalten nur die Definition und sind
   nicht so gekennzeichnet.
2. Kopf: Wertungen „mit der Voreinstellung `offen`“; die Signatur hat keine Voreinstellung.
3. Befund „exakt nur bei einem durch 8 teilbaren Vielfachen des Richtsatzes“: richtig „nur wenn der Richtsatz in Cent
   durch 8 teilbar ist“.
4. `geburtAntragFrist` hat kein Beispiel im Modul; die Antwort „bis 30. April 2026“ ist nur mit dem 1.5. belegt.
   Ergänzen: 30.4. `ja`; Geburt 15.4.2026: 31.5. `ja`, 1.6. `offen`, 2.6. `nein`.
5. `bewilligungsdauerZulaessig` ist auch bei `bis` vor `von` wahr.
6. Frage zu § 5 NÖ: „neu berechnet“ besser „geändert“ (der Text spricht von der Änderung der Höhe).

## Lean-Aussagen

Keine leeren Voraussetzungen gefunden. `miete_ueber_grenze_nein`, `haftung_vor_2023_none`,
`beihilfe_hoechstens_aufwand` und `darlehen_begrenzt` sind erfüllbar (`darlehen_begrenzt` nur für den Fall vor der
Benützungsbewilligung; der andere Fall steht als Beispiel).

## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 | `beibehaltung`: `nein` bleibt `nein`, sonst `offen`; Beispiel ergänzt |
| 2.2 | Kopf „Geltungsbeginn“ neu; `schulmittelAntragszeit` gibt vor 2021 `offen` |
| 2.3 | Widersprüchliche „nicht gelesen“-Stellen berichtigt |
| 2.4 | Abschnitt „Rechtsprechung“ mit den drei VwGH-Erkenntnissen (an den gespeicherten Texten geprüft) |
| 2.5, 2.6, 2.7 | Text berichtigt |
| 3.1 | Frühere Spalte Tamsweg eingearbeitet (`tamswegFrueher`, `obergrenzeAm`), Grenzbeispiele |
| 3.2, 3.8 | Unter „Nicht modelliert“ ausgewiesen |
| 3.3 | `nurAnteilig` gestrichen, § 6 Abs 4 unter „Nicht modelliert“ |
| 3.4 | `tilgungsdauerJahre` (§ 2 Abs 4); § 2 Abs 7 bleibt ausgewiesen (Rundung nicht geregelt) |
| 3.5 | `beihilfe` gibt bei unmöglicher Personenzahl `none` |
| 3.6 | Antwort nennt die Einstufung als Eingabe |
| 3.7 | § 903 ABGB im Kopf genannt, Ergebnis bleibt `offen` |
| 4.1 bis 4.6 | Ausgewiesen, Text berichtigt, Randbeispiele ergänzt, `bewilligungsdauerZulaessig` prüft auch die Reihenfolge |
