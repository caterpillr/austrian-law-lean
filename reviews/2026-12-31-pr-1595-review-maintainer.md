# Review PR #1595 (31. 12. 2026)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut und nichts geändert.

**Funde:** K1: 1 · K2: 2 · K3: 5 · K4: 7

**Vor dem Merge beheben:** K1-1, K2-1, K2-2, K3-1, K3-2. Die übrigen sind klein und gehen am besten gleich mit.

## K1: falsches Rechtsergebnis

**K1-1. Die Stmk. Pflanzenschutzgeräte-Überprüfungsverordnung fehlt.**
`StmkPSMG/Geraete.lean` (`nachFristen`, `naechsteFrist`), `Fragen/PflanzenschutzSteiermark.lean` (`frage_stmk_geraet_drei_jahre`), `site/beitraege/fristen/StmkPSMG.md` (Zeile 2).
Die Verordnung wurde nicht gelesen. § 5 Abs 2 PSMG verweist auf sie, und § 20 Abs 1 Z 13 straft nur, soweit sie „nichts anderes bestimmt“.

- § 3 Abs 2 (`LST40028600`): „Werden die weiteren regelmäßigen Überprüfungen innerhalb von vier Monaten vor deren Fälligkeit durchgeführt, dann ist der nächste Überprüfungstermin auch ab dem ursprünglichen Überprüfungstermin zu berechnen.“
- § 2 Abs 3 (`LST40028599`): ausgenommen sind unter anderem „handbetätigte Rückenspritzgeräte“ und „motorbetriebene Rückenspritzgeräte oder motorbetriebene Rückensprühgeräte“.
- § 2 Abs 1: erfasst sind nur Geräte, die „beruflich eingesetzt werden“.

Folge: War am 30. 4. 2024 die Prüfung fällig und wurde am 30. 12. 2023 geprüft, reicht sie bis 30. 4. 2027. Modell und Frage sagen am 31. 12. 2026 „Nein“. Für eine Rückenspritze sagen sie ebenfalls „Nein“, obwohl keine Prüfpflicht besteht. Die Frage nennt als einzigen Vorbehalt eine Ausnahme des Geräts.

Vorschlag: Verordnung samt `stand/` aufnehmen. Fälligkeit (nicht nur Prüftag) als Eingabe führen oder die Viermonatsregel rechnen, die Gerätearten als Ausnahme führen. § 3 Abs 2 sagt „bis zum Ende des Jahres 2019“, das gehört in die Lesart zu „bis 2020“. In Frage und Fristenzeile Rückenspritzen und die Viermonatsregel nennen.

## K2: unehrlicher Typ oder Umkehrschluss

**K2-1. Vornahme trotz Untersagung.** `StrassentunnelSG/Aenderungen.lean`, `vornahmeErlaubt`: `a.gefahrImVerzug.oder ohneGefahr`.
Bei Gefahr im Verzug kommt `ja`, auch wenn die Behörde vor dem Stichtag schon untersagt oder ein Verfahren eingeleitet hat (Anzeige 4. 3. 2026, Untersagung 20. 3., Stichtag 1. 4.).
§ 10 Abs 4 Satz 1: „dürfen nach Einlangen der Anzeige bei der Behörde vorgenommen werden, wenn dies aus Gründen der Gefahr im Verzug erforderlich ist“; ebenso § 7a Abs 5. Zum Verhältnis zu einer späteren Untersagung schweigt der Satz. Vorschlag: ab der Untersagung oder Einleitung `offen`.

**K2-2. Anderes Ende der Aufbrauchsfrist ohne Abverkaufsfrist.** `StmkPSMG/Aufbrauchsfrist.lean`, `registerErfuellt`.
Mit `registriert = false`, `abverkaufsEnde = none`, `abweichung = .bis d` und t ≤ d liefert `imAufbrauch` `ja`, `keinHindernis` aber `nein`, weil nur die Eintragung zählt. `lagern` sagt für denselben Fall „kein Verbot“.
§ 3 Abs 3: „Es dürfen – unter Berücksichtigung der Aufbrauchsfrist – nur solche Pflanzenschutzmittel verwendet werden, die … eingetragen sind.“ Vorschlag: bei `.bis d` wie in der Aufbrauchsfrist rechnen oder `offen`, mit Beispiel.

