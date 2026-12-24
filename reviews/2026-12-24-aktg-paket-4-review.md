# Review AktG Paket 4 (§§ 95a bis 127, Zweig aktg-4)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 24. Dezember 2026. Nur gelesen und von Hand gerechnet: kein Bau, keine Mutation, kein Gate.

## Befunde

Pfade relativ zu `AustrianLawLean/`.

### Klasse 1: falsches Recht

1. **§ 98 Abs 2** (`bewilligungErsterAufsichtsrat98`, AktG/AufsichtsratVerantwortung.lean:134). Jede Hauptversammlung außer der Entlastungs-Versammlung ergibt ‚ausgeschlossen‘, auch eine spätere; „kann erst in der Hauptversammlung gefaßt werden“ sagt nur, wann frühestens. Richtig: vorher ausgeschlossen, ab dieser Versammlung zulässig (Eingabe mit drei Zeitlagen: vorher, diese, später).
2. **§ 99 iVm § 84 Abs 4 Satz 1** (`ersatz99`, :153). Ein gesetzmäßiger Beschluss der Hauptversammlung befreit von der Ersatzpflicht gegenüber der Gesellschaft, die Funktion ergibt trotzdem den vollen Schaden. Richtig: diesen Fall als Parameter führen (wie `GmbHG.Haftung25` bei der Weisung), die Sorgfaltsfrage als `Wertung`, den Modulkopf und den **Befund** ‚Wer Sorgfalt nicht beweist, ersetzt den Schaden‘ entsprechend einschränken. Auch die Ansprüche der Gläubiger (§ 84 Abs 5) fehlen ohne Hinweis.
3. **§ 106 Z 5** (`pflichtangaben106`, AktG/EinberufungFristen.lean:325). Die weitergehende Information ist laut Wortlaut nur nötig, wenn die Informationen nicht im Netz zugänglich sind „und die Einberufung keinen entsprechenden Hinweis enthält“; das Modul verlangt sie schon, wenn nur eines fehlt. Richtig: nach dem Wortlaut rechnen (beides fehlt), oder die andere Lesart offen lassen und als Wortlautfrage führen.
4. **§ 262 Abs 48** (`vorschlagendeOrgane108`, `zuWaehlen108`, `fehlendeWahlangaben108`, :369 bis :391; `beilage110`, `mindestsitzAngabe110`, AktG/Aktionaersantraege.lean:178 und :183). § 108 Abs 1 und 2 und § 110 Abs 2 neu gelten für Versammlungen „nach dem 31. Dezember 2026“; die Funktionen antworten schon ab 30. 6. 2026 nach dem Tag der Abfrage mit neuem Recht. Richtig: an den Tag der Versammlung knüpfen (davor `none`), im Modulkopf nennen. Praktische Wirkung klein: die alte Fassung von § 108 verweist auf § 86 Abs 7 und 9 und ist sonst in Abs 1 und 2 gleich aufgebaut; § 110 Abs 2 alt habe ich nicht gelesen.
5. **§ 110 Abs 5** (`vorschlagBeachtlich110`, AktG/Aktionaersantraege.lean:157). Bei nicht börsennotierten Gesellschaften rechnet die Funktion fest mit höchstens 1 % und sieben Werktagen, obwohl Satz 2 dies nur anordnet, „Soweit keine abweichenden Bestimmungen getroffen werden“. Richtig: abweichende Satzungsbestimmung als Eingabe, dann offen oder nach ihr.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **§ 101 Abs 2** (`verjaehrungRechtzeitig101`, AktG/SchaedlicherEinfluss.lean:158). Nach fünf Jahren steht fest ‚nein‘, und das Modul führt zum Beginn keine Rechtsprechung. Zum gleich gebauten § 84 Abs 6: OGH RS0034409 (dort u. a. 6Ob3/15g): »Bei Vorliegen der Voraussetzungen der dreißigjährigen Verjährung nach § 1489 ABGB findet die Verjährung nach § 84 Abs 6 AktG nicht statt.« OGH 6Ob3/15g gibt außerdem 2Ob356/74 wieder, wonach § 84 Abs 6 zum Beginn schweigt und auf § 1489 ABGB (Kenntnis von Schaden und Schädiger) zurückzugreifen ist. Ob das auf § 101 durchschlägt, ist nicht entschieden, soweit ich gelesen habe. Richtig: beides nennen und bei möglicher langer Frist offen antworten; mit `GmbHG.Haftung25` (§ 25 Abs 6) abgleichen.
7. **§ 95a Abs 5** (`bekanntmachungErforderlich95a`, AktG/NahestehendeGeschaefte.lean:206). Modulkopf und Paketbericht sagen, die Zusammenrechnung für die 10-%-Schwelle sei offen, die Funktion nimmt aber nur einen Wert und kann dafür nie offen antworten. Richtig: Einzelwert und Summe übergeben; Einzelwert bis 10 %, Summe darüber → offen. Der Wortlaut (‚eines Geschäfts‘) entscheidet die Frage nicht eindeutig.
8. **§ 118 Abs 4** (`auskunft118`, `imNetzGenuegt118`, AktG/AblaufStimmrecht.lean:228 und :216). Der Verweis „§ 108 Abs. 4 letzter Satz gilt sinngemäß“ (Informationen bleiben einen Monat nach der Versammlung im Netz) ist weder gerechnet noch als nicht modelliert geführt. Richtig: eines von beiden.
9. **§ 111 Abs 3 Satz 2 und § 126 Abs 2 Satz 1** (AktG/TeilnahmeVertretung.lean:107, AktG/AblaufStimmrecht.lean:133). Der Grund ‚Verweist auf §§ 10a Abs 4 und 114 Abs 2‘ trägt nicht, weil § 114 Abs 2 eine Rechtsfolge zum Telefax hat, die hier mitgilt; die ‚Registrierungspflicht‘ bei § 126 bleibt ungerechnet, während die Parallelstelle § 127 Abs 2 Satz 1 gerechnet ist. Richtig: modellieren oder den Grund genau angeben.
10. **§ 114 Abs 1 Satz 4** (`vollmachtOrdnungsgemaess114`, AktG/TeilnahmeVertretung.lean:325). Für den Weg über die Bankerklärung („so genügt es“) ergibt die Funktion false, wenn keine Vollmacht übermittelt wurde. Richtig: den Weg einbeziehen oder die Funktion ausdrücklich auf den anderen Weg beschränken.
11. **§ 100 Abs 2** (`organHaftetMit100`, `beguenstigterHaftetMit100`, AktG/SchaedlicherEinfluss.lean:96 und :107). ‚ausgeschlossen‘ folgt nur aus dem Umkehrschluss (ohne Pflichtwidrigkeit bzw. Vorsatz), das Gesetz sagt kein ‚nur‘; eine Haftung aus anderem Grund bleibt möglich. Richtig: `nichtGeregelt`.
12. **@key ohne Rechnung** (`abschriftPflicht108` § 108 Abs 5 Satz 3, `uebersendungsEnde108` § 108 Abs 5 Satz 1, `unterlagenErgaenzung109` § 109 Abs 2 Satz 4; AktG/EinberufungFristen.lean:437 bis :444, AktG/Aktionaersantraege.lean:143). Satz 3 (Dauer) wird nicht gerechnet; die Übersendungsfrist prüft weder Verlangen noch Entfall bei Zugänglichkeit im Netz; von §§ 108 Abs 3 bis 5 ‚sinngemäß‘ ist nur Abs 3 gerechnet. Richtig: rechnen oder als nicht modelliert führen.

