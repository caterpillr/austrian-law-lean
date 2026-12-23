# Review StVG Paket 4 (§§ 95 bis 121a), `git diff c9630237 856243daa`

Urteil: **nach kleinem Fix**. 4 Befunde der Klasse 1, 3 der Klasse 2, 3 der Klasse 3, 3 der Klasse 4.

## Befunde

1. **Klasse 1**, § 96 Abs 1 (`p96/abs1`), `AustrianLawLean/StVG/BesuchsueberwachungTelefonie.lean:118-121` und Satz bei Zeile 174: `besuchGeschuetzterStelleZurZeit` gibt außerhalb der Amtsstunden ‚ausgeschlossen‘, also auch für den Anwaltsbesuch am Abend oder Wochenende innerhalb der Besuchszeit, obwohl § 96 Abs 1 nur erweitert und § 94 Abs 1 Besuche in der Besuchszeit gestattet. Richtig wäre ‚nicht geregelt‘ (bzw. bei Besuchszeit ‚nicht ausgeschlossen‘), ‚ausgeschlossen‘ höchstens nach Prüfung beider Bestimmungen; Doc (‚nicht aus dieser Bestimmung‘) und Ergebnis widersprechen sich.
2. **Klasse 1**, § 107 Abs 2 und Abs 4 Satz 2 (`p107/abs2`), `AustrianLawLean/StVG/Ordnungswidrigkeit.lean:150-152`: „Der Versuch ist strafbar.“ gilt auch für Abs 2, die Funktion hat keinen Versuch; der vorsätzlich versuchte Schaden am Anstaltsgut ergibt ‚ausgeschlossen‘. Zu ergänzen ist der Parameter `versucht` (wirksam nur bei Vorsatz); der Satz im Modulkopf und im Paketbericht ‚das Modell rechnet den Versuch nur bei Vorsatz‘ trifft für Abs 2 nicht zu.
3. **Klasse 1**, § 102 Abs 2 Satz 7 (`p102/abs2/satz7`), `AustrianLawLean/StVG/Durchsuchung.lean:196-200`: Für den rückkehrenden Strafgefangenen ohne Verdacht sind Körperöffnungen pauschal ‚ausgeschlossen‘ (auch in Doc und Befund), obwohl Satz 7 die „Durchsuchung der Mundhöhle“ ohne Verdacht zulässt und Satz 8 § 101b Abs 3 nur „Im Übrigen“ anwendet. Die Mundhöhle ist auszunehmen und eigens zu rechnen; derzeit rechnet keine Funktion diese Befugnis.
4. **Klasse 1**, § 102b Abs 2a Satz 3 (`p102b/abs2a/satz3`), `AustrianLawLean/StVG/Videoueberwachung.lean:137-138`: Ohne Verlangen ergibt `aufzeichnungAufVerlangen` ‚ausgeschlossen‘, obwohl der Satz („hat auch auf Verlangen“) nur eine Pflicht hinzufügt und Satz 1 die Aufzeichnung bei zu erwartendem Zwang erlaubt; mit Verlangen ergibt sie ‚besteht‘ ohne Bezug auf eine solche Amtshandlung. Richtig: ohne Verlangen ‚nicht geregelt‘, und die Amtshandlung nach Satz 1 als Voraussetzung (oder als ausdrücklich genannte Lesart).
5. **Klasse 2**, Frage ‚Ordnungsstrafen‘, `AustrianLawLean/Fragen/Strafvollzug.lean` (`frage_ordnungsstrafen`): Die Antwort sagt ohne Einschränkung, der Verkehr mit Anwalt, Behörden und Betreuungsstellen bleibe unberührt, und Brief, Telefon und Besuch dürften nur wegen Missbrauchs beschränkt werden. § 114 Abs 2 Satz 2 entzieht im Hausarrest die Rechte des § 109 Z 3, und das Modul lässt ausdrücklich offen, ob § 112 Abs 4 dort gilt. Die Antwort sollte den Hausarrest nennen und die offene Frage sagen.
6. **Klasse 2**, § 116a Abs 3 Satz 3 (`p116a/abs3/satz3`), `AustrianLawLean/StVG/Ordnungsstrafverfahren.lean:289`: „§ 120 Abs. 2 gilt sinngemäß.“ ist `einspruchsFolge` zugeordnet, die Frist wird dort aber nur als Wertung ‚rechtzeitig‘ übergeben, und nichts verbindet sie mit `beschwerdefristEnde`. Die Frist für den Einspruch rechnen (mit der Fristfunktion des Moduls Beschwerde) oder den Schlüssel ehrlich als nicht gerechnet führen.
7. **Klasse 2**, § 103 Abs 6 Satz 1 (`p103/abs6/satz1`), `AustrianLawLean/StVG/Sicherheitsmassnahmen.lean:215-216`: `anordnungDurch` schließt jeden außer dem aufsichtführenden Bediensteten aus, auch den Anstaltsleiter, obwohl der Satz nur sagt, wem die Anordnung zusteht. ‚Besteht / nicht geregelt‘ oder die Ausschließlichkeit als Lesart benennen.
8. **Klasse 3**, § 95 Satz 2 (`p95/t1/satz2`), `AustrianLawLean/StVG/BesuchsueberwachungTelefonie.lean:82-83`: ‚besteht‘ ohne die Schranke „soll sich jedoch auf Stichproben beschränken“; der Modulkopf sagt das, Doc und Ergebnis der Funktion nicht. In den Doc-Text aufnehmen oder als Merkmal führen.
9. **Klasse 3**, Fragen: `frage_telefon_anwalt` beweist den Satz der Antwort zum Verzicht auf die Überwachung nicht (`telefonVerzichtAufUeberwachung` fehlt); `frage_ordnungsstrafen` beweist weder den Missbrauchsvorbehalt noch Beschwerde- und Einspruchsfrist. Die Konjunkte ergänzen.
10. **Klasse 3**, § 102 Abs 2 Satz 2 (`p102/abs2/satz2`), `AustrianLawLean/StVG/Durchsuchung.lean:226`: `nachtbeleuchtung` kennt nur den Zweck, nicht „vorübergehend“; dauerndes Licht wäre ‚nicht ausgeschlossen‘. Merkmal ergänzen.
11. **Klasse 4**, Frage ‚Telefonat mit dem Anwalt‘: Der praktische Weg lässt weg, dass die Beschwerde außer bei Gefahr im Verzug frühestens am Tag nach der Kenntnis erhoben werden kann (§ 120 Abs 2 Satz 3), und nennt als Grenze nur § 86 Abs 2 (nicht Sicherheitsmaßnahmen nach § 103 Abs 3 und den Hausarrest nach § 114 Abs 2). Beides in einem Halbsatz ergänzen.
12. **Klasse 4**, Fehlerseiten: Bei § 106 Abs 1 kann ‚Ursache nicht geprüft‘ entfallen: Die Kundmachung (BGBl I 91/2026 Z 51) will „§§ 122 Abs. 3 sowie 121 Abs. 2 und 3“ ersetzen, im Gesetzestext steht nach „Abs. 3“ ein Anführungszeichen, die Wendung kommt so nicht vor. Bei § 106a ist der Satz mit ‚die aufgehobene Aufzählung ist dem vorangestellt („insbesondere“)‘ unverständlich; gemeint ist, dass die Aufzählung nur mit ‚insbesondere‘ Beispiele nennt.
13. **Klasse 4**, Paketbericht und Modulköpfe: ‚Funktionen mit Tagesparameter antworten vor dem ältesten gelesenen Stand nicht‘ erklärt nicht alle `none`: §§ 101b-Funktionen und `vollzugNachFlucht`/`behoerdeUeberEinrechnung` geben vor dem 1. November 2026 `none`, obwohl die alten Fassungen von §§ 101 und 106 gelesen wurden (alt § 101 Abs 4 und 5 regelte die Durchsuchung Außenstehender; der Modulkopf nennt das als nicht modelliert). Bericht entsprechend berichtigen oder ‚nicht geregelt‘ geben, wo das alte Recht nichts regelt.

