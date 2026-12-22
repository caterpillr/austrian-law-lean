# Review PR #1255 (Nachträge Bestattung, GKTG, vier Fragen, §§ 45–46b MRG, § 33 Abs 8 EStG)

Stand 22. 12. 2026, zweiter Leser. Nichts gebaut und nichts geändert.

Zahl der Befunde: **K1: 1, K2: 1, K3: 1, K4: 8.**

## Befunde

### 1. K1: Die Altvertrags-Frage nennt einen überholten Betrag
`AustrianLawLean/Fragen/MietAltvertraege.lean:19–24` (dazu Kopf Z. 8; `MRG/BestimmungenBestehendeMietvertraegeAllaussagen.lean:221, 258`)

Antwort: ‚Ja, auf … 2,23 Euro‘ (`.auf 223`). Seit **1. April 2026** gilt für Kategorie B **2,25 Euro**.

- § 45 Abs 1 Satz 2 MRG: „Die angeführten Beträge valorisieren sich entsprechend der Regelung des § 16 Abs. 6.“
- § 16 Abs 6 MRG (`NOR40273694`): „Am 1. April 2026 vermindern oder erhöhen sich die in Abs. 5 genannten Beträge … wobei sich die Beträge aber um nicht mehr als ein Prozent … erhöhen können“; „Die Bundesanstalt Statistik Österreich hat die durch die Valorisierung geänderten Beträge … auf ihrer Website zu veröffentlichen.“
- Verlautbarung der Statistik Austria (https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf, gelesen): ab 1. 4. 2026 § 45 Abs 1: **2,99 / 2,25 / 1,50 / 1,13 Euro**; § 45 Abs 2: **4,51 Euro**; § 46 Abs 2: **4,51 Euro**.

Die Anmerkungen im RIS-Text enden 2023, weil seither nicht mehr im BGBl kundgemacht wird. Die ‚nicht geprüfte‘ Annahme ändert nichts daran, dass die Zahl falsch ist.

Vorschlag: neuer Betragsstand `betraegeAb2026 := ⟨299, 225, 150, 113, 451⟩` mit Fundstelle; Frage auf ‚2,25 Euro, Stand 22. 12. 2026‘ und `.auf 225`; Beispiele und Prosa (‚nie über 4,47 Euro‘) mit Jahr versehen.

### 2. K2: Offene Lesart als ‚Befund (Wortlaut)‘
`…Allaussagen.lean:21, 184–189`

§ 45 Abs 2: „so kann der Vermieter abweichend von Abs. 1 den Hauptmietzins **nur** auf zwei Drittel … anheben.“ Das „nur“ spricht dafür, dass Abs 2 das Ziel des Abs 1 begrenzt, dessen Voraussetzung (bisher unter dem Betrag) aber stehen lässt. Der Docstring sagt ‚Befund (Wortlaut …): … kann er eine Anhebung zulassen‘ ohne das Wort Lesart; nur der Modulkopf nennt sie. Die fest verdrahtete Lesart steht schon in der Definition auf main (`anhebung45Geschaeft`), der PR macht daraus einen Befund.

Vorschlag: Docstring und Kopf ‚Unter der Lesart … (die Gegenlesart ist wegen „nur“ mindestens ebenso naheliegend)‘; ein eigenes Issue; die Definition später `offen` geben lassen.

### 3. K3: `verify/test_richtlinien.py` scheitert mit dem PR
`verify/test_richtlinien.py:348, 1372, 1378`

Zwei Fehlschläge (`111 != 109`, erwartete IDs ohne `rz-811a` und `rz-811e`). Der PR-Text sagt, die Prüfungen liefen durch.

Vorschlag: die beiden IDs in `erwartete_ids` und die Zahlen 109 → 111 nachziehen.

