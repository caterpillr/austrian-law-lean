# Review: Oö. Väter-Karenzgesetz, Teilzeit (§§ 9, 10, 16), Adoption, Verhinderung, Beschäftigung (§§ 5, 6, 8a, 11, 12)

Keine Rechtsauskunft. Siehe README.

Vorgehen: zuerst blind aus dem Gesetzestext die Fragen und Grenzfälle beantwortet, dann den Code verglichen. Lean und das Gate
wurden nicht ausgeführt, die Zitate nur gegen den bereitgestellten Gesetzestext gelesen (kein Treffer mit Abweichung).

## Blindantworten (vor dem Lesen des Codes)

* Teilzeit ohne Karenz, Kind 1. 3. 2027: bis 28. 2. 2031; mit gleichzeitiger Teilzeit der Mutter bis 28. 2. 2029, verlängerbar nach Abs 2.
* Karenz nur im ersten Lebensjahr: bis zum dritten Geburtstag (verschoben nach Abs 4).
* 16 von 40 Stunden am 1. 3. 2030: nein. 15 und 15 im Landesdienst: nein. Ablehnung trotz anderem Arbeitsplatz: nein.
* Ablehnung 8. 4. 2027: 22. 4. sicher, bis 29. 4. je nach Lesart offen.
* Adoption mit 20 Monaten: bis zu sechs Monate, auch über den zweiten Geburtstag. Pflegekind mit fünf: sechs Monate.
* Spital: ja, grundsätzlich bis zum zweiten Geburtstag. Beschäftigung: 13 Wochen. Definitivstellung: erst nach dem 28. 5. 2029.

Die Zahlen der Funktionen stimmen an den geprüften Grenzen (18., 24., 36., 84. Lebensmonat, 29. Februar, 8 und 12 Wochen) mit den
Blindantworten überein. Die Funde betreffen Voraussetzungen und Überschriften.

## Klasse 1: falsches Ergebnis

1. `Fragen/OoeVaeterKarenz.lean`, `frage_oo_teilzeit_sechzehn_stunden`: „Mit 20 Stunden geht es weiterhin“ stimmt nicht allgemein.
   Die Frage nennt weder Karenz noch die Teilzeit der Mutter. Bei Karenz nur im ersten Lebensjahr endet der Anspruch mit dem
   36. Lebensmonat (§ 9 Abs 3 Z 2), also ebenfalls am 28. 2. 2030; bei gleichzeitiger Teilzeit der Mutter schon früher. Der Satz
   beweist nur `ausmassZulaessig`, nicht den Anspruch.
   Vorschlag: „Mit 20 Stunden steht das Ausmaß nicht entgegen; ob Sie dann noch Anspruch haben, hängt von Karenz und Teilzeit der
   Mutter ab.“
2. Ebenda, `frage_oo_teilzeit_ohne_karenz`, und `OoeVaeKG/Teilzeit.lean`, `anspruchBisMonat`: Als Karenz zählt auch die der Mutter.
   § 9 Abs 3 nennt ausdrücklich Karenz nach dem Oö. MSchG und gleichartigen Vorschriften. „Sie nehmen keine Karenz“ führt deshalb
   nicht zu 48 Monaten, wenn die Mutter (der übliche Fall) im ersten Jahr in Karenz war: dann gilt Abs 3 (36 Monate, verschoben nach
   Abs 4). Weder Docstring noch Modulkopf sagen, wessen Karenz `karenzGenommen`, `unterMonate` und `ueberMonate` meinen.
   Vorschlag: Frage „Weder Sie noch die Mutter nehmen Karenz“; Parameter als „Karenz eines Elternteils“ dokumentieren, § 9 Abs 3
   im Kopf zitieren.
3. `Fragen/OoeVaeterKarenz.lean`, `frage_oo_teilzeit_nach_karenz`: „Haben Sie die Karenz schon vor dem ersten Geburtstag beendet,
   verlängert sich die Zeit“ stimmt nicht, wenn die Mutter im Anschluss Karenz genommen hat (gleiche Ursache wie Fund 2).
   Vorschlag: „Wurde vor dem ersten Geburtstag von keinem Elternteil durchgehend Karenz genommen, …“, die Frage entsprechend.
4. `OoeVaeKG/Teilzeit.lean`, `nachAblehnung`: Lesart B wird als `meldung + 28` gerechnet. Rückt das Ende der ersten zwei Wochen
   wegen eines Feiertags, läuft B ab dem verschobenen Ende. Beispiel: Meldung 13. 5. 2027, erste Frist endet Freitag 28. 5.
   (27. 5. Fronleichnam); nach B reicht noch Freitag 11. 6., das Modell rechnet Donnerstag 10. 6. und sagt am 11. 6. `nein`
   (aus dem Code abgeleitet, nicht ausgeführt). Vorschlag: `spaet := (r.ende k (erste.spaet + 14)).spaet`, Beispiel dazu.

## Klasse 2: irreführend oder zu weit

