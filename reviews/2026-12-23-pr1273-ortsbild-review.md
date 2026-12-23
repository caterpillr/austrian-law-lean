# Review PR #1273, Teil A: Ortsbildschutz Tirol, Salzburg, Steiermark, Kärnten

Zweiter Leser. Texte: RIS, Fassung 23. 12. 2026 (CC BY 4.0). Nichts gebaut: Aussagen über Ausgaben des Modells sind aus dem Code gelesen.
Zählung: K1: 3, K2: 4, K3: 3, K4: 6.

## Befunde

### K1 (falsches Rechtsergebnis)

**K1-1. Salzburg: „solange nicht beseitigt, nie verjährt“ gilt auch für Altzustände.**
`AustrianLawLean/SbgOBG/Strafen.lean:99-108,121` und `Fragen/Ortsbild.lean:62`.
§ 39 Abs 5: „§ 30 Abs. 2 und 3 in der Fassung des Gesetzes LGBl Nr 61/1996 ist auf Verwaltungsübertretungen anzuwenden, bei denen der rechtswidrige Zustand nach dem im Abs. 4 genannten Zeitpunkt herbeigeführt wird.“ (Abs 4: 1. September 1996.)
§ 30 war damals die Strafbestimmung (§ 39 Abs 3, § 40 Abs 1); Abs 3 ist nach dem Aufbau die Regel zum Fortdauern, heute § 37 Abs 3. Die Novelle selbst habe ich nicht gelesen. Für einen früher herbeigeführten Zustand gilt sie dann nicht; VwGH 93/06/0241 sieht in der Errichtung, nicht in der Verwendung, die Tat. Eine seit 1990 stehende Tafel ist damit verjährt; Modell und Frage („steht seit Jahren“) sagen: nie. Der Kopf nennt § 39 Abs 3 und 5 nur wegen der Beträge.
Vorschlag: Tag der Herbeiführung als Eingabe; bis 1. 9. 1996 `none` oder „nicht geregelt“; Frage um „nach dem 1. September 1996“ ergänzen.

**K1-2. Verjährung für Taten vor dem 1. Juli 2013 mit einem Jahr gerechnet.**
`Ortsbild/Verjaehrung.lean:39`, `KtnOBG/Strafen.lean:107`, `SbgOBG/Strafen.lean:105`.
§ 31 Abs 2 VStG, Fassung 1. 1. 2012 (NOR40104721): „Die Verjährungsfrist beträgt sechs Monate.“
Beispiel Kärnten: nachträgliche Bewilligung rechtskräftig 1. 3. 2012, erste Verfolgungshandlung 1. 12. 2012: Modell `nichtVerjaehrt`, richtig verjährt. Weder die Ortsbild-Module noch der Kopf begrenzen die Zeit.
Vorschlag: Ende des Verhaltens vor dem 1. 7. 2013 als eigener Ausgang „nicht modelliert“ (im gemeinsamen Baustein), mit Grenztest.

**K1-3. Kein Geltungsbeginn in den Bewilligungsmodulen.**
`TirOBG/Bewilligung.lean:171`, `SbgOBG/Bewilligung.lean:151`, `KtnOBG/Bewilligung.lean:109`, `StmkOBG/Bewilligung.lean:95`, ebenso die Strafmodule.
Die Funktionen haben kein Datum und antworten für jeden Sachverhalt. Sicher falsch in Kärnten: nicht ortsfester Plakatständer vor der Novelle LGBl 11/2014 ergibt `.anzeige`, damals war es `bewilligung` (Art II Abs 4: „bisher geltenden Bestimmungen weiterhin anwendbar“; das Modul weiß das selbst, `KtnOBG/Strafen.lean:89`).
Inkrafttreten laut RIS: Tirol SOG 2021 am 1. 1. 2021 (§ 48), §§ 5, 17, 19, 23 in der verwendeten Fassung erst am 7. 7. 2026 (LGBl 51/2026), §§ 4, 7, 43 zu anderen Zeitpunkten; Salzburg §§ 9, 37 am 1. 1. 2009, § 10 am 30. 5. 2009, §§ 11, 12 am 1. 8. 2025, Befreiungsverordnung am 29. 1. 2000; Kärnten §§ 3, 4, 6, 7a, 15 am 1. 4. 2014; Steiermark §§ 1, 8, 18 am 1. 1. 2014.
Vorschlag: je Modul Stichtag als Eingabe oder wenigstens „gilt ab …“ im Kopf und in den Fragen; davor „nicht modelliert“. Die Köpfe nennen heute nur das Abrufdatum.

