# Review GGG Paket 1 (Art. 1 §§ 1–30, 29 Bestimmungen; Zweig ggg-1, Stand 1a245501a)

Urteil: **nach kleinem Fix**. Befunde: Klasse 1: 4, Klasse 2: 6, Klasse 3: 3, Klasse 4: 6.

Pfade relativ zu `AustrianLawLean/`. Nichts gebaut, keine Mutation, kein Gate, im Worktree nichts geändert.

## Befunde

### Klasse 1 (falsches Recht)

1. **art1p14/t1**, `GGG/Bemessung.lean:287` (`grundlage`), Spannung Zeile 65. Falsch: Eine unbewertete vermögensrechtliche Klage liefert `.lesarten` (5 000 Euro gegen Auffangwert des § 17). § 14 verweist auf die §§ 54 bis 60 JN, § 56 Abs 2 JN gibt den Zweifelswert, § 17 greift nur, wenn sich die Grundlage „nicht“ ermitteln lässt. VwGH 97/16/0360: »Wenn sich gem § 14 GGG iVm den §§ 54 bis 60 JN die Bemessungsgrundlage ermitteln lässt, bleibt für die Anwendung des § 17 GGG kein Raum«; ebenso VwGH 2001/16/0614 (dort mit eigener Wertangabe), VwGH 86/16/0186 betraf einen Vergleich ohne Bewertung und kam zum Zweifelswert des § 17 (vor einer Änderung nochmals gegen den Volltext prüfen). Richtig: 5 000 Euro als Ergebnis, `ggg14_reihenfolge` und Spannung anpassen; offen nur, wo § 56 JN nichts liefert. Daneben: vor 2011 ergibt die Funktion `.nichtErmittelbar` auch mit Bewertung des Klägers.
2. **art1p3/abs5**, `GGG/Gebuehrenpflicht.lean:477` (`anzahlAbs5`). Falsch: Die Zahl der Gebühren ist stets die Zahl der Rechtsmittelwerber, auch bei einem gemeinsamen Rechtsmittel: `anzahlAbs5 .zivilUndExekution 2 3 1 = some 3`. Das widerspricht § 19a (eine Gebühr mit Zuschlag) und § 7 Abs 4. VwGH Ra 2016/16/0095 spricht von gesonderten Schriftsätzen. Richtig: Eingabe „gemeinsames Rechtsmittel oder gesonderte Schriftsätze“, gemeinsam ergibt eine Gebühr.
3. **art1p30/abs1**, `GGG/Gebuehrenpflicht.lean:494` (`erloeschenDurchEntscheidung`). Falsch: Vor dem 1. August 2017 liefert `bestandNachAufhebung` `.nichtGeregelt`, daraus wird hier `.erlischt`, auch in erster Instanz (`.ja false 1` am 1. Jänner 2017). Aus einer nicht gelesenen Fassung folgt ein Erlöschen. Richtig: vor dem Lesestand `.nichtGeregelt`.
4. **art1p3/abs4/satz1**, `GGG/Gebuehrenpflicht.lean:454` (`bestandNachAufhebung`). Falsch: Satz 1 nennt bestimmte Verfahrensarten (etwa bei Pflegschaftssachen erster Instanz nur TP 7 Z I lit c Z 1), die Funktion hat keinen Parameter dafür, meldet `.bleibt` für jedes Verfahren in Instanz 1 und 2 und sperrt damit § 30 Abs 1. Richtig: Verfahrensart als Eingabe, außerhalb der Aufzählung `.nichtGeregelt`.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

