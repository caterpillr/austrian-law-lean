# Zweites Review DPMG (Gesetzesnummer 20011970): `DPMG/{Fristen,Meldepflicht,Strafen}.lean`, `Fragen/DPMG.lean`; 30. 12. 2026

Gegen den RIS-Text (§§ 2 bis 8, 14, 16, 22, 29 bis 35) und die Richtlinie (EU) 2021/514 (CELLAR, 32021L0514). Ohne Lean-Lauf.

## Frage zu § 5 Abs 4 Z 4
* Die Zahl ist ausdrücklich auf Warenverkauf beschränkt: „weniger als 30 relevante Tätigkeiten gemäß § 3 Abs. 1 Z 3 ermöglicht hat“.
* Für den Betrag steht keine Beschränkung da: „der Gesamtbetrag der gezahlten oder gutgeschriebenen Vergütung 2 000 Euro nicht übersteigt“. § 3 Abs 3 bindet „Vergütung“ an „der relevanten Tätigkeit“ (jede der vier Arten). Eine Anlage hat das Gesetz nicht.
* Die Richtlinie ist gleich gebaut: „weniger als 30 … durch den Verkauf von WAREN ermöglicht hat und für den der Gesamtbetrag der gezahlten oder gutgeschriebenen VERGÜTUNG während des MELDEZEITRAUMS 2 000 EUR nicht überstieg“. Ob der Betrag nur Verkäufe zählt und ob Z 4 ohne jeden Verkauf greift, bleibt offen.

## Funde

**1 (Klasse 1) `Meldepflicht.lean`, `kleinAusnahme`, `freigestelltW`.** Eine offene Lesart wird im Code entschieden (Kopf: „Ob Z 4 nur den Verkauf von Waren betrifft, sagt der Wortlaut nicht“). Eingaben: `beispielAnbieter 0 150000 0` (nur Vermietung, 1 500 Euro) gibt sicher `ja`, also nicht meldepflichtig; liest man Z 4 als Ausnahme für Warenverkäufer, ist er meldepflichtig. Umgekehrt: 1 Verkauf zu 50 Euro und 5 000 Euro Dienstleistungen gibt sicher `nein`, obwohl bei Zählung nur der Verkaufsvergütung Z 4 greift.
Kleinste Korrektur: Feld `vergutungWarenCent`; Z 4 als `Wertung`: ab 30 Verkäufen `nein`; Gesamtbetrag bis 2 000 Euro `ja`, bei 0 Verkäufen `offen`; Gesamtbetrag darüber und Verkäufe 1 bis 29 mit Warenbetrag bis 2 000 Euro `offen`; sonst `nein`. Beispiel „Lesart Z 4“ und Befundzeile anpassen.

**2 (Klasse 2) `Fristen.lean`, `registrierungRechnerisch`, `registrierungEnde`, Kopf; `Fragen/DPMG.lean`, `frage_registrierung`.** § 7 Abs 1: Die Monatsfrist gilt nur für „Ein meldender Plattformbetreiber im Sinne des § 4 Abs. 4 Z 2“ und nur „Im Falle einer Registrierung im Inland“; die Registrierung darf „in einem Mitgliedstaat seiner Wahl“ erfolgen. Die Frage nennt die Wahl Österreichs nicht und antwortet trotzdem mit dem 16. April 2027. Docstring und Kopf sprechen von jedem „Plattformbetreiber“; für einen inländischen (Z 1) gibt es diese Pflicht nicht.
Kleinste Korrektur: in die Frage „und ich registriere mich in Österreich“ aufnehmen; beide Voraussetzungen als Annahme in Docstring und Kopf nennen.

**3 (Klasse 3) `Fragen/DPMG.lean`, `frage_verkauf_freigestellt`, `frage_strafe_meldung`.** „Bei … mehr als 2 000 Euro Vergütung gilt diese Ausnahme nicht“ beweist der Satz nicht (nur 29 und 30 bei 200 000 Cent). „Kein Gericht“ (§ 32) steht in keinem Satz.
Kleinste Korrektur: `freigestelltW (beispielAnbieter 29 200001 0) = .nein` als dritte Konjunktion; § 32 als „nicht gerechnet, aus dem Wortlaut“ kennzeichnen.

**4 (Klasse 3) `Fristen.lean`, `sorgfaltEnde`.** Ein unmöglicher Beginn wird nicht abgefangen: `sorgfaltEnde 2020 2023 true` gibt das Ende für den 31. 12. 2023, obwohl der erste Meldezeitraum eines Betreibers frühestens 2023 ist und ein Bestandsanbieter dann bis 31. 12. 2024 Zeit hätte (§ 22 Abs 2).
Kleinste Korrektur: `2023 ≤ beginnJahr` in die Bedingung aufnehmen.

**5 (Klasse 4) `Strafen.lean`, Kopf und `## Nicht modelliert`.** „bis zu“ steht in Anführungszeichen wie ein Gesetzeswort; §§ 29 bis 31 sagen „deren Höchstmaß … beträgt“. Kleinste Korrektur: ‚bis zu‘.

## Früheres Review
Behoben: Nr. 2, 4, 5, 7, 8, 9, 10, 11. Nr. 3 nur im Text (Fund 1). Nr. 1 und 6 teilweise (Funde 2 und 4). Nr. 12 offen (Fund 3).

## Ohne Fund
Z 1 bis Z 3 samt Grenze 2 000/2 001; §§ 14, 16, 22 und die Wochentage der Beispiele; Höchstmaße der §§ 29 bis 31.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `kleinAusnahme` ist eine Wertung mit dem neuen Feld `vergutungWarenCent`; wo die Lesarten verschieden ausgehen, `offen`. Beispiele, Kopf und Befund angepasst. |
| 2 | Frage nennt die Registrierung in Österreich; Kopf oder Docstring nennen beide Voraussetzungen. |
| 3 | Dritte Konjunktion in `frage_verkauf_freigestellt`; § 32 als nicht gerechnet vermerkt. |
| 4 | `sorgfaltEnde` gibt für einen Beginn vor 2023 `none`, mit Beispiel. |
| 5 | ‚bis zu‘ statt Gesetzeszitat-Zeichen. |
