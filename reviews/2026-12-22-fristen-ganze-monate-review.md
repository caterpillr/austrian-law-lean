# Review PR #1264 (Head `62198b28`): Fristen in ganzen Monaten taggenau

Unabhängiger zweiter Leser. Nur gelesen; nichts gebaut, kein Gate, keine Mutation.

**Ergebnis: nicht mergen.** K1: 1, K2: 3, K3: 3, K4: 4. Der CI-Lauf `build` ist rot.

## K1: falsches Rechtsergebnis

### K1-1: § 25 Abs 3 GSpG: Die drei Jahre gelten erst seit 20. Juli 2010, nicht seit 1. Jänner 2009

Stellen: `GSpG/Spielbank.lean:76` (Kopf), `:195–199` (Docstring, `klagefristGewahrt`), `:268–273` (`klagefrist_uebergang_2009`), `CORRECTIONS.md` (Zeile `GSpG/Spielbank.lean`), `reviews/2026-12-22-fristen-ganze-monate.md:12`.

Normtext:
- Fassung 1. 1. 2009 bis 19. 7. 2010 (`NOR40101228`, Stichproben mit `--datum` 2009-01-01 und 2010-06-30; 2010-07-19 `NOR40118587`): „Die Haftung ist innerhalb von **sechs Monaten** nach dem jeweiligen Verlust gerichtlich geltend zu machen.“
- Ab 20. 7. 2010 (`NOR40119838`): „innerhalb von **drei Jahren**“.
- § 60 Abs 20: „Die Änderungen in § 25 Abs. 3, § 52 Abs. 1 Z 9 und 10 und § 56 jeweils in der Fassung des Bundesgesetzes, BGBl. I Nr. 126/2008, treten mit 1. Jänner 2009 in Kraft.“ Diese Änderung brachte **nicht** die drei Jahre.
- § 60 Abs 22: Die übrigen Änderungen der Fassung BGBl. I Nr. 54/2010 treten „am Tag nach Kundmachung dieses Bundesgesetzes in Kraft“.
- VfGH G113/2023 u. a. (27. 2. 2023) gibt wieder: Die Dreijahresfrist „wurde mit BGBl I Nr 54/2010 eingeführt“.
- VfGH G162/07 u. a. (25. 9. 2008) hob den 7. Satz in der Fassung BGBl. I Nr. **105/2005** auf, nicht die Fassung 2009. Diese enthielt die sechs Monate neu.

Folge: Für einen Verlust am 1. 1. 2009 und eine Klage am 2. 1. 2012 sagt das Modell `ja`, und der Test schreibt das fest. Die damals geltende Frist war am 1. 7. 2009 abgelaufen. Die Sätze „Die drei Jahre gelten seit diesem Tag“ und „Davor stand dort eine Frist von sechs Monaten …, die der VfGH aufgehoben hat“ sind beide falsch.

Vorschlag:
- Grenze auf `⟨2010, 7, 20⟩` setzen: davor `offen`. Alternativ: Verluste, deren sechs Monate vor dem 20. 7. 2010 abgelaufen sind (bis Jänner 2010), als Folgerung `nein`, die noch laufenden `offen`. Eine ausdrückliche Übergangsregel dazu habe ich in § 60 nicht gefunden.
- Kopf, Test (Grenze 19./20. 7. 2010), CORRECTIONS, Bericht und die Notiz in `stand/GSpG` berichtigen.

## K2: unehrlicher Typ, Widerspruch

### K2-1: § 16 Abs 8 MRG: `offen`, wo keine Fassung die Frist offen lässt

Stellen: `MRG/Mietzins.lean:449` (`laengste`), `:692–693` (Test), Docstring dazu.

`laengste` rechnet außerhalb von `satz3Heutig` bei jeder Vereinbarung `dreiJahre + 6 Monate` hinzu. Das ist die Fassung 1994 (`NOR12037213`: „Diese Frist verlängert sich im Fall eines nach § 29 Abs. 1 Z 3 lit. c befristeten Hauptmietverhältnisses um sechs Monate.“). Eine Vereinbarung ab 1. 3. 1997 stand nie unter dieser Fassung. Für sie gilt `NOR12039909`: „endet diese Frist frühestens sechs Monate nach Auflösung … oder nach seiner Umwandlung“, und nur bei lit c.

