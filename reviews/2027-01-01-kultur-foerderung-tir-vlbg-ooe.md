# Review Kulturförderung Tirol, Vorarlberg, Oberösterreich (Kl. 1 falsches Ergebnis/Lesart, 2 weiter als Satz/Wortlaut, 3 Zitat/Wortlaut, 4 Prosa)
Ooe = OoeKulturFG/Foerderung.lean, Tir = TirKulturFG/Foerderung.lean, Vlbg = VlbgKulturFG/Foerderung.lean, Fragen = Fragen/KulturFoerderung.lean

## Klasse 1
- Ooe `wiederbestellungZulaessig` | 1 | § 9 Abs 2: „für die unmittelbar folgende Funktionsperiode ist nur einmal zulässig“ | zählt alle Perioden (`perioden < 2`) | zwei Perioden mit Pause dazwischen (oder nach zwei Perioden und einer Pause): `some false`, der Text verbietet das nicht. Auch Docstring und Befund „höchstens zweimal bestellt“ sind falsch. Eingabe müsste die unmittelbar vorangegangenen Perioden in Folge sein.
- Ooe Befund 1 (Kunst am Bau) | 1 | § 4a Abs 1: „mindestens 1,5% der Bausumme aller Hochbauten, die vom Land in diesem Zeitraum errichtet wurden“ | „Darunter erfüllt das Vorhaben die Vorschrift nicht“ | ein Bau mit 1 %, ein anderer mit 3 % im selben Zeitraum: die Summe erfüllt, laut Befund verletzt der erste Bau. Es gibt keine Quote je Vorhaben.
- Tir `umlaufBeschlossenFestgestellt` | 1 | § 12 Abs 5: „In dringenden Fällen können Beschlüsse … im Umlaufweg gefasst werden“ | keine Eingabe für Dringlichkeit (auch nicht Frist) | nicht dringende Sache, 6 von 10 Ja: `true` („Beschlossen festgestellt“), der Umlauf war aber unzulässig. Auch der GO-Vorbehalt aus Abs 4 fehlt hier (ob er für den Umlauf gilt, ist offen).
- Vlbg `einberufungVerlangt` | 1 | § 10 Abs 4: „wenn dies zwei Drittel der Mitglieder … unter Angabe des Grundes verlangen“ | Angabe des Grundes fehlt | 6 von 9 verlangen ohne Grund: `some true`.

## Klasse 2
- Vlbg `bestellungZulaessig`, Fragen `frage_kf_vlbg_kommission` | 2 | § 8 Abs 5: „Mitglied nach Abs. 4 lit. b“ | gilt für jedes Mitglied; Antwort „niemand mehr Mitglied dieser Kommission“ | Vorsitz (lit. a) nach zwei Perioden: `some false`, der Text begrenzt ihn nicht.
- Vlbg Liste „Nicht modelliert“ § 9 | 2 | § 9 Abs 3: „Der § 8 Abs. 3 letzter Satz und Abs. 5 gelten sinngemäß“ | „Verordnung ohne Zahl“ | die Amtszeitgrenze für sonstige Kommissionen fällt weg.
- Tir Befund 3 | 2 | – | nennt Satz `tir_beschluss_mehrheit` | den Satz gibt es nicht (nur Beispiele); „nur mit mehr als der Hälfte“ gilt zudem nur bei `goAbweichend = false`.
- Tir/Vlbg `zusageMoeglich` | 2 | Tir § 14b Abs 4 „vor der Einfuhr … zu erteilen“; Vlbg § 12 Abs 3 ebenso | liest `einfuhr`, `ende` nicht | Zusage 1.4.2027, Einfuhr 1.3.2027, Ende 2035: `.ja`, während `zusageZeitig` `.offen` gibt (Folge der Verspätung nennt das Gesetz nicht).
- Tir `zusageMoeglich` | 2 | § 14a Abs 2: „berührt nicht die Zuständigkeiten des Bundes“; nur „gilt insbesondere nicht für … Bundesmuseen“ | `bundeszustaendig = .ja` → `.nein` | Leihgabe, bei der z. B. auch das Ausfuhrverbot eine Rolle spielt: Zusage verneint. Die Unberührtklausel ordnet keinen Ausschluss an (offene Lesart, nicht als Lesart genannt).
- Vlbg `dauerInnerhalbEinesJahres` | 2 | § 12 Abs 3: „längstens jedoch für ein Jahr“, ohne „ab der Einfuhr“ (anders Tir) | rechnet ab Einfuhr | Zusage 1.2.2027, Einfuhr 1.3.2027, Ende 29.2.2028: `.ja`, ab Erteilung gerechnet über ein Jahr. Fehlt unter „Lesarten“.
- Vlbg Befund 3 | 2 | § 10 Abs 7: „einfache Mehrheit der Stimmen“, zu Enthaltungen nichts | als Tatsache „beschlossen“; „Bei gleicher Stimmenlage entscheidet die Stimmenthaltung“ | 3:2 ist keine gleiche Stimmenlage und die Enthaltung entscheidet nichts; das Ergebnis beruht auf der Lesart, die der Befund nicht nennt.
- Vlbg Befund 2 | 2 | § 12 schweigt zu Bundesmuseen | „schließt … nicht aus: Dort entscheidet das Merkmal des Antrags und das öffentliche Interesse“ | Umkehrschluss ohne Satz; auch Auslandsbezug und Erklärung (lit. a, c) entscheiden.
- Tir/Vlbg `zusageMoeglich`, Tags `p14b/abs2`, `p12/abs2` | 2 | „insbesondere … wichtiger Teil der Ausstellung … unverhältnismäßigen Kosten“ | nur eine freie Wertung | wichtiger Teil und sonst nicht ausstellbar, Wertung `.offen` gelassen: `.offen`, obwohl das Gesetz das Interesse bejaht.
- Tir Kopf „Vor dem Stichtag … sagt das Modul nichts“ (ebenso Vlbg, Ooe) | 2 | – | `beschlussfaehigFestgestellt`, `umlaufBeschlossenFestgestellt`, `dauerInnerhalbEinesJahres`, `zusageZeitig`, Formprüfungen, `abs4Anwendbar` haben keinen Stichtag | Docstring „vor dem Stichtag rechnet das Modell nicht“: `beschlussfaehigFestgestellt` gibt für jeden Tag `true`.
- Tir `richtwertCent` | 2 | § 6 Abs 1: „Neu- und Zubauten von Gebäuden des Landes, die öffentlichen Zwecken dienen“ | keine Eingabe, keine genannte Annahme | Sanierung oder privates Gebäude: trotzdem Richtwert.
- Tir „Nicht modelliert“ | 2 | § 4 „darf nur … gewährt werden, die in einem der im § 3 genannten Bereiche kulturell tätig sind“; § 7 Abs 5 lit. c Rückerstattung; § 11 Abs 3 „binnen vier Wochen“; § 12 Abs 1 „mindestens jedoch zweimal jährlich“, „binnen zwei Wochen … Hälfte“ | als Wertung/Organisation/Verfahren abgetan | rechenbare Regeln fehlen ohne tragenden Grund; § 11 Abs 5 fehlt in der Liste ganz.
- Ooe „Nicht modelliert“ | 2 | § 11 Abs 1, 3, 6, 7 (zwei Wochen, Hälfte, Zweidrittelmehrheit), § 10 Abs 1, § 7 Abs 3 (Wahlrecht) | „nicht im Gesetz mit einer Rechtsfolge verbunden“ | die Fristen und Quoren stehen im Gesetz selbst.
- Ooe `ablehnungImGesetzAnfechtbar`, Tag `p5/abs7` | 2 | Abs 7 Satz 1: „Die Gewährung bzw. Nichtgewährung der Förderung hat schriftlich zu erfolgen“ | nur Satz 2 modelliert, Satz 1 nicht ausgewiesen | mündliche Ablehnung: kein Ergebnis zur Form.

