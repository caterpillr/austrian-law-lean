# Review AktG Paket 8a (§§ 234a bis 254, Commit 487e170c8)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Nur gelesen, nachgerechnet und die Python-Werkzeuge laufen gelassen. Kein Build, keine Mutation, kein Gate, keine eigenen Mutanten, nichts im Worktree geändert.

## Urteil

**nicht reif.** Zahl je Klasse: Klasse 1: 4, Klasse 2: 7, Klasse 3: 2, Klasse 4: 4.

## Befunde

1. **Klasse 1, § 234b Abs 3 Satz 2** (`10002070/p234b/abs3/satz2`), `AktG/VerschmelzungGmbH234a.lean:248`. `annahmefrist234b` rechnet für jedes Datum ab dem Vollzugstag. § 10 Abs 1 UGB in der Fassung bis 30. November 2022 (`NOR40069782`) stellte auf die Bekanntmachung in der Ediktsdatei ab („Mit dem im § 89j Abs. 1 letzter Satz GOG genannten Zeitpunkt gilt die Bekanntmachung als vorgenommen“). Gegenprobe mit OGH 6 Ob 83/13v (Volltext): Eintragung 5. 7. 2012, bekannt gemacht 20. 7. 2012, Annahme zugegangen 7. 9. 2012, laut OGH noch innerhalb der Frist; das Modell rechnet Ende 5. 9. 2012 und gäbe `.nein`. Richtig: für Eintragungen vor dem 1. Dezember 2022 den Tag der Bekanntmachung als Eingabe verlangen (wie `sicherheit96` in Paket 7b die Veröffentlichung), Annahme (2) im Kopf und den Befund-Satz berichtigen, Test mit diesen Daten. Dieselbe Annahme steht in Paket 7b (§ 225e Abs 2, `Ueberpruefung225c`), dort mitprüfen.
2. **Klasse 1, § 244 Abs 4 mit § 234b Abs 4** (`p244/abs4`), `Fragen/Gesellschaften.lean:367`, `AktG/UmwandlungGmbH239.lean:284`. Die Antwort sagt ‚Ein Ausschluss im Vertrag der GmbH kann das ändern‘, `anspruch244 … .ausgeschlossen` ergibt `ausgeschlossen`. § 234b Abs 4 Satz 1 spricht vom Gesellschaftsvertrag einer GmbH, Satz 2 verlangt für die Änderung die Zustimmung „alle[r] Gesellschafter“; hier ist aber eine AG umzuwandeln, und der GmbH-Vertrag entsteht erst mit dem Mehrheitsbeschluss. § 262 Abs 13 Satz 3 nennt die Ausschlussklausel nur zu „§ 234b Abs. 4, § 253“, nicht zu § 244. Nichts Gelesenes trägt, dass die Mehrheit einem Widersprechenden den Anspruch über den neuen Vertrag nehmen kann. Richtig: den Satz aus der Antwort streichen; `anspruch244` bei Ausschluss oder Einschränkung `offen` (Lesart benennen) statt `ausgeschlossen`.
3. **Klasse 1 (Bau), Schnittstelle zu Paket 7b**, `AktG/UmwandlungGmbH239.lean:366`. `sicherheit243_ohne_gefaehrdung` ruft `GmbHG.Verschmelzung96.sicherheit96` mit der alten Signatur auf; 7b fügt `veroeffentlichung : Option KalenderTag` nach der Eintragung ein. Nach dem Zusammenführen baut das Modul nicht. Richtig: `none` ergänzen (Ergebnis bleibt `ausgeschlossen`), nach dem Merge von 7b. Einzige betroffene Stelle in 8a. `Fragen/Gesellschaften` ändern 7a, 7b und 8a alle (Konflikt möglich).
4. **Klasse 1, § 254 Abs 6 Satz 1** (`p254/abs6/satz1`), `AktG/Zweigniederlassung254.lean:131`. `anmeldepflichtAbs6_254 _ .nein false = some .nein`: Aus der Aufzählung wird geschlossen, sonst sei nichts anzumelden (Umkehrschluss ohne ‚nur‘). § 107 Abs 6 GmbHG (`anmeldepflicht107Abs6`) ergibt für ein anderes Ereignis ‚nicht geregelt‘. Richtig: `Ausgang` wie dort, sonst `nichtGeregelt`.
5. **Klasse 2, § 254 Abs 7 Satz 1** (`p254/abs7/satz1`), `AktG/Zweigniederlassung254.lean:151`. Gleicher Wortlaut („ausgenommen die Anmeldung gemäß Abs. 1“), verschieden gerechnet: Vertreter bei der Anmeldung nach Abs 1 hier `nichtGeregelt`, in `anmeldebefugt107` `ausgeschlossen`. Richtig: angleichen (`ausgeschlossen`), Gleichheitssatz wie `bestellpflicht254_wie_107`.
6. **Klasse 2, § 245 Abs 2 Satz 1** (`p245/abs2/satz1`), `AktG/UmwandlungAG245.lean:109`. Gerechnet wird nur die Stimmenmehrheit; die notarielle Beurkundung nach § 49 GmbHG (vorhanden: `formBeschluss49`) und die Zustimmungen nach § 50 Abs 4 GmbHG (`zustimmung50`) fehlen. Der Doc-Text behauptet ‚mit dem vertraglich geforderten weiteren Erfordernis‘, die Funktion hat dafür keinen Parameter und übergibt `none`. Richtig: ergänzen (oder ausdrücklich als nicht gerechnet benennen) und den Doc-Text berichtigen.
7. **Klasse 2, § 245 Abs 2 Satz 2** (`p245/abs2/satz2`), `AktG/UmwandlungAG245.lean:115`. Von § 99 GmbHG fehlen Abs 4 (vorher freie Anteile, nachher Übertragung beschränkt: Zustimmung aller; bei vinkulierten Namensaktien klar übertragbar) und Abs 6 (Zustimmung außerhalb der Versammlung, beglaubigt, drei Monate: eine Form und eine Frist). Abs 6 nennt auch der Paketbericht nicht. Richtig: beide rechnen, Abs 3 und 5 als Wortlautfrage mit `offen`.
8. **Klasse 2, § 234a Abs 2 Satz 1** (`p234a/abs2/satz1`), `AktG/VerschmelzungGmbH234a.lean:116`. „… und § 240 sinngemäß“ ist nicht gerechnet, der Schlüssel gilt trotzdem als umgesetzt; praktisch wichtig ist § 240 Abs 3 (börsenotierte AG: Angebotsunterlage vor der Anmeldung). Der Kopf verweist auf das Umwandlungsmodul, keine Funktion stellt die Verbindung her. Richtig: eine Funktion, die `angebotsunterlage240` für die Verschmelzung anwendet, mit Satz.
9. **Klasse 2, zeitliches Regime**, `AktG/VerschmelzungGmbH234a.lean:248/258/266/272`, `AktG/UmwandlungAG245.lean:217`. `annahmefrist234b`, `annahmeRechtzeitig234b`, `zahlungFaellig234b`, `verjaehrungEnde234b` und `inNachgruendungsfrist247` antworten für jedes Datum, auch vor § 262 Abs 13 bzw. vor August 2009; die Köpfe sagen ‚sonst keine Antwort (`none`)‘. Richtig: Datumsgrenze einbauen oder die Aussage einschränken.
10. **Klasse 2, `@nicht-modelliert` mit Gehalt.** `p249/t1`: zwei Pflichtinhalte der Veröffentlichung, gleich gebaut wie die gerechneten Listen fehlender Angaben. `p236/abs5`: Bescheid ist einzureichen, eine Beilage wie `bilanzBeigefuegt240`. `p244/abs3/satz2`: Vorlage des Prüfungsberichts (bei Abs 2 rechnet `bericht244` die Vorlage, beim Gegenstück `pruefberichtUebersandt253` die Übersendung). `p254/abs5/satz1`: ‚Aufzählung durch Verweis‘ übergeht die Ausnahme ‚ohne Angaben über die Aufsichtsratsmitglieder‘. `p253/t1/satz2`: Bericht und Prüfung für die GmbH-Umwandlung werden nirgends angewendet; die Begründung ‚gerechnet in den Modulen zu § 244‘ trägt nur, wenn ein Satz oder eine Funktion das verbindet (Generalversammlung statt Hauptversammlung). Außerdem tragen `p253/t1/satz2` und `p235/abs2/satz2` zugleich `@key` und `@nicht-modelliert`.
11. **Klasse 3, die zwei Fragen**, `Fragen/Gesellschaften.lean:367/375`. Die Sätze tragen nicht alles, was die Antworten sagen: zwei Monate ab Bekanntmachung (kein Aufruf von `annahmefrist234b`), ‚bis zu Ihrer Forderung … bleiben‘ (kein Fall `durchgehend = false`), ‚Beschränkung … wirkt nicht gegenüber Dritten‘ (kein `beschraenkung254`). Richtig: je eine Konjunktion ergänzen.
12. **Klasse 3, Kapitalmehrheit**, `AktG/Vermoegensuebertragung235.lean:222` (damit § 238 Abs 3, § 239 Abs 2). `jaKapital > vertreten` (etwa 200 von 100) ergibt `some .ja`; unmögliche Zahlen sollten `none` sein. Geerbt aus `Grundzuege.dreiViertelKapital`, daher auch eigenes Issue möglich. Kein Test.
13. **Klasse 4, Spannung**, `AktG/VerschmelzungGmbH234a.lean:52`. ‚(abweichende-auslegung)‘ ist keine Art nach AGENTS.md; die Felder **Art:**, **Wortlaut:**, **Rechtsprechung:**, **Modell:** fehlen. Richtig: Format der Regel, Art ‚Ergänzung‘ oder ‚Einschränkung‘ (hier: Einschränkung des Halteerfordernisses).
14. **Klasse 4, Antwort zur Barabfindung**: ‚Aktionär bleiben‘ passt nach der Eintragung nicht, dann ist man Gesellschafter der GmbH. Richtig: ‚Sie dürfen Ihre Anteile bis zu Ihrer Forderung nicht weggeben.‘
15. **Klasse 4, Prosa in den Köpfen**: `UmwandlungGmbH239.lean:47` nennt eine ‚Position Fortbestand‘, die `wirkung241` nicht hat; § 254 Abs 2 ist nicht ‚wortgleich‘ mit § 107 Abs 2 GmbHG (zusätzlicher Klammerausdruck zum IPR-Gesetz), nur inhaltsgleich; bei § 243 fehlt der Hinweis auf § 262 Abs 44 (nur Inkrafttreten, keine Übergangsregel). Paket 7b nimmt zu § 226 für Eintragungen vor dem 1. Dezember 2022 stets die Veröffentlichung, 8a zu § 243 bei Veröffentlichung danach `offen`: angleichen oder begründen.
16. **Klasse 4, VwGH**: ‚nicht abgefragt‘ ist nachgeholt (siehe unten); die Treffer gehören in die Köpfe von § 245/§ 250 und § 254.

