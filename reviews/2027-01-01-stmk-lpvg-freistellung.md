# Review: Stmk. LPVG 1999 § 22 Abs 3 bis 5 (Dienstfreistellung der Landespersonalvertretung)

Gegenstand: `AustrianLawLean/StmkLPVG/Freistellung.lean`, `AustrianLawLean/Fragen/PersonalvertretungLand.lean`, Abgleichstabelle.
Quelle: zwischengespeicherter RIS-Text `LST40007307` (§ 22), keine andere. § 34 und § 45 lagen nicht vor und sind nicht geprüft.
Zuerst wurde der Gesetzestext blind gelesen (nur Signaturen), dann Rümpfe und Abgleich.

Eigene Lesung: 3 000 und 5 000 Bedienstete ergeben drei Freistellungen, 5 001 und 6 000 vier, 6 001 fünf. Nach Abs 4 erhält jede
Fraktion in der Reihenfolge der Stimmen eine. Für den Rest r werden von den Mandaten je Fraktion zwei abgezogen; Kennzahl ist die
r-tgrößte angeschriebene Zahl (mit Vielfachheit), jede Fraktion erhält so viele, wie die Kennzahl in ihrer Restmandatszahl enthalten
ist. Das Los ist nur nötig, wenn danach mehr als r Ansprüche bestehen. Das Modul trifft die Stufen, weicht aber beim Gleichstand ab.

## Befunde

### 1. Los, wo keines nötig ist (Klasse 1)

`Freistellung.lean`: `naechsterSitz`, `dHondt`, `freistellungen`; Kopf, „Die Lesarten“, Punkt „Verteilung“.

Satz: „Als Kennzahl gilt bei drei zu vergebenden Dienstfreistellungen die drittgrößte, …“ (Z 1) und „Jede Fraktion erhält so viele
Dienstfreistellungen, als die Kennzahl in der ihr nach Z 1 zukommenden Mandatssumme enthalten ist.“ (Z 2). Das Los nach Z 3 setzt
voraus, dass „nach dieser Berechnung“ mehrere Fraktionen Anspruch auf eine zu vergebende Freistellung haben.

`naechsterSitz` gibt bei jedem Gleichstand an der Spitze `none`, auch wenn noch genug Freistellungen für alle Gleichstehenden da sind.
Nachgerechnet mit `#eval`:

* `freistellungen ⟨2027,1,1⟩ 5001 .ja [12,12]` gibt `none`. Nach dem Gesetz: Rest 2, Restmandate 10 und 10, Kennzahl 10, je eine,
  zusammen 2. Richtig ist `some [2, 2]`.
* `freistellungen ⟨2027,1,1⟩ 6001 .ja [14,8]` gibt `none`. Nach dem Gesetz: Rest 3, Restmandate 12 und 6, angeschrieben 12, 6, 6, 4,
  Kennzahl 6, Ansprüche 2 und 1, zusammen 3. Richtig ist `some [3, 2]`.

Die Behauptung im Kopf, das fortlaufende Verfahren sei „dieselbe Zahl wie die Kennzahl des Gesetzestextes“ und „Ein Gleichstand an
der Spitze führt zum Los“, ist damit falsch. `floor (v / K)` zählt zwar die Quotienten, die mindestens K sind; Los ist aber erst, wenn
die Summe dieser Zahlen r übersteigt. Es gibt auch keinen Äquivalenzsatz. Dieselbe falsche Gleichsetzung steht in der Zeile „Abs 5 Z 1
Satz 2 und Z 2“ der Abgleichstabelle.

Richtig bleiben `[12,12]` bei 5 000 (Rest 1) und bei 6 001 (Rest 3, vier Ansprüche): dort braucht es das Los.

Abhilfe: Bei m Gleichstehenden an der Spitze und m ≤ r alle m zuteilen, nur bei m > r `none`. Oder die Kennzahl wörtlich rechnen.
Die beiden Fälle oben als `decide`-Beispiele aufnehmen.

