# Review NO Paket 5 (§§ 117a bis 140e), `ccb0985c7..no-5` (HEAD 6ac92dfb4)

**Urteil: ‚nach kleinem Fix‘.** Fünf Ergebnisse widersprechen dem Wortlaut; alle sind lokal behebbar. Vor dem Merge außerdem Vollbau und Gate (beides hier nicht gelaufen).

| Klasse | Zahl |
|---|---|
| 1 falsches Recht | 5 |
| 2 fehlende Stelle oder unehrlicher Ergebnistyp | 9 |
| 3 schwacher Satz oder Test | 3 |
| 4 Prosa | 4 |

## Befunde

Pfade unter `AustrianLawLean/`.

### Klasse 1

1. **§ 127 Abs 2** (`p127/abs2`), `NO/Kollegium.lean:215`: `fehlen127` liefert auch bei genügender Entschuldigung (Verstoß `nein`) und bei `offen` die Ordnungsstrafe `⟨true, 500⟩`; der Test `fehlen_127` hält das fest. Richtig: Die Strafe hängt an der Verletzung (bei `nein` keine, bei `offen` offen).
2. **§ 125b Abs 2** (`p125b/abs2/satz2`), `NO/Beschluesse.lean:146`: `kammerStattKollegium125b` gibt die Informationspflichten auch aus, wenn die Kammer nicht an Stelle des Kollegiums beschließen darf (`nein`). Richtig: Pflichten nur bei Kammerbeschluss, bei `offen` als bedingt gekennzeichnet.
3. **§ 131 Abs 1, 3, 4** (`p131/abs3`), `NO/Kammerwahl.lean:99`: `erstwahl131` schickt jede Person ohne absolute Mehrheit in die engere Wahl, gleich welchen Rang sie hat und auch wenn alle Sitze schon vergeben sind. Beispiel: ein Sitz, Stimmen 8, 7, 3, 2 von 20; nach Abs 4 kommen zwei Personen in die engere Wahl, das Modell schickt auch die vierte hinein. Richtig: Rang gegen das Doppelte der offenen Sitze rechnen (`mehr`, `gleiche`, Gewählte), sonst `nichtGewaehlt` oder Los.
4. **§ 117a Abs 3** (`p117a/abs3/satz1`), `NO/KandidatenEintragung.lean:161`: Vor dem 1. August 2024 wird `soziale = ja` verworfen, das Ergebnis ist `nein` und damit `keinGrund` (Test `verweigerung_117a`). Die Aufzählung ist eine Beispielsliste (‚besonders‘). Richtig: mindestens `offen`, weil auch ein nicht genannter Umstand ein wichtiger Grund sein kann (die alte Fassung wurde hier nicht gelesen).
5. **§ 119 Abs 2, 3** (`p119/abs3/satz1`), `NO/Substitutenbestellung.lean:179`: Ein als ungeeignet festgestellter Notar (`geeignet = nein`) ist `zulaessig` (Test `eignung_119`). Abs 2 verlangt, „einen geeigneten Substituten“ vorzuschlagen. Richtig: bei `nein` nicht `zulaessig` (ausgeschlossen oder offen).

### Klasse 2

