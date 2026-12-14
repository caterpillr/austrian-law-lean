# Semantische Gegenprüfung: Paket „Buschenschankgesetze von fünf Ländern“

Geprüft wurden die sechs neuen Module gegen die RIS-Quelltexte (`sources/*.html.txt`) und den Prüfstandard in `SKILL.md`:

* `AustrianLawLean/WrBuG/Ausschank.lean`
* `AustrianLawLean/NOeBuG/Ausschank.lean`
* `AustrianLawLean/BgldBuG/Ausschank.lean`
* `AustrianLawLean/StmkBuG/Ausschank.lean`
* `AustrianLawLean/KtnBuG/Ausschank.lean`
* `AustrianLawLean/Fragen/Buschenschank.lean`

## Kurzantwort auf die fünf Prüffragen

1. **Wörtliche Zitate:** Alle im Dateikopf in Anführungszeichen (`„…“`) zitierten Normtexte stimmen wortgetreu mit den RIS-Seiten überein (Auslassungen in `BgldBuG` § 9 Abs. 1 und `KtnBuG` § 3 Abs. 1 sind gekennzeichnet). Sachliche Fehler treten jedoch bei Paragraphen-, Satz- und Novellenverweisen außerhalb der wörtlichen Zitate auf (siehe Klasse 2 und Klasse 4).
2. **Zahlen und Grenzen:** Alle Zahlenwerte (Wochen, Tage, Monate, Uhrzeiten) und sämtliche Ungleichungsrichtungen im Lean-Modell stimmen mit dem jeweiligen Landesgesetz überein; es gibt keine Klasse-1-Fehler. Die beidseitige Grenzabsicherung ist weitgehend vollständig, hat aber zwei kleinere Lücken (`WrBuG` 24. Dezember Untergrenze; Obergrenze jenseits 24:00 in `WrBuG` und `StmkBuG`).
3. **Lesarten:** Die Lesarten zu den Uhrzeitgrenzen (Grenzen eingeschlossen; 24:00 ausgeschlossen in Niederösterreich) sind als Lesarten ausgewiesen und konsistent. Die Lesart zu `beginnFreigegeben` ist jedoch nur in `WrBuG` und `NOeBuG` als Lesart gekennzeichnet, nicht in `BgldBuG`, `StmkBuG` und `KtnBuG`. Zudem lässt `beginnFreigegeben` in `WrBuG`/`NOeBuG`/`BgldBuG` die Rechtzeitigkeit der Anmeldung und eine erfolgte Untersagung außer Acht; in `KtnBuG` übergeht sie den positiven Kenntnisnahmebescheid nach § 3 Abs. 1 K-BuG.
4. **Befunde im Dateikopf:** In `NOeBuG` und `StmkBuG` (abgesehen von unausgewiesener Definitionsentfaltung) stimmen die Befunde mit den Sätzen überein. In `WrBuG`, `BgldBuG` und `KtnBuG` behaupten einzelne Befunde mehr, als die zitierten Sätze beweisen bzw. als das Gesetz hergibt.
5. **Beispiele und Fragen:** Alle zehn Fragen in `AustrianLawLean/Fragen/Buschenschank.lean` und alle `example`-Deklarationen sind nicht leer, und alle zehn Ja/Nein-Antworten passen zum jeweiligen Modell. Fehlerhaft ist jedoch der Verweis auf § 6 Abs. 2 in `frage_bgld_sieben_monate` (Klasse 2) sowie die Zahl `201` statt `250` im Docstring des letzten Beispiels in `KtnBuG/Ausschank.lean` (Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`≤`, `<`), Implikationen und Äquivalenzen in den sechs Dateien haben die richtige Richtung; Division oder `Nat`-Subtraktion werden nicht verwendet.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Falscher Verweis auf Gemeinde-Ausnahmen (§ 6 Abs. 2 BgldBuG) bei der Höchstdauer
* **Datei:** `AustrianLawLean/Fragen/Buschenschank.lean`, Z. 43–47
* **Deklaration:** `frage_bgld_sieben_monate`
* **RIS-Stelle:** `sources/R2-12-bgld-par6.html.txt`, Z. 52–54 (§ 6 Abs. 1 bis 3 BgldBuG)
* **Begründung:** Die Frage betrifft sieben Monate ununterbrochenen Ausschank (§ 6 Abs. 3 BgldBuG). Die Antwort fügt hinzu: *„Die Ausnahmen des § 6 Abs 2 (Gemeinde) sind hier nicht berücksichtigt.“* Laut RIS-Text erlaubt § 6 Abs. 2 jedoch ausdrücklich nur *„Ausnahmen von der Bestimmung des Abs. 1“* (tägliche Ausschankzeit 6 bis 24 Uhr), nicht von der Höchstdauer nach § 6 Abs. 3. Eine Gemeindeausnahme für sieben Monate am Stück sieht § 6 Abs. 2 nicht vor.

