import AustrianLawLean.SchOG.Mindestzahlen

/-!
# Mindestzahlen im Schulorganisationsgesetz: Aussagen für alle Eingaben (§§ 8d, 8h, 43 SchOG, § 130e SchOG)

Fassung: wie `AustrianLawLean.SchOG.Mindestzahlen` (RIS, geltende Fassung am 9. Dezember 2026; Gesetzesnummer 10009265;
§ 8d `NOR40197611`, § 8h `NOR40275485`, § 43 `NOR40228131`, § 130e `NOR40275500`). Der Gesetzestext und die Zitate stehen im
Kopf von `AustrianLawLean.SchOG.Mindestzahlen`; dieses Modul ändert keine Definition und fügt keinen neuen Gesetzestext hinzu.

## Was hier steht

Das Ausgangsmodul prüft die Grenzen an einzelnen Zahlen (`zweidrittel_grenze` für 20 und 9, `tagesbetreuung_grenze` für 11 bis
15, `konzept_2026_laenger` für wenige Tage). Hier stehen die Aussagen für **alle** Eingaben:

* **Zwei Drittel (§ 8d Abs 1 Satz 3):** `zweiDrittel_iff` (Kennzeichnung), `zweiDrittel_mono` (mehr Zustimmende schaden nie),
  `zweiDrittel_scharf` (die kleinste genügende Zahl ist `(2 · gesamt + 2) / 3` (ganzzahlige Division mit Rest) für jede nichtleere Gesamtheit, beidseitig),
  `zweiDrittel_mehrheit` (zwei Drittel sind stets mehr als die Hälfte).
* **Verschränkte Führung (§ 8d Abs 1 Satz 3):** `verschraenkt_gdw`, `verschraenkt_mono_eb`, `verschraenkt_mono_lehrer`.
* **Tagesbetreuung (§ 8d Abs 3):** `tagesbetreuung_gdw`, `tagesbetreuung_mono_angemeldet`, `tagesbetreuung_mono_notfall`, die drei
  Bereiche unter 12, von 12 bis 14 und ab 15 (`tagesbetreuung_unter_zwoelf`, `tagesbetreuung_zwoelf_bis_vierzehn`,
  `tagesbetreuung_ab_fuenfzehn`).
* **Deutschförderung (§ 8h Abs 2, 3):** `deutschfoerderGruppe_gdw`, `deutschfoerderGruppe_mono`, `klasseNochMoeglich_gdw`,
  `kursDauerZulaessig_gdw`.
* **Frist des Sprachförderkonzepts (§ 8h Abs 3b, § 130e):** `konzeptFrist_ab_2027`, `konzeptFrist_none_gdw`,
  `konzeptRechtzeitig_ab_2027_gdw` (für jedes Jahr ab 2027 genau bis zum 31. März), `konzeptRechtzeitig_2026_gdw` (für 2026/27
  genau bis zum 15. April 2026), `konzept_130e_verlaengert_allgemein` (jeder Eingang bis zum 31. März 2026, der nach § 8h Abs 3b allein rechtzeitig wäre, bleibt rechtzeitig).
* **Ethikgruppe (§ 43 Abs 3 Satz 3):** `ethikGruppe_nichtErreichbar_gdw` (die Umkehrung von `ethik_mindestens_zehn`),
  `ethikGruppe_eigeneKlasse_gdw`, `ethikGruppe_stufen` (jede Stufe sagt, welche Zahlen unter und ab welcher Stufe zehn
  erreicht sind), `ethikGruppe_eigeneKlasse_unabhaengig`.

Jeder Satz ist eine Aussage über das Modell (Lesart und Annahmen wie im Kopf von `AustrianLawLean.SchOG.Mindestzahlen`); die
Sätze über die Kennzeichnung (`…_gdw`) sind als „ausgewiesen“ gemeint: sie entfalten die Definition, tragen aber die
allgemeinen Folgerungen (Monotonie, scharfe Grenze, Bereiche), die daneben stehen. Kein Satz ist ein Rechtsprechungssatz; die Lesarten und Annahmen des Ausgangsmoduls (Annahmen 1, 2, 4) gelten unverändert; Rechtsprechung gibt es nach dem Kopf des Ausgangsmoduls zu diesen Zahlen nicht.

