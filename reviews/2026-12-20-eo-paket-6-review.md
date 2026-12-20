# Review EO Paket 6 (PR #1214, Head d25c4a55)

Quelle: https://github.com/haraldschilly/austrian-law-lean/pull/1214#issuecomment-7889769843

Review zu EO Paket 6: 11 Befunde (4× Klasse 1, 1× Klasse 2, 5× Klasse 3, 1× Klasse 4). Frühes Gate auf dem PR-Stand (mit main): alle Spalten grün (neg nur in der CI).

Schwerpunkte für den Fix: `zuspruchNach82` (Umkehrschluss aus „in der Regel“ → nichtGeregelt/offen; Rundung der Staffel als Eingabe statt exakter Vergleich), „nur … wenn“ in § 81 Abs 6 und § 82 als notwendige Bedingung, Verwalterpflicht § 82c Abs 1, Bezugstag/USt in §§ 83, 83c als Lesart/Eingabe, Backticks um Parameternamen.

<details><summary>Review-Bericht</summary>

# Review EO Paket 6 (PR #1214, Head d25c4a55): §§ 79 bis 87b EO

Module: `AustrianLawLean/EO/{Verwalter79,Taetigkeit81,Rechnungslegung83,Versteigerung84a}.lean`. Gelesen wurden die Definitionen und Zitate aller vier Module und die Sätze der Hotspots. Alle Sätze habe ich nicht Zeile für Zeile geprüft.

## Befunde

