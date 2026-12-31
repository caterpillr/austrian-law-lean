# Review: S. KBBG 2019 (Salzburg), Bewilligung, Dienstzeit, Tageseltern, Fragen

Stand 28. 12. 2026. Geprüft gegen den Gesetzeswortlaut und die gespeicherten RIS-Seiten, ohne eigenen RIS-Abruf und ohne `lake build`.
Die Fragen und Signaturen wurden vor dem Lesen der Rümpfe selbst beantwortet. Keine Rechtsauskunft.

Die sechs Fragenantworten stimmen im Kern, mit den Einschränkungen in F8 und F9. Die Schwellen des § 7 Abs 3 (mehr als 3 Monate,
mehr als 180 Tagessätze, mehr als einmal), die Stundentabelle des § 32 Abs 1 nach Plätzen und Ausmaß, die Fünf- und Einjahresfrist
(§ 11, §§ 37d, 38c) und die Mittagsregel des § 42 Abs 2 sind richtig herum.

Pfade ohne Präfix liegen unter `AustrianLawLean/SbgKBBG/`.

## Fehler

### F1. Zeile „je Kind mit IE-Bedarf“ gilt im Modell nur für sonderpädagogische Fachkräfte
`Dienstzeit.lean:118` (auch `:31-32`). Die Tabelle des § 32 Abs 1 nennt in dieser Zeile die „(sonder-)pädagogische Fachkraft“, also
beide. Der Zweig `| _ =>` liest `kinderIE` nicht, und die Lesart im Kopf sagt nur etwas über die sonderpädagogischen Kräfte.
Beispiel: Gruppenführung, Kleinkindgruppe mit 16 Plätzen, 100 %, 2 Kinder mit IE-Bedarf. Das Modell gibt `genau 4`. Nach der Zeile
kommen bis zu 2 Stunden dazu (6).
Vorschlag: Den Zusatz `min kinderIE 4` auch bei pädagogischen Fachkräften führen. Ist strittig, ob er ihnen zusteht (Abs 2 verweist nur
auf die Werte „für Gruppen ab 17“), dann `Stunden.zwischen base (base + min kinderIE 4)` und als Lesart nennen.

### F2. Eigene Schulkinder unter 12 zählen nie als „ältere Kinder“
`Tageseltern.lean:303-304` und `:320`. `eigeneUnter12` wird zur Summe gezählt, für `aeltere == 0` aber nicht gelesen.
Beispiel: 4 kleine Tageskinder und ein eigenes neunjähriges Kind, `⟨4,0,1,false,false,0⟩` ergibt `.nein`. Eigene Kinder sind „auf die
Höchstzahlen gemäß Z 1 und 2 anzurechnen“. Mit einem schulpflichtigen Kind liegt der Fall „zum Teil auch älteren Kindern“ (bis 6) nahe,
mindestens ist er offen.
Vorschlag: Eigene Kinder nach schulpflichtig und nicht schulpflichtig trennen. Ein eigenes Schulkind führt zu Z 2 oder zu `.offen`.

### F3. § 37c Abs 9: Bedingung der wiederkehrenden Prüfung fehlt
`Tageseltern.lean:221-222`. Der Text prüft nur, „wenn innerhalb dieses Zeitraums eine Betreuung aufgenommen wurde“.
`ueberpruefungFaellig` und sein Docstring behaupten die Fälligkeit ohne diese Bedingung.
Beispiel: erteilt am 4. 1. 2027, nie betreut. Das Modell nennt den 4. 1. 2032 als Prüfung.
Vorschlag: Eingabe `aufgenommen : Bool` mit Ergebnis `Option Datum` (oder die Bedingung als zweite Funktion) und ein Beispiel für beide
Fälle.

### F4. Platzhalter statt Dokumentnummern
`Bewilligung.lean:11-12` (`NUMMER-10B`, `NUMMER-80`) und `Tageseltern.lean:9-11` (`NUMMER-36`, `NUMMER-37`, `NUMMER-80`).
Vorschlag: Die Nummern aus dem RIS nachtragen. Die gespeicherten Einzelseiten enthalten diese fünf Bestimmungen nicht. Danach auch die
Stand-Einträge anlegen.

