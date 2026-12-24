# Review UbG Paket 1 (`main...ubg-1`, HEAD bbfdd50f8)

Nur gelesen: nichts gebaut, keine Mutation, kein Gate, im Worktree nichts geändert. Ein RIS-Abruf (alte Fassung § 32a zum 1. Jänner 2022); Rechtsprechung sonst aus dem Zwischenspeicher.

## Befunde

1. **Klasse 1 – § 32a** (`p32a/t1/satz1`), `UbG/Entlassungsgespraech.lean:45`, `:80`: Der Kopf sagt „§§ 32a und 32b sind neu seit 1. Juli 2023“. § 32a galt aber schon davor fast wortgleich (NOR40116662, Fassung 1. Jänner 2022, ‚Kranke‘ statt ‚Patient‘; § 42 Abs 3 Satz 1 nennt § 32a in der Fassung 2010). Richtig: Satz streichen oder berichtigen und bei `abwaegung` vor dem Stichtag nicht so tun, als gäbe es keine gleiche Regel (keine Weiche oder ein ausdrücklicher Hinweis).
2. **Klasse 1 – §§ 36, 36a, 34a** (`p36/abs1`, `p36a/abs1/z1`), `UbG/Behandlung.lean:156`, `:189`; `Fragen/Unterbringung.lean:85`: §§ 40 ff (Minderjährige) fehlen ohne jeden Hinweis in Modul, „Nicht modelliert“ und Frage. Bei Minderjährigen ist die Antwort falsch: `.einwilligung true` ohne die nach § 40d Abs 1 zusätzlich nötige schriftliche Zustimmung des Erziehungsberechtigten; `gericht` sagt bei besonderer Heilbehandlung `.ja`, § 40d Abs 3 und 4 kennt diesen Anlass nicht; § 40e nimmt typische Maßnahmen aus §§ 33 bis 34a aus. Richtig: Eingabe ‚volljährig‘ (sonst ‚§ 40d, nicht modelliert‘) oder die Einschränkung in Kopf, Docstrings und Frage.
3. **Klasse 1 – § 13 Abs 1** (`p13/abs1/satz3`), `UbG/Vertretung.lean:84`: `uebtVertretungAus` verlangt Ausbildung und Schulung; Satz 3 gibt die Ausübung den namhaft Gemachten (vgl. auch § 2 Abs 3 Z 8), die Schulung ist eine Pflicht des Vereins beim Namhaftmachen. Erfundene Voraussetzung: Eine namhaft gemachte, nicht geschulte Person vertritt nach dem Modell nicht. Richtig: `uebtVertretungAus := namhaftGemacht`.
4. **Klasse 1 – § 9** (Frage), `Fragen/Unterbringung.lean:61`: (a) „das sehen Sie im Polizeibericht“: § 9 Abs 6 gibt Angehörigen kein Einsichtsrecht (das Modul sagt selbst, der Absatz nenne keinen Empfänger) und verlangt die Gründe für Krankheit und Gefährdung, nicht den Fall des Abs 3. (b) Bei Arzt unzumutbar und Gefahr im Verzug fehlt die Voraussetzung, dass die Polizei aus besonderen Gründen die Voraussetzungen des § 3 Z 1 annimmt (Lesart des Moduls). (c) „Die Unterbringung selbst prüft ohnehin das Gericht“ führt irre: Das Unterbringungsgericht prüft die Vorführung nicht; der Weg ist die Maßnahmenbeschwerde an das Landesverwaltungsgericht (VwGH Ra 2016/11/0014 zur alten Fassung; LVwG NÖ M-48/001-2025 zur neuen), sechs Wochen (§ 7 Abs 4 VwGVG). Er fehlt.
5. **Klasse 1 – §§ 36, 36a** (Frage), `Fragen/Unterbringung.lean:85`: „Wenn Sie nicht entscheidungsfähig sind, entscheidet Ihre Vertretung“ gilt nur mit gewähltem oder gesetzlichem Vertreter; ohne ihn darf ohne Zustimmung behandelt werden (§ 36 Abs 3), und der Patientenanwalt ist nicht dieser Vertreter. Es fehlt auch der wichtigste Weg: Die Person kann nach Belehrung die vorherige Entscheidung des Gerichts verlangen (§ 36a Abs 1 Z 3).
6. **Klasse 2 – § 36 Abs 3** (`p36/abs3`), `UbG/Behandlung.lean:156`: `zustimmung` gibt `.ohneMitVerstaendigung` ohne Rücksicht auf eine Patientenverfügung. Das Modul zitiert RS0135505 zur Bindung an sie, hat aber weder Eingabe noch Annahme noch „Nicht modelliert“ dazu (`PatVG` ist im Repo). Richtig: Eingabe ‚verbindliche Ablehnung‘ oder ausdrücklich offen/nicht modelliert; auch in der Frage.
7. **Klasse 2 – § 42 Abs 5 Z 2 und Z 3**, `UbG/Geltung.lean:89`: Der Kopf sagt, gemischte Fälle seien „(oder umgekehrt)“ `.offen`. Der Code gibt bei Beginn nach und Verfahren vor dem Stichtag `.ja` (`| .ja, _ => .ja`); nur eine Richtung ist offen und nur diese getestet. Richtig: symmetrisch oder den Text ändern. Der Wortlaut spricht dafür, dass jede der beiden Anordnungen für sich genügt; dann wäre auch die andere Richtung `.ja`.
8. **Klasse 2 – § 27 Satz 1, § 29 Abs 1** (`p27/t1/satz1`, `p29/abs1`), `UbG/Entscheidung.lean:77`, `:99`: Das Modul nennt die Wochenendverschiebung für Gerichtsfristen „offen“, liefert aber fest den verschobenen Tag. Richtig: beide Tage oder `offen`, wenn das Ende auf einen freien Tag fällt, oder die Lesart als gewählt ausweisen.
9. **Klasse 2 – § 9 Abs 4** (`p9/abs4/satz2`), `UbG/Polizei.lean:200`: `abs4` gibt `zwang = .ja`, sobald kein gelinderes Mittel reicht, auch wenn weder Abs 2 noch Abs 3 die Vorführung erlaubt; nach LVwG NÖ M-48/001-2025 ist die Amtshandlung dann schon deshalb rechtswidrig. Richtig: Eingabe ‚Vorführung zulässig‘ oder die Annahme ausdrücklich in Docstring und Kopf.
10. **Klasse 3**, mehrere Funktionen: `Behandlung.verhaeltnis` (:88), `Verfahren.auskunftspersonVernehmen`, `Entlassungsgespraech.betreuungBemuehen` (:122) geben nur ihre Eingabe zurück; `Vertretung.vereinNebenVertreter` (:164) reicht `gewaehlterVertreter` durch; `Ermittlungen.darfHoeren` und `Ergaenzung.eindruckDurchMitglied` sind Konstanten. Die Sätze darüber prüfen nichts Rechtliches. Ebenso ist „nachvollziehbar“ in § 9 Abs 3 Z 2 und Z 3 ein `Bool`, `entscheidungsfaehig` und `besondere` in § 36 auch.
11. **Klasse 4**, Abschnitte „Spannungen“: alle 14 `###`-Einträge sind ohne **Art:**; `site/build.py` warnt für jeden und führt sie als Spannung. Nach AGENTS.md (Spannungen festhalten) gehören reine Wortlautfragen als Aufzählung unter einen fetten Einleitungssatz; nur Belegtes mit Art (etwa Öffentlichkeit § 25, RS0075972: ‚Novelle‘).
12. **Klasse 4**, alle elf Modulköpfe: unter „## Befunde“ stehen nur **Annahmen**, kein einziger Befund in Alltagssprache mit Satzname.
13. **Klasse 4 – § 29a**, `UbG/Geltung.lean:41`, `UbG/Entscheidung.lean:149`: (a) „§ 17 und § 29a stehen nicht in Z 2 und Z 3“ ist für § 29a falsch: Z 3 nennt „22 bis 31“. (b) § 42 Abs 3 Satz 5 und 6 knüpfen die zwei Fälle des § 29a an zwei Zeitpunkte (angefochtener Beschluss; Beschluss des Gerichts, die Unterbringung für unzulässig zu erklären); das Modell nimmt für beide den ersten.
14. **Klasse 4**, Rechtsprechungsangaben: `UbG/Polizei.lean:55` „nicht durch Rechtsprechung zur neuen Fassung bestätigt“: LVwG NÖ M-48/001-2025 prüft auch für Z 1 und Z 6 zuerst § 3 Z 1 (Punkte 5.2.2 bis 5.2.5), stützt also die Lesart. Nicht erwähnt ist LVwG NÖ LVwG-M-29/001-2026 (18. August 2026, Z 1: ohne Erhebung zur Wartezeit rechtswidrig; 60 km reichen allein nicht). `UbG/Behandlung.lean:36`: zu RS0076093 („Das Gesetz definiert … nicht“) fehlt, dass heute § 2 Abs 3 Z 15 die besondere Heilbehandlung definiert.
15. **Klasse 4**, Fragen und veraltete Verweise: `Fragen/Unterbringung.lean:72` sagt ‚ernstliche Gefahr‘ statt Gefahr im Sinn des § 3 Z 1 (krankheitsbedingt, ernstlich und erheblich). `:32` („das Modell rechnet das nicht“, § 11 Z 2) und `UbG/Aufnahme.lean:39`, `:96` (§ 9 Abs 3 ‚nicht modelliert‘) stimmen mit diesem Paket nicht mehr.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| beschraenkung | § 1 Abs 2 | stimmt |
| aufnahme | § 6 Abs 1 | stimmt |
| dokumentation | § 6 Abs 2 | stimmt |
| hinweise | § 6 Abs 3 | stimmt |
| verstaendigung (§ 6) | § 6 Abs 4 | stimmt (kein Widerspruch im Text) |
| abs1, abs2 | § 9 Abs 1, 2 | stimmt |
| abs3 | § 9 Abs 3 | Z 1 bis Z 6 stimmen; Z 1/Z 6 mit Gründen des Abs 1 als vertretbare Lesart; Z 2/Z 3 Bool (10); sieben Tage genau zählt |
| abs4 | § 9 Abs 4 Satz 1, 2 | Befund 9 |
| vorabverstaendigung | § 9 Abs 4 Satz 3, 4 | stimmt |
| abs5, abs6 | § 9 Abs 5, 6 | stimmt |
| sonstAufgenommen, aufVerlangenUntergebracht | § 11 | stimmt |
| namhaftmachung | § 13 Abs 1 | Befund 3 |
| kundmachung | § 13 Abs 2 | stimmt |
| wunsch, unterrichten, auskunft | § 15 | stimmt |
| vollmachtVerstaendigung | § 16 Abs 1, 3 | stimmt |
| vereinNebenVertreter | § 16 Abs 2 | stimmt, Durchreiche (10) |
| vertrauensperson, information | § 16a | stimmt |
| gerichtVerstaendigen | § 17 | stimmt |
| gegenstand | § 18 | stimmt |
| mindestzahlSachverstaendige, sachverstaendigenpflichten | § 22 Abs 1 | stimmt (Minderjährige: § 40c Abs 4 fehlt) |
| ladungEmpfaenger, gutachtenEmpfaenger | § 22 Abs 2, 3 | stimmt |
| ermittlungen | § 23 | stimmt, Konstante (10) |
| vorVerhandlung | § 24 | stimmt |
| oeffentlichkeit, auskunftspersonVernehmen, stellungnahmeGelegenheit | § 25 Abs 1, 2 | stimmt |
| videoverhandlung | § 25 Abs 3 | Voraussetzungen und 14. Juli 2023 stimmen |
| ausfertigungsFrist, rekursEntscheidungsFrist | § 27 S 1, § 29 Abs 1 | Befund 8 |
| zustellEmpfaenger | § 27 S 2 | stimmt |
| ergaenzung, rekursVideo, abs3 (§ 29) | § 29 Abs 2, 3 | stimmt |
| revisionsrekurs | § 29a | Befund 13 b |
| vorFristablauf | § 31 Abs 1 | stimmt |
| abwaegung | § 32a | Wortlaut stimmt, Geltung: Befund 1 |
| gespraech, behandlungsplan, betreuungBemuehen | § 32b Abs 1 bis 3 | stimmt |
| verstaendigung (§ 32b) | § 32b Abs 4 | stimmt, Lesart zum Erwachsenenvertreter vertretbar |
| kontaktArt, foermlichkeitKontakt | § 34 | stimmt |
| gerichtlicheKontrolle | § 34 Abs 2 S 3, § 34a S 3 | stimmt |
| sonstigesRecht, foermlichkeitSonstige | § 34a | stimmt (Minderjährige: Befund 2) |
| verhaeltnis | § 35 Abs 1 S 2 | Durchreiche (10) |
| erlaeuterung, unterstuetzung | § 35 Abs 2, 3 | stimmt |
| zustimmung | § 36 | Befunde 2, 6 |
| gericht | § 36a Abs 1 | für Volljährige stimmt Z 1 bis Z 3; Befund 2 |
| ersetztZustimmung | § 36a Abs 2 | stimmt |

