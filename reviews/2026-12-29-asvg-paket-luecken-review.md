# Review ASVG, Paket Lücken (Commit e186d2c7b), 29. Dezember 2026

**K1: 5 · K2: 5 · K3: 7 · K4: 4.** Inoffiziell, keine Rechtsauskunft. Nichts gebaut.

## K1 (falsches Rechtsergebnis)

1. `Fragen/AusgleichszulageSelbstversicherung.lean`, `frage_bescheid_der_kasse`: „erst mit dem Bescheid können Sie … klagen (§ 67 ASGG)“ ist falsch.
   § 67 Abs 1 ASGG: Klage auch, wenn der Träger „den Bescheid nicht innerhalb von sechs Monaten – handelt es sich um Leistungen aus der Krankenversicherung nicht innerhalb von drei Monaten – erlassen hat“.
   Abs 2: Klage gegen den Bescheid „bei sonstigem Verlust … innerhalb der unerstreckbaren Frist von vier Wochen“ (Pension, Pflegegeld: drei Monate). Die Frist fehlt, „schriftlich“ steht nirgends, und der Satz deckt nichts davon.
   Vorschlag: „Ja, auf Verlangen. Kommt er bei der Krankenkasse binnen drei Monaten nicht, können Sie trotzdem klagen. Gegen den Bescheid haben Sie vier Wochen.“ Frist aus `ASGG/Sozialklage67` im Satz belegen.
2. Ebenda, `frage_pflege_der_mutter`: „Ja, wenn …“ nur aus notwendigen Bedingungen (Stufe 3, erhebliche Beanspruchung).
   Es fehlen Wohnsitz im Inland, häusliche Umgebung und die Ausschlüsse des § 18b Abs 1a (eigene Pension, Pflegekarenzgeld, schon selbstversichert). Wer selbst eine Pension bezieht, bekommt „Ja“.
3. `ASVG/Arbeitsunfall.lean`, `sondertatbestand (.pause true)`: Z 7 schützt die Befriedigung des Bedürfnisses nur, „sofern sie in der Nähe der Arbeits- oder Ausbildungsstätte, jedoch außerhalb der Wohnung des Versicherten erfolgt“; in die Wohnung ist nur der Weg geschützt.
   Die Funktion („Ist der Unfall dabei ein Arbeitsunfall“, `inDerNaehe` = Nähe oder Wohnung) sagt für den Unfall beim Essen zu Hause `true`. Vorschlag: Weg und Tätigkeit trennen, `inWohnung` eigens.
4. Ebenda, `sondertatbestand`: § 175 Abs 1b Satz 2 „Für Örtlichkeiten im Sinne des Abs. 1a Z 2 ist Abs. 2 nicht anzuwenden.“ fehlt. Bei Telearbeit im weiteren Sinn (etwa Café) kommt `true`. Vorschlag: Eingabe zum Ort, dazu ein Satz.
5. `ASVG/AusgleichszulageAnspruch.lean`, `anspruchMitRichtsatz`: Pensionsart und Haushaltspartner sind unabhängig. `.eigene true` mit `.keiner` rechnet den Paar-Richtsatz ohne Partner:
   2027, Pension 1 500 Euro, keine Posten, Aufenthalt ja ergibt `ja`; allein lebend gilt 1 351,57 Euro, also `nein`. Vorschlag: `paar` aus dem Partner ableiten (rechtmäßiger Aufenthalt, gemeinsamer Haushalt) oder Widerspruch als `none`.

## K2 (unehrlicher Typ, Umkehrschluss)

1. `Arbeitsunfall.sondertatbestand`: verlangt `zusammenhang` auch für Z 3 und Z 4, die ihn nicht als eigene Bedingung nennen; `asvg_arztweg_bekanntgeben` beweist `herangezogen false = false` (`nein` aus schweigendem Text).
2. `Bescheid367.bescheidBeiFolge`: Parameter `_e` ist Scheinparameter. Die „entsprechende“ Anwendung verlangt still `abgelehnt`: Entziehung in der KV mit verlangtem Bescheid, ohne `abgelehnt`, ergibt `nein`. Vorschlag: Entziehung usw. als Ablehnung werten oder `offen`, Lesart nennen.
3. `Beitraege31c73.einbehalt`: kein Merkmal zum Personenkreis des § 73 Abs 1 Z 1/Z 2; 6 % für jede Pension, obwohl die Zugehörigkeit nötig ist. Eingabe oder Annahme.
4. `Nettoeinkommen292.uebergabeEinkommen`: „nicht mehr als zehn Jahre“ in vollen Monaten; zehn Jahre und ein Tag sind 120 Monate und zählen noch. Eingabe in Tagen oder Daten.
5. `Richtsatz293.hoechsterRichtsatz []` ergibt 0 statt `none`; `monatsEinheitswert` klemmt `zugepachtet > eigen + verpachtet` still auf 0; `angerechnet (.kapitalertrag j) betrag` lässt Monatsbetrag über Jahresbetrag zu.

## K3 (fehlende Prüfung)