Beispiel: Vereinbarung 15. 5. 1997, Ende 30. 6. 1998, Antrag 15. 11. 2000. Die drei Jahre enden am 15. 5. 2000, die sechs Monate nach Auflösung am 30. 12. 1998. Jede in Betracht kommende Fassung ergibt `nein`. Das Modell sagt `offen`, und der Test behauptet „Nach der Fassung von 1994 käme eine Frist bis 15. November 2000 in Betracht“. Ebenso: Vereinbarung 1. 9. 1997, Ende 30. 6. 2000, Antrag zwischen 2. 1. und 1. 3. 2001. Betroffen ist auch der Zweig `befristet = none`.

Vorschlag: Die `+6 Monate` nur rechnen, wo die Fassung 1994 auf den Fall anwendbar sein kann (Ende vor dem 1. 3. 1997). Test und Docstring anpassen.

### K2-2: § 13 PHG, Altprodukte: nach zehn Jahren immer `offen`, auch ohne behauptete Hemmung

Stelle: `PHG/Haftung.lean:577–580`.

Die alte Fassung (`NOR12034530`) sagt „verjähren“. Überall sonst in diesem PR macht erst eine behauptete Hemmung oder Unterbrechung aus `nein` ein `offen`. Hier ist `klagbar` für jedes Produkt vor 1994 nach zehn Jahren höchstens `offen`, ohne dass eine Eingabe das ändern könnte. Der Kopf begründet nur, dass es Verjährung statt Erlöschen ist, nicht, warum das Ergebnis offen ist.

Vorschlag: `hemmungBehauptet` auch hierfür verwenden. Oder den offenen Punkt benennen (etwa die Einrede) und `erloschen` für Verjährung nicht als Antwort verwenden.

### K2-3: `site/befunde.md:82` verweist auf entfernte Sätze (CI rot)

Der Lauf `build` scheitert beim Bau der Webseite: `ueberpruefung_befristet_nie_kuerzer` „gibt es in der API nicht (mehr)“, und `beispiel_frist` „ist mehrdeutig“ (die Deklaration in `MRG/Mietzins` ist weg). Die Meldung zählt 6 nicht auflösbare Verweise; das Protokoll zeigt diese beiden Namen auf dieser Befundseite.

Vorschlag: auf `geltendmachung_befristet_nie_kuerzer` und den Nachfolger des Beispiels umstellen.

## K3: fehlende Prüfung

### K3-1: Richtlinie (EU) 2024/2853 (Produkte ab 9. Dezember 2026)

Stellen: `PHG/Haftung.lean:78` (Abschnitt „Neufassung“, schon vor dem PR da), `:577`, `Faelle/Akkubrand.lean:59`.

Art 2: gilt für Produkte, die nach dem 9. 12. 2026 in Verkehr kommen. Art 17: zehn Jahre, bei latenten Personenschäden 25 Jahre. Art 22: Umsetzung bis 9. 12. 2026. Heute ist im RIS nichts umgesetzt. Nach Medienberichten ist ein PHG 2026 in Begutachtung bzw. Regierungsvorlage (ME 151, XXVIII. GP) und soll erst 2027 in Kraft treten; den Entwurfstext habe ich nicht gelesen.

`erloschen` sagt für ein Produkt vom Jänner 2027 nach zehn Jahren `ja`, ohne Vorbehalt. Der Abschnitt nennt weder das Datum 9. 12. 2026 noch die 25 Jahre noch die abgelaufene Umsetzungsfrist.

Vorschlag: für `verkehr` nach dem 9. 12. 2026 `offen`, oder mindestens Kopf und „Nicht modelliert“ so ergänzen.

### K3-2: § 19 PHG nicht geprüft

