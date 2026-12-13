import AustrianLawLean.PrivSchG.Errichtung
import AustrianLawLean.PrivSchG.Oeffentlichkeitsrecht

/-!
# Privatschulgesetz: die Novelle BGBl. I Nr. 31/2026 ab 1. 1. 2027 (§§ 3 Abs 3, 15, 16 Abs 1, 27b, 29 Abs 16 PrivSchG)

Fassung: RIS, Fassung mit dem Stichtag 1. Jänner 2027 (abgefragt mit `--datum 2027-01-01` über die RIS-Schnittstelle am
13. 12. 2026), CC BY 4.0. Privatschulgesetz (PrivSchG), BGBl. Nr. 244/1962, Gesetzesnummer `10009266`: § 3 (`NOR40277605`), § 15
(`NOR40277613`), § 16 (`NOR40277614`), § 27b (`NOR40277622`; die Übergangsbestimmung steht im RIS mit Absatz 7 bereits in Kraft
seit 20. 5. 2026, `NOR40277620`), § 29 (`NOR40277618`, ab 20. 5. 2026). Alle diese Fassungen sind am 13. 12. 2026 noch **nicht**
in Kraft, außer § 27b Abs 7 (§ 29 Abs 16 Z 2: „mit dem Ablauf des Tages der Kundmachung“). Das Modell bildet die Neufassung
nur in ihren Fristen und Vergleichen ab; die am 13. 12. 2026 geltende Fassung steht in `PrivSchG/Errichtung.lean` und
`PrivSchG/Oeffentlichkeitsrecht.lean`.

Zitate:
* **§ 3 Abs 3 Satz 1 PrivSchG (ab 1. 1. 2027):** „Die geplante Errichtung einer Privatschule ist der zuständigen Schulbehörde
  mindestens sechs Monate vor der Aufnahme des Unterrichtsbetriebs anzuzeigen.“
* **§ 15 PrivSchG (ab 1. 1. 2027):** „(1) Das Öffentlichkeitsrecht ist bei Erfüllung der Voraussetzungen gemäß § 14 auf Dauer zu
  verleihen. (2) Die zuständige Schulbehörde hat regelmäßig, zumindest dreimal im Verlauf von zehn Jahren ab Verleihung des
  Öffentlichkeitsrechts, zu prüfen, ob die Voraussetzungen für die Verleihung gemäß § 14 noch vorliegen und die schulrechtlichen
  Bestimmungen eingehalten werden.“
* **§ 16 Abs 1 PrivSchG (ab 1. 1. 2027):** „Wenn die Voraussetzungen gemäß § 14 nicht mehr voll erfüllt oder schulrechtliche
  Bestimmungen nicht eingehalten werden, ist dem Schulerhalter unter Androhung des Entzuges des Öffentlichkeitsrechtes eine Frist
  bis längstens zum Ende des darauffolgenden Schuljahres zur Behebung der Mängel zu setzen. Werden die Mängel innerhalb der
  gesetzten Frist nicht behoben, so ist das Öffentlichkeitsrecht zu entziehen.“
* **§ 27b Abs 3 PrivSchG:** „Schulerhalter von vor dem Inkrafttreten des § 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 31/2026
  errichteten Privatschulen, die weder eine gesetzlich geregelte Schulartbezeichnung gemäß § 11 führen noch aufgrund eines
  genehmigten oder erlassenen Organisationsstatut geführt werden, haben der zuständigen Schulbehörde bis spätestens 1. September
  2027 einen Antrag gemäß § 3 Abs. 3 lit. a oder b zu stellen oder eine Bekanntgabe gemäß § 3 Abs. 3 lit. c abzugeben.“
* **§ 27b Abs 4 PrivSchG:** „Wird die Führung einer gesetzlich geregelten Schulartbezeichnung nicht bewilligt oder ein
  Organisationsstatut nicht genehmigt oder unterbleibt ein Ansuchen des Schulerhalters nach Maßgabe des Abs. 3 erster Satz, erlischt
  das Recht auf weitere Schulführung für diese Privatschulen mit Ablauf des Tages der Rechtskraft des Bescheides oder der Frist
  gemäß Abs. 1 oder 3.“
