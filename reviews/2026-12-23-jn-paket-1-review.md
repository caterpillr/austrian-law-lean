# Review JN Paket 1 (§§ 0 bis 28), Zweig jn-1, f6003592

Stand 23. Dezember 2026. Gelesen, von Hand nachgerechnet, Python-Werkzeuge; nichts gebaut, keine Mutation, kein Gate. Keine Rechtsauskunft.

Urteil: **nach kleinem Fix**. Zahl je Klasse: Klasse 1: 3, Klasse 2: 8, Klasse 3: 1, Klasse 4: 7.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 7a Abs 4, Dateikopf, `AustrianLawLean/JN/Besetzung.lean:47`.** ‚In Amtshaftungssachen ist der Einzelrichter ausgeschlossen‘ (RS0042210) ist überholtes Recht. Die Entscheidung OGH 1Ob30/79 stützt sich auf § 9 Abs 3 AHG in der damaligen Fassung (Senate ohne Rücksicht auf den Streitwert). Die Fassung ab 1. August 1989 (BGBl. Nr. 343/1989) und die geltende enthalten diese Regel nicht mehr; Abs 3 betrifft heute den Rückersatz. Richtig: streichen oder als aufgehobenes Recht kennzeichnen.
2. **§ 28 Abs 3, `10001697/p28/abs3`, `AustrianLawLean/JN/InlaendischeGerichtsbarkeit.lean:161`.** `ordination` wendet die Sperre des Abs 3 auch auf Einbringungen vom 1. Mai 1983 bis 31. Dezember 1997 an. Die damalige Fassung (`NOR12020804`) hat nur zwei Absätze und keine solche Sperre. Richtig: `gesperrt` erst ab 1998; Grenztest dazu.
3. **§ 20, `10001697/p20/abs1/z2`, `RichterAblehnung.lean:232`.** `ausschluss` behandelt Parteienvertreter und Nebenintervenient in **allen** Ziffern wie die Partei. RS0046076 und RS0045963 sagen das für das Verwandtschafts- und Schwägerschaftsverhältnis des § 20 Z 2, RS0115758 ebenso für den Nebenintervenienten. So liefert das Modell etwa für das Wahlkind als Gegenvertreter ‚ausgeschlossen nach Z 3‘ ohne Beleg. Richtig: Erweiterung nur für Z 2, sonst `offen` (oder Wortlaut).

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp, erfundene oder fehlende Voraussetzung)

