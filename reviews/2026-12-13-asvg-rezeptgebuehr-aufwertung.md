# Semantische Prüfung: Rezeptgebühr-Aufwertung (§ 136 Abs 3, § 108 Abs 6, § 108a Abs 1, § 809 Abs 3 ASVG)

Geprüfte Dateien:
- `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean`
- `AustrianLawLean/Fragen/Krankenversicherung.lean` (neue Fragen `frage_rezeptgebuehr_2026_nicht_aufgewertet` und `frage_rezeptgebuehr_2027_schwelle`)
- `site/befunde.md` und `site/module.md` (neue Einträge)

Quellenabgleich gegen RIS-Normtexte: § 136 ASVG (`NOR40269464`), § 108 ASVG (`NOR40248131`), § 108a ASVG (`NOR40114513`), § 809 ASVG (`NOR40269470`).

## Gesamtbild der Schwerpunkte

1. **Wortlaut und Lesarten (`auf5Runden`, `fortschreibung`):** `auf5Runden (p : Nat) := (p + 2500) / 5000 * 5` setzt die kaufmännische Rundung auf fünf Cent (ab 2,5 Cent auf, darunter ab) ohne `Nat`-Subtraktionsfallen korrekt um. Sowohl die kaufmännische Rundung im Halbfall (inkl. Hinweis, dass 2021–2025 kein Halbfall auftritt) als auch das Ausgehen vom am 31. Dezember geltenden, bereits gerundeten Betrag (§ 108 Abs 6 Satz 1 ASVG) sind im Dateikopf und im Docstring von `auf5Runden` transparent als Lesart ausgewiesen.
2. **Ungleichungsrichtungen und Schranken:** Alle Ungleichungen in `fortschreibung_abweichung`, `fortschreibung_mono_az`, `fortschreibung_mono_betrag`, `fortschreibung_nie_unter_vorjahr` und `gebuehr2027_schwelle` zeigen in die richtige Richtung und decken sich im Modul mit den Docstrings und dem Dateikopf (insbesondere schwache Monotonie „nie kleiner“ und die Hypothese `v % 5 = 0` in `fortschreibung_nie_unter_vorjahr`).
3. **Zahlen und Zitate:** Alle Zitate (Wortlaut und BGBl.-Fundstellen), alle kundgemachten Beträge 2020–2025 (`630, 650, 665, 685, 710, 755` nach Anm. 1 zu § 136 ASVG) und alle Aufwertungszahlen 2021–2026 (`1033, 1021, 1031, 1035, 1063, 1073` nach Anm. 1 zu § 108a ASVG) stimmen exakt mit den RIS-Texten überein.
4. **Anwendung von § 809 Abs 3 ASVG:** Korrekt umgesetzt. Für 2026 bleibt der Betrag bei 7,55 Euro (`kundgemacht 2026 = some 755`), während die reguläre Fortschreibung `fortschreibung 755 1073 = 810` ergäbe (`ohne_809_waere_2026_810`). Für 2027 (`gebuehr2027`) wird zutreffend vom am 31. Dezember 2026 geltenden Betrag (7,55 Euro) ausgegangen (§ 108 Abs 6 Satz 1 iVm § 809 Abs 3 ASVG).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/Fragen/Krankenversicherung.lean`, Zeilen 92–98 (`frage_rezeptgebuehr_2026_nicht_aufgewertet`)
- **Klasse:** 3
- **Behauptung im Docstring:** „Rechnet man die Fortschreibung nach § 136 Abs 3 und § 108 Abs 6 ASVG (Betrag vom 31. Dezember mal Aufwertungszahl, auf fünf Cent gerundet) **für 2021 bis 2025** nach, trifft sie die Kundmachungen; für 2026 ergäbe sie 8,10 Euro.“
- **Tatsächliche Aussage im Lean-Code:**
  `kundgemacht 2026 = some 755 ∧ fortschreibung 755 1073 = 810 ∧ fortschreibung 710 1063 = 755`
- **Warum:** Der Satz prüft neben 2026 nur das einzelne Jahr **2025** (`fortschreibung 710 1063 = 755`). Die Jahre **2021 bis 2024** sind weder Teil der Aussage von `frage_rezeptgebuehr_2026_nicht_aufgewertet` noch wird `kundgemacht_nachgerechnet` im Docstring oder Satz referenziert.

### 2. `AustrianLawLean/Fragen/Krankenversicherung.lean`, Zeilen 101–106 (`frage_rezeptgebuehr_2027_schwelle`)
- **Klasse:** 3
- **Behauptung im Docstring:** „Nein, sie bleibt bei 7,55 Euro; **ab 1,004 steigt sie auf 7,60 Euro** …“
- **Tatsächliche Aussage im Lean-Code:**
  `gebuehr2027 1003 = 755 ∧ gebuehr2027 1004 = 760`
- **Warum:** Der Docstring formuliert eine Allaussage („**ab 1,004**“), der Satz beweist aber nur zwei Einzelwerte (`1003` und `1004`) statt einer Allaussage wie `∀ az, 1004 ≤ az → 760 ≤ gebuehr2027 az` (und verweist nicht auf `gebuehr2027_schwelle`). Außerdem fehlt im Docstring das Wort „mindestens“ (im Hauptmodul steht korrekt „auf mindestens 7,60 Euro“): Gegenbeispiel ist `az = 1010` (1,010), wofür `gebuehr2027 1010 = 765` (7,65 Euro) gilt, oder `az = 1073` mit `810` (8,10 Euro).

### 3. `site/befunde.md`, Zeile 331 (Eintrag zu `RezeptgebuehrAufwertung.lean`)
- **Klasse:** 3
- **Behauptung in der Prosa:** „**für alle Beträge und Aufwertungszahlen** ist sie ein Vielfaches von fünf Cent, weicht höchstens 2,5 Cent vom Produkt ab und **sinkt bei einer Aufwertungszahl ab 1,000 nie**.“
- **Tatsächliche Aussage im Lean-Code:** `fortschreibung_nie_unter_vorjahr` (`AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean`, Zeile 152) trägt die wesentliche Zusatzhypothese `(hv : v % 5 = 0)`.
- **Warum:** Anders als im Dateikopf von `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean` (Zeile 45: „sofern dieser ein Vielfaches von fünf Cent ist“) lässt `site/befunde.md` diese Voraussetzung weg und behauptet die Eigenschaft „für alle Beträge“.
- **Gegenbeispiel:** Für `v = 752` (7,52 Euro, kein Vielfaches von fünf Cent) und `az = 1000` (1,000) ergibt `fortschreibung 752 1000 = (752000 + 2500) / 5000 * 5 = 750 < 752`; die Gebühr sinkt also unter den Ausgangsbetrag.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean`, Zeilen 33–36 (`## Befunde`, `kundgemacht_nachgerechnet`)
- **Klasse:** 4
- **Behauptung im Befund:** „**Das Modell reproduziert alle sechs kundgemachten Beträge (`kundgemacht_nachgerechnet`):** Aus dem Betrag des Vorjahres, der jeweiligen Aufwertungszahl und der Rundung auf fünf Cent ergeben sich 6,50 (2021), 6,65 (2022), 6,85 (2023), 7,10 (2024) und 7,55 Euro (2025) aus den Beträgen von 2020 bis 2024.“
- **Tatsächliche Aussage im Lean-Code:** `kundgemacht_nachgerechnet` (Zeilen 102–105) und `kundgemacht_tabellen` (Zeilen 115–118) reproduzieren **fünf** kundgemachte Beträge (2021 bis 2025).
- **Warum:** Zählfehler in der Überschrift („alle sechs“ statt „alle fünf“). Der sechste in Anmerkung 1 zu § 136 ASVG genannte Betrag (2020: 6,30 Euro) wird im Modell nicht nachgerechnet, sondern dient nur als Startwert für 2021. Der unmittelbar anschließende Satz zählt die fünf Jahre 2021–2025 bereits korrekt auf.

