import AustrianLawLean.FPG.Aufenthalt

/-!
# Verwaltungsstrafen bei rechtswidriger Einreise und rechtswidrigem Aufenthalt (§ 120 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 120 (`NOR40278272`). Eine Abfrage mit `--datum 2030-01-01` liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht. Die geltende Fassung stammt aus dem Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026);
für den Stichtag gibt es nur diese Fassung. Die Beträge stehen im Modell in Cent.

Zitate (gekürzt):
* **§ 120 Abs 1 FPG:** „Wer als Fremder nicht rechtmäßig in das Bundesgebiet einreist, begeht eine Verwaltungsübertretung und ist mit Geldstrafe von 100 Euro bis zu 1 000 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei Wochen, zu bestrafen. Wer wegen einer solchen Tat bereits einmal rechtskräftig bestraft wurde, ist mit Geldstrafe von 1 000 Euro bis zu 5 000 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu drei Wochen, zu bestrafen.“ […]
  „Die Verwaltungsübertretung gemäß erster Satz kann durch Organstrafverfügung gemäß § 50 VStG in der Höhe von bis zu 200 Euro geahndet werden.“
* **§ 120 Abs 1a FPG:** „Wer als Fremder sich nicht rechtmäßig im Bundesgebiet aufhält, begeht eine Verwaltungsübertretung und ist mit Geldstrafe von 500 Euro bis zu 2 500 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei Wochen, zu bestrafen. Wer wegen einer solchen Tat bereits einmal rechtskräftig bestraft wurde, ist mit Geldstrafe von 2 500 Euro bis zu 7 500 Euro oder mit Freiheitsstrafe bis zu vier Wochen zu bestrafen.“ […]
  „Die Verwaltungsübertretung gemäß erster Satz kann durch Organstrafverfügung gemäß § 50 VStG in der Höhe von 500 Euro geahndet werden.“
* **§ 120 Abs 1b FPG** (gekürzt): „Wer als Fremder aus von ihm zu vertretenden Gründen nicht unverzüglich seiner Pflicht zur Ausreise aus dem Bundesgebiet nachkommt, nachdem eine gegen ihn erlassene Rückkehrentscheidung rechtskräftig und durchsetzbar geworden ist, und ein Rückkehrberatungsgespräch gemäß § 52a Abs. 3 BFA-VG in Anspruch genommen oder bis zum Ablauf der Frist gemäß § 52a Abs. 6 BFA-VG aus von ihm zu vertretenden Gründen nicht in Anspruch genommen hat,
  begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis 15 000 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen.“
