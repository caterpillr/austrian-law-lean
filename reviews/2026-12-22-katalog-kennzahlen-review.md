# Review Zweig katalog-regel (`git diff main...HEAD`, 22. 12. 2026)

## Ergebnis der Nachrechnung
Eigenes Skript über `stand/`, Gruppen, `site/umfang.json`, `site/katalog.json` (Instanzen der Gruppen über `tools/gruppen_erfasst.py` gelesen):
alle 13 934 / 269 513; Gehalt 13 882 / 211 274; Abzug 57 312 (Verträge und K (Geltungsbereich)), 927 (Katalog), 0 (Vordruck). **Stimmt.**
Zähler und Nenner sind gleich abgegrenzt: die 52 Vertragsbestimmungen im Modell fehlen in beiden; kein Katalog-Gesetz hat Bestimmungen im Modell;
kein Gesetz wird doppelt abgezogen; keine doppelten Schlüssel. Abgezogen werden nur Typen `Vertrag…` (alle Schreibweisen) und `K (Geltungsbereich)`,
nur Bund. 15a-Vereinbarungen (alle `Vereinbarung…`-Typen), gewöhnliche `K` und Landesrecht bleiben.
`site/katalog.json` gegen Kandidatenliste: alle Zahlen, Gesamtzahlen und Titel gleich; 31 Lehrpläne (543), 192 Ausbildungsordnungen (384), offen 240 + 81.
927 statt 931 ist begründet (Ärzte 2, Skibau 2). `umfang.svg` ist identisch mit der Ausgabe des Zweigs.

## Befunde

1. **K1** `tools/umfang_karte.py:234`, `site/build.py:2396`, `site/karte.md:39`: Bild: „ohne Kataloge, Vordrucke und Staatsverträge“; Seite: „abgezogen sind 927 Bestimmungen aus Katalogen und Vordrucken“. Abgezogen sind **0 Vordrucke**: die 81 Personenstands-Vordrucke und die Vordruck-Anlagen der Gesundheitsberufe zählen voll mit. Richtig: Vordrucke erst nennen, wenn z["vordruck"] > 0, sonst „Vordrucke sind noch nicht abgezogen“.
2. **K2** `site/katalog.json` (Lehrpläne, 543): Ganze Anlagen samt Stundentafeln zählen als Katalog, die Begründung nennt die Stundentafeln selbst. AGENTS.md („nötige Stunden … wird formalisiert; Anlagen mit beidem werden aufgeteilt“, Stundenausmaß = Rahmen) spricht für Aufteilung oder eine ausdrückliche Ausnahme. Die Kandidatenliste weist darauf hin, der Bericht nennt es nicht.
3. **K2** `tools/katalog.py:43,105` (`eingestuft`, Doppelprüfung): je Gesetz ist nur **ein** Eintrag möglich. Die vorgesehene Aufteilung (Katalog **und** Vordruck, z. B. GuK) geht so nicht. Richtig: Schlüssel (Gesetz, Art) oder (Gesetz, Anlage) und summieren. Ebenso verbietet `:125` jeden „Anl…“-Eintrag, sobald irgendeine Anlage des Gesetzes im Modell ist.
4. **K2** `site/katalog.json:2-9`: Nur EMRK zählt trotz Vertragstyp. St. Germain Art 62–69 und StV Wien Art 7 Z 2–4 haben Verfassungsrang (dasselbe Argument wie in der Begründung zur EMRK), FristenÜbk ist unmittelbar anwendbar; ihre modellierten Bestimmungen fallen aus dem Ziel (Tabelle unten). Entscheidung Harald; im Bericht als offen genannt.
5. **K3** `verify/test_katalog.py`: Mutation „EMRK-Liste leer, Zahl 211→1, alle anderen Einträge gelöscht“ bleibt grün. Keine Prüfung hält die Datensumme oder die EMRK fest. Richtig: Erwartung EMRK in der Liste; ggf. Summen als Ratsche.
6. **K3** `verify/test_katalog.py`: Die Meldung „Staatsverträge zählen ohnehin nicht“ (`tools/katalog.py:121`) hat keinen Negativfall; `kataloge_block` (Seite) ist ungetestet, „gleiche Zahlen“ wird nur für Kartendaten und frisch gezeichnetes Bild geprüft.
7. **K3** Die eingecheckte `site/umfang.svg` (README, karte.html) wird nicht gegen `katalog.json`/`stand/` geprüft; sie war auf main seit 17. 12. veraltet und läuft wieder auseinander, während Seite und interaktive Karte beim Bau neu rechnen.
8. **K3** `site/umfang.svg` 581 310 Byte (568 KiB); die Kommentare `tools/umfang_karte.py:196,209` versprechen „unter 0,5 MB“. Vorschlag unten.
9. **K3** `site/katalog.json`: Ärzte-AusbildungsO 2015 (84) und Lehrpläne 10008618, 20011657 (Lehrplantext in Art-/§-Dokumenten) fehlen ganz. Besser als „aufteilung offen“ führen (dann mit Zahl) oder als bekannte Lücke nennen.
10. **K3** `site/build.py:2382`: RIS-Link fest `Abfrage=Bundesnormen`; ein späterer Landeseintrag verlinkt falsch.
11. **K4** `web/src/scripts/umfangkarte.ts:73`: „2 im Modell · davon 211 Katalog“ liest sich als „von den 2“ und ist ungrammatisch. Besser: „· 211 Bestimmungen sind Katalog (zählen nicht zum Regelungsgehalt)“; bei Schätzung „etwa“ (die Art der Grundlage fehlt in `k`).
12. **K4** `tools/umfang_karte.py:234`: „ohne … Staatsverträge“, obwohl die EMRK mitzählt, und K (Geltungsbereich) wird nicht genannt. „ohne Kataloge und die meisten Staatsverträge“.
13. **K4** `site/build.py:~2399`: „Trotzdem mit zählen:“ reiht sechsmal „Europäische Menschenrechtskonvention (…)“. Besser: „die Europäische Menschenrechtskonvention samt Zusatzprotokollen“. „Aus der Dokumentliste gezählte Kataloge“ ist für Laien unklar: „Lehrpläne (Zahl im RIS gezählt)“.

