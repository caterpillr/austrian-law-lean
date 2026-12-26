# Review: Übersichtsseite „Wählen in Land und Gemeinde“ (Stand 9140cb2d4)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft am 26. Dezember 2026 gegen die geltenden Fassungen im RIS. Nichts gebaut; Aussagen über Lean-Sätze sind gelesen, nicht gemessen.

**Urteil: nicht reif.** Seite, Modell und eine Frage sagen für Tirol, Salzburg und Vorarlberg, aus dem Ausland sei kein Antrag nötig.

## Befunde

### K1: falsche Aussage oder falsches Ergebnis

**K1-1 Auslandsösterreicher brauchen auch in Salzburg, Tirol und Vorarlberg einen Antrag.**
Stellen: Landtagstabelle (nur bei Niederösterreich steht ‚auf Antrag‘); Absatz darunter (‚In Niederösterreich müssen Sie sich dafür eintragen lassen … prüft diese Seite für die anderen Länder nicht‘); `Wahlen/Uebersicht.lean`, Satz `landtag_ausland_ohne_eintragung` samt Docstring ‚in den drei anderen Ländern schon‘; `VbgLTWG.wahlberechtigt`.
Grund:
- Salzburg, § 22a Abs 3 LTWO (LSB40026591): „sind auf schriftlichen Antrag österreichische Staatsbürger einzutragen“; § 23 Abs 1: „Hinsichtlich der Wahlberechtigten mit Hauptwohnsitz im Ausland ist die Wählerevidenz für Wahlberechtigte im Ausland heranzuziehen.“ § 21 Abs 1: „An der Wahl nehmen nur Wahlberechtigte teil, deren Namen im abgeschlossenen Wählerverzeichnis enthalten sind.“
- Tirol, § 17 Abs 2 TLWO (LTI40055499): „auf Antrag“, ebenso nur aus dieser Evidenz ins Wählerverzeichnis.
- Vorarlberg, § 3 Abs 2 und § 4 Wählerkarteigesetz: ehemalige Landesbürger sind „auf Antrag (§ 4)“ einzutragen; § 23 Abs 1 LTWG nimmt nur die in der Wählerkartei Eingetragenen ins Verzeichnis auf.
Widerspruch: `Fragen/Landtagswahl.lean` sagt für Tirol ausdrücklich, dass es den Antrag nach § 17 Abs 2 braucht.
Folge: Jemand im Ausland wartet auf die Wahl und kann nicht wählen.
Vorschlag: In allen vier Zellen ‚Ja, nur auf Antrag: bis 10 Jahre nach dem Wegzug‘; Fundstellen je Land verlinken; `eingetragen` in Salzburg, Tirol und Vorarlberg lesen (oder die Zusatzvoraussetzung in der Übersicht führen); Satz und Seitentest ändern. Dazu nennen: In Salzburg und Tirol muss es der letzte Hauptwohnsitz in Österreich gewesen sein.

**K1-2 Frage `vorarlberg_aus_dem_ausland`.** ‚Wählen ja, wenn die Verlegung … nicht mehr als zehn Jahre zurückliegt‘; der Satz beweist das mit `eingetragen = false`. Es fehlt der Antrag (§§ 3 Abs 2, 4 Wählerkarteigesetz). Vorschlag: ‚Ja, wenn Sie sich bei Ihrer letzten Gemeinde in die Wählerkartei eintragen lassen‘; Satz mit `true` und Gegenfall `false`. Zu prüfen auch: § 19 Abs 2 LTWG verlangt ‚unmittelbar vor der Verlegung Landesbürger‘.

