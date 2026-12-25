# Review GewO 1994, Paket 1 (§§ 3–41, Commit 08ceb910f)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nicht reif**. Die einzelnen Korrekturen sind klein, aber es sind mehrere, davon vier mit falschem Ergebnis.
Zahl je Klasse: Klasse 1: 4 · Klasse 2: 8 · Klasse 3: 3 · Klasse 4: 3.
Zeilenangaben relativ zu `AustrianLawLean/`. Nichts gebaut, keine Mutation, kein Gate; alle Rechenproben von Hand nachgelesen.

## Befunde

**Klasse 1 – falsches Recht**

1. § 14 Abs 3 Satz 1 (`p14/abs3/satz1`), GewO/Voraussetzungen8.lean:417: `auslaenderDarf` verlangt das Aufenthaltsrecht des EU/EWR-Bürgers (`ankerHatAufenthaltsrecht`). Im Satz „Familienangehörige … die das Recht auf Aufenthalt … genießen“ sind es die Familienangehörigen, die das Recht genießen (vgl. Art 23 RL 2004/38/EG). Richtig: das Aufenthaltsrecht der Person selbst verlangen; Feld und Doc-Text anpassen.
2. § 11 Abs 3 (`p11/abs3`), GewO/Uebergang11.lean:240: `letzterGesellschafter` setzt „Abs. 5 und 6 gelten sinngemäß“ nur teilweise um. Ist der verbleibende Gesellschafter eine Gesellschaft, fehlen die sinngemäße Anwendung von Abs 5 Satz 3 (§ 9 Abs 2: Geschäftsführer, längstens sechs Monate) und der Fall ohne Geschäftsführer; Ergebnis `entstandenBleibt`, obwohl nur befristet weiterausgeübt werden darf. Richtig: Gesellschaftseigenschaft und Geschäftsführer als Eingaben, oder diesen Fall offen lassen und benennen.
3. § 3 Abs 1 Z 1 (`p3/abs1/z1`), GewO/Ausnahmen3.lean:133 (mit `teilAusgenommen`, Zeile 115): Wird eine nach Z 1 ausgenommene Vorschrift als Paragraf übergeben (Anmeldung § 339, Befähigung §§ 16 ff, § 52 Abs 1), antwortet `wirkung3` mit `.sinngemaess`. Richtig: die Paragrafennummern auf die Konstruktoren `.anmeldung`/`.befaehigung`/`.anzeigepflicht52` abbilden oder diese Nummern nicht zulassen.
4. § 39 Abs 2 Satz 2 (`p39/abs2/satz2`), GewO/Geschaeftsfuehrer39.lean:222: Die Anstellung „mindestens zur Hälfte“ verlangt der Wortlaut nur von dem „gemäß Abs. 1 … zu bestellende[n]“ Geschäftsführer. Ein freiwillig bestellter Geschäftsführer (natürliche Person als Inhaber mit Befähigung) bekommt ohne Anstellung `.nein`. Richtig: Eingabe, ob eine Bestellpflicht besteht.

**Klasse 2 – fehlende Stelle oder unehrlicher Ergebnistyp**

