Reviewer: Claude-Subagent (nur lesend bis auf diese Datei, kein Build)

# Review: FLAG 1967 §§ 2a, 4, 5 Abs 2 bis 4, 6, 9 bis 9b, 25, 26, 30a bis 30e samt Fragen

Datum: 25. 12. 2026. Maßstab: `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md 3.2 (Kernlogik-Regeln).

## Gegenstand und Methode

Geprüft: die neuen Module `AustrianLawLean/FLAG/{Anspruchsberechtigte,Ausland,Mehrkindzuschlag,Rueckforderung,Schulfahrtbeihilfe,Waisen}.lean`, `AustrianLawLean/Fragen/FamilienbeihilfeAnspruch.lean` und die Kopfänderung in `FLAG/Familienbeihilfe.lean`.

Zuerst wurden die Fragen allein aus den Gesetzestexten (`.ris-cache/w25-flag-p*.txt`, § 55 gezielt) beantwortet und Gegenfälle gesucht, dann das Modell verglichen. Eine Judikaturabfrage wurde wiederholt (`FamLAG 1967 §4 Abs2`, VwGH, Rechtssätze, 15 Treffer, 10 gezeigt), im Übrigen wurden die gespeicherten Rechtssatztexte gelesen. Die Gegenbeispiele sind aus den Definitionen abgelesen, nicht gebaut.

Ergebnis in Kürze: Keine verdrehte Ungleichung. Die Grenzwerte (55 000 €, 2 km, 10 km, sechs Monate, Meldefrist mit dem Feiertag 8. 12. 2026, Antragsfrist 30. 6. 2027, Fünfjahresfrist ab März 2022, Stufen der Zweitunterkunft) stimmen. Die Fehler liegen bei Voraussetzungen, die fehlen, und bei Fragenantworten, die weiter gehen als der Text.

## Klasse 1: verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

## Klasse 2: direkte sachliche Widersprüche

### 1. Ausgleichszahlung in voller Höhe, obwohl es keine ausländische Beihilfe gibt

* Datei/Deklaration: `FLAG/Ausland.lean`, `ausgleichszahlungCent`, Beispiel `ausgleichszahlungCent ⟨2023, 3, 1⟩ .oesterreich true 20040 0 = some 20040`.
* Text § 4 Abs 2: „… wenn die Höhe der gleichartigen ausländischen Beihilfe, auf die sie oder eine andere Person Anspruch haben, geringer ist als die Familienbeihilfe …“. Vorausgesetzt ist ein Anspruch auf eine ausländische Beihilfe. Der VwGH (2008/15/0002, `ECLI:AT:VWGH:2008:2008150002.X02`) spricht vom Zusammentreffen mit einem solchen Anspruch.
* Gegenbeispiel: Österreicherin, Kind ständig in einem Drittstaat (§ 5 Abs 3), dort keine Beihilfe. Das Modell gibt `ausgeschlossen = true`, `auslandCent = 0` und damit die ganzen 200,40 €. § 5 Abs 3 liefe so leer.
* Vorschlag: `auslandCent : Option Nat` (`none` = kein Anspruch auf eine ausländische Beihilfe), dann keine Ausgleichszahlung oder „nicht geregelt“; das Beispiel ändern.

### 2. Kopf behauptet `none` für Eltern ohne Mutter, die Funktion gibt `some .mutter`

* Datei/Deklaration: `FLAG/Anspruchsberechtigte.lean`, `## Nicht modelliert` („`vorrang` gibt dafür `none`“), `vorrang`, `Elternteil`.
* Tatsächlich ist `none` nur vor dem 1. 7. 1995 oder ohne gemeinsamen Haushalt möglich. Der Typ kennt nur `mutter` und `vater`; zwei Väter lassen sich nicht darstellen, und `⟨true, none, false⟩` ergibt immer `some .mutter`.
* Vorschlag: den Satz berichtigen („nicht darstellbar“) oder eine Eingabe für die Elternkonstellation mit Ausgang `none` ergänzen.

### 3. „Die Funktionen mit Beträgen geben vor dem 1. September 2026 `none`“ stimmt nicht

* Datei: `FLAG/Schulfahrtbeihilfe.lean`, `## Geltungsbeginn` und `## Nicht modelliert`.
* Nur `monatlichCent` hat einen Stichtag. `pauschbetragCent`, `zweitunterkunftCent`, `verbundHoechstensCent` und `verbundAnteilCent` liefern Beträge ohne Datum.
* Vorschlag: den Satz auf `monatlichCent` beschränken oder den Stichtag auch dort führen.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

### 4. § 30d Abs 4 Satz 1 fehlt: Pauschalpreis-Fahrausweis schließt den Pauschbetrag aus

