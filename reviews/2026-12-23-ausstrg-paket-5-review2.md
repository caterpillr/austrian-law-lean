# Zweites Review: AußStrG Paket 5 (§§ 116a bis 142)

Geprüft: die neun Module, die Änderungen an Geltung, die Fragen, die Rechtsprechungsabschnitte, Stichproben an Vorfassungen. Nichts gebaut, keine Mutanten laufen lassen. Die Rechenfunktionen halten dem Wortvergleich stand. Die Mängel liegen vor allem in den ‚Einordnungen‘ der Rechtssätze, in einer Frage und in einzelnen Testfällen.

## Befunde

### Klasse 1 (falsches Recht: dem Gericht wird etwas zugeschrieben, das dort nicht steht)

1. § 123 (`p123/abs1`), AussStrG/ErwachsenenvertreterBeschluss.lean:82. RS0143717 trägt als Einordnung ‚maßgebend ist der voraussichtliche Zeitraum der Verbesserung (Wertung)‘. Weder der Rechtssatz noch OGH 6 Ob 198/25y sagt das. Richtig: Eine Verlängerung um zwei Jahre ohne Erneuerungsverfahren ist nicht zulässig.
2. § 137 (`p137`), AussStrG/Pflegschaftsrechnung.lean:62 und 63. Bei RS0128450 steht ‚über die Entschädigung ist auch bei Befreiung von der Rechnungslegung zu entscheiden‘; der Rechtssatz betrifft die eingeschränkte Wirkung der Bestätigung (keine Bindung). Bei RS0128267 steht ‚die Entscheidung über die Rechnung bindet den streitigen Weg nicht‘; der Rechtssatz sagt, dass nach § 139 Abs 2 kein Kostenersatz stattfindet. Richtig: beide Einordnungen nach dem Rechtssatz neu schreiben.
3. § 122 (`p122`), AussStrG/ErwachsenenvertreterBeschluss.lean:78 und 88. RS0130297 wird als ‚Einstellung wirkt mit Rechtskraft, danach Beendigung nach § 128‘ eingeordnet (das ist der Inhalt von RS0130296); er sagt, dass in jeder Verfahrenslage einzustellen ist, auch noch vom OGH. RS0120214 trägt ‚ebenso zur Verfahrensbeendigung‘; er gibt dem bestellten, noch nicht rechtskräftigen Sachwalter das Rekursrecht im Namen der betroffenen Person.
4. §§ 132 und 133, AussStrG/PflegschaftsAufsicht.lean:36, 37 und 41. Drei Einordnungen passen nicht zum Rechtssatz: RS0123647 betrifft die Parteistellung (nicht die nachträgliche Genehmigung schwebend unwirksamer Geschäfte), RS0130542 die Haftung für eine unrichtige Rechtskraftbestätigung (nicht die Genehmigung einer Klage), RS0123511 die Reichweite der einstweiligen Vorkehrungen (nicht das Ende der Aufsicht).
5. § 128, AussStrG/ErwachsenenvertretungAenderung.lean:46. Die Einordnung von RS0120329 (‚die Person ist wegen des Wohls zu ändern‘) steht nicht im Rechtssatz. Er sagt, dass auf den Personenwechsel §§ 117 ff und § 128 nicht anzuwenden sind. Das ist für die Übertragung durch § 128 in der Fassung des 2. ErwSchG überholt; so sollte es dort stehen.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

6. Frage `frage_abrechnung_erwachsenenvertreterin`, § 130 Abs 1 AußStrG und § 259 Abs 1 und 2 ABGB, Fragen/Ausserstreit.lean:160. Auf die Frage nach der jährlichen Abrechnung heißt es im Beispiel ‚du musst keine Rechnung legen‘. Es fehlt, dass jährlich zu berichten ist (§ 259 Abs 1 ABGB), binnen vier Wochen der erste Lebenssituationsbericht fällig ist (§ 130 Abs 1) und bei Antritt der Vermögenssorge das Vermögen im Einzelnen anzugeben ist (§ 259 Abs 2 ABGB). Richtig: diese drei Pflichten in zwei Sätzen nennen.
7. §§ 135 Abs 2, 137 Abs 2 Sätze 2 bis 5 und 128 Abs 5 (`p137/abs2`, `p135/abs2`, `p128/abs5`). Die Funktionen geben für Juli 2018 ‚none‘, obwohl diese Sätze schon seit 1. Juli 2018 gleich lauteten (bei § 128 Abs 5 bis auf die ‚Einleitung des Erneuerungsverfahrens‘). Bei §§ 120 Abs 3 und 126 Abs 2 Satz 2 wird für unveränderte Sätze dagegen ab 1. Juli gerechnet. Richtig: je Satz datieren oder die Grenze im Modulkopf nennen.
8. CORRECTIONS.md. `Geltung.stand` gab für §§ 117 bis 141 vor dem Beginn ‚geltendeFassung‘ und gibt jetzt ‚fruehereFassung‘ (Tabelle im Paketbericht). Das ist ein geändertes veröffentlichtes Ergebnis ohne Zeile; für die Pakete 1 bis 4 gibt es solche Zeilen.

