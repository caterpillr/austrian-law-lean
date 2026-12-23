# Review: Landes-Veranstaltungsgesetze Tirol, Vorarlberg, Salzburg (23. 12. 2026)

Hinweis der Maintainer: Stand vor der Schlussprüfung; Code und Verweise auf Arbeitsdateien können überholt sein (siehe `2026-12-23-pr1309-maintainer.md`).

Geprüft: `TirVAG/Anmeldung.lean`, `VbgVAG/Bewilligung.lean`, `SbgVAG/Anmeldung.lean`, `Fragen/LandesVeranstaltungenRest.lean` gegen die
gespeicherten RIS-Seiten (ohne neue Abfragen; Beweise nicht neu gebaut). Die sieben Fragen wurden vorab ohne Code beantwortet.

**Urteil:** Kein Fund der Klasse 1. Die sieben Antworten, die Schwellen, Beträge, Fassungstage und der Tag davor stimmen mit dem Text
überein. Ein Fund der Klasse 2, sonst Text und Eingabebeschreibungen. Nach den Korrekturen bereit für die Schlussprüfung.

## Klasse 2

1. `TirVAG/Anmeldung.lean`, `fristTage`/`rechtzeitig`: Bei Straßenmusik mit mehr als 1.000 gleichzeitig erwarteten Personen ist die
   Antwort für jeden Eingangstag `offen`, auch wenn beide Lesarten (eine Woche, sechs Wochen) gleich ausgehen. Beginn 15. 6. 2027:
   Eingang am 1. 1. 2027 ist nach beiden rechtzeitig (`ja`), Eingang am 14. 6. 2027 nach keiner (`nein`). Richtig wäre: beide Enden
   rechnen, `offen` nur dazwischen (AGENTS.md, „Feststehend schlägt offen“). Annahme 2 und `strassenmusik_eine_woche` entsprechend
   anpassen (der 8. 6. bleibt `offen`).

## Klasse 3

2. `TirVAG/Anmeldung.lean`, `Tatbestand.sonstige`: Docstring „sonstige Zuwiderhandlung“ ohne den Vorbehalt des § 32 Abs 3 lit a
   („außer in den Fällen nach Abs. 1 oder 2“). Wer für ein Geschicklichkeitsspiel entgegen § 19 Abs 1 lit d oder eine nicht befolgte
   Anordnung `sonstige` wählt, erhält 5.000 € statt 15.000 €. Vorbehalt in Docstring und Kopfzitat aufnehmen; besser ein
   Konstruktor für die übrigen Fälle des Abs 2 (lit b bis e, 15.000 €).

## Klasse 4

3. `TirVAG/Anmeldung.lean`, „Nicht modelliert“: „§§ 5, 6a, 6b (Bewilligung von Spielautomaten, …)“ ist falsch. § 5 regelt die
   persönlichen Voraussetzungen der anmeldenden Person (Volljährigkeit, Verlässlichkeit), keine Bewilligung von Spielautomaten.
4. `SbgVAG/Anmeldung.lean`, Kopf (§ 13 Abs 2 lit b), `Ort.staette`: lit b erfasst auch Veranstaltungsstätten nach § 17 Abs 2
   lit b (sonstige Betriebsstätten und Anstalten des öffentlichen Rechts, ohne Genehmigung). Kopf und Docstring nennen nur die
   genehmigten; wer eine solche Betriebsstätte hat, findet keinen passenden Ort.
5. `TirVAG/Anmeldung.lean` und `VbgVAG/Bewilligung.lean`, „Geltungsbeginn“: „Jede Funktion nimmt einen Tag und gibt davor
   `none` bzw. `offen`“ stimmt nicht. `fristTage` nimmt keinen Tag; `ersetztDurchFremde false … beginn` gibt auch für 2017 `nein`.
6. `Fragen/LandesVeranstaltungenRest.lean`, `frage_vorarlberg_schaustellung`: „Ausgenommen wäre das Geschäft nur unter den
   Voraussetzungen des § 5 Abs 2“ ist zu weit: § 15 Abs 1 und 5 (frühere Berechtigungen) und § 1 Abs 3 (Bundessache) nehmen
   ebenfalls aus. „nur“ streichen oder ergänzen.
