# Semantisches Review vom 26. Dezember 2026: Gemeinde-Vertragsbedienstete Steiermark und Salzburg, Urlaub und Auflösung (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/StmkGVBG/Verbrauch.lean`, `AustrianLawLean/StmkGVBG/Aufloesung.lean`, `AustrianLawLean/SbgGVBG/Verbrauch.lean`,
`AustrianLawLean/SbgGVBG/Aufloesung.lean`, `AustrianLawLean/Fragen/GemeindedienstUrlaubAufloesung.lean`.

## Prüfumfang

* Zuerst Normtext samt Inkrafttretensbestimmungen, dann die Fragen (mit Antworttext), dann die Module.
* Drei nicht modellierte Stellen gelesen: Sbg § 43 (Verfall; wirkt nur auf die Eingabe `alterUrlaubNichtVerfallen`), § 55
  (Pflegefreistellung; Voraussetzung der Eingabe bei § 45 Abs 6), § 47 (Urlaubsentschädigung; kein modelliertes Ergebnis betroffen).
* Rechtsprechung: ‚Gemeinde-Vertragsbedienstetengesetz Entlassung‘ (Justiz, Entscheidungstexte) wiederholt. Als Suchworte 18 Treffer wie
  angegeben; als Norm abgefragt 0. Die Köpfe sollten ‚Suchworte‘ sagen.
* Mit `#eval` nachgeprüft: `entlassungAnfechtbar` am 5. und 6. April 2027, `bekanntgabeRechtzeitig` am 30. November 2026.

## Gesamturteil

Noch nicht fertig: Eine öffentliche Antwort nennt ein falsches Fristende (einen Tag zu spät), der Kostenersatz übergeht die nur teilweise
Vereinbarung, und bei der Pflege fallen Voraussetzungen weg, die der Text ausdrücklich für anwendbar erklärt.

**Funde: Klasse 1: 1, Klasse 2: 6, Klasse 3: 5, Klasse 4: 5.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `Fragen/GemeindedienstUrlaubAufloesung.lean`, `frage_sbg_anfechtung`; `SbgGVBG/Aufloesung.lean`, Docstring von `sbg_anfechtung_grenzen` | Ostersonntag 2027 ist der 28. März, Ostermontag der 29. März. Die drei Monate ab 4. Jänner 2027 enden am Montag, 5. April, nicht am 6. April. Der Code rechnet richtig (`entlassungAnfechtbar` am 6. April: `some .nein`), die Prosa nennt das Gegenteil; wer ihr folgt, ficht am 6. April verspätet an. Derselbe Fehler steht im Prüfblatt unter den Grenztagen. | ‚Der 4. April ist ein Sonntag, die Frist endet am Montag, 5. April 2027.‘ Im Satz den 6. April statt des 7. April als erstes `nein` prüfen. |

