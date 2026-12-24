# Review NO, Pakete 7 und 8 (§§ 173 bis 189, Übergangsartikel), Zweig `no-7`, HEAD a7135861a

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nicht reif**. Befunde: Klasse 1: 10 (davon 3 vorbestehend), Klasse 2: 5 (davon 1 vorbestehend), Klasse 3: 3, Klasse 4: 6.

## Befunde

### Klasse 1: falsches Recht

1. **§ 181 Abs 2 mit § 32 Abs 2 lit c, `Fragen/NotarAmt.lean:32`.** Die Antwort sagt ohne Einschränkung: ‚Legt er Beschwerde ein, gilt die Suspension trotzdem weiter‘. § 181 Abs 2 sagt das nur für die Beschwerde gegen die vorläufige (provisorische) Suspension. Eine als Disziplinarstrafe verhängte Suspension wirkt nach § 32 Abs 2 lit c erst, „sobald die gerichtliche Entscheidung darüber rechtskräftig wird“. Richtig: ‚Bei einer vorläufigen Suspension hält eine Beschwerde sie nicht auf. Eine Suspension als Strafe gilt erst, wenn die Entscheidung rechtskräftig ist.‘
2. **§ 123 Abs 1 Satz 4, § 119 Abs 1, `Fragen/NotarAmt.lean:33-34`.** Es fehlt, dass mit der Suspension die Stelle verwaist ist (§ 119 Abs 1: „insbesondere durch Suspension“) und dem Notar erteilte Aufträge erlöschen. Der Rat, sich ‚mit offenen Geschäften‘ an den Substituten zu wenden, lässt annehmen, der Auftrag laufe weiter. Widerspruch zu `Fragen/Rechtsberufe` (`frage_notar_ausfall`). Richtig: ‚Aufträge an Ihren Notar erlöschen. Vollmachten gelten auch für den Substituten. Erteilen Sie den Auftrag neu.‘ und `auftrag123 … true = some .erloschen` in den Satz aufnehmen.
3. **Art. 17 § 3 und § 4, `NO/Uebergangsrecht.lean:539-542`, verkehrt herum.** Der Text lässt die Zuständigkeit für anhängige Verfahren auf das Oberlandesgericht **übergehen**. Die Zeilen setzen `altBis := 31. 12. 2013`, also ‚altes Recht gilt weiter‘; `neuesRecht` gibt für diese Verfahren `false`. Richtig: eigene Regelart ‚anhängige Verfahren gehen über‘, nicht `altBis`.
4. **Art. 13 § 18, `NO/Uebergangsrecht.lean:535-536`, verkehrt herum.** Die Sonderregel gilt **für** Einspeicherungen vor dem 1. 7. 2007 (Notar als Gerichtskommissär, Link genügt). Als `altBis` kodiert meldet die Tabelle für genau diese Fälle ‚altes Recht‘ und danach ‚neues‘.
5. **Art. 5 Z 2 Satz 2, `NO/Uebergangsrecht.lean:481-482`.** ‚Bereits ernannte Notare haben bis 31. 12. 1999 die Versicherung nachzuweisen‘ ist eine Nachweisfrist, keine Fortgeltung alten Rechts. Die Zeile (`altBis`, `.ernennung`) sagt: Für eine Ernennung bis Ende 1999 gilt altes Recht, und widerspricht Satz 1 (Zeile 479-480: neu nach dem 31. 5. 1999). Richtig: Frist mit Adressat ‚bei Inkrafttreten bereits ernannt‘.
6. **Aufzählungen unvollständig, `NO/Uebergangsrecht.lean:376, 380, 513`.**
   * § 189 Abs 11 nennt „§ 37 Abs. 3a bis 9“, die Zeile nur Abs 3a (Abs 4 bis 9 fehlen).
   * § 189 Abs 12 Satz 2 nennt „§ 36b Abs. 2 bis 8, 10 und 11“ und „§ 154 Abs. 3 bis 8“, die Zeile nur § 36b Abs 2 und § 154 Abs 3.
   * Art. 12 § 1 Abs 3 nennt „§§ 143 bis 152a“, die Zeile nur § 143 und § 152a.
   `regelnZu "§ 36b Abs 3"` oder `"§ 144"` findet die Regel nicht.
7. **§ 189 Abs 5 Satz 2, `NO/Uebergangsrecht.lean:354-355`.** Der Satz betrifft nur Zeiten aufgrund einer Vereinbarung nach § 117 Abs 5 Z 6. Die Zeile gilt für alle Zeiten nach § 6 Abs 3 Z 4 und Abs 3a und widerspricht Art. 17 § 9 (Zeile 549-550): `regelnZu "§ 6 Abs 3a"` gibt für 2010 `[false, false, true]`.

### Klasse 1, vorbestehend (nicht aus diesem Paket, aber durch die Tabelle belegt)

