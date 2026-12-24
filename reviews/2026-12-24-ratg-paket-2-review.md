# Review RATG Paket 2 (Anlage 1 TP 1 bis 9 und Übergangsartikel)

Geprüfter Stand: Zweig `ratg-2`, Commit 07e2a120a, gegen `main`. Nur gelesen, mit Python-Werkzeugen geprüft und von Hand gerechnet. Kein Build, kein Gate, keine Mutation. Im Arbeitsbaum wurde nichts geändert.

Die Beträge der Tariftabelle stimmen. Die Befunde betreffen Prosa, eine falsche Antwort auf der Frageseite, eine falsche Rechtsgeschichte, fehlende Einschränkungen und eine fehlende Anmerkung.

## Befunde

### Klasse 1: falsches Recht

1. **§ 23 Abs 6, Frage `frage_klage_5000`** (`AustrianLawLean/Fragen/Rechtsanwaltstarif.lean:85`). Die Antwort nennt für die Werklohnklage über 5 000 Euro einen Einheitssatz von 60 Prozent. Für diese Klage ist aber in der Regel ein bedingter Zahlungsbefehl zu erlassen (§ 244 Abs 1 ZPO, Ausnahmen in Abs 2), und dann gebührt der Einheitssatz für die Klage doppelt. § 23 Abs 6: „ist – vorbehaltlich des Abs. 7 – auch für die Klage … doppelt zuzusprechen“. Richtig wäre: ‚in der Regel doppelt, also 120 Prozent‘, so wie es das Modul Einheitssatz selbst rechnet (`ratg23_klage`).
2. **TP 1 IV, Forderungsanmeldung im Insolvenzverfahren** (`AustrianLawLean/RATG/Schriftsaetze.lean:41` und `:51`, ebenso Theorem-Text und Paketbericht). ‚Seit der Fassung vom 1. Juli 2021 nicht mehr in TP 1 genannt‘ ist falsch. Die früheren Fassungen der Anlage zeigen:
   * bis 31. Juli 2010 (`NOR40095126`): „Konkurseröffnungsanträge und Forderungsanmeldungen“;
   * 1. August 2010 bis 31. Dezember 2016 (`NOR40119975`): „Anträge auf Eröffnung eines Insolvenzverfahrens und Forderungsanmeldungen“;
   * ab 1. Jänner 2017 (`NOR40190343`, BGBl. I Nr. 10/2017): nur noch „Anträge auf Eröffnung eines Insolvenzverfahrens“.

   Die GREx (BGBl. I Nr. 86/2021) hat nur TP 1 III geändert. Die Forderungsanmeldung im Restrukturierungsverfahren kam mit BGBl. I Nr. 147/2021 dazu (§ 26a Abs 5, 17. Juli 2021). Richtig wäre: ‚seit 1. Jänner 2017 (BGBl. I Nr. 10/2017, § 26a Abs 1)‘. Das Ergebnis TP 2 für die heutige Anmeldung bleibt richtig.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

