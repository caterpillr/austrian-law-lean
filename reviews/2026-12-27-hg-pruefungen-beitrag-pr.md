# Zweites Review HG 2005: Prüfungen, Studienbeitrag, Beurlaubung (§§ 43 bis 46, 52 Abs 6, 58, 59, 61, 69 bis 71)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten. Zuerst Normtexte, Fragen und Signaturen gelesen, dann die
Module, zuletzt das erste Review (`2026-12-27-hg-pruefungen-beitrag.md`). Kein Code geändert, nicht gebaut, keine
Abfragen an das RIS; die Ergebnisse sind aus den Definitionen gelesen.

Pfade unter `AustrianLawLean/`: `P` = HG/Pruefungen.lean, `B` = HG/Beitrag.lean, `U` = HG/Beurlaubung.lean,
`F` = Fragen/PaedagogischeHochschuleStudium.lean.

## Funde (Klasse 1 falsches Rechtsergebnis, 2 unehrlicher Typ, Umkehrschluss, Widerspruch, 3 fehlende Prüfung, 4 Text)

### F1 (1). Die Antwort „Ja, zahlen“ übergeht Erlass und Beurlaubung

`F:frage_neuntes_semester`. § 71 Abs 1: „Der Studienbeitrag ist insbesondere zu erlassen“ (etwa Z 7 Behinderung ab
50 %, Z 8 Studienbeihilfe); Abs 5: „Studierende, die beurlaubt sind, haben keinen Studienbeitrag zu entrichten.“
`studienbeitrag` rechnet nur § 69; `zuErlassen` gibt für dieselbe Person mit Studienbeihilfe `.ja`. Die Überschreitung
ist also nur eine notwendige Bedingung der Zahlungspflicht.
Vorschlag: „Der Beitrag von 363,36 Euro fällt nach § 69 Abs 1 an, sofern er nicht nach § 71 erlassen ist (z. B.
Studienbeihilfe) und ich nicht beurlaubt bin.“ Dieselbe Einschränkung im Befund zu `drittstaat_ab_erstem_semester`
(`B`, Kopf).

### F2 (2). Teilprüfungen: „positiv“ aus einer nur notwendigen Bedingung

`P:gesamtPositiv`. § 43 Abs 3: „sind **nur dann** positiv zu beurteilen, wenn jedes Fach oder jeder Teil positiv
beurteilt wurde“. Die Funktion gibt bei lauter positiven Teilen `true`, auch für die leere Liste.
Vorschlag: Ergebnis `Wertung` (ein negativer Teil: `.nein`, sonst `.offen`), oder in `positivNichtAusgeschlossen`
umbenennen und im Docstring sagen, dass `true` nicht „positiv“ heißt.

### F3 (2). Alte Fassung § 58: Nachfrist aus dem neuen Recht

`U:rechtzeitig`, Zweig vor 2022/23. Die alte Fassung sagt „bis längstens zum Ende der Nachfrist des jeweiligen
Semesters“. Das Modell nimmt `HG.Fristen.nachfristEnde` (31. Oktober, 31. März), belegt mit §§ 51, 55 und 63a der
heutigen Fassung, deren studienrechtliche Bestimmungen nach § 80 Abs 20 Z 4 erst ab 2022/23 gelten. Wann die Nachfrist
davor endete, ist im Modul nicht belegt. Trotzdem steht fest `.nein` (`beispiel_antrag`: Antrag am 8. 11. 2021).
Vorschlag: nach dem Semesterbeginn alten Rechts nach diesem Tag `.offen` statt `.nein`, oder die alte Regel zur
Nachfrist nachlesen und zitieren.

### F4 (2). § 61 Abs 2: Schweigen als „nein“

`U:mitteilungspflichtig`. § 61 Abs 2: „in den Fällen des Abs. 1 Z 3, 4, 6 und 8 … schriftlich mitzuteilen“. Für die
übrigen Ziffern ordnet der Satz nichts an; die Funktion gibt `false`. `HG.Erloeschen.mitteilungspflichtig` gibt für
dieselbe Konstellation in § 59 Abs 3 ausdrücklich `none`.
Vorschlag: `Option Bool` mit `some true` oder `none`; `mitteilung_61` anpassen.