5. §§ 41, 43, Frage `frage_tischlerei_geerbt`, Fragen/Gewerbe.lean:107: Die Antwort „Ja, … dürfen Sie den Betrieb weiterführen“ verschweigt, dass nach § 43 Abs 1 das Recht des Ehegatten erst mit dem Ende des Fortbetriebsrechts der Verlassenschaft entsteht (vorher führt die Verlassenschaft fort), dass er den Fortbetrieb „ohne unnötigen Aufschub“ der Bezirksverwaltungsbehörde anzeigen muss und dass ein Verzicht nur einen Monat lang möglich ist (§ 43 Abs 3). Wer nach der Antwort handelt, übersieht die Anzeige. Richtig: Zeitpunkt und Anzeige in zwei kurzen Sätzen nennen (die fünf Sätze sind dafür umzubauen).
6. § 39 Abs 2 (`p39/abs2/satz1`), GewO/Geschaeftsfuehrer39.lean:237: `entsprichtAbs2` antwortet bei jeder eingetragenen Personengesellschaft `.offen`, auch wenn Zustimmung, Anordnungsbefugnis oder Wohnsitz sicher fehlen (Feststehend schlägt offen). `befreiung` wird dadurch ebenfalls offen. Richtig: erst die sicheren Ausschlüsse (`.nein`), dann `.offen` für § 9 Abs 3.
7. § 11 Abs 5 Satz 3 (`p11/abs5/satz3`), GewO/Uebergang11.lean:232: `nachfolgerOhneGeschaeftsfuehrer` prüft weder `erfuelltVoraussetzungen` noch den Fortbestand der übergegangenen Berechtigung; mit `.nein` kommt trotzdem `darfOhne`. Richtig: an das Ergebnis von `nachfolger11` binden.
8. § 41 Abs 5 (`p41/abs5/satz1`), GewO/Fortbetrieb41.lean:152: Die Voraussetzung, dass das Fortbetriebsrecht der Verlassenschaft oder der Insolvenzmasse zusteht, fehlt; die Funktion kennt den Berechtigten nicht. Richtig: Berechtigten als Eingabe.
9. § 16 Abs 1 (`p16/abs1`), betrifft die Verbindung zu GewO/Gewerbe.lean: Die Frist „binnen einem Monat“ für den neuen Geschäftsführer, wenn er wegen fehlender Befähigung bestellt war (und die Ausnahme für Rauchfangkehrer), rechnet keine Funktion. Das Paket kennt beim Ausscheiden nur die sechs Monate des § 9 Abs 2. Der Satz liegt außerhalb der neuen Module; er sollte ergänzt oder an `weiterausuebung9` als fehlend benannt werden. Die Aussage der GmbH-Frage (GmbH, § 9 Abs 2) ist davon nicht berührt.
10. § 13 Abs 1 Satz 2 und Abs 8 (`p13/abs1/s1/satz1`, `p13/abs8/satz1`, `satz2`), GewO/Nachsicht26.lean:54, 59, 60: Die Begründung „nicht modelliert“ trägt nicht. Die Fünfjahressperre ab Rechtskraft, ihre Erstreckung auf Personen mit maßgebendem Einfluss und der Gastgewerbe-Ausschluss nach den §§ 28–31a SMG sind rechenbar. Folge: `GewO.ausuebung` (Gewerbe.lean:307) kann solchen Personen `darfAusueben` geben; auch Abs 4–7 sind dort nicht angebunden.
11. § 33 Abs 2 Satz 1 (`p33/abs2/satz1`), GewO/Nebenrechte32.lean:317: `sicherheitsfachkraft` antwortet für `.anderer` mit `some false`. Der Satz sagt, wer „auch … berechtigt“ ist, nicht, dass sonst niemand darf (Schweigen ist kein Nein). Richtig: Ergebnis „aus diesem Satz nicht berechtigt“ oder `none`.
12. § 18 Abs 3 Satz 1, Abs 5 Satz 2 und 3, § 38 Abs 1, GewO/Befaehigung17.lean:128, 130, 131 und GewO/Geschaeftsfuehrer39.lean:72: Begründungen schwach. „Fachliche Tätigkeit“ hat denselben Bau wie der als Wertung modellierte Satz 2; welche Abschlüsse zählen (Abs 5), will eine Person mit Bachelor wissen; Unübertragbarkeit (§ 38 Abs 1) ist rechenbar (VwGH Ra 2022/03/0122).

**Klasse 3 – schwacher Satz oder Test**

