# Semantisches Review vom 11. Dezember 2026: StVO/Geschwindigkeit, Grenzen beidseitig, Gleichlauf mit FSG, Wertung Z 3

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 (besonders 3.2, Wertungen) und `PAKET.md` („Was du lieferst“, „Häufige Fehler“). Gegenstand: der Bereich `64a0b6f..HEAD` (Commits `8faf9d2` und `ac92595`, Zweig `fleet/stvo-geschwindigkeit-grenzen`):

* `AustrianLawLean/StVO/Geschwindigkeit.lean` (Kopf und alles ab `/-! ## Grenzen beidseitig`; ältere Definitionen, soweit die neue Prosa auf ihnen aufbaut),
* `AustrianLawLean/Fragen/Geschwindigkeit.lean` (neu),
* `site/befunde.md` (neuer Punkt, Zeile 289), `site/module.md` (eine Zeile), `stand.json`, `site/build.py` (`FRAGEN_GRUPPE["Geschwindigkeit"] = 6`), `AustrianLawLean.lean` (ein Import).

Nur Bericht: keine andere Datei geändert, kein Commit, kein Push.

## Gesamturteil: übernehmen mit Korrekturen an der Prosa

Der Code ist richtig. Alle Schwellen stimmen mit dem Gesetz überein, die Vergleiche sind richtig gerichtet, alle Grenzen sind beidseitig abgesichert. Die Wertung nach § 7 Abs 3 Z 3 FSG ist regelkonform eingeführt (`entziehungMitWertung`: Parameter vom Typ `Wertung` ohne Voreinstellung, eigener Ausgang `ErgebnisMitWertung.offen`). Alle wörtlichen Zitate aus Gesetz und Rechtsprechung stehen so im RIS. Die Fragen sind im Modell richtig beantwortet.

Die Mängel liegen in der Prosa. Die neuen Sätze über `entziehung` gelten nur unter Annahme 4: Dort ist die Wertung Z 3 stillschweigend verneint (`wertung_nein_ist_entziehung`). Die Überschrift auf der Startseite, zwei Kopf-Befunde und mehrere Docstrings lassen diese Annahme weg und behaupten dadurch etwas, das dem Gesetz (§ 7 Abs 3 Z 3 lit a, erste Variante), der eigenen Funktion `entziehungMitWertung` und dem eigenen Satz `anwendung_vwgh_2002_11_0135` widerspricht. Außerdem schreibt ein Docstring VwGH 2005/11/0023 eine Wertung zu, die im Rechtssatz nicht steht.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 3.

## Werkzeuge und Quellen

* **Gesetzestexte über das RIS-Gate** (`ris_gate.py tools/ris.py`): FSG § 7 (`NOR40236370`, Fassung 11. 12. 2026), FSG § 7 mit `--datum 2004-03-23` (`NOR40030439`), FSG § 26 (`NOR40277412`), FSG § 4 (`NOR40277333`). Die übrigen Normzitate (StVO §§ 2, 20, 99) hat `tools/zitate.py` über das Gate geprüft. Alle Normzitate wurden gefunden. Als „nicht gefunden“ meldet das Werkzeug nur die 16 Zitate aus Rechtssätzen und die Suchworte; es prüft nur NOR-Texte. Die Rechtssatzzitate habe ich von Hand verglichen (unten). Hinweis: `zitate.py` lief versehentlich zweimal.
* **Rechtsprechung über das Gate:** `judikatur "FSG 1997 §7" --gericht Vwgh --text` mit den Suchworten „Geschwindigkeitsüberschreitung besonders gefährliche Verhältnisse“ (2 Treffer: Ra 2020/11/0229, 2002/11/0135) und „Höchstgeschwindigkeit demonstrativ“ (3 Treffer: Ra 2024/11/0062, Ra 2018/11/0187, 2005/11/0023). Die Trefferzahlen im Kopf (Zeile 115–117) stimmen. Dazu `judikatur "FSG 1997 §26 Abs3" --gericht Vwgh --text`, Suchworte „bestimmte Tatsache“ (8 Treffer); dieselbe Abfrage mit „weitere bestimmte Tatsachen“ ergab 0 Treffer.
* **Lean:** `lake build AustrianLawLean.StVO.Geschwindigkeit AustrianLawLean.Fragen.Geschwindigkeit --wfail` grün. Die Gegenbeispiele unten habe ich in einer Testdatei unter `paket/tmp-review/` mit `decide` bewiesen (Verzeichnis danach gelöscht). Den ganzen Gate (Abschnitt 3.3) habe ich nicht laufen lassen.

