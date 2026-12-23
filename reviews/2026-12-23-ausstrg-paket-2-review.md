# Review AußStrG Paket 2 (§§ 36 bis 80a), 23. Dezember 2026

Hinweis: Bericht eines KI-Agenten; der Stand der Befunde steht im Abschnitt „Erledigung“.

Gelesen: die zwölf neuen Module, die Änderungen in `AussStrG/Geltung`, `GBG/Rekursfolgen`, `Fragen/Ausserstreit` und der Paketbericht. Nichts gebaut, nichts geändert.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 59 Abs 3** (`20003047/p59/abs3`), `AussStrG/Geltung.lean:107` und `:236`, `AussStrG/RekursAusspruch.lean:38`: Die geltende Fassung des Abs 3 wird erst ab 1. Jänner 2017 angesetzt. Der VfGH (4. Dezember 2014, G135/2014) hat die Wortfolge „und 60 Abs2“ aufgehoben; RIS führt die bereinigte Fassung (NOR40167551) ab 1. August 2015, mit demselben Wortlaut des Abs 3 wie heute. Richtig wäre `59, 3 => 2015-08-01`, mit den Grenztagen 31. Juli und 1. August 2015; Modulkopf („VfGH nicht abgefragt“) und Paketbericht („keine Aufhebung gefunden“) wären zu ergänzen.
2. **§ 43 Abs 2 und 4** (`p43/abs2`, `p43/abs4`), `AussStrG/Rechtskraft.lean:122`, Test `:190`: `zustellungNachVerzicht` überschreibt die Erstreckung. Der Test behauptet Wirkung am Tag 7, obwohl `erstrecktSichAufAlle = true` ist und noch eine Partei anfechten kann. Nach Abs 2 treten die Wirkungen „erst ein, wenn er von keiner Partei mehr angefochten werden kann“; bei Erstreckung dürfte die Zustellung den Zeitpunkt höchstens hinausschieben (oder das Eingabefeld müsste den Verzicht aller Parteien verlangen).
3. **§ 74 Abs 3** (`p74/abs3`), `AussStrG/Abaenderungsantrag.lean:188`, Test `:287`: Die Rechtskraft der Zurückweisung ersetzt das Ereignis nach Abs 2. `fristbeginn74 ⟨50, 10, some 30⟩ = 30` lässt die Frist vor der Kenntnis beginnen. „erst mit“ schiebt nur auf; richtig wäre das Maximum aus Ereignis, Rechtskraft der Zurückweisung und Rechtskraft des Beschlusses.
4. **§ 37 Abs 1** (`p37/abs1`), `AussStrG/Beschluesse.lean:156`, Test `:291`: Nicht fällig und Regelung erfordert den Zuspruch nicht ergibt `nichtGeregelt`. Der Satz sagt „nur zulässig, wenn“; richtig wäre `ausgeschlossen`.
5. **§ 78 Abs 2** (`p78/abs2/satz1`), `AussStrG/Kostenersatz.lean:104`: Bei Teilerfolg wird der Bruttoanteil zugesprochen. OGH RS0126998 (1Ob57/11f, 1Ob117/11d, 1Ob137/17d): »Jedenfalls bei einem bezifferten Begehren (hier: Ausgleichszahlung gemäß § 94 EheG) ist § 78 Abs 2 AußStrG im Sinn der herrschenden Auffassung zu § 43 ZPO anzuwenden (Ersatz der „Barauslagen“ nach der Erfolgsquote; im Übrigen „Quotenkompensation“).« Bei halbem Erfolg ergibt das für die übrigen Kosten 0 statt 50 %, bei drei Vierteln die Hälfte statt drei Viertel. Richtig wäre Quotenkompensation mit getrennten Barauslagen (oder `offen` außerhalb von Voll- und Nullerfolg). Modulkopf und Bericht nennen den Rechtssatz nicht; die Frage zum Kostenersatz ist mitbetroffen.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

