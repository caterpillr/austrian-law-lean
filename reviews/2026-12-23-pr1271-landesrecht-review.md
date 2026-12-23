# Review PR #1271, Teil A: Wr. Veranstaltungsgesetz 2020, Tiroler GVG 1996, Tiroler Rettungsdienstgesetz 2009

Stand: 23. 12. 2026, Commit 4b24723f. Nur gelesen, nichts gebaut und nichts geändert. Pfade ohne Angabe liegen unter `AustrianLawLean/`.

## Befunde

### K1: falsches Rechtsergebnis

**K1-1 Straßenkunst fehlt.** `WrVG/Anmeldung.lean:255` (`anmeldepflichtW`), `:264` (`anzeigepflichtW`)
Normtext § 35 Abs 4: „Auf Straßenkunstveranstaltungen sind ausschließlich §§ 1, 23 Abs. 3, 25 Abs. 1, 35, 40, 41, 43 und 44 anzuwenden.“
Kein Modul kennt § 35 oder eine Eingabe dafür. Straßenmusik wird daher als anmelde- oder anzeigepflichtig beantwortet (Musik im Freien ohne Eignung: `ja`), und auch die Sperrzeit nach § 24 wird angewendet. Die Befunde-Zeile in `site/befunde.md` zur Musik im Freien ist mitbetroffen.
Vorschlag: Eingabe „Straßenkunstveranstaltung nach § 35 bzw. Verordnung“ (Tatsache oder Wertung), dann `nein` für die Pflichten; § 35 in `stand/`.

**K1-2 Gerichtlich strafbare Tat gilt als Verwaltungsübertretung.** `TRDG/Strafen.lean:104` (`Tat.ergebnis`)
§ 22 Abs 1 VStG: „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“
§ 17 Abs 1 lit b erfasst, wer Einrichtungen „beschädigt“. Die vorsätzliche Beschädigung ist Sachbeschädigung (§ 125 StGB); das Modell sagt trotzdem `verwaltungsuebertretung`. Der Kopf nennt das Verhältnis zum StGB nur als „Nicht modelliert“.
Vorschlag: Eingabe `gerichtlichStrafbar : Wertung`, Ergebnis nur bei `nein` Übertretung.

### K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1 W-VG ohne Geltungsbeginn, Antworten für frühere Sachverhalte falsch.** `WrVG/Anmeldung.lean:6` (gilt für alle fünf Module)
Das LGBl. Nr. 33/2025 hat u. a. geändert: § 4 Abs 2 Z 1 und 3, § 5 Z 1, § 6 Abs 2 und § 7 Abs 1 (Schweiz), § 15 Abs 1 und 2, § 23 Abs 8, § 24 Abs 3 Z 4 (Silvester früher 1 Uhr, heute 2 Uhr), § 24 Abs 4, § 36 Abs 3, § 43. Zum 1. 7. 2026 kamen weitere Änderungen (§ 16 Abs 3 Z 8, § 43 Abs 1 Z 6). Nach § 46 Abs 1 gibt es das Gesetz erst seit dem 1. 12. 2020. Die Module geben für jeden Zeitpunkt die heutige Antwort; vermerkt ist nur das frühere Recht zu § 43.
Vorschlag: Stichtag je Modul bzw. je geänderter Regel, davor `offen`.

**K2-2 TGVG ohne Geltungsbeginn.** `TGVG/Fristen.lean:140` (`fristJahre`), `:226` (`jedenfallsVorbehaltsgemeinde`), `TGVG/Pflichten.lean:492` (`erklaerung14a`), `:364` (`pflicht4`)
Verglichen mit den früheren Gesamtfassungen:
* § 11 Abs 2: Vor dem 14. 10. 2025 gab es keine lit b für gemeinnützige Bauvereinigungen; das Modell gibt dennoch 20 Jahre.
* § 14 Abs 2 lit b (8 v. H.) und Abs 2a standen am 31. 12. 2025 noch nicht in der Fassung; das Modell sagt auch für 2025 `ja`.
* § 14a Abs 1: Am 1. 7. 2024 fehlte „die Ausnahmen von der Erklärungspflicht nach § 10 sind … sinngemäß anzuwenden“.
* § 5 lit f (Wasserverbände) fehlte am 1. 7. 2024.

