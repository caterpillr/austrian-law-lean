# Semantische Prüfung: K-ChG §§ 5, 7, 8 und Verlegung (antidiskriminierung-1-rest)

Inoffiziell, keine Rechtsauskunft. Stand 29. 12. 2026. Unabhängiger Review.

Geprüft: `AustrianLawLean/Grundlagen/LandesChancengleichheit.lean`, `AustrianLawLean/KtnChancG/Leistungen.lean`,
`AustrianLawLean/Fragen/ChancengleichheitLaender.lean`, `site/beitraege/befunde/APneu.md`, Stichproben im Prüfblatt. Zuerst wurden
die Antworten aus dem Gesetzestext und den Signaturen notiert, dann die Rümpfe gelesen. Die Gegenbeispiele zu Fund 1, 3 und 7 wurden
mit `#eval` nachgerechnet.

## Klasse 1: verdrehte Bedingung

**1. § 5 Abs 11: „sofern das andere Land erst ab diesem Zeitpunkt … gewährt“ ist an den falschen Tag geknüpft.**
`LandesChancengleichheit.wegzug` (Zweig ohne Einzelarbeitsplatz), Kopfteil „Zählweise“, Befund „Der Tag der Verlegung zählt beim
Monatsende mit“, zweites `example`.
Der einzige Zeitpunkt, den der Satz davor nennt, ist das Ende des Monats der Verlegung; Abs 12 ist das Spiegelbild (Leistung im
Zuzugsland erst nach Ablauf dieses Monats). Das Modell liest „diesem Zeitpunkt“ als Tag der Verlegung. Verlegung am 10. 5. 2027:

* anderes Land ab 1. 6. (Regelfall): Modell `offen`, nach dem Wortlaut `bisTag 31. 5.`;
* anderes Land ab 10. 5.: Modell `bisTag 31. 5.` (Doppelleistung, die der Vorbehalt ausschließt), nach dem Wortlaut ist der
  Vorbehalt nicht erfüllt.

Vorschlag: `Datum.lt (monatsEnde v.tag) ab` ergibt `bisTag (monatsEnde v.tag)`; beginnt das andere Land früher, `offen` (der Text
sagt nicht, was dann gilt); `none` bleibt `offen`. Kopf, Befund und Beispiele nachziehen, je ein Grenzfall für 31. 5. und 1. 6.

## Klasse 2: direkte Widersprüche

**2. Die Vorarlberger Parallele stimmt nicht.** Kopf von `LandesChancengleichheit` („Der Unterschied liegt nur in der Bezeichnung
der Arbeit“), Docstrings von `wegzug`, `Ausgang`, `Wegzug`, `monatsEnde`. Vbg. ChancenG § 6 Abs 2: „wird Integrationshilfe durch
weitere sechs Monate hindurch geleistet“, ohne „nur dann“ und ohne „höchstens“, und er erfasst auch die Verlegung des Aufenthaltes.
K-ChG § 5 Abs 9: „nur dann für höchstens weitere sechs Monate“, nur Hauptwohnsitz. Vorarlberg ist zudem nicht geprüft. Vorschlag:
Tabelle und alle Vbg-Verweise streichen.

**3. Docstring von `wegzug`: das Datum-Gate prüft nicht den Tag der Verlegung.** Der Docstring sagt „Gilt die Fassung nicht schon
am Tag der Verlegung (`fassungAb`), ist das Ergebnis `none`“; der Code prüft nur `stichtag`. Gegenbeispiel:
`wegzug ⟨2023,5,1⟩ ⟨2027,1,1⟩` mit Verlegung 1. 3. 2015 gibt `bisTag 31. 8. 2015`. Vorschlag: zusätzlich
`Datum.lt v.tag fassungAb` ergibt `none`. Die Beispiele verwenden für Kärnten außerdem `⟨2006,9,1⟩` statt 1. 5. 2023.

**4. Zweite Frage: „bis dahin?“ wird mit „Ja“ beantwortet, das Ergebnis endet aber vorher.** `frage_kchg_verlegung`: Tirol zahlt ab
1. 12. 2027, die Antwort lautet „Ja, bis einschließlich 9. November 2027“. Für 10. bis 30. 11. gibt es nichts. Vorschlag: „Nicht
ganz: nur bis …“. In die Frage gehören auch „geschützte Arbeit“ (Abs 9 betrifft nur diese Leistung), die Annahme, dass die
Verlegung nicht durch die Leistung bedingt ist, und die Gegenseitigkeit.

