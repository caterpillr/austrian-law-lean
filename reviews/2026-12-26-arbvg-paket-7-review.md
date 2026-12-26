# Review ArbVG Paket 7 (§§ 244 bis 272, Art. 1 bis 4, 79)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweitleser, Stand 26. Dezember 2026, Diff `ed85e8b1b...arbvg-7`. Inoffiziell, keine Rechtsauskunft. Nichts gebaut: Aussagen über Lean-Sätze und Mutationen sind nicht geprüft.

Kürzel: `244` = ArbVG/MitbestimmungKraftGesetzes244.lean, `247` = MitbestimmungsRechte247, `252` = SeStrafbestimmungen252, `254` = EuropaeischeGenossenschaft254, `258` = MitbestimmungUmgruendung258, `272` = Wirksamkeit272, `F` = Fragen/MitbestimmungImKonzern.lean (alle unter AustrianLawLean/). Zahlen nach dem Doppelpunkt sind Zeilen.

**Ergebnis: K1 4, K2 13, K3 4, K4 10.**

## K1: falsches Rechtsergebnis

### K1.1 Befunde-Seite „Vier Jahre Nachlauf“: falscher Fristbeginn (site/befunde.md:34)
Text: „Wird eine … Firma später umgegründet und würde die Mitbestimmung dadurch sinken, gelten die bisherigen Regeln noch vier Jahre“.
§ 262 Abs 2: „… gelten für die Dauer von vier Jahren **nach Wirksamwerden der grenzüberschreitenden Verschmelzung** die … maßgeblichen Mitbestimmungsregelungen … weiter.“ (§§ 266, 270 entsprechend.)
„noch vier Jahre“ liest sich ab der späteren Umgründung. Wer sechs Jahre danach umgründet, hat keinen Schutz. Das Modell rechnet richtig, nur der Text ist falsch.
Vorschlag: „Die bisherigen Regeln gelten weiter, aber nur bis vier Jahre nach Wirksamwerden der ersten, grenzüberschreitenden Umgründung. Danach endet der Schutz.“

### K1.2 `frage_genossenschaft_antrag`: „Kommt man mit einem Antrag zur Mitbestimmung? Ja“ (F:60)
§ 254 Abs 3 führt nur zur Anwendung des VII. Teiles. Mitbestimmung kraft Gesetzes gibt es nach § 257 Abs 4 „nur dann …, wenn in mindestens einer der beteiligten juristischen Personen Mitbestimmung besteht und sich auf mindestens 50% … erstreckt oder … sofern das besondere Verhandlungsgremium einen entsprechenden Beschluss fasst.“ Bei einer Gründung durch natürliche Personen besteht in der Regel keine. Die Antwort verspricht das Gegenteil (falsche Beruhigung). Zudem fehlen „nach deren Eintragung“ und „aus mindestens zwei verschiedenen Mitgliedstaaten“ für die 11 Anträge. „Stellt nur 10 jemand“ ist kein Deutsch.
Vorschlag: „Nicht unmittelbar. Mit dem Antrag nach der Eintragung gelten in Österreich die Regeln über die Beteiligung der Arbeitnehmer. Nötig ist mindestens ein Drittel aller Beschäftigten aus zwei Mitgliedstaaten, bei 33 also 11. Ein Sitz im Aufsichtsrat folgt daraus allein noch nicht.“

### K1.3 `arbvgMbNachfolge` wendet die neue Regel auf Altfälle an (258:473)
Vorfassung § 262 (NOR40091863, Stand 1. 1. 2022 abgerufen): nur nachfolgende **innerstaatliche** Verschmelzung, Schutz „für eine Dauer von **fünf** Jahren nach Wirksamwerden“. Die Funktion hat keine Zeitgrenze: `wirksam` 1. 1. 2015, `tag` 1. 6. 2019 ergibt `.p110`; nach damaligem Recht galten die bisherigen Regeln noch. Auch für `tag` nach dem 1. 8. 2023 bei Verschmelzungen davor ist der Übergang ungeprüft.
Vorschlag: `tag` vor 1. 8. 2023 als `.nichtInKraft`/Vorfassung ausgeben (oder die Fünfjahresregel rechnen); Übergang für Altverschmelzungen als `offen` mit Spannung.

