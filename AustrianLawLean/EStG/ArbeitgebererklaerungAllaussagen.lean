import AustrianLawLean.EStG.Arbeitgebererklaerung

/-!
# Mitteilung und Erklärung gegenüber dem Arbeitgeber (§§ 128, 129 EStG 1988): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.Arbeitgebererklaerung` für **alle** Eingaben (alle Vorlagenlisten, alle Meldetage, alle Geburtsdaten, alle Monate),
wo das Ausgangsmodul Einzelwerte prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Fassung und Dokumentnummern der
Bestimmungen stehen im Kopf von `EStG.Arbeitgebererklaerung`. Alle Sätze gelten für das **Modell** dieses Moduls (Monatsfrist als ‚gleicher Tag des Folgemonats‘,
Vollendung des 18. Lebensjahres am Geburtstag), nicht unmittelbar für den Gesetzestext; was ein Satz über das Gesetz sagt, steht in seinem Docstring.

## Befunde

* **Eine Erklärung, ein Arbeitgeber (`vorlagen_zulaessig_gdw`, `vorlagen_teilliste`, `vorlagen_neues_paar`):** Die Listenprüfung ist genau die Aussage ‚zwei Vorlagen
  desselben Anspruchsberechtigten für dasselbe Kind nennen denselben Arbeitgeber‘; eine Teilliste einer zulässigen Liste ist zulässig, und eine Vorlage für ein bisher nicht
  vorkommendes Paar aus Anspruchsberechtigtem und Kind verletzt die Regel nie.
* **Meldefrist (`meldung_im_folgemonat_gdw`, `meldung_spaeter_als_folgemonat`, `meldung_im_selben_monat`, `meldung_rechtzeitig_abwaerts`):** Im Folgemonat ist die Meldung genau dann
  rechtzeitig, wenn ihr Tag nicht nach dem Tag der Änderung liegt (auch wenn der Folgemonat kürzer ist); später als im Folgemonat nie; im Monat der Änderung immer; und wer an einem Tag
  rechtzeitig ist, war es an jedem früheren auch. Lesart: gleicher Tag des Folgemonats.
* **Monat des 18. Geburtstags (`lesarten_monat18_gdw`; `monat18_gleicher_monat` ausgewiesen: Entfaltung):** Für jedes gültige Geburtsdatum liegt der Monat im Jahr plus 18 und im Geburtsmonat; die beiden Lesarten
  (‚Vollendung am Geburtstag‘ und ‚mit Ablauf des Vortags‘) gehen genau dann auseinander, wenn das Kind an einem Monatsersten geboren ist (auch bei einem 29. Februar bleibt der Geburtsmonat).
* **Sperren des Familienbonus Plus (`fbpSperre_*`):** Ohne Familienbeihilfenanspruch ist jeder Monat gesperrt; mit beiden neuen Erklärungen ist bei Anspruch nie etwas gesperrt; der Monat des
  18. Geburtstags selbst ist bei Anspruch und einem anderen Anteil als ‚zur Gänze‘ nie gesperrt und jeder spätere Monat bei Anspruch ohne neue Erklärung nach Z 4 gesperrt (für jede Aufteilung); bei ‚zur Gänze‘ sperrt Z 5 ohne neue Erklärung nach Z 5 genau die Monate nach dem Voraussetzungsmonat (und bei keinem anderen Anteil etwas); und bei gleichbleibendem Anspruch und gleichbleibenden Erklärungen endet eine einmal eingetretene Sperre in einem späteren Monat nicht (eine neue Erklärung beendet sie nach Z 4 Satz 2 und Z 5 Satz 2).
  Dass eine neue Erklärung nach Z 5 die Sperre bei ‚zur Gänze‘ aufhebt, ist eine Lesart des Ausgangsmoduls: Z 5 Satz 2 verlangt die Erklärung, erlaubt die Berücksichtigung zur Gänze danach aber nicht ausdrücklich.
* **Haftungsobergrenze (`haftungsobergrenze_*`):** (Ausgewiesen: Entfaltung einer Differenz natürlicher Zahlen.) Sie ist nie größer als der richtig berechnete Betrag, genau dann null, wenn mindestens so viel einbehalten wurde, wie richtig war, und steigt
  mit dem Einbehalt nie (Cent).
