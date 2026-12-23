Befund: 2 Klasse-1, 4 Klasse-2, 3 Klasse-3

# Semantische Prüfung: NTG (NotTarif/Tarif.lean, Fragen/Notariatstarif.lean), 22. Dezember 2026

Maßstab: RIS-Text vom 22.12.2026 (§§ 4, 11, 18, 26, ergänzend §§ 6, 28). Rechtsprechungsangaben und Kompilierung nicht geprüft.

Ohne Befund: Alle Stufen und Beträge ab 1.5.2023 (Z 1 bis 11), „über“ exklusiv, „bis einschließlich“ inklusiv, „angefangene“ aufgerundet, Deckel; von Hand nachgerechnet (15 001: 3 060; 109 001: 14 060; 150 000: 18 120; 7 267 001: 246 160; 72 673 001: 1 001 660; 363 364 000: 1 606 060 Cent); §§ 11 und 26 rechnerisch; die Zitate in „…“ sind wörtlich; alle Antworten beginnen mit Ja.

## Klasse 1

1. Tarif.lean, Docstring `wertgebuehr_grenzen_hoch`: behauptet Grenzprüfung an „2 180 Euro, 72 673 Euro, 363 360 Euro“. Geprüft werden 218 000, 7 267 000 und 72 673 000 Cent, also 2 180, **72 670** und **726 730** Euro. 363 360 Euro (36 336 000 Cent) wird nirgends geprüft. Fix: Docstring auf „2 180, 72 670 und 726 730 Euro“ ändern, oder zusätzlich 36 336 000/36 336 001 prüfen (835 450 / 850 560).
2. Fragen `frage_zeitgebuehr_61_minuten` und Tarif.lean `zeitgebuehr`: Die Frage gilt für jede „Tätigkeit, für die eine Zeitgebühr zu entrichten ist“, Antwort „Ja, 38,70“. § 28: „Ist für eine der nachgenannten Tätigkeiten eine Zeitgebühr zu entrichten, so beträgt sie 1. für die Errichtung von letztwilligen Anordnungen das Dreifache, 2. … das Vierfache, 3. … sonstigen Verträgen das Sechsfache, 4. … das Achtfache“. Für diese Tätigkeiten ist 38,70 falsch (ebenso bei § 3 Abs 2, Zuschlag um die Hälfte). Fix: Frage auf „keine Tätigkeit nach § 28, kein Zuschlag nach § 3“ einschränken; § 28 im Docstring und unter „Nicht modelliert“ ausdrücklich als Vervielfachung der Zeitgebühr nennen (dort steht §§ 27 bis 35 ohne diesen Inhalt).

## Klasse 2

3. Tarif.lean, Befund „Die Deckelung wirkt erst am Ende“ und Docstring `wertgebuehr_deckel`: „Oberhalb von 3 633 640 Euro bleibt die Gebühr gleich“ / „ab 3 633 640 Euro“. Der Satz prüft nur 363 364 000 und 363 364 001. Die Aussage stimmt, ist aber nicht bewiesen. Fix: `∀ b, deckelung ≤ b → wertgebuehr b = 1606060` beweisen (über `Nat.min_eq_right`).
4. `Ermaessigung.entwurfBeigestellt` und `frage_entwurf_halbiert`: § 4 Z 1 verlangt „zur Errichtung eines Notariatsaktes“, „endgültigen schriftlichen Entwurf“, „abgesehen von den durch die Notariatsform bedingten Zusätzen, keine Änderung oder Ergänzung“. Dem Feld fehlen Notariatsakt, Schriftform und die Ausnahme für die Zusätze; die Frage („fertigen, nicht mehr zu ändernden Entwurf“) nennt weder Schriftform noch Notariatsakt und antwortet unbedingt „Ja“. Fix: Docstring und Frage ergänzen.
5. `Ermaessigung.formblattVerwendet` und Annahme „Tatsachen als Eingaben“: Text „ein … Formblatt ohne wesentliche Änderung oder Ergänzung **verwenden kann**“. Code: „ohne wesentliche Änderung“ („oder Ergänzung“ fehlt); Header: „verwendet wird (Z 3)“. Das verengt „verwenden kann“ auf tatsächliche Verwendung. Fix: „verwenden kann, ohne wesentliche Änderung oder Ergänzung“ (Feldname etwa `formblattVerwendbar`).
6. `wertgebuehr` / `gebuehrNachErmaessigung`, Abschnitt „Annahmen“: § 18 Abs 1 gilt nur für zweiseitige Rechtsgeschäfte, „soweit sie nicht unter die §§ 19, 20 oder 22 fallen“, und nicht im Fall des Abs 2 (Land- und Forstwirtschaft). Diese Voraussetzung ist weder Eingabe noch ausgewiesene Annahme der Funktion (nur Zitat und „Nicht modelliert“). Fix: Annahme im Kopf und Docstring: „Eingabe ist ein Geschäft nach § 18 Abs 1, nicht §§ 19, 20, 22, nicht § 18 Abs 2“; in `frage_kaufvertrag_wertgebuehr` „nicht land- oder forstwirtschaftlich, ohne Erhöhung nach § 3“ ergänzen.

