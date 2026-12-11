import AustrianLawLean.EMRK.Garantien
import AustrianLawLean.StGB.Analogieverbot

/-!
# Keine Strafe ohne Gesetz: Art 7 EMRK (mit § 1 und § 61 StGB)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 7 (`NOR12016938`), Art 15 (`NOR12016946`), § 0 (`NOR40233921`). StGB (BGBl. Nr. 60/1974): § 1 (`NOR12029542`), § 61 (`NOR12029604`). Keine kundgemachte künftige Fassung. **Rang:** Die EMRK ist nach ihrem § 0 mit Verfassungsrang ausgestattet; im § 0 steht kein Vorbehalt Österreichs zu Art 7.

Zitate:
* **Art 7 Abs 1 EMRK:** „Niemand kann wegen einer Handlung oder Unterlassung verurteilt werden, die zur Zeit ihrer Begehung nach inländischem oder internationalem Recht nicht strafbar war. Ebenso darf keine höhere Strafe als die im Zeitpunkt der Begehung der strafbaren Handlung angedrohte Strafe verhängt werden.“
* **Art 7 Abs 2 EMRK:** „Durch diesen Artikel darf die Verurteilung oder Bestrafung einer Person nicht ausgeschlossen werden, die sich einer Handlung oder Unterlassung schuldig gemacht hat, welche im Zeitpunkt ihrer Begehung nach den von den zivilisierten Völkern allgemein anerkannten Rechtsgrundsätzen strafbar war.“
* **Art 15 Abs 2 EMRK:** „Die vorstehende Bestimmung gestattet kein Außerkraftsetzen des Artikels 2 außer bei Todesfällen, die auf rechtmäßige Kriegshandlungen zurückzuführen sind, oder der Artikel 3, 4, Abs. 1, und 7.“ (Art 7 ist gesperrt: `EMRK.Absolut.abs2_sperrt_art3_art4_art7`.)
* **§ 1 Abs 1 StGB:** „Eine Strafe oder eine vorbeugende Maßnahme darf nur wegen einer Tat verhängt werden, die unter eine ausdrückliche gesetzliche Strafdrohung fällt und schon zur Zeit ihrer Begehung mit Strafe bedroht war.“
* **§ 1 Abs 2 Satz 1 StGB:** „Eine schwerere als die zur Zeit der Begehung angedrohte Strafe darf nicht verhängt werden.“
* **§ 61 StGB:** „Die Strafgesetze sind auf Taten anzuwenden, die nach dem Inkrafttreten begangen worden sind. Auf früher begangene Taten sind sie dann anzuwenden, wenn die Gesetze, die zur Zeit der Tat gegolten haben, für den Täter in ihrer Gesamtauswirkung nicht günstiger waren.“

## Rechtsprechung

* **VfGH G94/2017** (29. 11. 2017, ECLI:AT:VFGH:2017:G94.2017): „Im Lichte dessen gebietet es Art7 EMRK, bei Änderung der Rechtslage nach Begehung der Straftat die für den Angeklagten mildere Strafe zu verhängen.“ Das Modell: Obergrenze der Strafe ist bei Änderung der Rechtslage die mildere der beiden Strafdrohungen (`Strafhoehe`).
* Ebenso die Linie von **VfGH G368/2020 ua** (23. 6. 2021, ECLI:AT:VFGH:2021:G368.2020; Rechtssatz gelesen, hier nur genannt) und **VfGH G72/2014** (2. 12. 2014; Rückwirkungsanordnung in § 135 Abs 27 KFG: Verstoß gegen Art 7 Abs 1, nur als Leitsatz gelesen).
* Die Rechtsprechung des EGMR zu Art 7 (Vorhersehbarkeit, Klarheitsgebot, Begriff der „Strafe“, Verjährung) ist hier **nicht geprüft**.

## Modell

