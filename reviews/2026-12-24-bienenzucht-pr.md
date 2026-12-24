# Review vor dem PR: Bienenzucht in sechs Ländern (24. 12. 2026)

Geprüft gegen die RIS-Texte (Fassung 24. 12. 2026) nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Texte und Fragen, dann
`Grundlagen/Mindestabstand.lean`, die sechs `Bienenstand.lean` und `Fragen/Bienen.lean`. Kein Code geändert, kein Build.
Klassen: 1 = falsches Ergebnis, 2 = zu eng oder zu weit in Randfällen, 3 = Prosa oder Annahmen, 4 = Stil.

**Kein Fund der Klasse 1.** Zahlen, Stufengrenzen, Grenztage und Übergangsregeln stimmen mit den Texten überein.

## Funde
### P1 (Klasse 2) Oberösterreich: ‚offen‘, obwohl die Antwort in jeder Lesart feststeht
* **Ort:** `OoeBZG/Bienenstand.lean`, `heimRegel`, Zweig `!l.aufstellung` bei `sensibel`; ebenso `bewilligt` unter 3 m. **Wortlaut:** § 3 Abs 4 Satz 2: „Die Bestimmungen des Abs. 2 lit. a und des Abs. 3 gelten sinngemäß.“
* **Befund:** Der Zweig liest `vereinbart` und `bewilligt` nicht. Für einen bestehenden Stand bei einer Schule mit Vereinbarung ergibt
  `genuegt (heimRegel { musterLage with sensibel := true, aufstellung := false, vereinbart := true }) 5 = none`. Ob Abs 4 bestehende Stände
  erfasst oder nicht: Die Vorschrift steht nicht entgegen. Ebenso ergibt `bewilligt := some 2` bei 12 m `none`, obwohl 10 m genügen.
* **Fix:** `vereinbart` vor der Prüfung der Aufstellung auswerten (`ohneMindestzahl`); beim Bescheid unter 3 m `offenZwischen b (grund …)`.

### P2 (Klasse 3) Burgenland, Frage zu 550 m: ‚Ja, nach § 9 zulässig‘ ohne Abs 1
* **Ort:** `Fragen/Bienen.lean` `frage_bgld_wander_vereinbart`. **Wortlaut:** § 9 Abs 1: „Wandervölker sind jedoch in einem genügend weiten Abstand von besiedelten Hausbienenständen aufzustellen.“
* **Befund:** Der Modulkopf nennt Abs 1 als nicht modelliert und offen, die Antwort sagt trotzdem ohne Einschränkung ‚nach § 9 zulässig‘.
* **Fix:** ‚Ja, die 600 m des Abs 2 stehen nicht entgegen‘ und Abs 1 als Annahme nennen.

### P3 (Klasse 3) Steiermark: 25-m-Zustimmung nicht als Abstandsregel genannt
* **Ort:** `StmkBZG/Bienenstand.lean`, ‚Nicht modelliert‘ (nur ‚§ 13 bis § 15‘). **Wortlaut:** § 13 Abs 2: Zustimmung der Nachbargrundbesitzer, wenn die Flugfront näher als 25 m an ihrer Grenze stehen soll.
* **Befund:** Wer die Zahlen der §§ 12 und 16 einhält, braucht diese Zustimmung trotzdem. Das Burgenland nennt die 15 m seines § 10, hier fehlt es.
* **Fix:** ‚§ 13 (Abs 2: Zustimmung der Nachbarn unter 25 m)‘.

### P4 (Klasse 3) Burgenland und Steiermark: nach hinten nennt der Text keine Zahl
* **Ort:** `wanderWanderRegel` in `BgldBZG` und `StmkBZG` (`front = false` heißt ‚seitlich‘). **Wortlaut:** „nach beiden Seitenrichtungen“ und „von der Flugfront“ (Bgld § 13 Abs 1, Stmk § 16 Abs 1).
* **Befund:** Für einen Stand hinter dem anderen gibt es keine Eingabe; `false` lieferte dort 300 bzw. 100 m, die der Text nicht nennt.
* **Fix:** Annahme in Docstring und Kopf (‚nur Flugfront und Seiten; nach hinten nennt die Vorschrift nichts‘).

