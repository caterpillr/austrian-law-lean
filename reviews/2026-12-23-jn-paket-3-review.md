# Review JN Paket 3 (§§ 59a bis 92a), Stand `5ad14faf..dbe4ba40`

Urteil: **nach kleinem Fix**. Keine Rechtsauskunft.

## Befunde

Zeilenangaben entfallen, Fundstelle ist Modul (`AustrianLawLean/JN/`) und Definition.

### Klasse 1: falsches Recht

1. **§ 60 Abs 1 und 4** (`p60/abs1/satz2`, `p60/abs4`), `StreitwertPruefung`, `amtswegigePruefung`: `wertunabhaengigZugewiesen` schließt die ganze Prüfung aus, auch für die Besetzung nach § 7a. Bei einer Handelssache ohne Rücksicht auf den Wert, mit Senatsantrag und übermäßig hoher Bewertung über 100 000 Euro, kommt `.ausgeschlossen`, und `bewertungBindend` liefert `.besteht`. Der Text nennt die Wertgrenze „für die Zuständigkeit des Gerichtshofes oder für die Besetzung des Gerichtes (§ 7a)“. RS0116856 (2Ob169/02w) betrifft nur die Abtretung an das Bezirksgericht. Richtig: die Angabe nur auf den Zuständigkeitszweig anwenden, mit Testfall (Senat in Betracht, Besetzungsgrenze `.ja`).
2. **§ 77 Abs 1** (`p77/abs1`), `Verlassenschaftsgerichtsstand`, `gerichtsstand77`: Bei Tod vor dem 17. August 2015 zählt nur `eingeantwortet`. Nach Überlassung an Zahlungs statt (keine Einantwortung, Verfahren beendet) kommt das Verlassenschaftsgericht. Der im Modulkopf zitierte RS0046596 (8Ob574/93) sagt: »besteht der Gerichtsstand des § 77 Abs 1 JN nicht mehr«. Richtig: dort `beendet` mitberücksichtigen oder eine eigene Eingabe führen.
3. **§ 84 Abs 1 Satz 2** (`p84/abs1/satz2`), `AusschliesslicherGerichtsstand`, `wahlNachLage`: `wahlNachLage [1,2] [3] = [1,2]`; die wegen der Grenzen zweifelhaften Gerichte fallen weg, sobald die Sache in zwei Sprengeln liegt, und ein Beispiel schreibt das fest. Satz 2 sagt „Gleiches gilt“, beide Gruppen stehen zur Wahl. Richtig: Vereinigung ohne Doppelte.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