13. `p41/abs3`, GewO/Fortbetrieb41.lean:85: `Lage41.stillgelegt` wird nie gelesen; der Satz ∀ x, f(stillgelegt := true) = f(stillgelegt := false) fehlt.
14. `p21/abs2`, GewO/Meisterpruefung20.lean:178 und 191–193: `alleTeile` trägt acht Schlüssel und ist eine feste Liste; Inhalt der Module, Ausbilderprüfung/Ausbilderkurs, `z3/satz2` und die Kurzform in `p22/abs5` werden nicht gerechnet. Schlüssel entsprechend als `@nicht-modelliert` führen oder rechnen.
15. `p38/abs3/satz2` und `p18/abs7`, GewO/Geschaeftsfuehrer39.lean:132, GewO/Befaehigung17.lean:361: `some false` für andere Ereignisse bzw. andere Gewerbe liest sich wie ein Nein; ein Ergebnistyp „daraus nicht“ wäre ehrlicher.

**Klasse 4 – Prosa**

16. GewO/Nachsicht26.lean:55: „die Vergleichbarkeit ist eine Eingabe“ – eine solche Eingabe gibt es nicht (betrifft auch p13/abs2/satz2, abs3/s1, abs4/satz2).
17. GewO/Nachsicht26.lean:130: Der Name `personNachAbs123456` schließt Abs 4 scheinbar ein; gemeint sind Abs 1–3, 5 und 6.
18. GewO/Ausnahmen3.lean:44 (VwGH 2006/04/0131): Der Rechtssatz sagt „nicht schlechthin bereits eine genehmigungspflichtige Betriebsanlage“, der Modultext „ist noch keine“.

## Werkzeuge

