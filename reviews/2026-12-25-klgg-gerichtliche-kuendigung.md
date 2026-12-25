# Review: KlGG, gerichtliche Kündigung, Klauseln, Verlängerung, Dienstpacht, Jahresfrist, § 11a

Stand 25. 12. 2026. Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus
Gesetzestext und Signaturen, dann Vergleich mit Modulen und Fragen. Keine Rechtsauskunft.
Klassen: 1 falsches Ergebnis; 2 über die Quelle hinaus oder fehlende Voraussetzung; 3 Lesart nicht ausgewiesen; 4 Prosa, Pflege.

## Klasse 1
**F1. `Aufkuendigung.unterpachtKuendigungW` und `generalpachtKuendigungW`: verspätete Zustellung ist nicht schon „nein“.**
§ 563 Abs 2 ZPO (`NOR40105063`, im Modul `ZPO/Aufkuendigung560` zitiert): Die gerichtliche Aufkündigung ist für den genannten
Termin auch wirksam, wenn der Gegner bei verspäteter Zustellung keine Einwendungen erhebt oder die Verspätung nicht rügt; rügt er,
wirkt sie für den ersten späteren Termin. `kuendigung_beispiele` behauptet für die Zustellung am 4. 1. 2027 zum 31. 3. 2027 `.nein`.
Vorschlag: Eingabe `verspaetungGeruegt` (ohne Rüge zählt der Termin, mit Rüge „nicht zu diesem Termin“), oder Namen und Docstring
auf „Voraussetzungen nach KlGG erfüllt, unter der Annahme erhobener Einwendungen samt Rüge“ verengen und § 563 unter „Nicht
modelliert“ führen. Ebenso gilt „ohne Grund nein“ nur mit Einwendungen (§ 7 Abs 1 Satz 3 setzt sie voraus, `grundDringtDurch`
gibt ohne sie `none`); die Annahme steht bei beiden `…KuendigungW` nicht.

## Klasse 2
**F2. `Kuendigung.bebauung_ohne_raeumung_nie_nein` (Docstring, Befund im Kopf, `bebauungInnerhalbEinesJahresW`).** „Ist der
Kündigungsgrund nie schon wegen der Jahresfrist zu verneinen“ sagt weder RS0063718 noch ein gelesener Text. 7 Ob 571/88 und
6 Ob 58/67 verlangen die Gewähr, dass innerhalb eines Jahres begonnen wird; 7 Ob 571/88 verneint das Scheitern nur für den
damaligen Stand („nicht ohne weiters“, „keinesfalls“). Ein für 2035 geplanter Baubeginn kann im Kündigungsstreit scheitern.
Vorschlag: „Das Modell verneint ohne Räumungstag nie; ob das Gericht einen absehbar viel zu späten Baubeginn verneint, ist offen.“
Die Ergebnisse `.offen` sind richtig.
**F3. `Aufkuendigung.teilweiseWirksamMoeglich`: `@key 10011324/p6/abs5` trägt nicht.** § 6 Abs 5 erlaubt dem Kündigenden, die
Kündigung auf Teile zu beschränken; die Funktion rechnet nur die Befugnis des Gerichts nach § 7 Abs 3. Vorschlag: Tag entfernen
und Abs 5 eigens modellieren oder als `@nicht-modelliert` führen.
**F4. `Kuendigung.lean`, „Nicht modelliert“: veraltete `@nicht-modelliert`-Marken** für `p6/abs4`, `p6/abs6`, `p7/abs1/satz1`
bis `satz3`, `p7/abs3`, `p12/abs3`, `p12/abs5`, `p17/t1/satz1` und `satz4`, die `Aufkuendigung.lean` jetzt mit `@key` führt (mit
Sätzen wie „die das Modell nicht führt“). Dazu `p6/abs5` nach F3 entscheiden. Vorschlag: Marken streichen.
**F5. `CORRECTIONS.md`: kein Eintrag zur geänderten Jahresfrist.** Alt: ab Zugang oder Termin, mit `nein`. Neu: ab Räumung
(RS0063718). Die frühere Fassung war veröffentlicht; Zeile nach AGENTS.md ergänzen.