## Zusatzfragen

**1. §§ 234a, 234b.** Widerspruch und Gesellschafter bis zur Geltendmachung: stimmt. Kosten (Abs 3 Satz 4): nicht gerechnet, als Betrag in `sicherheitsbetrag234b` enthalten; vertretbar. Annahme: zwei Monate, freier letzter Tag rückt (Vollzug 10. 8. 2026: 10. 10. ist Samstag, Ende 12. 10.); der Beginn ist vor dem 1. 12. 2022 falsch (Befund 1). Fälligkeit 10. 8. 2026 → 12. 10. 2026; Verjährung zwischen 10. 8. 2029 und 12. 10. 2029 offen: ehrlich. Sicherheit: stimmt. Abs 4 für andere Gesellschaften ‚nicht geregelt‘: bei `ausschlussImVertrag234b` ohne ‚nur‘ vertretbar, bei der Anwendung auf § 244 nicht (Befund 2). Abs 2 samt Ausnahmen (ein Gesellschafter, Verzicht schriftlich oder zur Niederschrift): stimmt. Abs 5 und 6 Ob 83/13v: richtig eingeordnet; der OGH sagt, die Antragslegitimation knüpfe „nicht an die Gesellschafterstellung im Zeitpunkt der Antragstellung, sondern an die Annahme“, unter ‚Anteilsinhaber‘ sei der (ehemalige) Aktionär zu verstehen. Verweisliste (§§ 225d bis 225m ohne § 225e Abs 3 zweiter Satz und § 225j Abs 2): stimmt.