## Zusatzfragen

1. **Übergang:** Zuordnung je Paragraph nach Z 2 / Z 3 passt für §§ 6, 9, 11, 13 bis 16a, 18, 22 bis 36a; § 16a steht wirklich nur in Z 3; § 1 und § 17 richtig; § 29a Befund 13, § 32a Befund 1, gemischte Fälle Befund 7. Grenztage 30. Juni/1. Juli und 13./14. Juli stimmen. Zwei Ränder ohne Befundnummer: Eine Vorführung ohne folgende Unterbringung hat keinen ‚Beginn der Unterbringung‘ (das Modell gäbe offen, obwohl § 9 neu seit 1. Juli 2023 gilt); § 25 Abs 3 wird zusätzlich an Z 3 gebunden, obwohl Abs 6 nur das Inkrafttreten nennt.
2. **§§ 1, 6:** in Ordnung.
3. **§§ 9, 11:** Befunde 4, 9, 14. Abs 3 Z 1 und Z 6 mit Abs 1: tragfähig. ‚Ausgeschlossen‘ ohne Fall: trägt (§ 8 Abs 1 „nur dann“, LVwG NÖ M-48/001-2025). Verhältnismäßigkeit nur über das gelindere Mittel; Fesselung (VwGH Ra 2021/11/0084) steht nur im Kopf.
4. **§§ 13 bis 16a:** Befund 3. Ende der Vertretung (§ 14 Abs 3) und gesetzlicher Vertreter gehören zu § 14 (nicht Paket); Minderjährige (§ 40b) fehlen (Befund 2).
5. **§§ 17 bis 31:** Befunde 8, 13. Sachverständige, Video, Antrag stimmen; Rekursrecht und aufschiebende Wirkung liegen in `UbG.Kontrolle`.
6. **§§ 32a, 32b:** Befund 1; Verständigungen stimmen.
7. **§§ 34, 34a:** stimmt für Volljährige; Begründung, Mitteilung und gerichtliche Kontrolle sind vorhanden.
8. **§§ 35 bis 36a:** Befunde 2, 5, 6.
9. **OGH zur alten Fassung:** überall als ‚alte Fassung‘ gekennzeichnet; RS0076093 Befund 14; RS0132534 verweist auf den Notfallweg des § 37, heute steht dafür § 36a Abs 1 Z 2 (die Spannung nennt nur den Kern).
10. **Zu sicher:** Befunde 2, 6, 8, 9.
11. **Fragen:** Befunde 4, 5, 15. Alltagssprache und Länge sonst gut; kein Widerspruch zu den vorhandenen außer dem veralteten Satz (15).
12. **Nicht modelliert:** Begründungen zu p1, p6 Abs 1 S 1, p13, p25 Abs 1 S 3, p31 Abs 2, p32a S 2, p32b Abs 1 S 1, p35 Abs 1 S 1 tragen. Durchreichen: Befund 10. Kein gelesener Text ändert ein Ergebnis außer den oben genannten.
13. **Ergebnisarten:** Befunde 8, 9, 10; `Zeitlich` und `none` sonst sauber; kein Umkehrschluss ohne ‚nur‘ gefunden; Tage vor dem 1. Jänner 2000 spielen wegen der Weiche 2023 keine Rolle.
14. **@key:** an jeder Stelle steht eine Definition; bloße Durchreichen: Befund 10; `p32b/abs1/satz2` nur als Konstante zu `untergebracht`.
15. **Rechtsprechung:**

