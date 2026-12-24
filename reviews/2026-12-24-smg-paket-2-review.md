# Review SMG Paket 2 (HEAD 77de2a694): §§ 24d bis 50, Art. 10

Urteil: **nicht reif**. § 39, die wichtigste Regel des Pakets, rechnet in einem häufigen Fall falsch und begründet das mit einer Spannung, die es nicht gibt. Keine Rechtsauskunft.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 39 Abs 1 (p39/abs1/satz1), SMG/Aufschub (`Stand`, `aufzuschieben`, Kopf, Spannungen), Antrag nach der Übernahme.**
   - Falsch: Laut Modell schadet die Übernahme in den Strafvollzug nicht; `vollzugBegonnen` meint den Beginn „über die Übernahme hinaus“. Wer erst nach der Übernahme beantragt, bekommt `ja`.
   - Richtig: Der Antrag (oder die amtswegige Prüfung) muss **vor** der Übernahme liegen. Die Ausnahme im Gesetz betrifft nur die Entscheidung, die nach der Übernahme fällt.
   - Beleg, OGH 12Os34/21y vom 22. 4. 2021: »Bei einer bis dahin erfolgten Antragstellung des Verurteilten oder von Amts wegen begonnenen Prüfung ist der Strafvollzug auch noch nach diesem Zeitpunkt aufzuschieben«. ‚Bis dahin‘ ist die Übernahme; der OGH nennt davor die »davor nicht mögliche[n] Entscheidung«. Ein rund neun Monate nach der Übernahme gestellter Antrag führte zur Feststellung einer Gesetzesverletzung.
   - Ebenso, im Volltext gesehen: OLG Linz 10Bs179/26h (21. 8. 2026: »erst nach Übernahme in den Strafvollzug gestellt …, verspätet und damit nicht mehr zulässig«), OLG Innsbruck 11Bs299/25w und 11Bs166/25m, OLG Graz 10Bs122/25d, OLG Wien 20Bs36/26d und 30Bs205/25d, OLG Linz 8Bs25/25w und 9Bs48/25k.
   - Die Spannung ‚RL0000120/RL0000200 gegen RS0133637‘ ist damit zu streichen: Alle drei sagen dasselbe. Auch RL0000115, RL0000168 und RG0000090 (nicht eingeordnet) sagen es.
   - Zu ändern: Feld auf ‚Antrag oder Prüfung vor der Übernahme‘ stellen, Test für ‚Antrag nach Übernahme → nein‘, Kopf und die Lesart im Paketbericht.

2. **§ 40 Abs 1 (p40/abs1/satz1), SMG/Nachsicht (`Lage`, `nachzusehen`), verbüßte Strafe.**
   - Falsch: `Lage` kennt nicht, ob die Strafe noch zu vollziehen ist; eine voll verbüßte Strafe bekommt über den Weg ‚sonst mit Erfolg‘ `ja`.
   - Richtig: OGH 12Os34/21y: »Da eine bedingte Strafnachsicht begrifflich nur in Ansehung einer noch (hier) zu vollziehenden Freiheitsstrafe in Betracht kommt«. Die Nachsicht der verbüßten Strafe verletzte dort § 40 Abs 1. Die Voraussetzung gehört in `Lage`.

3. **§ 25 Abs 13 und 14 (p25/abs14/satz1), SMG/Registerdaten (`substitutionLoeschenBis`, `substitutionLoeschungAm`).**
   - Falsch: Die Löschfrist im Substitutionsregister wird ohne die Ausnahme gerechnet.
   - Richtig: „Die Verpflichtung zur Löschung gemäß Abs. 11 und 13 besteht nicht“, soweit die Daten für § 24d erforderlich und ausschließlich pseudonymisiert sind. `loeschAusnahme` wird nur bei Abs 11 angewandt.