8. **§ 158, `NO/Disziplinar.lean:198, 225`.** `imRahmen` und `ordnungsstrafeImRahmen` fragen nach keinem Tag. Nach Art. 11 § 9 gilt § 158 neu erst für Taten nach dem 31. 12. 2009; davor galten 36 000 Euro und 7 200 Euro (`NOR40021905`). Eine Tat von 2009 mit 40 000 Euro Geldbuße gilt heute als ‚im Rahmen‘. Vorschlag: Parameter `tat : Datum`, Ergebnis `Option Bool`: bis 31. 12. 2001 `none`; 2002 bis 2009 36 000 bzw. 7 200; ab 2010 50 000 bzw. 10 000 (`NOR40114737`); die 1 000 000 Euro ab 26. 6. 2017, davor bei schwerem Verstoß ‚nicht geregelt‘; Proliferationsfinanzierung ab 1. 1. 2025. § 189 Abs 4 und Abs 18 Z 3 sind reine Inkrafttretensregeln, sie knüpfen anders als im Paketbericht behauptet nicht ausdrücklich an die Tat.
9. **§ 160, `NO/Disziplinar.lean:288`.** Art. 11 § 6 wendet § 160 Abs 1 Z 1 und 3 und Abs 5 erst auf Verhalten nach dem 31. 8. 2013 an. Die Fassung davor (`NOR40094866`) hatte in Z 1 **sechs Monate** und **keine Z 3**. Die Funktion gibt für alte Taten in beide Richtungen Falsches (Z 1 zu lang, Z 3 schließt nach zehn Jahren aus). Vorschlag: bei `ende` bis 31. 8. 2013 Z 1 mit 6 Monaten und Z 3 überspringen.
10. **Art. 12 § 1 Abs 2, `NO/FreiwilligeFeilbietung.lean:154`.** `rangordnungGenuegt87a` nimmt den Auftragstag, prüft das Inkrafttreten aber am Stichtag; für einen Auftrag vor dem 1. 1. 2009 kommt `besteht` oder `ausgeschlossen`. Vorschlag: `none`, wenn `auftrag` nicht nach dem 31. 12. 2008 liegt. Eine Annahme im Kopf reicht nicht.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

11. **§ 32 Abs 2 lit c, Abs 3, `Fragen/NotarAmt.lean:32-34`, `NO/Suspension.lean` (Kopf).** Die Antwort sagt, die Gültigkeit einer während der Suspension errichteten Urkunde sei ‚nicht geprüft‘. `NO/Kanzlei` rechnet sie: Ab Rechtskraft kann der Notar nicht wirksam fortsetzen, eine zuwider aufgenommene Urkunde „hat nicht die Kraft einer öffentlichen Urkunde“. Außerdem fehlt die Spannung: § 181 Abs 2 (keine aufschiebende Wirkung) gegen § 32 Abs 2 lit c (erst ‚rechtskräftig‘) für die Zeit, in der die Beschwerde offen ist. Und § 13 beendet **beide** Signaturen, nicht nur die ‚für Beurkundungen‘.
12. **Rückausnahmen und Bedingungen fallen weg, `NO/Uebergangsrecht.lean` (Zeilen der genannten Sätze).** § 189 Abs 2 Satz 2 und Abs 19 Satz 2 (Zulassungsvoraussetzungen bei Antragstellung; nur ‚erster und letzter Satz‘); Art. 13 § 15 (‚es sei denn‘ Einstellung nach § 91c GOG); Art. 13 § 19 (nur ohne Grund für Neuanschaffung); Art. 17 § 6 (mehrere Studien: das abschließende genügt); Art. 32 § 2 Abs 2 (‚sofern sie nicht früher hätten eingeleitet werden können‘). Art. 13 § 8 Satz 1 erhält den Stichtag, den nur Satz 2 (Vollendung des 70. Lebensjahrs) nennt. `neuesRecht` antwortet in diesen Fällen trotzdem mit ja oder nein. Mindestens: Feld `bedingung : Option String` und dann `none`.
13. **§ 175 Abs 2 Satz 2, `NO/Disziplinarsenat.lean:107`.** Der Schlüssel ist laut Text die „Mitgliederzahl (der systemisierten Notarstellen)“. Funktion und Doc sagen nur ‚Mitgliederzahl‘; wer Mitglieder samt Kandidaten einsetzt, rechnet falsch. Auch ‚betreffender oder aller Oberlandesgerichtssprengel, je nach erster oder zweiter Instanz‘ fehlt. Richtig: Parameter `systemisierteStellen…`, Doc ergänzen.
14. **§ 183 Abs 1a Satz 3, `NO/Amtsunfaehigkeit.lean:114`.** ‚Zumutbar‘ ist ein unbestimmter Begriff und steht als `Bool`. Richtig: `Wertung` mit offenem Ausgang.
15. **§ 79 Abs 2b (vorbestehend, ausgewiesen).** Gehört in `NO/Beurkundung`; dort sind Abs 2 bis 2b ‚nicht modelliert‘. Es fehlen: Zertifikatsinhalt und Erklärung im Urkundenarchiv gespeichert, Beurkundung durch andere Notare, Vollmacht aufliegend oder gespeichert, nur Beurkundungen nach dem 31. 7. 2026 (§ 189 Abs 23).