7. `TirVAG/Anmeldung.lean`, „Befunde“: „keine Ausnahme von der Anmeldung“ gilt für § 4 Abs 2; § 1 Abs 2 nimmt Veranstaltungen
   ganz aus dem Gesetz. „keine Ausnahme nach § 4 Abs 2“.

## Ohne Fund

* Zitate „…“ in den drei Köpfen gegen die gespeicherten Texte (Skript; § 6 Abs 2 TVG von Hand): wortgleich.
* Geltungsbeginn (1. 5. 2026; 24. 5. 2025, 6. 5. 2023; 1. 1. 2018, 1. 7. 2022), Übergangssätze, Trefferzahlen 5/54/3, die beiden
  gelesenen Entscheidungen, Karfreitag 2027, Sonntagsfälle (Konvention).
* Stichprobe „nicht modelliert“: § 7 TVG (Untersagung), § 3 Vbg (Anordnungen, Untersagung), § 13 Abs 3 S.VAG (Verordnung der
  Gemeinde, eine weitere Ausnahme neben dem als „Abs 2“ bezeichneten Ergebnis): keine ändert ein modelliertes Ergebnis.

## Erledigung

Zweite Prüfung nur der Lean-Aussagen und diese Prüfung zusammen; Funde beider.

| Fund | Erledigung |
|---|---|
| TirVAG: Straßenmusik über 1.000 Personen immer `offen` | behoben: beide Fristen werden gerechnet (`rechtzeitigNach`), `offen` nur bei verschiedenem Ergebnis. |
| SbgVAG `ausgenommen`: Ende nach Mitternacht | behoben: Ende zählt ab 0:00 des Beginntags; Ende vor dem Beginn gibt `none`. |
| TirVAG `Tatbestand.sonstige` | behoben: eigener Fall für § 32 Abs 2 lit b bis e (15.000 €), Vorbehalt des Abs 3 im Doc-Kommentar. |
| SbgVAG § 13 Abs 2 lit b, Stätten nach § 17 Abs 2 lit b | behoben (Kopfzitat, `Ort`). |
| `istGrossveranstaltung` ohne Voraussetzung „anmeldepflichtig“; `ausgenommen` und Abs 3 | behoben (Doc-Kommentare, Frage). |
| Vbg `ersetztDurchFremde` vor 2018 `nein` | behoben: `offen`. |
| Definitionsentfaltende Sätze als Befunde | als ausgewiesen gekennzeichnet, aus Befunden und Modultabelle genommen. |
| „nur wenn“ nur an Beispielen (Vbg) | behoben: `ersetzt_nur_mit_allem`. |
| Texte (§ 5 TVG, „jede Funktion“, Vorarlberg-Frage, Befund 1.001) | behoben. |

Offen: Die meisten Treffer der Rechtsprechungssuchen sind nicht gelesen.

## Schlussprüfung

Eine dritte Prüfung las die Paragraphen noch einmal gegen jede Bedingung im Code. Zahlen, Grenzen, Zitate und Fassungstage stimmen.

| Fund | Erledigung |
|---|---|
| Unbestimmte Begriffe (Beeinträchtigung, erhebliche Gefährdung, geringe Beträge, Zufall, typische Warenausspielung, keine Gefährdung, außergewöhnliche Umstände) waren `Bool` | behoben: `Wertung`, mit eigenem Ausgang `offen` und Beispielen (`ausnahme_wertungen` und die Grenzsätze). |
| S.VAG § 14 Abs 1: Bei Veranstaltungen Anfang Mai 2026 liegt der siebente Werktag vor dem Inkrafttreten; die Funktion fragte nur nach einem unbestimmten Stichtag | behoben: Parameter `siebenterWerktag`, davor `none`. |
| Kopf TirVAG (§ 32 Abs 2 und 3) und Befundtext zu Vorarlberg ungenau | behoben. |
