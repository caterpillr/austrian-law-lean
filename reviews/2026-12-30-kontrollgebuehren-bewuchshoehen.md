# Semantische Prüfung: Kontrollgebühren (LMSVG-KoGeV) und Bewuchshöhen (Verordnung zu § 4 Abs 1a ForstG), 30. 12. 2026

## Umfang

`AustrianLawLean/LMSVG/Kontrollgebuehren.lean`, `AustrianLawLean/ForstG/Bewuchshoehe.lean`, `AustrianLawLean/Fragen/Kontrollgebuehren.lean` (alle neu), Prüfblatt des Pakets. Die eigenen Antworten
wurden vor dem Lesen der Lean-Dateien aus den Normtexten gebildet. Kein Lean-Bau (die Funde folgen aus den Definitionen); `tools/zitate.py` für die beiden Module: OK.

## Gelesene Quellen

* LMSVG-KoGeV §§ 1 bis 5 (`NOR40247760`, `NOR40247761`, `NOR40193130`, `NOR40193131`, `NOR40247762`), frühere Fassungen `NOR40115673`, `NOR40115668`, `NOR40115669`, `NOR40115670`, Gesamtfassung samt § 7.
* LMSVG § 64 (`NOR40240883`); ForstG § 1a, § 4, Anhang; Bewuchshöhen-Verordnung `NOR40276469`, `NOR40039001`.
* Rechtsprechung: Wiederholung `judikatur "LMSVG-Kontrollgebührenverordnung §2"` (Vwgh) und `"LMSVG-KoGeV"` (Justiz): je 0, bestätigt. Volltextsuche in Entscheidungstexten nach „Kontrollgebührenverordnung“
  (Vwgh, Vfgh, Bvwg: 0; Lvwg: 4) und „abweichende Bewuchshöhe“ (Vwgh: 6; Lvwg: 6). Von VwGH 2003/10/0278 die einschlägigen Teile gelesen.

## Eigene Antworten (vor dem Modell)

1. Absage: ja, Rüstzeit 10 Minuten je Platz (eine Viertelstunde) und Verwaltungsaufwand (§ 5 Abs 4); Beträge valorisiert, nicht die des Verordnungstextes. Offen: Deckel der Anwesenheit (§ 5 Abs 8).
2. Samstag: ja, Zeitgebühr +50 % (5.30 bis 22 Uhr), Nacht und Feiertag +100 %, Verwaltungsaufwand unverändert.
3. Probenzuschlag: nein, außer § 11 Abs 2 FlUVO und Notschlachtung außerhalb des Schlachthofes; ohne Bedingung aber § 3 Abs 1 Z 4; die Zeit der Probenahme wird nach § 2 verrechnet.
4. Birken 4 m: Betula pendula nein (6 m), **Moorbirke ja** (1 m), sonstige Birkenarten ja (3 m). Die Antwort hängt an der Art.
5. Zirben 1 m, halbe Fläche von 2 000 m²: ja (vorbehaltlich Ausnahmen des § 1a).

Grenzfälle: 5/6/20/21 Minuten = 0/1/1/2 Viertelstunden. Zweiter Untersucher im Zerlegungsbetrieb: 25. 10. 2022 10,50 Euro, 26. 10. 2022 nach dem Text offen (keine Unterscheidung mehr). § 4: 2010 und 2016 alte
Ausgangsbeträge, 2017 offen, 2018 neue, jeweils vor Valorisierung. Götterbaum: 2. 3. 2026 6 m, 3. 3. 2026 nicht mehr genannt und nicht im Anhang. Birke am 24. 1. 2003 3 m, am 25. 1. 2003 6 m.

## Funde

### Klasse 1 (falsches Ergebnis)

**1. Die Birken-Antwort gilt nicht für Moorbirken.** `Fragen/Kontrollgebuehren.lean`, `frage_birken`; ebenso der Befund zu `birke_und_zirbe` (‚Junger Birkenwald zählt später‘).
Die Frage sagt „Birken“, die Antwort „Nein. Bei Birken kommt es erst ab sechs Metern Höhe darauf an“. Die Verordnung nennt unter Z 3 „1 m für … Betula pubescens (Moorbirke)“: Vier Meter hohe Moorbirken mit halber
Überschirmung sind erfasst; das Modell selbst gibt dafür `some true`. Die Annahme 1 (‚Birke‘ ist Betula pendula) steht nur im Modulkopf.
Vorschlag: Antwort „Bei der Birke (Betula pendula) nein, erst ab 6 m; bei der Moorbirke ja, dort genügt 1 m“, Satz dazu um `.moorbirke` erweitern, Befund ebenso. „kommt es erst … darauf an“ glätten.

