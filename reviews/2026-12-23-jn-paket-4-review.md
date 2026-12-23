# Review JN Paket 4 (§§ 92b bis 103, 104a bis 115)

Geprüft: `git diff ca39d301 b7eb063d`. Nichts gebaut, nichts im Arbeitsbaum geändert, keine eigenen Mutanten. Gesetzeswortlaut in „…“, Rechtsprechung in »…«, alles andere in ‚…‘.

**Urteil: ‚nicht reif‘.** Mehrere Funktionen antworten falsch über frühere Zeiträume oder stützen sich auf falsch dargestellte Rechtsprechung, und eine Laienantwort ist für den Umzug ins Ausland falsch.

## Befunde

### Klasse 1: falsches Recht

1. **§§ 97 bis 99** (`p97`, `p98`, `p99`), `JN/VermoegensGerichtsstand.lean:82-84`. Klagen vor dem 1. Mai 1983 ergeben `nichtInKraft`, obwohl die Bestimmungen aus RGBl. Nr. 111/1895 stammen. OGH 7Ob91/63 (RS0046756) und 4Ob553/75 wenden § 99 vor 1983 an. Der 1. Mai 1983 ist nur der Beginn der RIS-Fassung. Richtig: `offen`. Auch Modulkopf und Berichtstabelle ändern.
2. **§ 114a** (`p114a/abs1`), `JN/Familienzustaendigkeit.lean:141`, Test Zeile 169. `anerkennungsgericht` gibt für Anträge vor 2010 `nichtInKraft`. Dieselbe Regel für Ehesachen stand in der Fassung 2001 bis 2009 (NOR40013447, § 114a Abs 1 Satz 2 und 3). Richtig: die alte Kette rechnen oder `offen`; `nichtInKraft` höchstens für die eingetragene Partnerschaft, dafür fehlt aber ein Parameter. Die Berichtszeile ‚davor keine Antwort‘ stimmt nicht.
3. **§ 114** (`p114/abs1`), `JN/Familienzustaendigkeit.lean:112-113`. Anträge bis 2004 ergeben `nichtInKraft`. § 114 gab es (NOR12020909, NOR40013446); Abs 2 gab schon damals dem Pflegschaftsgericht des unehelichen Kindes die Unterhaltsansprüche. Richtig: `offen`.
4. **§ 109b** (`p109b`), `JN/Pflegschaftszustaendigkeit.lean:250`, Test Zeile 272. Für Obsorge gibt es keine Datumsweiche; ein Antrag am 1. Jänner 2000 bekommt ein Gericht. Damals gab es die Regel nicht: § 109a war 1983 aufgehoben (NOR12020901), die Anerkennungsregel beginnt am 1. März 2001 (NOR40013440). Richtig: davor `nichtInKraft`, Test umdrehen.
5. **§ 110 Abs 2 Satz 2** (`p110/abs2/satz2`), `JN/Pflegschaftszustaendigkeit.lean:317`. Die Anhörung ist nur bei `darfAbsehen` Pflicht; bei `offen` und `keinAbsehen` kommt `false`. Nach dem Text ist „vor der Entscheidung die Bezirksverwaltungsbehörde zu hören“, also bevor das Ergebnis feststeht. Richtig: österreichisches minderjähriges Kind und Auslandsbezug nach Satz 1 (mindestens aber bei `offen` nicht `false`).
6. **§ 93** (RS0035440), `JN/GerichtsstandDesZusammenhangs.lean:38`. Der Satz aus 6Ob151/74 steht als gültiges ‚Beispiel zur materiellen Streitgenossenschaft‘. OGH 7Ob774/78 (RS0035446, Volltext gelesen) folgt 6Ob151/74 ausdrücklich nicht: mehrere Schädiger aus verschiedenen Gründen sind auch bei Solidarhaftung, ohne Mittäterschaft, nur formelle Streitgenossen. Richtig: so einordnen und die Spannung zu RS0107710 (‚jede Solidarverpflichtung‘, 3Ob514/94) unter ‚Spannungen‘ nennen.
7. **Frage ‚Umzug mit Kind‘** (§ 29, § 111), `Fragen/GerichtsstandBesonders.lean:35-39`. Die Antwort ‚Nein. Der Umzug ändert … nichts‘ gilt nicht beim Umzug ins Ausland. OGH 5Ob104/12y (RS0128438): Im KSÜ kommt »der Grundsatz der perpetuatio fori … grundsätzlich nicht zum Tragen«; die internationale Zuständigkeit kann während des Verfahrens wegfallen. Richtig: ‚innerhalb Österreichs‘ und ein Satz zum Ausland. Das Modell hat dafür schon `abkommenEigenerZeitpunkt`.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

