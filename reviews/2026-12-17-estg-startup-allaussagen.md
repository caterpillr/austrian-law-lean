Gemini nicht verfügbar (Kontingent); Prüfung durch einen Claude-Subagenten.

# Review: § 67a EStG 1988, Allaussagen und Fragen (Start-Up-Mitarbeiterbeteiligung)

Geprüft: `AustrianLawLean/EStG/StartUpBeteiligungAllaussagen.lean`, `AustrianLawLean/Fragen/StartUpBeteiligung.lean`, gegen den Normtext im Kopf von `AustrianLawLean/EStG/StartUpBeteiligung.lean` (`NOR40258475`, Zwischenspeicher `.ris-cache/NOR40258475.txt`) und das unveränderte Ausgangsmodul. Nichts gebaut, kein RIS-Zugriff; die Beweise wurden gelesen, nicht ausgeführt.

Klassen: 1 = falsches Recht/Modell, 2 = Prosa behauptet mehr als bewiesen, 3 = fehlende Lesart-Kennzeichnung oder fehlendes Beispiel, 4 = Kosmetik.

## Ergebnis in Kürze

* Alle Ungleichungsrichtungen stimmen (`litb_*`, `festSteuer_*`, `beguenstigterTeil_mono`, `vorteil_mono`, `ausschuettung_anti_quote`, `lohnVorTarif_schranken`); die Zahlen der Fragen (40 Mio. mal 8/12 = 26 666 666,67 Euro; 27,5 % mal 75 % = 20,625 %; Vielfache von 800 Cent; 20 625 Euro auf 100 000 Euro) stimmen.
* Kein Satz ist falsch bewiesen; die Mängel liegen in der Reichweite der Prosa (Klasse 2), in nicht gekennzeichneten Lesarten (Klasse 3) und in einem Modellfehler des Ausgangsmoduls, den ein neuer Befund verdeckt (Klasse 1).

## Klasse 1 (Modell)

**1.1 `ausschuettungNachAbs10` hat keine Untergrenze; `ausschuettung_frist_gdw` und der Befund „genau bis zum dritten Jahrestag“ verdecken das.**
Ausgangsmodul, `ausschuettungNachAbs10`: `some`, sobald `Datum.le ausschuettung (plusJahre ersteAbgabe 3)`. Das gilt auch für eine Ausschüttung vor der erstmaligen Abgabe. Abs 4 Z 4 spricht aber von Gewinnausschüttungen „während der in Z 2 genannten Frist von drei Jahren“ (ab der erstmaligen Abgabe); davor schweigt der Text (Umkehrschluss-Regel: `none`, nicht `some`).
Gegenbeispiel: `ausschuettungNachAbs10 ⟨2020,6,1⟩ ⟨2019,1,1⟩ 1000 10000 100 = some 0`, also `isSome = true` nach `ausschuettung_frist_gdw`.
`ausschuettung_frist_gdw` ist als Aussage über das Modell richtig bewiesen; es fehlt aber die Untergrenze `ersteAbgabe ≤ ausschuettung` im Modell. Vorschlag: im Ausgangsmodul `none` vor der ersten Abgabe, dann den Satz auf beide Grenzen erweitern.

## Klasse 2 (Prosa über Beweis)

**2.1 Kopf „Nicht modelliert“ der Allaussagen: „Rechtsprechung: keine“.**
Das Ausgangsmodul (`## Rechtsprechung`) hat nur Justiz abgefragt (0 Treffer) und „Nicht abgefragt: VwGH und VfGH“. „Keine“ sagt mehr als die Suche (Regel: die Suche nennen). Ändern in „Justiz: 0 Treffer; VwGH und VfGH nicht abgefragt (siehe Ausgangsmodul)“.

