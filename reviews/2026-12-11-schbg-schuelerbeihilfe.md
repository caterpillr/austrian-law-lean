# Semantisches Review vom 11. Dezember 2026: Schülerbeihilfengesetz 1983 (SchBG)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` (Abschnitt 3 und 4.8) und `PAKET.md` („Was du lieferst“, „Häufige Fehler“). Gegenstand: Commit `b632053` mit den neuen Dateien `SchBG/Anspruch.lean`, `SchBG/Hoehe.lean`, `SchBG/Besondere.lean`, `Fragen/Schuelerbeihilfe.lean` (sechs Fragen) und `Faelle/Schulbeihilfe.lean` (Fall 2.22), dazu die nicht committeten Änderungen an `AustrianLawLean.lean`, `stand.json`, `site/befunde.md`, `site/module.md` und `site/build.py`. Reine Prüfung, keine Datei des Repositorys geändert.

Die Klassen folgen dem Skill: 1 verdrehte Ungleichung oder falsche Rundungsrichtung, 2 direkter sachlicher Widerspruch, 3 überzogene Behauptung oder nicht mitbewiesener Teil, 4 kleinere Unschärfe.

## Gesamturteil: übernehmen mit Korrekturen

Die **Zahlen stimmen**. Alle 26 Beträge in `Hoehe.betraege2026` und `Besondere.betraege2026` stimmen mit Art. 1 Z 2 bis 26 der Verordnung BGBl. II Nr. 305/2026 überein (`NOR40281165`), ebenso alle Beträge in `betraege2025` (die „mit“-Beträge der Verordnung 2025, `NOR40271518`, zugleich die „statt“-Beträge der Verordnung 2026) und in `betraegeGesetz` (der Gesetzestext von § 9 bis § 12, `NOR40247490` bis `NOR40247497`). Die Staffel des § 12 Abs 6 ist in allen drei Tabellen stimmig. Die Rundung nach § 9 Abs 3 (ab 50 Cent aufrunden) ist in `betragEuro` richtig umgesetzt, auch bei Bruchteilen eines Cents und bei negativen Beträgen. Die Halbierung nach § 12 Abs 1 bleibt durch `verdoppelt` exakt. Alle Ungleichungen gehen in die richtige Richtung. Alle Zahlen in Docstrings, Befunden, Fragen und im Fall habe ich nachgerechnet; sie stimmen (siehe unten). Die Zitate in den drei Köpfen stehen wörtlich in den RIS-Texten, und die Rechtssätze VwGH 98/10/0380 (X01, X02) und 92/10/0434 (X02, X03, X05) sowie die Stellen aus BVwG W277 2316443-1 und W227 2246370-1 sind richtig angeführt.

Die Mängel:

1. **Klasse 2, wichtigster Fund:** Stehen Schul- und Heimbeihilfe zu, rechnet das Modell einen Gesamtbetrag und behauptet, eine Aufteilung ändere „höchstens 1 Euro“. Das stimmt nicht, sobald die halbe Verminderung den Grundbetrag der Schulbeihilfe übersteigt (Bemessungsgrundlage der Eltern über 28 604,40 Euro). Dann bekommt im Modell eine Schülerin mit beiden Beihilfen weniger als eine, der nur die Heimbeihilfe zusteht (bis zu 210 Euro weniger, dazu fehlt die Fahrtkostenbeihilfe). Das BVwG teilt die gemeinsame Erhöhung je zur Hälfte auf (W128 2235160-2, in den Quellen des Autors).
2. **Klasse 2:** Fall 2.22 rechnet „ein Jahr früher“ (Schuljahr 2025/26) mit den Beträgen 2026/27.
3. **Klasse 3:** fünf Funde. Die „Lesart des VwGH“ in `einkuenfteZaehlen` geht über den Rechtssatz hinaus. § 1a Z 3 ist für Schüler nach Z 2 nicht erreichbar. Zwei Docstrings behaupten mehr, als ihr Satz beweist. Zwei Befunde nennen ihre Einschränkung nicht.
4. **Klasse 4:** sechs Funde (eine Rundungsgrenze nicht genau am Übergang, eine Lesart ohne die vorhandene BVwG-Stütze, eine fehlende Spannung, nicht als *ausgewiesen* markierte Sätze, zwei ungenaue Angaben zu Fundstellen, Voreinstellung 0 beim eigenen Einkommen).

Funde: Klasse 1: 0; Klasse 2: 2; Klasse 3: 5; Klasse 4: 6.

## Werkzeuge und Quellen

