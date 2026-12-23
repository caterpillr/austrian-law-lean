# Review GrEStG Paket 2: §§ 1 und 3 (Kopf 5ff23342)

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 1 Abs 5 alte Fassung mit Abs 2a** (`p1/abs5`), `GrEStG/Mehrfacherwerb.lean:137` (Zitat Z. 21, Satz `abs2a_altfall_zaehlt_ab_juli_2025` Z. 202). Für 15. 8. 2018 bis 30. 6. 2025 liefert `abs5` bei einem früheren oder späteren Vorgang nach Abs 2a »nicht geregelt« und das Modul zitiert für 2016 bis Juni 2025 nur »Abs. 3«. Richtig: In `NOR40205216` (15. 8. 2018 bis 30. 6. 2025) rechnet Abs 5 Abs 2a und Abs 3 in allen Kombinationen an (gleiche Unternehmensgruppe); nur 1. 1. 2016 bis 14. 8. 2018 (`NOR40173902`) nennt Abs 5 allein Abs 3. Der Satz beweist für den 30. 6. 2025 das falsche Ergebnis.
2. **§ 1 Abs 5, Stichtag 2016** (`p18/abs2p/satz1`), `Mehrfacherwerb.lean:140`. `abs5` misst den 1. 1. 2016 an der Steuerschuld; § 18 Abs 2p Satz 1 knüpft an die Verwirklichung oder den Tod an (so auch `vergleichsmass` und `neuesBefreiungsrecht`). Bei Verwirklichung 2015 und Steuerschuld 2016 wendet die Funktion den neuen Abs 5 an; richtig wäre ein Parameter für die Verwirklichung (`neu .reform2016`).
3. **§ 3 Abs 1 Z 7a Schenkung auf den Todesfall** (`p3/abs1/z7a/strich4`), `GrEStG/Ehewohnung.lean:199` (Kopf Z. 9 und »Annahmen«). Tod vor dem 1. 1. 2019 ergibt `.offen`, mit der Begründung, erst die Fassung 2019 kenne den Weg. `NOR40205217` gilt aber ab **15. 8. 2018** und enthält ihn; `NOR40178349` (1. 1. 2016 bis 14. 8. 2018) enthält ihn nicht. Richtig: ab 15. 8. 2018 `.ja`; davor steht der Weg nicht im Text (nicht `.offen` mit dieser Begründung).
4. **§ 3 Abs 2, Tausch und keine Flächenteilung** (`p3/abs2`), `GrEStG/Realteilung.lean:77` (Satz `realteilung_soweit_quote`, Z. 86). Bei `einheit = .nein` oder `flaechenmaessig = false` ist der ganze Teilwert steuerpflichtig. Der Erwerber hatte aber schon seinen Bruchteil; bei mehreren Einheiten liegt ein Austausch von **Miteigentumsanteilen** vor (VwGH 2001/16/0402, Rechtssatz X02). Beispiel: je zur Hälfte zwei Häuser zu 200 000 Euro, jeder erhält eines: erworben wird die halbe fremde Quote, nicht 200 000 Euro. Richtig: `none` (Bemessung nach §§ 4, 5 nicht modelliert) statt einer Zahl.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

5. **§ 1 Abs 3 Z 2, 3, 8, 9 ohne Stichtag** (`p1/abs3/...`), `GrEStG/Gesellschaftsgrundstueck.lean:81, 112, 132, 144`. `gehoertZumVermoegen` (»selbst hergestellt« = ja), `abs3Anwendbar` (Genossenschaft = ja), `wertpapierboerse` und `vorrangig` geben auch für Vorgänge vor dem 1. 7. 2025 das neue Recht aus (`NOR40205216` kennt nur den Erwerb nach Abs 1 oder 2, keine Z 9). Nur `umgruendungsAusnahme` hat den Stichtag. Richtig: Steuerschuld als Parameter oder `none` davor.
6. **§ 1 Abs 5, unnötig offen** (`p1/abs5/satz2`), `Mehrfacherwerb.lean:137`. Bis Juni 2025 ergibt jede Lage ohne `gleicheUnternehmensgruppe = .ja` »offen«, auch wenn weder Gruppe noch derselbe Erwerber vorliegt (beide `.nein`). Dann gibt es sicher keine Kürzung; offen ist nur der Einzelerwerber ohne Gruppe.
7. **§ 3 Abs 1 Z 7 Satz 2, Fünfjahresende** (`p3/abs1/z7/satz2`), `Ehewohnung.lean:158`. `fuenfJahreVerkuerzt` ignoriert § 108 Abs 3 BAO (Ende nach einem Samstag, dem rechnerischen letzten Tag, gibt `.nein`), während `Betriebsfreibetrag.innerhalbFuenfJahren` dieselbe Lage bis zum nächsten Werktag offen lässt. Zwei Antworten auf dieselbe Frage.
8. **§ 3 Abs 1 Z 7 Satz 2, Aufgabe der alten Rechte** (ebd.), `Ehewohnung.lean:168`. `wegfall` mit `bezug = none`, laufender Dreimonatsfrist und `aufgabeBisherigerRechte = .nein` ergibt `.ja`; die Aufgabe ist erst mit dem Bezug innerhalb der Frist geschuldet. Richtig: bis Fristablauf offen, oder den Parameter als »bis Fristablauf nicht aufgegeben« benennen und prüfen.