### K1.4 Umwandlung: unzulässiger Abbruchbeschluss schaltet die Auffangregel ab (244:139, 258:360, 254 über `arbvgMbAnwendung244`)
§ 227 Abs 2: „Im Fall einer Europäischen Gesellschaft, die durch Umwandlung gegründet werden soll, kann das besondere Verhandlungsgremium einen Beschluss im Sinne des Abs. 1 nicht fassen, wenn in der umzuwandelnden Gesellschaft Vorschriften über die Mitbestimmung bestehen.“
`arbvgMbAnwendung244 .umwandlung (.ohne … beschluss227 …) true …` liefert `.nichtAngewendet` (so auch der eigene Satz bei 244:262 ff.). Ein solcher Beschluss ist unwirksam; § 227 Abs 4 greift nicht. `seAbbruchbeschluss` im Modul zu § 221 ff. gibt das richtig als `.ausgeschlossen` aus: Widerspruch zwischen den Modulen.
Vorschlag: in `arbvgMbWeg244` bzw. den Aufrufern die Gründungsform mitnehmen und `beschluss227` bei Umwandlung mit Mitbestimmung nicht beachten. Für die SCE (§ 257 Verweis) ebenso prüfen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 Behauptete Zeitsperre gibt es nicht (247:61)
„Der VI. Teil gilt seit 8. Oktober 2004 (§ 272 Abs 16); für frühere Daten antworten die Funktionen nicht.“ Keine Funktion im Modul prüft das; `arbvgMbMitglied247` antwortet für Daten im Jahr 2000. Vorschlag: Satz streichen oder Sperre einbauen. 244, 252 und 258 ebenso auf datumslose Antworten prüfen.

### K2.2 „Mehr als 80 %“ ist nicht `offen` (258:208, F:48)
§ 258 Abs 1 Z 1: „… die 80% des Schwellenwerts entspricht“. Die Richtlinie (EU) 2019/2121 verwendet in Art 86l, 133 und 160l „entspricht“, spricht in den Erwägungsgründen aber von Verhandlungen, die „durch das **Erreichen** von vier Fünfteln des anwendbaren nationalen Schwellenwerts ausgelöst wurden“. Die Lesart „genau 80 %“ wäre widersinnig (401 schlechter als 400). Richtlinienkonform: `ja`.
Vorschlag: ab 80 % `ja`, Wortlautfrage mit Erwägungsgrund dokumentieren; Frage-Antwort „Bei 401 bleibt es offen“ ändern.

### K2.3 `arbvgMbNeuEntscheiden261` vergleicht nach Listenplatz (258:440)
§ 261 Abs 6: „… eine andere Verteilung der Sitze … oder … eine andere Entsendung“. Die Listen tragen keine Staaten: vertauschte Reihenfolge ergibt „neu entscheiden“; tritt ein Staat hinzu (andere Länge), kommt `none`, obwohl das der klarste Fall einer anderen Verteilung ist. Derselbe Fehlertyp wie im Review zu Paket 6 (K1.4). Vorschlag: Paare (Staat, Sitze) vergleichen; fehlender Staat = 0 Sitze.

### K2.4 § 254 Abs 3 ohne „nach deren Eintragung“ (254:175)
„…, sofern **nach deren Eintragung** mindestens ein Drittel …“. Die Funktion gibt `.gilt` auch vor der Eintragung. Vorschlag: Eingabe `eingetragen`.

### K2.5 § 254: natürliche Personen neben mindestens zwei juristischen (254:175, 254:303)
Abs 1 Z 1 erlaubt „… juristische Personen … **sowie allenfalls eine oder mehrere natürliche Personen**“. `.natuerliche 2 5` ergibt `.nichtErfasst`, und `arbvg_mb_sce_antrag` behauptet das als Satz. Der Konstruktor kennt die Staaten nicht; ein Nein folgt nicht aus dem Gesetz. `arbvgMbSceBeteiligte255` (254:198) zählt bei `.neugruendung` die natürlichen Personen nicht, entgegen § 254 Abs 4. Vorschlag: `.neugruendung` um natürliche Personen ergänzen; `.natuerliche` mit j ≥ 2 als „falsche Eingabe“; die Zeile im Satz streichen.

### K2.6 Unmögliche Anträge je Staat werden entschieden (254:175)
Geprüft wird nur die Summe: `jeStaat [30,0]`, `antrag [10,10]` ergibt `.gilt`, obwohl im zweiten Staat niemand beschäftigt ist. Vorschlag: elementweise prüfen, auch die Länge.

