# Review: AZHG – Einsatzbereitschaft, Rückerstattung, Verjährung, weitere Funktionen, Vorschuss, Entlohnung

Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, 1. 1. 2027. Gelesen wurden der Gesetzestext
(Gesetzesnummer 10001585, Gesamtfassung zum 30. 12. 2026), dann Module, Fragen, Befundzeile und Prüfblatt; VwGH-Rechtssätze zu §§ 9, 25
und 29 neu abgefragt. Einschränkung: Die Antworten der Fragendatei standen beim ersten Lesen mit in der Ausgabe, die Vorprüfung war für die
Fragen also nicht blind. Frühere Reviews dieses Pakets wurden nicht gelesen. Module nicht geändert, kein `lake build`; die Ergebnisse sind
am Code gelesen, nicht ausgeführt. Frühere Fassungen nur für § 29 gegengelesen. Keine Rechtsauskunft.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine gefunden. Die Grenztage (vier Wochen ab 5. 2. 2024 und 4. 2. 2024, drei Jahre ab 2. 3. 2023, 30. 6./1. 7. 2005,
28./29. 12. 2011, sechs Monate, zwei Drittel von 3 000,00 Euro) stimmen mit der eigenen Rechnung überein.

## Klasse 2: Widerspruch zum Text

### 1. Befundzeile: Ausnahmen an die Ablehnung gehängt
`site/beitraege/befunde/AZHG-Bereitschaft.md`: „Wer einen Einsatz ablehnt und noch in keinem war, zahlt alle Bereitstellungsprämien …
zurück; bei Dienstunfall oder Schwangerschaft nicht.“ § 29 Abs 4 und 5 gelten nur, wenn die **mangelnde Eignung** (§ 25 Abs 4 Z 2) auf
Grund eines Dienstunfalls bzw. einer Schwangerschaft festgestellt wurde, nicht bei einer Ablehnung (Z 1). Gegenbeispiel: Wer wegen einer
Schwangerschaft oder Unfallfolge einen Einsatz ablehnt, ohne dass die Nichteignung festgestellt wird, fällt unter Abs 1. So rechnet auch
`AZHG.Bereitschaft.ausgenommen` (`.ablehnung` → `false`); nur die Prosa ist falsch.

### 2. Befundzeile: „noch in keinem war“
Dieselbe Zeile. § 29 Abs 1 Z 1 stellt auf die **jeweilige** Auslandseinsatzbereitschaft ab (VwGH 2010/11/0019). Wer in einem früheren
Verpflichtungszeitraum oder außerhalb der Bereitschaft im Einsatz war, im laufenden aber nicht, zahlt ebenfalls ab dessen Beginn.

**Vorschlag zu 1 und 2:** „Wer während der laufenden Auslandseinsatzbereitschaft in keinem Einsatz war und einen Einsatz ablehnt oder als
ungeeignet festgestellt wird, zahlt alle seit Beginn des Verpflichtungszeitraumes bezogenen Bereitstellungsprämien zurück; nicht, wenn die
Nichteignung auf einen Dienstunfall oder eine Schwangerschaft zurückgeht. Diese Rückforderung verjährt nach dem Verwaltungsgerichtshof
(Ro 2020/12/0003) nicht; die Rückforderung zu Unrecht gezahlter Beträge verjährt nach drei Jahren.“ Der jetzige Schlusssatz („keine
Verjährung, für zu Unrecht gezahlte Beträge schon nach drei Jahren“) ist auch sprachlich schief.

## Klasse 3: überzogene Aussagen, fehlende Voraussetzungen

### 3. Hereinbringung: Stundung und Abstandnahme fehlen
`AZHG/Bereitschaft.lean` (`## Nicht modelliert`, `@nicht-modelliert …/p29/abs3`), `Fragen/AuslandseinsatzBereitschaft.lean`
(`frage_ablehnung_ohne_einsatz`). § 29 Abs 3 wendet bei der Hereinbringung der Prämien § 55 HGG 2001 an; dessen Abs 3 erlaubt Stundung aus
berücksichtigungswürdigen Gründen und ein ganzes oder teilweises Abstandnehmen bei besonderer Härte oder unverhältnismäßigen Kosten
(Abs 2: Raten). Die Antwort „Ja. Zurückzuzahlen sind alle Prämien“ sagt davon nichts, und „Hereinbringung nach § 55 HGG 2001“ lässt nicht
erkennen, dass darüber auf die Forderung verzichtet werden kann. (VwGH 2013/12/0072 X06: der Verweis betrifft nur die Hereinbringung, nicht
die Voraussetzungen.)
**Vorschlag:** an die Antwort anfügen: „Bei besonderer Härte kann von der Hereinbringung ganz oder teilweise abgesehen werden
(§ 29 Abs 3 AZHG, § 55 Abs 3 HGG 2001).“ Dasselbe als Halbsatz unter `## Nicht modelliert`.

