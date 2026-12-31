# Jahreswechsel Stmk, Oö, Tirol, Wien (Semantische Gegenprüfung)

**Vorgehen:** Zuerst nur die Kundmachungen und die alte Fassung der §§ 24, 30b GVBG gelesen und die Fälle selbst beantwortet, dann
Diff und Module verglichen. Zusätzlich im RIS gelesen: § 2 Tiroler Gesundheitsfondsgesetz (`LTI40051434`), §§ 41, 42 Oö.
Tourismusgesetz 2018; aus dem Zwischenspeicher §§ 9, 14 Tir. PatEG. § 43 Oö. Tourismusgesetz nicht selbst nachgelesen
(Vergleich mit dem Zitat im Modulkopf und der Kundmachung). Nichts gebaut.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine gefunden.

## Klasse 2: direkte sachliche Widersprüche

**2.1 Tir. PatEG: Richtlinien sind ab 2027 nicht mehr solche der Landesregierung.**
`AustrianLawLean/TirPatEG/Entschaedigung.lean`, Kopf: „stehen in den Richtlinien der Landesregierung (§ 4)“, und `## Nicht
modelliert`: „§ 4: Entschädigungsrichtlinien der Landesregierung“. Nach LGBl. Nr. 107/2026, Art 7 Z 3, 4 und 8 erlässt ab 1. 1.
2027 der Fonds die Richtlinien (Beschluss der Kommission, § 7 Abs 1 lit a; Genehmigung der Landesregierung, § 14 Abs 3). Der neue
Absatz im selben Kopf nennt nur ‚Richtlinien, Aufgaben der Kommission‘ und lässt die beiden alten Sätze stehen.

**2.2 Stmk. GVBG: Die alte Rechtslage wird als sicher dargestellt.**
`StmkGVBG/Entgeltfortzahlung.lean`, `## Befunde`: ‚nach der alten Fassung endete ohne Kündigung nichts‘.
`Fragen/GemeindeVertragsbedienstete.lean`, `frage_stmk_krankenstand_2026`: ‚nach der alten nur durch Kündigung‘.
Derselbe Modulkopf sagt unter `## Rechtsprechung`, der OGH (9ObA16/26g) habe offengelassen, ob das Dienstverhältnis durch Kündigung
oder von selbst endet; `endeAbs9` rechnet nur eine Lesart. In beiden Texten fehlt ‚in der Lesart des Modells‘. Bei der
Gegenlesart ergäben für den Fall der Frage alte und neue Fassung dasselbe (Ende am 31. 12. 2026).

## Klasse 3: überzogene Behauptungen, übersehene Ausnahmen

**3.1 (wichtigster Fund) Tirol: Der Begriff ‚Fondskrankenanstalt‘ ändert sich ab 1. 1. 2027.**
LGBl. Nr. 107/2026, Art 3 Z 5 fasst den ersten Satz des § 2 Abs 4 Tiroler Gesundheitsfondsgesetz neu. Der bisherige Satz endet
mit „mit Ausnahme der Pflegeabteilungen in Krankenanstalten für Psychiatrie“, der neue nicht mehr. Der zweite Satz (‚Diese
Krankenanstalten werden im Folgenden als Fondskrankenanstalten bezeichnet‘) bleibt. Auf genau diese Definition verweist der Kopf
von `TirPatEG/Entschaedigung.lean`, und `voraussetzung` gibt ohne `fondskrankenanstalt` `nein`. Gegenbeispiel: Schaden 2027 in
einer solchen Pflegeabteilung; wer nach dem bisherigen Stand `false` eingibt, bekommt `nein`. Weder der Novellen-Absatz noch das
Prüfblatt nennt Art 3. Ob Schäden vor 2027 erfasst werden, ist offen.

**3.2 Oö-Frage ohne die Prämisse des laufenden Betriebs.**
`Fragen/Tourismusabgaben.lean`, `frage_ooe_mindestbeitrag_2027` (‚ein kleines Unternehmen‘, Antwort 75,50 Euro). § 41 Abs 1
Oö. TourismusG: Im Anfangsjahr ist kein Beitrag zu entrichten (außer bei Unternehmensübertragung). Wer 2027 beginnt, zahlt also
nichts; im Jahr der Beendigung wird nach Abs 7 nach Monaten gekürzt. Vorschlag: ‚seit mehreren Jahren und das ganze Jahr
tätig‘ in die Frage aufnehmen.

**3.3 `endeOhneVerstaendigung` entscheidet eine offene Lesart fest.**
Die Funktion gibt `some .keines`, obwohl der Kopf eine Gegenlesart nennt (Ende mit Ablauf nach Satz 1). AGENTS.md verlangt dann
`offen` oder einen Satz, der den Unterschied an einem Beispiel zeigt; einen solchen Satz gibt es nicht.

