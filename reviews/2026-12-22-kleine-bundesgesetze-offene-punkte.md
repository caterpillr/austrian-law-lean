# Review: offene Punkte zu ZivMediatG, LiegTeilG, JournG, KatFG

Gegenstand: `ZivMediatG/Eintragung.lean`, `LiegTeilG/Abschreibung.lean`, `LiegTeilG/Aufforderung.lean`, `JournG/Kuendigung.lean`,
`JournG/FreieMitarbeiter.lean`, `JournG/Veraeusserung.lean`, `KatFG/Einsatzkraefte.lean`, `KatFG/Verteilung.lean`,
`Faelle/Grundstuecksabtrennung.lean`, `Fragen/Journalisten.lean`, `Fragen/Katastrophenfonds.lean`.

Geprüft gegen den RIS-Text der genannten Bestimmungen, § 3 ArbVG (`NOR12096971`), die Rechtssätze zu § 25 IO und § 10 JournG
(Justiz) und den Text von OGH 8 ObS 16/04t. Die Beispiele zu Befund 1.1, 1.2, 2.3 und 4.1 wurden in Lean ausgewertet. Der ganze
Bau und das Gate waren nicht Teil dieses Reviews.

## Klasse 1: falsches Rechtsergebnis

### 1.1 `JournG/Kuendigung.lean`, `fristInsolvenzverwalter`: § 10 JournG fehlt bei der Frist des Verwalters

* **Fall:** Das Unternehmen wird nach § 25 Abs 1 Z 2 lit a IO geschlossen und die Zeitungsunternehmung damit aufgelassen; die
  Redakteurin hat drei Dienstjahre. `fristInsolvenzverwalter none none 3 = 3`. § 10 JournG verlangt bei Auflassung mindestens sechs
  Monate (`fristNachAnlass .auflassung 0 3 = 6`). Das ist eine gesetzliche Kündigungsfrist, und § 25 Abs 1 IO lässt sie einhalten.
* RS0063083 sagt nur, dass die **Eröffnung** des Konkurses keine Auflassung ist, nichts über eine spätere Schließung.
* Damit stimmen auch der Docstring („Gesetzlich ist die Frist des § 4 JournG“), die obere Grenze in `insolvenzverwalter_grenzen`
  als Aussage über das Recht und die Antwort zu `frage_insolvenzverwalter_frist` nur, wenn nicht aufgelassen wird. Diese Annahme
  steht nirgends.
* **Behebung:** Eingabe zur Auflassung (Wertung oder Tatsache); dann ist die gesetzliche Frist `max (kuendigungsfristMonate jahre) 6`.
  Grenzbeispiel mit drei Jahren ergänzen, die Annahme in der Frage nennen.

### 1.2 `JournG/Kuendigung.lean`, `fristInsolvenzverwalter`: „zulässigerweise“ wird gegenüber dem Kollektivvertrag nicht geprüft

* **Fall:** Kollektivvertrag vier Monate, Arbeitsvertrag drei, drei Dienstjahre:
  `fristInsolvenzverwalter (some 4) (some 3) 3 = 3`. Eine vom Kollektivvertrag zum Nachteil des Arbeitnehmers abweichende
  Vereinbarung ist nach § 3 Abs 1 ArbVG ungültig, außer der Kollektivvertrag lässt sie zu. Richtig sind in der Regel vier.
* § 25 Abs 1 IO nennt nur die „zulässigerweise vereinbarte“ kürzere Frist. Das Modell prüft nur die Untergrenze des § 4
  (`max v gesetzlich`).
* **Behebung:** Bei `v < basis` und längerer kollektivvertraglicher Frist nur dann `v`, wenn eine neue Eingabe die Zulässigkeit
  bejaht (Kollektivvertrag lässt die Abweichung zu); sonst `basis`, bei offener Zulässigkeit offen.

## Klasse 2: fehlende oder falsch wiedergegebene Voraussetzung oder Lesart

### 2.1 `JournG/Kuendigung.lean`, `fristInsolvenzverwalter`: Stichtag für `jahre`; einschlägiger Rechtssatz fehlt

OGH 8 ObS 5/23b (RS0134935, zu § 25 IO und § 20 Abs 2 AngG): Ob eine längere Frist wegen längerer Dienstzeit erreicht ist, richtet
sich nicht nach der (fiktiven) Kündigungserklärung, sondern nach dem letztmöglichen Kündigungszeitpunkt für den angestrebten Termin
unter Wahrung der kürzeren Frist. Der Parameter `jahre` nennt keinen Stichtag, und der Abschnitt `## Rechtsprechung` führt den
Rechtssatz nicht an, obwohl dort nach „IO §25“ gesucht wurde. **Behebung:** Rechtssatz aufnehmen (für das JournG als **Analogie**)
und im Docstring sagen, zu welchem Tag die vollendeten Jahre zählen.

