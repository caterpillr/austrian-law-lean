import AustrianLawLean.StGB.UnterlassungVerhinderung

/-!
# Allaussagen zu §§ 286 und 287 StGB (Unterlassung der Verhinderung, Volltrunkenheit)

Fassung: wie `StGB.UnterlassungVerhinderung` (RIS, geltende Fassung am 13. Dezember 2026; § 286 `NOR12029835`, § 287 `NOR40173728`, Gesetzesnummer `10002296`).
Dort stehen Beispiele und Einzelwerte; dieses Modul beweist für **alle** Eingaben, was dort nur an einzelnen Werten gezeigt ist: Welche Freiheitsstrafen der Rahmen mit Deckel zulässt (Satz 2 beider Paragraphen),
wo genau die Schwelle ‚ein Jahr übersteigend‘ liegt, dass ein feststehendes Fehlen eines Merkmals ein offenes anderes schlägt (AGENTS.md: feststehend schlägt offen), dass ein feststehender
Ausschluss des Abs 2 die Strafbarkeit aufhebt, und wie die Indizstufen der Blutalkoholkonzentration verlaufen.

Der Wortlaut der Paragraphen steht im Kopf von `StGB.UnterlassungVerhinderung` (hier kein neues Zitat).

Keine neue Auslegung: Alles hier folgt aus den Definitionen und Annahmen des Moduls `StGB.UnterlassungVerhinderung` (Obergrenze des Strafrahmens der nicht verhinderten Tat als Schwelle: Annahme dort).
Sätze, die nur eine Definition entfalten, sind als ‚ausgewiesen‘ gekennzeichnet.

## Rechtsprechung

Keine eigene: Die Rechtssätze stehen im Kopf von `StGB.UnterlassungVerhinderung`; dieses Modul fügt ihnen nichts hinzu.

## Spannungen

Keine belegte Spannung (keine Rechtsprechung gelesen).

## Befunde

* **Strafrahmen mit Deckel (`strafeZulaessig_gdw`, `rauschStrafeZulaessig_gdw`):** Für jede Obergrenze der Tat und jede Zahl von Monaten gilt: Ein Strafmaß liegt im Rahmen mit Deckel (`strafeZulaessig`: nur Rahmen und Deckel, nicht Tatbestand oder Abs 2) genau dann, wenn sie die Grenze des Satzes 1
  (24 bzw. 36 Monate) und die Obergrenze der nicht verhinderten Tat bzw. der Rauschtat nicht überschreitet. Daraus folgt für das Maß der Freiheitsstrafe in Monaten (nicht für ihre Art; Satz 2 sagt ‚nach Art und Maß‘): Nie strenger als die Tat (`strafe_nie_strenger_als_tat`, `rauschstrafe_nie_strenger_als_tat`).
* **Schwelle (`uebersteigtEinJahr_gdw`, `unterlassen_bis_zwoelf_kein_tatbestand`):** Bis zu zwölf Monaten Obergrenze der Tat ist § 286 für jede Belegung aller Merkmale (auch offener) nicht erfüllt; für das Muster (alle Merkmale bejaht, alle Ausschlussgründe verneint) ist es ab dreizehn erfüllt (`unterlassen_ab_dreizehn_muster`; für andere Belegungen sagt der Satz nichts). Die Schwelle über die Obergrenze des Strafrahmens der Tat ist die Annahme von `StGB.UnterlassungVerhinderung`; liest man sie anders, gelten diese Sätze für die andere Größe nicht.
* **Feststehend schlägt offen (`unterlassen_nein_schlaegt_offen`, `rausch_nein_schlaegt_offen`):** Verneint der Aufrufer ein Merkmal, ist der Tatbestand nicht erfüllt, gleich wie die übrigen Merkmale belegt sind.
* **Ausschluss des Abs 2 (`unterlassen_ausschluss_hebt_auf`):** Steht ein Ausschlussgrund fest, ist der Täter nicht zu bestrafen, außer ein Tatbestandsmerkmal steht als fehlend fest.
* **Ergebnis des § 287 ist nie ‚nicht zu bestrafen‘ (`rausch_nie_nichtZuBestrafen`)**: der modellierte Wortlaut des § 287 nennt keinen Ausschlussgrund, das Modell setzt dort `.nein`.
* **Indiz (`indiz_gdw`, `indiz_monoton`):** Ausgewiesen als Entfaltung: die Stufen des Moduls sind monoton, ihre Grenzen liegen bei 25 und 30 Zehntelpromille. Die Stufe ‚indiziert‘ ab 3,0 ist eine Lesart: RS0089898 sagt nur, dass erst ab diesem Wert (in besonderen Fällen ab 2,5) eine volle Berauschung indiziert sein kann.

