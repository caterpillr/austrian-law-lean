# Review: AlVG §§ 27, 28 Altersteilzeitgeld, Allaussagen (PR-Zweig `alvg-altersteilzeitgeld-allaussagen`)

Geprüft: `AustrianLawLean/AlVG/AltersteilzeitgeldAllaussagen.lean` (neu), `AustrianLawLean/Fragen/Altersteilzeitgeld.lean` (neu), gegen das Ausgangsmodul
`AustrianLawLean/AlVG/Altersteilzeitgeld.lean` (Kopf mit Wortlaut) und den RIS-Text `NOR40280223` (Datei `2-alvg-art2-par27.html.txt`, nicht neu abgerufen).
Nach `.agents/skills/semantische-pruefung/SKILL.md`, Prüfachsen 1 und 2. Nur gelesen, kein Build.

Gesamteindruck: Alle Sätze stimmen in Richtung und Grenzen mit den Definitionen überein (Ungleichungen einzeln nachgerechnet, Randfälle an den Beispielen).
Die Funde betreffen vor allem Prosa, die mehr verspricht, als der Satz trägt, und zwei Richtungsfehler in Docstrings.

## Klasse 1: Verdrehte Richtung (Prosa gegen Satz)

1. `lohnausgleichMindestens_mono` (Z. 102-105): Der Docstring sagt „Der Mindest-Lohnausgleich wächst mit dem Oberwert und fällt mit dem Unterwert nie.“
   Der Satz (`o ≤ o'`, `u' ≤ u` ⊢ `m o u ≤ m o' u'`) sagt: er wächst mit dem Oberwert und **sinkt, wenn der Unterwert steigt** (er wächst, wenn der Unterwert sinkt).
   „Fällt mit dem Unterwert nie“ ist die Gegenrichtung. Gegenbeispiel: `m 4000 2000 = 1000`, `m 4000 3000 = 500`: bei höherem Unterwert fällt er.
   Vorschlag: „wächst mit dem Oberwert und fällt, wenn der Unterwert steigt (schwach monoton, in beiden Argumenten)“.
2. `mehrarbeitSchliesstAus_mono` (Z. 285-289): Der Docstring „wächst mit dem üblichen Einkommen und fällt mit einer höheren Grenze nie“. Der Satz (`g' ≤ g`, Ausschluss bei `g` ⊢ Ausschluss bei `g'`)
   besagt: Eine **höhere Grenze** nimmt dem Ausschluss die Wirkung (bei `g = 55000`, `u = 55001` schließt aus, bei `g' = 55001` nicht); die Wirkung „fällt“ also mit einer höheren Grenze.
   Der Docstring behauptet das Gegenteil. Vorschlag: „wächst mit dem üblichen Einkommen und mit einer niedrigeren Grenze; eine höhere Grenze nimmt ihm die Wirkung“.

Beide Sätze stehen nicht in `## Befunde`, der Schaden bleibt auf den Docstring beschränkt.

## Klasse 2: Sachliche Widersprüche

1. Befund „Mindest-Lohnausgleich“ (Z. 20-21) und Docstring des Beispiels (Z. 128-129): „bei ungeradem Unterschied (4001) liegt die Schwelle bei 2001 Cent“ bzw.
   „(Unterschied 4001) genügen 2001, nicht 2000“. Das Beispiel rechnet `entgeltUndAbfertigungErfuellt 1000/1001 4001 2000`: Oberwert 4001, Unterwert 2000, Unterschied **2001**,
   Schwelle **1001** Cent (1000 genügt nicht). 2001 wäre die Schwelle für einen Unterschied von 4001 (Oberwert 6001). Zahlen und Bezeichnung (Unterschied/Oberwert) sind verwechselt.
   Korrektur: „Oberwert 4001, Unterwert 2000 (Unterschied 2001): es genügen 1001, nicht 1000“. Das „knapp über 50 vH“ stimmt dann (1001/2001).
2. Frage `frage_unter_vierzig_vh` (Fragen Z. 23-24): „385 Minuten je Woche ... 134 Minuten“. Das Ausgangsmodul rechnet in Zehntelstunden (`verringert_beispiele`: „Wochenstunden mal zehn: 38,5 Stunden“);
   385 Minuten wären 6 Stunden 25. Das Verhältnis bleibt, die Einheit ist falsch (und widerspricht dem Ausgangsmodul, dessen Docstring von `arbeitszeitVerringert` allerdings selbst „etwa Minuten je Woche“ sagt).
   Vorschlag: „385 Zehntelstunden je Woche (38,5 Stunden) ... 134 (13,4 Stunden)“ und die Einheit im Ausgangsmodul vereinheitlichen.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

