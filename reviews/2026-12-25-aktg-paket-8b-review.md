# Review AktG Paket 8b (§ 258 bis Art. 8 § 1), Zweig aktg-8b, Commit 96f48aedf

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nach kleinem Fix**. Fünf Befunde sind falsches Recht. Alle sind örtlich und ohne Umbau behebbar.

## Befunde

### Klasse 1: falsches Recht

1. **§ 262 Abs 15 Satz 1 / Abs 22 (`p262/abs22`), AktG/Zwangsstrafen258.lean:157 `fassung258`.** Für Verstöße vom 1. August 2009 bis 1. Jänner 2011 gibt die Funktion `none`, mit der Begründung, § 262 ordne keine Fassung an. Das stimmt nicht: Abs 15 Satz 1 setzt § 258 Abs 1 idF BGBl I 71/2009 mit 1. August 2009 in Kraft. NOR40109417 gilt laut RIS von 1. August 2009 bis 30. Dezember 2010. Richtig wäre `aktraeg2009` für diesen Zeitraum. Die Rechtsfolgen nach § 283 Abs 2 bis 4 UGB aF bleiben offen oder `none`, denn diese Fassung verweist nicht auf § 24 FBG. Die Liste `genannt258 .aktraeg2009` ist schon richtig, wird aber nie erreicht. Kopf, Theorem `fassung258_grenztage` und „Nicht modelliert“ sind mitzuziehen.
2. **§ 262 Abs 10 Satz 3 und 4, Inkrafttreten262.lean:413 `paragraf92_262_10`.** Die Funktion antwortet für jeden Tag ab 2006 ohne Ende, etwa 2030 mit `abs4a2005` oder `abs4Bisher`. Abs 14 Satz 2 ersetzt § 92 Abs 4a aber für Geschäftsjahre nach dem 31. Dezember 2008 (später nochmals Abs 36 und 47). Damit widerspricht sie `paragraf92Abs4a262_14`. Richtig wäre ein Ende mit Abs 14 (danach `none`) oder das Geschäftsjahr als Eingabe.
3. **OGH RS0122606, Inkrafttreten262.lean:396 `paragraf90_262_10`.** Der Rechtssatz betrifft nur ein »am 1.1.2006 bestehendes Aufsichtsratsmandat einer Muttergesellschaft«, also die Doppelfunktion bei einem Tochterunternehmen. Die Funktion nimmt jedes am 1. Jänner 2006 bestehende Mandat von § 90 Abs 1 aus, also auch die Unvereinbarkeit mit dem Vorstandsamt derselben Gesellschaft. Es fehlt die Voraussetzung (Mandat in der Mutter, Funktion in der Tochter).
4. **Fehlende Untergrenzen (`p262/abs13/satz3`, `abs19/satz1`, `abs20/satz1`, `abs24/satz2`, `abs25`, `abs27/satz2`), Inkrafttreten262.lean:471, 477, 495, 543, 584, 605.**
   * `telefax262_19`, `andererWeg262_20`, `internetseiteOhneEintragung262` und `barabfindungsklausel262` geben auch für 1990 `besteht`.
   * `vorschlagspflicht262_27` gibt für eine Hauptversammlung von 2005 `besteht`.
   * `inhaberaktienUebergang262` berechtigt auch an einem Tag vor dem Beschluss.

   Richtig wäre `none` oder ‚nicht geregelt‘ vor dem Inkrafttreten der jeweiligen Novelle, mit Grenztest. Die Daten stehen in `inKraftAb262`.
