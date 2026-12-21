# Review: Gemeinderat (Sitzung, Beschlussfähigkeit, Beschluss) in sieben Landes-Gemeindeordnungen

Gegenstand: `AustrianLawLean/GemeindeOrdnung/Beschluss.lean`, `AustrianLawLean/GemeindeOrdnung/Vergleich.lean`,
die sieben Module `AustrianLawLean/{KtnAGO,StmkGO,TirGO,BgldGO,NOeGO,OoeGO,SbgGO}/Gemeinderat.lean` und
`AustrianLawLean/Fragen/Gemeinderat.lean`. Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, nur durch Lesen
(Normtexte aus den abgelegten RIS-Abrufen, kein eigener RIS-Aufruf, kein Build). Keine Rechtsauskunft.

## Zusammenfassung

Die Schwellen selbst (zwei Drittel, Hälfte, mehr als die Hälfte, ein Viertel/Drittel, Gleichstand) sind in allen sieben
Modulen richtig übersetzt, und die Kreuzmultiplikationen in `Beschluss.lean` stimmen (auch die Aufrundungsäquivalenz).
Die Dokumentnummern der Kopfzitate stimmen mit den Abrufen überein, die wörtlichen Zitate habe ich stichprobenhaft gegen
die Abrufe gelesen und nicht beanstandet.

Gefunden habe ich fünf Fälle der Klasse 1, vier der Klasse 2, sieben der Klasse 3 und zwei der Klasse 4. Der
schwerste: Das Salzburger Modul und der Vergleich behaupten, der Vorsitz entscheide die Stimmengleichheit „für alle
Beschlüsse“; § 35 Abs 2 SbgGO ordnet für die Abstimmung mit Stimmzetteln das Gegenteil an (Gleichstand = abgelehnt).

## Befunde

### 1. Klasse 1: Salzburg, Stichentscheid „für alle Beschlüsse“ ist falsch

Datei `AustrianLawLean/SbgGO/Gemeinderat.lean`, Deklarationen `beschluss`, `beschluss_stichentscheid`; ebenso
`AustrianLawLean/GemeindeOrdnung/Vergleich.lean` (`gleichstand_ohne_stimme_abgelehnt`, Docstring) und
`AustrianLawLean/Fragen/Gemeinderat.lean` (`frage_sbg_vorsitz_stichentscheid`).

Der Befund im Kopf sagt: „Das gilt in Salzburg für alle Beschlüsse; im Burgenland nur bei Bescheiden“. § 35 Abs 2 SbgGO
(`LSB40023450`) lautet: „Über Verlangen eines Viertels der Mitglieder der Gemeindevertretung hat die Abstimmung durch Abgabe von
Stimmzetteln zu erfolgen. Bei der Abstimmung durch Abgabe von Stimmzetteln gilt ein Antrag bei Stimmengleichheit als abgelehnt.“
Der Stichentscheid nach Abs 1 Satz 3 und 4 gilt also nicht bei einer Stimmzettel-Abstimmung. Das Modul führt § 35 Abs 2 unter
„Nicht modelliert“, nennt aber die Ausnahme im Befund nicht, und `beschluss` hat keine Eingabe dafür. Folge:
`beschluss 4 10 true = .angenommen` ist bei Stimmzettel-Abstimmung falsch (richtig wäre abgelehnt), und die Frage
`frage_sbg_vorsitz_stichentscheid` beantwortet „Ja, bei Stimmengleichheit gilt die Meinung des Vorsitzes“ ohne diesen Vorbehalt.
Der Vergleich („in Salzburg aber nie ohne seine Stimme“) übernimmt die Verkürzung. Vorschlag: Eingabe `stimmzettel` (Tatsache,
Pflichtfeld) mit Ergebnis „abgelehnt bei Gleichstand“, oder den Befund auf „bei offener Abstimmung“ einschränken und in der
Frage die Abstimmungsart nennen.

### 2. Klasse 1: Frage `frage_noe_fuenf_tage_samstag` beruht auf einer falschen Prämisse

Datei `AustrianLawLean/Fragen/Gemeinderat.lean`.

Frage: „In Niederösterreich wird fünf Tage vor einem Samstag eingeladen.“ Antwort: „Offen … fällt der Stichtag auf Samstag, Sonntag
oder Feiertag, verlängert sich die Frist …“. Nach § 45 Abs 3 NÖ GO (`LNO40074404`) ist der Stichtag der fünfte Tag vor dem Tag der
Sitzung. Bei einer Sitzung an einem Samstag ist das ein Montag, also ein Werktag (sofern kein Feiertag); die Verschiebung greift
nicht. Auf den Sachverhalt der Frage gibt es nach dem Text die Antwort „Ja“ (Montag, kein Feiertag), nicht „offen“. Gemeint war
offenbar, dass der Stichtag ein Samstag ist (Sitzung am Donnerstag, Einladung am Samstag). Der Beweis `vorlauf 120 false = .offen`
zeigt nur den Modell-Ausgang, nicht die Antwort auf die gestellte Frage.

