# Review: Herkunft des Verweises auf die „lit. a“ in § 61 Abs 2 AKG (Issue #895)

Datum: 24. Dezember 2026. Gegenstand: Änderungen an `AustrianLawLean/AKG/Umlage.lean` (neuer Abschnitt „Herkunft des Verweises auf die ‚lit. a‘“, Annahme (2)) und
`site/fehler/akg-61-abs-2-lit-a.md`. Geprüft gegen die gespeicherten Entscheidungstexte (VwGH, OGH) und die Normtexte `NOR40114698` (§ 61 AKG) und `NOR12113450` (§ 45 ASVG).
Kein RIS-Zugriff, kein Build. Format nach `.agents/skills/semantische-pruefung/SKILL.md`.

## Was die Quellen tragen

* VwGH 2114/58: § 45 Abs 1 ASVG hatte zwei Höchstbeträge (Krankenversicherung; Unfall- und Pensionsversicherung). Buchstaben nennt die Entscheidung nicht.
* VwGH 2009/08/0106, 98/08/0144, 95/08/0182, 86/08/0122: Gesetzeswortlaut mit „Pensionsversicherung (§ 45 Abs. 1 lit. b)“.
* OGH 9 ObS 26/89: »§ 45 Abs 1 lit b ASVG«; »dem entspricht nunmehr seit der 45. ASVG-Novelle BGBl 1988/283 die Vorschrift des § 45 Abs 1 ASVG«. 8 ObS 21/94 führt das fort.
* VwGH 98/08/0144: BGBl. Nr. 283/1988 ersetzte in § 314a Abs 5 ASVG »(§ 45 Abs. 1 lit. b)« durch »(§ 45 Abs. 1)«.
* OGH 2 Ob 543/90: Die „lit a“ steht in der wiedergegebenen Begründung des Berufungsgerichts, in indirekter Rede, zum AKG 1954.
* Nicht belegt: Wortlaut des AKG 1954; eine Aussage, dass lit. a die Krankenversicherung war (nur Schluss aus lit. b = Pensionsversicherung und aus dem Zusammenhang).

Nichts in den Texten widerspricht dem Ergebnis, dass die Gliederung vor dem AKG 1992 weggefallen war.

## Funde

### 1. Klasse 2: „Welche Novelle die Gliederung beseitigt hat, ist nicht belegt“ widerspricht der angeführten Quelle

Beide Dateien (Modulkopf, Absatz „Schluss daraus“; Fehlerseite, „Woher die ‚lit. a‘ stammt“). OGH 9 ObS 26/89, dieselbe Entscheidung, die beide Dateien zitieren, sagt im Satz mit dem
Zitat: »dem entspricht nunmehr seit der 45. ASVG-Novelle BGBl 1988/283 die Vorschrift des § 45 Abs 1 ASVG«. VwGH 98/08/0144 passt dazu (BGBl. Nr. 283/1988, für § 314a Abs 5).
Das wiedergegebene Zitat »(nunmehr § 45 Abs 1 ASVG)« stammt aus dem Satz danach und lässt die Novelle weg.

Vorschlag: »Nach OGH 9 ObS 26/89 trat mit der 45. ASVG-Novelle, BGBl. Nr. 283/1988, § 45 Abs 1 an die Stelle der lit. b; das Bundesgesetzblatt selbst ist nicht gelesen.« (mit dem
Wortzitat samt ECLI auf derselben Zeile). Der Satz „nicht belegt“ entfällt in beiden Dateien; im Modulkopf wird aus „schon die Novelle … in § 314a Abs 5“ die Bestätigung dazu.

### 2. Klasse 3: OGH 2 Ob 543/90 gibt das Berufungsgericht wieder

