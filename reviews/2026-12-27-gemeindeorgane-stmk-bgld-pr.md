# Zweites Review: Mandate und Gemeindeorgane Steiermark und Burgenland, 27. 12. 2026

Geprüft: `StmkGO/Mandate.lean`, `StmkGO/Kontrolle.lean`, `BgldGO/Mandate.lean`, `BgldGO/Kontrolle.lean`,
`Fragen/Gemeindeorgane.lean`, einschließlich der Änderungen nach dem ersten Review. Vorgehen: zuerst nur Normtext, Fragen und
Signaturen mit eigenen Antworten und Grenzfällen, dann Vergleich mit dem Modell, danach Abgleich mit dem ersten Review. Nur
gelesen, nichts gebaut, keine Abfragen an RIS oder Web. Keine Rechtsauskunft.

Ergebnis: kein Fund der Klasse 1 (keine verdrehte Grenze, keine falsche Rundung). Ein Widerspruch in der Prosa (Klasse 2),
eine fehlende Alternative (Klasse 3), sechs kleinere Punkte (Klasse 4).

## Klasse 2

**1. `StmkGO/Kontrolle.lean`, `## Befunde` und Docstring von `obmann_stimmenschwaechste` (Zeilen 58 und 188).** Behauptet: „Die
Partei des Bürgermeisters stellt den Obmann des Prüfungsausschusses nie.“ § 86a Abs 3 letzter Satz nimmt den Fall aus, „dass nur
eine einzige Wahlpartei im Gemeinderat vertreten ist“. Das Modell liefert dort selbst `some [0]` für die Partei des
Bürgermeisters (Beispiel zu Satz 5). Der Satz beweist nur drei Zahlenbeispiele. Außerdem regelt der Absatz das Vorschlagsrecht,
nicht, wer den Obmann „stellt“. Vorschlag: „Sind mehrere Wahlparteien vertreten, hat die Partei des Bürgermeisters kein
Vorschlagsrecht für den Obmann (in den gerechneten Beispielen)“, oder einen allgemeinen Satz für `2 ≤ parteien.length`
beweisen. Den Docstring ebenso einschränken.

## Klasse 3

**2. `StmkGO.Mandate.weigerungFingiert`: zweite Alternative der lit g fehlt.** § 29 Abs 1 lit g nennt die Weigerung, „sein Mandat
auszuüben oder sein angenommenes Amt fortzuführen“. Modelliert ist nur das Mandat; die Amtsverweigerung steht weder im Modul noch
unter `## Nicht modelliert`. Vorschlag: dort nennen.

## Klasse 4

**3. `StmkGO.Kontrolle.ausgeschlossenVerwandtschaft` (Zeilen 117 bis 122).** Der Docstring sagt „`none` bei grad = some 0“; die
Funktion liefert `some .offen`. Zudem schlägt die unmögliche Gradangabe den feststehenden Ausschluss: `some 0` mit
`eheOderPartnerschaft = true` ergibt `offen`, § 86a Abs 2 schließt die Ehe aber unabhängig vom Grad aus. Vorschlag: zuerst Ehe
und Wahlkindschaft auswerten (`ja`), dann `some 0` offen; Docstring berichtigen.

**4. `StmkGO.Mandate.vorstandssitze`.** § 22 Abs 2 kennt eine Wahlzahl nur bei drei, fünf und sieben Sitzen (§ 18 Abs 1: andere
Größen gibt es nicht). Die Funktion rechnet jede Zahl, etwa vier oder neun Sitze, auch im Zweig des Abs 6. Vorschlag: andere
Werte als `.ungueltigeEingabe`, mit Beispiel.

**5. `weigerungFingiert` (beide Länder): Name und Ergebnis.** Der Satz über das dreimalige Fernbleiben („Als Weigerung … gilt“)
hat keine Aufforderung als Bedingung; „trotz Aufforderung“ steht im Verlustgrund davor. Die Funktion gibt bei drei Fernbleiben
ohne Aufforderung `nein`. Das stimmt für den Verlustgrund, nicht für die Fiktion, nach der die Funktion heißt. Vorschlag:
Docstring „`ja`: der Grund der lit g bzw. Z 5 ist durch die Fiktion erfüllt (samt Aufforderung)“.

**6. `StmkGO/Mandate.lean`, `## Nicht modelliert`, unvollständig.** Es fehlen § 20 Abs 2 und der zweite Teil von Abs 3
(neuerliche Einberufung binnen einer Woche), § 20 Abs 8 (Ausschluss der Öffentlichkeit hat die Ungültigkeit der Wahlen zur
Folge, also eine eigene Rechtsfolge) und § 23 Abs 1 Satz 2 (Wahlvorschlag nur von Wahlparteien mit Anspruch auf einen
Vorstandssitz).

