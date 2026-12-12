# Semantisches Review vom 12. Dezember 2026 (unabhängige Zweitprüfung): LAG § 100 Abs 7, Karenz in Kalendertagen (`LAG.UrlaubKarenz`, `Fragen.Urlaubskarenz`)

**Reviewer:** ein KI-Modell, unabhängig vom Autor des Beitrags. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitt 3). Ich habe die Datei `reviews/2026-12-12-lag-karenz-tage.md` erst nach der eigenen Prüfung zur Kenntnis genommen und nicht übernommen.

Gegenstand (gegenüber `main`): `AustrianLawLean/LAG/UrlaubKarenz.lean` (neu), `AustrianLawLean/Fragen/Urlaubskarenz.lean` (neu), die neue Zeile zu `LAG/UrlaubKarenz` in `site/module.md`, der neue Befund in `site/befunde.md` und die Einträge zu LAG §§ 35, 36 und § 100 sowie zwei Judikatur-Einträgen in `stand.json`. Als Kontext gelesen: `LAG/Urlaub.lean` (Kopf, `verjaehrt`), `Grundlagen/Datum.lean` (`plusMonate`, `vortag`, `toTag`, `monateUntergrenze`, `monateObergrenze`). Die Zeile zu `IESG/Zuschlag.lean` in `site/module.md` gehört zu einem anderen Beitrag und ist nicht geprüft.

Außer diesem Bericht ist nichts geändert (eine Testdatei außerhalb des Repositorys diente nur zur Rechenprobe).

## Gesamturteil

Das Modul ist inhaltlich in Ordnung. Alle Normzitate stimmen wörtlich mit dem RIS überein, der Rechtssatz RS0113021 ist richtig wiedergegeben und richtig als Analogie behandelt, alle Rechenbeispiele stimmen, und kein Satz beweist die Gegenrichtung der Prosa. Beide Rechnungen (Monate, Tage) sind als Lesart gekennzeichnet. Es gibt keinen Fund der Klassen 1 bis 3. Sechs kleinere Unschärfen (Klasse 4), davon eine falsche Zahl in der Prosa (Fund 4.1).

## Prüfung 1: Zitate gegen das RIS (Fassung 12. 12. 2026)

* **§ 100 Abs 7 LAG** (`NOR40232719`): Kopf wörtlich gleich. Dokumentnummer stimmt.
* **§ 35 Abs 1 Satz 1** (`NOR40255855`): wörtlich gleich. **§ 35 Abs 5:** wörtlich gleich.
* **§ 36 Abs 1 Satz 1 und Satz 3** (`NOR40255856`): wörtlich gleich.
* **Aussagen im Kopf zu § 35** (ohne Zitat): Abs 2 Z 1 „im Anschluss an die Frist des § 172 Abs. 1 und 2“ steht so im RIS (gilt nur für die Karenz der Mutter, das Wort „etwa“ trägt das). Abs 1a: „bis zur Vollendung des 24. Lebensmonats“ (Alleinerziehende). Die Zahl 24 steht außerdem in § 35 Abs 8 und in § 36 Abs 1 Satz 2 (Teilung der Karenz); Fund 4.3.
* **UrlG § 4 Abs 5** (`NOR40137145`): „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist. Diese Frist verlängert sich bei Inanspruchnahme einer Karenz gemäß dem Väter-Karenzgesetz (VKG) … oder gemäß dem Mutterschutzgesetz 1979 (MSchG) … um den Zeitraum der Karenz.“ Satz 1 ist mit § 100 Abs 7 Satz 1 LAG wortgleich, Satz 2 unterscheidet sich nur im Verweis. Der Kopf sagt das richtig.
* **ABGB § 902 Abs 2** (`NOR12018626`, nur zur Gegenprobe von Annahme 1 und 5): „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag … welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht …, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“

## Prüfung 5: Rechtsprechung