8. **§ 114** (`unterhaltsgericht`), `JN/Familienzustaendigkeit.lean:63,112`. Der Kopf sagt, die Unterhaltsverordnung sei ‚Eingabe `vorrang`‘; die Funktion hat keinen solchen Parameter. Die Verordnung regelt in grenzüberschreitenden Fällen auch die örtliche Zuständigkeit (Art. 3; aus Kenntnis, nicht nachgelesen). Richtig: `vorrang` ergänzen.
9. **§ 99 Abs 3** (`p99/abs3`), `JN/VermoegensGerichtsstand.lean:185`. Anders als Abs 1 hat `auslaendischesGebilde` keinen Vorbehalt; auch eine Gesellschaft mit Sitz in der EU bekommt das Gericht. Im Modulkopf fehlt außerdem der entscheidende Satz, dass gegen Beklagte mit Wohnsitz oder Sitz in einem Mitgliedstaat § 99 nach der EuGVVO nicht anwendbar ist (Art. 5 und 76; aus Kenntnis). Richtig: beides ergänzen.
10. **§ 115** (Art. 5 BGBl. I Nr. 61/2019), `JN/Kraftloserklaerung.lean:110`. Kundgemacht am 22. Juli 2019, in Kraft rückwirkend mit 1. Jänner 2019. Hat sich dazwischen ein Bezirksgericht für zuständig erachtet, „so bleibt dieses Gericht weiter zuständig“; das Modell nennt ohne Vorbehalt den Gerichtshof. Richtig: eine Eingabe (Antrag bis 22. Juli 2019 und Bezirksgericht befasst). ‚Nicht modelliert‘ reicht bei einer Ja/Nein-Regel nicht.
11. **§ 105 alte Fassung** (RS0046807), `JN/Verlassenschaftszustaendigkeit.lean:130`. Bei mehreren allgemeinen Gerichtsständen gibt `altesRecht` `offen`, obwohl der zitierte Satz (OGH 8Nd207/64) antwortet: »entscheidet … das Zuvorkommen«. Richtig: Eingabe ‚zuerst befasstes Gericht‘ oder begründen, warum der Satz nicht trägt.
12. **§ 111 Abs 2** (`p111/abs2`), `JN/Pflegschaftszustaendigkeit.lean:364`. Die Rechtskraft des Übertragungsbeschlusses kommt nicht vor. Nach RS0128772 und RS0047067 (Texte in der Vorbereitung) ist sie vor der Vorlage an das höhere Gericht abzuwarten. `imInteresse = nein` macht außerdem eine schon übernommene Sache `nichtZulaessig`; die Wertung gehört zum Beschluss, nicht zur Wirksamkeit. Richtig: Parameter für den rechtskräftigen Beschluss, oder ausdrücklich nicht modelliert.

### Klasse 3: schwacher Satz oder Test

13. **§§ 104a, 105 Abs 2 bis 4, 112**, `JN/Verlassenschaftszustaendigkeit.lean:85,171`, `JN/Pflegschaftszustaendigkeit.lean:386`. `sachlichAusserStreit` und `kuratorGericht` geben ihre Eingabe zurück; in `massnahmegericht` sind alle drei Zweige gleich. Die Sätze dazu prüfen fast nur das Datum oder `getD`. Richtig: den Inhalt (Aufenthalt der erklärenden Person, Lage der Sache) aus Personen- oder Sachangaben rechnen oder als reinen Verweis kennzeichnen.
14. **§ 110 Abs 1 Z 2**, `JN/Pflegschaftszustaendigkeit.lean` (`Bezug110`). `dringendeMassnahme` ist eine Wertung, steht aber als `Bool`. Richtig: `Wertung`.

### Klasse 4: Prosa

