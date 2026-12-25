# Review GewO 1994, Paket 5 (§§ 100 bis 129)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft wurde der Diff des Paket-Zweigs gegen main (neun Module, fünf Fragen, drei Fehlerseiten, Paketbericht). Nichts gebaut, keine Mutation, kein Gate, im Arbeitsbaum nichts geändert.

**Urteil: nicht reif.** 8 Befunde der Klasse 1, 9 der Klasse 2, 3 der Klasse 3, 10 der Klasse 4. Die meisten sind klein zu beheben; die Klasse-1-Befunde ändern aber Ergebnisse oder Aussagen.

## Befunde

### Klasse 1: falsches Recht

1. **§ 111 Abs 2** (`10007517/p111/abs2`), GewO/Gastgewerbe111.lean:180. `einstufung` wendet jede Befreiung auf jede Tätigkeit an: Beherbergung mit dem Fall ‚Kleinbetrieb‘ (acht Plätze) ergibt ‚ohne Befähigungsnachweis‘, obwohl Z 3 keine Beherbergung deckt (ebenso Omnibus, Automat). Richtig: die Befreiung nur für die Tätigkeit zulassen, die die jeweilige Ziffer nennt.
2. **§ 127b** (`10007517/p127b/t1`), GewO/Reisebuero126.lean:237. Name, Doc-Text, Befund und Satz sagen, der Vermittler stehe bzw. hafte wie ein Veranstalter. Die Stelle legt ihm nur die Pflichten nach § 127 Abs 2 auf (Sicherung und Verzeichnis), keine Haftung gegenüber Reisenden. Richtig: auf diese Pflichten beschränken und umbenennen.
3. **§ 118 Abs 3** (`10007517/p118/abs3`), Fragen/Gewerbe.lean:297 (Docstring darüber). ‚Außergerichtlich darf das Büro Sie mahnen‘ gilt nicht für bestrittene deliktische Schadenersatzforderungen ohne Vertrag. Richtig: diese Ausnahme in einem Halbsatz nennen.
4. **§ 124 Satz 1** (`10007517/p124/t1/satz1`), GewO/Rauchfangkehrer120.lean:368. `wechselberichtErfuellt` verlangt keine Schriftform; ein mündlicher Bericht erfüllt die Funktion. Richtig: Eingabe `schriftlich`.
5. **§ 121 Abs 1a** (`10007517/p121/abs1a/z1`), GewO/Rauchfangkehrer120.lean:89 und :217. Der Befund sagt ‚Niemand darf in mehr als zwei Kehrgebieten tätig sein‘, `kehrgebietSchrankeErfuellt` hat keine Art der Tätigkeit. Die Schranke gilt nur für sicherheitsrelevante Tätigkeiten. Richtig: `Art120` als Parameter, Befund einschränken.
6. **§ 107 Abs 5 Satz 2** (`10007517/p107/abs5/satz2`), GewO/GesundheitGift104.lean:197. Ohne Anhörung der Landespolizeidirektion liefert die Funktion ‚nicht erteilbar‘. Die Stelle ordnet nur eine Anhörung an und knüpft daran keine Rechtsfolge. Richtig: Parameter streichen oder eigene Pflicht-Funktion.
7. **§ 117** (Modulkopf), GewO/Immobilien117.lean:58. Zu Ra 2024/04/0305 steht, der Tag des Einlangens gelte als Tag der Eintragung. Der Rechtssatz sagt, er begründe »den Tag der Anmeldung«. Richtig: ‚Tag der Anmeldung‘.
8. **§ 101 Abs 3** (`10007517/p101/abs3`), GewO/Bestattung101.lean:104. Religiöse Feiern ergeben `nebenrecht`, laut Typ also ein Zusatzrecht derer, die das Gewerbe ausüben. Abs 3 ist eine Vorbehaltsklausel zugunsten der Kirchen und Religionsgemeinschaften. Richtig: ein Ausgang ‚braucht das Gewerbe nicht, Rechte bleiben unberührt‘.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

