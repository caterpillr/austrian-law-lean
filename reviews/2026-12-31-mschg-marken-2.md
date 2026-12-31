# Markenschutzgesetz 1970, Paket 2: §§ 29 bis 50 (Widerspruch, Löschung, Verfahren)

Zweites von vier Paketen zum MSchG (`10002180`). Der Branch sitzt auf Paket 1 (PR #1608).

## Was dazukommt

* `MarkSchG/Widerspruch.lean` (§§ 29a bis 29c, PAG §§ 23 und 28): Widerspruchsfrist (auch für internationale Marken), taugliche ältere Rechte, Einbringung und Gebühr, Benutzungsnachweis, Unterbrechung, Einigungsfrist, Kosten in Cent.
* `MarkSchG/Loeschung.lean` (§§ 29 bis 33): Löschung aus älterer Marke mit Einwänden (Duldung, Nichtbenutzung, schwache Marke), Agentenmarke, nicht registriertes Zeichen, Name und Firma, Herkunftsangabe, Werk, Muster, Amtsgründe.
* `MarkSchG/Verfall.lean` (§§ 33a bis 34a): Schonfrist, Nichtbenutzung, Gattungsbezeichnung, Irreführung, Wirkung der Löschung.
* `MarkSchG/Verfahren.lean` (§§ 35 bis 43 und 50, PatG §§ 139 bis 143): Zuständigkeit, Rechtsmittel und Fristen, Kosten, Akteneinsicht.
* `Fragen/MarkeStreit.lean` (6 Fragen), eine Zeile auf „Fristen“ (Widerspruch), zwei auf „Beträge“ (Widerspruch, Antrag an die Nichtigkeitsabteilung).
* `Fragen/Marke.lean`: die beiden Antworten aus Paket 1, die auf noch nicht gerechnete Löschungsgründe verwiesen haben, sind jetzt an §§ 31 bis 33 gebunden. `MarkSchG/Schutz.lean`: nur Stellenangaben.
* Seite „Befunde“ und CORRECTIONS.md: nichts.

## Gebühren und Verordnungen

* Das RIS zeigt im PAG die Beträge 150, 210 und 320 Euro. Die Patentamtsgebühren-Valorisierungsverordnung 2014 (Fundstelle auf patentamt.at) hebt 150 auf 156 und 210 auf 219 Euro.
* Gebührenseiten des Patentamts (abgerufen am 31. Dezember 2026): Widerspruch 230 Euro samt Schriftengebühr, mündliche Verhandlung 219 Euro, Antrag an die Nichtigkeitsabteilung 661 Euro je Marke. **Lesart:** Diese Beträge gelten.
* Die Gerichtsgebühren für Berufung und Rekurs sind nicht gerechnet. Zum Entwurf 83/ME siehe Paket 1.

## Rechtsprechung

* Im Volltext gelesen: OLG Wien 34R145/15s (§ 32, frühere eigene Benutzung als Unternehmenskennzeichen; OGH 4 Ob 103/16z hat den außerordentlichen Revisionsrekurs zurückgewiesen) und OLG Wien 33R79/22p (teilweise Löschung nach § 33a; Revision war zugelassen, eine spätere OGH-Entscheidung habe ich nicht geprüft).
* Nur Ausschnitte: OGH 4Ob186/21p, 4Ob189/14v, 4Ob176/24x, 4Ob98/14m.
* Sonst nur Rechtssätze der Justiz, je Paragraph die ersten zehn. Zu §§ 29c, 32b, 32c, 34a, 36, 40, 43 und 50 keine Treffer. VwGH und VfGH nicht abgefragt.

## Zweifel, bitte beim Review ansehen

* **Bekannte Marke im Widerspruch:** RW0000810 und 4Ob189/14v verneinen das zur früheren Fassung. § 29a Abs 1 nennt seit 14. Jänner 2019 auch § 30 Abs 2; gerechnet ist der heutige Text.
* **Spannung:** § 29b Abs 3 zählt die fünf Jahre ab der Registrierung, § 30 Abs 6 ab der Schonfrist des § 33a (drei Monate später).
* **Offen gelassen:** Ende der Widerspruchsfrist am Wochenende; bei internationalen Marken letzter Tag des dritten oder Erster des vierten Monats; der fünfte Jahrestag bei Schonfrist und Duldung; „nur örtliche“ Verkehrsgeltung (RS0066782, altes Recht); Rechtsmittelfrist am Wochenende; gesondert anfechtbare Beschlüsse ohne Frist im Gesetz.
* **Kostenersatz vor der Nichtigkeitsabteilung:** folgt aus dem Verweis auf § 122 PatG, den ich nicht gelesen habe, und der Auskunft des Patentamts.
* **Zitate mit Hochstellung:** „Art. 6 bis“ und „18 ter“ sind mit Leerzeichen geschrieben, weil das RIS „bis“ und „ter“ hochstellt und die Zitatprüfung so liest.
* **Vorprüfung, `uebersicht`:** `rechtsmittelfrist` und `schonfristBeginn` stehen auf keiner Übersichtsseite. Die erste betrifft nur Parteien eines laufenden Verfahrens mit Rechtsmittelbelehrung, die zweite ist keine Frist zum Handeln. Auf die Fristen-Seite kam nach dem Auftrag der Widerspruch.
* **Vorprüfung, `satzname`:** gleiche Beispielnamen wie in anderen Modulen, in eigenen Namensräumen.
* **Vorprüfung, `durchreichen`:** dieselben zwei Stellen in `Schutz.lean` wie bei Paket 1.

## Ungeprüft

* Richtlinie (EU) 2015/2436 und Unionsmarkenverordnung nicht gelesen.
* § 126 ZPO (Fristende) nicht geprüft.
* Materialien nicht gesucht.

## Prüfungen

Kein voller Bau, kein Gate.

* Gebaut: die vier neuen Module, `Fragen/MarkeStreit`, `Fragen/Marke`, `MarkSchG/Schutz` und die zwei Übersichtsmodule.
* Mutation: Verfall 43 gültige Mutanten, alle getötet. Verfahren 41, alle getötet. Widerspruch 83, einer überlebt (`Datum.lt` zu `Datum.le` beim Stichtag 14. Jänner 2019: gleichwertig, der Fristbeginn ist dort immer ein Monatserster). Löschung 102, fünf überleben, alle gleichwertig (vier verschieben ein Antragsdatum, das weit nach dem Stichtag liegt; einer setzt `bekannt` auf offen, während die unlautere Ausnutzung nein ist).
* `alle.sh MSchG`: 69 Prüfungen ohne Fehler. `tools/stellen.py --streng` auf `MarkSchG/`: 0 Fehler, 0 Warnungen.