### K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

**K2-1. Salzburg: unmögliche Eingabe wird beantwortet.** `SbgOBG/Bewilligung.lean:85,122,151`.
§ 11 Abs 1: „Sie gelten nicht im Gebiet der Stadt Salzburg.“
`imOrtsbildschutzgebiet` und `altstadtNichtBaupflichtig` zugleich ergibt `.offen` (bei `anlage = true` `.bewilligung`). `.offen` sieht wie eine Rechtsfrage aus. Ein Hinweis im Kopf genügt AGENTS.md 3.2 nicht („Unmögliche Eingaben … fängt das Modell ab“).
Vorschlag: statt zweier Bool ein Typ `Lage` (sonst | ortsbildschutzgebiet | altstadtSchutzgebiet (baupflichtig)).

**K2-2. Tirol: Abbruch nach Mitteilung (§ 6 Abs 1) ergibt „keine“.** `TirOBG/Bewilligung.lean:112-177`, `TirOBG/Strafen.lean:74`.
§ 6 Abs 1: „Ab der Zustellung dieser Mitteilung ist der Abbruch solcher Gebäude nicht zulässig und bedürfen Vorhaben nach § 5 vorläufig einer Bewilligung.“
Es gibt kein Feld dafür; `charakteristisch = false` (noch nicht erklärt), außerhalb einer Zone: `.keine` und `some []`, obwohl § 43 lit a und b Strafe drohen. Unter „Nicht modelliert“ genannt, die Antwort bleibt aber positiv falsch.
Vorschlag: Feld `mitteilungZugestellt` (wie § 5 behandeln) oder Ausgang `.nichtModelliert`.

**K2-3. Steiermark: andere Veränderung eines nicht geschützten Gebäudes ergibt „keine“.** `StmkOBG/Bewilligung.lean:69,95`.
§ 7 Abs 1: „dasselbe gilt für Zu- und Umbauten von Gebäuden, die nicht gemäß § 3 Abs.1 zu erhalten sind“ (einfügen, Konzept nicht widersprechen).
`verfahren true false .andereVeraenderung = .keine`; dieselbe Tatsache als Umbau unter `.neubau` ergibt `.gestaltungsregel`. Vorschlag: `.gestaltungsregel` oder `.offen`, oder die Konstruktoren trennscharf machen.

**K2-4. Salzburg: ortsübliche Veranstaltungsankündigung vor der Untersagung „offen“.** `SbgOBG/Bewilligung.lean:184-195`.
§ 5 Abs 1: „dürfen bereits ab der Erstattung der Anzeige angebracht werden.“
Bei `untersagtAm = some u` ist jeder Tag ab Eingang `.offen`, auch `heute < u`; an diesen Tagen ist das Anbringen klar erlaubt. Vorschlag: `heute < u` → `.ja`, mit Test.

### K3 (fehlende Prüfung)

