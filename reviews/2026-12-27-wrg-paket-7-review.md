# Review WRG 1959 Paket 7 (§§ 118 bis 146, Art 2, 31, 32, Anlagen), `git diff main...wrg-7`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, nur gelesen. Nichts gebaut: Grenzbeispiele sind aus den Definitionen von Hand gerechnet, nicht kompiliert.

Pfade: `H138` = AustrianLawLean/WRG/Herstellung138.lean, `D138` = …/DiagrammOhneBewilligung138.lean, `S` = …/Strafen.lean, `G` = …/Gewaesseraufsicht130.lean, `W` = …/Wasserbuch124.lean, `Z` = …/ZwangsrechteUeberpruefung118.lean, `U` = …/Uebergang139.lean, `F` = AustrianLawLean/Fragen/IllegalGebautWasserbuchUndStrafe.lean.

## Befunde

### K1 (falsches Rechtsergebnis)

**K1-1. Wer einen fremden Schwarzbau behält und nutzt, ist selbst Übertreter. Baum, befunde und Frage sagen das Gegenteil.**
Stellen: D138:56/125–126/155 (Blatt `nichtGegenSie`: „KEIN Auftrag an Sie nach § 138 Abs 4; der Erbauer bleibt verpflichtet“), D138:98–99 (erste Frage nur „Haben Sie selbst gebaut oder bauen lassen?“), site/befunde.md:188, F:22 (letzter Satz „Für eine von ihr gebaute Anlage sieht Abs 4 keine Rechtsnachfolgerhaftung vor.“), H138:56–67 (Spannung).
Norm (§ 138 Abs 1 Satz 1): „derjenige, der die Bestimmungen dieses Bundesgesetzes übertreten hat, wenn das öffentliche Interesse es erfordert oder der Betroffene es verlangt, von der Wasserrechtsbehörde zu verhalten“.
Rechtsprechung: Aufrechterhaltung und Nutzung eines konsenslosen Zustandes ist selbst eine Übertretung: VwGH 2004/07/0065 (Rechtssatz X06, erster Satz), Ro 2015/07/0007 (J04), 2000/07/0023; ebenso weitere Entscheidungen (2003/07/0132, 97/07/0054, 93/07/0074). OGH RS0082388: der Eigentümer muss sich Neuerungen eines früheren Eigentümers zurechnen lassen, „die er aufrecht erhält, also wissentlich bestehen läßt“; das ist eine primäre Verantwortlichkeit. Nach 2000/07/0023 reicht bloß passives Bestehenlassen nicht; Erhaltung oder Nutzung genügt.
Folge: Wer ein Haus mit konsenslosem Steg oder Wehr kauft und ihn nutzt, bekommt laut Baum „kein Auftrag an Sie“. Tatsächlich kann der Auftrag nach Abs 1 oder 2 an ihn gehen, ohne die Schranken des Abs 4.
Die Spannung in H138 zitiert von 2004/07/0065 nur den zweiten Halbsatz („nicht (allein) wegen der … Verhaltensweisen“). Der erste Satz desselben Rechtssatzes sagt, dass Aufrechterhalten und Nutzen Übertretung bleibt. Der behauptete Widerspruch zum OGH besteht so nicht.
Vorschlag: im Baum nach „selbst gebaut?“ die Frage „Behalten und nutzen Sie die Anlage selbst?“ (ja → wie selbst gebaut); befunde.md:188 und die Antwort in F:22 entsprechend; Doc von `Uebertretung`/`auftrag` (H138:102, 140) und `Person` um diesen Fall ergänzen; Spannung berichtigen oder streichen; Grenzsatz als Beispiel.

### K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

**K2-1. `fortbestand142` lässt die versäumte Jahresfrist offen, obwohl der VwGH entschieden hat.** U:170–174; Test U:280–281.
Norm (§ 142 Abs 1): Eintragung oder Ansuchen binnen Jahresfrist. VwGH 92/07/0115 (im Kopf U:24 selbst zitiert): nicht rechtzeitig angemeldete Nutzungen sind seit 1.5.1960 konkrete Neuerungen nach § 138. `fortbestand142 .ja .ja .nein none` und ein Antrag vom Jahr 2000 geben `offen`. Falsche Beruhigung. Vorschlag: nach dem 2.5.1960 (1.5.1960 war ein Sonntag) oder ohne Antrag `nein`; nur der 2.5.1960 darf offen bleiben. Den Satz U:281 anpassen.

**K2-2. `ersatzRechtzeitig` liefert bei Außerkrafttreten im Frühjahr 2020 (und davor) für jeden späten Tag `offen`.** Z:202–207; Tests Z:272, 283–284.
Norm (§ 122 Abs 8 Satz 2): „binnen drei Monaten nach Außerkrafttreten“. Außerkrafttreten 15.1.2020, Antrag 2026 → `offen`. Die COVID-Unterbrechung oder -Hemmung verlängert höchstens um wenige Wochen. Vorschlag: `offen` nur bis zu einem festen spätesten Fristende, danach `nein`; Grenzbeispiel.