4. **§ 28 Abs 1, `InlaendischeGerichtsbarkeit.lean:161`.** `inlaendischeGerichtsbarkeitGegeben` steht als zusätzliche Voraussetzung vor allen Ziffern. Der Wortlaut kennt sie nicht; RS0118239 nennt sie, aber Z 2 schafft die inländische Gerichtsbarkeit gerade erst: OGH 7Nc21/10p ordiniert, obwohl das Landesgericht die internationale Zuständigkeit verneint hatte, und RS0117751 spricht von der ‚Begründung‘ einer ‚sonst nicht gegebenen‘ Gerichtsbarkeit. Wer ohne Gerichtsstand `.nein` eingibt, bekommt bei Z 2 `.nein`. Zugleich rechnet `z1_bleibt_trotz_abs3` mit den widersprüchlichen Eingaben ‚Gerichtsbarkeit gegeben‘ und ‚nach Abs 3 nicht gegeben‘. Richtig: Eingabe streichen (Abs 3 deckt den Ausschluss) oder nur bei Z 1 und als Spannung mit beiden Lesarten führen.
5. **§ 28 Abs 4 Satz 2, `InlaendischeGerichtsbarkeit.lean:227`.** `klaegerErfuellt` liefert bei Z 1 ‚nicht verlangt‘. RS0114392 (OGH 3Nd516/00) behandelt die Beschränkung auf Z 2 und 3 als Redaktionsversehen. Der Rechtssatz fehlt im Modul. Richtig: als Spannung führen, Ergebnis für Z 1 nicht schweigend verneinen.
6. **§ 28 Abs 1, `InlaendischeGerichtsbarkeit.lean:147`.** `nochNichtBeurteilt` gibt `offen`. RS0046443 und RS0046450 sagen, dass vor der rechtskräftigen Verneinung nicht ordiniert werden kann. Richtig: `.nein` (derzeit nicht).
7. **§ 24 Abs 2, `10001697/p24/abs2`, `RichterAblehnung.lean:419`.** Zwei Lücken. (a) Bei formeller Zurückweisung des Rekurses liefert `rekurs` ohne Bedingung `true`; RS0044509 verlangt die Voraussetzung des § 528 Abs 1 ZPO. (b) Die Rechtsfolge ‚an das zunächst übergeordnete Gericht‘ wird nirgends gerechnet, nur das Ob. Richtig: Bedingung als Eingabe, Zielgericht ausgeben oder ausdrücklich als nicht modelliert führen.
8. **§ 20 Abs 1 Z 3, `RichterAblehnung.lean:203`.** (a) Mündel und Pflegebefohlene (bis 30. Juni 2018 im Text) haben keinen Fall; vor 2018 lässt sich der damalige Ausschlussgrund nicht abfragen. (b) Art. 17 § 1 des 2. Erwachsenenschutz-Gesetzes, BGBl. I Nr. 59/2017, wendet den neuen § 20 auf Verfahren an, ‚die nach dem 30. Juni 2018 anhängig werden‘. Der Parameter `am` sagt nicht, welches Ereignis er meint. Richtig: Fall für den alten Kreis ergänzen, Ereignis ‚Verfahren anhängig geworden‘ benennen.
9. **§ 17 Abs 2 Z 3, `10001697/p17/abs2/z3`, `Laienrichter.lean:290`.** ‚Ohne genügende Entschuldigung‘ ist eine Wertung, modelliert ist `entschuldigt : Bool`. Richtig: `Wertung`.
10. **§ 22 Abs 2, `10001697/p22/abs2`, `RichterAblehnung.lean:341`.** RS0111658 betrifft nur den Antrag, der sich ausschließlich darauf stützt, OGH-Mitglieder hätten in einer anderen Sache unrichtig entschieden. Funktion (`unzulaessigGegenOghMitglieder`) und Kopf verallgemeinern auf jeden unzulässigen Antrag gegen OGH-Mitglieder. Richtig: Parameter und Text auf diesen Fall einengen.
11. **§ 27 Abs 1, `10001697/p27/abs1`, `RichterAblehnung.lean:522`.** `anzeigePflichtig` hängt nur vom Ausschlussbefund ab. Die Voraussetzung ‚Organe, auf welche sich die vorstehenden Bestimmungen nicht beziehen‘ fehlt; für einen Schriftführer als Zustellorgan käme ‚anzeigepflichtig nach § 27‘ heraus. Richtig: `regime` einbeziehen.

### Klasse 3 (schwacher Satz)

12. **§ 10 Abs 2, `AustrianLawLean/JN/Abstimmung.lean`.** Über `reihenfolge` ist allgemein nur bewiesen, dass es eine Permutation ist; die Ordnung (Berichterstatter, Laienrichter, Dienstalter, Vorsitzender) ist nur an drei Beispielen belegt. Richtig: Sortiertheit bezüglich `vor` beweisen.

### Klasse 4 (Prosa)

