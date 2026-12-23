# Review LiegTeilG, Paket 1 (Stand b480bb29)

Ohne Bau, Mutation und Gate (Vorgabe wegen VM-Last). Pfade sind relativ zu `AustrianLawLean/`.
Anzahl: Klasse 1: 5, Klasse 2: 6, Klasse 3: 3, Klasse 4: 8.

## Befunde

### Klasse 1 (falsches Recht)

1. **§§ 17, 18 alte Fassung** (`10001787/p15`, Fassung 1961 bis 2008), `LiegTeilG/Anlagenverfahren.lean:198-213` (`alteDurchfuehrung`, `alte_wertgrenze`). Falsch: Die Funktion verwendet die heutige Ziffernfolge des § 15. In `NOR12023820` waren Z 1 die zur Anlage verwendeten Teile, Z 2 die Teile aufgelassener Straßenkörper und Gewässerbette und Z 3 die Grundstücksreste; die Wertgrenze galt für Z 1 und 2, ohne Grenze gingen nur die Reste (Z 3), wenn keine neue Einlage nötig war. Die Funktion lässt aufgelassene Teile bei jedem Wert durch (99 999 Euro: `some .ja`) und behandelt die Reste nach der Wertgrenze. Richtig: die Fälle Z 1/Z 2 (Grenze) und Z 3 (ohne Grenze) trennen; den Ausgleich durch Wertsteigerung (§ 18 Abs 3 alt) nur für Z 1 anwenden.
2. **§ 2 Abs 1 Satz 2** (`10001787/p2/abs1/satz2`), `LiegTeilG/Teilungsplan.lean:152-161` (`planzahlZulaessig`, `ein_plan_je_antrag`). Falsch: Der Satz „nur die Durchführung eines Plans“ kam erst mit BGBl. I Nr. 30/2012 (1. 5. 2012); die Fassung 2009 bis April 2012 (`NOR40099956`) hat nur Satz 1. Die Funktion gibt für 2009 bis April 2012 `nein` (der Satz beweist es für den 1. 1. 2009). Richtig: `nein` erst bei `fassungGilt .p2 = .novelle2012`, davor `offen`; Grenztage 30. 4. und 1. 5. 2012.
3. **§ 4 Abs 1, Veräußerungsverbot** (`10001787/p4/abs1`), `LiegTeilG/Abschreibungsverfahren.lean:163-171` (`aufforderungEinleitbar`, `aufforderung_einleitung`; dazu Kopf Zeile 45). Falsch: Stütze ist RS0018219 (5 Ob 22/76, SZ 49/125). Diese Entscheidung hat der OGH in 5 Ob 100/93 (SZ 66/180) ausdrücklich aufgegeben („Die gegenteilige Entscheidung SZ 49/125 … kann daher nicht aufrecht erhalten werden“); RS0018219 trägt 5 Ob 100/93 als gegenteilig. Das Aufforderungsverfahren kann trotz Verbots nach § 364c ABGB eingeleitet werden, der Verbotsberechtigte ist als Buchberechtigter aufzufordern. `Aufforderung.lean` zitiert dafür selbst RS0018226 aus 5 Ob 100/93: zwei Antworten im selben Paket. Richtig: die Sperre und den Satz streichen.
4. **§ 20 Abs 2 Satz 1** (`10001787/p20/abs2/satz1`), `LiegTeilG/Einspruchsverfahren.lean:317-327` (`haftet`, `haftung_ausgaenge`), Spannungen ab Zeile 55. Falsch: fehlendes Verschulden ergibt `nein`. RS0066358 (7 Ob 626/77) legt den alten § 20 aus, dessen Wortlaut auf die Grundsätze des Schadenersatzes verwies; der heutige Abs 2 (BGBl. I Nr. 100/2008) nennt kein Verschulden, die ErlRV zur GB-Novelle 2008 sprechen von einer „besonderen Schadenersatzbestimmung“ und nennen kein Verschulden. Eine neuere Entscheidung fand ich nicht. Richtig: ohne Verschulden höchstens `offen`; die Spannung entsprechend fassen (sie ist auch sprachlich schwer verständlich).
5. **§ 3 Abs 1, Nacherbe** (`10001787/p3/abs1`), `LiegTeilG/Abschreibungsverfahren.lean:104-113` (`zustimmungEntbehrlich`, `miteigentuemer_und_nacherbe_stets`). Falsch: `.nacherbe => .nein` („stets“). RS0132926, im selben Dateikopf zitiert, verlangt Genehmigung der Substitutionsbehörde **oder** Zustimmung des Nacherben. Richtig: die Genehmigung als Eingabe (mit ihr entbehrlich, ohne sie `nein`). Der Teil zu den Miteigentümern (RS0131185) stimmt.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

