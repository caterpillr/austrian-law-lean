# Review GGG Paket 2 (24. Dezember 2026)

Zwei unabhängige Prüfungen: Teil A (§ 31, TP 1 bis 6, Übergangsrecht) mit 19 Befunden, Teil B (TP 7 bis 15, Fragen, Fehlerseite) mit 21 Befunden. Im Folgenden A1 bis A19 und B1 bis B21 (Nummern der Berichte). Sämtliche Beträge stimmen.

## Review GGG Paket 2, Teil A (HEAD dfc9f78da)

Geprüft: `GGG/Mehrbetrag`, `GGG/TarifBetraege`, `GGG/TarifZivilprozess` (TP 1 bis 3), `GGG/TarifExekution` (TP 4), `GGG/TarifInsolvenz` (TP 5, 6), `GGG/Uebergangsrecht`. Pfade relativ zu `AustrianLawLean/GGG/`. Nichts gebaut, keine Mutanten, im Worktree nichts geändert.

**Urteil: nicht reif** (die Korrekturen sind klein und örtlich, aber mehrere liefern falsche Ergebnisse). Die Beträge stimmen.

### Befunde

#### Klasse 1: falsches Recht

1. **§ 31 Abs 1, 5 (`art1p31/abs1`, `abs5`), `Mehrbetrag.lean:112`.** `mehrbetrag` gibt bei `mitUeberreichung = false` immer 0, auch bei erfolgloser Einziehung. Eintragungsgebühren (TP 9 lit b) entstehen nach § 2 Z 4 mit der Eintragung, nicht mit der Überreichung; § 2 Z 4 fehlt in der Liste des Abs 1. Abs 5 („erst später als drei Monate nach der Eintragung“) hätte dann keinen Anwendungsfall, und wer die Funktion richtig bedient, bekommt für eine nach einem Monat gescheiterte Einziehung 0 statt 30 Euro. Richtig: Der Zweig `einziehungErfolglos` darf nicht von `mitUeberreichung` abhängen (zumindest nicht bei Eintragungsgebühren). Die Beispiele zu Abs 5 setzen dafür `true` und verdecken das.
2. **TP 1 Anm 5 mit Anm 3 (Schlusssatz), `TarifZivilprozess.lean:204`.** `mehrbetragZurueck .kfzStoerung _ = false`, auch bei `.vorZustellung`. Anm 5 sagt „Die Anmerkung 3 ist mit der Maßgabe anzuwenden“, dass auf die Hälfte ermäßigt wird; zu Anm 3 gehört „Bereits entrichtete Mehrbeträge sind zurückzuzahlen.“ Richtig: `true` für `.kfzStoerung` mit `.vorZustellung`; die übrigen Enden bleiben `false` (Anm 4 gilt nicht). Das Beispiel `mehrbetragZurueck .kfzStoerung .vorZustellung = false` schreibt den Fehler fest.
3. **Art. 3 BGBl. I Nr. 115/2003 (`art3@NOR40047086/t1`), `Uebergangsrecht.lean:218`.** Die Bestimmung erlaubt nur „die notwendigen organisatorischen und personellen Maßnahmen“ vor dem Inkrafttreten; von Verordnungen steht dort nichts. `verordnungZulaessig .bgbl115von2003` erfindet eine Verordnungsermächtigung und verneint jede Verordnung nach dem Inkrafttreten. Richtig: eigene Aussage über vorbereitende Maßnahmen oder `@nicht-modelliert`.
4. **Art. 32 Z 20 BGBl. I Nr. 140/1997 (`art32/z20`), `Uebergangsrecht.lean:176`.** Die Regel gilt für „Der Art. XXX (Art. XII Abs. 12 IRÄG 1997)“, also für das Übermaß aus der rückwirkenden TP 10. `rueckzahlungNurAufAntrag` gibt sie für jede Gebühr mit Anspruch vor dem 1. Oktober 1997 aus und sagt für spätere Ansprüche `false`. Richtig: Gegenstand als Voraussetzung, sonst `none`.
5. **TP 5 Z I lit b und Anm 1a, `TarifInsolvenz.lean:45/60`.** Der Tarif nennt „je Gläubiger“ 25 Euro, Anm 1a zusätzlich „für jeden Schriftsatz eines Gläubigers“. Der Parameter zählt nur Schriftsätze: Ein Schriftsatz mit getrennten Forderungen dreier Gläubiger kostet im Modell 33 statt 99 Euro. Richtig: je Gläubiger und Schriftsatz zählen (gemeinschaftliche Forderung einfach).
6. **TP 4 Anm 2 (und Anm 7), `TarifExekution.lean:98`.** Die Ermäßigung bei Rückzug oder Zurückweisung nennt den „Exekutionsantrag“; das Modell halbiert auch die Gebühr des Antrags auf Bestätigung als Europäischer Vollstreckungstitel (lit b). Ebenso befreit `befreit` diesen Antrag nach Anm 7, die nur „Exekutionsanträge und Rechtsmittel“ nennt. Richtig: nicht ermäßigen bzw. befreien, oder als Lesart offenlegen.

#### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

