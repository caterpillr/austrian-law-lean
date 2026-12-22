# Review: AlVG-Allaussagen zu §§ 20, 21a, 22, 23, 24, 25, 35 bis 37, 22. 12. 2026

Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Geprüft: `AlVG/LeistungshoeheAllaussagen.lean`,
`AlVG/NotstandshilfeEinkommenAllaussagen.lean`, `AlVG/PensionsleistungenAllaussagen.lean`, `AlVG/RueckforderungAllaussagen.lean`, die vier
zugehörigen Dateien unter `Fragen/` und die Einträge dazu in `site/befunde.md`, jeweils gegen die Definitionen der Ausgangsmodule.
Nachgeschlagen (je eine Abfrage): VwGH zu „AlVG §25“, § 3 EStG 1988. Nicht gebaut (`lake build` nicht ausgeführt). Nichts geändert.

Funde: Klasse 1: 2, Klasse 2: 3, Klasse 3: 5, Klasse 4: 7. Keine verdrehte Ungleichung gefunden; die Hypothesen der Sätze sind erfüllbar.
Die Klassen folgen hier der Schwere: 1 falsch zum Recht, 2 Widerspruch, 3 überzogen, 4 Unschärfe.

## Klasse 1: falsch zum Recht

**1.1 Vorsatz bei unwahren Angaben.** `Fragen/RueckforderungAllaussagen.lean`, `frage_unwahre_angaben`: „Annahme: … ‚wissentlich‘ ist nicht verlangt“.
Nach ständiger Rechtsprechung des VwGH setzen die Tatbestände des § 25 Abs 1 Satz 1 Verschulden voraus, die ersten beiden (unwahre Angaben, Verschweigung)
zumindest bedingten Vorsatz (Stammrechtssatz Ra 2020/08/0177, hier über Ra 2025/08/0044 vom 20. 8. 2025, ECLI:AT:VWGH:2025:RA2025080044.L01).
Gegenbeispiel: schuldlos falsche Angabe, die nicht auffallen musste; die Antwort ergäbe Ersatzpflicht.
Beheben: in der Frage und im Docstring die Annahme ersetzen durch „die unwahren Angaben wurden zumindest mit bedingtem Vorsatz gemacht (VwGH)“; im Kopf von
`AlVG.RueckforderungAllaussagen` (`## Befunde`, Annahmen) dasselbe nennen, weil `ersatz_ja_bei_feststehendem_tatbestand` das `Bool` so liest. Im
Ausgangsmodul (nicht Teil dieser Dateien) den Docstring von `Rueckforderung.Tatbestaende.unwahreAngaben` und `## Rechtsprechung` ergänzen.

**1.2 Unfallrente im Steuerbescheid.** `Fragen/NotstandshilfeAllaussagen.lean`, `frage_unfallrente_haelfte`: Eine Rente aus der gesetzlichen
Unfallversicherung „steckt im Einkommen laut Steuerbescheid“. Solche Geldleistungen sind nach § 3 Abs 1 Z 4 lit c EStG 1988 steuerfrei, also nicht im
Einkommen nach § 2 Abs 2 EStG. § 36a Abs 3 Z 1 AlVG nennt von § 3 Abs 1 Z 4 nur lit a und lit e. Wer dem Modell folgt und die Rente nur in
`unfallversorgungBezuege` einträgt, bekommt ein um die halbe Rente **vermindertes** Einkommen.
Beheben: Die Frage nicht mit dem Steuerbescheid begründen: Die Rente ist steuerfrei, der Aufrufer muss sie voll in die Summe aufnehmen (etwa
`hinzurechnungen`), damit die Hälfte zählt; das als Lesart des § 36a Abs 2 Satz 4 ausweisen. Ebenso die Annahme 2 im Kopf des Allaussagen-Moduls und die
Docstrings zu `einkommen_unfall_haelfte_einzeln` („im EStG-Einkommen enthaltener Bezug“); im Ausgangsmodul Annahme 2 und `## Spannungen` nachziehen.

## Klasse 2: Widersprüche

**2.1 Geringfügigkeitsgrenze.** `Fragen/LeistungshoeheAllaussagen.lean`, `frage_nebenverdienst_unter_grenze`: 551,10 € sei „ein Beispielwert, nicht die
geltende Grenze“. 551,10 € ist die Grenze 2026 (`ASVG.Pflichtversicherung.grenze2026`, dort als Lesart zu § 810 Abs 3 ASVG). Beheben: „Grenze 2026 (siehe
`ASVG.Pflichtversicherung.grenze2026`), hier als Eingabe“.

