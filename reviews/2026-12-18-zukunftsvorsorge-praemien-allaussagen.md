Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: Allaussagen zu §§ 108d bis 108g EStG 1988

Geprüft: `AustrianLawLean/EStG/PraemienZukunftsvorsorgeAllaussagen.lean` und `AustrianLawLean/Fragen/PraemienAllaussagen.lean` gegen `AustrianLawLean/EStG/PraemienZukunftsvorsorge.lean` (Definitionen und Wortlaut-Zitate im Kopf dieser Datei). Kein RIS-Abruf; die Zitate wurden nur gegen den Kopf des Ausgangsmoduls gelesen. Nur gelesen, nichts am Code geändert, nichts gebaut.

## Gesamtbild

Keine Fehler der Klassen 1 und 2. Alle Ungleichungsrichtungen stimmen mit ihren Docstrings und den `## Befunde` überein: `sonderpraemie_teilung` (Summe der Prämien nie höher, höchstens ein Cent niedriger), `differenz_mono_summe` und `differenz_anti_*` (wächst bzw. fällt nie), `investitionszuwachspraemie_le_zehntel`, `praemienhoehe_zwischen`, `erstattung_hoechstleistung`, `erstattung_mono_praemie`, `erstattung_saettigung`. Das Abrunden ist als Lesart gekennzeichnet, wo es den Satz trägt (`sonderpraemie_abrundung`, `sonderpraemie_teilung`, `investitionszuwachspraemie_abrundung`, Frage 1 und Dateikopf). Prozentsätze und Beträge stimmen mit dem Wortlaut im Kopf des Ausgangsmoduls: 5 %/3 % Gebäude, 10 %/5 % sonstige Wirtschaftsgüter, 10 % Investitionszuwachsprämie, 1 000 bis 2 000 Euro, 28. Juni 2008, Veranlagung 2012, 2,75 %, 1,53 % des Sechsunddreißigfachen, Alter 50.

Alle `example`s von Hand nachgerechnet, alle richtig:
* `sonderpraemieCent`: 150·5/100 = 7, 300·5/100 = 15, 9999·10/100 = 999, 10000·10/100 = 1000.
* Investitionszuwachs 2003: (5 000 000 − 1 000 000) − 3 000 000 = 1 000 000 (10 000,00 Euro), Prämie 100 000 (1 000,00 Euro); 2005 `none`; Durchschnitt 4 000 000 ergibt Differenz 0.
* `geltendmachungZulaessig`: alle drei Fälle richtig (zulässig / Rechtskraft zu früh / Einreichung am Wirtschaftsjahresende).
* Zukunftsvorsorge: 36·600 000·153/10 000 = 330 480; 100 000·275/10 000 = 2 750 (27,50 Euro); 330 480·275/10 000 = 9 088,2 → 9 088 (90,88 Euro); bei 1 000 000 gedeckelt, ebenfalls 9 088.
* Fragen: 500 000 mit Mangelberuf gibt 200 000, ohne 100 000; 7 + 7 gegen 15 Cent.

## Klasse 1 (verdrehte Ungleichung / falsche Rundungsrichtung)

Keine.

## Klasse 2 (direkte sachliche Widersprüche)

Keine.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

1. **`Fragen/PraemienAllaussagen.lean`, `frage_zukunftsvorsorge_alterspension`, zweiter Teil der Antwort.** Die Antwort sagt: „Auch ohne Alterspension steigt die Erstattung ab der Höchstleistung des Abs 2 nicht mehr.“ Der Satz quantifiziert aber über ein `z` mit der Hypothese `h : z.beziehtAlterspension = true`. Sein zweiter Teil `erstattungCent z p … = erstattungCent z q …` gilt dort nur für Bezieher einer Alterspension, also für `none = none`, und ist trivial. Der Fall „ohne Alterspension“ wird vom Satz nicht bewiesen, obwohl `erstattung_saettigung` ihn für alle `z` liefert. Gegenbeispiel zur Lesbarkeit des Satzes: Für `beispielZukunftsvorsorge` (keine Alterspension) sagt der Fragensatz nichts. Vorschlag: den zweiten Teil als eigene Allaussage über alle `z` (ohne `h`) formulieren oder die Frage in zwei Fragen teilen. Ein Beispiel mit `some` auf beiden Seiten (z. B. `erstattung_beispiele`: 330 480 und 5 000 000 ergeben denselben Betrag) wäre als Beleg für die „Ohne-Alterspension“-Seite nötig.

