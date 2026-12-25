# Review vor dem PR: Salzburger Veranstaltungsgesetz 2026, Ausbau (25. 12. 2026)

Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst Gesetzestext, Fragen und Signaturen,
dann die Module, zuletzt das frühere Review. Kein Mensch hat die rechtliche Richtigkeit geprüft. Nicht neu gebaut.
GewO 1994 (§ 9, § 6 Abs 6) nicht gelesen.

Klassen: 1 falsches Rechtsergebnis, 2 direkter Widerspruch zum Text oder falsche Aussage, 3 fehlende Bedingung,
Überdehnung oder im Code entschiedene Lesart, 4 kleinere Unschärfe.

## Klasse 1

**1.1 `frage_zweimal_bestraft` (`Fragen/SbgVeranstaltungsrecht.lean`).** „Ich bin vor knapp fünf Jahren und vor zwei Jahren …
bestraft worden. Bekomme ich 2027 eine Bewilligung? Nein.“ Der Satz gilt nur für den 15. Juni 2027 mit Bestrafungen am
1. Juli 2022 und 1. März 2025. § 6 Abs 3 lit b: „innerhalb der letzten fünf Jahre mehr als einmal“. Ab Juli 2027 liegt nach der
eigenen Lesart (Tag der Beurteilung) nur noch eine Bestrafung im Zeitraum, das Nein folgt dann nicht mehr. Vorschlag: „Bekomme
ich sie, wenn die Landesregierung am 15. Juni 2027 entscheidet? Die erste Strafe ist vom 1. Juli 2022.“ und in der Antwort:
„Nein, an diesem Tag … Später im Jahr zählt die erste Strafe nicht mehr.“

## Klasse 2

**2.1 `frage_vier_apparate`.** „Genehmigungsfrei sind nur bis zu drei Spielapparate in räumlichem Zusammenhang.“ § 17 Abs 2
lit c: „wenn nicht mehr als drei Spielapparate in räumlichem Zusammenhang aufgestellt werden **oder** die Aufstellung im Rahmen
von Veranstaltungen im Umherziehen in der dort üblichen Weise erfolgt“. Die zweite Hälfte fehlt, das „nur“ ist falsch (das
Modell selbst: `spielapparate 4 true` ergibt `nein`). Vorschlag: Die Frage auf eine feste Aufstellung (nicht im Umherziehen)
stellen und die Ausnahme in der Antwort nennen.

**2.2 `frage_spielhalle_500m`, letzter Satz.** „Automaten, an denen um Geld gespielt wird, wären schon nach § 22 Abs 1 lit b
verboten.“ § 22 Abs 2 erfasst nur Apparate, „die weder dem Glücksspielgesetz noch dem Salzburger Glücksspielautomatengesetz
unterliegen“; lit b nimmt außerdem Warenausspielungen aus. Vorschlag: „… wären, wenn sie nicht unter das Glücksspielrecht
fallen und keine Warenausspielung sind, schon nach § 22 Abs 1 lit b verboten.“

## Klasse 3

**3.1 `frage_schweizer_bewilligung` (auch `Bewilligung.gesonderteBewilligungNoetig`).** „Brauche ich in Salzburg trotzdem eine?
Ja.“ Eine Salzburger Bewilligung braucht nur, wer eine nach § 4 Abs 1 bewilligungspflichtige Veranstaltung abhält („im
Umherziehen unter Verwendung betriebstechnischer Einrichtungen“, gefahrgeeignet). Für ein gewöhnliches Konzert ist die Antwort
falsch. § 6 Abs 5 sagt nur, wann eine **gesonderte** Bewilligung entfällt. Vorschlag: „Ja, wenn die Veranstaltung in Salzburg
bewilligungspflichtig ist (§ 4 Abs 1): …“, und den Docstring der Funktion ebenso einschränken.

