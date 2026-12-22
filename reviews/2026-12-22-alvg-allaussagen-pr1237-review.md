# Review PR #1237: AlVG-Allaussagen (§§ 20–25, 29–30, 35–37, 41–43a, 49–55, 82)

Zweiter Leser, nur lesend (Worktree `~/p/austrian-law-lean-p1237`, `origin/main...HEAD`, 34 Dateien). Nichts geändert, kein Gate, kein Vollbau.

**Ergebnis:** K1: 0 · K2: 5 (davon 3 aus Grundmodulen, schon vor dem PR) · K3: 3 · K4: 5.
**Vor dem Merge:** Befund 6 (`stellen.py` rot), 1 und 2 (zu weite Aussagen). Der Rest kann im selben Zug oder danach kommen.

## Geprüft und grün
* `lake build --wfail` aller neuen und geänderten Module samt Fragen: 70 Jobs, ok.
* `tools/zitate.py --offline`: ok (3 Dokumente ohne Text im Zwischenspeicher). `verify/kernlogik.py`: ok, die 2 Warnungen betreffen andere Module.
* `tools/hinweise.py`: 0 Fehler, 4 Hinweise (kein eigener Befund; `rechtssatz-datum` RS0050739 ist ein Fehlalarm, das Datum gehört zum VwGH-Zitat dahinter).
* `stand/AlVG-1977-10008407.json`: Die 18 „gelöschten“ Zeilen bekamen nur ein Komma beim Anhängen; dazu `notiz`/`bekannt` für NOR40280221 und NOR40269908. Unbedenklich.
* `site/build.py`, `site/module.md`, `AustrianLawLean.lean`: nur Ergänzungen, passen.

## Befunde

### K2

**1. § 25: Ersatzpflicht „ja“ ohne die Dreijahresgrenze.**
`Fragen/RueckforderungAllaussagen.lean:14-19`, `AlVG/RueckforderungAllaussagen.lean:15-19`, `site/befunde.md:543`.
§ 25 Abs 6 Satz 1: „Eine Verpflichtung zum Ersatz des unberechtigt Empfangenen einschließlich der Aberkennung des Anspruches auf Arbeitslosengeld gemäß Abs. 2 besteht nur, wenn eine solche innerhalb von drei Jahren nach dem jeweiligen Leistungszeitraum verfügt wird.“
Antwort und Befund sagen `ja`, sobald Maßnahme und Tatbestand vorliegen. Die Eingabe der Funktion kennt die Frist nicht. Ein Leser hält auch eine zu spät verfügte Rückforderung für geschuldet.
Vorschlag: an allen drei Stellen „ohne die Frist des § 25 Abs 6 (drei Jahre, Satz 4 Verlängerung), die hier nicht geprüft ist“; in der Frage zusätzlich als Annahme „innerhalb der Frist verfügt“.

**2. § 42: Befund über Jahre vor 2005 aus der heutigen Fassung.**
`AlVG/KrankenversicherungLeistungsbezugAllaussagen.lean:21-22, 54-55, 144` (dazu `beitragssatz_vor_2005`), `Fragen/KrankenversicherungLeistungsbezugAllaussagen.lean:25`, `site/befunde.md:542`.
§ 42 Abs 5 Satz 1: „Abweichend von Abs. 1 beträgt der Beitrag zur Krankenversicherung in den Jahren 2005 bis 2007 7,5 vH und ab dem Jahr 2008 7,65 vH“; Abs 1 nennt heute 7,55 vH.
„Nicht monoton“, „2005 bis 2007 niedriger als davor“ und „jedes Jahr vor 2005 7,55“ setzen voraus, dass der heutige Abs 1 vor 2005 galt. Das steht nirgends; das Grundmodul rechnet nur so (`beitragssatz`, `jahr < 2005 → 755`).
Vorschlag: Befund auf „2005 bis 2007: 7,5; ab 2008: 7,65“ beschränken und die Werte vor 2005 als Modellverhalten ohne Aussage über das damalige Recht bezeichnen; `site/befunde.md` entsprechend.