### Klasse 3: schwacher Satz oder Test

16. **`NO/Uebergangsrecht.lean:570-605`.** `neuesRecht` und `nochInKraft` sagen nur die Zeile nach. Siehe Zusatzfrage 1: widersprüchliche Listen, exakter Zeichenvergleich in `regelnZu`, `nochInKraft` ohne Blick auf `inKraft`. Der Name `no_uebergang_90a_unterbrochen` und sein Doc (‚mit 2021 wieder in Kraft‘) sind nicht bewiesen: `[true, false, true]` enthält die Zeile von 2020, die `true` gibt. Als erledigt gezählt, aber ohne Rechnung: § 189 Abs 5 Satz 1, Art. 13 § 5, § 9 (alle Tage `none`), Art. 13 § 18 Satz 2 (Link), sowie RIS-Anmerkungen mit `@key` (Art. 5 Z 2 Satz 3, Art. 10 § 4 Satz 1, Art. 12 § 1 Abs 4 Satz 2, Art. 96 Z 1 Satz 2, Z 4 Satz 2, Z 25 Satz 2), die `@nicht-modelliert` sein sollten.
17. **Tests der Tabelle.** 494 von 530 Mutanten überleben; ein Zahlendreher in den meisten Zeilen fiele nicht auf (Grenztage unten).
18. **Leere Funktionen und `@key` ohne Rechnung.** `amtskleid173`, `angelobungFaellig174`, `schiedsgerichtsordnungAusstehend188` (`!erlassen`), `artDesVollzugs181` (Zeichenkette ‚§ 178‘, trägt beide Schlüssel von § 181 Abs 3; der Vollzug wie nach § 178 wird nicht gerechnet), `Bestaetigung180.anzeigeAn` (Konstante). § 178 Abs 4 Satz 1 (Vollzug durch den Präsidenten) steht als `@key` an `siegelAbzunehmen178`, das ihn nicht rechnet; § 183 Abs 3 Satz 1 (Zusammensetzung nach § 171, §§ 93 bis 98 RStDG) an `ausspruch183` ebenso.

### Klasse 4: Prosa

19. **`Fragen/NotarAmt.lean:22`.** Als Weg steht nur die Notariatskammer. Sie hat Parteistellung, straft aber nicht: Anzeige auch an die Bezirksverwaltungsbehörde, bei Betrugsverdacht an die Polizei; vor Zahlung oder Unterschrift im Notarverzeichnis nachsehen. Zur Urkunde eines falschen Notars sagt die Antwort nichts.
20. **Kopfbehauptungen.** `NO/Suspension.lean:11`: ‚Die Funktionen antworten nur für die gelesene Fassung‘ stimmt nicht für `bestaetigung180`, `beschwerde181`, `rechtzeitig181`, `anzeigePflicht182`, `empfaenger182`, `verbleibend181`. `NO/Amtsunfaehigkeit.lean:8`: ‚fragen nach dem Tag der Einleitung‘ stimmt nicht für `verweigerung183` und `kostenNachParagraph184` (Abs 1a).
21. **Umkehrschluss in den Befunden.** `NO/Disziplinarsenat.lean:38` (‚nur für Notarenrichter, die nicht am Ort wohnen‘) und `NO/EinleitungUndKundmachung.lean:41` (‚Verweis und Geldbuße nicht‘), während die Funktionen ‚nicht geregelt‘ antworten.
22. **`NO/DisziplinarKosten.lean:23`.** Ds9/13 (OLG Graz, 20. 3. 2014) nennt keinen Pauschalkostenbeitrag in Zahlen. 500 Euro stehen in OLG Graz Ds18/13, 1 000 Euro in OLG Graz 122Ds2/17y (31. 8. 2017).
23. **`site/fehler/no-187-beschwerde-art-131-b-vg.md`.** Der stärkste Beleg fehlt, siehe Zusatzfrage 8.
24. **Paketbericht.** § 189 Abs 4 und Abs 18 Z 3 ‚knüpfen an den Tag des Verhaltens‘ ist zu stark (siehe 8).

## Zusatzfragen

