# Review PR #1594: Tierzucht Wien, Tirol, Salzburg und Wiener Landessanitätsrat (30. 12. 2026)

Inoffiziell, keine Rechtsauskunft. Gelesen, nichts gebaut.

**Funde:** K1: 0 · K2: 6 · K3: 3 · K4: 6

**Vor dem Merge beheben:** 1 bis 6. Empfohlen im selben PR: 7.

## Schwerpunkte, kurz

* Besamung, Samen, Embryonen: Die Voraussetzungen stimmen am Wortlaut. Die Abweichungen sind richtig (Tirol § 10 lit. b, Salzburg § 14 Abs 1, Wien § 10 Z 3 ohne Verlangen). Das gemeinsame Modul teilt nur Gleiches. Die Unterschiede bei Überprüfung und Anzeige werden je Land überschrieben.
* Fristen und Schweigen: Beginn, Ende und Randtage der Anzeige, der vier Wochen, der 60 und 90 Tage stimmen (siehe aber Fund 6).
* Alte Belege: Für einen Beginn vor Inkrafttreten kommt `none`; neues Recht wird nicht angewendet.
* Strafen: 7.300 Euro in allen drei Ländern. Versuch in Wien und Salzburg strafbar, in Tirol nach VStG nicht. Verfall nur in Tirol. Keine Subsidiaritätsklausel. Ergebnisse unverändert, nur Kopftext.
* Landessanitätsrat: Wiederbestellung, Einberufung, Beschlussfähigkeit, Stimmen, geheime Abstimmung, fiktive Genehmigung ohne Befund.
* Fassungen zum 1. 1. 2027: In allen vier Gesetzen keine andere Dokumentnummer als in `stand/` (Wien TZG: alle 23 seit 5. 11. 2022).

## K2

**1. `Fragen/TierzuchtLaender.lean:52` (`wien_zwei_strafen`): Umkehrschluss in der Antwort.**
„Eine einzige Verwaltungsstrafe genügt dafür nicht“. § 12 Abs 3 Wr. TZG: „jedenfalls dann nicht gegeben, wenn …“; Abs 1 verlangt „fachlich geeignet und verlässlich“. Ob eine Strafe die Verlässlichkeit nimmt, ist offen. Kein Satz deckt die Aussage. Der mitgelieferte Fund dazu gilt als erledigt, der Satz steht unverändert.
Vorschlag: „Eine einzige Verwaltungsstrafe schließt Sie nicht schon für sich zwingend aus; die Behörde prüft die Verlässlichkeit trotzdem.“

**2. `aufzubewahren` (`WrTZG/Besamung.lean:326`, `TirTZG/Besamung.lean:307`, `SlbgTZG/Besamung.lean:268`) widerspricht `belegAufzubewahren`.**
Der Docstring nennt auch die Belegung (§ 7 Abs 1 / § 6 Abs 1 / § 10 Abs 1). Eine Herdeneingabe fehlt, daher `true` auch dort, wo `belegAufzubewahren true …` `false` ergibt. Normtext (Wien § 7 Abs 2): „Abs. 1 gilt nicht für Betriebssysteme, in denen weibliche Tiere mit Vatertieren in einer gemeinsamen Herde gehalten werden.“
Vorschlag: Belegung aus Docstring und Beispielen von `aufzubewahren` nehmen.

**3. `@key` für die Löschpflicht an der falschen Funktion** (`WrTZG/Verfahren.lean:126` `p18/abs5`, `TirTZG/Verfahren.lean:97` `p20/abs5`, `SlbgTZG/Verfahren.lean:283` `p24/abs6`).
`zuchtbuchAufzubewahren` rechnet keine Löschung („längstens sieben Jahre nach der letzten inhaltlichen Verarbeitung zu löschen“). Gerechnet wird sie in `Tierzucht.Verfahren.loeschpflicht` (Zeile 160), die kein Ländermodul verwendet.
Vorschlag: je Land eine kleine Funktion auf `loeschpflicht` und den Schlüssel dorthin.

