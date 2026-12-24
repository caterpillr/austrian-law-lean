# Review RATG Paket 1 (HEAD f917f369b)

Urteil: **nach kleinem Fix**. Klasse 1: 4, Klasse 2: 2, Klasse 3: 0, Klasse 4: 8.

## Befunde

1. **Klasse 1, § 13 Abs 1 lit c** (`10002143/p13/abs1/litc`, `RATG/MehrereAnsprueche.lean:206`): Besteht der Anspruch nur aus Kosten oder Nebengebühren (Kapital 0), vergleicht die Lesart ‚nur Kapital‘ die gepfändete Forderung mit 0. Beispiel: Kapital 0, Nebengebühren 1 000 Euro, gepfändet 500 Euro: `none`, richtig ist 500 Euro, weil beide Lesarten dann dasselbe sagen. Richtig: mit dem lit-a-Wert vergleichen, wenn kein Kapital da ist, und einen Grenztest ergänzen. Verglichen wird außerdem mit `jetzt`, zurückgegeben `wertLitA beginn`; kein Satz prüft `beginn ≠ jetzt` beim Drittschuldner. Die Begründung des überlebenden Mutanten im Paketbericht deckt diesen Fall nicht.
2. **Klasse 1, § 24 Abs 1 lit c** (`10002143/p24@NOR40233246/abs1/litc`, `RATG/Entlohnung.lean:183` und `:200`): „im Zivilprozeß und im Exekutionsverfahren“ fehlt. `antragOhneMuendlicheVerhandlung false` liegt damit auch für Außerstreit-, Straf- oder Verwaltungsanträge im Ermächtigungsrahmen, und `verzeichnisarten` bietet den Normalkostentarif an. Richtig: Verfahrensart als Eingabe.
3. **Klasse 1, §§ 1 und 2** (`10002143/p2/abs1`, `RATG/Geltung.lean:196`): `entgelt` gibt in jeder eigenen Sache `.tarif`, auch im Strafverfahren, beim Nicht-Anwalt, ohne Kostenersatz (dort sagt `anwendung` `.giltNicht`) und beim emeritierten Anwalt (`.offen`, laut Spannung). Richtig: an `anwendung` anschließen.
4. **Klasse 1, § 11 Abs 1 in der Fassung 2005 bis 2007** (`NOR40047118`, `RATG/Bemessungsgrundlage.lean:322`): Damals stand „Soweit die Kosten nicht gegeneinander aufzuheben sind“ vor Anträgen auf Kostenbestimmung **und** Kostenrekursen in einem Satz. Das Modell hebt nur beim Antrag auf; ein Rekurs vor 2008 mit aufzuhebenden Kosten ergibt einen Wert statt `.kostenAufgehoben`.
5. **Klasse 2, § 21 Abs 1 Satz 1** (`10002143/p21/abs1/satz1`, `RATG/Entlohnung.lean:165`): `@key` steht an `bestimmung21`, gerechnet wird dort nichts davon; der Kopf selbst sagt ‚nicht modelliert‘. Richtig: `@nicht-modelliert`.
6. **Klasse 2, § 23** (`RATG/Einheitssatz.lean:230`): 2005 bis 2007 gibt `vervielfachung` `.vorDerFassung`, die Fassung sei ‚nicht gelesen‘. Ich habe `NOR40058257` gelesen: Abs 1 bis 4 und 6 bis 10 stimmen mit 2008 bis 2016 überein, Abs 5 bezeichnet nur die Tarifposten anders (‚Tarifpost 3 Abschnitt A Z. II‘). Richtig: ab 2005 rechnen oder diesen Befund in den Kopf schreiben.
7. **Klasse 4, § 101 Abs 2 AußStrG** (`Fragen/Rechtsanwaltstarif.lean:47`): ‚Ich klage für mein Kind‘ setzt ein falsches Verfahren voraus; Kindesunterhalt ist im Außerstreitverfahren zu beantragen, und beim minderjährigen Kind „findet ein Kostenersatz nicht statt“ (steht in `AussStrG/Unterhaltsverfahren`). Die 4 800 Euro stimmen. Richtig: ‚Ich beantrage‘ und ein Satz: Die eigenen Anwaltskosten bekommt man nicht vom anderen Elternteil ersetzt.
8. **Klasse 4, Rechtsprechung zu § 7** (`RATG/BewertungBemaengeln.lean:40` f.): RS0130169 (1 Ob 76/15f) und RW0000464 (16R166/09p) sagen dasselbe (die gerichtliche Bewertung zählt für die Erfolgsquote). Der Kopf nennt sie ‚nicht einheitlich‘ und ‚Andere Ansicht‘. Die Gegenansicht ist RW0000479 (12R93/10z), die fehlt.
9. **Klasse 4, RS0127199** (`RATG/Bemessungsgrundlage.lean:52`): eingeordnet als ‚Arbeitsrechtssachen‘; der Rechtssatz (7 Ob 162/11s) betrifft Sozialrechtssachen.
10. **Klasse 4, RS0036027** (`RATG/Geltung.lean:45`): eingeordnet als ‚Übergang: Leistungen vor dem 1. Juli 1969‘; der Rechtssatz (1 Ob 796/51) sagt nur, dass im Rechtsmittelverfahren kein Pauschalbetrag begehrt werden kann.
11. **Klasse 4, § 23 Abs 6** (`RATG/Einheitssatz.lean:205`): Die Ausnahme für Sozialrechtssachen gilt im Code auch für Klagebeantwortung und Einspruch, belegt ist nur die Klage (RS0072316, 10 Ob S 97/22w). Für die Beantwortung trägt RW0000385 (OLG Wien 8Rs185/06v, zur Fassung der ZVN 2004); nachtragen. Ebenso stützt RW0000309 (7Ra388/98z) die Lesart ‚vierfach nur mit auswärtiger Berufungsverhandlung‘ und fehlt.
12. **Klasse 4, Fragen 2 und 3** (`Fragen/Rechtsanwaltstarif.lean:60`, `:65`): ‚der Gegner ersetzt aber nur den Tarif‘ sollte ‚höchstens den Tarif‘ heißen; ‚Ja‘ bei den drei Beklagten gilt nur ohne abweichende Vereinbarung (‚nach dem Tarif‘).
13. **Klasse 4, Spannung zu §§ 4 und 14** (`RATG/Bemessungsgrundlage.lean:59`): Das Wortlaut-Zitat lässt „Soweit im Folgenden nicht anderes bestimmt wird“ weg. Genau darauf stützt sich 8 ObA 61/98y; der Leser sieht die Spannung schärfer, als sie ist.
14. **Klasse 4, Kopf von `Geltung`** (`RATG/Geltung.lean:62`): ‚nur ohne Vereinbarung‘ ist ein Umkehrschluss aus „Auch wenn eine Entlohnung nicht vereinbart wurde“ (die Funktion sagt richtig `.nichtGeregelt`). Zur freien Vereinbarung fehlt der Verweis auf `RAO/Honorar` (§ 16 RAO, quota litis, § 879 Abs 2 Z 2 ABGB); das KSchG ist nicht erwähnt.

