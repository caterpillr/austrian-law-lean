# Review EPG, Paket 1 (§§ 1, 3, 10, 18, 26 bis 33, 35, 36, 39 bis 41, 44, 46, 47), Zweig epg-1, Commit 5c356d528

Nur gelesen: nichts gebaut, keine Mutation, kein Gate, im Worktree nichts geändert.

**Urteil: nach kleinem Fix.** Die Rechenregeln entsprechen dem Text. Falsch sind zwei Sätze der Wohnungsfrage und zwei Sätze in Modulköpfen.

Zahl je Klasse: 1: 4, 2: 4, 3: 2, 4: 7.

## Befunde

1. **Klasse 1, § 33 Abs 2 (`p33/abs2`), Fragen/EingetragenePartnerschaft.lean:103.** Die Frage sagt, bei Eigentumswohnung oder Haus „eines Partners oder beider“ könne das Gericht etwa eine Miete für den anderen anordnen. Für gemeinsames Wohnungseigentum kann es nach § 33 Abs 2 „nur die Übertragung des Anteils“ anordnen. Richtig: diesen Fall eigens nennen (keine Miete, nur Anteilsübertragung). `zulaessigWohnung` (GerichtlicheAnordnungen.lean:109) kennt das gemeinsame Wohnungseigentum nicht und antwortet auch dort `.schuldrechtlich` mit ja: Eingabe ergänzen oder im Doc-Text auf `beiGemeinsamemWE` als vorrangig verweisen.
2. **Klasse 1, § 43 Abs 1 Z 10 EPG mit § 12 MRG, Fragen/EingetragenePartnerschaft.lean:107.** „Im Geltungsbereich des Mietrechtsgesetzes“ ist zu weit: In der Teilanwendung (§ 1 Abs 4 MRG, etwa Neubau nach 1953 ohne öffentliche Mittel, Wohnungseigentum in Gebäuden nach 1945) gilt § 12 nicht, in den Ausnahmen des § 1 Abs 2 (etwa Haus mit höchstens zwei Wohnungen) gilt das MRG gar nicht. Richtig: ‚nur im Vollanwendungsbereich des MRG‘. ‚in der Regel seit zwei Jahren‘ sollte die Fälle nennen (gemeinsam bezogen; sinngemäß seit Begründung der Partnerschaft, § 12 Abs 1 Satz 2); anzeigen müssen nach Abs 2 beide.
3. **Klasse 1, §§ 38, 41 Abs 1, Kredithaftung.lean:49.** „Ein rechtzeitig gestellter Antrag hält auch den Aufteilungsanspruch.“ Das steht weder in § 38 noch in § 41, und kein Rechtssatz belegt es. `epgFristWieAnspruch` setzt „geltend gemacht“ für den Aufteilungsanspruch als Eingabe `true` und zeigt nur, dass beide Fristen am selben Tag enden. Richtig: Satz streichen; der Kreditantrag ersetzt die Geltendmachung des Aufteilungsanspruchs nicht erkennbar.
4. **Klasse 1, § 18 Abs 1 und 4, SchuldausspruchAndereGruende.lean (Befund „Abs 4“, um Zeile 50).** „Anders als bei Abs 1 bis 3 braucht es keinen Antrag.“ Auch Abs 1 braucht keinen; der nächste Punkt des Kopfs sagt es selbst richtig. Richtig: ‚Anders als bei Abs 2 und 3‘.
5. **Klasse 2, § 30 Satz 2 mit § 40 Abs 1, GerichtlicheAnordnungen.lean:109.** `ausschlussVereinbart` sagt nicht, dass die Vereinbarung wirksam sein muss; im Voraus geschlossen braucht eine Regelung über die Wohnung den Notariatsakt. Richtig: Doc-Text ‚wirksam vereinbart (Form: § 40)‘ und dasselbe in der Frage, falls der Ausschluss dort erwähnt wird.
6. **Klasse 2, § 40 Abs 5 mit § 15 Abs 5, Vereinbarungen.lean:75.** `formGewahrt` („Ist die Vereinbarung der Form nach wirksam?“) gibt für eine mündliche Vereinbarung im Verfahren ja. Abs 5 schaltet nur § 40 Abs 1 bis 4 ab; § 15 Abs 5 Satz 2 verlangt bei einvernehmlicher Auflösung „eine schriftliche Vereinbarung“ oder den Abschluss vor Gericht. Richtig: Frage und Doc auf ‚steht § 40 Abs 1 entgegen?‘ einschränken und § 15 Abs 5 nennen. (`EheG.AufteilungVertraege.formWirksam` ist gleich gebaut.)
7. **Klasse 2, § 31 Abs 2 Satz 2 (`p31/abs2/satz2`), GerichtlicheAnordnungen.lean:137.** Dass das Wohnrecht nicht übergehen und nicht übertragen werden kann, steht nur im Doc-Text; gerechnet wird nur die Dauer. Richtig: als eigene Regel führen oder als nicht modelliert ausweisen.
8. **Klasse 2 (gering), § 36 Satz 2, GerichtlicheAnordnungen.lean:148.** Die Begründung ‚Ermessen ohne prüfbare Voraussetzung‘ trägt für Satz 2 nur halb: Sind Aufwendungen verbunden, „so hat das Gericht“ zu entscheiden. Richtig: Begründung anpassen (§ 93 EheG ist ebenfalls nicht gerechnet).
9. **Klasse 3, SchuldausspruchAndereGruende.lean:113.** `epgSchuldWieEheg` und sein Doc-Text behaupten Gleichheit mit § 61 EheG, die Aussage nennt aber keine EheG-Funktion. Richtig: Gleichheit allgemein beweisen oder Namen und Doc-Text auf Beispiele zurücknehmen.
10. **Klasse 3, Vereinbarungen.lean:104.** Die erste Hälfte von `epgKindZaehltNicht` setzt alles auf nein und zeigt nichts über den Bedarf eines Kindes (die Funktion hat dafür keine Eingabe). Richtig: nur als Signaturbefund beschreiben oder den Vergleich mit gleichen Partner-Eingaben in beiden Funktionen führen.
11. **Klasse 4, § 30, Fragen/EingetragenePartnerschaft.lean:105 und GerichtlicheAnordnungen.lean:52.** „keine Befugnis des Gerichts“ ist für eine ungeklärte Frage zu bestimmt, und die Wortlautfrage nennt die Gegengründe nicht (Zusatzfrage 3). Richtig: ‚Das EPG sieht sie nicht vor; ob ein Gericht § 87 Abs 2 EheG entsprechend anwendet, ist nicht entschieden.‘ Der Absatz hat außerdem kaputte Zeilenumbrüche („Im / Geltungsbereich / des“).
12. **Klasse 4, § 18 Abs 2, SchuldausspruchAndereGruende.lean:38.** „ohne festgestellten Missbrauch bleibt das Ergebnis offen“ ist falsch: Mit ‚kein Missbrauch‘ ergibt sich ja. Richtig: ‚solange offen ist, ob der Antrag missbräuchlich ist‘.
13. **Klasse 4, § 39, Aufteilungsanspruch.lean:29.** „Ein noch nicht geltend gemachter Teil geht nicht über.“ Ein durch Vertrag oder Vergleich anerkannter Teil geht über. Richtig: ‚weder anerkannter noch gerichtlich geltend gemachter Teil‘.
14. **Klasse 4, § 18 Abs 4, SchuldausspruchAndereGruende.lean:49.** „spricht in Z 1 von der Partnerschaftsfähigkeit ohne die Einwilligung des gesetzlichen Vertreters“ liest sich verkehrt. Richtig: ‚nennt in Z 1 die Partnerschaftsfähigkeit und die fehlende Einwilligung des gesetzlichen Vertreters nicht mehr‘.
15. **Klasse 4, § 41 Abs 1 und 2, Kredithaftung.lean:81 und :93.** Es fehlen die Bedingung aus RS0119988 (»wenn die Verbindlichkeit Gegenstand der Aufteilungsentscheidung ist«), bei § 1356 ABGB „und der Gläubiger keiner Nachlässigkeit zu beschuldigen ist“ (unbekannter Aufenthalt) und der Hinweis, dass Z 2 und Z 3 entfallen, wenn es keine solche Liegenschaft oder Sicherheit gibt (im Doc steht ‚entbehrlich‘ nur für das Ausland).
16. **Klasse 4, § 41 Abs 1, Fragen/EingetragenePartnerschaft.lean:122.** „das Gericht oder Sie beide geregelt haben“: Es zählt nur eine Vereinbarung nach § 40 Abs 5 oder § 15 Abs 5, also im Zusammenhang mit der Auflösung, nicht eine im Voraus geschlossene. Richtig: so sagen.
17. **Klasse 4, § 1, Geltung.lean:47.** Der Kopf sagt nicht, warum die Worte seit 2019 fehlen: Aufhebung durch den VfGH (4. 12. 2017, G 258-259/2017; hier nur an den Metadaten des RIS-Treffers geprüft, Kundmachung nicht gelesen). Richtig: nennen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `imGeltungsbereich` | §§ 1, 45 Abs 1 | stimmt (Grenztage 2009/2010, 2018/2019); Befund 17 |
| `klagbarNachVersprechen` | § 3 | stimmt |
| `vertritt` | § 10 Satz 1, 2 | stimmt; Lesart zu den Einkünften ausgewiesen |
| `beideHaften` | § 10 Satz 3 | stimmt in der Lesart, dass Satz 3 die Vertretungsmacht nach Satz 1 und 2 voraussetzt (wie § 96 ABGB im Modell) |
| `ausspruchAbs1` | § 18 Abs 1 | stimmt |
| `ausspruchAbs2` | § 18 Abs 2 | stimmt; Missbrauch als übertragene Voraussetzung ausgewiesen; Befund 12 |
| `ausspruchAbs3` | § 18 Abs 3 | stimmt |
| `schuldigNachAbs4` | § 18 Abs 4 | stimmt (Z 1 bis 4 Kenntnis, Z 5, 6 Verübung oder Wissen) |
| `schuldBeruecksichtigen` | § 18 Abs 5 | stimmt |
| `alsBeitragZuWerten` | § 26 Abs 2 | stimmt; Kinderbetreuung offen |
| `mitwirkungZuWerten` | § 26 Abs 2 | stimmt |
| `schuldZuBedenken` | § 26 Abs 1 Satz 2, 2. Halbsatz | stimmt |
| `gerichtEntscheidet` | § 28 | stimmt; „Soweit“ (teilweise Einigung) ist im Bool nicht darstellbar |
| `zulaessig` | §§ 29 Abs 1, 33 Abs 1 | stimmt; Anwartschaft auf Wohnungseigentum über RS0057900 |
| `beiDrittemEigentum` | § 29 Abs 2 | stimmt |
| `beiGemeinsamemWE` | § 33 Abs 2 | stimmt |
| `zulaessigWohnung` | §§ 30, 33 | Satz 1 und 2 stimmen; Befunde 1 und 5 |
| `zustimmungNoetig` | § 31 Abs 1 | stimmt (Dienstbezug und eine der drei Ziffern) |
| `entgeltFestsetzen` | § 31 Abs 2 Satz 1 | stimmt |
| `wohnrechtBesteht` | § 31 Abs 2 Satz 2 | Dauer stimmt; Befund 7 |
| `erlaubtErsparnisse` | § 32 | stimmt |
| `innenverhaeltnisBestimmbar` | § 35 | stimmt |
| `uebertragbarerBetrag` | § 39 | stimmt für alle drei Handlungen; Befund 13 |
| `formGewahrt` | § 40 Abs 1, 5 | Abs 1 stimmt; Befund 6 |
| `abweichen` | § 40 Abs 2, 3, 5 | stimmt |
| `ausspruch` | § 41 Abs 1 Satz 1 | stimmt |
| `antragRechtzeitig` | § 41 Abs 1 Satz 2 | stimmt; Befund 15 |
| `buergeBelangbar` | § 41 Abs 2 | stimmt; „angemessene Frist“ steckt in der Eingabe; Befund 15 |
| `einwendungGesperrt` | § 41 Abs 3 | stimmt |
| `belehrungspflichtig` | § 43 Abs 1 Z 9, § 25a KSchG | stimmt |

