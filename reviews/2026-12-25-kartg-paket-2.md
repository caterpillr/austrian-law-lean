# Bericht: KartG Paket 2, Schadenersatz, Verfahren vor dem Kartellgericht und Gebühren, 25. 12. 2026

Branch `kartg-paket-2`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Es ist das zweite von drei Paketen zum Kartellgesetz 2005 (`reviews/kartg-pakete.json`): § 37a bis § 57.

## Was dazukommt

* `KartG/Schadenersatz.lean` (§§ 37a bis 37e): Haftung, Vermutung des Schadens, Zinsen, Ausnahmen für kleine Unternehmen und Kronzeugen, Rückersatz.
* `KartG/Schadensueberwaelzung.lean` (§ 37f): Weitergabe des überhöhten Preises, Streitverkündung.
* `KartG/SchadenVergleichVerjaehrung.lean` (§§ 37g bis 37i): Vergleich, Verjährung, Bindung an die Kartellentscheidung.
* `KartG/SchadenBeweismittel.lean` (§ 37a Abs 3, §§ 37j bis 37m, § 39 Abs 2 Satz 3): Offenlegung, gesperrte Unterlagen, Ordnungsstrafen.
* `KartG/Gerichtsverfahren.lean` (§§ 38 bis 49): Akteneinsicht, Kosten, Verbesserung, einstweilige Verfügung, Rekurs.
* `KartG/Gerichtsgebuehren.lean` (§§ 50 bis 57).
* `Fragen/Kartellschaden.lean`: 8 Fragen.

Vorhandene Module und veröffentlichte Ergebnisse ändern sich nicht.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `schadenVermutet` | § 37c Abs 2 | Kartell zwischen Wettbewerbern; Vermutung nur, dass ein Schaden entstanden ist |
| `Kmu.beguenstigt`, `Rolle.haftetVoll` | § 37e Abs 2 und 3 | weniger als 250, höchstens 50 Mio.; Ausfall der übrigen Rechtsverletzer |
| `weitergabeAnzunehmen` | § 37f Abs 2 und 3 | drei Voraussetzungen; Entkräftung durch Glaubhaftmachen |
| `Fall.rechtzeitig`, `spanne` | § 37h | fünf und zehn Jahre; nicht vor dem Ende des Verstoßes; ein Jahr nach dem Verfahren |
| `Aussage.bindet` | § 37i | nur die Feststellung eines Verstoßes |
| `Antrag.offenlegung`, `Unterlage.frei` | § 37j Abs 2, § 37k Abs 3 und 4 | begründeter Antrag, Verhältnismäßigkeit; zwei Listen |
| `benutzungVerboten` | § 37a Abs 3, § 37k Abs 5 und 6, § 39 Abs 2 Satz 3 | alle gerichtlichen Verfahren; Verteidigung im eigenen Verfahren |
| `akteneinsicht` | § 39 Abs 2 | „nur mit Zustimmung der Parteien“ |
| `barauslagenErsatzCent` | § 41 Satz 2 | Ausmaß des Obsiegens; Gegner muss Gebühren zahlen |
| `Beschluss.rekursTage` | § 49 Abs 2 | vier Wochen, 14 Tage |
| `Verfahren.hoechstgebuehrCent`, `Verfahren.zahlung` | §§ 50, 52 | Höchstbeträge in drei Fassungen; wer unterliegt, bei Zusammenschlüssen der Anmelder |

## Spannungen

* **§ 37d Abs 2, Zinsen für alte Schäden:** OGH 3 Ob 76/26m lässt die Übergangsregel des § 86 Abs 9 wegen des Unionsrechts unangewendet.
* **§ 37d Abs 1, entgangener Gewinn für alte Schäden:** Nach § 86 Abs 9 nur bei grobem Verschulden, nach EuGH C-191/25 zum gleichen Artikel der Richtlinie wohl auch sonst. Zum Gewinn ist das nicht entschieden.
* **§ 39 Abs 2 Satz 1, Akteneinsicht Dritter:** Nach dem Gesetz nur mit Zustimmung aller Parteien, nach OGH 16 Ok 1/22s und 16 Ok 1/24v ausnahmsweise auch ohne.

## Auslegungen, bitte prüfen

