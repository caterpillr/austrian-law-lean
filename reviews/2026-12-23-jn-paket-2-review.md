# Review JN Paket 2 (§§ 29 bis 59), Commit 81f6a268

Urteil: **nicht reif**. Klasse 1: 9, Klasse 2: 11, Klasse 3: 0, Klasse 4: 4. Die meisten Korrekturen sind klein, das Übergangsrecht und mehrere Verknüpfungen zwischen Absätzen müssen aber neu gerechnet werden.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 42, Übergang, `p42/abs1/satz1`, `p42/abs2`, `JN/Zustaendigkeitspruefung.lean:167,176`.** Die alte und die neue Fassung werden nach dem Tag der Lage gewählt. Art. XXXII Z 8 BGBl. I Nr. 140/1997 (`NOR12160346`) wendet die §§ 7a, 27a, 28, 29, 32, 42 bis 44, 49, 51, 52, 56 und 104 aber auf Verfahren an, in denen die Klage „nach dem 31. Dezember 1997“ angebracht wird. Bei einer Klage von 1997 und einer Lage von 2026 liefert das Modell die Heilungsausnahme und die Immunitätsschranke, richtig ist die alte Fassung. Richtig: Klagetag als Eingabe; `jn42_stichtag` neu.
2. **§ 55 Abs 4 alt, `JN/Streitwert.lean:136`.** ‚Davor gab es die Regel nicht‘ ist falsch. `NOR12020834` (Fassung bis 2001) enthält die Untergrenze mit „60 000 S“. Für Klagen vor 2002 gibt `verbandsklageUntergrenze` den niedrigen Betrag zurück, die Sätze `jn55_teilforderung` und `jn56_stichtage` halten das fest. Richtig: 60 000 S rechnen oder `none`; Dateikopf berichtigen.
3. **§ 37 Abs 3 und 4, `p37/abs3`, `JN/Rechtshilfe.lean:149`.** `abzulehnen true none = true`, obwohl das unzuständige Gericht nach Abs 4 weiterzuleiten hat, wenn es das zuständige bestimmen kann (`weiterzuleiten true true = true`). Zwei Antworten auf dieselbe Frage. Richtig: Bestimmbarkeit in `abzulehnen` einbeziehen.
4. **§ 36 Abs 1 und 3, `p36/abs1/satz1`, `JN/Rechtshilfe.lean:104`.** `zuUebertragen .nein .nein .ja = .ja` gilt auch für Beweisaufnahmen. Abs 3 erlaubt das Ersuchen „nur dann“ bei unübersteiglichen Hindernissen oder unverhältnismäßigen Kosten; bloße Erleichterung oder Kostenvermeidung genügt nicht. Richtig: Eingabe ‚Beweisaufnahme‘ und Vorrang des Abs 3.
5. **§ 34 Abs 2, `p34/abs2`, `JN/Sprengel.lean:94`.** `uebertragungsbefugt .vorsitzender .nein .ja = .ja`: Irgendeine ‚andere Anordnung‘ macht noch nicht den Vorsitzenden befugt, sie kann auch etwas anderes anordnen. Der Satz `jn34_uebertragung_durch_senat` hält das fest. Richtig: `offen`, oder die Eingabe ‚Anordnung zugunsten des Vorsitzenden‘.
6. **§ 53 gegen § 51 Abs 2 Z 9, `p53/t1/satz1`, `JN/Handelssachen.lean:154`.** `handelsgericht (.z9 false)` gibt für eine Marken- oder Patentverletzung das örtliche Handelsgericht oder den Handelssenat zurück, `schutzrechtsgericht` ausschließlich das Handelsgericht Wien. Richtig: § 53 in `handelsgericht` vorgehen lassen.
7. **§ 55 Abs 2, `p55/abs2`, `JN/Streitwert.lean:112`.** Bei `solidarisch` bleibt nur das erste Listenelement: `werte … true [900000, 100000] = [900000]`. Ein zweiter, anderer Anspruch verschwindet; bei [500, 900] hängt der Wert von der Reihenfolge ab. Richtig: nur den gleichen Anspruch einmal zählen (Eingabe je Anspruch oder Liste verschiedener Ansprüche).
8. **Frage `falsches_gericht`, `Fragen/Zivilprozess.lean:98`.** ‚weist es die Klage zurück, und du kannst beim richtigen Gericht neu klagen‘ übergeht § 230a ZPO: Ohne Gelegenheit zum Überweisungsantrag kann man binnen der Notfrist von vierzehn Tagen ab Zustellung die Überweisung beantragen, die Klage bleibt dann gerichtsanhängig (modelliert in `ZPO/Klage226.lean`). Wer nur neu klagt, kann eine Frist oder die Verjährungsunterbrechung verlieren. Richtig: diesen Weg samt Frist zuerst nennen. Außerdem gilt das zum Stadium Gesagte auch nach Beantwortungsauftrag und Zahlungsbefehl, nicht nur bei angesetzter Verhandlung.
9. **Fehlerseite `site/fehler/jn-31a-abs-3-verweis-261-abs-6-zpo.md`, ‚Was ungereimt ist‘.** Die Seite gibt Satz 6 als ‚die neue Verhandlung gilt als ordnungsgemäß‘ und Satz 7 als ‚in ihr sind die Einreden zu erledigen‘ wieder. Beides ist falsch. Satz 6 sagt, wie die neue Verhandlung durchzuführen und einzuleiten ist (Protokoll, Prozessakten, § 138). Satz 7 beschränkt die Einrede der Unzuständigkeit auf die Zeit vor der Einlassung und auf Gründe ohne Widerspruch zum früheren Vorbringen. Richtig: so wiedergeben.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp, fehlende Voraussetzung)