6. **§§ 72, 73** (`p72`), `AussStrG/Abaenderungsantrag.lean:113`: `abaenderungStatthaft72 true true .nein = besteht`, ohne Eingabe für die Verfahren, in denen das Gesetz den Abänderungsantrag ausschließt (§ 90 Abs 2 Adoption, § 107 Abs 1 Z 4 Obsorge und Kontakt, § 139 Abs 2 Erwachsenenvertretung, § 180 Abs 2 nach Rechtskraft der Einantwortung). Richtig wäre eine Eingabe für die Verfahrensart oder ein ausdrücklicher Vorbehalt mit `offen`.
7. **§ 48 Abs 2 Satz 2** (`p48/abs2/satz2`), `AussStrG/Rekurs.lean:213` (`spaetestes`, `:149`): `[some 100, none]` am Tag 3 ergibt `offen`, obwohl die Frist der ersten Partei noch läuft und jene der anderen noch nicht begonnen hat. Richtig wäre `ja`, sobald irgendeine Frist am Tag noch offen ist.
8. **§ 57 Z 1** (`p57/z1`), `AussStrG/RekursAufhebung.lean:113` und `:133`: Beim Mangel der Fassung fehlt die Ausnahme „außer in den Fällen des § 39 Abs. 4“ für die fehlende Begründung. Richtig wäre eine eigene Eingabe.
9. **§ 50 Abs 1 Z 4** (`p50`), `AussStrG/Rekurs.lean:267`: Bei einem Sachbeschluss ohne die Voraussetzung der Z 4 lautet das Ergebnis `nichtGeregelt`, bei zwei Rekursen oder `sonstiges` dagegen `ausgeschlossen`, obwohl die Aufzählung in allen Fällen abschließend ist. Ebenso gibt `nachFristAnfechtbar46 … .nein` `nichtGeregelt`, obwohl der verspätete Rekurs nach § 54 zurückzuweisen ist. Richtig wäre `ausgeschlossen`.
10. **§ 71 Abs 1** (`p71/abs1`), `AussStrG/RevisionsrekursVerfahren.lean:79`: Als `@nicht-modelliert` geführt, obwohl die fehlende Bindung prüfbar ist (der OGH darf trotz Zulassung zurückweisen); zugleich ergibt `ausspruchBindet59 .zulassung` `nichtGeregelt`. Richtig wäre `ausgeschlossen` mit diesem Schlüssel.
11. **§ 78 Abs 2 und 3** (`p78/abs3/satz1`), `AussStrG/Kostenersatz.lean:106`: `ersatz78` sagt ohne Gegner oder ohne Erfolg `selbstTragen`, obwohl sich aus Abs 3 Satz 1 eine Teilung der Barauslagen ergeben kann (eigene Funktion `barauslagenAnteil78`). Richtig wäre ein Ergebnis oder Docstring, der die Barauslagen ausnimmt.
12. **§ 79 Abs 2 Z 1** (`p79/abs2/z1`), `AussStrG/Durchsetzung.lean:49`, Paketbericht Zeile 47: Die Rückzahlung nach § 359 EO ist nur im Modulkopf verwiesen, nicht durch Schlüssel oder Satz belegt; der Bericht führt ‚Höchstbetrag, Rückzahlung‘ mit nur `hoechstbetrag359`. Richtig wäre der Anschluss an `rueckzahlung359` oder die Angabe, dass sie fehlt.
13. **§ 78** (Spannung), `AussStrG/Kostenersatz.lean:41`: Es steht nur, dass das Gesetz keine Wertgrenze für Kostenrekurse kennt. LG Salzburg (29. August 2019, 21R146/19w) wendet § 517 Abs 3 ZPO im Verfahren außer Streitsachen an und hat den Rekurs zurückgewiesen: »der Kostenrekurs ist daher auch im Verfahren außer Streitsachen bei einem EUR 50 nicht übersteigenden Anfechtungsinteresse unzulässig«. Richtig wäre, diese Rechtsprechung zu nennen und die Frage als offen zu führen.

### Klasse 3 (schwacher Satz oder Test)

14. **§ 60 Abs 1** (`p60/abs1`), `AussStrG/RekursAusspruch.lean:152`: `richternamenEnthalten60` gibt nur die Eingabe zurück. Richtig wäre eine Pflichtfunktion ohne diese Eingabe oder mit prüfbarem Tatbestand.
15. **§ 67** / § 126 GBG, `GBG/Rekursfolgen.lean:309`: Die zweite Hälfte von `gbg_zurueckweisung126_wie_67` ist `rfl` über feste Werte; der Satz zeigt keine Gleichheit für alle Eingaben, die der Docstring behauptet. Richtig wäre ein Satz, der beide Funktionen über eine gemeinsame Eingabe verbindet, oder ein vorsichtigerer Docstring.