### Klasse 3 (schwacher Test; die Änderung bliebe unbemerkt)

9. § 117 Abs 2, ErwachsenenvertreterVerfahren.lean:151 (`bestellungWirksam117`): `!tag.lt rechtskraft` durch ‚strikt danach‘ ersetzbar. Fehlt: Tag gleich Rechtskrafttag nach dem 18. Geburtstag, Ergebnis `true`.
10. § 134, Pflegschaftsrechnung.lean:129 (`antrittsrechnungBis`, Kalenderjahr): die Bedingung `beginn.tag = 1` kann wegfallen. Fehlt: Beginn 2. Jänner 2026, Ergebnis 31. Dezember 2027.
11. § 135, Pflegschaftsrechnung.lean:136 (`abstandLaufendeZulaessig`): kein Fall mit Wertung `.offen`.
12. § 135 Abs 2, Pflegschaftsrechnung.lean:173 (`einschraenkungLaufende`): kein Fall `.anderer` mit `.offen`.
13. § 135 Abs 1, Pflegschaftsrechnung.lean:163 (`rechnungPflicht135`): `.verein` kann in den Zweig der Eltern wandern. Fehlt: Verein, Antrittsrechnung, nicht verfügt, Ergebnis wie `ueberwacht`.
14. § 141, PflegschaftsVerfahrensschutz.lean:166 (`auskunftErteilen`): Verlassenschaftsverfahren wird nur mit lebender Person geprüft. Die Beschränkung auf `!verstorben` bliebe unbemerkt, obwohl der wirkliche Fall der nach dem Tod ist. Fehlt: verstorben und Verlassenschaftsverfahren, Ergebnis `nichtGeregelt`.

### Klasse 4 (Prosa)

15. § 141, PflegschaftsVerfahrensschutz.lean:48: RS0133409 ‚im Modell berücksichtigt‘; keine Funktion rechnet den Vorrang vor der allgemeinen Akteneinsicht. Richtig: ‚gelesen, nicht gerechnet‘.
16. ABGB/Erwachsenenschutz.lean:508: ‚Das ist das Ende schon eingerichteter Vertretungen‘. `hoechstfrist` gibt die Höchstgrenze; das Ende ist der vom Gericht festgesetzte Tag (OGH 6 Ob 198/25y).

## Befunde 1 bis 30 des ersten Reviews

1 bis 22 und 25 bis 30: am Code behoben, kein neuer Rechenfehler gefunden. 23 und 24 (Mutation, Beispiele): teilweise, siehe Befunde 9 bis 14.

## Wortvergleich (eigene Tabelle)

| Funktionen | Stellen | Ergebnis |
| --- | --- | --- |
| ErwachsenenschutzVerfahrensRechte, alle | § 116a | stimmt |
| ErwachsenenvertreterVerfahren, alle | §§ 117 bis 120 | stimmt; `einleitung117` ‚ausgeschlossen‘ ohne Anhaltspunkte ist eine benannte Lesart |
| ErwachsenenvertreterBeschluss, alle | §§ 120a bis 127 | stimmt im Code; Abweichungen nur in den Einordnungen (1, 3) |
| ErwachsenenvertretungAenderung, alle | §§ 128, 129 | stimmt, Datierung § 128 Abs 5 (7) |
| ErwachsenenvertretungKontrolle, alle | §§ 130, 131 | stimmt |
| SchutzentscheidungenAusland, alle | §§ 131a bis 131g | stimmt |
| PflegschaftsAufsicht, alle | §§ 132, 133 | stimmt; Einordnungen (4) |
| Pflegschaftsrechnung, alle | §§ 134 bis 138 | stimmt im Code; Datierung (7), Einordnungen (2) |
| PflegschaftsVerfahrensschutz, alle | §§ 139 bis 142 | stimmt; dass der frühere gesetzliche Vertreter nach dem Tod keine Auskunft erhält (‚ausgeschlossen‘), ist eine vertretbare, aber strittige Lesart |

