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
| § 14 Abs 4 EPG | Klage | rückt (Folgerung; Parallele § 40 EheG, nicht § 57) | Abs 5 | keines nötig, EPG seit 2010 |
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
| § 12a Abs 2 Satz 3 MRG | Antrag | rückt (Folgerung) | 5 Ob 79/02g | bei Befristung oder unbekannter Befristung nach drei Jahren `offen` (§ 16 Abs 8 Satz 3) |
| § 12a Abs 8 MRG | Veräußerung als Bedingung | `offen` | – | – |
| § 22 Abs 7 KMG 2019 | Klage | rückt (Folgerung) | als Behauptung | fünf Jahre für Ansprüche vor dem 10. 8. 2005 (RS0129095), nicht modelliert |
| § 38 Abs 1 Satz 2 VersVG | Klage | rückt (Folgerung aus RS0017550) | nicht geprüft, im Kopf genannt | – |

Nicht im Auftrag, aber derselbe Fehler in derselben Datei: §§ 9 Abs 1 und 10 Abs 4 MRG.

**Annahme:** Dass jede dieser Fristen materiell ist und rückt, folgt aus der Regel für alle materiellen Fristen des Privatrechts (1 Ob 55/13i, 7 Ob 157/07z). Zu einem freien Endtag ist es für keine dieser Fristen entschieden. 5 Ob 147/98y wendet auf § 16 Abs 8 MRG nur Art 3 und 4 EuFrÜb an. Für die gesetzliche Klagefrist des § 569 ZPO hat 6 Ob 575/94 den Sonntag entschieden.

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
| `MRG/Mietzins` (§ 16 Abs 8 MRG) | nicht angerührt, wie vereinbart; 5 Ob 147/98y (Art 3 und 4 EuFrÜb) und 5 Ob 79/02g gelten dort unmittelbar. |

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

## Behebung

Review zu PR #1260 vom 22. 12. 2026: K1 0, K2 4, K3 2, K4 3. Alle neun Punkte sind am Text geprüft und behoben.

| Punkt | Behebung |
|---|---|
| K2.1, 5 Ob 147/98y | Modul, Bericht, CORRECTIONS und PR-Text nennen die Verschiebung überall eine Folgerung (1 Ob 55/13i, 7 Ob 157/07z). |
| K2.2, § 10 Abs 4 Z 3 MRG | Die behauptete Hemmung wirkt auf das ganze Ergebnis: nach der Zurückstellung `offen` statt `nein`. |
| K2.3, § 14 Abs 4 EPG | Eigene Begründung: Parallele § 40 EheG, RS0056328 (»Ausschlußfrist«) und Materialien zu § 14. Zu § 40 EheG fand sich im Volltext keine Entscheidung mit Werktag, Sonntag oder Samstag. |
| K2.4, § 12a Abs 2 Satz 3 MRG | Neue Eingabe `befristet : Option Bool`. Nach den drei Jahren gibt es `nein` nur bei `some false` (`unwirksamkeit_befristet_nie_nein`). Die sechs Monate des § 16 Abs 8 Satz 3 rechnet erst der PR zu den Monatsfristen. |
| K3.1, Art 4 § 11 Z 2 | `gehemmtAm` ist an den Tagen, um die sich das Ende verschiebt, bei einem Hindernis `offen` (`hemmung_freier_endtag`). |
| K3.2, gehörige Fortsetzung | Unter ‚Nicht modelliert‘ in `BestandGebrauch`, `Vorvertrag`, `Prospektverfahren`, `VeraenderungErsatz` und `Praemienverzug`. |
| K4.1 | Der Docstring von `fristende` widerspricht § 902 Abs 2 ABGB nicht mehr. |
| K4.2, RS0057228 | Der Kopf sagt, dass der Rechtssatz zum Endtag nichts sagt und nur die Einordnung als materiellrechtlich trägt. |
| K4.3 | Materialien-Zitate in ‚…‘; die drei Texte stimmen mit dem Dokument auf parlament.gv.at überein. |

Dazu steht 6 Ob 575/94 im Kopf von `MaterielleFrist`, mit dem Hinweis, dass nur der Sonntag entschieden ist. Der neue Hilfsbegriff `neinWirdOffen` macht aus `nein` unter einem Vorbehalt `offen`; `inFristMitHemmung` rechnet damit wie bisher.

Prüfungen danach: Die geänderten und alle abhängigen Module (25) bauen mit `--wfail`. `mutiere.py` auf die geänderten Definitionen: 34 Mutanten, 32 gültig, alle getötet. `zitate.py` findet alle Zitate, auch in `EPG/Aufloesung`. `stellen.py --streng`, `hinweise.py` und `check_sources.sh --ohne-tests` ohne Fehler. Gate und voller Build sind nicht gelaufen.

## Gate

Volles Gate am 22. 12. 2026 auf 4c9c703a (dieser PR, MaklerG Paket 1 und die geteilte Seite „Spannungen“ zusammen): alle 18 Prüfungen grün, darunter 31 Negativkontrollen. Im ersten Lauf auf a86a5769 waren `links`, `size` und `hinweise` rot: ein mehrdeutiger Name in `ABGB/Vorvertrag` und zwei ECLI in `ABGB/Bestandvertrag`; beides ist berichtigt.
