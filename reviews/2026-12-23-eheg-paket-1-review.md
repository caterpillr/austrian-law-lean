# Review: EheG Paket 1 (§ 0, §§ 6 bis 66), Zweig eheg-1 (49ac0cbb gegen e0aea759), 23. Dezember 2026

Nichts gebaut, keine Mutation, kein Gate. Pfade relativ zum Repo.

## Befunde

### Klasse 1: falsches Recht

**1. Fehlende Konsenserklärung wird Nichtigkeitsgrund und heilt** (`10001871/p17/abs1`, `10001871/p21/abs2`; `AustrianLawLean/EheG/Eheschliessungsform.lean:129` und `:174`). `erklaert := false` ergibt `nichtigkeitsgrund`, nach fünf Jahren Zusammenleben `gueltig`.
OGH 29. 10. 1998, 2Ob267/98y (im Volltext gelesen; RS0110985): »Eine Ehe kommt auch dann nicht zustande, wenn eine Konsenserklärung der Verlobten fehlt. Eine solche ist das wesentliche Element der Eheschließung. Fehlt sie, liegt eine Eheschließung nicht vor« und der Vorgang »ist eine Nichtehe.« Auch OGH 25. 4. 2025, 8Ob32/25a stellt auf die nach außen getretene Erklärung ab (RS0056013).
Richtig: fehlende Erklärung ergibt `keineEhe`, mindestens `offen`, nie Heilung. Zu bedenken: RS0055990 (3Ob153/56, nur Rechtssatz) nimmt höchstens eine nichtige Ehe an, wenn der Standesbeamte die Erklärungen für abgegeben hielt und beurkundete; dieser Fall kann eine eigene Eingabe sein. 2Ob267/98y behandelt auch Abwesenheit ohne wirksame Vertretung (Auslandsfall) als Nichtehe; das Modell stuft `persoenlich := false` nach dem Wortlaut des § 21 Abs 1 ein. Die Rechtssätze zu §§ 20 und 24 wurden im Paket nicht abgefragt.

**2. Kenntnis des Dritten ersetzt das Urteil** (`10001871/p32/t1`; `AustrianLawLean/EheG/Nichtigkeitsklage.lean:293`, Satz `ehegDritteGeschuetzt` `:360`). `einwendungGegenDritte none m true = .ja`: Einwendungen aus der Nichtigkeit, obwohl die Ehe nicht für nichtig erklärt ist.
§ 27: „Niemand kann sich auf die Nichtigkeit einer Ehe berufen, solange nicht die Ehe durch gerichtliches Urteil für nichtig erklärt worden ist.“ § 32 beschränkt diese Berufung gegenüber Dritten zusätzlich; die Kenntnis ersetzt nur den Zeitpunkt, nicht das Urteil.
Richtig: `erklaert = none` ergibt auch bei `bekannt` `.nein`; vierte Zeile des Satzes ändern.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

**3. Feststehendes Ergebnis bleibt `offen`** (§§ 29 Abs 2, 39a, 47; `AustrianLawLean/EheG/Klagevertretung.lean:86`). Bei `erforderlich = .offen`, `lehntAb = true`, `erheblichGefaehrdet = .nein` ist das Ergebnis in jedem Fall `niemand`; geliefert wird `offen`. Richtig: diesen Fall vorziehen.

**4. Laufende Unfähigkeit ohne Vertreter nicht darstellbar** (`10001871/p40/abs4`; `AustrianLawLean/EheG/Aufhebung.lean:236`). `ohneVertreterSelbstAb = none` heißt zugleich „kein solcher Fall“ und bietet keinen Wert für „kann noch nicht selbst klagen“. Dann gilt die Jahresfrist, und nach einem Jahr kommt `.nein`, obwohl die Frist nach § 40 Abs 4 nicht geendet hat. Richtig: drei Zustände.