15. **§ 113b**, `JN/Adoptionszustaendigkeit.lean:38-39`. Im Modulkopf steht der unausgefüllte Platzhalter `__RS(RS0126833|113b|…)__`. Der Rechtssatz (8Ob41/11d) ist also nicht zitiert, obwohl Modultabelle und `site/module.md` ihn führen. Die Werkzeuge melden das nicht.
16. **§ 93**, RS0046744, Zeile 43. Der Satz spricht vom allgemeinen Gerichtsstand »für den erstbeklagten Streitgenossen«. Das fehlt in der Einordnung; ‚deckt sich mit dem Wortlaut‘ ist falsch (der Text sagt „einer der Streitgenossen“, so rechnet auch das Modell).
17. **§ 102**, RS0045041, `JN/WahlUndMehrereGerichte.lean:31`. Der Satz sagt, wie eine Schiedsvereinbarung auszulegen ist; mit der ‚Bindung an die getroffene Wahl‘ hat er nichts zu tun.
18. **§ 111**, RS0046972, `JN/Pflegschaftszustaendigkeit.lean:62`. Der Satz betrifft die Weigerung des übernehmenden Gerichts. ‚Offene Anträge hindern die Übertragung nicht‘ ist zu weit: RS0047027 (offener Obsorgeantrag: »in aller Regel unzweckmäßig«) und RS0047032 (»es sei denn«, besondere Sachkenntnis) stehen in der Vorbereitung und fehlen.
19. **§ 96**, `JN/GerichtsstandDesZusammenhangs.lean:29`. ‚§ 96 Abs 2 verweist … auf § 104 JN‘ ist falsch, der Text nennt keinen Paragraphen. Im Bericht ist auch ‚`prorogationWirksam` bindet die Widerklage‘ falsch: `widerklage` nimmt `vereinbarungMoeglich` als freie Eingabe, nur ein Satz erwähnt die Funktion.
20. **§ 92b gegen § 83c**, `JN/WahlgerichtsstandNetzUndReise.lean:55-57`. OGH 6Ob236/23h (RS0134715, gelesen) behandelt das Zusammentreffen: Bei einem einheitlichen Sachverhalt genügt die Zuständigkeit nach einem der Rechtsgründe (RS0045485), dort § 92b neben Ansprüchen nach dem UrhG. Die Spannung ‚ungeklärt‘ sollte das nennen.
21. **§ 113**, `JN/Adoptionszustaendigkeit.lean` (‚Seit wann‘, ‚Nicht modelliert‘). Die offene Frage lässt sich klären: Die Legitimation durch nachfolgende Ehe (§ 161 ABGB alt, NOR40052761) trat kraft Gesetzes ein; § 161 ABGB heute (NOR40146756) regelt Anordnungen der Eltern. § 113 läuft nach dem ABGB leer. § 162 alt habe ich nicht vollständig eingeordnet. `legitimationsgericht` gibt ohne Datum ein Gericht.
22. **Frage ‚Flug‘**, `Fragen/GerichtsstandBesonders.lean:15-19`. ‚Flug ab Wien‘ führt Laien nach Wien; der Flughafen liegt in Schwechat. Bei einer Fluglinie aus der EU ergibt sich der Gerichtsstand schon aus Art. 7 Nr. 1 EuGVVO (Abflug- oder Ankunftsort), das sollte statt ‚kann EU-Recht dazukommen‘ dastehen (aus Kenntnis; ‚Rehder‘ nicht nachgelesen, also nicht ohne Beleg zitieren).
23. **Frage ‚Verlassenschaft‘**, Zeile 25-28. Der praktische Weg fehlt: Man stellt keinen Antrag, das Gericht leitet ein, und ein Notar als Gerichtskommissär führt das Verfahren.

## Werkzeuge

