# Review: Bergführergesetze Kärnten, Salzburg, Vorarlberg (Ausübung, Ende, Strafen), 24. Dezember 2026

Geprüft: `KtnBSFG/Befugnis.lean`, `SbgBSFG/Befugnis.lean`, `VbgBergfG/Befugnis.lean`, die neuen Fragen in `Fragen/Bergfuehrer.lean`
und die Kopfänderungen der drei `Bergfuehrer.lean`. Vorgehen: zuerst Fragen und Signaturen gegen den Gesetzestext beantwortet (blind),
dann mit dem Modell verglichen. Kein `lake build`. Inoffiziell, keine Rechtsauskunft.

Die Antworten der neuen Fragen und die Grenztage (drei Monate, fünf und zehn Jahre, Genehmigungsfiktion mit freiem Tag, „öfter als
zweimal“, Fortbildungsabstände, Winterbergführer, Übergangsfristen 2012, 2013, 2018, 2025) stimmen mit der blinden Lösung überein,
außer bei der Tilgung im Kärntner Gesetz (Fund 1).

Klassen: 1 = falsches Ergebnis, 2 = Behauptung nicht durch Text oder Satz gedeckt, 3 = kleiner.

## Funde

| Nr | Klasse | Datei | Deklaration | Befund | Vorschlag |
|---|---|---|---|---|---|
| 1 | 1 | `KtnBSFG/Befugnis.lean`, `VbgBergfG/Befugnis.lean` | `Entzugslage.verurteiltImZusammenhang`, `entzug`, `tilgung_vergleich`, Befunde | § 1 Abs 2 Tilgungsgesetz 1972 (`NOR40270719`): „Mit der Tilgung einer Verurteilung erlöschen alle nachteiligen Folgen, die kraft Gesetzes mit der Verurteilung verbunden sind“ (Ausnahme nur für Rechte aus Wahl, Verleihung oder Ernennung als Verlust, nach dem Wortlaut hier nicht einschlägig). Die Entziehung nach § 10 Abs 2 lit e K-BSFG ist eine solche Folge. Das Modell hat keine Eingabe für die Tilgung, liefert für eine getilgte Verurteilung `ja` und stellt das als Unterschied zu Vorarlberg als Befund hin. | Feld `getilgt : Bool`; lit e nur `verurteiltImZusammenhang && !getilgt` (Abs 4: gilt als unbescholten), Quelle im Kopf. Satz `tilgung_vergleich`, den Befund, die Zeile in der Modultabelle und den Import von `KtnBSFG.Befugnis` streichen. Ein Vergleich bleibt höchstens für die beschränkte Auskunft (die lit e nicht nennt), als Lesart. |
| 2 | 2 | `VbgBergfG/Befugnis.lean` | `tatbestandFuehren`, Kopf | `gefuehrt`/`versucht` ohne Berechtigung ergibt immer `ja`. § 1 Abs 2 nimmt Tätigkeiten vom Gesetz aus (etwa unentgeltlich im Familien- und Freundeskreis, Vereine, leichte Wanderwege, lit e bis i nur mit Haftpflichtversicherung). Weder Eingabe noch Annahme; „Nicht modelliert“ schweigt dazu. Das Prüfblatt führt §§ 1 bis 3 als ohne Wirkung. | Parameter `imGeltungsbereich : Wertung` oder im Docstring und Kopf: „setzt voraus, dass die Tätigkeit nicht nach § 1 Abs 2 ausgenommen ist; `berechtigt` umfasst § 20 und § 21“. |
| 3 | 2 | `KtnBSFG/Befugnis.lean`, `SbgBSFG/Befugnis.lean` | Abschnitt „Geltungsbeginn“ | „Jede Funktion nimmt den maßgeblichen Tag und antwortet ... mit `none`“ trifft nicht zu: `darfAufgehoben`, `Uebertretung.erhoehbar`, `ersatzfreiheitsstrafeTage` (Kärnten) und `altfortbildungErfuellt` (Salzburg) haben keinen Entscheidungstag und kein `none`. | Satz einschränken und die Ausnahmen nennen, oder `darfAufgehoben` mit Tag und `ab geltungsbeginn11`. |
| 4 | 3 | `VbgBergfG/Befugnis.lean` | `tatbestandAusgeben` | Der Rechtssatz erlaubt den Hinweis auf die auswärtige Berechtigung. Das Bool nimmt jedes Ausgeben aus, sobald ein Hinweis vorliegt. § 3 Abs 2 letzter Satz (nur die dort zulässige Bezeichnung), die gesetzliche Grundlage, fehlt. | Als Lesart kennzeichnen, § 3 Abs 2 letzter Satz nennen; wer sich als „staatlich befugter Bergführer“ ausgibt, ist damit nicht erfasst. |
| 5 | 3 | `VbgBergfG/Befugnis.lean` | `erloschen` | `ruhtSeit` setzt voraus, dass das Ruhen noch andauert; nach § 19 endet es mit dem späteren Kursbesuch. | Docstring: „Beginn eines noch andauernden Ruhens“. |
| 6 | 3 | `KtnBSFG/Befugnis.lean` | `darfAufgehoben` | Docstring fragt „Ist der Berg- und Schiführer (wieder) berechtigt?“; geliefert wird nur, ob aufgehoben werden darf (§ 11 Abs 2 ist eine notwendige Bedingung). | Docstring angleichen. |
| 7 | 3 | `KtnBSFG/Befugnis.lean` | `Schullage.eignungVerloren` | „lit a: die Eignung ist verloren gegangen“: § 35 nennt die Eignung nicht; sie wirkt über die Genehmigung (§ 35 lit c) und § 40 Abs 2. | Feldkommentar: „§ 40 Abs 2: Eignung verloren“. |
| 8 | 3 | `SbgBSFG/Befugnis.lean` | `strafrahmen`, `taetigkeitsverbot`, `altbewilligungGilt` | Ungelesener Parameter `_t` ohne Satz zur Unerheblichkeit; die beiden anderen reichen die Eingabe durch (AGENTS.md: keine Scheinparameter, keine Identität). | Satz `strafrahmen t a g = strafrahmen t b g`; bei den anderen im Docstring als Durchreichen ausweisen oder streichen. Ebenso `ersatzfreiheitsstrafeTage` (Kärnten, Konstante). |
| 9 | 3 | `VbgBergfG/Befugnis.lean` | `behoerdeRechtzeitig` | § 44 Abs 2 verlangt „ohne unnötigen Aufschub, spätestens aber binnen vier Monaten“; `ja` sagt nur, dass die Höchstfrist gewahrt ist. | Im Docstring sagen. |