### 2.2 Falscher Absatzverweis für Änderungen der Ausschankzeiten (§ 8 Abs. 2 statt Abs. 3 BgldBuG)
* **Datei:** `AustrianLawLean/BgldBuG/Ausschank.lean`, Z. 32
* **Deklaration:** Dateikopf (`## Nicht modelliert`)
* **RIS-Stelle:** `sources/R2-13-bgld-par8.html.txt`, Z. 55–57 (§ 8 Abs. 2 und 3 BgldBuG)
* **Begründung:** Der Kopf schreibt: *„Änderungen der Ausschankzeiten nach § 8 Abs 2 (fünf Werktage vorher): nicht modelliert.“* Tatsächlich regelt § 8 Abs. 2 den Pflichtinhalt der Anmeldung; die Fünf-Werktage-Frist für nachträgliche Änderungen der gemeldeten Ausschankzeiten steht in **§ 8 Abs. 3**.

### 2.3 Veraltete Novellenangabe im Dateikopf trotz Änderung der modellierten Paragraphen
* **Datei:** `AustrianLawLean/KtnBuG/Ausschank.lean`, Z. 5
* **Deklaration:** Dateikopf (`Quelle`)
* **RIS-Stelle:** `sources/5-ktn-buschenschankgesetz.html.txt`, Z. 31–34; `sources/R2-19-ktn-par3.html.txt`, Z. 41; `sources/R2-20-ktn-par5.html.txt`, Z. 42
* **Begründung:** Der Dateikopf führt das K-BuG an als *„LGBl. Nr. 46/1984, mit Änderungen, zuletzt u. a. LGBl. Nr. 65/2012“*. Laut RIS folgten noch die Novellen LGBl. Nr. 85/2013, 71/2020 und **63/2021**; gerade die beiden hier modellierten §§ 3 und 5 K-BuG gelten in der Fassung **LGBl. Nr. 63/2021** (in Kraft seit 10.08.2021).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Übersehener positiver Kenntnisnahmebescheid nach § 3 Abs. 1 K-BuG
* **Datei:** `AustrianLawLean/KtnBuG/Ausschank.lean`, Z. 29–30 (`## Befunde`), Z. 59–62 (`beginnFreigegeben`), Z. 79–82 (`beginn_braucht_vier_wochen`)
* **Deklaration:** `beginnFreigegeben`, `beginn_braucht_vier_wochen`
* **RIS-Stelle:** `sources/R2-19-ktn-par3.html.txt`, Z. 55–56 (§ 3 Abs. 1 und 2 K-BuG)
* **Begründung:** Der Befund stellt Kärnten uneingeschränkt der Steiermark gleich (*„Wie Steiermark: keine Anmeldefrist, vier Wochen Untersagungsfrist. Wer zwei Wochen vor dem Termin anmeldet, darf am Termin noch nicht ausschenken“*), und der Docstring von `beginn_braucht_vier_wochen` behauptet: *„Ein Beginn am Termin setzt eine Anmeldung mindestens vier Wochen vorher voraus.“* Anders als § 3 Abs. 1 StmkBuG (der nur einen Untersagungsbescheid vorsieht) verpflichtet **§ 3 Abs. 1 K-BuG** die Bezirksverwaltungsbehörde, die Ausübung binnen vier Wochen *„mit schriftlichem Bescheid zur Kenntnis zu nehmen“*. Die vierwöchige Wartefrist nach § 3 Abs. 2 greift nur, wenn die Behörde *keinen* Bescheid erlässt. **Gegenbeispiel:** Anmeldung 14 Tage vor dem Termin mit positivem Kenntnisnahmebescheid nach 7 Tagen — der Ausschank darf dann vor Ablauf der vier Wochen beginnen.