**2. Trichinenuntersuchung im zugelassenen Labor wird wie der Regelfall gerechnet.** `Kontrollgebuehren.lean`, `trichinenZuschlag`.
§ 3 Abs 1 Z 2 lit c: „alternativ den Wert der anfallenden Kosten für Sach- und Personalaufwand, wenn die Untersuchung in einem vom Landeshauptmann hierfür zugelassenen Untersuchungslabor durchgeführt wird.“ Die Funktion
hat dafür keine Eingabe und gibt für einen Ansatz immer `some 5910`. ‚Nicht modelliert‘ nennt Laborkosten „nur als Eingabe“; das gilt für `probenZuschlag`, nicht hier.
Vorschlag: Eingabe `zugelassenesLabor` (dann `none` oder die Kosten als Eingabe).

### Klasse 2 (irreführende Aussage, fehlende Bedingung)

**3. §§ 3 und 4 liefern für heutige Stichtage die unvalorisierten Beträge.** `rueckstandsZuschlag`, `trichinenZuschlag`, `probenZuschlag`, `jahresZuschlag`, `nachverrechnung`, `paragraph4_beispiele`; ebenso die Sätze mit
`verordnungssaetze` und Datum 30. 12. 2026 (`zuschlag_samstag_nacht`, `absage_beispiel`, `frage_schlachtung_abgesagt`, `frage_samstagszuschlag`).
§ 2 nimmt die Sätze als Eingabe, §§ 3 und 4 nicht: `probenZuschlag ⟨2026, 12, 30⟩ 2 0 true = some 1032` sieht wie der geschuldete Betrag aus. Dass valorisierte Beträge kundgemacht sind, belegen LVwG-Entscheidungen
(etwa LVwG Tirol LVwG-2020/34/0633-13), die die ‚Kundmachung 2020‘ über die Valorisierung auch der LMSVG-Kontrollgebührenverordnung nennen (deren Beträge zur KoGeV wurden nicht gelesen). Der Kopf sagt den Vorbehalt, die
Docstrings von `rueckstandsZuschlag`, `probenZuschlag`, `trichinenZuschlag` und die Antworten nicht.
Vorschlag: Beträge wie bei § 2 als Eingabe führen; mindestens in jedem dieser Docstrings ‚Ausgangsbetrag, nicht der vorgeschriebene‘ und die Kundmachung 2020 im Kopf erwähnen.

**4. „davor galten andere Beträge“ stimmt nicht für alle Beträge des § 3.** Modulkopf ‚Geltungsbeginn‘.
§ 7 Abs 3 nennt nur § 3 Abs 1 Z 1 lit a, b, d, Z 2 lit a und § 4 Abs 1 Z 1 und 2. Schafe (0,25), Kaninchen (0,79), Personalaufwand (45/15), Sachaufwand je Tier (5,16) und § 3 Abs 3 stehen in `NOR40115668` gleich. Das
`none` vor dem 1. 7. 2017 ist vorsichtig, die Begründung falsch (auch im Prüfblatt). Zugleich „§§ 3 ab dem“ (doppeltes Zeichen) berichtigen.
Vorschlag: ‚davor galten zum Teil andere Beträge; das Modell rechnet dort nichts‘.

**5. § 3 Abs 1 Z 4 fehlt und ist nicht als fehlend genannt.** `probeZuTragen`, `probenZuschlag`, ‚Nicht modelliert‘, `frage_probe_ohne_befund`.
„für Sachaufwand bei Kontrollen gemäß § 2 Abs. 1 Z 1 lit. d je beprobtem Tier 5,16 €“: ohne die Bedingung des Abs 3 (der nur „Abs. 1 Z 3“ betrifft). Das Prüfblatt führt Abs 1 bis 3 als modelliert. Die Antwort „In der Regel
nein“ nennt zwei Ausnahmen, nicht diese, und sagt nicht, dass die Zeit der Probenahme und Beurteilung trotzdem verrechnet wird (§ 2 Abs 1 Z 1 lit b, § 5 Abs 2 letzter Satz). Die Ausnahme ‚Notschlachtung außerhalb des
Schlachthofes‘ steht zudem unter § 1 Abs 3 (außerhalb der Schlachttage gilt die Verordnung nicht).
Vorschlag: Z 4 modellieren oder unter ‚Nicht modelliert‘ nennen; Antwort um Zeitgebühr, Z 4 und § 1 Abs 3 ergänzen.

