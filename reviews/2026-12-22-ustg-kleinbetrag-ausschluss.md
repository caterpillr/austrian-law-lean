# Review: Ausschlüsse der vereinfachten Rechnung (§ 11 Abs 6 UStG, Issue #1045)

Semantische Prüfung (Rechtstext, Logik, Lean) der Änderung in `AustrianLawLean/UStG/Rechnung.lean`, `AustrianLawLean/UStG/Belegformen.lean`, `AustrianLawLean/Pruefungen/Rechnung.lean`, `AustrianLawLean/Fragen/Unternehmenssteuern.lean` und `site/pruefungen/rechnung.md`, gegen § 11 (`NOR40273699`), § 19 (`NOR40273700`), Anhang Art 11 (`NOR40240455`) und Art 25 (`NOR40246183`). Kein Lean-Lauf und keine Mutation; die Lean-Ergebnisse sind aus dem Code gelesen. Gate nur teilweise ausgeführt.

## Ergebnis

Die im Wortlaut genannten Ausschlüsse sind vorhanden: übriges Gemeinschaftsgebiet (Abs 6), § 19 Abs 1 zweiter Satz und Abs 1c (Abs 6), Abs 1 Z 2a, innergemeinschaftliche Lieferung, Versandhandel nach Art 11 Abs 1 Z 4 und Art 25 Abs 4 (Art 11 Abs 5). § 19 Abs 1a, 1b, 1d und 1e sind zu Recht nicht ausgeschlossen. Die beiden Sätze des Abs 6 standen schon in der Fassung zum 30. Juni 2022 wortgleich. Die Zitate bestehen `tools/zitate.py`. Kein Fund der Klasse 1.

## Befunde

### Klasse 2 (unehrlicher Ergebnistyp, fehlende Annahme, Widerspruch)

1. **Z 2a lit a ist still entschieden**, `UStG/Rechnung.lean`, `Sonderfall.einfuhrVersandhandel`, `kleinbetrag`, `sonderfall_schliesst_klein_aus`. Der Satz „In diesen Fällen kommt Abs. 6 nicht zur Anwendung“ steht nach lit b. `UStG/RechnungUndTarif.lean` führt für lit a deshalb eine offene Lesart (`Kontext.schlussteilAuchLitA`, `Ausgang.lesartOffen`, `litA_nein_vereinfacht`). Das neue Modell sagt für beide literae fest „ausgeschlossen“ und meldet bei 100 Euro Empfänger und Nummer als Mängel. Die Bibliothek gibt so auf dieselbe Frage zwei Antworten. Richtig: lit a und lit b trennen und lit a als Lesart führen, oder die Entscheidung ausweisen (Kopf, Docstring, Befund) und mit `RechnungUndTarif` abgleichen.
2. **Frage zur Bauleistung ohne die tragende Annahme**, `Fragen/Unternehmenssteuern.lean`, `frage_kleinbetrag_bauleistung`. Ein Subunternehmer, der im Inland weder sein Unternehmen betreibt noch eine beteiligte Betriebsstätte hat, erbringt mit der Bauleistung an einen Unternehmer auch eine sonstige Leistung oder Werklieferung nach § 19 Abs 1 zweiter Satz. Dann schließt Abs 6 die vereinfachte Rechnung aus, und die Antwort „Ja“ ist falsch. Richtig: „als inländischer Subunternehmer“ in Frage und Docstring. Dieselbe Einschränkung gehört zum Befund „Inländische Bauleistungen gehören nicht dazu“ in `UStG/Rechnung.lean`.
3. **Dateikopf widerspricht dem Modell**, `UStG/Rechnung.lean`, Absatz „Verwaltungspraxis“ zu UStR 2000 Rz 1625. Dort steht weiter, das Modell schließe nur bei Reverse Charge im übrigen Gemeinschaftsgebiet aus, bilde § 19 Abs 1 zweiter Satz und Abs 1c nicht ab (**offen**), der Satz stehe „im Zitat oben nicht“, und die anderen Ausschlüsse seien im Wortlaut nicht geregelt. Alles ist überholt; die Ausschlüsse der Richtlinie stehen in Art 11 Abs 5 des Anhangs. Absatz neu fassen.
4. **`Vorsteuer.abzug` liest `sonderfall` nicht**, `UStG/Vorsteuer.lean`, `abzug`. `schuldetEmpfaenger` behandelt `.paragraf19Abs1Satz2` und `.paragraf19Abs1c` als Steuerschuld des Empfängers, auch bei `reverseCharge = false`. `abzug` verlangt dann weiter eine ordnungsgemäße Rechnung und sagt bei fehlendem Hinweis `rechnungMangelhaft`, obwohl bei § 19 nach § 12 Abs 1 Z 3 keine Rechnung nötig ist (so der Docstring von `abzug`). Die Eingabe ist neu möglich. Richtig: in `abzug` `schuldetEmpfaenger` verwenden (mit `abzug_braucht_rechnung` und den Folgesätzen) oder die Kombination als unmöglich abfangen bzw. als Annahme „`reverseCharge` ist mitzusetzen“ ausweisen.
5. **Steuerausweis bei der innergemeinschaftlichen Lieferung gilt als ordnungsgemäß**, `UStG/Rechnung.lean`, `mangelVoll`. `mangel { sonderfall := .innergemeinschaftlicheLieferung }` ist mit `steuerbetrag := true` (Voreinstellung) und beiden UID leer. Die Lieferung ist nach der Annahme steuerfrei; ein ausgewiesener Betrag ist nicht geschuldet und fällt unter § 11 Abs 12. Ausgewiesen ist das nur für das Dreiecksgeschäft („verbietet ihn nicht“). Richtig: eigener Mangel oder ausdrücklich unter „Nicht modelliert“ auch für die innergemeinschaftliche Lieferung.

