# Review 2026-12-27: Taxi-Betriebsordnungen OÖ, NÖ, Salzburg, Tirol und `Fragen/Taxi.lean`

Geprüft gegen die lokal gespeicherten Volltexte (Fassung 27. 12. 2026), ohne RIS-Abfrage und ohne Lean-Lauf. Die Rechtsprechung (VwGH 2010/02/0252, LVwG-2021/25/0314-3, Trefferangaben aller Module) ist lokal nicht gespeichert und daher **nicht geprüft**. Befunde nach Schwere.

## Klasse 1: falsches Ergebnis oder falsche Behauptung
1. `TaxiNOe.kofferraumGenuegt`, `TaxiSbg.masseSbg`: NÖ § 2 Abs 2 und Sbg § 15 Abs 2 lit d: „… erweiterbar, wobei mindestens fünf Sitzplätze … verbleiben“. Das „wobei“ gehört nur zur Erweiterung. Modell verlangt 5 Plätze auch bei vorhandenen 400 l (`kofferraum_grenze`: 400 l, 4 Sitze = `false`). Fix: `400 ≤ l || (erweiterbar && 5 ≤ sitze)`, Lesart und Satz ändern.
2. `TaxiSbg.ausschliessbarSbg`: § 8 Z 2 „Tiere, insbesondere bösartige oder verschmutzte Tiere sowie Hunde, die keinen Maulkorb tragen, ausgenommen Assistenzhunde“. Jedes Tier kann ausgeschlossen werden; Modell gibt für eine saubere, ruhige Katze oder einen Hund mit Maulkorb `false`, obwohl der Docstring selbst „nicht abschließend“ sagt. Fix: Eingabe `tier && !assistenzhund`.
3. `wechselgeldOOe/NOe/Sbg/Tirol`: § 13 Abs 4 OÖ, § 6 Abs 1 NÖ, § 32 Abs 1 Sbg, § 9 Tirol nennen nur die Fähigkeit, auf 100 bzw. 50 € herauszugeben. Bei Fahrpreis (Tirol: Note) über dieser Grenze liefert das Modell `false` (= Pflicht verletzt), auch mit genug Wechselgeld; NÖ-Docstring nennt das selbst „falsch“. Fix: `Option Bool`, `none` oberhalb; Sätze dazu.
4. `TaxiOOe.ersatzfahrzeugZulaessig`, Befund „Die vier Wochen sind 28 Kalendertage“, `Fragen.frage_oo_ersatz`: § 27 Abs 1 „längstens jedoch für vier Wochen, gerechnet ab dem Datum …“. Nach der üblichen Wochenrechnung (vgl. § 902 Abs 2 ABGB, hier aus dem Gedächtnis: 1. 3. bis 29. 3.) wäre der 29. Kalendertag noch erfasst. Die Frage antwortet fest „Nein“, die Gegenlesart fehlt. Fix: Tag 29 `none`/offen, Lesart mit Gegenlesart, Befund und Frage anpassen.
5. `TaxiNOe.tuerenGenuegen`: § 2 Abs 1 „mindestens vier Türen“; die 1000 mm gelten nur für den Ersatz zweier Türen. 4 Drehtüren plus schmale Schiebetür ergibt `false`; 3 Drehtüren plus schmale Schiebetür (vier Türen) ebenso. Fix: schmale Schiebetür als eine Tür zählen; Satz `tuerenGenuegen 4 (some 999) = true`.
6. `TaxiSbg` Kopf „§ 15 Abs 4 … ist als Eingabe modelliert“: Keine Funktion hat diese Eingabe. § 15 Abs 4 (Mietwagen vor 1. 1. 2021), § 42 (Ausnahme zu § 15 Abs 2) und § 44 Abs 3, 4, 10 fehlen; `frage_sbg_laenge` sagt daher zu Unrecht ausnahmslos „Nein“. Fix: Eingabe ergänzen oder Behauptung streichen und Frage einschränken.
7. `TaxiNOe.fahrpreisanzeigerNOe`: § 12 Abs 4 „… oder die jeweilige Tarifordnung dies vorsieht“. Docstring sagt „(Eingabe)“, die Eingabe gibt es nicht; bei solcher Tarifordnung falsches `true`. Fix: dritter Parameter mit Satz.
8. `TaxiOOe` „Geltungsbeginn“: „§ 8 Abs 2 (Euro 6) … § 16 Abs 3 (Taxilenkerausweis)“. Es ist § 32 Abs 2 (§ 8 ab 1. 1. 2022) und § 32 Abs 3 (§ 16 ab 1. 1. 2026).
9. `TaxiOOe.aufStandplatzAbstellenErlaubt`: § 21 Abs 2 sagt nur, dass mehr als 15 Minuten Abwesenheit „außer Fahrdienst“ macht. `true` bei ≤ 15 Minuten behauptet eine Erlaubnis (auch für ein sonst außer Dienst gestelltes Fahrzeug), gegen den eigenen Docstring von `ausserFahrdienst`. Fix: `Option Bool`, `none` bei ≤ 15; `ausser_fahrdienst_grenze` anpassen.
10. `Fragen.frage_tir_euro6`: „Ein neu zugelassenes Fahrzeug ohne Euro 6 darf dagegen nicht eingesetzt werden“ übergeht § 3 Abs 5 (Befreiung durch die Bezirksverwaltungsbehörde, `euro6Verwendbar false false true = true`); beim „Ja“ fehlt „durch den bisherigen Zulassungsbesitzer“ (§ 3 Abs 4).