## Werkzeuge

| Werkzeug | Ergebnis |
|---|---|
| `tools/stellen.py … --streng` | 112/112 Absätze, 301/301 Sätze, 0 Fehler, 0 Warnungen |
| `tools/hinweise.py …` | 0 Fehler, 0 Hinweise; 14 Rechtssatz-Zitate geprüft, 1 nicht prüfbar |
| `verify/zitate_gate.py …` | Gesamtstand 1530 Fehlzitate (Bestand 1581), 211 Dateien ohne Text übersprungen; keine Meldung zu den neuen Modulen in der gesehenen Ausgabe |
| `verify/kernlogik.py` | 0 harte Verstöße, 2 Warnungen in fremden Dateien |
| `doppelte-saetze.py`, `spannung-namen.py` | keine Ausgabe |
| Mutation, Gate, Build | nicht ausgeführt (Vorgabe) |

`@nicht-modelliert`: Begründungen gelesen, kein eigener Befund. Schwach sind `p101b/abs1/satz2` (eine Pflicht zur stichprobenweisen Durchsuchung wäre als Folge rechenbar) und `p116/abs1/satz3` (Fortdauer der Zuständigkeit hat eine Rechtsfolge).

## Satz für Satz

| § | Ergebnis |
|---|---|
| 95 | Befund 8, sonst in Ordnung |
| 96 | Befund 1; Abs 2 in Ordnung |
| 96a | in Ordnung (Satz 3 und 4 offen als nicht gerechnet) |
| 97, 98, 100 | in Ordnung |
| 101, 101a | in Ordnung |
| 101b | Befund 3 (Verweis aus § 102), 13 |
| 102 | Befunde 3, 10 |
| 102a | in Ordnung |
| 102b | Befund 4 |
| 103 | Befund 7 |
| 104, 105, 105a | in Ordnung |
| 106, 106a | Befunde 12, 13 |
| 107 | Befund 2 |
| 108, 118 | in Ordnung |
| 109 bis 115, 117 | in Ordnung (zur Frage Befund 5) |
| 116 | in Ordnung |
| 116a | Befund 6 |
| 119 bis 121a | in Ordnung |

## Wortvergleich