13. **`AustrianLawLean/Fragen/Zivilprozess.lean:120`.** ‚Ein Richter allein. Ein Senat entscheidet nur, wenn …‘ übergeht § 7a Abs 4: ‚Besondere Vorschriften‘ über Senatsbesetzung bleiben unberührt. Richtig: ‚nur‘ streichen oder ‚soweit keine besondere Vorschrift den Senat vorsieht‘ ergänzen.
14. **§ 8a, `Besetzung.lean:65`.** RL0000138 wird als ‚Einzelrichter für die Gebühren‘ geführt. OLG Linz 4R155/13m sagt das Gegenteil von OLG Linz 3R90/12v: Einzelrichter auch für den Ausspruch nach § 2 Abs 2 GEG, allein oder zusammen mit den Gebühren. Richtig: so wiedergeben. Die jüngere Linie ist Senat (OLG Linz 6R9/26z; OLG Innsbruck 4R23/26b zu einer Entscheidung, die keine Gebühren bestimmt).
15. **§ 28, `InlaendischeGerichtsbarkeit.lean:32`.** RS0106680 steht für ‚verdrängt die JN‘, sagt aber, dass nationales Recht ergänzend gilt und nach § 28 Abs 1 Z 1 zu ordinieren ist. ‚Entsprechend das Unionsrecht‘ ist durch die beiden Rechtssätze nicht belegt.
16. **§ 28, `InlaendischeGerichtsbarkeit.lean:48`.** ‚Besteht er, liefert das Modell nur ‚nach vorrangigem Recht‘‘ stimmt nur für `gerichtsbarkeit`; in `ordination` sperrt der Vorrang nur Z 2.
17. **§ 7a, `Besetzung.lean:48`.** ‚Für die Besetzung zählt der tatsächlich eingeklagte Betrag‘ (RS0045906) ist zu allgemein: RS0045907 (OGH 8Ob154/63) stellt bei Teileinklagung auf die ganze noch offene Kapitalforderung ab.
18. **§ 20 Abs 1 Z 1, `RichterAblehnung.lean`, Lesart 10.** RS0045947 (OGH 1N508/94: nicht mehr Mieter und am Verfahren nicht teilgenommen, daher keine Parteistellung) und RS0108241 (Parteistellung auch bei Vernehmung als Partei) fehlen. `offen` bleibt für den allgemeinen Fall richtig.
19. **Paketbericht.** (a) Lebensgefährten und § 20 Abs 2 kamen mit dem FamRÄG 2009, BGBl. I Nr. 75/2009, nicht mit BGBl. I Nr. 135/2009 (dieses fügte nur die eingetragenen Partner ein). (b) ‚§§ 15 bis 18: davor keine Antwort‘ gilt nur für `inDerAmtszeit`, `bestellbar`, `geloebnisNenntAmtsgeheimnis`; alle übrigen Funktionen antworten ohne Datum. (c) Die als ungelesen geführten Übergangsbestimmungen sind jetzt gelesen (siehe unten) und nachzutragen.

## Werkzeuge