**2.2 Befund „rundet um höchstens einen Cent ab“ (Kopf, Punkt „Fester Satz“; Satz `festSteuer_rundung`).**
Bewiesen ist `33 * v / 160 ≤ festSteuerCent v + 1`, also nur gegenüber dem bereits abgerundeten `⌊33 v / 160⌋`. Gegenüber der genauen Steuer `33 v / 160` kann mehr als ein Cent fehlen: `v = 5` gibt `festBasisCent 5 = 3`, `festSteuerCent 5 = 0`, genau wären 1,03125 Cent. Der Befund muss „gegenüber dem abgerundeten genauen Wert“ sagen. Außerdem ist die Abrundung eine Annahme des Ausgangsmoduls (der Text sagt nichts zur Rundung); das fehlt im Befund (siehe 3.5).

**2.3 Kopf der Allaussagen: „Wo das Modell eine Lesart wählt (Zählung der Jahresfristen, …, Annahme für ein noch bestehendes Dienstverhältnis), steht das im Docstring des Satzes.“**
Das trifft nur zum Teil zu. Gekennzeichnet sind `litb_gdw`, `zehnJahresfrist_offen_gdw`, `fest_und_rest`. Ohne Kennzeichnung stehen: `dreiJahre_mono` (Jahrestag gehört noch zur Frist), `ausschuettung_frist_gdw` („der Jahrestag selbst noch“ ohne Lesart), `besteuerungsweg_veranlagung_gdw` und `besteuerungsweg_bestehend` (noch bestehendes Dienstverhältnis = Lohnsteuerabzug; Zufluss am Tag des Endes noch kein „nach“), `zweiJahre_unabhaengig_vom_zufluss`, `festerSatz_mono_zufluss` (Beschränkung auf beendetes Dienstverhältnis, ohne zu sagen, dass für ein laufendes die Annahme „Zuflusstag = letzter Tag“ gilt). Entweder die Docstrings ergänzen oder den Kopfsatz auf „einige“ abschwächen.

**2.4 `frage_fester_satz_hoechstens`: Erlös gleich Vorteil, Allaussage nur als Einzelwert.**
Die Frage nennt einen Erlös von 100 000 Euro, der Satz rechnet `festSteuerCent 10000000`, also Vorteil = Erlös. Nach Abs 4 Z 1 ist der Vorteil der Erlös abzüglich der Zahlungen nach Abs 2 Z 1 (`vorteilCent`); die Antwort setzt stillschweigend Zahlungen von null voraus (Gegenleistung bis zum Nennwert ist nach Z 1 möglich). Der Satz selbst beweist „kann sie jemals mehr als 20,63 Euro betragen? nein“ nur für einen Wert (`160 * … ≤ 33 * 10000000`); die Allaussage steht nur im Verweis auf `festSteuer_obere_schranke`. Vorschlag: im Satz `(∀ v, 160 * festSteuerCent v ≤ 33 * v)` mit aufnehmen und im Sachverhalt „ohne Zahlungen nach Abs 2 Z 1“ nennen. Dazu: Die Frage nennt „Lohnsteuer“; fließt der Vorteil erst nach Beendigung zu, gilt nach Abs 4 Z 3 die Veranlagung (`besteuerungsweg`); das im Sachverhalt (Dienstverhältnis besteht) festhalten.

**2.5 `vorteil_null_gdw`: Docstring „…und sonst gleich dem Unterschied“.**
Der Satz beweist nur „null genau dann, wenn Bemessungsgrundlage ≤ Zahlungen“. Die zweite Hälfte steht nicht im Satz (sie wäre `(if … ) - z`, eine Entfaltung). Ergänzen oder streichen.

**2.6 `beguenstigterTeil_positiv_bei_grenze`: Docstring „Zusammenspiel mit der Gesamtprüfung (Modell)“.**
Der Satz erwähnt `liegtVor` nicht; er verknüpft nur `beteiligungsgrenzeEingehalten` mit `beguenstigterTeilBp`. Er hängt an der Hypothese `v ≤ h`, die `liegtVor` nicht verlangt (siehe 3.2). Docstring auf „Zusammenspiel von `beteiligungsgrenzeEingehalten` und `beguenstigterTeilBp`“ ändern.

## Klasse 3 (Lesart oder Beispiel fehlt)