* **§ 120 Abs 1c FPG:** „Wer als Fremder 1. entgegen einem rechtskräftigen Einreiseverbot oder Aufenthaltsverbot unrechtmäßig in das Bundesgebiet einreist oder 2. sich nach einer aufgrund der Erlassung eines rechtskräftigen Einreiseverbots oder Aufenthaltsverbots erfolgten Ausreise trotz aufrechtem Einreiseverbot oder Aufenthaltsverbot unrechtmäßig im Bundesgebiet aufhält, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe von 5 000 bis 15 000 Euro oder mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen.“
* **§ 120 Abs 2 und 3 FPG** (gekürzt): Falsche Angaben, um sich einen rechtmäßigen Aufenthalt zu erschleichen (Abs 2), und Förderung der rechtswidrigen Einreise oder des unbefugten Aufenthalts (Abs 3): „… begeht eine Verwaltungsübertretung und ist mit Geldstrafe von 1 000 Euro bis zu 5 000 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu drei Wochen, zu bestrafen.“
* **§ 120 Abs 4 FPG:** „Wer eine Tat nach Abs. 2 oder 3 begeht, obwohl er wegen einer solchen Tat bereits einmal rechtskräftig bestraft wurde, ist mit Geldstrafe von 5 000 Euro bis zu 15 000 Euro oder mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen.“
* **§ 120 Abs 5 FPG:** „Eine Verwaltungsübertretung gemäß Abs. 1a, 1b und 1c Z 2 liegt nicht vor, 1. wenn die Ausreise nur in ein Land möglich wäre, in das eine Abschiebung unzulässig (§ 50) ist; 2. solange der Fremde geduldet ist (§ 46a), 3. im Fall des Aufenthalts eines begünstigten Drittstaatsangehörigen ohne Visum, 4. solange dem Fremden die persönliche Freiheit entzogen ist oder 5. während der Frist für die freiwillige Ausreise gemäß § 55.“
* **§ 120 Abs 6 FPG:** „Eine Bestrafung gemäß Abs. 1a schließt eine solche wegen der zugleich gemäß Abs. 1 begangenen Verwaltungsübertretung aus. Eine Bestrafung nach Abs. 1b schließt eine solche wegen der zugleich gemäß Abs. 1 und 1a begangenen Verwaltungsübertretung aus; eine Bestrafung nach Abs. 1c schließt eine solche wegen der zugleich gemäß Abs. 1 und 1a begangenen Verwaltungsübertretungen aus; eine Bestrafung nach Abs. 1c Z 2 schließt eine solche wegen der zugleich gemäß Abs. 1c Z 1 begangenen Verwaltungsübertretung aus.“
* **§ 120 Abs 7 FPG:** „Eine Verwaltungsübertretung nach Abs. 1 bis 1c liegt nicht vor, wenn der Fremde einen Antrag auf internationalen Schutz gestellt hat und ihm internationaler Schutz zuerkannt wurde. Während des Asylverfahrens ist das Verwaltungsstrafverfahren unterbrochen.“
* **§ 120 Abs 9 FPG:** „Nach Abs. 3 ist nicht strafbar, wer die Tat in Bezug auf seinen Ehegatten, seinen eingetragenen Partner, seine Kinder oder seine Eltern begeht.“
* **§ 120 Abs 10 FPG:** „Der Versuch in den Fällen der Abs. 1, Abs. 1c Z 1, Abs. 2 und 3 ist strafbar.“
* **§ 120 Abs 11 FPG** (Satz 1): „Wird einem Fremden während eines anhängigen Verwaltungsstrafverfahrens gemäß § 120 Abs. 1, 1a, 1b oder 1c internationaler Schutz zuerkannt, ein Aufenthaltstitel gemäß dem AsylG 2005 oder dem NAG rechtskräftig erteilt oder eine Dokumentation gemäß dem NAG ausgestellt, so ist dieses Verwaltungsstrafverfahren einzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §120" --gericht Vwgh --text` (die ersten zehn Rechtssätze).
* **VwGH Ro 2025/17/0003 (ECLI:AT:VWGH:2026:RO2025170003.J01):** „Ein rechtswidriger Aufenthalt kann nicht schon durch den Umstand der nicht rechtmäßigen Einreise verwirklicht werden, für den ein eigenständiger Verwaltungsstraftatbestand normiert ist.“ Das Modell trennt `Tat.einreise` und `Tat.aufenthalt`.
* **VwGH Ra 2024/17/0068 (ECLI:AT:VWGH:2025:RA2024170068.L02):** „Bei einem Ungehorsamsdelikt, wie im vorliegenden Fall einer Verwaltungsübertretung nach § 120 Abs. 1a FPG iVm § 31 Abs. 1 und Abs. 1a FPG, kommt es auf das Vorliegen eines Vorsatzes nicht an.“ Das Modell: Für `Tat.aufenthalt` gibt es keinen Parameter für Vorsatz.
* **VwGH Ra 2022/17/0189 (ECLI:AT:VWGH:2025:RA2022170189.L01, Stammrechtssatz):** „Die Frage, wohin der Fremde ausreist, um seinen unrechtmäßigen Aufenthalt zu beenden, ist für die Anwendbarkeit dieser Strafbestimmung nicht von Relevanz.“ Das Modell berücksichtigt den Zielstaat nur über Abs 5 Z 1 (`Sachverhalt.abschiebungUnzulaessig`).