* `stellen.py --streng`: 71/71 Absätze, 120/120 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py --nur-fehler` und ohne Schalter: 0 Fehler, 0 Hinweise; 0 Rechtssatz-Zitate (die Module zitieren keinen Rechtssatz wörtlich, jede Einordnung ist Paraphrase).
* `zitate_gate.py`: 1537 Fehlzitate bei Bestand 1581, keine Verschlechterung.
* `kernlogik.py`: 0 harte Verstöße; 2 Warnungen, die gezeigten Fundstellen liegen nicht in der JN.
* Doppelte Satznamen: `alter_grenzen`, `foldl_max_mem`, `le_foldl_max`, `stichtage_grenzen`, `summe_beispiele` kommen auch in anderen Modulen vor, in eigenen Namensräumen; kein Befund.
* `mutiere.py`: nicht gelaufen (Auftrag). Die Angaben im Paketbericht sind nicht nachgeprüft; die Summe 15 Überlebende passt zur Tabelle.

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ordentlicheGerichtsbarkeit`, `ersteInstanz`, `handelsBezirksgericht` | §§ 1, 2 | stimmt |
| `zweiteInstanzBezirk`, `rechtsmittelgericht` | §§ 3, 4 | stimmt |
| `beiBezirksgericht`, `senatGerichtshof`, `senatOberlandesgericht` | §§ 5, 7, 8 | stimmt |
| `wertgrenze`, `uebersteigt`, `rechtzeitig`, `senatBeantragt`, `ersetzt` | § 7a Abs 2 | stimmt |
| `besetzungGerichtshof` | § 7a Abs 1, 3, 4 | stimmt, Abs 3 gegen Abs 4 siehe Frage 2 |
| `gebuehrenRechtsmittel` | § 8a | stimmt (Einordnung: Befund 14) |
| `genugStimmfuehrer`, `ergaenzungsrichterTrittEin` | § 9 | stimmt |
| `reihenfolge` | § 10 Abs 2 | stimmt (Befund 12) |
| `abstimmungVollstaendig`, `abstimmungsfolge`, `jeAnspruch`, `mehrheit`, `summe`, `ergebnisBestaetigt` | §§ 11 bis 13 | stimmt |
| `verguetung`, `inDerAmtszeit`, `verlaengertFuerVerfahren`, `darfAmtAusueben`, `geloebnisNenntAmtsgeheimnis`, `regime` | § 15 | stimmt |
| `imAlter`, `bestellbar`, `vorschlagbar` | § 16 | stimmt |
| `amtEndet`, `entscheidetUeberEnthebung`, `sanktionZulaessig` | § 17 | stimmt |
| `zuEntheben` | § 17 Abs 2 | Abweichung: Befund 9 |
| `aufforderungVollstaendig`, `mindestVorschlaege`, `mitteilungWiederbestellung`, `mindestNachMitteilung` | § 18 | stimmt; `none` bei Wiederbestellungsantrag meint ‚keine Zahl verlangt‘, das sollte der Doc-Text sagen |
| `ablehnbar`, `ablehnungsberechtigt`, `ablehnungVerloren`, `erklaerungOrdnungsgemaess`, `glaubhaftZuMachen`, `vonAmtsWegenFestzustellen` | §§ 19, 21, 22 | stimmt |
| `ziffer`, `beendetAusgeschlossen` | § 20 | Grade und Ziffern stimmen |
| `wortlautAm`, `ausschluss` | § 20 | Abweichung: Befunde 3, 8 |
| `richterHatSichZuAeussern` | § 22 Abs 2 | Abweichung: Befund 10 |
| `entscheidet`, `pflicht`, `nichtig`, `anfechtbarNach26` | §§ 23, 25, 26 | stimmt |
| `rekurs` | § 24 Abs 2 | Abweichung: Befund 7 |
| `anzeigePflichtig` | § 27 | Abweichung: Befund 11 |
| `gerichtsbarkeit`, `anstossAusreichend` | §§ 27a, 28 Abs 4 Satz 1 | stimmt |
| `ordination`, `klaegerErfuellt` | § 28 | Abweichung: Befunde 2, 4, 5, 6 |

## Übergangsrecht (Zusatzfrage 1)

| Zeile | Ereignis, Stichtag, Grenztage | Ergebnis |
|---|---|---|
| §§ 1 bis 4 | 1. März 1993; 28. Februar ohne Antwort, 1. März mit | Geltungsbeginn der RIS-Fassung ‚zuletzt geändert BGBl. Nr. 91/1993‘, nicht bloß ältester Datensatz (andere Paragraphen reichen im RIS bis 1898). Inhalt der Vorfassung und eine Übergangsregel nicht gelesen. |
| § 7a Wertgrenze | Einbringung; 1991, 1998, 2002, 1. Juli 2009; beide Grenztage getestet | stimmt (Art. 16 Abs 5 BGBl. I Nr. 52/2009 gelesen; 1998 nach dem Hinweis ‚Beachte‘ im RIS) |
| § 7a Abs 3 | 1. Jänner 2005 | BGBl. I Nr. 128/2004 gelesen: Inkrafttreten 1. Jänner 2005; die Einbringungsregel nennt nur §§ 55 und 101 JN, nicht § 7a. Also sofort anwendbar; `offen` für ältere Einbringungen ist vorsichtig, nicht falsch. |
| § 8a | Entscheidung erster Instanz nach dem 30. April 2011 | stimmt (Art. 39 Abs 8 BGBl. I Nr. 111/2010) |
| §§ 15 bis 18 | ‚nach dem 30. April 2022 zu bestellende‘ Laienrichter | Stichtag stimmt; die Regel erfasst auch §§ 7, 8, 10 (dort im Wesentlichen nur ‚fachkundig‘ statt ‚fachmännisch‘ und § 7 Abs 3). Reichweite: Befund 19b. |
| § 15 Abs 4 | 1. September 2025 | Grenztage getestet; BGBl. I Nr. 50/2025 nicht gelesen |
| § 20 | 1. Jänner 2010; 1. Juli 2018 | FamRÄG 2009 Art. 18 §§ 2 bis 4: keine Übergangsregel für die JN, BGBl. I Nr. 135/2009: Art. 6 tritt 1. Jänner 2010 in Kraft. Quelle falsch zugeordnet (Befund 19a); 2018 ‚anhängig werden‘ (Befund 8). |
| §§ 27a, 28 | Einbringung ab 1. Jänner 1998 | stimmt; § 28 alt: Befund 2 |

