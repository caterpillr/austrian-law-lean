# Review vor dem PR: Salzburger Fiakergesetz, Steiermärkisches Geländefahrzeugegesetz (29. 12. 2026)

Geprüft: `SlbgFiakerG/Unternehmen.lean`, `StmkGelaendefahrzeugG/Verwendung.lean`, `Fragen/FiakerGelaende.lean` gegen den Volltext beider Gesetze in Kraft am 30. 12. 2026
und die Rechtssätze bzw. den Beschlusstext zum Geländefahrzeugegesetz. Die Fragen wurden vor dem Lesen der Definitionen selbst beantwortet. Kein RIS-Abruf, kein Build.

Klasse 1 (verdrehte Ungleichung, Rundung): **kein Fund.** 14/15 Tage, 1/2 Strafen, 2/3 Übertretungen, 3.700,00/3.700,01 Euro, 1.453,00/1.453,01 Euro und die Stichtage stimmen.

## Klasse 2 (sachlicher Widerspruch)

1. **`frage_fiaker_ohne_gegenseitigkeit`: Richtung vertauscht.** Die Frage betrifft eine Salzburger Bewilligung und Fahrten im anderen Bundesland, die Antwort
   verlangt „eine Bewilligung nach § 4 des Salzburger Fiakergesetzes“. § 3 Abs 2 regelt nur Gäste aus anderen Ländern in Salzburg; die hat man hier schon, und was drüben gilt, sagt dieses Gesetz nicht.
   Korrektur: „Sie haben eine oberösterreichische Bewilligung, aber es besteht keine Gegenseitigkeit: Brauchen Sie in Salzburg eine Bewilligung? Ja …“ (Satz bleibt `gastregelGreift ⟨ja, nein, 14⟩ = nein`).
2. **`frage_gelaende_wagen`: „Führt der Weg nicht dorthin, gilt das Verbot“** ist so nicht richtig. Auf einem befestigten Fahrweg gilt das Gesetz nach § 1 Abs 1 gar nicht, und
   § 2 Abs 2, Abs 3 lit a oder b oder eine Bewilligung können tragen. „nicht öffentlich befahrbar“ lässt die befestigten Fahrwege weg.
   Korrektur: „… dann greift die Anrainer-Ausnahme nicht; auf öffentlichen Straßen und befestigten Fahrwegen gilt das Gesetz nicht (§ 1 Abs 1); andere Ausnahmen bleiben möglich.“
3. **`SlbgFiakerG`, Befund „Untersagung nur bei hinreichendem Grund“:** „nur bei“ behauptet eine notwendige Bedingung, `untersagungVorgeschrieben` gibt ohne Grund aber `offen` (Kopf „Hinreichende Bedingung“).
   Korrektur: Titel „Zwei Gründe verlangen die Untersagung“. Ebenso `StmkGelaendefahrzeugG`, Befund „Verfall“: „erst mit der Bedingung“ → „mit der Bedingung des Abs 2 steht die Befugnis fest, sonst `offen`“.

## Klasse 3 (überzogen, fehlende Teile)

4. **`frage_fiaker_gastfahrt`:** „genügt Ihre auswärtige Bewilligung“ verschweigt § 3 Abs 2 Satz 3: § 5 gilt, die Lenker brauchen also die Kenntnisse samt Prüfung und Bestätigung nach § 5 Abs 1 und 2.
   Korrektur: Satz ergänzen; „ihr Fehlen hat nach dem Gesetz keine Folge“ → „eine Folge für die Ausnahme ordnet das Gesetz nicht ausdrücklich an“.
5. **`Lenkerfall.verurteilungAlsLenker` (§ 5 Abs 3 lit b):** Die Verweisung auf § 4 Abs 2 lit a (über 3 Monate, über 180 Tagessätze oder § 222 StGB; nicht getilgt, nicht beschränkt) ist ein nacktes `Bool`.
   Eine getilgte oder geringe Verurteilung kann so als `true` eingegeben werden und gibt `ja`. Korrektur: die vier lit-a-Felder als eigene Struktur, in `Verlaesslichkeitsfakten` und `Lenkerfall` verwenden, `verurteilungAlsLenker` daraus und aus „Tat als Lenker“ berechnen.