## Klasse 4: kleinere Unschärfen

* `Nationalparks/HoheTauernTir.lean`: ‚§§ … 22 bis 28‘ schließt § 23 ein; Art 6 ändert § 23 nicht (geändert: 22, 24 bis 28).
* `TourismusAbg/Ferienwohnungen.lean`: ‚hebt sie in Aspach … an‘ steht nach dem Satz über die Eigentümerin; ‚sie‘ hat keinen
  Bezug. Gemeint ist die Ortstaxe.
* `StmkGVBG/Entgeltfortzahlung.lean`: Der Docstring von `EndeAbs9.keines` nennt den Fall ‚nicht verständigt‘ nicht, den
  `endeOhneVerstaendigung` jetzt so ausgibt. Der Satz ‚Die oben zitierte Fassung des Abs 9 gilt für Jahresfristen, die vor dem
  31. Dezember 2026 ablaufen‘ ist eine Lesart (keine Übergangsbestimmung) und steht nicht unter `## Lesarten`.
* `TirPatEG/Entschaedigung.lean`: `berichtRechtzeitig` trägt nur `@key p14/abs3`; ab 2027 ist es § 14 Abs 5 (Abs 3 regelt dann
  die Genehmigung). Auch die Modultabelle nennt nur § 14 Abs 3.
* `site/altersgrenzen.md`: Die neue Grenze (steirischer Gemeindedienst, Betreuung nach § 30b Abs 1 Z 3 nur für Kinder unter 18)
  fehlt, obwohl AGENTS.md die Übersichtsseiten im selben Paket verlangt. Ein Änderungstest in `Aenderungen.lean` fehlt ebenfalls
  (die Sätze mit beiden Seiten stehen nur in den Modulen).

## Bestätigt

* § 24 Abs 9 neu: Wortlaut, Ende 29. 2. 2028 bei Verständigung am 1. 10. 2027, 15. 4. 2028 bei Verständigung am 15. 1. 2028;
  1. 1. 2026 offen; Grenze 31. 12. 2025 / 1. 1. 2026; Zusammenrechnung mit neuem Unfall und Gründen nach Abs 6.
* § 30b: Z 3 bis 30. 12. 2026 ohne Altersgrenze, seither unter 18.
* Oö: 69 und 75,50 Euro, 21 400 und 23 400 Euro; die Tabelle der Mindestbeiträge 2027 stimmt in allen 28 Feldern mit
  LGBl. Nr. 100/2026. Ortstaxe Aspach und Schwanenstadt nach LGBl. Nr. 119/2026.
* Tir. PatEG § 14 Abs 5: Wortlaut und Frist 30. September; die Anwendung auf den Bericht über 2026 ist als Lesart genannt.
* Vermerke gegen die Kundmachungen: Wien 41/2026, Wien 59/2026 (§ 43 VBO 1995 und § 130 W-BedG nicht geändert), Tir 90/2026,
  Tir 107/2026 Art 1 und 9.
* Keine weitere überholte Aussage zu Oö-Beträgen gefunden (`site/steuern.json` ist nachgezogen).

Nicht geprüft: LGBl. Nr. 89/2026 (ausgenommen), die Grazer Gesetze, Build und Gate.

## Erledigung

| Fund | Erledigt |
|---|---|
| § 2 Abs 4 Gesundheitsfondsgesetz (Verweisziel) nicht genannt | Absatz im Kopf von `TirPatEG/Entschaedigung.lean` |
| Richtlinien nach § 4 ab 2027 vom Fonds | Kopf und „Nicht modelliert“ berichtigt |
| alte Fassung des § 24 Abs 9 als sicher dargestellt | Befund und `frage_stmk_krankenstand_2026` als Lesart bzw. ungeklärt |
| Frage zum Mindestbeitrag ohne Prämisse | ganzes Jahr, kein Anfangs- oder Beendigungsjahr |
| `endeOhneVerstaendigung` entschied eine Lesart | gibt jetzt `offen` |
| Paragraphenbereich Hohe Tauern, Bezug in `Ferienwohnungen.lean`, Docstring `EndeAbs9.keines`, Übergangslesart, Modultabelle | berichtigt |
| `@key p14/abs3` | bleibt: Der Schlüssel zeigt auf das gespeicherte Dokument der bisherigen Fassung |
| Zeile für die Übersicht der Altersgrenzen | für die Bündelung vorbereitet (nicht Teil dieses Inhaltsstands) |
| Änderungstest | in `Aenderungen.lean` im Integrationsstand |