* **§ 37h Abs 2, zwei Lesarten der Hemmung:** Entweder endet die Frist nur nicht vor dem Ende der Hemmung, oder deren Dauer wird angehängt. Zwischen beiden ist das Ergebnis `offen`.
* **§ 37h Abs 2, letzter Tag:** Endet die Frist an einem freien Tag, wirkt eine Hemmung noch, die am nächsten Werktag beginnt. Belegt ist das nicht eigens.
* **§ 37k Abs 5 und 6 außerhalb eines Ersatzprozesses:** seit 10. September 2021 verboten, auch für den, der selbst Einsicht hatte. Davor ganz `offen`. Im eigenen Kartellverfahren und seit 10. September 2021 beim Streit über die Aufteilung einer Geldbuße ist die Benutzung von Kronzeugenerklärungen und Vergleichsausführungen nicht verboten; für andere Unterlagen ist es dort `offen`.
* **Frühjahr 2020:** § 37h, § 43 Abs 2, § 49 Abs 2 und § 54 rechnen mit §§ 1, 2 und 6 des 1. COVID-19-Justiz-Begleitgesetzes; wo unklar ist, welche Regel gilt, ist es `offen`.
* **§ 39 Abs 2, Kronzeugenunterlagen vor dem 10. September 2021:** bis 26. Dezember 2016 abwägen, danach `offen`, wenn die Abwägung für den Geschädigten ausgeht.
* **§ 37i Abs 2:** `offen`, ob das Verschulden mitgebunden ist.
* **§ 37f Abs 4:** `offen`, ob ein Urteil bindet, das nur auf der Vermutung des Abs 3 beruht. Die Erläuterungen verneinen das, der Text nimmt den Fall nicht aus.
* **§ 39 Abs 2 Satz 2:** `offen`, ob die Staatsanwaltschaft Kronzeugenerklärungen bekommt; RS0125893 ist älter als der Satz.
* **§ 41 Satz 1** nennt Zusammenschlüsse nicht: `offen`.
* **§ 49 Abs 2 vor dem 10. September 2021:** Beim abgewiesenen Antrag auf einstweilige Verfügung 14 Tage oder vier Wochen, dazwischen `offen`.
* **§ 50 Z 5:** Seit 1. Mai 2017 keine Gebühr für einen Rekurs gegen den Hausdurchsuchungsbefehl, auch nicht als sonstiges Verfahren.
* **§ 50 Z 6:** Geänderte Auflagen (§ 12 Abs 3) fallen seit 1. März 2013 nach dem Wortlaut unter die sonstigen Verfahren. RS0123672 betrifft die Fassung davor.
* **§ 54 Satz 2:** Ende der zwei Jahre an einem freien Tag und ruhende Verfahren mit Antrag vor dem 1. Mai 2017: `offen`.

## Nicht gerechnet

* Höhe des Schadens, des Aufschlags und der Gebühr im Rahmen; Verhältnismäßigkeit der Offenlegung; Mutwille; Bescheinigung des Verstoßes. Das sind Eingaben.
* Das alte Recht der Verjährung (`ABGB.VerjaehrungSchadenersatz`), Zeugen und Urkunden nach der ZPO, Einbringung nach § 57.
* Jede dieser Stellen steht im Modulkopf mit Grund.

## Gesucht

Rechtssätze nach Norm und im Volltext zu allen Paragraphen (Justiz, VwGH, VfGH), abgefragt am 25. Dezember 2026. Welche Entscheidungen im Volltext gelesen sind, steht in jedem Modulkopf; die übrigen sind nur als Rechtssatz gelesen. Zu §§ 37l und 37m und zu § 37f wurde kein Rechtssatz gefunden.

EuGH C-536/11, C-191/25, C-267/20 und C-605/21 sind im Volltext gelesen (`tools/cellar.py`). C-57/21 und C-163/21 zur Offenlegung sind nicht ausgewertet und nicht zitiert.

Materialien: ErläutRV 926 BlgNR XXII. GP, 1804 BlgNR XXIV. GP, 1522 BlgNR XXV. GP, 951 BlgNR XXVII. GP.

Neu aus dem RIS geholt: die geltenden §§ 37b bis 57 KartG, dazu alte Fassungen der §§ 37a, 38, 39, 41, 47, 49, 50, 52, 54 und 57. Nach dem Review dazu §§ 1 und 6 des 1. COVID-19-Justiz-Begleitgesetzes (Fassung vom 1. Mai 2020). § 86 (Übergangsrecht) steht wegen der Spannung schon in `stand/`; gerechnet wird er mit Paket 3. Der `.ris-cache` muss vor dem Gate kopiert werden.

## Prüfungen

* **Build:** die sechs Module und beide Fragenmodule zum Kartellrecht ohne Fehler, nach dem Zusammenführen mit `main` (408 Jobs). Kein Gate, kein Vollbau, kein Linkcheck.
* **Mutation:** Im ersten Lauf überlebten 44 von 612 gültigen Mutanten. Die meisten ändern nur Zahlen in Beispieldaten. Echte Lücken gab es in `barauslagenErsatzCent`, `Beschluss.rekursTage`, `Beschluss.rechtzeitig`, `Verfahren.zahlung`, `Stand.gebuehrFestsetzbar` und `spanne`; dafür stehen jetzt Beispiele in den Sätzen. `spanne` ist dabei auch geändert worden (Fristende am freien Tag). Diese Funktionen und `Fall.inFristAb` liefen danach noch einmal: 106 von 110 gültigen Mutanten getötet. Von den 4 übrigen vertauschen zwei die Summanden einer Addition, einer betrifft den Tag des Antrags selbst ohne Wirkung auf das Ergebnis, und einer betrifft in `spanne` nur, wie weit nach einer wirkungslosen Hemmung gezählt ist.
* **Mutation nach dem Review** (nur die geänderten Funktionen): 180 von 194 gültigen Mutanten getötet. Von den 14 übrigen zeigten zwei echte Lücken; dafür stehen jetzt Beispiele in `kartg_verbesserung_frist` und `kartg_gebuehr_ruhen_fruehjahr_2020`. Die anderen ändern das Ergebnis nicht, zum Beispiel weil der 22. März 2020 ein Sonntag war oder weil zwei Summanden vertauscht sind; einer unterscheidet sich nur, wenn offen ist, ob der Karfreitag ein freier Tag ist.
* **Skripte und Zitate:** `check_sources.sh --ohne-tests` und `stellen --streng` (90 Absätze, 152 Sätze) ohne Fehler. Gesetzeszitate der sechs Module online gegen das RIS: kein Fehler. `zitate_gate.py` meldet nichts zum KartG. Auf dieser Maschine nennt es `BVG/Gleichheit.lean` (3 statt 2 Fehlzitate; die Datei ist wie auf main).