9. **§§ 100, 109 Abs 3, 117** (`10007517/p100/abs1`, `p109/abs3`, `p117/abs2`), GewO/Handwerk100.lean:165 und :374, GewO/Immobilien117.lean:150. Kerntätigkeiten (Brunnen bauen, Piercen durch Kosmetik, Makeln, Verwalten, Bauvorhaben abwickeln) ergeben `nebenrecht`. Das Modell sagt damit nirgends, dass sie das Gewerbe brauchen oder zu ihm gehören. Richtig: eigener Wert ‚gehört zum Gewerbe‘ oder `brauchtGewerbe`, wo § 94 das trägt.
10. **§ 126 Abs 1 Satz 1** (`10007517/p126/abs1/satz1`), GewO/Reisebuero126.lean:142. Pauschalreisen ergeben immer `brauchtGewerbe`; der Gastwirt nach § 111 Abs 4 Z 3 (‚unbeschadet‘) kommt nicht vor und widerspricht `gastNebenrecht`. Richtig: Fall oder Eingabe für den Gastgewerbetreibenden.
11. **§§ 101 Abs 2, 109 Abs 2** (`10007517/p101/abs2/satz2`, `p109/abs2/satz1`, `p109/abs2/s1/satz2`), GewO/Bestattung101.lean:100, GewO/Handwerk100.lean:437. ‚Darf nur‘ und ‚dürfen nicht mehr‘ sind Verbote; unbefähigte Thanatopraxie und nicht privilegierte Fußpflege durch Friseure ergeben aber `ausDieserStelleNicht`. Richtig: ein Verbot ausdrücken.
12. **§§ 111 Abs 5 Satz 1, 123 Abs 3 Satz 1** (`10007517/p111/abs5/satz1`, `p123/abs3/satz1`), GewO/Gastgewerbe111.lean:266, GewO/Rauchfangkehrer120.lean:322. Beide @key stehen an Funktionen, die den Satz nicht rechnen (Bezeichnung der Betriebsart bei der Anmeldung; Pflicht zur Ausführung im Kehrgebiet). Richtig: modellieren oder als nicht modelliert führen.
13. **§ 113 Abs 8** (`10007517/p113/abs8`), GewO/Sperrstunde113.lean:212. Die Ausnahmen für Z 1 bis 6 greifen nur in `absatzAnwendbar`; `waehrendSperrzeit` und die übrigen Funktionen antworten für Omnibus und Automat mit den Verboten. Richtig: Art als Eingabe oder Einschränkung im Doc-Text.
14. **§ 114 Satz 1** (`10007517/p114/t1/satz1`), GewO/Gastgewerbe111.lean:423. Für Tage ab 2008 wird mit den heutigen, undatierten Jugendschutzgesetzen geantwortet; bis Ende 2018 galten in mehreren Ländern andere Grenzen. Richtig: vor dem Stand des Jugendschutzmodells `none`.
15. **§ 124 Satz 2** (`10007517/p124/t1/satz2`), GewO/Rauchfangkehrer120.lean:359. `wechselZulaessig` verneint den Wechsel bei mehr als zwei Rauchfangkehrern im anderen Kehrgebiet. Die Stelle sagt nur, wann der Wechsel ‚jedenfalls‘ zulässig ist, und VwGH 27.10.2014, Ro 2014/04/0061, sieht für den Kunden in § 124 Satz 2 nur zeitliche Schranken (»alleine in zeitlicher Hinsicht«); ob der neue Rauchfangkehrer dort arbeiten darf, hat dieser zu verantworten. Richtig: `offen` oder getrennte Frage; die Entscheidung im Kopf nennen.
16. **§ 112 Abs 1 und § 113 Abs 7 Satz 2** (`10007517/p113/abs7/satz2`), GewO/Sperrstunde113.lean:212. `gegenEntgeltAndernortsBewirten` ist immer `verboten`, auch gegenüber Beherbergungsgästen, die nach Satz 4 auch während der Sperrzeit bewirtet werden dürfen. Richtig: Gast-Art als Eingabe.
17. **§ 129 Abs 5** (`10007517/p129/abs5/satz1`), GewO/Beratung118.lean:284. Die Aufzählung beginnt mit ‚insbesondere‘; `.andere` ergibt dennoch `ausDieserStelleKeines`. Richtig: `offen`.

### Klasse 3: schwacher Satz oder Test

18. **§ 127 Abs 2** GewO/Reisebuero126.lean:226. Der Parameter `Absicherer` ist tot; kein Satz kann Veranstalter und Vermittler unterscheiden. Richtig: streichen oder die Sicherheitsart (Z 1 oder Z 2) ausgeben.
19. **§§ 117 Abs 10, 108 Abs 4, 129 Abs 3** GewO/Immobilien117.lean:265 u. a. Konstante oder bloß durchreichende Funktionen (`beschwerdeAufschiebend`, die Legitimations-Funktionen) mit Sätzen ohne eigenen Gehalt. Richtig: als Verweis führen oder mit einer Bedingung der Stelle verbinden.
20. **Mutationslücken laut Paketbericht:** zu `bestattung_braucht_gewerbe`, `drogist_vorbehalt`, `arznei_vorbehalt_und_zusatzrechte` keine brechenden Mutanten, `pyrotechnikgewerbe` ohne tötenden Satz. Richtig: je ein unterscheidender Fall.

