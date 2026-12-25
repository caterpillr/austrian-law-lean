# Review vor dem Pull Request: Wohnbauförderung Burgenland, Oberösterreich, Steiermark, 25. Dezember 2026

Gegenstand: die neuen und geänderten Module unter `AustrianLawLean/BgldWFG/`, `OoeWBFG/`, `StmkWFG/` und die neuen Fragen in
`AustrianLawLean/Fragen/WohnbaufoerderungLaender.lean`.

Vorgehen: zuerst die Gesetzestexte, die Fragen und die Signaturen gelesen und eigene Antworten und Grenztage notiert, dann mit dem Modell
verglichen, erst danach das frühere Review gelesen. Kein Lean-Bau und keine RIS-Abfrage; die Befunde beruhen auf Lesen von Code und
zwischengespeichertem RIS-Text (Einzeldokumente und Gesamtfassungen).

Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder fehlende Voraussetzung,
4 kleinere Unschärfe. Klasse 1: kein Fund. Klasse 2: kein Fund.

## Klasse 3

### 1. Steiermark: §§ 13 und 14 Abs 4 gelten nicht für jedes Darlehen und jeden Zuschuss nach dem Gesetz von 1993

* **Datei, Deklaration:** `AustrianLawLean/StmkWFG/Kuendigung.lean`, `Recht.dieses`, `kuendigung`, `zuschussEinzustellen`;
  `Fragen/WohnbaufoerderungLaender.lean`, `frage_stmk_brandschutz`.
* **Gesetz:** § 27 Abs 2 (Sanierung): „Die Bestimmungen der §§ 11 Abs. 2, 12 und 13 gelten sinngemäß.“ § 42 Abs 2 (VI. Hauptstück):
  „Die Bestimmungen der §§ 11 Abs. 2 und 12 gelten sinngemäß.“ (§ 13 fehlt). § 28 Abs 2 gibt für Sanierungszuschüsse eigene
  Einstellungsgründe: „Die Annuitäten- und Zinsenzuschüsse sind einzustellen, wenn das Darlehen (der Abstattungskredit) gekündigt wurde
  oder wenn …“; § 14 Abs 4 wird dort nicht für anwendbar erklärt (nur § 14 Abs 2 und 3).
* **Fehler:** `.dieses` heißt „Nach dem Wohnbauförderungsgesetz 1993“, und die Frage nennt nur „ein Förderungsdarlehen nach dem Gesetz von
  1993“. Für ein Darlehen nach § 42 gibt § 13 keine Kündigungspflicht; `zuschussEinzustellen` passt nicht auf Zuschüsse nach § 28 oder § 43.
* **Vorschlag:** Im Kopf und in den Doc-Kommentaren als Annahme nennen: `kuendigung` für Darlehen der Errichtung (II. Hauptstück) und,
  über § 27 Abs 2, der Sanierung; `zuschussEinzustellen` nur für Zuschüsse nach § 14. §§ 28 Abs 2 und 42 Abs 2 unter „Nicht modelliert“.
  In der Frage „Förderungsdarlehen für die Errichtung meines Eigenheims“.

### 2. Burgenland § 19 Abs 5: „während der Darlehenslaufzeit“ fehlt

* **Datei, Deklaration:** `BgldWFG/Rueckforderung.lean`, `anteiligEinzustellen`, Argument `leerSeit`.
* **Gesetz:** § 19 Abs 5 Z 2: „… oder die Leerstehung einer Wohnung während der Darlehenslaufzeit sechs Monate übersteigt.“
* **Fehler:** Die Bedingung ist weder Eingabe noch Annahme. Ein Leerstand nach dem Ende der Laufzeit ergibt `some true`.
* **Vorschlag:** Eingabe `inDarlehenslaufzeit : Bool` für den dritten Zweig (mit Gegenbeispiel) oder die Annahme im Doc-Kommentar.

### 3. Burgenland § 6 Abs 5: Schlüssel deckt das Exekutionsverbot, das fehlt

* **Datei, Deklaration:** `BgldWFG/Rueckforderung.lean`, `verfuegungMoeglich` (`@key p6/abs5`).
* **Gesetz:** § 6 Abs 5 Satz 2: „Dieser Anspruch kann auch nicht von Dritten in Exekution gezogen werden.“
* **Fehler:** Nur Satz 1 ist modelliert, Satz 2 ist auch nicht ausgewiesen.
* **Vorschlag:** `@key p6/abs5/satz1` und `@nicht-modelliert 20001187/p6/abs5/satz2: Exekutionsverbot`.

### 4. Steiermark § 47 Abs 8: Schlüssel deckt die Verzinsung, die fehlt

* **Datei, Deklaration:** `StmkWFG/Kuendigung.lean`, `rueckzahlungPflicht` (`@key p47/abs8`).
* **Gesetz:** „Ab dem Zeitpunkt der widmungswidrigen Verwendung ist eine jährliche Verzinsung von 5 % über dem Basiszinssatz zu verrechnen.
  In begründeten Ausnahmefällen kann davon ganz oder teilweise Abstand genommen werden.“
* **Fehler:** Die Funktion gibt nur die Rückzahlungspflicht. Die Verzinsung ist weder gerechnet noch ausgewiesen (`zinsenNachKuendigungBp`
  ist § 13 Abs 5, mit anderem Beginn und ab 1999).
