# Review BB-PG Hinterbliebene (§§ 13 bis 22, § 70), Module `Witwen`, `Waisen`, `Hinterbliebene`, Fragen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Unabhängige Gegenprüfung: zuerst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, danach der Code. Nichts gebaut; die
Gegenbeispiele sind aus den Definitionen von Hand gerechnet. Die Klassen 1 bis 4 folgen dem Skill `semantische-pruefung`.

Pfade: `W` = AustrianLawLean/BBPG/Witwen.lean, `Wa` = …/BBPG/Waisen.lean, `H` = …/BBPG/Hinterbliebene.lean,
`F` = AustrianLawLean/Fragen/BundesbahnHinterbliebene.lean.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund. Grenzen am 18., 27. und 35. Geburtstag, 31.12.2020/1.1.2021, sechs Monate (§ 18 Abs 2), 54 Monate (§ 19),
11/12 Monate (§ 22) und die Sätze 9,96/24,9/24/36 stimmen mit der eigenen Rechnung überein. Die geprüften „…“-Zitate in den
drei Modulen stehen wörtlich im Text.

## Klasse 2 (Widerspruch zum Rechtstext oder zur Prosa)

**2-1. `uebergangsbeitrag` verlangt von jeder Witwe, „anderer Elternteil“ zu sein.** `W` Zeile 214; Test in `betraege_beispiele`.
§ 15 Abs 1: „Ist die Witwe im Zeitpunkt des Todes des Beamten oder der Beamtin, die gemäß § 144 … anderer Elternteil ist,
schwanger“. Der Relativsatz („die“) gehört zur Beamtin. Schwanger ist die Witwe; sie kann nicht zugleich anderer Elternteil
ihres eigenen Kindes sein. Das Modell (Docstring „die schwangere Witwe (anderer Elternteil nach § 144 ABGB)“) gibt für die
schwangere Witwe eines Beamten `uebergangsbeitrag true false .nein b = none` und hält das als Beispiel fest.
Vorschlag: Die Bedingung nur beim Tod einer Beamtin stellen (Eingabe etwa `verstorbenWeiblich`, dann `andererElternteil`);
Beispiel, Docstring und Kommentar anpassen.

**2-2. `ruht` lässt auch den Anspruch nach Abs 8a (Freiwilligendienst) ruhen.** `Wa` Zeile 101.
§ 16 Abs 10 nennt nur „Der Anspruch … nach den Abs. 2 und 9 ruht“. Die Funktion kennt den Anspruchsgrund nicht und gibt für
jedes Kind ab 18 mit ausreichenden Einkünften `ja`, also auch für eines, das nur nach Abs 8a anspruchsberechtigt ist. Der
Docstring nennt selbst „(Abs 2 und 9)“. Vorschlag: Anspruchsgrund als Eingabe; Beispiel für Abs 8a mit `nein`.

**2-3. `frage_geschieden`: „Nein“ ist so nicht richtig.** `F` um Zeile 55.
Zwei Gegenfälle: (a) § 18 Abs 4 deckelt den Versorgungsbezug „ausgenommen die Ergänzungszulage“; mit Ergänzungszulage
(§ 24, sie steht jeder Person mit Anspruch auf Versorgungsgenuss zu) kann der Bezug samt Zulagen (§ 13 Abs 6 iVm § 18
Abs 1) über 500 Euro liegen. (b) Die Grenze ist im Fall des Abs 1 die Unterhaltsleistung, „auf die“ am Sterbetag Anspruch
bestand, nicht die gezahlte, im Fall des Abs 1a der Durchschnitt der Zahlungen über längstens drei Jahre. Die Frage sagt
„er zahlte Ihnen 500 Euro“. Vorschlag: Frage auf „Sie hatten Anspruch auf 500 Euro“ stellen und in der Antwort die
Ergänzungszulage ausnehmen.

**2-4. Kopf von `Waisen`: „Davor geben sie `offen` bzw. `none`“ trifft nur auf `anspruch` zu.** `Wa` Zeile 30.
`ruht`, `zielstrebig`, `genuss`, `genussParallel`, `kapitalAnteil`, `nachAnrechnung` haben keinen Tag oder prüfen ihn nicht
gegen `fassungAb`. Vorschlag: „`anspruch` gibt davor `offen`“.

## Klasse 3 (überzogen, fehlende Fälle)