**K2-3. § 134a Abs 3: `abstand134aZulaessig` übersieht die Richtlinie und die Behördenvorschreibung.** G:219–220; Spannung G:44–53; Befund G:40.
Norm: „in Zeitabständen von mindestens fünf Jahren …, sofern die zuständige Behörde nicht unter Bedachtnahme auf besondere Umstände kürzere Zeitabstände vorschreibt.“ Art 16 Abs 2 der Richtlinie 2010/75/EU (nachgelesen): „mindestens alle fünf Jahre für das Grundwasser und mindestens alle zehn Jahre für den Boden …, es sei denn diese Überwachung erfolgt anhand einer systematischen Beurteilung des Verschmutzungsrisikos“. Unionsrechtskonform ist also „höchstens fünf Jahre Abstand“; der Vorbehalt „kürzere“ passt nur dazu. Der Befund „unklar“ ist damit nicht haltbar; „Rechtsprechung: Keine dazu gesucht“ ersetzt die Richtlinie nicht (eigene Suche: ein Treffer, 2006/07/0112, zur Sache nichts). Außerdem: 36 Monate trotz behördlich vorgeschriebener kürzerer Abstände bleiben `offen`, die Vorschreibung ist gar keine Eingabe. Vorschlag: Richtlinie nennen, Lesart B als unionsrechtskonform rechnen oder die Offenheit damit begründen; Satz 2 (Risikobeurteilung) als Grenze nennen.

**K2-4. `revisionWirdWeitergefuehrt` sagt `nein` für alle anderen Revisionen.** U:245; Test U:312.
Norm (§ 145 Abs 15 Satz 5): das anhängige Verfahren einer anerkannten Umweltorganisation „ist weiterzuführen, auch wenn …“. Über andere Revisionen sagt der Satz nichts; `nein` ist ein Umkehrschluss. Vorschlag: außerhalb des Tatbestands `offen` oder die Funktion als „greift die Sonderregel?“ benennen. Gleiches Muster, schwächer: `parteistellungBleibt` (U:221) `nein` für abgeschlossene Verfahren und nicht anerkannte Organisationen.

**K2-5. Zulässiger, dann abgewiesener Antrag: Die Beseitigung fehlt.** H138:198–202 (`zulaessigerAntrag` → erfüllt), F:15, site/befunde.md:187, D138:153.
Nach VwGH Ra 2026/07/0073 (L01) und 2011/07/0112 (X01) verlangt das öffentliche Interesse die Beseitigung, wenn der Antrag abgewiesen wird. „Muss er weg? Nein, nicht in jedem Fall“ und die Schlagzeile zum Antrag verschweigen das: Der Alternativauftrag ist erfüllt, der Teich muss bei Abweisung trotzdem weg. Vorschlag: ein Satz in Frage und befunde, Hinweis am Doc.

**K2-6. „Welche Wasserrechte hängen an einem Grundstück? Ja, das geht im Wasserbuch.“** F:35.
Norm (§ 124 Abs 2 Z 1, Abs 5): Die Evidenz führt jedenfalls nur Rechte nach §§ 9, 10, 32, 32b und aus der Deponiebewilligung; andere und bewilligungsfreie Nutzungen nur, wenn eine Verordnung das anordnet (Abs 5, „geboten“, bei bewilligungsfreien nur über Antrag). Nicht alle Rechte an einem Grundstück stehen also drin (etwa Dienstbarkeiten, Bewilligungen nach § 38 ohne Verordnung). Falsche Beruhigung für Käufer. Außerdem passt „Ja“ nicht auf eine Wo-Frage, und der Satz (`evidenzAngaben.length = 7`, `giltAlsRichtig`) deckt weder Einsicht (§ 126 Abs 1, im Kopf @nicht-modelliert) noch die Zuständigkeit (§ 124 Abs 1, ebenso). Vorschlag: „Im Wasserbuch … Dort stehen nicht alle Rechte: …“; Satz für Einsicht oder Antwort kürzen.

**K2-7. `kostenersatz` lässt die Voraussetzung „Sachfälliger/Gegner“ weg.** Z:220–227.
Norm (§ 123 Abs 2): in anderen Angelegenheiten hat der Sachfällige dem Gegner die Kosten zu ersetzen (VwGH 2007/07/0050, im Kopf selbst zitiert). `kostenersatz .nein .ja = nachBilligemErmessen` gilt für jeden Antragsteller, auch den Unterlegenen ohne Gegner. Vorschlag: Eingabe `antragstellerObsiegtGegenGegner` oder Ergebnis umbenennen.

**K2-8. `betretenBefugt`, `zwangsZutritt`, `grundwasserAufBahngrund`, `ausfuehrungsanzeigeVollstaendig` geben `ja` aus unvollständigen Bedingungen.** G:184, G:188; W:187; Z:167.
`betretenBefugt` fehlt der Zweck (Messungen, Untersuchungen, Wasserproben) und die Zuständigkeit; `zwangsZutritt` hat weder „erforderlich“ noch den Zweck aus Satz 1 und kann ohne beide `ja` sagen; `grundwasserAufBahngrund` fragt nicht, ob auf Bahngrund, für Bau- und Betriebszwecke und von einer Eisenbahn in Zuständigkeit der Eisenbahnbehörde (§ 127 Abs 2), liefert aber „im Eisenbahnverfahren“; `ausfuehrungsanzeigeVollstaendig` lässt bei Abweichungen Plan und Bestätigungen genügen, ohne zu fragen, ob sie geringfügig und unschädlich sind (§ 121 Abs 5 Z 2). Vorschlag: Eingaben ergänzen oder im Doc und Namen sagen, was geprüft wird.