**5. Befund auf der Webseite zu weit und teils falsch.** `site/beitraege/befunde/APneu.md`: „Wer Kärnten verlässt, erhält die Hilfe
nur dann weiter, wenn das andere Land später oder gar nicht leistet“. Abs 8 gibt sie bei durch die Leistung bedingter Verlegung ohne
diese Bedingung; ohne Gegenseitigkeit (Abs 13) gibt es sie gar nicht; für „gar nicht“ (`none` = unbekannt) gibt das Modell `offen`.
Vorschlag: „Ohne Gegenseitigkeit endet die Leistung. Sonst läuft sie bei einer durch die Leistung bedingten Verlegung weiter,
andernfalls bis Monatsende bzw. beim Einzelarbeitsplatz höchstens sechs Monate, je nach Beginn im anderen Land.“

## Klasse 3: überzogene Behauptungen, fehlende Fälle

**6. Ende der sechs Monate ohne Gegenlesart festgelegt.** `wegzug`, Abs 9: `vortag (plusMonate tag 6)` (14. 9. bzw. 9. 11.). Nach
der üblichen Zählung (§ 902 Abs 2 ABGB, § 32 Abs 2 AVG) enden sechs weitere Monate am 15. 9. bzw. 10. 11. Der Kopf nennt die
Lesart, aber weder diese Gegenlesart noch ein Beispiel für den Unterschied. Vorschlag: Ende am gleich bezifferten Tag, oder den
Grenztag als offen ausweisen.

**7. „Feststehend schlägt offen“ verletzt.** `gegenseitigkeit = .offen` gibt immer `offen`, auch wenn beide Zweige `keine` ergeben
(Einzelarbeitsplatz, nicht bedingt, anderes Land schon vor der Verlegung). Vorschlag: in diesem Fall `keine`.

**8. `personVoraussetzung` mit `.ohneAufenthalt` gibt `offen`.** `personVoraussetzung ⟨true, true, false, [.ohneAufenthalt]⟩ z` ist
`offen`, obwohl Abs 1 den tatsächlichen Aufenthalt verlangt und nicht nachsehbar ist (so auch der Satz
`personVoraussetzung_nein_ohne_hauptwohnsitz` im Docstring). Vorschlag: `.ohneAufenthalt ∈ ausschluesse` ergibt `.nein`.

**9. Unbelegte Aussage zu § 6 Abs 8 lit b.** „Nicht modelliert“ in `Leistungen.lean` nennt die „2000%“ „unplausibel“ und vermutet
einen Tippfehler, „nicht nachgeprüft“, und verweist auf „PR-Hinweise“, die es im Repository nicht gibt. Vorschlag: streichen.

**10. Prüfblatt: „kein Effekt“ trifft nicht zu.** § 25 Abs 4 K-ChG ändert den Betrag („Im Monat der Antragstellung gebührt der
jeweilige Betrag nach § 8 anteilig ab dem Tag der Antragstellung … Der Kalendermonat ist einheitlich mit 30 Tagen anzunehmen“).
§ 29 Abs 5 (30 Jahre) und § 29a Abs 4 (drei Jahre) sind Rechenregeln, nicht bloß „Pflichten“. § 25 Abs 4 fehlt auch unter „Nicht
modelliert“ im Modul. (§§ 51, 52 als „kein Effekt“ stimmen.) Vorschlag: § 25 Abs 4, § 29 Abs 5 und § 29a Abs 4 dort nennen.
Die Zeile „Abs 8 bis 13 in `wegzug`“ ist falsch: Abs 10 und 12 fehlen.

## Klasse 4: kleinere Unschärfen

11. `Leistungen.lean`: Titel nennt „Kürzung“ (nicht modelliert); „§ 5 Abs 4 Satz 2“ gibt es nicht (Abs 4 hat einen Satz); der Befund
    „Ausländische Personen brauchen fünf Jahre“ übergeht die Asylberechtigten.
