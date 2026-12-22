# Review: UGB Rechnungslegung, Allaussagen und Fragen (§§ 206 bis 209, 236 bis 242, 244 bis 246, 262 bis 264), 22. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: die neuen Module `UGB/*Allaussagen.lean` zu diesen Paragraphen und die vier neuen Dateien unter `Fragen/`, gegen die Definitionen der Ausgangsmodule. Normtexte: `.ris-cache/` (§§ 239, 242, 245, 246) und die Zitate in den Köpfen der Ausgangsmodule; keine RIS-Abfrage. Frühere Reviews vom 21. 12. 2026 zu denselben Modulen samt Erledigung wurden gelesen und nicht wiederholt. Die Bibliothek wurde nicht gebaut und das Gate nicht gelaufen (nur `tools/module_erzeugen.py --pruefen`: in Ordnung). Geändert wurde nichts außer dieser Datei.

**Urteil: nach Korrekturen mergen.** Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 5. Keine verdrehte Ungleichung, keine unerfüllbare Hypothese; die Grenzen (14 Millionen Euro, 10 % und 5 %, 90 %, weniger als drei Personen, mehr als zwölf Monate) stimmen.

## Klasse 1 (verdrehte Ungleichungen, falsche Rundung)

Keine.

## Klasse 2 (Text und Modell oder Prosa widersprechen sich)

**1. Negative Mehrwerte: Die Antwort „200 Euro“ hängt an einer Lesart, die nicht als Abweichung vom Text benannt ist.** `Fragen/AssoziierteAllaussagen.lean`, `frage_reihenfolge_zuordnung`; `UGB/AnteilmaessigeKonsolidierungAssoziierteAllaussagen.lean`, Kopf (Zeile 10) und Befund zu `rest_pos_formel`. § 264 Abs 2 Satz 1 ordnet zu, „als deren beizulegender Zeitwert höher oder niedriger ist als ihr Buchwert“. Das Modell lässt bei positivem Unterschiedsbetrag den niedrigeren Zeitwert weg („nur bei gleichem Vorzeichen“). Gegenbeispiel mit den Zahlen der Frage (1 000; 300, −200, 500): Wer alle Mehrwerte zuordnet, auch den negativen, erhält 1 000 − (300 − 200 + 500) = 400 Euro, nicht 200. Der Kopf sagt nur, der Text nenne weder die Reihenfolge noch das Vorzeichen bei Schulden; dass er den niedrigeren Zeitwert ausdrücklich nennt, steht nirgends.
Abhilfe: In Kopf und Antwort die Lesart samt Gegenlesart nennen und mit einem Satz zeigen (etwa `restNachZuordnung 100000 [30000, -20000, 50000] = 20000 ∧ 100000 - [30000, -20000, 50000].sum = (40000 : Int)`), nach AGENTS 3.2 („Offene Lesarten nicht im Code entscheiden“). Die Definition `zugeordnet` liegt im Ausgangsmodul; ob sie geändert wird, ist eine eigene Frage und sollte dort als Spannung oder Wortlautfrage stehen.

## Klasse 3 (überzogen oder Voraussetzung fehlt)

**2. § 245 Abs 2 Z 3 gilt nicht für jedes übergeordnete Mutterunternehmen.** `UGB/KonzernabschlussPflichtAllaussagen.lean`, Kopf (Zeile 29, „alle fünf Voraussetzungen nötig“), `voraussetzungenAbs2_ja_gdw` und `voraussetzungenAbs2_nein_gdw`. Z 3 verlangt die Prüfung nur beim „befreienden Konzernabschluss eines übergeordneten Mutterunternehmens nach Abs. 1 Z 2“ (Drittland). Gegenbeispiel: Mutter in der EU, Abschluss ungeprüft, `z3 = .nein` eingegeben: `befreiung` liefert `ausgeschlossen`, obwohl Z 3 nicht einschlägig ist.
Abhilfe: Im Kopf und in den Docstrings sagen, dass `z3` bei Sitz in der EU oder im EWR als `.ja` (nicht einschlägig) zu übergeben ist.

**3. `frage_kleine_ag_ereignisse`: Die Einschränkung des § 238 Abs 1 Z 11 fehlt.** `Fragen/AnhangAngabenAllaussagen.lean`. Die Antwort „Ja“ lautet unbeschränkt auf „Ereignisse nach dem Abschlussstichtag“. Z 11 erfasst nur wesentliche Ereignisse, „die weder in der Gewinn- und Verlustrechnung noch in der Bilanz berücksichtigt sind“. Gegenbeispiel: ein unwesentliches oder schon in der Bilanz berücksichtigtes Ereignis.
Abhilfe: „Ja, über wesentliche Ereignisse, die weder in Bilanz noch in Gewinn- und Verlustrechnung berücksichtigt sind“.

