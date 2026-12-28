# Review hoefe-notwege-1 (28. Dezember 2026)

Dateien: `AustrianLawLean/NWG/Notweg.lean`, `AustrianLawLean/AnerbG/Anerbenrecht.lean`, `AustrianLawLean/Fragen/HoefeNotwege.lean`. Verglichen mit den RIS-Texten im Zwischenspeicher. Rechtsprechungsangaben nicht nachgeprüft.

| Nr | Klasse | Datei und Deklaration | Befund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | Anerbenrecht `auszahlungsfristW` | Mit `verlangt = true` ist jede Frist von 3 bis 5 Jahren `ja`, auch bei Beeinträchtigung `.nein`. Ohne Leistungsfähigkeit gilt nur die Mindestfrist: „ohne Rücksicht auf die Leistungsfähigkeit des Erbhofs mit wenigstens drei Jahren“. Eine längere Frist braucht weiter „wenn die sofortige Auszahlung … erheblich beeinträchtigen würde“. | Über 3 Jahre hinaus `leistungBeeintraechtigt` verlangen (oder `offen`); Beispiel 5 Jahre, `.nein`, `true`; Befund anpassen. |
| 2 | 1 | Anerbenrecht `auszahlungsfristW`; `frage_auszahlungsfrist` | Es fehlen „Mangels Einigung“, „auf Antrag des Anerben“ und „vorbehaltlich der Bestimmung des § 13 Abs. 3“. Ohne Antrag liefert das Modell `ja`. Eine vereinbarte Frist über 5 Jahre ergibt sicher `nein`, obwohl Abs 2 die von den Miterben vereinbarte Frist kennt. | Einigung und Antrag als Eingaben; § 13 Abs 3 nennen; Frage und Befund („in allen Fällen“) ergänzen. |
| 3 | 1 | Anerbenrecht `versorgungMinderjaehrigW`; `frage_versorgung` | Es fehlt „wenn sie Miterben des Anerben sind“: Ein Kind, das nicht Miterbe ist, erhält `ja`. Es fehlt auch „noch von anderer Seite zu erhalten haben“ (in `selbsterhaltend` nicht genannt) und die Mithilfepflicht „bei sonstigem Verlust“. Die Frage „Mein minderjähriges Kind …“ antwortet „Ja“, ohne zu sagen, dass es Abkömmling des Verstorbenen und Miterbe sein muss. | Miterbe, Unterhalt von anderer Seite und Mithilfe als Eingaben; Frage nennt die Annahmen. |
| 4 | 1 | Anerbenrecht `gewillkuertAnwendbarW` | Ohne Bedingung nach Abs 1 Z 1 bis 3 ergibt sich `nein`. § 8 Abs 5: die Bestimmungen sind anzuwenden, „wenn sich die eingesetzten Miterben einigen, daß einer von ihnen den Erbhof oder dessen wesentliche Teile … als Anerbe übernimmt“. Der Kopf nennt Abs 5 „ohne eigene Rechenregel“. | Einigung als Eingabe (mit Vermächtnis-Vorbehalt) oder sonst `offen`. Auch Alleineigentum (Abs 1) als Eingabe. |
| 5 | 1 | Anerbenrecht `antragsrechtNochW` | Ohne Kalender: Einverleibung 1. 1. 2025 ergibt Ende 1. 1. 2028 (Samstag, Feiertag); ein Antrag am Montag, 3. 1. 2028, ist im Modell `false`. Sonst rechnet das Projekt Fristen über `Grundlagen/Fristende.lean`. Text: „Dieses Recht erlischt drei Jahre nach der Einverleibung“. | Über `Fristfunktion` rechnen oder zwischen den beiden Enden `offen`. |
| 6 | 1 | Fragen `frage_nachtragserbteilung` | „Nein“ ist falsch, wenn der Anerbe beim Tod minderjährig war: „oder, falls er minderjährig ist, nach dem Eintritt der Volljährigkeit“. Die Frage nennt das nicht. | Volljährigkeit des Anerben in Frage oder Antwort als Annahme nennen. |
| 7 | 2 | Notweg `Zulaessigkeit.mangelNachInkrafttreten`, `zulaessigW` | Falscher Bezug: „auf eine nach dem Inkrafttreten dieses Gesetzes eingetretene auffallende Sorglosigkeit“. Nach dem Inkrafttreten eingetreten sein muss die Sorglosigkeit, nicht der Mangel. | Feld und Docstring auf die Sorglosigkeit beziehen. |
| 8 | 2 | Notweg Kopf „Geltungsbeginn“ | „§ 1, …, § 21, …, § 28 gilt für Anträge, die nach dem 31. Dezember 2004 eingebracht wurden“. § 29 Abs 2 erfasst nur „Die §§ 9 bis 20, 25 und 26“; bei § 1 änderte Abs 1 nur „Die Überschrift zu § 1“. | Abs 1 (Inkrafttreten) und Abs 2 (Übergang) trennen. |
| 9 | 2 | Notweg Kopf „Annahmen“, Anerbenrecht Kopf (Monatsfrist) | Begründung „eine Frist, die ein Gericht setzt“ trifft nicht zu: § 14 „beträgt vier Wochen“, § 6 Abs 1 „innerhalb eines Monats“ sind gesetzliche Fristen. | Begründung berichtigen; Lesart als solche stehen lassen. |
| 10 | 2 | Anerbenrecht `geltungsZeit`, `antragRechtzeitigW`, Kopf | Der Stichtag 31. 5. 2019 gilt nach § 22 Abs 5 nur für „Die §§ 1 und 3“, nicht für alle modellierten Paragraphen. `antragRechtzeitigW` prüft zudem den Tag der Feststellung statt des Todestags. | Docstring als vorsichtige Modellgrenze formulieren; Todestag als Eingabe. |
| 11 | 2 | Notweg `pfandrechtW` | `nachweis` heißt laut Docstring nur „erbracht“. Ein verspäteter Nachweis ergäbe `nein`; § 16 verlangt „innerhalb von vier Wochen nach Rechtskraft“. | Feld `nachweisRechtzeitig` oder Nachweisdatum mit `vierWochenEnde`. |
| 12 | 2 | Fragen `frage_zufahrt` | Antwort „Offen“, Satz beweist `.ja`. Ungenannte Annahmen: Mangel/Sorglosigkeit (`false`), keine erhebliche Beeinträchtigung, keine öffentlichen Rücksichten, keine geschlossenen Höfe oder Gärten, keine kürzere Verbindung. | Annahmen nennen; Antwort „nach diesen Annahmen nicht ausgeschlossen“. |
| 13 | 2 | Fragen `frage_verlaengerung` | Gefragt ist „auf drei Jahre“; die Antwort beginnt mit „Nein“, obwohl genau drei Jahre zulässig sind („auf bis zu drei Jahre“). | „Ja, möglich (auf Antrag, bei besonderer Härte), aber nicht länger“. |
| 14 | 3 | Notweg `verlaengerungNichtAusgeschlossenW` | Kein Antragsdatum: auch Altverfahren (§ 29 Abs 2) erhalten ein Ergebnis, anders als im Kopf beschrieben. | `fassung` wie bei den anderen Funktionen. |
| 15 | 3 | Anerbenrecht `nachtragserbteilungW`, `antragsrechtNochW` | Nicht als Eingaben: „durch … Rechtsgeschäfte unter Lebenden“, Unterbleiben nach Abs 3, Antragsberechtigte (Abs 4), Weiterübertragung durch Angehörige (Abs 5). 10-Jahres-Grenze: 1. 6. 2030 ist Samstag, die Verschiebung ist nicht erwähnt. | Eingaben oder ausdrückliche Annahmen; Wochenende als offene Lesart. |
| 16 | 3 | Anerbenrecht `ehegattenAnerbe` | „bei der gesetzlichen Erbfolge“ ist keine Eingabe; `false` liest sich als „nicht Anerbe“, obwohl § 4 Abs 1 dazu schweigt. | Eingabe ergänzen; Name oder Docstring „Anerbe nach § 4 Abs 1“. |
| 17 | 3 | Notweg `nichtAusgeschlossenW` | Der Anspruch steht dem „Eigenthümer“ zu; keine Eingabe und keine Annahme. | Annahme nennen oder Eingabe. |
| 18 | 4 | Notweg Kopf und Docstrings | „§ 2 Abs 1“: § 2 hat im RIS-Text keine Absätze. | „§ 2“. |
| 19 | 4 | Anerbenrecht Kopf; Fragen `frage_leistungsfrist` | `ausschlussW` gibt es nicht (`ausschlussZulaessig`). „§ 6 Abs 1 Satz 1 bis 6 … nicht modelliert“ widerspricht „Satz 2 modelliert“. „Art. 3 … eingeführt“ ist unverständlich. Gesetzesnamen für Tirol/Kärnten weichen von § 21 ab und sind nicht belegt. Antwort „Ja, bis Montag“ auf „Bis wann“; Antragsdatum 1. 3. 2026 liegt nach der Rechtskraft 28. 2. 2026. | Berichtigen. |

