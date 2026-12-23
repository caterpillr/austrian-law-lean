# Zweitlesung AußStrG Paket 3 (§§ 81 bis 100), Stand 23. Dezember 2026

Hinweis: Bericht eines KI-Agenten; der Stand der Befunde steht im Abschnitt „Erledigung“.

Gegenstand: `git diff f7be4ae2...HEAD`. Gelesen: die vier neuen Module, `Geltung`, die neuen Fragen, der Gesetzestext der §§ 81 bis 100, die Übergangsparagraphen und Vorfassungen vom RIS. Nichts gebaut, nichts mutiert, am Stand nichts geändert. Keine Rechtsauskunft.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 83 Abs 5 Satz 1, § 203 Abs 8** (`20003047/p83/abs5/satz1`; `AussStrG/Abstammungsverfahren.lean:279`, Test ab Zeile 448). `nachDreissigJahren83` prüft nur den Verfahrenstag. Bei Rechtskraft am 1. Juni 1996 antwortet es `some .besteht`, und der Test behauptet das. § 203 Abs 8: „Die Bestimmungen über das Abänderungsverfahren (§§ 72 bis 77) sind nur dann anzuwenden, wenn das Datum der Entscheidung erster Instanz, deren Abänderung beantragt wird, nach dem 31. Dezember 2004 liegt.“ Richtig: Datum der Entscheidung erster Instanz als Eingabe (bis 31. Dezember 2004 kein Ergebnis), Tests mit Daten ab 2005.

2. **§ 90 Abs 1 Z 1** (`20003047/p90/abs1`; `AussStrG/Adoptionsverfahren.lean:318`). `anhoerung90` gibt für das minderjährige Kind immer `.besteht`. Die Anhörung gilt aber „unter sinngemäßer Anwendung des § 105“, und § 105 Abs 2 sagt: „Die Befragung hat zu unterbleiben, soweit durch sie oder durch einen damit verbundenen Aufschub der Verfügung das Wohl des Minderjährigen gefährdet wäre oder im Hinblick auf die Verständnisfähigkeit des Minderjährigen offenbar eine überlegte Äußerung zum Verfahrensgegenstand nicht zu erwarten ist.“ Beim adoptierten Säugling ist die Antwort also falsch. Richtig: die beiden Ausnahmen als Wertungen (dazu § 105 Abs 1 Satz 2, Anhörung durch andere). Der Paketbericht führt nur § 104 als nicht modelliert, § 105 fällt still weg.

3. **§ 91d, § 100 mit § 91a Abs 1, § 97 Abs 1** (`AussStrG/AuslandsAnerkennung.lean:210`). Ist der Vorrang offen (`andersBestimmt = .offen`) und die Entscheidung nicht rechtskräftig oder liegt ein Grund vor, gibt `ergebnis` trotzdem `.nichtAnerkannt`. Der Test `ausstr_anerkennung_vorrang` hält das fest. Gilt die andere Regel, sind die §§ 91a ff bzw. 97 ff „nicht anzuwenden“, und deren Voraussetzungen können andere sein. Richtig: bei offenem Vorrang immer `.offen`.

4. **§ 87 Abs 2 Satz 2** (`20003047/p87/abs2/satz2`; `AussStrG/Adoptionsverfahren.lean:208`). `widerrufAdressat87 false true .vermittelndeStelle` gibt `.nichtGeregelt`, mit der Begründung ‚Ohne anhängiges Verfahren regelt Abs 2 nichts‘. Nur Satz 1 setzt ein anhängiges Verfahren voraus. Satz 2 sagt: „Wurde die Zustimmung vor einer die Adoption vermittelnden Stelle abgegeben oder dieser übergeben, so kann der Widerruf auch dieser gegenüber erklärt werden.“ Richtig: `.besteht`, unabhängig von der Anhängigkeit.

