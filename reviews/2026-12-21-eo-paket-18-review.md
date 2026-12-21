# Review EO Paket 18 (§§ 326–345), Kopf a0de2ae2

Pfade relativ zu `AustrianLawLean/EO/`, sofern nicht anders angegeben.

## Befunde

1. **Klasse 1, § 336 Abs 3 (p336/abs3):** `Eigentumsvorbehalt336.lean:169` (bis 190). Die Zählweise `Zaehlung336.mitErhaltstag` hat keine Grundlage im Text, weil der Tag des Ereignisses bei der Frist nicht mitzählt (§ 125 Abs 1 ZPO über § 78 EO, § 902 Abs 1 ABGB); dadurch wird der 14. Tag `offen` (`Eigentumsvorbehalt336.lean:402`, 16. 12.). Richtig wäre nur eine Zählung, am 14. Tag also unwirksam.
2. **Klasse 1, § 338 Abs 2 Satz 2 (p338/abs2/satz2):** `Eigentumsvorbehalt336.lean:317`. Aus „Wenn sich die Sache nicht eignet, hat … zu bestellen“ (hinreichende Bedingung) folgt der Umkehrschluss: bei geeigneter Sache kommt `ausgeschlossen`. Richtig wäre `nichtGeregelt`, samt Anpassung von `verwahrer338_wie259` (`:458`) und den Beispielen.
3. **Klasse 2, § 330 Abs 2 (p330/abs2/z1, z2):** `Vermoegensrecht326.lean:575`. „Nicht Z 1 oder Z 2“ lässt auch die Lesart „keines von beiden“ zu; das Modell entscheidet still für `¬Z1 ∨ ¬Z2`. Richtig wäre eine Lesart als Eingabe (wie `Lesart326`) oder `offen`, wo die Lesarten auseinandergehen.
4. **Klasse 2, § 333 Abs 2 (p333/abs2):** `Zwangsverwaltung332.lean:349`. `bestandvertrag333` gibt für Unternehmen mit Vermietung `offen` (bei Verspätung `ausgeschlossen`, Ausgang `offen` mit Stichprobe bestätigt), obwohl `vorbehalt341` § 333 schweigen lässt und `verwertung333` `nichtGeregelt` gibt. Richtig wäre, den Vorbehalt zuerst zu prüfen und `nichtGeregelt` zu geben.
5. **Klasse 2, § 328 Abs 4 Satz 2 (p328/abs4/satz2):** `Vermoegensrecht326.lean:485`. `vorrang328` gibt bei besserem oder gleichem Rang des anderen Rechts `nichtGeregelt`, `vorrang336` auf dieselbe Frage `ausgeschlossen` bzw. `offen`. Richtig wäre in beiden dieselbe Antwort oder eine begründete Abweichung aus dem Wortlaut.
6. **Klasse 2, § 335 Abs 3 Satz 2 und Abs 4 (p335/abs4):** `Freihandverkauf335.lean:371`. Die freie Verfügung `besteht` auch bei bestelltem Zwangsverwalter (Beispiel `:535`, zugleich ist `anZwangsverwalter` dort nicht gegeben), obwohl Abs 3 Satz 2 die Übergabe an den Zwangsverwalter anordnet. Richtig wäre `offen` (Kollision der Sätze) oder die Übergabe an den Zwangsverwalter.
7. **Klasse 2, § 326 Abs 2 Z 4 (p326/abs2/z4):** `Vermoegensrecht326.lean:367`. Dieselbe Tatsache geht zweimal ein (`gepraegt`, `widerlegt`): `gepraegt = ja` mit `widerlegt = offen` gibt `offen`, obwohl die Prägung feststeht, und `gepraegt = nein` mit `widerlegt = nein` gibt `ausgeschlossen`. Richtig wäre, dass die feststehende Prägung vor der offenen Vermutung entscheidet und das Zusammenspiel der Eingaben widerspruchsfrei ist.
8. **Klasse 2, § 340 Abs 1 Satz 1 (p340/abs1/satz1):** `Gesellschaftsanteil339.lean:174` (und `:205`). „Gesellschaft sowie Gesellschafter“ nebeneinander ist nicht darstellbar, weil nur einer von beiden als Zustimmender übergeben werden kann. Richtig wären zwei Eingaben oder eine Menge.
9. **Klasse 2, § 339 Abs 3 (p339/abs3):** `Gesellschaftsanteil339.lean:136`. Die Frist „innerhalb der letzten sechs Monate“ vor der Kündigung wird von Hand vorwärts ab dem Versuch gerechnet; Versuch 28. 2. 2026 und Kündigung 31. 8. 2026 geben `nein`, rückwärts gerechnet liegt der Versuch auf dem Grenztag. Richtig wäre die Rückrechnung ab der Kündigung über einen Fristbaustein (mindestens `offen`) mit Monatsende-Beispiel; ein solches fehlt (Mutant 2 überlebt).
10. **Klasse 3, § 342 Abs 2 (p342/abs2):** `Unternehmen341.lean:232` (Beispiele `:490`). Für `firmenbuch342` fehlen Beispiele zu `.unternehmen` und `.exekutionsmittel`; die Streichung beider Rollen überlebt (Mutant 1). Richtig wäre je ein Beispiel.
11. **Klasse 3, § 330 (zustaendig330):** `Vermoegensrecht326.lean:852` (bis 866). Der Docstring sagt für den Gläubiger ohne Antrag „ebenso offen“, eine Zusicherung dazu fehlt. Richtig wäre `zustaendig330 true false .geltendmachung .glaeubiger = .offen` als Beispiel (der Wert stimmt laut Stichprobe).
12. **Klasse 4, § 345 Abs 2 (p345/abs2):** `Unternehmen341.lean:392`, Modulkopf `:86`, Bericht „Vorschläge“. Satz 3 (Transport) wurde nicht nachträglich eingefügt: § 259 Abs 2 hatte vor 2021 die zwei Sätze Antragsverbindung und Transport; eingefügt wurde 2021 der Rekurssatz (aus § 289, auf den § 345 Abs 2 alt verwies) als Satz 2. Richtig wäre, die Lesart `rekursausschluss` damit zu begründen und „den der Verweis vor der Einfügung des Satzes 3 traf“ zu streichen; das Ergebnis (`Lesart345`, beide Lesarten) bleibt.
13. **Klasse 4, Vorschlag `UGB/LiquidationGesellschaft`:** `reviews/2026-12-21-eo-paket-18.md`, Abschnitt „Vorschläge“. § 339 Abs 2 betrifft die Genossenschaft und passt nicht zur Liquidation der Gesellschaft; nur § 339 Abs 1 kommt in Betracht. Das „§ 338 Abs. 1 EO“ ist Wortlaut des UGB (§ 146 Abs 2 Satz 2) und muss im Zitat bleiben (Kandidat für die Fehlerliste), zu ändern wäre nur die Einordnung (`UGB/LiquidationGesellschaft.lean:87`, `:196`).

