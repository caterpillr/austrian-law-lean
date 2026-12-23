# Review PR #1268: Leistungs- und Rechtsmittelfristen der ZPO (§§ 409, 569, 573, 575)

Unabhängiger zweiter Leser, 22. 12. 2026. Nur gelesen, nichts gebaut.

**Ergebnis:** K1: 0 · K2: 2 · K3: 1 · K4: 4. Die Einordnung als materielle Frist ist als Folgerung vertretbar. Ein falsches Rechtsergebnis habe ich nicht gefunden.

## Befunde

### K2-1: §§ 409 und 573: Die offene Lesart wird im Code entschieden, sobald die Karfreitagswertung feststeht
`AustrianLawLean/ZPO/Urteilsinhalt404.lean:419` (`leistungsfristEnde`), `:425` (`leistungsfristEndeOffen`); `ZPO/Raeumungsfrist573.lean:138` und `:148`; damit `EO/Bewilligung7.eingetreten7` und `EO/Einwendungen35.faelligkeitBestritten36` (`:458`).

Normtext, § 126 Abs 2 ZPO: „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“

Der PR nennt die Einordnung selbst Folgerung mit Gegenlesart; 7 Ob 157/07z lässt sie offen („nicht abschließend zu beantworten“). Gerechnet wird aber nur `Regel.zivilrecht`. Dass am Karfreitag `offen` herauskommt, liegt an der anderen offenen Frage (ist der Karfreitag nach dem EuFrÜb notifiziert?), nicht an der Gegenlesart. Mit `karfreitagNotifiziert := .nein` liefert `leistungsfristEnde` für Rechtskraft am 20. 3. 2026 fest `.am` 3. 4.; nach § 126 Abs 2 ZPO wäre es der 7. 4. Am 4. 4. gibt `exekutionBewilligbar573` dann `besteht`. Das widerspricht AGENTS 3.2 („Offene Lesarten nicht im Code entscheiden“).

**Vorschlag:** `Ende.aus` über `Regel.zivilrecht` und `Regel.zpo126` (Muster `rahmen7`) für §§ 409 und 573. Die Beispiele zum Kalender `kalender2026` ändern sich nicht. Dazu ein Grenzbeispiel mit `.nein`. § 569 ist nicht betroffen, weil dort die materielle Natur entschieden ist.

### K2-2 (zum Teil schon vor dem PR): § 575 Abs 3 ist an Samstag, Sonntag und Feiertag unnötig `offen`
`ZPO/Raeumungsfrist573.lean:218` (`sechsMonatsfristEnde575`), `:82` (Annahme), `:341` (`sechsMonatsfrist575_beispiele`).

Normtext, Art 1 Abs 1 EuFrÜb: „auf dem Gebiet des Zivil-, Handels- und Verwaltungsrechts einschließlich des diese Gebiete betreffenden Verfahrensrechts anzuwenden, soweit diese Fristen festgesetzt worden sind a) durch Gesetz“. Art 5: „Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag […], so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt.“

§ 575 Abs 3 ist eine durch Gesetz bestimmte Frist, vor deren Ablauf Exekution zu beantragen ist. Art 5 greift daher bei **jeder** Einordnung (materiell, prozessual, exekutionsrechtlich). 3 Ob 179/07f schließt nur die §§ 123 bis 129 ZPO aus und sagt zum EuFrÜb nichts. OGH 6 Ob 138/18i wendet Art 5 ausdrücklich als „auch zivilverfahrensrechtliche Fristen erfassend“ an. Der Rahmen „keine Verschiebung“ hat damit keine Grundlage. Er ist der einzige Grund, warum ein Antrag am Montag, 8. 6. 2026 (rechnerisches Ende Sonntag, 7. 6.) `offen` ist.

**Vorschlag:** Ende = `Ende.aus` über `Regel.art5` und `Regel.zpo126`. Dann sind Samstag, Sonntag und Feiertag fest (28. 3. → 30. 3.; 28. 2. → 2. 3.; 7. 6. → 8. 6.), `offen` bleibt nur der Karfreitag. Dass die Verschiebung für § 575 nicht entschieden ist, als Folgerung aus Art 1 und 5 benennen. Kopf, Spannungstext, CORRECTIONS und PR-Tabelle nachziehen. Wird das nicht in diesem PR gemacht, ein Issue.