* **Normtexte:** die vom Autor gesicherten RIS-Texte in `fleet/state/work/schbg-schuelerbeihilfe/ris/` (`p1` bis `p26`, `p3_1998`, `vo2025art1`, `vo2026art1`, `vo2025`, `vo2026`, `gesetz`), Fassung 11. 12. 2026. Jedes `„…“`-Zitat der drei Köpfe habe ich mit einem Skript (Leerraum normalisiert, an `[…]` getrennt) gegen diese Texte abgeglichen: alle gefunden. Kein zusätzlicher RIS-Abruf nötig.
* **Rechtsprechung:** `jud12text.txt`, `judswtext.txt`, `judnorm.txt` (Rechtssätze VwGH), `judbvwgtext.txt` (vier Entscheidungstexte des BVwG), `jud10btext.txt` (BVwG W227 2246370-1). Jede angeführte Stelle gegen den Text geprüft.
* **Lean:** `BEGRENZT_MAX=4G tools/begrenzt.sh lake build AustrianLawLean.SchBG.Hoehe AustrianLawLean.SchBG.Anspruch` (grün), dazu Gegenbeispiele mit `#eval` in einer Testdatei unter `paket/tmp-review/` (danach gelöscht). Die Werte unten stammen aus diesen Läufen.

## Nachgerechnet (alle richtig)

* Staffel 2026: 10 506 + 2 102 = 12 608, + 2 802 = 15 410, + 2 802 = 18 212; Verordnung 2025: 10 230 + 2 047 = 12 277, + 2 728 = 15 005, + 2 728 = 17 733; Gesetz: 8 426 + 1 686 = 10 112, + 2 247 = 12 359, + 2 247 = 14 606.
* Unterhaltsleistung bei 18 212 Euro: 210,20 + 420,30 + 560,40 = 1 190,90 Euro.
* `schulbeihilfe_letzter_euro`: 1 190,90 + 0,25 · 10 392,40 = 3 789,00; 1 895 − 1 894,50 = 0,50, aufgerundet 1. Bei 28 604,41: 0,49875, also 0. `beide_letzter_euro`: 4 210 − 4 209,50 = 0,50 bei 30 286,40 Euro.
* Fall 2.22: 1 190,90 + 0,25 · 1 788 = 1 637,90; 4 210 − 1 637,90 = 2 572,10, also 2 572; sechs Zehntel 1 543,20; Heimbeihilfe allein 2 315 − 818,95 = 1 496,05, also 1 496; Schulbeihilfe allein 1 076,05, also 1 076; 1 496 + 1 076 = 2 572.
* Frage 30 000 Euro: 1 190,90 + 0,25 · 11 788 = 4 137,90, die Hälfte 2 068,95 > 1 895. Getrennt je 15 000 Euro: 210,20 + 0,15 · 2 392 = 569,00 je Elternteil, die Hälfte von 1 138 ist 569, also 1 895 − 569 = 1 326.
* `halbe_erhoehung_gerundet`: 1 895 + 982,50 = 2 877,50, also 2 878; mit beiden 4 210 + 1 965 = 6 175. `rundung_grenze`: 1 894,505 / 1 894,5025 / 1 894,495 stimmen. Frage Jänner: 1 895 · 0,6 = 1 137. Besondere Schulbeihilfe: 1 200 + 561 + 2 · 212 = 2 185; AMS 900: 1 200 − 300 = 900, zusammen 1 800. Altersgrenze mit acht Jahren Selbsterhalt: 35 + 4 = 39.
* Freibetrag 3 011 + 2 733 = 5 744; Absetzbetrag 4 092 + 3 367 = 7 459.

## Funde

### Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung): keiner

Geprüft: `altersgrenzeEingehalten` („vor Vollendung“: `<`), `schuleFuerSchulbeihilfe`/`schuleFuerHeimbeihilfe` („ab der 10./9. Schulstufe“: `≤`), `elternstaffel` („bis zu … 0 %“, „über … 25 %“: der Cent über der Grenze kostet den höheren Satz), `absetzbetrag` und `eigeneVerminderung` („übersteigend“), `freibetrag` („nicht überschreiten“: `min`), `betragEuro` (50 Cent aufrunden), `gebuehrendeZehntel` (bis Dezember voll), `nachAms` (Abzug der Hälfte). Alle beidseitigen Grenzsätze liegen auf der richtigen Seite.

### Klasse 2 (direkte sachliche Widersprüche)

**Fund 1: Bei Schul- und Heimbeihilfe ist die Abweichung durch die Gesamtrechnung nicht „höchstens 1 Euro“; die Schülerin mit beiden Beihilfen bekommt weniger als die mit nur einer.**
`SchBG/Hoehe.lean:158-160` (Annahme 1), `:140-144` (Befund „Mit Schul- und Heimbeihilfe liegt die Grenze bei 30 286,40 Euro“), `:631-634` (`beide_letzter_euro`, `beide_null`), `:548-555` (`fahrtkostenbeihilfe`).

