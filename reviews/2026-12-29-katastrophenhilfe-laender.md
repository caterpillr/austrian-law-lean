# Review katastrophenhilfe-laender (blind gegen den Gesetzestext, dann Lean)
Pfade relativ zu AustrianLawLean/. Klasse: 1 falsch, 2 Bedingung/Ausnahme fehlt, 3 Wortlaut/Name, 4 Stil.

## Befunde
- BgldKHG/Entschaedigung.lean:127 (auch 146) · 1 · `bvgWegOffen` sagt am letzten Tag der sechs Monate (Anmeldung 10.1., heute 10.7.) `ja`, obwohl „innerhalb von sechs Monaten ab Anmeldung“ eine Übereinkunft dann noch möglich ist (dieselbe Zählung gilt im Modul bei der Anmeldefrist als „rechtzeitig“); richtig frühestens ab 11.7., bei freiem Endtag offen. (§ 29 Abs 3 Satz 2)
- BgldKHG/Entschaedigung.lean:25, 82, 86 (Fragen:35 nur Abs 1) · 1 · „Entgangener Gewinn ist nie zu ersetzen … ohne Ausnahme“ und `.nein` auch für Personen nach Abs 2: der Ausschluss steht nur in Abs 1 (Leistungsverpflichtete §§ 25, 26), Abs 2 sagt „den Schaden“ ohne ihn. (§ 29 Abs 1 Satz 2, Abs 2)
- VbgKHG/Strafen.lean:34, 88–97 · 1 · Stichtag 31.12.2013 lässt eine Tat von 2014 nach heutigem Text beurteilen (`ja`, 2.000/14.000 Euro), obwohl § 36 laut RIS-Vermerk noch durch LGBl 44/2013 und 54/2015 geändert wurde (lit f verweist auf §§ 29a, 29b); Kopf nennt nur „72/2012“. (§ 36, § 37 Abs 4)
- BgldKHG/Strafen.lean:38 · 1 · „das Modell kennt keinen Stichtag, für Taten vor 2014 ist die Höhe nicht geprüft“ widerspricht Zeile 30 und `uebertretungAm` (Stichtag 31.12.2016). (§ 36 Abs 6)
- Fragen/Katastrophenhilfe.lean:58–63 · 1 · „verdiene 2.000 Euro … Ja, bis zu 20 Euro“ rechnet mit dem eigenen Gehalt und sagt zugleich, dieses sei nicht maßgeblich; ohne das Gehalt DKl V/2 (samt Zulagen) ist kein Betrag bestimmbar. (§ 25 Abs 1)
- Fragen/Katastrophenhilfe.lean:58–60 · 2 · „Ja“ ohne die Bedingungen: nur angeforderte Dienstleistung und nur ein durch die längere Dauer entstandener Verdienstausfall (auch VbgKHG/Entschaedigung.lean:26 „begründet den Anspruch“). (§ 25 Abs 1)
- Fragen/Katastrophenhilfe.lean:41–43 · 2 · „Feuerwehr zu einem Einsatz, obwohl kein Grund besteht“ wird mit „Ja“ beantwortet; Z 8 verlangt Mutwillen (ein gutgläubiger Fehlalarm genügt nicht) und den Einsatz des Katastrophenhilfsdienstes, nicht irgendeinen Feuerwehreinsatz. (§ 35 Abs 1 Z 8)
- BgldKHG/Entschaedigung.lean:80–84 · 2 · `.ja` ohne die Subsidiarität: das Land leistet Entschädigungen nach §§ 25, 26 nur „mangels anderer Entschädigungs- bzw. Leistungsverpflichteter“; weder Eingabe noch unter „Nicht modelliert“ (ebenso Fragen:20–23). (§ 29 Abs 1 letzter Satz)
- BgldKHG/Entschaedigung.lean:124 · 2 · `bvgWegOffen` sagt `ja` auch für eine verfristete, also verlorene Anmeldung (Kenntnis fehlt als Eingabe) und steht nicht als Annahme da. (§ 29 Abs 3 Satz 1)
- BgldKHG/Entschaedigung.lean:75, 84 · 2 · `abgegolten` unterscheidet nicht voll/teilweise: bei voller Abgeltung schuldet das Land nichts, Modell sagt `offen`. (§ 29 Abs 2 „nur insoweit“)
- VbgKHG/Entschaedigung.lean:93–94 · 2 · `festsetzungRechtzeitig` prüft nicht „Wenn eine Einigung … nicht zustande kommt“ (bei Einigung dennoch `ja`) und hat anders als `geltendmachungRechtzeitig` keinen Stichtag für Altfälle. (§ 25 Abs 4 Satz 3, § 37 Abs 3)
- VbgKHG/Strafen.lean:78 und TirKKMG/Strafen.lean:84–85 · 2 · lit c–i bzw. d–n und Tir Abs 2 liefern ohne Eingabe zum Verschulden `ja`, obwohl der Doc-Kommentar VStG § 5 „nicht geprüft“ nennt; ohne jedes Verschulden wäre `ja` falsch (Annahme nennen oder offen).
- Fragen/Katastrophenhilfe.lean:66 · 3 · „Verordnung … erhalten“: die Frist läuft ab Erlass der Verordnung (bzw. Rechtskraft), nicht ab Erhalt. (§ 25 Abs 4)
- TirKKMG/Verguetung.lean:33 · 3 · Genannter Name `fassungAb` existiert nicht (heißt `stichtag`).
- BgldKHG/Entschaedigung.lean:41 · 3 · Genannter Name `Sprengel` existiert nicht.
- TirKKMG/Strafen.lean:66–67, 116 · 3 · `Art.betreiberNotfallplan` meint nur § 12 Abs 4 (3.700), Betreiberpflichten nach § 13 (Abs 1 lit h, i) sind ebenfalls „Betreiber eines Notfallplan-Betriebes“ mit 720 Euro. (§ 28 Abs 1, 2)
- BgldKHG/Entschaedigung.lean:124 · 3 · „bvg“ liest sich als Bundesverwaltungsgericht (gemeint Bezirksverwaltungsbehörde), „Weg offen“ kollidiert mit dem Ergebnis `.offen`.
- TirKKMG/Strafen.lean:24, 40 · 4 · § 28 gliedert in Buchstaben, nicht „Ziffern“.
- TirKKMG/Strafen.lean:129, VbgKHG/Entschaedigung.lean:114 · 4 · `kostenersatz`/`kostenhaftung` sind die Identität Bool→Wertung; das eine Bool von § 35 vermengt „mutwillig veranlasst“ mit „vorsätzlich/grob fahrlässig einen Umstand herbeigeführt“.
- Fragen/Katastrophenhilfe.lean:72, 89 · 4 · Antwort beginnt mit „Ja“ auf „Wie hoch …?“ bzw. „Bis wann …?“.

