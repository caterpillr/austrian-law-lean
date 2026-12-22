# Review GBG Paket 2 (§§ 53 bis 104), Commit d72db94c

Keine Lean-Läufe (Last auf der Maschine): Testwerte und Folgen unten sind von Hand aus dem Code nachgerechnet. Am RIS gelesen: § 137, die älteren Fassungen, OGH 5 Ob 56/22d, ABGB § 903, ZPO §§ 125, 126, GOG § 89, AußStrG § 23, RS0060996. Pfade relativ zu `AustrianLawLean/`.

## Befunde

### Klasse 1: falsches Recht

1. **§ 76a Abs 2** `10001941/p76a/abs2/satz2`, `GBG/Antragsberechtigung.lean:92`: Die Rollen sind vertauscht. Bei der Löschung eines Pfandrechts ist der Eigentümer die *berechtigte* und der Hypothekargläubiger die *belastete* Partei; `loeschungsantrag76a` behandelt `.belastet` als Eigentümer (`.ja` ohne Zustimmung) und `.berechtigt` als Gläubiger. Wer den Gläubiger richtig als `.belastet` eingibt, erhält das Gegenteil von Satz 2; der Eigentümer als `.berechtigt` bekommt ohne „Zustimmung“ `.nein` bzw. vor 2020 `.offen` (gegen RS0006730). Richtig: eine eigene Eingabe „Eigentümer / Hypothekargläubiger“. Docstring und Satz `glaeubiger_nur_mit_zustimmung` mitziehen.
2. **§ 83** `p83/t1/satz2`, `GBG/Gesuchsinhalt.lean:85`: `form83` gibt für jedes Protokollgesuch vor dem 1. 11. 2012 `.nein`. Die alte Fassung (NOR12025598, bis 30. 6. 2007) sagt „sowohl schriftlich als auch mündlich“ mit Protokoll. Nur schriftlich galt erst nach NOR40105958 (ab 1. 7. 2009). Richtig: bis 30. 6. 2007 `.ja`, die Lücke bis 30. 6. 2009 klären oder `.offen`.
3. **§§ 88 Abs 5, 89 Abs 2** `p89/abs2/satz3`, `p88/abs5`, `GBG/Urkundenbeilagen.lean:130, 145`: `nachFrist89`/`nachFrist88` vergleichen mit `Datum.le`, ohne freien Endtag. Frist bis Samstag, 7. 3. 2026, Übersetzung am Montag: `abweisenUndAnmerkungLoeschen`, während `folge82a` denselben Fall als rechtzeitig behandelt (RS0060996). Richtig: `fristGB`.
4. **§ 59 Abs 3** `p59/abs3`, `GBG/Pfandstelle.lean:131`: `stand59` gibt bei abgewiesener Löschung sofort `.erloschen`, ohne auf `heute` zu sehen. Das Pfandrecht erlischt erst „mit dem Ablauf der Frist“; davor ist ein neues Gesuch möglich. Richtig: bis Fristende `.schwebend`.
5. **§ 103 Abs 1** `p103/abs1`, `GBG/Grundbuchsvollzug.lean:102`: RS0060694 nimmt nur die Bezeichnung als **Einverleibung, Anmerkung oder Ersichtlichmachung** aus, nicht die Vormerkung. Modul und `angaben103` streichen die Art ganz. Richtig: bei der Vormerkung ist die Art anzugeben.
6. **§ 97 Abs 1** `p97/abs1`, `GBG/Gesuchspruefung.lean:154`: `eintragung97 .nein false = .ja` („darf eingetragen werden“) ist ein Umkehrschluss; § 97 verbietet nur, die übrigen Erfordernisse (§ 94) bleiben. Richtig: `.offen`.
7. **§ 71 Abs 1 Satz 1** `p71/abs1/satz1`, `GBG/Streitanmerkung.lean:222`: Bei gleichem Zeitpunkt (`wirktGegen71 20 20 .ja true`) kommt `.nein`, obwohl nur geschützt ist, wer **vor** dem Einlangen erworben hat. Richtig: `.offen` wie in `urteilWirktGegen61`. Der Satz testet Gleichstand nur mit `.offen` als Vertrauen und bemerkt es deshalb nicht.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

