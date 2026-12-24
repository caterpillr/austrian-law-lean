# Semantische Gegenprüfung: SchBG § 3 Abs 6 Satz 2 und die Materialien (Issue #947)

Stand 24. 12. 2026. Gegenstand: `AustrianLawLean/SchBG/Anspruch.lean` (Kopf und `satz2Erfasst`, `satz2Beginn`, `steuerfreieZaehlen`,
`steuerfreieZaehlenMaterialien` samt Sätzen), `AustrianLawLean/Fragen/SchuelerbeihilfeBezuege.lean`, `site/befunde.md`. Zuerst blind beantwortet
(unten), dann gegen Diff, Erläuterungen (ErläutRV 1593 BlgNR XVIII. GP, S. 6, Scan), Ausschussbericht 1774 d.B., die Altfassungen und das RIS
geprüft. Keine Rechtsauskunft.

## Ergebnis

Klasse 1: keine Funde. Klasse 2: keine Funde. Zwei Funde der Klasse 3, einer der Klasse 4. Die blinden Antworten und alle Grenztage stimmen mit dem
Modell überein (vor dem 1. 9. 2013 gibt es als ausgewiesene Grenze `none`).

## Klasse 3: überzogen oder unvollständig

**F1. Die Lesart der Erläuterungen ist ein Umkehrschluss und wird als fest dargestellt.** (`steuerfreieZaehlenMaterialien`, Docstring ‚Die Bezüge
fallen nur weg, wenn außerdem …‘; `materialien_enger_als_wortlaut`; Spannung ‚Steuerfreie Bezüge fallen …‘; `frage_arbeitslosengeld_ohne_aufgabe`.)
Die Erläuterungen sagen, was für Einkommen gilt, „die jemand als berufstätiger Schüler bezogen hat“, „sofern“ er aufgegeben hat, und zählen dazu
beispielhaft Karenz- und Arbeitslosengeld auf. Zum Bezug ohne Berufsaufgabe sagen sie nichts; ein „nur wenn“ steht dort nur für das fehlende
Einkommen während des Bezugs (‚Ferner … nur dann‘). Dass die Aufgabe auch Bedingung des Satzes 2 ist, ist eine vertretbare Deutung (‚derartige
Berücksichtigung‘ knüpft an den vorigen Absatz an), aber nicht Wortlaut der Erläuterungen. Die Spannung zitiert erst ab „sofern“, so dass der Bezug
auf den berufstätigen Schüler und der Satz, der die Deutung trägt, fehlen.
Vorschlag: das Zitat vollständig ab ‚daß sämtliche Einkommen‘ bringen und den Satz ‚Ferner …‘ dazusetzen; im Docstring und unter **Modell**
‚enge Deutung der Erläuterungen (Schluss aus dem Zusammenhang; zum Fall ohne Berufsaufgabe sagen sie ausdrücklich nichts)‘. Wer strenger sein
will, gibt bei `aufgabeAusSchulgruenden = .nein` `.offen` statt `.ja` aus (dann Sätze und Frage nachziehen).
Nebenbei: ‚während des Bezugs der Schülerbeihilfe‘ weicht auch vom „mindestens ein Jahr“ des Gesetzes ab; das steht in der Spannung nicht.

**F2. Die Befunde sagen mehr als die Sätze: ohne Person und ohne Zeitgrenze.** (`site/befunde.md`, neuer Punkt; `## Befunde` in `Anspruch.lean`,
‚Karenzgeld und Arbeitslosengeld ohne Berufsaufgabe‘; Titel der Spannung.) Dort fallen ‚steuerfreie Bezüge‘ bzw. ‚Arbeitslosengeld‘ allgemein weg.
Im Modell gilt das nur für die Schülerin oder den Schüler selbst; für Ehegatten und Eltern ist es offen (`satz2Erfasst`, `steuerfreie_ausgaenge`),
und vor dem 1. 9. 2013 sagt das Modell nichts. Vorschlag: ‚Eigene steuerfreie Bezüge der Schülerin oder des Schülers … (Anträge ab 1. September
2013); für Bezüge von Ehegatten und Eltern ist es offen.‘

## Klasse 4: kleinere Unschärfen

**F3. `.ja` heißt nur, dass Satz 2 den Bezug nicht ausnimmt.** (`steuerfreieZaehlen` ‚Zählt … bei der Bedürftigkeit?‘, `ohne_jahr_zaehlt`.)
§ 3 Abs 4 kann denselben Bezug trotzdem aus der Rechnung nehmen (Schätzung des Jahreseinkommens bei voraussichtlich mindestens einjähriger
Verminderung um mindestens 10 %), etwa beim Arbeitslosengeld der Mutter aus der zweiten Frage. Vorschlag: im Docstring ‚Ausnahme nach Satz 2; die
Schätzung nach § 3 Abs 4 und 5 bleibt daneben möglich (hier nicht geprüft)‘ und denselben Halbsatz in der Antwort zu
`frage_arbeitslosengeld_mutter`.

## Geprüft ohne Fund

* **Zitate der Erläuterungen:** beide Stellen wortgleich mit dem Scan, S. 6, Überschrift ‚(§ 3 Abs. 4 bis 6)‘. Der Ausschussbericht 1774 d.B. äußert
  sich zu Abs 6 nicht; die Regierungsvorlage wurde unverändert angenommen.