## Modellannahmen (Lesart)

* **Der Rahmen ist eine Funktion von Tat und Rückfall.** Rechtsfolge ist der Strafrahmen (`Rahmen`: Geldstrafe von bis in Cent, Ersatzfreiheitsstrafe oder primäre Freiheitsstrafe in Tagen: eine Woche sind sieben Tage). Welche Strafe im Rahmen verhängt wird (Strafzumessung nach § 19 VStG), ist nicht modelliert. „Bereits einmal rechtskräftig bestraft“ (`rueckfall`) ist Parameter; ob es dieselbe Tat betrifft (Abs 1 „wegen einer solchen Tat“), prüft das Modell nicht.
* **Abs 1b hat keine Untergrenze.** „Geldstrafe bis 15 000 Euro“: Das Modell setzt die Untergrenze auf 0 Cent; die Mindeststrafe des VStG ist nicht modelliert.
* **Primäre und Ersatzfreiheitsstrafe.** „Im Fall ihrer Uneinbringlichkeit“ ist Ersatzfreiheitsstrafe (`ersatzfreiheitsstrafeTage`), „oder mit Freiheitsstrafe“ ist wahlweise primäre Freiheitsstrafe (`primaerTage`); das Modell gibt beide als Obergrenze an.
* **Abs 4 nimmt „wegen einer solchen Tat“ für Abs 2 und 3 zusammen.** Das Modell fragt nur, ob ein Rückfall vorliegt, nicht, ob die frühere Bestrafung nach Abs 2 oder Abs 3 erfolgte.
* **Abs 5 gilt für Abs 1a, 1b und 1c Z 2; Abs 7 für Abs 1 bis 1c; Abs 9 für Abs 3** (`ausschluss`); die Prüfreihenfolge ist Lesart und ändert am Ergebnis „strafbar oder nicht“ nichts.

## Befunde

* **Rückfall beginnt, wo die Grundtat endet (`rueckfall_beginnt_beim_hoechstbetrag`):** Die Untergrenze der Geldstrafe im Rückfall ist die Obergrenze der Grundtat (Abs 1, 1a, 2 bis 4: 1 000, 2 500, 5 000 Euro).
* **Organstrafverfügung 500 Euro für den Aufenthalt (`organ_aufenthalt_ist_mindeststrafe`):** genau die Mindeststrafe; bei der Einreise bis 200 Euro (`organ_einreise_bis_200`).
* **Duldung und Ausreisefrist schließen den Tatbestand aus (`geduldet_keine_uebertretung_1a`, `ausreisefrist_keine_uebertretung`):** Anschluss `FPG.Aufenthalt`: Nach § 31 Abs 1a gelten Geduldete und Fristberechtigte als nicht rechtmäßig aufhältig, aber § 120 Abs 5 nimmt sie von Abs 1a aus.
* **Konsumtion (`aufenthalt_konsumiert_einreise`, `abs1c_z2_konsumiert_z1`):** Wer wegen unrechtmäßigen Aufenthalts bestraft wird, wird nicht zugleich wegen der unrechtmäßigen Einreise bestraft.
* **Versuch (`versuch_strafbar_nur_bei`):** strafbar bei Abs 1, 1c Z 1, 2 und 3, nicht bei Abs 1a, 1b und 1c Z 2.
* **Angehörige (`angehoeriger_nicht_strafbar_nach_abs3`):** Wer einem Ehegatten, eingetragenen Partner, Kind oder Elternteil hilft, ist nach Abs 3 nicht strafbar.

## Nicht modelliert

* Die Tatbestandsmerkmale selbst (rechtswidrige Einreise, Abs 1b: Rückkehrberatung nach § 52a BFA-VG, Abs 2 und 3: Wissentlichkeit, Vorsatz), die Strafzumessung, die Verjährung (§ 31 VStG), Abs 8 (Anstiftung und Beihilfe des Begünstigten), die Unterbrechung während des Asylverfahrens (Abs 7 Satz 2), die Einstellung nach Abs 11 (Schutz oder Titel während des Verfahrens; nur Abs 7 mit zuerkanntem Schutz steht im Modell, als `schutzZuerkannt`), der Tatort (Abs 1 und folgende) und das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.Strafen

