# Review UGB Paket 21 (§§ 885 bis 909 und Artikel), Commit 6b60aacf6

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 24. Dezember 2026. Nichts gebaut, nichts mutiert, kein Gate, keine eigenen Mutanten, im Worktree nichts geändert. Modulpfade relativ zu `AustrianLawLean/`.

**Urteil: nach kleinem Fix.** Die Befunde 1 bis 5 sind vor dem Merge zu beheben; sie sind jeweils lokal.

Zahl je Klasse: Klasse 1: 5 · Klasse 2: 10 · Klasse 3: 3 · Klasse 4: 10.

## Befunde

### Klasse 1 (falsches Recht)

1. **Frage Nachhaltigkeitsbericht, falscher Alarm** (§ 908 Abs 2a, § 243b Abs 1; `Fragen/Konzernabschluss.lean:46`). ‚Erst wenn Umsatz über 450 Millionen Euro und mehr als 1000 Arbeitnehmer zusammenkommen, greift die neue Pflicht‘ unterschlägt, dass § 243b neu (NOR40275543) nur „Große Gesellschaften nach § 221 Abs. 3 erster Satz, die Unternehmen von öffentlichem Interesse sind“ trifft (§ 267a ebenso für Mutterunternehmen). Eine nicht börsenotierte GmbH (keine Bank, keine Versicherung) mit 600 Mio. Euro und 1500 Arbeitnehmern bekäme eine Pflicht zugesprochen. Richtig: beide Schwellen als notwendig, zusätzlich große Gesellschaft von öffentlichem Interesse nennen; dazu Konzern (Gruppenwerte) und Tochter (Befreiung § 243b Abs 7). Der Satz beweist nur `regime = .neu`, nicht die Pflicht.
2. **§ 907 Abs 10 bis 15** (`p907/abs8`; `UGB/UebergangHandelsrechtsaenderung.lean:306`). `zweitesBuch 176 0` ergibt für eine 2006 errichtete KG `.neu`, obwohl Abs 14 Satz 2 das bisherige Recht anordnet und `rechtVorgang (.kommanditgesellschaftErrichtet …)` im selben Modul `.bisher` sagt; ebenso blind für §§ 136, 139, 149, 160, 178. Richtig: für diese Paragraphen kein Ergebnis (`.offen` oder ‚eigene Regel‘) oder die eigene Funktion rechnen; der Docstring-Hinweis genügt nicht.
3. **§ 902 Satz 2** (`p902/t1/satz2`; `UGB/SeerechtVerjaehrung.lean:201`). `durchsetzbarkeitGehindert` wendet § 612 auf jede Forderung an (fest `.verlustOderBeschaedigung`); der Satz `paragraph902` legt für `.andere` (etwa Hafengelder) ‚gehindert = ja‘ fest, obwohl noch nicht verjährt und § 612 nur Verlust oder Beschädigung von Gütern betrifft. Richtig: § 612 nur bei `.ladungsschaden` bzw. Nichtablieferung, sonst nur die Verjährung.
4. **§ 907 Abs 4 Z 2 Satz 2** (`UGB/UebergangHandelsrechtsaenderung.lean:158`). `rechtsformzusatzPflicht` gibt für eine OHG, die ‚OHG‘ führt, ab 2010 `.ja`, obwohl sie den Zusatz „kann … beibehalten“. Richtig: die Ausnahme als Eingabe in die Funktion.
5. **§ 906 Abs 12 Satz 1** (`UGB/UebergangStichtage906.lean:285`). Die Zeile ⟨12, 1⟩ verliert die Einschränkung auf Unternehmen, „von denen lediglich Schuldtitel … zugelassen sind“; `neufassungAnwendbar 12 1 0` sagt für eine börsenotierte AG mit Geschäftsjahr ab 2005 ‚nein‘ zu Art 4 IAS-Verordnung. Richtig: Voraussetzung als Eingabe oder die Zeile aus der allgemeinen Abfrage nehmen. (Historisch.)

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

