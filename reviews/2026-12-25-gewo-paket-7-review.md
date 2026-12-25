# Review GewO 1994, Paket 7 (§§ 149 bis 336a)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Gelesen: die neun neuen Module, die fünf Fragen, die Fehlerseite, der Gesetzestext der §§, der Paketbericht (nachgeprüft, nicht übernommen). Nichts gebaut, keine Mutation, kein Gate, im Worktree nichts geändert. Pfade unten relativ zu `AustrianLawLean/GewO/`.

**Urteil: nicht reif.** Klasse 1: 9, Klasse 2: 16, Klasse 3: 5, Klasse 4: 6.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 150 Abs 22** (`p150/abs22/satz1`), `Handwerksrechte150.lean:270`: `.parkett` kennt nur Bodenleger und Tapezierer, der Tischler erhält `ausDieserStelleNicht` (so festgenagelt in `grenze_handwerksrechte_bau`, Z. 525). Der Parkettboden ist ein Belag am Boden und keine der Ausnahmen „Kunststein-, Naturstein- und keramischen Belägen“, Abs 2 Satz 2 nennt die „Rechte der Tischler“; richtig ist `ja`.
2. **§ 286 Abs 1, 2** (`p286/abs1/satz1`), `Markt286.lean:162`: `einordnung` verlangt `mehrereVerkaeufer`, das weder Abs 1 noch Abs 2 nennt; bei einem einzelnen Verkäufer folgt `keinMarkt` und daraus `untersagt = nein` (Z. 178). Die Voraussetzung ist zu streichen oder als Lesart auszuweisen und das Ergebnis dann `offen`.
3. **§ 159 Abs 2, 3** (`p159/abs2`, `p159/abs3/s1`), `Personenbetreuung159.lean:178-179`: Bei medizinischen Umständen zählt für `.pflegeNachAbs2` nur § 3b GuKG (`⟨.ja,.ja,.nein,.nein⟩ = ja`, Z. 237). Dann fällt die Tätigkeit aber aus Abs 2 heraus und ist nur nach Abs 3 Z 1 zulässig, also nur, wenn sie „nicht überwiegend erbracht“ wird; richtig ist die Verknüpfung mit `nichtUeberwiegend` wie bei `.sonstigePflege`.
4. **§ 151 Abs 10** (`p151/abs10/satz1`), `Adressverlag151.lean:310`: Für besondere und strafrechtliche Daten fallen Information und Untersagung weg; `inhaberUebermittelt` sagt trotz Untersagung `ja`. Der zweite Halbsatz hebt die Untersagung nicht ausdrücklich auf; richtig ist bei Untersagung `nein` oder wenigstens `offen` samt Wortlautfrage.
5. **§ 151 Abs 5** (`p151/abs5/satz1`), `Adressverlag151.lean:194`: Mit Einwilligung ergibt `ausDateiErmitteln` unbedingt `ja`, auch für jede `andereAngabe`. Abs 5 beschränkt nur den Fall ohne Einwilligung und erlaubt im anderen nichts (Umkehrschluss; die Abs 4 bleiben offen); richtig ist `offen` bzw. ‚aus dieser Stelle keine Beschränkung‘.
6. **§ 155 Abs 1** (`p155/abs1`), `Pfandleiher155.lean:112` und Z. 247: Ist verspätet, aber bereits zurückgezahlt, darf laut Modell versteigert werden. Das Recht besteht, um „sich durch den Verkauf der Faustpfänder … schadlos zu halten“; nach Zahlung gibt es nichts schadlos zu halten, richtig ist `nein` oder `offen`.
7. **§ 149 Abs 8** (`p149/abs8/satz2`, `satz3`), `Holzbau149.lean:208-212`: Vor dem 14. 9. 2012 sind alle drei Regeln `offen`. Die Analogie zum VwGH betrifft nur die Anmeldung (Satz 1); `Baumeister99.lean:300` wendet das Datum nur dort an und beantwortet die Sätze 2 und 3 immer. Richtig ist dieselbe Trennung.
8. **§ 292 Abs 2, Rechtssatz**, `Markt286.lean:78`: Aus 98/01/0257 (X07) wird berichtet, es sei zu prüfen, „ob die Obergrenze des § 292 Abs 2 einem privaten Erwerbsinteresse der Gemeinde entgegensteht“. Der Rechtssatz verlangt nur die Prüfung, ob die Marktgebühren öffentlich-rechtlich oder privatrechtliches Entgelt nach § 292 Abs 2 sind; von der Obergrenze sagt er nichts.
9. **§ 151 Abs 4 Satz 3** (`p151/abs4/satz3`), `Adressverlag151.lean:206`: Aus „nur gemäß § 4 Abs. 3 DSG oder bei Vorliegen einer ausdrücklichen Einwilligung“ macht `strafdaten` ein `ja`, obwohl damit nur eine notwendige Bedingung erfüllt ist (Zweck, DSGVO bleiben offen). Richtig ist `offen` bei erfüllter Bedingung, `nein` sonst (AGENTS.md § 3, ‚nur … wenn‘).

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