### 4. K4: CORRECTIONS.md unvollständig
Inhaltlich geänderte Antworten ohne Zeile: `frage_mindeststrafe_alttat` (bisher ‚Die Geldstrafe liegt also zwischen null und 35 000 Euro‘, ohne Verjährung), `frage_entlassung` (bisher ohne Nachweis und ohne Nachholung nach § 10 Abs 2), `frage_schmaler_streifen` (bisher ‚Bei 10 m Breite wäre er Wald‘, entgegen § 4 Abs 1 Z 2 ForstG bei Naturverjüngung). Nach AGENTS.md (Klasse 1 und 2 an Veröffentlichtem) gehören sie hinein.

### 5. K4: `MietAltvertraege` fehlt in `FRAGEN_GRUPPE`
`site/build.py:1544 ff.` Nur `ErstattungGesamt` ist eingetragen; die neue Fragenseite landet ohne Gruppe am Ende.

### 6. K4: Satzname `runde_mono` nicht eindeutig
`…Allaussagen.lean:357`; gleichnamig in `BUAG/Urlaubsentgelt.lean:76` und `LMSVG/ValorisierungAllaussagen.lean:99`. Vorschlag: `runde46b_mono` (Kopf nachziehen).

### 7. K4: Übergangsrecht
- MRG: Der PR-Text nennt Art. II BGBl. Nr. 800/1993 ‚nicht gelesen‘; das Repo hat ihn samt Modul (`MRG/Uebergang1993.lean`, dort ‚Art. 2‘). Verweis im Kopf ergänzen. Kein Ergebnis des PR hängt davon ab.
- GKTG: Art. XVII § 17 BGBl. I Nr. 111/2007: „§§ 3 Abs. 1, 4, 8 Abs. 1, 9, 12 bis 14 und 16 bis 22 GKTG (Art. VII) sind auf Gebühren für Tätigkeiten anzuwenden, die nach dem 31. Dezember 2007 erbracht worden sind“. `Stand.euro2002` beginnt 2002; der Kopf sollte sagen, dass die §§ 4 und 17 in dieser Fassung erst für Tätigkeiten ab 2008 belegt sind.

### 8. K4: § 33 Abs 8 EStG, Prosa
- `EStG/ErstattungGesamt.lean:9` ‚Abrufdatum nicht festgehalten … Zwischenspeicher‘: `NOR40279893` am 22. 12. 2026 abgerufen und gleichlautend; Datum eintragen.
- `site/befunde.md:570`: ‚1 612 statt 1 000 Euro‘ ohne Jahr; ‚Veranlagung 2026‘ ergänzen.
- Z 4 (steuerfreie Auslandseinkünfte) fehlt unter ‚Nicht modelliert‘ (VwGH Ro 2021/15/0009).
- Die Rechtsprechung kann jetzt als abgefragt stehen (Ergebnis unten, Antwort 4).

### 9. K4: K-BStG, zweite Lesart nicht ausgewiesen
`KtnBStG/Angehoerige.lean:30, 82–94`
§ 14 Abs 3: „die volljährigen Nachkommen dem Alter nach vor den Vorfahren“. Bei minderjährigen Nachkommen **neben Vorfahren** ließe sich daraus (wie bei den Geschwistern, wo das Modell es tut) schließen, dass die Vorfahren sorgen; das Modell sagt `nichtGeregelt`, ohne das als Lesart zu nennen. Außerdem nennt Abs 2 die „nächsten Angehörigen“, zu denen das Kind selbst gehört: möglich ist auch, dass die Obsorge beim Kind liegt (durch die gesetzliche Vertretung). Beides im Kopf nennen.

### 10. K4: `zahlungspflichtigAntrag182` bildet die Eingabe nur ab
`GKTG/Amtshandlungen.lean:399`: `true → ja`, `false → offen`. Nach AGENTS.md ist eine Identität kein Modell; `antrag182_beispiel` entfaltet nur. Entweder mit der Rolle verbinden oder im Docstring als reine Eingabeabbildung ausweisen.

