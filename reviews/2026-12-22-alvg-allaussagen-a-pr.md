# Semantisches Review vom 22. Dezember 2026: AlVG-Allaussagen zu § 82, §§ 49 bis 55, §§ 41 bis 43a, §§ 29 und 30

## Gegenstand

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3, jeweils unter `AustrianLawLean/`:

* `AlVG/Altersteilzeit82Allaussagen.lean`, `Fragen/AltersteilzeitUebergang.lean`
* `AlVG/KontrollmeldungAuszahlungAllaussagen.lean`, `Fragen/KontrollmeldungAllaussagen.lean`
* `AlVG/KrankenversicherungLeistungsbezugAllaussagen.lean`, `Fragen/KrankenversicherungLeistungsbezugAllaussagen.lean`
* `AlVG/PflegekarenzversicherungAllaussagen.lean`, `Fragen/PflegekarenzVersicherung.lean`
* die Einträge in `site/befunde.md` zu diesen vier Abschnitten

Maßstab sind die Normtexte im Zwischenspeicher zu den Dokumentnummern der Grundmodule und die dort verwendeten Definitionen. Einmal zusätzlich abgerufen: § 42 AlVG in der Fassung ab 1. 1. 2027 (`NOR40269908`). Kein `lake build` (der Gate lief parallel); die Prüfung liest Aussagen und Definitionen. Die Judikatur wurde nicht neu abgefragt.

## Gesamturteil

An den Satzaussagen selbst fand sich keine verdrehte Ungleichung und keine unerfüllbare Hypothese. Falsch ist aber an einer Stelle die Prosa zu einem Satz (Richtung verkehrt), und `site/befunde.md` sagt an drei Stellen Falsches, das in den Modulen richtig steht.

**Funde: Klasse 1: 1, Klasse 2: 4, Klasse 3: 4, Klasse 4: 3.**

## Klasse 1: Verdrehte Ungleichung

**1. `aufwandsersatz_antiton`: Prosa sagt das Gegenteil des Satzes** (`AlVG/Altersteilzeit82Allaussagen.lean`, Zeile 28 im Kopf und Zeile 284 im Docstring).
Kopf: ‚er sinkt mit dem maßgeblichen Jahr nie‘. Docstring: ‚fällt nie‘, ‚sinkt der abzugeltende Anteil mit dem maßgeblichen Jahr nie‘. Bewiesen ist `p' ≤ p` für das spätere Jahr: Der Anteil **steigt** nie. Gegenbeispiel zur Prosa: maßgebliches Jahr 2025 gibt 350 Promille, 2028 gibt 100 (so auch das `example` darunter und § 82 Abs 7 Satz 1).
Behebung: an beiden Stellen ‚steigt nie‘; Docstring-Überschrift ‚Abs 7 Satz 1 und 2, steigt nie‘.

## Klasse 2: Direkte sachliche Widersprüche

**1. Befund ‚§ 82 AlVG für jeden Tag‘: die obere Grenze des Abs 1 fehlt** (`site/befunde.md`).
‚Im Modell gilt Abs 1 für jede Vereinbarung ab 1. April 2003.‘ Abs 1 erfasst nur Vereinbarungen, die nach dem 31. März 2003 **und vor dem 1. Jänner 2004** wirksam wurden, und verlangt weitere Voraussetzungen. `abs1_fenster_alle_tage` sagt das richtig; für den 1. 1. 2004 liefert das Modell `none`.
Behebung: ‚Im Modell gilt Abs 1 (bei erfüllten übrigen Voraussetzungen) genau für die vom 1. April bis 31. Dezember 2003 wirksam gewordenen Vereinbarungen‘.

**2. Befund zu §§ 49 bis 55: ‚ohne Verzug‘ fällt weg** (`site/befunde.md`).
‚Die Übergabe am siebten Tag der Anzeigefrist ist in jedem Kalender rechtzeitig.‘ `aenderung_siebter_tag` gilt nur für `ohneVerzug = .ja`. § 50 Abs 1 Satz 2 verlangt die Anzeige ‚ohne Verzug‘ und nennt die Woche nur als äußerste Grenze; bei `.nein` ist das Ergebnis `nein`, bei `.offen` offen. Im selben Eintrag gilt ‚für alle Tage‘ (62 Tage) nur für eine Geltendmachung nicht vor der versäumten Meldung.
Behebung: ‚… ist in jedem Kalender rechtzeitig, wenn ohne Verzug angezeigt wurde (Annahme)‘ und ‚für alle Tage mit Geltendmachung nicht vor der versäumten Meldung‘.