### Klasse 4 (Prosa)

16. **§ 78**, `AussStrG/Kostenersatz.lean:33`: Im Modulkopf steht der unaufgelöste Platzhalter `{{RS:78:RWZ0000247|…}}`. Richtig wäre der Eintrag im Listenformat oder die Streichung.
17. **§ 80a Abs 1**, `AussStrG/Geltung.lean:119`: Der Kommentar sagt, RIS führe NOR40166314 seit 2015; als Inkrafttreten steht dort der 17. Dezember 2014. Richtig wäre das Datum samt Begründung, warum der 1. Jänner 2015 gewählt ist (praktisch gleich, der Parteiantrag gilt ab dann).
18. **Fragen** (§§ 46, 65, 78), `Fragen/Ausserstreit.lean:44` bis `:73`: Die Rekursantwort sagt nichts zur Schriftform (kein Protokoll) und zur Anwaltsunterschrift beim Revisionsrekurs; die Kostenantwort nennt die häufigsten Laienfälle nicht, in denen es keinen Kostenersatz gibt (Obsorge und Kontakt § 107 Abs 5, Kindesunterhalt § 101 Abs 2, Erwachsenenvertretung § 139 Abs 2, Adoption § 90 Abs 2). Richtig wäre, diese Ausnahmen aufzuzählen.
19. **§ 55 Abs 3** (Spannung), `AussStrG/RekursVerfahren.lean:57`: OGH 3Ob155/17s lässt die Ausdehnung nach RS0126182 ausdrücklich offen (»Selbst wenn man dennoch unterstellen wollte«). Richtig wäre, diesen Vorbehalt zu nennen.
20. **§ 44 Abs 1 Satz 3**, `AussStrG/Rechtskraft.lean:156`: Der Docstring sagt ‚Ja (ein kann)‘, die Funktion gibt ohne die erheblicheren Nachteile `offen`. Richtig wäre ein Docstring, der beide Fälle nennt.
21. **§ 71 Abs 3**, `AussStrG/RevisionsrekursVerfahren.lean:216`: Bei `begruendungsfrei71` heißt `ausgeschlossen`, dass keine Begründung nötig ist; Name und Ergebnis laufen gegeneinander. Richtig wäre ein Name, der nach der Begründungspflicht fragt, oder umgekehrte Ergebnisse.

## Werkzeuge

* `tools/stellen.py` über die 13 Module, `--streng`: ‚154/154 Absätze, 274/274 Sätze zugeordnet; 0 Fehler, 0 Warnungen‘. Die Zahl 250/441 des Berichts gilt für den Ordner und wurde nicht nachgeprüft.
* `tools/hinweise.py`: ‚0 Fehler, 0 Hinweise‘; 91 Rechtssatz-Zitate geprüft, 0 nicht prüfbar. Nichts einzuordnen.
* `tools/zitate.py --offline` je geänderter Datei: ‚OK‘; bei `GBG/Rekursfolgen` zwei Dokumente ohne Text im Zwischenspeicher.
* Mutation: nicht gelaufen (VM-Last), kein maschinenlesbarer Bericht vorgelegt. Laut Paketbericht, ungeprüft: 638 Mutanten, 577 gültig, 562 getötet, 15 überlebt (als äquivalent begründet), 61 ungültig.

## Zusatzfragen

**1. Übergangsrecht.** Geprüft gegen die Vorfassungen der geänderten Paragraphen (§§ 46, 47, 59, 62, 63, 78, 80a); in §§ 36 bis 80a haben sich sonst keine geändert.