## Befunde

* **Die Zustimmungsgrenze ist `(2 · gesamt + 2) / 3` (`zweiDrittel_scharf`):** bei 20 betroffenen Schülern 14, bei 21 genau 14, bei
  22 sind es 15. Das gilt für jede nichtleere Gesamtheit und nicht nur für die Beispielzahlen des Ausgangsmoduls.
* **Die Tagesbetreuung kennt drei Bereiche (`tagesbetreuung_unter_zwoelf` bis `tagesbetreuung_ab_fuenfzehn`):** unter 12 nie
  eine Pflicht aus § 8d Abs 3, ab 15 immer, dazwischen genau dann, wenn sonst keine schulische Tagesbetreuung zustande käme
  (Lesart des Ausgangsmoduls, Annahme 1: die 12 gilt für jede Führung).
* **Die Verlängerung nach § 130e reicht für jeden Eingang bis 15. April 2026 (`konzeptRechtzeitig_2026_gdw`); keinem bis 31. März 2026 nimmt sie die Rechtzeitigkeit (`konzept_130e_verlaengert_allgemein`).** Ab dem
  Schuljahr 2027/28 bleibt es beim 31. März, auch im April des Jahres ist jeder Eingang zu spät
  (`konzeptRechtzeitig_ab_2027_gdw`).

## Nicht modelliert