### K2.7 `arbvgMbSceNiveau257`: Niveau auf den Anteil verkürzt, unmarkiert (254:277)
§ 257 Abs 6: „zumindest dasselbe Niveau an Mitbestimmungsrechten“. Ein gleicher Anteil ist notwendig, nicht hinreichend (Rechte, Ausschüsse, Organ). Vorschlag: als Lesart benennen oder `Wertung`: kleinerer Anteil `nein`, sonst `offen`.

### K2.8 Ein Drittel mit Beschluss: Lücke zwischen 25 % und 1/3 (258:360)
§ 260 Abs 4 ersetzt wörtlich nur „den in dieser Bestimmung festgelegten Anteil von mindestens 25%“. § 244 Abs 2 Z 2 lit b verlangt weiter „weniger als 25%“. Wörtlich ist bei 30 % auch ein Beschluss wirkungslos; das Modell antwortet `.angewendet`. Die Lesart ist gut begründbar, muss aber als solche (Spannung) markiert werden.

### K2.9 COVID-Endtermin ohne Bedingung (272:266)
§ 272 Abs 33 Satz 2: „**Dauert die COVID-19 Krisensituation über den 30. April 2020 hinaus an**, so hat …“. Die Bedingung fehlt, `bisher` ist frei wählbar. Vorschlag: Eingabe `krisensituationDauertAn`, `bisher` auf die zwei gesetzlichen Termine beschränken.

### K2.10 Umgründungen: Annahmen und Geltung (258:278, 258:373)
Eine leere Gesellschaftsliste ergibt `.p110` statt „nicht entscheidbar“; die Bedeutung von `tag` ist nicht definiert. Das Modul hat keine Annahme zur Geltung des VIII. Teiles, datumslose Funktionen antworten trotzdem: `arbvgMbVerzichtZulaessig` sagt `false` ohne Mitbestimmung, obwohl § 261 alt diese Bedingung nicht enthielt.

### K2.11 `arbvgMbSceBesondereMehrheit257`: `none` mischt zwei Dinge (254:251)
„Bei Umwandlung nicht vorgesehen/ausgeschlossen“ und „unmögliche Zahlen“ sind nicht unterscheidbar. Vorschlag: eigener Ergebnistyp wie bei `Geltung`.

### K2.12 `frage_verschmelzung_drittel`: „Nein, nicht ohne Beschluss“ (F:41)
Nach § 261 Abs 1 gelten bei Verzicht der Leitungsorgane die Regeln kraft Gesetzes „mit Ausnahme des § 244“, also ohne die Drittelschwelle. Die Antwort verschweigt das und die Voraussetzungen des § 258 Abs 1; das Nein ist zu allgemein (der Satz setzt `.vereinbart` und `verzicht = false`). Vorschlag: „Nicht von selbst. Haben die Vorstände ohne Verhandlung die gesetzliche Regel gewählt, gilt sie auch bei 30 %. Sonst braucht es ein Drittel oder einen Beschluss des Verhandlungsgremiums, wenn nach Fristablauf keine Vereinbarung besteht.“

### K2.13 `frage_strafantrag_sechs_wochen`: Ausnahme fehlt (F:72)
§ 253 Abs 1: „…, **sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet** oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist“. Gerade der Verrat von Betriebsgeheimnissen ist oft gerichtlich strafbar; dann ist dieser Strafantrag der falsche Weg. „jemand“ ist zu weit (nur Personen nach § 250 Abs 1, nur SE-Zusammenhang), „muss bei der Behörde sein“ widerspricht „Aufgabetag zählt“. Vorschlag: „Spätestens am 20. April 2026 abgeschickt an die Bezirksverwaltungsbehörde. Das gilt nur für die Verschwiegenheitspflicht bei der Europäischen Gesellschaft. Ist die Tat gerichtlich strafbar, ist stattdessen das Gericht zuständig. Antragsberechtigt ist das Leitungs- oder Verwaltungsorgan.“

## K3: fehlende Prüfung