**3. § 23 Abs 6: `uebergang` zieht die Beiträge vom Gewährten ab** (schon vorher; `AlVG/Pensionsleistungen.lean:218-222`). Siehe Punkt 4 b.

**4. § 25 Abs 3: falsche Angaben ohne Vorsatz ergeben `false`** (schon vorher; `AlVG/Rueckforderung.lean`, `drittePersonErsatzMoeglich`). Siehe Punkt 4 d.

**5. § 53 Abs 3: `nein` für Angehörige, `offen` für sonstige Dritte** (schon vorher; `AlVG/KontrollmeldungAuszahlung.lean:479-483`). Siehe Punkt 4 e.

### K3

**6. `tools/stellen.py` ist mit diesem Branch rot: 27 Fehler** (16 `Altersteilzeit82Allaussagen.lean`, 11 `LeistungshoeheAllaussagen.lean`).
`…:79: Kurzform 'art7p82/abs1', aber der Kopf nennt 0 Gesetzesnummern; Schlüssel mit Gesetzesnummer schreiben`.
AGENTS.md führt `python3 tools/stellen.py` unter den Prüfungen. Die CI (`build`) ist grün, deckt das also offenbar nicht ab. Der PR-Text („Die Prüfungen … sind auf diesem Stand grün“) trifft dafür nicht zu.
Vorschlag: in beiden Modulköpfen in der Fassungszeile ``(AlVG, Gesetzesnummer `10008407`)`` ergänzen. Im Speicher nachgestellt: dann 0 Fehler, 0 Warnungen.

**7. VwGH Ra 2025/08/0044 ist offline nicht belegbar.**
`AlVG/Rueckforderung.lean:64`: Zitat »die ersten beiden Tatbestände bei Vorliegen eines bedingten Vorsatzes verwirklicht werden«, ECLI:AT:VWGH:2025:RA2025080044.L01, 20. 8. 2025.
Weder `.ris-cache` des Worktrees noch der von main enthält die Entscheidung; `hinweise.py` meldet „1 nicht prüfbar“. Darauf stützen sich eine neue Spannung, ein Doc-Kommentar, eine Annahme und eine Frage.
Vorschlag: vor dem Merge am RIS abrufen und Wortlaut, Datum, ECLI und den Bezug „Stammrechtssatz wie Ra 2020/08/0177“ prüfen.

**8. `rang` ist nicht festgenagelt** (`AlVG/LeistungshoeheAllaussagen.lean:344-362`).
Mutation: 4 von 5 Mutanten von `rang` überleben. `dauerstufe_mono_ende` bleibt wahr, wenn zwei Stufen denselben Rang haben, sagt dann aber weniger.
Vorschlag: `example : rang .unterVierMonate < rang .abVierMonate ∧ rang .abVierMonate < rang .abZwoelfMonate := by decide`.
Die übrigen eigenen Definitionen: `PensionsleistungenAllaussagen` 10/10, `Pflegekarenzversicherung…` 8/8 gültige Mutanten getötet.

### K4

**9. Ausgewiesene Entfaltungen stehen als Befunde.** AGENTS.md: nicht als Schlüsselsatz in Befunden.
`Altersteilzeit82…`: `abs1_fenster_alle_tage`, `abs2_ja_gdw`, `covid_zeitraum_alle_tage`, `covid_zeitraum_747`; `KV…`: `abgeltungstage_null_gdw`; `Notstandshilfe…`: `fortbezug_ausserhalb_hat_vorrang` (auch als eigener Befund, Z. 39); `Pensionsleistungen…`: `korridor_ja_gdw`, `zuerkennung_ohne_wartezeit_nein`, `vorschuss_ja_gdw`, `uebergang_hoechstens_ohne_kv` (Z. 13-49, doppelt zudem fast `uebergang_hoechstens` des Grundmoduls); `Pflegekarenz…`: `abs2_abs4_gleicher_bereich`, `versorgung_gdw`, `ruhegenussfaehig_nie_nein`, `ruhegenussfaehig_offen_gdw`, `beitrag_mono`, `bundGesamt_mono`; `Rueckforderung…`: `ersatz_ohne_massnahme`, `rueckforderungsBetrag_le`, `dritte_gdw` (Z. 11 sagt selbst, sie „zählen nicht als Befund“). Die Modultabelle ist davon frei.