### Klasse 4: Prosa

21. GewO/Sperrstunde113.lean:48: ‚Ein Vereinslokal darf immer bis 20 Uhr offen sein‘ ist zu weit; 20 Uhr begrenzt nur die Verordnung nach Abs 2 (ebenso fehlt in `vereinslokalVerordnungZulaessig` die Bedingung ‚früher als nach Abs 1‘).
22. GewO/Immobilien117.lean:63: Befund zur Vertragserrichtung (‚nur … zu anderem sagt die Stelle nichts‘) widerspricht sich.
23. GewO/GesundheitGift104.lean:59: Der Satz ‚Für die Berechtigung sonst braucht es auch keine Bedenken‘ ist unverständlich.
24. Fragen/Gewerbe.lean:264 (Docstring darüber): ‚Ja, sogar zwei Sorten, wenn Bier das billigste … ist‘ ist eine falsche Bedingung; die Pflicht gilt bei jedem Alkoholausschank mit kaltem Vergleichsgetränk, nicht nur bei Bier.
25. GewO/Handwerk100.lean:155: Doc-Text nennt `dezimeterUeberErde`, der Parameter heißt `zentimeterUeberErde`.
26. GewO/Sperrstunde113.lean:222: `sperrstundenpflichtenErfuellt` verknüpft die Pflicht der Gäste zu gehen mit der Pflicht des Wirts, rechtzeitig darauf aufmerksam zu machen; das Ergebnis sagt nicht, wer die Pflicht verletzt. Richtig: zwei getrennte Funktionen.
27. GewO/Rauchfangkehrer120.lean:135: Die Klimaanlagen-Ausnahme schließt durch den gemeinsamen Konstruktor auch die Abgasmessung aus.
28. GewO/Gastgewerbe111.lean:403: `grillhuhnOhneAnzeige` beantwortet eine Anzeige-Frage mit einer `Berechtigung`.
29. GewO/Gastgewerbe111.lean:67: 2006/04/0174 betrifft die Übertragung der Rechtsprechung zu § 113 Abs 7 auf den alten § 112 Abs 3 (Betriebszeiten im Gastgarten); die Umschreibung ‚Nicht-Einhalten der Sperrstunde‘ ist ungenau und steht beim Gastgewerbe statt bei der Sperrstunde.
30. GewO/Bestattung101.lean:53: ‚volljähriges Personal‘ gibt ‚eigenberechtigt‘ nicht richtig wieder. Richtig: ‚eigenberechtigtes Personal‘. Daneben (Fragen/Gewerbe.lean): die Frage zum Rauchfangkehrer schweigt zum Fall mit mehr als zwei Rauchfangkehrern (siehe 15).

## Wortvergleich

‚stimmt‘ heißt: beim Lesen keine Abweichung gefunden. Nummern verweisen auf die Befunde.