1. **254:206–207** `p255/abs2`: Die Definition der betroffenen Tochtergesellschaft wird nicht gerechnet; `vonBeteiligter` ist Eingabe (254:210). Als `@nicht-modelliert` führen oder die Beherrschung rechnen.
2. **272:224–228, 272:291–313** `abs38/satz1–5` hängen an `arbvgMbTeilBeginn`, das nur ein Datum liefert, nicht die Liste der Bestimmungen. `abs30`, `abs32`, `abs42`, `abs40/satz1–4` hängen nur an Sätzen ohne Funktion in diesem Modul; `abs30` prüft zwei von rund elf genannten Bestimmungen (entsprechend bei abs16). Schlüssel an die rechnenden Funktionen der Module setzen oder die Reichweite im Docstring benennen.
3. **254:173** `p254/abs4/satz1` ist `@nicht-modelliert` „gerechnet bei `arbvgMbSceBeteiligte255`“, dort fehlt der Schlüssel und die Neugründung mit juristischen Personen rechnet es nicht (K2.5).
4. **247:226** `p250/abs1`: konstante Funktion mit unbenutztem Parameter `_mandatBeendet`. Inhaltlich vertretbar („auch nach dem Ausscheiden“), aber der Satz dazu prüft nur die Konstante.

## K4: Text

1. Alle sechs Module haben einen leeren Abschnitt `## Spannungen` (244:42, 247:40, 252:43, 254:73, 258:127, 272:117). Füllen (K2.8, K1.3) oder streichen.
2. **247:63**: „unmittelbar und überwiegend“. § 249 Abs 1 mit § 132 Abs 2 verlangt „unmittelbar“.
3. **252:9**: „§ 253 Abs 3 … mit dem Postlauf“. Die Sechswochenfrist steht in **Abs 2 Schlussteil**; Abs 3 verweist auf § 56 Abs 2 bis 4 VStG.
4. 247:150 `.aufsichtsratsvorsitz` erfasst auch die Abberufung, § 248 nennt nur die Wahl: Docstring/Name angleichen. `arbvg_mb_248_unmoeglich` (247:257) prüft auch § 247. Der Satz unter „Nicht modelliert“ zu § 251 Abs 2 (247:67) ist verunglückt; `arbvgMbFreistellungRest251` kennt nur ganze Wochen.
5. **Art 7 Abs 1 lit b RL 2001/86/EG**: Das Modul zu Paket 6 führt für § 232 eine Spannung („Auffangregelung ohne Zustimmung der Leitungsorgane“). § 244 Abs 1 Z 2 hat dieselbe Lücke, 244:49 nennt sie nur als Wortlautfrage. Einheitlich einordnen: bei § 244 auf dieselbe Spannung verweisen.
6. **Befunde Punkt 1** (site/befunde.md:32): Bedingungen fehlen (Frist abgelaufen, keine Vereinbarung, kein Abbruchbeschluss; unter der Schwelle genügt ein Beschluss; bei Verzicht nach § 261 gilt keine Schwelle). Lean-Namen in Punkt 1 und 3 entfernen. Punkt 2 stimmt.
7. Fragen, Bedingungen und Land fehlen: `dreissig` (F:27) nennt nicht den Fall „Verhandlungen nie eröffnet“; `holding_vierzig` (F:34) „Beschließt … gilt sie trotzdem“ ohne Fristablauf und ohne Vereinbarung; `achtzig_prozent` (F:48) „Ja“ ohne II. Teil, Sitz im Inland, sechs Monate, keinen SE-Fall, „übertragende Firma“ ist enger als „beteiligte Gesellschaft“; `vier_jahre` (F:54) gilt so erst seit 1. 8. 2023 und nicht im SE-Fall; `verschwiegen` (F:66) verschweigt die Ausnahme für örtliche Arbeitnehmervertreter (§ 250 Abs 2). Fast keine Antwort sagt, dass es um österreichisches Recht geht.
8. Autorenbericht (reviews/2026-12-26-arbvg-paket-7.md:75) „Unmögliche Eingaben: werden nicht entschieden“ stimmt nicht (K2.6, K2.10).
9. **Verweisfehler, Fehlerseiten** (weder Seite noch Issue angelegt): siehe Frage 9.
10. `arbvg_mb_sce_antrag` und die Fragensätze nennen kein Negativbeispiel zur Eintragung oder zum Verzicht; nach den Korrekturen ergänzen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| arbvgMbWeg244, Anwendung(Mit)244 | § 244 Abs 1 | Abweichung: § 227 Abs 2 (K1.4) |
| Hoechste, Form244, HoechsterAnteil245, Sitze245 | §§ 244, 245 | stimmt |
| Verteilung246, QuotenLesart246, Neuverteilung246, Zusatzsitz246, Aenderung246 | § 246 | stimmt (Lesart gekennzeichnet) |
| Quotenregime247, Entsender, Bekanntgabe, Mitglied | § 247, § 272 Abs 32, 42 | stimmt |
| Beschluss248, Ausschuss248 | § 248 | stimmt (Name, K4.4) |
| Rueckausnahme249, Anwendung249 | § 249 | stimmt (Annahmetext, K4.2) |
| Verschwiegen250, SchweigtGegenueberOertlichen250 | § 250 | stimmt |
| Schutz251, FreistellungRest251 | § 251 | stimmt (ganze Wochen) |
| FuenfterTeil252, P110Se252, OrganBestehtFort, EignungGilt | § 252 | stimmt |
| Antragsteller253, Strafbarkeit253, FristBeginn/Ende, AntragErfuellt | § 253 | stimmt |
| SceAbs1, SceNatuerlich, Sce50, SceGeltung254 | § 254 | Abweichung: K2.4–K2.6 |
| Beteiligte255, Betroffen255 | § 255 | Beteiligte: K2.5; sonst stimmt, Definition Abs 2 nicht gerechnet |
| Aufforderung257, SceForm, BesondereMehrheit, Mitbestimmung, P110, Niveau, EignungGilt | § 257 (mit § 256) | stimmt bis auf K2.7, K2.11; P110 ohne die 40-Arbeitnehmer-Schwelle des § 110 Abs 5 Z 4 (gering) |
| Schwelle80 | §§ 258, 263, 267 | Abweichung K2.2 |
| UmfangGeringer, Regime, SitzErfasst, Betroffen, Form | §§ 258, 259 und Parallelen | stimmt bis auf K2.10 |
| KraftGesetzes, VerzichtZulaessig, Verteiler, NachAbbruch, Freistellung, VerzichtsinfoVollstaendig, MassgeblicheEinberufung, BesetzungAusland | §§ 260, 261 und Parallelen | stimmt bis auf K1.4, K2.8, K2.10 |
| NeuEntscheiden261 | § 261 Abs 6 | Abweichung K2.3 |
| Nachfolge | §§ 262, 266, 270 | geltende Fassung stimmt; Zeit K1.3 |
| TeilBeginn/InKraft, 146Abs2a, 105Abs3Z2Neu, AnfechtungsfristNeu, 105Abs3bNeu | § 272 | stimmt, „nach dem“ jeweils richtig |
| CovidEndterminZulaessig | § 272 Abs 33, 34 | Abweichung K2.9 |