10. **§ 29, Übergang, `JN/Zustaendigkeitsdauer.lean:92`.** Nach derselben Übergangsbestimmung entscheidet allein der Klagetag. Für vor 1998 angebrachte Klagen gilt die alte Fassung. Das Modell gibt `offen`, wo `endet` feststeht (dritter Fall in `jn29_gerichtsbarkeit_vor_und_nach_1998`). Richtig: nur nach `anhaengigSeit` verzweigen; ‚nicht gelesen‘ streichen.
11. **§ 43 Abs 3, `p43/abs3/*`, `JN/Zustaendigkeitspruefung.lean:234`.** `ausspruch43` erklärt auf rechtzeitige Einrede für unzuständig, auch wenn sie nur auf ein anderes Bezirksgericht oder einen anderen Gerichtshof zielt. `sachlicheEinredeAusgeschlossen` ist nicht angebunden. Außerdem rechnet `ausspruch43` ohne Datum; die Fassung vor 1998 (`NOR12020821`) lautet anders. Richtig: Abs 3 einbeziehen, den Stichtag führen oder als nicht gerechnet nennen.
12. **§ 47 Abs 1, `JN/Zustaendigkeitsstreit.lean:25,109`.** RS0046374 verlangt beim verneinenden Streit zusätzlich, »dass die Möglichkeit einer Zuständigkeit eines weiteren Gerichtes ausgeschlossen wäre«. `streitLage` kennt die Bedingung nicht, und der Kopf gibt den Rechtssatz nur als ‚ebenso bei mehrfacher Bejahung‘ wieder (OGH 1Nd445/49). Richtig: Eingabe ergänzen, Kopf berichtigen.
13. **§ 47 Abs 3, `p47/abs3`, `JN/Zustaendigkeitsstreit.lean:126`.** Der Satz ordnet an, dass die Entscheidung „durch ein Rechtsmittel nicht angefochten werden kann“. Das ist eine Rechtsfolge; die Begründung in `@nicht-modelliert` spricht nur von der Mitteilung. Richtig: Unanfechtbarkeit modellieren.
14. **§ 56 Abs 2 und § 59, `p56/abs2/satz1`, `JN/Streitwert.lean:153`.** Die Voraussetzung ‚vermögensrechtlicher Streitgegenstand‘ fehlt. Auch ein nicht vermögensrechtlicher Anspruch erhält ohne Bewertung 5 000 Euro. Richtig: Eingabe ergänzen, sonst `none`.
15. **§ 37 Abs 6 vor dem 25. Mai 2018, `JN/Rechtshilfe.lean:178`.** `streitgericht` gibt `none`, obwohl der im Kopf zitierte RS0046197 (OGH 6Nd163/64) das gemeinsam übergeordnete Gericht analog § 47 Abs 1 berief. Richtig: auch vor 2018 dieses Gericht liefern.
16. **§§ 31 und 31a, „ein anderes … Gericht“, `JN/Delegation.lean:156,238`.** `delegation31`, `abs1` und `abs2` lassen Ziel gleich Ursprung zu, das Muster hat `neu = ursprung` und sagt nicht, ob es ein zweites Gericht ist. Bei § 30 gibt es dafür `andererSitz`. Richtig: dieselbe Eingabe.
17. **§ 44 Abs 3, `p44/abs3`, `JN/Unzustaendigkeit.lean:94`.** Die Voraussetzung ‚nötig zur Wahrung öffentlicher Interessen oder zur Sicherung‘ fehlt; bei § 47 Abs 4 ist sie geführt. Richtig: Eingabe ergänzen.
18. **§ 46, `JN/Unzustaendigkeit.lean:144`.** Nicht geregelte Fälle vor Rechtskraft geben `some false`, obwohl der Kopf der Funktion `none` für ‚nicht geregelt‘ verspricht (Umkehrschluss). Bei `.handelssache` bindet Abs 3 jedes `.anderesGericht`; der Text spricht nur vom Wechsel zwischen Handels- und allgemeiner Gerichtsbarkeit. Richtig: `none` beziehungsweise das Zielgericht unterscheiden.
19. **§ 58 Abs 1, immerwährender Unterhalt oder Rente, `JN/Streitwert.lean:181`.** Das Modell gibt `none`. „bei immerwährender Dauer das Zwanzigfache“ gilt ohne Einschränkung, der ‚sofern‘-Satz hängt an der unbestimmten oder lebenslangen Dauer. Richtig: das Zwanzigfache.
20. **§ 57, `p57/t1`, `JN/Streitwert.lean:163`.** Reine Sicherstellung ohne Pfandgegenstand ist nicht eingebbar, weil `pfandwert` Pflicht ist. Richtig: `Option Nat`, ohne Pfand die Forderung.