‚Anhängig sind oder werden‘ kommt in den geprüften JN-Regeln nicht vor; im 2. Erwachsenenschutz-Gesetz steht es beim AußStrG, für § 20 JN nur ‚anhängig werden‘.

## Zusatzfragen

2. **§§ 1 bis 8a.** § 3 Abs 1 Satz 2 richtig (zwei Gruppen). Arbeits- und Sozialrechtssachen: die Abweichungen nach dem ASGG sind nur bei der Besetzung als nicht modelliert genannt, nicht beim Rechtszug. Laienrichter nur bei Berufung: trägt, RS0001883 sagt ausdrücklich, über Rekurse erkenne ‚grundsätzlich‘ ein Senat aus drei Berufsrichtern; der Wortlaut nennt den Rekurs ohnehin nicht. § 7a Abs 2 (Antrag, Zeitpunkt, keine Erweiterung, ‚auf oder unter‘) richtig. Abs 3 und 4: Abs 4 schützt besondere Vorschriften nur gegen ‚die in den Abs. 1 und 2 getroffene Regelung‘, Abs 3 sagt ‚jedenfalls‘; das spricht für den Einzelrichter. `none` ist als Vorsicht vertretbar, die Lesart sollte dieses Argument nennen. § 8a gemischt: beide Volltexte gelesen (Befund 14); `none` ist vertretbar, die heutige Mehrheit ist Senat. Reiner Ausspruch nach § 2 GEG ist ebenfalls strittig (RW0000721 gegen 4R155/13m).
3. **§§ 9 bis 14.** Eigene Beispiele: [500,500,500] → 500; [1000,1000,500,500] → nichts; [600,600,600,500,500,500] → nichts; [900,800,700] → 800; [900,900,800,700] → 800; [900,800,700,700] (genau die Hälfte bei 800) → 700; [600,500,400,300,200,100] → 300; [1000,0,0] → 0. Alle stimmen mit dem Wortlaut. `summe_reihenfolge_egal` trägt den Namen. `summe_ungerade_median` beweist die Median-Eigenschaft, wenn `summe` einen Wert liefert; dass bei ungerader Zahl immer einer kommt, steht nur im Text. Reihenfolge: Befund 12.
4. **§§ 15 bis 18.** Alter, fünf Jahre, Verlängerung, Aufrundung (2 → 3, 3 → 5, 4 → 6) richtig. Lesart 8 (Altersgrenze weder Verlust noch Enthebung) und 9 (gemeinsamer Vorschlag) vertretbar und gekennzeichnet. Befund 9.
5. **§§ 19 bis 27.** Z 1 bis 5 und Grade richtig, Lebensgefährten mit Verwandten gerader Linie und bis zum zweiten Grad der Seitenlinie richtig. Z 5 richtig. Beendet: Befund 18. Verlust nach § 21 Abs 2, § 23 richtig. § 24 Abs 2: RS0122963 (bestätigte Zurückweisung, auch formell begründet, kein weiterer Rekurs) und RS0046065 richtig eingeordnet, Bedingung fehlt (Befund 7). § 25 passt zu RS0041974 und RS0042070 (§ 477 gegen § 529 ZPO). Vergleich mit `ZPO/SachverstaendigenAblehnung355` und `ZPO/Urteilsfaellung412`: keine zwei Antworten auf dieselbe Frage; in AußStrG- und StPO-Modulen bei der Suche nach den JN-Stellen nichts Widersprüchliches gefunden.
6. **§§ 27a, 28.** § 27a Abs 1 und 2 richtig, ‚zum Teil‘ als `offen` passt. Z 1 bis 3 und Abs 3 (ab 1998) richtig abgebildet; Befunde 2, 4, 5, 6. Vorrang EuGVVO: bei Z 2 gesperrt (RS0112108), bei Z 1 und 3 nicht, das passt zum Zusammenspiel Vereinbarung und Ordination.
7. **§ 17 Abs 4 → Z 6.** Am Text belegt. Erläuterungen zur RV 1291 BlgNR 27. GP nennen § 30 ASGG als Vorbild. Dort lautet Abs 3 ‚Abs. 1 Z 1 bis 4 und 6‘, und Z 6 ist die Verweigerung des Gelöbnisses, die die JN nicht übernommen hat. Fehlerseite richtig, kurz, verständlich; die Folge (keine Lücke) stimmt. Vorschlag: den Satz zur Z 6 des ASGG ergänzen, er erklärt den Fehler.
8. `offen`/`none`: Befunde 6, 11. `Bool` statt Wertung: Befund 9. `vonAmtsWegenFestzustellen .befangenheit = false` ist ein Umkehrschluss aus ‚Ausschließungsgründe stets von amtswegen‘, durch § 22 Abs 3 gestützt. Toter Parameter `_gefaehrdet` ist gewollt (‚gleichviel‘). Daten vor 2000: nichts Auffälliges.
9. **@key.** Gerechnet, soweit belegt. `@nicht-modelliert` bei § 10 Abs 1, § 12 Abs 2, § 14, § 15 Abs 2, § 18 Abs 2 und 5, § 24 Abs 1 trägt. § 27 Abs 2 ist als gerechnet markiert, `anzeigePflichtig` rechnet die Bestimmung des Vorstehers aber nicht (Ermessen): besser `@nicht-modelliert`.
12. Gegen den Ausgangsstand keine geänderten Ergebnisse (nur neue Module, drei Fragen, Kopftext der Fragendatei); CORRECTIONS.md braucht keinen Eintrag. Kein Widerspruch zu `JN.Zustaendigkeit` gefunden.

