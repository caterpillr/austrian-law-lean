# Bericht: Fristen, die einen Tag zu früh abliefen, 22. 12. 2026

Branch `fristen-letzter-tag`. Acht Stellen in sieben Modulen verglichen `n ≤ vollendete Jahre` oder Monate. Schon am letzten Tag der Frist meldeten sie „verjährt“ oder „erloschen“, obwohl die Handlung an diesem Tag noch rechtzeitig ist. Der PR rechnet sie in Kalendertagen mit `Grundlagen.MaterielleFrist`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Die acht Stellen

| Norm | Definition | Frist und Beginn | Was sie wahrt | Freier letzter Tag | Übergangsrecht |
|---|---|---|---|---|---|
| § 1403 Abs 2 ABGB | `ABGB/Anweisung.anspruchVerjaehrt` | drei Jahre; den Beginn nennt der Wortlaut nicht (Eingabe) | Klage | rückt (RS0017550) | keines |
| § 1363 ABGB | `ABGB/BuergschaftErloeschen.buergschaftErloschenDurchZeit` | dreißig Jahre ab Fälligkeit (RS0032209) | Klage | rückt (RS0017550) | keines |
| § 1367 ABGB | `ABGB/BuergschaftErloeschen.erloschenNachTod` | drei Jahre ab dem Tod des Bürgen | gerichtliche oder außergerichtliche Einmahnung des Erben | rückt (Folgerung) | keines |
| § 1480 ABGB, RS0122297 | `ABGB/Leibrente.angefalleneBetraegeVerjaehrt` | drei Jahre ab Fälligkeit jeder Rate | Klage | rückt (RS0017550) | keines |
| § 1484 ABGB | `ABGB/VerjaehrungAusnahmen.selteneVerjaehrung` | dreißig Jahre und drei versäumte Gelegenheiten | Klage | rückt (RS0017550) | keines |
| § 1488 ABGB | `ABGB/VerjaehrungPfandDienstbarkeit.dienstbarkeitVerjaehrt` | drei Jahre ab der Widersetzlichkeit (RS0034271) | richterliche Hilfe (RS0034241) | rückt (RS0017550) | keines |
| § 14 Abs 3 EKEG | `EKEG/Eigenkapitalersatz.kurzVerjaehrt` | fünf Jahre ab Zahlung | Klage | rückt (RS0017550) | Zahlung vor dem 1. 1. 2004: `offen` (§ 18 Abs 1) |
| § 22 Abs 4 UVG | `UVG/Hoehe.ersatzErloschen` | drei Jahre ab Auszahlung jedes Vorschusses | Zukommen des Ersatzantrags beim Ersatzpflichtigen (3 Ob 584/85, 2 Ob 577/92) | bis zum nächsten Werktag `offen` | bis 2009 derselbe Satz in Abs 3 |

An beiden Grenztagen gilt überall: am letzten Tag nicht abgelaufen, am Tag danach abgelaufen. Ist der letzte Tag ein Karfreitag, ist das Ergebnis bis Dienstag nach Ostern `offen`. Ist eine Hemmung oder Unterbrechung behauptet, ist es nach dem Ende `offen`.

„Folgerung“ heißt: aus der Regel für gesetzliche Fristen abgeleitet (OGH 6 Ob 575/94); eine Entscheidung zu einem freien letzten Tag gerade bei dieser Norm fand sich nicht.

## Neu gelesen

* **§ 22 Abs 4 UVG:** Präklusivfrist. Der Antrag muss dem Ersatzpflichtigen in den drei Jahren zugekommen sein; das Einlangen bei Gericht genügt nicht. In 2 Ob 577/92 war ein am 1. 10. 1988 ausbezahlter Vorschuss bei Zustellung bis zum 1. 10. 1991 noch zu ersetzen, das belegt den letzten Tag.
* **§ 1367 ABGB:** 3 Ob 549/80 nennt eine gesetzliche Befristung, keine Verjährung. Bei fristgerechter Mahnung haftet der Erbe ohne diese Beschränkung weiter. Ob eine Hemmung wirkt, ist nicht entschieden.
* **§ 1488 ABGB:** Vergleichsverhandlungen hemmen den Ablauf (4 Ob 74/07x, RS0122093).
* **§ 14 Abs 3 EKEG:** Die Verjährung wird nur auf Einrede beachtet (4 Ob 26/26s, 8. 10. 2026).

