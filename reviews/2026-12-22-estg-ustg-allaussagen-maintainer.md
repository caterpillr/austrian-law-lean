# Review-Commit der Maintainer: EStG- und UStG-Allaussagen (PR #1240)

## Kurzfassung

Kein bewiesener Satz war leer oder in der Richtung verkehrt. Berichtigt wurden Lesarten und Texte sowie vier Ergebnisse in bereits veröffentlichten Modulen (Einträge in `CORRECTIONS.md`):
die Zuständigkeit beim Jahresausgleich, die Höhe der Aufrollung nach § 77 Abs 4a Z 2, der Lohnzettel bei quotaler Auszahlung über 100 Euro und die Vorlage der Lohnsteuerkarte am Tag der ersten Auszahlung.
Die zwölf Befunde und die Antworten zu den sechs offenen Fragen wurden am Normtext (`tools/saetze.py`) und an den Definitionen geprüft und getragen.

## Erledigung je Befund

* **B1 (Verschiebung an freien Tagen):** Alle genannten Stellen, auch in den älteren Modulen, sagen jetzt: hier ohne Verschiebung gerechnet; nach § 210 Abs 3 bzw. § 108 Abs 3 BAO verschiebt sich der Tag. Die Frage zur Lohnabrechnung
  setzt voraus, dass der 15. ein Werktag ist, und nennt den anderen Fall; ‚in keinem Monat‘ ist gestrichen. `antragRechtzeitigW` mit seinen zwei Sätzen ist entfernt: Es gab bis zum verschobenen Ende ‚offen‘ statt ‚ja‘, und der Kalender des Projekts
  rechnet erst ab 2000, die §§ 72 bis 74 aber gelten für Zeiträume bis 1993. Die Antwort nennt die Verschiebung in Worten. §§ 128, 129 EStG (Meldung an den Arbeitgeber) bleiben unverändert.
* **B2 (`zustaendigkeit`):** § 72 Abs 1 Satz 3 trägt den Arbeitgeber nicht mehr neben gleichzeitigen Bezügen. Weder Abs 3 noch Abs 1 hat einen Vorbehalt für den anderen (Abs 2 Satz 1 regelt nur Abs 2 gegen Abs 3): Das Zusammentreffen wird als
  `arbeitgeberUndVonAmtsWegen` ausgewiesen, ebenso das mit einem gestellten Antrag nach Abs 2 als `arbeitgeberUndAufAntrag`. Bei Veranlagung bleibt es beim Arbeitgeber (bisherige Lesart). Neu: `zusammentreffen_beispiele`,
  `zusammentreffen_amtswegen`; `arbeitgeber_vor_veranlagung` heißt `arbeitgeber_bei_veranlagung` und setzt die Veranlagung voraus.
* **B3 (`aufrollung`):** Nach Abs 1 wird höchstens die Summe der nach Abs 10 besteuerten Bezüge aufgerollt (Lesart).
* **B4 (altes Recht):** Die drei Antworten zu §§ 72 bis 75 sagen im ersten Satz, dass es altes Recht ist, und nennen das heutige, soweit belegt (§ 41 Abs 1 Z 2 und Abs 2 EStG); zur Lohnsteuerkarte ist nichts Heutiges belegt.
  Die Fragen betreffen Fälle aus 1992 und 1993. Der Befund in `site/befunde.md` beginnt ebenso.
* **B5:** Befund und Docstring sagen, dass die Erstattung ohne die Gutschrift nach § 33 Abs 8 gerechnet ist.
* **B6 (`lohnzettelUnterbleibt`):** Bei quotaler Auszahlung über 100 Euro ‚nein‘.
* **B7 (`vorlageRechtzeitig`):** ‚ja‘ nur an einem Tag vor der erstmaligen Auszahlung, am selben Tag ‚offen‘.
* **B8:** Die Lesart zu den Kürzungen (§ 73 Abs 2) steht im Docstring von `wer`.
* **B9:** `lohnsteuer_gedeckt` ist als ausgewiesen gekennzeichnet, aus `site/befunde.md` gestrichen, und die Antwort nennt die Annahme.
* **B10:** Die Sätze zur Fälligkeit in `site/befunde.md` tragen den Hinweis auf § 210 Abs 3 bzw. § 108 Abs 3 BAO; 43 bis 76 Tage ist der rechnerische Termin vor Verschiebung.
* **B11:** In den drei Modultabellen stehen statt der Entfaltungen `vorschreibung_hoechstens_unterschied`, `erstattung_antiton`, `neuSteuerCent_mono`, `aufrollung_jede_ausnahme_gleich`, `befreit_antiton_umsatz`.
* **B12:** ‚Fassung bis 31. 12. 2026‘ steht bei den Fragen zu § 21 UStG und im Befund.
* **`fbpSperre`:** Verhalten unverändert, die Lesart zu § 129 Abs 6 Z 5 ist im Ausgangsmodul benannt.

## Mutation

`tools/mutiere.py`, nur die geänderten Definitionen: `arbeitgeberZustaendig`, `zustaendigkeit`, `vorlageRechtzeitig` 32 Mutanten, 31 getötet, 1 überlebt (der bekannte gleichwertige Zweig `.nichtGeregelt`); `aufrollung` 10 von 10;
`lohnzettelUnterbleibt` 7 von 7 getötet.

## Nicht geprüft

Gate und Vollbau nicht ausgeführt. Rechtsprechung und das Übergangsrecht (§ 124b EStG, § 28 UStG) nicht gelesen.

## Gate

Volles Gate am 22. 12. 2026 auf 6aa2f00e (main bis a386242f): alle 18 Prüfungen grün, auch die Negativkontrollen; 1221 s.