3. **TP 3 Anmerkung 1** (in keinem Modul). „Die in Tarifpost 3 C genannten Beträge umfassen auch die Entlohnung für an das Berufungs- oder Rekursgericht gestellte Anträge auf Abänderung des Ausspruchs über die Zulässigkeit des Rechtsmittels.“ Sie ist weder modelliert noch unter ‚Nicht modelliert‘ genannt. `stellen` meldet das nicht, weil die 154 Sätze der Anlage auf nur 67 Schlüssel fallen (`anl1/z1/satz1` trägt mehrere verschiedene Bestimmungen). Richtig wäre: modellieren und die Abdeckung der Anlage nicht allein auf `stellen` stützen.
4. **CORRECTIONS.md** (kein Eintrag zu RATG, vom Zweig nicht geändert). Paket 1 ist auf `main` und auf der Webseite, und dieses Paket ändert Ergebnisse in §§ 4, 5, 11, 12 und 23. Richtig wäre ein Eintrag mit alt und neu.
5. **Übergangsartikel** (`AustrianLawLean/RATG/Uebergang.lean:8` und `:103`). Die Zitate sind vor dem Gegenstand abgeschnitten, und keine Regel sagt, wofür sie gilt. Nach den gelesenen Texten:
   * Art 17 § 16 BGBl. I Nr. 111/2007: nur § 11;
   * Art 17 § 17: nur TP 2 I Z 1 lit c und TP 3 A III;
   * Art 11 § 13 BGBl. I Nr. 141/2009: nur TP 4 I Z 4 lit d;
   * Art 10 § 2 BGBl. I Nr. 8/2006: nur die Art 4 und 5 jener Novelle;
   * Art 96 Z 26: nur die RATG-Änderungen aus BGBl. I Nr. 98/2001;
   * Art 10 § 2 Abs 4 BGBl. I Nr. 113/2003: nur die dort aufgezählten Paragraphen und Tarifposten.

   So liest sich `neuesRecht .art11Par13` wie eine Regel für das ganze Gesetz. Richtig wäre der Gegenstand im Zitat und im Doc-Text jeder Regel.
6. **Verbandsklage-Höchstbeträge in `schriftsatzEntgelt`** (`Schriftsaetze.lean:284`). `verbandsklageAbhilfe = true` wird für jede Verfahrensart und jeden Schriftsatz angenommen, auch für Exekution, Außerstreit und Insolvenz, und kürzt dort den Betrag. `Tagsatzung.entgelt` liefert dafür `none`. Richtig wäre dieselbe Prüfung (nur Zivilprozess und Rechtsmittel dort, nur die in den Anmerkungen genannten Abschnitte).
7. **Befundaufnahme im Verbandsklageverfahren** (`Tagsatzung.lean:125` und `:132`). `entgelt` liefert `none`, wenn `verbandsklageAbhilfe = true`. TP 3 A III gibt aber die Entlohnung nach Abschnitt II „in allen Verfahren“. Richtig wäre ein Betrag (mit dem allgemeinen Höchstbetrag, falls der besondere nicht greift) oder ein Hinweis als Lücke.
8. **TP 7 Abs 2** (`Nebenleistungen.lean:115`). War die Beteiligung nicht erforderlich oder ist das offen, kommt `none`. `geschaeft` fällt in diesem Fall auf den Satz nach Abs 1 Satz 1 zurück und gibt bei ‚offen‘ eine Spanne. LG Klagenfurt 3R112/06i (RKL0000012) nennt TP 7/2 oder ausnahmsweise 7/1. Richtig wäre derselbe Rückfall oder die Offenlegung, dass das Modell hier nichts sagt.
9. **Privatbeteiligte, Kostenbeschwerde** (`Strafsachen.lean`, `entgelt` ab `:133`). Der Deckel ist der volle Anklagesatz. TP 4 II gilt „sinngemäß“, das lässt auch die Hälfte als Deckel zu. Die Lesart ist nicht offengelegt. Die gelesenen Entscheidungen entscheiden den Deckel nicht. Richtig wäre eine `Spanne` oder eine Annahme.
10. **TP 4 `eingabe`** (`Strafsachen.lean`). Der Vorbehalt „soweit nicht … unter Tarifpost 1 fallen“ fehlt, eine Eingabe nach TP 1 bekommt den höheren Satz. Richtig wäre eine Eingabe dafür oder ein Eintrag unter ‚Nicht modelliert‘.
11. **OLG Innsbruck 12 Bs 35/26f** (`Strafsachen.lean:27`, Paketbericht). Das Gericht rechnet die Privatanklage nicht selbst mit 307,60 Euro. Der Betrag steht nur im Kostenantrag, entschieden wurde über den Ersatz der Replik und zweier Eingaben. Richtig wäre ‚im Antrag verzeichnet‘, und in der Gegenprobe nicht als gerichtliche Bestätigung.
12. **Fragen, Vorbehalt der Vereinbarung** (`Fragen/Rechtsanwaltstarif.lean:83` bis `:106`). Keine der drei Fragen sagt, dass der Tarif gegenüber dem eigenen Anwalt nur gilt, wenn nichts anderes vereinbart ist (§ 1 Abs 2, § 2 Abs 1). Bei `frage_kurzer_anruf` („Was darf er dafür verrechnen?“) ändert das die Antwort. Richtig wäre ein Halbsatz je Frage.

