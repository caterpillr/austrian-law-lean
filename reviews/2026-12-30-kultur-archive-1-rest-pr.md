# Review vor dem PR: K-LMG, K-KulturFG, KuKuFöG 2005 (Steiermark)

Geprüft: `KLMG/Museum.lean`, `KKFG/Foerderung.lean`, `StmkKuKuFG/Foerderung.lean`, `Fragen/Kultur.lean`, gegen den Ganztext
(Abruf 30. Dezember 2026) und die danach gelesenen RIS-Seiten (frühere Fassungen, Suchen). Zweistufig (zuerst Text und Fragen,
dann Modell). Kein Build, keine RIS-Abfrage, keine Änderung an Modulen. Klasse 1 (verdrehte Ungleichung, falsche Rundung):
kein Fund.

## Klasse 2: Widerspruch zu Text oder Prosa

1. `StmkKuKuFG.mitteilungInFrist`: bis drei Tage nach dem Ende ist das Ergebnis immer `offen`, auch wenn das Ende ein Werktag
   ist. 8. Juni 2026 ist ein Montag; der 9. bis 11. Juni kann durch keine Verschiebung rechtzeitig sein. Umgekehrt reichen drei
   Tage bei Feiertagsketten nicht sicher. Fix: rechnerisches und verschobenes Ende über `Grundlagen/Fristende.lean`
   (etwa Zivilrechtsregel), `ja` bis zum ersten, `nein` nach dem zweiten; Beispiele, Kopf, Befund und
   `frage_kuku_entscheidungsfrist` nachziehen. Die frühere „Behebung“ im Review vom selben Tag war zu grob.
2. `KKFG.kunstAmBau`, `frage_kkfg_kunst_am_bau`: § 4 Abs 2 Satz 4 erlaubt ausdrücklich, bei mehreren Hochbauvorhaben in
   zeitlichem Zusammenhang den Mindestsatz zu unterschreiten. Das Modell liefert immer `mindestens 1 %`, die Frage antwortet
   „Ja“, obwohl ihr eigener Text die Umschichtung offen nennt. Der Kopf nennt die Umschichtung eine „Lesart, die das Modell
   nicht erlaubt“; sie ist Wortlaut. Fix: Pflichtfeld „mehrere Vorhaben in zeitlichem Zusammenhang“, dann eigener Ausgang
   `offen`; Frage um „ein einzelnes Vorhaben“ ergänzen.
3. `KKFG.kunstAmBau`, `Hochbau.vomLandOderGleichgestellt`: vom Land geförderte Bauvorhaben (§ 4 Abs 4) ergeben
   `nichtAnwendbar`, der Kopf sagt, für sie gelte der Mindestsatz (über die Förderbedingung), das Ergebnis sei „offen“. Fix:
   Feld „vom Land gefördert, nicht privater Wohnbau“ mit eigenem Ausgang (nicht `nichtAnwendbar`).
4. `KLMG`, Kopf „Nicht modelliert“: § 17 Abs 4 werde „nicht gerechnet, bis die Zählweise geklärt ist“; `stellvertretungFrist`
   rechnet ihn und trägt `@key`. Fix: Absatz streichen oder Funktion entfernen (auch Prüfblatt).
5. Köpfe, Abschnitt „Rechtsprechung“, alle drei Module: „keine Treffer in Justiz, VwGH, VfGH, LVwG“ ist durch die gelesenen
   Seiten nicht gedeckt. Fix, je Modul nur, was abgefragt wurde (30. Dezember 2026, Suchworte in Rechtssätzen und Texten):
   - K-LMG: VwGH und LVwG „Landesmuseumsgesetz“ keine Treffer (LVwG ab 2014). Justiz und VfGH nicht belegt; keine Abfrage
     je § 8 oder § 35.
   - K-KulturFG: VwGH „Immunitätszusage“ keine Treffer; LVwG „Kunst am Bau“ keine Treffer; VwGH „Kulturförderungsgesetz“
     2 Treffer (Ra 2026/09/0039, Vorarlberg, Informationsfreiheit; 2006/12/0061, Tirol, Dienstrecht, nicht gelesen), LVwG
     2 Treffer (Vorarlberg, nicht einschlägig nach Betreff); VwGH „Leihgaben“ 5 Treffer, gelesen nur 2009/09/0035
     (Denkmalschutzgesetz, nicht einschlägig).
   - KuKuFöG: VwGH „Kulturkuratorium“ keine Treffer; „Kunstförderungsgesetz“ VwGH 6 und VfGH 3 Treffer, nicht gelesen,
     nach Schlagworten andere Materien (2006/08/0035 „Kunst Kultur“ ungeklärt). Justiz nicht abgefragt.
   - Die Sätze „Abfragen beantragt (RIS-WANT)“ entfallen.