## Antworten auf die Fragen

**0.** `stand/`: nur Zugänge, nichts verloren; alle Dokumentnummern der Modulköpfe vorhanden. @key ohne passende Berechnung: K3.
**0b.** Gefunden: § 227 (K1.4), Umkehrschluss/Nein ohne Grundlage (K2.5, K2.12), unmögliche Eingaben (K2.6, K2.10), Listenplatz (K2.3), Antworten vor dem Geltungsbeginn (K1.3, K2.1, K2.10), `ja` aus notwendiger Bedingung (K2.7, K1.2).
**1.** Zahlen und Fristen stimmen außer wie oben.
**2.** § 244 Schwellen, BVG-Beschluss, Umwandlung ohne Schwelle, Tochter, Abs 4/5, Form: stimmt (außer § 227). §§ 245, 246 stimmen. Handrechnung AT 9000 / DE 600 / IT 400 samt Zusatzsitz (IT bei Sitzstaat IT, DE bei Sitzstaat AT) passt zum Modell.
**3.** Quote und Stichtage (31. 12. 2017, 30. 6. und 31. 12. 2026) stimmen; kein Widerspruch zur Aufsichtsratsentsendung nach § 110 auf main.
**4.** §§ 248 bis 251 stimmen; K4.2, K4.4.
**5.** § 253: Tatbestände, Antragsberechtigte, 2 180 €, Ausnahme (wird gerechnet), Frist stimmen (9. 3. 2026 + 6 Wochen = 20. 4. 2026). In der Frage fehlt die Ausnahme (K2.13).
**6.** 50/zwei Staaten/ein Drittel stimmen. Bei der Neugründung mit juristischen Personen fehlen die natürlichen: falsche Antwort möglich (K2.5).
**7.** Unterschiede der drei Hauptstücke (haben/haben werden, Verzicht, vier Jahre, betroffene Gesellschaften) sind gerechnet. „Mehr als 80 % offen“ hält nicht (K2.2).
**8.** Stichtage richtig, inklusive Grenzen. K2.9, K3.2. Kein Widerspruch zu den Modulen der Pakete 1 bis 6 gesehen.
**9.** Kundmachungen (authentisch) gelesen:

