# Review: AWEG 2010 und Arzneibuchgesetz 2012 (2026-12-31)

Geprüft: `AWEG/Einfuhr`, `AWEG/Meldung`, `AWEG/Strafen`, `ArzneibuchG/Pflichten`, `Fragen/Arzneiwaren` gegen den Volltext beider Gesetze (ohne RIS-Abfragen, ohne Build).
Klasse 1 (verdrehte Ungleichung, Rundung): kein Fund. Beträge, Vorwärtsfristen, Fiktion und Inkrafttreten stimmen mit dem Text überein, soweit geprüft.

## Funde

1. **Klasse 3**, `AWEG/Meldung.lean`, `rueckwaerts_vorlauf`: Fällt der rechnerische Tag auf einen Samstag, ist das Ergebnis sicher `ja`, obwohl die Spiegelung von § 33 Abs 2 AVG den Freitag ergäbe.
   Beispiel: Verbringen 13. 2. 2027, Meldung 23. 1. 2027, 21 Tage: `ja`. Der Docstring nennt die Lesart, rechnet sie aber nicht; eine offene Lesart gehört ins Ergebnis.
   Vorschlag: früher Rand als Minimum aus `vorangehenderWerktag` und `vorangehenderTagAvg`; Beispiele 22. 1. `ja`, 23. 1. `offen`, 24. 1. `nein`; Docstring und Kopf anpassen.
2. **Klasse 3**, `Fragen/Arzneiwaren.lean`, `frage_reise_vier_packungen`: Ware aus Italien ist Verbringen, nicht Einfuhr (§ 2 Z 4 und 5). Das Nein steht nur unter dem Vorbehalt des § 11 Abs 1 Z 1;
   auch andere Ziffern (etwa 2, 3, 12 bis 14) können die §§ 3 bis 10 ausschließen. Der Satz zeigt nur, dass die Reiseausnahme ausscheidet.
   Vorschlag: fragen, ob die Reiseausnahme gilt; Antwort: Nein; ob eine andere Ausnahme des § 11 Abs 1 greift, ist nicht geprüft.
3. **Klasse 3**, `AWEG/Einfuhr.lean`, `bescheinigungMoeglich`, `kein_zweck_kein_grund`: `ja` prüft nur Zweck und Bedenken (nicht § 4 und das Gutachten nach § 5 Abs 4).
   § 5 Abs 5 nennt Auflagen beim Fehlen der Voraussetzungen nach Abs 1 bis 4, der Vorbehalt steht aber nur bei den Bedenken.
   Vorschlag: im Docstring beider sagen: nur notwendige Bedingungen; `nein` heißt ohne Auflagen.
4. **Klasse 4**, `AWEG/Strafen.lean`, Befunde: `wiederholung_hoeher` und `gerichtlich_keine_uebertretung` gibt es nicht. Richtig: `aweg_strafe_wiederholung_hoeher`, `strafe_gerichtlich_keine_uebertretung`.
5. **Klasse 4**, `AWEG/Einfuhr.lean`, `zweckZulaessig` und Kopf: § 5 Abs 2 gilt auch für Veterinärarzneispezialitäten; Docstring und Annahmen nennen nur Arzneispezialitäten.
6. **Klasse 4**, `AWEG/Meldung.lean`: Docstring von `meldefrist14Abs7` sagt Bedarf statt Frist. Der Beispielkommentar zu § 8 Abs 6 steht über dem Beispiel zu § 14 Abs 7; er gehört zum folgenden.
7. **Klasse 4**, `AWEG/Meldung.lean`, `rechtzeitig`: Gilt das AVG, zählt der Postlauf nicht (§ 33 Abs 3 AVG). Das Modell nimmt das Einlangen an; diese Folge unter Nicht modelliert nennen.
8. **Klasse 4**, `ArzneibuchG/Pflichten.lean`: Der erste Befund ist verunglückt (Titel: Zertifikat befreit; ohne Herstellen oder Prüfen keine Pflicht). Beim Aufbewahrungsbeispiel steht ein Komma vor einem neuen Satz.

## Prüfblatt

Nachgelesen wurden drei Zeilen ohne Wirkung. § 10 und § 17: kein Einfluss auf die modellierten Ergebnisse. § 2: trifft nicht zu, Z 4 und 5 entscheiden zwischen Einfuhr (Bescheinigung) und Verbringen (Meldung), siehe Fund 2.
Grenztag § 8 Abs 2 (Verbringen 14. 2. 2027): Das Prüfblatt nennt als frühen Rand den 29. 1., der Code rechnet den 30. 1. (Samstag ist dort Werktag). Mit dem Vorschlag zu Fund 1 wird es der 29. 1.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Vorlauf über ein Wochenende) | früher Rand ist der frühere der beiden vorangehenden Tage, mit Beispiel |
| 2 (Reisefrage) | Frage nach der Reiseausnahme, andere Ausnahmen als nicht geprüft genannt |
| 3 (nur notwendige Bedingungen) | Doc-Kommentar |
| 4 bis 8 | Namen, Wortlaut, Kommentare und „Nicht modelliert“ berichtigt |