1. Überschrift des ersten Befunds (Z. 16): „Die Arbeitszeit-Wertung von Z 2 hängt **nicht** an der Lesart zur Überschreitung der Normalarbeitszeit“. Der Satz `arbeitszeitVerringert_nein_ausserhalb_band` gilt aber nur
   **unter** der gewählten Lesart (Band bezogen auf die bisherige Arbeitszeit). Gerade im Fall bisher > gesetzlich hängt das Ergebnis an der Lesart, wie der Text des Befunds selbst sagt
   (bisher 400, gesetzlich 385, neu 154: 38,5 vH der bisherigen, 40 vH der gesetzlichen; nach der Lesart `nein`, bezogen auf die gesetzliche Normalarbeitszeit möglicherweise nicht).
   Die Überschrift widerspricht dem Fließtext. Dieses Beispiel (400/385/154) fehlt zudem als `decide`-Beispiel; die Regel „fest verdrahtete Lesart nur mit einem Satz, der den Unterschied am Beispiel zeigt“ verlangt es.
   Vorschlag: Überschrift „Außerhalb des Bandes ist Z 2 nach der Lesart (Band bezogen auf die bisherige Arbeitszeit) `nein`, nie `offen`“ und das Beispiel `arbeitszeitVerringert 400 385 154 = .nein` mit dem Hinweis aufnehmen, dass die andere Lesart es anders einordnet.
2. Frage `frage_unter_vierzig_vh`: Die Antwort „für jede Normalarbeitszeit `nein`“ stützt sich auf `∀ kv`, obwohl die Frage „bisher 385, gleich der Normalarbeitszeit“ voraussetzt. Für `kv ≠ 385` ist die Voraussetzung der Frage nicht erfüllt,
   und für `kv < 385` (etwa 300: 134 sind 44,7 vH von 300) ist das `nein` allein die Folge der Lesart (Bezug bisher). Der Klammerhinweis „Band bezogen auf die bisherige Arbeitszeit“ nennt die Lesart zwar, aber „für jede Normalarbeitszeit“ klingt wie eine Textaussage.
   Vorschlag: auf `kv = 385` beschränken oder ausdrücklich als Lesart-Folge kennzeichnen.
3. Frage `frage_hoeherer_lohnausgleich` / `lohnausgleichAufwand_hoeher_ohne_wirkung`: Die Antwort „Nein, nicht mehr Altersteilzeitgeld“ beweist nur: bei **gleichen** Dienstgeberbeiträgen `dgb` ist der Aufwand gleich.
   Nach Abs 5 Satz 2 umfasst der Aufwand „dem zusätzlichen Entgelt sowie den entsprechenden Dienstgeberbeiträgen“; bei höherem zusätzlichem Entgelt sind die entsprechenden Beiträge höher. Ob die Beiträge auf den Überschuss zählen, entscheidet das Modell nicht, sondern nimmt `dgb` als unabhängige Eingabe
   (Gegenbeispiel in der Modellsprache: `lohnausgleichAufwand 1000 220 4000 2000 = 1220`, mit Beiträgen auf 1500 etwa `lohnausgleichAufwand 1500 330 4000 2000 = 1330`).
   Ebenso verknüpft Abs 5 Satz 3 den Sozialversicherungs-Mehraufwand mit dem Entgelt einschließlich Lohnausgleich (ein höherer Lohnausgleich kann ihn senken). Die Klammer nennt das als „Eingaben, nicht berührt“, die Hauptaussage „Nein“ ist trotzdem breiter als der Satz.
   Vorschlag: Antwort auf „der Aufwand für das zusätzliche Entgelt (ohne die Beiträge, die vom Entgelt abhängen) steigt nicht“ verengen und die Lesart (Beiträge als unabhängige Eingabe) in den Satzdocstring und ins Spannungs-/Wortlautfragen-Feld des Ausgangsmoduls aufnehmen.