## K3: fehlende Prüfung

**K3-1. Bgld § 26 Abs 1 Z 15: Verweis ins Leere, im Modul nicht erwähnt.** `BgldBauprodG/Strafen.lean`.
„entgegen den Bestimmungen des § 16 Abs. 5 nicht zur Einsicht bereithält“. § 16 (`LBG40018279`) hat nur zwei Absätze. Die Pflicht steht in § 16d Abs 5 (`LBG40026958`); NÖ und Stmk verweisen auf den entsprechenden § 13c Abs 5. Das Modell gibt für Z 15 ohne Vorbehalt den Rahmen aus; bisher steht der Fund nur im PR-Text.
Vorschlag: Lesart im Kopf, Seite in `site/fehler/` (siehe unten). `WrPSMG.Strafen` führt einen solchen Verweis als `offen`.

**K3-2. `stellen.py --streng` über die PR-Dateien: 12 Sätze ohne Zuordnung.**
§ 3 Abs 5 Satz 1, 3, 4; § 4 Abs 5 Satz 1 und Z 1, 2, 3, 5; § 4 Abs 10 Satz 1 und 3; § 7a Abs 6 Satz 2 (alle StSG). Der zwölfte ist eine RIS-Anmerkung bei § 6 Abs 13 PSMG und unerheblich. Die Gründe stehen teils nur als Prosa unter „Nicht modelliert“. Vorschlag: `@nicht-modelliert` je Schlüssel. Ohne `--streng` meldet das Werkzeug 0 Fehler.

**K3-3. Aufzeichnungen vor dem 10. 6. 2026 bleiben `offen`.** `StmkPSMG/Aufzeichnungen.lean`, `aufgezeichnetRechtzeitig`, `aufzubewahren`.
Der Kopf sagt selbst, die früheren Fassungen ab 31. 12. 2014 nannten schon zwei Tage und drei Jahre. „Bekanntes rechnen“: Gerade die Aufzeichnungen von 2024 bis Juni 2026 sind noch aufzubewahren. (Die alten Fassungen habe ich nicht nachgelesen.)

**K3-4. Unmögliche Eingaben werden bejaht.**
`Video.loeschstand` mit `⟨0, 10. 3. 2026, 1. 1. 2030⟩` gibt `darfBleiben` (Stunden widersprechen den Daten). `Manager.meldeberichtRechtzeitig` mit Zuleitung vor dem Ereignis gibt `ja`. `inspektionsabstand` und die Übungsabstände mit `naechste` vor `letzte` geben `ja`.

**K3-5. Übersichtsseiten: fehlende Zeilen.**
1. Ausbildungsbescheinigung verlängern: vor Ablauf, frühestens zwei Jahre davor, Fortbildung aus der Gültigkeit (§ 6 Abs 9). Das ist die wichtigste.
2. Aufbrauchsfrist: ein Jahr nach Ablauf der Abverkaufsfrist, danach auch nicht lagern (§ 3 Abs 5 und 6).
3. Aufbewahren: Spritzaufzeichnungen drei Jahre (§ 3 Abs 8).
4. Papieraufzeichnungen 2027 bis 2029 bis 30. Jänner umwandeln (§ 22b Abs 2).

`vorpruefung.py` nennt außerdem `meldeberichtRechtzeitig` und `bundesbeitragHoechstensCent`; beide betreffen keine Privatpersonen, eine Begründung im Bericht genügt.

## K4: Text