### F5. Befund und Docstring sagen mehr als `ohne_c1_oder_kurs_nie`
`Tageseltern.lean:52` und `:138-139`. Behauptet ist: ohne C1 oder ohne **aktuellen** Kurs hilft keine Ausbildung (im Befund sogar mit
„und“). Die Hypothese ist `a.ersteHilfe = none`, also gar kein Kurs. Der veraltete Kurs ist nicht bewiesen.
Vorschlag: Hypothese `kursAktuell a.ersteHilfe t = .nein`, im Befund „oder“.

### F6. Offene Ausnahme wird als „Ausnahme möglich“ ausgegeben
`Bewilligung.lean:342-347`. `entscheidung .nein .offen false` ergibt `.ausnahmeMoeglich`. `ausnahmeGrund` ist laut Docstring „ein
ordnungsgemäßer Betrieb ist trotzdem möglich“ (§ 9 Abs 9, „wenn dennoch“). Steht das nicht fest, ist auch die Befugnis offen.
Vorschlag: `| .nein, .ja => .ausnahmeMoeglich`, `| .nein, .offen => .offen`.

### F7. Sonderpädagogik außerhalb des Kindergartens: „0 Stunden“ aus Schweigen
`Dienstzeit.lean:117` und `:141`. Der Kopf sagt: „Eine Grundzahl nennt sie für sie nicht.“ Bei `kinderIE = 0` liefert das Modell aber
`some (.genau 0)`, also „null Stunden“, und ein Beispiel legt das fest.
Vorschlag: Bei `kinderIE = 0` `none`.

## Ungenauigkeiten

### F8. Frage 2 nennt die entscheidende Annahme nicht
`Fragen/KinderbetreuungSalzburg.lean:27-30`. „Nein“ und „am 15. März 2032 noch ohne neuen Antrag“ gelten nur für eine ab 2026 erteilte
Genehmigung (`musterEinstellung`). Ein 2027 geschlossener Kindergarten hat eher eine ältere. Dort antwortet das Modell `.offen`
(§ 80 Abs 3 Z 4).
Vorschlag: „mit einer Genehmigung aus 2026 oder später“ in Frage und Antwort.

### F9. Frage 5 lässt Mittagszeit und Vertretung weg
`Fragen/KinderbetreuungSalzburg.lean:54-56`. „Darf eine Tagesmutter fünf Kinder betreuen?“ wird mit „Nein“ beantwortet. § 42 Abs 2
erlaubt bei bewilligten 4 Kindern mittags 2 Stunden lang bis zu 6, Abs 3 im Vertretungsfall 5 (`mittagsUeberschreitung 4 2 660 780`
ist im selben Modul `true`).
Vorschlag: „Regelmäßig nein; Ausnahmen mittags (Abs 2) und bei Vertretung (Abs 3).“

### F10. §§ 37d und 38c: Fristbeginn vor 2026 und alte Tageseltern-Genehmigungen
`Tageseltern.lean:252-260`. §§ 37d und 38c rechnen die Fristen auch ab Ereignissen vor 2026: Einstellung 2019, Stichtag 1. 1. 2026
ergibt „erloschen“. Ob die neuen Erlöschensfristen für Zeiten vor dem Inkrafttreten laufen, sagt der gelesene Text nicht. § 80 Abs 8 Z 1
(alte Genehmigungen gelten als neue) wird weder gelesen noch als nicht modelliert genannt.
Vorschlag: Liegt der Fristbeginn vor dem 1. 1. 2026, `none` bzw. offen, und Abs 8 Z 1 in den Kopf.

### F11. Allsatz über alle am 1. September Geborenen aus einem Beispiel
`Tageseltern.lean:53-54` und `:427-429`. `september_kind_zwei_lesarten` beweist nur den 1. 9. 2014.
Vorschlag: Über alle Jahre beweisen oder „zum Beispiel für den 1. September 2014“.

