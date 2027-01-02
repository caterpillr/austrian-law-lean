# Review: NÖ FLG, § 11 Abs 4, § 12 Abs 2, § 17 Abs 5, 6 Satz 4, 7, 9

Stand 2. Jänner 2027. Geprüft gegen den Gesetzestext im Zwischenspeicher (`LNO40018009`, `LNO40005038`, `LNO40005045`) und die gespeicherten Rechtssätze. Keine Rechtsauskunft.
Klassen: 1 falsches Ergebnis, 2 falscher Wortlaut oder falsche Behauptung, 3 fehlende Lesart oder Quelle.

## Befunde

1. **(1) `Abfindung.verhaeltnisZulaessig`: der Vorteil gilt auch ohne Abweichung, und die Zustimmung wird verdrängt.** `verhaeltnisZulaessig true .nein .offen = .nein`: Eine Grundabfindung mit genau gleichem Verhältnis (1 000 m² zu 10 000 Cent, ebenso zurück) ist damit unzulässig, wenn kein Vorteil besteht. Abs 6 Satz 4 verlangt den Vorteil nur für eine Abweichung. Außerdem `verhaeltnisZulaessig true .nein .ja = .nein`: Nach Abs 9 heilt die Zustimmung eine Abweichung von Abs 6 auch innerhalb der 10 % ohne Vorteil. Das `example` hält den ersten Fehler als Soll fest (`true .nein .offen = .nein` ohne Bedingung „es gibt eine Abweichung“).
2. **(1) `Abfindung.verhaeltnisZulaessig`: „Unvermeidliche“ fehlt.** Satz 4 erlaubt nur unvermeidliche Abweichungen. Eine vermeidbare Abweichung von 5 % mit Vorteil gibt `ja`. Weder Eingabe noch ausgewiesene Annahme.
3. **(1) `Abfindung`, Abschnitt „Spannungen“: die Spannung besteht nicht.** VwGH 85/07/0020 (1989) und 83/07/0128 (1986, idF 6650-2) betreffen den Abfindungs- bzw. Parteienaustausch zwischen zwei Verfahren. Das war damals „§ 17 Abs 9“, heute steht es in Abs 8. Der heutige Abs 9 (Zustimmung zu Abweichungen) ist eine andere Regel. Abschnitt streichen (sonst erscheint er auf der Seite „Spannungen“); auch den Punkt „Spannung zu § 17 Abs 9“ unter „Rechtsprechung“ und den Verweis „die Lesart des Rechtssatzes“ ändern.
4. **(1) `Fragen.frage_abfindung_fuenf_prozent`: „Muss ich sie annehmen? Ja“.** Der Satz prüft nur die 5 %. Die Abfindung kann trotzdem gegen Abs 1 oder 6 (Beschaffenheit, Form, Erschließung, Betriebserfolg, 10 %) oder Abs 7 verstoßen. Richtig wäre „Offen“ oder eine Frage „Steht die 5-%-Grenze entgegen? Nein“. Im Antworttext steht außerdem „ist sie `nein`“, und bei der Zustimmung fehlen „niederschriftlich“ und „Art und Ausmaß“.
5. **(2) `Fragen.frage_wald_dreissig_prozent`.** „Ja, … zulässig“ sagt mehr als der Satz: nur die Flächengrenze des Abs 7 ist eingehalten (Abs 5 und 6 offen). Auch die Voraussetzung Wirtschaftswald (Abs 7 Satz 2) fehlt.
6. **(2) `Fragen.frage_neubewertung_frist`.** Die Frage sagt nicht, dass das Hochwasser nach der Bewertung eintrat (Abs 2 Satz 1). Ohne diese Angabe ist „Ja, bis 18. Mai“ nicht gedeckt.
7. **(2) `Abfindung`, „Rechtsprechung“: Zitat nicht wörtlich.** »dient dem Ausgleich der Differenz …« steht so nicht in VwGH 2013/07/0014: „dient“ steht dort am Satzende, hinter „Schotterwertes“. Das Zitat mit »dem Ausgleich« beginnen.
8. **(2) `Abfindung`, Kopf und Tags.** Abs 4 gilt nur für Zustimmungen nach Abs 2 und 3. „Abs 9 Satz 1 und Abs 4“ und der Tag `p17/abs4` („als Eingabe zu Abs 9 vorausgesetzt“) sind falsch. „Die Zahl der Grundzuteilungen und Geldleistungen ist eine Eingabe“: eine solche Eingabe gibt es nicht.
9. **(2) Beide Modulköpfe verweisen auf „PR.md“**; die Datei gibt es im Repository nicht.
10. **(2) `Bewertung`, Kopf.** Das AVG ist Bundesrecht; eine „NÖ Fassung“ von § 33 Abs 2 AVG gibt es nicht. „Rechtsfolge, die der Gerichtsbarkeit der Behörde vorbehalten ist“ (§ 12 Abs 3) ist unverständlich (gemeint: Nichtigerklärung durch die Behörde).
11. **(2) `site/beitraege/befunde/APneu.md`.** „5 % (Geld)“ ist eine Wertgrenze, der Ausgleich ist die Rechtsfolge. Die 10 % fehlen. Der Antrag „muss zwei Monate nach der Übernahme gestellt werden“ soll „spätestens zwei Monate ab“ heißen.
12. **(3) `Bewertung.hoechstdauerEingehalten`, `@key p11/abs4`.** Abs 4 Satz 2 (Ausnahmen nur aus wichtigen Gründen, Forstschutz, Betrieb, Lebensunterhalt) ist weder modelliert noch unter „Nicht modelliert“ genannt. Ebenso offen: ob zwei aufeinanderfolgende Anordnungen zusammenzurechnen sind (das Modell misst je Anordnung).
13. **(3) Nachweise.** `nutzungsbeschraenkung` hat kein Beispiel für `.ja`. Kein Satz zur Rechtsprechung mit ECLI; falls die Rechtssätze keinen tragen, das im Kopf sagen.

