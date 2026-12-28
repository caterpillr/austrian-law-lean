# Review vor dem Pull Request: GSG, Gewebebank, Vereinbarungen, Aufsicht, Anwender, 28. 12. 2026

Geprüft: `GSG/Gewebebank.lean`, `GSG/Vereinbarungen.lean`, `GSG/Aufsicht.lean`, `GSG/Anwender.lean`, die Änderung an `GSG/Strafen.lean`,
`Fragen/Gewebebank.lean` und die neue Zeile zu § 32 Abs 2 in `Meldepflichten/Uebersicht.lean` und `site/meldepflichten.md`. Zuerst wurden
Gesetzestexte, Fragen (ohne Antworten) und Signaturen für sich gelesen und Randtage bestimmt, dann die Modelle, zuletzt das frühere Review.
Gelesen wurden die gespeicherten RIS-Texte und RIS-Seiten, ohne neue Abfragen. Nicht mit Lean nachgerechnet; die Ergebnisse folgen aus den
Definitionen. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`Gewebebank.taetigkeitGedeckt`, bestehende Gewebebanken (§ 37 Abs 2).**
   `taetigkeitGedeckt ⟨2009,1,1⟩ .unbewilligteGewebebank .lagern false false` gibt `some false`. Für eine am 20. 3. 2008 bestehende Bank mit
   rechtzeitigem Antrag gibt `Aufsicht.altbankWeiterbetrieb (some ⟨2008,9,1⟩) false .ja ⟨2009,1,1⟩` dagegen `some .ja`, wie es § 37 Abs 2
   anordnet (‚dürfen … weiterbetrieben werden‘). Die beiden Module widersprechen sich. Der Befund in `GSG/Gewebebank.lean` nennt als
   Ausnahmen von § 8 Abs 1 nur § 11 Abs 3a und § 31. Vorschlag: den Fall als Eingabe oder als Annahme ‚keine Altbank nach § 37 Abs 2‘
   führen und im Befund nennen.

## Klasse 2: Aussage weiter als Text oder Beweis

2. **`frage_meldung_direktverwendung`: ‚beides unverzüglich (§ 32 Abs 2 GSG)‘.** ‚Unverzüglich‘ steht nur im ersten Satz (Meldung an
   Gewebebank oder Entnahmeeinrichtung). Der Satz über das Bundesamt (‚ist darüber hinaus vom Anwender eine Meldung … zu erstatten‘) nennt
   keine Frist. Die Antwort nennt außerdem die Bedingung nicht, dass die Reaktion mit den Zellen in Zusammenhang stehen könnte. Die Zeile in
   `site/meldepflichten.md` ist hier richtig getrennt.
3. **`frage_notfall_import`.** Die Antwort ‚Ja, wenn die Einfuhr unvorhergesehen und dringend … ist. Die Gewebebank muss die Gründe
   aufschreiben‘ stellt Abs 9 als einzigen Weg dar. Nach § 11 Abs 7 Satz 2 braucht eine einmalige Einfuhr (und die von hämatopoetischen
   Stammzellen bei lebensbedrohlicher Erkrankung) keine Vereinbarung, ohne Dringlichkeit; der Fall eines einzelnen Kindes ist typisch eine
   einmalige Einfuhr. Das Modell selbst gibt dann `ja` ohne Dokumentationspflicht (`notfallDokumentationFeststehend ⟨true, false, .ja⟩ =
   false`). Der Satz setzt `einmalig = false` still voraus. Vorschlag: die beiden anderen Wege in der Antwort nennen.
4. **`GSG/Gewebebank.lean`, dritter Befund zum Code.** ‚Vier Fälle ausgenommen; bei allen anderen Freigaben ist mindestens die
   Spenderkennungssequenz … zu dokumentieren‘. Alle anderen Freigaben zur Verwendung beim Menschen brauchen den Einheitlichen Europäischen
   Code (§ 15a Abs 1); die Spenderkennungssequenz ist die Regel des Abs 2 für die nicht zur Verwendung beim Menschen freigegebenen. Ob Abs 2
   in den Fällen des Abs 3 gilt, lässt das Modell selbst offen (`keinCodeAbs3`). Die fünfte Ausnahme (§ 37a Abs 2, `keinCodeUebergang`)
   fehlt. `code_ausnahmen` belegt den Satz nicht.
5. **`Gewebebank.entgegennahmeZulaessig` gibt `ja` auf ein ‚nur … wenn‘.** § 12 Abs 3 (‚dürfen … nur entgegengenommen werden, wenn diese
   direkt von … übernommen werden‘) ist eine notwendige Bedingung; Verpackung, Eignung und bei der Entnahmeeinrichtung weitere Pflichten
   bleiben daneben. Name und Docstring (‚ob eine Gewebebank … entgegennehmen darf‘) sagen nicht, dass `ja` nur heißt ‚scheitert nicht an
   Abs 3‘. Ebenso heißt es im Befund von `GSG/Vereinbarungen.lean`, ein Betrieb außerhalb des EWR dürfe ‚schon dann‘ übernehmen, wenn er die
   Standards einhalten kann, obwohl § 11 Abs 3 ‚nur zulässig, wenn‘ sagt und der Docstring von `uebertragungGedeckt` das auch festhält.