**2. §§ 235, 236.** Beide Verweislisten Stück für Stück gegen den Text: jede genannte und jede ausgenommene Bestimmung stimmt. Drei Viertel der abgegebenen Stimmen, nur vergrößerbar: stimmt. Treuhänder und Anzeige vor Eintragung: stimmt. Eine Genehmigung als Eintragungsvoraussetzung sagt § 236 nicht ausdrücklich, nur die Einreichung des Bescheids (Befund 10). Wirkung Z 1, 2, 4: stimmt.

**3. §§ 237, 238.** ‚Neunter Teil‘ und §§ 235, 236 ‚nicht geregelt‘: stimmt. 6 Ob 38/18h (Volltext, GmbH-Fall) spricht unter 3.2 ausdrücklich zur AG: Zustimmung nach § 237 Abs 1 ist Wirksamkeitsvoraussetzung, gemeint ist das Verpflichtungsgeschäft, der wesentliche Teil der Aktiven genügt; für die AG sind das Ausführungen am Weg zur Analogie, keine tragende Entscheidung über eine AG. Dreiviertelmehrheit, notarielle Beurkundung: stimmt. Ohne Beschluss: Wortlaut `offen`, Rechtsprechung `ausgeschlossen`: ehrlich. § 238: 7500 von 10000 ‚nicht geregelt‘ (30000 ist nicht kleiner als 30000), 7501 `besteht`; ‚überläßt‘ und Führung für fremde Rechnung erfasst; Abs 2 ohne Zustimmung Wortlaut `offen`, RS0113709 `ausgeschlossen`: stimmt.

