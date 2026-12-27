import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Ruhepausen und Ruhezeiten (§§ 11, 12 AZG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Arbeitszeitgesetz (AZG, Gesetzesnummer `10008238`) § 11 (`NOR40196082`), § 12
(`NOR40206203`), CC BY 4.0.

Zitate:
* **§ 11 Abs 1 AZG:** „Beträgt die Gesamtdauer der Tagesarbeitszeit mehr als sechs Stunden, so ist die
  Arbeitszeit durch eine Ruhepause von mindestens einer halben Stunde zu unterbrechen. Wenn es im
  Interesse der Arbeitnehmer des Betriebes gelegen oder aus betrieblichen Gründen notwendig ist, können
  anstelle einer halbstündigen Ruhepause zwei Ruhepausen von je einer Viertelstunde oder drei Ruhepausen
  von je zehn Minuten gewährt werden. Eine andere Teilung der Ruhepause kann aus diesen Gründen durch
  Betriebsvereinbarung, in Betrieben, in denen kein Betriebsrat errichtet ist, durch das
  Arbeitsinspektorat, zugelassen werden. Ein Teil der Ruhepause muß mindestens zehn Minuten betragen.“
* **§ 11 Abs 2 AZG:** „Eine Pausenregelung gemäß Abs. 1 zweiter Satz kann, sofern eine gesetzliche
  Betriebsvertretung besteht, nur mit deren Zustimmung getroffen werden.“
* **§ 11 Abs 5 AZG:** „Die Betriebsvereinbarung, in Betrieben, in denen kein Betriebsrat errichtet ist, das
  Arbeitsinspektorat, kann eine Verkürzung der Ruhepause auf mindestens 15 Minuten zulassen, wenn es im
  Interesse der Arbeitnehmer gelegen oder aus betrieblichen Gründen notwendig ist. Wird die Ruhepause
  gemäß Abs. 1 geteilt, muß ein Teil mindestens 15 Minuten betragen.“
* **§ 12 Abs 1 AZG:** „Nach Beendigung der Tagesarbeitszeit ist den Arbeitnehmern eine ununterbrochene
  Ruhezeit von mindestens elf Stunden zu gewähren.“
* **§ 12 Abs 2 AZG:** „Der Kollektivvertrag kann die ununterbrochene Ruhezeit auf mindestens acht Stunden
  verkürzen. Solche Verkürzungen der Ruhezeit sind innerhalb der nächsten zehn Kalendertage durch
  entsprechende Verlängerung einer anderen täglichen oder wöchentlichen Ruhezeit auszugleichen. Eine
  Verkürzung auf weniger als zehn Stunden ist nur zulässig, wenn der Kollektivvertrag weitere Maßnahmen
  zur Sicherstellung der Erholung der Arbeitnehmer vorsieht.“
* **§ 12 Abs 3 Satz 1 AZG:** „Den Arbeitnehmern gebührt wöchentlich eine ununterbrochene Wochenruhe von
  mindestens sechsunddreißig Stunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH zu § 11 AZG (8 Treffer) und zu § 12 AZG (6 Treffer) am 4. 12. 2026.
* **OGH RS0118915** (`ECLI:AT:OGH0002:2004:RS0118915`): »Die zeitliche Lage der Ruhepause bestimmt das Gesetz
  nicht näher, doch ist aus Wortlaut und Zweck der Ruhepause abzuleiten, dass sie nicht am Beginn oder Ende
  der Arbeitszeit liegen darf, sondern dem Erholungsbedarf gerecht werden muss. Sie ist spätestens nach
  einer 6-stündigen Arbeitszeit zu gewähren.« (Lage der Pause: nicht modelliert.)
* **OGH RS0051930** (`ECLI:AT:OGH0002:1983:RS0051930`): »Bestimmt der KollV nichts Abweichendes, so gilt der
  allgemeine Grundsatz, dass Ruhepausen nicht in die Arbeitszeit einzurechnen sind.« Daher zählen die
  Pausen im Modell nicht zur Arbeitszeit (`pauseErforderlich` bekommt die Arbeitszeit ohne Pausen).
* **OGH RS0018206** (`ECLI:AT:OGH0002:1980:RS0018206`): Das Einverständnis der betroffenen Arbeitnehmer
  rechtfertigt keinen Verstoß gegen § 12 AZG. Im Modell: Es gibt keinen „Einverständnis“-Parameter.

## Befunde

* **Mehr als sechs Stunden (`ab_6_stunden_pause`):** Wer höchstens sechs Stunden (360 Minuten) arbeitet,
  braucht keine Pause; wer mehr arbeitet und gar keine Pause hat, verstößt.
* **Pausenteilung braucht die Voraussetzungen (`ohne_regelung_nur_ein_stueck`):** Ohne die Voraussetzungen
  des Satzes 2 (Interesse oder betriebliche Gründe, bei Betriebsrat mit dessen Zustimmung), ohne
  Betriebsvereinbarung und ohne Verkürzung genügt nur eine einzige Pause von 30 Minuten; zweimal
  15 Minuten sind dann zu wenig.
* **Sonderregelungen erweitern nur (`regelungen_erweitern_nur`):** Was ohne Sonderregelung zulässig ist, bleibt
  mit jeder Sonderregelung zulässig.
* **Die Verkürzung hat einen Boden (`pause_unter_15_nie`):** Eine einzelne Pause unter 15 Minuten ist nie
  ausreichend, auch nicht mit Verkürzung.
* **Ruhezeit (`ruhezeit_nie_unter_8`, `ruhezeit_unter_10_braucht_massnahmen`):** Unter acht Stunden ist keine
  Ruhezeit zulässig; zwischen acht und zehn Stunden nur, wenn der Kollektivvertrag weitere Maßnahmen
  vorsieht; ab elf Stunden ist die Ruhezeit ohne Weiteres ausreichend.
* **Ruhezeit nie schlechter mit mehr Stunden (`ruhezeit_monoton`).**
* **Ausgleich (`ausgleich_beispiele`):** Eine Verkürzung auf neun Stunden ist durch zwei Stunden
  Verlängerung einer anderen Ruhezeit binnen zehn Kalendertagen auszugleichen.

**Annahmen:** Zeiten in Minuten (Pausen) und ganzen Stunden (Ruhezeit). `teilungImInteresse` fasst die
Voraussetzungen des Abs 1 Satz 2 und Abs 2 zusammen (Interesse oder betriebliche Gründe und, falls ein
Betriebsrat besteht, dessen Zustimmung). Die Dauern „halbe Stunde“, „Viertelstunde“ und „zehn Minuten“ gelten als
Mindestwerte. Dass die Ruhezeit nur ganze Stunden zählt, ist Vereinfachung.

## Nicht modelliert

* Kurzpausen bei Wechselschicht und Nachtschwerarbeit (Abs 3, 4, 6), die Lage der Pause, die
  Branchenregeln der Ruhezeit (Abs 2a bis 2d: Gastgewerbe, Schichtwechsel, Normalarbeitszeit über 12
  Stunden), die Wochenruhe-Ausnahmen (Abs 3 Satz 2, Abs 4), Ruhezeiten bei Rufbereitschaft, die
  Zeitpunkte der Verkürzung und des Ausgleichs im Kalender.
* Das Verhältnis zur Wochenend- und Wochenruhe des Arbeitsruhegesetzes (siehe Modul `ARG.Wochenruhe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12 AZG, OGH RS0118915, RS0051930 | `regelungen_erweitern_nur`, `pause_unter_15_nie`, `ruhezeit_nie_unter_8`, `ruhezeit_monoton`

namespace AustrianLawLean.AZG.Ruhezeiten

/-- Summe einer Liste natürlicher Zahlen. -/
def summe : List Nat → Nat
  | [] => 0
  | x :: xs => x + summe xs

/-- Größtes Element (0 bei der leeren Liste). -/
def groesstes : List Nat → Nat
  | [] => 0
  | x :: xs => max x (groesstes xs)

/-- Welche Sonderregelungen zur Ruhepause gelten (§ 11 Abs 1, 2, 5 AZG). -/
structure Pausenregelung where
  /-- Abs 1 Satz 2 und Abs 2: Teilung in zweimal 15 oder dreimal 10 Minuten, weil es im Interesse der
      Arbeitnehmer liegt oder betrieblich notwendig ist (bei Betriebsrat mit dessen Zustimmung). -/
  teilungImInteresse : Bool := false
  /-- Abs 1 Satz 3 und 4: Eine andere Teilung ist durch Betriebsvereinbarung (ohne Betriebsrat: durch das
      Arbeitsinspektorat) zugelassen. -/
  andereTeilung : Bool := false
  /-- Abs 5: Eine Verkürzung auf mindestens 15 Minuten ist durch Betriebsvereinbarung (ohne Betriebsrat:
      durch das Arbeitsinspektorat) zugelassen. -/
  verkuerzung : Bool := false
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Satz 1: Eine Ruhepause ist nötig, wenn die Tagesarbeitszeit (ohne Pausen) mehr als sechs
    Stunden, also mehr als 360 Minuten beträgt.
    @key p11/abs1/satz1 -/
def pauseErforderlich (tagesarbeitszeitMinuten : Nat) : Bool := decide (360 < tagesarbeitszeitMinuten)

/-- § 11 Abs 1 und 5: Genügen die gewährten Pausen (jeweils in Minuten) bei einer Tagesarbeitszeit von
    `tagesarbeitszeitMinuten` Minuten? Zulässig sind (1) eine Pause von mindestens 30 Minuten, (2) bei
    `teilungImInteresse` zweimal mindestens 15 oder dreimal mindestens 10 Minuten, (3) bei `andereTeilung`
    mindestens 30 Minuten insgesamt mit einem Teil von mindestens 10 Minuten und (4) bei `verkuerzung` mindestens
    15 Minuten insgesamt, bei mehreren Teilen mit einem Teil von mindestens 15 Minuten.
    @key p11/abs1/satz3
    @key p11/abs1/satz4
    @key p11/abs5/satz1
    @key p11/abs5/satz2
    @key p11/abs1/satz2
    @key p11/abs2 -/
def pausenOk (tagesarbeitszeitMinuten : Nat) (r : Pausenregelung) (pausen : List Nat) : Bool :=
  !pauseErforderlich tagesarbeitszeitMinuten ||
  (decide (pausen.length = 1) && decide (30 ≤ summe pausen)) ||
  (r.teilungImInteresse &&
    ((decide (pausen.length = 2) && pausen.all (fun p => decide (15 ≤ p))) ||
     (decide (pausen.length = 3) && pausen.all (fun p => decide (10 ≤ p))))) ||
  (r.andereTeilung && decide (30 ≤ summe pausen) && decide (10 ≤ groesstes pausen)) ||
  (r.verkuerzung && decide (15 ≤ summe pausen) &&
    (decide (pausen.length ≤ 1) || decide (15 ≤ groesstes pausen)))

/-- Folge einer Ruhezeit nach § 12 Abs 1 und 2 AZG. -/
inductive Ruhezeit where
  /-- Mindestens elf Stunden: Regel des Abs 1. -/
  | voll
  /-- Durch Kollektivvertrag verkürzt, Ausgleich innerhalb von zehn Kalendertagen nötig (Abs 2). -/
  | verkuerztMitAusgleich
  /-- Unzulässig kurz. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- Rang, zum Vergleichen: unzulässig 0, verkürzt 1, voll 2. -/
def Ruhezeit.rang : Ruhezeit → Nat
  | .unzulaessig => 0
  | .verkuerztMitAusgleich => 1
  | .voll => 2

/-- § 12 Abs 1 und 2: Beurteilung der täglichen Ruhezeit in Stunden. `kvVerkuerzung`: Der Kollektivvertrag
    lässt eine Verkürzung auf mindestens acht Stunden zu; `kvWeitereMassnahmen`: Er sieht für eine
    Verkürzung auf weniger als zehn Stunden weitere Maßnahmen zur Sicherstellung der Erholung vor.
    @key p12/abs2/satz1
    @key p12/abs1
    @key p12/abs2/satz3 -/
def taeglicheRuhezeit (stunden : Nat) (kvVerkuerzung kvWeitereMassnahmen : Bool) : Ruhezeit :=
  if 11 ≤ stunden then .voll
  else if kvVerkuerzung && (decide (10 ≤ stunden) || (decide (8 ≤ stunden) && kvWeitereMassnahmen)) then
    .verkuerztMitAusgleich
  else .unzulaessig

/-- § 12 Abs 2 Satz 2: Die Verkürzung ist durch eine entsprechende Verlängerung einer anderen täglichen
    oder wöchentlichen Ruhezeit auszugleichen: um so viele Stunden, wie auf elf fehlen.
    @key p12/abs2/satz2 -/
def ausgleichStunden (stunden : Nat) : Nat := 11 - stunden

/-- § 12 Abs 2 Satz 2: Der Ausgleich erfolgt innerhalb der nächsten zehn Kalendertage nach der Verkürzung
    (Tageszahlen). -/
def ausgleichRechtzeitig (verkuerzungTag ausgleichTag : Nat) : Bool :=
  decide (verkuerzungTag ≤ ausgleichTag) && decide (ausgleichTag ≤ verkuerzungTag + 10)

/-- § 12 Abs 3 Satz 1: Die wöchentliche ununterbrochene Wochenruhe beträgt mindestens 36 Stunden.
    @key p12/abs3/satz1 -/
def wochenruheOk (stunden : Nat) : Bool := decide (36 ≤ stunden)

/-! ### Beispiele -/

/-- Beispiele zu § 11 Abs 1: 6 Stunden ohne Pause in Ordnung, 6 Stunden 1 Minute ohne Pause nicht; eine halbe
    Stunde genügt; zweimal 15 Minuten nur bei Interesse; dreimal 10 nur bei Interesse; 20 Minuten nur mit
    Verkürzung; 20 Minuten in zwei Teilen zu 10 nicht (Teil mindestens 15); bei anderer Teilung (Teil mindestens 10)
    5 und 25 Minuten zulässig, sechsmal 5 Minuten nicht. -/
example :
    pausenOk 360 {} [] = true ∧ pausenOk 361 {} [] = false ∧ pausenOk 480 {} [30] = true ∧
    pausenOk 480 {} [15, 15] = false ∧ pausenOk 480 { teilungImInteresse := true } [15, 15] = true ∧
    pausenOk 480 { teilungImInteresse := true } [10, 10, 10] = true ∧
    pausenOk 480 {} [20] = false ∧ pausenOk 480 { verkuerzung := true } [20] = true ∧
    pausenOk 480 { verkuerzung := true } [10, 10] = false ∧
    pausenOk 480 { andereTeilung := true } [10, 20] = true ∧
    pausenOk 480 { andereTeilung := true } [5, 5, 5, 5, 5, 5] = false := by
  decide

/-- Beispiele zu § 12 Abs 1 und 2: 11 Stunden voll; 10 Stunden nur mit Kollektivvertrag; 8 oder 9 Stunden mit
    Kollektivvertrag nur mit weiteren Maßnahmen; 7 nie. -/
example :
    taeglicheRuhezeit 11 false false = .voll ∧
    taeglicheRuhezeit 10 false false = .unzulaessig ∧
    taeglicheRuhezeit 10 true false = .verkuerztMitAusgleich ∧
    taeglicheRuhezeit 9 true false = .unzulaessig ∧
    taeglicheRuhezeit 9 true true = .verkuerztMitAusgleich ∧
    taeglicheRuhezeit 7 true true = .unzulaessig := by
  decide

/-- Beispiele zum Ausgleich (§ 12 Abs 2 Satz 2) und zur Wochenruhe (Abs 3): Verkürzung auf 9 Stunden braucht
    2 Stunden Ausgleich binnen 10 Kalendertagen (10 Tage ja, 11 nein); 36 Stunden Wochenruhe genügen, 35
    nicht. -/
theorem ausgleich_beispiele :
    ausgleichStunden 9 = 2 ∧ ausgleichRechtzeitig 100 110 = true ∧ ausgleichRechtzeitig 100 111 = false ∧
    wochenruheOk 36 = true ∧ wochenruheOk 35 = false := by
  decide

/-! ### Sätze -/

/-- Befund (§ 11 Abs 1): Bis sechs Stunden braucht es keine Pause; darüber ohne jede Pause ist es ein Verstoß,
    gleich welche Sonderregelung gilt. -/
theorem ab_6_stunden_pause (r : Pausenregelung) :
    pausenOk 360 r [] = true ∧ pausenOk 361 r [] = false := by
  cases r with
  | mk a b c => cases a <;> cases b <;> cases c <;> decide

/-- Befund (§ 11 Abs 1): Ohne Sonderregelung genügt bei mehr als sechs Stunden nur eine einzige Pause von
    mindestens 30 Minuten. -/
theorem ohne_regelung_nur_ein_stueck (t : Nat) (ht : 360 < t) (pausen : List Nat) :
    pausenOk t {} pausen = true ↔ (pausen.length = 1 ∧ 30 ≤ summe pausen) := by
  simp [pausenOk, pauseErforderlich, ht]

/-- Befund (§ 11 Abs 1, 5): Eine Sonderregelung erweitert nur: Was ohne sie zulässig ist, bleibt mit jeder
    zulässig. -/
theorem regelungen_erweitern_nur (t : Nat) (r : Pausenregelung) (pausen : List Nat)
    (h : pausenOk t {} pausen = true) : pausenOk t r pausen = true := by
  simp only [pausenOk, Bool.false_and, Bool.or_false, Bool.or_eq_true] at h ⊢
  rcases h with h | h
  · left; left; left; left; exact h
  · left; left; left; right; exact h

/-- Befund (§ 11 Abs 5): Eine einzelne Pause unter 15 Minuten genügt bei mehr als sechs Stunden nie, auch
    nicht mit Verkürzung durch Betriebsvereinbarung. -/
theorem pause_unter_15_nie (t : Nat) (ht : 360 < t) (r : Pausenregelung) (p : Nat) (hp : p < 15) :
    pausenOk t r [p] = false := by
  have h1 : ¬ (30 ≤ p) := by omega
  have h2 : ¬ (15 ≤ p) := by omega
  simp [pausenOk, pauseErforderlich, ht, summe, groesstes, h1, h2]

/-- Befund (§ 12 Abs 2): Unter acht Stunden ist keine Ruhezeit zulässig; unter zehn Stunden nur mit weiteren
    Maßnahmen des Kollektivvertrags. -/
theorem ruhezeit_nie_unter_8 (s : Nat) (a b : Bool) (h : taeglicheRuhezeit s a b ≠ .unzulaessig) :
    8 ≤ s := by
  unfold taeglicheRuhezeit at h
  split at h <;> try omega
  split at h
  · simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
    rename_i h1 h2
    omega
  · exact absurd rfl h

/-- Befund (§ 12 Abs 2 Satz 3): Eine verkürzte Ruhezeit unter zehn Stunden gibt es nur, wenn der
    Kollektivvertrag weitere Maßnahmen vorsieht. -/
theorem ruhezeit_unter_10_braucht_massnahmen (s : Nat) (a : Bool) (hs : s < 10)
    (h : taeglicheRuhezeit s a false = .verkuerztMitAusgleich) : False := by
  unfold taeglicheRuhezeit at h
  split at h
  · cases h
  · split at h
    · rename_i h1 h2
      simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.and_false, Bool.or_false] at h2
      omega
    · cases h

/-- Befund (§ 12 Abs 1 und 2): Mehr Stunden Ruhezeit sind nie schlechter. -/
theorem ruhezeit_monoton (a b : Nat) (h : a ≤ b) (kv w : Bool) :
    (taeglicheRuhezeit a kv w).rang ≤ (taeglicheRuhezeit b kv w).rang := by
  unfold taeglicheRuhezeit
  cases kv <;> cases w <;> simp <;> (repeat' split) <;> simp_all [Ruhezeit.rang] <;> omega

end AustrianLawLean.AZG.Ruhezeiten