**K1-3 Burgenland, EU-Bürger mit weiterem Wohnsitz: Baum endet falsch in ‚Ja‘.**
Stellen: `site/dot/wahlen-gemeinde.dot`, `Wahlen/DiagrammGemeinde.lean` (Weg Hauptwohnsitz nein → weiterer Wohnsitz ja → Ja); `Uebersicht.bgldPerson` setzt `inWaehlerevidenz := true`, `antragBisStichtag := true`.
Grund: § 16 Abs 2 GemWO: die Voraussetzung ist für den Stichtag nur erfüllt, „wenn sie spätestens am Stichtag einen Antrag … eingebracht haben“; § 3 Abs 1 Z 4 Bgld. Wählerevidenz-Gesetz: mit weiterem Wohnsitz „nur auf Antrag“. Der Hinweis unter der Tabelle nennt die Eintragung, aber nicht den Antrag.
Vorschlag: Eigener Knoten ‚EU-Bürger im Burgenland: in der Gemeinde-Wählerevidenz (mit Zweitwohnsitz: Antrag bis zum Stichtag)?‘; Zelle und Hinweis ebenso.

### K2: irreführend oder wesentliche Einschränkung fehlt

**K2-1 Wählerverzeichnis und Stichtag.** Nirgends steht, dass nur wählt, wer im Wählerverzeichnis steht (z. B. § 21 Abs 1 LTWO Salzburg, § 17 Abs 1 GWO Wien). Das Baum-Ende ‚Ja, Sie dürfen wählen, wenn kein Gericht Sie ausgeschlossen hat‘ nennt weder Stichtag noch Verzeichnis: Wer nach dem Stichtag zuzieht, liest ‚Ja‘. Vorschlag: Satz vor beiden Tabellen (‚Wählen kann nur, wer im Wählerverzeichnis steht. Maßgeblich ist der Stichtag, für das Alter der Wahltag.‘) und im Endknoten. Der Stichtag-Satz steht bisher nur beim Landtag.

**K2-2 Landtag Burgenland: ‚Wohnsitz (ein weiterer reicht)‘.** § 24 Abs 3 und 4 LTWO verlangt einen Mittelpunkt der Lebensverhältnisse (zwei von vier Kriterien), Meldung, keinen bloßen Erholungs- oder Urlaubsaufenthalt, und nur, wenn kein Hauptwohnsitz im Burgenland besteht. Die Erklärung steht allein unter ‚Gemeinde‘. Vorschlag: ‚Hauptwohnsitz; sonst ein weiterer, wenn er zählt (siehe unten)‘.

**K2-3 Zweitwohnsitz-Erklärung.** ‚Mindestens zwei von vier Bereichen‘ entspricht dem Wortlaut (§ 17 Abs 2 GemWO: „zumindest zwei dieser Kriterien“). Es fehlt § 17 Abs 3 Z 2: nicht begründet, wenn „die Person in der Gemeinde nach melderechtlichen Vorschriften nicht gemeldet ist“. Ebenso fehlt ‚offensichtlich nur vorübergehend‘.

**K2-4 ‚in Oberösterreich ist es der 82. Tag vor der Wahl‘** liest sich, als gälte das nur dort. § 1 Abs 2 K-LTWO sagt dasselbe: Der Stichtag „muss am zweiundachtzigsten Tag vor dem Wahltag liegen“. Vorschlag: ‚in Kärnten und Oberösterreich‘ (Modell ergänzen) oder den Halbsatz streichen.

### K3: Modell, Test oder Beleg lückenhaft

**K3-1 Fundstellen tragen nicht jede Zelle.**
- Wahlperiode Landtag: in keiner Zeile verlinkt; der ‚Modell‘-Link (LTWO-Modul) enthält sie nicht, sie steht in `Landesverfassung/Wahlrecht`.
- Wahlperiode Gemeinde ohne Fundstelle: Burgenland (§ 3 Abs 2 GemWO), Niederösterreich (§ 20 GO), Oberösterreich (§ 1 KWO), Steiermark (§ 3 Abs 4 GWO), Vorarlberg (§ 35 Gemeindegesetz), Wien (§ 13 WStV).
- Bürgermeister ohne Fundstelle: Kärnten (§ 23 K-AGO steht nur unten; § 19 betrifft den Gemeinderat), Salzburg (§ 2 Abs 2 SGWO), Tirol (§ 1 Abs 3 TGWO; § 7 nennt die Wahl nur).