**10. `site/befunde.md:541`: „Beiträge der §§ 29 und 30“.** Die Rundungssätze summieren nur KV und PV (`bundGesamt`, § 29). Vorschlag: „der Kranken- und Pensionsversicherung nach § 29“.

**11. `AlVG/NotstandshilfeEinkommenAllaussagen.lean:135`** spricht von „im EStG-Einkommen enthaltenem Bezug“; Z. 35 und die neue Wortlautfrage sagen, die steuerfreie Unfallrente stehe dort gerade nicht. Vorschlag: „in der Summe enthaltener Bezug“.

**12. § 25 Abs 2 Satz 2: Zählfenster fehlt** (`Fragen/RueckforderungAllaussagen.lean:28-33`, `…Allaussagen.lean:21-23`). „für jede weitere Betretung bis zum Erwerb einer neuen Anwartschaft für acht Wochen“. Die Antwort „nicht kürzer“ bleibt richtig; die Zählung seit der letzten Anwartschaft (Annahme des Grundmoduls) sollte dabeistehen.

**13. `Fragen/KontrollmeldungAllaussagen.lean:40-41`** ist eine Wann-Frage, die Antwort beginnt nicht mit Ja, Nein oder Offen. Vorschlag: auf „Wird … für November noch im November ausgezahlt?“ → „Nein, …“ umstellen.

## Module

| Modul (`…Allaussagen`) | Ergebnis |
|---|---|
| Leistungshoehe (§§ 20, 21a) | Sätze tragen; Satzbau-Lesart zum Fünffachen am Wortlaut (§ 20 Abs 6 Satz 2 und 3) gedeckt und benannt. Befunde 6, 8 |
| Pensionsleistungen (§§ 22, 23) | ok bis auf 3, 9; `korridor_grenzen` hat eine überflüssige Hypothese |
| Rueckforderung (§§ 24, 25) | 1, 4, 7, 9, 12 |
| Pflegekarenzversicherung (§§ 29, 30) | ok; 9, 10 |
| NotstandshilfeEinkommen (§§ 35–37) | Lesart Unfallrente am Wortlaut vertretbar und benannt (§ 3 Abs 1 Z 4 lit c EStG im Zwischenspeicher geprüft); 9, 11 |
| KrankenversicherungLeistungsbezug (§§ 41–43a) | Rechnungen ok; 2, 9 |
| KontrollmeldungAuszahlung (§§ 49–55) | ok; 5, 13. „zwischen“ (62 Tage) ist als Lesart genannt |
| Altersteilzeit82 (§ 82) | Sätze tragen; 6, 9 |

Keine Doppelung mit `AltersteilzeitgeldAllaussagen` gefunden (dort §§ 27, 28; nicht Satz für Satz verglichen).

## Punkt 4: die fünf offenen Fragen
Keine blockiert den PR; alle betreffen Grundmodule. Empfehlung: eigener kleiner PR.

