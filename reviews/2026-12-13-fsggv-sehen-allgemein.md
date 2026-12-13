# Semantische Prüfung: `AustrianLawLean/FSGGV/SehenAllgemein.lean`

Prüfungsgegenstand: das neue Modul `AustrianLawLean/FSGGV/SehenAllgemein.lean` samt den zugehörigen Einträgen in `AustrianLawLean.lean`, `site/befunde.md`, `site/module.md` und `stand.json` gegen die RIS-Texte zu § 7 FSG-GV (`NOR40216795`) und § 8 FSG-GV (`NOR40131378`).

## Kurzüberblick zu den fünf Prüfpunkten

1. **Docstrings & Befunde vs. bewiesene Sätze:** Alle Ungleichungen und Implikationsrichtungen (`visus_monoton`, `gesichtsfeld_monoton`, `gesichtsfeld_gruppe2_genuegt_gruppe1`, `einaeugigTeil_gruppe2_hoechstens_gruppe1`, `einaeugigkeit_frueheste_tage`, `le_gdw_toTag`, `wartefrist_abgelaufen_gdw`, `wartefrist_jedenfalls`, `wartefrist_nie_vor`, `wartefrist_mono`) zeigen in die richtige Richtung (keine Klasse-1-Funde). Einzelne Befunde und Docstrings greifen jedoch etwas weiter als der bewiesene Satz oder verweisen auf falsche Satznummern (s. Klasse 2 bis 4).
2. **Grenzen 182 bis 185 Tage und Lesart-Markierung:** Rechnerisch korrekt. Sechs aufeinanderfolgende Kalendermonate dauern bei Monatsend-Klemmung (`Datum.plusMonate`) zwischen 181 Tagen (z. B. 1. 1. → 1. 7. im Nicht-Schaltjahr oder 31. 8. 2026 → 28. 2. 2027) und 184 Tagen (z. B. 1. 3. 2027 → 1. 9. 2027); mit dem Folgetag (`Datum.folgetag`) ergeben sich exakt 182 bis 185 Tage. Damit sind `wartefrist_jedenfalls` (ab 185 Tagen) und `wartefrist_nie_vor` (bis höchstens 181 Tage) scharf. Die **Lesart** (Monatsfrist nach § 32 AVG / § 903 ABGB) ist im Dateikopf (`## Befunde`, Z. 24), im Docstring von `einaeugigkeit_frueheste_tage` (Z. 151) sowie in `site/befunde.md` (Z. 331) klar als Lesart markiert.
3. **Gesetzeszitate im Dateikopf (Z. 9–12):** Alle drei wörtlichen Zitate im Kopf (§ 7 Abs 2 Z 1, § 8 Abs 3 Satz 6, § 8 Abs 4 Satz 6 FSG-GV) stimmen wörtlich mit den RIS-Texten `NOR40216795` und `NOR40131378` überein. In zwei Docstrings im Modulrumpf sind jedoch die Satznummern von § 8 Abs 3 bzw. § 8 Abs 4 falsch gezählt (Klasse 2).
4. **Sätze zu Gruppe 2 / Gruppe 1 gegen den Gesetzeswortlaut:**
   * `gesichtsfeld_gruppe2_genuegt_gruppe1` ist mit § 7 Abs 2 Z 2 lit. a und b FSG-GV vereinbar: Gruppe 2 verlangt 160°/70°/30° und keinen Ausfall im zentralen Bereich von 30° Radius, Gruppe 1 verlangt 120°/50°/20° und keinen Ausfall im zentralen Bereich von 20° Radius. Da der 20°-Kreis im 30°-Kreis enthalten ist, impliziert ein für Gruppe 2 genügendes Gesichtsfeld auch nach dem Gesetzeswortlaut ein für Gruppe 1 genügendes Gesichtsfeld (auch wenn `Sehen.Gesichtsfeld` beide Radien in ein einzelnes `Bool`-Feld `zentralerAusfall` zusammenzieht).
   * `einaeugigTeil_gruppe2_hoechstens_gruppe1` ist mit § 8 Abs 4 Satz 1 und 2 FSG-GV vereinbar, da Satz 2 für Gruppe 2 zusätzlich verlangt, dass der Visus nach § 7 Abs 2 Z 1 lit. b auf beiden Augen erreicht wird. Der Docstring zitiert jedoch fälschlich „Satz 2 und 4“ (Klasse 2), und der Befund formuliert weiter als der Satz (Klasse 3).