**K3-2 Falscher Paragraf.** Hinweis Burgenland: Die EU-Eintragung steht in § 16 Abs 1 GemWO (LBG40024267), verlinkt ist § 17 (LBG40002783).

**K3-3 Altersgrenzen.** Beide neuen Zeilen verlinken nur die Übersichtsseite. Deren Gemeindetabelle hat keine Altersspalte, und die Paragraphen zur Wählbarkeit (18) sind für kein Land verlinkt (Ausnahme: allgemeine Links ohne diese Aussage). Inhaltlich stimmen 16 und 18. Vorschlag: auf der Seite je Land eine Zeile ‚gewählt werden‘ mit §: Bgld § 19, Ktn § 39, NÖ § 20, OÖ § 24, Sbg § 36, Stmk § 41 (Graz § 38), Tir § 8, Vbg § 9, Wien § 42.

**K3-4 Rechtsprechung übersehen.** VfGH 17. 6. 2025, W IV 1/2025, zu § 24 Abs 3 LTWO Burgenland: Dem LVwG ist nicht entgegenzutreten, wenn es bei »lediglich familiäre[n], nicht aber wirtschaftliche[n], berufliche[n] oder gesellschaftliche[n] Anknüpfungspunkte[n]« (Nebenwohnsitz beim Vater) keinen Wohnsitz annimmt. `BgldLTWO` sagt ‚VfGH und VwGH nichts‘. Vorschlag: aufnehmen, als Beispielsatz (1 Kriterium reicht nicht), in `BgldGWO` prüfen. Zur Bürgermeisterdirektwahl: VfGH 18. 9. 2024, W I 1/2024 (Innsbruck, keine Rechtswidrigkeit).

**K3-5 Änderungen, die nicht auffielen** (aus Sätzen und Test geschlossen, nicht gebaut):
1. In `KtnGBWO.waehlbar` (ebenso `BgldLTWO`, `OoeKWO`) `!w.ausgeschlossen` streichen: `ausgeschlossen_nirgends` prüft nur das Wählen.
2. In `VbgGWG.waehlbar` `&& !w.nurVoruebergehend` ergänzen (gegen den Befund zu § 9): kein Satz prüft es.
3. In `Uebersicht.gemeindeWaehlt` bei `.kaernten` die Funktion `NOeGRWO.wahlberechtigt` aufrufen: gleiche Werte, alle Sätze und der Seitentest bleiben grün. Jeder Zweig ruft heute die richtige Fachfunktion auf, aber nichts hält das fest.
Außerdem sind im Seitentest die Spalten Wohnsitz (`WOHNSITZ`), EU-Text (`EU_TEXT`) und Auslandstext (`AUSLANDSTEXT`) fest hingeschrieben, nicht aus dem Modul gelesen; die Antworttexte der Fragen prüft er nicht.

**K3-6 Module.** `BgldLTWO.weitererWohnsitzZaehlt` rechnet § 24 Abs 3 und 4 ein zweites Mal neben `BgldGWO` und mit `Bool`, wo dort Wertungen stehen (‚Absicht‘, ‚offensichtlich nur vorübergehend‘); `wahlberechtigt` ruft die Funktion gar nicht auf. `Waehler` lässt Widersprüche zu (`hauptwohnsitz` und `weitererWohnsitz`; `hauptwohnsitz` und `jahreImAusland`). § 16 GWO Wien, § 17 K-GBWO, § 17 NÖ GRWO, §§ 17, 24 KWO, §§ 7, 8 TGWO, §§ 5, 6 IWO, §§ 7 bis 9 GWG, § 17 und § 38 GWO Graz sind im Übrigen richtig übersetzt (und/oder, Alter, Ausnahmen). Stichtag ist in den neuen Modulen nicht modelliert und so deklariert.

### K4: Form

