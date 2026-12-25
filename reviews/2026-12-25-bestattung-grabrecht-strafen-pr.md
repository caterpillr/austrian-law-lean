# Review: Grabrecht, Enterdigung und Strafen (Bgld, NÖ, OÖ, Sbg, Vbg), zweite Runde

Datum: 25. Dezember 2026. Eine frische Claude-Instanz (Modell Sonnet) hat die Module gegen die Gesetzestexte geprüft, auch die
nach dem ersten Review geänderten Stellen. Kein Mensch hat die Funde geprüft. Inoffiziell, keine Rechtsauskunft.

Methode: Gesetzestexte, dann Signaturen (dabei waren Teile der Sätze schon sichtbar), dann Module; das frühere Review erst nach den
eigenen Funden. Nichts gebaut oder ausgeführt: die Werte unten sind aus dem Code gelesen, Wochentage nachgerechnet.

## Funde

### Klasse 1 (verdrehte Ungleichung, Rundung)
Keine.

### Klasse 2 (Ergebnis widerspricht dem Text)
1. `VbgBestG/Grab.enterdigung`, `Zweck.traegt`: `.sondergrabAsche` trägt auch bei `vorRuhezeit = true`; etwa
   `enterdigung ⟨2026,1,1⟩ false false true true .sondergrabAsche .nein = some .zuGenehmigen`. § 26 Abs 2 nennt die „Beisetzung der
   Aschenreste in einem Sondergrab nach Abs. 4“, und nach Abs 4 nur, „wenn die für den Friedhof festgelegte Mindestruhezeit
   abgelaufen ist“. Vorschlag: vor Ablauf trägt dieser Zweck nicht (`keinAnspruch`; andere wichtige Gründe über `.sonstige`), mit
   Beispiel.
2. `SbgLBG/Grab.gemeinschaftsgrabZulaessig`: Die Voraussetzung fehlt. § 33 Abs 1: „sofern sie der bisher Benutzungsberechtigte
   nicht innerhalb einer Frist von 6 Monaten anderweitig beisetzen läßt“. Auch nach anderweitiger Beisetzung ergibt sich
   `some true`. Vorschlag: Eingabe `andersBeigesetzt` wie in `BgldLBG/Grab`.

### Klasse 3 (Lücke, zu feste Antwort, überzogene Behauptung)
3. Handlungsfristen ohne Verschiebung und ohne offenen Bereich: `BgldLBG/Grab.gemeinschaftsgrabZulaessig` und
   `gemeindeDarfEntfernen` (§ 38 Abs 1 und 2), `SbgLBG/Grab.gemeinschaftsgrabZulaessig` (§ 33 Abs 1),
   `VbgBestG/Grab.gemeindeDarfEntfernen` und `eigentumDerGemeinde` (§ 40 Abs 4). Am Ende hängt eine Handlung (beisetzen, entfernen,
   übernehmen). Beispiele: Erlöschen 8. 11. 2026, sechs Monate enden Samstag, 8. 5. 2027, Sonntag 9. 5. ergibt `some true`;
   Entfernung 1. 4. 2027, ein Monat endet Samstag, 1. 5., Sonntag 2. 5. ergibt `some true` (so in `erloeschen_und_gebuehr`).
   Ob § 33 Abs 2 AVG diese Fristen verschiebt, sagt keiner der Texte; `erneuerungBinnenFrist` verschiebt dagegen. Vorschlag: nach
   AGENTS.md („hängt am Ende eine Handlung, bleibt es offen“) zwischen rechnerischem und verschobenem Ende `offen`, mindestens
   aber Lesart und Gegenlesart in den Köpfen. `verfallen` (Bgld, Sbg) dabei mitprüfen.
4. `NOeBestG/Grab.nurBestattungsunternehmen`: `Gegenstand.leiche` umfasst „Gebeine und sonstige Gewebereste“; § 19 Abs 7 nennt nur
   „Eine Enterdigung einer Leiche“. Für Gebeine vor Ablauf der Ruhefrist ergibt sich `some true`, wo Abs 7 schweigt. Vorschlag:
   eigener Gegenstand oder Eingabe mit Ergebnis `none`.
5. `strafbarkeit` in allen fünf `…/Strafen`: `uebertretung` ohne Verschulden. §§ 5 und 6 VStG (ohne Verschulden, Notstand) sind
   weder Eingabe noch unter „Lesarten“ oder „Nicht modelliert“ genannt. Vorschlag: in den fünf Köpfen nennen (Ergebnis gilt für
   eine schuldhafte, nicht gerechtfertigte Tat).