### Klasse 3: schwacher Satz oder Test

13. **§ 13 Abs 6 doppelt** (`werktagAktG`, `werktagVor`, `werktagNach`, AktG/EinberufungFristen.lean:138). `AktG.FormKonzern.werktag13` steht inzwischen auf diesem Zweig (main ist eingemischt); die Aussagen im Paketbericht (reviews/2026-12-24-aktg-paket-4.md:155), die Pakete 1 bis 3 seien nicht auf diesem Stand, sind für die Pakete 1 und 2 überholt. Richtig: zusammenführen (dabei Kalender und Geltungsbeginn von `werktag13` beachten) oder die Übereinstimmung als Satz beweisen; Bericht nachziehen.
14. **Frage Tagesordnungsantrag** (Fragen/Gesellschaften.lean:104). ‚Zusammen mit anderen fünf Prozent‘ klingt, als brauche man stets Mitstreiter; der Satz darunter prüft die erfragte Frist (21./19. Tag) nicht. Richtig: ‚Allein oder zusammen mit anderen mindestens fünf Prozent …‘ und die Frist mitbeweisen.
15. **Frage Auskunft** (Fragen/Gesellschaften.lean:94). ‚Nur aus bestimmten Gründen‘ ist kein klares Ja oder Nein am Anfang. Richtig: ‚Ja, aber nur aus gesetzlich genannten Gründen.‘
16. **Spannungen ohne Art** (Abschnitt ‚Spannungen‘ in allen acht Modulen, 22 Überschriften). Keine trägt **Art:**; reine Wortlautfragen ohne eigenen Rechtssatz gehören nach AGENTS.md Abschnitt 8 unter die fette Einleitung ‚Wortlautfragen‘. `vollmachtFormGewahrt114` (RS0118806) ist der Art nach ‚Novelle‘. Richtig: je Eintrag Art nachtragen oder umhängen.
17. **§ 100 erst ab 1. 8. 2010** (`fassung101`, AktG/SchaedlicherEinfluss.lean:74). Derselbe Stichtag gilt für § 100, der laut RIS seit 1966 unverändert ist; die Funktionen zu § 100 antworten davor `none`. Richtig: eigene Fassung.
18. **Funktionen ohne eigenen Rechtsgehalt** (u. a. `themaErfasst118`, `verguetungspolitikAufsichtsrat98a`, `zuschaltungOrgan116`, `briefwahl102`, `vorabStimmenNichtig126`, `ruhen124`, `vertreterRecht113`, `mindestsitzAngabe110`, `satellitenversammlung102`, `fernteilnahme102`, `fernabstimmung102`, `aufhebungGegenGlaeubiger101`, `beschlussOhneNiederschrift120`). Sie geben im Kern die Eingabe zurück; die Sätze dazu prüfen nur die Schreibweise. Richtig: zusammenfassen oder mit der echten Voraussetzung verbinden.

### Klasse 4: Prosa

