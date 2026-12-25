# Review: Salzburger Veranstaltungsgesetz 2026, Ausbau (Bewilligung, Stätten, Verbote, Strafen), 25. 12. 2026

Unabhängige semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst gelesen: Gesetzestexte,
Fragen und Signaturen, danach die Module. Kein Mensch hat die rechtliche Richtigkeit geprüft. Nicht neu gebaut.

Klassen: 1 falsches Rechtsergebnis, 2 fehlende Bedingung oder irreführende Überdehnung, 3 ungenau, 4 Prosa.

## Ergebnis

Die Grenzwerte stimmen mit dem Text überein: Fünfjahresgrenze (16. 6. / 15. 6. / 14. 6. 2022), Nachweisalter (15. und 16. 6. 2027),
Entscheidungsfrist (12. 3. auf 14. 6. 2027), 499/500/501 m, Großkino 500/501 und 1.000/1.001, Sportstätten 3.000 und
10.000/10.001, § 26 Abs 1 (kann und muss), § 27 Monatsfrist ab 11. 6. 2027, Festspielzeitraum, Strafrahmen. Die Funde liegen
bei den Fragen, beim Verweis in § 7 und bei ausgelassenen Voraussetzungen.

## Klasse 1

**1.1 `frage_schaumparty` (`Fragen/SbgVeranstaltungsrecht.lean`).** „Darf ich auf meiner Feier eine Schaumparty veranstalten?
Nein.“ Das Gesetz erfasst nur öffentliche, allgemein zugängliche Veranstaltungen (§ 1 Abs 1 bis 3); § 1 Abs 4 nimmt weitere aus.
Auf einer privaten Feier gilt § 22 Abs 1 lit c nicht. Das Modell hat dafür keine Eingabe und setzt § 1 voraus, die Frage sagt
das nicht. Vorschlag: Frage auf eine allgemein zugängliche Schaumparty stellen und in der Antwort sagen, dass private Feiern
nicht erfasst sind. Im Dateikopf der Fragen „öffentliche Veranstaltungen“ schreiben.

**1.2 `frage_spielhalle_500m`.** „Spielhalle mit vier Geldautomaten … Offen.“ Ein Automat, mit dem um Geld gespielt wird, ist ein
Geldspielapparat und nach § 22 Abs 1 lit b unabhängig vom Abstand verboten (so auch `frage_geldspielautomat`), außer er
unterliegt dem Glücksspielrecht. ‚Geldautomat‘ heißt sonst Bankomat. Offen ist nur die Abstandsfrage des § 18 Abs 3.
Vorschlag: „vier Automaten, die mit Münzeinwurf laufen und nicht um Geld spielen“, und in der Antwort auf § 22 hinweisen.

**1.3 `frage_vier_apparate`.** „vier Spielautomaten … in meinem Lokal … Ja.“ § 17 Abs 2 lit a nimmt Räume von
Gastgewerbebetrieben aus, wenn keine Vorkehrungen über den regelmäßigen Betrieb hinaus nötig sind (lit b entsprechend für
sonstige Betriebsstätten). Ist das Lokal ein Wirtshaus, kann die Antwort ‚nein‘ lauten. Ursache: `Staetten.Art` lässt nur einen
Fall des Abs 2 zu, die Ausnahmen stehen aber nebeneinander. Vorschlag: Die Frage auf einen Raum stellen, der weder
Gastgewerbe noch Betriebsstätte ist; `genehmigungspflichtig` alle zutreffenden Ausnahmen prüfen lassen (oder die
Exklusivität als Annahme nennen).

## Klasse 2

**2.1 `Bewilligung.besondere`, Verweis in § 7 Abs 1.** Der Text sagt „nicht gemäß § 21 verboten ist“. § 21 ist die
Feuerpolizei, die Verbote stehen in § 22 (so verweist § 10 lit b). Docstring und Eingabe `verboten` setzen still § 22 ein. Das
ist eine nicht ausgewiesene Lesart und ein mutmaßlicher Textfehler. Vorschlag: als Lesart unter ‚Annahmen‘ nennen, Wortlaut
zitieren, Seite unter `site/fehler/` nach AGENTS.md 8a (nach Prüfung der Fassungsgeschichte).

**2.2 `Staetten.genehmigungspflichtig`, lit d.** Die Eingabe `gefaehrdend` wird als „besondere Anlagen, die Gefahren verursachen
können“ beschrieben (ebenso Annahme 1). § 17 Abs 2 lit d erfasst auch Anlagen, die „eine Gefährdung oder Beeinträchtigung der
Umgebung, insbesondere durch Lärm, Staub, Abgase, Abfälle und Abwässer“ verursachen können. Wer nach dem Docstring bei einer
lauten Tonanlage ‚nein‘ einsetzt, erhält fälschlich Genehmigungsfreiheit. Vorschlag: Docstring und Annahme ergänzen.