**6. Naturverjüngung ohne ‚forstlichen Bewuchs‘.** `Bewuchshoehe.lean`, `neubewaldungNachArt`, `Baumart.andere`, Annahmen 2, 3 und 6.
§ 1a Abs 1: Wald sind nur Flächen mit „Holzgewächsen der im Anhang oder in der Verordnung gemäß Abs. 1a angeführten Arten“. `.andere` ist „jede in der Verordnung nicht genannte Art“ und ergibt mit 3 m `some true`, auch für
Gewächse außerhalb des Anhangs. Annahme 6 nennt als weitere Voraussetzungen nur Fläche, Breite, Ausnahme. Beim Götterbaum wird genau diese Frage offen gelassen (ab 3. 3. 2026), davor aber `some true` geliefert.
Vorschlag: `.andere` als ‚andere forstliche Art (Anhang)‘ benennen und in Annahme 6 den forstlichen Bewuchs aufnehmen.

**7. Rechtsprechungsangabe stimmt für Lvwg nicht.** Modulkopf ‚Rechtsprechung‘ (`Kontrollgebuehren.lean`), Prüfblatt Abschnitt 3.
„Volltextsuche nach dem Titel der Verordnung (`Vwgh`, `Lvwg`, `Vfgh`: 0 Treffer)“: Die Volltextsuche in den Entscheidungstexten gibt bei Lvwg 4 Treffer (Tirol, 2020 bis 2024; gesehene Fundstellen: nur im Titel der
Valorisierungskundmachung, zum Gebührentarif). Vorschlag: so berichtigen, samt der Kundmachung 2020.

### Klasse 3 (Lücke im Modell)

**8. Absage gegen den Anwesenheitsdeckel.** `absage`, `absage_kostet`, `viertelMitAnwesenheit`.
§ 5 Abs 8: „Die Summe der berechneten Zeit darf die Gesamtzeit der Anwesenheit der Aufsichtsorgane im Betrieb nicht überschreiten.“ Kommt nach der Anmeldung niemand in den Betrieb, gibt `viertelMitAnwesenheit 10 0` `none`,
`absage` rechnet dennoch eine Viertelstunde. § 5 Abs 4 (Rüstzeit auch ohne Schlachtung) kann als Sonderregel vorgehen, das ist aber eine Lesart und steht nirgends.
Vorschlag: als Annahme ausweisen (Abs 4 geht vor, oder das Aufsichtsorgan war anwesend). Die Befundzahl 48,35 gilt für einen Untersucher und einen Platz (steht dort nur zum Teil).

**9. § 5 Abs 6 ist eine Verrechnungsregel.** ‚Nicht modelliert‘, Prüfblatt Zeile § 5.
„Für die gemäß § 8 FlUVO zu führenden Aufzeichnungen und Meldungen ist die aufgewendete Zeit nach § 2 Abs. 1 Z 1 zu verrechnen, sofern nicht … eine Durchschnittszeit festgelegt wurde.“ Sie erhöht die Rechnung;
`erfassteMinuten` hat dafür keine Eingabe. Ebenso ist § 5 Abs 1 (Beginn 15 Minuten vor der angemeldeten Schlachtzeit) eine Rechenregel und fehlt unter ‚Nicht modelliert‘.
Vorschlag: Eingabe für die Zeit nach Abs 6 oder ausdrücklich nennen; Abs 1 nennen.

**10. Anwendungsbereich der Hygienekontrolle nach § 31 Abs 1.** `Rolle.hygiene31`, `grossbetriebErfasst`.
§ 1 Abs 1 Z 2 beschränkt diese Gebühr auf nach § 10 Abs 1 oder 8 zugelassene Betriebe und Betriebe mit mehr als fünf Tonnen entbeintem Fleisch je Woche und Direktabgabe. Das Modell prüft das nirgends und nennt es nicht.
Vorschlag: unter ‚Nicht modelliert‘ oder eigene Prüfung.