6. **§ 15 vor 2009** (`10001787/p15/z2`, `z3`), `LiegTeilG/Anlagenverfahren.lean:110-126`. Falsch: `.aufgelassen` ergibt für jeden Tag `ja`; die alte Z 2 erfasste nur Teile, die bei Herstellung einer solchen Anlage aufgelassen wurden. Auch die Eigentumsübertragung bei Resten ist erst 2009 dazugekommen (vgl. RS0118784). Richtig: vor 2009 `offen`, oder die Bedingung als Eingabe.
7. **§ 34** (`10001787/p34/t1`), `LiegTeilG/Uebergangsrecht.lean:297-316` (`aufAnhaengige`). Falsch: § 34 nennt nur Straßen-, Weg- und Wasserbauanlagen, Eisenbahn erst § 8 der Verordnung 1944; die Funktion kennt keine Anlagenart und sagt auch für Eisenbahnfälle unter der Stammfassung `ja`. Richtig: Anlagenart als Eingabe.
8. **§ 19 Abs 2** (`10001787/p19/abs2/satz1`), `LiegTeilG/Anlagenverfahren.lean:237-246` (`kuratorBestellen`). Falsch: Bei unbekanntem Empfänger ohne vorherige Äußerung des Antragstellers ergibt sich `nein` (Satz `zustellung19`), als wäre kein Kurator zu bestellen; die Gelegenheit zur Äußerung ist nur ein vorgeschalteter Schritt. Richtig: in diesem Zustand `offen` („noch nicht“) oder die Anhörung als eigenes Ergebnis.
9. **§ 6 Abs 2 Satz 1 und 3** (`10001787/p6/abs2`), `LiegTeilG/Abschreibungsverfahren.lean:80-81`. Falsch: als nicht modellierbar markiert, Begründung ist das Modell („hat keinen Eingang“). Keine Erstreckung und keine Wiedereinsetzung sind klare Rechtsfolgen. Richtig: je eine Funktion mit `nein`.
10. **§ 18 vor 2009** (`10001787/p18/t1/satz1`, `satz2`), `LiegTeilG/Anlagenverfahren.lean:174-195` (`beschlussGrundlage`, `nachweisNoetig`). Falsch: kein Tag als Eingabe, obwohl § 18 bis 2008 ganz anders lautete (Wertgrenze); die Funktionen antworten stillschweigend nach neuem Recht. Richtig: Tag aufnehmen, davor `offen`.
11. **§ 28 Abs 3 und 4** (`10001787/p28/abs3`), `LiegTeilG/Grundkataster.lean:135-137` (`fristUeberschritten`), Annahme ab Zeile 57. Falsch: Es gilt die Freitagsregel des Grundbuchsverfahrens (Karfreitag `offen`), obwohl Abs 4 auf das Außerstreitverfahren verweist: § 23 Abs 1 AußStrG, § 126 Abs 2 ZPO. Danach verschiebt auch der Karfreitag das Ende; Frist bis 3. 4. 2026, erfüllt am 7. 4. 2026, ist nicht überschritten, die Funktion gibt `offen`. Richtig: die Regel des § 126 Abs 2 ZPO anwenden (Stand vor AußStrG 2005 gesondert `offen`).

### Klasse 3 (schwacher Satz)

12. `LiegTeilG/Gesetzeskopf.lean:42-60` (`liegteilg_kopf`): Der Satz wiederholt nur die eben definierten Konstanten; das Modul trägt keine Rechtsfolge. Richtig: streichen oder als reine Metadaten ohne Satz führen.
13. `LiegTeilG/ZweiGerichte.lean:138-139` (`wirktNachAbschreibung`): gibt die Eingabe zurück („fällt unter § 3“). Richtig: die Voraussetzungen des § 3 als Eingaben oder die Stelle an `zustimmungEntbehrlich` anschließen.
14. `LiegTeilG/Uebergangsrecht.lean:193, 374` (`verfahrensrecht39`, `neuesAbhandlungsrecht`): Kein anderes Modul ruft sie auf; `Grundkataster.fristSetzen` nimmt stattdessen einen Bool (`Grundkataster.lean:109-112`), § 39 Abs 5 wirkt in keiner fachlichen Funktion. Richtig: anschließen.