5. `OoeVaeKG/Adoption.lean`, `spaetestesEnde` (und `spaetestesEnde_beispiele`, Modultabelle, Befund): Das ist nicht das späteste
   Ende. § 5 Abs 2 lässt den Beginn auch im Anschluss an eine Karenz der Mutter zu; dann endet die Karenz später. Der Docstring sagt
   das selbst. Vorschlag: Beginn als Eingabe (`fristEnde beginn 6`, `none` vor der Übernahme) oder Umbenennung in
   `endeBeiBeginnMitUebernahme`.
6. `OoeVaeKG/Adoption.lean`, `verhinderungsAnspruch`: liefert sicheres `ja`, obwohl zwei Voraussetzungen des § 6 Abs 1 fehlen und
   nicht unter „Nicht modelliert“ stehen: dass die Mutter verhindert ist, das Kind selbst zu betreuen (Spital mit dem Kind), und die
   Altersgrenze (zweites Lebensjahr, außer Satz 2). Für ein zehnjähriges Kind kommt ebenfalls `ja`.
   Vorschlag: Felder `kannNichtBetreuen` und Alter bzw. Tag, oder beides im Docstring und unter „Nicht modelliert“ nennen.
7. `OoeVaeKG/Teilzeit.lean`, `haelfte_immer`: „Mindestens die Hälfte ist an jedem Tag zulässig“; der Anspruch endet spätestens mit
   dem vierten Geburtstag, das Beispiel liefert `some true` für 2035. Vorschlag: „Das Ausmaß steht an keinem Tag entgegen (die
   Dauer prüft `anspruchEnde`)“.
8. `OoeVaeKG/Teilzeit.lean`, Docstring `anspruchBisMonat`: „Die Staffel ist wortgleich mit dem NÖ VKUG“. § 9 Abs 3 Oö. VKG nennt
   im Unterschied zu dem im NÖ-Modul zitierten Satz ausdrücklich auch Karenz nach dem MSchG; „wortgleich“ ist nicht belegt.
   Vorschlag: „dieselben Monatszahlen“.

## Klasse 3 und 4: kleinere Punkte

9. `frage_oo_teilzeit_ohne_karenz`: Bei gleichzeitiger Teilzeit fehlt die Verlängerung nach § 9 Abs 2 („nur bis … “ ist zu eng).
10. `frage_oo_verhinderung_spital`: „längstens bis zum zweiten Geburtstag“ ohne die Ausnahme des § 6 Abs 1 Satz 2.
    `frage_oo_adoption_zwanzig_monate`: gemeinsamer Haushalt und übrige Voraussetzungen fehlen.
11. `spaetereKarenzBis`: die Voraussetzungen der §§ 2 und 3 (gemeinsamer Haushalt, Mindestdauer) sind weder Eingabe noch als
    Annahme genannt.
12. `adoptivMeldungImAnschluss`: `@key …/p10/abs2`, modelliert ist nur die Meldefrist zu Z 2 und 3, nicht der Beginn nach Abs 2.
13. Der Befund zum Verweis auf „§ 2 Abs. 1 Z 2“ steht als Frage im Modulkopf; nach AGENTS.md 8a gehört ein solcher Textfehler auf
    die Seite „Fehler“ (nach Prüfung der Fassungsgeschichte).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Antwort in `frage_oo_teilzeit_sechzehn_stunden` sagt nur noch, dass das Ausmaß nicht entgegensteht; der Anspruch hängt von Karenz und Teilzeit der Mutter ab. |
| 2 | Docstring von `anspruchBisMonat`: ‚Karenz‘ zählt für beide Elternteile (§ 9 Abs 3). Die Frage setzt voraus, dass weder Vater noch Mutter in Karenz waren. |
| 3 | `frage_oo_teilzeit_nach_karenz` spricht von der Karenz beider Elternteile. |
| 4 | `nachAblehnung`: Lesart B läuft nun ab dem verschobenen Ende der ersten zwei Wochen; Beispiele zur Meldung vom 13. Mai 2027 ergänzt. |
| 5 | Umbenannt in `endeBeiBeginnMitUebernahme`; der Docstring sagt, dass es kein spätestmögliches Ende ist. |
| 6 | Neue Eingaben `kannNichtSelbstBetreuen` und `innerhalbAltersgrenze` mit Beispielen. |
| 7 | Docstring von `haelfte_immer` eingeschränkt auf das Ausmaß. |
| 8 | ‚wortgleich‘ ersetzt durch ‚dieselben Monatszahlen‘. |
| 9, 10 | Fragen um die Verlängerung nach § 9 Abs 2, die Ausnahme des § 6 Abs 1 Satz 2 und den gemeinsamen Haushalt ergänzt. |
| 11 | Die Voraussetzungen der §§ 2 und 3 stehen unter ‚Nicht modelliert‘. |
| 12 | `@key` für § 10 Abs 2 entfernt, stattdessen `@nicht-modelliert` mit Grund. |
| 13 | Fassungsgeschichte nachgelesen: Die Fassung von 2002 (`LOO40002683`) hatte in § 2 Abs 1 eine Z 2 (Mutter ohne Anspruch auf Karenz); Befund neu gefasst. Eine Fehlerseite braucht ein Issue und ist als offener Punkt vermerkt. |