- **K4-1** Linktext ‚§§ 20, 24 LTWO‘ führt nur zu § 20.
- **K4-2** Ton: ‚Österreicher‘, ‚Auslandsösterreicher‘, ‚EU-Bürger‘ fast durchgehend männlich. Ohne Umstände geht ‚Mit österreichischer Staatsbürgerschaft …‘, ‚Aus dem Ausland wählen‘.

## Tabellenzeilen

Alle verlinkten RIS-Nummern sind geltende Fassungen. ✓ = trägt und stimmt.

| Zeile | Wohnsitz bzw. EU/Zweitwohnsitz | Ausland bzw. Bürgermeister | Periode | RIS-Link | Lean-Link |
|---|---|---|---|---|---|
| LT Burgenland | K2-2 | Nein ✓ | 5 ✓ ohne Beleg | § 20 ✓, § 24 ✓ | Periode fehlt |
| LT Kärnten | Haupt ✓ | Nein ✓ | 5 ✓ ohne Beleg | § 17 ✓ | ebenso |
| LT Niederösterreich | ✓ | auf Antrag ✓ | ebenso | § 21 ✓ | ebenso |
| LT Oberösterreich | ✓ | Nein ✓ | 6 ✓ ohne Beleg | § 20 ✓ | ebenso |
| LT Salzburg | ✓ | K1-1 | 5 ✓ ohne Beleg | § 20 ✓, § 22a fehlt | Antrag nicht modelliert |
| LT Steiermark | ✓ | Nein ✓ | ebenso | § 20 ✓ | Periode fehlt |
| LT Tirol | ✓ | K1-1 | ebenso | § 2 ✓, § 17 fehlt | Antrag nicht modelliert |
| LT Vorarlberg | ✓ | K1-1 | ebenso | § 19 ✓, Wählerkarteigesetz fehlt | Antrag nicht modelliert |
| LT Wien | ✓ | Nein ✓ | ebenso | § 16 ✓ | Periode fehlt |
| Gem Burgenland | EU mit Eintragung ✓, K1-3; Zweit ✓ K2-3 | direkt ✓ | 5 ✓ ohne Beleg | § 16 ✓, § 1 ✓ | ✓ |
| Gem Kärnten | ✓ / Nein ✓ | direkt ✓ (§ 23) | 6 ✓ | § 17 ✓, § 19 nur Periode | ✓ |
| Gem Niederösterreich | ✓ / Nein ✓ | Rat ✓ | 5 ✓ ohne Beleg | ✓ | ✓ |
| Gem Oberösterreich | ✓ / Nein ✓ | direkt ✓ | 6 ✓ ohne Beleg | ✓ | ✓ |
| Gem Salzburg | ✓ / Nein ✓ | direkt ✓ ohne Beleg | 5 ✓ | § 19 ✓, § 22 nur Periode | ✓ |
| Gem Steiermark | ✓ / Nein ✓ | Rat ✓ | 5 ✓ ohne Beleg | ✓ | ✓ |
| Gem Tirol | ✓ / Nein ✓ | direkt ✓ | 6 ✓ | ✓ | ✓ |
| Gem Vorarlberg | ✓ / Nein ✓ | direkt ✓ | 5 ✓ ohne Beleg | ✓ | ✓ |
| Gem Wien | nur Bezirk ✓ / Nein ✓ | Rat ✓ | 5 ✓ ohne Beleg | § 16 ✓, § 31 ✓ | ✓ |

## Zu den Fragen im Einzelnen