1. **art1p9/abs1/satz2**, `GGG/Gebuehrenfreiheit.lean:132` (`freiNachVerfahrenshilfe`). Falsch: Ohne Gebührentatbestand meldet die Funktion auch für Kinderbeistand und Besuchsmittler bei späterem Antrag `.nichtFrei`, obwohl Satz 2 den Antrag bis zur rechtskräftigen Vorschreibung zulässt; `beistandAntragRechtzeitig` ist nicht eingebunden. Richtig: Tatbestand als Eingabe und Satz 2 zusammensetzen.
2. **art1p26b/abs1/z1**, `GGG/Grundbuch.lean:202` (`schuldner26b`). Falsch: Die Beschränkung des Gesetzes auf Abfragen nach TP 9 lit e Z 1 bis 16 fehlt, Z 17 wird nicht ausgeschlossen. Richtig: Eingabe oder eigener Konstruktor für Z 17.
3. **art1p22/abs1**, `GGG/Insolvenz.lean:65` (`beschlussZuFassen`). Falsch: Vor dem 17. Juli 2021 lautet die Antwort `false`, also „nein“ für eine nicht gelesene Fassung. Richtig: `Option Bool` mit `none`.
4. **art1p4/abs7/satz2**, `GGG/Entrichtung.lean:127` (`fehlbetragBeimFinanzamt`). Falsch: „in einem solchen Fall“ (Verordnung zur Selbstberechnung) ist keine Eingabe. Richtig: Voraussetzung als Eingabe.
5. **art1p7/abs1/z1**, `GGG/Zahlungspflicht.lean:155` und `:177`. Falsch: `schuldner7 .sozialgerichtlich` nennt den Versicherungsträger ohne die Ausnahme der Träger der Sozialversicherung; die steht in einer getrennten Negation. Richtig: Eigenschaft in den Fall aufnehmen, für Träger der Sozialversicherung nicht `.versicherungstraeger`.
6. **art1p15/abs6/satz2** und **art1p3/abs4/satz2**, `GGG/Bemessung.lean:166`, `GGG/Gebuehrenpflicht.lean:454`. Falsch: Beide Sätze stehen als `@key`, gerechnet wird die Teilanfechtung nicht (`none`) und „nur einmal“ nach Fortsetzung nicht. Richtig: `@nicht-modelliert` mit Grund oder rechnen.

### Klasse 3 (schwacher Satz oder Test)

1. **art1p12/abs2/satz2**, `GGG/Gebuehrenfreiheit.lean:248`. Falsch: Drei Merker werden verodert; die ungeteilte Hand allein gilt damit auch für Kopien und Auszüge, der Text knüpft sie an sonstige Amtshandlungen mit beiden Gruppen. Richtig: Art des Vorgangs als Eingabe.
2. **art1p3/abs3/s1/satz1**, **art1p15a/abs1**, `GGG/Gebuehrenpflicht.lean:437`, `GGG/Bemessung.lean:184`. Falsch: `_bisZumEnde`, `_entschieden` und `_beigetreteneAnsprueche` bleiben ohne Gleichheitssatz, die Aussage „gleich ob“ ist nicht bewiesen. Richtig: je ein Satz `f true = f false` bzw. für zwei Anzahlen.
3. Reine Durchreicher: `geldbetragBegehrt` (`GGG/Bemessung.lean:129`), `betragBeiGemischterEingabe` (`GGG/Gebuehrenfreiheit.lean:241`, mit Bedingung), `neuerlicheFaelligkeit` (`GGG/Gebuehrenpflicht.lean:522`), `Pauschalgebuehr.anspruchEntstanden` (`GGG/Pauschalgebuehr.lean:187`). Richtig: `anspruchEntstanden` durch `Gebuehrenpflicht.anspruchEntsteht` ersetzen oder samt den beiden `example` streichen; die übrigen nur behalten, wo eine Bedingung dahintersteht.

### Klasse 4 (Prosa)

