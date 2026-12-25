# Bericht: KartG Paket 3, Kartellgericht, Bundeskartellanwalt und Übergangsrecht, 25. 12. 2026

Branch `kartg-paket-3`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Es ist das letzte von drei Paketen zum Kartellgesetz 2005 (`reviews/kartg-pakete.json`): § 58 bis § 96 und die Anlage. Damit ist jeder Absatz und Satz des Gesetzes entweder gerechnet oder mit Grund unter ‚Nicht modelliert‘ genannt.

## Was dazukommt

* `KartG/Kartellgericht.lean` (§§ 58 bis 63, Anlage): Besetzung der Senate, landwirtschaftliche Waren, Entscheidung durch den Vorsitz, Abstimmung.
* `KartG/Laienrichter.lean` (§§ 64 bis 73): Eignung, Vorschlag, Amtsende, Enthebung, Vergütung, Liste der Sachverständigen.
* `KartG/Bundeskartellanwalt.lean` (§§ 75 bis 85): Bestellung, Amtsende, Verzicht auf den Prüfungsantrag, Austausch von Kronzeugenerklärungen.
* `KartG/Uebergangsrecht.lean` (§§ 86 bis 96): welche Fassung für alte Fälle gilt, Bagatellkartelle vor 2013, Verfahren aus der Zeit vor 2006.
* `Fragen/Kartellgericht.lean`: 8 Fragen.

Nach dem Review (`reviews/2026-12-25-pr-1377-review.md`) ändert sich ein veröffentlichtes Ergebnis in `KartG/GeldbusseSchuldner.lean`: Bei verbotenen Absprachen vor dem 10. September 2021 haftet die Muttergesellschaft auch ohne eigene Mitwirkung (16 Ok 2/15b). Der Eintrag steht in `CORRECTIONS.md`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `Senat.besetzung`, `laienrichterAus` | § 59 Abs 1 bis 3 | zwei Richter und zwei Laienrichter; landwirtschaftliche Waren der Anlage nur beim Kartellgericht |
| `inAnlage` | Anlage | ganze Nummern `ja`, Teile von Nummern `offen` |
| `Erledigung.durch` | § 62 Abs 1 | Zwischenerledigungen; Antrag einer Partei und Zustimmung der anderen |
| `Person.geeignet` | § 66 | inländisches Studium, Berufserfahrung |
| `jahrDesAmtsendes` | § 69 | Ende des Jahres, in dem das 65. Lebensjahr vollendet wird |
| `Bewerbung.bestellbar` | § 77 | fünf Jahre Erfahrung; Regierungsmitglied in den letzten vier Jahren |
| `Antwort.istVerzicht` | § 82 Abs 1 | 14 Tage |
| `austausch` | § 83a | Zustimmung, oder Erklärung zum selben Verstoß bei der anderen Behörde, die nicht mehr zurückgezogen werden kann |
| `bagatellregel` | § 86 Abs 4 | vor dem 1. März 2013 gebildet; am 25. April 2017 noch nicht beendet |
| `AltesVerfahren.fortsetzung` | §§ 90, 91 | Verfahren, die am 1. Jänner 2006 schon liefen |

## Auslegungen, bitte prüfen