8. **Freie Endtage, §§ 55, 63, 64, 67** `p55/t1/satz1`, `GBG/Grundbuchsfristen.lean:112` (`fristOffen`): `.offen` ist nicht nötig. **OGH 5 Ob 56/22d** (21. 12. 2022) teilt die Beurteilung des Rekursgerichts, die Frist des § 55 verlängere sich bei Samstag, Sonntag oder Feiertag auf den nächsten Werktag. RS0060996 (Fristenübereinkommen Art 1, 5) erfasst jede Frist, vor deren Ablauf eine Handlung vorzunehmen ist, also auch die Klagsfristen. Richtig: `fristGB` (Karfreitag offen). Dann entfällt auch der Widerspruch zu §§ 58, 59, 57a Abs 2 (dieselbe Art Jahresfrist, dort gerechnet) und zu `GBG.Rangordnung.rang`. Frage `rangordnung_ein_jahr` mitziehen.
9. **§ 82a Abs 7** `p82a/abs7/satz1`, `GBG/Gesuchsverbesserung.lean:143`: Verspätete Verbesserung oder Erklärung gibt `.offen`. Ab 1. 5. 2012 ist dann innerhalb der Frist weder das eine noch das andere erfolgt: `.zurueckgenommen`.
10. **§ 88 Abs 5** `p88/abs5`, `GBG/Urkundenbeilagen.lean:130`: Verspätetes Original gibt `.offen`; „nicht in der Frist überreicht“ heißt Abweisung und Löschung (so auch `nachFrist89`).
11. **§ 82a Übergang** `p82a/abs1/satz1`, `GBG/Gesuchsverbesserung.lean:102`: Vor 2009 `.offen`, obwohl das Modul selbst RS0125360 zitiert: eine Verbesserung „kommt (noch) nicht in Frage“. Richtig: `.nein`.
12. **Bekanntes älteres Recht als offen**: `auftragForm` (`GBG/Gesuchsverbesserung.lean:112`) gibt 2009 bis April 2012 `.offen`, NOR40099856 erlaubt ausdrücklich „mündlich oder schriftlich“. `identifikatoren98` (`GBG/Grundbuchsbeschluss.lean:73`) gibt vor 2009 `none`, das Geburtsdatum verlangte aber schon NOR12025613 (ab 1981).
13. **§ 75 Abs 2** `p75/abs2/satz1`, `GBG/AbschreibungZustaendigkeit.lean:84`: `verfahrensart75` gibt ohne Datum heutiges Recht aus. Abs 2 gilt erst seit 1. 1. 2005 (BGBl. I Nr. 112/2003); die alte Fassung NOR12025590 hat ihn nicht.
14. **§ 61 Abs 1** `p61/abs1/satz1`, `GBG/Streitanmerkung.lean:136`: `streitanmerkung61` gibt `.ja`, ohne dass das Recht des Beklagten eingetragen ist; RS0061032 (im Modul zitiert, „§§ 60 und 61“) verlangt das.
15. **§ 72 Abs 2, 3** `p72/abs3`, `GBG/Zuschlagsanmerkung.lean:62, 78`: Der Tatbestand „gegen den bisherigen Eigentümer“ fehlt als Eingabe. `loeschung72` ordnet damit auch die Löschung von Eintragungen gegen den Ersteher an.
16. **§§ 69, 70** `p69/t1`, `GBG/Streitanmerkung.lean:214`: `anmerkung6970` gibt allein aus dem Klagsgrund `.ja`; Eigentümer oder Gläubiger mit belastetem Gut bzw. das begehrte dingliche Recht fehlen.
17. **§ 57 Abs 2** `p57/abs2`, `GBG/RangordnungWirkung.lean:174`: `anmerkungUnwirksam57 true .ja none 0 = .nein` ist ein Umkehrschluss; nach Fristablauf verliert die Anmerkung nach § 55 jedenfalls die Wirksamkeit (etwa bei abgewiesenem Gesuch). Richtig: `.offen`.
18. **§ 57 Abs 3 / § 57a Abs 2a**, `GBG/RangordnungWirkung.lean:184`: `loeschungVorFristablauf57` fragt nicht nach der Namensrangordnung und gibt `.ja`, wo § 57a Abs 2a Satz 2 zusätzlich beide beglaubigten Zustimmungen verlangt (`loeschungsantrag57a` sagt dann `.nein`).
19. **§ 103 Abs 2**, `GBG/Grundbuchsvollzug.lean:102`: RS0109489 (als Zweck zitiert) sagt auch, dass der Gleichzeitigkeitsvermerk **unterbleibt**, wenn die Gesuche die gewünschte Rangordnung klarstellen. `angaben103` setzt ihn immer.
20. **Nicht-modelliert mit Rechtsfolge**: § 72 Abs 1 (Anmerkung von Amts wegen; § 100 ist als Gegenstück modelliert), § 92 Abs 2 Satz 1 (Zahl der Halbschriften = Zahl der Verständigungen, eine Rechenregel), § 57a Abs 6 (Beglaubigung „hindert nicht“), § 82a Abs 1 Satz 2 (Begründung „Ermessen“ ist falsch: „ist … zurückzustellen“, wenn erforderlich).