‚stimmt‘: Parameter, und/oder, Ausnahmen, Rechtsfolge und Doc-Text gegen den Wortlaut gelesen, keine Abweichung gefunden.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `vernehmungZuGestatten` (VernehmungAusfuehrung:78) | § 97 S 1, § 97 S 2 | stimmt |
| `ausfuehrungAusAnlass` (VernehmungAusfuehrung:86) | § 98 Abs 1 S 1 | stimmt |
| `vonAusfuehrungAbzusehen` (VernehmungAusfuehrung:92) | § 98 Abs 1 S 2 | stimmt |
| `ausfuehrungAufErsuchen` (VernehmungAusfuehrung:116) | § 98 Abs 2 S 1 | stimmt |
| `stundenBisZumHoechstausmass` (VernehmungAusfuehrung:124) | § 98 Abs 2 S 1 | stimmt |
| `kostentraeger` (VernehmungAusfuehrung:138) | § 98 Abs 2 S 2, § 98 Abs 2 S 3, § 98 Abs 2 S 4 | stimmt |
| `eigeneKleidungBeiAusfuehrung` (VernehmungAusfuehrung:146) | § 98 Abs 3 S 1 | stimmt |
| `eigeneKleidungBeiUeberstellung` (VernehmungAusfuehrung:150) | § 98 Abs 3 S 2 | stimmt |
| `naechtigungZulaessig` (VernehmungAusfuehrung:155) | § 98 Abs 3 S 3 | stimmt |
| `durchsuchungBeiAnlass` (VernehmungAusfuehrung:167) | § 98 Abs 4 | stimmt |
| `trauungInDerAnstalt` (VernehmungAusfuehrung:182) | § 100 Abs 1, § 100 Abs 2 | stimmt |
| `betreten` (Durchsuchung:120) | § 101 Abs 2 S 1 | stimmt |
| `genehmigungZulaessig` (Durchsuchung:127) | § 101 Abs 2 S 2 | stimmt |
| `absehenVomAusweisZulaessig` (Durchsuchung:131) | § 101 Abs 2 S 4 | stimmt |
| `abzugeben` (Durchsuchung:137) | § 101 Abs 3 S 1, § 101 Abs 3 S 3 | stimmt |
| `geraeteErlaubnisZulaessig` (Durchsuchung:143) | § 101 Abs 3 S 4 | stimmt |
| `endeinrichtungVerboten` (Durchsuchung:150) | § 101a Abs 1 | stimmt |
| `technischesGeraetZulaessig` (Durchsuchung:159) | § 101a Abs 2 S 1, § 101a Abs 2 Z 1, § 101a Abs 2 Z 2, § 101a Abs 2 Z 3 | stimmt |
| `oberbekleidungDurchsuchbar` (Durchsuchung:185) | § 101b Abs 2 S 1, § 101b Abs 2 S 2, § 101b Abs 2 S 3, § 102 Abs 2 S 7 | Kleidungsteil stimmt; Mundhöhle aus § 102 Abs 2 Satz 7 fehlt: Befund 3 |
| `weitergehendeDurchsuchung` (Durchsuchung:196) | § 101b Abs 3, § 102 Abs 2 S 8 | Abweichung: Befund 3 |
| `durchsuchendeZulaessig` (Durchsuchung:204) | § 101b Abs 4 S 2 | stimmt |
| `koerperoeffnungDurchsucher` (Durchsuchung:214) | § 101b Abs 4 S 3, § 102 Abs 2 S 6 | stimmt |
| `zwangBeiDurchsuchung` (Durchsuchung:219) | § 101b Abs 5 | stimmt |
| `nachtbeleuchtung` (Durchsuchung:226) | § 102 Abs 2 S 2 | ‚vorübergehend‘ fehlt: Befund 10 |
| `haftraumDurchsuchung` (Durchsuchung:230) | § 102 Abs 2 S 3 | stimmt |
| `personendurchsuchungGefangener` (Durchsuchung:240) | § 102 Abs 2 S 4 | stimmt |
| `entbloesstBesichtigung` (Durchsuchung:246) | § 102 Abs 2 S 5 | stimmt |
| `unterVerschluss` (Durchsuchung:255) | § 102 Abs 3 | stimmt |
| `ueberlassungZulaessig` (Durchsuchung:259) | § 102 Abs 4 | stimmt |
| `konsumTest` (Durchsuchung:265) | § 102a S 1 | stimmt |
| `testartZulaessig` (Durchsuchung:271) | § 102a S 2 | stimmt |
| `echtzeitueberwachung` (Videoueberwachung:107) | § 102b Abs 1, § 102b Abs 3 S 2 | stimmt |
| `aufzeichnungZulaessig` (Videoueberwachung:114) | § 102b Abs 2 S 1 | stimmt |
| `verwendungZurVerfolgung` (Videoueberwachung:120) | § 102b Abs 2 S 2 | stimmt |
| `andererZweckZulaessig` (Videoueberwachung:124) | § 102b Abs 3 S 1 | stimmt |
| `dokumentationsaufnahmeZulaessig` (Videoueberwachung:131) | § 102b Abs 2a S 1 | stimmt |
| `aufzeichnungAufVerlangen` (Videoueberwachung:137) | § 102b Abs 2a S 3 | Abweichung: Befund 4 |
| `auswertungZulaessig` (Videoueberwachung:142) | § 102b Abs 2a S 4 | stimmt |
| `loeschungAbs2a` (Videoueberwachung:157) | § 102b Abs 2a S 6 | stimmt |
| `aufbewahrungAbs6` (Videoueberwachung:180) | § 102b Abs 6 | stimmt |
| `protokollPflichtig` (Videoueberwachung:189) | § 102b Abs 7 S 1, § 102b Abs 7 S 2 | stimmt |
| `massnahmenAnzuordnen` (Sicherheitsmassnahmen:106) | § 103 Abs 1 | stimmt |
| `massnahmeInBetracht` (Sicherheitsmassnahmen:114) | § 103 Abs 2 Z 1, § 103 Abs 2 Z 2, § 103 Abs 2 Z 5 | stimmt |
| `einzelhaftraumZulaessig` (Sicherheitsmassnahmen:119) | § 103 Abs 2 Z 1a | stimmt |
| `entzugZulaessig` (Sicherheitsmassnahmen:125) | § 103 Abs 2 Z 3 | stimmt |
| `gesicherteZelleZulaessig` (Sicherheitsmassnahmen:131) | § 103 Abs 2 Z 4, § 103 Abs 3a S 1 | stimmt |
| `zelleGeeignet` (Sicherheitsmassnahmen:136) | § 103 Abs 3a S 2 | stimmt |
| `matratzeUndLoeffel` (Sicherheitsmassnahmen:141) | § 103 Abs 3a S 3 | stimmt |
| `vomVerkehrAusgeschlossen` (Sicherheitsmassnahmen:149) | § 103 Abs 3 S 1 | stimmt |
| `verkehrGewaehrbar` (Sicherheitsmassnahmen:158) | § 103 Abs 3 S 2 | stimmt |
| `arztbesuchFristgerecht` (Sicherheitsmassnahmen:164) | § 103 Abs 3 S 3 | stimmt |
| `taeglicherBesuch` (Sicherheitsmassnahmen:176) | § 103 Abs 3 S 4 | stimmt |
| `staendigeBetreuung` (Sicherheitsmassnahmen:181) | § 103 Abs 3 S 6 | stimmt |
| `fesselungZulaessig` (Sicherheitsmassnahmen:195) | § 103 Abs 4 S 1 | stimmt |
| `fussfesselZulaessig` (Sicherheitsmassnahmen:203) | § 103 Abs 4 S 2 | stimmt |
| `aufrechtZuErhalten` (Sicherheitsmassnahmen:208) | § 103 Abs 5 | stimmt |
| `anordnungDurch` (Sicherheitsmassnahmen:215) | § 103 Abs 6 S 1 | Befund 7 |
| `zustaendigFuerDauer` (Sicherheitsmassnahmen:227) | § 103 Abs 6 S 4 | stimmt |
| `gewaltInEinemFall` (GewaltUndWaffen:109) | § 104 Abs 1 S 1, …, § 104 Abs 1 Z 5 | stimmt |
| `gewaltImNotwendigenMass` (GewaltUndWaffen:113) | § 104 Abs 2 S 1 | stimmt |
| `gewaltNachAndrohung` (GewaltUndWaffen:117) | § 104 Abs 2 S 2 | stimmt |
| `dienstwaffeFuehrbar` (GewaltUndWaffen:124) | § 105 Abs 1 S 1 | stimmt |
| `istDienstwaffe` (GewaltUndWaffen:146) | § 105 Abs 2 S 1, …, § 105 Abs 2 Z 3 | stimmt |
| `waffengebrauchImFall` (GewaltUndWaffen:157) | § 105 Abs 3 | stimmt |
| `gelindereMittelErschoepft` (GewaltUndWaffen:165) | § 105 Abs 4 S 1 | stimmt |
| `waffenwahlZulaessig` (GewaltUndWaffen:170) | § 105 Abs 4 S 2 | stimmt |
| `andereWaffeZulaessig` (GewaltUndWaffen:175) | § 105 Abs 4 S 3 | stimmt |
| `waffeGegenMenschen` (GewaltUndWaffen:183) | § 105 Abs 5 S 1, § 105 Abs 5 S 2, § 105 Abs 5 S 4 | stimmt |
| `lebensgefaehrdenderGebrauch` (GewaltUndWaffen:205) | § 105 Abs 6 S 1, …, § 105 Abs 7 | stimmt; Unbeteiligte auch bei Notwehr ist offengelegte Lesart |
| `wegweisungZulaessig` (GewaltUndWaffen:215) | § 105a | stimmt |
| `nacheilePflicht` (Flucht:112) | § 106 Abs 1 S 1 | stimmt |
| `betretenBeiNacheile` (Flucht:117) | § 106 Abs 1 S 2 | stimmt |
| `durchsuchenBeiNacheile` (Flucht:122) | § 106 Abs 1 S 2 | stimmt |
| `fahndungZuErwirken` (Flucht:127) | § 106 Abs 2 S 1 | stimmt |
| `festnahmeDurchSicherheitsorgane` (Flucht:132) | § 106 Abs 2 S 2 | stimmt |
| `ermittlungsmassnahmeZulaessig` (Flucht:179) | § 106 Abs 2a S 1, …, § 106 Abs 2a S 4 | stimmt |
| `berichtAnMinisterium` (Flucht:192) | § 106 Abs 3 S 4 | stimmt |
| `sicherheitsbehoerdeVerstaendigen` (Flucht:197) | § 106 Abs 3 S 5 | stimmt |
| `vollzugNachFlucht` (Flucht:204) | § 106 Abs 5 S 1 | stimmt; vor 1. November 2026 none (Befund 13) |
| `behoerdeUeberEinrechnung` (Flucht:211) | § 106 Abs 5 S 2 | stimmt; vor 1. November 2026 none (Befund 13) |
| `exekutivbefugnisImAusland` (Flucht:224) | § 106a Abs 1, …, § 106a Abs 3 S 2 | stimmt |
| `ordnungswidrigNachAbs1` (Ordnungswidrigkeit:140) | § 107 Abs 1 S 1, …, § 107 Abs 4 S 2 | stimmt |
| `ordnungswidrigNachAbs2` (Ordnungswidrigkeit:150) | § 107 Abs 2 | Abweichung: Befund 2 (Versuch fehlt) |
| `ordnungswidrigNachAbs3` (Ordnungswidrigkeit:164) | § 107 Abs 3 | stimmt |
| `vstgAnwendbar` (Ordnungswidrigkeit:179) | § 107 Abs 4 S 1 | stimmt; § 44a wird als 44 geführt, § 44 selbst ist nicht abfragbar (Hinweis) |
| `vomHausgeldEinzubehalten` (Ordnungswidrigkeit:196) | § 107 Abs 4 S 3 | stimmt |
| `abzumahnen` (Ordnungswidrigkeit:206) | § 108 Abs 1 | stimmt |
| `reaktion` (Ordnungswidrigkeit:219) | § 108 Abs 2 S 1, § 108 Abs 2 S 2 | stimmt |
| `meldungAnAnstaltsleiter` (Ordnungswidrigkeit:228) | § 108 Abs 3 | stimmt |
| `ordnungsstrafverfuegungZulaessig` (Ordnungswidrigkeit:243) | § 108 Abs 4 | stimmt |
| `anzeigepflicht` (Ordnungswidrigkeit:255) | § 118 Abs 2 | stimmt |
| `vonVerfolgungAbzusehen` (Ordnungswidrigkeit:261) | § 118 Abs 3 | stimmt |
| `strafeImKatalog` (Ordnungsstrafen:144) | § 109 S 1, …, § 109 Z 5 | stimmt |
| `verweisAusspruchDurch` (Ordnungsstrafen:153) | § 110 | stimmt |
| `verguenstigungsEntzugZulaessig` (Ordnungsstrafen:161) | § 111 S 1 | stimmt |
| `entzugNurBeiMissbrauch` (Ordnungsstrafen:165) | § 112 Abs 1 | stimmt |
| `hoechstdauerEingehalten` (Ordnungsstrafen:175) | § 112 Abs 2 S 1, § 112 Abs 2 S 2 | stimmt |
| `besuchsausfaelleZulaessig` (Ordnungsstrafen:189) | § 112 Abs 2 S 3 | stimmt |
| `alsRuecklageCent` (Ordnungsstrafen:194) | § 112 Abs 3 S 1, § 112 Abs 3 S 2 | stimmt |
| `bleibtUnberuehrt` (Ordnungsstrafen:206) | § 112 Abs 4 | stimmt |
| `geldbusseZulaessig` (Ordnungsstrafen:215) | § 113 S 1 | stimmt |
| `hausarrestVerhaengbar` (Ordnungsstrafen:222) | § 114 Abs 1 S 1 | stimmt |
| `hausarrestHoechstmass` (Ordnungsstrafen:235) | § 114 Abs 1 S 2 | stimmt |
| `hausarrestRaum` (Ordnungsstrafen:253) | § 114 Abs 2 S 1 | stimmt |
| `rechtEntfaelltImHausarrest` (Ordnungsstrafen:259) | § 114 Abs 2 S 2 | stimmt |
| `arbeitImHausarrestZulaessig` (Ordnungsstrafen:266) | § 114 Abs 2 S 4 | stimmt |
| `strengerHausarrestAnordnungGenuegt` (Ordnungsstrafen:272) | § 114 Abs 3 S 1, § 114 Abs 3 Z 1, § 114 Abs 3 Z 2 | stimmt |
| `nichtEinrechnung` (Ordnungsstrafen:279) | § 115 S 1 | stimmt |
| `vollzugsgerichtEntscheidet` (Ordnungsstrafen:284) | § 115 S 2 | stimmt |
| `hausarrestVollziehbar` (Ordnungsstrafen:288) | § 117 | stimmt |
| `zustaendigeBehoerde` (Ordnungsstrafverfahren:106) | § 116 Abs 1 S 1, § 116 Abs 1 S 2 | stimmt |
| `abzusondern` (Ordnungsstrafverfahren:111) | § 116 Abs 2 | stimmt |
| `absonderungsraum` (Ordnungsstrafverfahren:129) | § 116 Abs 2 | stimmt |
| `anzuhoeren` (Ordnungsstrafverfahren:136) | § 116 Abs 3 S 1, § 116 Abs 3 S 2 | stimmt |
| `weitereErhebungen` (Ordnungsstrafverfahren:141) | § 116 Abs 3 S 3 | stimmt |
| `neuerlichAnzuhoeren` (Ordnungsstrafverfahren:146) | § 116 Abs 3 S 4 | stimmt |
| `verkuendungDurch` (Ordnungsstrafverfahren:163) | § 116 Abs 4 S 1, § 116 Abs 4 S 2 | stimmt |
| `belehrungUeberBeschwerde` (Ordnungsstrafverfahren:172) | § 116 Abs 4 S 3 | stimmt |
| `schriftlicheAusfertigungZuzustellen` (Ordnungsstrafverfahren:177) | § 116 Abs 4 S 4 | stimmt |
| `uebersetzungshilfe` (Ordnungsstrafverfahren:182) | § 116 Abs 5 | stimmt |
| `unverzueglichZuVollziehen` (Ordnungsstrafverfahren:187) | § 116 Abs 6 S 1 | stimmt |
| `verfolgungWaehrendAnhaltung` (Ordnungsstrafverfahren:192) | § 116 Abs 6 S 2 | stimmt |
| `neuFestzusetzen` (Ordnungsstrafverfahren:200) | § 116 Abs 6 S 3 | stimmt |
| `neuerHausarrestVollziehbar` (Ordnungsstrafverfahren:214) | § 116 Abs 6 S 4 | stimmt |
| `nachsichtZulaessig` (Ordnungsstrafverfahren:228) | § 116 Abs 7 S 1, § 116a Abs 2 S 1 | stimmt |
| `probezeitDauerZulaessig` (Ordnungsstrafverfahren:234) | § 116 Abs 7 S 1 | stimmt |
| `probezeitEnde` (Ordnungsstrafverfahren:238) | § 116 Abs 7 S 2 | stimmt |
| `widerrufNachsicht` (Ordnungsstrafverfahren:246) | § 116 Abs 7 S 3 | stimmt |
| `widerrufZeitlichMoeglich` (Ordnungsstrafverfahren:251) | § 116 Abs 7 S 4 | stimmt |
| `verfuegungInhaltVollstaendig` (Ordnungsstrafverfahren:263) | § 116a Abs 1 S 1, …, § 116a Abs 1 Z 6 | stimmt |
| `verfahrenskostenbeitragImAbgekuerzten` (Ordnungsstrafverfahren:269) | § 116a Abs 2 S 2 | stimmt |
| `nachweislicheAushaendigung` (Ordnungsstrafverfahren:274) | § 116a Abs 3 S 1 | stimmt |
| `einspruchsFolge` (Ordnungsstrafverfahren:289) | § 116a Abs 3 S 2, § 116a Abs 3 S 3, § 116a Abs 3 S 4, § 116a Abs 4 | Folge stimmt; Frist aus § 116a Abs 3 Satz 3 nicht gerechnet: Befund 6 |
| `ansuchenBerechtigt` (Beschwerde:112) | § 119 S 1 | stimmt |
| `ansuchenAn` (Beschwerde:123) | § 119 S 2 | stimmt |
| `beschwerdeNachParagraph120` (Beschwerde:131) | § 120 Abs 1 S 1, § 120 Abs 1 S 2 | stimmt |
| `beschwerdeInhaltGenuegt` (Beschwerde:137) | § 120 Abs 1 S 3 | stimmt |
| `beschwerdefristEnde` (Beschwerde:169) | § 120 Abs 2 S 1, § 120 Abs 2 S 2 | stimmt; freier Tag und Einbringung vor Ausfertigung als Lesart offengelegt |
| `beschwerdeOhneEntscheidungRechtzeitig` (Beschwerde:190) | § 120 Abs 2 S 3 | stimmt |
| `verzichtSchliesstAus` (Beschwerde:199) | § 120 Abs 2 S 4 | stimmt |
| `einbringungsformGenuegt` (Beschwerde:204) | § 120 Abs 2 S 5 | stimmt |
| `aufschiebendeWirkungZuerkennbar` (Beschwerde:209) | § 120 Abs 3 S 2 | stimmt |
| `entscheider` (Beschwerde:224) | § 121 Abs 1 S 1, § 121 Abs 1 S 2 | stimmt |
| `erhebungenAnzustellen` (Beschwerde:230) | § 121 Abs 2 S 1 | stimmt |
| `berichtAnzuschliessen` (Beschwerde:235) | § 121 Abs 2 S 2 | stimmt |
| `anhoerungImBeschwerdeverfahren` (Beschwerde:240) | § 121 Abs 3 | stimmt |
| `erkenntnisVerkuendungDurch` (Beschwerde:247) | § 121 Abs 4 S 1, § 121 Abs 4 S 2 | stimmt (wie § 116 Abs 4) |
| `nachVerkuendungPflichten` (Beschwerde:253) | § 121 Abs 4 S 3, § 121 Abs 4 S 4 | stimmt |
| `beschwerdeAnOlgZulaessig` (Beschwerde:266) | § 121 Abs 5 | stimmt |
| `olgFristEnde` (Beschwerde:272) | § 121 Abs 5 | stimmt; Beginn mit Zustellung ist offengelegte Lesart |
| `gerichtlichBeschwerdeberechtigt` (Beschwerde:279) | § 121a Abs 1 S 1, § 121a Abs 1 Z 1 | stimmt |
| `einbringungRechtzeitig` (Beschwerde:296) | § 121a Abs 1 Z 2 S 1, § 121a Abs 1 Z 2 S 2, § 121a Abs 1 Z 2 S 3 | stimmt |
| `weiterleitungDurchGericht` (Beschwerde:309) | § 121a Abs 1 Z 2 S 4 | stimmt |
| `weiterleitungZurAufsicht` (Beschwerde:314) | § 121a Abs 2 | stimmt |
| `gespraechsinhaltUeberwachbar` (BesuchsueberwachungTelefonie:82) | § 95 S 2, § 96 Abs 2 S 1 | Stichproben fehlen: Befund 8 |
| `beiziehungErforderlich` (BesuchsueberwachungTelefonie:87) | § 95 S 3 | stimmt |
| `vonDolmetscherAbzusehen` (BesuchsueberwachungTelefonie:92) | § 95 S 4 | stimmt |
| `abzumahnen` (BesuchsueberwachungTelefonie:97) | § 95 S 5 | stimmt |
| `besuchAbzubrechen` (BesuchsueberwachungTelefonie:101) | § 95 S 6 | stimmt |
| `besuchAusserhalbAbstaende` (BesuchsueberwachungTelefonie:108) | § 96 Abs 1 | stimmt |
| `schriftstueckePruefbar` (BesuchsueberwachungTelefonie:113) | § 96 Abs 2 S 2 | stimmt |
| `besuchGeschuetzterStelleZurZeit` (BesuchsueberwachungTelefonie:118) | § 96 Abs 1 | Abweichung: Befund 1 |
| `telefonieZuErmoeglichen` (BesuchsueberwachungTelefonie:128) | § 96a S 1 | stimmt |
| `telefonInhaltUeberwachungVerboten` (BesuchsueberwachungTelefonie:135) | § 96a S 2 | stimmt |
| `telefonVerzichtAufUeberwachung` (BesuchsueberwachungTelefonie:140) | § 96a S 2 | stimmt |

