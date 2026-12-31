# Markenschutzgesetz 1970, Paket 4: §§ 62 bis 83 (Verbandsmarken, Herkunftsangaben, Unions- und internationale Marken, Übergang)

Letztes von vier Paketen zum MSchG (`10002180`). Der Stellenbericht (`tools/stellen.py --streng`) hat für alle Module unter `MarkSchG/` keine offene Stelle mehr: 425 von 425 Absätzen, 778 von 778 Sätzen.

## Was dazukommt

* `MarkSchG/Kollektivmarken.lean` (§§ 62 bis 67, § 117 PatG): Verbands- und Gewährleistungsmarke, Satzung, Übertragung, Löschung, Klage.
* `MarkSchG/Herkunftsverfahren.lean` (§§ 68 bis 68e, § 15 EU-QuaDG): Antrag, Einsprüche, Entscheidung, Rekurs, Änderung der Spezifikation, Akteneinsicht.
* `MarkSchG/Herkunftsschutz.lean` (§§ 68f bis 68j): Ansprüche, einstweilige Verfügung, Strafen, Gericht. Der Unterschied zur Marke (kein Entgelt ohne Verschulden) ist ein Satz.
* `MarkSchG/Umwandlung.lean` (§§ 69a bis 70a): Unionsmarke und internationale Registrierung.
* `MarkSchG/Uebergang.lean` (§§ 73 bis 83): Übergangsregeln; die Daten der Module aus den Paketen 1 bis 3 sind mit den Inkrafttretenstagen abgeglichen, keine Abweichung. CORRECTIONS.md: nichts.
* `MarkSchG/Vertreter.lean`: § 71 (Winkelschreiberei) ergänzt. `MarkSchG/Verfall.lean`: ein Schlüssel zu § 77f Abs 3 an der vorhandenen Funktion.
* `Fragen/MarkeVerbandUndHerkunft.lean` (7 Fragen).
* Seite „Fristen“: Einspruch gegen Anträge zu Herkunftsangaben (§ 68a: drei Monate, § 68b: zwei Monate). Seite „Befunde“: ein Punkt (Geld bei Herkunftsnamen nur mit Verschulden). Beträge: nichts, die Gebühren der Verbandsmarke stehen seit Paket 1 dort.

Die Gebühren für Verbands- und Gewährleistungsmarken (450 Euro Anmeldung bis drei Klassen, 1 300 Euro Erneuerung, PAG §§ 22 und 24) und § 77d rechnet `MarkSchG.Schutzdauer`; nichts ist doppelt modelliert.

## Unionsrecht

* §§ 68 bis 68j verweisen auf die Verordnung (EU) Nr. 1151/2012. Sie ist seit 13. Mai 2024 aufgehoben (Art 94 und 97 der Verordnung (EU) 2024/1143). Die Module lesen die Verweise nach Art 95 und Anhang IV auf die neuen Artikel (12 Abs 1 auf 36, 13 auf 26, 49 auf 9 bis 16, 51 auf 17, 53 auf 24, 54 auf 25).
* Gelesen über CELLAR: Art 9, 10, 17, 24 bis 27, 36, 37, 90, 91, 94, 95, 97 und Anhang IV der Verordnung 2024/1143.
* Die neue Verordnung erfasst auch Wein und Spirituosen; die Strafbarkeit nach § 68h antwortet dafür offen.
* Verordnung (EU) 2017/1001 und das Madrider Protokoll nicht gelesen.

## Verordnungen und andere Gesetze

* § 68 Abs 2 erlaubt eine Verordnung zu Form und Veröffentlichung der Anträge. Ich habe sie **nicht gesucht und nicht gelesen**; die Module rechnen keinen Inhalt daraus.
* Ergänzend gelesen: PatG § 117, EU-QuaDG § 15.

## Rechtsprechung