- **Alter:** 16 und 18 in allen neun Ländern am Wahltag (Salzburg Gemeinde: „bis zum Ende des Tages der Wahl“; Kärnten: „am Tag der Wahl“; sonst ‚spätestens‘ oder ‚am Wahltag‘). Staatsbürgerschaft und Wohnsitz am Stichtag, wie die Einleitung sagt.
- **Wählbarkeit aus dem Ausland:** § 41 Abs 1 NÖ LWO (LNO40023342, geltend) trägt es nach dem Wortlaut („alle gemäß § 21 wahlberechtigten“). Sonst verlangen alle Länder den Hauptwohnsitz (Burgenland: Wohnsitz).
- **EU-Bürger und Bürgermeister:** Sie wählen mit, wo direkt gewählt wird (§ 16 GemWO, § 7 TGWO, § 5 IWO und die übrigen ‚Wahlberechtigten‘). Landtag nur Österreicher.
- **Statutarstädte:** Klagenfurt, Villach (K-GBWO), Linz, Wels, Steyr (KWO), Salzburg (§ 94 SGWO), Eisenstadt, Rust (GemWO, ‚alle Gemeinden‘), Krems, St. Pölten, Waidhofen, Wiener Neustadt (GRWO über § 20 Abs 5 STROG, Bürgermeister durch den Gemeinderat, § 40): kein Widerspruch zur Tabelle gefunden; die Stadtrechte außerhalb NÖ wurden nicht gelesen. Graz (§ 17, § 21 Statut) und Innsbruck (§§ 5, 6 IWO) stimmen.
- **Britische Staatsangehörige:** nirgends erwähnt, in den gelesenen Gesetzen kein Treffer. Richtig so.
- **Sonderfälle Bürgermeister:** § 23 Abs 1a mit § 23a K-AGO trägt das Kärntner Beispiel.
- **Baum:** Bild und `.lean` stimmen überein; 387 pt breit, am Handy lesbar. Mängel: K1-3, K2-1.
- **Fragen:** Die Kärnten-, Wien- und NÖ-Frage sind richtig und in Sie-Form; Vorarlberg siehe K1-2. FRAGEN_GRUPPE gesetzt. Zur Europawahl kein Widerspruch gesehen.
- **Navigation und Werkzeuge:** Eintrag in UEBERSICHT_SEITEN vorhanden. Grün: `stellen.py --streng`, `hinweise.py --nur-fehler`, `kernlogik.py`, `zitate_gate.py`, `check_sources.sh --ohne-tests`, beide Seitentests, `test_ris.py`, `test_gesetze.py`, `doppelte-saetze.py`.
- **RIS-Schreibfehler:** keine zu melden.

## Fehlendes

### Wahlkarte und vorgezogener Wahltag: passt in EINE kurze Tabelle

Landtag und Gemeinde haben je Land dieselben Fristen. Alle Tage vor dem Wahltag.

| Land | Antrag schriftlich bis | persönlich bis | Vorwahltag | Landtag | Gemeinde |
|---|---|---|---|---|---|
| Burgenland | 4. Tag | 2. Tag, 12 Uhr | 9. Tag | § 34 LBG40026893; § 54b LBG40024414 | § 30b LBG40027751; § 55b LBG40024289 |
| Kärnten | 4. Tag (Einlangen) | 2. Tag, 12 Uhr | 9. Tag | § 37 LKT40021257; § 68b LKT40014955 | § 37 LKT40021197; § 69a LKT40014993 |
| Niederösterreich | 4. Tag | 2. Tag, 12 Uhr | keiner gefunden | § 39 LNO40057734 | § 39 LNO40067527 |
| Oberösterreich | 4. Tag (Einlangen) | 2. Tag, 12 Uhr | keiner gefunden | § 44 LOO40021903 | § 48 LOO40021627 |
| Salzburg | 3. Tag, Amtsstunden | 3. Tag, Amtsstunden | keiner gefunden | § 35 LSB40026602 | § 34 LSB40027472 |
| Steiermark | 4. Tag | 2. Tag, 12 Uhr | keiner gefunden | § 35 LST40031766 | § 39 LST40031839; Graz § 34 LST40035514 |
| Tirol | 5. Tag | 2. Tag, 14 Uhr | keiner gefunden | § 26 LTI40055504 | § 34a LTI40055547; Innsbruck § 35 LTI40055604 |
| Vorarlberg | Mittwoch davor | Freitag davor, 12 Uhr | keiner gefunden | § 6 LVB40044087 | § 5 LVB40044140 |
| Wien | 4. Tag | 2. Tag, 12 Uhr | keiner gefunden | § 40 LWI40017250 | (dieselbe Wahl) |