**K3-1. Tirol: „0 Treffer“ ist falsch (falsche Normbezeichnung).** `TirOBG/Bewilligung.lean:45`, `TirOBG/Strafen.lean:24`.
Das RIS führt das Gesetz als `SOG 2021`, nicht `SOG Tir 2021`. Unter `Lvwg`: LVwG-2022/26/2501-12 (17. 11. 2023, § 19 Abs 1 lit a, § 23); Volltextsuche „Stadt- und Ortsbildschutzgesetz 2021“: 16 Treffer, darunter LVwG-2026/38/2108 (7. 9. 2026): Werbebanner an Balkonbrüstungen in der Schutzzone sind nach § 17 Abs 1 lit d Z 2 bewilligungspflichtig, auf die Beeinträchtigung des Erscheinungsbildes komme es nicht an.
Vorschlag: nachsuchen, beide lesen und eintragen; prüfen, ob die zweite Entscheidung zur Bedingung `beruehrtBild` bei Werbung etwas sagt (ich lese sie nicht als Widerspruch: sie spricht von „beeinträchtigt“).

**K3-2. Steiermark: „`Lvwg` 0 Treffer“ ist falsch.** `StmkOBG/Bewilligung.lean:31`.
`OrtsbildG Stmk` (ohne 1977) unter `Lvwg`: 3 Dokumente, u. a. LVwG 50.32-794/2023 (§ 3 Abs 2, Photovoltaik) und LVwG 90.38-914/2026 (§ 2 Abs 3). Volltextsuche „Ortsbildgesetz“: 8 Treffer. Vorschlag: berichtigen und lesen.

**K3-3. Fehlende Grenztests zur Verjährung.** `Ortsbild/Verjaehrung.lean:54ff`, `KtnOBG/Strafen.lean:155ff`, `SbgOBG/Strafen.lean:129`.
Kein Test am letzten Tag des Jahres und am Tag danach (Verfolgungshandlung am 1. 3. 2028 / 2. 3. 2028 bei Ende 1. 3. 2027), keiner an der Dreijahresgrenze, keiner mit Fristende am freien Tag. Die Fragen rechnen bis 2028, `kalender2026` enthält nur Feiertage 2026 und 2027: im Kopf nennen.

### K4 (Text)

**K4-1. Fehlende Gesetzesseiten.** `gesetze_gliederung.py pruefen` nennt SOG 2021, OSchG, Sbg-OSchBefrV, Ortsbildgesetz 1977 und K-OBG. Nach AGENTS.md kein Fehler; mit `liste-land` und `abholen --land … --fehlende` nachholen.

**K4-2. Graz.** `StmkOBG/Bewilligung.lean:4-15`, `Fragen/Ortsbild.lean:73-77`. In Graz gilt für Schutzgebiete das Grazer Altstadterhaltungsgesetz 2008 (in VwGH Ra 2021/06/0232 genannt); weder Kopf noch Antwort nennen es. Der Satz `steiermark_graz` setzt nur `schutzgebiet := false` mit `geschuetzt := true`: Er zeigt nichts über Graz. Vorschlag: GAEG nennen; Graz als eigene Eingabe oder die Antwort ohne Beweisanspruch.

**K4-3. Salzburg: Verordnung und Anlage.** `SbgOBG/Bewilligung.lean:126,145`. Die drei Arten in § 1 VO sind Ankündigungen und Anpreisungen; eine Ankündigungsanlage kann allenfalls bei Z 2 (Plakatständer) gemeint sein. `befreiungsverordnung = true` mit `anlage = true` ergibt immer `.keines`. Im Docstring sagen oder die Ziffer als Eingabe führen. Die Verordnung selbst ist vollständig wiedergegeben (§ 1 Z 1 bis 3).

**K4-4. Feldbeschreibungen zu knapp.** `SbgOBG/Bewilligung.lean:115` „Wahlwerbung zu Wahlzeiten“ liest sich wie jede Wahl; § 9 Abs 1 Z 4 zählt auf (Bundespräsident, allgemeine Vertretungskörper, Bürgermeister, Organe der gesetzlichen beruflichen Vertretungen). `TirOBG/Bewilligung.lean:104-108`: bei freistehender Werbung und Antenne nur „Errichtung, Aufstellung und wesentliche Änderung“; eine unwesentliche Änderung ergäbe sonst `.bewilligung`. `TirOBG/Bewilligung.lean:196-207`: Bei charakteristischen Gebäuden in der Zone gilt zusätzlich § 7 (§ 17 Abs 2), `anlageBewilligen .ja` entscheidet also nicht allein.