### Klasse 3: schwacher Satz oder Test, Kennzeichnung

13. `Schriftsaetze.lean:562` `ratgSchriftsatz_entgelt_grenzen` enthält ein Konjunkt, das auf beiden Seiten denselben Ausdruck hat (`:566`/`:567`). Richtig wäre der ausgerechnete Betrag.
14. `Schriftsaetze.lean:399` `ratgSchriftsatz_liste` legt Ergebnisse für unmögliche Eingaben fest (Klage im Außerstreit, Beantwortung in der Exekution, jeweils TP 2). Richtig wäre ‚nicht geregelt‘ oder diese Paare nicht zu pinnen.
15. `Tagsatzung.lean:151` und `:162`: `wartezeit` und `abberaumt` tragen die Schlüssel `z2/lita` und `z2/litb`. Das sind andere Bestimmungen (Exekutionstagsatzungen), der Wartezeit-Text liegt laut Stellenliste unter `z2/satz1`. Richtig wäre der Schlüssel der Anmerkung.
16. `Reise.lean:76` `hoechsteKlasse` und `:107` `stadtfahrtVerguetet` geben die Eingabe unverändert zurück. Die nächstniedrigere Klasse ist nicht abgebildet. Richtig wäre ein Ergebnistyp mit den Klassen oder ‚nicht modelliert‘.
17. `verpflegung` (`Reise.lean:93`) kennt nur einen Betrag, keine Tage; `ratgTarif_monoton_stufen` (`Tariftabelle.lean:324`) prüft nur die Stufenliste, nicht den Ansatz; `ratgStrafsachen_offizial` (`Strafsachen.lean:195`) prüft nur zwei `none`. Richtig wären Grenztests am Ansatz.

### Klasse 4: Prosa

18. `Schriftsaetze.lean:277`: ‚ab dem 27. Juli 2021‘. Die Änderungen an TP 1 IV, TP 2 und TP 3 A gelten ab 17. Juli 2021 (§ 26a Abs 5). Die Fassungen ab 17. und ab 27. Juli unterscheiden sich im Text nur im Fußnotenbild. Richtig wäre der 17. Juli.
19. TP 1 II lit f nennt „§ 398 Abs. 2 der Zivilprozeßordnung“. Vorschlag für einen Befund: **Der Verweis geht seit 1. Jänner 2003 ins Leere.** § 398 Abs 2 ZPO in der Fassung `NOR12020535` (bis 31. Dezember 2002) regelte den Antrag auf Tagsatzung zur mündlichen Streitverhandlung nach Einreden. Die Fassungen `NOR40030257` und `NOR40057885` regeln etwas anderes; heute ordnet Abs 2 das Ruhen an. Das Modul sagt nur ‚nicht geprüft‘.
20. Paketbericht, Gegenprobe: ‚keine Entscheidung mit Beträgen zu TP 5, 6, 8, 9‘ trifft nicht zu (Beispiele unten).
21. `frage_kurzer_anruf`: Der letzte Satz (‚auch gegenüber Ihnen … abgegolten … darf Ihnen gegenüber statt des Einheitssatzes einzeln verrechnen‘) ist schwer verständlich. Richtig wären zwei kurze Sätze: Regel, dann Wahlrecht.

## Werkzeuge