5. **§ 262 Abs 27 Satz 2 Halbsatz 2, Inkrafttreten262.lean:613 `vorschlagNachBoersenverlust262_27`.** Eine Versammlung am oder vor dem Tag des Verlusts ergibt `ausgeschlossen`, ohne ‚nur‘ im Text (Umkehrschluss). Für eine Versammlung vor Ende 2013 und vor dem Verlust sagt Halbsatz 1 das Gegenteil (`vorschlagspflicht262_27` = `besteht`). Richtig wäre ‚nicht geregelt‘. ‚Gilt sinngemäß‘ überträgt außerdem die Voraussetzungen (Anpassung nötig, noch nicht erfolgt); sie fehlen hier.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **`p262/abs17`, AktG/Satzungsaenderung145.lean:91.** Der neue `@key` behauptet, Abs 17 sei gerechnet. `zustaendig145` gibt genau für den Fall des Abs 17 (Aufsichtsrat ohne Ermächtigung bis 31. Juli 2010) `none`. Die Befugnis „soweit dies zur Anpassung … erforderlich ist“ wird nirgends gerechnet. Entweder die Funktion rechnen (Eingabe ‚zur Anpassung erforderlich‘) oder `@nicht-modelliert` setzen.
7. **§ 262 Abs 38 und 48, Inkrafttreten262.lean:642/652.** `anteilsgebot262_48` gibt für eine Wahl 2020 `ausgeschlossen`, `anteilsgebot262_38` für dieselbe Wahl `besteht`. Abs 48 Satz 2 sagt nur, ab wann die neue Fassung (Abs 6a, 7, 8) anzuwenden ist, nicht dass vorher kein Mindestanteilsgebot gilt. Richtig wäre ‚nicht geregelt‘ (neue Fassung nicht anzuwenden) oder ein Ergebnis, das die Fassung nennt.
8. **Anl. 1 (`@nicht-modelliert anl1`), VerkehrsunternehmenBauvereinigungen259.lean:74–76.** Die Begründung, nur zwei Posten hätten eine eigene Regel, trifft nicht zu. Weitere Angaben oder Regeln stehen bei:
   * „Anleihen (davon sind ... S dinglich gesichert)“ und „Anleihen, unter Angabe ihrer dinglichen Sicherung“,
   * „eigene Aktien … (Nennbetrag ... S)“ und „unter Angabe ihres Nennbetrags“,
   * „davon auf fremdem Grund“,
   * der Fußnote, dass Aufwand für Eigenleistung in Z 1 bis 3 und 5 enthalten ist.

   Entweder diese Angaben als Daten rechnen (wie `angabenGrundkapital259`) oder die Begründung ehrlich fassen.

### Klasse 3: schwacher Satz oder Test

9. **Nur Eingabe zurückgegeben oder Liste nachgesprochen:** `ueberwachung259`, `angabenGrundkapital259`, `ordnungsstrafenRegel271`, `vollzieher273`, `anpassungNoetig262`, `anpassungsPflicht262_27`, `vorabAnmeldung262_18`. Richtig wäre, sie mit einer echten Bedingung zu verbinden (z. B. Gesellschaft nach Abs 1 bei `ueberwachung259`) oder als zitiert zu führen.
10. **Inkrafttreten262, viele gleiche Stichtagsfunktionen.** 16 Funktionen haben dieselbe Form ‚Datum nach Stichtag‘: Abs 6, 7, 10 Satz 5, 13, 14 Satz 3 bis 5, 21 Satz 2 bis 4, 24 Satz 1, 36, 37, 41 Satz 5, 46, 49. Vorschlag: eine Tabelle `Stichtag262 → Datum × Folge davor` und ein Kern `anwendbarNach262 (s) (tag) : Ausgang`. Eigene Funktionen bleiben nur für Abs 2, 10 Satz 2 bis 4, 19/20, 27, 38 und 48. Dabei lässt sich Befund 4 zentral lösen.
11. **Tests.** Zu Befund 1 bis 5 fehlen Grenztests nach unten. `zwangsstrafe258_und_283` (Zwangsstrafen258) rechnet nichts aus § 283 UGB, obwohl Name und Doc-Text den Vergleich behaupten. `frage_zwangsstrafe_vorstand` belegt „ab der dritten“ nicht: Es fehlt `.gross 2 360001 = ausgeschlossen`.

### Klasse 4: Prosa