‚Keiner gefunden‘ heißt: Wortsuche (‚vorgezogen‘, ‚Vorwahltag‘, ‚neunten Tag vor‘) in der Gesamtfassung ohne Treffer zur Stimmabgabe. Wo ein persönlich Bevollmächtigter die Karte abholen kann, geht der schriftliche Antrag meist auch bis zum mündlichen Termin.

### Berichtigung des Wählerverzeichnisses: in einem Satz möglich

‚Während der Einsichtsfrist können Sie bei der Gemeinde eine Berichtigung beantragen.‘ Dauer: Burgenland 10 Tage (ab 14. Tag nach dem Stichtag), Kärnten 10 (ab 21.), Niederösterreich 5 Werktage (Landtag ab 14., Gemeinde drei Wochen nach dem Stichtag), Oberösterreich 10 (ab 14.), Salzburg 5 (Gemeinde ab 32.), Steiermark 5 Werktage (Landtag ab 21.), Tirol 5 Werktage ohne Samstag, Vorarlberg 10 (ab 21.), Wien 21. bis 30. Tag.

### Weitere Punkte nach Nutzen

1. Die Wahlkartentabelle oben.
2. Wählerverzeichnis und Berichtigung (ein Absatz).
3. Zum Bürgermeister wählbar nur mit österreichischer Staatsbürgerschaft: Bgld § 19 Abs 4, Ktn § 39 Abs 4, Sbg § 36 Abs 2, Tir § 8 Abs 2 (Vorarlberg § 9 Abs 3: ‚Bürger der Gemeinde‘).
4. Stichtag-Satz auch beim Gemeinderat.
5. Kandidatur von EU-Bürgern: die Länder mit Zusatzvoraussetzung vollständig nennen (auch Bgld § 19 Abs 3, Ktn § 39 Abs 3, Graz § 38 Abs 3).

Zu viel: der Halbsatz zum oberösterreichischen Stichtag; ‚die Eintragung … prüft diese Seite für die anderen Länder nicht‘ (Werkzeugsprache, fällt mit K1-1 weg).

## Zusammenfassung

K1: 3, K2: 4, K3: 6, K4: 2.

- K1-1 Antrag aus dem Ausland fehlt für Salzburg, Tirol, Vorarlberg (Seite, Modell, Satz).
- K1-2 Frage Vorarlberg: ‚Wählen ja‘ ohne Antrag.
- K1-3 Baum: EU mit Zweitwohnsitz im Burgenland ‚Ja‘ ohne Antrag.
- K2-1 Kein Hinweis auf Wählerverzeichnis; Baum-Ende ohne Stichtag.
- K2-2 Landtag Burgenland: ‚ein weiterer reicht‘ ohne Bedingung.
- K2-3 Zweitwohnsitz-Erklärung ohne Meldepflicht.
- K2-4 82-Tage-Stichtag nur Oberösterreich zugeschrieben.
- K3-1 Periode und Bürgermeister teils ohne Fundstelle und Modell.
- K3-2 § 17 statt § 16 GemWO verlinkt.
- K3-3 Altersgrenzen ohne Fundstelle je Land.
- K3-4 VfGH W IV 1/2025 fehlt.
- K3-5 Drei unbemerkte Änderungen; Testspalten fest verdrahtet.
- K3-6 Doppelte Wohnsitzregel in `BgldLTWO`, widersprüchliche Eingaben möglich.
- K4-1 Linktext ‚§§ 20, 24‘.
- K4-2 Männliche Formen.

**Urteil: nicht reif.**

## Erledigung

26. Dezember 2026. Jeder Befund wurde am Normtext nachgelesen; alle 15 tragen.

