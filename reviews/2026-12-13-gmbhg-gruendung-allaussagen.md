# Semantische Prüfung: `GmbHG/GruendungAllaussagen.lean` und `Fragen/GmbHGruendung.lean`

Geprüfte Dateien:
- `AustrianLawLean/GmbHG/GruendungAllaussagen.lean`
- `AustrianLawLean/Fragen/GmbHGruendung.lean`
- sowie die zugehörigen Einträge in `site/befunde.md` und `site/module.md`

Hinweis zur Quellenlage: Die vollständigen RIS-Texte (`NOR40098230`, `NOR40258368`, `NOR40258370`, `NOR40279911`) und die Ausgangsdatei `AustrianLawLean/GmbHG/Gruendung.lean` lagen im Review-Verzeichnis nicht vor; die Struktur der Definitionen (`maengel`, `einzahlungOk`, `einzahlungEinlageOk`, `einzahlungGesamtOk`, `barAnteilOk`, `stammeinlagenOk`) wurde direkt aus den Beweisschritten in `AustrianLawLean/GmbHG/GruendungAllaussagen.lean` verifiziert.

---

## Kurzbewertung der vier Prüfpunkte

1. **Übereinstimmung Prosa ↔ Theorem (Richtung der Ungleichungen, Rundung, 20 000-Euro-Schwelle, 142 Gesellschafter):**
   - **Richtung aller Ungleichungen:** Durchgehend korrekt. Alle zehn Sätze bzw. Konjunkte (`maengel_nil_iff`, `summe_stammeinlage_ge`, `tauglich_folgerungen`, `einzahlung_einlage_mono`, `einzahlung_einlage_antitone`, `einzahlung_einzeln_genau`, `einzahlung_einzeln_schwelle`, `einzahlung_ok_antitone`, `tauglich_antitone`, `frage_gesellschafter_hoechstzahl`) zeigen in die jeweils behauptete Richtung (keine Klasse-1-Funde).
   - **142 Gesellschafter:** Korrekt (`70 · 142 = 9 940 ≤ 10 000 < 10 010 = 70 · 143`), und `m * v.einlagen.length ≤ stammkapital v.einlagen` deckt die Obergrenze unter der genannten Annahme (§ 6 Abs 3 GmbHG) sauber ab.
   - **20 000-Euro-Schwelle und Rundung auf den Cent:** `einzahlung_einzeln_schwelle` trifft die Schwelle exakt (`B ≤ 2 000 000` vs. `2 000 000 ≤ B`, und `B ≤ 4 * x` rundet das Viertel für nicht durch 4 teilbare Cent-Beträge korrekt auf den nächsten vollen Cent auf). Dagegen enthalten die Beispiel-Docstrings bei `20 000,04 Euro` einen **Rechenfehler** (ein Viertel von 20 000,04 Euro ist *exakt* 5 000,01 Euro, nicht aufgerundet) und überspringen den eigentlichen Übergangspunkt `20 000,01 Euro` (siehe Funde K2-1, K2-2, K4-1).
2. **Abbildung von § 10 Abs 1 GmbHG in `einzahlungOk`:**
   - Die Kernregeln des § 10 Abs 1 GmbHG (mindestens ein Viertel über `B ≤ 4 * x` ohne Abrundungsfehler, mindestens 70 Euro bzw. Volleinzahlung bei Bareinlage unter 70 Euro, Volleistung bei Sacheinlagen, insgesamt mindestens 5 000 Euro im Regelfall ohne § 6a Abs 2–4) sind sauber abgebildet.
   - Es fehlt jedoch eine Obergrenze `e.eingezahlt ≤ e.bar` (Ausschluss von Überzahlungen/Agio auf eine Bareinlage). Das wirkt sich auf `einzahlung_einzeln_genau` und `einzahlung_einzeln_schwelle` aus, weil diese nur `70 Euro ≤ B` voraussetzen (siehe Fund K3-1).