4. Kopf des Moduls (Z. 11-12): „Sätze, die nur eine Definition ausrollen, sind als ‚ausgewiesen‘ gekennzeichnet“. Das stimmt nicht durchgehend. Ohne Kennzeichnung stehen reine Entfaltungen bzw. Umformulierungen der Definition:
   `arbeitszeitVerringert_ja_gdw` (in der Modultabelle als Schlüsselsatz geführt, Z. 41), `durchrechnung_ja_gdw`, `entgeltUndAbfertigungErfuellt_gdw` (nur Entfaltung plus `lohnausgleichMindestens_gdw`).
   Die `anspruch_nein_wenn_*`-Sätze entfalten `anspruchDemGrunde` und die Kleene-Konjunktion; ihr Gehalt ist die Entwurfseigenschaft „feststehend schlägt offen“, das ist vertretbar, sollte aber so benannt sein.
   Gegenläufig: `anpassungErforderlich_symmetrisch` ist im Satzdocstring „ausgewiesen“, wird aber im Befund „Anpassung der Teilbeträge“ (Z. 30) als Befund-Satz neben `anpassungErforderlich_gdw` genannt (Regel: ausgewiesene Sätze stehen nicht als Schlüsselsatz im Befund).
   Vorschlag: Kennzeichnung ergänzen, `arbeitszeitVerringert_ja_gdw` aus der Modultabelle nehmen oder durch einen inhaltlichen Satz (z. B. `ja` heißt: `offen` ausgeschlossen und `nein` nur außerhalb des Bandes) ersetzen, `…_symmetrisch` aus dem Befund streichen.

## Klasse 4: Kleinere Unschärfen

1. Stellen-Tags: Das Modul trägt nur `@nicht-modelliert art2p27/abs5/satz4` (Z. 36), aber kein `@key`. Nach `tools/stellen.py` gilt mit einem Tag der Paragraph als beansprucht; dann wären alle übrigen Absätze von § 27 in diesem Modul unzugeordnet (Fehler). Das Ausgangsmodul trägt die Zuordnung bereits.
   Bitte `python3 tools/stellen.py` und `tools/hinweise.py` nach dem Lauf des Gates prüfen; ggf. den Tag streichen (er dupliziert den des Ausgangsmoduls) oder `@key` an den Sätzen setzen.
2. „Lesart“ für das Aufrunden der halben Cent (Kopf, Befund 2, Frage 1): „mindestens 50 vH“ in ganzen Cent verlangt `L ≥ d/2`, also `L ≥ ⌈d/2⌉`; das ist `(d+1)/2`, keine freie Lesart. Harmlos, aber das Etikett „Lesart“ suggeriert eine Alternative, die der Text nicht kennt.
   Genauer: Lesart ist nur die Behandlung des Unterschieds als ganze Cent.
3. Befund „Deckel des Aufwands“: „(halber Unterschiedsbetrag + Dienstgeberbeiträge + …)“ meint im Satz `lohnausgleichMindestens` (halb, bis zu einen halben Cent aufgerundet); `lohnausgleichMindestens_halb` zeigt das, im Befund fehlt der Hinweis.
4. `anspruch_im_bezugszeitraum_unabhaengig_vom_tatsaechlichen` (ausgewiesen): Die Prosa zitiert Abs 3 Satz 2 („keine Herabsetzung der Arbeitszeit und keine Verminderung des Entgelts“) als Anordnung für genau zwei Eingaben (bisherige Arbeitszeit, Oberwert). Das Modell ersetzt weder die neue Arbeitszeit noch den Unterwert;
   welche Größen der Satz erfasst, ist eine Lesart des Ausgangsmoduls. Ein Hinweis „Lesart: nur bisherige Arbeitszeit und Oberwert“ fehlt.
5. `durchrechnung_nein_ueber_sechs_monate`: Der Docstring nennt „Lesart des Ausgangsmoduls“; die Wortlautfrage steht im Ausgangsmodul unter „Wortlautfragen ohne eigenen Rechtssatz“. Der Befund (Z. 29) hält sie fest, übernimmt aber das feste `nein` als Allsatz. Nach der Regel zu offenen Lesarten (Text: „Durchrechnungszeitraumes von sechs Monaten“) wäre `offen` für > 6 Monate ebenso vertretbar wie für < 6; ein Beispiel zeigt den Unterschied nicht.
6. `abgeltung_mono` ist als „ausgewiesen“ gekennzeichnet und steht nicht im Befund; die Formulierung „wächst mit dem Aufwand nie weniger“ ist unglücklich (besser „ist schwach monoton“).

## Positive Prüfung (ohne Fund)