12. **Zwangsstrafen258.lean:41, OLG Graz 4R6/25x.** „Dieselbe Entscheidung erzwingt die Einreichung der Niederschrift“ ist falsch. Der Spruch hebt die Zwangsstrafe zum Hauptversammlungsprotokoll ersatzlos auf und stellt das Verfahren ein. Die Entscheidung hält § 120 Abs 4 nur grundsätzlich für nach § 24 FBG erzwingbar.
13. **Zwangsstrafen258.lean:10.** „nicht vergangenes Verhalten bestrafen“ steht gegen die im selben Kopf zitierte 6Ob9/94 (dort zu § 125 GmbHG: »durchaus auch repressiver Charakter«). Satz streichen oder einschränken.
14. **Spannungen in allen vier Modulen.** Acht `###`-Einträge haben keine „**Art:**“ und tragen Funktionsnamen als Titel; `site/build.py` warnt dafür und zeigt sie auf der Seite. Richtig wäre:
    * als Spannung nur `nurBeiVerschulden258` (Art: Ergänzung) und `paragraf90_262_10` (Art: Einschränkung), mit den Feldern Wortlaut, Rechtsprechung und Modell und einem Titel als Aussage;
    * der Rest unter **Wortlautfragen ohne eigenen Rechtssatz**;
    * der Schreibfehlerhinweis zu § 273 gehört nicht in die Spannungen.
15. **VerkehrsunternehmenBauvereinigungen259.lean:11.** „Jede Funktion antwortet ab dem 1. August 2009“ stimmt für `beteiligungImZweifel259`, `angabenGrundkapital259` und `bauvereinigungRegel260` nicht (kein Tag).
16. **Inkrafttreten262.lean:145 und 259.** `p262/abs42/satz1` ist zugleich `@key` und `@nicht-modelliert`.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| genannt258 | § 258 Abs 1, je Fassung | stimmt: Liste der geltenden Fassung zeichengenau; NOR40109417, 40124831, 40162301, 40167758 im RIS verglichen (§ 61 Abs 1 erst ab 2014; § 222 Abs 1 und § 281 UGB bis 2015; § 78e Abs 1, § 95a Abs 5, § 104 Abs 2a erst 2019) |
| anzuhalten258, wennAngehalten258 | Abs 1 Satz 1 | stimmt (Personen, ‚anzuhalten‘ = Pflicht) |
| fassung258 | § 262 Abs 22, 32, 34, 41 | Befund 1; sonst stimmt |
| nurBeiVerschulden258 | RS0123571, 6Ob33/08h | stimmt, als Rechtsprechung gekennzeichnet |
| betrag258 | Abs 1, § 24 Abs 2, 5 FBG | stimmt: 3 600 Euro, ab der dritten dreifach (mittel) oder sechsfach (groß) |
| weitereStrafe258 | § 24 Abs 2 | stimmt: zwei Monate ab Rechtskraft |
| veroeffentlichung258 | § 24 Abs 2 | stimmt: ab der dritten |
| ersteStrafe258 | § 24 Abs 3, 4 | stimmt |
| vollstreckung258 | § 24 Abs 5 Satz 3 | stimmt |
| erzwungen258 | § 258 Abs 2 | stimmt: 14 Anmeldungen, § 148 nur Abs 1, § 225 Abs 1 nur erster Satz; Wortlaut in allen Fassungen ab 2009 gleich |
| ordnungsstrafenRegel271 | § 271 Satz 2 | stimmt (Befund 9) |
| ugb222bis243_259, ugb201bis211_259 | § 259 Abs 1 | stimmt: ‚insoweit‘, Hauptbetrieb, sinngemäß |
| ersetzungMoeglich259, pruefungErsetzt259 | Abs 2 Satz 1, 2, 4 | stimmt: Beschluss und Zustimmung je Prüfung; Post ohne Hauptbetrieb ehrlich `offen` |
| pruefungNach259 | Satz 3 | stimmt: §§ 269, 272, 273, 274 |
| teilnahmeAufsicht259, ueberwachung259, eisbg13Gilt259 | Abs 3 | stimmt (Befund 9) |
| bauvereinigungRegel260, ugbFuerBauvereinigung260 | § 260 | stimmt |
| beteiligungImZweifel259 | Anl. 1 II Z 8 Satz 2 | stimmt: ‚erreichen‘ = mindestens ein Viertel; Vermutung widerlegbar |
| angabenGrundkapital259 | Anl. 1 Passiva I | stimmt |
| inKraft262, nochInKraft262 | § 262 | alle Daten stimmen (Tabelle unten) |
| anpassungNoetig262, einreichungRechtzeitig262, anpassungsbeschlussMehrheit262 | Abs 2 | stimmt |
| optionen262_6, gruendungspruefung262_7 | Abs 6, 7 | stimmt |
| paragraf86_262_10, konzernabschluss262_10 | Abs 10 Satz 2, 5 | stimmt |
| paragraf90_262_10 | RS0122606 | Befund 3 |
| paragraf92_262_10 | Abs 10 Satz 3, 4 | Befund 2 |
| paragraf3Stand262, verweisAuf130_262 | Abs 11, 15 | stimmt |
| vorabAnmeldung262_18, wirksamVorInkrafttreten262_18 | Abs 18 | stimmt |
| telefax262_19, andererWeg262_20, internetseiteOhneEintragung262 | Abs 19, 20, 24 Satz 2 | Befund 4 |
| festlegungGilt262 | Abs 19/20 Satz 2 | stimmt |
| paragraf215_262, paragraf225mAntrag262, paragraf225mGutachten262 | Abs 21 | stimmt |
| altesRechtHV262_24, altesRechtVerschmelzung262_24 | Abs 24 Satz 1 | stimmt |
| beschlussNach2007_262 | Abs 13 Satz 2, 4 | stimmt |
| barabfindungsklausel262 | Abs 13 Satz 3 | Befund 4 |
| paragraf92Abs4a262_14, geschaeftsjahr262_14, bestellung262_14, vertrag262_14 | Abs 14 | stimmt |
| geschaeft262_41 | Abs 41 Satz 5 | stimmt |
| inhaberaktienUebergang262, vorschlagspflicht262_27 | Abs 25, 27 | Stichtage stimmen; Befund 4 |
| aktienbuchAngaben262_26, anpassungsPflicht262_27, anpassungRechtzeitig262_27, kraftloserklaerung262_29 | Abs 26, 27, 29 | stimmt |
| vorschlagNachBoersenverlust262_27 | Abs 27 Satz 2 | Befund 5 |
| zusatzbericht262_36, unterlagen262_37, anteilsgebot262_38, esapInformation262 | Abs 36, 37, 38, 49 | stimmt |
| anteilsgebot262_48 | Abs 48 Satz 2, 3 | Befund 7 |
| sitzBestand266 | § 266 | stimmt |
| aufsichtsratGroesse268 | § 268 | stimmt: ‚insoweit‘ bis zur alten Zahl, Untergrenze drei bleibt |
| verweisInhalt271, vollzieher273 | §§ 271 Satz 1, 273 | stimmt |

