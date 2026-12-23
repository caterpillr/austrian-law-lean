# Review PR #1272: Sammlungsgesetze Steiermark, Salzburg, Tirol, Kärnten, Wien, Vorarlberg

Zweiter Leser, 23. Dezember 2026. Gegengelesen: alle sechs Gesetze im RIS-Volltext (Fassung 22. 12. 2026), VfGH K II-4/79, VwGH 90/01/0217
und VGW-001/003/25424/2014 im Text, VwGH 0266/67, 1400/66, 1411/66 und 0225/69 nur als Rechtssätze, BGBl. 685/1988 (PDF).
Pfade ohne Präfix liegen unter `AustrianLawLean/`.

Gesamtbild: Die Grundfälle (Bewilligungspflicht, Strafhöchstbeträge, Altersgrenzen, Ausnahmenlisten) stimmen mit dem Text überein.
Zu ändern sind vor allem die zurückgerechneten Fristen, Tirol § 6, der fehlende Geltungsbeginn und die fehlenden Gesetzesseiten.

Anzahl: K1: 1 · K2: 4 · K3: 4 · K4: 7

## K1: falsches Rechtsergebnis

### K1-1 Zurückgerechnete Fristen werden zum nächsten Werktag hin geöffnet
`SbgSG/Sammlung.lean:154`, `KtnSG/Sammlung.lean:173`, `Fragen/Sammlungen.lean:45` und `:77`

Sbg § 3 Abs 2: „… sind zwei Wochen vor ihrem Beginn anzuzeigen“. K-SG § 3 Abs 1: „spätestens vier Wochen vor dem beabsichtigten Beginn“.

Fällt der 14. bzw. 28. Tag vor Beginn auf einen Sonntag, gibt das Modell für die Eingabe **danach** (13 bzw. 27 Tage vorher, Montag) `.offen`.
Damit wird die Vorlauffrist verkürzt. Die Projektregel (`Grundlagen/Fristende.lean`, `Fristfunktion.rueckwaerts`) sagt: Bei einer
zurückberechneten Frist ist höchstens zwischen dem rechnerischen Ende und dem **vorangehenden** Werktag offen, „nie den nächsten Werktag“.
Belege dort: Art 1 Abs 1 letzter Satz EuFrÜb („nicht auf Fristen anzuwenden, die zurückberechnet werden“), RS0116194, OGH 10 ObS 90/20p.
Die Rechtssätze sind zivilrechtlich; § 33 Abs 2 AVG („das Ende einer Frist“) ordnet eine Verschiebung nach hinten ebenfalls nicht an.
Falsch ist damit auch die Antwort „War er ein Sonntag, lässt das Modell die Antwort offen“.

Vorschlag: über `Fristfunktion.rueckwaerts` rechnen (mit `Tag`); 13 Tage vor Beginn ist zu spät. Die zwei Fragen und den PR-Text
(dritte offene Frage) anpassen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 Fristen von Hand mit freier Zahl `verschiebung`, ohne Kalender
`KtnSG/Sammlung.lean:185` (dazu `:173`, `SbgSG/Sammlung.lean:154`)

AGENTS.md: „Fristen nie von Hand rechnen … nie als `Tag + n` mit eigenem Vergleich. Ein Grenzfall mit Fristende auf einem Feiertag
gehört zu den Beispielen.“ Hier gibt der Aufrufer eine beliebige Zahl ein: `rechnungRechtzeitig 1000 999999 = .ja`. Kein Datum, kein
Karfreitag, kein 24. Dezember, kein Feiertagsbeispiel.

Der Docstring `:184` sagt „beide Wege führen zum nächsten Werktag“. Das stimmt nicht für jeden Tag: § 33 Abs 2 AVG nennt „Karfreitag oder
24. Dezember“, Art 5 EuFrÜb nur „Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird“;
der 24. Dezember ist nicht notifiziert. Fällt der 56. Tag auf Donnerstag, den 24. 12., hängt das Ergebnis an der Fristart.