**a) `neueBerechnungBlockzeit`: `offen` lassen.**
§ 82 Abs 7 Satz 4: „… ist auf Blockzeitvereinbarungen anzuwenden, deren Laufzeit nach dem 31. Oktober 2026 beginnt.“ Satz 5: „Besteht der Anspruch auf Altersteilzeitgeld erst nach Beginn der Laufzeit, so richtet sich die Berechnung des Lohnausgleiches nach dem Zeitpunkt des Anspruchsbeginns.“
Für die Neufassung spricht: Bei Laufzeit nach dem 31. 10. 2026 gilt sie ohnehin, Satz 5 hätte beim Lohnausgleich sonst wenig Inhalt. Dagegen: Satz 4 begrenzt den Anwendungsbereich ausdrücklich. § 79 Abs 194 Satz 2 ist gleich gebaut, und `Inkrafttreten79.neueBerechnung194` lässt denselben Fall offen. Nur das Redundanzargument in die Spannung aufnehmen. Kein CORRECTIONS-Eintrag.

**b) `uebergang`: Abzug streichen** (`min gewaehrt nachzuzahlen`).
§ 23 Abs 6 Satz 1: „… in der Höhe der von der regionalen Geschäftsstelle gewährten Leistung, mit Ausnahme der Krankenversicherungsbeiträge, …“. Die Beiträge gehen nicht über; Abs 7 regelt sie getrennt (Erstattung aus dem Rückerstatteten). Wer als `gewaehrt` die gewährte Leistung eingibt, bekommt heute zu wenig. Alternative ohne Ergebnisänderung: Parameter in `gewaehrtEinschliesslichBeitraege` umbenennen.
Aufrufer: `Pensionsleistungen.lean:348-355` (Beispiele, `uebergang_hoechstens`), `PensionsleistungenAllaussagen.lean:260-290` und Befunde Z. 24, 49. Keine Frage. Mit CORRECTIONS.md.

**c) `erstattungKrankenversicherung`: Satz in Hundertstel Prozent** (`(rueckerstattet * satz, 10000)`, 765 = 7,65 vH).
§ 23 Abs 7 verweist auf den Prozentsatz nach § 42 Abs 1 iVm Abs 5: heute 7,65 vH. Ab 2027 laut `stand/` ebenfalls 7,65 vH (nicht nachgeprüft). Aufrufer: `Pensionsleistungen.lean:343-344`, `PensionsleistungenAllaussagen.lean:283-290`. Keine Frage. CORRECTIONS.md kurz, weil sich die Einheit eines veröffentlichten Parameters ändert.

**d) § 25 Abs 3: falsche Angaben ohne Vorsatz oder grobe Fahrlässigkeit → `offen`.**
„… eine ihr … obliegende Anzeige vorsätzlich oder aus grober Fahrlässigkeit unterlassen oder falsche Angaben gemacht und hiedurch einen unberechtigten Bezug verursacht hat, kann sie zum Ersatz verpflichtet werden.“ Ob das Verschuldensmerkmal auch die falschen Angaben erfasst, lässt der Satzbau offen. Dazu `anzeigeUnterlassenOderFalsch` in zwei Eingaben teilen, Ergebnis `Wertung`; Unterlassen ohne Verschulden bleibt `nein`.
Aufrufer: Beispiele in `Rueckforderung.lean`, `dritte_vorsatz_oder_grobe_gleich`, `dritte_gdw`, Befund Z. 28. Mit CORRECTIONS.md.

**e) `auszahlungAnDritten`: als „Ermächtigung nach Abs 3“ definieren, `sonstiger => .nein`.**
§ 53 Abs 3: „Ist der Bezugsberechtigte trunksüchtig oder rauschgiftsüchtig, so kann die Leistung verläßlichen Familienangehörigen oder der Aufenthaltsgemeinde zur Verwendung für den Bezugsberechtigten ausgezahlt werden.“
Unter dieser Bedeutung sind alle `nein` richtig und kein Verbot: Abs 3 ermächtigt dann eben nicht; andere Gründe (Abs 1, 2) sind nicht erfasst, das in den Docstring. Aufrufer: `dritte_beispiele`, `dritte_familie_nein_schlaegt_offen`, `dritte_sonstige_offen` (umkehren), `dritte_gemeinde_verlaesslichkeit_egal`; keine Frage. Mit CORRECTIONS.md (`offen` → `nein`).