4. **§ 76 Abs 2** (`p76/abs2/z1` bis `z3`), `Ehegerichtsstand`, `inlandsgerichtsbarkeit76`: liefert `.besteht` ohne Vorbehalt, etwa schon bei einem österreichischen Ehegatten. In Ehesachen geht die Verordnung Brüssel IIb vor und kann die österreichischen Gerichte ausschließen. Paket 1 führt dafür `vorrang` und `.nachVorrangigemRecht` (`InlaendischeGerichtsbarkeit.gerichtsbarkeit`). Der Hinweis steht nur unter den Annahmen und unter „Nicht modelliert“, nicht an der Funktion und nicht bei der Frage zur Scheidung. Richtig: Eingabe `vorrang` wie in Paket 1.
5. **§ 60 Abs 2** (`p60/abs2`), `wertLiegenschaft`: gibt den Steuerschätzwert immer als Wert aus. Nach RS0109017 (1Ob348/97a) und RS0046480 (2Ob591/51) gilt Abs 2 nur zur Überprüfung einer übermäßig hohen Bewertung; eine niedrigere Bewertung bindet. Der Kopf nennt die Sätze, die Funktion hat dafür keine Eingabe, und unter „Spannungen“ steht nichts zu Wortlaut gegen Rechtsprechung. Richtig: Eingabe zur Lage (Überprüfung nach Abs 1) und Spannung.
6. **§ 87 Abs 1** (`p87/abs1`), `Wahlgerichtsstand`, `gerichtsstandBetriebsstaette`: vergleicht nur mit dem Wohnsitzsprengel. Der Text sagt „ihres Wohnsitzes oder ihres gewöhnlichen Aufenthalts“; der gewöhnliche Aufenthalt fehlt, und ohne Wohnsitz lässt sich die Funktion nicht befragen. Richtig: zweite Eingabe, bei Abweichung der beiden Orte `offen`.
7. **§ 91 Abs 2** (`p91/abs2`), `reallastRueckstand`: einzige Voraussetzung ist `gegenBesitzer`; jede Klage gegen den Besitzer ergäbe den Lageort. Es fehlt „die aus einer Reallast rückständigen Leistungen“.
8. **§ 87 Abs 3** (`p87/abs3`), `gerichtsstandGut`: Eigentümer, Nutznießer oder Pächter und das „mit Wohn- oder Wirtschaftsgebäuden versehene Gut“ sind keine Eingaben.
9. **§ 83c Abs 3** (`p83c/abs3`), `gerichte83c`: Der Schlüssel steht an der Funktion, gerechnet wird nichts. Dass bei Sendungen aus dem Ausland jeder Ort des Einlangens, der Abgabe oder Verbreitung Begehungsort ist, steht nur im Feldkommentar; `begehungsorte` kommt fertig herein. Richtig: eigene Eingaben (Tatorte, Empfangsorte, vom Ausland abgesendet).
10. **§§ 83a Abs 3, 83b Abs 2**, `vereinbarungZulaessig`: nimmt jedes `Option Nat` und sagt bei `some` `.ausgeschlossen`. Mit dem Ergebnis von `bestandGerichtsstand` käme für Aufkündigungen das Gegenteil von RS0046668 (5Ob299/63: »eine Gerichtsstandvereinbarung zulässig«) heraus. `jnAusschliesslichOhneVereinbarung` klingt ebenso allgemein. Richtig: Parameter vom Typ `Kuratorsache` bzw. Ergebnis des § 83b.
11. **§ 77**, `gerichtsstand77`: Verfahren, die vor 2005 anhängig wurden, sind laut Kopf nicht modelliert, die Funktion antwortet trotzdem (Todestag 1995 wird nach der Fassung 2005 gerechnet). Richtig: keine Antwort bzw. `offen`, samt Grenzbeispiel.
12. **§ 68 Abs 3 Satz 2** (`p68/abs3/satz2`), `wohnsitz68`: entsandte Nichtsoldaten im Inland ergeben `none`. Satz 2 nennt diese Einschränkung nicht (anders als Satz 1). Als Lesart benennen und `offen` lassen, oder streichen.
13. **§ 83c Abs 2** (`p83c/abs2`), `streitgenossen83c`: `.offen` und `.nein` ergeben beide `none`. Der Doc-Kommentar sagt es, der Ergebnistyp verliert die Unterscheidung.

### Klasse 3: schwacher Satz oder Test

14. **§ 92a**, `jnSchadenOrtDesVerhaltens`: Der Satz zeigt nur, dass die Eingabeliste zurückkommt; die Funktion kennt keinen Erfolgsort. Den Unterschied Verhalten gegen Erfolg (RS0046720) kann er nicht zeigen.

### Klasse 4: Prosa

15. `AusschliesslicherGerichtsstand`, Befunde: „§ 83 Abs 1 ist nach dem Wortlaut ausschließlich“ trifft nicht zu; der Text sagt „gehören vor das Gericht“. Die Ausschließlichkeit stammt aus der Rechtsprechung (RS0020570, 1Ob558/77).
16. Modulköpfe und Paketbericht: §§ 80, 85, 86 sind als „nicht modelliert“ (dingliche Gerichtsstände) geführt; §§ 85 und 86 liefern im RIS keinen Text und stehen nicht in der geltenden Fassung, § 80 ist aufgehoben (BGBl. Nr. 20/1949). „Die §§ 88, 93 bis 103“ als nicht modelliert widerspricht `JN.Zustaendigkeit`, das § 88 Abs 1 rechnet.
17. **§ 75 Abs 2**, `gerichtsstand75`: Bei Vertretung durch ein Ärarorgan und zugleich Gemeindeverwaltung gewinnt still das Ärar. Der Text ordnet keinen Vorrang an; als Lesart nennen.
18. **§ 89**, `wechselGerichtsstand`: kein Hinweis, dass § 14 Abs 1 KSchG den Gerichtsstand nach §§ 88, 89 JN gegen Verbraucher beschränkt (`KSchG/Gerichtsstand`).
19. **§ 87a**: Die Feldnamen ‚Unternehmer‘ gelten erst für Klagen ab 2007; ältere Klagen (‚Kaufleute‘) werden ohne Weiche und ohne Hinweis an der Funktion beantwortet.
20. Rechtsprechung: RS0046569 ist zu weit wiedergegeben; RS0046225 steht ohne Einordnung; RS0112136 ist als Spannung zu RS0113165 dargestellt, obwohl RS0113165 ausdrücklich davon abgeht.
21. `Fragen/Gerichtsstand`: Die Antworten nennen nicht, dass Scheidung und Mietstreit zum Bezirksgericht gehen; die Scheidungsfrage hat keinen Vorbehalt für Auslandsbezug.