- `tools/stellen.py <9 Module> --streng`: 116/116 Absätze, 299/299 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
- `tools/hinweise.py <9 Module> --nur-fehler`: 0 Fehler, 0 Hinweise; 5 Rechtssatz-Zitate geprüft, 5 nicht prüfbar (kein Text im Zwischenspeicher).
- `verify/zitate_gate.py`: 1512 Fehlzitate, Bestand 1581 (darunter); 241 Dateien offline übersprungen, neue Zitate sind damit nicht vollständig geprüft.
- `verify/kernlogik.py`: 1421 Bool-Vorgaben (Bestand gleich), 0 harte Verstöße, 3 Warnungen außerhalb der neuen Module.
- `doppelte-saetze.py`: nur gleiche Satznamen in anderen Namensräumen (`abs3_beispiele`, `antritt_beispiele`, `post_beispiele`, `untergang_beispiele`), unschädlich. `spannung-namen.py`: kein Fund.
- Mutationsbericht lag nicht vor; keine eigenen Mutanten.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| ganzAusgenommen, teilAusgenommen | § 3 Abs 1 Z 2 | stimmt |
| wirkung3 | § 3 Abs 1, 2 | Befund 3 |
| untersagung3 | § 3 Abs 3 | stimmt |
| nachsichtVonUntersagung | § 3 Abs 4 | stimmt |
| istDienstleistung | § 4 Abs 3 | stimmt |
| hausfremdZahl, garage4 | § 4 Abs 1, 2, 4 | stimmt (mehr als 50; hausfremde Fahrzeuge; Lesart zu Abs 2 offengelegt) |
| postDienstleistung | § 34 | stimmt |
| eigenberechtigung8, anmeldungTrotzdem8, handelnder8, nachVerlust8, nachpruefung8 | § 8 Abs 1–4 | stimmt |
| geschaeftsfuehrerPflicht9, verkuerzungPflicht9, fristEnde9, weiterausuebung9 | § 9 Abs 1, 2 | stimmt; zur Verbindung mit § 16 Befund 9 |
| wegGenuegt, todesfall9, abs3Entsprochen | § 9 Abs 3–6 | stimmt (Todesfall nach Ende der Abhandlung ohne Folge) |
| umwandlung12 | § 12 | stimmt |
| familienangehoerig, erstantrag14, bescheinigung14, auslandsTraeger14, zusatzWeg145 | § 14 Abs 1 Satz 3, Abs 2, 3 Z 1–3, 4, 5 | stimmt; Fremdenrecht bleibt Eingabe |
| auslaenderDarf | § 14 Abs 1, 3 | Befund 1 |
| hindernis15 | § 15 | stimmt |
| standJuristischePerson, standPersonengesellschaft, liquidatorAnzeige | § 11 Abs 1, 2 | stimmt (Untergang ist nicht Auflösung, vgl. VwGH 2007/04/0013) |
| istUmgruendung, fristEnde11, rechtzeitigBis, gehalten11, nachfolger11 | § 11 Abs 4–6 | stimmt |
| nachfolgerOhneGeschaeftsfuehrer | § 11 Abs 5 Satz 3 | Befund 7 |
| letzterGesellschafter | § 11 Abs 3 | Befund 2 |
| verbundenesGewerbe | § 6 | stimmt |
| industrieForm, betriebsstaetteZulaessig, paragraf7Anwendbar, industrieWirkung, istAusnahme, nachweisNoetig | § 7 Abs 1–6 | stimmt |
| dreiInFuenf, weitergeltung17 | § 17 Abs 1, 2 | stimmt (bei § 18 Abs 4 ist eine Lesart möglich, die statt „nicht geregelt“ den Nachweis verlangt) |
| leitendeStellung, betriebsleiter, schulNachweis | § 18 Abs 3, 5 | stimmt; zu den Begriffssätzen Befund 12 |
| gaertnermeisterGenuegt | § 18 Abs 7 | Befund 15 |
| individuelleBefaehigung, zusatzpruefungOffen, fachuebergreifend, einfacheTaetigkeit, teilgewerbeBelegArt | §§ 19, 23, 30, 31 | stimmt |
| antritt, abzulegen, meisterBezeichnung, meisterBetrieb, staatlichGeprueft, staatlichGeprueftBetrieb, bezeichnung22, eigeneBezeichnung, mitMeisterTitel, meisterWortImBetrieb, guetesiegelVierGewerbe, erlasser, unternehmerpruefungVollstaendig | §§ 20–22, 24, 25 | stimmt |
| alleTeile, modul3Dauer | § 21 Abs 2 | stimmt, aber Befund 14 |
| vermittlungsAusschluss13, einflussAusschluss13, zweckAusschluss13, rechtstraegerAusschluss13 | § 13 Abs 4–7 | stimmt; nicht an ausuebung angebunden (Befund 10) |
| gruendeAus, p26Erfasst, nachsicht26, nachsicht27 | §§ 13 Abs 1–3, 26, 27 | stimmt (Prognose-Wortlaut und „keine Nachsicht“ bei Abs 8 stimmen) |
| umfang29 | § 29 | stimmt |
| nebenrecht, rechtzeitigBeauftragt, inGesamtgrenze, ergaenzungZulaessig, schwerpunktGewahrt, fachkraefteGenuegen, teilgewerbeArbeitnehmer, bedrucken, abfallGewerbe, versicherungsvermittlung, pruefrecht | §§ 32, 33 Abs 1 | stimmt (30 % vom Gesamtumsatz, 15 % von der gesamten Leistung, je „höchstens“) |
| sicherheitsfachkraft, fachgebietBeschraenkt | § 33 Abs 2 | Befund 11; Ingenieurbüro stimmt |
| lizenz, istGewerbetreibender, inEwr, wohnsitzPflichtEntfaellt, bestellpflicht, wohnsitzGenuegt, pflichtErfuellt, befreiung | §§ 38, 39 Abs 1, 2a, 3, 5 | stimmt (Abs 1 Z 2 nur EWR, Abs 2a auch Schweiz: so im Wortlaut); Rauchfangkehrer siehe Befund 9 |
| anzeigeNachP345 | § 38 Abs 3 Satz 2 | Befund 15 |
| anstellungsBedingung, entsprichtAbs2 | § 39 Abs 2 | Befunde 4, 6 |
| uebergegangen, fortbetriebsrecht, geschaeftsfuehrerNoetig, nachsehbar | § 41 Abs 1–4 | stimmt (Kind bis zum 24. Geburtstag; Abs 2 schließt nur Z 2 aus) |
| vertreterAlsGeschaeftsfuehrer | § 41 Abs 5 | Befund 8 |

