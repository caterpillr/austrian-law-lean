# Review HeimAufG Paket 1 (§§ 8 bis 10, 14, 17 bis 25), Stand heimaufg-1 96d9c7527

Nur gelesen: kein Build, keine Mutation, kein Gate, keine Mutanten, keine Änderung im Worktree.

## Befunde

1. **Klasse 1, § 9 Abs 1 Satz 2** (`20003231/p9/abs1/satz2`), `HeimAufG/Vertretung.lean:233-240`, Test Z. 388. `befugnis` gibt für `.bevollmaechtigtVor2018` bei heutigen Sachverhalten `nichtZugewiesen`. Die nach § 8 Abs 1 bevollmächtigte Person ist aber ‚sonstiger Vertreter‘ und hat die Rechte, „sofern diese Angelegenheit in seinen Wirkungsbereich fällt“. Richtig: eine Person „bevollmächtigt“ über beide Fassungen (ab 2018 wie `sonstigerVertreter`), oder für die neue Fassung `none` statt „nicht zugewiesen“.
2. **Klasse 2, OGH 2 Ob 77/08z (RS0123870)**, `HeimAufG/Rechtsmittel.lean:83`. Weicht das Ergänzungsgutachten ab, gibt die Funktion `nichtGeregelt` (‚von den Rechtssätzen nicht entschieden‘). Der Rechtssatz sagt dazu: »Die Notwendigkeit dazu würde sich nur dann ergeben, wenn das Ergänzungsgutachten zu entscheidungswesentlichen Umständen von dem in erster Instanz erstatteten Gutachten abweichen oder neue, in erster Instanz noch nicht behandelte Aspekte enthalten sollte.« Der Modulkopf nennt das selbst eine Ausnahme. Richtig: eigener Ausgang ‚erforderlich‘, mindestens `offen`.
3. **Klasse 2, § 17a zweiter Fall** (`20003231/p17a/t1`), `Rechtsmittel.lean:121-122`. Der Schlüssel des ganzen Satzes sitzt allein auf der Rekursbeantwortung. ‚§ 17 Abs. 3 gilt sinngemäß‘ (Verständigung und Aufhebung durch den OGH) rechnet keine Funktion; `folgenUnzulaessig` spricht nur vom Rekursgericht. Richtig: eigene Funktion oder Instanz als Eingabe, mit dem Stichtag aus § 22 Abs 2 Satz 3 und Test.
4. **Klasse 2, § 24 Abs 3 Satz 2**, `HeimAufG/Haftung.lean:29, 110`. „Auf diesen Anspruch und seine Geltendmachung sind die Bestimmungen des Amtshaftungsgesetzes über den Rückersatz anzuwenden.“ Gerechnet ist nur die Mäßigung. § 6 AHG ist als nicht modelliert genannt, ohne Grund, obwohl `AHG.Haftung.rueckersatzVerjaehrt` (sechs Monate) und die Klagefrist bereitstehen. Richtig: anschließen; bei der Zuständigkeit (§ 9 AHG) eine Begründung nennen.
5. **Klasse 2, § 24 und Art 7 PersFrBVG**, `Haftung.lean` (Kopf) und `Fragen/Unterbringung.lean:98`. Modul und Frage nennen nur die verschuldensabhängige Amtshaftung. Für rechtswidrigen Freiheitsentzug gibt es daneben Art 7 PersFrBVG (volle Genugtuung, auch immateriell; im Repo `PersFrBVG.Genugtuung`) und nach dem im selben Modul zitierten RS0037896 (dort als OGH-Rechtssatz von 1975, Dokument von mir nicht gelesen) zu Art 5 Abs 5 EMRK einen vom Verschulden unabhängigen Anspruch. Ob das Beschränkungen nach dem HeimAufG erfasst, habe ich nicht entschieden gefunden. Richtig: als offene Frage nennen (Kopf und Frage), allenfalls verbinden.
6. **Klasse 2, § 8 Abs 3 Satz 1**, `Vertretung.lean:144`. `istBewohnervertreter` macht Ausbildung und Schulung zur Voraussetzung der Befugnis. Der Text verpflichtet den Verein, solche Personen namhaft zu machen; eine Unwirksamkeit ordnet er nicht an, und die Lesart ist nicht vermerkt. Richtig: bei Namhaftmachung ohne Schulung `offen`, oder als Lesart ausweisen.
7. **Klasse 2, § 9 Abs 3 Satz 1**, `Vertretung.lean:264`, Test Z. 405. `mitteilungsbefugnis .andere = nichtZugewiesen` ist ein Umkehrschluss; der Doc-Text sagt selbst, der Satz sage zu anderen Stellen nichts. Richtig: ‚nicht geregelt‘ (eigener Ausgang oder `none` wie bei `auskunftUmfang`).
8. **Klasse 2, § 19a und OGH 7 Ob 233/16i (RS0131392)**, `Nachpruefung.lean:21, 44` und `Rechtsmittel.lean:122`. RS0131392 steht in der Modultabelle, wird aber nirgends gerechnet. Für § 19a liefert `revisionsrekursBeantwortung` `none`, obwohl die Leitung eine Revisionsrekursbeantwortung hat (so auch OGH 7 Ob 199/16i, gelesen). Auch die Rekursbeantwortung nach dem AußStrG fehlt und ist nicht als fehlend genannt. Richtig: Ausgang für § 19a oder `@nicht-modelliert` mit Grund.
9. **Klasse 2, § 17 Abs 2 Satz 1**, `Rechtsmittel.lean:39`. Die Begründung ‚Ermessen‘ trägt nur halb: Hält das Rekursgericht eine Ergänzung für erforderlich, *hat* es sie *selbst* vorzunehmen (keine bloße Befugnis). Das ist mit einer `Wertung` rechenbar. Satz 2 (‚kann‘) ließe sich wie anderswo als Ermessen führen.
10. **Klasse 2, Stichtage**, `Rechtsmittel.lean:109`, `Nachpruefung.lean:106`. `folgenUnzulaessig` ordnet für Beschlüsse vor dem 1. Juli 2005 `[aufheben]` an; `zuLaden19a` hat keinen Tag und lädt auch für die Zeit vor dem 1. Juli 2010, in der es § 19a nicht gab. Richtig: `none`.
11. **Klasse 3, `heimaufg_nachpruefung_nur_vor_antrag`**, `Nachpruefung.lean:159`. Der Satz zeigt nur ‚dauert an → keine nachträgliche Entscheidung‘, nicht ‚vor Antragstellung aufgehoben‘, wie Name und Befund sagen (der Fall steht nur in den Beispielen). Richtig: allgemeiner Satz mit Antrag nach § 11 vor der Aufhebung, oder umbenennen.
12. **Klasse 3, Fragen**, `Fragen/Unterbringung.lean:93, 100`. `frage_haftung_fixierung` beweist die Hauptaussage (Haftung des Bundes) nicht, `frage_tuer_versperrt` nichts zu den Kosten. Richtig: `bundeshaftung`-Aufruf aufnehmen.
13. **Klasse 3, Funktionen ohne eigene Rechnung.** `einsichtUmfang`, `auskunftUmfang` (Minimum zweier Eingaben), `leitungErfuelltAbs2`, `aufklaerungGeschuldet` (Und/Oder), `gebuehr` (Summe); ‚in geeigneter Weise‘ und ‚wichtige Angelegenheiten‘ sind `Bool` statt `Wertung`.
14. **Klasse 4, Frage Haftung**, `Fragen/Unterbringung.lean:98`. „Die Pflegeperson selbst haftet der verletzten Person nicht“ steht ohne die Bedingung ‚in Vollziehung‘ (das Modul sagt außerhalb `nichtGeregelt`). ‚Schäden am Körper‘ verengt „an der Person“. Richtig: ‚Dann haftet die Pflegeperson … nicht‘ und ‚an der Person und am Vermögen‘.
15. **Klasse 4, Frage Tür**, `Fragen/Unterbringung.lean:91`. Auf ‚was kostet das‘ folgt ‚Die Kosten des Gerichtsverfahrens trägt der Bund‘, direkt nach dem Rat zur Vollmacht. Nach OGH 7 Ob 173/11h (RS0127366) gehören die Kosten eines nach § 8 Abs 1 bestellten Vertreters nicht zu diesen Verfahrenskosten, und Kostenersatz gibt es nicht. Richtig: ein Satz, dass eine selbst beauftragte Vertretung selbst zu bezahlen sein kann.
16. **Klasse 4, Tod**, `Vertretung.lean` (Kopf). OGH 9 Ob 148/06i (RS0121743) und OGH 7 Ob 20/15i (RS0130202) entscheiden entgegengesetzt. AGENTS nennt ‚Gerichte verschieden entscheiden‘ als Fall für `## Spannungen`; ein Eintrag mit ‚Art: Gerichte‘ fehlt.
17. **Klasse 4, Prosa.** `Verhandlung.lean:37`: ‚Die Ladungsliste … [wird] nicht gerechnet‘ (sie wird gerechnet; gemeint ist die alte). `Vertretung.lean:79`: ‚vor 2010: darauf lautend‘ gilt bis 30. Juni 2018 (`NOR40116530`: „lautenden schriftlichen Vollmacht“). `Geltung.lean:29`: bei den Anknüpfungen fehlen der Tag der Vornahme (§ 22 Abs 2 Satz 2) und des Anhängigwerdens (Abs 3 Satz 3).

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| nach23 | § 23 Abs 1, § 22 Abs 1 | stimmt (Grenzfall Ende am 1. 7. 2005 als Lesart) |
| fassung2018 | § 22 Abs 3 S 2 | stimmt |
| neuerUnzulaessigBeschluss | § 22 Abs 2 S 3 | stimmt |
| anordnungsregel2010 | § 22 Abs 2 S 2 | stimmt |
| paragraf11Neu | § 22 Abs 3 S 3 | stimmt |
| ab2010, ab2023 | § 22 Abs 2 S 1, Abs 4 | stimmt (Videotag als Lesart) |
| notbestellung | § 23 Abs 2 S 1 | stimmt |
| gebuehr | § 23 Abs 3 S 1 | stimmt, reine Summe (13) |
| quartalsende | § 23 Abs 3 S 3 | stimmt |
| vollziehung | § 25 | stimmt |
| vollmacht | § 8 Abs 1 | stimmt, auch Stammfassung; Doc zu 2010/2018 (17) |
| vertreter | § 8 Abs 2 | stimmt |
| istBewohnervertreter | § 8 Abs 3 S 1 | Abweichung (6) |
| vorsteherAufgabe | § 8 Abs 3 S 2, 3 | stimmt |
| zuVerstaendigen8 | § 8 Abs 4 | stimmt |
| antragsbefugnisNachTod | RS0130202 | stimmt (16) |
| befugnis | § 9 Abs 1 S 1, 2 | Abweichung (1); ‚insbesondere‘ richtig `offen` |
| einsichtUmfang | § 9 Abs 1 S 1 | stimmt, leer (13) |
| leitungErfuelltAbs2 | § 9 Abs 2 | stimmt, leer (13) |
| mitteilungsbefugnis | § 9 Abs 3 S 1 | Abweichung (7) |
| auskunftUmfang | § 9 Abs 3 S 2 | stimmt, leer (13) |
| aufklaerungGeschuldet | § 10 Abs 1 S 1 | stimmt, leer (13) |
| wunschZuEntsprechen | § 10 Abs 1 S 2 | stimmt |
| verschwiegenheit | § 10 Abs 2 S 1, 2 | stimmt (‚diesen‘ als Lesart) |
| laden | § 14 Abs 1 | stimmt |
| oeffentlichkeit | § 14 Abs 2 S 3 bis 5 | stimmt (§ 19 Abs 2, 3 AußStrG nachgelesen) |
| sachverstaendigerTauglich | § 14 Abs 3 S 1 | stimmt |
| videoVerhandlung | § 14 Abs 4 | stimmt (§ 18 Abs 2 AußStrG = Widerspruchsrecht, nachgelesen) |
| entscheidungSpaetestens | § 17 Abs 1 | stimmt |
| verhandlungWiederholen | RS0123869 | stimmt |
| nochmaligesFragerecht | RS0123870 | Abweichung (2) |
| gehoerGewahrt | RS0123871 | stimmt |
| folgenUnzulaessig | § 17 Abs 3 | stimmt inhaltlich; Stichtag (10) |
| videoImRekurs | § 17 Abs 2 S 3 | stimmt |
| revisionsrekursBeantwortung | § 17a erster Fall | stimmt; zweiter Fall fehlt (3), § 19a (8) |
| leiterBeschwer | RS0128572 | stimmt |
| neuentscheidung | § 18 Abs 1 | stimmt |
| nachZulaessigerklaerung | § 18 Abs 2 S 1 | stimmt |
| zuVerstaendigen18 | § 18 Abs 2 S 2 | stimmt |
| verfahren, nachtraeglich | § 19a Abs 1 | stimmt |
| zuLaden19a | § 19a Abs 2 S 2 | stimmt inhaltlich; kein Tag (10) |
| sachverstaendigerTauglich19a | § 19a Abs 2 S 3 | stimmt; das ‚kann‘ steht nur im Doc-Text |
| fehlendeUnterlagen | § 19a Abs 2 S 4 | stimmt |
| videoNachpruefung, oeffentlichkeitNachpruefung | § 19a Abs 2 S 5 | stimmt |
| rekurs19a | § 19a Abs 3 | stimmt |
| bundeshaftung | § 24 Abs 1 S 1 | stimmt |
| bediensteteHaftung | § 24 Abs 1 S 2 | stimmt |
| traegerHaftung | § 24 Abs 2 | stimmt (leichtes Organisationsverschulden `offen`) |
| rueckersatz, maessigungImRueckersatz | § 24 Abs 3 | stimmt; Verjährung fehlt (4) |

