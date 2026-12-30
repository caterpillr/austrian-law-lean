# Review: Wärme- und Kälteleitungsausbaugesetz (WKLAG, Fragen/WaermeKaelteleitung), 30. 12. 2026

Grundlage: RIS-Texte §§ 2, 4, 5, 6, 7, 8, 10, 13, 15 (Zwischenspeicher), §§ 9 und 12 neu abgerufen, § 8 zusätzlich in der Fassung
vom 1. 6. 2020 (`NOR40164170`: Abs 2 wortgleich). Abfrage „Wärme- und Kälteleitungsausbaugesetz“ (VwGH, Rechtssätze) wiederholt:
0 Treffer. Ergebnisse zu Fund 1 und 3 mit `#eval` nachgerechnet. Klassen: 1 = falsches Rechtsergebnis, 2 = zu sicher oder
fehlende Bedingung, 3 = Lücke in Prüfung oder Test, 4 = Prosa. Keine Rechtsauskunft.

## Klasse 1

**1. `WKLAG/Foerderhoehe.hoechstgrenzenW` (und `hoechstgrenzenAm`): Im Sanierungsgebiet schließt die Mehrkostengrenze mit
`nein` aus.**
§ 6 Abs 2 Z 1 Satz 2: Im Sanierungsgebiet „beträgt die Förderung jedenfalls 35 vH“, bei Beitrag zur Luftreinhaltung 50 vH „der
gesamten Investitionskosten“. Satz 3 (ebenso Z 5 Satz 2 für Fernkälte): Alternativen „haben … außer Betracht zu bleiben“; auch
§ 6 Abs 4 Satz 2 zieht vorhandene Alternativinvestitionen dort nicht ab. Das Modell verlangt trotzdem in jedem Zweig
`hoechstens50Mehrkosten`.
Gegenbeispiel mit den Zahlen der Frage: `hoechstgrenzenW true 3500000 10000000 4000000 1000 false = .nein` (35 vH der
Gesamtkosten, die das Gesetz „jedenfalls“ zuspricht). Ebenso `… true 5000000 10000000 4000000 …` = `.nein` (50 vH).
`frage_foerderhoehe` antwortet „Nein“, ohne „außerhalb eines Sanierungsgebiets“ zu sagen.
**Fix:** Bei `sanierung` die Mehrkostengrenze nicht anwenden: bis 35 vH der Gesamtkosten (mit Leistungsgrenze) `.ja` oder,
wenn man den Widerspruch zu § 5 Abs 2 zweiter Teil offen führen will, `.offen`, nie `.nein`; über 35 bis 50 vH `.offen`; über
50 vH der Gesamtkosten `.nein` (heute ergibt 90 vH bei unmöglicher Eingabe Mehrkosten > Gesamtkosten `.offen`). Der Schalter
gehört nur zu Z 1 (Ausbauprojekte), nicht zu Infrastruktur; Docstring so fassen. In Frage und Antwort „außerhalb eines
Sanierungsgebiets“ ergänzen.

## Klasse 2

**2. `WKLAG/Fristen.beginnRechtzeitig`, `abschlussInFrist`: Mit Spielraum 0 festes `false`/`nein` nach einem Wochenende.**
§ 8 Abs 2 sagt nichts zur Verschiebung; ob § 903 ABGB gilt, ist eine offene Lesart. `abschlussInFrist … ⟨2022,1,31⟩
⟨2026,2,2⟩ 0 = some .nein`, obwohl Ende B (31. 1. 2026) ein Samstag ist. Die Voreinstellung der Frage ist Spielraum 0; der
erste Review (Fund 3) ist damit nur als Eingabe erledigt, die das Ergebnis nicht schützt. Hausregel: Fristende über
`Grundlagen/Fristende.lean`, nicht `plusTage` mit eigener Eingabe; beide Enden rechnen, dazwischen offen.
**Fix:** `beginnRechtzeitig` auf `Option Wertung` (`offen` zwischen rechnerischem und verschobenem Ende), ebenso das Ende B.
Dazu Klasse 4 im Beispiel zum 30. 4. 2022: Der Kommentar sagt „Montag … mit einem Tag Spielraum“, gerechnet wird Dienstag,
2. 5. 2023, mit zwei Tagen (der Montag ist der 1. Mai).

**3. § 13 Abs 2 fehlt; `Voraussetzungen.kumulierungOk` kann „ok“ sagen, wo zurückzuzahlen ist.**
§ 13 Abs 2 Z 5: Rückzahlung samt Zinsen, wenn „für ein Fernwärmeausbauprojekt eine andere Förderung durch den Bund gewährt
wurde“ (ausgenommen Biomasse). `kumulierungOk … false andere bund grenze = some true` behandelt jede andere Förderung nur als
Frage der Summe. Z 2: Rückzahlung auch bei verschuldet nicht rechtzeitiger Durchführung; `Fristen` kennt als Folge nur den
Ausschluss. Abs 1: Anspruch erst mit Fördervertrag. PRUEFBLATT führt § 13 als „no effect“; das ist falsch. „Nicht modelliert“
begründet mit dem veränderlichen Zinssatz, die Rückzahlungsgründe hängen aber nicht daran.
**Fix:** Z 5 als Eingabe (`andereBundesfoerderung`, `biomasse`) modellieren oder mindestens in Befund und Docstring von
`kumulierungOk` nennen; Z 2 und Abs 1 unter „Nicht modelliert“ richtig führen; PRUEFBLATT berichtigen (auch § 12 Abs 3,
Anzeigepflicht, Gegenstück zu § 13 Abs 2 Z 3; § 9 ist zu Recht „no effect“).

