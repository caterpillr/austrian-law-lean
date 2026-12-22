# Review Gesetzesseiten Landesrecht (Branch gesetze-land, HEAD 9efe81aa)

Nur gelesen. Gelaufen: `verify/test_gesetze.py` (50 Tests, **1 Fehler**), `gesetze_seite.baue()` (8,8 s), eigene Auswertungen, Gegenproben auf einer Kopie (gelöscht). Kein Gate, kein Astro-Bau, keine RIS-Abrufe.

## Blockierend

### 1. [K1] Sechs Landesgesetze der Tabellen haben keine Seite, der Test ist rot
- Stelle: `site/gesetze/land/liste.json`; `verify/test_gesetze.py:856`.
- Beleg: `test_links_und_tabellen` scheitert. Ohne Seite: Vbg. PFG (20000031, 23 Best.), Sbg. PFG (10000389, 18), K-PFG (10000130, 9), K-AGO (10000276, 127), StGO 1967 (20000218, 130), Oö. GO 1990 (10000288, 147). Alle haben Normen in `stand/`, sie kamen erst mit dem Merge von main dazu. `site/gesetze.md:9` und AGENTS.md sagen „jedes Gesetz“ hat eine Seite.
- Vorschlag: `liste-land`, dann `abholen --land alle --fehlende` (RIS, seriell), Test neu.

### 2. [K1] Überschriften und Gliederung vom Typ `art` gehen im Landesrecht verloren
- Stelle: `tools/gesetze_seite.py:286` (verwirft jedes `art`, das nicht „Artikel N“ ist); `tools/gesetze_gliederung.py:172` (`text_aus_xml`).
- Beleg: Im Landesrecht stehen Überschriften oft als `typ="art"`. Beispiele: Vbg. Fischereigesetz § 1 `[art "I. Abschnitt"],[art "Allgemeines"],[art "§ 1 Geltungsbereich"]` → Zelle Überschrift leer (63 leere Zellen auf der Seite), keine Abschnitte. Tiroler Landesordnung Art. 1 `art "Staatsform, Staatsgewalt"` → leer. Vlbg. LV, NÖ LV 1979 ebenso.
- Umfang: rund 680 Bestimmungen in 53 Gesetzen ohne Überschrift, obwohl eine vorliegt (Vbg 436, Tirol 90, NÖ 66, OÖ 39, …; ein kleiner Teil davon sind nur Vermerke „(LGBl …)“). In 47 Gesetzen fallen Abschnitts-/Hauptstücküberschriften weg (343 Stellen); 24 Gesetze sind völlig flach, obwohl sie gegliedert sind (u. a. JagdG Vlbg 78, RPG 93, Oö. Jagdgesetz 2024 92, Vlbg. LV 85 Best.). `pruefen` warnt dabei nie.
- Vorschlag: nur für Land beim Schreiben aus dem Zwischenspeicher (kein neuer Abruf): `art` wie `g1`/`para` behandeln: Bezeichnung abschneiden; Zeile mit Gliederungswort (`rang_von`) → Gliederung; sonst Überschrift in `u`. Test mit je einem Fall Vbg und Tirol, dazu eine Prüfung „Zwischenspeicher hat Titeltext, Datei nicht“.

## Weitere Befunde

### 3. [K1] Fußnotenzeichen „*)“ als Überschrift(sanfang)
`gesetze_gliederung.py:207` (`ohne_bezeichnung`). 432 Bestimmungen in 21 Vorarlberger Gesetzen beginnen mit `*)` (z. B. Fischereigesetz § 19: nur „*)“; Vbg. GG § 3 „*) Grundsätze“; RPG 77, Vbg. GG 84). Vorschlag: `*)` nach der Bezeichnung und am Ende mit entfernen.