**K2-9. `tatbestandsliste` trägt rund 47 @key, rechnet aber keine Regel; fünf Kurztexte sind falsch oder zu weit.** S:213–227.
Z 11 „Staumaß nicht hergestellt“ (es fehlt „oder erhält“); Z 24 ohne „ohne Zustimmung“; Abs 2 Z 1 „ohne Bewilligung benutzt“ (es fehlen Errichten, Ändern, Betreiben und „entgegen einer solchen“); Abs 3 Z 9 „Wasserhaushalt erheblich geschädigt“ ohne „in den Fällen des Abs. 2 Z 1 oder 2“ (dadurch viel weiter: Höchststrafe für jede Schädigung). Vorschlag: Texte berichtigen; in `stellen.py`-Sinn nicht als modelliert zählen, sondern Kopfhinweis „nur Verzeichnis“.

**K2-10. Herstellung138 und Verunreinigung31 entscheiden denselben Satzbau verschieden.** H138:225–229, 70–78.
Norm (§ 138 Abs 4): „wenn er der Ablagerung zugestimmt oder sie freiwillig geduldet und ihm zumutbare Abwehrmaßnahmen unterlassen hat“. Siehe Frage 1. H138 wählt eine Lesart im Code (AGENTS.md: offene Lesarten nicht im Code entscheiden).

**K2-11. `giltAlsBewilligt`: verspätete Anzeige ohne Nachweis → `offen`, gar keine Anzeige → `nein`.** U:255–259. Beides ist „keine rechtzeitige Anzeige und kein Nachweis“. Vorschlag: gleich behandeln oder den Unterschied begründen.

### K3 (fehlende Prüfung)

1. **Alte, als bewilligt geltende Anlagen fehlen im Baum und auf der Seite** (D138:10–15, F:29): § 142 und Art 2 Abs 3 (vor 1.10.1997 bestehende Anlagen, BautenAmWasser38 kennt Art 2 Abs 3 nicht). Ein Hinweis „Sehr alte Anlagen können als bewilligt gelten“ verhindert falschen Alarm.
2. **Die Strafe fehlt im Bild** (D138:15 nennt sie nur in den Grenzen): neben der Beseitigung droht Strafe nach § 137; am Bild ein Satz.
3. **`anfechtung145` hat keine Eingabe `anerkannt`** (U:234); Abs 15 Satz 3 gilt nur für nach § 19 Abs 7 UVP-G anerkannte Umweltorganisationen.
4. **`beschwerdeBisNachZustellung145` verschiebt das Fristende nicht** (U:241): vier Wochen nach Zustellung können auf Ostermontag fallen (§ 33 Abs 2 AVG); die Funktion nennt dann einen zu frühen Tag ohne Hinweis.
5. **Keine Fassungssperre** bei Funktionen in W (alle), `anwendbarerAbsatz`, `verwaltungsstrafbar`, `mitverantwortlich` (S:246–267): sie antworten für jeden Zeitpunkt.
6. **`verwaltungsstrafbar`** (S:260): Name verspricht mehr; Verschulden, Verjährung nicht geprüft. Besser `nichtGerichtlichVerdraengt`.
7. **Berechenbare, folgenreiche Stellen nur @nicht-modelliert:** § 118 Abs 1 Satz 4 (Aufhebung der Enteignung bei nicht rechtzeitiger Leistung), § 130 Abs 1 Z 5/6 Satz 2 (Kostentragung), § 134 Abs 5 Satz 1 (Befund vorlegen; mit § 137 Abs 1 Z 22 verbunden), § 126 Abs 4 (Berichtigung von Amts wegen).

### K4 (Text)

1. Z:32 Zitat VwGH 2003/07/0048 vertauscht: Kopf »so ist zu verfahren, dass …«, der Rechtssatz sagt „ist so zu verfahren, dass …“. `tools/zitate.py` meldet „OK“, weil zitierte Dokumente nicht im `.ris-cache` liegen (»…« bleibt ungeprüft).
2. site/befunde.md:188: fett „Als Käuferin haften Sie für abgelagerten Schutt“ steht ohne Bedingungen (Kenntnis, öffentliches Interesse, Verursacher nicht greifbar, nur ersatzweise). Falscher Alarm. Vorschlag: „Für abgelagerten Schutt können Sie als Käuferin unter Bedingungen haften …“.
3. F:29: Der Satz beweist nur den Teil zur Verfolgungsverjährung, nicht die erste Aussage zur Beseitigung (VwGH 99/07/0136 trägt sie; als Zitat in die Antwort oder den Doc).
4. D138:153 „was folgt, sagt Abs 2 nicht“: die Rechtsprechung sagt es (Beseitigung, siehe K2-5); für Laien so nicht hilfreich.
5. `berichtigungMoeglich` (W:155) sagt `nein` bei strittigem Recht; „kann beantragen“ bleibt, richtig ist „nicht in diesem Verfahren klärbar“ (VwGH 97/07/0077). Doc/Name anpassen.
6. VwGH Ro 2014/07/0105 (J03) zur Haftung des früheren Eigentümers (endet mit Veräußerung) stützt `frueherer → nicht`, ist in H138 nicht genannt.

