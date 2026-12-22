# Review: Grundverkehr Salzburg, Steiermark, Vorarlberg, 22. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `SbgGVG/Genehmigung.lean`, `StmkGVG/Genehmigung.lean`, `VGVG/Genehmigung.lean`, `Fragen/GrundverkehrDrei.lean` und der Eintrag „Grundverkehr in drei Ländern“ in `site/befunde.md`, gegen die RIS-Gesamtfassungen der drei Gesetze (Paragraphen samt Nachbarbestimmungen und Übergangsrecht in Auszügen). Keine neue RIS-Abfrage, kein Build; die Gegenbeispiele folgen unmittelbar aus den Definitionen. Die früheren Reviews wurden nicht wiederholt. Geändert wurde nichts außer dieser Datei.

**Urteil: nach Korrekturen mergen.** Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 4. Keine verdrehte Ungleichung; die Flächen-, Dauer- und Fristgrenzen stimmen.

## Klasse 1 (verdrehte Ungleichungen, falsche Rundung)

Keine.

## Klasse 2 (Text und Modell widersprechen sich)

**1. StGVG: `genehmigung` sagt „zu genehmigen“, wo § 10 die Versagung anordnet.** `StmkGVG/Genehmigung.lean`, `genehmigung`, `pachtfall_traegt`, Befund zu `pachtfall_traegt`. § 10: „Eine Genehmigung ist jedenfalls zu versagen, wenn zu erwarten ist, dass“ (Z 1 bis 7: Weiterveräußerung, Entzug ohne zureichenden Grund, Zerstörung der Zusammenlegung, bestandsgefährdende oder überhöhte Gegenleistung, bloße Kapitalanlage, kein Bewirtschaftungskonzept). Gegenbeispiel: Eine Landwirtin erfüllt § 8 Abs 1 Z 1, zahlt aber ohne Begründung erheblich über dem ortsüblichen Preis (Z 5): `genehmigung muster = some ja`, nach dem Gesetz ist zu versagen. Ebenso `pachtfall_traegt` („ist zu genehmigen“). Der Kopf sagt, §§ 9 ff. seien nicht gelesen und das Modell wisse nicht, ob anderswo zu versagen ist; das Ergebnis bleibt trotzdem `some ja`, und „jedenfalls“ geht § 8 vor.
Abhilfe: § 10 lesen und als Eingabe `versagung10 : Wertung := offen` (oder je Ziffer) vor die Genehmigungsgründe ziehen; `pachtfall_traegt` mit der Hypothese `= nein`, dazu ein Beispiel mit festgestelltem Versagungsgrund. Mindestens aber `ja` in Name, Docstring, Befund und `site/befunde.md` ausdrücklich als „Grund nach § 8, ohne die Versagungsgründe des § 10“ führen.

## Klasse 3 (überzogen oder Voraussetzung fehlt)

**2. VGVG: Die Gleichstellung nimmt nicht „die Genehmigungspflicht“ weg.** `VGVG/Genehmigung.lean`, erster Befund. § 3 betrifft nur die Regeln über den Ausländergrunderwerb (§§ 7, 8). Gegenbeispiel: Ein gleichgestellter Unionsbürger kauft einen Acker; die Pflicht nach § 4 bleibt (`genehmigungspflicht4` hat zu Recht keine Eingabe dafür).
Abhilfe: „… die Gleichstellung nach § 3 nimmt die Pflicht nach § 7 weg; § 4 bleibt“.

**3. VGVG: `voraussetzung6` sagt `nein`, wo § 9 Abs 2 die Genehmigung anordnet.** `VGVG/Genehmigung.lean`, `voraussetzung6`, `genehmigungspflicht4`. Erwerbe von Todes wegen durch andere als nächste Angehörige „sind zu genehmigen“, außer bei Umgehung. Gegenbeispiel: Eine Nichtlandwirtin erhält einen Acker durch Vermächtnis: mit `{ beispielLandwirt with selbstBewirtschaftet := nein }` ergibt `voraussetzung6` `nein`. „§ 9 Abs 2 nicht modelliert“ steht im Kopf, aber weder dort noch am Docstring, dass die Ergebnisse deshalb nur für Rechtserwerbe unter Lebenden gelten (in Salzburg und der Steiermark ist diese Annahme genannt).
Abhilfe: Annahme „unter Lebenden“ im Kopf und an `voraussetzung6`.