## Zusatzfragen

1. **Nicht modellierte Stellen (62: Befaehigung17 25, Meisterpruefung20 18, die übrigen Module 19), Stelle für Stelle:**

| Stelle | Begründung hält? |
|---|---|
| p18/abs1/satz1, satz2; p31/abs3; p25/abs2/satz2, abs3/satz1; p22/abs3/satz3 | ja, Verordnungsermächtigung bzw. Vorgabe an den Verordnungsgeber |
| p18/abs2/satz1 und z1–z11 (12 Stellen) | ja, Katalog der Beleg-Arten ohne eigene Folge |
| p18/abs3/satz1; p18/abs5/satz2, satz3 | schwach (Befund 12) |
| p18/abs4 | ja, ohne Verordnung keine Folge (Zehnjahresregel im Ergebnis bei § 17 Abs 2 gerechnet) |
| p18/abs5/satz4; p39/abs5/satz2 | ja, Redaktionsvermerk |
| p19/t1/satz3 | ja, Verweis auf § 373d Abs 4 (Paket 10) |
| p23/t1/satz2 | ja, Prüfungsinhalt |
| p31/abs2/satz1 | ja, Verordnung bestimmt die Tätigkeiten |
| p31/abs4; p25/abs3/satz2 | ja, Zuständigkeit/Bescheid ohne eigene Voraussetzung |
| p20/abs1/satz1–3; p21/abs1/satz1, satz2; p22/abs1, abs2/satz1, satz2; p25/abs1 | ja, Ziel und Gestaltung der Prüfung |
| p24/abs1/satz2, abs2/satz1, satz2, abs3, abs4 | ja, Verordnungsverfahren und Organisation |
| p28a/t1 | ja, entfallen |
| p3/abs3/satz2 | ja, Verweis auf die noch nicht modellierten §§ 85–91 |
| p7/abs3 | ja, Auslegungsregel |
| p8/abs4/satz2 | vertretbar; die Anzeigepflicht wird aber nirgends genannt |
| p8/abs5 | ja |
| p13/abs1/s1/satz1; p13/abs8/satz1, satz2 | nein (Befund 10) |
| p13/abs1/s1/satz5, abs2/satz2, abs3/s1, abs4/satz2 | nur teilweise: Die ausländischen Tatbestände betreffen Antragsteller unmittelbar und wären als Wertung „vergleichbar“ eingebbar (Befunde 10, 16) |
| p32/abs1/satz1 | ja, Einleitungssatz |
| p38/abs1 | schwach (Befund 12) |
| p39/abs1/satz1; p39/abs4/satz1 | vertretbar; die Anzeige ist Eingabe bei `befreiung` |
| p39/abs2/s1/satz4; p39/abs4/satz2, satz3 | ja, erloschenes Übergangsrecht bzw. Behördenmeldungen |

