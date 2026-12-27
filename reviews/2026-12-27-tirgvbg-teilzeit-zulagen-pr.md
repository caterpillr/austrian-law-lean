# Gegenprüfung G-VBG 2012 Tirol: Überstunden, Herabsetzung der Wochendienstzeit, Zuwendungen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Geprüft: `AustrianLawLean/TirGVBG/{Mehrleistung,Herabsetzung,Zuwendungen}.lean`, `AustrianLawLean/Fragen/TirGVBGTeilzeit.lean`.
Zuerst wurden Gesetzestext, Fragen und Grenztage gelesen und selbst beantwortet, dann das Modell verglichen.
Nichts gebaut und nichts vom RIS geholt; Beispiele sind von Hand aus den Definitionen gerechnet.
**Nicht nachprüfbar:** OGH 8 ObA 67/12d und RS0038209 liegen nicht im Zwischenspeicher. Die Zitate in »…« und der
»grundsätzlich«-Vorbehalt sind damit hier ungeprüft.

Pfade: `H` = `TirGVBG/Herabsetzung.lean`, `M` = `TirGVBG/Mehrleistung.lean`, `Z` = `TirGVBG/Zuwendungen.lean`.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund.

## Klasse 2 (Ergebnis oder Prosa widerspricht Text oder Code)

1. **`H` `beliebig` (Felder `bisherJahre`, `bruchteil`): falsches `ja` und falsches `nein` beim gewahrten Bruchteil.**
   § 31 Abs 3 erlaubt insgesamt fünf Jahre, § 34 Abs 3 wahrt den Bruchteil. `bisherJahre` zählt nur ganze Jahre, verbraucht können
   aber 42 Monate sein (Rest 18). Mit `bruchteil := 6` sonst wie `musterBeliebig`:
   * `bisherJahre := 3`, `monate := 24`: 36 + 24 = 60, Ergebnis `ja`; tatsächlich 42 + 24 = 66 Monate, also über fünf Jahre.
   * `bisherJahre := 4`, `monate := 18`: 48 + 18 = 66, Ergebnis `nein`; tatsächlich 42 + 18 = 60, also zulässig.

   Vorschlag: `bisherMonate : Nat` statt `bisherJahre`, Bedingung `b.bisherMonate + b.monate ≤ 60`, beide Fälle als Beispiele.
2. **`Z` `## Befunde` „Deckel bei 42 Monaten“: falsche Größe.** Dort steht „Ab 42 Monaten längerem Verbleib steigt die
   Treueabgeltung nicht mehr“. Gerechnet wird mit `monate` (spätere Inanspruchnahme), nicht mit `verbleib`:
   `treueProzent … 12 42 true = some 150`. Vorschlag: „ab 42 Monaten späterer Inanspruchnahme“.
3. **`Z` `## Lesarten`, „§ 99, bzw.“: widerspricht sich.** Erst „Gibt es eine Person der ersten Gruppe, gehen die Vollwaisen leer
   aus“, dann „ist offen, ob sie nebeneinander stehen“. `sterbegeld` gibt `.offen`. Vorschlag: den ersten Halbsatz streichen.

## Klasse 3 (zu weit, Fall fehlt)

4. **`H` `endetVorzeitig`, `spaetestensEnde`: § 155 fehlt.** Für vor 2026 begonnene Altersteilzeit gilt § 32a Abs 3 in der alten
   Fassung. Beide Funktionen haben kein Datum und wenden die neue an. Der Abschnitt „Geltungsbeginn“ nennt sie nicht unter den
   Funktionen ohne Datum und sagt zu § 155 „(`none`)“. Vorschlag: Beginn als Eingabe mit `none` vor 2026, oder im Docstring und
   Kopf ausdrücklich nennen.
5. **`Z` `dienstzeit`: Schema Gesundheit und Sozialbetreuung nicht ausgenommen.** § 137 Abs 1 schließt § 65 Abs 2 und 3 aus und
   zählt nur Zeiten zur Gemeinde. Die Funktion rechnet für jeden nach Abs 2 und 3; der Hinweis steht nur im Kopf („Eingabe
   `jahre`“). Vorschlag: im Docstring „nicht für § 115“.
6. **`Z` `jubilaeumsProzent`, `jubilaeumsAnspruch`: Ausscheiden mit 46 oder mehr Jahren.** § 65 Abs 1 sagt „nach einer Dienstzeit
   von mindestens 40 Jahren“; das Modell begrenzt auf unter 45 und gibt bei `jahre = 46`, `ausscheiden = true` `some 0` und damit
   `.nein`. Vertretbar, wenn die Zuwendung zum 45. Jubiläum schon fällig war, das steht aber nirgends. Vorschlag: als Annahme
   nennen oder `.offen`.
7. **`Z` `jubilaeumsAnspruch` (Docstring) und `## Befunde`: „grundsätzlich“ fehlt weiter.** Kopf und Frage haben es. Befund und
   Docstring sagen, die Zuwendung „gebührt“, wenn keine Unwürdigkeit vorliegt, und die Funktion gibt ein hartes `.ja`, obwohl
   der Vorbehalt nach dem Kopf andere Ausnahmen offen lässt. Vorschlag: Vorbehalt in beide Texte.