| Stelle | Funktion | Ergebnis |
|---|---|---|
| § 100 Abs 1, 2 | brunnenmeisterDarf | Abweichung 9, 25 |
| § 100 Abs 1 S 3 | baumeisterStattBrunnenmeister | stimmt |
| § 100 Abs 3 | brunnenmeisterBezeichnung | stimmt |
| § 103 | chemielabor | stimmt |
| § 105 Abs 1, 2 | Druckware.z2, druckgewerbe | stimmt |
| § 105 Abs 3 | druckerVerlag | stimmt |
| § 106 Abs 2 | starkstrom | stimmt |
| § 106 Abs 1, 3 | elektrogewerbe | stimmt |
| § 106 Abs 4 | alarmArbeitnehmerZulaessig | stimmt |
| § 106 Abs 5, 6 | angabenVollstaendig, verzeichnisRechtzeitig, behoerdeMussMitteilen | stimmt |
| § 109 Abs 1, 3, 6 | schoenheit | Abweichung 9 |
| § 109 Abs 4, 5 | istPiercen, istTaetowieren | stimmt |
| § 109 Abs 2 | fusspflegeWeiter | Abweichung 11 |
| § 110 | gasSanitaer | stimmt |
| § 128 | schaedlingsbekaempfung | stimmt |
| § 101 Abs 1 bis 3 | bestattungsgewerbe | Abweichung 8, 11 |
| § 101 Abs 4, 5 | hoechsttarifeFestzulegen, bestatterDarfAufsuchen, bestellungEntgegennehmen | stimmt |
| § 108 Abs 1, 3 | fremdenfuehrung | stimmt |
| § 108 Abs 4 bis 8 | fremdenfuehrerLegitimation, internationaleBezeichnung, legitimationMitzufuehren, fuehrungspersonZulaessig, legitimationArbeitnehmerZuVersagen | stimmt |
| § 104 Abs 1 bis 4 | drogistenKleinhandel, drogistNebenrecht | stimmt |
| § 104 Abs 5 | drogistenpersonZulaessig | stimmt |
| § 107 Abs 1, 2 | pyrotechnikgewerbe | stimmt |
| § 107 Abs 5 | pyrotechnikBerechtigungErteilbar | Abweichung 6 |
| § 107 Abs 6 | standortBescheid, neuerStandortBeginnErlaubt | stimmt |
| § 116 Abs 1 bis 4 | arzneiGewerbe, arzneiNebenrecht | stimmt |
| § 116 Abs 5 bis 7 | inAbs5Genannt, suchtgiftPersonZulaessig, suchtgiftVerzeichnisRechtzeitig, suchtgiftAngabenVollstaendig, sicherheitsbehoerdeMussMitteilen | stimmt |
| § 111 Abs 2 | befreiungGreift | stimmt |
| § 111 Abs 1, 3 | einstufung | Abweichung 1 |
| § 111 Abs 4 Z 1 bis 3a | gastNebenrecht | stimmt |
| § 111 Abs 4 Z 4 | warenverkauf | im Bäcker/Fleischer-Zweig sind die Verabreichungsplätze zusätzliche Bedingung, obwohl der Wortlaut ‚genügt‘ eine Alternative nahelegt (nicht als eigener Befund gezählt) |
| § 111 Abs 5 | betriebsartAenderung | Abweichung 12 |
| § 112 Abs 1 bis 2b | getrennteLeistungenSindGastgewerbe, ausstattungspflichtGilt, ausstattungspflichtErfuellt, abweichungZulassbar, massnahmenAuftragbar | stimmt |
| § 112 Abs 4 | literpreisHoechstens, vergleichsgetraenke, guenstigeAlkoholfreie, preisbefund, guenstigeGekennzeichnet, alkoholfreiAufVerlangenPflicht | stimmt |
| § 112 Abs 5 | alkoholAusschankVerboten | stimmt |
| § 112 Abs 6 | grillhuhnOhneAnzeige | Abweichung 28 |
| § 114 | alkoholAbgabeVerboten | Abweichung 14 |
| § 114 S 2, 3 | altersfeststellungGenuegt, aushangGenuegt | stimmt |
| § 113 Abs 1, 2 | zustaendig, vereinslokalVerordnungZulaessig | Abweichung 21 |
| § 113 Abs 3 bis 5 | bewilligungAusgeschlossen, widerrufPflicht, vorschreibungZulaessig, vorschreibungZuWiderrufen, nachbarBeteiligte, polizeiZuHoeren | stimmt |
| § 113 Abs 6 | eigeneZeitZulaessig | stimmt |
| § 113 Abs 7 | waehrendSperrzeit, sperrstundenpflichtenErfuellt | Abweichung 13, 16, 26 |
| § 113 Abs 8 | absatzAnwendbar | stimmt |
| § 117 Abs 1 bis 4 | immobilienBereich | Abweichung 9 |
| § 117 Abs 5, 6 | vertretungZulaessig, vertragErrichten | stimmt |
| § 117 Abs 7, 8 | mindestsumme, mindestJahresgrenze, versicherungGenuegt, anmeldungVollstaendig | stimmt |
| § 117 Abs 9, 10 | wirktGegenDritte, entzug, beschwerdeAufschiebend | stimmt |
| § 118 | inkassoDarf, inkassoGewerbe | stimmt (Frage: 3) |
| § 119 Abs 1 bis 4 | lebensberatung, diplomLebensberaterZulaessig, beratungsArbeitnehmerZulaessig, verschwiegenheit | stimmt |
| § 119 Abs 5 | lehrgangGenehmigungsfaehig, zeugnisZaehlt, aenderungAnzuzeigen | stimmt |
| § 129 Abs 1, 4, 5 | sicherheitsgewerbe | Abweichung 17 |
| § 129 Abs 2, 3, 6 | detektivKreditauskunftVerboten, detektivLegitimation, berufskleidungZulaessig, berufskleidungGenehmigen, berufskleidungWiderrufen | stimmt |
| § 120 Abs 1 bis 5 | rauchfangkehrerTaetigkeit, niederlassungNoetig | Abweichung 27 |
| § 121 | rauchfangkehrerEignung, giltAlsAusuebung, bedarfsvoraussetzung, entziehungPflicht | stimmt |
| § 121 Abs 1a Z 1 | kehrgebietSchrankeErfuellt | Abweichung 5 |
| § 122 | geschaeftsfuehrerZulaessig, fortfuehrungSicherzustellen, behoerdeMussBeauftragen, einstellungsanzeigeRechtzeitig | stimmt |
| § 123 | zuschnittZulaessig, sicherheitsrelevantDort, kehrgebietNachAenderung, anhoerungAbgrenzungErfuellt | stimmt |
| § 123 Abs 3 | hoechsttarifEingehalten | Abweichung 12 |
| § 124 | wechselZulaessig, wechselberichtErfuellt | Abweichung 4, 15 |
| § 125 | anhoerungHoechsttarifErfuellt, beginnSicherheitsrelevant, bezeichnungOeffentlichZugelassen, gutachtenFristgerecht, innungBeschwerderecht, standortanzeigeKehrgebiet, neuerKehrstandortBeginn, informationspflichtErfuellt | stimmt |
| § 126 Abs 1, 2 | reisebuerogewerbe | Abweichung 10 |
| § 126 Abs 3, 4 | reiseZusatzrecht, reisebetreuerNoetig | stimmt |
| § 127 bis 127c | sicherungspflicht, vermittlerHaftetWieVeranstalter, beginnReiseleistung, anzeigeZulaessig | Abweichung 2, 18 |