5. **Beispiele zu den allgemeinen Sätzen:** Nicht erfüllt. Von 17 allgemeinen Sätzen (ohne die zwei Hilfssätze `le_gdw_toTag` und `folgetag_gueltig`) haben 8 Sätze kein eigenes `example` (Klasse 4).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

1. **Falsche Satznummer: `§ 8 Abs 3 Satz 5` statt `Satz 6`**
   * **Datei / Stelle:** `AustrianLawLean/FSGGV/SehenAllgemein.lean`, Z. 78 (`gesichtsfeldTeil_gruppe2`)
   * **Behauptung im Docstring:** `§ 8 Abs 3 Satz 5 (Gruppe 2 „in keinem Fall“): Für Gruppe 2 ist gesichtsfeldTeil nie unterBedingungen und nie offen, gleich welche Wertung zum Überlappen vorliegt.`
   * **Rechtstext (`NOR40131378`):** § 8 Abs 3 FSG-GV hat sechs Sätze. Satz 5 lautet: *„Weisen die Gesichtsfelder beider Augen überlappende Defekte auf, darf eine Lenkberechtigung weder erteilt noch belassen werden.“* Das Verbot für Gruppe 2 (*„Eine Lenkberechtigung der Gruppe 2 darf in keinem Fall einer Gesichtsfeldeinschränkung erteilt oder belassen werden.“*) ist **§ 8 Abs 3 Satz 6**.

2. **Falsche Satznummer: `§ 8 Abs 4 Satz 2 und 4` statt `Satz 1 und 2`**
   * **Datei / Stelle:** `AustrianLawLean/FSGGV/SehenAllgemein.lean`, Z. 139 (`einaeugigTeil_gruppe2_hoechstens_gruppe1`)
   * **Behauptung im Docstring:** `§ 8 Abs 4 Satz 2 und 4: Gruppe 2 ist nie besser gestellt als Gruppe 1: Ist der Teil für Gruppe 2 „unter Bedingungen“, ist er es für Gruppe 1 auch (bei gleichen Messwerten).`
   * **Rechtstext (`NOR40131378`):** § 8 Abs 4 Satz 4 lautet: *„Bei der Festsetzung des Zeitraumes ist auch auf die Ursache und den Zeitpunkt des Verlustes oder der Blindheit des einen Auges Bedacht zu nehmen.“* Er betrifft die Bemessung des Kontrolluntersuchungszeitraums aus Satz 3, nicht das Verhältnis zwischen Gruppe 1 und Gruppe 2. Maßgeblich für die Gegenüberstellung von Gruppe 1 und Gruppe 2 sind **§ 8 Abs 4 Satz 1 und 2**.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