### Klasse 4 (Prosa, Zitate)

9. **§ 3 Abs 1 Z 2**, `Betriebsfreibetrag.lean:316`: »500 Euro statt 26 750 Euro«; der Satz daneben beweist 25 250 Euro (1 250 + 3 000 + 21 000). Richtig: 25 250.
10. **§ 1 Abs 4**, `Mehrfacherwerb.lean:34`: ECLI `AT:VWGH:1999:1998160377.X01` für VwGH 98/16/0377; das Erkenntnis ist vom 9. 8. 2001, richtig `AT:VWGH:2001:1998160377.X01`.
11. **§ 3 Abs 1 Z 5**, `Befreiungen.lean:36`: VwGH Ro 2019/13/0022 (19. 3. 2021), Rechtssatz J01, entscheidet § 30 Abs 2 Z 4 EStG 1988; zu § 3 Abs 1 Z 5 GrEStG sagt er das nur vergleichend. So bezeichnen.
12. **§ 18 Abs 2w/2p, Marken**, `Mehrfacherwerb.lean:112` trägt `@key …/abs2w/satz9` (nach `Uebergang.lean:551` nur das Ende der Fundstelle; die Regel ist satz8). `Uebergang.lean:545, 549, 550` führt satz6, satz7, satz8 weiter als nicht modelliert »(Paket 2)«, obwohl sie jetzt gerechnet werden; `treuhandZurechnungAnzuwenden` (`Gesellschaftsgrundstueck.lean:162`) hat keinen `@key`.
13. **Frage Hälfte an die Ehefrau**, `Fragen/Wohnungskauf.lean:218`: »Ohne diesen Zweck ändert sich nichts daran, dass die Übertragung zu erklären … ist« ist unverständlich (die Erklärungspflicht besteht auch bei Befreiung). Beim Wegfall fehlen Aufgabe der alten Rechte, Bezug in drei Monaten und Anzeige in einem Monat; ein Stand und ein Hinweis auf die Annahmen fehlen.
14. **Frage Betrieb der Mutter**, `Fragen/Wohnungskauf.lean:233`: kein Stand, kein praktischer Weg (Erklärung oder Selbstberechnung, Gutachten bei Erwerbsunfähigkeit, Anzeige binnen eines Monats); die Ausnahme der lit g zur Nacherhebung fehlt.
15. **§ 3 Abs 1 Z 2 lit a Strich 2**, `Betriebsfreibetrag.lean:129`: Das Modell verlangt auch beim Sonderbetriebsvermögen die Einkunftsart; der Strich nennt sie nicht. Vertretbar, aber als Lesart auszuweisen.

## Zusatzfragen

**1. Übergangsrecht.** Nicht überall entscheidet eine Funktion je Frage (Befunde 1 bis 3, 5).

