# Bericht: Fristen außerhalb der EO mit Ende an einem freien Tag, 22. 12. 2026

Branch `fristen-freie-tage`. Mehrere Jahres- und Monatsfristen des Zivilrechts endeten im Modell immer am rechnerischen Tag, auch an einem Samstag, Sonntag oder Feiertag. Wer am nächsten Werktag handelte, galt als verspätet. Der PR stellt sie auf `Grundlagen.MaterielleFrist` um. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Baustein

| Definition | Bis zum Ende | Bis zum nächsten Werktag | Danach |
|---|---|---|---|
| `inFrist` | `ja` | `ja`, am Karfreitag `offen` | `nein` |
| `inFristMitHemmung` (neu) | `ja` | wie `inFrist` | `nein`, bei behaupteter Hemmung oder Unterbrechung `offen` |
| `inFristVerschiebungOffen` (neu) | `ja` | `offen` | `nein` |

Endet eine Frist vor 2000, sind die vier Tage danach `offen`. `EheG/Aufteilung.inJahresfrist95` nutzt jetzt `inFristMitHemmung`; das Ergebnis bleibt gleich.

## Umgestellte Fristen

| Norm | Handlung | Freier Endtag | Hemmung | Übergangsrecht |
|---|---|---|---|---|
| § 57 EheG | Klage | rückt (Folgerung) | nur Abs 4, nur sechs Monate; § 1497 ABGB nicht (7 Ob 21/19t) | Ende vor 2000 behandelt |
| § 14 Abs 4 EPG | Klage | rückt (Folgerung) | Abs 5 | keines nötig, EPG seit 2010 |
| § 16 Abs 2 EPG | Klage | wie § 57 EheG (Folgerung) | § 14 Abs 5 | wie oben |
| § 412 ABGB | Ausübung | rückt (Folgerung) | als Behauptung | unverändert seit 1812 |
| § 936 ABGB | Klage auf Abschluss (3 Ob 17/19z) | rückt (Folgerung) | als Behauptung | unverändert |
| §§ 1097, 1111 ABGB | Klage | rückt (Folgerung) | 8 Ob 129/08s | unverändert |
| § 1111, Vergleichsverhandlungen | Klage | `offen`: Die drei Monate sind eine Grenze der Rechtsprechung | – | – |
| Art 4 § 11 Z 1 BGBl. I Nr. 58/2004 | Klage | rückt (Folgerung) | war schon Eingabe | ist selbst Übergangsrecht |
| § 9 Abs 1 MRG | Ablehnung | rückt (Folgerung) | keine: Fiktion | – |
| § 10 Abs 4 MRG | Anzeige | rückt (Folgerung), die Zurückstellung nicht | als Behauptung, nicht entschieden | – |
| § 10 Abs 5 MRG | Namhaftmachung | rückt (Folgerung) | als Behauptung, nicht entschieden | – |
| § 12a Abs 2 Satz 1 MRG | Begehren | rückt (Folgerung) | 5 Ob 79/02g | – |
| § 12a Abs 2 Satz 3 MRG | Antrag | rückt (5 Ob 147/98y zu § 16 Abs 8) | 5 Ob 79/02g | Sonderfristen nicht modelliert |
| § 12a Abs 8 MRG | Veräußerung als Bedingung | `offen` | – | – |
| § 22 Abs 7 KMG 2019 | Klage | rückt (Folgerung) | als Behauptung | fünf Jahre für Ansprüche vor dem 10. 8. 2005 (RS0129095), nicht modelliert |
| § 38 Abs 1 Satz 2 VersVG | Klage | rückt (Folgerung aus RS0017550) | nicht geprüft, im Kopf genannt | – |

Nicht im Auftrag, aber derselbe Fehler in derselben Datei: §§ 9 Abs 1 und 10 Abs 4 MRG.

**Annahme:** Dass jede dieser Fristen materiell ist und rückt, folgt aus der Regel für alle materiellen Fristen des Privatrechts (1 Ob 55/13i, 7 Ob 157/07z). Entschieden ist es nur für § 16 Abs 8 MRG.

## Suche

RIS, Justiz, Volltext der Entscheidungen, 22. 12. 2026: je Norm mit Wörtern wie ‚Sonntag‘, ‚Samstag‘, ‚Werktag‘ und ‚§ 903 ABGB‘. Keine Entscheidung zu einem freien Endtag gerade bei diesen Normen gefunden. Kommentare sind nicht eingesehen. Zu § 38 VersVG gibt es die ältere Gegenansicht 3 Ob 348/58 (RS0017546); 2 Ob 15/65 weicht davon ab.

## Fragen und Fälle

Betroffen ist nur `Faelle/EingetragenePartnerschaft.lean` (`klagefrist`). Das Ende, der 10. 7. 2028, ist ein Montag, die drei Ergebnisse bleiben gleich. Keine Frage verwendet die geänderten Definitionen.

## Vorschläge für eigene Aufgaben

| Modul | Befund |
|---|---|
| `PHG/Haftung.erloschen` (§ 13 PHG) | zählt Monatsnummern; eine Klage später im letzten Monat gilt als rechtzeitig. Hängt an `Fragen/Produkthaftung`. |
| `GSpG/Spielbank.klagefristGewahrt` (§ 25 Abs 3 GSpG) | ‚≤ 36‘ vollendete Monate lässt bis zu einem Monat zu viel zu. |
| `ABGB/AdoptionEnde` (§§ 200, 201 ABGB) | Eingaben auf Kalenderdaten umstellen. |
| `MRG/Mietzins` (§ 16 Abs 8 MRG) | nicht angerührt, wie vereinbart; 5 Ob 147/98y und 5 Ob 79/02g gelten dort unmittelbar. |

## Prüfungen

| Prüfung | Ergebnis |
|---|---|
| Build der geänderten und aller davon abhängigen Module, `--wfail`, nach dem Merge von main | grün |
| `mutiere.py`, geänderte Definitionen | 148 Mutanten, 117 gültig, 31 ungültig. 115 im ersten Lauf getötet; die zwei überlebenden (§ 10 Abs 4 Z 3 MRG) tötet ein ergänztes Beispiel. |
| Mutanten von Hand | 37, alle getötet |
| `stellen.py --streng` auf die geänderten Module | 0 Fehler |
| `hinweise.py` | 0 Fehler, 3 Hinweise zu unverändertem Text |
| `zitate.py`, online | alle Zitate gefunden, außer drei aus den Materialien in `EPG/Aufloesung`. Sie standen schon vorher dort und liegen nicht im RIS. |
| `check_sources.sh --ohne-tests`, `module_erzeugen.py --pruefen` | in Ordnung |
| Gate, voller Build | nicht gelaufen |