## Zitate, Rechtsprechung, Prüfblatt

* Die stichprobenweise verglichenen Wortlautzitate stimmen mit den Texten überein. Die Angaben zu den früheren Fassungen § 10
  (`LKT12004811`, nur lit a bis d) und § 11 Abs 3 (`LKT40016773`, nur Abs 1) sind im RIS bestätigt.
* LVwG Vorarlberg, LVwG-1-1062/2024-R22: Beide Rechtssätze stehen wörtlich so im RIS; der Volltext stützt `angeworben` = keine
  Übertretung nach lit a und nennt für den Hinweis die Materialien (18. Beilage 1982), wie im Kopf angegeben.
* Wiederholte Abfrage (Suchwort ‚Bergführergesetz‘, Lvwg): 3 Treffer (ein Text, zwei Rechtssätze), wie im Prüfblatt.
* Nachgelesene Zeilen mit „-“: K-BSFG § 2 und S.BFG § 3 wirken auf die Funktionen nicht (Tatbestand ist vorausgesetzt).
  Vbg § 1 Abs 2 wirkt auf `tatbestandFuehren` (Fund 2).

## Erledigung

| # | Was geschehen ist |
|---|---|
| 1 | `KtnBSFG.Befugnis.Entzugslage.getilgt` ergänzt, lit e gilt nur ohne Tilgung (`getilgt_kein_grund`), § 1 Abs 2 TilgG im Kopf zitiert; Vergleichssatz, Befund, Tabelleneintrag und Import in Vorarlberg gestrichen. |
| 2 | `VbgBergfG.Befugnis.tatbestandFuehren` hat die Wertung `ausgenommen` (§ 1 Abs 2); `berechtigt` ist im Docstring auf §§ 20 und 21 erstreckt. |
| 3 | Die Ausnahmen ohne Tag sind in den Abschnitten „Geltungsbeginn“ von Kärnten und Salzburg genannt. |
| 4 | `tatbestandAusgeben`: als Lesart gekennzeichnet, § 3 Abs 2 letzter Satz genannt. |
| 5 | Docstring von `erloschen` angepasst. |
| 6 | Docstring von `darfAufgehoben` angepasst. |
| 7 | Feldkommentar von `eignungVerloren` auf § 40 Abs 2 geändert. |
| 8 | Satz `strafrahmen_tatbestand_gleich`; die durchreichenden Funktionen und die Konstante sind als ausgewiesen gekennzeichnet. |
| 9 | Docstring von `behoerdeRechtzeitig` angepasst. |