## Zusatzfragen

### 1. Übergangsrecht

Art. XXXII Z 8 BGBl. I Nr. 140/1997 (NOR12160346, gelesen) nennt §§ 7a, 27a, 28, 29, 32, 42 bis 44, 49 Abs 1, 51, 52, 56 und 104 JN. Keine Bestimmung dieses Pakets ist darunter. `JN/Geltung` des Fixzweigs wird also nicht gebraucht, und Paket 3 enthält keine zweite Weiche dazu. Die Verweise in §§ 76a und 83c auf §§ 49 und 51 nimmt das Paket als Eingaben.

| Bestimmung | Ereignis, Stichtag | Grenztage | gerechnet | Beurteilung |
|---|---|---|---|---|
| § 59a | Klage nach dem 31.12.2020 | 31.12.2020 / 1.1.2021 | `streitwert59a` | stimmt mit Paketangabe; BGBl. I 148/2020 nicht selbst nachgelesen |
| § 60 Abs 3 Satz 2 | Klage oder Antrag nach dem 30.6.2009 | 30.6. / 1.7.2009 | `kostenschwelle` | bestätigt (BGBl. I 52/2009 Art 16 Abs 5) |
| § 60 Abs 3 Satz 2 | Klage oder Antrag nach dem 31.12.2001 | 31.12.2001 / 1.1.2002 | `kostenschwelle` | bestätigt (BGBl. I 98/2001 Z 13) |
| § 60 Abs 3 Satz 2 | 1.5.1983 | 30.4. / 1.5.1983 | `kostenschwelle`, davor `offen` | Fassungsbeginn |
| §§ 61 bis 64 | ohne Datum | – | – | ältere Fassungen nicht gelesen |
| § 68 | 1.4.2009 | 31.3. / 1.4.2009 | `wohnsitz68` | BGBl. I 30/2009 nicht selbst nachgelesen |
| §§ 75, 76, 76a | 2007 bzw. 2010 | – | keine Weiche | für die modellierten Fälle ohne Unterschied, soweit der Bericht die Vorfassungen wiedergibt (nicht nachgelesen) |
| § 77 | Todestag ab 17.8.2015 | 16.8. / 17.8.2015 | `gerichtsstand77` | bestätigt (BGBl. I 87/2015 Art 16); Befunde 2, 11 |
| § 87a | Klage nach Inkrafttreten HaRÄG | – | keine Weiche | bestätigt (BGBl. I 120/2005); Befund 19 |

### 2. §§ 59a, 60

Prüfung nur beim Gerichtshof, bei ‚übermäßig hoch‘ und wahrscheinlich verfehlter Wertgrenze: richtig abgebildet bis auf Befund 1. Bindung nach Abs 4 folgt daraus (mit demselben Fehler). Kostenfolge Abs 3: beide Sätze und die Beträge stimmen. Abs 2: Befund 5. § 60 selbst regelt keine Einrede und keinen Zeitpunkt für sie; das Modul behauptet auch keine. Der Beschluss ‚von amtswegen‘ hängt an keinem Antrag.

### 3. §§ 61 bis 64

Rechtsfolgen stimmen (Ersatz, keine gesonderte Ausfertigung, Ergänzungsrichter, Nachrücken in beiden Richtungen, Votum, Unbeachtlichkeit). Zeitgrenze im Text ist „noch vor Schluss der Verhandlung zur Hauptsache“ für den Ersatz; die Frist für die Einrede selbst (§§ 240, 441 ZPO) ist offen ausgewiesen. Bindung über § 64 hinaus regeln diese Paragraphen nicht. Zum Verhältnis zu § 37 ASGG und § 261 ZPO sagt das Modul nichts und behauptet nichts Widersprechendes.

### 4. §§ 67 bis 75

