# Semantisches Review vom 25. Dezember 2026: Tatbestände der Polizeistrafgesetze Wien, Oberösterreich, Steiermark (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`WLSG/Tatbestaende.lean`, `OoePolStG/Tatbestaende.lean`, `OoePolStG/Tierhaltung.lean`, `StLSG/Tatbestaende.lean`, `StLSG/Tierhaltung.lean`,
`Landespolizeistrafrecht/Tatbestaende.lean`, `Fragen/PolizeistrafTatbestaende.lean`, die Änderungen an den drei `Strafrahmen.lean`.

## Prüfumfang

* Zuerst Gesetzestexte (Fassungen vom 25. 12. 2026 und ältere Abrufe), Fragentexte und Signaturen gelesen und eigene Antworten notiert
  (Kind am 14. Geburtstag, 720 Minuten und 150 Meter, Tier am 12./13. 8. 2025, Höchststrafe 25./26. 11. 2024, Sechswochenfrist mit
  Ende am Wochenende, Schipiste 16:30/16:31), dann mit dem Modell verglichen. Diese Grenztage stimmen alle überein.
* Gegenbeispiele unten zu 2.1 bis 2.5, 2.7 und 3.1 mit `#eval` nachgerechnet.
* `tools/zitate.py` für die Tatbestands- und Tiermodule: ohne Fehler. Kein vollständiger Gate-Lauf, keine Mutationen.
* Judikaturabfragen wiederholt und unter anderen Normbezeichnungen ergänzt (siehe 2.8).

**Funde: Klasse 1: 0, Klasse 2: 8, Klasse 3: 8, Klasse 4: 7.**

## Klasse 2: Sachliche Widersprüche

**2.1 Verfall sichergestellter Sachen: die zweite Alternative fehlt**
`Landespolizeistrafrecht/Tatbestaende.lean`, `verfallen`.
§ 1 Abs 5 WLSG und § 2 Abs 7 StLSG: verfallen auch, wenn der nachweislich aufgeforderte Berechtigte die Sachen nicht binnen der sechs Monate
abholt. `verfallen ⟨2026,2,10⟩ (some ⟨2026,3,1⟩) ⟨2027,1,1⟩ = some false`, unabhängig davon. Der Beispielkommentar „ein rechtzeitiges
Verlangen verhindert den Verfall“ ist so falsch, und „Nicht modelliert“ nennt die Alternative nicht.
Vorschlag: Eingaben `nachweislichAufgefordert` und `abgeholt : Option Datum`; Verfall auch bei Aufforderung ohne fristgerechte Abholung; Zitat im
Modulkopf um diesen Halbsatz ergänzen.

**2.2 Oö.: Widerstand strafbar ohne jedes Verhalten nach Abs 1**
`OoePolStG/Tatbestaende.lean`, `wegweisungWiderstand`.
Bei offensichtlich unfähigen Personen entfallen nur Anweisung und Abmahnung, nicht das Verhalten nach § 2 Abs 1.
`wegweisungWiderstand ⟨2026,3,1⟩ false false false true true = some true`, ohne dass irgendein Verhalten eingegeben wird; das Beispiel im Modul
legt genau das fest. `WLSG.Tatbestaende.wegweisungZulaessig` macht es richtig (Verhalten nötig).
Vorschlag: Eingabe `verhaltenNachAbs1 : Wertung` voranstellen, Ergebnis `Option Wertung`.

**2.3 Stmk alt: öffentlicher Ort verlangt, den der Text nicht nennt**
`StLSG/Tatbestaende.lean`, `betteleiAlt`.
`LST40003190` Abs 1 lautet „Wer in aufdringlicher Weise … um Geld oder geldwerte Sachen bettelt“: kein öffentlicher Ort, kein Haus zu Haus, und
kein „aggressiv“. `bettelei ⟨2025,3,1⟩ ⟨false, .ja, …⟩ = some .nein`. Das Modell überträgt Merkmale der neuen Fassung.
Vorschlag: In `betteleiAlt` die Bedingung `oeffentlichOderHausZuHaus` streichen; Feld oder Doc-Kommentar so fassen, dass für die alte Fassung nur
„aufdringlich“ zählt (bloß aggressiv: eigenes Feld oder `offen`).

**2.4 Stmk neu: das Veranlassen eines Kindes wird still „nein“**
`StLSG/Tatbestaende.lean`, `betteleiNeu`, Feld `unmuendigeVeranlasst`.
`bettelei ⟨2026,3,1⟩ ⟨true, .nein, .nein, none, false, false, .nein, false, true⟩ = some .nein`, obwohl § 3a Abs 2 das Veranlassen jeder Person
verbietet.
Vorschlag: `|| b.unmuendigeVeranlasst` in `betteleiNeu` neben `veranlasstOderOrganisiert`, mit Beispiel.

