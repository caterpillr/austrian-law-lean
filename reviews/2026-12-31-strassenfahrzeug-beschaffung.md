# Review: Straßenfahrzeug-Beschaffungsgesetz (StrFzBG), 31. 12. 2026

Geprüft: `AustrianLawLean/StrFzBG/Mindestanteile.lean` (MA), `StrFzBG/Bussgeld.lean` (BG), `Fragen/StrFzBG.lean` (FR) gegen den Gesetzestext (GesNr 20011618), ohne RIS- oder Webabfragen und ohne Build.
Klassen: 1 falsches Ergebnis oder falsche Aussage, 2 irreführend oder fehlende Ausnahme, 3 Stil.

## Funde

| Nr | Datei, Deklaration | Kl | Gesetz | Modul | Vorschlag |
|---|---|---|---|---|---|
| 1 | BG `Verfahren.lage`, `technischAusgeschlossen` | 1 | § 9 Abs 4 Schlussteil: „den betreffenden Mindestanteil“ nicht erreicht, dann „insoweit keine Geldbuße“ | `.ja` ergibt `.keineBusse` für das ganze Verfahren, auch wenn daneben etwa der Anteil leichter Fahrzeuge aus anderem Grund verfehlt ist | Ausschluss je Anteil und Umfang (z. B. ausgenommene Fahrzeuge von `fehlend` abziehen) oder ausdrücklich „alle Unterschreitungen zur Gänze“ als Eingabe, sonst `.offen` |
| 2 | BG `hoechstgrenze_mono` (Docstring) | 1 | § 9 Abs 4: Wert je fehlendem Fahrzeug | „Mehr fehlende Fahrzeuge erhöhen die Höchstgrenze nie“, das Gegenteil des Satzes | „… senken die Höchstgrenze nie“ |
| 3 | MA `## Nicht modelliert`, `giltFuer` | 1 | § 12 Abs 4: „Dieses Bundesgesetz gilt nicht für Aufträge“ aus Rahmenvereinbarungen oder dynamischen Systemen mit Verfahren vor Ablauf des 2. 8. 2021 | „keine Rechtsfolge“; `giltFuer` sagt für einen späteren Abruf `true` | Als Ausnahme modellieren (Eingabe) oder als nicht modellierte Geltungsausnahme benennen, `@nicht-modelliert p12/abs4` |
| 4 | BG `## Befunde`, dritter Punkt | 1 | § 9 Abs 5; § 33 Abs 2 AVG (Lesart) | „der Tag danach ist das Ende nur, wenn das AVG gilt“: der Tag danach ist der 1. 1. 2029 (Feiertag), das AVG-Ende ist der 2. 1. Auch „endet am Sonntag“ steht ohne Vorbehalt | „endet rechnerisch am 31. 12. 2028; gilt das AVG, erst am 2. 1. 2029“ |
| 5 | BG `lage`, `Verfahren.ende`, `entscheidung` | 1 | § 9 Abs 1 und 5: Nichterreichen „in einem Bezugszeitraum“, Frist „nach Ende des Bezugszeitraumes“ | Entscheidung vor Ende (etwa 2022 beim ersten Zeitraum) ergibt `.busse`; `ende` darf dem `zeitraum` widersprechen (`.zweiter` mit 31. 12. 2025) | `ende` aus dem Zeitraum ableiten oder prüfen; Entscheidung bis zum Ende als `.unmoeglich` bzw. eigener Ausgang |
| 6 | BG `lage`, Zweig `nichtBerechenbar` | 2 | § 5 Abs 1: verpflichtet ist, wer im Zeitraum Fahrzeuge beschafft bzw. einsetzt | Ohne jedes Fahrzeug `.offen`, obwohl keine Pflicht besteht; auch nach Fristablauf `.offen` | `.keinVerstoss` (oder „keine Pflicht“) |
| 7 | MA `## Befunde`; BG `## Befunde` und Modultabelle | 2 | (Verweise) | `anteil_monoton` und `hoechstgrenze_beispiel` gibt es nicht; die Sätze heißen `strfzbg_…` | Namen berichtigen, Modultabelle neu erzeugen |
| 8 | BG `erfassungsgemeinschaftErreicht`; FR `frage_erfassungsgemeinschaft` | 2 | § 9 Abs 2: nur „wegen eines nicht erreichten Mindestanteiles“; § 5 Abs 2: Vereinbarung „spätestens vor Ende“ des Zeitraumes | Ein Bool für alle Anteile; bei teilweiser Deckung bleibt nur `false` mit voller Höchstgrenze. Antwort „Nein“ (keine Geldbuße) ohne „wegen dieses Anteils“; Frist der Vereinbarung fehlt | Je Anteil führen; in Frage und Docstring „wegen dieses Anteils“ und die Frist nennen |
| 9 | FR `frage_busse_emissionsfrei` | 2 | § 6 Abs 1: Zurechnung nach Zuschlagserteilung; § 4 Z 2: von M3 nur Fahrzeuge nach Art. 9 Abs 6 VO (EU) 2019/2144 erfasst | „im Jahr 2027 … eingesetzt“ entscheidet den Zeitraum nicht; Busse der Klasse M3 ohne die Ausnahme | „Zuschlag 2027“ und „von § 4 Z 2 nicht ausgenommene Busse“ |
| 10 | MA `zeitraumFuer`, Kopf | 2 | § 6 Abs 2: bei § 3 Z 2 und 3 zählt der Erhalt der Meldung, nur bei Z 5 der Abschluss; Abs 1 Satz 2 betrifft nur den Zuschlag zum Abschluss der Rahmenvereinbarung | Docstring nennt nur den Abschluss; `@key p6/abs2`, aber „nicht gesondert gerechnet“; „Rahmenvereinbarungen zählen nicht (…, Eingabe)“, eine solche Eingabe fehlt | Meldung nennen, Widerspruch auflösen, Satz 2 genau wiedergeben |
| 11 | MA `stichtagZurechnung`; BG `obergrenzeFuer` | 2 | § 12 Abs 6 nennt von der Novelle nur § 6 Abs 1 und § 8 Z 2 (nicht § 6 Abs 2, § 8 Z 1) | „§ 6 Abs 1 und 2 nach der Fassung ab diesem Tag“; der Unterschied wird nicht erwähnt | Sagen, dass `none` für Abs 2 und Z 1 nur Vorsicht ist (alte Fassung nicht gelesen) |
| 12 | BG `Fehlend`, `hoechstgrenze` | 2 | § 9 Abs 4: je „nicht saubere“ Fahrzeug; Z 3 und Z 4; § 5 Abs 3, 4: emissionsfreie Hälfte ist Teil des M3-Anteils | Offen, ob ein fehlender emissionsfreier Bus auch unter `m3` zählt (Doppelzählung) und ob ein sauberer, nicht emissionsfreier Bus ein „nicht sauberes“ Fahrzeug ist; keine Lesart genannt | Im Kopf als offene Lesart nennen, Zählregel der Eingabe festlegen |
| 13 | MA `berichtTermin` | 2 | § 7 Abs 1: „bis zum 10. Februar“; keine Regel zur Verschiebung | Liefert fest den 10. 2. (2036 ein Sonntag), obwohl der Docstring die Frage offen nennt (AGENTS.md: nicht still unverschoben) | `Ende` mit beiden Tagen oder Name und Docstring „rechnerischer Termin“ mit Beispiel zum Unterschied |
| 14 | BG Kopf, Zählweise | 2 | § 9 nennt eine Geldbuße, kein VStG; nur § 8 ist Verwaltungsübertretung | „Ob das AVG für die Verhängung nach dem VStG gilt“ setzt das VStG voraus | Anwendbares Verfahrensrecht und Fristnatur als offen bezeichnen |
| 15 | MA `giltFuer`, `zeitraumFuer` | 2 | § 12 Abs 2: bei § 3 Z 1 bis 3 zählt Bekanntmachung bzw. Einleitung, nicht der Zuschlag | Docstring mischt „Bekanntmachung, Einleitung oder Zuschlag“; `giltFuer` ist nirgends verbunden, ein Zuschlag 2022 nach Bekanntmachung im Juli 2021 wird dem ersten Zeitraum zugerechnet | Je Fallgruppe das Datum nennen; bei `zeitraumFuer` „nur wenn § 12 erfüllt“ |
| 16 | MA Kopf, Zitate | 3 | Die Prozentsätze stehen in § 5 Abs 3 und 4 jeweils in Satz 2 | als „Satz 1“ bezeichnet | „Satz 2“ |
| 17 | MA `lesart_je_kategorie` | 3 | § 5 Abs 1 | Der Satz beweist nur `.verfehlt`, nicht das Ergebnis der Zusammenrechnung | „beweist die Lesart je Kategorie; 10 von 20 wären 50 %“ |
| 18 | MA, BG Tags | 3 | § 12 Abs 2, 3; § 8 Z 1 | `giltFuer` ohne `@key`; Tags von § 6 an der Konstante statt an `zurechnungFuer`; `@key p8/z1`, obwohl nur der Strafrahmen abgebildet ist | Tags nachziehen |