§ 19: „Dieses Bundesgesetz ist auf Schäden durch Produkte, die vor seinem Inkrafttreten [1. 7. 1988] in den Verkehr gebracht worden sind, nicht anzuwenden.“ `klagbar` kann für solche Produkte `ja` oder `offen` liefern. Als „Nicht modelliert“ ausgewiesen (`:168`) und nicht durch den PR entstanden. Vorschlag: vor dem 1. 7. 1988 `nein`, die neue Datumseingabe erlaubt das jetzt.

### K3-3: verlorene Aussage zu § 1489

Mit dem Monatsmodell fiel `spaetere_kenntnis_nie_frueher_verjaehrt` weg. `ende_hoechstens_dreissig_jahre` ersetzt die Höchstfrist, für die Monotonie in der Kenntnis sehe ich keinen Nachfolger.

## K4: Text

1. `MRG/Mietzins.lean:153–155` (Übergangsrecht): Die Fassung 1997 erstreckte die Regel auch auf die Eigentumswohnung im Altbau („Dies gilt auch für die Miete einer Eigentumswohnung …“). Genau darum ging es in 5 Ob 19/00f. Der Kopf nennt nur lit c.
2. `MRG/Mietzins.lean:185`: Nach 5 Ob 55/26p (1. 10. 2026) ist eine Vereinbarung ohne bestimmten Endtermin gar keine Befristung, 5 Ob 211/22y greift dann nicht. „Zählt auch eine nicht durchsetzbare Befristung“ sollte diese Grenze nennen.
3. `Praxisfaelle/MietzinsPraeklusion.lean:44`: „im Fall einer nicht durchsetzbaren Befristung, die der OGH ausdrücklich offenlässt“. Offen gelassen hat 5 Ob 211/22y (Rz 49) nur die unwirksame Vereinbarung während der stillschweigenden Verlängerung (§ 29 Abs 3b). Die Unwirksamkeit schon der ersten Befristung ist entschieden (Rz 46, 50).
4. Freier Endtag uneinheitlich: §§ 16 Abs 8 MRG, 25 Abs 3 GSpG und 201 ABGB rücken als Folgerung, § 13 PHG („gerichtlich geltend gemacht“, ebenfalls eine Klage) bleibt `offen`. Bei § 200 erklärt der Kopf den Grund; bei § 13 bitte ebenso, oder rücken lassen.

## Tabelle zu Frage 1: umgestellte Fristen

„Kalendertag“ heißt: gleiche Tageszahl, fehlt sie, der Monatsletzte (§ 902 Abs 2 ABGB, `plusJahre`/`plusMonate`).

| Norm | Modul, Funktion | Art | Handlung | Beginn, Länge | Letzter Tag | Verschiebung | Beleg | Urteil |
|---|---|---|---|---|---|---|---|---|
| § 16 Abs 8 Satz 2 MRG | `MRG/Mietzins.geltendmachungRechtzeitig` | Präklusion | Antrag | Vereinbarung, frühestens 1. 3. 1994; 3 Jahre | Kalendertag | ja (Folgerung) | 5 Ob 94/98d, 1 Ob 55/13i, 7 Ob 157/07z | richtig; Übergang siehe K2-1 |
| § 16 Abs 8 Satz 3 MRG | ebenda | Präklusion, Mindestende | Antrag | Auflösung/Umwandlung; 6 Monate, nie vor den 3 Jahren | Kalendertag | ja, je Ende einmal, nicht doppelt | 5 Ob 211/22y | richtig |
| Verjährung 10 Jahre (Satz 3) | `verjaehrungJahre` | Verjährung | – | keine Frist gerechnet, unverändert | – | – | Wortlaut | unverändert |
| §§ 12a, 45, 46, 46a MRG | `unwirksamkeitRechtzeitig`, `ueberpruefungNachAnhebung` | wie § 16 Abs 8 | Antrag | ab Anhebungsbegehren | wie oben | ja | Wortlaut „ab dem Anhebungsbegehren“ | richtig |
| § 13 PHG | `PHG/Haftung.erloschen` | Erlöschen (vor 1994 Verjährung) | Klage | Inverkehrbringen; 10 Jahre | Kalendertag | `offen` bis Werktag | 4 Ob 199/22a | richtig für 1. 1. 1994 bis 9. 12. 2026; K2-2, K3-1, K3-2 |
| § 1489 Satz 1 und 2 ABGB | `klageRechtzeitig` | Verjährung | Klage | Kenntnis 3 Jahre; Handlung 30 Jahre; § 1494 Abs 3 | Kalendertag | ja, nach der Ablaufhemmung | RS0017550 | richtig (Daten ab 2000, ausgewiesen) |
| § 25 Abs 3 GSpG | `klagefristGewahrt` | Präklusion | Klage | Verlust, je Verlust; 3 Jahre | Kalendertag | ja (Folgerung) | §§ 25, 60 | **falsch für 1. 1. 2009 bis 19. 7. 2010 (K1-1)** |
| § 200 Abs 1 Z 5 ABGB | `fuenfJahreEingehalten` | Präklusion | Antrag bzw. Entscheidung (offene Lesart) | Rechtskraft der Bewilligung; 5 Jahre | Kalendertag | `offen` | Wortlaut | richtig |
| § 201 Abs 1 Z 1 ABGB | `antragBinnenJahresfrist` | Präklusion | Antrag | Entdeckung bzw. Wegfall der Zwangslage; 1 Jahr | Kalendertag | ja (Folgerung) | Wortlaut | richtig |