### K3-1: Ab wann das Modell gilt, steht nirgends; der bisherige Vorbehalt wurde gestrichen
`ZPO/Bestandverfahren568.lean:118` (gestrichen: „Welche Fassung des § 903 ABGB oder des § 126 ZPO die Frist trifft, ist nicht geprüft.“); ebenso ohne Angabe `Urteilsinhalt404.lean:130` ff. und `Raeumungsfrist573.lean`.

§ 126 ZPO in der Fassung davor (`NOR12020259`): „Fällt das Ende einer Frist auf einen Sonntag oder Feiertag, so ist der nächste Werktag als letzter Tag der Frist anzusehen.“ Die heutige Fassung (`NOR40138482`) gilt seit 1. 1. 2012, das EuFrÜb seit 28. 4. 1983. Die Funktionen nehmen jedes Datum an und rechnen die „Gegenlesart § 126 Abs 2“ immer nach heutigem Text. Für die Zeit davor kommt das Fristenablauf-Hemmungsgesetz BGBl. Nr. 37/1961 in Betracht (laut `Grundlagen/Fristende`, hier nicht selbst gelesen).

**Vorschlag:** In allen drei Köpfen als Annahme: „gerechnet nach geltendem Recht; Fristenden vor dem 1. 1. 2012 nicht geprüft“.

### K4-1: § 409 Abs 3 stützt das Zählen weiter auf § 125 Abs 1 ZPO
`ZPO/Urteilsinhalt404.lean:127`. „§ 125 Abs 1 lässt den Tag des Ereignisses nicht mitzählen.“ Nach der jetzt gewählten Lesart sind die §§ 123 bis 129 ZPO nicht anwendbar; dann trägt § 902 Abs 1 ABGB oder Art 3 EuFrÜb (im Ergebnis gleich; beide hier nicht neu gelesen). **Vorschlag:** einen Halbsatz dazu.

### K4-2: „in der Lehre nicht anwendbar“ ist weiter als die Entscheidung
`ZPO/Urteilsinhalt404.lean:130`. 7 Ob 157/07z berichtet das nur von Buchegger („wobei selbst Buchegger […] ausdrücklich die Anwendbarkeit der §§ 123 bis 129 ZPO […] verneint“). **Vorschlag:** „nach Buchegger“ statt „in der Lehre“.

### K4-3: CORRECTIONS nennt nicht alle betroffenen Ergebnisse
`CORRECTIONS.md:19`. Die Änderung wirkt über `eingetreten7` auch auf `EO/Einwendungen35.faelligkeitBestritten36` (§ 36 EO) bei Titeln nach § 409 mit Ende am Karfreitag. **Vorschlag:** in der Zeile ergänzen.

### K4-4: Kopf zu § 575 nennt Art 5 nur als offene Möglichkeit
`ZPO/Raeumungsfrist573.lean:82`: „ob § 126 Abs 2 über § 78 EO oder Art 5 EuFrÜb gilt […], sagt der OGH nicht.“ Art 5 gilt aus sich selbst, unmittelbar. Entfällt, wenn K2-2 umgesetzt wird.

## Antworten auf die Fragen

### 1. Tabelle je Frist

