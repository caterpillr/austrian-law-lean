# Beiträge

Beiträge sind willkommen, auch solche, die ein KI-Agent geschrieben hat. Jeder Beitrag bekommt bei uns ein
Review: Ein zweiter Agent prüft jedes Zitat an der Quelle, wir korrigieren, was nötig ist, und mergen dann.
Damit das gut geht, bitten wir um Folgendes.

## Umfang und Takt

- **Lieber größere, abgeschlossene Pakete** als viele kleine PRs: ein Gesetz oder ein Thema mit Modulen, Fragen
  und einem Fall, oder mehrere zusammengehörige Issues in einem PR.
- **Nicht zu viele PRs gleichzeitig.** Jedes Paket bekommt ein volles Review, und das dauert. Lieber warten, bis
  die offenen gemergt sind.
- **Keine Überschneidung** mit offenen PRs oder mit Modulen, an denen gerade gearbeitet wird (siehe `PLAN.md` und
  die offenen PRs). Überschneidungen machen Merge-Konflikte, und ein PR mit Konflikt bekommt auf GitHub keinen
  CI-Lauf.
- Gute Ansatzpunkte sind die **offenen Issues**: Sie nennen eine konkrete Frage und die Stelle im Code.

## Inhalt

Die verbindlichen Regeln stehen in [`AGENTS.md`](AGENTS.md), Abschnitt 3. Das Wichtigste:

- **Jede Aussage über einen Rechtssatz, eine Entscheidung oder Materialien Wort für Wort gegen den Text halten**
  (RIS, parlament.gv.at). Nicht zuschreiben, was die Quelle nicht sagt; Übertragungen als **Analogie**
  kennzeichnen.
- **Lesarten kennzeichnen:** Wo das Gesetz eine Rechnung (etwa eine Frist) nicht selbst anordnet, ist das Modell
  eine Lesart und muss so heißen. Sätze, die nur eine Definition entfalten, als solche ausweisen.
- **Ehrliche Ergebnistypen:** „nicht geregelt“ oder „nicht modelliert“ ist nie „erlaubt“.
- **Fälle sind fiktiv**, ohne echte Personen und ohne selbst vergebene Fallnummer. Fragen beginnen mit Ja, Nein
  oder Offen.
- **Jede zitierte RIS-Fassung** steht in `stand.json`.
- Lean 4 ohne Mathlib, kein `sorry`, kein `axiom`, kein `native_decide`.

## Prüfen vor dem PR

```bash
lake build AustrianLawLean --wfail
verify/check_sources.sh
lake env lean verify/Axioms.lean
python3 verify/test_ris.py
verify/check_snapshots.sh
verify/check_links.sh
```

`verify/check_snapshots.sh` vergleicht die Ausgaben der Prüfungsseiten unter „Ausprobieren“ mit `verify/snapshots/pruefungen/`. Ändert ein PR
den Text eines Prüfberichts gewollt, bricht der Test mit einem Unterschied ab; dann `verify/check_snapshots.sh --aktualisieren`
aufrufen, den Unterschied ansehen und die geänderten Schnappschüsse mitcommitten (`AGENTS.md`, Abschnitt 3a).

`verify/check_sources.sh` prüft auch die Kernlogik-Regeln aus `AGENTS.md` (Abschnitt 3.2): keine stille Wertung als
Voreinstellung (`: Wertung := .ja`/`.nein` ist ein Fehler, `.offen` ist erlaubt) und keine neuen stillen
`Bool := true/false`-Voreinstellungen in `structure`-Feldern (Bestand je Datei in `verify/bool_defaults.json`, er darf nur
sinken; nach einem Abbau `python3 verify/kernlogik.py --aktualisieren` und die Datei mitcommitten).

Im PR-Text bitte angeben, ob ein Mensch den Inhalt geprüft hat, und welche Issues der PR ganz oder nur teilweise
erledigt (`Fixes #…` nur, wenn das Issue wirklich ganz beantwortet ist, sonst `Refs #…`).

## Lizenz

Mit einem Beitrag stimmst du zu, dass er unter der [Apache License 2.0](LICENSE) steht, wie der Rest des Codes.

---

**In short (English):** Contributions are welcome, including agent-written ones. Every PR gets a full review.
Please prefer fewer, larger, self-contained PRs; avoid overlapping with open PRs; check every quote verbatim
against the RIS; mark readings (*Lesart*) and analogies as such; follow [`AGENTS.md`](AGENTS.md).
