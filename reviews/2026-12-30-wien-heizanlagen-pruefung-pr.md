# Review vor dem PR: WHLKG 2015 (Wien), §§ 21 bis 26, 23a, 34

**K1: 0 · K2: 0 · K3: 1 · K4: 4**

Frischer Review nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft. Nichts gebaut, keine RIS-Abfrage, keine Rechtsprechung neu abgefragt. Klassen nach dem Skill: 1 verdrehte Ungleichung oder Rundung, 2 Widerspruch zum Rechtstext, 3 überzogene Behauptung, 4 kleine Unschärfe.

## Eigene Antworten vor dem Lesen der Rümpfe (Gesetzestext, Fragen, Signaturen)

| Punkt | Mein Wert | Modell |
|---|---|---|
| Gas, Abstand nach § 23 Abs 1 | unter 26 kW 4 Jahre, ab 26 kW 2, ab 50 kW 1; BHKW jährlich | gleich |
| § 22 | erstmals über 400 kW (400 nicht); 1 bis einschließlich 2 MW 5 Jahre, darüber 3 | gleich |
| § 23a neu (15.7.2026) | mehr als 70 kW alle 5, mehr als 290 kW alle 3 Jahre | gleich (nur Summe über 290: offen) |
| § 23a ab 14.7.2021 | Heizung über 20 kW alle 2 Jahre | gleich |
| 4 Wochen | 15.1.2026 → 12.2.; 14.2.2026 → 14.3. (Sa), bis 16.3. offen | gleich |
| 8 Wochen / 2 / 5 Jahre ab 4.2.2026 | 1.4.2026 / 4.2.2028 / 4.2.2031; Nachprüfung bis 29.4.2026 | gleich |
| Zeitraum § 21 Abs 3 | Stichtag 10.3.2026 → bis 30.6.2026 | gleich |
| § 25 Abs 3 Z 2 | „um nicht mehr als“: 100 % und 20 % eingeschlossen | gleich |
| § 34 Abs 2 | 21 000 Euro, 6 Wochen; Grenzen eingeschlossen | gleich |
| Die 13 Fragen | Antworten wie im Modell | gleich |

Gesuchte Ausnahmen, die ein Ergebnis ändern: § 21 Abs 1 (Ausfallreserve, 250 Stunden, Raumheizgerät, Messöffnung) und § 23a Abs 7 und 8 sind abgebildet; § 22a ist als nicht modelliert genannt. Kaminöfen sind nach § 2 Z 43 Raumheizgeräte; die Frage dazu stimmt darin.

Erneut gelesen, als „ohne Wirkung“ geführt: §§ 13 und 14b, §§ 20 und 20a, §§ 32, 33 und 35. Ergebnis: keine zusätzliche Ausnahme von den modellierten Abständen und Fristen. § 14b Abs 4 betrifft nur neue oder größer renovierte Wohngebäude und geht als Wertung `kriterien14b` ein.

## K3

**K3-1 `AustrianLawLean/Fragen/WienHeizung.lean`, `frage_kaminofen`: „Kehrpflichten bleiben unberührt (§ 21 Abs 1 WHLKG)“.** § 21 Abs 1 sagt „Unbeschadet der Wartungspflichten nach dem WFPolG 2015“, nicht Kehrpflichten. Ob eine Kehrpflicht besteht, steht in einem anderen Gesetz, das dieses Modul nicht liest.
Vorschlag: „Die Wartungspflichten nach dem WFPolG 2015 bleiben unberührt (§ 21 Abs 1 WHLKG).“

## K4

1. `AustrianLawLean/WHLKG/Heizanlagen.lean`, `ausgenommen`: `blockheizkraftwerkInIsolierterLage := true` nimmt auch eine Anlage mit `art := .feuerung` aus (§ 21 Abs 1 Z 2 nennt nur Blockheizkraftwerke). Die Eingabe ist widersprüchlich und wird nicht abgefangen.
2. `AustrianLawLean/WHLKG/Heizanlagen.lean`, `pruefplan`: Für 1,5 MW kommt „umfassend alle 5 Jahre“. Daneben verlangt § 22a Abs 1 Messungen alle drei Jahre. § 22a steht unter „Nicht modelliert“; ein Halbsatz zum kürzeren Messabstand würde Fehllesen verhindern.
3. `AustrianLawLean/WHLKG/Maengel.lean`, `geringeUeberschreitung`: Die Gegenlesart der 20 % (Prozentpunkte) ist im Kopf genannt, aber ohne Beispiel, das den Unterschied zeigt (AGENTS.md, offene Lesarten). Beispiel: Grenze 10,0 %, gemessen 12,1 %: Modell zwei Jahre, Gegenlesart fünf.
4. `AustrianLawLean/WHLKG/Heizanlagen.lean`, Befunde: Offen ist neben dem Warmwasserbereiter unter 26 kW ohne Gas auch der mit standardisiertem Brennstoff ab 50 kW; der Befund nennt nur den ersten (die Lesarten nennen beide).

## Vergleich mit dem früheren Review

`reviews/2026-12-30-wien-heizanlagen-pruefung.md` erst nach Schritt 1 gelesen. Die dort als erledigt geführten Punkte K1-1, K2-1 bis K2-3, K4-3 bis K4-5 sind im Code so vorhanden. Kein offener Rest der Klassen 1 und 2.

## Erledigung

| Nr | Was getan wurde |
|---|---|
| K3-1 | Antwort berichtigt: Wartungspflichten nach dem WFPolG 2015. |
| K4-1 | Im Doc-Kommentar von `ausgenommen` als ungeprüfte Voraussetzung genannt. |
| K4-2 | Befund zu § 22a ergänzt. |
| K4-3 | Beispiel für die Gegenlesart in Prozentpunkten ergänzt. |
| K4-4 | Befund um den Fall ab 50 kW ergänzt. |