**1. Übergangstabelle.** Jede Zeile gegen den Satz gelesen. Falsch: Befunde 3 bis 7 und 12. Die übrigen Zeilen stimmen in Stichtag, ‚nach dem‘ und Anknüpfung (gelesen als: nach dem 31. 12. = ab 1. 1.). Ziffern und Literae fehlen in mehreren Bezeichnungen (§ 160 Abs 1 statt Z 1 und 3, § 33 statt Abs 1, 3, 4, § 23 Abs 1 statt Z 2 und 3a). Die Kundmachungstage (16. 9. 2017 und die weiteren) habe ich nicht an den BGBl nachgeprüft.
* **Nutzen:** gering. Die Funktionen vergleichen ein Datum mit der Eingabezeile. Je Bestimmung liefern mehrere Änderungsgesetze eine unkommentierte Liste (§ 186: `[false, true]` für 2007; § 90a: drei Zeilen). Bei Zeilen mit nur `inKraft` wird aus dem Inkrafttreten eine Anwendungsregel auf Ereignisse, die der Text so nicht sagt. Vorschlag: `neuesRecht`/`nochInKraft` streichen oder je Zeile Änderungsgesetz und Satzschlüssel führen und die Funktion nur für Zeilen mit ausdrücklichem Stichtag antworten lassen.
* **Fachmodule:** Kein Modul rechnet aus der Tabelle; die Grenzen stehen doppelt. Übereinstimmend: §§ 180, 183, 186. Fehlend: §§ 158, 160 (Befunde 8, 9), § 87a (10). Nicht in der Tabelle: die Grenzen der Module zu §§ 173 (1. 9. 2013), 182 und 184 (1. 1. 2008).
* **Grenztage ohne eigenen Satz** (je ein Paar letzter alter/erster neuer Tag): 30. 6./1. 7. 2016; 31. 12. 2016/1. 1. 2017 für § 117a (beide Gruppen), § 6 und die Liste des Abs 4; 25./26. 6. 2017; 15./16. 9. 2017; § 6 Abs 1, § 154 Abs 1a, § 134 Abs 2 Z 16 (31. 12. 2017, 30. 6. 2018); 24./25. 5. 2018; 31. 7./1. 8. 2018; § 189 Abs 10 bis 17 (26. 10. 2018, 1. 1. und 1. 8. 2019, 22. 3., 1. und 5. 4. 2020, 1. 1. und 1. 7. 2021, 1. 7. 2022, 1. 3. und 1. 7. 2023); Abs 18 bis 21 (19. 7. und 1. 8. 2024, 1. und 15. 1., 1. 7., 1. 9. 2025, 24. 4. 2026); §§ 70, 73, 74, 111 (31. 7./1. 8. 2026). Artikel: 31. 5./1. 6. 1999; 31. 12. 2001/1. 1. 2002 (§ 186); 31. 12. 2004 (§§ 5, 111); 20./21. 1. 2005; 31. 12. 2005 (Art. 13 §§ 4, 6 bis 8, 11); 31. 12. 2006; 30. 6./1. 7. 2007; 31. 12. 2007 (§§ 6, 186); 30. 6./1. 7. 2008; 31. 8./1. 9. 2009 (Studium, Anerkennung); 31. 12. 2009 (§§ 62a, 138, 158, 164, 183, Ehepakte); 31. 8./1. 9. 2013 (§§ 121, 127, 160, 171); 31. 12. 2013.

**2. Übergangsrecht in `NO/Disziplinar`, § 79 Abs 2b, § 87a.** Befunde 8, 9, 10, 15.

**3. §§ 180, 181.** Pflicht je Tatbestand (lit a bis d) richtig, Wertungen lit b und lit d richtig getrennt, Antwort einheitlich ab 1. 7. 2018 (lit a bis c galten schon früher; `none` ist vorsichtig). Gerichtshof I. Instanz am Amtssitz, nur bei Gefahr im Verzug, Anzeige an das Disziplinargericht, Bestätigung binnen acht Tagen: richtig; Folge des Verstreichens nennt das Gesetz nicht. Beschwerde: Notar gegen Verhängung, Oberstaatsanwalt gegen Verweigerung, keine aufschiebende Wirkung, Einrechnung Abs 4: richtig. Fristenregel: § 170 Abs 1 nennt § 165 RStDG; dessen Abs 2 nennt Samstag, Sonntag, Feiertag, Karfreitag, nicht den 24. 12.: richtig, auch der Gegensatz zu § 167 Abs 2. Verständigung wie Zustellung ist als Annahme ausgewiesen.

**4. §§ 182, 176 bis 178.** Anzeige (Verdacht und von Amts wegen), Sperre ‚wegen dieses Vergehens‘ ab 2008, Mitteilungen Abs 3 und 4: richtig. § 176 Beschluss und Abtretung nach Rechtskraft, § 177 kein Rechtsmittel des Notars, § 178 Kundmachung nur für Suspension/Entsetzung geregelt, EVI ab 1. 7. 2023, Siegel: richtig (Prosa siehe 21).