* **Teil 1 (Strafbarkeit zur Tatzeit, Abs 1 Satz 1 und Abs 2):** `strafbarkeit` ist das Kleene-„oder“ aus der Strafbarkeit nach inländischem Recht, nach internationalem Recht und nach den allgemein anerkannten Rechtsgrundsätzen (Abs 2). **Anschluss an das StGB:** `tatzeitStrafbar` rechnet die Strafbarkeit nach inländischem Recht aus `StGB.Analogieverbot.strafeZulaessig` (§ 1 Abs 1 StGB: ausdrückliche gesetzliche Strafdrohung im äußerst möglichen Wortsinn, zur Tatzeit mit Strafe bedroht): wer dort nicht strafbar ist, ist es nach inländischem Recht nicht.
* **Teil 2 (Strafhöhe, Abs 1 Satz 2, und mildere Strafe):** `Strafhoehe` führt die verhängte Strafe, die Strafdrohung zur Tatzeit und (bei Änderung der Rechtslage) die Strafdrohung zur Entscheidung als Zahlen in gleicher Einheit (etwa Höchstmaß in Monaten); ob das neue Recht in seiner Gesamtauswirkung günstiger ist (§ 61 StGB), ist eine Wertung. Die Prüfung `pruefeHoehe` hat die Grenzen auf beiden Seiten.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Die Voreinstellung jeder Wertung ist `offen`.** Ob eine Handlung zur Tatzeit strafbar war, wertet der Aufrufer; die Brücke `tatzeitStrafbar` ist aus den Eingaben des Analogieverbots berechnet (Bool-Tatsachen), nicht vorbelegt.
* **`keinVerstoss` heißt nur:** Art 7 ist in den zwei Teilen (Strafbarkeit, Strafhöhe) nicht verletzt, **nicht, dass die Verurteilung insgesamt rechtmäßig ist** (Schuld, Verfahren: Art 6 EMRK, `EMRK.FairesVerfahren`; Strafbemessung, Verjährung).
* **Ein feststehender Mangel schlägt Offen** (`mangel_schlaegt_offen`): Ist die Handlung zur Tatzeit nicht strafbar (`nein` in allen drei Gründen) oder die Strafe zu hoch, ist das Ergebnis `verstoss`, gleich wie der andere Teil ausfällt; `offen` ist nie `keinVerstoss` (`offen_nie_kein_verstoss`).
* **Die Gesamtauswirkung (§ 61 StGB) ist eine Wertung, `neuesGuenstiger`:** `offen` bis zur Beurteilung; ist die Strafe nicht höher als beide Strafdrohungen, ist sie in jedem Fall nicht über der Obergrenze (`obergrenze_beide_seiten`); liegt sie zwischen beiden, entscheidet die Wertung: `ja` verletzt, `nein` verletzt nicht, `offen` bleibt offen.

## Befunde

* **Die Strafe darf nie höher sein als die zur Tatzeit angedrohte (`hoehe_grenze_tatzeit`):** Genau auf der Grenze zulässig, eine Einheit darüber verletzt (Grenzfall beidseitig).
* **Bei Änderung der Rechtslage gilt die mildere Strafdrohung (`lex_mitior_grenze`):** Ist das neue Recht in der Gesamtauswirkung günstiger (`ja`), ist sein Höchstmaß die Obergrenze; das steht nicht im Wortlaut des Art 7 (Spannung unten), wohl in § 61 StGB (frühere Taten nach neuem Recht, wenn das alte nicht günstiger war).
* **Der Wortlaut allein käme anders aus (`wortlaut_ungleich_rechtsprechung_art7`):** Ein Aufrufer, der nur Art 7 Abs 1 Satz 2 prüft, hält eine Strafe zwischen den beiden Drohungen für zulässig; mit G94/2017 ist sie es nicht, wenn das neue Recht günstiger ist.
* **Art 7 Abs 2 EMRK ist weiter als § 1 Abs 1 StGB:** Abs 2 lässt die Verurteilung nach den von den zivilisierten Völkern allgemein anerkannten Rechtsgrundsätzen zu; § 1 Abs 1 StGB verlangt eine ausdrückliche gesetzliche Strafdrohung. Das Modell führt beide als getrennte Gründe: Wer nach dem StGB nicht strafbar ist, kann nach Abs 2 strafbar sein (`abs2_gilt_neben_stgb`); ob eine Verurteilung allein darauf österreichisches Recht gestattet, ist nicht Gegenstand dieses Moduls.

## Nicht modelliert

* Das Klarheits- und Bestimmtheitsgebot (Vorhersehbarkeit der Strafbarkeit), Verjährung und Verfahrensrecht (das Rückwirkungsverbot gilt nach VfGH G94/2017 nur für materiell-strafrechtliche Bestimmungen; die Einordnung wertet der Aufrufer), die Gesamtauswirkung (§ 61 StGB) im Einzelnen (Strafart, Nebenfolgen, Dauer der Strafdrohung): nur als Wertung `neuesGuenstiger`.
* Der Vergleich verschiedener Strafarten (Geldstrafe gegen Freiheitsstrafe) und vorbeugende Maßnahmen (§ 1 Abs 2 Satz 2 und 3 StGB): `Strafhoehe` rechnet in einer gemeinsamen Einheit.
* Das Verwaltungsstrafrecht im Einzelnen (§ 1 VStG) und das Verhältnis zu Art 49 GRC.

## Spannungen