**2.2 „Kein Gutachten“.** `AlVG/PensionsleistungenAllaussagen.lean`, `zuerkennung_minderung_ohne_gutachten_nein`: Docstring „Arbeitsfähigkeit nicht als
fehlend feststeht (kein Gutachten oder eines, das sie bejaht)“. Ohne Gutachten gilt im Modell die Vermutung: `arbeitsfaehigkeitFehlt none true = true`
(§ 23 Abs 4 Satz 3), dann kann die Zuerkennung `ja` sein. Der Satz sagt nur: ist `arbeitsfaehigkeitFehlt = false`, ist das Ergebnis `nein`. Beheben:
Klammer ersetzen durch „(ein Gutachten bejaht sie, oder es gibt keines und die Vermutung des Abs 4 Satz 3 greift nicht)“, Satz sprachlich reparieren; der
Name sagt mit „ohne_gutachten“ ebenfalls mehr, besser `…_arbeitsfaehig_nein`.

**2.3 Spanne der fünf Jahre.** `AlVG/NotstandshilfeEinkommenAllaussagen.lean`, Kopf und Docstring von `frist_laenge`: „die tatsächliche Spanne 1826 bis 1827“.
Vom 1. 3. 2096 bis 1. 3. 2101 sind es 1825 Tage (2100 ist kein Schaltjahr); der Satz gilt für alle Jahre ab 2000. Beheben: „die Beispiele zeigen 1826 und
1827“, ohne Aussage über die tatsächliche Spanne.

## Klasse 3: überzogen

**3.1** `AlVG/NotstandshilfeEinkommenAllaussagen.lean`, `pauschalierung_nur_durchschnittssaetze`: „mit ihr beträgt er genau ein Zehntel“. Bewiesen nur für
`andereSelbstaendigeErwerbstaetigkeit = true` (bei Land- und Forstwirtschaft 0, `pauschalierung_land_forst_null`). Beheben: „bei anderer selbständiger
Erwerbstätigkeit mit Durchschnittssätzen ein Zehntel, abgerundet“.

**3.2** `site/befunde.md`, „Rückforderung von Arbeitslosengeld“: „Ersatzpflicht für jede Eingabe `ja`, sobald ein Tatbestand … feststeht“. Ohne Maßnahme ist
sie `nein` (`ersatz_ohne_massnahme`). Beheben: „bei getroffener Maßnahme“ einfügen; „beim Steuerbescheid“ zu „bei Rückforderung nur wegen des Steuerbescheids“.

**3.3** `site/befunde.md`, „Notstandshilfe …“: „feste Sätze und die Winterfeiertagsvergütung ändern das Einkommen nie“ ohne die Annahme, dass sie in der Summe
des EStG-Einkommens enthalten sind; „für jeden Beginn“ gilt für gültige Daten ab 2000. Beheben: beides ergänzen.

**3.4** `site/befunde.md`, „Fenster der Korridorausnahme und Vorschuss“: Unter „Für alle Eingaben bewiesen“ steht auch der 29. Februar; das ist nur das Beispiel
2028/2029 (`korridor_schalttag_beispiel`). Beheben: als Beispiel und Lesart absetzen.

**3.5** `Fragen/LeistungshoeheAllaussagen.lean`, `frage_ueber_grenze`: „eine Entscheidung dazu ist nicht gefunden“. Abgefragt wurde laut Ausgangsmodul nur die
Justiz, VwGH und VfGH nicht. Beheben: „in der Justiz-Abfrage nicht gefunden; VwGH und VfGH nicht abgefragt“.

## Klasse 4: Unschärfen

**4.1 Entfaltungen ohne Ausweis und als Schlüsselergebnis.** Als „ausgewiesen“ kennzeichnen und aus `-- Modultabelle:`, `## Befunde` und `site/befunde.md` nehmen:
- `LeistungshoeheAllaussagen`: `anrechnungTag_null_gdw` (in der Modultabelle), `schulungszuschlag_traeger_null`, `familienzuschlagKind_ja_nur_wenn`,
  `familienzuschlagPartner_ja_nur_wenn`; `vorUebergehend_abwaerts` und `anrechnungTag_tage_antiton` sind nur im Kopf, nicht im Docstring ausgewiesen.