6. **§ 906: sieben `@key` ohne Zeile** (`UGB/UebergangStichtage906.lean:501`): Abs 18 Satz 3 und 9, Abs 23 Satz 5, Abs 25 Satz 3, Abs 28 Satz 4, Abs 30 Satz 3 und 5 hängen an `antwort`, `antwort` liefert dafür `.nichtInTabelle`. Richtig: Zeilen ergänzen oder die Komplementregel rechnen (bei Abs 30 Satz 3 und 5 wirkt sie bei Altfirmenwerten noch). Auch der zweite Halbsatz von Abs 6 Satz 4 (eine statt zwei Millionen Euro bis 2006) steht weder in der Tabelle noch unter ‚Nicht modelliert‘.
7. **§ 142 bei Altgesellschaften** (`p907/abs9`; `zweitesBuch`, Abschnitt Spannungen). Das Modell gibt für § 142 bei jeder Altgesellschaft `.bisher`. RS0123945 (OGH 6Ob152/08h) sagt, soweit § 142 die Ausschließungsklage (§ 140 Abs 1 letzter Satz) ergänzt, sei die Anwendbarkeit auf Altgesellschaften »wohl durchaus folgerichtig«; OGH 6Ob78/17i beschränkt die Nichtanwendung auf den Übergang »auch ohne Vorliegen eines Ausschlussgrundes«. Richtig: Ausschlussgrund als Eingabe, sonst `.offen`; Kopf und Spannung entsprechend einschränken.
8. **§ 907 Abs 15** (`p907/abs15`; `Vorgang.gesbrHandlung`, Zeile 252): die Voraussetzung „einer unternehmerisch tätigen Gesellschaft“ fehlt. Richtig: Eingabe.
9. **§ 903 Z 1** (`p903/z1`; `UGB/SeerechtVerjaehrung.lean:84`): „jedoch kommt das Recht, Vorschuß- und Abschlagszahlungen zu verlangen, für den Beginn der Verjährung nicht in Betracht“ steht weder in `Klage.frueher` noch im Docstring noch unter ‚Nicht modelliert‘.
10. **§ 907 Abs 17 Satz 2** (`p907/abs17/satz2`; Zeile 339): `@key` ohne Rechnung; der Beginn der Beobachtungszeiträume wird nirgends bestimmt.
11. **§ 892** (`p892/t1/satz2`; `UGB/SeeversicherungAbtretungZahlung.lean:110`): Ende der bedungenen Zahlungsfrist mit `Datum.plusTage` bzw. roh aus `.bisTag`, ohne Kalender; für den letzten Tag einer Leistung rückt ein freier Tag (§ 903 ABGB) oder es ist als Lesart auszuweisen (AGENTS 3.2). Zur Zweimonatsfrist fehlt die Gegenlesart.
12. **§ 907 Abs 4 Z 5** (Zeile 211): 1. Jänner 2010 war ein Feiertag (Freitag); `gebuehren_907` legt fest, dass auch eine spätere Anmeldung (2. 1.) verspätet ist, und `anmeldungRechtzeitig` sagt das ebenso für Montag, 4. 1. Das lässt der Text offen. Richtig: Baustein mit Kalender oder `.offen`. (Historisch.)
13. **§ 900 Abs 2 Satz 3** (`UGB/SeeversicherungEndeVeraeusserung.lean:210`): `versicherungEndetMit = none` heißt zugleich ‚Satz 3 begrenzt nicht‘ und ‚Entlöschung noch nicht bekannt‘. Richtig: eigener Ergebnistyp.
14. **Umkehrschlüsse** (§ 895, § 898 Satz 1): bösgläubig ergibt `.keinRistorno`, die Neuversicherung ‚0 Cent Prämie zurück‘ (`wahlfolge898`), beides sagt der Text nicht. Richtig: ‚nicht nach dieser Stelle‘ bzw. `none`.
15. **§ 897** (`p897/t1`; `UGB/SeeversicherungRistorno.lean:125`): der Text fragt, ob die Gefahr „bereits zu laufen begonnen hat“, der Parameter heißt `gefahrLaeuft`; wer nach beendeter Reise ‚nein‘ eingibt, erhält ein Ristorno. Richtig: `gefahrHatBegonnen`, Docstring und Befund ebenso.

### Klasse 3 (schwacher Satz, Modell ohne Gehalt)

