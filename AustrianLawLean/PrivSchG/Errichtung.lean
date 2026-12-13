import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Privatschulgesetz: Anzeige der Errichtung, Untersagung, Einstellung der Schulführung und Strafe (§§ 5 Abs 6, 7, 8, 11, 24 PrivSchG, Fassung bis 31. 12. 2026)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (gelesen über die RIS-Schnittstelle am 13. 12. 2026), CC BY 4.0.
Privatschulgesetz (PrivSchG), BGBl. Nr. 244/1962, Gesetzesnummer `10009266`: § 5 (`NOR40277607`, ab 20. 5. 2026), § 7
(`NOR12118588`, ab 1. 11. 1962), § 8 (`NOR12118589`, ab 1. 11. 1962), § 11 (`NOR12118592`, ab 1. 11. 1962), § 24 (`NOR40273748`,
ab 1. 9. 2026); alle Fassungen gelten bis 31. 12. 2026.
**Künftige Fassung:** Die Novelle BGBl. I Nr. 31/2026 ersetzt diese Regeln mit Wirkung vom 1. 1. 2027 (§ 29 Abs 16 Z 1,
`NOR40277618`): neuer § 3 Abs 3 (`NOR40277605`, Anzeige sechs Monate vor Aufnahme des Unterrichtsbetriebs), neuer § 7
(`NOR40277608`, Genehmigung statt Untersagung), neuer § 8 (`NOR40277609`, Organisationsstatute) und neuer § 24 (`NOR40277616`).
Das Modell dieser Datei bildet die bis 31. 12. 2026 geltende Fassung ab; die neuen Fristen stehen in `PrivSchG/Novelle2027.lean`.

Zitate:
* **§ 7 Abs 1 PrivSchG:** „Die Errichtung einer Privatschule ist der zuständigen Schulbehörde mindestens drei Monate vor der
  beabsichtigten Eröffnung der Schule unter Nachweis der Erfüllung der Bestimmungen des § 4 Abs. 1 oder 2, des § 5 Abs. 1 oder 2
  und 4 (unbeschadet der Bestimmung des § 5 Abs. 5) sowie des § 6 anzuzeigen.“
* **§ 7 Abs 2 PrivSchG:** „Die zuständige Schulbehörde hat die Errichtung der Schule binnen zwei Monaten ab dem Zeitpunkt der
  Einbringung der Anzeige zu untersagen, wenn die im Abs. 1 angeführten Bestimmungen nicht erfüllt sind. Wird die Errichtung der
  Schule innerhalb dieser Frist nicht untersagt, so kann sie eröffnet werden.“
* **§ 5 Abs 6 PrivSchG (Auszug):** „[…] welche die Verwendung des Leiters oder Lehrers innerhalb eines Monats ab dem Einlangen der
  Anzeige zu untersagen hat, wenn die Bedingungen der vorstehenden Absätze nicht erfüllt sind.“
* **§ 8 Abs 2 und 3 PrivSchG:** „(2) Werden nach der Eröffnung der Schule die im § 5 Abs. 1, 2 oder 4 (unter allfälliger Bedachtnahme
  auf § 5 Abs. 5) oder im § 6 genannten Bedingungen nicht mehr erfüllt, so hat die zuständige Schulbehörde dem Schulerhalter eine
  angemessene Frist zur Beseitigung der Mängel zu setzen. Werden die Mängel innerhalb dieser Frist nicht behoben, so hat die
  Schulbehörde die weitere Führung der Schule zu untersagen. (3) Wenn für die Gesundheit oder Sittlichkeit der Schüler Gefahr im
  Verzug ist, hat die zuständige Schulbehörde die weitere Führung der Schule ohne Setzung einer Frist zu untersagen.“
