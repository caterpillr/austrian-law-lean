# ZPO: Anti-SLAPP-Novelle (ASRUN, BGBl. I Nr. 110/2026) nachgezogen

29. Dezember 2026. Die Novelle wurde am 23. Dezember 2026 kundgemacht und gilt ab 24. Dezember. Die neuen Verfahrensregeln
gelten nur für Klagen, die nach dem 23. Dezember eingebracht wurden.

## Bestimmungen

* **Neu modelliert** (`ZPO/AntiSlapp.lean`, `ZPO/AntiSlappUrteil.lean`): §§ 62a, 73c, 262, 408 Abs 1 und 1a, 408a, 422, 423 ZPO, Art 4 § 1 ASRUN.
* **Geändert:** § 239 Abs 3 Z 1a und Z 3, Umnummerierung §§ 423, 424 zu 420, 421, §§ 430 und 485, § 636 Abs 8, § 637.
* **JN:** neuer § 92b (Drittstaatsklagen), bisherige §§ 92b und 92c sind 92c und 92d, § 104 Abs 4, § 123 Abs 5.
* **EO:** § 408 Z 4, § 480 Abs 2 (Aufwandsentschädigung entfällt, 95 %), § 507. Die Gesamtfassung hat Art 4 jetzt zweimal:
  Schlüssel in `EO/Uebergang1991.lean` mit Dokumentnummer.
* **Nicht modelliert:** Art 4 § 1 Abs 3 (unbestimmter Begriff, Eingabe), § 422 Abs 1 Satz 2, § 507 Abs 2 (Umsetzungshinweis).

## Wortvergleich (Auswahl)

| Funktion | Stelle | Schlüsselworte |
| --- | --- | --- |
| `sicherheitsleistung62a` | § 62a Abs 1 | „unabhängig von der Staatsangehörigkeit des Klägers“ |
| `offensichtlichUnbegruendet` | Art 4 § 1 Abs 4 | „keine hinreichende […] Grundlage hat oder erkennbar nicht“ |
| `entschaedigung408` | § 408 Abs 1 | „offenbar mutwillig oder missbräuchlich gegen öffentliche Beteiligung“ |
| `veroeffentlichungsantragEnde` | § 422 Abs 2 | „spätestens vier Wochen nach Rechtskraft“ |
| `geldstrafePflicht`, `geldstrafeHoehe423` | § 423 Abs 1 und 2 | „zugleich mit dem Urteil“, „das Dreifache des Streitwerts“ |

## Spannungen und Funde

* Art 4 § 1 Abs 4: „oder“ im Gesetz, „und“ in ErläutRV 720 BlgNR 28. GP. Beide Lesarten gerechnet.
* Kein Erfordernis eines grenzüberschreitenden Bezugs (anders als die Richtlinie), Art 8 der Richtlinie (Klagsrücknahme) nicht
  umgesetzt, feste Geldstrafe gegenüber „verhältnismäßig“: jeweils Art Unionsrecht.
* § 485 ZPO nennt weiter „§. 423“, das jetzt die Geldstrafe ist (Art Novelle, `Berufungszuruecknahme484`).
* § 104 Abs 4 JN: Redaktionsversehen aus der ZVN 2022 behoben.

## Rechtsprechung

Zu den neuen Bestimmungen nicht abgefragt (fünf Tage alt). Keine neue Rechtssatzsuche.

## Geänderte Ergebnisse und Signaturen

`dientDerBeantwortung` (Tag der Klage), `versagung408`, `entscheidung406`, `feststellung415` (Z 4), `prozent480`, `anteil480`,
`daneben480` (Tag); JN-Sätze umbenannt. Zeile in `CORRECTIONS.md`.
`ZPO/DiagrammVerweise.lean`: Die Doppelprüfung rechnet jetzt als `Bool` (`paarweiseVerschieden`), weil der Kern sonst an der
Speichergrenze `-M 3072` abbrach.

## Übersichtsseiten