* Datei/Deklaration: `FLAG/Schulfahrtbeihilfe.lean`, `anspruch`, `monatlichCent`, `## Nicht modelliert`; Frage „45 € im Monat“.
* Text: „Die mögliche Inanspruchnahme einer Beförderung im Linienverkehr zum Pauschalpreis schließt den Anspruch auf eine Schulfahrtbeihilfe nach § 30c auf dieser Strecke aus.“ Dann zählt der Betrag nach Abs 3, gegebenenfalls aufgestockt.
* Gegenbeispiel: 12 km, fünf Tage, ein Verbund-Schülerfahrausweis ist möglich. Das Modell gibt 45 € monatlich.
* `## Nicht modelliert` nennt nur „den Zuschlag nach § 30d Abs 4“; der Ausschluss ist kein Zuschlag.
* Vorschlag: Eingabe „Pauschalpreis-Beförderung möglich“ (dann kein Pauschbetrag nach § 30c auf der Strecke), Frage um die Annahme ergänzen.

### 5. Antwort „Ja, monatlich“ verschweigt Antrag und einmalige Auszahlung

* Datei: `Fragen/FamilienbeihilfeAnspruch.lean` (letzte Frage), `FLAG/Schulfahrtbeihilfe.lean`.
* § 30e Abs 4: „Die Schulfahrtbeihilfe wird für ein Schuljahr nur einmal, nach Ablauf des Unterrichtsjahres gewährt.“ Monatliche Auszahlung gibt es auf gesonderten Antrag nur für § 30c Abs 3 erster Satz (§ 30e Abs 1 Satz 3). 45 € ist der Monatssatz, nicht eine monatliche Zahlung; höchstens zehn Monate (mit Praktikum elf).
* § 30e Abs 4 steht auch nicht unter `## Nicht modelliert`.

### 6. Tatsächlicher Aufwand (VwGH 92/14/0004) fehlt

* Datei: `FLAG/Schulfahrtbeihilfe.lean`, `## Rechtsprechung`, `Lage`, `anspruch`.
* Der Kopf zitiert aus 92/14/0004 nur `…X01` (Freifahrt). `ECLI:AT:VWGH:1995:1992140004.X02` verlangt für die Pauschbeträge außerdem, dass der Aufwand den Anspruchsberechtigten tatsächlich belastet (auf Verlangen nachzuweisen). Weder Eingabe noch Vermerk.

### 7. Frage „Unterhalt ganz aus öffentlicher Hand: kein eigener Anspruch“ gilt nicht für minderjährige Vollwaisen

* Datei: `Fragen/FamilienbeihilfeAnspruch.lean` (Frage zur öffentlichen Hand).
* § 6 Abs 1 lit a bis c nennt diesen Ausschluss nicht; er steht in Abs 5 (und Abs 2 lit d). Das Modell selbst gibt für `{ musterVollwaise with unterhaltGanzOeffentlich := true }` `some true`. Die Frage sagt ohne Einschränkung „Nein“.
* Vorschlag: „ein Kind mit lebenden Eltern, die nicht überwiegend Unterhalt leisten“ in die Frage aufnehmen und das Gegenstück für die Vollwaise als Beispiel zeigen.

### 8. Vollwaise mit gleichartiger ausländischer Beihilfe bekommt `some true`

* Datei/Deklaration: `FLAG/Waisen.lean`, `AnspruchLage`, `anspruch`.
* § 4 Abs 1 schließt „Personen, die Anspruch auf eine gleichartige ausländische Beihilfe haben“ aus; das gilt auch für die Waise (§ 30a Abs 2 setzt diesen Fall voraus). Es gibt keine Eingabe und keinen Vermerk unter `## Nicht modelliert`.

### 9. Schweiz: `.drittstaat` schließt aus, die Frage sagt „außerhalb des EWR: Nein“

* Datei: `FLAG/Ausland.lean`, `Aufenthalt`, `kindAusgeschlossen`; Frage zum Aufenthalt außerhalb des EWR.
* Die Schweiz liegt außerhalb des EWR, unterliegt aber nach dem Freizügigkeitsabkommen der Unionskoordinierung (auch § 55 Abs 56 führt sie neben den EWR-Staaten). Der Kopf erwähnt die Schweiz nur bei der Staatsangehörigkeit; „Nicht modelliert“ nennt nur „EU- und EWR-Staaten“.
* Vorschlag: Vorbehalt für die Schweiz (und zwischenstaatliche Abkommen) in Kopf und Frage, oder eigener Aufenthalt ohne Antwort.

### 10. `ausgeschlossen` nennt § 5 Abs 4 nicht

* Datei: `FLAG/Ausland.lean`, Docstring von `ausgleichszahlungCent` („nach § 4 Abs 1 oder § 5 Abs 3 ausgeschlossen“).
* Häufiger Fall: Die ausländische Beihilfe steht der anderen Person zu. Dann ist das Kind nach § 5 Abs 4 Satz 1 ausgeschlossen, und Satz 2 lässt die Ausgleichszahlung ausdrücklich zu (§ 4 Abs 2: „sie oder eine andere Person“). Wer dem Docstring folgt, setzt `false` und erhält `some 0`.

### 11. § 4 Abs 4 (jährlich, über Antrag) fehlt

* Datei: `FLAG/Ausland.lean`, Frage zur Differenz.
* Die Ausgleichszahlung wird jährlich nach Ablauf des Kalenderjahres (oder nach Erlöschen des ausländischen Anspruchs) auf Antrag gewährt. Weder modelliert noch unter „Nicht modelliert“ (dort Abs 5, 6, 7).