**5. Klage vor dem Wegfall gilt als rechtzeitig** (`10001871/p41/t1`; `AustrianLawLean/EheG/Aufhebung.lean:247`). `inFrist` hat keine untere Schranke; eine Klage vor `wegfall` ergibt `.ja`, obwohl § 41 „innerhalb von sechs Monaten seit dem Wegfall“ sagt und der Ehegatte davor nicht selbst klagen kann. Richtig: Klagetag vor Wegfall ergibt `.nein`.

**6. Verschuldensfähigkeit fehlt** (`10001871/p42/abs2`; `AustrianLawLean/EheG/Aufhebung.lean:259`). Das Modul zitiert selbst RS0119589 (7Ob199/04x, nur Rechtssatz): »für die Zurechenbarkeit eines Verschuldens die eheliche Verschuldensfähigkeit Voraussetzung ist«. `alsSchuldig` hat diese Eingabe nicht und antwortet mit `Bool`. Richtig: Wertung der Verschuldensfähigkeit ergänzen (für §§ 36, 37; die Reichweite für §§ 38, 39 ist am Volltext zu klären).

**7. Ansteckend und ekelerregend zugleich** (`10001871/p52/t1`; `AustrianLawLean/EheG/ScheidungAndereGruende.lean:116` und `:126`). Der Typ lässt nur „ansteckend“ oder „nur ekelerregend“ zu. Für eine Krankheit mit beiden Eigenschaften, unheilbar, Ansteckungsgefahr behebbar, kommt `false`, obwohl der Grund als ekelerregende Krankheit besteht. Richtig: zwei Eigenschaften statt Aufzählung.

**8. § 59 Abs 2 ohne die Sperre abgewiesener Verfehlungen** (`10001871/p59/abs2`; `AustrianLawLean/EheG/ScheidungsrechtAusschluss.lean:100`). RS0041299 (3Ob641/53 u. a., nur Rechtssatz): »Verfehlungen, die in einer rechtskräftig abgewiesenen Scheidungsklage bereits ohne Erfolg geltend gemacht wurden, können auch nicht unterstützungsweise« herangezogen werden. Die Funktion bejaht das. Richtig: Eingabe ergänzen. Außerdem ist `erheblich` eine Wertung und kein `Bool`.

### Klasse 3: schwacher Satz

**9. Doc-Text behauptet mehr als bewiesen** (`AustrianLawLean/EheG/UnterhaltGrundsatz.lean:117`, `ehegUnterhaltVerhandlungGrenze`). Angekündigt sind beide Grenztage, bewiesen ist nur `true` für den 1. Juli 1978. Richtig: die Zeile mit dem 30. Juni in diesen Satz oder den Text kürzen (der Gegenfall steht nur mit Rechtskraft 1979 im Satz davor).

### Klasse 4: Prosa

**10.** `Eheschliessungsform.lean:236`: „nach dem Tod eines Ehegatten ohne Heilung bleibt der Mangel“ passt nicht zum Satz. Mit Tod ist das Ergebnis `gueltig`; `nichtigkeitsgrund` ist der Fall ohne Tod mit Klage.

**11.** `Verschuldensausspruch.lean` (Annahmen): Die Fassungen von § 61 Abs 2 vor 2018 („§§ 50 bis 53“) seien „nicht gerechnet“, `ausspruch61Abs2` hat aber keinen Tag und antwortet für jedes Verfahren. Ebenso führt die Übergangstabelle im Paketbericht §§ 40, 41, 54, 61 unter `Geltung.verfahren2018`; diese Funktionen benutzen die Weiche nicht (alt: „geschäftsunfähig“, § 40 Abs 4 mit weiterem Fristbeginn).

