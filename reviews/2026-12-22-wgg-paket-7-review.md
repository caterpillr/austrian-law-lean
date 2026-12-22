# Review WGG Paket 7 (Commit 5a0b6aa6), 22. 12. 2026

## Befunde

Pfade relativ zu `AustrianLawLean/WGG/`.

### Klasse 1 (falsches Recht)

1. **§ 20 Abs 5, § 39 Abs 29** (`p20/abs5/z1/satz2`), `Mietrecht.lean:307`: Die neue Annahme sagt, bei Beendigung nach dem 30. September 2006 lägen „alle Aufwendungen der letzten zwanzig Jahre nach dem 1. März 1991“. Das ist falsch: Bei Beendigung zwischen 1. 10. 2006 und 28. 2. 2011 reichen zwanzig Jahre bis 1986 zurück, wo nach Art 5 Abs 3 BGBl. 68/1991 (`UebergangNovellen.ersatzregel1991`) für ungeförderte Aufwendungen ein Zwanzigstel gilt. Zudem betrifft § 39 Abs 29 nur Abs 5 Z 4 und 4a, nicht Z 1.
   Richtig: Annahme „Beendigung nach dem 1. März 2011“ (oder Verweis auf `ersatzregel1991`) an `ersatz`. Den Stichtag aus Abs 29 an `anzeigefrist` (Z 4) und `verlustWegenMangel` (Z 4a) setzen. Die Zeile im Paketbericht („Mietrecht.ersatz | Beendigung nach dem 30. 9. 2006“) ebenso ändern.
2. **§ 14 Abs 8 Z 1** (`p14/abs8/z1`), `Entgeltverwendung.lean:193`: `verteilung8` rechnet 25 vH vom Rest nach den Verwaltungskosten. Der Text sagt „25 v.H. des Entgelts“, was auch (und dem Wortlaut nach eher) das ganze Entgelt meint; bei 1100/100 also 275 statt 250. Weder Spannung noch Annahme nennt das.
   Richtig: beide Lesarten rechnen und nur bei Übereinstimmung eine Zahl geben, oder die Wahl als Lesart im Kopf und an der Funktion ausweisen.
3. **§ 14d Abs 5 Satz 2** (`p14d/abs5/satz2`), `EvbPflicht.lean:133`: `anerkannt` kennt weder „begründete“ Einwendungen noch „soweit“; eine rechtzeitige unbegründete Einwendung ergibt `nein`. `Jahresabrechnung.anerkannt` hat für dieselbe Art Frist den Parameter `begruendet`.
   Richtig: `begruendet : Wertung` wie dort, und „soweit“ als Teil (nicht bestrittener Teil anerkannt) oder ausdrückliche Annahme. Auch die Verlängerung um sechs Monate nach § 39 Abs 31 lit b fehlt (dort `schlussabrechnungNach39Abs31`).
4. **§ 13 Abs 5 mit § 39 Abs 9** (`p13/abs5`), `Wiedervermietung.lean:71`: `vergleichsentgeltZulaessig false .sonstigeRaeumlichkeitOderLiegenschaftsteil` gibt `ja`, auch für Einstell- und Abstellplätze in Altbauten, für die Abs 9 § 13 Abs 5 ausschließt. Das steht nur im Paketbericht, weder an der Funktion noch im Modulkopf.
   Richtig: Annahme an Funktion und Kopf („nicht für Einstell- und Abstellplätze in Baulichkeiten nach § 39 Abs 8“) oder Eingabe dafür.
5. **§ 14d Abs 4 mit § 39 Abs 19** (`p14d/abs4/satz1`), `Entgelt.lean:343` gegen `EvbPflicht.lean:104`: `evbRueckerstattungFaellig 1990 2026 false = true`, `rueckzahlbar39Abs19 ⟨1990,…⟩ = nein`. Zwei Antworten auf dieselbe Frage; das Paket hat den Tag in `Entgelt` getaggt und Abs 19 daneben gestellt, ohne beide zu verbinden. Der Fehler in der alten Funktion ist älter als das Paket.
   Richtig: Annahme „Einhebung ab 1994 (§ 39 Abs 19)“ an `evbRueckerstattungFaellig` oder Jahr < 1994 → `false`.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