### F12. Erste-Hilfe-Kurs nach der Erteilung zählt als „innerhalb der letzten zwei Jahre vor“
`Tageseltern.lean:107-113`. `kursAktuell (some ⟨2027,6,1⟩) ⟨2027,1,4⟩` ergibt `.ja`.
Vorschlag: `if Datum.lt erteilung k then .nein`. Dasselbe gilt für `nachweisAktuell` (`Bewilligung.lean:368-372`, Vorlage vor
Ausstellung) und `mittagsUeberschreitung` (`Tageseltern.lean:360-362`: `bisMinute < vonMinute` ergibt über die `Nat`-Subtraktion `true`,
etwa `4 2 840 660`).

### F13. § 37a Abs 1 und § 37c Abs 6 stehen nebeneinander, ohne dass das Modell es sagt
`Tageseltern.lean:119-131` und `:209-212`. Ohne jede Ausbildung ergibt `fachlichGeeignet` `.nein`. `grundausbildungsAuflage` gibt
derselben Person eine Genehmigung unter Bedingung mit halber Zahl. Der Kopf nennt nur den Fall mit anderem Abschluss.
Vorschlag: Die Spannung in den Lesarten nennen (Abs 6 setzt eine Genehmigung trotz fehlender Grundausbildung voraus).

### F14. Stundenwerte sind Mindestwerte
`Dienstzeit.lean:84-88` und `:105-108`. § 32 Abs 1 gibt „zumindest“ diese Stunden. `Stunden.genau` und der Docstring „die wöchentliche
gruppenarbeitsfreie Dienstzeit“ lesen sich als fester Wert.
Vorschlag: „Mindeststunden“ im Docstring und in der Frage 3.

### F15. „…“ für eigene Wörter oder gekürzten Wortlaut
`Bewilligung.lean:99` („spätestens n Monate vor“), `:104` („innerhalb von n Monaten ab“), `Dienstzeit.lean:33` („null Stunden“),
`Tageseltern.lean:37-38`: dem Zitat fehlt „für Tageseltern“ („Ist die Grundausbildung für Tageseltern (§ 37a Abs 1 Z 1) nicht
abgeschlossen“).
Vorschlag: ‚…‘ verwenden bzw. wörtlich zitieren.

## Hinweise

### F16. Nicht modelliert und Prüfblatt unvollständig
`Tageseltern.lean:64-66`, `Bewilligung.lean:69-71`. Es fehlen § 44 (Abs 3: Tageseltern selbst 15 Stunden Fortbildung je
Kinderbetreuungsjahr und Erste-Hilfe-Auffrischung alle 2 Jahre; Abs 4: pädagogische Konzeption binnen eines Jahres), § 10 Abs 2 erster
und zweiter Satz und Abs 3, § 11 Abs 3 (Anzeige von Einstellung und Wiederaufnahme), § 80 Abs 3 Z 1 (Betriebskonzept binnen sechs
Monaten).

### F17. Tabelle des § 32 Abs 2a
`Dienstzeit.lean:28-30`. Im gespeicherten HTML überspannt die Zelle „weniger als 60 %“ zwei Zeilen (`rowspan="2"`), die Zeile „1 Stunde
je Kind“ gehört also nach dem Tabellenbau nur dorthin. `.zwischen` ab 60 % bleibt vertretbar, der Kopf sollte dieses Argument nennen.

### F18. Weitere still gewählte Lesarten
* `Tageseltern.lean:316-323`: 5 kleine und 1 Schulkind halbtags ergibt `.ja`. Dass Z 1 dann keine Untergrenze von 4 für die kleinen
  mehr setzt, ist eine Lesart und steht nicht im Kopf.
* `Tageseltern.lean:303`: „soweit sie gleichzeitig anwesend sind“ steht nicht im Satz über eigene Kinder (es folgt aus „gleichzeitig
  betreuen“, als Annahme nennen).
* `Tageseltern.lean:244-249`: AGENTS verlangt beim bloßen Zeitablauf die Gegenlesart (Verschiebung). Bei § 11 (`Bewilligung.lean:503`)
  wird anders entschieden.