## Antworten zu den Fragen

1. **Nicht modelliert:** Die Gründe tragen (meist Verordnungsermächtigungen; § 109 Abs 2 Schlussteil Satz 1 ist Verfahren von 1993). § 117 Abs 9 Satz 1 verweist auf § 92 GewO und §§ 158b bis 158i VersVG (Anzeigepflicht des Versicherers, Haftung gegenüber Dritten) und ist für Betriebe erheblich; nur verwiesen. § 117 Abs 10 ‚unverzüglich einzuleiten‘ wird nicht gerechnet.
2. **Berechtigungen:** Siehe 1, 8 bis 11, 17. Umkehrschlüsse ohne ‚nur‘ sind sonst über `ausDieserStelleNicht` vermieden. Schlussteile nach Aufzählungen (§§ 109, 111, 112, 117) sind erfasst.
3. **§§ 111, 112, 114:** Befund 1; freie Gasttätigkeiten, Nebenrechte, Automaten, Preisvergleich (zwei Sorten, Literpreis) stimmen. Eine Pflicht zu barrierefreien Toiletten steht in § 112 nicht; kein Fehlen. E-ID erst seit der Fassung vom 30. Oktober 2026 (die Vorfassung NOR40096330 kennt sie nicht); Befund 14 zum Landesrecht.
4. **§ 113:** Zuständigkeit, ‚wiederholt‘, Widerruf stimmen. Ra 2022/04/0164 (Verweilen genügt, ‚Gäste‘ sind alle, die die Räume nutzen) und Ra 2018/04/0089 (Sachverständige nur bei Abs 5 Belästigung) stützen das Modell. Gastgarten: `eigeneZeitZulaessig .gastgarten` widerspricht dem § 76a-Modul nicht. Siehe 13, 16, 21, 26.
5. **§ 117:** Summen, Schwelle 2 000 000 Euro, Selbstbehalt, Nachhaftung von zwei Monaten und Entziehung stimmen. Die Schwelle ist im Gesetz als Betrag genannt, § 221 UGB spielt hier nicht mit (anders § 99 Abs 7, Baumeister), eine Neugründung oder Umgründung regelt § 117 nicht. Die Antworten zu § 99 Abs 7 bis 10 sind gleich; nur die neue Versicherung wird bei § 99 als `none`, hier als `keinEntzug` kodiert.
6. **§§ 101, 108, 118, 119, 129:** Befunde 3, 8, 11, 17; sonst stimmen die Ausnahmen (auch Legitimation und grenzüberschreitende Dienstleistung).
7. **§§ 120 bis 125:** Befunde 4, 5, 12, 15, 27. Die Lesart zu § 121 Abs 4 (Verweis meint Abs 1a Z 1) ist plausibel und als Fehlerseite offengelegt. Die Lesart, aus § 123 Abs 2 folge die Unzulässigkeit des Wechsels, trägt der Text nicht (15).
8. **§§ 126 bis 127c:** Befunde 2, 10, 18. Gegen die PRG-Module (Begriff, Gewährleistung, Preis, Rücktritt) wurde kein Widerspruch gesehen; MaklerG, KSchG §§ 30b ff und BTVG wurden nur über Dateiliste und Suche abgeglichen, nicht inhaltlich.
9. **Fragen und Fehlerseiten:** Café, Lärm und Rauchfangkehrer sind für Laien verständlich und beginnen mit der Antwort (Rauchfangkehrer: siehe 30). Inkasso: 3. Alkoholfrei: 24. Die Sätze tragen die Antworten in den geprüften Teilen; beim Inkasso deckt der Satz nur den unbestrittenen Vertragsfall. Die drei Fehlerseiten sind sachlich; BGBl I 111/2002 (doppelte Silo-Wendung), BGBl I 45/2018 (‚2011/2083/EU‘) und die Vorfassung von § 121 (NOR40120513) bestätigen sie.
10. **Rechenproben** (von Hand):
    - §§ 100 ff: Silo 100 cm Nebenrecht, 101 cm nicht; Verzeichnis § 106: 4.1.2027 + 7 Tage = 11.1.
    - § 101: kein Zahlenwert; Höchsttarif bei (ja, nein) = ja.
    - §§ 104 ff: Suchtgift-Verzeichnis 18.1.2027 − 14 Tage = 4.1.
    - § 112: Bier 0,5 l um 4,00 = 8,00 je Liter, Soda 8,00, Saft 4,00 je 0,5 l = 8,00: erfüllt; Saft 4,01 = 8,02: verletzt.
    - § 113: 20 Uhr = Minute 1200; 1199 nicht zulässig.
    - § 117: Umsatz 1 999 999: Jahresgrenze 1 500 000; 2 000 000: 3 000 000; Selbstbehalt Makler höchstens 5 000.
    - §§ 118, 119, 129: kein Zahlenwert; bestrittene deliktische Forderung: verboten.
    - §§ 120 ff: Kehrtermin 1.3.2027 − 28 = 1.2.; Einstellung 15.3. − 42 = 1.2.; Gutachten 4.1. + 28 = 1.2.
    - §§ 126 ff: kein Zahlenwert; Drittstaat ohne Ausrichtung: keine Pflicht aus den Sätzen.
