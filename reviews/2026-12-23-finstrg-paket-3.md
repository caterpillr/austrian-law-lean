# Bericht: FinStrG Paket 3, §§ 33 bis 52 (die einzelnen Finanzvergehen), 23. 12. 2026

Branch `finstrg-paket-3`, baut auf Paket 2 (PR #1301) auf. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Hinterziehung.lean`: §§ 33 Abs 3, 3a, 5 und 34 Abs 1 (wann die Verkürzung eintritt, erfundene Verluste, Voranmeldung und Jahressteuer).
* `FinStrG/Eingangsabgaben.lean`: §§ 35, 36, 37 (Schmuggel, Zollhinterziehung, Abgabenhehlerei).
* `FinStrG/Qualifikation.lean`: §§ 38a, 39, 40, 41, 47 (Bande, Waffe, Abgabenbetrug, Umsatzsteuerbetrug, Rückfall).
* `FinStrG/Verfallsdrohung.lean`: bei welchen Vergehen der Verfall droht; liefert die Eingabe `angedroht` für `Verfall`.
* `FinStrG/Monopol.lean`: §§ 43 bis 46 (Tabakmonopol).
* `FinStrG/Ordnungswidrigkeiten.lean`: §§ 48 bis 52.
* `FinStrG/FruehereStrafen.lean`: Strafdrohungen vor dem 23. Juli 2019, für den Günstigkeitsvergleich.
* `Fragen/FinanzstrafrechtDelikte.lean`: sechs Fragen.

Ergänzt: `Geltung` (elf Fassungstage), `Strafrahmen` (alle Delikte der §§ 35 bis 51b), `Verband` (§§ 38a, 40), `Tatbestand` (erfundene Verluste). § 42 ist seit 1995 aufgehoben, § 33a galt nur 1976.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `bewirktAm` | § 33 Abs 3 und 3a | „mit Bekanntgabe des Bescheides oder Erkenntnisses“; „mit Bekanntgabe des den zu Unrecht erklärten Verlust ausweisenden Bescheides oder Erkenntnisses“ |
| `verlustWertbetragCent` | § 33 Abs 5 Satz 2 | „bei sinngemäßer Anwendung des für das Jahr geltenden Tarifs gemäß § 102 Abs. 3 EStG 1988 oder § 22 Abs. 1 KStG 1988 auf den Absolutbetrag“ |
| `schmuggelhandlung` | § 35 Abs 1 | „vorsätzlich vorschriftswidrig in das Zollgebiet der Union verbringt oder der zollamtlichen Überwachung entzieht“ |
| `erklaerungshandlung` | § 35 Abs 2, ab 2027 auch letzter Satz | „ohne den Tatbestand des Abs. 1 zu erfüllen, vorsätzlich unter Verletzung einer zollrechtlichen Anzeige-, Offenlegungs- oder Wahrheitspflicht“; „gilt als bewirkt, wenn dem Zollschuldner der festgesetzte Eingangsabgabenbetrag mitgeteilt wird“ |
| `behandlungshandlung` | § 35 Abs 3 | „vorschriftswidrig im Zollgebiet der Union befördert, veredelt, lagert, vorübergehend verwahrt, verwendet oder verwertet“ |
| `zollvergehen` | § 36 Abs 1 und 2 | „grob fahrlässig begeht“ |
| `zollFuerStrafe`, `ueber100k` | § 35 Abs 4 | „an Stelle des Regelzollsatzes der Präferenzzollsatz“; „übersteigt der strafbestimmende Wertbetrag 100 000 Euro“ |
| `steuernImWertbetrag` | § 35 Abs 5 | „durch einen rechtskräftigen Bescheid des zur Abgabenerhebung zuständigen anderen Mitgliedstaates“; „jedenfalls als im Inland entstanden“ |
| `hehlerei` | § 37 Abs 1, 3, 5 | „kauft, zum Pfand nimmt oder sonst an sich bringt, verheimlicht oder verhandelt“; „nicht bestraft werden kann“ |
| `erschwert` | § 38a Abs 1 und 3 | „als Mitglied einer Bande von mindestens drei Personen“; „deren Vorsatz die im Abs. 1 bezeichneten erschwerenden Umstände umfasst“ |
| `abgabenbetrug` | § 39 Abs 1 und 2 | „ausschließlich durch das Gericht zu ahndende“; „mit Ausnahme unrichtiger nach abgaben-, monopol- oder zollrechtlichen Vorschriften zu erstellenden Abgabenerklärungen“; bis 14. 12. 2012 „um dadurch eine ungerechtfertigte Abgabengutschrift zu erlangen“ |
| `umsatzsteuerbetrug` | § 40 Abs 1 | „insgesamt mindestens zehn Millionen Euro beträgt“ |
| `umsatzsteuerImAusfallCent` | § 40 Abs 3 | „mit jenen Beträgen zugrunde zu legen, die bei Entstehung der Steuerschuld im Inland anzusetzen wären“ |
| `rueckfall`, `rueckfall41` | § 41 Abs 1 | „nach Vollendung des neunzehnten Lebensjahres“; „um die Hälfte überschritten werden“ |
| `vorstrafeZaehlt` | § 41 Abs 2 | „mehr als fünf Jahre vergangen sind“ |
| `rueckfall47` | § 47 Abs 1 | „das Höchstmaß der angedrohten Geldstrafe“ |
| `herstellung`, `vorbereitung` | § 43 Abs 1, 2, 4 | „ohne die nach dem TabStG 2022 erforderliche Bewilligung gewerblich im Steuergebiet“; „fahrlässig begeht“ |
| `eingriff` | § 44 Abs 1, § 45 Abs 1 | „hievon ausgenommen ist der Handel mit Tabakerzeugnissen, für die Tabaksteuer entrichtet wurde“ |
| `bemessungsgrundlageCent` | § 44 Abs 2 | „nach dem gemeinen Wert zu berechnen“ |
| `monopolhehlerei` | § 46 Abs 1, 3, 4 | „ohne Rücksicht darauf strafbar, ob der Eingriff in Monopolrechte geahndet werden kann“ |
| `drohung` | § 38a Abs 2 | „der Verfall umfasst auch die Beförderungsmittel im Sinne des § 17 Abs. 2 lit. c Z 3“ |
| `Ordnungswidrigkeiten.delikt` | § 49b Abs 2 | „Die fahrlässige Übermittlung unrichtiger Daten ist nach dieser Bestimmung nicht strafbar.“ |
| `nachrangig` | § 51 Abs 1, § 51a Abs 1, § 49a Abs 3 | „ohne hiedurch den Tatbestand eines anderen Finanzvergehens zu erfüllen“; „mit Ausnahme eines solchen nach § 51“; „mit strengerer Strafe bedrohten Finanzvergehens“ |
| `selbstanzeigeregel`, `selbstanzeigeMoeglich` | § 49b Abs 3, § 49e Abs 4 | „§ 29 ist nicht anzuwenden.“; „mehr als ein Jahr ab dem Ende der Frist“ |
| `rauschHoechstCent` | § 52 Abs 2 | „nicht höher bemessen werden, als sie das Gesetz für das im Rausch begangene Finanzvergehen androht“ |

Nicht aus dem Gesetz, sondern aus der Rechtsprechung: dass die Hinterziehung der Vorauszahlung in jener der Jahressteuer aufgeht (`voranmeldungVerdraengt`, OGH RS0086719, VwGH Ro 2015/16/0029), welche Taten beim Abgabenbetrug zusammenzählen (`betrugsbetragCent`, OGH RS0130035), dass der Beteiligte an der Vortat oder am Eingriff nicht Hehler sein kann (OGH RS0086489, RS0120331) und dass getilgte Vorstrafen und Zusatzstrafen beim Rückfall nicht (eigens) zählen (OGH RS0076118, RS0085984).

## Befunde

* **§§ 51 und 51a bis Ende 2025:** Jede der beiden Bestimmungen sollte nach dem Wortlaut nur gelten, wenn die andere nicht erfüllt ist. Ergebnis für beide `offen`, beide Lesarten im Modul. Seit 2026 geht § 51a vor.
* **§ 43 ab 2027:** Überschrift und Strafsatz nennen tabakverwandte Produkte, und die Erläuterungen (ErläutRV 523 BlgNR XXVIII. GP) wollen ihre Herstellung erfassen; die Tathandlung in Abs 1 lautet aber weiter „Tabakwaren herstellt“. Ergebnis `offen`.
* **§ 35 Abs 5 seit 20. Juli 2024:** Ob beim Schmuggel der Nachweis durch einen ausländischen Bescheid noch hilft, ist nicht entschieden; die Erläuterungen (ErläutRV 2598 BlgNR XXVII. GP) sprechen nur vom Entstehen der Abgabe. Ergebnis `none`, beide Lesarten im Modul.
* **Erfundene Vorsteuer** war bis 14. Dezember 2012 nur dann Abgabenbetrug, wenn sie eine Gutschrift bringen sollte.
* **Ende der Gewerbsmäßigkeit 2019:** Bei der Hinterziehung ist bis 500 000 Euro das alte Recht milder, beim Schmuggel und bei der Hehlerei bis 100 000 Euro das neue.
* **Verfall des gewöhnlichen Fahrzeugs** droht nur bei §§ 38a und 39, nicht beim einfachen Schmuggel.

## Auslegungen, bitte prüfen

* **§ 49a ist wertabhängig** im Sinn des § 23 Abs 4 (Zehntel) und des § 21 Abs 2 (Summe). Rechtsprechung dazu ist nicht gefunden.
* **Verfall bei § 38a:** Der Satz über den Verfall ist im RIS Schlusssatz des ganzen Abs 2 und gilt deshalb vor Gericht und Behörde.
* **Beförderungsmittel bei §§ 38a und 39:** verfällt nur, wenn schon die Grundtat den Verfall androht. Gegenlesart im Modul.
* **Neunzehntes Lebensjahr (§§ 41, 47):** vollendet mit Ablauf des Geburtstags, wie in `Schuld` (OGH RS0103987, zum JGG).
* **§ 38 alter Fassung oder § 33 neuer Fassung:** Bis 500 000 Euro ist § 38 günstiger (OGH RS0132910). Dass er darüber strenger ist und dass derselbe Maßstab für §§ 35 und 37 gilt, ist eigene Folgerung.

## Bestehende Definitionen

* `Strafrahmen.Delikt` hat neunzehn neue Fälle; die Ergebnisse der bisherigen sind gleich. `freiheitsstrafeZulaessig` und `geldstrafeNeben…` gelten jetzt auch für §§ 38a und 40.
* `Verband.behoerde_nie_ueber_geldstrafe` und der Satz zum 1,5-fachen verlangen jetzt, dass der Tatbestand keine eigene Verbandsgeldbuße nennt (`eigeneVerbandsgeldbusse`), nicht mehr nur ‚kein Abgabenbetrug‘.
* `Tatbestand`: neuer Weg `verluste`; der Hinweis, dass eine Rechtssatzstelle nicht gesucht wurde, ist durch OGH RS0095976 ersetzt.
* `frage_verliehenes_auto` (Paket 2) nimmt die Verfallsdrohung aus `Verfallsdrohung`.
* `Verjaehrung.tatbestandAb` (Paket 2) nimmt die Stichtage der §§ 49a bis 49e jetzt aus `Geltung`, wie `Ordnungswidrigkeiten.fassungAb`.

## Gesucht

OGH, VwGH und VfGH nach Norm und im Volltext; Suchworte, Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Jede Einordnung in den Köpfen ist einzeln mit dem Text des Rechtssatzes verglichen. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Ob eine Ware abgabepflichtig, eine Zollpflicht oder eine Aufzeichnungspflicht verletzt ist: Eingaben. Fassungen vor 2011 (außer § 48b).
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

Keine Antwort ändert sich. Sechs Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren (316 Schritte): ohne Fehler und Warnung.
* **Mutation**, getötete von gültigen Mutanten: Eingangsabgaben 53 von 59, Qualifikation 66 von 66, Verfallsdrohung 20 von 22, Monopol 48 von 51, Ordnungswidrigkeiten 49 von 50, Hinterziehung 16 von 16, FruehereStrafen 120 von 121, Strafrahmen 162 von 162, Geltung 146 von 147, Tatbestand 33 von 33, Verband 23 von 46. Die Überlebenden sind gleichwertig: In Verband ändern alle 23 nur Text in Kommentaren; in Verfallsdrohung wird die Eingabe ‚Verbrauchsteuer‘ verneint, die bei §§ 35 und 37 keine Rolle spielt; in Ordnungswidrigkeiten ändert sich der Beispielbetrag um einen Cent, was die auf Euro gerundete Tabelle nicht zeigt; sonst sind Seiten von `Wertung.und` oder `Wertung.oder` vertauscht. Keine Definition ist ohne brechenden Mutanten; `verlusteStrafbar`, `bemessungsgrundlageCent` und `rueckfall47` haben keinen gültigen. In Ordnungswidrigkeiten (`beurteile`) und Verjaehrung (`tatbestandAb`) liefen nach der letzten Änderung nur die genannten Definitionen noch einmal.
* **Mutation nach dem Review**, nur die geänderten Definitionen: Qualifikation 18 von 18, Eingangsabgaben 20 von 22, Monopol 21 von 23, Ordnungswidrigkeiten 15 von 15, Strafrahmen 26 von 26. Die Überlebenden vertauschen nur die Seiten von `Wertung.und` oder `Wertung.oder`. `umsatzsteuerImAusfallCent` hat keinen gültigen Mutanten.
* **Skripte:** `check_sources.sh --ohne-tests` und alle Python-Tests in `verify/` ohne Fehler; `zitate.py` für alle neuen und geänderten FinStrG-Module ohne Fehlzitat. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Tabelle oben:** Alle Zitate wurden maschinell gegen die RIS-Texte abgeglichen.
* **Doppelte Satznamen:** keine.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.