Vorschlag: § 6 Abs 1 über `Grundlagen.Fristende.endeAvgOderArt5` / `rechtzeitigAvgOderArt5`; Beispiele mit 24. 12. und Karfreitag.

### K2-2 Tirol § 6 bei ausgenommenen Sammlungen: `offen`, obwohl der Text verbietet
`TirSG/Sammlung.lean:108`, `:134`, Befund `:63`, `site/befunde.md`

§ 6: „Das Aufsuchen von Dienststellen und Anstalten … und von Schulen zur Durchführung von Sammlungen ist verboten.“ § 3 befreit nur von
der Bewilligung („Einer Sammlungsbewilligung bedürfen nicht“), § 10 Abs 1 lit e straft das Aufsuchen ohne Vorbehalt. § 2 Abs 2 lit a
schränkt ausdrücklich auf „bewilligungspflichtige“ ein, § 6 nicht. Die Tatsache `dienststelle` heißt laut Felddoku, dass eine Stelle
„aufgesucht“ wird; wer als Angehöriger untereinander sammelt (§ 3 lit b, h), sucht nicht auf und hat `false`. Bei `true` ist die Antwort
also `.nein`, auch für eine etwa von einer Gemeinde veranstaltete Sammlung. Die zweite „offene Frage“ des PR ist am Text lösbar.

Vorschlag: `.nein`; die Frage, wann Angehörige „aufsuchen“, in die Felddoku.

### K2-3 Kein Geltungsbeginn: jede Antwort gilt auch für frühere Sachverhalte
alle sechs Module (keine Funktion kennt ein Datum)

Die Köpfe nennen nur „Fassung vom 22. Dezember 2026“. Verwendete Fassungen gelten laut RIS erst ab: Stmk § 5 10. 10. 1969, § 10
1. 1. 2002; Sbg § 3 27. 2. 1999, § 10 1. 1. 2002; Tir § 10 31. 3. 2017; Ktn §§ 4, 6 1. 1. 2014; Wien §§ 1, 6, 7, 8 16. 4. 2014; Vbg
§ 2 3. 9. 1993, §§ 3, 4, 5, 9 11. 12. 2013. Übergang: Stmk § 11 Abs 3 und Tir § 11 (bei Inkrafttreten schon bewilligte Sammlungen nur
§§ 7/8 bzw. 6/7/9), Sbg § 11 (LSB40002351), Stmk §§ 10a, 12.

Vorschlag: je Modul ein Stichtag (davor `none`/`offen`) oder wenigstens die Geltungsdaten je Paragraph als Annahme im Kopf.

### K2-4 Erteilung ergibt `ja`, wo der Text nur eine notwendige Bedingung oder ein „kann“ nennt
`StmkSG/Sammlung.lean:193`, `WrSG/Sammlung.lean:167`, `VbgSG/Sammlung.lean:139`

Stmk § 4 „nur dann zu bewilligen, wenn“; Wien § 2 Abs 2 „darf nur erteilt werden, wenn“; Vbg § 4 Abs 1 „kann erteilt werden, wenn“.
AGENTS.md: Ist die notwendige Bedingung erfüllt, „ist es nicht schon ‚ja‘“. Die Docstrings sagen „Voraussetzungen erfüllt“, der Wert heißt
trotzdem `.ja` wie bei Tirol und Kärnten, wo „ist zu erteilen“ steht. Derselbe Ausgang bedeutet in zwei Ländern Verschiedenes.

Vorschlag: eigener Ergebnistyp (`ausgeschlossen`, `voraussetzungenErfuellt`, `offen`) oder `.offen` statt `.ja`.

## K3: fehlende Prüfung

### K3-1 Monatsfristen nicht gerechnet, obwohl ableitbar
`TirSG/Sammlung.lean:72`, `WrSG/Sammlung.lean:76`