## Eigene Antworten vor dem Lesen der Beweise

* Zufahrt: kommt darauf an (§§ 1, 2, 4). Modell: Antwort „Offen“, Satz `.ja` (Nr 12).
* Rechtskraft 28. 2. 2026: Montag, 30. 3. 2026. Ende am Karfreitag: 3. oder 7. 4., strittig. Wie im Modell. Fällt das Ende auf Samstag, Sonntag, Feiertag: nächster Werktag, der Tag danach ist verspätet.
* Verlängerung: ja, bis drei Jahre, auf Antrag und bei Härte (Nr 13). Auszahlung: höchstens fünf Jahre, nur ohne Einigung und auf Antrag; auf Verlangen mindestens drei (Nr 1, 2).
* Zehn Jahre und ein Tag: nein, außer der Anerbe war minderjährig (Nr 6). Tirol: nein, wie im Modell. Versorgung: nur als Miterbe ohne anderen Unterhalt (Nr 3).
* 18. Geburtstag: Anspruch endet, wie im Modell. Grenzen 3/5/10 Jahre: Jahrestag noch innerhalb, Folgetag nicht; bei freiem Tag für das Antragsrecht Verschiebung (Nr 5, 15).
* Fassung NWG: Antrag 31. 12. 2004 alt, 1. 1. 2005 neu, wie im Modell.