**4. §§ 239 bis 244.** Drei Viertel Kapital plus einfache Stimmenmehrheit (§ 121 Abs 2), weitere Satzungserfordernisse als Wertung; zusätzlich Zustimmung bei abweichendem Nennbetrag: stimmt. Festsetzungen, Anmeldung, neun Monate, § 240 Abs 3 (Börsenotierung im Inland, sechs Monate oder gefasster Beschluss), Wirkung, Aufsichtsrat: stimmt. § 243: verlangbare Forderung voll → `.keine` (inhaltlich der Ausschluss, eigener Ergebnistyp), Rest als Betrag: stimmt. § 244 Bericht und Prüfung: stimmt; Ausschlussklausel siehe Befund 2.

**5. §§ 245 bis 253.** Mehrheit § 50 Abs 1 (75 zu 25 erfüllt, 74 zu 26 nicht): stimmt, unvollständig (Befunde 6, 7). Nebenpflichten, Gründer (Zustimmende), Prüfer in jedem Fall, zwei Jahre ab Eintragung der Umwandlung, Aufsichtsrat, Bilanz, Beilagen, Anspruch nach § 253: stimmt. 14 Tage: dieselbe Funktion wie § 97 GmbHG, Aufgabe 21. 11. 2026: 4. 12. `.nein`, 5. bis 7. 12. `offen`, ab 8. 12. `.ja`: stimmt. Vorfassungen nachgeholt (Stand 31. 7. 2009): §§ 248, 249, 250, 252 wortgleich (`NOR12027493`, `12027494`, `12027495`, `12027497`, seit 1991 bzw. 1966), § 251 anders (‚in den Bekanntmachungsblättern‘ statt ‚gemäß § 18‘, `NOR12027496`); auch §§ 239, 241, 242 wortgleich (`NOR12040549`, `12027486`, `12027487`). Die Schranke 1. 8. 2009 ist damit richtig oder vorsichtiger als nötig; kein falsches Ergebnis.

**6. § 254.** Anmeldepflicht stimmt. Vertreter: Pflicht nur bei Personalstatut außerhalb EU/EWR; EU/EWR ‚können‘ → `nichtGeregelt`. Vereinigtes Königreich und Schweiz sind weder EU noch EWR, also nach dem Wortlaut Pflicht (Staatsverträge nicht geprüft). Beschränkung gegenüber Dritten: stimmt. Insolvenz und Vergleich mit § 107: Befunde 4, 5. Vorfassung 2007 weicht nur in Abs 4 Satz 2 ab (`NOR40070182`), die Schranke 2011 ist vorsichtiger als nötig.

**7. / 11. Nicht modelliert (19).** Trägt: `p234b/abs3/satz4` (knapp), `p235/abs2/satz2`, `p235/abs3/satz2` (knapp: Anmeldung beim Sitzgericht ließe sich wie § 248 Abs 1 Satz 1 rechnen), `p235/abs4/satz3`, `p236/abs2/satz3`, `p236/abs2/satz4`, `p239/abs4/satz1`, `p243/t1/satz2`, `p246/abs1`, `p246/abs3`, `p254/abs4/satz1`, `p254/abs4/satz2`, `p254/abs7/satz2`, `p254/abs8`. Trägt nicht voll: `p236/abs5`, `p244/abs3/satz2`, `p249/t1`, `p253/t1/satz2`, `p254/abs5/satz1` (Befund 10).

**8. / 12. Echo-Funktionen.** Reine Eingabe oder Liste: `verschmelzbar234a`, `ersatzorgan234a`, `ausschlussImVertrag234b`, `klagegrund234b`, `grundlage235`, `vertragBeigefuegt237`, `ueberlassung238`, `bestaetigungMoeglich246`, `vorstandAngemeldet248`, `bilanzBeigefuegt240`, `form237`. Zu streichen lohnt: `grundlage235` und `vertragBeigefuegt237` (nacktes `Bool`, anders als die übrigen Pflichten), `ersatzorgan234a`. Toter bzw. künstlicher Parameter: `umwandlung` in `prueferNoetig247`. `wirksam238 … .eins` setzt die Schwelle voraus, ohne sie zu prüfen. Kapitalmehrheit in `beschluss237/238/239` ist mit § 121 Abs 2 eine hinreichende Antwort wie in `Kapitalerhoehung149`; `mehrheit245` ist notwendige Bedingung: der Unterschied ist dokumentiert.