6. **§ 126 Abs 5, 6** (`p126/abs5/satz2`), `NO/Beschluesse.lean:189`: Bei fünf Notaren ist der dritte Kandidat `offen`, obwohl 3 mehr ist als die Hälfte von 5 („nie mehr“); außerdem stehen „abstimmenden“ (Abs 5) und ‚teilnehmen‘ (Abs 6) in einem Parameter `notare` (nehmen drei teil und stimmt einer ab, kippen Deckel und Vorsitz falsch). Richtig: Rang über der halben Zahl `nein`; zwei Parameter.
7. **§ 135 Abs 2 Satz 2** (`p135/abs2/satz2`), `NO/Beschluesse.lean:219`: Die Rundungslesart ist nicht gekennzeichnet; das Modell rundet das Ergebnis auf (10 Mitglieder, zwei Drittel: 7), der Wortlaut spricht von der „Mitgliederzahl“ (10 nicht durch drei teilbar, nächst teilbare 12, also 8). Richtig: Lesart nennen und bei Abweichung `offen`.
8. **§ 133 Abs 4** (`p133/abs4/satz2`), `NO/Kollegium.lean:351`: `ergaenzungJetzt133` ist `Bool` und übergeht den freien Tag, den `amtWieder130` für dieselbe Frist offen lässt (Streichung 23. Februar 2026, Ende Ostermontag 6. April: am 7. April ist die Rückkehr `offen`, die Ergänzungswahl aber `true`). Richtig: dieselbe Fristrechnung, `Wertung`.
9. **§ 129 Abs 1, 2** (`p129/abs1`, `abs2`), `NO/Kollegium.lean:244`: Die Amtsdauer von drei Jahren ist als Stelle geschlüsselt, aber nirgends gerechnet; Wahlorgan und geheime Wahl fehlen. Richtig: Ende der Amtsdauer rechnen oder ehrlich als nicht modelliert führen.
10. **§ 120 Abs 2 Satz 1** (`p120/abs2/satz1`), `NO/Substitutenbestellung.lean:225`: Als nicht modelliert mit ‚Inhalt von `anzeigePflicht120`‘ begründet, aber die Funktion gibt weder ‚unverzüglich‘ noch den Inhalt (Beginn und Grund beim Dauersubstituten, Wiederaufnahme beim Notar) noch die drei Empfänger. Richtig: ausgeben.
11. **§ 131 Abs 4 Satz 1** (`p131/abs4/satz1`), `NO/Kammerwahl.lean:114`: Sind schon Sitze vergeben, antwortet `engereWahlGroesse131` mit ‚nicht geregelt‘, obwohl „als zu wählen sind“ die noch offenen Sitze erfasst. Richtig: `2 * (sitze - gewaehlt)`, allenfalls als Lesart gekennzeichnet.
12. **§ 134a Abs 3** (`p134a/abs3`), `NO/Kammeraufgaben.lean:233`: Bei Ersteintragung am 29. Februar gibt es den Meldetag nur alle vier Jahre, obwohl „jährlich“ zu melden ist. Richtig: in Nichtschaltjahren `offen` für 28. Februar und 1. März.
13. **§ 134 Abs 2 Z 4** (Frage), `Fragen/Rechtsberufe.lean:220`: `frage_notar_rechnung` verweist allgemein an die Kammer. Ist der Notar Gerichtskommissär (Verlassenschaft, der häufigste Fall für Laien), bestimmt das Gericht die Gebühr mit Beschluss (§ 10 Abs 2 GKTG), und die Vermittlung wahrt keine Rechtsmittelfrist. Richtig: diesen Fall in der Antwort nennen.
14. **§§ 121a, 127, 129, 137 u. a.**, `NO/Substitutenbestellung.lean:288`: `none` bedeutet teils ‚Stichtag nicht gelesen‘, teils eine Rechtsantwort (Gleichstand in `fortfuehrung121a`; ‚keine Pflicht‘ in `fehlen127`; ≥ 5 Kandidaten in `bisKandidatenMitglied129`; nicht Z 2 in `delegation137`; Notar in `pflichtenVorAntritt122`; kein Anlass in `einberufenRechtzeitig126`). Richtig: die Rechtsantwort im Ergebnistyp ausdrücken.

### Klasse 3

15. **Schlüssel ohne Rechnung**, `NO/KandidatenEintragung.lean:178`: `@key` steht an Funktionen, die die Stelle nicht rechnen: § 117a Abs 3 Satz 2 (`gesundheitsdaten117a`), § 117a Abs 4 Satz 1 (`eintragungSchritt117a`), § 123 Abs 1 Satz 2, 3 (`vollmachtGilt123`), § 129 Abs 1, 2 (`imAmt129`), § 131a Abs 2 Satz 1, 2 (`rueckbriefRechtzeitig131a`), § 139 Abs 3 Satz 1 (`neuwahlRechtzeitig139`). Richtig: rechnen oder als nicht modelliert mit Grund führen.
16. **§ 137 Abs 1 Satz 2** (`p137/abs1/satz2`), `NO/Beschluesse.lean:284`: `praesidentAllein137` kennt die Voraussetzung ‚laufend‘ nicht und antwortet für die vorbehaltenen Fälle `nein`, ohne eine Ermächtigung nach dem Schlussteil zu berücksichtigen. Richtig: Parameter ergänzen oder die Annahme im Doc nennen.
17. **§§ 122, 123, 139, 140e** (`p139/abs1`), `NO/Kammeraufgaben.lean:239`: `ausschluss139` sagt ohne Erkenntnis `nein`, obwohl nach dem ‚können‘ gefragt ist; `notarDarfHandeln123` klingt nach umfassender Erlaubnis (auch ein suspendierter Notar bekommt bei Dringlichkeit `ja`); `speichernAufAntrag140e`, `kandidatenmitglieder136` geben großteils Eingabe oder Konstanten zurück. Richtig: Namen und Doc an das tatsächlich Geprüfte binden.

### Klasse 4