**12.** `Eheverbote.lean` (Spannung § 25): Die Materialien zum EPaRÄG 2025 (97 BlgNR XXVIII. GP, zu § 6, gelesen) sagen, es komme „sowohl auf die genetische Verwandtschaft als auch auf die rechtliche Verwandtschaft“ an; von den Vermutungen der Abstammung sei auszugehen, solange sie nicht widerlegt sind. § 25 wurde nicht geändert, die Materialien schweigen zu ihm. `offen` bleibt vertretbar, die Stelle gehört aber in die Spannung, auch zur Frage, was bei § 25 „blutsverwandt“ heißt.

**13.** `Verschuldensausspruch.lean:16`: Das Zitat des § 60 Abs 3 endet vor dem letzten Satz „Abs. 2 Satz 2 gelten entsprechend.“ (so im RIS, NOR40013415). Gerechnet ist er über `schuldausspruch`; das Zitat ergänzen.

**14.** `UnterhaltGrundsatz.lean`: `unterhaltsrest` ist nicht mit `neuesRecht` verbunden (Altfälle bekommen eine Antwort); unter „Nicht modelliert“ fehlen das Ruhen bei Lebensgemeinschaft (RS0047108) und RS0120509.

**15.** `Nichtigkeitsklage.lean` (§ 31 Abs 2): Der Paketbericht nennt „Zugang an den anderen Ehegatten ist der Eingabetag“; im Modul steht das nicht. Eine Erklärung vor Rechtskraft bleibt wirkungslos: als Lesart nennen.

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ehefassung`, `verfahren2018` | § 131 | stimmt, Grenztage 31. 7./1. 8. 2025 und 30. 6./1. 7. 2018 |
| `verwandtschaftNachZeugungen` | § 41 ABGB | stimmt |
| `verbotVerwandtschaft` | § 6 alt und neu | stimmt |
| `nichtigVerwandtschaft` | § 25 | stimmt, `offen` begründet (Befund 12) |
| `verbotAdoption`, `nichtigAdoption` | § 10 | stimmt |
| `verbotVorbindung`, `nichtigVorbindung` | §§ 8, 9, 24 | stimmt |
| `vorStandesbeamtem` | § 15 alt und neu | stimmt |
| `formEingehalten`, `formfolge` | §§ 17, 21 | Abweichung (Befund 1) |
| `geheilt` | §§ 21 Abs 2, 23 Abs 2 | stimmt |
| `nichtigNachWortlaut`, `nichtig23` | § 23 Abs 1 | stimmt; Ausdehnung als Lesart gekennzeichnet |
| `berufungMoeglich` | § 27 | stimmt |
| `klageberechtigt2025`, `klageberechtigt` | § 28 | stimmt |
| `vermoegensfolge` | § 31 | stimmt (Befund 15) |
| `einwendungGegenDritte` | § 32 | Abweichung (Befund 2) |
| `nichtig45` | § 45, Art 32 § 9 BGBl I 112/2003 | stimmt |
| `grundZulaessig`, `eheBesteht` | §§ 33, 34 | stimmt; § 44 fehlt, dokumentiert |
| `aufhebbar36` bis `aufhebbar39` | §§ 36 bis 39 | stimmt |
| `jahresfristEnde` | § 40 Abs 1, 2 | stimmt |
| `klageRechtzeitig` | § 40 Abs 3, 4 | Abweichung (Befund 4) |
| `klageNachVersaeumnis` | § 41 | Abweichung (Befund 5) |
| `alsSchuldig` | § 42 Abs 2 | Wortlaut stimmt, Rechtsprechung fehlt (Befund 6) |
| `wer` | §§ 29, 39a, 47 | Befund 3 |
| `grund50` | § 50 | stimmt |
| `grund52` | § 52 | Abweichung (Befund 7) |
| `haerteKlausel` | § 54 | stimmt |
| `verschuldensrechtBesteht` | § 56 | stimmt |
| `nachtraeglichGeltend` | § 59 Abs 1 | stimmt |
| `unterstuetzendVerwertbar` | § 59 Abs 2 | Abweichung (Befund 8) |
| `mitschuld60`, `antragBegruendet` | § 60 Abs 3 | stimmt (Befund 13) |
| `ausspruch61Abs1` bis `Abs3` | § 61 | stimmt für die geltende Fassung (Befund 11) |
| `pflichtiger`, `unterhaltsrest`, `neuesRecht` | § 66, Art XXIII § 3 Abs 5 BGBl 280/1978 | stimmt (Befund 14) |
| `nameNachScheidung` | § 62, § 93a Abs 2 ABGB | stimmt |

## Zusatzfragen

**1 Übergangsrecht.** § 131 Abs 1 (Schriftsatz nach dem 30. 6. 2018) und Abs 2 (Ehen nach dem 31. 7. 2025) sind richtig abgebildet. Art 32 § 9 BGBl I 112/2003 (§ 45 ab 1. 1. 2005) in `nichtig45` richtig. Art XXIII § 3 Abs 5 BGBl 280/1978 in `neuesRecht` richtig (Inkrafttreten 1. 7. 1978 nicht selbst geprüft), Abs 4 genannt und nicht gerechnet. Art II BGBl 412/1975 erstreckt § 62 auf den Mann. Nicht erwähnt: Art VII Z 3 BGBl 25/1995 (§ 65, historisch), Art VII BGBl I 125/1999 (§§ 47, 48 bei am 1. 1. 2000 anhängigen Klagen). Alte Fassungen der §§ 6, 10, 15, 23, 24, 28, 31, 33, 35, 40, 41, 42, 45, 50, 54, 57, 61 passen zu den Modulaussagen, außer Befund 11.

**2 Verwandtschaft, Partner.** Grade richtig (Vetter und Base 4, Onkel und Nichte 3, Kinder von Vettern 6). § 25: Befund 12. § 9 mit dem eigenen eingetragenen Partner: verboten, nicht nichtig, folgt dem Wortlaut; § 5 Abs 2 EPG erlaubt die Wiederholung nur für die Partnerschaft. Eine Umwandlungsregel habe ich in BGBl I 46/2025 nicht gefunden.

**3 Nichtehe, Heilung, § 23.** Nichtehe: Befund 1. Heilung: fünfter und dritter Jahrestag, Klagetag und Todestag richtig behandelt; bloßer Zeitablauf, keine Verschiebung. § 23 in beide Richtungen und Aufenthaltsehe: nach den Rechtssätzen RS0056102 (u. a. 6Ob720/88) und RS0052090 (u. a. 8Ob577/93); Volltexte dieser alten Entscheidungen nicht abrufbar gewesen. VwGH 25. 9. 2017, Ra 2017/20/0293: Rechtssatz stimmt wörtlich, der Beschluss teilweise gelesen.

**4 Klagebefugnis, Wahlrecht.** § 28 je Fassung richtig. § 31 Abs 2: Beginn Rechtskraft, Erklärung an den anderen Ehegatten, keine Form; Befund 15. Vertretung: Befund 3.

**5 Fristen.** § 31 Abs 2 (Erklärung), § 40 und § 41 (Klage) rücken zu Recht an freien Tagen. § 42 Abs 3 EPG hat denselben Wortlaut, `EPG.Nichtigkeit.erklaerungRechtzeitig` verschiebt nicht: richtig ist die Verschiebung. Zu ändern wäre `AustrianLawLean/EPG/Nichtigkeit.lean` (Funktion bei Zeile 431, Annahme (2), Beispiele), mit Eintrag in CORRECTIONS.md. Das ist ein Altbestand, kein Fehler dieses Pakets. Die übrigen Erklärungs- und Klagefristen in EPG/ verschieben bereits; der Zweijahresrückblick in § 34 EPG zu Recht nicht.

**6 §§ 33 bis 42.** § 35 alt richtig zugelassen; § 36 bewusster Vorbehalt deckt sich mit RS0056001. § 42 Abs 2: Befund 6. RS0056184 (Zweifel schließen aus) ist nur beim Irrtumsmerkmal eingeordnet, betrifft auch § 38.

**7 §§ 46 bis 61.** Befunde 3, 7, 8, 11, 13. § 59 Abs 2 wirkt nach dem Wortlaut nach Fristablauf; verziehene und verjährte Verfehlungen zählen (RS0057352, RS0057405), nicht als ehezerstörend empfundene nicht (RS0057368). §§ 60, 61 widersprechen `Scheidung.schuldausspruch` nicht. RS0057233 (5Ob106/71, im Volltext gelesen) trägt den Rechtsmissbrauch.

**8 §§ 62 bis 66.** § 62 gilt. §§ 63 bis 65: in der geltenden Fassung im RIS nicht vorhanden, Fassung 1980 vorhanden; Aufhebungsakte für §§ 63, 64 nicht geprüft. Kein doppeltes Ergebnis mit § 93a ABGB. § 66: Prozentsätze nur zitiert; Anspannung des Pflichtigen gehört zu Paket 2.

**9 § 59 Abs 1 und § 58.** Belegt: StGBl. Nr. 31/1945 (PDF gelesen), Abschnitt I § 1 Z 1: „die §§ 4, 5, 53, 58 und 106“ treten außer Kraft; § 59 blieb unverändert. Fehlerseite richtig, kurz, verständlich. Dass § 58 die Scheidung wegen Unfruchtbarkeit betraf, ist aus der Überschrift des § 59 erschlossen; der alte § 58 wurde nicht gelesen.

**10 Ergebnistypen.** Befunde 3 bis 8. `Bool` mit Wertungsgehalt außerdem in `aufhebbar36`, `aufhebbar39`, `verschuldensrechtBesteht`; dort als festgestellte Tatsache vertretbar.

**11 @key und @nicht-modelliert.** Alle 68 Absätze zugeordnet; § 46 Satz 3 ist reine Verweisung ohne Rechnung. Die Begründungen `@nicht-modelliert` tragen.

**12 Rechtsprechung.** Siehe Tabelle.

**13 Nachbarmodule.** Einzige gefundene Doppelantwort: Frist § 31 Abs 2 EheG gegen § 42 Abs 3 EPG (Frage 5). § 15 EPG und § 60 Abs 3 sind durch Satz verbunden; § 19 Abs 2 Z 4 EPG hat anderen Wortlaut als § 25. AussStrG-Eheverfahren nicht eigens durchgesehen.

**14 Fragen.** Richtig, kurz, ohne Rat zum Einzelfall; Anwalt und Familienberatung genannt. Bei der Täuschung sollte stehen, dass die Aufhebung eine Klage bei Gericht verlangt.

**15 Veröffentlichte Ergebnisse.** Keine geändert; kein Eintrag in CORRECTIONS.md nötig.

**16 Werkzeuge.** Siehe unten.

## Rechtsprechung: Einordnung gegen Rechtssatztext

| Rechtssatz | Urteil |
|---|---|
| RS0107647, RS0056197, RS0056242, RS0056272, RS0056302, RS0056315, RS0056320, RS0056339, RS0056001, RS0056015, RS0056102, RS0052090, RS0056026, RS0117045 | passt |
| RS0057357, RS0057366, RS0057405, RS0057352, RS0057283, RS0043497, RS0056134, RS0106971, RS0016541, RS0057121, RS0057368 | passt |
| RS0056576, RS0056678, RS0056881, RS0056694, RS0056662, RS0056646, RS0056176, RS0056164, RS0056161, RS0056347 | passt |
| RS0109404, RS0057256, RS0057247, RS0057233, RS0110630, RS0057339, RS0057391, RS0012492, RS0125751, RS0022431, RS0105123 | passt |
| RS0119589 | passt nur zur Hälfte (Befund 6) |
| RS0056184 | teilweise (Frage 6) |

Bei den über 30 hinausgehenden Treffern zu §§ 37, 47, 50, 54, 56, 61, 66 (Anfang jedes Rechtssatzes gesichtet; bei § 66 nur 100 von 132 geladen) wären nachzutragen: RS0041299 (Befund 8), RS0047108, RS0057388, RS0120509, RS0057198, RS0057017, RS0057212, RS0057220.

## Werkzeuge

- `tools/stellen.py --streng` über die 13 Paketmodule: 68/68 Absätze, 86/86 Sätze, 0 Fehler, 0 Warnungen.
- `tools/hinweise.py`, Paketmodule: 0 Fehler, 2 Hinweise `umkehrschluss` (`Nichtigkeitsklage.lean:317` Wortlautvariante neben der Rechtsprechung, `:384` anderer Fall, der ungeregelte ergibt `offen`): beide unbedenklich. Repoweit `--nur-fehler`: 2 Fehler in `EheG/Wiederverheiratung.lean:48`, nicht aus diesem Paket.
- `verify/zitate_gate.py`: kein neues Fehlzitat angezeigt. `verify/kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets. Doppelte Satznamen: keine.
- `tools/mutiere.py`: laut Auftrag nicht gelaufen; die Zahlen im Paketbericht sind nicht nachgeprüft.

