# Review: KlGG, Aufwendungen, Übertragung, Einzelpacht, Hemmung, Übergang (vor dem PR)

Stand 24. 12. 2026. Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten
aus Gesetzestext und Signaturen, dann Vergleich mit dem Diff; der frühere Review wurde erst danach gelesen. Ohne RIS-Abruf und
ohne Lean-Lauf; die Ergebnisse unten sind aus dem Code abgeleitet. Keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis; 2 Widerspruch oder unehrlicher Ergebnistyp; 3 fehlende Prüfung oder nicht ausgewiesene Lücke;
4 Text.

## Klasse 1

### F1. `Aufwendungen.abloeseRueckforderung`, `Hemmung.rueckforderbar`: COVID-Zeit fehlt

Norm: § 2 1. COVID-19-JuBG (`NOR40221458`, wörtlich im Kopf von `ABGB/VerjaehrungKlage.lean`): „Die Zeit vom Inkrafttreten
dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag zu
erheben oder eine Erklärung abzugeben ist, nicht eingerechnet.“

Fälle:
* `abloeseRueckforderung`, Leistung 10. 5. 2019, Stichtag 1. 6. 2020: Das Jahr lief am 22. 3. 2020 noch und ist um 40 Tage
  länger. Das Modell sagt `keiner`.
* `rueckforderbar`, Leistung 10. 5. 2017, kein Verfahren, Stichtag 1. 6. 2020: Das Modell sagt `nein`.

`klageRechtzeitig` im selben Paket berücksichtigt diese Zeit, die beiden anderen neuen Funktionen nicht, und weder ihr Kopf noch
„Nicht modelliert“ sagt das (nur das interne Prüfblatt). `Hemmung` erklärt sogar, die Funktionen brauchten keinen Stichtag.

Vorschlag: Fällt das Fristende in den betroffenen Zeitraum (Leistung bis 30. 4. 2020, verschobenes Ende ab 22. 3. 2020) und
liegt der Stichtag nicht nach dem um 40 Tage verlängerten Ende, `offen` statt `nein`/`keiner`; oder
`ABGB.VerjaehrungKlage.verjaehrtBeiKlage` verwenden. Ein Grenzbeispiel je Funktion.

## Klasse 2

### F2. `Aufwendungen.klageRechtzeitig`: `offen`, wo keine Verlängerung möglich ist

Fall: Zurückstellung 30. 4. 2020, Klage 15. 11. 2020. Die Sechsmonatsfrist läuft erst nach dem 30. April, kein Tag der
COVID-Zeit fällt hinein; die Frist endete am 30. 10. 2020. `frist_grenzen` hält `offen` fest. Das widerspricht
`ABGB.VerjaehrungKlage.covid_ohne_bedeutung` („Beginnt die Frist am 30. April 2020 oder später, ändert das COVID-19-Gesetz
nichts“).

Vorschlag: In `imCovidZeitraum` `Datum.lt zurueckstellung ⟨2020, 4, 30⟩` und das Beispiel auf `nein` ändern.

### F3. `Hemmung.rueckforderbar`: spät begonnenes Verfahren bleibt für immer `offen`

Zweig `e0 < v.beginn.toTag`: Leistung 11. 5. 2027 (rechnerisches Ende Samstag, 11. 5. 2030), Verfahren vom 13. 5. bis
14. 5. 2030, Stichtag 1. 1. 2035. Unter jeder Lesart ist verjährt; das Modell sagt `offen`. Ende und Ende vor Beginn des
Verfahrens werden in diesem Zweig nicht gelesen.

Vorschlag: `offen` nur, solange der Stichtag nicht nach dem um die Verfahrenstage verlängerten Ende liegt (bei `ende = none`
wie bisher), sonst `nein`.

## Klasse 3

### F4. `Uebergang`: § 20 Abs 1 für § 3 fehlt und ist nicht als Lücke genannt

§ 20 Abs 1: Bestehende Pachtverträge werden „durch die §§ 2 und 3 nicht berührt“. Modelliert ist nur § 2 (`geltendeDauer`,
`@key 10011324/p20/abs1`). Für § 3 gibt es keine Funktion mit Altvertrag: `Begriff.parteiZulaessig .andere` und
`weitererNachAbs1NichtGesperrt` antworten auch für einen Vertrag von 1958 mit Nein. `Begriff.lean` sagt jetzt, § 20 Abs 1 bis 3
stehe in `Uebergang` und `Uebertragung`; „Nicht modelliert“ in `Uebergang` nennt § 3 nicht.