Wie im Ausgangsmodul (schulautonome Abweichung nach § 8h Abs 3a, Berufsschule, Standortfestlegung); außerdem nicht modelliert,
ob die Fristdaten auch gültige Kalendertage sind (die Sätze über die Frist gelten für jede `Datum`-Struktur, auch für nicht
gültige Daten wie den 31. April, siehe `AustrianLawLean.Grundlagen.Datum`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.MindestzahlenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.SchOG.Mindestzahlen

/-! ## Zwei Drittel (§ 8d Abs 1 Satz 3) -/

/-- Kennzeichnung (ausgewiesen: entfaltet `zweiDrittel`): Zwei Drittel sind erreicht genau dann, wenn die Gesamtheit nicht leer
    ist und `2 · gesamt ≤ 3 · zahl` gilt. -/
theorem zweiDrittel_iff (z g : Nat) : zweiDrittel z g = true ↔ 0 < g ∧ 2 * g ≤ 3 * z := by
  simp [zweiDrittel]

/-- Befund (Monotonie): Wer bei `z` Zustimmenden zwei Drittel erreicht, erreicht sie auch bei mehr Zustimmenden. -/
theorem zweiDrittel_mono {z z' : Nat} (g : Nat) (h : z ≤ z') (hz : zweiDrittel z g = true) :
    zweiDrittel z' g = true := by
  rw [zweiDrittel_iff] at hz ⊢
  omega

/-- Befund (scharfe Grenze, beidseitig, für jede nichtleere Gesamtheit): `(2 · gesamt + 2) / 3` Zustimmende genügen, eine
    Zustimmende weniger genügt nicht. Das ist die „aufgerundete“ Zweidrittelgrenze. -/
theorem zweiDrittel_scharf (g : Nat) (hg : 0 < g) :
    zweiDrittel ((2 * g + 2) / 3) g = true ∧ zweiDrittel ((2 * g + 2) / 3 - 1) g = false := by
  constructor
  · rw [zweiDrittel_iff]; omega
  · cases h : zweiDrittel ((2 * g + 2) / 3 - 1) g with
    | false => rfl
    | true => rw [zweiDrittel_iff] at h; omega

/-- Befund: Zwei Drittel sind stets mehr als die Hälfte: Wer zwei Drittel der (nichtleeren) Gesamtheit hinter sich hat, hat die
    absolute Mehrheit. -/
theorem zweiDrittel_mehrheit {z g : Nat} (h : zweiDrittel z g = true) : g < 2 * z := by
  rw [zweiDrittel_iff] at h
  omega

/-- Beispiel zu `zweiDrittel_scharf`: bei 22 betroffenen Schülern genügen 15 Zustimmende (nicht 14), bei 21 genügen 14. -/
example : zweiDrittel 15 22 = true ∧ zweiDrittel 14 22 = false ∧ zweiDrittel 14 21 = true ∧ zweiDrittel 13 21 = false := by
  decide

/-- Beispiel zu `zweiDrittel_scharf` mit der Grenze selbst: `(2 · 22 + 2) / 3 = 15`. -/
example : (2 * 22 + 2) / 3 = 15 := by decide

/-! ## Verschränkte Führung (§ 8d Abs 1 Satz 3) -/

/-- Kennzeichnung (ausgewiesen): Die in § 8d Abs 1 Satz 3 genannten Erfordernisse der verschränkten Führung sind erfüllt (das Modell nennt das „zulässig“; die Zahl der Anmeldungen nach Abs 2 ist nicht modelliert) genau dann, wenn alle ganze Woche angemeldet sind und
    beide Zweidrittelgrenzen erreicht sind. -/
theorem verschraenkt_gdw (a : Bool) (e s l n : Nat) :
    verschraenktZulaessig a e s l n = true ↔ a = true ∧ zweiDrittel e s = true ∧ zweiDrittel l n = true := by
  simp [verschraenktZulaessig, Bool.and_eq_true, and_assoc]

/-- Befund (Monotonie): Zustimmung der Erziehungsberechtigten von mehr Schülern macht eine zulässige verschränkte Führung nicht unzulässig. -/
theorem verschraenkt_mono_eb {e e' : Nat} (a : Bool) (s l n : Nat) (h : e ≤ e')
    (hz : verschraenktZulaessig a e s l n = true) : verschraenktZulaessig a e' s l n = true := by
  rw [verschraenkt_gdw] at hz ⊢
  exact ⟨hz.1, zweiDrittel_mono s h hz.2.1, hz.2.2⟩

/-- Befund (Monotonie): Dasselbe für die zustimmenden Lehrer. -/
theorem verschraenkt_mono_lehrer {l l' : Nat} (a : Bool) (e s n : Nat) (h : l ≤ l')
    (hz : verschraenktZulaessig a e s l n = true) : verschraenktZulaessig a e s l' n = true := by
  rw [verschraenkt_gdw] at hz ⊢
  exact ⟨hz.1, hz.2.1, zweiDrittel_mono n h hz.2.2⟩

/-- Beispiel zu `verschraenkt_mono_eb`: von 14 auf 20 zustimmende Erziehungsberechtigte (20 Schüler, 6 von 9 Lehrern). -/
example : verschraenktZulaessig true 20 20 6 9 = true :=
  verschraenkt_mono_eb true 20 6 9 (by decide : 14 ≤ 20) (by decide)

/-! ## Tagesbetreuung (§ 8d Abs 3) -/

/-- Kennzeichnung (ausgewiesen): Jedenfalls zu führen ist die Tagesbetreuung genau dann, wenn mindestens 15 angemeldet sind
    oder mindestens 12 angemeldet sind und sonst keine schulische Tagesbetreuung zustande käme. -/
theorem tagesbetreuung_gdw (n : Nat) (b : Bool) :
    tagesbetreuung n b = .jedenfallsZuFuehren ↔ 15 ≤ n ∨ (12 ≤ n ∧ b = true) := by
  unfold tagesbetreuung
  by_cases h1 : 15 ≤ n <;> by_cases h2 : 12 ≤ n <;> cases b <;> simp [h1, h2] <;> omega

/-- Befund (Bereich unter 12): Unter zwölf angemeldeten Schülern folgt aus § 8d Abs 3 nie eine Pflicht, gleich was sonst
    zustande kommt. -/
theorem tagesbetreuung_unter_zwoelf {n : Nat} (b : Bool) (h : n < 12) :
    tagesbetreuung n b = .nichtAusDieserRegel := by
  unfold tagesbetreuung
  have h1 : ¬ 15 ≤ n := by omega
  have h2 : ¬ 12 ≤ n := by omega
  simp [h1, h2]

/-- Befund (Bereich 12 bis 14): Zwischen 12 und 14 hängt die Pflicht allein vom Nichtzustandekommen ab. -/
theorem tagesbetreuung_zwoelf_bis_vierzehn {n : Nat} (b : Bool) (h1 : 12 ≤ n) (h2 : n < 15) :
    tagesbetreuung n b = if b = true then .jedenfallsZuFuehren else .nichtAusDieserRegel := by
  unfold tagesbetreuung
  have h3 : ¬ 15 ≤ n := by omega
  cases b <;> simp [h1, h3]

/-- Befund (Bereich ab 15): Ab 15 angemeldeten Schülern ist die Tagesbetreuung immer zu führen. -/
theorem tagesbetreuung_ab_fuenfzehn {n : Nat} (b : Bool) (h : 15 ≤ n) :
    tagesbetreuung n b = .jedenfallsZuFuehren := by
  unfold tagesbetreuung
  simp [h]

/-- Befund (Monotonie in der Zahl): Mehr Anmeldungen heben eine Pflicht nicht auf. -/
theorem tagesbetreuung_mono_angemeldet {n n' : Nat} (b : Bool) (h : n ≤ n')
    (hz : tagesbetreuung n b = .jedenfallsZuFuehren) : tagesbetreuung n' b = .jedenfallsZuFuehren := by
  rw [tagesbetreuung_gdw] at hz ⊢
  cases b <;> simp at hz ⊢ <;> omega

/-- Befund (Monotonie im Notfall): Wo schon ohne Notlage eine Pflicht besteht, besteht sie auch bei Notlage. -/
theorem tagesbetreuung_mono_notfall (n : Nat) (hz : tagesbetreuung n false = .jedenfallsZuFuehren) :
    tagesbetreuung n true = .jedenfallsZuFuehren := by
  rw [tagesbetreuung_gdw] at hz ⊢
  simp at hz ⊢
  omega

/-- Beispiel zum Bereich 12 bis 14: bei 13 Anmeldungen entscheidet allein das Zustandekommen. -/
example : tagesbetreuung 13 true = .jedenfallsZuFuehren ∧ tagesbetreuung 13 false = .nichtAusDieserRegel :=
  ⟨by simpa using tagesbetreuung_zwoelf_bis_vierzehn true (by decide : 12 ≤ 13) (by decide : 13 < 15),
   by simpa using tagesbetreuung_zwoelf_bis_vierzehn false (by decide : 12 ≤ 13) (by decide : 13 < 15)⟩

/-! ## Deutschförderung (§ 8h Abs 2, 3) -/

/-- Kennzeichnung (ausgewiesen): Eine eigene Gruppe ist jedenfalls einzurichten genau ab acht Schülern. -/
theorem deutschfoerderGruppe_gdw (n : Nat) : deutschfoerderGruppe n = .eigeneGruppe ↔ 8 ≤ n := by
  unfold deutschfoerderGruppe
  by_cases h : 8 ≤ n <;> simp [h]

/-- Befund (Monotonie): Mehr Schüler heben die Pflicht zur eigenen Gruppe nicht auf. -/
theorem deutschfoerderGruppe_mono {n n' : Nat} (h : n ≤ n') (hz : deutschfoerderGruppe n = .eigeneGruppe) :
    deutschfoerderGruppe n' = .eigeneGruppe := by
  rw [deutschfoerderGruppe_gdw] at hz ⊢
  omega

/-- Kennzeichnung (ausgewiesen): Eine Deutschförderklasse darf nach `bisher` Besuchen noch einmal besucht werden genau dann,
    wenn `bisher < 4` (höchstens vier Mal). -/
theorem klasseNochMoeglich_gdw (b : Nat) : klasseNochMoeglich b = true ↔ b < 4 := by
  simp [klasseNochMoeglich]

/-- Kennzeichnung (ausgewiesen): Ein Deutschförderkurs dauert zulässig genau ein oder zwei Unterrichtsjahre. -/
theorem kursDauerZulaessig_gdw (j : Nat) : kursDauerZulaessig j = true ↔ j = 1 ∨ j = 2 := by
  simp [kursDauerZulaessig]
  omega

/-! ## Frist des Sprachförderkonzepts (§ 8h Abs 3b, § 130e) -/

/-- Befund (Kennzeichnung): Für Schuljahre vor 2026/27 modelliert das Modell keine Frist, ab 2026/27 immer eine. -/
theorem konzeptFrist_none_gdw (jahr : Nat) : konzeptFrist jahr = none ↔ jahr < 2026 := by
  unfold konzeptFrist
  by_cases h1 : jahr < 2026
  · simp [h1]
  · by_cases h2 : jahr = 2026 <;> simp [h1, h2]

/-- Befund: Für jedes Schuljahr ab 2027/28 ist die Frist der 31. März des Jahres, in dem es im September beginnt (§ 8h Abs 3b). -/
theorem konzeptFrist_ab_2027 {jahr : Nat} (h : 2027 ≤ jahr) : konzeptFrist jahr = some ⟨jahr, 3, 31⟩ := by
  unfold konzeptFrist
  have h1 : ¬ jahr < 2026 := by omega
  have h2 : ¬ jahr = 2026 := by omega
  simp [h1, h2]

/-- Befund (beidseitig, für jedes Jahr ab 2027): Ein Konzept ist genau dann rechtzeitig, wenn es bis zum 31. März des Jahres
    eingeht (Datum bis einschließlich 31. März: früheres Jahr, früherer Monat oder Monat 3 mit Tag höchstens 31).
    Die Zählweise der Tage ist nicht geregelt (Annahme 4 im Ausgangsmodul). -/
theorem konzeptRechtzeitig_ab_2027_gdw {jahr : Nat} (h : 2027 ≤ jahr) (e : Datum) :
    konzeptRechtzeitig jahr e = some true ↔
      (e.jahr < jahr ∨ (e.jahr = jahr ∧ (e.monat < 3 ∨ (e.monat = 3 ∧ e.tag ≤ 31)))) := by
  unfold konzeptRechtzeitig
  rw [konzeptFrist_ab_2027 h]
  simp only [Option.map_some, Option.some.injEq, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]

/-- Befund (beidseitig für 2026/27): Das Konzept ist genau dann rechtzeitig, wenn es bis zum 15. April 2026 eingeht (§ 130e). -/
theorem konzeptRechtzeitig_2026_gdw (e : Datum) :
    konzeptRechtzeitig 2026 e = some true ↔
      (e.jahr < 2026 ∨ (e.jahr = 2026 ∧ (e.monat < 4 ∨ (e.monat = 4 ∧ e.tag ≤ 15)))) := by
  unfold konzeptRechtzeitig konzeptFrist
  simp only [Nat.lt_irrefl, ite_false, ite_true, Option.map_some, Option.some.injEq, Datum.le, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]

/-- Befund: Jeder Eingang, der nach § 8h Abs 3b allein rechtzeitig wäre (bis 31. März 2026), ist nach § 130e auch rechtzeitig;
    die Verlängerung nimmt niemandem die Rechtzeitigkeit. -/
theorem konzept_130e_verlaengert_allgemein (e : Datum) (h : Datum.le e ⟨2026, 3, 31⟩ = true) :
    konzeptRechtzeitig 2026 e = some true := by
  rw [konzeptRechtzeitig_2026_gdw]
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  omega

/-- Beispiel zu `konzept_130e_verlaengert_allgemein`: der 31. März 2026 selbst. -/
example : konzeptRechtzeitig 2026 ⟨2026, 3, 31⟩ = some true :=
  konzept_130e_verlaengert_allgemein _ (by decide)

/-- Beispiel zu `konzeptRechtzeitig_ab_2027_gdw`: der 1. April 2030 ist zu spät, der 31. März 2030 noch rechtzeitig. -/
example : konzeptRechtzeitig 2030 ⟨2030, 4, 1⟩ = some false ∧ konzeptRechtzeitig 2030 ⟨2030, 3, 31⟩ = some true := by
  decide

/-! ## Ethikgruppe (§ 43 Abs 3 Satz 3) -/

/-- Befund (Umkehrung von `ethik_mindestens_zehn`): Die Ethikgruppe ist genau dann nicht erreichbar, wenn auch alle
    zusammen weniger als zehn sind. -/
theorem ethikGruppe_nichtErreichbar_gdw (k g s a : Nat) :
    ethikGruppe k g s a = .nichtErreichbar ↔ k + g + s + a < 10 := by
  constructor
  · intro h
    unfold ethikGruppe at h
    by_cases h1 : 10 ≤ k
    · simp [h1] at h
    by_cases h2 : 10 ≤ k + g
    · simp [h1, h2] at h
    by_cases h3 : 10 ≤ k + g + s
    · simp [h1, h2, h3] at h
    by_cases h4 : 10 ≤ k + g + s + a
    · simp [h1, h2, h3, h4] at h
    · omega
  · intro h
    unfold ethikGruppe
    have h1 : ¬ 10 ≤ k := by omega
    have h2 : ¬ 10 ≤ k + g := by omega
    have h3 : ¬ 10 ≤ k + g + s := by omega
    have h4 : ¬ 10 ≤ k + g + s + a := by omega
    simp [h1, h2, h3, h4]

/-- Befund (Kennzeichnung): Die eigene Klasse genügt genau bei mindestens zehn Schülern in der Klasse. -/
theorem ethikGruppe_eigeneKlasse_gdw (k g s a : Nat) : ethikGruppe k g s a = .eigeneKlasse ↔ 10 ≤ k := by
  unfold ethikGruppe
  by_cases h1 : 10 ≤ k
  · simp [h1]
  · by_cases h2 : 10 ≤ k + g <;> by_cases h3 : 10 ≤ k + g + s <;> by_cases h4 : 10 ≤ k + g + s + a <;> simp [h1, h2, h3, h4]

/-- Befund: Wer in der Klasse schon zehn hat, bleibt in der eigenen Klasse, gleich wie viele andere es gibt. -/
theorem ethikGruppe_eigeneKlasse_unabhaengig {k : Nat} (h : 10 ≤ k) (g s a : Nat) :
    ethikGruppe k g s a = .eigeneKlasse :=
  (ethikGruppe_eigeneKlasse_gdw k g s a).2 h

/-- Befund (jede Stufe sagt, was darunter fehlte): Wird die Gruppe erst mit anderen Schulen gebildet, fehlten zehn schon bei der
    Schule, und mit den anderen Schulen sind es mindestens zehn; analog für die übrigen Stufen. Das heißt: die Stufe ist
    die niedrigste, bei der zehn erreicht sind. -/
theorem ethikGruppe_stufen (k g s a : Nat) :
    (ethikGruppe k g s a = .mitGleicherSchulstufe → k < 10 ∧ 10 ≤ k + g) ∧
    (ethikGruppe k g s a = .mitSchule → k + g < 10 ∧ 10 ≤ k + g + s) ∧
    (ethikGruppe k g s a = .mitAnderenSchulen → k + g + s < 10 ∧ 10 ≤ k + g + s + a) := by
  unfold ethikGruppe
  by_cases h1 : 10 ≤ k <;> by_cases h2 : 10 ≤ k + g <;> by_cases h3 : 10 ≤ k + g + s <;>
    by_cases h4 : 10 ≤ k + g + s + a <;> simp [h1, h2, h3, h4] <;> omega

/-- Beispiel zu `ethikGruppe_stufen`: 7 + 2 + 1 = 10 erreicht die Schule, mit der Schulstufe allein (9) fehlt eine. -/
example : ethikGruppe 7 2 1 0 = .mitSchule ∧ 7 + 2 < 10 ∧ 10 ≤ 7 + 2 + 1 :=
  ⟨by decide, by decide, by decide⟩

end AustrianLawLean.SchOG.MindestzahlenAllaussagen