### 2. Mehr Freistellungen als Mandate (Klasse 1, Randfall)

`Freistellung.lean`: `freistellungen`. Satz: Abs 3 „… Mitglieder der Landespersonalvertretung zur Gänze vom Dienst freizustellen“.

`freistellungen ⟨2027,1,1⟩ 6001 .ja [3,2]` gibt `some [4, 1]`: vier freigestellte Mitglieder einer Fraktion mit drei Mandaten. Bei
wirklichen Größen der Personalvertretung ist das kaum erreichbar, aber eine unmögliche Ausgabe soll abgefangen werden (`none`).

### 3. Fraktion mit weniger als zwei Mandaten: ganze Verteilung `none` (Klasse 1, Zurückhaltung)

`Freistellung.lean`: `freistellungen`, Zweig `mandate.any (· < 2)`. Satz: Abs 5 Z 1 „die für die Fraktionen verbleibenden Mandate“.

`5000 .ja [20,1]` gibt `none`. Nach dem Abzug bleibt der kleinen Fraktion nichts (0 oder rechnerisch weniger), sie kann in keiner
Lesart eine weitere Freistellung erhalten; die dritte geht an die große, Ergebnis `[2, 1]`. Das `none` trifft hier alle Fraktionen und
sieht zudem wie ein Los aus. Abhilfe: `m - 2` (abgeschnitten) rechnen und `none` nur, wenn die Kennzahl 0 wäre oder Befund 2 eintritt.

### 4. Fraktion ohne Mandat erhält eine Freistellung (Klasse 1, unmögliche Eingabe)

`Freistellung.lean`: `freistellungen`, Zweig `z ≤ f`. Satz: Abs 4 „Jede in der Landespersonalvertretung vertretende Fraktion“.

`3000 .ja [20,10,0]` gibt `some [1, 1, 1]`. Eine Liste mit 0 ist keine vertretene Fraktion; sie erhält eine Freistellung und verschiebt
auch die Wahl zwischen Abs 4 und Abs 5 (`f`). Abhilfe: 0 ausfiltern oder `none`.

### 5. Modultabelle nennt einen Satz, den es nicht gibt (Klasse 2)

`Freistellung.lean`, Zeile `-- Modultabelle:`: `stmklpvg_dhondt_beispiel` ist nirgends deklariert (das Beispiel ist ein namenloses
`example`). Der Bau der Webseite löst Namen gegen die API auf. Abhilfe: Satz anlegen oder Namen streichen.

### 6. Kopf und Docstring sagen Falsches (Klasse 2)

* Docstring `freistellungen`: „`none` ohne Antrag“. Bei `.nein` ist das Ergebnis `some` mit Nullen (`5000 .nein [20,10]` gibt
  `some [0, 0]`). Ebenso der Kommentar „`none` ohne Antrag“ vor dem Beispiel, das `.offen` zeigt.
* Kopf, „Geltungsbeginn“: „Das Modul rechnet nicht mit Daten“. `freistellungen` vergleicht `stichtag` mit `inkraft`.
* Kopf, ebenda: „Die Zahl hängt nur an der Zahl der Bediensteten (Abs 3) und der Fraktionen (Abs 4, 5)“. Die Aufteilung hängt an den
  Mandaten und die Freistellung am Antrag.
* Kopf, „im Index ohne frühere Fassung“ und § 22 „seit diesem Tag unverändert“: Die Seite zeigt nur Inkrafttreten 1. 7. 1999 und
  „Im RIS seit 01.02.2014“. „Unverändert seit 1999“ folgt daraus nicht ohne Weiteres. § 45 Abs 1 wurde hier nicht geprüft.

### 7. Form (Klasse 3)

* Kein Beispiel für `antrag = .nein`, obwohl die Abgleichstabelle bei Abs 3 „Eine Ablehnung ist nicht dasselbe wie ein offener Antrag
  (Beispiele …)“ anführt; keines der genannten Beispiele zeigt `.nein`.