RIS-Schreibfehler: keine aufgefallen.

## Werkzeuge

* `stellen --streng`: 60/60 Absätze, 101/101 Sätze, 0 Fehler, 0 Warnungen. Die `@nicht-modelliert`-Begründungen (§ 23a Satz 3, § 24 Abs 1 Satz 1, § 25 Satz 1, § 26 Abs 3, § 27) tragen.
* `hinweise`: 0 Fehler, 0 Hinweise; 65 Rechtssatz-Zitate geprüft, 2 nicht prüfbar. Die Einordnungen prüft es nicht (Befunde 8 bis 10).
* `zitate_gate`: 1528 Fehlzitate bei Bestand 1581, kein Zuwachs. `kernlogik` (ganzes Repo): 0 harte Verstöße, 2 Warnungen außerhalb des Pakets.
* `doppelte-saetze` und `spannung-namen`: ohne Ausgabe.
* Mutation: nicht gelaufen (Auftrag). Laut Paketbericht 5 Überlebende und 3 Sätze ohne brechenden Mutanten, alle dort benannt; der Drittschuldner-Überlebende: Befund 1.
* Spannungen tragen eine ‚Art‘, die Modulköpfe haben Befunde.
* Fehlende Grenztests: § 13 lit c ohne Kapital und `beginn ≠ jetzt`; § 24 Verfahrensart; § 11 aufgehobene Kosten vor 2008.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `gegenstand`, `notarTarif`, `anwendung` | § 1 | stimmt |
| `ratgRunden` | § 1 Abs 1 | stimmt (5 Cent offen) |
| `entgelt` | § 2 Abs 1 | Befund 3 |
| `hoehererAnspruch` | § 2 Abs 2 | stimmt |
| `regime`, `z5Fassung` | §§ 26, 26a Abs 6 | stimmt |
| `wert14` | § 14 | stimmt (Beträge, beide Grenztage) |
| `grundlage4`, `bemessungsgrundlage`, `jnOhneZweifelswert` | § 4 | stimmt im Modell (OGH) |
| `grundlage5Abs1`, `exszindierung`, `exszindierungGemeinschaftlich`, `kostenAnteile` | § 5 | stimmt; ‚mehrere Beklagte‘ wird auch mit einem angenommen |
| `grundlage6`, `grundlage6OGH` | § 6 | stimmt |
| `bewertung9` | § 9 | stimmt; siehe Anmerkung unten |
| `unterhaltMitRueckstand` | RS0121989, RS0130811 | stimmt |
| `grundlage11` | § 11 | ab 2008 stimmt; 2005 bis 2007 Befund 4 |
| `bemaengelung`, `ausserstreitWerte`, `bewertung7`, `anfechtung` | § 7 | stimmt |
| `zwischenfeststellungWert`, `basis7a` | § 7a | stimmt |
| `neufestsetzung`, `antragInBeantwortung`, `kostenwert` | § 8 | stimmt |
| `werte12`, `wertNachAenderung`, `mindestwert12`, `einschraenkung` | § 12 | stimmt |
| `wert13` | § 13 | lit a, b, d stimmen; lit c Befund 1 |
| `zuschlagProzent`, `streitgenossenzuschlag` | § 15 | stimmt |
| `auslage`, `einvernehmensanwalt` | § 16 | stimmt; der Parameter `einheitssatzGebuehrt` passt schlecht zur Einzelverrechnung nach § 23 Abs 2 (dann ist das Porto gesondert) |
| `reisekostenAnteile`, `kostenverzeichnis`, `gemeinschaftlich`, `zustellungsbevollmaechtigter` | §§ 17 bis 20 | stimmt |
| `bestimmung21`, `untergrenze21` | § 21 | stimmt; Befund 5 |
| `abgesondert` | § 22 | stimmt (ohne Datum, Fassung seit 2005) |
| `rolle23`, `wahlrecht`, `satzProzent`, `nebenleistungWeg`, `auswaertsBedingung` | § 23 Abs 1 bis 5 | stimmt |
| `vervielfachung`, `einheitssatz` | § 23 Abs 5 bis 10 | stimmt; Befunde 6, 11 |
| `ervBetraege`, `ervErhoehung`, `verordnungsbetrag` | §§ 23a, 25 | stimmt |
| `normalkostentarif`, `verzeichnisarten` | § 24 | Befund 2 |