7. **Zuordnung aller Tarifstellen.** § 32 hat in der Stellenliste 367 Sätze, aber nur 117 verschiedene Schlüssel (`t1/satz1` steht für 31 Sätze). Ein `@key` deckt damit Sätze mehrerer Tarifposten ab; „665 Sätze, 0 Fehler“ im Paketbericht belegt keine Ausschöpfung. Richtig: Schlüssel je Tarifpost eindeutig machen oder den Bericht einschränken und je TP von Hand abgleichen.
8. **Weder gerechnet noch als nicht modelliert genannt:** TP 4 Anm 2 letzter Satz (Mehrbeträge zurückzahlen), Anm 3 (zusätzliche Eintragungsgebühr), Anm 5 (Pfandrecht im Rang, Eintragungsgebühr), Anm 8 (Vollzugsgebühren nach § 455 EO); TP 5 Anm 2 (keine weiteren Gerichtsgebühren); TP 6 Anm 1 zweiter Satz (Zahlung aus der Nachverteilungsmasse), letzter Satz nach Anm 6; TP 1 Anm 2a (keine Einrechnung der Außerstreitgebühr); TP 1 Anm 5 (Fälligkeit des Erhöhungsbetrags; nur der Betrag wird gerechnet).
9. **TP 1 Anm 9 zweiter Satz, TP 2 und 3 Anm 6 zweiter Satz, `TarifZivilprozess.lean:173/230`.** „Die Anmerkungen 1 bis 7 gelten auch“ bzw. „1 und 1a gelten auch“: Die Typen `Verfahren` und `Rechtsmittel` sind Alternativen, `par49` lässt sich nicht mit Anm 2 oder 1a verbinden. Eine einstweilige Verfügung in einer Sache nach § 49 Abs 2 Z 2a bis 2d JN bekommt die volle Sonderpauschale statt der Hälfte.
10. **TP 1 Anm 9 dritter Satz, TP 2 und 3 Anm 6 dritter Satz, `TarifZivilprozess.lean:182`.** 205, 224 und 335 Euro werden ohne Vorbehalt ausgegeben. Seit 1. Oktober 2026 entfällt die Gebühr, wenn keine einstweilige Verfügung erlassen wurde bzw. der Rechtsmittelwerber ganz durchdringt (§ 7 Abs 1 Z 1a; in `Zahlungspflicht.schuldner7` gerechnet). Weder Doc noch Modulkopf weisen darauf hin.
11. **§ 31 Abs 3, `Mehrbetrag.lean:92`.** Das Fristende wird ohne Begründung nach dem Europäischen Fristenübereinkommen gerechnet. Das GEG verweist in § 6b Abs 1 für das Einbringungsverfahren auf das GOG und subsidiär das AVG (dort § 33 Abs 2: auch Karfreitag und 24. Dezember frei); ob diese Verweisung die Frist des § 31 Abs 3 GGG erfasst, ist nicht entschieden. Beispiel: Überreichung und Fälligkeit 14. 12. 2026, Eingang 28. 12.: Modell `nein`, nach § 33 Abs 2 AVG `ja`. Richtig: `.offen` in diesen Fällen oder die Wahl begründen.
12. **TP 1 Anm 2 mit 3 und 4, `TarifZivilprozess.lean:177`.** Für `halbierterTatbestand` wird kumuliert (Hälfte, dann Viertel oder nochmals Hälfte). Anm 4 nennt nur „die Klage“ bzw. „die Rechtssache“; ihre Anwendung auf Anträge und Vergleiche der Anm 2 ist erfunden. Bei Anm 3 ist offen, ob ein Achtel oder ein Viertel der Tarifgebühr gemeint ist. Richtig: Anm 4 hier nicht anwenden, zu Anm 3 die Lesart nennen.
13. **`Uebergangsrecht.lean:132-134` (@key).** Als gerechnet markiert, aber nicht gerechnet: `art17/z1` (Rest des Art. XVII ab 1. Jänner 2000), `art33/abs1/z1` (§ 21 Abs 4 ab 1. Jänner 2001), `art8@NOR12160300/abs2` (1. Jänner 1995; `ab .novelle153` sagt 1. März 1994). Richtig: eigene Regel oder `@nicht-modelliert`.

#### Klasse 3: schwacher Satz oder Test

14. **`alteTarifpost14Z1`, `Uebergangsrecht.lean:186`** ist die Konjunktion seiner zwei Eingaben und rechnet keinen Stichtag; „über den Bestand einer Ehe“ steht nur im Doc.
15. **`rechtsmittelEingabenfrei`, `Uebergangsrecht.lean:171`:** `false` für spätere Anträge ist ein Umkehrschluss aus einer Befreiung; der Gegenstand (Rechtsmittel in Firmenbuchsachen) ist nur im Namen bzw. Doc.

#### Klasse 4: Prosa

16. **Sonderpauschale, `TarifZivilprozess.lean:26`.** Das Ergebnis ist richtig, die Begründung „spätere Regel höheren Rangs“ unscharf: Das BGBl. I Nr. 62/2026 wurde vor der Verordnung kundgemacht; es tritt nur später in Kraft. Tragend sind Art. VI Z 85 lit a (Anmerkungen ab 1. Oktober) und lit f (Ausgangsindex März 2026 für die neu geregelten Tatbestände).
17. **Spannung zu § 31, `Mehrbetrag.lean`.** Es fehlt, warum die alte Rechtsprechung nur mit Vorbehalt trägt: Damals war der Mehrbetrag „50% des ausstehenden Betrages“ (höchstens 290 bzw. 400 Euro), heute ist er ein fester Betrag. Eine Schonfrist von zehn Tagen gab es schon damals (Abs 3), das spricht für die Übertragbarkeit. Ein Satz dazu und „zur geltenden Fassung keine Entscheidung gefunden“ genügen.
18. **TP 2 und 3 ohne Rechtsprechung.** Einschlägig und nicht erwähnt: VwGH 23. Mai 2025, Ra 2023/16/0066 (Rechtsmittel im Haupt- und im Provisorialverfahren in einem Schriftsatz: zwei Gebühren); VwGH 17. Juni 2025, Ra 2023/16/0111 (Berufungsinteresse = Wert im Rechtsmittelverfahren, § 18 Abs 2 Z 3); VwGH 28. Dezember 2023, Ra 2023/16/0103 (keine Bindung der TP 2 und 3 an die Vorschreibung nach TP 1).
19. **Modulköpfe ohne Befund:** `Mehrbetrag`, `TarifBetraege`, `TarifExekution`, `TarifInsolvenz`, `Uebergangsrecht` haben keinen Abschnitt mit **Befund**.

### Zusatzfragen

**1. Beträge.** Mit eigenem Skript verglichen: 58 Tripel aus Grundbetrag und Fußnoten der TP 1 bis 6 (geltende Fassung `NOR40280379`), die Stufengrenzen und Stufenbeträge von TP 1 bis 4 (41 Stufen), § 31 (23/28/30) und die Sonderpauschalen; die Grundbeträge zusätzlich gegen `NOR40254325`, `NOR40260993`, `NOR40273743`, `NOR40280378`. BGBl. II Nr. 51/2025 und 227/2026 sowie BGBl. I Nr. 62/2026 selbst gelesen (Stichproben TP 1 bis 6, § 31: gleich). **Keine Abweichung.** Auffällig, aber richtig: der Fixbetrag über 350 000 Euro springt 2025 von 4 203 auf 6 964 Euro (so in der Verordnung). RIS-Fehler: keine gesehen.

**2. Stufen.** Alle „bis“ sind als ≤ gerechnet, „über“ als >. Fassungsgrenzen 31. 3./1. 4. 2025, 31. 7./1. 8. 2026, 30. 9./1. 10. 2026 richtig; Art. II beider Verordnungen knüpft an die Begründung des Anspruchs an, das Modell ebenso.