4. **§ 26 Abs 4 Satz 3 und Abs 5, SMG/Registerdaten (`weitergabe`).**
   - Falsch: Die Funktion kennt die Datenherkunft nicht. Auch Daten aus dem Suchtmittelregister dürften danach an Ärzte oder Apotheker gehen (`ja`).
   - Richtig: Satz 3 steht in Abs 4 und betrifft die Substitutionsdaten („die erhaltenen Daten“). Für Daten aus dem Suchtmittelregister gilt das Verbot des Abs 5. `weitergabe` braucht die Herkunft.

5. **§ 41 Abs 1, Fragen/Suchtmittel (`frage_therapiekosten`).**
   - Falsch: Gefragt wird nach irgendeiner vom Gericht auferlegten Psychotherapie; die Antwort beginnt mit ‚Der Bund, wenn …‘ und nennt den Anlass nicht.
   - Richtig: § 41 gilt nur in den Fällen der §§ 35 bis 37 und 39 SMG, des § 173 Abs 5 Z 9 StPO oder bei einer Weisung aus Anlass einer mit der Gewöhnung an Suchtmittel zusammenhängenden Verurteilung. Das muss in Frage oder Antwort stehen.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

6. **§ 32, `verdraengtDurch28a`:** RS0135483 spricht nur vom zweiten Fall des Abs 3 (Einführen). Das Modell verdrängt auch Erzeugen, Ausführen, Anbieten, Überlassen und Verschaffen. Entweder auf `einfuehren` beschränken oder den Rest `offen` lassen.
7. **§ 34 Abs 2, `abs2`:** Ohne durchgeführtes Verfahren nach § 445a Abs 1 StPO kommt `nichtErfasst` (‚§ 34 Abs 2 erfasst den Fall nicht‘). Der Fall ist erfasst, die Anordnung nur noch nicht zulässig; es braucht einen eigenen Ausgang.
8. **§ 25 Abs 2, `mitverantwortlich`:** Die Voraussetzung fehlt, dass die Behörde Daten „online übermitteln oder daraus personenbezogene Daten online abfragen“. Ohne Online-Zugriff ist sie nicht mitverantwortlich.
9. **§ 41 Abs 4 Satz 2:** Die Beschwerdefrist von 14 Tagen samt Beschwerdeberechtigten ist als ‚Verfahren‘ ausgenommen. Es ist dieselbe Rechenregel wie § 40 Abs 2, die gerechnet wird.
10. **§ 39 Abs 1 Z 2, `Grundlage`:** `smg` und `beschaffung` schließen einander aus; eine SMG-Tat, die zugleich Beschaffungstat ist, über 18 Monaten, wird nie auf Gefährlichkeit geprüft. Z 2 sagt „wegen einer Straftat, die mit der Beschaffung von Suchtmitteln in Zusammenhang steht“. Das ist eine Lesart, die weder als solche erklärt noch belegt ist; der Befund ‚Bei Taten nach dem SMG spielt die Gefährlichkeit keine Rolle‘ ist zu sicher. Eine Entscheidung dazu habe ich nicht gefunden.
11. **§ 48, `rechtNach48`:** RS0124408 wendet § 48 auf die Novelle 2007 an. Gerechnet wird nur der 1. 1. 1998.
12. **§ 41 Abs 1 Z 3:** `fortkommenErschwert` ist ein `Bool`, obwohl es eine Wertung ist.

### Klasse 4 (Prosa, Einordnung)