16. `elektronischesFormatAnwendbar` (`p908/abs1/satz3`; `UGB/UebergangNachhaltigkeitsbericht.lean:192`) ist die Identität; `abs1_bis_4_908` prüft nur die Eingabe zurück. Richtig: am Geschäftsjahr rechnen (erstes Geschäftsjahr der geänderten Verordnung als Eingabe).
17. `angabenAbs5` (`p908/abs5`; Zeile 246) gibt entweder `none` oder die Konstante ⟨true, true, true⟩: drei Bool ohne Unterscheidung.
18. `neufassungAnwendbar` (`UGB/UebergangStichtage906.lean:507`) antwortet bei Außerkrafttretens-Zeilen mit ‚ja‘, wenn die aufgehobene Bestimmung noch gilt (`ohne_angaben`: 26 Satz 2 am 31. 12. 2014 = ja); bei den Zeilen 14 Satz 3 und 26 Satz 3 lautet der Gegenstand ‚bisheriges Recht für frühere Sachverhalte‘, ‚ja‘ heißt aber neues Recht. Richtig: eigener Name oder Ausgang.

### Klasse 4 (Prosa, Zuordnung)

19. **Frage, unmögliches Geschäftsjahr** (`Fragen/Konzernabschluss.lean:45`, ebenso `beispiel` im Modul): ‚Geschäftsjahr 2025 (Abschlussstichtag 31. Dezember 2026)‘ wären 24 Monate. Beim Kalenderjahr 2025 (Stichtag 31. 12. 2025) befreit schon Abs 2. Richtig: Geschäftsjahr 2026. Vor Veröffentlichung zwingend.
20. § 896: der Befund sagt ‚Anfechtbarkeit‘, der Text „unverbindlich“ (`UGB/SeeversicherungRistorno.lean:42`).
21. `@key` an der falschen Funktion: `p908/abs12/satz1` (Außerkrafttreten) an `abs12NeuFuerEinreichung`, das nur das Einreichdatum prüft; `p907/abs4/z1`, `z2/satz1` an `eintragungssperre` (Pflicht ist Eingabe), `rechtsformzusatzPflicht` hat keinen.
22. Die Spannung zu § 142 ist ein fetter Absatz statt `### Titel` mit `**Art:**`, Wortlaut, Rechtsprechung, Modell; sie erscheint nicht auf der Spannungen-Seite (AGENTS 3.8).
23. Heutige Bedeutung: §§ 906 und 907 sagen im Kopf nicht, was noch wirkt. § 906 verspricht Zeilen, ‚soweit sie heute noch eine Frage beantworten können‘, führt aber Zeilen ab 1999. § 907 Abs 10: § 136 ist seit 2015 außer Kraft (§ 906 Abs 26), das steht nirgends.
24. `grenztage_verjaehrung`: ‚ein Ende am Samstag … ist Sonntag‘ (`UGB/SeerechtVerjaehrung.lean:240`).
25. `beobachtungszeitraumZaehlt`: Docstring ‚endet am `periodeEnde`‘, Parameter und Rechnung am `periodeBeginn` (Zeile 332); die Wahl des Beginns ist eine nicht genannte Lesart.
26. Rechtsprechung im Kopf: RS0127226 betrifft § 906 Abs 23 Satz 3 (den das Modell nicht rechnet), nicht das Fortdauern (das ist RW0000500); ‚bestätigt in 6Ob78/17i‘ ist zu stark, die Passage ist dort ausdrücklich nicht entscheidungstragend.
27. Frage OHG: ‚Ja‘ stimmt für den Zusatz; ohne unbeschränkt haftende natürliche Person verlangt § 19 Abs 2 zusätzlich den Hinweis in der Firma (OGH 6Ob132/07s, RS0122802). Ein Halbsatz genügt.
28. `rechtUebergang` wiederholt `rechtVorgang (.unternehmensuebergang …)`; `bezeichnungAbs3` benennt auch bei 1 Euro Umsatz einen Bericht, ohne dass es einen gibt (Voraussetzung ‚Bericht wird erstellt‘ fehlt).

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `erlassen`, `nachweislage` | § 885 | stimmt |
| `befugnis` | §§ 886, 887 Abs 1, 2 | stimmt; Randpunkt: ohne Police Zahlungsannahme ‚nicht geregelt‘, Übertragung ‚darf‘ (über Abs 1 vertretbar) |
| `zahlungspflichtAnVN` | § 887 Abs 3 | stimmt |
| `policeHerausgabe`, `vorzugCent`, `restCent` | § 888 | stimmt |
| `verantwortung` | § 889 Abs 1 | stimmt |
| `aufrechenbarCent` | § 890 | stimmt |
| `abtretbar`, `ersteUebertragung` | § 891 | stimmt |
| `vorlaeufigeZahlung`, `zeitErreicht` | § 892 Satz 1 | stimmt (zwei Monate, ohne Verschulden, Mindestbetrag, Anrechnung, nicht vor Frist) |
| `zahlungsfristEnde` | § 892 Satz 2 | Befund 11 |
| `vorschussHavereiCent`, `vorschussCent` | § 893 | stimmt (zwei Dritteile, voller Betrag, ‚sowie erforderlich‘) |
| `grundVorhanden` | §§ 894 Abs 1, 895 | stimmt bis auf Befund 14 |
| `gesetzlicheGebuehr`, `gebuehr` | § 894 Abs 2 | stimmt (halbes Prozent, halbe Prämie, ein Prozent); vereinbart gegen üblich ‚offen‘ als genannte Lesart |
| `ristorno` | §§ 894, 896, 897 | Befund 15; § 896 stimmt |
| `gebuehrBeiHerabsetzung` | § 788 Abs 3 | ausgewiesene Annahme |
| `wahlrecht898`, `wahlfolge898` | § 898 | stimmt (oder; Sicherheit vor Ausübung; ganze Prämie); Befund 14 |
| `inhaberDerRechte`, `haftetFuerPraemie` | § 899 Abs 1, 4 Satz 3, 5 | stimmt |
| `gegenueberVersicherer`, `gefahrhaftung` | § 899 Abs 2, 3 | stimmt |
| `kuendigungsEnde`, `kuendigungMoeglich` | § 899 Abs 4 | stimmt (ein Monat ab Erwerb bzw. Kenntnis) |
| `gilt899`, `versicherungEndetMit` | § 900 | stimmt; Befund 13 |
| `dauerJahre` | §§ 901, 904, 905 | stimmt (1, 2, 5 Jahre) |
| `beginnMitAblaufVon` | §§ 903, 904, 905 | stimmt (Jahr bzw. Tag je Ziffer); Befund 9 |
| `ende`, `verjaehrt` | Baustein | stimmt |
| `erfasstPersoenlich` | § 902 Satz 1 | stimmt |
| `durchsetzbarkeitGehindert` | § 902 Satz 2 | Befund 3 |
| `tabelle`, `antwort` | § 906 | Daten stimmen bis auf Befunde 5, 6 |
| `neufassungAnwendbar` | § 906 | Befund 18 |
| `gesbrFassung` | Abs 27 | stimmt |
| `disagioAktivierungUnterbleibt`, `alteKonsolidierungBeibehaltbar` | Abs 30, 35 | stimmt |
| `paragraf235Anwendbar`, `unterbrechungGleichDreijaehrig` | Abs 41, 43 | stimmt |
| `unterlagenErfasst190`, `uebermittlung281aPflicht` | Abs 57 | stimmt (Kundmachung BGBl. I Nr. 61/2026 am 29. 7. 2026 geprüft) |
| `giltAlsUnternehmer`, `alsNeueRechtsform`, `altgesellschaftUnternehmer` | § 907 Abs 1, 2 | stimmt |
| `papierrecht` | Abs 3 | stimmt |
| `rechtsformzusatzPflicht` | Abs 4 Z 1, 2 | Befund 4 |
| `darfOhgBeibehalten`, `eintragungssperre`, `gebuehren` | Abs 4 | stimmt |
| `anmeldungRechtzeitig` | Abs 4 Z 5 | Befund 12 |
| `firmeneintragung` | Abs 5 | stimmt |
| `rechtUebergang`, `rechtVorgang` | Abs 6, 7, 12, 14, 18, 19 | stimmt; Abs 15: Befund 8 |
| `rechtTod`, `rechtEinantwortung`, `rechtNachhaftung` | Abs 10, 11, 13 | stimmt (drei Monate ab 1. 10. 2006) |
| `inAbs9Liste` | Abs 9 Satz 2 | jeder Eintrag stimmt; § 141 Abs 1 ganz statt ‚erster Satz‘ durch RS0123943 gedeckt |
| `zweitesBuch` | Abs 8, 9 | Befunde 2, 7 |
| `beobachtungszeitraumZaehlt`, `erstePflichtErwerbsgesellschaft` | Abs 16, 17 | Befunde 10, 25 |
| `befreitNachGroesse` | § 908 Abs 2a | stimmt |
| `verpflichtet`, `regime`, `neueBerichtspflicht` | Abs 1, 2, 2a, 2b | stimmt |
| `elektronischesFormatAnwendbar` | Abs 1 Satz 3 | Befund 16 |
| `pruefungGiltAlsErforderlich`, `bezeichnungAbs3` | Abs 2b, 3 | stimmt; Befund 28 |
| `haftungshoechstbetragCent`, `hinreichendeSicherheitGilt` | Abs 4 | stimmt |
| `angabenAbs5`, `giltAlsBerichtDerMutter` | Abs 5, 6 | stimmt (Befund 17) |
| `inKraftAb`, `abs8Anwendbar`, `paragraf223…`, `abs9…`, `paragraf282…` | Abs 7 bis 9 | stimmt |
| `abschlusspruefergiltAlsBestellt` | Abs 10 | stimmt (19. 8. 2025 bis 19. 8. 2026) |
| `paragraf198Abs7…`, `paragraf211Neu`, `fortfuehrungErlaubt` | Abs 11 | stimmt |
| `abs12NeuFuerEinreichung`, `gebuehrenfreiAbfragbar` | Abs 12 | stimmt; Befund 21 |
| `zwangsstrafeNeu`, `zwangsstrafeInhaltZulaessig` | Abs 13 | stimmt |