## Zusatzfragen

1. **Übergangsrecht:** Grenztage beidseitig richtig. Selbst abgerufen: §§ 8 und 9 (2005, 2010), § 14 (2005, 2010, 2023), § 17 (2005, 2010), § 19a (bis 13. 7. 2023), § 24 (25. und 26. 4. 2017), §§ 10 und 18 (2005 gleich wie heute); § 17a gibt es am 30. 6. 2010 noch nicht. ‚§ 24 heutige Fassung seit 26. April 2017‘ stimmt. §§ 20, 21, 23, 25 (unverändert) nicht eigens abgerufen. § 9 Abs 1 S 2 für Minderjährige ist über `fassung2018` angeschlossen.
2. **§ 8:** Voraussetzungen der Vollmacht und der Verein kraft Gesetzes stimmen. OGH 9 Ob 148/06i und OGH 7 Ob 20/15i im Volltext gelesen: 7 Ob 20/15i (Antrag erst nach dem Tod) weicht ausdrücklich ab, das gerechnete Ergebnis für den Verein trägt. Spannung ‚Art: Gerichte‘: ja, eintragen (16). Nebenbei: 7 Ob 20/15i deutet den Antrag nach § 11 in einen nach § 19a um; `Nachpruefung` verträgt sich damit.
3. **§ 9:** nicht abschließend, richtig. Rechte je Vertreter: Befund 1. Auskunft gegen Verschwiegenheit widerspruchsfrei. Umfang der Einsicht nur als Minimum (13).
4. **§ 10:** beide Schranken richtig, Ausnahmen vollständig. ‚Strafdrohung nicht modelliert‘ ist vertretbar (§ 121 StGB hat andere Täterkreise); der Rahmen aus `StGB/Berufsgeheimnisse` wäre anschließbar.
5. **§ 14:** je Voraussetzung richtig. Vor dem 1. 7. 2010 `none` ist vertretbar, weil die Öffentlichkeitssätze fehlen; die alte Ladungsliste wäre einfach zu rechnen (kein Befund).
6. **§§ 17, 17a:** 14 Tage nur bei Andauern, richtig. Abs 2 S 1: der Text gibt mehr her (9). Rekursbefugnis der Leitung richtig; Anschluss an `Gericht.beantwortung` richtig; § 17a zweiter Fall fehlt (3).
7. **§ 18:** Antragsberechtigte, sofortige Aufhebung, Verständigung richtig; kein Widerspruch zu § 13 und § 17 Abs 3.
8. **§ 19a:** Voraussetzung, Berechtigte, 14 Tage richtig. Im Volltext gelesen: OGH 7 Ob 131/26d, OGH 7 Ob 6/17h, OGH 7 Ob 101/13y, OGH 7 Ob 199/16i; OGH 7 Ob 233/16i in den tragenden Stellen. Ändert Befund 8, sonst kein Ergebnis.
9. **§ 24:** Haftungstabelle (Bund, Träger, Bedienstete) richtig. Verjährung und Zuständigkeit ohne Grund weggelassen (4). Art 7 PersFrBVG (5). Pflegehaftung: ‚HeimAufG UND §24‘, ‚Heimaufenthaltsgesetz UND Amtshaftung‘, ‚HeimAufG UND Haftung‘ je 0 Treffer; ‚Heimaufenthaltsgesetz UND Sturz‘ 7 Treffer, davon OGH 8 Ob 64/10k gesichtet (Geltung in Krankenanstalten, keine Haftung). Die übrigen sechs nicht gelesen; der Satz ‚hat kein Gericht entschieden‘ ist als ‚nach unserer Suche‘ gekennzeichnet.
10. **Sicherheit und Sprache:** Sprache respektvoll. Zu sicher: Befunde 1, 6, 7, 14.
11. **Fragen:** ‚Gurt‘ stimmt Satz für Satz (§ 19a Abs 1, 3, § 11 Abs 2, 7 Ob 131/26d), praktischer Weg brauchbar. ‚Tür‘: Befund 15. ‚Haftung‘: Befunde 5, 14; § 8 AHG (‚soll‘) und § 6 AHG (‚grundsätzlich drei Jahre‘) vertretbar. Kein Widerspruch zu den vorhandenen Fragen.
12. **Nicht modelliert:** §§ 20, 21, § 23 Abs 2 S 2 und 3, Abs 3 S 2, § 14 Abs 2 S 1 und 2, Abs 3 S 2, § 19a Abs 2 S 1, § 9 Abs 1 S 3 tragen. Nicht oder nur halb: § 17 Abs 2 (9), § 24 Verjährung (4). Die neue Rechtsprechungslektüre ändert kein Ergebnis außer Befund 8.
13. **Ergebnistypen:** Befunde 1, 2, 7, 10; `Bool` statt Wertung (13); `istBewohnervertreter` liest `imEdikt` bewusst nicht.
14. **@key:** an der Stelle gerechnet, außer `p17a/t1` (nur erste Hälfte, 3). `p14/abs4/satz2` wirkt nur durch Fehlen eines Widerspruchsparameters (vertretbar); `p19a/abs2/satz3` rechnet die Tauglichkeit, nicht das Ermessen.
15. **Rechtssätze:**

