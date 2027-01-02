# Review: Ehrungen-2 (Stmk. Hybridsaatgut, NÖ Rettungsmedaille, Wiener Symbole)

**Gegenstand:** `StmkHybridsaatgutG/Vermehrung.lean`, `NOeRettungsmedaille/Verleihung.lean`, `WrSymbole/Wappen.lean`, `Fragen/Ehrungen2.lean`.
**Quellen:** nur die vorliegenden RIS-Texte (Fassung 2. 1. 2027), die früheren Fassungen (Stmk §§ 1, 2, 8; Wien § 6), die Nachbarvorschriften NÖ 20000014/20000025 und Wien 20000743, Prüfblatt. Keine Rechtsprechung neu gesucht.
**Vorgehen:** Zuerst Gesetzestexte und nur die Fragesätze gelesen und eigene Antworten samt Grenzfällen notiert, dann die Lean-Dateien verglichen. Die Ausgaben zu Nr. 1 bis 4 und 6 sind mit `#eval` nachgerechnet.
**Klassen:** 1 falsches Ergebnis oder falsche Behauptung, 2 fehlende Bedingung oder Grenze, 3 Prosa überzieht, 4 Stil.

## Funde

| Nr. | Datei, Deklaration | Kl. | Wortlaut | Szenario (Eingabe → falsche Ausgabe) und Vorschlag |
| --- | --- | --- | --- | --- |
| 1 | `Vermehrung.lean`, `strafobergrenzeCent` | 1 | § 10 Abs 2: „Die Neufassung des § 8 Abs.1 durch die Novelle LGBl. Nr. 58/2000 tritt mit 1. Jänner 2002 in Kraft.“ | Die 220 Euro stehen in der Fassung ab 1. 1. 2002, die Fassung davor ist nicht gelesen. Anbau am 1. 6. 2000 oder 1. 6. 1960 (vor dem Gesetz) → `some 22000`. Der Kopf sagt zudem „für Jahre vor 2000 rechnet es nicht“; das stimmt für die Strafe nicht. Vorschlag: vor 1. 1. 2002 `none`, wie bei Wien. |
| 2 | `Vermehrung.lean`, `strafobergrenzeCent`; `Ehrungen2.lean`, `frage_eh2_stmk_alt` | 1 | § 8 Abs 1 (bis 26. 1. 2026): „mit Geldstrafen bis zu EUR 220,– … geahndet“, ohne Unterscheidung nach Wiederholung | Wiederholter Anbau im Juni 2025 → `none`, laut Docstring „nicht geregelt“. Richtig: `some 22000`; ohne eigenen Wiederholungsrahmen gilt die Grenze für jede Tat. Das Beispiel und der Satz in der Frage halten den Fehler fest. |
| 3 | `Ehrungen2.lean`, `frage_eh2_stmk_vier_hektar` | 1 | § 1 Abs 2: „jene Saatgut-Anbaugebiete, deren Vermehrungsflächen das folgende Mindestausmaß überschreiten“ | Die Schwelle gilt für das Anbaugebiet, nicht für den Vermehrer. Antwort „Nein … wessen Vermehrungsfläche“ bei eigenen 4 ha Mais: Liegen sie in einem Anbaugebiet mit weiteren Flächen (zusammen 12 ha), ist zu melden. `meldepflichtig` selbst spricht richtig vom Anbaugebiet. Vorschlag: „Allein deswegen nein, es zählt die Fläche des Anbaugebiets.“ |
| 4 | `Vermehrung.lean`, Kopf „Geltungsbeginn“, `meldungRechtzeitig`, `entfernungRechtzeitig` | 1 | § 10 Abs 5 (Inkrafttreten 27. 1. 2026); § 2 bis dahin ohne Entfernungspflicht | Der Kopf verspricht `offen` für „Anbaujahre vor dem 27. Jänner 2026“. Geprüft wird nur `stichtag`: `entfernungRechtzeitig .keine 2025 _ .mais ⟨2026,3,1⟩` → `nein`, eine Versäumung einer Pflicht, die es für 2025 nicht gab. Ebenso rechnet `meldungRechtzeitig` mit `jahr = 2025` neue Fristen (Roggen 1. 7. statt 1. 6.). Vorschlag: auch `jahr < 2026` → `offen`. |
| 5 | `Vermehrung.lean`, `entfernungsfrist`, `entfernungRechtzeitig`, Annahme „Kalenderjahr der Frist“ | 2 | § 2 Abs 1: „rund um die gemeldeten Saatgut-Anbaugebiete“, „im Anbaujahr“, „Entfernung bis“; § 1 Abs 2: Meldefrist Raps 1. Juli | Im selben `jahr` läge die Entfernung (Raps 15. 3., Getreide 1. 4.) vor dem Ende der Meldefrist (1. 7.), also womöglich vor Meldung und Festlegung des Streifens. Raps, `jahr` 2027, 16. 3. 2027 → sicheres `nein`. Das Anbaujahr ist nicht definiert; bei Winterungen spricht viel für das Folgejahr. Vorschlag: Lesart offen führen oder diese Spannung in den Annahmen nennen. |
| 6 | `Verleihung.lean`, `verleihungMoeglich`, `fassungAb2015` | 2 | § 3 Abs 1; § 9: „für solche Rettungstaten …, die nach dem 1. Jänner 1953 vollbracht wurden“ | Das geltende Gesetz erfasst ausdrücklich alte Taten; nichts im Text bindet §§ 1 und 3 an die Fassung zur Tatzeit. Rettung 2014 in Wien, erfolglos, ohne Gefahr, Verleihung heute → `offen` statt `nein`. 2015 ist nach dem Kopf nur der Beginn der RIS-Fassung. Vorschlag: Guard streichen oder an den Tag der Verleihung knüpfen. |
| 7 | `Vermehrung.lean`, Kopf „Übersicht“ | 3 | (kein Gesetzeszitat) | Der Kopf nennt einen Eintrag in `site/fristen.md`; laut `git status` ist weder diese Seite geändert noch ein Beitrag angelegt (Seite selbst nicht gelesen). Eintrag ergänzen oder Abschnitt streichen. |
| 8 | `Ehrungen2.lean`, `frage_eh2_stmk_strafe` | 3 | § 4: „die Aussaat … zu untersagen und/oder die Entfernung … aufzutragen“; § 8 Abs 2: „Der Ersatz des verursachten Schadens“ | Auf „Was droht mir?“ nennt die Antwort nur die Geldstrafe; Bescheid (ohne aufschiebende Wirkung der Beschwerde) und Schadenersatz fehlen. |
| 9 | `Ehrungen2.lean`, `frage_eh2_stmk_roggen_frist` | 4 | § 1 Abs 2 | „Ob die Fläche meldepflichtig ist, sagt das Modell mit ihren 20 Hektar Mindestausmaß“ ist unverständlich; gemeint: 25 ha überschreiten 20 ha. Der Satz beweist das nicht mit. |
| 10 | `Ehrungen2.lean`, `frage_eh2_wien_adler` | 4 | § 6: „bis zu 3 500 Euro“ | Die Antwort nennt den Betrag, der Satz beweist ihn nicht (`strafobergrenzeCent` fehlt in der Konjunktion). |
| 11 | `Wappen.lean`, Kopf; `Verleihung.lean`, `verleihungMoeglich` | 4 | Wien § 1 Abs 1; NÖ § 5 Abs 1 | Wien § 1 Abs 1 steht unter „Nicht modelliert“, trägt aber `@key`. NÖ § 5 Abs 1 trägt `@key`, steht aber als Zuständigkeit unter „Nicht modelliert“. „Die übrigen Funktionen gelten für alle Tage“ neben „Das Gesetz gilt seit 13. Februar 1998“ widerspricht sich. |
| 12 | `Wappen.lean`, Befund zu `schlussteil_gericht` | 4 | § 6 Schlussteil | „Ein Gericht macht die Verwaltungsübertretung nicht“ ist verunglückt; gemeint: Gerichtliche Strafbarkeit schließt die Verwaltungsübertretung aus. |