### Klasse 3

Keine eigenständigen. Die Sätze, die die Befunde 2, 5 und 10 festschreiben, sind dort genannt.

### Klasse 4 (Prosa)

21. **§ 29, Spannung, `JN/Zustaendigkeitsdauer.lean:29`.** RS0007405 betrifft Schutzmaßnahmen für Minderjährige. Die Spannung sagt allgemein ‚nach einem Staatsvertrag‘; RS0119204 sagt für den Regelfall ausdrücklich das Gegenteil, auch für staatsvertragliche Grundlagen. Richtig: auf Schutzmaßnahmen einengen.
22. **`@key`, `JN/Rechtshilfe.lean:128,211`.** `p37/abs1` (Pflicht zur Rechtshilfe) hängt an `adressat`, `p39/abs1/satz1` und `satz2` an `abweichungGestattet`; keine der beiden rechnet diese Sätze. Satz 2 rechnet `vonAmtsWegenZuTreffen` ohne Schlüssel.
23. **Frage `zeugen_weit_weg`, `Fragen/Zivilprozess.lean:119`.** ‚Widerspricht die Gegenseite, kann nur …‘ klingt, als brauche es den Weg nach § 31 nur bei Widerspruch. Er steht immer offen, wenn keine Einigung nach § 31a vorliegt, braucht einen Antrag einer Partei und Zweckmäßigkeit.
24. **Paketbericht und Fehlerseite.** (a) Das Übergangsrecht WGN 1997 ist jetzt gelesen (oben). (b) § 261 Abs 6 ZPO hat sieben Sätze seit 1. Jänner 2003: ZVN 2002, BGBl. I Nr. 76/2002 (`NOR40030241`), anzuwenden auf Klagen nach dem 31. Dezember 2002 (Art. XI Abs 2). Das gehört auf die Fehlerseite statt ‚nicht geprüft‘.