**3. Befund zu §§ 41 bis 43a: Euro statt Cent** (`site/befunde.md`).
‚der Ausgleich der auf Euro abgerundeten Monatsabgeltung … zwischen 0 und 11 Euro‘. Die Beträge des Modells sind Cent (Annahme 1 des Grundmoduls; `monatsabgeltung 1201 100 = 10008`). `ausgleich_nach_zwoelf_monaten` gibt 0 bis 11 **Cent**; die Angabe ist um den Faktor 100 falsch.
Behebung: ‚der auf ganze Cent abgerundeten Monatsabgeltung (Abrundung ist eine Lesart) … zwischen 0 und 11 Cent‘. Dabei ‚der Beitrag selbst wächst mit der Leistung‘ zu ‚sinkt mit höherer Leistung nie‘.

**4. `wochengeld_allgemein` und `wochengeld_asvg_sonst_unerheblich`: bei Notstandshilfe gegen § 41 Abs 1 Satz 3** (`AlVG/KrankenversicherungLeistungsbezugAllaussagen.lean`, Zeilen 209 bis 219).
Die Docstrings sagen für alle Leistungen außer Weiterbildungsgeld und Bildungsteilzeitgeld, das Wochengeld sei der um 80 vH erhöhte Bezug, ‚gleich, was an Beträgen aus dem ASVG vorliegt‘, und der Betrag aus dem Arbeitsverdienst sei ‚unerheblich‘. Das schließt die Notstandshilfe ein, für die Satz 3 bei Günstigkeit die Berechnung aus dem Arbeitsverdienst anordnet (`wochengeldNotstandshilfe`; Beispiel 50 Euro Notstandshilfe, 90,01 Euro Arbeitsverdienst). Die Sätze gelten nur für die Rechnung der Funktion `wochengeld` (Satz 2) und deren Parameter `asvgAusArbeitsverdienst`.
Behebung: in beiden Docstrings ‚in der Rechnung nach Satz 2; bei Notstandshilfe kann die Vergleichsrechnung nach Satz 3 (`wochengeldNotstandshilfe`) mehr ergeben‘, oder `z ≠ .notstandshilfe` als Hypothese ergänzen.

## Klasse 3: Überzogene Behauptungen, nicht gekennzeichnete Lesarten

**1. Befunde aus Entfaltungssätzen, ohne Lesart** (`site/befunde.md`, Einträge zu §§ 29, 30 und §§ 49 bis 55).
‚Die Ergebnisse der Abs 2 und 4 … liegen genau dann vor‘ (`abs2_abs4_gleicher_bereich`, im Docstring ‚Ausgewiesen‘), ‚§ 30 Abs 1 Satz 2 ergibt für keine Karenzart nein‘ (`ruhegenussfaehig_nie_nein`, `cases`/`decide` über die Definition) und ‚Ohne Belehrung … nein‘ (`verlust_nein_*`, `rfl`) sind keine Befunde. Beim ersten fehlt zudem die Lesart, dass Abs 2 Satz 2 und Abs 4 die Bedingung ‚nur auf Grund des Abs. 1‘ mitlesen. Die Rundungsaussage nennt die Annahmen (Abrunden auf ganze Cent, ganze Prozentsätze) nicht.
Behebung: die Entfaltungsaussagen streichen; die Rundung mit diesen Annahmen stehen lassen.

**2. Befund zu § 82: Höchstdauer ohne Vorbehalt** (`site/befunde.md`).
‚die Höchstdauer nach Abs 8 wird mit späterem Laufzeitbeginn nie länger‘. `hoechstdauer_antiton` setzt voraus, dass beide Dauern bestimmt sind; ab Laufzeit 2029 ist sie `some .offen`, und wörtlich träfen Z 1 und Z 2 weiter zu (vier bzw. viereinhalb Jahre nach dreieinhalb für 2028).
Behebung: ‚soweit das Modell eine Höchstdauer bestimmt (ab 2029 offen)‘.