| Stelle | Ereignis, Stichtag | Grenztage | gerechnet in | Urteil |
| --- | --- | --- | --- | --- |
| § 46 Abs 3 (§ 207h) | Entscheidung erster Instanz, 1. 7. 2011 | 30. 6. / 1. 7. 2011 | `nachFristAnfechtbar46` | richtig (vor 2005 offen) |
| § 47 Abs 1 (§ 207h) | Entscheidung erster Instanz, 1. 5. 2011 | 30. 4. / 1. 5. 2011 | `protokollrekurs47` | richtig |
| § 59 Abs 2 (§ 207k Abs 1) | 1. 1. 2017 | 31. 12. 2016 / 1. 1. 2017 | `Geltung`, `bewertungsgrenze59` | richtig; § 207k Abs 2 (Verlassenschaft) folgt in Paket 8 |
| § 59 Abs 3 | 1. 8. 2015 | nicht geprüft im Modell | `Geltung` | falsch (Befund 1) |
| § 62 Abs 3 und 5, § 63 Abs 1 (BGBl I 52/2009, Art 16 Abs 4) | Entscheidung zweiter Instanz, 1. 7. 2009 | 30. 6. / 1. 7. 2009 | `wertgrenze62` | richtig |
| § 63 Abs 4 | 23. 5. 2019, keine Übergangsregel gefunden | 22. / 23. 5. 2019 | `Geltung` | richtig |
| § 78 Abs 4 (§ 207q) | 14. 7. 2023, keine Anwendungsregel | Vergleich mit dem Verhandlungstag | `kostenverzeichnisRechtzeitig78` | richtig |
| § 80a Abs 1 und 2 | 2015 und 23. 5. 2019 | | `Geltung` | praktisch richtig (Befund 17) |

§ 203 Abs 6 bis 10 (§§ 43 bis 80) sind im Docstring von `stand` genannt; Funktionen ohne Datumseingabe rechnen sie nicht, was in den Köpfen steht. `bewertungsgrenze59` und `wertgrenze62` prüfen das Datum der ersten Instanz nach § 203 Abs 7 nicht (im Kopf erklärt).

**2. Fristen.** Von Hand nachgerechnet, 14 Tage (Zustellung → letzter Tag): Do 10. 12. 2026 → 24. 12.; Fr 11. 12. → 28. 12.; Sa 19. 12. → 4. 1. 2027; Mi 23. 12. → 7. 1. 2027 (6. 1. Feiertag); Fr 20. 3. 2026 → 7. 4. (Karfreitag, Ostern); Sa 31. 1. → 16. 2.; Sa 14. 2. → 2. 3.; Do 30. 4. → 15. 5.; Mo 11. 5. → 26. 5.; Sa 1. 8. → 17. 8.; Di 24. 11. → 9. 12.; zwei Parteien (2. 3. und 9. 3.) → 16. 3. und 23. 3., nicht aktenkundige Partei bis 23. 3.; Abänderung vier Wochen: 5. 3. → 2. 4., 6. 3. → 7. 4. Die Endtage stimmen mit § 23 und § 126 ZPO überein; keine Fristenhemmung. Bei Nichtzustellung an eine Partei stimmt das Ergebnis nicht (Befund 7). § 46 Abs 3 (früher) wird richtig nach dem Datum der erstinstanzlichen Entscheidung abgegrenzt. Beginn der Abänderungsfrist: Befund 3.

**3. §§ 36 bis 44.** Verkündung, Ausfertigung, Begründung, Berichtigung, Ergänzung und Bindung: ohne Befund außer Befund 4. Rechtskraft, Verbindlichkeit und Vollstreckbarkeit sind nach Wirkung getrennt, die Leistungsfrist verschiebt nur die Vollstreckbarkeit; Befund 2 bei der Erstreckung. § 44: Ausschluss in Personenstandssachen, Notwendigkeit, Änderung und Zuständigkeit sind getrennt; die Rechtsfolgen hängen am Zeitpunkt der Zuerkennung, ohne weiteren Befund außer 20.

**4. §§ 45 bis 57.** Selbststattgebung: Befund 9. Aufhebung und Sachentscheidung: Befund 8. § 55 Abs 3 gegen RS0126182: Alle fünf Entscheidungen im Volltext gelesen: 10Ob49/10v begründet den Satz, 3Ob195/13t folgt, 3Ob155/17s lässt offen, 4Ob53/23g zitiert zustimmend, OLG Wien 6R220/24b wendet ihn an. Die Ausdehnung steht unter Bedingungen (Anhaltspunkte, mögliche Unrichtigkeit); `nichtGeregelt` nach dem Wortlaut mit Spannung ist vertretbar (Befund 19). Zum Gehör siehe auch OGH 5Ob13/22f und 5Ob63/26i: Relevanz nötig.