* **Wirkung der Änderung (`aenderungWirksamAb_*`):** Die Wirkung einer Erklärung, die das Modell als Änderung der Höhe bei gleichbleibenden Verhältnissen behandelt (Z 3), beginnt am 1. Jänner des Folgejahres (`aenderungWirksamAb_folgejahr`, ausgewiesen: Entfaltung) und liegt nach dem Tag der Erklärung; Erklärungen desselben Jahres wirken am selben Tag.
* **Anteile (`aufteilungInErklaerung_gdw`):** Die genannten Anteile sind genau die mit mindestens einem Viertel.

## Mutationstest

Geprüft am 21. Dezember 2026 mit `tools/mutiere.py` an einer Einzeldatei, die die Definitionen von `EStG.Arbeitgebererklaerung` ohne deren Beispielsätze mit den Sätzen dieses Moduls vereinigt (die
Sätze des Ausgangsmoduls hätten sonst jeden Mutanten schon getötet): 84 Mutanten, 82 gültig, 42 getötet, 2 ungültig. Alle Mutanten in `fbpSperre`, `meldungRechtzeitig`, `monatDes18Geburtstags`, `monatDes18GeburtstagsVortag`,
`haftungsobergrenzeCent`, `aenderungWirksamAb`, `familienbonusVorlagenZulaessig` und `aufteilungInErklaerung` sind getötet (zwei Lücken, Z 5 „zur Gänze“ und das Jahr in `aenderungWirksamAb`, schlossen `fbpSperre_z5` und
`aenderungWirksamAb_folgejahr`). Die 40 Überlebenden liegen in `pflichtangaben128`, `formErfuellt`, `erklaerungsangaben`, `absetzbetragErklaerungZulaessig` und `erklaerungsform`, die dieses Modul nicht berührt (ihre Einzelsätze stehen im Ausgangsmodul).
Sätze ohne brechenden Mutanten: `vorlagen_teilliste` und `vorlagen_neues_paar` (folgen aus `vorlagen_zulaessig_gdw`, das Killer hat), die Hilfssätze `plusMonate_eins_dez` und `plusMonate_eins` (eigenes Gewicht in den Meldefristsätzen) und
`aenderungWirksamAb_jahr` (hängt nur am Jahr der Erklärung; gleichwertige Mutanten).

## Nicht modelliert

Nur Allaussagen zu bestehenden Definitionen; nicht bewiesen sind Aussagen über das Zusammenspiel mit dem Steuerabzug (§ 82) und über Lesarten, die das Ausgangsmodul nicht führt.

Fristverschiebung (§ 108 Abs 3 BAO oder § 903 ABGB) bei Fristende an einem Samstag, Sonntag oder Feiertag: im Ausgangsmodul nicht modelliert, daher auch hier nicht; ob sie für die Meldung nach Abs 4 gilt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 128, 129 EStG 1988 (Allaussagen) | `vorlagen_zulaessig_gdw`, `meldung_im_folgemonat_gdw`, `lesarten_monat18_gdw`, `fbpSperre_monoton`

namespace AustrianLawLean.EStG.Arbeitgebererklaerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.Absetzbetraege (Aufteilung)

/-! ## Vorlagen (Abs 6 Z 1) -/

/-- Lesart: Abs 6 Z 1 sagt nicht „gleichzeitig“ (anders als Abs 5); das Modell verbietet auch aufeinanderfolgende Arbeitgeber, wenn beide Vorlagen in der Liste stehen. Die Listenprüfung `familienbonusVorlagenZulaessig` sagt genau: Je zwei Vorlagen desselben Anspruchsberechtigten für dasselbe Kind nennen denselben Arbeitgeber
    (Abs 6 Z 1: „nur einem“; Lesart: gleichzeitige Vorlagen bei demselben Arbeitgeber sind kein Verstoß). -/
theorem vorlagen_zulaessig_gdw (l : List Vorlage) :
    familienbonusVorlagenZulaessig l = true ↔
      ∀ v ∈ l, ∀ w ∈ l, v.anspruchsberechtigter = w.anspruchsberechtigter → v.kind = w.kind → v.arbeitgeber = w.arbeitgeber := by
  simp only [familienbonusVorlagenZulaessig, List.all_eq_true, List.mem_filter, Bool.and_eq_true, beq_iff_eq]
  constructor
  · intro h v hv w hw h1 h2
    exact (h w hw v ⟨hv, h1, h2⟩)
  · intro h w hw v ⟨hv, h1, h2⟩
    exact (h v hv w hw h1 h2)