## Was geprüft wurde und stimmt

* **Wortlaut, Gesetz:** § 7 Abs 3 Z 3 FSG heute (bis „um mehr als 90 km/h“) wörtlich. Fassung 2004: Die Schreibung „dass“ und das Fehlen von „sowie jedenfalls …“ stimmen. Die Fassung 2004 hatte auch keine Gliederung in lit a bis e und nannte Überholverbote und Geisterfahrt im selben Satz; der Kopf behauptet aber nur die Gleichheit des „ersten Teils“, das ist richtig. § 7 Abs 3 Z 4, § 26 Abs 2a und Abs 3 (Z 1, Z 2, Satz 2), § 4 Abs 3 und Abs 6 Z 2 wörtlich.
* **Wortlaut, Rechtsprechung:** Alle Zitate stehen wörtlich im RIS:
  * VwGH 2005/11/0023 (X01) mit vier Zitaten,
  * 2002/11/0135 (X01): „im Gegensatz zu der …“, „wird verwirklicht, wenn …“, „rund die doppelte der im Ortsgebiet zulässigen“,
  * Ra 2018/11/0187 (L04), beide Zitate samt Auslassungen,
  * Ra 2024/11/0062: Die ECLI endet im RIS auf `.L01`, die Dokumentnummer auf `L02`; der Kopf folgt der ECLI, das ist richtig.

  Kennzeichnung: Ra 2024/11/0062 betrifft einen „Wheelie“, keine Geschwindigkeitsüberschreitung; der Kopf sagt das. Ra 2018/11/0187 überträgt die alte Judikatur ausdrücklich nur auf die Rechtslage nach BGBl. I Nr. 117/2010. Die Übertragung auf die heutige „jedenfalls“-Fassung ist deshalb zu Recht als **Lesart** gekennzeichnet. `anwendung_vwgh_2002_11_0135` ist als **Anwendung** gekennzeichnet.
* **Schwellen und Vergleiche** (Achse 1):
  * „mehr als“ ist überall als `<` umgesetzt.
  * Die Werte von `schwelle2e` (40/50), `schwelle2f` (60/70) und `schwelleZ3` (80/90) stimmen mit § 99 Abs 2e und 2f StVO, § 7 Abs 3 Z 4, § 26 Abs 3 Z 2 und § 7 Abs 3 Z 3 lit a FSG überein; die Probezeit-Schwellen 20/40 mit § 4 Abs 6 Z 2.
  * Die Sätze `strafstufe_grenzen_*`, `entziehung_grenzen_*` und `probezeit_grenzen` liegen genau auf den Grenzen. Die Sätze `strafstufe_abs2f_gdw`, `mindestens_abs2e_gdw`, `mindestens_abs2d_gdw` und `keine_strafstufe_gdw` gelten für jede Überschreitung.
* **Richtungstest** (Achse 2):
  * `mehr_ueberschreitung_nie_mildere_stufe` (u₁ ≤ u₂ → Rang u₁ ≤ Rang u₂, „nie milder“),
  * `schneller_nie_kuerzer` (m₁ ≤ m₂),
  * `vorgeschichte_nie_kuerzer` (keine ≤ unqualifiziert ≤ qualifiziert),
  * `messung_nie_kuerzer` (ungemessen ≤ gemessen).

  Alle vier sind richtig gerichtet; die Hypothesen der ersten zwei (kein Alkohol, keine frühere Z 3) stehen im Docstring. `wiederholung_z3_grenze_des_modells` zeigt ehrlich, warum ohne diese Hypothesen nichts folgt.
* **Wertungsregel** (AGENTS.md 3.2):
  * `entziehungMitWertung` hat keine Voreinstellung und einen eigenen Offen-Ausgang.
  * Ein bestimmtes Ergebnis bleibt bei jeder Entscheidung gleich (`offen_fest_bleibt`).
  * Den Vorrang von Z 3 vor § 26 Abs 3 deckt der Wortlaut: „sofern die Übertretung nicht geeignet war, besonders gefährliche Verhältnisse herbeizuführen … (§ 7 Abs. 3 Z 3)“.
  * Die Voreinstellung `technischGemessen := true` (schon vorher vorhanden) ist eine Tatsache, keine Wertung. Sie wirkt zur strengeren Seite.
