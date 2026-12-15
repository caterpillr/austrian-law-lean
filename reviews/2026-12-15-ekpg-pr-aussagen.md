# Semantische Prüfung: Lean-Aussagen im Paket Eltern-Kind-Pass (EKPG / EKPUV)

Geprüfte Dateien (ausschließlich Aussagen `theorem` / `example` im Abgleich mit Docstrings, Dateiköpfen/`## Befunde` und Definitionen):

- `AustrianLawLean/EKPG/Untersuchungsprogramm.lean`
- `AustrianLawLean/EKPG/Datenhaltung.lean`
- `AustrianLawLean/Faelle/ElternKindPass.lean`
- `AustrianLawLean/Fragen/ElternKindPass.lean`

Zu den Prüfkriterien (1) leere Voraussetzungen, (4) bei vertauschter Ungleichung ebenso beweisbare Aussagen und (5) nur durch Voreinstellung entschiedene Wertungen wurden keine Fehler festgestellt (alle `Wertung`-Voreinstellungen stehen auf `.offen`, alle Ungleichungen schlagen bei Vertauschung fehl, alle Hypothesen sind erfüllbar).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `geburt_vor_fenster_entscheidet` (Zeilen 487–497) vs. `## Befunde` (Zeilen 114–115)

- **Klasse:** 3
- **Behauptung in `## Befunde` (Zeilen 114–115):** „liegt die Geburt vor dem Fenster der dritten, vierten oder fünften Untersuchung (für jede Woche davor), ist sie nicht erforderlich, auch wenn § 9 Abs 2 offen ist (`geburt_vor_fenster_entscheidet`)“.
- **Tatsächliche Aussage im Lean-Code (Zeilen 487–489):**
  `theorem geburt_vor_fenster_entscheidet (w : Wertung) (f g : Nat) (hg : g < 24) (u : Schwangerenuntersuchung) (hu : u = dritte ∨ u = vierte ∨ u = fuenfte) : erforderlich { festgestelltInWoche := f, geburtInWoche := g, abs2 := w } u = .nein`
- **Warum fehlerhaft / Gegenbeispiel:** Der Satz trägt die stärkere Voraussetzung `hg : g < 24` (vor dem Fenster der *dritten* Untersuchung) statt `g < u.fenster.von`. Für die vierte Untersuchung (Fenster 30–34) mit `g ∈ {24, …, 29}` und für die fünfte Untersuchung (Fenster 35–38) mit `g ∈ {24, …, 34}` (etwa `g = 34` wie im Beispielfall `AustrianLawLean/Faelle/ElternKindPass.lean`) ist der Satz nicht anwendbar. Während der eigene Docstring (Zeile 485) ehrlich `g < 24` nennt, verspricht `## Befunde` mehr als bewiesen.

### 2. `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `kind_pflicht_bis_14_lebensmonat` (Zeilen 307–313) und `kind_bis_62_lebensmonat` (Zeilen 315–319)

- **Klasse:** 3
- **Behauptung in den Docstrings:** „Die fünf Pflichtuntersuchungen des Kindes enden spätestens im 14. Lebensmonat; ihr letztes Fenster endet genau dort (Grenze, die Untersuchung 6 beginnt erst im 22. Lebensmonat und ist nicht Pflicht).“ (Zeilen 307–308) bzw. „Alle Kindesuntersuchungen enden spätestens im 62. Lebensmonat.“ (Zeile 315)
- **Tatsächliche Aussagen im Lean-Code:**
  - `kind_pflicht_bis_14_lebensmonat`: `((alleKindesuntersuchungen.filter Kindesuntersuchung.pflicht).all fun u => u.fenster.1 == Einheit.lebenswoche || decide (u.fenster.2.bis ≤ 14)) = true ∧ k5.fenster.2.bis = 14 ∧ k6.fenster.2.von = 22`
  - `kind_bis_62_lebensmonat`: `(alleKindesuntersuchungen.all fun u => u.fenster.1 == Einheit.lebenswoche || decide (u.fenster.2.bis ≤ 62)) = true`
- **Warum fehlerhaft / Gegenbeispiel:** Durch die Disjunktion `u.fenster.1 == Einheit.lebenswoche || …` wird für die Lebenswochen-Untersuchungen `k1` und `k2` überhaupt keine Obergrenze geprüft. Selbst wenn `k2.fenster` als `(.lebenswoche, ⟨4, 1000⟩)` definiert wäre (über 19 Jahre), blieben beide Sätze wahr. Die Obergrenze ist also nur für die Lebensmonats-Untersuchungen (`k3`–`k5` bzw. `k3`–`k9`) bewiesen, nicht für alle fünf bzw. alle neun Untersuchungen. Zusätzlich fehlt in `kind_pflicht_bis_14_lebensmonat` der im Docstring genannte Teil, dass `k6` nicht Pflicht ist (`k6.pflicht = false`).

### 3. `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `## Befunde` (Zeilen 109–110) vs. `kindGenuegt_freiwillig` (Zeilen 441–443) und `beispiel_ja_ohne_k6_bis_k9` (Zeilen 467–468)