13. **SMG/Aufschub, Rechtsprechung:** RW0000944, RG0000071, RG0000068, RL0000113 und RL0000124 heißen dort ‚OGH‘. Laut ECLI sind es OLG Wien (OLG0009), OLG Graz (OLG0639) und OLG Linz (OLG0459). RG0000068 trägt den Stichtag 2011.
14. **SMG/Einziehung:** RS0088115 wird als Satz über Verpackungen und Geräte wiedergegeben. Er sagt etwas anderes: »Ein Suchtgift betreffendes Einziehungserkenntnis bleibt von der Aufhebung des ihm zugrunde liegenden Schuldspruchs unberührt, weil Suchtgift jedenfalls … einzuziehen ist.« Die Wiedergabe passt nur zu RS0088184.
15. **Nicht eingeordnete Rechtssätze** aus den Treffern: RS0124621 (Gewöhnung; trägt §§ 31/31a Abs 4 und § 39), RS0129963 (Abernten ist Erzeugen; §§ 30, 31a), RL0000115, RL0000168, RG0000090 (Zeitpunkt, siehe 1), RS0118544, RW0000919, RS0112525, RS0124177.
16. **Spannungen** in Aufschub, Nachsicht, Therapiekosten und Verwaltungsstrafen sind Aufzählungen ohne `###` und ohne **Art:** (AGENTS.md Punkt 8). Entweder als Eintrag mit Art (Nachsicht zu RS0122912: ‚Einschränkung‘) oder unter ‚Wortlautfragen ohne eigenen Rechtssatz‘ (Therapiekosten).
17. **@key ohne Rechnung:** p25/abs10/s1 (Abs 5 bis 8 werden nicht angewandt), p25/abs2/satz2 (siehe 8).
18. **SMG/Befugnisse:** p43/abs3/satz2 steht als nicht modelliert, `nachVerlangenErfuellt` rechnet die unverzügliche Vorführung aber.
19. **SMG/Ueberwachung:** Der Doc-Text sagt ‚sonst `none`‘, die Funktion liefert `Bool`.
20. **`frage_therapie_statt_haft`:** ‚bevor du die Strafe antrittst‘ reicht nicht für jemanden in Haft: dort vor der Übernahme in den Strafvollzug, also sofort nach Rechtskraft.

Hinweis ohne Wertung: § 30 Abs 1 und 2 drohen auch Geldstrafe an; `drohung30` liefert nur die Freiheitsstrafe (als Annahme erklärt, wie in `Suchtgift`). § 445a Abs 2 StPO verpflichtet die Staatsanwaltschaft bei Verfahrensbeendigung nach § 35 SMG zur Einziehung; `staatsanwaltschaftKann` sagt dazu nichts.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `arzneimittelStraflos`, `nachAbs3Z1/Z2` | § 30 Abs 3 | stimmt |
| `drohung30` | § 30 Abs 1, 2 | stimmt (Geldstrafe fehlt, erklärt) |
| `erfuellt31`, `erfuellt31a`, `drohungHandel` | §§ 31, 31a | stimmt |
| `absatz`, `drohungAbs` | § 32 | stimmt |
| `verdraengtDurch28a` | RS0135482/83 | Abweichung (6) |
| `finanzstrafbarkeitEntfaellt` | § 33 | stimmt |
| `abs1` | § 34 Abs 1 | stimmt |
| `abs2` | § 34 Abs 2 | Abweichung (7) |
| `bezirksverwaltungsbehoerdeStelltFest`, `anzeigepflicht`, `bestaetigungenVerlangbar`, `betreuungAnzuordnen` | § 36 | stimmt (Doc: 19) |
| `dauerZulaessig`, `aufschubfaehig`, `z1` | § 39 Abs 1, Z 1 | stimmt |
| `z2` | § 39 Abs 1 Z 2 | Lesart (10) |
| `aufzuschieben` | § 39 Abs 1 | Abweichung (1) |
| `stellungnahmeHeranzuziehen`, `zuWiderrufen` | § 39 Abs 2, 4 | stimmt |
| `nachzusehen` | § 40 Abs 1 | Abweichung (2) |
| `probezeitZulaessig`, `beschwerdeRechtzeitig`, `absehenVomWiderrufMoeglich` | § 40 | stimmt |
| `erfasst`, `bundTraegt`, `bundAnteilCent`, `pauschalbeitragCent` | § 41 Abs 1, 2 | stimmt (12) |
| `beschraenkt` | § 42 Abs 1 | stimmt |
| `grenzdurchsuchung`, `rechtAufUntersuchung`, `belehrungsPflicht`, `nachVerlangenErfuellt`, `zollErmaechtigt` | § 43 | stimmt (18) |
| `uebertretung`, `ziffern`, `faellt44a`, `rahmen`, `verfallMoeglich`, `erloesAnEigentuemer`, `anlass` | §§ 44, 44a | stimmt |
| `analyseZulaessig`, `todesinformationen`, `ausgeschlossen24d` | § 24d | stimmt |
| `eintragung`, `onlineZugriffErlaubt`, `ministeriumZugriff`, `loeschenBis`, `suchtmittelLoeschungFaellig`, `bleibtKlar`, `auftragsverarbeiterDarf`, `ausgeschlossenAbs12` | § 25 | stimmt (17) |
| `mitverantwortlich` | § 25 Abs 2 | Abweichung (8) |
| `substitutionLoeschenBis` | § 25 Abs 13 | Abweichung (3) |
| `uebermittlungSuchtmittel`, `uebermittlungSubstitution` | § 26 Abs 1 bis 4 | stimmt |
| `weitergabe` | § 26 Abs 4, 5 | Abweichung (4) |
| `rechtNach48`, `rechtNachArt10Smg` | § 48, Art. 10 | stimmt für die eigenen Stichtage (11) |