## Satz für Satz

§ 0 und §§ 6, 8, 9, 10, 15, 17, 21, 23, 27, 28, 29, 31, 32, 33, 34, 36, 37, 38, 39, 39a, 40, 41, 42, 45, 46, 47, 50, 52, 54, 56, 59, 61, 62, 66 (dazu 60 Abs 3): Ergebnis in der Wortvergleichstabelle.

## Eigene Mutanten

keine (laut Auftrag).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Bau, Gate, Mutation; Volltexte der meisten Entscheidungen (nur Rechtssätze); § 58 Fassung 1938; Inkrafttreten BGBl 280/1978; Aufhebungsakte der §§ 63, 64; AussStrG-Eheverfahren; VfGH.

## Summe und Urteil

| Klasse | Zahl |
|---|---|
| 1 falsches Recht | 2 |
| 2 Stelle oder Ergebnistyp | 6 |
| 3 schwacher Satz | 1 |
| 4 Prosa | 6 |

1. K1: fehlende Konsenserklärung heilt.
2. K1: § 32 ohne Nichtigerklärung.
3. K2: § 29 `offen` statt `niemand`.
4. K2: § 40 Abs 4 laufende Unfähigkeit fehlt.
5. K2: § 41 Klage vor Wegfall.
6. K2: § 42 Abs 2 ohne Verschuldensfähigkeit.
7. K2: § 52 doppelte Eigenschaft.
8. K2: § 59 Abs 2 abgewiesene Verfehlungen.
9. K3: Grenztagsatz § 66 unvollständig.
10. K4: Doc-Text `ehegFormEingehaltenGueltig`.
11. K4: Fassungen 2018 in § 61 und Paketbericht.
12. K4: Materialien zu §§ 6, 25.
13. K4: Zitat § 60 Abs 3 gekürzt.
14. K4: Unterhalt, Lücken und `neuesRecht`.
15. K4: § 31 Abs 2 Lesarten.

