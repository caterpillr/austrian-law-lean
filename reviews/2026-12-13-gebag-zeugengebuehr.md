# Semantische Prüfung: GebAG (Zeugen und Frist)

Geprüfte Dateien:
* `AustrianLawLean/GebAG/Zeuge.lean`
* `AustrianLawLean/GebAG/Frist.lean`
* `AustrianLawLean/Fragen/Zeugengebuehr.lean`
* `AustrianLawLean/Faelle/Zeugenladung.lean`

Prüfgrundlage: `SKILL.md` (Achse 1: Rechtstext & Judikatur ↔ Lean-Modell; Achse 2: Prosa ↔ Lean-Satz) sowie die 16 Gesetz- und Verordnungstexte in `sources/` (`NOR*.txt`).

> **Hinweis zu Schwerpunkt (2) (Judikatur-Wortlaut):** In `sources/` liegen ausschließlich die 16 Normtexte (`NOR*.txt`), keine RIS-Judikaturtexte zu VwGH Ra 2019/16/0081, Ro 2024/16/0023, 2007/17/0124 und 2010/17/0097. Die wörtliche Übereinstimmung dieser Rechtssätze mit dem RIS konnte daher ohne Netzzugang nicht extern gegengeprüft werden; geprüft wurden die interne Stimmigkeit, die Zuordnung zum Gesetzestext und die Abbildung im Lean-Modell.

## Gesamtbild nach Schwerpunkten

1. **Zitate, Beträge und beidseitige Grenzen:** Alle wörtlichen Normzitate und sämtliche 6 Grundbeträge sowie die geltenden Werte ab 1. 7. 2007 und ab 1. 1. 2024 stimmen mit den `NOR*.txt`-Quellen überein. Die Übergänge in `stufe_grenzen`, `pauschale_grenze`, `verpflegung_grenzen`, `nachtzeit_grenzen`, `nachtigung_grenzen`, `kilometergeld_grenzen`, `frist_grenze_werktag`, `beispiel_weihnachten`, `beispiel_ausland` und `beispiel_karfreitag` sind beidseitig abgesichert. Es fehlt jedoch ein Rechenbeispiel für `fahrpreis` (§ 7 Abs 3) sowie die NOR-Fundstelle/das Zitat für BGBl. II Nr. 134/2007 § 2.
2. **Rechtssätze:** In `GebAG/Zeuge.lean` enthält die Einordnung von VwGH Ra 2019/16/0081 einen Selbstwiderspruch zum Lean-Modell (Klasse 2); bei VwGH 2007/17/0124 passt „Einkommen“ nicht zur zitierten lit. a (Klasse 4). Die Darstellung von VwGH Ro 2024/16/0023 in `GebAG/Frist.lean` (inkl. Übertragung von § 26 VwGVG auf den Zeugen) und VwGH 2010/17/0097 ist in sich stimmig.
3. **Als Lesart markierte Stellen:** Kilometergeld ab dem zweiten Kilometer (`((meter + 999) / 1000 - 1) * betrag s .kilometer`, bei `meter = 0` sicher auf `0` geklemmt), strenge Vergleiche in § 14 Abs 2, Nachtzeit 22:00 bis 6:00 Uhr inkl. beider Grenzen (`Uhrzeit.zwischen`), Fristende nach `Regel.art5` (samt `## Spannungen` und Abgrenzung zu `Regel.avg33` am 24. 12. in `ende_regeln_unterscheiden`) sowie Stufenwahl nach Tätigkeitsbeginn (`stufeAm`) sind konsistent umgesetzt und transparent als Lesart ausgewiesen.
4. **Sätze ↔ Docstrings/Befunde:** Alle Ungleichungs- und Monotonierichtungen (`betrag_wachsend`, `begonneneStunden_spec`, `pauschale_monoton`, `verpflegung_mono_ende`, `nachtigung_zwischen`, `kilometergeld_mono`, `fahrtkosten_spanne`, `rechtzeitig_bis_rechnerisch`, `rechtzeitig_nach_spaetestem`, `ende_fall16_nie_frueher`) stimmen. Widersprüche und Auslassungen finden sich im Befund zu `beispiel_weihnachten` (Klasse 2), im Befund zu `nachtigung_zwischen` (Klasse 3) und in kleineren Angaben (Klasse 4).
5. **Rundungsrechnung (`aufgewertet`):** `(b * (100 + p) + 500) / 1000 * 10` bildet die kaufmännische Rundung auf volle 10 Cent (§ 20 Abs 3 GebAG, halbe Zehner aufwärts) nach Zuschlag um `p` vH exakt ab; alle sechs Posten in beiden Stufen (17 vH und 45 vH) treffen exakt die RIS-Anmerkungen (`aufwertung_stimmt`).
6. **Ehrliche Ergebnistypen:** `Option Stufe` (`none` vor 1. 1. 2002), `Wertung` mit Voreinstellung `.offen` (`anspruch`, `rechtzeitig`), `Zeitentschaedigung` mit benannten Ausschlussgründen (`KeineZeit`), `Ende` mit `.offen` für Karfreitag und die Spanne `Nat × Nat` in `fahrtkosten` (mit `z1 := .offen`) geben keine unmodellierten oder offenen Fälle als `true`/`ja` aus.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Falsche Datumsangabe im Befund zu `beispiel_weihnachten`
* **Datei / Stelle:** `AustrianLawLean/GebAG/Frist.lean`, `## Befunde`, Zeile 55 (`beispiel_weihnachten`, Zeilen 153–158).
* **Behauptung im Befund:** „Wer am **Freitag vor Weihnachten 2026** vernommen wird, hat bis Montag, 28. 12. 2026 (`beispiel_weihnachten`): Der 14. Tag (Freitag, 25. 12.) ist Feiertag; nach `Regel.art5` rückt das Ende auf den Montag.“
* **Tatsächliche Aussage / Gegenbeispiel:** Der 25. 12. 2026 ist ein Freitag; der „Freitag vor Weihnachten 2026“ ist daher **Freitag, der 18. 12. 2026**, dessen 14. Tag der 1. 1. 2027 (Neujahr) ist und dessen Fristende erst am Montag, 4. 1. 2027 liegt (`ende kal (tagNr 2026 12 18) false = .am (tagNr 2027 1 4)`). Das Theorem `beispiel_weihnachten` rechnet tatsächlich mit **Freitag, 11. 12. 2026** (zwei Wochen vor Weihnachten).