* **Fragen:** Alle sechs beginnen mit Ja, Nein oder Offen. Wo die Wertung entschieden ist, nennen sie die Annahme („wenn keine besonderen Umstände … dazukommen“). Alle Antworten stimmen mit den Sätzen. Rechenprobe: 90 − 50 = 40 (kein Z 4), 71 − 30 = 41, 180 − 130 = 50, 201 − 130 = 71, 225 − 130 = 95, 140 − 100 = 40, 141 − 100 = 41.
* **Nebendateien:**
  * In `stand.json` sind § 2 StVO (`NOR40276985`), die Fassung 2004 als `historisch` und die Judikatur-Abfrage `FSG 1997 §7 Abs3 Z3` eingetragen.
  * Alle Satznamen in `site/module.md` existieren.
  * Der `FRAGEN_GRUPPE`-Eintrag passt zu den Nachbarn (`Unfall`, `Lenkberechtigung`: 6).

## Klasse 1: verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: direkte sachliche Widersprüche

1. **„Führerschein weg nur mit § 99 Abs 2e oder 2f StVO“** (`site/befunde.md:289`, Überschrift und erster Satz; gleich im Kopf `StVO/Geschwindigkeit.lean:140–142`, `entziehung_nur_mit_abs2e`).
   * **Behauptung:** „Jede Entziehung, die das Modell aus einer Geschwindigkeitsüberschreitung ableitet, trifft mit der Strafstufe des § 99 Abs 2e oder 2f StVO zusammen“; im Kopf zusätzlich „nie mit Abs 2d oder 3 lit a“.
   * **Tatsächlich:** `entziehung_nur_mit_abs2e` (Zeile 455–460) spricht nur über `entziehung`, also mit verneinter Wertung Z 3 (Annahme 4). Das Modell selbst leitet mit `entziehungMitWertung` und `.ja` auch unterhalb von Abs 2e eine Entziehung ab.
   * **Gegenbeispiel (geprüft):** `entziehungMitWertung .ortsgebiet 35 {} .ja = .fest (.dauer (.mindestens 6))` bei `strafstufe .ortsgebiet 35 = .abs2d`.
   * **Gesetz:** § 7 Abs 3 Z 3 lit a FSG nennt „erhebliche Überschreitungen der jeweils zulässigen Höchstgeschwindigkeit vor Schulen, Kindergärten und vergleichbaren Einrichtungen sowie auf Schutzwegen oder Radfahrerüberfahrten“ ohne Zahl. Dann gilt § 26 Abs 2a (mindestens sechs Monate), auch wenn nur Abs 2d StVO verwirklicht ist.
   * **Widerspruch im selben Punkt:** `site/befunde.md` sagt einen Satz später selbst, unterhalb von 80 km/h könnten es „mindestens sechs“ Monate sein. Das schließt 31 bis 40 km/h im Ortsgebiet ein (Abs 2d).
   * **Vorschlag:** Die Annahme in Überschrift und Satz aufnehmen („Ohne besondere Umstände nach § 7 Abs 3 Z 3 FSG …“ bzw. „die `entziehung` ableitet (Annahme 4)“). Daneben ein Gegenbeispielsatz mit `.ja`, wie oben.

2. **„Ohne technisches Hilfsmittel erst ab 81 km/h“ / „erst ab 91 km/h“** (Docstrings `entziehung_grenzen_ortsgebiet`, `StVO/Geschwindigkeit.lean:380–382`, und `entziehung_grenzen_ausserhalb`, Zeile 394–395).
   * **Tatsächlich:** Bewiesen ist das nur für `entziehung` (Annahme 4).
   * **Widerspruch zur Rechtsprechung:** Der Kopf zitiert VwGH 2002/11/0135 selbst: Für Z 3 ist es „auch nicht wesentlich, ob die Überschreitung der Geschwindigkeit mit einem technischen Hilfsmittel gemessen wurde“; bei rund 50 km/h zu schnell im Ortsgebiet mit Hauseinfahrten ist Z 3 verwirklicht.
   * **Widerspruch zum eigenen Modell:** `anwendung_vwgh_2002_11_0135`, zweite Aussage: `entziehungMitWertung .ortsgebiet 50 { technischGemessen := false } .ja = .fest (.dauer (.mindestens 6))`. Ebenso die Frage `frage_geschaetzt_hauseinfahrten`.
   * **Vorschlag:** „Ohne technisches Hilfsmittel und ohne Umstände nach Z 3 (Annahme 4) erst ab 81 km/h“.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