**2.5 Hundewiese befreit im Modell auch von § 3b Abs 3**
`StLSG/Tierhaltung.lean`, `hundGesichert`.
„Ausgenommen sind …“ steht in Abs 4 und hebt dort das „jedenfalls an der Leine“ auf. Ob eine Hundewiese auch vom Maulkorb-oder-Leine des Abs 3
befreit (sie ist ein öffentlich zugänglicher Ort), sagt der Wortlaut nicht. Das Modell entscheidet die mildere Lesart unmarkiert:
`hundGesichert … .hundewiese false false false = some true`.
Vorschlag: ohne Maulkorb und Leine auf der Hundewiese `none` (oder Abs 3 anwenden) und die Lesart im Doc-Kommentar samt Beispiel nennen.

**2.6 Oö. § 1a Abs 5 (Versuch) ist behauptet, aber nicht modelliert**
`OoePolStG/Tatbestaende.lean`, `betteleiUebertretung`.
Doc-Kommentar: „`versuch` ist ein nicht vollendeter Versuch“; eine Eingabe `versuch` gibt es nicht, trotzdem steht `@key 10000161/p1a/abs5`.
Vorschlag: Eingabe `versuch` (mit den Merkmalen als Tatplan) ergänzen und beweisen, dass der Versuch ebenso erfasst ist, oder `@key` durch
`@nicht-modelliert` ersetzen und den Satz streichen.

**2.7 Kind ohne jede Bettelei: „ja“**
`WLSG/Tatbestaende.lean`, `bettelei` (Feld `mitKindGeboren`) und `bettelei_kind_unter14`; ebenso `OoePolStG.Tatbestaende.abs3`.
Lit b stellt das Veranlassen zum Betteln und das Mitführen **bei der Bettelei** unter Strafe. Weil beides in einem Feld steckt, gilt
`bettelei ⟨2026,3,1⟩ ⟨true, false, .nein, .nein, .nein, some ⟨2020,1,1⟩⟩ = some .ja`: ein Kind dabei, niemand bettelt. Die genannte Lesart
(„veranlasst genügt“) trägt das für „mitführt“ nicht.
Vorschlag: zwei Felder (`veranlasst`, `mitgefuehrt`); `mitgefuehrt` verlangt, dass gebettelt wird (Oö: `betteltSelbst` oder eine Eingabe
„beim Betteln“).

**2.8 Rechtsprechung: „keine gefunden“ ist falsch**
Modulköpfe `OoePolStG/Tatbestaende.lean` (auch `Tierhaltung` ohne Abschnitt), `WLSG`, `StLSG` und Prüfblatt Abschnitt 3.
Die Abfragen nutzten Normbezeichnungen, die das RIS dort nicht führt. Am 25. 12. 2026: „Oö PolStG“ VfGH 17 und VwGH 102 Treffer;
„LSicherheitsG Wr 1993“ VwGH 19; „LSicherheitsG Stmk 2005“ VwGH 6. Einschlägig mindestens:
VwGH Ra 2025/03/0048 und 84/10/0023 (Öffentlichkeit, § 1 Oö), 90/10/0057 und 81/10/0131 (§ 3 Oö), 89/01/0067 (§ 5 Abs 1 Oö Erfolgsdelikt),
90/01/0004 (gefährliche Tiere), Ro 2015/10/0041 (§ 3b Stmk, Waldweide), Ra 2020/03/0171 (§ 1 Stmk Lärm), 2006/09/0202 (§ 1 Wien: störend
und ungebührlich), 2008/09/0149 (speziellere Lärmregeln gehen § 1 Abs 1 Z 2 Wien vor), 2004/09/0154 (Anstand, Begleitumstände).
Auch der Rechtssatz zu VfGH G132/11 betrifft den Tatbestand (er nennt die organisierte Gruppe als eigene Form; Hinweis zur Lesart `abs1Weit`).
Vorschlag: Abfragen wiederholen, Abschnitte `## Rechtsprechung` und Prüfblatt berichtigen, die Sätze „0 Treffer“ und „keine Rechtssätze“ streichen.

## Klasse 3: Unvollständig oder überzogen

**3.1 `hoechststrafe` gibt 2014 bis 2020 unnötig `none`**
`StLSG/Tatbestaende.lean`. § 4 Abs 1, 2 und 4 nannten seit 1. 1. 2014 (`LST40011224`, Abruf 1. 1. 2014) 2 000 Euro; LGBl 100/2020 änderte nur
Abs 3. Vorschlag: Grenze auf `⟨2014,1,1⟩`, Kopf und Beispiel anpassen.