**Urteil: nach kleinem Fix.** Befunde 1 und 2 sind vor dem Merge zu beheben; alle Eingriffe sind örtlich.

## Erledigung

Alle 15 Befunde am Normtext und an der Entscheidung geprüft; alle tragen. Dazu die Punkte 16 (EPG) und 17 (Zitate).

1. §§ 17, 21: Ohne Konsenserklärung `keineEhe`, nie Heilung; als abgegeben beurkundet `offen` (neues Feld
   `alsAbgegebenBeurkundet`). 2Ob267/98y und 8Ob32/25a im Volltext gelesen; RS0110985, RS0056013, RS0055990, RS0107654
   eingeordnet, zwei Spannungen. `persoenlich := false` bleibt beim Wortlaut des § 21 Abs 1; die Abwesenheit ohne Vertretung ist
   `erklaert := false` und als Spannung genannt. Rechtssätze zu §§ 20 und 24 abgefragt (4 und 13 Treffer); § 24: nichts
   Neues für das Modell.
2. § 32: ohne Urteil immer `nein`; der Satz hat die Grenzzeilen.
3. §§ 29, 39a, 47: Erforderlichkeit offen, Ablehnung ohne Gefährdung: `niemand`. Sätze `ehegVertretungOffenNurBeiStreitigerWertung`
   (offen genau dann, wenn die offenen Wertungen die Antwort noch ändern) und `ehegAblehnungSchlaegtOffeneErforderlichkeit`.