**3. Erfüllung schadet nicht: hinreichende Richtung nicht bewiesen** (`AlVG/Altersteilzeit82Allaussagen.lean`, Zeile 30).
‚Eine bloße Erfüllung schadet nicht, solange höchstens sechs Monate je Halbjahr …‘ ist eine hinreichende Bedingung. `erfuellung_schranken` beweist nur die notwendige (`some true → … ∧ m ≤ 54`), `erfuellung_antiton_monate` nur den Abschluss nach unten; dass es bis `6 · n` Monate `some true` gibt, zeigen nur Einzelbeispiele. Außerdem fehlen ‚ohne Bezug‘ und ‚Regelpensionsalter binnen fünf Jahren‘.
Behebung: Satz ergänzen (`hoechstdauerHalbjahre true l = some (.halbjahre n) → m ≤ 6 * n → erfuellungSchadetNicht true l m false true = some true`) und die beiden Voraussetzungen nennen.

**4. `frage_wohnungsaenderung`: Postlauf nicht als Annahme genannt** (`Fragen/KontrollmeldungAllaussagen.lean`, Zeilen 32 bis 39).
Die Antwort ‚Ja‘ auf die Aufgabe zur Post am letzten Tag beruht auf Annahme 3 des Grundmoduls: Verschiebung nach § 33 Abs 2 AVG **und** Postlauf nach § 33 Abs 3 AVG für die Anzeigepflicht nach § 50. Genannt ist als Annahme nur ‚ohne Verzug‘; die Verschiebung steht als Rechtsfolge da, der Postlauf gar nicht. Ob beides für eine Meldepflicht gilt, sagt § 50 nicht.
Behebung: ‚Annahmen: ohne Verzug ist erfüllt; die Wochenfrist wird wie eine Verfahrensfrist nach § 33 Abs 2 AVG verschoben und die Aufgabe zur Post wahrt sie (§ 33 Abs 3 AVG; Lesart des Modells)‘.

## Klasse 4: Prosa

**1. Entfaltungssätze nicht ‚ausgewiesen‘ und als Schlüsselsätze in der Modultabelle.**
`AlVG/Altersteilzeit82Allaussagen.lean` (Zeile 46): `abs2_ja_gdw`, `covid_zeitraum_alle_tage`, `abs1_fenster_alle_tage` (ebenso unmarkiert: `abs2_nein_gdw`, `abs6_satz1_gdw`, `abs6_satz2_gdw`, `neues_recht_blockzeit_gdw`, `covid_fortsetzung_feststehend`).
`AlVG/KontrollmeldungAuszahlungAllaussagen.lean` (Zeile 50): `verlust_ja_gdw`, `vorzeitig_umgehung_nein` (ebenso `verlust_nein_*`, `auszahlungsweg_*`, `empfaenger_none_gdw`, `gemeinde_ohne_verlangen_nein`).
`AlVG/PflegekarenzversicherungAllaussagen.lean` (Zeile 36): `ruhegenussfaehig_nie_nein`.
`AlVG/KrankenversicherungLeistungsbezugAllaussagen.lean`: Die Liste der ausgewiesenen Sätze im Kopf lässt unter anderen `beitragssatz_vor_2005`, `beitragssatz_ab_2008`, `krankengeld_gdw_basis`, `krankengeld_pensionsvorschuss`, `einmalzahlung_jaenner_ohne_anschluss` und `wochengeld_asvg_sonst_unerheblich` aus.
Behebung: ‚Ausgewiesen‘ in die Docstrings; in den Modultabellen durch Eigenschaftssätze ersetzen (etwa `covid_schadet_ja`, `erfuellung_antiton_monate`, `verlorenTage_anti`, `ueber62_mono`), danach `python3 tools/module_erzeugen.py`.