* `stellen.py --streng`: 62/62 Absätze, 87/87 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; 86 Rechtssatz-Zitate geprüft, 4 nicht prüfbar.
* `zitate_gate.py`: keine Meldung zu den neuen Dateien (Bestandszahl sinkt).
* `kernlogik.py`: 0 harte Verstöße; die Warnungen betreffen andere Dateien.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* Mutation: nicht nachgerechnet; nur die Angabe im Paketbericht (347 gültig, 0 überlebt).
* Fehlende Grenztests: § 110 Abs 2 mit `offen` und Anhörung; § 115 am 22./23. Juli 2019; die Daten der Befunde 1 bis 4 sind mit den falschen Ergebnissen festgeschrieben oder gar nicht getestet.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `netzGerichtsstand` | § 92b | stimmt |
| `gesellschaftsGerichtsstand` | § 92c | stimmt |
| `cmrGerichtsstand` | § 101 | stimmt |
| `fluggastGerichtsstand` | § 101a | stimmt (jeder Anspruch nach der Verordnung, kein Verbraucher nötig) |
| `streitgenossenAllgemein`, `streitgenossen` | § 93 | stimmt; Rechtsprechung Befunde 6, 16 |
| `hauptintervention`, `gebuehrenklage` | § 94 | stimmt |
| `beiSachlicherUnzustaendigkeit`, `besetzung95` | § 95 | stimmt |
| `widerklage` | § 96 | stimmt (‚dieselben Parteien‘ aus RS0039515); Doc Befund 19 |
| `forderungDerArt`, `fruehererWohnsitz` | § 97 | Text stimmt; Zeitweiche Befund 1 |
| `schifferGerichtsstand` | § 98 | stimmt; Zeitweiche Befund 1 |
| `vermoegensGerichtsstand`, `ortDerForderung`, `ortSeeschiff` | § 99 | stimmt; Zeitweiche Befund 1 |
| `auslaendischesGebilde` | § 99 Abs 3 | Befunde 1, 9 |
| `klageAusEhe` | § 100 | stimmt |
| `wahl` | § 102 | stimmt |
| `bezirksgerichtAmOrt`, `mitVertretungsstelle` | § 103 | stimmt (Lesart zu ‚nicht wirklich aufhält‘ offengelegt) |
| `sachlichAusserStreit` | § 104a | stimmt, Befund 13 |
| `neuesRecht`, `abhandlungsgericht` | § 105 Abs 1 | stimmt; die Fassung 2005 bis 2015 (NOR40046891) ist wortgleich |
| `altesRecht` | § 105 alt | Befund 11 |
| `massnahmegericht` | § 105 Abs 2 bis 4 | stimmt, Befund 13 |
| `neu106`, `alt106`, `gerichtsbarkeit106` | § 106 | stimmt (mit NOR40046892 verglichen); Abs 2 alt (Substitutionsabhandlung) fehlt unter ‚Nicht modelliert‘ |
| `authentizitaetsgericht` | § 107 | stimmt |
| `abstammungNachAbs1`, `abstammungsgerichte`, `abstammungGerichtsbarkeit` | § 108 | stimmt |
| `pflegschaftsgericht` | § 109 | stimmt |
| `rueckfuehrungsgericht`, `verkehrsgericht` | § 109a | stimmt |
| `anerkennungsgericht` (Pflegschaft) | § 109b | Befund 4 |
| `pflegschaftGerichtsbarkeit`, `absehen` | § 110 | stimmt, Befund 14 |
| `bezirksverwaltungsbehoerdeZuHoeren` | § 110 Abs 2 Satz 2 | Befund 5 |
| `uebertragung` | § 111 | Befund 12 |
| `kuratorGericht` | § 112 | stimmt, Befund 13 |
| `legitimationsgericht` | § 113 | stimmt, Befund 21 |
| `adoptionsgericht`, `adoptionsGerichtsbarkeit` | §§ 113a, 113b | stimmt |
| `unterhaltsgericht` | § 114 | Text stimmt; Befunde 3, 8 |
| `angelegenheitenGericht`, `annexGericht`, `eheGerichtsbarkeit` | § 114a | stimmt (vor 2010 `none`, Abs 4 ohne Weiche) |
| `anerkennungsgericht` (Ehe) | § 114a Abs 1 | Befund 2 |
| `kraftlosGericht`, `abs4` | § 115 | Text stimmt; Befund 10 |

## Zusatzfragen

