# Review vor dem PR: Gemeindehaushalt und Gemeindeaufsicht in Salzburg und Tirol, 27. 12. 2026

Gegenstand: `SbgGO/Haushalt.lean`, `SbgGO/Aufsicht.lean`, `TirGO/Haushalt.lean`, `TirGO/Aufsicht.lean`,
`Fragen/GemeindeHaushaltSbgTir.lean`. Methode: erst eigene Antworten und Grenztage aus den Gesetzestexten, dann Vergleich
mit dem Code, zuletzt Abgleich mit dem früheren Review. Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1. Zahlen, Schwellen, Grenztage und Fassungsgrenzen stimmen mit meinen Antworten überein; die Funde des
früheren Reviews sind im Code erledigt. Offen sind eine nicht ausgewiesene Lesart in § 69 Sbg, einige ungenannte
Voraussetzungen, fehlende Fristen für Gemeindebewohner und Prosa.

## Funde

### Klasse 2 (wesentliche Lücke, überzogene Aussage)

1. **`SbgGO.Aufsicht.genehmigungNoetig`, Fall `kassenkredit`; `Fragen.…frage_sbg_kassenkredit`.** Das Modell prüft nur Z 3
   (und Z 5) und gibt bis 5 % `some .nein` für § 69 insgesamt. § 69 Abs 1 Z 2 erfasst aber auch „sonstige Fremdfinanzierungs-
   … verträge“, die die freie Spitze „unter 7,5 %“ senken, „sowie das Eingehen von endfälligen Kreditverhältnissen“; eine
   Barvorlage kann endfällig sein. Dass Z 3 als Sonderregel die Z 2 verdrängt, ist vertretbar, sagt der Text aber nicht und
   steht nicht unter „Lesarten“. Vorschlag: Lesart nennen (oder bei Kassenkrediten ohne Angaben zu Z 2 `offen`) und die Frage
   auf „nach § 69 Abs 1 Z 3“ stellen.

### Klasse 3 (klein)

2. **`SbgGO.Aufsicht.erledigungRechtzeitig`.** § 68 Abs 1 Z 4: „ohne Verzug, spätestens aber sechs Monate nach dem
   Einlangen“. `some .ja` prüft nur die Höchstfrist; „ohne Verzug“ fehlt im Kommentar und unter „Nicht modelliert“. Vorschlag:
   als Eingabe (Wertung) aufnehmen oder ausdrücklich als nicht geprüft nennen und den Namen auf die Höchstfrist beschränken.
3. **`TirGO.Haushalt.buergermeisterDarfLeisten`.** § 98 gilt nur für „eine im Voranschlag nicht oder nicht in ausreichender
   Höhe vorgesehene Mittelverwendung“. Die Voraussetzung ist weder Eingabe noch genannt; ohne sie liest sich `.nein` (nicht
   dringlich) als Verbot auch für veranschlagte Ausgaben. Vorschlag: im Kommentar als Annahme nennen oder als Eingabe führen.
4. **`TirGO.Haushalt.kassenstaerkerHoehe`.** § 84 Abs 3 Satz 1: Kassenstärker nur, „soweit Auszahlungen des Haushaltes nicht
   rechtzeitig geleistet werden können“; dazu „nach Möglichkeit innerhalb eines Jahres zurückzuzahlen“. Beides fehlt unter
   „Nicht modelliert“. Vorschlag: nennen (die Funktion prüft nur die Höhe).
5. **`TirGO.Haushalt.uebertragungZulaessig`.** `some true` („zulässig“) prüft nur den Höchstbetrag von 10 v. H.; § 95 Abs 4
   nennt auch die Empfänger (Gemeindevorstand, bestimmte Ausschüsse). Vorschlag: `uebertragungImHoechstmass`.
6. **Befund `ohne_grund_zu_erteilen` und `frage_tirol_ohne_grund` („Anspruch auf die Genehmigung“).** § 123 Abs 3 sagt „ist
   die Genehmigung zu erteilen“; § 116 Abs 2 sagt „Auf die Ausübung des Aufsichtsrechts besteht kein Rechtsanspruch.“ Das
   Verhältnis ist nicht erörtert, und die zitierten Rechtssätze sagen dazu nichts. Vorschlag: „Dann ist zu genehmigen“ bzw.
   „Muss die Aufsicht dann genehmigen?“.
7. **„Nicht modelliert“ der Tiroler Module.** „§§ 82 und 83 (… Nachweise und Pflichten ohne Frist)“ trifft für § 83 Abs 1
   nicht zu: entnommene Mittel sind „jedenfalls aber im Folgejahr, wieder zuzuführen“. § 99 Abs 4 (Kassenbestand „mindestens
   wöchentlich“ zu vergleichen) ist ebenfalls eine Frist. § 108a (Eröffnungsbilanz bei Vereinigung „längstens bis 30. Juni“
   zu beschließen) kommt gar nicht vor. Vorschlag: modellieren oder mit zutreffendem Grund nennen.