**9. Die zwei Fragen.** Höchstens fünf kurze Sätze, ‚Sie‘, Antwort am Anfang, keine Sätze über das Modell: erfüllt. Inhalt: Befunde 2, 11, 14. Die Vertreter-Antwort ist richtig. Schnittstellen: Verweislisten auf §§ 220 bis 233 passen zu dem, was 7a und 7b rechnen (keine widersprechende Zählung gefunden); Befund 3 zu `sicherheit96`. 7a ändert in `Verschmelzung96` nur die Zwischenbilanz (§ 97), für 8a ohne Folge. `UmwG/Umwandlung` (übertragende Umwandlung) überschneidet sich nicht.

**13. `@key`.** Nicht wirklich gerechnet: `p234a/abs2/satz1` (§ 240), `p241/t1/satz2` und `p250/t1/satz2` (nur Datumsvergleich, keine Aussage zu Stammkapital, Anteilen, Rechten Dritter), `p253/t1/satz2` (nur Übersendung), `p245/abs2/satz1` (nur Mehrheit). Sonst wird an der Stelle gerechnet.

**15. Übergang.** Vor den Fassungen `none`, ausgenommen Befund 9. § 262 Abs 13 und 16 richtig erwähnt; Abs 44 bei § 243 ergänzen.

**16. Grenztests.** Fehlen: Annahmefrist vor dem 1. 12. 2022, `jaKapital > vertreten`, `durchgehend = false` in der Frage. Jeder Modulkopf hat einen verständlichen Abschnitt ‚Befunde‘; Spannungsart siehe Befund 13.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `verschmelzbar234a` | § 234a Abs 1 | stimmt |
| `verweisung234a` | Abs 2 Satz 1, Abs 3 | § 240 fehlt (8) |
| `ersatzorgan234a` | Abs 2 Satz 2 | stimmt |
| `angabenErforderlich234b`, `drittangebotForm234b` | § 234b Abs 1 | stimmt |
| `pruefangaben234b`, `pruefungNoetig234b` | Abs 2 | stimmt |
| `anspruch234b`, `ausschlussImVertrag234b` | Abs 3 Satz 1, Abs 4 Satz 1 | stimmt |
| `ausschlussDurchAenderung234b` | Abs 4 Satz 2, § 262 Abs 13 | stimmt (Lesart benannt) |
| `annahmefrist234b`, `annahmeRechtzeitig234b` | Abs 3 Satz 2, Abs 5 Satz 4 | Fristbeginn vor 12/2022 falsch (1), ohne Datumsgrenze (9) |
| `zahlungFaellig234b`, `verjaehrungEnde234b`, `sicherheitsbetrag234b` | Abs 3 Satz 3, 5 | stimmt; ohne Datumsgrenze (9) |
| `klagegrund234b`, `antrag234b`, `verfahrensverweis234b` | Abs 5 | stimmt |
| `uebertragung235`, `verweisung235`, `wirkung235` | § 235 | stimmt |
| `grundlage235` | § 235 Abs 2 | stimmt, `Bool` |
| `uebertragung236`, `verweisung236`, `wirkung236`, `beschluss236`, `eintragbar236` | § 236 | stimmt |
| `erfasst237`, `form237`, `wirksam237`, `aufloesungsFolge237`, `vertragBeigefuegt237` | § 237 | stimmt |
| `beschluss237` | § 237 Abs 1 Satz 2 | stimmt bis auf unmögliche Zahlen (12) |
| `gewinnabfuehrung238`, `ueberlassung238`, `wirksam238`, `beschluss238` | § 238 | stimmt |
| `umwandlung239`, `beschluss239`, `fehlendeFestsetzungen239`, `nennbetragZustimmung239` | § 239 | stimmt |
| `fehlendeAnmeldung240`, `unbekannterAktionaer240`, `bilanzBeigefuegt240`, `bilanzRechtzeitig240`, `veroeffentlichungPasst240`, `angebotsunterlage240` | § 240 | stimmt |
| `wirkung241`, `aufsichtsratBleibt241`, `umtausch242` | §§ 241, 242 | stimmt |
| `sicherheit243` | § 243 | stimmt |
| `anspruch244` | § 244 Abs 1, 4 | Ausschlussklausel (2) |
| `bericht244`, `pruefungNoetig244` | § 244 Abs 2, 3 | stimmt |
| `umwandlungAG245`, `fehlendeFestsetzungen245` | § 245 Abs 1, 3 | stimmt |
| `mehrheit245` | Abs 2 Satz 1 | unvollständig, Doc-Text falsch (6) |
| `sonderrechtZustimmung245`, `zustimmungsrechtZustimmung245` | Abs 2 Satz 2 | stimmt, Satz unvollständig (7) |
| `nebenpflichtZustimmung245` | Abs 2 Satz 3 | stimmt |
| `ersterAufsichtsrat246`, `bestaetigungMoeglich246`, `bilanzRechtzeitig246` | § 246 | stimmt |
| `vorschrift247`, `gruender247`, `fehlendeBerichtsangaben247`, `prueferNoetig247`, `pruefpunkte247` | § 247 | stimmt |
| `inNachgruendungsfrist247` | § 247 Abs 4 | stimmt, ohne Datumsgrenze (9) |
| `vorstandAngemeldet248`, `fehlendeBeilagen248` | § 248 | stimmt |
| `wirkung250`, `bilanzUnverzueglich251`, `umtausch252` | §§ 250 bis 252 | stimmt |
| `anspruch253`, `pruefberichtUebersandt253`, `beschlussRechtzeitig253` | § 253 | stimmt (Bericht und Prüfung siehe 10) |
| `anmeldepflicht254`, `bestellpflicht254`, `beschraenkung254`, `zeichnung254`, `satzungBeigefuegt254`, `fehlendeVertreterangaben254`, `verweis148_254` | § 254 | stimmt |
| `anmeldepflichtAbs6_254` | Abs 6 Satz 1 | Umkehrschluss (4) |
| `anmeldebefugt254` | Abs 7 Satz 1 | weicht von § 107 ab (5) |