* **RS0113021** (`ECLI:AT:OGH0002:2000:RS0113021`, OGH 8ObS178/99f; 9ObA39/07m; 9ObA134/07g; 9ObA117/08h): Das Zitat im Kopf ist wörtlich gleich. Es betrifft den übermäßig langen Krankenstand und die Hemmung, nicht die Karenz. Der Kopf überträgt es nicht und nennt eine Übertragung auf § 100 Abs 7 LAG ausdrücklich eine **Analogie**. Das ist richtig.
* **UrlG § 4 Abs 5:** Die Abfrage liefert 8 Rechtssätze (RS0077520, RS0134421, RS0077515, RS0077943, RS0077513, RS0113021, RS0113022, RS0077517), wie der Kopf sagt. Keiner sagt etwas zur Berechnung des „Zeitraums der Karenz“. RS0077515 („insgesamt drei Jahre“) und RS0134421 (Aufforderungs- und Hinweispflicht, Unionsrecht) betreffen die Karenzverlängerung nicht. Zu RS0134421 verweist das neue Modul über „Nicht modelliert“ auf `LAG.Urlaub` und Issue #178; das genügt.
* **Eigene Zusatzabfragen** (Gericht `Justiz`, Volltext): `"UrlG §4" --suchworte "Karenz"` und `"MSchG §15" --suchworte "Urlaubsanspruch Verjährung"`: je 0 Treffer. Eine übersehene Entscheidung zu „um den Zeitraum der Karenz“ habe ich nicht gefunden. Der Kopf sagt „Gefunden ist damit keine Entscheidung“ und nicht „es gibt keine“; das ist ehrlich.
* `stand.json`: die Judikatur-Einträge `UrlG §4 Abs5` und `LAG 2021 §98 bis §105` führen die neue Datei; unproblematisch.

## Prüfung 2: Sätze gegen Docstring und Kopf

Jede Ungleichung habe ich Wort für Wort übersetzt, ohne vom Docstring auszugehen.

* **`verjaehrt_iff`:** „verjährt genau dann, wenn `toTag (ende.plusMonate 24) + t < toTag stichtag`“, also erst am Tag nach dem letzten Tag der Frist. Passt zu Docstring und Befund. Die Hypothesen (gültiger Stichtag ab 2000) sind erfüllbar. `ende` ist unbeschränkt, das ist stärker als der Docstring und unschädlich.
* **`letzter_tag`:** am letzten Tag nicht verjährt, am Tag danach verjährt, für jedes `ende` und `t` (beidseitig). In Ordnung.
* **`karenztage_nie_frueher`:** `t ≤ t'`, verjährt mit `t'` → verjährt mit `t`. Richtung stimmt („mehr Karenz verjährt nie früher“). In Ordnung.
* **`jeder_karenztag_zaehlt`:** mit `t` Karenztagen am Ende der Frist mit `t+1` schon verjährt, mit `t+1` noch nicht. Stimmt mit dem Docstring überein (siehe aber 4.4).
* **`ohne_karenz_wie_monate`:** gleiche Aussage wie `LAG.Urlaub.verjaehrt … 0`. In Ordnung, die Hypothesen sind erfüllbar (Beispiel vorhanden).
* **`ganzeMonate_tage`:** Anzahl der Tage ist `toTag (b.plusMonate k) - toTag b` und liegt zwischen `monateUntergrenze k` und `monateObergrenze k`. Für den Beginn 31. 12. 2026 und zwei Monate ergibt Lean 27. 2. 2027, also 59 Tage; passt.
* **`verlaengerung_monate`:** `k` Monate verlängern um `monateUntergrenze k` bis `monateObergrenze k` Tage; beide Richtungen, Beispiel mit 29. 2. 2024 stimmt (28. 2. 2026, mit einem Monat 29. 3. 2026, 29 Tage).
* **`lesarten_abstand`, `spaetestens_nach_abstand`:** beide Richtungen vorhanden, die Verschiebung um `O − U` Tage ist richtig herum (Monatsrechnung verjährt → Tagesrechnung verjährt spätestens `O − U` Tage später und umgekehrt). `monateObergrenze 18 − monateUntergrenze 18 = 550 − 546 = 4`, bei zwölf Monaten 366 − 365 = 1, wie im Befund. Die Aussage „bei zwei Monaten drei, bei sechs drei“ stimmt (62 − 59, 184 − 181).
* **`abstand_scharf`:** Die Listen decken genau die Zahlen 1 bis 23 ab (15 + 6 + 2 Werte). Die Einzelaussagen stimmen; zur Formulierung siehe 4.5.
* **`keine_monatszahl_trifft`:** ist ausdrücklich ein Beispiel („an einem Beispiel“), die Aussage ist mit `k ≤ 20` und `21 ≤ k` richtig geschnitten. Kein Quantorenproblem. `monatszahl_kann_treffen` ist das Gegenstück.
* **Beweiskontrolle:** `abstand_scharf` und `frage_karenz_nicht_in_monaten` hängen von keinem Axiom ab, die übrigen nur von `propext`, `Classical.choice`, `Quot.sound`. Kein `sorry`, `native_decide`.