## Zusatzfragen

1. **§ 258 Abs 1:** Liste, Personenkreis, Höchstbetrag und die Zahlen aus § 24 Abs 2 bis 5 FBG (NOR40124515) stimmen. Die über `GmbHG/Schlussbestimmungen121` gerechneten Regeln sind dieselben (gleicher Verweis). `ausgeschlossen` ohne Verschulden oder bei Unmöglichkeit trägt; die Rechtsprechung ist im Doc-Text benannt. Als Spannung ist sie sinnvoll, aber falsch formatiert (Befund 14).
2. **§ 258 Abs 2:** stimmt Absatz für Absatz und Satz für Satz.
3. **Übergang:** Die Grenztage der Abs 22, 32, 34 stimmen. Abs 34 Satz 3 als besondere Regel für Verstöße vor Satz 1 (Geschäftsjahre) ist die richtige Lesart. Die Wahl der Fassung 2019 nach dem Tag des Verstoßes (ab 24. Juli 2019; BGBl I 63/2019 ausgegeben am 23. Juli 2019, im RIS geprüft) ist vertretbar. Falsch ist nur der Zeitraum vor 2011 (Befund 1).
4. **§§ 259, 260, Anl. 1:**
   * Voraussetzungen und Listen stimmen; welche Behörde heute zuständig ist, bleibt offen ausgewiesen.
   * § 260 gegen `GmbHG/Pflichten21.bauvereinigungUgb23`: Vorher und nachher ist das Ergebnis für jede Nummer, Klasse und Anerkennung gleich (am Code gelesen).
   * Widerspruch zum WGG-Modul (`rechnungslegungNachUgb`) keiner.
   * Der Katalog ist im Rahmen zulässig, die Begründung aber nicht (Befund 8).
   * Der vierte Teil ‚im Zweifel‘ ist als widerlegbare Vermutung richtig.
