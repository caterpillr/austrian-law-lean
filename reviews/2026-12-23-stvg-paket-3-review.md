# Review StVG Paket 3 (§§ 64 bis 94), Diff 9df162ce..f927d17d

Urteil: **nach kleinem Fix**. Klasse 1: 3, Klasse 2: 6, Klasse 3: 4, Klasse 4: 5.

Dateipfade relativ zu `AustrianLawLean/`. Nichts gebaut, kein Gate, keine Mutation, im Worktree nichts geändert.

## Befunde

### Klasse 1: falsches Recht
1. § 64 Abs 1 Satz 1, `p64/abs1/satz1`, StVG/FreizeitGegenstaende.lean:76: „auf Kosten des Strafgefangenen“ ist Rechtsfolge, `gegenstaendeVerschaffen` verlangt es als Voraussetzung (`.ja false` ergibt ‚ausgeschlossen‘, ein Test hält das fest). Richtig: Parameter streichen, Kostenträger als Ergebnis angeben.
2. § 94 Abs 1 Satz 5, `p94/abs1/satz5`, StVG/PaketeUndBesuche.lean:182: Die Anhörung des Anstaltsarztes ist Voraussetzung der Konjunktion, ohne Anhörung heißt es ‚ausgeschlossen‘. Richtig: Die Anhörung ist ein Verfahrensschritt; ohne sie darf die Gestattungspflicht nicht verneint werden (höchstens ‚offen‘ oder gesondert als Schritt ausweisen).
3. § 74 Abs 2, Fragen/Strafvollzug.lean:183 `frage_kind_bei_der_mutter`: Die Antwort verschweigt, dass die Regel nur für „Weibliche Strafgefangene“ gilt (der Satz rechnet mit `weiblich = true`); ein Vater läse ein falsches Ja. Richtig: ‚Als Mutter …‘, mit einem Satz für Väter (in § 74 kein solches Recht).

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp
4. §§ 74 Abs 2, 86, 90b Abs 4, StVG/Briefverkehr.lean:131, :141, :264 und StVG/SchwangerschaftUndKind.lean:100: Antworten vor dem ältesten gelesenen Stand. `verkehrErlaubt`/`zuUntersagen` antworten für Brief, Telefon und Besuch an jedem Tag, für Videotelefonie ab `standP1` (1975) ‚nicht geregelt‘, gelesen ist § 86 erst ab 1.1.1994; `jugendhilfeGelegenheit` ebenso bei § 74 (ab 1.1.1994 gelesen); `gruppe` ordnet EU-Organe und internationale Gerichte für jeden Tag als öffentliche Stelle ein, obwohl Z 1a/2a erst ab 1.10.2002 gelten (§ 181 Abs 11), und nutzt den Tag nur für die Verordnungsstelle. Richtig: eigener Stand je Bestimmung, davor keine Antwort.
5. § 75 Abs 4 Satz 3, `p75/abs4/satz3`, StVG/FreizeitGegenstaende.lean:147: `datenUebermittlung` lässt den Zweck („Zu diesem Zweck“: Unterkunft und Arbeit) weg und erlaubt die Übermittlung zu jedem Zweck. Richtig: Zweck als Voraussetzung.
6. § 74 Abs 2 Satz 2, `p74/abs2/satz2`, StVG/SchwangerschaftUndKind.lean:100: `jugendhilfeGelegenheit` antwortet ‚besteht‘ ohne jede Fallangabe, auch ohne Kind. Richtig: die Voraussetzungen (Kind bei der Mutter) als Eingabe.
7. Schlüssel behauptet, aber dort nicht gerechnet: `p71/abs3/z2/satz1` und `p71/abs3/satz1` auf `verfahrenNachParagraph8Und9` (Gesundheit.lean:202); `p71/abs2/satz2` (Aufnahmepflicht) auf `ueberstellung` (:176); `p71a/t1/satz2` auf `rehabilitationInJustizanstalt` (:220, § 71 Abs 1 wird nie angewendet); `p94/abs2/satz2` (Belehrung) auf `ausweispflicht` (PaketeUndBesuche.lean:188); `p87/abs3/satz1` (leserlich, verständlich, keine Kurzschrift fehlen) auf `spracheZulaessig` (Briefverkehr.lean:170); `p92/abs1/satz2` (Gebührentragung) auf `absendenNurBeiEntrichteterGebuehr` (:382); bei § 94 Abs 4 geht ‚verständlich und leicht überwachbar‘ für Minderheiten- und Fremdsprache verloren, wenn das Ergebnis ‚nicht geregelt‘ ist (`p94/abs4/satz1`, PaketeUndBesuche.lean:203). Richtig: rechnen oder Schlüssel als `@nicht-modelliert` mit Grund führen.
8. §§ 64 Abs 1, 73 Abs 3, 75 Abs 3, 92 Abs 3 gegen Paket 2: `darfGelderVerwenden` (FreizeitGegenstaende.lean:139) sagt für Eigengeld ‚besteht‘, für die Rücklage ‚ausgeschlossen‘; `BesitzUndBezug.darfAusgeben (.andererGesetzlicherFall)` und der veröffentlichte Satz `stvgGeldverwendungAndereFaelle` sagen ‚nicht geregelt‘. Richtig: Paket 2 an dieselbe Lesart angleichen.
9. § 90 Abs 1 Satz 2, `p90/abs1/satz2`, StVG/Briefverkehr.lean:335: `lesenNachParagraph90` hat keine Stelle/Gruppe als Eingabe und antwortet bei Stichprobe auch für verschlossene Behörden- und Anwaltspost ‚besteht‘, neben `lesen` mit ‚ausgeschlossen‘ bzw. ‚nicht geregelt‘. Richtig: auf die übrigen Schreiben beschränken (Gruppe als Eingabe).