## Zusatzfragen

1. **Übergangsrecht.** WGN 1997: Ereignis Anbringen der Klage, Stichtag ‚nach dem 31. Dezember 1997‘; betrifft Ergebnisse (Befunde 1, 10, 11). § 55 Abs 4 (BGBl. I Nr. 128/2004, Art. XVI Abs 2): Einlangen der Klage nach dem 31. Dezember 2004, richtig gerechnet. § 56 (Art. 16 Abs 5): nach dem 30. Juni 2009, richtig. § 53: nach dem 31. Dezember 2013, richtig, Grenztage belegt. §§ 51, 52 (BGBl. I Nr. 35/2012, Art. 9 Abs 1): Anbringen der Klage, ab 2013 richtig. § 51 (BGBl. I Nr. 120/2005): Klagen nach Inkrafttreten, richtig. § 37 Abs 6, § 37a: Ersuchen nach dem 24. Mai 2018, richtig. § 39 Abs 3: Fassungsgrenze nach dem Ersuchen; eine eigene Übergangsbestimmung zu BGBl. I Nr. 50/2025 habe ich nicht geprüft. § 39a rechnet nur die geltende Fassung ohne Datum. § 44 vor 1998 (`NOR12020822`): Ergebnisse gleich.
2. **§ 29.** Fortdauer, Rechtmäßigkeit und Satz 2 (Immunität, Entzug aus den ordentlichen Gerichten) richtig; Wegfall der sonstigen inländischen Gerichtsbarkeit bleibt nach RS0119204 ohne Folge. Rechtsweg gegen Zuständigkeit ist im Kopf genannt (RS0046060). Befunde 10, 21.
3. **§§ 30 bis 31a.** Entscheider, Antrag, Aufschub, Äußerungen, ‚spätestens zu Beginn‘ (vorher und bei Beginn ja, danach nein) und Zweckmäßigkeit als Wertung richtig. Befund 16. Satzzählung am RIS nachgezählt: 1991 und bis 31. Dezember 2002 neun Sätze (sechster bis achter: Streitanhängigkeit, keine neue erste Tagsatzung, neue Verhandlung), seit 2003 sieben. Die Lesart (nur heutiger Satz 6 sicher, 5 und 7 offen) ist vertretbar. Fehlerseite: Kern richtig, Folge falsch beschrieben (Befund 9). Unter `site/fehler` gibt es keine zweite Seite dazu; Issues habe ich nicht durchsucht.
4. **§§ 32 bis 40.** § 33 (drei Gründe, Verständigung) und § 40 richtig; § 38 und § 39 Abs 2 richtig. Befunde 3, 4, 5, 15. EU-Verordnungen und Staatsverträge: `nachStaatsvertrag` ist klar; `none` in `genehmigungZuErteilen` bedeutet zugleich ‚Verordnung gilt‘ und ‚Voraussetzung fehlt‘, der Doc-Text sagt ‚hier nicht zu entscheiden‘, was noch trägt.
5. **§§ 40a bis 43.** Verfahrenswahl, § 41 Abs 2 und 3, § 42 Abs 3 und 4 sowie § 43 Abs 1 Z 1 und 2 richtig; Befunde 1, 11. §§ 230 Abs 3 ZPO und 42 JN behandeln die Heilung nach § 104 gleich; §§ 260, 261 ZPO habe ich nur an den Überweisungsfunktionen verglichen, § 240 ZPO nicht.
6. **§§ 44 bis 47.** § 44 Abs 1 richtig. § 45: Der Satzbau erlaubt zwei Lesarten; die gewählte (Verneinung unanfechtbar bei Sitz in derselben Gemeinde) passt zum Zweck, RS0046318 deckt nur die Bejahung. §§ 46, 47: Befunde 12, 13, 17, 18. Die Rechtskraft beider Beschlüsse ist richtig verlangt.
7. **§§ 51 bis 53.** Jede Ziffer mit ihrer Ausnahme richtig; 15 000,00 Euro Bezirksgericht, 15 000,01 Euro Handelsgericht; Z 1 einseitig auf Beklagtenseite, Z 4 ohne Unternehmensbezug (RS0133066); ohne selbständiges Handelsgericht Handelssenat. Befund 6.
8. **§§ 54 bis 59.** Nachgerechnet in Cent: 7 000 und 9 000 Euro zusammen 16 000; 300 Euro jährlich ergeben 6 000, 3 000, 900; befristet 9 000 gekappt auf 6 000; Pfand 8 000 gegen Forderung 10 000 ergibt 8 000. § 54 liegt nicht im Paket. Befristeter Unterhalt über dem Dreifachen: Der Wortlaut gibt die Antwort (Gesamtbetrag, höchstens das Zwanzigfache); RS0046544 sagt »immer mit dem Dreifachen«. `offen` als Spannung ist vertretbar. § 59 mit § 60: nur angekündigt, richtig. Befunde 2, 7, 14, 19, 20.
9. **`@nicht-modelliert`.** § 31 Abs 3 Satz 2, § 36 Abs 2, § 37a Satz 2, § 38 Abs 2 Z 2 Anmerkung, § 39a Abs 3 Satz 1 und Abs 4, § 44 Abs 2, § 47 Abs 2 Satz 2, § 56 Abs 3 tragen. § 47 Abs 3 trägt nicht (Befund 13).
10. **Ergebnistypen.** Umkehrschlüsse: Befunde 5, 18. Die toten Parameter `_antragAufDelegierung` und `_parteienIdentisch` sind beabsichtigt und belegen ‚ohne Einfluss‘. Die neuen Module rechnen keine Fristen. Tage vor 2000: Befunde 1, 2, 10, 11.
11. **`@key`.** Befunde 11 (p43/abs3 nicht in den Ausspruch eingebunden) und 22; sonst an der Stelle gerechnet.
12. **Rechtsprechung**, siehe Tabelle unten.
13. **Fragen.** `umzug_waehrend_des_prozesses` richtig und kurz. Befunde 8, 23. Kein Rat zum Einzelfall.
14. **Widersprüche.** Paket 1, EO, AußStrG, GGG: beim gezielten Vergleich keine gefunden, nicht flächig durchsucht. ZPO: Befund 8. Innerhalb des Pakets: Befunde 3, 4, 6. Veröffentlichte Ergebnisse: Der Commit fügt nur neue Module und Fragen hinzu.
15. **Werkzeuge**, siehe unten.