* **Behauptung:** „Stehen Schul- und Heimbeihilfe zu, rechnet das Modell den Gesamtbetrag und rundet ihn als Ganzes; wie die gemeinsame Erhöhung oder Verminderung „insgesamt“ auf die beiden Beihilfen aufzuteilen ist, sagt das Gesetz nicht (Abweichung höchstens 1 Euro).“
* **Tatsächlich:** `ergebnis b {art := .beide}` rechnet `4 210 − V` (V = zumutbare Unterhaltsleistung) und schneidet bei 0 ab. Die Rundungsabweichung ist tatsächlich höchstens 1 Euro, aber nur solange beide Teilbeträge positiv bleiben. Wird die Verminderung je zur Hälfte zugeordnet (so rechnet der Fall selbst: `Faelle/Schulbeihilfe.lean:32-35`, „2 572 = 1 496 + 1 076“), endet die Schulbeihilfe schon bei V/2 > 1 895, die Heimbeihilfe aber erst bei V/2 > 2 315. Danach steht nur noch die Heimbeihilfe zu, und nach § 12 Abs 1 Halbsatz 2 („steht nur … die Heimbeihilfe zu, … nur um die Hälfte“) ist sie `2 315 − V/2`, also mehr als `4 210 − V`. Die Gesamtrechnung lässt die negative Schulbeihilfe die Heimbeihilfe aufzehren. Das sieht das Gesetz nicht vor: § 9 Abs 3 und § 11 Abs 4 runden jede Beihilfe „jeweils“ für sich.
* **Gegenbeispiele (Modell, `elternFall`, 2026/27):**

  | Bemessungsgrundlage der Eltern | `.beide` | `.schul` | `.heim` |
  |---|---|---|---|
  | 29 000,00 Euro | 322 | keine | 371 |
  | 30 286,41 Euro (`beide_null`) | keine | keine | 210 |
  | 31 000,00 Euro | keine | keine | 121 (dazu `fahrtkostenbeihilfe` = `some 178`) |

  Die Heimbeihilfe allein endet erst nach 31 964,40 Euro (`.heim 3196440` ergibt 1 Euro, `3196441` keine). Eine Schülerin der 10. Schulstufe (Schul- und Heimbeihilfe dem Grunde nach) bekommt also im Modell bei 31 000 Euro nichts. Dieselbe Schülerin in der 9. Schulstufe (nur Heimbeihilfe) bekäme 121 + 178 Euro. Der Anspruch auf eine zusätzliche Beihilfe senkt den Betrag, und das widerspricht § 12 Abs 1. Die Abweichung beträgt bis zu 210 Euro (bei 30 286,41 Euro), dazu fehlt die Fahrtkostenbeihilfe.
* **Rechtsprechung, beim Autor vorhanden:** BVwG 10. 11. 2020, W128 2235160-2 (in `judbvwgtext.txt`) rechnet bei Schul- und Heimbeihilfe getrennt und teilt die gemeinsame Erhöhung des § 12 Abs 2 („um insgesamt 1 172 €“ in der damaligen Fassung) je zur Hälfte zu: „Der Gesamtgrundbetrag der Schulbeihilfe beträgt 1.716,-- Euro (1.130 Euro Schulbeihilfe und 586,-- Erhöhungsbetrag) … Der Gesamtgrundbetrag der Heimbeihilfe beträgt 1.966,-- Euro (1.380 Euro Heimbeihilfe und 586,-- Erhöhungsbetrag)“. Der Kopf nennt diese Entscheidung nicht. Er sagt stattdessen, das Gesetz sage nichts zur Aufteilung.
* **Vorschlag:** Bei `.beide` jede Beihilfe getrennt rechnen (Grundbetrag ± die Hälfte der Beträge nach Abs 2 bis 8, je für sich runden, je für sich bei 0 abschneiden), mit BVwG W128 2235160-2 als Beleg der Praxis. Dann steht auch die Fahrtkostenbeihilfe bei beiden Beihilfen fest (statt `none`). Will man bei der Gesamtrechnung bleiben, muss Annahme 1 sagen, dass sie oberhalb von 28 604,40 Euro abweicht, und der Befund zu 30 286,40 Euro muss fallen oder als Ergebnis der Lesart gekennzeichnet werden. Ein Satz `beide ≥ nur Heim` würde die Monotonie im Anspruch absichern.

**Fund 2: Fall 2.22 rechnet das Vorjahr mit den Beträgen des laufenden Jahres.**
`Faelle/Schulbeihilfe.lean:9` (Sachverhalt „im Schuljahr 2026/27 die 10. Schulstufe“), `:17-18` („Und wie wäre es ein Jahr früher, in der 9. Schulstufe, gewesen?“), `:32-37`, `:72-78` (`fall_neunte_schulstufe`).