### Klasse 3: schwacher Satz oder Test
10. § 79 Abs 1, Fragen/Strafvollzug.lean:193: Die Antwort nennt ‚nicht selbst vorsätzlich herbeigeführt‘, der Satz gibt den Anlassfall fertig als `.besteht` ein. Richtig: `unfallfuersorgeUnfall` mit `.ja` und `.nein` einbauen.
11. `darfGelderVerwenden`: Grenztest 17./18.6.2009 fehlt (nur 2008 geprüft).
12. §§ 78 Abs 2, 80 Abs 2, 74 Abs 2: `ersatzanspruchRechtzeitig`, `anzeigeRechtzeitig`, `strafrestHoechstensEinJahr` rechnen über `Datum.toTag` und liefern für Jahre vor 2000 falsche Ergebnisse (repoweite Grenze). Richtig: davor keine Antwort.
13. § 94 Abs 3 Satz 2, PaketeUndBesuche.lean:197: `uebergabeVerboten false` liefert ‚ausgeschlossen‘, als gäbe es ohne Übergabe kein Verbot. Richtig: Das Verbot gilt für die Handlung; Parameter und Ergebnis so benennen.

### Klasse 4: Prosa
14. StVG/FreizeitGegenstaende.lean:57: Begründung zu `@nicht-modelliert p65a/t1/satz1` ist falsch (Text zu Sport und Aufenthalt im Freien); § 65a betrifft Gefangene, deren Muttersprache nicht Deutsch ist.
15. StVG/PaketeUndBesuche.lean:45: VwGH 98/20/0209 ist falsch eingeordnet. Der erste Rechtssatz betrifft § 94 Abs 1 Satz 4 (‚Tischbesuch‘), nur der zweite den Paketausschluss.
16. Fragen/Strafvollzug.lean:171: Der praktische Weg fehlt: verschlossen mit richtigem Absender an Gericht, Behörde, Volksanwaltschaft oder Rechtsbeistand (§ 90b Abs 1); Post öffentlicher Stellen wird nicht erwähnt.
17. Fragen/Strafvollzug.lean:193: Der praktische Weg fehlt: Bescheid des Ministeriums, dann Klage nach dem ASVG-Verfahren (§ 84 Abs 2; vgl. OGH 10ObS62/16i).
18. Paketbericht, Übergangstabelle: Die Änderung zum 1.1.2020 (Österreichische Gesundheitskasse, BGBl I 100/2018, §§ 77, 78, 84) fehlt.

RIS-Schreibfehler (nur genannt): § 79 Abs 1 Satz 1 „Erwerbstätigkeit“, wo Erwerbsfähigkeit gemeint ist; OGH RS0088389 nennt ‚§ 68 Abs 1 lit b‘, gemeint ist § 68a.