Tir § 4 Abs 1 „spätestens zwei Monate vor“, Wien § 2 Abs 1 „spätestens zwei Monate vor“, Wien § 6 Abs 1 „Spätestens drei Monate nach
Abschluss“. § 32 Abs 2 AVG regelt Monatsfristen (gleiche Zahl, sonst Monatsletzter), `AVG.Fristen.fristEndeMonate` gibt es, die
Rückrechnung samt offenem Bereich `Fristfunktion.rueckwaerts`. Die Begründung „nicht gerechnet“ trägt nicht (Rechenregel ist modellierbar).

Vorschlag: rechnen, mit Grenzbeispielen (Monatsende, Wochenende).

### K3-2 Keine Gesetzesseite für alle sechs Gesetze
`site/gesetze/land/` (kein Eintrag, keine Datei)

`tools/gesetze_gliederung.py pruefen` meldet sechs Hinweise („… hat noch keine Seite“).
Vorschlag: `liste-land --land <Land>` und `abholen --land <Land> --fehlende`.

### K3-3 Salzburg: Verbot und Sperren außerhalb des Modells ergeben `ja`
`SbgSG/Sammlung.lean:73`, `:122`, `:166`

§ 6 Abs 3: „Das Sammeln unter Berufung auf eine Befürwortung amtlicher Empfehlungen ist unzulässig.“ `verbotFrei` gibt dann `.ja`
(im Kopf eingeräumt). § 7 Abs 1 bis 3: während der Sperre dürfen Sammlungen nicht „bewilligt“ werden; `bewilligungErgebnis true .ja = .ja`
(Wien bekam die entsprechende Sperre, Salzburg nicht). Beides sind einfache Bool-Tatsachen.

Vorschlag: zwei Felder mit `.nein`, je ein Grenzbeispiel.

### K3-4 Internet und Bankkonto: je Land verschieden, weder Modell noch Frage zeigt es
alle Module, Felddoku `oeffentlich`/`aufforderung`

Ktn § 2 lit d nimmt E-Mail und Internet aus (Bewilligung), Wien § 1 Abs 3 sagt für „elektronische Kommunikationsmöglichkeiten“: kein
öffentliches Sammeln. Sbg § 2 Abs 1 erfasst „jede mündliche oder schriftliche Aufforderung“ und nimmt nur Zeitungsaufrufe u. a. aus. Stmk
§ 3 Z 7, Tir § 3 lit e und Vbg § 3 lit g nennen Versand, Plakat, Presse, Film, Rundfunk, aber kein Internet; ob ein Aufruf im Netz mit
Kontonummer dort bewilligungspflichtig ist, ist eine offene Auslegungsfrage, die in der Eingabe `oeffentlich` verschwindet.

Vorschlag: in Felddoku und „Nicht modelliert“ je Land nennen; eine Frage mit „Offen“.

## K4: Text

- **K4-1** `TirSG/Sammlung.lean:51`: „entspricht im Wortlaut § 2 Abs 2 lit b“ stimmt nicht. Der Entwurf (§ 2 Z 2) sagt „beim Vertrieb
  von Waren **oder beim Aufsuchen von Bestellungen**“ und knüpft an seinen § 1 Abs 1 lit b an; Tirol: nur „beim Vertrieb von Waren“.
  Vorschlag: „entspricht weitgehend; das Aufsuchen von Bestellungen nennt Tirol nicht“.
- **K4-2** `StmkSG/Sammlung.lean:46` (gleich in allen Köpfen): „Weitere Treffer … darunter VfGH 4. 10. 1967, G 5, 6/67“. Diese
  Entscheidung ist mit den genannten Abfragen kein Treffer; sie wird nur im Rechtssatz zu 1411/66 zitiert. Vorschlag: so sagen.
