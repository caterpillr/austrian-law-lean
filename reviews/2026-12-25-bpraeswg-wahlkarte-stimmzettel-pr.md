# Semantisches Review vom 25. Dezember 2026: BPräsWG Wahlkarte, Stimmzettel, Einspruch, Ausschreibung (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/BPraesWG/Stimmzettel.lean`, `Wahlkarte.lean`, `Verfahren.lean`, `AustrianLawLean/Fragen/BPraesWahlTag.lean`, die
Änderungen an `Ergebnis.lean` und `Wahlvorschlag.lean`, der Eintrag zum Wahlkuvert in `site/befunde.md`.

## Prüfumfang

* Zuerst Gesetzestext, Fragentexte und Signaturen gelesen und Antworten, Grenztage und abweichende Fälle notiert, dann mit dem
  Modell verglichen. Das frühere Review wurde erst am Schluss gelesen; die unter „Erledigung“ genannten Korrekturen stehen im Code.
* Grenztage (Wahlsonntag 23. 4. 2028): schriftlich bis 19. 4., mündlich bis 21. 4. 12.00 Uhr, Ausschreibungstag eingeschlossen,
  Auskunft bis 22. 5., Löschung frühestens 23. 5., Einspruch bis 48 Stunden nach der Verlautbarung ohne Verschiebung,
  Kundmachung ohne Anfechtung ab dem achten Tag, `none` vor dem 1. 1. 2024. Keine Abweichung.
* `tools/zitate.py` über die drei Module: ohne Befund. Kein Bau.
* Als „no effect“ geführte Stellen nachgelesen: §§ 10a, 10b, 14a. §§ 10a und 10b trifft zu; § 14a Abs 1 (nicht einzubeziehende
  Wahlkarten) wirkt auf die Zählung, ist aber in `kuvertUrteil` berücksichtigt.
* Rechtsprechung: VfGH zu `BundespräsidentenwahlG 1971 §13` wiederholt (0 Rechtssätze), Suchworte ohne UND
  ‚Bundespräsidentenwahl Stimmzettel‘ (nur VfGH WI6/2016, zur Anfechtung), `NRWO 1992 §78` (WI-2/96 gelesen, die Wiedergabe in
  `Stimmzettel.lean` trägt).

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 2.**

## Klasse 3: Aussagen, die weiter gehen als der Satz

**3.1 `Fragen/BPraesWahlTag.lean`, `frage_freitag`: der schriftliche Weg mit Übergabe ist nicht bewiesen**
Die Antwort sagt „schriftlich nur, wenn die Karte persönlich an eine bevollmächtigte Person übergeben werden kann“. Der Satz zeigt
nur `muendlich` (`some true`) und `schriftlich` ohne Übergabe (`some false`), nicht dass mit Übergabe am Freitag um 11 Uhr
schriftlich noch geht.
Vorschlag: dritte Konjunktion `{ beispielAntrag with tag := …21, minute := 660, uebergabeAnBevollmaechtigte := true } = some true`.

**3.2 `Fragen/BPraesWahlTag.lean`, `frage_einspruch`: die Frist von 48 Stunden ist nicht im Satz**
Die Antwort nennt „binnen 48 Stunden nach der Verlautbarung“, der Satz prüft nur `vomVertreter := false`.
Vorschlag: Konjunktion mit `eingang := beispielVerlautbarung + 2881`, Ergebnis `.unzulaessig`.

**3.3 `BPraesWG/Verfahren.lean`, `## Befunde`: „Die Überprüfung nach § 16 Abs 3 setzt … voraus“**
`richtigstellung_auf_dem_weg` handelt nur vom Ausgang `.richtigstellen`, nicht von der Überprüfung (auch `.abweisen` folgt ihr).
Außerdem entfaltet der Satz nur `einspruchsweg`; das ist kein Befund.
Vorschlag: Abschnitt `## Befunde` streichen und den Satz im Doc-Kommentar als Entfaltung ausweisen; in der Zeile `-- Modultabelle:`
`richtigstellung_auf_dem_weg` durch `nach_anfechtungsfrist` allein ersetzen.

## Klasse 4: Kleinere Unschärfen

**4.1 Antworten mit Werkstattsprache** (`Fragen/BPraesWahlTag.lean`)
`frage_durchgestrichen`: „solange das offen ist, ist es auch die Antwort des Modells“. `frage_freitag`: „das Modell verneint es,
Lesart“. Die Antworten erscheinen auf der Webseite.
Vorschlag: „Ja, wenn daraus eindeutig zu erkennen ist, wen Sie wählen wollten (§ 12 Abs 2 BPräsWG); das beurteilt die
Wahlbehörde.“ und „… schriftlich nur, wenn die Karte persönlich an eine bevollmächtigte Person übergeben werden kann (§ 5a Abs 4
BPräsWG); für die Abholung durch Sie selbst sagt das Gesetz das nicht.“

**4.2 Entfaltungen ohne Kennzeichnung** (`BPraesWG/Stimmzettel.lean`)
`beschriftet_ungueltig`, `beschriftet_briefwahl_nichtig` (beide `rfl`) und `bemerkungen_unerheblich` sind im Doc-Kommentar nicht als
ausgewiesen gekennzeichnet; `beschriftet_briefwahl_nichtig` steht als Schlüsselsatz in der Modultabelle. Der zweite Punkt unter
`## Befunde` (`ungueltige_aendern_wahl_nicht`) folgt unmittelbar aus der Definition der Zählung.
Vorschlag: „(ausgewiesen: folgt aus der Definition)“ ergänzen, den Namen aus der Modultabelle nehmen, den Befundpunkt streichen.

## Erledigung

| Befund | Was geschah |
|---|---|
| 3.1 | Frage um den schriftlichen Antrag mit Übergabe ergänzt. |
| 3.2 | Frage um den verspäteten Einspruch ergänzt. |
| 3.3 | Befund in `BPraesWG/Verfahren.lean` gestrichen, Satz als Folge der Definition gekennzeichnet. |
| 4.1 | Antworten in Alltagssprache. |
| 4.2 | Sätze gekennzeichnet, aus Modultabelle und Befunden genommen. |