### Klasse 4 (Prosa)

15. `LiegTeilG/Uebergangsrecht.lean:12`: „`fassungGilt` ist die einzige Stelle“ stimmt nicht (siehe Zusatzfrage 1). Richtig: „jeder Datumsvergleich läuft über `neuesRecht`“.
16. `LiegTeilG/Uebergangsrecht.lean` (Kopf, Annahmen): Art XLI Z 6 der WGN 1989 (BGBl. Nr. 343/1989: die neue Strafhöhe des § 28 gilt für Verhalten nach dem 31. 7. 1989) fehlt; sie steht nicht in der konsolidierten Fassung. `grenze28` rechnet gleich, stützt sich aber nur auf Fassungsdaten. Richtig: nennen.
17. `LiegTeilG/Abschreibungsverfahren.lean:53`: RS0066239 gegen RS0131185 ist keine offene Spannung; RS0066239 führt 5 Ob 128/16h selbst als gegenteilig. Richtig: als überholt bezeichnen.
18. `LiegTeilG/Anlagenverfahren.lean:44`: RS0017895 (Mitübertragung ausgeschlossen) steht ohne Hinweis, dass er das alte Recht betrifft und dem neuen § 16 (`dienstbarkeitMituebertragen`) widerspricht. VwGH 2008/06/0016 erging ebenfalls zum alten Recht. Richtig: kennzeichnen.
19. `LiegTeilG/Grundkataster.lean` (§ 26): Das RIS vermerkt, § 26 sei für das automationsunterstützte Grundbuch gegenstandslos (§ 2 Abs 2 GUG). Das Modul rechnet ihn ohne diesen Hinweis. Richtig: nennen.
20. `Fragen/Grundstuecksteilung.lean:71-79` (Straße): Die Antwort nennt nur den Einspruch. Es fehlen der Rekurs gegen den Beschluss nach § 18 (§ 32) und der Ersatzanspruch nach § 20 Abs 2; Stand und Annahmen stehen nicht ausdrücklich da. Wer den Grund „nur dieser trägt den Einspruch“ liest, hält die übrigen Mängel für unrügbar. Richtig: beide Wege ergänzen.
21. `Fragen/Grundstuecksteilung.lean:81-90` (Geometer): Dienststellen und Agrarbehörden dürfen nur innerhalb ihres Wirkungsbereiches verfassen (§ 1 Abs 1 Z 3, 4), das fehlt. „Bescheinigung … nach Landesrecht“ ist falsch bezogen: Die Planbescheinigung ist bundesrechtlich (§ 39 VermG). Richtig: ergänzen und trennen.
22. `LiegTeilG/Aufforderung.lean:128-133` („Nicht modelliert“): sagt weiter, §§ 15, 23 bis 26, 28 Abs 3 und 32 seien nicht modelliert; das Paket modelliert sie jetzt. Richtig: auf die neuen Module verweisen.

## Werkzeuge

* **stellen** (`--streng`, alle LiegTeilG-Module): „83/83 Absätze, 138/138 Sätze zugeordnet; 0 Fehler, 0 Warnungen“.
* **hinweise:** „0 Fehler, 0 Hinweise; Rechtssatz-Zitate 29 geprüft, 25 nicht prüfbar (kein Text im Zwischenspeicher)“. Nichts einzustufen. Befunde 3 bis 5 liegen außerhalb dessen, was das Werkzeug prüft.
* **mutiere:** nicht ausgeführt (VM-Last). Der Paketbericht nennt 546/510/508, 2 überlebt, 36 ungültig; nicht nachgeprüft. Ein MUTBERICHT wurde nicht übergeben.

## Satz für Satz