`Fristen.lean:95` sagt, die Ergebnisse sagten nichts über früher; der Typ setzt das nicht durch, und `Pflichten.lean` sagt es nicht.
Vorschlag: Stichtag als Eingabe, davor `offen`.

**K2-3 Vorlagefrist: `none` statt rechtzeitig.** `TGVG/Fristen.lean:202`
§ 16 Abs 2: „Ist sechs Monate nach Rechtskraft der Einantwortung das Verfahren … noch … anhängig, so endet die Frist … nicht vor dem Ablauf eines Monats ab dem rechtskräftigen Abschluss dieses Verfahrens.“
War das Verfahren nach sechs Monaten anhängig und ist es am `tag` noch anhängig, ist die Frist sicher nicht abgelaufen. Das Modell gibt `none`.
Vorschlag: Unterscheiden, ob das Verfahren am Ende der sechs Monate anhängig war; dann `ja`.

**K2-4 Gemeindebeitrag nennt den Betrag von 2009 als Jahresbeitrag.** `Fragen/Rettungsdienst.lean:47`, `TRDG/Kosten.lean:63`
§ 11 Abs 4: „Der Beitrag der Gemeinden wird durch Bindung an den … Verbraucherpreisindex 2005 … wertgesichert. Als Bezugsgröße … dient die für den Monat des Inkrafttretens dieses Gesetzes veröffentlichte Indexzahl. Die Anpassung erfolgt jeweils zum Ende eines Kalenderjahres.“
Die 4 Euro sind der Ausgangsbetrag von Oktober 2009. „Der Beitrag nach § 11 Abs 1 wären 8 000 Euro“ ist heute deutlich zu niedrig; „ohne Wertsicherung“ zeigt nicht, dass das geschuldet ist.
Vorschlag: Den Betrag je EWG als Eingabe (valorisiert) führen oder Frage und Antwort ausdrücklich „Ausgangsbetrag 2009, nicht der geschuldete Betrag“ nennen.

### K3: fehlende Prüfung

**K3-1 Falsche Suchangabe.** `TGVG/Pflichten.lean:96`: „`"GVG Tir 1996 §14a"` beim VwGH (0 Treffer)“. Die Abfrage liefert heute 7 Rechtssätze (VwGH 26. 2. 2026, Ra 2025/11/0168; 21. 4. 2026, Ra 2025/11/0182). Sie betreffen Verfahren (§ 14a Abs 3 bis 5) und Strafbarkeit (§ 36 Abs 1 lit c) und widerlegen das Modell nicht. Angabe berichtigen und die Rechtssätze nennen.

**K3-2 Judikatur zu §§ 2, 3 nicht abgefragt.** `TGVG/Erwerber.lean:40`: nur „§12“, davon 10 von 12 gelesen. „§3“ (VwGH) hat 8 Treffer, darunter ältere zum Unionsrecht und zur Niederlassungsfreiheit (98/02/0075, 97/02/0209). Keiner kippt die modellierte Lesart, soweit die Rechtssätze zeigen.

**K3-3 Übergangsrecht der TGVG-Novellen nicht gelesen.** `TGVG/Pflichten.lean:154`, `Fristen.lean:98`. Der Kopf sagt es selbst; die Prüfung fehlt.

**K3-4 Folgen der Versäumung weder modelliert noch genannt.** §§ 31 bis 34 (schwebende und rückwirkende Unwirksamkeit), § 36 (bis 80 000 Euro, auch bei unterlassener Anzeige und versäumter Bebauung), § 17 (Versteigerung beim Erben). Nur die Zwangsversteigerung steht in „Nicht modelliert“.