§ 67: Reihenfolge und »weder im Inland noch im Ausland« (RS0046514, 6Ob23/66) richtig; Satz 2 nur besonderer Gerichtsstand (RS0046515). §§ 65, 66 liegen in `JN.Zustaendigkeit`. § 71: beide Stufen richtig, RS0046532 (5Ob43/75) trägt die Ausnahme. § 74 richtig. § 75: Festsetzung, § 74, Sitz, im Zweifel Verwaltung richtig; Befund 17. § 68 Befund 12; § 69 richtig, Behörde als Eingabe.

### 5. §§ 76, 76a

Reihenfolge in § 76 Abs 1 richtig, mehrere letzte Aufenthalte nach RS0046586 (6Ob94/72). Abs 2 Z 1 bis 3 und Abs 3: und/oder richtig. Brüssel IIb: nicht ausreichend klar (Befund 4). § 76a: Verbund und Grenze ‚Schluss der Verhandlung‘ samt Gleichtag (RS0111895, 2Ob86/99g) richtig.

### 6. §§ 77, 78

Vor und nach Beendigung richtig, Erbteilung immer beim Verlassenschaftsgericht. Vorfassung: Befunde 2 und 11. § 78 richtig.

### 7. §§ 79 bis 84

§ 79 beide Absätze richtig. § 83 Abs 1 und 2 rechnen richtig (Parteien des Bestandvertrags nach RS0046661, 5Ob114/60); Vereinbarung: Befund 10, Befund 15. Gegenüber § 49 Abs 2 Z 5 kein Widerspruch, Einordnung ist Eingabe. §§ 83a, 83b richtig. § 83c Abs 1 Reihenfolge richtig; eine Hauptniederlassung im Ausland neben inländischer Zweigniederlassung lässt sich nicht ausdrücken (`hauptniederlassung : Nat`); Befunde 9, 13. § 84 Befund 3; Abs 2 richtig. § 104 Abs 4 schließt für §§ 81, 83, 83b die Begründung der inländischen Gerichtsbarkeit durch Vereinbarung aus; das betrifft eine andere Frage als § 83b Abs 2.

### 8. §§ 86a bis 92a

§ 86a richtig. § 87 Befunde 6, 8. § 87a: Voraussetzungen beider Sätze vollständig; Frist über `fristBis`, im Verschiebungsfenster `offen`, entspricht der Fristenregel für eine Handlung; Postlauf ist nicht erwähnt. § 88 steht für Abs 1 in `JN.Zustaendigkeit`; Abs 2 (Faktura) ist dort als nicht modelliert geführt, obwohl er eine Regel mit Ausnahmen ist (gehört zu Paket 1, nicht zu diesem). §§ 89, 90 richtig. § 91 Abs 1 und 3 richtig, Abs 2 Befund 7; Abs 3 gegen § 83 im Kopf erklärt. § 92 richtig. § 92a: vier Schadensfälle, Ort des Verhaltens (RS0046720, 7Ob541/92), reine Vermögensschäden nein (RS0046729, 9Ob711/91): richtig.

### 9. Fragen, Satz für Satz

* Scheidung: ‚In Sprengel 1‘ richtig (§ 76 Abs 1 Satz 1). ‚Wärt ihr beide weggezogen … beklagte Seite‘ richtig, solange diese einen gewöhnlichen Aufenthalt im Inland hat (sonst klagende Seite, dann Innere Stadt Wien). ‚Ausschließlich‘ richtig. ‚Einvernehmliche Scheidung nicht durch Klage‘ richtig. Es fehlen Bezirksgericht und Auslandsvorbehalt (Befunde 4, 21).
* Unfall: richtig. Gefragt ist ein Radfahrer; § 20 EKHG und die Klage gegen den Kfz-Versicherer betreffen ihn nicht, der allgemeine Vorbehalt genügt.
* Vermieter: richtig und vorsichtig. ‚Ausschließlich‘ wird in der Antwort nicht behauptet. Bezirksgericht fehlt.

### 10. Nicht modelliert und ungelesene Treffer

§§ 80, 85, 86: Befund 16. § 81 steht mit Abs 1 in `JN.Zustaendigkeit`; Abs 2 (Grunddienstbarkeit, Reallast) wird nirgends gerechnet, was der Kopf mit ‚nur § 81 Abs 1‘ offenlegt. § 82 und § 92: Der Verweis ‚§ 49 Z 4‘ ist im RIS selbst berichtigt, die Begründung trägt. Die 7 ungelesenen Treffer zu § 60 und die 17 älteren zu § 76 habe ich am Rechtssatztext durchgesehen (Volltexte der Entscheidungen nicht): keiner ändert ein Ergebnis. Bei § 76 betreffen sie überholtes Recht der inländischen Gerichtsbarkeit und der Anerkennung.