Anmerkung zu § 9 Abs 3 (nicht gezählt): Bei 12 bis 35 Monaten ist ‚offen‘ sehr vorsichtig. Nach der Lesart ‚unter drei Jahren‘ wäre ein befristeter Anspruch mehr wert als derselbe unbefristete; das spricht für ‚unter einem Jahr‘.

## Zusatzfragen

1. **Übergang.** Tag der Leistung: §§ 4, 5, 11, 12, 14 (Grenztage 31.3./1.4.2020 richtig) und § 23. Tag der Einbringung: § 10 Z 5 und § 23a. Tag der Entscheidung oder des Vergleichs: § 6 und § 8 Abs 2 (Kurs und Wert, kein Übergangsrecht). § 7a und § 15 Abs 2 ab 18.7.2024. §§ 9 (seit 1999), 13, 22 rechnen ohne Datum. Lücken: Befunde 4 und 6.
2. **§§ 1, 2, 21.** Gegner und Mandant sind getrennt, außer in eigener Sache (Befund 3). Eine Form verlangt das RATG nicht, mündlich genügt; Wirksamkeit ist Wertung. Vorgaben der RAO und Erfolgshonorar: Befund 14. Rundung an der richtigen Stelle (Tarifansätze). Emeritierte: offen, beide Entscheidungen stehen gegeneinander.
3. **§§ 4 bis 11.** Sonderregeln sind eigene Funktionen, der Aufrufer wählt. §§ 54 bis 59 JN sind nur als Eingabe angeschlossen, keine zweite Rechnung; die Abweichungen (Teilklage, Zusammenrechnung, Zweifelswert) sind mit Sätzen gegen `JN/Streitwert` gezeigt. Exszindierung, Wechselkurs, Erhöhung, Rückstand stimmen. § 11: Befund 4.
4. **§§ 7, 7a, 8.** Beklagter, bis zur ersten Tagsatzung, Rahmen beider Behauptungen einschließlich, unanfechtbar, Rückwirkung nach Instanz: stimmt.
5. **§§ 12, 13.** Zusammenrechnung, Trennung, beide Grenzen des Abs 4 und Teilanerkenntnis stimmen. § 13 lit c ohne Kapital: Befund 1.
6. **§ 14.** Beträge stimmen. Die Spannung ist richtig: 3 Ob 235/09v (Volltext) sagt für die unbewertete Sicherungssache »In diesem Fall gilt nicht der Zweifelsstreitwert des § 56 Abs 2 JN.«, 8 ObA 61/98y (Volltext) gibt die Gegenansicht aus 8 ObA 317/94 auf. Das Modell gibt ohne Bewertung 1 000, 10 000 oder 24 000 Euro. Darstellung: Befund 13.
7. **§ 15.** 2 Personen 10, 3 15, 9 45, 10 und mehr 50 vH; 2 gegen 2 15 vH; Basis Verdienst samt Einheitssatz, ohne Auslagen. Stimmt.
8. **§§ 23, 23a, 25.** 60/50 vH, 10 170,00 noch 60. Vervielfachung Abs 5 bis 9 stimmt, Abs 6 und 7 greifen richtig ineinander. BGBl. II Nr. 393/2015 (12 vH, Leistungen nach dem 31.12.2015) und 131/2023 (20 vH, nach dem 30.4.2023) gelesen; Beträge und Stichtage passen zu `ervBetraege`. Eine spätere Verordnung habe ich nicht gefunden; der Anmerkungsblock des § 23a nennt keine.
9. **§§ 16 bis 20, 22, 24.** Stimmt bis auf Befund 2. Die Umsatzsteuer auf das Honorar wird nirgends gerechnet.
10. **Rechenprobe.** Frage 1: 12 × 400 = 4 800. Frage 2: 5 000 und 3 000. Frage 3: 15 vH von 1 600 = 240. Geltung: 12,34 auf 12,30, 12,36 auf 12,40. Bemessung: Anteile 3/11 und 8/11. Bemängelung: 7 000 im Rahmen 5 000 bis 9 000. Ansprüche: halber Wert von 300 Euro = 150. Zuschläge: 10 vH von 1 600 = 160; ERV 2,60 + 9,50 = 12,10. Einheitssatz: 2 × 60 vH von 500 = 600; 50 vH von 500 = 250. Auslagen: 25 vH von 4 000 = 1 000; Reise 100 und 200. Alle stimmen.
11. **Fragen.** Kurz und in Alltagssprache, verträglich mit den vorhandenen. Befunde 7 und 12.
12. **Nicht modelliert.** Die Begründungen tragen außer § 21 (Befund 5). Reine Durchreichen (`grundlage5Abs1`, `jnOhneZweifelswert`, `unterhaltMitRueckstand`) entsprechen der Rechtsfolge. VfGH und VwGH, Rechtssätze zu §§ 2, 14, 23: VwGH 0 Treffer, VfGH nur zu § 23 einer (A5/2018, Zinsen und Prozesskosten), ohne Einfluss. Kein Ergebnis ändert sich dadurch.
13. **Ergebnistypen.** Unehrlich nur Befund 3 (`.tarif` statt offen) und Befund 1 (`none` statt Wert). ‚ausgeschlossen‘ bei § 2 Abs 2, § 7, § 22 ist vom Wortlaut gedeckt. Keine Tage vor 2000 ohne Gate außer in den in Frage 1 genannten datumslosen Funktionen.
14. **`@key`.** Gerechnet außer § 21 Abs 1 Satz 1. § 26 Abs 5 und 6 nur als Fassungswahl, so beschrieben.
15. **Rechtsprechung und Spannungen.** Siehe Tabelle. Die sechs Spannungen: Emeritierte (Gerichte, echt); §§ 4/14 (echt, Befund 13); Kurs (echt; 8 Ob 321/98h »sämtlicher Instanzen«, damit auch gegen § 8 Abs 4); Teilanerkenntnis (Gerichte, echt); Sozialrechtssachen (echt); Auslagen (RS0126887 sagt ‚vom Einheitssatz abgedeckt‘; im Volltext 2 Ob 210/10m steht nur, dass Firmenbuchauszug und Halterauskunft nicht zustehen, der Einheitssatz kommt dort nicht vor; das sollte der Text dazusagen).
16. **Widersprüche.** Keine zu `RATG/Tarif`, `ZPO/Kosten`, `ZPO/Kostenersatz41`, `JN`, `Faelle/Werklohnklage`. `RAO/Honorar`: nicht verknüpft (Befund 14). Keine veröffentlichten Ergebnisse geändert.