## Rechtsprechung (Text gegen Einordnung)

| Rechtssätze | passt |
|---|---|
| RS0046060, RS0119204, RS0046119, RS0046077 | ja |
| RS0007405 | nein, zu allgemein (Befund 21) |
| RS0046126, RS0046091, RS0046428, RS0046094 | ja |
| RS0046589, RS0046074, RS0046168, RS0109369, RS0112499 | ja |
| RS0107486, RS0046137, RS0130741, RS0046150 | ja |
| RS0111132, RS0046183, RS0046235, RS0046210, RS0040593, RS0133820 | ja |
| RS0046197 | Zitat ja, im Modell vor 2018 nicht befolgt (Befund 15) |
| RS0046265, RS0116390, RS0116776, RS0046200, RS0056159, RS0046234, RS0114196, RS0039948 | ja |
| RS0119313 | ja, verkürzt um ‚bei Bejahung der inländischen Gerichtsbarkeit‘ |
| RS0005029, RS0123195, RS0110128, RS0046314, RS0046318, RS0132538, RS0046413, RS0040183 | ja |
| RS0046343, RS0046354, RS0046391, RS0118458, RS0130467 | ja |
| RS0046374 | nein, Bedingung fehlt (Befund 12) |
| RS0046402, RS0113977, RS0046419, RS0123482, RS0133066, RS0132507 | ja |
| RS0122950, RS0042348, RS0046480, RS0041580, RS0125733, RS0046494 | ja |
| RS0046544, RS0121008, RS0111964, RS0046547, RS0046497, RS0046484 | ja |