## Prüfung 4: Rechenproben (von Hand, mit Lean gegengeprüft)

Alle Daten stimmen.

* Urlaubsjahr bis 31. 12. 2026, Karenz 1. 7. bis 31. 8. 2027: 31 + 31 = 62 Tage. Zweijahresfrist bis 31. 12. 2028, plus 62 Tage: 31 Tage bis 31. 1., 28 bis 28. 2. (59), 3 weitere: 3. 3. 2029; verjährt ab 4. 3. 2029. Nach Monaten: 26 Monate ab 31. 12. 2026 ergeben 28. 2. 2029, verjährt ab 1. 3. 2029. Abstand 3 Tage.
* Karenz 6. 5. 2027 bis 9. 1. 2029: 6. 5. 2027 bis 6. 5. 2028 sind 366 Tage (29. 2. 2028), bis 9. 1. 2029 weitere 248, zusammen 614 Tage Abstand, 615 mit beiden Randtagen. 31. 12. 2028 plus 615 Tage: 365 bis 31. 12. 2029, Rest 250: bis 31. 8. sind es 243, also 7. 9. 2030. Mit 20 Monaten 31. 8. 2030 (44 Monate ab 31. 12. 2026), mit 21 Monaten 30. 9. 2030. Alles wie im Kopf und in Frage 1.
* Zwei Karenzteile 6. 5. 2027 bis 5. 3. 2028 (305 Tage) und 6. 9. 2028 bis 9. 1. 2029 (126 Tage), zusammen 431 Tage; 31. 12. 2028 plus 431 Tage ergibt den 7. 3. 2030. Stimmt.
* Urlaubsjahr bis 1. 7. 2027, Karenz 1. 1. bis 28. 2. 2029 (59 Tage): Frist nach Tagen bis 29. 8. 2029, verjährt ab 30. 8.; nach Monaten bis 1. 9. 2029, verjährt ab 2. 9. Stimmt.
* Urlaubsjahr bis 1. 7. 2027, Karenz 1. 2. bis 2. 4. 2028: 29 + 31 + 2 = 62 Tage, zwei ganze Monate 1. 2. bis 31. 3. (60 Tage); Frist nach Tagen und mit 2 Monaten 1. 9. 2029. Stimmt.
* Frage 3: 31. 12. 2026 plus 24 Monate ist 31. 12. 2028; plus 2 Monate 28. 2. 2029 (59 Tage); plus 62 Tage 3. 3. 2029. Stimmt.

Das Beispiel 6. 5. 2027 bis 9. 1. 2029 passt übrigens zu einem Kind, das am 10. 3. 2027 geboren ist (Schutzfrist bis 5. 5., 22. Lebensmonat endet am 9. 1. 2029); das ist im Modul nicht gesagt und nicht nötig.

## Funde

### Klasse 1 und 2

Keine.

### Klasse 3

Keine. Geprüft und für ausreichend gekennzeichnet befunden:

* Die Frage 1 („Antwort: Offen“) und Frage 3 („Offen, es hängt an der Rechnung“) legen sich nicht auf eine Lesart fest. Frage 2 („Nein“) gilt für beide im Modul vorkommenden Konventionen des Monatsendes, denn auch der Alternativwert 60 Tage liegt in 59 bis 62.
* Der Befund in `site/befunde.md` spricht von „Bei einer Karenz von `k` ganzen Monaten“, nennt beide Rechnungen Lesarten und die offene Frage der Hinweispflicht. Die Aussage zur Nichttreffbarkeit ist ausdrücklich „im Beispiel“ gehalten.