| Paragraf | Ergebnis |
|---|---|
| § 1 | ok; Verfasser abschließend, ohne Plan `nein`; Frage: Bef. 21 |
| § 2 | Abs 1 Satz 1, Abs 2 ok; Abs 1 Satz 2: Bef. 2 |
| § 3 | Abs 1: Bef. 5; Abs 2, 3 ok; Abs 4 nicht modelliert (begründet) |
| § 3a | ok |
| § 4 | Abs 1: Bef. 3; Abs 2 bis 4 ok |
| § 5 | ok |
| § 6 | Abs 2 Satz 2 ok (beide Lesarten, `offen`); Satz 1, 3: Bef. 9 |
| §§ 7 bis 12 | ok |
| § 13 | ok (Wortlaut 2009 passt zu `Abschreibung`) |
| § 14 | ok |
| § 15 | Bef. 6 |
| § 16 | ok; Bef. 18 |
| §§ 17, 18 alt | Bef. 1, 10 |
| § 19 | Abs 1 ok; Abs 2: Bef. 8 |
| § 20 | Abs 1 ok; Abs 2: Bef. 4 |
| §§ 21, 22, 23, 24 | ok |
| § 25 | Abs 1: Bef. 13; Abs 2 ok |
| § 26 | Bef. 19 |
| § 28 | Abs 1, 2 ok; Abs 3: Bef. 11 |
| §§ 31 bis 33 | ok |
| §§ 34 bis 39, Artikel, VO 1944 | Bef. 7, 14 bis 16; sonst ok |
| Gesetzeskopf | Bef. 12 |

## Eigene Mutanten

Nicht ausgeführt (VM-Last).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Zusatzfragen

### 1. Übergangsrecht

| Regel | Anknüpfendes Ereignis | Stichtag, Grenztage | Gerechnet in | Urteil |
|---|---|---|---|---|
| Stammfassung | Tag | 6./7. 4. 1930 (aus RIS-Feld) | `aufgehobenDurch36` | ok, als Annahme genannt |
| VO 1944, §§ 7, 8 | schon vorher geltend / Tag; anhängiger Fall | November 1944 | `sonderbestimmungenImGebiet`, `aufAnhaengige` | ok; Bef. 7 betrifft § 34 |
| 1961, Art II | Vornahme der Abschreibung | 30. 6./1. 7. 1961 | `zaehltNachArt2` | ok |
| 1969 (§ 2 Abs 2) | Antrag | 31. 12. 1968/1. 1. 1969 | `maengel2` | Ereignis ist Lesart |
| 1975 (§ 1) | Tag | 30. 6./1. 7. 1975 | `durchfuehrbarGrund` | BGBl. 238/1975 nicht gelesen |
| WGN 1989, §§ 13, 17, 18 | Tag | 31. 7./1. 8. 1989 | `grenze13`, `grenze17` | keine eigene Übergangsregel gefunden |
| WGN 1989, § 28 (Art XLI Z 6) | Verhalten | nach 31. 7. 1989 | `grenze28` | Ergebnis richtig, Regel fehlt (Bef. 16) |
| BGBl. I 140/1997, Art XXXII Z 16 (§ 28) | Verhalten | 31. 12. 1997/1. 1. 1998 | `neueStrafeFuerVerhalten`, `grenze28` | ok; für §§ 13, 17, 18 keine eigene Regel |
| BGBl. I 98/2001 (Euro) | Tag bzw. Verhalten | 31. 12. 2001/1. 1. 2002 | `grenze*` | keine LiegTeilG-Übergangsregel; für § 28 als Annahme genannt |
| BGBl. I 112/2003, Art XXXII § 8 | Abhandlung erstmals anhängig | 31. 12. 2004/1. 1. 2005 | `neuesAbhandlungsrecht` | richtig, aber nicht angeschlossen (Bef. 14) |
| § 39 Abs 2 | Tag | 31. 12. 2008/1. 1. 2009 | `fassungGilt` | ok |
| § 39 Abs 3 | Bescheinigung | wie oben | `ganzheitsgebotFuerPlan` | ok |
| § 39 Abs 4 | Speicherung | wie oben | `altesRechtPlan` | ok |
| § 39 Abs 5 | Einlangen des Anmeldungsbogens, Entscheidung | wie oben | `verfahrensrecht39` | ok, nicht angeschlossen (Bef. 14); RS0127788 passt |
| § 39 Abs 6 | keines genannt (Antragstag, Lesart) | 30. 4./1. 5. 2012; § 3a 31. 10./1. 11. 2012 | `fassungGilt` | ok |
| § 39 Abs 7 | wie oben | 30. 6./1. 7. 2013 | `fassungGilt` | ok |