Tragende Volltexte der Rechtssätze gelesen: RS0046374 (OGH 1Nd445/49), RS0046354 (OGH 7Nd201/56), RS0046391 (OGH 4Nd503/91), RS0046544 (OGH 2Ob19/88), RS0121008 (OGH 3Ob170/06f), RS0119204 (OGH 5Ob114/04g), RS0007405 (OGH 5Ob742/78), RS0046197 (OGH 6Nd163/64). Die übrigen Rechtssatztexte aus dem Zwischenspeicher, teils nur am Anfang; keine Entscheidungstexte.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `dauer` | § 29 | Befund 10 |
| `anzeigePflicht`, `uebergeordnetes`, `gleicheGattung`, `ersatzgericht30` | § 30 | stimmt |
| `delegationsgericht`, `aufschubWirkung`, `aeusserungEinholen` | § 31 | stimmt |
| `delegation31`, `abs1`, `abs2` | §§ 31, 31a | Befund 16 |
| `anDasBezirksgericht`, `erfasst`, `uebertragung`, `verbindungsPflicht`, `entscheidungsorgan`, `weitererGang` | § 31a | stimmt |
| `grenzueberschreitung`, `zuVerstaendigen`, `militaerischeLiegenschaft`, `vermittlungNoetig` | §§ 32, 33 | stimmt |
| `einzelhandlungZulaessig` | § 34 Abs 1 | stimmt |
| `uebertragungsbefugt` | § 34 Abs 2 | Befund 5 |
| `anBeauftragtenRichter`, `abaenderbar`, `entscheidungsreif` | § 35 | stimmt |
| `zuUebertragen` | § 36 Abs 1 | Befund 4 |
| `rechtshilfeNoetig`, `beweisersuchenZulaessig` | § 36 | stimmt |
| `adressat` | § 37 Abs 2 | stimmt, Schlüssel Befund 22 |
| `abzulehnen` | § 37 Abs 3 | Befund 3 |
| `weiterzuleiten`, `bezirksgerichtBeiMehreren`, `anrufungsberechtigt`, `aktenuebermittlung` | §§ 37, 37a | stimmt |
| `streitgericht` | § 37 Abs 6 | Befund 15 |
| `auslaendischesErsuchen`, `anBehoerdeLeiten`, `vonAmtsWegenZuTreffen`, `teilnahmevorschrift` | §§ 38, 39 | stimmt |
| `abweichungGestattet` | § 39 Abs 2 | stimmt, Schlüssel Befund 22 |
| `genehmigungZuErteilen`, `zuUntersagen`, `unmittelbarZulaessig`, `oberlandesgerichtEntscheidet` | §§ 39a, 40 | stimmt |
| `verfahrenswahl`, `pruefungsgrundlage`, `aufklaerungenForderbar`, `abs4Anwendbar` | §§ 40a, 41, 42 | stimmt |
| `ausspruch42` | § 42 | Befund 1 |
| `ausspruch43` | § 43 | Befund 11 |
| `formDesAusspruchs`, `sachlicheEinredeAusgeschlossen` | § 43 | stimmt |
| `folge44`, `anfechtung45` | §§ 44, 45 | stimmt |
| `vorlaeufigeVerfuegungenZulaessig` | § 44 Abs 3 | Befund 17 |
| `bindet` | § 46 | Befund 18 |
| `gemeinsamesHoeheres`, `bindungDesErsten`, `zwischenverfuegungZulaessig` | § 47 | stimmt |
| `streitLage` | § 47 Abs 1 | Befund 12 |
| `anlassZurEntscheidung` | § 47 Abs 2 | stimmt; Abs 3 Befund 13 |
| `erfuellt`, `wertunabhaengig`, `grenze`, `schutzrechtsgericht` | §§ 51 bis 53 | stimmt |
| `handelsgericht` | §§ 51, 52 | Befund 6 |
| `zusammenrechnung`, `wertBeiTeilforderung` | § 55 | stimmt |
| `werte` | § 55 Abs 2 | Befund 7 |
| `verbandsklageUntergrenze` | § 55 Abs 4 alt | Befund 2 |
| `zweifelswert`, `wertBestand`, `wertEingeklagterTeil` | §§ 56, 58 | stimmt |
| `wertOhneGeldbetrag`, `wertInteresse` | §§ 56, 59 | Befund 14 |
| `wertPfand` | § 57 | Befund 20 |
| `wertWiederkehrend` | § 58 Abs 1 | Befund 19 |