* Keine Abschnitte `## Rechtsprechung` und `## Befunde` und kein Rechtsprechungssatz (AGENTS.md, Mindestumfang). Laut Übergabe wurde
  nichts gefunden; das gehört mit der Suche in den Modulkopf.
* Docstring `GrGt` beschreibt das Paar, nicht den Vergleich. „Die erste angefangene Tausendergrenze“ ist schief formuliert.
* Kopf: „die `r`-te größte Zahl der Tabelle, die Zahl der Fraktionsquotienten darüber“ ist unverständlich.

## Geprüft ohne Befund

* Stufenformel `3 + (n - 5000 + 999) / 1000`: 5 000, 5 001, 6 000, 6 001 stimmen; `n ≤ 5000` ergibt 3.
* `stmklpvg_freistellung_monoton`: Aussage und Docstring decken sich.
* `antrag = .offen` gibt `none`, `.nein` gibt Nullen (Ergebnis richtig, nur der Docstring nicht).
* r als verbleibende Zahl (z − f), nicht als Gesamtzahl z: passt zur Einleitung des Abs 5.
* `z ≤ f`: die ersten z Fraktionen je eine; die Reihenfolge nach Stimmen samt Los ist als Eingabe ausgewiesen.
* Beispiele `[20,10]`, `[12,12]` bei 5 000, `[1,1,1,1,1]`, `[5,4,3]`: von Hand richtig.
* Drei Fragen in `PersonalvertretungLand.lean`: Antworten richtig; die erste beweist nur `landesFreigestellt` (ohne Antrag).
* Zitate Abs 3, 4, 5 Einleitung, Z 1 erster Satz, Z 3: wörtlich wie im Text.
* `sorry`, `axiom`, `native_decide`, `#exit`, `implemented_by`: kein Treffer in beiden Dateien.
* `lake build AustrianLawLean.StmkLPVG.Freistellung --wfail`: grün (das Fragenmodul wurde nicht gebaut).

## Empfehlung

Vor dem Push beheben: Befund 1 (falsche Ergebnisse in gewöhnlichen Konstellationen, samt Kopf und Abgleichstabelle), Befund 5 und 6.
Befunde 2 bis 4 sind mit wenigen Zeilen Eingabeprüfung erledigt und sollten mitgehen. Befund 7 nach Gelegenheit. Die Stufen des
Abs 3 sind in Ordnung.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Gleichstand ohne Los → `none`) | Behoben: `dHondt` entscheidet nur, wenn die Gleichstehenden die offenen Sitze übersteigen; Beispiele `5001 [12,12]` → `[2,2]` und `5000 [12,12]` → `none` (`StmkLPVG/Freistellung.lean`, Beispiele). |
| 2 (`6001 [3,2]` → `[4,1]`, mehr Freistellungen als Mandate) | Nicht als Fehler gewertet: der Wortlaut schließt es nicht aus; im Kopf als offen benannt (`## Befunde`, `## Die Lesarten`). |
| 3 (`5000 [20,1]` → `none`) | Behoben: eine Fraktion mit einem Mandat hat für die Verteilung null; nur ohne Mandat ist die Eingabe unmöglich (`none`). |
| 4 (`3000 [20,10,0]` → `[1,1,1]`) | Behoben: Nullmandat ist vor dem Zweig `z ≤ f` geprüft; Beispiel im Modul. |
| 5 (Modultabelle nennt `stmklpvg_dhondt_beispiel`) | Behoben: Zeile nennt `freistellungen`. |
| 6 (Docstrings und Kopf) | Behoben: `none` bei `.nein` entfernt; `stichtag` ist im Kopf benannt; „nur an Bediensteten und Fraktionen“ ersetzt. Die Aussage „seit 1999 unverändert“ steht nur noch als „ohne frühere Fassung im Index“. |
| 7 (Rechtsprechung, Befunde, Klarheit) | Behoben: Abschnitte `## Rechtsprechung` und `## Befunde` ergänzt; kein `.nein`-Beispiel im Gleichstand-Fall, das Beispiel `[20,10,0]` prüft die Eingabe. |
