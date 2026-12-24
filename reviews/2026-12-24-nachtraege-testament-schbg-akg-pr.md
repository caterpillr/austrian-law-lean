Inoffiziell, keine Rechtsauskunft.

# Review: Nachträge Testament vernichtet (§§ 570, 572, 721, 722 ABGB), SchBG § 3 Abs 6 Satz 2, AKG § 61 Abs 2

Geprüft: `ABGB/TestamentZerstoerung.lean`, `Fragen/TestamentZerstoerung.lean`, die Änderungen an `ABGB/TestamentWiderruf.lean`,
`ABGB/LetzterWilleIrrtum.lean`, `CORRECTIONS.md`, `SchBG/Anspruch.lean`, `Fragen/SchuelerbeihilfeBezuege.lean`,
`AKG/Umlage.lean`, `site/fehler/akg-61-abs-2-lit-a.md`, die neuen Zeilen in `site/befunde.md`.

## Ergebnis

Ein Fund der Klasse 2 (SchBG), vier der Klasse 4. Testament und AKG: keine Funde der Klassen 1 bis 3. Klasse 1 und 3: keine.

## Klasse 2: Widerspruch zu belegter Entscheidung

### 1. SchBG: „Rechtsprechung dazu wurde nicht gefunden“ stimmt nicht, BVwG liest die Materialien enger

Stellen: Docstring `Fragen.SchuelerbeihilfeBezuege.frage_arbeitslosengeld_ohne_aufgabe` (Zeile 14), Befund „Eigene Karenz- und
Arbeitslosengelder ohne Berufsaufgabe“ (`SchBG/Anspruch.lean`, ab Zeile 157), Abschnitt „Nicht modelliert“ (ab Zeile 217),
`site/befunde.md` (Zeile 624), `SchBG.Anspruch.steuerfreieZaehlen`.

BVwG 29. 6. 2026, W128 2344811-2 (`ECLI:AT:BVWG:2026:W128.2344811.2.00`, im Modulkopf schon für die geringfügige Tätigkeit
angeführt) sagt unter 3.1.3:

»Nach den Gesetzesmaterialien wird durch § 3 Abs. 6 SchBeihG klar zum Ausdruck gebracht, dass sämtliche Einkommen, die jemand
als berufstätiger Schüler bezogen hat, ausschließlich nur dann bei der Beurteilung der sozialen Bedürftigkeit keine Rolle
spielen, wenn er die Berufstätigkeit aus schulischen Gründen aufgegeben hat.«

Unter 3.1.2 gibt die Entscheidung dazu die Erläuterungen mit Karenzgeld und Arbeitslosengeld wieder, und unter 3.1.3 wendet
sie auch den zweiten Satz der Erläuterungen (kein Einkommen während des Bezugs) auf die Erwerbseinkünfte an. Der Anlassfall
betraf Erwerbseinkünfte, nicht steuerfreie Bezüge; die Aussage trägt also die Frage nach § 3 Abs 6 Satz 2 nicht unmittelbar
und kommt von einem Verwaltungsgericht. Sie ist aber genau der Umkehrschluss, den das Modul für unbelegt hält. Das Modell
antwortet `some .nein` (Bezug zählt nicht) ohne jede Eingabe zur Berufsaufgabe.

Außerdem ist „ob der zweite Satz der oben zitierten Erläuterungen auch ihn [Satz 1] meint, ist offen“ so nicht vollständig:
W128 bezieht ihn auf Satz 1.

Vorschlag: Eintrag unter `## Spannungen` (Art: Gerichte) mit dem Zitat oben und dem Hinweis auf den anderen Anlassfall; die vier
Stellen korrigieren („BVwG W128 2344811-2 versteht die Materialien so, dass auch hier die Aufgabe nötig ist“ statt „nicht
gefunden“ und statt „fällt weg“ ohne Vorbehalt). Nach der Regel zu abweichenden Lesarten besser auch im Ergebnis: Eingabe
`berufAufgegeben : Wertung`, beim Schüler `some .nein` nur bei `.ja`, sonst bei erfülltem Jahr `some .offen`, mit einem Satz,
der die Wortlautlesart davon trennt.

## Klasse 4: Unschärfen

### 2. Testament: `folge` kann `.offen` sein, obwohl die Urkunde sicher nicht durchsetzbar ist

`ABGB.TestamentZerstoerung.folge` (Zeile 196 bis 200): `⟨.selbst, .alle, .ja, .offen, .nein, .nein, .nein, .nein, .nein, .nein⟩`
ergibt `.offen`. Entscheidet man den Aufhebungswillen, folgt `.widerrufen` oder `.beweisFehlt`; in keinem Fall gilt die
Verfügung. Der offene Ausgang ist als Grund richtig, es fehlt aber die Sicht „gilt sie“ (`widerrufW` beantwortet nur den
Widerruf). Vorschlag: eine kleine Funktion `giltW` mit einem Satz zu diesem Fall, oder ein Satz im Docstring von `Folge.offen`.
Nicht in `folge` selbst umstellen, sonst bricht `zerstoerungsfolge_monoton`.

### 3. Testament: RS0012793 fehlt beim verlorenen Original

`ABGB/TestamentZerstoerung.lean`, `## Rechtsprechung` (ab Zeile 50). OGH RS0012793 (in 2 Ob 111/26a, Rz 17, mit angeführt):
Wer sich auf eine Fotokopie stützt und das Original nicht vorlegen kann, muss beweisen, dass es »nur zufällig und ohne
Kenntnis des Erblassers in Verlust geraten ist«. Das ist der Hauptfall „verloren“, und „ohne Kenntnis“ reicht weiter als „nicht
mit Wissen und Willen“ (RS0012801): Erfährt der Verfügende nachträglich vom Verlust, kennt das Modell das nicht. Vorschlag:
Rechtssatz aufnehmen und unter „Nicht modelliert“ die nachträgliche Kenntnis nennen.

