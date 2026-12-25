# Review: Folgearbeiten AktG/GmbHG (`git diff main...aktg-folge`, Kern 29228362d)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nach kleinem Fix**. Klasse 1: 0, Klasse 2: 6, Klasse 3: 2, Klasse 4: 4. Nichts gebaut, keine Mutation, keine eigenen Mutanten, im Worktree nichts geändert.

## Befunde

1. **Klasse 2, § 25 Abs 6 GmbHG** (`GmbHG/Haftung25.lean:120-122`, `klageRechtzeitig25`; Paketbericht Punkt 6): „Zu § 25 Abs 6 GmbHG selbst wurde keine Entscheidung gefunden“ und „eine Analogie, die kein Gericht entschieden hat“ sind so nicht haltbar. OGH 8Ob522/84 (21. Februar 1985, Volltext gelesen) wendet im Prozess einer GmbH gegen ihren früheren Geschäftsführer (Untreue) die dreißig Jahre an: »sodass hier die 30-jährige Verjährungsfrist des § 1489 ABGB gilt«. § 25 Abs 6 wird in den gelesenen Stellen nicht genannt. Richtig: Entscheidung samt dieser Einschränkung anführen, Modellabsatz, Rechtsprechung, CORRECTIONS-Quelle anpassen und entscheiden, ob `straftat1489 = .ja` weiter `offen` bleiben soll (vertretbar, weil das Ende der dreißig Jahre nicht gerechnet wird und die Kurzfrist nicht erörtert ist).
2. **Klasse 2, § 228 Abs 3 AktG** (`AktG/Glaeubiger226.lean:309-316`, `mitEinziehung`): Das Modell errechnet Zahlungspflichten aus einer Verteilung, auch wenn gar nichts zu verteilen ist. Beispiel von Hand: Rest 0, A (Anteil 50, geleistet 50), B (50, 25): A bekommt 12, B zahlt 13. Ob der besondere Vertreter einziehen kann, sagt § 228 nicht (steht selbst im Modulkopf). Richtig: Reicht der Rest nicht für die Einlagen, den Nachzahlungsteil als `offen` ausgeben (eigener Zweig), nicht als gerechnete Forderung.
3. **Klasse 2, §§ 169, 175, 203, 215, 221 AktG** (`AktG/Kapitalerhoehung149.lean:157`, `GenehmigtesKapital169.lean:120`, `HauptversammlungVerschmelzung221.lean:134`): „Unmögliche Klausel ist unbeachtlich, es gilt das Gesetz“ ist für Nenner null oder Quote über eins eine bloße Annahme: kein Beleg, keine Zeile in „Annahmen“ oder „Spannungen“. Veröffentlichte `nein` werden damit zu `ja` (Beispiel `beschluss221` mit 120 Prozent und 80 von 100). Bei `.andere` gibt dieselbe Eingabe `none`. Die Begründung „nur eine größere“ trägt für Klauseln unter drei Vierteln, nicht für „mehr als alles“. Richtig: Nenner null → `none`, Quote über eins → `offen`, oder die Annahme ausdrücklich führen.
4. **Klasse 2, § 174 Abs 1 Satz 3** (`AktG/Schuldverschreibungen174.lean:93`): Die einfache Mehrheit (mehr als die Hälfte; `Kapitalmehrheit.einfach`, bei § 149 nach RS0118262 gerechnet) lässt sich nicht eingeben, `satzung` ist nur ein Bruch. Wer sie als (1,2) eingibt, bekommt bei 60 von 100 jetzt `offen`, obwohl § 149 für dieselbe Klausel `ja` rechnet. Richtig: `satzung : Kapitalmehrheit` wie in §§ 149, 237.
5. **Klasse 2, § 121 Abs 2 AktG** (offengelegt, schon vorher): `beschlussErmaechtigung169`, `beschlussAusgabe174`, `beschlussHerabsetzung175`, `aufloesungsBeschluss203`, `fortsetzungsBeschluss215` sagen `ja` ohne einfache Stimmenmehrheit, auch je Gattung (§§ 169, 174, 175). Das Ergebnis heißt „Beschluss gefasst“ und ist dann falsch. Kleinste Änderung: Eingabe `stimmenmehrheit : Wertung` wie bei `beschluss221` und per `Wertung.und` verknüpfen (bei den Gattungen Teil der Eingabe, so im Doc-Text sagen). Nur umbenennen reicht für die veröffentlichten Sätze nicht.
6. **Klasse 2, § 26 Abs 2 Satz 2 GmbHG / § 25 Abs 6** (`GmbHG/Haftung25.lean:435`, `:358`; offengelegt): Dieselbe §-1489-Frage bekommt jetzt verschiedene Antworten: `klageRechtzeitig26` (Gesellschaft) und `verjaehrungsende25AusFall` (Sachverhalt kennt die Vorsatzstraftat) rechnen nur fünf Jahre, `klageRechtzeitig25` und `verjaehrungRechtzeitig101` geben `offen`. Richtig: gleich behandeln oder im Kopf begründen.
7. **Klasse 3, § 74 Abs 2 AktG / § 20 Abs 2 GmbHG** (`AktG/VorstandVertretung.lean:326`, `wirkung74_wie_gmbh20`): Der Satz prüft zwei Punkte. Bei „nicht gewusst, aber durch Nachfragen erfahrbar“ rechnet die AG `offen` (RS0019708), die GmbH `ausgeschlossen` (keine Eingabe dafür). Richtig: diesen Unterschied als Satz festhalten oder im Doc sagen, dass nur die Stufen Kenntnis und Gutgläubigkeit verglichen sind.
8. **Klasse 3, § 170 Abs 3 / § 149 Abs 4** (`AktG/GenehmigtesKapital169.lean:473`, `einlagen170_wie_149`): „für alle Eingaben“ gilt nur für die gekoppelte Eingabe (`leistbar` ist Bool und bestimmt `ausstehend`); § 149 kennt zusätzlich `leistbar = .offen`, das § 170 nicht ausdrücken kann. Richtig: Doc und Paketbericht so einschränken.
9. **Klasse 4, § 33 Abs 1** (`GmbHG/Aufsichtsrat30k.lean:138`): Der Befund im Modulkopf sagt noch „Klage am 10. 3. 2026 rechtzeitig, am 11. 3. nicht“; das gilt jetzt nur, wenn die Vorsatzstraftat ausscheidet. Der Befund in `Haftung25` erwähnt die dreißig Jahre gar nicht.
10. **Klasse 4, § 174** (`AktG/Schuldverschreibungen174.lean:146`): Doc zu `mehrheit174_andere` sagt „einfache Mehrheit genügt dann“; der Satz darunter beweist für (1,2) bei 60 Prozent `offen`.
11. **Klasse 4, § 262** (`AktG/VorstandPflichten.lean:110`, `AktG/AufsichtsratWahl.lean:119`): `beginn80` (§§ 80, 83) und `beginn88` (§§ 88, 89, 91) kommen jetzt aus `.abs15`; § 262 Abs 15 nennt §§ 80, 83, 89 und 91 nicht (nur § 88 Abs 1 und 4). Das Datum 1. August 2009 stimmt laut RIS-Metadaten (`NOR40109214`, `NOR40109217`, `NOR40109226`, `NOR40109228`), die Herleitung nicht. Richtig: für diese wieder das Datum mit NOR-Beleg.
12. **Klasse 4, § 146** (`AktG/Grundzuege.lean:215`): Für mehr Ja-Kapital als vertretenes gibt `dreiViertelKapital` (und `satzungsaenderungBeschlossen`) `false`, überall sonst `none`. Dokumentiert und in CORRECTIONS, aber eine unmögliche Eingabe als „nicht beschlossen“. Daneben nennt der Doc von `kapitalErreicht` § 146 als Verwender; § 146 und § 45 rechnen tatsächlich mit `dreiViertelKapital`.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
| --- | --- | --- |
| `dreiViertelKapital` | § 146 Abs 1 | „mindestens drei Viertel“ stimmt (genau drei Viertel ja, 0 vertreten nein); Befund 12 |
| `kapitalErreicht` | § 149 Abs 1 Satz 1 und 2 | stimmt; Klausel höchstens Hälfte: eigene, offengelegte Lesart |
| `ausschlussZulaessig153` | § 153 Abs 3 und 4 | stimmt, nur größere Mehrheit |
| Beschluss § 160 (`mehrheit149 (nurGroesser _)`) | § 160 Abs 1 | stimmt |
| `beschlussErmaechtigung169` | § 169 Abs 2 | Kapitalquote stimmt; Befunde 3, 5 |
| `hindertAusgabe170` | § 170 Abs 3 Satz 1 bis 3 | stimmt |
| `beschlussAusgabe174` | § 174 Abs 1 | Befunde 4, 5 |
| `beschlussHerabsetzung175` | § 175 Abs 1 und 2 | Kapitalquote stimmt; Befunde 3, 5 |
| `aufloesungsBeschluss203` | § 203 Abs 1 Z 2 | stimmt; Befunde 3, 5 |
| `mehrheitErreicht215` | § 215 Abs 1 Satz 2 | stimmt; Befunde 3, 5 |
| `kapital221`, `beschluss221`, `beschlussMitGattungen221` | § 221 Abs 2 und 3 | stimmt; Befund 3 |
| `beschlussZustande45` | § 45 Abs 4 | stimmt (drei Viertel, erstes Jahr zusätzlich ein Viertel des Grundkapitals, `≤`) |
| `beschluss237`/`238`/`239` | §§ 237 Abs 1, 238 Abs 3, 239 Abs 2 | stimmt, Stimmen- und Kapitalmehrheit |
| `anteile228`, `verteilung228` | § 228 Abs 3 mit § 212 Abs 2 und 3 | Gläubiger vor Aktionären, Säumige nicht berücksichtigt, Verweis „Abs. 2 und 3“: stimmt; Befund 2 |
| `wirkungGegenDritte20` | § 20 Abs 2 mit 6Ob35/19v, 9ObA32/20a | stimmt (siehe unten) |
| `klageRechtzeitig25`/`33` | § 25 Abs 6, § 33 Abs 1, § 1489 Satz 2 | fünf Jahre und Vorsatzdelikt-Tatbestand stimmen; Befunde 1, 6 |
| `fuenfJahreRechtzeitig25` | Baustein, § 64 Abs 2, § 83 Abs 5 | Ergebnisse unverändert |
| `nichtBeachtet87` | § 262 Abs 31 Satz 2 | „nach dem 31. August 2012“ stimmt |
| `gilt79` | § 262 Abs 34 Satz 1 und 2 | „nach dem 31. Dezember 2015 beginnen“ stimmt |

