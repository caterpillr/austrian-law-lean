# Semantische Prüfung: `AustrianLawLean/MeldeG/Meldepflicht.lean` (§ 1 Abs 7 — Reihenfolge- und Einfügeinvarianz)

Geprüfter Umfang: Änderungen in `AustrianLawLean/MeldeG/Meldepflicht.lean` im Kopfabschnitt `## Befunde` (Z. 137–142) sowie im Abschnitt `§ 1 Abs 7: Hauptwohnsitz für jede Liste von Wohnsitzen` (Docstring von `ohne_mittelpunkt_egal`, neue Sätze `hoechstes_perm`, `spitze_perm`, `hauptwohnsitz_perm`, `ohne_mittelpunkt_ueberall_egal` sowie die neuen `example`-Blöcke, Z. 550–637). Es wurde keine Definition geändert.

Quellabgleich: § 1 Abs 7 MeldeG (`NOR40247577`).

## Prüfergebnis nach Leitfragen

1. **Sagt jede Prosa nicht mehr als der Satz?**
   * **Kopf (`## Befunde`, Z. 137–142):** Alle fünf genannten Bezeichner (`keiner_iff`, `eindeutig_ueberwiegt`, `ohne_mittelpunkt_egal`, `ohne_mittelpunkt_ueberall_egal`, `hauptwohnsitz_perm`) existieren unter exakt diesem Namen und beweisen die unmittelbar zugeordnete Aussage.
   * **Docstring `ohne_mittelpunkt_egal` (Z. 550–553):** Verweist zutreffend auf `hauptwohnsitz_perm` und `ohne_mittelpunkt_ueberall_egal`.
   * **`hoechstes_perm` (Z. 562–566) & `spitze_perm` (Z. 568–572):** Hilfssätze; die Prosa gibt exakt `ws.Perm ws' → hoechstesNaheverhaeltnis ws = hoechstesNaheverhaeltnis ws'` bzw. `(spitze ws).Perm (spitze ws')` wieder.
   * **`hauptwohnsitz_perm` (Z. 574–592):** Die Gleichheit `hauptwohnsitz ws = hauptwohnsitz ws'` deckt alle drei Konstruktoren von `Hauptwohnsitz` (`.eindeutig id`, `.keiner`, `.gleichstand`) exakt wie beschrieben ab.
   * **`ohne_mittelpunkt_ueberall_egal` (Z. 594–604):** `vor ++ extra ++ nach` erfasst Einfügen vorn (`vor = []`), in der Mitte und hinten (`nach = []`) für beliebiges `naheverhaeltnis` und verallgemeinert `ohne_mittelpunkt_egal` (`nach = []`).
   * **Einzige Unschärfe (Klasse 4):** Der Docstring in Z. 623 bindet in Lean 4 nur an das erste der beiden folgenden `example`-Deklarationen (siehe Fund 4.1).

2. **Stimmen die Aussagen im Wortlaut zu § 1 Abs 7 MeldeG?**
   * Nach § 1 Abs 7 MeldeG (`NOR40247577`) gilt bei mehreren Wohnsitzen mit Mittelpunkt der Lebensbeziehungen: *„so hat er jenen als Hauptwohnsitz zu bezeichnen, zu dem er das überwiegende Naheverhältnis hat“*. Das Gesetz kennt keine Reihenfolge der Wohnsitze und keinen Vorrang nach Aufzählung. Die Aussage in `hauptwohnsitz_perm` (*„Das Gesetz kennt keine Reihenfolge der Wohnsitze; das Modell führt keine ein“*) trifft den Wortlaut exakt.

3. **Sind die Beispiele nicht-leer und beidseitig (`eindeutig` / `gleichstand`)?**
   * Ja. Alle Listen in den neuen Beispielen (Z. 608–637) enthalten zwei oder drei Wohnsitze. Das erste `example` (Z. 608–621) prüft sowohl `.eindeutig 2` (Einfügen eines Wohnsitzes ohne Mittelpunkt mit Naheverhältnis 99 vorn und in der Mitte sowie umgekehrte Reihenfolge) als auch `.gleichstand` in beiden Reihenfolgen (`[1, 2]` und `[2, 1]` bei jeweils Naheverhältnis 8). Die beiden Anwendungsbeispiele (Z. 624–637) wenden `hauptwohnsitz_perm` und `ohne_mittelpunkt_ueberall_egal` direkt auf nicht-leere Listen an.

4. **Gibt es versteckte Annahmen?**
   * Keine versteckten Hypothesen in den vier neuen Sätzen: `hoechstes_perm`, `spitze_perm` und `hauptwohnsitz_perm` gelten für alle `ws ws' : List Wohnsitz` mit `ws.Perm ws'` (ohne `Nodup`, Nicht-Leerheit oder verschiedene `id`s); `ohne_mittelpunkt_ueberall_egal` gilt für alle `vor extra nach : List Wohnsitz` allein unter `∀ w ∈ extra, w.mittelpunkt = false`.
   * *Abgrenzungshinweis (kein Fund):* `List.Perm` erhält Vielfachheiten (Multimenge, nicht Menge); ein doppelt eingetragener Wohnsitz führt bei der unveränderten Definition `hauptwohnsitz` zu `.gleichstand`. Die neue Prosa spricht jedoch präzise von Umordnungen von Listen (`Perm`) und behauptet keine Duplikat-Invarianz.

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung
Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche
Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile
Keine Funde.

### Klasse 4 — Kleinere Unschärfen

* **4.1 Docstring-Bindung bei zwei getrennten `example`-Blöcken**
  * **Datei / Stelle:** `AustrianLawLean/MeldeG/Meldepflicht.lean`, Z. 623–637 (Docstring Z. 623 über dem zweiten `example` Z. 624–629; drittes `example` Z. 631–637 ohne eigenen Docstring).
  * **Behauptung im Docstring:** *„Anwendung der Sätze auf konkrete Listen: Umstellen und Einfügen eines Wohnsitzes ohne Mittelpunkt.“*
  * **Tatsächliche Aussage im Lean-Code:** In Lean 4 bindet ein `/-- ... -/`-Docstring nur an die unmittelbar folgende Deklaration. Das `example` in Z. 624–629 beweist allein das Umstellen (`hauptwohnsitz_perm`), während das Einfügen eines Wohnsitzes ohne Mittelpunkt (`ohne_mittelpunkt_ueberall_egal`) erst in einem zweiten, separaten `example` (Z. 631–637) folgt.
  * **Vorschlag:** Entweder beide Gleichungen als Konjunktion (`∧`) in ein einziges `example` zusammenfassen oder jedem der beiden `example`-Blöcke einen eigenen passenden Docstring geben.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 1

## Erledigung

| Fund | Erledigung |
|---|---|
| 4.1 Docstring über zwei `example` | Jedes der beiden Beispiele hat einen eigenen Docstring (`AustrianLawLean/MeldeG/Meldepflicht.lean`). |