## Wortvergleich
| Modul | Funktion | Stelle | Ergebnis |
|---|---|---|---|
| FreizeitGegenstaende | gegenstaendeVerschaffen | § 64 Abs 1 Satz 1 | Abweichung, Befund 1 |
| FreizeitGegenstaende | verbleib | § 64 Abs 2 | stimmt |
| FreizeitGegenstaende | veranstaltungspflichtVerletzt | § 65 | stimmt |
| FreizeitGegenstaende | anleitungBeziehungen | § 75 Abs 1 | stimmt |
| FreizeitGegenstaende | anleitungVorsorge | § 75 Abs 2 Satz 1 | stimmt |
| FreizeitGegenstaende | unterstuetzungMitRatUndTat | § 75 Abs 2 Satz 2 | stimmt |
| FreizeitGegenstaende | darfGelderVerwenden | §§ 64 Abs 1, 73 Abs 3, 75 Abs 3, 92 Abs 3 | Abweichung, Befund 8 (in sich richtig, widerspricht Paket 2) |
| FreizeitGegenstaende | datenUebermittlung | § 75 Abs 4 Satz 3 | Abweichung, Befund 5 |
| Seelsorge | teilnahmeOderEmpfang | § 85 Abs 1 | stimmt |
| Seelsorge | fremderSeelsorgerZuGestatten | § 85 Abs 2 Satz 1 | stimmt |
| Seelsorge | namhaftmachung | § 85 Abs 3 Satz 1 | stimmt |
| Seelsorge | besuchDesNamhaftGemachten | § 85 Abs 3 Satz 2 | stimmt |
| Seelsorge | besuchAusserhalbDerBesuchszeiten | § 85 Abs 4 Satz 1 | stimmt |
| Seelsorge | gespraechUeberwachbar | § 85 Abs 4 Satz 2 | stimmt |
| Gesundheit | absonderungPflicht | § 66 Abs 2 Satz 1 | stimmt |
| Gesundheit | benuetzteGegenstaende | § 66 Abs 2 Satz 2 | stimmt |
| Gesundheit | raeumeEntseuchen | § 66 Abs 2 Satz 3 | stimmt |
| Gesundheit | experimentVerbot | § 67 | stimmt |
| Gesundheit | meldungUndUntersuchung | § 68 Abs 1 | stimmt |
| Gesundheit | vertretungsarztRufen | § 70 Satz 1 | stimmt |
| Gesundheit | anderenArztZuziehen | § 70 Satz 2 | stimmt |
| Gesundheit | ueberstellung | § 71 Abs 1 | Abweichung, Befund 7 |
| Gesundheit | bewachung | § 71 Abs 2 Satz 1 | stimmt |
| Gesundheit | kostenTraegtBund | § 71 Abs 2 Satz 3 | stimmt |
| Gesundheit | verfahrenNachParagraph8Und9 | § 71 Abs 3 Z 1 | Abweichung, Befund 7 |
| Gesundheit | unterbringungZulaessig | § 71 Abs 3 Z 2 | stimmt |
| Gesundheit | patientenanwaltZustaendig | § 71 Abs 3 Z 4 | stimmt |
| Gesundheit | rehabilitationInJustizanstalt | § 71a | Abweichung, Befund 7 |
| Gesundheit | meldungAnAnstaltsleiter | § 72 Abs 1 | stimmt |
| Gesundheit | verstaendigungDurchAnstaltsleiter | § 72 Abs 2 Satz 1 | stimmt |
| Gesundheit | Person.rang | § 72 Abs 2 Satz 2 | stimmt |
| Gesundheit | Person.kommtInBetracht | § 72 Abs 2 Satz 2 | stimmt |
| Gesundheit | zuVerstaendigen | § 72 Abs 2 Satz 2 | stimmt |
| Gesundheit | weitereVerstaendigen | § 72 Abs 2 Satz 4 | stimmt |
| Gesundheit | zahnbehandlungZuGewaehren | § 73 Abs 1 Satz 1 | stimmt |
| Gesundheit | einfacheForm | § 73 Abs 1 Satz 2 | stimmt |
| Gesundheit | zahnersatzKosten | § 73 Abs 2 | stimmt |
| Gesundheit | uebergangAufDenBund | § 73a | stimmt |
| Zwangsbehandlung | entwoehnungsbehandlung | § 68a Abs 1 | stimmt |
| Zwangsbehandlung | zwangsweiseBehandlung | § 69 Abs 1 Satz 1 | stimmt |
| Zwangsbehandlung | genehmigungVorher | § 69 Abs 1 Satz 3 | stimmt |
| Zwangsbehandlung | anordnungOhneGenehmigungZulaessig | § 69 Abs 1 Satz 3 | stimmt |
| Zwangsbehandlung | aerztlicheBeobachtung | § 69 Abs 2 Satz 1 | stimmt |
| Zwangsbehandlung | zwangsernaehrung | § 69 Abs 2 Satz 2 | stimmt |
| SchwangerschaftUndKind | betreuungWieKranke | § 74 Abs 1 Satz 1 | stimmt |
| SchwangerschaftUndKind | entbindungInOeffentlicherKrankenanstalt | § 74 Abs 1 Satz 2 | stimmt |
| SchwangerschaftUndKind | arbeitsverbotVorEntbindung | § 74 Abs 1 Satz 3 | stimmt |
| SchwangerschaftUndKind | schutzfristNachEntbindungWochen | § 74 Abs 1 Satz 3 | stimmt |
| SchwangerschaftUndKind | kindBeiSichBehalten | § 74 Abs 2 Satz 1 | stimmt |
| SchwangerschaftUndKind | strafrestHoechstensEinJahr | § 74 Abs 2 Satz 3 | stimmt |
| SchwangerschaftUndKind | gestattungBisDrei | § 74 Abs 2 Satz 3 | stimmt |
| SchwangerschaftUndKind | jugendhilfeGelegenheit | § 74 Abs 2 Satz 2 | Abweichung, Befund 4, 6 |
| SchwangerschaftUndKind | unterhaltDurchAnstaltAufKostenDesBundes | § 74 Abs 3 | stimmt |
| Unfallfuersorge | arbeitsunfall | § 76 Abs 2 | stimmt |
| Unfallfuersorge | unfallfuersorgeUnfall | § 76 Abs 1 | stimmt |
| Unfallfuersorge | unfallfuersorgeKrankheit | § 76 Abs 4 | stimmt |
| Unfallfuersorge | unfallfuersorgeUmfasst | § 77 Abs 1 | stimmt |
| Unfallfuersorge | tagUndFamiliengeld | § 77 Abs 2 | stimmt |
| Unfallfuersorge | fortsetzungNachEntlassung | § 77 Abs 4 Satz 1 | stimmt |
| Unfallfuersorge | ersatzAnDieKasse | § 78 Abs 1 | stimmt |
| Unfallfuersorge | ersatzanspruchRechtzeitig | § 78 Abs 2 | stimmt |
| Unfallfuersorge | uebergang | § 83 Abs 1 | stimmt |
| Unfallfuersorge | rueckersatzNachAmtshaftung | § 83 Abs 2 | stimmt |
| Unfallfuersorge | zustaendig | § 84 Abs 1 | stimmt |
| Unfallrente | anspruchAufRente | § 79 Abs 1 Satz 1 | stimmt |
| Unfallrente | renteGebuehrtWeiter | § 79 Abs 1 Satz 2 | stimmt |
| Unfallrente | jahresrenteBeiAnspruch | § 79 Abs 2 | stimmt |
| Unfallrente | anzeigeRechtzeitig | § 80 Abs 2 | stimmt |
| Unfallrente | betragNachParagraph181 | § 181 Abs 2 | stimmt |
| Unfallrente | bemessungsgrundlage | § 81 | stimmt |
| Unfallrente | anpassung | § 82 Satz 1 | stimmt |
| Briefverkehr | verkehrErlaubt | § 86 Abs 1 Satz 1 | Abweichung, Befund 4 |
| Briefverkehr | zuUntersagen | § 86 Abs 2 Satz 1 | Abweichung, Befund 4 |
| Briefverkehr | briefrechtOhneBeschraenkung | § 87 Abs 1 Satz 1 | stimmt |
| Briefverkehr | aushaendigungDurch | § 87 Abs 1 Satz 2 | stimmt |
| Briefverkehr | ohneVerzugAuszuhaendigen | § 87 Abs 1 Satz 3 | stimmt |
| Briefverkehr | umfangsbeschraenkung | § 87 Abs 2 | stimmt |
| Briefverkehr | spracheZulaessig | § 87 Abs 3 Satz 1 | Abweichung, Befund 7 |
| Briefverkehr | fremdspracheZulaessig | § 87 Abs 3 Satz 3 | stimmt |
| Briefverkehr | briefNachEinerWoche | § 87 Abs 4 | stimmt |
| Briefverkehr | schreibenErlaubt | § 89 Abs 1 | stimmt |
| Briefverkehr | briefpapierZurVerfuegungStellen | § 89 Abs 2 | stimmt |
| Briefverkehr | schreibzeugZurVerfuegungStellen | § 89 Abs 2 | stimmt |
| Briefverkehr | hilfeBeimSchreiben | § 89 Abs 3 | stimmt |
| Briefverkehr | gruppe | § 90b Abs 4 | Abweichung, Befund 4 |
| Briefverkehr | verschlossenAbsenden | § 90b Abs 1 | stimmt |
| Briefverkehr | nachParagraph90b | § 90b | stimmt |
| Briefverkehr | oeffnen | § 90b Abs 2 | stimmt |
| Briefverkehr | lesen | § 90b Abs 3 | stimmt |
| Briefverkehr | nachLesenZurueckhalten | § 90b Abs 3 | stimmt |
| Briefverkehr | ueberwachenZulaessig | § 90 Abs 1 Satz 1 | stimmt |
| Briefverkehr | lesenNachParagraph90 | § 90 Abs 1 Satz 2 | Abweichung, Befund 9 |
| Briefverkehr | inhaltGeheimZuHalten | § 90 Abs 2 Satz 1 | stimmt |
| Briefverkehr | uebersetzungVeranlassen | § 90 Abs 2 Satz 2 | stimmt |
| Briefverkehr | zurueckhalten | § 90a Abs 1 | stimmt |
| Briefverkehr | mitteilungAnGefangenen | § 90a Abs 2 Satz 1 | stimmt |
| Briefverkehr | mitteilungAnDieStelle | § 90a Abs 2 Satz 1 | stimmt |
| Briefverkehr | mitteilungDarfUnterbleiben | § 90a Abs 2 Satz 2 | stimmt |
| Briefverkehr | einwandfreieTeileAushaendigen | § 90a Abs 2 Satz 3 | stimmt |
| Briefverkehr | beiEntlassungAushaendigen | § 90a Abs 3 | stimmt |
| Briefverkehr | absendenNurBeiEntrichteterGebuehr | § 92 Abs 1 | Abweichung, Befund 7 |
| Briefverkehr | annahmeGebuehrenpflichtigerSendung | § 92 Abs 2 | stimmt |
| Briefverkehr | bundTraegtPostgebuehren | § 92 Abs 3 Satz 2 | stimmt |
| PaketeUndBesuche | paketInGegenwartOeffnen | § 91 Abs 1 Satz 1 | stimmt |
| PaketeUndBesuche | paketinhalt | § 91 Abs 1 Satz 2 | stimmt |
| PaketeUndBesuche | nahrungPerPaketZulaessig | § 91 Abs 2 Satz 1 | stimmt |
| PaketeUndBesuche | eigengeldFuerNahrung | § 91 Abs 2 Satz 2 | stimmt |
| PaketeUndBesuche | nachParagraph41Behandeln | § 91 Abs 5 | stimmt |
| PaketeUndBesuche | mindestbesuchsdauerMinuten | § 93 Abs 1 Satz 2 | stimmt |
| PaketeUndBesuche | verwehrenZulaessig | § 93 Abs 1 Satz 2 | stimmt |
| PaketeUndBesuche | angemessenVerlaengern | § 93 Abs 1 Satz 3 | stimmt |
| PaketeUndBesuche | besuchNachAbs2 | § 93 Abs 2 Satz 1 | stimmt |
| PaketeUndBesuche | ueberwachungsverzicht | § 93 Abs 2 Satz 2 | stimmt |
| PaketeUndBesuche | besucherZulassen | § 93 Abs 3 Satz 1 | stimmt |
| PaketeUndBesuche | mehrBesucherAlsDerSollwert | § 93 Abs 3 Satz 2 | stimmt |
| PaketeUndBesuche | besuchAusserhalbDerZeiten | § 94 Abs 1 Satz 1 | stimmt |
| PaketeUndBesuche | besuchszeitenAusreichend | § 94 Abs 1 Satz 2 | stimmt |
| PaketeUndBesuche | besuchsortZulaessig | § 94 Abs 1 Satz 3 | stimmt |
| PaketeUndBesuche | lockerungBewilligbar | § 94 Abs 1 Satz 4 | stimmt |
| PaketeUndBesuche | besuchImKrankenraum | § 94 Abs 1 Satz 5 | Abweichung, Befund 2 |
| PaketeUndBesuche | ausweispflicht | § 94 Abs 2 | Abweichung, Befund 7 |
| PaketeUndBesuche | verhaltenZulaessig | § 94 Abs 3 Satz 1 | stimmt |
| PaketeUndBesuche | uebergabeVerboten | § 94 Abs 3 Satz 2 | Abweichung, Befund 13 |
| PaketeUndBesuche | gespraechInDeutsch | § 94 Abs 4 | stimmt |