### 11. Ergebnistypen

Siehe Befunde 1, 4, 7, 8, 11, 13. Kein Umkehrschluss ohne ‚nur‘ mit `false` gefunden; `nichtGeregelt` wird durchgehend verwendet. Keine toten Parameter. `gerichtsstandBetriebsstaette` nimmt den sachlichen Bezug als `Bool`, `gerichtsstandNiederlassung` die vergleichbare Frage als `Wertung`. Fristen vor 2000 laufen in `fristBis` über den Kalender 1980; kein Beispiel dazu in diesem Paket.

### 12. Schlüssel

Alle geprüft. Nicht gerechnet: `p83c/abs3` (Befund 9). `p74/abs1`, `p74/abs2`, `p78/abs1` geben die Eingabe zurück, was dem Verweischarakter entspricht. Die übrigen werden an der Stelle gerechnet.

### 13. Rechtsprechung

Geprüft am Rechtssatztext (nicht an den Volltexten der Entscheidungen).

| Rechtssatz | Einordnung |
|---|---|
| RS0143740; RS0046484, 0046518, 0045918, 0116856, 0046575, 0046521 | passt (0116856: trägt nur die Zuständigkeit, siehe Befund 1) |
| RS0046509, 0053191, 0046526, 0109017, 0046480 | passt (Folge für die Funktion: Befund 5) |
| RS0046569 | nicht ganz: betrifft eine für hoheitliche Aufgaben eines fremden Staates verwendete Liegenschaft, nicht jedes ‚Vermögen‘ |
| RS0046514, 0046515, 0046532, 0046538, 0046570, 0046555, 0046566 | passt |
| RS0046577, 0046583, 0046586, 0113165, 0113166, 0119390 | passt |
| RS0112136 | Inhalt richtig, aber durch RS0113165 aufgegeben, keine offene Spannung |
| RS0046499, 0044093, 0111895 | passt |
| RS0046225 | ohne Einordnung (sagt: § 76a ist keine Regel der internationalen Zuständigkeit) |
| RS0124839 | passt |
| RS0046596 | Satz passt, Code widerspricht (Befund 2) |
| RS0130006, 0129347, 0046578, 0046597 | passt |
| RS0046661, 0020570, 0046440, 0115225, 0064467, 0118828, 0119808 | passt |
| RS0046668 | passt, aber `vereinbarungZulaessig` (Befund 10) |
| RS0119168, 0046726, 0046750, 0116205, 0116153, 0046694 | passt |
| RS0046622, 0046626, 0127013, 0046931, 0046665, 0132186, 0133212, 0118232 | passt |
| RS0046720, 0046729, 0046733, 0046724, 0118437, 0119764 | passt |

### 14. Widersprüche, Schnittstelle, veröffentlichte Ergebnisse

* Widersprüche: `InlaendischeGerichtsbarkeit` (Vorrang, Befund 4), `Zustaendigkeit` (§ 88, Befund 16), `KSchG/Gerichtsstand` (Befund 18). Zu ZPO § 549, EheG, AußStrG, EKHG, UWG keinen gefunden.
* Anschluss an Paket 2 (im Fixzweig noch nicht verdrahtet): `Lage83c.streitNachParagraph51` aus `Handelssachen.erfuellt` für `.z8b`, `.z9`, `.z10Wettbewerb`, `.z10UrhGKSchGZinsRAeG`; `andereVorschrift` aus `Handelssachen.vorParagraph53` (§ 53, Handelsgericht Wien); `Pruefungslage.wertunabhaengigZugewiesen` aus `Handelssachen.wertunabhaengig`, erst nach Befund 1.
* Geänderte veröffentlichte Ergebnisse gegen den Ausgangsstand: keine; der Diff enthält nur neue Module, Einträge in Modulliste und Stand sowie den Bericht.

### 15. Werkzeuge und Tests