**5. §§ 59, 62, 63.** `rechtsweg62`: Kosten, Verfahrenshilfe, Gebühren → jedenfalls unzulässig; Aufhebungsbeschluss mit Ausspruch → ordentlich, ohne → unanfechtbar (RS0030814; der Rechtssatz stammt aus dem alten Recht, § 14 AußStrG aF, was im Kopf stehen sollte); Ausspruch fehlt → offen; zugelassen → ordentlich; nicht zugelassen und nicht rein vermögensrechtlich → außerordentlich; Wert über der Grenze → außerordentlich; rein vermögensrechtlich und Wert bis einschließlich Grenze → Zulassungsvorstellung; sonst offen. Das deckt sich mit dem Text, auch genau an der Grenze. Eine zweite Funktion mit anderem Ergebnis außerhalb von `AussStrG` wurde bei der Suche nicht gefunden; GBG nutzt dieselben Helfer, MRG ersetzt nur die Wertgrenze (10 000 Euro). WEG, EO, KartG, UbG und HeimAufG nur über Suche, nicht im Volltext verglichen.

**6. §§ 65 bis 71.** Frist, Beginn, Einbringung, Vorlage und Freistellung entsprechen dem Text. Befunde 10 und 21.

**7. §§ 72 bis 77.** Subsidiarität, Verschulden und Gründe ohne Befund; Verfahrensausschlüsse fehlen (Befund 6), Fristbeginn (Befund 3). § 77 Abs 3 schützt Dritte im Modell so weit wie der Text.

**8. § 78.** Erfolg und Billigkeit: Befund 5. Ausschluss nach Verfahrensart nur als Eingabe ‚sondervorschrift‘ (Befund 18 für die Frage). Verzeichnis und Einwendungen in der Fassung 2023: richtig. ‚Kein Kostenrekurs mit Wertgrenze‘ trifft den Gesetzestext, nicht die Rechtsprechung (Befund 13).

**9. §§ 79, 80.** Zwangsmittel, Grenzen und Verhältnismäßigkeit ohne Befund außer 12; der Vollzug trotz Rekurs läuft nur über § 44.

**10. § 80a.** RIS-Abfrage zur Norm (§§ 36 bis 80a) und Volltextsuche: kein aufhebendes Erkenntnis zu § 80a. Zu § 62a VfGG fand sich nichts, was die Ausnahmen des Moduls ändert; G102/2024 ua (16. September 2024) betrifft § 62a Abs 1 Z 7 und wurde nicht im Volltext geprüft. Der Verweis auf `ZPO` § 528b und das VfGG-Modul passt.

**11. Rechtsprechung.** Die Entscheidungen zu RS0126182 ganz, die übrigen im Volltext an den tragenden Stellen gelesen: 1Ob57/11f (RS0126998), 6Ob164/14g (trägt RS0129752), 4Ob181/05d (trägt RS0120299), 1Ob190/07h (trägt RS0122828), 7Ob16/14z (trägt RS0129368), 4Ob2/07h (trägt RS0122192), 5Ob528/94 (RS0030814, altes Recht). Nach abweichender oder neuerer Judikatur systematisch gesucht nur zu § 55, § 78 und § 517 ZPO; Ergebnis Befunde 5, 13, 19.

**12. Fragen.** Rekursfrist: Zahl, Beginn, Verschiebung und Beispiel stimmen; Annahme und Verweis auf Sondergesetze sind genannt, aber ohne die Fälle (etwa vier Wochen im Miet- und Wohnrecht, 30 Tage im Grundbuch). Kostenersatz: Grundregel nach Befund 5 zu grob, Ausnahmen nach Befund 18. Ein Widerspruch zu älteren Fragen wurde bei einer begrenzten Suche nicht gefunden.

**13. GBG/Rekursfolgen.** Gleiche Ergebnisse wie vorher (nach der Logik verglichen: gleicher Vorgabewert, gleiche Grenzen, Signatur unverändert); nicht gebaut.