**Annahmen:** wie in `StGB.UnterlassungVerhinderung`; die Blutalkoholkonzentration in Zehntelpromille.

## Nicht modelliert

Wie in `StGB.UnterlassungVerhinderung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 286, 287 StGB, Allaussagen | `strafeZulaessig_gdw`, `unterlassen_bis_zwoelf_kein_tatbestand`, `unterlassen_nein_schlaegt_offen`, `indiz_monoton`

namespace AustrianLawLean.StGB.UnterlassungVerhinderung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-! ### Hilfssätze zu `und` -/

/-- Ausgewiesen (Fallunterscheidung über `und`): Ein feststehendes `nein` links schlägt alles. -/
theorem unterlassung_und_nein_links (b : Wertung) : und .nein b = .nein := by cases b <;> rfl

-- Anwendung auf konkrete Werte:
example : und .nein .offen = .nein := unterlassung_und_nein_links .offen

/-- Ausgewiesen (Fallunterscheidung über `und`): Ein feststehendes `nein` rechts schlägt alles. -/
theorem unterlassung_und_nein_rechts (a : Wertung) : und a .nein = .nein := by cases a <;> rfl

-- Anwendung auf konkrete Werte:
example : und .offen .nein = .nein := unterlassung_und_nein_rechts .offen

/-- Ausgewiesen: `und` ist genau dann `nein`, wenn eine Seite `nein` ist. -/
theorem unterlassung_und_eq_nein (a b : Wertung) : und a b = .nein ↔ (a = .nein ∨ b = .nein) := by
  cases a <;> cases b <;> simp [und]

-- Anwendung auf konkrete Werte:
example : und .offen .nein = .nein := (unterlassung_und_eq_nein _ _).2 (Or.inr rfl)

/-- Ausgewiesen (Fallunterscheidung über `oder`): Ein feststehendes `ja` links entscheidet. -/
theorem unterlassung_oder_ja_links (b : Wertung) : oder .ja b = .ja := by cases b <;> rfl

-- Anwendung auf konkrete Werte:
example : oder .ja .offen = .ja := unterlassung_oder_ja_links .offen

/-- Ausgewiesen (Fallunterscheidung über `oder`): Ein feststehendes `ja` rechts entscheidet. -/
theorem unterlassung_oder_ja_rechts (a : Wertung) : oder a .ja = .ja := by cases a <;> rfl

-- Anwendung auf konkrete Werte:
example : oder .offen .ja = .ja := unterlassung_oder_ja_rechts .offen

/-! ### Strafrahmen mit Deckel -/

/-- **Satz (§ 286 Abs 1 Satz 1 und 2, für alle Eingaben):** Ein Strafmaß von `m` Monaten liegt im Rahmen mit Deckel genau dann, wenn es höchstens 24 Monate beträgt (Satz 1; ausgewiesen als Entfaltung von `strafeZulaessig`)
    und die Obergrenze `t` der nicht verhinderten Tat nicht überschreitet (Satz 2). Beispiele: `strafeZulaessig_gdw_beispiel`. -/
theorem strafeZulaessig_gdw (t m : Nat) : strafeZulaessig t m = true ↔ (m ≤ 24 ∧ m ≤ t) := by
  simp [strafeZulaessig, rahmen286Gedeckelt, Strafrahmen.zulaessig]
  omega

-- Anwendung auf konkrete Werte:
example : strafeZulaessig 36 24 = true := (strafeZulaessig_gdw 36 24).2 (by decide)

/-- Beispiel zu `strafeZulaessig_gdw`: Tat mit 18 Monaten: 18 zulässig, 19 nicht; Tat mit 60 Monaten: 24 zulässig, 25 nicht. -/
theorem strafeZulaessig_gdw_beispiel :
    strafeZulaessig 18 18 = true ∧ strafeZulaessig 18 19 = false ∧ strafeZulaessig 60 24 = true ∧ strafeZulaessig 60 25 = false := by
  decide

/-- **Satz (nie strenger als die nicht verhinderte Tat, § 286 Abs 1 Satz 2):** Für jede Obergrenze `t` und jedes Strafmaß `m` im Rahmen gilt `m ≤ t`; ebenso `m ≤ 24` (nur das Maß in Monaten, nicht die Art; ausgewiesen als Folgerung aus `strafeZulaessig_gdw`). -/
theorem strafe_nie_strenger_als_tat (t m : Nat) (h : strafeZulaessig t m = true) : m ≤ t ∧ m ≤ 24 :=
  ⟨((strafeZulaessig_gdw t m).1 h).2, ((strafeZulaessig_gdw t m).1 h).1⟩

-- Anwendung auf konkrete Werte:
example : 18 ≤ 36 ∧ 18 ≤ 24 := strafe_nie_strenger_als_tat 36 18 (by decide)

/-- **Satz (§ 287 Abs 1 Satz 1 und 2, für alle Eingaben):** im Rahmen mit Deckel genau dann, wenn höchstens 36 Monate und höchstens die Obergrenze `t` der Rauschtat (ausgewiesen als Entfaltung von `rauschStrafeZulaessig`). -/
theorem rauschStrafeZulaessig_gdw (t m : Nat) : rauschStrafeZulaessig t m = true ↔ (m ≤ 36 ∧ m ≤ t) := by
  simp [rauschStrafeZulaessig, rahmen287Gedeckelt, Strafrahmen.zulaessig]
  omega

-- Anwendung auf konkrete Werte:
example : rauschStrafeZulaessig 60 36 = true := (rauschStrafeZulaessig_gdw 60 36).2 (by decide)

/-- Beispiel zu `rauschStrafeZulaessig_gdw`: Rauschtat mit 12 Monaten: 12 zulässig, 13 nicht; Rauschtat mit 120 Monaten: 36 zulässig, 37 nicht. -/
theorem rauschStrafeZulaessig_gdw_beispiel :
    rauschStrafeZulaessig 12 12 = true ∧ rauschStrafeZulaessig 12 13 = false ∧
    rauschStrafeZulaessig 120 36 = true ∧ rauschStrafeZulaessig 120 37 = false := by
  decide

/-- **Satz (nie strenger als die Rauschtat, § 287 Abs 1 Satz 2):** Jedes Strafmaß im Rahmen ist höchstens so hoch wie die Obergrenze der Rauschtat und höchstens 36 Monate (nur das Maß; ausgewiesen als Folgerung). -/
theorem rauschstrafe_nie_strenger_als_tat (t m : Nat) (h : rauschStrafeZulaessig t m = true) : m ≤ t ∧ m ≤ 36 :=
  ⟨((rauschStrafeZulaessig_gdw t m).1 h).2, ((rauschStrafeZulaessig_gdw t m).1 h).1⟩

-- Anwendung auf konkrete Werte:
example : 30 ≤ 60 ∧ 30 ≤ 36 := rauschstrafe_nie_strenger_als_tat 60 30 (by decide)

/-- **Satz (Deckel nur bis zur Satz-1-Grenze, § 286):** Die Obergrenze des Ergebnisrahmens ist für jede Tat das Minimum aus 24 und `t`; sie erreicht 24 genau ab `t = 24`
    (ausgewiesen als Entfaltung von `rahmen286Gedeckelt`; keine Monotonie bewiesen). -/
theorem rahmen286Gedeckelt_bis (t : Nat) :
    (rahmen286Gedeckelt t).bisMonaten = min 24 t ∧ (rahmen286Gedeckelt t).bisMonaten ≤ 24 ∧
    ((rahmen286Gedeckelt t).bisMonaten = 24 ↔ 24 ≤ t) := by
  simp [rahmen286Gedeckelt]
  omega

-- Anwendung auf konkrete Werte:
example : (rahmen286Gedeckelt 18).bisMonaten = min 24 18 := (rahmen286Gedeckelt_bis 18).1

/-! ### Die Schwelle ‚ein Jahr übersteigend‘ -/

/-- **Satz (Schwelle, für alle Obergrenzen):** `uebersteigtEinJahr h` gilt genau dann, wenn `h` mindestens 13 Monate beträgt (Annahme von `StGB.UnterlassungVerhinderung`: `h` ist die Obergrenze des Strafrahmens der Tat). Ausgewiesen als Entfaltung von
    `decide`; der Nutzen liegt im Folgenden (`unterlassen_bis_zwoelf_kein_tatbestand`). (Ausgewiesen als Entfaltung.) -/
theorem uebersteigtEinJahr_gdw (h : Nat) : uebersteigtEinJahr h = true ↔ 13 ≤ h := by
  simp [uebersteigtEinJahr]
  omega

-- Anwendung auf konkrete Werte:
example : uebersteigtEinJahr 13 = true := (uebersteigtEinJahr_gdw 13).2 (by decide)

/-- **Satz (bis zwölf Monate nie § 286, für jede Belegung):** Beträgt die Obergrenze der nicht verhinderten Tat höchstens zwölf Monate, ist der Tatbestand des § 286 nicht erfüllt
    und das Ergebnis `keinTatbestand`, **gleich wie alle Wertungen belegt sind** (unter der Annahme des Ausgangsmoduls: Schwelle über die Obergrenze des Strafrahmens der Tat) (auch offen oder bejaht, auch bei bejahtem Ausschlussgrund des Abs 2: feststehend schlägt offen).
    Beispiel: `unterlassen_bis_zwoelf_beispiel`. -/
theorem unterlassen_bis_zwoelf_kein_tatbestand (u : Unterlassen) (h : u.tatHoechststrafeMonate ≤ 12) :
    u.tatbestand = .nein ∧ u.beurteile = .keinTatbestand := by
  have hs : uebersteigtEinJahr u.tatHoechststrafeMonate = false := by
    have : ¬ (uebersteigtEinJahr u.tatHoechststrafeMonate = true) := fun hh => by
      have := (uebersteigtEinJahr_gdw _).1 hh
      omega
    simpa using this
  have ht : u.tatbestand = .nein := by
    unfold Unterlassen.tatbestand
    rw [hs]
    simp [ofBool, unterlassung_und_nein_rechts]
  refine ⟨ht, ?_⟩
  unfold Unterlassen.beurteile
  rw [ht]
  rfl

-- Anwendung auf konkrete Werte:
example : (musterUnterlassen 12).beurteile = .keinTatbestand :=
  (unterlassen_bis_zwoelf_kein_tatbestand (musterUnterlassen 12) (by decide)).2

/-- Beispiel zu `unterlassen_bis_zwoelf_kein_tatbestand`: Alle Merkmale bejaht und alle Ausschlussgründe verneint, Obergrenze zwölf Monate: kein Tatbestand; dreizehn: erfüllt. -/
theorem unterlassen_bis_zwoelf_beispiel :
    (musterUnterlassen 12).beurteile = .keinTatbestand ∧ (musterUnterlassen 13).beurteile = .tatbestandErfuellt ⟨0, 13, none⟩ := by
  decide

/-- **Satz (Muster, für jede Obergrenze):** Mit allen Merkmalen bejaht und allen Ausschlussgründen verneint ist das Ergebnis für jede Obergrenze `m` der nicht verhinderten Tat
    `keinTatbestand` bis zwölf Monate und sonst `tatbestandErfuellt` mit dem Rahmen bis `min 24 m`. -/
theorem unterlassen_ab_dreizehn_muster (m : Nat) :
    (musterUnterlassen m).beurteile =
      if 12 < m then .tatbestandErfuellt ⟨0, min 24 m, none⟩ else .keinTatbestand := by
  by_cases h : 12 < m
  · have hs : uebersteigtEinJahr m = true := (uebersteigtEinJahr_gdw m).2 (by omega)
    simp [h, Unterlassen.beurteile, Unterlassen.tatbestand, Unterlassen.ausschluss, musterUnterlassen, hs,
      auswerten, rahmen286Gedeckelt, ofBool, und, oder]
  · have hs : uebersteigtEinJahr m = false := by
      have : ¬ (uebersteigtEinJahr m = true) := fun hh => by
        have := (uebersteigtEinJahr_gdw _).1 hh
        omega
      simpa using this
    simp [h, Unterlassen.beurteile, Unterlassen.tatbestand, Unterlassen.ausschluss, musterUnterlassen, hs,
      auswerten, ofBool, und, oder]

-- Anwendung auf konkrete Werte:
example : (musterUnterlassen 36).beurteile = if 12 < 36 then .tatbestandErfuellt ⟨0, min 24 36, none⟩ else .keinTatbestand :=
  unterlassen_ab_dreizehn_muster 36

/-! ### Feststehend schlägt offen -/

/-- **Satz (§ 286: ein verneintes Merkmal genügt, für jede Belegung der übrigen):** Verneint der Aufrufer eines der fünf Wertungsmerkmale des Tatbestands (Vorsatz, strafbare Handlung, Unterlassen, physisch-reale Möglichkeit,
    Versuch), ist der Tatbestand nicht erfüllt, auch wenn alles andere offen ist. Die Schwelle des Jahres ist ein weiteres Merkmal (`unterlassen_bis_zwoelf_kein_tatbestand`). Beispiel: `unterlassen_nein_beispiel`. -/
theorem unterlassen_nein_schlaegt_offen (u : Unterlassen)
    (h : u.vorsatzVorsatztat = .nein ∨ u.strafbareHandlung = .nein ∨ u.unterlassen = .nein ∨
         u.physischRealMoeglich = .nein ∨ u.zumindestVersucht = .nein) :
    u.tatbestand = .nein ∧ u.beurteile = .keinTatbestand := by
  have ht : u.tatbestand = .nein := by
    unfold Unterlassen.tatbestand
    rcases h with h | h | h | h | h <;> rw [h] <;> simp [unterlassung_und_nein_links, unterlassung_und_nein_rechts]
  refine ⟨ht, ?_⟩
  unfold Unterlassen.beurteile
  rw [ht]
  rfl

-- Anwendung auf konkrete Werte:
example : ({ tatHoechststrafeMonate := 60, unterlassen := .nein } : Unterlassen).beurteile = .keinTatbestand :=
  (unterlassen_nein_schlaegt_offen _ (Or.inr (Or.inr (Or.inl rfl)))).2

/-- Beispiel zu `unterlassen_nein_schlaegt_offen`: Der Vorsatz ist verneint, alles andere offen (Voreinstellung): kein Tatbestand, nicht ‚offen‘. -/
theorem unterlassen_nein_beispiel :
    ({ tatHoechststrafeMonate := 13, vorsatzVorsatztat := .nein } : Unterlassen).beurteile = .keinTatbestand := by
  decide

/-- **Satz (§ 286 Abs 2, für jede Belegung):** Steht ein Ausschlussgrund fest (`ja`) und ist der Tatbestand nicht ausgeschlossen (nicht `nein`), ist das Ergebnis `nichtZuBestrafen`,
    auch wenn andere Merkmale offen sind. Beispiel: `unterlassen_ausschluss_beispiel`. -/
theorem unterlassen_ausschluss_hebt_auf (u : Unterlassen) (hz : u.tatbestand ≠ .nein)
    (h : u.abs2Z1 = .ja ∨ u.abs2Z2 = .ja ∨ u.abs2Z3 = .ja) : u.beurteile = .nichtZuBestrafen := by
  have ha : u.ausschluss = .ja := by
    unfold Unterlassen.ausschluss
    rcases h with h | h | h <;> rw [h] <;> simp [unterlassung_oder_ja_links, unterlassung_oder_ja_rechts]
  unfold Unterlassen.beurteile
  rw [ha]
  generalize u.tatbestand = t at hz
  cases t <;> simp_all [auswerten]

-- Anwendung auf konkrete Werte:
example : ({ musterUnterlassen 60 with abs2Z1 := .ja } : Unterlassen).beurteile = .nichtZuBestrafen :=
  unterlassen_ausschluss_hebt_auf _ (by decide) (Or.inl rfl)

/-- Beispiel zu `unterlassen_ausschluss_hebt_auf`: Seelsorger-Mitteilung (Z 2) bejaht, übrige Merkmale offen, Obergrenze der Tat 13 Monate: nicht zu bestrafen. -/
theorem unterlassen_ausschluss_beispiel :
    ({ tatHoechststrafeMonate := 13, abs2Z2 := .ja } : Unterlassen).beurteile = .nichtZuBestrafen := by
  decide

/-- **Satz (§ 286: Rahmen im Ergebnis, für jede Eingabe):** Ist der Tatbestand erfüllt, ist der Rahmen im Ergebnis der gedeckelte Rahmen der Tat; seine Obergrenze liegt dann zwischen 13 und 24 Monaten. -/
theorem unterlassen_erfuellt_rahmen (u : Unterlassen) (r : Strafrahmen) (h : u.beurteile = .tatbestandErfuellt r) :
    r = rahmen286Gedeckelt u.tatHoechststrafeMonate ∧ 13 ≤ u.tatHoechststrafeMonate ∧ 13 ≤ r.bisMonaten ∧ r.bisMonaten ≤ 24 := by
  have h13 : 13 ≤ u.tatHoechststrafeMonate := by
    rcases Nat.lt_or_ge u.tatHoechststrafeMonate 13 with hc | hc
    · have := (unterlassen_bis_zwoelf_kein_tatbestand u (by omega)).2
      rw [this] at h
      cases h
    · exact hc
  have hr : r = rahmen286Gedeckelt u.tatHoechststrafeMonate := by
    unfold Unterlassen.beurteile auswerten at h
    split at h <;> first | (cases h; done) | skip
    all_goals first | (injection h with h; exact h.symm) | (cases h)
  refine ⟨hr, h13, ?_, ?_⟩ <;> rw [hr] <;> simp [rahmen286Gedeckelt] <;> omega

-- Anwendung auf konkrete Werte:
example : (⟨0, 24, none⟩ : Strafrahmen).bisMonaten ≤ 24 :=
  (unterlassen_erfuellt_rahmen (musterUnterlassen 60) ⟨0, 24, none⟩ (by decide)).2.2.2

/-- Beispiel zu `unterlassen_erfuellt_rahmen`: Obergrenze der Tat 60 Monate: Rahmen bis 24. -/
theorem unterlassen_erfuellt_rahmen_beispiel :
    (musterUnterlassen 60).beurteile = .tatbestandErfuellt ⟨0, 24, none⟩ := by
  decide

/-- **Satz (§ 287: ein verneintes Merkmal genügt, für jede Belegung der übrigen):** Verneint der Aufrufer eines der vier Tatbestandsmerkmale, ist der Tatbestand des § 287 nicht erfüllt und das
    Ergebnis `keinTatbestand`, auch wenn alles andere offen ist. Beispiel: `rausch_nein_beispiel`. -/
theorem rausch_nein_schlaegt_offen (v : Volltrunkenheit)
    (h : v.versetztSichInRausch = .nein ∨ v.ueberwiegendBerauschung = .nein ∨
         v.rauschSchliesstZurechnungsfaehigkeitAus = .nein ∨ v.rauschtatVerbrechenOderVergehen = .nein) :
    v.tatbestand = .nein ∧ v.beurteile = .keinTatbestand := by
  have ht : v.tatbestand = .nein := by
    unfold Volltrunkenheit.tatbestand
    rcases h with h | h | h | h <;> rw [h] <;> simp [unterlassung_und_nein_links, unterlassung_und_nein_rechts]
  refine ⟨ht, ?_⟩
  unfold Volltrunkenheit.beurteile
  rw [ht]
  rfl

-- Anwendung auf konkrete Werte:
example : ({ rauschtatHoechststrafeMonate := 60, versetztSichInRausch := .nein } : Volltrunkenheit).beurteile = .keinTatbestand :=
  (rausch_nein_schlaegt_offen _ (Or.inl rfl)).2

/-- Beispiel zu `rausch_nein_schlaegt_offen`: Der Rausch schließt die Zurechnungsfähigkeit nicht aus (verneint), alles andere offen: kein Tatbestand. -/
theorem rausch_nein_beispiel :
    ({ rauschtatHoechststrafeMonate := 12, rauschSchliesstZurechnungsfaehigkeitAus := .nein } : Volltrunkenheit).beurteile = .keinTatbestand := by
  decide

/-- **Satz (kein Ausschlussgrund im Modell, für jede Eingabe; ausgewiesen als Entfaltung von `auswerten … .nein`):** Das Ergebnis ist nie `nichtZuBestrafen`; es ist `keinTatbestand`, `offen` oder `tatbestandErfuellt` mit dem gedeckelten Rahmen
    (der modellierte Wortlaut nennt keinen Ausschlussgrund; das Modell setzt `.nein`). -/
theorem rausch_nie_nichtZuBestrafen (v : Volltrunkenheit) : v.beurteile ≠ .nichtZuBestrafen := by
  unfold Volltrunkenheit.beurteile auswerten
  cases v.tatbestand <;> simp

-- Anwendung auf konkrete Werte:
example : ({ rauschtatHoechststrafeMonate := 60 } : Volltrunkenheit).beurteile ≠ .nichtZuBestrafen :=
  rausch_nie_nichtZuBestrafen _

/-- **Satz (§ 287: Rahmen im Ergebnis, für jede Eingabe):** Ist der Tatbestand erfüllt, ist der Rahmen im Ergebnis der gedeckelte Rahmen der Rauschtat, mit Obergrenze höchstens 36 Monate. -/
theorem rausch_erfuellt_rahmen (v : Volltrunkenheit) (r : Strafrahmen) (h : v.beurteile = .tatbestandErfuellt r) :
    r = rahmen287Gedeckelt v.rauschtatHoechststrafeMonate ∧ r.bisMonaten ≤ 36 := by
  have hr : r = rahmen287Gedeckelt v.rauschtatHoechststrafeMonate := by
    unfold Volltrunkenheit.beurteile auswerten at h
    cases ht : v.tatbestand <;> rw [ht] at h <;> simp at h
    exact h.symm
  refine ⟨hr, ?_⟩
  rw [hr]
  simp [rahmen287Gedeckelt]
  omega

-- Anwendung auf konkrete Werte:
example := rausch_erfuellt_rahmen { rauschtatHoechststrafeMonate := 60, versetztSichInRausch := .ja, ueberwiegendBerauschung := .ja, rauschSchliesstZurechnungsfaehigkeitAus := .ja, rauschtatVerbrechenOderVergehen := .ja } (rahmen287Gedeckelt 60) (by decide)

/-! ### Indiz der Blutalkoholkonzentration -/

/-- **Satz (Indizstufen, für jede Konzentration; ausgewiesen als Entfaltung von `indiz`):** `indiziert` genau ab 30 Zehntelpromille, `keinIndiz` genau unter 25, dazwischen `nurInBesonderenFaellen` (RS0089898: Modell der Stufen).
    Die Stufen und ihre Grenzen sind Modellannahme zu RS0089898 und RS0089826 (Indiz, kein Erfahrungssatz). Beispiele: `rausch_indiz_grenzen`. -/
theorem indiz_gdw (n : Nat) :
    (indiz n = .indiziert ↔ 30 ≤ n) ∧ (indiz n = .keinIndiz ↔ n < 25) ∧
    (indiz n = .nurInBesonderenFaellen ↔ 25 ≤ n ∧ n < 30) := by
  unfold indiz
  by_cases h1 : 30 ≤ n
  · simp [h1]; omega
  · by_cases h2 : 25 ≤ n
    · simp [h1, h2]; omega
    · simp [h1, h2]; omega

-- Anwendung auf konkrete Werte:
example : indiz 30 = .indiziert := (indiz_gdw 30).1.2 (by decide)

/-- Rang einer Indizstufe (für die Ordnung): kein Indiz 0, nur in besonderen Fällen 1, indiziert 2. -/
def Indiz.rang : Indiz → Nat
  | .keinIndiz => 0
  | .nurInBesonderenFaellen => 1
  | .indiziert => 2

/-- **Satz (Monotonie, für alle Konzentrationen):** Eine höhere Blutalkoholkonzentration hat nie eine niedrigere Indizstufe. -/
theorem indiz_monoton (a b : Nat) (h : a ≤ b) : (indiz a).rang ≤ (indiz b).rang := by
  unfold indiz
  by_cases ha1 : 30 ≤ a <;> by_cases ha2 : 25 ≤ a <;> by_cases hb1 : 30 ≤ b <;> by_cases hb2 : 25 ≤ b <;>
    simp [ha1, ha2, hb1, hb2, Indiz.rang] <;> omega

-- Anwendung auf konkrete Werte:
example : (indiz 24).rang ≤ (indiz 31).rang := indiz_monoton 24 31 (by decide)

/-- Beispiel zu `indiz_monoton`: 2,4, 2,5, 3,0 Promille steigen von keinem Indiz über ‚nur in besonderen Fällen‘ zu ‚indiziert‘. -/
theorem indiz_monoton_beispiel :
    (indiz 24).rang = 0 ∧ (indiz 25).rang = 1 ∧ (indiz 30).rang = 2 := by
  decide

/-- **Satz (ein Vergehen, für jede Zahl von Taten, RS0095936; ausgewiesen als Entfaltung von `anzahlVergehen`):** Die Zahl der Vergehen nach § 287 ist höchstens eins und, bei erfülltem Tatbestand, genau dann eins, wenn es mindestens eine Tat gibt. -/
theorem anzahlVergehen_hoechstens_eins (n : Nat) : anzahlVergehen n ≤ 1 ∧ (anzahlVergehen n = 1 ↔ 1 ≤ n) := by
  simp [anzahlVergehen]
  omega

-- Anwendung auf konkrete Werte:
example : anzahlVergehen 3 ≤ 1 := (anzahlVergehen_hoechstens_eins 3).1

end AustrianLawLean.StGB.UnterlassungVerhinderung