1. **Übergangsrecht.** Am Text geprüft: § 92b, § 101a (BGBl. I Nr. 61/2022, Klagen nach dem 30. April 2022, beide Grenztage in den Sätzen) richtig. § 92c richtig (Umbenennung). § 101 richtig (Art XVI Abs 2 BGBl. I Nr. 128/2004; dazwischen war § 101 aufgehoben, der alte hatte anderen Inhalt). §§ 97 bis 99 falsch (Befund 1). § 100 richtig (`offen` für die Ehe). § 105 bis 107: BGBl. I Nr. 112/2003 Art XXXII § 3 Abs 2 bestätigt; 17. August 2015 mit beiden Grenztagen gerechnet, die Übergangsnorm des ErbRÄG 2015 selbst nicht nachgelesen. § 108: Art XXXII § 3 Abs 1 bestätigt, der alte § 108 regelte etwas anderes, `nichtInKraft` vertretbar. § 114 falsch (Befund 3). § 109a richtig; § 109b falsch (Befund 4). § 114a falsch (Befund 2). § 115 Abs 2a, 2b: Befund 10. §§ 109 bis 111 ohne Weiche: die früheren Texte sind in der Kette gleichlaufend.
2. **§ 92b** kennt nur das schädigende Ereignis, keinen Betreiber- oder Verlegungsort; Verhältnis zu § 83c Befund 20; zu §§ 92a, 104 kein Widerspruch. § 101 und § 101a in Ordnung; abgetretene Ansprüche sind vom Wortlaut ‚Ansprüche nach der Verordnung‘ erfasst, eine Eingabe braucht es nicht.
3. **§ 93.** ‚Materiell‘ ist ständige Linie (RS0035411, RS0113344, 7Ob774/78). Die Reichweite bei Solidarhaftung ist nicht einheitlich (Befund 6). Wegfall der Klage gegen den ersten Beklagten: weder modelliert noch als nicht modelliert genannt; RS0046178 (2Ob747/55) spricht die Frage an, ist nur eine Überschrift, Volltext nicht vorhanden. Abs 2 in Ordnung. §§ 94, 95 Zeitpunkte und § 96 Abs 2 in Ordnung. § 20 EKHG (RS0046740) schließt § 93 aus und ist nur als ‚nicht modelliert‘ vermerkt.
4. **§ 97**: neunzig Tage ab der letzten Lieferung oder Leistung, Forderung des Gewerbetreibenden, Arbeiters oder Privatlehrers, Wochenende `offen`: in Ordnung. ‚vor 2000 offen‘ ist vorsichtig. § 98 in Ordnung.
5. **§ 99**: Voraussetzungen vollständig; Verhältnis als Eingabe richtig (RS0046752 ‚etwa zwanzig Prozent‘, RS0046741 zehn Prozent genügen nicht); Inlandsbezug offengelegt (RS0112696); Abs 2 und 4 in Ordnung. Vorrang EuGVVO für Leser nicht klar (Befund 9).
6. **§§ 100, 102, 103** in Ordnung, Befund 17.
7. **§§ 104a bis 107**: Kette und Todestag in Ordnung; EuErbVO-Vorrang steht unter ‚Nicht modelliert‘; § 106 alt/neu und § 107 in Ordnung; Befunde 11, 13.
8. **§§ 108 bis 112**: Aufenthaltskette in Ordnung. § 110: ‚oder‘ und ‚und‘ stimmen; Übereinkommen sind über `vorrang` erfasst. § 111: wirksam mit Übernahme oder Genehmigung richtig; das Genehmigungsgericht wird nicht berechnet (vertretbar, aber nicht gesagt); offene Anträge Befund 18; Rechtskraft Befund 12. RS0047032 ist eine Regel mit Ausnahme zur Zweckmäßigkeit und gehört zur Eingabe `imInteresse`, zusammen mit RS0047027.
9. **§ 113** Befund 21. § 113b ‚nur‘ richtig gerechnet. § 114: minderjährig/volljährig über die Fallwahl; auf welchen Zeitpunkt es ankommt, sagt das Modul nicht. § 114a: Kette, Partnerschaft (Abs 4 Satz 3), Gerichtsbarkeit in Ordnung bis auf Befund 2.
10. **§ 115**: je Papierart richtig; Abs 2a, 2b Befund 10; zum Kraftloserklärungsgesetz kein Widerspruch gesehen (nur Verfahren, dort nicht modelliert).
11. **AußStrG-Verweise** passen heute: §§ 81 ff (II. Hauptstück, 1. Abschnitt Abstammung), § 131a (Erwachsenenschutz, Nicht-Vertragsstaaten). §§ 143 bis 185 und §§ 153 ff nicht einzeln nachgeschlagen.
12. **Fragen**: Befunde 7, 22, 23. Kurz und verständlich; der praktische Weg fehlt bei allen dreien teilweise (beim Umzug: Übertragung kann man beantragen).
13. **Nicht modelliert**: trägt nicht bei § 115 Übergang (Befund 10) und § 114 `vorrang` (Befund 8). Zu §§ 93, 99, 109, 111: Trefferlisten geholt, 15 Rechtssätze zusätzlich gelesen (RS0046427, RS0035446, RS0035694, RS0046751, RS0046749, RS0046178, RS0046746, RS0046533, RS0046772, RS0046737, RS0131867, RS0130467, RS0128660, RS0127144, RS0046967). Ergebnisändernd: RS0035446 (Befund 6). RS0046967 (Übertragung bei Aufenthalt im Ausland erst, wenn die Fortsetzung nach § 110 Abs 2 geboten ist) wäre bei § 111 nachzutragen. § 109 habe ich nicht gezielt nachgelesen.
14. **Ergebnisarten**: `nichtInKraft` falsch in Befunden 1 bis 3; fehlende Weiche Befund 4; `false` statt `offen` Befund 5. Bei § 114 heißt `keines` bei leerem Pflegschaftsgericht eigentlich fehlende Eingabe. Umkehrschlüsse sind mit `nichtNachDiesemAbsatz` sauber.
15. **@key**: an allen Stellen hängt eine Funktion; `p112/abs1` und `p115/abs3` sind nur durchgereichte Eingaben, `p95/abs1/satz1-2` und `p114a/abs1/satz1` sind gerechnet (Vereinbarung nicht).
16. **Rechtsprechung**: Tabelle unten.
17. **Widersprüche**: zu JN Paket 1 bis 3 keine in den Ergebnissen gefunden; §§ 105/106 decken sich mit § 77 (eigener Satz). Paket 3 schreibt ‚Art. XXXII‘, Paket 4 ‚Art. 32‘ für dasselbe Gesetz. AussStrG, EheG, EPG, ZPO nur stichprobenweise (Suche), kein Widerspruch und keine doppelte Rechnung gesehen. Veröffentlichte Ergebnisse gegen `main`: nur neue Module.
18. Siehe ‚Werkzeuge‘.

## Rechtsprechung

‚passt‘ heißt: Einordnung gegen den Wortlaut des Rechtssatzes geprüft.

