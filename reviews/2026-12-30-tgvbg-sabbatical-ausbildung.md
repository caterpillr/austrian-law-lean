# Review: G-VBG 2012 Tirol, §§ 6a, 19, 21a, 36, 92a, 103, 104, 135 (30. 12. 2026)

Gegenprüfung durch einen frischen Unteragenten (Sonnet) in zwei Schritten: zuerst eigene Antworten nur aus dem Gesetzestext,
dann die Module und `Fragen/TirGVBGDienst`. Die eigenen Antworten stimmten mit dem Modell überein (Sabbatical-Beginn,
Monatsgrenze, Ruhen der Pauschale, Quartalsfrist, Lehrgang und Antritte, Kundmachung, Dienst in der Wohnung, Stunden der
pädagogischen Fachkräfte). Nicht geprüft: frühere Fassungen, Kundmachungstage, die Rechtsprechungssuchen.

## Funde

Klasse 1:
1. § 135 gilt nur im Personenkreis des § 115 lit b (Beginn nach 2019, Option nach § 158 oder Wechsel nach § 45a); die
   Eingabe fehlte.
2. `imGesetzlichenRahmen` ließ ohne Betriebsvereinbarung ein freies Jahr gleich zu Beginn gelten.
3. § 21a Abs 1: ‚eines Teiles der Dienstleistung‘ fehlte.
4. § 104 Abs 4: ‚soweit‘ wurde wie ‚wenn‘ gerechnet; die Grenze bei Teilzeit war im Code entschieden.

Klasse 2:
5. Die Frage zu den 80 v. H. war weiter als § 49b (Nebengebühren werden in den Arbeitsjahren nicht gekürzt).
6. § 92a Abs 3: Zwischenwerte der Rahmenzeit wurden verneint, obwohl der Wortlaut nur bei der Obergrenze ‚vollen‘ sagt.
7. § 21a Abs 7 erlaubt auch eine Abweichung von Abs 4.
8. § 6a Abs 3: ‚unverzüglich‘ war nicht Teil des Ergebnisses.

Klasse 3: falsches Wort im Kopf zu § 36 (Monats- statt Tageszahl); Beginn der sechs Monate als Lesart nicht genannt;
Docstrings zu `ruht` und `aufloesung`; § 19 Abs 7 zweiter Halbsatz nicht als offen genannt; `Bool` statt Wertung beim
dienstlichen Interesse (§ 104); § 152 Abs 2 nicht in der Funktion; § 903 ABGB fest verdrahtet.

## Erledigung

Alle Funde am Wortlaut nachgeprüft (§§ 115 und 104 erneut gelesen).

* 1 bis 5, 7, 8 und die Punkte der Klasse 3 zu Kopf, Docstrings und Eingaben: behoben (`fall115`, `nurEinTeil`,
  `unverzueglich`, `ausgleich` mit drei Stundenanteilen und `dienstbeginn`, `heranziehungZulaessig` mit Wertung, Frage und
  Befund zu den Bezügen).
* 6: `imGesetzlichenRahmen` gibt für nicht volle Jahre zwischen einem und zehn `.offen`.
* § 903 ABGB bei § 6a und § 135 Abs 6: nicht geändert. Die Fristen laufen in einem privatrechtlichen Dienstverhältnis; die
  Anwendung steht im Modulkopf.