### 4. `CORRECTIONS.md`: „Vorher“ zu weit

Zeile 18: „Jede Zerstörung durch den Verfügenden galt als Widerruf.“ `TestamentWiderruf.folgeZerstoerung` nahm die Zerstörung
nur einer von mehreren Urkunden schon aus. Vorschlag: „Jede Zerstörung aller Urkunden durch den Verfügenden galt als Widerruf.“

### 5. SchBG: Fassungsgeschichte

* `SchBG/Anspruch.lean` Zeile 13 und 135: `NOR12121086` ist nicht die Fassung unmittelbar vor BGBl. Nr. 640/1994. Am
  1. Juni 1994 galt `NOR12124667`; § 3 Abs 4 lautet dort gleich (auch ohne Jahresfrist), am Schluss ändert sich nichts.
  Vorschlag: „eine frühere Fassung“ statt „davor“, oder `NOR12124667` nennen.
* Das RIS vermerkt bei `NOR40173383`, dass die Novellierungsanordnung Z 4 der Novelle BGBl. I Nr. 154/2013 den gestrichenen
  Wortlaut nicht genau trifft („€ 364,--“ statt „364 €“; „Richtig wäre: …“). Das betrifft gerade Satz 2 und könnte als
  Halbsatz in den Kopf.

## Geprüft und in Ordnung

* Testament: Zitate der §§ 570, 572, 718, 721, 722 wortgleich mit dem RIS. § 1503 Abs 7 Z 1 und 2, Grenztage 31. 12. 2016 und
  1. 1. 2017. RS0012774, RS0153228, RS0012801, RS0012797, RS0099181, RS0120603 wortgleich. 2 Ob 111/26a im Volltext: Werkzeug,
  Dritter mit Ermessen, Anlassfall (`fall_2ob111`) und Ergebnis stimmen. 12 Treffer zu § 721, 11 zu § 722. Die Sätze sagen, was
  Docstrings, Befunde und die Zeile in `site/befunde.md` behaupten; die drei Fragen nennen ihre Annahmen. Die Kopfvermerke in
  `TestamentWiderruf` und `LetzterWilleIrrtum` sind nachgezogen.
* SchBG: § 3 Abs 6 Satz 2 wortgleich; Beginn 1. 9. 2013 (§ 26 Abs 17), Fassung am 31. 8. 2013 mit Kapitalerträgen
  (`NOR40113327`). `steuerfreie_ausgaenge`, `ohne_jahr_zaehlt`, `fremde_nie_sicher_ausgenommen` passen zu ihren Docstrings; die
  Frage zur Mutter ebenso.
* AKG: Die Zitate aus VwGH 2114/58, 2009/08/0106, 98/08/0144, OGH 2 Ob 543/90 (Begründung des Berufungsgerichts) und
  9 ObS 26/89 stehen so in den Volltexten; der Schluss ist als eigener gekennzeichnet. Suche nach Arbeiterkammerumlage,
  Höchstbeitragsgrundlage und ‚lit. a‘ beim VwGH: keine Aussage dazu, wie der Verweis heute zu lesen ist (die Treffer geben
  § 61 nur wieder; BVwG-Treffer nicht einzeln gelesen). Keine Funde.

## Nicht geprüft

Die Erläuterungen 1593 d.B. und der Ausschussbericht 1774 d.B. nicht selbst gelesen (nicht im RIS geholt; die wiedergegebenen
Sätze stimmen mit der Wiedergabe in W128 überein). Die alte Fassung des § 721 nicht erneut geholt. Kein `lake build`.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 (Klasse 2, BVwG W128 2344811-2) | `steuerfreieZaehlen` hat die Eingabe `aufgegeben`; ohne feststehende Berufsaufgabe `offen`. Spannung (Art: Einschränkung) mit Zitat, `wortlaut_und_modell_verschieden`, Frage, Befund und `site/befunde.md` angepasst; „Rechtsprechung dazu wurde nicht gefunden“ entfernt. |
| 2 (Klasse 4, `Folge.offen`) | Docstring ergänzt: kann auch nur den Grund offen lassen. `folge` unverändert. |
| 3 (Klasse 4, RS0012793) | Unter Rechtsprechung aufgenommen; „Kenntnis vom Verlust“ unter Nicht modelliert. |
| 4 (Klasse 4, `CORRECTIONS.md`) | „Jede Zerstörung aller Urkunden …“. |
| 5 (Klasse 4, Fassung davor) | „Die frühere Fassung“ statt „davor“. |

## Schlussdurchsicht

Zwei Textpunkte, beide behoben; keine Definition und kein Satz geändert.

* `Hand.ungeklaert` ergibt `beweisFehlt` auch dann, wenn als Eingabe feststeht, dass der Verfügende nicht testierfähig war oder
  nicht aufheben wollte. Dann ist aber bewiesen, dass die Vernichtung nicht auf seinen Willen zurückgeht (RS0012801, RS0099181,
  2 Ob 111/26a, Rz 26). Docstring und Annahmen sagen jetzt, dass dafür `Hand.ohneWillen` einzugeben ist.
* Die neue Spannung zum SchBG hatte die Art ‚Gerichte‘. Es weicht aber kein Gericht von einem anderen ab, das BVwG liest den
  Wortlaut enger: jetzt ‚Einschränkung‘.