11. **Fristen und Folgen nicht modellierter Stellen:** außer § 117 Abs 9 Satz 1 und Abs 10 (siehe 1.) nichts Fehlendes gesehen.
12. **Ergebnistypen:** Befunde 6, 8, 9, 11, 17, 18, 19.
13. **@key:** Befund 12.
14. **Schnittstellen und Rechtsprechung:** siehe Tabelle.
15. **Übergang:** Vor dem Fassungsbeginn liefern die Funktionen `none` (Grenzfall-Sätze vorhanden). §§ 376 ff wurden nicht gesondert geprüft.
16. **Werkzeuge:** siehe unten.

## Rechtsprechung

| Modul | Entscheidung | Einordnung |
|---|---|---|
| Bestattung101 | VwGH Ra 2018/04/0146 | passt |
| Gastgewerbe111 | VwGH Ra 2018/04/0144 | passt |
| Gastgewerbe111 | VwGH Ro 2019/04/0019 | passt |
| Gastgewerbe111 | VwGH Ra 2025/04/0226 | passt |
| Gastgewerbe111 | VwGH Ra 2019/04/0021 | passt |
| Gastgewerbe111 | VwGH 2006/04/0174 | ungenau (29) |
| Gastgewerbe111 | VwGH Ro 2026/04/0085, Ra 2026/04/0046 | passen |
| Sperrstunde113 | VwGH 2004/04/0137, Ra 2018/04/0089, Ro 2014/04/0005 | passen |
| Immobilien117 | VwGH Ra 2024/04/0305 | passt nicht (7) |
| Immobilien117 | VwGH Ra 2015/04/0026 | passt |
| Beratung118 | OGH 1 Ob 46/03a (RS0118730), VwGH Ra 2025/11/0065, Ra 2026/01/0089 | passen |
| Rauchfangkehrer120 | VwGH Ro 2016/04/0008 | passt |
| Reisebuero126 | VwGH Ra 2019/04/0131 | passt |