* **§ 11 Abs 1 bis 3 PrivSchG:** „(1) Die Führung einer gesetzlich geregelten Schulartbezeichnung durch Privatschulen ist nur mit
  Bewilligung der zuständigen Schulbehörde zulässig. (2) Die Bewilligung ist auf Ansuchen des Schulerhalters zu erteilen, wenn
  a) die Organisation einschließlich des Lehrplanes und die Ausstattung der Privatschule im wesentlichen mit gleichartigen
  öffentlichen Schulen übereinstimmt und an der Schule nur schulbehördlich approbierte Lehrbücher, soweit eine solche Approbation
  vorgesehen ist, verwendet werden, b) der Leiter und die Lehrer die Lehrbefähigung für die betreffende Schulart besitzen, wobei
  jedoch die zuständige Schulbehörde vom Nachweis der Lehrbefähigung für Lehrer absehen kann, wenn Mangel an entsprechend
  lehrbefähigten Lehrern besteht und ein sonstiger ausreichender Befähigungsnachweis erbracht wird, und c) glaubhaft gemacht wird,
  daß die Führung der Privatschule für mehrere Jahre mit einem hohen Grad der Wahrscheinlichkeit sichergestellt ist. (3) Bei
  Gebietskörperschaften, gesetzlich anerkannten Kirchen und Religionsgesellschaften und sonstigen Körperschaften des öffentlichen
  Rechts wird die Erfüllung der Voraussetzungen des Abs. 2 lit. c von Gesetzes wegen angenommen.“
* **§ 24 Abs 1 PrivSchG (Auszug):** „Wer entgegen den Bestimmungen dieses Bundesgesetzes a) eine Privatschule ohne Anzeige oder nach
  Untersagung der Errichtung eröffnet; oder nach Entzug oder Erlöschen des Rechtes zur Führung einer Privatschule diese
  weiterführt; […] begeht, wenn die Tat nicht nach anderen gesetzlichen Vorschriften strenger zu bestrafen ist, eine
  Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2 180 Euro, im Falle der
  Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (RIS-Schnittstelle, 13. 12. 2026): Norm „Privatschulgesetz“ beim VwGH (0 Treffer), beim OGH/Justiz (0 Treffer) und beim
VfGH (3 Rechtssätze zu §§ 13, 14, 19 und 21, keiner zu §§ 7, 8, 11 oder 24). Zu den hier modellierten Normen gibt es danach keine
Entscheidung.

## Befunde

* **Die zwei Monate der Behörde enden vor dem frühesten Eröffnungstag (`untersagung_vor_fruehester_eroeffnung`):** Für jede
  Anzeige endet die Untersagungsfrist (Anzeige plus zwei Monate) vor dem Tag, ab dem die Anzeige nach Abs 1 „mindestens drei
  Monate“ vor der Eröffnung liegt (Anzeige plus drei Monate). Wer die Anzeige rechtzeitig einbringt und am beabsichtigten Tag
  eröffnet, eröffnet daher nie in einer noch laufenden Untersagungsfrist (`rechtzeitige_anzeige_keine_laufende_frist`).
* **Die Klemmregel greift bei der Dreimonatsfrist, nicht bei den zwei Monaten (`frist_klemmregel`):** Bei einer Anzeige am
  31. August 2026 endet die Untersagungsfrist am 31. Oktober 2026 (der Oktober hat 31 Tage); die früheste Eröffnung liegt am
  30. November 2026, weil der 31. November fehlt (Lesart (1): Vorwärtsrechnung ab Anzeige; vom Eröffnungstag rückwärts gerechnet
  wäre die Grenze für eine Eröffnung am 30. November der 30. August, und eine Anzeige am 31. August wäre zu spät).
* **Eine zu kurze Anzeigefrist hat keine eigene Rechtsfolge im Wortlaut (`eroeffnung_in_laufender_frist_nicht_lit_a`):** Wer mit
  Anzeige, aber vor Ablauf der zwei Monate und ohne Untersagung eröffnet, erfüllt den Wortlaut des § 24 Abs 1 lit a („ohne
  Anzeige oder nach Untersagung“) nicht. Ob § 7 Abs 2 Satz 2 („kann sie eröffnet werden“) eine Eröffnung in der laufenden
  Frist ausschließt, sagt der Wortlaut nicht ausdrücklich; das Modell gibt dort `fristLaeuft` aus und keine Strafbarkeit nach
  lit a (Lesart, keine Rechtsprechung gefunden).
* **Eine verspätete Untersagung hindert die Eröffnung nicht (`verspaetete_untersagung_wirkt_nicht`):** Wird nach Ablauf der
  zwei Monate untersagt, ist die Eröffnung nach Abs 2 Satz 2 möglich; die Behörde kann nur noch nach § 8 Abs 2 und 3
  einschreiten (`massnahme_ausgaenge`).