* **Fassung vor 1994** (`NOR12121086`): § 3 Abs 4 ohne Jahresfrist, Satz 2 fehlt. **§ 12 Abs 3 StudFG** (`NOR12125510`): Zitat stimmt.
* **`satz2Erfasst`:** Ehegatte und Elternteil als `.offen` ist richtig; der Satz nennt keine Person, und weder Satz 1 noch die Erläuterungen
  entscheiden es.
* **Prüfblatt, als ‚keine‘ markiert:** § 4 (Abs 2 überträgt nur das Zuflussjahr auf Bezüge nach § 5 Z 1 und 3), § 12 (Abs 10 Z 2 nennt sie nur für
  den Freibetrag), § 17 (verweist auf § 3 Abs 3 und 4, nicht auf Abs 6): bestätigt.
* **Stand der Suche:** wiederholt wurden beim VwGH die Volltextabfragen ‚Studiengründen UND aufgegeben UND Berufstätigkeit‘ (1 Treffer,
  97/07/0142), ‚Studienbeihilfe UND Berufstätigkeit UND aufgegeben‘ (3 Treffer) und ‚"kein Einkommen mehr bezogen" UND Schulbeihilfe‘ (0 Treffer):
  wie angegeben.

## Schritt 1: Blinde Antworten (vor Einsicht in Diff und Prüfblatt)

Nur aus den Normtexten (SchBG §§ 3, 5, 19 bis 21) und den Signaturen.

**Frage 1 (eigenes Arbeitslosengeld, kein Beruf aufgegeben).** Nach dem Wortlaut ja: Satz 2 verlangt nur, dass ab der Zuerkennung von Schul- oder
Heimbeihilfe mindestens ein Jahr kein Einkommen mehr bezogen wird. Die Berufsaufgabe steht nur in Satz 1 (Einkünfte aus Erwerbstätigkeit).
Arbeitslosengeld fällt über § 5 Z 1 (§ 3 Abs 1 Z 5 EStG 1988) unter Satz 2. Die Bedingung ist zukunftsgerichtet; wer in diesem Jahr doch Einkommen
bezieht, erfüllt sie nicht. Daneben kann § 3 Abs 4 (Schätzung bei voraussichtlich mindestens einjähriger Verminderung um mindestens 10 %) denselben
Bezug aus der Rechnung nehmen; § 20 mindert bei Wiederaufnahme.

**Frage 2 (Arbeitslosengeld der Mutter).** Offen. Satz 2 nennt keine Person; der Zusammenhang (Abs 6 Satz 1: Schüler und Ehegatte oder
eingetragener Partner) spricht gegen die Eltern, der Wortlaut schließt sie nicht aus. Unabhängig davon kann § 3 Abs 4 greifen (geschätztes Einkommen,
wenn die Mutter danach ein Jahr weniger hat). Ein „nein, ihr Arbeitslosengeld zählt jedenfalls“ wäre deshalb zu viel.

**Grenztage.** 31. 8. 2013: Satz 2 gilt, mit der Ausnahme für Kapitalerträge im Sinne des § 97 EStG 1988 bis zu einem Höchstbetrag (die Fassung ab
1. 9. 1994 nennt 5 000 S, später 364 Euro); solche Erträge hindern das „kein Einkommen“ nicht. 1. 9. 2013: Die Ausnahme entfällt
(BGBl. I Nr. 154/2013), jeder Kapitalertrag, der Einkommen ist, kann die Bedingung hindern. 7. 9. 2026: geltende Fassung (Stand 1. 9. 2015), für
Satz 2 wie am 1. 9. 2013. Bei gleicher Feststellung „ein Jahr ohne Einkommen“ ist das Ergebnis an allen drei Tagen gleich; der Unterschied liegt in
der Feststellung selbst. Vor 2010 gibt es keinen eingetragenen Partner.

**Gegenfälle.** (a) Alte Fassung: Kapitalerträge vor dem 1. 9. 2013 (oben). (b) Anderer Absatz: § 3 Abs 4 nimmt auch den Bezug der Mutter aus der
Rechnung, obwohl Abs 6 offen ist. (c) Bezüge nach § 5 Z 2 sind von Satz 2 nicht erfasst (nur Z 1 und 3). (d) Ein Bezug innerhalb des Jahres ab
Zuerkennung, auch ein steuerfreier, kann selbst „Einkommen“ sein; der Text sagt das nicht.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| F1 (Lesart der Erläuterungen ist ein Umkehrschluss) | `steuerfreieZaehlenMaterialien`, die Sätze `materialien_nie_weiter`, `lesarten_gleich_bei_aufgabe`, `materialien_enger_als_wortlaut` und der Eintrag unter „Spannungen“ entfernt. Die Erläuterungen stehen nur unter „Materialien“; Befund und Frage sagen, dass sie für den Fall ohne Berufsaufgabe nichts anordnen. |
| F2 (Prosa weiter als die Sätze) | Befund, `site/befunde.md` auf eigene Bezüge ab 1. September 2013 beschränkt, Eltern und Ehegatte offen; neuer Satz `fremde_nie_sicher_ausgenommen`. |
| F3 (`ja` heißt nur: Satz 2 nimmt nicht aus) | Halbsatz im Docstring von `steuerfreieZaehlen` und in der Antwort zu `frage_arbeitslosengeld_mutter`. |