### 4. `kurzer_einsatz_weniger` setzt das Behauptete voraus
`AZHG/Bereitschaft.lean`. Die Ungleichung `b ≤ a` ist wörtlich die Hypothese `hb : v.seitLetztemEinsatz ≤ v.seitBeginn`; bewiesen ist nur,
welches der beiden Eingabefelder gewählt wird, und das nur für `grund = .ablehnung`. Der Docstring („Ohne Einsatz ist mehr (oder gleich
viel) zurückzuzahlen“) und der Befund nennen den Satz als Ergebnis.
**Vorschlag:** Docstring: „Ohne Einsatz wird der Betrag seit Beginn zurückgefordert, mit kurzem Einsatz der seit dessen Ende; dass dieser
nicht größer ist, ist Voraussetzung `hb`.“ Befund entsprechend (ohne „mehr“ als bewiesene Aussage).

## Klasse 4: Unschärfen

5. **Brutto.** `Verlauf.seitBeginn`/`seitLetztemEinsatz` („bezogene Prämien in Cent“) sagen nicht, ob brutto oder netto. VwGH 2013/12/0072
   X03 (Verweis auf den Stammrechtssatz 2011/12/0101 RS 2, ausdrücklich auch für § 29 Abs 1): Bruttoprinzip. Der Rechtssatz ist mit Wortlaut
   abrufbar; die offene Notiz im Arbeitsstand, er sei nicht verfügbar, trifft nicht zu. Vorschlag: „(brutto)“ in die Feld-Docstrings und
   den Rechtssatz unter `## Rechtsprechung` nennen.
6. `frage_dienstunfall`: „Bei einem Dienstunfall entfällt die Rückerstattung“. Genauer: „Wurde die mangelnde Eignung auf Grund eines
   Dienstunfalls festgestellt, entfällt sie.“ (Bei einer Ablehnung nicht, siehe Fund 1.)
7. `AZHG/Funktionserhoehung.lean`, `## Befunde` und `kontingent_grossverband_hoechster`: „höheren Zuschlag als jede Funktion nach Abs 1“
   gilt ohne Abs 2. Kommandant eines großen Verbandes, zugleich Vorgesetzter einer entsandten Einheit, kommt auf 10 + 2 = 12, also gleich viel.
   Vorschlag: „als jede Funktion nach Abs 1 für sich (ohne die Erhöhung nach Abs 2)“.
8. `abs1WE` liefert für die Stellvertretung eines Zugskommandanten den vollen Wert (4, auch im Beispiel festgehalten), während Prosa und
   `werteinheitenRoh` sagen, dass der Text das nicht regelt. Vorschlag: im Docstring „der Rückgabewert ist dort bedeutungslos“ oder
   `Option Nat`.
9. `rueckforderungVerjaehrt .praemien` gibt auch für Tage vor § 31a und vor Einführung der Prämien `some .nein`, der Übergenuss dort `none`.
   Ro 2020/12/0003 erging zu § 29 idF BGBl. I Nr. 140/2011 und § 31a idF BGBl. I Nr. 65/2015. Kein falsches Ergebnis für heutige Fälle;
   ein Satz im Docstring genügt. `praemien_verjaehren_nicht` ist zutreffend als bloße Entfaltung ausgewiesen.

## Geprüft ohne Fund

* §§ 25 Abs 1 bis 4 und 6, 29 Abs 1, 2, 4, 5, 31a Abs 1 bis 4: Definitionen Satz für Satz; § 9 Abs 2 bis 8, § 14, § 15 Abs 3, 4 und 7 Z 2.
* VwGH Ro 2020/12/0003 J01 und J02 (das Zitat steht wörtlich in J02; »verjährt nicht« ist für die Rückerstattung nach § 29 Abs 1 gedeckt,
  auch keine Analogie zum ABGB), 2013/12/0171 X01/X02, 2013/12/0072 X02/X08, 2010/11/0019, 2008/11/0040 X02, 2008/11/0181, Ra 2017/12/0030,
  Ra 2017/12/0020, Ra 2014/12/0006, 2013/12/0123 X01/X02, 2012/12/0024 X03/X04: Wiedergabe trifft zu.
* Prüfblatt: §§ 26, 31, 15a als „ohne Wirkung“ nachgelesen, zutreffend; Abfrage „AZHG §29“ (VwGH, 18 Treffer) wiederholt.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1, 2 | Befundzeile neu gefasst: laufende Bereitschaft, Ausnahmen nur bei festgestellter Nichteignung. |
| 3 | § 29 Abs 3 AZHG und § 55 HGG 2001 nachgelesen: § 55 Abs 3 nennt nur Übergenüsse. Antwort und „Nicht modelliert“ führen das Absehen bei besonderer Härte für Prämien als offen. |
| 4 | Annahme und Beschränkung auf die Ablehnung im Docstring und im Befund genannt. |
| 5 | „brutto“ mit VwGH 2013/12/0072 X03 ergänzt. |
| 6 | Antwort spricht von der auf Grund eines Dienstunfalls festgestellten Nichteignung. |
| 7 | „ohne die Erhöhung nach Abs 2“ ergänzt. |
| 8, 9 | Docstrings ergänzt. |