2. **`EStG/PraemienZukunftsvorsorgeAllaussagen.lean`, `praemienhoehe_zwischen` und Befund zu § 108f; `Fragen/PraemienAllaussagen.lean`, `frage_lehrlingspraemie_hoechstens_2000`: nicht gekennzeichnete Lesart (Kappung).** Befund, Docstring und Antwort sagen, der Betrag liege „für jede Verordnung“ bzw. „für jede verordnete Höhe“ zwischen 1 000 und 2 000 Euro; „eine höhere gilt nur bis 2 000 Euro“. Das gilt nur, weil `praemienhoeheCent` eine Verordnung über 2 000 Euro auf 2 000 kappt und eine unter 1 000 Euro auf 1 000 anhebt (`max 100000 (min v 200000)`). Der Wortlaut (Abs 2 Satz 4) ermächtigt nur zur Erhöhung „auf bis zu 2 000 Euro“; was eine darüber hinausgehende (gesetzwidrige) Verordnung bewirkt, sagt der Text nicht. Das Ausgangsmodul beschreibt die Kappung im Docstring, nennt sie aber nicht Lesart; die Allaussagen und die Frage erwecken den Eindruck, es sei eine Rechtsfolge des Gesetzes („Nein, die Prämie kann nicht über 2 000 Euro liegen“). Nach AGENTS.md (offene Lesarten nicht im Code entscheiden) soll das als Lesart genannt und mit einem Beispiel (500 000 gibt 200 000) gezeigt werden; das Beispiel gibt es, die Kennzeichnung fehlt. Vorschlag: in Befund, Docstring und Antwort „im Modell, Kappung als Lesart; was eine Verordnung über 2 000 Euro bewirken würde, regelt der Text nicht“.

3. **`Allaussagen`, `erstattung_gdw_voraussetzungen` und Befund zu § 108g: „Eine Erstattung gibt es genau dann, wenn die Voraussetzungen vorliegen.“** Gemeint sind nur die Voraussetzungen in `erstattungVoraussetzungen` (unbeschränkt steuerpflichtig, keine Alterspension, Verzicht, laufender Beitrag). Nicht geprüft ist der Antrag nach Abs 1 Satz 1 („auf Antrag“) und Abs 3; das Ausgangsmodul nennt das ausdrücklich unter `**Annahmen:**`, der Befund der Allaussagen (der „Annahme“ nur zu Prozentsatz und Beitragsgrundlage nennt) nicht. Ohne diese Einschränkung liest sich „genau dann“ als vollständige Voraussetzungsprüfung des § 108g. Zugleich entfaltet der Satz nur den `if` in `erstattungCent` (nicht als ‚ausgewiesen‘ gekennzeichnet, siehe Fund 5). Vorschlag: im Befund „genau dann, wenn die im Modell geprüften Voraussetzungen (ohne Antrag nach Abs 1 und 3) vorliegen“.

4. **`Allaussagen`, `geltendmachung_fenster`, Docstring.** Er behauptet drei Dinge: (a) „genau dann zulässig, wenn die Einreichung nach dem Ende des Wirtschaftsjahres liegt und höchstens am Tag der Rechtskraft“, (b) das Fenster ist leer, sobald die Rechtskraft nicht nach dem Wirtschaftsjahresende liegt, und (c) „sonst nicht leer“. Der Satz selbst beweist nur die Implikation `geltendmachungZulaessig … = true → Datum.lt ende r = true`. (a) ist eine unbewiesene Entfaltung der Definition `geltendmachungZulaessig` (nicht als ‚ausgewiesen‘ gekennzeichnet), (b) steht erst in `geltendmachung_leer`, (c) („sonst nicht leer“) ist nur durch ein Einzelbeispiel belegt, nicht als Allaussage (richtig wäre: `Datum.lt ende r = true → geltendmachungZulaessig ende r r = true`; das gilt, ist aber nicht bewiesen). Der Befund formuliert mit „nur dann“ zutreffend, nur der Docstring geht weiter. Vorschlag: Docstring auf die bewiesene Implikation kürzen oder die Umkehrung beweisen (Einreichung am Tag der Rechtskraft).