### Klasse 3: schwacher Satz oder Test

21. Funktionen, die nur ihre Eingabe zurückgeben oder konstant sind: `vorbehaltZugunsten58`, `gesuchstellerGegenseitig97`, `buergeBegehrt79`/`teilhaber80`/`rekursMussVerbessern` (bloße Weitergabe), `verfahrensart75` (Typ mit einem Wert). Die Sätze dazu belegen wenig.

### Klasse 4: Prosa

22. **Neue Fragen** (`Fragen/Wohnungskauf.lean:107, 134`): Bei der Frist fehlt, dass das Gesuch bei Gericht **einlangen** muss (Postaufgabe genügt nicht) und dass die Namensrangordnung keine Ausfertigung braucht. Bei der Fälschung fehlt § 62: gegen den, der unmittelbar durch die gefälschte Eintragung erworben hat, gilt nicht die kurze Frist, sondern die Verjährung. Die Aussage „ohne Verständigung drei Jahre“ deckt kein Teil des Satzes `faelschung_loeschen`.
23. **§ 93 gegen § 94** (`GBG/Gesuchspruefung.lean:63`): keine echte Spannung. RS0007208/RS0060644 beschreiben „Bedenken“ als inneren Vorgang (Ermessen, Revisibilität); die Tatsachen, aus denen sie folgen, bleiben die beim Einlangen (RS0060885, RS0060632). Als Wortlautfrage führen.
24. **§ 81 Normgeschichte** (`GBG/Grundbuchsfristen.lean:39`): Bis 31. 12. 2004 lautete Abs 2 „dürfen Sonn- oder Feiertage sowie die Tage … auf der Post …nicht abgerechnet werden“ (NOR12025596). Das erklärt RS0060987/RS0036576/RS0002624 und fehlt im Modul; vor dem Fristenübereinkommen (1983) ist das Rücken in `fristGB` nicht belegt.
25. **Paketbericht**: „§§ 83, 84 vor 2012 sind nicht modelliert“ stimmt für § 83 nicht (Befund 2); „für § 55 … fehlt ein Beleg“ (Befund 8).

## Zusatzfragen

**1. Übergangsrecht.** § 137 Abs 4, 5 und 8 nennen für Verfahrensbestimmungen **kein** maßgebliches Ereignis, nur den Tag des Inkrafttretens. Nur Abs 4 und 5 haben eine Übergangsregel: vor dem Stichtag **datierte Urkunden** müssen bloß dem damaligen Recht entsprechen (auch wenn nur eine Vertragserklärung davor unterfertigt ist). Abs 6 und 7 berühren §§ 53 bis 104 nicht. Das Einlangen als Lesart ist vertretbar (§ 93; für § 82a RS0125360).

| Novelle | Bestimmungen | Stichtag (Grenztage) | Ereignis im Modell | wo gerechnet |
|---|---|---|---|---|
| BGBl. 15/1958 | § 53 | 7. 2. 1958 | – | nicht |
| BGBl. 550/1980 | § 98 (Geburtsdatum) | 31. 12. 1980 / 1. 1. 1981 | – | nicht (Befund 12) |
| BGBl. I 112/2003 | §§ 75, 81 | 31. 12. 2004 / 1. 1. 2005 | – | nicht (Befunde 13, 24) |
| BGBl. I 100/2008 | §§ 82a, 98 | 31. 12. 2008 / 1. 1. 2009 | Einlangen | `neuesRecht .jaenner2009` |
| BGBl. I 52/2009 | §§ 83, 92 | 30. 6. / 1. 7. 2009 | – | nicht (Befund 2) |
| BGBl. I 29 und 58/2010 | § 56 (Insolvenzbegriffe) | 30. 6. / 1. 7. und 31. 7. / 1. 8. 2010 | – | nicht; `insolvenz56` wendet heutiges Recht an (früher nur Konkurs) |
| BGBl. I 30/2012 | §§ 53 Abs 4, 54, 56 Abs 1, 57 Abs 3, 57a, 82a Abs 3/6/7, 84, 86; § 83 | 30. 4. / 1. 5. 2012; 31. 10. / 1. 11. 2012 | Einlangen | `.mai2012`, `.november2012` |
| BGBl. I 81/2020 | §§ 57a Abs 2a/5/6, 76a (§ 77 nur neue Überschriftenlage, gleicher Text) | 30. 9. / 1. 10. 2020 | Einlangen | `.oktober2020` |