6. **`Verlaesslichkeitsfakten`:** Die Schwellen sind fertige `Bool`, kein Grenzfall ist gezeigt. Korrektur: `tagessaetze : Nat` mit `180 < tagessaetze` und Satz 180 `nein` / 181 `ja`; Freiheitsstrafe entsprechend oder ausgewiesen als Eingabe.
7. **„Zwei Wochen“ (`gastregelGreift`):** Die Lesart „alle Tage zusammen“ nennt keine Gegenlesart. „durch einen Zeitraum von höchstens zwei Wochen“ kann auch einen zusammenhängenden Zeitraum meinen; 14 einzelne Wochenenden ergeben heute `ja`.
   Korrektur: Gegenlesart nennen und bei nicht zusammenhängenden Tagen `offen` (Eingabe), mit Satz.
8. **Befund „Gastfahrt“:** zweimal „greift sie nie“, bewiesen sind nur Einzelwerte. Korrektur: `∀ g, 14 < g.tageImJahr → gastregelGreift g = nein` und `∀ g, g.auswaertigeBewilligung = nein → gastregelGreift g = nein`.
9. **`ja` von `verbotGreiftNicht` heißt nicht „darf fahren“.** Befund „Anrainer … darf … verwenden“ und die Antwort „Ja“ in `frage_gelaende_wagen` lassen § 5 Abs 1 und 5 (nicht zugelassene Fahrzeuge: Anzeige, Zulassungsbescheinigung, Kennummertafel),
   § 8 Abs 1 und 2 (Bescheinigung, Lenkverbot) und § 7 weg. Korrektur: „das Verbot des § 2 Abs 1 gilt nicht“ und die weiteren Pflichten in einem Satz nennen.

## Klasse 4 (Unschärfen)

10. `frage_fiaker_lenker`: „schwerer“ → „schwerwiegender Übertretungen, die Sie als Lenker eines Fuhrwerks begangen haben“; „Darf“ → „Muss“.
11. `frage_fiaker_strafe`: Antwort auf „Wie hoch“ beginnt mit „Ja“.
12. `StmkGelaendefahrzeugG`, Kopf: „Der Text sagt es nicht ausdrücklich“ zur Abschließendheit; § 2 Abs 1 sagt „soweit … nicht anderes bestimmt ist“. „§ 10 … nicht modelliert“ neben „`bewilligt` (oder nach § 10)“ präzisieren (Voraussetzungen nicht modelliert).
13. „Geltungsbeginn“: Für § 2 Abs 2 lit h und i ist die Quelle § 16 Abs 7, nicht der Anmerkungsteil. `gastregelGreiftAm` nennt „§ 3 Abs 2 und 3 seit 1. August 2010“, Abs 3 wurde 2017 geändert (§ 15 Abs 8). `untersagungsDauer` hat keine `…Am`-Fassung.
14. `StmkGelaendefahrzeugG`, „Rechtsprechung“: „Recherche-Zwischenspeicher“ gehört nicht in den Modulkopf. Die Rechtssätze sind jetzt gelesen: VwGH 29. 1. 2007, 2006/10/0241 (Trainingsstrecke ohne Bewilligung nach § 2 Abs 1 verboten; Parteistellung der Nachbarn nach § 10),
    VwGH 12. 10. 1995, 95/06/0120 (§ 10 Abs 2 ersetzt die Raumordnung nicht), LVwG Steiermark 2. 5. 2014 (keine Parteistellung der Nachbarn mehr). Mindestens einen Satz mit ECLI übernehmen.
15. `SlbgFiakerG`, „Nicht modelliert“: § 14 Abs 2 (Altlenker ohne Prüfung) fehlt; § 15 Abs 7 (Bedeutung von „rechtskräftig“ seit 2014) ist nicht erwähnt.
16. `Dauer` hat einen offenen Ausgang, aber weder `Verfeinerbar` noch `Monoton` (AGENTS.md 3.2).

## Bisher ungelesene Paragraphen (Stmk)