## Zusatzfragen

1. **§ 908:** Abs 2a ‚oder‘ ist richtig (eine nicht überschrittene Schwelle befreit), 450 Mio. und 1000 jeweils einschließlich befreit. Abs 2: Stichtag 18. 2. 2026 befreit, 19. 2. nicht (von Hand, Kundmachung 18. 02. 2026 im BGBl. geprüft). Abweichendes Geschäftsjahr wird richtig gerechnet (1. 4. 2025 bis 31. 3. 2026 ist erfasst). Mutterunternehmen: eine einzige `Groesse`, Einzel- und Konzernfrage brauchen zwei Aufrufe (im Docstring gesagt). Abs 4 (halbe Beträge), 5 (Jahre 1 bis 3), 6 (bis 6. 1. 2030 einschließlich), 8 bis 13 stimmen. Fassung: heutiger RIS-Abruf ergibt NOR40275592, wie im Kopf.
2. **Frage Nachhaltigkeit:** ‚Sie‘-Form und Länge passen. Befunde 1 und 19. Es fehlen öffentliches Interesse, Konzern, Tochter; Banken und Versicherungen haben eigene, durch das NaBeG mitgeänderte Gesetze (BWG, VAG), das sagt die Antwort nicht.
3. **Frage OHG:** Beibehalten richtig; Sperre nach Abs 4 Z 4 ab 1. 1. 2010, für die OHG mit ‚OHG‘ nicht wegen dieses Zusatzes. Heute noch bedeutsam. Keine widersprechende Frage in `Fragen/Gesellschaften`; Widerspruch nur zu `rechtsformzusatzPflicht` (Befund 4). Befund 27.
4. **§ 907:** siehe Befunde 2, 4, 7, 8, 10, 12. 6Ob152/08h (07.08.2008) im Volltext gelesen: trägt das Ergebnis für die Kündigung in der zweigliedrigen OG ohne Ausschlussgrund (dieselbe Fallgruppe wie § 142 Abs 1 erweitert), nicht für den Fall mit Ausschlussgrund.
5. **§ 906:** Tabelle Zeile für Zeile verglichen. Datum, Anknüpfung, ‚nach/ab‘, Beginn/Ende stimmen; Ausnahmen Befunde 5, 6, 18. Der Grund ‚historisch‘ trägt für Abs 4 Satz 2, 11 Satz 3, 12 Satz 2 bis 4, 18 Satz 5, 20 Satz 2, 23 Satz 3 und 4, 29, 31, 33, 34, 35 Satz 2, 36; bei Abs 32 Satz 2 (Zuschreibungsrücklage kann noch in Bilanzen stehen) nur eingeschränkt; Abs 9 ist mit dem fehlenden Datum begründet, nicht mit Zeitablauf.
6. **Verjährung:** Fristen und Beginn stimmen, Zusammenstoß/Bergung/Ladung richtig getrennt; § 902 Satz 1 stimmt, Satz 2 Befund 3; §§ 904, 905 stimmen. Keine zweite Verjährungsrechnung in den Modulen zu Zusammenstoß, Bergung, Havarie.
7. **§§ 885 bis 893:** stimmen bis auf Befund 11.
8. **Ristorno:** ‚ganz oder zum Teil‘ über den Bruch, Gebühr richtig. `_unverbindlich` ist zulässig (der Text erklärt den Umstand für unerheblich, Satz vorhanden). Die offene Höhe des § 788 Abs 3 lässt sich nicht ohne Annahme schließen: § 788 verweist nicht auf § 894, § 895 tut es ausdrücklich. Die Lösung des Pakets ist richtig.
9. **§§ 898 bis 900:** stimmen (Wahlrecht, Frist, Gesamtschuld, Gefahr, § 900). Freier letzter Tag: über `verjaehrungsende` = `Fristfunktion.zivilrecht` (§ 903 ABGB, Art 5 EuFrÜb), als Voreinstellung im Kopf genannt; eine Entscheidung zu § 899 gibt es nicht.
10. **Rechenproben:** FremdeRechnung: Anspruch 1000, befriedigt 200, Entschädigung 5000: Vorzug 800, Rest 4200. Abtretung/Zahlung: Anzeige 10. 3. 2027, zahlbar ab 11. 5.; zwei Drittel von 1000 = 666 bis 667. Ristorno: Summe 1 000 000, Prämie 20 000: Gebühr 5000, zurück 15 000; Prämie 9999: Gebühr 4999,5. Ende/Veräußerung: Erwerb 3. 3. 2027, 3. 4. ist Samstag, Ende 5. 4. Verjährung: Auslieferung 5. 3. 2027, 5. 3. 2028 ist Sonntag, Ende 6. 3. § 906: Abs 19 Satz 2, Beginn 1. 9. 2009 nein, 1. 1. 2010 ja. § 907: KG 2006: `rechtVorgang` bisher, `zweitesBuch 176` neu (Befund 2). § 908: 600 Mio./800 bisher, 600 Mio./1001 neu.
11. **Nicht modelliert:** § 889 Abs 2, §§ 909, Artikel, § 907 Abs 4 Z 3 Satz 1, Z 6, Abs 16 Satz 3: Grund trägt (Abs 16 Satz 3 ist eine Zweifelsregel zu alten Zeiträumen). § 900 Abs 2 Satz 2: § 823 ist in `SeeversicherungDauer` modelliert, ein Hinweis dorthin wäre besser. § 908 Abs 2b Satz 2: ergäbe eine Folge (alte Prüfungsregel), vertretbar ausgelassen. § 906: Befund 6.
12. Siehe Befunde 6, 13, 14, 16, 17, 18, 28. Die toten Parameter `_art`, `_unfallSchonEingetreten`, `_unverbindlich` sind durch Unerheblichkeitssätze gedeckt.
13. **`@key`:** ohne Rechnung: Befunde 6, 10, 21; sonst wird an der Stelle gerechnet.
14. **Schnittstellen:** §§ 69 ff VersVG gelten für die Seeversicherung nicht (§ 186; OGH 6Ob590/88 vom 30.11.1989, im Text gelesen); kein Widerspruch. §§ 243b, 267a (500 Arbeitnehmer, öffentliches Interesse) und § 908 Abs 2a (1000, 450 Mio.) passen zusammen, nur die Frage lässt die erste Ebene weg. § 275: Höchstbetrag ist Eingabe. Seeversicherung Pakete 18 bis 20: keine abweichenden Beträge oder Antworten gefunden (nur Anschlussstellen gelesen).
15. §§ 885 bis 905 und § 908 sagen die heutige Bedeutung; §§ 906, 907 nicht ausreichend (Befund 23).
16. Werkzeuge unten. Grenztests sind reichlich; es fehlen die Fälle zu Befunden 2 bis 4. Jeder Modulkopf hat verständliche Befunde.