6. `StmkKuKuFG.gilt_ab_frist`, `entscheidungsfrist`: die frühere Fassung ist jetzt gelesen. § 5 Abs 7 gleicht von 1. Jänner
   2017 bis 26. Februar 2026 (LST40020678) wörtlich dem geltenden Text; 2026 änderte sich nur Abs 5 Z 3 (Landesrechnungshof
   gestrichen). Fix: `gilt_ab_frist` entfällt bzw. = 2017-01-01; Beispiel `⟨2026, 2, 26⟩ = .nichtGeregelt` ersetzen (etwa durch
   2016-12-31); Kopf („nicht verglichen“, „nicht gesichert“) und Geltungsbeginn neu; LST40020678 nennen. Fassung 2013 bis
   2016 (LST40011442): 14 Wochen schon enthalten, aber ohne Einreichtermin-Satz (nur erwähnen, nicht anwenden). § 6 in der
   Fassung 2013 bis 2016 (LST40011443): 1.000 und 3.500 Euro und vier Wochen gleich (Kopf erwähnen).
7. `KLMG`, Kopf und Geltungsbeginn: „nicht verglichen“ ist überholt. 1999 bis 2017 galt: § 8 Abs 3 sechs Monate,
   Verlängerung bis zur Dauer eines Jahres (LKT12005297); § 16 Abs 1 höchstens zehn Jahre (LKT12005305); § 35 Abs 1 lit b
   nennt im Dokument 36.500 Euro (LKT12005324). Fix: so in den Kopf; die Funktionen bleiben vor 2018 ohne Aussage. Den
   Betrag nicht als „seit 1999 in Euro“ behaupten (Umstellung nicht nachvollzogen). Der Satz zu Verordnung/RIS-WANT bei
   36.500 Euro entfällt: der geltende Ganztext nennt 36.500 Euro. Nicht erreicht wurde nur die Einzelseite der Fassung ab
   2018 von § 35; der Ganztext deckt sie.
8. `KLMG`, Übergang: Anl. 1 Abs 8 wendet die Bestimmungen zum Kuratorium und § 37 Abs 1 bis 6 erst mit Beginn der XXXII.
   Gesetzgebungsperiode an (bis dahin § 37 alt). `auskunftSpaetestens`, `kuratoriumsberichtFrist`, `stellvertretungFrist`
   und die übrigen Fristfunktionen haben keinen Stichtag, obwohl Kopf und Review „davor `nichtGeregelt`“ sagen; nach Abs 7
   gibt es Sammlungskonzept und Museumsbericht erstmals 2019. Fix: Kopf nennt beides; Funktionen mit Stichtag (`Option`)
   oder ausdrücklich „rechnet nur den Kalendertag, Anwendbarkeit nicht geprüft“; „Übergangsbestimmungen: historisch“ anpassen.

## Klasse 3: fehlende Bedingungen, überzogene Aussagen

1. `KKFG.zusageMoeglich`: `ja` („darf zusagen“) auch bei verspätetem Antrag; § 14 Abs 3 ist kein Eingang. Fix: Pflichtfelder
   Antrags- und Einfuhrtag mit `antragRechtzeitig`, oder Docstring und Befund: „nur Abs 1; Frist des Abs 3 gesondert“.
2. `KKFG.antragRechtzeitig`: Feiertage fehlen (Einfuhr 6. April 2027: Ende 6. Jänner, Feiertag; 7. Jänner `nein`, 6. `ja`,
   beides fest), ein Wochenendende rückt nur zurück, nie vor (Ende Sonntag 28. Februar, Antrag Montag 1. März: `nein`).
   Fix: Bausteine aus `Fristende.lean`, beide Lesarten, dazwischen `offen`.
3. `KLMG.rahmenzielDauerZulaessig`: „längstens bis zum Ende der Funktionsdauer eines Geschäftsführers“ fehlt, `true` genügt
   den fünf Jahren allein; der Jahrestag ist fest `true` (bei `KKFG.dauerInnerhalbEinesJahres` `offen`). Fix: Pflichtfeld
   Ende der Funktionsdauer, `Wertung` mit `offen` am Jahrestag.
4. `KLMG.monatsgrenze`: die Grenze gilt nur, wenn kein Voranschlag rechtzeitig vorgelegt oder die Genehmigung versagt wurde,
   und nur bis zur Genehmigung. Weder Eingabe noch „Nicht modelliert“. Fix: Pflichtfeld und eigener Ausgang.
5. `KLMG`, Befund „zwei Jahre nur mit Verlängerung“ und `frage_klmg_entlehnung` („ohne Verlängerung auf ein Jahr begrenzt“):
   übergehen Abs 4 (nicht benötigte Stücke, Ausstellung, Rückstellung). Fix: „außer im Fall des Abs 4“.