2. **§§ 3, 4:** Pflichtmitgliedschaft im Wettbewerb, Dienstleistungen in Privatwohnungen und Schutzhütten kommen im geltenden Wortlaut der §§ 3 und 4 nicht vor. § 4 (mehr als 50, hausfremde Fahrzeuge, nicht Mieter; Arbeitgeberregel in Abs 4 geht vor) und § 34 stimmen. Zu § 3 Befund 3.
3. **§§ 8, 12, 14, 15, 13:** § 8, § 12, § 15 stimmen; § 14 bis auf Befund 1. Offen bleibt das Fremdenrecht (Aufenthaltsrecht, Asyl als Erwerbsaufenthalt) als Eingabe; Staatsvertrag ebenso. § 13: Gewerbe.lean enthält Abs 1 (ohne Gastgewerbesatz und Auslandstaten), Abs 2 (726 Euro, unter fünf Jahre), Abs 3; Tilgung ist eine Ja/Nein-Eingabe. Nachsicht26 ergänzt Abs 4–7; Abs 8 nur als „keine Nachsicht“ (Befund 10).
4. **§ 11:** Fristen sechs Monate ab Eintragung bzw. Ausscheiden (keine Zweimonatsfrist im § 11; zwei Wochen für den Liquidator), Folge Ende der Berechtigung. Monatsrechnung nach § 32 Abs 2 AVG; der nach § 33 AVG verschobene Endtag (Samstag, Sonntag, Feiertag, Karfreitag, 24. 12.) bleibt offen. VwGH 2003/04/0138: materiellrechtliche Frist. Fehler: Befunde 2 und 7.
5. **§§ 16–19, 22, 23:** `nachweisNoetig` benützt `Gewerbe.befaehigungsnachweis`; dieses berücksichtigt § 7 Abs 5 nicht selbst, die Verbindung ist sonst stimmig. Befähigungsnachweis, individuelle Befähigung und Verordnungen sonst in Ordnung; Befund 9 zu § 16 Abs 1.
6. **§§ 26–28a:** Wortlaut der Prognose stimmt, Abs 4 stimmt, für Abs 8 keine Nachsicht; § 27 stimmt; für Abs 7 keine Nachsicht vorgesehen. § 13 Abs 8 selbst wird nicht gerechnet (Befund 10).
7. **§§ 29, 32, 33:** 30 % beziehen sich auf den Gesamtumsatz des Wirtschaftsjahres (alle ergänzenden Leistungen zusammen), 15 % auf die gesamte Leistung bei reglementierten Gewerben; beide Grenzen einschließlich. Nenner null: Gesamtumsatz 0 und Ergänzendes 0 ergibt ja, gesamte Leistung 0 lässt nur Anteil 0 zu; widersprüchliche Eingaben ergeben nein. Beauftragung am selben Tag wie die Abnahme bleibt offen. § 32 setzt eine Gewerbeberechtigung voraus (VwGH Ra 2024/04/0417), im Modell nur stillschweigend.
8. **§§ 38, 39, 41:** § 39 Abs 1, 2a, 5 stimmen; halbe Arbeitszeit als 2 × Stunden ≥ Normalarbeitszeit. Die sechs Monate stehen in § 9 Abs 2, nicht in § 39; eine Zweimonatsfrist gibt es dort nicht. § 41 stimmt bis auf Befund 8; Beginn und Ende je Fortbetrieb und der Verzicht (§§ 42–45) sind Paket 2, wirken aber auf die Frage (Befund 5).
9. **Drei Fragen:** Alle haben `**Frage:**`/`**Antwort:**`, Sie-Form, höchstens fünf Sätze, keine Sätze über das Modell. GmbH: richtig, der Satz trägt die Antwort. Tischler malt aus: richtig (15 %-Grenze, Abnahme); der Schwerpunktvorbehalt des § 32 Abs 2 fehlt, geringfügig. Tischlerei geerbt: Befund 5 – hier kann jemand die Anzeige versäumen.
10. **Rechenproben:** § 3/4: 51 Fahrzeuge (mehr als 50) → nicht ausgeschlossen. § 9: Ausscheiden 15. 3. 2026 → bis 15. 9. 2026 darfOhne, 16. 9. darfNicht; Ausscheiden 13. 3. → Ende Sonntag 13. 9., am 14. 9. offen. § 11: Eintragung 16. 3. 2026 → Ende 16. 9.; Eintragung 19. 3. → Ende Samstag 19. 9., 21. 9. offen, 22. 9. beendet. § 17: 35 Monate nötig, 36 nicht. § 20: Lehrabschluss und 36 Monate → Module 1B, 2B, 3, 4. § 26: zwei Gründe, nur einer nachgesehen → nicht zu erteilen. § 32: 30 000 von 100 000 und 1 500 von 10 000 → ja, 30 001 → nein. § 39: 20 von 40 Stunden ja, 19 nein. § 41: geboren 26. 12. 2002 am 25. 12. 2026 steht, geboren 25. 12. 2002 steht nicht.
11. **Übrige nicht modellierte Stellen:** in Ordnung außer Befund 10 und 12; Uebergang11 und Fortbetrieb41 haben keine.
12. **Ergebnistypen:** Befunde 6, 11, 15 (Nein statt offen oder „daraus nicht“), 13 (toter Parameter). `alleTeile` liest nur eine Liste vor (14).
13. **@key:** Alle Schlüssel tragen eine Funktion oder einen Satz; nicht wirklich gerechnet sind die in Befund 14 genannten.
14. **Schnittstellen und Rechtsprechung:** Schnittstellen siehe Befunde 9 und 10. Kein nachgeholter Treffer ändert ein gerechnetes Ergebnis. Abfragen: § 6, § 20, § 21, § 25, § 33 ohne Treffer; § 16 (7), § 17 (1: VwGH 97/04/0019), § 22 (2: 96/04/0161, 94/04/0230), § 30 (1: 97/04/0173), § 31 (5, u. a. 2012/04/0067), § 11, § 26, § 32, § 39, § 41 über die ersten zehn hinaus; VfGH G227/2017 und G266/2016 zu § 39 Abs 2.
15. **Übergang:** Vor dem Beginn der verwendeten Fassung liefert jede Funktion `none`. Die §§ 376 ff wurden nicht geprüft.
16. **Werkzeuge und Module:** siehe oben. Grenzfalltests fehlen zu Befund 2, 4, 6, 7. Keine Spannungen, also keine `Art` zu prüfen. Alle Modulköpfe haben einen verständlichen Befund und den Schlusssatz „Keine Rechtsauskunft. Siehe README.“

