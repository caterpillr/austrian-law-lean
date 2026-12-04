import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Testierfähigkeit nach dem Alter (§§ 21 Abs 2, 566, 568, 569, 584 ABGB)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 21: NOR40192976, § 566: NOR40172845,
§ 568: NOR40172847, § 569: NOR40279765, § 584: NOR40173035.

§ 566 ABGB: „Testierfähig ist, wer die Bedeutung und die Folgen seiner letztwilligen Verfügung
verstehen und sich entsprechend verhalten kann.“

§ 568 ABGB: „Wer behauptet, dass ein sonst nach § 566 testierunfähiger Verstorbener bei Erklärung des
letzten Willens testierfähig war (lichter Augenblick), hat dies zu beweisen.“

§ 569 ABGB: „Unmündige Personen sind testierunfähig. Mündige Minderjährige können – ausgenommen im
Notfall (§ 584) – nur mündlich vor einem Notar testieren. Der Notar hat sich davon zu überzeugen, dass
die Erklärung des letzten Willens frei und überlegt erfolgt. Die Erklärung des letzten Willens und das
Ergebnis der Erhebungen sind in einem Protokoll festzuhalten.“

§ 584 Abs 1 ABGB (Auszug): „Droht aus Sicht des letztwillig Verfügenden unmittelbar die begründete
Gefahr, dass er stirbt oder die Testierfähigkeit verliert, bevor er seinen letzten Willen auf andere
Weise zu erklären vermag, so kann er seinen letzten Willen in Gegenwart von zwei Zeugen fremdhändig
(§ 579) oder mündlich erklären.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0021949** (3Ob525/94; 3Ob220/22g; 2Ob12/24i u. a., `ECLI:AT:OGH0002:1994:RS0021949`):
  „Es ist herrschende Auffassung, dass die nach § 569 Satz 4 ABGB ins Protokoll aufzunehmende Erklärung
  über die Prüfung der Testierfähigkeit und deren Ergebnis eine Formvorschrift somit ein
  Gültigkeitserfordernis ist, deren Verletzung die Erklärung des letzten Willens ungültig macht.“
* **OGH RS0123218** (6Ob282/07z; 3Ob220/22g, `ECLI:AT:OGH0002:2008:RS0123218`): Die Prüfung, ob die
  Erklärung frei und überlegt erfolgt, ist im zeitlichen und räumlichen Zusammenhang mit der
  Testamentserrichtung zu protokollieren.

## Befunde

* Zwei Altersgrenzen: Unter 14 (unmündig, § 21 Abs 2 ABGB) gilt ein absolutes Verbot — selbst vor dem
  Notar und selbst im Notfall nach § 584 ist kein wirksames Testament möglich (`unmuendig_nie_testierfaehig`).
* Zwischen 14 und 17 (mündige Minderjährige) ist Testieren möglich, aber streng formgebunden: kein
  eigenhändiges und kein gewöhnliches fremdhändiges Testament, sondern nur mündlich vor einem Notar
  (mit Protokollierung der Prüfung, RS0021949) oder als Nottestament nach § 584
  (`muendig_minderjaehrig_kein_privattestament`, `muendig_minderjaehrig_moeglich`,
  `ohne_protokoll_ungueltig`).
* In der geltenden Fassung des § 569 ABGB (NOR40279765) ist nur noch der Notar genannt; das frühere
  mündliche gerichtliche Testament besteht hier nicht mehr.
* Ab 18 (Volljährigkeit) stehen alle ordentlichen Testierformen offen (eigenhändig, fremdhändig,
  mündlich vor dem Notar), sofern die Einsichtsfähigkeit nach § 566 vorliegt
  (`ab_18_jede_ordentliche_form`). Das Nottestament nach § 584 bleibt in jedem Alter an die
  unmittelbare Gefahr gebunden.
* Was ein Jüngerer wirksam errichten kann, kann bei sonst gleichen Umständen auch ein Älterer
  (`aelter_nie_weniger`).

## Nicht modelliert

* Die inneren Voraussetzungen der Testierfähigkeit nach § 566 (Verstehen von Bedeutung und Folgen) und
  der lichte Augenblick (§ 568): Parameter `einsichtsfaehig`.
* Die allgemeinen Formvorschriften der einzelnen Testamentsformen (§§ 578, 579, 584 Abs 1 Satz 2
  Zeugenbestätigung, § 584 Abs 2 Dreimonatsfrist nach Wegfall der Gefahr).
* Stellvertretung: Testieren ist höchstpersönlich; die Einwilligung der Eltern ersetzt § 569 nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Testierfaehigkeit

open Geschaeftsfaehigkeit

/-- Die für die Altersgrenze relevanten Formen einer letztwilligen Verfügung. -/
inductive Form
  /-- Eigenhändiges Testament (§ 578 ABGB). -/
  | eigenhaendig
  /-- Gewöhnliches fremdhändiges Testament (§ 579 ABGB). -/
  | fremdhaendig
  /-- Mündliches Testament vor einem Notar (§ 569 Satz 2 ABGB). -/
  | muendlichNotar
  /-- Nottestament bei unmittelbarer Gefahr (§ 584 ABGB). -/
  | nottestament
  deriving DecidableEq, Repr

