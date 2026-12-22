# Bericht: Fristen, die einen Tag zu früh abliefen, 22. 12. 2026

Branch `fristen-letzter-tag`. Acht Stellen in sieben Modulen verglichen `n ≤ vollendete Jahre` oder Monate. Schon am letzten Tag der Frist meldeten sie „verjährt“ oder „erloschen“, obwohl die Handlung an diesem Tag noch rechtzeitig ist. Der PR rechnet sie in Kalendertagen mit `Grundlagen.MaterielleFrist`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Die acht Stellen

| Norm | Definition | Frist und Beginn | Was sie wahrt | Freier letzter Tag | Übergangsrecht |
|---|---|---|---|---|---|
| § 1403 Abs 2 ABGB | `ABGB/Anweisung.anspruchVerjaehrt` | drei Jahre; den Beginn nennt der Wortlaut nicht (Eingabe) | Klage | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) | keines |
| § 1363 ABGB | `ABGB/BuergschaftErloeschen.buergschaftErloschenDurchZeit` | dreißig Jahre (RS0032209) ab Fälligkeit (Folgerung aus § 1478) | Klage | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) | keines |
| § 1367 ABGB | `ABGB/BuergschaftErloeschen.erloschenNachTod` | drei Jahre ab dem Tod des Bürgen | gerichtliche oder außergerichtliche Einmahnung des Erben ab dem Todestag | rückt (Folgerung; Samstag Art 5 EuFrÜb) | keines |
| § 1480 ABGB, RS0122297 | `ABGB/Leibrente.angefalleneBetraegeVerjaehrt` | drei Jahre ab Fälligkeit jeder Rate | Klage | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) | keines |
| § 1484 ABGB | `ABGB/VerjaehrungAusnahmen.selteneVerjaehrung` | dreißig oder vierzig Jahre (nach dem Träger) ab der ersten Möglichkeit, darin drei versäumte Gelegenheiten | Klage | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) | keines |
| § 1488 ABGB | `ABGB/VerjaehrungPfandDienstbarkeit.dienstbarkeitVerjaehrt` | drei Jahre ab der Widersetzlichkeit (RS0034271) | richterliche Hilfe (RS0034241) | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) | keines |
| § 14 Abs 3 EKEG | `EKEG/Eigenkapitalersatz.kurzVerjaehrt` | fünf Jahre ab Zahlung | Klage | rückt (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb) | Zahlung vor dem 1. 1. 2004: `offen` (§ 18 Abs 1) |
| § 22 Abs 4 UVG | `UVG/Hoehe.ersatzErloschen` | drei Jahre ab Auszahlung jedes Vorschusses | Zukommen des Ersatzantrags beim Ersatzpflichtigen (3 Ob 584/85, 2 Ob 577/92) | bis zum nächsten Werktag `offen` | bis 2009 derselbe Satz in Abs 3 |

An beiden Grenztagen gilt überall: am letzten Tag nicht abgelaufen, am Tag danach abgelaufen. Ist der letzte Tag ein Karfreitag, ist das Ergebnis bis Dienstag nach Ostern `offen`. Ist eine Hemmung oder Unterbrechung behauptet, ist es nach dem Ende `offen`.

„Folgerung“ heißt: aus der Regel für gesetzliche Fristen abgeleitet (OGH 6 Ob 575/94); eine Entscheidung zu einem freien letzten Tag gerade bei dieser Norm fand sich nicht.

## Neu gelesen

* **§ 22 Abs 4 UVG:** Präklusivfrist. Der Antrag muss dem Ersatzpflichtigen in den drei Jahren zugekommen sein; das Einlangen bei Gericht genügt nicht. In 2 Ob 577/92 stehen Zustell- und Auszahlungstag nicht fest; über den letzten Tag ist dort nicht entschieden. Das Beispiel im Modul ist dem Fall nur nachgebildet.
* **§ 1367 ABGB:** 3 Ob 549/80 nennt eine gesetzliche Befristung, keine Verjährung. Bei fristgerechter Mahnung haftet der Erbe ohne diese Beschränkung weiter. Ob eine Hemmung wirkt, ist nicht entschieden.
* **§ 1367 ABGB, Bürge und Zahler:** 3 Ob 549/80 nimmt ihn nach dem Hofdekret JGS 1839/229 aus. Das 1. BRBG (BGBl. I Nr. 191/1999) hat das Hofdekret nicht im Anhang; es gilt nach §§ 1 und 5 nur mehr für Sachverhalte vor dem 1. 1. 2000. Ob die Ausnahme danach weiter gilt, ist nicht entschieden: `offen`, mit beiden Lesarten (`LesartZahler`).
* **§ 1484 ABGB:** 10 Ob 33/21g (Rz 46): Die Verjährung beginnt mit der ersten konkreten Möglichkeit. Ob eine dritte Gelegenheit nach der Verjährungszeit genügt, lässt die Entscheidung offen.
* **§ 1488 ABGB:** Vergleichsverhandlungen hemmen den Ablauf (4 Ob 74/07x, RS0122093).
* **§ 14 Abs 3 EKEG:** Die Verjährung wird nur auf Einrede beachtet (4 Ob 26/26s, 8. 10. 2026).