## Nicht gefunden / geprüft ohne Befund

* Stmk Tabellen: alle Mindestausmaße, Meldefristen, Streifenbreiten, Entfernungstage und Strafgrenzen neu stimmen. „Überschreiten“ als echt größer ist richtig (40 000 nein, 40 001 ja).
* Grenzen: Mais 1. 2./2. 2. 2027, Roggen 1. 7./2. 7. 2027, Streifen 199/200 m, eigener Fall Raps-Entfernung 15. 3. `ja`, 16. 3. `nein` (zur Jahresfrage Nr. 5). Fixe Tage ohne Verschiebung bei `Regel.keine` sind als Annahme ausgewiesen.
* NÖ § 9: 1. 1. 1953 nein, 2. 1. 1953 offen. § 4 als Ermessen richtig; „Offen“ auf die Betrugsfrage entspricht „nicht zwingend“. § 5 Abs 2 Spange ist als Lesart ausgewiesen und vertretbar.
* Wien: Adler und Siegel nur Organe, rotes Wappen und Flagge nur nach Eignung, Schlussteil gilt für alle drei Ziffern; 31. 12. 2001 `none`, 1. 1. 2002 350 000 Cent. Die alte Fassung von § 6 stimmt mit der Angabe im Kopf überein.
* `verstoss` und `verwaltungsuebertretung` widersprechen sich nicht. `meldepflichtig` und `meldungRechtzeitig` beantworten verschiedene Fragen.
* Nachbarvorschriften: NÖ 20000014 und 20000025 betreffen das Verdienst-Ehrenzeichen (nur der Rang vor der Rettungsmedaille berührt sie), Wien 20000743 Volksbegehren. Keine ändert ein Ergebnis.
* Übrige Antworten (Roggen 2. 2., Schutzstreifen, Siegel, rotes Wappen, 1953, Rettung in Wien für 2026) decken sich mit meinen Antworten aus Schritt 1.