### 3. Klasse 1: Einheit Stunden statt Tage bei „am achten/fünften Tag vor der Sitzung“

Dateien `AustrianLawLean/BgldGO/Gemeinderat.lean` (`vorlauf`, `vorlauf_acht_tage`), `AustrianLawLean/NOeGO/Gemeinderat.lean`
(`vorlauf`, `vorlauf_fuenf_tage`), mit Ausstrahlung auf `AustrianLawLean/Fragen/Gemeinderat.lean`.

Burgenland § 36 Abs 3: „spätestens am achten Tag vor der Sitzung“; NÖ § 45 Abs 3: „spätestens am fünften Tag vor dem Tag der
Gemeinderatssitzung“. Der Text knüpft an Kalendertage an, das Modell rechnet 192 bzw. 120 Stunden und liefert darunter
`.nein`. Der Docstring von `BgldGO.Gemeinderat.vorlauf` behauptet sogar „das sind 192 Stunden“. Gegenbeispiel: Sitzung am
Donnerstag um 10 Uhr, Zustellung am Samstag um 20 Uhr (am fünften Tag vor dem Sitzungstag): 110 Stunden Vorlauf, nach dem
Text am Stichtag zugegangen, im Modell `vorlauf 110 false = .nein`. Ein Ergebnis „nein“ wird so aus einer Rechenannahme
erzeugt, die der Text nicht hergibt. Die Regel „Eingaben in der kleinsten Einheit, die der Text unterscheidet“ verlangt hier
Tage (oder Datum und Uhrzeit mit Fristbaustein), nicht Stunden. Im Kopf von `BgldGO` und `NOeGO` steht dazu keine Lesart.
Dieselbe Frage, aber abgemildert (Klasse 3), stellt sich bei `StmkGO` („eine Woche vor dem Tag des Sitzungstermins“; dort
immerhin als Lesart „168 Stunden“ im Kopf genannt, doch ein Vorlauf von 160 Stunden am siebten Tag vor dem Sitzungstag ergibt
`.offen` statt `.ja`) und bei `SbgGO` („spätestens eine Woche vor dem Sitzungstermin“, „drei Tage“, keine Lesart genannt).
Bei `KtnAGO` und `OoeGO` („mindestens eine Woche … 24 Stunden vor der Sitzung“, „mindestens sieben Tage … vorher“) ist die
Stundenzählung eine vertretbare, aber unausgewiesene Lesart.

### 4. Klasse 1: Voraussetzung „ordnungsgemäß einberufen“ fehlt in `beschlussfaehig` (Steiermark, Oberösterreich, Salzburg)

Dateien `AustrianLawLean/StmkGO/Gemeinderat.lean` (`beschlussfaehig`), `AustrianLawLean/OoeGO/Gemeinderat.lean`
(`beschlussfaehig`), `AustrianLawLean/SbgGO/Gemeinderat.lean` (`beschlussfaehigRegel`).

§ 56 Abs 1 StmkGO: beschlussfähig, „wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung einberufen wurden (§ 51) und mindestens zwei
Drittel … anwesend sind“. § 50 Abs 1 OöGO: „wenn die Mitglieder (Ersatzmitglieder) ordnungsgemäß zur Sitzung eingeladen wurden und
wenigstens die Hälfte …“. § 31 Abs 1 SbgGO: „wenn sämtliche Mitglieder ordnungsgemäß einberufen und … wenigstens die Hälfte … anwesend
sind“. Alle drei Funktionen prüfen nur die Zahl und liefern `true`, obwohl der Text eine zweite Bedingung nennt; sie ist weder
Eingabe noch unter „Nicht modelliert“ ausgewiesen. Burgenland (`alleEingeladen`) und Kärnten (`vorsitzAnwesend`) zeigen, dass
das Muster im Projekt bekannt ist. `StmkGO` verknüpft die Einberufung immerhin über `vorlauf`, aber `beschlussfaehig` bleibt
ein Bool „beschlussfähig“, der bei fehlerhafter Ladung `true` sagt. Der Vergleich (`jede_regel_mindestens_haelfte`) ist davon
nur als Implikation betroffen und bleibt richtig. Außerdem fehlt für Salzburg § 31 Abs 1 Satz 2 (unbesetzte Mandate und
mehr als drei Monate ferngebliebene Mitglieder bleiben bei der erforderlichen Zahl außer Betracht) in „Nicht modelliert“.

### 5. Klasse 1: Burgenland `beschluss` liefert `.offen`, obwohl das Ergebnis feststeht

Datei `AustrianLawLean/BgldGO/Gemeinderat.lean`, `beschluss`.