## Die 18 Fragen

**1. Übergangsrecht.** §§ 180a, 181 (beide Abs 34), 181a, 181b und 182 gelesen. Die Zeilen der Tabelle im Bericht (1. November 2026: zweiter Abs 34; 1. September 2025: Abs 33; 2014: Abs 26; 2013: Abs 25; 2010: Abs 19; 1997: Abs 6; 1994: Abs 4) stimmen. §§ 101 Abs 4 und 5 treten mit Ablauf des 31. Oktober 2026 außer Kraft. Neues Recht läuft über eine Weiche am 1. November 2026 (bei § 101b als Datumsvergleich statt `fassungAb`, gleichwertig). Alte Fassungen gelesen mit Stand 31. Oktober 2026 (§§ 96a, 97, 98, 101, 102, 102a, 103, 106, 107, 108, 109, 112, 114, 116, 121, 121a); die alten Zweige, die ich verglichen habe (Telefonie nur aus berücksichtigungswürdigen Gründen, Entblößung, § 107 ohne Z 2a und §§ 24, 34 VStG, Hausarrest vier Wochen), passen. Grenztage liegen in den ‚Stichtage‘-Sätzen. Siehe Befund 13.

**2. §§ 95, 96, 96a.** Geschützte Stellen: Inhalt von Besuch und Telefonat nicht zu überwachen; andere: beim Besuch zulässig in Stichproben (Befund 8), beim Telefonat Verzicht möglich, wenn keine Bedenken. Telefonat mit Rechtsbeistand und öffentlichen Stellen stimmt. Kosten: § 92 sinngemäß, nicht wiederholt. Abbruch beim Besuch gerechnet; seine sinngemäße Anwendung auf Telefonate ist offen als nicht gerechnet. Besuch außerhalb der Besuchszeiten ‚offen‘ ist vertretbar; der Fall außerhalb der Amtsstunden ist falsch (Befund 1).

