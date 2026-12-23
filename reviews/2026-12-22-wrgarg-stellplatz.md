# Review 22. 12. 2026: WrGarG §§ 3, 4, 6, 7, 8, 50, 50a, 50b

Geprüft gegen den gespeicherten Gesetzestext (`gesetz.txt`, `par50.txt`) und `jud5.txt`, ohne RIS-Abruf. Kürzel: SV = `WrGarG/Stellplatzverpflichtung.lean`, AU = `WrGarG/Ausstattung.lean`, FR = `Fragen/Garagen.lean`.

## Klasse 1 (falsche Rechtsaussage oder verdrehte Richtung)

1. **AU:108, `behindertenStellplaetze_monoton`:** Docstring „steigt mit der Zahl der Stellplätze nie“. Der Satz beweist das Gegenteil: `n ≤ m → f n ≤ f m`, also sinkt die Zahl nie (§ 8 Abs 1: „für jeweils angefangene 50 Stellplätze ein Stellplatz“).
2. **FR:49–51, `frage_buero_ladepunkte`:** „Muss ein Bürogebäude mit sechs Stellplätzen drei Ladepunkte … haben? Ja.“ § 6 Abs 3d gilt nur „Beim Neubau von Bürogebäuden …, sowie bei Bürogebäuden, die einer größeren Renovierung unterzogen werden“; ein Bestandsbau trifft das nicht. Dasselbe beim Vergleichssatz zum anderen Nicht-Wohngebäude (Abs 3a). Der Satz beweist nur `ladepunkteBuero 6 = 3`. Frage auf den Neubau einschränken.
3. **SV:31–35, `## Rechtsprechung`:** „ein Rechtssatz über die Aufrechnung, die § 50 Abs 6 … regelt“. Er legt **§ 62 Abs 1 Z 4 BO für Wien** aus (Bauanzeige): »dieser Gesetzesstelle« im Zitat ist die BO, nicht § 50 WGarG. Wortlaut: „… daher eine Bauanzeige gemäß § 62 Abs. 1 Z 4 BO für Wien zulässig sei, ist ihr zu entgegnen, dass der Wortlaut dieser Gesetzesstelle …“. Die Aufrechnung (§ 50 Abs 8 alt) ändert danach nichts daran, dass die Verpflichtung ausgelöst wird. Das gekürzte Zitat verschweigt den Bezug.
4. **SV:70–71 und AU:65–66, § 62:** SV: „für bereits genehmigte Verfahren gilt § 62 Abs 2 bis 5“; AU: „Abs 2 bis 5 zu bereits anhängigen Verfahren“. Beides ist falsch: Abs 1–3 betreffen bei Inkrafttreten dieses Gesetzes **anhängige** Verfahren, Abs 4–5 erteilte Bewilligungen („bleiben unberührt“). Abs 1 fehlt. SV nennt § 62 zugleich „nicht gelesen“ und gibt trotzdem seinen Inhalt an.

## Klasse 2 (Überzeichnung, fehlende Kennzeichnung, Grenze in der Prosa)

5. **SV:125–142 (`Wohnbau.bedarf`), SV:50, SV:57–71:** § 50 Abs 4 Z 1 befreit auch „Kleingartenwohnhäuser und Kleingartenhäuser“ (Z 2: kultische und Bestattungsanlagen). Das Modell kennt nur das Kleinhaus und liefert für ein Kleingartenwohnhaus eine Pflicht > 0. Die Lücke steht auch nicht unter „Nicht modelliert“ (dort nur Abs 2).
6. **SV:165–166, `zonenUmfang_monoton`:** Docstring behauptet auch „Zone 1 bleibt unter Zone 2 und Zone 2 unter Zone 3 an beiden Enden“. Der Satz beweist nur die Monotonie in `n`; `zonen_reihenfolge` (ohne Docstring) nur die `oben`-Enden.
7. **AU:43–44, AU:84–90 (Befund und Docstrings Ladepunkte):** „Neubau“ (bzw. größere Renovierung) fehlt: „Ein Nicht-Wohngebäude mit … sechs [hat] eine“ gilt nach § 6 Abs 3a nicht für Bestandsbauten. Unter „Nicht modelliert“ fehlen außerdem die Bedingungen der Renovierung (10 % der Kosten, Lage der Stellplätze) sowie die Vorverkabelung und Leitungsinfrastruktur nach Abs 3a.
8. **AU:89–92, `ladepunkteBuero`:** `n / 2` (abrunden) bei „mindestens ein Ladepunkt je zwei Stellplätze“ ist eine Lesart (7 Stellplätze: 3 oder 4), nicht als solche gekennzeichnet; bei den Bäumen ist das getan. `buero_mindestens_wie_allgemein` hängt nicht daran, wohl aber jeder Wert für ungerade `n`.