### Klasse 3 (schwacher Satz, Lücke im Modell)

6. **Dreiecksgeschäft ohne den Pflichthinweis**, `mangelVoll`. Der Hinweis auf das Dreiecksgeschäft (Art 25 Abs 4) ist eine eigene Pflichtangabe, ohne die der Abnehmer nach Abs 5 die Steuer nicht schuldet. Eine Rechnung ohne ihn gilt als ordnungsgemäß. Das steht unter „Nicht modelliert“ und am Docstring von `ordnungsgemaess`, ein Feld wäre aber einfach.
7. **Frage zur innergemeinschaftlichen Lieferung**, `frage_kleinbetrag_innergemeinschaftlich`: Die Antwort nennt beide UID, der Satz beweist nur `uidEmpfaengerFehlt`. `uidLeistenderFehlt` ergänzen.
8. **Neue Fahrzeuge**: Art 11 Abs 5 gilt für alle Rechnungen über innergemeinschaftliche Lieferungen. `Sonderfall.innergemeinschaftlicheLieferung` nimmt neue Fahrzeuge aus (nur deren UID-Pflicht entfällt nach Abs 2), sodass für sie kein Konstruktor bleibt und `kleinbetrag` bei `.keiner` `true` geben kann. Praktisch bedeutungslos; im Docstring sagen.

### Klasse 4 (Prosa, Nachführung)

