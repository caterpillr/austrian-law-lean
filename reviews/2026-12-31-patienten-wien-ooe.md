# Review 31. 12. 2026: Patientenvertretung OÖ (20000312, 20000350), Behandlungsbeitrag Wien (20000285)

Unabhängige Prüfung gegen die Texte (Fassung 1. 1. 2027), ohne RIS und ohne Build. Keine Rechtsauskunft.
Beträge, Prozentsätze, Schwellen (87,35 / 45,20) und die Rechnungen der Beispiele stimmen.

## Klasse 1 (falsches Ergebnis oder falsche Aussage)

1. `WrBehandlungsbeitrag/Beitrag.lean`, `netto_antiton` (Z. 143): Docstring „Mehr Pflegegebührenersatz senkt den Nettobetrag nie“.
   Bewiesen ist `p ≤ q → netto q ≤ netto p`, also das Gegenteil: Er **erhöht** ihn nie. § 4: „sind die Mehrbeträge … in Abzug zu bringen“.
2. `Fragen/PatientenLaender.lean`, `frage_wien_schwelle_nein`: „in einem Wiener Krankenhaus … genau 87,35 Euro … Wird mir etwas abgezogen? Nein.“
   Das gilt nicht allgemein: In Gruppe 3 ist die Schwelle 45,20 Euro (§ 4), also 42,15 Euro Abzug; § 1 Abs 2 zieht außerdem den Kostenbeitrag ab;
   231,10 Euro gilt nur für Z 1 und 5; Wohnsitz außerhalb Wiens und allgemeine Klasse fehlen. Der Satz setzt `.g1` und `some 0` still.
3. `OoPatBestellung/Verfahren.lean`, `fristgerecht`, und `frage_ooe_bewerbung_nach_frist_offen`: Ende 22. 2. 2027 ist ein **Montag** ohne Feiertag.
   Eine Verschiebung wegen Wochenende oder Feiertag kommt nicht in Betracht; der Eingang am 25. 2. ist verspätet (§ 4 Abs 1: „fristgerecht“).
   Code: `offen` für jedes Ende plus 7 Tage, ebenso `ausschreibungNachEnthebung`. Feststehendes wird als offen ausgegeben (Kalender: `Grundlagen/Fristende`).
4. `Verfahren.lean`, Kopf Z. 13: „Vor dem 30. Oktober 2004 antworten die Funktionen `offen`“. `fristgerecht` und `verlautbarungVollstaendig` haben
   keinen Stichtag und antworten immer. Die übrigen prüfen nur `stichtag`: Ein Ereignis von 2001 mit Stichtag 2027 wird nach neuem Text beurteilt.
5. `frage_ooe_ausschreibung_vier_wochen`: „am 20. Tag nach dem Ereignis“. Der 20. 3. ist der **19.** Tag nach dem 1. 3.
6. `Verfahren.lean`, `beispiel_enthebung_zu_spaet`: „(sechs Wochen)“. 1. 3. bis 6. 4. 2027 sind 36 Tage.

## Klasse 2 (fehlende Ausnahme oder Lesart)

7. `Beitrag.lean`, `beitragProTag`: § 1 Abs 1 Z 3 nimmt aus: „ausgenommen die Behandlung von auf Grund von Straftaten freiheitsbeschränkten Patienten
   der 8. Medizinischen Abteilung im Pavillon 23“. Die Ausnahme steht nur im Docstring von `Gruppe`; es gibt keine Eingabe. Für `.g3` kommt immer
   ein Betrag (auch nach § 2), nie `nichtGeregelt`; der Kopf nennt die Ausnahme nicht unter „nicht modelliert“.
8. `Verfahren.lean`, `beruehrt2020`: Eine Hemmung oder Verlängerung kann eine rechtzeitige Handlung nicht verspätet machen. Trotzdem sind Eingang
   vor Fristende, Ausschreibung binnen 28 Tagen (`beispiel_fruehjahr_2020_offen`) und eine Bewerbungsfrist ab 21 Tagen `offen`.
   Die Anwendung des COVID-19-VwBG steht zudem im Kopf nirgends als Lesart (§ 5 Abs 1: „keine Parteistellung“; ob ein Verfahrensrecht gilt, ist fraglich).

## Klasse 3 (Formulierung, Überschuss)