1. **Klasse 1.** § 82 Abs 1 Satz 2 mit §§ 82a, 82b, `zuspruchNach82` (`Taetigkeit81.lean:476`). Ohne außergewöhnliche Umstände ist jeder andere Betrag `ausgeschlossen`, obwohl der Text nur „beträgt in der Regel“ sagt und weder § 82a noch § 82b ein „nur“ enthält. Das ist der vom Autor gemeldete Umkehrschluss, und er verstößt gegen die Hausregel. Richtig: `nichtGeregelt` oder `offen` (die Abweichung ist Wertung des Gerichts), nicht `ausgeschlossen`. Folgen: `zuspruch82_ohne_umstaende` und der Kopfsatz (`Taetigkeit81.lean:106`) halten den Umkehrschluss als Satz fest.
2. **Klasse 1/2.** § 82 Abs 1 Satz 2, `staffel82`, `regel82`, `zuspruchNach82` (`Taetigkeit81.lean:430-436`, `476-481`). Die Regelentlohnung wird in Hundertstel Cent gerechnet, der zugesprochene `betrag` aber exakt mit `regel82 b` verglichen (`betrag = regel82 b`). Ein Gericht spricht ganze Cent zu. Beispiel: Bemessungsgrundlage 10 000,01 Euro, Staffel 15 000 015 Hundertstel Cent; der Betrag 1 500,00 Euro (15 000 000) ist nicht gleich der Regel. Er fällt in den Zweig „anderer Betrag“, und ohne Umstände liefert das Modell `ausgeschlossen`. Der übliche Zuspruch ist damit falsch eingestuft, sobald die Staffel nicht ganzzahlige Cent ergibt. Die Rundung gehört als Eingabe (Lesart ab/auf/kaufmännisch) ins Modell, nicht in eine stille Genauigkeit. Die Beispiele und `staffel82_grenzen` verwenden nur glatte Beträge und fangen das nicht ab.
3. **Klasse 1.** § 82 Abs 4, `auslagenDritte82` (`Taetigkeit81.lean:456`). „nur verlangen, wenn das Gericht zugestimmt hat“ ist eine notwendige Bedingung. Mit Zustimmung liefert das Modell `besteht`; die Hausregel verlangt `nichtGeregelt` (Anspruch folgt dann aus Abs 1, `notwendigeBedingung`). Der Fehlerfall `ausgeschlossen` ist richtig, die positive Seite ist zu stark.
4. **Klasse 1.** § 81 Abs 6, `erlag81` (`Taetigkeit81.lean:306`). Ebenfalls „nur aufgrund eines … Auftrags“: Der Auftrag ist notwendig. Das Modell macht ihn mit `besteht` zur hinreichenden Bedingung. Die Docstring-Begründung „der Auftrag verpflichtet“ ist plausibel, trägt aber die Hausregel nicht (bei `bestellung79` ist es dagegen richtig gelöst).
5. **Klasse 2.** § 82c Abs 1 und Abs 2 Satz 1, `gemeinsam82c` (`Taetigkeit81.lean:494`). Abs 1 ist eine Pflicht des Verwalters („hat zugleich mit der Rechnungslegung … geltend zu machen“), Abs 2 Satz 1 eine unbedingte Pflicht des Gerichts („hat … gemeinsam mit der Entscheidung über die Rechnung zu entscheiden“). Das Modell bildet beide in einer Funktion ab, die die Gerichtspflicht an `zugleich` bindet; ohne gleichzeitige Geltendmachung liefert es `nichtGeregelt`. Das ist weder der Text von Abs 1 noch ein belegter Umkehrschluss zu Abs 2. Richtig: Verwalterpflicht (Abs 1) und Gerichtspflicht (Abs 2 Satz 1) getrennt. Das Gericht entscheidet gemeinsam. Eine nicht gleichzeitige Geltendmachung ist `nichtGeregelt` für die Folge.
6. **Klasse 3.** § 83 Abs 1 Satz 2/3, `rechnungsjahrEnde83`, `kuerzerAlsJahr83` (`Rechnungslegung83.lean:148`, `161`). Der Beginn ist fest der Tag des Bestellungsbeschlusses. § 81a Abs 1 Satz 2 knüpft die Befugnisse an die Zustellung, und § 80b hat dafür eigens `Bezug80b`. Hier fehlt die Lesart (Bestellung oder Zustellung). Außerdem ist „jedes weitere Rechnungsjahr dauert zwölf Monate“ eine Annahme im Code, keine Eingabe. Die Hausregeln verlangen Bezugstag und Zählweise als Eingabe oder offen.
7. **Klasse 3.** § 83b Abs 2, `unanfechtbar83b` (`Rechnungslegung83.lean:329`). „Den Personen, die keine Einwendungen erhoben haben“ wird fest auf die nach § 83a Aufgeforderten ohne Einwendung verengt, der Verwalter ist ausgenommen. Das ist eine unklare Einordnung, die als Eingabe oder Lesart offen sein müsste. Zudem liest die Funktion `einwendungenErhoben` als Tatsache. § 83a rechnet verspätete Einwendungen dagegen als nicht erhoben (`fristVersaeumt56`). Das Verhältnis beider Stellen ist ungeklärt.
8. **Klasse 3.** § 82 Abs 1 Satz 2 mit §§ 82a, 82b, `zuspruchNach82` (`Taetigkeit81.lean:476`). § 82a (Erhöhung) und § 82b (Minderung) teilen sich eine Wertung `geboten`. Es gibt keine Richtung: Mit `aussergewoehnlich` und `geboten` gleich `ja` besteht jeder Betrag, auch ein Cent oder ein Vielfaches. Das ist ein schwacher Satz. Richtig: Betrag über der Regel nur nach § 82a, darunter nur nach § 82b, je mit eigener Wertung.
9. **Klasse 3.** § 83c Abs 2, `einrechnung83c` (`Rechnungslegung83.lean:375`). Die Einrechnung rechnet über `Anspruch82.gesamt` (Entlohnung samt Umsatzsteuer und Barauslagen). Das ist als Annahme dokumentiert, aber fest eingebaut; „auf die zugesprochene Entlohnung oder auf die … Barauslagen gebührende Summe“ trägt die Umsatzsteuer nicht ausdrücklich. Das ist als Lesart oder Eingabe offen zu halten.
10. **Klasse 3 (Konsistenz).** § 80c Abs 1, § 82c Abs 2 Satz 3 und § 83 Abs 1 rechnen gesetzliche Fristen über `Saeumnis55a.fristEnde56`. Das ist die Frist „vom Gericht gesetzt“ nach § 56 Abs 3. Der Text bleibt unscharf, ob § 56 Abs 3 hier überhaupt gilt. Das Verhältnis zu `Rekurs65.rekursfristEnde65` (fest § 126) ist die vom Auftrag genannte bekannte Folgearbeit und hier kein Befund. Ich nenne es nur, weil die Docstrings „Frist der Befugnis“ und „§ 56 Abs 3“ ohne Hinweis auf den Unterschied mischen (`Verwalter79.lean:536`).
11. **Klasse 4.** Backticks um Parameternamen in Docstrings sind durchgängig, zum Beispiel `zugestimmt`, `antrag`, `tage`, `erloes`, `bruttoerloes`, `anDritte` in `Taetigkeit81.lean:423-461` und `Verwalter79.lean` (rund 68 Zeilen mit Backticks im Modul). Die Hausregel verbietet das.

Nicht beanstandet (geprüft): Staffelgrenzen und Mindestbetrag in `staffel82` (22 000, 100 000, 500 000, 1 000 000 Euro; 15/10/8/5/1 %; Mindest 500 Euro = 5 000 000 Hundertstel Cent; Grenze 3 333,33 Euro stimmt). § 85 Abs 2 bis 3 (geringstes Gebot als Maximum von halbem Schätzwert und Metallwert; Stufen 5 % beziehungsweise 10 % bei geringstem Gebot bis 100 000 Euro). § 86 (10 000 Euro). § 79 Abs 2 (28 Tage). Fristen 14 Tage. Keine Nat-Subtraktion mit stillem Kürzen in Befugnisse (`staffel82` und `exekution83c` kürzen mathematisch korrekt).