6. **§ 20 Abs 1 Z 3** (`p20/abs1/z3/s1`), `Mietrecht.lean:360`: `mrgGeltung .eigentumsuebergang` ist für jede Bestimmung `offen`. Z 3 Schlussteil ordnet aber „§§ 15h bis 20 Abs. 1 Z 1 lit. b“ weiterhin sinngemäß an, also die lit a und b (nicht lit c). `entgeltregelnGelten` wertet dieselbe Aufzählung schon aus.
   Richtig: `mrgNachLitAB b` für diese Lage (mit Vermerk ‚sinngemäß‘); Z 2b prüfen (dort „die in Z 3 genannten Bestimmungen dieses Bundesgesetzes“).
7. **§ 20 Abs 1 Z 1 lit c** (`p20/abs1/z1/litc/satz1`), `Mietrecht.lean:360`: ohne Ausnahme `offen` für §§ 12 bis 14 MRG. Der Satzbau allein ist zweideutig, das Gesetz löst es aber: Träfe der Ausschluss alle Verträge, wäre die Nennung der §§ 11 bis 14 in lit b leer (§ 11 ausgenommen), und § 20 Abs 4 setzt den Eintritt nach §§ 12, 14 MRG bei Genossenschaften voraus. Weder Abs 4 noch dieses Argument steht im Kopf.
   Richtig: `gilt` ohne Ausnahme, mit beiden Gründen als Begründung; wird `offen` behalten, beide Gründe nennen.
8. **§ 39 an den §§ 13, 14, 14d** fehlt an den Funktionen:
   * Abs 3 **Satz 3** (Verwaltungsvereinigungen: Rücklage höchstens 50 vH des Höchstausmaßes) fehlt ganz, auch im Bericht; `ruecklageHoechst` (`Entgelt.lean:227`) gibt für sie das Doppelte. Der Bericht führt Abs 3 als „berücksichtigt“.
   * Abs 8 Z 4 (Senkungen bleiben), Abs 18 Z 1 (Werte nach der Schillingeröffnungsbilanz für Z 1 und 3), Abs 31 (§ 14 Abs 2b, § 14d Abs 1a erst ab 2007 bei älterem Wohnungseigentum; `gebunden2b`, `erhaltungskosten`): nur im Bericht, in keinem Modulkopf und an keiner Funktion.
   Richtig: je eine Annahme an der Funktion (`Bestandteile`, `ruecklageHoechst`, `gebunden2b`, `erhaltungskosten`), Abs 3 Satz 3 besser rechnen.
9. **Funktionen ohne ihren Tatbestand oder ohne verlangte Wertung:**
   * `verteilung8` (Entgelt nach § 13 Abs 5), `fehlbetrag2a` (`EvbErhoehung.lean:163`, Vermietung im Wohnungseigentum der Bauvereinigung), `zuordnung8` (`Herstellungskosten.lean:263`, zur Sanierung erworben, obwohl `erwerbAufteilung` die Eingabe hat).
   * `vorlaeufigAussprechbar` (`EvbErhoehung.lean:300`): ohne Grundsatzentscheidung nach Abs 3.
   * `ersatzVoraussetzungen` (`Mietrecht.lean:383`): „einer Wohnung“ fehlt.
   * `gebunden2b` (`EvbErhoehung.lean:209`): „angemessene Erhöhung“ fehlt (die Stellungnahme betrifft die Kosten).
   * `grundwertNach2c 1000 (some 700) 1200 = 1200` liegt über dem Verkehrswert; für tatsächliche Kosten über dem Verkehrswert sagt Abs 2c nichts (`Herstellungskosten.lean:172`).
10. **§ 20 Abs 3** (`p20/abs3`), `Kuendigungsgruende.lean:40`: Die Begründung trägt nicht. „sinngemäß anzuwenden“ ist gerade die Anordnung der Übertragung: Stimmt der Mieter ohne grobes Verschulden vor Schluss der Verhandlung erster Instanz der Erhöhung zu, ist die Kündigung aufzuheben (Kosten ersetzt der Mieter). `MRG.Kuendigung.ausgang` ist auf Z 1 zugeschnitten, eine kleine eigene Funktion mit `Wertung` fürs Verschulden genügt.
    (§ 14 Abs 5b: Begründung trägt, reine Verordnungsermächtigung; nichts zu rechnen. Alle anderen `@nicht-modelliert` tragen; bei `p14/abs1/satz1` wäre „keine vertragliche Vereinbarung erforderlich“ rechenbar, gering.)

