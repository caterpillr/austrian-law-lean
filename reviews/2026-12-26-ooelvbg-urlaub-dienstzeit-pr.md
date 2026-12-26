# Zweites Review: Oö. LVBG, Dienstzeit, Dienstverhinderung, Urlaub, Pflegefreistellung, Ausbildungskosten

Gegenstand: `OoeLVBG/Arbeitszeit.lean`, `OoeLVBG/Ausbildungskosten.lean`, `OoeLVBG/Dienstverhinderung.lean`,
`OoeLVBG/Freistellungen.lean`, `OoeLVBG/Urlaub.lean`, `Fragen/OoeLandesbedienstete.lean`, samt dem Nachtrag nach dem Gate im ersten
Review. Kein Lake-Lauf; Ergebnisse stammen aus den bewiesenen Sätzen oder sind von Hand nachgerechnet.

## Schritt 1: eigene Antworten aus dem Wortlaut

Einschränkung: Beim Sichten des Diffs waren die Antworten der Fragen und das erste Review schon zu sehen. Die Antworten unten sind am
Normtext hergeleitet, aber nicht blind entstanden.

| Punkt | Antwort |
| --- | --- |
| Wer ist erfasst? | privatrechtlich Bedienstete des Landes (§ 2 Abs 1), auch mit Oö. GG 2001 (§ 1 Abs 3); nicht die Gruppen des § 2 Abs 2 (u. a. Landesvertragslehrpersonen, Land- und Forstarbeiter, Kollektivvertrag, Lehrlinge, Ferialkräfte, Praktikum); Vertragslehrer des § 61 mit Sonderregeln |
| § 29, sechstes Jahr, Tag 60 / zweites Jahr, Tag 100 | voll / aus § 29 nichts (außer Dienstunfall u. a.) |
| § 29 Abs 5 und 9 | sechs Monate nach Wiederantritt noch Fortsetzung; Jahresende Vortag oder Jahrestag |
| § 42, Urlaub 2026 | 31. 12. 2028 ganz, 1. 1. 2029 Hälfte, 1. 1. 2030 nichts |
| § 45, Ende 30. 6. 2026, ganzes Jahr davor, 200 Stunden, 40 verbraucht | 181 Tage von 365: 59,17 Stunden (3550 Minuten); unberechtigter Austritt 39,33 Stunden (2360 Minuten) |
| § 45 Abs 4, Ende 31. 12. 2026 | Erklärung 30. 6. genügt, 1. 7. nicht |
| § 47 Abs 5 | 43. Lebensjahr vor dem 1. 1. vollendet: Geburt bis 1. 1. |
| § 50, Kind geboren 1. 3. 2015 | 28. 2. 2027 noch zweite Woche, 1. 3. 2027 nicht; Begleitung nach Z 3 nur beim erkrankten Kind |
| § 59, 30 Kalendermonate nach dem Abschlussmonat | Hälfte |
| § 23a, § 23f | 13 Stunden, Ausnahmen Abs 2 und 5; nicht für Betriebe und Leitende nach § 23f Abs 1 lit a und b |
| April 2020 | §§ 29, 34, 59 rechnen nach den damals geltenden, im Wortlaut gleichen Fassungen (§ 59 Abs 1 bis 6 gegen die Fassung ab 2015 verglichen); § 50 und § 45 ohne Antwort |

## Ergebnis

Staffeln, Schwellen und Verfallstermine stimmen. Die Änderung in `Arbeitszeit` (Stichtag in jeder Funktion) stimmt. Funde: keiner der
Klasse 1, drei der Klasse 2, fünf der Klasse 3, Unschärfen der Klasse 4.

## Funde

### 1. Klasse 2: Das Austrittsbeispiel passt nicht zu seinem Datum

`Fragen/OoeLandesbedienstete.lean`, `frage_austritt`; `OoeLVBG/Urlaub.lean`, `austritt_kuerzt`, `ersatzAusmass`. Beispiel ist das Ende
am 30. Juni 2026 mit `dienstTage = 183`. Bis dahin sind es 2026 höchstens 181 Tage. § 45 Abs 1 stellt auf „der Dauer der Dienstzeit
in diesem Kalenderjahr“ ab. Richtig sind `(3550, 12000)` statt `(3616, 12000)` und `(2360, 12000)` statt `(2413, 12000)`. Die Funktion
nimmt `dienstTage` und `jahresTage` unabhängig vom `endeTag` und rechnet auch 183 Tage zum 30. Juni oder mehr Diensttage als
Jahrestage. Vorschlag: Beispiele auf 181 ändern; `dienstTage` über dem Tag des Jahres von `endeTag` und `jahresTage` ungleich 365 oder
366 passend zum Jahr mit `none` beantworten (oder beides aus `endeTag` und dem Dienstbeginn rechnen).