### 11. K4: Kleinigkeit in der Altvertrags-Datei
`Fragen/MietAltvertraege.lean` Kopf: ‚jede Antwort sagt, welche [Beträge] sie verwendet‘ trifft auf `vertrag_maerz_1994_nicht_erfasst` und `minderjaehriges_kind_schuetzt` nicht zu (beide `grundbetraege`; Ergebnis davon unabhängig).

## Antworten

**1. Bestattung.** Am Text und an den Grenztagen von Hand bestätigt.
- K-BStG § 14 Abs 2: Haushalt nur „in Ermangelung solcher“; Minderjährige sind nach Abs 3 Satz 1 Angehörige. `nichtGeregelt` ist vertretbar und vorsichtig, Vorbehalt Befund 9.
- StLBG § 17: Die Einigung betrifft nur „die Bestattungsart“; richtig. § 23: Adressat ist, wer bestattet, Handlung die Bestattung, kein Anbringen an eine Behörde. § 33 Abs 2 AVG (Fristen im Verwaltungsverfahren) greift daher nicht unmittelbar; § 903 Satz 3 ABGB ist bei einer landesrechtlichen Pflicht nur analog denkbar. `offen` ist richtig. 13. 12. + 14 = So 27. 12.: `ja`, Mo 28. `offen`, Di 29. `nein`.
- OÖ § 15 („vor Ablauf von zehn Tagen“) und Bgld § 19 („längstens acht Tage nach der Totenbeschau“): Tod 1. 12.: bis 10. 12. `ja`, 11. `offen`, 12. `nein`; Beschau 1. 12.: bis 8. `ja`, 9. `offen`, 10. `nein`; 17. 12. + 10 = So 27.: 28. `offen`, 29. `nein`. `erlaubt` (Stunden) sagt am letzten Kalendertag weiter `false`; das ist im Kopf als Lesart ausgewiesen.

**2. GKTG.** § 4 Halbsatz 2, § 17 letzter Halbsatz, § 6 Abs 1 („ist … festzusetzen, jedoch nicht unter dessen Hälfte“) und § 21 stimmen; `hof_rundung_lesarten` nachgerechnet (12,90 gegen 13,00 Euro). Übergangsbestimmungen gelesen: Art. 96 Z 20 BGBl. I 98/2001 und Art. IV Z 4 BGBl. I 132/2001 (beendet nach 31. 12. 2001), Art. XVII § 17 BGBl. I 111/2007 (erbracht nach 31. 12. 2007), Art. XII § 1 BGBl. I 68/2008 (§§ 3, 22; Aufträge nach 31. 12. 2008), § 25 (1971). Kein bewiesenes Ergebnis mit Datum hängt davon ab; Vorbehalt Befund 7.

**3. MRG.** §§ 45 bis 46b gegen die Sätze gelesen: Stichtag, „unter dem jeweils anzuwendenden Betrag“, § 46 Abs 1/2, Fünfzehntel und Rundung („nicht übersteigen“) stimmen. § 45 Abs 2: Befund 2. Art. II 800/1993: Z 1 (gilt für ältere Verträge) und Z 5 (alte Vereinbarungen und Begehren bleiben wirksam) ändern kein Ergebnis. Geltender Betrag am 22. 12. 2026: Befund 1; die Frage nennt den falschen. Das MieWeG betrifft Wertsicherungsvereinbarungen, nicht das gesetzliche Anhebungsrecht (nur an Hand der Repo-Module beurteilt, MieWeG selbst nicht gelesen). Keine zweite Antwort auf dieselbe Frage in `MRG/`.

**4. EStG.** Z 1 bis 3 und 5 stimmen; beide Lesarten sind sauber getrennt, nichts wird entschieden. 612 Euro AVAB, 496 + 804 = 1 300 Euro sind die Werte 2026 (2027: 626, 508 + 823) und in der Frage mit Jahr angegeben. Judikatur: VwGH-Rechtssätze zu `EStG 1988 §33 Abs8` (5 Treffer: Ro 2021/15/0009, 2010/15/0155 zweimal, 99/14/0280, 99/14/0124), keiner zum Zusammentreffen. Suchworte mit `--entscheidungstexte` bei VwGH und BVwG (unter anderem der Wortlaut der Z 5): nichts Einschlägiges. Rechtssatzsuche zusätzlich bei Justiz, VfGH, LVwG, BVwG: nichts Einschlägiges. BFG kann das Werkzeug nicht abfragen. LStR 811a/811e: Register mit Fassung, Abrufdatum, Hash und Wortlaut, `richtlinien_gate.py` grün; nur der Test ist nicht nachgezogen (Befund 3).