## Klasse 3 und 4
- Fragen `frage_kf_vlbg_erklaerung` | 3 | lit. c: „keine Gründe bekannt sind, die Dritte gegen den Rückgabeanspruch … geltend machen könnten“ | „dass keine Dritten Ansprüche erheben“ | anderer Inhalt der Erklärung; „Nein“ selbst stimmt.
- Vlbg `@nicht-modelliert p13/abs1–abs4`, `p10/abs1` | 4 | § 13 Abs 1 Inkrafttreten, Abs 2 Außerkrafttreten, Abs 3 Richtlinien, Abs 4 erstmalige Einrichtung; § 10 Abs 1 ausgewogene Besetzung | Beschreibungen vertauscht bzw. erfunden (z. B. „Wahl des Vorsitzes“).
- Vlbg `beschluss` | 4 | § 10 Abs 7 Satz 3, 4 | Docstring sagt nicht, dass Vorsitz, berichtende Person (Beirat) und Befangene in `ja`/`nein` nicht zählen dürfen.
- Fragen `frage_kf_ooe_ablehnung` | 4 | „nicht anfechtbar“ | Frage „Kann er sich dagegen wehren? Nein“ ist weiter als der Text (Antwort schränkt nur zur Verfassung ein).

## Geprüft und in Ordnung
- Schwellen: über 5,5 Mio (550.000.000 Cent, streng), 50 % mindestens bzw. mehr als 50 %, 1,5 % (3·Summe ≤ 200·Aufwand), 1 v. H.
- Tir Beschlussfähigkeit (Hälfte inklusive), Beschluss (Enthaltung = Nein, Gleichstand nein); Vlbg Hälfte, zwei Drittel, § 13 Abs 5.
- Stichtage gegen die Fassungsvermerke (Tir §§ 12, 14b; Vlbg §§ 10, 12, 13; Ooe §§ 4a, 5, 9), wo eine Funktion einen Stichtag hat.
- Jahresfrist: Jahrestag offen, 29.2. klemmt auf 28.2.; längere Zitate in „…“ der Köpfe sind wörtlich; Frageantworten sonst richtig.
- Nicht geprüft: Rechtsprechungsabfragen, Dokumentnummer Tir § 6, kein Lean-Lauf.


## Erledigung

| Befund | Klasse | Was geschehen ist |
| --- | --- | --- |
| TirKulturFG `umlaufBeschlossenFestgestellt`: Dringlichkeit fehlt | 1 | Eingabe `dringend` eingeführt; ohne Dringlichkeit `false` |
| VlbgKulturFG `einberufungVerlangt`: Angabe des Grundes fehlt | 1 | Eingabe `grundAngegeben` eingeführt |
| OoeKulturFG `wiederbestellungZulaessig`: Pausen | 1 | Lesart im Kopf und Docstring genannt: alle Perioden zählen |
| OoeKulturFG Befund „Kunst am Bau“: Quote je Vorhaben | 1 | Befund auf die Summe über den Zeitraum umgeschrieben |
| FragenKulturFoerderung: Wortlaut der Erklärung, Vorsitz | 3, 2 | Frage an den Wortlaut angepasst |
| Übrige Klasse-2-Befunde (Zusage nach Einfuhr, Bundeszuständigkeit, Jahresfrist Vorarlberg, Stichtage ohne Stichtag, Nicht-modelliert-Listen, Ablehnung Form, Richtwert Bauart) | 2 | Nicht behoben: in PR.md als offene Punkte |
| Übrige Klasse-4-Befunde | 4 | Nicht geändert |