- **Klasse:** 3
- **Behauptung in `## Befunde` (Zeilen 109–110):** „die 6. bis 9. Kindesuntersuchung sind es nicht (`freiwillige_nicht_pflicht`) und gehen in `kbgErfuellt` nicht ein (`kindGenuegt_freiwillig`, `beispiel_ja_ohne_k6_bis_k9`).“
- **Tatsächliche Aussagen im Lean-Code:** `kindGenuegt_freiwillig` beweist nur `kindGenuegt n u = .ja` für `u ∈ {k6, k7, k8, k9}` (per Fallunterscheidung und `rfl` aus `def kindGenuegt`), nicht aber eine allgemeine Unabhängigkeit von `kbgErfuellt v n` gegenüber Änderungen an `k6`–`k9`. `beispiel_ja_ohne_k6_bis_k9` prüft `kbgErfuellt` nur an einem einzelnen konkreten Fall (`regelverlauf`, `allesRechtzeitig`).
- **Warum fehlerhaft:** Die allgemeine Aussage über `kbgErfuellt` („gehen in `kbgErfuellt` nicht ein“) wird durch die beiden zitierten Sätze nicht allquantifiziert für `kbgErfuellt` bewiesen.

### 4. `AustrianLawLean/EKPG/Datenhaltung.lean` — `kind_ekp_offen_bis_zur_fuenften` (Zeilen 149–160) und `## Befunde` (Zeilen 77–79)

- **Klasse:** 3
- **Behauptung im Docstring (Zeilen 149–151) und in `## Befunde` (Zeilen 78–79):** „**Satz (§ 4 Abs 7):** Der eEKP des Kindes ist noch offen, wenn die fünfte Kindesuntersuchung (letzte Pflichtuntersuchung, Ende ihres Fensters im 14. Lebensmonat) und sogar die neunte (Ende des 62. Lebensmonats) vorgenommen wird; er schließt erst zehn Tage danach.“ bzw. „und noch nach den Pflichtfenstern der Untersuchungen 1 bis 5 genutzt (`schliessung_kind_gleich_fenster_k9`, `kind_ekp_offen_bis_zur_fuenften`, `schwangere_ekp_grenzen`)“.
- **Tatsächliche Aussage im Lean-Code (Zeilen 153–160):** `kind_ekp_offen_bis_zur_fuenften` enthält keinen Allquantor über `geb : Datum`, sondern prüft ausschließlich das einzelne Geburtsdatum `⟨2027, 3, 15⟩` (und selbst dort wird `kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 14⟩ = true` für das Ende von `k9` nicht direkt bewiesen, sondern nur `⟨2032, 5, 23⟩ = true`).
- **Warum fehlerhaft:** Ein Einzelfall-Rechenbeispiel wird im Dateikopf und im ersten Satz des Docstrings als allgemeiner Satz formuliert.

### 5. `AustrianLawLean/Faelle/ElternKindPass.lean` — `fall_abzug` (Zeilen 83–90)

- **Klasse:** 3
- **Behauptung im Docstring (Zeilen 83–84):** „Im Fall entfällt der Abzug; ohne Entscheidung der Wertung gibt es keine Antwort; mit verneinter Wertung wären es 1 300 Euro.“
- **Tatsächliche Aussage im Lean-Code (Zeilen 88–89):**
  `abzug (kbgErfuellt { verlauf with abs2 := .nein } { nachweis with schwangereNichtZuVertreten := fun _ => .nein }) = some 130000`
- **Warum fehlerhaft / Gegenbeispiel:** Der Docstring spricht im Singular von „verneinter Wertung“ (was sich an die zuvor genannte Wertung `abs2` anschließt), das Theorem benötigt aber die Verneinung **zweier** Wertungen (`abs2 := .nein` **und** `schwangereNichtZuVertreten := fun _ => .nein`). Verneint man allein `abs2` (`{ verlauf with abs2 := .nein }` bei unverändertem `nachweis`, in dem `schwangereNichtZuVertreten` auf `.offen` steht), ergibt `kbgErfuellt` `.offen` und `abzug` daher `none`, nicht `some 130000`.

### 6. `AustrianLawLean/Fragen/ElternKindPass.lean` — `frage_pflicht_und_freiwillig` (Zeilen 28–34)

- **Klasse:** 3
- **Behauptung in Frage und Antwort (Zeilen 28–30):** „**Frage:** Zählen der Ultraschall und das Gesundheitsgespräch zu den Untersuchungen, die ich für das Kinderbetreuungsgeld in voller Höhe brauche? **Antwort:** Nein. Voraussetzung sind nur fünf ärztliche Untersuchungen der Schwangeren und fünf des Kindes (§ 2 EKPUV); alle weiteren, auch die 6. bis 9. Kindesuntersuchung, sind freiwillig.“
- **Tatsächliche Aussage im Lean-Code (Zeilen 31–34):**
  `(alleKindesuntersuchungen.filter Kindesuntersuchung.pflicht) = [k1, k2, k3, k4, k5] ∧ alleSchwangerenuntersuchungen.length = 5`