## Fragen des Auftrags

**0. Eigenes Paket, Stand.** Paket kommt aus eigenem Autoren-Agenten ohne vorheriges Review. In stand/WRG-10010290.json ging gegenüber der Merge-Basis keine Dokumentnummer verloren; alle NOR aus den sieben Modulköpfen stehen darin; die entfernten Zeilen sind nur Umsortierungen. § 120a gilt laut RIS noch nicht bzw. ohne Text, § 129 ohne Text, § 135 aufgehoben.
@key ohne (volle) Rechnung: `tatbestandsliste` (K2-9), `bestandteile`/`evidenzAngaben` (W:104–125, 13 @key auf Listen), `weitereZustaendige` (Z:178, Konstante), `verstaendigungNoetig` (@key § 130 Abs 3 Satz 2 nur zur Hälfte).

**0b. Häufige Fehler.** Vergessene zweite Bedingung: K2-7, K2-8. und/oder vertauscht: keine gefunden. `ja` aus nur notwendiger Bedingung: K2-8, `juristischeAufsichtGeeignet` (Z:143, gering), `enteignungVollziehbar` (Z:125: `ja` allein aus gütlicher Einigung; das ist nur die Ausnahme vom Aufschub, gering). `nicht erfüllt`, wo keine Pflicht: keine gefunden. Zu weites `nein`: K2-4. Wertungen als Bool: nur unbedenkliche (`flusskraftwerk`, `getilgt`, `beschwerdeAnhaengig`). Unmögliche Eingaben entschieden: `lastGehtDirektUeber 0` → none (richtig). Antworten vor der gelesenen Fassung: K3-5. Fristbeginn vor 2000: keine gefunden (§ 142 ist materielle Altfrist, siehe K2-1). Konstanten/Eingabe als Ergebnis: siehe oben; die vielen `a.und b` sind geprüft, die lückenhaften stehen in K2-8. Pauschale @nicht-modelliert: keine; einzelne siehe K3-7.

**1. Herstellung138.** Abs 1, 2, 3, 6 stimmen; Abs 4 stimmt bis auf die Lesart. VwGH 2000/07/0023 (ganz gelesen, zu § 138 Abs 4 idF 1990/252, Wortlaut heute gleich): Die Aussage zur Zustimmung ist eine Nebenbemerkung („könnte … nur dann haftungsbegründend wirken, wenn der Verursacher … nicht verhalten werden könnte“), sie nennt eine notwendige Bedingung. Aufgehoben wurde wegen fehlender Feststellungen und weil die Zustimmung als Primärhaftung behandelt wurde; ob zur Zustimmung noch unterlassene Abwehr gehört, war nicht zu entscheiden.
Empfehlung: Verunreinigung31 **nicht** ändern. Herstellung138 sollte bei „zugestimmt, Abwehr nicht unterlassen“ ebenfalls `offen` geben (oder die Lesart als solche mit „Nebenbemerkung“ kennzeichnen und mit einem Satz den Unterschied zeigen).

**2. Strafen § 137.** Beträge und Ersatzfreiheit (3 630 € / 14 530 € vier Wochen / 36 340 € sechs Wochen; Abs 1 nach VStG) stimmen; Ziffern vollständig (Abs 1 1–25, Abs 2 1–8, Abs 3 1–11 und „13“), Kurztexte siehe K2-9. „13.“ nach Z 11 steht so im RIS (erstmals NOR40023236, BGBl I 108/2001; RIS merkt „richtig: 12.“).
Abs 4 (Umgehung → Abs 3): stimmt (`anwendbarerAbsatz`). Abs 5: stimmt (`mitverantwortlich`; Satz 2 über Abs 5 Satz 2 im @key, Strafbarkeit ohne bestraften Täter ist keine eigene Eingabe). Abs 6: stimmt (`verwaltungsstrafbar`). Abs 7 Satz 1, 2: stimmt; Satz 3 offen ausgewiesen. Abs 8: zu Recht @nicht-modelliert. Abs 9/10: im geltenden Text keine weiteren Stellen.
Keine veröffentlichten Ergebnisse geändert (im Diff nur Zusätze): keine CORRECTIONS-Zeile nötig.

**3. §§ 130 bis 135.** § 134 Abs 1–4: stimmt (fünf Jahre Höchstabstand, Behörde kürzer: `naechsteBis`). § 134a: K2-3. § 133: `betretenBefugt`/`zwangsZutritt` siehe K2-8. § 132: `vertrauensmangel` stimmt (nie `nein`, Tilgung berücksichtigt). § 131: der Höchstabstand der Talsperrenprüfung (Abs 1 Satz 2) ist nicht gerechnet. § 135 aufgehoben.

**4. §§ 124 bis 127.** Vermutung (§ 125 Abs 4) stimmt; Berichtigung K4-5; Urkunden (Aufbewahrung zehn Jahre) stimmt, ohne Stand; Eisenbahn: Abs 1 stimmt, Abs 2 K2-8.