Übergangsrecht: §§ 199 Abs 2, 204 Abs 7 und 8, 207j, 207m, 207o bis 207t an den Grenztagen nachvollzogen. § 204 Abs 8 rechnet richtig. §§ 135 bis 138 prüfen § 204 Abs 7 nur über die Antrittsrechnung, sonst den Tag der Handlung. Die Höchstfrist nach dem Tag des Beschlusses trägt der Text (§ 246 Abs 1 Z 6, § 1503 Abs 27 ABGB). Ob das auch für einen am 1. Juli 2025 noch nicht rechtskräftigen Beschluss gilt, wird nicht angesprochen.

Ausgänge `ausgeschlossen`, `nichtGeregelt`, `none`, `offen`: keine Wertung als Bool gefunden. Die `@nicht-modelliert`-Begründungen tragen. Die Fragen ‚wehren‘ und ‚endet‘ sind richtig; die Frist in ‚wehren‘ ist nachgerechnet.

Rechtsprechung im Volltext: 5 Ob 224/21h Rz 3.4.4 ist richtig wiedergegeben (Frage offen gelassen); 2 Ob 172/25w und 6 Ob 198/25y passen zum Code.

## Werkzeuge

* `stellen.py --streng`: 102/102 Absätze, 204/204 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py`: 0 Fehler, 0 Hinweise; 63 Rechtssatz-Zitate geprüft, 2 nicht prüfbar. Das Werkzeug prüft das Zitat, nicht die Einordnung dahinter.
* `zitate_gate.py`: nur die zwei bekannten Meldungen zu FinStrG/Tatbestand.
* `kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets.
* Doppelte Sätze: keine.
* Mutation: nicht gelaufen. Zahlen laut Paketbericht: 910 Mutanten, 601 getötet, 309 überlebt. Die Einstufung als gleichwertig trägt für die Index-Mutanten mit gleichem Beginn, die vertauschten `und`/`oder`-Argumente und die Jahreszahlen in den Monatsrechnungen. Unabhängig davon gibt es die Lücken 9 bis 14.

## Satz für Satz

§§ 116a bis 121, 124 bis 127, 129 bis 131g, 136, 138 bis 140, 142: ok. § 122: Befund 3. § 123: Befund 1. § 128: Befunde 5, 7. §§ 132, 133: Befund 4. § 134: Befund 10. § 135: Befunde 7, 11 bis 13. § 137: Befunde 2, 7. § 141: Befunde 14, 15.

## Eigene Mutanten

Von Hand gegen die Beispielsätze geprüft (34 Definitionen): `bestellungWirksam117`, `einleitung117`, `beideRekurseZuPruefen`, `erlaeuterungDurchRechtsbeistand`, `antrittsrechnungBis`, `abstandLaufendeZulaessig`, `rechnungsentscheidung`, `eigenfrist131c`, `massnahmenAufheben`, `uebergabeAuftrag`, `wesentlichUeberGrenze`, `ueberwachungPflicht`, `verstaendigungPflicht`, `einschraenkungLaufende`, `berichtBis`, `sammelpflicht135`, `informationBis`, `antragRechtzeitig128`, `kostenteilung124`, `kenntnisGeben127`, `rekursAngehoerige127`, `beschlussVollstaendig123`, `videoVerhandlung`, `gutachtenOrdnungsgemaess`, `einstweiligVorAbklaerung`, `rechnungPflicht135`, `belegeVorlegen`, `sachverstaendigeAnzahl131`, `auskunftErteilen`, `einstweiligBesteht`, `eigenesRechtsmittelNebenVertreter`, `fertigungOghNoetig`, `schrittErforderlich128`, `fruehesteEinleitung`. Überlebende: Befunde 9 bis 14.

## Gegenprobe Offenes Recht

nicht gemacht

## Nicht geprüft

Widersprüche zu ErwSchVG, NO, UbG und Fragen/Erwachsenenschutz nicht systematisch. Die als ‚gelesen und nicht übernommen‘ gelisteten Rechtssätze nicht. Nicht jede Vorfassung je Satz.

## Urteil

**Nach kleinem Fix.** Klasse 1: 5 (alle in Einordnungen, kein Rechenergebnis betroffen). Klasse 2: 3. Klasse 3: 6. Klasse 4: 2.
