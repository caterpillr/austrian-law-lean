# Novellen Dezember 2026, Paket N1

Stand: 30. Dezember 2026. Grundlage: Hashvergleich der Gesamtfassungen heute und am 1. Jänner 2027, je Stelle mit Wortunterschied und
Nachlesen im RIS.

| Gesetz | Stelle | gilt ab | was sich ändert | angepasst |
|---|---|---|---|---|
| StGB | § 165 Abs 5 | 24. 12. 2026 (BGBl. I Nr. 109/2026) | § 16b SanktG 2024 ist Vortat der Geldwäscherei | `StGB/Hehlerei` mit Tattag als Eingabe |
| StGB | § 325 Abs 1 und 2, § 327 Z 12 | 24. 12. 2026 | Inkrafttreten; zwölf statt elf Richtlinien | `StGB/InkrafttretenStammfassung`, `Schlussbestimmungen`, `AnmerkungsartikelUmsetzung` |
| StPO | § 393a Abs 3 | 29. 12. 2026 (BGBl. I Nr. 121/2026) | VfGH G 188/2026 hebt den Ausschluss bei Zurechnungsunfähigkeit auf | `BeitragKostenAngeklagter` (geltende und frühere Fassung), Frage in `Fragen/Strafprozess` |
| StPO | §§ 390 Abs 1a, 393 Abs 4a | außer Kraft mit Ablauf 31. 12. 2026 (§ 514 Abs 46) | Sonderregel für Ehrendelikte entfällt | `Kostenersatzpflicht`, `KostenVertretung` mit Tag als Eingabe; offene Verfahren `offen` |
| VbVG | §§ 4, 4a, 4b, 28 Abs 5 | 24. 12. 2026 | zweites Bemessungsmodell mit Umsatzbezug | `VbVG/Geldbusse`, `Geltung`, `Faelle/Geruest`, `Fragen/Verband` |
| BStMG | §§ 12 Abs 6, 33 Abs 20 | 29. 12. 2026 (BGBl. I Nr. 117/2026) | Preise der Vignettenverordnung 2025 bis Ende 2026 gekauft, ab 2027 gekauft +2 vH; Verordnung außer Kraft | `BStMG/Vignette` (`preisgrundlage`), Lebenslage (neue Eingabe Kauftag), Fall, Frage, Beträge-Seite |
| GewO | § 2 Abs 1 Z 14, § 382 Abs 124 | 29. 12. 2026 | Betriebliche Vorsorgekassen in der Ausnahme genannt | nur Dokumentnummern; nichts Gerechnetes betroffen |
| UGB | § 906 Abs 58 | 1. 1. 2027 (BuAnpG, BGBl. I Nr. 130/2026) | Übergang zu den neuen Buchführungsgrenzen | `UGB/UebergangStichtage906` (Zeilen, Satz 2 als Funktion) |
| GrEStG | § 18 Abs 2x, 2y, § 7 Abs 3 | 29. 12. 2026 (BGBl. I Nr. 129/2026) | §§ 10 bis 16 neu erst ab 1. 10. 2027; § 7 Abs 3 bis dahin wieder | `Uebergang`, `Tarif`, `Selbstberechnung`, `Erklaerung`, `Fragen/Wohnungskauf`, Dokumentnummern |
| FinStrG | §§ 35, 43, 44, 46 | 1. 1. 2027 | neue Tatbestandsteile (Einfuhrumsatzsteuer, tabakverwandte Produkte, Waren nach TabMG) | war schon modelliert; geprüft, Stand unverändert |
| KStG | § 7 Abs 3, § 26c Z 103 bis 105 | 1. 1. 2027 bzw. 2028 | Schwelle 700 000 → 1 000 000 Euro; Übergänge | nur Dokumentnummern und Hinweis; die Schwelle wird nicht gerechnet |

## Vergleichstreffer „nicht mehr zu finden“

JN Art. 32 § 3, B-VG Anlage 1 und die Anlagen zum EStG und UStG erscheinen heute und am 1. 1. 2027 gleich als nicht gefunden. Das
spricht für eine Schwäche des Vergleichs (Bezeichnung in der Gesamtfassung), nicht für eine Änderung; nichts geändert. Einzeln
im RIS nachgeprüft ist das nicht.

## Offen

* **UGB §§ 189, 198, 211 ab 1. 1. 2027** (BuAnpG): Die Buchführungsgrenzen steigen (etwa 700 000 → 1 000 000 Euro, 300 000 → 500 000
  Euro) und die Behandlung des Unterschiedsbetrags ändert sich. Das war nicht Teil dieses Pakets; die Module zur Rechnungslegung
  rechnen die alten Werte. Dringend nachziehen.
