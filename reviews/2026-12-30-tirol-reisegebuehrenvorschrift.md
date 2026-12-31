# Review: TirolRGV.Reisegebuehr und Fragen.TirolRGV (Stichtag 31. Dezember 2026)

Geprüft gegen den Gesetzestext (Gesetzesnummer 10000218) ohne RIS-Abfrage und ohne `lake`.

## Befunde

Dateien: `AustrianLawLean/TirolRGV/Reisegebuehr.lean` (R), `AustrianLawLean/Fragen/TirolRGV.lean` (F).

1. **Klasse 1, R `pauschaleDreissigstel`, `pauschaleBetrag`, Befund „Nach dem 45. Tag“.** § 12 Abs 1 und 3: „monatliche Pauschalvergütung“, „für jeden Tag der Dienstverhinderung um ein Dreißigstel gekürzt“.
   Das Modell zieht alle Tage des Kalenderjahres ab Tag 16 von einer einzigen Monatspauschale ab. Beispiel: 40 Tage im Jahr, davon 5 im laufenden Monat (alle nach Tag 15): nach dem Text 25/30, im Modell 5/30. Ab Tag 46 gibt es auch in späteren Monaten `none`.
   Das Jahr zählt nur die Schwelle von 15 Tagen; gekürzt wird die Pauschale des Monats. „Ab 46 Tagen wäre die Pauschale negativ“ trifft daher nicht zu. Die Zusammenrechnung steht auch nicht unter `Lesarten`.
   Nötig sind Eingaben für die Tage vor dem Monat und im Monat (der Fall mit 31 Kürzungstagen in einem Monat bleibt offen).
2. **Klasse 1, R `nachtigungsgebuehrEntfaellt`.** § 8 Abs 4 Satz 1: Bei kostenloser Unterkunft durch den Dienstgeber kein Anspruch auf Nächtigungsgebühr. Die Funktion hat dafür keine Eingabe; `false 91` gibt „entfällt nicht“. `Nicht modelliert` nennt das nicht.
3. **Klasse 1, R `zuteilungsProzent` (Trennung).** § 14 Abs 6: nur für „Verheirateten Bediensteten“ mit doppeltem Haushalt, „längstens jedoch für sechs Monate“. Der Docstring beansprucht die Funktion für die Trennungsgebühr, sie gibt aber auch am Tag 400 noch 50.
   `Nicht modelliert` nennt die Grenze zwar, das Ergebnis bleibt falsch. Entweder die Trennung aus der Funktion nehmen oder die Dauer bzw. den Anspruch als Eingabe führen.
4. **Klasse 1, R `fristergebnis`, `zuteilungsFrist`, Lesart „§ 16 Abs 1“.** Der Kopf sagt, eine Verschiebung auf einen Werktag sei nicht geregelt und „die Funktionen sagen nichts dazu“. Sie sagen aber `verspaetet` für jede Einreichung im Folgemonat.
   Beispiel: Reise endet im Juli 2027, die Frist endet am Sonntag, 31. Oktober 2027; eine Einreichung am 2. November ist im Modell `verspaetet`, obwohl die Verschiebung offen ist. Bei Wochenend- oder Feiertagsende braucht es `nichtGeregelt` (AGENTS: offene Lesart).
5. **Klasse 2, R `tagesgebuehrGesamt` (Docstring).** § 8 Abs 4: „Verpflegung oder Unterkunft … kein Anspruch auf Tagesgebühr bzw. Nächtigungsgebühr“. Der Docstring sagt, auch bei freier Unterkunft gebe es keine Tagesgebühr. Der Code (`verpflegungKostenlos`) ist richtig.
6. **Klasse 2, R `kurzeFahrtStattZuteilung` (Docstring).** § 13 Abs 3 gewährt lit a den Fahrtkostenersatz (höchstens die Nächtigungsgebühr) **und** lit b die halbe Tagesgebühr. § 14 Abs 6 Satz 3 gewährt ebenfalls Fahrtkosten und Tagesgebühr. Der Docstring nennt nur die halbe Tagesgebühr.
7. **Klasse 2, R `naechtigungsErsatzGrenze`.** § 8 Abs 5 Satz 1 verlangt Kosten über der Gebühr und „gegen Vorlage eines entsprechenden Nachweises“. Der Nachweis fehlt in Eingabe, Docstring, Befund und `Nicht modelliert`.
8. **Klasse 2, F `frage_tirol_neun_stunden`, `…_zehn_stunden_eine_minute`, `…_nachtigung_90_minuten`.** Die Antworten („bekommen Sie“, „Bei 91 Minuten gibt es sie“) nennen keine Bedingung: keine freie Verpflegung bzw. Unterkunft (§ 8 Abs 4), keine Pauschale (§ 12), keine Zeit im Wohnort (§ 10).
   Die Sätze beweisen nur Drittelzahl bzw. Abs 3. Die zweite Frage antwortet mit „Tagesgebühren“, setzt also auch eine Dienstreise nach § 3 voraus.