| Regel | Ereignis | Stichtag | Grenztage | wo gerechnet | Urteil |
|---|---|---|---|---|---|
| Abs 2d, Z 1 lit a | Verwirklichung | 1. 1. 2002 | 31. 12. 2001 / 1. 1. 2002 | `freigrenze` | richtig |
| Abs 2k, Z 1 lit b | Steuerschuld | 1. 1. 2013 | 31. 12. 2012 / 1. 1. 2013 | `freigrenze` | richtig |
| Abs 2i/2m, Z 8, 9 | Verwirklichung oder Steuerschuld | 1. 6. 2014 | 31. 5. / 1. 6. 2014 | `behoerdlicherEingriff`, `oeffentlicheZuwendung` (nur Steuerschuld; unschädlich, sie liegt nie früher) | richtig |
| Abs 2m, Z 7 | Verwirklichung oder Steuerschuld | 1. 6. 2014 | 31. 5. / 1. 6. 2014 | `z7` | richtig |
| Abs 2p Satz 1, Z 2, 2a, 7 | Verwirklichung oder Tod | 1. 1. 2016 | 31. 12. 2015 / 1. 1. 2016 | `neuesBefreiungsrecht`, `z7` | richtig |
| Abs 2p Satz 1, Abs 4 Satz 3 | Verwirklichung oder Tod | 1. 1. 2016 | ebd. | `vergleichsmass` (Tod fehlt) | im Kern richtig |
| Abs 2p Satz 1, Abs 5 | Verwirklichung oder Tod | 1. 1. 2016 | ebd. | `abs5` (Steuerschuld) | falsch, Befund 2 |
| Abs 2p Satz 2, Z 7a | Tod | 1. 1. 2016 | 31. 12. 2015 / 1. 1. 2016 | `z7a` | richtig |
| Abs 2r (BGBl. I Nr. 62/2018), Z 7a und Abs 5 | Inkrafttreten | 15. 8. 2018 | 14. / 15. 8. 2018 | nicht | Befunde 1, 3 |
| Abs 2q, Z 3 | Steuerschuld | 1. 1. 2016 | 31. 12. 2015 / 1. 1. 2016 | `gemeinnuetzig` | richtig |
| Abs 2t Z 2, Z 4 | Inkrafttreten, als Entstehung gelesen | 1. 1. 2020 | 31. 12. 2019 / 1. 1. 2020 | `flurbereinigung` | richtig |
| Abs 2w Satz 1, Abs 3 bis 5, Z 2a | Steuerschuld | 1. 7. 2025 | 30. 6. / 1. 7. 2025 | `abs5`, `umgruendungsAusnahme`; Z 2a ohne sachliche Änderung im Wortlaut | Befund 5 |
| Abs 2w letzter Satz | Steuerschuld | 1. 7. 2025 | ebd. | `fruehereArtFuerAbs5` | richtig ab Juli 2025 |
| Abs 2p Satz 6, 2w vorletzter Satz | Übertragung an Treugeber | nach 31. 12. 2015 | 31. 12. / 1. 1. | `treuhandZurechnungAnzuwenden` | richtig |

**2. Abs 1 Z 3 bis 5 und Abs 2.** Tatbestände, Verhältnis zu Z 1 und 2 und Treuhand stimmen mit Text und gelesenen Rechtssätzen überein (VwGH 2007/16/0097, 94/16/0233, 2012/16/0138, 90/16/0169, 2004/16/0250, 2006/16/0004, 2007/16/0048, 99/16/0043, 2001/16/0519). Kein Befund.

**3. Abs 3 bis 5.** Schwelle 75 Prozent und sieben Jahre in `Anteile`; Anrechnung nutzt `Anteile.nachtrag`. Von Hand: Abs 2 vor Abs 1 mit 300/250 ergibt 0; Abs 5 mit 100/300 ergibt 200. Stimmt, außer Befunde 1, 2, 5, 6. Die Abs-4-Paare entsprechen dem Text.

**4. Z 1.** Freigrenze, keine Zusammenrechnung im Text; 1 100,00 Euro frei, 1 100,01 Euro steuerpflichtig; 2 000,00 / 2 000,01 ebenso. Kein Befund.

**5. Z 2 und 2a.** 900 000 und 365 000 Euro, Kürzung nur bei Teilentgelt (30 bis 70 Prozent), 55 Jahre, Nacherhebungsgründe, Frist mit offenem § 108 Abs 3 BAO, Anzeige ein Monat: stimmen; Rundung auf Cent abwärts ausgewiesen. Befunde 9 und 15.

**6. Z 3 bis 6, 8, 9.** Am Text in Ordnung; Befund 11. Z 3 vor 2024 ohne »Körperschaften öffentlichen Rechtes« ist ausgewiesen.

**7. Z 7 und 7a.** Die Aufteilung über 150 m² im Flächenverhältnis ist mit »soweit die Wohnnutzfläche 150 m² nicht übersteigt« vertretbar und als Lesart ausgewiesen; Rechtsprechung dazu habe ich nicht gefunden. »Anschaffung« bei schon bewohnter Wohnung: keine VwGH-Entscheidung gefunden (Volltext- und Rechtssatzsuche), `Wertung` bleibt vertretbar; BFG und Verwaltungspraxis nicht geprüft. Befunde 3, 7, 8.

**8. Abs 2.** Wertvergleich bei Flächenteilung richtig (nur der Mehrwert); VfGH B 371/92 richtig wiedergegeben. Befund 4. Eine »Aufgabe« verlangt Abs 2 nicht.