| Nummer | passt / nicht |
|---|---|
| RS0131240, RS0107537 | passt (RS0107537 betrifft § 10, nicht § 1 selbst) |
| RS0114872, RS0114881 | passt |
| VwGH Ra 2023/11/0166, Ra 2021/11/0084, 2006/11/0086 | passt |
| LVwG NÖ M-48/001-2025, Bgld E 263/07/2025.017/007 | passt; Lesart-Satz dazu Befund 14 |
| RS0133299, RS0133300 | passt |
| RS0130609, RS0112039, RS0075967, RS0075972 | passt |
| RS0076090, RS0009304, RS0134505 | passt |
| RS0125675, RS0126975, RS0131751, RS0131752 | passt |
| RS0123594, RS0130547, RS0132534, RS0135505 | passt (RS0135505 ohne Folge im Code: Befund 6) |
| RS0076093 | passt zur alten Fassung; Befund 14 |

16. **Widersprüche:** keine zu HeimAufG, ABGB, AußStrG, SPG, StGB gefunden (nur gesucht, nicht Satz für Satz verglichen), außer PatVG (6) und den veralteten Verweisen (15). Bestehende Ergebnisse gegen `main` unverändert; in `Fragen.Unterbringung` nur Importe und drei neue Sätze.

## Werkzeuge