* `arbeitszeitVerringert_offen_gdw` und `…_ja_gdw`: Grenzen stimmen mit Z 2 überein (40 bis 60 vH einschließlich, bisher mindestens 60 vH der gesetzlichen Normalarbeitszeit einschließlich); Randbeispiele 231/230, 154/153 gerechnet.
* `lohnausgleichMindestens_gdw`, `_halb`, `entgeltUndAbfertigungErfuellt_mono`, `lohnausgleichAufwand_gedeckelt`, `…_unter_deckel`, `abgeltung_gedeckelt` (80 vH, Nenner 100), `durchrechnung_ja_gdw` (20 bis 80 vH einschließlich, genau sechs Monate), `anpassungErforderlich_gdw` („mehr als 20 €“ streng, 2000 Cent), `mehrarbeitSchliesstAus_gdw` (streng): Operatoren und Richtungen richtig, Hypothesen erfüllbar (Beispiele erreichen `ja`, `offen`, `nein`).
* `anspruch_offen_nur_wenn_alles_andere_erfuellt` ist zu Recht eine Implikation (nicht `gdw`), der Name sagt das.
* Fragen: `frage_883_wochen` trägt die Aussage (`∀ w < 884`, feste übrige Eingaben mit erreichbarem `offen` bei 884); `frage_unter_vierzig_vh` und `frage_hoeherer_lohnausgleich` siehe oben.

## Erledigung

* Klasse 1 (beide): Docstrings von `lohnausgleichMindestens_mono` und `mehrarbeitSchliesstAus_mono` auf die bewiesene Richtung korrigiert.
* Klasse 2: Zahlenbeispiel im Befund und im Beispiel-Docstring auf Oberwert 4001, Unterwert 2000, Schwelle 1001 berichtigt; Frage mit Zehntelstunden statt Minuten.
* Klasse 3: Überschrift des ersten Befunds nennt die Lesart; Beispiel 400/385/154 (`nein` nach der Lesart) ergänzt; Frage zu Z 2 nennt die Lesart statt „für jede Normalarbeitszeit“; Antwort zum Lohnausgleich auf den Aufwand für das zusätzliche Entgelt verengt (Beiträge sind Eingabe); Kopf und Befund zu „ausgewiesen“ berichtigt, Modultabelle zeigt `arbeitszeitVerringert_nein_ausserhalb_band`, `anpassungErforderlich_symmetrisch` nicht mehr im Befund.
* Klasse 4: Der Tag `@nicht-modelliert` ohne Gesetzesnummer (Fehler von `tools/stellen.py`) ist durch Prosa ersetzt, die Zuordnung trägt das Ausgangsmodul; „Lesart“ beim Aufrunden halber Cent gestrichen; „schwach monoton“ statt „nie weniger“. Nicht geändert: die feste Lesart `nein` bei Durchrechnung über sechs Monate (im Modul als Lesart des Ausgangsmoduls genannt, Frage bleibt offen für den Maintainer); die Lesart zum Bezugszeitraum (nur bisherige Arbeitszeit und Oberwert) ist im Docstring des Satzes ausgewiesen als Modellsatz.

## Schlussprüfung (21. 12. 2026)

Nachgetragen, was die Erledigung oben ankündigt, aber im Text noch fehlte: Das Aufrunden halber Cent beim Mindest-Lohnausgleich heißt nicht mehr „Lesart“
(es folgt aus „mindestens 50 vH“ in ganzen Cent); Lesart bleibt nur, dass der Deckel des Aufwands nach Abs 5 beim aufgerundeten Betrag liegt. Die doppelte
Klammer in `frage_unter_vierzig_vh` ist bereinigt, `mehrarbeitSchliesstAus_mono` verspricht nicht mehr, dass eine höhere Grenze die Wirkung „nimmt“
(bewiesen ist nur die schwache Monotonie), `abgeltung_gedeckelt` spricht vom Zeitraum der Eingaben statt von einem Monat (Abs 5 Satz 4 ist nicht modelliert).
Neu ist der Abschnitt `## Rechtsprechung` im Kopf: keine eigene Abfrage, VwGH und VfGH auch im Ausgangsmodul nicht abgefragt.

## Review der Maintainer (21. 12. 2026)

Semantisches Review von PR #1226 (beide Module, Befunde in `site/befunde.md`, Modulkopf) gegen Wortlaut und Hausregeln. Sätze, Richtungen und Grenzwerte stimmen (Randbeispiele 231/230, 154/153, 1000/1001, 2000/2001, 55000/55001 nachgerechnet); keine Klasse 1. Befunde und Erledigung:

* **K2 Nr. 1** (`anpassungErforderlich_gdw` als Befund, ohne „ausgewiesen“; „beide Richtungen“ als Scheinbefund; „genau dann“ bei „sofern“): Der Satz ist als ausgewiesen gekennzeichnet und steht nicht mehr unter den Befunden, sondern unter „Ausgewiesene Sätze (kein Befund)“. Docstring und Eintrag nennen: Abs 5 Satz 6 spricht nur von Lohnerhöhungen, die Anpassung in beide Richtungen ist Modellwahl, „genau dann“ ist kein Umkehrschluss.
* **K2 Nr. 2** (`arbeitszeitVerringert_ja_gdw`, `durchrechnung_ja_gdw`, `entgeltUndAbfertigungErfuellt_gdw` ohne „ausgewiesen“ und als Beleg im Befund): Alle drei Docstrings tragen „(Ausgewiesen: entfaltet die Definition.)“; sie stehen nicht mehr in den Befunden, sondern in der Liste der ausgewiesenen Sätze.
* **K2 Nr. 3** (Band-Befund als gleichrangiger Fund am Wortlaut, `site/befunde.md`): Befund und Seiteneintrag sind als Modelleigenschaft formuliert („Im Modell …, Lesart …“, ausdrücklich „kein Fund am Wortlaut“); „vorherige Normalarbeitszeit“ in Abs 3 Satz 1 ist als Stütze der Lesart genannt.
* **K2 Nr. 4** (Aussage zum höheren Lohnausgleich breiter als der Satz): Befund, Seiteneintrag, Docstring von `lohnausgleichAufwand_hoeher_ohne_wirkung` und Frage sagen „bei gleichen Dienstgeberbeiträgen“ (Eingabe; in der Wirklichkeit fallen höhere Beiträge an); die Lesart „Deckel beim aufgerundeten Betrag“ steht im Eintrag.
* **K2 Nr. 5** (`frage_unter_vierzig_vh`, Vorbehalt zu Abs 3 am Ende): Der Vorbehalt (Durchrechnung nicht verdrahtet; ob eine feste Quote unter 40 vH darunter fallen kann, lässt der Text offen) steht jetzt am Anfang der Antwort.
* **K3 Nr. 1** (Code-Schrift): ja/nein/offen, Lohnausgleich-Formel und „ausgeschlossen“ in Befunden, Eintrag und Docstrings ohne Code-Schrift; Satznamen bleiben.
* **K3 Nr. 5** (Satz 4 statt Satz 7): Die 80 vH stehen mit Abs 5 Satz 1 und 7; Satz 4 (Teilbeträge) ist als nicht modelliert genannt, auch im Docstring von `abgeltung_gedeckelt`.
* **K3 Nr. 6** („genau“/„nur dann“ bei `mehrarbeitSchliesstAus_gdw`, `ausgeschlossen_gdw`): Docstrings sagen „Im Modell …“ und nennen § 28 Abs 1 („so gebührt … kein“) und Abs 4 Satz 1 als Rechtsfolge; das Gegenteil ist Modellwahl.
* **K3 Nr. 2** (`frage_unter_vierzig_vh` zu eng): Der Satz ist jetzt ein Allsatz über alle Arbeitszeiten unter 154 (bei bisher 385), mit der Grenze 154 als ja und dem dritten Teil für jede Normalarbeitszeit als Folge der Lesart; die Frage nennt „weniger als 40 vH“.
* **K3 Nr. 3** (`frage_883_wochen` ohne Kontrast): Ein zweites Konjunkt zeigt, dass bei 884 Wochen und denselben Eingaben offen herauskommt; die Antwort sagt das.
* **K3 Nr. 4** (`frage_hoeherer_lohnausgleich` schwer lesbar): Antwort in kurze Sätze gegliedert; zuerst „für das zusätzliche Entgelt selbst: nein“, dann der Vorbehalt zu Dienstgeberbeiträgen.
* **K3 Nr. 7** (Stellenbezug): `tools/stellen.py` ist beim Gate zu bestätigen; nicht Teil dieses Commits.
* **K4 Nr. 3** („kein Befund“-Bullet unter `## Befunde`): In einen eigenen Abschnitt „Ausgewiesene Sätze (kein Befund)“ verschoben; der Bezugszeitraum-Satz trägt dort den Hinweis, dass nur bisherige Arbeitszeit und Oberwert ersetzt werden.
* **K4 Nr. 4** (Zeitbezug): Kurzer Befund „Zeitbezug“ ergänzt (Z 2 „im letzten Jahr“, Z 3 lit a „in den letzten zwölf vollen Kalendermonaten“ als Einzelwerte der Eingaben).
* Nicht geändert (K4 Nr. 1, 2, 5, 6): Fragen an das Ausgangsmodul (Durchrechnung über sechs Monate nein oder offen) und Bestätigungen ohne Handlungsbedarf.

Geprüft: beide Module gebaut, `tools/hinweise.py --nur-fehler` ohne Fehler, `tools/zitate.py` ohne Fund in den beiden Dateien. Kein Gate, keine Mutation (Beweise unverändert, nur Prosa und die zwei Fragesätze).