## Nicht geprüft
* VwGH Ra 2025/08/0044 und Ra 2020/08/0177 (Befund 7).
* NOR40280221 und NOR40269908 (nicht im Zwischenspeicher): die Aussagen zu §§ 22 und 42 ab 2027, auch „nennt in Abs 1 weiter 7,65 vH“ (merkwürdiges „weiter“, der heutige Abs 1 nennt 7,55).
* Gate, Vollbau, Links, Seitengröße, Negativkontrollen.
* Die mitgelieferten `reviews/*` nur als Darstellung, nicht nachgeprüft. Mutationszahlen der Beitragenden nicht nachgerechnet.
* Fragen: an den Sätzen und am Normtext gelesen; Zahlen durch den Bau (`decide`) gedeckt, nicht alle von Hand nachgerechnet.

## Behebung

22. Dezember 2026. Jeder Befund wurde zuerst am Normtext bzw. an den abgerufenen Dokumenten geprüft; alle tragen.

1. Frist des § 25 Abs 6 als nicht geprüft benannt (Modulkopf, Frage mit Annahme ‚innerhalb der Frist verfügt‘, `site/befunde.md`).
2. Befund auf 2005 bis 2007 (7,5) und ab 2008 (7,65) beschränkt, neuer Satz `beitragssatz_2005_bis_2007`; Werte vor 2005 als Modellverhalten bezeichnet (Allaussagen, Grundmodul, Frage, `site/befunde.md`).
3. `uebergang`: Abzug bleibt, Eingabe heißt `gewaehrtEinschliesslichBeitraege`, Lesart im Kopf; kein Ergebnis ändert sich.
4. `drittePersonErsatzMoeglich`: Eingaben geteilt, Ergebnis `Wertung`, falsche Angaben ohne Verschulden `offen`; `CORRECTIONS.md`.
5. `auszahlungAnDritten`: Ermächtigung nach § 53 Abs 3, sonstiger Dritter `nein`; `CORRECTIONS.md`.
6. Gesetzesnummer in beide Köpfe; `tools/stellen.py` 0 Fehler.
7. Am 22. Dezember 2026 vom RIS abgerufen: Ra 2025/08/0044 (Rechtssatz L01) mit Wortlaut, Datum 20. 8. 2025, ECLI und ‚GRS wie Ra 2020/08/0177 B 19. Mai 2022 RS 1‘ sowie der Stammrechtssatz selbst. Das Zitat stimmt, nichts geändert.
8. `example` mit der Rangordnung der Dauerstufen ergänzt.
9. Die genannten Entfaltungen aus den Befunden (Modulköpfe, `site/befunde.md`) entfernt; Lesarten aus den Pflegekarenz-Befunden stehen jetzt bei den Annahmen.
10. `site/befunde.md`: Beiträge zur Kranken- und Pensionsversicherung nach § 29.
11. Docstring: ‚in der Summe enthaltener Bezug‘.
12. Zählung der Betretungen seit der letzten Anwartschaft in Kopf und Frage.
13. Frage umgestellt, Antwort beginnt mit Nein.

Offene Fragen: a) nur das Redundanzargument in die Spannung von `AlVG.Altersteilzeit82`; b) siehe Befund 3; c) Satz in Hundertstel Prozent, `CORRECTIONS.md`; d) Befund 4; e) Befund 5.

NOR40280221 (§ 22 ab 2027) und NOR40269908 (§ 42 ab 2027) am selben Tag abgerufen: Die Korridorausnahme fehlt in Abs 1, Abs 3 erfasst auch die Erfüllung der Anspruchsvoraussetzungen (im Kopf ergänzt); § 42 Abs 1 nennt 7,65 vH (‚weiter‘ berichtigt, auch in `stand/`).

## Gate

22. 12. 2026, Stand 1826a48c: alle 18 Prüfungen grün, Negativkontrollen 31 von 31 abgelehnt.