**4. `TirTZG/Besamung.lean:18, 143, 152`: Kopf behauptet eine Datumssperre, die fehlt.**
„für § 9 vor dem 1. Jänner 2022 … `none`“. `berichtPflicht` und `verbotBefugnis` haben keinen Tag und antworten für jede Zeit. Ähnlich unbedingt: „Für Ereignisse davor antwortet das Modell `none`“ (`TirTZG/Verfahren.lean:17`, `SlbgTZG/Verfahren.lean:17`), obwohl etwa `rechtVerlorenNach…` und die Anerkennungsfunktionen keinen Tag kennen. Das Wiener Verfahrensmodul schränkt richtig ein.
Vorschlag: Tag als Eingabe oder Aussage auf „Funktionen mit Ereignistag“ begrenzen.

**5. `SlbgTZG/Verfahren.lean:178` (`entzugGeboten`): `.nein` aus schweigendem Text.**
§ 2 Abs 6 Sbg.: „ist zu entziehen, wenn …“, ohne „nur“. Die Verordnung (EU) 2016/1012 gilt unmittelbar; Wien § 2 Abs 5 nennt ausdrücklich „neben den Fällen des Art. 6 und Art. 47 Abs. 1 lit. e“. Diese Fälle sind weder Eingabe noch geprüft. (Die Verordnung selbst wurde im Review nicht gelesen.)
Vorschlag: eine Wertung für die Fälle der Verordnung, oder Ergebnis und Docstring auf „nach Abs 6“ begrenzen und unter „Nicht modelliert“ nennen.

**6. `SlbgTZG/Verfahren.lean:28, 170–174` (§ 2 Abs 7): offene Lesart fest verdrahtet.**
„wenn innerhalb von sechs Monaten … ein Antrag … eingereicht wird“. Das Modell behandelt die sechs Monate als Verfahrensfrist (Verschiebung am freien Tag), ohne Gegenlesart und ohne Satz. Ist die Frist materiell, ist ein Antrag am Montag nach einem Samstag-Ende verspätet, und der Entzug wäre geboten; das Modell sagt `.nein`.
Vorschlag: zwischen beiden Enden `offen`.

## K3

**7. Fehlerseite für den Wiener Text fehlt** (AGENTS 3, Nr. 8a). Gegen das kundgemachte LGBl. für Wien Nr. 48/2022 (authentisches PDF) geprüft: Die Verweise stehen dort genauso, es sind keine RIS-Fehler. Das Inhaltsverzeichnis des LGBl führt „§ 15 Tierzuchtrat“ und „§ 16 Verfahren, Überwachung, Ausnahmen“.

| Stelle (Dokument) | Wortlaut | Richtiges Ziel nach dem Inhalt |
|---|---|---|
| § 2 Abs 2 (`LWI40015603`), § 3 Abs 1 (`LWI40015604`) | „des Tierzuchtrates (§ 16)“ | § 15 (`LWI40015616`) |
| § 9 Abs 2 (`LWI40015610`) | „nach Maßgabe der §§ 13 und 14“ | vermutlich §§ 12 und 13 (§ 14 regelt die Behörden) |
| § 20 Abs 3 (`LWI40015621`) | „§ 13 Abs. 2 Z 1“ und „Z 2“ | § 12 Abs 2 (§ 13 hat keine Absätze) |
| § 22 Abs 2 (`LWI40015623`) | „Verordnung im Sinne des § 18“ | § 17 (Verordnungen) |

Eine Fehlerseite für das Gesetz gibt es im Repo nicht. Vorschlag: Issue und `site/fehler/wr-tzg-2021-verweise.md`. Die Verweise in § 12 Abs 7 und 8 auf § 16 Abs 3 Z 6 sind richtig.

