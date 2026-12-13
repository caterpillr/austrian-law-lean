Gemini nicht verfügbar; Review durch ein Claude-Subagent

# Review: K-GGBG Allaussagen (`GemeindegrundbenuetzungAllaussagen`, `Fragen/Gemeindegrundabgabe`)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/GemeindeAbg/GemeindegrundbenuetzungAllaussagen.lean` gegen `Gemeindegrundbenuetzung.lean` (Definitionen `abgabe`, `durchleitung`, `imRahmen`, `pauschaleImRahmen`, `erfasst`) und `AustrianLawLean/Fragen/Gemeindegrundabgabe.lean`. Der Build wurde nicht ausgeführt (`lake` in dieser Umgebung nicht verfügbar); die Sätze wurden von Hand gelesen und die Beispiele von Hand nachgerechnet.

## Funde

| Nr | Datei/Deklaration | Klasse | Beschreibung |
|----|-------------------|--------|--------------|
| 1 | `GemeindegrundbenuetzungAllaussagen.lean`, Docstring zu `pauschale_gdw_hoechstabgabe` (Beispiel, Zeile 130) | 4 | „1 Cent bei 17 Cent Nettoerlösen ist genau 5,88 v.H.“: 1/17 = 5,882… v.H., also nicht „genau“, sondern gerundet. Besser „rund 5,88 v.H.“ (die Aussage 100·1 ≤ 6·17 und 100·1 > 6·16 stimmt; 6,25 v.H. bei 16 Cent ist exakt). |
| 2 | Kopf, Befund „Die Rundung kostet die Gemeinde höchstens einen Cent …“ (Zeilen 39–41) | 4 | Der Teil „getrennt gerechnet kann ein Cent fehlen“ stützt sich auf `durchleitung_getrennt_gemeinsam`, das die Lesart „gleicher Hundertsatz bei Durchleitung“ (§ 3 Abs 2) voraussetzt. Der Befund nennt diese Lesart an dieser Stelle nicht (im Kopf steht sie nur bei der Aufzählung der Sätze). Vorschlag: „(Lesart: derselbe Hundertsatz)“ ergänzen. |
| 3 | `abgabe_scharf` und Kopf („höchstens einen Cent darunter“) | 4 | Der Satz beweist mehr als der Text sagt: der Abstand ist echt kleiner als ein Cent (`n * s < 1000 * (abgabe s n + 1)`), nicht „höchstens ein Cent“. Die Aussage ist wahr, nur schwächer als bewiesen; für den Befund (Verlust je Rechnung unter einem Cent, in der Summe zweier Rechnungen höchstens ein Cent) wäre „weniger als einen Cent“ genauer. Keine falsche Aussage. |

Keine Funde der Klassen 1 bis 3.

## Prüfpunkte

1. **Docstring und Kopf gegen Satz (Quantoren, Richtung):** Alle Sätze sind `∀` über Satz und Erlöse (bzw. `k > 0`, `s > 60`). Richtungen gelesen und stimmig: `abgabe_scharf` (Abgabe nie über genauem Betrag, darunter weniger als ein Cent); `abgabe_null_gdw` (0 genau bei `n*s < 1000`); `imRahmen_gdw` (`s ≤ 60`, `≤` entspricht „darf 6 v.H. nicht überschreiten“); `abgabe_hoechstens_bei_rahmen` (Monotonie); `abgabe_ueber_rahmen` (`6·1000k < 100·k·s` für `s ≥ 61`, mit Vielfachem von 1000 Cent als nötiger Voraussetzung, im Docstring und Befund genannt); `pauschale_gdw_hoechstabgabe` (`100p ≤ 6n` genau dann `p ≤ ⌊60n/1000⌋`, nachgerechnet); `pauschale_monoton`; `durchleitung_getrennt_gemeinsam` (getrennt ≤ gemeinsam ≤ getrennt + 1, Docstring „nie mehr, höchstens einen Cent weniger“ stimmt); `erfasst_gdw`, `erfasst_beteiligung_scharf` (501), `erfasst_monoton`. Die Zusatzhypothesen (`art ≠ .sonstige`, `0 < k`, `hoechstsatzPromille < s`) stehen jeweils im Docstring.
2. **Zahlen von Hand:** 33·1001/1000 = 33,033 → 33 (ok). 1·999 → 0, 1·1000 → 1 (ok). 60·16 = 960 → 0, 60·17 = 1020 → 1 (ok). 2 Mio. Euro = 200 000 000 Cent; 6 v.H. = 12 000 000 Cent = 120 000 Euro; bei 5 v.H. 10 000 000 Cent = 100 000 Euro (ok). 61 Promille bei 1000 Cent = 61 Cent > 60; bei 100 Cent 6,1 → 6, genau 6 v.H. (ok). Pauschale 1 bei 17: 100 ≤ 102 ja; bei 16: 100 > 96 nein (ok); 12 000 000 ja, 12 000 001 nein (ok); 12 500 000 nein (ok); 11 000 000 ja; 12 000 000 bei 300 Mio. ja (ok). Durchleitung: 50·10/1000 = 0, 50·20/1000 = 1 (Höchstunterschied erreicht); 10 000 000 + 5 000 000 Cent: 500 000 + 250 000 = 750 000 = 50·15 000 000/1000 (ok). Beteiligung: 500 nein, 501 ja, 510 ja; „mehr als 50 vH“ = `500 < b` (ok).
3. **Lesarten:** Abrundung (Annahme 2), Obergrenze auch für die Pauschale und gleicher Hundertsatz bei Durchleitung sind in Kopf, Docstrings und Fragen als Lesart oder Annahme gekennzeichnet; sie sind mit dem Wortlaut vereinbar (der Wortlaut schweigt bzw. ist offen), und die Frage 2 sagt ausdrücklich „offen im Wortlaut, im Modell Nein“.
4. **Fragen:** `frage_satz_ueber_sechs_prozent` (61 Promille: nein; 61 Cent bei 1000 Cent = 10 Euro), `frage_pauschale` (125 000 Euro nein, 120 000 Euro ja, Höchstbetrag 12 000 000 Cent) und `frage_beteiligung` (50 v.H. nein, 51 v.H. ja, 501 Promille ja) passen zu den Sätzen; die Antworten verweisen auf die richtigen Satznamen (`abgabe_ueber_rahmen`, `pauschale_gdw_hoechstabgabe`, `erfasst_beteiligung_scharf`), die existieren. Die Fachbegriffe des Gesetzes („mehr als 50 vH“, „Hundertsatz“) werden verwendet.
5. **Prosa ohne Beweis:** Keine unbelegte Behauptung gefunden. Die Aussage zu `faelligkeit` ist als Ausweisung der Definition und als nicht modelliert gekennzeichnet. Die Rechtsprechungs-Aussage („Keine“) verweist auf den Kopf des Hauptmoduls.

## Erledigung

| Nr | Was getan wurde |
|----|-----------------|
| 1 | Beispiel-Docstring zu `pauschale_gdw_hoechstabgabe`: „rund 5,88 v.H.“ statt „genau“. |
| 2 | Befund zur Rundung nennt jetzt die Lesart (derselbe Hundertsatz, § 3 Abs 2). |
| 3 | Kopf und Befund sagen „weniger als einen Cent“ (so beweist es `abgabe_scharf`); `durchleitung_getrennt_gemeinsam` bleibt bei „höchstens einen Cent“ (Summe zweier Rundungen). |