## Rechtsprechung

| Geschäftszahl (Gericht) | Einordnung |
|---|---|
| VwGH Ra 2017/04/0056, 2021/04/0145, Ra 2025/04/0139 (nicht verwendet), 2003/04/0138, Ra 2020/03/0040, 2002/04/0085, Ra 2024/04/0393, Ra 2026/04/0064, Ra 2020/04/0123, Ra 2024/04/0418, Ra 2023/04/0257 (L07, L01: »Im Zweifel« extensive Auslegung, im Code nicht angewendet), Ra 2021/04/0110, Ra 2020/04/0075 | passt |
| VwGH Ra 2023/04/0252 | passt im Kern; betrifft die Verantwortlichkeit des Geschäftsführers, das Modul sagt „haftet“ |
| VfGH G227/2017 | passt |
| VwGH 2006/04/0131 | nicht ganz (Befund 18) |

Nachgeholt: VwGH Ro 2025/04/0006 und Ro 2024/04/0013 (ohne Bedeutung), 2007/04/0013 (passt zu § 11 Abs 1), Ra 2024/04/0417 (§ 32 nur für Berechtigte, Abs 2 Satz 1 eine Grenze), Ro 2021/04/0021 (ohne Bedeutung), 2011/04/0148 (keine Prognose bei § 13 Abs 1, passt), Ra 2022/03/0122 (höchstpersönliches Recht, Befund 12).

## Satz für Satz

| Paragraf | Ergebnis |
|---|---|
| 3 | Befund 3 |
| 4, 34 | in Ordnung |
| 8, 12, 15 | in Ordnung |
| 9 | in Ordnung (Befund 9 zu § 16) |
| 14 | Befund 1 |
| 11 | Befunde 2, 7 |
| 6, 7, 17, 19, 23, 30, 31 | in Ordnung |
| 18 | Befunde 12, 15 |
| 20, 22, 24, 25 | in Ordnung |
| 21 | Befund 14 |
| 13, 26, 27 | Befunde 10, 16, 17 |
| 29, 32 | in Ordnung |
| 33 | Befund 11 |
| 38 | Befunde 12, 15 |
| 39 | Befunde 4, 6 |
| 41 | Befunde 5, 8, 13 |

## Eigene Mutanten