- **K4-3** `WrSG/Sammlung.lean:38`: Das Zitat § 8 Abs 1 lässt „sofern keine gerichtlich strafbare Handlung vorliegt“ weg; diese
  Subsidiarität und der Verfall stehen auch nicht unter „Nicht modelliert“. Umgekehrt verweist `WLSG/Strafrahmen.lean:95` auf „§ 8 des
  Sammlungsgesetzes“; ein Querverweis zwischen den Modulen fehlt.
- **K4-4** Sätze ohne Rechtsgehalt: vier `geldstrafe_cent` (`rfl`); `56000 ≤ 210000` (`WrSG/Sammlung.lean:143`); `frage_ktn_verein`
  (`Fragen/Sammlungen.lean:71`) beweist, dass die Eingabe `.offen` wieder `.offen` ist; `foerderbeitritt_ohne_bewilligung_nein`
  (`KtnSG/Sammlung.lean:150`) setzt die Wertung voraus und sagt nichts über Förderbeitritte, der Name verspricht mehr.
- **K4-5** Gleichnamige Sätze (`ausnahme_ja` 4×, `ohne_bewilligung_nein` 3×, `ankuendigung_vor_bewilligung_verboten` 3×,
  `geldstrafe_cent` 4×, `fehlender_zweck_nein` 2×) entgegen CONTRIBUTING „Satznamen sind im ganzen Projekt eindeutig“.
- **K4-6** VwGH 90/01/0217 ist in `KtnSG`, `WrSG` und der Antwort zu Kärnten zitiert, hat aber keinen Eintrag in `stand/`. `PLAN.md`
  hat keinen Eintrag zum Paket.
- **K4-7** Fragen: `frage_wien_abrechnung` sagt nicht, dass die nächste Sammlung eine Straßen-, Haus- oder Gaststättensammlung ist (bei
  Sammelbüchsen wäre die Antwort anders). Die Lesart „frühere Sammlung“ (`WrSG/Sammlung.lean:113`) nennt nicht, wessen Sammlung (desselben
  Veranstalters). `frage_sbg_anzeige` („Sammlung nach § 3 Abs 2“) ist für Laien unverständlich; gemeint sind Parteien und
  Rettungsorganisationen. `StmkSG/Sammlung.lean:240` („bis zur Kundmachung einer Änderung unverändert“) kann entfallen.

## Antworten auf die Fragen

### 1. Je Gesetz

**Steiermark**

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| §§ 1–3, 7 | `verbotFrei` | Bewilligung; § 3 „keine Anwendung“; § 7 „sind verboten“ | stimmt |
| § 1, § 10 | `uebertretungOhneBewilligung` | Übertretung des § 1 | stimmt (objektiver Tatbestand) |
| § 4 | `Erteilung.ergebnis` | „nur dann … wenn“ | `ja` zu stark (K2-4) |
| § 5 Abs 4 | `sammlerAltersOk` | 12; unter 18 nur tagsüber bei Straßensammlungen | stimmt |
| § 6 | `ankuendigungZulaessig` | vor Bewilligung nicht öffentlich ankündigen | stimmt |
| § 10 Abs 1 | `geldstrafeMaxCent` | 218 Euro, Arrest 2 Wochen, Verfall | Betrag stimmt |

**Salzburg**

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| §§ 1–5, 7, 8 Abs 3 | `verbotFrei` | Bewilligung; Ausnahmen; Sperren; Aufsuchen unzulässig | stimmt für die genannten §§; § 6 Abs 3 fehlt (K3-3) |
| § 3 Abs 2 | `anzeigeRechtzeitig` | zwei Wochen vor Beginn | K1-1, K2-1 |
| § 4 Abs 1, 2 | `bewilligungErgebnis` | freies Ermessen; Glaubhaftmachung | `nein` als Lesart ausgewiesen; § 7 fehlt (K3-3) |
| § 4 Abs 3 | `zustaendigkeit` | Bürgermeister, BVB, Landesregierung | stimmt |
| § 10 Abs 1 | `geldstrafeMaxCent` | 220 €, Arrest 4 Wochen, subsidiär zu § 3b LStG | Betrag stimmt |