- **K1-1:** In allen vier Zellen ‚Ja, nur auf Antrag‘ mit Fundstelle je Land; für Salzburg und Tirol der Zusatz ‚letzter Hauptwohnsitz‘.
  `Uebersicht.eintragungErfuellt` gilt für Salzburg, Tirol und Vorarlberg; `landtag_ausland_ohne_eintragung` sagt jetzt ‚nirgends‘.
  Die Module `SbgLTWO` und `TirLTWO` und die Frage für Tirol waren richtig.
- **K1-2:** `vorarlberg_aus_dem_ausland` verlangt die Wählerkartei und hat den Gegenfall ohne Eintragung.
- **K1-3:** Eigener Knoten im Baum, Zelle und Hinweis; `bgldPerson` setzt die Eintragung nicht mehr still (`bgld_eu_ohne_eintragung`).
- **K2-1:** Satz zum Wählerverzeichnis und Stichtag vor den Tabellen und im Endknoten.
- **K2-2:** ‚Hauptwohnsitz; sonst ein weiterer, wenn er zählt‘.
- **K2-3:** Meldung und ‚offensichtlich nur vorübergehend‘ ergänzt.
- **K2-4:** ‚in Kärnten und Oberösterreich‘; `KtnLWO.stichtagTageVorWahl`, Satz `stichtag_kaernten_ooe`.
- **K3-1:** Fundstellen für Wahlperiode und Bürgermeister in jeder Zeile.
- **K3-2:** Link auf § 16 GemWO.
- **K3-3:** Spalte ‚In den Gemeinderat gewählt werden‘ mit Paragraf je Land.
- **K3-4:** W IV 1/2025 im Volltext gelesen und in `BgldLTWO` (mit Beispielsatz `nur_familie_reicht_nicht`) und `BgldGWO` aufgenommen;
  W I 1/2024 (Leitsatz gelesen) in `TirGWO`.
- **K3-5:** `ausgeschlossen_nirgends` und `kurz_voruebergehend` prüfen auch die Wählbarkeit. Den dritten Fall (falsche Landesfunktion
  mit gleichen Werten) kann kein Satz unterscheiden; ihn hält der Seitentest mit einer Liste der Aufrufe je Zweig fest.
- **K3-6:** `BgldLTWO.weitererWohnsitzZaehlt` ruft `BgldGWO.wohnsitzBegruendet` auf und liefert eine `Wertung`. `Waehler` hat statt
  zweier unabhängiger Felder die Aufzählung `Wohnsitzlage`.
- **K4-1:** Linktexte je Paragraf.
- **K4-2:** Neutrale Formen auf der Seite, wo der Satz dadurch nicht länger wird.

Dazu: Tabelle zu Wahlkarte und Vorwahltag (`Wahlen/Wahlkarte.lean`, alle Fundstellen selbst gelesen), ein Absatz zur Berichtigung
des Wählerverzeichnisses, Staatsbürgerschaft für das Bürgermeisteramt. Für Vorarlberg verlangt § 9 Abs 3 ‚Bürger der Gemeinde‘; das
Land steht deshalb nicht in dieser Aufzählung.

Offen:
- Das Wählerkarteigesetz hat keinen Eintrag in `stand/` (Gesetzesnummer nicht ermittelt, Abrufgrenze erreicht); seine
  Dokumentnummern stehen nicht in den Modulköpfen, die Seite verlinkt § 4.
- Die neuen Einträge in `stand/` wurden aus zwischengespeicherten Gesamtfassungen ergänzt, ohne neuen Abruf.
- Dass es außerhalb von Burgenland und Kärnten keinen vorgezogenen Wahltag gibt, stützt sich auf die Wortsuche in den
  Gesamtfassungen.

Keine Zeile in `CORRECTIONS.md`: An schon veröffentlichten Ergebnissen hat sich nichts geändert.

Mutationsprüfung der geänderten und neuen Definitionen: siehe Paketbericht; die Überlebenden sind dort begründet. Die
Wählbarkeit in `BgldLTWO`, `KtnGBWO`, `OoeKWO` und `VbgGWG` gegen die Sätze von `Uebersicht`: 30 von 30 Mutanten getötet.