1. `Beitraege31c73.einbehalt`: keine Datumsweiche und keine Annahme. Bis 31. Mai 2025 galten 5,1 % (Vorfassung `NOR40216116`), die Funktion antwortet immer 6 %.
2. `Bescheid367.amtswegigeFeststellungen`: Z 1 ist nur zur Hälfte da; es fehlen der Anspruch auf berufliche Rehabilitation und das Berufsfeld. Abs 4 Schlussteil Satz 1 (amtswegig nach § 255a) ist modellierbar, der Grund „wie Abs 4 Satz 1“ trägt nicht.
3. `Beitraege31c73.beitragstage` wiederholt `KAKuG/Kostenbeitrag.einhebbareTage` (min, 28 minus schon verrechnet): importieren.
4. § 31c: § 810 Abs 4 (2026 kein Entgelt für Pensionsbeziehende) ist nirgends genannt; `serviceEntgelt` liefert den Betrag auch für Angehörige (Abs 2: „vom Versicherten“), ohne Annahme.
5. § 292 Abs 3 Satz 3 letzter Halbsatz („Entsprechendes gilt auch bei der Bewertung von sonstigen Sachbezügen“) weder gerechnet noch als offen genannt.
6. `Versehrtenrente.zusatzrente`: „Summe der Grade“ als Maß der Minderung ist eine Lesart, fehlt unter Annahmen.
7. Übersicht: die Frist § 367 Abs 3 (Bescheid über die Anpassung nur auf Verlangen bis Jahresende) fehlt auf der Fristenseite; der Hinweis, `Beginn` habe keinen passenden Fall, ist kein Grund nach PAKET.md.

## K4 (Text)

1. `befunde/ASVG-Luecken.md`: „kommt der Bescheid oft nicht von selbst“: „oft“ ist nicht bewiesen.
2. `frage_mindestpension`: rechtmäßiger Aufenthalt des Partners fehlt; für Waisenpensionen gelten andere Beträge.
3. `kvBeitrag`: Rundung nicht geregelt, nur eine Lesart gerechnet.
4. `beitragstraeger`: drei verschiedene Träger der Z 2 in einem Wert; die Antwort nennt nicht, wer zahlt.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `grundrichtsatz`, `kinderErhoehung` | § 293 Abs 1, BGBl. II 386/2026 Z 58–65 | Beträge 2027 stimmen (Waisen 497,11 / 746,43 / 883,38 / 1 351,57; Kind 208,54); 2026 laut Anmerkung |
| `kindZaehlt`, `richtsatz` | § 293 Abs 1 Schlussteil | stimmt (<, nur lit a, Inland) |
| `hoechsterRichtsatz`, `zulageZurZweiten` | Abs 3 | stimmt, leere Liste siehe K2.5 |
| `freieStation`, `…Hinterbliebene` | § 292 Abs 3, Z 55 | stimmt; K3.5 |
| `angerechnet` | Abs 4 lit a–t | stimmt, auch lit c (bis 29,07 zählt), lit h 312,16, lit p 82 |
| `landwirtschaftEinkommen` bis `massgebenderStichtag` | Abs 5–13 | stimmt; K2.4, K2.5 |
| `anspruchMitRichtsatz` | § 292 Abs 1, § 293 | K1.5 |
| `serviceEntgelt`, `einheber`, `rueckerstattung` | § 31c | stimmt, 28,10 laut BGBl.; K3.4 |
| `einbehalt`, `bemessung` | § 73 Abs 1, 3 | K2.3, K3.1 |
| `grundlageZulaessig`, `beitragstraeger` | § 74 Abs 2, 2a, 3 | stimmt; K4.4 |
| `beitragstage` | § 447f Abs 7 | stimmt; K3.3 |
| `pvBeitrag`, `hoeherPvZulaessig`, `aufteilung19a`, `hoeherUv`, `tragung` | § 77 | stimmt, Beträge laut BGBl. |
| `beginnPflegeMitGrenze`, `erheblicheBeanspruchung` | § 18b, VwGH | stimmt (`zitate.py` online für das Modul: OK) |
| `bescheid` | § 367 Abs 1 | stimmt |
| `bescheidUeberAnpassung` | Abs 3 | stimmt |
| `bescheidBeiFolge`, `amtswegigeFeststellungen` | Abs 2, 4 | K2.2, K3.2 |
| `sondertatbestand` | § 175 Abs 2 Z 2–9 | K1.3, K1.4, K2.1 |
| `leistungOhneVersicherung`, `rettungImNachbarstaat` | § 176 Abs 3, 4 | stimmt |
| `zusatzrente`, `erhoehungArbeitslos` | § 205a, § 205 Abs 3 | stimmt; K3.6 |

Werkzeuge: `stellen.py --streng` (7 Module) 0 Fehler, 0 Warnungen; `kernlogik.py` 0 harte Verstöße; `vorpruefung.py` 4 Hinweise ohne eigenes Gewicht; `zitate.py --offline` OK (31 Dokumente ohne Zwischenspeichertext).

## Nicht geprüft

Bau, Mutation, Gate; `hinweise.py`, Seitenbau; OGH-Rechtssätze zu §§ 292, 293, 367 nicht erneut gelesen; keine eigene Suche zu §§ 31c, 73, 74; `stand/`-Hashes; `site/meldepflichten.md` zur Zweiwochenfrist des § 18b Abs 4; mitgelieferte „behobene“ Funde (keine vorhanden).

## PAKET.md

Die Funde gehen nicht auf fehlende Regeln zurück: Ausnahmen, unmögliche Eingaben, Scheinparameter, Doppelrechnung, Datumsweiche und „durch den Satz gedeckt“ stehen dort bereits.