**Tirol**

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| §§ 1–3, 6 | `verbotFrei` | Bewilligung; Aufsuchen verboten | K2-2 |
| § 2 Abs 2 lit a | `ankuendigungVerboten` | vor Rechtskraft | stimmt |
| § 2 Abs 2 lit b | `warenhinweisZulaessig` | Hinweis nur bei gesamtem Erlös | stimmt |
| § 4 Abs 2, 4 | `Erteilung.ergebnis` | „ist zu erteilen“ / „ist zu versagen“ | stimmt |
| § 4 Abs 1 | `antragsErgebnis` | zwei Monate vorher eingelangt | `offen` vertretbar; Frist fehlt (K3-1) |
| § 10 | `geldstrafeMaxCent` | 730 Euro | stimmt |

**Kärnten**

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 1 Abs 1–4, § 2 | `istSammlung`, `verbotFrei` | Aufforderung; Vereinsbeitritt; Erwerbstätigkeit nicht erfasst | stimmt, `offen` bei Nichtgeltung ehrlich |
| § 3 Abs 1 | `antragRechtzeitig` | vier Wochen vorher | K1-1 |
| § 3 Abs 2, 5 | `Erteilung.ergebnis` | „ist zu erteilen“ / „ist zu versagen“ | stimmt |
| § 6 Abs 1 | `rechnungRechtzeitig` | acht Wochen nach Abschluss | Grenze stimmt, Rechnung K2-1 |
| § 9 Abs 1 | `geldstrafeMaxCent` | 800 Euro | stimmt |

**Wien**

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| §§ 1, 2, 7, 8 Abs 1 Z 1 | `verbotFrei` | Bewilligung des Magistrats | stimmt |
| § 6 Abs 3 | `abrechnungVerlangt`, `bewilligungRechtswidrig` | Z 1, 2, 4 | stimmt (Lesart, K4-7) |
| § 2 Abs 2, 3 | `erteilungErgebnis` | „darf nur“; versagen oder Bedingungen | K2-4 |
| § 2 Abs 4 | `ankuendigungZulaessig` | vor Bewilligung nicht | stimmt |
| § 8 Abs 1 | `geldstrafeMaxCent` | 2 100 Euro | stimmt |

**Vorarlberg**

| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| §§ 1–3 | `bewilligungspflichtig`, `verbotFrei` | Inland und „vom Geltungsbereich aus veranlasst und leitet“ | stimmt |
| § 4 Abs 1 | `Erteilung.ergebnis` | „kann erteilt werden“ | K2-4 |
| § 4 Abs 2 | `ankuendigungZulaessig` | vor Bewilligung unzulässig | stimmt |
| § 5 Abs 2 lit c | `sammlerAlterVorgabeErfuellt` | Vorgabe 14 Jahre | stimmt |
| § 9 Abs 2 | `geldstrafeMaxCent` | 700 Euro | stimmt |

### 2. Begriff und Bewilligungspflicht
| | öffentlich | geschlossener Kreis | Netz | Warenverkauf | Mitgliederwerbung |
|---|---|---|---|---|---|
| Stmk | öffentlicher Ort oder Haus zu Haus | § 3 Z 6, ganzes Gesetz aus | ungenannt | Feilbieten mit Erlöshinweis | ungenannt |
| Sbg | jede Aufforderung an Mehrheit, ortsunabhängig | § 5 nur bewilligungsfrei, § 1 bleibt | nicht ausgenommen | mit Hinweis | ungenannt (§ 2 Abs 3 nur Spendenaufruf an Mitglieder) |
| Tir | öffentlicher Ort oder Haus zu Haus | § 3 lit f, g, nur Bewilligung | ungenannt | § 2 Abs 2 lit b | ungenannt |
| Ktn | ohne Ortsmerkmal | § 2 lit e, f | ausgenommen | Ankauf für gute Zwecke | § 1 Abs 4 (Wertung) |
| Wien | von Person zu Person, Büchsen | § 7 Z 3 (wohltätig, geschlossener Raum) | kein Sammeln | mit Hinweis, Vorbehalt GewO | § 7 Z 6 frei; § 8 Abs 1 Z 5 strafbar (nicht modelliert) |
| Vbg | Mehrheit; Waren nur Person zu Person | § 3 lit d, ganzes Gesetz aus | ungenannt | § 2 lit b | § 3 lit i frei |