### 2.2 Selbstwiderspruch zur Reichweite von `Zeitwahl` (VwGH Ra 2019/16/0081)
* **Datei / Stelle:** `AustrianLawLean/GebAG/Zeuge.lean`, `## Rechtsprechung`, Zeilen 85–87 (`Zeitwahl`, `ZeitLage`, `zeit`, Zeilen 311–360).
* **Behauptung in der Prosa:** „Das Modell (`Zeitwahl`) übernimmt das **Wahlrecht nur für den selbständig Erwerbstätigen**; für den Unselbständigen (Z 2 lit a) steht der Satz nicht im Rechtssatz, das Modell lässt die Wahl dort auch zu (**Analogie**, Lesart).“
* **Tatsächliche Aussage im Lean-Code:** Der erste Halbsatz widerspricht dem Modell und dem zweiten Halbsatz desselben Satzes. `ZeitLage` hat kein Feld zur Unterscheidung zwischen selbständig und unselbständig Erwerbstätigen; `zeit` erlaubt `Zeitwahl.pauschale` und `Zeitwahl.konkret` ausnahmslos für alle Zeugen. (Gemeint war ersichtlich, dass der *Rechtssatz* das Wahlrecht nur für den selbständig Erwerbstätigen ausspricht.)

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Fehlende Zusatzhypothesen im Befund zu `nachtigung_zwischen`
* **Datei / Stelle:** `AustrianLawLean/GebAG/Zeuge.lean`, `## Befunde`, Zeilen 104–105 (`nachtigung_zwischen`, Zeilen 447–452).
* **Behauptung im Befund:** „**Nächtigung nie unter dem Pauschbetrag und nie über dem Dreifachen (`nachtigung_zwischen`):** Wird die Nachtunterkunft bescheinigt teurer, steigt der Ersatz bis zum Dreifachen des Pauschbetrags und nicht darüber (`nachtigung_grenzen`).“
* **Tatsächliche Aussage / Gegenbeispiel:** `nachtigung_zwischen` beweist `betrag s .nacht ≤ nachtigung s true false k ∧ …` nur für die fixierten Voraussetzungen `unvermeidlich = true` und `schlafwagenAnspruch = false`. Ist die Nächtigung nicht unvermeidlich oder besteht ein Schlafwagen-/Kabinenanspruch, liegt der Ersatz bei `0 < betrag s .nacht` (`nachtigung .ab2024 true true (some 5400) = 0`, `nachtigung .ab2024 false false none = 0`). Der Docstring direkt über `nachtigung_zwischen` (Zeile 445) nennt beide Voraussetzungen korrekt, der Befund-Eintrag lässt sie aus.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Falsche Anzahl der Posten im Befund zu `aufwertung_stimmt`
* **Datei / Stelle:** `AustrianLawLean/GebAG/Zeuge.lean`, `## Befunde`, Zeile 99 (`Posten`, Zeilen 135–148; `aufwertung_stimmt`, Zeilen 200–202).
* **Befund:** „Der Satz prüft den Rechenweg an den **sieben** Beträgen“.
* **Tatsächliche Lage:** `Posten` hat **sechs** Konstruktoren (`.kilometer`, `.fruehstueck`, `.mittag`, `.abend`, `.nacht`, `.zeit`; darunter fünf verschiedene Zahlenwerte, da Mittag- und Abendessen gleich hoch sind).

