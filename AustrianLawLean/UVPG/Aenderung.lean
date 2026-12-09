import AustrianLawLean.UVPG.Abfallanlagen

/-!
# UVP-G 2000: Änderung bestehender Vorhaben (§ 3a Abs 1 Z 1, Abs 2, 3, 4, 5)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umweltverträglichkeitsprüfungsgesetz 2000 (UVP-G 2000, Gesetzesnummer 10010767) § 3a (`NOR40209015`). Eine kundgemachte künftige Fassung ab 1. Jänner 2027 gibt es nicht
(Abfrage mit `--datum 2031-01-01`); beide Fassungen sind gleich.

Zitate:
* **§ 3a Abs 1 Z 1 UVP-G:** „Änderungen von Vorhaben, 1. die eine Kapazitätsausweitung von mindestens 100% des in Spalte 1 oder 2 des Anhanges 1 festgelegten Schwellenwertes, sofern ein solcher festgelegt wurde, erreichen, sind einer Umweltverträglichkeitsprüfung zu unterziehen; dies gilt nicht für Schwellenwerte in spezifischen Änderungstatbeständen;“
* **§ 3a Abs 2 UVP-G:** „Für Änderungen sonstiger in Spalte 1 des Anhanges 1 angeführten Vorhaben ist eine Umweltverträglichkeitsprüfung durchzuführen, wenn 1. der Schwellenwert in Spalte 1 durch die bestehende Anlage bereits erreicht ist oder bei Verwirklichung der Änderung erreicht wird und durch die Änderung eine Kapazitätsausweitung von mindestens 50% dieses Schwellenwertes erfolgt oder 2. eine Kapazitätsausweitung von mindestens 50% der bisher genehmigten Kapazität des Vorhabens erfolgt, falls in Spalte 1 des Anhanges 1 kein Schwellenwert angeführt ist, und die Behörde im Einzelfall feststellt, dass durch die Änderung mit erheblichen schädlichen, belästigenden oder belastenden Auswirkungen auf die Umwelt im Sinne des § 1 Abs. 1 Z 1 zu rechnen ist.“
* **§ 3a Abs 3 UVP-G:** „Für Änderungen sonstiger in Spalte 2 oder 3 des Anhanges 1 angeführten Vorhaben ist eine Umweltverträglichkeitsprüfung nach dem vereinfachten Verfahren durchzuführen, wenn 1. der in Spalte 2 oder 3 festgelegte Schwellenwert durch die bestehende Anlage bereits erreicht ist oder durch die Änderung erreicht wird und durch die Änderung eine Kapazitätsausweitung von mindestens 50% dieses Schwellenwertes erfolgt oder 2. eine Kapazitätsausweitung von mindestens 50% der bisher genehmigten Kapazität des Vorhabens erfolgt, falls in Spalte 2 oder 3 kein Schwellenwert festgelegt ist, und die Behörde im Einzelfall feststellt, dass durch die Änderung mit erheblichen schädlichen, belästigenden oder belastenden Auswirkungen auf die Umwelt im Sinne des § 1 Abs. 1 Z 1 zu rechnen ist.“
* **§ 3a Abs 4 UVP-G (Satz 3):** „Die Einzelfallprüfung gemäß Abs. 1 Z 2, Abs. 2, 3 und 6 entfällt, wenn der Projektwerber/die Projektwerberin die Durchführung einer Umweltverträglichkeitsprüfung beantragt.“
* **§ 3a Abs 5 UVP-G:** „Soweit nicht eine abweichende Regelung in Anhang 1 getroffen wurde, ist für die Beurteilung der UVP-Pflicht eines Änderungsprojektes gemäß Abs. 1 Z 2 sowie Abs. 2 und 3 die Summe der Kapazitäten, die innerhalb der letzten fünf Jahre genehmigt wurden einschließlich der beantragten Kapazitätsausweitung heranzuziehen, wobei die beantragte Änderung eine Kapazitätsausweitung von mindestens 25% des Schwellenwertes oder, wenn kein Schwellenwert festgelegt ist, der bisher genehmigten Kapazität erreichen muss.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ro 2025/03/0023, 17. 12. 2025, Rechtssatz `J01`** (UVPG 2000 Anh1 Z12 lit a, § 3a Abs 1 Z 2): „Liegt eine Neuerschließung eines Gletscherschigebietes nach Anhang 1 Z 12 lit. a UVP-G 2000 vor, ist jedenfalls eine UVP durchzuführen. Dagegen ist bei der Änderung bzw. Erweiterung eines Gletscherschigebietes gemäß § 3a Abs. 1 Z 2 UVP-G 2000 nur dann eine UVP erforderlich, wenn im Rahmen einer Einzelfallprüfung festgestellt wird, dass durch die Änderung mit erheblichen schädlichen, belästigenden oder belastenden Auswirkungen auf die Umwelt zu rechnen ist.“ Der Rechtssatz betrifft § 3a Abs 1 Z 2 und das Gletscherschigebiet (Anhang 1 Z 12). Die Übertragung auf die Schwellen des § 3a Abs 2 und 3 (nur Prüfung statt jedenfalls UVP) ist eine **Analogie** des Modells, kein Satz des Rechtssatzes; das Modell gibt für diese Änderungen deshalb nur die Prüfung (`einzelfallDannUvp`, `einzelfallDannVereinfacht`) aus, nicht die UVP.
* **VwGH Ra 2024/04/0428, 27. 4. 2026, Rechtssatz `L04`** (UVPG 2000 § 3 Abs 7, § 3a): „Eine rechtskräftige Feststellung nach § 3 Abs. 7 UVP-G 2000 erzeugt Bindung für alle relevanten Verfahren“. Die Bindung der Feststellung steht in `UVPG.Verfahren`.