Siehe unten. Fehlende Grenztests: § 60 (wertunabhängig mit Senat, Befund 1), § 77 (Todestag vor 2005, Überlassung an Zahlungs statt). Stichtage zu §§ 59a, 60 Abs 3, 68, 76a, 77 und die Frist des § 87a sind beidseitig belegt.

## Werkzeuge

* stellen `--streng`: 58/58 Absätze, 92/92 Sätze, 0 Fehler, 0 Warnungen.
* hinweise: 0 Fehler, 0 Hinweise.
* zitate_gate: keine Zeile zu den neuen JN-Modulen (Gesamtbestand 1533 bei erlaubten 1581).
* kernlogik: kein harter Verstoß; die angezeigten Warnungen betreffen andere Module.
* doppelte Sätze, Namen in Spannungstexten: keine Ausgabe.
* mutiere: nicht wiederholt. Laut Paketbericht 228 gültige, 218 getötet, 10 überlebt; die nachträglichen Testfälle wurden nicht erneut mutiert.

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| § 59a | in Ordnung |
| § 60 | Befunde 1, 5 |
| §§ 61 bis 64 | in Ordnung |
| § 67 | in Ordnung |
| § 68 | Befund 12 |
| §§ 69, 71, 74 | in Ordnung |
| § 75 | Befund 17 |
| § 76 | Befund 4 |
| § 76a | in Ordnung |
| § 77 | Befunde 2, 11 |
| §§ 78, 79, 82 | in Ordnung |
| § 83 | Befund 15 |
| §§ 83a, 83b | Befund 10 |
| § 83c | Befunde 9, 13 |
| § 84 | Befund 3 |
| § 86a | in Ordnung |
| § 87 | Befunde 6, 8 |
| § 87a | Befund 19 |
| § 89 | Befund 18 |
| §§ 90, 92 | in Ordnung |
| § 91 | Befund 7 |
| § 92a | Befund 14 |

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, kein Lean-Lauf, keine Mutation, kein Gate; die Ergebnisse zu den Befunden sind aus dem Code von Hand nachgerechnet. Volltexte der Entscheidungen nicht gelesen. BGBl. I 148/2020 und 30/2009 sowie die Vorfassungen der §§ 75, 76, 76a nicht nachgelesen. VwGH und VfGH nicht abgefragt.

RIS-Schreibfehler: §§ 82 und 92 ‚§. 49, Z 4‘ statt § 49 Abs 2 Z 4 (im RIS angemerkt).

## Zusammenfassung

Klasse 1: 3. Klasse 2: 10. Klasse 3: 1. Klasse 4: 7.

1. K1 § 60: wertunabhängige Zuweisung sperrt auch die Besetzungsprüfung.
2. K1 § 77: alte Fassung nach Überlassung an Zahlungs statt gegen RS0046596.
3. K1 § 84: zweifelhafte Gerichte fallen neben Mehrfachlage weg.
4. K2 § 76 Abs 2: kein Vorrang für Brüssel IIb.
5. K2 § 60 Abs 2: Steuerschätzwert auch bei niedrigerer Bewertung.
6. K2 § 87 Abs 1: gewöhnlicher Aufenthalt fehlt.
7. K2 § 91 Abs 2: Reallastrückstand keine Voraussetzung.
8. K2 § 87 Abs 3: Stellung und Gebäude fehlen.
9. K2 § 83c Abs 3: nicht gerechnet.
10. K2 §§ 83a, 83b: `vereinbarungZulaessig` nimmt jedes Gericht.
11. K2 § 77: Antwort für nicht modellierte Altverfahren.
12. K2 § 68 Abs 3: Inlandseinschränkung ohne Text.
13. K2 § 83c Abs 2: `offen` wird zu `none`.
14. K3 § 92a: Satz zeigt den Unterschied nicht.
15. K4 § 83: ‚nach dem Wortlaut ausschließlich‘.
16. K4 §§ 80, 85, 86, 88: Angaben zu ‚nicht modelliert‘ falsch.
17. K4 § 75 Abs 2: stiller Vorrang des Ärars.
18. K4 § 89: Hinweis auf § 14 KSchG fehlt.
19. K4 § 87a: ältere Klagen ohne Hinweis an der Funktion.
20. K4 Rechtsprechung: drei Einordnungen nachziehen.
21. K4 Fragen: Bezirksgericht und Auslandsvorbehalt fehlen.

Urteil: **nach kleinem Fix**.

## Erledigung

