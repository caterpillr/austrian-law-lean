# ASVG Paket 24: Einarbeitung des Reviews

Stand 30. Dezember 2026, Branch `asvg-24`. Alle elf Funde bearbeitet, keiner abgelehnt. Inoffiziell, keine Rechtsauskunft.

## Fund für Fund

* **K1.1 (§ 747 befristet):** § 809 Abs 2 gelesen. `zuzahlung747` und `honorar747` haben Tag und Impfstoff als Eingabe und rechnen nur vom
  1. April 2025 (§ 809 Abs 1 Z 4) bis 30. März 2027, sonst `offen` bzw. `none`; Grenztage beidseitig (`asvg_impfung747_zeit`). Modulkopf und
  Frage nennen das Ende. Die Fassung vor dem 1. April 2025 ist nicht gelesen.
* **K2.1 (Impfstelle):** neue Eingabe `Impfstelle`; außerhalb der genannten Stellen `offen`. `honorar747` ist nun `Option Nat`.
* **K2.2 (`iefSchuldet`):** `Wertung`; außerhalb der Ausnahme `offen`, Hinweis auf § 13a Abs 2 IESG (gelesen, dort nicht gerechnet).
* **K2.3 (zwei Zinssätze):** `Verzugszinsen59.zinssatzBp` nimmt jetzt den Tag statt des Jahres und wendet § 746 Abs 4 an;
  `zinssatzAmTag` entfällt. Fragen, Fälle und Übersichtszeilen nutzen die Funktion nicht. Eintrag in `CORRECTIONS.md`. Als Lesart
  ausgewiesen: Basiszinssatz vom 31. Oktober auch im Fenster; das Zusammentreffen mit § 59 Abs 1 Schlussteil Satz 4 steht in den Spannungen.
* **K2.4 (§ 131 Abs 1):** `Kostenerstattung` zitiert den geltenden Wortlaut (`NOR40196106`, historisch in `stand/`) und kennzeichnet die
  Neufassung als aufgeschoben; eine Verordnung wurde nicht gefunden (Suche des Reviews, hier nicht wiederholt). Befund, Annahme, Grund zu
  Satz 2, die Frage zum Wahlarzt und der Fall Krankengeldbezug berichtigt; Rechnung unverändert. Eintrag in `CORRECTIONS.md`.
* **K3.1 (Präsenzdienst):** 10ObS118/21g und 10ObS35/23d gelesen, beide ins Modul; Docstring, Antwort und Befund sagen, dass Präsenz- und
  Zivildienst nicht zählen (`asvg_praesenzdienst_zaehlt_nicht`, 537 + 8). Der Beschluss entscheidet zum Präsenzdienst; der Zivildienst ist
  aus Wortlaut und § 227 Abs 1 Z 7 und 8 erschlossen und so gekennzeichnet.
* **K3.2 und Gegenlesart:** beide Lesarten (nur die 540 Monate; „dabei“ schließt den Bonus immer aus) stehen mit Gegenlesart in den
  Spannungen; Befund und Antwort sind entsprechend vorsichtig.
* **K4.1:** Grund zu § 727 Abs 1 Z 2 berichtigt (§ 689 Abs 9, Säumniszuschläge).
* **K4.2:** „nur in damals offenen Verfahren“ bei § 725 gestrichen.
* **K4.3:** 28,80 € als vom Kläger errechneter Beispielwert bezeichnet (Rz 27).
* **K4.4:** Docstring von `zinsfrei733`: rechnet nur Abs 1, 2, 5 und 7.
* **§ 735 im Paketbericht:** außer Kraft statt nicht auffindbar.

## Befristungen in späteren Schlussbestimmungen (§§ 774 bis 828)

Alle Bestimmungen aus dem RIS abgerufen und nach Außerkrafttreten durchsucht (§ 826 liefert das RIS nicht).

* Betroffen und eingearbeitet: § 747 (§ 809 Abs 2, mit 31. März 2027).
* Ohne Folge für heute gerechnete Regeln: § 786 Abs 3 und § 802 Abs 2 (frühere Fassungen von § 747), § 786 Abs 4 (§ 735, § 736 Abs 3 bis 8,
  § 746 Abs 6 und 7, § 761 Abs 1 Z 2; § 736 Abs 10 und § 746 Abs 4 sind nicht genannt), § 822 Abs 2 (§ 718 Abs 16, nicht gerechnet).
* Sonst kein Ablaufdatum zu §§ 718, 726, 733, 734, 736 Abs 10, 745, 752 gefunden.

## Geänderte Signaturen

`zuzahlung747`, `honorar747`, `Impfleistung.impfungen` (mit Stelle), `iefSchuldet` (`Wertung`), `Verzugszinsen59.zinssatzBp` (Tag);
`zinssatzAmTag` entfällt. Neu: `Impfstelle`, `gelesen747`. `Anwendungsregeln718` ordnet nun auch alle Stellen von § 809 zu.

## Prüfungen

* Bau der geänderten Module und ihrer Aufrufer mit `--wfail`: OK.
* Mutation: `Verzugszinsen59` 57 von 58, `BeitragsrueckstandCorona733` 95 von 97, `Anwendungsregeln718` 68 von 69,
  `PensionStichtag745` 58 von 58; die vier Überlebenden sind gleichwertig (symmetrische Verknüpfung, `≤`/`<` bei gleichen Tagen).
* `stellen.py` 0 Fehler (217 Warnungen im Gesamtbestand), `--streng` für die fünf Module mit Stellen-Tags 0 Fehler, 0 Warnungen.
* `check_sources.sh` Exitcode 0; `zitate_gate`, `test_ris`, `test_gesetze`, `test_rechtsprechung`, `hash_gate`, alle
  `test_uebersicht_*`: Exitcode 0; `hinweise.py` 0 Fehler; `kernlogik.py` 0 harte Verstöße.
* `zitate.py`: die 11 nicht gefundenen Zitate in `Kostenerstattung` sind Verlautbarungs-Zitate und entsprechen dem eingetragenen Bestand.
* `vorpruefung.py`: zwei Hinweise, beide an bestehendem Text: `fristbeginn` in `Verzugszinsen59` ohne Übersichtsseite (Zinsbeginn,
  keine Alltagsfrist) und acht ältere Fragen in `Fragen.Krankenversicherung` ohne Landesangabe (hier nicht geändert).

## Offen

* § 745 Abs 4: Materialien zu BGBl. I Nr. 28/2021 und Rechtsprechung zu den beiden Lesarten.
* § 131 Abs 1: Ob eine Verordnung nach § 718 Abs 4 ergeht.
* § 747: Fassung vor dem 1. April 2025.

## Nicht geprüft

Gate, Vollbau, Link-Prüfung (`ApiIndex`, `build.py --check-only`), Negativkontrollen. 10ObS175/21i und 10ObS24/22k; VwGH und VfGH.

## Endkontrolle

Diff der Nacharbeit gelesen und §§ 131 Abs 1, 736 Abs 10, 745, 746 Abs 4, 747 und 809 Abs 2 ASVG am Normtext verglichen:
Bedingungen, Zahlen und Grenztage stimmen. Eine Befundzeile vorsichtiger gefasst („nach dem Wortlaut des Gesetzes“). Nicht selbst
nachgelesen: die OGH-Entscheidungen, § 236 Abs 4b in der Fassung 2021, §§ 718, 726 und 733.

## Gate

Volles Gate am 30. Dezember 2026 auf `972a04d79`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