**3.2 `frage_zirkus_bewilligung`.** Ausnahme fehlt. § 6 Abs 5: „Eine gesonderte Bewilligung … ist nicht erforderlich, wenn
bereits eine Bewilligung … eines anderen österreichischen Bundeslandes oder eine gleichwertige Bewilligung … [EU, EWR]
vorliegt.“ Vorschlag: „Ja, außer er hat schon eine solche Bewilligung (§ 6 Abs 5).“

**3.3 Antworten nennen das Land nicht.** Keine Antwort beginnt oder begründet mit „in Salzburg“; bei den Fragen zu
Spielautomaten (zwei), Spielhalle, Erstaufführung, Strafe und Vorstrafen nennt auch die Frage Salzburg nicht. Vorschlag: In
jeder Antwort „In Salzburg …“ ergänzen.

**3.4 `Staetten.genehmigungspflichtig`, lit b.** `.betriebsstaette` hängt nur an `mehrAufwand`. § 17 Abs 2 lit b verlangt
außerdem Betriebsstätten und Anstalten, „die nach Bauweise und Ausstattung die Abhaltung von Veranstaltungen ermöglichen“. Ohne
diese Bedingung ergibt sich kein „genehmigungsfrei“. Vorschlag: im Konstruktor und in Annahme 1 als vom Aufrufer
vorausgesetzt nennen oder als Eingabe führen.

**3.5 `Staetten.genehmigungVorhanden` und § 33 Abs 3.** Für eine am 1. Mai 2026 bestehende Stätte, die nach § 33 Abs 3 „als im
Sinn dieses Gesetzes genehmigt“ gilt, liefert die Funktion mit `eigene := false` `some .nein`. Docstring („Liegt eine
genehmigte Stätte vor …?“) nennt die Fiktion nicht. Vorschlag: `eigene` als „eigene Genehmigung oder nach § 33 Abs 3 als
genehmigt (`giltAlsGenehmigt`)“ beschreiben oder die Fiktion als Eingabe aufnehmen.

**3.6 `Strafen.schicksal`, Annahme 5.** Eine Meldung ohne Eigentumsnachweis führt im Modell zum Verfall. § 27 Abs 2 letzter
Satz: „**Meldet** sich der Eigentümer … innerhalb dieser Frist nicht, verfallen die Spielapparate“; Abs 3: „oder meldet er sich
innerhalb der Frist“. Die Lesart ist gegen den Verfallstatbestand im Code entschieden (AGENTS.md: offene Lesarten nicht im Code
entscheiden). Das frühere Review 3.7 hat nur die Kennzeichnung verlangt. Vorschlag: eigene Eingabe „Nachweis erbracht“; Meldung
rechtzeitig ohne Nachweis ergibt einen offenen Ausgang.

**3.7 `Staetten.naechstePruefung`.** Liefert einen einzigen Tag, auch wenn er auf einen freien Tag fällt, obwohl an ihm eine
Handlung hängt und Annahme 7 die Verschiebung offen nennt. AGENTS.md verlangt dann `offen` bzw. zwei Enden. Vorschlag: Spanne
(rechnerischer Tag, nächster Werktag).

**3.8 `Bewilligung.besondere`, Feld `verleihbar`.** § 7 Abs 1: „darf **nur** verliehen werden, wenn …“, also eine notwendige
Bedingung. `.ja` heißt nur: § 7 Abs 1 steht nicht entgegen; §§ 6 und 8 sind nicht geprüft. Vorschlag: im Docstring sagen (oder
Feld umbenennen).

## Klasse 4

**4.1** `untersagt_abhalten` entfaltet nur die Tabelle `strafbarNachC`, steht aber als Schlüsselsatz in der Modultabelle und im
Befund von `Strafen`. Vorschlag: im Docstring als ausgewiesen kennzeichnen und aus der Modultabelle nehmen.

**4.2** `spielhallenVerbot`: Der Relativsatz „die vornehmlich von Kindern oder Jugendlichen … besucht werden“ wird nur auf
„andere Jugendeinrichtungen“ bezogen. Er kann auch Schulen erfassen (etwa Schulen für Erwachsene). Als Lesart nennen.

