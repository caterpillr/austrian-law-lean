# Zweite Prüfung: RPG, Ausbildungsbeitrag und Dauer (§§ 3, 14, 15, 17, 18)

28. Dezember 2026. Erst Antworten aus dem Gesetzestext, dann Vergleich mit dem Modell. Klassen: 1 falsches Ergebnis oder falsche Aussage
über das Gesetz, 2 fehlende Bedingung oder Lesart, 3 und 4 Kleineres. A = `RPG/Ausbildungsbeitrag`, D = `RPG/Dauer`,
F = `Fragen/Rechtspraktikanten`. Keine Rechtsauskunft.

## Funde

- **1, D `ausserKraft` (Docstring):** `arbeitstage` sei „gezählt ab dem festgesetzten Tag“. § 3 Abs 1 sagt „am zwölften Arbeitstag **nach**
  dem … festgesetzten Tag“. Wer den Tag selbst mitzählt, gibt am letzten zulässigen Tag 13 ein und erhält `ja`.
  Fix: „gezählt ab dem Tag nach dem festgesetzten Tag“.
- **1, A, „Nicht modelliert“:** „die Beträge gelten für Ausbildungen ab diesem Tag“. § 29 Abs 2q setzt nur § 17 Abs 1 mit 1. 1. 2024 in
  Kraft und beschränkt ihn nicht auf neue Ausbildungen; das Modell selbst stellt auf den Kalendermonat ab (Annahme 6).
  Fix: „gelten für Kalendermonate ab diesem Tag (Ausnahme § 28a)“.
- **2, A `teilbetrag` und Annahme 5:** „Ende, Unterbrechung oder Ausschluss vor dem letzten Arbeitstag“. In § 18 Abs 1 steht „vor dem letzten
  Arbeitstag“ nur beim Beenden und Unterbrechen; „oder der von der Gerichtspraxis ausgeschlossen wird“ hat diese Schranke nicht.
  Fix: Docstring, Annahme 5 und die Klammer beim Wortlaut trennen.
- **2, A `sonderzahlung`:** liefert immer den halben ungekürzten Betrag, auch für jemanden mit Pension (`sonderzahlung 300000 8 = 150000`,
  während `monatsanspruch` 0 gibt) und ohne Halbierung nach § 18 Abs 2. Annahme 5 (der Aufrufer wende `monatsanspruch` auf den Beitrag an)
  hat dafür keinen Weg, und der Docstring warnt nicht. Fix: `sonderzahlung (beitrag : Nat) := beitrag / 2` auf den Ausgang von
  `monatsanspruch` anwenden, oder beides im Docstring nennen.
- **2, A Geltungsbeginn:** Als Übergangsrecht werden nur Art XXIV und XXXIV erledigt. § 28a (Antrag bis 30. 6. 2011: alte Rechtslage, auch
  nach späteren Unterbrechungen) betrifft die Beträge; `monatsanspruch 2024 …` gibt für solche Personen den neuen Satz.
  Fix: § 28a unter „Nicht modelliert“ in A nennen.
- **2, A `monatsanspruch`, Annahme 8:** § 9 Abs 5 verlangt die Fähigkeiten nur, „sofern er nicht durch eine körperliche Behinderung
  beeinträchtigt ist“. „In `strafsachenFaehig` enthalten“ sagt nicht, was der Aufrufer dann eingibt; mit `false` wird still halbiert.
  Fix: eigene Eingabe `behinderung`, bei fehlender Fähigkeit mit Behinderung offen (`none`), oder die gewählte Lesart ausdrücklich nennen.
- **2, D `unterbrochenDurchAbwesenheit`:** Worauf sich „insgesamt“ bezieht (ganze Gerichtspraxis oder neu nach Fortsetzung) und ab welchem
  Tag die Unterbrechung gilt (Beginn der 27 Monate), ist nicht als offen genannt. Die alte Fassung sagte „in einem Ausbildungsjahr“.
  Fix: je ein Satz bei den Annahmen.
- **2, D `beendetDurchUnterbrechung`, Annahme 3, F `frage_27_monate_beendet`:** Die Gegenlesart fehlt: Ist `beginn` der Ereignistag im Sinn
  des § 902 Abs 2 ABGB, endet die Frist erst mit Ablauf des 1. 4. 2022. Beim geklemmten Fall (Beginn 31. 1. 2020) meldet das Modell schon am
  30. 4. 2022 „beendet“, obwohl 27 Monate ab diesem ersten Tag erst mit Ablauf des 30. 4. voll sind. Fix: Gegenlesart in Annahme 3, ein
  Halbsatz in der Antwort.
- **2, F `frage_krank_am_monatsersten`:** Die Antwort „Ja, wenn …“ nennt die Wochenfrist nicht („innerhalb einer Woche gerechtfertigt“).
  Fix: in Frage und Antwort ergänzen.