| Nummer | Einordnung |
|---|---|
| RS0121804 | passt |
| RS0130202 | passt |
| RS0121743 | passt; Spannung fehlt (16) |
| RS0127660 | passt, nur zitiert |
| RS0133780 | nicht eingeordnet (als solches gesagt) |
| RS0127366 | Einordnung passt, in der Frage nicht beachtet (15) |
| RS0123868 | passt, nur zitiert |
| RS0123869 | passt |
| RS0123870 | teilweise: Ausnahmefall als ‚nicht entschieden‘ (2) |
| RS0123871 | passt |
| RS0128572 | passt |
| RS0129050 | passt |
| RS0131392 | Text passt, nicht gerechnet (8) |

16. **Widersprüche:** keine zu `Gericht`, `Freiheitsbeschraenkung`, AHG oder den vorhandenen Fragen. Gegen `main` nur Kommentar in `Gericht.lean` und Kopftext in `Fragen/Unterbringung` geändert; keine veränderten Ergebnisse. Offene Mängel der alten Module: wie im Paketbericht genannt (Stichtage in `Freiheitsbeschraenkung`), nicht geändert.
17. **Werkzeuge:** siehe unten. Jedes neue Modul hat einen verständlichen Abschnitt ‚Befunde‘. Spannungen gibt es in den neuen Modulen keine. Grenztests fehlen für die Fälle aus Befund 10.