1. `Fragen/StrassentunnelPflichten.lean`: Bei `frage_video_vier_jahre`, `frage_medien`, `frage_meldebericht`, `frage_strassentunnelpflichten_umbau` und `_acht_wochen` fehlt „mehr als 500 m, Bundesstraße“. Die Fragen 2 und 4 bis 9 haben keine Sie-Form. Damit ist Fund 4 der mitgelieferten Prüfung nur zum Teil erledigt.
2. `frage_bgld_ohne_ce`: „Mindestens 2 500“ gilt nicht bei außerordentlicher Milderung (§ 20 VStG; hier nicht nachgelesen). Vorschlag: „Der Strafrahmen ist …“ mit Hinweis auf die Milderung.
3. `frage_stmk_vor_2023`: „angeboten“ ist nicht der Tatbestand. Z 1 sagt „auf dem Markt bereitstellt“.
4. `frage_stmk_verlaengerung_zu_spaet`: nächsten Schritt nennen (neuer Antrag auf Ausstellung).
5. `Aufzeichnungen.lean:38`, `Geraete.lean:30`: Titel in „…“, das ist dem Normwortlaut vorbehalten (`zitate.py --offline`).
6. `Bundesmittel.lean`: `none` bei ungeraden Cent, auch wenn die Eigenmittel unter der Hälfte liegen und allein entscheiden; ebenso `nahverkehrHoechstensCent`, wo die Obergrenze abgerundet eindeutig wäre.
7. `reviews/2026-12-30-bauprodukte-1-rest.md`, Erledigung 1: beschreibt für Ziffer 26a `nein` → `ja`; im Code steht `offen`.

## Mutmaßliche Verweisfehler

Keiner der drei hat bisher eine Seite in `site/fehler/`. Vorgehen: Issue, Fassungsgeschichte, RIS-Text gegen das kundgemachte Blatt halten, dann die Seite. Die Blätter habe ich nicht verglichen.

| Stelle | Am Wortlaut | Stand |
|---|---|---|
| Bgld § 26 Abs 1 Z 15, „§ 16 Abs. 5“ | Ziel fehlt; gemeint offenbar § 16d Abs 5 | bestätigt (heutige Fassung) |
| Stmk PSMG § 22b Abs 1 und 2, „nach § 8“ | § 8 (`LST40000815`) ist „Sensibilisierung und Informationspflicht“; das Format steht in § 3 Abs 8 | bestätigt |
| StSG § 8 Abs 1, „Wiedereröffnung (§ 10 Abs. 2)“ | § 10 Abs 2 ist heute die Anzeige; in der früheren Fassung (`NOR40077261`) standen die Verfahren nach §§ 7 und 8 in Abs 2 | bestätigt, offenbar nicht nachgezogen |

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `verlaesslich`, `mehrfachBestraft` | § 6 Abs 7 | stimmt („mehr als einmal“, fünf Jahre; Grenztag offen) |
| `Nachweislage.erfuellt` | § 6 Abs 2, § 22 Abs 3, 5 | stimmt |
| `Erstantrag.stattgeben`, `ausstellung` | § 6 Abs 1, 8 | stimmt; Fortbildung nur bei „mehr als drei Jahre“ |
| `regulaererAblauf`, `neuerAblauf` | § 6 Abs 8, 9 | stimmt; 29. 2. wird zum 28. 2. |
| `Verlaengerung.fenster`, `ergebnis` | § 6 Abs 9 | stimmt; auch Ablauf 29. 2. |
| `entziehung` | § 6 Abs 13 | stimmt |
| `innerhalb`, `lagern` | § 3 Abs 5, 6 | stimmt |
| `keinHindernis` | § 3 Abs 3, 4 | K2-2 |
| `aufgezeichnetRechtzeitig`, `umwandlungsfrist`, `aufzubewahren` | § 3 Abs 8, § 22b | stimmt für den gerechneten Zeitraum; K3-3 |
| `ordnungsgemaess`, `naechsteFrist` | § 5 Abs 1, 2 | Gesetz stimmt, Verordnung fehlt (K1-1) |
| Bgld `rahmenZ`, `verfallFaehig`, `zufluss`, `dauerdelikt` | § 26 | Ziffern und Beträge stimmen; K3-1 |
| NÖ `rahmenZ`, `zufluss`, `verfall`, `ergebnis` | § 24 | stimmt; 26a richtig offen |
| Stmk `rahmenZ`, `zufluss`, `verfallFaehig`, `dauerdelikt` | § 23 | stimmt |
| `verfallMoeglichWertung`, Ersatzfreiheitsstrafe | die drei Verfalls- und Abs-3-Sätze | zu Recht gemeinsam; „kann“ bleibt Befugnis |
| `meldeberichtRechtzeitig`, `untersuchungsberichtNoetig`, `weiterleitungRechtzeitig` | § 4 Abs 7, 8 | stimmt; K3-4 |
| `inspektionsabstand`, Übungen, `kampagnenabstand` | § 3 Abs 5, § 6 Abs 1, § 4 Abs 10 | stimmt |
| `berichtszeitraum`, `berichtsabgabe`, `konformitaetRechtzeitig` | § 3 Abs 8, § 9 Abs 5 | stimmt |
| `loeschstand`, `erkennbarkeitZulaessig`, `medienuebermittlung` | § 4 Abs 5 Z 4, 6, 7, 8 | stimmt (72 Stunden, drei Jahre; „kurze“ als nicht modelliert genannt) |
| `weg` | § 7a Abs 1, 3, 6, 7; § 10 Abs 1, 2, 5 | stimmt; gemischter Fall richtig offen |
| `vornahmeErlaubt` | § 7a Abs 5, § 10 Abs 4 | K2-1 |
| `bundesbeitragHoechstensCent`, `nahverkehrHoechstensCent` | § 26 Abs 3, 4 | stimmt: der Bund stellt bei, „maximal“, Eigenmittel und Zweckbindung; kein Anspruch |
| `berichtstermin` | § 30b Abs 2 | stimmt; Länder an den Bundesminister |