## Werkzeuge

- `stellen.py --streng`: 76/76 Absätze, 133/133 Sätze, 0 Fehler, 0 Warnungen.
- `hinweise.py` (neue Module): 0 Fehler, 0 Hinweise; 52 Rechtssatz-Zitate geprüft, 1 nicht prüfbar. `--nur-fehler` über das Repo: 0 Fehler.
- `zitate_gate.py`: Rückgabe 0, keine Meldung zu `JN/`.
- `kernlogik.py`: 0 harte Verstöße; die angezeigten Warnungen betreffen andere Module.
- `doppelte-saetze.py`, `spannung-namen.py` (neue Module): ohne Ausgabe.
- `mutiere`: nicht gelaufen (Vorgabe). Die Zahlen im Paketbericht (560, 504, 485, 19) sind ungeprüft. Die Befunde zeigen, dass mehrere getötete Mutanten falsche Ergebnisse absichern.

## Satz für Satz

In Ordnung: §§ 30, 32, 33, 35, 38, 39, 39a, 40, 40a, 41, 45, 52. Befunde: § 29 (10, 21), §§ 31, 31a (9, 16), § 34 (5), § 36 (4), § 37 (3, 15), § 37a (in Ordnung), § 42 (1), § 43 (11), § 44 (17), § 46 (18), § 47 (12, 13), § 51 (6), § 53 (6), § 55 (2, 7), § 56 (14), § 57 (20), § 58 (19), § 59 (14).

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Bauen, Gate, Mutation, Webseiten-Links; Entscheidungstexte; VwGH und VfGH; nicht zitierte Rechtsprechung; Materialien; Übergang zu BGBl. I Nr. 98/2001, 58/2010 und 50/2025; § 240 ZPO; GitHub-Issues.

## Erledigung

Jeden Befund am Normtext oder am Rechtssatz geprüft. Alle 24 tragen; bei 19 bleibt eine Gegenlesart offen (siehe unten).