## Zusatzfragen
1. **Übergangsrecht:** Die Zeilen der Tabelle zu § 181 Abs 4, 11, 14, 16, 19, 27, 29 und 34 stimmen mit dem Text überein; die alten Fassungen der §§ 69, 78, 80, 84 unterscheiden sich nur in der Ministeriumsbezeichnung, die alten §§ 74, 75, 86, 90b stützen die Weichen. Es fehlt 1.1.2020 (Befund 18). Nicht jede Funktion hat eine Untergrenze (Befund 4).
2. **§§ 64 bis 65a, 75:** Rundfunk und eigene Geräte regelt das Paket nicht. § 65 ist Pflicht der Anstalt (vierteljährlich), § 65a Programmsatz, § 75 Auftrag zur Anleitung, Unterstützung auf Ansuchen (Recht), Datenübermittlung Befugnis (Befund 5). Kosten nach § 64 trägt der Gefangene (Befund 1).
3. **§ 85:** Recht; Ausschluss nur von gemeinsamen Veranstaltungen, durch den Anstaltsleiter nach Anhören des Seelsorgers, richtig. Fremder Seelsorger: Entscheidung des Anstaltsleiters bei ernstlichem Verlangen. Gespräch nicht überwacht. Der Verweis auf §§ 94, 95 ist nicht gerechnet (offen ausgewiesen).
4. **§§ 66 bis 68, 70 bis 73a:** Wortlaut stimmt; Rangfolge in § 72 (Inland, ältester) richtig. Schlüsselmängel Befund 7.
5. **§§ 68a, 69:** lit a, lit b, Abs 2 und alle Voraussetzungen der Zwangsbehandlung stimmen; die Genehmigung nach Abs 2 ist ehrlich offen.
6. **§ 74:** zweiter Geburtstag, Verlängerung, Nachteil, Kosten richtig; Geburtstags-Lesart nach VwGH 95/08/0240 dokumentiert. Handrechnung: Geburt 10.3.2027, Strafrest ab zweitem Geburtstag genau ein Jahr ist erfasst. Befunde 3, 6, 12.
7. **§§ 76 bis 84:** Beträge zu § 181 Abs 2 ASVG (2025: 16 609,20 / 8 303,97; 2026: 17 057,65 / 8 528,18) und 1,5-fache Spannen nachgerechnet, richtig. § 82 passt zu § 108g Abs 1 ASVG; die Ausnahmen des Abs 5 sind nicht modelliert. Ruhen, Beginn, Hinterbliebene nur über ASVG-Verweise (ausgewiesen). Keine Abweichung zu `ASVG.Versehrtenrente`.
8. **§§ 86 bis 92:** § 90b: Lesen ausgehender Behördenpost wird ‚nicht geregelt‘ ausgewiesen und in den Spannungen erklärt. Dagegen spricht, dass schon das Öffnen nur wegen der Sendung zulässig ist und Lesen nur bei den Gründen lit b und c; ein Ausschluss ist vertretbar. Das bleibt eine Wertungsfrage, das Zusammenspiel mit § 90 ist Befund 9.
9. **§§ 91, 93, 94:** 30/60 Minuten, Soll von drei Besuchern, unter 14 nur mit Erwachsenen richtig. Befunde 2, 7, 13. Ob `besuchAusserhalbDerZeiten` die Besuche nach § 96 Abs 1 erfassen müsste, ist unsicher und nicht als Befund gezählt.
10. **Rücklage:** Nein, nicht dieselbe Antwort (Befund 8). Die Lesart selbst wird durch VfGH B104/76 gestützt.
11. **Fragen:** Briefe: Sätze zu Stichprobe und Anwaltspost stimmen (§ 90 Abs 1, § 90b Abs 3), praktischer Weg fehlt (16). Baby: Befund 3, sonst richtig. Unfallrente: Voraussetzungen richtig, Befunde 10 und 17. Ton respektvoll und kurz.
12. **Nicht modelliert:** Gründe tragen außer bei § 65a (14). Mehrere Funktionen geben nur ihre Eingabe zurück (`experimentVerbot`, `hilfeBeimSchreiben`, `uebersetzungVeranlassen`, `unfallfuersorgeUmfasst`, `aerztlicheBeobachtung`, `zahnbehandlungZuGewaehren`, `paketInGegenwartOeffnen`, `nachParagraph41Behandeln`, `unterstuetzungMitRatUndTat` u. a.); trivial, aber ehrlich. Ungelesene Treffer und VwGH zu §§ 78, 81 (0 Treffer) nachgeholt: Kein Fund ändert ein Ergebnis (8Bs129/25v betrifft Strafaufschub, 6Ob516/92 eine ältere Fassung des § 74 Abs 3, 10ObS62/16i und 1Ob99/08b vereinbar).
13. **Ergebnistypen:** Befunde 1, 2, 4, 6, 12, 13. ‚im allgemeinen‘ (§§ 89 Abs 1, 90 Abs 1) wird zu ‚ausgeschlossen‘, ohne als Lesart ausgewiesen zu sein (Anmerkung). `unterbringungZulaessig` nimmt nur Bool-Sachverhalte.
14. **Schlüssel:** Befund 7.
15. **Rechtsprechung:** siehe unten.
16. **Widersprüche:** nur Befund 8 (und 9 im Paket selbst). Der Diff fügt neben Fragen, Seite und Stand nur Dateien hinzu; kein veröffentlichtes Ergebnis geändert.
17. **Werkzeuge:** siehe unten. Grenztest: Befund 11. Spannungen tragen ‚Wortlautfragen‘ wie die übrigen Module.