Bei Gleichstand und `bescheid = .offen` gibt das Modell `.offen` aus, unabhängig von `vorsitzJa`. Hat der Vorsitz aber nicht
dafür gestimmt (`vorsitzJa = false`), ist der Antrag in beiden Lesarten abgelehnt (ohne Bescheid: „bei Stimmengleichheit gilt der
Antrag als abgelehnt“; mit Bescheid: „gilt als beschlossen, wofür der Vorsitzende gestimmt hat“). `beschluss 5 10 .offen false`
ergibt `.offen`, richtig wäre `.abgelehnt`. Das verletzt „feststehend schlägt offen“ (Abschnitt 3.2 AGENTS.md); das Beispiel
`beschluss 5 10 .offen true = .offen` zeigt nur den Fall `vorsitzJa = true`. Vorschlag: im Zweig `.offen` mit `vorsitzJa = false`
`.abgelehnt` liefern und beide Fälle als Beispiel bzw. Satz beweisen. Ein `Monoton`-Satz wäre hier nicht beweisbar exakt, weil
die Funktion zwei Verfeinerungen mit demselben Ausgang nicht erkennt.

### 6. Klasse 2: Vergleich `jede_regel_mindestens_haelfte`: Docstring sagt „reicht“, der Satz beweist „notwendig“; zwei Fälle sind Identitäten

Datei `AustrianLawLean/GemeindeOrdnung/Vergleich.lean`.

Der Docstring beginnt: „In allen sieben Ländern reicht zur Beschlussfähigkeit in der Regel mindestens die Hälfte der Mitglieder.“
„Reicht“ heißt hinreichend; das stimmt für Kärnten, Steiermark, Burgenland, Niederösterreich nicht (zwei Drittel nötig). Der Satz
beweist die Gegenrichtung: Beschlussfähig im Modell impliziert „mindestens die Hälfte anwesend“. Außerdem sind die Fälle
Oberösterreich und Salzburg `unfold …; exact h` (die Funktion ist `mindestensHaelfte`), also eine ausgewiesene Definitionsentfaltung,
und für Salzburg kennt § 31 Abs 3 SbgGO eine neuerliche Sitzung „ohne Rücksicht auf die Zahl der … Anwesenden“ (nicht
modelliert, im Kopf des Moduls genannt), sodass „in allen sieben Ländern“ nur für die jeweilige Regelsitzung gilt. Der Satz
gilt über die Modelle, nicht über die Gesetze; das sagt der Dateikopf, der Docstring formuliert es nicht so. Vorschlag: „Im Modell
setzt in allen sieben Ländern die Beschlussfähigkeit der Regelsitzung mindestens die Hälfte der Mitglieder voraus“.

### 7. Klasse 2: Vergleich `gleichstand_ohne_stimme_abgelehnt`: „in sieben Ländern“, bewiesen sind sechs, und „ohne Stimme“ trifft für Salzburg nicht zu

Datei `AustrianLawLean/GemeindeOrdnung/Vergleich.lean`.

Der Docstring beginnt mit „in sieben Ländern nie angenommen, außer dort, wo der Vorsitz ausdrücklich entscheidet“ und nennt dann
Burgenland und Salzburg als Ausnahmen. Der Satz hat sechs Konjunkte (Burgenland fehlt, mit Absicht, ohne Begründung im Satz), also
„in fünf Ländern ohne Vorsitz-Eingabe und in Salzburg mit `vorsitzJa = false`“. In Salzburg stimmt der Vorsitz nach § 35 Abs 1 immer
mit ab (zuletzt); `vorsitzJa = false` heißt „Vorsitz hat nicht dafür gestimmt“, nicht „ohne seine Stimme“. Dort ist der Ausgang
„abgelehnt“ gerade der Stichentscheid für „Nein“. Der Docstring von `SbgGO.gleichstand_ohne_vorsitz_abgelehnt` („die Entscheidung des
Vorsitzes gibt es dann nicht“) sagt dasselbe falsch. Dazu Befund 1 (Stimmzettel).

### 8. Klasse 2: Oberösterreich `beschlussfaehig_haelfte` beweist weniger, als Name und Befund sagen

Datei `AustrianLawLean/OoeGO/Gemeinderat.lean`.

Befund im Kopf: „Die Hälfte der Mitglieder reicht zur Beschlussfähigkeit (`beschlussfaehig_haelfte`)“. Der Satz heißt
`beschlussfaehig_haelfte`, sein Docstring lautet „Wer nach § 50 Abs 1 mit zwei Dritteln beschlussfähig wäre, ist es in Oberösterreich
erst recht“, und er beweist `mindestensZweiDrittel a m → beschlussfaehig a m`, also nur `zweiDrittel_stark_genug`. § 50 Abs 1 OöGO
kennt keine zwei Drittel; das „reicht“ der Hälfte zeigen nur die Beispiele (5 von 10, 4 von 10 nicht). Ein Allsatz
`beschlussfaehig a m = true ↔ m ≤ 2 * a` ist trivial (`Iff.rfl`) und wäre ehrlicher ausgewiesen; der gleichnamige Befund
sollte ihn nennen oder den Namen ändern.