Keine (nach Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

- Kein Build, keine Mutation, kein Gate; die Sätze wurden nicht vom Kernel geprüft.
- §§ 42–45 nur soweit für die Frage nötig; §§ 376 ff nicht.
- RL 2004/38 Art 23 nicht am Amtsblatttext gelesen (Abruf scheiterte), nur an Sekundärquellen.
- Fünf Rechtssatz-Zitate sind werkzeugseitig nicht prüfbar, die Texte wurden von Hand gelesen.

## Erledigung

Alle 18 Befunde wurden am Normtext nachgesehen; keiner wurde verworfen. Die folgenden Punkte nennen die Änderung.

1. `auslaenderDarf` verlangt jetzt `eigenesAufenthaltsrechtImEwr`, ausgewiesen als Lesart. Art 23 RL 2004/38/EG konnte nicht abgerufen werden.
2. `letzterGesellschafter` nimmt `Folgedaten11` (Gesellschaft, Geschäftsführer); neu `verbleibenderOhneGeschaeftsfuehrer`.
3. Die Nummern der in § 3 Abs 1 Z 1 genannten Vorschriften antworten nicht mehr mit ‚sinngemäß‘ (`z1Ausgenommen`, `z1Nach`; Satz `nummern_nie_sinngemaess`). Die Liste in `z1Nach` ist eine Auswahl.
4. Die halbe Arbeitszeit wird nur bei Bestellpflicht verlangt (`bestellpflichtig`, auch von `bestellpflicht` benutzt); `Betrieb39` hat vier neue Felder.
5. Die Antwort zur geerbten Tischlerei nennt die Reihenfolge (Verlassenschaft, dann Ehegatte) und die Anzeige.
6. Ein sicher fehlendes Merkmal ergibt in `entsprichtAbs2` ‚nein‘.
7. `nachfolgerOhneGeschaeftsfuehrer` hängt am Ergebnis von `nachfolger11`.
8. `vertreterAlsGeschaeftsfuehrer` nimmt den Berechtigten.
9. Die Monatsfrist des § 16 Abs 1 rechnet `weiterausuebung9` selbst (neuer Parameter `Bestellgrund9`, `monateOhne9`), nicht eine zweite Funktion, damit ein Fall nicht zwei Antworten bekommt. Rauchfangkehrer mit diesem Bestellgrund: `nichtErfasst`. Die Verkürzung bleibt über `behoerdeBis`.
10. § 13 Abs 1 Satz 2 und Abs 8 sind gerechnet (`gastgewerbeAusschluss13`, `sperreAbs8`); `ausuebung` berücksichtigt auch Abs 4 bis 6. Abs 7 (Rechtsträger) rechnet `rechtstraegerAusschluss13` wie bisher; sein Ergebnis ist als Sperre in `weitere` einzutragen. `CORRECTIONS.md` hat eine Zeile.
11. `sicherheitsfachkraft` hat einen eigenen Ergebnistyp.
12. Gerechnet: `weitergabe38`, `fachlicheTaetigkeit`, `studienabschluss`. Die Fundstelle VwGH Ra 2022/03/0122 ist nicht selbst gelesen und daher im Modul nicht zitiert.
13. Satz `stilllegung_ohne_einfluss`.
14. Die nicht gerechneten Schlüssel stehen als `@nicht-modelliert`.
15. `anzeigeNachP345` und `gaertnermeisterGenuegt` haben eigene Ergebnistypen.
16. Die Vergleichbarkeit ist jetzt eine Eingabe (`ausland`).
17. Parameter heißt `personNachAbs1bis3Abs5Oder6`.
18. Wortlaut an den Rechtssatz angeglichen.

Offen: Art 23 RL 2004/38/EG nicht gelesen; zu §§ 23 und 24 keine Judikaturabfrage; Übergangsrecht zu § 13 Abs 8 nicht modelliert. Die vorgegebene Grenze von 12 RIS-Abrufen wurde bei der Bearbeitung überschritten. `verify/option_alle.json` hat drei neue Felder in `GewO/Gewerbe.lean` (zweimal `ausland`, `vermittlungInhalt`).

Mutation: siehe Paketbericht, Abschnitt „Nach dem Review“. Kein Gate, kein Vollbau, kein erneutes unabhängiges Review.