**3-1. `fruehererAnspruch` sagt `true`, obwohl § 13 sinngemäß ausschließen kann.** `H` Zeile 63.
§ 18 Abs 1: Die Bestimmungen über den Versorgungsanspruch des überlebenden Ehegatten gelten sinngemäß, also auch § 13
Abs 2 (35 Jahre), Abs 3 (Ehe im Ruhestand) und Abs 5. Gegenbeispiel: 30 Jahre alt, geschieden nach drei Jahren, ohne Kind,
mit Unterhaltstitel: `fruehererAnspruch true 3 false = true`. Weder Docstring („dem Grunde nach Anspruch“) noch „Nicht
modelliert“ nennen das. Vorschlag: mit `BBPG.Witwen.anspruch` verknüpfen oder die Funktion als Prüfung nur des § 18 Abs 1
und 1a benennen und den Verweis unter „Nicht modelliert“ führen.

**3-2. `zielstrebig` übersieht die COVID-Verlängerung des § 16 Abs 8b Satz 2.** `Wa` Zeile 107 und „Geltungsbeginn“.
Befristet bis 30.9.2021 ist nur Satz 1. Satz 2 verlängert den Nachweiszeitraum der Abs 3 und 4 „um ein Semester oder ein
Ausbildungsjahr, bei einem vor Erreichen der Altersgrenze begonnenen Studium“ und wirkt in einem laufenden
Studienabschnitt nach dem 30.9.2021 weiter. Gegenbeispiel: Abschnitt, der die Krise umfasst, zwei Semester über der Zeit:
`zielstrebig 2 0 false = .nein`, nach dem Text ernsthaft und zielstrebig. Die Aussage „§ 16 Abs 8b (COVID-19) lief am
30. September 2021 aus“ ist zu weit. Vorschlag: Satz 2 bei `verlaengerung` nennen.

**3-3. `frage_gleiches_einkommen`: „Ja, 40 Prozent seines Ruhegenusses“ ohne Vorbehalte.** `F` um Zeile 29.
Bei Parallelrechnung ist es der Prozentsatz der Gesamtpension (§ 70 Abs 2), nicht des Ruhegenusses; § 14c kann bei hohem
eigenem Einkommen vermindern, § 14b bei niedrigem erhöhen. Der Satz beweist nur `prozentsatz`. Vorschlag: „Der Prozentsatz
ist 40“ und die drei Vorbehalte in einem Halbsatz.

**3-4. `ohne_ausspruch_hoechstens_unterhalt`: Docstring sagt „Ohne alle Voraussetzungen“, bewiesen ist nur ohne Ausspruch.**
`H` Zeile 82. Der Satz setzt `ausspruch61 = false`; die Fälle „Ehe unter 15 Jahren“ und „Z 3 fehlt“ stehen nur als
Einzelbeispiele. Vorschlag: Hypothese `¬(a && decide (15 ≤ e) && g)`.

**3-5. `none` bedeutet zugleich „kein Anspruch“ und „weiß nicht“.** `H` Zeilen 154 und 162, `W` Zeile 214.
`abfertigungEhegatte` gibt `none` für `.ja` (feststehend keine Abfertigung), für `.offen` und für Todesfälle vor 2003;
`abfertigungWaise` und `uebergangsbeitrag` ebenso. `== .nein` presst die Wertung in ein `Bool` (AGENTS.md 3.2). Der
Docstring von `uebergangsbeitrag` („`none`, wenn die Voraussetzungen fehlen“) ist bei `.offen` falsch. Vorschlag: eigener
Ergebnistyp mit `keine` und `offen`.

**3-6. § 14 Abs 3 zweiter Fall fehlt in der Beschreibung.** `W` Zeile 149 und „Nicht modelliert“.
Die vier Jahre gelten auch, wenn die Erwerbstätigkeit „wegen Krankheit, Behinderung oder Schwäche eingeschränkt wurde“.
Docstring und „Nicht modelliert“ nennen für `grund` nur Krankheit oder Arbeitslosigkeit; wer die Eingabe so füllt, verneint
den zweiten Fall.

## Klasse 4 (kleinere Unschärfen)

* `frage_waise_parallel` (`F` um Zeile 69): „geboren 1955 bis 1975“ genügt nicht; § 66 Abs 1 verlangt auch den Dienststand
  am 31.12.2004. Der Satz vergleicht Beträge eines Beispiels (Gesamtpension 83 %), die Frage fragt nach dem Prozentsatz.