* stellen `--streng`: 59/59 Absätze, 106/106 Sätze; 0 Fehler, 0 Warnungen.
* hinweise: 0 Fehler, 0 Hinweise; 22 Rechtssatz-Zitate geprüft.
* zitate_gate: keine Meldung zu den elf neuen Modulen. kernlogik (ganzes Repo): 0 harte Verstöße, 2 Warnungen, nicht aus diesem Paket.
* doppelte-saetze, spannung-namen: keine Meldung zu den neuen Modulen.
* mutiere: nicht gelaufen (Vorgabe); kein JSON-Bericht. Laut Paketbericht überleben 8 (Geltung), 11 (Polizei) und je 1 in Behandlung, Rechte, Verfahren, Vertretung; nicht nachgeprüft.
* Grenztests: fehlt die umgekehrte Richtung in `Geltung.beides` (7); sonst vorhanden.

## Satz für Satz

§ 1 ok; § 6 ok; § 9 (9, 10); § 11 ok; § 13 (3); § 15 ok; § 16 (10); § 16a ok; § 17 ok; § 18 ok; § 22 ok; § 23 (10); § 24 ok; § 25 ok; § 27 (8); § 29 (8); § 29a (13); § 31 ok; § 32a (1); § 32b ok; § 34 ok; § 34a (2); § 35 (10); § 36 (2, 6); § 36a (2); § 42 (7, 13).

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Bau, kein Gate, keine Mutation, keine Webseite. Materialien, VwGH-Treffer zu §§ 11, 18, 29 und die übrigen LVwG-Volltexte zu § 9 nicht gelesen; § 37 und Paket 2 nicht. Ob alle Novellen seit 2023 (BGBl. I Nr. 77/2023) je Paragraph an der Fassungsliste vollständig sind, nur über § 42 geprüft, nicht an jeder Fassungsliste. RIS-Schreibfehler: keine aufgefallen.