open AustrianLawLean.FPG.Aufenthalt

/-- Die Tatbestände des § 120 FPG. -/
inductive Tat where
  /-- Abs 1: nicht rechtmäßige Einreise. -/
  | einreise
  /-- Abs 1a: nicht rechtmäßiger Aufenthalt. -/
  | aufenthalt
  /-- Abs 1b: Nichtbefolgen der Ausreisepflicht nach durchsetzbarer Rückkehrentscheidung. -/
  | ausreisepflicht
  /-- Abs 1c Z 1: Einreise entgegen einem Einreise- oder Aufenthaltsverbot. -/
  | verbotEinreise
  /-- Abs 1c Z 2: unrechtmäßiger Aufenthalt trotz aufrechtem Verbot nach der Ausreise. -/
  | verbotAufenthalt
  /-- Abs 2: wissentlich falsche Angaben. -/
  | falscheAngaben
  /-- Abs 3: Förderung der rechtswidrigen Einreise oder des unbefugten Aufenthalts. -/
  | foerderung
  deriving DecidableEq, Repr

/-- Der Strafrahmen. Beträge in Cent, Freiheitsstrafen in Tagen. -/
structure Rahmen where
  geldMin : Nat
  geldMax : Nat
  /-- Ersatzfreiheitsstrafe im Fall der Uneinbringlichkeit: bis zu so vielen Tagen. -/
  ersatzfreiheitsstrafeTage : Option Nat
  /-- Primäre Freiheitsstrafe (wahlweise): bis zu so vielen Tagen. -/
  primaerTage : Option Nat
  deriving DecidableEq, Repr

/-- Der Strafrahmen je Tat; `rueckfall`: bereits einmal rechtskräftig bestraft. Abs 1b und 1c kennen keine Steigerung. -/
def rahmen : Tat → Bool → Rahmen
  | .einreise, false => ⟨10000, 100000, some 14, none⟩
  | .einreise, true => ⟨100000, 500000, some 21, none⟩
  | .aufenthalt, false => ⟨50000, 250000, some 14, none⟩
  | .aufenthalt, true => ⟨250000, 750000, none, some 28⟩
  | .ausreisepflicht, _ => ⟨0, 1500000, some 42, none⟩
  | .verbotEinreise, _ => ⟨500000, 1500000, none, some 42⟩
  | .verbotAufenthalt, _ => ⟨500000, 1500000, none, some 42⟩
  | .falscheAngaben, false => ⟨100000, 500000, some 21, none⟩
  | .falscheAngaben, true => ⟨500000, 1500000, none, some 42⟩
  | .foerderung, false => ⟨100000, 500000, some 21, none⟩
  | .foerderung, true => ⟨500000, 1500000, none, some 42⟩

/-- Die Geldstrafe liegt im Rahmen. -/
def geldImRahmen (r : Rahmen) (cent : Nat) : Bool := decide (r.geldMin ≤ cent ∧ cent ≤ r.geldMax)

/-- Bei den Tatbeständen mit Steigerung beginnt der Rückfallrahmen beim Höchstbetrag der Grundtat. -/
theorem rueckfall_beginnt_beim_hoechstbetrag (t : Tat) (h : t = .einreise ∨ t = .aufenthalt ∨ t = .falscheAngaben ∨ t = .foerderung) :
    (rahmen t true).geldMin = (rahmen t false).geldMax := by
  rcases h with h | h | h | h <;> subst h <;> decide

/-- Der Rückfall erhöht nie die Untergrenze über die Obergrenze: Der Rahmen ist stets nicht leer. -/
theorem rahmen_nicht_leer (t : Tat) (r : Bool) : (rahmen t r).geldMin ≤ (rahmen t r).geldMax := by
  cases t <;> cases r <;> decide