**K3-5 `stand/` unvollständig.** `stand/Wr-VG-20000607.json` ohne §§ 36, 42, 47, obwohl § 36 Abs 4 gerechnet wird (`WrVG/Verfahren.lean:170`); `stand/TGVG-20000005.json` ohne §§ 15, 23a, die genannt werden.

**K3-6 Unmögliche Eingaben, W-VG.** `WrVG/Anmeldung.lean:147`: gleichzeitig in Räumen oder unter Erdgeschoß größer als gleichzeitig gesamt wird gerechnet. `Verfahren.lean`: Besucher insgesamt kleiner als gleichzeitig wird nur „vorausgesetzt“. Die Grenzwertüberschreitung der Musik ist auch ohne Musik im Freien setzbar. Vorschlag: `offen`.

**K3-7 Unmögliche Eingaben, TRDG.** `TRDG/Kosten.lean:81`, `:92`: `tage = 0` ergibt 0 Euro, `tage` ist beliebig, `aufnahmeTag = 0` oder `> tage` ergibt still 0. Vorschlag: `Option`/`offen`.

**K3-8 § 15 Abs 6 W-VG** (Kinderunterhaltungs-, mechanische, Sportapparate: weder Anmeldung noch Anzeige noch Bewilligung) nicht modelliert (`Spielapparate.lean:78`, ausgewiesen); `aufstellungSpielapparate` sagt für sie `ja`.

**K3-9 Lesart ohne Unterschiedssatz.** `WrVG/Zuverlaessigkeit.lean:70`: Das Dreijahresfenster ab Rechtskraft statt ab Tat ist im Code entschieden; ein Satz, der den Unterschied zeigt, fehlt (AGENTS.md 3.2).

**K3-10 Gegenstück zum zitierten Rechtssatz fehlt.** `TGVG/Pflichten.lean:106`: Zitiert ist, dass eine Ausnahme nach § 10 „für sich genommen“ nicht zum Entfall einer bestehenden Bebauungsverpflichtung führt (Ra 2024/11/0039, L04). L15 derselben Entscheidung fehlt: „Im Fall eines nachfolgenden, gemäß § 10 TGVG erklärungsfreien Rechtserwerbs führt der Wegfall des ursprünglichen Verpflichtungsverhältnisses dazu, dass auf die erloschene Bebauungsverpflichtung keine neue Verpflichtung des Rechtsnachfolgers folgt …“ Ohne diesen Satz liest man L04 so, als träfe die Bebauungspflicht auch den befreiten Nachfolger. Vorschlag: L15 ergänzen.

### K4: Text

**K4-1** `Fragen/Grundverkehr.lean:30`: „außerhalb der EU“ schließt EWR-Bürger ein, die nach § 3 Abs 1 gleichgestellt sind; dann wäre die Antwort „nein“, nicht „offen“. Vorschlag: „außerhalb von EU und EWR, ohne Titel ‚Artikel 50 EUV‘“.
**K4-2** `Fragen/Grundverkehr.lean:22`: Die Antwort an die Österreicherin erwähnt die Freizeitwohnsitz-Erklärung in Vorbehaltsgemeinden (§ 14a) nicht.
**K4-3** `TGVG/Erwerber.lean:113`: Die Schweiz (Freizügigkeitsabkommen, Weg über § 3 Abs 3) wird nirgends genannt.
**K4-4** `TRDG/Strafen.lean:21`: Der fehlende § 17 Abs 2 ist klärbar. Er stand am 1. 1. 2014 in der Fassung („… liegt nicht vor, wenn die Tat den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“) und am 1. 1. 2019 nicht mehr. Heute gilt § 22 Abs 1 VStG (K1-2).
**K4-5** `TRDG/Strafen.lean:81`: Das Feld `versuch` wird nie gelesen; `site/befunde.md` nennt den Versuch „eine eigene Eingabe“. Verschulden bzw. Vorsatz (beim Versuch) ist nicht als „Nicht modelliert“ genannt.
**K4-6** `Fragen/Rettungsdienst.lean:51`: § 18 Abs 2 war die einmalige Übergangsregel zur Aufnahme des neuen Rettungsdienstes; die Frage liest sich wie laufendes Recht.
**K4-7** Gleichnamige Sätze im Projekt (verschiedene Namensräume): `haelfte_grenze`, `ausgaenge_erreichbar` (auch zweimal innerhalb TGVG), `vorlage_grenze`, `anzeige_grenze`, `bestand_grenzen`, `ausnahmen_beispiele`, `offen_bleibt_offen`, `strafe_grenze`, `beispiel_ausnahme_offen`, `mindeststrafe_unter_hoechststrafe`, `beispiel_pruefung`.

