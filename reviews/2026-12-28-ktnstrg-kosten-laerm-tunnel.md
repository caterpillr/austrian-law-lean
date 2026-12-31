# Semantisches Review ktnstrg-kosten-laerm-tunnel (28.12.2026)

## Klasse 1 (falsches Ergebnis)
1. KtnStrG/Tunnel + VbgStrG/Tunnel `speicherung`: verarbeitet, `.offen`, <=72 h gibt `.erlaubt`, die Verfeinerung `.nein` gibt `.offen`. Norm § 63a Abs 6 / § 40 Abs 5: "so lange aufbewahrt ..., als dies ... erforderlich ist. Anschließend ... unverzüglich zu löschen". Vorschlag: `.offen`; Beispiel `speicherung 60 true .offen` anpassen.
2. Einreihung `bescheidInHoechstfrist` (§ 60 Abs 1 "längstens binnen sechs Monaten"): Höchstfrist der Behörde wird still verschoben (beide Regeln rücken; Antrag 1.5.2026, Bescheid 2.11. = ja). AGENTS "Höchstfristen": offene Lesart. Vorschlag: `rechtzeitigMitOderOhneVerschiebung` (2.11. = offen), Beispiel anpassen.
3. Kostentragung `radwegGemeinde` (§ 16 Abs 2 Satz 3): "Verlaufen Trassen ... über Straßen anderer Straßenkategorien, richtet sich die Kostentragungspflicht nach dem überwiegenden Verkehrsinteresse." Kein Eingang, liefert dort trotzdem 1/3. Vorschlag: Eingabe `ueberAndereStrasse`, dann `none`.
4. Kostentragung `ortsMehrkostenGemeinde` vor 1.7.2023 (LKT40011358): "Gehsteige, ausgenommen Gehsteige auf Brücken bis zu einer Breite von 1,5 m"; Modell und Befund sagen "ganz" ohne diese Ausnahme (und ohne "bei Führung außerhalb entbehrlich"). Vorschlag: Eingabe oder ausdrückliche Annahme in Docstring/Befund/Nicht modelliert.
5. Laerm `planUeberpruefungBis` (LKT40011402 "mindestens aber alle fünf Jahre nach ... Erstellung"): liefert erstellt+5, Docstring sagt "nächste Überprüfung"; erstellt 2008, Stand 2019 gibt 2013. Vorschlag: "erste Überprüfung" nennen oder den nächsten Termin >= stand rechnen.

## Klasse 2 (überzogen/unbelegt)
6. Köpfe Kostentragung und Einreihung, Abschnitt Rechtsprechung, und PRUEFBLATT 3: "VwGH ... je 0 Treffer" ist falsch. Die RIS-Norm heißt `LStG Krnt 2017`: 3 VwGH-Rechtssätze, davon zu § 60: Ra 2021/06/0098 (22.7.2021: Nichteigentümer hat keine Parteistellung; § 58 LStG 1991 auf § 60 Abs 1 übertragbar) und Ro 2018/06/0001 (17.12.2021, Grundablöse, §§ 37, 60). Vorgänger: `LStG Krnt 1991` 92 Treffer, § 58 (= heute § 60) 11, § 4 2; §§ 25, 26, 33 0. Vorschlag: Abschnitt neu, beide Rechtssätze lesen und einbauen (Parteistellung zu "Antrag eines Beteiligten").
7. Fragen `frage_ktn_bescheid`: "am 3. Dezember 2026 abgelaufen". Die Frist endet Di 1.12.2026. Außerdem "ohne unnötigen Aufschub" nennen.
8. Laerm Befund "Aus den §§ 68 und 69 kann niemand ein subjektives Recht ableiten": § 69 Abs 6 ("Durch Abs. 1 bis 5 ... subjektiv-öffentlichen Rechte") gilt nur für § 69. § 68 streichen.
9. Laerm `kartenjahr_nicht_frueher`: Docstring "Der Termin liegt nie vor dem gefragten Tag", bewiesen ist nur das Jahr. Docstring kürzen oder Datumssatz beweisen.
10. Laerm `massnahmenNoetig`: dreimal `.nein` gibt `.nein`; § 69 Abs 5 sagt nur "sind ... vorzusehen, wenn" (hinreichend). Vorschlag: `.offen` oder Name/Docstring "Pflicht nach Abs 5".
11. Einreihung Kopf "Die Funktionen nehmen den Tag ... sagen vor dem 10.3.2017 none": gilt nicht für `auflageAusreichend`, `abloeseVerlangbar`.
12. Kostentragung `radwegErhaltung`/`Erhaltungskosten` "Wer ... erhält und bezahlt", `.nachVereinbarung`: § 16 Abs 7 Satz 2 lässt die Vereinbarung nur die Kosten ändern, die Erhaltungspflicht (Satz 1) bleibt. Docstring: nur Kostentragung; Wiederinstandsetzung (Abs 6) ausgenommen.