10. **§ 150 Abs 7** (`p150/abs7`), `Handwerksrechte150.lean:242`: „die Tätigkeiten der Keramiker sowie der Platten- und Fliesenleger“; die Keramiker fehlen ganz. Konstruktor ergänzen.
11. **§ 150 Abs 2 Satz 1** (`p150/abs2/satz1`): „sowie für die Herstellung des hiefür nötigen Untergrundes“ fehlt. Eigener Zusatz.
12. **§ 150 Abs 2c, Abs 3** (`p150/abs3`), `Handwerksrechte150.lean:290`: Dachdecker erhalten bei `bauwerksabdichten` `ausDieserStelleNicht`, obwohl Abs 3 Schwarzdecker und Abdichter gegen Feuchtigkeit und Druckwasser umfasst und Abs 2c diese Rechte ausdrücklich vorbehält. Richtig: teilweise bzw. `offen` (Zugluft nicht erfasst).
13. **§ 150 Abs 1 Satz 2** (`p150/abs1/satz2`), `Handwerksrechte150.lean:262`: „ihre Erzeugnisse“ fehlt, das Verabreichen fremder Ware ergibt `ja`. Eingabe ergänzen.
14. **§ 150 Abs 11 und § 154 Abs 1 Satz 1**, `Handwerksrechte150.lean:283`, `Handel154.lean:88`: Getränke hängen an den Speisen (Konditor: ‚kleine Speisen‘; Händler: „in einfacher Art“), wer nur Getränke ausschenkt, erhält `ausDieserStelleNicht`. Zwei getrennte Rechte.
15. **§ 151 Abs 8 Satz 1** (`p151/abs8/satz1`): „kostenlos“ fehlt. Ergänzen.
16. **§ 157 Abs 1 Z 2 lit b**, `Handel154.lean:165`: Verbandzeug ist nur „in Behältern im Sinne des § 102 Abs. 10“ KFG erfasst, `wareErfasst` sagt unbedingt `ja`. Eingabe ergänzen.
17. **§ 286 Abs 3, 4** (`p286/abs3`, `abs4`), `Markt286.lean:142-160`: Für Bauernmärkte fehlt die eigene Produktion, für Abs 4 ‚kurze Dauer, herkömmlich, wohltätig‘ als Eingabe; `p286/abs4` ist als gerechnet geschlüsselt, ohne eigene Eingabe. Trennen.
18. **§ 288 Abs 3** (`p288/abs3`), `Markt286.lean:194`: Der Markt-Bezug („auf einem Markt oder Gelegenheitsmarkt“) und „auf Verlangen … vorzuweisen“ fehlen.
19. **§ 288 Abs 1**, `Markt286.lean:103`: ‚nichts zu rechnen‘ trägt nicht; die Stelle erstreckt §§ 286 bis 294 auf sonst ausgenommene Tätigkeiten (Landwirte, Vereine). Rechnen oder als Grenze im Kopf nennen.
20. **§ 158 Abs 1, 2**, `Pfandleiher155.lean:228-229`, Z. 76: `brauchtVersteigererGewerbe` sagt für jede öffentliche Versteigerung `true`, auch für die nach Abs 2 unberührten Befugnisse bestimmter Berufe (etwa Notare). Eingabe ‚Befugnis nach anderer Vorschrift‘ mit Ergebnis `offen`.
21. **§ 159 Abs 3 Satz 1** (`p159/abs3/satz1`): „im Einzelfall“ ist keine Eingabe. Ergänzen.
22. **§ 151 Abs 10 Satz 3**, `Adressverlag151.lean:102`: Die Untersagung berührt den Vertrag nicht. Das ist eine Rechtsfolge, die Betriebe wissen wollen; ‚nichts zu rechnen‘ trägt schwach.
23. **§ 151, Kopf**: Keine Funktion und kein Kopfsatz nennt, dass elektronische Werbung zusätzlich § 174 TKG 2021 unterliegt; `ja`-Ergebnisse lesen sich als Erlaubnis. Vorbehalt in den Kopf und in die Doc-Texte.
24. **§ 333b Abs 1 Satz 1**, `Behoerden333.lean:190`: Die Regel gilt für „Beilagen zu Eingaben, die auf das Erstellen und das Ausstellen von Schriften … gerichtet sind“; die Einschränkung fehlt.
25. **§ 336a Abs 2**, `Behoerden333.lean:109`: ‚Datenschutz wird hier nicht gerechnet‘ trägt nicht; es ist eine Ermächtigung mit Voraussetzungen und Mitteilungsfolge.

