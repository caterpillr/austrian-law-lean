import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Nationalratswahl: erstes und zweites Ermittlungsverfahren eines Landeswahlkreises (§§ 96 Abs 7, 97, 100, 101 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`); Wortlaut und Fundstellen in
`NRWO.Mandatsverteilung`, dessen Rechenschritte (`wahlzahl`, `regionalMandate`, `landesRestmandate`) hier zu einer
Rechnung je Landeswahlkreis zusammengesetzt werden. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 101 NRWO 1992: „Jede Partei erhält so viele Mandate, wie die Wahlzahl in ihrer Parteisumme im Landeswahlkreis enthalten
ist, abzüglich allenfalls im ersten Ermittlungsverfahren erzielter Mandate.“

## Rechtsprechung

Nicht abgefragt; zur 4-%-Hürde siehe `NRWO.Mandatsverteilung`.

## Lesarten

* Die Parteisumme im Landeswahlkreis ist die Summe ihrer Stimmen in den Regionalwahlkreisen.
* Die Wahlzahl zählt alle gültigen Parteistimmen im Landeswahlkreis, auch die der Parteien, die am zweiten Verfahren nicht
  teilnehmen.
* Ob eine Partei am zweiten Verfahren teilnimmt, hängt am ganzen Bundesgebiet (§ 100 Abs 1). Ein Grundmandat in diesem
  Landeswahlkreis genügt; sonst ist es eine Eingabe (`bundesweit`): mindestens 4 % im Bundesgebiet oder ein Grundmandat in
  einem anderen Landeswahlkreis.

## Befunde

* Kein Abzug führt unter null: Die Parteisumme im Landeswahlkreis enthält mindestens so oft die Wahlzahl wie die Summe der
  einzelnen Regionalwahlkreise (`zweites_nie_negativ`).
* Es bleiben in jedem Landeswahlkreis Mandate für das dritte Verfahren (`restmandate_bleiben`).

## Nicht modelliert

* Die Zuweisung an Bewerber (§§ 98, 102, siehe `NRWO.Vorzugsstimmen`).
* @nicht-modelliert 10001199/p100/abs2: Die Bundeswahlbehörde ermittelt die teilnehmenden Parteien (Zuständigkeit); die Regel selbst rechnet `teilnahme`.
* @nicht-modelliert 10001199/p100/abs3: Sofortmeldung an die Landeswahlbehörden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96, 97, 100, 101 NRWO 1992: Landeswahlkreis | `zweites_nie_negativ`, `restmandate_bleiben`

namespace AustrianLawLean.NRWO.Landeswahlkreis

open AustrianLawLean.NRWO.Mandatsverteilung (wahlzahl regionalMandate landesRestmandate sum_div_le_div_sum
  wahlzahl_immer_restmandate)

/-- Eine Partei in einem Landeswahlkreis: Stimmen je Regionalwahlkreis und ob sie die Voraussetzung des § 100 Abs 1
    außerhalb dieses Landeswahlkreises erfüllt. -/
structure Partei where
  regional : List Nat
  bundesweit : Bool
  deriving DecidableEq, Repr

/-- Parteisumme im Landeswahlkreis. -/
def parteisumme (p : Partei) : Nat := p.regional.sum

/-- § 96 Abs 7: die Wahlzahl bei `mandate` Mandaten des Landeswahlkreises. -/
def zahl (ps : List Partei) (mandate : Nat) : Nat := wahlzahl (ps.map parteisumme).sum mandate

/-- § 97: die Mandate je Regionalwahlkreis. -/
def regional (w : Nat) (p : Partei) : List Nat := p.regional.map (regionalMandate · w)

/-- § 97: die Grundmandate im Landeswahlkreis. -/
def grundmandate (w : Nat) (p : Partei) : Nat := (regional w p).sum

/-- § 100 Abs 1: Nimmt die Partei am zweiten Verfahren teil?
    @key 10001199/p100/abs1 -/
def teilnahme (w : Nat) (p : Partei) : Bool := decide (0 < grundmandate w p) || p.bundesweit

/-- § 101: die zusätzlichen Mandate des zweiten Verfahrens, nur für die teilnehmenden Parteien.
    @key 10001199/p101/t1/satz1 -/
def zweites (w : Nat) (p : Partei) : Nat :=
  if teilnahme w p then landesRestmandate (parteisumme p) w (grundmandate w p) else 0

/-- Was eine Partei im Landeswahlkreis erhält. -/
structure Zeile where
  regional : List Nat
  grundmandate : Nat
  teilnahme : Bool
  zweites : Nat
  deriving DecidableEq, Repr

/-- Die ganze Rechnung eines Landeswahlkreises: Wahlzahl, je Partei die Zeile, und die nicht vergebenen Mandate für das
    dritte Verfahren. -/
structure Ergebnis where
  wahlzahl : Nat
  zeilen : List Zeile
  restmandate : Nat
  deriving DecidableEq, Repr

/-- §§ 96 Abs 7, 97, 100, 101; `none` ohne Mandate im Landeswahlkreis (die Wahlzahl ist dann nicht erklärt).
    @key 10001199/p101/t1/satz2 -/
def ermittlung (ps : List Partei) (mandate : Nat) : Option Ergebnis :=
  if mandate = 0 then none
  else
    let w := zahl ps mandate
    let zeilen := ps.map fun p => ⟨regional w p, grundmandate w p, teilnahme w p, zweites w p⟩
    some ⟨w, zeilen, mandate - (zeilen.map fun z => z.grundmandate + z.zweites).sum⟩

theorem zahl_pos (ps : List Partei) (m : Nat) : 0 < zahl ps m := Nat.succ_pos _

/-- § 101: Der Abzug der Grundmandate führt nie unter null. -/
theorem zweites_nie_negativ (w : Nat) (hw : 0 < w) (p : Partei) : grundmandate w p ≤ parteisumme p / w :=
  sum_div_le_div_sum p.regional w hw

private theorem zeile_le (w : Nat) (hw : 0 < w) (p : Partei) :
    grundmandate w p + zweites w p ≤ parteisumme p / w := by
  have h := zweites_nie_negativ w hw p
  unfold zweites landesRestmandate
  split <;> omega

/-- § 96 Abs 7, §§ 97, 101: Im ersten und zweiten Verfahren werden stets weniger als alle Mandate vergeben. -/
theorem restmandate_bleiben (ps : List Partei) (m : Nat) (hm : 0 < m) (e : Ergebnis) (h : ermittlung ps m = some e) :
    (e.zeilen.map fun z => z.grundmandate + z.zweites).sum + e.restmandate = m ∧ 0 < e.restmandate := by
  unfold ermittlung at h
  split at h
  · omega
  · simp only [Option.some.injEq] at h
    subst h
    have hb : ((ps.map fun p => (⟨regional (zahl ps m) p, grundmandate (zahl ps m) p, teilnahme (zahl ps m) p,
          zweites (zahl ps m) p⟩ : Zeile)).map fun z => z.grundmandate + z.zweites).sum ≤
        ((ps.map parteisumme).map (· / zahl ps m)).sum := by
      rw [List.map_map, List.map_map]
      have hw := zahl_pos ps m
      generalize zahl ps m = w at hw ⊢
      clear hm
      induction ps with
      | nil => simp
      | cons p ps ih =>
        simp only [List.map_cons, List.sum_cons, Function.comp]
        have := zeile_le w hw p
        exact Nat.add_le_add this ih
    have hlt := wahlzahl_immer_restmandate (ps.map parteisumme) m hm
    change ((ps.map parteisumme).map (· / zahl ps m)).sum < m at hlt
    dsimp only
    omega

/-- Zwei Regionalwahlkreise, drei Parteien, 9 Mandate (Wahlzahl 1001): Die Partei ohne Grundmandat nimmt nur teil, wenn
    sie die Hürde bundesweit erreicht. -/
theorem beispiel :
    ermittlung [⟨[3000, 2500], true⟩, ⟨[1500, 1000], true⟩, ⟨[500, 500], false⟩] 9 =
      some ⟨1001, [⟨[2, 2], 4, true, 1⟩, ⟨[1, 0], 1, true, 1⟩, ⟨[0, 0], 0, false, 0⟩], 2⟩ := by decide

/-- Dieselbe Partei mit der Hürde bundesweit erhält im zweiten Verfahren ein Mandat (1000 von Wahlzahl 1001 reicht noch
    nicht). Ohne Mandate im Landeswahlkreis gibt es keine Rechnung. -/
theorem beispiel_grenze :
    ermittlung [⟨[1001, 0], false⟩, ⟨[1000, 0], true⟩] 2 = some ⟨1001, [⟨[1, 0], 1, true, 0⟩, ⟨[0, 0], 0, true, 0⟩], 1⟩ ∧
    ermittlung [⟨[5], true⟩] 0 = none := by decide

end AustrianLawLean.NRWO.Landeswahlkreis