* **§ 27b Abs 6 und 7 PrivSchG:** „(6) Für Privatschulen, die zumindest im Schuljahr 2026/27 geführt wurden und die um das
  Öffentlichkeitsrecht angesucht haben, gelten bis zum Ende des Schuljahres 2026/27 die Bestimmungen dieses Bundesgesetzes in der
  Fassung vor der Novelle BGBl. I Nr. 31/2026. (7) Anträge gemäß § 3 und auf Verleihung des Öffentlichkeitsrechts für Schuljahre
  ab dem Schuljahr 2027/28 können vor dem 1. Jänner 2027 gestellt werden und auf diese Anträge sind jedenfalls die Bestimmungen des
  Bundesgesetzes in der Fassung des BGBl. I Nr. 31/2026 anzuwenden.“
* **§ 29 Abs 16 Z 1 PrivSchG (Auszug):** „[…] § 7, § 8, § 10 Abs. 1, § 11 Abs. 2 lit. b, § 12 zweiter Satz, § 15, § 16 Abs. 1, § 23
  Abs. 1 und 2 lit. b und d sowie Abs. 4, § 24 Abs. 1 lit. a, d und e, § 27 Abs. 6, § 27b Abs. 1 bis 6 und § 30 treten mit
  1. Jänner 2027 in Kraft; gleichzeitig treten § 11 Abs. 4 sowie § 24 Abs. 1 lit. f außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine: Die Novelle ist nicht in Kraft; Norm „Privatschulgesetz“ beim VwGH und OGH ohne Treffer, beim VfGH drei Rechtssätze zu
älteren Fassungen (siehe `PrivSchG/Oeffentlichkeitsrecht.lean`), keiner zu den hier modellierten Neuregelungen.

## Befunde

* **Die neue Anzeigefrist ist strenger (`neu_strenger`, `neu_strenger_echt`):** Jede Anzeige, die sechs Monate vor Aufnahme des
  Unterrichtsbetriebs liegt, liegt auch drei Monate davor; umgekehrt nicht: Eine Anzeige am 1. März 2027 mit Beginn am
  1. Juli 2027 genügte der alten Frist, der neuen nicht. Die Fassungen sind verschieden angeknüpft („beabsichtigte Eröffnung“
  gegen „Aufnahme des Unterrichtsbetriebs“) und verschieden gebaut (Untersagung binnen zwei Monaten gegen Genehmigung), der
  Vergleich gilt nur für die Fristlängen.
* **Der Entzugsgrund ist erweitert (`neu_entzugsgrund_erweitert`):** Nach der neuen Fassung genügt ein Verstoß gegen schulrechtliche
  Bestimmungen, um die Frist zu setzen, auch wenn die Voraussetzungen des § 14 offen sind; nach der alten Fassung reichte er allein
  nicht.
* **Die Prüfpflicht hat eine zählbare Grenze (`pruefrhythmus_grenze`):** Drei Prüfungen innerhalb von zehn Jahren ab Verleihung
  genügen, zwei nicht; eine Prüfung genau am zehnten Jahrestag zählt noch, eine am Tag danach nicht (Lesart (2)).
* **Die Frist des § 27b Abs 3 endet am 1. 9. 2027 (`uebergangsfrist_grenze`):** Ein Antrag am 1. 9. 2027 ist rechtzeitig, einer am
  2. 9. 2027 nicht; das Recht zur Schulführung erlischt „mit Ablauf des Tages“ der Frist, also nach dem 1. 9. 2027
  (`erloschen_ohne_antrag`).
* **Welche Fassung ein Antrag trifft (`fassung_antrag_grenze`):** Ein Antrag vor dem 1. 1. 2027 für das Schuljahr 2027/28 unterliegt
  schon der neuen Fassung (§ 27b Abs 7), einer für das Schuljahr 2026/27 der alten; eine Schule, die 2026/27 geführt wurde und um das
  Öffentlichkeitsrecht angesucht hat, bleibt nach Abs 6 bis zum Ende des Schuljahres 2026/27 bei der alten Fassung (Lesart (6)).