## Zahl je Klasse

Klasse 1: 5 (1 bis 5). Klasse 2: 4 (6 bis 9). Klasse 3: 1 (10). Klasse 4: 5 (11 bis 15).

1. § 32a ist nicht neu. 2. Minderjährige fehlen ohne Hinweis. 3. § 13: erfundene Schulungsvoraussetzung. 4. Polizeifrage: Bericht, Gründe, Maßnahmenbeschwerde. 5. Medikamentenfrage: ohne Vertreter, Gericht auf Verlangen. 6. Patientenverfügung. 7. Gemischter Übergang einseitig. 8. Gerichtsfrist trotz offen fest. 9. Zwang ohne zulässige Vorführung. 10. Durchreichen. 11. Spannungen ohne Art. 12. Keine Befunde in den Köpfen. 13. § 29a Übergang. 14. Rechtsprechungsangaben. 15. Fragen und veraltete Verweise.

**Urteil: nach kleinem Fix** (vor dem Merge 1 bis 7 beheben; 2 als Eingabe oder klar ausgewiesene Einschränkung).

## Erledigung

Alle 15 Befunde wurden am Normtext geprüft; alle tragen.

1. § 32a: galt mit demselben Inhalt seit 1. Juli 2010 (Fassung 2010 mit „Kranke“), § 32b ist neu. `abwaegung` rechnet ab diesem Tag, der Satz
   im Kopf ist berichtigt. Andere Angaben ‚neu seit …‘ in den elf Köpfen gab es nicht.