**7. `StmkGO/Kontrolle.lean`, `## Nicht modelliert`, zu § 86 (Zeile 65).** „Eine Rechtsfolge bei Verletzung steht in § 101c“ ist
so nicht belegt: § 101c nennt § 86 nicht; für Ausschussmitglieder käme allenfalls Abs 4 Z 2 (vorsätzliches Zuwiderhandeln gegen
die Geschäftsführung) in Frage, für den Obmann steht die Folge in § 86a Abs 4 (Misstrauen). Vorschlag: Halbsatz streichen oder
so fassen.

**8. Veraltete Abgrenzungen in Nachbarmodulen (außerhalb des Diffs).** `StmkGO/Vorstand.lean` (Zeile 61) führt §§ 22 bis 24 als
nicht modelliert; `BgldGO/Vorstand.lean` (§ 19) und `BgldGO/Sitzung.lean` (Befangenheit) entsprechend. Vorschlag: auf die neuen
Module verweisen.

Hinweis ohne Einstufung: Die Befunde zu `aufloesung_braucht_vertretenmuessen` und `keine_befangenheit_bei_wahlen` entfalten nur
die Definition. Nach den Hausregeln ist das im Docstring auszuweisen.

## Ohne Befund

* Eigene Antworten zu allen zehn Fragen stimmen mit dem Modell überein.
* Grenzen: Staffeln § 15 beider Gesetze, § 20 Abs 1 und 3, § 31 Abs 1, die Dauern nach §§ 29 Abs 2a und 32a, § 32 Abs 3 Bgld,
  § 49 Abs 1 Grade, § 92a, § 93 Abs 1 (unter die Hälfte) und Abs 6, § 103 Abs 4 und 6.
* Beginn und Übergang: die verwendeten Beginntage gegen § 108 Stmk und § 99 Bgld; § 15a mit Ende nach dem RIS.
* Korrekturen aus dem ersten Review: `aufloesungPflicht` (Verzicht), `misstrauenObmann` (Gesetzesverletzung),
  `pflichtvorschlag` (konstituierende Sitzung, Staatsbürgerschaft), Aufforderung, `Beteiligter`, Umbenennungen, Parteienzahl und
  Mitgliedschaft im Gemeinderat sind im Code vorhanden. Die Lesart zu `befangen` (nur Gruppe mit anderem Grund: offen) ist im Kopf
  ausgewiesen.
* VwGH 93/01/0670, X05 und X06: im Zwischenspeicher wörtlich so wie zitiert; sie tragen, was das Modell daraus macht.

## Prüfblatt: Stichproben zu „ohne Wirkung“

* § 56 Stmk GdO: Beschlussfähigkeit im Allgemeinen (`StmkGO/Gemeinderat.lean`); § 20 Abs 3 ist die eigene Regel für die
  konstituierende Sitzung. Bestätigt.
* § 57 Stmk GdO: einfache Mehrheit, Enthaltung als Ablehnung; die Bezugsgröße der „absoluten Mehrheit“ in § 23 klärt er nicht.
  Bestätigt.
* § 97 Bgld. GemO: Haushalt, Amtsleiter, Wappen und Bezeichnungen. Bestätigt.
* § 28 Stmk GdO (auf den § 86a Abs 3 verweist) liegt lokal nicht vor; hier nicht nachgeprüft.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Befund eingeschränkt auf mehrere vertretene Wahlparteien und auf das Vorschlagsrecht; allgemeiner Satz `buergermeisterpartei_kein_vorschlagsrecht` für mindestens zwei Parteien bewiesen. |
| 2 | Zweite Alternative der lit g unter „Nicht modelliert“ genannt. |
| 3 | Ehe, Partnerschaft und Wahlkindschaft schließen jetzt vor der Gradangabe aus; Docstring berichtigt, Beispiel ergänzt. |
| 4 | `vorstandssitze` gibt bei anderen Zahlen als drei, fünf und sieben `ungueltigeEingabe`, mit Beispiel. |
| 5 | Docstrings beider `weigerungFingiert` sagen, dass `ja` den Verlustgrund samt Aufforderung meint. |
| 6 | §§ 20 Abs 2, 3 und 8 sowie 23 Abs 1 Satz 2 unter „Nicht modelliert“ ergänzt. |
| 7 | Halbsatz zu § 101c gestrichen. |
| 8 | Abgrenzungen in `StmkGO/Vorstand.lean`, `BgldGO/Vorstand.lean` und `BgldGO/Sitzung.lean` verweisen auf die neuen Module. |
| Hinweis | Beide Sätze im Docstring als ausgewiesen gekennzeichnet. |