### Art 7 EMRK nennt nur die zur Tatzeit angedrohte Strafe, der VfGH gebietet bei geänderter Rechtslage die mildere
**Art:** Ergänzung

**Wortlaut:** Art 7 Abs 1 Satz 2 EMRK: „Ebenso darf keine höhere Strafe als die im Zeitpunkt der Begehung der strafbaren Handlung angedrohte Strafe verhängt werden.“ (`NOR12016938`)

**Rechtsprechung:** VfGH G94/2017, 29. 11. 2017: „Im Lichte dessen gebietet es Art7 EMRK, bei Änderung der Rechtslage nach Begehung der Straftat die für den Angeklagten mildere Strafe zu verhängen.“

**Modell:** Das Modell folgt dem VfGH: Obergrenze ist bei günstigerem neuen Recht dessen Strafdrohung (`lex_mitior_grenze`); der Wortlaut allein hätte nur die Drohung zur Tatzeit als Grenze (`wortlaut_ungleich_rechtsprechung_art7`). § 61 Satz 2 StGB hat diese Wirkung im Strafrecht des StGB schon nach seinem Wortlaut.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.StrafeOhneGesetz

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Garantien (Pruefung)
open AustrianLawLean.ABGB.Auslegung (Rahmen Lesart)

/-- Die zwei Teile des Art 7, die das Modell prüft. -/
inductive Teil where
  /-- Strafbarkeit zur Tatzeit (Abs 1 Satz 1, Abs 2). -/
  | strafbarkeit
  /-- Höhe der Strafe (Abs 1 Satz 2, mildere Strafe bei geänderter Rechtslage). -/
  | hoehe
  deriving DecidableEq, Repr

/-- Die Strafbarkeit nach inländischem Recht zur Tatzeit, aus dem Analogieverbot (§ 1 Abs 1 StGB): `ja` genau dann, wenn die Strafe nach `strafeZulaessig` zulässig ist (die Tat liegt im äußersten Wortsinn der Strafdrohung und war zur Tatzeit mit Strafe bedroht). -/
def tatzeitStrafbar {α : Type} (r : Rahmen α) (l : Lesart α) (zurTatzeit : Bool) (x : α) : Wertung :=
  Wertung.ofBool (StGB.Analogieverbot.strafeZulaessig r l zurTatzeit x)

/-- **Satz (Brücke zum Analogieverbot):** `ja` genau dann, wenn `strafeZulaessig` gilt; sonst `nein`, nie `offen`. -/
theorem tatzeitStrafbar_ja_iff {α : Type} (r : Rahmen α) (l : Lesart α) (z : Bool) (x : α) :
    tatzeitStrafbar r l z x = .ja ↔ StGB.Analogieverbot.strafeZulaessig r l z x = true := by
  unfold tatzeitStrafbar
  cases h : StGB.Analogieverbot.strafeZulaessig r l z x <;> simp [Wertung.ofBool]

/-- Strafbarkeit zur Tatzeit nach Art 7 Abs 1 Satz 1 und Abs 2: Kleene-„oder“ der drei Gründe. -/
def strafbarkeit (inlaendisch international rechtsgrundsaetze : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder inlaendisch international) rechtsgrundsaetze

/-- Die Strafhöhe. Alle Zahlen in gleicher Einheit (etwa Höchstmaß in Monaten Freiheitsstrafe). -/
structure Strafhoehe where
  /-- Die verhängte Strafe. -/
  verhaengt : Nat
  /-- Die Strafdrohung zur Zeit der Begehung. -/
  drohungTatzeit : Nat
  /-- Die Strafdrohung zur Zeit der Entscheidung nach einer Änderung der Rechtslage (`none`: Rechtslage unverändert). -/
  drohungEntscheidung : Option Nat := none
  /-- Ist das neue Recht für den Täter in seiner Gesamtauswirkung günstiger (§ 61 StGB)? Wertung. -/
  neuesGuenstiger : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Strafhöhe. -/
inductive HoeheErgebnis where
  /-- Die Strafe ist höher als die zur Tatzeit angedrohte (Abs 1 Satz 2). -/
  | ueberTatzeitDrohung
  /-- Das neue Recht ist günstiger (`ja`) und die Strafe liegt über dessen Drohung (VfGH G94/2017). -/
  | ueberMilderes
  /-- Die Strafe liegt zwischen beiden Drohungen, ob das neue Recht günstiger ist, ist offen. -/
  | offen
  /-- Die Strafe liegt in beiden Fällen nicht über der Obergrenze. -/
  | keinVerstoss
  deriving DecidableEq, Repr