## Weitere Änderungen an denselben Definitionen

* § 1367: Die Einmahnung geht mit ihrem Tag ein. Bisher verhinderte auch eine Einmahnung nach zehn Jahren das Erlöschen. Wurde die Schuld nicht fällig, ist das Ergebnis `offen`; der Wortlaut verlangt die „verfallene Schuld“.
* § 1488: Die richterliche Hilfe geht mit ihrem Tag ein. Bisher half auch eine Klage nach den drei Jahren.
* § 1484: Die Verjährungszeit folgt aus dem Träger (`jahre`), weil § 1485 Abs 1 für begünstigte Personen vierzig Jahre verlangt (Folgerung).
* §§ 1367, 1488 ABGB, § 22 UVG: Eine Einmahnung vor dem Tod zählt nicht; eine Klage vor der Widersetzlichkeit und ein Zukommen vor der Auszahlung geben `offen`.

## Veröffentlichte Antworten, die sich ändern

Keine Frage und kein Fall benutzt eine der acht Definitionen; keine Antwort ändert sich. Geändert sind nur Beispielsätze und Befunde auf den Modulseiten:

| Satz | Vorher | Nachher |
|---|---|---|
| `Anweisung.verjaehrung_grenze`, `anweisung_beispiele` | verjährt ab drei vollendeten Jahren | nicht verjährt bis zum letzten Tag; Beispiele in `anspruch_verjaehrung_beispiele` |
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

## Review vom 22. 12. 2026 (13 Befunde, alle behoben)

| Befund | Erledigung |
|---|---|
| K2-1, K4-5 Samstag nicht belegt | Art 5 EuFrÜb (`NOR12010626`) in sechs Modulen, in `CORRECTIONS.md` und oben in der Tabelle |
| K2-2 unpassende Eingaben | Einmahnung zählt erst ab dem Todestag; nicht fällige Schuld mit Einmahnung `offen`; Klage vor Widersetzlichkeit und Zukommen vor Auszahlung `offen`; je ein Beispiel |
| K2-3 Bürge und Zahler | Feld `buergeUndZahler`, `LesartZahler`, Spannung im Kopf, `zahler_beispiele` |
| K2-4 Verjährungszeit als freie Zahl | folgt aus `traeger` und `gemeinschaft` über `jahre` |
| K2-5 Gelegenheiten | `versaeumtInDerZeit` und `versaeumtDanach`; dritte Gelegenheit erst danach: `offen` |
| K2-6 2 Ob 577/92 | Daten als nachgebildet gekennzeichnet, Satz im Bericht gestrichen |
| K2-7 § 1497 ABGB | Annahme in den sechs Köpfen |
| K3-1 fehlende Beispiele | 29. Februar in allen sieben Modulen, Karfreitag bei § 22 UVG |
| K4-1 Beginn bei § 1363 | als Folgerung gekennzeichnet |
| K4-2 § 37 Abs 11 UVG | im Kopf von `UVG/Hoehe` |
| K4-3 gleiche Satznamen | umbenannt: `anspruch_…`, `raten_…`, `kurz_…` |
| K4-4 Befund zu § 1367 | nennt alle Voraussetzungen |

## Prüfungen

Stand nach der Behebung der Reviewbefunde, main 3073ea52 enthalten.

* Bau der sieben Module und ihrer vier direkten Aufrufer (`--wfail`): grün.
* `mutiere.py` für die nach dem Review geänderten Definitionen: 56 gültige Mutanten, 55 getötet. Der überlebende ist gleichwertig: In `erloschenNachTod` steht im Zweig, in dem beide Lesarten übereinstimmen, die andere Lesart. Für `seltenEnde` erzeugt das Werkzeug keinen gültigen Mutanten; zwei Mutanten von Hand (feste dreißig Jahre, Gemeinschaft unbeachtet) sind getötet. Die unveränderten Definitionen in `Anweisung`, `Leibrente` und `Eigenkapitalersatz` waren schon vor dem Review geprüft (alle Mutanten getötet).
* `check_sources.sh --ohne-tests` und die Selbsttests `verify/test_*.py`: ohne Fehler.
* `zitate.py`: keine Meldung zu den sieben Modulen. Die vier Zitate aus den Parlamentsmaterialien in `EKEG/Eigenkapitalersatz` stehen jetzt in ‚…‘, weil sie nicht aus dem RIS stammen.
* `zitate_gate.py`: endet örtlich mit Fehlern in drei Modulen, die dieser PR nicht ändert (`BVG/Gleichheit`, `WEG/ErtraegnisseAbrechnung`, `WGG/Wiedervermietung`).
* Nicht gelaufen: Gate, voller Build, Link-Check der Webseite.

## Gate

Volles Gate am 22. 12. 2026 auf 98c3c082 (gemeinsam mit den PRs #1265, #1266 und #1267): alle Prüfungen grün, auch die Negativkontrollen.