Vorschlag: In `Uebergang` unter „Nicht modelliert“ nennen (§ 3 bei Altverträgen), den Satz in `Begriff.lean` auf § 2 beschränken,
oder eine Funktion mit `alt : Wertung` ergänzen.

### F5. Sperren für Daten vor 2000 ohne Beispiel

`abloeseRueckforderung` (`leistung.jahr < 2000`) und `rueckforderbar` (Leistung oder Verfahrensbeginn vor 2000) haben kein
Beispiel; nur `klageRechtzeitig` hat eines (31. 12. 1999). Ein Entfernen der Sperren bräche keinen Satz. Die Richtung der Sperren
ist sonst in Ordnung (kein entschiedenes Ergebnis; Überschuss 0 bleibt `keiner`).

Vorschlag: Je ein Paar 31. 12. 1999 / 1. 1. 2000.

### F6. `Aufwendungen.gerichtlich`: Entschädigung aus dem Kündigungsurteil (§ 7 Abs 4) nicht genannt

§ 7 Abs 4 (über § 12 Abs 5 auch Unterpacht, über § 18 Einzelpacht, sinngemäß): Das Urteil bestimmt die Entschädigung nach
§ 9 Abs 1 ziffermäßig, geräumt wird nur Zug um Zug. Ist sie so schon gerichtlich zugesprochen, passt die Frage, ob binnen sechs
Monaten nach Zurückstellung geklagt wurde, nicht; `gerichtlich` mit späterem Datum sagt `keiner`. Im gelesenen Rechtssatzmaterial
ist der Fall nicht entschieden.

Vorschlag: Unter „Nicht modelliert“ und als Annahme von `gerichtlich` nennen (kein Titel nach § 7 Abs 4).

## Klasse 4

1. `Fragen.frage_hemmung`: Der Satz setzt Leistung und Verfahrensbeginn ab 2000 voraus (`hl`, `hb`); die Antwort nennt das
   nicht.
2. `Hemmung.hemmungsTage`: Docstring „innerhalb der Frist anhängig“; gerechnet wird die ganze Dauer bis `ende`, auch über das
   rechnerische Ende hinaus (richtig als Fortlaufshemmung). Wortlaut anpassen.

## Geprüft ohne Fund

* §§ 9, 11 Abs 5, 15 Abs 1a, 2 und 4, 16: Zahlen, „und/oder“, Grenzen und maßgebliche Seite stimmen mit dem Text.
* § 14 Abs 2 alt (ohne Lebensgefährten, mit gerader Linie und Wahlkind), § 15 alt ohne Abs 1a, § 11 Abs 6 alt, § 18 alt an den
  gespeicherten Fassungen und am BGBl. I Nr. 147/1999.
* §§ 4, 8, 10, 13, 18, 19 Abs 3, 20 Abs 2 und 3.
* Rechtssätze: RS0063741, RS0063743, RS0036961, RS0038466, RS0063672, RS0112783, RS0112784, RS0042345, RS0063778, RS0126227,
  RS0099318, RS0007830 gegen die gespeicherten Texte: Zitate und Zuschreibungen tragen.
* Prüfblatt, drei Einträge „ohne Wirkung“: § 10 alt (BGBl. I Nr. 147/1999 fügt nur die Lebensgefährten ein, die Fläche bleibt),
  § 11 alt (Ablöse als Abs 6, gleicher Wortlaut), § 13 Abs 2 alt (nur Revisionsbeschränkung). Alle drei zutreffend.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| F1 | behoben: `Hemmung.covidOffen` macht aus `nein` in der COVID-Zeit `offen`, bei Ablöse und Pachtzins; Beispiele |
| F2 | behoben: Beginn am 30. April 2020 zählt nicht mehr; Grenzbeispiel 29./30. April |
| F3 | behoben: `offen` nur bis zum um die Verfahrenstage verlängerten Ende; Beispiel |
| F4 | als Lücke in `Uebergang` genannt, Satz in `Begriff` auf § 2 beschränkt |
| F5 | Beispiele am 31. Dezember 1999 und 1. Jänner 2000 |
| F6 | unter „Nicht modelliert“ genannt |
| F7 | Antwort nennt „ab 2000“ |
| F8 | Docstring berichtigt |