**4.3** `mehrAlsEinmalBestraft` mit `heute` = 29. 2. 2028: Grenze ist der nicht existierende 29. 2. 2023, eine Bestrafung am
28. 2. 2023 zählt nicht (`nein` statt `offen`).

**4.4** `Bewilligung.beginnDarf`: `none` als Rechtskrafttag ergibt `false` auch für nicht bewilligungspflichtige oder nach § 6
Abs 5 befreite Veranstaltungen. Im Docstring die Voraussetzung nennen.

**4.5** Verweis in § 7 Abs 1 (siehe unten): Die Seite unter `site/fehler/` (AGENTS.md 8a) fehlt, weil sie ein Issue braucht.
Im PR-Text erwähnen.

## Mutmaßlicher Verweisfehler § 7 Abs 1: bestätigt

§ 7 Abs 1 (`LSB40030551`): „… und die Veranstaltung nicht gemäß § 21 verboten ist.“ § 21 (`LSB40030565`, ‚Feuerpolizeiliche
Vorschriften‘) verbietet keine Veranstaltung. § 22 Abs 1 (`LSB40030566`): „Verboten sind: …“; § 10 lit b und § 15 Abs 1 lit b
verweisen für Verbote auf § 22. Die Kennzeichnung als Lesart in `Bewilligung` ist richtig.

## Früheres Review: Erledigung geprüft

* 1.1 Schaumparty: erledigt.
* 1.2 Spielhalle: Frage richtig umgestellt; der neue Schlusssatz ist zu weit (2.2).
* 1.3 vier Apparate: Gastgewerbe und Betriebsstätte ausgeschlossen; die Antwort lässt weiter die Umherzieher-Ausnahme aus (2.1).
* 2.3, 2.5, 3.4, 3.6: im Code und Text so umgesetzt.

## Prüfblatt und Rechtsprechung

Nachgelesen: §§ 2, 5, 11, 20, 21 und 28 (RIS). Die Einstufung „no effect“ für §§ 5, 11 und 20 ist bestätigt, ebenso für 2, 21
und 28. Wiederholte Abfrage `ris.py judikatur "Salzburger Veranstaltungsgesetz Spielapparate" --gericht Vwgh`: 0 Rechtssätze,
wie im Prüfblatt. Die Grenztage des Prüfblatts stimmen mit dem Text und den Sätzen überein.

## Erledigung

| Befund | erledigt |
|---|---|
| 1.1 | Frage nennt beide Strafdaten und den Tag der Beurteilung |
| 2.1, 2.2 | Umherziehen-Ausnahme des § 17 Abs 2 lit c und Grenzen des § 22 Abs 2 in den Fragen |
| 3.1, 3.2 | Bewilligungspflicht als Voraussetzung in der Frage; § 6 Abs 5 bei der Zirkus-Frage |
| 3.3 | Antworten nennen Salzburg |
| 3.4, 4.2 | Lesarten im Kopf von `SbgVAG/Staetten.lean` (Annahme 6) |
| 3.5 | Docstring von `genehmigungVorhanden`: `eigene` umfasst die Fiktion des § 33 Abs 3 |
| 3.6 | `schicksal` hat die Eingabe `nachweis`; rechtzeitige Meldung ohne Nachweis ist `offen` |
| 3.7 | `naechstePruefung` nennt den rechnerischen und den verschobenen Tag |
| 3.8 | unverändert: `verleihbar` steht im Kopf und Docstring nur für § 7 Abs 1 |
| 4.1 | `untersagt_abhalten` ausgewiesen und aus der Modultabelle genommen |
| 4.3 | 29. Februar: der 28. Februar fünf Jahre vorher ist `offen` |
| 4.4 | Voraussetzung im Docstring von `beginnDarf` |
| 4.5 | ohne Seite unter `site/fehler/` (braucht ein Issue); im PR-Text genannt |