## Klasse 3 (Formulierung, Unklarheit)

9. **AU:53–54:** § 6 Abs 3b wird nur als „Vorverkabelung“ wiedergegeben; er verlangt auch „mindestens ein Ladepunkt“.
10. **AU:59–60:** Satz unverständlich („§ 8 Abs 2 bis zu den Anforderungen an den Aufzug“); § 8 Abs 1a ist keine Eingabe, sondern fehlt ganz.
11. **AU:65:** „§§ 9 bis 62 … nicht modelliert“ umfasst die im Nachbarmodul modellierten §§ 50 bis 50b.
12. **SV:19–20, SV:58–60:** Z 5 gilt einmal als „nicht modelliert“, dann als „Eingaben“; eine Eingabe für Aufenthaltsfläche oder Unterrichtsräume gibt es nicht (`Wohnbau` kennt nur Wohnfläche).
13. **AU:71–73:** § 8 Abs 1 knüpft die Schwelle an „mehr als 30 Kraftfahrzeugen“, die Staffel an Stellplätze; die Gleichsetzung beider in `n` steht nicht als Annahme da.

## Klasse 4 (Kleinigkeiten)

14. AU:30: „nicht abgefragt“ und „keine“ in „…“ (laut Hausstil nur für Normwortlaut; ‚…‘ verwenden).
15. AU:62: § 3 Abs 3 und 4 sind entfallen. FR:34–35: „direkt ins Freie führend“ fehlt in der Antwort.
16. AU:100–104: Nutzfläche in ganzen m² ist bei „mehr als“ eine Annahme (1600,5 m² ist mehr als 1600).

Ohne Befund: Gesetzeszitate und Dokumentnummern; Grenzen 30/31, 50/51, 5/6, 199/200, 1600/1601, 250/251, 99/100; 70/80/100 vH mit gekennzeichneter Spanne; 10-vH-Deckel und Vierergruppen; die übrigen Antworten in FR.

Ergebnis: Korrekturen nötig

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1, 1: `behindertenStellplaetze_monoton` Docstring „steigt … nie“ | Korrigiert zu „sinkt … nie“ (`Ausstattung.lean`). |
| Klasse 1, 2: Frage Bürogebäude ohne Neubau-Einschränkung | Frage und Befund auf Neubau begrenzt; Renovierungen in „Nicht modelliert“ (`Fragen/Garagen.lean`, `Ausstattung.lean`). |
| Klasse 1, 3: Rechtssatz beziehe sich auf BO § 62 Abs 1 Z 4 | Nicht übernommen. Der Satz „der Wortlaut dieser Gesetzesstelle“ folgt auf „§ 50 Abs. 8 WGarG 2008“; die Zuordnung zu § 50 ist richtig. Text unverändert. |
| Klasse 1, 4: § 62 falsch beschrieben | Korrigiert: § 62 Abs 1 bis 5 gelesen; Abs 1–3 anhängige Verfahren, Abs 4–5 bestehende Bewilligungen (beide Module). |
| Klasse 2: Kleingartenwohnhäuser und Z 2 bei § 50 Abs 4 | In „Nicht modelliert“ aufgenommen (`Stellplatzverpflichtung.lean`). |
| Klasse 2: Docstring `zonenUmfang_monoton` über Zonenreihenfolge | Docstring verweist nun auf `zonen_reihenfolge`. |
| Klasse 2: Ladepunkte ohne „Neubau“; Abs 3a/3d unvollständig | Docstrings und Befunde mit „beim Neubau“; Renovierungen (Kostenschwelle) in „Nicht modelliert“. |
| Klasse 2: `n / 2` bei Büro nicht als Lesart | Im Docstring als volle Zweiergruppen, wie bei Abs 3a, benannt; keine Lesart, weil der Wortlaut „je zwei“ so gelesen wird. |