* Weitere Änderungen des Abgabenänderungsgesetzes 2026 (BGBl. I Nr. 129/2026: BAO, EStG und andere) sind nicht Teil dieses Pakets.
* GrEStG: Erklärungen vom 1. 4. bis 28. 12. 2026 und Jahresbeträge, falls sie erst danach erledigt werden.
* BStMG: Die Verlautbarung der Preise 2027 in der Mautordnung ist nicht geprüft; eine andere Rundung gäbe bei der Eintagesvignette
  9,70 statt 9,80 Euro.
* StPO § 393a: Was in einem früheren Fall „verwirklicht“ ist (Art. 140 Abs 7 B-VG), bleibt offen.

## Nicht geprüft

* Das Erkenntnis des VfGH G 188/2026 selbst, nur seine Kundmachung.
* Rechtsprechung zu den neuen Fassungen.
* HSchG § 3 Abs 3, § 26, § 28 (im BGBl. I Nr. 109/2026 mitgeändert): der Vergleich meldet keinen Unterschied.
* Weitere Änderungen in EAG, ZDG, GSpG, EStG, BAO, UStG, FreiwG, WG 2001, AlVG und AMPFG gehören nicht zu diesem Paket.

## Prüfungen

* `lake build AustrianLawLean --wfail` und `verify/check_sources.sh`: erfolgreich. Gate nicht gelaufen.
* `tools/stellen.py`: 13 Fehler, alle beim ZDG und schon auf dem Hauptzweig vorhanden; `--streng` für die geänderten Module: 0.
* `tools/hinweise.py`, `verify/kernlogik.py`, `verify/zitate_gate.py`: keine neuen Fehler.
* Änderungstests in `Aenderungen.lean`: Vignettenpreis, § 393a StPO, § 165 StGB, VbVG-Modelle, § 7 Abs 3 GrEStG.
* Mutationstests (`tools/mutiere.py -j 1`) für die geänderten Definitionen. Überlebende sind gleichwertig: vertauschte Argumente
  (§ 393a StPO), Rundungskonstante 500/501 (Vignette), Stichtag der Haftung ± 1 Tag (kein Fälligkeitstag dort). In § 13 GrEStG
  `haftet` ist eine überflüssige Bedingung entfallen.

## Nacharbeit

Zum Review `2026-12-30-novellen-dez26-n1-review.md`. Die Funde wurden am Normtext nachgelesen (RIS, Fassungen 30. Dezember 2026 bzw.
2. Jänner und 2. Oktober 2027); keiner wurde verworfen.

| Fund | Geändert |
|---|---|
| K1-1 | `haftet` ist ohne Eingaben immer `ja` (§ 18 Abs 2y Satz 1 zitiert und als `@key` geführt), Satz `haftung_durchgehend`; Kopf, Spannungen, Befunde, `Uebergang` und `CORRECTIONS.md` nachgezogen. Keine Frage, Lebenslage oder Übersicht nannte die Haftung. |
| K1-2 | `frage_bilanzieren` trennt nach Geschäftsjahr (bis 2026 / ab 2027, § 906 Abs 58 Satz 2), der Satz gilt ausdrücklich nur für bis 2026; `Faelle/Nebenberuflich` ergänzt. Das Modell `UGB.Rechnungslegung` bleibt für Paket N5. |
| K2-1 | Freisprüche vor dem 29. 12. 2026 offen, mit Rat zum Antrag innerhalb von drei Jahren; Satz zum offenen Fall ergänzt. |
| K2-2 | `jahresbetrag` liefert `Jahresbetrag` (Betrag, nicht zulässig, offen); 1. April bis 28. Dezember 2026 offen; Tests angepasst. |
| K2-3 | `tagessatzZulaessigRichtlinie` liefert eine `Wertung` mit Verhältnismäßigkeit als Eingabe; 0 Cent `nein` (als Lesart ausgewiesen: der Text nennt für nicht gemeinnützige Verbände keine Untergrenze). |
| K3-1 | Zeilen für § 393a Abs 4 und § 196a Abs 4 StPO: `site/beitraege/fristen/StPO.md`, `Alltagsfristen/StPO.lean` (Satz `stpo_verteidigerbeitrag_drei_jahre`), Prüfsummen; neuer Beginn `verstaendigungEntscheidung`. |
| K4-1 bis K4-3 | Text in `Faelle/Mietwagenurlaub`, Befunde in `VbVG/Geldbusse`, Antwort `frage_vignette_2027`. |
| K4-4 | Unterbringung ist kein Freispruch; Folge der versäumten Frist in derselben Antwort. |

Prüfungen: `lake build AustrianLawLean --wfail`, `check_sources.sh`, alle Übersichtstests, `hinweise.py`, `kernlogik.py`,
`zitate_gate.py` ohne neue Fehler; `stellen.py` 13 Fehler (nur ZDG), `--streng` 0. Mutation (`-j 1`): `Tarif` 26 gültige, `Geldbusse` 19
gültige, `Selbstberechnung.haftet` 1; alle getötet. Gate nicht gelaufen.

## Gate

Volles Gate am 30. Dezember 2026 auf `a6bf63c9c`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