## Zusatzfragen

**1. Übergangsrecht.** Laut RIS-Fassungsliste gilt jede Bestimmung des Pakets seit 1. 1. 2010 unverändert, außer § 1 (bis 31. 12. 2018 `NOR40112702`, ab 1. 1. 2019 `NOR40199480`). § 45 enthält Inkrafttreten 1. 1. 2010 (Abs 1) und keine Übergangsregel, die das Paket berührt. Die Grenztage sind bei §§ 1, 18 Abs 2, 30, 40, 41 geprüft. Vereinbarungen vor 2010: `none`, das ist vertretbar (es gab noch keine eingetragenen Partner; ob eine vorweg geschlossene Abrede später zählt, sagt das Gesetz nicht). Die übrigen Funktionen haben keinen Stichtag; der Bericht behauptet das auch nicht für sie.

**2. Anschluss ans EheG.** Selbst verglichen: § 26/§ 83 (ohne Kindeswohl, Pflege und Erziehung), §§ 27 bis 29/§§ 84 bis 86 (gleich), § 30/§ 87 (kein Abs 2), § 31/§ 88 (nur die Formel zur neuen Bindung anders, gleiche Wirkung), §§ 32, 33, 35, 36/§§ 89, 90, 92, 93 (gleich), § 39/§ 96 (gleich), § 40/§ 97 (Abs 3 ohne Kind, Abs 5 ohne Aufhebung), § 41/§ 98 (gleich), § 18/§ 61 (nur Verweise), § 10/§ 96 ABGB (gleiche Merkmale). § 60 EheG hat sein Gegenstück in § 17, der nicht im Paket ist. Alle Abweichungen der Paketnormen sind erkannt und gerechnet; eine EheG-Regel, die im EPG nicht steht, wird nicht als Gesetzestext übertragen. Übertragene Rechtssätze (RS0009520, RS0057233, RS0057900, 1 Ob 95/24p, RS0119988) sind als zum Eherecht ergangen gekennzeichnet. Nicht erkannt, aber in einem vorhandenen Modul: § 38 EPG nennt anders als § 95 EheG die Nichtigerklärung nicht (siehe Zusatzfrage 16).