## Tabellen (Frage 1)

### W-VG 2020

| Norm | Funktion/Modul | Normtext | Urteil |
|---|---|---|---|
| §§ 1–5 | Öffentlichkeit, Ausnahmen, Anmeldung, Anzeige (`Anmeldung.lean`) | gelesen | richtig, Schwellen 300/200/120/„mehr als 50“ stimmen; § 35 fehlt (K1-1) |
| §§ 6, 7 | Zuverlässigkeit | Verurteilung über 3 Monate bzw. 180 Tagessätze | richtig; Lesart K3-9 |
| §§ 9, 14, 16, 17, 21, 23 | Fristen und Verfahren | gelesen | stimmig; Rückwärtsfristen offen |
| §§ 15 | Spielapparate | Grenzen | richtig; Abs 6 K3-8 |
| § 24 | Sperrzeit | Abs 4/5 behördlich nicht Eingabe (ausgewiesen) | heutiger Stand richtig; K2-1 |
| § 43 | Strafen | 12 000/1 008 h, 8 000/672 h, 4 000/336 h, 400/36 h, mind. 1 200 | richtig |

### TGVG

| Norm | Funktion | Urteil |
|---|---|---|
| § 1 | `gilt` | richtig |
| §§ 2, 3 | `unterliegtAuslaenderrecht` | Lesart zu EU/EWR, Art-50-Titel und Verbänden trägt; Zählung ohne Gleichgestellte als Lesart ausgewiesen |
| §§ 4, 5 | `pflicht4` | richtig (modellierte Ausnahmen, sonst `offen`) |
| §§ 9, 10 | `erklaerungspflicht9` | richtig, Schwägerschaft § 10/§ 5 zutreffend |
| § 11 Abs 2 | Fristen | heute richtig; früher K2-2 |
| § 12 | `pflicht12` | richtig |
| §§ 14, 14a | Vorbehaltsgemeinde, Erklärung | heute richtig; früher K2-2 |
| § 16 | Vorlagefrist | K2-3 |
| § 23 | Anzeige 8 Wochen | richtig; Verschiebung als AVG/EuFrÜb offen |

### TRDG

| Norm | Funktion | Urteil |
|---|---|---|
| § 2 Abs 1, 2 | `leistung` | richtig; „Vorrang“ ist in Wahrheit Ausschluss nach Abs 2 |
| § 11 Abs 1 | `beitragGanzCent` | Formel unter der ausgewiesenen Lesart richtig; Wert K2-4 |
| § 18 Abs 2 | `beitragAufnahmeTag` | Lesart ausgewiesen; K3-7 |
| §§ 15, 17 | Strafen | K1-2, K4-4, K4-5 |

## Fragen 2 bis 5, A bis E