### Klasse 3 (schwacher Satz oder Test)

11. **§ 20 Abs 1 Z 1 lit a/b**, `Mietrecht.lean:348`: Die Aufzählung, der Kern der Ergänzung, ist fast ungeprüft. Mutant M1 (von elf ausgeschlossenen Gruppen nur `p17bis18b` belassen) überlebt. Richtig: ein Satz über die ganze Liste (`filter (mrgNachLitAB · = .giltNicht) = […]`, ebenso `nachMassgabe`).
12. **§ 14 Abs 2b Schlussteil Satz 2**, `EvbErhoehung.lean:200`: `vollstaendig` ist nur für `ausmass` geprüft; M2 (nur `a.ausmass`) überlebt. Richtig: jede Angabe einzeln `false`.
13. **§ 14d Abs 2**, `Entgelt.lean:312`: 46 überlebende Tabellenmutanten sind vermeidbar. Die Tabelle stimmt in allen 30 Zeilen mit der Veröffentlichung überein und lässt sich ganz binden: ersten fünf Werte 61, und `evbTabelle2026.drop 4 = (List.range 26).map (fun k => (61000 + 7210 * k + 500) / 1000)` (nachgerechnet, alle 26 Werte; Abschrift-Kontrolle, keine Rechtsregel; die Veröffentlichung spricht seit 2024 von interpolierten Zwischenstufen). Ein zweiter Satz für `stand2026 = ⟨Tabelle[0], Tabelle[29]⟩` tötet die übrigen drei.
14. **§ 14 Abs 3a Satz 3** (`p14/abs3a/satz3`), `EvbErhoehung.lean:276`: `hoechstBeiBaumassnahmen` gibt nur die Eingabe zurück. Nicht so behalten: zusammenlegen zu einer Funktion mit Tatbestand, etwa `obergrenze (g) (baumassnahme13Abs7 : Bool) (jahre) := if baumassnahme13Abs7 then g.hoechstCent else evbSatz g jahre`, Satz und Schlüssel dorthin.
15. **Sätze ohne eigenen Gehalt:** `abs2a_wie_abs2` (`EvbErhoehung.lean:169`, trägt `p14/abs2a/satz2`, zeigt nur Arithmetik; „Abs 2 sinngemäß“, also Begehren, Zeitraum, Festsetzung, ist nicht gezeigt), `eigenmittel13Abs2b` (`Herstellungskosten.lean:161`, prüft Funktionen zu § 17b aus `Umfinanzierung`).

### Klasse 4 (Prosa)

16. `Entgelt.lean:399/416`: Die Annahme „Mietvertrag nach dem 31. Dezember 2015“ steht an Hilfsfunktionen, die `WohnungseigentumPreis`, `Vereinbarungsschranken` und `EndabrechnungEinwendungen` für §§ 14e, 18, 21 WGG verwenden, wo sie nicht gilt. Richtig: „bei Anwendung auf § 13 Abs 4b“.
17. `Wiedervermietung.lean:42` (ebenso „Offen und zu prüfen“ im Bericht): 2,12 Euro für § 13 Abs 6 ist keine Übertragungsannahme. Die Veröffentlichung nennt „§13 Abs. 6 WGG, § 14 Abs. 7a WGG, § 39 Abs. 18 WGG“ in einer Zeile. Das so sagen (auch das Zitat in `Entgelt` nennt nur „Grundentgelt nach § 14 Abs 7a“).

## Zusatzfragen