### F5 (3). § 59 Abs 1 Z 9 und § 61 Abs 1 Z 8 ohne untere Zeitgrenze

`U:ausscheidenLoescht`, `U:gruende61`. § 80 Abs 21 Z 1 setzt „§ 59 Abs. 1 Z 9, § 61 Abs. 1 Z 7 und 8“ der Fassung
BGBl. I Nr. 177/2021 mit 1. Oktober 2021 in Kraft. Für jeden früheren Tag (etwa Dienstgeberkündigung am 15. 1. 2019)
steht fest `true`; was damals galt, ist nicht gelesen.
Vorschlag: vor dem 1. 10. 2021 `none` bzw. eine ausgewiesene Annahme.

### F6 (3). § 61 Abs 1 Z 8: Zeitpunkt des Erlöschens fehlt

`U:gruende61`, Kopfzitat zu § 61. Z 8 sagt weiter: „die Zulassung erlischt mit Ende des Semesters des Ausscheidens,
bei vorzeitiger Auflösung gemäß § 34 Abs. 3 des Vertragsbedienstetengesetzes 1948 jedoch mit dem Zeitpunkt der
Auflösung“. Das Zitat endet davor, `gruende61` führt den Grund ohne Zeitbezug, „Nicht modelliert“ nennt das nicht.
Vorschlag: Satz zitieren und auf `Erloeschen.erloeschenZ9` (gleiche Regel) verweisen oder unter „Nicht modelliert“
aufnehmen.

### F7 (3). Weitere fehlende Grenzen

- `U:gesperrtNachMindestleistung`: nimmt Erlöschenstage an, die es nicht geben kann (§ 80 Abs 20 Z 6: Z 2a nur bei
  Zulassung ab Wintersemester 2022/23), etwa 1. 11. 2020, und gibt ein festes Ergebnis; ebenso `.ja` für einen Antrag
  vor dem Erlöschen. Vorschlag: als Voraussetzung in den Docstring.
- `B:Hinderung`: dass beide Tage im selben Semester liegen, steht nur in den Feld-Docstrings; 1. 2. bis 2. 4. (je
  Semester rund ein Monat) gibt `.ja`. § 71 Abs 1 Z 6: „für Semester, in denen sie nachweislich mehr als zwei Monate …
  gehindert waren“. Vorschlag: Semester als Eingabe und beschneiden, oder bei Zeitraum über eine Semestergrenze
  `.offen`.

### F8 (4). Befund nennt eine Prüfung, die es nicht gibt

`U`, Abschnitt „Befunde“: „Die Funktion `Erloeschen.gruende` rechnet die neue Fassung … für Fälle vor dem 3. Dezember
2026 prüft sie `ausscheidenLoescht`.“ `Erloeschen.gruende` ruft `ausscheidenLoescht` nicht auf (das Modul importiert
`Beurlaubung` nicht); der Aufrufer muss das Feld `ausgeschieden` selbst so setzen, wie `HG/Erloeschen.lean` richtig
sagt. Vorschlag: „für frühere Fälle ist das Feld nach `ausscheidenLoescht` zu setzen“.

### F9 (4). Fragen nennen die Einrichtung nicht

`F:frage_aufhebung_frist`, `frage_nach_abschluss`, `frage_neuntes_semester`, `frage_krankheit`,
`frage_krank_im_semester`, `frage_kuendigung`: Weder Frage noch Antwort nennen die Pädagogische Hochschule (nur der
Dateikopf). Für Universitäten gilt ein anderes Gesetz. Vorschlag: „an der Pädagogischen Hochschule“ in jede Frage.

### F10 (4). Satznamen und Prosa

