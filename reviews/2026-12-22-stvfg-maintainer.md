# Review-Commit der Maintainer zu PR #1262: Sterbeverfügungsgesetz (22. 12. 2026)

Zum Bericht [`2026-12-22-stvfg-review.md`](2026-12-22-stvfg-review.md) (zweiter Leser). Jeder Befund ist am Normtext geprüft
(Art 140 B-VG, § 902 ABGB, §§ 7 und 8 StVfG im RIS; ErläutRV 525 d.B. XXVIII. GP, ‚Zu Z 8 (§ 14)‘, auf parlament.gv.at). Alle zehn
tragen. Keine Rechtsauskunft.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 | `wirksamAm` gibt eine `Wertung`. Nach der Aufhebung: Jahr bis zum 31. 5. 2026 abgelaufen `nein`; bis zum Ende eines späteren Jahres `ja`; danach bis 29. 7. 2026 `offen`, mit beiden Lesarten zu Art 140 Abs 7 B-VG (Annahme 4). Der Satz „das stützt Annahme 4“ ist ersetzt: Die Erläuterungen nennen den ‚Zweifelsfall‘ und räumen ihn nur ab dem Inkrafttreten aus. Grenztage in `aufhebung_grenze`, neue Frage `frage_fenster_offen`. |
| 2 | Neue Struktur `Erneuerung` (Tag, Bestätigungstag, Stelle); `wirksamAm` prüft jede mit `pruefeErneuerung` (`erneuerungTraegt`): abgelehnt zählt nicht, offen macht offen. Die drei Gegenbeispiele stehen in `unmoegliche_erneuerungen`. `rechtzeitig_lueckenlos` verlangt jetzt eine fristgerechte Erneuerung. |
| 3 | Ein Tag der Aufklärung über die Alternativen, der weder der der ersten noch der der zweiten Aufklärung ist, gilt als ergänzende Aufklärung: Das Ergebnis steht nur fest, wenn alle in Frage kommenden Tage dasselbe ergeben (`alternativenTage`, `ergaenzende_aufklaerung_offen`). |
| 4 | `wirksamAm`: Errichtung vor dem 1. 1. 2022 `nein`. `pruefe`: neuer Ausgang `aufklaerungVorInkrafttretenOffen` (Annahme 5). Zusätzlich gibt ein Widerruf vor der Errichtung `offen` (widersprüchliche Eingabe). |
| 5 | Grenzsätze `errichtung_eingabe_grenzen`, `widerruf_am_erneuerungstag`, `nach_aufhebung_grenzen`, `vor_gesetz_und_widerruf_vor_errichtung`, `errichtung_datums_grenzen`. |
| 6 | Eintrag `StVfG` in `site/gesetze/liste.json`, Gliederung in `site/gesetze/StVfG.json`. |
| 7 | Block `## Hinweis` in der Fragendatei mit Telefonseelsorge 142; `site/build.py` setzt ihn als Absatz vor die Fragen der Seite. Auch im Eintrag in `site/befunde.md`. |
| 8 | ‚Drei Fassungen im Jahr 2026‘; beim Beispiel 29. 7. 2025 steht, dass der 30. 7. 2026 zugleich der Tag nach Ablauf eines Jahres ist; die Überschrift zur Erneuerung ist nüchtern gefasst. |
| 9 | Doppelte Satznamen umbenannt (`errichtung_…`, `erneuerung_fuenf_jahre_grenze`, `stvfg_fassung_grenzen`, `wartefrist_lesarten_verschieden`, zwei Fragen). `le_trans` kommt aus `Grundlagen/Pflichtschablone.lean`, die übrigen Kalendersätze stehen im neuen Modul `Grundlagen/DatumOrdnung.lean`; `Grundlagen/Datum.lean` ist unverändert. |
| 10 | § 902 Abs 2 ABGB steht in Annahme 1 als Argument für die Lesart `nachFristablauf`. |

## Geänderte Signaturen

* `StVfG.Wirksamkeit.wirksamAm : Sterbeverfuegung → Datum → Wertung` (vorher `Bool`).
* `Sterbeverfuegung.erneuerungen : List Erneuerung` (vorher `List Datum`).
* `rechtzeitig_lueckenlos` mit Bestätigungstag, Stelle und den Annahmen ‚fristgerecht‘ und ‚Errichtung ab 1. 1. 2022‘.
* `StVfG.Errichtung.Ergebnis`: neuer Konstruktor `aufklaerungVorInkrafttretenOffen`; neue Definition `alternativenTage`.

## Prüfungen

`lake build --wfail` der Module `Grundlagen.DatumOrdnung`, `StVfG.Errichtung`, `StVfG.Wirksamkeit`, `Fragen.Sterbeverfuegung`;
`check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng`, `kernlogik.py`,
`hash_gate.py`, `test_ris.py`, `test_gesetze.py`, `module_erzeugen.py --pruefen`. Kein Gate, kein Vollbau.

## Mutation

`tools/mutiere.py`, `-j 1`, auf beide Module (damit alle im Bericht genannten und alle geänderten Definitionen):
`Wirksamkeit` 98 gültige Mutanten, alle getötet; `Errichtung` 124 gültige, im ersten Lauf 9 überlebt. Sechs davon zeigten fehlende
Grenzsätze und werden nach `errichtung_datums_grenzen` getötet (Nachlauf über `bestaetigungGueltig`, `jahresregelEingehalten`,
`alternativenTage`, `reihenfolgeEingehalten`: 37 von 37). Drei sind äquivalent: in `fristRechtzeitig` ändert `.ja` statt `.offen`
für den Karfreitag das späteste Fristende nicht; in `wertungen` und `pruefe` sind es Vertauschungen der Argumente von
`Wertung.und`.

## Gate

Volles Gate am 22. 12. 2026 auf 3cce5544: alle 18 Prüfungen grün, samt Negativkontrollen.