**Lesarten:** (1) „Mindestens sechs Monate“ wird wie in `Errichtung.lean` als Monatsfrist vorwärts von der Anzeige gerechnet.
(2) „Im Verlauf von zehn Jahren ab Verleihung“ wird als der Zeitraum von der Verleihung bis zum zehnten Jahrestag (einschließlich)
gelesen, nicht als gleitendes Zehnjahresfenster; ob zehn Jahre rollierend gemeint sind, sagt der Wortlaut nicht. (3) Der Antrag
für ein Schuljahr wird nach dessen Beginnjahr eingeordnet (Schuljahr 2027/28 = 2027); ob ein Antrag „für Schuljahre ab dem
Schuljahr 2027/28“ gestellt ist, entscheidet der Aufrufer. (4) § 27b Abs 4 wird nur für den Fall des unterbliebenen Ansuchens
modelliert. (5) § 27b Abs 6 („bis zum Ende des Schuljahres 2026/27“): das Ende des Schuljahres nennt der Aufrufer; es wird nicht
aus dem Schulzeitrecht berechnet. (6) Abs 6 („bis zum Ende des Schuljahres 2026/27 die Bestimmungen … in der Fassung vor der
Novelle“) und Abs 7 („jedenfalls“ die neue Fassung für Anträge vor dem 1. 1. 2027 für Schuljahre ab 2027/28) widersprechen sich
nicht, wenn Abs 7 nur für Anträge vor dem 1. 1. 2027 gilt; das Modell liest es so und lässt Abs 6 für spätere Anträge vorgehen.

## Nicht modelliert

* Das neue Genehmigungsverfahren (§ 3 Abs 2 bis 5, § 7, § 8 Organisationsstatute mit der Anpassung nach § 27b Abs 1 und 2) und die
  Gründe des Widerrufs der Genehmigung (§ 7 Abs 3 bis 6), der Schülerheime (§ 10 neu, § 27b Abs 5) und die Strafbestimmung
  (§ 24 neu); die Statistik nach § 23 Abs 4 neu.
* Ob und wie die Fassung der Novelle noch geändert wird, bevor sie am 1. 1. 2027 in Kraft tritt; das Modell gibt die RIS-Fassung
  vom 13. 12. 2026 wieder.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PrivSchG.Novelle2027

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Hilfssatz: Für gültige Daten ab 2000 ist `Datum.le` dasselbe wie der Vergleich der Tageszahlen. -/
theorem le_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2000 : 2000 ≤ a.jahr)
    (hb2000 : 2000 ≤ b.jahr) : Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  constructor
  · intro h
    rcases Nat.lt_or_ge (Datum.toTag b) (Datum.toTag a) with hc | hc
    · have h1 := Datum.lt_of_toTag_lt b a hb ha ha2000 hc
      have h2 := Datum.le_eq_false_of_lt a b h1
      rw [h] at h2
      exact absurd h2 (by simp)
    · exact hc
  · intro h
    by_cases hl : Datum.le a b = true
    · exact hl
    · have hf : Datum.le a b = false := by simpa using hl
      have hs : ¬ a.schluessel ≤ b.schluessel := fun hh => by
        have := (Datum.le_iff_schluessel a b ha hb).2 hh
        rw [hf] at this
        exact absurd this (by simp)
      have hlt : Datum.lt b a = true := (Datum.lt_iff_schluessel b a hb ha).2 (by omega)
      have := Datum.toTag_lt b a hb ha hb2000 hlt
      omega

/-! ## Anzeigefrist (§ 3 Abs 3 neu gegen § 7 Abs 1 alt) -/

/-- § 3 Abs 3 Satz 1 neu: Die Anzeige liegt mindestens sechs Monate vor der Aufnahme des Unterrichtsbetriebs (Lesart (1)). -/
def anzeigeRechtzeitigNeu (anzeige aufnahme : Datum) : Bool :=
  Datum.le (anzeige.plusMonate 6) aufnahme

/-- **Die neue Frist ist strenger:** Liegt die Anzeige sechs Monate vor dem Beginn, liegt sie auch drei Monate davor
    (für gültige Daten ab 2000). -/
theorem neu_strenger (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2000 : 2000 ≤ a.jahr)
    (hb2000 : 2000 ≤ b.jahr) (h : anzeigeRechtzeitigNeu a b = true) : Errichtung.anzeigeRechtzeitig a b = true := by
  have h6 := (Datum.plusMonate_klemmt a 6 ha).1
  have h3 := (Datum.plusMonate_klemmt a 3 ha).1
  have e6 : 2000 ≤ (a.plusMonate 6).jahr := by simp only [Datum.plusMonate]; omega
  have e3 : 2000 ≤ (a.plusMonate 3).jahr := by simp only [Datum.plusMonate]; omega
  have hh := (le_iff_toTag _ _ h6 hb e6 hb2000).1 h
  have hm := Datum.plusMonate_mono_monate a 3 6 ha ha2000 (by omega)
  exact (le_iff_toTag _ _ h3 hb e3 hb2000).2 (by omega)

/-- Die Umkehrung gilt nicht: Anzeige am 1. März 2027, Beginn am 1. Juli 2027: nach der alten Frist (drei Monate: 1. Juni)
    rechtzeitig, nach der neuen (sechs Monate: 1. September) nicht. -/