## Gegengeprüft, ohne Befund
Zitate „…“ der sechs Modulköpfe stimmen wörtlich mit den Volltexten überein (maschinell, an […] geteilt).
Beträge 2.200/7.300, 2.000/14.000, 720/3.700, 0,5 % ab voller 11. Stunde, 3 Monate, 6 Monate, 2 Jahre, 1 Jahr, 8 Wochen stimmen.
Grenztage Anmeldung (30.4./1.5., 9./10./11.5.2027), Vbg 1.3.2029/1.3.2028, Tir 26./27.4.2027; Tir § 26 Ebenen/Kategorien, Stichtage Tir 1.9.2025.

## Erledigung

| Fund | Erledigung |
|---|---|
| Bgld bvb-Frist am letzten Tag der sechs Monate `ja` | behoben: `ja` erst nach Ablauf (`Datum.lt`), umbenannt `bvbWegOffen`, Beispiele angepasst |
| Bgld entgangener Gewinn auch für Abs 2 | behoben: Ausschluss im Befund und Docstring auf Abs 1 begrenzt; Abs 2 ausdrücklich nicht geregelt |
| Vbg § 36 Stichtag 2013 zu früh (Änderung 54/2015) | behoben: Stichtag 31. Dezember 2015, Kopf nennt die RIS-Fassungen |
| Bgld Strafen „kennt keinen Stichtag“ | behoben: Satz entfernt, verweist auf Geltungsbeginn |
| Vbg Frage 20 Euro (eigenes Gehalt) | behoben: Gehalt der Vergleichsgruppe als Annahme, Zulagen genannt |
| Bgld Frage Feuerwehr ohne Mutwillen | behoben: Frage auf mutwillig veranlassten Einsatz des Katastrophenhilfsdienstes |
| Bgld Subsidiarität § 29 Abs 1 letzter Satz | im Befund und unter „Nicht modelliert“ genannt, nicht als Eingabe modelliert (offen) |
| Bgld bvb-Frist ohne Prüfung der rechtzeitigen Anmeldung | im Docstring dargelegt (vorausgesetzt, Prüfung in `anmeldungRechtzeitig`) |
| Bgld `abgegolten` nicht voll/teilweise | offen: Modell antwortet `offen`; Eingabe als Bool bleibt, Befund nennt es |
| Vbg `festsetzungRechtzeitig` ohne Einigungsbedingung und ohne Stichtag | Stichtag ergänzt; Einigungsbedingung nicht modelliert (offen) |
| Vbg/Tir Verschulden für lit c–i bzw. d–n | offen: VStG § 5 nicht geprüft, Kopf nennt es; keine Änderung |
| Vbg Frage „Verordnung erhalten“ | behoben: Frage formuliert nach Erlass der Verordnung |
| Tir `fassungAb` (Name) | behoben: umbenannt in `stichtag` auch im Kopf |
| Bgld `Sprengel` (Name) | behoben: als Wortlaut-Umschreibung, kein Name |
| Tir Betreiber § 13 mit 720 Euro | kein Befund: lit h und i sind `sonst` (720 Euro) |
| Bgld `bvg` als Bundesverwaltungsgericht | behoben durch Umbenennung `bvbWegOffen` |
| Tir „Ziffern“ statt Buchstaben | offen (Stil) |
| `kostenersatz`/`kostenhaftung` vermengen Verschulden | offen: ein Bool, beschrieben im Docstring |
| Fragen mit „Ja“ auf „Wie hoch …?“ | behoben (Tirol, Vorarlberg) |