- **3, A `monatsanspruch_pension`, `monatsanspruch_zivil`:** „ab 2024“, bewiesen nur für 2024. Fix: `(j : Nat) (h : 2024 ≤ j)`.
- **3, A `monatsanspruch` (Docstring):** gilt nur für einen vollen Monat ohne Kürzung nach § 12 Abs 2 und § 18 Abs 1 und 3; das steht nur im Kopf.
- **3, A Geltungsbeginn:** „Gerichtspraxis nach dem 18. Juni 2009 beginnt“. § 29 Abs 2e stellt für § 18 Abs 4 auf den **Antrag** auf Zulassung ab.
- **3, A Annahme 3:** § 20 Abs 2 (Sonderzahlung mit den Beiträgen für Februar, Mai, August, November) gehört als Anhaltspunkt dazu.
- **3, D Annahme 1:** Was gilt, wenn der Tag nach Wegfall kein Arbeitstag ist, bleibt ungenannt.
- **4:** A Annahmen in der Folge 1–5, 7, 8, 6; „Nicht modelliert“ in A (ausländische Leistungen) und D (§ 14 Abs 2) doppelt; F „Gehaltsstufe
  v1/1“ statt „Entlohnungsgruppe v1, Entlohnungsstufe 1“; D Befund „Nichtantritt mit Angelobung“ meint „ohne Verweigerung der Angelobung“;
  A und D haben keine Zeile `-- Modultabelle:`.

## Prüfblatt

Nachgelesen: §§ 6, 11 und 20 („no effect“). §§ 6 und 11 bestätigt. § 20 ändert keinen Betrag, Abs 2 berührt aber Lesart 3 (oben).

## Ergebnis

Die Zahlen (50 und 100 vH, ein Dreißigstel, mehr als zwölf Arbeitstage, zwölfter Arbeitstag, 27 Monate) entsprechen dem Text. Vor dem PR
sollten die beiden Funde der Klasse 1 und die Funde zu `sonderzahlung`, § 28a und § 9 Abs 5 behoben werden.

## Durchsicht der Lean-Aussagen

Ein weiterer Agent hat nur die Sätze und Docstrings gelesen. Er fand keine leeren oder unerfüllbaren Voraussetzungen; die Punkte zu
zu engen Sätzen (nur 2024, nur 31 Tage, feste Rechtfertigung), zu weiten Docstrings und fehlenden Beispielen stehen unten in der
Erledigung.

## Nachrechnung ohne Modell

Fünf Fragen, nur aus dem Gesetzestext beantwortet: 1 500 und 3 000 Euro (1), 1 000 Euro (2), unterbrochen (3), nach 27 Monaten
beendet (4), Bescheid bleibt (5). Alle fünf stimmen mit dem Modell überein. Abweichend waren nur die Vorbehalte: die Zählweise der
27 Monate (jetzt als Gegenlesart genannt) und die Wochenfrist der Rechtfertigung (jetzt in Frage 5).

## Erledigung

| Fund | Erledigt |
| --- | --- |
| `ausserKraft`: Zählbeginn der Arbeitstage | am Text bestätigt; Docstring „ab dem Tag nach dem festgesetzten Tag“ |
| § 17 „für Ausbildungen ab diesem Tag“ | ersetzt durch Kalendermonate, mit § 28a als Ausnahme |
| `teilbetrag`: Schranke beim Ausschluss | Wortlaut-Klammer und Annahme 5 getrennt |
| `sonderzahlung` ohne Halbierung und Ausschluss | nimmt jetzt den Beitrag; mit Beispiel auf `monatsanspruch`; Ausschluss als Lesart (Annahme 9) |
| § 28a fehlt | am Text bestätigt; unter „Geltungsbeginn“ und „Nicht modelliert“ |
| § 9 Abs 5 Behinderung | neue Eingabe `behinderung`; ohne Fähigkeiten dann `none` (Annahme 8) |
| „insgesamt“ und Beginn der Unterbrechung | Annahme 6 in `Dauer` |
| Gegenlesart § 902 Abs 2 ABGB, geklemmter Fall | Annahme 3 und Antwort zu Frage 4 |
| Wochenfrist in Frage 5 | in Frage und Antwort |
| Sätze nur für 2024, nur für 31 Tage, feste Rechtfertigung | `monatsanspruch_pension`, `monatsanspruch_zivil` ab 2024; `teilbetrag_ueber_30`; `ausnahme_braucht_alles` für jede Wertung |
| „steigt nur einmal“ ohne Satz | neuer Satz `prozentsatz_sprung` |
| Entfaltungssätze als Befund | als ausgewiesen gekennzeichnet |
| Beispiel für `some false` | ergänzt |
| § 29 Abs 2e (Antrag), § 20 Abs 2, Annahme zum Tag nach Wegfall, Reihenfolge und Doppelungen | im Kopf berichtigt |
| Modultabelle | Zeile in beiden Modulen |