## Klasse 2: Wortlaut falsch gelesen
11. `TaxiSbg.ausschliessbarSbg`: „ausgenommen Assistenzhunde“ steht am Ende von Z 2; ein verschmutzter Assistenzhund ergibt `true`. Fix: Ausnahme auf ganz Z 2 beziehen oder offen.
12. `TaxiTirol.haltenTirol`: § 17 Abs 2 verlangt eine Kennzeichnung, die die Umgehung „offensichtlich“ bezweckt; Parameter `umgehungszweck` lässt das Wort weg.
13. `TaxiSbg.aufnahmeAusserhalbStandortZulaessig`: § 26 Abs 2 „nur … wenn“ ist notwendig, nicht hinreichend; die Identität liefert `true` = zulässig. Fix: `if auftrag then none else some false`.
14. `aufStandplatzZulaessig`, `abstellenAufStandplatzSbg`, `parkenAufStandplatzTirol`, `bereithaltenZulaessig`: `true` heißt „zulässig“, geprüft ist nur ein Verbot (Tirol § 15 Abs 1: öffentlicher Ort, Standortgemeinde, zugelassene Fahrzeuge fehlen). Fix: `none` statt `true` oder `…nichtVerboten`.

## Klasse 3: ergebnisändernde Bedingung nicht modelliert
15. `befoerderungspflichtTirol`: § 10 Abs 1 „Innerhalb des Landes Tirol besteht die Verpflichtung“: Fahrt aus Tirol hinaus gibt fälschlich `true`. Fix: Eingabe `zielInTirol` (schwerster Fund dieser Klasse).
16. `auffahrenNOe/Sbg/Tirol` liefern `some false` trotz „besondere straßenpolizeiliche Anordnungen“ (NÖ § 15 Abs 1, Sbg § 34 Abs 1, Tirol § 14 Abs 1); Sbg § 34 Abs 3 (Flughäfen, Bahnhöfe, Privatflächen) fehlt. OÖ § 20 Abs 1 ist weder modelliert noch unter „Nicht modelliert“.
17. `preisbildungTirol`: § 7 Abs 1 „Sofern im § 14 Abs. 1a, 1b und 1c … nichts anderes bestimmt ist“: Fahrten dieser Art ergeben trotzdem `.verordneterTarif`.
18. `parkenGestattetAbs1`: § 21 Abs 1 gilt für „im Fahrdienst befindliche“ Fahrzeuge; ohne diese Eingabe `some true` auch außer Fahrdienst.
19. `ersatzfahrzeugZulaessig`, `ersatzTirol`: „nur unter Einhaltung“ der folgenden Absätze (OÖ § 27 Abs 2 bis 4, Tirol § 4 Abs 2) nicht geprüft, Ergebnis heißt dennoch zulässig; OÖ erfasst nur fremd zugelassene Fahrzeuge. Fix: Eingabe oder Name/Docstring einschränken.
20. `dachschildNOe`: § 11 Abs 3 (auf ausdrückliches Verlangen „ist das Schild abzunehmen“) und Abs 2 fehlen, auch in „Nicht modelliert“. `dachschildTirol`: § 5 Abs 2 (AST-Kennzeichnung) nicht als Ausnahme. OÖ § 1 Abs 2 (Repräsentationsfahrten ausgenommen) und Sbg § 26 Abs 1 (nur Standortgemeinde; `auffahrenSbg`) fehlen ohne Hinweis.