## Zusatzfragen

1. **Kapitalmehrheit:** „Mindestens drei Viertel“ steht in allen gelesenen Bestimmungen, der Baustein rechnet `3·vertreten ≤ 4·ja`. Andere Mehrheit: §§ 146, 149, 174; nur größere: §§ 45, 153, 160, 169, 175, 203, 215, 221, 237 bis 239 (§ 146 für den Unternehmensgegenstand ebenso). Genau drei Viertel ja, 0 vertreten nein, mehr Ja als vertreten keine Antwort (§ 146: `false`, Befund 12). Die zusammengeführten Bestimmungen sagen dasselbe; § 221 Abs 2 formuliert „weitere Erfordernisse“ ohne Unterschied in der Rechnung. § 174 (1/2): „andere Kapitalmehrheit“ trägt „genau die Hälfte reicht nicht“ (keine Mehrheit); das `offen` dazwischen ist offengelegte Lesart; eine Entscheidung zu § 174 wurde nicht geprüft, RS0118262 spricht für die Zulässigkeit der einfachen Mehrheit (Befund 4). Unmögliche Klausel: nur Annahme (Befund 3).
2. **Stimmenmehrheit:** Ja, falsches Ergebnis in den Fällen mit Kapital-`ja` und verfehlter Stimmenmehrheit; als offengelegt Klasse 2 (Befund 5, Vorschlag dort).
3. **§ 228:** Der Text verweist auf „§ 212 Abs. 2 und 3“. Von Hand: (a) Rest 85, A 50/50, B 50/25, C 50/10 nicht gemeldet: Einlagen 75, Überschuss 10 je zur Hälfte: 55, 30, 0. (b) Rest 25: Verlust 50, je 25: A 25, B 0, keine Nachzahlung. (c) Rest 15: Verlust 60, je 30: A 20, B zahlt 5. Alle wie im Satz `verteilung_ungleiche_einlagen_228`. Verlustteilung nur unter Gemeldeten: als Lesart offengelegt. Einziehung: Befund 2. Umgekehrter Sinn von `verschiedeneGattungsrechte`: außerhalb von `Glaeubiger226` kein Aufrufer.
4. **Missbrauch:** 6Ob35/19v (25. April 2019, Privatstiftung) äußert sich zu GmbH und AG; 9ObA32/20a (24. Februar 2021, GmbH, außerordentliche Revision zurückgewiesen). Tatbestand in beiden: Pflichten im Innenverhältnis überschritten, auch ohne Schädigungsvorsatz, und dem anderen Teil »bekannt war oder sich geradezu aufdrängen musste«; Folge »schwebend unwirksam«; keine Erkundigungsobliegenheit. Grobe Fahrlässigkeit genügt bei organschaftlicher Vertretung danach nicht (in 6Ob35/19v nur für Vollmachten und in älterer Judikatur wiedergegeben). Das Modell rechnet genau das; bei Kollusion `besteht` nach RS0016736. Vergleich mit § 74: Befund 7.
5. **Dreißig Jahre:** Eigene Suche ohne `AND`: ‚1489 Geschäftsführer 25 GmbHG dreißig‘ 0 Texte; RS0034409 (8Ob276/66; 2Ob356/74; 6Ob3/15g) nur zum § 84 Abs 6 AktG; ‚GmbHG §25‘ mit ‚1489‘: RS0121358 (9ObA148/05p, Beginn ab Kenntnis), RS0034493 (2Ob566/88). In den Entscheidungstexten: 8Ob522/84 (Befund 1); 6Ob61/21w und 6Ob112/22x zu § 25 Abs 6 nicht einschlägig (nur überflogen). Materialien nicht geprüft. Fünf Jahre ab Kenntnis: stimmt (RS0121358). § 33: Der Verweis auf die „Anordnungen“ des § 25 trägt Abs 6 und damit dieselbe Frage. Texte mit „nach fünf Jahren nein“: Befund 9; in `Fragen` kein Aufrufer. `klageRechtzeitig26`: Befund 6. § 84 Abs 6 AktG: nicht als Funktion modelliert.
6. **Stichtage § 262:** § 87 1. 7. 2012, `nichtBeachtet87` 31. 8. 2012 `none` / 1. 9. 2012 Ergebnis; `gilt79` 31. 12. 2015 / 1. 1. 2016; § 79 20. 7. 2015; § 10 1. 1. 2019; § 10a 1. 1. 2014 und 30. 6. 2026; 1. 8. 2009: alle Daten unverändert. Herleitung: Befund 11.
7. **CORRECTIONS:** Sechs Zeilen verständlich; alle geänderten Ergebnisse aus der Tabelle des Paketberichts sind erfasst. Quelle der Zeile zu § 25 nach Befund 1 ergänzen. Keine neuen Option-Felder; `verify/` unverändert, Kernlogik ohne harte Verstöße. Signaturen: keine Aufrufer in `Fragen`; Doc-Reste siehe Befunde 9 und 10.
8. **Rechtsprechung:** 6Ob35/19v, 9ObA32/20a, RS0034409 im Text geprüft und richtig wiedergegeben; 8Ob522/84 fehlt. 6Ob171/15p, 2Ob566/88, 6Ob197/24z nicht erneut gelesen.
9. **Kopftexte:** Jedes geänderte Modul hat Befunde und den Schlusssatz; neue lokale Pfade durch den Diff: keine gesehen. Veraltet: Befund 9.
10. **Rechenprobe:** Grundzuege 75/100 ja, 101/100 nein. § 149: 74 999 999/100 000 000 nein. § 153: 101/100 keine Antwort. § 169: Klausel (9,10) bei 3/4 nein. § 174: (2,3) bei 70/100 ja. § 175/§ 203/§ 215: (5,4) bei 3/4 ja (Befund 3). § 221: Klausel 80, 799/1000 nein, 800/1000 ja. § 45: 2 000 001/2 000 000 keine Antwort. § 228: oben. § 87/§ 79/§ 262/§ 10: Grenztage oben. § 20: (nein, ja) `besteht`, (offen, nein) `offen`. § 25: Kenntnis 14. 6. 2026, Ende Samstag 14. 6. 2031, `offen` bis 16. 6., am 17. 6. mit `.nein` nein, mit `.ja` offen.
11. **Annahmen/nicht modelliert:** Die neuen Stimmenmehrheits-Vermerke sind ehrlich, tragen aber den Ergebnisnamen nicht (Befund 5). „§ 212 Abs 2 sagt nicht, wie“ trägt. Unmögliche Klausel ohne Annahme (Befund 3). `alleGattungen` prüft je Gattung keine Stimmen (Teil von Befund 5).
12. **Ergebnistypen:** `hinweise` meldet keine toten Parameter. Bool für unmögliche Eingaben: Befund 12; `kapital221` und `mehrheitErreicht215` sind Bool, die Aufrufer fangen die unmögliche Eingabe vorher ab. Kein neuer Umkehrschluss gefunden.
13. **@key:** `stellen --streng` ordnet alles zu; die geänderten Schlüssel werden gerechnet. `p25/abs6`, `p33/abs1` und `p228/abs3/satz2` wirklich gerechnet.