**14. Vollständigkeit.** Stichprobe an 16 `@nicht-modelliert`-Marken (p36/abs3, p47/abs3/satz2, p48/abs3, p51/abs2, p51/abs3, p53/t1, p59/abs3/satz1, p60/abs2/satz1 und satz2, p63/abs1/satz2, p63/abs5/satz2, p68/abs5, p71/abs1, p71/abs2/satz2, p75/abs2/satz2, p76/abs2): § 48 Abs 3, § 51 Abs 3 und § 68 Abs 5 sind ohne prüfbare Folge. § 71 Abs 1 nicht (Befund 10). § 51 Abs 2 ist schwach begründet: `vorlageFaellig51` rechnet die vorher nötigen Erhebungen nicht. Typische Fehler: falscher Umkehrschluss oder Ergebnistyp (4, 7, 9), Funktion, die die Eingabe zurückgibt (14), Fassung falsch (1). Rechnungen mit Tagen vor 2000 nicht gefunden.

**15. `verify/zitate_gate.py`.** Keine der geänderten Dateien hat einen Bestandseintrag, die Einzelprüfungen sind fehlerfrei. Das Gate selbst wurde nicht ausgeführt.

RIS-Schreibfehler: § 74 Abs 2 Z 3 „§ 73 Z 4“ statt § 73 Abs 1 Z 4 (im Modul vermerkt); § 207k Abs 2 offenbar ohne Komma zwischen „123“ und „145“.

## Satz für Satz

| § | Ergebnis |
| --- | --- |
| 36, 38 bis 42 | in Ordnung |
| 37 | Befund 4 |
| 43 | Befund 2 |
| 44 | Befund 20 |
| 45, 47, 49 | in Ordnung |
| 46 | Befund 9 |
| 48 | Befund 7 |
| 50 | Befund 9 |
| 51 | schwache Begründung der Marke (Frage 14) |
| 52 bis 54, 56, 58 | in Ordnung |
| 55 | Befund 19 |
| 57 | Befund 8 |
| 59 | Befund 1 |
| 60 | Befund 14 |
| 61 bis 66, 68 bis 70 | in Ordnung |
| 67 | Befund 15 |
| 71 | Befunde 10, 21 |
| 72, 73 | Befund 6 |
| 74 | Befund 3 |
| 75 bis 77 | in Ordnung |
| 78 | Befunde 5, 11, 13, 16, 18 |
| 79 | Befund 12 |
| 80 | in Ordnung |
| 80a | Befund 17 |

## Eigene Mutanten

Keine (Bau wegen VM-Last untersagt).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

* Übersetzung, `lake build`, Mutation, Gate, vollständiges `zitate_gate.py`.
* Rechtsprechung: nur die unter Frage 11 genannten Entscheidungen im Volltext; keine systematische Suche nach Gegenjudikatur zu §§ 43, 44, 46, 49, 59, 62, 73; Treffer jenseits der ersten 50 je Abfrage nicht gelesen.
* WEG, EO, KartG, UbG, HeimAufG im Verhältnis zu §§ 59 bis 63.

Keine Rechtsauskunft. Siehe README.

## Zahl je Klasse

Klasse 1: 5 (Befunde 1 bis 5). Klasse 2: 8 (6 bis 13). Klasse 3: 2 (14, 15). Klasse 4: 6 (16 bis 21).

## Erledigung

Alle 21 Befunde am Normtext und an den genannten Entscheidungen nachgeprüft; alle tragen. Behoben am 23. Dezember 2026.