* **Die Körperschaft öffentlichen Rechts braucht die Glaubhaftmachung nicht (`koerperschaft_lit_c_entfaellt`):** Nach § 11 Abs 3
  entfällt lit c für Gebietskörperschaften, Kirchen und sonstige Körperschaften; die Bewilligung hängt dann nur noch an lit a und
  lit b.
* **Die Strafgrenze ist scharf (`strafrahmen_grenze`):** 2 180 € sind noch innerhalb des Rahmens, 2 180,01 € nicht; vier
  Wochen (28 Tage) Ersatzfreiheitsstrafe sind die Grenze.

**Lesarten:** (1) „Mindestens drei Monate vor der beabsichtigten Eröffnung“ wird als Monatsfrist von der Anzeige an vorwärts
gerechnet (`Datum.plusMonate`, wie § 32 AVG und § 902 ABGB, mit Klemmregel), nicht vom Eröffnungstag rückwärts; die beiden
Rechnungen können sich am Monatsende um Tage unterscheiden (siehe `Grundlagen.Datum`). (2) Die Frist „binnen zwei Monaten ab dem Zeitpunkt der
Einbringung“ enden mit dem Tag, der durch seine Zahl dem Tag der Einbringung entspricht (vorwärts gerechnet, Klemmregel); der
Tag ist noch rechtzeitig, eine Verlängerung nach § 33 Abs 2 AVG (Samstag, Sonntag, Feiertag) ist nicht modelliert. (3) Eine
Untersagung gilt im Modell als erfolgt, wenn der Bescheid an oder vor dem Stichtag erging. (4) „Kann sie eröffnet werden“ ist ab
dem Tag nach dem Fristende möglich: Das Modell folgt dem Wortlaut des Abs 2 Satz 2 und lässt die Dreimonatsfrist des Abs 1, die an
die beabsichtigte Eröffnung anknüpft, für eine frühere tatsächliche Eröffnung außer Betracht; ob Abs 1 eine solche Eröffnung
ausschließt, sagt der Wortlaut nicht ausdrücklich (zwischen Fristende der Behörde und Ablauf von drei Monaten, `eroeffnung_in_laufender_frist_nicht_lit_a`).

## Nicht modelliert

* Was „Nachweis der Erfüllung“ (Abs 1) verlangt, und ob die Bedingungen erfüllt sind (siehe `PrivSchG/Schulerhalter.lean`);
  die Pflicht zur Untersagung ist nur als Verknüpfung der Wertungen modelliert (`untersagungsPflicht`); § 5 Abs 6 nur als Monatsfrist (`verwendungUntersagungRechtzeitig`), nicht die Gründe.
* § 8 Abs 1 (Erlöschen des Rechts zur Schulführung: Auflassung, Wegfall der Bedingungen des § 4, ein Jahr ohne Schulführung,
  Überlassung des Schulvermögens, Tod des Schulerhalters mit Weiterführung durch die Erben bis zum Ende des Schuljahres).
* § 8 Abs 2: die „angemessene Frist“ (Ermessen); § 7 und § 8 in der Fassung ab 1. 1. 2027; § 24 Abs 1 lit b bis f und Abs 2; die
  Zuständigkeit (§ 23) und das Verfahren nach dem AVG.