## Klasse 3

7. Befund „Die Stufen zählen ab der Untergrenze“: „Ab 150,01 Euro kostet jede angefangene weitere 70 Euro 6,90 Euro mehr“ gilt nur bis 1 090 Euro (Z 3). Fix: „von 150,01 bis 1 090 Euro“.
8. Header-Zitat § 4 Z 1 endet bei „verwenden kann“ und lässt die Bedingung „der, … keine Änderung oder Ergänzung erfordert“ weg; § 4 Z 2 und Z 3 werden nicht zitiert. Fix: Z 1 vollständig zitieren.
9. `Ermaessigung.privaturkundeBekraeftigt`: „nach § 54 Notariatsordnung“ fehlt im Docstring. Fix: ergänzen.

## Erledigung

| Nr | Befund | Erledigung |
|---|---|---|
| 1 | Docstring `wertgebuehr_grenzen_hoch` nannte 363 360 Euro statt der geprüften Stufen | Docstring auf 2 180, 72 670 und 726 730 Euro korrigiert (`NotTarif/Tarif.lean`) |
| 2 | Zeitgebühr-Frage galt auch für Tätigkeiten nach § 28 | Frage auf einfache Zeitgebühr ohne § 28 und § 3 Abs 2 eingeschränkt (`Fragen/Notariatstarif.lean`); § 28 im Docstring und unter „Nicht modelliert“ genannt |
| 3 | Deckelung nur an zwei Stellen geprüft | Satz `wertgebuehr_deckel_allgemein` für alle Bemessungsgrundlagen ab der Deckelung bewiesen (`simp only`, `decide`) |
| 4 | Entwurf-Feld ohne Notariatsakt, Schriftform und Zusatz-Ausnahme | Docstring und Frage ergänzt |
| 5 | Formblatt „verwendet“ statt „verwenden kann“, ohne „oder Ergänzung“ | Feld umbenannt in `formblattVerwendbar`, Docstring nach Wortlaut Z 3 |
| 6 | Anwendungsbereich (§§ 19, 20, 22, § 18 Abs 2, § 3) nicht als Annahme | Annahme „Anwendungsbereich als Eingabe“ im Dateikopf; Frage nennt Land- und Forstwirtschaft und § 3 |
| 7 | Befund „ab 150,01 Euro“ gilt nur bis 1 090 Euro | Befund auf „von 150,01 bis 1 090 Euro“ eingeschränkt |
| 8 | § 4 Z 1 nur bis „verwenden kann“ zitiert | Zitat vollständig, wörtlich geprüft (`zitate.py`: OK) |
| 9 | Z 2 ohne „nach § 54 Notariatsordnung“ | Docstring ergänzt |