## Rechtsprechung

| Nummer | Verwendung im Modul | passt |
|---|---|---|
| RS0123943 (OGH 6Ob152/08h) | § 141 Abs 1, § 142 auf Altgesellschaften | ja für den Fall ohne Ausschlussgrund; Befund 7 |
| RS0123944 (OGH 6Ob152/08h) | § 141 Abs 1 Satz 1 nichts Neues | ja |
| RS0123945 (OGH 6Ob152/08h) | erweiterter § 142 gehört zur Reform | nur zur Hälfte, die Einschränkung fehlt |
| OGH 6Ob78/17i | Bestätigung | zu stark (Befund 26) |
| RS0122802 (OGH 6Ob132/07s) | alte Firmen weiterführen | ja |
| RS0130895 (OGH 6Ob37/16h) | Abs 28 | ja |
| RS0127226 (OGH 6Ob176/11t) | Abs 23 | ungenau (Befund 26) |
| RW0000500 (OLG Wien 4R43/11i) | Abs 23, Fortdauern | ja |
| RW0000517 (OLG Wien 4R316/11m), RW0000504 (OLG Wien 4R221/11s) | Abs 23 Auslegung | ja (nur allgemein benannt) |
| RW0001003 (OLG Wien 30R104/21s) | Abs 37 Nachlass | ja |
| RS0128744 (OGH 2Ob188/11b) | Abs 14, gutgläubiger Erwerb | ja |
| OGH 6Ob590/88 | VersVG nicht anwendbar | ja |