### 9. Klasse 2: Satznamen und Befundtitel größer als der Beweis (mehrere Module)

* `NOeGO.Gemeinderat`: Befund „Enthaltung ist unzulässig (`beschluss_gleichstand_abgelehnt`)“; der Satz beweist nur den Gleichstand.
  § 51 Abs 2 („Eine Stimmenthaltung ist nicht zulässig“) ist im Modell überhaupt nicht abgebildet, es gibt keine Enthaltungs-Eingabe.
  Der Satz „Wer nicht zustimmt, stimmt gegen den Antrag“ im Befund ist eine eigene Wendung, nicht Wortlaut.
* `BgldGO.Gemeinderat.beschluss_gleichstand_bescheid` und `SbgGO.Gemeinderat.beschluss_stichentscheid`: Befunde „Gleichstand bei
  Bescheiden entscheidet der Vorsitz“ und „Der Vorsitz entscheidet die Stimmengleichheit“ sind Allaussagen, bewiesen ist je ein
  Zahlenbeispiel (5 von 10 bzw. 4 von 10 plus Vorsitz). Ein Satz über alle `n` ist einfach (`2 * n = anwesend`).
* `TirGO.Gemeinderat.beschlussfaehig_mehr_als_haelfte` beweist nur den Randfall `n` von `2n`; Docstring sagt „bei geradem
  Mitgliederstand“, der Name nicht. `StmkGO.Gemeinderat.beschlussfaehig_istStand` und `beschlussfaehig_aufgerundet` sind
  Zahlenbeispiele (`decide`) unter Satznamen, die wie Allsätze klingen; die Allaussage steht in
  `Beschluss.mindestensZweiDrittel_iff_aufgerundet`.
* `TirGO.Gemeinderat.rechtzeitig_fuenf_werktage` (Befund „Fünf Werktage, nicht Kalendertage“): `werktage` ist Eingabe, der Satz
  kann den Unterschied zu Kalendertagen nicht zeigen.
* `KtnAGO.Gemeinderat.zweite_sitzung_leichter` und `StmkGO…zweite_sitzung_leichter` sind in Ordnung (Allsätze mit
  Voraussetzung); `NOeGO.beschlussfaehig_zweidrittel` heißt nach der ersten Sitzung, beweist aber die zweite: Name unglücklich, Aussage mit
  `0 < m` korrekt ausgewiesen.

### 10. Klasse 3: Tirol „rechtzeitig, wenn“ ist als notwendige Bedingung modelliert

Datei `AustrianLawLean/TirGO/Gemeinderat.lean`, `rechtzeitigFestgestellt`, Befund „Fünf Werktage“.

§ 34 Abs 2 Satz 3: „Die Einladung ist rechtzeitig, wenn sie spätestens fünf Werktage vor dem Beginn der Sitzung beim Mitglied …
eingelangt ist.“ Nach dem Wortlaut nennt „wenn“ hier eine hinreichende Bedingung (Satz 1 verlangt „rechtzeitig“, Satz 3 sagt,
wann es sicher erfüllt ist). Der Name `…Festgestellt` schützt das `false`; der Befund aber („Die Einladung muss fünf Werktage vor der
Sitzung eingelangt sein“) und der Docstring des Satzes („der vierte nicht mehr“) lesen es als notwendig. Ob eine Einladung mit vier
Werktagen unrechtzeitig ist, sagt der Text nicht ausdrücklich (Lesart, nicht ausgewiesen).

### 11. Klasse 3: Kärnten `verlangenReicht` kennt nur das Viertel

Datei `AustrianLawLean/KtnAGO/Gemeinderat.lean`, `verlangenReicht`.

§ 35 Abs 1 Satz 2: Pflicht zur Einberufung, wenn „ein Mitglied des Gemeindevorstandes oder wenigstens ein Viertel der Mitglieder des
Gemeinderates“ verlangt. `verlangenReicht 1 100 = false` sagt damit „nein“ auch dann, wenn die eine Person ein Mitglied des
Gemeindevorstandes ist. Der Docstring und „Nicht modelliert“ nennen die Auslassung; der Ergebnistyp ist trotzdem Bool ohne
Feststehend-/Festgestellt-Namen. Vorschlag: Eingabe `vorstandsmitglied : Bool` oder Umbenennung in `viertelErreicht`.

### 12. Klasse 3: Dringlichkeit, Einvernehmen und Vorstandsbeschluss in einer `offen`-Wertung vermischt

Dateien `KtnAGO`, `StmkGO`, `OoeGO`, `SbgGO` (`vorlauf`).