**9. Nicht Modelliertes.** Z 2/2a vor 2016 `nichtGerechnet`, Z 3 und Z 4 `none`, Z 7 vor Juni 2014 `nichtGerechnet`, Wahlrecht und Nacherhebungshöhe ohne Wert. Still ein Wert: `nacherhebung` und `anzeigeFristEnde` ohne Stichtag (Fünfjahresfrist galt auch 2014/15, nur gering) und die Funktionen aus Befund 5.

**10. Neue Fragen.** Zahlen richtig (1 000; 500; 25 250 Euro). Kein Widerspruch zu `Pruefungen/Wohnungskaufvertrag` gefunden. Mängel: Befunde 13, 14.

**11. Häufige Fehler.** Keine mehrfachen Satznamen. Keine toten Parameter gesehen. `anzeigeEnde` (Ehewohnung) und `anzeigeFristEnde` (Betriebsfreibetrag) sind dieselbe Rechnung doppelt. Übergangsbeleg: Befund 12.

**12. Zitate-Gate.** `zitate_gate.py`: 1564 Fehlzitate gegen Bestand 1581, keine Datei über ihrem Bestand (8 Dateien könnten gesenkt werden).

**RIS-Schreibfehler:** § 1 Abs 3 Z 2 Schlussteil »der unmittelbare Erwerbsvorgangs«; § 18 Abs 2w »BGBI. I Nr. 25/2025« (I statt l) und »einer grundstücksbesitzenden Personengesellschaften«.

## Werkzeuge

* **stellen (streng):** 35/35 Absätze, 151/151 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Die `@nicht-modelliert`-Verweise auf `Steuer` und `Anteile` tragen (dort gerechnet).
* **hinweise:** 0 Fehler, 0 Hinweise; 5 Rechtssatz-Zitate geprüft, 5 offline nicht prüfbar. Entscheidungen oben selbst am RIS gelesen.
* **mutiere:** kein eigener Lauf (VM-Last); aus dem Paketbericht: 351 gültig, 323 getötet, 28 überlebt, nach Gruppen begründet (vertauschte Argumente, gleichwertige Grenzen, Testhelfer). Kein JSON-Bericht zum Nachprüfen.

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| § 1 Abs 1 Z 3 bis 5 | in Ordnung |
| § 1 Abs 2 | in Ordnung |
| § 1 Abs 3 Schlussteil, Z 3, 5, 8, 9 | Befund 5 |
| § 1 Abs 3 Z 1, 2, 4, 6, 7 | nicht Teil des Pakets, nur Abgleich |
| § 1 Abs 4 | in Ordnung, Befund 10 |
| § 1 Abs 5 | Befunde 1, 2, 6 |
| § 3 Abs 1 Z 1 | in Ordnung |
| § 3 Abs 1 Z 2, 2a | Befunde 9, 15 |
| § 3 Abs 1 Z 3 bis 6, 8, 9 | Befund 11, sonst in Ordnung |
| § 3 Abs 1 Z 7 | Befunde 7, 8 |
| § 3 Abs 1 Z 7a | Befund 3 |
| § 3 Abs 2 | Befund 4 |

## Eigene Mutanten

keine (Bauverbot wegen VM-Last).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Gate, Vollbau, Mutation, Website, Links; ob die Sätze tatsächlich bauen; OGH-Rechtssätze; BFG; Zahl der Rechtssatz-Treffer in den Modulköpfen.

## Zahl je Klasse

Klasse 1: 4. Klasse 2: 4. Klasse 3: 0. Klasse 4: 7.

## Erledigung

Alle 15 Befunde wurden am Normtext bzw. an der Entscheidung nachgeprüft und tragen. Gelesen: § 1 in den Fassungen bis 2015 (`NOR12049297`,
ohne Abs 5), 2016 (`NOR40173902`) und 2018 (`NOR40205216`), § 3 in den Fassungen 2016 (`NOR40178349`) und 2018 (`NOR40205217`), § 18, VwGH
2001/16/0402 im Volltext, VwGH 98/16/0377 (Rechtssatz vom 9. 8. 2001), ErläutRV 190 BlgNR 26. GP.

1. **Abs 5 mit Abs 2a.** Drei Fassungen (`fassungAbs5`, `paarAbs5`): 2016 bis 14. 8. 2018 nur Abs 3, bis 30. 6. 2025 Abs 2a und 3, danach Abs 3 mit
   dem alten Abs 2a als früherem Vorgang. Der falsche Satz ist durch `abs5_drei_fassungen` ersetzt.