* **Vorschlag:** `@key p47/abs8/satz1` und `@nicht-modelliert` für Satz 2 und 3, oder eine Zinsfunktion wie bei § 13 Abs 5.

### 5. Burgenland § 24 Abs 1: Schlüssel deckt die alten Darlehenskonditionen, die fehlen

* **Datei, Deklaration:** `BgldWFG/Rueckforderung.lean`, `anwendbar` (`@key p24/abs1`).
* **Gesetz:** § 24 Abs 1 Satz 1: für alte Zusicherungen „sind die Vorschriften dieser Gesetze hinsichtlich der Darlehenskonditionen …
  weiterhin anzuwenden“.
* **Fehler:** Die Funktion bildet nur Satz 2 (noch nicht voll zugezählt) ab; `vorzeitigeTilgungMoeglich` sagt zu Konditionen nichts.
* **Vorschlag:** `@key p24/abs1/satz2` und `@nicht-modelliert 20001187/p24/abs1/satz1`.

## Klasse 4

6. **Entfaltungssätze als Befunde.** `ohne_mahnung_kein_grund`, `altrecht_1954_ungeregelt`, `tilgung_gesperrt_in_kuendigungsfrist`,
   `widerruf_ist_pflicht`, `verbot_nur_darlehen`, `verbot_bei_rueckzahlbar`, `kein_zustimmungsbedarf_von_todes_wegen`,
   `auflagen_ohne_mahnung` u. a. folgen unmittelbar aus der Definition, stehen aber ohne „ausgewiesen“ in Befunden und Modultabellen.
7. **`BgldWFG/Rueckforderung.lean`, Gesetz 1954:** `nachlassZulaessig .wfg1954` gibt `some true`, `vorzeitigeTilgungMoeglich .wfg1954`
   gibt `none`, obwohl der Nachlass die vorzeitige Tilgung voraussetzt. § 17 Abs 5 nennt außerdem Darlehen „nach den Bestimmungen des
   Burgenländischen Wohnbauförderungsfonds“; dafür gibt es weder ein `Recht` noch einen Hinweis.
8. **`umbau` (Burgenland Z 5, Steiermark Abs 1 Z 5):** Das Modell bezieht „ohne Zustimmung des Landes“ auch auf die wertmindernden
   Änderungen. Der Satzbau lässt das zu, die Lesart ist aber nicht genannt.
9. **`eigentumsantrag`:** Der Text verlangt Anträge „und die hiefür notwendigen Urkunden errichtet“; `erledigtAm` sollte im Doc-Kommentar
   beides nennen.
10. **`OoeWBFG/Kuendigung.lean`, `bauzuschussZurueck`:** § 34 Abs 2 ordnet für alte Zusicherungen „die Kündigungs- und Einstellungsgründe
    gemäß § 29“ an; die Rückforderung der Bauzuschüsse (Abs 4) ist keines von beiden. Die Funktion antwortet dafür trotzdem.
11. **Prüfblatt:** Stmk §§ 15 bis 46 sind nicht ohne Wirkung: § 15 Abs 2 (Förderungsbeiträge zurückzuzahlen), § 27 Abs 2, § 28 Abs 2 und
    § 42 Abs 2 (siehe Befund 1).

## Gegengeprüft, ohne Fund

* Die sechs neuen Fragen: Die Antworten stimmen mit dem eigenen Ergebnis überein (Befund 1 betrifft nur die Annahme der ersten).
* Grenzen: 32,5 Jahre, mehr als zwei Wohnungen, acht Monate, 50 %, Jahrestag der Einverleibung, „länger als“ sechs bzw. zwölf Monate.
* `OoeWBFG/Beihilfe.lean`: Fristfunktionen und Fassungsgrenzen. Die Zweige für Tage vor 2000 sind über die drei Aufrufer nur mit einer
  Handlung vor dem Fristbeginn erreichbar und ändern kein Ergebnis eines möglichen Falls.
* Prüfblatt, erneut gelesen: Bgld §§ 7 bis 16 und 18 (keine Regel zu Kündigung oder Tilgung), Oö § 31 (Nachlass nur „kann“), Stmk §§ 15 bis
  46 (nicht bestätigt, Befund 11).
* Die Befunde des früheren Reviews desselben Tages sind im Code erledigt.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (Anwendungsbereich § 13, § 14) | Behoben: Annahme im Kopf und in den Doc-Kommentaren, § 28 Abs 2 und § 42 Abs 2 als nicht modelliert genannt, Frage präzisiert. |
| 2 (Leerstand) | Behoben: Eingabe `inDarlehenslaufzeit` mit Grenzbeispiel. |
| 3 bis 5 (Stellen) | Behoben: Schlüssel auf den Satz eingeschränkt, Rest als nicht modelliert ausgewiesen. |
| Klasse 4 | Sätze als ausgewiesen gekennzeichnet; Fondsdarlehen, Lesart zum Umbau, Eigentumsantrag und Bauzuschüsse in Kopf bzw. Doc-Kommentar ergänzt. |
| Nachtrag aus der Schlussdurchsicht | `nachlassZulaessig` gibt für Förderungen nach dem Gesetz 2018 `none` statt `some false`: § 17 Abs 5 sagt dazu nichts. |