* **Behauptung:** Ein Jahr früher, in der 9. Schulstufe, Heimbeihilfe 1 496 Euro und Fahrtkostenbeihilfe 178 Euro.
* **Tatsächlich:** Ein Jahr früher ist das Schuljahr 2025/26. Dafür gelten nach `Hoehe.betraegeFuerSchuljahr 2025` und `stichtag_grundbetrag` die Beträge der Verordnung 2025 (Heimbeihilfe 2 254, Fahrtkosten 173, Staffel 10 230 / 12 277 / 15 005 / 17 733). Der Satz verwendet `Hoehe.betraege2026`. Bei gleicher Bemessungsgrundlage von 20 000 Euro ergibt das Modell mit `betraege2025`: Heimbeihilfe **1 391** Euro (Unterhaltsleistung 1 159,50 + 0,25 · 2 267 = 1 726,25; 2 254 − 863,125 = 1 390,875), Fahrtkostenbeihilfe **173** Euro. Das ist genau der Fehler „Der Betrag von heute darf nicht auf frühere Stichtage durchschlagen“ (`PAKET.md`, „Stichtag eines Betrags“).
* **Vorschlag:** Entweder den Vergleich als hypothetisch formulieren („wäre sie im Schuljahr 2026/27 in der 9. Schulstufe“) oder `betraege2025` verwenden und die Zahlen ändern. Die Zerlegung 2 572 = 1 496 + 1 076 (beide 2026/27) bleibt dann eine eigene Aussage über die 10. Schulstufe.

### Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

**Fund 3: `einkuenfteZaehlen` schreibt dem VwGH eine Lesart zu, die der Rechtssatz nicht trägt.**
`SchBG/Anspruch.lean:282-285` (Docstring „in der Lesart des VwGH 98/10/0380: Erwerbseinkünfte des Schülers und des Ehegatten werden je für sich nach der Aufgabe **dieser** Person beurteilt“), Kopf `:60-70`.

* **Rechtssatz (X01):** „Vielmehr sind die Einkünfte aus der Erwerbstätigkeit des Ehegatten **nur dann** nicht zur Beurteilung der Bedürftigkeit heranzuziehen, wenn **(auch)** der Ehegatte die Berufstätigkeit aufgegeben hat“. Das ist eine notwendige Bedingung. Das „(auch)“ deutet eher darauf, dass beide aufgeben müssen.
* **Modell:** Die Funktion macht daraus „genau dann, je für sich“. Ob die Aufgabe des Ehegatten allein seine Einkünfte ausschließt, auch wenn die Schülerin nie berufstätig war, entscheidet der Rechtssatz nicht. Ebenso wenig sagt er, dass der Ehegatte „zur Aufnahme des Schulbesuchs“ (Feld `zurAufnahmeDesSchulbesuchs`, dessen Schulbesuch?) aufgegeben haben muss. Beispiel: `einkuenfteZaehlen ⟨false, false, false⟩ ⟨true, true, true⟩ = (true, false)`. Der Ehegatte gibt auf, die Schülerin hatte nie einen Beruf, und seine Einkünfte zählen im Modell nicht. Weder X01 noch X02 decken das.
* Der Satz `vwgh_ehegatte_muss_selbst_aufgeben` selbst beweist nur die gedeckte Richtung und ist in Ordnung.
* **Vorschlag:** Im Docstring nur die notwendige Bedingung dem VwGH zuschreiben, den Rest (hinreichend, Zweck beim Ehegatten) als **Lesart** kennzeichnen. Oder bei aufgegebener Berufstätigkeit nur des Ehegatten `offen` liefern. Der Volltext des Erkenntnisses („ausführliche Begründung im Erkenntnis“) wurde nicht gelesen und könnte die Frage entscheiden (Kandidat für ein Issue).

**Fund 4: § 1a Z 3 ist für Schüler nach Z 2 nicht erreichbar; das Modell sagt dort endgültig „nein“.**
`SchBG/Anspruch.lean:122-142` (`Stellung`, `anspruchsberechtigt`).

