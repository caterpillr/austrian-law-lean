Inoffiziell, keine Rechtsauskunft.

# Unabhängige semantische Prüfung: Salzburger Jagdgesetz 1993, §§ 15 bis 40 (Jagdpacht)

Umfang: `SbgJagdG/{Jagdgebiet,Verpachtung,Paechter,Pachtende}.lean`, `Fragen/JagdpachtSalzburg.lean`, Eintrag in `site/befunde.md`. Geprüft gegen die gespeicherten RIS-Texte; kein Bau, keine RIS-Abfrage.

Ergebnis: Keine verdrehte Ungleichung; die Antworten der neun Fragen und die nachgerechneten Grenztage stimmen im Modell. Kein Fund der Klasse 1. Ein Fund der Klasse 2, vier der Klasse 3, sieben der Klasse 4.

## Klasse 2

**1. Auffangregel des § 17 Abs 3a übersehen.** `Jagdgebiet.vorpachtberechtigt`, Befund „Zwei gleich starke Bewerber“ und Docstring zu `vorpacht_gleichstand` („sagt der Text nichts“). Nach dem letzten Satz des Abs 3a gilt: Kann nach den vorstehenden Bestimmungen niemand festgestellt werden, steht das Recht „der Reihe nach“ nach der Länge der Grenze zu. Beispiel: `[⟨1,40,300⟩, ⟨2,40,300⟩, ⟨3,10,500⟩]` (Fläche 90, Umfang 1000): Nach diesem Satz kommt Bewerber 3 in Betracht, das Modell liefert `none`. Bei nur zwei gleichen Bewerbern bleibt es offen.
Fix: Befund und Docstrings auf „bei Gleichstand ist offen, ob die Reihenfolge nach der Grenzlänge (letzter Satz) weiterhilft“ ändern; alternativ bei Gleichstand die längste Grenze unter den übrigen prüfen und die Lesart nennen.

## Klasse 3

**2. Zustimmung der Jagdkommission fehlt.** `Paechter.genehmigungZuErteilen .ja .nein = .ja`, auch wenn die Kommission nicht zugestimmt hat. § 35 Abs 2 Satz 1: Die teilweise Überlassung ist „nur mit Zustimmung der Jagdkommission zulässig“. Fix: Parameter `kommissionStimmtZu`, ohne ihn `.nein`.

**3. Befund zur Jagdgesellschaft lässt die Bedingungen weg.** `Paechter`, `## Befunde`: „ist die Pacht erloschen, kann aber fortgesetzt werden“. § 26 Abs 6 letzter Fortsetzungssatz verlangt § 25 Abs 2 und (seit 4. 5. 2024) die Zustimmung des Verpächters; der eigene Satz `gesellschaft_rest_eins` zeigt ohne Zustimmung `erloschen`. Fix: „… kann nur mit Zustimmung des Verpächters und unter § 25 Abs 2 fortgesetzt werden“.

**4. Fristfunktionen der §§ 28 bis 34 ohne Zeitprüfung.** `pachtbedingungenRechtzeitig`, `beschlussRechtzeitig`, `widerspruchRechtzeitig`, `kautionRechtzeitig` u. a. liefern für Tage vor dem 1. 3. 2015 sichere Antworten nach heutiger Fassung. § 163 Abs 7 nennt Änderungen der §§ 28, 30 bis 34 durch LGBl Nr 21/2015; die früheren Texte sind hier nicht gespeichert. Der Kopf („Funktionen mit `stichtag` …“) deckt das nicht. Fix: vor `seit2015` `.offen`, oder im Kopf sagen, dass diese Funktionen nur Vorgänge ab 1. 3. 2015 meinen. Ebenso bei `anteilVerfaellt` sagen, welcher Tag `stichtag` ist (Anteil 2024, Frist 2025: 4 oder 7 Euro; eine Übergangsregel nennt § 164 Abs 2 nicht).

**5. Voraussetzungen nicht geprüft.** `Jagdgebiet.teilungMoeglich true .ja .ja [] = .ja`, ebenso mit nur einem Teil, obwohl eine Teilung mindestens zwei Gebiete ergibt. `Verpachtung.zuschlagMoeglich` zählt jedes Anbot, obwohl § 28 Abs 1 Anbote ungeeigneter Bieter außer Betracht lässt. Fix: `teile.length < 2` ergibt `.nein`; bei `zuschlagMoeglich` im Docstring „Anbote zugelassener, nach §§ 25 und 26 geeigneter Bieter“ als Voraussetzung der Eingabe nennen.