**3.1 Wirtschaftsjahr über zwölf Monate (`litb`, `litb_mono_monate`, Befund „keinen Sprung bei zwölf Monaten“).**
Abs 2 Z 2 Schlussteil: „bei Vorliegen eines nicht zwölf Kalendermonate umfassenden Wirtschaftsjahres zu aliquotieren“ erfasst auch ein längeres Wirtschaftsjahr. `litb` rechnet nur unter zwölf Monaten, ab zwölf gilt die Grenze unverändert (`else`-Zweig). Das ist eine Lesart (bei 13 Monaten wären nach dem Text 40 Mio. mal 13/12 denkbar), im Docstring von `litb_mono_monate` („auch über zwölf“) und im Befund aber als Tatsache formuliert. Ohne Kennzeichnung wird sie durch den Satz festgeschrieben. Ein `example` mit 13 oder 18 Monaten fehlt; die beiden Beispiele zu `litb_mono_monate` (6 und 12 Monate bei 2 000 000 000 Cent) sind beide `true` und zeigen keinen Wechsel von `false` zu `true`. Vorschlag: Beispiel 6 Monate und 2 000 000 001 Cent `false`, 12 Monate `true`.
Dasselbe bei `litb_anti_umsatz`: das Beispiel (4 000 000 000 und 3 999 999 999) ist zweimal `true`; ein Paar `true`/`false` (etwa 4 000 000 000 und 4 000 000 001) zeigt die Richtung.

**3.2 `liegtVor` liest `Abgabe.beteiligungVorherBp` nicht (Befund Gesamtprüfung, `liegtVor_ja_gdw`).**
Z 4 Satz 1 verlangt, dass der Arbeitnehmer „im Zeitpunkt der Abgabe der Anteile“ keine 10 % hält. Die Gesamtprüfung nimmt nur `hoechsteBeteiligungBisherBp`; die Vorbeteiligung ist nicht mit ihr verknüpft (Konsistenz `beteiligungVorherBp ≤ hoechsteBeteiligungBisherBp` ist Eingabevertrag, kein Satz). Gegenbeispiel: `{ musterAbgabe with beteiligungVorherBp := 1500 }` ergibt nach `liegtVor_ja_gdw` weiter `.ja`. Das ist für das Modell stimmig (Docstring des Feldes: „höchste bis zur Abgabe“), muss aber im Befund und in `liegtVor_ja_gdw` stehen („unter der Annahme, dass die höchste bisherige Beteiligung die Vorbeteiligung einschließt“), und ein Satz `liegtVor … beteiligungVorherBp := x = liegtVor … beteiligungVorherBp := y` (Unerheblichkeit des Feldes) oder die Aufnahme der Bedingung `beteiligungVorherBp < zehnProzentBp` wäre ehrlicher.

**3.3 Teilzufluss („soweit“) in Abs 3 Z 1 und Z 3 (`zugeflossen_gdw`).**
Der Text sagt „soweit der Arbeitnehmer die Anteile veräußert“ und „soweit die Vinkulierung aufgehoben wird“; `zugeflossen` ist ein `Bool` für den ganzen Vorteil. Der Befund („genau dann zugeflossen“) nennt das nicht; es gehört in den Docstring von `zugeflossen_gdw` („im Modell ganz oder gar nicht; Teilveräußerung nicht modelliert“). Zudem ist offen, ob eine nach Z 2 aufgeschobene Beendigung als „Beendigung (Z 2)“ im Sinne der Z 3 zählt; das Feld `veraeusserungOderBeendigungImJahrDerAufhebung` fasst sie unabhängig vom Aufschub.

