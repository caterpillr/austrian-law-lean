import AustrianLawLean.UbG.Kontrolle

/-!
# Weitere Unterbringung: Fristen, Gutachten und Mitteilung des Abteilungsleiters (§ 30 UbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Unterbringungsgesetz (UbG, Gesetzesnummer 10002936): § 30 (`NOR40245866`). Der Paragraph lautet auch in der Fassung vom
1. Jänner 2030 gleich (`--datum 2030-01-01`); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 30 Abs 1 UbG:** „Wird die Unterbringung nicht spätestens mit Ablauf der festgesetzten Frist aufgehoben, so hat das Gericht erneut, erforderlichenfalls auch mehrmals, über die Zulässigkeit
  der Unterbringung zu entscheiden. Die Frist, für die eine weitere Unterbringung für zulässig erklärt wird, darf jeweils sechs Monate nicht übersteigen.“
* **§ 30 Abs 2 UbG:** „Über ein Jahr hinaus darf eine weitere Unterbringung nur für zulässig erklärt werden, wenn dies auf Grund der übereinstimmenden Gutachten zweier Sachverständiger (§ 19 Abs. 3),
  die tunlichst im bisherigen Verfahren noch nicht herangezogen worden sind, aus besonderen medizinischen Gründen erforderlich ist. In diesem Fall darf die Unterbringung jeweils für längstens ein
  Jahr für zulässig erklärt werden.“
* **§ 30 Abs 2a UbG:** „Wurde die weitere Unterbringung bereits einmal gemäß Abs. 2 über ein Jahr hinaus für zulässig erklärt, so reicht für eine weitere Verlängerung der Unterbringung ein Gutachten
  eines Sachverständigen im Sinn des Abs. 2 aus. Das Recht des Patienten und seines Vertreters, nach § 22 Abs. 1 die Bestellung eines zweiten Sachverständigen zu verlangen, bleibt unberührt.“
* **§ 30 Abs 3 UbG:** „Der Abteilungsleiter hat spätestens vier Tage vor dem Ablauf der vom Gericht festgesetzten Frist dem Gericht mitzuteilen, aus welchen Gründen er die weitere Unterbringung für
  erforderlich hält.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UbG §30" --gericht Justiz --text` (4 Treffer, alle gelesen).
* **OGH RS0129101** (ECLI:AT:OGH0002:2013:RS0129101): „Mit der „weiteren Unterbringung“ im Sinn des § 30 UbG ist jede Verlängerung einer gemäß § 26 UbG für zulässig erklärten Unterbringung gemeint. Bereits der zweite Beschluss betrifft daher eine
  „weitere Unterbringung“, unabhängig davon, ob im ersten Beschluss tatsächlich die Höchstfrist von drei Monaten (§ 26 Abs 2 UbG) ausgeschöpft wurde. Daraus folgt, dass in Anwendung des § 30 Abs 1 UbG die Verlängerung nur maximal ein Jahr betragen darf.“
  Das Modell folgt dem ersten Teil: Jede Fortsetzung nach der ersten Genehmigung ist eine weitere Unterbringung im Sinn des § 30, auch wenn die erste Frist unter drei Monaten blieb. Den letzten Satz („nur maximal ein Jahr“) liest das Modell im Rahmen des § 30 Abs 2
  (längstens ein Jahr je Frist, wenn die Unterbringung über ein Jahr hinaus reicht); der Rechtssatz sagt nicht, wie er sich zur Sechs-Monats-Frist des Abs 1 verhält (Lesart).
* **OGH RS0075954, RS0075986, RS0076104:** betreffen das Rekursrecht des Abteilungsleiters nach Aufhebung der Unterbringung und seine Stellung im Verfahren, nicht die Fristen des § 30; hier nicht verwendet.

## Befunde

* **Sechs Monate sind die Regel, ein Jahr die Ausnahme (`ueber_sechs_nur_ueber_jahr`, `innerhalb_jahr_sechs_monate`):** Eine weitere Frist über sechs Monate gibt es nur, wenn die Unterbringung dadurch über ein Jahr
  hinaus reicht (§ 30 Abs 2); solange die Gesamtdauer innerhalb eines Jahres bleibt, sind höchstens sechs Monate zulässig.