**K4-5. VwGH 91/06/0140.** `SbgOBG/Strafen.lean:38`: „liegt grobe Fahrlässigkeit vor“; der Rechtssatz: »als … grobe Fahrlässigkeit (und damit als ein Erschwerungsgrund im Sinne des § 19 Abs 2 VStG) gewertet werden kann«.

**K4-6. Frage zur nachträglichen Bewilligung.** `Fragen/Ortsbild.lean:94-100`: „die Tafel bewilligt“, gerechnet wird `.ankuendigung` (Z 1, Anzeige, keine Bewilligung außer im Schutzgebiet). Vorschlag: `.ankuendigungsanlage`.

## Frage 1: Tabellen

### Tirol
| Norm | Funktion | Normtext (Auszug) | Urteil |
|---|---|---|---|
| § 4 Abs 1 | `verfahren` → verboten | „Der Abbruch charakteristischer Gebäude ist nicht zulässig.“ | richtig |
| § 5 Abs 1 | `nach5` | „Bei charakteristischen Gebäuden bedürfen einer Bewilligung: a) der Zubau, b) … c) …“ | richtig; K1-3 |
| § 17 Abs 1 | `nach17` | „In der Schutzzone oder Ensembleschutzzone bedürfen einer Bewilligung“ | richtig für lit a, b, d bis g; lit c, h bis j ausgewiesen nicht modelliert |
| § 19 Abs 3 | `anlageBewilligen` | „Die Bewilligung ist jedoch auch zu erteilen, wenn diese Interessen im Wesentlichen gewahrt werden und …“ | richtig; K4-4 |
| § 23 Abs 1 | `imBauverfahren` | „so entfällt die Bewilligungspflicht nach § 17 Abs. 1 oder § 18 Abs. 1“ | richtig; für § 5 ausgewiesene Lesart über § 7 Abs 2 |
| § 45 Abs 4, 5 | zwei Bool | „eine wenn auch noch nicht rechtskräftig erteilte Baubewilligung vorliegt“ | richtig |
| § 6 Abs 1 | keine | siehe K2-2 | falsch |
| § 43 | `verstoesseOhneBewilligung`, 40.000 | „Geldstrafe bis zu 40.000,- Euro“ | richtig für lit a bis c, außer K2-2 |

### Salzburg
| Norm | Funktion | Normtext (Auszug) | Urteil |
|---|---|---|---|
| §§ 4, 6, 9 Abs 1 | `verfahren` | „gelten nicht für: 1. Ankündigungen auf bewilligten Ankündigungsanlagen …“ | richtig (Z 1 bis 6); K2-1, K4-4 |
| § 9 Abs 2, VO § 1 | `befreiungsverordnung` | „gelten nicht für: 1. ortsübliche Ankündigungen …“ | vollständig; K4-3 |
| § 5 Abs 1 | `zuUntersagen`, `darfAnbringen` | „nicht innerhalb einer Frist von zwei Monaten nach Einlangen der vollständigen Anzeige“ | richtig außer K2-4 |
| § 6 Abs 3 | `anlageBewilligen` | „ist zu erteilen, wenn … weder gestört noch verunstaltet wird“ | richtig |
| § 7 Abs 1 | `berechtigungBis` | „höchstens jedoch für fünf Jahre ab dem Ablauf der Untersagungsfrist“ | richtig |
| § 10 Abs 1 | `einzelbewilligungNoetig` | „außerhalb eines Abstandes von 50 m“ / „300 m“ | richtig |
| § 12 Abs 2 | `bautenBewilligen` | „darf … nur erteilt werden, wenn“ | richtig (nie `ja`) |
| § 15 Abs 4 | `bewilligenImSchutzgebiet` | „bedarf einer behördlichen Bewilligung“ | richtig |
| § 37 Abs 1, 2 | `Verstoss`, Beträge | „bis 5.000 €“, „bis 10.000 €“, „bis 25.000 €“ | richtig |
| § 37 Abs 3 | `dauertBisBeseitigung` | „endet der strafbare Tatbestand jeweils erst mit der Beseitigung“ | K1-1 |