1. **Übergangsrecht:** Die Behauptung des Agenten zu Fragen, Fällen und Prüfungen stimmt. `Fragen/` und `Faelle/Genossenschaftswohnung` rufen keine der Funktionen mit neuer Annahme auf außer `entgeltregelnGelten`, `richtwertMietzinsAnwendbar` (Entscheidung heute, Vertrag 2010: unbedenklich) und `befristungZulaessig` (künftiger Vertrag). `gefahrenauftrag`, `hoechstNachBefristung`, `unwirksamerTeil`, Fristen, `ersatz`, § 16, § 22, § 5, § 10a werden dort nicht verwendet. `Pruefungen/Mietvertragscheck` und `Mietzins` importieren kein WGG-Modul und führen gemeinnützige Bauvereinigungen als nicht entschieden. Keine Leserin mit Altvertrag bekommt dort eine falsche Antwort. Falsch ist nur die Annahme selbst bei `ersatz` (Befund 1). `EndabrechnungEinwendungen` ruft die Fristfunktionen für § 18 auf (Befund 16).
2. **§ 39:** einschränkend sind Abs 3 (Satz 2 und 3), 8 Z 1 und 4, 9, 10, 18 Z 1, 19, 31, 34, 36 Satz 3; Abs 29 betrifft § 20 Abs 5 Z 4/4a, Abs 32, 33, 39, 40 die Wertsicherung und Altbeträge. Lücken: Befunde 1, 3, 4, 5, 8.
3. **§ 13 Abs 2 bis 8:** Bestandteile, „soweit“ (Z 3, lit a), Deckel 18 Monate, Grenztage, Abs 6 mit Geltungstag (`deckelAm`) in Ordnung. Voraussetzungen: Befunde 4, 9. Der Betrag nach Abs 7a gilt auch für Abs 6 (Befund 17).
4. **§ 14:** Befunde 2, 8, 9, 14, 15. Fünf- und Fünfzehnjahresgrenze beidseitig geprüft. Abs 2 bis 4: Zuständigkeit und Zeitraum in Ordnung.
5. **§ 14d:** Sätze und Rundung der Valorisierung in Ordnung, Abs 5 Befund 3, Abs 4 Befund 5. Tabelle gegen die Veröffentlichung (Stand 1. 4. 2026, gbv.at, am 22. 12. abgerufen): alle 30 Zeilen gleich. Bindung: Befund 13.
6. **§ 20:** lit a/b-Liste inhaltlich richtig, Befunde 1, 6, 7, 10, 11.
7. Befund 14.
8. Befund 10.
9. Zwei Antworten: Befunde 3 (`Jahresabrechnung`), 5 (`Entgelt`/`EvbPflicht`). `ungedeckteKosten` und `befristeterEigenmitteleinsatz` werden wiederverwendet. `evbAnrechnung` und `uebertragungInRuecklage` unterscheiden sich nur um die Zeitprüfung (im Kopf genannt). Zu `MietzinsNachEigentumsuebertragung`, `Vereinbarungsschranken`, `AnwendungSchlussbestimmung` kein Widerspruch gesehen.
10. Umkehrschlüsse: keiner gefunden. Tote Parameter/Eingabe zurück: Befund 14. Bericht mehr als Code: „§ 39 Abs 3 berücksichtigt“ (Befund 8), Abs 9 nur im Bericht (Befund 4).

## Werkzeuge

* `stellen --streng` (neue Module, `Entgelt`, `Mietrecht`): 45/45 Absätze, 182/182 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (dieselben): 0 Fehler, 0 Hinweise; 11 Rechtssatz-Zitate geprüft. Die fünf nur kommentierten Altmodule nicht erneut geprüft.
* `mutiere` (Bericht gelesen, `mutiere.log`/`mutiere2.log`): Zahlen im Paketbericht stimmen mit den Protokollen (zweiter Lauf für fünf Module). Gleichwertige Überlebende plausibel. Unzureichend behandelt: die Tabelle (Befund 13). Nicht vom Werkzeug erfasst: Konstruktorlisten und Konjunktionsglieder (Befunde 11, 12).

## Satz für Satz

* § 13 Abs 2 bis 3, 7, 8 (`Herstellungskosten`): Befunde 9, 15, sonst in Ordnung.
* § 13 Abs 4 bis 6 (`Wiedervermietung`, `Wertsicherung`): Befunde 4, 17; Regeln je Jahr, Deckel, Hälfteregel, Rundung, 1. April in Ordnung.
* § 14 Abs 1, 1a (`Entgelt`): Befunde 8, 16.
* § 14 Abs 2 bis 5 (`EvbErhoehung`): Befunde 9, 12, 14, 15.
* § 14 Abs 5a bis 9 (`Entgeltverwendung`): Befunde 2, 9.
* § 14d (`EvbPflicht`, `Entgelt`): Befunde 3, 5, 13.
* § 20 Abs 1, 5 (`Mietrecht`): Befunde 1, 6, 7, 9, 11.
* § 20 Abs 2, 4, 6 (`Kuendigungsgruende`): in Ordnung; Abs 3 Befund 10.

## Eigene Mutanten