/-! ## Organstrafverfügung -/

/-- Abs 1: bis 200 Euro; Abs 1a: genau 500 Euro; sonst nicht vorgesehen. Beträge in Cent. -/
def organstrafverfuegung (t : Tat) (cent : Nat) : Bool :=
  match t with
  | .einreise => decide (cent ≤ 20000)
  | .aufenthalt => decide (cent = 50000)
  | _ => false

theorem organ_aufenthalt_ist_mindeststrafe : organstrafverfuegung .aufenthalt (rahmen .aufenthalt false).geldMin = true := by decide

theorem organ_einreise_bis_200 : organstrafverfuegung .einreise 20000 = true ∧ organstrafverfuegung .einreise 20001 = false := by decide

/-- Für Abs 1b, 1c, 2, 3 gibt es keine Organstrafverfügung. -/
theorem organ_sonst_nie (t : Tat) (h : t ≠ .einreise ∧ t ≠ .aufenthalt) (c : Nat) : organstrafverfuegung t c = false := by
  cases t <;> simp_all [organstrafverfuegung]

/-! ## Ausschlüsse (Abs 5, 7, 9) und Versuch (Abs 10) -/

/-- Warum keine Verwaltungsübertretung vorliegt. -/
inductive Ausschluss where
  /-- Abs 5 Z 1: Ausreise nur in ein Land möglich, in das die Abschiebung unzulässig ist (§ 50). -/
  | abschiebungUnzulaessig
  /-- Abs 5 Z 2: geduldet (§ 46a). -/
  | geduldet
  /-- Abs 5 Z 3: Aufenthalt eines begünstigten Drittstaatsangehörigen ohne Visum. -/
  | beguenstigtOhneVisum
  /-- Abs 5 Z 4: persönliche Freiheit entzogen. -/
  | freiheitsentzug
  /-- Abs 5 Z 5: während der Frist für die freiwillige Ausreise (§ 55). -/
  | ausreisefrist
  /-- Abs 7: internationaler Schutz zuerkannt. -/
  | schutzZuerkannt
  /-- Abs 9: Tat nach Abs 3 gegenüber Ehegatten, eingetragenem Partner, Kind oder Elternteil. -/
  | angehoeriger
  deriving DecidableEq, Repr

/-- Die Rechtsfolge: nicht strafbar mit Grund, oder strafbar im Rahmen. -/
inductive Ergebnis where
  | keineUebertretung (grund : Ausschluss)
  | strafbar (rahmen : Rahmen)
  deriving DecidableEq, Repr

/-- Der Sachverhalt: Die Tat selbst (die Tatbestandsmerkmale) wird vorausgesetzt. -/
structure Sachverhalt where
  tat : Tat
  /-- Bereits einmal rechtskräftig bestraft (Rückfall). -/
  rueckfall : Bool
  /-- Abs 5 Z 1. -/
  abschiebungUnzulaessig : Bool
  /-- Abs 5 Z 2. -/
  geduldet : Bool
  /-- Abs 5 Z 3. -/
  beguenstigtOhneVisum : Bool
  /-- Abs 5 Z 4. -/
  freiheitsentzug : Bool
  /-- Abs 5 Z 5. -/
  ausreisefrist : Bool
  /-- Abs 7: Antrag auf internationalen Schutz gestellt und Schutz zuerkannt. -/
  schutzZuerkannt : Bool
  /-- Abs 9: Tat in Bezug auf Ehegatten, eingetragenen Partner, Kinder oder Eltern. -/
  angehoeriger : Bool

/-- Abs 5 gilt für Abs 1a, 1b und 1c Z 2. -/
def abs5Gilt : Tat → Bool
  | .aufenthalt => true
  | .ausreisepflicht => true
  | .verbotAufenthalt => true
  | _ => false

