# Review EO Paket 22 (PR #1239, §§ 403 bis 437)

Kein Befund, der den Kern der Vollstreckbarerklärung, der Fristen oder der Datenabfrage umkehrt. Offen sind vier Stellen der Klasse 1 (Randfälle), zwei der Klasse 2 und eine der Klasse 4.

## Befunde

1. **Klasse 1, § 434 Abs 2 Z 2** (`p434/abs2/z2`), AustrianLawLean/EO/Lagerzins434.lean:151: `ersteherZahlt434` kennt den Tag des Wegbringens nicht; mit `rechtzeitigWeggebracht = .nein` bleibt die Zahlungspflicht für jeden späteren Tag `besteht`, auch nachdem die Sachen weg sind (der Lagerzins ist nach Abs 1 „für die Lagerung“, `empfaengerZahlt434` endet mit dem Abholtag). Richtig: ein `Option`-Tag des Wegbringens wie bei Z 3, danach ‚nicht geregelt‘.
2. **Klasse 1, § 418 Abs 3 Satz 1** (`p418/abs3/satz1`), Versagung418.lean:117: Am Zustellungstag entstandene Tatsachen gelten sicher als nicht „erst nach Zustellung“ entstanden (`e ≤ zustellung`), sodass `rechtzeitig418` `ausgeschlossen` liefern kann; nach Tagen ist die Reihenfolge offen. Richtig: bei Gleichheit beide Beginne (dann `offen`), wie bei `antragAufhebung414`, `anhaengig437`, `pfandrecht422`; `beginn418_entstanden` anpassen.
3. **Klasse 1 (gering), § 411 Abs 3** (`p411/abs3`), Vollstreckbarerklaerungsrekurs411.lean:161: `beantwortungsfristTage411` hat keine Instanz und gibt auch für eine Revisionsrekursbeantwortung 56 Tage, obwohl Docstring und Befundtext nur die zweite Instanz nennen und `rekursfristTage411` für die dritte 28 gibt. Richtig: Parameter `Instanz411`, dritte Instanz 28.
4. **Klasse 1 (gering, Abwägung), § 413 Satz 2** (`p413/t1/satz2`), Vollstreckbarerklaerungsverfahren409.lean:282: `wirkung413 false .ja .nein` ist ‚nicht geregelt‘, obwohl der Titel „nie mehr Wirkung als im Ursprungsstaat“ hat und nach § 412 schon vor Rechtskraft Exekution bewilligt werden kann. Richtig: Wirkung im Ursprungsstaat `.nein` auch vor Rechtskraft `ausgeschlossen`, oder die engere Lesart im Modulkopf als Wortlautfrage nennen.
5. **Klasse 2, § 418 Abs 1 mit § 417** (`p418/abs1`), Versagung418.lean:85: `anwendbar418` nimmt nur `Ort2`; ein ohne Erklärung zu vollstreckender Akt einer supranationalen Organisation, im Inland errichtet, ist nach `bedarf403` `ausgeschlossen` (keine Erklärung nötig, ausländischen gleichgestellt), hier aber ‚nicht geregelt‘. Richtig: Parameter `Urheber403` oder Anschluss über `bedarf403`.
6. **Klasse 2, § 430 Abs 6** (`p430/abs6`), Datenabfrage427.lean:100: Die Begründung für `@nicht-modelliert` („keine Rechtsfolge“) trägt nicht; „veröffentlicht einen jährlichen Kontrollbericht“ ist eine Pflicht wie der Jahresbericht in Abs 1 Satz 3, den `berichtJaehrlich430` rechnet. Richtig: kleine `Ausgang`-Definition.
7. **Klasse 4, § 419**, Bestaetigung419.lean:33 und :39: ‚Nicht geregelt‘ für Z 16 ist für § 419 richtig, aber der Hinweis fehlt, dass für Schiedssprüche § 606 Abs 6 ZPO den Bestätigenden nennt (im Projekt modelliert, Schiedsspruch603). Richtig: Satz im Modulkopf.

## Zusatzfragen