18. **§ 123 Abs 1** (`p123/t1/satz7`), `NO/SubstitutWirkung.lean:33`: ‚Das Modell rechnet deshalb erst ab 2010‘ folgt nicht aus der Nichtrückwirkung (4 Ob 229/23i nennt das Inkrafttreten am 1. Jänner 2008); dieselbe Entscheidung unterscheidet Substitutionsfall, Beauftragung nach § 121 Abs 2 und keines von beiden, was zur offen gelassenen § 121 Abs 2-Frage gehört. Richtig: Grund für 2010 ist die gelesene Fassung; Rz 23 einordnen.
19. **§ 118a** (`p118a/abs1`), `NO/KandidatenStreichung.lean:9`: Doc sagt ‚für Umstände ab 1. Jänner 2014 … davor `none`‘, geprüft wird aber der Stichtag, nicht das Datum des Umstands. Richtig: ‚für Stichtage ab‘.
20. **§ 118a Abs 1 lit h**, `NO/KandidatenStreichung.lean:44`: RS0070846 ist mitten im Satz abgeschnitten, der Vergleichsmaßstab fehlt. Richtig: vollständig zitieren (siehe unten).
21. **Unmarkierte Lesarten** (§ 118a Abs 1 lit a, § 131a Abs 1 Satz 2, § 189 Abs 2 und 19), `NO/Kammerwahl.lean:166`: Tag der Anzeige als Streichungszeitpunkt, „übermitteln“ als Versandtag und fünf Monate für Anträge vor 2017 sind Entscheidungen ohne Hinweis. Richtig: je ein Satz ‚Lesart‘.

## Zusatzfragen

1. **§ 117a.** Staatsangehörigkeit, Vorleben, Studium, Praxis, Alter sind vorhanden; fünf Monate nur erstmalig; neuerlich ab zwölf Monaten insgesamt; ‚kann‘ ergibt `darfVerweigern`; Anhörung nur bei Verweigerung. Der 29. Februar läuft über die gemeinsame Vollendungsrechnung (nicht eigens nachgerechnet). ‚besonders‘: Befund 4. Zur Altersgrenze: VfGH G 185/94 (26. September 1994) und VfGH G 287/94 (13. Juni 1995) sind Zurückweisungen ohne Sachentscheidung zur Grenze (G 287/94 betraf die damalige Grenze von 35); VfGH G 231/2016 (24. November 2016) ist eine Zurückweisung zur Rechtsmittelfrist. Volltextsuche Justiz ‚Notariatskandidat und Altersdiskriminierung‘, BVwG zu § 117a, VwGH ‚Altersgrenze‘: nichts Einschlägiges. EuGH und RL 2000/78/EG nicht abgefragt.
2. **§§ 118, 118a.** 18 Monate und Prüfung, lit b Unterschrift: stimmt. Lit a bis k stimmen (lit f mehr als ein Jahr, lit e 70 mit zwei Lesarten, lit i 60 und 120 Monate), Anhörung (Notar nur lit b und k), Berufung der Anzuhörenden. Lit a Zeitpunkt: Befund 21.
3. **§§ 119 bis 122.** Vier Jahre mit zwei als Kandidat; zwei Jahre nur mit Zustimmung und Ausnahmefall; Dauersubstitut, § 121 Abs 1 bis 3, § 121b, Angelobung: stimmt. Abweichend: Befunde 5, 10; Gleichstand § 121a: Befund 14.
4. **§ 123.** ‚substituierender Notar‘ als vertretener Notar ist vertretbar; Dringlichkeit, Haftung nur beim Notarsubstituten: stimmt. Erlöschen der Aufträge bei Verwaisung und Vollmachten werden je nach ihrem Satz getrennt gerechnet; ein Verhältnis zu §§ 1020 ff ABGB (§ 1022) wird nicht behandelt. § 120 Abs 3 Satz 2 verletzt: `offen` (richtig, Abs 6 nennt nur den letzten Satz); fehlende Angelobung oder Bestellung fallen unter `anderer`, also `offen`.
5. **§§ 124 bis 133.** Kollegien, Sitze, Größen 13/6 und 7/3, unter fünf Kandidaten, Drittel, Zweidrittel (mit Stimmzettel) stimmen. Stimmrecht: Befund 6. Wahl: mit zwei Sitzen und 20 gültigen Stimmen: 15, 14, 12 ergibt für die dritte Person richtig `nichtGewaehlt`; 15, 12, 12 richtig engere Wahl der Gleichen; 15, 14, 3 ergibt für die dritte Person falsch engere Wahl (Befund 3). Los beim Gleichstand um die Plätze stimmt.
6. **§§ 125b, 135 bis 137.** Hälfte aller Stimmberechtigten und Mehrheit der gültigen: stimmt (20/10/9/5: angenommen). Rundung: Befund 7; Vorsitzender zusätzlich zu den Mitgliedern (§ 128 Abs 3) ist vertretbar. Vertretung, Mehrheit der Kammermitglieder, § 136: stimmt. `kammerSchriftlich135` sagt ohne Anordnung `offen`, die Schwesterfunktionen (Video, ausschließliche Briefwahl) `nein`; vereinheitlichen.
7. **§ 131a und Fristen.** Wahltag Freitag 27. März 2026: 6. März, 17. März, 26. März stimmen; bei Sonntag entsteht die offene Zone. Alle Nichtigkeitsgründe vorhanden. § 126 (2. März bis 2. April), § 130 (42 Tage), § 139 (2. März: 2. Mai Samstag, 4. Mai `offen`) stimmen; Befund 8.
8. **§§ 125a, 134, 134a, 138 bis 140a.** Basiszinssatz plus 400 Basispunkte ab Ausstellung: stimmt. Die Titel nach § 134 Abs 2 Z 4 und 9 erklärt die NO selbst zu Titeln ‚im Sinn des § 1 EO‘; kein Widerspruch zur Liste in EO § 1. § 134a: sechs Voraussetzungen, Z 1 siehe `erfahrung` als Wertung. Rechtsmittel: §§ 117a, 118a an das OLG, Disziplinarsachen `anderes`, sonst LVwG; die Weigerung der Dauersubstitution (Bescheid des Gerichtshofpräsidenten) fällt unter `andererBescheid` und wurde nicht weiter geprüft.
9. **§§ 140b bis 140e.** Melde- und Auskunftskreis stimmen; 6 Ob 147/24x (OGH, 11. Dezember 2024) deckt die Modulfassung. ‚keine Wirkung auf die Gültigkeit‘ stützt sich darauf, dass die gelesenen Formvorschriften keine Registrierung verlangen; so ist es in der Antwort auch formuliert. Privat verwahrte Testamente: nicht erfasst. Kosten (§ 140b Abs 3) nicht modelliert, kein Betrag. Treuhandregister, Urkundenarchiv Abs 2 Satz 2: stimmt. ‚§ 140a Z 12‘ in § 134 Abs 3 ist ein unschädlicher Verweisfehler im Gesetzestext. § 137 Abs 4 ‚§ 107 TKG‘: die Verweisregel im TKG 2021 wurde nicht geprüft. § 137 Abs 2 Z 2: alle Verweise bestehen und betreffen Kammersachen, unschädlich.
10. **Rechenprobe.** Je Modul:
    - Eintragung: geboren 1. Juni 1996, erstmalig, 5 Monate, Antrag 15. Jänner 2026, wirksam 24. Dezember 2026: `ja`.
    - Streichung: 60 Monate, erste Teilprüfung fehlt: streichen.
    - Bestellung: Kandidat desselben Sprengels, 30 Monate Praxis, davon 24 als Kandidat, Ausnahmefall: nur mit Zustimmung.
    - Wirkung: Tod: Auftrag erloschen; Handeln des vertretenen Notars ohne Dringlichkeit: `nein`.
    - Kollegium: 101 Notare: 2 Rechnungsprüfer.
    - Beschlüsse: 20 Stimmberechtigte, 10 beteiligt, 9 gültig, 5 ja: angenommen.
    - Wahl: 2 Sitze, 11 von 20, niemand davor: gewählt.
    - Kammeraufgaben: Bestellung 2. März 2026, Anordnung 4. Mai: `offen`.
    - Beitragsordnung: Basiszinssatz 1,50 %: 5,50 %.
    - Rechtsmittel: Eintragung: Berufung an das OLG.
    - Register: Rechtsanwalt: keine Meldepflicht.

    Fragen: `frage_testament_register` ist richtig und verständlich, mit praktischem Weg; die Antwort geht etwas über den Satz hinaus und erwähnt nicht, dass man nach den Richtlinien Auskunft über eigene Registrierungen bekommt (6 Ob 147/24x). `frage_notar_ausfall` ist richtig. `frage_notar_rechnung`: Befund 13.