VwGH/VfGH nachgeholt (Rechtssätze): VwGH 2009/17/0039 (25.06.2013) zu § 906 Abs 14 (§ 350 HGB außer Kraft mit Ende 2006) und VwGH 2009/09/0211 (28.02.2012) zur Vor-OG; VfGH 0. Kein Ergebnis ändert sich.

## Werkzeuge

* `stellen --streng`: 149/149 Absätze, 293/293 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise --nur-fehler` und ohne Schalter: 0 Fehler, 0 Hinweise; zwei Rechtssatz-Zitate dort nicht prüfbar (RS0122802 und 6Ob590/88 habe ich am Text verglichen, soweit zitiert).
* `zitate_gate`: läuft durch (unter Bestand). `kernlogik`: 0 harte Verstöße, die zwei Warnungen betreffen fremde Module. `doppelte-saetze`, `spannung-namen`: ohne Ausgabe (die Spannung ohne `###` prüft letzteres nicht).
* RIS-Schreibfehler, nur genannt: § 907 Abs 9 ‚BGBl. I Nr. 1202005‘; § 906 Abs 22 ‚141 Abs. und 3‘ (dort vom RIS angemerkt).

## Satz für Satz

§§ 885, 886, 887, 888, 889, 890, 891, 893, 896: in Ordnung. § 892: 11. § 894: in Ordnung. § 895: 14. § 897: 15. § 898: 14. § 899: in Ordnung. § 900: 13. § 901: in Ordnung. § 902: 3. § 903: 9. §§ 904, 905: in Ordnung. § 906: 5, 6, 18, 23. § 907: 2, 4, 7, 8, 10, 12. § 908: 16, 17, 21, 28. § 909, Artikel: in Ordnung.