Nicht in den Köpfen: VwGH Ro 2014/04/0061 (ändert ein Ergebnis, Befund 15), VwGH Ra 2022/04/0164 (stützt § 113 Abs 7). VwGH Ra 2021/04/0112 (§ 113 Abs 5) nur überflogen, keine Ergebnisänderung erkannt. 2011/11/0009 ist richtig als überholt bezeichnet.

VwGH-Trefferzahlen (Suche ‚GewO 1994 § N‘): §§ 100, 103 bis 107, 110, 115, 119, 127a, 127b, 127c: 0; § 108: 15 (alle vor 2008); § 116: 3 (Ro 2021/04/0019, Parteirechte, ohne Einfluss); § 120: 9; § 122: 1 (1996); § 124: 30 (meist alte Paragrafenzählung); § 125: 2 (Ro 2016/04/0008); § 127: 22 (nichts seit 2008); § 128: 4. VfGH dafür nicht abgefragt.

## Werkzeuge

- `tools/stellen.py --streng` über die neun Module: 137/137 Absätze, 345/345 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
- `tools/hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise; 6 Rechtssatz-Zitate geprüft, 0 nicht prüfbar. Mit `--nur-fehler` werden weiche Hinweise nicht gezeigt.
- `verify/zitate_gate.py`: Gesamtbestand 1501 Fehlzitate (Bestand 1581), 246 Dateien offline übersprungen; keine Meldung zu den neuen Dateien.
- `verify/kernlogik.py`: keine harten Verstöße; 1421 Bool-Voreinstellungen und 184 wie im Bestand; unter den gesehenen Warnungen keine zu den neuen Modulen.
- Doppelte Sätze und Spannung der Namen: keine Funde.
- Mutation: nicht gelaufen. Laut Paketbericht (nicht nachgeprüft): 922 Mutanten, 838 gültig, 779 getötet, 59 überlebt, 84 ungültig; siehe Befund 20.
- Vier Spannungen mit **Art:** Novelle; alle neun Köpfe haben einen Abschnitt Befunde.

## Satz für Satz

Die neun Module samt Köpfen und Sätzen wurden gelesen und die Funktionen gegen den Gesetzestext verglichen (Ergebnis in der Tabelle). Nachgeprüft im RIS: Beträge in § 117, die Vorfassung von § 114, § 109 Abs 2, die Vorfassung von § 121 Abs 1.

## Eigene Mutanten

Keine (laut Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

- Kein Bau, kein Gate, keine Mutation; die Sätze wurden nicht kompiliert.
- EuGH C-293/14 und die VfGH-Angaben in den Köpfen.
- MaklerG, KSchG §§ 30b ff, BTVG inhaltlich; §§ 376 ff.
- Der Jugendschutz-Stand je Land vor 2019 wurde nicht im Einzelnen nachgelesen (Befund 14 beruht auf der bekannten Vereinheitlichung der Altersgrenzen 2019).
- Rechtschreibfehler im RIS: nur die auf den Fehlerseiten genannten.

## Erledigung

25. Dezember 2026. Jeder Befund wurde am Normtext geprüft; alle 30 tragen und sind behoben. Gebaut wurden nur die geänderten Module, ihre Aufrufer und die Module aus Paket 3, kein Gate, kein Vollbau.

| Nr | Lösung |
|---|---|
| 1 | `Befreiungsfall.deckt` je Ziffer; `einstufung` wendet die Befreiung nur dann an (`befreiung_nur_fuer_die_genannte_taetigkeit`). |
| 2 | Umbenannt in `vermittlerTreffenVeranstalterPflichtenAbs2`, nur Pflichten nach § 127 Abs 2, keine Haftung; Satz `vermittler_pflichten_127_und_beginn`. |
| 3 | Antwort nennt die Ausnahme (bestrittener Schadenersatz ohne Vertrag); ‚Gläubiger kann klagen‘ entfällt, weil unbewiesen. |
| 4 | Eingabe `schriftlich` in `wechselberichtErfuellt`. |
| 5 | `Art120` in `kehrgebietSchrankeErfuellt`; Befund auf sicherheitsrelevante Tätigkeiten eingeschränkt. |
| 6 | Parameter gestrichen; eigene Funktion `pyrotechnikAnhoerungFehlt`. |
| 7 | ‚Tag der Anmeldung‘ mit Wortlaut des Rechtssatzes. |
| 8 | Neuer Wert `rechteUnberuehrt`. |
| 9 | Neuer Wert `gehoertZumGewerbe` für die Kerntätigkeiten; `brauchtGewerbe` nur, wo es schon stand. Zusatzrechte (‚auch‘, ‚weiters berechtigt‘) bleiben `nebenrecht`. |
| 10 | Fall `gastwirtPaket` in `reisebuerogewerbe`; `reisebuero_und_gastwirt_paket_stimmig` zeigt die Übereinstimmung mit `gastNebenrecht`. |
| 11 | Neuer Wert `verboten` (Thanatopraxie, Fußpflege durch Friseure, Brennerwartung ohne fachliche Befähigung). |
| 12 | Beide `@key` entfernt und als nicht modelliert geführt. |
| 13 | `Abs8Art` als Eingabe in `waehrendSperrzeit` und in den Pflichten des Satzes 3; für die übrigen Funktionen steht die Einschränkung im Kopf. |
| 14 | `jugendschutzStand` (3., Tirol 4. Dezember 2026); davor `none`. |
| 15 | Bei mehr als zwei Rauchfangkehrern `offen`; Ro 2014/04/0061 im Kopf. |
| 16 | `gegenEntgeltAndernortsBewirten` hat die Art des Gasts und des Betriebs als Eingaben. |
| 17 | `.andere` ist `offen`. Geldtransport bleibt ausgenommen (Z 3 sagt es ausdrücklich). Weitere ‚insbesondere‘-Listen mit offenem Rest wurden in den neun Modulen nicht gefunden. |
| 18 | `Absicherer` gestrichen. |
| 19 | `beschwerdeAufschiebend` gestrichen (nicht modelliert); beide Legitimationsfunktionen rechnen über `Bestellungen54.anspruchAufLegitimation`; `legitimationMitzufuehren` hat die Ausübung nach Abs 1 als Eingabe. |
| 20 | Unterscheidende Fälle ergänzt; siehe Mutation. |
| 21 | Die Verordnung muss früher als nach Abs 1 und frühestens 20 Uhr festlegen; Befund entsprechend. |
| 22, 23 | Befunde neu formuliert. |
| 24 | Frage neu formuliert; der Satz deckt jede Aussage. |
| 25 | `zentimeterUeberErde`. |
| 26 | `gastVerlaesstRechtzeitig` und `wirtMachtAufmerksam`. |
| 27 | `abgasmessung` und `luftDunstleitungen` getrennt. |
| 28 | `grillhuhnAnzeigeEntfaellt` mit eigenem Ergebnistyp `Anzeige112`. |
| 29 | 2006/04/0174 steht richtig beschrieben bei der Sperrstunde; dazu Ra 2022/04/0164. |
| 30 | ‚eigenberechtigtes Personal‘; Rauchfangkehrer-Frage nennt den offenen Fall. |

Außerhalb der Befunde: § 111 Abs 4 Z 4 (Bäcker, Fleischer) bleibt, Begründung im Paketbericht. § 117 Abs 10 mit neuer Versicherung ist wie in Paket 4 `offen` (bisher ‚keine Entziehung‘). MaklerG, KSchG §§ 30b ff und BTVG: kein Widerspruch zu § 117 (Paketbericht, ‚Schnittstelle‘).

**Mutation** der geänderten und neuen Definitionen (`-j 1`): 240 Mutanten, 209 gültig, 204 getötet, 5 überlebt, 31 ungültig. Zwei Überlebende des ersten Laufs (Fassungsbeginn der beiden Legitimationsfunktionen) sind durch Grenzfälle getötet. Die fünf übrigen sind gleichwertig: drei tauschen `fassung107` gegen `fassung116` (derselbe Tag), einer vertauscht die Argumente von `Wertung.und`, einer den Karfreitag bei einer zurückgerechneten Frist. `alkoholAbgabeVerboten` hat keinen gültigen Mutanten. Das Werkzeug vertauscht importierte Konstruktoren nicht; für `bestattungsgewerbe`, `drogistenKleinhandel`, `arzneiGewerbe` und `pyrotechnikgewerbe` wurde deshalb jeder Ergebniswert von Hand getauscht: 17 von 17 brechen einen Satz.

**Offen:** § 117 Abs 9 Satz 1 und ‚unverzüglich einzuleiten‘ in Abs 10 sind nicht modelliert. Die Funktionen zu § 113 Abs 1 bis 6 haben die Art nach Abs 8 nicht als Eingabe. Link-Check der Webseite und Gate sind nicht gelaufen.