| Nr | Erledigung |
|---|---|
| 1 | `JN.Geltung.angebrachtNachWgn1997` (Art. XXXII Z 8, `NOR12160346`) als gemeinsame Weiche; `Lage42.klageAm` statt `am`. |
| 2 | `verbandsklageUntergrenze` rechnet 1. 8. 1989 bis 2001 mit 60 000 Schilling (`NOR12020834`, Beginn nach Art 41 Z 7 lit a BGBl. Nr. 343/1989), Beträge als `JN.Besetzung.Betrag`; davor und in falscher Währung `none`. |
| 3 | `abzulehnen` nimmt die Bestimmbarkeit; Abs 4 geht vor (`jn37_weiterleitung_vor_ablehnung`). |
| 4 | `zuUebertragen` mit ‚Beweisaufnahme‘ und den beiden Gründen des Abs 3 (`jn36_beweisaufnahme_vorrang`). Ordnet eine besondere Vorschrift die Übertragung an, ohne dass ein Grund des Abs 3 vorliegt: offen. |
| 5 | Eine andere Anordnung macht den Vorsitzenden nur noch ‚offen‘, nicht ‚ja‘. |
| 6 | `handelsgericht` lässt § 53 vorgehen (`vorParagraph53`, `jn53_vor_51`); die Eingabe zur Verletzung steht an Z 9. |
| 7 | Eine Eingabezeile je Anspruch mit Kennung; nur der gleiche solidarische Anspruch zählt einmal. Unabhängigkeit von der Reihenfolge: `jn55_werte_reihenfolge`. |
| 8 | Frage nennt zuerst § 230a ZPO mit der Frist (im Beweis über `ZPO.Klage226`), dann § 261 Abs 6 und das Stadium. |
| 9 | Fehlerseite: sechster und siebter Satz nach dem Wortlaut. |
| 10 | `dauer` verzweigt nur nach dem Klagetag; der Tag der Änderung ist gestrichen. |
| 11 | `ausspruch43` führt Klagetag und Anrufung (Abs 3); vor 1998 gehört die fehlende inländische Gerichtsbarkeit zu § 42 (`nachParagraph42`). |
| 12 | `streitLage` verlangt beim verneinenden Streit, dass ein weiteres Gericht ausgeschlossen ist; Rechtssatz wörtlich im Kopf. |
| 13 | `rechtsmittelGegenStreitentscheidung` (§ 47 Abs 3). |
| 14 | ‚vermögensrechtlich‘ als Eingabe bei `wertOhneGeldbetrag` und `wertInteresse`. |
| 15 | `streitgericht` liefert auch vor dem 25. 5. 2018 das Gericht, gekennzeichnet als Rechtsprechung (RS0046197). |
| 16 | `andererSitz` in `Antrag31` und `Lage31a`. |
| 17 | ‚nötig‘ als Eingabe bei § 44 Abs 3. |
| 18 | `bindet` gibt für nicht Geregeltes `none`; bei Handelssachen nur beim Wechsel der Gerichtsbarkeit. |
| 19 | Zwanzigfaches bei immerwährendem Unterhalt, als Lesart mit Beispiel (`jn58_immerwaehrend`). |
| 20 | `wertPfand` mit `Option Nat`; ohne Pfandgegenstand die Forderung. |
| 21 | Spannung auf Schutzmaßnahmen für Minderjährige eingeengt. |
| 22 | `p37/abs1` an `pflichtZurRechtshilfe`, `p39/abs1/satz1` an `vorgehen`, Satz 2 an `vonAmtsWegenZuTreffen`. |
| 23 | Frage neu gefasst: § 31 steht ohne Einigung immer offen. |
| 24 | Paketbericht und Fehlerseite um Übergangsrecht WGN 1997 und ZVN 2002 (BGBl. I Nr. 76/2002, Art. XI Abs 2, selbst gelesen) ergänzt. |

**Offen.** Befund 19: RS0046544 sagt ‚immer mit dem Dreifachen‘; das Modell folgt für die immerwährende Dauer dem Wortlaut, bei
bestimmter Dauer bleibt es wie bisher offen. Die Änderungen des § 43 zwischen 1998 und 2004 und eine Übergangsbestimmung zum Beginn des
§ 55 Abs 4 nach 2001 sind nicht gelesen.

**Geänderte veröffentlichte Ergebnisse:** keine (die neun Module und drei Fragen sind nur auf diesem Zweig; `JN.Geltung` ist nur ergänzt).

**Geänderte Signaturen:** `dauer`, `Lage42`, `Lage43`, `Ausspruch43`, `zuUebertragen`, `abzulehnen`, `streitgericht`, `Antrag31`,
`Lage31a`, `vorlaeufigeVerfuegungenZulaessig`, `Grund46.handelssache`, `streitLage`, `StreitLage`, `Tatbestand.z9`, `Gericht52`,
`werte`, `verbandsklageUntergrenze`, `wertOhneGeldbetrag`, `wertInteresse`, `wertPfand`.

**Mutation:** 280 Mutanten, 239 gültig, 233 getötet, 6 überlebt (Argumente symmetrischer Verknüpfungen), 41 ungültig.