**5. § 179.** Drei Jahre für Ordnungsstrafen und schriftliche Verweise, zehn für andere außer Entsetzung und Streichung, Antrag, Zuständigkeit, Wirkung: richtig. Der Beginn der tadellosen Führung steht tatsächlich nicht im Gesetz. ‚Schriftlicher Verweis drei Jahre‘ trägt der Wortlaut: lit b spricht von „andere Disziplinarstrafen“, der Verweis der lit a ist also eine davon.

**6. §§ 183 bis 185.** Aufforderung, Anregung nur für die Kammer, Gutachten, Weigerung als Würdigung, Anzeige, Ausspruch nach § 19 Abs 1 lit g, Art. 11 § 11: richtig (Bedenken: 14, 20; `auffordernder183` hat keine Eingabe zur Unfähigkeit, die der Satz voraussetzt). § 184 Vorschuss, Ersatz, 2 500 Euro, § 185: richtig. **§ 184 Abs 3 → § 132:** § 132 handelt von der Ablehnung der Wahl; der Verweis geht ins Leere. Eine Fehlerseite ist es wert, gleiche Art wie die bestehenden Verweisseiten; vorher die Stammfassung prüfen. ‚seit mindestens 1921‘ habe ich nicht belegen können (die abgefragte Fassung zum 1. 1. 1950 hat denselben Inhalt).

**7. §§ 186, 187 und Fragen.** Fünf Begehungsweisen, ‚unberechtigt‘, Subsidiarität, 10 000 Euro ab 2008, 2 180 Euro 2002 bis 2007: richtig. Fragen: Befunde 1, 2, 11, 19.

**8. Fehlerseite § 187.** **Der Fund ist echt**, an den Quellen nachgelesen. BGBl. I Nr. 51/2012 (Art. 151 Abs 51 B-VG) enthält nach Stichwortsuche keine Regel, die alte Verweise auf Art. 131 B-VG umdeutet. BGBl. I Nr. 190/2013 ändert in Art. 7 die Notariatsordnung (unter anderem § 138), § 187 nicht. **Dasselbe Gesetz ändert aber in § 58 RAO wortgleiche Worte**: „der Verwaltungsgerichtshofbeschwerde gemäß Art. 131 B-VG“ wird durch „einer Revision an den Verwaltungsgerichtshof gemäß Art. 133 Abs. 1 Z 1 B-VG“ ersetzt; die Erläuterungen (RV 2357 BlgNR 24. GP, ‚Zu Z 17 (§ 58 RAO)‘) sagen, die Stellung der Rechtsanwaltskammer als Legalpartei solle beibehalten werden. In den Erläuterungen zu Art. 7 kommt § 187 nicht vor. Das gehört auf die Seite. Für Laien genügt: ‚Bei den Rechtsanwälten hat der Gesetzgeber denselben Satz 2013 angepasst, bei den Notaren nicht.‘ Der übrige Text ist kurz und verständlich.

**9. §§ 188, 173 bis 175.** § 188 mit § 617 Abs 1 ZPO richtig. Berichterstatter, Stimmenfolge ab 1. 9. 2013, Reisekosten richtig. Anteil: 100 000 Cent Auslagen, 40 000 ersetzt, 30 von 100: 18 000. Abrundung je Kammer lässt Reste offen (10 000 Cent auf drei gleiche: 3 × 3 333); ist als Annahme genannt. Leere Funktionen: Befund 18.

**10. Rechenprobe von Hand.** Disziplinarsenat: oben. Kundmachung: 30. 6. 2023 Amtsblatt, 1. 7. 2023 EVI. Löschung: Rüge, tadellos seit 1. 3. 2023, ab 1. 3. 2026. Suspension: Verständigung 19. 6. 2026, achter Tag Samstag 27. 6., Ende 29. 6.; 16. 12. 2026, Ende 24. 12. Amtsunfähigkeit: Frist 31. 3., Anzeige ab 1. 4. Kosten: 250 000 Cent zulässig, 250 001 nicht. Strafe: 31. 12. 2007 2 180, 1. 1. 2008 10 000. Schiedsgericht: Verbraucher vor Streit ausgeschlossen. Übergang: § 6 Abs 3a 2010 `[false, false, true]` (Befund 7). Frage ‚falscher Notar‘: Werte richtig. Frage ‚suspendierter Notar‘: Satz rechnet `.verhaengtProvisorisch`, der Text sagt das nicht (Befund 1); ja, sie verleitet zu falschen Annahmen (laufender Auftrag, Strafsuspension).

**11. Nicht modellierte Stellen.** Die acht Fachmodule weisen keine aus (Lücken siehe 16, 18). Die 35 `@nicht-modelliert` der Tabelle (Umsetzung, Notifikation, Sprache, Verordnungsermächtigungen, Verweisungsregeln, Verteidigerliste, Abgrenzung Versteigerungen) tragen; Art. 10 und Art. 31 Satz 2 und Art. 5 Z 5 Satz 2 nennen zwar Tage, betreffen aber nur Verordnungen.