2. Minderjährige: neuer Ausgang `Zeitlich.paragraf40ff` mit Eingabe `volljaehrig` bei §§ 22, 34, 34a, 36, 36a, dazu bei § 33
   (`Beschraenkung.pruefe`, nur mehrere Räume oder Bereiche). §§ 13 bis 16a und § 35 ändern die §§ 40 ff nicht; § 37 gilt im Eilfall
   unverändert.
3. § 13: `uebtVertretungAus := namhaftGemacht`; die Schulung bleibt Voraussetzung der Namhaftmachung (`zulaessig`).
4. Polizeifrage neu: Voraussetzungen der Ausnahmen, kein Einsichtsrecht, Maßnahmenbeschwerde binnen sechs Wochen (an `VwGVG.Beschwerde`
   angeschlossen), daneben das Unterbringungsgericht.
5. Medikamentenfrage: Fall ohne Vertretung, Verlangen nach § 36a Abs 1 Z 3, Annahmen volljährig und keine Patientenverfügung.
6. Patientenverfügung: Eingaben `patientenverfuegung` und `unangewendet`, `ablehnungAus` schließt an `PatVG` an. Aus RS0135505 (OGH
   7 Ob 78/25h gelesen) folgt: Die Verfügung wirkt auch bei § 36 Abs 3 und bleibt nur nach Abwägung bei ernstlicher und erheblicher
   Fremdgefährdung unangewendet. Zu § 37 sagt die Entscheidung nichts; das bleibt Wortlautfrage für Paket 2 (§ 12 PatVG).
7. Übergang: Jede der beiden Anordnungen des § 42 Abs 5 genügt, in beiden Richtungen; als Lesart mit Gegenlesart ausgewiesen. § 9 wird nach
   dem Tag der Amtshandlung beurteilt, § 25 Abs 3 nur nach Abs 6 (§ 29 Abs 2 Satz 3 ebenso).
8. Gerichtsfrist: `UbG.Fristen` verschiebt auch Fristen des Gerichts; dieselbe Antwort, als gewählte Lesart mit Grenztest.
9. § 9 Abs 4: Zwang nur, wenn die Vorführung nach Abs 2 oder Abs 3 zulässig ist.
10. Durchreichen und Konstanten: `vereinNebenVertreter`, `ermittlungen`, `ergaenzung`, `auskunftspersonVernehmen` gestrichen
    (`@nicht-modelliert`); `verhaeltnis` und `betreuungBemuehen` rechnen jetzt eine Folge. Wertungen statt `Bool`: Entscheidungsfähigkeit,
    besondere Heilbehandlung, die Annahmen nach § 9 Abs 3 Z 2 und Z 3, der Grund für die Annahme (§ 11), die Krisensituation (§ 25 Abs 3).
11. Spannungen: zwei mit Art (Öffentlichkeit, Patientenverfügung), die übrigen als Wortlautfragen.
12. Jeder Kopf hat Befundzeilen mit Satzname.
13. § 29a: zwei Zeitpunkte mit beiden Grenztagen.
14. LVwG NÖ M-48/001-2025 und M-29/001-2026 eingeordnet; RS0076093 mit Hinweis auf § 2 Abs 3 Z 15.
15. Fragen und `UbG/Aufnahme.lean` berichtigt.

**Offen für Paket 2:** die §§ 37 bis 47 selbst. Bei Minderjährigen ändern auch § 40b (Verfahrensfähigkeit) und § 40c Abs 1 und 3 (zweites
Zeugnis, Anhörung) Stellen der älteren Module `Aufnahme` und `Kontrolle`, die dieser Fix nicht anfasst.

**Geänderte veröffentlichte Ergebnisse:** nur `UbG.Beschraenkung.pruefe` (Eintrag in `CORRECTIONS.md`).

**Mutation:** 395 gültige Mutanten, 369 getötet, 26 überlebt (nur vertauschte Argumente und Beispieldaten); Tabelle im Paketbericht.

**Prüfungen:** geänderte Module und `Fragen.Unterbringung` mit `--wfail`; Quellenprüfung ohne Selbsttests, Hinweise, Stellen (streng),
Zitat-Gate, Kernlogik, Hash-Gate, RIS- und Gesetzestests grün. Kein Gate. Ein Vollbau wurde durch einen Fehler im Befehl (leere Zielliste)
begonnen und nach rund zehn Minuten abgebrochen.

## Gate

Volles Gate am 24. Dezember 2026 auf `a08eb1149`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