* **Nie mehr als ein Jahr je Frist (`zulaessig_hoechstens_ein_jahr`):** Auch mit zwei Gutachten darf die Frist höchstens ein Jahr betragen.
* **Zwei Gutachten sind für die erste Verlängerung über ein Jahr nötig, danach eines (`ein_gutachten_reicht_nicht_beim_ersten_mal`, `ein_gutachten_genuegt_danach`):** Das Modell lässt für die erste Fortsetzung über ein Jahr hinaus ein Gutachten
  nicht genügen (`ein_gutachten_reicht_nicht_beim_ersten_mal`); nachdem die Unterbringung einmal über ein Jahr hinaus für zulässig erklärt wurde, reicht eines (Abs 2a). Die besonderen medizinischen Gründe bleiben Voraussetzung (Lesart: Sie sind der Inhalt der Gutachten).
* **Mitteilung vier Tage vor Ablauf (`mitteilung_vor_ablauf`):** Der Abteilungsleiter hat dem Gericht spätestens vier Tage vor Ablauf der festgesetzten Frist mitzuteilen, warum er die weitere Unterbringung für erforderlich hält.

**Annahmen und Lesarten:** Die Dauer wird in ganzen Monaten gerechnet; „über ein Jahr hinaus“ heißt: Die Gesamtdauer ab Beginn der Unterbringung bis zum Ablauf der neuen Frist übersteigt zwölf Monate. Der Fristenlauf der
einzelnen Beschlüsse ist nicht modelliert; das Modell prüft nur die Länge der beantragten neuen Frist gegen Gesamtdauer und Gutachten. „Vier Tage vor dem Ablauf“ ist der Tag, der vier Tage vor dem Ablaufstag liegt (Tageszahl minus vier,
ohne Verschiebung, weil rückwärts gerechnet wird). Die Gutachten müssen nach dem Wortlaut „übereinstimmend“ sein und von zwei Sachverständigen stammen, „tunlichst“ solchen, die im Verfahren noch nicht beteiligt waren; das Modell verlangt nur Zahl und Übereinstimmung.

## Nicht modelliert

* Die Beurteilung, ob besondere medizinische Gründe vorliegen und ob die Gutachten übereinstimmen (Parameter), die Auswahl der Sachverständigen, das Recht auf einen zweiten Sachverständigen (§ 30 Abs 2a Satz 2, § 22 Abs 1), das Verfahren selbst (§ 30 Abs 4:
  §§ 19 bis 29 sinngemäß, siehe `UbG.Kontrolle`) und die Abwägung der Dauer und Intensität (§ 32a UbG).