**2 (W-VG):** Öffentlichkeit, Pflichten, Ausnahmen, Schwellen (auch „über 5 000“ mit § 16 Abs 5 und § 17 Abs 3) und Strafrahmen stimmen; Fristbeginn des § 17 Abs 3 ist als Lesart ausgewiesen. Ausnahmen: K1-1, K2-1.
**3 (TGVG):** Die Lesart zu EU/EWR-Bürgern und Gesellschaften ist richtig; das Vereinigte Königreich läuft nur noch über den Titel „Artikel 50 EUV“ oder § 3 Abs 3; die Schweiz über § 3 Abs 3 (K4-3). Freizeitwohnsitz- und Vorbehaltsgemeinderecht richtig, Folgen der Versäumung fehlen (K3-4). Die vorhandenen Grundverkehrsmodule anderer Länder prüfen den Ausländererwerb nicht; ein Widerspruch zu gleichen Fragen ist daher nicht aufgefallen (nur stichprobenweise gesucht).
**4 (TRDG):** Zähler (Hauptwohnsitze + Nächtigungen/Tage) und Nenner als Lesart richtig ausgewiesen; der Ausgangsbetrag ist als heutiger Betrag missverständlich (K2-4). Der zweite Beitrag nach Abs 2 ist als nicht gerechnet genannt.
**5 (von Hand):** 1. 3. 2026 + 56 Tage = 26. 4. 2026 (So); 2. 3. + 56 = 27. 4. (Mo); 16. 11. 2025 + 10 Jahre = 16. 11. 2035 (Fr), + 30 Tage = 16. 12. 2035 (So); 20. 4. 2036 (So); 16. 3. 2036 (So); 12. 6. 2027 (Sa). 2 000 · 4 Euro = 8 000 Euro; · 184/365 = 4 032,87 Euro (abgeschnitten). Alle stimmen.
**A:** K2-1, K2-2, K3-3. TRDG: §§ 2, 11 (bis auf Verweise), 15, 18 seit 2009 inhaltlich unverändert; § 17 K4-4.
**B:** K1-2, K2-3, K3-6, K3-7, K3-9, K4-5.
**C:** VwGH W-VG (6 Rechtssätze, die zitierten stimmen; Ra 2021/02/0172 betrifft altes Recht, Ra 2026/02/0041 ein Stadion, beide Übertragungen ausgewiesen). Ra 2024/11/0163 (L02, Volltext) und Ra 2024/11/0039 (Rechtssätze) tragen die Sätze; VfGH G 216/2018 und G 299/2018 im Rechtssatz wörtlich vorhanden, die Aussage zur Ungleichbehandlung ist dort Beschreibung der Rechtslage in einem abweisenden Erkenntnis. „Nichts gefunden“: §14a falsch (K3-1); §14 und §16 (VwGH 0) bestätigt; TRDG-Stichproben im LVwG ergaben nur unerhebliche Treffer.
**D:** Fragen und Fälle stimmen bis auf K2-4, K4-1, K4-2, K4-6. Gesetzesseiten für Wr-VG, TGVG und TRDG sind vorhanden; keine lokalen Pfade oder Privatnamen in den gelesenen Texten aufgefallen. `CORRECTIONS.md`: nur neue Module, keine geänderten veröffentlichten Ergebnisse in meinem Teil.
**E:** Alle mit Exit 0: `stellen.py --streng` (0 Fehler, 0 Warnungen), `hinweise.py` (0 Fehler, keine Hinweise in meinen Dateien), `zitate.py --offline` (OK; offline fehlen 35 Dokumenttexte im Zwischenspeicher), `zitate_gate.py`, `check_sources.sh --ohne-tests`, `kernlogik.py`.

## Nicht geprüft

* Kein Build, kein Gate, keine Mutation: Beweise nicht nachgerechnet.
* Zitate, deren Dokumenttext offline fehlt.
* Übergangsbestimmungen der Novellen-LGBl. (TGVG, W-VG) im Wortlaut; frühere Fassungen nur an den genannten Stichtagen.
* Entscheidungstexte außer Ra 2024/11/0163 (etwa Ra 2023/02/0015); OGH und EuGH nur stichprobenweise (OGH „GVG Tir §3“: 0; EuGH Konle zum früheren Recht nicht gelesen).
* Tilgungsgesetz § 1: `nichtGetilgt` ist Eingabe, nicht nachgerechnet.
* Materialien zum TRDG; die Dateien unter `reviews/` nur zum Teil.
* Gemeinsames in `site/` (Karte, Graphen).