* `Fall` (`W` Zeile 85): `kindImHaushalt` sagt nicht, dass das Kind am Sterbetag Anspruch auf Waisenversorgung haben muss
  (§ 13 Abs 2 lit e, Abs 3 lit e); `dienstunfallTod` nennt die Berufskrankheit nicht.
* Unbenannte Lesarten: `prozentsatz` rundet ab 2021 über `witwensatz` auf Hundertstelprozent (§ 14 Abs 2 sagt
  „verhältnismäßig“); `altersunterschiedHoechstens` rechnet tagesgenau (nicht in vollendeten Jahren); `beginn18` nimmt als
  verschobenes Ende den Rahmen des § 33 Abs 2 AVG, obwohl die ÖBB-Stelle keine Behörde ist (§ 903 ABGB nicht genannt).
* `prozentsatzMitVierJahren`: `zwei = 0` und `vier > 0` ergibt `none`, obwohl gerade dann die vier Jahre helfen.
* Kopf `W` Zeile 35: „§ 14 Abs 3 und 4 gelten in der heutigen Gestalt für Todesfälle ab 2006“. Die Fassung 2006 lautet
  anders („Gebrechen“, Z 1 „lit. a bis c“).
* Befundtitel in `H` Zeile 35 („ab einem Jahr doppelt“): ab 18 Monaten ist es das Vierfache; gemeint ist „je Jahr das
  Zweifache“.
* Grenzbeispiele fehlen: § 14b bei Summe genau gleich Grenzbetrag, § 14c genau an der Grenze, § 14d Abs 3 bei 36 Monaten,
  § 22 bei 17/18 Monaten.

## Prüfblatt

Nachgelesen: §§ 23 bis 25, §§ 42 bis 45, §§ 55 bis 59. §§ 42/43 (Versorgungsgeld bei Abgängigkeit) sind eigene Leistungen,
§§ 55 bis 59 betreffen Beamte; beides bestätigt. §§ 23 bis 25 ändern den Versorgungs*genuss* nicht, die Ergänzungszulage
wirkt aber auf die Antwort zu § 18 Abs 4 (Fund 2-3). Wiederholte Abfrage `judikatur "BB-PG §14"` (VwGH, Rechtssätze):
0 Treffer, wie im Modulkopf; Entscheidungstexte dabei nicht durchsucht.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2-1 | `Witwen.uebergangsbeitrag`: anderer Elternteil nur bei verstorbener Beamtin; Beispiele berichtigt. |
| 2-2 | `Waisen.ruht` mit Eingabe `nurFreiwilligendienst` (Abs 8a ruht nicht). |
| 2-3 | Frage zum geschiedenen Ehegatten: geschuldeter Unterhalt, ohne Ergänzungszulage. |
| 2-4 | Kopf von `BBPG/Waisen.lean`: nur `anspruch` prüft den Tag. |
| 3-1 | `fruehererAnspruch` mit Eingabe `bedingungen13`, Ergebnis `Wertung`; unter „Nicht modelliert“ genannt. |
| 3-2 | `zielstrebig` mit Eingabe `covid` (§ 16 Abs 8b Satz 2). |
| 3-3 | Frage zum gleichen Einkommen: nur der Prozentsatz, mit Vorbehalten. |
| 3-4 | Satz allgemein für jede fehlende Voraussetzung (`ohne_abs4a_hoechstens_unterhalt`). |
| 3-5 | Ergebnistyp `Witwen.Ergebnis` (Betrag, keiner, offen) für Übergangsbeitrag und Abfertigungen. |
| 3-6 | Beide Gründe des § 14 Abs 3 in der Beschreibung. |
| Klasse 4 | Feldbeschreibungen, Lesarten, Fassungsangabe, Befundtitel und Frage zur Parallelrechnung ergänzt. Zusätzliche Grenzbeispiele nur, wo neue Eingaben dazukamen. |

Nachtrag: `vermindert`, `erhoeht`, `genuss`, `genussParallel` und `fruehererBezug` nehmen jetzt den Tag und geben vor der
modellierten Fassung `none`; die Ehedauer in §§ 18 Abs 1a und 4a wird aus Daten gerechnet (`Witwen.eheDauerte`).