## Klasse 4: kleinere Unschärfen

12. `FLAG/Anspruchsberechtigte.lean`, `verzicht_nie_fuer_bezogene`: entfaltet nur die Definition (`rfl`), ist nicht als solcher Satz ausgewiesen und steht als Schlüsselsatz in Modultabelle und `## Befunde` (AGENTS 3.2). Außerdem berücksichtigt `vorrang` mit `verzichtet = true` nicht, ob der Monat schon bezogen war; die beiden Funktionen sind nicht verbunden.
13. `FLAG/Rueckforderung.lean`, `rueckzahlung_nie_negativ`: bewiesen ist `r ≤ bezogen` (nie höher als das Bezogene), nicht „nie negativ“.
14. `FLAG/Ausland.lean`, `familienbeihilfeAusgeschlossen`: Identität, nach AGENTS 3.2 kein Modell.
15. `FLAG/Mehrkindzuschlag.lean`, `einkommenSummeEuro`: Einkommen in ganzen Euro und Haushaltsdauer in ganzen Monaten. 55 000,50 € und „sechs Monate und einige Tage“ (mehr als sechs Monate) lassen sich nicht eingeben (AGENTS 3.2, kleinste Einheit).
16. `FLAG/Ausland.lean`, `anteilCent`: Die Teilung nach § 4 Abs 7 Satz 2 steht im Zusammenhang mit dem Übergang auf die Kinder nach dem Tod des Anspruchsberechtigten (Satz 1); Docstring und Zitat im Kopf lassen das weg.
17. `FLAG/Rueckforderung.lean`, `## Nicht modelliert`: „Eine Mindestdauer der Meldung bei Änderungen von Name und Anschrift ist nicht gesondert geregelt“ ist unverständlich; streichen.
18. `Fragen/FamilienbeihilfeAnspruch.lean`, Vollwaise: „wenn sie keinen Unterhalt vom Ehegatten bekommt“. Der Text stellt darauf ab, ob Unterhalt „zu leisten ist“.
19. `FLAG/Ausland.lean`, `## Rechtsprechung`: Die EuGH-Rechtssache wird mit dem Namen einer Prozesspartei bezeichnet; nach AGENTS 4 Punkt 12 nur die Zahl C-363/08 nennen.

## Prüfblatt: Stichproben

* „§ 30c Abs 3, § 30d Abs 4 nicht modelliert“: Abs 3 ist als Lücke ehrlich genannt (er kann den Betrag über den Pauschbetrag heben). Bei § 30d Abs 4 trägt die Einordnung nicht (Fund 4).
* „§ 4: modelled Abs 1 bis 3, 7 Satz 2“: Abs 4 ist stillschweigend ausgelassen (Fund 11).
* „§§ 9 bis 9c modelled“: § 9c ist laut Modulkopf nicht modelliert; der Kopf ist richtig, die Zeile im Prüfblatt zu weit.
* Judikatur § 4 Abs 2: Trefferzahl (15) wie angegeben; `Ra 2021/15/0067` passt. Für Fund 1 ist zusätzlich `2008/15/0002` einschlägig.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `ausgleichszahlungCent`: `auslandCent : Option Nat`; ohne ausländischen Anspruch 0 (VwGH 2008/15/0002 im Kopf), Beispiele angepasst. |
| 2 | Kopf berichtigt: der Fall ist im Typ `Elternteil` nicht darstellbar. |
| 3 | Kopf auf `monatlichCent` beschränkt. |
| 4 | Eingabe `pauschalpreisMoeglich`; dann `none` (§ 30d Abs 3 und 4), Zitat und Beispiel. |
| 5 | Frage und Kopf nennen Monatssatz und einmalige Auszahlung (§ 30e Abs 4). |
| 6 | Eingabe `aufwandEntstanden` (VwGH 92/14/0004 X02). |
| 7 | Frage auf Kinder mit lebenden Eltern beschränkt, Gegenbeispiel der Vollwaise. |
| 8 | `AnspruchLage.auslandsbeihilfeAnspruch` (§ 4 Abs 1). |
| 9 | `Aufenthalt.schweiz`; `kindAusgeschlossen` gibt dort ohne anderen Grund `none`. |
| 10 | Docstring nennt § 5 Abs 4. |
| 11 | § 4 Abs 4 unter „Nicht modelliert“ und in der Frage. |
| 12 | Satz als ausgewiesen gekennzeichnet, aus Modultabelle und Befunden genommen. |
| 13 | Umbenannt in `rueckzahlung_hoechstens_bezogen`. |
| 14 | `familienbeihilfeAusgeschlossen` entfernt, Schlüssel bei `kindAusgeschlossen`. |
| 15 | Einkommen in Cent, „mehr als sechs Monate“ als Eingabe. |
| 16 | Docstring von `anteilCent` nennt den Todesfall. |
| 17 | Satz gestrichen. |
| 18 | „zu leisten ist“. |
| 19 | Parteiname entfernt. |