## Befunde

* **Ein einziger Schritt von 100 % ist eine UVP, 50 % nur eine Prüfung (`ausweitung_100_prozent`, `ausweitung_50_prozent`):** Erreicht die beantragte Ausweitung allein die Schwelle (Spalte 1 oder 2), ist die UVP ohne Einzelfallprüfung durchzuführen (Spalte 1: UVP, Spalte 2: vereinfachtes Verfahren). Ab 50 % der Schwelle ist nur eine Einzelfallprüfung vorgesehen. Bei Spalte 3 nennt § 3a Abs 1 Z 1 die 100-%-Regel nicht (nur „Spalte 1 oder 2“): Dort gibt es auch bei einer Ausweitung um 100 % nur die Einzelfallprüfung (`spalte3_keine_100_prozent_regel`).
* **Die Summe der letzten fünf Jahre (`fuenf_jahre_summe`):** Frühere Ausweitungen innerhalb von fünf Jahren zählen für die 50-%-Grenze mit, die beantragte Änderung muss aber für sich mindestens 25 % erreichen (`unter_viertel_keine_pflicht`).
* **Ohne Kapazitätsausweitung keine Pflicht (`ohne_ausweitung_keine_pflicht`).**

**Annahmen:** (1) Der Tatbestand nach Anhang 1 und die Spalte, der Schwellenwert, die bestehende Kapazität und die genehmigten Ausweitungen der letzten fünf Jahre sind Eingaben; „innerhalb der letzten fünf Jahre“ ist die Eingabe `fruehere` (Fristrechnung nicht modelliert). (2) Für die Frage, ob der Schwellenwert durch die bestehende Anlage bereits erreicht ist oder bei Verwirklichung der Änderung erreicht wird, wird `bestand + beantragt` verglichen; `bestand` ist die Kapazität vor der beantragten Änderung einschließlich der früheren Ausweitungen. (3) Die 50-%- und 25-%-Grenzen werden mit ganzen Zahlen durch Multiplikation geprüft (`2 * Ausweitung ≥ Basis`, `4 * beantragt ≥ Basis`); eine Rundung entsteht nicht. (4) Die Basis für die Grenzen ist der Schwellenwert, sonst die bisher genehmigte Kapazität (`bestand`). (5) Ob die Einzelfallprüfung zu erheblichen Auswirkungen führt, entscheidet die Behörde (offen). (6) Zu Spalte 3 gelten zusätzlich die besonderen Voraussetzungen des Gebiets (siehe `UVPG.Abfallanlagen`); hier eingegeben. (7) **Der Nachsatz gilt für beide Ziffern (Wortlaut, geprüft am RIS-Dokument `NOR40209015`):** Der Nachsatz „und die Behörde im Einzelfall feststellt, dass durch die Änderung mit erheblichen schädlichen, belästigenden oder belastenden Auswirkungen auf die Umwelt im Sinne des § 1 Abs. 1 Z 1 zu rechnen ist.“ steht in Abs 2 und in Abs 3 nicht in der Z 2, sondern als eigener Schlussteil (im RIS-HTML ein eigener Block „SchlussteilE0“ hinter Z 1 und Z 2); die Textausgabe von `tools/ris.py` gibt Schlussteile ohne Absatz aus und rückt ihn optisch an Z 2 heran. Der Nachsatz gehört damit zu Z 1 und Z 2, und § 3a Abs 4 Satz 3 bestätigt es: „Die Einzelfallprüfung gemäß Abs. 1 Z 2, Abs. 2, 3 und 6 entfällt, wenn der Projektwerber/die Projektwerberin die Durchführung einer Umweltverträglichkeitsprüfung beantragt.“ (die Einzelfallprüfung gilt für den ganzen Abs 2 und 3). Das Modell liest richtig: Einzelfallprüfung auch bei erreichtem Schwellenwert und mindestens 50 % Ausweitung (Z 1). Ein Ministerialentwurf (138/ME XXVIII. GP, nicht kundgemacht) formuliert Abs 2 neu und stellt den Nachsatz wieder hinter beide Ziffern; das ist nicht Rechtslage. Eine Entscheidung dazu wurde nicht gefunden (VwGH-Rechtssätze zu § 3a gelesen: keiner zu Abs 2 Z 1).