## Rechtsprechung: Einordnungen

| Modul | passt | passt nicht |
|---|---|---|
| Geltung | RL0000259, RWZ0000224, RS0127022, RW0000549, RSP0000022, RS0129371, RS0043700, RS0121614 | RS0036027 |
| Bemessungsgrundlage | RS0109658, 3 Ob 235/09v, RS0128579, RS0111756, RS0038783, RS0121989, RS0130811, RS0072269, RS0035910, RS0125846, RS0126888, RS0122796 | RS0127199 |
| BewertungBemaengeln | RS0046539, RS0044083, RS0111573, RS0128579 | RS0130169, RW0000464 |
| MehrereAnsprueche | RS0072286, RS0107153, RW0000902, RS0059305, RS0035949, RW0001065, RW0000732, RI0000062, RS0072276, RS0002176 | keine |
| Zuschlaege | RS0126594, RS0072290, RS0045327, RS0036210, RS0072291 | keine |
| Einheitssatz | RS0072316, RS0120431, RS0135508, RS0072322, RS0115069, RS0129990, RS0126680, RW0000986 | keine |
| Entlohnung | RS0122433, RKL0000030, RI0000153, RS0070764, RS0072301, RS0112217, RS0127685, RI0100070, RKR0000148, RS0126887 | keine |

