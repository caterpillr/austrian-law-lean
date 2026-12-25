# Review vor dem PR: MTD-Gesetz 2024, Berufsausübung, Anerkennung, vorübergehende Dienstleistung (25. 12. 2026)

Geprüft: `MTDG/Ausuebung.lean`, `MTDG/Anerkennung.lean`, `MTDG/Dienstleistung.lean`, `Fragen/MtdBerufsausuebung.lean`,
`MTDG/Berechtigung.lean` (nur Diff). Erst Gesetzestext, Fragen und Signaturen gelesen, dann der Code. Das frühere Review
`reviews/2026-12-25-mtdg-berufsausuebung-anerkennung.md` erst danach: seine Korrekturen 1 bis 16 stehen im Code.

In Ordnung: Die Antworten der neun Fragen stimmen mit meinen eigenen überein; die Zitate der neuen Module stehen im RIS-Text.
Nachgelesen ohne Wirkung auf modellierte Ergebnisse: § 25, § 41, § 43 (der Mindestumfang von 60 ECTS-Anrechnungspunkten ist eine
Schwelle, wird aber von keinem Modul beansprucht). Die Gegenbeispiele unter 1 bis 5 und 7 sind mit `#eval` geprüft.

## Klasse 1 (falsches Ergebnis)

1. `Anerkennung.entscheidungsfristOffen`: § 44 Abs 6 Satz 2: „innerhalb von vier Monaten nach vollständiger Vorlage der erforderlichen
   Unterlagen“; § 6 Abs 4 DLG schiebt nur den Beginn hinaus („erst mit dem dritten Werktag nach der Einbringung“). Der Code rechnet
   `eapBeginn.getD vollstaendig`: Liegt der EAP-Beginn vor der Vollständigkeit, läuft die Frist zu früh ab. Beispiel: über den EAP
   eingebracht (`eapBeginn` 5. 3. 2026), vollständig am 1. 6. 2026: am 1. 9. 2026 sagt das Modell `nein`, die Frist läuft bis 1. 10.
   Vorschlag: Beginn ist der spätere der beiden Tage; ein Beispiel dazu.
2. `Dienstleistung.zuUntersagen`: § 50 Abs 6 Satz 2 untersagt, wenn die fehlenden Kenntnisse „im Rahmen der Eignungsprüfung nicht
   nachweisen“ werden können; Satz 1 gibt dafür erst die Möglichkeit binnen eines Monats. `nachweisErbracht = false` umfasst auch
   „Prüfung noch nicht angeboten oder noch nicht abgelegt“: `zuUntersagen .ja .ja false = .ja`. Vorschlag: Prüfungsergebnis dreiwertig
   (ausstehend, bestanden, nicht nachgewiesen); ausstehend ergibt nicht `ja`.

## Klasse 2 (Widerspruch, unehrlicher Typ)

3. `Ausuebung.verletztVerschwiegenheit`: Die Eingabe `gebotenNach35oder33` nennt nur § 35 Abs 2 und § 33 Abs 2. Auch § 35 Abs 1
   gebietet Auskünfte, nämlich an die „zu ihrer gesetzlichen oder bevollmächtigten Vertretung befugten Personen“ (und § 34 Abs 2 die
   Einsicht, auch für bevollmächtigte Personen). Für die gebotene Auskunft an die Vertretung ohne Entbindung sagt das Modell `ja`
   (verletzt), während `auskunftsPflicht .vertretung = some .ja` ist. Vorschlag: Feld auf § 35 Abs 1 und 2, § 34 Abs 2 und § 33 Abs 2
   erweitern (umbenennen), Docstring nachziehen.

## Klasse 3 (fehlende Bedingung oder Prüfung)

4. `Dienstleistung.darfAufgenommenWerden` `.unterschied`: Kommt die Entscheidung erst nach Ablauf der Zweimonatsfrist, durfte nach
   § 50 Abs 7 schon begonnen werden („oder nach Ablauf der in Abs. 5 und 6 angeführten Fristen“); was die späte Entscheidung daran
   ändert, sagt der Text nicht. Meldung 2. 3., Zustellung 10. 6., Tag 20. 6. 2026 ergibt `nein`. Vorschlag: Liegt die Zustellung nach
   dem Ende der Zweimonatsfrist, `offen`, mit Lesart.