### 3.2 `beginnFreigegeben` blendet Anmeldefrist und Untersagung aus; fehlende Lesart-Kennzeichnung
* **Datei:** `AustrianLawLean/WrBuG/Ausschank.lean` (Z. 76–80), `AustrianLawLean/NOeBuG/Ausschank.lean` (Z. 67–70), `AustrianLawLean/BgldBuG/Ausschank.lean` (Z. 62–64), `AustrianLawLean/StmkBuG/Ausschank.lean` (Z. 58–61), `AustrianLawLean/KtnBuG/Ausschank.lean` (Z. 59–62)
* **Deklaration:** `beginnFreigegeben`
* **RIS-Stellen:** `sources/R2-06-wien-par11.html.txt`, Z. 67–68 (§ 11 Abs. 3 und 4 WrBuG); `sources/R2-10-noe-par9.html.txt`, Z. 51 (§ 9 Abs. 1 NÖ BuG); `sources/R2-14-bgld-par9.html.txt`, Z. 49 (§ 9 Abs. 1 BgldBuG); `sources/R2-16-stmk-par3.html.txt`, Z. 52 (§ 3 Abs. 2 StmkBuG); `sources/R2-19-ktn-par3.html.txt`, Z. 56 (§ 3 Abs. 2 K-BuG)
* **Begründung:**
  1. In `WrBuG`, `NOeBuG` und `BgldBuG` prüft `beginnFreigegeben tageVorBeginn` allein `untersagungsfristTage ≤ tageVorBeginn` und behauptet im Docstring, es *„darf [zum angemeldeten Termin] begonnen werden“*. Weder eine tatsächlich erfolgte Untersagung noch die Rechtzeitigkeit der Anmeldung werden geprüft. **Gegenbeispiel:** `WrBuG.beginnFreigegeben 14 = true` (und `15 = true`), obwohl die Anmeldung mit 14 Tagen Vorlauf nach § 11 Abs. 1 WrBuG verspätet und der Ausschank nach § 11 Abs. 4 WrBuG verboten ist (analog `NOeBuG.beginnFreigegeben 10 = true` und `BgldBuG.beginnFreigegeben 10 = true` bei verspäteter Anmeldung).
  2. Die zugrunde liegende Lesart (Fristablauf noch am Tag des Beginns bzw. unter Annahme fehlender Untersagung) ist nur in `WrBuG` (Z. 77) und `NOeBuG` (Z. 68) als Lesart gekennzeichnet; in `BgldBuG`, `StmkBuG` und `KtnBuG` fehlt eine solche Kennzeichnung.