/-- Eine Teilliste einer zulässigen Liste ist zulässig (die Regel verbietet nur Paare von Vorlagen). -/
theorem vorlagen_teilliste (l l' : List Vorlage) (h : ∀ v ∈ l', v ∈ l) (hz : familienbonusVorlagenZulaessig l = true) :
    familienbonusVorlagenZulaessig l' = true := by
  rw [vorlagen_zulaessig_gdw] at hz ⊢
  intro v hv w hw
  exact hz v (h v hv) w (h w hw)

/-- Eine Vorlage für ein Paar aus Anspruchsberechtigtem und Kind, das in der Liste noch nicht vorkommt, macht eine zulässige Liste nicht unzulässig. -/
theorem vorlagen_neues_paar (l : List Vorlage) (v : Vorlage)
    (hneu : ∀ w ∈ l, ¬ (w.anspruchsberechtigter = v.anspruchsberechtigter ∧ w.kind = v.kind))
    (hz : familienbonusVorlagenZulaessig l = true) : familienbonusVorlagenZulaessig (v :: l) = true := by
  rw [vorlagen_zulaessig_gdw] at hz ⊢
  intro a ha b hb h1 h2
  by_cases hav : a = v <;> by_cases hbv : b = v
  · subst hav; subst hbv; rfl
  · subst hav
    have hb' : b ∈ l := (List.mem_cons.mp hb).resolve_left hbv
    exact absurd ⟨h1.symm, h2.symm⟩ (hneu b hb')
  · subst hbv
    have ha' : a ∈ l := (List.mem_cons.mp ha).resolve_left hav
    exact absurd ⟨h1, h2⟩ (hneu a ha')
  · exact hz a ((List.mem_cons.mp ha).resolve_left hav) b ((List.mem_cons.mp hb).resolve_left hbv) h1 h2

example : familienbonusVorlagenZulaessig [⟨1, 1, 1⟩, ⟨1, 2, 2⟩] = true ∧
    familienbonusVorlagenZulaessig (⟨2, 1, 5⟩ :: [⟨1, 1, 1⟩, ⟨1, 2, 2⟩]) = true ∧
    familienbonusVorlagenZulaessig [⟨1, 1, 1⟩] = true := by decide

example (h : ∀ w ∈ [(⟨1, 1, 1⟩ : Vorlage)], ¬ (w.anspruchsberechtigter = 2 ∧ w.kind = 1)) :
    familienbonusVorlagenZulaessig [(⟨2, 1, 3⟩ : Vorlage), ⟨1, 1, 1⟩] = true :=
  vorlagen_neues_paar [⟨1, 1, 1⟩] ⟨2, 1, 3⟩ h (by decide)

/-! ## Meldefrist (Abs 4 Satz 1) -/

/-- Hilfssatz: Die Monatsfrist von einem Monat im Dezember (Klemmung auf 31). -/
theorem plusMonate_eins_dez (a : Datum) (h : a.monat = 12) :
    Datum.plusMonate a 1 = ⟨a.jahr + 1, 1, min a.tag 31⟩ := by
  simp [Datum.plusMonate, h, Datum.tageImMonat]

/-- Hilfssatz: Die Monatsfrist von einem Monat außerhalb des Dezembers. -/
theorem plusMonate_eins (a : Datum) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) (h : a.monat ≠ 12) :
    Datum.plusMonate a 1 = ⟨a.jahr, a.monat + 1, min a.tag (Datum.tageImMonat a.jahr (a.monat + 1))⟩ := by
  have e1 : (a.monat - 1 + 1) / 12 = 0 := by omega
  have e2 : (a.monat - 1 + 1) % 12 + 1 = a.monat + 1 := by omega
  simp [Datum.plusMonate, e1, e2]

/-- Im Folgemonat der Änderung ist die Meldung genau dann rechtzeitig, wenn ihr Tag nicht nach dem Tag der Änderung liegt; ein kürzerer Folgemonat ändert daran nichts
    (Lesart: gleicher Tag des Folgemonats, bei kürzerem Monat dessen letzter Tag). Für jedes gültige Änderungs- und Meldedatum. -/
theorem meldung_im_folgemonat_gdw (a m : Datum) (ha : a.gueltig = true) (hm : m.gueltig = true)
    (hj : m.jahr = (if a.monat = 12 then a.jahr + 1 else a.jahr)) (hmo : m.monat = (if a.monat = 12 then 1 else a.monat + 1)) :
    meldungRechtzeitig a m = true ↔ m.tag ≤ a.tag := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha hm
  obtain ⟨⟨⟨ha1, ha2⟩, ha3⟩, ha4⟩ := ha
  obtain ⟨⟨⟨hm1, hm2⟩, hm3⟩, hm4⟩ := hm
  simp only [meldungRechtzeitig, Anwendungsbeginn.monatsfristEingehalten]
  by_cases h12 : a.monat = 12
  · rw [plusMonate_eins_dez a h12]
    simp only [h12, ite_true] at hj hmo
    rw [hj, hmo] at hm4
    simp [Datum.tageImMonat] at hm4
    simp [Datum.le, hj, hmo]
    omega
  · rw [plusMonate_eins a ha1 ha2 h12]
    simp only [h12, ite_false] at hj hmo
    rw [hj, hmo] at hm4
    simp [Datum.le, hj, hmo]
    omega


/-- Später als im Folgemonat der Änderung ist die Meldung nie rechtzeitig (Monatsabstand von mehr als einem Monat, für jedes Datum). -/
theorem meldung_spaeter_als_folgemonat (a m : Datum) (ha1 : 1 ≤ a.monat) (ha2 : a.monat ≤ 12) (hm1 : 1 ≤ m.monat) (hm2 : m.monat ≤ 12) (h : 12 * a.jahr + a.monat + 1 < 12 * m.jahr + m.monat) :
    meldungRechtzeitig a m = false := by
  simp only [meldungRechtzeitig, Anwendungsbeginn.monatsfristEingehalten]
  by_cases h12 : a.monat = 12
  · rw [plusMonate_eins_dez a h12]
    simp [Datum.le]
    omega
  · rw [plusMonate_eins a ha1 ha2 h12]
    simp [Datum.le]
    omega


/-- Im Monat der Änderung (am Tag selbst oder danach im selben Monat) ist die Meldung für jeden Tag rechtzeitig. -/
theorem meldung_im_selben_monat (a m : Datum) (ha : a.gueltig = true) (hj : m.jahr = a.jahr) (hmo : m.monat = a.monat) :
    meldungRechtzeitig a m = true := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha
  obtain ⟨⟨⟨ha1, ha2⟩, ha3⟩, ha4⟩ := ha
  simp only [meldungRechtzeitig, Anwendungsbeginn.monatsfristEingehalten]
  by_cases h12 : a.monat = 12
  · rw [plusMonate_eins_dez a h12]
    simp [Datum.le, hj]
    try omega
  · rw [plusMonate_eins a ha1 ha2 h12]
    simp [Datum.le, hj]
    try omega


/-- Wer an einem Tag rechtzeitig meldet, hätte an jedem früheren Tag auch rechtzeitig gemeldet (Monotonie der Monatsfrist in der Meldung). -/
theorem meldung_rechtzeitig_abwaerts (a m m' : Datum) (h : Datum.le m' m = true) (hr : meldungRechtzeitig a m = true) :
    meldungRechtzeitig a m' = true := by
  simp only [meldungRechtzeitig, Anwendungsbeginn.monatsfristEingehalten, Datum.le] at hr h ⊢
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hr h ⊢
  omega


example : meldungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = true ∧ meldungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩ = false ∧
    meldungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 3, 31⟩ = true ∧ meldungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 1⟩ = false ∧
    meldungRechtzeitig ⟨2026, 12, 20⟩ ⟨2027, 1, 20⟩ = true ∧ meldungRechtzeitig ⟨2026, 12, 20⟩ ⟨2027, 1, 21⟩ = false := by decide +kernel

/-! ## Monat des 18. Geburtstags (Abs 6 Z 4) -/

/-- Der Monat des 18. Geburtstags liegt im Geburtsmonat des Jahres plus 18 (auch beim 29. Februar; ausgewiesen: Entfaltung von `Datum.geburtstag`). -/
theorem monat18_gleicher_monat (geb : Datum) : monatDes18Geburtstags geb = (geb.jahr + 18, geb.monat) := by
  simp [monatDes18Geburtstags, Datum.geburtstag]

/-- Die beiden Lesarten der Vollendung (‚am Geburtstag‘ und ‚mit Ablauf des Vortags‘) nennen für ein gültiges Geburtsdatum genau dann denselben Monat, wenn das Kind
    nicht an einem Monatsersten geboren ist (Geburtstag nach § 902 Abs 2 ABGB mit Klemmung). -/
theorem lesarten_monat18_gdw (geb : Datum) (hg : geb.gueltig = true) :
    monatDes18GeburtstagsVortag geb = monatDes18Geburtstags geb ↔ geb.tag ≠ 1 := by
  have hp := Datum.tageImMonat_28_31 (geb.jahr + 18) geb.monat
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hg
  have hp := hp h1 h2
  have hp : 2 ≤ Datum.tageImMonat (geb.jahr + 18) geb.monat := by omega
  unfold monatDes18GeburtstagsVortag monatDes18Geburtstags Datum.vortag
  generalize hg : Datum.geburtstag geb 18 = g
  have hgj : g.jahr = geb.jahr + 18 := by rw [← hg]; rfl
  have hgm : g.monat = geb.monat := by rw [← hg]; rfl
  have hgt : g.tag = min geb.tag (Datum.tageImMonat (geb.jahr + 18) geb.monat) := by rw [← hg]; rfl
  constructor
  · intro h heq
    have e : g.tag = 1 := by omega
    by_cases hc : 1 < g.tag
    · omega
    · by_cases hc2 : 1 < g.monat
      · simp [hc, hc2] at h; omega
      · simp [hc, hc2] at h; omega
  · intro h
    have e : 1 < g.tag := by omega
    simp [e, hgj, hgm]


example : monatDes18Geburtstags ⟨2012, 2, 29⟩ = (2030, 2) ∧ monatDes18GeburtstagsVortag ⟨2012, 2, 29⟩ = (2030, 2) ∧
    monatDes18GeburtstagsVortag ⟨2012, 3, 1⟩ = (2030, 2) ∧ monatDes18GeburtstagsVortag ⟨2012, 1, 1⟩ = (2029, 12) := by decide +kernel

/-! ## Sperren des Familienbonus Plus (Abs 6 Z 2, 4, 5) -/

/-- Irreflexivität der Monatsordnung: kein Monat liegt nach sich selbst. -/
theorem monatNach_irrefl (a : Nat × Nat) : monatNach a a = false := by
  simp [monatNach]

/-- Transitivität der Monatsordnung. -/
theorem monatNach_trans (a b c : Nat × Nat) (h1 : monatNach a b = true) (h2 : monatNach b c = true) : monatNach a c = true := by
  simp only [monatNach, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- Ohne Anspruch auf Familienbeihilfe ist jeder Monat gesperrt (Z 2), für alle Monate, Geburtsdaten und Erklärungen. -/
theorem fbpSperre_ohne_anspruch (monat : Nat × Nat) (geburt : Datum) (n18 : Bool) (a : Aufteilung) (vm : Option (Nat × Nat)) (n5 : Bool) :
    fbpSperre monat geburt false n18 a vm n5 = .gesperrt := by
  simp [fbpSperre]

/-- Mit Anspruch und mit beiden neuen Erklärungen sperrt `fbpSperre` (Z 2, 4 und 5) in keinem Monat; Z 1 und Z 3 prüft die Funktion nicht. Zu Z 5 ist das eine Lesart des Ausgangsmoduls (siehe `fbpSperre_z5`). -/
theorem fbpSperre_mit_neuen_erklaerungen (monat : Nat × Nat) (geburt : Datum) (a : Aufteilung) (vm : Option (Nat × Nat)) :
    fbpSperre monat geburt true true a vm true = .nichtGesperrt := by
  cases a <;> cases vm <;> simp [fbpSperre]

/-- Der Monat des 18. Geburtstags selbst ist bei Anspruch nie gesperrt, wenn nicht „zur Gänze“ mit abgelaufenem Voraussetzungsmonat berücksichtigt wird (hier: Anteil nicht „zur Gänze“). -/
theorem fbpSperre_monat18_frei (geburt : Datum) (n18 : Bool) (a : Aufteilung) (ha : a ≠ .ganz) (vm : Option (Nat × Nat)) (n5 : Bool) :
    fbpSperre (monatDes18Geburtstags geburt) geburt true n18 a vm n5 = .nichtGesperrt := by
  cases a <;> simp_all [fbpSperre, monatNach_irrefl]

/-- Jeder Monat nach dem des 18. Geburtstags ist bei Anspruch ohne neue Erklärung gesperrt (Z 4 Satz 1 und 2), für jede Aufteilung. -/
theorem fbpSperre_nach_monat18 (monat : Nat × Nat) (geburt : Datum) (a : Aufteilung) (vm : Option (Nat × Nat)) (n5 : Bool)
    (h : monatNach monat (monatDes18Geburtstags geburt) = true) :
    fbpSperre monat geburt true false a vm n5 = .gesperrt := by
  simp [fbpSperre, h]

/-- Z 5: Bei Berücksichtigung „zur Gänze“ mit Voraussetzungsmonat `vm` ist bei Anspruch und neuer Erklärung nach Z 4 genau der Monat gesperrt, der nach `vm` liegt, wenn
    keine neue Erklärung nach Z 5 vorliegt; mit neuer Erklärung nach Z 5 nie.
    **Lesart des Ausgangsmoduls:** Z 5 Satz 2 verlangt nach Ablauf des Monats eine neue Erklärung, erlaubt die Berücksichtigung zur Gänze danach aber nicht ausdrücklich (anders als Z 4 Satz 2);
    Satz 1 spricht dafür, dass es dann auf die Voraussetzungen ankommt. -/
theorem fbpSperre_z5 (monat vm : Nat × Nat) (geburt : Datum) :
    fbpSperre monat geburt true true .ganz (some vm) false = (if monatNach monat vm = true then .gesperrt else .nichtGesperrt) ∧
    fbpSperre monat geburt true true .ganz (some vm) true = .nichtGesperrt := by
  constructor <;> cases h : monatNach monat vm <;> simp [fbpSperre, h]

/-- Z 5 gilt nur für „zur Gänze“: bei jedem anderen Anteil sperrt sie nichts (Anspruch und neue Erklärung nach Z 4 vorausgesetzt). -/
theorem fbpSperre_z5_nur_ganz (monat : Nat × Nat) (geburt : Datum) (a : Aufteilung) (ha : a ≠ .ganz) (vm : Option (Nat × Nat)) (n5 : Bool) :
    fbpSperre monat geburt true true a vm n5 = .nichtGesperrt := by
  cases a <;> simp_all [fbpSperre]

/-- Bei gleichbleibendem Anspruch und gleichbleibenden Erklärungen endet eine Sperre in einem späteren Monat nicht (Monotonie in der Zeit; nach Z 4 Satz 2 und Z 5 Satz 2 beendet erst eine neue Erklärung die Sperre). -/
theorem fbpSperre_monoton (monat monat' : Nat × Nat) (geburt : Datum) (anspruch n18 : Bool) (a : Aufteilung) (vm : Option (Nat × Nat)) (n5 : Bool)
    (hm : monatNach monat' monat = true ∨ monat' = monat) (h : fbpSperre monat geburt anspruch n18 a vm n5 = .gesperrt) :
    fbpSperre monat' geburt anspruch n18 a vm n5 = .gesperrt := by
  rcases hm with hm | rfl
  · cases anspruch
    · exact fbpSperre_ohne_anspruch _ _ _ _ _ _
    · by_cases hb : (monatNach monat' (monatDes18Geburtstags geburt) && !n18) = true
      · simp [fbpSperre, hb]
      · have hb0 : (monatNach monat (monatDes18Geburtstags geburt) && !n18) = false := by
          cases h1 : monatNach monat (monatDes18Geburtstags geburt) <;> cases h2 : n18 <;> simp_all [monatNach_trans _ _ _ hm]
        cases a <;> cases vm <;> simp_all [fbpSperre]
        all_goals
          cases h5 : n5
          all_goals simp_all [monatNach_trans _ _ _ hm]
  · exact h

example : fbpSperre (2028, 5) ⟨2010, 5, 20⟩ true false .halb none false = .nichtGesperrt ∧
    fbpSperre (2028, 6) ⟨2010, 5, 20⟩ true false .halb none false = .gesperrt ∧
    fbpSperre (2030, 1) ⟨2010, 5, 20⟩ true false .halb none false = .gesperrt ∧
    fbpSperre (2026, 9) ⟨2010, 5, 20⟩ true true .ganz (some (2026, 8)) true = .nichtGesperrt ∧
    fbpSperre (2026, 9) ⟨2010, 5, 20⟩ false true .ganz none true = .gesperrt := by decide +kernel

/-! ## Haftungsobergrenze (Abs 7) -/

/-- Die Haftungsobergrenze übersteigt nie den richtig berechneten Betrag (ausgewiesen: Entfaltung der Differenz). -/
theorem haftungsobergrenze_le (r e : Nat) : haftungsobergrenzeCent r e ≤ r := by
  simp [haftungsobergrenzeCent]

/-- Die Obergrenze ist genau dann null, wenn mindestens so viel einbehalten wurde, wie nach den bekannten Verhältnissen richtig war. -/
theorem haftungsobergrenze_null_gdw (r e : Nat) : haftungsobergrenzeCent r e = 0 ↔ r ≤ e := by
  simp [haftungsobergrenzeCent]; omega

/-- Mehr Einbehalt hebt die Obergrenze nie (die Obergrenze ist antiton im Einbehalt). -/
theorem haftungsobergrenze_anti (r e e' : Nat) (h : e ≤ e') : haftungsobergrenzeCent r e' ≤ haftungsobergrenzeCent r e := by
  simp [haftungsobergrenzeCent]; omega

/-- Einbehalt und Obergrenze decken den richtigen Betrag: `r ≤ e + Obergrenze`, mit Gleichheit, wenn zu wenig einbehalten wurde. -/
theorem haftungsobergrenze_deckt (r e : Nat) :
    r ≤ e + haftungsobergrenzeCent r e ∧ (e ≤ r → e + haftungsobergrenzeCent r e = r) := by
  simp [haftungsobergrenzeCent]; omega

example : haftungsobergrenzeCent 50000 42000 = 8000 ∧ haftungsobergrenzeCent 50000 50000 = 0 ∧ haftungsobergrenzeCent 50000 50001 = 0 ∧
    haftungsobergrenzeCent 50000 49999 = 1 ∧ 42000 + haftungsobergrenzeCent 50000 42000 = 50000 := by decide

/-! ## Wirkung der Änderung (Abs 6 Z 3) -/

/-- Die Wirkung einer Erklärung über eine Änderung der Höhe bei gleichbleibenden Verhältnissen beginnt (Z 3, Modell: ‚erst ab‘) an einem 1. Jänner, der nach dem Tag der Erklärung liegt. -/
theorem aenderungWirksamAb_nach (e : Datum) :
    (aenderungWirksamAb e).monat = 1 ∧ (aenderungWirksamAb e).tag = 1 ∧ Datum.lt e (aenderungWirksamAb e) = true := by
  simp [aenderungWirksamAb, Datum.lt]

/-- Die Wirkung beginnt am 1. Jänner des Folgejahres des Erklärungsjahres (Ausweisung: Entfaltung von `aenderungWirksamAb`, `rfl`). -/
theorem aenderungWirksamAb_folgejahr (e : Datum) : (aenderungWirksamAb e).jahr = e.jahr + 1 := rfl

/-- Erklärungen desselben Kalenderjahres wirken am selben Tag. -/
theorem aenderungWirksamAb_jahr (e e' : Datum) (h : e.jahr = e'.jahr) : aenderungWirksamAb e = aenderungWirksamAb e' := by
  simp [aenderungWirksamAb, h]

example : Datum.lt ⟨2026, 12, 31⟩ (aenderungWirksamAb ⟨2026, 12, 31⟩) = true ∧ aenderungWirksamAb ⟨2026, 2, 3⟩ = aenderungWirksamAb ⟨2026, 11, 30⟩ := by decide

/-! ## Anteile (Abs 2 Z 4 Strich 4) -/

/-- Die in der Erklärung genannten Anteile sind genau die mit mindestens einem Viertel (‚kein Anteil‘ ist nicht genannt). -/
theorem aufteilungInErklaerung_gdw (a : Aufteilung) : aufteilungInErklaerung a = true ↔ 1 ≤ a.viertel := by
  cases a <;> simp [aufteilungInErklaerung, Aufteilung.viertel]

example : aufteilungInErklaerung .halb = true ∧ aufteilungInErklaerung .null = false := by decide

/-- Zählung der Listeneinträge von `erklaerungsangaben` (ausgewiesen, keine Aussage über den Gesetzestext): Jede Begünstigung verlangt mindestens zwei und höchstens sieben Angaben; der Familienbonus Plus verlangt die meisten. -/
theorem angabenzahl_schranken (b : Beguenstigung) : 2 ≤ angabenzahl b ∧ angabenzahl b ≤ angabenzahl .familienbonusPlus := by
  cases b <;> decide

end AustrianLawLean.EStG.Arbeitgebererklaerung
