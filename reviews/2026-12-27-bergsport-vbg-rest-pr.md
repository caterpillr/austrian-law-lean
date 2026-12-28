# Review (zweite Lesung): Vorarlberger Bergführergesetz, Vertiefung, 27. 12. 2026

Unabhängige Gegenprüfung (keine Rechtsauskunft). Zuerst Gesetzestext, Fragen ohne Antworten und Signaturen mit eigenen Antworten
und Grenztagen, dann die Module, zuletzt das erste Review (`reviews/2026-12-27-bergsport-vbg-rest.md`) und seine Erledigung. Nichts
gebaut. Das Kärntner Schischulgesetz ist nicht Teil des Beitrags.

**Funde: Klasse 1: 0, Klasse 2: 5, Klasse 3: 5, Klasse 4: 6.**

Die Grenztage stimmen mit der eigenen Rechnung (§ 11 Abs 4: 2./3. 3. 2026; § 21 Abs 4 Vortag, selber Tag; § 21 Abs 5 zweiter
Jahrestag; § 42 Abs 4 17./18. 3.; § 42 Abs 6 5./6. 6. 2026; § 44 Abs 3; § 39 vierter Jahrestag). Die Buchstaben d bis h, k und l in
`Strafen.genannt` stimmen Pflicht für Pflicht mit § 46 Abs 1 überein.

## Klasse 1: falsches Ergebnis

Keine.

## Klasse 2: Aussage falsch, überzogen oder Voraussetzung fehlt

| Nr. | Datei, Deklaration | Wortlaut | Fund | Vorschlag |
|---|---|---|---|---|
| 2.1 | `VbgBergfG/Ausflugsverkehr.lean`, Docstring `bescheidRechtzeitig`, Lesart „bis zur Entscheidung des Bergführerverbandes“ | § 21 Abs 4: „Die Landesregierung ist über das Ergebnis der Prüfung unverzüglich zu informieren. Falls ein wesentlicher Unterschied besteht …, hat sie dies spätestens innerhalb eines Monats nach Einlangen der vollständigen Anzeige beim Bergführerverband mit Bescheid festzustellen.“ | „sie“ ist die Landesregierung (der Bergführerverband wäre „er“). Das Modell sagt, der Bergführerverband stelle mit Bescheid fest: falsche Behörde. Der Verband prüft nur. | In Docstring und Lesart „die Landesregierung“; die Frist läuft ab Einlangen beim Verband. |
| 2.2 | `VbgBergfG/Geltungsbereich.lean`, Befund „Haftpflicht entscheidet“, `verein_ohne_versicherung`, Docstring `ausgenommen` | § 1 Abs 2 lit j: „das Führen, Begleiten und Unterrichten auf leicht begehbaren Spazier- und Wanderwegen“ (ohne Haftpflicht) | „Ein Verein, der ohne Haftpflichtversicherung führt, ist nicht ausgenommen“ ist falsch: Auf leicht begehbaren Wegen (lit j) oder an Wänden nach lit k ist er ausgenommen. `ausgenommen` prüft nur den angerufenen Buchstaben, sein `nein` wird als „nicht ausgenommen“ ausgegeben. | Befund: „ist nicht **nach lit f** ausgenommen“; Docstring: „Ist die Tätigkeit nach dem angerufenen Buchstaben ausgenommen? `nein` schließt andere Buchstaben nicht aus.“ |
| 2.3 | `VbgBergfG/Geltungsbereich.lean`, `Ausnahme.hoehlenfuehrer` | lit g: „das Führen, Begleiten und Unterrichten **in und auf dem Weg zu Höhlen** durch befugte Höhlenführer“ | Die Ortsvoraussetzung ist weder Eingabe noch ausgewiesen („ob befugte Höhlenführer führen“). Ein befugter, versicherter Höhlenführer auf einer beliebigen Bergtour ergibt `ja`. | Eingabe `inOderZurHoehle : Bool` (sonst `nein`), ein Beispiel; Doc-Text ergänzen. |
| 2.4 | `VbgBergfG/Strafen.lean`, `genannt .lehrkraft .p34Abs3` (Rest zu Fund 2.1 des ersten Reviews) | § 46 Abs 1 lit n: „als Bergführer, Canyoning-Führer, Sportkletterlehrer, Wanderführer oder Betreiber einer Schule … im Ausflugsverkehr einer Verpflichtung nach den §§ 21 Abs. 7, 23 Abs. 6 oder 34 Abs. 3 nicht entspricht“; § 34 Abs 3: „Der Betreiber und die **Lehrkräfte** im Ausflugsverkehr sind verpflichtet, sich … auszuweisen.“ | `strafbar … .lehrkraft .p34Abs3 = some .nein`. Lehrkräfte einer auswärtigen Schule sind Führer oder Wanderführer (§ 34 Abs 1) und können unter lit n fallen. Für die Führerrolle sagt das Modell `offen`, für die Lehrkraft „straflos“. | `.lehrkraft`, `.p34Abs3` => `.offen` (oder Rolle „Lehrkraft im Ausflugsverkehr“); Satz dazu. |
| 2.5 | `VbgBergfG/Anerkennung.lean`, `anerkennungBesteht`; `Fragen.frage_eignungspruefung_versaeumt` | § 11 Abs 4: „ist die Anerkennung unter der auflösenden Bedingung **auszusprechen**, dass sie erlischt, wenn …“ | Die Bedingung wirkt durch den Bescheid. Dass er sie ausspricht, ist weder Eingabe noch ausgewiesene Annahme. Die Frage nennt zudem eine „Auflage“, was etwas anderes ist als eine auflösende Bedingung. | Annahme in Docstring und „Lesarten“ („Der Bescheid spricht die Bedingung aus“); Frage: „unter der Bedingung anerkannt, dass ich eine Eignungsprüfung ablege“. |