### 3.3 Befund zu 24. Dezember und 1. Jänner in Wien nicht vollständig mitbewiesen
* **Datei:** `AustrianLawLean/WrBuG/Ausschank.lean`, Z. 35–36 (`## Befunde`), Z. 94–96 (`neujahr_ohne_grenze`), Z. 102–108 (`ausschank_24_dezember_kuerzer`)
* **Deklaration:** `ausschank_24_dezember_kuerzer`, `neujahr_ohne_grenze`
* **RIS-Stelle:** `sources/R2-07-wien-vo-par1.html.txt`, Z. 49–51 (VO § 1 Abs. 1 bis 3)
* **Begründung:** Der Befund behauptet: *„Die Ausschankzeit am 24. Dezember ist kürzer, am 1. Jänner gibt es keine Grenze. … (`ausschank_24_dezember_kuerzer`).“*
  1. `ausschank_24_dezember_kuerzer` beweist nur die schwache Inklusion `ausschankErlaubt 12 24 t = true → ausschankErlaubt 5 5 t = true` („nie länger offen“), nicht die strenge Kürze (dass es einen Zeitpunkt gibt, der am 5. Mai erlaubt und am 24. Dezember verboten ist) und nur für den Einzeltag 5. Mai statt für alle gewöhnlichen Tage.
  2. Die zweite Aussage des Befunds (*„am 1. Jänner gibt es keine Grenze“*) ist im zitierten Satz gar nicht enthalten; `neujahr_ohne_grenze` beweist nur einen einzelnen Zeitpunkt (`uhr 3 0`), nicht `∀ t, ausschankErlaubt 1 1 t = true`.

### 3.4 Befund zum Vergleich Burgenland vs. Niederösterreich nicht bewiesen
* **Datei:** `AustrianLawLean/BgldBuG/Ausschank.lean`, Z. 26–27 (`## Befunde`), Z. 68–71 (`zeit_grenzen`)
* **Deklaration:** `zeit_grenzen`
* **RIS-Stelle:** `sources/R2-12-bgld-par6.html.txt`, Z. 52 (§ 6 Abs. 1 BgldBuG); `sources/R2-11-noe-par10.html.txt`, Z. 52 (§ 10 Abs. 2 NÖ BuG)
* **Begründung:** Der Befund lautet: *„Gleiche Fristen wie in Niederösterreich, andere Zeit. Zwei Wochen Anmeldung, eine Woche Untersagung, aber Ausschank ab 6 Uhr bis 24 Uhr statt ab 6 Uhr bis vor 24 Uhr (`zeit_grenzen`).“* Der angeführte Satz `zeit_grenzen` prüft aber nur drei Uhrzeiten im Burgenland (`5:59`, `6:00`, `24:00`); weder die Fristengleichheit noch der Unterschied um 24:00 gegenüber `NOeBuG` wird in diesem Satz (oder im Modul) formal bewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Falsche Satzzählung („zweiter Satz“ statt dritter Satz) in drei Modulen
* **Dateien:** `AustrianLawLean/WrBuG/Ausschank.lean` (Z. 76), `AustrianLawLean/NOeBuG/Ausschank.lean` (Z. 67–68), `AustrianLawLean/BgldBuG/Ausschank.lean` (Z. 62)
* **Deklaration:** `beginnFreigegeben`
* **RIS-Stellen:** `sources/R2-06-wien-par11.html.txt`, Z. 67 (§ 11 Abs. 3 WrBuG); `sources/R2-10-noe-par9.html.txt`, Z. 51 (§ 9 Abs. 1 NÖ BuG); `sources/R2-14-bgld-par9.html.txt`, Z. 49 (§ 9 Abs. 1 BgldBuG)
* **Begründung:** Weil im Dateikopf jeweils der erste Satz (Ausstellung der Anmeldebestätigung) nicht mitzitiert wurde, bezeichnen alle drei Docstrings den Satz *„Erfolgt innerhalb dieser Frist keine Untersagung, …“* irrtümlich als **„zweiter Satz“** (und `NOeBuG` Z. 68 nennt den Untersagungssatz *„Satz 1“*). Im Gesetzestext ist es jeweils der **dritte Satz** (bzw. Satz 2).

### 4.2 Zahlenabweichung zwischen Docstring (`201`) und Beispielcode (`250`)
* **Datei:** `AustrianLawLean/KtnBuG/Ausschank.lean`, Z. 87–88
* **Deklaration:** `example` (letztes Beispiel der Datei)
* **RIS-Stelle:** `sources/R2-19-ktn-par3.html.txt`, Z. 58 (§ 3 Abs. 4 K-BuG)
* **Begründung:** Der Docstring lautet *„Nicht-Leerheit: 201 Tage überschreiten die Grenze.“*, der Lean-Ausdruck prüft jedoch `tageOk 250 = false` statt `tageOk 201 = false`.