5. **§ 262:** siehe Tabelle und Befunde 2 bis 5, 7. Kundmachungstage im RIS belegt: BGBl I 6/2026 am 18. Februar 2026, BGBl I 61/2026 am 29. Juli 2026.
6. **§§ 266, 268, 271, 273:** in Ordnung.
7. **`@key` in Altmodulen:**
   * Die Diffs ändern nur Doc-Kommentare.
   * `abs16`, `abs31/satz2`, `abs32/satz2`, `abs34/satz1–2` (nur für § 79), `abs41/satz3, 4, 6` und `abs48/satz4` (nur § 108 Abs 2; § 110 Abs 2 nicht) rechnen den Satz.
   * `abs17` rechnet ihn nicht (Befund 6).
   * Doppelt, aber im Ergebnis gleich: Abs 21 Satz 2 (`Fortsetzung215`), Satz 3 und 4 (`Gremium225g`), Abs 49 (`ZugangsportalVorstand`, dort `none` statt ‚nicht geregelt‘).
   * Abs 24 in `Vereinfacht231` (Pakete 7) schaltet nach dem gefragten Tag, `altesRechtVerschmelzung262_24` nach dem Tag der Bereitstellung. Bei einer Bereitstellung im Juli 2011 und einer Frage im Jahr 2012 laufen die beiden auseinander. Beim Zusammenführen ansehen.
8. **Nur Eingabe oder Liste; Größe von `Inkrafttreten262`:** Befunde 9 und 10. Die 835 Zeilen sind zum großen Teil Zitate; der Code wäre mit einem gemeinsamen Kern deutlich kürzer.
9. **Die Frage:** richtig, Antwort am Anfang, fünf kurze Sätze, „Sie“, kein Satz über das Modell. „Ja“ und ‚hält dazu an‘ sind als Pflicht richtig (OLG Graz 4R6/25x: »kein Ermessen«). Die vorherige Androhung oder Zwangsstrafverfügung wird nicht erwähnt, was vertretbar ist. Test siehe Befund 11.
10. **Rechenprobe:**
    * Zwangsstrafen: mittelgroß, dritte Strafe: 3 × 360 000 = 1 080 000 Cent; Rechtskraft 15. 1. 2024, zwei Monate bis 15. 3. 2024 (Freitag), am 18. 3. weitere Strafe.
    * Verkehrsunternehmen: 25 von 100 gibt 4 × 25 ≥ 100, also Vermutung.
    * Inkrafttreten: 31. 12. 1966 war ein Samstag, nächster Werktag 2. 1. 1967; bis dahin `offen`, ab 3. 1. `nein`.
    * Bestandschutz: 30 Mitglieder bei alter Höchstzahl 30 zulässig, 31 nicht, 2 nie.
11. **Nicht modellierte Stellen:** § 13 EisbG (Inhalt, keine Folge für diese Module), Abs 42 (in `Gremium225g`; aber Befund 16), Anmerkungen in Abs 2 und 29, Art. 8 und Art. 8 § 1 tragen. Anl. 1 trägt nicht (Befund 8).
12. **Ergebnistypen, Umkehrschlüsse:** Befunde 4, 5, 7, 9. Tote Parameter keine gefunden.
13. **`@key`:** Befunde 6 und 16.
14. **Schnittstellen und Rechtsprechung:** siehe unten.
15. **Zeiträume vor den gelesenen Fassungen:** §§ 258 Abs 2, 259, 260, 266, 268, 271 geben `none`; § 258 Abs 1 siehe Befund 1; § 262 siehe Befund 4. Der Kopf der Zwangsstrafen erwähnt § 262 Abs 15 (und Abs 11, 12, die § 258 früher betrafen) nicht.
16. **Werkzeuge:** siehe unten.

## § 262: Tabelle Absatz, Text, Modell