Still heutiges oder falsches Recht für ältere Anträge: `form83` (Befund 2), `verfahrensart75` (13), `insolvenz56`, `fristGB` vor 1983 (24). Die Stichtage selbst und beide Grenztage sind richtig.

**2. §§ 53 bis 58.** Jahresfrist: Beginn, 29. 2. auf 28. 2. und letzter Tag richtig; freier Endtag Befund 8. § 56 Vorlage, Rang, Insolvenz richtig (Zwischenverfügungen § 56 Abs 2 richtig). § 57 14 Tage und Zwischeneintragungen richtig; Befunde 17, 18. Zwei Antworten: `Rangordnung.rang` (entschieden „nach Frist“) gegen `gesuchInFrist55` (offen) für denselben Montag; löst sich mit Befund 8, wenn der Aufrufer das gerückte Fristende übergibt. `WEG.zuLoeschen40` hat dieselben Werte und denselben Tatbestand (Vorgang und Partei sind nun fest `true`, vorher gar nicht gefragt). BTVG hat keine eigene Antwort darauf.

**3. §§ 59 bis 73.** Trennung gutgläubig/schlechtgläubig, Rekursfrist plus 60 Tage, drei Jahre ab Ansuchen, Folge ohne Anmerkungsgesuch und § 66 Abs 2 stimmen mit dem Text. Der Rekurs ist kein Ersatz: die Rekursfrist ist nur Fristmaß (Eingabe), nirgends löst ein Rekurs eine Rechtsfolge aus. §§ 67 ff: Antrag und Rechtskraftbestätigung der verletzten Partei (§ 67 Satz 1) sind keine Eingaben. Befunde 7, 14 bis 16.

**4. Freie Endtage.** § 81 sagt nur etwas zum Postlauf (vor 2005 auch zu Sonn- und Feiertagen). § 89 GOG rechnet den Postlauf nicht ein und wird von § 81 Abs 2 verdrängt. ZPO § 126 Abs 2 gilt für Verfahrensfristen über AußStrG § 23 und § 75 Abs 2 GBG. ABGB § 903 nennt nur Sonn- und Feiertag. Für die Klagsfristen trägt RS0060996 (Fristenübereinkommen), für § 55 zusätzlich 5 Ob 56/22d. **Die Antwort ist belegt, `offen` nur beim Karfreitag.** `GBG.Rechtfertigung` rechnet wie dieses Paket offen; andere Module des Projekts (Grundlagen.Fristende, GlBG) rechnen Samstag und Sonntag nach Art 5 gerückt. `GBG.Rechtfertigung` sollte nachgezogen werden (nicht Teil des Pakets).

**5. §§ 76a bis 82a.** § 76a Befund 1. § 77: Stufen richtig. § 82a: eine Woche, Rang des ersten Einlangens, Rangordnungsgesuch und später errichtete Urkunden nicht verbesserbar: richtig. „Nur einmal“ steht nicht im Gesetz. Befunde 9, 11, 12.

**6. §§ 83 bis 104.** § 94: alle vier Ziffern richtig verknüpft, Abs 2 richtig. „Bedenken“ als `Wertung` richtig. § 93 Befund 23. § 95 Abs 2 richtig (RS0114310), Abs 3 nur zitiert vertretbar. § 97 Befund 6. § 104 Abs 3 richtig; RS0060713 (ohne Einigung nach Rechtsfolgen keine Berichtigung) wird als Lesart genannt, aber nicht gerechnet.

**7. Nicht modelliert.** Berechtigt: § 53 Abs 3 Satz 2 (Form steckt in der Eingabe „beglaubigt“), § 53 Abs 4 Satz 4, § 59 Abs 2, § 73, § 74 Abs 2, § 75 Abs 2 Satz 2, § 82a Abs 3 Satz 2, §§ 90, 91, § 92 Abs 3 und 4 Satz 2/3, § 95 Abs 3, § 98 Satz 1, § 104 Abs 1. Nicht berechtigt: Befund 20.

