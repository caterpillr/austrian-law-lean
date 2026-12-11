import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Mängelrüge beim Unternehmerkauf (§ 377 UGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. UGB § 377 (`NOR40069982`).

Zitate:
* **§ 377 Abs 1 UGB:** „Ist der Kauf für beide Teile ein unternehmensbezogenes Geschäft, so hat der
  Käufer dem Verkäufer Mängel der Ware, die er bei ordnungsgemäßem Geschäftsgang nach Ablieferung
  durch Untersuchung festgestellt hat oder feststellen hätte müssen, binnen angemessener Frist
  anzuzeigen.“
* **§ 377 Abs 2 UGB:** „Unterlässt der Käufer die Anzeige, so kann er Ansprüche auf Gewährleistung
  (§§ 922 ff. ABGB), auf Schadenersatz wegen des Mangels selbst (§ 933a Abs. 2 ABGB) sowie aus einem
  Irrtum über die Mangelfreiheit der Sache (§§ 871 f. ABGB) nicht mehr geltend machen.“
* **§ 377 Abs 3 UGB:** „Zeigt sich später ein solcher Mangel, so muss er ebenfalls in angemessener
  Frist angezeigt werden; andernfalls kann der Käufer auch in Ansehung dieses Mangels die in Abs. 2
  bezeichneten Ansprüche nicht mehr geltend machen.“
* **§ 377 Abs 4 UGB:** „Zur Erhaltung der Rechte des Käufers genügt die rechtzeitige Absendung der
  Anzeige; dies gilt auch dann, wenn die Anzeige dem Verkäufer nicht zugeht.“
* **§ 377 Abs 5 UGB:** „Der Verkäufer kann sich auf diese Vorschrift nicht berufen, wenn der Käufer
  beweist, dass der Verkäufer den Mangel vorsätzlich oder grob fahrlässig verursacht oder
  verschwiegen hat, oder wenn es sich um einen Viehmangel handelt, für den eine Vermutungsfrist
  (§ 925 ABGB) besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UGB §377" --gericht Justiz` (16 Treffer, 10 gelesen).
* **RS0122080** (OGH, Abs 3): „Vorbild der Neuregelung des § 377 Abs 3 UGB war Art 39
  UN-Kaufrechtsübk, der zugunsten des Käufers großzügiger auszulegen ist als § 377 HGB und in dessen
  Anwendungsbereich Rechtsprechung und Lehre im Zweifel eine Frist von 14 Tagen für angemessen
  erachten.“ Das Modell lässt die angemessene Frist als Parameter und verwendet 14 Tage nur im
  Beispiel (**Anwendung**; der Rechtssatz sagt „im Zweifel“ und spricht von Abs 3).
* **RS0127766** (OGH, Abs 5): „Die Wortfolge ‚vorsätzlich oder grob fahrlässig‘ in § 377 Abs 5 UGB
  bezieht sich sowohl auf ‚verschweigen‘ als auch auf ‚verursachen‘.“ Das Modell fasst beides in
  einer Wertung `verkaeuferVorsatzOderGrobFahrlaessig` zusammen (Voreinstellung offen).
* **RS0014264** (OGH): Verbesserungszusage oder Verbesserungsversuch des Verkäufers sind „in der
  Regel“ ein schlüssiger Verzicht auf die Verspätungseinrede; nicht modelliert.

## Befunde

* **Verbraucher müssen nicht rügen (`verbraucherkauf_keine_ruegepflicht`):** Die Obliegenheit
  besteht nur, wenn der Kauf für beide Teile unternehmensbezogen ist.
* **Rechtzeitige Absendung genügt (`absendung_genuegt`):** Die Anzeige muss nicht ankommen (Abs 4).
* **Unterlassene Rüge verliert alle drei Ansprüche (`unterlassene_ruege_verliert`):** Gewährleistung,
  Schadenersatz wegen des Mangels selbst und Irrtumsanfechtung (Abs 2); nicht aber andere Ansprüche
  (zum Beispiel Mangelfolgeschäden), die hier nicht berührt werden.
* **Vorsatz und grobe Fahrlässigkeit des Verkäufers heben die Obliegenheit auf
  (`arglist_keine_ruegeobliegenheit`):** Er kann sich auf § 377 nicht berufen, wenn der Käufer beweist,
  dass der Verkäufer den Mangel vorsätzlich oder grob fahrlässig verursacht oder verschwiegen hat (Abs 5).
* **Vorsatz und grobe Fahrlässigkeit sind eine Wertung (`folge_wie_bisher`, `folge_monoton`, `folge_exakt`,
  `folge_offen_beispiele`):** Ob der Verkäufer grob fahrlässig handelte, ist eine Wertung der Umstände, kein
  Faktum; sie steht im Modell auf `offen`, bis sie jemand entscheidet. Bei einem Unternehmerkauf ohne
  Viehmangel hängt dann das ganze Ergebnis daran (`ruegeOffen`): mit `ja` entfällt die Obliegenheit, mit `nein`
  bleiben die Ansprüche erhalten oder gehen verloren. Ist die Obliegenheit aus Tatsachen schon ausgeschlossen
  (Verbraucherkauf, Viehmangel), schlägt das Feststehende das Offene (`folge_feststehend_schlaegt_offen`).

## Nicht modelliert

* Ob ein Geschäft „unternehmensbezogen“ ist (§ 343 UGB), die Art der Untersuchung (Abs 1 „bei
  ordnungsgemäßem Geschäftsgang“) und die Länge der angemessenen Frist: sie sind Parameter. Die
  Zeit zwischen Entdeckung und Absendung geht als ganze Tage ein.
* Die Beweislast (Abs 5: der Käufer muss die Arglist beweisen), Verbesserungszusagen des Verkäufers
  (RS0014264), Viehmängel mit Vermutungsfrist (als Parameter), Aliud- und Mengenfehler.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.Maengelruege

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Kauf und der Mangel. -/
structure Kauf where
  /-- § 377 Abs 1: Der Kauf ist für beide Teile ein unternehmensbezogenes Geschäft. -/
  beideUnternehmer : Bool
  /-- § 377 Abs 5: Der Verkäufer hat den Mangel vorsätzlich oder grob fahrlässig verursacht oder
      verschwiegen (Käufer beweist). Eine Wertung der Umstände, kein Faktum; Voreinstellung offen. -/
  verkaeuferVorsatzOderGrobFahrlaessig : Wertung := .offen
  /-- § 377 Abs 5: Viehmangel mit Vermutungsfrist (§ 925 ABGB). -/
  viehmangelMitVermutungsfrist : Bool := false
  deriving DecidableEq, Repr

/-- Was aus der Rüge folgt. -/
inductive Folge where
  /-- § 377 gilt nicht für diesen Kauf oder der Verkäufer kann sich darauf nicht berufen. -/
  | keineRuegeobliegenheit
  /-- Rechtzeitig angezeigt: Die Ansprüche bleiben erhalten (Abs 4). -/
  | ansprueche_erhalten
  /-- Nicht rechtzeitig angezeigt: Gewährleistung, Schadenersatz wegen des Mangels selbst und
      Irrtumsanfechtung sind verloren (Abs 2, 3). -/
  | ansprueche_verloren
  /-- Ob die Obliegenheit besteht, hängt an der offenen Wertung `verkaeuferVorsatzOderGrobFahrlaessig`: Mit `ja` gibt es keine
      Obliegenheit, mit `nein` gehen die Ansprüche bei verspäteter Anzeige verloren (Abs 2, 5). -/
  | ruegeOffen
  deriving DecidableEq, Repr

/-- § 377 Abs 1 und 5: Besteht die Obliegenheit zur Mängelrüge? Der Unternehmerkauf ohne Viehmangel ist eine Tatsache; dazu
    kommt, dass der Verkäufer nicht vorsätzlich oder grob fahrlässig handelte (Wertung, Kleene-`und`). Steht aus den Tatsachen
    fest, dass es keine Obliegenheit gibt, bleibt das Ergebnis `nein`, auch bei offener Wertung. -/
def ruegeobliegenheitW (k : Kauf) : Wertung :=
  Wertung.und (Wertung.ofBool (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist))
    (Wertung.nicht k.verkaeuferVorsatzOderGrobFahrlaessig)

/-- § 377 Abs 1 und 3: Die Anzeige geht „binnen angemessener Frist“ ab. `tage` sind die Tage von der
    Ablieferung (offener Mangel, Abs 1) oder von der Entdeckung (später gezeigter Mangel, Abs 3)
    bis zur Absendung; `frist` ist die angemessene Frist in Tagen. -/
def rechtzeitig (tage frist : Nat) : Bool := decide (tage ≤ frist)

/-- § 377 Abs 2 und 4: Folge für die Ansprüche des Käufers. -/
def folge (k : Kauf) (tageBisAbsendung frist : Nat) : Folge :=
  match ruegeobliegenheitW k with
  | .nein => .keineRuegeobliegenheit
  | .offen => .ruegeOffen
  | .ja =>
    if rechtzeitig tageBisAbsendung frist then .ansprueche_erhalten
    else .ansprueche_verloren

/-- Wer als Verbraucher kauft (Kauf nicht für beide Teile unternehmensbezogen), muss nicht rügen. -/
theorem verbraucherkauf_keine_ruegepflicht (k : Kauf) (h : k.beideUnternehmer = false) (t f : Nat) :
    folge k t f = .keineRuegeobliegenheit := by
  simp [folge, ruegeobliegenheitW, h, Wertung.und, Wertung.ofBool]

/-- Arglist oder grobe Fahrlässigkeit des Verkäufers: keine Obliegenheit (Abs 5). -/
theorem arglist_keine_ruegeobliegenheit (k : Kauf) (h : k.verkaeuferVorsatzOderGrobFahrlaessig = .ja)
    (t f : Nat) : folge k t f = .keineRuegeobliegenheit := by
  simp only [folge, ruegeobliegenheitW, h, Wertung.nicht]
  cases k.beideUnternehmer && !k.viehmangelMitVermutungsfrist <;> simp [Wertung.und, Wertung.ofBool]

/-- Beim Unternehmerkauf ohne Ausnahme: rechtzeitige Absendung erhält die Ansprüche, verspätete
    verliert sie (Abs 2 und 4). Je länger der Käufer wartet, desto schlechter: Absendung nach
    `t` Tagen verliert die Ansprüche nur, wenn auch jede spätere sie verliert. -/
theorem spaeter_nie_besser (k : Kauf) {t1 t2 : Nat} (f : Nat) (h : t1 ≤ t2)
    (hv : folge k t1 f = .ansprueche_verloren) : folge k t2 f = .ansprueche_verloren := by
  cases hw : ruegeobliegenheitW k <;> simp [folge, hw, rechtzeitig] at hv ⊢ <;> omega

/-- Unternehmerkauf, kein Ausnahmegrund (Verschulden des Verkäufers verneint): Rüge nach 10 Tagen bei angemessener Frist von
    14 Tagen erhält die Ansprüche, nach 20 Tagen sind sie verloren (Abs 2). -/
theorem unterlassene_ruege_verliert :
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 10 14 = .ansprueche_erhalten ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 20 14 = .ansprueche_verloren := by decide

/-- Die Absendung genügt (Abs 4): Das Modell fragt nur, wann abgesendet wurde, nicht, ob die Anzeige
    ankam. Gleicher Tag der Absendung wie die Frist: noch rechtzeitig. -/
theorem absendung_genuegt :
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 14 14 = .ansprueche_erhalten := by decide

/-- Alle Ausgänge: Verbraucher, Viehmangel und Arglist ohne Obliegenheit, sonst erhalten oder verloren; bei offener Wertung
    `ruegeOffen`. -/
theorem alle_ausgaenge :
    folge { beideUnternehmer := false, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 100 14 = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true, viehmangelMitVermutungsfrist := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 100 14
      = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .ja } 100 14
      = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 1 14 = .ansprueche_erhalten ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 15 14 = .ansprueche_verloren ∧
    folge { beideUnternehmer := true } 15 14 = .ruegeOffen := by decide

/-! ## Offene Wertung: Vorsatz oder grobe Fahrlässigkeit des Verkäufers -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `folge` wie die frühere Bool-Fassung
    (`verkaeuferVorsatzOderGrobFahrlaessig : Bool`, `ja` als `true`): Obliegenheit nur beim Unternehmerkauf ohne Viehmangel
    und ohne Vorsatz oder grobe Fahrlässigkeit, dann rechtzeitig oder verloren. -/
theorem folge_wie_bisher (k : Kauf) (t f : Nat) (h : k.verkaeuferVorsatzOderGrobFahrlaessig ≠ .offen) :
    folge k t f =
      if !(k.beideUnternehmer && !decide (k.verkaeuferVorsatzOderGrobFahrlaessig = .ja) &&
          !k.viehmangelMitVermutungsfrist) then .keineRuegeobliegenheit
      else if rechtzeitig t f then .ansprueche_erhalten
      else .ansprueche_verloren := by
  unfold folge ruegeobliegenheitW
  cases hw : k.verkaeuferVorsatzOderGrobFahrlaessig <;> rw [hw] at h <;> try exact absurd rfl h
  all_goals
    cases hb : k.beideUnternehmer <;> cases hv : k.viehmangelMitVermutungsfrist <;>
      simp [Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Satz (feststehend schlägt offen, § 377 Abs 1 und 5):** Beim Verbraucherkauf und beim Viehmangel mit Vermutungsfrist steht
    fest, dass es keine Rügeobliegenheit gibt, auch wenn Vorsatz oder grobe Fahrlässigkeit offen sind. -/
theorem folge_feststehend_schlaegt_offen (k : Kauf) (t f : Nat)
    (h : k.beideUnternehmer = false ∨ k.viehmangelMitVermutungsfrist = true) :
    folge k t f = .keineRuegeobliegenheit := by
  rcases h with h | h <;> simp [folge, ruegeobliegenheitW, h, Wertung.und, Wertung.ofBool]

/-- Der Kauf als Eingabe: `k'` verfeinert `k`, wenn es sich nur in der Wertung `verkaeuferVorsatzOderGrobFahrlaessig`
    unterscheidet und diese verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kauf :=
  ⟨fun k k' => ∃ w, k' = { k with verkaeuferVorsatzOderGrobFahrlaessig := w } ∧
      Wertung.Verfeinert k.verkaeuferVorsatzOderGrobFahrlaessig w,
   fun k => k.verkaeuferVorsatzOderGrobFahrlaessig ≠ .offen⟩

/-- Die Folge als flacher Ergebnistyp mit dem Offen-Ausgang `Folge.ruegeOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Folge :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Folge.ruegeOffen

/-- Hilfssatz: Ohne Unternehmerkauf oder bei Viehmangel steht die Obliegenheit fest nicht an. -/
private theorem oblW_ohne (k : Kauf) (hb : (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist) = false) :
    ruegeobliegenheitW k = .nein := by
  simp [ruegeobliegenheitW, hb, Wertung.und, Wertung.ofBool]

/-- Hilfssatz: Beim Unternehmerkauf ohne Viehmangel ist die Obliegenheit die Verneinung der Wertung. -/
private theorem oblW_mit (k : Kauf) (hb : (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist) = true) :
    ruegeobliegenheitW k = Wertung.nicht k.verkaeuferVorsatzOderGrobFahrlaessig := by
  unfold ruegeobliegenheitW
  rw [hb]
  cases k.verkaeuferVorsatzOderGrobFahrlaessig <;> rfl

/-- Hilfssatz: `folge` ist genau dann `ruegeOffen`, wenn die Obliegenheit offen ist. -/
private theorem folge_offen_gdw (k : Kauf) (t f : Nat) :
    folge k t f = .ruegeOffen ↔ ruegeobliegenheitW k = .offen := by
  unfold folge
  cases hw : ruegeobliegenheitW k <;> simp
  split <;> simp

/-- **Satz (Monotonie, `folge`, Schnittstelle):** Entscheidet man Vorsatz oder grobe Fahrlässigkeit, verfeinert sich die Folge:
    `ruegeOffen` darf sich entscheiden, ein entschiedenes Ergebnis bleibt gleich (`Monoton.bestimmt_bleibt`). -/
theorem folge_monoton (t f : Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (fun k => folge k t f) := by
  rintro k _ ⟨w, rfl, hw⟩
  show folge k t f = .ruegeOffen ∨ folge k t f = folge { k with verkaeuferVorsatzOderGrobFahrlaessig := w } t f
  by_cases hb : (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist) = true
  · rcases hw with h | h
    · left
      rw [folge_offen_gdw, oblW_mit k hb, h]; rfl
    · right
      unfold folge
      rw [oblW_mit k hb, oblW_mit { k with verkaeuferVorsatzOderGrobFahrlaessig := w } hb, h]
  · have hb' : (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist) = false := by simpa using hb
    right
    unfold folge
    rw [oblW_ohne k hb', oblW_ohne { k with verkaeuferVorsatzOderGrobFahrlaessig := w } hb']

/-- **Satz (Exaktheit, `folge`, Schnittstelle):** Ist die Folge `ruegeOffen`, gibt es zwei Verfeinerungen der Wertung mit
    entschiedenen, verschiedenen Folgen: `ja` ergibt `keineRuegeobliegenheit`, `nein` `ansprueche_erhalten` oder
    `ansprueche_verloren`. Die Wertung kommt im Ausdruck genau einmal vor (read-once). -/
theorem folge_exakt (t f : Nat) : Grundlagen.WertungSchnittstelle.Exakt (fun k => folge k t f) := by
  intro k ho
  have ho' : folge k t f = .ruegeOffen := Decidable.of_not_not ho
  have hb : (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist) = true := by
    refine Classical.byContradiction fun hb => ?_
    have hb' : (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist) = false := by simpa using hb
    have := (folge_offen_gdw k t f).1 ho'
    rw [oblW_ohne k hb'] at this
    cases this
  have hk : k.verkaeuferVorsatzOderGrobFahrlaessig = .offen := by
    have := (folge_offen_gdw k t f).1 ho'
    rw [oblW_mit k hb] at this
    revert this
    cases k.verkaeuferVorsatzOderGrobFahrlaessig <;> simp [Wertung.nicht]
  have e1 : folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .ja } t f = .keineRuegeobliegenheit := by
    unfold folge
    rw [oblW_mit { k with verkaeuferVorsatzOderGrobFahrlaessig := .ja } hb]
    rfl
  have e2 : folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .nein } t f = .ansprueche_erhalten ∨
      folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .nein } t f = .ansprueche_verloren := by
    unfold folge
    rw [oblW_mit { k with verkaeuferVorsatzOderGrobFahrlaessig := .nein } hb]
    show (if rechtzeitig t f = true then Folge.ansprueche_erhalten else Folge.ansprueche_verloren) = _ ∨ _
    split
    · left; rfl
    · right; rfl
  refine ⟨{ k with verkaeuferVorsatzOderGrobFahrlaessig := .ja }, { k with verkaeuferVorsatzOderGrobFahrlaessig := .nein },
    ⟨.ja, rfl, hk ▸ Wertung.offen_verfeinert _⟩, ⟨.nein, rfl, hk ▸ Wertung.offen_verfeinert _⟩, ?_, ?_, ?_⟩
  · show folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .ja } t f ≠ .ruegeOffen
    rw [e1]; simp
  · show folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .nein } t f ≠ .ruegeOffen
    rcases e2 with h | h <;> rw [h] <;> simp
  · show ¬ (folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .ja } t f = .ruegeOffen ∨
      folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .ja } t f =
        folge { k with verkaeuferVorsatzOderGrobFahrlaessig := .nein } t f)
    rw [e1]
    rcases e2 with h | h <;> rw [h] <;> simp

/-- Hilfssatz: Eine entschiedene Eingabe wird von keiner Verfeinerung geändert. -/
private theorem kauf_entschieden_stabil (k k' : Kauf) (hk : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden k)
    (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k k') : k' = k := by
  obtain ⟨w, rfl, hw⟩ := h
  have := Wertung.gleich_wenn_bestimmt hw hk
  rw [← this]

/-- **Satz (Vollständigkeit, `folge`, Schnittstelle):** Ist die Wertung entschieden, ist die Folge nie `ruegeOffen`. -/
theorem folge_vollstaendig (t f : Nat) : Grundlagen.WertungSchnittstelle.Vollstaendig (fun k => folge k t f) :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig kauf_entschieden_stabil (folge_exakt t f)

/-- **Satz (Monotonie und Exaktheit zusammen):** `folge` ist monoton und exakt; die Folge ist also offen genau dann, wenn zwei
    Verfeinerungen der Wertung verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem folge_monoton_exakt (t f : Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (fun k => folge k t f) ∧
      Grundlagen.WertungSchnittstelle.Exakt (fun k => folge k t f) :=
  ⟨folge_monoton t f, folge_exakt t f⟩

/-- **Satz (Obliegenheit als Wertung, aus den Kombinatoren):** `ruegeobliegenheitW` ist exakt, monoton und vollständig. Der
    Beweis zerlegt sie in eine Tatsache (Unternehmerkauf ohne Viehmangel, `Exakt.ofBool_und`) und die verneinte Wertung
    (`Exakt.nicht`, `exakt_wertung`) und braucht keine Fallunterscheidung über die Folge. -/
theorem ruegeobliegenheitW_exakt_monoton_vollstaendig :
    Grundlagen.WertungSchnittstelle.Exakt ruegeobliegenheitW ∧
    Grundlagen.WertungSchnittstelle.Monoton ruegeobliegenheitW ∧
    Grundlagen.WertungSchnittstelle.Vollstaendig ruegeobliegenheitW := by
  have hfix : ∀ k k' : Kauf, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert k k' →
      (fun c => Wertung.und (Wertung.ofBool (k'.beideUnternehmer && !k'.viehmangelMitVermutungsfrist)) (Wertung.nicht c)) =
      (fun c => Wertung.und (Wertung.ofBool (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist)) (Wertung.nicht c)) := by
    rintro k _ ⟨w, rfl, _⟩; rfl
  have hex : Grundlagen.WertungSchnittstelle.Exakt ruegeobliegenheitW :=
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (k : Kauf) (c : Wertung) => Wertung.und (Wertung.ofBool (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist)) (Wertung.nicht c))
      (r := fun (k : Kauf) => k.verkaeuferVorsatzOderGrobFahrlaessig)
      (fun (k : Kauf) => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _
        (Grundlagen.WertungSchnittstelle.Exakt.nicht Grundlagen.WertungSchnittstelle.exakt_wertung))
      hfix (fun (k : Kauf) (c : Wertung) h => ⟨{ k with verkaeuferVorsatzOderGrobFahrlaessig := c }, ⟨c, rfl, h⟩, rfl⟩)
  have hr : Grundlagen.WertungSchnittstelle.Monoton (fun k : Kauf => k.verkaeuferVorsatzOderGrobFahrlaessig) := by
    rintro k _ ⟨w, rfl, hw⟩; exact hw
  exact ⟨hex,
    Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (k : Kauf) (c : Wertung) => Wertung.und (Wertung.ofBool (k.beideUnternehmer && !k.viehmangelMitVermutungsfrist)) (Wertung.nicht c))
      (r := fun (k : Kauf) => k.verkaeuferVorsatzOderGrobFahrlaessig)
      (fun (k : Kauf) (c c' : Wertung) h => Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono h)) hfix hr,
    Grundlagen.WertungSchnittstelle.Exakt.vollstaendig kauf_entschieden_stabil hex⟩

/-- **Beispiel (offene Wertung, AP 209c):** Beim Unternehmerkauf ohne Viehmangel ist die Folge bei offener Wertung (der
    Voreinstellung) offen, gleich nach wie vielen Tagen angezeigt wird. Mit `ja` gibt es keine Obliegenheit, mit `nein` kommt es
    auf die Frist an. Beim Verbraucherkauf und beim Viehmangel ist die Folge trotz offener Wertung entschieden (feststehend
    schlägt offen). -/
theorem folge_offen_beispiele :
    ({ beideUnternehmer := true } : Kauf).verkaeuferVorsatzOderGrobFahrlaessig = .offen ∧
    folge { beideUnternehmer := true } 10 14 = .ruegeOffen ∧
    folge { beideUnternehmer := true } 20 14 = .ruegeOffen ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .ja } 20 14 = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 10 14 = .ansprueche_erhalten ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 20 14 = .ansprueche_verloren ∧
    folge { beideUnternehmer := false } 20 14 = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true, viehmangelMitVermutungsfrist := true } 20 14 = .keineRuegeobliegenheit := by
  decide

end AustrianLawLean.UGB.Maengelruege