4. § 40 Abs 4: `OhneVertreter` mit drei Zuständen; solange er nicht selbst klagen kann, ist die Frist nicht abgelaufen.
5. § 41: Klage vor dem Wegfall `nein` (er ist noch nicht entscheidungsfähig, § 39a), am Tag des Wegfalls `ja`.
6. § 42 Abs 2: 7Ob199/04x im Volltext gelesen (ein Fall des § 35 alt); `verschuldensfaehig` als Wertung für §§ 35 bis 37. Für
   §§ 38, 39 sagt die Entscheidung nichts, dort gilt der Wortlaut (Hinweis im Modul).
7. § 52: zwei Eigenschaften (`ansteckend`, `ekelerregend`).
8. § 59 Abs 2: `bereitsAbgewiesen` (RS0041299, im Modul zitiert), `erheblich` als Wertung.
9. § 66: Grenzzeile 30. Juni im Verhandlungssatz.
10. Doc-Text von `ehegFormEingehaltenGueltig` berichtigt.
11. § 61 Abs 2 bekommt den Schriftsatztag (vor 2000 `offen`, wegen § 57 Abs 3; 2000 bis 2018 wortgleich für §§ 50, 52); §§ 40, 41:
    Annahmen nennen die alte Fassung, bei § 40 Abs 4 vor Juli 2018 wird ein sonst verspätetes Ergebnis `offen`; Tabelle im
    Paketbericht berichtigt.