* `stellen --streng` über `RATG/*.lean`: „101/101 Absätze, 286/286 Sätze zugeordnet; 0 Fehler, 0 Warnungen“. Zur Aussagekraft für die Anlage siehe Befund 3.
* `hinweise --nur-fehler` über die sieben neuen Module: „0 Fehler, 0 Hinweise“, Rechtssatz-Zitate 4 geprüft, 26 nicht prüfbar.
* `zitate_gate.py`, `kernlogik.py`, Suche nach doppelten Sätzen: keine Zeile zu RATG. `spannung-namen.py`: keine Ausgabe.
* `mutiere`: nicht ausgeführt. Die Zahlen des Paketberichts (1075 Mutanten, 981 gültig, 961 getötet, 20 überlebt) sind nicht nachgeprüft.
* Zusätzlich mit eigenem Skript gegen RIS: alle 31 Rechtssätze der neuen Module stimmen in Wortlaut und Geschäftszahl.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `Tariftabelle.fassungAm`, `betrag`, `betragZeitversaeumnis` | § 25, VO BGBl. II Nr. 379/2007, 393/2015, 131/2023 | stimmt |
| `ansatz`, Stufentabellen TP 1, 2, 3 A bis C, Promillesätze, Höchstbeträge | Anlage 1 TP 1 bis 3 | stimmt |
| `ansatzTP5`, `ansatzTP8` | TP 5, TP 8 | stimmt |
| `ordne`, `zuordnen` | TP 1 bis 3 | Zuordnung stimmt; Stichtag (Befund 18) |
| `schriftsatzEntgelt` | Anmerkungen zur Verbandsklage | Abweichung (Befund 6) |
| `abgegolten`, `erhoehungEV`, `erhoehungVorabentscheidung` | TP 3 Anm 2 bis 5 | stimmt; Anm 1 fehlt (Befund 3) |
| `rang`, `weitereStunden`, `weitereStunde` | TP 2, TP 3 A bis C | stimmt |
| `Tagsatzung.entgelt`, `verbandsklageMoeglich` | TP 3 A III, Anmerkungen | Abweichung (Befund 7) |
| `wartezeit`, `abberaumt` | Anmerkungen zu TP 2 und 3 | Beträge stimmen; Schlüssel (Befund 15) |
| `Strafsachen.entgelt`, `satzImKostenersatz`, Wartezeit, Abberaumung | TP 4 samt Anm 1 bis 3 | Faktoren stimmen; Befunde 9, 10 |
| `briefentgelt`, `informationsentgelt` | TP 5, TP 6 | stimmt |
| `geschaeft`, `anwaltsgeschaeft` | TP 7 Abs 1, Abs 3 | stimmt |
| `vollzugsbeteiligung` | TP 7 Abs 2 | Befund 8 |
| `besprechung` | TP 8 | stimmt |
| `reisekostenAnspruch`, `reisekosten`, `zeitversaeumnis`, `uebernachtung` | TP 9 | Beträge stimmen |
| `hoechsteKlasse`, `stadtfahrtVerguetet`, `verpflegung` | TP 9 Z 1, Z 2 | verkürzt (Befunde 16, 17) |
| `Uebergang.grenze`, `neuesRecht` | Art 4, 5, 10, 11, 16, 17, 96 | Daten und Anknüpfung stimmen; Gegenstand fehlt (Befund 5) |
| Paket-1-Änderungen (§§ 4, 5 Abs 1, 11, 12, 23) | Art 10 § 2 Abs 4 BGBl. I Nr. 113/2003 | stimmt |

## Satz für Satz (Zusatzfragen)