### Klasse 3 (schwacher Satz, Test)

26. `Adressverlag151.lean:135, 286, 301`, `Vermittler151a.lean:141`, `Markt286.lean:207`: `regelwerk`, `eintragungVerlangbar`, `listenDatenVerwenden`, `ausuebungZulaessig`, `drittbetrauungZulaessig` geben die Eingabe (oder ihre Verneinung) zurück.
27. `Behoerden333.lean:284`: `ueberwacht` spricht die Listen nach; kein Satz prüft mehr als die Liste.
28. Satzname `grenze_betriebsanlage` doppelt (Behoerden333 und Genehmigungspflicht74).
29. Fragen, deren Satz die Antwort nicht trägt: Robinson (‚Die Eintragung kostet nichts‘), Nagelstudio (‚Anmelden müssen Sie das Gewerbe trotzdem‘), Insulin (‚Kochen, Putzen und Gesellschaft‘, ‚nicht überwiegend‘), Flohmarkt (Name).
30. Fehlende Grenztests: besondere Daten mit Untersagung als `nein`, Versteigerung nach verspäteter Zahlung (der vorhandene Test nagelt Befund 6 fest), Bäcker mit fremder Ware.

### Klasse 4 (Prosa)

31. Spannungen mit ungültiger ‚Art‘: ‚Unstimmigkeit‘ (Adressverlag151, Vermittler151a, Handwerksrechte150 zweimal, Personenbetreuung159, Behoerden333) und ‚Auslegung‘ (Handwerksrechte150). Gültig: Ergänzung, Einschränkung, Analogie, Unionsrecht, Höchstgericht, Materialien, Gerichte, Novelle, Verwaltungspraxis. Keine dieser Stellen stützt sich auf einen Rechtssatz; nach AGENTS.md gehören sie als Stichpunkte unter ‚Wortlautfragen‘ (bei Fehlern im Gesetz auf eine Fehlerseite).
32. `Markt286.lean:140-143`: Doc ‚Messen … (Abs 3 und 4)‘ ist Abs 5; ‚Veranstaltung nach Abs 3 (Wohltätigkeit …)‘: Abs 3 sind Bauernmärkte, Wohltätigkeit ist Abs 4.
33. Frage Flohmarkt: verschweigt Bauernmärkte und kurze Wohltätigkeitsveranstaltungen; ‚mehrere Personen‘ stützt sich auf Befund 2.
34. Frage Insulin: fehlt, wer überträgt (Arzt oder diplomierte Pflege) und unter welchen Bedingungen (Anleitung, schriftlich, befristet, widerrufbar, Privathaushalt, höchstens drei Personen, im Einzelfall).
35. Frage Robinson: ‚regelt dieser Satz nicht‘ ist Fachsprache über die Regel; für Laien: ‚Werbung ohne Ihre Anschrift ist davon nicht erfasst‘.
36. `Vermittler151a.lean`, Kopf: ‚nicht abgefragt‘; VwGH Ra 2025/04/0169 (L03): Tätigkeiten nach der Zusammenführung (Vertragsabwicklung) sind keine Arbeitsvermittlung. `arbeitsvermittlung` sagt dafür `none`; einarbeiten.

## Werkzeuge