## Nicht modelliert

* Spezifische Änderungstatbestände des Anhangs 1 (§ 3a Abs 1 Z 2: Einzelfallprüfung ab dem im Anhang angeführten Wert, bei den Abfallanlagen Z 1 lit d: Änderung von thermisch oder chemisch behandelnden Anlagen für gefährliche Abfälle bis 10 000 t/a bei Ausweitung um mindestens 5 000 t/a; Berechnungsgrundlage bei Deponien für gefährliche Abfälle ist das bescheidmäßig genehmigte Gesamtvolumen), die Kumulierung bei Änderungen (§ 3a Abs 6, Rechenregel wie `UVPG.Abfallanlagen.kumulierung` mit 25 % der Schwelle), die Umfassung des bereits genehmigten Vorhabens (§ 3a Abs 7), „abweichende Regelung in Anhang 1“ (Abs 5 Anfang).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UVPG.Aenderung

/-- Die Spalte des Anhangs 1, in der das Vorhaben angeführt ist (Spalte 1: UVP; Spalte 2 und 3: vereinfachtes Verfahren). Spalte 3 ist von Spalte 2 getrennt, weil § 3a Abs 1 Z 1 (100 % des Schwellenwerts) nur „Spalte 1 oder 2“ nennt. -/
inductive Spalte where
  /-- Spalte 1: UVP. -/
  | eins
  /-- Spalte 2: UVP im vereinfachten Verfahren. -/
  | zwei
  /-- Spalte 3: schutzwürdige Gebiete, vereinfachtes Verfahren nach Einzelfallprüfung. -/
  | drei
  deriving DecidableEq, Repr

/-- Rechtsfolge bei der Änderung eines Vorhabens. -/
inductive Folge where
  /-- UVP (Spalte 1) ohne Einzelfallprüfung. -/
  | uvp
  /-- UVP im vereinfachten Verfahren (Spalte 2 und 3) ohne Einzelfallprüfung. -/
  | uvpVereinfacht
  /-- Einzelfallprüfung; bei erheblichen Auswirkungen UVP (Spalte 1). -/
  | einzelfallDannUvp
  /-- Einzelfallprüfung; bei erheblichen Auswirkungen UVP im vereinfachten Verfahren (Spalte 2 und 3). -/
  | einzelfallDannVereinfacht
  /-- Keine UVP und keine Einzelfallprüfung nach § 3a Abs 1 Z 1, 2 und 3. -/
  | keineUvp
  deriving DecidableEq, Repr

/-- Die UVP-Folge der Spalte. -/
def Spalte.uvpFolge : Spalte → Folge
  | .eins => .uvp
  | .zwei => .uvpVereinfacht
  | .drei => .uvpVereinfacht

/-- Die Einzelfallprüfung der Spalte. -/
def Spalte.einzelfall : Spalte → Folge
  | .eins => .einzelfallDannUvp
  | .zwei => .einzelfallDannVereinfacht
  | .drei => .einzelfallDannVereinfacht

/-- § 3a Abs 1 Z 1, Abs 2 bis 5: `schwelle` ist der Schwellenwert des Anhangs (`none`: keiner festgelegt), `bestand` die bisher genehmigte Kapazität, `fruehere` die in den letzten fünf Jahren genehmigten Ausweitungen, `beantragt` die beantragte Ausweitung, alle in derselben Einheit; antragUvp: Der Projektwerber beantragt die UVP (§ 3a Abs 4). -/
def aenderung (s : Spalte) (schwelle : Option Nat) (bestand fruehere beantragt : Nat) (antragUvp : Bool) : Folge :=
  match schwelle with
  | some sw =>
      if sw ≤ beantragt && !(sw == 0) && !(s == .drei) then s.uvpFolge
      else if sw ≤ bestand + beantragt && sw ≤ 2 * (fruehere + beantragt) && sw ≤ 4 * beantragt && !(sw == 0) then
        (if antragUvp then s.uvpFolge else s.einzelfall)
      else .keineUvp
  | none =>
      if bestand ≤ 2 * (fruehere + beantragt) && bestand ≤ 4 * beantragt && !(bestand == 0) then
        (if antragUvp then s.uvpFolge else s.einzelfall)
      else .keineUvp