theorem neu_strenger_echt :
    Errichtung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = true ∧ anzeigeRechtzeitigNeu ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = false := by
  decide

/-- Grenze der neuen Frist: Anzeige am 1. März 2027, Beginn am 1. September 2027 rechtzeitig, am 31. August nicht. -/
theorem anzeige_neu_grenze :
    anzeigeRechtzeitigNeu ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = true ∧ anzeigeRechtzeitigNeu ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = false := by
  decide

/-! ## Prüfung des Öffentlichkeitsrechts (§ 15 und § 16 Abs 1 neu) -/

/-- § 15 Abs 2 neu (Lesart (2)): Die Zahl der Prüfungen im Zeitraum von der Verleihung bis zum zehnten Jahrestag (einschließlich). -/
def pruefungenInZehnJahren (verleihung : Datum) (pruefungen : List Datum) : Nat :=
  (pruefungen.filter fun p => Datum.le verleihung p && Datum.le p (verleihung.plusJahre 10)).length

/-- § 15 Abs 2 neu: Die Prüfpflicht („zumindest dreimal im Verlauf von zehn Jahren“) ist erfüllt. -/
def pruefrhythmusErfuellt (verleihung : Datum) (pruefungen : List Datum) : Bool :=
  decide (3 ≤ pruefungenInZehnJahren verleihung pruefungen)

/-- Grenzen: Drei Prüfungen (die dritte am zehnten Jahrestag) genügen, zwei nicht, und die dritte am Tag nach dem zehnten
    Jahrestag zählt nicht mehr. -/
theorem pruefrhythmus_grenze :
    pruefrhythmusErfuellt ⟨2027, 9, 1⟩ [⟨2029, 9, 1⟩, ⟨2033, 9, 1⟩, ⟨2037, 9, 1⟩] = true ∧
    pruefrhythmusErfuellt ⟨2027, 9, 1⟩ [⟨2029, 9, 1⟩, ⟨2033, 9, 1⟩] = false ∧
    pruefrhythmusErfuellt ⟨2027, 9, 1⟩ [⟨2029, 9, 1⟩, ⟨2033, 9, 1⟩, ⟨2037, 9, 2⟩] = false := by
  decide

/-- **§ 16 Abs 1 neu gegen alt:** Der neue Entzugsgrund (Verstoß gegen schulrechtliche Bestimmungen) ist eine Wertung neben dem
    Wegfall der Voraussetzungen. Ist der Verstoß festgestellt, ist nach neuem Recht eine Frist zu setzen, auch wenn der Wegfall der
    Voraussetzungen des § 14 offen ist; nach altem Recht blieb die Lage in diesem Fall offen. -/
theorem neu_entzugsgrund_erweitert :
    Oeffentlichkeitsrecht.entzug (oder .offen .ja) false false = .fristSetzen ∧
    Oeffentlichkeitsrecht.entzug .offen false false = .offen := by
  decide

/-- Der Verstoß allein genügt nicht, wenn er verneint ist und die Voraussetzungen offen sind: bleibt offen. -/
theorem neu_entzugsgrund_nein_bleibt_offen :
    Oeffentlichkeitsrecht.entzug (oder .offen .nein) false false = .offen := by decide

/-! ## Übergangsrecht (§ 27b, § 29 Abs 16) -/

/-- § 27b Abs 3: Letzter Tag der Frist für Anträge und Bekanntgaben der bestehenden Schulen ohne Schulartbezeichnung und ohne
    Organisationsstatut („bis spätestens 1. September 2027“). -/
def uebergangsfrist : Datum := ⟨2027, 9, 1⟩

/-- § 27b Abs 3: Der Antrag am Tag `t` ist rechtzeitig. -/
def antragRechtzeitig (t : Datum) : Bool := Datum.le t uebergangsfrist

/-- § 27b Abs 4: Unterbleibt das Ansuchen (kein rechtzeitiger Antrag), erlischt das Recht auf weitere Schulführung „mit Ablauf des
    Tages“ der Frist: am `stichtag` ist es erloschen, wenn kein rechtzeitiger Antrag vorliegt und die Frist abgelaufen ist
    (`none` = kein Antrag gestellt). -/
def erloschenOhneAntrag (antrag : Option Datum) (stichtag : Datum) : Bool :=
  (match antrag with
    | none => true
    | some t => !antragRechtzeitig t) && Datum.lt uebergangsfrist stichtag