* `stellen --streng`: „119/119 Absätze, 316/316 Sätze zugeordnet; 0 Fehler, 0 Warnungen“.
* `hinweise`: „0 Fehler, 0 Hinweise; Rechtssatz-Zitate 1 geprüft, 2 nicht prüfbar“; `--nur-fehler`: 0 Fehler.
* `zitate_gate`: keine neuen Fehlzitate gemeldet (1501, Bestand 1581).
* `kernlogik`: 0 harte Verstöße, Bool-Voreinstellungen im Bestand; keine Warnung zu den neuen Modulen.
* Doppelte Sätze: Befund 28. Spannungsnamen: keine Meldung; die Art-Warnungen aus `site/build.py`: Befund 31.
* Mutation: nicht gelaufen; die Zahlen des Paketberichts sind nicht nachgeprüft.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `recht` | § 149 Abs 1, 2 | stimmt |
| `leitung`, `abs4Recht` | § 149 Abs 3, 4 | stimmt |
| `befaehigtFuerAbs4` | § 149 Abs 7 | stimmt (zweiter Parameter wirkungslos, so gewollt) |
| `bezeichnung149` | § 149 Abs 8 | Befund 7 |
| `gehoertZu2a`, `baumeisterRecht`, `holzbauRecht` | § 150 Abs 2a | stimmt |
| `kfzMit`, `ganzeFaecher`, `einzelrecht`, `darfAuch` | § 150 Abs 1 bis 23 | Befunde 1, 10 bis 14; sonst siehe Tabelle unten |
| `keinReglementiertesGewerbe` | § 150 Abs 5 S 2, Abs 21, § 162 Abs 1 | stimmt |
| `jedenfallsBerechtigte`, `jedenfallsAuch` | § 162 Abs 2 | stimmt (alle zwölf Ziffern) |
| `pressefotografFuer` | § 150 Abs 5 S 3 | stimmt |
| `regelwerk`, `listbrokingErlaubt`, `ermittelnErlaubt` | § 151 Abs 1 bis 3 | stimmt (Befunde 26, 23) |
| `ausDateiErmitteln` | Abs 5 | Befund 5 |
| `besondereDaten` | Abs 4 S 1, 2 | stimmt |
| `strafdaten` | Abs 4 S 3 | Befund 9 |
| `analyseergebnisse`, `kennzeichnung`, `herkunftsauskunft`, `auskunftsfristEnde` | Abs 6, 7 | stimmt (drei Monate ab Aussendung) |
| `loeschungRechtzeitig` | Abs 8 S 1, 2 | ein Monat, plus zwei Monate stimmt; Befund 15 |
| `loeschart` | Abs 8 S 3 | stimmt |
| `eintragungVerlangbar`, `aktualisierungRechtzeitig`, `werbungAnEingetragene`, `listenDatenVerwenden` | Abs 9 | stimmt (mindestens monatlich; Befund 26) |
| `inhaberUebermittelt` | Abs 10 | Befunde 4, 22 |
| `widerspruchErklaert` | Abs 11 | stimmt |
| `arbeitsvermittlung`, `voraussetzungNatuerlich`, `voraussetzungGesellschaft`, `ausuebungZulaessig`, `kuenstlervermittlungBestand` | § 151a | stimmt (alle Organe, Sitz oder Hauptniederlassung; Befunde 26, 36) |
| `privatauskunftBerechtigt`, `aufbewahrenBis`, `aufbewahrung` | § 152 | stimmt (ab Schluss des Kalenderjahres, Ende der Berechtigung: vernichten) |
| `itProblemloesung` | § 153 | stimmt |
| `imbiss` | § 154 Abs 1 S 1 | höchstens acht stimmt; Befund 14 |
| `frischfleisch` | Abs 1 S 2 | stimmt (≤ 10 kg) |
| `nachschauPflicht`, `mitteilungenOrdnung`, `haendlerZusatz`, `marktfahrer`, `tabakfachgeschaeft`, `handelsagentengeschaeft` | Abs 2 bis 7 | stimmt |
| `wareErfasst`, `tankstellenVerkauf` | § 157 Abs 1 Z 2 | Befund 16; sonst stimmt |
| `tankstellenDienst`, `tankstelleEinrichtungZulaessig`, `zusaetzlicheArbeitnehmer` | § 157 Abs 1 Z 1, Abs 2 | stimmt (≤ 80 m²) |
| `brauchtPfandleiherGewerbe` | § 155 Abs 1 | stimmt |
| `versteigernErlaubt` | § 155 Abs 1 | Befund 6 |
| `inhaltVollstaendig`, `genehmigung`, `ausuebungErlaubt`, `aushangErfuellt`, `aenderungGenehmigungspflichtig` | § 155 Abs 2 | stimmt (lit a bis h, Änderungen genehmigungspflichtig) |
| `auskunftUeberVerpfaender`, `mitteilungenOrdnung` | § 155 Abs 3 | stimmt |
| `versicherungGenuegt`, `anpassungRechtzeitig` | § 156 | stimmt (Höchstbetrag bei Abschluss, ein Jahr) |
| `brauchtVersteigererGewerbe` | § 158 Abs 1 | Befund 20 |
| `notariatsregelnGelten`, `versteigererPflichtenErfuellt` | § 158 Abs 1 S 2, Abs 3 | stimmt |
| `darf` | § 159 | Befunde 3, 21 |
| `vermittlungBrauchtGewerbe`, `organisationUmfasst` | § 161 | stimmt |
| `einordnung` | § 286 | Befunde 2, 17, 32 |
| `untersagt` | §§ 286, 287 Abs 1 | Messe offen und Gelegenheitsmarkt nur mit Bewilligung als Lesart ausgewiesen; `keinMarkt` Befund 2 |
| `wareZulaessig`, `auslaenderDuerfen` | §§ 286 Abs 1 S 3, 287 Abs 2, 288 Abs 2 | stimmt |
| `nachweisMitgefuehrt` | § 288 Abs 3 | Befund 18 |
| `verordnungZuErlassen`, `drittbetrauungZulaessig`, `verordnungVollstaendig` | § 289 | stimmt (Befund 26) |
| `anhoerungVerordnung`, `verstaendigungBeiAusfall`, `verfahrenBewilligung`, `bewilligungVollstaendig` | §§ 290, 291 | stimmt |
| `vergabeAngemessen`, `entgeltZulaessig` | § 292 | stimmt (keine Abgaben, nur Vergütung, höchstens Verzinsung und Tilgung der Aufwendungen für Errichtung, Erhaltung, Betrieb) |
| `marktordnungVollstaendig`, `darfEnthalten`, `marktordnungNoetig` | § 293 | stimmt |
| `ersteInstanz`, `weiterleitung`, `gebuehrenfrei` | §§ 333, 333a | stimmt |
| `uebersetzungVerlangbar`, `zugrundeZuLegendeVariante` | § 333b | Befund 24 |
| `betrauungZulaessig`, `zustaendigBetriebsanlage`, `anhoerungErfolgt` | §§ 334, 335 | stimmt (größter Teil; Gleichstand offen) |
| `ueberwacht` | § 335a | stimmt (Befund 27) |
| `polizeiWirktMit`, `andereOrganeStattPolizei`, `mitwirkungZuverlaessigkeit` | §§ 336, 336a Abs 1 | stimmt |