### 4.3 Veraltete Angabe zur letzten Novelle im Dateikopf der Steiermark
* **Datei:** `AustrianLawLean/StmkBuG/Ausschank.lean`, Z. 5–6
* **Deklaration:** Dateikopf (`Quelle`)
* **RIS-Stelle:** `sources/4-stmk-buschenschankgesetz.html.txt`, Z. 35 und Z. 133
* **Begründung:** Der Kopf nennt als letzte Änderung *„LGBl. Nr. 97/2016“*; laut RIS-Seite wurde das Gesetz zuletzt durch **LGBl. Nr. 68/2025** geändert (betrifft § 7a, die modellierten §§ 2 bis 4 bleiben unverändert).

### 4.4 Unvollständige beidseitige Grenzabsicherung bei einzelnen Zeitgrenzen
* **Dateien:** `AustrianLawLean/WrBuG/Ausschank.lean` (Z. 85–92), `AustrianLawLean/StmkBuG/Ausschank.lean` (Z. 66–68)
* **Deklarationen:** `WrBuG.zeit_grenzen`, `WrBuG.ausschank_24_dezember_grenze`, `StmkBuG.zeit_grenzen`
* **RIS-Stellen:** `sources/R2-07-wien-vo-par1.html.txt`, Z. 49–50 (VO § 1 Abs. 1 und 2); `sources/R2-17-stmk-par4.html.txt`, Z. 53 (§ 4 Abs. 1 StmkBuG)
* **Begründung:** Nach `SKILL.md` (Achse 1, Punkt 2) soll jede Grenze beidseitig abgesichert sein:
  * `WrBuG.ausschank_24_dezember_grenze` prüft am 24. Dezember nur die Obergrenze (`14:00` / `14:01`), nicht die Untergrenze (`7:59` / `8:00`). Vorschlag: `ausschankErlaubt 12 24 (uhr 7 59) = false ∧ ausschankErlaubt 12 24 (uhr 8 0) = true` ergänzen.
  * `WrBuG.zeit_grenzen` und `StmkBuG.zeit_grenzen` prüfen für die Obergrenze `24:00` keinen Wert unmittelbar dahinter (`uhr 24 1` → `false`), ohne dies wie `BgldBuG.zeit_grenzen` (Z. 68) im Docstring zu begründen. Vorschlag: `ausschankErlaubt ... (uhr 24 1) = false` ergänzen oder den Wertebereich `≤ 1440` im Docstring festhalten.

### 4.5 Unausgewiesene Definitionsentfaltungen (und Formulierung „drei weitere Monate“)
* **Dateien:** `AustrianLawLean/BgldBuG/Ausschank.lean` (Z. 24–25, Z. 77–80), `AustrianLawLean/StmkBuG/Ausschank.lean` (Z. 74–77), `AustrianLawLean/KtnBuG/Ausschank.lean` (Z. 79–82)
* **Deklarationen:** `BgldBuG.dauer_sechs_monate`, `StmkBuG.beginn_braucht_vier_wochen`, `KtnBuG.beginn_braucht_vier_wochen`
* **RIS-Stellen:** `sources/R2-12-bgld-par6.html.txt`, Z. 54; `sources/R2-16-stmk-par3.html.txt`, Z. 52; `sources/R2-19-ktn-par3.html.txt`, Z. 56
* **Begründung:** Alle drei Sätze entfalten lediglich ihre Definitionen (`dauerOk`, `beginnFreigegeben`) per `unfold` und `simp`/`simpa`, ohne dass die Docstrings dies nach `SKILL.md` (Achse 1, Punkt 6) als Definitionsentfaltung ausweisen. Bei `BgldBuG.dauer_sechs_monate` spricht der Befund (Z. 24–25) zudem von *„höchstens drei weiteren Monaten“*, während der Satz `dauerOk 6 g = true ↔ g ≤ 9` lautet (die Summe `6 + w ≤ 9 ↔ w ≤ 3` wird nicht explizit formuliert).