* **Gesetz:** § 1a Z 3 erfasst „nicht vom Anwendungsbereich der Z 1 und 2 erfasste Schüler, wenn zumindest ein Elternteil in Österreich durch wenigstens fünf Jahre einkommensteuerpflichtig war“. Wer als Drittstaatsangehöriger (oder EWR-Bürger) nicht unter Z 2 fällt, weil sich aus den Übereinkommen nichts ergibt, ist gerade „nicht von Z 2 erfasst“ und kann nach Z 3 anspruchsberechtigt sein.
* **Modell:** `anspruchsberechtigt (.drittstaatUebereinkommen .nein) = .nein` und `anspruchsberechtigt (.ewrOderEu .nein) = .nein` geben ein endgültiges Nein, ohne Z 3 zu prüfen.
* **Gegenbeispiel:** Drittstaatsangehörige Schülerin, aus den Übereinkommen ergibt sich nichts (`.nein`), die Mutter war sechs Jahre in Österreich einkommensteuerpflichtig und hatte hier ihren Lebensmittelpunkt. Nach § 1a Z 3 ist sie anspruchsberechtigt, das Modell sagt `.nein`. (Mit `.sonst true` käme `.ja` heraus, aber die Konstruktoren überschneiden sich, und der Docstring führt den Nutzer zu Z 2.)
* **Vorschlag:** Die Z-2-Konstruktoren tragen zusätzlich die Tatsache für Z 3 (`elternteilFuenfJahre`), und bei `.nein` aus den Übereinkommen fällt die Prüfung auf Z 3 zurück; mindestens aber `.offen` statt `.nein`.

**Fund 5: Docstring von `voller_grundbetrag` behauptet einen Teil, den der Satz nicht enthält.**
`SchBG/Hoehe.lean:636-640`. „ein Euro darüber kostet bei nur Schulbeihilfe 5 Cent und ändert den gerundeten Betrag noch nicht“: Der Satz zeigt nur 10 506,00 Euro (`.schul` 1 895, `.beide` 4 210), kein Wert darüber. Die Aussage stimmt (mein `#eval` mit 1050700 ergibt 1 895), ist aber nicht bewiesen und damit auch nicht beidseitig abgesichert. **Vorschlag:** `ergebnis betraege2026 (elternFall .schul 1050700) = .beihilfe 1895` in den Satz aufnehmen.

**Fund 6: `getrennt_guenstiger` verallgemeinert ein Beispiel und vertauscht Einkommen und Bemessungsgrundlage.**
`SchBG/Hoehe.lean:659-665`. „Die Summe zweier getrennter Staffeln ist bei gleichen Einkommen kleiner als die Staffel der zusammengezählten Bemessungsgrundlage“:

* Bewiesen ist ein Beispiel (je 15 000 gegen 30 000). Allgemein gilt nur „nie größer“: Bei je 5 000 Euro ist beides 0 (`elternstaffel betraege2026 500000 + elternstaffel betraege2026 500000 = 0 = elternstaffel betraege2026 1000000`), also gleich und nicht kleiner.
* Verglichen werden gleiche **Bemessungsgrundlagen**, nicht gleiche Einkommen. Nach § 12 Abs 9 unterscheiden sich die Bemessungsgrundlagen bei gleichem Einkommen gerade: Bei Wohngemeinschaft gibt es den Absetzbetrag „für den zweiten Elternteil“, bei getrennt lebenden Eltern „jedenfalls die Hälfte der obigen Absetzbeträge“ je Elternteil.
* Die Frage `frage_eltern_dreissigtausend` sagt richtig „hätte jeder 15 000 Euro“ (Bemessungsgrundlage), nur der Docstring übertreibt. **Vorschlag:** „bei gleicher Summe der Bemessungsgrundlagen nie größer, hier kleiner“, und das allgemeine „nie größer“ als Satz beweisen (folgt aus der Konvexität der Staffel und `bis0 > 0`).

**Fund 7: Die Befunde zu Monotonie und Grenzrate der Beihilfe nennen ihre Einschränkung nicht.**
`SchBG/Hoehe.lean:135-139`, `site/befunde.md:291`. „Mehr Einkommen der Eltern gibt nie mehr Beihilfe (`betrag_monoton_eltern`)“ und „ein Euro mehr Bemessungsgrundlage kostet vor der Rundung höchstens 25 Cent Beihilfe (bei nur einer Beihilfe 12,5 Cent)“:

* `verdoppelt_grenzrate` und `betrag_monoton_eltern` sind nur für `betraege2026` und `elternFall` bewiesen, also für Eltern in Wohngemeinschaft, ohne Erhöhungsgrund, ohne eigenes Einkommen des Schülers und ohne Ehegatten. Getrennt lebende Eltern und die Tabelle 2025/26 sind nicht erfasst. (Allgemein bewiesen ist nur die Staffel selbst: `elternstaffel_grenzrate`, `elternstaffel_monoton`.)
* „Einkommen“ steht für „Bemessungsgrundlage“. Wegen der Freibeträge nach Abs 10 erhöht ein Euro mehr Einkommen die Bemessungsgrundlage höchstens um einen Euro. Die Aussage bleibt also richtig, ist aber nicht das, was bewiesen ist.
* `site/befunde.md` nennt außerdem nicht, dass § 18 Abs 3 im Modell nur für Schulen ohne Semestergliederung gilt (bei Semester-Sonderformen ist die Frist „Dezember oder Mai“) und ein Unterrichtsjahr mit zehn Monaten annimmt.
* **Vorschlag:** In Befund und Startseite „für Eltern in Wohngemeinschaft, ohne weitere Abzüge, Schuljahr 2026/27“ ergänzen, oder die Sätze auf jede geordnete Tabelle und jeden `Fall` mit `eltern := .gemeinsam` verallgemeinern (der Beweis von `elternstaffel_grenzrate` trägt das).