**4. StGVG: Der Befund nennt eine Voraussetzung, die der Satz nicht enthält.** `StmkGVG/Genehmigung.lean`, Befund zu `verpachtung_pflicht_gdw` („im Geltungsbereich liegt“). Der Satz spricht über `genehmigungspflichtTatbestand`, der `imGeltungsbereich` nicht liest. Gegenbeispiel: `imGeltungsbereich := false` bei 20 001 m² und 20 Jahren und 1 Tag: Tatbestand `ja`, `genehmigungspflicht = none`. Der Docstring spricht zudem von „allen vier Voraussetzungen“, der Satz hat drei.
Abhilfe: „im Geltungsbereich liegt“ streichen (oder den Satz über `genehmigungspflicht` führen) und „drei“ schreiben.

**5. VGVG: Beim Pfandrecht gilt das „genau dann“ für den Tatbestand, nicht für die Pflicht.** Befund zu `pfand_offen_gdw`. Gegenbeispiel: `auslaenderPflicht { pfandBank with gleichgestellt := ja } = nein`, obwohl genau eines der Merkmale zutrifft. Auch der Satz in `site/befunde.md` („beim Pfandrecht einer Bank … bleibt offen“) setzt voraus, dass die Bank nicht nach § 3 gleichgestellt ist und kein Fall des § 9 vorliegt.
Abhilfe: „der Tatbestand des § 7 Abs 1 lit f“ schreiben; in `site/befunde.md` die zwei Annahmen nennen.

## Klasse 4 (kleinere Unschärfen)

**6. S.GVG § 29 Abs 1 (Kumulationsprinzip) fehlt unter „Nicht modelliert“.** Die Zustimmung darf nicht erteilt werden, wenn nach einem anderen Abschnitt zu versagen wäre oder dessen Voraussetzungen fehlen. `voraussetzungenErfuellt = ja` betrifft nur §§ 8 und 9; § 29 nennen.

**7. S.GVG § 9 Abs 1 Z 8 lit a: Bezug der 0,1 ha.** `liegtVor … .eintrittsrecht` verlangt immer mehr als 1 000 m². Im Wortlaut („an landwirtschaftlichen Grundstücken oder an land- und forstwirtschaftlichen Grundstücken mit einer Fläche von mehr als 0,1 ha“) kann sich die Fläche auch nur auf die zweite Gruppe beziehen; bei 500 m² Ackerland sagt das Modell `nein`. Als Lesart nennen.

**8. Entfaltungen ohne Kennzeichnung.** `gehemmt_ohne_zustimmung`, `erteilt_nicht_gehemmt`, `pachtfall_traegt`, `genehmigung_nicht_geregelt`, `z1_ohne_landwirt_nein`, `ausschluss_macht_nein`, `gleichgestellt_frei`, `auslaender8_vertrag` folgen unmittelbar aus den Definitionen; einige stehen in Befunden und Modultabelle. Im Docstring als ausgewiesen kennzeichnen.

**9. Annahmen in zwei Fragen.** `frage_vbg_pfand` nennt nicht, dass kein Fall des § 9 vorliegt. `frage_stmk_pacht_grenze` nennt nur „Geltungsbereich eröffnet“, nicht Inländerin und Vertrag unter Lebenden (anders als `frage_stmk_pacht`).

## Geprüft ohne Fund

* VGVG § 3 Abs 1 und 2 und § 9 Abs 1 lit a, b, l (nur Eigentum, unbebaut, höchstens 300 m², bewilligte Teilung); lit c bis k als Wertung.
* StGVG § 4, § 5 Abs 1 und 2, § 6 Abs 1, § 8 Abs 1, 4 und 5, Antragsfrist des § 7 Abs 1.
* S.GVG § 7 Abs 1 Z 1, 2 und 4, § 7 Abs 2 Z 1 lit a, § 8 Abs 1, die Liste des § 9 Abs 2.
* Alle Fragen beginnen mit Ja, Nein oder Offen und folgen aus den Sätzen.