* M1 `Mietrecht.lean:348`, `mrgNachLitAB`: `.giltNicht` nur noch für `p17bis18b`: überlebt.
* M2 `EvbErhoehung.lean:200`, `Angaben2b.vollstaendig := a.ausmass`: überlebt.

## Gegenprobe Offenes Recht

nicht gemacht

## Nicht geprüft

* Rechtssätze selbst und ihre Einordnung (nur die Werkzeugprüfung der Zitate); RIS nicht abgefragt.
* Kein Bau der Module, kein Gate, `mutiere.py` nicht selbst gelaufen.
* Befund 6 und 7 sind Auslegung am Wortlaut ohne Rechtssatz.
* `befristungZulaessig` (älter) hat keine `Lage`, obwohl lit c nur für Z 1 gilt; nicht Teil dieses Pakets.

Keine Rechtsauskunft. Siehe README.

## Behebung

1. Behoben: `ersatz` nimmt eine Beendigung nach dem 28. Februar 2011 an (selbst gerechnet: eine Aufwendung vom 28. Februar 1991 liegt bei Beendigung am 28. Februar 2011 noch in den letzten zwanzig Jahren, `ersatzregel1991` gibt ihr das Zwanzigstel). § 39 Abs 29 steht an `anzeigefrist` und `verlustWegenMangel`.
2. Behoben: beide Lesarten (`Bezug8`, `verteilung8Nach`); `verteilung8` gibt nur bei Übereinstimmung eine Verteilung, der Betriebskostenanteil ist nie höher als der Rest.
3. Behoben mit `begruendet : Wertung` und „soweit“ als Annahme. Nicht übernommen: § 39 Abs 31 lit b. Er verlängert die Frist für die Schlussabrechnung bis 31. Dezember 2006 (zu legen bis 30. Juni 2007); § 14d Abs 5 idF 157/2015 gilt nach § 39 Abs 34 nur für Anträge und Anbote nach dem 31. Dezember 2015. Begründung im Docstring.
4. Behoben: Eingabe `stellplatzAltbau`, Ergebnis `.nein` (§ 39 Abs 9 Satz 1).
5. Behoben: `evbRueckerstattungFaellig` rechnet über `EvbPflicht.rueckzahlbar39Abs19`. Sätze 2 und 3 als Eingabe `wieDezember1993`, als Lesart mit Gegenlesart.
6. Behoben: `mrgGeltung .eigentumsuebergang` = lit a und b („sinngemäß“). Z 2b verweist auf die Bestimmungen „dieses Bundesgesetzes“, also nicht des MRG: bleibt offen.
7. Behoben: ohne Ausnahme gelten die §§ 12 bis 14 MRG, als Lesart mit beiden Gründen, Gegenlesart und RS0133811.
8. Behoben: `ruecklageHoechst` rechnet § 39 Abs 3 Satz 3; Abs 8 Z 4, Abs 18 Z 1, Abs 31 als Annahmen an `Bestandteile`, `gebunden2b`, `erhaltungskosten`.
9. Behoben: Tatbestände bei `verteilung8`, `fehlbetrag2a`, `zuordnung8`, `vorlaeufigAussprechbar`, `ersatzVoraussetzungen`; `gebunden2b` mit Wertung zur Angemessenheit; `grundwertNach2c` gibt `none`, wenn die tatsächlichen Kosten über dem Verkehrswert liegen und niedriger ausbedungen ist.
10. Behoben: `aufzuhebenNachAbs3` und `kostenersatzAbs3`.
11. Behoben: `mrg_listen` hält die ganze Aufzählung fest.
12. Behoben: `jede_angabe_noetig`.
13. Behoben: `evb_tabelle_abschrift` (Abschrift-Kontrolle) und `stand2026_aus_tabelle`.
14. Behoben: `obergrenze` mit Tatbestand ersetzt `hoechstBeiBaumassnahmen`.
15. Behoben: `abs2a_wie_abs2` ersetzt durch `begehrenZulaessig2a` und `verteilungsjahre2a`; `eigenmittel13Abs2b` durch `eigenmittel13Abs2b_grenze` (für jede Dauer).
16. Behoben: „Annahme bei Anwendung auf § 13 Abs 4b“.
17. Behoben: Veröffentlichung am 22. Dezember 2026 selbst gelesen (eine Zeile für § 13 Abs 6, § 14 Abs 7a, § 39 Abs 18); so zitiert.

Keine Rechtsauskunft. Siehe README.