6. `OoeLBG/Strafen.strengere_verdraengt`: Docstring „Eine strengere Strafdrohung oder Gerichtszuständigkeit schließt die
   Übertretung aus“; der Satz hat nur `t.strengereStrafe = true`. Vorschlag: Hypothese `strengereStrafe = true ∨ gerichtlich = true`
   oder Docstring kürzen.

### Klasse 4 (kleinere Unschärfen)
7. `Fragen/BestattungGrabStrafen.frage_noe_eintritt`: nennt den Gemeindefriedhof nicht; §§ 27 bis 30 gelten nur für Grabstellen der
   Gemeinde (so im Kopf von `NOeBestG/Grab`). Vorschlag: „auf einem Gemeindefriedhof“.
8. `VbgBestG/Grab.Enterdigung.keinAnspruch`: „Die Genehmigungspflicht greift nicht“ liest sich als „keine Genehmigung nötig“.
   Gemeint ist: keine Pflicht, die Genehmigung zu erteilen (§ 26 Abs 2).
9. `BgldLBG/Grab.sammelgrabZulaessig`: § 38 Abs 4 verlangt bei den zwölf Monaten „ohne dass eine Beisetzung erfolgt ist“; weder
   Eingabe noch Docstring nennen das.
10. `NOeBestG/Grab.ehrengrabDauer`, `ehrengrabBeschluss`: ohne `stichtag`, anders als die übrigen Zulässigkeitsprüfungen (§ 30 in
    dieser Fassung seit 1. 1. 2015).

## Geprüft ohne Fund
- Änderungen nach dem ersten Review: `mindestensMonateVor` (offen, wenn das zurückgerechnete Ende rücken kann;
  `verstaendigung_grenze`, 30. 6. 2030 ist ein Sonntag), keine Fristrechnung mit Tageszählung vor 2000, `stichtag` bei den Dauern.
- Grenztage: Ruhefristen, 30 Jahre, § 27 Abs 5 und 8 NÖ (Begründung am 31. 12. und 1. 1.), 20 und 5 Jahre in Vbg.
- Prüfblatt, als wirkungslos markiert und neu gelesen: Bgld § 33, OÖ § 29, Sbg § 44. Kein geändertes Ergebnis; bei OÖ § 29 ist die
  Begründung ungenau (er erstreckt den Abschnitt samt § 26 auf Leichenteile und Leichenreste).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 Sondergrab vor Ablauf der Ruhezeit | behoben: `Zweck.nurNachRuhezeit`, Beispiel |
| 2 Salzburg, anderweitige Beisetzung | behoben: Eingabe `andersBeigesetzt`, Beispiel |
| 3 Ende der Handlungsfristen | behoben: `nachFristende`, Ergebnis `offen` zwischen beiden Enden (Burgenland, Salzburg, Vorarlberg) |
| 4 Gebeine in § 19 Abs 7 | behoben: eigener Gegenstand `gebeine`, Ergebnis `none` |
| 5 Verschulden nach dem VStG | behoben: unter „Nicht modelliert“ aller fünf Strafmodule genannt |
| 6 `strengere_verdraengt` | behoben: Voraussetzung umfasst auch die Gerichtszuständigkeit |
| 7 Gemeindefriedhof in der Frage | behoben |
| 8 Docstring `keinAnspruch` | behoben |
| 9 Sammelgrab | behoben: Annahme im Docstring |
| 10 Ehrengrab ohne Stichtag | behoben: beide Funktionen nehmen einen Stichtag |

## Endkontrolle

Eine weitere Claude-Instanz (Modell Opus) hat vor dem Pull Request die Entscheidungsfunktionen und Fragen Satz für Satz mit den
Gesetzestexten verglichen und die tragenden Entscheidungen im RIS nachgelesen. Zwei Punkte wurden geändert:

| Fund | Was geschah |
|---|---|
| `NOeBestG/Grab.antragWirksam` nannte auch in der COVID-19-Zeit und vor dem 7. Juli 2015 ein festes Ergebnis (`eintritt` gab dort schon `none`) | behoben: `offen`, Satz `antrag_offen` mit den Grenztagen |
| `frage_ooe_verstreuen` verschwieg die kleine Teilmenge der Asche nach § 20 Abs 5 | behoben: Die Antwort nennt sie und lässt sie offen |