**3. Mietwohnung.** Am Text: Weder § 30 noch § 29, § 32 oder § 43 gibt einen Eintritt ohne Rücksicht auf Vertrag oder Satzung. § 29 Abs 1 erlaubt, sonstige Rechte an unbeweglichen Sachen zu übertragen; § 29 Abs 2 verlangt dann die Zustimmung des Eigentümers. § 32 betrifft ein Benützungsrecht bei den Ersparnissen. § 43 nennt §§ 12, 14, 46 MRG, nicht § 87 EheG. Die Aussage ‚kein Gegenstück‘ stimmt also.
Materialien (ErläutRV 485 BlgNR XXIV. GP, selbst gelesen): Zu § 30 nennen sie ‚Die dem § 87 Abs. 1 EheG entsprechende Bestimmung‘, zu Abs 2 sagen sie nichts; im Allgemeinen Teil soll die Aufteilung ‚nach dem Vorbild der eherechtlichen Bestimmungen geregelt werden‘. Eine Absicht, den Eintritt auszuschließen, ist nirgends erklärt.
Für eine planwidrige Lücke spricht außerdem: § 31 (auch Abs 2, Zuspruch an den Nicht-Dienstnehmer) folgt § 88 EheG, der an § 87 anschließt, und der nach § 43 sinngemäß geltende § 12 Abs 1 Satz 3 MRG setzt für Eheleute gerade den Eintritt nach §§ 87 und 88 EheG voraus. Dagegen: Die Erläuterungen nennen ausdrücklich nur Abs 1, und der Text ist klar aufgebaut. Rechtsprechung zu Absicht, Lücke oder Analogie habe ich nicht gefunden (Suchen ohne einschlägigen Treffer).
Vorschlag: **keine Fehlerseite** (kein Fehler im Text belegbar) und **keine Spannung mit Art** (kein Rechtssatz, Materialien gehen mit keiner Rechtsprechung auseinander). Befund behalten, im Abschnitt „Spannungen“ als Wortlautfrage ohne eigenen Rechtssatz mit beiden Seiten führen; `none` im Code ist richtig. Der Rat zu § 12 MRG trägt nur eingeschränkt (Befund 2): § 12 gilt für Partner sinngemäß (§ 43 Abs 1 Z 10), aber nur für den Hauptmieter, der die Wohnung verlässt, mit den Wohnzeiten des § 12 Abs 1 und nur in der Vollanwendung.