3. **Aufzählung der offenen Ergebnisse unvollständig** (Kopf-Befund `StVO/Geschwindigkeit.lean:151–155`).
   * **Behauptung:** Bis zur „jedenfalls“-Schwelle bleibt offen, „ob es einen Monat (oder keine Entziehung) oder mindestens sechs Monate gibt“.
   * **Tatsächlich:** Bei technischer Messung und 61 bis 80 km/h im Ortsgebiet bzw. 71 bis 90 km/h außerhalb ist die eine Seite „mindestens drei Monate“.
   * **Gegenbeispiel (geprüft):** `entziehungMitWertung .ortsgebiet 70 {} .offen = .offen (.dauer (.mindestens 3)) (.dauer (.mindestens 6))`.
   * `site/befunde.md:289` zählt richtig auf („keine Entziehung, einen Monat oder mindestens drei Monate … oder mindestens sechs“). Vorschlag: den Kopf daran angleichen.

4. **„Bei der ersten Übertretung ohne Alkohol bedeutet Abs 2e genau einen Monat …“** (Kopf-Befund `StVO/Geschwindigkeit.lean:143–145`, `erstmalig_dauer_gdw`).
   * **Tatsächlich:** `erstmalig_dauer_gdw` (Zeile 489–492) ist nur für `{}` bewiesen, also für die Voreinstellung `technischGemessen := true`, und für `entziehung` (Annahme 4). Der Docstring des Satzes sagt „technisch gemessen“, der Befund nicht.
   * **Gegenbeispiel (geprüft):** `strafstufe .ortsgebiet 41 = .abs2e`, aber `entziehung .ortsgebiet 41 { technischGemessen := false } = .keineBestimmteTatsache`.
   * Der vorangehende Satz „Ist technisch gemessen, gilt auch die Umkehrung“ trägt die Bedingung nicht in den nächsten Satz. Vorschlag: „Bei der ersten, technisch gemessenen Übertretung ohne Alkohol (und ohne Umstände nach Z 3) …“.

5. **Annahme 4 fehlt dort, wo der Leser das Ergebnis liest** (AGENTS.md 3.2: „Wer eine Wertung entscheidet, nennt die Annahme dort, wo der Leser das Ergebnis liest“).
   * **Betroffene Docstrings:** `entziehung_nur_mit_abs2e` (Zeile 451–454, „für jede Überschreitung und alle Umstände“), `gemessen_entziehung_gdw` (462–464, „genau dann“), `erstmalig_dauer_gdw` (485–488), `schneller_nie_kuerzer` (529–533), `vorgeschichte_nie_kuerzer` (557–560) und `messung_nie_kuerzer` (572–574). Keiner nennt die Annahme, obwohl alle über `entziehung` sprechen; dort ist die Wertung nach § 7 Abs 3 Z 3 unterhalb der „jedenfalls“-Schwelle verneint (`wertung_nein_ist_entziehung`).
   * **Besonders irreführend:** „alle Umstände“ in `entziehung_nur_mit_abs2e`. Gemeint sind die Felder von `Umstaende`. Dort gibt es gerade kein Feld für die Umstände der Z 3 (Schule, Schutzweg, Hauseinfahrten), und für diese gilt die Aussage nicht (Fund 1).
   * **Zu `schneller_nie_kuerzer`:** Bei fester Wertung `.ja` stimmt die Aussage auch, weil `entziehungZ3` nicht von der Überschreitung abhängt. Bewiesen ist das aber nicht.
   * **Vorschlag:** In jedem dieser Docstrings „(Modell `entziehung`, Annahme 4: Wertung Z 3 verneint)“ ergänzen.