## Schluss

Zahlen und Tabellen sind richtig. Vor dem Commit zu beheben sind die Stmk-Altfälle (Nr. 1, 2, 4) und die Antwort zur 4-Hektar-Frage (Nr. 3); Nr. 5 und 6 sind Lesarten, die offener zu führen sind.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | Geändert: `strafobergrenzeCent` gibt vor dem 1. 1. 2002 `none`, ab 2002 die frühere Grenze (220 Euro) für das Anbauen; Kopf angepasst. |
| 2 | Geändert: die frühere Grenze gilt ohne Wiederholungsrahmen für jede Tat; `frage_eh2_stmk_alt` und das Beispiel angepasst. |
| 3 | Geändert: Antwort auf das Anbaugebiet bezogen (Fläche des Anbaugebiets, § 1 Abs 2). |
| 4 | Geändert: `meldungRechtzeitig` und `entfernungRechtzeitig` geben für `jahr < 2026` `offen`. |
| 5 | Nicht entschieden, aber offen gemacht: `jahr` ist Eingabe des Aufrufers; der Text sagt nicht, welches Jahr zu einem Anbaujahr gehört. Annahme im Kopf, Punkt für PR.md. |
| 6 | Geändert: Guard `fassungAb2015` entfernt; Land und Erfolg werden vor der Fassungsfrage geprüft; Kopf sagt, dass ältere Fassungen nicht gelesen sind. |
| 7 | Geändert: Kopf „Übersicht“ nennt keinen Eintrag mehr (keine Übersichtsseite berührt). |
| 8 | Geändert: Antwort nennt Bescheid (§ 4) und Schadenersatz (§ 8 Abs 2). |
| 9 | Geändert: Antwort zur Roggenfläche neu formuliert. |
| 10 | Geändert: `frage_eh2_wien_adler` beweist den Betrag (`strafobergrenzeCent`, Wien). |
| 11 | Geändert: § 1 Abs 1 (Wien) aus „Nicht modelliert“ entfernt; § 5 Abs 1 (NÖ) nur in der Zuständigkeit genannt; Geltungsbeginn Wien widerspruchsfrei. |
| 12 | Geändert: Befund umformuliert. |