**4. § 3.** ‚ausgeschlossen‘ ist vertretbar: Der Text sperrt jede Klage „Aus dem Versprechen“ ohne den Vorbehalt des § 46 ABGB, und die Erläuterungen erstrecken das auf andere Ansprüche. Die Funktion sagt nichts über Ansprüche aus anderem Grund (`none`). Ein Rücktritt wird nicht gerechnet und muss es nicht.

**5. § 10.** Vier Voraussetzungen und die Ablehnung stimmen. Satz 3 ist als eigene Haftung geführt, hängt aber an der Vertretungsmacht; das entspricht dem Zusammenhang („vertretend auftritt“). RS0009520 ist richtig zitiert (OGH 5 Ob 535/81).

**6. § 18.** Antrag und Amtswegigkeit stimmen im Code (Abs 1, 4 ohne; Abs 2, 3 mit), im Kopf nicht (Befund 4). Abs 2 Satz 2 Billigkeit stimmt. Abs 4: Alte Fassung des § 14 Abs 1 (`NOR40112715`) und neue haben dieselben sechs Ziffern mit denselben Gründen; nur Z 1 ist neu gefasst. Abs 5 stimmt.

**7. §§ 26 bis 36.** § 26 Abs 1 Satz 1 und § 27 sind zu Recht nicht modelliert. ‚kann‘ und ‚darf nur‘ sind richtig getrennt (`ja` heißt zulässig). Dienstwohnung: drei Fälle richtig, Ende mit dem Tag der neuen Bindung. Ausschluss nur bei Wohnung nach § 25 Abs 2 richtig (Befund 5 zur Form). Letztes Mittel richtig; Wohnungseigentum Befund 1. § 36: `EheG.AufteilungDurchfuehrung` rechnet § 93 ebenfalls nicht (dort als nicht modelliert geführt), also gleich behandelt.