1. `Fragen/Zivilprozess.lean:176–202`: Die drei neuen Antworten verwenden „du/ihr“; die Fragensammlung siezt überwiegend (in Zivilprozess selbst gemischt). Richtig: „Sie“.
2. `Fragen/Zivilprozess.lean:185`: Die Verfahrenshilfe-Antwort verschweigt die Nachzahlungspflicht nach § 71 ZPO (die Befreiung ist einstweilig) und die Ausnahmen des § 8 Abs 2. Richtig: je ein Halbsatz.
3. `Fragen/Zivilprozess.lean:176`: „Gewinnst du zur Gänze, muss die Gegenseite dir deine Kosten … ersetzen“ lässt die Ausnahme des § 45 ZPO weg. Richtig: „in der Regel“ oder die Ausnahme nennen.
4. Alle zehn Module, `## Spannungen`: Aufzählungspunkte statt `### Titel` mit `**Art:**` bzw. Block „Wortlautfragen ohne eigenen Rechtssatz“; die Seite sammelt nur `###`, keiner dieser Punkte erscheint dort. Richtig: umformatieren. „Keine gefunden.“ (Insolvenz, Akteneinsicht) darf bleiben.
5. `GGG/Gebuehrenpflicht.lean:494` (Doc): nennt den nicht vorhandenen Parameter `aufhebungImAbs4`. `GGG/Bemessung.lean:93` (Doc): § 16 Abs 2 „seit dem 30. Juli 2026“, die alte Fassung (NOR40229315) galt schon für die Z 2a und 2b des § 49 Abs 2 JN. `GGG/Gebuehrenfreiheit.lean:73`: „Art VI Z 74“ für die ganzen §§ 8, 9, 10, 12; Z 74 nennt nur § 8 Abs 2, § 9 Abs 1, § 10 Abs 2, § 12 Abs 2.
6. `GGG/Gebuehrenpflicht.lean`, Doc: Zu § 2 Z 1 lit c fehlt, dass der sozialgerichtliche Zeitpunkt die Beiziehung eines Dolmetschers und die Zustellung an den Versicherungsträger voraussetzt; zu Z 4 die Beschränkung der Verordnung auf TP 9 lit b Z 1.

Kein Befund, nur Hinweis: `freiheitAusVerfahrenshilfe` kennt den Umfang der Bewilligung nicht (§ 64 ZPO erlaubt Teilbewilligung); das gehört in die Annahmen.

## Werkzeuge

* `tools/stellen.py --streng` (10 Module): 99/99 Absätze, 207/207 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` (10 Module): 0 Fehler, 0 Hinweise; Rechtssatz-Zitate 0 geprüft, 2 nicht prüfbar.
* `verify/kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Pakets (EO/Ertraege113, KMG/Prospektverfahren).
* `verify/zitate_gate.py`: 1528 Fehlzitate in 428 Dateien (Bestand 1581; 232 Dateien offline übersprungen), unter der Ratsche.
* Doppelte Sätze und Spannungsnamen: keine Meldung.
* mutiere: nicht gelaufen (Vorgabe). Die Zahlen des Paketberichts sind nicht geprüft.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| giltAlsFest, abfragegebuehrBemessung | § 1 | stimmt |
| zeitpunktKern, anspruchEntsteht, berufungsanmeldung | § 2 | stimmt; Doc-Lücken (K4-6) |
| anzahlAbs1, verbesserungAbs2 | § 3 Abs 1, 2 | stimmt |
| bestandBeiUnvollstaendigemVerfahren | § 3 Abs 3 S 1 | stimmt; K3-2 |
| weitereGebuehrZulaessig | § 3 Abs 3 S 2 | stimmt (TP 15 ehrlich `none`) |
| bestandNachAufhebung | § 3 Abs 4 | Abweichung (K1-4, K2-6) |
| anzahlAbs5 | § 3 Abs 5 | Abweichung (K1-2) |
| ogGebuehrZuEntrichten | § 3 Abs 5 Schlussteil S 2 | stimmt |
| wegZulaessig, belegAufSchriftsatz, zustimmungZumEinzug, imElektronischenRechtsverkehr | § 4 Abs 1–4 | stimmt |
| fehlbetragBeimFinanzamt | § 4 Abs 7 S 2 | Abweichung (K2-4) |
| aufrundenEuro, euroAusFremdwaehrung | § 6 | stimmt |
| schuldner7, sozialgerichtlichZahlt | § 7 Abs 1 | Abweichung nur sozialgerichtlich (K2-5) |
| vertreterHaftet, einschreitenderZahlt, ungeteilteHandBetrag | § 7 Abs 2–4 | stimmt |
| freiheitAusVerfahrenshilfe, erstrecktSich | § 8 | stimmt; Umfang der Bewilligung nicht erfasst |
| freiNachVerfahrenshilfe | § 9 Abs 1 | Abweichung (K2-1) |
| beistandAntragRechtzeitig, freiImVerfahren | § 9 Abs 1 S 2, Abs 2 | stimmt |
| befreiungWirksam, persoenlichFrei, befreitNachAbs3 | § 10 | stimmt |
| beschuldigterSchuldet | § 11 | stimmt |
| kommtZu, betragBeiGemischterEingabe | § 12 | stimmt |
| betragBeiGemischterAmtshandlung | § 12 Abs 2 S 2 | Abweichung (K3-1) |
| sachlicheBefreiungWirksam, sachlichFrei | § 13 | stimmt |
| grundlage | § 14 | Abweichung (K1-1) |
| wertUnbeweglich, summe, teilforderung, geldbetragBegehrt, verfuegungAusserhalbProzess, ehegattenunterhalt | § 15 Abs 1–5 | stimmt |
| schiedsspruch | § 15 Abs 6 | stimmt, Teilanfechtung nicht gerechnet (K2-6) |
| verbandsklage, rueckzahlungZFA | § 15a | stimmt |
| fest16, ehesacheAnmerkung | § 16 | stimmt; Doc (K4-5) |
| auffangwert, bemessung29 | §§ 17, 29 | stimmt |
| anspruch, bemessung, rechtsmittelBemessung, nachEinschraenkung | § 19 | stimmt |
| beideSeitenSummiert, weitereJeSeite, staerkereSeite, prozent, aufZehnCent, erhoehungsbetrag, zuschlag | § 19a | stimmt |
| gegnerSchuldet | § 20 | stimmt |
| beschlussZuFassen | § 22 Abs 1 | Ergebnistyp (K2-3) |
| zahler, zahlerDerErhoehung, voraussetzungErfuellt, nachholen, verwalterHaftetAuch | § 22 Abs 2–5 | stimmt (verwalterHaftetAuch setzt den Kontext des S 1 voraus) |
| schuldnerReorganisation, schuldetBeglaubigung, schuldner28, minderjaehrigerSchuldet | §§ 23, 27, 28 | stimmt |
| schuldner25, loeschungVormerkung, loeschungAufRekurs, anteilZurueck, befreitVonEintragungsgebuehr | § 25 | stimmt |
| schuldner26b, informationErteilbar, anspruchMitAbfrage | § 26b | K2-2, sonst stimmt |
| tp15Anzuwenden | § 29a | stimmt |
| erloeschen… (vier Funktionen), rueckzahlungNachBescheinigung, neuerlicheFaelligkeit | § 30 | K1-3, sonst stimmt |