### Klasse 4 (kleinere Unschärfen)

**Fund 8: `rundung_grenze` heißt „beidseitig an 50 Cent“, trifft den Übergang aber nicht.**
`SchBG/Hoehe.lean:568-576`. Der Übergang liegt zwischen 7 008,00 Euro (übersteigende Hälfte 1,00, halbiert 0,50: 1 894,50, aufgerundet **1 895**) und 7 008,01 Euro (1 894,4975: **1 894**). Der Satz zeigt 7 007,98, 7 007,99 und 7 008,02 (`#eval`: 700798, 700799, 700800 ergeben 1 895; 700801, 700802 ergeben 1 894). Der Fall „genau 50 Cent“ ist zwar in `schulbeihilfe_letzter_euro` belegt, hier aber nicht. **Vorschlag:** 700800 und 700801 statt 700799 und 700802.

**Fund 9: Die Lesart zu § 18 Abs 3 hat eine Stütze im BVwG, die der Kopf nicht nennt.**
`SchBG/Hoehe.lean:131-134` und `:685-689`, `Fragen/Schuelerbeihilfe.lean:24`, `site/befunde.md:291`. „Lesart: der Monat des Antrags zählt noch mit“. BVwG 10. 11. 2020, W128 2235160-2 (in `judbvwgtext.txt`, Semester-Sonderform, Halbjahr Februar bis Juni) entscheidet genau so: „Gegenständlich hat die Beschwerdeführerin ihren Antrag am 19.06.2020 gestellt, weshalb gemäß § 18 Abs. 3 SchBG 1983 der Anspruch für die Monate Februar bis Mai 2020 entfällt“. In der Rechnung steht „4 Monate Kürzung“, der Antragsmonat Juni bleibt. Die Entscheidung kürzt auch die Fahrtkostenbeihilfe auf ein Zehntel („105 Euro/10“). `PAKET.md` („Lesart ohne Rechtsprechung“) verlangt, die Fundstelle zu nennen. **Vorschlag:** BVwG W128 2235160-2 (Verwaltungsgericht, kein Höchstgericht) im Abschnitt `## Rechtsprechung` von `Hoehe.lean` anführen und die Lesart dort als „wie BVwG“ kennzeichnen.

**Fund 10: Die Abweichung des VwGH vom Wortlaut des § 3 Abs 6 steht nicht unter `## Spannungen`.**
`SchBG/Anspruch.lean:60-70`. Der Kopf sagt selbst: „Das geht über den Wortlaut hinaus, der offen lässt, wessen Berufstätigkeit aufgegeben sein muss“. Nach dem Wortlaut („Einkünfte … eines Schülers sowie seines Ehegatten … wenn … die Berufstätigkeit … aufgegeben wurde“) könnte die Aufgabe durch die Schülerin allein beide Einkünfte ausschließen. Das verneint der VwGH („nicht auf eine Aufgabe der Berufstätigkeit des Schülers allein beschränkt“). Das ist ein Fall für `AGENTS.md` 4.8 (Art: Höchstgericht). **Vorschlag:** Eintrag `## Spannungen` mit Wortlaut, X01 und einem Satz `wortlaut x ≠ rechtsprechung x` am Beispiel `⟨true, true, true⟩ ⟨false, false, false⟩`.

**Fund 11: Sätze, die nur eine Definition entfalten, sind nicht als *ausgewiesen* markiert.**
`SchBG/Anspruch.lean:340-342` `fahrtkosten_nur_mit_heim` ist `rfl` (die Definition setzt `fahrtkostenbeihilfe := heim`). Im Kopf (`:93-94`) und in `site/module.md` steht er als Befund „Für jeden Fall gilt“. Ebenso folgt `vwgh_ehegatte_muss_selbst_aufgeben` (`:287-291`) unmittelbar aus `einkuenfteZaehlen` (`simp` über die Definition). `PAKET.md` („Sätze, die nur eine Definition entfalten“) verlangt dafür das Wort *ausgewiesen*. `selbsterhalter_eltern_egal` macht es vor.