**3. §§ 97, 98, 100.** Vernehmung, Ausführung (Höchstdauer 24 Stunden, Kostenträger, Kleidung, Ansehen, Nächtigung) und Trauung stimmen.

**4. §§ 101 bis 102a.** Entscheidungstabelle:

| Personengruppe | Oberbekleidung und Gegenstände | Weitergehend (Bekleidung, unbekleideter Körper, Körperöffnungen) |
|---|---|---|
| Besucher und andere, die die Anstalt betreten | ohne Verdacht | Verdacht § 180a **oder** bestimmte Tatsachen |
| Vollzugsbedienstete, Sicherheitsorgane, Personen nach § 4 Abs 1 GOG | Verdacht § 180a **oder** bestimmte Tatsachen | ebenso |
| rückkehrende Strafgefangene | ohne Verdacht, dazu Mundhöhle (Befund 3) | sonst wie oben |
| Strafgefangene im Übrigen | § 102 Abs 2: von Zeit zu Zeit, seit 1. November 2026 auch bei begründetem Verdacht | Entblößung: zwei Bedienstete desselben Geschlechts, keine Mitgefangenen, keine unbeteiligten Personen anderen Geschlechts |

Geschlecht oder Arzt (außer bei ohne Verletzung des Anstandes ablegbarer Kleidung), Körperöffnungen Arzt, Mundhöhle auch geschulter Bediensteter, Zwang nur, wenn eine Gefahr nicht anders abzuwenden ist: stimmt. Harntests: stichprobenweise oder bei Verdacht, ohne körperlichen Eingriff, Würde: stimmt.