12. ErläutRV 97 BlgNR XXVIII. GP (Volltext, zu § 6) in der Spannung zu § 25.
13. Zitat § 60 Abs 3 ergänzt.
14. `unterhaltsrest` verlangt Rechtskraft und Verhandlungsschluss, für Altfälle `none` (Satz `ehegUnterhaltAltfallOhneAntwort`);
    RS0047108 und RS0120509 unter „Nicht modelliert“.
15. § 31 Abs 2: Zugang als Eingabetag und Erklärung vor Rechtskraft als Lesarten genannt.
16. § 42 Abs 3 EPG ist wortgleich mit § 31 Abs 2 EheG: Fristende rückt an freien Tagen, Satz `ehegVermoegenWieEPG`, Zeile in
    `CORRECTIONS.md`.
17. `Wiederverheiratung.lean`: die Zitate aus dem Entscheidungstext stehen jetzt hinter dessen Dokumentnummer.

Dazu die Frage zur Täuschung: Aufhebung nur über Klage bei Gericht, binnen eines Jahres; die Frage zum Verzeihen nennt die
abgewiesene Klage.

**Offen:** § 38, § 39 und die Verschuldensfähigkeit (keine Entscheidung dazu gelesen); § 57 Abs 3 in der Fassung vor 2000; die
alten Fassungen der §§ 40, 41 zur Geschäftsunfähigkeit sind nur mit der heutigen Regel gerechnet.

**Mutation** (nur die geänderten Definitionen, `-j 1`): 120 Mutanten, 104 gültig, 104 getötet, 0 überlebt, 16 ungültig.


## Gate

Volles Gate am 23. Dezember 2026 auf `7c80d39e` (EheG Paket 1, JN Paket 1 und PR #1306 gemeinsam): alle 18 Spalten 0, Negativkontrollen eingeschlossen.