## Rechtsprechung: Einordnung gegen den Rechtssatztext

| Nummer | Einordnung im Modul | Ergebnis |
|---|---|---|
| RS0129030 (OGH 6 Ob 83/13v) | materiellrechtliche Frist, Zugang; Heilung des Antrags | passt; der OGH sagt zur Heilung nur, sie ‚scheint vereinbar‘ |
| RS0129031 (OGH 6 Ob 83/13v) | keine Teilannahme | passt |
| RS0103746 (OGH 1 Ob 566/95) | wesentlicher Teil genügt | passt |
| RS0132063 (OGH 6 Ob 38/18h) | Verpflichtungsgeschäft, Wirksamkeit | passt |
| RS0132064 (OGH 6 Ob 38/18h) | GmbH-Analogie, nicht gerechnet | passt |
| RS0113709 (OGH 8 Ob 327/99t) | Unwirksamkeit ohne Zustimmung, auch Verpachtung | passt |
| RS0112182, RS0112183 (OGH 6 Ob 86/99m) | GmbH-Ergebnisabführung, nicht gerechnet | passt |
| RS0049491 (OGH 6 Ob 1/86) | keine Analogiegrundlage für StruktVG | passt |
| RS0049496 (OGH 6 Ob 702/88) | Identität bleibt | passt (‚Position‘ siehe 15) |
| RS0122411 (OGH 2 Ob 105/07s) | Fortsetzung der Rechtsverhältnisse | passt |
| RS0117065 (OGH 6 Ob 164/02i) | aufgelöste AG nicht umwandelbar | passt |
| RS0049499 (OGH 3 Ob 483/57), RS0049487 (OGH 6 Ob 1/86) | Verschmelzung, nicht gerechnet | passt |
| RS0049501 (OGH 8 Ob 7/76), RS0049464 (OGH 7 Ob 703/89) | Einbringung, Nichtigkeit, nicht gerechnet | passt |
| RS0038773 (OGH 3 Ob 440/52) | Verstaatlichungsrecht, nicht gerechnet | passt |
| RS0113262, RS0124449, RS0135535, RS0122412 | als nicht einschlägig genannt | nicht geprüft |

**VwGH/VfGH** (Rechtssätze je Norm zu §§ 234b, 235, 237, 239, 245, 254): VfGH keine Treffer; VwGH keine zu §§ 234b, 235, 237, 239. Zu § 245 vier Treffer: VwGH 90/13/0027, 90/13/0028, 96/08/0291 (Identität der Gesellschaft bleibt) und 2000/16/0027 (Rechtspersönlichkeit bleibt); stützt § 250, ändert nichts. Zu § 254 Abs 2: VwGH Ra 2014/05/0002 (ständiger Vertreter entspricht inhaltlich Filialprokura mit Liegenschaftsklausel, kein Organ); ändert kein gerechnetes Ergebnis.