**5. §§ 118 bis 123.** § 118: `leistungsfristZulaessig` (höchstens zwei Monate), `uebereinkommenZulaessig`, `erlagNoetig` stimmen; Vollzug: Bedingungen vollständig (gütlich oder: kein ordentliches Rechtsmittel und geleistet/sichergestellt/erlegt). § 119: `unkenntnisEinrede` stimmt. § 120: `juristischeAufsichtGeeignet` gering; § 120a: kein geltender Text. § 121: `abweichungGenehmigbar` rechnet zwei Lesarten (richtig), `giltAlsFristgemaess` und `verhandlungNoetig` stimmen, Ausführungsanzeige K2-8. § 122: Abs 1 `einstweiligeBezirk` lässt „die erforderlichen“ weg (gering), Abs 2, 3, 5 stimmen, Abs 8 Ersatzpflicht stimmt, Frist K2-2. § 123: K2-7.

**6. §§ 139 bis 146, Art 2, 31, 32.** § 142 Abs 1: K2-1. Der VwGH (92/07/0115) nimmt als Stichtag der „bisher geltenden Gesetze“ den 1.5.1959, nicht den 1.11.1934; das Modul folgt dem. § 145 Abs 15: Kundmachung BGBl I 73/2018 am 22.11.2018 (BGBl geprüft). Nachgerechnet: vier Wochen ab 23.11.2018 → 21.12.2018 (stimmt); sechs Wochen → 4.1.2019, Freitag (stimmt); Jahresfenster 22.11.2017 (offen) bis 21.11.2018 (stimmt). § 141a, § 143ff, Anlagen: keine Abweichung gefunden. Art 2 Abs 3 (BGBl I 74/1997, in Kraft 1.10.1997, Anzeige bis 1.10.1998): Datum stimmt, K2-11. Art 32 § 15 (alle drei Sätze nachgelesen): stimmt.
Übergangsrecht und Pakete 1–5: Art 2 Abs 3 kann Ergebnisse von BautenAmWasser38 ändern (Altbestand gilt als bewilligt); § 142 die Frage „ohne Bewilligung“ in Herstellung138. Beides ist nicht verknüpft (K3-1).

**7. Diagramm.** Alle Pfade stimmen mit `auftrag`/`eigentuemerHaftung138` überein (laut `baum_wie_modell138`, nicht kompiliert; der Baum ist gegen die Funktionen gelesen). Rechtlich falsch ist der Zweig „nicht selbst gebaut“ (K1-1). Sprache verständlich; „von vornherein“ und „Abs 2“ für Laien schwer. Fehlt: Altanlagen (K3-1), Strafe im Bild (K3-2). Nachträgliche Bewilligung ist im Blatt `alternativ` genannt. SVG nicht angesehen.

**8. Tippfehler für eine Fehlerseite** (nur im authentischen BGBl und redaktionell):

| Stelle | Fehlerseite | Grund |
|---|---|---|
| § 134a Abs 1 („in der eine oder mehrere der in Anhang I … durchgeführt werden“) | ja | steht so in BGBl I 98/2013; „Tätigkeiten“ fehlt |
| § 134a Abs 3 („mindestens fünf Jahren“) | ja | so in BGBl I 98/2013; widerspricht Richtlinie und dem eigenen „sofern … kürzere“ |
| § 145 Abs 12 („2014 Kraft“) | ja | so kundgemacht, offenkundig |
| Art 2 Abs 5 (§ 32b Abs 5, § 33b Abs 5) | ja | BGBl I 74/1997 nachgesehen; § 33b Abs 5 regelt Messmethoden, nicht die Bewilligungspflicht |
| § 130 Abs 3 (Verweis auf § 131 Abs 4) | nein | so im BGBl, aber möglicherweise gewollt (Mitwirkung der Gemeinden); kein klarer Fehler |
| § 137 Abs 3 „13.“ | nein | keine Rechtsfolge; authentischer Text von BGBl I 108/2001 nicht geprüft |

**9. Falsche Beruhigung / falscher Alarm.** Rückbau: K1-1, K2-5. Haftung des Käufers: K1-1, K4-2. Strafe: K3-2; `tatbestandsliste` Abs 3 Z 9 zu weit (falscher Alarm, K2-9). Wasserbuch: K2-6.

**10. Lücken.** §§ 118–146: 339 Stellen, keine ohne Nennung. Ganzes Gesetz (§§ 1–146): 2089 Stellen, 241 ohne Nennung: § 88 Abs 1 lit a–c, § 88d Abs 3 lit a–f, § 93 Satz 1–4, § 95c Satz 1 (Wasserverband87, Paket 5); §§ 98–109 und 111–117 ohne Modul (Paket 6 im Review). Artikel und Anlagen zählt der Bericht nicht; U führt Art 2 (Rest), Art 31, Anlagen 1–7 als @nicht-modelliert.
@nicht-modelliert: überwiegend richtig begründet (Verfahren, Verordnungsermächtigung, Organisation). Ausnahmen: K3-7; § 142 Abs 3 (abgelaufen), Art 2 Abs 3 Satz 2 und Abs 5 sind vertretbar, aber im Kopf sollte der Grund „abgelaufen“ stehen.