Modulkopf: „OGH 2 Ob 543/90 … gibt zur Umlage nach dem Arbeiterkammergesetz 1954 wieder, »…«“; Fehlerseite: „zu dem OGH 2 Ob 543/90 sie wiedergibt“. Beides lässt offen, wessen
Aussage das ist. Es ist die Begründung des Berufungsgerichts (LG Klagenfurt, 15. Februar 1990), die der OGH referiert; der OGH äußert sich zur Höchstgrenze und zur lit. a nicht.
Nach AGENTS.md steht ein Zitat mit Gericht und Instanz da.

Vorschlag: »OGH 2 Ob 543/90 … referiert die Begründung des Berufungsgerichts (LG Klagenfurt) zur Umlage nach dem Arbeiterkammergesetz 1954: …«. Die Folgerung „stammt anscheinend
aus dem AKG 1954“ ist als Schluss gekennzeichnet und vorsichtig genug; sie ruht allein auf dieser indirekten Wiedergabe, der Text des AKG 1954 ist nicht gelesen (das gehört in den
Satz über das nicht Gelesene im Modulkopf).

### 3. Klasse 4: „VfGH“ in der Suchangabe

Modulkopf: „Gesucht … in den Entscheidungstexten des RIS (VwGH, VfGH, OGH)“. In den gespeicherten Suchläufen sind nur VwGH und Justiz belegt. Entweder die VfGH-Abfrage belegen
oder „VfGH“ streichen.

### 4. Klasse 4: Kleinigkeiten

* VwGH 98/08/0144 ohne Datum (22. Jänner 2003).
* „Die lit. b war die Pensionsversicherung“ ist belegt; dass „lit. a“ die Krankenversicherung war, bleibt ein Schluss. Der Modulkopf („nach dem Zusammenhang“) und die Fehlerseite
  („Gemeint war nach dem Zusammenhang“) kennzeichnen ihn. Keine Änderung nötig.

## Geprüft und in Ordnung

* Alle Zitate in »…« stehen wortgleich in den Entscheidungstexten (Unterschied nur im Umfang, siehe Fund 1).
* Geschäftszahlen, ECLI und die genannten Daten (10. 2. 1960, 6. 6. 2012, 25. 4. 1990, 22. 11. 1989) stimmen.
* „war vor dem AKG 1992 weggefallen“ und „nannte schon bei der Erlassung eine Litera, die es nicht mehr gab“: gedeckt (1988 vor BGBl. Nr. 626/1991; 1994 weiterhin „nunmehr“), das
  zweite als Schluss gekennzeichnet.
* „Rechtsprechung dazu, wie der Verweis heute zu lesen ist: keine gefunden“: Die IESG-Entscheidungen betreffen eine andere Verweisnorm.
* Die Streichung von „Ein Issue gibt es noch nicht“ passt zum Kopffeld `issue: 895`.

Nebenbefund ohne Änderungsbedarf: Auch § 25 Abs 6 Heimarbeitsgesetz (`NOR40009485`) nennt noch „§ 45 Abs. 1 lit. a ASVG“; der stehengebliebene Verweis ist kein Einzelfall.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (Klasse 2): Novelle ist in der zitierten Quelle genannt | 45. ASVG-Novelle, BGBl. Nr. 283/1988, mit Zitat aus OGH 9 ObS 26/89 in `AustrianLawLean/AKG/Umlage.lean` und `site/fehler/akg-61-abs-2-lit-a.md`; offen bleibt nur, dass die Novelle selbst nicht gelesen ist. |
| 2 (Klasse 3): OGH 2 Ob 543/90 referiert das Berufungsgericht | in beiden Dateien so gesagt; Text des AKG 1954 als nicht gelesen genannt. |
| 3 (Klasse 4): VfGH in der Suchangabe | gestrichen (die Abfragen beim VfGH gaben 0 Treffer, tragen aber nichts). |
| 4 (Klasse 4): Datum VwGH 98/08/0144 | ergänzt. |
| Nebenbefund § 25 Abs 6 Heimarbeitsgesetz | nicht Teil dieses Beitrags, in der Übergabe vermerkt. |