Stand 23. Dezember 2026, nach dem Merge der Pakete 1 und 2. Alle 21 Befunde am Normtext bzw. Rechtssatztext geprüft; alle tragen.

| Befund | Erledigung |
|---|---|
| 1 | `wertunabhaengigZugewiesen` wirkt nur auf die Zuständigkeitsgrenze; Testfall mit Senat und Besetzungsgrenze. RS0116856 mit dieser Reichweite beschrieben. |
| 2 | § 77: Eingabe `ueberlassenAnZahlungsStatt` (RS0046596), Satz `jnUeberlassungBeendet`. |
| 3 | `wahlNachLage` vereinigt beide Gruppen ohne Doppelte; Beispiel berichtigt. |
| 4 | `inlandsgerichtsbarkeit76` nimmt `vorrang` und liefert `Gerichtsbarkeit` wie `InlaendischeGerichtsbarkeit` (statt `nichtGeregelt` nun `nichtNachDiesemAbsatz`); Satz `jnEheVorrangigesRecht`. |
| 5 | `wertLiegenschaft` nimmt `ueberpruefungNachAbs1`; Spannung ‚Einschränkung‘ zu RS0109017. |
| 6 | `gerichtsstandBetriebsstaette` mit Wohnsitz und Aufenthalt, Ergebnis `Ort87`. `offen` dort, wo die beiden Orte verschieden ausgehen, und wenn keiner angegeben ist; liegt die Betriebsstätte außerhalb beider, bleibt es bei ‚dort‘. |
| 7 | `reallastRueckstand` verlangt die rückständige Reallastleistung. |
| 8 | `gerichtsstandGut` mit Gebäuden und Stellung als Eigentümer, Nutznießer oder Pächter. |
| 9 | `begehungsorte83c` rechnet Abs 3 aus Tatorten, Empfangsorten und Absendung aus dem Ausland. |
| 10 | `vereinbarungZulaessig` nimmt `Unabdingbar` (Kuratorsache oder Vereinigungsstreit). |
| 11 | § 77 antwortet `offen`, wenn das Verfahren nicht nach dem 31. Dezember 2004 erstmals anhängig wurde oder früher hätte eingeleitet werden können (Art. XXXII § 3 Abs 2 BGBl. I Nr. 112/2003, `NOR40047042`, in `stand/` eingetragen); Grenztage in `jnAltverfahrenOffen`. Ergebnis `Gericht77`. |
| 12 | `wohnsitz68` liefert `Wohnsitz68`; Entsandte im Inland und Klagen vor dem 1. April 2009 `offen`, Lesart benannt. |
| 13 | `streitgenossen83c` liefert `vor`, `nicht` oder `offen`. |
| 14 | Satz ersetzt durch `jnSchadenNurAusDenGenanntenArten`; er behauptet nichts mehr zum Erfolgsort. |
| 15 bis 19 | Text berichtigt; zu § 75 Abs 2 die Lesart mit Satz `jnAerarVorGemeinde`. |
| 20 | RS0046569 enger, RS0046225 eingeordnet, RS0112136 als aufgegeben statt als Spannung. |
| 21 | Antworten nennen das Bezirksgericht, bei der Scheidung den Auslandsvorbehalt; die Sätze decken beides. |

Anschluss an Paket 2: `jnHandelssacheOhneRuecksichtAufDenWert`, `jnWettbewerbsstreitBeimUnternehmen`, `jnSchutzrechtGehtParagraph83cVor`.
`Lage83c.streitNachParagraph51` bleibt Eingabe, weil `Handelssachen.erfuellt` auch für Ziffern wahr ist, die § 83c nicht nennt.

Geänderte veröffentlichte Ergebnisse: keine (die Module sind neu), daher keine Zeile in CORRECTIONS.md.

Mutation der geänderten und neuen Definitionen: 98 Mutanten, 82 gültig, 79 getötet, 3 überlebt, 16 ungültig. Die Überlebenden sind
gleichwertig (Sitznummer in `vereinbarungZulaessig` wirkt nicht; `gerichtsstandAerarOderLand` und `gerichtsstandGemeinde` liefern
für denselben Sitz dasselbe). Von Hand für `wahlNachLage`, `schadensGerichtsstaende` und den Vorrang in `gerichtsstand75`: alle
getötet.

Offen: Die Fassung des § 77 vor 2005 (`NOR12020859`) ist nicht modelliert. Kein Gate und kein Vollbau.