## Rechtsprechung (Einordnung gegen den Text des Rechtssatzes)
| Entscheidung | Ergebnis |
|---|---|
| VwGH 2000/20/0035, 97/20/0396, 97/20/0633, 85/01/0243, 1963/75, 2006/06/0298 | passt |
| VwGH 2005/06/0031, 2003/20/0004, 2005/06/0044, 83/01/0058, 2010/06/0128, 2009/06/0256 | passt |
| VwGH 97/20/0173, 2005/06/0042, 97/20/0597, 1186/69, 95/20/0542, 97/20/0742 | passt |
| VwGH 97/20/0811, 97/20/0600, 97/20/0809, 2005/06/0030, 99/20/0182, 2005/06/0034 | passt |
| VwGH 96/20/0726, 98/20/0176, 2009/06/0132, 95/20/0538, 85/01/0028, 92/01/0344, 2005/06/0043 | passt |
| VwGH 98/20/0209 | passt nicht (Befund 15) |
| VfGH B1487/98, B15/99, B104/76 (Volltext), B867/96, G134/93 | passt |
| VfGH B258/71, B150/71, B49/70, B450/70, B374/99, V72/98, V43/98, V144/97 | passt |
| OGH RS0061040, RS0110008, RS0088389, RS0126136; OLG Wien RW0000234 (19Bs472/97) | passt |
| OGH RS0135213 | passt, leicht verallgemeinert |