**8. § 39.** Vererben, Übertragen und Verpfänden haben dieselbe Bedingung; ein Betrag genügt. Der überlebende Mutant (Argumente vertauscht) ist gleichwertig.

**9. § 40.** Form je Gegenstand richtig (Ersparnisse, Wohnung: Notariatsakt; übriges Gebrauchsvermögen: Schriftform). Drei Maßstäbe richtig. Abs 4 wird auch im EheG nicht gerechnet. Abs 5: Befund 6.

**10. § 41.** Frist des § 38, Ausfallsbürgschaft, die drei Schritte, die Auslandsausnahme (als Eingabe ‚entbehrlich‘), Streitverkündung und Einwendungen stimmen; § 1356 ABGB (`NOR40120166`) siehe Befund 15.

**11. Fragen.** Kredit: Kern richtig und verständlich (Befund 16). Wohnung: Befunde 1, 2, 11; die Antwort ist für Alltagssprache lang. Kein Widerspruch zu `Fragen/Eherecht` (dort Eintritt nach § 87 Abs 2 EheG, hier ausdrücklich nicht) und zu den bisherigen EPG-Fragen.

**12. Nicht modelliert und Rechtsprechung.** Begründungen tragen, außer Befund 8. `beiGemeinsamemWE`, `erlaubtErsparnisse`, `innenverhaeltnisBestimmbar` sind reine Aufzählungsabfragen, geben aber nicht bloß ihre Eingabe zurück. Nachgesucht (Justiz im Volltext, VfGH, LVwG): nichts, was ein Ergebnis ändert. Gelesen: OGH 10 ObS 46/15k (§ 18 Abs 3 nur bei den Unterhaltsfolgen), OGH 6 Ob 80/21i (§ 41 nur im Lehrzitat), OLG Wien 132 Bs 117/18b (Akteneinsicht im Strafvollzug), OGH 1 Ob 95/24p (Ausgleichszahlung bei Errungenschaftswohnung, zum EheG), OGH 4 Ob 173/25g (Verschuldensauflösung, nicht Paketstoff; nur Anfang gelesen). VwGH wurde nicht abgefragt.