## §§ 150 und 162: Tätigkeiten je Absatz

| Absatz | Gewerbe | Tätigkeit | stimmt / Abweichung |
|---|---|---|---|
| 1 | Bäcker | Konditorbackwaren, Mehlspeisen | stimmt |
| 1 | Bäcker | Imbisse, Ausschank, Erzeugungscharakter | Befund 13 |
| 2 | Bodenleger | Beläge, Ausnahmen | stimmt |
| 2 | Bodenleger | Untergrund | fehlt, Befund 11 |
| 2 | Bodenleger | Parkett | stimmt |
| 2a | Baumeister, Holzbau-Meister | Aufräumen, Ausbauen, Fugen | stimmt |
| 2b | Stuckateure | Gipskarton verspachteln | stimmt |
| 2c | Dämmer | Bauwerksabdichten, Dachdeckerrechte vorbehalten | Befund 12 |
| 3 | Dachdecker | Schwarzdecker, Abdichter | stimmt |
| 4 | Fleischer | Z 1 bis 4 | stimmt |
| 5 | Berufsfotografen; Pressefotografie | Videofilme; frei; Auftraggeber | stimmt |
| 6 | Gold- und Silberschmiede; Schläger | Ohrloch, Schmuck kleben, Metalldesign | stimmt |
| 7 | Hafner | Keramiker, Fliesenleger | Keramiker fehlt, Befund 10 |
| 8 | Heizungstechnik | Anschlüsse, Rauchgasflächen, Kälte | stimmt |
| 9, 10 | Kälte-, Kommunikationstechnik | Fächer, Stromanschluss | stimmt |
| 11 | Konditor | Gebäck; Speisen, Getränke | Befund 14 |
| 12 | Kfz-Techniker | Erzeugung; fremde Fächer ‚an Kraftfahrzeugen‘ | stimmt, Lesart offen ausgewiesen |
| 13 | Land- und Baumaschinen | Kfz, Mechatroniker Maschinen | stimmt (Verweisfehler Z 39) |
| 14 | Maler | Tapeten, Wärmeisolierung | stimmt |
| 15 | Mechatroniker | Fächer, Motorräder, Stromanschluss | stimmt |
| 16, 17 | Metalldesigner, Schuhmacher | Fächer, Zusatzprüfung | stimmt |
| 18 | Fliesenleger | Natur- und Kunststeinplatten | stimmt |
| 19 | Metalltechniker | Bauführung, einfache Statik, Fächer | stimmt |
| 20 | Tapezierer | Zimmermalen, Beläge, Parkett | stimmt |
| 21 | alle | Übernahme für Textilreiniger | stimmt |
| 22 | Tischler | Bodenbeläge (inkl. Parkett), Holzstiegen innen | Befund 1; Steingut offen stimmt |
| 23 | Dämmer | Schwarzdecker, Abdichter | stimmt |
| § 162 | | 19 Tätigkeiten, Berechtigte | stimmt |

§ 149 Abs 7, 8: Befähigung stimmt; Bezeichnung weicht von § 99 ab (Befund 7).

## Zusatzfragen