### 2. Klasse 2: Der Kopf beschreibt die alte Rückwärtsfrist (Nachtrag nach dem Gate)

`OoeLVBG/Urlaub.lean`, `## Lesarten`: „§ 45 Abs 4: Die sechs Monate werden vom Tag der Erklärung vorwärts gerechnet, ohne
Verschiebung an freien Tagen.“ `rueckerstattung` rechnet seit dem Nachtrag mit `BgldLBG.Grab.mindestensMonateVor` vorwärts und
rückwärts und gibt bei Abweichung `none` (etwa Erklärung am 1. Juli 2024, Ende am 31. Dezember 2024: der 30. Juni war ein Sonntag).
Vorschlag: die Lesart durch die Beschreibung der beiden Zählweisen ersetzen und einen Satz mit einem `none`-Fall ergänzen.

### 3. Klasse 2: Begleitung ins Spital auch beim bloß verunglückten Kind

`OoeLVBG/Freistellungen.lean`, `grundLiegtVor`, Zweig `.begleitung`. § 50 Abs 1 Z 3 nennt nur die „Begleitung ihres oder seines
erkrankten Kindes“, anders als Z 1 („erkrankten oder verunglückten“). Das Modell liest dort `erkrankt` nicht; mit `erkrankt := false`
gibt `anspruchRest` die erste Woche. Für Abs 4 wurde dieselbe Unterscheidung nach dem ersten Review eingebaut. Vorschlag:
`l.erkrankt && juengerAls g l.tag 14` mit Grenzsatz, oder die weite Lesart ausweisen und `offen` lassen.

### 4. Klasse 3: Anwendungsbereich (§ 2) fehlt

Kein Modulkopf und keine Frage nennt § 2. Nach § 2 Abs 2 gilt das Gesetz unter anderem nicht für Landesvertragslehrpersonen, Land- und
Forstarbeiter, Bedienstete mit vereinbartem Kollektivvertrag, Lehrlinge, Ferialkräfte und Praktikantinnen; für Beamte gilt es gar
nicht. Das Prüfblatt sagt, die Modulköpfe sprächen vom Vertragsbediensteten; das sagt die Überschrift nicht. Vorschlag: in jedem Kopf
unter `## Nicht modelliert` § 2 mit den Ausnahmen nennen.

### 5. Klasse 3: Die Fragen sind für sich nicht verständlich

`Fragen/OoeLandesbedienstete.lean`. `frage_verfall`, `frage_ooe_krank_im_urlaub`, `frage_austritt` und `frage_zweite_woche` nennen weder
Land noch Oberösterreich; `frage_ooe_behinderung`, `frage_tagesdienst`, `frage_ausbildung`, `frage_stichtag_offen` sagen nur ‚Land‘. Wer
‚beim Land arbeitet‘, kann Beamtin sein. Vorschlag: jede Frage beginnt mit ‚Ich bin Vertragsbedienstete des Landes Oberösterreich
(keine Lehrperson)‘. Die Annahme ‚kein Vertragslehrer‘ fehlt in den Urlaubsfragen weiter (erstes Review, Fund 7).

### 6. Klasse 3: `leitendPauschaliert` erfasst § 23f Abs 1 lit b nur zum Teil

`OoeLVBG/Arbeitszeit.lean`, `Person.leitendPauschaliert`, `schutzGilt`. Nach lit b genügt bei Leitenden, auf die das Oö. GG 2001 nicht
anzuwenden ist, die Abgeltung „durch eine Zulage oder pauschalierte Nebengebühr“. Der Docstring des Feldes nennt nur ‚pauschaliert
abgegoltene Mehrleistungen‘; wer mit Zulage `false` eingibt, erhält `some .ja`. Vorschlag: Docstring um lit a und lit b ergänzen oder
zwei Felder führen.

### 7. Klasse 3: Ein `karenzTage` für zwei Verfallstermine

`OoeLVBG/Urlaub.lean`, `verfall`, `verfallTermine`. Der Docstring verlangt ‚nur Karenztage, die vor dem jeweiligen Verfallstermin
liegen‘, es gibt aber nur eine Zahl für beide. Liegt die Karenz zwischen dem ersten und dem zweiten Termin, hängt die richtige Eingabe
vom Tag `am` ab: Karenz 2029 mit 365 Tagen, `am` 30. Juni 2029 mit 365 gibt die ganzen Minuten (die Hälfte war schon verfallen), `am`
30. Juni 2030 mit 0 gibt 0 (die zweite Hälfte besteht noch). Vorschlag: zwei Eingaben (Karenz vor dem ersten Termin, Karenz danach).

### 8. Klasse 3: Jahresfrist und Ende auch für Vertragslehrer II L; ‚jede Überschreitung‘