## Rechenprobe (von Hand)

* 234a: Vollzug 10. 8. 2026 + 2 Monate = Samstag 10. 10., Ende 12. 10.; letzte Bekanntmachung 4. 1. 2027 → 4. 2. 2027: stimmt.
* 235: Satzung 9/10, 90 von 100: 900 ≤ 900 `.ja`; 89 `.nein`: stimmt.
* 238: 4000 + 3501 von 10000: 30000 < 30004 `besteht`: stimmt.
* 239: Eintragung 4. 5. 2026, Meldefrist bis 4. 11. 2026; Forderung 1000, verlangbar 400 → 600: stimmt.
* 245: 14 Tage ab 21. 11. 2026 enden rechnerisch Samstag 5. 12., verschoben 7. 12.: stimmt.
* 254: Drittstaat ohne ausreichende Bestellung → `besteht`, dieselbe Vertretung bei Personalstatut EU/EWR → `nichtGeregelt`: stimmt.

## Werkzeuge

* `stellen.py --streng`: 108/108 Absätze, 210/210 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise.
* `zitate_gate.py`: 1512 Fehlzitate, Bestand 1581 (ohne Anstieg). `kernlogik.py`: 0 harte Verstöße, 3 Warnungen im Bestand.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* Mutation: nicht wiederholt (Auftrag); die Tabelle im Paketbericht nicht nachgeprüft.

## Satz für Satz

§§ 234a bis 254 vollständig gegen den Text gelesen. Mit Befund: 234a (8), 234b (1, 9), 236 (10), 244 (2, 10), 245 (6, 7), 247 (9), 249 (10), 253 (10), 254 (4, 5, 10). In Ordnung: 235, 237, 238 (bis auf 12), 239 (bis auf 12), 240, 241, 242, 243, 246, 248, 250, 251, 252.

RIS-Schreibfehler: § 236 Abs 2 Satz 1, fehlender Beistrich nach ‚nichts anderes ergibt‘.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build; ob die Module und Sätze durchlaufen, ist hier nicht geprüft. Befund 3 ist aus den Signaturen gelesen.
* RS0113262, RS0124449, RS0135535, RS0122412 nicht im Text; Staatsverträge zu § 254; die Mutationszahlen.
* Die Vorgabe von höchstens 15 Entscheidungsabrufen wurde überschritten (rund 30 Dokumente, meist Rechtssätze über `ris.py judikatur --text`, davon 2 Volltexte); innerhalb dieser Werkzeugläufe galt dessen eigene Pause, nicht durchgehend 3 Sekunden.

## Je Befund eine Zeile

1 (K1) Annahmefrist vor 12/2022 ab Vollzug statt Bekanntmachung. 2 (K1) Ausschlussklausel bei AG→GmbH in Antwort und `anspruch244`. 3 (K1) `sicherheit96`-Signatur aus 7b bricht den Bau. 4 (K1) § 254 Abs 6 Umkehrschluss. 5 (K2) § 254 Abs 7 anders als § 107. 6 (K2) § 245 ohne Beurkundung und § 50 Abs 4, Doc-Text falsch. 7 (K2) § 99 Abs 4 und 6 fehlen. 8 (K2) § 240 bei § 234a fehlt. 9 (K2) Datumsgrenzen fehlen. 10 (K2) `@nicht-modelliert` mit Gehalt. 11 (K3) Fragesätze tragen die Antwort nicht ganz. 12 (K3) unmögliche Kapitalzahlen ergeben `.ja`. 13 (K4) Spannungsart und Format. 14 (K4) ‚Aktionär bleiben‘. 15 (K4) Kopf-Prosa. 16 (K4) VwGH nachtragen.

## Erledigung

Alle 16 Befunde am Normtext geprüft; alle trugen. Inoffiziell, keine Rechtsauskunft.