**2.3 `Staetten.zulassenDarf`.** Verlangt immer Bewilligungsbescheid oder Anmeldebescheinigung. Nach § 13 Abs 2 und 3
ausgenommene Veranstaltungen haben keine; das Modell antwortet dann ‚darf nicht zulassen‘. Der Wortlaut des § 19 Abs 1 gibt das
her, der Zweck spricht dagegen. Vorschlag: Eingabe ‚von der Anmeldung ausgenommen‘ mit offenem Ergebnis, oder die Lesart nennen.

**2.4 § 17 Abs 3 fehlt.** Die gleichartige Genehmigung eines anderen Bundeslandes für betriebstechnische Einrichtungen im
Umherziehen und die ersetzende Genehmigung der Bezirksverwaltungsbehörde sind nicht modelliert und stehen nicht unter
‚Nicht modelliert‘ (dort erst ab Abs 5). Das Prüfblatt nennt „Abs 1-4“ als modelliert. Vorschlag: ergänzen oder ausweisen, auch
in der Beschreibung von `genehmigt` bei `zulassenDarf`.

**2.5 `Verbote.bezeichnung`, `abtraeglich = .offen`.** Ergibt `verbotenAusnahmeMoeglich`, weil nur `== .ja` geprüft wird. § 24
Abs 1 erlaubt die Ausnahme nur, wenn die Bezeichnung nicht abträglich ist; ist das offen, ist auch die Möglichkeit offen
(AGENTS.md: keine stille Projektion einer Wertung). `festspiele_zeitraum` hält das falsche Ergebnis fest. Vorschlag: eigener
Ausgang ‚verboten, Ausnahme offen‘.

## Klasse 3

**3.1 `Verbote.apparatVerboten`, Warenausspielung.** Lesart 1 nimmt Warenausspielungen auch vom Verbot verrohender oder
sittlich verletzender Apparate aus. Die Gegenlesart (nur vom Verbot als Geldspielapparat) ist möglich; kein Satz zeigt den
Unterschied. Vorschlag: bei Warenausspielung mit Verrohung oder Sittenverletzung `.offen`.

**3.2 `Staetten.spielhalle` und `spielhallenVerbot`.** `apparate` ist eine bloße Zahl. Dass nur Apparate mit Geldeinwurf und
wenigstens teilweise automatischem Ablauf zählen, steht nur beim einen Docstring als Teil der Regel, nicht als Bedeutung der
Eingabe. Bei `abstandMeter` fehlt, dass Jugendeinrichtungen „vornehmlich von Kindern oder Jugendlichen“ besucht sein müssen.
Vorschlag: beide Eingaben so beschreiben.

**3.3 `Staetten.naechstePruefung`.** `none` heißt sowohl ‚keine Pflicht‘ als auch ‚letzte Prüfung vor dem 1. 5. 2026‘. Im zweiten
Fall besteht die Pflicht nach § 19 Abs 2 seit 1. 5. 2026. Annahme 4 nennt die Verschiebung eine offene Frage, die Funktion gibt
aber nur einen Tag. Vorschlag: getrennte Ausgänge; Ende als Spanne, wenn der Tag frei ist, sonst die Lesart klar benennen.

**3.4 `Strafen.aufsicht`.** Der Docstring sagt „Der Vorrang der lit a vor lit c folgt dem Aufbau“, der Code gibt für Klein- und
LPD-Gebiet `none`. Das widerspricht sich; `none` ist zudem dasselbe wie ‚vor Inkrafttreten‘. Vorschlag: Satz streichen und einen
Konstruktor `offen` führen. Ebenso `bezeichnung` bei `verwechselbar = .offen`.

**3.5 `Strafen.verfallSpielapparat`.** Identität, kein Modell (AGENTS.md, ‚keine Scheinparameter‘). Vorschlag: entfernen und § 30
Abs 3 ausweisen, oder mit den Merkmalen (Aufstellen oder Betreiben entgegen dem Gesetz, Apparat samt Inhalt) modellieren.

**3.6 `frage_strafe_spielapparat`.** Die Freiheitsstrafe steht als Primärstrafe unter den Schranken des § 11 VStG, die
Mindeststrafe kann nach § 20 VStG unterschritten werden. Beides fehlt in Antwort und ‚Nicht modelliert‘. Vorschlag: ein Satz in
der Antwort, §§ 11 und 20 VStG ausweisen.

**3.7 `Strafen.schicksal`.** `meldung` verlangt Meldung samt Eigentumsnachweis. § 27 Abs 2 letzter Satz und Abs 3
stellen auf das Melden ab; ob eine Meldung ohne Nachweis den Verfall hindert, ist offen. Vorschlag: als Lesart nennen.

**3.8 `Bewilligung.Entzug`.** `missbrauch`, `verschulden`, `voraussetzungWeggefallen` sind Wertungen als `Bool`. Vorschlag: `Wertung`.

**3.9 `Bewilligung.Verurteilung`.** `tage` wird nur bei `monate == 3` gelesen; 0 Monate und 100 Tage gelten als unschädlich.
Vorschlag: im Feld sagen, dass `tage` kleiner als ein Monat sein muss.