## Zusatzfragen

1. **Übergang:** Die Stichtage stimmen mit der RIS-Fassungsliste (Abfragen 31. 12. 2007, 31. 12. 2010, 31. 7. 2017, 1. 8. 2017, 24. 12. 2026) und § 47: 1. 1. 2008, 1. 1. 2011, 29. 4. 2011, 1. 9. 2012, 1. 1. 2015, 1. 1. 2016 (§ 26a), 1. 8. 2017, 25. 5. 2018, 1. 1. 2020. § 39 vor 2008: Verweis auf § 6 Abs 1 StVG, zwei Jahre (bis drei Jahre nach Ermessen), eigene Regel für Beschaffungstaten bis fünf Jahre Strafdrohung. 2008 bis 2010: drei Jahre, Übernahme-Klausel, Z 2; kein Ausschluss von § 28a Abs 2, 4, 5, keine Anhörung, Stellungnahme nur ‚kann‘. Seit 2011 heutiger Text; 2016 hat § 39 nicht geändert. § 48 und Art. 10 rechnen wie die vorhandene Urteilsregel (siehe 11).
2. **§§ 30 bis 31a:** Handlungen, ‚übersteigend‘, § 30 Abs 3, Vorsatz, Vereinigung, große Menge und Abs 4 stimmen.
3. **§§ 32 bis 34:** Tabelle selbst aufgestellt, stimmt: Vorsatz ohne Grenzmenge nur erzeugen, befördern, überlassen (Abs 1); darüber erwerben, besitzen (Abs 2), befördern (Abs 1), erzeugen, einführen, ausführen, anbieten, überlassen, verschaffen (Abs 3). § 33-Auslöser stimmen; § 34 siehe 7.
4. **§ 36:** stimmt; die Folge läuft über `Ruecktritt.fortsetzung`.
5. **§ 39:** siehe 1 und 10. Ausnahmen § 28a, Geldstrafe oder drei Jahre, zwei Jahre Höchstdauer, Gesamtdauer bei Widerruf stimmen. Die sechs Monate stationär sind Teil der Bereitschaft, keine eigene Bedingung. Abs 4: Der Schlussteil gilt für beide Ziffern; die gesehenen OLG-Beschlüsse zu Z 1 und Z 2 verlangen ihn (etwa OLG Graz 10Bs254/26t, OLG Linz 10Bs184/26v).
6. **§§ 40 bis 42:** siehe 2, 9, 12. Probezeit, 14 Tage (§ 84 StPO), Abs 3, Verweise stimmen. RS0087064 (Tarif begrenzt nur die Höhe) passt zu `bundAnteilCent`; § 179a StVG (Zweig stvg-6) ist eine eigene Regel ohne Widerspruch. § 42: Geldstrafe bleibt dem TilgG, kein Widerspruch gesehen.
7. **§ 43:** Voraussetzungen, Recht der festgenommenen Person, nur Suchtgift, Zoll stimmen. Kein Zwang ohne Verlangen; das ‚geringstmögliche Maß‘ ist zu Recht nicht gerechnet.
8. **§§ 44, 44a:** stimmt. Die Begründung für die nicht modellierten Tatbilder trägt: Register, § 21 und Verfall brauchen nur Absatz und Ziffer. `anlass` gibt die heutige Ziffer weiter; das passt zur erklärten Lesart des § 21 (Wortlaut).
9. **§§ 24d bis 26a:** siehe 3, 4, 8. Fristen mit Grenztagen stimmen.
10. **Module ohne Datum:** Falsch für alte Tage wären `Suchtgift` (§§ 27 bis 28a vor 2008, § 27 Abs 2a und 3 vor 1. 6. 2016), `Ruecktritt` (§§ 35, 37, 38 vor 2008, 2011, 2016) und `Gesundheit` (§ 13 vor 2016). Die Köpfe nennen die Fassung vom 4. 12. 2026, keinen Satz, dass nur die heutige Rechtslage gerechnet ist. Nur genannt.
11. **Fragen:** `frage_therapie_statt_haft` sonst am Gesetz, respektvoll, mit Weg (20). `frage_therapiekosten` zu weit (5). `frage_tablette_weitergeben` in Ordnung: keine Umgehungshinweise, Rest des Rechts offengelassen, Verweis an Ärztin oder Arzt.
12. **Nicht modelliert, Suche:** siehe 9. Keine Funktion, die nur ihre Eingabe zurückgibt und damit etwas vortäuscht. Nachgeholt: Justiz-Volltext zu §§ 31, 31a, 32, 34, 42; VwGH zu §§ 44, 44a (0 Treffer); LVwG (je 1 Treffer, VGW-001/059/6022/2014 nur Treffer gesehen, VGW-101/020/13366/2019 gibt § 44a wortgleich wieder). Keine ändert ein Ergebnis. OGH 14Os103/23p (CBD ist kein Suchtmittel, § 34 scheidet aus) stützt `genannt`.
13. **Ausgänge:** siehe 7, 12, 19. `substitutionLoeschenBis` benutzt `bekannt` beim Behandlungsende nicht; der Stichtag der datierten Fassung hängt dort an diesem sonst toten Wert. Freie Tage: bei § 40 gerechnet; § 25 sagt nichts.
14. **@key:** siehe 17.
15. **Rechtsprechung:** Tabelle unten.
16. **Widersprüche:** `frage_therapie_statt_haft` rät vor dem Antritt, das Modell erlaubt den Antrag danach (1). Sonst kein Widerspruch zu Paket 1, StPO, TilgG, JGG gesehen. Gegen `main` sind keine Ergebnisse geändert (Diff: nur Zusätze und ein Novellentext in `Geltung`).
17. **Werkzeuge:** unten. Grenztest fehlt für ‚Antrag nach der Übernahme‘ und für die verbüßte Strafe.
18. **Überlebende Mutanten:** Alle drei sind gleichwertig. `z ≤ 4` auf 5 und `6 ≤ z` auf 5 ändern nur das Verhalten für z = 5, das vorher abgefangen ist; die jeweils andere Grenze bleibt wirksam. `loeschAusnahme` ist eine Konjunktion, der Tausch ändert nichts.