**8. Fragen.** Kernaussagen zu Dauer und fehlender Urkunde sind richtig bis auf Befund 8; bei der Fälschung Befund 22. Gutgläubige Dritte sind angesprochen. Ein Stand steht nur beim Urkunden-Beispiel („aus 2026“), sonst nur über das Modul. Geänderte veröffentlichte Ergebnisse: **keine** bestätigt (`Rangordnung` nur Kommentar, `zuLoeschen40` wertgleich, Fragen neu).

**9. Rechtsprechung.** Widersprüche: Befunde 1 (RS0006730), 5 (RS0060694), 11 (RS0125360), 14 (RS0061032), 19 (RS0109489); RS0060996 wird bei §§ 55, 63, 64, 67 nicht angewandt (8). Eine weitere VwGH/VfGH-Suche halte ich nicht für lohnend (ordentliche Gerichtsbarkeit; die Treffer sind Gebühren). Lohnend war die Suche in den **OGH-Entscheidungstexten**: so kam 5 Ob 56/22d zutage.

**10. `stand/GBG-1955-10001941.json`.** Die Nummern unter `historisch` sind richtig: § 53 NOR12025568 (7. 2. 1958 bis 30. 4. 2012), § 54 NOR12025569 (bis 30. 4. 2012), § 56 NOR40119882 (1. 8. 2010 bis 30. 4. 2012), § 57 NOR12025572 (bis 30. 4. 2012), § 57a NOR40138285 (1. 5. 2012 bis 30. 9. 2020). Zeiträume und Hashes werden dort nicht geführt. Unvollständig (kein Fehler): frühere Fassungen von § 53 (NOR40260327), § 56 (NOR12025571, NOR40118685) und von §§ 75, 77, 81, 82a, 83, 84, 86, 92, 98.

**11. Häufigste Fehler.** Umkehrschluss: 6, 17. `offen` statt belegt: 8 bis 12. Fehlender Tatbestand: 14 bis 16, 18, 19. Still heutiges Recht: 2, 13. Echo-Funktionen: 21.

RIS-Schreibfehler (nur genannt): § 53 Abs 4 Satz 3 „Grundsbuchskörper“; RS0002624 „Rekusfrist“; RS0010949 „instabulierten“.

## Werkzeuge

* stellen `--streng` (15 neue Module): 118/118 Absätze, 173/173 Sätze, 0 Fehler, 0 Warnungen.
* hinweise: 0 Fehler, 0 Hinweise; 151 Rechtssatz-Zitate geprüft.
* mutiere (Bericht des Autors, nicht neu gelaufen): 573 Mutanten, 539 gültig, 531 getötet, 8 überlebt, 34 ungültig; keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer oder ohne Mutant. Die 8 Überlebenden sind gleichwertig (Bericht behandelt sie). Die Mutation findet die Befunde nicht, weil die Sätze das falsche Verhalten festschreiben.
* `tools/saetze.py` fand im Worktree keinen Text für diese Paragraphen; gelesen wurde der vorbereitete Stellentext und das RIS.

## Satz für Satz

§ 53 ok; § 54 ok; § 55: 8; § 56 ok; § 57: 17, 18; § 57a ok (Abs 6: 20); § 58 ok (21); § 59: 4; § 60 ok; § 61: 14; § 62 ok; §§ 63, 64: 8; § 65 ok; § 66 ok; § 67: 8; § 68 ok; §§ 69, 70: 16; § 71: 7; § 72: 15, 20; § 73 ok; § 74 ok; § 75: 13; § 76 ok; § 76a: 1; § 77 ok; §§ 78 bis 80 ok (21); § 81: 24; § 82 ok; § 82a: 9, 11, 12, 20; § 83: 2; §§ 84, 85, 86 ok (§ 84: Firmenbuchnummer für eingetragene natürliche Personen ist nicht darstellbar, gering); § 87 ok; § 88: 3, 10; § 89: 3; §§ 90, 91 ok; § 92: 20; § 93: 23; § 94 ok; § 95 ok; § 96 ok; § 97: 6; § 98: 12; §§ 99 bis 102 ok; § 103: 5, 19; § 104 ok.

## Eigene Mutanten

Nicht gemacht (keine Lean-Läufe wegen der Last).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, Gate oder Mutationslauf. Die zitierten Rechtssatztexte nicht einzeln gegen das RIS verglichen (Werkzeug). Von den Entscheidungstexten nur 5 Ob 56/22d (Auszug) und 5 Ob 147/98y (Auszug). §§ 123, 136 nur soweit für die Fristen nötig. Zuordnung der RIS-Lücke bei § 83 (1. 7. 2007 bis 30. 6. 2009) offen.