## Rechtsprechung (Zusatzfrage 10)

Gegen den Text des Rechtssatzes geprüft.

| Nummer | Ergebnis |
|---|---|
| RS0045474, RS0045927, RS0041525, RS0041722, RS0007024, RS0119847, RS0045900 | passt |
| RS0045878, RS0001911, RS0042097, RS0042109, RS0001883, RS0039856, RS0042247, RS0045879, RS0045911, RS0037693, RS0045889 | passt |
| RS0042210 | passt nicht: überholt (Befund 1) |
| RS0045906 | zu allgemein (Befund 17) |
| RL0000125, RW0000879, RKR0000201, RW0000721, RIN0100000 | passt |
| RL0000138 | passt nicht (Befund 14) |
| RS0042086 | passt |
| RS0045963, RS0046076, RS0115758 | passt im Kopf; im Code zu weit (Befund 3) |
| RS0129010, RS0045942, RS0115757, RS0045952, RS0042020, RS0045976, RS0045972 | passt |
| RS0046032, RS0045978, RS0045992, RS0045982, RS0045962 | passt |
| RS0111658 | zu weit (Befund 10) |
| RS0109137, RS0045997, RS0046036, RS0119436, RS0126587, RL0000103, RS0122963, RS0046065, RS0045958 | passt |
| RS0044509 | unvollständig (Befund 7) |
| RS0045925, RS0036113, RS0107873, RS0109586, RS0041974, RS0042070 | passt |
| RS0112696, RS0117035, RS0106679, RS0046443, RS0112108, RS0124087, RS0117751 | passt (RS0046443: Befund 6) |
| RS0118239 | Wortlaut passt, Anwendung: Befund 4 |
| RS0106680 | passt nicht (Befund 15) |