- Doppelte Satznamen (in anderen Namensräumen): `drei_wiederholungen` (auch `SchUG/AbschliessendePruefung.lean`),
  `frage_nach_abschluss` und `frage_neuntes_semester` (`Fragen/SchulNebengesetze.lean`), `frage_wartezeit`
  (`Fragen/Heimarbeit.lean`), `frage_kuendigung` (`Fragen/Baurecht.lean`). AGENTS.md verlangt eindeutige Namen.
  Vorschlag: Zusatz `_ph`.
- `B`, „Geltungsbeginn“: „§ 71 Abs 5 kannte dort keine Rückerstattung“ steht hinter einer Fassung von § 69
  (`NOR40224763`); eine alte Fassung von § 71 ist nicht angeführt. Vorschlag: Dokumentnummer nennen oder streichen.
  Ebenso dort sagen, dass für 1. 10. 2022 bis 30. 9. 2024 der Wortlaut von § 69 seit 1. 10. 2024 angewendet wird.
- `B:rueckerstattung`: `some false` heißt nur „nicht nach § 71 Abs 5“; Abs 5a kann eine Rückerstattung geben. Im
  Docstring sagen.
- `P:kommissionell`: für die erste Wiederholung `.nein`, für die vierte `.offen`, obwohl § 43a Abs 3 zu beiden
  schweigt. Vorschlag: als Lesart ausweisen.

## Ohne Abweichung

Eigene Antworten auf die Fragen stimmen im Ergebnis mit dem Modell überein (Ausnahme F1). Nachgerechnet: Frist
11. 1. bis 8. 2. 2027, „mehr als zwei Monate“ (30. 4. / 1. 5.), achtes und neuntes Semester, Wartezeit nach Z 2a
(2028/2029), 2./3. 12. 2026. Kein `@key` in den neuen Modulen.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | Frage und Antwort setzen „weder beurlaubt noch Erlassgrund“ voraus und nennen Erlass und Beurlaubung; im Befund ergänzt. |
| F2 | `gesamtPositiv` gibt eine `Wertung`: ein negativer Teil `nein`, sonst `offen`. |
| F3 | Altes Recht nach Semesterbeginn bei gesetzlichem Grund: `offen` bis zum Semesterende; keine Nachfrist aus der heutigen Fassung mehr. |
| F4 | `mitteilungspflichtig` gibt `none`, wo § 61 Abs 2 schweigt. |
| F5 | `ausscheidenLoescht` gibt `none` vor dem 1. Oktober 2021 (§ 80 Abs 21 Z 1). |
| F6 | Zeitpunkt des Erlöschens zitiert und unter „Nicht modelliert“ genannt. |
| F7a | `gesperrtNachMindestleistung` gibt `offen` bei Erlöschen vor dem 1. Oktober 2022 und bei Antrag vor dem Erlöschen. |
| F7b | Annahme „Zeitraum liegt in einem Semester“ im Docstring von `mehrAlsZweiMonate`. |
| F8 | Befund berichtigt: die Eingabe ist nach `ausscheidenLoescht` zu setzen. |
| F9 | Die Fragen nennen die Pädagogische Hochschule. |
| F10 und weitere | Doppelte Satznamen umbenannt (`_ph`); Kopf zu § 71 Abs 5 und § 69 berichtigt; `rueckerstattung` und `kommissionell` klargestellt (erste Wiederholung: `offen`). |

## Nachtrag (28. Dezember 2026, Schlussprüfung durch einen KI-Agenten)

| Fund | Was geschah |
|---|---|
| `antrag44Rechtzeitig`: Bekanntgabe vor, Antrag nach dem 1. Oktober 2022 ergab `nein`, obwohl § 80 Abs 20 Z 4 nicht sagt, welche Frist dann gilt. | `offen` zwischen den Enden beider Fristen (`uebergang44`). |
| `mehrAlsZweiMonate`: 31. Juli bis 30. September galt als „mehr als zwei Monate“. | Monatsende berichtigt, Beispiel ergänzt. |
| `praktikumWiederholbar` kannte keinen Stichtag. | `praktikumWiederholbarAm`: vor dem Studienjahr 2022/23 ist die zweite Wiederholung `offen`. |