* **Anlage:** Wo sie nur einen Teil einer Nummer des alten Zolltarifs nennt, ist das Ergebnis `offen`.
* **§ 59 Abs 3** gilt nur für Kartelle, nicht für Missbrauch und Zusammenschlüsse.
* **§ 64 Abs 3 und 4:** Mehrere Sitzungen in derselben Sache am selben Tag: Spanne statt fester Zahl.
* **§§ 69 und 78:** Geburtstag am 1. Jänner: zwei mögliche Jahre (VwGH 95/08/0240 gegen 84/03/0354).
* **§ 77 Abs 2 Satz 2:** Die vier Jahre sind vom Tag der Bestellung zurückgerechnet; am Tag genau vier Jahre danach ist es `offen`.
* **§ 82 Abs 1:** Endet die Frist an einem freien Tag, gilt der nächste Werktag nach § 903 ABGB.
* **§ 86 Abs 4 Satz 1 und 2:** Ein kleines Preiskartell, das am 25. April 2017 noch lief, fällt unter die neue Regel. Für die Zeit davor ist es `offen`: Der Text sagt ja, die Erläuterungen wollen keine rückwirkende Strafe.
* **§ 86, Verstöße über einen Stichtag hinweg:** `offen`.
* **§ 87 Abs 2, Verstöße über den 1. Jänner 2006 hinweg:** Verjährung nach dem KartG 2005 (16 Ok 2/15b, 16 Ok 7/15p), Höhe der Geldbuße `offen`.
* **§ 59 Abs 3:** Waren der Anlage und Dienstleistungen zusammen: ein Verfahren mit der Arbeiterkammer.
* **§ 64 Abs 5:** Nur die Pauschale ist um die Hälfte höher, nicht der Ersatz des entgangenen Verdienstes.
* **§ 90 Z 2, Gebühren:** `offen`, weil 16 Ok 9/06 und 16 Ok 11/09 verschieden rechnen.
* **§ 86 Abs 7:** `offen`, ob die Zahl fünf für alle Laienrichter zusammen oder je Kammer gilt.

## Nicht gerechnet

* Beträge der Gehaltsgruppe R2, Dienstrecht, Kanzlei und Abläufe ohne Bedingung.
* Das KartG 1988 selbst.
* Jede dieser Stellen steht im Modulkopf mit Grund.

## Gesucht

Rechtssätze nach Norm und im Volltext zu allen Paragraphen (Justiz, VwGH, VfGH), abgefragt am 25. Dezember 2026. Welche Entscheidungen im Volltext gelesen sind, steht in jedem Modulkopf; RS0120906 (16 Ok 2/06) ist nur als Rechtssatz gelesen. EuGH C-681/11 ist im Volltext gelesen (`tools/cellar.py`). Zu §§ 75 bis 82 und 83a bis 85 ist keine Entscheidung zur geltenden Rechtslage gefunden.

Materialien: ErläutRV 926 BlgNR XXII. GP, 1522 BlgNR XXV. GP, 951 BlgNR XXVII. GP.

Neu aus dem RIS geholt: die geltenden §§ 58 bis 96 KartG und die Anlage, dazu alte Fassungen der §§ 2, 60, 61, 68, 73, 75 und 79. Der `.ris-cache` muss vor dem Gate kopiert werden. Die Anlage steht ohne Hash in `stand/`, weil das Werkzeug Anlagen auslässt.

## Prüfungen

* **Build:** die vier Module und alle drei Fragenmodule zum Kartellrecht ohne Fehler, nach dem Zusammenführen mit `main`. Kein Gate, kein Vollbau, kein Linkcheck.
* **Mutation:** Im ersten Lauf überlebten 84 von 449 gültigen Mutanten, fast alle in der Liste der Anlage (`inAnlage`). Dafür gibt es jetzt einen Satz über alle 40 Nummern (`kartg_anlage_vollstaendig`), dazu Beispiele für `laienrichterAus` und `Antwort.istVerzicht`. Diese drei Funktionen liefen danach noch einmal: 118 von 118 gültigen Mutanten getötet. Übrig ist einer, der nur eine Zahl in Beispieldaten ändert.
* **Skripte und Zitate:** `check_sources.sh --ohne-tests` und `stellen --streng` (alle KartG-Module: 325 Absätze, 686 Sätze) ohne Fehler. Gesetzeszitate online gegen das RIS: kein Fehler. `zitate_gate.py` meldet nichts zum KartG; auf dieser Maschine nennt es `BVG/Gleichheit.lean` (3 statt 2 Fehlzitate; die Datei ist wie auf main).
