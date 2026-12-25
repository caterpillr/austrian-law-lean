# Review: Sammlungsgesetze, Ausnahmen und Strafen (Teil a: Steiermark, Salzburg, Tirol)

Stand: 25. Dezember 2026. Geprüft: `AustrianLawLean/{StmkSG,SbgSG,TirSG}/Pflichten.lean`, die Teile Steiermark, Salzburg, Tirol von
`AustrianLawLean/Fragen/SammlungenPflichten.lean`, dazu die bestehenden Module `Sammlung.lean` der drei Länder. Zuerst wurden nur
die Gesetzestexte (Fassung vom 25. 12. 2026) und die Signaturen gelesen und die Antworten selbst bestimmt, dann der Code.
Keine Rechtsauskunft.

## Ergebnis

Die Beträge (218 €, 220 €, 730 €), Höchstdauern (14 und 28 Tage), Fassungsdaten mit Vortag, Zuständigkeiten (§ 9 StmkSG, § 5 TirSG),
Ausnahmekataloge (§ 3 StmkSG, § 3 Abs 1 SbgSG, § 3 TirSG), Übergangsregeln (§ 11 Stmk und Tir), „ist zu widerrufen“ (Stmk) gegen
„kann“ (Tirol) und die Antworten der Fragen stimmen mit dem Wortlaut überein. Zwei Funktionen geben für einen denkbaren Sachverhalt
das falsche Ergebnis (F1, F2).

Die vier Module (mit Fragen) bauen mit `--wfail`. `python3 tools/module_erzeugen.py --pruefen` meldet `AustrianLawLean.lean` und
`site/module.md` noch als veraltet (die neuen Module fehlen); vor dem Commit erzeugen.

## Befunde

Klasse 1: falsches Ergebnis. Klasse 2: Behauptung weiter als Modell oder Gesetz. Klasse 3: kleinere Modellschwäche. Klasse 4: Prosa.