| Absatz | Text | Modell |
|---|---|---|
| 1, 5 | 1.1.1966; 1.5.2001 | gleich |
| 7, 8, 9 | 1.1.2002; 1.8.2002; 8.10.2004 | gleich |
| 10, 11 | 1.1.2006; 1.1.2007, § 3 außer Kraft mit Ablauf 31.12.2006 | gleich |
| 12, 13, 14 | 1.7.2006; 15.12.2007; 1.6.2008 | gleich |
| 15 | 1.8.2009; Aufhebungen mit Ablauf 31.7.2009 | gleich |
| 21 | 1.8.2010 | gleich |
| 23 | 1.8.2011; 1.1.2014; Ablauf 31.7.2011 und 31.12.2013 | gleich |
| 31, 32, 34 | 1.7.2012; 1.10.2014; 20.7.2015 | gleich |
| 35, 36, 37 | 1.1.2016, § 255 Ablauf 31.12.2015; 17.6.2016; 6.12.2016 | gleich |
| 38, 39, 40 | 1.1.2018 (zweimal); 3.1.2018; 1.1.2019, Abs 30 Ablauf 31.12.2018 | gleich |
| 41 | 10.6.2019, § 77 Ablauf 9.6.2019; § 258: 24.7.2019 | gleich (Satz 7 in `fassung258`) |
| 42, 43, 44 | 1.8.2019; 1.7.2021 (Ablauf 30.6.2021); 1.12.2022 | gleich |
| 45, 46, 47 | 1.8.2023; 1.1.2024; Ablauf 18.2.2026 | gleich (19.2.2026) |
| 48, 49 | 30.6.2026; 30.7.2026; § 78e Abs 3 Ablauf 9.1.2030 | gleich |

## Rechtsprechung

| Nummer (aus dem gelesenen Dokument) | Einordnung im Modell | passt |
|---|---|---|
| OGH RS0123571 (6Ob33/08h u. a.) | leichte Fahrlässigkeit genügt | passt |
| OGH 6Ob33/08h, 10. 4. 2008 (Volltext) | bei Unmöglichkeit kein Zwangsmittel | passt (»auf keinen Fall«) |
| OLG Graz 4R6/25x, 19. 2. 2025 | Verschulden, Unmöglichkeit | passt; der Satz zur Einreichung passt nicht (Befund 12) |
| OGH 6Ob130/11b und 6Ob133/11v, 14. 9. 2011 | § 283 UGB statt § 258 | passt |
| OGH 6Ob155/11d, 12. 1. 2012 | außerstreitiges Verfahren | passt |
| OGH 6Ob9/94, 24. 3. 1994 | nennt die Haftung nach § 258 Abs 1 | passt; widerspricht Zeile 10 (Befund 13) |
| OGH 6Ob18/21x, 23. 6. 2021 | §§ 201 bis 211 UGB maßgeblich | passt |
| OGH RS0122606 (6Ob20/07w) | §§ 86, 90 und bestehende Mandate | Wortlaut zitiert passt; die Funktion geht weiter (Befund 3) |

VwGH und VfGH (Suche nach Norm und Volltext): zu §§ 258, 259, 260, 262 AktG keine Treffer. Zu § 24 FBG drei VwGH-Treffer (2013/01/0129, 2010/06/0173, 2008/06/0227; nur Trefferliste, Normen zur Einbringung nach GEG), die kein Ergebnis dieses Pakets berühren dürften.

## Werkzeuge

* `stellen --streng`: 104/104 Absätze, 494/494 Sätze; 0 Fehler, 0 Warnungen.
* `hinweise`: 0 Fehler, 0 Hinweise; 2 Rechtssatz-Zitate nicht prüfbar (von Hand gelesen).
* `zitate_gate`: Gesamtbestand 1512 (unter dem festgehaltenen 1581), kein Abbruch; die offline übersprungenen Dateien sind nicht geprüft.
* `kernlogik`: keine harten Verstöße, 3 allgemeine Warnungen außerhalb des Pakets.
* `doppelte-saetze`, `spannung-namen`: ohne Ausgabe.
* Mutation: nicht nachgerechnet (Auftrag); die im Paketbericht genannten Überlebenden sind nach Lesen des Codes plausibel gleichwertig.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 258 | Befunde 1, 11, 12, 13 |
| 259 | in Ordnung (Befunde 9, 15) |
| 260 | in Ordnung |
| 262 | Befunde 2–7, 10, 16 |
| 266, 268, 273 | in Ordnung (Befund 9) |
| 271 | in Ordnung (Befund 9) |
| Anl. 1 | Befund 8 |
| Art. 8, Art. 8 § 1 | in Ordnung |