Kärnten und Oberösterreich: „dringende Fälle“ sind eine Wertung. Steiermark (§ 51 Abs 4 Satz 3): ein Beschluss des Gemeindevorstandes
(Tatsache) bei „besonderer Dringlichkeit“ (Wertung). Salzburg (§ 30 Abs 4): „Einvernehmen mit den Mitgliedern der Gemeindevorstehung“
(Tatsache) bei „besonderer Dringlichkeit“ (Wertung). Das Modell gibt für alle den ganzen Bereich zwischen Mindestfrist und Regelfrist
als `.offen` aus, ohne Eingaben. Das ist ehrlich, aber Tat- und Rechtsfrage sind nicht getrennt („Eine Wertung steht je Merkmal“),
und die Tatsachen (Beschluss liegt vor, Einvernehmen liegt vor) kann das Modell nicht eingeben. In `SbgGO` widerspricht der
Befund dem Code: „das Einvernehmen … ist eine Tatsache, die das Modell nicht feststellt; ohne sie gilt die Woche“, doch
`vorlauf 100` ist `.offen`, nicht `.nein`.

### 13. Klasse 3: Niederösterreich `vorlauf` ist ohne Heilung nie `.ja`

Datei `AustrianLawLean/NOeGO/Gemeinderat.lean`, `vorlauf`.

`vorlauf 1000 false = .offen` (mehr als 41 Tage), `.ja` gibt es nur bei `geheilt = true`. Die Verschiebung nach § 45 Abs 3 Satz 2
(Stichtag auf Samstag, Sonn- oder Feiertag) ist eine Kalenderfrage; die Regel „Fristen nie von Hand rechnen“ verlangt den Baustein
mit Kalender statt eines pauschalen `.offen`. Ein Vorlauf, der jede denkbare Verschiebung übersteigt, ist feststehend rechtzeitig.
Die Nicht-Leerheit (jeder Ausgang erreichbar ohne den Sonderparameter Heilung) ist nicht erfüllt. Der Kopf sagt das offen
(„deshalb `offen` und nicht `ja`“), die Lösung wäre ein Datums- oder Wochentag-Parameter. Das Beispiel
`frage_noe_fuenf_tage_samstag` (Befund 2) und der Docstring „120 Stunden sind es noch nicht sicher“ hängen daran.

### 14. Klasse 3: Burgenland, Stimmrecht und Vorsitz bei Gleichstand; falsche Absatzverweise in „Nicht modelliert“

Datei `AustrianLawLean/BgldGO/Gemeinderat.lean`.

§ 42 Abs 1 BglGO: „Der Vorsitzende stimmt zuletzt ab“; „Einem Bürgermeister gemäß § 17 Abs. 4a kommt kein Stimmrecht im Gemeinderat zu.
Dieser hat sich bei Entscheidungen, die die Erlassung von Bescheiden zum Gegenstand haben, gemäß § 30 vertreten zu lassen.“ Für den
Stichentscheid bei Bescheiden heißt das: Hat der Vorsitz kein Stimmrecht, gibt es kein „wofür der Vorsitzende gestimmt hat“ in dieser
Person; die Vertretung nach § 30 entscheidet. Das steht nirgends im Modell. In „Nicht modelliert“ steht „§ 42 Abs 3 und 4 (Stimmzettel,
Vertretung nach § 30, Stimmrecht der Mitglieder nach § 17a)“, aber § 42 hat nur die Abs 1 bis 3; der Stimmzettel steht in Abs 2, die
Vertretung nach § 30 und § 17 Abs 4a in Abs 1 (Sätze 9 und 10). Der Verweis ist zu korrigieren, die Auslassung gehört genau dort
hin, wo der Leser `vorsitzJa` liest.

### 15. Klasse 3: Fehlende Marken unter „Nicht modelliert“ und keine Prüfung unmöglicher Eingaben

* `StmkGO`: § 57 Abs 7 („Der Bürgermeister stimmt nur dann mit, wenn er Mitglied des Gemeinderates ist“) betrifft, wer zu den
  „anwesenden Stimmberechtigten“ zählt, und fehlt in der Liste (es steht nur § 57 Abs 2 bis 4).
* `SbgGO`: § 30 Abs 1 Satz 2 (Frist „spätestens … für einen Tag in den nächsten zwei Wochen“) fehlt in der Liste (nur Satz 1 und Abs 2).
* `TirGO`: § 34 Abs 1 Satz 2 und 3 (Einberufung „innerhalb einer Woche“, Beginn „innerhalb von zwei Wochen“) fehlen in der Liste
  (genannt ist nur der erste Satz).
* `NOeGO`: § 48 Abs 3 (ausdrücklicher Hinweis bei der zweiten Einberufung) und § 48 Abs 2 Satz 1 (zweite Sitzung setzt die zweite
  Berufung und das Nichterscheinen voraus) sind nicht ausgewiesen; das Modell nimmt `beschlussfaehigZweiteSitzung` als freie
  Funktion.