## Klasse 2: Widerspruch zum Text oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `SbgGVBG/Aufloesung.lean`, `ausbildungsErsatz` | § 114 Abs 5: Vereinbart werden kann, dass die Kosten „ganz oder teilweise zu ersetzen sind“. Die Funktion nimmt immer den vollen Ersatz an. Bei vereinbarter Hälfte, 6 000 Euro und 24 Monaten sind es 1 500, nicht 3 000 Euro. | Vereinbarten Ersatzbetrag (oder Quote) als Eingabe; die Schwelle weiter an den Kosten messen. |
| 2.2 | `Fragen/…`, `frage_sbg_ausbildungskosten` | ‚Kündigt selbst nach zwei vollen Jahren seit dem Abschluss‘: Maßgeblich ist, wie lange das Dienstverhältnis nach der Ausbildung gedauert hat. Es endet erst mit Ablauf der Kündigungsfrist (§ 114 Abs 1 Z 6), also mit mehr als 24 vollen Monaten; die Hälfte stimmt dann nicht. Die volle Vereinbarung ist auch nicht genannt. | ‚Das Dienstverhältnis endet durch ihre Kündigung 24 volle Monate nach Abschluss; vereinbart war der volle Ersatz.‘ |
| 2.3 | `StmkGVBG/Aufloesung.lean`, `sonderurlaubKind` | (a) § 30 Abs 2 gibt den Anspruch „auf ihr/sein Ansuchen“; das Ansuchen ist keine Eingabe. (b) „bis zu fünf Arbeitstagen“ und Abs 4 (nicht länger als die dem Anlass angemessene Dauer): Die Funktion gibt als ‚noch zu gewährende Tage‘ immer `5 - verbraucht`, also die Obergrenze als festen Anspruch. | Eingabe `ansuchen`; angemessene Tage als Eingabe und `min`, oder den Wert als Höchstmaß benennen. |
| 2.4 | `StmkGVBG/Verbrauch.lean`, `keinAusschluss`, `Verhinderung`; `SbgGVBG/Verbrauch.lean`, `nichtAnzurechnen` | Stmk § 26g Abs 7 erklärt Abs 1 für anwendbar, und Abs 1 enthält ‚nicht vorsätzlich oder grob fahrlässig herbeigeführt‘; das Modell lässt es weg und sagt, der Text schweige. Zudem fehlt die Voraussetzung der ‚notwendigen‘ Pflege eines Angehörigen nach § 30b Abs 2 und 4. Sbg § 45 Abs 6: „Die Abs 1 bis 5 gelten auch“ bei Pflegefreistellung; das Modell übergeht Abs 1 Z 1 und Abs 5, ohne Satz, der den Unterschied zeigt. | Die Ausschlüsse sinngemäß anwenden oder als offene Lesart (`.offen`, wenn die Wertung nicht `.nein` ist) führen; Stmk: notwendige Pflege als Eingabe. |
| 2.5 | `SbgGVBG/Verbrauch.lean`, Kopf ‚Nicht modelliert‘ | ‚§ 45 Abs 2 … die Stunden sind Eingabe‘: `Verhinderung` hat kein Stundenfeld, `freieTage` rechnet nur Werktage. Wer das Ausmaß in Stunden hat (§ 41), bekommt Tage. | Stundenfeld ergänzen (wie in der Steiermark) oder den Satz streichen und Abs 2 als nicht modelliert führen. |
| 2.6 | `StmkGVBG/Verbrauch.lean`, Kopf ‚Geltungsbeginn‘; `mehrauslagenErsatz` | Der Kopf sagt, die Funktionen zu § 26i gäben vor 2016 `none`. `mehrauslagenErsatz` hat weder Jahr noch Tag (die Salzburger Schwesterfunktion hat einen Stichtag). | Parameter `jahr` mit `erstesJahr`. |

## Klasse 3: Überzogen oder Lücke

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `SbgGVBG/Verbrauch.lean`, `anordnungZulaessig` | (a) `fristAbgelaufen = false` gibt `.nein`; § 42 Abs 1 verlangt ausdrücklich nur die erfolgte Aufforderung mit angemessener Frist, der Ablauf ist eine (naheliegende) Lesart und unter ‚Lesarten‘ nicht genannt. (b) Ob ‚maximal zwei Wochen bzw 80 Stunden‘ je Anordnung, je Jahr oder insgesamt gilt, sagt der Text nicht; die Funktion begrenzt nur die einzelne Anordnung, zweimal 80 Stunden gehen durch. (c) Teilzeit: 25 von 38 Stunden ergibt 52,6; § 41 Abs 4 rundet auf. 53 Stunden bekommen ein sicheres `nein`. | (a) und (b) als Lesarten nennen, `stunden` als Summe der schon angeordneten und neuen; (c) zwischen 52,6 und 53 `offen`. |
| 3.2 | `SbgGVBG/Verbrauch.lean`, `bekanntgabeRechtzeitig` | Vorwärts gerechnet: Bekanntgabe am 30. 11. 2026 für den 28. 2. 2027 ist rechtzeitig. Rückwärts (§ 42 Abs 2: ‚im Vorhinein‘) liegt der letzte Tag drei Monate vor dem 28. 2. beim 28. 11. Beide Lesarten gehen am Monatsende auseinander; der Code entscheidet. | Beide Enden rechnen, dazwischen `offen`, mit Beispiel. |
| 3.3 | `SbgGVBG/Aufloesung.lean`, `Ende` | § 114 Abs 5 nennt die vorzeitige Auflösung nach § 119; dazu gehören auch Amtsverlust und Wegfall der Erfordernisse (§ 119 Abs 1 Z 2 und 3). Dafür fehlt ein Konstruktor; `.sonst` (laut Docstring Zeitablauf und Übertritt) gäbe 0. | Konstruktor `amtsverlustOderWegfall` mit Ersatz. |
| 3.4 | `SbgGVBG/Verbrauch.lean`, `teilzeitAusmass` | § 41 Abs 2 Satz 2 (Neuberechnung nach dem durchschnittlichen Beschäftigungsausmaß bei Änderung im Jahr) ist weder modelliert noch unter ‚Nicht modelliert‘ genannt. | Nennen oder `wochenstunden` als Jahresdurchschnitt bezeichnen. |
| 3.5 | `StmkGVBG/Aufloesung.lean`, `zifferTraegt` (lit f) | Zu welchem Tag die zehn Jahre zählen (Ausspruch oder Ende des Dienstverhältnisses), steht weder am Feld `ununterbrocheneMonate` noch unter ‚Lesarten‘. Salzburg stellt ausdrücklich auf das Ende ab, die Steiermark sagt „bereits … gedauert hat“. | Bezugstag als Lesart nennen. |