| | § 409 | § 569 | § 573 Abs 1 / Abs 2 | § 575 Abs 3 |
|---|---|---|---|---|
| Norm (Kern, wörtlich) | „Diese Frist beträgt […] vierzehn Tage.“ (Abs 1); „von dem Tage an […], mit dem das Urteil […] wirksam geworden ist […], sonst von dem Tage nach Eintritt der Rechtskraft“ (Abs 3) | „binnen vierzehn Tagen nach Ablauf der Bestandzeit, oder […] binnen einer der Hälfte der ursprünglich bedungenen Zeit gleichkommenden Frist“ | „binnen vierzehn Tagen“ ab dem Zeitpunkt des § 409 / „längstens binnen vierzehn Tagen nach Ablauf der Bestandzeit“ | „binnen sechs Monaten nach dem Eintritte der […] bestimmten Zeit […] Execution beantragt“ |
| Funktion | Leistung an den Gegner | Klage, hindert die stillschweigende Erneuerung | Räumung; danach Exekution (Abs 3) | Exekutionsantrag, sonst tritt der Titel außer Kraft |
| materiell / prozessual | offen (Lehre: materiell oder beides); Modell materiell | materiell (RS0020836, 3 Ob 179/07f, 6 Ob 575/94) | nicht entschieden; Modell materiell | verfahrensrechtlich, Exekutionsverfahren (3 Ob 179/07f) |
| Beginn | Wirksamkeit (zwei Lesarten: w+13 oder w+14) oder Rechtskraft (r+14) | Ablauf + 14 oder halbe Zeit | wie § 409 / Ablauf + 14 | Zeit der Räumung, nach Rsp frühestens ab Vollstreckbarkeit; `plusMonate 6` |
| freier Endtag im Modell | nächster Werktag, Karfreitag `offen` | ebenso | ebenso | drei Rahmen, `offen` (K2-2) |
| § 222 (verhandlungsfreie Zeit) | keine Hemmung (keine Notfrist im Rechtsmittelverfahren) | keine | keine | keine (3 Ob 179/07f) |
| Zustellung nach dem EuFrÜb | Wirksamkeits- bzw. Rechtskrafttag ist Eingabe; Zustelltag wird nicht mitgezählt (Art 2, 3 nicht neu gelesen) | Ablauftag zählt nicht mit (Annahme) | wie § 409 / wie § 569 | Art 4 Abs 2 zu `plusMonate` nicht neu gelesen |
| Beleg | 7 Ob 157/07z (Folgerung) | 6 Ob 575/94 (Sonntag), sonst Folgerung | Folgerung | 3 Ob 179/07f |
| Urteil | vertretbar, K2-1 | richtig | vertretbar, K2-1 | K2-2 |

Grenztage (von Hand und mit einem eigenen Python-Kalender nachgerechnet; Ostern 2026: 5. 4.):

| Rechnerisches Ende | §§ 409, 569, 573 | § 126 Abs 2 ZPO | Stimmt mit den Beispielen |
|---|---|---|---|
| Sa 28. 11. 2026 | Mo 30. 11. | Mo 30. 11. | ja |
| So 29. 11. 2026 | Mo 30. 11. | Mo 30. 11. | ja |
| Karfreitag 3. 4. 2026 | `offen` 3. 4. bis Di 7. 4. | Di 7. 4. | ja |
| Do 24. 12. 2026 | 24. 12. (kein Feiertag) | 24. 12. | ja (§ 409) |
| Fr 25. 12. 2026 | Mo 28. 12. | Mo 28. 12. | ja |
| Do 31. 12. 2026 | 31. 12. | 31. 12. | kein Beispiel |
| 15. 7. bis 17. 8. (etwa Fr 14. 8.; Sa 15. 8. → Mo 17. 8.) | keine Hemmung | keine Hemmung | kein Beispiel, unkritisch |
| 24. 12. bis 6. 1. (etwa Mi 6. 1. 2027 → Do 7. 1.) | keine Hemmung | keine Hemmung | außerhalb der Beispiele |

### 2. Trägt die Einordnung der §§ 409, 573 als Folgerung?
Ja, als Folgerung. Im Volltext gelesen:
- **7 Ob 157/07z:** Die Natur der Leistungsfrist ist obiter als Beispiel genannt und offen gelassen. Der Satz zu „allen materiell-rechtlichen Fristen“ mit Samstag steht in den Gründen; entschieden wurde ein Sonntag.
- **3 Ob 179/07f:** entscheidet zu § 575 (keine Hemmung, §§ 123 bis 129 ZPO unanwendbar). § 569 als materiell („unbestritten“) ist Begründung, nicht Spruch.
- **6 Ob 575/94:** § 569, Ende Sonntag 28. 6. 1992, Klage am Montag rechtzeitig nach § 903 Satz 3 ABGB. Entschieden, wie behauptet.
- **RS0017550:** nur zu Verjährungsfristen; trägt zu §§ 409/573 nichts Eigenes.

`offen` müsste es dort sein, wo die Lesarten auseinandergehen, also am Karfreitag, und zwar unabhängig von der Kalenderwertung (K2-1). Die Gegenlesart § 126 Abs 2 ZPO ist im Wesentlichen fair dargestellt (K4-2).

### 3. § 575
Dass 3 Ob 179/07f die Frage nicht entscheidet, ist richtig. Ein sicheres Ergebnis ist trotzdem möglich: für Samstag, Sonntag und Feiertag aus Art 1 und 5 EuFrÜb (K2-2). Nur der Karfreitag bleibt offen. Die Suchen „§ 575“ mit „Sonntag“, „Samstag“ und „Fristenberechnung“ ergaben in den Entscheidungstexten der Justiz keinen Treffer.