* Keine der Funktionen prüft Unmögliches: `ja > anwesend` ist nicht ausgeschlossen. In `SbgGO.beschluss` ergibt
  `ja = anwesend` mit `vorsitzJa = true` eine Zustimmung von `anwesend + 1`. Die Regel „Unmögliche Eingaben fängt das Modell ab“
  gilt hier nicht. Für `SbgGO` ist dazu `ja + 1 ≤ anwesend` bei `vorsitzJa = true` eine nötige Voraussetzung der Sätze.

### 16. Klasse 3: Frage `frage_ooe_vierundzwanzig_stunden` widerspricht ihrer Antwort

Datei `AustrianLawLean/Fragen/Gemeinderat.lean`.

Die Frage lautet „Ist das ohne Dringlichkeit rechtzeitig?“, die Antwort „Offen, denn 24 Stunden gelten nur in besonders dringenden
Fällen“. Ohne Dringlichkeit wäre die Antwort nach § 45 Abs 3 OöGO „Nein“; „offen“ gilt nur, wenn die Dringlichkeit nicht feststeht.
Die Frage sollte „Ist das rechtzeitig, wenn nichts zur Dringlichkeit feststeht?“ lauten.

### 17. Klasse 4: Kärnten, „Gleichstand“ ist im Text nicht geregelt, die Zuordnung im Kopf von `Beschluss.lean` ist falsch

Datei `AustrianLawLean/GemeindeOrdnung/Beschluss.lean` (Dateikopf), `AustrianLawLean/KtnAGO/Gemeinderat.lean`.

Der Kopf nennt „KtnAGO § 39 Abs 2“ als eine der Stellen, die „den Gleichstand regeln“. § 39 Abs 2 K-AGO regelt nur die Stimmenthaltung
(„… gelten als Ablehnung“). Gleichstand ist in Kärnten nicht ausdrücklich geregelt; „abgelehnt“ folgt aus „einfache Mehrheit der …
anwesenden Mitglieder“ zusammen mit Abs 2 und der Lesart „mehr als die Hälfte“. Das Ergebnis ist in beiden naheliegenden Lesarten
dasselbe, die Quellenzuordnung im Kopf und im Befund „Gleichstand ist nie angenommen“ ist trotzdem zu berichtigen
(Lesart nennen).

### 18. Klasse 4: Wortlaut und Einzelnes

* „BglGO“ in `BgldGO/Gemeinderat.lean` (Modultabelle) und in `Fragen/Gemeinderat.lean` (zweimal); sonst „BgldGO“/„Bgld. GO“.
* `KtnAGO`: Kopfzitat „Satz 3 und 4“ bei § 35 Abs 1 meint nur Satz 3 („Die Sitzung ist innerhalb von drei Wochen anzuberaumen“).
  Das Beispiel zur zweiten Sitzung sagt im Docstring „bei sechs von zehn … bei vier nicht“, rechnet aber mit 5 und 4.
* `OoeGO`: „Nicht modelliert“ nennt „§ 45 Abs 3 Satz 2 bis 4“; Abs 3 hat nur zwei Sätze. Abs 4 (Kundmachung sieben Tage, in
  besonders dringenden Fällen 24 Stunden) hat eine eigene Frist und ist als Auslassung genannt, aber nicht als Frist.
* `BgldGO.beschlussfaehigZweiteSitzung`: Docstring „neue Sitzung nach einem Verlangen“; § 41 Abs 2 Satz 1 knüpft an die
  Beschlussunfähigkeit des ordnungsgemäß einberufenen Gemeinderates an, das Verlangen eines Viertels (Satz 2) macht die Einberufung zur Pflicht.
* `Beschluss.lean`: Der Kopf nennt als Beispiel für `offen` „eine Dringlichkeit oder eine Einvernehmen-Frage“; diese stehen in den
  Modulen als `Wertung` in `vorlauf`, `Ergebnis.offen` wird nur von `BgldGO.beschluss` verwendet. `vorlaufReicht` wird nirgends
  verwendet (nur ein Beispiel).
* Im Kopf von `Beschluss.lean` trägt `mehrAlsHaelfte` die Annahme „Enthaltung zählt als Nein“ nur für Kärnten, Steiermark, Tirol,
  Burgenland, Oberösterreich und Salzburg; für Niederösterreich ist die Enthaltung unzulässig (Befund 9).

## Geprüft ohne Befund

* `Beschluss.mindestensZweiDrittel` (`2 * m ≤ 3 * a`), `mindestensHaelfte`, `mehrAlsHaelfteDerMitglieder`, `mindestensEinTeil`
  (`m ≤ k * n`): Richtungen und Randfälle stimmen; `mindestensZweiDrittel_iff_aufgerundet` ist mit `(2m + 2) / 3 = ⌈2m/3⌉` richtig
  (10 Mitglieder: 7; 7 Mitglieder: 5; 9 Mitglieder: 6), und § 56 Abs 3 StmkGO („jede sich ergebende Teilzahl nach oben aufzurunden“)
  trifft auch die Hälfte (`mindestensHaelfte` ist `⌈m/2⌉`).