Die Einordnungen sind gegen den Text des Rechtssatzes geprüft. Im Volltext gelesen: 3 Ob 235/09v, 8 ObA 61/98y, 2 Ob 210/10m, 8 Ob 321/98h, 1 Ob 196/10w, 10 Ob S 97/22w, OLG Graz 6R12/24t.

## Satz für Satz

§ 1 (Befund 3), § 2 (3, 14), §§ 4, 5, 6 in Ordnung, §§ 7, 7a, 8 in Ordnung, § 9 in Ordnung, § 11 (4), § 12 in Ordnung, § 13 (1), § 14 (13), § 15 in Ordnung, §§ 16 bis 20 in Ordnung, § 21 (5), § 22 in Ordnung, § 23 (6, 11), §§ 23a, 25 in Ordnung, § 24 (2), §§ 26, 27 in Ordnung.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Nichts gebaut: Kein Satz ist von mir elaboriert, die Beispiele sind von Hand gerechnet. VfGH und VwGH nur in den Rechtssätzen und nur zu §§ 2, 14, 23. Rechtsprechung außer den genannten Volltexten nur nach Rechtssatz. Die Anlagen der Zuschlagsverordnungen nicht.

## Je Befund eine Zeile

1. K1: § 13 lit c ohne Kapital gibt `none` statt Wert.
2. K1: § 24 lit c ohne ‚Zivilprozess und Exekutionsverfahren‘.
3. K1: `entgelt` in eigener Sache immer Tarif, gegen `anwendung`.
4. K1: § 11 vor 2008: Aufhebung der Kosten gilt auch für den Rekurs.
5. K2: `@key` § 21 Abs 1 Satz 1 ohne Rechnung.
6. K2: § 23 2005 bis 2007 nicht gerechnet, obwohl gleichlautend.
7. K4: Frage Kindesunterhalt: ‚klagen‘ und fehlender Ausschluss des Kostenersatzes.
8. K4: RS0130169 und RW0000464 als Widerspruch dargestellt.
9. K4: RS0127199 ist Sozial-, nicht Arbeitsrecht.
10. K4: RS0036027 ist kein Übergangsrecht.
11. K4: Sozialrechtssachen: RW0000385 und RW0000309 fehlen als Belege.
12. K4: Fragen 2 und 3 etwas zu sicher.
13. K4: Spannung §§ 4/14 lässt den tragenden Halbsatz weg.
14. K4: Umkehrschluss im Befund zu § 2; kein Verweis auf `RAO/Honorar`.

