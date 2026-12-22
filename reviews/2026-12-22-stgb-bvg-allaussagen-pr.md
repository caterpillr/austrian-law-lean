# Semantisches Review vom 22. Dezember 2026: Allaussagen StGB (§§ 286, 287, 304 bis 309) und B-VG (Art 126b ff, 148g, 148h), Durchsicht vor dem PR

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`.

## Gegenstand und Prüfumfang

* `StGB/KorruptionAllaussagen.lean`, `StGB/UnterlassungVerhinderungAllaussagen.lean`, `BVG/RechnungshofPruefungAllaussagen.lean`,
  `BVG/VolksanwaltschaftOrganisationAllaussagen.lean`, die vier Fragen-Dateien dazu, die zugehörigen Punkte in `site/befunde.md`.
* Gelesen: Satzaussagen, Docstrings, Köpfe, Fragen gegen die Definitionen und die Zitate in den Köpfen der Basismodule. Keine RIS-Abfrage, Beweise nicht gelesen,
  nicht die ganze Bibliothek gebaut. Ein `#eval` gegen `Grundlagen/Datum.lean` (Fund 1).

## Gesamturteil

Die Ungleichungen und Grenzwerte sind richtig herum (3 000, 50 000, 300 000 Euro streng; 12 und 13 Monate; 25 und 30 Zehntelpromille; 10 000 Einwohner;
ein Drittel; 31. Dezember; Jahrestag). Ein Satz im Kopf ist sachlich falsch, sonst geht die Prosa an einzelnen Stellen über die Aussagen hinaus.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 6.**

## Klasse 2: Direkte sachliche Widersprüche

**1. „2190 erst bei einem Beginn ab dem 1. 3. 2097“ ist falsch**
(`BVG/VolksanwaltschaftOrganisationAllaussagen.lean`, Kopf, „Funktionsperiode“, zu `periodenlaenge_schranken`)

`#eval` ergibt für den Beginn am 1. 3. 2096 und am 29. 2. 2096 je 2190 Tage (Beginn 28. 2. 2096: 2191). Der 29. 2. 2096 liegt vor bzw. auf dem Beginn, 2100 hat
keinen Schalttag, der nächste ist 2104. *Vorschlag:* „2190 erstmals bei einem Beginn am 29. 2. 2096“.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

**2. Vorsitz über die Periodengrenze** (`Fragen/VolksanwaltschaftAllaussagen.lean`, `frage_vorsitz_zwei_jahre`)

Gefragt ist, ob dieselbe Person zwei Jahre hintereinander den Vorsitz haben kann; Antwort „Nein“. Art 148g Abs 3 Satz 2 hält die Reihenfolge nur während
der Funktionsperiode fest. Ein wiedergewähltes Mitglied kann im sechsten Jahr Rang 2 und im ersten Jahr der nächsten Periode Rang 0 haben (Parteien neu
gereiht). `vorsitz_wechselt_jaehrlich` rechnet nur in einer Reihenfolge. Die Annahme „unveränderte Reihenfolge“ steht da, sagt das aber dem Leser nicht.
*Vorschlag:* „Innerhalb einer Funktionsperiode nein; über den Wechsel der Periode sagt der Satz nichts.“

**3. „ab 3,0 Promille indiziert“ geht über RS0089898 hinaus** (`Fragen/UnterlassungVerhinderungAllaussagen.lean`, `frage_promille_indiz`; Docstring `indiz_gdw`)

Der Rechtssatz (Zitat im Basiskopf): »kann überhaupt erst eine Blutalkoholkonzentration von drei Promille oder darüber […] eine volle Berauschung indizieren«.
Das ist eine notwendige Bedingung („kann erst ab“), nicht „ab drei Promille indiziert“. Die Definition `indiz` und ihr Doc-Kommentar im Basismodul lesen es
ebenso. *Vorschlag:* „erst ab 3,0 Promille kann die Konzentration volle Berauschung indizieren (ab 2,5 nur in besonderen Fällen)“, die Stufe `.indiziert`
als Lesart nennen.

**4. „nie schwächer“ ist nur für `ja` bewiesen** (`BVG/RechnungshofPruefungAllaussagen.lean`: `## Befunde` „Unternehmungen“ zu `unternehmung_mono_beteiligung`;
Kopfliste zu `besonderer_akt_land_mono`)