## Rechtsprechung: Einordnung

| Nummer | Modul | passt / nicht |
|---|---|---|
| RS0131857 | PsychotropeStoffe | passt |
| RS0128204 | PsychotropeStoffe | passt |
| RS0113820, RS0119836 | PsychotropeStoffe | passt |
| RS0130720, RS0130721 | PsychotropeStoffe | passt |
| RS0110752 | Drogenausgangsstraftat | passt |
| RS0135482 | Drogenausgangsstraftat | passt |
| RS0135483 | Drogenausgangsstraftat | nur für Einführen (6) |
| RS0088184, RS0133343 | Einziehung | passt |
| RS0088115 | Einziehung | nicht (14) |
| RS0132035, RW0000944 | Aufschub | passt (Gericht siehe 13) |
| RS0131858, RS0119760 | Aufschub | passt |
| RS0133637 | Aufschub | nicht (1) |
| RL0000120, RL0000200 | Aufschub | nicht als Gegensatz (1) |
| RG0000071, RG0000068, RL0000113, RL0000124 | Aufschub | passt (Gericht siehe 13) |
| RS0122195 | Aufschub | passt mit Vorbehalt (zur Zwei-Jahres-Fassung; die Frage nach der Herkunft der Strafdrohung bleibt) |
| RS0122912, RS0119761, RS0122911, RS0088765 | Nachsicht | passt |
| RS0087064 | Therapiekosten | passt |
| RS0110955 | Auskunft | passt |
| RS0124408 | Uebergang | passt, nicht gerechnet (11) |