### Steiermark
| Norm | Funktion | Normtext (Auszug) | Urteil |
|---|---|---|---|
| § 1 Abs 1 | `schutzgebiet` | „ausgenommen die Landeshauptstadt Graz“ | richtig; K4-2 |
| § 3 Abs 2 | `erteilung` | „zu erteilen, wenn sich die Maßnahme … nicht nachteilig auswirkt und dem Ortsbildkonzept nicht widerspricht“ | richtig |
| § 3 Abs 3 | `.unzulaessig` | „Abbruchbewilligung … unzulässig“ | richtig |
| § 5 | `.anzeige` | „eine Nutzungsänderung in Gebäuden … anzuzeigen“ | richtig |
| § 6 | keine | „Werbe- und Ankündigungszwecke … bedarf … einer Bewilligung“ | ausgewiesen nicht modelliert; damit fehlt die einzige Werbebewilligung dieses Gesetzes |
| § 7 Abs 1 | `.gestaltungsregel` | siehe K2-3 | teilweise |
| § 8 Abs 2 | `folge` | „sofern eine nachträgliche Bewilligung nicht erteilt wird, zu beseitigen“ | richtig |
| § 18 | `hoechststrafe` | „bis zu 7 267 Euro“, „bis zu 727 Euro“ | richtig |

### Kärnten
| Norm | Funktion | Normtext (Auszug) | Urteil |
|---|---|---|---|
| § 3 Abs 1 | `imOrtsbereich` | „nicht zur freien Landschaft“ | richtig |
| § 6 Abs 1 | `verfahren` | „ausgenommen Fahnen …, nicht ortsfesten Plakatständern, … Transparenten … Dachflächen …“ | richtig |
| § 6 Abs 5 | `bewilligen` | „weder gestört oder verunstaltet noch … abträglich“ | richtig |
| § 7 Abs 1 | `bewilligungsdauerMonate` | „höchstens aber für die Dauer von fünf Jahren“ | richtig |
| § 7a Abs 3, 4 | `zuUntersagen`, `darfAufstellen` | „binnen zwei Wochen“ | richtig |
| § 9 Abs 5 | `darfEinfriedung` | „binnen vier Wochen … vor Ablauf dieser Frist“ | richtig |
| § 4 Abs 3 | `ausgenommen` | „längstens bis zu … einer Woche nach dem angekündigten Ereignis“ | richtig |
| § 15 Abs 2, 3, 4 | Beträge, `verhaltenEnde` | „oder mit der Rechtskraft der nachträglich erteilten Bewilligung“ | richtig außer K1-2 |

## Frage 2: Pflichten, Ausnahmen, Versagung
* Werbung: Tirol (Schutzzone und charakteristisches Gebäude), Salzburg (Anzeige, Anlage Bewilligung), Kärnten (Bewilligung mit Ausnahmen) passen zum Wortlaut; Steiermark nur § 6, nicht modelliert.
* Antennen und Solar: Tirol wie beschrieben; Salzburg nur freistehende Masten (§ 10); Kärnten und Steiermark ohne eigene Regel in den modellierten Teilen.
* Wahlwerbung: Salzburg § 9 Abs 1 Z 4; Tirol ohne Ausnahme; Kärnten und Steiermark ohne eigene Ausnahme.
* Schutzgebiet und Altstadt: Salzburg K2-1.
* Versagung und Anspruch: „ist zu erteilen, wenn“ wird als Anspruch, „darf nur erteilt werden, wenn“ als notwendige Bedingung geführt. Tirol § 7 Abs 1 und § 19 Abs 1, 2 sowie Salzburg § 34 Abs 2 sind als nicht modelliert ausgewiesen.

