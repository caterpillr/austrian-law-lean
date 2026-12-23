# Review: § 7 Abs 8 SchOG, Zählung der Versuchsklassen nach AB 1707 BlgNR XXV. GP

Geprüft: `AustrianLawLean/SchOG/Schulversuche.lean`, `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean`,
`AustrianLawLean/Fragen/Schulversuche.lean` gegen § 7 SchOG (`NOR40264621`), den Ausschussbericht, seinen Gesetzestext und den
Antrag 2254/A (Volltexte von parlament.gv.at). Keine Rechtsauskunft.

## Ohne Befund

* **Zitat und Fundstelle:** Das Materialienzitat steht wörtlich (samt Schreibfehler) im Bericht und im Antrag 2254/A, unter
  ‚Zu Z 4, 51 (§ 7, § 130b – Schulversuche)‘. Abs 8 im Gesetzestext des Berichts (Artikel zum SchOG, Z 4) stimmt wörtlich mit der
  geltenden Fassung überein.
* **Schlüsse:** Gezählt werden Klassen mit Schulversuch (gleich welchen Inhalts, nicht je Versuch), öffentliche Schulen und
  Privatschulen mit Öffentlichkeitsrecht zusammen: beides ist belegt. „Jede Klasse einmal“ folgt aus der Zählung von Klassen. Die
  Einordnung als Lesart nach den Materialien, nicht als Rechtsprechung, ist ausgewiesen; die Grenze je Bundesland bleibt Eingabe.
* **Sätze:** `klasse_zaehlt_einmal` prüft die Grenze beidseitig (5 und 6 von 100). `je_versuch_genuegt_nicht`,
  `anteil_je_versuch_von_gesamt`, `anteil_gemeinsam_von_getrennt` und `anteil_getrennt_nicht_von_gemeinsam` sind nicht leer und sagen,
  was die Befunde sagen. Die beiden neuen Antworten beginnen mit Nein bzw. Ja und stimmen mit der Rechnung.
* **Build:** Die vier betroffenen Module bauen mit `--wfail`; `tools/zitate.py` meldet für die drei geänderten Dateien nichts.

## Funde

1. **Klasse 3: `site/module.md` ist nicht neu erzeugt.** Die Zeile `-- Modultabelle:` in `SchOG/Schulversuche.lean` nennt jetzt
   `je_versuch_genuegt_nicht` und `anteil_gemeinsam_von_getrennt`, `site/module.md` noch nicht.
   `python3 tools/module_erzeugen.py --pruefen` endet mit Fehler; das Gate ist damit rot. Abhilfe:
   `python3 tools/module_erzeugen.py`.
2. **Klasse 4: veralteter Satz.** `SchOG/SchulversucheAllaussagen.lean`, `## Nicht modelliert`: „Wie im Ausgangsmodul: …,
   Privatschulen, …“. Privatschulen mit Öffentlichkeitsrecht zählen jetzt beim Anteil mit (`anteilZulaessig`). Gemeint ist nur
   Abs 2 (Einvernehmen mit dem Schulerhalter); so auch schreiben, wie im Ausgangsmodul.
3. **Klasse 4: `frage_privatschulen_mitzaehlen` zeigt weniger als die Antwort sagt.** „Das kann in beide Richtungen wirken“ wird nicht
   erklärt und nur in einer Richtung gezeigt. Zusammen eingehaltene Teilgrenzen bleiben eingehalten
   (`anteil_gemeinsam_von_getrennt`); die andere Richtung ist, dass eine für sich zulässige Gruppe durch die andere über die Grenze
   kommt (etwa 4 von 100 und 8 von 100: zusammen 6 vom Hundert). Außerdem beweist der Fragensatz nur das gemeinsame `true`; dass
   getrennt gerechnet 6 von 100 zu viel wären, steht nur in `anteil_getrennt_nicht_von_gemeinsam`. Abhilfe: beide Konjunkte in den
   Fragensatz aufnehmen oder den Halbsatz „in beide Richtungen“ streichen.
4. **Klasse 4: Annahme in derselben Antwort fehlt.** Anders als die beiden anderen Antworten zum Anteil sagt sie nicht, dass die 200
   Klassen die ganze Bezugsmenge sind (Bundesgebiet, bei Pflichtschulen und entsprechenden Privatschulen das Bundesland).
5. **Klasse 4: ‚schulartübergreifend‘ bleibt unkommentiert.** Das Zitat im Kopf von `SchOG/Schulversuche.lean` enthält das Wort,
   „Daraus folgt im Modell“ übergeht es. Es berührt die Trennung in Abs 8 zwischen der bundesweiten Grenze und der Grenze je
   Bundesland für Pflichtschulen (welche Schularten in eine Summe kommen). Ein Satz genügt, etwa dass das Modell dazu nichts
   festlegt und die Zusammensetzung der Liste Sache der Eingabe ist.
6. **Klasse 4: `CORRECTIONS.md`.** Die Lesart ist jetzt geschärft (bisher offen gelassen, nun mit den Materialien belegt). Nach
   `AGENTS.md` 3.4 gehört dafür eine kurze Zeile in die Korrekturenliste; sie fehlt.

Keine Funde der Klassen 1 und 2.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Modultabelle) | `site/module.md` mit `tools/module_erzeugen.py` neu erzeugt. |
| 2 (‚Privatschulen‘ in `SchOG/SchulversucheAllaussagen.lean`) | Auf Abs 2 eingeschränkt, mit dem Hinweis, dass sie beim Anteil mitzählen. |
| 3 (`frage_privatschulen_mitzaehlen`) | Halbsatz zu beiden Richtungen gestrichen; der Satz beweist jetzt auch, dass die öffentlichen Schulen allein über der Grenze liegen. |
| 4 (Annahme Bezugsmenge) | In der Antwort genannt. |
| 5 (‚schulartübergreifend‘) | Satz im Kopf von `SchOG/Schulversuche.lean` ergänzt. |
| 6 (`CORRECTIONS.md`) | Zeile ergänzt. |
