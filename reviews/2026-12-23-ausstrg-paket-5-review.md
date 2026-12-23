# Review AußStrG Paket 5 (§§ 116a bis 142)

Hinweis: Bericht eines KI-Agenten, 23. Dezember 2026. Inoffiziell, keine Rechtsauskunft.

Gesamturteil: **nicht merge-reif.** `ErwachsenenvertreterBeschluss` rechnet in §§ 120a bis 123 an mehreren Stellen etwas anderes als der geltende Wortlaut. Die Zitate im Modulkopf sind richtig, die Definitionen und Docstrings darunter passen nicht dazu. Dazu kommen falsche Antworten in §§ 123, 128, 131b/131e und in der Frage zur Abrechnung.

Pfade relativ zu `AustrianLawLean/AussStrG/`.

## Befunde

### Klasse 1: falsches Recht

1. **§ 122 Abs 2** (`p122/abs2`), `ErwachsenenvertreterBeschluss.lean:223` `einstellungBeschluss122`: Die zweite Alternative ist ‚die Einstellung wurde beantragt‘; Z 2 lautet „ein Gericht oder eine Behörde die Verfahrenseinleitung angeregt hat“. Folge: Bei Anregung durch Gericht oder Behörde ohne Kenntnis der Person gibt das Modell ‚ausgeschlossen‘, obwohl ein Beschluss zu fassen ist. Richtig: zweiter Parameter ‚Gericht oder Behörde hat angeregt‘; Docstring, Lesart im Paketbericht und Beispiele nachziehen.
2. **§ 123 Abs 1** (`p123/abs1`), `ErwachsenenvertreterBeschluss.lean:233/249` `Beschlussinhalt123`: Als Z 3 wird ein ‚Genehmigungsvorbehalt samt Umfang‘ verlangt. Z 3 ist „die Bezeichnung der Person des Erwachsenenvertreters“, Z 1 der Ausspruch der Bestellung; der Vorbehalt ist eine Kann-Anordnung nach Abs 2. Richtig: Z 1 bis Z 5 nach dem Wortlaut, ohne Vorbehalt.
3. **§ 123 Abs 2** (`p123/abs2`), `ErwachsenenvertreterBeschluss.lean:263` `begruendungUndDarstellung`: Abs 2 wird als Pflicht zur Begründung und zur verständlichen Darstellung von Rechtsfolgen und Rechten ausgegeben. Abs 2 erlaubt Genehmigungsvorbehalt, Beendigung anderer Vertretungen und den Ausspruch über Voraussetzungen anderer Vertretungsarten; nur Abs 3 betrifft die Begründung.
4. **§ 121 Abs 6** (`p121/abs6`), `ErwachsenenvertreterBeschluss.lean:200` `videoVerhandlung`: Erfunden sind zwei Voraussetzungen (‚Person widerspricht nicht‘, ‚unmittelbarer Eindruck sichergestellt‘). Der Wortlaut verlangt nur Krisensituation, ernstliche Gesundheitsgefährdung und dass sie nicht anders abwendbar ist. Folge: Bei Widerspruch ‚ausgeschlossen‘, obwohl der Text das nicht anordnet.
5. **§ 120a Satz 5** (`p120a/t1/satz5`), `ErwachsenenvertreterBeschluss.lean:148` `aufzeichnungVerwertbar120a`: § 31 Abs 6 wird als ‚Beweiswürdigung aus einer Aufzeichnung‘ und die Voraussetzung als ‚Bedeutung und Tragweite erfassen‘ wiedergegeben. § 31 Abs 6 betrifft das mündliche Erstatten und Erörtern von Gutachten in der Videotagsatzung; Voraussetzung ist, dass die Person „die Erörterung des Gutachtens unter Verwendung technischer Kommunikationsmittel begreifen kann“. Name, Docstring und Gegenstand sind neu zu fassen.
6. **§ 121 Abs 3** (`p121/abs3`), `ErwachsenenvertreterBeschluss.lean:181` `verlesen121`: Ein Verlesen von Berichten und Aktenteilen ‚auf Verlangen oder wenn erforderlich‘ steht nirgends im § 121. Abs 3 regelt die Verhandlung am Aufenthaltsort. Ersatzlos streichen. Die Schlüssel der Nachbarfunktionen sind um einen Absatz verschoben (Ladung trägt `abs1/satz2` statt `abs2`, Aufenthaltsort `abs2/…` statt `abs3/…`, Zeilen 167 bis 180).
7. **§ 121 Abs 3 Satz 1**, `ErwachsenenvertreterBeschluss.lean:171` `amAufenthaltsort121`: Von drei Alternativen („unmöglich, untunlich oder ihrem Wohl abträglich“) fehlt ‚untunlich‘. Bei bloßer Untunlichkeit lässt sich die Pflicht nicht ausdrücken.
8. **§ 123 Abs 1 Z 4**, `ErwachsenenvertreterBeschluss.lean:255` `befristungZulaessig123`: Verwendet `ABGB.Erwachsenenschutz.hoechstfrist`, die das heutige Ende bestehender Vertretungen beschreibt, nicht die Grenze beim Beschluss. Für einen Beschluss vom 10. 1. 2024 ist ein Ende am 10. 1. 2028 ‚offen‘ (Satz `ausstr_befristung123`), damals galten aber höchstens drei Jahre: ‚ausgeschlossen‘. So auch OGH 9 Ob 122/25v und 6 Ob 198/25y (Festsetzung nur im Rahmen der anzuwendenden Höchstfrist; eine Gesetzesänderung verlängert die festgesetzte Dauer nicht).
9. **§ 128 Abs 4 Satz 3** (`p128/abs4/satz3`), `ErwachsenenvertretungAenderung.lean:208` `bestaetigungAntrag`: Die Bestätigung hängt an ‚Ansuchen‘ und Rechtzeitigkeit. Der Wortlaut kennt beides nicht: „Über das Einbringen des Antrags ist eine Bestätigung auszustellen.“
10. **§ 128 Abs 2 Satz 2 und 3**, `ErwachsenenvertretungAenderung.lean:130` `rechtsbeistandDurchVertreter`: Bei der Übertragung ‚nichtGeregelt‘. Satz 2 gilt auch dort; Satz 3 erlaubt nur, „erforderlichenfalls“ einen anderen zu bestellen. Richtig: ‚besteht‘, außer das Gericht bestellt einen anderen (eigene Eingabe). Der Docstring sagt selbst ‚Ja‘. OGH 8 Ob 142/25b: Die Rechtsfolge tritt ex lege ein.
11. **§§ 131b Abs 1, 2 und 131e** (mit § 207j), `SchutzentscheidungenAusland.lean:175` und `:266`: `anerkannt131b` und `vollstreckbarErklaeren131e` geben erst ab 1. 9. 2022 eine Antwort. § 207p ändert nur § 131b (gegenüber der Fassung ab Juli 2018 nur das Zitat in Abs 4 Z 3); Abs 1, 2 und § 131e gelten seit 1. 11. 2013, nach § 207j auch für ältere Entscheidungen. Für 2013 bis August 2022 liefert das Modell fälschlich ‚none‘.
12. **§ 131 Abs 4 Satz 1, 3, 4**, `ErwachsenenvertretungKontrolle.lean:168/174` `einleitung131`, `kostenteilung131`: Vor dem 14. 7. 2023 ‚none‘. Diese Sätze standen seit 1. 7. 2018 in § 131 Abs 4; § 207q brachte nur den Video-Satz.
13. **§§ 134, 135** und Frage ‚Muss ich dem Gericht jedes Jahr eine Abrechnung schicken?‘, `Fragen/Ausserstreit.lean:162`, `Pflegschaftsrechnung.lean:161`: Die Antwort sagt ohne Bedingung, Antritts- und Schlussrechnung seien zu legen; der Satz beweist es. § 134 verlangt das nur „Im Rahmen der Überwachung der Verwaltung des Vermögens“, und bei nächsten Angehörigen wird nach § 133 Abs 2 nur bei Liegenschaft oder wesentlich über 15 000 Euro überwacht. Eine Tochter mit kleinem Vermögen der Mutter bekommt eine falsche Auskunft. `rechnungPflicht135` braucht den Tatbestand ‚Überwachung‘, die Antwort die Bedingung am Anfang.
14. **§ 141 Abs 1**, `PflegschaftsVerfahrensschutz.lean:163` `auskunftErteilen`: Nach dem Tod (`verstorben = true`) bekommt der ‚gesetzliche Vertreter‘ weiter alle Auskünfte. Satz 2 nennt nach dem Tod Erben und erbantrittserklärte Personen; die Vertretung endet mit dem Tod. Kein Satz prüft den Fall.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