| Nummer | Ergebnis |
|---|---|
| RS0134717, RS0134715, RS0046436, RS0046398, RS0046399, RS0116702 | passt |
| RS0119721, RS0119645, RS0046067, RS0046776, RS0046774, RS0046285 | passt (RS0119721 schreibt im RIS ‚19. März 1956‘ statt 19. Mai) |
| RS0116365 | passt (nicht herangezogen; betrifft Art 16 Brüssel I, steht aber unter § 101a) |
| RS0035411, RS0113344, RS0026728, RS0035340, RS0117202, RS0126585, RS0045425, RS0046739, RS0046760, RS0113442, RS0035477, RS0035391, RS0046740, RS0107711, RS0107712, RS0035407, RS0113165 | passt |
| RS0107710 | passt im Wortlaut; Spannung zu RS0026728 und 7Ob774/78 fehlt |
| RS0117283 | passt, lässt aber den Satz zur Handelsgerichtsbarkeit weg (sie zählt nicht zu `unprorogabel`) |
| RS0035440 | **passt nicht** (Befund 6) |
| RS0046744 | **passt nicht** (Befund 16) |
| RS0025475, RS0131419, RS0107422 | passt |
| RS0046765, RS0037833, RS0110790, RS0046775, RS0039515, RS0035349, RS0046782, RS0037687, RS0046563, RS0110475, RS0046764, RS0134860 | passt |
| RS0046752, RS0046741, RS0046756, RS0046790, RS0046786, RS0117750, RS0046728, RS0046914, RS0046884, RS0112696 | passt |
| RS0134535 | passt |
| RS0045041 | **passt nicht** (Befund 17) |
| RS0046807 | Einordnung für die alte Fassung nicht gezogen (Befund 11) |
| RS0047944, RS0046068, RS0046938, RS0046352, RS0099363, RS0133302, RS0102769, RS0046164, RS0107254, RS0047013, RS0123194, RS0046894, RS0046821 | passt |
| RS0046972 | **zu weit** (Befund 18) |
| RS0046909 | Satz passt; ‚nicht gesondert modelliert‘ ist falsch, der Vorrang des Pflegschaftsgerichts ist gerechnet |
| RS0046522, RS0005874 | passt |
| RS0126833 | **fehlt** (Befund 15) |
| RS0120868, RS0121334, RS0119814, RS0125007, RS0124839, RS0046592, RS0116578, RS0116577, RS0046920 | passt |
| RS0045955, RS0045979 | passt |

Volltexte gelesen (ganz oder die tragenden Stellen): 4Ob275/02y, 6Ob236/23h, 4Ob553/75, 7Ob774/78. Die übrigen Einordnungen beruhen auf dem Rechtssatztext.

## Satz für Satz

§ 92b ok (20); § 92c ok; § 93 (6, 16); § 94 ok; § 95 ok; § 96 (19); § 97 (1); § 98 (1); § 99 (1, 9); § 100 ok; § 101 ok; § 101a ok (22); § 102 (17); § 103 ok; § 104a (13); § 105 (11, 13, 23); § 106 ok; § 107 ok; § 108 ok; § 109 ok; § 109a ok; § 109b (4); § 110 (5, 14); § 111 (7, 12, 18); § 112 (13); § 113 (21); § 113a ok; § 113b (15); § 114 (3, 8); § 114a (2); § 115 (10).

## Eigene Mutanten