9. `UStG/Rechnung.lean`, Beispiel zum Kleinunternehmer: „außer bei Reverse Charge im übrigen Gemeinschaftsgebiet“ ist unvollständig (auch die Sonderfälle).
10. `UStG/RechnungUndTarif.lean`: „Umstellung aller bestehenden Aufrufer (Issue #1045)“ und „Die bisherigen Rechnungspfade bleiben bestehen“ sind nachzuführen.
11. `CORRECTIONS.md` hat keinen Eintrag, obwohl sich Antworten eines veröffentlichten Modells ändern (volle Angaben bei den Sonderfällen; bei `reverseChargeEu` jetzt UID, Hinweis und kein Steuerausweis).

## Gate (vor dem Commit zu beheben)

* `python3 tools/module_erzeugen.py --pruefen` schlägt fehl: `site/module.md` ist nach der neuen Zeile `-- Modultabelle:` nicht neu erzeugt.
* `NOR40240455` (Anhang Art 11) wird zitiert und steht in keiner Datei unter `stand/`; `verify/check_sources.sh` verlangt das. Der Eintrag zu Art 25 (`NOR40246183`) in `stand/UStG-1994-10004929.json` nennt `UStG/Rechnung.lean` noch nicht. `python3 tools/integrieren.py --eintraege AustrianLawLean/UStG/Rechnung.lean`, dann Hash nachtragen.

## Ohne Beanstandung

* `mangelVoll` je Fall: § 19 Abs 1 zweiter Satz und Abs 1c sowie `reverseChargeEu` verlangen UID des Empfängers und Hinweis und melden einen Steuerausweis (Abs 1a Satz 1 bis 3). Innergemeinschaftliche Lieferung: beide UID, kein Steuerbetrag nötig (Art 11 Abs 2). Versandhandel und Einfuhr-Versandhandel: volle Angaben mit Steuerbetrag.
* Die Lesart zum Steuerbetrag beim Dreiecksgeschäft ist ausgewiesen.
* Rechtsprechung: Der Rechtssatz VwGH Ro 2023/13/0014 (Vorlage zum falschen Steuersatz) sagt zu den Ausschlüssen nichts, wie im Kopf angegeben.
* `verify/snapshots/pruefungen/rechnung.txt` wurde mit der neuen Zeile „Sonderfall“ nachgeführt.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 (Z 2a lit a) | `UStG.Rechnung.Sonderfall`: getrennt in `einfuhrVersandhandelLitA` (Lesart als Pflichtargument ohne Voreinstellung, `Sonderfall.schliesstAus`) und `einfuhrVersandhandelLitB`. |
| 2 (Bauleistung) | Frage `frage_kleinbetrag_bauleistung` und Befund nennen die Annahme eines inländischen Unternehmers und die Überschneidung mit § 19 Abs 1 zweiter Satz. |
| 3 (Absatz zur Richtlinie) | Absatz in `UStG/Rechnung.lean` berichtigt. |
| 4 (`Vorsteuer.abzug`) | `abzug` fragt `Rechnung.schuldetInland`, ebenso `abzug_braucht_rechnung` und `kein_abzug_ohne_leistungsdatum`. |
| 5 (ausgewiesene Steuer bei innergemeinschaftlicher Lieferung) | Docstring von `binnenmarktOhneSteuer`: Ein ausgewiesener Betrag ist wie bei anderen steuerfreien Umsätzen kein Mangel des Modells (§ 11 Abs 12 nur als Rechenfunktion). Kein neuer Mangel, weil der Text an der Stelle kein Verbot enthält. |
| 6 (Hinweis Dreiecksgeschäft) | Unverändert, steht unter „Nicht modelliert“. |
| 7 (beide UID) | Die Frage beweist jetzt beide fehlenden UID. |
| 8 (neue Fahrzeuge) | Eigener Fall `Sonderfall.neuesFahrzeug` (Ausschluss, kein Steuerbetrag verlangt). |
| 9 (Kommentar) | Ergänzt. |
| 10 (`UStG/RechnungUndTarif.lean`) | Abschnitt „Nicht modelliert“ nachgeführt. |
| 11 (`CORRECTIONS.md`) | Nicht in diesem Zweig: Die Datei ist in einem anderen offenen PR; der Eintrag steht im PR-Text zur Übernahme. |
| Gate | `site/module.md` erzeugt, Stand-Einträge für Art 11 und Art 25 im Integrationscommit. |