- `NotstandshilfeEinkommenAllaussagen`: `einkommen_unfall_haelfte_einzeln` und `fortbezug_ausserhalb_hat_vorrang` (beide in der Modultabelle),
  `fortbezug_ausserhalb_gdw`, `fortbezug_ermessen_gdw`, `fortbezug_offen_gdw`, `fortbezug_bedingungen_fehlen_gdw`.
- `PensionsleistungenAllaussagen`: `korridor_ja_gdw` (im Docstring „Umformung“, trotzdem in Modultabelle und Befunden), `vorschuss_ja_gdw`,
  `zuerkennung_ohne_wartezeit_nein`, `uebergang_hoechstens_ohne_kv`, `hoehe_gleich_gebuehrend_gdw`.

**4.2** `RueckforderungAllaussagen`, Kopf: „Der einzige Satz, der nur eine Definition ausrollt (`dritte_gdw`)“ trifft nicht zu, ebenso
`ersatz_ohne_massnahme`, `rueckforderungsBetrag_deckel`, `rueckforderungWochen_grenzen`, `rueckforderungWochen_mono` (in der Modultabelle),
`sonderbeitrag_hoehe`, `dritte_vorsatz_oder_grobe_gleich`. Beheben: „der einzige“ streichen und diese ausweisen.

**4.3** `NotstandshilfeEinkommenAllaussagen`: Der Baustein „unter Annahme 2 … Der Posten ist in der Summe enthalten“ steht auch bei `einkommen_hinzurechnung_additiv`,
`einkommen_pauschalierung_additiv`, `hinzurechnung_mono`, `pauschalierung_nur_durchschnittssaetze`, `monatswert_ohne_taetigkeit_null`, wo er nichts bedeutet.
Beheben: dort streichen (nur „Ausgewiesen“), im Kopf ebenso trennen.

**4.4** `PensionsleistungenAllaussagen`, `korridor_ja_gdw`: „die Wertung der Beendigung allein entscheidet, ob `ja` überhaupt möglich ist“; auch das Fenster
entscheidet. Beheben: „ohne begünstigte Beendigung ist `ja` nie möglich“.

**4.5** `RueckforderungAllaussagen`, `aufrechnung_scharf`: „bei ungerader Leistung genau einen Cent“ steht nicht im Satz (nur `≤ … + 1`). Beheben: Zusatz
streichen oder als Satz ergänzen.

**4.6** `Fragen/NotstandshilfeAllaussagen.lean`, `frage_zeitraum_52_wochen`: „Ein kürzerer Zeitraum geht immer.“ Beheben: „solange das Ende nicht vor dem Beginn
liegt (`zeitraum_kuerzer_zulaessig`)“.

**4.7** `Fragen/RueckforderungAllaussagen.lean`, `frage_aufrechnung`: „Ich habe 3 001 Euro Leistung bekommen“; aufgerechnet wird nach § 25 Abs 4 auf noch zu
erbringende Leistungen. Beheben: „Mir stehen 3 001 Euro Leistung zu“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 ‚wissentlich‘ nicht verlangt | bestätigt (VwGH Ra 2025/08/0044): Frage, Annahme, Docstring `Tatbestaende.unwahreAngaben` und Spannung in `AlVG.Rueckforderung` ergänzt; keine Definition geändert |
| 1.2 steuerfreie Unfallrente | bestätigt (§ 3 Abs 1 Z 4 lit c EStG, § 36a Abs 3 Z 1): Frage rechnet den Bezug voll in die Summe, als Lesart im Grundmodul und im Kopf genannt |
| 2.1 551,10 € als Beispielwert | auf den Wert 2026 berichtigt |
| 2.2 ‚kein Gutachten‘ | Docstring berichtigt, Satz in `zuerkennung_minderung_ohne_feststellung_nein` umbenannt |
| 2.3 Spanne 1826 bis 1827 | auf Beispiele beschränkt |
| 3.1 Pauschalierung ein Zehntel | Einschränkung und Abrundung genannt |
| 3.2 bis 3.4 Befunde | Bedingungen ergänzt |
| 3.5 ‚keine Entscheidung gefunden‘ | nur Justiz abgefragt, so gesagt |
| 4.1 Entfaltungen | markiert; Modultabellen umgestellt |
| 4.2 ‚der einzige‘ | berichtigt |
| 4.3 Floskel ‚Annahme 2‘ | auf die zwei Sätze beschränkt, für die sie gilt |
| 4.4 `korridor_ja_gdw` | umformuliert |
| 4.5 ‚genau einen Cent‘ | gestrichen |
| 4.6, 4.7 Fragen | umformuliert |