15. **§ 127 Abs 4** (`p127/abs4`), `ErwachsenenvertreterBeschluss.lean:329` `kenntnisGeben127`: Der Schlüssel hängt an einer Funktion ohne den Tatbestand (Abgabestelle nicht mit geringfügigem Aufwand ermittelbar; nicht nur vorübergehend äußerungsunfähig). In diesen Fällen gibt das Modell ‚besteht‘, obwohl „von einer Verständigung desselben abzusehen“ ist.
16. **Weitere Stellen nur scheinbar gedeckt** (Schlüssel an einer Funktion, die den Satz nicht rechnet): § 138 Abs 3 Satz 1, 2, 4 (Aufforderung zur Übernahme, Hinweis, Löschung der Anmerkungen; `Pflegschaftsrechnung.lean:295`); § 121 Abs 4 Satz 1 und 3 (`ErwachsenenvertreterBeschluss.lean:189`; Satz 2 ist außerdem eine Vortragspflicht von Vereinsmitarbeiter und Sachverständigem, keine ‚Beiziehung‘); § 141 Abs 2 Schlussteil Satz 1 (`PflegschaftsVerfahrensschutz.lean:199`); § 137 Abs 2 Satz 4 (freie Überzeugung; `Pflegschaftsrechnung.lean:267`); § 131f Abs 2 (`SchutzentscheidungenAusland.lean:282`); § 136 Abs 2 Satz 1 Hinweispflicht (`Pflegschaftsrechnung.lean:223`: aufzustellen, aber nicht verfügbar gibt ‚nichtGeregelt‘); § 126 Abs 2 Satz 1 liegt unter `verstaendigen126` mit dem Schlüssel von Abs 1 (`ErwachsenenvertreterBeschluss.lean:300`). `stellen --streng` erkennt das nicht.
17. **§ 119 mit RS0133906**, `ErwachsenenvertreterVerfahren.lean:239` `rechtsbeistand119`: Der Rechtssatz sagt, dass bei einer einstweiligen Bestellung vor der Erstanhörung ein Rechtsbeistand nötig ist (OGH 5 Ob 224/21h). Genau dieser Fall (noch nicht fortgesetzt) gibt ‚nichtGeregelt‘; die Einordnung im Modulkopf behauptet, der Rechtssatz sei in `einstweiligVorAbklaerung` berücksichtigt, wo kein Rechtsbeistand vorkommt.
18. **§ 131 Abs 2**, `ErwachsenenvertretungKontrolle.lean:129` `sachverstaendigeAnzahl`: Bei der Wohnortänderung ‚some 0‘. Der Text schweigt; das ist die verbotene Ersatzzahl 0. Richtig: ‚none‘ oder eigener Ausgang.
19. **§ 128 Abs 3 Z 3**, `ErwachsenenvertretungAenderung.lean:166`: Abklärung bei der Übertragung ‚nichtGeregelt‘; der Text nimmt die Befugnis ausdrücklich aus („ausgenommen im Verfahren über die Übertragung“): ‚ausgeschlossen‘.
20. **§ 128 Abs 1 Satz 1 mit §§ 120a, 121 Abs 1**, ebenda: Bei Erneuerung und wesentlicher Erweiterung geben Sachverständiger und Verhandlung trotz Antrag der Person ‚nichtGeregelt‘ (`antragDerPerson` wirkt nur auf die Abklärung). Z 3 verdrängt die Bestellungsregeln nur „in allen anderen Verfahren“; für Z 1 und Z 2 gilt über Abs 1 der Antrag nach § 120a Satz 1. Entweder so rechnen oder als Lesart offen lassen.
21. **§ 204 Abs 8**, `Geltung.lean:540` `bericht204Abs8`: Das Fristende 1. 1. 2008 (Feiertag) steht von Hand im Code, ohne Frist-Baustein und ohne Aussage zur Verschiebung.