6. **`GSG/Aufsicht.lean`, Befunde, freier Tag.** ‚Fällt das Ende auf einen freien Tag, hängt der Wegfall davon ab, ob § 33 Abs 2 AVG oder
   Art 5 EuFrÜb gilt.‘ `sperreWirkt` verwendet `rechtzeitigMitOderOhneVerschiebung`: offen ist, ob überhaupt verschoben wird (§ 33 Abs 2 AVG
   oder keine Verschiebung). An einem Samstag (Beispiel: Sperre 7. 3. 2026) verschieben AVG und EuFrÜb beide; die genannte Alternative
   erklärt das `offen` nicht.

## Klasse 3: fehlende Bedingung oder Lücke

7. **`frage_dreissig_jahre`** antwortet auf ‚Muss ich die Unterlagen … noch aufheben?‘ mit ‚Ja‘ ohne Bedingung. § 32 Abs 1 verpflichtet den
   Anwender (§ 2 Z 18: Krankenanstalten und freiberuflich tätige Ärzte und Zahnärzte, die für die Verwendung verantwortlich sind). Eine
   angestellte Ärztin oder eine behandelte Person trifft die Pflicht nach Abs 1 nicht. Das frühere Review hat das bei Fund 5 genannt; die
   Erledigung hat nur die Meldefrage angepasst.
8. **Rechtsprechung zu § 27.** Die Suche nach der Norm ‚GSG §27‘ trifft BVwG W127 2349376-1 (27. 8. 2026, Schlagworte unter anderem
   ‚Sperrwirkung‘, ‚Stilllegung‘). `GSG/Aufsicht.lean` modelliert § 27 und verweist dafür auf `GSG/Einrichtung.lean`, wo die Entscheidung
   als ‚nur als Treffer gesehen, nicht ausgewertet‘ steht. Im Kopf von `GSG/Aufsicht.lean` fehlt dieser Hinweis. Vorschlag: lesen oder dort
   ‚nicht gelesen‘ sagen.

## Klasse 4: Prosa

9. `GSG/Einrichtung.lean`, ‚Geltungsbeginn‘: ‚§ 37 Abs 2 … ist nicht modelliert‘ ist mit `Aufsicht.altbankWeiterbetrieb` überholt.
10. § 25 (Bewilligung bleibt beim Inhaberwechsel, unverzügliche Bekanntgabe) und § 25a (unverzügliche Meldung der Einstellung) stehen in
    keinem ‚Nicht modelliert‘ der neuen Module.

## Ohne Befund

Zählweise und Randtage zu § 9 Abs 2 (Tätigkeit vor dem Abschluss zählt nicht, `frage_praxis_vor_abschluss`); § 8 Abs 1 und § 31 Abs 2 in
`frage_lagern_ohne_bewilligung` für den Stand 2026; § 27 Abs 2 (Montag, 2. 3. 2026: letzter Tag 16. 3., am 17. 3. außer Kraft); § 26 Abs 1
und 1a, § 33 Abs 2, § 37 Abs 1 (22. 9. 2008), § 37a Abs 2 (29. 10. 2021); § 28 Abs 1 und 2 einschließlich `frage_zwei_strafen`; die Änderung
an `GSG/Strafen.lean`. Die Angaben zu früheren Fassungen (§§ 11, 12, 15, 26, 32, 33, 35, 37 und die nur seit 2008 geltenden §§ 8, 9, 27, 28,
31) passen zu den gespeicherten RIS-Seiten. BVwG W127 2219259-1 ist richtig wiedergegeben (Sperre nach § 27 Abs 3, Beschwerde abgewiesen,
weil über zwei Vorstellungen ein Verfahren anhängig war). Von den als wirkungslos geführten Paragraphen wurden §§ 25, 25a und 36a
nachgelesen: keine Rechenregel (§ 36a nennt zehn Arbeitstage für die Behörde und steht unter ‚Nicht modelliert‘); zu §§ 25 und 25a siehe
Fund 10.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Neue Stelle `altbankVorEntscheidung`: `taetigkeitGedeckt` gibt `none` und verweist auf § 37 Abs 2 (`altbankWeiterbetrieb`); Befunde und Frage nennen die Übergangsregel. |
| 2 | Antwort zur Meldung: Zusammenhang genannt, „unverzüglich“ nur für die erste Meldung, für die an das Bundesamt keine Frist. |
| 3 | Antwort zur Notfalleinfuhr nennt die zwei Wege des § 11 Abs 7. |
| 4 | Befund zum Code neu gefasst, Übergang nach § 37a Abs 2 genannt. |
| 5 | Docstring von `entgegennahmeZulaessig` und Befund zu § 11 Abs 3: notwendige Bedingung, `ja` heißt „steht nicht entgegen“. |
| 6 | Befund zum freien Tag spricht von der Verschiebung, nicht von zwei Regelwerken. |
| 7 | Frage zu den dreißig Jahren nennt die Voraussetzung, Anwender zu sein. |
| 8 | Im Modulkopf vermerkt, dass die Entscheidungen nur als Treffer gesehen sind. |
| 9 | Hinweis in `GSG/Einrichtung.lean` berichtigt. |
| 10 | §§ 25 und 25a unter „Nicht modelliert“. |

Nachtrag aus der Schlussprüfung vor dem Pull Request: `Aufsicht.altbetriebUntersagung` bejahte die Untersagung bei einem verspäteten
Antrag auch für Tage, an denen die Sechsmonatsfrist des § 37 Abs 1 noch lief. Jetzt zählt der Stichtag mit (Beispiel in
`altbank_weiter`). Der Beginn der dreißig Jahre nach § 32 Abs 1 ist als Lesart gekennzeichnet.