**3. TP 1.** Befunde 2, 9, 10, 12. Ermäßigungen sind nicht untereinander kumulativ (ein `Ende`); Streitgenossen, mehrere Rechtsmittel und Ausdehnung liegen in den Modulen aus Paket 1. Formel über 350 000 Euro richtig. **W116 2328942-1** (BVwG 22. Juni 2026, gelesen): Widerklage vom 12. April 2024, 1 544 000 Euro, ein Kläger, kein Zuschlag. 1,2 % sind 18 528 Euro, mit 4 203 also 22 731; das Erkenntnis rechnet 18 648, das wären 1,2 % von 1 554 000. Der Autor hat recht (Rechen- oder Ziffernfehler).

**4. TP 2 bis 6.** Berufungs- und Revisionsinteresse als Eingabe richtig; Schiedsklage (5 %, Mindestbetrag, Anm 3/4, Wiederaufnahme) richtig. TP 4: Stufen, 150/200 %, Zwischenentscheidungen richtig; Befunde 6, 8. TP 6: Sätze, Mindest- und Höchstbetrag, Eigenverwaltung, Hälfte, Anm 6 richtig; TP 5: Befund 5. Am Rand: `tp5 .rekurs` fragt nicht, ob ein Gläubiger rekurriert (Z II und III nennen nur Gläubiger).

**5. Sonderpauschale.** Lesart richtig (bis 30. 9. Verordnung, ab 1. 10. Gesetz); die konsolidierte Fassung führt 410, 449 und 671 ohne Fußnote. Begründung siehe Befund 16.

**6. § 31.** Geltende Fassung: fester Betrag; „50 Prozent und Höchstbetrag“ gibt es nur in den alten Fassungen. Bürgenhaftung und Ausnahme (Abs 2) und Abs 4 richtig; Befunde 1, 11, 17. **VwGH 29. Juli 2004, 2004/16/0091** im Volltext: zur Fassung mit 50 % (höchstens 290 Euro); er sagt ausdrücklich »Wurde die Gebühr vor diesem Zeitpunkt entrichtet, ist eine Erhöhung auch dann unzulässig, wenn die Gebühr verspätet oder auf Grund einer Zahlungsaufforderung entrichtet wurde«. Er trägt also die verspätete Zahlung, für die alte Fassung. Neuere VwGH-Entscheidungen, die das aufgeben, fand die Normabfrage nicht (jüngster Treffer 2014). Beim BVwG stichprobenweise: W208 2100583-2 (2016) und W108 2122953-1 (2017) berufen sich auf die Linie; W101 2205241-1 (2020) betrifft eine gar nicht gezahlte Gebühr. Ein Erkenntnis zur verspäteten Zahlung nach der geltenden Fassung habe ich nicht gefunden. „Kein Mehrbetrag“ ist als Lesart mit Spannung vertretbar. Zu beachten: § 6a Abs 2 GEG lässt in Fällen des § 31 Abs 1 eine Lastschriftanzeige nur noch bei fehlender Rechtskenntnis zu.

**7. Übergangsartikel.** Stichtage und „nach dem“ beidseitig richtig (Art. 41, 23, 3 von 1991, 8, 10 § 2, 7, 12, 32 Z 9 und 19, 17 Z 2, 33 Abs 3, 13); `novelle694` liest „nach dem Inkrafttreten“ als ab 1. Jänner 1992, begründet. Befunde 3, 4, 13 bis 15.

**8.** TP 2, 3: Befund 18. Übergangsartikel: auch hier nicht abgefragt.

**9. Rechenprobe von Hand** (alle gleich dem Modell). Mehrbetrag: 1. 4. 2025 28; 1. 10. 2026 30. Anteil: 1 000,01 Euro zu 15 ‰ = 16 Euro. TP 1: 400 000 Euro am 24. 12. 2026 = 4 800 + 7 908 = 12 708; 1 544 000 Euro 2024 = 22 731. TP 4: 100 000 Euro = 390 + 81 = 471; 70 001 Euro = 391. TP 5/6: drei Schriftsätze 99; Entlohnung 10 000 = 1 500; Restrukturierung 20 Mio. = Deckel 39 017. Übergang: Eintragung 1995, Eingabe 30. 9. 1997, neu 500, alt 300 = 300; Eingabe 1. 10. 1997 = 500. Anschluss: `Pauschalgebuehr` rechnet TP 1 ein zweites Mal (Stand ab 1. 8. 2026), durch `ggg32_tp1_stufen` verbunden; die Abweichung 410/433 für August und September ist dokumentiert.

**10.** Befunde 7, 8.

**12.** „ausgeschlossen“/„offen“/`none`: siehe Befunde 4, 11, 15. Tote Parameter keine gefunden, die ein Ergebnis fälschen.

**13. @key.** Befunde 7, 8, 13.

**15. Widersprüche.** Zu `Pauschalgebuehr` und `Zahlungspflicht` keine (nur Befund 10 als fehlender Verweis). RATG, ZPO, EO, IO, `Fragen/`, `Faelle/` nicht systematisch geprüft.

### Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `Betrag.am`, `staffel`, `anteil` | §§ 6, 31a, Art. II der Verordnungen | stimmt |
| `fristgerechtGezahlt` | § 31 Abs 3 | Abweichung (11) |
| `mehrbetrag` | § 31 Abs 1, 3, 5 | Abweichung (1, 17) |
| `haftetAlsBuerge` | § 31 Abs 2 | stimmt |
| `absehenZulaessig` | § 31 Abs 4 | stimmt |
| `anm9Erfasst`, `sonderpauschale` | TP 1 Anm 9, TP 2/3 Anm 6 | stimmt (16) |
| `grundgebuehr`, `sozialgerichtlicherDolmetscher` | TP 1 bis 3 | stimmt |
| `ermaessigt`, `haelfte` | TP 1 Anm 2 bis 4 | Abweichung (12) |
| `tp1` | TP 1 Anm 2, 5, 8, 9 | Abweichung (9, 10, 12) |
| `kfzErhoehungsbetrag` | Anm 5 | stimmt (Fälligkeit fehlt) |
| `mehrbetragZurueck` | Anm 3, 4, 5 | Abweichung (2) |
| `wiederaufnahmeGebuehr` | TP 1 Anm 7, TP 3 Anm 8 | stimmt |
| `rechtsmittel` | TP 2, 3 | Abweichung (9, 10) |
| `schiedsklageOgh` | TP 3 lit b, Anm 7 | stimmt |
| `TarifExekution.grundgebuehr` | TP 4 Z I lit a | stimmt |
| `befreit` | TP 4 Anm 7 bis 9 | Abweichung (6) |
| `tp4` | TP 4 Z I bis III, Anm 2, 4 | Abweichung (6) |
| `tp5` | TP 5 | Abweichung (5) |
| `TarifInsolvenz.grundgebuehr`, `rechtsmittel` | TP 6 Z I bis III | stimmt |
| `nachVerwaltung`, `nachtragsGebuehr`, `gedeckelt` | TP 6 Anm 3, 1, 6 | stimmt |
| `ab`, `neueFassung` | Art. 3, 8, 10, 12, 17, 23, 32, 33, 41 | stimmt für die gerechneten Stichtage (13) |
| `eurofristRechtzeitig` | Art. 13 Z 4, 5 | stimmt |
| `firmenbuchGebuehr1997` | Art. 12 Abs 12 | stimmt |
| `rechtsmittelEingabenfrei` | Art. 12 Abs 12 | Abweichung (15) |
| `rueckzahlungNurAufAntrag` | Art. 32 Z 20 | Abweichung (4) |
| `altesEheRechtWeiter` | Art. 7 Z 3 | stimmt |
| `alteTarifpost14Z1` | Art. 18 § 8 | schwach (14) |
| `indexierungStufeUeber5Mio` | Art. 5 Abs 2 | stimmt |
| `verordnungZulaessig` | fünf Ermächtigungen | vier stimmen, `bgbl115von2003` falsch (3) |