* § 10 (Schülerheime) und § 9 (Bezeichnung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PrivSchG.Errichtung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Anzeige und Untersagung (§ 7 Abs 1 und 2) -/

/-- Das früheste beabsichtigte Eröffnungsdatum, für das die Anzeige nach § 7 Abs 1 („mindestens drei Monate vor der beabsichtigten
    Eröffnung“) rechtzeitig ist: Anzeige plus drei Monate (Lesart (1)). Ob eine frühere Eröffnung, wenn die Untersagungsfrist
    abgelaufen ist, nach Abs 2 Satz 2 zulässig ist, regelt `lage` (Lesart (4)). -/
def fruehesteEroeffnung (anzeige : Datum) : Datum := anzeige.plusMonate 3

/-- Ende der Frist, binnen der die Behörde nach § 7 Abs 2 Satz 1 („binnen zwei Monaten ab dem Zeitpunkt der Einbringung der
    Anzeige“) untersagen muss: Anzeige plus zwei Monate (Lesart (2)); an diesem Tag ist die Untersagung noch rechtzeitig. -/
def untersagungsfristEnde (anzeige : Datum) : Datum := anzeige.plusMonate 2

/-- § 7 Abs 1: Die Anzeige liegt mindestens drei Monate vor der beabsichtigten Eröffnung. -/
def anzeigeRechtzeitig (anzeige beabsichtigteEroeffnung : Datum) : Bool :=
  Datum.le (fruehesteEroeffnung anzeige) beabsichtigteEroeffnung

/-- § 7 Abs 2 Satz 1: Eine Untersagung am Tag `u` ist innerhalb der zwei Monate ergangen. -/
def untersagungRechtzeitig (anzeige u : Datum) : Bool :=
  Datum.le u (untersagungsfristEnde anzeige)

/-- Lage einer Privatschule am Tag der (beabsichtigten oder tatsächlichen) Eröffnung nach § 7 Abs 2. -/
inductive Lage where
  /-- Keine Anzeige eingebracht (§ 24 Abs 1 lit a, erster Fall). -/
  | ohneAnzeige
  /-- Die Errichtung wurde rechtzeitig untersagt (§ 7 Abs 2 Satz 1; § 24 Abs 1 lit a, zweiter Fall). -/
  | untersagt
  /-- Die zwei Monate laufen noch, eine Untersagung ist (noch) nicht ergangen. -/
  | fristLaeuft
  /-- Die zwei Monate sind ohne rechtzeitige Untersagung abgelaufen: „kann sie eröffnet werden“. -/
  | eroeffnungMoeglich
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Die Lage am `stichtag`, gegeben die Anzeige (`none` = keine) und der Tag einer Untersagung (`none` = keine).
    Liegt der Stichtag vor der Einbringung der Anzeige, war am Stichtag keine Anzeige eingebracht (`ohneAnzeige`). Eine Untersagung zählt nur, wenn sie rechtzeitig war und am Stichtag schon ergangen ist (Lesart (3)); ist die Frist am
    Stichtag abgelaufen, ist die Eröffnung möglich (Lesart (4)). -/
def lage (anzeige untersagung : Option Datum) (stichtag : Datum) : Lage :=
  match anzeige with
  | none => .ohneAnzeige
  | some a =>
    if Datum.lt stichtag a then .ohneAnzeige
    else
    match untersagung with
    | some u =>
      if untersagungRechtzeitig a u && Datum.le u stichtag then .untersagt
      else if Datum.le stichtag (untersagungsfristEnde a) then .fristLaeuft
      else .eroeffnungMoeglich
    | none =>
      if Datum.le stichtag (untersagungsfristEnde a) then .fristLaeuft else .eroeffnungMoeglich

/-- § 24 Abs 1 lit a, soweit der Wortlaut reicht: Wer eröffnet, erfüllt den Tatbestand, wenn die Lage `ohneAnzeige` oder
    `untersagt` ist („ohne Anzeige oder nach Untersagung der Errichtung eröffnet“). Dass die Lage `fristLaeuft` hier fehlt,
    ist der Wortlaut (siehe Befunde), kein Urteil über die Zulässigkeit der Eröffnung. -/
def erfuelltLitAEroeffnung (l : Lage) : Bool :=
  l == .ohneAnzeige || l == .untersagt

/-- Hilfssatz: Eine Frist von mehr Monaten endet streng später (zwei gegen drei Monate): Das Ergebnis liegt in einem späteren
    Monat. -/
theorem plusMonate_zwei_lt_drei (a : Datum) (ha : a.gueltig = true) (h2000 : 2000 ≤ a.jahr) :
    Datum.toTag (a.plusMonate 2) < Datum.toTag (a.plusMonate 3) := by
  have hd := ha
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  have hl : Datum.lt (a.plusMonate 2) (a.plusMonate 3) = true := by
    apply Datum.lt_of_monatsindex <;> simp only [Datum.plusMonate] <;> omega
  exact Datum.toTag_lt _ _ (Datum.plusMonate_klemmt a 2 ha).1 (Datum.plusMonate_klemmt a 3 ha).1
    (by simp only [Datum.plusMonate]; omega) hl

/-- **Die zwei Monate enden vor dem frühesten Eröffnungstag:** Für jede Anzeige (gültiges Datum ab 2000) liegt das Ende der
    Untersagungsfrist streng vor dem frühesten beabsichtigten Eröffnungsdatum, für das die Anzeige nach § 7 Abs 1 rechtzeitig ist. -/
theorem untersagung_vor_fruehester_eroeffnung (a : Datum) (ha : a.gueltig = true) (h2000 : 2000 ≤ a.jahr) :
    Datum.toTag (untersagungsfristEnde a) < Datum.toTag (fruehesteEroeffnung a) :=
  plusMonate_zwei_lt_drei a ha h2000

/-- Beispiel: Anzeige am 15. März 2026, Untersagungsfrist bis 15. Mai, früheste Eröffnung am 15. Juni 2026. -/
example : untersagungsfristEnde ⟨2026, 3, 15⟩ = ⟨2026, 5, 15⟩ ∧ fruehesteEroeffnung ⟨2026, 3, 15⟩ = ⟨2026, 6, 15⟩ := by
  decide

/-- **Wer rechtzeitig anzeigt und zum beabsichtigten Tag eröffnet, eröffnet nie in einer laufenden Frist:** Ist die Anzeige nach
    Abs 1 rechtzeitig und wurde nicht untersagt, ist die Lage am beabsichtigten Eröffnungstag `eroeffnungMoeglich`
    (die verspätete Untersagung behandelt `verspaetete_untersagung_wirkt_nicht`). -/
theorem rechtzeitige_anzeige_keine_laufende_frist (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h2000 : 2000 ≤ a.jahr) (hb2000 : 2000 ≤ b.jahr) (h : anzeigeRechtzeitig a b = true) :
    lage (some a) none b = .eroeffnungMoeglich := by
  have hf := (Datum.plusMonate_klemmt a 3 ha).1
  have hfe := (Datum.plusMonate_klemmt a 2 ha).1
  have hf2000 : 2000 ≤ (fruehesteEroeffnung a).jahr := by simp only [fruehesteEroeffnung, Datum.plusMonate]; omega
  have hh : Datum.le (fruehesteEroeffnung a) b = true := h
  have hle : Datum.toTag (fruehesteEroeffnung a) ≤ Datum.toTag b := by
    rcases Nat.lt_or_ge (Datum.toTag b) (Datum.toTag (fruehesteEroeffnung a)) with hcon | hcon
    · have hlt' : Datum.lt b (fruehesteEroeffnung a) = true :=
        Datum.lt_of_toTag_lt b _ hb hf hf2000 hcon
      have := Datum.le_eq_false_of_lt (fruehesteEroeffnung a) b hlt'
      rw [hh] at this
      exact absurd this (by simp)
    · exact hcon
  have hlt := untersagung_vor_fruehester_eroeffnung a ha h2000
  have hlt2 : Datum.lt (untersagungsfristEnde a) b = true :=
    Datum.lt_of_toTag_lt _ b hfe hb hb2000 (by omega)
  have hnot : Datum.le b (untersagungsfristEnde a) = false := Datum.le_eq_false_of_lt _ _ hlt2
  have hd := ha
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  have hlaf : Datum.lt a (fruehesteEroeffnung a) = true := by
    apply Datum.lt_of_monatsindex <;> (try simp only [fruehesteEroeffnung, Datum.plusMonate]) <;> omega
  have hta : Datum.toTag a < Datum.toTag (fruehesteEroeffnung a) := Datum.toTag_lt a _ ha hf h2000 hlaf
  have hlba : Datum.lt b a = false := by
    cases hc : Datum.lt b a
    · rfl
    · exact absurd (Datum.toTag_lt b a hb ha hb2000 hc) (by omega)
  simp [lage, hnot, hlba]

/-- Grenze der Anzeige: Am 15. Juni 2026 (genau drei Monate nach dem 15. März) ist die Anzeige noch rechtzeitig, am 14. Juni
    nicht mehr. -/
theorem anzeige_grenze :
    anzeigeRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = true ∧ anzeigeRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 6, 14⟩ = false := by
  decide

/-- Grenze der Untersagungsfrist: Am 15. Mai 2026 ist die Untersagung (Anzeige am 15. März) noch rechtzeitig, am 16. Mai nicht. -/
theorem untersagung_grenze :
    untersagungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ = true ∧ untersagungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 5, 16⟩ = false := by
  decide

/-- Klemmregel: Anzeige am 31. August 2026, Untersagungsfrist bis 31. Oktober (Oktober hat 31 Tage), früheste Eröffnung am
    30. November 2026 (November hat 30 Tage). -/
theorem frist_klemmregel :
    untersagungsfristEnde ⟨2026, 8, 31⟩ = ⟨2026, 10, 31⟩ ∧ fruehesteEroeffnung ⟨2026, 8, 31⟩ = ⟨2026, 11, 30⟩ := by
  decide

/-- Alle vier Lagen sind erreichbar: ohne Anzeige, mit rechtzeitiger Untersagung, in laufender Frist, nach abgelaufener Frist. -/
theorem lage_ausgaenge :
    lage none none ⟨2026, 6, 1⟩ = .ohneAnzeige ∧
    lage (some ⟨2026, 3, 15⟩) (some ⟨2026, 5, 15⟩) ⟨2026, 6, 1⟩ = .untersagt ∧
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 5, 15⟩ = .fristLaeuft ∧
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 5, 16⟩ = .eroeffnungMoeglich := by
  decide

/-- Eine Untersagung nach Ablauf der zwei Monate (16. Mai) hindert die Eröffnung nicht: Am 1. Juni 2026 ist die Eröffnung
    möglich. Eine rechtzeitige Untersagung (15. Mai), die erst nach dem Stichtag ergeht, wirkt am Stichtag auch noch nicht. -/
theorem verspaetete_untersagung_wirkt_nicht :
    lage (some ⟨2026, 3, 15⟩) (some ⟨2026, 5, 16⟩) ⟨2026, 6, 1⟩ = .eroeffnungMoeglich ∧
    lage (some ⟨2026, 3, 15⟩) (some ⟨2026, 5, 15⟩) ⟨2026, 5, 10⟩ = .fristLaeuft := by
  decide

/-- Wer mit Anzeige in der laufenden Frist und ohne Untersagung eröffnet, erfüllt § 24 Abs 1 lit a dem Wortlaut nach nicht; wer
    ohne Anzeige oder nach Untersagung eröffnet, erfüllt ihn. -/
theorem eroeffnung_in_laufender_frist_nicht_lit_a :
    erfuelltLitAEroeffnung (lage (some ⟨2026, 3, 15⟩) none ⟨2026, 4, 1⟩) = false ∧
    erfuelltLitAEroeffnung (lage none none ⟨2026, 4, 1⟩) = true ∧
    erfuelltLitAEroeffnung (lage (some ⟨2026, 3, 15⟩) (some ⟨2026, 4, 1⟩) ⟨2026, 4, 2⟩) = true ∧
    erfuelltLitAEroeffnung (lage (some ⟨2026, 3, 15⟩) none ⟨2026, 5, 16⟩) = false := by
  decide

/-- Wer vor der Einbringung der Anzeige eröffnet, eröffnet ohne Anzeige: Am Tag vor der Anzeige ist die Lage `ohneAnzeige` und der
    Tatbestand des § 24 Abs 1 lit a erfüllt; am Tag der Anzeige selbst läuft die Frist. -/
theorem eroeffnung_vor_anzeige :
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 3, 14⟩ = .ohneAnzeige ∧
    erfuelltLitAEroeffnung (lage (some ⟨2026, 3, 15⟩) none ⟨2026, 3, 14⟩) = true ∧
    lage (some ⟨2026, 3, 15⟩) none ⟨2026, 3, 15⟩ = .fristLaeuft := by
  decide

/-! ## Pflicht zur Untersagung (§ 7 Abs 2, § 5 Abs 6) -/

/-- § 7 Abs 2 Satz 1: Die Behörde hat zu untersagen, wenn „die im Abs. 1 angeführten Bestimmungen nicht erfüllt sind“: nicht
    (Schulerhalter und Leiter und Lehrer und Räume) als Wertung mit Kleene-Verknüpfung; `offen` heißt: Das Modell entscheidet
    nicht. -/
def untersagungsPflicht (schulerhalter leiterUndLehrer schulraeume : Wertung) : Wertung :=
  nicht (und schulerhalter (und leiterUndLehrer schulraeume))

/-- Ein feststehender Mangel macht die Untersagung zur Pflicht, auch wenn die übrigen Bedingungen offen sind; sind alle erfüllt,
    besteht keine Pflicht; ist nichts feststehend, bleibt es offen. -/
theorem untersagungsPflicht_ausgaenge :
    untersagungsPflicht .nein .offen .offen = .ja ∧ untersagungsPflicht .ja .ja .ja = .nein ∧
    untersagungsPflicht .ja .offen .ja = .offen := by
  decide

/-! ## Untersagung der Verwendung von Leiter und Lehrern (§ 5 Abs 6) -/

/-- § 5 Abs 6: Die Behörde muss die Verwendung des Leiters oder Lehrers „innerhalb eines Monats ab dem Einlangen der Anzeige“
    untersagen: Eine Untersagung am Tag `u` ist rechtzeitig, wenn sie spätestens an dem Tag ergeht, der durch seine Zahl dem Tag des
    Einlangens entspricht (Lesart (2), Klemmregel). -/
def verwendungUntersagungRechtzeitig (einlangen u : Datum) : Bool :=
  Datum.le u (einlangen.plusMonate 1)

/-- Grenzen: Einlangen am 15. März 2026: am 15. April noch rechtzeitig, am 16. April nicht; Einlangen am 31. Jänner 2026: am
    28. Februar noch rechtzeitig (Klemmregel), am 1. März nicht. -/
theorem verwendung_untersagung_grenze :
    verwendungUntersagungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 15⟩ = true ∧
    verwendungUntersagungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 4, 16⟩ = false ∧
    verwendungUntersagungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = true ∧
    verwendungUntersagungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = false := by
  decide

/-! ## Einstellung der Schulführung (§ 8 Abs 2 und 3) -/

/-- Maßnahme der Behörde nach § 8 Abs 2 und 3 für eine eröffnete Schule. -/
inductive Massnahme where
  /-- Keine Maßnahme. -/
  | keine
  /-- Eine angemessene Frist zur Beseitigung der Mängel setzen (Abs 2 Satz 1). -/
  | fristSetzen
  /-- Die weitere Führung nach fruchtlosem Fristablauf untersagen (Abs 2 Satz 2). -/
  | untersagen
  /-- Die weitere Führung ohne Fristsetzung untersagen (Abs 3, Gefahr im Verzug). -/
  | sofortUntersagen
  /-- Das Modell entscheidet nicht (die Gefahr im Verzug ist offen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 2 und 3: Maßnahme, gegeben ob eine Bedingung nach § 5 oder § 6 nicht mehr erfüllt ist (`maengel`), ob die gesetzte
    Frist fruchtlos verstrichen ist (`fristFruchtlos`) und ob für die Gesundheit oder Sittlichkeit der Schüler Gefahr im Verzug
    ist (Wertung). Bei `ja` gilt Abs 3 unabhängig von den Mängeln; bei `offen` ist die Maßnahme nur dann bestimmt, wenn ohnehin
    nach Abs 2 zu untersagen ist. -/
def massnahme (maengel fristFruchtlos : Bool) (gefahrImVerzug : Wertung) : Massnahme :=
  match gefahrImVerzug with
  | .ja => .sofortUntersagen
  | .nein => if maengel then (if fristFruchtlos then .untersagen else .fristSetzen) else .keine
  | .offen => if maengel && fristFruchtlos then .untersagen else .offen

/-- Alle Ausgänge von `massnahme` sind erreichbar. -/
theorem massnahme_ausgaenge :
    massnahme false false .nein = .keine ∧ massnahme true false .nein = .fristSetzen ∧
    massnahme true true .nein = .untersagen ∧ massnahme false false .ja = .sofortUntersagen ∧
    massnahme true false .offen = .offen ∧ massnahme true true .offen = .untersagen := by
  decide

/-- Gefahr im Verzug schlägt Fristen und Mängel: Bei `ja` wird ohne Frist untersagt, für alle Eingaben. -/
theorem gefahr_im_verzug_schlaegt_frist (m f : Bool) : massnahme m f .ja = .sofortUntersagen := rfl

/-! ## Bewilligung der Schulartbezeichnung (§ 11 Abs 2 und 3) -/

/-- Voraussetzungen des § 11 Abs 2: lit a (Organisation, Lehrplan, Ausstattung „im wesentlichen“ gleichartig, nur approbierte
    Lehrbücher; Wertung), lit b (Lehrbefähigung für die Schulart, auch mit Absehen der Behörde; Wertung), lit c (glaubhaft
    gemacht, dass die Führung für mehrere Jahre mit hoher Wahrscheinlichkeit sichergestellt ist; Wertung) und Abs 3 (Schulerhalter
    ist eine Körperschaft des öffentlichen Rechts). -/
structure Bewilligung where
  /-- Lit a. Wertung. -/
  organisationGleichartig : Wertung := .offen
  /-- Lit b. Wertung. -/
  lehrbefaehigung : Wertung := .offen
  /-- Lit c. Wertung. -/
  fuehrungSichergestellt : Wertung := .offen
  /-- § 11 Abs 3: Gebietskörperschaft, gesetzlich anerkannte Kirche oder Religionsgesellschaft oder sonstige Körperschaft des
      öffentlichen Rechts. -/
  koerperschaftOeffentlichenRechts : Bool

/-- § 11 Abs 2 und 3: Die Bewilligung ist zu erteilen (`ja`), nicht zu erteilen (`nein`) oder das Modell entscheidet nicht
    (`offen`). Bei einer Körperschaft des öffentlichen Rechts gilt lit c von Gesetzes wegen als erfüllt. -/
def bewilligungZuErteilen (b : Bewilligung) : Wertung :=
  und b.organisationGleichartig
    (und b.lehrbefaehigung (if b.koerperschaftOeffentlichenRechts then .ja else b.fuehrungSichergestellt))

/-- **§ 11 Abs 3:** Bei einer Körperschaft des öffentlichen Rechts kommt es auf lit c nicht an: Das Ergebnis hängt nicht von der
    Wertung zu lit c ab. -/
theorem koerperschaft_lit_c_entfaellt (b : Bewilligung) (c : Wertung) (h : b.koerperschaftOeffentlichenRechts = true) :
    bewilligungZuErteilen { b with fuehrungSichergestellt := c } = bewilligungZuErteilen b := by
  simp [bewilligungZuErteilen, h]

/-- Beispiel: Ein Verein mit offener lit c ist offen; eine Diözese mit offener lit c ist bewilligt; fehlt lit a feststehend,
    ist die Bewilligung nicht zu erteilen (auch bei offener lit b und lit c). -/
theorem bewilligung_ausgaenge :
    bewilligungZuErteilen ⟨.ja, .ja, .offen, false⟩ = .offen ∧
    bewilligungZuErteilen ⟨.ja, .ja, .offen, true⟩ = .ja ∧
    bewilligungZuErteilen ⟨.nein, .offen, .offen, false⟩ = .nein := by
  decide

/-! ## Strafrahmen (§ 24 Abs 1) -/

/-- § 24 Abs 1: Geldstrafe „bis zu 2 180 Euro“ (in Cent) und Ersatzfreiheitsstrafe „bis zu vier Wochen“ (in Tagen, Lesart: eine
    Woche sind sieben Tage). Die Untergrenze nennt das Gesetz nicht. -/
def strafrahmenAbs1 (geldstrafeCent ersatzfreiheitsTage : Nat) : Bool :=
  decide (geldstrafeCent ≤ 218000) && decide (ersatzfreiheitsTage ≤ 28)

/-- Beide Grenzen scharf: 2 180 € und 28 Tage sind noch im Rahmen, 2 180,01 € und 29 Tage nicht. -/
theorem strafrahmen_grenze :
    strafrahmenAbs1 218000 28 = true ∧ strafrahmenAbs1 218001 28 = false ∧ strafrahmenAbs1 218000 29 = false := by
  decide

end AustrianLawLean.PrivSchG.Errichtung