Nebenbei: OGH 8 ObS 16/04t stützt die Lesart zu „kürzeren“. Der Text nennt für die frühere Rechtsprechung eine Entschädigung nur
„im Ausmaß der gesetzlichen, kollektivvertraglichen oder zulässigerweise vereinbarten kürzeren Kündigungsfrist“. Ein Hinweis darauf
wäre ein besserer Beleg als „**Anwendung** des Wortlauts“.

### 2.2 `JournG/FreieMitarbeiter.lean`, `hinterlegungRechtzeitig`, `anzeigeRechtzeitig`: Postlauf nicht genannt

Beide Handlungen gehen an ein Bundesministerium. Ob der Tag der Postaufgabe genügt (§ 33 Abs 3 AVG) oder das Einlangen zählt, sagt
das Modul nicht; der Parameter heißt nur `hinterlegung` bzw. `anzeige`. Wenn man, wie beim Fristende, § 33 AVG als mögliche Regel
führt, ist ein spätes Einlangen nicht sicher `nein`. **Behebung:** unter `## Nicht modelliert` nennen und den Parameter als Tag des
Einlangens bezeichnen, oder dazwischen `offen`.

### 2.3 `ZivMediatG/Eintragung.lean`, `Eingetragen.aufrechterhaltung`: Docstring verschweigt eine Bedingung für `ja`

Der Docstring sagt: `ja`, wenn die Gewährleistung bejaht ist und feststeht, dass kein übriger Grund vorliegt. Der Code verlangt
zusätzlich `e.person.qualifikation.fachlich = .ja`. **Fall:** `musterEingetragen` mit `qualifikation := {}` (Voreinstellung
`.offen`) und `.ja` ergibt `offen`, obwohl beide genannten Bedingungen erfüllt sind. Genannt ist nur der Fall der verneinten
Qualifikation. **Behebung:** die Bedingung im Docstring und im Kopf nennen und als Lesart führen (§ 13 Abs 3 Satz 2 verlangt nur
die „weiter“ gewährleistete Qualifikation), oder `fachlich = .offen` nicht sperren lassen.

## Klasse 3: schwacher Satz oder Hausregel

### 3.1 `CORRECTIONS.md`: Einträge fehlen

Die Änderung korrigiert Ergebnisse veröffentlichter Modelle und ergänzt dort keine Zeile (AGENTS.md, Korrekturenliste):
`Last.giltAlsBelastung` (Pfandrecht mit den Angaben zu Z 1 oder Z 2 galt als Nicht-Belastung), `abs3Alle []` (`ja` → `nein`),
`einspruch14Statthaft` (Zustimmung als Wertung), `aufrechterhaltung` (`nein` → `offen`), Fristen der §§ 20 und 22 JournG,
`erklaerungRechtzeitig` vor der Veräußerung (`nein` → `offen`).

### 3.2 `JournG/Kuendigung.lean`, `feststehend_beispiele`: Satzname doppelt

Den Namen gibt es schon in `AStG/Anwendungsbereich.lean`. Satznamen sollen im Projekt eindeutig sein. **Behebung:** etwa
`kuendigungsfrist_feststehend_beispiele`.

### 3.3 `KatFG/Verteilung.lean`, `lesart_rundung_unterscheidet`: Gegenlesart ist kein Teil des Modells

Die ersten beiden Teile sind reine Rechnungen mit Literalen; keine Änderung am Modell kann sie brechen. **Behebung:** eine
Definition der kaufmännisch gerundeten Gegenlesart und der Vergleich `teil … ≠ teilKaufmaennisch …`.

### 3.4 `JournG/Kuendigung.lean`, `insolvenzverwalter_beispiel`: kein Fall „Vereinbarung kürzer“

Kein Satz zeigt, dass eine zulässige kürzere Vereinbarung wirkt (etwa Kollektivvertrag vier, vereinbart drei, gesetzlich drei) oder
dass eine Vereinbarung unter § 4 nicht wirkt. Der Zweig `v < basis` ist nur durch die Schranken belegt. Mit 1.2 zusammen beheben.

## Klasse 4: Prosa

1. `JournG/FreieMitarbeiter.lean`, Kopf und `hinterlegungRechtzeitig`: Offen wird das Ende nicht nur an Samstag, Sonntag und
   Feiertag, sondern auch am Karfreitag und am 24. Dezember (`fristendeAvg33`). Beispiel: Abschluss 10. 12. 2026, 14. Tag
   Donnerstag, 24. 12.; bis 28. 12. ist die Antwort `offen`.