1. **Nicht modelliert:** § 151 Abs 10 S 3 schwach (Befund 22); § 155 Abs 4 trägt; § 158 Abs 2 trägt nicht (Befund 20); § 287 Abs 3 trägt; § 288 Abs 1 trägt nicht (19); § 294 trägt; § 333b Abs 2 trägt; § 334 S 2 trägt; § 336a Abs 2 trägt nicht (25).
2. **Handwerksrechte:** Tabelle oben. Schlussteile am Text geprüft; Umkehrschlüsse keine in §§ 150, 162 (Ergebnis durchwegs ‚aus dieser Stelle nicht‘), aber ein falsches Nein bei 1 und 12.
3. **§ 151:** Einwilligung und Besondere Daten: Befunde 4, 5, 9. Fristen: ein Monat (plus zwei) für Löschung, drei Monate ab Aussendung für die Herkunft, freie Tage mit offen behandelt. Liste: Fachverband, kostenlos, mindestens monatlich, nur zum Unterbinden. § 174 TKG: Befund 23. Vergleich mit DSGVO-/DSG-Modulen: kein Widerspruch gefunden, aber auch keine Verknüpfung.
4. **§§ 151a bis 157:** EWR-Gleichstellung als Wertung; sieben Jahre ab Jahresende, Vernichtung bei Ende stimmt; Imbiss Befund 14; Tankstellen: Verkauf während der Betriebszeiten, Waren Befund 16. ÖZG und § 32 GewO werden nur genannt, nicht gerechnet; kein Widerspruch.
5. **Pfandleiher, Versteigerer:** Definition, Geschäftsordnung samt Änderungen, Verschwiegenheit, Versicherung und Jahresfrist stimmen; Befunde 6, 20. NO-Vorschriften (§§ 87a bis 87e) nur als Verweis, kein Widerspruch; Notarbefugnis fehlt (20).
6. **§§ 159, 161:** Am RIS: § 50b ÄrzteG (heute) verlangt Privathaushalt, regelmäßige Anwesenheit, höchstens drei Personen, Anleitung, Prüfung der Fähigkeit, Hinweis auf Ablehnung, Befristung, Schriftform (mündlich nur ausnahmsweise mit Dokumentation binnen 24 Stunden), Widerruf. § 3b GuKG: Anordnung schriftlich, Einwilligung, Anleitung, ‚sobald Umstände vorliegen‘. § 15 GuKG hat heute fünf Absätze (Delegation in Abs 5 Z 1); Abs 7 mit genau dieser Delegation gab es in der Fassung ab 2016. `HBeG/Betreuung.lean` und die GuKG-Module beantworten die Insulin-Frage nicht. Befunde 3, 21, 34.
7. **Märkte:** Befunde 2, 8, 17, 32, 33. Bewilligung oder Verordnung, Verbote, Ausländer, Vergabe, Entgelt, Marktordnung stimmen. Gewerbsmäßigkeit nach § 1 (privater Verkauf) rechnet das Modul nicht und die Frage braucht sie nicht, weil § 287 Abs 1 an den Verkauf in der Art eines Marktes anknüpft.
8. **Behörden:** BVB erste Instanz, Betriebsanlage nach größtem Teil der Grundfläche, § 333a befreit von Stempelgebühren und Verwaltungsabgaben des Bundes; § 336 Aufzählung vollständig. `polizeiWirktMit` für Nichtgenanntes ergibt ‚aus dieser Stelle nicht‘: kein Umkehrschluss.
9. **Fragen:** alle höchstens fünf Sätze, ‚Sie‘, klare Antwort voran; Mängel in 29, 33 bis 35 (Bäcker in Ordnung). **Fehlerseite:** trägt. BGBl. I Nr. 111/2002 nennt in § 150 Abs 13 „§ 94 Z 39“ bei den Mechatronikern, ebenso die RIS-Fassung von 2002 (`NOR40032658`); die weiteren genannten Fassungen nicht nachgeprüft. **Kandidaten:** § 159 Abs 3 Z 2 (‚§ 15 Abs 7 GuKG‘) trägt; § 335a Abs 3 Z 8 trägt (das EU-Amtsblatt führt die Verordnung 2023/2486 als L 2023/2486, nicht 2485).

RIS-Schreibfehler, nur genannt: § 151 Abs 1 nennt für die DSGVO „ABl. Nr. L 199 vom 4.5.2016“, amtlich ist L 119.

**Vor der Fassung / nicht geregelt:** Paket 7 trennt sauber (äußeres `none` = vor der Fassung, inneres `some none` = nicht geregelt), nutzt aber nicht `Aussage` aus Paket 4; keine Vermischung gefunden. Übergang: vor den Fassungsdaten `none`; §§ 376 ff nicht geprüft.

**Tote Parameter, Bool statt Wertung:** `befaehigtFuerAbs4` (individuelle Befähigung) und `handelsagentengeschaeft` (ständige Betrauung) sind gewollt wirkungslos. Keine weiteren auffälligen Bool-Fälle.

**@key:** `p286/abs4` ohne Eingabe (17); `p286/abs3` ohne Produktionsbedingung (17); `p151/abs10` nur teilweise (4). Sonst an der Stelle gerechnet.