| § | Wirkung auf ein modelliertes Ergebnis |
| --- | --- |
| 3 | Ansuchen; Abs 5 generelle Bewilligung für Probe- und Versuchsfahrten fällt unter `bewilligt`. |
| 4 | Bewilligung nur für die Zwecke des Abs 1 lit a bis e; Abs 7: andere Bewilligungen werden nicht ersetzt, `ja` betrifft nur dieses Gesetz. |
| 5 | Anzeige und Kennummer bei nicht zugelassenen Fahrzeugen (§ 2 Abs 2 lit e bis g, i, Abs 3); Befund 9. |
| 6 | Evidenz, keine. |
| 7 | Betriebspflichten: auch eine ausgenommene Fahrt kann strafbar sein (§ 12 Abs 1); Befund 9. |
| 8 | Lenkverbot (Abs 2) schließt das Lenken trotz Ausnahme aus; Befund 9. |
| 9 | Aufhebung: `bewilligt` meint eine noch aufrechte Bewilligung. |
| 10 | Veranstaltungs- und Trainingsbewilligung (höchstens 2 Jahre, 3 Werktage je Woche); durch `bewilligt` gedeckt, kein § 4 nötig (Abs 3). |
| 11 | Anhörung und Parteistellung der Gemeinde, keine. |
| 13 | Mitwirkung, keine. |
| 14 | Übergang für bei Inkrafttreten verwendete Fahrzeuge; für Stichtage ab 2020 ohne Wirkung (ebenso §§ 14a, 14b). |
| 15 | Inkrafttreten mit Kundmachung, keine. |
| 16 | Stützt die Stichtage (Abs 4, 6, 7); ändert kein Ergebnis. |

Rechtsprechung: Keiner der vorliegenden Texte entscheidet § 2 oder § 12 anders als das Modell.

## Außerhalb der semantischen Prüfung

`AustrianLawLean.lean` und `site/module.md` nennen die beiden Module im Arbeitsbaum noch nicht, und `stand/` hat keine Einträge für 10000905 und 20000964. Vor dem PR einpflegen.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 Frage zur Gegenseitigkeit verkehrt | Neu gefasst (auswärtige Bewilligung, Fahrt in Salzburg). |
| 2 Frage Geländewagen | Neu gefasst: befestigte Fahrwege und öffentliche Straßen außerhalb des Gesetzes, § 5 genannt. |
| 3 Überschriften der Befunde | „Zwei Gründe verlangen die Untersagung“; Verfall ohne „erst“. |
| 4 § 5 bei Gästen, Anzeige | In der Antwort ergänzt. |
| 5, 6 Verurteilung und Schwellen als `Bool` | Als festgestellte Tatsachen dokumentiert (Doc des Felds); kein Umbau der Struktur. |
| 7 Gegenlesart „ein Zeitraum“ | Feld `einZeitraum`; verstreute Tage höchstens `offen` (`fiaker_gast_verstreut`). |
| 8 „nie“ ohne Allsatz | `gast_ueber_14_nie`, `gast_ohne_bewilligung_nie`. |
| 9 `ja` ist keine Fahrerlaubnis | In Lesarten, Befunden und Frage gesagt. |
| 10, 11 Fragen Lenker und Strafe | Neu gefasst. |
| 12 Stmk-Kopf zur Liste, § 10, § 9 | Berichtigt. |
| 13 Fassungen | § 16 Abs 7 genannt, § 3 Abs 3 (2017) im Doc, `untersagungsDauerAm`. |
| 14 Rechtsprechung Stmk | Satz zum Zwischenspeicher ersetzt; keine Entscheidung zitiert (kein ECLI-Satz). |
| 15 Salzburg „Nicht modelliert“ | § 14 Abs 2 und § 15 Abs 7 ergänzt. |
| 16 `Verfeinerbar` | Instanz für `Dauer`, `untersagungsDauer_monoton`. |
| Prüfung der Sätze: Docstring Gegenseitigkeit, Docstring § 12 Abs 2, Modultabelle, Beispiel Nebenstrafe | Berichtigt und ergänzt. |