## Antworten auf die Zusatzfragen

1. **Übergangsrecht.** Art. VI endet bei Z 85, keine Z 86. Die Stichtage passen: Z 71 (1. Jänner 2021), 73 (17. Juli 2021), 74 (1. Mai 2022), 76 (29. Mai 2021), 78 (1. Dezember 2022), 79 (1. August 2023), 83 (18. Juli 2024), 85 (1. Oktober 2026 für danach entstehende Gebühren; § 16 Abs 2 und § 25 Abs 4 mit Ablauf des Kundmachungstags, BGBl. I Nr. 62/2026 vom 29. Juli, also 30. Juli). Wo ein Modul eine unverändert gebliebene ältere Fassung mit `none` abschneidet, ist es nur übervorsichtig. Hinweis für das Modul Pauschalgebuehr: BGBl. I Nr. 62/2026 bringt auch § 18 Abs 2 Z 5.
2. **§ 2.** Die Zeitpunkte der Ziffern und Literae (Klage, Berufungsanmeldung, Erweiterung, Vergleich, Exekution, Grundbuch, Firmenbuch, Strafverfahren) stimmen mit dem Wortlaut; die frühere Fassung (NOR40243688) hat noch keine lit d, sonst gleiche Zeitpunkte für lit a bis c. Offen nur die Doc-Lücken (K4-6).
3. **Schlussteile.** § 3 Abs 3: beide Sätze gelten für Z 1 bis 6. § 3 Abs 5: beide für Z 1 bis 5, „einmal“ je Rechtsmittelwerber und Instanz, auch dritte Instanz. § 7 Abs 1 hat keinen Schlussteil; der Nachsatz zum sozialgerichtlichen Verfahren gehört zu Z 1. § 13 und § 25 Abs 1 haben keinen Schlussteil (§ 13 Abs 2 gilt für die nach Abs 1 bestehenden Befreiungen). VwGH Ra 2023/16/0066 (Volltext): § 3 Abs 1 nur für verfahrenseinleitende Eingaben, Abs 4 nicht für die dritte Instanz, Haupt- und Provisorialverfahren in einem Schriftsatz zahlen doppelt. Die Einordnung stimmt.
4. **Wer zahlt.** §§ 11, 20, 22, 23, 27, 28 stimmen. „Im Zweifel die Hälfte“ erst, wenn das Verhältnis nicht feststellbar ist (VwGH Ro 2014/16/0040, zum Vergleich ergangen; die Übertragung auf „auferlegt“ ist eine Analogie und sollte so bezeichnet sein). Vertreter ohne fristgerechte Vollmacht richtig. Insolvenzmasse richtig. § 7: K2-5. § 26b: K2-2.
5. **Verfahrenshilfe.** Antragstag und erste Verfahrenshandlung richtig; die Rückwirkung nach § 9 Abs 1 S 3 erfasst das „vorangegangene Verfahren“, also auch schon entstandene Gebühren, die Webantwort sagt das zutreffend. Abs 2 (§ 8 Abs 2 bei Grundbuch, Auszügen) steht nur in `erstrecktSich`, nicht zusammengesetzt. Vermögensverzeichnis ist Sache der ZPO. Spätere Änderung: `.nichtGeregelt`. Nachzahlung § 71 ZPO: im ZPO-Modul, in der neuen Antwort nicht erwähnt (K4-2). Kinderbeistand: K2-1. VwGH 2011/16/0112 und 2011/16/0146 passen.
6. **§§ 10, 12, 13.** Befreiung nur bei Inanspruchnahme unter Hinweis auf die Grundlage; § 13 Abs 2 erstreckt auf alle Beteiligten, § 12 regelt, wem die persönliche Befreiung zukommt. Zur Heilung einer versäumten Inanspruchnahme: drei VwGH-Suchen ohne Treffer, das Modul führt die Frage als ungeklärt. Das ist vertretbar.
7. **§§ 14–17.** Reihenfolge fest (§ 16), Bewertung/JN (§ 14), Auffangwert (§ 17); § 15 Abs 1 bis 5 richtig; § 16 Abs 1 (750 bzw. 2 500 Euro, Geldbetragsausnahme) richtig. § 56 Abs 2 JN gegen § 17: VwGH lässt § 17 keinen Raum, wenn die JN einen Wert ergibt (K1-1). Zwei Rechenwege: `Bemessung.grundlage` ruft `JN.Streitwert` auf, weicht also nur durch das zusätzliche `.lesarten` ab. Beim Unterhalt nimmt § 15 Abs 5 eine Jahresleistung, die JN mehr; das ist im Gesetz angelegt und im Modul benannt. Der Anwaltstarif (RATG) ist ein anderes Gesetz; nicht im Einzelnen verglichen.
8. **§§ 19, 19a.** Teilbetrag und Nebengebühren richtig. Prozentsätze nachgerechnet: 2 gegen 1 = 10, 3 gegen 1 = 15, 9 gegen 1 = 45, 10 gegen 1 = 50, 2 gegen 2 offen 10 bis 15, 3 gegen 3 offen 15 bis 25, 20 gegen 20 = 50; Aufrundung auf zehn Cent richtig. Zur Zählweise bei beiden Seiten entscheidet keine der gelesenen Entscheidungen von VwGH, BVwG oder VfGH (VwGH 2010/16/0304, Ra 2017/16/0076: Orientierung an § 15 RATG, formelle wie materielle Streitgenossen). § 15 Abs 1 RATG zählt beide Seiten zusammen, hat aber anderen Wortlaut; `offen` ist vertretbar.
9. **§§ 25–26b, 30.** Befreiungen, Erlöschen und Rückzahlung im Grundbuch stimmen; Körperschaft öffentlichen Rechts vor 30. Juli 2026 zu Recht offen. Kein Widerspruch zu Eintragungsgebuehr (Bemessung nach §§ 26, 26a, ohne Befreiung des § 25 Abs 4) und ErwerbVonTodesWegen. § 30: Rückzahlung und Verjährung richten sich nach dem GEG, das nicht modelliert ist (VwGH 2011/17/0113 nur als Rechtssatz gesehen: fünfjährige Verjährung nach damaligem GEG); VwGH Ra 2019/16/0142 und 2012/16/0078 passen.
10. **Rechenprobe.** Gebuehrenpflicht: Rechtsmittel dritter Instanz, ein Werber, mehrfache Anrufung = 1. Entrichtung: 436,01 Euro → 437 Euro; geschuldet 1 000, gezahlt 800 → 200. Zahlungspflicht: drei Kläger haften je für 501,40; Gebühr 436 Euro, Kostenanteil 1/2 → 218. Gebuehrenfreiheit: Antrag 10. März, Gebühr 1. März, erste Verfahrenshandlung → frei, sonst nicht. Bemessung: Einheitswert 20 000 Euro → 60 000; nachgewiesener Verkehrswert 50 000 → 50 000. Exekution: ohne Hauptanspruch zählen die Nebenansprüche. Streitgenossen: 436 + 15 % (65,40) = 501,40. Insolvenz: Gebühr 100, aus der Masse 60 → 60 Masseverwalter, 40 Schuldner und Haftende. Grundbuch: 100 Euro, Viertel gelöscht → 25. Akteneinsicht: nur Strafverfahren, Kriminalpolizei und Akteneinsicht zusammen → TP 15. 436 Euro bei 5 000 Euro Streitwert entspricht Anm 6 (BGBl. II Nr. 227/2026, ab 1. August 2026), so im Modul Pauschalgebuehr. Alle Beispiele von Hand, nicht ausgeführt.
11. **Die drei Fragen.** Ergebnisse richtig (436; 501,40; volle Haftung), Sprache alltagstauglich und kurz. „Zur Gänze“ entspricht § 41 ZPO, die Ausnahme fehlt (K4-3). Mängel: K4-1 bis K4-3. Kein Widerspruch zur bestehenden Verfahrenshilfe-Frage. **Fehlerseite § 4 Abs 6:** selbst gelesen (BGBl. I Nr. 61/2022, Art. 6: „§ 4 Abs. 5 entfällt“). Bloßes Redaktionsversehen ohne Folge; die Seite ist kurz und in Ordnung.
12. **Nicht modelliert.** § 30 Abs 2a S 4 (nur Anmerkung), § 25 Abs 5 S 2 (Bescheinigungspflicht), § 15a Abs 1 S 5 (Verweis auf § 18 Abs 2 Z 2) sind begründet. Zum letzten: Pauschalgebuehr behandelt nur die Erweiterung; ob das den Verweis ganz deckt, habe ich nicht geprüft. Durchreicher: K3-3; `anspruchEntstanden` sollte ersetzt werden.
13. **„ausgeschlossen“/„nicht geregelt“/`none`/`offen`.** Verstöße: K1-3, K2-3. `wegZulaessig` sagt für andere Wege richtig nicht „nein“. `verwalterHaftetAuch` richtig ohne Umkehrschluss. Tote Parameter: `ggg3_einmal_gleich_wie_viele`, `ggg8_verfahrensart_egal` und `ggg15_geldbetrag_vor_bewertung` haben rechtlichen Gehalt („gleichgültig, ob“, „in allen anderen Verfahrensarten“, Vorrang des Geldbetrags); ohne Gehalt ist keiner, ohne Beweis die in K3-2. Tage vor dem 1. Jänner 2000: keine Funktion mit Lesestand antwortet dort mit Ja/Nein außer `beschlussZuFassen` und `erloeschenDurchEntscheidung`; `befreiungWirksam`, `sozialgerichtlichZahlt` und andere Funktionen ohne Datum antworten zeitlos.
14. **@key.** Abweichungen: K2-6 (Teilanfechtung, „nur einmal“), K2-2 (Z 1 bis 16). Sonst wird an den gelesenen Funktionen gerechnet, was der Schlüssel nennt.
15. **Rechtsprechung.** Siehe Tabelle. Keine der nachgeholten Abfragen zu § 19a (BVwG, VfGH) ändert ein Ergebnis; zu § 14/§ 17 ändert die VwGH-Linie ein Ergebnis (K1-1).
16. **Widersprüche, stand.** Gegen Pauschalgebuehr, Eintragungsgebuehr, ErwerbVonTodesWegen, GKTG, EO, ZPO, WEG kein Widerspruch in Stichproben (Suche, kein Volllesen). `stand/GGG-10002667.json`: 10 → 37 Einträge, keiner verloren, „§“ → „Art. 1 §“ vollständig, Art. 6 erhalten, § 2 und § 6 mit Hash, keine doppelte Dokumentnummer.
17. **Werkzeuge** siehe oben. Grenztests: Für die Fälle aus K1-3, K2-1 und K2-3 fehlen sie. Spannungen ohne „Art“ (K4-4). Jedes Modul hat einen verständlichen Befund-Abschnitt.

