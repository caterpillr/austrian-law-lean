# Review: Salzburg, Sitzungsgeld und § 23a-Grenzwerte (30. 12. 2026)

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-bezuege-sbg-kollegialorgane-grenzwerte-pr.md`.

Kurz: Zahlen der vier Tabellen, Prozentsätze und Stichtage stimmen. Zu beheben: eine zu Unrecht offene Richterfrage, eine falsche Aussage zur Rundung 2018, zwei falsche oder unvollständige Fragen-Antworten und mehrere falsche Kopfaussagen.
Kürzel: S = `SbgKoSEG/Sitzungsgeld.lean`, B = `SbgBezGrenz/Beitragsgrenzen.lean`, F = `Fragen/SbgBezuegeKollegialorgane.lean`.

## Funde Klasse 1 (falsches Ergebnis oder falsche Aussage)

1. S `sitzungsgeldCent .richterVorsitz`, `kosb_richter_vorsitz_offen`, Kopf „Annahmen“: gibt `none`. LSB40029180: „eine Erhöhung nach dem ersten Satz findet nicht statt“. Der erste Satz betrifft nur Vorsitzende, der Vorsitzende ist Mitglied. Eigene Antwort: 600 Euro bei 300 Euro (als Richter bestellt). Ausnahme bleiben die Vorsitzenden (Stellvertreter) der Grundverkehrskommissionen, der Grundverkehrslandeskommission und des Vergabekontrollsenates (anderes Gesetz, dort `none`).
2. S Befunde Punkt 1: „Die Rundung hat sich am 28. 8. 2018 und am 18. 2. 2025 geändert“. Falsch für 2018: Abs 4 ist in LSB40002286 und LSB40021377 wortgleich. Geändert wurde 2018 nur lit a. `rundenCent` und Kopfzeile „Abs 4 wie 2018“ sagen das selbst richtig.
3. F `frage_richter_salzburg` (und S `Stellung.richterMitglied`): „Ja“ ohne die Bedingung „und als solche zu Mitgliedern bestellt worden sind“ (LSB40029180). Ein Richter, der nicht als Richter bestellt ist, bekommt nach Abs 2 z. B. 195 Euro. Bedingung in Frage, Antwort und Doc-Kommentar aufnehmen.
4. S „Geltungsbeginn“: „Vor dem 1. 1. 2002 gibt jede Funktion `none`“ und Kopfzeile „§ 1 Abs 4 vor 1. 1. 2002 … nicht gelesen“. `ausgeschlossen` antwortet ab 1. 7. 1998 (LSB12012486).
5. S `kosb_runden_2020`, Doc: „65,065 Cent“. Richtig: 1001 × 65 % = 650,65 Cent; gerundet auf 10 Cent 650.
6. F `frage_sprung_salzburg`: „rund 954 Euro“. Der Satz beweist 954,789 Euro, also rund 955 Euro.
7. F `frage_luecke_salzburg`, `frage_sprung_salzburg`: „Sie erhalten in Salzburg einen Ruhebezug“. § 23a Abs 1 gilt nur für Bezüge „nach diesem Gesetz oder nach früheren Bezügegesetzen des Landes“ (und nach Abs 2 für darauf verweisende Vorschriften), nicht für jeden Ruhebezug. Die Bedingung fehlt auch im Kopf von B als Annahme.
8. B „Nicht modelliert“, Sonderzahlung: „Die Halbierung von Cent-Grenzen … lässt die Rundung offen“. Trägt nicht: Für ganze Cent ist `2 * b` gegen die Grenze eindeutig (2026: 3.182,62 liegt „unter“ 3.182,625, 3.182,63 ist „ab“ 3.182,63). Rechnen oder den Grund ersetzen.
9. B „Nicht modelliert“: „Bezugsfortzahlung und die Ausnahmen nach § 23a Abs 2“. Abs 2 (LSB40018689) nennt keine Ausnahme, sondern erweitert: „Abs 1 gilt auch für Ruhe- und Versorgungsbezüge …“.

## Funde Klasse 2 (fehlende Bedingung oder nicht markierte Lesart)

10. S `rundenCent`, `sitzungsgeldCent`: Seit 18. 2. 2025 rundet Abs 4 den „Auszahlungsbetrag“, vorher „Das Sitzungsgeld“. Das Modell rundet je Sitzungstag; das ist eine nicht genannte Lesart. Beispiel: zweimal 650,65 Cent ergibt je Tag 1302, auf die Summe 1301.
11. S `kosb_ausschluss_vorher`, Befunde Punkt 2: Vor 2025 heißt es „Bediensteten des Landes“ (LSB12012486). Dass Ruheständler darunter fallen, ist eine eigene Lesart; die Lesart zu „Dienststand“ (neue Fassung) deckt sie nicht.
12. S `sitzungsgeldCent`: § 2 Abs 1 verlangt „teilnehmenden Mitgliedern“ und gibt das Geld je Tag, nicht je Sitzung. Weder Eingabe noch genannte Annahme; auch nicht, dass § 1 Abs 4 und § 5 vorher zu prüfen sind (§ 5 steht nur unter „Nicht modelliert“).
13. F `frage_beirat_salzburg`: Es fehlen „nicht Vorsitzender“ (sonst 260 Euro) und „nicht nach § 1 Abs 4 ausgeschlossen“. `frage_ruhestand_salzburg`: Der Satz setzt voraus, dass keine Bezüge nach Z 1 bezogen werden; die Frage sagt es nicht. `frage_sprung_salzburg`: Es fehlt „erstmalige Gebühr ab 1. 1. 1999“ (davor 14,8 % und 7,8 %).
14. S „Nicht modelliert“, § 3: „eigene Beträge und Fristen“ ist kein Grund. Abs 4 hat eine rechenbare Grenze (höchstens das Doppelte des Sitzungsgeldes nach lit a). Bei Abs 3 steht das rechnerische Monatsende fest; offen ist nur die Verschiebung, die man als zwei Enden führen könnte.
15. B Kopf und „Geltungsbeginn“: „Die Verordnungen gelten je für ein Kalenderjahr … bis zum Jahresende“. LSB40032263 (2027) nennt kein Ende. `none` für 2028 ist eine Modellgrenze und sollte so heißen.

## Funde Klasse 3 (Wortlaut, Benennung)

16. B Kopf: „aufgehoben, Verordnung LGBl. Nr. 120/2025“ liest sich, als hätte 120/2025 aufgehoben; aufgehoben hat LGBl 145/2026 (LSB40030108). „höchstens drei Monate (Satz 4)“: die Grenze steht im Satz danach.
17. B Kopf: In „…“ stehen ein Verordnungstitel sowie die eigenen Wörter „bis einschließlich“ und „ganze Bemessungsgrundlage“; nach Hausstil ‚…‘.
18. B `satzZehntel`, Doc: Die niedrigeren Sätze gelten für die erste und zweite Stufe, nicht nur die erste.
19. B Befund „Lücke im Cent“: erwähnen, dass schon die Tabelle des § 23a Abs 1 („unter 4.463,93“, „ab 4.463,94“) dieselbe Lücke hat.
20. S Vergabekontrollsenat: Offen ist auch lit b (andere Landesbehörde), nicht nur lit c. F `frage_ruhestand_salzburg`: „Mandat“ besser „Mitgliedschaft“.

## Nicht gefunden (geprüft und richtig)

- Prozentsätze 130, 100, 65, 200 und Drittel; 300 Euro ergibt 390/520, 300/400, 195/260, 600, ebenso 2019 und 2002. Vergabekontrollsenat bis 27. 8. 2018 mit 130 %.
- Rundung am 18. 2. 2025 (650 gegen 651) und `rundeKaufmaennisch`; Stichtage und Dokumentnummern der Fassungen.
- Ausschluss ab 18. 2. 2025 (drei Voraussetzungen der Z 2, Z 1); „Dienststand“ ist als Lesart markiert.
- Grenzen 2024 bis 2027, `≤` bei „bis“, `none` genau an der ersten Grenze (keine Lesart des Wortlauts legt den Betrag in eine Stufe); 509,22 und 954,79 Euro; Sprung über 400 Euro.
- Staffel gegen Gesamtbetrag ist als offene Lesart benannt; „keine Treffer“ ist als Suchergebnis gekennzeichnet (zu § 1 Abs 4 nicht gesondert abgefragt, nicht nachgeprüft).
- Die Antworten in F beginnen mit Ja, Nein oder „Das ist offen“. Nicht gebaut und keine RIS-Abfragen.

## Erledigung

Alle Funde gegen Quelle und Code geprüft. Zu 1 und 2 stimmt die Prüfung des Berichts; zu 8 und 14 nur teilweise (siehe unten).

| Fund | Erledigung |
| --- | --- |
| 1 Richter als Vorsitzender | behoben: 200 v.H. ohne Drittel; `grundverkehrslandeskommission` und `vergabekontrollsenat` geben `none`; die Gruppe `landesagrarsenatOderGVK` ist in `landesagrarsenat` und `grundverkehrslandeskommission` geteilt; Beispiel `kosb_richter_vorsitz` |
| 2 Rundung 2018 | behoben: Abs 4 wortgleich 2002/2018, Befund und Geltungsbeginn korrigiert; nur die Änderung 18. 2. 2025 bleibt |
| 3 Richter „als solche bestellt“ | behoben: Stellung, Frage und Kopf ergänzt |
| 4 Geltungsbeginn vor 2002 | behoben: `ausgeschlossen` ab 1. 7. 1998 im Abschnitt |
| 5 Zahl 65,065 Cent | behoben: 650,65 Cent |
| 6 954 Euro | behoben: 955 Euro |
| 7 Geltungsbereich „Ruhebezug“ | behoben: Frage nennt das Bezügegesetz 1992; Kopf beschreibt den Geltungsbereich |
| 8 Halbierung der Sonderzahlung | teilweise: der Grund ist neu gefasst (halber Cent, Rundung und Lage der Grenzen offen); die Ein-Cent-Lage der halbierten Grenze ist nicht gerechnet, weil ihr Wortlaut offen ist |
| 9 § 23a Abs 2 als Ausnahme | behoben: Abs 2 erweitert Abs 1 |
| 10 Rundung je Sitzungstag | Lesart im Kopf benannt, nicht geändert |
| 11 Ruheständler vor 2025 | Lesart in Person-Feld und Befund benannt |
| 12 teilnehmend, je Tag | Annahme im Kopf ergänzt |
| 13 Fragen ohne Bedingungen | behoben: Beirat (kein Vorsitz, keine Ausnahme), Ruhestand (keine Bezüge nach Z 1), Sprung (erstmalige Gebühr ab 1. 1. 1999) |
| 14 § 3 Abs 3 und 4 | teilweise: Monatsende rechenbar, Verschiebung offen; Abs 4 Grenze hängt an Pauschalsätzen der Landesregierung (Verordnung, nicht gelesen) |
| 15 Verordnung 2027 ohne Ende | behoben: Kopf nennt, dass im RIS kein Ende vermerkt ist; 2028 als Modellgrenze benannt |
| 16 Wortlaut LGBl. und „Satz 4“ | behoben |
| 17 Anführungen | behoben: ‚…‘ für Tabellenwörter und Lesarten |
| 18 Stufen mit niedrigerem Satz | behoben: erste und zweite Stufe |
| 19 Lücke im § 23a-Text | ergänzt im Befund |
| 20 lit b / „Mandat“ | Vergabekontrollsenat bleibt offen für lit b und lit c; „Mitgliedschaft“ in der Frage |

Nach der Erledigung: `lake build` der drei Module grün; `zitate.py` grün; `gate.sh quick` nur mit dem erwarteten Abgleich `AustrianLawLean.lean` (Integration).