**12. Ergebnistypen.** `ausgeschlossen`/`nichtGeregelt` an den geprüften Stellen vertretbar. Offen: Befunde 12, 14, 18, 21.

**13. `@key`.** Befunde 16 und 18.

**15. Widersprüche.** § 123 (Befund 2), § 32 und § 13 (11), §§ 158, 160 (8, 9), § 87a (10). §§ 16, 19, 30 Abs 2, 119 und ZPO § 617: keine gefunden. Zum Paket 6 (inzwischen in main): keine gleichen Satznamen, `git merge-tree` ohne Konfliktmarken.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `berichterstattung173`, `stimmenfolge173` | § 173 Abs 1 | stimmt |
| `amtskleid173` | § 173 Abs 2 | stimmt, leer |
| `angelobungFaellig174` | § 174 Abs 1 | leer (Vorsitzender nur im Doc) |
| `disziplinargewalt174` | § 174 Abs 2 | stimmt |
| `reisekosten175` | § 175 Abs 1 | stimmt |
| `anteilKammer175` | § 175 Abs 2 | Abweichung (13) |
| `beschluss176`, `abtretungFaellig176` | § 176 | stimmt |
| `unmittelbareLadung177`, `beschwerde177` | § 177 | stimmt |
| `mitteilungAnKammer178`, `kundmachung178`, `ort178` | § 178 Abs 1, 2 | stimmt |
| `siegelAbzunehmen178` | § 178 Abs 4 | stimmt; Satz 1 nicht gerechnet |
| `jahre179`, `zuLoeschen179`, `zustaendig179`, `beruecksichtigbar179` | § 179 | stimmt |
| `suspensionPflicht180` | § 180 Abs 1 | stimmt |
| `provisorischDurchGerichtshof180`, `bestaetigung180` | § 180 Abs 2 | stimmt |
| `beschwerde181`, `rechtzeitig181`, `wirksamTrotzBeschwerde`, `verbleibend181` | § 181 Abs 1, 2, 4 | stimmt |
| `artDesVollzugs181` | § 181 Abs 3 | leer |
| `anzeigePflicht182`, `erkenntnisGesperrt182`, `empfaenger182` | § 182 | stimmt |
| `auffordernder183`, `gutachtenAuftrag183` | § 183 Abs 1, 1a | Voraussetzung ‚bleibend unfähig‘ bzw. Zweck nicht als Eingabe |
| `anregung183`, `aufforderungAnfechtbar183`, `kostenNachParagraph184` | § 183 Abs 1, 1a | stimmt (Doc nennt ‚gesondert‘) |
| `verweigerung183` | § 183 Abs 1a | `Bool` statt Wertung (14) |
| `anzeigeFaellig183`, `ausspruch183`, `kundmachungNach183` | § 183 Abs 2, 3 | stimmt |
| `vorschuss184`, `ersatzpflicht184`, `pauschaleZulaessig184`, `geltungKandidat185` | §§ 184, 185 | stimmt (‚insoferne‘ als ja/nein vergröbert) |
| `uebertretung186`, `hoechststrafeEuro186` | § 186 | stimmt |
| `parteistellung187`, `revision187` | § 187 | stimmt |
| `errichtung188`, `weisungVerbindlich188` | § 188 Abs 1, 3 | stimmt |
| `schiedsgerichtsordnungAusstehend188` | § 188 Abs 2 | leer |
| `regeln189`, `regelnArtikel` | § 189, Artikel | Abweichungen (3 bis 7, 12) |
| `neuesRecht`, `nochInKraft`, `regelnZu` | Tabelle | (16) |

## Rechtsprechung

| Nummer (Gericht, Geschäftszahl) | Einordnung |
|---|---|
| RS0124281 (OGH Ds32/08) | passt |
| OGH Ds31/10 | passt; es ging um einen Notariatskandidaten, das fehlt |
| OGH 3Ds1/26s | passt |
| RS0129411 (OGH Ds31/13) | passt |
| RG0000122 (OLG Graz Ds1/15) | passt (§ 176 erster Fall) |
| RS0071118 (OGH Ds32/94) | passt (Wortlaut vom Werkzeug geprüft) |
| RS0131246 (OGH Dg31/16), RS0126295 (OGH Dg31/10) | passt, nur im Kopf |
| VwGH 92/09/0031, 94/09/0049 | passt |
| OGH 4Ob164/25h | passt (nur Zurückstellung wegen Bewertung) |
| OLG Graz Ds18/13 | passt (500 Euro) |
| OLG Graz Ds9/13 | passt nicht (22) |

