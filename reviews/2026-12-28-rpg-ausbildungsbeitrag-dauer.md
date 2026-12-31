# Review: RPG, Ausbildungsbeitrag und Dauer (§§ 3, 14, 15, 17, 18)

Unabhängiges Review, 28. Dezember 2026. Erst Antworten aus dem Gesetzestext, dann Vergleich mit dem Code. Die Wortlaut-Zitate der Modulköpfe stimmen mit dem Text überein. Klassen: 1 falsches Ergebnis oder falsche Aussage, 2 fehlende Bedingung oder nicht markierte Lesart, 3 Formulierung, 4 Kleinigkeit. A = RPG/Ausbildungsbeitrag.lean, D = RPG/Dauer.lean, F = Fragen/Rechtspraktikanten.lean.

## Funde

- A:93 — 1 — Docstring: der Prozentsatz „steigt von Monat zu Monat nie“; bewiesen ist, dass er nie fällt, und von Monat 7 auf 8 steigt er — § 17 Abs 1: „50%, ab dem achten Ausbildungsmonat 100%“.
- A:123 (auch 62) — 1 — „höchstens 30“ Tage wird nicht durchgesetzt: `teilbetrag 150000 31 = 155000`, mehr als der Monatsbetrag — § 18 Abs 1: „nur ein entsprechender Teilbetrag“.
- A:46 — 1 — „Ein Tag weniger kürzt um genau ein Dreißigstel (`teilbetrag_monoton`)“: bewiesen ist nur ≤; wegen der Abrundung auch nicht wahr (`teilbetrag 100 30 = 100`, `… 29 = 96`).
- A:17 und A:63 — 1 — Teilbetrag nur bei Ende „vor dem letzten Arbeitstag“; Unterbrechung und Ausschluss fehlen, wer danach den Aufruf richtet, rechnet falsch — § 18 Abs 1: „beendet oder unterbricht oder der von der Gerichtspraxis ausgeschlossen wird“ (beim Ausschluss ohne Bezug auf den letzten Arbeitstag).
- A:146 (auch 48) — 1 — `monatsanspruch` hat keine Eingabe „Ausbildung in Strafsachen“ und halbiert bei `strafsachenFaehig = false` jeden Monat, auch in Zivilsachen — § 18 Abs 2: „für die Dauer der Ausbildung in Strafsachen nur zur Hälfte“.
- A:23 — 1 — Die Regel zu ausländischen Leistungen heißt „Ausnahme“; sie erweitert den Ausschluss — § 18 Abs 4: „Das gilt auch bei Bezug vergleichbarer ausländischer Leistungen“.
- A:31 — 1 — „für frühere Fassungen antwortet das Modell nicht“ (§ 18): keine Funktion zu § 18 gibt `none` oder prüft ein Datum; auch `monatsanspruch` umgeht die Datumsschranke von `monatsbetragAb2024`.
- D:82-86 — 1 — `angelobt = false` steht für „verweigert“, heißt laut Docstring aber „nicht geleistet“: Wer krank ausbleibt, hat noch nichts gelobt (§ 4 Abs 1: „bei Antritt“), mit `false false ja true 1` kommt `ja`, obwohl die Ausnahme greift — § 3 Abs 1: „oder wird die Leistung der Angelobung verweigert“. Eingabe sollte die Weigerung sein; auch D:37-38 „Nichtantritt mit Angelobung“ ist so nicht verständlich.
- A:141 — 2 — § 9 Abs 5 verlangt die Fähigkeiten nur, „sofern er nicht durch eine körperliche Behinderung beeinträchtigt ist“; weder Eingabe noch Lesart, ob dann halbiert wird.
- A:121 — 2 — § 18 Abs 1 Satz 2 (Teilbetrag der Sonderzahlung, „ein Neunzigstel“) fehlt und steht nicht unter „Nicht modelliert“.
- A:121 — 2 — `sonderzahlung` ignoriert die Halbierung (§ 18 Abs 2: „sinngemäß gilt dies auch für Sonderzahlungen“; nur im Befund erwähnt) und den Ausschluss nach § 18 Abs 4 (50 vH eines nicht gebührenden Beitrags; nirgends als Lesart genannt).
- A:121 — 2 — Die Bedingung „Für je drei Monate der Gerichtspraxis“ (§ 17 Abs 2) ist weder Eingabe noch ausgewiesene Annahme; die Funktion liefert für jeden Monat einen Betrag.
- A:87 — 2 — Was als „Ausbildungsmonat“ zählt (Monate vor einer Unterbrechung, angebrochene Monate), ist nicht als offen oder als Lesart genannt — § 17 Abs 1.
- D:82 (auch 52) — 2 — Die Wochenfrist steckt mit dem wichtigen Grund in einer Wertung; Tatfrage (rechtzeitig) und Rechtsfrage sind nicht getrennt, Annahme 2 nennt nur den Grund — § 3 Abs 1: „innerhalb einer Woche gerechtfertigt (§ 10)“.
- D:82 — 2 — `tagNachWegfall` wird wörtlich verlangt; was gilt, wenn dieser Tag kein Arbeitstag ist, bleibt ungenannt. Ebenso sagt „Arbeitstage bis zum Antritt“ nicht, dass ab dem Tag nach dem festgesetzten gezählt wird — „am zwölften Arbeitstag nach dem im Zulassungsbescheid festgesetzten Tag“.
- D:118 — 2 — Keine Eingabe, ob die Unterbrechung noch andauert: nach Fortsetzung binnen zwei Monaten meldet die Funktion 27 Monate später trotzdem „beendet“ — § 14 Abs 3: „27 Monate unterbrochen“; § 14 Abs 2 (Fortsetzung). Ob mehrere Unterbrechungen zusammenzählen, ist auch nicht genannt.
- D:119 (auch 53-55) — 2 — „beendet“ schon am rechnerischen Tag ohne Gegenlesart: Ist `beginn` der Ereignistag nach § 902 Abs 2 ABGB, läuft die Frist erst mit diesem Tag ab. Ob `beginn` der erste Tag der Unterbrechung ist, entscheidet über den Grenztag (1. oder 2. April 2022).
- D:145 — 2 — Zeitraum von „insgesamt“ (ganze Gerichtspraxis oder neu ab Fortsetzung) und der Tag, an dem die Unterbrechung nach § 15 beginnt (Start der 27 Monate), sind nicht als Lesart oder offen genannt.
- F:17-19 — 2 — Antwort „Ja“ ohne die Annahmen: kein Ausschluss nach § 18 Abs 4, keine Halbierung nach Abs 2, voller Monat.
- F:40-42 — 2 — Antwort als Gesetzeslage: Lesart zum Grenztag und Annahme „nicht fortgesetzt“ fehlen.
- F:49-53 — 2 — Antwort „Ja“ nennt weder die Wochenfrist der Rechtfertigung noch, dass die Angelobung nicht verweigert wird — § 3 Abs 1.
- D:110-111 — 3 — „nur, wenn die Rechtfertigung feststeht“: der Satz setzt `rechtfertigung = ja` fest und beweist diesen Teil nicht.
- D:45 — 3 — „Ein Monat weniger als 27 lässt die Gerichtspraxis offen“: `beendet_grenze` zeigt nur einen Tag vor der Grenze; „offen“ ist hier `false`, nicht die Wertung.
- D:155 — 3 — „nie zurück … bleibt unterbrochen“: bewiesen ist nur Monotonie in der Tagezahl; eine Fortsetzung nach § 14 Abs 2 ist möglich.
- A:144 — 3 — Docstring lässt das „Sonderruhegeld nach dem Nachtschicht-Schwerarbeitsgesetz“ (§ 18 Abs 4) weg.
- F:8 und F:18 — 3 — „Gehaltsstufe v1/1“ statt „Entlohnungsgruppe v1, Entlohnungsstufe 1“ (§ 17 Abs 1).
- F:27 — 3 — „dass der Teilbetrag fällig ist“ meint anwendbar (Fälligkeit regelt § 20); Kalendertage (Annahme 4) werden nicht genannt.
- A:32 — 4 — Bei den Übergangsbestimmungen fehlen § 28a (alte Rechtslage für Anträge bis 30. Juni 2011) und § 29 Abs 2e (§ 18 Abs 4 nur für Anträge nach dem Inkrafttreten).

