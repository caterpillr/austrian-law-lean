# Review HOG/Verfahren vor dem Pull Request (frische Gegenprüfung)

Geprüft: `AustrianLawLean/HOG/Verfahren.lean`, `AustrianLawLean/Fragen/HeimopferVerfahren.lean`, die Kopfänderungen in
`HOG/Anspruch.lean` und `HOG/Rente.lean`, die Zeile in `site/befunde.md`. Maßstab: RIS-Gesamtfassung des HOG und die
gespeicherten Entscheidungstexte (kein eigener RIS-Abruf). Nichts gebaut, keine Mutation, kein Gate; die Lean-Ergebnisse
sind aus dem Code gelesen. Daten, Wochentage, Beträge 2018 bis 2022 und die Gesetzeszitate des Modulkopfs stimmen.

## Befunde

### Klasse 1 (falsches Recht durch verdrehte Ungleichung oder Rundung)

Keine.

### Klasse 2 (sachlicher Widerspruch)

1. **Die Angabe zur Rechtsprechung stimmt nicht** (`HOG/Verfahren.lean`, Abschnitt `## Rechtsprechung`). Behauptet wird,
   in den zehn Entscheidungstexten sei zu § 5 Abs 1 bis 5 **und 7** keine Aussage gefunden worden, die Stichwortsuche habe nur
   § 5 Abs 6 getroffen. OLG Wien 7 Rs 123/25x enthält in der rechtlichen Beurteilung aber eine Aussage zu § 5 Abs 7 (mit
   Berufung auf Wimberger): Wer in keine der Gruppen fällt, könne »einen Antrag auf Feststellung des Leistungsanspruches
   stellen, sofern sie keinen Anspruch auf eine pauschalierte Entschädigung haben«. Das nennen und gegen die Bedingung
   ‚kein Ansuchen mehr stellen können‘ in `feststellung` einordnen. (OLG Linz 11 Rs 20/25b erwähnt außerdem eine Hinweispflicht
   bei unterbliebener Mitwirkung, allerdings im Gerichtsverfahren, nicht zu § 5 Abs 4 und 5.)

### Klasse 3 (überzogen oder unvollständig)

2. **§ 19b Abs 1 fehlt in Befund, Seite und Frage** (`## Befunde` erster Punkt, `site/befunde.md`, `frage_zweiter_juli`).
   ‚Ab 3. Juli 2018 sicher nicht mehr‘ gilt nur für den Fristbeginn 1. Juli 2017. Für Anträge nach der neuen Rechtslage des
   BGBl. I Nr. 49/2018 läuft das Jahr ab 1. Juli 2018: `imErstenJahr fristbeginnNeueRechtslage ⟨2018, 7, 2⟩` ist `.ja`, die
   Rente gebührt dann ab Juli 2017. `frage_zweiter_juli` antwortet ‚Offen … Sonst ab August 2018‘, ohne anzunehmen, dass der
   Anspruch nicht auf der neuen Rechtslage beruht. Die Annahme in Frage, Befund und Seitenzeile nennen.
3. **§ 20 Abs 5 fehlt** (`antragsberechtigt`, `anzeigeRechtzeitig`). § 5 Abs 3 erster Satz und § 8 in der modellierten Fassung
   (BGBl. I Nr. 59/2018) gelten erst ab 1. Juli 2018. Das Modul nimmt Sachverhalte ab 2017 an und nennt weder den Stichtag
   noch, dass die frühere Fassung nicht gelesen ist. Unter `## Nicht modelliert` eintragen oder als Voraussetzung nennen.
4. **‚Wesentlich‘ fällt weg** (`herstellen`, `## Befunde` zu § 7 Abs 3, `frage_rechtsirrtum`). Der Text verlangt einen
   **wesentlichen** Irrtum über den Sachverhalt. Parameter `irrtumUeberSachverhalt`, Docstring, Befund und Frageantwort
   nennen nur den Irrtum; mit einem unwesentlichen, aber bejahten Irrtum liefert `herstellen .ja .nein t` das Ergebnis
   `.abTag t`. Parameter und Texte auf den wesentlichen Irrtum umstellen.