**8. Kein Abschnitt `## Rechtsprechung` in den sechs Ländermodulen** (`Besamung`, `Verfahren`). Es gibt einschlägige Judikatur: LVwG Tirol 22. 4. 2025, LVwG-2022/12/3456-7 (ECLI:AT:LVWGTI:2025:LVwG.2022.12.3456.7) und, nach den Metadaten mit derselben Norm, LVwG-2024/37/2765-25. Das erste wendet § 6 Abs 4 Tir. TZG 2019 an („dass unbeabsichtigtes Decken vermieden wird“, Auftrieb eines männlichen Tieres auf eine Gemeinschaftsweide); gelesen nur die Fundstellen zum TZG. Die Suche „Tierzuchtgesetz“ ergab am 30. 12. 2026: VwGH-Rechtssätze 0, LVwG 3 (eines zum Kärntner Bienenwirtschaftsrecht). Vorschlag: Abschnitt mit Suchform und Trefferzahl; § 6 Abs 4 Tirol mit diesem Erkenntnis nennen.

**9. Übersichtsseiten nicht mitgezogen und nicht begründet** (`aufbewahrung.md`, `meldepflichten.md` haben keine Tierzucht-Zeile). Höchstens fünf:
1. Belegschein und Aufzeichnung: 5 Jahre ab Belegung, beide Halter; nicht in der gemeinsamen Herde (Wr § 7, Tir § 6, Sbg § 10).
2. Besamungsdaten bzw. -schein: 5 Jahre ab Verwendung des Samens (Wr § 9 Abs 3, Tir § 8 Abs 3, Sbg § 12 Abs 3).
3. Eigenbestandsbesamer: Anzeige vor Aufnahme der Tätigkeit (Wr und Tir § 12 Abs 4, Sbg § 15 Abs 4).
4. Tirol: Erbfehler und andere wichtige züchterische Vorkommnisse unverzüglich melden, Tierhalter und Besamer (§ 9 Abs 1).
5. Embryoübertragung: Daten 5 Jahre aufbewahren (Wr § 11 Abs 2: Empfänger des Scheins).

## K4

10. `Fragen/TierzuchtLaender.lean` hat keine Abschnitte `/-! ## … -/` (PAKET: 3 bis 6 Sätze je Abschnitt).
11. Zehn Fragen sind für eine Datei viel. Für Halterinnen und Halter nützlich: Embryo selbst übertragen, Stiersamen im selben Betrieb, Belegschein, Stiersamen nur leistungsgeprüft, Verwaltungsstrafen. Die zwei Strafen-Fragen ähneln sich. Überprüfungsantrag aus anderem Mitgliedstaat, Schweigen nach Anzeige und Sitzverlegung betreffen Zuchtverbände; Pferdeembryo ist Nische. Vorschlag: nach „Halten“ und „Zuchtverbände“ gliedern.
12. `TirTZG/Besamung.lean:209` (`verwaltungsstrafe`): Feld meint nur „schwere“ Übertretungen; eine Verwaltungsstrafe wegen Tierquälerei hat keinen Platz und führte ohne Eingabe zu `keinHindernis`. § 12 Abs 3 nennt „Tierquälerei“ eigens. Docstring ergänzen.
13. `tools/vorpruefung.py`: drei Hinweise [uebersicht] (`Tierzucht/Verfahren.lean` `rechtzeitig`, `WrTZG/Verfahren.lean` `mitteilungRechtzeitig`, `WrLSRG` `einberufungsFrist`). Das sind Verbands- und Behördenfristen; im Bericht so begründen.
14. `rechtVerlorenNachAbs9/7/Herkunft` sind das bloße Oder ihrer Eingaben und `belegscheinNoetig` die Verneinung; ohne Aussagewert, höchstens so ausweisen.
15. `reviews/2026-12-30-sanitaetsrat-sprengelarzt-wien.md` prüft auch `SbgGemSanG/Sprengelarzt.lean` und eine Fragendatei dazu, mit Funden der Klasse 1. Beide Dateien sind nicht im PR und nicht im Stand. Bitte klären, ob das Paket absichtlich fehlt, und im PR nennen.

## Stichprobe: sechs „behobene“ Funde