## Klasse 4

**4.1** `Bewilligung`, ‚Befunde‘: „Bewilligung eines Mitgliedstaats der Schweizer Eidgenossenschaft“ ist falsch; gemeint ist eine
Schweizer Bewilligung.

**4.2** Die Köpfe von `Bewilligung`, `Staetten`, `Strafen` und `Verbote` sagen, vor dem 1. 5. 2026 gäben die Funktionen `none`.
`versicherungSperre`, `entziehungNachParagraf10`, `spielhalle`, `giltAlsGenehmigt`, `strafbarNachC` und `verfallSpielapparat`
haben keinen Stichtag. Vorschlag: „die Funktionen mit Stichtag“.

**4.3** ‚Nicht modelliert‘: § 26 Abs 3 Satz 1 (Befugnis zur sofortigen Beendigung) und § 18 Abs 2 Satz 1 (Verkehrsgutachten)
fehlen. `Anmeldung` nennt § 33 Abs 3 bis 5 nicht mehr, Abs 4 ist nirgends modelliert (in `Staetten` ausgewiesen).

## Prüfblatt und Rechtsprechung

Nachgelesen: §§ 1, 5, 11 und 20 (Gesamtfassung im Zwischenspeicher).

* § 1, „no effect: Ausnahmen vorausgesetzt“: für die Fragen nicht wirkungslos (Fund 1.1). Die Einstufung sollte
  „changes a result“ heißen und das Merkmal ‚öffentlich‘ nennen. Zu § 1 Abs 4 lit i: Die Ausnahme gilt nicht für die
  Veranstaltungsstätten (Abschnitte 4, 6 und 7).
* §§ 5 und 11: Einstufung bestätigt.
* § 20: Einstufung bestätigt.

Wiederholte Abfragen (`ris.py judikatur`, VwGH): ‚Salzburger Veranstaltungsgesetz Spielapparate‘ und ‚Salzburger
Veranstaltungsgesetz‘ in den Rechtssätzen je 0 Treffer; ‚… Geldspielapparat‘ in den Entscheidungstexten 0 Treffer. Die Angabe
im Prüfblatt ist damit nicht widerlegt.

Zitate in „…“ der Module wurden maschinell gegen die gespeicherten Texte verglichen; keine inhaltliche Abweichung.

## Erledigung

| Fund | Was getan |
|---|---|
| 1.1 | Frage auf eine allgemein zugängliche Schaumparty gestellt, private Feiern ausgenommen; Dateikopf der Fragen nennt öffentliche Veranstaltungen. |
| 1.2 | Frage auf Automaten mit Münzeinwurf ohne Gewinn umgestellt, Hinweis auf § 22. |
| 1.3 | Frage auf einen Raum außerhalb von Gastgewerbe und Betriebsstätte gestellt; Kopf und Docstring in `Staetten` sagen, dass eine zutreffende lit genügt. |
| 2.1 | Verweis „§ 21“ in § 7 Abs 1 im Kopf von `Bewilligung` als Lesart § 22 (mutmaßlicher Verweisfehler) ausgewiesen. Eine Seite unter `site/fehler/` braucht ein Issue und ist nicht angelegt. |
| 2.2 | Docstring von `genehmigungspflichtig` nennt die Gefährdung oder Beeinträchtigung der Umgebung. |
| 2.3 | `zulassenDarf` hat die Eingabe `anmeldefrei` und gibt ohne Nachweis dann `offen`. |
| 2.4 | § 17 Abs 3 modelliert (`genehmigungVorhanden`). |
| 2.5 | `bezeichnung` gibt bei offener Abträglichkeit `verbotenAusnahmeOffen`. |
| 3.1 | Warenausspielung mit verrohendem oder sittlich verletzendem Inhalt ist `offen`; Satz `warenausspielung_nie_ja`. |
| 3.2 | Docstrings von `spielhalle` und `spielhallenVerbot` beschreiben die Eingaben. |
| 3.3 | `naechstePruefung` unterscheidet `keinePflicht`, `bis` und `altfall`. Die Verschiebung an einem freien Tag bleibt wie im Kopf beschrieben offen (rechnerischer Tag). |
| 3.4 | `aufsicht` und `bezeichnung` haben den Ausgang `offen`; die Behauptung eines Vorrangs ist gestrichen. |
| 3.5 | `verfallSpielapparat` entfernt und unter „Nicht modelliert“ genannt. |
| 3.6 | Antwort der Frage und „Nicht modelliert“ nennen §§ 11 und 20 VStG. |
| 3.7 | Meldung ohne Eigentumsnachweis als Lesart im Kopf von `Strafen`. |
| 3.8 | Die Merkmale von `Entzug` sind Wertungen. |
| 3.9 | Docstring: `tage` sind die Resttage unter einem Monat. |
| 4.1 bis 4.3 | Prosa korrigiert, „Nicht modelliert“ ergänzt. |