**Fund 12: zwei ungenaue Angaben zu Fundstellen.**
* `SchBG/Anspruch.lean:79-80`: „11 Treffer, alle zur Bedürftigkeit und zu älteren Fassungen“. VwGH 96/10/0108 (X01, X02) ist unter „SchBeihG 1983 §2 Abs1 Z3; … SchUG 1986 §27 Abs2“ verschlagwortet (Wiederholen einer Schulstufe), betrifft also nicht die Bedürftigkeit (`judnorm.txt`).
* `SchBG/Hoehe.lean:126-127`: „Zur Höhe nach § 12 Abs 9 letzter Satz („zweiter Elternteil“)“. Der Satz über den zweiten Elternteil ist der drittletzte von Abs 9, danach folgen zwei Sätze („Leben die Eltern … nicht in Wohngemeinschaft …“, „Diese Bestimmung findet im Falle des Abs. 7 …“). Derselbe Kopf nennt richtig die Halbierung als „Abs 9 vorletzter Satz“ (`:172`).

**Fund 13: Die Voreinstellung 0 beim eigenen Einkommen und beim Ehegatten wirkt zugunsten der Beihilfe.**
`SchBG/Hoehe.lean:489-492`. `eigeneBemessungsgrundlage : Nat := 0` und `ehegattenBemessungsgrundlage : Nat := 0`: Ein nicht angegebenes Einkommen wird zu „kein Einkommen“ und damit zur höheren Beihilfe. `PAKET.md` („Voreinstellung `true`“: „Im Zweifel keine Voreinstellung oder die strengere“) gilt sinngemäß. Fragen und Fall geben „kein eigenes Einkommen“ ausdrücklich an, ein falsches Ergebnis entsteht dort nicht. **Vorschlag:** die Voreinstellungen entfernen (in `elternFall` 0 ausdrücklich setzen) oder im Docstring als „0: kein Einkommen; nicht angegeben ist nicht dasselbe“ benennen.

## Gut gelöst

* Beträge: Grundbetrag des Gesetzes und geltender Wert getrennt (`betraegeGesetz`, `betraege2025`, `betraege2026`), mit Fundstelle. `betraegeFuerSchuljahr` gibt außerhalb der beiden Schuljahre `none` („nicht modelliert“). Die Wirksamkeit 1. 9. 2026 trotz „ab 2026-10-17“ im RIS ist richtig erklärt (`vo2026.txt`).
* Rundung und Halbierung: `verdoppelt` hält die Hälfte nach § 12 Abs 1 exakt in Zwanzigtausendstel-Euro. `betragEuro` rundet genau nach § 9 Abs 3 (+½, abrunden) und schneidet negative Beträge über `toNat` bei 0 ab. Die Reihenfolge (Bemessungsgrundlage, Staffel, halbieren, abziehen, zuletzt runden) entspricht BVwG W277 2316443-1 („zu halbieren, bevor er vom Grundbetrag in Abzug zu bringen ist“, Rundung nach § 9 Abs 3 am Ende).
* `elternstaffel_grenzrate` und `elternstaffel_monoton` gelten für jede geordnete Tabelle, nicht nur für 2026. `staffel_stimmig` ist ehrlich auf drei Tabellen beschränkt.
* `altersgrenze_hoechstens_vierzig` ist für alle Eingaben bewiesen. Die halben Monate der lit. b sind exakt gerechnet.
* Besondere Schulbeihilfe: `gesamt_formel` und `nie_weniger_als_ams` sind allgemein bewiesen, der Rundungshinweis zu ungeraden Cent ist richtig. Die Reihenfolge der Kürzungen ist als Lesart gekennzeichnet.
* Wertungen: Zumutbarkeit des Schulwegs und § 1a Z 2 sind `Wertung` ohne Voreinstellung, `weg_offen` zeigt, dass Offen offen bleibt. `fahrtkostenbeihilfe` liefert bei beiden Beihilfen ehrlich `none` statt einer Zahl.
* Die BVwG-Entscheidungen sind als Verwaltungsgericht gekennzeichnet, nicht als Höchstgericht. Die Anwendung von VwGH 98/10/0380 auf die geltende Fassung ist als **Anwendung** markiert. Die Altfassung `NOR12125568` ist zitiert und in `stand.json` als `historisch` geführt.
* Integration: `stand.json` (13 Normen, zwei Judikatur-Einträge), `AustrianLawLean.lean` (fünf Importe), `site/module.md` (vier Zeilen), `site/build.py` (`SchBG` in `THEMA_GESETZ[2]`, `Schuelerbeihilfe: 2` in `FRAGEN_GRUPPE`) sind vollständig und konsistent. Die in Backticks genannten mehrdeutigen Namen (`betraege2026` u. a.) löst `site/build.py` über das eigene Modul auf.

## Issue-Kandidaten