### Klasse 3: schwacher Satz oder Test, Bauart

22. `Geltung.lean:515` `abklaerungPflicht207m (_ermessen)`: toter Parameter, konstante Antwort, Satz `abklaerung207m_ermessen` ohne Gehalt.
23. Mutationsbericht: Die Paketbeschreibung behandelt nur überlebende Mutanten, nicht die Zeilen ‚Sätze ohne brechenden Mutanten‘ (`ausstr_handlung_unabhaengig_von_faehigkeit`, `ausstr_erstertag116a`, `ausstr_genehmigungsvorbehalt129`, `ausstr_streitweg137`, `ausstr_kosten_abaenderung139`) und ‚Definitionen ohne Killer‘ (`eindruck131`, `geheimhaltungVerpflichten`, `geheimhaltungsbeschlussAnfechtbar`).
24. Die `ausstr_erstertag…`-Sätze prüfen nur ‚isSome‘; die falschen Gegenstände aus Befund 1 bis 6 sind durch Beispiele festgeschrieben, die aus dem Code statt aus dem Text stammen. Nach der Korrektur je Funktion ein Beispiel je gesetzlicher Alternative.
25. `ErwachsenenvertreterVerfahren.lean:151` `bestellungWirksam117` und `ErwachsenenvertreterBeschluss.lean:287` `bestellungWirktAm`: zwei Funktionen für dieselbe Frage, beide ohne Geltungsbeginn.