2. `hinterlegung_grenze`: Der Docstring nennt „am 13. 3. rechtzeitig“, der Satz prüft den 13. 3. nicht. Der Befund „hat eine
   scharfe Grenze“ passt zu einer Antwort mit offenem Zwischenraum nicht mehr.
3. `JournG/Kuendigung.lean`, `## Rechtsprechung`, RS0120259: Das Zitat endet vor „im Sinn des § 3 Abs 3 zweiter Satz IESG und des
   Kündigungstermins“. Der Fall betraf eine durch Anrechnung von Vordienstzeiten verlängerte Frist (zu § 25 KO). Der Satz „Die
   längere Frist zählt also für den Anspruch …“ ist so weiter als der Rechtssatz. **Behebung:** diese Einschränkung nennen.
4. `JournG/Kuendigung.lean`, `Anlass.konkurseroeffnung`: `fristNachAnlass .konkurseroeffnung 6 3 = 6`,
   `fristInsolvenzverwalter none (some 6) 3 = 3`. Der Docstring von `fristNachAnlass` sollte sagen, dass der erste Wert nur eine
   Kündigung außerhalb des § 25 Abs 1 IO meint (etwa nach Ablauf der Zeiträume).
5. `Fragen/Katastrophenfonds.lean`: Die Antwort nennt „ab 1. September 2019“, der Satz prüft das Datum nicht. `zuschussfaehigAm`
   für den Einsatztag zusätzlich prüfen.
6. `KatFG/Verteilung.lean`, `anerkennung`: Der Docstring sollte sagen, was bei teilweiser Versicherbarkeit als `versicherbar`
   einzugeben ist, bevor `nachVersicherbarkeitCent` angewandt wird.

## Ohne Befund

`Lastart` mit § 13 Abs 5 Z 1 bis 3; `abs3Alle` für die leere Liste; `einspruch14Statthaft`; `uebrigeGruende` gegen § 14 Abs 1;
`aufrechterhaltung_nein_gdw`, `aufrechterhaltung_ja_keine_streichung`; `staendiger_eq_wortlaut_und`, `abhaengigkeit_aendert_gdw`;
`kundmachungRechtzeitig`; `erklaerungRechtzeitig` und `folge`; `zuschussfaehigAm` gegen § 7 Abs 2i;
`gleichzeitig_impliziert_insgesamt`; `nachVersicherbarkeitCent` gegen § 3 Z 3 lit a; `feststehend_none_gdw`.

Keine Rechtsauskunft.

## Erledigung

Geprüft wurden vorab RS0134935 und RS0120259 (RIS, Justiz, „IO §25“) und § 3 ArbVG (`NOR12096971`).

| Befund | Erledigung |
| --- | --- |
| 1.1 | Behoben: neue Eingabe `aufgelassen`, `gesetzlicheFristVerwalter` (mindestens sechs Monate nach § 10); Beispiel mit drei Dienstjahren; Annahme in Frage und Befund genannt. |
| 1.2 | Behoben: neue Eingabe `abweichungZulaessig`; bei offener Zulässigkeit `none`. |
| 2.1 | RS0134935 im Kopf als Analogie; der Docstring nennt den Stichtag für `jahre`. OGH 8 ObS 16/04t wird nicht zusätzlich angeführt: Die Lesart stützt sich auf den Wortlaut. |
| 2.2 | Unter „Nicht modelliert“ und in den Docstrings: Die Eingabe ist der maßgebliche Tag; aus `nein` folgt ohne Kenntnis der Postaufgabe keine Verspätung. |
| 2.3 | Behoben in Docstring und Kopf (**Lesart**), Beispiel mit offener Qualifikation. |
| 3.1 | Drei Zeilen in `CORRECTIONS.md`. Die Fristen des Verwalters sind neu und brauchen keine. |
| 3.2 | Umbenannt in `kuendigungsfrist_feststehend_beispiele`. |
| 3.3 | Behoben: `teilKaufmaennisch` als Definition der Gegenlesart. |
| 3.4 | Behoben: `insolvenzverwalter_beispiel` zeigt die kürzere Vereinbarung (zulässig, unzulässig, offen) und eine unter § 4. |
| 4.1 | Karfreitag und 24. Dezember im Kopf genannt; die Docstrings der Funktionen verweisen auf `Fristende`. |
| 4.2 | 13. 3. wird geprüft; „scharfe Grenze“ gestrichen. |
| 4.3 | Zitat vollständig; die weitergehende Folgerung gestrichen. |
| 4.4 | Docstring von `fristNachAnlass` sagt „außerhalb des § 25 Abs 1 IO“. |
| 4.5 | Die Frage prüft auch `zuschussfaehigAm`. |
| 4.6 | Docstring von `anerkennung` ergänzt. |