**5. § 102b.** Zwecke, zulässige Orte (gewöhnliche Hafträume und gemeinschaftliche Sanitärräume außer nach Abs 2a ausgeschlossen), 72 Stunden, sechs Monate mit Verfahrensausnahme, Protokoll: stimmt. Verlangen des Gefangenen: Befund 4.

**6. § 103.** Maßnahmen, Voraussetzungen, Arzt, tägliche Kontrolle, Fesseln Abs 4 und Grenzminuten (10080 Anstaltsleiter, 10081 Gericht; 2880 Anstaltsleiter, 2881 Gericht; angebrochene Einheit zählt voll) stimmen; Fixierung Z 5 ab 1. September 2025 stimmt. Abs 6 Satz 1: Befund 7.

**7. §§ 104 bis 105a.** Gewalt Z 1 bis 5, Waffe nur Z 1 bis 4, Abs 4 bis 7 und Notwehr stimmen; die Anwendung der Unbeteiligtenklausel auf Notwehr ist als Lesart offengelegt. Ein Modul zum Waffengebrauchsgesetz habe ich nicht gefunden (`WaffG` ist das Waffengesetz); kein Vergleich.

**8. §§ 106, 106a, Fehlerseiten.** Kundmachung BGBl I 91/2026 Z 47 bis 51 gelesen. § 106 Abs 1: Die Novelle wollte ‚StPO‘ einfügen und scheiterte; Verweisziel sind StPO §§ 121 Abs 2 und 3 und 122 Abs 3 (beide gelesen), heutige Folge: durch Auslegung so zu lesen. § 106a Abs 1: keine Änderungsanordnung zu § 106a in der Kundmachung gefunden, der Verweis auf die aufgehobenen § 101 Abs 4 und 5 ist stehen geblieben; vermutlich gemeint § 101b, als Lesart richtig gekennzeichnet. Im Verzeichnis der Fehlerseiten liegen zum StVG nur diese zwei; die Issue-Suche ‚StVG in:title‘ gab nichts aus. Beide Seiten sind sachlich und verständlich (Befund 12). Nichteinrechnung nach Flucht passt zu `nichtEingerechnet` in `StVG.Strafzeit`; das Ende mit der Festnahme ist als Lesart gekennzeichnet.

**9. §§ 107, 108, 118.** Tatbestände Z 1 bis 10 mit und/oder, Abs 3 mit Zuständigkeit der Bezirksgerichte, VStG-Liste samt §§ 24, 34 seit 1. November 2026, Abmahnung mit drei kumulativen Voraussetzungen, Verfügung bis 70 Euro, Anzeige und Absehen stimmen; Versuch Befund 2. Verjährung an das Modul `VStG.Verjaehrung` verwiesen.

**10. §§ 109 bis 115, 117.** Höchstmaße, Vorfassungen, § 112 Abs 1, Rücklage, Hausarrest (Dauer, Absonderung, Nichteinrechnung), Mehrfachstrafen stimmen. Günstigkeit beim Höchstmaß nach § 1 Abs 2 VStG ist richtig gerechnet und als Lesart offengelegt.

**11. §§ 116, 116a, 119 bis 121a.** Zuständigkeit, Gehör, Vollzug, neue Festsetzung, bedingte Nachsicht und Widerruf stimmen; Einspruchsfrist Befund 6. Beschwerdefrist (14. Tag nach Verkündung oder Zustellung, Ausfertigung bis zum dritten Tag, übrige Fälle), aufschiebende Wirkung, Zuständigkeit, sechs Wochen an das OLG Wien, ärztliche Behandlung stimmen. Freier Tag: § 17 Abs 2 StVG verweist für das Gerichtsverfahren auf das AVG ohne dessen §§ 32, 33 auszunehmen; § 22 Abs 3 lässt Verfahren außerhalb des Gerichts formfrei bis auf §§ 116 und 121. ‚offen‘ ist damit vorsichtig und vertretbar; für die Beschwerde an das Vollzugsgericht spräche auch mehr für die Verschiebung. Keine Entscheidung dazu gefunden (OLG Wien 32Bs36/25s behandelt das Fristende am freien Tag in den gesehenen Teilen nicht; VwGH-Volltextsuche ‚Ordnungsstrafe UND Beschwerdefrist UND Sonntag UND StVG‘ ohne Treffer). Verfrühte Beschwerde: Die Lesart trägt. „frühestens am ersten Tag“ steht heute nur in Satz 3; VwGH 2011/01/0247 (14. Dezember 2011) las es zum früheren Wortlaut noch für Entscheidungen. Ein Hinweis darauf im Modulkopf wäre nützlich. Fragen: Die Daten der Beschwerdefrist-Antwort stimmen (4. Jänner 2027 → 18. Jänner; Zustellung 20. Jänner → 3. Februar); die anderen: Befunde 5, 9, 11. Ton respektvoll.

**12. Nicht modelliert, Rechtsprechung.** Keine Funktion gefunden, die ein Ergebnis nur durchreicht, wo eines zu rechnen wäre; die reinen Wertungsdurchreichungen (`beiziehungErforderlich`) geben den Wortlaut wieder. Nachgelesen: VwGH-Rechtssätze zu § 107 (2009/06/0048, 2007/06/0290, 2009/06/0088, 2007/06/0209) und § 116 (2012/01/0056), Volltexttreffer zur verfrühten Beschwerde (2011/01/0247, 2011/01/0252). Keiner ändert ein Ergebnis: 2009/06/0048 (sachliche Kritik ist kein ungebührliches Benehmen) liegt innerhalb der Wertung zu Z 9; 2012/01/0056 bestätigt den Fristbeginn mit Zustellung der Ausfertigung. Die Zahl der Abrufe lag über der Vorgabe von 25.