### Wie werden Erhöhung und Verminderung nach § 12 SchBG aufgeteilt, wenn Schul- und Heimbeihilfe zustehen?
Fund 1. BVwG W128 2235160-2 teilt die Erhöhung je zur Hälfte. Offen ist, ob das auch für die Verminderung gilt und ob eine rechnerisch negative Schulbeihilfe die Heimbeihilfe mindert. Beispiel: Bemessungsgrundlage der Eltern 31 000 Euro, 10. Schulstufe, auswärts. Datei `SchBG/Hoehe.lean`, `ergebnis`, `fahrtkostenbeihilfe`. Hilfreich wären ein VwGH-Erkenntnis, die Richtlinien des Bildungsministeriums oder die ErläutRV zur Novelle BGBl. Nr. 640/1994.

### Schließt die Aufgabe der Berufstätigkeit nur durch den Ehegatten dessen Einkünfte nach § 3 Abs 6 SchBG aus?
Fund 3. Der Volltext von VwGH 98/10/0380 („ausführliche Begründung im Erkenntnis“) könnte die Frage entscheiden.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Behoben an der Wurzel. Die Gesamtrechnung ist entfernt: `verdoppelt` und `teilEuro` rechnen jede Beihilfe für sich mit der Hälfte der Erhöhungen und Verminderungen, `betragEuro` addiert bei beiden die je für sich gerundeten Beträge. Für die Erhöhung trägt BVwG W128 2235160-2 das (im Kopf zitiert), für die Verminderung als Lesart gekennzeichnet, ebenso das Abschneiden einer negativen Beihilfe bei 0. Neuer Satz `beide_nie_weniger` (ausgewiesen); `fahrtkostenbeihilfe` liefert jetzt auch bei beiden Beihilfen einen Betrag (`heimbeihilfe_letzter_euro`, `heimbeihilfe_null`: 31 964,40 Euro). `halbe_erhoehung_gerundet` ergibt mit beiden jetzt 6 176 Euro. Die Frage der Aufteilung der Verminderung bleibt offen (PR-Text). |
| 2 | Behoben. `fall_neunte_schulstufe` rechnet das Schuljahr 2025/26 über `betraegeFuerSchuljahr 2025` (Heimbeihilfe 1 391 Euro, Fahrtkostenbeihilfe 173 Euro); der Sachverhalt nennt die Annahme gleicher Bemessungsgrundlage. `fall_hoehe` zeigt beide Teile (1 076 + 1 496) und 178 Euro Fahrtkostenbeihilfe. |
| 3 | Behoben. Der Docstring von `einkuenfteZaehlen` nennt den Rechtssatz als notwendige Bedingung und die Behandlung „je für sich“ als Lesart. |
| 4 | Behoben. `anspruchsberechtigt` nimmt Z 3 als Auffangtatbestand (`Wertung.oder` mit der Tatsache „ein Elternteil fünf Jahre einkommensteuerpflichtig“), neuer Satz `z3_faengt_auf`; `Antrag` hat dafür ein eigenes Feld. |
| 5 | Behoben. `voller_grundbetrag` beweist jetzt auch 10 507 Euro (1 895 Euro). |
| 6 | Behoben. Docstring spricht von gleichen Bemessungsgrundlagen und Beispielen; das Beispiel 5 000 + 5 000 gegen 10 000 (kein Unterschied) ist mitbewiesen. |
| 7 | Behoben. Befunde im Kopf, Docstrings von `verdoppelt_grenzrate` und `betrag_monoton_eltern` und der Befund für `site/befunde.md` nennen „Beträge 2026/27, nur Elterneinkommen“. |
| 8 | Behoben. `rundung_grenze` liegt jetzt genau am Übergang (700 800 Cent: 1 895 Euro, 700 801 Cent: 1 894 Euro). |
| 9 | Behoben. BVwG W128 2235160-2 im Kopf und im Befund zu § 18 Abs 3. |
| 10 | Behoben. `## Spannungen` in `SchBG/Anspruch.lean` mit `einkuenfteNachSchuelerAufgabe` und `wortlautlesart_und_vwgh_verschieden`. |
| 11 | Behoben. `fahrtkosten_nur_mit_heim` und `vwgh_ehegatte_muss_selbst_aufgeben` sind als *ausgewiesen* markiert. |
| 12 | Behoben. Angaben zu 96/10/0108 und zum „zweiten Elternteil“ (§ 12 Abs 9) korrigiert. |
| 13 | Behoben. `Fall.eigeneBemessungsgrundlage` und `Fall.ehegattenBemessungsgrundlage` haben keine Voreinstellung mehr; `elternFall` und `ohneEinkommen` setzen 0 ausdrücklich. |

Issue-Kandidaten: Der Fleet-Worker eröffnet keine Issues; beide Fragen stehen im PR-Text als offene Punkte.