/-- Prüfung der Strafhöhe. -/
def pruefeHoehe (s : Strafhoehe) : HoeheErgebnis :=
  if s.drohungTatzeit < s.verhaengt then .ueberTatzeitDrohung
  else match s.drohungEntscheidung with
    | none => .keinVerstoss
    | some n =>
      if s.verhaengt ≤ n then .keinVerstoss
      else match s.neuesGuenstiger with
        | .ja => .ueberMilderes
        | .nein => .keinVerstoss
        | .offen => .offen

/-- Die Strafhöhe als Wertung für den Katalog: `ja` bei keinem Verstoß, `nein` bei Verstoß, `offen`. -/
def hoeheWert (s : Strafhoehe) : Wertung :=
  match pruefeHoehe s with
  | .keinVerstoss => .ja
  | .offen => .offen
  | _ => .nein

/-- **Satz (Grenze der Tatzeit-Drohung, beide Seiten):** Genau auf der Drohung zur Tatzeit kein Verstoß, eine Einheit darüber ein Verstoß (bei unveränderter Rechtslage). -/
theorem hoehe_grenze_tatzeit :
    pruefeHoehe { verhaengt := 24, drohungTatzeit := 24 } = .keinVerstoss ∧
    pruefeHoehe { verhaengt := 25, drohungTatzeit := 24 } = .ueberTatzeitDrohung := by decide

/-- **Satz (mildere Strafe bei geänderter Rechtslage, beide Seiten):** Altes Recht 24, neues Recht 12, neues günstiger (`ja`): 12 zulässig, 13 verletzt. -/
theorem lex_mitior_grenze :
    pruefeHoehe { verhaengt := 12, drohungTatzeit := 24, drohungEntscheidung := some 12, neuesGuenstiger := .ja } =
      .keinVerstoss ∧
    pruefeHoehe { verhaengt := 13, drohungTatzeit := 24, drohungEntscheidung := some 12, neuesGuenstiger := .ja } =
      .ueberMilderes := by decide

/-- **Satz (offen: Strafe zwischen den Drohungen):** Alt 24, neu 12, Gesamtauswirkung offen: bis 12 kein Verstoß, 13 offen, 24 offen, 25 Verstoß gegen die Tatzeit-Drohung. -/
theorem obergrenze_beide_seiten :
    pruefeHoehe { verhaengt := 12, drohungTatzeit := 24, drohungEntscheidung := some 12 } = .keinVerstoss ∧
    pruefeHoehe { verhaengt := 13, drohungTatzeit := 24, drohungEntscheidung := some 12 } = .offen ∧
    pruefeHoehe { verhaengt := 24, drohungTatzeit := 24, drohungEntscheidung := some 12 } = .offen ∧
    pruefeHoehe { verhaengt := 25, drohungTatzeit := 24, drohungEntscheidung := some 12 } = .ueberTatzeitDrohung := by
  decide

/-- **Satz (neues Recht nicht günstiger):** Ist das neue Recht in der Gesamtauswirkung nicht günstiger (`nein`), bleibt die Drohung zur Tatzeit die Grenze: auch eine Strafe über der Drohung des neuen Rechts verletzt Art 7 nicht (die Gesamtauswirkung hat der Aufrufer festgestellt). -/
theorem neues_nicht_guenstiger :
    pruefeHoehe { verhaengt := 20, drohungTatzeit := 24, drohungEntscheidung := some 12, neuesGuenstiger := .nein } =
      .keinVerstoss := by decide

/-- **Satz (der Wortlaut allein kommt anders aus):** Nur nach dem Wortlaut des Art 7 Abs 1 Satz 2 (Strafe nicht höher als die zur Tatzeit angedrohte) wäre eine Strafe von 13 bei Drohungen 24 und 12 zulässig; mit der Rechtsprechung (G94/2017) verletzt sie Art 7, wenn das neue Recht günstiger ist. -/
theorem wortlaut_ungleich_rechtsprechung_art7 :
    (13 ≤ 24) ∧
    pruefeHoehe { verhaengt := 13, drohungTatzeit := 24, drohungEntscheidung := some 12, neuesGuenstiger := .ja } =
      .ueberMilderes := by decide

/-- Der Verstoß in Teil 2 ist für `hoeheWert` ein feststehender Mangel. -/
theorem hoeheWert_nein_bei_verstoss (s : Strafhoehe) (h : pruefeHoehe s = .ueberTatzeitDrohung ∨ pruefeHoehe s = .ueberMilderes) :
    hoeheWert s = .nein := by
  unfold hoeheWert; rcases h with h | h <;> simp [h]