5. **Entfaltungssätze als Schlüsselsätze (`Allaussagen`, Kopf `## Befunde` und `-- Modultabelle:`).** AGENTS.md: Sätze, die nur eine Definition entfalten, stehen „nicht als Schlüsselsatz in der Modultabelle oder im Befund“. Hier sind `sonderpraemie_abrundung` und `investitionszuwachs_gdw_jahr` im Docstring ausdrücklich als „ausgewiesen als Entfaltung“ gekennzeichnet, stehen aber an erster Stelle im Befund und in der Modultabelle (`sonderpraemie_abrundung`, `investitionszuwachs_gdw_jahr`). Außerdem sind `differenz_null_gdw` (Entfaltung der abgeschnittenen `Nat`-Subtraktion, `unfold differenz; omega`), `investitionszuwachspraemie_abrundung` (Entfaltung der Division, Lesart im Docstring, aber nicht ‚ausgewiesen‘), `erstattung_gdw_voraussetzungen` (Entfaltung von `erstattungCent`) und `praemienhoehe_ohne_mangelberuf` (`cases v <;> rfl`) Entfaltungen ohne Kennzeichnung; die ersten drei stehen im Befund. Vorschlag: im Docstring als ‚ausgewiesen‘ kennzeichnen, in Befund und Modultabelle durch inhaltliche Sätze ersetzen (z. B. `sonderpraemie_teilung`, `lehrlingspraemie_betrag_eigenschaften`, `erstattung_saettigung`, `lehrlingspraemie_verordnung_unerheblich`).

## Klasse 4 (kleinere Unschärfen)

1. **Gate: `Allaussagen`, Zeile 55, `@key p108d/abs2/satz1`.** `python3 tools/stellen.py` meldet offline: „Kurzform 'p108d/abs2/satz1', aber der Kopf nennt 0 Gesetzesnummern; Schlüssel mit Gesetzesnummer schreiben“ (FEHLER). Die Kurzform gilt nur, wenn der Modulkopf genau eine Gesetzesnummer nennt. Vorschlag: den Tag streichen (das Ausgangsmodul trägt die Stelle) oder `10004570/p108d/abs2/satz1` schreiben; bei vollem Schlüssel gelten danach alle Absätze von § 108d als vom Modul beansprucht, das ist für ein Modul ohne neue Stelle unerwünscht, daher eher Streichen.

2. **`Allaussagen`, `erstattung_hoechstleistung`, Docstring „Bei der Höchstleistung ist der Erstattungsbetrag nie höher …“.** Der Satz gilt für jede Prämie, nicht nur „bei der Höchstleistung“. Vorschlag: „Die Erstattung ist für jede Prämie nie höher als der Satz auf die Höchstleistung.“

3. **`Allaussagen`, Befund zu § 108e: „Der Investitionszuwachs besteht im Modell nur für 2002 bis 2004.“** In diesen Jahren ist `investitionszuwachs` `some d`, auch mit `d = 0` (kein Zuwachs). „Besteht“ meint daher nur „ist als Zahl definiert“. Vorschlag: „ist nur für 2002 bis 2004 definiert (sonst `none`)“. Außerdem nennt der Satz „nie höher als ein Zehntel der Kosten“ (`investitionszuwachspraemie_le_zehntel`) die Kosten `s` vor Abzug der Kosten mit anderem Anspruch und rechnet mit abgerundetem `s / 10`; das gilt nur mit dem Lesart-Abrunden aus dem Dateikopf (bei Aufrunden wäre der Satz falsch).

4. **Befund-Bezeichner unvollständig.** Der Befund § 108e nennt `differenz_mono_summe`, aber nicht die Sätze `differenz_anti_anderer_anspruch` und `differenz_anti_durchschnitt`, auf die sich „steigt nie bei höherem Durchschnitt oder höheren Kosten mit anderem Anspruch“ stützt, und nicht `investitionszuwachspraemie_le_zehntel`. Der Befund § 108f sagt „Ob eine Prämie überhaupt zusteht, hängt weder von Mangelberuf noch von der Verordnung ab“ und nennt dafür nur `lehrlingspraemie_verordnung_unerheblich` (das nur für `mangelberuf = false` gilt); die Aussage trägt `lehrlingspraemie_anspruch_unabhaengig`, nicht genannt. Der Befund § 108g nennt `erstattung_nicht_bei_alterspension` nicht, obwohl er „Bezieher einer Alterspension … nie“ behauptet.