## Rechtsprechung

| Entscheidung | Einordnung im Modul / Verwendung | passt |
|---|---|---|
| VwGH Ra 2023/16/0066 | § 3 Abs 1, 4, 5 | ja |
| VwGH Ra 2016/16/0095 | jeder Rechtsmittelwerber zahlt | ja, aber nur für gesonderte Schriftsätze (K1-2) |
| OGH RS0134620 (8.11.2022; Geschäftszahl nicht ermittelt) | Barauslagenersatz Nebenintervenient | ja, Wortlaut stimmt |
| VwGH 2010/16/0304; Ra 2017/16/0076 | § 19a | ja |
| VwGH 2001/16/0614 | § 56 Abs 2 JN gegen § 17 | spricht für Vorrang; „offen“ nicht gerechtfertigt (K1-1) |
| VwGH 97/16/0360 | nachgeholt | gegen `.lesarten` |
| VwGH 2011/16/0112 | Wirkung nur bewilligter Verfahrenshilfe | ja |
| VwGH 2011/16/0146 | offener Antrag hindert Vorschreibung nicht | ja |
| VwGH 2006/16/0021 (RS X03) | Bindung an die Bewilligung | ja |
| VwGH Ro 2018/16/0017 (J01) | Staatsvertragsvorbehalt nur materiell | ja |
| VwGH 2013/16/0100 (X02) | aufgehobene Befreiungen (§§ 10, 13) | ja |
| VwGH Ro 2014/16/0040 | Zweifelsregel § 20 | ja (Vergleich) |
| VwGH 2012/16/0136 (X02) | ohne Kostenabspruch kein § 20 | ja |
| VwGH Ra 2024/16/0023 | §§ 15, 16 | ja |
| VwGH Ra 2025/16/0073 | Zitat L02 | ja |
| VwGH Ro 2022/16/0016, Ro 2018/16/0015 | spätere Förderung lässt Gebühr nicht erlöschen | ja (WFG, WSG) |
| VwGH Ro 2020/16/0012 | § 25 Abs 1 auch bei amtswegiger Eintragung | ja |
| VwGH Ra 2019/16/0142, 2012/16/0078 | § 30 | ja |