/-- Abs 7 gilt für Abs 1 bis 1c. -/
def abs7Gilt : Tat → Bool
  | .einreise => true
  | .aufenthalt => true
  | .ausreisepflicht => true
  | .verbotEinreise => true
  | .verbotAufenthalt => true
  | _ => false

/-- Der erste einschlägige Ausschluss, falls einer vorliegt. -/
def ausschluss (s : Sachverhalt) : Option Ausschluss :=
  if abs7Gilt s.tat && s.schutzZuerkannt then some .schutzZuerkannt
  else if s.tat = .foerderung && s.angehoeriger then some .angehoeriger
  else if abs5Gilt s.tat && s.abschiebungUnzulaessig then some .abschiebungUnzulaessig
  else if abs5Gilt s.tat && s.geduldet then some .geduldet
  else if abs5Gilt s.tat && s.beguenstigtOhneVisum then some .beguenstigtOhneVisum
  else if abs5Gilt s.tat && s.freiheitsentzug then some .freiheitsentzug
  else if abs5Gilt s.tat && s.ausreisefrist then some .ausreisefrist
  else none

/-- Der Ausgang: Ausschluss oder Rahmen. -/
def ergebnis (s : Sachverhalt) : Ergebnis :=
  match ausschluss s with
  | some g => .keineUebertretung g
  | none => .strafbar (rahmen s.tat s.rueckfall)

/-- Abs 10: Versuch strafbar bei Abs 1, 1c Z 1, 2 und 3. -/
def versuchStrafbar : Tat → Bool
  | .einreise => true
  | .verbotEinreise => true
  | .falscheAngaben => true
  | .foerderung => true
  | _ => false

theorem versuch_strafbar_nur_bei (t : Tat) : versuchStrafbar t = true ↔ (t = .einreise ∨ t = .verbotEinreise ∨ t = .falscheAngaben ∨ t = .foerderung) := by
  cases t <;> simp [versuchStrafbar]

/-- Abs 5 Z 2: Wer geduldet ist, begeht keine Übertretung nach Abs 1a. -/
theorem geduldet_keine_uebertretung_1a (s : Sachverhalt) (ht : s.tat = .aufenthalt) (hg : s.geduldet = true) (hs : s.schutzZuerkannt = false)
    (ha : s.abschiebungUnzulaessig = false) : ergebnis s = .keineUebertretung .geduldet := by
  simp [ergebnis, ausschluss, ht, hg, hs, ha, abs5Gilt, abs7Gilt]

/-- Abs 5 Z 5: Während der Frist für die freiwillige Ausreise keine Übertretung nach Abs 1a. -/
theorem ausreisefrist_keine_uebertretung (s : Sachverhalt) (ht : s.tat = .aufenthalt) (hf : s.ausreisefrist = true) (hs : s.schutzZuerkannt = false)
    (ha : s.abschiebungUnzulaessig = false) (hg : s.geduldet = false) (hb : s.beguenstigtOhneVisum = false) (hq : s.freiheitsentzug = false) :
    ergebnis s = .keineUebertretung .ausreisefrist := by
  simp [ergebnis, ausschluss, ht, hf, hs, ha, hg, hb, hq, abs5Gilt, abs7Gilt]

/-- Abs 9: Die Förderung nach Abs 3 gegenüber Angehörigen ist nicht strafbar. -/
theorem angehoeriger_nicht_strafbar_nach_abs3 (s : Sachverhalt) (ht : s.tat = .foerderung) (hs : s.schutzZuerkannt = false)
    (ha : s.angehoeriger = true) : ergebnis s = .keineUebertretung .angehoeriger := by
  simp [ergebnis, ausschluss, ht, ha, hs, abs7Gilt]

/-- Abs 7: Mit zuerkanntem Schutz liegt eine Übertretung nach Abs 1 bis 1c nicht vor. -/
theorem schutz_keine_uebertretung (s : Sachverhalt) (h7 : abs7Gilt s.tat = true) (hs : s.schutzZuerkannt = true) :
    ergebnis s = .keineUebertretung .schutzZuerkannt := by
  simp [ergebnis, ausschluss, h7, hs]