RIS-Schreibfehler (nur genannt): Anl. 1 „istmit“; § 268 „Ausichtsratsmitglieder“; § 273 „Bundesminsterium“.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation. Ältere Fassungen der §§ 259, 260, 266, 268, 271; der Wortlaut des § 23 Abs 2 WGG; die Treffer 6Ob214/24z, 6Ob136/12m, 6Ob137/12h, 1Ob18/53, 1Ob216/75.

## Zahl und Kurzliste

Klasse 1: 5. Klasse 2: 3. Klasse 3: 3. Klasse 4: 5.

1. (K1) `fassung258`: 2009–2010 `none` statt Fassung 2009.
2. (K1) `paragraf92_262_10`: antwortet ohne Ende, widerspricht Abs 14.
3. (K1) `paragraf90_262_10`: Voraussetzung Muttergesellschaft fehlt.
4. (K1) Befristete Regeln des § 262 ohne Untergrenze.
5. (K1) Börsenverlust: erfundenes `ausgeschlossen`.
6. (K2) `@key p262/abs17` ohne Rechnung.
7. (K2) `anteilsgebot262_48` gegen `anteilsgebot262_38`.
8. (K2) Anl. 1: Begründung der Nichtmodellierung falsch.
9. (K3) Funktionen, die nur die Eingabe zurückgeben.
10. (K3) Gleichartige Stichtagsfunktionen ohne gemeinsamen Kern.
11. (K3) Fehlende oder schwache Tests.
12. (K4) OLG Graz falsch wiedergegeben.
13. (K4) „nicht bestrafen“ gegen 6Ob9/94.
14. (K4) Spannungen ohne Art.
15. (K4) Kopf § 259 „jede Funktion ab 2009“.
16. (K4) `abs42/satz1` zugleich `@key` und nicht modelliert.

Urteil: **nach kleinem Fix**.

## Erledigung

Jeder Befund wurde am Text geprüft (§ 262 in der geltenden Fassung und in der Fassung vom 1. Juni 2010, § 258 `NOR40109417`, Anl. 1, RS0122606,
OLG Graz 4R6/25x). Alle sechzehn tragen.

1. `fassung258` gibt für 1. August 2009 bis 1. Jänner 2011 die Fassung 2009. Liste und Personen antworten; die Rechtsfolgen nach § 24 FBG (`betrag258` und
   die übrigen) geben dort `none`, weil diese Fassung auf § 283 UGB verweist.
2. `paragraf92_262_10` hat die Eingabe `geschaeftsjahrsbeginn` und gibt für Geschäftsjahre ab 2009 `none`; Satz `paragraf92_262_10_vertraeglich`.
3. `paragraf90_262_10` hat die Eingabe `mandatInMuttergesellschaft`; ohne sie gilt § 90 (`besteht`). RS0122606 ist mit der Bedingung zitiert.
4. Befristete Regeln haben das Inkrafttreten ihrer Novelle als Untergrenze (davor ‚nicht geregelt‘), mit Grenztagen. Abs 19 und 20 gab es seit August 2009
   mit anderem Wortlaut (Internetseite, Ende 2011); für Tage vor August 2011 ergibt die alte Fassung dasselbe.
5. `vorschlagNachBoersenverlust262_27` gibt nie mehr `ausgeschlossen` (Satz `boersenverlust_262_nie_ausgeschlossen`), übernimmt die Voraussetzungen des ersten
   Halbsatzes.