## Eigene Mutanten

Keine (Auftrag).

## Nicht geprüft

Bau, Beweise, Mutation und Webseite; die Mutationszahlen des Paketberichts; `decide`-Sätze nur stichprobenweise von Hand. VwGH-Entscheidungstexte zu §§ 906, 907. Die §§ 406 bis 408 BGB zu § 899 Abs 2.

## Erledigung

Stand 24. Dezember 2026. Alle 28 Befunde sind umgesetzt, die Lage nach dem Merge von `main` hat keine Brüche ergeben. Modulpfade relativ zu `AustrianLawLean/`.

1. Die Antwort nennt großes Unternehmen von öffentlichem Interesse, beide Schwellen, Konzern, Tochter und die eigenen Gesetze für Banken und Versicherungen; gerechnet mit `einzelberichtPflichtNeu` (§§ 243b, 221, 189a selbst gelesen).
2. `zweitesBuch` antwortet bei den Paragraphen der Abs 10 bis 13 und 15 ‚eigene Regel‘ und rechnet § 176 wie `rechtVorgang` (`zweitesBuch_nie_widerspruch`).
3. § 612 wirkt nur bei Ladungsschaden und Nichtablieferung und nur, wenn Verlust oder Beschädigung von Gütern eingegeben ist.
4. `rechtsformzusatzPflicht` kennt die Ausnahme der ‚OHG‘ (`ohg_behalten_einstimmig`).
5. Die Zeile Abs 12 Satz 1 ist aus der allgemeinen Tabelle; `iasArt4Anwendbar` verlangt die Voraussetzung.
6. Fehlende Zeilen ergänzt, Abfragen `bisherigesRechtAnwendbar` und `aufgehobenNochInGeltung`, Abs 6 Satz 4 in `hoechstbetragAndererPruefungCent`, Abs 23 Satz 5 in `paragraf283AltAnwendbar`.
7. Ausschlussgrund ist Eingabe: ohne gilt das alte Recht, mit oder unbekannt ist die Antwort offen; die Rechtsprechung ist genau zitiert.
8. Die Rechtshandlung der GesbR verlangt die unternehmerische Tätigkeit als Eingabe.
9. Neue Klage-Variante `nurVorschussOderAbschlag`: zählt nicht für den Beginn.
10. `ersterBeobachtungszeitraum` bestimmt den Beginn nach Abs 17 Satz 2.
11. Die bedungene Frist läuft über den Zivilrechtskalender; die Zweimonatsfrist ist als reiner Zeitablauf mit Gegenlesart ausgewiesen.
12. Anmeldung bis 1. 1. 2010 ‚ja‘, bis 4. 1. ‚offen‘, danach ‚nein‘.
13. Eigener Ergebnistyp `Versicherungsende`.
14. Ristorno ‚nicht nach dieser Stelle‘; bei neuer Versicherung keine Angabe zur Prämie.
15. Parameter `gefahrHatBegonnen`.
16. `elektronischesFormatAnwendbar` rechnet am Geschäftsjahr.
17. `darstellungspflichtAbs5`; Z 1 bis 3 als nicht modelliert ausgewiesen.
18. `neufassungAnwendbar` antwortet für Außerkrafttreten und altes Recht ‚andere Abfrage‘.
19. Geschäftsjahr und Stichtag passen (Kalenderjahr 2026).
20. Befundtext sagt ‚unverbindlich‘.
21. `@key` an den rechnenden Funktionen (`paragraf277Abs2NochAnzuwenden`, `rechtsformzusatzPflicht`).
22. Spannung zu § 142 in der Form von AGENTS.md; dazu eine zweite Spannung zu § 906 Abs 23 (RS0127226).
23. Köpfe von §§ 906, 907, 908 sagen, was heute wirkt, samt § 136 außer Kraft.
24. Docstring ‚Sonntag‘ berichtigt.
25. Zeitraum mit Beginn und Ende; Überlappung offen.
26. RS0127226 und 6Ob78/17i richtig eingeordnet.
27. Hinweis auf § 19 Abs 2 in der OHG-Antwort.
28. `rechtUebergang` gestrichen; `bezeichnungAbs3` verlangt, dass ein Bericht erstellt wird.