**3.2 § 8 lit c: „ein Gewerbebetrieb braucht keine Bewilligung“**
`OoePolStG/Tierhaltung.lean`, `## Befunde` (`ausnahme_auch_gefaehrlich`); `Fragen`, `frage_ooe_gewerbe_tier`.
Ausgenommen ist das Halten „im Rahmen von Tätigkeiten“, die der GewO unterliegen, nicht jedes Tier in einem Gewerbebetrieb.
Vorschlag: Frage „… im Rahmen der gewerblichen Tätigkeit gehalten“, Befund ebenso.

**3.3 Wien § 3 Abs 4: rechtmäßige Wegweisung nicht verlangt**
`WLSG/Tatbestaende.lean`, `wegweisungMissachtet`; `frage_wien_rueckkehr`.
„Wer sich bei einer Wegweisung gemäß Abs. 3 …“: weder Eingabe noch Annahme. Vorschlag: Eingabe `wegweisungNachAbs3 : Wertung` (oder ausdrückliche
Annahme im Doc-Kommentar und in der Antwort).

**3.4 Schutzhundeausbildung nur bei Angriff auf Menschen verboten**
`StLSG/Tierhaltung.lean`, `ausbildungVerboten`.
§ 3b Abs 7a verbietet die Ausbildung zu Schutzzwecken und „sonstige vergleichbare Ausbildungen …, die ein gegen den Menschen gerichtetes
Angriffsverhalten beinhalten“. Der Relativsatz gehört jedenfalls zu den vergleichbaren; `ausbildungVerboten … false false = some false` auch für
eine Schutzhundeausbildung. Vorschlag: zwei Eingaben (`schutzausbildung`, `vergleichbarGegenMenschen`), oder die andere Lesart offen führen.

**3.5 Lärm: Name und Befund sagen mehr als der Satz**
`OoePolStG/Tatbestaende.lean`, `musik_ohne_ungebuehr_keine`, `laermBeispiel`.
Befund: „ohne ungebührlich erregten störenden Lärm gibt es nichts zu bestrafen“; der Satz deckt nur `unangenehm = .nein` (nicht störend), nicht
fehlende Ungebühr. `_b` wird nicht gelesen (Scheinparameter), ebenso `_z` in `StLSG.Tatbestaende.ehrenkraenkung`.
Vorschlag: Satz als `¬ (verstoss = .ja ∧ ruecksicht = .ja)`-Fälle (je ein Satz für `verstoss = .nein` und `ruecksichtslos = .nein`); `b`
entweder streichen oder die Ortsbedingung der Z 1 und 2 (nicht Straßen mit öffentlichem Verkehr) auswerten.

**3.6 § 5a: alte Meldung schlägt jeden Widerruf**
`StLSG/Tierhaltung.lean`, `ohneBewilligung`, `alte_meldung_gilt`.
Die fingierte Bewilligung kann nach § 3c Abs 4 widerrufen werden; das Modell hat dafür keine Eingabe und antwortet weiter „nein“.
Vorschlag: Eingabe `widerrufen : Bool`, die Bewilligung und Fiktion aufhebt.

**3.7 Oö. § 10 Abs 4: Übertretung als Voraussetzung fehlt**
`OoePolStG/Tierhaltung.lean`, `tierverfallZulaessig`. Verfallbar sind nur Tiere, die Gegenstand einer Übertretung nach §§ 5 und 6 sind
(`StLSG.Tierhaltung.tierVerfall` hat die Eingabe). Vorschlag: Eingabe `uebertretung5oder6`.

**3.8 „Auf jeden Fall für verfallen erklärt“**
`Fragen`, `frage_stmk_verfall`. § 4 Abs 5 ordnet den Verfall an, aber § 17 Abs 1 VStG (`NOR12063099`) lässt ihn, soweit nichts anderes bestimmt
ist, nur bei Eigentum des Täters oder Mitschuldigen (oder Überlassung in vorwerfbarer Weise) zu. Vorschlag: Frage „Muss die Behörde …“ und die
Einschränkung in der Antwort nennen.

## Klasse 4: Kleinere Unschärfen

* `WLSG` `## Rechtsprechung`, `frage_wien_stille_bettelei`: G134/10 spricht von stiller Bettelei „zur Überbrückung einer Notlage“; die Antwort
  lässt das weg. Die Entscheidung ist eine Zurückweisung.
* `WLSG.Tatbestaende.NachWegweisung.rechtfertigenderGrund`: unbestimmter Begriff als `Bool`; besser `Wertung`. Dass genau 720 Minuten noch
  „innerhalb“ sind, als Lesart kennzeichnen.