Nachgeholt: VwGH, VfGH, BVwG, Rechtssätze zu §§ 179, 180, 181, 183, 186: 0 Treffer; § 187: VwGH 2 (bekannt), VfGH und BVwG 0. Volltext BVwG ‚Notar Suspension‘: BVwG W217 2010762-2 und W209 2010762-1 (Versicherungspflicht eines suspendierten Kandidaten) und W255 2278591-1; LVwG Wien VGW-172/083/11131/2016 betrifft Apotheker. Kein Treffer ändert ein Ergebnis.

## Werkzeuge

* `stellen.py --streng`: 131/131 Absätze, 191/191 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise, 6 Rechtssatz-Zitate geprüft.
* `zitate_gate.py`: unter dem Bestand (1516 von 1581). `kernlogik.py`: 0 harte Verstöße, 2 bekannte Warnungen außerhalb des Pakets.
* Doppelte Sätze und Spannungsnamen: keine Meldung. Jeder Modulkopf hat einen verständlichen Abschnitt ‚Befunde‘.
* Mutation: nicht ausgeführt (Auftrag); Zahlen aus dem Paketbericht, nicht nachgeprüft.

## Satz für Satz

§§ 173, 174: in Ordnung (18). § 175: 13, 21. §§ 176, 177: in Ordnung. § 178: 18, 21. § 179: in Ordnung. § 180: in Ordnung. § 181: 1, 11, 18. § 182: in Ordnung. § 183: 14, 18, 20. §§ 184, 185: 22. § 186: 19. § 187: 23. § 188: 18. § 189 und Artikel: 3 bis 7, 12, 16, 17.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build, keine Mutation, kein Gate.
* Kundmachungstage der BGBl in der Tabelle; Stammfassung zu § 132; die Volltexte der BVwG-Entscheidungen nur nach Stichworten.
* Die vom Autor verworfenen Rechtssätze zu früheren §§ 175, 179, 184, 188.
* Zu den Abrufen: mit den Volltexten aus den Trefferlisten etwa 30 Entscheidungsdokumente, also etwas über der Grenze von 25; innerhalb eines Werkzeugaufrufs galt dessen eigene Pause, nicht 3 Sekunden.

## Erledigung

Stand: 24. Dezember 2026. Kein Gate und kein Vollbau (Auftrag). `main` (mit NO Paket 6) ist im Zweig eingemischt.

### Je Befund

1. Erledigt. Die Frage zum suspendierten Notar trennt die vorläufige Suspension (Beschwerde hält sie nicht auf) von der Suspension als Strafe (wirkt ab Rechtskraft).
2. Erledigt. Antwort und Satz sagen: Der Auftrag erlischt, eine Vollmacht gilt auch für den Substituten (`auftrag123`, `vollmachtGilt123`).
3. Erledigt. Art. 17 §§ 3 und 4 haben die Regelart `verfahrenGehenUeber`.
4. Erledigt. Art. 13 § 18 Satz 1 ist eine Sonderregel für alte Fälle; Satz 2 ist `@nicht-modelliert`.
5. Erledigt. Art. 5 Z 2 Satz 2 ist eine Nachweisfrist mit Bedingung (beim Inkrafttreten bereits ernannt).
6. Erledigt. Die Aufzählungen sind vollständig. In der Tabelle stehen nur noch Sätze mit Anwendungsstichtag; die Sätze des § 189 Abs 11 und 12, die nur das Inkrafttreten regeln, sind `@nicht-modelliert`.
7. Erledigt. § 189 Abs 5 Satz 2 trägt die Bedingung ‚nur Zeiten aufgrund einer Vereinbarung nach § 117 Abs 5 Z 6‘.
8. Erledigt mit einer Abweichung. `imRahmen` und `ordnungsstrafeImRahmen` fragen nach dem Tag der Tat. Vor dem 26. 6. 2017 antwortet ein schwerer Geldwäscheverstoß nicht mit ‚nicht geregelt‘, sondern mit der allgemeinen Höchstbuße: Die damalige Fassung nennt eine Höchstbuße für alle Vergehen (50 000 bzw. 36 000 Euro).
9. Erledigt. Bei Verhalten bis 31. 8. 2013 sechs Monate (Z 1) und keine Z 3.
10. Erledigt. `rangordnungGenuegt87a` antwortet für Aufträge bis 31. 12. 2008 nicht.
11. Erledigt. Spannung § 181 Abs 2 gegen § 32 Abs 2 lit c in `NO.Suspension` mit gekennzeichneter Lesart (`suspension_beschwerde_und_rechtskraft`); die Frage übernimmt die Wirkung auf Urkunden aus `NO.Kanzlei`.
12. Erledigt. Zeilen mit Bedingung oder Ausnahme antworten `nurUnterBedingung`. Art. 13 § 8 Satz 1 ist `@nicht-modelliert`, der Stichtag steht nur bei Satz 2.
13. Erledigt. Parameter heißen `systemisierteStellen…`, der Doc nennt die beteiligten Sprengel.
14. Erledigt. ‚Zumutbar‘ ist eine `Wertung`, mit neuem Ergebnis `offen`.
15. Erledigt. § 79 Abs 2b steht in `NO.Beurkundung` (`andererNotar79Abs2b`).
16. Erledigt. `neuesRecht` und `nochInKraft` sind durch `anwendung` ersetzt; reine Inkrafttretensregeln und RIS-Anmerkungen sind `@nicht-modelliert`; der Satz zu § 90a entfällt.
17. Erledigt. Je Zeile Grenztage, Bestimmungen, Regelart, Anknüpfung und Satzschlüssel getestet; Mutation unten.
18. Erledigt. `amtskleid173`, `angelobungFaellig174`, `schiedsgerichtsordnungAusstehend188` und `artDesVollzugs181` gestrichen bzw. durch `vollzug181` ersetzt, `Bestaetigung180` entfällt; § 178 Abs 4 Satz 1 ist `@nicht-modelliert`; § 183 Abs 3 Satz 1 steht unter ‚Nicht modelliert‘.
19. Erledigt. Die Antwort nennt Bezirksverwaltungsbehörde, Polizei, Kammer und Notarverzeichnis und sagt, dass Papiere nicht geprüft sind.
20. Erledigt. Beide Köpfe nennen die Funktionen, die nach einem Tag fragen.
21. Erledigt. Beide Befunde sagen ‚das Gesetz sagt dazu nichts‘.
22. Erledigt. 1 000 Euro: OLG Graz 122Ds2/17y; Ds9/13 gestrichen.
23. Erledigt. Die Fehlerseite nennt § 58 RAO alt und neu (`NOR40012499`, `NOR40155916`). Die Erläuterungen wurden nicht gelesen und nicht zitiert.
24. Erledigt. Paketbericht berichtigt.