**11. site/befunde.md (neu, Z. 186–188).** 186: Antwort klar, richtig; „Ohne Bewilligung“ ohne Altanlagen-Hinweis (K3-1). 187: Schlagzeile richtig, Folge der Abweisung fehlt (K2-5). 188: K1-1 und K4-2. Keine Lean-Namen oder lokalen Pfade.

**12. Zitate.** Alle »…« der sechs Modulköpfe gegen die RIS-Dokumente geprüft (auch Ra/Ro): alle gefunden bis auf K4-1. Einordnung: 2004/07/0065 verkürzt (K1-1); 2000/07/0023 Nebenbemerkung (Frage 1); Ra/Ro 2014/07/0086 sagt auch, dass Abs 2 nur gilt, wenn weder öffentliches Interesse noch Betroffene entgegenstehen (passt zum Modul). Die übrigen sind Rechtssätze, die die zugeschriebene Aussage tragen. `tools/zitate.py` (online): alle Module OK außer S:40 (1 Fehlzitat zu Ra 2021/07/0005, stammt laut Autor von main). „Nichts gefunden“-Vermerke nur stichprobenweise (siehe unten).

**13. Eigene Rechtsprechungssuche (14 Abrufe, Obergrenze).** Treffer mit Folgen: konsenslose Aufrechterhaltung (K1-1), abgewiesener Antrag (K2-5), § 142 Wasserbuch 92/07/0115 und 89/07/0027 (K2-1), Rechtsnachfolger Ro 2014/07/0105 (K4-6), Alternativauftrag Grobprüfung (Ra 2019/07/0044, 2009/07/0178: stützt die Annahme). Ohne Treffer: § 137 Abs 7 (VwGH), § 138 (VfGH), § 126 Einsicht, § 121 Zustimmung; die engen Suchworte sagen wenig. § 134a: nur 2006/07/0112 (nicht zur Frist). OGH zu § 142 und VwGH zu § 122 nicht gesucht.

## Fristen (7b)

- § 122 Abs 8: drei Monate, Ende nach § 33 AVG mit offener Lage, wenn frei; 1.3.2026 → 1.6.2026 (Montag) `ja`, 2.6. `nein`. COVID: K2-2.
- § 145 Abs 15: siehe Frage 6; Zustellungsfrist ohne Verschiebung (K3-4).
- § 142: K2-1.
- § 137 Abs 7: ein Jahr ab Tatende, bei konsensloser Anlage ab Beseitigung: stimmt.
- § 134 Abs 2/3: höchstens 60 Monate; 15.3.2021 → 15.3.2026: stimmt.
- Theoremnamen: `doppelte-saetze` ohne Treffer.

## Wortvergleich (Funktion für Funktion gegen `tools/saetze.py`)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| betroffen | § 138 Abs 6 | stimmt |
| auftrag | § 138 Abs 1, 2 | stimmt im Wortlaut; Aufrechterhaltung als Übertretung nirgends genannt (K1-1) |
| massnahme | § 138 Abs 1 lit a–d | stimmt |
| alternativauftragErfuellt | § 138 Abs 2 | stimmt; Abweisung fehlt (K2-5) |
| sofortmassnahme | § 138 Abs 3 | stimmt |
| voraussetzung, haftungNachArt, eigentuemerHaftung138 | § 138 Abs 4 | Abweichung: Lesart (K2-10) |
| bewilligungsfrei | § 138 Abs 5 | stimmt |
| strafrahmen, abs1–3 | § 137 Abs 1–3 | stimmt (Bestand) |
| tatbestandsliste | § 137 Abs 1–3 | Abweichung (K2-9) |
| rahmenZiffer, ersatzfreiheitHoechstTage | § 137 Abs 1–3 | stimmt |
| anwendbarerAbsatz | § 137 Abs 1–4 | stimmt, ohne Stand |
| verwaltungsstrafbar | § 137 Abs 6 | stimmt, Name zu weit |
| mitverantwortlich | § 137 Abs 5 | stimmt |
| verjaehrungsbeginn, verfolgungsverjaehrt | § 137 Abs 7 | stimmt |
| zustaendigAufsicht | § 131 Abs 1 Satz 1 | stimmt |
| talsperrenPruefbar | § 131 Abs 1 Satz 2, § 134 Abs 7 | stimmt; Höchstabstand fehlt |
| organGeeignet, vertrauensmangel | § 132 | stimmt |
| verstaendigungNoetig | § 133 | stimmt (Halbsatz) |
| betretenBefugt, zwangsZutritt | § 133 | Abweichung (K2-8) |
| pruefpflicht134, naechsteBis, gewo82bGenuegt | § 134 | stimmt |
| befundhaftung | § 134 | Abweichung, gering: Verursachung des Schadens fehlt |
| ausgangsberichtNoetig | § 134a Abs 1 | stimmt |
| abstand134aZulaessig | § 134a Abs 3 | Abweichung (K2-3) |
| anlagenbehoerdeZustaendig | § 134b | stimmt |
| aufsichtsbeitrag | § 136 | stimmt |
| bestandteile, evidenzAngaben | § 124 Abs 2, 3 | Verzeichnis, keine Rechnung |
| inEvidenz | § 124 Abs 2, 5 | stimmt (eine Lesart zu bewilligungsfreien) |
| urkundenMindestBis | § 125 Abs 3 | stimmt |
| giltAlsRichtig | § 125 Abs 4 | stimmt |
| berichtigungMoeglich | § 126 Abs 5 | Abweichung, Text (K4-5) |
| alteintragung | § 126 Abs 6 | stimmt |
| verfahren127 | § 127 Abs 1 | stimmt |
| grundwasserAufBahngrund | § 127 Abs 2 | Abweichung (K2-8) |
| leistungsfristZulaessig | § 118 | stimmt |
| uebereinkommenZulaessig, enteignungVollziehbar, erlagNoetig | § 118 Abs 2–4 | stimmt (gering siehe 0b) |
| unkenntnisEinrede | § 119 Abs 2 | stimmt |
| juristischeAufsichtGeeignet | § 120 Abs 1 | gering: nur notwendig |
| abweichungGenehmigbar, giltAlsFristgemaess, verhandlungNoetig | § 121 | stimmt |
| ausfuehrungsanzeigeVollstaendig | § 121 Abs 5 | Abweichung (K2-8) |
| einstweiligeBezirk | § 122 Abs 1 | gering: „erforderlich“ fehlt |
| weitereZustaendige | § 122 Abs 1 | Konstante, inhaltlich richtig |
| streitVerfuegungMoeglich, inangriffnahmeGestatten, verfuegungWirksam, ersatzpflichtig | § 122 | stimmt |
| ersatzRechtzeitig | § 122 Abs 8 | Abweichung (K2-2) |
| kostenersatz | § 123 | Abweichung (K2-7) |
| konkurrenzWird | § 139 | gering: Satz 4 (höchstens zwei Pflichtige) nicht berücksichtigt |
| lastGehtDirektUeber, satzungVonAmtsWegen | § 139 ff | stimmt |
| eintritt141a | § 141a | stimmt |
| fortbestand142 | § 142 | Abweichung (K2-1) |
| altesRechtBesteht, abgabenfrei, bundesanteil | §§ 142–144 | stimmt |
| parteistellungBleibt | § 145 Abs 15 Satz 1 | gering (K2-4) |
| beschwerdefristBeginnt145, aufschiebendeWirkung145 | § 145 Abs 15, 16 | stimmt |
| anfechtung145 | Abs 15 Satz 3 | Abweichung: `anerkannt` fehlt (K3-3) |
| beschwerdeBisNachZustellung145 | Abs 15 Satz 4 | Abweichung: keine Verschiebung (K3-4) |
| revisionWirdWeitergefuehrt | Abs 15 Satz 5 | Abweichung (K2-4) |
| giltAlsBewilligt | Art 2 Abs 3 | gering (K2-11) |
| entschaedigungsgericht | Art 32 § 15 | stimmt |