5. **§ 94 Abs 3 Satz 1** (`AussStrG/Eheverfahren.lean:92` und `:196`, `Fragen/Ausserstreit.lean:68`). Das Modul erklärt ‚Rechtskraft‘ als ersten Tag der Wirkung nach `Rechtskraft.wirktAb`. `wirktAb` gibt bei Rechtsmittelverzicht nach mündlicher Verkündung die Zustellung (§ 43 Abs 4). Für die Zurücknahme zählt aber die formelle Rechtskraft. OGH 2 Ob 181/06s (13. Februar 2007): »Zusammenfassend ist daher davon auszugehen, dass auch nach § 94 Abs 3 AußStrG nF eine Zurücknahme des Scheidungsantrags nur bis zur formellen Rechtskraft des Scheidungsbeschlusses möglich ist«. Wer der Anleitung folgt, bekommt zwischen Verzicht und Zustellung `.besteht`. Die Frage nennt als Ausschluss nur den Verzicht ‚auf Rechtsmittel und Zurückziehung‘. Verzichten beide wirksam (Vereinbarung schriftlich) nur auf Rechtsmittel, tritt die formelle Rechtskraft ebenfalls ein. Richtig: `zuruecknahme94` und `wirkungslosBeiTod94` mit verschiedenen Zeitpunkten dokumentieren (formell gegen Zustellung) und die Frage ergänzen.

### Klasse 2 (fehlende Stelle, fehlender Tatbestand, unehrlicher Ergebnistyp)

6. **§§ 93 bis 99 und eingetragene Partnerschaft** (alle vier Stellen: Module, Fragen, Paketbericht). § 43 Abs 1 Z 2 EPG ordnet die sinngemäße Anwendung an von „§§ 93 bis 98 und 99 Außerstreitgesetz“. Das Modell schweigt dazu. `vertretung93 .andere` gibt für die einvernehmliche Auflösung einer Partnerschaft `.nichtGeregelt`. § 100 nennt Z 2 nicht. Richtig: Partnersachen in den Eingaben mitführen oder mindestens im Kopf und bei den Fragen nennen.

7. **§ 93 Abs 1, §§ 4 bis 6** (`AussStrG/Eheverfahren.lean:138`). `vertretung93` hat keine Instanz. `.selbst` ergibt `.besteht` auch für den Revisionsrekurs, wo § 6 Vertretungspflicht anordnet; `Vertretung.vertretungspflicht6 .revisionsrekurs` antwortet also auf dieselbe Frage anders. Ein Notar ist nach § 93 ausgeschlossen, nach § 6 Abs 2 in ‚sonstigen‘ Sachen zugelassen; wie die beiden zusammenspielen, sagt das Modul nicht. Richtig: Instanz als Eingabe. Nebenbei: `doppelvertretung93` (Zeile 147) hat keine Angelegenheit und behandelt ein unbekanntes Einlangen (`none`) still als ‚nach 2004‘.

8. **§ 91a Abs 3** (`AussStrG/AuslandsAnerkennung.lean:210` und `:253`). `ergebnis` kennt Abs 3 nicht und gibt `.anerkannt`, auch wenn `verweigerungWegenZustimmung` für dieselbe Lage ‚zu verweigern‘ sagt. Richtig: Antrag und verletzte Zustimmungsrechte in `ergebnis` aufnehmen oder das Ergebnis ausdrücklich auf Abs 2 beschränken.

9. **§ 84 Abs 2 Satz 1** (`AussStrG/Abstammungsverfahren.lean:108`, `:309`, `:316`, `:321`). Die Annahmen behaupten, Abs 2 setze das materielle Erfordernis der vorherigen Nichtabstammung voraus, ‚(Eingabe)‘. Diese Eingabe gibt es nicht. `verbindungZulaessig84` antwortet `.ausgeschlossen` auch dort, wo Z 1 gar nicht gilt. Richtig: Tatbestand als Parameter. § 84 Abs 3 Satz 1 (Pflicht zur Verbindung) ist als Stelle belegt, gerechnet wird aber nur Satz 2.

10. **§ 85 Abs 3 Satz 1** (`AussStrG/Abstammungsverfahren.lean:374`). `unmittelbarerZwang85` kennt weder die Mitwirkungspflicht noch die Art der Probe. Bei ernster Gefahr (keine Pflicht) und nicht verletzender Methode gibt es `.besteht`; ebenso für Körperflüssigkeiten, obwohl der Satz nur „Gewebeproben“ nennt. Richtig: Pflicht (Ergebnis von `mitwirkungspflicht85`) und Probenart als Eingaben.

11. **§ 95 Abs 1 Satz 2 und 3** (`AussStrG/Eheverfahren.lean:232`). `erstreckungWegenBeratung95` hat den Tatbestand des Satzes 1 nicht (nicht vertreten, nicht beraten). Auch der anwaltlich vertretenen Partei wird die Gelegenheit zugesprochen. Richtig: beide Eingaben wie in `hinweisPflicht95`.