Den Tabellenzahlen der Trefferzählungen in den Modulen bin ich nicht nachgegangen.

## Satz für Satz

Art. 1 §§ 1–4, 6–17, 19, 19a, 20, 22, 23, 25, 26b–30: Wortlaut gegen die Funktionen gelesen; Ergebnis in der Wortvergleichstabelle.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Build, Sätze, Mutation, Gate und damit auch die Zahlen des Paketberichts.
* Justiz-Abfragen zu §§ 2, 9, 14; VfGH und BVwG zu §§ 2, 7, 9, 14, 16, 30 (nachgeholt nur zu § 19a). Die Grenze von rund 25 Abfragen war erreicht.
* VwGH 99/16/0437, 2010/16/0088, 2009/16/0140, 2007/16/0037 nicht einzeln nachgelesen.
* Module außerhalb des Pakets nur per Suche auf Widersprüche.

## Erledigung

Alle 19 Befunde am Normtext geprüft und umgesetzt.

| Befund | Erledigung |
|---|---|
| K1-1 | `grundlage` gibt bei der unbewerteten vermögensrechtlichen Klage den Zweifelswert des § 56 Abs 2 JN (ein Rechenweg über `JN.Streitwert`), § 17 nur, wo die JN nichts liefern; Vergleich ohne Bewertung als eigene Eingabe mit § 17 (VwGH 86/16/0186). Ergebnis `Option Nat`, `none` statt `.nichtErmittelbar`; die Spannung ist als ‚Höchstgericht‘ umgeschrieben. |
| K1-2 | `anzahlAbs5` mit `Rechtsmittelform`: gemeinsam in Zivil- und Exekutionsverfahren eine Gebühr (§ 19a Abs 1, § 7 Abs 4), in den anderen Gruppen `none`; gesondert je Person. |
| K1-3 | `erloeschenDurchEntscheidung` gibt vor dem 1. August 2017 `nichtGeregelt`; beide Grenztage in den Beispielen. |
| K1-4 | `bestandNachAufhebung` mit `Verfahrensart4` nach der Aufzählung des § 3 Abs 4 Satz 1, außerhalb `nichtGeregelt`. |
| K2-1 | `freiNachVerfahrenshilfe` mit `Gebuehrenart9`; Satz 2 über `beistandAntragRechtzeitig`, am Tag der Rechtskraft `nichtGeregelt` (`ggg9_beistand_frei`). |
| K2-2 | `Datenbank.grundbuchTP9e` trägt die Ziffer; Übermittlungsstellen nur für Z 1 bis 16. |
| K2-3 | `beschlussZuFassen` gibt `Option Bool`, vor dem 17. Juli 2021 `none`. |
| K2-4 | `fehlbetragBeimFinanzamt` mit der Verordnung als Eingabe; `some 0` heißt ‚nichts fehlt‘. |
| K2-5 | `Fall7.sozialgerichtlich` trägt die Eigenschaft; bei Trägern der Sozialversicherung `none`, weil Z 1 für sie niemand anderen nennt. `sozialgerichtlichZahlt` entfällt. |
| K2-6 | Beides wird gerechnet: Teilanfechtung nach § 18 Abs 2 Z 3 entsprechend (`Schiedsklage.aufhebungTeil`), Fortsetzung nach Aufhebung (`anzahlNachFortsetzung`). |
| K3-1 | `Vorgang12`: Die ungeteilte Hand zählt nur bei sonstigen Amtshandlungen. |
| K3-2 | `ggg3_abs3_gleich_ob_zu_ende`, `ggg3_abs5_gleich_wie_oft`, `ggg15a_beitritt_aendert_nichts`. |
| K3-3 | `Pauschalgebuehr.anspruchEntstanden` durch `Gebuehrenpflicht.anspruchEntsteht` ersetzt (Zeile in `CORRECTIONS.md`); `geldbetragBegehrt` hat die Bedingung ‚nicht als Leistungsbegehren‘; die anderen beiden hatten eine Bedingung und bleiben. |
| K4-1 bis K4-3 | Die drei Antworten siezen; Nachzahlung nach § 71 ZPO, Ausnahmen des § 8 Abs 2 GGG und § 45 ZPO ergänzt. |
| K4-4 | Zwei `###`-Spannungen mit Art (§ 17 gegen § 56 Abs 2 JN; § 25 Abs 3 gegen VwGH Ra 2025/16/0073), der Rest als Wortlautfragen. |
| K4-5, K4-6 | Docstrings berichtigt und ergänzt. |