Grenztage, von Hand gerechnet:

| Fall | Rechnerisches Ende | Ergebnis |
|---|---|---|
| Werktag: Begehren 1. 3. 2026, 3 Jahre | Do 1. 3. 2029 | am 2. 3. `nein` |
| Samstag: Kenntnis 14. 7. 2026 (§ 1489) | Sa 14. 7. 2029 | Mo 16. 7. `ja`, 17. 7. `nein` |
| Sonntag: Begehren 9. 5. 2024 | So 9. 5. 2027 | Mo 10. 5. `ja`, 11. 5. `nein` |
| Feiertag: Beginn 1. 5. 2023 | Fr 1. 5. 2026 | Mo 4. 5. noch `ja` |
| Karfreitag: Begehren 26. 3. 2024 | Fr 26. 3. 2027 | 30. 3. `offen` |
| 24. Dezember: Beginn 24. 12. 2024 | Fr 24. 12. 2027 | rückt nicht (§ 903 nennt ihn nicht), 27. 12. `nein` |
| 31. Dezember: Beginn 31. 12. 2024 | Fr 31. 12. 2027 | rückt nicht, 3. 1. 2028 `nein` |
| 29. Februar: Beginn 29. 2. 2028, 3 Jahre | Fr 28. 2. 2031 | Klemmregel |
| Monatsende: Ende 31. 8. 2028, 6 Monate | Mi 28. 2. 2029 | Klemmregel |

Alle umgestellten Fristen verlangen eine Handlung; reinen Zeitablauf gibt es darunter nicht.

## Zu den übrigen Fragen