3. **Eingrenzung der FlexKapG-Aussage (`tauglich_antitone`):**
   - **Ehrlich eingegrenzt.** Sowohl in `## Befunde` (Z. 30–32) als auch im Docstring von `tauglich_antitone` (Z. 169–171) wird ausdrücklich klargestellt, dass der Satz nur die Prüfung `maengel` mit kleinerem Mindestbetrag (1 Euro statt 70 Euro) betrifft und nicht die FlexKapG insgesamt (z. B. abweichende Form- oder Firmenvorschriften). Das Beispiel `vertragKleineEinlage` (50 Euro + 9 950 Euro) ist rechnerisch korrekt und zeigt sauber, dass die Umkehrung nicht gilt.
4. **Fragen in `Fragen/GmbHGruendung.lean` (Gesetzeswortlaut und Annahmen):**
   - `frage_gesellschafter_hoechstzahl` ist im Wortlaut der §§ 6 Abs 1 und 6 Abs 3 GmbHG gedeckt; die zentrale Annahme („Je Gesellschafter genau eine Einlage (§ 6 Abs 3)“, womit Mitberechtigung nach § 80 GmbHG ausgeschlossen ist) ist genannt.
   - `frage_fuenftausend_bis_zwanzigtausend` nennt die wesentlichen Annahmen (eine einzige Bareinlage, keine Ausnahme nach § 6a Abs 2–4), enthält aber den Rechenfehler zur „Aufrundung“ bei 20 000,04 Euro, eine verunglückte „Ja,“-Einleitung auf eine W-Frage und keine Erwähnung der Untergrenze von 10 000 Euro Stammkapital (§ 6 Abs 1 GmbHG) (siehe Funde K2-2, K4-1, K4-2).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

#### K2-1: Rechenfehler „aufgerundet“ bei 20 000,04 Euro im Beispiel zu `einzahlung_einzeln_schwelle`
- **Datei / Ort:** `AustrianLawLean/GmbHG/GruendungAllaussagen.lean`, Z. 152–159 (anonymes `example` zu `einzahlung_einzeln_schwelle`)
- **Behauptung im Docstring:** „bei 20 000,04 Euro Bareinlage (2 000 004 Cent) reichen 5 000 Euro nicht mehr (ein Viertel sind 5 000,01 Euro, aufgerundet), 5 000,01 Euro ja.“
- **Tatsächliche Rechnung / Lean-Code:** Ein Viertel von `20 000,04 Euro` (`2 000 004` Cent) ist **exakt** `5 000,01 Euro` (`2 000 004 / 4 = 500 001` ohne Rest). Es findet bei diesem Betrag keinerlei Aufrundung statt.
- **Gegenbeispiel / richtiger Fall für Aufrundung:** Die implizite Aufrundung auf den Cent durch `B ≤ 4 * x` greift stattdessen bei `B = 20 000,01 Euro` (`2 000 001` Cent), `20 000,02 Euro` (`2 000 002` Cent) und `20 000,03 Euro` (`2 000 003` Cent): Dort ist das exakte Viertel `5 000,0025` bis `5 000,0075 Euro`, und `B ≤ 4 * 500000` (`2 000 001 ≤ 2 000 000`) ist bereits `false`, sodass auf `5 000,01 Euro` (`500 001` Cent) aufgerundet wird.

#### K2-2: Derselbe Rechenfehler „aufgerundet“ bei 20 000,04 Euro in `frage_fuenftausend_bis_zwanzigtausend`
- **Datei / Ort:** `AustrianLawLean/Fragen/GmbHGruendung.lean`, Z. 12–18 (`frage_fuenftausend_bis_zwanzigtausend`)
- **Behauptung in der Antwort:** „Bei 20 000,04 Euro sind 5 000 Euro zu wenig, das Viertel beträgt dann 5 000,01 Euro (im Modell aufgerundet auf den Cent).“
- **Tatsächliche Rechnung / Lean-Code:** Auch hier ist `20 000,04 / 4 = 5 000,01` exakt ohne Aufrundung; umgekehrt sind 5 000 Euro im Modell bereits ab `20 000,01 Euro` (`2 000 001` Cent) zu wenig, wo das Viertel `5 000,0025 Euro` beträgt und tatsächlich auf `5 000,01 Euro` aufgerundet wird.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