* `StLSG.Tierhaltung.nachweisPflicht`: kein Stichtag (Kopf sagt „davor `none`“), Ausnahmen nach Abs 9 Z 6 nicht als nicht modelliert genannt;
  `nachweisBis` rechnet das Fristende von Hand.
* `StLSG.Tatbestaende.verfolgbar`: `true` ohne Prüfung der Verfolgungsverjährung (§ 31 VStG); Name oder Doc-Kommentar („Antrag rechtzeitig“).
* Prüfblatt: § 3d Stmk ist nicht „ohne Wirkung“: Abs 3 ist Tatbestand zu § 4 Abs 3 Z 4; diese Ziffer und Z 3, 6 sind nicht als
  Übertretung modelliert (Oö. hat mit `uebertretung103` das Gegenstück).
* `StLSG/Strafrahmen.lean`: „Die Tatbestände stehen in …“ trifft für § 1 Abs 1 (Lärm) nicht zu; der Grund „keine Begriffsbestimmung“ trägt
  nicht (Wertung möglich, VwGH Ra 2020/03/0171). Stichproben der anderen „ohne Wirkung“-Zeilen (§ 4 WLSG, § 1b Oö): in Ordnung.
* Im geprüften Diff fehlen Importe (`AustrianLawLean.lean`), `site/module.md`, `stand/` und ein Befund in `site/befunde.md`.

## Bestätigt

Zitate E5004/2018 und G134/10 wörtlich richtig; Altfassungen Wien und Oö. §§ 1, 1a, 2 mit den angegebenen Stichtagen verträglich
(§ 1a am 26./27. 9. 2014 im RIS nachgesehen); die Antworten auf die übrigen Fragen stimmen mit der eigenen Vorab-Antwort überein.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | `Landespolizeistrafrecht.Tatbestaende.verfallen`: Alternative „aufgefordert und nicht abgeholt“ als Eingaben ergänzt, Zitat vollständig, Beispiele. |
| 2.2 | `OoePolStG.Tatbestaende.wegweisungWiderstand`: Eingabe `verhaltenNachAbs1` ergänzt. |
| 2.3 | `StLSG.Tatbestaende.betteleiAlt`: Ortsbedingung gestrichen; `aggressiv` als eigenes Feld, in der alten Fassung offen. |
| 2.4 | `betteleiNeu`: Veranlassen einer unmündigen Person ergänzt, mit Beispiel. |
| 2.5 | `StLSG.Tierhaltung.hundGesichert`: Hundewiese ohne Maulkorb und Leine ergibt `none`, Lesart genannt. |
| 2.6 | `OoePolStG.Tatbestaende.strafbarNach1a` rechnet den Versuch (§ 1a Abs 5); `@key` dorthin verschoben. |
| 2.7 | Wien: `veranlasst` getrennt vom Mitführen, das eine Bettelei um Geld voraussetzt; Oö `abs3` verlangt eigenes Betteln. Steiermark: Die Struktur beschreibt eine bettelnde Person (Doc-Kommentar). |
| 2.8 | Abfragen mit den richtigen Normbezeichnungen wiederholt; VwGH 2006/09/0202, Ra 2020/03/0171, Ra 2025/03/0048, 89/01/0067, Ro 2015/10/0041, 2004/09/0154, 2002/09/0146 in die Köpfe aufgenommen. |
| 3.1 | `hoechststrafe` ab 1. Jänner 2014. |
| 3.2 | Befund und Frage auf Haltungen „im Rahmen“ von Tätigkeiten nach der Gewerbeordnung eingeschränkt. |
| 3.3 | `NachWegweisung.wegweisungNachAbs3` als Wertung; `rechtfertigenderGrund` als Wertung. |
| 3.4 | `ausbildungVerboten`: Schutzausbildung und vergleichbare Ausbildung getrennt, offene Lesart. |
| 3.5 | `laerm_braucht_alle_drei` deckt alle drei Merkmale; Scheinparameter und die beiden Aufzählungstypen entfernt. |
| 3.6 | `ohneBewilligung`: Eingabe `widerrufen`. |
| 3.7 | `tierverfallZulaessig`: Übertretung nach §§ 5 oder 6 als Eingabe. |
| 3.8 | Antwort nennt den Vorbehalt des § 17 VStG. |
| 4 | Notlage in der Antwort zu G134/10; 720 Minuten als Lesart; `nachweisPflicht` mit Stichtag, Ausnahmen unter „Nicht modelliert“, `nachweisBis` entfernt; `§ 3d Abs 3` ist Tatbestand zu § 4 Abs 3 Z 4 (dort nicht modelliert); Stmk Lärm als `laerm` ergänzt. § 31 VStG bleibt unter „Nicht modelliert“. Integration folgt im eigenen Commit. |