11. **Nicht modellierte Stellen.** Die Gründe tragen überwiegend (Organisation, Zuständigkeit ohne Frist oder Folge). Ausnahme: § 120 Abs 2 Satz 1 (Befund 10). § 68 ASVG (Verjährung) wird nur verwiesen und wurde hier nicht gelesen.
12. **Ergebnistypen und Umkehrschlüsse.** Die Unterscheidung ‚nicht geregelt‘/`offen` ist meist sauber (kein Umkehrschluss ohne ‚nur‘ gefunden). Probleme: Befunde 1, 6, 8, 11, 14, 16, 17. Reine Listenfunktionen (`meldedaten140c`, `angaben140d`, `anzeigeEmpfaenger129`, `aenderungBerechtigter140e`, `entscheidet…`) sind ohne Rechtsprüfung, aber als solche erkennbar.
13. **`@key`.** Befunde 9 und 15; sonst wird an der Stelle gerechnet.
14. **Rechtsprechung.** Siehe Tabelle. Gezielt nachgeholt: VwGH zu § 119, § 123, § 140c je 0 Rechtssätze; § 134 3 (Ra 2015/04/0054, 1118/67; nur Trefferliste); § 138 3 (99/10/0258, früheres Instanzenrecht, nur Trefferliste); VfGH § 125 1 (WI-3/78, nur Trefferliste). Kein Ergebnis ändert sich, soweit gesehen.
15. **Widersprüche.** Kein doppelter Satzname, auch nicht gegen `no-4`; kein Widerspruch zu `no-4` (§ 117) oder zur Befangenheit (RS0127715) gesehen; EO § 1 siehe Frage 8. NTG, RATG, RAO und Partnerschaftsmodule nicht vertieft verglichen.
16. **Werkzeuge.** Siehe unten. Die Module führen keine `###`-Spannungen, daher keine ‚Art‘ zu prüfen; jeder Modulkopf hat einen verständlichen Abschnitt **Befunde**. Grenztests, die fehlen: `erstwahl131` ohne Mehrheit mit niedrigem Rang und mit vergebenen Sitzen, `fehlen127` mit entschuldigt (der vorhandene Test prüft das falsche Ergebnis), `kandidatStimmberechtigt126` bei ungerader Notarzahl, `eignung119` mit ungeeignetem Notar, Ergänzungswahl am freien Fristende.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `praxisErfuellt117a` | § 117a Abs 2 S 1, 3 | stimmt (Übergang: Befund 21) |
| `alterErfuellt117a` | § 117a Abs 2 S 2 | stimmt |
| `voraussetzungen117a` | § 117a Abs 2 S 1 | stimmt |
| `wichtigerGrund117a` | § 117a Abs 3 S 1 | Abweichung (4) |
| `eintragungSchritt117a` | Abs 3, Abs 4 S 1 | ‚kann‘ stimmt; Schlüssel (15) |
| `gesundheitsdaten117a` | Abs 3 S 2, 3 | S 3 stimmt; S 2 (15) |
| `anzuhoeren117a` | Abs 4 S 2 | stimmt |
| `vertretung118` | § 118 Abs 2 | stimmt |
| `urkundeWirksam118` | § 118 Abs 2 lit b | stimmt |
| `untersagt118` | § 118 Abs 3 | stimmt |
| `streichung118a` | § 118a Abs 1, 1a, 2 | stimmt (Lesart lit a: 21) |
| `anzuhoeren118a` | § 118a Abs 3 S 1 | stimmt |
| `vermittlungPflicht118a` | § 118a Abs 3 S 3 | stimmt |
| `substitutsart119` | § 119 Abs 1 S 1 | stimmt |
| `signaturen119` | Abs 1 S 2, 3 | stimmt |
| `amtssitzImZertifikatEntbehrlich119` | Abs 1 S 5, 6 | stimmt |
| `vorschlagendeStelle119` | Abs 2 | stimmt |
| `eignung119` | Abs 3 | Abweichung (5) |
| `giltAlsKandidat119` | Abs 4 | stimmt |
| `dauersubstitutZulaessig120` | § 120 Abs 1 | stimmt |
| `anzeigePflicht120` | Abs 2 S 4 | stimmt; S 1 fehlt (10) |
| `verstaendigungDurchPraesident120` | Abs 2 S 2, 3 | stimmt |
| `zusaetzlichZuVerstaendigen120` | Abs 3 S 1 | stimmt |
| `dauersubstitutDarf120` | Abs 3 S 2, 3 | stimmt |
| `dauer121` | § 121 Abs 1 | stimmt |
| `vertretungOhneFall121` | Abs 2 | stimmt |
| `nichtAnzuwenden121` | Abs 3 | stimmt |
| `fortfuehrung121a` | § 121a | stimmt; `none` (14) |
| `antragPflicht121b` | § 121b | stimmt |
| `pflichtenVorAntritt122` | § 122 Abs 1 | stimmt; `none` (14) |
| `bestellung122` | § 122 Abs 2 | stimmt |
| `vollmachtGilt123` | § 123 Abs 1 S 1 bis 3 | Vollmacht stimmt; Schlüssel (15) |
| `auftrag123` | Abs 1 S 4 | stimmt |
| `haftungNotar123` | Abs 1 S 7 | stimmt; Kopf (18) |
| `angaben123`, `offenlegungBeiBeginn123` | Abs 2 | stimmt |
| `amtssiegelNotar123` | Abs 3 | stimmt |
| `notarDarfHandeln123` | Abs 5 | stimmt; Name (17) |
| `urkundenkraft123` | Abs 6 | stimmt |
| `kollegium124`, `kandidatenGruppe124` | § 124 | stimmt |
| `rechnungspruefer125` | § 125 Abs 2 Z 1 | stimmt |
| `gemeinsameVersammlungErlaubt125` | § 125 Abs 5 | stimmt |
| `teilnahmepflicht127` | § 127 Abs 1 | stimmt |
| `fehlen127` | § 127 Abs 2 | Abweichung (1) |
| `ausgeschlossen127`, `anzeigepflicht127` | § 127 Abs 3, 4 | stimmt |
| `sitz128`, `kammerGroesse128` | § 128 Abs 2, 3 | stimmt |
| `imAmt129` | § 129 Abs 1 bis 3 | Amtsdauer fehlt (9) |
| `bisKandidatenMitglied129` | Abs 3 S 2 | stimmt; `none` (14) |
| `naehe129`, `anzeigeEmpfaenger129` | Abs 4, 5 | stimmt |
| `waehlbar130`, `entsendet130`, `amtErlischt130`, `amtWieder130` | § 130 | stimmt |
| `ablehnungZulaessig132`, `entscheidetWichtigkeit132` | § 132 | stimmt |
| `vertreter133`, `neuerPraesident133`, `ergaenzungswahl133` | § 133 Abs 1 bis 3 | stimmt |
| `ergaenzungJetzt133` | § 133 Abs 4 | Abweichung (8) |
| `schriftlichZulaessig125b`, `schriftlichAngenommen125b` | § 125b Abs 1 | stimmt |
| `kammerStattKollegium125b` | § 125b Abs 2 | Abweichung (2) |
| `einberufenRechtzeitig126`, `versammlungBeschlussfaehig126`, `versammlungAngenommen126`, `praesidentAbberufen126` | § 126 Abs 3, 4 | stimmt |
| `kandidatStimmberechtigt126` | § 126 Abs 5, 6 | Abweichung (6) |
| `entscheidetStimmrecht126`, `vorsitz126` | Abs 5 S 3, Abs 6 S 2 | stimmt |
| `kammerBeschlussfaehig135` | § 135 Abs 2 | Lesart (7) |
| `kammerAngenommen135`, `vertretungZulaessig135`, `videoZulaessig135` | § 135 Abs 3, 4a | stimmt |
| `kammerSchriftlich135` | § 135 Abs 5 | Mehrheit stimmt; ohne Anordnung uneinheitlich (Frage 6) |
| `faehigDisziplin136`, `kandidatenmitglieder136` | § 136 | stimmt |
| `praesidentAllein137` | § 137 Abs 1, 2 | Abweichung (16) |
| `berichtspflicht137`, `delegation137`, `einwilligungEntbehrlich137` | § 137 | stimmt |
| `erstwahl131` | § 131 Abs 1, 3 | Abweichung (3) |
| `stimmzettelZaehlt131`, `inEngereWahl131`, `engereWahlStimme131` | § 131 Abs 1, 4, 5 | stimmt |
| `engereWahlGroesse131` | § 131 Abs 4 S 1 | Abweichung (11) |
| `briefwahlAngekuendigt131` | § 131 Abs 2 | stimmt |
| `ausschliesslichBriefwahl131a`, `unterlagenRechtzeitig131a`, `rueckbriefRechtzeitig131a`, `stimmabgabeNichtig131a` | § 131a | stimmt (15, 21) |
| `vermittelt134`, `exekutionstitel134` | § 134 Abs 2, § 140a Abs 2 Z 6 | stimmt |
| `eintragbar134a` | § 134a Abs 1 | stimmt |
| `meldetag134a` | § 134a Abs 3 | Abweichung (12) |
| `ausschluss139` | § 139 Abs 1 | (17) |
| `aufloesung139`, `neuwahlRechtzeitig139` | § 139 Abs 2, 3 | stimmt (15) |
| `aufhebbar140a`, `zentralbehoerde140a` | § 140a | stimmt |
| `schuldetNachAusscheiden125a`, `prozentsatzPflicht125a`, `zinssatzBp125a`, `zinsenLaufen125a`, `fehlendeAngaben125a` | § 125a | stimmt |
| `weg138` | §§ 138, 117a Abs 4, 118a Abs 3 | stimmt |
| `dritteZulaessig140b`, `rechteNachNO140b` | § 140b | stimmt |
| `meldepflicht140c`, `meldedaten140c`, `uebermittlung140c` | § 140c | stimmt |
| `angaben140d`, `auskunftTreugeber140d` | § 140d | stimmt |
| `speichernAufAntrag140e`, `zugriff140e`, `aenderungBerechtigter140e` | § 140e | stimmt (17) |