§ 39 Abs 1 bis 7 stimmt im Kopf mit dem RIS-Wortlaut. BGBl. 39/1955, 306/1968, 238/1975, 480/1980 habe ich nicht im Bundesgesetzblatt gelesen (nur konsolidiert); 2008/100, 2012/30, 2013/190 ebenfalls nicht als PDF (deren Übergang steht in § 39).
**Entscheidet nur eine Funktion?** Nein. Neben `fassungGilt` entscheiden `neuesRecht` (direkt in `Teilungsplan`), `ganzheitsgebotFuerPlan`, `altesRechtPlan`, `verfahrensrecht39`, `grenze13/17/28`, `neuesAbhandlungsrecht`. Alle Vergleiche laufen aber über `neuesRecht`.

### 2. §§ 7 und 8 der VO 1944
Das RIS führt sie weiter als geltend; sie sind durch eigene Schlüssel sauber vom Stammgesetz getrennt. § 8 ist als Regel für damals anhängige Fälle praktisch erschöpft. Der in §§ 7/8 genannte § 22a ist seit 2009 aufgehoben.

### 3. §§ 1, 2, 3a
Verfasser und „ohne Plan nie“ stimmen. Alter und Ausnahmen der Bescheinigung nach § 39 VermG sowie das Verhältnis zum Grenzkataster sind nicht modelliert (anderes Gesetz, so deklariert). Fehler: Bef. 2 und 21.

### 4. §§ 3 bis 14, 20
Lastenfreiheit, Aufforderung, Einspruch, Wertgrenze (2 000 Euro, einschließlich, höchstens 5 Prozent, fünf Jahre) passen zu `Abschreibung`; Gründe sind nicht nötig (`hemmt` verlangt keine). Widerspruch zum älteren Modul beim Veräußerungsverbot: Bef. 3. Außerdem Bef. 5.

### 5. §§ 15 bis 22 und § 20 Abs 2
Verschulden hält nicht als tragende Bedingung (Bef. 4). Weitere: Bef. 1, 6, 8, 10. Antragsrecht und Bestätigung der Vermessungsbehörde ohne Befund.

### 6. Frist des § 28 Abs 3
Richterliche Frist im Außerstreitverfahren: §§ 126 ZPO, 23 AußStrG, nicht Art 5 EuFrÜb in der Grundbuchsrechtsprechung. Unterschied nur an Karfreitagen (und vor 1983 nach der gewählten Funktion): Bef. 11. § 126 ZPO habe ich nur in der geltenden Fassung gelesen. Strafhöhen: 500 Euro ab 2002, 6 500 S ab 1998, 5 000 S ab 1. 8. 1989, davor 3 000 S (laut WGN 1989); das Modell gibt davor `none`, was ehrlich ist. Entsprechend §§ 13 (7 500 S), 17/18 (30 000 S) davor.

### 7. Fristen
30 Tage ab Zustellung, Tag der Zustellung zählt nicht, Postlauf als zwei Lesarten mit `offen`: ohne Befund. Zwei Jahre (§ 5 Abs 2) und die Verjährung des § 20 Abs 2 hat der ältere Teil; nicht neu geprüft. „Keine Erstreckung, keine Wiedereinsetzung“ hat Rechtsfolge: Bef. 9. § 28: Bef. 11.

### 8. @nicht-modelliert
Berechtigt: Sprachklausel, Art XXXII Z 1 lit a bis c und Satz 1, Z 16 Satz 2, Zustellverweis § 6 Abs 1. Vertretbar, aber uneinheitlich: Verständigungspflichten (§ 3 Abs 4, § 7 Abs 1 Satz 2, § 13 Abs 2 Satz 3) gelten als folgenlos, während § 4 Abs 2 modelliert ist und RS0060791 den Verständigten ein Rekursrecht gibt. Nicht berechtigt: § 6 Abs 2 Satz 1 und 3 (Bef. 9).

### 9. Die zwei neuen Fragen
Kern richtig; Lücken: Bef. 20 und 21. Einen Widerspruch zu den älteren Fragen der Datei fand ich nicht.

### 10. Rechtsprechung
RS0018219 ist überholt (Bef. 3), RS0066239 ebenfalls (Bef. 17), RS0017895 betrifft altes Recht (Bef. 18), RS0066358 alte Fassung (Bef. 4), RS0132926 widerspricht der Funktion (Bef. 5). 5 Ob 20/76 betrifft §§ 15 ff alt (nur rechtliche Änderungen genügen nicht) und sagt nichts zu Art II 1961. Die Spannung RS0066239/RS0131185 ist keine echte.