## Erledigung

| Fund | Getan |
|---|---|
| 1 | § 10 StGVG (`LST40031127`) zitiert und als Wertung `versagung10` (Voreinstellung offen) vor die Gründe des § 8 gezogen; `versagung_geht_vor`, Beispiel `beispiel_versagung10`; §§ 9, 11 und 8a Abs 3 unter „Nicht modelliert“ |
| 2 | Befund auf § 7 eingeschränkt |
| 3 | Annahme ‚unter Lebenden‘ in Kopf und an `voraussetzung6` |
| 4 | Befund und Docstring berichtigt (drei Voraussetzungen, ohne Geltungsbereich) |
| 5 | ‚Tatbestand des § 7 Abs 1 lit f‘; Annahmen in `site/befunde.md` |
| 6 | § 29 Abs 1 S.GVG unter ‚Nicht modelliert‘ |
| 7 | Lesart im Kopf |
| 8 | Sätze als ausgewiesen gekennzeichnet, Modultabellen nennen andere Sätze |
| 9 | Annahmen in beiden Fragen ergänzt |

Zusätzlich: Die Modulköpfe nennen jetzt das gelesene Übergangsrecht (S.GVG §§ 71 bis 73, StGVG §§ 58 bis 58f, VGVG §§ 33, 34, 36), das vorher als ungeprüft bezeichnet war.

## Zweite Gegenprüfung (nur die Lean-Aussagen)

Geprüft: die drei Module, `Fragen/GrundverkehrDrei.lean` und der Eintrag in `site/befunde.md`. Alle Hypothesen erfüllbar, alle Felder gelesen.

| Klasse | Fund | Getan |
|---|---|---|
| 2 | `versagt_schliesst_voraussetzungen_aus`: Prosa sprach von einem vorliegenden statt einem durchschlagenden Grund | Befund und Docstring berichtigt |
| 3 | VGVG: Befund zu `auslaender8_ja_gdw` ohne Gleichstellung; § 9 und § 3 bei Ausländern ohne Beispiel; StGVG: unbewiesener Nachsatz zu `z1_ohne_landwirt_nein` | Befund ergänzt, Beispiele ergänzt, Nachsatz als Lesart geführt |
| 4 | Sätze ohne anwendendes Beispiel, nie erreichte Ausgänge, Kennzeichnung als ausgewiesen, Land und Gemeinde bei § 6, Wortwahl | Beispiele ergänzt, Befunde gekennzeichnet und eingeschränkt |

## Nachtrag: abschließende Durchsicht (22. 12. 2026)

| Fund | Getan |
|---|---|
| `SbgGVG/Genehmigung.lean`: § 9 Abs 1 Z 8 lit a war auf eine Lesart der Fläche festgelegt, ohne Satz zum Unterschied | bei rein landwirtschaftlichen Grundstücken bis 0,1 ha `offen` (`eintrittFlaeche`, `eintrittsrecht_offen_gdw`, `beispiel_eintrittsrecht_landwirtschaftlich`) |
| `StmkGVG/Genehmigung.lean`: alle Befunde und die Schlüsselsätze der Modultabelle entfalteten nur Definitionen | zwei Befunde mit eigenem Beweis (`verpachtung_pflicht_im_geltungsbereich`, `nichtlandwirt_nur_ohne_interessenten`), die übrigen Sätze ausgewiesen und aus den Befunden genommen |
| `VGVG/Genehmigung.lean`: `ausschluss_gdw` und `auslaender8_ja_gdw` als Befund und Schlüsselsatz; `litA_ohne_ausnahme_einig` umständlich formuliert | ausgewiesen und aus Befunden und Modultabelle genommen; Satz nennt das Ergebnis selbst |
| `Fragen/GrundverkehrDrei.lean`: Annahme zur Staatsangehörigkeit betraf die Verpächterin; § 4 StGVG stellt auf die Person ab, die das Recht erwirbt | Annahme betrifft die Pächterin |
| §§ 6a, 10 bis 32 VGVG und §§ 29, 31 StGVG fehlten unter ‚Nicht modelliert‘ | ergänzt, mit der zivilrechtlichen Wirkung |