9. **Klasse 2, R Abschnitt `Geltungsbeginn`.** „Für frühere Reisen steht die Auskunft offen“ gilt nur für `fristergebnis` und `zuteilungsFrist`. Alle anderen Funktionen haben kein Datum und antworten immer.
10. **Klasse 2, R Docstring beim Beispiel `drittelBetrag 1000 1`.** „ein Drittel von 333,33 Euro“ ist um den Faktor 100 falsch: 1000 Cent sind 10 Euro, ein Drittel sind 333,33 Cent (3,33 Euro).
11. **Klasse 3, R `Nicht modelliert`.** „§ 13 Abs 1 und 4 bis 7“: § 13 hat nur sechs Absätze. § 8 Abs 2 Satz 1 (je Nacht eine Gebühr) und § 12 Abs 1 und 2 (Deckel der Pauschale, Anpassung) sind weder modelliert noch genannt.
12. **Klasse 3, R `fristEndeMonat_dezember`.** Der Name sagt Dezember, der Satz rechnet November 2027 → Februar 2028.
13. **Klasse 3, F `frage_tirol_reiserechnung_maerz_2027`.** Der Vorbehalt zu März/April 2020 ist bei einer Reise 2027 gegenstandslos und verwirrt.
14. **Klasse 3, R `fristergebnis`.** Eine Einreichung in einem Monat vor der Beendigung gilt als `rechtzeitig`; § 16 Abs 1 setzt die beendete Reise voraus (Vorschuss ist Abs 3).

Ohne Befund: `tagesgebuehrDrittel` samt Grenzsätzen und Monotonie, `istDienstreise`, `fruehstuecksAbzug`, `fristEndeMonat`; § 8 Abs 1 bis 5 hat in `LTI40033097` denselben Wortlaut.

## Schritt 1 Eigene Antworten

(a) 9h30: 2/3; 4h00: 0; 4h01: 1/3; 7h00: 1/3; 7h01: 2/3; 10h00: 2/3; 10h01: 3/3.
24h10m: 3/3; 24h plus Rest 10h01: 6/3 (Bruchteil als Rest nach vollen 24 Stunden gelesen; §§ 8 Abs 4, 10, 11 Abs 2 gehen vor).
(b) Ende Februar 2028 (29. Februar): dritter Kalendermonat nach November 2027.
Ob sich das Ende bei Wochenende verschiebt, sagt das Gesetz nicht (hier ohne Bedeutung: Dienstag).
(c) Tag 16: erstmals Kürzung um 1/30 (15 Tage je Kalenderjahr und Erholungsurlaub frei). Tag 46: ein weiteres 1/30 für diesen Tag.
Gekürzt wird die monatliche Pauschale; der Text nennt keinen Deckel und erst ab über 30 Kürzungstagen in einem Monat entsteht eine Lücke.
(d) Tag 30: 100 v. H., Tag 31: 50 v. H. von Tages- und Nächtigungsgebühr.
Ausnahmen: § 13 Abs 3 (kurze Fahrt), Abs 4 (Wohnort), Abs 5 (Urlaub, Krankheit daheim), Abs 6 (Dienstreise), § 8 Abs 4 und § 2 Abs 2 und 3.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Pauschale über das Jahr statt Monat (klasse 1) | behoben: `kuerzungstage`, `pauschaleDreissigstel tageVorMonat tageImMonat`; Satz `pauschaleDreissigstel_monat` (35 + 5 → 25; 20 + 31 → none); Lesart im Kopf |
| 2 Unterkunft kostenlos fehlt bei Nächtigung (klasse 1) | behoben: `nachtigungsgebuehrEntfaellt` nimmt `unterkunftKostenlos`; Beispiel in der Datei |
| 3 Trennung ohne Voraussetzungen und Zeitgrenze (klasse 1) | behoben: `trennungsProzent` mit den Voraussetzungen und der Zeitgrenze als Eingabe, sonst 0 |
| 4 Werktag-Verschiebung bei § 16 (klasse 1) | behoben: `fristergebnis … fristEndeWerktag`; Folgemonat ist `verspaetet` nur bei Werktag, sonst `nichtGeregelt`; erst im übernächsten Monat `verspaetet` |
| 5 Docstring Verpflegung und Unterkunft | behoben: Docstring von `tagesgebuehrGesamt` |
| 6 Docstring Abs 3 lit a und § 14 Abs 6 Fahrtkosten | behoben: Docstring ‚Das Ergebnis true ersetzt die Zuteilungsgebühr‘; Fahrtkostenersatz in Nicht modelliert |
| 7 Nachweis § 8 Abs 5 | behoben: Docstring und Nicht modelliert nennen den Nachweis als Eingabe, nicht geprüft |
| 8 Antworten der Fragen ohne Bedingungen | behoben: Fragen nennen Dienstreise, Verpflegung, Unterkunft; Werktag als Eingabe |
| 9 Geltungsbeginn nur für Fristen | behoben: Kopf sagt, dass die Funktionen ohne Datum vor 2012 dasselbe sagen; Fristfunktionen geben vor 2012 `nichtGeregelt` |
| 10 Betragsbeispiel 333,33 Euro | behoben: 1 000 Cent sind 10 Euro, ein Drittel 333,33 Cent |
| 11 Nicht modelliert: Absatzzählung § 13 und fehlende § 8 Abs 2, § 12 Abs 1 und 2 | behoben: § 13 Abs 1, 4 bis 6, § 13 Abs 3 lit a, § 8 Abs 2 Satz 1, § 12 Abs 1 und 2 genannt |
| 12 Name `fristEndeMonat_dezember` | behoben: umbenannt in `fristEndeMonat_jahreswechsel` (Modultabelle angepasst) |
| 13 Vorbehalt 2020 in der Frage 2027 | behoben: der Satz ist aus der Frage entfernt |
| 14 Einreichung vor der Beendigung | behoben: `eingereichtMonat < stichtag` gibt `nichtGeregelt` |