* `Tageseltern.lean:279`: Ob `voraussichtlichesEnde` der letzte Tag der Einstellung oder der Tag der Wiederaufnahme ist, ist nicht gesagt.
  Am Grenztag ändert das die Antwort.
* `Bewilligung.lean:59` und `:244-247`: `feststehend_schlaegt_offen` deckt Z 2 (ungetilgtes Sexualdelikt) nicht ab.

## Prüfblatt

Drei Abschnitte „ohne Wirkung“ nachgelesen:

* § 41 (pädagogische Aufgaben der Tageseltern): richtig, keine Wirkung auf die gerechneten Ergebnisse.
* § 14 (pädagogische Konzeption): richtig für die Ergebnisse. Er enthält aber eine Einjahres- und eine Fünfjahresfrist, die man nicht
  als „ohne Fristen“ lesen darf.
* § 44 („Trägerpflichten“): so nicht richtig beschrieben. Abs 3 und 4 verpflichten die Tageseltern selbst, mit Fristen (F16). An den
  gerechneten Funktionen ändert das nichts.

Judikatur an den gespeicherten Trefferlisten wiederholt: VwGH nach ‚S.KBBG‘ ein Treffer (Ra 2021/11/0103); LVwG nach ‚S.KBBG‘ keine
Treffer; LVwG nach ‚Kinderbildungs- und -betreuungsgesetz‘ 22 Treffer, nach den Dokumentnummern OÖ 2, Steiermark 14, Burgenland 3,
Tirol 3, Salzburg 0. Die Angaben stimmen. Der VwGH wurde nach dem Prüfblatt nur mit der Abkürzung durchsucht; eine Abfrage mit dem
ausgeschriebenen Titel fehlt. Die Wiedergabe von Ra 2021/11/0103 im Kopf deckt sich mit dem Text (Rz 7, Zurückweisung).

## Erledigung

Jeder Fund wurde gegen den Wortlaut nachgelesen; die betroffenen Module bauen danach ohne Warnung.

* **F1** behoben: Der Zusatz je Kind gilt auch für pädagogische Fachkräfte, als Bereich (Zuteilung nach Abs 3 offen, Lesart im Kopf).
* **F2** behoben: Feld `eigeneSchulpflichtig`; ein eigenes Schulkind neben jüngeren Tageskindern macht fünf und sechs `offen`.
* **F3** behoben: `ueberpruefungFaellig` verlangt die aufgenommene Betreuung.
* **F4** behoben: Dokumentnummern aus dem RIS nachgetragen; Stand-Einträge mit dem Paket angelegt.
* **F5** behoben: Hypothese `kursAktuell … = .nein`.
* **F6** behoben: offene Ausnahme ergibt `.offen`.
* **F7** behoben: ohne Kind mit Bedarf `none`.
* **F8, F9, F14** behoben in Fragen und Docstrings.
* **F10** behoben: `Wertung`; Fristbeginn vor 2026 ergibt `offen`, bis die Zeit auch ab 2026 abgelaufen ist; § 80 Abs 8 Z 1 im Kopf.
* **F11** behoben: Satz und Befund nennen den 1. September 2014.
* **F12** behoben: Kurs nach der Erteilung, Vorlage vor der Ausstellung, verkehrte Uhrzeiten.
* **F13, F17, F18** als Lesarten in die Dateiköpfe aufgenommen; Befund zu § 7 Abs 3 enger gefasst.
* **F15** behoben. **F16** im Abschnitt „Nicht modelliert“ und im Prüfblatt ergänzt.

**Mutationstest** (`tools/mutiere.py`, nach den Korrekturen): Dienstzeit ohne Überlebende. Die Überlebenden in Bewilligung (`alleZuverlaessig`)
und Tageseltern (Übergangsgrenze in `erloschenNach`) sind durch zusätzliche Beispiele getötet, ausgenommen zwei gleichwertige Mutationen in
`erloschenNach` (Grenze auf den 2. 1. 2026 bzw. `le` statt `lt`: am 1. 1. 2026 selbst ergeben beide Zweige denselben Tag).