**13. Ergebnistypen.** Unberechtigte ‚ausgeschlossen‘: Befunde 1, 3, 4, 7. Bool statt Wertung: keine gewichtige Stelle. Tote Parameter: keine gefunden. Tage vor 2000: die Module Beschwerde geben vor 2014 `none`.

**14. @key.** Nicht oder nur teilweise gerechnet: § 116a Abs 3 Satz 3 (Befund 6), § 102 Abs 2 Satz 7 Mundhöhle (Befund 3), § 95 Satz 2 Stichproben (Befund 8), § 102 Abs 2 Satz 2 ‚vorübergehend‘ (Befund 10).

**15. Rechtsprechung.** Tabelle unten.

**16. Widersprüche.** `besuchAusserhalbDerZeiten` (PaketeUndBesuche) gibt ohne Ausnahme nach § 93 Abs 2 oder Seelsorger ‚ausgeschlossen‘, das neue Modul für geschützte Stellen in Amtsstunden ‚offen‘; der Kopf erklärt das, die alte Funktion nimmt den Besucherkreis nicht auf. Zu `Strafzeit`, `Hausarrest` (elektronisch überwachter, ausdrücklich abgegrenzt), Vollzugsbehörden keine Widersprüche gefunden; `Arbeitsverguetung` und `Ausgang` nicht im Einzelnen verglichen. Geänderte veröffentlichte Ergebnisse gegen `main`: keine (Kopfsatz in PaketeUndBesuche und neue Fragen).

**17. Werkzeuge, Grenztests.** Siehe oben. Es fehlen Sätze, die die Befunde 1 bis 4 aufgedeckt hätten (Besuch in der Besuchszeit ohne Amtsstunden, Versuch nach Abs 2, Mundhöhle bei Rückkehr, Aufzeichnung ohne Verlangen); der Satz zu Befund 1 schreibt das falsche Ergebnis fest.

**18. Überlebende Mutanten.** Eine Liste der 70 lag mir nicht vor, nur die Gruppen im Bericht; einzeln nachgeprüft habe ich sie nicht. Zu den nicht vertauschten Gruppen: Wechseltag bei gleich antwortendem ‚alt‘ und ‚neu‘ ist gleichwertig; `.nein` zu `.offen` neben erfülltem `.ja` ändert nichts (ein zweiter Testfall ohne das `.ja` wäre stärker); `probezeitEnde` `lt`/`le` liefert bei gleichem Datum dasselbe.

## Rechtsprechung

| Nummer | Gericht, Geschäftszahl | Prüfung der Einordnung |
|---|---|---|
| RS0088455 | OGH 10Os208/71 | passt |
| RS0088421 | OGH 9Os137/86 | passt |
| RS0088447 | OGH 15Os153/87 | passt |
| RS0088470 | OGH 12Os123/82 | passt (misslungene Flucht) |
| RS0088468 | OGH 9Os137/86 | passt (Wiederergreifung) |
| RS0087489 | OGH 15Os153/87 | passt (Zuständigkeit) |
| RS0087302 | OGH 15Os153/87 | passt (mehrere Strafurteile) |
| RS0088431 | OGH 12Os151/93 | passt, in beiden Modulen |
| RS0087303 | OGH 9Os77/76 | passt |
| RS0088435 | OGH 11Os7/90 | passt (‚ohne eigenen Satz‘) |
| RS0053111 | OGH 9Os77/76 | passt |
| RS0082328 | OGH 11Os171/75 | passt (Kostenbeitrag früheren Rechts) |
| RS0087536 | OGH 4Ob529/80 | passt (nicht einschlägig) |
| RS0099293 | OGH 13Os80/96 | passt (nicht einschlägig) |
| RS0088438 | OGH 9Nds144/82 | passt |
| RS0087284 | OGH 9Os53/72 | passt |
| RS0087272, RS0087280 | OGH 9Os53/72 | wörtlich zitiert; die Folgerung zum Ende mit der Festnahme ist als Lesart gekennzeichnet |
| RS0125091 | OGH 14Os122/19a | wörtliches Zitat, Einordnung zu § 98 Abs 2 vertretbar |
| RS0056041 | OGH 13Os186/75 | wörtliches Zitat, zur Eheschließung passend |
| RS0124919 | OGH 1Ob44/09s | wörtliches Zitat, zu § 102 Abs 4 passend |
| RS0088407 | OGH 9Os44/72 | wörtliches Zitat, zu § 104 Abs 1 Z 2 passend |
| RS0088415 | OGH 12Os151/93 | wörtliches Zitat; Ergänzung zu § 107 Abs 4 als Lesart gekennzeichnet |
| RS0128223 | OGH 11Os122/12v | wörtliches Zitat, zu § 108 passend |
| RS0088426 | OGH 9Os36/71 | nicht nachgeprüft |
| RS0059479 | OGH 9Os187/71 | passt (nicht einschlägig) |
| RG0000031 | OLG Graz 11Bs100/00 | wörtliches Zitat, zu § 100 passend |
| RW0000946 | OLG Wien 132Bs418/18t | wörtliches Zitat, zum Gehör passend |
| RW0000934 | OLG Wien 132Bs394/18p | passt (‚nicht ausgewertet‘) |
| 2012/01/0056 (nicht zitiert), 2009/06/0116 | VwGH | 2009/06/0116 passt |
| 2005/06/0033 | VwGH | Inhalt durch den Stammrechtssatz-Verweis in 2012/01/0056 bestätigt |
| 98/20/0588, 2009/06/0205, 2010/06/0009, 97/20/0241, 1580/70 | VwGH | nicht erneut am Text geprüft |

## RIS-Schreibfehler (nur genannt)

§ 106 Abs 1 (Anführungszeichen nach „Abs. 3“); § 102b Abs 2a Satz 3 („Strafgefangen“); § 121a Abs 1 Z 2 Satz 4 („bei ihr“ zum Gericht).

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build, kein Gate, keine Mutation; die 70 Überlebenden nicht einzeln.
* Die Befunde sind durch Lesen und Nachrechnen gewonnen, nicht durch ausgeführte Sätze.
* Die VwGH- und VfGH-Entscheidungen zu §§ 95 bis 106, 109 bis 115; VwGH zu §§ 120 und 121 nur in Trefferköpfen der ersten Seite; RS0088426.
* `Arbeitsverguetung` und `Ausgang` gegen die neuen Module nicht im Einzelnen.

## Eine Zeile je Befund