## Erledigung

Das Paket ist auf das Notwegegesetz verkleinert: das Anerbengesetz (`AnerbG/Anerbenrecht.lean`) ist aus dem Zweig entfernt, weil es mehr als sechs Befunde der Klassen 1 und 2 trug (Regel „zu breit“ im RUNBOOK). Die Punkte stehen in `PR.md` unter offenen Punkten.

| Nr | Erledigung |
|---|---|
| 1–6, 10, 15, 16, 19 (Anerbengesetz) | Modul und Fragen zum Anerbengesetz entfernt; nicht im Paket. |
| 7 | `Zulaessigkeit.sorglosNachInkrafttreten` statt `mangelNachInkrafttreten`; die Sorglosigkeit, nicht der Mangel, muss nach dem 4. 8. 1896 eingetreten sein (`AustrianLawLean/NWG/Notweg.lean`). |
| 8 | Kopf „Geltungsbeginn“ getrennt nach § 29 Abs 1 (Überschrift zu § 1, §§ 9–20, 21, 25, 26, 28) und Abs 2 (§§ 9–20, 25, 26 nach Antragsdatum). § 1, § 2, § 4 ohne Stichtag. |
| 9 (Notweg-Teil) | Begründung der Frist berichtigt: § 14 setzt eine gesetzliche Frist, keine vom Gericht gesetzte. |
| 11 | `pfandrechtW`: Parameter `nachweisRechtzeitig`; ein verspäteter Nachweis ist `nein`. |
| 12 | `frage_zufahrt`: Antwort „nach diesen Annahmen ja“, Annahmen genannt, Einräumung offen. |
| 13 | `frage_verlaengerung`: Antwort beginnt mit „Ja, möglich, aber nur …“. |
| 14 | `verlaengerungFuer` mit Antragsdatum: `offen` für Verfahren vor 2005 (wie im Kopf). |
| 17 | Annahme „Antragsteller ist Eigentümer“ im Kopf. |
| 18 | „§ 2 Abs 1“ durch „§ 2“ ersetzt (§ 2 hat im RIS-Text keine Absätze). |
| 19 (Notweg-Teil) | Keine Notweg-Angabe betroffen; Fragen neu gefasst. |