**4. `frage_schwellen_alt_neu` und `frage_ausreisserjahr`: § 246 Abs 3 wird nicht als Annahme genannt.** `Fragen/Konzernabschluss.lean`. Beide Antworten sagen „befreit“ (Ja). Ist eines der verbundenen Unternehmen ein Unternehmen von öffentlichem Interesse, ist Abs 1 nicht anzuwenden (`groessenbefreiung true _ = .ausgeschlossen`); `befreitNachKennzahlen` und `wirksamBefreit` prüfen das nicht.
Abhilfe: In beide Fragen „kein verbundenes Unternehmen ist von öffentlichem Interesse“ aufnehmen.

## Klasse 4 (kleinere Unschärfen)

**5. Verweis auf einen Satz, den es nicht gibt.** `Fragen/Konzernabschluss.lean`, Zeile 16, Docstring von `frage_minderheit_verlangen`: `schwelle_eu_unter_14_mio` heißt `schwelle_eu_bis_14_mio` (Umbenennung nach dem Review vom 21. 12.). Der Bau der Webseite löst Namen in Code-Schrift gegen die API auf (`verify/check_links.sh`); vor dem PR ändern.

**6. „Der Rest ist nie größer als der Ausgangsbetrag“** (Assoziierte, Kopf Zeile 15) ist bei negativem Unterschiedsbetrag der Zahl nach falsch (−20 > −100). Richtig: „dem Betrag nach“.

**7. Entfaltungen ohne Kennzeichnung.** `AnhangAngabenAllaussagen`: `pflicht_alle_gruppe`, `pflicht_umsatz_gdw_gross`, `aufschluesselung_gdw`, `giltAlsDerivat_gdw`, `gruppe_nie_kleine_ag`. `UmlaufvermoegenWertansaetzeAllaussagen`: `abschreibungswert_le_kosten`, `abschreibungswert_le_markt`, `festwert_ja_gdw`, `festwertAnpassung_none_gdw`, obwohl der Kopf (Zeile 12) sagt, solche Sätze seien als „ausgewiesen“ gekennzeichnet. Abhilfe: kennzeichnen.

**8. Fundstellen in Konzern-Docstrings.** `pflicht_feststehend_trotz_offen` führt nur „§ 244 Abs 2 Satz 1 („stets“)“ an; die einheitliche Leitung steht in Abs 1 Satz 1. Der Titel des Moduls sagt „§§ 244 bis 249“, behandelt werden §§ 244 bis 246. `schwelle_antrag_ab_14_mio` sagt „davor entscheidet der zwanzigste Teil“; dieser Teil steht nicht im Satz (er folgt aus `antrag_minderheit_gdw_drittland` und `schwelle_drittland_bis_14_mio`).

**9. `frage_zuschreibung_deckel`** nennt nur die Annahme, dass die Gründe entfallen sind, nicht, dass es sich nicht um den Geschäfts(Firmen)wert handelt (im Theorem `false`; § 208 Abs 2). Ergänzen.

## Geprüft ohne Fund

* Richtungen der Ungleichungen in Niederstwert, Zuschreibung, Durchschnitt, Verbrauchsfolge, Zuordnung, Folgewert, Schwellen und Monotonien.
* Zahlen der Fragen (FIFO 2 000 und LIFO 3 000 Cent; 500 000 Euro bei 5 Millionen Nennkapital; Fünf-Jahres-Summen 15 und 20; 1 · 250 nicht durch 1 000 teilbar).
* § 239 Abs 2 („auch wenn sie im Geschäftsjahr oder später ausgeschieden sind“) und § 242 Abs 4 gegen den RIS-Text; kein Umkehrschluss in den Fragen dazu.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Lesart und Gegenlesart im Kopf und in der Antwort genannt; `frage_reihenfolge_zuordnung` zeigt den Unterschied (200 gegen 400 Euro). Die Definition `zugeordnet` des Ausgangsmoduls ist unverändert. |
| 2 | Kopf: Z 3 nur für das Mutterunternehmen nach Abs 1 Z 2. |
| 3, 4, 9 | Antworten und Annahmen ergänzt. |
| 5 | Name berichtigt. |
| 6, 8 | Formulierungen, Modultitel und Verweis angepasst. |
| 7 | Die genannten Sätze sind als ausgewiesen gekennzeichnet. |