Beide Sätze sagen nur: `ja` bleibt `ja`. Dass `offen` nicht zu `nein` wird, steht in keinem Satz (im Modell trifft es zu). *Vorschlag:* „ein `ja` geht nicht
verloren“ oder den Satz mit der Verfeinerungsordnung bzw. für `≠ .nein` ergänzen.

## Klasse 4: Kleinere Unschärfen

5. `site/befunde.md`, Korruptionsdelikte: „ein weiterer Vorteil senkt den Rahmen nie“ steht nach „in keiner der drei Staffeln“;
   `rahmen_mit_weiterem_vorteil` gilt nur für die Staffel der §§ 304 und 307 (der Modulkopf sagt das). Ergänzen.
6. `BVG/VolksanwaltschaftOrganisationAllaussagen.lean`, Annahme (2): „ebenso `gesamtvorschlagBeschlussfaehig` … (liefert `true`)“. Nicht „ebenso“: `einstimmig`
   fängt die unmögliche Eingabe ab, die Beschlussfähigkeit nicht. Im selben Kopf ist im zweiten Befund der Satz „Bei höchstens drei Parteien …“ doppelt.
7. Entfaltungen stehen als Befund bzw. in der Modultabelle (AGENTS.md: ausgewiesene Sätze dort nicht): `indiz_gdw` (auch nicht als ausgewiesen
   gekennzeichnet), `strafeZulaessig_gdw`, `uebersteigtEinJahr_gdw`, `rausch_nie_nichtZuBestrafen`, `gemeinde_zugang_gdw`, `verlangen_anzahl_gdw`.
   Kennzeichnen bzw. im Befund „ausgewiesen“ dazusetzen.
8. `rausch_nie_nichtZuBestrafen`: „weil § 287 keinen Ausschlussgrund kennt … Annahme des Moduls“. Unter „Annahmen“ des Basismoduls steht das nicht.
   *Vorschlag:* „der modellierte Wortlaut nennt keinen; das Modell setzt `.nein` (im Code, hier als Annahme genannt)“.
9. `anzahlVergehen_hoechstens_eins` und `frage_mehrere_taten_im_rausch`: „eines genau dann, wenn es mindestens eine Tat gab“ gilt nur, wenn der Tatbestand
   sonst erfüllt ist; `anzahlVergehen` prüft weder Rausch noch Vergehensqualität. „Bei erfülltem Tatbestand“ ergänzen.
10. Wortlaut: `gesamtwert_append` („die Reihenfolge der Aufzählung ändert nichts“) sagt nur die Additivität zweier Blöcke, nichts über beliebige Umordnung;
    `Fragen/RechnungshofPruefung.lean`, `frage_gmbh_49_99`: „(zweiter Teil des Satzes)“ liest sich wie ein Satz des Gesetzes, gemeint ist der Lean-Satz.

## Ohne Fund geprüft

Staffelwerte und Wechselstellen (`rahmen_wechsel_*`), Monotonie und Vergleich der Staffeln, `alle_nein_gdw`/`alle_ja_gdw`, `beurteile304_*`;
Deckel und Schwelle der §§ 286, 287, Feststehend-schlägt-offen-Sätze; `unternehmung_ja_gdw`/`nein_gdw`, Ersuchen, Körperschaften und Gebarung „nie nein“,
`bericht_rechtzeitig_gdw`, `veroeffentlichung_gdw`; Mandatsvergleich, Beschlussfähigkeit, Einstimmigkeit, `funktionsperiode_gdw_tage`, die übrigen Fragen.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2, Nr. 1 (Beginn der Periode mit 2190 Tagen) | Behoben im Modulkopf. |
| Klasse 3, Nr. 2 bis 4 | Antworten, Docstrings und Befunde eingeschränkt; Stufe ab 3,0 Promille als Lesart genannt. Das Basismodul bleibt unverändert. |
| Klasse 4, Nr. 5 bis 10 | Texte berichtigt, Entfaltungen ausgewiesen, `indiz_gdw` nicht mehr Schlüsselsatz der Modultabelle. |