1. **Tariftabelle:** Jede Stufe, der Zuschlag je Verordnung (11,5 vH, TP 9 Z 4 4 vH; 12 vH; 20 vH), die Höchstbeträge und die 106 geprüften Einzelwerte stimmen mit den drei Anlagen der Verordnungen. Die Verordnungen wirken nacheinander, aufgerundet je auf 10 Cent; das entspricht § 25 und den Anlagen. Die Verbandsklage-Deckel stehen in keiner Verordnung.
2. **Gegenprobe, 10 Cent:** Bei 53 799,35 Euro (TP 1) ergibt sich 110,70 + 1,7459 = 112,446, also 112,40; bei der Fassung 2016 93,946, also 93,90. Die Liste rundet offenbar zweimal. Das Modell ist richtig; dieselbe Liste nennt an anderer Stelle 93,90. Weitere Entscheidungen, alle mit dem Modell vereinbar:
   * OLG Linz 7 Bs 100/26v (10. Juni 2026): TP 4 76,90 und 153,80; TP 2 35,10; TP 1 11,10.
   * OLG Wien 17 Bs 128/26m (7. Mai 2026): TP 2 130,20 bei 5 986,06.
   * OLG Innsbruck 1 R 196/25w (28. Jänner 2026), Bemessungsgrundlage 16 538,54: TP 5 43,80; TP 6 87,60; TP 8 kurz 69,80.
   * OLG Innsbruck 12 Bs 35/25d (21. Jänner 2026): TP 7 Abs 2 280,80 bei 27 600.
   * OLG Linz 11 Ra 50/24p (17. Februar 2025): TP 8 207,90 und 172,50.
   * OLG Wien 16 R 23/25g (22. April 2025) und 2 R 17/25x (11. April 2025): TP 9 Z 4 33,90 (brutto 40,68).
3. **TP 1 bis 3:** Die Zuordnung entspricht sonst dem Wortlaut. Forderungsanmeldung in der Insolvenz: TP 2 I Z 4 trägt, weil TP 1 sie seit 2017 nicht mehr nennt (Befund 2). Eine Entscheidung, die zwischen TP 1 und TP 2 entscheidet, habe ich nicht gefunden. OLG Linz 11 R 24/25s (9. Dezember 2025) und OLG Wien 15 R 41/25x (8. April 2026) sprechen für die Anmeldung wegen § 254 Abs 1 Z 1 IO gar keinen Ersatz zu. RS0124302 betrifft altes Recht.
4. **Tagsatzung:** Erste und weitere begonnene Stunde, Wartezeit, Abberaumung und doppelter Betrag stimmen. Null Minuten als erste Stunde ist als Annahme offengelegt. Die Spanne für die Hälfte mit und ohne Höchstbetrag ist vertretbar. Offen bleiben Befunde 7 und 15.
5. **TP 4:** Die Ziffern und Faktoren stimmen. Die zwei Lesarten in zweiter Instanz sind offengelegt. Offen bleiben Befunde 9 bis 11. Das Verhältnis zu §§ 393 bis 395 StPO ist im Modul nur als Verweis auf `StPO` genannt; ein widersprechender Betrag ist mir nicht aufgefallen (nur Textsuche).
6. **TP 5 bis 9:** Beträge und Deckel stimmen. Der Vorbehalt des Einheitssatzes (§ 23 Abs 1) ist unter ‚Nicht modelliert‘ genannt. Offen bleiben Befunde 8, 16, 17.
7. **Übergang:** Daten und Anknüpfungen stimmen, auch an beiden Grenztagen. Der Gegenstand je Regel fehlt (Befund 5). Die Umstellungen in §§ 4, 5, 11, 12 und 23 sind richtig. TP 1 bis 3 gelten nach Art 10 § 2 Abs 4 ebenfalls nur für nach 2004 anhängige Sachen; `Tariftabelle` legt offen, dass das Voraussetzung ist. §§ 7, 8, 10, 16 und 22 sind im Paket nicht umgestellt; praktisch betrifft das nur Verfahren, die vor 2005 anhängig wurden. Ob bei Rechtsmitteln und Exekution ‚die Sache‘ das Grundverfahren ist, sagt der Wortlaut nicht; `anhaengig` ist eine Eingabe. BGBl. I Nr. 85/2024 hat laut § 26a Abs 7 nur eine Inkrafttretensregel. BGBl. I Nr. 10/2017 und 19/2020 knüpfen an die Leistung an (§ 26a Abs 1 und 2). Zu BGBl. I Nr. 52/2009 und 111/2010 habe ich keine Übergangsbestimmung im RATG gefunden; die Novellen selbst habe ich nicht gelesen.
8. **CORRECTIONS.md:** Eintrag fehlt (Befund 4).
9. **Rechenprobe:** 5 000 Euro: TP 2 104,60; TP 3 A 208,20. TP 8 kurz: 4/10 von 85,80 = 34,32, gerundet 34,30. 90 Minuten: 208,20 + 104,10 = 312,30. TP 9 Zeitversäumnis: 24,10, mit 4 vH 25,10, dann 28,20 (2016) und 33,90 (2023); Wegstunde 17,90. TP 4 an den Werten aus OLG Linz 7 Bs 100/26v. Übergang an beiden Grenztagen. Alle stimmen. Die Fragen sind kurz; Mängel: Befunde 1, 12, 21. Umsatzsteuer und Einheitssatz werden in Frage 1 und 3 genannt, in Frage 2 auch.
10. **Nicht modelliert:** TP 3 D steht nicht in der geltenden Anlage (geprüft). Offizialsachen nennt TP 4 nicht. § 9 Abs 4 ist als nicht modelliert genannt, ohne Grund. Es fehlen die Einträge aus Befunden 3 und 10.
11. **Ergebnistypen:** `none` steht zugleich für ‚vor der Fassung‘, ‚nicht geregelt‘ und ‚Eingabe unmöglich‘ (besonders `Tagsatzung.entgelt`). `vollzugsbeteiligung` mischt ‚offen‘ mit ‚kein Anspruch‘ (Befund 8). Tautologie und schwache Sätze: Befunde 13, 17.
12. **`@key`:** Falsch zugeordnet: Befund 15. Weil die Schlüssel der Anlage mehrfach belegt sind, habe ich nicht jeden einzeln als ‚dort gerechnet‘ bestätigen können.
13. **Rechtsprechung:** siehe Tabelle unten. TP 7 (20 Treffer gelesen): keine ändert einen gerechneten Betrag. Für Modell oder Annahmen beachtlich sind RS0120186 (OGH 2 Ob 155/05s, Ortsaugenschein des Sachverständigen), RS0073187 (Zeitversäumnis neben Einheitssatz), RES0000101 (13 R 285/05t) und RES0000038 (13 R 50/04g) zur Notwendigkeit beim Exekutionsvollzug.
14. **Widersprüche:** Zu Paket 1 nur die Antwort zum Einheitssatz (Befund 1) und die Verbandsklage-Prüfung (Befund 6). Außerhalb von `RATG/` und der Frageseite rechnet kein Modul Tarifbeträge (Textsuche). § 398 Abs 2: Befund 19.
15. **Werkzeuge, Tests, Köpfe:** siehe oben. Spannungen ‚keine‘ sind zulässig. Uebergang und die übrigen neuen Module haben einen Befund. Der Befund in `Schriftsaetze` zur Forderungsanmeldung ist falsch (Befund 2). Fehlende Grenztests: Befunde 13, 17.