1. **§ 409 Z 2:** Die heutigen §§ 18, 19 (`NOR40233532`, `NOR40233533`: Ruhen und Fortsetzung, Exekutionspaket) bezeichnen kein Gericht; die früheren (`NOR40163850`, `NOR12020941`) regelten das Exekutionsgericht, und § 82 aF (`NOR40009499`) lautete wortgleich. § 409 steht noch in der Fassung BGBl. I Nr. 100/2016. Das ist ein klares Redaktionsversehen aus der Umnummerierung 2021 (GREx): Der heutige Wortlaut ist nur formal eine Lesart (Z 2 liefe außerhalb Wiens leer), gemeint ist die Zuständigkeit nach §§ 4 bis 5b. Beide Lesarten zu rechnen ist vertretbar. **§ 430 Abs 5:** Das schließende Anführungszeichen ohne öffnendes steht im RIS-Text (Ausgabe von saetze.py). Weder site/befunde.md noch site/fehler.md führt eine der beiden Stellen. Nichts eingetragen.
2. **§ 419:** Z 16 und Z 18 kommen in § 419 nicht vor, „nicht geregelt“ (`nichtGenannt`) ist richtig; siehe Befund 7.
3. **Fristen:** § 404 Abs 4 (`Unterlassung355.widerspruchRechtzeitig358`) und § 421 Abs 2 (`ordnungsgemaess397`) rechnen wie Paket 21: 14 Tage ab Zustellung, Verschiebung über § 126 Abs 2 ZPO, Eingang vor Zustellung `offen`. § 405 Abs 1 und § 418 Abs 2 verschieben ebenso (28 und 56 Tage). § 411 rechnet über `rechtzeitigNachFrist` ohne Hemmung; dort ist ein Eingang vor Zustellung ‚nicht geregelt‘ statt `offen` (Konvention des ZPO-Bausteins, kein Befund). § 434 Abs 2 Z 3 lässt freie Tage wie § 281 offen; Beginn „fünfzehnter Tag“ stimmt. Verlängerung acht Wochen: Bedingungen und Richtung stimmen, Ausnahme Befund 3.
4. **§§ 403, 404, 406 bis 410:** Voraussetzungen, Versagungsgründe (Vorrang, „oder“ zwischen Z 1 bis 3), Verbindung (§ 412), Innehalten und Unterbrechung sind vollständig; EU-Titel laufen über § 2 (`bedarf403` = `auslaendisch54`, bewiesen). Dass `Sicherstellung370` bei ausländischen Titeln höchstens `offen` gibt, ist richtig: Die Funktion kennt weder die Vollstreckbarkeit im Ursprungsstaat noch die erteilte Erklärung.
5. **§§ 420 bis 431:** Zahlen (25 Abfragen, 5 000, 25 000 und 50 000 Euro, 1 und 10 Jahre), Personenkreise, Daten, Protokoll, Löschung und Verwaltungsstrafe stimmen mit dem Text. Verordnungsermächtigungen enthalten §§ 427 bis 431 im gelesenen Text nicht.
6. **§§ 432 bis 437:** Grenztage bei § 437 und § 436 Abs 2 stimmen. Eine Inkrafttretensregel enthalten die Bestimmungen nicht. Lagerzins: Sätze und Rangfolge stimmen, Ausnahme Befund 1.
7. Kein „insbesondere“ als Voraussetzung gefunden, kein neuer Umkehrschluss ohne Begründung.

**Ältere sechs Module:** nur Kommentare und Docstrings (Verweise „gerechnet in …“, in Sicherstellung370 und Exekutionstitel1 die Grenze zu § 403), kein Verhalten.

## Werkzeuge

* stellen: `93/93 Absätze, 175/175 Sätze zugeordnet; 0 Fehler, 0 Warnungen` (elf neue Module). `@nicht-modelliert`: § 436 Abs 4 trägt, § 430 Abs 6 nicht (Befund 6).
* hinweise: 0 Fehler, 0 Hinweise; 87 Rechtssatz-Zitate geprüft, 4 nicht prüfbar.
* mutiere (nachgerechnet, -j 2): Versagung418 47/33/28/5/14, ohne brechenden Mutanten `revisionsrekurs418_bestaetigt` (im Kopf mit Handmutanten behandelt); Lagerzins434 110/84/84/0/26, `glaeubigerZahlt434` ohne gültigen Mutanten (Handmutant im Kopf). Beides deckt sich mit dem Bericht. Die übrigen neun Module: nur Bericht und Modulköpfe gelesen.

## Satz für Satz

* In Ordnung: §§ 403, 404, 405, 406, 407, 408, 409, 410, 412, 414, 415, 416, 417, 420, 421, 422, 423, 424, 427, 428, 429, 431, 432, 433, 435, 436, 437.
* Befunde: § 411 (3), § 413 (4), § 418 (2, 5), § 419 (7), § 430 (6), § 434 (1).
* Anmerkung § 427 Abs 3: `schuldnereinsicht427` (Einsicht `besteht`) und `berechtigt427 .schuldnerSelbst` (`ausgeschlossen`) beantworten verschiedene Fragen (Einsicht und Abfrageberechtigung); vertretbar.

## Eigene Mutanten

* Datenabfrage427 `verzeichnisErsichtlich427`: `.zahlgleich` → `.monatsende` beim frühen Jahresbeginn: getötet.
* Kontenpfaendung422 `zustaendig423`: Wien-Zweig auch für `vollstreckung true` bei `prozessImAusland`: überlebt (Fall ungetestet; gering).

## Gegenprobe Offenes Recht

nicht gemacht

## Nicht geprüft

Wortlaut-Zitate und Hashes (Gate), Vollständigkeit der Rechtsprechung, Einordnung der nur im Modulkopf zitierten Rechtssätze über die gelesenen Spannungen hinaus, die verwiesenen Bausteine (§ 301, § 387, §§ 39 und 41, § 47/48, § 66 JN) in ihrem Inneren, Beispielsätze nur stichprobenweise, die Aussage in Anpassung404 zur fehlenden Vorfassung. Kein Gate.