5. **`Allaussagen`, `lehrlingspraemie_anspruch_unabhaengig`.** Docstring: „Ob eine Prämie zusteht, hängt weder vom Mangelberuf noch von der Verordnung ab.“ Der Satz zeigt nur: ist bei `(m, v)` ein Betrag zuerkannt, ist bei `(m', v')` ein Betrag zuerkannt (die Höhe jeweils nach `praemienhoeheCent`). Die Gegenrichtung („keine“ bleibt „keine“) folgt durch Vertauschen der Parameter, steht aber nicht da. Wortlauttreu ist daher nur „Ein Betrag zuerkannt bleibt es bei jedem anderen Mangelberuf und jeder anderen Verordnung“; ein Satz `lehrlingspraemie j m v = .keine g → lehrlingspraemie j m' v' = .keine g` fehlt.

6. **Antworten der Fragen reichen über den jeweiligen Fragensatz hinaus.** Frage 1: „um höchstens einen Cent niedriger“ ist nicht Teil von `frage_sonderpraemie_aufteilen` (nur die `≤`-Hälfte und das Zahlenbeispiel); bewiesen ist es in `sonderpraemie_teilung`. Frage 2: „eine niedrigere Verordnung hebt nicht über 1 000 Euro an“ und „ohne Mangelberuf ist die Verordnung ganz ohne Wirkung“ sind nicht Teil von `frage_lehrlingspraemie_hoechstens_2000` (dort nur `≤ 200000` und ein Zahlenbeispiel); bewiesen in `praemienhoehe_verordnung` bzw. `lehrlingspraemie_verordnung_unerheblich`. Nach AGENTS.md braucht eine Aussage wie „ganz ohne Wirkung“ den Satz, der sie trägt; der Satz steht im Modul, aber nicht im Fragensatz. Vorschlag: die Sätze im Fragensatz mit aufnehmen oder in der Antwort die Satznamen nennen.

7. **Lesart zu Abs 2 nicht gekennzeichnet (Frage 3, `erstattung_saettigung`, `erstattung_hoechstleistung`).** Das Modell deckelt die Prämie (Bemessungsgrundlage) bei der Höchstleistung und wendet erst dann den Satz an; „Leistungen im Ausmaß von 1,53 % …“ (Abs 2) nennt „Leistungen“, Abs 1 Schlussteil Satz 1 „Prämie“. Die Antwort „steigt nicht mehr“ gilt in dieser Lesart; die Allaussagen kennzeichnen sie nur mit „Sättigung durch Abs 2“. Vorschlag: im Docstring „im Modell: Deckelung der Bemessungsgrundlage, Lesart von Abs 2“ ergänzen (die Lesart selbst ist naheliegend, aber nicht ausdrücklich begründet).

## Zahl der Funde

Klasse 1: 0. Klasse 2: 0. Klasse 3: 5. Klasse 4: 7.

## Erledigung

| Fund | Erledigung |
|---|---|
| K3-1 Frage Alterspension | Zweiter Teil über alle Fälle quantifiziert, Antwort angepasst |
| K3-2 Kappung Lesart | In Docstring, Befund und Frage als Lesart gekennzeichnet |
| K3-3 `erstattung_gdw_voraussetzungen` | Antrag nach Abs 1 und 3 als nicht geprüft genannt, als ‚ausgewiesen‘ gekennzeichnet |
| K3-4 `geltendmachung_fenster` | Docstring auf die bewiesene Implikation gekürzt |
| K3-5 Entfaltungen | `differenz_null_gdw`, `investitionszuwachspraemie_abrundung`, `erstattung_gdw_voraussetzungen` als ‚ausgewiesen‘ gekennzeichnet; Modultabelle nennt andere Sätze |
| K4-1 `@key` | Tag gestrichen |
| K4-2 Name im Docstring | „Für jede Prämie“ |
| K4-3 | Lesart Abrunden genannt |
| K4-4 bis 7 | Frage 1 beweist jetzt beide Richtungen; übrige Punkte bleiben als Hinweise (Satznamen im Befund unvollständig, Gegenrichtung von `lehrlingspraemie_anspruch_unabhaengig` folgt durch Vertauschen, Lesart Deckelung vor Satz in Abs 2 steht im Ausgangsmodul) |
