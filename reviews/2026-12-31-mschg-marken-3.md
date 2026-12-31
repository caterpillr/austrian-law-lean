# Markenschutzgesetz 1970, Paket 3: §§ 51 bis 61a (Verletzung, Ansprüche, Strafen, Vertreter)

Drittes von vier Paketen zum MSchG (`10002180`). Der Branch sitzt auf Paket 2.

## Was dazukommt

* `MarkSchG/Ansprueche.lean` (§§ 51 Abs 2, 52, 53 Abs 4 und 5, 54, 55, 55a, PatG §§ 119, 149, 151): Beseitigung, Entschädigung, Solidarhaftung, Haftung des Unternehmers, Rechnungslegung, Urteilsveröffentlichung, Auskunft.
* `MarkSchG/Durchsetzung.lean` (§§ 55 bis 59, PatG § 154, ABGB § 1489): Verjährung, einstweilige Verfügung, Zuständigkeit, Einwände, Bindung, Verwirkung, Gebot an Verlage.
* `MarkSchG/Strafen.lean` (§§ 60 bis 60c, StGB §§ 7, 57, 70): Strafbarkeit, Strafrahmen, Verjährung der Strafbarkeit, Privatanklage, Verwaltungsstrafe.
* `MarkSchG/Vertreter.lean` (§§ 61, 61a).
* `Fragen/MarkeVerletzung.lean` (7 Fragen), eine Zeile auf „Fristen“ (Schaden und Verjährung).
* `Verletzung.lean` und `Schutz.lean`: Die Vermerke „nicht modelliert“ für §§ 51 Abs 2, 53 Abs 4 und 5, 58 Abs 1 Satz 2, Abs 2 und 3 sind entfernt, die Stellen sind jetzt gerechnet. Der Kommentar zu `Schutz.kannSichWidersetzen` sagt nun, dass die Monate erst ab der Eintragung zählen. Kein bisheriges Ergebnis ändert sich; CORRECTIONS.md: nichts. Seite „Befunde“: nichts.

## Nicht gerechnet

§ 52 Abs 1 (Grundsatz), § 60a Abs 3 (Verfahren im Strafprozess), § 60b (Verweisungen auf Funktionen der anderen Module); Gründe in den Modulköpfen.

## Verordnungen und andere Gesetze

* § 55 verweist auf PatG §§ 119 Abs 2, 149, 151, 154: im geltenden Text gelesen. § 154 nennt die Unterlassung nicht.
* § 60c verweist auf Verordnungen nach § 9. Solche Verordnungen habe ich **nicht gesucht**; die Strafe ist ohne ihren Inhalt gerechnet.
* Verordnung (EU) Nr. 608/2013, Art 23 (über CELLAR gelesen): Vernichtung bei der Zollbehörde ohne Urteil. Nicht gerechnet, im Kopf von `Ansprueche.lean` genannt, weil die Ansprüche dadurch nicht abschließend sind. Das Produktpirateriegesetz 2020 habe ich nicht gelesen.
* Verbandsverantwortlichkeitsgesetz: nicht gelesen, als nicht modelliert genannt.

## Rechtsprechung

* Im Volltext gelesen: OGH 4Ob143/04i (Verjährung der Unterlassung), 4Ob210/03s (Vernichtung), 4Ob170/15a (Auskunft), 17Ob9/09m (Unternehmerhaftung), 13Os39/06v (Strafsache, Einfuhr).
* Sonst nur Rechtssätze der Justiz, je Paragraph die ersten zehn. Unter der Norm 0 Treffer: §§ 56a, 56b, 59, 60a, 60b, 60c, 61, 61a.
* Weitere Suchen (nur Rechtssätze): Justiz `'§ 60 MSchG'` 0, `Markenverletzung UND Privatankläger` 0, `'§ 10b MSchG' UND gebraucht` 0, `'MSchG' UND Abmahnung UND Kosten` 1 (RS0079899, Wiederholungsgefahr). VwGH `Markenschutzgesetz Markenverletzung` 0, VfGH `Markenschutzgesetz 1970 Markenverletzung` 0.
* Richtlinie 2004/48/EG nur so weit, wie 4Ob170/15a sie wiedergibt. Richtlinie (EU) 2015/2436 und Unionsmarkenverordnung nicht gelesen.

## Zweifel, bitte beim Review ansehen

* **Dreißig Jahre:** Geldansprüche aus gewerbsmäßiger Verletzung verjähren nach § 1489 Satz 2 ABGB erst in 30 Jahren (Lesart: § 154 PatG wendet § 1489 für alle Geldansprüche an, auch für Entgelt und Gewinn). Keine Entscheidung dazu gesucht.
* **Unterlassung bei andauerndem Eingriff:** offen; 4Ob143/04i hatte das nicht zu entscheiden.
* **Verjährung Strafbarkeit:** ein Jahr ohne, fünf Jahre mit Gewerbsmäßigkeit (§ 57 Abs 3 StGB), ohne Verlängerungen nach § 58 StGB.
* **§ 56b Abs 2:** gerechnet über `Loeschung.ausgang30` ohne Duldung und Zustimmung; ein fehlender Grund nach § 30 Abs 1 sperrt damit ebenfalls.
* **§ 53 Abs 3 neben Abs 2:** ob das doppelte Entgelt neben Schadenersatz verlangt werden kann, ist nicht gerechnet.
* **§ 54 Abs 2:** Für den Mitarbeiter außerhalb des Ausschlusses sagt das Modell nichts; RS0124707 verlangt für dessen Rechnungslegung zusätzliche Voraussetzungen.
* **Abmahnkosten:** nicht Teil des MSchG, nicht gerechnet.
* **Vorprüfung, `uebersicht`:** `inhaltsantragRechtzeitig` ist eine Frist im laufenden Prozess, `Tat.verjaehrung` keine Frist zum Handeln; beide stehen auf keiner Übersichtsseite.
* **Vorprüfung, `durchreichen`:** zwei alte Stellen in `Schutz.lean`, wie in Paket 1 und 2.

## Prüfungen

Kein voller Bau, kein Gate.

* Gebaut mit `--wfail`: die vier neuen Module, `Fragen/MarkeVerletzung`, `Alltagsfristen/MarkSchG`, `Verletzung`, `Schutz`.
* Mutation (vier neue Module): 295 gültige Mutanten, 269 getötet, 26 überlebt. 20 Überlebende ändern nur Beispielwerte der Testfälle (`markenfall`, `klageAntrag`, `ware`). Sechs sind gleichwertig:
  vertauschte Argumente eines „oder“ (`unterlassungNach30a`), der von der Fristregel nicht benützte Karfreitag (`inhaltsantragRechtzeitig`), die Untergrenze 0 Monate (`Tat.verjaehrung`),
  zwei Stichtagswerte in `einwandAus56b` (§ 33a rechnet vor dem 14. Jänner 2019 selbst „offen“) und `nurAnmeldung` in `juengereMarkeNachAbs2` (beide Ausgänge führen zum selben Ergebnis).
* `alle.sh MSchG`: 69 Prüfungen, eine nicht 0: `zitate` meldet das alte Fehlzitat in `TirGVBG/Wartefrist.lean` (Stand von `main`, nicht angefasst).