**13. Ergebnistypen.** `none`, `.offen` und `nein` sind sauber getrennt. `false` in §§ 32 und 35 heißt laut Doc-Text ‚diese Bestimmung nennt es nicht‘. In `ausspruchAbs2` ergibt ‚nicht lediglich Abs 2‘ `nein`: ein Umkehrschluss, wie im EheG-Modul, und dort wie hier im Sinn ‚kein Ausspruch nach diesem Absatz‘. Bool statt Teilmenge bei § 28 („Soweit“). Keine toten Parameter gefunden; keine Stichtage vor 2000, die erreichbar sind.

**14. `@key`.** Gerechnet, mit Ausnahme der zweiten Hälfte von `p31/abs2/satz2` (Befund 7). `p26/abs1/satz2` rechnet nur die Schulden, das Gewicht der Beiträge ist als Wertung ausgewiesen. `p41/abs2/s1` kommt nur als Eingabewert ‚entbehrlich‘ vor.

**15. Rechtsprechung.**

| Nummer (gelesen) | Einordnung | passt |
|---|---|---|
| RS0009520, OGH 5 Ob 535/81 | nicht nennenswerte Einkünfte, Lesart zu § 10 | ja |
| RS0057233, OGH 5 Ob 106/71 u. a. | Rechtsmissbrauch des Antrags, Lesart zu § 18 Abs 2 | ja (Zitat gekürzt, die Maßstäbe fehlen) |
| RS0057900, OGH 5 Ob 516/81 | Anwartschaft wie Wohnungseigentum, § 33 Abs 1 | ja (dort selbst Analogie) |
| RS0119988, OGH 5 Ob 63/05h u. a. | Antrag nach Fristablauf offen | ja, Bedingung ausgelassen (Befund 15) |
| RS0135265 und OGH 1 Ob 95/24p | Zuordnung der Wohnung nie, Ausgleichszahlung bei Errungenschaft | ja |
| OGH 10 ObS 46/15k | § 18 Abs 3 nur Unterhaltsfolgen | ja |
| OGH 6 Ob 80/21i | Lehrzitat zu § 41 | ja |
| OLG Wien 132 Bs 117/18b | nicht einschlägig | ja |

**16. Widersprüche und Bestand.** Keine geänderten veröffentlichten Ergebnisse gegenüber `main` (an bestehenden Modulen nur Kommentare, dazu zwei neue Fragen). Kein Widerspruch zu ABGB, AußStrG, KSchG gefunden. Offene Punkte im Bestand, nur genannt: § 38 EPG knüpft die Frist nur an die „Auflösung“, obwohl § 24 auch bei Nichtigerklärung aufteilt (§ 95 EheG nennt sie); `EPG.Aufteilung` weist darauf nicht hin, und `antragRechtzeitig` übernimmt die Lücke. `EheG.AufteilungVertraege.formWirksam` wie Befund 6.