## Klasse 4

6. Fragen: `frage_widerspruch`, `_ausrufpreis`, `_verfall`, `_gesellschaft`, `_aufloesung`, `_tod`, `_kaution` nennen Salzburg nicht im Fragetext. „In Salzburg“ ergänzen. Bei `frage_verfall` die Frist (acht Wochen) nennen.
7. `site/befunde.md`, Eintrag Jagdpacht: Frist fehlt („binnen vier Wochen ab Kundmachung beim Gemeindeamt“), kein Satzname (`widerspruch_haelfte`).
8. `Verpachtung.Widerspruch.eigentuemer` („Zahl aller Grundeigentümer“): gezählt werden nach § 19 Abs 1 nur Eigentümer von Grundstücken, auf denen die Jagd nicht ruht. Docstring ergänzen.
9. `ausrufpreis_halbiert` beweist nur „höchstens die Hälfte“ (`2 * neu ≤ p`). Zusätzlich `p ≤ 2 * neu + 1` beweisen.
10. `Jagdgebiet.mindestmassGewahrt`: Mit abgerundeten Hektar gilt ein kleines Gebiet, das von 100,9 auf 100,1 ha sinkt, als „nicht herabgesetzt“. Quadratmeter wie bei `Bewerber` verwenden oder die Grenze nennen.
11. `teilungMoeglich` mit `antrag = false` ist `.nein`, obwohl § 16 Abs 3 eine Teilung von Amts wegen zulässt. Im Docstring sagen: „`nein` heißt nur: nicht auf Antrag nach Abs 1“.
12. `zahlung_nur_auf_antrag` umfasst auch lit b und c (Jagdleiter, Jagdkarte), nicht nur Zahlungen; Name anpassen.

## Ohne Befund

Zurückberechnete Fristen (30. 6., 31. 8.; freier Tag nie nach hinten), § 30 Abs 2 und 4, §§ 33, 36 und 38 (Grenztage), § 34 (4/7 Euro), § 37 Abs 1, § 40 Abs 1. § 26 Abs 6 und 7 in der Fassung vor 2024 stimmen bis auf die Zustimmung mit heute überein.
Stichprobe „keine Wirkung“ bzw. nicht modelliert: § 10 (Ruhen; wirkt nur über § 19 Abs 1, siehe Fund 8), § 19, § 24 (Abs 2 letzter Satz im Kopf genannt).

## Rechtsprechung

Gelesen: VwGH Ra 2025/03/0105 (Wiedergabe trägt). Nicht geprüft, weil kein Text gespeichert ist: Ra 2018/03/0035, 2012/03/0132, 99/03/0012, 2000/03/0246, VfSlg 15.579/1999. Davon hängen die Spannung zu § 18, `abrundung_ohne_einvernehmen` und `unwirksamerklaerungAntrag` ab.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Behoben im Text: Bei Gleichstand bleibt als Lesart offen, ob der letzte Satz des § 17 Abs 3a weiterhilft (auch Bewerber ohne die Voraussetzungen kämen sonst zum Zug). Das Ergebnis bleibt `none`. |
| 2 | Behoben: `genehmigungZuErteilen` verlangt die Zustimmung der Jagdkommission. |
| 3 | Behoben: Befund nennt § 25 Abs 2 und die Zustimmung des Verpächters. |
| 4 | Behoben: Fristfunktionen der §§ 28 bis 34 antworten für Anlässe vor dem 1. März 2015 mit `offen`; beim Verfall steht im Docstring, was `stichtag` wählt. |
| 5 | Behoben: Teilung braucht zwei Gebiete; die Voraussetzung an die Anbote steht im Docstring. |
| 6 | Behoben: Die Fragen nennen Salzburg und beim Verfall die acht Wochen. |
| 7 | Behoben: Frist und Satzname im Eintrag der Befunde. |
| 8 | Behoben: Docstring zu `eigentuemer`. |
| 9 | Behoben: `ausrufpreis_halbiert` beweist beide Schranken. |
| 10 | Behoben: `mindestmassGewahrt` rechnet in Quadratmetern. |
| 11 | Behoben: Docstring zu `teilungMoeglich`. |
| 12 | Behoben: Der Satz heißt `lit_b_bis_e_nur_auf_antrag`. |

Nicht erledigt: Die als nicht gespeichert genannten Entscheidungen wurden nicht nachgeprüft.