/-- Anschluss `FPG.Aufenthalt`: Wer nur geduldet ist, hat keinen rechtmäßigen Aufenthalt (§ 31 Abs 1a Z 3), und doch keine Übertretung (§ 120 Abs 5 Z 2). -/
theorem geduldet_nicht_rechtmaessig_aber_straffrei (l : Lage) (h : rechtmaessig l = false) :
    nichtRechtmaessig { l with geduldet := true } = true ∧
    ergebnis ⟨.aufenthalt, false, false, true, false, false, false, false, false⟩ = .keineUebertretung .geduldet :=
  ⟨geduldet_allein_nicht_rechtmaessig l h, by decide⟩

/-! ## Konsumtion (Abs 6) -/

/-- `a` schließt die Bestrafung wegen `b` aus, wenn beide zugleich begangen wurden (Abs 6). -/
def schliesstAus : Tat → Tat → Bool
  | .aufenthalt, .einreise => true
  | .ausreisepflicht, .einreise => true
  | .ausreisepflicht, .aufenthalt => true
  | .verbotEinreise, .einreise => true
  | .verbotEinreise, .aufenthalt => true
  | .verbotAufenthalt, .einreise => true
  | .verbotAufenthalt, .aufenthalt => true
  | .verbotAufenthalt, .verbotEinreise => true
  | _, _ => false

/-- Bei zugleich begangenen Taten bleibt `t` nur strafbar, wenn keine der anderen es ausschließt. -/
def bleibtStrafbar (taten : List Tat) (t : Tat) : Bool := !taten.any (fun a => schliesstAus a t)

theorem aufenthalt_konsumiert_einreise : bleibtStrafbar [.einreise, .aufenthalt] .einreise = false := by decide

theorem abs1c_z2_konsumiert_z1 : bleibtStrafbar [.verbotEinreise, .verbotAufenthalt] .verbotEinreise = false := by decide

/-- Bei zwei Taten, die sich nicht ausschließen, werden beide bestraft: Abs 1b neben Abs 1c Z 1. -/
theorem ausreisepflicht_neben_verbot : bleibtStrafbar [.ausreisepflicht, .verbotEinreise] .ausreisepflicht = true ∧
    bleibtStrafbar [.ausreisepflicht, .verbotEinreise] .verbotEinreise = true := by decide

/-- Keine Tat schließt sich selbst aus. -/
theorem nicht_selbst (t : Tat) : schliesstAus t t = false := by
  cases t <;> rfl

/-! ## Beispiele (Nicht-Leerheit: Ausgänge) -/

def s0 : Sachverhalt := ⟨.aufenthalt, false, false, false, false, false, false, false, false⟩

example : ergebnis s0 = .strafbar ⟨50000, 250000, some 14, none⟩ := by decide
example : ergebnis { s0 with rueckfall := true } = .strafbar ⟨250000, 750000, none, some 28⟩ := by decide
example : ergebnis { s0 with freiheitsentzug := true } = .keineUebertretung .freiheitsentzug := by decide
example : ergebnis { s0 with abschiebungUnzulaessig := true } = .keineUebertretung .abschiebungUnzulaessig := by decide
example : ergebnis { s0 with beguenstigtOhneVisum := true } = .keineUebertretung .beguenstigtOhneVisum := by decide
example : ergebnis { s0 with schutzZuerkannt := true } = .keineUebertretung .schutzZuerkannt := by decide
example : ergebnis { s0 with tat := .foerderung } = .strafbar ⟨100000, 500000, some 21, none⟩ := by decide
example : ergebnis { s0 with tat := .foerderung, angehoeriger := true } = .keineUebertretung .angehoeriger := by decide
example : geldImRahmen (rahmen .aufenthalt false) 50000 = true ∧ geldImRahmen (rahmen .aufenthalt false) 49999 = false := by decide

end AustrianLawLean.FPG.Strafen