8. **`M` `faktor`, Pauschale in Dienststellenbereitschaft: ungenannte Lesart.** § 119 Abs 2 ändert nur § 29 Abs 8 erster Satz;
   der zweite Satz (Faktor um 0,5 bzw. 0,25 weniger) ist in Abs 1 nicht ausgeschlossen. Die 0,75 der Rufbereitschaft entsprechen
   1 minus 0,25; für die Dienststellenbereitschaft gäbe das 0,5, das Modell gibt 100. Dafür spricht, dass § 119 Abs 1 diese
   Zeiten schon 1:0,5 zählt. Vorschlag: unter „Lesarten“ nennen.

## Klasse 4 (kleinere Unschärfen)

9. **`H` `bildungsteilzeit`, § 32d Abs 6:** „nach dem Ablauf von vier Jahren ab dem Antritt“: Bei Antritt am 1. September 2026
   lässt das Modell den 1. September 2030 zu; nach der Fristenrechnung mit Ende am zahlengleichen Tag wäre es der 2. September.
   Die Lesart steht nicht im Docstring.
10. **Sätze, die nur Definitionen auswerten, stehen als Befund oder in der Modultabelle** (`sonntag_nie_freizeit`,
    `meldung_wochenende`, `abzugelten_grenze`, `tir_unter_30_nur_mit_kbg`, `atz_hoechstdauer_faellt`,
    `tir_jubilaeum_45_bei_ausscheiden`, `tir_jubilaeum_anspruch`), ohne so ausgewiesen zu sein. Die Befunde zur Wochenfrist
    (`M`) und zum Deckel (`Z`) sind allgemein formuliert, bewiesen sind nur einzelne Daten und Zahlen.
11. **`Fragen` `frage_tir_jubilaeum_40`:** Die Antwort sagt „ist offen“ zum Anspruch; der Satz belegt nur die Hundertsätze.
    Vorschlag: `jubilaeumsAnspruch … 40 true .nein = some .offen` ergänzen.

## Die ergänzten Regeln der zweiten Runde (Nachtrag des früheren Reviews)

`bereitschaftJedenfalls` (Eingabe `arzt`), `erstrecktBis`, `cent`, `aenderungVereinbar`, `ganzeStunden` in
`mehrdienstZulaessig`, § 32b Abs 7 bei `monatsanteil`, `einrechnung`, `antrittZulaessig` samt Ostergrenze,
`durchschnittsEntgelt` und `uebergenussRueckforderbar` wurden gegen den Wortlaut gelesen: kein Fund. Von den Erledigungen der
ersten Runde trägt Nr. 2 (Bruchteil) nicht (oben Fund 1), Nr. 10 ist unvollständig (Fund 7).

## Eigene Antworten und Grenztage

Alle elf Antworten (Ja/Nein) stimmen mit der eigenen Lesung überein. Wochenfrist § 29 (8. auf 9. März 2026), Mitteilung und
Freizeitausgleich, § 32 Beginn, Mindestdauer und achtes Lebensjahr, Höchstdauer § 32a je Beginnjahr, Teile nach § 32d,
September-Anteil und 42 Monate nach § 65a stimmen. Keine doppelten Satznamen mit diesen Modulen.

Als ohne Wirkung geführte Stellen nachgelesen: §§ 102 bis 114 (§ 104 Abs 4 und § 111 regeln Ferienzeiten und lassen § 29 Abs 3
sinngemäß gelten, ändern §§ 29, 31 bis 34 nicht), §§ 151 bis 154 (Abfertigung, Einreihung), § 121 (schließt §§ 38, 50, 65, 65a,
99 nicht aus). Bestätigt. § 99 alte Fassung und § 65 alte Fassungen (gleiche Hundertsätze, gleiche Regel ab 40 Jahren) stimmen
mit den Angaben im Kopf.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `Beliebig.bisherMonate` statt `bisherJahre`, Bedingung `bisherMonate + monate ≤ 60`; beide Gegenbeispiele in `beliebig_grenze`. |
| 2 | Behoben: Befund spricht von späterer Inanspruchnahme. |
| 3 | Behoben: erster Halbsatz gestrichen. |
| 4 | Behoben: `endetVorzeitig` und `spaetestensEnde` nehmen `beginn` und geben vor 2026 `none`; Grenztag im Beispiel. |
| 5 | Behoben: Docstring von `dienstzeit` nimmt das Schema nach § 115 aus. |
| 6 | Behoben: beim Ausscheiden mit mehr als 45 Jahren `none`. |
| 7 | Behoben: Befund mit »grundsätzlich«; Docstring nennt das `ja` als Lesart. Entscheidungstext 8 ObA 67/12d (RIS, 27. 12. 2026) nachgelesen: die zitierten Sätze samt „grundsätzlich“ und der Wortlaut von RS0038209 (dort wiedergegeben) stimmen. |
| 8 | Behoben: Lesart zu § 119 mit Gegenlesart im Kopf von `Mehrleistung`. |
| 9 | Behoben: Lesart im Docstring von `bildungsteilzeit`. |
| 10 | Behoben: die genannten Sätze als ausgewiesen bezeichnet; Befunde zu Wochenfrist und Deckel auf das Beispiel eingeschränkt. |
| 11 | Behoben: Satz um den offenen Anspruch ergänzt. |