Nachgesehen (Rechtssätze jenseits der gespeicherten Treffer): § 7a, § 20, § 24 alle Treffer der Normabfrage; § 19 alle (nach Stichworten durchgesehen); § 28 die ersten 200 von 237; § 1 nur die ersten 100 von 1219, nicht ausgewertet. Neu und relevant: RS0114392 (Befund 5), RS0045947 und RS0108241 (Befund 18), RS0045907 (Befund 17), RS0046450 (Befund 6). Außerdem brauchbar: RS0001995 (Rekursfrist 14 Tage), RS0043959 (kein Revisionsrekurs im Besitzstörungsverfahren).

## Die drei Fragen (Zusatzfrage 11)

1. Verwandtschaft: richtig und verständlich. Der praktische Weg fehlt (den Ausschluss beim Gericht melden; § 22 Abs 4 JN).
2. Voreingenommenheit: richtig, kurz, praktischer Weg vorhanden. Die Rekursfrist von 14 Tagen (RS0001995) wäre der nützlichste Zusatz.
3. Einzelrichter oder Senat: Befund 13.

Kein Rat zum Einzelfall.

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| § 0 | nur Titel, keine Zuordnung nötig |
| §§ 1 bis 5 | in Ordnung |
| § 7 | in Ordnung |
| § 7a | Befunde 1, 17 |
| § 8 | in Ordnung |
| § 8a | Befund 14 |
| § 9, §§ 11 bis 14 | in Ordnung |
| § 10 | Befund 12 |
| §§ 15, 16, 18 | in Ordnung (Befund 19b) |
| § 17 | Befund 9 |
| §§ 19, 21, 23, 25, 26 | in Ordnung |
| § 20 | Befunde 3, 8, 18 |
| § 22 | Befund 10 |
| § 24 | Befund 7 |
| § 27 | Befund 11 |
| § 27a | in Ordnung |
| § 28 | Befunde 2, 4, 5, 6, 15, 16 |

RIS-Schreibfehler: keine eigenen gefunden.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Beweise und Beispielsätze nicht kompiliert; Gate, Vollbau, Mutation, Link-Check der Webseite nicht gelaufen.
* VwGH, VfGH; § 1 jenseits der gespeicherten Treffer inhaltlich; § 28 die letzten 37 Treffer.
* BGBl. I Nr. 50/2025, BGBl. I Nr. 140/1997 und 98/2001 im Volltext.
* Fassung der §§ 1 bis 4 vor 1993.

## Erledigung

Stand 23. Dezember 2026. Jeder Befund wurde am Normtext oder an der Entscheidung nachgeprüft; alle 19 tragen. Keine Rechtsauskunft.