* `mehrAlsHaelfte ja anwesend` (`2 * ja > anwesend`) deckt „mehr als die Hälfte der anwesenden Mitglieder“ in Niederösterreich,
  Oberösterreich und Salzburg und in der Lesart „einfache Mehrheit der anwesenden Mitglieder mit Enthaltung = Ablehnung“ in Kärnten, Steiermark,
  Tirol, Burgenland; `mehrAlsHaelfte_gleichstand_abgelehnt` und alle `beschluss_gleichstand_abgelehnt` sind richtig bewiesen.
* Beschlussfähigkeitsschwellen: Kärnten zwei Drittel mit Vorsitz, zweite Sitzung Hälfte mit Vorsitz (§ 37 Abs 1 und 2); Steiermark zwei Drittel
  Ist-Stand, zweite Sitzung Hälfte (§ 56 Abs 1 und 2); Tirol mehr als die Hälfte (§ 44); Burgenland zwei Drittel mit Ladung, zweite Sitzung Hälfte
  (§ 41); Niederösterreich zwei Drittel, zweite Sitzung mehr als die Hälfte (§ 48); Oberösterreich Hälfte (§ 50); Salzburg Hälfte, zwei Drittel für
  die vier Sonderfälle (§ 31 Abs 1 und 2). `zweite_sitzung_leichter` (Kärnten, Steiermark) und `beschlussfaehig_zweidrittel` (Niederösterreich,
  mit `0 < m`) sind in Ordnung; die Behauptung im Befund von `OoeGO`, Oberösterreich und Salzburg hätten zusammen die niedrigste Regelschwelle und Tirol
  verlange „mehr als die Hälfte“, trifft zu.
* Antragsschwellen: Kärnten Viertel (§ 35 Abs 1), Steiermark Drittel (§ 51 Abs 4), Tirol Drittel (§ 34 Abs 1), Burgenland Viertel (§ 36 Abs 2),
  Niederösterreich Drittel (§ 45 Abs 2), Oberösterreich Viertel (§ 45 Abs 2), Salzburg Viertel (§ 30 Abs 1).
* Vorlauf: Kärnten (168/24 Stunden, `vorlauf_grenze_dringlich`, `vorlauf_woche`), Steiermark (168/48), Oberösterreich (168/24), Salzburg (168/72)
  stimmen mit den Zahlen im Text überein (Einheitenfrage: Befund 3); Burgenland „achter Tag“ und Niederösterreich „fünfter Tag“ sind als Zahlen richtig
  gelesen.
* Burgenland: Heilung durch rechtzeitiges Erscheinen (§ 41 Abs 1 Satz 2) und die Bescheid-Regel bei Gleichstand (§ 42 Abs 1) sind richtig
  gelesen; `beschluss_gleichstand_ohne_bescheid` gilt für alle `n` und `v`; die Lesart „abgelehnt, wenn weniger als die Hälfte“ vor dem
  Gleichstandszweig ist richtig.
* Salzburg: Die Rechnung `zustimmung`/`2 * zustimmung = anwesend` entspricht für offene Abstimmung § 35 Abs 1 (Vorsitz stimmt zuletzt, „dadurch“
  entstandene Gleichheit); `gleichstand_ohne_vorsitz_abgelehnt` ist für `vorsitzJa = false` richtig bewiesen (Befund 7 nur zur Beschreibung).
* Steiermark: Befund „Die Mitgliederzahl ist der Ist-Stand“ entspricht § 56 Abs 1 Satz 2; `beschlussfaehig 6 9` und `6 10` stimmen.
* Dokumentnummern der Kopfzitate (`LKT…`, `LST…`, `LTI…`, `LBG…`, `LNO…`, `LOO…`, `LSB…`) stimmen mit den Abrufen überein, die Fassung
  21. Dezember 2026 ebenso; die wörtlichen Zitate (Stichproben § 35, 37, 39 K-AGO; § 51, 56, 57 StmkGO; § 34, 44, 45 TirGO;
  § 36, 41, 42 BglGO; § 45, 48, 51 NÖ GO; § 45, 50, 51 OöGO; § 30, 31, 35 SbgGO) stehen so im Text.
* Die Antworten der Fragen `frage_ktn_einladung_montag`, `frage_ktn_neun_von_vierzehn`, `frage_stmk_sechs_von_zehn`, `frage_stmk_gleichstand`,
  `frage_tir_fuenf_werktage`, `frage_tir_acht_von_vierzehn`, `frage_bgld_sieben_tage`, `frage_bgld_bescheid_vorsitz`, `frage_noe_vier_tage`,
  `frage_ooe_fuenfzig_von_hundert`, `frage_sbg_zwei_tage` entsprechen dem Gesetzestext (Salzburg-Frage zum Stichentscheid: siehe Befund 1).