Keine (laut Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Build, Gate, Mutation, Link-Check; VwGH und VfGH; Volltexte der übrigen Entscheidungen; EuGVVO, Unterhaltsverordnung, KSÜ, EuErbVO am Verordnungstext (Aussagen dazu sind als ‚aus Kenntnis‘ markiert oder stützen sich auf den zitierten Rechtssatz); § 162 ABGB alt.

## RIS-Schreibfehler

RS0119721: ‚19. März 1956‘; RS0046909: ‚Abnahme an Kindesstatt‘; RS0046522: ‚de sich‘.

## Zusammenfassung

| Klasse | Zahl |
|---|---|
| 1 falsches Recht | 7 |
| 2 fehlende Stelle, unehrlicher Ergebnistyp | 5 |
| 3 schwacher Satz | 2 |
| 4 Prosa | 9 |

1. §§ 97 bis 99: `nichtInKraft` vor 1983 falsch.
2. § 114a Anerkennung: `nichtInKraft` vor 2010 falsch.
3. § 114: `nichtInKraft` vor 2005 falsch.
4. § 109b: Gericht für Zeiten ohne Regel.
5. § 110 Abs 2: Anhörung bei `offen` mit `false`.
6. § 93: nicht befolgte Entscheidung als gültiges Beispiel.
7. Frage Umzug: falsch für das Ausland.
8. § 114: angekündigter `vorrang` fehlt.
9. § 99 Abs 3 und EuGVVO.
10. § 115: Übergangsregel 2019.
11. § 105 alt: Zuvorkommen nicht genutzt.
12. § 111: Rechtskraft des Beschlusses.
13. Durchgereichte Eingaben.
14. `dringendeMassnahme` als `Bool`.
15. Platzhalter statt RS0126833.
16. RS0046744 verkürzt.
17. RS0045041 falsch eingeordnet.
18. RS0046972 überdehnt.
19. § 96 und Berichtsaussage zur Widerklage.
20. § 92b/§ 83c: Entscheidung dazu nicht genannt.
21. § 113 läuft leer.
22. Frage Flug: Schwechat, EuGVVO.
23. Frage Verlassenschaft: Gerichtskommissär.

**Urteil: ‚nicht reif‘.** Zu beheben vor dem Merge: 1 bis 7 und 15; die Übrigen sind kleine Korrekturen.

## Erledigung

Alle Befunde am Normtext bzw. an der Entscheidung geprüft. Zahlen nach dem Review.

1. **Erledigt.** §§ 97 bis 99 vor dem 1. Mai 1983 `offen` (frühere Wortlaute nicht im RIS). Test, Modulkopf, Berichtstabelle.
2. **Erledigt.** Anerkennung für die Ehe ab 1. März 2001 gerechnet (`NOR40013447`, gleiche Kette), davor `nichtInKraft` (`NOR12020910` hat
   die Regel nicht), Partnerschaft vor 2010 `nichtInKraft`; neue Eingabe `partnerschaft`.
3. **Erledigt.** § 114 vor 2005 `offen`; `NOR12020909` und `NOR40013446` sind nicht berechnet.
4. **Erledigt.** § 109b vor dem 1. März 2001 `nichtInKraft` (`NOR40013440`); Test umgedreht.
5. **Erledigt.** `bezirksverwaltungsbehoerdeZuHoeren` rechnet aus den Voraussetzungen des Satzes 1 (österreichisches minderjähriges Kind,
   Aufenthalt oder Vermögen im Ausland), unabhängig vom Ergebnis des Absehens.
6. **Trägt nur zum Teil.** 7Ob774/78 im Volltext gelesen: Die Abweichung von 6Ob151/74 stimmt. OGH 5Ob170/21t (4. November 2021, Volltext
   gelesen) sagt aber, dass 7Ob774/78 und 7Ob701/81 zur Rechtslage vor der ZVN 1983 ergangen und überholt sind; heute genügt jede
   Solidarverpflichtung. Die vorgeschlagene Einordnung ‚nur formelle Streitgenossen‘ wurde deshalb nicht übernommen. RS0035440,
   RS0035446 und RS0026728 sind zeitlich eingeordnet, die Spannung (‚Gerichte‘) steht im Modulkopf. 6Ob151/74 ist im RIS nicht als
   Volltext vorhanden.
7. **Erledigt.** Antwort: ‚innerhalb Österreichs‘, Satz zum Ausland (5Ob104/12y), im Beweis `dauer … = offen` bei Abkommen.
8. **Erledigt.** `unterhaltsgericht` nimmt `vorrang` und kann `nachVorrangigemRecht` liefern.
9. **Erledigt.** `auslaendischesGebilde` nimmt `vorrang`; Modulkopf und Befunde sagen, dass gegen Beklagte mit Wohnsitz oder Sitz in der
   EU in der Regel EU-Recht vorgeht. Beleg: 3Ob221/15v (Art. 3 Abs. 1 EuGVVO, Fassung 2000); Art. 5 und 76 nicht zitiert.
10. **Erledigt.** `weiterZustaendigesBezirksgericht`, Eingabe `bezirksgericht2019`, Grenztage 31. Dezember 2018 bis 23. Juli 2019.
    Kundmachung am 22. Juli 2019 am BGBl. gelesen.
11. **Erledigt.** `zuerstBefasst` in `Abhandlung`; nennt die Eingabe keines der Gerichte, bleibt es `offen`.
12. **Erledigt.** `uebertragungZulaessig` (Abs. 1, Interesse) und `uebertragung` (Abs. 2) getrennt; die Genehmigung nach Weigerung
    verlangt den rechtskräftigen Beschluss (RS0128772, RS0047067). Ob die Übernahme vor Rechtskraft wirkt, steht unter Annahmen.
13. **Erledigt.** `massnahmegericht` filtert Sachen, Teile und Erklärende nach Sachangaben, die drei gleichen Zweige sind weg;
    `sachlichAusserStreit` und `kuratorGericht` sind als reiner Verweis gekennzeichnet.
14. **Erledigt.** `dringendeMassnahme` ist `Wertung`.
15. **Erledigt.** RS0126833 eingesetzt; in `JN` kein weiterer Platzhalter.
16. **Erledigt.** Einordnung nennt den ‚erstbeklagten‘ Streitgenossen und 6Ob34/25f (‚eines der Streitgenossen‘).
17. **Erledigt.** RS0045041 als Auslegung einer Schiedsvereinbarung eingeordnet.
18. **Erledigt.** RS0046972 auf die Weigerung beschränkt; RS0047027 und RS0047032 aufgenommen, dazu RS0046967.
19. **Erledigt.** Verweis auf § 104 richtiggestellt; Berichtsaussage zur Widerklage berichtigt.
20. **Erledigt.** 6Ob236/23h und RS0045485 genannt, dazu der Vorbehalt ‚soweit nicht andere gesetzliche Vorschriften bestehen‘ in § 83c.
21. **Erledigt (Stand genannt, Funktion nicht begrenzt).** § 161 ABGB alt bis 31. Jänner 2013, § 162 alt (Begünstigung des Landesfürsten)
    bis zum selben Tag; die Funktion nimmt weiter kein Datum, der Modulkopf sagt, dass § 113 leer läuft.
22. **Erledigt.** Ohne Wien, ‚in dessen Sprengel der Flughafen liegt‘; EU-Recht ohne Artikel.
23. **Erledigt.** Von Amts wegen (im Beweis); der Notar als Gerichtskommissär steht ausdrücklich als nicht bewiesen.

### Alle `nichtInKraft` des Pakets

| Funktion | vor | Grund |
|---|---|---|
| `netzGerichtsstand` | 1. Mai 2022 | Regel neu |
| `fluggastGerichtsstand` | 1. Mai 2022 | § 101a neu |
| `gesellschaftsGerichtsstand` | 1. Mai 1983 | Regel durch die ZVN 1983 neu (Paket 5 prüft den Stichtag selbst) |
| `cmrGerichtsstand` | 1. Jänner 2005 | CMR-Regel neu |
| `klageAusEhe` (nur Partnerschaft) | 1. Jänner 2010 | eingetragene Partnerschaft neu |
| `abstammungNachAbs1`, `abstammungsgerichte` | 1. Jänner 2005 | der alte § 108 regelte die Abhandlung nach Ausländern (`NOR12020899`) |
| `rueckfuehrungsgericht`, `verkehrsgericht` | 1. September 2017 | § 109a war eine Anerkennungsregel |
| `anerkennungsgericht` (Pflegschaft) | 1. März 2001, Erwachsenenschutz 1. November 2013 | Regel neu |
| `massnahmegericht` | Todestag vor 17. August 2015 | § 105 hatte keine Abs. 2 bis 4 (`NOR40046891`) |
| `authentizitaetsgericht` | Todestag vor 17. August 2015 | der alte § 107 regelte anderes (`NOR40046893`) |
| `anerkennungsgericht` (Ehe) | 1. März 2001, Partnerschaft 1. Jänner 2010 | Regel bzw. Partnerschaft neu |

`nichtInKraft` bei §§ 97 bis 99 und § 114 ist entfallen.

### Geänderte Signaturen (nur innerhalb des Branches, nichts davon veröffentlicht)

`auslaendischesGebilde` (+`vorrang`), `unterhaltsgericht` (+`vorrang`; `Ergebnis114` mit `nachVorrangigemRecht` und `offen` statt
`nichtInKraft`), `anerkennungsgericht` in `Familienzustaendigkeit` (+`partnerschaft`), `Bezug110.dringendeMassnahme` (`Wertung`),
`bezirksverwaltungsbehoerdeZuHoeren` (zweite Eingabe `aufenthaltOderVermoegenImAusland`), `uebertragung` (nimmt `beschlussRechtskraeftig`
und `antwort`; `nichtZulaessig` entfällt), neu `uebertragungZulaessig`, `Abhandlung` (+`zuerstBefasst`), `Massnahme` (andere
Argumente), `Antrag` in `Kraftloserklaerung` (+`bezirksgericht2019`), neu `weiterZustaendigesBezirksgericht`, `betroffene`.

### Mutation

Geänderte und neue Definitionen (`--def`), fünf Module: 103 Mutanten, 88 gültig, 88 getötet, 0 überlebt, 15 ungültig.

### Offen

Vorfassungen von §§ 97 bis 99 und § 114 nicht gerechnet; 6Ob151/74 nicht im Volltext; ob § 92b eine ‚andere Vorschrift‘ im Sinn des
§ 83c ist. Kein Gate, kein Vollbau, kein Link-Check über die Gesamtbibliothek. Paket 5 ändert gleichzeitig `Familienzustaendigkeit`
(zusätzliche Schlüssel) und `WahlgerichtsstandNetzUndReise` (Stichtag § 92c): beim Zusammenführen abgleichen.

## Gate

Volles Gate am 23. Dezember 2026 auf `8cd1da81`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