### Rechtsprechung

| Zitat | Einordnung |
|---|---|
| VwGH 29. 7. 2004, 2004/16/0091 | passt (alte Fassung) |
| VwGH 17. 6. 2024, Ra 2023/16/0117 (Viertel; Ausdehnung) | passt, beide |
| VwGH 17. 6. 2024, Ro 2022/16/0022 | passt |
| VwGH 29. 2. 2024, Ro 2022/16/0021 | passt |
| VwGH 24. 4. 2020, Ra 2019/16/0080 | passt |
| VwGH 3. 9. 1987, 86/16/0050 | passt |
| 2006/16/0066, 91/16/0135, 2004/16/0129, 2010/16/0089, 2012/16/0197, 86/16/0202, Ra 2023/16/0099, G23/2024 | Text nicht nachgeprüft |
| BVwG W116 2328942-1 | passt (Rechenfehler dort) |
| BVwG W208 2331146-1, W108 2332131-1, W208 2343264-1 | nicht nachgelesen |

### Werkzeuge

* `stellen.py --streng` (meine sechs Module): 87/87 Absätze, 458/458 Sätze, 0 Fehler, 0 Warnungen; Aussagekraft siehe Befund 7.
* `hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise; 3 Rechtssatz-Zitate nicht prüfbar.
* `zitate_gate.py`: meldet nur den Gesamtbestand (1526 gegen Bestand 1581), kein Zuwachs.
* `kernlogik.py` (ganzes Repo, nimmt keine Dateiliste): 0 harte Verstöße, 2 Warnungen; Bestände unverändert.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* Grenztests: für Stufen und Stichtage dicht. Es fehlen Tests zu `tp4 .erste .vollstreckungstitel` mit Rückzug und zum 24. Dezember bei § 31 Abs 3. Die Spannung trägt die Art ‚Höchstgericht‘.
* Mutation nicht wiederholt (Auftrag).

### Satz für Satz

§ 31: Befunde 1, 11, 17. TP 1: 2, 8, 9, 10, 12. TP 2, 3: 9, 10, 18; Beträge in Ordnung. TP 4: 6, 8. TP 5: 5, 8. TP 6: 8, sonst in Ordnung. Art. 41, 23, 3 (1991), 10 § 2, 7, 13, 31, 5 § 1: in Ordnung. Art. 8, 17, 33: Befund 13. Art. 12: 15. Art. 3 (2003): 3. Art. 32: 4. Art. 18 § 8: 14.

### Eigene Mutanten

Keine (Auftrag).

### Gegenprobe Offenes Recht

Nicht gemacht.

### Nicht geprüft

* Kein Bau, kein Gate, keine Mutation; Befunde sind am Code und Text abgeleitet.
* VwGH zu TP 1 über die vom Autor gelesenen ersten zehn Treffer hinaus, BVwG zu TP 2 und 3, Rechtsprechung zu den Übergangsartikeln. Die Grenze von 25 Rechtsprechungs-Abrufen habe ich mit Listenabfragen und Einzeldokumenten überschritten; weitere Abrufe deshalb unterlassen.
* Frühere Stammfassungen vor den Übergangsartikeln, die Tarifposten 7 bis 15 (Teil B), Widersprüche zu RATG, ZPO, EO, IO, `Fragen/`, `Faelle/`.

## Review GGG, Paket 2, Teil 2 (TP 7 bis 15, Fragen, Fehlerseite zu § 53 WEG)

Stand des Zweigs: dfc9f78da. Ohne Build, ohne Gate und ohne Mutanten: Aussagen zum Rechenverhalten sind am Code von Hand nachgerechnet, nicht ausgeführt.

**Urteil: nach kleinem Fix.** Alle Beträge stimmen. Vor dem Merge gehören Befunde 1 bis 4, 6 und 8 behoben.

### Befunde

#### Klasse 1: falsches Recht

1. **TP 10 Anm 9** (GGG/TarifFirmenbuch.lean:148, `aenderungen`): Die Funktion summiert jeden Listeneintrag, auch doppelte; `[.verschmelzung, .verschmelzung]` ergibt am 24. 12. 2026 958 statt 479 Euro. Anm 9 sagt für lit c Z 2 bis 8 „auch bei mehrfacher Eintragung ins Firmenbuch nur einmal“; diese Tatbestände sind zu deduplizieren (der Doc-Text behauptet das schon).
2. **TP 14 Anm 2** (GGG/TarifVerwaltung.lean:83, `gebuehr14`): Bei `.zwischenbeglaubigung` kostet jede positive Anzahl nur eine Gebühr, drei Urkunden also 19 statt 57 Euro. Anm 2 begrenzt je Urkunde („auch wenn eine weitere Beglaubigung durch eine vorgesetzte Behörde erforderlich ist“); richtig ist Anzahl der Urkunden mal Betrag.
3. **TP 15 Anm 1** (GGG/TarifVerwaltung.lean:135, `gebuehr15`): Jeder Befreiungsgrund befreit jeden Posten in jeder Menge, z. B. eine Apostille mit `.rechtspraktikant` oder hundert Kopien mit `.amtswegigeZustellung`. Die lit a bis g gelten nur für bestimmte Stücke (lit a: „eine Ausfertigung“, lit d: „die erste Herstellung“ samt Ergänzungen, lit f und g: Amtsbestätigungen); jeder Grund ist an seinen Posten und seine Menge zu binden.
4. **Frage Grundbuchsauszug** (Fragen/Zivilprozess.lean:228): Die Antwort nennt nur die elektronische Vollabfrage (TP 9 lit e Z 1, 4,89 Euro). Der „Auszug aus dem Hauptbuch des Grundbuchs“ (lit d, den das Gericht nach Anm 15 ausfolgt) kostet 19 Euro, und bei Abfragen über Übermittlungsstellen kommt ein Zuschlag dazu (Anm 13); beides gehört in die Antwort.
5. **TP 9 Anm 16 vor dem 30. 7. 2026** (GGG/TarifGrundbuch.lean:160, `abfrage`): Die Adresssuche ist für alle Tage nur über JustizOnline frei. Die Fassungen davor befreiten alle „unmittelbaren elektronischen Abfragen“ (ohne „über JustizOnline“; Art. VI Z 85 lit b); für ältere Tage verlangt das Modell also zu viel.

#### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **TP 9 lit b Z 3 und Z 6, Anm 9** (GGG/TarifGrundbuch.lean:38): Der Modulkopf sagt, die Sätze der lit b „Z 1, 3, 4 bis 6“ stünden in GGG/Eintragungsgebuehr. Dort stehen nur Z 1, 4 und 5; Z 3 ist dort ausdrücklich nicht aufgeführt, Z 6 (6 vT im angemerkten Rang) wird nirgends gerechnet, ebenso wenig Anm 9 (Vormerkung und Übertragung eines Pfandrechts zählen als Z 4).
7. **Stellenzuordnung § 32** (`art1p32/…`): Von 367 Stellen des § 32 teilen sich 294 ihren Schlüssel mit anderen (117 verschiedene Schlüssel; `t1/satz1` 31-mal). Ein `@key` deckt damit Stellen fremder Tarifposten, und „0 Fehler, 0 Warnungen“ sowie ‚vollständig zugeordnet‘ belegen für § 32 nichts (Z 6 aus Befund 6 gilt als zugeordnet). Beispiele falscher Zuordnung: GGG/TarifAusserstreit.lean:194 hängt `lita/z4` bis `z8` (Text: Firmenbuch-Eingabengebühren AG, GmbH usw.) an die Gebührenfreiheit nach TP 12 Anm 11. Nötig sind eindeutige Schlüssel je Tarifpost im Werkzeug; im Bericht ist die Einschränkung mindestens zu nennen.
8. **TP 13 lit b** (GGG/TarifStrafUndBehoerden.lean:66, `gebuehr13`): TP 13 steht im Abschnitt ‚Strafverfahren auf Grund von Privatanklagen‘. Weder Doc noch Parameter nennen das; wer `.berufung` abfragt, liest 749 Euro für jede Strafberufung. Die Voraussetzung gehört in Doc und Signatur (oder Ergebnis `none`).
9. **§§ 25a bis 25c (befristete Befreiung für den Eigenheimerwerb)**: weder gerechnet noch genannt, auch nicht in Paket 1. Nach Art. VI Z 82 gelten sie weiter für Anträge, die vor dem 1. 7. 2026 einlangten; TP 9 lit b muss das zumindest unter ‚Nicht modelliert‘ sagen.
10. **TP 7 Anm 3** (GGG/TarifPflegschaft.lean:132, `zahlungspflichtig`): `minderjaehrig` sagt nicht, wessen Minderjährigkeit gemeint ist. Wer beim Kindesunterhalt `.entscheidung true` abfragt, erhält `.niemand`, obwohl der unterhaltspflichtige Elternteil zahlt. Parameter und Doc müssen ‚der sonst Zahlungspflichtige ist minderjährig‘ sagen.
11. **Rechenregeln weder gerechnet noch als nicht modelliert genannt**: TP 8 Anm 2 (nachträglich hervorgekommenes Vermögen wird hinzugerechnet), Anm 3 (keine weiteren Gebühren, auch bei Rechtsmittel), Anm 4 und 5; TP 9 Anm 1 zweiter Satz (auch Rechtsmittelschriften gegen Grundbuchsbeschlüsse kosten Eingabengebühr); TP 10 Vormerkung einer Schiffshypothek als Eintragung nach Z II lit a; TP 12 Anm 1 und vor allem Anm 3b (Zusatzgebühr für sonstige Vereinbarungen). TP 9 Anm 7 und 10a (‚nur einmal‘) sind als ‚grundbuchsrechtlich‘ abgetan, sind aber Rechenregeln.
12. **Frage Scheidung** (Fragen/Zivilprozess.lean:219): Die Antwort sagt nicht, dass 812 Euro für beide zusammen und nicht je Person anfallen (bei der Vereinbarung schulden beide, § 7 Abs 1 Z 1), nennt statt der Grenzen der Anm 3a (6 430 Euro Vermögen, 19 293 Euro Jahreseinkünfte, auf Antrag, je Partei) nur ‚Verfahrenshilfe‘ und verschweigt, dass bei Liegenschaften die Grundbuchs-Eintragungsgebühr zusätzlich anfällt.
13. **Weggelassene Voraussetzungen**: `nachAbbuchung` (TarifGrundbuch.lean:75) ermäßigt jede Gebühr, Anm 6 nur jene nach lit b Z 1 oder 3; `abfrage` (TarifFirmenbuch.lean:191) verlangt für die Befreiung der Anm 21 nicht den Weg über die Bundesrechenzentrum GmbH; `befreitNeuFoeg` (TarifFirmenbuch.lean:155) verlangt die ausdrückliche Inanspruchnahme auch bei sofort vorliegendem Vordruck (Lesart, als solche zu nennen) und wirkt auf keine Gebührenfunktion.
14. **Rundung, Widerspruch zu Paket 1**: GGG/Eintragungsgebuehr rundet 1,1 und 1,2 vH auf Cent ab; § 6 Abs 2 (GGG/Entrichtung, ebenso `schiffsregister` hier) rundet Bemessungsgrundlage und Hundertsatzgebühr auf volle Euro auf. Bestand aus Paket 1, aber nun sichtbar verschieden gerechnet.

#### Klasse 3: schwacher Satz oder Test

15. `mehrereBerechtigte`, `hinterlegungsgebuehr`, `gebuehrNachAnm12` geben im Wesentlichen ihre Eingabe (oder 0) zurück, `solidarhaftung` und `ungeteilteHand` sind `1 < n`, `gebuehrenfreiNachAnm11` und `befreitNeuFoeg` reine Bool-Verknüpfungen ohne Rechtsgehalt; `gegnerZahlt` liefert `Option`, aber nie `none`. Für Befund 1 und 2 fehlt jeweils ein Test mit Anzahl größer als eins.

#### Klasse 4: Prosa und Namen

16. GGG/TarifAusserstreit.lean:123: `verfahrenshilfeFrei` bildet TP 12 Anm 3a ab, eine eigene Befreiung und nicht die Verfahrenshilfe.
17. GGG/TarifPflegschaft.lean:67 und 73: `rekursUnterhalt` und `revisionsrekursUnterhalt` enthalten auch lit d (Pflegschaftsrechnung). Der Betrag stimmt, aber zusammen mit `.rechtsmittelUnterhalt false` entfiele dafür zu Unrecht die Zahlungspflicht; umbenennen oder eigene Konstruktoren.
18. GGG/TarifVerwaltung.lean:20: 161 Euro ab 1. 1. 2026 stammen aus BGBl. II Nr. 51/2025 (Art. II Abs 2), nicht aus Nr. 227/2026; von dort kommen nur die 170 Euro ab 1. 1. 2027.
19. site/fehler/weg-53-…: `NOR40030319` ist die Fassung 1. 7. 2002 bis 31. 12. 2003, nicht ‚von Juni 2003‘; für die ‚Fassungen von … 2011‘ ist kein Dokument genannt. In GGG/TarifAusserstreit wird § 53 nicht gerechnet, nur der gleiche Betrag der lit c.
20. GGG/TarifFirmenbuch, Rechtsprechung: VwGH 2009/16/0259 steht in Gegenwartsform (‚fällt an‘, ‚Anm 11‘), betrifft aber Personen- und Funktionseintragungen, die die heutige lit c nicht mehr kennt. Als überholt kennzeichnen oder streichen.
21. GGG/TarifPflegschaft: Ein Hinweis fehlt, dass Ehegattenunterhalt nicht unter TP 7 fällt (so VwGH 86/16/0186 zur damaligen Fassung: »TP 7 GGG gilt nicht für Unterhaltsansprüche von Ehegatten.«).

### Beträge (Zusatzfrage 1)

Eigener Vergleich, ohne die Skripte des Autors:
* **159 Betragstripel** (Grundbetrag, ab 1. 4. 2025, ab 1. 8. 2026) der sieben Module: Jedes Paar alt→2025 steht in BGBl. II Nr. 51/2025, jedes Paar 2025→2026 in BGBl. II Nr. 227/2026, je in der richtigen Tarifpost.
* Grundbeträge und Zuordnung zur Anmerkung gegen den RIS-Text (`NOR40280379`): **keine Abweichung**. Die Treffer meines Skripts ohne Entsprechung waren sämtlich Lesefehler an Zahlen wie ‚Z 1 287 Euro‘.
* TP 14 Z 12 (131/161/170), die Sätze (5 vT, 5/6 vT, 1,2 vH, 1,5/1,6/1,7 vH) und die Stufengrenzen TP 11 und TP 15 lit d: stimmen.
* BGBl. I Nr. 62/2026: Die Grundbeträge gegenüber `NOR40254325` und `NOR40280378` sind in TP 7 bis 15 unverändert.

**Stufen und Stichtage (Zusatzfrage 2):** TP 11 ‚bis‘/‚über‘ beidseitig richtig; 31. 3./1. 4. 2025 und 31. 7./1. 8. 2026 richtig (Tag des Anspruchs); 30. 9./1. 10. 2026 bei TP 9 Anm 17 und 30./31. 7. 2026 bei Anm 4a und 5 richtig. TP 15 lit d nimmt ganze GB; 7,5 GB muss der Aufrufer aufrunden.

### Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| bemessungUnterhalt, bemessungErhoehung | TP 7 Anm 1, 2 | stimmt |
| unterhaltsgebuehr | TP 7 I lit a | stimmt (5 vT) |
| fest | TP 7 I–III | Beträge stimmen, Befund 17 |
| pflegschaftsrechnung | I lit c Z 2, Anm 7 | stimmt (Aufrunden des Viertels ist Lesart) |
| pflegschaftsrechnungFrei | Anm 8 | stimmt |
| zahlungspflichtig | Anm 3 | Verteilung stimmt, Befund 10 |
| mehrereBerechtigte | Anm 4 | Befund 15 |
| tp8 | TP 8, Anm 2a, 6 | stimmt; Befund 11 |
| eingabengebuehr (GB) | lit a, Anm 1a, 4, 4a | stimmt |
| vormerkung, gebuehrBeiBerichtigung, hinterlegungsgebuehr | lit b Z 2, Anm 5, 11 | stimmt |
| nachAbbuchung | Anm 6 | Befund 13 |
| gebuehrNachAnm12 | Anm 12 | Liste stimmt, Befund 15 |
| abfragebetrag, abfrage (GB) | lit d, e, Anm 16, 17 | stimmt ab 30. 7. 2026; Befund 5 |
| eingabeBetrag, eintragungBetrag, aenderungBetrag | TP 10 I lit a–c | stimmt |
| eingabengebuehr (FB) | Anm 1a, 2, 3, 5 | stimmt |
| aenderungen | Anm 7, 9 | Befund 1 |
| befreitNeuFoeg, solidarhaftung | Anm 8, 9 | Befunde 13, 15 |
| schiffsregister, auszug | Z II, III | stimmt |
| abfrage (FB) | Z IV, Anm 21 | Befund 13 |
| jeUnterschrift, unterschriften, abschriften | TP 11, Anm 3, 6, 7, 7a, 8, 9 | stimmt |
| betrag, gebuehr, vereinbarung, scheidung | TP 12 lit a–c, e, f, j, Anm 2, 2a, 3 | stimmt |
| verfahrenshilfeFrei | Anm 3a | Rechnung stimmt, Befund 16 |
| litD | lit d, Anm 4, 6 | stimmt |
| begonnenePerioden, beistandGebuehr | lit h, i | stimmt (begonnene Perioden nach Fristablauf, je Partei) |
| gebuehrenfreiNachAnm11 | Anm 11 | Liste vollständig (Obsorge frei, ‚soweit nicht ausdrücklich anders angeordnet‘) |
| rechtsmittel | TP 12a, Anm 1, 2 | stimmt (Doppeltes, Dreifaches, nicht lit d) |
| gebuehr13 | TP 13, Anm 4 | Befund 8 |
| gebuehr13a, ungeteilteHand, gegnerZahlt | TP 13a, Anm 1, 2, 4 | stimmt |
| gebuehr14, weitereAusfertigungen, veroeffentlichung | TP 14, Anm 2, 2a, 3, 6, 7 | Befund 2, sonst stimmt |
| gebuehr15, datentraeger | TP 15, Anm 1 | Befund 3; Beträge und GB-Stufen stimmen |

### Fragen (Zusatzfrage 7)

* Scheidung: 812 und 1 015 Euro richtig; Befund 12.
* Grundbuchsauszug: 4,89 Euro richtig für die Abfrage, Befund 4.
* Unterschriftsbeglaubigung: 19 + 24 = 43 Euro richtig, verständlich; Verweis auf den Notar vorhanden.

### Fehlerseite § 53 WEG 2002 (Zusatzfrage 8)

Wortlaut des § 53 stimmt. 2002/2003 war lit c Z 6 das Verfahren nach dem Mietrechtsgesetz (Z 8 der Notweg), heute ist Z 6 der Notweg und Z 4 § 37 MRG; der Betrag ist gleich (113 Euro). Auf main gibt es die Seite noch nicht. Nur Befund 19.

### Rechenprobe (Zusatzfrage 9, Stand 24. 12. 2026, von Hand)

| Modul | Beispiele |
|---|---|
| Pflegschaft | 4 800 € Jahresunterhalt + 1 200 € Rückstand → 30 €; Nachlass 10 000 € → Minimum 100 € |
| Grundbuch | Eingabe ohne ERV 61 + 24 = 85 €; drei Vollabfragen 14,67 € |
| Firmenbuch | GmbH neu 47 + 475 = 522 €; eine Verschmelzung 479 € |
| Beglaubigung | zwei Unterschriften, Wert 100 000 € → 2 × 117 + 24 = 258 €; fünf Seiten Abschrift 15,35 € |
| Außerstreit | Rekurs Aufteilung 930 €; Besuchsmittler neun Monate → 2 × 307 = 614 € |
| Straf und Behörden | Privatanklage 373 €; Berufung 749 € |
| Verwaltung | zehn Gerichtskopien 9,10 €; 150 GB → 116 € |

Anschluss an Paket 1: keine doppelte Rechnung mit GGG/Grundbuch und GGG/Gebuehrenfreiheit gesehen; Abweichung bei der Rundung (Befund 14).

### Rechtsprechung

| Entscheidung (alle VwGH) | Einordnung |
|---|---|
| Ra 2017/16/0075, Ra 2020/16/0150 | passt |
| 2012/16/0067 | passt |
| 2011/16/0004 | passt |
| Ra 2026/16/0049 | passt |
| Ra 2025/16/0073 | passt |
| 2009/16/0259 | Text richtig wiedergegeben, altes Recht (Befund 20) |
| 2009/16/0138 | passt |
| 88/16/0117 | passt (trägt keine Regel) |
| Ro 2020/16/0006 | passt |
| Ra 2022/16/0021 | passt |
| Ro 2023/16/0005 | passt |
| 97/16/0522 | passt |
| Ro 2016/16/0022 | passt |
| 97/17/0414 | passt (alte Fassung, so bezeichnet) |

Nachgeholt: VwGH-Rechtssatzlisten zu TP 12, 13, 13a (0 Treffer), 15; VwGH 98/16/0301 (eine erst nach der Scheidung geschlossene Vereinbarung ist keine nach § 55a Abs 2 EheG) und 97/16/0017 ändern kein Ergebnis des Moduls. **BVwG nicht abgefragt.** Die Grenze von 25 Abrufen habe ich überschritten (rund 80, weil die Suche mit Volltext je Treffer abruft).

### Werkzeuge

* `stellen.py --streng` (alle Module `GGG/Tarif…`): 26/26 Absätze, 367/367 Sätze, 0 Fehler, 0 Warnungen; wegen Befund 7 nicht aussagekräftig.
* `hinweise.py --nur-fehler`: 0 Fehler. `zitate_gate.py`: Bestand unterschritten (1526 ≤ 1581), kein Fehler gemeldet. `kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets.
* doppelte Satznamen und Spannungs-Namen: ohne Ausgabe.
* Mutation: nicht gelaufen (Auftrag).
* Modulköpfe: In den sieben Modulen steht nur in TarifAusserstreit ein **Befunde**-Abschnitt; die übrigen sechs haben keinen verständlichen **Befund**. Spannungen tragen sie nicht.

