# Review (zweite Runde): Oö. GemO 1990, §§ 3 bis 30 in Auswahl, 28. 12. 2026

Keine Rechtsauskunft.

Geprüft: `OoeGO/Name.lean`, `OoeGO/Gemeindegebiet.lean`, `OoeGO/Mandat.lean`, `OoeGO/Vorstandswahl.lean`,
`Fragen/OoeGemeindeMandat.lean`, Änderung in `OoeGO/Vorstand.lean`, gegen die RIS-Texte im Zwischenspeicher.
Nur gelesen, nichts gebaut. Prüfblatt stichprobenweise: §§ 2, 11 und 21.

## Ergebnis

Kein Fund der Klasse 1. Die Antworten der zehn Fragen stimmen im Kern. Die drei Lesarten:

* Zweidrittelmehrheit: Basis der anwesenden Stimmberechtigten (§ 51 Abs 1 und 2, Enthaltung wie Nein) ist vertretbar und
  als Lesart genannt; § 12 Abs 5 rechnet richtig von den abgegebenen Stimmen.
* § 26 Abs 2 Gleichstand: beide Lesarten gerechnet, bei Abweichung offen. In Ordnung.
* § 23 Abs 1 Z 6: drei Sitzungen und Aufforderung richtig; zur Begründung siehe Fund 3.

## Klasse 2

1. **`Gemeindegebiet.kosten`, Vereinbarung vor dem Inkrafttreten.** `binnenMonaten` gibt für eine Handlung vor dem Ereignis
   `offen`; `kosten inkraft inkraft tag (some v)` mit `v` vor `inkraft` ist also `offen`, ebenso ohne Vereinbarung ein `tag`
   vor `inkraft`. § 12 Abs 4 nennt nur das Ende („innerhalb eines Jahres ab Inkrafttreten … nicht zustande“); eine vorher
   geschlossene Vereinbarung ist der Regelfall und lässt keine Entscheidung der Landesregierung zu.
   Vorschlag: `v` vor `inkraft` ergibt `.vereinbarung`, `tag` vor `inkraft` ohne Vereinbarung `.nochOffenZurVereinbarung`,
   je mit Beispiel. Bei `antragAuseinandersetzung` (§ 7 Abs 3) das `offen` vor dem Inkrafttreten unter „Lesarten“ nennen.
2. **`Name.erhebung`, Übergang zur Fassung LGBl 62/2026.** Die Funktion wählt das Recht nach `stichtag`, ohne zu sagen, ob
   das der Tag des Gemeinderatsbeschlusses oder der Entscheidung der Landesregierung ist. Übergangsbestimmungen der Novelle
   sind weder gelesen noch als nicht gelesen genannt. Ein vor dem 1. September 2026 mit 13 von 25 Stimmen beschlossener,
   noch nicht erledigter Antrag kann so als sicheres „nein“ erscheinen. Vorschlag: im Kopf („Nicht modelliert“) anhängige
   Anträge und die nicht gelesenen Übergangsbestimmungen nennen und `stichtag` als Tag des Beschlusses festlegen.

## Klasse 3

3. **`Mandat`, Lesart zur Weigerung.** Der Kopf sagt, die Fiktion ersetze nur die Weigerung, und lässt ohne Aufforderung
   dennoch offen. Vorschlag: die Gegenlesart ausdrücklich benennen (die Fiktion ersetzt auch die Aufforderung). Außerdem
   unter „Nicht modelliert“: dass die Aufforderung der Weigerung vorausgehen muss, wird nicht geprüft.
4. **`Mandat.ooe_verzicht_nicht_vor_einlangen`:** Der Docstring sagt auch „spätestens zum angegebenen Zeitpunkt“; der Satz
   beweist nur, dass die Wirksamkeit nicht vor dem Einlangen liegt. Vorschlag: „Ein Verzicht wird nie vor seinem Einlangen
   wirksam.“
5. **`Mandat.ooe_bescheid_noetig`:** entfaltet nur `eintritt`, steht aber als Befund. Vorschlag: im Docstring als
   Entfaltung der Definition ausweisen und den Punkt aus `## Befunde` und der Modultabelle nehmen.
6. **`Fragen.frage_wappen`:** „gestattet“ gilt nur unter Wahrung des Ansehens der Gemeinde (§ 4a Abs 1). Ergänzen.
7. **`Fragen.frage_zweiter_vizebuergermeister`:** „Ja“ setzt voraus, dass die zweite Fraktion ein wählbares Mitglied im
   Gemeindevorstand hat; sonst wählt die stärkste (§ 27 Abs 5, nicht gerechnet). Ergänzen.
8. **`Name.ehrungsbeschluss`:** Der Docstring sollte sagen, dass die Ehrungen nach § 16 Abs 6 nicht erfasst sind (dort
   keine Drei-Viertel-Mehrheit genannt).

## Prüfblatt

§ 11: ohne Wirkung bestätigt. § 21: bloße Aufzählung, ohne Wirkung; fehlt in der Tabelle. § 2 Abs 1 hat eine Rechtsfolge
ohne Zahl (Genehmigung, Versagung nur aus öffentlichen Rücksichten); als nicht modelliert genannt, kein Fehler im Modell.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `Gemeindegebiet.kosten` gibt bei Vereinbarung vor dem Inkrafttreten `.vereinbarung`, ohne Vereinbarung vor dem Inkrafttreten `.nochOffenZurVereinbarung`, mit Beispiel; der frühe Antrag nach § 7 Abs 3 steht unter „Lesarten“. |
| 2 | Behoben: Stichtag ist der Tag des Gemeinderatsbeschlusses; anhängige Anträge und nicht gelesene Übergangsbestimmungen stehen unter „Nicht modelliert“. |
| 3 | Behoben: Gegenlesart genannt; die Reihenfolge Aufforderung, Weigerung steht unter „Nicht modelliert“. |
| 4 | Behoben: Docstring von `ooe_verzicht_nicht_vor_einlangen` gekürzt. |
| 5 | Behoben: `ooe_bescheid_noetig` als Entfaltung ausgewiesen, aus Befunden und Modultabelle genommen. |
| 6 | Behoben: `frage_wappen` nennt die Wahrung des Ansehens. |
| 7 | Behoben: `frage_zweiter_vizebuergermeister` nennt den Vorbehalt nach § 27 Abs 5. |
| 8 | Behoben: Docstring von `ehrungsbeschluss` schließt § 16 Abs 6 aus. |