Die Hinweise sind eingearbeitet: Der Umfang der Bewilligung (§ 64 ZPO) steht als Annahme im Kopf, die Übertragung von VwGH
Ro 2014/16/0040 auf auferlegte Kosten ist als Analogie bezeichnet. Die Befund-Zeilen aller zehn Modulköpfe sind in
Alltagssprache gefasst.

Offen:

* VwGH 97/16/0360 lässt ausdrücklich offen, ob § 17 GGG gilt, wenn der Kläger die Bewertung unterlassen hat, obwohl er dazu
  in der Lage war. Das Modell folgt dem Wortlaut (§ 56 Abs 2 JN liefert einen Wert) und nennt das in der Spannung.
* Zu VwGH 86/16/0186 führt das RIS nur Rechtssätze, keinen Volltext; die Entscheidung erging zu einem Vergleich im
  Scheidungsprozess.
* § 3 Abs 5: Gemeinsame Rechtsmittel außerhalb der Zivil- und Exekutionsverfahren bleiben offen.
* § 16 Abs 2 in der Fassung vor dem 30. Juli 2026 ist nicht modelliert.

Mutation der geänderten und neuen Definitionen: 225 Mutanten, 167 gültig, 166 getötet, 1 überlebt (`schiedsspruch`, `vrunAb`
zu `lesestand15`: beide der 18. Juli 2024, gleichwertig).

## Gate

Volles Gate am 24. Dezember 2026 auf `b862be7eb`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