### Klasse 4: Prosa

26. `ErwachsenenvertreterVerfahren.lean:77`, Spannung zu § 120 Abs 2: Die Überschrift ‚erlaubt der OGH die einstweilige Bestellung davor‘ stimmt nicht. OGH 5 Ob 224/21h (Rz 3.4.4) lässt ausdrücklich offen, ob ohne unwiederbringlichen Nachteil bestellt werden darf; der Nachteil lag dort vor. RS0133906 betrifft den Rechtsbeistand. Das Ergebnis ‚offen‘ ist richtig, aber mit Rz 3.4.4 zu begründen. Fehlt auch die Abklärung, gibt es für ‚offen‘ keinen Beleg.
27. `Geltung.lean:45`: `p199/abs2` ist als ‚Verlassenschaftsbestimmungen 2007 (Paket 8)‘ ausgeschlossen. § 199 Abs 2 betrifft §§ 122 Abs 3 und 4, 123 Abs 1 Z 6 und 7, 124, 126, 127 und 130, also dieses Paket (Vorbestand, hier zu berichtigen).
28. Paketbericht Zeile 65: `erneuerungAnhaengig128` ‚liefert die Eingabe‘ `Befristung.erneuerungAnhaengig`. Das Feld ist `Bool`, die Funktion gibt `Wertung`; ‚offen‘ kann nicht durchgereicht werden.
29. `ErwachsenenvertreterBeschluss.lean:323` `angehoerigerIm127`: Der Docstring zählt die Vorsorgevollmacht zur ‚Verfügung‘; § 127 Abs 1 nennt nur die Person aus der Erwachsenenvertreter-Verfügung.
30. `Fragen/Ausserstreit.lean:175` (Ende der Vertretung): ‚Bei Beschlüssen seit 1. Juli 2025 … spätestens nach fünf Jahren‘ lässt offen, was für laufende Vertretungen zählt. Deutlicher: Es gilt der im Beschluss genannte Tag; die Gesetzesänderung verlängert ihn nicht (OGH 6 Ob 198/25y).

## Zusatzfragen

1. **Übergangsrecht.** Stichtage in `fassungAb` mit den Vorfassungen verglichen (zwischengespeicherte RIS-Stände je Stichtag, § 128 zusätzlich Stand 1. 8. 2025).

| Regel | Ereignis, Stichtag, Grenztage | wo gerechnet | Urteil |
| --- | --- | --- | --- |
| § 199 Abs 2 | 1. 7. 2007 | nirgends; vor 2018 ‚none‘ | richtig keine Antwort; Vermerk falsch (27) |
| § 204 Abs 7 | Beginn der Rechnungsperiode nach 31. 12. 2004 (31. 12. 2004 / 1. 1. 2005) | `anwendbar134` | richtig |
| § 204 Abs 8 | letzter Bericht vor 1. 7. 2006 (30. 6. / 1. 7. 2006) | `bericht204Abs8` | Regel richtig, Fristende von Hand (21) |
| § 207j | 1. 11. 2013, auch alte Entscheidungen | §§ 131a ff | für §§ 131b, 131e falsch (11) |
| § 207m Abs 1 | anhängig nach 30. 6. 2018 (30. 6. / 1. 7.) | `fassungAb`, `neuesRecht207m` | richtig |
| § 207m Abs 3, 4 | anhängig am 1. 7. 2018 | `fortsetzung207m` u. a. | richtig; toter Parameter (22) |
| § 207o | 1. 8. 2018 (31. 7. / 1. 8.) | §§ 120 Abs 3, 126 Abs 2, 128 Abs 5, 135, 137 Abs 2 | Tage richtig. § 135 Abs 1, 2 im Juli 2018 richtig nach der Vorfassung. § 120 Abs 3 Satz 1 bis 3 und § 126 Abs 2 Satz 2 standen schon ab 1. 7. 2018 gleichlautend da, geben im Juli aber ‚none‘ |
| § 207p | 1. 9. 2022 | § 131b | Tag richtig, zu weit angewandt (11) |
| § 207q | 14. 7. 2023 (13. / 14. 7.) | §§ 118 Abs 4, 120a S 5, 121 Abs 6, 131 Abs 4 | Tag richtig, § 131 Abs 4 zu weit (12) |
| § 207s | 1. 7. 2025 (30. 6. / 1. 7.) | `regime128` | richtig |
| § 207t | 4. 11. 2025 (3. / 4. 11.) | `regime128` | richtig |