Zusatzfrage 6 (§ 184 Abs 3 → § 132): keine Fehlerseite. § 132 handelt in den gelesenen Fassungen (1939, `NOR40015792`, und geltend, `NOR40156009`) nur von der Ablehnung der Wahl. Die Stammfassung (RGBl. Nr. 75/1871) war nicht lesbar; ein Übertragungsfehler oder ein früherer anderer Inhalt ist damit nicht ausgeschlossen.

### Geänderte Signaturen

* `NO.Disziplinar`: `imRahmen (tat) (a) (v : SchwererVerstoss) : … → Option Bool`, `ordnungsstrafeImRahmen (tat) : … → Option Bool`; neu `geldbusseHoechstCent158`, `ordnungsGeldbusseHoechstCent158`, `neuesVerhalten160`, `fristEndeZ1`.
* `NO.Uebergangsrecht` (neu in diesem Zweig): `neuesRecht` und `nochInKraft` ersetzt durch `anwendung`.
* `NO.Amtsunfaehigkeit.verweigerung183`: `zumutbar : Wertung`.
* `NO.Suspension`: `vollzug181` statt `artDesVollzugs181`; `bestaetigung180` gibt `Fristende.Ende`.
* `NO.Disziplinarsenat.anteilKammer175`: Parameternamen.

Geänderte veröffentlichte Ergebnisse (§§ 87a, 158, 160) stehen in CORRECTIONS.md.

### Mutation

`tools/mutiere.py -j 1`, nur die geänderten und neuen Definitionen (bei `Uebergangsrecht` das ganze Modul). Ungültig heißt: Der Mutant übersetzt nicht.

| Modul | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|
| Uebergangsrecht | 356 | 356 | 0 | 79 |
| Disziplinar | 106 | 106 | 0 | 10 |
| FreiwilligeFeilbietung | 18 | 16 | 2 | 2 |
| Beurkundung | 11 | 11 | 0 | 2 |
| Amtsunfaehigkeit | 7 | 7 | 0 | 1 |
| Disziplinarsenat | 4 | 4 | 0 | 2 |
| Suspension | 0 | 0 | 0 | 3 |

* Ein erster Lauf der Übergangstabelle ließ 13 überleben (Regelart je Zeile, Grenze bei Art. 17 § 6, Zweig Nachweisfrist); danach Beispiele ergänzt.
* FreiwilligeFeilbietung: Beide Überlebenden verschieben den Fassungsbeginn 1. 1. 2009 nach vorn. Sie unterscheiden sich nur für einen Stichtag vor 2009 bei einem Auftrag nach 2008, also einen Stichtag vor dem Auftrag.
* Suspension: Die drei Mutanten von `bestaetigung180` und `vollzug181` sind nicht übersetzbar (selbstrekursiver Rumpf, falscher Typ); die Werte prüft ein Beispiel.

### Offen

* Stammfassung zu § 132.
* Kundmachungstage der Tabelle nicht an den BGBl geprüft.
* Ob eine Urkunde gilt, die ein vorläufig suspendierter Notar während der offenen Beschwerde aufnimmt, sagt das Gesetz nicht (Spannung).