6. `KLMG.Entlehnung.musealeEinrichtung`: „andere museale Einrichtungen“ wird auf Inland, EU, EWR beschränkt; der Satzbau
   lässt das offen. Fix: als Lesart nennen, ausländische andere Einrichtung `offen`.
7. `StmkKuKuFG`: §§ 5 Abs 7 und 6 gelten nur für die finanzielle Förderung (§ 4 Abs 2 Z 1), nicht für Sachleistungen oder
   Räume. Weder Feld noch Annahme (nur Konstruktortext); § 6 Abs 2 verlangt zudem das vollständige, mängelfreie Ansuchen.
   Fix: Annahme in Docstrings, Kopf und Fragen.
8. `StmkKuKuFG.kuratoriumslage` unter 1.000 Euro: `nichtGeregelt`, obwohl § 6 Abs 1 Satz 2 („bis 3.500 Euro“) das Gutachten
   auch dort erlaubt. Fix: eigener Ausgang `gutachtenMoeglich`.
9. `KLMG.genehmigungErwerb`, `frage_klmg_genehmigung`: lit b betrifft nur Sammlungsexponate für das Land Kärnten; die Frage
   sagt „ein Objekt“. Fix: Annahme nennen oder Frage „ein Sammlungsexponat“.
10. `KLMG.funktionsdauerZulaessig (jahre : Nat)`: fünfeinhalb Jahre nicht ausdrückbar. Fix: Monate.
11. Übersichtsseiten: die drei vorbereiteten Zeilen (Fristen Steiermark und Kärnten, Beträge Kärnten) sind nicht im Diff.
    Fix: unter `site/beitraege/` anlegen oder im PR begründen.
12. Fristkalender `KLMG`: Ende am Wochenende wird still nicht verschoben (30. Juni, 1. April u. a.). Als Lesart ausgewiesen,
    aber die Projektregel verlangt die Bausteine mit beiden Enden, wo der Text schweigt.

## Klasse 4

- Modulköpfe nennen `state/topics/…`, `state/work/…RIS-WANT.md`: interne Pfade, nicht im Repository; streichen.
- `KKFG.kunstAmBau`: Docstring „Satz 2“, gemeint Satz 3. § 4 Abs 5 lit a ohne „oder die das Land betreibt“.
- `KKFG`, Befund „sagt das Modell `none`“: Ausgang heißt `unrundet`. Für „jedenfalls aber 1 v. H.“ und „ein Zwölftel nicht
  übersteigen“ wäre die auf-/abgerundete Centgrenze eindeutig.
- `KKFG`, „Nicht modelliert“ zu § 11 Abs 2 und 3 ist unverständlich; § 10 Abs 6 und 7 (Beschlussfähigkeit, Mehrheiten)
  fehlen.
- `StmkKuKuFG`: § 3 Abs 8 und 9 (Verbot, Abstimmung zur Voraussetzung zu machen; nicht vorwiegend Kulturmittel) fehlen unter
  „Nicht modelliert“. `expertenFrist` hat keinen Stichtag.
- `frage_kuku_gutachten`: „die Befugnis nach Abs 1 bleibt daneben“ passt nicht zu 3.600 Euro.
- `@key` auf `p4/abs2`, `p37/abs5`, `p24a/abs3` deckt mehr Sätze bzw. Ziffern, als modelliert sind.
- `KLMG.Entlehnung.dauerMonate`: ein Jahr und ein Tag nicht ausdrückbar.

## Prüfblatt, Stichprobe „keine Wirkung“