## Klasse 4: Kleinigkeiten

1. `StmkGVBG/Aufloesung.lean`, `brauchtGemeinderat`: Der Docstring nennt einen Parameter `endeZulaessig`, den es nicht gibt; die Funktion hat
   keinen Stichtag, obwohl § 30 erst in der Fassung seit 1. März 2015 gelesen ist.
2. `SbgGVBG/Verbrauch.lean`, `sbg_teilzeit`: Der Docstring sagt ‚30 von 40 Stunden: 150‘, der Satz prüft 240 Stunden und erhält 180.
3. `SbgGVBG/Aufloesung.lean`, ‚Befunde‘: Die Staffel (ein Achtundvierzigstel je Monat, nach 48 nichts) beweist nicht
   `sbg_ausbildung_monoton` (nur nicht steigend), sondern `sbg_ausbildung_staffel` an Einzelwerten.
4. Stichtage: Die Köpfe sagen, die Funktionen nähmen den Tag der Erklärung und gäben davor `none`; `SbgGVBG.Aufloesung.entlassungsFolge` hat
   keinen Stichtag, `urteilLoestAuf` (beide Länder) nimmt den Abfragetag, nicht die Rechtskraft. `frage_sbg_spaete_kuendigung` übergibt den
   1. März als Stichtag, die Kündigung ist vom 20. Februar.
5. Überschriften und Befunde: Der Salzburger Modultitel nennt ‚Probe‘, modelliert ist dazu nichts. Die steirische Aussage ‚unabhängig vom
   Ausmaß, das im Eintrittsjahr gebührt‘ belegt `stmk_verbrauch_grenze` nicht.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1.1 | Prosa in `frage_sbg_anfechtung` und `sbg_anfechtung_grenzen` berichtigt (Ostermontag 2027 ist der 29. März, Ende 5. April); geprüft wird jetzt der 6. April. |
| 2.1 | `ausbildungsErsatz` nimmt den vereinbarten Betrag („ganz oder teilweise“). |
| 2.2 | Frage nennt den vereinbarten vollen Ersatz und das Ende des Dienstverhältnisses nach 24 vollen Monaten. |
| 2.3 | `sonderurlaubKind` verlangt das Ansuchen und begrenzt auf die angemessene Dauer. |
| 2.4 | Steiermark: Pflege mit Vorsatzausnahme und Notwendigkeit; Salzburg: Abs 6 mit Vorsatz und Erwerbstätigkeit. |
| 2.5 | Kopf berichtigt: § 45 Abs 2 ist nicht modelliert. |
| 2.6 | `mehrauslagenErsatz` nimmt einen Stichtag. |
| 3.1 | Fristablauf als Lesart genannt; Teilzeit zwischen genauem und aufgerundetem Anteil ist `offen`; Grenze je Anordnung genannt. |
| 3.2 | `bekanntgabeRechtzeitig` rechnet vorwärts und rückwärts; bei Abweichung `offen`. |
| 3.3 | Konstruktor `amtsverlustOderWegfall`. |
| 3.4 | § 41 Abs 2 Satz 2 unter „Nicht modelliert“. |
| 3.5 | Bezugstag der zehn Jahre als Lesart genannt. |
| 4.1 bis 4.5 | Docstrings, Kopfsätze, Befunde, Titel und Stichtage berichtigt; `brauchtGemeinderat` gibt vor dem 1. März 2015 `none`. |