19. **AktG/EinberufungFristen.lean:449**: Der 24. Juni 2027 ist nicht Tag `9671` (9671 ist der 24. Juni 2026). Richtig: Jahr oder Tageszahl korrigieren.
20. **AktG/NahestehendeGeschaefte.lean** (Modulkopf): § 262 Abs 41 fehlt (§ 95a ab 10. 6. 2019, anwendbar auf Geschäfte nach dem 31. Juli 2019). Das `none` vor dem 1. 8. 2023 ist vertretbar (§ 262 Abs 45), sollte aber erklärt werden.
21. **AktG/SchaedlicherEinfluss.lean** (Doc zu `ersatzpflicht100`): ‚oder ihrer Aktionäre‘ fehlt. Richtig: ergänzen.

## Werkzeuge

* `tools/stellen.py --streng`: 112/112 Absätze, 240/240 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` (voll und `--nur-fehler`): 0 Fehler, 0 Hinweise; Rechtssatz-Zitate 4 geprüft, 10 nicht prüfbar. Nichts einzuordnen.
* `verify/zitate_gate.py`: 1512 Fehlzitate in 422 Dateien (Bestand 1581), 262 offline übersprungen; keine Zeile zu AktG.
* `verify/kernlogik.py`: 0 harte Verstöße, 3 Warnungen in fremden Dateien.
* Doppelte Sätze und Spannungsnamen: keine Ausgabe.
* Mutation: nicht ausgeführt. Der Paketbericht nennt 919 Mutanten, 824 gültig, 808 getötet, 16 überlebt; nicht nachgeprüft.

## Wortvergleich

‚stimmt‘ heißt: Parameter, und/oder, Ausnahmen, Rechtsfolge, Zahlen und Doc-Text gegen die Stelle gelesen, ohne Befund. ‚Nr‘ verweist auf die Befunde oben.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `massgeblichesGeschaeftsjahr95a` | p95a/abs3/satz2 | stimmt (vorletztes Jahr) |
| `basis95a` | p95a/abs3/satz3 | stimmt |
| `uebersteigt` | Hilfsfunktion | stimmt |
| `summeNichtWesentlicher95a` | p95a/abs3/satz4 | stimmt |
| `ersteUeberschreitungAb` | Hilfsfunktion | stimmt |
| `ersteUeberschreitung95a` | p95a/abs3/satz4 | stimmt |
| `ausnahmeAbs6_95a` | p95a/abs6/satz1 | stimmt |
| `bewertungsteilnahme95a` | p95a/abs6/satz3 | stimmt |
| `ausnahmeAbs7_95a` | p95a/abs7/satz1 (+8) | stimmt (Z 1 bis 5 samt Satzungsvorbehalt) |
| `nicht` | Hilfsfunktion | stimmt |
| `zustimmungErforderlich95a` | p95a/abs1 (+1) | stimmt |
| `bekanntmachungErforderlich95a` | p95a/abs5/satz1 | Abweichung: Nr 7 (Zusammenrechnung kann nicht offen werden) |
| `bekanntmachungRechtzeitig95a` | p95a/abs5/satz1 | stimmt |
| `tochterBekanntmachung95a` | p95a/abs8 | stimmt als Lesart (5 bis 10 % offen) |
| `fehlendeMeldungsangaben95a` | p95a/abs5/satz2 | stimmt |
| `fehlendeInformationen95a` | p95a/abs5/satz3 | stimmt |
| `internetBisEndeGeschaeftsjahr95a` | p95a/abs5/satz4 | stimmt |
| `stimmverbotAufsichtsrat95a` | p95a/abs4/satz1 | stimmt |
| `ausschussUebertragung95a` | p95a/abs4/satz2 | stimmt |
| `vorzulegen96` | p96/abs1/satz1 (+6) | stimmt |
| `fehlendeUnterlagen96` | § 96 Abs 1 | stimmt |
| `pruefungsfristEnde96` | p96/abs1/s1 | stimmt |
| `fehlendeBerichtsangaben96` | p96/abs2/satz1 | stimmt |
| `feststellung96` | p96/abs4 (+1) | stimmt |
| `hauptversammlungRechtzeitig104` | p104/abs1 | stimmt (acht Monate, freier letzter Tag offen) |
| `tagesordnung104` | p104/abs2/satz1 (+6) | stimmt |
| `vertagung104` | p104/abs2/s1/satz3 (+2) | stimmt (10 %, Posten, einmal; Mehrheit auch danach: Lesart) |
| `bindung104` | p104/abs4/satz1 | stimmt |
| `ausschluss104` | p104/abs4/satz2 | stimmt |
| `befugnis97` | p97/abs1 (+1) | stimmt |
| `verguetungZulaessig98` | p98/abs1/satz1 | stimmt |
| `herabsetzung98` | p98/abs1/satz2 | stimmt |
| `bewilligungErsterAufsichtsrat98` | p98/abs2/satz1 (+1) | Abweichung: Nr 1 („erst“ ≠ nur dort) |
| `optionenBericht98` | p98/abs3 | stimmt |
| `verguetungspolitikAufsichtsrat98a` | p98a/t1 | stimmt |
| `ersatz99` | p99/t1 | Abweichung: Nr 2 (§ 84 Abs 4 Satz 1 fehlt) |
| `ersatzpflicht100` | p100/abs1 (+2) | stimmt; Kopfzeile nennt nur die Gesellschaft (Nr 21) |
| `organHaftetMit100` | p100/abs2/satz1 | Abweichung: Nr 11 (ausgeschlossen aus Umkehrschluss) |
| `beguenstigterHaftetMit100` | p100/abs2/satz2 | Abweichung: Nr 11 |
| `aufhebung100` | p100/abs4 | stimmt (fünf Jahre, Zustimmung, 20 %, Insolvenzvergleich) |
| `mittelbarerAktionaersschaden100` | OGH RS0029390 (zu §§ 100, 101) | stimmt |
| `glaeubigerAnspruch101` | p101/abs1/satz1 | stimmt |
| `aufhebungGegenGlaeubiger101` | p101/abs1/satz2 | stimmt |
| `ausuebung101` | p101/abs1/satz3 | stimmt |
| `verjaehrungRechtzeitig101` | p101/abs2 | Abweichung: Nr 6 (Beginn, 30 Jahre) |
| `werktagAktG` | § 13 Abs 6 AktG | stimmt, aber doppelt (Nr 13) |
| `werktagVor` | Hilfsfunktion | stimmt, doppelt (Nr 13) |
| `werktagNach` | Hilfsfunktion | stimmt, doppelt (Nr 13) |
| `tagVorVersammlung` | ‚am …ten Tag vor der Hauptversammlung‘ | stimmt |
| `einberufungsTage107` | p107/abs1 | stimmt |
| `einberufungsEnde107` | § 107 Abs 1 | stimmt |
| `einberufungRechtzeitig107` | p107/abs1 | stimmt |
| `wegZulaessig107` | p107/abs2/satz1 (+2) | stimmt |
| `bekanntmachungstag107` | p107/abs2/satz2 | stimmt |
| `euVerbreitungPflicht107` | p107/abs3/satz1 (+1) | stimmt |
| `verbreitungErfuellt107` | p107/abs3/satz2 (+1) | stimmt |
| `gesellschaftInKenntnisSetzen107` | p107/abs4 | stimmt |
| `zeitplan` | Zeitplan zur Hauptversammlung | stimmt (Tage nachgerechnet) |
| `pflichtangaben106` | p106/t1/satz1 (+13) | Abweichung: Nr 3 (Z 5 „und“) |
| `fehlendeAngaben106` | § 106 | wie pflichtangaben106 (Nr 3) |
| `vorschlagendeOrgane108` | p108/abs1/satz1 (+1) | stimmt im Wortlaut; Übergang Nr 4 |
| `zuWaehlen108` | p108/abs2/satz1 | stimmt; Übergang Nr 4 |
| `fehlendeWahlangaben108` | p108/abs2/satz2 (+1) | stimmt; Übergang Nr 4 |
| `unterlagen108Abs3` | p108/abs3/satz1 (+4) | stimmt |
| `internetUnterlagen108Abs4` | p108/abs4/satz1 (+4) | stimmt |
| `internetBis108` | p108/abs4/s1 | stimmt |
| `abschriftPflicht108` | p108/abs5/satz1 (+2) | stimmt; Satz 3 nicht gerechnet (Nr 12) |
| `uebersendungsEnde108` | p108/abs5/satz1 | nur Datum; Voraussetzungen und Entfall nicht geprüft (Nr 12) |
| `schwellePromille` | Hilfsfunktion | stimmt |
| `antragsrecht109` | p109/abs1/satz1 (+2) | stimmt |
| `verlangenBeachtlich109` | p109/abs1/satz1 (+2) | stimmt |
| `ergaenzteTagesordnungEnde109` | p109/abs2/satz2 (+1) | stimmt (strengere Frist bei Börsennotierung) |
| `unterlagenErgaenzung109` | p109/abs2/satz4 | nur Abs 3 gerechnet (Nr 12) |
| `vorschlagBeachtlich110` | p110/abs1/satz1 (+4) | Abweichung: Nr 5 (nicht börsennotiert) |
| `zugaenglichZeitraum110` | p110/abs1/satz4 (+1) | stimmt |
| `beilage110` | p110/abs2/satz1 | stimmt; Übergang Nr 4 |
| `mindestsitzAngabe110` | p110/abs2/satz2 | stimmt; Übergang Nr 4 |
| `telefaxZulaessig110` | p110/abs3/satz2 | stimmt |
| `nichtZugaenglichZuMachen110` | p110/abs4/satz1 (+5) | stimmt |
| `begruendungNichtZugaenglich110` | p110/abs4/s1/satz1 | stimmt |
| `zusammenfassenErlaubt110` | p110/abs4/s1/satz2 | stimmt |
| `haftungFuerBekanntmachung110` | p110/abs6 | stimmt |
| `ortZulaessig102` | p102/abs2/satz1 (+1) | stimmt |
| `elektronischeTeilnahme102` | p102/abs3/satz1 (+1) | stimmt |
| `satellitenversammlung102` | p102/abs3/z1 | stimmt |
| `fernteilnahme102` | p102/abs3/z2 | stimmt |
| `fernabstimmung102` | p102/abs3/z3 | stimmt |
| `uebertragung102` | p102/abs4/satz1 (+1) | stimmt |
| `unterbrechungPflicht102` | p102/abs5/satz1 | stimmt |
| `anspruchAusStoerung102` | p102/abs5/satz2 | stimmt |
| `briefwahl102` | p102/abs6 | stimmt |
| `beschlussZustaendig103` | p103/abs1 | stimmt |
| `geschaeftsfuehrungsfrage103` | p103/abs2 | stimmt |
| `regelnDerBoersennotierten111` | p111/abs5 | stimmt |
| `stand111` | p111/abs1/satz1 (+1) | stimmt |
| `haeltZumStand` | Hilfsfunktion | stimmt |
| `berechtigt111` | p111/abs1/satz1 | stimmt |
| `anmeldeschluss111` | Hilfsfunktion | stimmt |
| `depotbestaetigungRechtzeitig111` | p111/abs2 | stimmt |
| `anmeldungNamensaktien111` | p111/abs3/satz1 | stimmt |
| `gesonderteAnmeldung111` | p111/abs4 (+1) | stimmt |
| `stand112` | p112/abs1/satz1 | stimmt |
| `zulassungNachAnmeldung112` | p112/abs3 | stimmt |
| `vertreterRecht113` | p113/abs1/satz1 | stimmt |
| `vertreterBeschraenkung113` | p113/abs2 | stimmt |
| `organStimmrechtsvertretung113` | p113/abs3 | stimmt |
| `vollmachtFormGewahrt114` | p114/abs1/satz1 (+2) | stimmt |
| `vollmachtOrdnungsgemaess114` | p114/abs1/satz1 (+1) | Abweichung: Nr 10 (Weg über die Bank) |
| `bankErklaerungGenuegt114` | p114/abs1/satz4 | stimmt |
| `telefaxVollmacht114` | p114/abs2/satz2 | stimmt |
| `formularZwang114` | p114/abs3 | stimmt |
| `stimmrechtAusAktien115` | p115/t1 | stimmt |
| `leitung116` | p116/abs1 | stimmt |
| `zuschaltungOrgan116` | p116/abs2/satz2 | stimmt |
| `fehlendeAngaben117` | p117/t1/satz1 | stimmt |
| `verzeichnisRechtzeitig117` | p117/t1/satz2 | stimmt |
| `themaErfasst118` | p118/abs1/satz1 (+2) | stimmt |
| `imNetzGenuegt118` | p118/abs4/satz1 | sieben Tage stimmen; Nr 8 |
| `auskunft118` | p118/abs1/satz1 (+4) | Abweichung: Nr 8 (Verweis auf § 108 Abs 4 letzter Satz) |
| `grundHinweis118` | p118/abs4/satz2 | stimmt |
| `antragsberechtigt119` | p119/abs1/satz1 | stimmt |
| `beschlussZulaessig119` | p119/abs1/satz2 (+1) | stimmt |
| `abstimmungUeberVorschlag119` | p119/abs2 | stimmt |
| `zuerstAbzustimmen119` | p119/abs3/satz1 | stimmt |
| `reihenfolge119` | p119/abs3/satz2 | stimmt |
| `stimmverfahren122` | p122/t1/satz1 (+1) | stimmt |
| `beschlussOhneNiederschrift120` | p120/abs1 | stimmt |
| `fehlendeAngaben120` | p120/abs2 | stimmt |
| `fehlendeAnlagen120` | p120/abs3/satz1 (+3) | stimmt |
| `stimmen123` | p123/abs1 (+4) | stimmt (Abs 1 bis 4, mit Zahlen geprüft) |
| `nurFuerGattungZulaessig123` | p123/abs5 | stimmt |
| `ruhen124` | p124/t1 | stimmt |
| `stimmverbot125` | p125/t1/satz1 (+1) | stimmt (beide Sätze, drei Beschlussarten) |
| `fernstimmeRechtzeitig126` | p126/abs1/satz1 (+1) | stimmt |
| `widerrufFernstimme126` | p126/abs1/satz3 | stimmt |
| `formularVollstaendig126` | p126/abs4/satz1 (+1) | stimmt |
| `vorabStimmenNichtig126` | p126/abs4/satz2 (+1) | stimmt |
| `briefstimmeFormGewahrt127` | p127/abs1/satz1 (+1) | stimmt |
| `fehlendeSatzungsregeln127` | p127/abs1/satz3 (+1) | stimmt |
| `briefstimmeRechtzeitig127` | p127/abs1/satz4 | stimmt |
| `angabenZumStimmzettel127` | p127/abs2/satz1 | stimmt |

## Zusatzfragen

1. **§ 95a:** Nur börsennotiert: stimmt. 5 % und 10 % als ‚übersteigt‘: genau die Schwelle zählt nicht. Maßgeblich ist der Abschluss des vorletzten Jahres: Bei einem Geschäft 2027 ist es der Abschluss 2025 (der 2026 vorgelegt wurde); stimmt. Zusammenrechnung im Geschäftsjahr mit derselben Person: Bei Basis 200 Mio. € und Geschäften von 4, 4 und 3 Mio. € löst das dritte aus. Zur 10-%-Schwelle Nr 7. Ausnahmen Abs 6 und 7 samt Satzungsvorbehalt stimmen. Abs 8: zwischen 5 und 10 % offen ist vertretbar. Geltungsbeginn Nr 20.
2. **§§ 96, 104:** Zwei Monate (31. 12. 2026 → 28. 2. 2027 ist Sonntag → 1. 3. 2027), Feststellung, acht Monate, Tagesordnung Z 1 bis 5 mit Bedingungen, Vertagung, Bindung, Ausschluss nur nach Satzung: stimmt.
3. **§§ 97 bis 101:** Vertretung und Herabsetzung stimmen. § 98 Abs 2: Nr 1. § 99: Nr 2; der Grundfall wird aus `Grundzuege.vorstandHaftet` verwendet, nicht doppelt gerechnet. § 100: Vorsatz, Stimmrechtsausnahme, Verzicht und Vergleich (fünf Jahre, Zustimmung, 20 %, zahlungsunfähig oder überschuldet) stimmen; Mithaftung Nr 11. § 101: Gläubigeranspruch stimmt, Verjährung Nr 6.
4. **§§ 106 bis 108:** Eigene Beispiele (Versammlung → 28. / 21. Tag / Nachweisstichtag / 7. Werktag / 3. Werktag): Mi 3. 2. 2027 → 6. 1. (Feiertag, daher 5./6. 1. offen) / 13. 1. / 24. 1. (Sonntag, keine Verschiebung) / 25. 1. / 29. 1. Mi 28. 4. 2027 → 31. 3. / 7. 4. / 18. 4. / 19. 4. / 23. 4. Mi 15. 9. 2027 → 18. 8. / 25. 8. / 5. 9. / 6. 9. / 10. 9. Zur Verschiebung an Sonn- und Feiertagen fand das Modul keine Rechtsprechung; Materialien zum AktRÄG 2009 habe ich nicht geprüft, das Offenlassen bleibt daher unbelegt, aber vorsichtig. Wege, Satzung und Unterlagen stimmen; Folgen eines Mangels werden nicht behauptet. § 106: Nr 3; dass der Nachweis der Aktionärseigenschaft nur bei Börsennotierung verlangt wird, ist eine Wortlautfrage und sollte so geführt werden.
5. **§§ 109, 110:** 5 % und 1 %, drei Monate nur bei § 109 (bei § 110 verlangt der Wortlaut keine Haltedauer), 21./19./14. Tag, 7./2. Werktag, Ablehnungsgründe Z 1 bis 5 und 5000 Zeichen stimmen (bei `nimmtNichtTeil` fehlt nur die Benennung ‚nicht vertreten‘). Die Ergänzungsfrist kann praktisch nie offen werden, weil beide Lesarten denselben Tag ergeben. Nicht börsennotiert: Nr 5.
6. **§§ 102, 103, 111 bis 115:** Ort, Nachweisstichtag, Depotbestätigung bis zum dritten Werktag, Namensaktien, § 112, Vollmacht (Textform, Widerruf; RS0118806 passt, durch die Novelle überholt), § 113 und § 115 stimmen; Bankweg Nr 10. § 103 Abs 1 ‚ausgeschlossen‘ aus ‚ausdrücklich‘ ist vertretbar und als Frage offengelegt.
7. **§§ 116 bis 127:** Verweigerungsgründe und sieben Tage stimmen (Nr 8). Beschluss ohne Ankündigung entspricht § 105 Abs 5. Niederschrift und Höchststimmrecht stimmen. § 123 mit Zahlen: Ausgabebetrag 10 €, Mindesteinlage 2,50 €, Aktien mit 2,50 / 2,50 / 5 € eingezahlt, keine voll: 4 Stimmen, richtig. § 125: beide Sätze und die drei Beschlussarten stimmen; Unterschied zu § 39 Abs 4 GmbHG: Dort ist auch bei Vorteilszuwendung und Rechtsgeschäft mit dem Gesellschafter das Stimmrecht ausgeschlossen, § 125 AktG nennt nur Entlastung, Befreiung von einer Verbindlichkeit und Geltendmachung eines Anspruchs (dafür ausdrücklich auch keine Ausübung durch andere); das Modul überträgt die weiteren GmbH-Fälle richtigerweise nicht. Fern- und Briefabstimmung stimmen bis auf Nr 9.
8. **Drei Fragen:** ‚Aktienverkauf vor der Hauptversammlung‘ ist richtig, beginnt für die börsennotierte mit Ja und nennt die andere. ‚Auskunft‘: Inhalt richtig, Einstieg Nr 15; das verbundene Unternehmen fehlt. ‚Tagesordnungsantrag‘: Nr 14. Eine Doppelung habe ich nicht gesehen.
9. **Verhältnis zum Bestand:** `antragsrecht109`, `einfacheMehrheit`, `vorstandHaftet` werden wiederverwendet. Doppelt: Werktag (Nr 13), Verjährung § 25 Abs 6 GmbHG / § 101 uneinheitlich (Nr 6), § 84 Abs 4 (Nr 2). Paket 3 steht nur als Eingabe in der Schnittstelle (§ 95 Abs 5 als Bool, §§ 78a ff, § 86, § 87). UGB nur Eingaben. `GmbHG.Aufsichtsrat30h` überschneidet sich nicht. Zum Bool: `ersatz99` und die Stabilitätsmaßnahme nach der CRR verlangen an sich eine Wertung.
10. **Rechenproben:** je Modul oben bzw. hier: §§ 99/101: Forderung 80 000, erlangbar 50 000, Schaden 20 000 → 20 000; `ersatz99` mit Verletzung ohne Beweis und 1 000 000 → 1 000 000. §§ 109/110 am 15. 9. 2027: Ergänzung der Tagesordnung börsennotiert bis 27. 8. (2. Werktag nach dem 25. 8.). §§ 95a, 96, 107, 123 siehe oben. §§ 111 bis 115: Stand zum Nachweisstichtag: Erwerb wirkt ab dem Stichtag, Verkauf nach seinem Ende schadet nicht; so gerechnet.
11. **Nicht modellierte Stellen:** durchgesehen; nicht tragend sind die zwei in Nr 9, dazu fehlen die Stellen aus Nr 8 und Nr 12.
12. **Ergebnisarten:** Nr 1, 5, 6, 7, 11 (Ausschluss oder ‚nein‘, wo offen oder nicht geregelt richtig wäre), Nr 2 und 9 (Wertung), Nr 18 (Echo). Tote Parameter sind mir nicht aufgefallen.
13. **@key:** Nr 12; sonst wird an den Stellen gerechnet.
14. Siehe Frage 9.
15. **Übergang:** Vor den Fassungen antwortet das Modell `none`. § 262 Abs 48: Nr 4; § 262 Abs 41: Nr 20; § 262 Abs 47 (NaBeG, §§ 96, 104 Abs 1, 108 Abs 3) ohne Geschäftsjahresregel, kein Befund.
16. **Werkzeuge:** siehe oben. Fehlende Grenztests: die Fälle in Nr 1, 3, 5 und 7. Spannungen Nr 16. Jeder Modulkopf hat **Befunde**.

## Rechtsprechung

| Rechtssatz / Entscheidung | Einordnung |
|---|---|
| OGH RS0122186 | passt |
| OGH RS0049403, RS0049309 | passt |
| OGH RS0029390 (2Ob591/94) | passt |
| OGH RS0123708, RS0127549 | passt |
| OGH 6Ob221/16t | Zitat richtig |
| OGH 6Ob65/24p | passt |
| OGH RS0129740, RS0118806 | passt |
| RS0123705, RS0107912, RS0049346, RS0116173, RS0049372, RS0121481 | nicht geprüft |
| RS0115320, RS0115322, RS0121477, RS0121479, RS0117441, RS0121480, RS0049364 und die übrigen Entscheidungen in den Modulköpfen | nicht geprüft (teils zur alten Zählung, nicht gerechnet) |

VwGH/VfGH nachgeholt (nur Rechtssatzlisten): § 98 AktG VwGH zwei Treffer (Einkommensteuer), § 118 VwGH einer (Gerichtsgebühren/Firmenbuch), § 118 VfGH einer (1964, steuerlich); §§ 108 und 110 keine, § 98 VfGH keine. Volltexte nicht gelesen; nach den Normzeilen berührt keiner ein Rechenergebnis.

Zahl der Entscheidungsabrufe: 16, also einer über der Grenze von 15.

## Satz für Satz

Geprüft: §§ 95a, 96, 97, 98, 98a, 99, 100, 101, 102, 103, 104, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 122, 123, 124, 125, 126, 127 über die Funktionen (Tabelle). Befunde bei §§ 95a, 98, 99, 100, 101, 106, 108, 109, 110, 111, 114, 118, 126; der Rest ohne.

## Eigene Mutanten

Keine (laut Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Bau, Beweise, Mutation, Gate.
* Materialien (AktRÄG 2009), alte Fassung von § 110 Abs 2.
* Die oben als ‚nicht geprüft‘ genannten Rechtssätze; Volltexte der VwGH/VfGH-Treffer.
* Paket 3 über die Schnittstelle hinaus.

## Ergebnis

Klasse 1: 5. Klasse 2: 7. Klasse 3: 6. Klasse 4: 3.

1. § 98 Abs 2: spätere Versammlung zu Unrecht ausgeschlossen.
2. § 99: Befreiung durch Hauptversammlungsbeschluss fehlt.
3. § 106 Z 5: ‚und‘ als ‚oder‘ gerechnet.
4. § 262 Abs 48: neues Recht vor seiner Anwendbarkeit.
5. § 110 Abs 5: abweichende Satzung fehlt.
6. § 101 Abs 2: ‚nein‘ trotz möglicher langer Frist.
7. § 95a Abs 5: offene Frage nicht als offen rechenbar.
8. § 118 Abs 4: Verweis auf § 108 Abs 4 fehlt.
9. §§ 111 Abs 3, 126 Abs 2: Nicht-modelliert-Gründe tragen nicht.
10. § 114 Abs 1 Satz 4: Bankweg ergibt false.
11. § 100 Abs 2: Umkehrschluss.
12. §§ 108 Abs 5, 109 Abs 2: @key ohne Rechnung.
13. Werktag doppelt, Paketbericht überholt.
14. Frage Tagesordnungsantrag: Formulierung und Satz.
15. Frage Auskunft: kein Ja/Nein.
16. Spannungen ohne Art.
17. § 100 erst ab 2010.
18. Echo-Funktionen.
19. Falsche Tageszahl im Doc-Text.
20. § 262 Abs 41 nicht genannt.
21. Doc zu § 100: ‚Aktionäre‘ fehlt.

**Urteil: nach kleinem Fix.** Die fünf Fehler sind örtlich begrenzt und vor dem Merge zu beheben.

## Erledigung

Alle 21 Befunde am Normtext nachgeprüft; alle tragen. Pfade relativ zu `AustrianLawLean/AktG/`.

### Klasse 1

1. `bewilligungErsterAufsichtsrat98` nimmt die Zeitlage (vor, in, nach der Entlastungs-Versammlung): vorher ausgeschlossen, in dieser und jeder späteren zulässig.
2. `ersatz99` führt Sorgfaltsbeweis und gesetzmäßigen Beschluss der Hauptversammlung (§ 84 Abs 4 Satz 1) als `Wertung`; Ergebnis Betrag oder offen. Satz 2 (Billigung durch den Aufsichtsrat befreit nicht) braucht keine Eingabe. Neu: `glaeubigerAnspruch99` (§ 84 Abs 5). `Grundzuege.vorstandHaftet` rechnet nur § 84 Abs 2 und führt den Ausschluss nach Abs 4 als nicht modelliert; dort nichts geändert, im Modulkopf von `AufsichtsratVerantwortung` genannt.
3. `pflichtangaben106`: die weitergehende Information ist nur verlangt, wenn beides fehlt (Satzbau am HTML geprüft); Lage106 führt Netz und Hinweis getrennt.
4. `vorschlagendeOrgane108`, `zuWaehlen108`, `fehlendeWahlangaben108`, `beilage110` hängen am Tag der Versammlung und antworten davor `none` (die alte Fassung verweist auf andere Absätze des § 86). `mindestsitzAngabe110` ist in `beilage110` aufgegangen. § 262 Abs 48 nennt aus diesem Paket nur §§ 108 und 110; Grenztage geprüft.
5. `vorschlagBeachtlich110` nimmt die abweichende Satzungsbestimmung als `Option Wertung`; ihr Inhalt entscheidet.

### Klasse 2

6. `verjaehrungRechtzeitig101`: ohne Kenntnisdatum offen, innerhalb von fünf Jahren ja, danach nein nur bei verneinter Straftat (§ 1489 Satz 2 ABGB), sonst offen. RS0034409 und 6Ob3/15g im Volltext gelesen; Spannung (Art: Analogie) im Modulkopf. Vergleich: `GmbHG.Haftung25.klageRechtzeitig25` antwortet nach fünf Jahren ab Kenntnis mit ‚nein‘, auch wenn eine Straftat in Frage käme; dort nichts geändert (außerhalb dieses Pakets, siehe Offenes). `Gruendungshaftung39` (§ 44) zählt ab der Eintragung und verdrängt nach RS0128185 beide Fristen des § 1489: anderer Wortlaut, andere Antwort.
7. `bekanntmachungErforderlich95a` nimmt Einzelwert und Summe; nur die Summe über 10 % ergibt offen.
8. Neu `fragenImNetzBis118` (ein Monat nach der Versammlung).
9. Neu `anmeldungSpracheAnzunehmen111`, `telefaxAnmeldung111` und `fehlendeRegistrierung126`.
10. `vollmachtOrdnungsgemaess114` kennt den Weg über die Bankerklärung.
11. `organHaftetMit100`, `beguenstigterHaftetMit100`: sonst `nichtGeregelt`.
12. § 108 Abs 5 Satz 3 an `internetBis108`; `uebersendungsEnde108` prüft Verlangen und Zugänglichkeit im Netz; `unterlagenErgaenzung109` rechnet Abs 3 bis 5.

### Klasse 3

13. Die Werktagzählung liegt in `FormKonzern.werktagKern13`; `werktag13` und `werktagAktG` bauen darauf (Satz `werktag_wie_13`). Ergebnis von `werktag13` unverändert.
14. Frage Tagesordnungsantrag: neue Antwort, der Satz prüft den 21. und 19. Tag.
15. Frage Auskunft: ‚Ja, aber nur aus gesetzlich genannten Gründen‘, mit verbundenem Unternehmen.
16. Zwei Spannungen mit Art (Widerruf der Vollmacht: Novelle; Verjährung § 101: Analogie), alles Übrige unter ‚Wortlautfragen‘.
17. § 100 antwortet ab 1966 (`fassung100`).
18. Gestrichen und als nicht modelliert geführt, wo nichts zu rechnen ist, oder zusammengefasst: `teilnahmeform102` mit `hatMerkmale102` statt fünf Funktionen, `auskunft118` mit dem Konzernabschluss statt `themaErfasst118`, `niederschrift120`, `stimmverbot125` mit § 124, `fernstimmeWirksam126`, `briefstimmeWirksam127`; `aufhebungGegenGlaeubiger101`, `verguetungspolitikAufsichtsrat98a`, `zuschaltungOrgan116`, `vertreterRecht113` entfallen.

### Klasse 4

19. Tageszahl gestrichen.
20. § 262 Abs 41 und 45 im Modulkopf.
21. ‚oder ihrer Aktionäre‘ ergänzt.

### Offenes

* `GmbHG.Haftung25`: Verhältnis von § 25 Abs 6 GmbHG zur langen Frist des § 1489 Satz 2 ABGB prüfen.
* `Grundzuege.vorstandHaftet`: § 84 Abs 4 bleibt dort nicht modelliert.

### Geänderte Ergebnisse

Keine veröffentlichten: die geänderten Funktionen des Pakets sind neu, `werktag13` rechnet wie zuvor. Keine CORRECTIONS-Zeile.

### Mutation

909 Mutanten, 822 gültig, 801 getötet, 21 überlebt (gleichwertig oder Testwert), 87 ungültig. Einzelheiten im Paketbericht.