3. **Befund behauptet „vorzeichenunabhängig“, bewiesen ist nur gleichzeitige Vorzeichenumkehr aller vier Werte**
   * **Datei / Stelle:** `AustrianLawLean/FSGGV/SehenAllgemein.lean`, Z. 19 (`## Befunde`) vs. Z. 100–108 (`glaeserInnerhalb_negieren`)
   * **Behauptung im Befund:** `Gläser: die Grenzen sind spiegelsymmetrisch (rechtes und linkes Auge vertauschbar, glaeserInnerhalb_tauschen) und vorzeichenunabhängig (glaeserInnerhalb_negieren)`
   * **Tatsächlicher Satz:** `glaeserInnerhalb ⟨-a, -b, -c, -d⟩ = glaeserInnerhalb ⟨a, b, c, d⟩` (im Docstring Z. 99 korrekt beschrieben als *„Alle Vorzeichen auf einmal umgekehrt“*).
   * **Warum / Gegenbeispiel:** Wegen der zulässigen Korrekturdifferenz zwischen beiden Augen (`|a - b| ≤ 2` Dioptrien, in Viertel-Dioptrien `≤ 8`) ist `glaeserInnerhalb` **nicht** für einzelne Vorzeichen unabhängig: `⟨8, 8, 0, 0⟩` (+2 D rechts, +2 D links; Differenz 0 D) ergibt `true`, während `⟨-8, 8, 0, 0⟩` (-2 D rechts, +2 D links; Differenz 4 D > 2 D) `false` ergibt.

4. **Befund behauptet allgemeine Ordnung „nie besser gestellt“, Satz beweist nur den Fall `.unterBedingungen`**
   * **Datei / Stelle:** `AustrianLawLean/FSGGV/SehenAllgemein.lean`, Z. 21 (`## Befunde`) vs. Z. 139–142 (`einaeugigTeil_gruppe2_hoechstens_gruppe1`)
   * **Behauptung im Befund:** `Gruppe 2 ist nie besser gestellt als Gruppe 1 (einaeugigTeil_gruppe2_hoechstens_gruppe1)`
   * **Tatsächlicher Satz:** `(e : Wertung) (r l : Nat) (w : Bool) (h : einaeugigTeil .zwei e r l w = .unterBedingungen) : einaeugigTeil .eins e r l w = .unterBedingungen`
   * **Warum:** Der Satz beweist ausschließlich die Implikation für `.unterBedingungen` (im Docstring Z. 139 hinter dem Doppelpunkt präzisiert, im Befund Z. 21 nicht). Eine vollständige Ordnungsbeziehung über alle Konstruktoren von `Teil` (insbesondere für `e = .nein` und `e = .offen` oder den Ausschluss von `.zwei = .offen` bei `.eins = .nichtErfuellt`) wird von `einaeugigTeil_gruppe2_hoechstens_gruppe1` nicht mitbewiesen.

---

### Klasse 4 — Kleinere Unschärfen

5. **Fehlende Beispiele (`example`) zu mehreren allgemeinen Sätzen**
   * **Datei / Stelle:** `AustrianLawLean/FSGGV/SehenAllgemein.lean`, Z. 68–253
   * **Befund:** Das Modul enthält 17 allgemeine Sätze (zuzüglich der zwei Hilfssätze `le_gdw_toTag` und `folgetag_gueltig`), aber nur 6 `example`-Deklarationen. Folgende allgemeine Sätze haben kein Beispiel:
     * `gesichtsfeldTeil_gruppe2` (Z. 79)
     * `gesichtsfeldTeil_erfuellt_gdw` (Z. 85)
     * `korrekturGruppe2_nein` (Z. 116)
     * `korrekturGruppe2_ja_gdw` (Z. 122)
     * `einaeugigTeil_ja_nicht_erfuellt` (Z. 130; das Beispiel Z. 145–147 prüft nur `w = true` im Kontext von `einaeugigTeil_gruppe2_hoechstens_gruppe1`)
     * `einaeugigTeil_wartefrist` (Z. 135; im gesamten Modul gibt es kein Beispiel mit `w = false`)
     * `wartefrist_abgelaufen_gdw` (Z. 215; nur indirekt über das Grenzbeispiel in Z. 249–253 berührt)
     * `wartefrist_mono` (Z. 242; kein Beispiel, das einen späteren Tag nach bereits abgelaufener Frist zeigt)
   * Zudem zeigt das Beispiel zu `gesichtsfeld_gruppe2_genuegt_gruppe1` (Z. 74–76) nur das Scheitern der Umkehrung (`120/50/20`), kein positives Anwendungsbeispiel des Satzes selbst (z. B. `160/70/30`).