Fristen: Antrag auf Urteilsveröffentlichung (§ 422). Die Klagebeantwortungsfrist steht schon dort. Zwei Befunde
(`site/beitraege/befunde/ZPO-ASRUN.md`), vier Fragen (`Fragen/AntiSlapp.lean`, Gruppe 7). Diagramme `zpo-ablauf` und
`zpo-verweise` neu.

## Prüfungen

* Build der geänderten und neuen Module mit `--wfail`; `tools/stellen.py` über das Repo 0 Fehler (218 Warnungen).
* `verify/check_sources.sh`, `zitate_gate`, `test_ris`, `test_gesetze`, `test_rechtsprechung`, `hash_gate`, `kernlogik`,
  `test_uebersicht_*`, `zpo_verweise.py --pruefen`, `dot_export.sh --pruefen`, `hinweise.py --nur-fehler` (0).
* Mutation: `AntiSlapp` 67 gültig, 54 getötet, 13 gleichwertig; `AntiSlappUrteil` 54 gültig, 47 getötet, 7 gleichwertig.
* `vorpruefung.py`: 22 Hinweise, keiner geändert außer der Fristenunterbrechung 2020. Die Übersichtshinweise betreffen
  Funktionen, die es vorher schon gab; die Satznamen-Hinweise liegen in eigenen Namensräumen.

## Offen

* Kein Gate, kein Gesamtbuild, deshalb kein Linktest der Webseite (`build.py --check-only` braucht den API-Index).
* Geänderte ältere Module nicht neu mutiert; ihre Abschnitte „Mutationstest“ beschreiben frühere Läufe.
* § 485 ZPO („§. 423“): Ob dafür ein Issue und eine Seite unter `site/fehler/` kommen (AGENTS.md 8a), ist zu entscheiden.
* Drei Zitate, die `tools/zitate.py` schon vor dem Paket nicht fand (`Aenderungen`, `Kuechenkauf`, `Verfahrensgang`).

## Commit

Branch `zpo-antislapp`, nicht gepusht.

## Nacharbeit (Review vom 29. Dezember 2026)

Alle elf Funde aus `2026-12-29-zpo-antislapp-review.md` eingearbeitet, keiner abgelehnt.

* K2-1: `beiziehung73c` gibt ohne Antrag, bei früherer Klage oder ohne Aufgabe `nichtGeregelt`.
* „ausgeschlossen“ entfällt ebenso in `fruehabweisung`, `veroeffentlichungsbefugnis` und `geldstrafePflicht`.
* K2-2: Kostenfestsetzung, Vorauszahlung und Medienpflicht verlangen `befugnisZugesprochen`.
* K2-3: `entschaedigung408a` verlangt Antrag und Obsiegen.
* K3-1: `drittstaatsGerichtsstand` hat eigene Eingaben für Drittstaatsgericht und öffentliche Beteiligung.
* K2-4, K4-1, K4-2: Fragen neu gefasst (gerichtliche Beurteilung und Zuerkennung, Frist der Klagebeantwortung nach § 230).
* K4-3, K4-4: frühere JN-Bezeichnungen und alte Nummern in den Abfrageprotokollen.
* K4-5: `vorauszahlungsfristEnde` rechnet ab Zustellung. K4-6: Befundtext.
* § 485: Die Spannung steht schon in `Berufungszuruecknahme484` (Art Novelle); kein Issue und keine Fehlerseite angelegt.

Geprüft: `--wfail` für die geänderten Module und Fragen, `mutiere.py -j 1` (AntiSlapp, AntiSlappUrteil, JN-Wahlgerichtsstände: alle Überlebenden gleichwertig),
`check_sources.sh`, Übersichtstests, `zpo_verweise.py --pruefen`, `stellen.py`. Kein Gate.

## Gate

Volles Gate am 29. Dezember 2026 auf `e2f120d3e` (gemeinsam mit PR #1550, PR #1551, ASVG Paket 18: §§ 23 bis 32h): alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