## Klasse 3 (Lücken)
13. `ortsMehrkostenGemeinde` § 26 Abs 2: nur Mehrkosten "der Herstellung und des Grunderwerbes" (nicht Erhaltung); Docstring und `frage_ktn_ortsmehrkosten` sagen das nicht, Frage auch nicht "ohne Verlangen nach Abs 3".
14. Laerm `hauptverkehrsstrasse`: § 66 lit g verlangt "öffentliche Straßen im Sinne des § 3 Abs. 1"; weder Eingabe noch Annahme (Autobahnen fielen mit `true` durch).
15. § 60 Abs 4: Frist läuft auch ab Rechtskraft "der Entscheidung nach Abs. 2 letzter Satz" (Gericht); Docstring/Parameter nennen das nicht klar.
16. COVID-19-VwBG (Hemmung von Entscheidungsfristen 2020) zu § 60 Abs 1 nicht unter "Nicht modelliert".

## Klasse 4 (Stil)
17. `zustaendig33` Docstring "(ab 1.7.2023)", rechnet ab 2017; Bezirksstraßen der alten Fassung nicht erwähnt.
18. Einreihung: Kommentar "Fristende am Wochenende" (2.11.2026 ist Montag, 2.5.+6 Monate ohne Verschiebung); "(nach einem Werktag)" unverständlich; ungenutztes `let stichtag`.

## Geprüft ohne Fund
PRUEFBLATT: § 72 (nennt § 63a nicht), § 73 (nur Verweisfassungen), § 4/25/60 ohne frühere Fassung, § 63a erst ab 1.7.2023 (Abruf 2018: nichts), Vbg alt inhaltlich gleich im modellierten Teil. Schwellen 3/6 Mio, Kartentermine, § 16 Abs 1/4, § 25, § 26 Abs 3/4, § 27, § 33, Grenztag 1.7.2023 stimmen.

## Erledigung

Die Zahl zum Vorgängergesetz in Fund 6 (`LStG Krnt 1991`) wurde nicht nachgeprüft; die Köpfe sagen, dass dessen Rechtsprechung nicht gelesen ist.

| Fund | Erledigung |
|---|---|
| 1 | `speicherung` in `KtnStrG/Tunnel.lean` und `VbgStrG/Tunnel.lean`: verarbeitet und `.offen` gibt `.offen`; Beispiele angepasst. |
| 2 | Alle vier Fristen in `KtnStrG/Einreihung.lean` über `rechtzeitigMitOderOhneVerschiebung`; Beispiel 1. 5. / 2. 11. 2026 jetzt `offen`. |
| 3 | `radwegGemeinde`: Eingabe `andereStrassenkategorie`, dann `none`. |
| 4 | `ortsMehrkostenGemeinde`: Eingabe `schmalerBrueckengehsteig`, alte Fassung dann `none`; Befund ergänzt. |
| 5 | Umbenannt in `erstePlanUeberpruefungBis`, nur die erste Überprüfung. |
| 6 | Rechtsprechungsabschnitte mit der richtigen Abkürzung `LStG Krnt 2017` neu; Ra 2021/06/0098 als `parteistellung` und `nichteigentuemer_keine_partei`; Ra 2018/06/0263 und Ro 2018/06/0001 im Kopf. |
| 7 | Antwort nennt den 1. Dezember 2026. Der „unnötige Aufschub“ ist nicht Teil der Frage, die nach der Höchstfrist geht. |
| 8 | Befund in `KtnStrG/Laerm.lean` auf § 69 Abs 6 beschränkt. |
| 9 | Docstring von `kartenjahr_nicht_frueher` sagt nur das Jahr. |
| 10 | `massnahmenNoetig`: ohne ein `ja` ist das Ergebnis `offen`. |
| 11 | Kopf von Einreihung nennt die zwei Funktionen ohne Tag. |
| 12 | Docstring von `radwegErhaltung`: nur Kostentragung, Abs 6 nicht erfasst. |
| 13 | Docstring, Frage und Befund nennen Herstellung und Grunderwerb; die Frage schließt das Verlangen nach Abs 3 aus. |
| 14 | `hauptverkehrsstrasse`: Eingabe `strasseNachPar3`. |
| 15 | Docstring von `einreihungFristgerecht` nennt beide Rechtskraft-Fälle. |
| 16 | COVID-19-Fristen unter „Nicht modelliert“. |
| 17 | Docstring von `zustaendig33` berichtigt, Bezirksstraßen erwähnt. |
| 18 | Beispielkommentare neu; das `let stichtag` bleibt mit Kommentar, weil es den Fassungsstichtag benennt. |