6. **Docstrings der Wartefrist-Sätze nennen die Voraussetzung „gültige Daten ab 2000“ nicht**
   * **Datei / Stelle:** `AustrianLawLean/FSGGV/SehenAllgemein.lean`, Z. 151 (`einaeugigkeit_frueheste_tage`), Z. 214 (`wartefrist_abgelaufen_gdw`), Z. 225 (`wartefrist_jedenfalls`), Z. 231 (`wartefrist_nie_vor`), Z. 241 (`wartefrist_mono`)
   * **Befund:** Die Docstrings sprechen uneingeschränkt von „jedenfalls“, „nie“ und „an jedem späteren Tag“, obwohl alle fünf Sätze die expliziten Hypothesen `e.gueltig = true`, `2000 ≤ e.jahr` (und entsprechend für `h` bzw. `h'`) verlangen. Da diese Einschränkung in `## Befunde` (Z. 24), in `site/befunde.md` (Z. 331) und bei `le_gdw_toTag` (Z. 174) korrekt ausgewiesen ist, handelt es sich um eine kleinere Unschärfe in den Einzel-Docstrings.

7. **Verrutschtes „genau“ im Befund zu `korrekturGruppe2_ja_gdw`**
   * **Datei / Stelle:** `AustrianLawLean/FSGGV/SehenAllgemein.lean`, Z. 20 (`## Befunde`) vs. Z. 121–125 (`korrekturGruppe2_ja_gdw`)
   * **Behauptung im Befund:** `ohne Bedenken genügt genau eine der drei Alternativen (korrekturGruppe2_ja_gdw).`
   * **Tatsächlicher Satz:** `korrekturGruppe2 .ja gl f k = .ja ↔ (glaeserInnerhalb gl = true ∨ f = .ja ∨ k = .ja)`.
   * **Warum:** Der Satz beweist ein inklusives Oder (mindestens eine der drei Alternativen; auch wenn zwei oder drei zugleich erfüllt sind, ergibt `korrekturGruppe2` `.ja`). Die Formulierung „genügt genau eine“ liest sich dagegen wie ein exklusives Oder; der Docstring in Z. 121 („genau dann …, wenn eine der drei Alternativen erfüllt ist“) ist präziser.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Satz 5 statt 6) | Docstring von `gesichtsfeldTeil_gruppe2` auf „§ 8 Abs 3 Satz 6“ korrigiert (gegen den RIS-Text `NOR40131378` nachgezählt). |
| 2 (Satz 2 und 4) | Docstring von `einaeugigTeil_gruppe2_hoechstens_gruppe1` auf „§ 8 Abs 4 Satz 1 und 2“ korrigiert. |
| 3 (vorzeichenunabhängig) | Befund im Kopf: nur „alle vier Vorzeichen zugleich“, mit dem Gegenbeispiel der Augendifferenz. |
| 4 (nie besser gestellt) | Befund und Docstring sagen jetzt, dass nur die Richtung „unter Bedingungen“ bewiesen ist. |
| 5 (fehlende Beispiele) | Beispiele ergänzt zu `gesichtsfeldTeil_gruppe2`, `gesichtsfeldTeil_erfuellt_gdw`, `gesichtsfeld_gruppe2_genuegt_gruppe1` (positiv), `korrekturGruppe2_nein`, `korrekturGruppe2_ja_gdw`, `einaeugigTeil_ja_nicht_erfuellt`, `einaeugigTeil_wartefrist`; `wartefrist_abgelaufen_gdw` und `wartefrist_mono` werden vom Grenzbeispiel am Ende des Moduls (Tage 181/182, 184/185) angewandt. |
| 6 (Voraussetzung „ab 2000“) | Docstrings der Wartefrist-Sätze nennen „Gültige Daten ab 2000“. |
| 7 („genau eine“) | „mindestens eine“ in Kopf und Docstring. |