K-KulturFG § 5 (Antragserfordernis, „darf nur“, Rückzahlung) und § 10 (Quorum, Mehrheiten) sowie KuKuFöG § 3 (Abs 8, 9)
enthalten Regeln mit Rechtsfolge: nicht „keine Wirkung“, sondern „nicht modelliert“. § 15 K-LMG steht im Prüfblatt als
Organisation, Abs 5 ist aber modelliert.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Behoben: `mitteilungInFrist` rechnet beide Lesarten (`beideLesarten`, Fristende, Zivilrechtsregel): `ja` bis zum rechnerischen, `nein` nach dem verschobenen Tag; 9. Juni 2026 `nein`. Kopf, Befund, Beispiele, Frage nachgezogen. |
| 2.2 | Behoben: Pflichtfeld `mehrereVorhabenImZusammenhang`, Ausgang `umschichtungOffen`; Frage fragt nach einem einzelnen Vorhaben. Kopf nennt die Umschichtung als Wortlaut. |
| 2.3 | Behoben: Feld `gefoerdertOhnePrivatenWohnbau`, Ausgang `foerderbindung`. |
| 2.4 | Behoben: Absatz zu § 17 Abs 4 gestrichen; die Zählweise steht als Lesart im Docstring, Zeitablauf ohne Verschiebung (Gegenlesart genannt). |
| 2.5 | Behoben: je Modul nur die belegten Abfragen und Treffer; „beantragt“ entfällt. |
| 2.6 | Behoben: `gilt_ab_frist` entfällt, Stichtag `gilt_ab` (1. 1. 2017); LST40020678 verglichen (Abs 7 wortgleich); LST40011442 und LST40011443 nur erwähnt. |
| 2.7 | Behoben: frühere Fassungen 1999 bis 2017 im Kopf; Verordnungs-Satz gestrichen; 36.500 Euro nicht als „seit 1999 in Euro“ behauptet. |
| 2.8 | Behoben ohne Stichtag: Kopf nennt Anl. 1 Abs 7 und 8; Docstrings: die Fristfunktionen rechnen nur den Kalendertag, Anwendbarkeit nicht geprüft (Beginn der XXXII. GP nicht belegt). |
| 3.1 | Behoben durch Docstring- und Befundtext: `zusageMoeglich` prüft nur Abs 1, Abs 3 gesondert. |
| 3.2 | Behoben: `ja` bis zum vorangehenden Werktag, `nein` nach dem folgenden Werktag des Überlauftags, dazwischen `offen` (Bausteine aus Fristende); Beispiele zum 6. Jänner 2027. |
| 3.3 | Behoben: `rahmenzielDauerZulaessig` ist eine `Wertung` mit Ende der Funktionsdauer; am Jahrestag `offen`. |
| 3.4 | Behoben: zwei Pflichteingaben (kein rechtzeitiger Voranschlag oder Versagung; inzwischen genehmigt), Ausgang `nichtAnwendbar`. |
| 3.5 | Behoben in Befund und Frage (Ausnahme des Abs 4, mit Ausstellungszweck). |
| 3.6 | Behoben: Typ `Entlehner`; museale Einrichtung außerhalb Inland/EU/EWR ergibt `hoechstdauerOffen`, soweit es darauf ankommt. |
| 3.7 | Behoben als Annahme in Kopf, Docstrings und Fragen (nur finanzielle Förderung; vollständiges Ansuchen nach Abs 2 Z 1). |
| 3.8 | Behoben: unter 1.000 Euro `gutachtenMoeglich`. |
| 3.9 | Behoben: Frage und Docstring nennen das Sammlungsexponat für das Land Kärnten. |
| 3.10 | Behoben: `funktionsdauerZulaessig` in angefangenen Monaten. |
| 3.11 | Nicht hier bearbeitet (Übersichtszeilen beim Auftraggeber). |
| 3.12 | Behoben: Handlungsfristen des Fristkalenders und `expertenFrist` liefern `Fristende.Ende` mit beiden Lesarten; § 17 Abs 4 und Rahmenzielvereinbarung sind Zeitabläufe (Lesart). |
| 4: interne Pfade | Gestrichen. |
| 4: kunstAmBau Docstring, Abs 5 lit a | Behoben (Satz 3; „oder die das Land betreibt“). |
| 4: Befund `none`, Rundung | Behoben: aufgerundete Centgrenze (1 v. H.) bzw. abgerundete (Zwölftel); Ausgänge `unrundet` entfallen. |
| 4: KKFG „Nicht modelliert“ | Neu gefasst; § 10 Abs 6 und 7 ergänzt. |
| 4: StmkKuKuFG § 3 Abs 8/9, `expertenFrist` | Ergänzt; `expertenFrist` mit Stichtag (`Option`). |
| 4: `frage_kuku_gutachten` | Halbsatz gestrichen. |
| 4: `@key` zu weit | Auf Sätze bzw. Ziffer eingeschränkt (`p4/abs2`, `p37/abs5`, `p24a/abs3/z15`, auch `p5/abs7` und `p6/abs3`, dort Satz 3 statt 2). |
| 4: `dauerMonate` | Als angefangene Monate beschrieben (ein Jahr und ein Tag sind 13). |
| Prüfblatt | Modulköpfe führen K-KulturFG § 5 und § 10 und KuKuFöG § 3 als „nicht modelliert“; Prüfblatt nicht bearbeitet. |
| Bündel B2 | Wie 2.1. |
| Bündel B3 | Wie 3.5. |
| Bündel B7 | Wie 2.2 und 2.3; „(offen)“ entfällt. |
| Bündel Klasse 4 | D3 wie „Befund `none`“; D1 (`frage_kuku_entscheidungsfrist`): „wenige Tage später offen“ entfällt, beide Teile belegt. |