* Justiz, Rechtssätze je Paragraph (erste zehn). Treffer unter der Norm: § 62 drei, § 67 einer, § 68c einer, § 69d zwei, § 77 einer; die anderen keiner. Art 2 und 3 der Novellen nicht abgefragt.
* Volltext Justiz `Verbandsmarke` 21; VwGH `Verbandsmarke` 0; VwGH `Winkelschreiberei` 14 Rechtssätze (zum EGVG/AVG, nicht angewendet); VfGH `Markenschutzgesetz` 8 (ältere, keine zu §§ 62 bis 83); Justiz `Winkelschreiberei UND Marke` 0, `Winkelschreiberei UND Markenschutzgesetz` 0, `MSchG §68h` 0.
* Im Volltext gelesen: nur OGH 4Ob37/19y. Die übrigen Entscheidungen (4Ob168/20i, 4Ob237/17g, 4Ob181/17x, 4Ob42/06i, 4Ob119/01f, 4Ob321/77) nur in den Fundstellen oder als Rechtssatz.

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `herkunftsmarkeUntersagen` | § 62 Abs 4 Satz 2 | anständige Gepflogenheiten; zur Benutzung der geografischen Bezeichnung berechtigt |
| `kollektivLoeschung` | § 66 Abs 2 Satz 2 | „auf die Satzung gestützt“ und so geändert, „dass der Löschungsgrund nicht mehr besteht“ |
| `nationalerEinspruch` | § 68a Abs 1 Sätze 2 und 3 | „innerhalb von drei Monaten ab dem Tag der elektronischen Veröffentlichung“, „eingelangt“ |
| `unionsEinspruch` | § 68b Abs 1 und 2 | zwei Monate ab der Veröffentlichung im Amtsblatt; sonst „als nicht erhoben“ |
| `herkunftGeld` | § 68f Abs 2 | „schuldhaft“; § 53 Abs 2, 4 und 5 |
| `herkunftStrafbar` | § 68h Abs 1, 2 und 5 | „aneignet, nachahmt oder … anspielt“, „Art“, „Typ“ |
| `winkelschreiberei` | § 71 Abs 1 und 2 | ohne Befugnis, gewerbsmäßig; Ausnahme für verbundene Angestellte |

## Zweifel, bitte beim Review ansehen

* **Wein und Spirituosen:** § 68h ist dafür offen, weil der Text auf die aufgehobene Verordnung zu Agrarerzeugnissen verweist. Ob Art 95 die Strafbarkeit auf die neue Reichweite erstreckt, habe ich nicht entschieden.
* **§ 68c Abs 2 und Art 24:** Für Anträge ab 13. Mai 2024 ist eine andere Vereinigung offen, wenn eine anerkannte besteht.
* **§ 66 ohne „über Antrag“:** Ohne Antrag antwortet die Löschung der Verbandsmarke offen.
* **§ 69d Abs 1 Satz 2:** Einstweilige Verfügung bei anhängiger Klage offen (RS0122945).
* **§ 77e Abs 2:** Löschungsanträge nach § 66 vor dem 1. September 2017 offen; die alte Fassung ist nicht gerechnet.
* **§ 77f Abs 1 und 2:** nur die Fassungswahl (`loeschungsFassung2019`), die alte Fassung nicht.
* **Fragen „nach Art von“:** Die Antwort hängt davon ab, dass eine Anspielung vorliegt und keine Ausnahme des Unionsrechts greift.

## Ungeprüftes

* Verordnung nach § 68 Abs 2; Verordnung (EU) 2017/1001; Madrider Protokoll; die übrigen Ausnahmen des Unionsrechts.
* Rechtsprechung außer 4Ob37/19y nur in Fundstellen.

## Prüfungen

Kein voller Bau, kein Gate, kein npm-Bau.

* Gebaut mit `--wfail`: die fünf neuen Module, `Vertreter`, `Verfall`, `Fragen/MarkeVerbandUndHerkunft`, `Alltagsfristen/MarkSchG` und ihre Importe.
* Mutation: 401 gültige Mutanten, 395 getötet, 6 überlebt, alle gleichwertig: vertauschte Argumente eines „und“ (`herkunftLeiterStrafbar` zweimal, `herkunftGefahrenvoraussetzung`), zwei Änderungen am Beispielfall `kaese` ohne Wirkung auf das Ergebnis, und `pruefungUnionsmarke` statt der gemeinsamen Regel (dieselbe Funktion) in `pruefungInternational`.
* `tools/stellen.py --streng`: 0 offene Stellen beim MSchG. Prüfungen ohne Lean (`check_sources --ohne-tests`, Selbsttests, Zitate, Stand, Übersichtsseiten, Seitenprüfung): 0 Fehler.
* `tools/vorpruefung.py --gegen origin/main`: zwei Hinweise `uebersicht`, bewusst ohne Eintrag: `fuenfjahresfristBeginnAlt` ist eine Übergangsregel für Marken vor 2010, keine Frist zum Handeln; `schonfristBeginn` gab es schon, hier kam nur ein Schlüssel dazu.