§ 128 Abs 3 mit drei Fassungen: bis 30. 6. 2025 Abklärung bei Erneuerung zwingend; ab 1. 7. 2025 ‚kann, wenn erforderlich‘; ab 4. 11. 2025 zwingend bei Erforderlichkeit, Antrag oder Anregung. Alle drei richtig. §§ 133 Abs 4, 134, 136 Abs 2, 3, 137 Abs 1, 139 Abs 2, 140 Abs 2, 3, 142: seit 2005 nur sprachlich geändert, richtig.

2. **§ 116a.** In Ordnung. Zustellung aller Beschlüsse, eigenhändig nur Bestellungsbeschluss, einstweilig ‚offen‘; Abs 3 und 4 richtig. Kein Widerspruch zu § 2 oder zur Vertretung gefunden (OGH 8 Ob 106/23f: eigene Verfahrenshandlungen neben dem Vertreter).
3. **§§ 117 bis 120a.** Anregung/Antrag, Abklärung, Erstanhörung, einstweiliger Vertreter richtig. Drei-Monats-Grenze nachgerechnet (15. 6. 2008: 14./15. 3. 2026; 31. 5.: 28. 2.) und als Annahme genannt. RS0133906 trägt das ‚offen‘ nicht allein (26); Rechtsbeistand fehlt (17); § 120a Satz 5 falsch (5).
4. **§§ 121 bis 127.** Befunde 1 bis 7, 15, 16, 29. ‚Nur dann‘ ist als Ausschluss richtig, die Alternative falsch. § 124, § 125, § 126 Abs 1 im Kern und der Rekurs der Angehörigen (nur Person; nicht gegen einstweiligen Vertreter, OGH 4 Ob 78/21f; Umfang, OGH 2 Ob 172/25w) richtig. VfGH G 38/2026 gelesen: Behandlung abgelehnt, wie angegeben.
5. **§§ 128, 129.** Maßgebend ist der Tag des Antrags bzw. des Einleitungsbeschlusses: richtig. Ein Antrag am Endtag gilt als rechtzeitig (im Modul als Annahme genannt). ‚offen‘ nach freiem Endtag ist nach der Fristenregel vertretbar (an der Frist hängt eine Handlung; § 23 Abs 1 AußStrG verweist auf die ZPO-Fristen, ob dieser ‚Zeitpunkt‘ eine solche Frist ist, sagt das Gesetz nicht). Von Hand: (a) Erneuerung 30. 6. 2025 Abklärung ‚besteht‘; (b) 1. 7. 2025 ohne Erforderlichkeit ‚nichtGeregelt‘; (c) 4. 11. 2025 mit Antrag ‚besteht‘; (d) medizinische Erweiterung 2026 Abklärung und Eindruck ‚besteht‘; (e) Übertragung Abklärung ‚nichtGeregelt‘, falsch (19); (f) Ende Montag 1. 7. 2030: Antrag 1. 7. ‚ja‘, 2. 7. ‚nein‘; (g) Ende Samstag 29. 6. 2030, Antrag Montag 1. 7.: ‚offen‘. § 129 richtig.
6. **§§ 130, 131.** Vier-Wochen-Frist mit freiem Tag richtig. Sachverständige 1 und 2 richtig, Wohnort 0 falsch (18); Rechtsbeistand richtig. Kein Widerspruch zu ABGB §§ 254 bis 259 gefunden: § 259 Abs 1 (jährlich) und § 130 (erster Bericht) ergänzen einander.
7. **§§ 131a bis 131g.** Verweigerungsgründe, Rekursfristen, Verweis als Z 2, Haager Übereinkommen als Eingabe mit Fundstelle erkennbar. Zeitlich falsch (11). `AuslandsAnerkennung`/`Vollstreckbarerklaerung` betreffen Ehe- bzw. Obsorgesachen; keine zweite Antwort ersichtlich (nur Köpfe geprüft).
8. **§§ 132 bis 138.** Befreiungen je Gruppe richtig (Eltern, Großeltern, Pflegeeltern, Träger voll; Angehörige, Verein nur laufende; Juli 2018 abweichend richtig). ‚Wesentlich übersteigt‘ ist Wertung, § 135 Abs 3 ohne ‚wesentlich‘ richtig. Beide Lesarten zu § 134 sind vertretbar und offen ausgewiesen. Entschädigung nicht doppelt gerechnet. § 136 Abs 2 Verweis auf Abs 3 gelesen: richtig. Aber 13, 16.
9. **§§ 139 bis 142.** Abänderung gleich wie `Abaenderungsantrag`; zum Kostenersatz fand sich in `Kostenersatz` keine eigene Funktion für diese Verfahren. Öffentlichkeit, Veröffentlichungsverbot, Amtshilfe Z 1/Z 2 richtig; § 141 nach dem Tod (14); Akteneinsicht im Verlassenschaftsverfahren mit RS0121744 richtig zurückhaltend.
10. **‚ausgeschlossen‘/‚nicht geregelt‘.** Falsch: 19. Vertretbar, aber prüfenswert: `vereinAlsRechtsbeistand` bei ‚Verein ist schon Vertreter‘ (‚soweit er nicht …‘ spräche für ‚ausgeschlossen‘). Sonst keine weiteren Funde.
11. **Rechtsprechung.** Im Volltext gelesen (ganz oder die tragenden Randzahlen): OGH 5 Ob 224/21h, 4 Ob 78/21f, 2 Ob 172/25w, 6 Ob 186/18y, 8 Ob 142/25b, 6 Ob 198/25y, 9 Ob 122/25v, 8 Ob 106/23f. Abweichende Judikatur zu den tragenden Aussagen nicht gefunden; keine eigene Breitensuche nach neueren Entscheidungen. 6 Ob 198/25y verlangt vor einer Verlängerung das Erneuerungsverfahren mit Anhörung (passt zu § 128 Abs 3 Z 1). Erläuterungen zum 2. ErwSchG zu §§ 128 und 134 nicht aufgefunden; nur die in den Entscheidungen zitierten Stellen gesehen.
12. **Widersprüche.** Zu ABGB nur über `hoechstfrist`/`abgelaufen` (8, 28). UbG, HeimAufG nicht im Einzelnen geprüft.
13. **Fragen.** ‚Wehren‘: richtig (14 Tage, 11. 12. 2026 → 28. 12. 2026), verständlich, praktischer Weg vorhanden. ‚Abrechnung‘: falsch (13). ‚Ende‘: richtig bis auf 30.
14. **Mutanten.** Stichprobe von zehn Index-Mutanten (u. a. `verhandlungDurchfuehren`, `sachverstaendigeAnzahl`, `auskunftVertretung`, `beschlussVollstaendig123`, `einstweiligVorAbklaerung`): gleiche Stichtage, gleichwertig. Ausnahme `auftragMitLetzterEntscheidung` (134 → 133 nicht gleichwertig), im Paketbericht als nachträglich getötet genannt. Von Hand: `einstellungBeschluss122` (‚oder‘ → ‚und‘; Ergebnisse vertauscht), `rechtsbeistandDurchVertreter` (= → ≠; Zweige), `bestaetigungAntrag` (‚und‘ → ‚oder‘; Zweige), `auskunftErteilen` (`!verstorben` → `verstorben`; Zweig Verlassenschaft weg): alle brächen einen Satz; bei drei dieser vier ist aber die geprüfte Regel falsch.
15. **Vollständigkeit.** Scheinbar gedeckte Stellen in 6, 15, 16. § 122 Abs 3 ist nicht ganz ohne Folge: Satz 2 gibt dem Gericht eine Anordnungsbefugnis, hat aber keine prüfbare Voraussetzung; vertretbar. Keine Rechnung mit Tagen vor 2000 gefunden.
16. **`verify/zitate_gate.py`.** Ohne Fehlermeldung (1552 Fehlzitate, Bestand 1581); keine Datei über ihrem Bestand.