| Befund | Erledigung |
| --- | --- |
| 1 | `Geltung`: § 59 Abs 3 ab 1. August 2015 (VfGH G135/2014, BGBl I 1/2015), Grenztage als Satz; Anlassfall nach Art 140 Abs 7 B-VG nicht modelliert. |
| 2 | `wirktAb`: bei Erstreckung auf alle gilt der spätere der beiden Zeitpunkte; der Verzicht wirkt je Partei. |
| 3 | `fristbeginn74`: das spätere von Ereignis und Rechtskraft der Zurückweisung. |
| 4 | `leistungAuferlegbar`: nicht fällig ohne Erfordernis ist ausgeschlossen; ohne Fälligkeitsangabe besteht nur, wenn die Regelung den Zuspruch erfordert, sonst offen. |
| 5, 11 | `ersatz78` gibt Vertretungskosten und Barauslagen getrennt: beim bezifferten Teilerfolg Quotenkompensation und Barauslagen nach Quote (`ZPO.Kosten`, `ausstr_kosten_wie_zpo`), beim unbezifferten offen; ohne Gegner Barauslagen nach Abs 3. |
| 6 | Eingabe `Verfahrensart72` mit den Ausschlüssen der §§ 90 Abs 2, 107 Abs 1 Z 4, 111d Abs 1, 139 Abs 2, 180 Abs 2. § 139 Abs 2 steht im Abschnitt über Vermögensrechte gesetzlich vertretener Personen, nicht im Erwachsenenschutzverfahren; § 84 ist kein Ausschluss. |
| 7 | `nichtAktenkundigDarfBeantworten`: je Partei; nicht begonnen und unbekannt getrennt. |
| 8 | Eingabe `Fassungsmangel57` mit der Ausnahme des § 39 Abs 4. |
| 9 | `nachFristAnfechtbar46` und `selbststattgebung50` geben ‚ausgeschlossen‘. |
| 10 | Neue Funktion `ohgGebunden71`; `ausspruchBindet59` bleibt, weil § 71 Abs 1 nur vom Obersten Gerichtshof spricht. |
| 12 | `rueckzahlung79` über `EO.Unterlassung355.rueckzahlung359`. |
| 13 | `kostenrekursKleinbetrag78` und Registereintrag mit beiden Lesarten; nur Landesgericht, keine Entscheidung des OGH gefunden. |
| 14 | `richternamenVollstaendig60` prüft die genannten gegen die mitwirkenden Richter. |
| 15 | `gbg_zurueckweisung126_wie_67` über eine gemeinsame Eingabe für alle Fälle. |
| 16 | Platzhalter gestrichen, RWZ0000247 unter den gelesenen Rechtssätzen ohne Beitrag. |
| 17 | Kommentar nennt den 17. Dezember 2014 und den Grund für den 1. Jänner 2015. |
| 18 | Fragen ergänzt: Schriftform, Anwaltsunterschrift, Sonderfristen, Verfahren ohne Kostenersatz. |
| 19 | Vorbehalt aus 3Ob155/17s genannt. |
| 20 | Docstring nennt beide Fälle. |
| 21 | Umbenannt in `begruendungsPflicht71`. |

Zusatzfrage 5: RS0030814 ist als altes Recht gekennzeichnet (§ 64 Abs 1 sagt heute dasselbe). Zu §§ 59 bis 63 mit WEG, EO, KartG, UbG und HeimAufG verglichen: keine Funktion gibt auf dieselbe Frage eine andere Antwort.

Zusätzlich (aus Paket 3 gemeldet): `rekursRechtzeitig46` hat die Eingabe `Eigenfrist46` (etwa § 91b Abs 4, § 98 Abs 4); `rekursfristEnde46` rechnet nur die vierzehn Tage und sagt das. Der doppelte Satzname `ausstr_abs3_grenzen` heißt in `Rekurs` jetzt `ausstr_rekurs_abs3_grenzen`.

**Mutation** (`tools/mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen): 204 Mutanten, 179 gültig, 178 getötet, 1 überlebt, 25 ungültig. Der Überlebende vertauscht die Operanden von `Wertung.oder` in `nichtAktenkundigDarfBeantworten` und ist gleichwertig. Ohne Mutanten: `richternamenVollstaendig60`, `ohgGebunden71` (durch `decide`-Sätze belegt).

**Offen:** Kostenersatz beim unbezifferten Teilerfolg; Kostenrekurs bis 50 Euro ohne Entscheidung des OGH; kein Gate und kein Vollbau (nur geänderte Module und ihre Aufrufer mit `--wfail`).


## Gate

23. Dezember 2026, Stand `6f032cc5`: `verify/gate.sh` mit allen Spalten grün; die Negativkontrollen sind übersprungen (kein Prüfcode geändert).