**Offen.** Ob die Größenmerkmale für den Nachhaltigkeitsbericht über zwei Jahre wirken, setzt das Modell voraus. Die Konzernpflicht nach § 267a wird nicht eigens gerechnet. Kein Gate, kein Vollbau, kein Webseiten-Build.

**Mutation** (`tools/mutiere.py`, sieben geänderte Module, `-j 1`): 1312 Mutanten in § 906, 189 in § 908, 262 in § 907, 57, 54, 43 und 56 in den Seerechtsmodulen. Überlebende, gleichwertig oder unerreichbar: Vertauschungen bei `Wertung.und` (`durchsetzbarkeitGehindert`, `vorlaeufigeZahlung`, `grundVorhanden`, `giltAlsBerichtDerMutter`, `disagioAktivierungUnterbleibt`), die Kalenderwertung ohne Wirkung im Zivilrecht (`zahlungsfristEnde`, `anmeldungRechtzeitig`), `beginnMitAblaufVon` und `gesetzlicheGebuehr` an gleichen Grenzen, `kuendigungMoeglich` und `zweitesBuch` in unerreichbaren Zweigen, `einzelberichtPflichtNeu` mit freiwilliger Anwendung (ergibt ebenfalls ‚nein‘). Die Überlebenden in `verpflichtet`, `antwort` und `neufassungAnwendbar` sind durch neue Sätze gebunden und nachgeprüft. `unverbindlich_896` hat keinen brechenden Mutanten.