## Erledigung

Alle 14 Befunde wurden am Normtext und an den Rechtssätzen geprüft; alle tragen.

1. § 13 lit c: Ohne Kapital zählt der Wert nach lit a als Vergleichsbetrag. Der Vergleichszeitpunkt ist aus dem Wortlaut nicht zu
   entnehmen: Lesarten zu Beginn und später, Antwort nur bei gleichem Ergebnis (`ratg13_drittschuldner_ohne_kapital`,
   `ratg13_drittschuldner_zeitpunkt`).
2. § 24 lit c: Verfahrensart als Eingabe (`NktVerfahren`). Für andere Verfahren ‚ausgeschlossen‘ statt ‚nicht geregelt‘, weil der
   Text „nur“ sagt. Das Sicherungsverfahren ist keine eigene Eingabe, die Frage steht in den Annahmen.
3. `entgelt` folgt `anwendung`: neuer Ausgang `Entgelt.nichtNachTarif`, emeritiert offen (`ratg1_eigene_sache`).
4. § 11 2005 bis 2007: Die Aufhebung gilt auch beim Kostenrekurs (`ratg11_aufhebung`).
5. § 21 Abs 1 Satz 1: `@nicht-modelliert` mit Grund.
6. § 23: `NOR40058257` gegen `NOR40095125` gelesen (nur die Bezeichnung der Tarifposten in Abs 5 und Striche verschieden);
   gerechnet ab 1. Jänner 2005. Eine Übergangsregel der ZVN 2004 ist nicht gelesen (Annahme im Kopf).
7. Frage auf ‚Antrag beim Bezirksgericht‘ umgestellt, Ausschluss des Kostenersatzes für das minderjährige Kind an
   `kostenersatz101` angeschlossen; Vertretung ohne Anwalt nach § 101 Abs 1 AußStrG.
8. RW0000479 aufgenommen und als Gegenansicht geführt; RS0130169 und RW0000464 als übereinstimmend.
9. RS0127199 als Sozialrechtssache eingeordnet.
10. RS0036027: kein Übergangsrecht.
11. RW0000385 und RW0000309 aufgenommen; für den Einspruch ist die Ausnahme weiter nicht belegt.
12. Fragen 2 und 3 abgeschwächt (‚höchstens‘, ‚nach dem Tarif‘).
13. Spannung §§ 4/14 mit dem Vorbehalt des § 4 zitiert.
14. Befund zu § 2 ohne Umkehrschluss; Verweis auf `RAO/Honorar`, KSchG nicht geprüft.

Dazu aus dem Wortvergleich: Parameter von `auslage` heißt `einheitssatzVerrechnet`; in der Spannung zu Firmenbuchauszug und
Halterauskunft steht, dass der Volltext den Einheitssatz nicht nennt; bei § 9 Abs 3 ist das Argument für ‚unter einem Jahr‘
ergänzt, das Ergebnis bleibt offen.

**Mutation** (`-j 1`, nur `wert13`, `drittschuldnerLesart`, `wertLitA`, `normalkostentarif`, `auslage`, `entgelt`, `grundlage11`,
`vervielfachung`): 139 Mutanten, 121 gültig, 121 getötet, 0 überlebt, 18 ungültig. Bei `entgelt` sind 6 von 8 ungültig, die
beiden gültigen sind getötet.

**Offen:** Kein Gate und kein Vollbau (Auftrag).

## Gate

Volles Gate am 24. Dezember 2026 auf `d69f634ad`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