## Klasse 3
**F6. RS0063736 geht über § 7 Abs 3 hinaus** (Teilung auch bei Missbrauch, obwohl der Grund das ganze Grundstück trifft).
`teilweiseWirksamMoeglich` folgt dem, aber ohne Eintrag unter „Spannungen“ und ohne Wortlaut-Sicht.
**F7. Befund 1, „§ 7 Abs 1 nennt keine Seite“:** Die Funktionen prüfen nur die Kündigung durch Verpächter oder Generalpächter
(sie verlangen einen Grund). Für die Kündigung durch den Pächter dazuschreiben: nicht modelliert.

## Klasse 4
* `unterpachtKuendigungW`: Docstring nennt nicht, dass § 12 Abs 4 und 6 in `wichtigerGrund` nicht geprüft werden.
* `generalpachtKlauselNichtig` und `unterpachtKlauselNichtig`: Nichtig sind auch kürzere Fristen oder andere Termine (§ 6 Abs 1,
  § 12 Abs 1); das Feld `darueberHinaus` nennt nur Gründe und Schwellen. Bei der Unterpacht sagt der Docstring nicht, wohin eine
  gesenkte Schwelle der lit a bis e gehört (mit `none` käme `.nein`).
* Befund 4 führt RS0075141 ohne den Hinweis auf die gegenteilige Entscheidung 8 Ob 240/01d (vgl. `Begriff.lean`).
* `Kuendigung.lean`, „Die Texte 6 Ob 58/67 und 7 Ob 571/88 sagen dasselbe“: 6 Ob 58/67 sagt »kann die Jahresfrist auch erst mit
  der tatsächlichen Räumung zu laufen beginnen«.
* `AustrianLawLean.lean`, `site/module.md` (`tools/module_erzeugen.py --pruefen` meldet Fehler) und `stand/KlGG-10011324.json`
  kennen die neuen Module noch nicht.

## Ohne Fund
* Fragen: Brief, Besuch, Klausel, Verlängerung, Jahresfrist und 1999 stimmen unter den genannten Annahmen mit den eigenen Antworten.
* § 17 (`beiDienstpachtAngeordnet`), § 12 Abs 3 (`verhaltenZurechenbar`), `generalpachtVerlaengert`, `zugUmZugImUrteil`,
  `abrechnungNachPar11a` samt Art IX Z 10. Die »…«-Zitate zu RS0097141, RS0063736, RS0063738, RS0063718 und RS0063694 stehen
  im Wortlaut der Rechtssätze.
* `tools/stellen.py` und `tools/hinweise.py` für `KlGG/`: 0 Fehler. Lean-Build nicht wiederholt.
* Prüfblatt: §§ 21 bis 23 im RIS nachgelesen, „no effect“ trägt (§ 21 Abs 3 ist Verfahrensrecht); Abfrage „KlGG §17“ (Justiz)
  wiederholt: 0 Treffer.

## Erledigung

| Fund | Behandlung |
|---|---|
| F1 | Neuer Baustein `AustrianLawLean.KlGG.Aufkuendigung.rechtzeitig` mit Eingabe der Verspätungsrüge (§ 563 Abs 2 ZPO, über `ZPO/Aufkuendigung560.lean`); ohne Rüge `offen`, da die Anwendung auf die Fristen des KlGG nicht entschieden ist. Einwendungen als Annahme benannt, Fall ohne Einwendungen unter „Nicht modelliert“. |
| F2 | Docstring von `bebauung_ohne_raeumung_nie_nein` als Aussage über das Modell gefasst. |
| F3 | Schlüssel `p6/abs5` entfernt und als nicht modelliert geführt. |
| F4 | Veraltete Marken in `KlGG/Kuendigung.lean` gestrichen, Verweis auf das neue Modul. |
| F5 | Zeile in `CORRECTIONS.md`. |
| F6 | Spannung „Teilung auch bei missbräuchlicher Rechtsausübung“, `teilungNachWortlaut`, `teil_lesarten`. |
| F7 | Befund 1 auf die Kündigung durch den (General-)Verpächter beschränkt; Kündigung durch den Pächter unter „Nicht modelliert“. |
| Klasse 4 | § 12 Abs 4 und 6 im Docstring; Beschreibung der Klausel-Eingaben ergänzt; 8 Ob 240/01d genannt; Wortlaut zu 6 Ob 58/67 berichtigt; Stand und erzeugte Dateien im Integrationsschritt. |