* `OoeLVBG/Dienstverhinderung.lean`, `jahresfrist`, `ende`: ohne Eingabe `lehrerIIL`. Nach § 69 Abs 1 und 6 gilt § 29 für II L nicht;
  ihr Dienstverhältnis endet mit dem Ablauf des bezahlten Zeitraums. Vorschlag: in Docstring und `## Nicht modelliert` sagen oder wie
  `anspruch` mit `none` beantworten.
* `OoeLVBG/Arbeitszeit.lean`, `## Befunde`: ‚Jede Überschreitung der 13 Stunden ist auszugleichen‘. Den Ausgleich ordnet § 23a Abs 2
  für die dortigen Tätigkeiten an; Abweichungen nach Abs 5 nennen keinen. Der Satz `ruhe_verlaengerung` entfaltet nur `ruheZusatz`.
  Vorschlag: ‚Überschreitungen nach Abs 2 sind auszugleichen‘ oder den Punkt streichen.

### 9. Klasse 4: Unschärfen

* `frage_lange_krank`: Die Antwort ist verstümmelt (‚sind es unter fünf Dienstjahren sind es‘).
* `frage_ausbildung`: ‚30 volle Monate nach dem Abschluss‘ sollte ‚30 volle Kalendermonate nach dem Abschlussmonat‘ heißen.
* `OoeLVBG/Ausbildungskosten.lean`, `## Befunde`: Die Bezüge zählen für die Schwelle nur, soweit die Ausbildung in oder unter Anrechnung
  auf die Dienstzeit lief (§ 59 Abs 2 Satz 2).
* `OoeLVBG/Urlaub.lean`: Die Modultabelle nennt § 47 Abs 5 nicht. Die Lesart ‚ohne die Erhöhung nach § 35‘ in `zusatzurlaub` steht nur
  im Docstring, ohne Satz, der den Unterschied zeigt (`grundlage`, `grad := 50`: 280 statt 240 Stunden).
* Befundlisten und Modultabellen führen Sätze, die nur eine Definition entfalten (`ruhe_verlaengerung`, `sechzigstel_grenzen`), ohne
  sie so zu kennzeichnen.
* Unmögliche Eingaben werden still gerechnet: `wochenDurchschnittZulaessig` mit mehr als 17 Wochen, `jahresausmass` mit
  Beschäftigungsausmaß über 100, `anspruch` mit `gewicht := 0` (voll ohne Ende).
* `anspruch`: Die Voraussetzung „nach Antritt des Dienstes“ (§ 29 Abs 1) ist weder Eingabe noch genannte Annahme.

## Prüfblatt und Rechtsprechung

Nachgelesen: §§ 39, 43 und 74. §§ 39 und 43 haben keine Wirkung auf die gerechneten Größen. § 74 Abs 2 friert Verweise auf Bundesgesetze
(MSchG, VKG, FLAG) auf die in § 151 Abs 2 Oö. LBG zitierte Fassung ein; auf die Rechnungen wirkt das nicht. Wiederholte Abfrage
(‚Oö. LVBG §50‘, Justiz, Rechtssätze): 0 Treffer, wie angegeben.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Beispiele auf 181 Diensttage (3550 und 2360 Minuten). `ersatzAusmass` leitet die Jahrestage aus `endeTag` ab (Parameter `jahresTage` entfällt) und gibt `none`, wenn mehr Diensttage angegeben sind, als bis zum Ende vergangen sind. |
| 2 | Lesart im Kopf von `Urlaub` neu gefasst; `ooe_sechs_monate_grenze` um den Fall mit `none` ergänzt. |
| 3 | `grundLiegtVor`: Die Begleitung verlangt das erkrankte Kind; Grenzsatz in `gruende`. |
| 4 | § 2 im Abschnitt ‚Nicht modelliert‘ aller fünf Module. |
| 5 | Jede Frage nennt Land Oberösterreich und ‚keine Lehrperson‘. |
| 6 | Docstring von `leitendPauschaliert` nennt lit a und lit b. |
| 7 | `verfallTermine` und `verfall` haben zwei Karenz-Eingaben (vor dem ersten Termin, danach); Beispiele ergänzt. |
| 8 | `jahresfrist` gibt für Vertragslehrer II L `none`; Befund zur Ruhezeit auf § 23a Abs 2 eingeschränkt. |
| 9 | Fragetexte berichtigt; Bedingung im Kosten-Befund; § 47 Abs 5 in der Modultabelle; Satz `zusatzurlaub_neben_behinderung` zur Lesart; `ruhe_verlaengerung` als ausgewiesen gekennzeichnet; unmögliche Eingaben (mehr als 17 Wochen, Beschäftigung über 100, unbekanntes Gewicht) geben `none`; Annahme ‚nach Antritt des Dienstes‘ als Lesart genannt. |