**4. § 2 Abs 2 fehlt, obwohl der Kopf „bleiben Eingabe“ sagt.**
Ausgenommen sind innerbetriebliche Abwärmenutzungen und nach dem Umweltförderungsgesetz geförderte Projekte. Keine Funktion
hat dafür eine Eingabe; `beginnFoerderfaehig` heißt „förderfähig“, prüft aber nur § 2 Abs 1.
**Fix:** Zwei Pflicht-Eingaben (eigene Funktion `anwendbar`), oder umbenennen (`beginnNachStichtag`) und den Satz „bleiben
Eingabe“ streichen.

## Klasse 3

**5. Sanierungszweig ungeprüft.** Kein Beispiel verletzt im Sanierungsgebiet die Leistungsgrenze: Wer
`(fernkaelte || leistungsGrenze …)` im `.offen`-Zweig streicht, bricht nichts. `hoechstgrenzen_monoton` gilt nur für
`eingehalten`. `Voraussetzungen` und `Fristen` haben keinen Satz, nur Beispiele. **Fix:** Grenzbeispiele Sanierung (Leistung,
Fernkälte, 50 vH) und je Modul ein Satz (etwa: Spielraum und früheres Ende machen das Ergebnis nie schlechter).

**6. Übersichtszeilen (`UEBERSICHT.md`).** Die Betragszeile nennt `hoechstgrenzen_monoton`; der Satz gilt für beliebige
Grenzen und bindet weder 35/50 vH noch 200 000 Euro. Die Zeile verschweigt Sanierungsgebiet (50 vH der Gesamtkosten),
Fernkälte-Ausnahme und § 15 Abs 4 (keine Mittel für Ansuchen nach dem 31. 12. 2020), ebenso die Fristenzeile. **Fix:** Beide
Zeilen weglassen (für neue Ansuchen ohne Alltagswert) oder mit § 15 Abs 4 und an Zahlen bindenden Sätzen.

## Klasse 4

**7. Widersprüche zum Schalter `sanierung`.** Befund „Beide Prozentgrenzen gelten immer“ und Annahme (3) „Sanierungsgebiete
sind nicht als eigener Fall modelliert“ (`Foerderhoehe.lean`) widersprechen `hoechstgrenzenW`. Der `befund` in
`uebergabe.json` sagt beides ebenfalls („gelten immer“, „Sanierungsgebiete … nicht modelliert“) und ist, falls übernommen,
auch in `site/befunde.md` zu ändern. **Fix:** nach Fund 1 neu fassen.

## Ohne Befund

35 und 50 vH (einschließlich), 20 000 Cent je kW, 24 Mio. je Land, § 2 Abs 1 („nach“), § 4 Abs 3 („mehr als“), § 15 Abs 3
(28. 7. 2022), § 15 Abs 4 (31. 12. 2020), zwölf Monate nach Zusage samt Klemmregel, zwei Lesarten des Abschlusses.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Sanierungsgebiet schließt über Mehrkosten aus | Behoben: `hoechstgrenzenW` wendet die Mehrkostengrenze dort nicht als Ausschluss an (bis 35 vH `ja` bzw. bei verletzter Mehrkostengrenze `offen`, weil § 5 Abs 2 daneben steht; bis 50 vH `offen`; darüber `nein`). Schalter nur für § 6 Abs 2 Z 1; Frage nennt „außerhalb eines Sanierungsgebiets“. |
| 2 Fristen ohne Verschiebung | Behoben: `beginnRechtzeitig` gibt eine `Wertung`; rechnerisches und verschobenes Ende (`wklagEnde` über `Grundlagen/Fristende`), dazwischen `offen`, ebenso Ende der Lesart B; Eingabe des Spielraums entfallen; Beispiel zum 30. 4. 2023 berichtigt. |
| 3 § 13 Abs 2 fehlt | Behoben: Z 5 als `wklagRueckzahlungBundesfoerderung`, Hinweis bei `kumulierungOk`; Abs 1, Z 1 bis 4 und § 12 Abs 3 richtig unter „Nicht modelliert“; Prüfblatt berichtigt; Stand-Eintrag § 13. |
| 4 § 2 Abs 2 fehlt | Behoben: `anwendbar` mit zwei Pflicht-Eingaben; `beginnFoerderfaehig` bleibt die Prüfung des Abs 1. |
| 5 Sanierung und Sätze ungeprüft | Behoben: Grenzbeispiele (Leistung, Fernkälte, 50 vH) und je Modul ein Satz. |
| 6 Übersichtszeilen | Gestrichen (§ 15 Abs 4). |
| 7 Widersprüche zum Schalter | Behoben in Kopf, Annahmen und Befund. |