### P5 (Klasse 4) Vorreview nennt eine Datei außerhalb des Repositories
* **Ort:** `reviews/2026-12-24-bienenzucht-nacharbeit.md`, N6, Zeile ‚Ort‘ (und die zugehörige Zeile unter ‚Erledigung‘).
* **Fix:** vor dem PR den Pfad streichen und N6 als Hinweis zu einer internen Arbeitsnotiz führen oder ganz entfernen.

## Eigene Antworten aus Phase 1
Die Antworten stehen in den Docstrings der Fragen; ich habe sie mit den Fragen gesehen, Phase 1 war also nicht blind. Aus den Texten
hergeleitet: Vbg 6 m nein (7 m), 450 m mit Störung nein; Bgld Straße 5 m nein, 550 m vereinbart nach Abs 2 und 3 ja (Vorbehalt Abs 1, P2);
Ktn Schule 15 m nein, 4 m offen; Stmk Mauer ja, 60 Völker 900 m nein; Tirol 45 Stöcke 150 m nein, Altstand mit 70 nein (200 m);
OÖ 8 m vereinbart ja, 31 Völker 800 m nein. Alle zwölf gehen im Ergebnis mit dem Modell zusammen. Grenzfälle gleich: Vbg 30/31 und
1. 1. 2023; Bgld 600, 300/500, 10/40; Ktn 20/50/51, mehr als 15, 1. und 2. 7. 2008; Stmk 50/51; Tirol 20/21, 40/41, 60/61, 21./22. 11. 2025;
OÖ 30/31, 10/50 m, 3 m. Gegenfälle: sensible Nachbarn trotz Zustimmung (Vbg, Tirol), 50 m trotz Hindernis (OÖ) richtig; abweichend P1, P4.

## Korrekturen aus dem Vorreview
| Fund | Stand |
|---|---|
| N1 | behoben (`gegenueberFlugfront`, mit Sätzen) |
| N2 | `offenZwischen` richtig in Kärnten und Tirol; in Oberösterreich unvollständig (P1) |
| N3 | in beiden Modulköpfen genannt; die Burgenland-Frage zieht es nicht nach (P2) |
| N4, N5, N8 | behoben |
| N6 | Funktionsnamen geprüft, sie bestehen; siehe P5 |
| N7 | behoben: Importe, Modultabelle, Stand; `module_erzeugen.py --pruefen`, `stand_daten.py pruefen`, `hash_gate.py` grün |

## Weitere Stichproben
* Ohne Abstandswirkung, nachgelesen: Tirol § 5, Kärnten § 9, Steiermark § 14 (die 3 km in Abs 3 lit b betreffen Seuchen): bestätigt.
* Rechtsprechung wiederholt (Vwgh, nur Rechtssätze): ‚BienenzuchtG Bgld 1965 §3‘ 0 Treffer; ‚BienenzuchtG Vlbg 1990 §2‘ 6 Rechtssätze zu
  92/07/0132 und 92/06/0062, wie im Modulkopf; das Zitat aus 92/07/0132 steht so im Rechtssatz.

## Erledigung

| Fund | Behoben |
|---|---|
| P1 | `OoeBZG.Bienenstand.heimRegel`: ohne Aufstellung werden `vereinbart` und `bewilligt` gelesen; ein Bescheid unter 3 m ist offen zwischen ihm und dem Grundabstand. |
| P2 | `frage_bgld_wander_vereinbart` nennt die nicht geprüfte Regel des § 9 Abs 1 Satz 2. |
| P3 | Steiermark, ‚Nicht modelliert‘: § 13 Abs 2 (Zustimmung der Nachbarn unter 25 m) genannt. |
| P4 | Annahme in beiden Köpfen: `front := false` meint seitlich; für einen Stand dahinter nennt das Gesetz nichts. |
| P5 | Der Fund zu Arbeitsunterlagen außerhalb des Repositorys ist aus dem früheren Bericht entfernt. |