#### K3-1: Fehlende Obergrenze `eingezahlt ≤ bar` in `einzahlungOk` ermöglicht Überzahlung in `einzahlung_einzeln_genau` und `einzahlung_einzeln_schwelle`
- **Datei / Ort:** `AustrianLawLean/GmbHG/GruendungAllaussagen.lean`, Z. 133–150 (`einzahlung_einzeln_genau`, `einzahlung_einzeln_schwelle`) sowie indirekt `einzahlung_einlage_mono` (Z. 101–113)
- **Behauptung im Docstring:**
  - `einzahlung_einzeln_genau`: „Hat die einzige Einlage eine Bareinlage `B` von mindestens dem Mindestbetrag `m` (und mehr als null), so erfüllt die Einzahlung `x` § 10 Abs 1 (ohne Ausnahme) genau dann, wenn `x` mindestens `m` und 5 000 Euro (500 000 Cent) beträgt und `B ≤ 4 x` gilt.“
  - `einzahlung_einzeln_schwelle`: „Bei einer einzigen Bareinlage `B` von mindestens 70 Euro gilt: Bis `B = 20 000 Euro` entscheidet allein die Einzahlung von 5 000 Euro, ab `B = 20 000 Euro` allein das Viertel von `B`.“
- **Tatsächliche Aussage im Lean-Code:** `einzahlungOk` prüft nicht `e.eingezahlt ≤ e.bar`, und beide Sätze verlangen lediglich `m ≤ B` bzw. `mindestStammeinlage ≤ B` (70 Euro), nicht `5 000 Euro ≤ B` und nicht `x ≤ B`.
- **Gegenbeispiel:** Für `B = 1 000 Euro` (`100 000` Cent, erfüllt `70 Euro ≤ B ≤ 20 000 Euro`) und `x = 5 000 Euro` (`500 000` Cent) liefert `einzahlung_einzeln_schwelle` `einzahlungOk mindestStammeinlage false [bareinlage 100000 500000] = true`. Nach § 10 Abs 1 GmbHG können auf eine bar zu leistende Stammeinlage von 1 000 Euro aber nicht 5 000 Euro als Stammeinlage eingezahlt werden (ein über den Nennbetrag hinaus geleisteter Betrag / Agio zählt nicht als Einzahlung auf die Stammeinlage). Bei einem vollständigen, mängelfreien Vertrag (`maengel = []`, `ausnahme6a = false`) verhindert `stammkapital ≥ 10 000 Euro` in Verbindung mit `barAnteilOk` diesen Bereich (`B < 5 000 Euro`); für die isolierten Sätze zu `einzahlungOk` sollte die Annahme `x ≤ B` (kein Agio) bzw. `mindestEinzahlungGesamt ≤ B` genannt oder als Hypothese ergänzt werden.

---

### Klasse 4 — Kleinere Unschärfen

#### K4-1: Übersprungener Übergangspunkt (`20 000,04 Euro` statt `20 000,01 Euro`) in Beispielen und `site/befunde.md`
- **Datei / Ort:** `AustrianLawLean/GmbHG/GruendungAllaussagen.lean` (Z. 154–159, `example`), `AustrianLawLean/Fragen/GmbHGruendung.lean` (Z. 15–18, `frage_fuenftausend_bis_zwanzigtausend`) und `site/befunde.md` (Z. 331)
- **Beobachtung:** Als erster Wert oberhalb der 20 000-Euro-Schwelle wird jeweils `20 000,04 Euro` (`2 000 004` Cent) getestet bzw. genannt, nicht der unmittelbare Nachfolger `20 000,01 Euro` (`2 000 001` Cent). Dadurch bleiben die drei Cent-Werte `20 000,01`, `20 000,02` und `20 000,03 Euro` im Beispiel ungetestet, und `site/befunde.md` erweckt den Eindruck, erst bei `20 000,04 Euro` reichten 5 000 Euro nicht mehr.
- **Vorschlag:** Den unmittelbaren Übergangspunkt `bareinlage 2000001 500000` (`= false`) und `bareinlage 2000001 500001` (`= true`) prüfen und im Text `20 000,01 Euro` nennen.