**3.4 Fehlende `example` mit Daten (Regel: jeder allgemeine Satz ein Beispiel).**
* `beguenstigterTeil_ganz` (etwa `beguenstigterTeilBp 900 50 = 50`), `beguenstigterTeil_null` (`beguenstigterTeilBp 1000 100 = 0`), `beguenstigterTeil_mono`, `beguenstigterTeil_positiv_bei_grenze`.
* `festerSatz_tod`, `festerSatz_beendigung`, `festerSatz_uebrige`, `festerSatz_beendigung_schwaecher`, `dreiJahre_mono`, `zweiJahre_unabhaengig_vom_zufluss`: das eine Beispiel nach `festerSatz_mono_zufluss` deckt nur Veräußerung ab; es fehlt ein Beispiel je Anlass (Tod ohne Fristen, Beendigung ohne Dreijahresfrist, Veräußerung mit beiden).
* `ausschuettung_frist_gdw` (Grenze: `2023-6-1` `isSome`, `2023-6-2` `none`), `ausschuettung_hoechstens_erhalten`, `ausschuettung_anti_quote`: das einzige Beispiel (`some 0`) zeigt nur die Abrundung auf null.
* `vorteil_mono`, `lohnVorTarif_schranken`, `unternehmenErfuellt_gdw` und `liegtVor_ja_gdw` (nur der positive Fall, kein `false`).
* `mitteilung_nie_nein`: das Beispiel zeigt nur `.offen`.

**3.5 Rundung als Annahme (`festSteuer_*`, `fest_und_rest`).**
Der Text nennt keine Rundung; die Abrundung auf ganze Cent steht nur im Ausgangsmodul unter „Annahmen“. Befund und Docstrings der Allaussagen (`festSteuer_scharf`, `festSteuer_rundung`) sollten „Annahme des Ausgangsmoduls: abgerundet“ sagen. `festSteuer_scharf` gilt nur wegen dieser Rundung (bei Vielfachen von 800 Cent ist nichts zu runden).

**3.6 Vor dem Gründungsjahr = `nein` (`zehnJahresfrist_nein_gdw`).**
Eine Abgabe in einem Jahr vor `g` gibt `nein`. Der Text verlangt Gewährung „innerhalb von zehn Jahren nach Ablauf des Kalenderjahres der Gründung“; ein Zeitpunkt davor erfüllt das nicht, `nein` ist vertretbar. Weil die Gründung (NeuFöG) eine Wertung ist und `g` ein Eingabewert, sollte der Docstring kurz sagen, dass `g` als feststehend gilt. Kein Fehler, nur eine Annahme im Docstring.

**3.7 Fristen über Kalender.**
`dreiJahreAbgelaufen` und `ausschuettung_frist_gdw` rechnen `plusJahre … 3` ohne Verschiebung bei Sonn- und Feiertag (§ 903 ABGB). Der Text spricht von „Ablauf von drei Jahren“; ob die Verschiebung gilt, ist offen (Regel: Rahmen der Verschiebung ist ein Parameter oder offene Lesart). Das Ausgangsmodul nennt nur „so rechnet das Modell Jahresfristen sonst auch“; die Allaussagen stellen „genau bis zum dritten Jahrestag“ ohne diesen Vorbehalt als Befund hin.

## Klasse 4 (Kosmetik)

* **Zitatform:** In den Allaussagen stehen eigene Wörter in „…“: „aliquotiert“ im Docstring von `litb_gdw` (der Text sagt „zu aliquotieren“, also kein wörtliches Zitat), „nicht geregelt“ im Kopfbefund zu `ausschuettung_*`, „nein“ im Docstring von `mitteilung_nie_nein` und in `litb`-nahen Stellen. Hausstil: ‚…‘.
* **Frage 1 (`frage_umsatz_kurzes_wirtschaftsjahr`):** Der Sachverhalt sagt „40 Millionen Euro Umsatz“ und fragt dann nach 30 Millionen Euro; gemeint ist die Grenze. Dazu „Umsatz“ statt „Umsatzerlöse“ und „unter zwölf Monaten“ statt „nicht zwölf Kalendermonate umfassend“ (die Fachbegriffe des Gesetzes verwenden). Die Zahlen selbst stimmen (`3 000 000 000` mal 12 = 36 000 000 000 > 32 000 000 000: `false`; `2 666 666 666` mal 12 = 31 999 999 992 ≤ 32 000 000 000: `true`).
* **Schwache Monotonie als „wächst/sinkt“:** `ausschuettung_anti_quote` („sinkt“, bewiesen ist `r' ≤ r`), `beguenstigterTeil_mono` („wächst“, bewiesen ist `≤`), `fest_mono`, `vorteil_mono` („nie ab“ ist richtig formuliert). In den Docstrings „nimmt nie zu“ bzw. „nimmt nie ab“ schreiben.
* **`vorteil_mono`:** „mit dem Erlös nie ab“ gilt nur bei Veräußerung (sonst ist der Erlös unerheblich, `vorteil_sonst`); Monotonie im gemeinen Wert, der Bemessungsgröße der übrigen Fälle, fehlt. Ergänzen oder den Docstring präzisieren.
* **`festerSatz_beendigung_schwaecher`:** Die Hypothese `h : f.anlass ≠ .tod` ist überflüssig (für `.tod` gilt die Folgerung nach `festerSatz_tod`); der Docstring begründet sie nicht.
* **Kopf (Befunde):** Die Sätze `vorteil_*`, `lohnVorTarif_*`, `mitteilung_nie_nein` und `und_*`/`alle_*` stehen nicht in den Befunden; ein Satz „Weitere Sätze: …“ wäre vollständiger. Die Rangfolge „Tod vor Beendigung vor den übrigen“ ist nur schwach (`≥`) bewiesen; „schwächster“ besser als „nicht strenger“ formulieren.