| Nr | Klasse | Datei, Deklaration | Befund | Vorschlag |
|---|---|---|---|---|
| F1 | 1 | `StmkSG/Pflichten`, `Unterlagen`, `unterlagenErfuellt` | § 5 Abs 5 Satz 1 verlangt die Angaben nur von Sammellisten. Die Struktur hat kein Feld dafür, ob Listen verwendet werden. Eine reine Büchsensammlung (§ 5 Abs 1 Z 4) mit plombierter Büchse ergibt `⟨false, false, false, false, false, true, true⟩ = false`, obwohl § 5 Abs 5 erfüllt ist (nachgerechnet). | Feld `listen`; Listenangaben nur dann prüfen, wie bei `buechsen`. Beispiel mit reiner Büchsensammlung. |
| F2 | 1 | `SbgSG/Pflichten`, `NichtOeffentlich.betriebsintern`, `keinOeffentlichesSammeln` | § 2 Abs 3 nennt das Sammeln durch Betriebsangehörige „bei den dort Beschäftigten“. Diese Voraussetzung ist keine Eingabe. Betriebsangehörige, die auf der Straße wohltätig für Angehörige ihres Berufsstandes sammeln, können nur als `.betriebsintern true true true` eingegeben werden: `true`, „kein öffentliches Sammeln“. Der Doc-Kommentar nennt die Bedingung, die Funktion prüft sie nicht. | Viertes Feld `beiDortBeschaeftigten`, Satz und Gegenbeispiel. |
| F3 | 2 | `SbgSG/Pflichten`, `sbg_ausnahme_keine_abrechnung`, Befund im Kopf | Der zweite Teil, `abrechnungGeschuldet true true = true`, ist eine Konstante ohne Bezug zu § 5. Dass nach § 5 bewilligungsfreie Sammlungen die Abrechnung schulden, beweist der Satz nicht (keine Eingabe zu § 5). | Teilsatz streichen oder § 5 als Eingabe führen und zeigen, dass sie nichts ändert. |
| F4 | 2 | `TirSG/Pflichten`, Befund `tir_bescheid_ohne_entlohnung_ohne_lit_d` | Der Kopf behauptet auch, die Aufteilung (lit c) fehle nur bei mehreren Zwecken. Der Satz beweist nur den Teil zu lit d. | Zweiten Satz zur Aufteilung ergänzen oder den Befund auf lit d kürzen. |
| F5 | 2 | `stmk_verfall_ohne_taeter`, `stmk_arrest_oder_geld_erschwert_nebeneinander`, `sbg_vorrang_landes_polizeistrafgesetz`, `sbg_arrest_oder_geld` | Diese Sätze entfalten nur die Definition (`selbstaendigerVerfallZwingend` ist die Identität), stehen aber als Befund und teils als Schlüsselsatz in der Zeile `-- Modultabelle:`; keiner ist als ausgewiesen gekennzeichnet (AGENTS.md, Abschnitt 3.2). Bei `stmk_arrest_…` wird nur die Eingabe `erschwerend` in ein Feld kopiert; „nur eine der drei Strafen“ sagt der Typ nicht (siehe F8). | Als ausgewiesen kennzeichnen, in Modultabelle und Befunden gehaltvolle Sätze nennen. |
| F6 | 2 | `StmkSG/Pflichten`, „Nicht modelliert“, erster Punkt | „§ 5 Abs 1 (Formen) und Abs 3 Satz 3 (Ausstellen der Legitimationen) außer den Inhalten der Liste …“ liest sich, als wäre der Rest von Abs 3 modelliert. Abs 3 hat keinen Satz 3; weder die Vertrauenswürdigkeit der Sammler noch die Vorweispflicht noch Abs 2 (Zweck, Zeit, Gebiet, Form, Auflagen) kommt vor. | „§ 5 Abs 1 bis 3 nicht modelliert“, oder siehe F9. |
| F7 | 3 | `TirSG/Pflichten`, `selbstaendigerVerfallMoeglich` | § 10 Abs 4 Satz 2 kann so gelesen werden, dass auch der selbständige Verfall die Voraussetzungen von Satz 1 braucht (erschwerende Umstände oder lit a). Das Modell entscheidet still dagegen: ohne verfolgbare Person `true`, auch bei einem Auflagenverstoß ohne Erschwerung, für den `strafRegel` den Verfall verneint. | Als Lesart nennen oder in diesem Fall offen lassen (`Wertung`). |
| F8 | 3 | `StmkSG/Pflichten`, `Ahndung` | § 10 Abs 1 nennt Geld, Arrest und Verfall. Das Ergebnis trägt den Verfall nicht, obwohl Kopf und Befund von drei Strafen sprechen. | Feld `verfallMoeglich`. |
| F9 | 3 | `StmkSG/Pflichten`, `Verstoss.sammlerOderUnterlagen`; Prüfblatt Abschnitt 1 | § 5 Abs 3 (nur vertrauenswürdige Sammler; Legitimation auf Verlangen) ist nach § 10 Abs 1 strafbar, aber nirgends als Regel modelliert (§ 5 Abs 4 in `Sammlung`, Abs 5 in `Pflichten`). Das Prüfblatt führt Abs 1 bis 3 als „ohne Wirkung“; für Abs 2 und 3 trifft das nicht zu. | Abs 3 modellieren (Vertrauenswürdigkeit als `Wertung`), sonst unter „Nicht modelliert“ nennen. |
| F10 | 3 | `StmkSG/Pflichten`, `Ausnahme.angeordnet` | „außergewöhnlichen Umfanges“ ist ein unbestimmter Begriff, steht aber als `Bool`; „herkömmlich“ ist daneben eine `Wertung`. | `Wertung`. |
| F11 | 3 | `SbgSG/Pflichten`, `formZulaessig` | `true` heißt „zulässig“, geprüft werden nur Zustimmung (lit b) und Sonderzulassung (lit d), nicht Bewilligung und § 6 Abs 3. | Umbenennen (etwa `formVoraussetzungenErfuellt`) oder den Umfang im Doc-Kommentar sagen. |
| F12 | 3 | `SbgSG/Pflichten`, `abrechnungGeschuldet` | `gesetzAnwendbar` wird als „keine Ausnahme nach § 3 Abs 1“ erklärt. Auch was nach § 2 Abs 3 kein öffentliches Sammeln ist, sollte hier genannt sein. | Doc-Kommentar ergänzen. |
| F13 | 4 | `SbgSG/Pflichten`, `Ausnahme.rettung` und Kopf | § 3 Abs 1 Z 5 nennt Rotes Kreuz, Wasser- und Höhlenrettung nur als Landesverband Salzburg und die Bergrettung als Landesstelle Salzburg. Die Umschreibung lässt das weg. | Zusatz ergänzen. |
| F14 | 4 | Köpfe von `StmkSG/Sammlung`, `SbgSG/Sammlung`, `TirSG/Sammlung`, „Nicht modelliert“ | Dort gelten Zuständigkeit, Widerruf, Abrechnung, Ausweise, Verfall, § 11 und Ähnliches weiter als „nicht modelliert“, obwohl `Pflichten` sie jetzt enthält. | Auf `Pflichten` verweisen. |
| F15 | 4 | `Fragen/SammlungenPflichten`, `frage_sbg_arrest` | Die Antwort verweist allgemein auf das VStG. Hilfreich wäre § 12 Abs 1 VStG (`NOR40024043`): mehr als zwei Wochen Freiheitsstrafe nur, wenn besondere Erschwerungsgründe das gebieten. | Halbsatz ergänzen. |

## Prüfblatt

Nachgelesen: § 5 Abs 1 bis 3 StmkSG (als ohne Wirkung geführt: nicht richtig für Abs 2 und 3, siehe F9), § 10a StmkSG (nur anhängige
Verfahren von 2005: richtig) und §§ 8 und 9 TirSG (eigener Wirkungsbereich, Mitwirkung der Bundespolizei: für die modellierten Fragen
ohne Folgen; § 8 wäre leicht zu erfassen, die Steiermark hat das Gegenstück). Die Abfrage ‚Sammlungsgesetz‘, Entscheidungstexte der
Landesverwaltungsgerichte, wurde am 25. 12. 2026 wiederholt: ein Treffer, VGW-001/003/25424/2014 (Wien), wie im Prüfblatt.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| F1 | behoben: Feld `listen` in `StmkSG.Pflichten.Unterlagen` |
| F2 | behoben: Voraussetzung „bei den dort Beschäftigten“ als Eingabe, Satz `sbg_betrieb_strasse_bleibt_oeffentlich` |
| F3 | behoben: Parameter § 5 mit Unerheblichkeitssatz `sbg_bewilligungsfrei_unerheblich` |
| F4 | behoben: Satz `tir_ein_zweck_keine_aufteilung` |
| F5 | behoben: als ausgewiesen gekennzeichnet, aus der Modultabelle genommen |
| F6 | behoben |
| F7 | Funktion entfernt, unter „Nicht modelliert“ |
| F8 | Verfall in `verfallRegel`, Docstring ergänzt |
| F9 | behoben: `sammlerZulaessig`; Prüfblatt berichtigt |
| F10 | behoben: Wertung |
| F11 | umbenannt in `zustimmungUndZulassungErfuellt` |
| F12 | behoben |
| F13 | behoben |
| F14 | Hinweis in den Köpfen der `Sammlung`-Module |
| F15 | behoben |