## Klasse 3: kleinere Ungenauigkeit

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `Fragen.frage_sicherheit_lehrkraft`, `Strafen` | § 30 Abs 1: „**Für die Erteilung von Unterricht** gelten sinngemäß … § 14“. lit l verweist auf „§ 30 Abs. 1 in Verbindung mit …“. Beim bloßen Führen für die Schule trifft die Lehrkraft diese Pflicht über § 30 Abs 1 nicht. Die Antwort „Ja“ und die Frage lassen den Unterricht weg. | Frage: „beim Unterrichten“; dasselbe in Befund und Docstring („beim Unterricht“). |
| 3.2 | `Fragen.frage_obfrau` | „Kann eine Wanderführerin … Obfrau werden? Nein.“ § 40 Abs 2 sperrt nicht die Wanderführerin, die auch Bergführerin ist. Der Satz prüft außerdem den ganzen Ausschuss und kennt je Person nur eine Gruppe. | „Als Wanderführerin allein nicht. Ist sie auch Bergführerin, schon.“ |
| 3.3 | `Fragen.frage_gastfuehrer_eu` | „Nein“ gilt nur, wenn er sich auf lit b stützt. Nach der eigenen Lesart braucht ein nach Abs 3 fachlich Befähigter (lit a) keine Anzeige. | „Nein, außer er ist auch nach Vorarlberger Maßstäben befähigt (lit a).“ |
| 3.4 | `VbgBergfG/Fuehrerpflichten.lean`, `persoenlicheArbeitspflicht` (Erledigung zu 3.8 des ersten Reviews) | Die Identität ist durch eine Konstante ersetzt: `true` für jede Führerart (AGENTS.md: Konstante ist kein Modell). Die VwGH-Stelle bestätigt nur § 13 Abs 3 und ist kein Rechtsprechungssatz. | Als `gilt … .persoenlichFuehren` führen (existiert bereits), VwGH als Quelle im Kopf; die Frage darauf stützen. |
| 3.5 | `VbgBergfG/Fuehrerpflichten.lean`, `ablehnen` | `some .nein` auf „Muss die Führung abgelehnt werden?“, obwohl § 13 Abs 1 Satz 1 („darf Aufträge nur entsprechend seinem Können und seiner körperlichen Verfassung übernehmen“) einen weiteren Grund gibt, der nicht gerechnet ist. | Docstring: „nach § 13 Abs 1 Satz 2“. |