12. Verweise auf `state/topics/…` in `Leistungen.lean` zeigen auf Dateien außerhalb des Repositoriums. Streichen.
13. „Rechtsprechung“: „elf … und drei“ sind nur die abgerufenen neuesten Rechtssätze bzw. Texte, nicht alle Treffer. Die wiederholte
    Abfrage (`judikatur "ChancengleichheitsG Krnt 2010" --gericht Lvwg`, 4 Treffer) nennt auch KLVwG-2099/7/2017 und KLVwG-2100/6/2017
    (7. 2. 2018). Vorschlag: „Stichprobe der neuesten Treffer“.
14. Keine `-- Modultabelle:`-Zeile in den neuen Modulen.
15. Fehlende Beispiele: Ausgang `.weiter`; Grenztage `ab = plusMonate tag 6` und Vortag; `alleinerziehendZuschlag` für 1, 2, 4;
    `alleinstehend`, `haushaltMinderjaehrig`, `behinderungszuschlag`; § 8 am 31. 12. 2024 (`none`).
16. `anteil` gibt für übliche Richtsatzbeträge bei 21 und 18 vH fast immer `none` (z. B. 1 308,39 €). Ehrlich, aber im Befund sollte
    stehen, dass die Zuschläge dann nicht berechnet werden; in Docstrings „Netto-Richtsatz“ sagen.
17. `personVoraussetzung` hat keinen Stichtag, obwohl § 5 nur ab 1. 5. 2023 geprüft ist.
18. `mindestbetrag_unter_fuenf_euro`, `wegzug_ohne_gegenseitigkeit` und `personVoraussetzung_nein_ohne_hauptwohnsitz` entfalten nur
    die Definition; im Docstring so ausweisen.

## Ohne Befund

`mindestbetrag` (499/500 Cent, 28./29. 11. 2024), die Prozentsätze in § 8 Abs 2 lit a, c, d, e, `anteil_exakt`, die erste Frage, das
Ergebnis `offen` bei Nachsicht (§ 5 Abs 6).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Abs 11: `bisTag` Monatsende, wenn das andere Land erst nach Monatsende leistet, sonst offen; Kopf, Befund, Beispiele neu |
| 2 | Vorarlberg-Bezüge gestrichen; Regel nach `KtnChancG/Verlegung.lean` verschoben |
| 3 | Sperre auch nach dem Tag der Verlegung; Beispiele mit Fassungsbeginn 1. 5. 2023 |
| 4 | Frage neu gefasst (Bedingungen genannt, „nur bis“) |
| 5 | Befundtext neu |
| 6 | Letzter Tag nach § 902 Abs 2 ABGB (gleiche Zahl), Gegenlesart im Kopf |
| 7 | Bei offener Gegenseitigkeit `keine`, wenn auch die Sonderregeln nichts gäben |
| 8 | Ohne Aufenthalt `nein` |
| 9, 11, 12 | Vermutung zum Tippfehler, „Kürzung“ im Titel, Verweis „Abs 4 Satz 2“, Arbeitsordner-Pfade gestrichen; Befund zu Fremden berichtigt |
| 10 | § 25 Abs 4, § 29 Abs 5, § 29a Abs 4 unter „Nicht modelliert“; Prüfblatt angepasst |
| 13 | Als Stichprobe bezeichnet, weitere Entscheidungen genannt |
| 14, 15 | `-- Modultabelle:` und Beispiele ergänzt |
| 16 | Hinweis zu den Netto-Richtsätzen |
| 17 | `personVoraussetzung` mit Stichtag (Fassung seit 1. 5. 2023) |
| 18 | Entfaltende Sätze als solche gekennzeichnet |

## Nachtrag: Entscheidungen im Text nachgelesen

Ein weiterer Agent hat die in den Modulen genannten Entscheidungen (K-ChG, Wiener Baulärm, Wegfreiheit, TWFG, K-FLG) in den
Entscheidungstexten nachgelesen; nur VwGH 86/06/0009 war dort nicht abrufbar. Keine spätere Entscheidung gegen das Modell
gefunden. Geändert: die Rechtsprechung zu K-ChG (Ra 2024/10/0151 richtig beschrieben, Ra 2024/10/0148 und 0062 ergänzt, Hinweis
auf das Fürsorgeabkommen und die Rundung der Gerichte), Ro 2020/06/0008 bei der Wegfreiheit, und die Lesart zu § 116 Abs 2 K-FLG
auf den entschiedenen Fall beschränkt (unklare Eingabe innerhalb der Frist).
