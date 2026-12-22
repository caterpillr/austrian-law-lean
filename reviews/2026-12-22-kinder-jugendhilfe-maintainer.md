# Review-Commit: Kinder- und Jugendhilfe (PR #1252)

Zum Bericht `reviews/2026-12-22-kinder-jugendhilfe-review.md`. Jeder Befund wurde an Normtext und Entscheidungstext geprüft.

## Erledigung je Befund

1. **Rechtsprechung zu § 37: trägt.** 8 Ob 46/26m und 6 Ob 24/17y im Volltext, 1 Ob 39/24b und 1 R 6/26f an den Fundstellen zu § 37
   gelesen. Abschnitt `## Rechtsprechung` in `BKJHG/Mitteilung.lean` neu (6 Ob 24/17y als obiter, OLG als zweite Instanz, 1 Ob 39/24b nur mit
   dem Satz des OGH), Modultabelle nachgezogen. Kein Rechtsprechungssatz: Keine Entscheidung trägt ein Modellergebnis (Begründung im Kopf).
   Zu §§ 41 und 44 ist die Angabe aus dem Bericht „0 Treffer auch in Entscheidungstexten“ nicht übernommen: Die Wortsuche liefert Treffer
   (nicht gelesen); `Verfahren.lean` nennt nur die 0 Treffer bei den Rechtssätzen.
2. **Gesetzesseiten: trägt.** B-KJHG 2013, WKJHG 2013 und K-KJHG eingetragen und geholt; `test_gesetze.py` grün.
3. **§ 48 Abs 2 SchUG und Beispiel: trägt.** Neues Modul `SchUG/Verstaendigung.lean` mit `pflichtSchUG` (Schulleitung, zwei Wertungen,
   offene Lesart, ob „gemäß § 37“ die Voraussetzungen des § 37 übernimmt; der Bericht liest den Satz ohne diese Frage), Stand mit Hash. Das
   Beispiel mit Elterngespräch bei Schlägen ist durch eine Vernachlässigung mit laufender Hilfe ersetzt. Die Antwort sagt: nicht zuwarten,
   im Zweifel an den Träger wenden; das Modell entscheidet nur die Pflicht.
4. **Hausärztin und Anzeigepflicht: trägt.** Antwort nennt § 54 Abs 4 Z 2 ÄrzteG mit Abs 5 und 6 und verweist auf
   `AerzteG/Verschwiegenheit` (im Einklang mit der Frage in `Fragen/Patientenrechte.lean`); § 78 StPO unter ‚Nicht modelliert‘.
5. **Wohin man sich wendet: trägt.** Als Hinweis gekennzeichnet in Fragen, Fall und Befund; ‚örtlich zuständig‘ ergänzt; Polizei 133 bei
   akuter Gefahr.
6. **Befund in `site/befunde.md`: trägt.** In zwei Punkte geteilt, Tatbestand vollständig.
7. **Geltendmachung vor der Leistung: trägt.** `rueckwirkendMoeglich` gibt `offen`, Satz `rueckwirkend_vor_leistung`.
8. **PR-Text:** gehört dem Beitragenden.

Zusätzlich: Frage zur selbständigen Tagesmutter (§ 37 Abs 3 Z 1). Keine Frage zum ehrenamtlichen Verein, weil ‚berufliche Tätigkeit‘
dort eine Wertung ist.

## Prüfungen

Geänderte Module samt Aufrufern mit `--wfail` gebaut. `check_sources.sh --ohne-tests`, `zitate_gate.py`, `stellen.py --streng`,
`kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py`, `module_erzeugen.py --pruefen`: OK. `hinweise.py --nur-fehler` meldet
einen Fehler in `BTVG/Ratenplan.lean` (RS0135237), den dieser Zweig nicht ändert. Gate und Vollbau nicht gelaufen.

Mutation (`tools/mutiere.py`, `-j 1`): `BKJHG/Mitteilung` 33 von 33 getötet, `BKJHG/Verfahren` 22 von 22 (1 ungültig), `KKJHG` 17 von 17,
`WKJHG` 41 von 43, `SchUG/Verstaendigung` 5 von 6. Überlebende gleichwertig: In `dreiJahreZurueck` wirkt das Jahr in `tageImMonat` nur
beim 29. Februar, und die Vergleichsjahre sind alle keine Schaltjahre; in `pflichtSchUG` sind die Argumente von `Wertung.oder` vertauscht.

## Gate

Volles Gate am 22. 12. 2026 auf 2d075973 (main bis ddee7386, zusammen mit PR #1253 und der Prüfung Wohnungseigentumsvertrag): alle 18 Prüfungen grün, samt Negativkontrollen.