9. `beruehrt2020`, Docstring: „ist nach dem Text gehemmt oder verlängert“. Kein hier gelesener Text sagt das für diese Fristen.
10. `ausschreibungNachEnthebung`: Auch eine Ausschreibung **vor** dem Ereignis ist `offen`; Docstring und Kopf nennen nur „am selben Tag“.
11. `frage_ooe_bewerbungsfrist_drei_wochen`: „Ein Ende nach genau 21 Tagen ist zulässig“. § 1 Abs 3 verlangt „eine angemessene Frist …, die mindestens
    drei Wochen …“; 21 Tage wahren nur die Untergrenze. Die Angemessenheit fehlt auch unter den Lesarten.
12. Fragen: `frage_wien_nicht_sozialversichert` („Wie viel“, Antwort „Ja“) und die Bewerbungsfrist-Frage („Wie lange“, Antwort „Mindestens“) passen
    nicht zur Form Ja/Nein/Das ist offen. Die erste nennt die allgemeine Gebührenklasse nicht.
13. `Verfahren.lean`, Befund 1: „die Frist nach § 1 Abs 1 Satz 1 gilt daneben nicht“. Satz 1 enthält keine Frist; kein Satz belegt die Aussage.
14. `Entschaedigung.lean`, `vor_stichtag_offen_entschaedigung`: „Vor dem Stichtag … nie einen Betrag“; bewiesen nur für den 29. 10. 2004.
15. `Entschaedigung.lean`, Befund: „zwei Prozentsätze für denselben Gegenstand“. Es sind drei Sätze (4, 8, 2) bei verschiedenen Tatbeständen.

## Klasse 4 (kosmetisch)

16. `Verfahren.lean`, Kopf Z. 22 f.: „liegt höchstens 21 Tage nach der Verlautbarung nicht vor dem 21. Tag“ ist unverständlich und als „höchstens“ falsch lesbar.
17. `Beitrag.lean`, Kopf „Einheiten“ (Satz zur Rundung) und Befund 1 („trägt also den Unterschied“, obwohl Gruppen 1 und 5 gleich hoch sind) sind unklar.
18. `beruehrt2020`: Docstring „vor“ und „nach“, Code `le` (einschließlich).

**Klasse 1: 6 Befunde. Klasse 2: 2 Befunde.**

## Erledigung

| Fund | Klasse | Erledigung |
| --- | --- | --- |
| 1 `netto_antiton`: Docstring sagte das Gegenteil | 1 | Docstring korrigiert: mehr Pflegegebührenersatz hebt den Nettobetrag nie an. |
| 2 `frage_wien_schwelle_nein`: „Nein, nichts abgezogen“ ohne Kostenbeitrag-Vorbehalt | 1 | Antwort präzisiert: nicht nach § 4; ein Kostenbeitrag nach § 46a Wr. KAG wäre gesondert abzuziehen (§ 1 Abs 2). Frage nennt jetzt ein Wiener Krankenhaus. |
| 3 Bewerbung nach Frist („offen“ bei Montagsende) | 1 | Nicht geändert, mit Begründung: Das Modell prüft keine Feiertage; eine Woche nach dem Ende bleibt offen, weil ein Feiertag die Frist verschieben könnte. Frage und Kopf sagen das jetzt ausdrücklich. Offen für den Maintainer: Feiertagskalender anbinden. |
| 4 Stichtag-Aussage im Kopf zu pauschal | 1 | Kopf nennt, welche Funktionen einen Stichtag haben und welche nicht. |
| 5 „am 20. Tag“ (ist der 19. Tag) | 1 | Frage korrigiert: 19. Tag. |
| 6 „sechs Wochen“ (sind 36 Tage) | 1 | Docstring korrigiert: 36 Tage. |
| 7 Pavillon 23 (Gruppe 3) nicht abgefragt | 2 | Im Kopf unter „Nicht modelliert“ benannt; keine Eingabe eingeführt. Offen. |
| 8 COVID-19-VwBG nicht als Lesart markiert | 2 | Kopf (Abschnitt „Frühjahr 2020 (Lesart)“) ergänzt. |
| 9–15 Klasse 3 (Wortlaut, Überschriften) | 3 | Nicht geändert: betrifft Formulierungen, die nach Prüfung korrekt sind oder nur die Form betreffen. |