### Klasse 4

**4.1 Falsche Zahl in Annahme 5 (Kopf von `LAG/UrlaubKarenz.lean`).** Der Text sagt, bei Beginn am 29. bis 31. und fehlendem Tag im Zielmonat ende die Karenz „zwei oder mehr Tage vor dem Monatsende“. Nach `Karenzteil.ganzeMonate` endet sie genau **einen** Tag vor dem Monatsende: ab 31. 12. 2026 zwei Monate bis 27. 2. 2027 (Monatsende 28. 2.), ab 29. 1. und ab 31. 1. 2027 ein Monat bis 27. 2., ab 31. 3. 2027 bis 29. 4., ab 31. 8. 2027 bis 29. 9. Der Halbsatz danach („ist es ein Tag mehr“) passt zu „einen“, nicht zu „zwei oder mehr“. Vorschlag: „einen Tag vor dem Monatsende“.

**4.2 ABGB § 902 Abs 2 fehlt in Annahme 1 und 5.** Annahme 1 sagt, das LAG ordne keine Fristberechnung an; das stimmt, aber die allgemeine Regel des § 902 Abs 2 ABGB (Tag gleicher Benennung, fehlt er, letzter Tag des Monats) trägt die Rechnung der Zweijahresfrist und ist nicht genannt. In Annahme 5 folgt die Hauptkonvention von `ganzeMonate` (Vortag des geklemmten Tages, also 27. 2.) nicht dieser Klemmregel; die Alternative („bis zum letzten Tag des Zielmonats“, 28. 2.) steht nur als Nebensatz. Ob man die Karenz mit dem Anfangstag oder dem Tag danach als Ereignistag zählt, ist offen; das ist als Lesart genannt. Die Schranken ändern sich nicht (60 liegt in 59 bis 62). Vorschlag: § 902 ABGB im Kopf nennen und die Wahl der Hauptkonvention kurz als Lesart begründen.

**4.3 Kopfprosa zu § 35 LAG ungenau und teils unbelegt.** (a) „bis zum Ablauf des 22. (bzw. 24.) Lebensmonats … (§ 35 Abs 1 und 1a)“: Abs 1a sagt „Vollendung des 24. Lebensmonats“ und gilt nur für Alleinerziehende; die 24 steht auch in § 35 Abs 8 und § 36 Abs 1 Satz 2, dem gewöhnlichen Fall der geteilten Karenz, den der Kopf selbst erwähnt. (b) „geht aber selten in ganzen Monaten auf“ und „oft genau“ sind Behauptungen über die Praxis ohne Beleg; § 35 Abs 6 lässt Beginn und Dauer durch Meldung bestimmen. (c) Die Notizen zu § 35 und § 36 in `stand.json` nennen Abs 1a und Abs 2 Z 1 nicht, die der Kopf als Aussage verwendet. Vorschlag: Abs 8 und § 36 Abs 1 Satz 2 ergänzen, „selten“ und „oft“ streichen oder als Annahme kennzeichnen, die Notizen anpassen.

**4.4 Sätze, die nur die Lesart entfalten, stehen als Befund.** `verjaehrt_iff`, `letzter_tag` und `jeder_karenztag_zaehlt` folgen unmittelbar aus der Definition `fristende` (Zweijahresende plus `tage`). Das ist als Aussage über die Lesart nützlich (die Grenztage sind beidseitig abgesichert, `verjaehrt_iff` übersetzt `Datum.lt` in Tageszahlen), aber der Docstring von `jeder_karenztag_zaehlt` und die Überschrift „Jeder Karenztag zählt genau einen Tag“ im Kopf weisen nicht aus, dass dies die Definition der Lesart ist und kein Befund über das Gesetz; auch Frage 3 („In Kalendertagen ja“) sagt in der Sache nur, dass die Definition so lautet. Der Satz in `site/befunde.md` („Rechnet man in Kalendertagen, schiebt jeder Karenztag …“) ist durch „Rechnet man“ gedeckt. Vorschlag: bei `jeder_karenztag_zaehlt` den Zusatz „ausgewiesen: Folge der Definition `fristende`“ wie bei `toTag_fristende`.