### Klasse 4 (kleinere Unschärfen)

5. `frage_anzeige` antwortet fest ‚Nein‘, nennt aber die Lesart nicht, dass die vier Wochen ab dem Tag der Änderung und nicht
   ab Kenntnis laufen (`anzeige_ab_kenntnis` zeigt, dass sie zählt).
6. Docstring von `ersatz`: ‚bewusste Verschweigung‘ ohne ‚wesentlicher Tatsachen‘.
7. `## Nicht modelliert` nennt ‚§§ 11 bis 18‘, obwohl `antragstag` § 15 Abs 4 abbildet. § 19b Abs 3 heißt dort
   ‚ohne eigene Rechnung‘, hat aber eine eigene Rechtsfolge mit Datum (amtswegig ab 1. Jänner 2023).
8. `frage_gutglaeubig` und `## Nicht modelliert` zu § 9 erwähnen nicht, dass § 2 Abs 1 dritter Satz den Abzug von
   Übergenüssen von der Rente unabhängig von § 9 vorsieht (nur in `HOG/Rente.lean` als nicht modelliert genannt).
9. `feststellung`: Der Name `nurMangelsPension` (‚nur‘ deshalb abzuweisen) verträgt sich nicht mit `uebrige = .nein`. Der
   Text sagt bloß, dass der Antrag mangels Pension usw. abzulehnen wäre; Name etwa `mangelsPensionAbzulehnen`.

## Zählung

Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 5.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (7 Rs 123/25x zu § 5 Abs 7) | behoben: unter `## Rechtsprechung` genannt und gegen den Wortlaut eingeordnet; das Modell folgt dem Wortlaut. |
| 2 (§ 19b Abs 1) | behoben: Befund, `site/befunde.md` und `frage_zweiter_juli` nennen die Annahme. |
| 3 (§ 20 Abs 5) | behoben: unter `## Nicht modelliert` eingetragen. |
| 4 (‚wesentlich‘) | behoben: Parameter `wesentlicherIrrtum`, Docstring, Befund und Frage. |
| 5 (`frage_anzeige`) | behoben: Lesart in der Antwort genannt. |
| 6 (Docstring `ersatz`) | behoben. |
| 7 (`## Nicht modelliert`) | behoben: Paragraphenbereich und § 19b Abs 3 berichtigt. |
| 8 (Übergenüsse) | behoben: in `## Nicht modelliert` und in `frage_gutglaeubig`. |
| 9 (`feststellung`) | behoben: `mangelsPensionAbzulehnen`. |

## Nachtrag: Schlussprüfung vor dem PR (22. 12. 2026)

| Fund | Erledigung |
|---|---|
| Klasse 2: `frage_rechtsirrtum` und `herstellung_ohne_ursache` behandelten einen Rechtsirrtum so, als läge keine der beiden Ursachen des § 7 Abs 3 vor. Nach dem VwGH zum gleich formulierten § 101 ASVG (Ra 2023/08/0088, 30. 1. 2024, mit Stammrechtssatz 96/08/0306) kann ein Rechtsirrtum ein offenkundiges Versehen sein. | behoben: Rechtssatz als Analogie im Dateikopf, Frage mit beiden Ausgängen, Docstrings berichtigt. |
| Klasse 4: Zwei Befunde (`beginn_nach_frist`, § 7 Abs 3) gaben nur eine Definition bzw. den Wortlaut wieder. | aus `## Befunde` entfernt; der Satz bleibt als ausgewiesen. |

Damit insgesamt: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 6.

## Berichtigung (Maintainer-Review, 22. 12. 2026)

Die Aussagen dieses Berichts zur Rechtsprechung stützen sich auf zehn Entscheidungstexte. Die Suche liefert 14 (zehn war die
Voreinstellung der Trefferzahl). Darunter ist OGH 10 ObS 148/20t mit einer beiläufigen Aussage zu § 5 Abs 4 und 5. Stand der
Abfragen und weitere Änderungen (Jahresfrist, § 5 Abs 7, Bezugsmonate): `2026-12-22-hog-verfahren-maintainer.md`.
