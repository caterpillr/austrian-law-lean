# Review: Bgld. Gemeindebedienstetengesetz 1971, §§ 3 Abs 8, 8, 11, 18a, 22, 27, 45

Unabhängige Gegenprüfung: zuerst Gesetzestext und Fragen, dann das Modell. Keine RIS- oder Webabfragen. Keine Rechtsauskunft.
Die Beträge, die Stichtage des § 22 (2015, 1. November 2015), § 27 Abs 2, § 3 Abs 8 und die nachgerechneten Daten der Fragen stimmen.

## Funde

1. **Klasse 1: § 8 „sowie“ ist keine offene Lesart.** `BgldGBedG/Dienstverhaeltnis.lean`, `Lesart`, `definitiv`,
   `bgld_lesarten_unterscheiden_bei_pruefung_frueh`, Kopf (Lesarten, Befunde). „nach vier Jahren sowie nach erfolgreicher
   Ablegung“ verlangt beides. `alternativ` gibt `definitiv` ohne Prüfung.
   Fix: `definitiv = ansuchen && vierJahre && pruefung`; Typ, Satz und Befund streichen, Frage, Modultabelle, ABGLEICH und PR anpassen.
2. **Klasse 2: feststehend verspätet bleibt `offen`.** `rechtzeitig`, `bgld_rechtzeitig_nie_nein`. Ein Abschluss Jahre nach
   Fristende ist nicht rechtzeitig, auch wenn das Gesetz keine Folge nennt. Offen ist nur eine mögliche Verschiebung
   (1. September 2024 ist ein Sonntag).
   Fix: `ja` bis Fristende, `offen` bis zum nächsten Werktag (Grundlagen/Fristende), danach `nein`; Satz und Befund ersetzen.
3. **Klasse 3: `Zusammentreffen.additiv` widerspricht dem Aufbau.** § 11 Abs 5 Z 1 lit b steht unter „höchstens drei Jahre“.
   Fix: nur `gemeinsam`; `bgld_lesarten_verschieden` durch einen Satz zur Kappung ersetzen. Frage und Beispiele ändern sich im Ergebnis nicht.
4. **Klasse 2: Frage ohne Voraussetzung.** `Fragen/GemeindebedienstetenBgld.lean`, `frage_bgld_gbedg_grundausbildung`: „zu arbeiten
   begonnen“ trifft auch Vertragsbedienstete, für die § 11 nicht gilt.
   Fix: „Sie sind seit 1. September 2020 Gemeindebeamtin … 400 Tage in Beschäftigungsverbot und Karenz nach dem MVKG“.
5. **Klasse 2: Funktion ohne Modell und falsche Begründung.** `Entschaedigungen.lean`, `verguetungAm`: beide Zweige `none`, das
   Datum wirkt nicht. Docstring („ab 2026 `none`“), Satzname `bgld_verguetung_nach_2025_offen` (prüft Juni 2025) und `@key … abs4`
   passen nicht. Im Kopf ist der Satz „ist im Titel nicht genannt“ unverständlich.
   Fix: `verguetungAm` und Satz streichen, Abs 4 nur als `@nicht-modelliert` („Betrag seit 2011 an das Gehalt gebunden, Anpassungen
   nicht gelesen“); Frage auf `verguetungCent` und Prosa stützen.
6. **Klasse 2: nicht abgefragte Rechtsprechung als „kein Treffer“.** Köpfe `Entschaedigungen.lean` (§ 3 Abs 8, § 18a) und
   `Einmalzahlung.lean` (§ 45) verweisen auf eine Abfrage, die nur §§ 8 und 11 betraf; das Prüfblatt sagt „nicht abgefragt“.
   Fix: „Rechtsprechung nicht abgefragt“.
7. **Klasse 3: § 46a Abs 3 fehlt.** § 154 Bgld. GemBG 2014 ist auf die Ausbildung der Gemeindebeamten anzuwenden; er ist nicht
   gelesen. Fix: in `Dienstverhaeltnis.lean` unter „Nicht modelliert“ nennen (kann die Grundausbildung berühren).
8. **Klasse 3: Beschäftigungsausmaß nur in ganzen Prozent.** `Einmalzahlung.betragCent`: 25 von 40 Stunden (62,5 %) ist nicht
   eingebbar. Fix: Stunden und Vollzeitstunden als Eingaben, Rundung als Annahme, oder die Grenze bei den Lesarten ausdrücklich nennen.
9. **Klasse 4: Freistädte.** § 45 Abs 1 gilt ausdrücklich auch für den IV. Teil (Eisenstadt, Rust). Fix: im Kopf von
   `Einmalzahlung.lean` nennen; Prüfblatt Zeile „§§ 38 bis 42 no effect“ berichtigen.
10. **Klasse 4: Prosa.** `Mehraufwand.lean`: „Fassung vom 15. November 2015“ soll „1. November 2015“ heißen.
    `Dienstverhaeltnis.lean`: „verspäteteten“. `frage_bgld_gbedg_mehraufwand`: „nicht gesehen“ soll „nicht bekannt“ heißen.
11. **Klasse 4: Prüfblatt.** Es behauptet Vermerke „im Kopf“ zu GemBÜG 2014 und COVID, die in keinem Modul stehen, und für
    `verguetungAm` „2025 ja“, obwohl immer `none` kommt. Fix: Vermerke nachtragen oder Zeilen berichtigen.

## Nachgelesene „no effect“-Zeilen

§ 9 und § 13: keine Folge für die Module. §§ 38 und 46/46a: siehe Funde 7 und 9.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (§ 8 „sowie“) | Lesart gestrichen, beide Voraussetzungen verlangt |
| 2 (verspätete Grundausbildung) | `ja` bis zum Fristende, `offen` bis zum Ende nach § 33 Abs 2 AVG, danach `nein` |
| 3 (Zusammentreffen) | nur die gemeinsame Obergrenze |
| 4 (Frage) | Gemeindebeamtin und Beschäftigungsverbot nach dem Gesetz genannt |
| 5 (`verguetungAm`) | Funktion und Satz gestrichen, Abs 4 als nicht modelliert |
| 6 (Rechtsprechung) | „Nicht abgefragt“ |
| 7, 8, 9, 10 | § 46a Abs 3 unter „Nicht modelliert“, Grenze ganzer Prozent und Freistädte im Kopf, Datum berichtigt |
| 11 | Prüfblatt berichtigt |