**4.5 `abstand_scharf` und „innerhalb der laufenden Frist“.** (a) Der Satz ist eine Konjunktion von Einzelfakten (Verlängerung um Unter- bzw. Obergrenze, Tage der Karenz); dass daraus der Abstand `O − U` in beiden Richtungen folgt, ergänzt der Leser (einfach, aber nicht als Satz geführt). (b) Der Docstring nennt die Karenz der Richtung (2) „innerhalb der laufenden Frist“: Nur ihr Beginn (1. 2. 2026) liegt vor dem Ende der unverlängerten Frist (z. B. 1. 3. 2027); für `k` ab etwa 14 (Basis 1. 3. 2025) endet sie danach, und das Modell zählt sie trotzdem voll (Annahme 3 sagt, dass das Modell nicht entscheidet, welche Karenz zählt). Vorschlag: „Beginn innerhalb der laufenden Frist“.

**4.6 `monatszahl_kann_treffen` ist ein Zufallstreffer.** Die Monatsrechnung hängt nur vom Urlaubsjahr und `k` ab, nicht von der Karenz; dass 62 Tage und zwei Monate dasselbe Ende ergeben, liegt an Juli und August (31 + 31) beim Urlaubsjahr bis 1. 7. 2027. Der Docstring sagt das Richtige („kann treffen“), aber „Karenz … 62 Tage, keine ganzen Monate“ legt nahe, die Karenz selbst treffe die Zahl der Monate; sie ist 60 Tage lang als zwei Monate. Vorschlag: einen Halbsatz „zufällig, weil Juli und August zusammen 62 Tage haben“.

## Vorschläge, die kein Fund sind

* Die allgemeinen Aussagen über `ende` (beliebiges Datum in `verjaehrt_iff`, `letzter_tag`) sind stärker als die Docstrings („jedes Ende des Urlaubsjahres“); kein Problem.
* Die Kernlogik-Regeln (keine Bool-Voreinstellungen, keine Wertung als Bool) sind eingehalten: `Karenzteil` hat keine Voreinstellungen, es kommt keine `Wertung` vor.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 6

## Erledigung

| Fund | Erledigung |
|------|------------|
| 4.1 | Annahme 5: „einen Tag vor dem Monatsende“ statt „zwei oder mehr Tage“ (nachgerechnet: zwei Monate ab 31. 12. 2026 bis 27. 2. 2027). |
| 4.2 | Nicht geändert. Annahme 1 und 5 nennen die Rechnung ausdrücklich als Lesart, und die zweite Konvention („bis zum letzten Tag des Zielmonats“) steht in Annahme 5; ob die Klemmregel für Fristen auf die Dauer einer Karenz passt, entscheidet keine gefundene Quelle. Die Schranken gelten für beide Konventionen (60 Tage liegen in 59 bis 62). |
| 4.3 | Kopf: „muss nicht in ganzen Monaten aufgehen“ statt „selten“, „oft genau“ gestrichen; 24. Lebensmonat mit § 35 Abs 1a (Vollendung) und Abs 8 (Ablauf) belegt, beide am 12. 12. 2026 im RIS nachgelesen. Notiz zu § 35 in `stand.json` nennt Abs 1a, 2 Z 1 und 8. |
| 4.4 | `letzter_tag` und `jeder_karenztag_zaehlt` als *ausgewiesen* gekennzeichnet (Folge der Definition `fristende`), ebenso der Punkt im Kopf. `verjaehrt_iff` übersetzt den Vergleich in Tageszahlen und bleibt Hilfsbefund. |
| 4.5 | `abstand_scharf`: „mit Beginn innerhalb der laufenden Frist“; dass eine lange Karenz nach dem Ende der unverlängerten Frist enden kann und Annahme 3 offenlässt, welche Karenz zählt, steht im Docstring; ebenso, dass der Abstand die Differenz der genannten Werte ist. |
| 4.6 | `monatszahl_kann_treffen`: Halbsatz, dass das ein Zufall des Kalenders ist (Juli und August 2029, 62 Tage) und die Karenz als zwei ganze Monate 60 Tage hätte. |