### Zu den Folgerungen und Vorschlägen
* `verkaufNach335` (Verkauf nach Fristende ausgeschlossen) trägt: die Befugnis ist auf „binnen drei Monaten“ begrenzt.
* `abschluss333` trägt als gekennzeichnete Folgerung (Pflicht vor Abschluss; die zivilrechtliche Wirksamkeit bleibt offen). Siehe aber Befund 4.
* Vorschläge: StilleGesellschaftBeendigung → `verwalter339` trägt (§ 184 Abs 1 Satz 1 UGB nennt § 339 Abs 1 EO). FirmaAnmeldung § 31 Abs 2 → `firmenbuch342` trägt. LiquidationGesellschaft trägt nur teilweise (Befund 13). § 345 Abs 2: das Ergebnis (der letzte Satz ist der Transportsatz, Kandidat für die Fehlerliste) trägt, die Vorgeschichte nicht (Befund 12).

## Werkzeuge

* **stellen** (`--streng`, sechs Module): 60/60 Absätze, 121/121 Sätze zugeordnet, 0 Fehler, 0 Warnungen. `@nicht-modelliert` nur p343/abs3 (Verweis auf die GewO), trägt.
* **hinweise:** 0 Fehler, 0 Hinweise; 103 Rechtssatz-Zitate geprüft, 0 nicht prüfbar.
* **mutiere** (eigene Stichprobe, `-j 2`):
  * `Zwangsverwaltung332`: 82 Mutanten, 53 gültig, 48 getötet, 5 überlebt, 29 ungültig. Die Überlebenden (Zeilen 252, 300, 344, 352, 377) sind gleichwertig (gleicher Tag bzw. symmetrische Argumente). Die Zahlen im Modulkopf und Bericht (69/49/44/5/20 und Nachlauf) stammen aus früheren Läufen mit anderer Mutantenzahl.
  * `Gesellschaftsanteil339`: 100 Mutanten, 90 gültig, 88 getötet, 2 überlebt, 10 ungültig; wie berichtet. Beide Überlebende (290, 308) sind gleichwertig (symmetrische Argumente).
  * Die übrigen vier Module nicht neu mutiert; die Zahlen des Berichts sind übernommen, nicht nachgeprüft.
  * Unbehandelte Zeilen in den zwei Läufen: keine überlebten ohne Begründung; die Listen „Sätze ohne brechenden Mutanten“ und „ohne gültigen Mutanten“ sind im Modulkopf nur teilweise besprochen (Handmutanten für die Definitionen), daraus kein eigener Befund.

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| § 326 | Befund 7 |
| § 327 | in Ordnung |
| § 328 | Befund 5 |
| § 329 | in Ordnung |
| § 330 | Befunde 3, 11 |
| § 331 | in Ordnung |
| § 332 | in Ordnung |
| § 333 | Befund 4 |
| § 334 | in Ordnung |
| § 335 | Befund 6 |
| § 336 | Befund 1 |
| § 337 | in Ordnung |
| § 338 | Befund 2 |
| § 339 | Befund 9 |
| § 340 | Befund 8 |
| § 341 | in Ordnung |
| § 342 | Befund 10 |
| §§ 343, 344 | in Ordnung |
| § 345 | Befund 12 |

Rechtssätze zu früheren Fassungen sind als solche gekennzeichnet und als Lesart bzw. Sicht geführt. Der Schlusssatz „Keine Rechtsauskunft. Siehe README.“ steht in allen sechs Modulen.

## Eigene Mutanten

1. `firmenbuch342`: Bedingung auf `.zwangsverwaltung || .zwangsverwalter` eingeengt, `Unternehmen341.lean:233`: überlebt (Befund 10).
2. `versuchInnerhalb339`: Grenztag bei Versuchstag > 27 um 3 Tage verschoben, `Gesellschaftsanteil339.lean:140`: überlebt (Befund 9).

## Gegenprobe Offenes Recht

nicht gemacht

## Nicht geprüft

* Kein Gate, kein Vollbau (gebaut wurden nur die sechs Module samt Abhängigkeiten); `zitate`, Hashes, `check_sources`, Linkprüfung nicht wiederholt.
* Mutation von `Vermoegensrecht326`, `Freihandverkauf335`, `Eigentumsvorbehalt336`, `Unternehmen341`.
* Die reine Docstring-Änderung in `Zwangsverwaltung97`, die Einträge in `stand/*.json`, `site/module.md`.