## Zahl je Klasse

Klasse 1: 7, Klasse 2: 13, Klasse 3: 1, Klasse 4: 4 (zusammen 25).

## Behebung (22. Dezember 2026)

Jeder Befund ist am Normtext (ältere Fassungen am RIS, mit Datum abgefragt) nachgeprüft; keiner wurde verworfen.

1. § 76a: eigene Eingabe `Loeschungsantragsteller` (Eigentümer / Hypothekargläubiger); vor dem 1. 10. 2020 Gläubiger `ja` (RS0006730).
2. § 83: Protokollgesuch bis 30. 6. 2007 `ja`, 1. 7. 2007 bis 30. 6. 2009 `offen` (keine Fassung), dann `nein` bis 31. 10. 2012.
3. §§ 88, 89: `nachFrist88`/`nachFrist89` mit `fristGB` (freier Endtag rückt, Karfreitag offen).
4. § 59 Abs 3: bei abgewiesener Löschung bis zum Ablauf der Jahresfrist `schwebend`, danach `erloschen`.
5. § 103 Abs 1: Art der Eintragung bei der Vormerkung angegeben (RS0060694).
6. § 97: aus dem Verbot folgt keine Bewilligung: `offen` statt `ja`.
7. § 71 Abs 1: gleicher Zeitpunkt `offen`.
8. Freie Endtage: §§ 55, 63, 64, 67 rechnen mit `fristGB`, `fristOffen` gestrichen. 5 Ob 56/22d im Volltext gelesen: entschieden ist nur das Einlangen vor Fristende,
   das Rücken des § 55 ist mitgesagt (Fristende war ein Freitag); RS0060996 ist zu Grundbuchsfristen entschieden, für §§ 63, 64, 67 eine Folgerung. Gekennzeichnet.
   `GBG.Rechtfertigung` (§ 42) ebenso nachgezogen (Folgerung aus Art 5 des Fristenübereinkommens).
9. § 82a Abs 7: verspätete Verbesserung oder Erklärung ab 1. 5. 2012 `zurueckgenommen`.
10. § 88 Abs 5: verspätetes Original: Abweisung und Löschung.
11. § 82a vor 2009: `nein` (RS0125360).
12. `auftragForm` 2009 bis April 2012 `ja`; `identifikatoren98` ab 1981 Geburtsdatum (NOR12025613).
13. § 75 Abs 2: `ausserStreit75` mit Datum, vor 2005 `offen` (NOR12025590).
14. § 61: Eingabe ‚Recht des Beklagten eingetragen‘.
15. § 72: Eingabe ‚gegen den bisherigen Eigentümer‘.
16. §§ 69, 70: Tatbestand als Eingabe des Klagsgrunds.
17. § 57 Abs 2: nach Ablauf bei rechtzeitigem Gesuch und erschöpftem Betrag `offen`.
18. § 57 Abs 3: Eingabe Namensrangordnung (dann `offen`, Verweis auf § 57a Abs 2a).
19. § 103 Abs 2: kein Vermerk bei klargestellter Rangordnung (RS0109489).
20. § 72 Abs 1 (`anmerkungVonAmtsWegen72`), § 92 Abs 2 Satz 1 (`fehlendeHalbschriften92`), § 57a Abs 6 (`beglaubigungHindert57a`), § 82a Abs 1 Satz 2
    (`zurueckstellung82a`) modelliert.
21. `vorbehaltZugunsten58`, `gesuchstellerGegenseitig97` gestrichen (Stellen als nicht modelliert geführt); `verfahrensart75` ersetzt; `buergeBegehrt79`,
    `teilhaber80` um den Tatbestand ergänzt; `rekursMussVerbessern` durch `rekursGenuegt82a` ersetzt.
22. Fragen: Einlangen bei Gericht, Namensrangordnung, § 62 und Verjährung, drei Jahre, Stand; je ein Teil im Satz.
23. § 93: als Wortlautfrage geführt.
24. § 81: Normgeschichte (NOR12025596) im Modul; `fristGB` vor dem 28. 4. 1983 bei freiem Endtag `offen`.
25. Paketbericht berichtigt.

Mutation (geänderte Definitionen): 297 Mutanten, 278 gültig, 277 getötet, 1 überlebt (gleichwertig), 19 ungültig.