## Gegengeprüft ohne Fund

* (1) Quantoren und Hypothesen von `litb_gdw` (nur `≤ 12`, im Befund genannt), `liegtVor_nein_gdw` (Gegenleistung zu Recht ausgenommen, begründet), `liegtVor_ja_gdw` (sieben Voraussetzungen zählen stimmt), `zugeflossen_gdw`, `besteuerungsweg_veranlagung_gdw`, `unternehmenErfuellt_gdw` stimmen mit den Definitionen des Ausgangsmoduls überein; kein `_gdw` ist nur eine Implikation. (Die Beweise wurden nur gelesen.)
* (3) 20,625 % = 33/160 (`0,75 · 0,275`), Schranke `160 * steuer ≤ 33 * v` richtig; Vielfache von 800 Cent: `festSteuerCent (800 k) = 165 k` richtig (`600 k · 275 / 1000 = 165 k`).
* (4) Umkehrschlüsse: `gilltAlsUnentgeltlich` und `mitteilungAnFinanzamtPflicht` geben `.offen`, nicht `.nein`; die Sätze `gilltAlsUnentgeltlich_nie_nein` und `mitteilung_nie_nein` halten das fest. Einzige Stelle mit „Schweigen = Gegenteil“ im neuen Teil ist `besteuerungsweg` (zweiwertiger `Weg`, `none` als Lohnsteuerabzug), vgl. 2.3.
* (6) Keine verdrehte Ungleichungsrichtung gefunden.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1: Ausschüttung ohne Untergrenze | Docstring und Befund von `ausschuettung_frist_gdw` nennen die fehlende Untergrenze; neuer Satz `ausschuettung_vor_abgabe_modell` zeigt die Grenze des Modells. Das Ausgangsmodul bleibt unverändert. |
| Klasse 2: Rechtsprechung im Kopf | Kopf nennt: Justiz keine Treffer, VwGH/VfGH nicht abgefragt. |
| Klasse 2: Rundung | Befund auf den abgerundeten genauen Wert `33 v / 160` bezogen. |
| Klasse 2: Lesarten im Docstring | Kopf nennt die übernommene Zählweise und das Fehlen einer Verschiebung nach § 903 ABGB. |
| Klasse 2: Frage 3, `vorteil_null_gdw`, `beguenstigterTeil_positiv_bei_grenze` | Sachverhalt (keine Zahlungen), Wortwahl „Steuer“ und Docstrings korrigiert. |
| Klasse 3: `litb` über zwölf Monate, `liegtVor` ohne Vorbeteiligung, Teilzufluss | Als nicht modelliert im Kopf genannt. |
| Klasse 3: fehlende Beispiele | `example`s zu `beguenstigterTeil_*`, `dreiJahre_mono`, `festerSatz_*`, `litb_*` (beide Seiten) ergänzt. |
| Klasse 4 | Frage 1 Sachverhalt angepasst; übrige Punkte (Wortwahl „wächst“, überflüssige Hypothese) nicht geändert, folgenlos. |