6. `zustaendig145` rechnet Abs 17 mit der Wertung `anpassungErforderlich` (Zeile in CORRECTIONS.md).
7. `anteilsgebot262` ersetzt beide Funktionen und nennt die anzuwendende Fassung (keine, 2017, 2026).
8. Die Zusatzangaben beider Formblätter sind als Daten gerechnet (`angabenAnlage259`); die Begründung für den Rest ist berichtigt. Das bedingte Kapital
   steht nur im Bahnformblatt.
9. `ueberwachung259` und `ordnungsstrafenRegel271` haben eine echte Bedingung; `anpassungNoetig262`, `anpassungsPflicht262_27` sind in
   `einreichungRechtzeitig262` und `anpassungRechtzeitig262_27` aufgegangen; `vorabAnmeldung262_18` fragt nach dem Tag der Anmeldung; `vollzieher273` ist
   gestrichen (`@nicht-modelliert`).
10. Tabelle `stichtag262` mit einem Rechenkern `anwendbarNach262`; eigene Funktionen nur mit zusätzlichen Voraussetzungen oder eigener Regel.
11. Grenztage nach unten ergänzt; `zwangsstrafe258_und_283` rechnet mit `UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig`; die Frage belegt
    auch `.gross 2 360001`.
12. Der Satz zu OLG Graz ist berichtigt (Spruch hebt auf und stellt ein).
13. ‚Nicht vergangenes Verhalten bestrafen‘ ist gestrichen.
14. Zwei Spannungen mit Art (Ergänzung, Einschränkung); der Rest unter Wortlautfragen; der Schreibfehlerhinweis ist entfernt.
15. Kopfsatz zu § 259 berichtigt.
16. `p262/abs42/satz1` ist nur noch `@key`.

Zusatzfrage 7: Maßgeblich ist der Tag der Bereitstellung oder des Verzichts. `Vereinfacht231` fragt `altesRechtVerschmelzung262_24` (`seit232`);
`Glaeubiger226.ersatz227` hat dafür die Eingabe `bereitstellung` (Zeile in CORRECTIONS.md). `Fortsetzung215`, `Gremium225g` und `ZugangsportalVorstand`
rechnen ihre Stichtage über `anwendbarNach262`.

Offen:

* Folgearbeit: Andere Module haben eigene Stichtage aus § 262 (etwa `AufsichtsratWahl`, `VorstandPflichten`, `Inhaberaktien`); sie widersprechen der Tabelle
  nicht und sind nicht umgestellt.
* Kein Gate und kein Vollbau; Schnappschüsse der Prüfungen nicht neu gebaut (keine Ergebnisänderung an den dort benutzten Funktionen).

### Mutation

`tools/mutiere.py -j 1`, ganz für die vier Module, `--def` für die geänderten Definitionen älterer Module. Inkrafttreten262 506 von 508, Zwangsstrafen258
86 von 89, VerkehrsunternehmenBauvereinigungen259 90 von 93, Bestandsschutz266 25 von 27, Satzungsaenderung145, Fortsetzung215, Vereinfacht231 und
Gremium225g alle, Glaeubiger226 7 von 8 getötet. Keine Definition ohne Killer. `anwendbar78f` hat keinen Werkzeugmutanten (beide Seiten des Stichtags stehen
in `anwendung78f_beispiele`). Der Satz `boersenverlust_262_nie_ausgeschlossen` bricht an keinem Mutanten (kein Zweig gibt `ausgeschlossen`).

Überlebende: Reihenfolge der zwei Seiten eines `und` oder zweier gleichwertiger Argumente (`nurBeiVerschulden258`, `ersteStrafe258`,
`ersetzungMoeglich259`, `pruefungNach259`); § 274 steht schon in der ersten Gruppe (`bauvereinigungRegel260`); die Untergrenze drei in
`aufsichtsratGroesse268` greift erst, wenn die allgemeine Regel nicht schon gilt; der freie Endtag verschiebt sich auf denselben Werktag
(`einreichungRechtzeitig262`, `aktienbuchAngaben262_26`); in `ersatz227` behandelt § 232 Gesellschaft und Aktionär gleich. Ein echter Überlebender
(`wennAngehalten258`, Fortdauer bei Verstoß vor August 2009) ist mit einem Testfall in `betrag258_grenzen` geschlossen.