6. **`anwendung_vwgh_2005_11_0023`: „Dämmerung allein kein Umstand nach Z 3 (Wertung `nein`)“** (`StVO/Geschwindigkeit.lean:692–696`). Der Docstring schreibt der Entscheidung eine Wertung zu, die der zitierte Rechtssatz (X01) nicht enthält.
   * **Was im Rechtssatz steht:**
     * Die Behörde „führt zur Begründung der nach § 7 Abs. 3 Z. 3 FSG 1997 erforderlichen Umstände lediglich die zur Tatzeit eingetretene Dämmerung ins Treffen“.
     * Nach der Zeugenaussage waren Fahrbahn und Sicht gut.
     * Dann folgt nur ein Konjunktiv: „Hätte der Bf ausschließlich die zulässige Höchstgeschwindigkeit um 53 km/h überschritten, … aber die Tatbestandsvoraussetzungen des § 7 Abs. 3 Z. 3 FSG 1997 nicht erfüllt, so wäre sein Verhalten gegebenenfalls nur unter § 7 Abs. 3 Z. 4 FSG 1997 zu subsumieren.“
   * **Art der Aufhebung:** Die Normenzeile nennt „VwGG §42 Abs2 Z3 litb; VwGG §42 Abs2 Z3 litc“. Das ist eine Aufhebung wegen Verletzung von Verfahrensvorschriften (ergänzungsbedürftiger Sachverhalt), keine Entscheidung, dass Z 3 nicht vorliegt.
   * **Folge:** Die Wertung `.nein` ist eine Annahme des Modells für die Anwendung. Sie ist nicht in der Entscheidung getroffen worden (Wortlauttreue, AGENTS.md 3.2).
   * **Einschränkung:** Den Entscheidungstext (JWT) habe ich nicht gelesen. Steht die Aussage dort, braucht sie ein wörtliches Zitat; sonst als Annahme oder Lesart kennzeichnen. Etwa: „Mit der Wertung `nein` (Annahme; der VwGH hob wegen Verfahrensmängeln auf und nennt die Folge nach Z 4 nur im Konjunktiv) …“.

## Klasse 4: kleinere Unschärfen

7. **`frage_dreissiger_zone`** (`Fragen/Geschwindigkeit.lean:27–28`): Die Frage „Was droht?“ ist keine Ja/Nein-Frage, die Antwort beginnt aber mit „Ja, die Lenkberechtigung ist für einen Monat zu entziehen“. Vorschlag: „Ist der Führerschein weg?“.

8. **`wertung_gleichgueltig_ueber_jedenfalls`** (`StVO/Geschwindigkeit.lean:631–634`) heißt „**Satz**“, ist aber der erste Zweig der Definition `entziehungMitWertung`; der Beweis ist `simp [entziehungMitWertung, h]`. Nach PAKET.md („Sätze, die nur eine Definition entfalten“) sollte er „ausgewiesen“ heißen, wie `wertung_nein_ist_entziehung` zwei Sätze weiter.

9. **`entziehungMitWertung` ohne Überschreitung** (Zeile 616–624 und `geschwindigkeit_allein_entscheidet_nicht`, Zeile 661–664).
   * **Was das Modell ausgibt (geprüft):** `entziehungMitWertung .ortsgebiet 0 {} .ja = .fest (.dauer (.mindestens 6))`, während `strafstufe .ortsgebiet 0 = .keineUeberschreitung`. Mit `.offen` ist das Ergebnis bei u = 0 `.offen .keineBestimmteTatsache (.dauer (.mindestens 6))`.
   * **Was die Prosa sagt:** Der Docstring spricht von einer „Entziehung wegen Geschwindigkeitsüberschreitung“, bei der „die Überschreitung samt ihren Umständen“ gewertet wird. Der Befund sagt „für jede Überschreitung bis dorthin“. Der Satz `geschwindigkeit_allein_entscheidet_nicht` gilt aber auch für u = 0, denn er hat nur die Hypothese `u ≤ schwelleZ3 s`.
   * **Einordnung:** Z 3 kann zwar aus anderen Übertretungen folgen, das ist aber nicht Gegenstand dieses Modells.
   * **Vorschlag:** die Hypothese `0 < u` in `geschwindigkeit_allein_entscheidet_nicht`, oder in `entziehungMitWertung` bei `u = 0` immer `.fest (entziehung s u umst)`, oder ein Satz im Docstring.

## Nicht geprüft