#### K4-2: Formulierung („Ja,“ auf W-Frage), fehlender Satzverweis und fehlende Untergrenze in `frage_fuenftausend_bis_zwanzigtausend`
- **Datei / Ort:** `AustrianLawLean/Fragen/GmbHGruendung.lean`, Z. 12–18 (`frage_fuenftausend_bis_zwanzigtausend`)
- **Beobachtung:**
  1. Die Antwort auf die W-Frage „Bis zu welchem Stammkapital genügen 5 000 Euro Einzahlung?“ beginnt fälschlich mit „**Ja,** bis einschließlich 20 000 Euro …“.
  2. Die Antwort macht eine allgemeine Aussage („bis einschließlich 20 000 Euro“), der Beweis unter `frage_fuenftausend_bis_zwanzigtausend` prüft aber nur zwei Einzelpunkte und verweist — anders als `frage_gesellschafter_hoechstzahl` — nicht auf den zugehörigen Allsatz `einzahlung_einzeln_schwelle`.
  3. Da nach dem *Stammkapital* gefragt wird, fehlt der kurze Hinweis auf die gesetzliche Untergrenze von 10 000 Euro (§ 6 Abs 1 GmbHG), weil `einzahlungOk` diese nicht mitprüft.

#### K4-3: Ausgelassene Hypothese `B ≥ 70 Euro` bei `einzahlung_einzeln_genau` in `site/befunde.md`
- **Datei / Ort:** `site/befunde.md`, Z. 331
- **Behauptung im Befund:** „Bei einer einzigen Bareinlage B erfüllt die Einzahlung x § 10 Abs 1 GmbHG genau dann, wenn x mindestens 5 000 Euro beträgt und 4x ≥ B gilt (`GmbHG.Gruendung.einzahlung_einzeln_genau`)“
- **Tatsächliche Aussage im Lean-Code:** `einzahlung_einzeln_genau` ist für allgemeines `m` formuliert, setzt `hB : m ≤ B` und `hpos : 0 < B` voraus und führt `m ≤ x` in der Konjunktion mit (in `GruendungAllaussagen.lean` Z. 27 steht zumindest „(mindestens 70 Euro)“, in `site/befunde.md` fehlt diese Eingrenzung).

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 1, Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 | Das Beispiel zu `einzahlung_einzeln_schwelle` nennt jetzt 20 000,01 Euro (2 000 001 Cent) und rechnet das Viertel (5 000,0025 Euro) mit Aufrundung auf den Cent richtig vor. |
| K2-2 | `frage_fuenftausend_bis_zwanzigtausend` ebenso geändert (Wert 2 000 001 statt 2 000 004). |
| K3-1 | Keine Änderung an `einzahlungOk`; die Sätze `einzahlung_einzeln_genau` und `einzahlung_einzeln_schwelle`, der Kopf und der Befund nennen ausdrücklich, dass das Modell keine Obergrenze `x ≤ B` prüft. |
| K4-1 | Übergangspunkt 20 000,01 Euro in Beispiel, Frage und `site/befunde.md`. |
| K4-2 | Frage umformuliert (Ja bei genau 20 000 Euro), Verweis auf `einzahlung_einzeln_schwelle`, Untergrenze 10 000 Euro (§ 6 Abs 1) genannt. |
| K4-3 | `site/befunde.md` nennt „für B ab 70 Euro“. |