12. **§ 87, § 204 Abs 1** (`AussStrG/Adoptionsverfahren.lean:179` und `:221`). Widerruf und Verwendbarkeit haben kein Erklärungsdatum und gelten damit auch für Zustimmungen vor 2005. OGH 6 Ob 179/05z (15. Dezember 2005): »Da der Adoptionsvertrag aber vor dem 1. 1. 2005 abgeschlossen wurde, ist hier diese Bestimmung noch nicht anzuwenden (§ 204 Abs 1 AußStrG neu).« Richtig: wie `zustimmungsform86` mit `nurAb inkrafttreten`. Praktisch kaum noch relevant.

13. **Frage ‚Antrag zurückziehen‘, § 94 Abs 3** (`Fragen/Ausserstreit.lean:68`). Es fehlen die Folgen, nach denen Laien fragen. Nach RS0106968 (im Modul zitiert, zum alten Recht) verliert mit der Zurücknahme auch der Scheidungsfolgenvergleich seine Wirksamkeit. Der Tod vor Rechtskraft macht den Beschluss ebenfalls wirkungslos (§ 94 Abs 3 Satz 3). Auch der andere Ehegatte kann zurücknehmen. Richtig: drei Sätze ergänzen.

14. **Schnittstelle zu Paket 2** (`AussStrG/Rekurs.lean:145`, `:209`; `AussStrG/Beschluesse.lean:242`). Der Bericht nennt nur `rekursRechtzeitig46`. Auch `beantwortungsfristEnde48` gibt für Anerkennungssachen 14 Tage statt ein oder zwei Monate. Eine Rechtzeitigkeitsprüfung (Postlauf) für die Sonderfrist gibt es nicht. `begruendungEntbehrlich` (§ 39 Abs 4) sagt bei gleichgerichteten Anträgen ‚entbehrlich‘, also gerade bei der einvernehmlichen Scheidung, obwohl § 96 Abs 2 bzw. § 83 Abs 5 Satz 2 die Begründung verlangen. Richtig: in den Modulen von Paket 2 auf §§ 83, 91b, 96, 98 verweisen.

### Klasse 3 (schwacher Satz oder Test)

keine eigenständigen (der Test mit dem Datum 1996 gehört zu Befund 1, der Vorrangtest zu Befund 3).

### Klasse 4 (Prosa)

15. `AussStrG/Abstammungsverfahren.lean:290` und `AussStrG/Eheverfahren.lean:307`: Die Begründung entbehrlich macht § 39 **Abs 4**, nicht Abs 3.
16. `AussStrG/Geltung.lean:92`: ‚§§ 207c bis 207q‘, die Tabelle stützt sich inzwischen auch auf §§ 207a und 207r.
17. Paketbericht: ‚einen § 92 gibt es nicht‘. § 92 (Legitimation durch den Bundespräsidenten, `NOR40046720`) stand bis zu seiner Aufhebung im Gesetz (RIS-Fassung vom 1. Jänner 2014 gelesen). Richtig: ‚aufgehoben‘.
18. `verdraengt` (§ 91d): ‚offen‘ für Unionsrecht in Adoptionssachen. Der Anwendungsvorrang des Unionsrechts hängt nicht am Wortlaut des § 91d; die Lesart sollte das sagen. Praktisch ohne Fall, da kein EU-Rechtsakt zur Adoptionsanerkennung bekannt ist (nicht gesondert geprüft).

## Werkzeuge