**2. ‚kein triftiger Grund feststeht‘** (`AlVG/KontrollmeldungAuszahlungAllaussagen.lean`, Zeile 12). Liest sich, als genüge es, dass kein Grund festgestellt ist; bei `.offen` ist das Ergebnis aber nicht `ja`. Behebung: ‚und feststeht, dass kein triftiger Grund vorliegt‘.

**3. `frage_abs1_fenster`: Verlängerung nicht genannt** (`Fragen/AltersteilzeitUebergang.lean`, Zeile 19). Abs 1 verlangt die ‚Verlängerung der Altersteilzeitvereinbarung‘; die Annahme nennt nur die ‚übrigen Voraussetzungen‘. Behebung: ‚die Vereinbarung wird verlängert‘ in die Annahme aufnehmen.

## Geprüft und in Ordnung

* Richtung aller übrigen Monotonie- und Schrankensätze mit ihrer Prosa in den Modulen (`hoechstdauer_antiton`, `wochen_monoton`, `ueber62_mono`, `verlorenTage_anti`, `beitrag_mono_leistung`, `beitrag_anti_zusatzbetrag`, die Sätze zum Wochengeld und zu den Einmalzahlungen, `bundGesamt_mono`).
* Zahlen nachgerechnet: COVID-Zeitraum 747 Tage; Rundungsbeispiel 70,03 + 92,11 gegen 162,15 Euro; Beitragssätze 7,55, 7,5 und 7,65 vH; Wochenstufen 788 bis 884.
* Die Hypothesen der Sätze sind erfüllbar; Beispiele stehen in den Modulen oder Grundmodulen.
* Die übrigen Antworten in den vier Fragen-Dateien sind unter den genannten Annahmen und den Lesarten der Grundmodule richtig.

## Hinweis außerhalb des Prüfgegenstands (nicht gezählt)

§ 42 AlVG in der gelesenen Fassung `NOR40269863` gilt bis 31. 12. 2026. Die Fassung ab 1. 1. 2027 (`NOR40269908`) nennt in Abs 1 selbst 7,65 vH, sodass `beitragssatz_ab_2008` und `frage_beitrag_2008_gegen_2006` auch für 2027 stimmen; Abs 5 regelt dann aber die Abgeltung des Wochengeldes. `stand/AlVG-1977-10008407.json` führt die neue Fassung nicht unter `bekannt`; nachzutragen.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1: ‚sinkt nie‘ statt ‚steigt nie‘ (`aufwandsersatz_antiton`) | behoben in Docstring und Kopf |
| 2.1 Befund § 82: ‚ab 1. April 2003‘ | behoben (1. 4. bis 31. 12. 2003, übrige Voraussetzungen erfüllt) |
| 2.2 Befund §§ 49 bis 55 | behoben (Voraussetzungen ergänzt, Entfaltungen entfernt) |
| 2.3 Befund §§ 41 bis 43a: Euro statt Cent | behoben (Cent, Abrundung als Lesart, Beitrag sinkt nie) |
| 2.4 `wochengeld_allgemein`, `wochengeld_asvg_sonst_unerheblich` | Docstrings und Kopf auf die Rechnung nach Satz 2 beschränkt, Verweis auf `wochengeldNotstandshilfe` |
| 3.1 Entfaltungen und fehlende Annahmen in Befunden §§ 29, 30 und 49 bis 55 | behoben |
| 3.2 Höchstdauer ohne Einschränkung | behoben |
| 3.3 Erfüllung ‚schadet nicht‘ ohne allgemeinen Satz | Satz `erfuellung_schadet_nicht_bis` mit Beispiel ergänzt |
| 3.4 `frage_wohnungsaenderung`: Postlauf | Annahmen § 33 Abs 2 und 3 AVG genannt |
| 4.1 Entfaltungen nicht ausgewiesen | markiert; Modultabellen auf andere Sätze umgestellt |
| 4.2 ‚kein triftiger Grund feststeht‘ | umformuliert |
| 4.3 `frage_abs1_fenster`: Verlängerung der Vereinbarung | unter ‚übrige Voraussetzungen‘ ergänzt |
| Außerhalb: § 42 Fassung bis 31. 12. 2026 | nicht Teil dieses Beitrags (Grundmodul); 7,65 vH bleibt nach dem Bericht in der Fassung 2027 |