2. **Übergang 2000:** § 49c Abs 9 trägt die Anwendung auf Altverträge ab 1. 7. 2000. Dass die Dreijahresfrist da noch laufen und das Mietverhältnis andauern muss, stützt 5 Ob 19/00f nur für die Novelle 1997 (gleichlautende Klausel § 49b Abs 13). Der PR weist es als Folgerung aus; das halte ich für vertretbar. Eine Entscheidung zur Novelle 2000 habe ich nicht gefunden. 1. 3. 1994 als Beginn ist durch 5 Ob 94/98d belegt. Fälle davor: K2-1.
3. **Praxisfall 10:** „Ja“ ist richtig. 5 Ob 211/22y (Rz 46, 50, 51): Die Verlängerung gilt auch bei nicht durchsetzbarer Befristung; „Umwandlung“ kann dann eine einseitige Anerkennung durch den Vermieter sein, die der Sachverhalt nicht enthält. Die ältere Linie ist aufgegeben; spätere Entscheidungen (5 Ob 105/24p, 188/25w) folgen. Die Frage zum von Anfang an unbefristeten Vertrag („Nein“) ist richtig. 31. 5. 2019 (30. 5. Christi Himmelfahrt) stimmt.
4. **§ 13 PHG:** Beginn und Erlöschen richtig; siehe K2-2, K3-1, K3-2. Das Zitat aus 4 Ob 199/22a passt.
5. **§ 1489:** 16. 7. 2029 stimmt. Von den entfernten Namen ist außerhalb von CORRECTIONS und Berichten nur der Verweis in K2-3 stehen geblieben (die gleichnamigen Sätze anderer Module sind eigene).
6. **§ 25 GSpG:** K1-1. Je Verlust eigene Frist ab dem Verlust: richtig.
7. **§§ 200, 201:** Beginn, Länge und die offene Frage Antrag/Entscheidung richtig. §§ 184 und 184a (Fassung 1. 1. 2012) haben denselben Fristwortlaut. Die Antwort in `Fragen/Adoption` stimmt (10. 6. 2025 ist ein Werktag).
8. **Hemmung:** Eingabe ohne Voreinstellung bei MRG, GSpG, § 1489, §§ 200/201; „behauptet“ ergibt nach Fristablauf `offen`. Bei § 13 PHG wirkt sie richtigerweise nicht auf das Erlöschen (vor 1994 siehe K2-2). Die Analogie zu § 1497 ist für § 16 Abs 8 durch 5 Ob 232/02g belegt, für § 200/201 als ungeprüft ausgewiesen.
9. **Rechtsprechung:** Die neu zitierten Entscheidungen zu § 16 Abs 8, zum freien Endtag und zu § 13 PHG tragen, was sie tragen sollen. Ausnahme: Die VfGH-Aufhebung wird in K1-1 auf die falsche Fassung bezogen (über 5 Ob 33/23y, wo sie nur beiläufig erwähnt ist). G162/07 sollte direkt zitiert werden. Entschieden: 5 Ob 211/22y (Verlängerung bei nicht durchsetzbarer Befristung), 5 Ob 19/00f (nur Novelle 1997), 5 Ob 232/02g (§ 1497 analog bei § 16 Abs 8), 5 Ob 94/98d (Beginn). 5 Ob 79/02g betrifft § 12a, die Aussage zu § 16 Abs 8 ist dort mitgesagt. 4 Ob 199/22a: Erlöschen ab 1994 ist Begründung, entschieden ist, dass die COVID-Hemmung nicht gilt. Für 2000, den freien Endtag bei § 16 Abs 8 und § 25 GSpG sind es Folgerungen, als solche ausgewiesen.
10. **CORRECTIONS, Bericht, Seite:** Die acht neuen Zeilen decken die geänderten Ergebnisse ab. Die GSpG-Zeile ist falsch (K1-1). Der Bericht enthält keine lokalen Pfade. `stand/` und `site/module.md` sind laut `check_sources` wie erzeugt. `site/befunde.md`: K2-3.
11. Die eine in den Allaussagen entfernte Zeile ist unbedenklich. Gleichnamige Sätze liegen in eigenen Namensräumen.
12. **Werkzeuge:** `stellen.py --streng` 0 Fehler, 0 Warnungen. `hinweise.py` 0 Fehler, 193 Hinweise. `kernlogik.py` 0 harte Verstöße, 2 Warnungen. `check_sources.sh --ohne-tests` OK. `zitate.py --offline` (geänderte Lean-Dateien): 20 Zitate nicht gefunden, 102 Dokumente nicht im Zwischenspeicher; in Stichproben stammt keines aus neuen Zeilen.

## Nicht geprüft

* Kein Lean-Build, keine Sätze nachgerechnet außer den Grenztagen oben, keine Mutation.
* Materialien zu BGBl. I Nr. 54/2010 und zum Ministerialentwurf PHG 2026; Judikatur zum Übergang bei § 25 Abs 3 GSpG.
* Materialien 1960 zu § 200; § 1497 analog für §§ 200, 201.
* § 1489 mit Daten vor 2000 (als Annahme ausgewiesen).
* 5 Ob 55/26p, 105/24p, 188/25w, 46/26i nur auf die hier gestellte Frage gelesen.