## Geprüft und richtig

- Anteile: 38,5 / 10 / 45 (M3 emissionsfrei 22,5) und 38,5 / 15 / 65 (32,5); weitere Zeiträume wie § 5 Abs 4.
- Zeitraumgrenzen 2./3. 8. 2021, 31. 12. 2025, 1. 1. 2026, 31. 12. 2030, 1. 1. 2031; `giltFuer` „nach Ablauf des 2. August 2021“.
- Vergleich `p * gesamt ≤ 1000 * sauber` (Erreichen zählt); Grenze 385/384; `frage_busse_emissionsfrei` rechnerisch (7 von 20 nötig).
- Beträge des § 9 Abs 4 in Cent, 275 000 Euro in der Frage, „neunmal“; Strafrahmen 30 000 und 10 000 Euro.
- Dreijahresfrist: 31. 12. 2028 Sonntag, 1. 1. 2029 Montag (Feiertag), 2. 1. Dienstag; 1. und 2. 1. `.offen`, 3. 1. `.nein`; Verjährung vor offener Technikfrage.
- Alle Wortlaute in „…“ stehen so im Gesetzestext (automatisch verglichen, Auslassungen an „…“ getrennt).
- Die ungelesene Fassung von § 6 Abs 1 vor dem 28. 2. 2026 ist als offener Punkt ausgewiesen (kein Fund). Die Angaben zu Dokumentnummern, Inkrafttretensdaten und Rechtsprechungsabfrage wurden nicht geprüft.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben: Eingabe umbenannt in `technischFuerAlle`; gilt nur, wenn sie für alle unterschrittenen Anteile zur Gänze zutrifft (`Bussgeld.lean`, `Verfahren`). |
| 2 | Behoben: Docstring von `hoechstgrenze_mono` sagt jetzt „senken … nie“, passend zum Satz. |
| 3 | Behoben als Nicht-modelliert: § 12 Abs 4 (Rahmenvereinbarungen) im Kopf von `Mindestanteile.lean`; `giltFuer` prüft nur das Datum, nicht die Ausnahme. |
| 4 | Behoben: Befund nennt die Frist rechnerisch am 31. 12. 2028 und erst mit § 33 Abs 2 AVG am 2. 1. 2029. |
| 5 | Behoben: Entscheidung bis zum Ende des Bezugszeitraums gibt `offen` (`Verfahren.lage`). `ende` bleibt Eingabe, mit Hinweis im Docstring. |
| 6 | Behoben: keine Fahrzeuge heißt `keinVerstoss` (keine Pflicht nach § 5 Abs 1). |
| 7 | Behoben: Befunde und Modultabellen nennen die umbenannten Sätze (`strfzbg_…`). |
| 8 | Teilweise: Eingabe bleibt eine für das Verfahren, Docstring und Frage nennen „wegen dieses Anteils“ und die Frist der Vereinbarung (§ 5 Abs 2). Je Anteil führen bleibt offen (nicht als Befund, sondern als Eingabeform). |
| 9 | Behoben: Frage nennt Zuschlag 2027 und die fehlende Ausnahme nach § 4 Z 2. |
| 10 | Behoben: Docstring von `zeitraumFuer` nennt Meldung (§ 6 Abs 2) und Zuschlag/Rahmenvereinbarung wörtlich. |
| 11 | Teilweise: Stichtag gilt für § 6 insgesamt, weil die frühere Fassung nicht gelesen ist (offener Punkt im Kopf). |
| 12 | Behoben als Zählregel: fehlendes emissionsfreies M3 zählt nur in `m3Emissionsfrei` (Docstring `Fehlend`). |
| 13 | Behoben: Docstring nennt den rechnerischen Termin ohne Verschiebung; 2036 fällt auf einen Sonntag, dort „nicht geregelt“. |
| 14 | Behoben: Verfahrensrecht als offen bezeichnet (§ 24 VStG als Lesart). |
| 15 | Behoben: `giltFuer` nennt Abs 2 (Bekanntmachung/Einleitung) und Abs 3 (Zuschlag/Abschluss); `zeitraumFuer` prüft die Voraussetzung nicht. |
| 16 | Behoben: Zitate der Prozentsätze als Satz 2. |
| 17 | Behoben: Docstring sagt, dass der Satz nur die Lesart je Kategorie beweist. |
| 18 | Offen: Tags für § 12 nicht gesetzt, weil sonst § 12 als beansprucht gälte; die Abdeckung steht im Kopf. |