**17. Werkzeuge** siehe unten. Grenztests: vorhanden, wo ein Stichtag gerechnet wird; kein Fall mit behaupteter Hemmung bei `antragRechtzeitig`. Kein Modul hat einen `###`-Spannungseintrag, daher ist keine „Art“ zu prüfen; die Wortlautfragen stehen als fette Einzelabsätze statt in der in AGENTS.md vorgesehenen gemeinsamen Form. Jeder Modulkopf hat verständliche **Befunde** und den Schlusssatz.

## Werkzeuge
* `stellen.py --streng`: 34/34 Absätze, 50/50 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; ein Rechtssatz-Zitat offline nicht prüfbar (RS0009520, im RIS nachgelesen, stimmt).
* `zitate_gate.py`: 1528 Fehlzitate bei Bestand 1581, keine neue Überschreitung gemeldet. `kernlogik.py`: 0 harte Verstöße, keine Überschreitung.
* `doppelte-saetze.py`, `spannung-namen.py`: ohne Ausgabe.
* Mutation: nicht gelaufen (laut Auftrag); die Zahlen im Paketbericht sind nicht nachgeprüft.

## Satz für Satz
§ 1 (17), § 3 in Ordnung, § 10 in Ordnung, § 18 (4, 9, 12, 14), §§ 26 bis 28 in Ordnung, § 29 in Ordnung, § 30 (1, 2, 5, 11), § 31 (7), § 32 in Ordnung, § 33 (1), § 35 in Ordnung, § 36 (8), § 39 (13), § 40 (6, 10), § 41 (3, 15, 16), §§ 44, 46, 47 in Ordnung.

## Eigene Mutanten
Keine (laut Auftrag).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
Bau, Gate, Mutation, Webseite; die Trefferzahlen zu den Parallelbestimmungen; VwGH; die VfGH-Treffer zur eingetragenen Partnerschaft im Allgemeinen. Die Zahl der RIS-Abrufe für Rechtsprechung und Fassungen lag mit rund 27 knapp über der Vorgabe von 25, mit je 3 Sekunden Pause.

## Je Befund eine Zeile
1. (1) Wohnungsfrage: bei gemeinsamem Wohnungseigentum keine Miete, nur Anteil.
2. (1) Wohnungsfrage: § 12 MRG nur in der Vollanwendung.
3. (1) Kredithaftung: Antrag wahrt nicht den Aufteilungsanspruch.
4. (1) § 18-Kopf: auch Abs 1 ohne Antrag.
5. (2) § 30 Ausschluss: Wirksamkeit und Form fehlen.
6. (2) `formGewahrt` im Verfahren: § 15 Abs 5 Schriftlichkeit.
7. (2) § 31 Abs 2: Unübertragbarkeit nicht gerechnet.
8. (2) § 36 Satz 2: Begründung schwach.
9. (3) `epgSchuldWieEheg` vergleicht nicht.
10. (3) `epgKindZaehltNicht` zeigt nichts zum Kind.
11. (4) Mietwohnung zu bestimmt, Gegengründe und Umbrüche.
12. (4) ‚ohne festgestellten Missbrauch‘ falsch.
13. (4) § 39-Befund lässt Anerkennung weg.
14. (4) § 14 Z 1 missverständlich.
15. (4) § 41: drei Bedingungen im Doc-Text fehlen.
16. (4) Kreditfrage: nur Vereinbarung zur Auflösung.
17. (4) § 1: VfGH-Aufhebung nicht genannt.

**Urteil: nach kleinem Fix.**

## Erledigung

Jeder Befund wurde am Normtext nachgeprüft (RIS: EPG §§ 14, 15, 24, 33, 38, 43, EheG §§ 55a, 95, 97, ABGB § 1356, MRG §§ 1, 12,
Kundmachung BGBl. I Nr. 161/2017, Rechtssätze zu § 90 EheG). Alle 17 tragen; bei Befund 14 ist der vorgeschlagene Ersatztext
selbst schief.