### 4.2 Fehlende Fundstelle und fehlendes Zitat für BGBl. II Nr. 134/2007 § 2
* **Datei / Stelle:** `AustrianLawLean/GebAG/Zeuge.lean`, Dateikopf Zeile 11 und Docstring von `stufeAm`, Zeilen 184–185.
* **Befund:** `stufeAm` beruft sich für die Stichtagsregelung ab 1. 7. 2007 ausdrücklich auf „Verordnung BGBl. II Nr. 134/2007 **§ 2**“ („Anwendung auf Tätigkeiten, die nach dem Inkrafttreten begonnen worden sind“). Im Dateikopf (Zeile 11) ist für BGBl. II Nr. 134/2007 aber nur **§ 1** (`NOR40260857`) mit NOR-Nummer und Wortlaut belegt; § 2 fehlt in Kopf, Zitaten und `sources/`.

### 4.3 Fehlendes Rechenbeispiel für `fahrpreis` (§ 7 Abs 3)
* **Datei / Stelle:** `AustrianLawLean/GebAG/Zeuge.lean`, Zeilen 496–498 (`fahrpreis`).
* **Befund:** `fahrpreis` ist definiert, wird aber in keinem Satz und keinem Beispiel in den vier Dateien geprüft.
* **Vorschlag:**
  ```lean
  theorem fahrpreis_beispiele :
      fahrpreis 1200 600 true false = 0 ∧
      fahrpreis 1200 600 true true = 0 ∧
      fahrpreis 1200 600 false true = 600 ∧
      fahrpreis 1200 600 false false = 1200 := by decide
  ```