### Satz für Satz

TP 7: Befunde 10, 17, 21. TP 8: 11. TP 9: 4, 5, 6, 9, 11, 13, 14. TP 10: 1, 13, 20. TP 11: in Ordnung. TP 12, 12a: 11, 12, 16. TP 13: 8. TP 13a: in Ordnung. TP 14: 2, 18. TP 15: 3.

### Eigene Mutanten

Keine (Auftrag).

### Gegenprobe Offenes Recht

Nicht gemacht.

### Nicht geprüft

Kompilieren und die `decide`-Beispiele; der andere Teil des Pakets; BVwG; die ungelesenen VwGH-Treffer zu TP 9, 10 und 12.

### Zahl je Klasse

Klasse 1: 5. Klasse 2: 9. Klasse 3: 1. Klasse 4: 6. **Urteil: nach kleinem Fix.**

## Erledigung

Stand 24. Dezember 2026. Alle Befunde am Text geprüft. A = Teil A, B = Teil B. Module ohne Pfad liegen in `AustrianLawLean/GGG/`.

### Teil A

1. A1 umgesetzt: Die erfolglose Einziehung hängt nicht mehr an der Überreichung (`Ausfall.einziehungErfolglos`, `spaeterAlsDreiMonate`, `ggg31_einziehung_ohne_ueberreichung`), Tests an und nach den drei Monaten.
2. A2 umgesetzt: `mehrbetragZurueck .kfzStoerung .vorZustellung = true`.
3. A3 umgesetzt: die Verordnungsermächtigung ist gestrichen, die Bestimmung ist mit Grund `@nicht-modelliert`.
4. A4 umgesetzt: `rueckzahlungNurAufAntrag` verlangt das Übermaß aus dem rückwirkenden Tarif, sonst `none`.
5. A5 umgesetzt: `Tp5.anmeldung` nimmt je Schriftsatz die Zahl der Gläubiger.
6. A6 umgesetzt: Ob lit b „Exekutionsantrag“ ist, ist eine `Wertung`; offen ergibt `Hoehe.offen` mit beiden Beträgen.
7. A7 nur eingeschränkt: Die Schlüssel des § 32 sind im Werkzeug mehrdeutig (Werkzeug nicht geändert, wird gesondert gelöst). Der Paketbericht nennt die Einschränkung und enthält den Abgleich je Tarifpost von Hand.
8. A8 umgesetzt: TP 4 Anm 2, 3, 5, 8 (`mehrbetragZurueck`, `mitEintragung`, `vollzugsgebuehrBefreit`), TP 5 Anm 2 (`nebenTp5`), TP 1 Anm 2a (`vergleichImAusserstreit`) gerechnet; TP 6 Anm 1 Satz 2, die Sätze nach Anm 6 und die Fälligkeit nach TP 1 Anm 5 als nicht modelliert genannt.
9. A9 umgesetzt: `par49` ist ein eigenes Merkmal neben Verfahren und Rechtsmittel (`ggg32_par49_einstweilige_haelfte`).
10. A10 umgesetzt: Für Gewaltschutzverfügungen rechnet das Modell den Vorbehalt des § 7 Abs 1 Z 1a über `Zahlungspflicht.schuldner7`; ohne Angabe keine Antwort.
11. A11 umgesetzt: beide Fristenden (Fristenübereinkommen und § 33 Abs 2 AVG), dazwischen `offen`; Tests zum 24., 28. und 29. Dezember 2026. § 6b Abs 1 GEG gelesen.
12. A12 umgesetzt: Anm 4 nicht auf `halbierterTatbestand`; bei Anm 3 offen zwischen Viertel und Achtel.
13. A13 umgesetzt: eigene Regeln `novelle106Rest`, `novelle153Z3bZ6`, `paragraph21Abs4`.
14. A14 umgesetzt: `alteTarifpost14Z1` rechnet aus dem Tag der Einleitung; zwischen 1. März und 1. Juli 2001 offen (`ggg_art18p8_zwischenraum_offen`).
15. A15 umgesetzt: außerhalb von Firmenbuchsachen und für spätere Anträge keine Antwort.
16. A16 umgesetzt: Begründung mit Art. VI Z 85 lit a und f.
17. A17 umgesetzt: Spannung um die alte Fassung mit 50 % (höchstens 290 Euro, `NOR40041457`) ergänzt. Den Höchstbetrag von 400 Euro habe ich in keiner gelesenen Fassung geprüft und nicht aufgenommen.
18. A18 umgesetzt: VwGH Ra 2023/16/0066 und Ra 2023/16/0103 (gelesen) im Modul; Ra 2023/16/0111 (gelesen) nicht aufgenommen: sie betrifft den Wert im Rechtsmittelverfahren, den das Modell als Eingabe nimmt.
19. A19 umgesetzt: je Modulkopf ein **Befund**.