* Die Aufhebung vor Fristablauf (§ 31 UbG), die Aufhebung durch den Abteilungsleiter (siehe `UbG.Entlassung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UbG.Fortdauer

/-- Ein Antrag auf weitere Unterbringung, wie ihn das Gericht nach § 30 UbG prüft. Alle Felder sind Parameter, keine Voreinstellung. -/
structure Antrag where
  /-- Gesamtdauer der Unterbringung bis zum Ablauf der laufenden Frist, in ganzen Monaten ab Beginn der Unterbringung. -/
  bisherMonate : Nat
  /-- Länge der weiteren Frist in Monaten, für die die weitere Unterbringung zulässig erklärt werden soll. -/
  neueFristMonate : Nat
  /-- Zahl der Gutachten von Sachverständigen im Sinn des § 19 Abs 3. -/
  gutachten : Nat
  /-- Die Gutachten stimmen überein (§ 30 Abs 2: „übereinstimmende Gutachten“). -/
  uebereinstimmend : Bool
  /-- Die weitere Unterbringung ist aus besonderen medizinischen Gründen erforderlich (§ 30 Abs 2). -/
  besondereMedizinischeGruende : Bool
  /-- Die weitere Unterbringung wurde bereits einmal gemäß Abs 2 über ein Jahr hinaus für zulässig erklärt (§ 30 Abs 2a). -/
  schonEinmalUeberJahr : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer weiteren Frist. -/
inductive Ergebnis where
  /-- Die beantragte Frist ist zulässig. -/
  | zulaessig
  /-- Die Gesamtdauer bleibt innerhalb eines Jahres, die Frist übersteigt aber sechs Monate (§ 30 Abs 1). -/
  | ueberschreitetSechsMonate
  /-- Die Frist übersteigt ein Jahr (§ 30 Abs 2 Satz 2). -/
  | ueberschreitetEinJahr
  /-- Über ein Jahr hinaus fehlen die übereinstimmenden Gutachten zweier Sachverständiger (§ 30 Abs 2). -/
  | zweiGutachtenFehlen
  /-- Über ein Jahr hinaus nach einer früheren Verlängerung fehlt auch das eine Gutachten (§ 30 Abs 2a). -/
  | gutachtenFehlt
  /-- Über ein Jahr hinaus fehlen die besonderen medizinischen Gründe (§ 30 Abs 2). -/
  | besondereGruendeFehlen
  deriving DecidableEq, Repr

/-- § 30 Abs 1, 2 und 2a UbG: Prüfung der Länge der weiteren Frist. Innerhalb eines Jahres Gesamtdauer sind höchstens sechs Monate zulässig; reicht die Unterbringung über ein Jahr hinaus, gilt: höchstens
    ein Jahr je Frist, bei der ersten Verlängerung über ein Jahr hinaus zwei übereinstimmende Gutachten, danach ein Gutachten, jeweils aus besonderen medizinischen Gründen. -/
def pruefe (a : Antrag) : Ergebnis :=
  if a.bisherMonate + a.neueFristMonate ≤ 12 then
    if a.neueFristMonate ≤ 6 then .zulaessig else .ueberschreitetSechsMonate
  else if 12 < a.neueFristMonate then .ueberschreitetEinJahr
  else if a.schonEinmalUeberJahr = true then
    if a.gutachten = 0 then .gutachtenFehlt
    else if a.besondereMedizinischeGruende = false then .besondereGruendeFehlen
    else .zulaessig
  else if a.gutachten < 2 ∨ a.uebereinstimmend = false then .zweiGutachtenFehlen
  else if a.besondereMedizinischeGruende = false then .besondereGruendeFehlen
  else .zulaessig

/-- § 30 Abs 3 UbG: Spätestens an diesem Tag (vier Tage vor dem Ablaufstag, Tageszahl) hat der Abteilungsleiter dem Gericht die Gründe mitzuteilen. -/
def mitteilungSpaetestens (ablauf : Nat) : Nat := ablauf - 4

/-- § 30 Abs 2 Satz 2: Eine zulässige weitere Frist ist nie länger als ein Jahr. -/
theorem zulaessig_hoechstens_ein_jahr (a : Antrag) (h : pruefe a = .zulaessig) : a.neueFristMonate ≤ 12 := by
  unfold pruefe at h
  split at h
  · split at h <;> simp_all <;> omega
  · split at h
    · simp at h
    · omega

/-- § 30 Abs 1 und 2: Eine weitere Frist von mehr als sechs Monaten ist nur zulässig, wenn die Unterbringung dadurch über ein Jahr hinaus reicht. -/
theorem ueber_sechs_nur_ueber_jahr (a : Antrag) (h : pruefe a = .zulaessig) (h6 : 6 < a.neueFristMonate) :
    12 < a.bisherMonate + a.neueFristMonate := by
  unfold pruefe at h
  split at h
  · split at h <;> simp_all <;> omega
  · omega

/-- § 30 Abs 1: Bleibt die Gesamtdauer innerhalb eines Jahres, ist die weitere Frist genau dann zulässig, wenn sie höchstens sechs Monate beträgt. -/
theorem innerhalb_jahr_sechs_monate (a : Antrag) (h : a.bisherMonate + a.neueFristMonate ≤ 12) :
    pruefe a = .zulaessig ↔ a.neueFristMonate ≤ 6 := by
  unfold pruefe
  simp only [h, ite_true]
  split <;> simp_all

/-- § 30 Abs 2: Bei der ersten Verlängerung über ein Jahr hinaus genügt ein Gutachten nicht. -/
theorem ein_gutachten_reicht_nicht_beim_ersten_mal (a : Antrag) (h12 : 12 < a.bisherMonate + a.neueFristMonate)
    (h1 : a.neueFristMonate ≤ 12) (hn : a.schonEinmalUeberJahr = false) (hg : a.gutachten ≤ 1) :
    pruefe a ≠ .zulaessig := by
  unfold pruefe
  have h12' : ¬ a.bisherMonate + a.neueFristMonate ≤ 12 := by omega
  have h1' : ¬ 12 < a.neueFristMonate := by omega
  have hg' : a.gutachten < 2 := by omega
  simp [h12', h1', hn, hg']

/-- § 30 Abs 2a: Nach einer früheren Verlängerung über ein Jahr hinaus genügt ein Gutachten (mit besonderen medizinischen Gründen). -/
theorem ein_gutachten_genuegt_danach (a : Antrag) (h12 : 12 < a.bisherMonate + a.neueFristMonate)
    (h1 : a.neueFristMonate ≤ 12) (hn : a.schonEinmalUeberJahr = true) (hg : 1 ≤ a.gutachten)
    (hb : a.besondereMedizinischeGruende = true) :
    pruefe a = .zulaessig := by
  unfold pruefe
  have h12' : ¬ a.bisherMonate + a.neueFristMonate ≤ 12 := by omega
  have h1' : ¬ 12 < a.neueFristMonate := by omega
  have hg' : a.gutachten ≠ 0 := by omega
  simp [h12', h1', hn, hg', hb]

/-- § 30 Abs 3: Die Mitteilung liegt genau vier Tage vor dem Ablaufstag (wenn dieser mindestens vier Tage nach dem Tag 0 liegt). -/
theorem mitteilung_vor_ablauf (ablauf : Nat) (h : 4 ≤ ablauf) : mitteilungSpaetestens ablauf + 4 = ablauf := by
  unfold mitteilungSpaetestens
  omega

/-! ## Beispiele (jeder Ausgang) -/

/-- Die erste Genehmigung lief drei Monate. Eine weitere Frist von sechs Monaten: zulässig (Gesamtdauer neun Monate); von sieben Monaten: zu lang (Abs 1). -/
theorem erste_verlaengerung_beispiele :
    pruefe ⟨3, 6, 0, false, false, false⟩ = .zulaessig ∧
    pruefe ⟨3, 7, 0, false, false, false⟩ = .ueberschreitetSechsMonate := by
  decide

/-- Bisher neun Monate, weitere sechs Monate (Gesamtdauer 15): über ein Jahr hinaus. Zwei übereinstimmende Gutachten mit besonderen medizinischen Gründen: zulässig; ein Gutachten: fehlt ein zweites; keine
    besonderen Gründe: fehlen; die Frist von 13 Monaten: übersteigt ein Jahr. -/
theorem ueber_ein_jahr_beispiele :
    pruefe ⟨9, 6, 2, true, true, false⟩ = .zulaessig ∧
    pruefe ⟨9, 6, 1, true, true, false⟩ = .zweiGutachtenFehlen ∧
    pruefe ⟨9, 6, 2, false, true, false⟩ = .zweiGutachtenFehlen ∧
    pruefe ⟨9, 6, 2, true, false, false⟩ = .besondereGruendeFehlen ∧
    pruefe ⟨9, 13, 2, true, true, false⟩ = .ueberschreitetEinJahr := by
  decide

/-- Nach einer früheren Verlängerung über ein Jahr hinaus: ein Gutachten genügt; gar keines: fehlt. -/
theorem nach_erster_verlaengerung_beispiele :
    pruefe ⟨15, 12, 1, false, true, true⟩ = .zulaessig ∧
    pruefe ⟨15, 12, 0, false, true, true⟩ = .gutachtenFehlt ∧
    pruefe ⟨15, 12, 1, false, false, true⟩ = .besondereGruendeFehlen := by
  decide

/-- Läuft die Frist am Freitag 9. April 2027 ab (Tageszahl 9. April), hat der Abteilungsleiter spätestens am Montag 5. April 2027 mitzuteilen. -/
theorem mitteilung_beispiel :
    mitteilungSpaetestens (AVG.Fristen.tagNr 2027 4 9) = AVG.Fristen.tagNr 2027 4 5 := by
  decide

end AustrianLawLean.UbG.Fortdauer