## Eigene Grenzbeispiele (von Hand gerechnet)

- H138: `auftrag` am 1.1.2000, Neuerung, kein öffentliches Interesse, Betroffener verlangt → nachAbs1; am 31.12.1999 → none.
- S: `rahmenZiffer 25.4.2017 .abs1 1` → none (Stand 26.4.2017).
- G: `naechsteBis 15.3.2021 (some 72)` → 15.3.2026 (gekappt).
- W: `alteintragung 30.6.1990` → true, `1.7.1990` → false.
- Z: `ersatzRechtzeitig 15.1.2020 1.6.2026` → `offen` (falsch, K2-2).
- U: `fortbestand142 .ja .ja .nein (some 1.1.2000)` → `offen` (falsch, K2-1).

## Werkzeuge

`tools/stellen.py --streng`: 0 Fehler (16 Warnungen BAO). `tools/hinweise.py --nur-fehler`: 0 Fehler. `verify/zitate_gate.py`: kein Fehler (1503 Fehlzitate, Bestand 1581). `verify/kernlogik.py`: 0 harte Verstöße. `verify/check_sources.sh --ohne-tests`: OK. `doppelte-saetze`: keine. Worktree unverändert, kein `.lake`.

## Nicht geprüft

- `lake build`, Mutation, Gate (verboten); Theoreme nicht kompiliert.
- `site/build.py` (Python-Modul `markdown` fehlt): ob eine Gruppe verloren geht, nur am Diff gesehen (zwei Einträge ergänzt).
- Diagramm-SVG nicht angesehen; site/diagramme.md, site/module.md, suche.json nicht zeilenweise.
- `tools/zitate.py --offline` nicht getrennt gelaufen (online gelaufen).
- Modultabellen-Zeilen nur stichprobenweise gegen Satznamen.
- Authentischer Text BGBl I 108/2001 („13.“) und Art 31 (RIS-Anzeige „112/2500“); Anlagenköpfe.
- „Nichts gefunden“-Vermerke nicht einzeln nachgesucht; §§ 143–146 laut Kopf ohne Rechtsprechungssuche, auch hier nicht gesucht.

## Erledigung

Bearbeitet am 27. Dezember 2026 (KI-Agent). Jeden Befund am Normtext geprüft. Alle 25 Befunde tragen.