Nicht als Befund gewertet: Der Autor-Zweifel zu § 83 (Rechnungsjahr 12 Monate) ist als Annahme dokumentiert und folgt dem Wortlaut. `bekanntgabeEnde81` dupliziert das Muster von `Saeumnis55a.bekanntgabeEnde59a` (14 statt 3 Tage), wie im Bestand. `Modultabelle`-Satznamen sind projektweit eindeutig (grep).

## Werkzeuge

* **stellen --streng:** Verwalter79 21/21 Absätze und 35/35 Sätze, Taetigkeit81 20/20 und 33/33, Rechnungslegung83 10/10 und 18/18, Versteigerung84a 21/21 und 40/40. Je 0 Fehler, 0 Warnungen. Keine `@nicht-modelliert`-Stellen, die zu begründen wären.
* **hinweise:** je Modul 0 Fehler, 0 Hinweise (Rechtssatz-Zitate 21, 18, 20, 20 geprüft).
* **mutiere:** nicht gelaufen (Worktree nicht gebaut). Kennzahlen des Autors: Verwalter79 151/124/109 getötet/15 überlebt, Taetigkeit81 129/115/111/4, Rechnungslegung83 123/96/91/5, Versteigerung84a 139/121/118/3. Die 15 Überlebenden in Verwalter79 sind im Modulkopf einzeln begründet (Kommutativität des Kleene-‚und‘ und ‚oder‘, symmetrisches `beide5b`, Sichten, die ein Parameter nicht liest). Das habe ich am Code für `bestellbar80`, `rekurs79` und `einsicht80d` nachvollzogen, es überzeugt. Unbehandelte Zeilen habe ich nicht gefunden. Schwäche: Die Beispiele für `zuspruch82` verwenden nur glatte Beträge, sodass die Rundungslücke (Befund 2) den Mutationstest bestanden hat.

## Satz für Satz

* § 79: in Ordnung. `bestellung79` richtig als notwendige Bedingung, `vorschussfrist79` 28 Tage, `umfang79` (RWZ0000225) als Folgerung gekennzeichnet und mit Wortlautsicht.
* § 80: in Ordnung (`bestellbar80` Kleene-‚und‘).
* § 80a: in Ordnung (`besserGeeignet80a`, beide Lesarten bei Abs 3, Abs 4).
* § 80b: in Ordnung (Z 1 fünf Jahre, Z 2 drei Jahre nur beim betreibenden Gläubiger, Z 3 nur andauernd; Lesart des Bezugstags). Nur die Gleichbehandlung bei Satz 2 „jedenfalls“ ist plausibel.
* § 80c: in Ordnung. Abs 1 ist die Frist der Befugnis, Abs 2 bleibt offen (siehe Befund 10).
* § 80d: in Ordnung.
* § 81: Befund 4 (Abs 6). Sonst in Ordnung (Abs 5 mit Zählweise; Abs 9 mit Lesart).
* § 81a: in Ordnung.
* § 82: Befunde 1, 2, 3, 8. Staffelwerte selbst richtig.
* §§ 82a, 82b: Befunde 1, 8.
* § 82c: Befund 5. Rekursbeantwortung 14 Tage, Kostenersatz ausgeschlossen in Ordnung.
* § 83: Befund 6; Satz 3 (kürzer als ein Jahr) in Ordnung.
* § 83a: in Ordnung (Lesart wie § 56 ausdrücklich als Lesart geführt).
* § 83b: Befund 7.
* § 83c: Befund 9; Geldstrafe-Lesart in Ordnung.
* § 84: in Ordnung.
* § 84a: in Ordnung.
* § 85: in Ordnung (Abs 2 bis 4, 5, 7, 9 geprüft; Lesart 85 für Abs 7).
* § 86: in Ordnung. 10 000 Euro, Abs 3 mit Zeitpunkten.
* § 87: in Ordnung.
* § 87a: in Ordnung (Zwangsverwalter `nichtGeregelt`).
* § 87b: in Ordnung.

## Eigene Mutanten

Keine gelaufen (Worktree nicht gebaut, kein Vollbau erlaubt). Befund 2 ist rechnerisch (Handrechnung mit `staffel82`), nicht mutiert.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Beweise der Sätze und deren Kompilierbarkeit (Build nicht ausgeführt).
* Rechtsprechung, Wortlaut-Zitate und Hashes (Automatik); RIS nicht abgefragt.
* `Rekurs65` und weitere Querbezüge nur über die Aufrufe gelesen, nicht die Module selbst. Die Einordnung der 79 zu früherer Fassung gehörenden Rechtssätze wurde nicht einzeln durchgesehen.
* Die Sätze in den Abschnitten „Sätze“ der Module nur stichprobenhaft (Hotspots: § 82, § 85, § 79).

</details>