**Schnittstellen:** `Gastgewerbe111` (§ 111 Abs 4 Z 4 Bäcker und Fleischer; § 111 Abs 2 acht Plätze) beantwortet andere Fragen, kein Widerspruch zu §§ 150, 154. `Nebenrechte32` nur genannt. § 99/§ 149 Abs 8: Befund 7.

## Satz für Satz

§ 149 (Befund 7), § 150 (1, 10 bis 14), § 151 (4, 5, 9, 15, 22, 23), §§ 151a bis 153 (36), § 154 (14), § 155 (6), § 156 (in Ordnung), § 157 (16), § 158 (20), § 159 (3, 21), §§ 161, 162 (in Ordnung), § 286 (2, 17), § 287 (in Ordnung), § 288 (18, 19), §§ 289 bis 291 (in Ordnung), § 292 (8 nur Rechtssatz), § 293 (in Ordnung), § 294 (in Ordnung), §§ 333, 333a (in Ordnung), § 333b (24), §§ 334, 335, 335a, 336 (in Ordnung), § 336a (25).

## Rechenproben

* § 149: `leitung` (verschiedene Gewerbe ja, Recht nach Abs 4, Holzkonstruktion) = selbst; ohne Recht = nur unter Baumeister.
* § 150: Bäcker, Ausschank ohne Charakterwahrung = aus dieser Stelle nicht.
* § 151: Aussendung 1. 6. 2026, Ende der drei Monate 1. 9. 2026.
* §§ 151a, 152: Vorgang 2026: bis 31. 12. 2033; am 1. 1. 2034 keine Pflicht.
* § 154: neun Plätze ergibt nein.
* §§ 155, 156: Deckung 99 gegen Höchstbetrag 100 = nicht genügend; Erhöhung 1. 6. 2026, Anpassung am 2. 6. 2027 verspätet.
* § 159: Insulin ohne Übertragung = aus dieser Stelle nicht.
* § 286: Wiese, mehrere, regelmäßig = Markt; ohne Verordnung verboten.
* § 335: Flächen 100 und 99 = Bezirk 1; 50 und 50 = offen.

## Rechtsprechung

| Zitat | Ergebnis |
|---|---|
| VwGH 2008/11/0126 (X01) | passt |
| VwGH Ro 2017/04/0016 (J07) | passt |
| VwGH 2013/04/0085 (X01) | passt |
| VwGH Ra 2014/09/0010 (L02) | passt |
| VwGH 2011/04/0023 (X01) | passt |
| VwGH 98/01/0257 (X07) | passt nicht (Befund 8) |
| VfGH B 769/03 | passt |
| VfGH V 71/04 | passt |
| VfGH G 329/2016 | passt |
| OGH 6 Ob 19/23x | nur als Geschäftszahl im Rechtssatzverzeichnis gefunden, Entscheidungstext nicht gelesen; Aussage nicht bestätigt |

Nachgeholte Abfragen (VwGH, soweit nicht anders gesagt): § 151a: Ra 2025/04/0169 (Befund 36). § 152: Ro 2019/04/0232 (Begriff der Kreditauskunftei, ändert nichts). § 154: 2011/04/0049, § 155: 2011/04/0031, § 157: Ro 2018/04/0010, § 293: Ro 2019/04/0001, § 336: Ra 2024/04/0330 und 2008/04/0216: ändern kein Ergebnis. Zu §§ 161, 162, 287, 288, 290, 294 und 333b keine Treffer.

## Eigene Mutanten

keine (Vorgabe).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Build, Mutation, Gate, die Mutationszahlen des Paketberichts, §§ 376 ff, die Texte der Entscheidungen zu 6 Ob 19/23x und § 336a, frühere Fassungen auf der Fehlerseite außer 2002.

## Erledigung

35 Befunde umgesetzt, Befund 8 nicht: er trägt nicht. Die Module bauen mit `--wfail`; kein Gate, kein Vollbau.