Ohne Befund: in `check_sources.sh` eingehängt, vor dem `.ris-cache`-Zweig, läuft also in CI (`lean.yml:34`); Test in einer Kopie ohne Zwischenspeicher grün (9 Tests). Mutationen K (Geltungsbereich), Zähler bei Verträgen, Im-Modell-Prüfung werden gefangen. Keine neuen Farben; kein Namenskonflikt `KATALOGE`/`GRUNDRECHTE_KATALOGE`; ohne JavaScript stehen Sätze, Tabellen und Bild da; Startseite und README nennen keine eigenen Zahlen; keine von Hand geschriebenen Anteile.

## Frage 5: Wachstum der SVG
Nur Daten. Der Generator von main liefert auf den heutigen Daten 596 295 Byte, der Zweig 581 310 (also 15 kB **kleiner**). Die eingecheckte Datei auf main (489 676) war vom 17. 12. Zugewachsen sind die kleinen Gruppen-Kästen ohne Titel (`<rect class="m q">`): 689 → 1936 Stück, 55 → 155 kB.
Vorschlag: diese Kästen je Füllfarbe zu einem `<path class="m q" fill=… d="M x y h w v h h-w z …">` zusammenfassen (7 Pfade). An einer Kopie gemessen: 477 046 Byte (466 KiB), Bild gleich, kein Titel entfällt. `test_umfang_karte.py` zählt `class="m q"` und ist anzupassen.

## Frage 6: Staatsverträge im Modell, nicht im Regelungsgehalt (52 Bestimmungen)
| Vertrag (Gesetzesnr.) | im Modell | im RIS | Verfassungsrang / unmittelbar anwendbar (Beleg im Repo) |
|---|---:|---:|---|
| StV von St. Germain (10000044) | 8 (Art 62–69) | 330 | Verfassungsrang Art 62–69 nach Art 149 Abs 1 B-VG (`StVStGermain/Grundsaetze.lean`, Modultabelle; VfGH B39/48) |
| StV Wien (10000265) | 2 (§ 0, Art 7) | 40 | Art 7 Z 2–4 Verfassungsbestimmung (BVG 59/1964), Z 3 unmittelbar anwendbar (VfGH-Leitsatz; `StVWien/Minderheitenrechte.lean`) |
| Fristenberechnungs-Übk (10000765) | 5 | 15 | unmittelbar anwendbar (OGH 5 Ob 147/98y, 6 Ob 138/18i; `Grundlagen/Fristende.lean`); Verfassungsrang nicht belegt |
| ADR (10011448) | 2 (Art 4, Anl 1) | 19 | nicht belegt |
| Pariser Verbandsübereinkunft (10002271) | 1 (Art 6ter) | 47 | nicht belegt |
| 17 ADR-Sondervereinbarungen (10012528, -529, -533, -536, -555, -556, -565, -602, -603, -653, -855, -856, -857, -899, 20002599, 20012860, 20012982; Gruppe AdrKundmachungen) | 34 (je 2) | 34 | nicht belegt |

Zum Vergleich die schon mitgezählte EMRK samt Protokollen: 38 im Modell, 109 im RIS.

## Nicht geprüft
Gate, Vollbau, Astro-Bau, Typprüfung von `umfangkarte.ts` (nur gelesen), Sicht im Browser, Handybreite. `site/build.py` nicht ausgeführt (Modul `markdown` im System-Python fehlt), Ausgabe von `kataloge_block` nur im Code gelesen. Katalogzahlen gegen RIS oder Anlagentexte (keine Abrufe). Ob alle 192 Ausbildungsordnungen Berufsprofil und Berufsbild als eigene Paragraphen haben. Rechtliche Belege nur aus Repo-Dateien, nicht an den Quellen. Staatsverträge, die das RIS als `V`/`K`/`BG` führt, nur nach Titel überflogen (rund 50 Normen, 112 Bestimmungen, sie zählen mit).