Haus- und Straßensammlung sind überall erfasst. Auslandsbezug regelt nur Vorarlberg. Die Unterschiede stehen überwiegend im Text; im
Modell verschwinden sie in der Eingabe `oeffentlich` (außer Ktn § 1 Abs 4, Tir lit b, Vbg § 1 Abs 2). Unterschiede, die nur das Modell
macht: `ja` bei der Erteilung (K2-4) und die Sperre bei der Erteilung (Wien ja, Salzburg nein).

### 3. Ausnahmen
- Kirchen: Stmk Z 3 (Versammlungsräume, Veranstaltungen, Angehörige; kirchlich oder karitativ), Sbg Z 4 (bei Religionsangehörigen), Tir
  lit c (Angehörige; kirchlich, gemeinnützig, mildtätig), Ktn lit c (Angehörige; nur kirchlich), Wien Z 1 (nur in Räumen der
  Religionsausübung, auch Bekenntnisgemeinschaften), Vbg lit a (kirchlich; Mitglieder oder Gottesdiensträume).
- Parteien: Stmk Z 2 (Landtagsparteien), Sbg Z 3 (mit Anzeige bei offenem Kreis), Ktn lit j (Name erkennbar); Tir, Wien, Vbg: keine.
- Rotes Kreuz: Sbg Z 5 (mit Anzeige), Ktn lit l; sonst keine. Vereine intern: Stmk Z 6, Tir lit f, Ktn lit e, Vbg lit d.
- Ganzes Gesetz aus: Stmk, Sbg § 3 (vorbehaltlich Abs 2), Vbg. Nur Bewilligung: Tir, Ktn, Wien.
- Befund in `site/befunde.md`: Steiermark und Salzburg stimmen; der Tirol-Teil fällt mit K2-2.

### 4. Fristen
Antrag: Tir 2 Monate (eingelangt), Ktn 4 Wochen (eingebracht), Wien 2 Monate; Stmk, Sbg, Vbg ohne Frist. Anzeige nur Sbg (14 Tage).
Abrechnung: Ktn 8 Wochen, Wien 3 Monate; Stmk, Sbg, Tir, Vbg nur auf Verlangen. Versagung: Tir, Ktn zwingend bei fehlender
Voraussetzung; Wien Abs 3 „zu versagen oder … Bedingungen“; keine Rechtsfolge für verspäteten Antrag im Text (`offen` richtig).
Monatsfristen sind ableitbar (K3-1). `Grundlagen.Fristende` wird von keinem Modul benutzt (K1-1, K2-1).

### 5. Alter, Strafen, VStG
Mindestalter nur Stmk (12/18) und Vbg (14, als Vorgabe im Bescheid). Höchstbeträge wie im Text: 218, 220, 730, 800, 2 100, 700 Euro
(feste Beträge, kein Index). Verfall: Stmk (auch selbständig), Sbg (kann), Tir und Ktn (erschwerende Umstände, bei lit a auch ohne), Wien
(kann), Vbg (zwingend, sonst Wertersatz). Arrest: Stmk 2 Wochen, Sbg 4 Wochen. Ersatzfreiheitsstrafe (§ 16 VStG), Verschulden (§ 5 Abs 1
VStG, vom VGW für Wien als Ungehorsamsdelikt angewandt) und Verjährung (§ 31 VStG) sind nirgends modelliert; kein Modul behauptet dazu
etwas Falsches.