## Weitere Änderungen an denselben Definitionen

* § 1367: Die Einmahnung geht mit ihrem Tag ein. Bisher verhinderte auch eine Einmahnung nach zehn Jahren das Erlöschen. Wurde die Schuld nicht fällig, ist das Ergebnis `offen`; der Wortlaut verlangt die „verfallene Schuld“.
* § 1488: Die richterliche Hilfe geht mit ihrem Tag ein. Bisher half auch eine Klage nach den drei Jahren.
* § 1484: Die Verjährungszeit ist Eingabe, weil § 1485 Abs 1 für begünstigte Personen vierzig Jahre verlangt (Folgerung).

## Veröffentlichte Antworten, die sich ändern

Keine Frage und kein Fall benutzt eine der acht Definitionen; keine Antwort ändert sich. Geändert sind nur Beispielsätze und Befunde auf den Modulseiten:

| Satz | Vorher | Nachher |
|---|---|---|
| `Anweisung.verjaehrung_grenze`, `anweisung_beispiele` | verjährt ab drei vollendeten Jahren | nicht verjährt bis zum letzten Tag; Beispiele in `verjaehrung_beispiele` |
| `Leibrente.verjaehrung_grenze` | nach drei Jahren verjährt | wie oben |
| `BuergschaftErloeschen.lesarten_zeit_beispiel` | nach 30 Jahren erloschen | am 10. 6. 2027 nicht, am 11. 6. 2027 verjährt |
| `BuergschaftErloeschen.erloschen_nach_tod_voraussetzungen`, `erloschen_nach_tod_grenzen` | nach drei Jahren erloschen, jede Einmahnung hilft | am letzten Tag nicht erloschen, späte Einmahnung hilft nicht |
| `VerjaehrungAusnahmen.selten_beispiele`, `selten_verjaehrt_gdw` | 30 Jahre und drei Gelegenheiten: ja | erst nach dem letzten Tag |
| `VerjaehrungPfandDienstbarkeit.freiheit_beispiele`, `drei_jahre_grenze` | drei Jahre: ja | erst nach dem letzten Tag |
| `Eigenkapitalersatz.beispiele_verjaehrung` | 60 Monate: verjährt | erst nach dem letzten Tag |
| `UVG/Hoehe.beispiel_dauer_rueckzahlung` | 36 Monate: erloschen | eigener Satz `beispiele_ersatz_erloschen` |

## Offen

* Ob bei §§ 1484 und 1488 die Ausübung des Rechts am nächsten Werktag genügt, wenn der letzte Tag frei ist, ist nicht untersucht. Das Modell prüft die Klage.
* Ob bei der außergerichtlichen Einmahnung (§ 1367) die Absendung oder der Zugang zählt, sagt der Wortlaut nicht.

## Prüfungen

* `check_sources.sh --ohne-tests`: ohne Fehler.
* `zitate.py` für die sieben Module: vier Zitate nicht gefunden, alle aus den Parlamentsmaterialien im Kopf von `EKEG/Eigenkapitalersatz` und schon vorher dort. Sie sind an den PDFs des Parlaments nachgelesen und stimmen wörtlich.
* `stellen.py --streng` und `hinweise.py`: keine Meldung zu den sieben Modulen. Insgesamt meldet `stellen.py` 131 Fehler (fehlende Texte im örtlichen Zwischenspeicher), `hinweise.py` 12 Fehler in anderen Modulen.
* Bau der sieben Module und ihrer direkten Aufrufer (elf Module, `--wfail`), nach dem Merge von main (2e4dc956): grün.
* `mutiere.py` für die geänderten Definitionen: 51 Mutanten, 50 gültig, alle getötet.
* Nicht gelaufen: Gate, voller Build, Link-Check der Webseite.