## Werkzeuge

* `stellen.py --streng` (zwölf Module): 103/103 Absätze, 242/242 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; 25 Rechtssatz-Zitate geprüft, 7 nicht prüfbar.
* `zitate_gate.py`: 1528 Fehlzitate bei Bestand 1581, keine Erhöhung gemeldet.
* `kernlogik.py`: 0 harte Verstöße, 2 Warnungen (EO, KMG; nicht aus diesem Paket).
* Doppelte Satznamen und Namen in Spannungen: keine Ausgabe.
* Mutation: nicht neu gelaufen; zu den drei Überlebenden siehe Zusatzfrage 18.

## Satz für Satz

§ 24d in Ordnung; § 25: 3, 8, 17; § 26: 4; § 26a, §§ 31, 31a, 31b, 30, 33, 36 (19), 42, 44, 44a in Ordnung; § 32: 6; § 34: 7; § 39: 1, 10; § 40: 2; § 41: 5, 9, 12; § 43: 18; §§ 45 bis 47, 49, 50 nur Zuordnung; § 48: 11; Art. 10 in Ordnung.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build, kein Gate, keine Mutation: Die Sätze sind nur gelesen.
* VfGH; § 12 Abs 4 Grenzkontrollgesetz; § 52 Abs 1 StGB; die früheren Fassungen außer § 39.
* Die Rechtssätze zu §§ 30, 32, 42 sind als Sätze gelesen, die Entscheidungen dazu nicht.
* RIS-Abrufe: Mit den einzeln geladenen Dokumenten waren es mehr als die vorgesehenen 30. Die 3 Sekunden Pause lagen zwischen den Aufrufen, nicht zwischen den Dokumenten innerhalb eines Aufrufs.
* RIS-Schreibfehler: keine neuen gesehen; bekannt sind die Verweise in § 50 Abs 2 Z 9 und 10.

## Zahl je Klasse

Klasse 1: 5. Klasse 2: 7. Klasse 3: 0. Klasse 4: 8.

**Urteil: nicht reif.** Die Befunde 1 bis 5 sind einzeln klein zu beheben, ändern aber Ergebnisse; danach nochmals § 39 und § 40 gegenlesen.

## Erledigung

Alle 20 Befunde am Normtext beziehungsweise an der Entscheidung geprüft; alle tragen. 12Os34/21y, RS0133637, RL0000120 und
RL0000200 wurden im Wortlaut gelesen. § 39 in der Fassung 1998 bis 2007 (`NOR12141048`) hat keine Übernahme-Klausel, die
Fassung ab 2008 (`NOR40093198`) hat sie; gerechnet wird § 39 weiter ab dem 1. Jänner 2011.