RIS-Schreibfehler, nur genannt: ‚Erwachsenvertretung‘ (§§ 123 Abs 2, 126 Abs 1, 128 Abs 4); § 131c Abs 1 ‚§ 131a Abs. 2‘.

## Werkzeuge

* `stellen --streng` (neun Module): 102/102 Absätze, 204/204 Sätze, 0 Fehler, 0 Warnungen. Deckt Befunde 6, 15, 16 nicht auf.
* `hinweise`: 0 Fehler, 0 Hinweise.
* Mutation: nicht neu gelaufen; vorhandener Bericht (833 gültig, 562 getötet, 271 überlebt) gelesen; unbehandelte Zeilen siehe 23.

## Satz für Satz

| § | Ergebnis |
| --- | --- |
| 116a | in Ordnung |
| 117, 117a, 118 | in Ordnung (25) |
| 119 | 17 |
| 120 | 26 |
| 120a | 5 |
| 121 | 4, 6, 7, 16 |
| 122 | 1 |
| 123 | 2, 3, 8 |
| 124, 125 | in Ordnung |
| 126 | 16 |
| 127 | 15, 29 |
| 128 | 9, 10, 19, 20 |
| 129 | in Ordnung |
| 130 | in Ordnung |
| 131 | 12, 18 |
| 131a, 131c, 131d, 131g | in Ordnung |
| 131b, 131e, 131f | 11, 16 |
| 132, 133 | in Ordnung |
| 134, 135 | 13 |
| 136, 137, 138 | 16 |
| 139, 140, 142 | in Ordnung |
| 141 | 14, 16 |