| Fund | Im Code? |
|---|---|
| Tirol: Bescheid und Verordnung getrennt | ja |
| Wien/Salzburg: Hybridzuchtschwein ohne Identifizierung `offen` | ja |
| Belegaufbewahrung mit gemeinsamer Herde | teilweise (Fund 2) |
| `rechtVerlorenNachHerkunft` in Salzburg | ja |
| `loeschpflicht` mit Adressat | ja, aber nirgends angebunden (Fund 3) |
| „Eine einzige Verwaltungsstrafe genügt dafür nicht“ | nein (Fund 1) |

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `samenPruefungErfuellt` | Wr § 8 Z 2, Tir § 7 lit. c, Sbg § 11 Z 3 | stimmt |
| `identifizierungErfuellt`, `abgabeStehtNichtEntgegen` (Wr, Sbg) | § 8 Z 1, 3, 4; § 11 Z 1 bis 5 | stimmt |
| `anforderungen`, `abgabe…` (Tir) | §§ 7, 9 Abs 2 und 5 | stimmt |
| `verwendungStehtNichtEntgegen` | Wr § 9 Abs 1, 5; Tir § 8; Sbg § 12 | stimmt |
| `embryo…` | Wr § 10; Tir §§ 10, 11; Sbg §§ 13, 14 | stimmt |
| `verlaesslichkeit`, `taetigkeit`, `besamen` | Wr §§ 9, 12, 20; Tir §§ 8, 12, 21; Sbg §§ 12, 15, 27 | stimmt (Fund 12) |
| `belegAufzubewahren`, `aufzubewahren` | §§ 7/6/10 und 9/8/12, 11/11/14 | Fund 2 |
| `zuchtbuchAufzubewahren` | Wr § 18 Abs 4, Tir § 20 Abs 8, Sbg § 24 Abs 5 | stimmt, Schlüssel Fund 3 |
| `loeschpflicht` | § 18/20/24 | stimmt |
| `wirksam`, `rechtzeitig`, `bescheidAusserKraft` | Wr § 3 Abs 4, 5; Tir § 3 Abs 1 lit. e, f; Sbg § 6 Abs 2, 3 | stimmt |
| `anzeigestand`, `anzeige` | Wr § 3 Abs 6; Tir § 3 Abs 3; Sbg § 5 Abs 3 | stimmt (Lesarten benannt) |
| `anerkennung…`, `mitteilung…`, `entscheidung…` | Wr § 2 Abs 2 bis 4; Tir, Sbg § 2 | stimmt |
| `nichtDurchVerlegungErloschen`, `erloschenAb`, `programmstand` | Sbg § 2 Abs 5, § 3 Abs 6 | stimmt |
| `entzugGeboten`, `entzugWegenProgramm` | Sbg § 2 Abs 6, 7 | Funde 5, 6 |
| Strafparagraphen | Wr, Tir § 19; Sbg § 25 | stimmt |
| `wiederbestellbar`, `beschlussfaehig`, `beschluss`, `geheimAbstimmung` | LSRG §§ 2, 6 | stimmt |
| `einberufungRechtzeitig`, `geschaeftsordnungFiktiv` | LSRG § 5 Abs 4, § 9 Abs 2 | stimmt (Lesarten benannt) |

## Werkzeuge

`stellen.py --streng` (geänderte Module ohne Fragen/Strafen): 0 Fehler, 0 Warnungen. `stellen.py`: 0 Fehler. `hinweise.py`: 0. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: keine Ausgabe. `zitate.py --offline`: 4 Treffer in `site/module.md` außerhalb der neuen Zeilen; viele Dokumente ohne Zwischenspeicher, daher nur teilweise geprüft.

## Nicht geprüft

Build, Mutation, Gate. Verordnung (EU) 2016/1012 (Zusammenspiel mit Art. 5 und 12 nur über die Landesnorm). `Grundlagen`-Fristbausteine nur an den Signaturen und Beispielen. Zweite LVwG-Entscheidung nicht gelesen. Tiroler Verweise auf „(§ 16)“ nicht nachgeschlagen.