## Werkzeuge

* `stellen --streng` (21 geänderte Module): 282/282 Absätze, 514/514 Sätze; 0 Fehler, 0 Warnungen.
* `hinweise --nur-fehler`: 0 Fehler, 0 Hinweise; 246 Rechtssatz-Zitate geprüft, 23 nicht prüfbar.
* `zitate_gate`: 1501 Fehlzitate bei Bestand 1581 (Ratsche nicht verletzt).
* `kernlogik`: 0 harte Verstöße, 7 Warnungen.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Meldung. `Art` der neuen Spannung (‚Analogie‘) ist gültig.
* Mutation: nicht gelaufen (Auftrag); Angaben im Paketbericht nicht nachgeprüft.

## Satz für Satz

§§ 45, 121, 146, 149, 153, 160, 169, 170, 174, 175, 203, 212, 215, 221, 228, 237 bis 239, 262 AktG (Abs 15, 23, 31, 34, 40, 48), §§ 20, 25, 26, 33 GmbHG, § 1489 ABGB. §§ 45, 153, 160, 212, 237 bis 239: in Ordnung. Sonst siehe Befunde 1 bis 12.

## RIS-Schreibfehler

§ 175 Abs 2 „mehrer Gattungen“; § 153 Abs 3 Satz 1 „ausgeschlosssen“.