## Schritt 1 Antworten

Fragen: (1) Ja, 1 500 und 3 000 Euro, ohne Kürzung. (2) Ja, 1 000 Euro. (3) Ja, 13 unterbrechen, 12 nicht. (4) Ja mit Vorbehalt: ununterbrochen seit Beginn des 1. Jänner 2020; Grenztag hängt an der Zählweise. (5) Ja, wenn binnen einer Woche gerechtfertigt und Angelobung nicht verweigert.
Grenzfälle: (a) 1 500 / 3 000 Euro. (b) 1 000 Euro. (c) 12 nein, 13 ja. (d) 31. März 2022 nein, 1. oder 2. April je nach Lesart. (e) 12. Arbeitstag wahrt, 13. nicht. (f) Bescheid tritt rückwirkend außer Kraft, keine Ausnahme. (g) Nein, § 17 Abs 2 nennt keinen Monat.

## Gesamturteil

Die Grundzahlen (50/100 vH, ein Dreißigstel, mehr als zwölf Arbeitstage, zwölfter Arbeitstag, 27 Monate) sind richtig umgesetzt und die Zitate stimmen. Vor der Übernahme zu beheben sind die falschen Aussagen und Ergebnisse (Klasse 1), vor allem die Eingabe `angelobt`, der fehlende Deckel beim Teilbetrag, die Halbierung ohne Strafsachen und die unvollständige Beschreibung der Teilbetragsfälle. Danach sollten die Lücken bei Sonderzahlung und § 9 Abs 5 und die Lesarten zu § 14 Abs 3 ausgewiesen werden.

## Erledigung

| Funde | Erledigung |
|---|---|
| Klasse 1 (Prozentsatz, Deckel beim Teilbetrag, Monotonie, Fälle des Teilbetrags, Ausbildung in Strafsachen, ausländische Leistungen, Geltungsbeginn zu § 18, Eingabe zur Angelobung) | behoben: Docstrings und Befunde berichtigt, `teilbetrag` gibt über 30 Tage `none` (`teilbetrag_ueber_30`), `monatsanspruch` fragt nach der Ausbildung in Strafsachen, `ausserKraft` nimmt die Weigerung als Eingabe; die übrigen Grenzen stehen im Kopf |
| Klasse 2 (Behinderung, Sonderzahlung, Ausbildungsmonat, Wochenfrist, Arbeitstage, Fortsetzung, Grenztag der 27 Monate, § 15, Antworten der Fragen) | behoben oder als Annahme bzw. unter „Nicht modelliert“ ausgewiesen (Annahmen in beiden Modulköpfen) |
| Klasse 3 und 4 | behoben; offen gebliebene Punkte hat die zweite Gegenprüfung (`2026-12-28-rpg-ausbildungsbeitrag-dauer-pr.md`) erneut geprüft |