| Befund | Erledigung |
|---|---|
| 1 | `Stand` führt den Tag des Antrags oder der Prüfung und den Tag der Übernahme: vorher ja, danach nein, am selben Tag offen. Spannung gestrichen, RL0000115, RL0000168, RG0000090 eingeordnet, Paketbericht berichtigt |
| 2 | `Lage.nochZuVollziehen`; verbüßte Strafe: nein |
| 3 | Die Ausnahme des § 25 Abs 14 gilt jetzt auch für Abs 13; die Erforderlichkeit ist eine Wertung |
| 4 | `Herkunft` (Suchtmittel- oder Substitutionsregister): aus dem Suchtmittelregister nicht an Ärzte, Apotheker oder Dritte; an eine andere Gesundheitsbehörde offen |
| 5 | Frage und Antwort nennen die Anlässe des § 41 |
| 6 | Verdrängt werden nur Besitz (RS0135482) und Einführen (RS0135483); sonst offen |
| 7 | Neuer Ausgang `verfahren445aFehlt` |
| 8 | `mitverantwortlich` verlangt den Online-Zugriff |
| 9 | Beschwerde nach § 41 Abs 4 gerechnet (§ 84 StPO wie bei § 40 Abs 2) |
| 10 | Strafnorm und Beschaffungszusammenhang getrennt. ErläutRV 301 BlgNR 23. GP 27 f sagen zur Überschneidung nichts: offen, als Wortlautfrage genannt |
| 11 | `rechtNach48Novelle2007` (1. Jänner 2008) |
| 12 | `fortkommenErschwert` und `anspruchAnderswo` sind Wertungen; dazu im Paket: `beweisBenoetigt`, `dieselbeTat`, Versuch bei § 28a, ‚unverzüglich‘ in § 43, Garantien nach Art 89 DSGVO |
| 13 | Gerichte berichtigt (OLG Wien, Graz, Linz) |
| 14 | RS0088115 richtig wiedergegeben |
| 15 | RS0124621, RS0129963, RL0000115, RL0000168, RG0000090, RS0118544, RW0000919, RS0112525, RS0124177 eingeordnet |
| 16 | RS0122912 als Eintrag mit Art ‚Einschränkung‘; die übrigen als Wortlautfragen |
| 17 | p25/abs10/s1 als nicht modelliert; p25/abs2/satz2 wird gerechnet (8) |
| 18 | p43/abs3/satz2 an `nachVerlangenErfuellt` |
| 19 | Doc-Text berichtigt |
| 20 | Antwort: vor der Haft; wer schon in Haft ist, sofort nach Rechtskraft und vor der Übernahme |

§ 445a Abs 2 StPO trägt den Hinweis: nach einer Beendigung auf den dort genannten Wegen hat die Staatsanwaltschaft
anzuordnen (`staatsanwaltschaftMuss`). Die Köpfe von `Suchtgift`, `Ruecktritt` und `Gesundheit` sagen, ab wann der gerechnete
Wortlaut gilt; an deren Rechnung ist nichts geändert. `bekannt` beim Behandlungsende ist entfernt (der Tag des
Bekanntwerdens steht jetzt am Anlass `tod`). Keine auf `main` veröffentlichten Ergebnisse geändert.

Mutation (`-j 1`, geänderte und neue Definitionen): 150 Mutanten, 135 gültig, 134 getötet, 1 überlebt (Beschwerdefrist 13 statt
14 Tage, weil beide Enden auf ein Wochenende fielen; Beispiel ergänzt, danach getötet). `rechtNach48Novelle2007` hat keinen
gültigen Mutanten; `smg48UrteilVorInkrafttreten` legt beide Seiten des Stichtags fest.

Offen: Antrag am Tag der Übernahme; SMG-Tat, die zugleich Beschaffungstat ist; Weitergabe von Suchtmittelregister-Daten an
eine andere Gesundheitsbehörde. Kein Gate und kein Vollbau.


## Gate

Volles Gate am 24. Dezember 2026 auf `bd2ac83a5`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