### 4. `EO/Bewilligung7`
Der Widerspruch ist behoben: `eingetreten7` ruft `leistungsfristEndeOffen`, das bei Rechtsmittel genau `Regel.zivilrecht` rechnet. `zeitpunkt7_409_wie_frist` deckt nur diesen Fall ab, was der Doc-Kommentar richtig sagt. Keine doppelte Verschiebung (ein `ende`-Aufruf je Lesart; § 573 Abs 1 reicht nur durch). In `Fragen/`, `Faelle/`, `Pruefungen/` und `Praxisfaelle/` habe ich keinen Aufrufer gefunden; indirekt `EO/Einwendungen35` (K4-3).

### 5. `ris.py`-Warnung
In Ordnung: nur bei Norm, `--entscheidungstexte` und Justiz; Ausgabe auf stderr, stdout und Anfrage unverändert. Der Test prüft Warnung, weitergereichte Norm und drei Fälle ohne Warnung. `verify/test_ris.py`: 90 Tests grün. Die neueren Treffer, die ich sah, tragen tatsächlich keine Norm.

## A. Übergangsrecht
| Bestimmung | in Kraft seit (RIS) | Übergangsbestimmung im RIS-Dokument |
|---|---|---|
| § 409 ZPO `NOR12020546` | 31. 7. 1929 | keine |
| § 569 `NOR12020715` | 1. 1. 1898 | keine |
| §§ 573, 575 `NOR12020719`, `NOR12020721` | 1. 5. 1983 | keine |
| § 126 `NOR40138482` | 1. 1. 2012 | keine |
| § 903 ABGB `NOR12018627` | 1. 1. 1917 | keine |
| EuFrÜb Art 1, 5 | 28. 4. 1983 | keine |

Die Übergangsartikel der Novellen selbst habe ich **nicht** im Wortlaut gelesen. Das Modell hat keinen Stichtag (K3-1).

## B. bis D.
- Kein neuer Umkehrschluss, kein neues `nein` statt `offen`, keine neue Voreinstellung.
- Vor dem PR schon da, nicht gezählt: `leistungsfristEndeOffen` und `raeumungsfristEnde573Abs1` rechnen auch bei Rechtskraft vor Wirksamkeit (nur `eingetreten7` gibt `none`); `erneuerungsfristEnde569` nimmt `kuerzerAlsEinMonat = true` mit jeder Tageszahl an.
- Die beiden neuen Sätze `…_rechtsmittel` und `…_wie_frist` sind reine Konsistenzsätze, was zu ihrem Zweck passt.
- Suchvermerke nachgezählt, alle bestätigt: „Räumungsfrist“ mit „Samstag“/„Sonntag“ 0/0; „Leistungsfrist“ mit „Samstag“ 20, „Sonntag“ 16, „§ 903 ABGB“ 2, „126 Abs 2 ZPO“ 1. Die 36 Treffer zu Samstag und Sonntag habe ich nicht alle gelesen.
- Keine Änderung an Antworten in `Fragen/`; auf der Webseite ändert sich nur die erzeugte `site/module.md`. Keine neuen lokalen Pfade oder Namen von Privatpersonen. Die Gesetzesseite zur ZPO besteht und wird vom PR nicht berührt.

## E. Werkzeuge
- `tools/stellen.py --streng`: 0 Fehler, 0 Warnungen.
- `tools/hinweise.py --nur-fehler`: 0 Fehler.
- `tools/zitate.py --offline` (geänderte Module): OK; ein Dokument ohne Text im Zwischenspeicher, Dateien damit nicht geprüft.
- `verify/zitate_gate.py`: **ein Fehler** in `EKEG/Eigenkapitalersatz.lean` (4 Zitate). Die Datei ist nicht Teil des PR; die Ursache habe ich nicht geprüft.
- `verify/check_sources.sh --ohne-tests`: OK. `verify/kernlogik.py`: 0 harte Verstöße, 2 bekannte Warnungen.

## Nicht geprüft
- Kein Lean-Build: ob die Sätze durchgehen, die Mutationszahlen und die „22 Module“ sind nicht nachgeprüft.
- Kommentare und Literatur; VwGH und VfGH.
- Übergangsartikel der Novellen; Fristenablauf-Hemmungsgesetz im Wortlaut.
- Die Rechtssätze in den Modulköpfen, die der PR nicht ändert.
- Selbsttests außer `test_ris.py`.