| Nr. | Erledigung |
|---|---|
| 1 | § 9 AHG gelesen (geltend; Fassung bis 31. Juli 1989 mit Senaten ‚ohne Rücksicht auf den Wert‘ in Abs 3; dazu OGH 1Ob33/89). RS0042210 steht in `Besetzung` als aufgehobenes Recht; `AHG/` hat keine Senatsregel, kein Widerspruch. |
| 2 | Alter § 28 (`NOR12020804`) hat keine Sperre; Abs 3 sperrt erst ab 1998, Grenztest `abs3_erst_seit_1998`. |
| 3 | RS0046076, RS0045963, RS0115758 betreffen nur Z 2: Vertreter und Nebenintervenient dort wie die Partei, sonst `offen`. Z 5 und die eigene Parteistellung (Z 1) hängen an keiner Person und gelten auch nach dem Wortlaut für alle. |
| 4 | Die Eingaben `inlaendischeGerichtsbarkeitGegeben` und `verneintNachAbs3` sind zu `Lage.inland` zusammengelegt, Widersprüche sind nicht mehr möglich. Bei Z 2 keine Vorbedingung; Z 1 und 3 enthalten die Gerichtsbarkeit selbst. Spannung mit `ordinationNachRS0118239`. Abweichend vom Befund: 7Nc21/10p wiederholt die Formel von RS0118239 auch in einer Z-2-Sache; und das Rekursgericht hatte dort nur die örtliche Unzuständigkeit ausgesprochen. |
| 5 | `klaegerErfuellt` folgt RS0114392 (auch Z 1); `klaegerErfuelltNachWortlaut` daneben. |
| 6 | Vor der rechtskräftigen Verneinung `nein` (derzeit nicht). |
| 7 | `Stand.rekursAusFormellenGruendenZurueckgewiesen` trägt die Voraussetzungen des § 528 Abs 1 ZPO (Gleichlauf mit `ZPO.Revisionsrekurs526` bewiesen); `rekurs` liefert eine Wertung; `rekursGericht` nennt das Zielgericht. |
| 8 | Art 17 § 1 2. ErwSchG nachgelesen. Parameter heißt `anhaengigGeworden`; neuer Fall `pflegebefohlene`, Grenztage 30. Juni und 1. Juli 2018. |
| 9 | ‚Genügende Entschuldigung‘ ist eine Wertung. |
| 10 | Parameter und Text auf den Fall des RS0111658 eingeengt. |
| 11 | `anzeigePflichtig` nimmt das `Regime`; wo die Richterregeln gelten, `none`. § 27 Abs 2 ist `@nicht-modelliert`. |
| 12 | `reihenfolge_sortiert` (für jede Liste), daraus `berichterstatter_zuerst` und `vorsitzender_stimmt_zuletzt`. |
| 13 | Antwort nennt die besonderen Senatsvorschriften. |
| 14 | OLG Linz 4R155/13m und 3R90/12v gelesen und getrennt wiedergegeben; RIN0100000 ist geteilt, nicht ‚Einzelrichter‘. Jüngere Linie (6R9/26z, 4R23/26b) genannt. |
| 15, 16 | Text zu RS0106679/RS0106680 und zum Vorrang berichtigt. |
| 17 | RS0045907 ergänzt. |
| 18 | RS0045947 und RS0108241 ergänzt. |
| 19 | Paketbericht berichtigt (FamRÄG 2009 ist BGBl. I Nr. 75/2009; Reichweite von ‚davor keine Antwort‘; Übergangsbestimmungen gelesen). |

Zu den Zusatzfragen: Das Argument aus § 7a Abs 4 steht in Lesart 5. Von den beiden Fehlerseiten zu § 17 Abs 4 bleibt die ältere (`jn-17-abs-4-verweis-abs-2-z-6`, Issue #1011) mit dem neuen Text samt Materialien und dem Hinweis auf § 30 ASGG.

Geänderte Ergebnisse gegenüber dem veröffentlichten Stand: keine (alle geänderten Module und Fragen sind neu); deshalb keine Zeile in `CORRECTIONS.md`.

Doppelte Satznamen aus dem ersten Stand umbenannt (`laienrichter_alter_grenzen`, `summenmax_mem`, `le_summenmax`, `abstimmung_summe_beispiele`, `jn_stichtage_grenzen`).

**Mutation** (`tools/mutiere.py -j 1`): InlaendischeGerichtsbarkeit 75 gültig, 6 überlebt (4 Datum `heute`, 2 in `gerichtsbarkeitSchonGegeben`, die danach mit `vorbedingung_je_lage` gebunden wurden: 4 von 4 getötet). RichterAblehnung 203 gültig, 10 überlebt: 4 Datum `stichtagHeute`, 6 in `entscheidet` und `rekursGericht` an Argumenten, die bei Beschlüssen und bei Landes- oder Handelsgerichten das Ergebnis nicht ändern. Abstimmung 45 gültig, 1 überlebt (`hatMehrheit`: `ergebnisBestaetigt` ist dieselbe Rechnung wie `mehrheit`). `Laienrichter.zuEntheben` 5 von 5 getötet. Die übrigen Definitionen sind unverändert.

**Offen:** VwGH, VfGH und die nicht gesichteten Treffer; BGBl. I Nr. 50/2025, 140/1997 und 98/2001 im Volltext; Gate und Vollbau.

## Gate

Volles Gate am 23. Dezember 2026 auf `7c80d39e` (EheG Paket 1, JN Paket 1 und PR #1306 gemeinsam): alle 18 Spalten 0, Negativkontrollen eingeschlossen.