| Stelle | Befund | Fehlerseite? | Vorschlag |
|---|---|---|---|
| § 247 Abs 1 „§ 234“ | schon BGBl. I 82/2004 | ja | „Verweist für die Sitzverteilung auf § 234; die Verteilung steht in § 246.“ |
| § 261 Abs 1 „§ 261“ | erst BGBl. I 60/2023; 77/2007: „§ 260“ | ja | „Die Novelle 2023 hat ‚§ 260‘ durch ‚§ 261‘ ersetzt; die Bestimmung verweist auf sich selbst.“ |
| § 261 Abs 6 „Abs. 4“ | schon BGBl. I 77/2007 | ja | „Gemeint ist offenbar die Verteilung nach Abs 5; Abs 4 regelt die Einberufung.“ |
| § 272 Abs 34 „§ 264 Abs. 33“ | bei Erlassung (BGBl. I 23/2020) richtig; 2023 umnummeriert | kein Kundmachungsfehler; optional | „Seit der Umnummerierung 2023 nicht angepasst.“ |

Muster: die vorhandenen Seiten zu § 237 ArbVG, `issue: keines`. Die Befunde-Formulierung „Vier Verweise führen an die falsche Stelle“ ist als Beschreibung des heutigen Textes richtig.
**10.** Ja, § 244 gehört zur selben Frage (K4.5).
**11.** Konstanten: `arbvgMbVerschwiegen250` (K3.4). `@nicht-modelliert`: bis auf p254/abs4 (K3.3) vertretbar, auch art79.
**12.** `stellen.py --bericht`, § 1 bis 272: jeder geltende Paragraf samt Buchstaben-Paragrafen hat ein Modul. Ohne Zeile sind §§ 135–140, 143, 152, 156, 157, 166–168; RIS liefert dafür „Nichts gefunden“. Nach der Heuristik sind 278 von 2137 Stellen in älteren Modulen nirgends genannt (§§ 31, 32, 40, 49, 50, 53, 55, 61, 62, 91, 92, 96, 96a, 97, 99, 101, 105–109, 115, 117, 120–123, 218, 230, 237, 243; z. B. § 40: 0 von 31). „Jeder geltende Paragraf hat ein Modul“ stimmt, „das Gesetz ist vollständig abgedeckt“ ist auf Absatz-/Satzebene nicht belegt.
**13.** Fragen: K1.2, K2.12, K2.13, K4.7. Befunde: K1.1, K4.6.
**14.** `zitate.py` online für alle sieben Dateien: OK. VwGH 93/02/0240 (25. 11. 1994, ECLI:AT:VWGH:1994:1993020240.X01) stimmt mit dem RIS-Rechtssatz überein. Die „nichts gefunden“-Vermerke halten.
**15.** 11 von 15 Abrufen (VwGH, VfGH, Justiz), auch VfGH zu § 272 und zur Verschmelzung: keine einschlägige Entscheidung zusätzlich. Die Treffer zu „Europäische Genossenschaft Arbeitnehmer“ (4) und „Europäische Gesellschaft Mitbestimmung“ (9) entsprechen der Angabe des Autors.

**Werkzeuge:** `stellen.py --streng` (ArbVG) 852/852 Absätze, 1818/1818 Sätze; `hinweise.py` 0 Fehler; `check_sources.sh --ohne-tests` OK; `kernlogik.py` 0 harte Verstöße (11 Warnungen, Bestand); `zitate_gate.py` keine neuen Fehler gesehen; `doppelte-saetze.py` keine Treffer.

## Nicht geprüft