## Geprüft ohne Befund

* § 12 Abs 2: Übernahme 15. März 2027, Ende 15. Mai (Samstag), 16. Mai Pfingstsonntag, 17. Mai Pfingstmontag, also 18. Mai 2027; `neubewertung_pfingstmontag_verschoben` stimmt. Antrag vor der Übernahme `offen` als Lesart, ohne Ereignis `nein`.
* § 17 Abs 5: höchstens 5 % des Anspruchs, einschließlich, in beide Richtungen; alle Grenzbeispiele stimmen.
* § 17 Abs 6 Satz 4: Formel für 10 % des eingebrachten Verhältnisses und Grenze 1 100/1 101 richtig (ohne Grundaufbringung, ausgewiesen).
* § 17 Abs 7: je 30 % an Fläche und Bestandeswert, einschließlich; `istWirtschaftswald` entspricht Satz 2.
* § 17 Abs 9: `toleranzstatus` für Abs 5 und 7; Geltungsbeginn-Wächter.
* § 11 Abs 4: 1. März 2029 innen, 2. März außen; 29. Februar 2028 bis 28. Februar 2030; `frage_nutzung_zehn_jahre` („Nein“).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Klasse 1: `verhaeltnisZulaessig` ohne Abweichung und innerhalb der 10 % ohne Zustimmung | Umgebaut: ohne Abweichung `ja`; innerhalb `unvermeidlich und Vorteil` oder Zustimmung (Abfindung.lean); Beispiele für alle Fälle |
| Klasse 1: Fehlende Unvermeidlichkeit | als Eingabe `unvermeidlich` aufgenommen |
| Klasse 1: Spannung zu § 17 Abs 9 | Spannung gestrichen; die Rechtssätze 85/07/0020 und 83/07/0128 betreffen die Fassung 1986/1989 (Austausch, heute Abs 8) und stehen nur noch als Hinweis im Kopf |
| Klasse 1: Frage zu 5 % ("Muss ich annehmen? Ja") | Frage umformuliert (Darf die Behörde), Antwort auf die 5-%-Grenze begrenzt |
| Klasse 2: Waldfrage | Antwort auf die Fläche begrenzt, Bestandeswert und Wirtschaftswald genannt |
| Klasse 2: Fristfrage ohne "nach der Bewertung" | Frage ergänzt |
| Klasse 2: Zitat VwGH 2013/07/0014 | auf den wörtlichen Teil gekürzt |
| Klasse 2: Abs 4 falsch bezogen | Verweis entfernt |
| Klasse 2: Verweise auf PR.md | entfernt |
| Klasse 2: "NÖ Fassung" des AVG, "Gerichtsbarkeit der Behörde" | umformuliert; welches Verfahrensrecht gilt, ist nicht geprüft |
| Klasse 2: Befunde-Zeile (10 % fehlte, "nach" statt "spätestens") | korrigiert in Seite und Übergabe |
| Klasse 3: § 11 Abs 4 Satz 2 und Zusammenrechnung | unter Nicht modelliert genannt, Lesart angegeben |
| Klasse 3: kein `ja`-Beispiel für `nutzungsbeschraenkung` | ergänzt |