2. **Stichtag 2016.** Verwirklichung oder Tod (§ 18 Abs 2p Satz 1) als Eingaben; auch `vergleichsmass` braucht den Tod (Schenkung auf den Todesfall
   vor 2016, Tod danach). Die Fassung 2018 hat keine Anwendungsregel: Entstehung der Steuerschuld, als Lesart ausgewiesen (neue Regel
   `jahressteuergesetz2018` in `Uebergang`; der Tag stammt aus den RIS-Fassungen).
3. **Schenkung auf den Todesfall.** Ab 15. 8. 2018 befreit, davor nicht: Die Aufzählung 2016 ist abschließend, und die Materialien nennen das eine
   Gesetzeslücke (‚kann derzeit weder … beansprucht werden‘). Eine Analogie ist nicht gerechnet.
4. **Realteilung.** Neu `abs2Anwendbar`; bei Tausch und ohne Flächenteilung keine Zahl (`tausch_ohne_zahl`).
5. **Stichtag 1. 7. 2025.** `gehoertZumVermoegen` (2018 bis 2025 nur Erwerb nach Abs 1 oder 2, davor kein Ergebnis), `abs3Anwendbar`
   (Genossenschaft davor offen), `wertpapierboerse` und `vorrangig` (davor kein Ergebnis). `Anteile` und `Steuer` rufen keine der Funktionen auf.
6. **Unnötig offen.** Weder Gruppe noch derselbe Erwerber kürzt nicht; offen bleibt nur der Einzelerwerber ohne Gruppe.
7. **Fünf Jahre.** `Ehewohnung` benutzt `Betriebsfreibetrag.innerhalbFuenfJahren`; für die Anzeige gibt es nur noch `anzeigeFristEnde`.
8. **Aufgabe der Rechte.** Während der Dreimonatsfrist nur offen.
9. 25 250 Euro berichtigt. 10. Jahr und Datum im Zitat 98/16/0377 berichtigt. 11. Ro 2019/13/0022 als Entscheidung zu § 30 EStG bezeichnet.
12. Marken: `abs2w/satz8` an `fruehereArtFuerAbs5`, `abs2p/satz6` und `abs2w/satz7` an `treuhandZurechnungAnzuwenden`; die
    `@nicht-modelliert`-Zeilen dazu und zu `abs2r` sind entfallen.
13. und 14. Fragen neu: beginnen mit ‚Offen‘ bzw. ‚Ja‘, mit Annahmen, Stand, Weg, Anzeige und Ausnahme der lit g.
15. Lesart samt Gegenlesart im Kopf von `Betriebsfreibetrag`.

Zusatz (Frage 9): `nacherhebung` gilt ab Erwerb 2016 (davor kein Ergebnis). `anzeigeFristEnde` ist eine reine Fristrechnung ohne Stichtag.

**Geänderte Signaturen** (nur unveröffentlichte Module): `vergleichsmass`, `abs4` (+ Todestag), `abs5` (+ Verwirklichung, Todestag),
`gehoertZumVermoegen`, `jeGrundstueck`, `abs3Anwendbar`, `wertpapierboerse`, `vorrangig` (+ Steuerschuld, teils `Option`),
`fuenfJahreVerkuerzt` (+ Kalender), `nacherhebung` (`Option`); `anzeigeEnde` entfernt. `steuerpflichtigerWert` liefert bei Tausch `none`.

**Mutation** (`tools/mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen): Mehrfacherwerb 66 gültig, 60 getötet, 6 überlebt (nach einem
zusätzlichen Beispiel `paarAbs5` allein 22/22), Gesellschaftsgrundstueck 32/31, Realteilung 5/5, Ehewohnung 22/21, Betriebsfreibetrag 16/15,
Uebergang 111/111. Die übrigen Überlebenden sind gleichwertig: vertauschte Argumente von `und` und `oder` (`nacherhebung`, `wertpapierboerse`,
`abs4`) und der symmetrischen `paarAbs5`, drei Mutanten in einem Kommentar (`ab2016`), `wegfall` ohne Bezug (die erste Teilfrage ist dort schon
offen oder bejaht). Ungültige Mutanten (Typfehler) zählen nicht.

**Offen:** Rechtsprechung oder Verwaltungspraxis zur Schenkung auf den Todesfall vor dem 15. 8. 2018 nicht gesucht; Zugehörigkeit vor dem
15. 8. 2018 nicht gerechnet; Gate, Vollbau, Website und Linkprüfung nicht gelaufen. Kein veröffentlichtes Ergebnis ändert sich, daher keine
Zeile in den Korrekturen.