## Frage 3
Durch den Typ ausschließen (K2-1). Heute: `.offen` (Ankündigung), `.bewilligung` (Anlage).

## Frage 4: Anzeige
Fristbeginn „Einlangen der vollständigen Anzeige“ wie im Text. Zwei Monate (Salzburg), zwei und vier Wochen (Kärnten) richtig. Freie Tage: beide Enden, dazwischen `offen`, als Lesart ausgewiesen. Folge des Schweigens: Die anzeigende Person darf beginnen; so im Modell. Offen bleibt nur K2-4.

## Frage 5: Strafen und Verjährung
Beträge stimmen. Verschulden, Bemessung und Ersatzfreiheitsstrafe (außer Salzburger Höchstmaß) sind als nicht modelliert genannt. Verjährung nutzt `VStG.Verjaehrung`, keine zweite Fristrechnung; der Baustein ergänzt nur das Fortdauern. Ein Jahr und drei Jahre wie §§ 31, 32 VStG geltende Fassung; Übergänge fehlen (K1-1, K1-2), Grenztage fehlen (K3-3).

## Frage 6
Steiermark ohne Graz ist richtig (K4-2). Tirol: § 23 ist richtig abgebildet; `baubewilligungErforderlich` ist eine freie Eingabe ohne Anschluss an `TBO.Querschnitt` (dort ergibt `schutzzone = true` `none`); kein Fehler, ein Verweis im Kopf wäre nützlich. Raumordnung ist nicht berührt.

## A bis E
* A: siehe K1-1 bis K1-3. Die Übergangsbestimmungen der Tiroler Novelle LGBl 51/2026 stehen nicht im konsolidierten Text und wurden nicht gelesen.
* B: K2-1 bis K2-4, K4-2. Keine gleichnamigen Sätze gefunden. Die Sätze, die nur Definitionen entfalten, sind als „Ausgewiesen“ gekennzeichnet.
* C: Gelesen (Rechtssätze bzw. beim LVwG Kärnten Text und Rechtssatz): Ra 2019/06/0059, Ra 2018/06/0055, Ra 2018/06/0254, 2010/06/0203, 89/06/0114, 91/06/0140, 93/06/0241, Ra 2021/06/0232 (L01, L04), 2008/05/0078, KLVwG-2706/4/2015. Alle tragen die Wiedergabe, Ausnahme K4-5. „Nichts gefunden“: K3-1, K3-2.
* D: Keine lokalen Pfade, keine Namen von Privatpersonen gefunden. `site/befunde.md:92` stimmt mit dem Modell (Salzburg mit dem Vorbehalt K1-1). Keine veröffentlichten Ergebnisse geändert, CORRECTIONS.md nicht nötig.
* E: `stellen --streng` 0 Fehler; `hinweise` nichts zu diesen Dateien; `zitate --offline` OK, aber 34 Dokumente ohne Text im Zwischenspeicher übersprungen; `zitate_gate` und `kernlogik` ohne Fehler; `check_sources.sh --ohne-tests` rc 0. Eigener Abgleich aller „…“-Zitate in den OBG-Modulen gegen die geholten Texte: wörtlich (nur Großschreibung am Zitatanfang abweichend).

## Nicht geprüft
Kein Lean-Build, keine Mutation, kein Gate. Bergführer und Rettungsdienst. Materialien. Novellentexte der Landesgesetzblätter (auch LGBl 61/1996 und 51/2026). Frühere Fassungen nur stichprobenweise (Tirol §§ 5, 17 zum 1. 1. 2026; VStG § 31 zum 1. 1. 2012). Rechtsprechung der ordentlichen Gerichte und des VfGH; die übrigen Treffer der Suchen nicht gelesen.