## Klasse 4: nur Text und Tests
21. `TaxiSbg` „Nicht modelliert“ nennt „Wechselgeld … nach § 32“, `wechselgeldSbg` modelliert es; § 32 fehlt in Titel, Dokumentnummern, Zitaten und Modultabelle, ebenso § 13 in der OÖ-Modultabelle. Tirol nennt § 5 Abs 4 „nicht modelliert“, `dachschildTirol` bildet ihn ab. NÖ: „§ 2 Abs 1 Satz 1 und § 2 Abs 2 im Einzelnen über die Verschiebbarkeit“ ist unverständlich; „Geltungsbeginn“ lässt § 1 aus. OÖ „Nicht modelliert“ lässt § 15 Abs 3 bis 5, § 21 Abs 3 und § 27 Abs 2 bis 4 aus.
22. Sbg § 27 verweist auf „§§ 7, 8 Abs. 1 und 2“, § 8 hat keine Absätze (nur Z 1 bis 3): im Modul nennen und als mutmaßlichen Textfehler prüfen (`site/fehler/`).
23. Grenzsätze einseitig: Schildmaße je Land nur Breite oder nur Höhe; `masse_grenze` ohne Höhe 1299, Kofferraum, Sitze; `auffahren_*` ohne Fall „auf dem Standplatz“, Tirol ohne Tarif mit/ohne Fahrpreisanzeiger.
24. Docstring `fahrpreisanzeigerSbg` („schweigt die Vorschrift nicht …“) und OÖ Lesart 4 („Halten“ statt Parken/Aufstellen) sind verworren; Sbg-Befund sagt „Tarifgebiet“, § 24 knüpft an die Standortgemeinde; `frage_noe_halten` „Ort ohne Standplatz außerhalb einer Taxistandplatzfläche“.

Zählung: Klasse 1: 10, Klasse 2: 4, Klasse 3: 6, Klasse 4: 4.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Kofferraum und Sitze (NÖ, Sbg) | behoben: die Sitzbedingung gilt nur für den erweiterbaren Kofferraum (Lesart im Docstring, Tests beidseitig) |
| 2 Tiere (Sbg § 8) | Lesart im Docstring festgehalten: jedes Tier ist ausschließbar, Assistenzhund nicht; Frage angepasst |
| 3 Wechselgeld (OÖ, NÖ, Sbg, Tirol) | behoben: außerhalb des Bereichs `none`, kein `false` mehr |
| 4 OÖ Ersatzfahrzeug, Tag 29 | nicht geändert: die Zählweise ist als Lesart im Docstring und im Befund genannt; offen in PR.md |
| 5 NÖ Schiebetür, vier Drehtüren | behoben: schmale Schiebetür ändert die Vier-Türen-Zahl nicht |
| 6 Sbg § 15 Abs 4 „als Eingabe“ | behoben: Kopf sagt jetzt „nicht modelliert“ |
| 7 NÖ § 12 Abs 4 Tarifordnung | Docstring präzisiert: `ausschliesslichAusgenommen` fasst beide Fälle zusammen |
| 8 OÖ Geltungsbeginn § 8/§ 16 | behoben: § 32 Abs 2 und Abs 3 |
| 9 OÖ Abstellen ≤ 15 Min. | behoben: `aufStandplatzAbstellenVerboten` liefert `none`, nicht `true` |
| 10 Tirol euro6 Frage | Antwort nennt den Zulassungsbesitzer; Abs 5 als nicht geprüft |
| 11 bis 14 (Klasse 2) | offen; in PR.md unter offenen Punkten (Assistenzhund-Ausnahme, „offensichtlich“, „nur wenn“, „zulässig“) |
| 15 bis 20 (Klasse 3) | offen; in PR.md (Tirol § 10 „innerhalb des Landes“, Polizeianordnung, § 7 Ausnahmen, „im Fahrdienst“, Ersatz-Bedingungen, Dachschild-Ausnahmen) |
| 21 bis 24 (Klasse 4) | Tabelle und Befunde teilweise korrigiert; Rest in PR.md |
| Sbg § 27 „§ 8 Abs 1 und 2“ | möglicher Textfehler im RIS-Text (§ 8 hat keine Absätze); nicht als Fehlerseite angelegt, in PR.md genannt |
| Nicht geprüft | VwGH 2010/02/0252 und LVwG-2021/25/0314-3 (lokal nicht gespeichert); § 902 Abs 2 ABGB aus dem Fund 4 nicht übernommen |