## Rechtsprechung: Einordnung

| Entscheidung (Gericht, Zahl) | Passt? |
|---|---|
| RS0131246, OGH Dg31/16 | ja |
| RS0105750, OGH NO14/53 | ja (frühere Fassung, so bezeichnet) |
| RS0105748, OGH NO14/53 | ja (nicht angewandt; im Einklang mit ‚kann‘) |
| RS0105746, OGH NO1/59 | nein als ‚betrifft die Eintragung‘: Anrechnung von Studien 1938 bis 1945; unschädlich |
| RS0105749, OGH NO20/49 | nur lose: Rechtsmittel an den OGH; unschädlich |
| RS0070846, OGH Ds1/74 | Zuordnung ja, Zitat nein (20): vollständig »… annähernd so schwer wiegt, wie eine strafgerichtliche Verurteilung im Sinne des § 118 a Abs 1 lit f NO oder ein Sachverhalt, der das Dienstgericht zu einem Beschluß im Sinne der §§ 118 a Abs 1 lit h, 169 Abs 2, 170 a NO veranlassen müßte.« |
| RS0019386, OGH 6 Ob 593/87 | ja |
| RS0105747, OGH NO31/51 | ja (nicht angewandt) |
| RS0029470, OGH 7 Ob 1648/93 | ja |
| RS0127715, OGH 4 Ob 157/11h | ja |
| RS0070841, OGH Ds3/66 | ja (nicht angewandt) |
| RS0133167, OGH 3 Ob 12/20s | ja (nicht angewandt) |
| OGH 4 Ob 229/23i | Aussage zur Nichtrückwirkung ja, Folgerung nein (18) |
| OGH 6 Ob 147/24x | ja |
| VwGH 2013/01/0168 (.X01, .X02) | ja, Zitate stimmen |