Lean-Build, Beweise, Mutation, Gate; `site/build.py` nicht ausgeführt (im Diff nur eine neue Gruppe); Gesetzesmaterialien; SE- und SCE-Gesetz im Einzelnen; EuGH; Inhalt des § 56 VStG; Judikatur zu Art. 1–4 und 79 (nach Norm nicht sinnvoll abfragbar); Vorfassungen nur punktuell (§§ 258, 260–262).

## Erledigung

Jeder Befund wurde am Normtext geprüft. Alle 31 trugen, zwei mit anderer Lösung (K1.4 im VIII. Teil, K2.2 als Spannung). RIS: ein Abruf der
Vorfassung von § 262, drei PDF der Bundesgesetzblätter; keine Entscheidungsabrufe.

| Befund | Erledigung |
|---|---|
| K1.1 | Befunde-Punkt „Vier Jahre Nachlauf“: Frist ab der ersten, grenzüberschreitenden Umgründung, danach Ende. |
| K1.2 | Frage beginnt mit „Nicht unbedingt“, nennt Eintragung, zwei Mitgliedstaaten, 11 von 33 und dass daraus kein Sitz folgt; Satz mit Gegenfall ohne Eintragung und ohne bestehende Mitbestimmung. |
| K1.3 | Vorfassung § 262 (`NOR40091863`): fünf Jahre, nur innerstaatliche Verschmelzung; Umwandlung und Spaltung gab es im VIII. Teil erst seit 1. 8. 2023, § 272 Abs 38 enthält keine Übergangsregel. `arbvgMbNachfolge` hat die Arten als Eingaben, rechnet bis 31. 7. 2023 die alte Fassung, danach im fünften Jahr nach einer alten Verschmelzung `offen` (nur innerstaatliche Verschmelzung). Sätze `arbvg_mb_nachlauf_alt`, `arbvg_mb_vier_jahre`; Spannung (Novelle). |
| K1.4 | `arbvgMbAnwendung244` (und damit die SCE) beachtet den Beschluss nach § 227 Abs 1 und eine Wiederaufnahme bei Umwandlung mit Mitbestimmung nicht (`arbvgMbWegWirksam244` auf `seAbbruchAusgeschlossen227`, das auch `seAbbruchbeschluss` benützt); Satz `arbvg_mb_244_umwandlung_beschluss227`. **Abweichung im VIII. Teil:** § 265 Abs 1 verwiese auch auf § 227 Abs 2, Art. 86l Abs. 4 Buchstabe a (und 160l) der Richtlinie (EU) 2017/1132 erlaubt den Beschluss aber auch dort. Modell dort unverändert (Beschluss zählt), als Spannung (Unionsrecht) geführt, Satz `arbvg_mb_umgruendung_beschluss227`. |
| K2.1 | `arbvgMbQuotenregime247` (neu `.vorGeltung`), `arbvgMbMitglied247` (`offen`) und `arbvgMbSceAufforderung257` (neu `.nichtInKraft`) antworten vor Beginn nicht; die Annahme zu den datumslosen Funktionen steht in den Köpfen. |
| K2.2 | Ab 80 % `ja`, Spannung mit Erwägungsgrund 36 der Richtlinie (EU) 2019/2121 (Art „Unionsrecht“ statt reiner Wortlautfrage); Frage und Sätze mit 400, 401, 399. |
| K2.3 | Paare (Staat, Sitze), Reihenfolge egal, fehlender Staat null Sitze, doppelter Staat `none` (`seGleicheElemente` aus `SeSitze215`). |
| K2.4 | `arbvgMbSceGeltung254` hat die Eingabe `eingetragen`; Anträge zählen nur danach. |
| K2.5 | `neugruendung` hat die natürlichen Personen, `arbvgMbSceBeteiligte255` zählt sie; `natuerliche` mit zwei oder mehr juristischen Personen ist `unmoeglich`. |
| K2.6 | Anträge und Arbeitnehmer je Staat werden elementweise und in der Länge geprüft (`arbvg_mb_sce_antrag_unmoeglich`). |
| K2.7 | `arbvgMbSceNiveau257`: kleinerer Anteil `nein`, sonst `offen`. |
| K2.8 | Bestätigt. Art. 133 Abs. 3 Buchstabe e der Richtlinie hebt 25 % in Art. 7 Abs. 2 Buchstabe b der RL 2001/86/EG (beide Unterfälle) an; Spannung (Unionsrecht), Rechnung unverändert. |
| K2.9 | `CovidTermin` (Abs 33, Abs 34) und Eingabe `krisensituationDauertAn`. |
| K2.10 | Ohne Gesellschaft ist Z 1 `offen`; Bedeutung von `tag` und die Geltung der datumslosen Funktionen stehen im Kopf. |
| K2.11 | Eigener Typ `Mehrheit257` (nötig, nicht nötig, Minderung ausgeschlossen, unmöglich). |
| K2.12 | Frage mit Voraussetzungen, Verzicht, Ein-Drittel-Regel und Beschluss. |
| K2.13 | Frage mit Ausnahme, Antragsteller und Behörde; Satz mit Gegenfall (gerichtlich strafbar). |
| K3.1 | `p255/abs2` ist `@nicht-modelliert` (Beherrschung nach § 176 ist Eingabe). |
| K3.2 | `abs30`, `abs32`, `abs42`, `abs40` stehen an den rechnenden Funktionen (`kvDauerJahre`, `zbrPrueferDauerJahre`, `arbvgMbQuotenregime247`, `erstrecktAufFreie`); bei Abs 16 bis 38 steht im Docstring, dass nur der Beginn gerechnet wird. |
| K3.3 | `p254/abs4` steht an `arbvgMbSceBeteiligte255`. |
| K3.4 | Der unbenutzte Parameter ist entfernt. |
| K4.1 | Leere Abschnitte gestrichen; vier Spannungen in `MitbestimmungUmgruendung258`. |
| K4.2 bis K4.4 | Berichtigt; Satz heißt `arbvg_mb_247_248_unmoeglich`. |
| K4.5 | Verweis auf die Spannung in `ArbVG/SeBetriebsrat232`. |
| K4.6 | Befunde-Punkt 1 mit Bedingungen, ohne Lean-Namen; Punkt 3 ebenso. |
| K4.7 | Acht Fragen neu gefasst. |
| K4.8 | Paketbericht berichtigt. |
| K4.9 | Drei Fehlerseiten mit `issue: keines`, Wortlaut aus BGBl. I Nr. 82/2004, 77/2007, 60/2023; § 272 Abs 34 nur in den Befunden mit dem Hinweis, dass die Stelle bei Erlassung richtig war. Die Zählungen der Webseite kommen aus `site/fehler/*.md`. |
| K4.10 | Gegenfälle zu Eintragung und Verzicht in den Sätzen. |