5. `Dienstleistung.erneuerungNoetig`: § 50 Abs 3 knüpft die Erneuerung an die Absicht, „während des betreffenden Jahres“
   Dienstleistungen zu erbringen, nicht an einen Aufenthalt in diesem Jahr. `erfordertAufenthalt` lässt offen, ob die frühere Meldung
   oder die heurige Leistung gemeint ist; wer früher gemeldet hat und heuer nur aus der Ferne leistet, bekommt nach der zweiten Lesart
   ein festes `false`. Vorschlag: Parameter `meldungNachAbs2Erstattet`, oder die Lesart nennen und dort `offen`.
6. `Ausuebung.werbungVerboten`: § 39 Abs 1 gilt nur „Im Zusammenhang mit der freiberuflichen Berufsausübung“. Die Bedingung steht
   nur im Kommentar der Struktur; `Werbung` hat dafür kein Merkmal (anders als `rechnungPflicht`). Vorschlag: Eingabe
   `freiberuflich`, ohne sie `none`.
7. `Dienstleistung.dienstleistungsBefugt`: § 50 Abs 8 Z 1 und Abs 9 Z 7 setzen Dienstleister mit partiellem Berufszugang voraus; die
   Funktion verlangt den Nachweis nach § 44 Abs 1 bis 3 und gibt für sie ein festes `false`. Vorschlag: im Docstring sagen, dass
   `false` nur „nicht nach Abs 1“ heißt, und den Teilzugang unter „Nicht modelliert“ nennen.
8. `Anerkennung.partiellZuGewaehren`: Nach § 49 Abs 2 gilt „§ 44 Abs. 2 bis 10“, also auch die Gleichstellung von Nachweisen aus dem
   Vereinigten Königreich und aus Drittländern. Das Feld `nachweisTeilgebietEwrCh` sagt das nicht; wer es wörtlich füllt, bekommt
   `nein`. Vorschlag: Docstring des Felds ergänzen.
9. `Anerkennung.bewilligungMoeglich`: Gleichwertigkeit, fehlendes Grundlagenwissen und mangelnde Deutschkenntnisse (§ 53 Abs 1
   und 2) sind Wertungen, stehen aber als `Bool`; „noch offen“ lässt sich nicht eingeben. Vorschlag: `Wertung`.

## Klasse 4 (Text)

10. `frage_laborassistenz`: Nach abgeschlossenem Lehrgang wäre die Person im April 2028 Biomedizinische Analytikerin, und auch das
    MABG kann eine eigene Berechtigung geben. Antwort und Docstring von `assistenzAm` sollten sagen: nicht mehr auf Grund des
    § 44 Abs 12.
11. `Ausuebung.berechtigt27`, `berechtigt`: `nein` heißt nur „nicht nach § 27“; partieller Zugang (§ 49) und Dienstleistung (§ 50)
    berechtigen ohne diese Voraussetzungen. Im Docstring sagen.
12. `frage_logopaedie`: Die Frage sagt „seit 2023“, der Satz rechnet mit `musterLogopaedie` (1. 1. 2025). Das Ergebnis ist gleich;
    das Datum im Satz angleichen.
13. Satznamen nicht projektweit eindeutig (nur durch den Namensraum getrennt): `Dienstleistung.beispiel_fristen`,
    `Ausuebung.ein_jahr_grenze`, `Anerkennung.sechs_monate_grenze`. Vorschlag: etwa mit Zusatz `_mtd`.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| 1 | Fristbeginn ist der spätere Tag aus vollständiger Vorlage und `eapBeginn`; Beispiel ergänzt. |
| 2 | `zuUntersagen` nimmt den Nachweis als Wertung; offene Prüfung ergibt `offen`. |
| 3 | Feld `gebotenNachGesetz` umfasst § 35 Abs 1 und 2, § 34 Abs 2 und § 33 Abs 2. |
| 4 | Entscheidung nach der Zweimonatsfrist: `offen`, Beispiel ergänzt. |
| 5 | Parameter heißt `meldungNachAbs2`. |
| 6 | `werbungVerboten` verlangt `freiberuflich`, sonst `none`. |
| 7, 8, 11 | Dokumentationen ergänzt. |
| 9 | Voraussetzungen des § 53 sind Wertungen. |
| 10, 12, 13 | Dokumentation und Frage geschärft, Satznamen eindeutig gemacht. |