## Eigene Mutanten

Keine (Bauverbot); nur die Überlegungen unter Zusatzfrage 14.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Nichts gebaut, kein Gate, keine Mutation. Keine Sichtprüfung der Webseite. UbG, HeimAufG und die Fälle zum Erwachsenenschutz nicht im Einzelnen. Rechtssätze außerhalb der genannten nicht einzeln nachgelesen. VwGH nicht abgefragt.

## Zahl je Klasse

Klasse 1: 14 · Klasse 2: 7 · Klasse 3: 4 · Klasse 4: 5 (zusammen 30).

1. K1 § 122 Abs 2 Z 2 durch ‚Antrag‘ ersetzt
2. K1 § 123 Abs 1 Z 1 bis 3 falsch, Vorbehalt als Pflichtinhalt
3. K1 § 123 Abs 2 falscher Inhalt
4. K1 § 121 Abs 6 zwei erfundene Voraussetzungen
5. K1 § 120a Satz 5 falscher Gegenstand
6. K1 § 121 Abs 3 ‚Verlesen‘ erfunden, Schlüssel verschoben
7. K1 § 121 Abs 3 ‚untunlich‘ fehlt
8. K1 § 123 Abs 1 Z 4 falsche Höchstfrist beim Beschluss
9. K1 § 128 Abs 4 Satz 3 erfundene Bedingungen
10. K1 § 128 Abs 2 Rechtsbeistand bei Übertragung
11. K1 §§ 131b, 131e vor 1. 9. 2022 ohne Antwort
12. K1 § 131 Abs 4 vor 14. 7. 2023 ohne Antwort
13. K1 Frage und § 134/135 ohne Überwachung
14. K1 § 141 gesetzlicher Vertreter nach dem Tod
15. K2 § 127 Abs 4 nicht gerechnet
16. K2 weitere scheinbar gedeckte Sätze
17. K2 § 119 Rechtsbeistand vor Erstanhörung
18. K2 § 131 Wohnort ‚0 Sachverständige‘
19. K2 § 128 Abs 3 Übertragung ‚ausgeschlossen‘
20. K2 § 128 Antrag auf Sachverständigen oder Verhandlung
21. K2 § 204 Abs 8 Fristende von Hand
22. K3 toter Parameter § 207m
23. K3 Mutationszeilen unbehandelt
24. K3 Beispiele aus dem Code statt aus dem Text
25. K3 doppelte Wirksamkeitsfunktion
26. K4 Spannung § 120 Abs 2 falsch beschrieben
27. K4 Vermerk zu § 199 Abs 2 falsch
28. K4 `erneuerungAnhaengig128` liefert keine Eingabe
29. K4 Docstring § 127 Abs 1 Vorsorgevollmacht
30. K4 Frage zum Ende: Beschlussdatum nennen