### 11. Häufige Fehler
Umkehrschluss/`nein` statt `offen`: Bef. 2, 4, 5, 8. Funktion ohne Tatbestand: Bef. 7, 13. Stillschweigende Vorgabe: Bef. 6, 10. Zwei Antworten: Bef. 3. Ohne Rechtsinhalt: Bef. 12. Doppelte Satznamen innerhalb der LiegTeilG-Module: keine gefunden.

### 12. zitate_gate
Exit 0; „1561 Fehlzitate in 435 Dateien (Bestand 1581)“, 132 Dateien ohne Text offline übersprungen. Keine Datei über ihrem Bestand.

### RIS-Schreibfehler (nur genannt)
§ 28 Abs 1 „auzuweisen“; Art II 1961 „Liegenschaftteilungsgesetzes“; RS0117697 „Eigentümsübertragung“.

## Nicht geprüft

* Bau, Mutation, Gate, eigene Mutanten.
* BGBl 39/1955, 306/1968, 238/1975, 480/1980 und die Novellen nach 2003 als Kundmachung.
* Die älteren Teile von `Aufforderung` und `Abschreibung` (nur Stellen-Verweise geändert) außer im Zusammenhang der Fragen.
* Landesrecht, VermG, Grundbuchsverfahren außerhalb der zitierten Bestimmungen.
* 25 Rechtssatz-Zitate, die das Werkzeug mangels Zwischenspeicher nicht prüft, nur soweit oben genannt.

## Behebung

Geprüft am Normtext (RIS) und, wo genannt, am Entscheidungs- oder Kundmachungstext. Alle 22 Befunde trugen.

1. §§ 17, 18 alt: `alteDurchfuehrung` rechnet mit den Ziffern der alten Fassung (`NOR12023820`, `NOR40021879`); Grenze für Z 1 und 2, Reste (alt Z 3) ohne, Ausgleich nur für Z 1.
2. `planzahlZulaessig`: `nein` erst ab 1. 5. 2012, Grenztage 30. 4. und 1. 5.
3. Sperre gestrichen (`aufforderungEinleitbar` entfällt), RS0018219 als aufgegeben geführt; 5 Ob 100/93 im Volltext gelesen.
4. `haftet`: ohne Verschulden `offen`; Spannung neu gefasst.
5. Nacherbe: Genehmigung der Substitutionsbehörde als Eingabe.
6. `Grundstueck.rest`/`.aufgelassen` mit Eingaben; was die alte Liste nicht nennt, ist vor 2009 `offen` (RS0118784 genannt).
7. `aufAnhaengige` mit `Anlagenart`; § 34 bei Eisenbahn `offen`.
8. `kuratorBestellen` mit dem Zustand `aeusserungAusstehend`.
9. `einspruchRechtzeitigTrotzGesuch` an die Einspruchsfrist angeschlossen (Schlüssel § 6 Abs 2 Satz 1 und 3).
10. `beschlussGrundlage` und `nachweisNoetig` mit Tag, vor 2009 `offen`.
11. `fristUeberschritten`: § 126 ZPO und Art 5 (Art 1 Abs 1 lit a erfasst gerichtliche Fristen), nur bei Übereinstimmung; vor 2012 `offen`. Damit ist der Karfreitagsfall ohne Entscheidung zur Notifikation `offen`.
12. Satz und Konstanten gestrichen, § 0 ist reiner Text (kein Schlüssel braucht die Konstanten).
13. `wirktNachAbschreibung` hängt an `zustimmungEntbehrlich` (§ 3).
14. `verfahrensrecht39` über `durchfuehrungOhneZustimmung`, `neuesAbhandlungsrecht` über `fristSetzen` angeschlossen.
15. Satz zu `fassungGilt` berichtigt.
16. Art XLI Z 6 WGN 1989 genannt (BGBl. Nr. 343/1989 gelesen).
17. RS0066239 als überholt bezeichnet.
18. RS0017895 und VwGH 2008/06/0016 als altes Recht gekennzeichnet.
19. Vermerk ‚gegenstandslos‘ (§ 2 Abs 2 GUG) bei § 26.
20. Frage zur Straße: Rekurs (30 Tage) und Ersatzanspruch mit Fristen, Stand und Annahme.
21. Frage zum Plan: Wirkungsbereich, Planbescheinigung nach § 39 VermG als Bundesrecht.
22. ‚Nicht modelliert‘ in `Aufforderung` verweist auf die neuen Module.