8. **Fristen für Gemeindebewohner fehlen auf `site/fristen.md`:** Sbg § 57 Abs 1 (Anregungen zum Voranschlagsentwurf, eine
   Woche), § 60 Abs 2 (Einwendungen gegen den Rechnungsabschluss, eine Woche), TGO § 93 Abs 1 (Einwendungen zum
   Voranschlagsentwurf, zwei Wochen Auflage) und § 108 Abs 5 (Einwendungen zum Rechnungsabschluss, „gilt § 93 sinngemäß“).
   Die Verweisnorm des § 108 Abs 5 ist zudem nicht modelliert (`TirGO.Haushalt.einwendungRechtzeitig` nennt nur § 93).
   Vorschlag: vier Zeilen ergänzen und § 108 Abs 5 im Kommentar der Funktion mit einem Beispiel aufnehmen.
   `betraege.md`, `altersgrenzen.md`, `meldepflichten.md`: nichts Alltägliches fehlt (Schwellen und Pflichten der Organe).

### Klasse 4 (Prosa)

9. `frage_sbg_ein_mitglied_frueher`: „Wäre es am 4. März 2026 anders gewesen?“ ist allein nicht verständlich; Frage mit
   Ausschuss, Zahl der Mitglieder und Land ausschreiben. In den Antworten zu `frage_sbg_ein_mitglied`, `…_frueher`,
   `frage_sbg_kassenkredit`, `frage_sbg_aufloesung` und `frage_sbg_baurecht_ohne_genehmigung` fehlt das Land bzw. das Gesetz.
10. `SbgGO/Aufsicht.lean` und `SbgGO/Haushalt.lean`, „Geltungsbeginn“: „für einen früheren Stichtag antwortet das Modell mit
    `none`“ gilt nicht für die Funktionen ohne Datum (`genehmigungZ2`, `genehmigungZ3`, `mitgliederzahl`, `eingriff`,
    `nachweisAnAusschuss` u. a.). Satz wie in `TirGO/Aufsicht.lean` ergänzen.
11. `TirGO.Haushalt.verfuegungsmittelImRahmen`: „vorher ohne diese Grenze“ ist nur für die TGO belegt (§ 96 alte Fassung
    ohne Abs 4); „in der TGO vorher nicht geregelt“.
12. `SbgGO/Haushalt.lean`, „Nicht modelliert“: § 61 Abs 8 Satz 1, 2, 4 und 5 (Tagesordnung, Ergänzungsverlangen der
    Fraktionen) fehlen.
13. Als Befunde bzw. Schlüsselsätze geführt, aber im Wesentlichen nur entfaltete Definitionen:
    `ohne_genehmigung_keine_wirkung`, `defizit_gedeckt_ausgeglichen`, `ohne_grund_zu_erteilen`,
    `kassenstaerker_nein_ohne_grund`. Im Kommentar als ausgewiesen kennzeichnen.

## Stichproben

- Abschnitte „ohne Rechenfolge“ erneut gelesen: §§ 82/83, §§ 99 bis 107 und § 108a TGO (siehe Fund 7).
- § 119 TGO in der Fassung 2020 (`LTI40017079`) nachgelesen: die Dreimonatsfrist stand schon dort. Die alte Fassung des
  § 123 (`LTI40042548`) deckt sich mit dem Modell (nur die Baurechtsverträge fehlen).
- § 72 Sbg gibt ohne beide Gründe `.nein`, § 126 TGO `offen`; beides ist vertretbar, kein Fund.
- Nicht gebaut; die Beispiele wurden gelesen, nicht ausgeführt.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1 | Lesart ‚Z 3 neben Z 2‘ im Kopf von `SbgGO/Aufsicht.lean`; die Frage fragt nach der Kassenkreditschwelle und nutzt `genehmigungZ3`. |
| 2 | Umbenannt in `erledigungBinnenSechsMonaten`; „ohne Verzug“ als nicht geprüft genannt. |
| 3 | Voraussetzung des § 98 im Kommentar von `buergermeisterDarfLeisten` als Annahme genannt. |
| 4 | Beide Sätze des § 84 Abs 3 unter „Nicht modelliert“. |
| 5 | Umbenannt in `uebertragungImHoechstmass`; Empfänger als nicht geprüft genannt. |
| 6 | Befund und Frage sagen „zu genehmigen“; § 116 Abs 2 im Befund erwähnt. |
| 7 | „Nicht modelliert“ nennt die Rückführungsfrist des § 83, § 99 Abs 4 und § 108a. |
| 8 | Hinweis auf `site/fristen.md`; § 108 Abs 5 im Kommentar von `einwendungRechtzeitig` mit Beispiel. |
| 9 | Frage ausgeschrieben, Land und Gesetz in den Antworten. |
| 10 | Satz zu Funktionen ohne Datum in beiden Salzburger Köpfen. |
| 11 | „in der TGO vorher nicht geregelt“. |
| 12 | § 61 Abs 8 Satz 1, 2, 4 und 5 ergänzt. |
| 13 | Die vier Sätze als ausgewiesen gekennzeichnet. |