/-- Ab 100 % der Schwelle als beantragte Ausweitung: UVP ohne Einzelfallprüfung (Schwelle 35 000, beantragt 35 000; Spalte 2 vereinfacht); mit einer Tonne weniger bleibt es bei der Einzelfallprüfung (bei bestehender Kapazität 20 000). -/
theorem ausweitung_100_prozent :
    aenderung .eins (some 35000) 20000 0 35000 false = .uvp ∧
    aenderung .zwei (some 200000) 0 0 200000 false = .uvpVereinfacht ∧
    aenderung .eins (some 35000) 20000 0 34999 false = .einzelfallDannUvp := by
  decide

/-- Spalte 3: Auch eine Ausweitung um 100 % des Schwellenwerts ist keine UVP ohne Prüfung (§ 3a Abs 1 Z 1 nennt nur Spalte 1 oder 2); es bleibt bei der Einzelfallprüfung nach Abs 3 (Schwelle 250 000, bestehende Kapazität 0, beantragt 250 000). -/
theorem spalte3_keine_100_prozent_regel :
    aenderung .drei (some 250000) 0 0 250000 false = .einzelfallDannVereinfacht ∧
    aenderung .zwei (some 250000) 0 0 250000 false = .uvpVereinfacht ∧
    aenderung .drei (some 250000) 0 0 250000 true = .uvpVereinfacht := by
  decide

/-- Bei 50 % der Schwelle (17 500 von 35 000) und bestehender Kapazität ab 17 500 nur Einzelfallprüfung; bei 17 499 keine Pflicht. -/
theorem ausweitung_50_prozent :
    aenderung .eins (some 35000) 17500 0 17500 false = .einzelfallDannUvp ∧
    aenderung .eins (some 35000) 17500 0 17499 false = .keineUvp ∧
    aenderung .zwei (some 200000) 150000 0 100000 false = .einzelfallDannVereinfacht ∧
    aenderung .eins (some 35000) 17500 0 17500 true = .uvp := by
  decide

/-- Die Summe der letzten fünf Jahre: Frühere Ausweitungen von 10 000 und eine beantragte von 8 750 (genau 25 % der Schwelle 35 000) ergeben 18 750 ≥ 17 500, also Einzelfallprüfung; die beantragte Ausweitung von 8 749 reicht nicht. -/
theorem fuenf_jahre_summe :
    aenderung .eins (some 35000) 30000 10000 8750 false = .einzelfallDannUvp ∧
    aenderung .eins (some 35000) 30000 10000 8749 false = .keineUvp := by
  decide

/-- Beträgt die beantragte Ausweitung weniger als 25 % der Basis, gibt es keine Pflicht nach Abs 2 oder 3, egal wie viel früher ausgeweitet wurde (mit Schwelle und ohne Schwelle). -/
theorem unter_viertel_keine_pflicht (s : Spalte) (sw bestand fruehere beantragt : Nat) (a : Bool)
    (h : 4 * beantragt < sw) (h0 : 0 < sw) :
    aenderung s (some sw) bestand fruehere beantragt a = .keineUvp := by
  have h1 : ¬ sw ≤ beantragt := by omega
  have h2 : ¬ sw ≤ 4 * beantragt := by omega
  simp [aenderung, h1, h2]

/-- Ohne Kapazitätsausweitung keine Pflicht (bei Schwelle `sw > 0`). -/
theorem ohne_ausweitung_keine_pflicht (s : Spalte) (sw bestand : Nat) (a : Bool) (h0 : 0 < sw) :
    aenderung s (some sw) bestand 0 0 a = .keineUvp := by
  have h1 : ¬ sw ≤ 0 := by omega
  simp [aenderung, h1]

/-- Der Antrag des Projektwerbers ersetzt die Einzelfallprüfung durch die UVP (nur dort, wo eine Einzelfallprüfung vorgesehen war). -/
theorem antrag_ersetzt_einzelfall :
    aenderung .zwei (some 200000) 150000 0 100000 true = .uvpVereinfacht ∧
    aenderung .zwei (some 200000) 150000 0 100000 false = .einzelfallDannVereinfacht := by
  decide

/-- Ohne festgelegte Schwelle: Basis ist die bisher genehmigte Kapazität (50 % davon als Ausweitung, mindestens 25 % davon in der beantragten Änderung). Bestand 10 000, beantragt 5 000: Einzelfallprüfung; 4 999: keine Pflicht. -/
theorem ohne_schwelle_beispiele :
    aenderung .zwei none 10000 0 5000 false = .einzelfallDannVereinfacht ∧
    aenderung .zwei none 10000 0 4999 false = .keineUvp ∧
    aenderung .eins none 10000 2500 2499 false = .keineUvp ∧
    aenderung .eins none 10000 3000 2500 false = .einzelfallDannUvp := by
  decide

end AustrianLawLean.UVPG.Aenderung