### Teil B

1. B1 umgesetzt: `aenderungen` zählt Z 2 bis 8 nur einmal (`ggg32_tp10_verschmelzung_einmal`).
2. B2 umgesetzt: Zwischenbeglaubigung je Urkunde (`ggg32_tp14_zwischenbeglaubigung_je_urkunde`).
3. B3 umgesetzt: jeder Befreiungsgrund gilt nur für seinen Posten und seine Menge (`deckt15`, `ggg32_tp15_befreiung_gebunden`).
4. B4 umgesetzt: Antwort nennt 4,89 Euro, 19 Euro für den Auszug bei Gericht und den möglichen Zuschlag.
5. B5 umgesetzt: vor dem 30. Juli 2026 ist jede unmittelbare elektronische Adresssuche frei (`Zugang`).
6. B6 umgesetzt: Z 3, Z 6 und Anm 9 in `eintragungsgebuehr`; Modulkopf berichtigt.
7. B7 wie A7; die falsch angehängten Schlüssel `lita/z4` bis `z8` stehen jetzt bei den Eingabengebühren in `TarifFirmenbuch`.
8. B8 umgesetzt: `berufung` und `nichtigkeitsbeschwerde` verlangen die Angabe Privatanklage, sonst `none`.
9. B9 umgesetzt: §§ 25a bis 25c unter ‚Nicht modelliert‘ samt Ende (Anträge vor dem 1. Juli 2026, Art. VI Z 82).
10. B10 umgesetzt: Parameter heißt `zahlungspflichtigerMinderjaehrig`.
11. B11 umgesetzt: `bemessungNachlass`, `nebenTp8`, `imRangSimultan`, `simultanGebuehr`, `gebuehrMitSonstigerVereinbarung`, `nebenTp12`, Vormerkung der Schiffshypothek; TP 9 Anm 1 Satz 2 im Doc-Text.
12. B12 umgesetzt: Antwort nennt 812 Euro für beide zusammen, die Befreiung bei geringem Einkommen und die Grundbuchsgebühr.
13. B13 umgesetzt: `nachAbbuchung` nur lit b Z 1 und 3, `abfrage` verlangt den Weg über das Rechenzentrum, Lesart zu NeuFöG, `gebuehrNeugruendung` wirkt auf die Gebühren.
14. B14 umgesetzt: `GGG/Eintragungsgebuehr` rundet nach § 6 Abs 2 auf; Zeile in `CORRECTIONS.md`.
15. B15 umgesetzt: Durchreicher gerechnet (`einwendungenGebuehr`, `eintragungsgebuehr`, `rechtsmittelGebuehrParteien`) oder gestrichen (`solidarhaftung`).
16. B16 umgesetzt: `einkommensschwachFrei`.
17. B17 umgesetzt: eigene Konstruktoren für die Rechtsmittel zur Pflegschaftsrechnung.
18. B18 umgesetzt: 161 Euro aus BGBl. II Nr. 51/2025.
19. B19 umgesetzt: Fassungsdaten und Dokumentnummern auf der Fehlerseite berichtigt.
20. B20 umgesetzt: VwGH 2009/16/0259 als überholt gekennzeichnet.
21. B21 umgesetzt: Hinweis zu Ehegattenunterhalt mit VwGH 86/16/0186.

### Offen

* Art. VI Z 84: Das Modell wendet die Kfz-Sonderregel bis Ende 2033 an, obwohl Anm 5 nur Klagen vor dem 1. Jänner 2031 erfasst; nicht Teil der Befunde.
* Die Mehrdeutigkeit der Schlüssel in § 32 (A7, B7) bleibt, bis das Werkzeug sie löst.

### Mutation

13 Module: 2 505 Mutanten, 2 375 gültig, 2 361 getötet, 14 überlebt, alle gleichwertig zum Original (Einzelheiten im Paketbericht).
Im ersten Lauf waren es 33; dafür sind Grenzfallbeispiele ergänzt.

## Gate

Volles Gate am 24. Dezember 2026 auf `9378a4b8a`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