| Nr. | Erledigung |
|---|---|
| 1 | Tischler erhalten bei Parkettböden `ja`. |
| 2 | `mehrereVerkaeufer` gestrichen; die fehlende Mindestzahl ist eine Wortlautfrage. Ein einzelner Verkäufer fällt damit unter das Verbot, wenn die übrigen Merkmale vorliegen. |
| 3 | Bei medizinischen Umständen rechnet Abs 2 wie Abs 3 Z 1: § 3b GuKG, im Einzelfall, nicht überwiegend. |
| 4 | Besondere und strafrechtliche Daten trotz Untersagung: `offen`, bei fehlenden Voraussetzungen des Abs 4 verletzt; Wortlautfrage. |
| 5 | Neuer Ergebniswert `Schranke.stehtNichtEntgegen` statt `ja`; ebenso bei den übrigen ‚nur‘-Funktionen zu § 151. |
| 6 | Verspätet, aber bezahlt: kein Versteigern mehr; Teilzahlung bleibt Verzug (`Zahlung`). |
| 7 | `bezeichnung149` rechnet über `Baumeister99.bezeichnung`: nur Satz 1 ist vor dem 14. 9. 2012 offen. |
| 8 | Nicht geändert. Der Rechtssatz VwGH 98/01/0257 (X07) endet mit: „ob nicht die Begrenzung seiner Höhe nach dem letzten Satz dieser Bestimmung einem privaten Erwerbsinteresse im Sinn des § 5a SPG 1991 entgegensteht“. Die Wiedergabe im Modul stimmt. |
| 9 | `strafdaten` und `besondereDaten` geben bei erfüllter Bedingung nur ‚steht nicht entgegen‘. |
| 10 | Keramiker ergänzt. |
| 11 | Untergrund als eigener Zusatz (`untergrundFuerBelag`). |
| 12 | Dachdecker beim Bauwerksabdichten `offen`. |
| 13 | `baeckerImbisseVerabreichen` verlangt eigene Erzeugnisse. |
| 14 | Speisen und Getränke getrennt: `konditorSpeisen`, `konditorGetraenke`, `imbissSpeisen`, `imbissGetraenke`. |
| 15 | `loeschungErfuellt` verlangt Kostenlosigkeit. |
| 16 | Verbandzeug nur in Behältern nach § 102 Abs 10 KFG. |
| 17 | Bauernmarkt, Wohltätigkeit (kurze Dauer, herkömmlich, Zweck) und Messe getrennt; offene Merkmale des Abs 4 geben `offen`. |
| 18 | Markt-Bezug und Vorweisen auf Verlangen ergänzt. |
| 19 | Als Grenze im Kopf: die Funktionen fragen nicht nach Gewerblichkeit und gelten so auch für ausgenommene Tätigkeiten. |
| 20 | Befugnis nach anderer Vorschrift ist ein eigener Ausgang (`Berechtigungserfordernis.ueberAndereVorschrift`). |
| 21 | „im Einzelfall“ ist Eingabe. |
| 22 | `untersagungBeruehrtVertrag`. |
| 23 | Vorbehalt DSGVO und § 174 TKG 2021 im Kopf und in den Doc-Texten; ein Modul zu § 174 TKG gibt es nicht. |
| 24 | Beide Funktionen zu § 333b fragen, ob es eine Beilage zu einer Eingabe auf Schriften nach der GewO ist. |
| 25 | `datenErmaechtigung` rechnet § 336a Abs 2. |
| 26 | `regelwerk` und `drittbetrauungZulaessig` gestrichen (mit Grund als nicht modelliert), die anderen an die Bedingung der Stelle gebunden. |
| 27 | Satz `ueberwacht_nur_vermittler` für jeden Rechtsakt. |
| 28 | `grenze_groesster_grundflaechenteil`. |
| 29 | Die vier Fragen geändert; jede Aussage der Antwort steht im Satz, die Insulin-Frage mit `uebertragungErfuellt`. |
| 30 | Grenztests ergänzt. |
| 31 | Die Stellen stehen unter ‚Wortlautfragen ohne eigenen Rechtssatz‘. |
| 32 | Doc-Texte zu §§ 286 Abs 3 bis 5 berichtigt. |
| 33 | Flohmarkt-Frage nennt Bauernmärkte und Wohltätigkeit, ohne ‚mehrere Personen‘. |
| 34 | Insulin-Frage nennt, wer überträgt und die Kernbedingungen. |
| 35 | ‚Werbung ohne Ihre Anschrift ist davon nicht erfasst.‘ |
| 36 | VwGH Ra 2025/04/0169 eingearbeitet: nachgelagerte Tätigkeiten sind keine Arbeitsvermittlung. |

### Mutation

Die neun Module vollständig: 872 Mutanten, 787 gültig, 751 getötet, 36 überlebt (26 symmetrische Vertauschungen, 10 äquivalente oder folgenlose Änderungen; Liste im Paketbericht). `Schranke.nur` hatte zunächst keinen Killer und ist jetzt durch `schranke_nur_ist_keine_erlaubnis` gebunden.

### Offen

* Der Beginn der Fassungen von § 50b ÄrzteG und § 3b, § 15 GuKG ist nicht nachgeprüft; `uebertragungErfuellt` antwortet deshalb erst ab dem 25. 12. 2026.
* `uebertragungErfuellt` rechnet Dokumentation, Widerruf und die Ausnahme für zwei Haushalte nicht.
* Die Vorgabe von höchstens 30 RIS-Abrufen ist ungefähr ausgeschöpft, zum Teil durch eine zu weite Entscheidungssuche.