* Die Bezeichnung „Gemeindevertretung“ in Salzburg ist durchgehend gewahrt; die Module tragen keine Rechtsprechungszitate und erklären das ausdrücklich
  („Abfrage nicht durchgeführt“); `## Rechtsprechung` ist daher nichts zu prüfen.
* `KtnAGO.zweite_sitzung_ohne_vorsitz`, `beschluss_ohne_mehrheit`, `SbgGO.sonderfall_schwerer` sind richtig und als Allsätze bewiesen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Salzburg Stichentscheid | Befund, Vergleich und Frage auf offene Abstimmung eingeschränkt; Stimmzettel (§ 35 Abs 2 Satz 2) im Kopf und in „Nicht modelliert“ genannt. Keine Eingabe ergänzt (Vorschlag „stimmzettel“ nicht übernommen, offen). |
| 2 Frage Samstag NÖ | Frage umgeschrieben (Sitzung Donnerstag, Einladung Samstag, Stichtag Samstag); Antwort „offen“ begründet. |
| 3 Einheit Stunden | Burgenland und Niederösterreich in Kalendertagen (`tage`), Sätze und Fragen angepasst. Stmk/Ktn/Ooe/Sbg behalten Stunden; Lesart im Kopf der Module. |
| 4 „ordnungsgemäß einberufen“ | Eingabe `ordnungsgemaess` in Stmk `beschlussfaehig`, Ooe `beschlussfaehig`, Sbg `beschlussfaehigRegel`/`beschlussfaehigSonderfall`; Sätze und Vergleich angepasst. |
| 5 Burgenland `.offen` bei Gleichstand | `.offen` mit `vorsitzJa = false` liefert jetzt `.abgelehnt` (Bescheid-Wertung `offen`, Vorsitz nein). |
| 6 Vergleich „reicht“ | Docstring auf notwendige Bedingung umgeschrieben (Modell, Regelsitzung). |
| 7 Vergleich sieben/sechs | Docstring korrigiert: sechs Gesetze, Burgenland ausgenommen; Salzburg mit `vorsitzJa = false`. |
| 8 Oö `beschlussfaehig_haelfte` | Satz ersetzt durch `beschlussfaehig_genau_haelfte` (Äquivalenz `m ≤ 2a`), Befund angepasst. |
| 9 Namen größer als Beweis | teilweise: Sbg- und Bgld-Befunde eingeschränkt; Namen „zweite_sitzung_leichter“ u. a. bleiben, Zahlenbeispiele nicht umbenannt (offen). |
| 10 Tirol „wenn“ | nicht geändert: Lesart (hinreichend oder notwendig) ist im Text nicht ausdrücklich; offen, in PR.md. |
| 11 Ktn `verlangenReicht` | umbenannt in `viertelErreicht`; Vorstandsmitglied nicht modelliert (Kopf). |
| 12 Dringlichkeit/Einvernehmen | nicht getrennt (keine Tatsacheneingabe); Befund Sbg korrigiert auf die tatsächliche Wertung `offen`. offen. |
| 13 NÖ `vorlauf` ohne Heilung nie `.ja` | `vorlauf` (Tage) bleibt ohne Kalender; dazu `vorlaufDatum` mit `Fristende.rueckVerschiebeP` und dem Feiertagskalender des ARG (Bericht `reviews/2026-12-21-gemeinderat-sieben-laender-pr.md`). |
| 14 Burgenland Stimmrecht/Vertretung | Verweis in „Nicht modelliert“ berichtigt (§ 42 Abs 1 Satz 9 und 10, Abs 2, Abs 3); wer bei fehlendem Stimmrecht des Vorsitzes den Ausschlag gibt, bleibt nicht modelliert. |
| 15 Marken unter „Nicht modelliert“ | ergänzt (Stmk § 57 Abs 7, Sbg § 30 Abs 1 Satz 2, Tirol § 34 Abs 1 Satz 2 und 3, NÖ § 48 Abs 2 Satz 1 und Abs 3); `beschluss` gibt bei mehr Zustimmungen als Anwesenden `offen`, `beschlussfaehig*` und `verlangenReicht` prüfen das nicht (offen). |
| 16 Frage OÖ 24 Stunden | Frage auf 23 Stunden ohne Dringlichkeit umgestellt (Antwort „Nein“ passt). |
| 17 Ktn § 39 Gleichstand | Kopf korrigiert: § 39 Abs 2 regelt nur die Enthaltung; Gleichstand als Lesart benannt. |
| 18 Wortlaut | „BglGO“ auf „BgldGO“ korrigiert; Kopfzitat Kärnten (Satz 3), Oö (Abs 3 Satz 2, § 51 Abs 2 Satz 3) und Beispiel zur zweiten Sitzung berichtigt; `vorlaufReicht` bleibt als Baustein mit Beispiel. |