## Werkzeuge

- `tools/stellen.py --streng` (elf Module): 129/129 Absätze, 333/333 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
- `tools/hinweise.py`: 0 Fehler, 0 Hinweise; 9 Rechtssatz-Zitate geprüft, 3 nicht prüfbar.
- `verify/zitate_gate.py`: keine Meldung zu den neuen Dateien (Gesamtbestand unter dem gespeicherten Stand).
- `verify/kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets.
- Suche nach doppelten Sätzen und Namen der Spannungen: keine Ausgabe.
- Mutation: nicht gelaufen. Laut Paketbericht 1266 Mutanten, 1033 gültig, 1022 getötet, 11 überlebt (als gleichwertig bezeichnet), `anzeigepflicht127` ohne gültigen Mutanten; hier nicht nachgeprüft.

## Satz für Satz

Gelesen wurden alle elf Module, die neuen Fragen, die Modulliste, die Importe und der Paketbericht; verglichen die Paragraphen §§ 117a bis 140e. Ergebnis je Funktion in der Tabelle ‚Wortvergleich‘. Ohne Befund: §§ 118, 118a, 121, 121b, 122, 124, 128, 130, 132, 136, 138, 140 bis 140e, 125a.

## Eigene Mutanten

Keine (laut Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate.
- Nicht erneut gelesen: VwGH 99/10/0024, 90/18/0047, 98/10/0238, 0457/67; OGH 2 Ob 145/19s; RFE0000182; RS0070851, RS0070857, RS0070865, RS0070885.
- Frühere Fassungen (insbesondere § 117a Abs 3 vor August 2024), EuGH und RL 2000/78/EG, Verweisregel im TKG 2021, § 68 ASVG.
- Kein vertiefter Vergleich mit NTG, RATG, RAO und den Partnerschaftsmodulen.

## Befunde in je einer Zeile

1. K1 § 127 Abs 2: Ordnungsstrafe trotz Entschuldigung.
2. K1 § 125b Abs 2: Informationspflicht ohne Kammerbeschluss.
3. K1 § 131: engere Wahl für jede Person ohne Mehrheit.
4. K1 § 117a Abs 3: soziale Eignung vor 2024 als ‚kein Grund‘.
5. K1 § 119: ungeeigneter Notar ‚zulässig‘.
6. K2 § 126 Abs 5, 6: ungerade Notarzahl; teilnehmend und abstimmend vermengt.
7. K2 § 135 Abs 2: Rundungslesart nicht gekennzeichnet.
8. K2 § 133 Abs 4: freier Tag übergangen.
9. K2 § 129: Amtsdauer nicht gerechnet.
10. K2 § 120 Abs 2 S 1: Anzeigepflicht fehlt.
11. K2 § 131 Abs 4: Größe der engeren Wahl bei vergebenen Sitzen.
12. K2 § 134a Abs 3: 29. Februar.
13. K2 Frage Rechnung: Gerichtskommissär fehlt.
14. K2 `none` doppelt belegt.
15. K3 `@key` ohne Rechnung.
16. K3 § 137: ‚laufend‘ und Ermächtigung fehlen.
17. K3 Funktionen mit irreführendem oder leerem Gehalt.
18. K4 § 123: Begründung für 2010, § 121 Abs 2.
19. K4 § 118a: ‚Umstände‘ statt Stichtag.
20. K4 RS0070846 abgeschnitten.
21. K4 Lesarten ungekennzeichnet.

**Urteil: ‚nach kleinem Fix‘.**

## Erledigung

Jeden Befund am Normtext geprüft (§ 117a in der Fassung `NOR40180961`, OGH 4 Ob 229/23i und 6 Ob 147/24x im Volltext, RS0070846 aus dem Zwischenspeicher). Keiner trug nicht.

| Nr | Erledigung |
|---|---|
| 1 | `fehlen127` gibt `Fehlen127`: Strafe nur bei `nein`, bei `offen` `offen`; keine Pflicht und entschuldigt eigene Ergebnisse. |
| 2 | `kammerStattKollegium125b` hat den Eingang ‚Kammerbeschluss angeordnet‘; Pflichten nur dann, bei `offen` als bedingt. |
| 3 | `erstwahl131` rechnet Rang, vergebene Mandate, doppelte Zahl der offenen Mandate, Gleichstand (Los); Tests mit 1 und 2 Mandaten, auch mehr Mehrheiten als Mandate. Neuer Eingang `mitMehrheit`, Ausgang für unmögliche Angaben. |
| 4 | Vor dem 1. August 2024 ist die soziale Eignung `offen` statt ohne Wirkung; Vorfassung in `stand/` (`historisch`). |
| 5 | `eignung119`: ungeeignet ist `ausgeschlossen`, auch beim Notar; ungeklärt beim Notar `offen`. |
| 6 | Deckel abgerundet (fünf Notare: höchstens zwei Kandidaten); abstimmende und teilnehmende Notare getrennt. |
| 7 | `kammerBeschlussfaehig135` gibt `Wertung`: nur was beide Rundungslesarten gleich sehen. |
| 8 | `ergaenzungJetzt133` rechnet wie `amtWieder130` (Ostermontag: `offen`). |
| 9 | `amtsdauerEnde129` rechnet das Ende (Beginn als Eingabe, Lesart); Wahlorgan und geheime Wahl ohne Rechtsfolge, nicht gerechnet. |
| 10 | `anzeigen120` gibt Anzeigende, Inhalt, unverzüglich, schriftlich und drei Empfänger. |
| 11 | `engereWahlGroesse131`: `2 * (sitze - gewaehlt)`, als Lesart gekennzeichnet. |
| 12 | `meldetag134a`: bei 29. Februar in Nichtschaltjahren 28. Februar und 1. März `offen`. |
| 13 | `frage_notar_rechnung` trennt Gerichtskommissär (Beschluss, Rekurs, § 46 Abs 1 AußStrG) von der Vermittlung. Dass die Vierzehntagefrist auf den Gebührenbeschluss passt, ist eine Einordnung (‚in der Regel‘); das GKTG selbst nennt keine Frist. |
| 14 | `none` nur noch für Stichtage: `fortfuehrung121a`, `fehlen127`, `bisKandidatenMitglied129`, `delegation137`, `pflichtenVorAntritt122`, `einberufenRechtzeitig126`, `sitz128` und `urkundeWirksam118` haben eigene Ergebnisse. |
| 15 | Schlüssel entfernt bzw. als nicht modelliert mit Grund (§ 117a Abs 3 Satz 2, Abs 4 Satz 1, § 123 Abs 1 Satz 2, § 139 Abs 3 Satz 1); § 129 und § 131a Abs 2 Satz 1, 2 an rechnende Funktionen verschoben. |
| 16 | `praesidentAllein137`: ‚laufend‘ als Merkmal (zwei Lesarten), Ermächtigung nach dem Schlussteil. |
| 17 | `ausschlussMitErkenntnis139`, `abs5StehtNichtEntgegen123` umbenannt, Doc-Texte nach dem Geprüften (`speichernAufAntrag140e`, `kandidatenmitglieder136`). |
| 18 | Begründung für 2010 ist die gelesene Fassung; Inkrafttreten 2008 und Rz 23 eingeordnet. |
| 19 | ‚für Stichtage ab‘. |
| 20 | RS0070846 vollständig zitiert. |
| 21 | Drei Lesarten gekennzeichnet (lit a, ‚übermitteln‘, fünf Monate). |

Zusatzfragen: `kammerSchriftlich135` ohne Anordnung `nein`; `frage_testament_register` nennt die eigene Auskunft; § 1022 ABGB als Lesart eingeordnet; die gelesenen §§ 212 bis 217 TKG 2021 ordnen keine Umdeutung des Verweises auf § 107 TKG an (§ 174 TKG 2021 ist der Sache nach Nachfolger).

**Offen:** Paket 4 ist eingemischt und baut, aber noch mit keinem Modul von Paket 5 verknüpft (`NO.Notariatskandidaten`, `NO.NotarTreuhand`, `NO.Aktenverwahrung`). Gate und Vollbau nicht gelaufen.

**Mutation** der geänderten Definitionen (`-j 1`): zwei Testlücken geschlossen (unmögliche Angaben in `erstwahl131`, Deckel bei fünf Notaren). Übrige Überlebende gleichwertig: vertauschte Argumente von `und` und `oder`, `lt` gegen `le` bzw. Monat 13 oder Tag 32 beim Jahresende, `drittelAuf` als strenge Schwelle unter der knappen, `giltAlsKandidat119` statt `anzeigePflicht120` (dieselbe Formel), `<` gegen `≤` bei gleich vielen Mehrheiten und Mandaten.