* `stellen.py --streng` (vier Module und `Geltung`): 109/109 Absätze, 195/195 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py`: 0 Fehler, 0 Hinweise; 42 Rechtssatz-Zitate geprüft.
* `verify/zitate_gate.py`: 1556 Fehlzitate, Bestand 1581; keine Datei über ihrem Bestand (175 Dateien offline übersprungen).
* Mutation: nicht gelaufen (Vorgabe). Die Zahlen im Paketbericht sind nicht nachgeprüft.
* **Hinweis zum Werkzeug:** `saetze.py <NOR einer alten Fassung>` liefert ohne Dokument im Zwischenspeicher still den **heutigen** Text (bei `NOR40046721` samt Abs 4). Wer Vorfassungen so vergleicht, sieht keine Unterschiede.

## Zusatzfragen

### 1. Übergangsrecht

Maßgebendes Ereignis ist, wo nichts anderes steht, der Tag der Verfahrenshandlung. Grenztage: Vortag und Stichtag.

| Bestimmung | Regel | Ereignis | Vortag / Stichtag | gerechnet in | Urteil |
| --- | --- | --- | --- | --- | --- |
| § 199 Abs 1 | Inkrafttreten, auch anhängige Verfahren | Verfahrenstag | 31.12.2004 / 1.1.2005 | `Geltung.standAb` | richtig |
| § 203 Abs 7 | Rekurs: Entscheidung erster Instanz ab 2005 | Entscheidung | 31.12.2004 / 1.1.2005 | `rekursfristAnerkennung` (über `beginn`) | richtig |
| § 203 Abs 8 | Abänderung | Entscheidung erster Instanz | 31.12.2004 / 1.1.2005 | bei § 83 Abs 5 **nicht** | Befund 1 |
| § 203 Abs 9 | Kostenersatz | Anhängigwerden | 31.12.2004 / 1.1.2005 | `kostenersatz83`, `kostenersatz90` undatiert | nur heutige Lage, laut Kopf von `Geltung` |
| § 204 Abs 1 | alte Zustimmungen: altes Recht | Erklärung | 31.12.2004 / 1.1.2005 | `zustimmungsform86` | dort richtig; Befund 12 |
| § 204 Abs 2 | § 93 Abs 1 letzter Satz | Einlangen des Scheidungsantrags | 31.12.2004 / 1.1.2005 | `doppelvertretung93` | richtig |
| § 204 Abs 3 | Verzicht | Erklärung | 31.12.2004 / 1.1.2005 | `verzichtWirkung95` | richtig |
| § 207a | § 82 Abs 3, auch anhängige | Verfahrenstag | 13.1. / 14.1.2006 | `unterhaltAusserBetracht82` | richtig |
| § 207c | § 83 (Abs 5: § 74 Abs 5 statt Abs 4) | Verfahrenstag | 31.3. / 1.4.2009 | `nachDreissigJahren83` | Stichtag richtig |
| § 207e Satz 1 | §§ 90, 91a bis 91d | Verfahrenstag | 31.12.2009 / 1.1.2010 | `fassungAb` 90/3, `fassungAb91a` | richtig |
| § 207e Satz 2 | § 95 | Einbringung des Antrags | 31.12.2009 / 1.1.2010 | `hinweisPflicht95`, `erstreckung…` | richtig; `naechsterTermin95` undatiert |
| § 207i Abs 1 | § 89 | Verfahrenstag | 11.1. / 12.1.2013 | `haagerBescheinigung89` | richtig |
| § 207i Abs 3 | § 95 Abs 1a | Verfahrenstag | 31.1. / 1.2.2013 | `bescheinigungPflicht95` | richtig |
| § 207m Abs 1 | § 82 Abs 2, anhängige | Verfahrenstag | 30.6. / 1.7.2018 | `parteistellung82` | richtig |
| § 207m Abs 2 | §§ 88, 90 | Verfahrenstag | 25.4. / 26.4.2017 | `inkognitoBedingung88`, `anhoerung90` | richtig |
| § 207q | § 95 Abs 2 | Verfahrenstag | 13.7. / 14.7.2023 | `anleitung95` | richtig |
| § 207r | § 93 Abs 4 | Verfahrenstag | 31.8. / 1.9.2024 | `grundbuchsausfertigung93` | richtig |
| RIS (ohne ÜR) | § 95 Abs 3, Dachverband | Verfahrenstag | 31.12.2019 / 1.1.2020 | `krankenversicherung…` | richtig |

§§ 205, 206, 207, 207b, 207f, 207j, 207l, 207n, 207p berühren §§ 81 bis 100 nicht. Vorfassungen einzeln gelesen: `NOR40046709`, `40046710`, `40072365`, `40046711`, `40046714`, `40046716`, `40046721`, `40046723`, `40108865`, `40147049`, `40214646`. Sie tragen die Zeilen in `fassungAb`. § 95 Abs 1 lautete von 2005 bis 2009 ganz anders, Abs 2 Satz 2 ist seit 2005 gleich.

VfGH: Volltextsuche in den Entscheidungstexten nach den Normzitaten zu §§ 82, 85, 86, 88, 90, 93, 94, 95: 0 Treffer. Keine Aufhebung zu Abstammung, Adoption oder Ehe gefunden; § 92 ist, soweit ersichtlich, durch den Gesetzgeber entfallen (§ 207i Abs 2), nicht durch den VfGH.

### 2. §§ 81, 82

Antragsprinzip richtig. ‚Jedenfalls‘ Partei: Kind und betroffene Person; der andere Elternteil nur entscheidungsfähig und lebend; im Übrigen `.nichtGeregelt`, also kein falscher Umkehrschluss. Die Ausnahme zur potentiellen Erbin deckt OGH 2 Ob 114/14z (2. Oktober 2014, gelesen). Verfahrenshilfe richtig. § 81 passt zu `ABGB/VaterschaftAnerkenntnis`: § 145 ABGB regelt Form und Wirkung, § 81 Niederschrift und Übermittlung; kein Widerspruch.

### 3. §§ 83, 84

Beide Zurücknahmefiktionen mit den Voraussetzungen des Textes; der Hinweis in der Ladung als Voraussetzung ist eine offengelegte Lesart. ‚ohne Verzicht auf den Anspruch‘ ist keine eigene Ausgabe. Vergleich und Anerkenntnis richtig; § 17 ‚nur soweit‘ richtig (bei Volljährigen ausgeschlossen); Kosten richtig (Ersatz unter den Parteien). 30 Jahre: Befund 1. Begründung: Befunde 14, 15. § 84: Befund 9.

### 4. § 85

Mitwirkung und Gefahr richtig verknüpft. Zwang: Befund 10. Herausgabe als Befugnis richtig. Gelesen: OGH 2 Ob 97/25s (18. September 2025): Erforderlichkeit wie RS0131465. OGH 9 Ob 40/24h (17. Juli 2025): »Die Weigerung einer Partei, im Abstammungsverfahren mitzuwirken, ist nur dann gerechtfertigt, wenn sie sachlich ausreichend begründet ist.« Die Entscheidung nennt Zwang nur bei nicht verletzenden Methoden; der Paketbericht gibt sie richtig wieder. EGMR nur über das Zitat in 2 Ob 97/25s (Mizzi, Bsw 26111/02) gesehen, nicht im Volltext.

### 5. §§ 86 bis 91

Form, Vollmacht, Bezeichnung, Verzicht, Inkognito, Beschluss, Wirksamkeitstag und Tod entsprechen dem Text. Widerruf: Befunde 4 und 12. Anhörung: Befund 2. Zu `ABGB/Adoption` und `AdoptionWirkung` kein Widerspruch gesehen (Wirkung auf den Tag der Willenseinigung; der am Vertrag beteiligte Vertreter).

### 6. §§ 91a bis 91d, 97 bis 100

Gründe einzeln richtig: Kindeswohl nur bei Adoption; Gehör mit Ausnahme des offenkundigen Einverständnisses; Unvereinbarkeit; Zuständigkeit. Staatsanwalt nur bei Ehen. Vorrang: Befunde 3 und 18; Abs 3: Befund 8. Die Brüssel IIb-VO ist mit Nummer 2019/1111 richtig bezeichnet; Art 30 ist die Anerkennung. Das Modell nennt weder vollen Titel noch Geltungsbeginn (1. August 2022, aus Vorwissen, nicht an EUR-Lex geprüft); für ältere Verfahren gilt die Brüssel IIa-VO weiter, das steht nirgends.

Rekursfristen, von Hand nach § 23 mit § 126 Abs 2 ZPO, gleich wie `monatsfrist23` rechnet:

| Zustellung | 1 Monat | 2 Monate |
| --- | --- | --- |
| Fr 10.4.2026 | Mo 11.5. (10.5. Sonntag) | Mi 10.6. |
| Sa 31.1.2026 | Mo 2.3. (28.2. Samstag) | Di 31.3. |
| Di 3.3.2026 | Di 7.4. (Karfreitag, Ostern, Ostermontag) | – |
| Mi 1.4.2026 | Mo 4.5. (1.5. Feiertag) | Mo 1.6. |
| Di 14.7.2026 | Fr 14.8. | – |
| Mi 15.7.2026 | Mo 17.8. (15.8. Samstag und Feiertag) | – |
| Mo 31.8.2026 | Mi 30.9. | Mo 2.11. (31.10. Samstag) |
| Di 24.11.2026 | Do 24.12. (kein freier Tag nach ZPO) | – |
| Mo 30.11.2026 | Mi 30.12. | Mo 1.2.2027 (30.1. Samstag) |
| So 6.12.2026 | Do 7.1.2027 (6.1. Feiertag) | – |
| Di 29.12.2026 | – | Mo 1.3.2027 (28.2. Sonntag) |

Die zwei Monate nur für die nicht antragstellende Partei mit Auslandsaufenthalt und erster Beteiligungsmöglichkeit: richtig. `kalender2026` deckt nur 2026 und 2027.

### 7. § 93

Relative Anwaltspflicht und Verdrängung des § 4 richtig; Doppelvertretung und Abs 4 richtig. Verhältnis zu § 6 und Revisionsrekurs: Befund 7.

### 8. § 94

Säumnis eines Antragstellers, Rücknahme bis zur Rechtskraft, Wirkungslosigkeit kraft Gesetzes und Tod richtig. Rechtsmittelverzicht: Befund 5 (formelle Rechtskraft mit dem Verzicht, Auflösung erst mit Zustellung; OGH 2 Ob 181/06s).

### 9. §§ 95, 96

§ 95 Abs 1a gilt seit 1. Februar 2013. Abs 2 und 3 und § 96 richtig; Abs 1: Befund 11. Zu `EheG/Scheidung` kein Widerspruch (schriftliche Vereinbarung). OGH 1 Ob 72/19y (30. April 2019, gelesen) trägt die Aussage des Moduls zur Rechtsberatung.

### 10. Schnittstellen

`Abaenderungsantrag`: § 203 Abs 8 nicht mitbenützt (Befund 1). `Kostenersatz`: richtig eingebunden. `Rekurs`: Befund 14. `Rechtskraft`: bei der Auflösung richtig, bei der Zurücknahme nicht (Befund 5).

### 11. Rechtsprechung

Im Volltext gelesen: OGH 2 Ob 181/06s (RS0121724), 2 Ob 97/25s (RS0131465), 9 Ob 40/24h, 2 Ob 114/14z (RS0129793), 3 Ob 71/26a (RS0143812 bis RS0143815), 2 Ob 122/25t (RS0131454), 6 Ob 142/18b (RS0129863), 6 Ob 179/05z (RS0120375), 1 Ob 72/19y. Auszugsweise nach Stichworten: 9 Ob 66/22d, 9 Ob 49/21b, 6 Ob 11/22v, 3 Ob 60/26h. Neue Suchen in den Entscheidungstexten (§§ 82, 83, 85, 91a, 93, 94, 95, 97; bei § 97 die neuesten 50 von 67): keine abweichende Judikatur zu den tragenden Sätzen gefunden. Nicht im Modul: OGH 6 Ob 11/22v (17. Oktober 2022), rügeloses Einlassen heilt bei § 97 Abs 2 Z 4 die Unzuständigkeit nicht (mit der Wertung vereinbar, wäre als Hinweis nützlich).

### 12. Fragen

‚Anwalt‘: für Laien richtig, Annahmen und praktischer Weg vorhanden; eingetragene Partner fehlen (Befund 6). ‚Zurückziehen‘: Rechnung des Beispiels richtig (Zustellung 11.12.2026, Ende 28.12.); Befunde 5 und 13. Zur älteren Frage ‚Brauche ich im Außerstreitverfahren einen Anwalt?‘ kein direkter Widerspruch; sie erwähnt die Sonderregel des § 93 nicht. `Fragen/Familie` zur einvernehmlichen Scheidung: kein Widerspruch.

### 13. Eingetragene Partnerschaft

§§ 93 bis 99 gelten über § 43 Abs 1 Z 2 EPG sinngemäß; das Modell schweigt (Befund 6).

### 14. Vollständigkeit

Stichprobe: §§ 81 Abs 2, 82 Abs 2, 83 Abs 2 Satz 1, 84 Abs 2 Z 3, 85 Abs 3 Satz 1, 87 Abs 2 Satz 1, 89 Abs 1, 91b Abs 4 Satz 2, 93 Abs 3, 94 Abs 3 Satz 3, 95 Abs 1 Satz 4, 97 Abs 2: an jeder Stelle wird gerechnet. Nur belegt, nicht gerechnet: § 84 Abs 3 Satz 1. ‚Nicht modelliert‘ mit prüfbarer Folge: § 105 (Befund 2). Umkehrschlüsse, Tage vor 2000 und doppelte Satznamen: außer den Befunden nichts gefunden; § 87 Abs 1 und § 90 Abs 2 sind sauber.

### 15. Zitate-Gate

Keine Datei über ihrem Bestand.

## Satz für Satz

| § | Ergebnis |
| --- | --- |
| 81, 82 | in Ordnung |
| 83 | Befunde 1, 14, 15 |
| 84 | Befund 9 |
| 85 | Befund 10 |
| 86 | in Ordnung |
| 87 | Befunde 4, 12 |
| 88, 89, 91 | in Ordnung |
| 90 | Befund 2 |
| 91a | Befunde 3, 8 |
| 91b, 91c | in Ordnung |
| 91d, 100 | Befunde 3, 18 |
| 93 | Befunde 6, 7 |
| 94 | Befunde 5, 13 |
| 95 | Befund 11 |
| 96 | Befunde 14, 15 |
| 97, 98, 99 | in Ordnung bis auf den Vorrang (Befund 3) |

## Eigene Mutanten

keine (Vorgabe: keine Mutation).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Gate, Vollbau, Mutation, Link-Check. VwGH. EGMR im Volltext. EUR-Lex (Brüssel IIb-VO). Die Module von Paket 2 außer an den Schnittstellen. Die 12 laut Paketbericht nicht geholten Treffer zu § 97 nicht einzeln. `site/module.md` und die Stand-Datei nur überflogen bzw. nicht gelesen.

## RIS-Schreibfehler (nur genannt)

§ 89 Abs 2 AußStrG: ‚vom wem‘ statt ‚von wem‘. § 207r: ‚§ 178 Abs. 4.‘ mit überzähligem Punkt.

## Zahl je Klasse

Klasse 1: 5. Klasse 2: 9. Klasse 3: 0. Klasse 4: 4.

1. K1 § 83 Abs 5: § 203 Abs 8 fehlt, 30 Jahre auch für Entscheidungen von 1996.
2. K1 § 90 Abs 1 Z 1: Anhörung des Kindes ohne die Ausnahmen des § 105.
3. K1 §§ 91d/100: bei offenem Vorrang trotzdem ‚nicht anerkannt‘.
4. K1 § 87 Abs 2 Satz 2: Widerruf an die Stelle auch ohne anhängiges Verfahren.
5. K1 § 94 Abs 3: Rücknahme endet mit formeller Rechtskraft, nicht mit der Zustellung.
6. K2 §§ 93 bis 99: eingetragene Partnerschaft fehlt.
7. K2 § 93: keine Instanz, Widerspruch zu § 6 im Revisionsrekurs.
8. K2 § 91a Abs 3: nicht im Ergebnis.
9. K2 § 84 Abs 2: Tatbestand fehlt, Annahme behauptet ihn.
10. K2 § 85 Abs 3: Zwang ohne Pflicht und Probenart.
11. K2 § 95 Abs 1: Erstreckung ohne Tatbestand.
12. K2 § 204 Abs 1: Widerruf ohne Erklärungsdatum.
13. K2 Frage Zurückziehen: Folgen fehlen.
14. K2 Schnittstelle: Rekursbeantwortung und Begründungspflicht in Paket 2.
15. K4 § 39 Abs 4 statt Abs 3.
16. K4 Docstring `fassungAb`.
17. K4 § 92 ‚aufgehoben‘.
18. K4 Lesart zum Unionsrecht in § 91d.

## Erledigung

Alle 18 Befunde am Normtext und an den genannten Entscheidungen nachgeprüft (2 Ob 181/06s im Volltext); alle tragen. Behoben am 23. Dezember 2026.

| Befund | Erledigung |
| --- | --- |
| 1 | `nachDreissigJahren83` hat das Datum der Entscheidung erster Instanz; vor 2005 kein Ergebnis (§ 203 Abs 8), Grenztage als Satz. |
| 2 | `anhoerung90` mit den Ausnahmen des § 105 Abs 2 als Wertungen; `anhoerungDurchAndere105` für Abs 1 Satz 2. Keine Stellen-Tags für § 105. |
| 3 | Bei offenem Vorrang ist das Ergebnis immer offen. |
| 4 | Widerruf an die vermittelnde Stelle auch ohne anhängiges Verfahren. |
| 5 | `zuruecknahme94` mit formeller Rechtskraft, `wirkungslosBeiTod94` mit dem ersten Tag der Wirkung; Satz `ausstr_scheidung_formell_und_zustellung`. |
| 6 | § 43 Abs 1 Z 2 EPG in `Eheverfahren`, `AuslandsAnerkennung` und in den Fragen zitiert („§§ 93 bis 98 und 99“, § 100 nicht genannt); keine eigene Eingabe. |
| 7 | `vertretung93` mit Instanz über `Vertretung.vertretungspflicht6`; Notar auch im Rechtsmittelverfahren ausgeschlossen (Lesart: § 93 ist die besondere Regel). `doppelvertretung93` mit Angelegenheit, unbekanntes Einlangen bei der Scheidung offen. |
| 8 | `ergebnis` kennt § 91a Abs 3 (Grund `zustimmungsrechte`, Felder in `Lage`). |
| 9 | `voraussetztNichtabstammung` in Z 1 bis 3; neu `verbindungPflicht84` für Abs 3 Satz 1. |
| 10 | `unmittelbarerZwang85` mit Mitwirkungspflicht und Probenart. |
| 11 | `erstreckungWegenBeratung95` mit Vertretung und Beratung. |
| 12 | `widerrufZulaessig87` und `zustimmungVerwendbar87` mit Erklärungsdatum, vor 2005 kein Ergebnis. |
| 13 | Frage ergänzt: anderer Ehegatte, beidseitiger Rechtsmittelverzicht, Scheidungsfolgenvergleich (RS0106968, altes Recht), Tod, Partner. |
| 14 | Paket 2: `beantwortungsfristEnde48` mit `Eigenfrist46`; `begruendungEntbehrlich` mit `begruendungVorgeschrieben`; `rechtzeitigAnerkennung` für § 91b Abs 4, § 98 Abs 4. |
| 15 | § 39 Abs 4. |
| 16 | `fassungAb`: §§ 207a bis 207r. |
| 17 | Paketbericht: § 92 aufgehoben. |
| 18 | Unionsrecht geht wegen seines Anwendungsvorrangs auch in Adoptionssachen vor; die Unterscheidung nach der Quelle ist entfallen (`Vorrang` ohne `Quelle`). |

**Geänderte Ergebnisse in Modulen aus Paket 2** (seit 23. 12. 2026 veröffentlicht, siehe `CORRECTIONS.md`): `beantwortungsfristEnde48` gibt `Option Tag` und für Verfahren mit eigener Frist nicht mehr vierzehn Tage; `begruendungEntbehrlich` ist `false`, wenn eine besondere Vorschrift die Begründung verlangt.

Zusatzfrage 6: Titel und Geltungsbeginn der Verordnung (EU) 2019/1111 wurden nicht nachgeprüft; die Module nennen deshalb nur die Nummer.

**Mutation** (`tools/mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen): 139 Mutanten, 108 gültig, 97 getötet, 11 überlebt, 31 ungültig. Zehn Überlebende sind gleichwertig: vertauschte Operanden von `Wertung.und`/`Wertung.oder` (`anhoerung90`, `anhoerungDurchAndere105`, `grundLiegtVor` dreimal, `verweigern`, `ergebnis`), vertauschte Summanden in `beantwortungsfristEnde48` und die bei ausgeschlossener Verfahrensart wirkungslosen Argumente von `abaenderungZulaessig90` (zweimal). Der elfte (Adressierung in `rechtzeitigAnerkennung`) hat einen Testfall bekommen; im Nachlauf sind alle gültigen Mutanten dieser Definition getötet.

**Offen:** § 104 (späteres Paket); kein Gate und kein Vollbau (nur die AußStrG-Module und die Fragen mit `--wfail`).

## Gate

Gemeinsames Gate am 23. 12. 2026 auf Stand 4b703f1b (PR #1285, PR #1286, Außerstreitgesetz Paket 3 und kürzere Webseitentexte): alle 18
Prüfungen grün, auch die Negativkontrollen.