* **K1-1:** umgesetzt. `Herstellung138.uebertreter` (selbst vorgenommen oder behalten und genutzt); der Baum fragt danach (15 Knoten); befunde, Frage, Befund und Spannung berichtigt. Offen bleibt, ob bloßes wissentliches Bestehenlassen genügt (OGH RS0082388 gegen VwGH 2000/07/0023).
* **K2-1:** `fortbestand142`: Antrag vor dem 2. Mai 1960 `ja`, danach oder keiner `nein`, am 2. Mai offen.
* **K2-2:** `ersatzRechtzeitig`: `offen` wegen des Frühjahrs 2020 nur bis 3. August 2020, danach `nein`.
* **K2-3:** Richtlinie 2010/75/EU Art 16 Abs 2 im Kopf; `abstand134aZulaessig` hat die behördliche Vorschreibung und die Risikobeurteilung als Eingaben und rechnet richtlinienkonform (Auslegung).
* **K2-4:** `revisionWirdWeitergefuehrt` und `parteistellungBleibt` geben außerhalb der Sonderregel `offen`.
* **K2-5:** Beseitigung bei Abweisung in Frage, befunde und Bild genannt.
* **K2-6:** Frage und Antwort neu: Im Wasserbuch stehen nicht alle Rechte.
* **K2-7:** `kostenersatz` verlangt das Obsiegen gegen einen Gegner.
* **K2-8:** die vier Funktionen haben die fehlenden Eingaben.
* **K2-9:** Kurztexte berichtigt; `tatbestandsliste` ist als Verzeichnis gekennzeichnet, die @key stehen bei `rahmenZiffer`.
* **K2-10:** Zustimmung ohne unterlassene Abwehr gibt `offen` (zwei Lesarten); `Verunreinigung31` unverändert.
* **K2-11:** verspätete Anzeige und keine Anzeige werden gleich behandelt.
* **K3-1, K3-2:** Hinweis auf alte Anlagen und auf die Strafe auf der Seite und im Bild.
* **K3-3:** `anfechtung145` hat die Eingabe `anerkannt`.
* **K3-4:** `beschwerdeBisNachZustellung145` verschiebt das Fristende nach § 33 AVG.
* **K3-5:** Fassungssperre (`Option`) in `Wasserbuch124` und den genannten Funktionen in `Strafen`.
* **K3-6:** `verwaltungsstrafbar` heißt `nichtGerichtlichVerdraengt`.
* **K3-7:** alle vier Stellen gerechnet (`aufhebungVerlangbar`, `kostentraeger130`, `befundVorzulegen`, `berichtigungVonAmtsWegen`).
* **K4-1 bis K4-6:** umgesetzt; `berichtigungMoeglich` heißt `berichtigungImVerfahrenKlaerbar`.

**Frage 10 (Lücken in §§ 60 bis 97):** trägt nicht. § 88 Abs 1 lit a bis c und § 88d Abs 3 lit a bis f haben @key in `WRG.Wassergenossenschaft73`, § 93 Satz 1 bis 4 und § 95c Satz 1 in `WRG.Mitgliedschaft80`. `Wasserverband87` bleibt unverändert.

**Fehlerseiten:** neu für § 134a Abs 1 und 3, § 145 Abs 12 und Art 2 Abs 5, gegen das kundgemachte BGBl geprüft.

**Geänderte Ergebnisse:** nur in den neuen Teilen dieses Pakets, daher keine Zeile in `CORRECTIONS.md`.

**Mutation** (nur geänderte und neue Definitionen, `-j 1`; ungültige Mutanten nicht gezählt):

| Modul | gültig | getötet | überlebt |
| --- | --- | --- | --- |
| `Herstellung138` | 8 | 8 | 0 |
| `ZwangsrechteUeberpruefung118` | 48 | 44 | 4 |
| `Gewaesseraufsicht130` | 20 | 20 | 0 |
| `Wasserbuch124` | 34 | 34 | 0 |
| `Uebergang139` | 67 | 67 | 0 |
| `Strafen` | 12 | 12 | 0 |
| `DiagrammOhneBewilligung138` | 33 | 26 | 7 |

Von den vier Überlebenden in `ZwangsrechteUeberpruefung118` ist einer (`und`/`oder` in `ausfuehrungsanzeigeVollstaendig`) seither durch einen ergänzten Fall abgedeckt (gebaut, nicht erneut mutiert). Die drei anderen verschieben Datumsgrenzen in `ersatzRechtzeitig` ohne anderes Ergebnis. Die sieben im Diagramm sind gleichwertig: vertauschte Argumente einer Oder-Verknüpfung, ein nach Abs 1 unbenutztes Argument und verschobene angenommene Erwerbstage.

**Prüfungen:** `lake build --wfail` der geänderten Module und ihrer Aufrufer, `module_erzeugen.py --pruefen`, `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng` (0 Fehler, 18 ältere Warnungen), `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py` ohne Fehler. Kein Gate, kein Vollbau. Das Richtlinienzitat steht in ‚…‘, weil das Zitate-Gate keinen CELLAR-Text kennt.

**Offen und nicht geprüft:** Die Obergrenze von 15 abgerufenen Entscheidungen ist erreicht. Was bei ausgeschlossenem Antrag nach der Grobprüfung (Ra 2019/07/0044, 2009/07/0178) folgt, ist vorsichtig formuliert. Die nicht geprüften Punkte oben (authentischer Text zu § 137 Abs 3 und Art 31, Rechtsprechung zu §§ 143 bis 146) bleiben.