/-- Grenzen: Antrag am 1. 9. 2027 rechtzeitig, am 2. 9. 2027 nicht. -/
theorem uebergangsfrist_grenze :
    antragRechtzeitig ⟨2027, 9, 1⟩ = true ∧ antragRechtzeitig ⟨2027, 9, 2⟩ = false := by
  decide

/-- Ohne Antrag besteht das Recht am 1. 9. 2027 noch und ist am 2. 9. 2027 erloschen; mit rechtzeitigem Antrag nicht erloschen. -/
theorem erloschen_ohne_antrag :
    erloschenOhneAntrag none ⟨2027, 9, 1⟩ = false ∧ erloschenOhneAntrag none ⟨2027, 9, 2⟩ = true ∧
    erloschenOhneAntrag (some ⟨2027, 8, 31⟩) ⟨2027, 9, 2⟩ = false ∧
    erloschenOhneAntrag (some ⟨2027, 9, 2⟩) ⟨2027, 9, 2⟩ = true := by
  decide

/-- Fassung des Gesetzes, die auf einen Antrag anzuwenden ist. -/
inductive Fassung where
  /-- Die Fassung bis 31. 12. 2026. -/
  | alt
  /-- Die Fassung der Novelle BGBl. I Nr. 31/2026 ab 1. 1. 2027. -/
  | neu
  deriving DecidableEq, Repr

/-- § 27b Abs 6 und 7, § 29 Abs 16 Z 1: Ein Antrag vor dem 1. 1. 2027 für ein Schuljahr ab 2027/28 (Lesart (3): Beginnjahr ab
    2027) unterliegt „jedenfalls“ der neuen Fassung (Abs 7). Sonst gilt für Privatschulen, die im Schuljahr 2026/27 geführt wurden und
    um das Öffentlichkeitsrecht angesucht haben (`unterAbs6`, siehe `altesRechtBisSchuljahresende`), bis zum Ende dieses Schuljahres die
    alte Fassung (Abs 6; Lesart (6): Abs 6 geht für Anträge ab dem 1. 1. 2027 vor). Alle übrigen Anträge ab dem 1. 1. 2027 unterliegen
    der neuen, vor dem 1. 1. 2027 der alten Fassung. -/
def fassungAntrag (antrag : Datum) (schuljahrBeginnjahr : Nat) (unterAbs6 : Bool) : Fassung :=
  if !Datum.le ⟨2027, 1, 1⟩ antrag && decide (2027 ≤ schuljahrBeginnjahr) then .neu
  else if unterAbs6 then .alt
  else if Datum.le ⟨2027, 1, 1⟩ antrag then .neu else .alt

/-- Grenzen: Antrag am 31. 12. 2026 für das Schuljahr 2026/27: alt; für 2027/28: neu (Abs 7), auch für eine Schule nach Abs 6;
    Antrag am 1. 1. 2027 für 2026/27: neu, für eine Schule nach Abs 6 aber alt. -/
theorem fassung_antrag_grenze :
    fassungAntrag ⟨2026, 12, 31⟩ 2026 false = .alt ∧ fassungAntrag ⟨2026, 12, 31⟩ 2027 false = .neu ∧
    fassungAntrag ⟨2026, 12, 31⟩ 2027 true = .neu ∧ fassungAntrag ⟨2027, 1, 1⟩ 2026 false = .neu ∧
    fassungAntrag ⟨2027, 1, 1⟩ 2026 true = .alt := by
  decide

/-- § 27b Abs 6: Für Privatschulen, die im Schuljahr 2026/27 geführt wurden und um das Öffentlichkeitsrecht angesucht haben,
    gilt die alte Fassung bis zum Ende dieses Schuljahres (`schuljahresende` nennt der Aufrufer, Lesart (5)). -/
def altesRechtBisSchuljahresende (gefuehrtUndAngesucht : Bool) (stichtag schuljahresende : Datum) : Bool :=
  gefuehrtUndAngesucht && Datum.le stichtag schuljahresende

/-- Grenze: Am letzten Tag des Schuljahres gilt noch das alte Recht, am Tag danach nicht; ohne Ansuchen nie. -/
theorem abs6_grenze :
    altesRechtBisSchuljahresende true ⟨2027, 8, 31⟩ ⟨2027, 8, 31⟩ = true ∧
    altesRechtBisSchuljahresende true ⟨2027, 9, 1⟩ ⟨2027, 8, 31⟩ = false ∧
    altesRechtBisSchuljahresende false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = false := by
  decide

end AustrianLawLean.PrivSchG.Novelle2027