1. `zulaessigWohnung` hat die Eingabe `gemeinsamesWE` und rechnet § 33 Abs 2 über `beiGemeinsamemWE`; § 33 Abs 1 gilt auch für den
   Anteil (Lesart, als Wortlautfrage geführt, `epgWohnungGemeinsamesWE`). Die Frage nennt den Fall.
2. Frage schränkt § 12 MRG auf die volle Geltung ein, nennt die Fälle und die Anzeige durch beide; der Satz rechnet mit
   `MRG.Anwendungsbereich`. Genossenschaftswohnungen (§ 1 Abs 3 MRG) sind nicht eigens angesprochen.
3. Satz gestrichen; Befund und Satzkommentar sagen, dass nur die Fristenden übereinstimmen.
4. ‚Anders als bei Abs 2 und 3‘.
5. Eingabe `ausschlussWirksam`; der Doc-Text nennt die Form nach § 40. Die Frage erwähnt den Ausschluss nicht.
6. `formGewahrt` heißt `abs1StehtNichtEntgegen`; Doc-Text und Kopf nennen § 15 Abs 5. `EheG.AufteilungVertraege.formWirksam` nur im
   Doc-Text (§ 55a Abs 2 EheG), Ergebnisse unverändert.
7. Neu `wohnrechtWeitergebbar` mit `epgWohnrechtNichtWeitergebbar`.
8. Begründung zu § 36 berichtigt.
9. `epgSchuldWieEheg` beweist die Gleichheit mit den drei EheG-Funktionen allgemein (entfaltet die Definitionen); die Beispiele
   heißen `epgSchuldAusspruchBeispiele`.
10. `epgKindZaehltNicht` vergleicht bei gleichen Partner-Eingaben für alle Wertungen und zeigt den Unterschied beim Kindesbedarf.
11. Keine Fehlerseite, keine Spannung mit Art; Wortlautfrage mit beiden Seiten, Frage gekürzt, Umbrüche gerichtet.
12. ‚Solange offen ist, ob der Antrag missbräuchlich ist‘.
13. ‚weder anerkannter noch gerichtlich geltend gemachter Teil‘.
14. Die neue Z 1 nennt die Partnerschaftsfähigkeit sehr wohl (davor Geschäftsfähigkeit); weggefallen ist nur die fehlende
    Einwilligung. So steht es jetzt im Kopf, nicht wie im Vorschlag.
15. Bedingung aus RS0119988, § 1356 ABGB und der Wegfall von Z 2 und Z 3 ergänzt.
16. Frage nennt die Regelung im Zusammenhang mit der Auflösung.
17. Kopf nennt VfGH 4. 12. 2017, G 258-259/2017, Ablauf 31. Dezember 2018, BGBl. I Nr. 161/2017 (Kundmachung gelesen).

Zusatzfrage 16: § 38 nennt die Nichtigerklärung nicht (am Text bestätigt, § 95 EheG nennt sie). Wortlautfrage in `EPG.Aufteilung`
und bei `antragRechtzeitig`; kein Ergebnis geändert, die Nichtigerklärung wird nirgends im Ergebnis behauptet. Die Köpfe der acht
neuen Module haben ein bis zwei Befund-Zeilen, Wortlautfragen als Aufzählung.

Offen: ob § 87 Abs 2 EheG entsprechend gilt; ob § 33 Abs 1 beim Anteil gilt; Frist bei Nichtigerklärung; § 12 MRG bei
gemeinnützigen Bauvereinigungen.

Mutation (`-j 1`, geänderte Definitionen): `GerichtlicheAnordnungen` 31 gültige Mutanten, alle getötet; `Vereinbarungen` 20, alle
getötet. `epgErsparnisse` und `epgSchuldenBestimmbar` haben keinen Mutanten, weil ihre Definitionen nur an das EheG weiterreichen.

## Gate

Volles Gate am 24. Dezember 2026 auf `0a5a7f376`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