### 6. Die vier „Offenen Fragen“
1. Sbg versäumte Anzeige: Der Text verlangt Anzeige, kein Verbot der Sammlung; § 10 bestraft die Übertretung. `offen` ist vertretbar,
   gute Gründe sprechen für „nur Übertretung“. Rechtsprechung nicht gefunden.
2. Tirol § 6: am Text lösbar, `nein` (K2-2).
3. Zurückgerechnete Fristen: nicht zum nächsten Werktag (K1-1); offen bleibt nur, ob der freie Tag selbst oder der Werktag davor.
4. Monatsfristen: ableitbar (K3-1).

Die Analogie VwGH 90/01/0217 für Kärnten ist tragfähig und als Analogie gekennzeichnet. § 2 Abs 4 NÖ und § 1 Abs 4 K-SG sind fast
gleich; Kärnten fehlen „ernstlich“ und „nur“, was die Übertragung eher erleichtert. Die Entscheidung trug das Ergebnis (Abweisung,
gestützt auf Statuten und Erklärungstext), kein obiter.

### 7. Verhältnis zu anderen Modulen
Keine Sammlungsgesetze für Burgenland, Niederösterreich und Oberösterreich im Projekt. `Spendenrecht` und `SpG` nicht verknüpft
(kein Widerspruch gefunden, nicht vertieft). `WLSG` § 2 Abs 3 hängt am Wiener Sammlungsgesetz (K4-3). Gemeinderecht: die
Bürgermeisterzuständigkeit ist nur für Salzburg modelliert, sonst als nicht modelliert genannt (Stmk § 9, Tir § 5, Ktn § 5, Vbg § 5).

## Übrige Punkte
- **Rechtsprechung:** K II-4/79 (entschieden, zum Entwurf), 90/01/0217 (entschieden), VGW (entschieden, erste Instanz; 560 Euro und
  „Karten nicht erwiesen“ stimmen), 0266/67 (Rechtssätze). Art IV BGBl. 685/1988 stimmt wörtlich mit der Wiedergabe überein.
- **„Nichts gefunden“:** nachgesucht mit „Sammlungsgesetz“, Norm „SammlungsG“, „Sammlungsbewilligung“ (vier Gerichte bzw. drei),
  „Haussammlung OR Straßensammlung“. Zu Steiermark, Salzburg, Tirol nichts gefunden: bestätigt.
- **CORRECTIONS.md:** kein veröffentlichtes Ergebnis geändert, kein Eintrag nötig. Keine lokalen Pfade oder Namen von Privatpersonen.
- **Werkzeuge:** `stellen.py --streng` (keine Stellen-Tags), `hinweise.py` 0 Fehler, 1 Hinweis (`ohne_entlohnung_zaehlt_lit_d_nicht`,
  Name verneinend, Ergebnis `.ja`), `zitate.py --offline` OK (44 Dokumente ohne Text im Zwischenspeicher übersprungen),
  `zitate_gate.py` ohne Fehlschlag (Bestand sinkt), `check_sources.sh --ohne-tests` OK, `kernlogik.py` 0 harte Verstöße.

## Nicht geprüft
- Kein Lean-Bau, keine Mutation, kein Gate, keine Selbsttests, kein `check_links.sh`.
- Volltexte zu 0266/67, 1411/66, 1400/66, 0225/69, G 5, 6/67 und Ra 2024/08/0017 (Treffer zu „Sammlungsbewilligung“) nicht gelesen.
- Frühere Fassungen der Gesetze nicht gelesen; Geltungsdaten aus den RIS-Metadaten.
- Sbg Landes-Polizeistrafgesetz § 3b, Vbg Landes-Sicherheitsgesetz, Materialien: nicht gelesen.