/-- Ergebnis der Prüfung von Art 7 EMRK. -/
inductive Ergebnis where
  /-- Ein feststehender Mangel im genannten Teil. -/
  | verstoss (t : Teil)
  /-- Nicht entschieden, im genannten Teil. -/
  | offen (t : Teil)
  /-- Beide Teile sind `ja`: Art 7 ist nicht verletzt (nicht: die Verurteilung ist insgesamt rechtmäßig). -/
  | keinVerstoss
  deriving DecidableEq, Repr

/-- Die Teile als Liste: feste zwei Einträge. -/
def teile (strafbar : Wertung) (s : Strafhoehe) : List (Teil × Wertung) :=
  [(.strafbarkeit, strafbar), (.hoehe, hoeheWert s)]

/-- Prüfung von Art 7 EMRK: `strafbar` ist die Strafbarkeit zur Tatzeit (`strafbarkeit`), `s` die Strafhöhe. -/
def pruefeArt7 (strafbar : Wertung) (s : Strafhoehe) : Ergebnis :=
  match Garantien.pruefe (teile strafbar s) with
  | .gewahrt => .keinVerstoss
  | .verletzt t => .verstoss t
  | .offen t => .offen t

/-- **Satz (kein Verstoß genau dann, wenn beide Teile `ja` sind):** Ein `offen` genügt nie. -/
theorem kein_verstoss_iff (strafbar : Wertung) (s : Strafhoehe) :
    pruefeArt7 strafbar s = .keinVerstoss ↔ (strafbar = .ja ∧ pruefeHoehe s = .keinVerstoss) := by
  have key := Garantien.gewahrt_iff (teile strafbar s)
  unfold pruefeArt7
  cases hp : Garantien.pruefe (teile strafbar s) with
  | gewahrt =>
    have h1 := key.1 hp
    simp only [teile, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h1
    have h2 : pruefeHoehe s = .keinVerstoss := by
      have := h1.2
      unfold hoeheWert at this
      cases h : pruefeHoehe s <;> simp_all
    exact ⟨fun _ => ⟨h1.1, h2⟩, fun _ => rfl⟩
  | verletzt t =>
    refine ⟨fun h => (by cases h), fun hq => ?_⟩
    have := key.2 (by
      simp only [teile, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      refine ⟨hq.1, ?_⟩
      simp [hoeheWert, hq.2])
    rw [hp] at this; cases this
  | offen t =>
    refine ⟨fun h => (by cases h), fun hq => ?_⟩
    have := key.2 (by
      simp only [teile, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      refine ⟨hq.1, ?_⟩
      simp [hoeheWert, hq.2])
    rw [hp] at this; cases this

/-- **Satz (ein feststehender Mangel schlägt Offen):** War die Handlung zur Tatzeit nicht strafbar (`nein`), ist das Ergebnis `verstoss`, gleich wie die Strafhöhe ausfällt. -/
theorem mangel_schlaegt_offen (s : Strafhoehe) : ∃ t, pruefeArt7 .nein s = .verstoss t := by
  obtain ⟨t, ht⟩ := Garantien.mangel_geht_vor_offen (teile .nein s) (.strafbarkeit, .nein) (by simp [teile]) rfl
  exact ⟨t, by simp [pruefeArt7, ht]⟩

/-- **Satz (offen ist nie „kein Verstoß“):** Ist die Strafbarkeit offen, ist das Ergebnis nie `keinVerstoss`. -/
theorem offen_nie_kein_verstoss (s : Strafhoehe) : pruefeArt7 .offen s ≠ .keinVerstoss := by
  intro h
  have := ((kein_verstoss_iff _ s).1 h).1
  cases this

/-- **Satz (Abs 2 gilt neben dem StGB):** Ist die Handlung nach inländischem Recht nicht strafbar (`nein`), aber nach den allgemein anerkannten Rechtsgrundsätzen (`ja`), ist die Strafbarkeit nach Art 7 `ja`. -/
theorem abs2_gilt_neben_stgb : strafbarkeit .nein .nein .ja = .ja := by decide

/-- **Satz (nicht strafbar in allen drei Gründen):** `nein`. -/
theorem nicht_strafbar : strafbarkeit .nein .nein .nein = .nein := by decide

/-- **Satz (die Voreinstellung ist offen):** Strafbarkeit und Neues-Recht-Wertung unentschieden, Strafe auf der Drohung der Tatzeit: `offen` bei der Strafbarkeit. -/
theorem voreinstellung_offen :
    pruefeArt7 (strafbarkeit .offen .offen .offen) { verhaengt := 1, drohungTatzeit := 1 } = .offen .strafbarkeit := by
  decide

end AustrianLawLean.EMRK.StrafeOhneGesetz