## Werkzeuge

* `stellen.py --streng`: 35/35 Absätze, 70/70 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise, 11 Rechtssatz-Zitate geprüft.
* `zitate_gate.py`: keine Zeile zum HeimAufG. `kernlogik.py`: keine Warnung zum HeimAufG.
* `doppelte-saetze.py`, `spannung-namen.py` auf den sieben Modulen: keine Ausgabe.
* Mutation: nicht gelaufen (Auftrag). Die Zahlen im Paketbericht sind nicht nachgeprüft.

## Nicht geprüft

Build und `decide`-Beweise; Mutationszahlen; VfGH, VwGH, LVwG (keine eigenen Abfragen); 2 Ob 77/08z, 7 Ob 235/11a, 7 Ob 140/13h, 3 Ob 246/06g im Volltext; die Trefferzahlen in den Modulköpfen; RIS-Schreibfehler § 22 Abs 4 (‚Die § 12 Abs. 3‘) nur zur Kenntnis.

## Zusammenfassung

Klasse 1: 1. Klasse 2: 9. Klasse 3: 3. Klasse 4: 4. Eigene Mutanten: keine (Auftrag).

**Urteil: nach kleinem Fix.** Vor dem Merge mindestens 1, 2, 3, 7, 14 und 15.

## Erledigung