**11. Gemischter Bewuchs und Zeitbezug: Entscheidungstext nicht berücksichtigt.** `Bewuchshoehe.lean`, ‚Rechtsprechung‘, Annahmen 4 und 5.
VwGH 2. 9. 2008, 2003/10/0278 (ECLI:AT:VWGH:2008:2003100278.X00) wendet die Verordnung in einer Waldfeststellung an (Bewuchs 1999 entfernt), stellt darauf ab, dass die Fläche „(überwiegend) mit Schwarzerlen“
bestockt war, und erwähnt die 1 m für Grünerlen. Kein Rechtssatz und keine ausdrückliche Regel für Mischbestände, aber ein Anhaltspunkt (überwiegende Art) und zur Frage der Anwendung auf frühere Sachverhalte.
Vorschlag: im Kopf nennen (mit ‚kein Rechtssatz‘), Annahmen 4 und 5 darauf beziehen.

### Klasse 4 (Prosa)

**12.** Befund ‚Die Ausgangsbeträge sind nicht die vorgeschriebenen (`valorisierung_aendert`)‘: Der Satz rechnet nur ein Beispiel mit erfundenem Index und beweist die Überschrift nicht. Als Beispiel formulieren, die
Kundmachung 2020 (Fund 3) als Beleg anführen.

## Prüfblatt

Drei Zeilen ‚ohne Wirkung / nicht modelliert‘ gegen den Text gelesen:

* § 1 (Abs 1 Z 2 bis 4, Abs 2 „ändern kein Rechenergebnis“): **nicht bestätigt** für Z 2 (Schwellen entscheiden, ob die Gebühr des § 2 Abs 1 Z 3 anfällt, Fund 10).
* § 3 Abs 4 (Überweisung an die Agentur ändert keine Gebühr): bestätigt.
* § 5 Abs 5 bis 7 („Dokumentation und Verweis“): Abs 5 und 7 bestätigt, **Abs 6 nicht** (Fund 9).

Außerdem: ‚§ 3 modelliert Abs 1 bis 3‘ stimmt nicht (Funde 2 und 5); „andere Beträge“ (Fund 4); Lvwg-Suche (Fund 7). Die wiederholten Normabfragen (Vwgh, Justiz) ergeben wie angegeben 0.

Ohne Fund: `viertelstunden` samt Formel und Schranken, die Prozentsätze der Zeitlagen, die Stichtage 1. 7. 2010, 26. 10. 2022, 1. 7. 2017, 25. 1. 2003 und 3. 3. 2026, die Höhentabelle, `frage_zirben`.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `frage_birken` fragt nach Hängebirken, Antwort und Satz nennen die Moorbirke; Befund in `ForstG/Bewuchshoehe.lean` ebenso. |
| 2 | `trichinenZuschlag` hat die Eingabe `zugelassenesLabor` und gibt dann `none` (lit c). |
| 3 | Die Beträge der §§ 3 und 4 sind Eingabe (`Zuschlaege`, `verordnungszuschlaege` als Ausgangsbeträge); der Kopf nennt die ‚Kundmachung 2020‘. Am RIS nachgesehen (LVwG Tirol, Volltextsuche). |
| 4 | Satz zum Geltungsbeginn des § 3 berichtigt. |
| 5 | `verstossProbenZuschlag` (§ 3 Abs 1 Z 4); die Antwort zu `frage_probe_ohne_befund` nennt die verrechnete Arbeitszeit. Die Frage handelt von der Probe wegen eines Verdachts; § 1 Abs 3 steht in `anwendbar`. |
| 6 | `Baumart.andere` verlangt die Angabe, ob die Art forstlich ist; sonst `none`. |
| 7 | Kopf berichtigt: 0 Rechtssätze, 4 Entscheidungstexte des LVwG. |
| 8 | Als Lesart ausgewiesen (Annahme 7). |
| 9 | Annahme 8 und ‚Nicht modelliert‘ nennen § 5 Abs 1 und 6. |
| 10 | `hygiene31Erfasst` (§ 1 Abs 1 Z 2). |
| 11 | VwGH 2003/10/0278 im Kopf genannt, als Entscheidungstext ohne Rechtssatz; keine Regel zum Mischbestand daraus. |
| 12 | Befund als Rechenbeispiel bezeichnet. |

Prüfblatt: Die Zeilen zu § 1, § 3 und § 5 sind berichtigt.