- **Warum fehlerhaft:** Der Gegenstand der Frage — Ultraschall und Gesundheitsgespräch (`FreiwilligeSchwangerenleistung`) sowie ihre Nichtberücksichtigung in `kbgErfuellt` — taucht in der Lean-Aussage gar nicht auf. Der Satz wiederholt nur `fuenf_plus_fuenf` und belegt den verneinenden Teil der Antwort zu Ultraschall und Gesundheitsgespräch nicht (wie in `AustrianLawLean/EKPG/Untersuchungsprogramm.lean`, Zeilen 111–113, selbst angemerkt: „Aufbau der Definition, kein Satz“).

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/EKPG/Datenhaltung.lean` — `schliessung_kind_gleich_fenster_k9` (Zeilen 143–147) und `## Befunde` (Zeilen 77–79)

- **Klasse:** 4
- **Aussage im Lean-Code:** `theorem schliessung_kind_gleich_fenster_k9 (geb : Datum) : schliessungKind geb = Datum.plusTage (fensterEnde geb k9.fenster) 10 := rfl`
- **Warum fehlerhaft:** Der Satz wiederholt ausschließlich die rechte Seite von `def schliessungKind` (Zeile 130) per `rfl`. Im eigenen Docstring ist „per Definition“ vermerkt, in `## Befunde` (Zeile 79) wird er jedoch ohne diesen Hinweis als Beleg für den Befund zitiert (und die dort genannte Verbindung zum 62. Lebensmonat kommt im Satz selbst nicht vor).

### 2. `AustrianLawLean/EKPG/Datenhaltung.lean` — `feststellung_geht_vor` (Zeilen 242–247)

- **Klasse:** 4
- **Aussage im Lean-Code:** `theorem feststellung_geht_vor (geb stichtag : Datum) : entscheidungsfaehigkeit geb stichtag .nein = .nein ∧ entscheidungsfaehigkeit geb stichtag .ja = .ja := by constructor <;> rfl`
- **Warum fehlerhaft:** Der Satz entfaltet lediglich die ersten beiden Musterzweige von `def entscheidungsfaehigkeit` (Zeilen 223–225) per `rfl`, ohne dass der Docstring ausweist, dass die Aussage allein per Definition gilt.

### 3. `AustrianLawLean/EKPG/Datenhaltung.lean` — `wahrnehmung_beispiele` (Zeilen 256–261)

- **Klasse:** 4
- **Aussage im Lean-Code:** `theorem wahrnehmung_beispiele (geb stichtag : Datum) : kindWahrnehmungSelbst (entscheidungsfaehigkeit geb stichtag .nein) = .nein ∧ kindWahrnehmungSelbst (entscheidungsfaehigkeit geb stichtag .ja) = .ja := by constructor <;> rfl`
- **Warum fehlerhaft:** Auch dieser Satz ist eine reine Definitionsentfaltung per `constructor <;> rfl`, die im Docstring nicht als solche ausgewiesen ist (zudem passt der Bezeichner `wahrnehmung_beispiele` nicht zur allquantifizierten Aussage über beliebige `geb stichtag : Datum`).

### 4. `AustrianLawLean/EKPG/Untersuchungsprogramm.lean` — `freiwillige_fenster` (Zeilen 374–381)

- **Klasse:** 4
- **Behauptung im Docstring (Zeilen 375–376):** „Allgemeinuntersuchung, Gesundheitsgespräch und erste Hebammenberatung haben dasselbe Fenster 14 bis 20.“
- **Tatsächliche Aussage im Lean-Code (Zeile 380):** `allgemeinmedizinisch.fenster = gesundheitsgespraech.fenster ∧ gesundheitsgespraech.fenster = hebamme1.fenster`
- **Warum fehlerhaft:** Das Theorem beweist nur die Gleichheit der drei Fenster untereinander, nicht aber, dass dieses Fenster tatsächlich `⟨14, 20⟩` ist.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 6, Klasse 4: 4

## Erledigung

Keine Funde der Klasse 1 oder 2. Klasse 3: Nr. 1 (Befund auf `g < 24` eingeschränkt), Nr. 2 (Docstrings von `kind_pflicht_bis_14_lebensmonat` und `kind_bis_62_lebensmonat` sagen jetzt, dass die Lebenswochen-Fenster ausgenommen sind), Nr. 4 (Befunde sagen, dass die Sätze je ein Datum rechnen), Nr. 5 (Docstring von `fall_abzug` nennt beide verneinten Wertungen), Nr. 6 (Antwort der Frage sagt, dass der Satz nur Zahl und Auswahl der Pflichtuntersuchungen zeigt). Nr. 3 (`kbgErfuellt` ohne Allsatz über `k6` bis `k9`): der Befund nennt `kindGenuegt_freiwillig` und das Beispiel, mehr behauptet er nicht; keine Änderung. Klasse 4: Nr. 1 bis 3 sind Definitionsentfaltungen und als „per Definition“ gekennzeichnet bzw. im Befund jetzt so genannt (Nr. 1); Nr. 4 (der Satz zeigt die Gleichheit der drei Fenster, der Docstring nennt 14 bis 20; der Wert steht im Kopfzitat) unverändert.