**Weitere Änderungen:** `stand/ArbVG-10008329.json` nennt `NOR40091863` als historische Fassung.

**Mutation** (`tools/mutiere.py -j 1`, nur die neuen und geänderten Definitionen; „ungültig“ heißt, der Mutant übersetzt nicht):

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `SeBeschluesse221` | 7 | 7 | 0 |
| `MitbestimmungKraftGesetzes244` | 13 | 10 | 3 |
| `MitbestimmungsRechte247` | 49 | 49 | 0 |
| `EuropaeischeGenossenschaft254` | 95, danach `arbvgMbSceGeltung254` erneut 32 | alle nach der Ergänzung | 0 |
| `MitbestimmungUmgruendung258` | 92, danach `arbvgMbNachfolge` erneut 48 | 46 von 48 im zweiten Lauf | 2 |
| `Wirksamkeit272` | 19 | 19 | 0 |

Der erste Lauf zeigte vier echte Lücken (Tochtergründung mit Abbruchbeschluss, nicht erfasste Genossenschaft, die beiden Grenztage des
alten Nachlaufs); dafür sind Beispiele ergänzt. Die fünf verbleibenden Überlebenden sind gleichwertig: `arbvgMbForm227` wird nur darauf
geprüft, ob es eine Umwandlung ist; Beschluss und Wiederaufnahme sind in § 244 Abs 1 vertauschbar; bis zum vierten Jahrestag liefern
vier und fünf Jahre sowie vertauschte Daten dasselbe.

**Offen:** Niveau nach § 257 Abs 6 bei gleichem oder größerem Anteil; fünftes Jahr nach einer Verschmelzung vor dem 1. August 2023;
Art. 86l und 160l gegen § 227 Abs 2 im VIII. Teil (Lesart des Modells, Rechtsprechung dazu nicht gesucht); § 110 Abs 5 Z 4 (40
Arbeitnehmer) bei § 257 nicht geprüft. Nicht gelaufen: Gate, Vollbau, Linkprüfung der Webseite.