1. Behoben in `annahmefrist234b`, `annahmeRechtzeitig234b` und, bei demselben Fehler auf main, `antragRechtzeitig225e`: Vor dem 1. Dezember 2022 ist der Tag der Bekanntmachung Eingabe (`FirmenbuchFuehrung.bekanntmachungstag10`), ohne ihn keine Antwort; der Fall 6 Ob 83/13v ist ein Satz (`annahme234b_vor2022`). Zeile in CORRECTIONS.md.
2. Satz aus der Antwort gestrichen; `anspruch244` gibt bei Ausschluss oder Einschränkung `offen`, beide Lesarten im Kopf.
3. `sicherheit96` mit `none` aufgerufen.
4. `anmeldepflichtAbs6_254` rechnet wie `anmeldepflicht107Abs6` (`Ausgang`, andere Ereignisse ‚nicht geregelt‘).
5. Der Wortlaut trägt `ausgeschlossen` (die Ausnahme steht im Text, Abs 1 nennt nur den Vorstand); `anmeldebefugt254` ruft `anmeldebefugt107` auf. Am GmbHG nichts geändert.
6. `mehrheit245` ersetzt durch `beschluss245` (`beschlossen49`: Weg, Form, Mehrheit, weitere Erfordernisse, § 50 Abs 4 und 5).
7. `vinkulierungZustimmung245` (Abs 4), `zustimmungAusserhalb245` (Abs 6), `wortlautfrage99_245` (Abs 3 und 5 `offen`).
8. `angebotsunterlage234a`.
9. Datumsgrenzen bei Annahme, Zahlung, Verjährung (§ 262 Abs 13) und `inNachgruendungsfrist247` (1. August 2009).
10. Gerechnet: `fehlendeVeroeffentlichung249`, `bescheidEingereicht236`, `pruefberichtVorgelegt244`, `eintragungsangabe254`, `bericht253` und `pruefungNoetig253`. Doppelte Einträge (`@key` und `@nicht-modelliert`) entfernt, auch bei p246/abs3 (`bilanzRechtzeitig246`).
11. Beide Fragen um die fehlenden Konjunktionen ergänzt.
12. An der Quelle nicht geändert (viele Aufrufer); `beschluss236` und `beschluss237` geben bei unmöglichen Zahlen `none`. Folgearbeit im Paketbericht.
13. Spannung im Format der Regel, Art ‚Einschränkung‘.
14. Antwort ohne ‚Aktionär bleiben‘.
15. ‚Position‘ und ‚wortgleich‘ berichtigt; § 262 Abs 44 erwähnt; `sicherheit243` rechnet wie `sicherheit96` (Eintragung vor dem 1. Dezember 2022: ab der Veröffentlichung, ohne ihren Tag keine Antwort).
16. VwGH in den Köpfen zu §§ 245/250 und § 254 (Rechtssatz 90/13/0027 selbst gelesen, zu § 254 der Inhalt nach diesem Review).

Zusatzfrage 8: `ersatzorgan234a` gestrichen (p234a/abs2/satz2 jetzt nicht modelliert); `grundlage235` und `vertragBeigefuegt237` geben eine Rechtsfolge (`Ausgang`); `prueferNoetig247` ohne den toten Parameter. Abschnitt 13: § 241 Satz 2 und § 250 Satz 2 rechnen mit `nachfolger241` und `nachfolger250`.

Geänderte Signaturen: `annahmefrist234b` und `annahmeRechtzeitig234b` (Beschluss, Bekanntmachung, Ergebnis als `Option`), `zahlungFaellig234b` und `verjaehrungEnde234b` (Beschluss, `Option`), `inNachgruendungsfrist247` (`Option Bool`), `prueferNoetig247` (nur der Tag), `anmeldepflichtAbs6_254` (Ereignis, `Ausgang`), `grundlage235`, `vertragBeigefuegt237` (`Ausgang`), `antragRechtzeitig225e` (`bekanntmachung`), `mehrheit245` → `beschluss245`, `ersatzorgan234a` entfällt.

Mutation der geänderten und neuen Definitionen (`-j 1`): § 10 UGB 9 von 9 gültigen getötet, § 225e 9/9, § 234b 20/20, §§ 235 bis 237 40/41, §§ 239 bis 244 34/35, §§ 245 bis 253 20/20, § 254 2/2. Überlebende: in `beschluss236` `≤` gegen `<` (gleichwertig: genau drei Viertel ist die gesetzliche Mehrheit); in `pruefberichtVorgelegt244` der Stichtag, mit einem Test am 1. August 2009 nachgetragen und nachgemessen (2/2). Ohne gültigen Mutanten: `prueferNoetig247`, `inNachgruendungsfrist247`, `anmeldepflichtAbs6_254`, `eintragungsangabe254` (von Sätzen abgedeckt, das Werkzeug erzeugt dort nur untypisierbare Varianten).

Offen: die Folgearbeit zu `dreiViertelKapital`; Gate und Vollbau (Auftrag).