### 4. [K1] „(entfallen …)“ wird zur obersten Einheit und schluckt den Rest
`gesetze_seite.py:286` (nur „(Anm.“ wird übersprungen). Salzburg Gem-VBG: Einheit „(entfallen auf Grund LGBl Nr 114/2011)“ mit 113 Bestimmungen (Typ `erlz`, § 6/§ 7); S.SHG: ebenso mit 56 von 78 (§ 18, 20, 21, Typ `g2`). Vorschlag: Zeilen, die mit „(entfallen“/„(entfällt“ beginnen, nicht als Einheit öffnen.

### 5. [K1] Zwischentitel als oberste Einheit (Warnungen „ohne Gliederungswort“)
Seite spürbar falsch; Vorschlag `g1min` (erst nach Befund 2 und 6):
- Wien: WStV § 2 „Gebietsumfang“ (178 Best.!), § 124a, § 125 (39); Wr. KAG § 33a „Arzneimittelkommission“ (72); LWK-G § 31 „WAHLBEHÖRDEN“, § 49 (41); Wr. AWG § 19 (43); BO § 22 „B. UMLEGUNGEN“, § 62a, § 70a, § 129b; WMG § 36; VBO § 67.
- Salzburg: BauTG § 5, § 10, § 20 (47); LWK-G § 20 (40); AWG § 10; S.JG § 27; TourismusG § 8 „A. Vollversammlung“, § 12 „B. Ausschuss“, § 52; GSpAutG § 36, § 52; LHG § 32; L-VerlautG § 11.
- Steiermark: LWK-G § 17 „B. Die Bezirkskammern“; AWG § 3.
- OÖ: LWK-G § 6, § 14, § 43 („B. …“).
- Tirol: LO Art. 21, 26, 58, 70. NÖ: LV Art. 27, 28, 46, 51a (löst sich vermutlich mit Befund 2); JVO § 53, § 71.
- Kein Handlungsbedarf: NÖ CPG (durchgehend so gegliedert), NÖ GAG und Wr. GebrauchsabgabeG („Tarif“), K-BStG/K-PStG Anlagen.
- Alternativ allgemein: „A.“/„B.“ als Gliederungspunkt erkennen (`PUNKT`, `gesetze_seite.py:70`).

### 6. [K2] `g1min` auf `g2`/`erlz` überlebt kein neues `abholen`
`gesetze_gliederung.py:293`: die Marke wird nur übernommen, wenn der RIS-Typ `g1` ist. Die Fälle Tirol, NÖ LV/JVO, S.SHG, Gem-VBG sind `g2`/`erlz`. Die Marke wäre still weg (AGENTS.md verspricht „solange Dokumentnummer und Text gleich bleiben“). Vorschlag: Bedingung `t != "g1min"` statt `t == "g1"`, Test.

### 7. [K1] Landesseiten nennen das Bundesland nicht
`gesetze_seite.py:806` (auch `:712`, `:805` und `web/src/pages/gesetze/[kurz].astro`). Titel/H1 „Fischereigesetz: Fischereigesetz“, „Vlbg. LV: Landesverfassung“; auch Brotkrume („← Gesetze“) und damit die Titelsuche (`suche.json.ts`) kennen kein Land. Vorschlag: Titel „Fischereigesetz (Vorarlberg): …“, Brotkrume auf `gesetze/sachgebiet/landesrecht-<land>.html`.

### 8. [K1] NÖ Jagdverordnung: zwei Zahlen auf der Webseite
`gesetze_gliederung.py:143`, `site/umfang.json`. Seite und Tabelle: 91 Bestimmungen; Karte (`umfang.json`): 129. Die Ausnahme ist eng (ein Schlüssel), überdeckt aber 29 % Abweichung; alle 91 sind Paragraphen, keine Anlage. Ob Anlagen fehlen, ist offline nicht klärbar. Vorschlag: im RIS die Anlagen prüfen; wenn 91 stimmt, `umfang.json` berichtigen und die Ausnahme streichen (sie gilt sonst unbefristet).

### 9. [K3] Nichts vergleicht Kürzel/Titel der Landesliste mit den Daten
Gegenprobe: Nummern und Dateien von K-AAG und K-AWO über Kreuz getauscht (Seite „K-AAG“ zeigt dann den Inhalt von K-AWO): `TestLand` bleibt grün. Gefangen werden: fehlendes Land (Tirol aus der Liste entfernt, über die Kürzel aus `stand/`; die sechs aus Befund 1 waren dafür ausgenommen, ohne das steckt der Fehler in derselben schon roten Prüfung) und doppelter Eintrag. Vorschlag: Test (Land, Nummer, Kürzel) der Liste gegen die Normen in `stand/`, soweit Kürzel dort geführt.

### 10. [K4] „§ 10 - § 12“ wird bei § 10 zu „§ 12“
VbgFwG § 10 (LVB40003638), `ohne_bezeichnung`. Vorschlag: nicht schneiden, wenn nach „- “ wieder eine Bezeichnung folgt. Daneben: Kopfzeile zählt „Paragraphen“, auch bei Verfassungen (nur Artikel) und Anlagen; besser „Bestimmungen“ (Bestand auch beim Bund).

## Zahlen (nachgerechnet)
| Land | Gesetze | Best. | erfasst | Unterseiten | ohne Unterseiten |
|---|---|---|---|---|---|
| Bgld | 34 | 1299 | 106 | 73 | 27 |
| Ktn | 41 | 1341 | 145 | 75 | 32 |
| NÖ | 38 | 1627 | 141 | 94 | 30 |
| OÖ | 37 | 1497 | 121 | 25 | 28 |
| Sbg | 37 | 1494 | 133 | 81 | 26 |
| Stmk | 46 | 1428 | 121 | 47 | 38 |
| Tirol | 39 | 1767 | 142 | 124 | 27 |
| Vbg | 27 | 1077 | 93 | 9 | 19 |
| Wien | 56 | 1980 | 210 | 108 | 46 |
| Summe | 355 | 13 510 | 1212 | 636 | 273 |
- 13 510 Dokumentnummern, alle verschieden; Nummern und Bezeichnungen aller 355 Dateien gleich den RIS-Listen im Zwischenspeicher.
- Von Hand gegen `stand/`: S.SHG 4/78, Oö. TanzG 4/15, Stmk. TanzG 6/31 (Anzeige = Zählung). Kein Landesmodul trägt `@key`, „formalisiert“ kommt im Landesrecht nicht vor; Vbg. PFG hat keine Seite (Befund 1).
- Bundesseiten: `bund-vorher`/`-nachher` haben gleiche Seiten und Gesetzesdaten; Unterschiede nur im Einstieg und in den Sachgebietsdaten (dort Landessummen, z. B. NÖ 1665 → 1627).
- Überschriften-Bereinigung (`ohne_bezeichnung`): alle 7721 geänderten Überschriften und 2898 entfernten Gliederungszeilen geprüft: entfernt wird nur die eigene Bezeichnung (Ausnahmen Befunde 3, 10).
- Größe: 991 Landesseiten, 4,8 MB Markdown, größte 33 KB; insgesamt 3322 Seiten, 18 MB, größte 43 KB. Keine über 100 KB (Markdown). `site/gesetze/land` 2,1 MB.
- RIS-Links: `Dokumente/Landesnormen/<Nr>/<Nr>.html` und `GeltendeFassung.wxe?Abfrage=Lr…` passen zu den übrigen Werkzeugen. `_json_aus_bytes` ist richtig verwendet (nach Inhalt, `umfang.json` wird nur einmal geparst).

## Nicht geprüft
- Gegen rohes RIS-XML: der Zwischenspeicher enthält nur `{u,g}` von `text_aus_xml`; Gegenprobe nur stichweise gegen `.ris-cache/L*.txt` (alle neun Länder).
- Astro-Bau, `check_links.sh`, `check_seitengroesse.sh`, HTML-Größe, Barrierefreiheit am gebauten HTML (im Markdown/Astro-Code unverändert gegenüber dem Bund), Sichtprüfung im Browser.
- NÖ JVO im RIS; Gate, Vollbau.

## Behebung

Stand 22. 12. 2026. Jeder Befund wurde nachgeprüft; alle tragen.

1. **Sechs Gesetze ohne Seite:** behoben. Vbg. PFG, Sbg. PFG, K-PFG, K-AGO, StGO 1967, Oö. GO 1990 abgeholt (RIS seriell, 2 s Pause). Ein späteres Landesgesetz ohne Seite ist ein Hinweis mit Nachhol-Befehl (`pruefen`, Test), kein Fehler; ein Gesetz aus `liste.json` ohne Datei bleibt ein Fehler. Texte in `site/gesetze.md`, AGENTS.md angepasst.
2. **`art` im Landesrecht:** behoben (`land_zeile`, `neu-schreiben` aus dem Zwischenspeicher; „A.“/„B.“ als eigener Gliederungspunkt `gpunkt`, nur Land). Landesbestimmungen ohne Überschrift 2758 → 2174, flache Gesetze 156 → 136 (Vergleich ohne die sechs neuen). `pruefen` warnt jetzt, wenn ein Titeltext des Zwischenspeichers in der Datei fehlt (derzeit keine solche Warnung).
3. **„*)“:** behoben (734 → 0 Bestimmungen mit Zeichen; 50 Überschriften, die nur aus „*)“ bestanden, sind leer).
4. **„(entfallen …)“:** behoben, die Zeile steht als Überschrift bei der Bestimmung.
5. **Zwischentitel:** `g1min` von Hand in 21 Landesgesetzen (WStV, Wr. KAG, LWK Wien/Sbg/Stmk/OÖ, BO, Tirol LO, NÖ JVO u. a.). „A.“/„B.“ allgemein nicht: Der Bund hat solche Zeilen als `g1`, er wäre nicht byte-gleich geblieben.
6. **`g1min` auf `g2`/`erlz`:** behoben, die Marke gilt für jeden Typ (Test).
7. **Bundesland:** Titel, H1, Brotkrume (auf die Seite des Landesrechts) und damit die Suche nennen es (Python und Astro).
8. **NÖ Jagdverordnung:** im RIS geprüft: Die Suche liefert zum 9. 12. 2026 90 Paragraphen und den Kopf, über alle Fassungen kein Dokument vom Typ Anlage; LGBl 62/2026 hebt „das Anlagenverzeichnis und alle Anlagen“ auf. `site/umfang.json` 129 → 91 (Landessumme 110 536 → 110 498), `site/umfang.svg` neu, Ausnahme `UMFANG_NACHGEPRUEFT` gestrichen. Warum die Zählung vom 9. 12. 129 ergab, ist nicht geklärt.
9. **Liste gegen `stand/`:** Test `test_liste_wie_stand` (Kürzel gegen `stand/`, Titel gegen `umfang.json`).
10. **„§ 10 - § 12“:** behoben; dazu „§ 3 a“ und „Artikel II“ bei „Art. 2“. „Paragraphen“ in der Kopfzeile (Nebenbemerkung) unverändert.

**Bund:** Dateien unter `site/gesetze/` unverändert (git), die 2313 Seiten und 397 Gesetzesdaten von `gesetze_seite.baue()` vorher und nachher gleich.

**Laufzeit `verify/test_gesetze.py`:** Branch vorher 119 s (50 Tests); nachher 20,6 s (57 Tests, vor dem Abholen der sechs Gesetze), unter Last (load 15) 35 s gegen 71 s für origin/main; origin/main ohne diese Last 46 s. Mittel: ein gemeinsamer Bau, Mutationstests bauen nur das betroffene Gesetz, Listen und `umfang.json` nach Inhalt zwischengespeichert, Normen je Gesetz vorgruppiert. Gegenproben auf einer Kopie (Hash-Prüfung, Nachfolger, „ausserhalb“, Vertauschung K-AAG/K-AWO samt Dateien, `g1min`, `land_zeile`, Titel) schlagen an.

**Geprüft:** test_gesetze (58), test_gesetzesgruppen, test_umfang_karte, test_katalog, test_rechtsprechung, test_zwischenspeicher, test_ris, `pruefen` (758 Gesetze, OK), `site/build.py --check-only`, Astro-Bau (6623 Seiten). `check_links.sh web/dist` meldet Ziele in die API (der lokale `.lake`-Stand kennt neue Module nicht); angezeigt werden nur die ersten 200, diese betreffen alle die API, der Rest wurde nicht angesehen. Kein Gate, kein Vollbau.

**Verbliebene Warnungen:** 40 Zeilen in `pruefen`, davon 8 Landesgesetze, die so gegliedert bleiben (Übergangsrecht in Anlagen: K-BStG, K-PStG, K-PFG; NÖ CPG, NÖ GAG, NÖ KAG, WLSG, Wr. GebrauchsabgabeG); der Rest ist Bundesrecht.

## Gate

22. 12. 2026, Stand 43857223 nach der Behebung: alle 18 Prüfungen grün, Negativkontrollen 31 von 31 abgelehnt.