## Klasse 4: Prosa, Abdeckung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | `Fragen/BergsportVorarlbergRest.lean` | Keine Antwort nennt Vorarlberg; mehrere Fragen auch nicht (schlechte Ausrüstung, Abbruch, Vertretung, „Schule für Wandern“, gemeinsame Bewilligung, Wahl). Werkzeugsprache („im Modell“), Ich-Form in der Antwort („Nein, ich kann abbrechen“), „lit a“ ohne Paragraph, „Unionsqualifikation“. | Antworten wie „Nein. In Vorarlberg dürfen Sie abbrechen, müssen aber nicht (§ 14 Abs 2)“; „Kostet das eine Strafe?“ statt „Droht mir die Strafe des § 46?“. |
| 4.2 | Modultabellen und Befunde in `Anerkennung`, `Verband`, `Ausflugsverkehr` | `anpassungslehrgang_offen`, `verzicht_offen`, `aufsicht_wirkungsbereich`, `lit_a_ohne_anzeige` entfalten nur die eigene Definition, stehen aber als Schlüsselsatz bzw. Befund, ohne Kennzeichnung. | Im Docstring ausweisen; in der Tabelle Grenzsätze nennen (`vier_jahre`, `wahlantrag_grenzen`, `anzeige_erneuern_grenze`). |
| 4.3 | `VbgBergfG/SchulBetrieb.lean`, Titel | Nennt § 33 Abs 1 (Verzicht); keine Deklaration setzt ihn um, `Schulen.lean` führt ihn als nicht modelliert. | Titel: „§ 33 Abs 4“, unter „Nicht modelliert“ ergänzen. |
| 4.4 | `Anerkennung`, „Nicht modelliert“; Prüfblatt §§ 5 bis 7 und § 9 (Rest zu 4.7) | §§ 5 bis 7 Abs 2 („Zur … sind Personen zuzulassen, die an einer Ausbildung nach § 9 teilgenommen haben“, Versagung mit Bescheid) und § 9 Abs 3 (Zulassung zum Kurs) sind Zulassungsregeln, nicht nur Prüfungsstoff oder Verordnung. Weiterhin als „Prüfungsgegenstände“ bzw. ohne Wirkung geführt. § 10 Abs 4 (nur die nicht anerkannten Gegenstände nachholen) ebenso. | Als nicht modellierte Zulassungsregeln ausweisen. § 32 (Lehrstoff) ist zu Recht Katalog. |
| 4.5 | `VbgBergfG/Anerkennung.lean`, Lesarten | Für das Fristende einer Bedingung im Bescheid wird nur § 902 Abs 2 ABGB genannt; näher läge § 32 Abs 2 AVG. Ergebnis gleich. | Fundstelle ergänzen. |
| 4.6 | `site/altersgrenzen.md` (auch `fristen.md`, `meldepflichten.md`) | Bisher nur Wanderführer 18. Es fehlen 18 Jahre für die Konzession (§ 4 Abs 1 lit b) und 17 Jahre für Anwärter (§ 20 Abs 1 lit b), beide aus früheren Modulen. Fortbildung alle drei Jahre (§ 17) und Anzeige alle zwei Jahre (§ 21 Abs 5) sind nur berufsbezogen, Zeile freiwillig. `betraege.md`: nichts fehlt. | Zwei Zeilen in `altersgrenzen.md`. |

## Erledigung des ersten Reviews

1.1, 1.2, 2.2 bis 2.8, 3.1 bis 3.7 und 4.1 bis 4.6 sind im Code bzw. Kopftext nachvollzogen. Offen bleiben Reste: 2.1 (hier 2.4),
3.8 (hier 3.4), 4.7 (hier 4.4); 4.2 bis auf den Titel (hier 4.3).

## Rechtsprechung

Wiederholt (`ris_gate.py tools/ris.py judikatur --suchworte "Bergführergesetz UND Vorarlberg" --entscheidungstexte`): VwGH 1
(Ra 2024/08/0138), LVwG 1 (LVwG-1-1062/2024-R22), wie im Prüfblatt angegeben.

## Erledigung

| Nr. | Was geschehen ist |
|---|---|
| 2.1 | Docstring von `bescheidRechtzeitig` und Lesart: Den Bescheid erlässt die Landesregierung. |
| 2.2 | Befund und Docstring: `ausgenommen` prüft nur den angerufenen Buchstaben; ohne Haftpflicht keine Ausnahme nach lit f, lit j und k bleiben möglich. |
| 2.3 | `Ausnahme.hoehlenfuehrer` hat die Eingabe `inOderZurHoehle`; sonst `nein`, mit Beispiel. |
| 2.4 | `genannt .lehrkraft .p34Abs3` ist `offen`, mit Beispiel und Lesart. |
| 2.5 | Annahme, dass der Bescheid die auflösende Bedingung ausspricht, in Docstring und Lesarten; Frage neu („unter der Bedingung“). |
| 3.1 | Frage, Antwort und Befund nennen den Unterricht (§ 30 Abs 1). |
| 3.2 | Antwort: als Wanderführerin allein nicht; als Bergführerin nicht deshalb ausgeschlossen. |
| 3.3 | Antwort nennt die Ausnahme bei Befähigung nach Vorarlberger Maßstäben. |
| 3.4 | `persoenlicheArbeitspflicht` und ihr Satz sind entfernt; die Frage stützt sich auf `gilt … .persoenlichFuehren`, der VwGH bleibt Quelle im Kopf. |
| 3.5 | Docstring: `ablehnen` gilt für § 13 Abs 1 Satz 2, Satz 1 ist nicht gerechnet. |
| 4.1 | Alle Fragen und Antworten neu: Vorarlberg genannt, ohne Ich-Form in den Antworten und ohne Werkzeugsprache. |
| 4.2 | Die vier Sätze sind als Entfaltung der Definition gekennzeichnet; in den Modultabellen stehen Grenzsätze. |
| 4.3 | Titel nennt nur § 33 Abs 4; Abs 1 steht unter „Nicht modelliert“. |
| 4.4 | Zulassungsregeln der §§ 5 bis 7, 9 und 10 Abs 4 sind als nicht gerechnet ausgewiesen. |
| 4.5 | § 32 Abs 2 AVG ergänzt. |
| 4.6 | `site/altersgrenzen.md`: Zeilen für Anwärter (17) und Konzession (18), mit Sätzen in `Altersgrenzen.Uebersicht`. Die freiwilligen Zeilen zu Fristen sind nicht ergänzt (nur berufsbezogen). |