## Werkzeuge
* `tools/stellen.py --streng` (neun Module): 92/92 Absätze, 185/185 Sätze zugeordnet, 0 Fehler, 0 Warnungen.
* `tools/hinweise.py`: 0 Fehler, 0 Hinweise.
* `verify/zitate_gate.py`: keine Fehlzitate in den neuen Dateien und in Fragen/Strafvollzug (Bestandstreffer anderswo).
* `verify/kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets.
* Doppelte Sätze und Spannungs-Namen: keine Meldung.
* Mutation: nicht ausgeführt (Vorgabe).

## Satz für Satz
Gelesen: §§ 64 bis 94 vollständig, dazu §§ 31, 41, 53, 54, 54a, 95, 96, 96a, 180a bis 182. Ergebnis je Bestimmung in der Tabelle ‚Wortvergleich‘; ohne Befund: §§ 65, 66, 67, 68, 68a, 69, 70, 72, 73, 73a, 76, 77, 81, 82, 83, 84, 85, 89, 90a.

## Eigene Mutanten
Keine (Vorgabe des Auftrags).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
* Build, Beweise und Tests liefen nicht; Mutationszahlen des Paketberichts nicht nachgeprüft.
* Alte Normfassungen nur dort gelesen, wo eine Weiche davon abhängt.

## Erledigung

Alle 18 Befunde wurden am Normtext (RIS, Abruf 23. Dezember 2026) und, wo nötig, an der Entscheidung geprüft; alle tragen.

1. § 64 Abs 1: Der Kostenträger ist Ergebnis (`Beschaffung.anstaltAufKostenDesGefangenen`), keine Voraussetzung mehr.
2. § 94 Abs 1 Satz 5: Anhörung als eigener Schritt (`anstaltsarztVorherHoeren`); ohne sie bleibt die Gestattungspflicht ‚offen‘ statt ‚ausgeschlossen‘.
3. Frage ‚Kind in der Haft‘: Antwort für Mütter, ein Satz für Väter, Beispiel dazu.
4. Stichtage über `Geltung.fassung`: §§ 86, 90b Abs 4 und 74 Abs 2 Satz 2 ab 1. 1. 1994, davor `none`. Parlament, Rat, Gerichtshof und internationale Gerichte ab 1. 10. 2002 (§ 181 Abs 11). Zusätzlich gefunden: Die Europäische Kommission stand schon vorher in Z 2 (`NOR12037121`), daher eigener Konstruktor `europaeischeKommission`. Die Modulköpfe sagen, ab wann die Regeln ohne Stichtag gelten.
5. § 75 Abs 4 Satz 3: Zweck (Unterkunft und Arbeit) ist Voraussetzung.
6. § 74 Abs 2 Satz 2: Kind bei der Mutter ist Eingabe; ohne Kind ‚nicht geregelt‘ (Lesart).
7. Je Schlüssel gerechnet (`krankenanstaltMussAufnehmen`, `unterbringungsgesetzGilt`, `rehabilitationUeberstellung`, `formErfuellt`, `postgebuehrenTraeger`, `gespraechZulaessig` mit allen Merkmalen) oder als `@nicht-modelliert` geführt (§ 94 Abs 2 Satz 2).
8. `darfAusgeben` (Paket 2) beantwortet die gesetzlich genannten Fälle (Eigengeld ja, Rücklage nein); `darfGelderVerwenden` ruft sie auf. Veröffentlichtes Ergebnis geändert: Zeile in CORRECTIONS.md.
9. `lesenNachParagraph90` nimmt die Gruppe und gibt dieselbe Antwort wie `lesen` (Sätze `stvgLesenEineAntwort`, `stvgLesenEinheitlich`, `stvgLesenBehoerdenpost`). Ausgehende Behördenpost: beide Lesarten, ‚offen‘, wo sie sich trennen.
10. Die Frage zur Unfallrente rechnet den Anlassfall mit `unfallfuersorgeUnfall` (ja und nein).
11. Grenztest 17./18. 6. 2009 ergänzt.
12. Vor dem 1. 1. 2000 keine Antwort (`ersatzanspruchRechtzeitig`, `anzeigeRechtzeitig`, `strafrestHoechstensEinJahr`; in `gestattungBisDrei` dann ‚offen‘).
13. `uebergabeZulaessig`: Verbot gilt für die Handlung, andere Handlungen ‚nicht geregelt‘.
14. Begründung zu § 65a berichtigt.
15. VwGH 98/20/0209: erster Rechtssatz zu § 94 Abs 1 Satz 4, zweiter zum Paketausschluss.
16. Frage ‚Briefe‘: praktischer Weg (verschlossen mit richtigem Absender, Post öffentlicher Stellen).
17. Frage ‚Unfallrente‘: Bescheid des Justizministeriums, dann Klage beim Arbeits- und Sozialgericht (§ 84 Abs 2; vgl. OGH 10ObS62/16i).
18. Übergangstabelle um 1. 1. 2020 (BGBl I 100/2018) ergänzt.

**Zusatzfragen:** 9: § 96 Abs 1 nennt nur die Zeitabstände des § 93 Abs 1 und die Amtsstunden, nicht die Besuchszeiten; als Wortlautfrage mit Verweis auf Paket 4 vermerkt, `besuchAusserhalbDerZeiten` unverändert. 12: Die neun bloßen Durchreich-Funktionen (`experimentVerbot`, `hilfeBeimSchreiben`, `uebersetzungVeranlassen`, `unfallfuersorgeUmfasst`, `aerztlicheBeobachtung`, `zahnbehandlungZuGewaehren`, `paketInGegenwartOeffnen`, `nachParagraph41Behandeln`, `unterstuetzungMitRatUndTat`) sind gestrichen und als `@nicht-modelliert` geführt. 13: ‚im allgemeinen‘ steht als Lesart im Kopf von `Briefverkehr`.

**Mutation:** Nachlauf nach dem Review (`tools/mutiere.py -j 1`, nur die geänderten und neuen Definitionen, einschließlich `darfAusgeben`): 167 Mutanten, 142 gültig, 133 getötet, 9 überlebt. Alle neun ändern das Verhalten nicht: sieben vertauschen Operanden von ‚und‘ oder ‚oder‘, zwei tauschen die wertgleichen Stände der §§ 86 und 90b.

**Offen:** die RIS-Schreibfehler des Reviews (nur genannt); § 96 Abs 1 gegen die Besuchszeiten (Paket 4).

## Gate

Volles Gate am 23. Dezember 2026 auf `58ed2caf`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