### 4.6 Ungenaues Zitat von § 4 Abs. 3a/3b im Abschnitt „Nicht modelliert“ (Wien)
* **Datei:** `AustrianLawLean/WrBuG/Ausschank.lean`, Z. 40
* **Deklaration:** Dateikopf (`## Nicht modelliert`)
* **RIS-Stelle:** `sources/1-wien-buschenschankgesetz.html.txt`, Z. 69–70 (§ 4 Abs. 3a und 3b WrBuG)
* **Begründung:** Der Kopf schreibt: *„Ausschank außerhalb des Betriebsstandortes nach § 4 Abs 3a (Feste, Anmeldung drei Wochen vorher, Untersagung nach zwei Wochen)“*. Die Untersagungsfrist steht nicht in Abs. 3a, sondern in **§ 4 Abs. 3b**, und sie gilt *„binnen zwei Wochen“* (nicht *„nach zwei Wochen“*).

---

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 4, Klasse 4: 6

---

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 Bgld § 6 Abs 2 gilt nur für Abs 1 | Fragen/Buschenschank.lean (`frage_bgld_sieben_monate`) und BgldBuG-Kopf korrigiert: Ausnahmen betreffen die Zeit, nicht die Dauer. |
| 2.2 Bgld § 8 Abs 2 statt Abs 3 | BgldBuG-Kopf: Änderungen nach § 8 Abs 3. |
| 2.3 K-BuG Novellen veraltet | KtnBuG-Kopf: zuletzt LGBl. Nr. 63/2021, §§ 3 und 5 seit 10.08.2021 (im RIS-Text geprüft). |
| 3.1 Kenntnisnahmebescheid K-BuG § 3 Abs 1 | `ohne_bescheid_beginn_braucht_vier_wochen` (umbenannt, Docstring und Befund auf „ohne Bescheid“ eingeengt); Befund nennt den positiven Bescheid als nicht modellierten Parameter. |
| 3.2 `beginnFreigegeben` blendet Anmeldefrist aus | Umbenannt in `untersagungsfristAbgelaufen` (nur die Untersagungsfrist). Neu: `beginnZulaessig` in WrBuG, NOeBuG (Anmeldefrist und Untersagung zusammen) mit Grenzsatz; Lesart in allen Dateien ausgewiesen. |
| 3.3 Wien 24.12./1.1. nicht bewiesen | `neujahr_immer` (für alle Uhrzeiten), `ausschank_24_dezember_echt_kuerzer` (strenge Kürze), `ausschank_24_dezember_grenzen`. Befund auf das Bewiesene eingeschränkt. |
| 3.4 Bgld „gleiche Fristen wie NÖ“ nicht bewiesen | `fristen_wie_noe` (rfl) und `zeit_unterschied_noe`; Import NOeBuG in BgldBuG. |
| 4.1 „zweiter Satz“ statt „dritter Satz“ | In WrBuG, NOeBuG, BgldBuG korrigiert. |
| 4.2 Docstring 201 vs. Beispiel 250 | Beispiel auf 201 gesetzt. |
| 4.3 Stmk letzte Novelle 97/2016 | StmkBuG-Kopf: zuletzt LGBl. Nr. 68/2025 (§ 7a); §§ 2 bis 4 mit Fassungsdaten. |
| 4.4 Grenzen beidseitig | WrBuG: 24.12. Untergrenze und Obergrenze, 24:01 verboten; StmkBuG: 24:01 verboten, in `zeit_grenzen`. |
| 4.5 Definitionsentfaltung nicht ausgewiesen | Docstrings als „ausgewiesen: Entfaltung der Definition“ gekennzeichnet; `dauer_drei_weitere` ergänzt die Summenaussage. |
| 4.6 WrBuG § 4 Abs 3b Verweis | Kopf: „§ 4 Abs 3a und 3b … binnen zwei Wochen“. |