### Einordnung der Rechtsprechung

| Nummer | Ergebnis |
|---|---|
| RS0121915, RS0126466, RI0100089, RS0143767, RI0100068, RS0081203 | passt |
| RW0000864, RW0000614, RRI0000048, RG0000016 | passt |
| RS0124302 | passt zum alten Recht; Datum des Wechsels falsch (Befund 2) |
| RS0072844, RS0121828, RL0000224, RW0000495, RGZ0000085, RSP0000057 | passt |
| RES0000027, RI0000120, RS0072241, RI0000077, RS0073096, RS0074110 | passt |
| RS0072850, RS0072849, RSP0000022, RS0072845, RRD0000025 | passt |
| RS0074145 | passt zur Zeitversäumnis; die Ausdehnung auf alle Reisekosten nach TP 9 ist eine eigene ‚sinngemäß‘-Lesart |

Nicht zitiert, aber gegenläufig: RW0000884 (OLG Wien 133 R 122/17i, 1 R 171/18a: Verständigung als Auftrag, TP 3 A) gegen RKL0000132 (LG Klagenfurt 3 R 197/13z: kein Auftrag). Eine Erwähnung bei der Befundaufnahme wäre sinnvoll.

## Eigene Mutanten

Keine (im Auftrag ausgeschlossen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build, kein Gate, keine Mutation; die Sätze sind nicht vom Kernel bestätigt.
* Kundmachungsdatum von BGBl. I Nr. 98/2001 (Annahme 7. August 2001).
* Die Novellen BGBl. I Nr. 52/2009 und 111/2010 im Wortlaut.
* Rechtsprechung zu ‚anhängig geworden‘ bei Rechtsmitteln und Exekution.
* Jeder einzelne `@key` der Anlage.

## Zusammenfassung

Klasse 1: 2. Klasse 2: 10. Klasse 3: 5. Klasse 4: 4.

1. K1: Einheitssatz in der Werklohnfrage ist doppelt, nicht 60 Prozent.
2. K1: Forderungsanmeldung steht seit 2017, nicht seit 2021, nicht mehr in TP 1.
3. K2: TP 3 Anmerkung 1 fehlt.
4. K2: Eintrag in CORRECTIONS.md fehlt.
5. K2: Übergangsregeln ohne Gegenstand.
6. K2: Verbandsklage-Deckel für jede Verfahrensart.
7. K2: Befundaufnahme im Verbandsklageverfahren liefert nichts.
8. K2: TP 7 Abs 2 ohne Rückfall auf Abs 1.
9. K2: Deckel der Kostenbeschwerde Privatbeteiligter als Lesart nicht offengelegt.
10. K2: TP-1-Vorbehalt bei TP-4-Eingaben fehlt.
11. K2: 307,60 Euro nicht vom OLG Innsbruck gerechnet.
12. K2: Fragen ohne Vorbehalt der Vereinbarung.
13. K3: tautologisches Konjunkt.
14. K3: unmögliche Eingaben festgeschrieben.
15. K3: falsche Schlüssel bei Wartezeit und Abberaumung.
16. K3: zwei Identitätsfunktionen.
17. K3: Verpflegung ohne Tage, zwei schwache Sätze.
18. K4: 27. statt 17. Juli 2021.
19. K4: Befund zum Verweis auf § 398 Abs 2 ZPO.
20. K4: Gegenprobe-Aussage zu TP 5, 6, 8, 9.
21. K4: Antwort zum Anruf schwer verständlich.

**Urteil: nach kleinem Fix.** Vor dem Zusammenführen sollten die Befunde 1 bis 6 behoben sein; die übrigen sind kleine Korrekturen oder Offenlegungen.

## Erledigung

Stand 24. Dezember 2026. Alle 21 Befunde wurden am Normtext nachgeprüft; alle tragen.

1. Die Antwort zur Werklohnklage nennt 120 Prozent (125,52 Euro bei 104,60 Euro), ohne bedingten Zahlungsbefehl 60 Prozent
   (§ 244 Abs 2 ZPO), und den Vorbehalt der Vereinbarung.
2. Die Forderungsanmeldung steht seit 1. Jänner 2017 nicht mehr in TP 1 IV, die im Restrukturierungsverfahren seit 17. Juli 2021.
   Modulkopf, Sätze und Paketbericht sind berichtigt.
3. TP 3 Anm 1 ist gerechnet: neuer Schriftsatz `abaenderungsantragZulassung`, Zuordnung `enthaltenIn`, Betrag null
   (`ratgSchriftsatz_abaenderungsantrag`). Die 154 Sätze der Anlage sind einmal von Hand durchgegangen: Außer TP 3 Anm 1 ist
   jeder entweder gerechnet oder unter ‚Nicht modelliert‘ genannt (TP 7 Abs 1 Zeitversäumnis und Massenbeförderung stehen dort,
   TP 9 Anm 2 deckt eine Eingabe).
4. `CORRECTIONS.md` hat eine Zeile zu §§ 4, 5, 11, 12 und 23.
5. Jede Übergangsregel nennt ihren Gegenstand in Zitat und Doc-Text; `neuesRecht` verlangt die Bestimmung und antwortet außerhalb
   des Gegenstands nicht (`ratgUebergang_ausserhalb`, `ratgUebergang_gegenstand`).
6. und 7. Schriftsätze und Tagsatzung benutzen dieselbe Prüfung `verbandsklagePruefung`; die Befundaufnahme liefert im
   Verbandsklageverfahren eine Spanne aus beiden Höchstbeträgen (`ratgTagsatzung_befund_verbandsklage`).
8. `vollzugsbeteiligung` fällt wie `geschaeft` auf den Satz nach Abs 1 zurück, bei offen mit Spanne.
9. Der Höchstbetrag der Kostenbeschwerde des Privatbeteiligten ist eine Spanne zwischen Hälfte und vollem Anklagesatz, als Annahme genannt
   (`ratgStrafsachen_kostenbeschwerde`).
10. Neue Eingabe `unterTarifpost1`; fällt die Eingabe unter TP 1, verweist das Ergebnis dorthin.
11. ‚Im Kostenantrag verzeichnet‘ statt gerichtlich bestätigt.
12. Jede der drei Fragen nennt, dass der Tarif gegenüber dem eigenen Anwalt nur ohne andere Vereinbarung gilt.
13. Der tautologische Satzteil ist durch den ausgerechneten Betrag ersetzt.
14. Unmögliche Eingaben sind nicht mehr festgeschrieben.
15. `wartezeit` und `abberaumt` tragen die Schlüssel der Anmerkungen, `z2/lita` und `z2/litb` liegen bei `rang`.
16. Die Durchreicher sind durch `klasse` (höchste oder nächstniedrigere) und `fahrpreisImKanzleiort` ersetzt.
17. `verpflegung` rechnet je Tag ab drei Stunden; `ratgTarif_monoton_stufen` prüft auch den Ansatz; `ratgStrafsachen_offizial` ist
    verschärft.
18. Stichtag der Listen ist der 17. Juli 2021.
19. Befund im Modul `Schriftsaetze`: TP 1 II lit f verweist auf den alten § 398 Abs 2 ZPO. Keine eigene Fehlerseite, weil die neue
    Fassung nur für nach 2002 eingebrachte Klagen gilt (Art XI Abs 2 BGBl. I Nr. 76/2002; AGENTS.md 8a).
20. Die Entscheidungen stehen in der Gegenprobe des Paketberichts, als Testfälle in `ratgNeben_gegenprobe` und
    `ratgStrafsachen_gegenprobe`. Eine Abweichung: In 11Ra50/24p sind die 207,90 Euro, die das Erstgericht zugrunde legte, nach
    dem Modell der Betrag für 20 900 Euro seit Mai 2023, nicht für 23 000 Euro (213,80). RW0000884 und RKL0000132 sind bei der
    Befundaufnahme erwähnt.
21. Die Antwort zum Anruf besteht aus kurzen Sätzen: Regel, dann Wahlrecht.

Außerdem trennt ein neuer Ergebnistyp `Entlohnung` die Fälle ‚vor der Fassung‘, ‚nicht geregelt‘, ‚Eingabe unmöglich‘ und ‚andere
Tarifpost‘. Die Tariftabelle ist unverändert.

Offen: Ob die besonderen Verbandsklage-Höchstbeträge neben der Vorabentscheidung des EuGH gelten, bleibt ungeregelt. Der Höchstbetrag
der Kostenbeschwerde Privatbeteiligter und die Befundaufnahme ohne ausdrücklichen Auftrag bleiben offen.

Mutation der geänderten Definitionen (`-j 1`): 590 Mutanten, 527 gültig, 524 getötet, 3 überlebt, alle ohne anderes Ergebnis
(ein nicht erreichbarer Zweig in `schriftsatzEntgelt`, zwei am Höchstbetrag von 185 Euro in TP 8). Die Zahlen je Modul stehen im
Paketbericht. Kein Gate und kein Vollbau.

## Gate

Volles Gate am 24. Dezember 2026 auf `099df0d8e`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