## Weitere Schwerpunkte

- **Tatzeit und Günstigkeit:** Vor Beginn der gelesenen Fassung `nichtGeregelt`; § 1 Abs 2 VStG ist offen als nicht gerechnet genannt. Versuch ist als nicht modelliert genannt. Subsidiarität richtig (NÖ eigener Eingang, sonst § 22 Abs 1 VStG).
- **21 Fragen:** zu viele. Nützlich sind die sechs steirischen (Frage 1 erst nach K1-1) sowie Speicherdauer und Kennzeichen im Tunnel. Für Alltagsleser ohne Nutzen: Meldebericht, Großübung, Umbau, acht Wochen, die zwei zum ÖPNRV-G. Doppelt: „ohne CE“ Bgld und NÖ, die zwei zur Speicherdauer.
- **Fristenzeilen:** Zeile 1 stimmt (zwei Tage ab Verwendung, § 20 Abs 1 Z 8); Zeile 2 siehe K1-1. Die Prüfdatei nennt beide Beginne passend.
- **Fassungen ab 2027:** Abfrage zum 1. 7. 2027 für StSG § 4, ÖPNRV-G § 26, PSMG § 3 und die drei Strafparagraphen: dieselben Dokumente wie heute.
- **Rechtsprechung:** VwGH 96/05/0107 geprüft (Geschäftszahl, Datum, Wortlaut).
- **Stichprobe „behoben“:** Ausnahmen nur beim Anzeigeweg, verspätete Untersagung, Reihenfolge in NÖ `ergebnis`, § 22b für ganz 2026: im Code. Teilweise: Geltungsbereich in den Fragen (K4-1). Beschreibung veraltet: 26a (K4-7).
- **Werkzeuge:** `stellen.py` 0 Fehler; `hinweise.py` 0 Fehler, 2 Namenshinweise (inhaltlich richtig); `kernlogik.py` 0 harte Verstöße; doppelte Sätze keine; `stand/` nur Zugänge.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation. Kundgemachte Gesetzblätter; frühere Fassungen (außer StSG § 10); Anlagen der Geräteverordnung; die Trefferzahlen der Rechtsprechungsabfragen; VfGH 22 V 263/2024; `verify/`-Prüfdateien über die Fristen-JSON hinaus; StSG §§ 1, 2 und 14 (im PR nur Kopftexte geändert).