/-- Angaben zu einer letztwilligen Verfügung. -/
structure Testament where
  alter : Nat
  /-- § 566 ABGB: Fähigkeit, Bedeutung und Folgen zu verstehen und sich danach zu verhalten. -/
  einsichtsfaehig : Bool
  form : Form
  /-- § 569 Satz 3 und 4 ABGB (OGH RS0021949): Der Notar hat sich von freier und überlegter Erklärung
      überzeugt und das Ergebnis der Erhebungen im Protokoll festgehalten. -/
  notarProtokollGeprueft : Bool
  /-- § 584 Abs 1 ABGB: unmittelbare begründete Gefahr (nur für `.nottestament` erheblich). -/
  notfall : Bool
  deriving DecidableEq, Repr

/-- Ist die letztwillige Verfügung nach §§ 566, 569, 584 ABGB wirksam? -/
def Testament.wirksam (t : Testament) : Bool :=
  if !t.einsichtsfaehig then false
  else if unmuendig t.alter then false
  else if minderjaehrig t.alter then
    match t.form with
    | .muendlichNotar => t.notarProtokollGeprueft
    | .nottestament => t.notfall
    | .eigenhaendig | .fremdhaendig => false
  else
    match t.form with
    | .nottestament => t.notfall
    | _ => true

/-- Unter 14 (unmündig) ist niemand testierfähig — unabhängig von Einsichtsfähigkeit, Form, Notar
    oder Notfall. -/
theorem unmuendig_nie_testierfaehig (t : Testament) (h : t.alter < 14) : t.wirksam = false := by
  have hu : unmuendig t.alter = true := by simp [unmuendig]; omega
  cases he : t.einsichtsfaehig <;> simp [Testament.wirksam, he, hu]

/-- Ein mündiger Minderjähriger (14 bis 17) kann kein eigenhändiges oder gewöhnliches fremdhändiges
    Testament errichten. -/
theorem muendig_minderjaehrig_kein_privattestament (t : Testament) (h18 : t.alter < 18)
    (hf : t.form = .eigenhaendig ∨ t.form = .fremdhaendig) : t.wirksam = false := by
  have hm : minderjaehrig t.alter = true := by simp [minderjaehrig]; omega
  cases he : t.einsichtsfaehig
  · simp [Testament.wirksam, he]
  · cases hu : unmuendig t.alter
    · rcases hf with h | h <;> simp [Testament.wirksam, he, hu, hm, h]
    · simp [Testament.wirksam, he, hu]

/-- Ein mündiger Minderjähriger kann wirksam mündlich vor einem Notar testieren (wenn geprüft und
    protokolliert) oder im Notfall nach § 584. -/
theorem muendig_minderjaehrig_moeglich :
    Testament.wirksam ⟨16, true, .muendlichNotar, true, false⟩ = true ∧
    Testament.wirksam ⟨16, true, .nottestament, false, true⟩ = true ∧
    Testament.wirksam ⟨16, true, .eigenhaendig, false, false⟩ = false := by
  decide

/-! ## Rechtsprechung -/

/-- OGH RS0021949 (`ECLI:AT:OGH0002:1994:RS0021949`): Fehlt beim mündlichen Notariatstestament eines
    mündigen Minderjährigen die Protokollierung der Prüfung nach § 569 Satz 4 ABGB, ist das Testament
    ungültig. -/
theorem ohne_protokoll_ungueltig (t : Testament) (h18 : t.alter < 18)
    (hf : t.form = .muendlichNotar) (hp : t.notarProtokollGeprueft = false) :
    t.wirksam = false := by
  have hm : minderjaehrig t.alter = true := by simp [minderjaehrig]; omega
  cases he : t.einsichtsfaehig
  · simp [Testament.wirksam, he]
  · cases hu : unmuendig t.alter <;> simp [Testament.wirksam, he, hu, hm, hf, hp]

/-- Ab 18 genügt bei Einsichtsfähigkeit jede ordentliche Form (auch eigenhändig, ohne Notar). -/
theorem ab_18_jede_ordentliche_form (t : Testament) (h18 : 18 ≤ t.alter)
    (he : t.einsichtsfaehig = true) (hnot : t.form ≠ .nottestament) : t.wirksam = true := by
  have hu : unmuendig t.alter = false := by simp [unmuendig]; omega
  have hm : minderjaehrig t.alter = false := by simp [minderjaehrig]; omega
  cases hf : t.form <;> simp_all [Testament.wirksam]

/-- Was ein Jüngerer wirksam testieren kann, kann bei sonst gleichen Umständen auch ein Älterer. -/
theorem aelter_nie_weniger (t : Testament) (b : Nat) (hab : t.alter ≤ b) (h : t.wirksam = true) :
    ({ t with alter := b } : Testament).wirksam = true := by
  have h14 : unmuendig b = true → unmuendig t.alter = true := by simp [unmuendig]; omega
  have h18 : minderjaehrig b = true → minderjaehrig t.alter = true := by simp [minderjaehrig]; omega
  revert h h14 h18
  simp only [Testament.wirksam]
  generalize unmuendig t.alter = u1
  generalize unmuendig b = u2
  generalize minderjaehrig t.alter = m1
  generalize minderjaehrig b = m2
  generalize t.einsichtsfaehig = ei
  generalize t.form = fo
  generalize t.notarProtokollGeprueft = pr
  generalize t.notfall = nf
  cases fo <;> revert u1 u2 m1 m2 ei pr nf <;> decide

end AustrianLawLean.ABGB.Testierfaehigkeit