### 4.4 Unstimmige Normzuordnung bei VwGH 2007/17/0124 und Suchabfrage in `## Rechtsprechung`
* **Datei / Stelle:** `AustrianLawLean/GebAG/Zeuge.lean`, `## Rechtsprechung`, Zeile 80 und Zeilen 88–89.
* **Befund:** Zeilen 88–89 zitieren „Nur das tatsächlich entgangene, nicht ein nach Durchschnittssätzen zu berechnendes **Einkommen** ist zu ersetzen“ mit dem Zusatz „(zu § 18 Abs 1 Z 2 **lit a**)“. Nach § 18 Abs 1 Z 2 GebAG (`NOR40021645`) regelt **lit. a** den „tatsächlich entgangene[n] **Verdienst**“ des unselbständig Erwerbstätigen, während „das tatsächlich entgangene **Einkommen**“ des selbständig Erwerbstätigen in **lit. b** steht. Zudem nennt Zeile 80 als Suchabfrage `"GebAG 1975 §19" und folgende`, obwohl sämtliche drei darunter aufgeführten VwGH-Rechtssätze § 18 betreffen.

### 4.5 Ungenaue Docstrings bei `AnderesMittel.z3` und `verpflegung_grenzen`
* **Datei / Stelle:** `AustrianLawLean/GebAG/Zeuge.lean`, Zeile 506 (`AnderesMittel.z3`) und Zeile 402 (`verpflegung_grenzen`).
* **Befund:**
  * `AnderesMittel.z3` ergänzt „(vom Gericht bestätigt)“; § 9 Abs 1 Z 3 GebAG (`NOR12030095`) enthält im Gegensatz zu §§ 2 Abs 2, 3 Abs 2, 4 Abs 1 und 2 kein gerichtliches Bestätigungserfordernis im Normtext.
  * `verpflegung_grenzen` nennt im Docstring „(Stufe 2024)“, obwohl der Satz ausschließlich die stufenunabhängigen `Bool`-Prädikate `fruehstueckGebuehrt`, `mittagGebuehrt` und `abendGebuehrt` testet.

### 4.6 Terminologie „Privatklägerin“ statt „Privatanklägerin“
* **Datei / Stelle:** `AustrianLawLean/Faelle/Zeugenladung.lean`, Zeilen 18, 28, 82, 83 (`variante_privatklaegerin`).
* **Befund:** Die Datei spricht durchgehend von „Privatklägerin“ (Terminologie der deutschen StPO). Der österreichische Gesetzestext (§ 2 Abs 3 Z 2 GebAG, `NOR40095131`) und `GebAG/Zeuge.lean` verwenden „Privatankläger“ („Privatanklägerin“).

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 1, Klasse 4: 6

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 Datum im Befund `beispiel_weihnachten` | Befund nennt jetzt Freitag, 11. 12. 2026 (zwei Wochen vor Weihnachten), wie der Satz rechnet. |
| 2.2 Reichweite `Zeitwahl` | Prosa gestellt: Der Rechtssatz nennt das Wahlrecht nur für den Selbständigen; das Modell lässt die Wahl für jeden zu (Analogie, Lesart). |
| 3.1 Befund `nachtigung_zwischen` | Voraussetzungen (unvermeidlich, kein Schlafwagenanspruch) im Befund ergänzt. |
| 4.1 Zahl der Posten | „sechs Posten (fünf verschiedene Beträge)“. |
| 4.2 VO 134/2007 § 2 | Wortlaut und `NOR40260858` im Dateikopf ergänzt, Eintrag in der Übergabe. |
| 4.3 `fahrpreis` | `fahrpreis_beispiele` ergänzt (vier Ausgänge). |
| 4.4 Normenfeld VwGH 2007/17/0124, Suchabfrage | Hinweis auf Normenfeld lit a gegenüber Wortlaut „Einkommen“ (lit b) und genaue Abfrage ergänzt. |
| 4.5 Docstrings z3, `verpflegung_grenzen` | „vom Gericht bestätigt“ entfernt (Wortlaut verlangt es nicht), „unabhängig von der Stufe“. |
| 4.6 Privatanklägerin | Begriff im Fall angeglichen. |

Hinweis: Das Gemini-Review konnte die Rechtssätze des VwGH nicht gegen das RIS prüfen (nur Normtexte lagen vor); sie wurden vom Autor im RIS gelesen (Abfrage am 13. 12. 2026).