**5. Fragen.** Verjährung: § 31 Abs 1 und 2 VStG und § 90 Abs 7 LMSVG (Jahresfrist als Sondervorschrift für die Verfolgung; für die Strafbarkeit bleiben drei Jahre) richtig; Anfang und Ende für Laien verständlich, die erste Antwort ist lang. Mutterschutz: §§ 10 Abs 2 und 12 Abs 1 und RS0111397 (im Wortlaut abgerufen, Zitat stimmt) richtig wiedergegeben; die Analogie ist gekennzeichnet. Naturverjüngung: § 4 Abs 1 Z 2, Abs 1a richtig. Notargebühren: §§ 5 Abs 1 und 2, 6, 21 richtig.

**6./8.** Die neuen MRG-Sätze sind überwiegend Entfaltungen und als solche ausgewiesen; Gehalt haben Schranken, Monotonie, `zins46_ersatz_nur_hinderung` und die Rundung. Keine unerfüllbare Voraussetzung gesehen. Namen: Befund 6. Kein neuer Umkehrschluss zu `nein`, keine stille Voreinstellung (`kernlogik.py` grün).

**7.** `obsorge` und `Einzelakt`: keine weiteren Aufrufer außerhalb der geänderten Dateien gefunden (Textsuche, nicht gebaut). CORRECTIONS: Befund 4.

**9.** Grün: `test_ris.py`, `hash_gate.py`, `stellen.py --streng`, `hinweise.py --nur-fehler`, `kernlogik.py`, `richtlinien_gate.py`, `zitate_gate.py`, `zitate.py --offline` auf den geänderten Lean-Dateien, `module_erzeugen.py --pruefen`, `stand_daten.py pruefen`, `test_gesetze.py`. Rot: `test_richtlinien.py`. `zitate.py --offline` über das ganze Repo meldet Bestand (ZustG u. a.), das Gate bleibt grün. Keine lokalen Pfade in den Berichten.

## Definitionen, die eine Mutation brauchen
`KtnBStG.Angehoerige.obsorge`; `StmkLBG.Fristen.hoechstfristW`, `rechtzeitigW`; `OoeLBG.Fristen.obergrenzeMitKuehlungW`; `BgldLBG.Fristen.obergrenzeAchtTageW`; `GKTG.Amtshandlungen.gesamt`, `einzelgebuehr`, `zuschlag21`, `zahlungspflichtigAntrag182`; `erstattungEinzeln`, `erstattungGesamt`; `…Allaussagen.geordnet` (laut Kopf schon gelaufen, nicht nachgeprüft).

## Außerhalb des PR (schon auf main, eigenes Issue)
Die Beträge seit 1. 4. 2026 fehlen auch in `MRG/Mietzins.lean` (`kategoriebetragAb2023`), bei `betraegeAb2023` (§§ 45, 46) und in `EO/Mietzins382k.lean`; die Statistik Austria nennt dort auch §§ 15a Abs 3, 16 Abs 5, 18 Abs 5 und 20 Abs 1 MRG.

## Nicht geprüft
`lake build`, Gate, Axiome, Mutation, Negativkontrollen, Webseitenbau, Snapshots; die `decide`-Werte, soweit nicht oben nachgerechnet; BFG; Übergangsrecht der vier Landesgesetze; RS0070716/RS0101984 im Volltext (nur die Wiedergabe im Repo); VwGH Ra 2021/17/0092, Ro 2022/02/0026, Ra 2017/10/0147.