### 2. `AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean`, Zeile 68 (`auf5Runden`)
- **Klasse:** 4
- **Befund:** Die Rundungsschwelle `2500` (2,5 Cent) in `auf5Runden (p : Nat) : Nat := (p + 2500) / 5000 * 5` ist nicht beidseitig am Übergangspunkt (`p = 2499` vs. `p = 2500`) durch einen Satz oder ein Rechenbeispiel abgesichert.
- **Warum:** Sämtliche konkreten Nachrechnungen (2021–2026 sowie 2027 bei `1003` und `1004`) meiden den Halbfall (Reste modulo 5000: 790, 3650, 615, 3975, 4730, 115, 2265, 3020), und auch `fortschreibung_abweichung` gilt unverändert bei Abrundung im Halbfall (`(p + 2499) / 5000 * 5`). Damit wird die Konstante `2500` (Aufrunden statt Abrunden ab genau 2,5 Cent) durch kein Theorem bzw. Beispiel getestet.
- **Vorschlag:** Ergänzung eines beidseitigen Randfallsatzes, etwa `theorem auf5Runden_halbfall : auf5Runden 2499 = 0 ∧ auf5Runden 2500 = 5 := by decide`.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, Nr. 1 (`frage_rezeptgebuehr_2026_nicht_aufgewertet`) | Docstring verweist auf `ASVG.RezeptgebuehrAufwertung.kundgemacht_nachgerechnet` für 2021 bis 2025; das Beispiel der Frage ist ausdrücklich nur 2025. |
| Klasse 3, Nr. 2 (`frage_rezeptgebuehr_2027_schwelle`) | „mindestens 7,60 Euro“; der Satz enthält jetzt die Allaussage (`∀ az, 1004 ≤ az → 760 ≤ gebuehr2027 az`, aus `gebuehr2027_schwelle`) und das Beispiel 1010 gibt 7,65 Euro. |
| Klasse 3, Nr. 3 (`site/befunde.md`) | Voraussetzung „Vielfaches von fünf Cent“ ergänzt (so auch im Dateikopf, mit dem Gegenbeispiel 7,52 Euro). |
| Klasse 4, Nr. 1 („alle sechs“) | „die fünf kundgemachten Beträge 2021 bis 2025“, 2020 als Ausgangswert benannt. |
| Klasse 4, Nr. 2 (Halbfall) | Neuer Satz `auf5Runden_halbfall` (2499 gibt 0, 2500 gibt 5, 7499 gibt 5, 7500 gibt 10). |