Alle 17 Befunde am Normtext (§§ 8, 9, 11, 17, 17a, 22 HeimAufG auch in Vorfassungen, §§ 48, 68 AußStrG, § 9 AHG) und an den Entscheidungen (2 Ob 77/08z im Volltext, RS0127366, RS0131392, RS0037896 wie im Modul Genugtuung zitiert) geprüft; keiner trägt nicht.

1. `Ausuebender.bevollmaechtigt` über beide Fassungen: bis 30. Juni 2018 Recht jedenfalls, danach nach der Wertung zum Wirkungsbereich.
2. Neuer Ausgang `Wiederholung.kommtInBetracht`. Der Wortlaut sagt ‚nur dann‘; dass das Fragerecht dann stets besteht, wird nicht behauptet.
3. `folgenUnzulaessig` nimmt die Instanz; § 17a zweiter Fall ab Beschluss nach dem 30. Juni 2010, davor `none`.
4. `bundVerjaehrt` (§ 6 Abs 1 AHG) und `rueckersatzVerjaehrt24` (§ 6 Abs 2 AHG); wessen Anerkennung den Lauf auslöst, ist Eingabe und im Kopf benannt. Zuständigkeit begründet.
5. Art 7 PersFrBVG und Art 5 Abs 5 EMRK als offene Frage in Kopf und Frage, ohne Anschluss: Die Texte sprechen von Festnahme, Haft und Anhaltung. Volltextsuche HeimAufG und Art 5 Abs 5: 0 Treffer.
6. `istBewohnervertreter` hängt an Namhaftmachung und Widerruf; die Schulung steht in `namhaftmachungZulaessig` (Wortlautfrage im Kopf).
7. `Recht.nichtGeregelt` für andere Stellen.
8. `beantwortung19a` (§§ 48, 68 AußStrG, RS0131392): Rekurs- und Revisionsrekursbeantwortung, vierzehn Tage; Parteistellung der Vertrauensperson offen (`none`).
9. `verfahrensergaenzung` (§ 17 Abs 2 S 1).
10. `folgenUnzulaessig` vor dem 1. Juli 2005 und `zuLaden19a` vor dem 1. Juli 2010 `none`, Grenztage beidseitig.
11. `heimaufg_nachpruefung_nur_vor_antrag` zeigt: andauernd oder erst nach dem Antrag aufgehoben ergibt nie nachträgliche Entscheidung.
12. Die Haftungsfrage beweist `bundeshaftung`, die Türfrage die Kostenaussage (`zaehltZuVerfahrenskosten`).
13. `einsichtUmfang` und `leitungErfuelltAbs2` gestrichen (§ 9 Abs 2 `@nicht-modelliert`); `auskunftspflicht`, `gebuehr` rechnen Voraussetzungen. Wertungen statt `Bool`/`Option Bool` für Wirkungsbereich, Pflege und Erziehung, wichtige Angelegenheiten, Auskunftspflicht, Fragerecht gewahrt, Organisationsverschulden, Eignung.
14./15. Fragen kurz und bedingt; selbst bestellte Vertretung kann selbst zu bezahlen sein (RS0127366).
16. Spannung mit ‚Art: Gerichte‘ im Modul Vertretung.
17. Die drei Prosastellen berichtigt.

Zusatz: `heimaufg_aufhebungsfolgen_vertraeglich` zeigt, dass §§ 13, 17 Abs 3 und 18 Abs 2 bei fehlenden Voraussetzungen nie die Fortsetzung anordnen; einziger Aufschub ist § 13 Abs 2.

Mutation der geänderten und neuen Definitionen (`-j 1`):

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| Vertretung | 40 | 28 | 26 | 2 |
| Rechtsmittel | 24 | 15 | 15 | 0 |
| Nachpruefung | 29 | 21 | 20 | 1 |
| Haftung | 17 | 7 | 7 | 0 |
| Geltung | 19 | 15 | 15 | 0 |

Die drei Überlebenden sind gleichwertig (Vertauschen der Glieder von `Wertung.oder` und `Wertung.und`; `fristendeTage z 14` gegen `fristendeTage 14 z` mit gleicher Summe).

Offen: ob eine Beschränkung nach dem HeimAufG unter Art 7 PersFrBVG oder Art 5 Abs 5 EMRK fällt; wessen Anerkennung die Sechsmonatsfrist beim Rückersatz des Trägers auslöst. Gate und Vollbau nicht gelaufen.

## Gate

Volles Gate am 24. Dezember 2026 auf `0a5a7f376`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