## Eigene Mutanten

keine (Auftrag).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation. VwGH, VfGH, Literatur und Gesetzesmaterialien nicht abgefragt. `verify/option_alle.json` nicht neu erzeugt. Webseite und Diagramme nicht angesehen.

## Erledigung

Jeder Befund am Normtext bzw. an der Entscheidung geprüft. Alle zwölf bearbeitet, keiner verworfen.

1. **8Ob522/84:** Im Volltext gelesen und in `GmbHG/Haftung25` angeführt, mit der Einschränkung, dass § 25 Abs 6 und die fünf Jahre nicht genannt sind. `straftat1489 = .ja` bleibt `offen`.
2. **Nachzahlung bei § 228:** `nachzahlungOffen` statt einer gerechneten Forderung; gerechnet ist nur, was je Aktionär sicher zusteht.
3. **Unmögliche Klausel:** Nenner null keine Antwort, Quote über eins `offen`, in allen Funktionen gleich.
4. **§ 174:** `beschlussAusgabe174` nimmt die Klausel als `Kapitalmehrheit` wie §§ 149 und 237.
5. **Stimmenmehrheit:** Neue Eingabe in den Beschlüssen nach §§ 169, 174, 175, 203 und 215; der ordentliche Weg des § 192 reicht sie durch (neue Eingabe `gattungsStimmen`).
6. **Verjährung:** `klageRechtzeitig26` (Gesellschaft) und `verjaehrt30f` über `nachKurzfrist25`; `verjaehrungsende25AusFall` durch `klageRechtzeitig25AusFall` ersetzt. Zu § 84 Abs 6 AktG antwortet keine Funktion.
7. **AG und GmbH:** Nicht angeglichen. 6Ob35/19v verneint eine Erkundigungsobliegenheit, betrifft aber eine Privatstiftung und gibt RS0019708 nicht ausdrücklich auf. Der Unterschied steht als Satz (`wirkung74_nachfrage_nur_ag`) und im Modulkopf.
8. **§ 170 und § 149:** Doc und Paketbericht auf die gekoppelte Eingabe eingeschränkt.
9. **§ 33:** Der Befund im Modulkopf nennt die Bedingung zur Vorsatzstraftat.
10. **§ 174 Doc:** Doc, Annahme und Satz neu gefasst.
11. **Stichtage §§ 80 und 88:** Nicht mehr aus § 262 abgeleitet.
12. **`dreiViertelKapital`:** `Option Bool`.

**Offen:**

* Liegt das Ja-Kapital unter dem gesetzlichen Mindestmaß und ist die Klausel über eins, ist die Antwort `offen`, obwohl beide Lesarten (unbeachtlich oder unerfüllbar) `nein` ergäben.
* `ausschlussZulaessig153` und `anpassungsbeschlussMehrheit262` haben keine Eingabe zur Stimmenmehrheit bekommen; sie stellen nicht fest, dass ein Beschluss gefasst ist.

**Mutation:** 184 gültige Werkzeug-Mutanten, 172 getötet, 12 überlebt, alle gleichwertig; dazu sechs Handmutanten, fünf getötet, einer gleichwertig (Einzelheiten im Paketbericht).

**Geprüft:** Geänderte Module und ihre direkten Importeure mit `--wfail` gebaut; `check_sources.sh --ohne-tests`, `zitate_gate`, `hinweise --nur-fehler`, `stellen --streng`, `kernlogik`, `hash_gate`, `test_ris`, `test_gesetze` und der Schnappschuss `gesellschaftsvertrag` sind grün. Kein Gate, kein Vollbau.