* **Fassung, auf die sich VwGH 2002/11/0135 bezieht** („zur Fassung `NOR40030439`“, Frage: „zur Fassung von 2004“). Der VwGH prüfte 2004 einen Bescheid aus dem Jahr 2002 (Geschäftszahl). Ob am Tag des Bescheids schon `NOR40030439` galt, habe ich nicht abgefragt. Für Z 3 ändert das nichts, denn die Fassung 2004 hat denselben ersten Teil.
* **`anwendung_vwgh_2005_11_0023`, zweite Aussage:** Mit früherer Übertretung nach Z 3 binnen vier Jahren und Wertung `nein` bleibt es beim fixen Monat. Das ist Rechenergebnis des Modells nach dem Wortlaut des § 26 Abs 3 („erstmaligen Begehung einer in § 7 Abs. 3 Z 4 genannten Übertretung“). Eine Entscheidung zur festen Dauer neben einer weiteren bestimmten Tatsache habe ich nicht gefunden: Der Stammrechtssatz 2006/11/0273 sagt nur allgemein, dass bei der fixen Dauer nach § 26 Abs 3 „die Wertung der bestimmten Tatsache tatsächlich zu entfallen hat“. Kein Fund, aber ein Kandidat für eine gezielte Suche.
* **VwGH Ra 2025/11/0097 und Ra 2025/11/0054:** Beide standen schon vor dem geprüften Bereich im Kopf und wurden nicht erneut gelesen.
* **Ganzer Gate** (`verify/check_sources.sh`, `Axioms.lean`, `check_links.sh`): nicht ausgeführt. Gebaut wurden nur die zwei Module.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 2) „Führerschein weg nur mit § 99 Abs 2e oder 2f StVO“ | Befund im Dateikopf und in `site/befunde.md` auf „ohne besondere Umstände (Annahme 4)“ eingeschränkt, mit Hinweis, dass mit Umständen nach Z 3 auch bei Abs 2d mindestens sechs Monate möglich sind (`entziehungMitWertung`); der Widerspruch im Befund der Startseite ist damit aufgelöst. |
| 2 (Klasse 2) „ohne technisches Hilfsmittel erst ab 81 / 91 km/h“ | Docstrings von `entziehung_grenzen_ortsgebiet` und `entziehung_grenzen_ausserhalb` auf „nach `entziehung` (Annahme 4)“ eingeschränkt, Verweis auf `anwendung_vwgh_2002_11_0135`. |
| 3 (Klasse 3) „mindestens drei Monate“ fehlt | Befund `geschwindigkeit_allein_entscheidet_nicht` im Kopf nennt jetzt keine Entziehung, einen Monat, mindestens drei oder mindestens sechs Monate. |
| 4 (Klasse 3) „technisch gemessen“ fehlt | Befund im Kopf: „Bei der ersten Übertretung ohne Alkohol, technisch gemessen und unter Annahme 4 …“. |
| 5 (Klasse 3) Annahme 4 fehlt in sechs Docstrings | In allen sechs Docstrings ergänzt; „alle Umstände“ in `entziehung_nur_mit_abs2e` durch „alle Felder von `Umstaende`“ ersetzt und auf `entziehungMitWertung` mit `ja` verwiesen. Die Aussage von `schneller_nie_kuerzer` für die Wertung `ja` ist nicht bewiesen und wird nicht behauptet. |
| 6 (Klasse 3) Wertung `nein` der Entscheidung zugeschrieben | Docstring von `anwendung_vwgh_2005_11_0023` umgeschrieben: Der Rechtssatz entscheidet die Wertung nicht, er rechnet bedingt („gegebenenfalls nur unter § 7 Abs. 3 Z. 4 FSG 1997 zu subsumieren“, wörtlich zitiert); `nein` ist diese Bedingung. |
| 7 (Klasse 4) „Was droht?“ mit Antwort „Ja“ | Frage lautet jetzt „Ist der Führerschein weg?“, mit den Annahmen (erstes Mal, nüchtern). |
| 8 (Klasse 4) `wertung_gleichgueltig_ueber_jedenfalls` | Als „Ausgewiesen“ gekennzeichnet. |
| 9 (Klasse 4) u = 0 | `geschwindigkeit_allein_entscheidet_nicht` hat die Annahme `0 < u`, Docstring und Befund sagen „von 1 bis 80 km/h“; der Docstring von `entziehungMitWertung` erklärt, dass die Wertung bei u = 0 nur ein anderes Verhalten betreffen kann (nicht modelliert). |
| Nicht geprüft: Fassung zu VwGH 2002/11/0135 | Kopf und Fragen sagen nicht mehr „zur Fassung `NOR40030439`“, sondern nur, dass am Tag der Entscheidung (Fassung `NOR40030439`) Z 3 noch keine „jedenfalls“-Schwelle hatte. |

Danach: beide Module mit `--wfail` gebaut, ganzer Gate erneut gelaufen (siehe PR-Text).