1. K1 § 96 Abs 1: Besuch in der Besuchszeit außerhalb der Amtsstunden fälschlich ausgeschlossen.
2. K1 § 107 Abs 2: Versuch fehlt.
3. K1 § 102 Abs 2 S 7: Mundhöhle bei Rückkehr fälschlich ausgeschlossen.
4. K1 § 102b Abs 2a S 3: Umkehrschluss und fehlende Voraussetzung bei der Aufzeichnung.
5. K2 Frage Ordnungsstrafen: Schutz des Verkehrs ohne Hausarrest-Vorbehalt.
6. K2 § 116a Abs 3 S 3: Einspruchsfrist nicht gerechnet.
7. K2 § 103 Abs 6 S 1: Umkehrschluss zur Anordnungsbefugnis.
8. K3 § 95 S 2: Stichproben fehlen.
9. K3 Fragen: Antwortsätze ohne Beweis.
10. K3 § 102 Abs 2 S 2: ‚vorübergehend‘ fehlt.
11. K4 Frage Telefon: praktischer Weg unvollständig.
12. K4 Fehlerseiten: zwei Formulierungen.
13. K4 Bericht: Begründung der `none`-Antworten ungenau.

Urteil: **nach kleinem Fix**.

## Erledigung

Alle 13 Befunde am Normtext nachgeprüft, alle treffen zu.

1. Außerhalb der Amtsstunden gibt `besuchGeschuetzterStelleZurZeit` ‚nicht geregelt‘. Der falsche Satz ist ersetzt; er belegt den Abendbesuch samt Grenzfällen, auch gegen `PaketeUndBesuche.besuchAusserhalbDerZeiten`.
2. `ordnungswidrigNachAbs2` hat den Eingang `versucht`, wirksam nur mit Vorsatz. Modulkopf und Paketbericht berichtigt.
3. Neue Funktion `mundhoehleDurchsuchbar`: bei Rückkehr ohne Verdacht nach § 102 Abs 2 Satz 7, sonst nach Satz 8 mit § 101b Abs 3. `weitergehendeDurchsuchung` nimmt die Mundhöhle bei Rückkehr aus.
4. `aufzeichnungAufVerlangen` verlangt die zu erwartende Zwangsausübung nach Satz 1; ohne Verlangen ‚nicht geregelt‘.
5. Die Antwort zu den Ordnungsstrafen nennt den Vorbehalt beim Hausarrest; `bleibtUnberuehrtImHausarrest` gibt dafür ‚offen‘.
6. Neue Funktion `Beschwerde.einspruchNachFrist` rechnet die Einspruchsfrist mit der Fristfunktion der Beschwerde, mit Grenztagen und freiem Tag am Ende.
7. `anordnungDurch` gibt ‚besteht‘ oder ‚nicht geregelt‘. Durchsicht des Pakets auf denselben Fehler siehe unten.
8. Die Schranke auf Stichproben steht im Doc von `gespraechsinhaltUeberwachbar`; sie wird nicht gerechnet.
9. Die fehlenden Konjunkte sind in beiden Sätzen ergänzt.
10. `nachtbeleuchtung` hat das Merkmal `voruebergehend`.
11. Die Antwort zum Telefonat nennt die Grenzen nach § 103 Abs 3 und § 114 Abs 2 und den frühesten Tag der Beschwerde.
12. Beide Fehlerseiten berichtigt (Kundmachung BGBl. I 91/2026 Z 51 gelesen).
13. Begründung der `none`-Antworten im Paketbericht berichtigt.

### Durchsicht zu Befund 7

Geändert (aus ‚ausgeschlossen‘ wurde ‚nicht geregelt‘): `besuchAusserhalbAbstaende`, `besuchGeschuetzterStelleZurZeit`, `verwendungZurVerfolgung`, `anordnungDurch`, `vernehmungZuGestatten` (ohne Ersuchen), `eigeneKleidungBeiAusfuehrung` (damit auch `eigeneKleidungBeiUeberstellung`), `nachtbeleuchtung`, `ansuchenBerechtigt`, `aufzeichnungAufVerlangen`.

Bewusst belassen:

* Ermächtigungen zu Eingriffen (etwa `echtzeitueberwachung`, `konsumTest`, `gewaltInEinemFall`, `waffengebrauchImFall`): Ohne Ermächtigung besteht keine Befugnis.
* `technischesGeraetZulaessig`: Störende Geräte sind nur in den aufgezählten Fällen erlaubt.
* Zuständigkeiten (`verweisAusspruchDurch`, `verkuendungDurch`, `erkenntnisVerkuendungDurch`): abschließende Zuweisung; zur Verkündung VwGH 2007/06/0061.
* `beschwerdeAnOlgZulaessig`, `gerichtlichBeschwerdeberechtigt`: Die Beschwerdebefugnis ist abschließend geregelt. `beschwerdeNachParagraph120` antwortet nur für § 120.
* `telefonieZuErmoeglichen` (altes Recht), `ausfuehrungAufErsuchen`, `trauungInDerAnstalt`, `nachsichtZulaessig`: Der Anspruch oder Verweis ist an die genannten Voraussetzungen gebunden.
* Pflichten der Form ‚wenn X, ist Y‘ und Normen mit ‚nur, wenn‘.

### Geänderte Signaturen

`ordnungswidrigNachAbs2` (`versucht`), `aufzeichnungAufVerlangen` (`zwangOderZwangsbehandlungZuErwarten`), `nachtbeleuchtung` (`voruebergehend`). Neu: `mundhoehleDurchsuchbar`, `bleibtUnberuehrtImHausarrest`, `einspruchNachFrist`. `BesuchsueberwachungTelefonie` importiert jetzt `PaketeUndBesuche`. Veröffentlichte Ergebnisse sind nicht betroffen, die geänderten Module sind neu.

### Mutation

13 geänderte und neue Definitionen: 48 gültige Mutanten, 42 getötet, 6 überlebt, alle gleichwertig (fünf vertauschen die Glieder von `und`/`oder`, einer ändert in `ansuchenBerechtigt` einen Wechseltag, der das Ergebnis nicht berührt). Für `eigeneKleidungBeiAusfuehrung` und `bleibtUnberuehrtImHausarrest` entstand kein gültiger Mutant; beide sind durch Sätze festgelegt.

### Prüfungen

Geänderte Module samt Aufrufern mit `--wfail` gebaut. `module_erzeugen.py --pruefen`, `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng` (StVG: 405/405 Absätze, 919/919 Sätze), `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py` ohne Fehler. Kein Gate und kein Vollbau.

### Offen

* Die Form des Einspruchs (§ 120 Abs 2 Satz 5) wird als eingehalten vorausgesetzt.
* Ob § 112 Abs 4 im Hausarrest gilt, bleibt offen; die Beschränkung der Überwachung auf Stichproben wird nicht gerechnet.
* Die vom Review als schwach bezeichneten `@nicht-modelliert` (`p101b/abs1/satz2`, `p116/abs1/satz3`) und der Hinweis auf VwGH 2011/01/0247 sind keine Befunde und unverändert.

## Gate

Volles Gate am 23. Dezember 2026 auf `21579a8b`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
