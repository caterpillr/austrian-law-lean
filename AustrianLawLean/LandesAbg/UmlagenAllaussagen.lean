import AustrianLawLean.LandesAbg.Umlagen

/-!
# Allaussagen zu Landesumlage und Bezirksumlage (Ergänzung zu `LandesAbg/Umlagen.lean`)

Fassung: wie `LandesAbg/Umlagen.lean` (RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026; Zitate, Dokumentnummern
`LOO40017421`, `LOO40008433`, `LOO40022456`, `LKT40020081`, `NOR40258535` und Fassungsvermerke im Kopf dieses Moduls). Dieses Modul
fügt **nur Sätze** hinzu und ändert keine Definition. `Umlagen` prüft Einzelwerte (`decide`): zwei Jahre (2026, 2027), einen
Ertragsanteil-Betrag, zwei Gemeinden. Hier stehen Aussagen **für alle Jahre, alle Beträge und beliebig viele Gemeinden**.

Am 13. Dezember 2026 gegen das RIS nachgelesen (Abfrage `ris.py "Oö. Bezirksumlagegesetz 1960" § 3 --land Oberösterreich` und
`"Oö. Landesumlagegesetz 2008" § 2`, beide unverändert gegenüber dem Stand im Kopf von `Umlagen`):
* **§ 3 Abs 2 Oö. Bezirksumlagegesetz 1960 (`LOO40022456`):** „Der Hebesatz für die Bezirksumlage ist mit höchstens 25 v.H. der Berechnungsgrundlage am Beginn des Verwaltungsjahres festzusetzen.“
* **§ 3 Abs 4 desselben Gesetzes:** „Wenn der unbedingt notwendige Bedarf durch die gemäß Abs. 2 festgelegte Bezirksumlage nicht mehr gedeckt werden kann, so ist die Landesregierung ermächtigt, durch Verordnung einen dem unbedingt notwendigen Bedarf entsprechenden höheren Hebesatz festzusetzen.“
* **§ 2 Oö. Landesumlagegesetz 2008 (`LOO40008433`), Satz 1:** „Der auf die einzelnen Gemeinden entfallende Anteil an der Landesumlage richtet sich nach deren Finanzkraft im jeweiligen Vorjahr.“

## Was bewiesen ist (Aussagen mit `∀`)

* **Kein gelesener Satz liegt in irgendeinem Jahr über dem Höchstsatz des § 7 FAG 2024** (`satz_hoechstens`, `satz_im_rahmen_jedes_jahr`), nicht nur
  2026 und 2027. § 7 FAG 2024 gilt nur vom 1. 1. 2024 bis zum 31. 12. 2028 (`NOR40258535`): außerhalb davon ist die Antwort `none`
  (`rahmen_ausserhalb_fag`); „jedes Jahr“ heißt: in keinem Jahr „über dem Höchstsatz“; „im Rahmen“ ist ein gelesener Satz in den Jahren 2024 bis 2028 (`satz_im_rahmen_2024_2028`). Die Sätze prüfen
  die Tabelle des Modells (Konstanten, auch die Kärntner Staffel) gegen 7,66 %; für die Gesetzeslage sagen sie nur so viel, wie die Tabelle stimmt. Was `Umlagen` im Docstring von `ohne_festbetrag_im_rahmen` (»für alle Beträge folgt das aus Satz höchstens 7,66 %«, `satz_im_fag_rahmen`) nur nennt, ist hier bewiesen:
  ohne Festbetrag liegt die Umlage für jedes Land außer Oberösterreich, für das ein Satz gelesen ist, für jedes Jahr und jeden Ertragsanteil im Rahmen
  (`umlage_ohne_festbetrag_im_rahmen`; „im Rahmen“ nur 2024 bis 2028, sonst `none`). Wo kein Satz gelesen ist, gibt es für keinen Betrag eine Umlage im Modell
  (`ohne_satz_keine_umlage`), nie „im Rahmen“.
* **Die Umlage ist in den Ertragsanteilen nicht fallend** (`landesumlage_mono`); ob ein Satz gelesen ist, hängt nicht vom Betrag ab
  (`landesumlage_gelesen_unabhaengig`).
* **Kärnten:** der Satz nach Abschlag fällt mit dem Abschlag (`ktnSatz_anti`) und liegt nie über 7,0 % (`ktnSatz_hoechstens`); die
  Sätze fallen ab 2025 von Jahr zu Jahr nie (strenges Steigen zeigt nur das Beispiel zu `ktnSatz`) und bleiben 2025 bis 2028 unter 7,0 %, ab 2029 gilt 7,0 % (`kaernten_satz_nicht_fallend`,
  `kaernten_staffel_unter_gesetz`, `kaernten_ab_2029`).
* **Oberösterreich, Festbetrag:** ab 2044 gibt es keinen Festbetrag, die Umlage ist dann höchstens 7,66 % (`ooe_ab_2044_ohne_festbetrag`; ein
  Höchstsatz für diese Jahre ist nicht gelesen). 2024 bis 2028 hat die Rechnung ohne Rundung die Schwelle 3 Mio. Euro geteilt durch 0,73 Prozentpunkte
  (410 958 904,11 Euro; in Cent 73 mal Betrag mindestens 3 · 10¹²): ab ihr ist der Rahmen eingehalten (`ooe_ab_schwelle_im_rahmen`); mit 73 mal Betrag + 9999 unter 3 · 10¹² (höchstens 41 095 890 273 Cent, 138 Cent unter der Schwelle) ist der Rahmen
  überschritten (`ooe_unter_schwelle_ueber_rahmen`). Dazwischen (`ooe_rundung_nicht_monoton`) hängt das Ergebnis an der
  **Abrundung auf ganze Cent** (Annahme 1 in `Umlagen`, Lesart): Der Rahmen kann bei einem Cent mehr Ertragsanteilen wieder
  überschritten sein.
* **Bezirksumlage:** nicht fallend in Grundlage und Hebesatz (`bezirksumlage_mono_grundlage`, `bezirksumlage_mono_hebesatz`); ohne Verordnung
  steht ein Hebesatz genau bis 25 v. H. im Rahmen (`hebesatz_ohne_verordnung_gdw`) und dann ist die Umlage höchstens ein Viertel der
  Berechnungsgrundlage (`bezirksumlage_ohne_verordnung_hoechstens_viertel`).
* **Aufteilung nach Finanzkraft** (Lesart: Die Gesetze von Oberösterreich und Kärnten sagen nur „richtet sich nach“ (Oö. § 2, K-LUG § 2 Abs 1), das Burgenländische § 3 Abs 1 und das Salzburger § 36 Abs 2 ALHG 2018 „im Verhältnis ihrer Finanzkraft“ (aufgeteilt); die Abrundung je Gemeinde und der Bruchteil der Summe aller Finanzkräfte sind die Annahme des Modells, so rechnet `anteil`): jeder Anteil
  ist in der Finanzkraft nicht fallend (`anteil_mono`), eine einzelne Gemeinde bekommt alles (`anteil_einzige_gemeinde`), und für **beliebig
  viele** Gemeinden verteilt die Rechnung nie mehr als den Gesamtbetrag (`anteile_summe_hoechstens`) und lässt höchstens
  (Zahl der Gemeinden − 1) Cent übrig (`anteile_rest_hoechstens`).

## Rechtsprechung

Keine eigene. Die Rechtsprechung zur Landesumlage (VfGH A31/04, A6/83) steht im Kopf von `Umlagen`; sie sagt nichts zu den Rundungen
und zur Summe der Anteile. Die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

Ergänzend gefunden (`ris.py judikatur --suchworte "Landesumlage" --gericht Vfgh`, 13. 12. 2026: drei Rechtssätze, A31/04, A5/01, A6/83; beim VwGH keiner; „Bezirksumlage“ beim VfGH: kein Treffer): **VfGH 6. 12. 2001, A5/01** (ECLI:AT:VFGH:2001:A5.2001), Rechtssatz zu F-VG 1948 § 3 Abs 2 iVm § 21 Abs 1 FAG 1967 (Rechtslage 1997 bis 2001, nicht zum FAG 2024): eine Umlageberechtigung der Länder, »die sich nicht mehr an einem durch sonstige Einnahmen nicht gedeckten Bedarf orientiert«; ihre Grenzen ergeben sich aus § 2 und § 4 F-VG 1948, und die Rechtslage lasse die Erhebung der Landesumlage »unabhängig davon zu, ob nun der finanzielle Bedarf der beklagten Partei durch sonstige Einnahmen gedeckt ist oder nicht«. Das stimmt zum Modell der Landesumlage (Satz mal Ertragsanteile, keine Bedarfsprüfung). Es gilt nicht für die Bezirksumlage:
Dort sind die Gemeinden nach § 1 Abs 1 Oö. Bezirksumlagegesetz 1960 „zur Bestreitung des durch sonstige Einzahlungen nicht gedeckten Finanzbedarfes“ zur Umlage verpflichtet, und § 3 Abs 4 nennt den „unbedingt notwendigen Bedarf“; § 1 Abs 1 prüft das Modell nicht, den Bedarf nach Abs 4 nimmt es als Eingabe. Zur Höhe des Höchstsatzes sagt A5/01 nichts.

## Befunde

* **Der Festbetrag der Oberösterreichischen Landesumlage macht den Rahmen von der Rundung abhängig** (`ooe_rundung_nicht_monoton`): bei
  Ertragsanteilen von 410 958 902,88 Euro liegt die Umlage im Rahmen von 7,66 %, bei einem Cent mehr nicht. Annahme: Lesart der
  Obergrenze für die Landesumlage insgesamt einschließlich Festbetrag und Abrundung je Betrag (Annahme 1 und Befund zu Oberösterreich in
  `Umlagen`); der Wortlaut des § 7 FAG 2024 und des § 1 Abs 2 Oö. Landesumlagegesetz 2008 regelt die Rundung nicht. Ohne Rundung
  (reine Rechnung) wäre der Rahmen genau ab 73 · Betrag ≥ 3 · 10¹² (Cent) eingehalten.
* **Kein Land außer Oberösterreich kann den Rahmen mit dem gelesenen Satz verfehlen**, in keinem Jahr und bei keinem Betrag
  (`umlage_ohne_festbetrag_im_rahmen`; „im Rahmen“ sagt das Modell nur für 2024 bis 2028, sonst `none`). Das gilt für die **gelesenen**
  Sätze.
* **Das Modell verteilt nie zu viel, aber evtl. etwas weniger** (`anteile_summe_hoechstens`, `anteile_rest_hoechstens`): Wo `Umlagen`
  in Annahme 5 sagt, die Summe könne unter dem Gesamtbetrag liegen, ist hier die Schranke: höchstens ein Cent je Gemeinde ohne eine.

## Nicht modelliert

Alles, was `Umlagen` unter „Nicht modelliert“ nennt, dazu: wie eine Landesregierung den Hebesatz nach § 3 Abs 4 Bezirksumlagegesetz festsetzt und
ob Rundungsreste verteilt werden (das Gesetz sagt es nicht). Der Zusammenhang von `finanzkraft` (Vorjahr) und `anteil` ist nicht bewiesen:
`anteil` bekommt die Finanzkräfte als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Landesumlage (§ 7 FAG 2024, Landesgesetze), Oö. Bezirksumlage § 3, Aufteilung nach Finanzkraft (Ergänzung zu `LandesAbg/Umlagen.lean`; Rechtsprechung dort, dazu VfGH A5/01 im Kopf) | `satz_im_rahmen_jedes_jahr`, `umlage_ohne_festbetrag_im_rahmen`, `ooe_rundung_nicht_monoton`, `kaernten_satz_nicht_fallend`, `bezirksumlage_ohne_verordnung_hoechstens_viertel`, `anteile_summe_hoechstens`

namespace AustrianLawLean.LandesAbg.Umlagen

open Wohnsitzabgaben (Land)

/-! ## Der Satz im Rahmen des § 7 FAG 2024: jedes Jahr, jeder Betrag -/

/-- Jeder gelesene Satz der Landesumlage (Hundertstel Prozent) ist höchstens der Höchstsatz des § 7 FAG 2024 (7,66 %), für jedes
    Land und jedes Jahr. Die Kärntner Sätze nach Abschlag (§ 1 Abs 3 K-LUG) rechnet `ktnSatz`. -/
theorem satz_hoechstens (l : Land) (j n : Nat) (h : landesumlageSatz l j = .hundertstelProzent n) :
    n ≤ fagHoechstsatz := by
  unfold landesumlageSatz at h
  unfold fagHoechstsatz
  cases l <;> simp at h <;> (try split at h) <;> (try split at h) <;> (try split at h) <;> (try split at h) <;> (try split at h) <;>
    all_goals first | (cases h; done) | (cases h <;> (try unfold ktnSatz) <;> omega)

/-- Für jedes Land und jedes Jahr ist der Satz nie „über dem Höchstsatz“: `satzImRahmen` ist `some true` oder `none`, nie `some false`.
    `Umlagen.satz_im_fag_rahmen` zeigt das nur für 2026 und 2027. -/
theorem satz_im_rahmen_jedes_jahr (l : Land) (j : Nat) : satzImRahmen l j ≠ some false := by
  unfold satzImRahmen
  split
  · cases h : landesumlageSatz l j with
    | hundertstelProzent n =>
      have := satz_hoechstens l j n h
      simp [this]
    | geltenderWertNichtGelesen => simp
    | nichtGefunden => simp
  · simp

/-- In den Jahren 2024 bis 2028 liegt jeder gelesene Satz im Rahmen (nicht nur „nicht darüber“). -/
theorem satz_im_rahmen_2024_2028 (l : Land) (j n : Nat) (h1 : 2024 ≤ j) (h2 : j ≤ 2028)
    (h : landesumlageSatz l j = .hundertstelProzent n) : satzImRahmen l j = some true := by
  have hg : fagGilt j = true := by simp [fagGilt]; omega
  have := satz_hoechstens l j n h
  simp [satzImRahmen, hg, h, this]

/-- Vor 2024 und ab 2029 gibt das Modell für kein Land eine Antwort auf die Frage nach dem Rahmen (§ 33 Abs 1 Z 1 FAG 2024). -/
theorem rahmen_ausserhalb_fag (l : Land) (j ea : Nat) (h : j < 2024 ∨ 2028 < j) :
    satzImRahmen l j = none ∧ imFagRahmen l j ea = none := by
  have hg : fagGilt j = false := by simp [fagGilt]; omega
  simp [satzImRahmen, imFagRahmen, hg]

/-- Wo im Modell kein Satz gelesen oder gefunden ist, gibt es für keinen Betrag eine Umlage und keine Antwort auf die Frage nach dem
    Rahmen (`none`, nicht „im Rahmen“). -/
theorem ohne_satz_keine_umlage (l : Land) (j ea : Nat) (h : ∀ n, landesumlageSatz l j ≠ .hundertstelProzent n) :
    landesumlage l j ea = none ∧ imFagRahmen l j ea = none := by
  have h1 : landesumlage l j ea = none := by
    unfold landesumlage
    cases hs : landesumlageSatz l j with
    | hundertstelProzent n => exact absurd hs (h n)
    | geltenderWertNichtGelesen => rfl
    | nichtGefunden => rfl
  refine ⟨h1, ?_⟩
  simp [imFagRahmen, h1]

/-- Außer in Oberösterreich (Festbetrag) ist die Umlage Ertragsanteile mal Satz, abgerundet. -/
theorem landesumlage_ohne_festbetrag (l : Land) (j ea n : Nat) (hl : l ≠ .oberoesterreich)
    (h : landesumlageSatz l j = .hundertstelProzent n) : landesumlage l j ea = some (ea * n / 10000) := by
  unfold landesumlage
  rw [h]
  cases l <;> simp_all

/-- Ohne Festbetrag liegt die Landesumlage für **jedes** Land außer Oberösterreich, jedes Jahr und jeden Ertragsanteil im Rahmen des § 7
    FAG 2024: `imFagRahmen` ist nie `some false`. (Wo kein Satz gelesen ist, ist es `none`.) -/
theorem umlage_ohne_festbetrag_im_rahmen (l : Land) (j ea : Nat) (hl : l ≠ .oberoesterreich) :
    imFagRahmen l j ea ≠ some false := by
  unfold imFagRahmen
  split
  · cases hs : landesumlageSatz l j with
    | hundertstelProzent n =>
      have hn := satz_hoechstens l j n hs
      rw [landesumlage_ohne_festbetrag l j ea n hl hs]
      simp only [fagHoechstsatz] at hn ⊢
      have h1 : ea * n / 10000 * 10000 ≤ ea * n := Nat.div_mul_le_self _ _
      have h2 : ea * n ≤ ea * 766 := Nat.mul_le_mul_left _ hn
      intro hc
      have hc := of_decide_eq_false (Option.some.inj hc)
      omega
    | geltenderWertNichtGelesen => simp [landesumlage, hs]
    | nichtGefunden => simp [landesumlage, hs]
  · simp

/-- Die Landesumlage ist in den Ertragsanteilen nicht fallend: für dasselbe Land und Jahr ist sie bei mehr Ertragsanteilen nie kleiner. -/
theorem landesumlage_mono (l : Land) (j ea ea' a b : Nat) (h : ea ≤ ea') (ha : landesumlage l j ea = some a)
    (hb : landesumlage l j ea' = some b) : a ≤ b := by
  unfold landesumlage at ha hb
  cases hs : landesumlageSatz l j with
  | hundertstelProzent n =>
    rw [hs] at ha hb
    simp only [Option.some.injEq] at ha hb
    subst ha hb
    have : ea * n / 10000 ≤ ea' * n / 10000 := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
    omega
  | geltenderWertNichtGelesen => rw [hs] at ha; simp at ha
  | nichtGefunden => rw [hs] at ha; simp at ha

/-- Ob im Modell für ein Land und Jahr eine Umlage berechnet wird, hängt nicht vom Betrag der Ertragsanteile ab. -/
theorem landesumlage_gelesen_unabhaengig (l : Land) (j ea ea' : Nat) :
    (landesumlage l j ea).isSome = (landesumlage l j ea').isSome := by
  unfold landesumlage
  cases landesumlageSatz l j <;> simp

/-! ## Kärnten: die auslaufende Verminderung -/

/-- Je größer die Verminderung (in vH), desto kleiner der Kärntner Satz. -/
theorem ktnSatz_anti (v v' : Nat) (h : v ≤ v') : ktnSatz v' ≤ ktnSatz v := by
  unfold ktnSatz
  omega

/-- Der Kärntner Satz nach Verminderung liegt nie über den 7,0 vH des § 1 Abs 2 K-LUG. -/
theorem ktnSatz_hoechstens (v : Nat) : ktnSatz v ≤ 700 := by
  unfold ktnSatz
  omega

/-- Kärnten: Ab 2025 fällt der Satz mit späterem Jahr nie (die Verminderung läuft aus); gilt für je zwei Jahre ab 2025, in denen ein Satz gelesen ist. -/
theorem kaernten_satz_nicht_fallend (j j' a b : Nat) (_h2025 : 2025 ≤ j) (h : j ≤ j')
    (ha : landesumlageSatz .kaernten j = .hundertstelProzent a)
    (hb : landesumlageSatz .kaernten j' = .hundertstelProzent b) : a ≤ b := by
  unfold landesumlageSatz at ha hb
  simp only [ktnSatz] at ha hb
  repeat' split at ha
  all_goals repeat' split at hb
  all_goals first | (cases ha; done) | (cases hb; done) | (injection ha with ha; injection hb with hb; omega)

/-- Kärnten: In den Jahren 2025 bis 2028 liegt der Satz unter den 7,0 vH des Gesetzes (die Verminderung wirkt). -/
theorem kaernten_staffel_unter_gesetz (j : Nat) (h1 : 2025 ≤ j) (h2 : j ≤ 2028) :
    ∃ n, landesumlageSatz .kaernten j = .hundertstelProzent n ∧ n < 700 := by
  simp only [landesumlageSatz, ktnSatz]
  repeat' split
  all_goals first | (exact ⟨_, rfl, by omega⟩) | omega

/-- Kärnten: ab 2029 ist der Satz in jedem Jahr 7,0 vH (Hundertstel Prozent: 700). -/
theorem kaernten_ab_2029 (j : Nat) (h : 2029 ≤ j) : landesumlageSatz .kaernten j = .hundertstelProzent 700 := by
  simp only [landesumlageSatz]
  repeat' split
  all_goals first | rfl | omega

/-! ## Oberösterreich: der Festbetrag und der Rahmen -/

/-- Ab 2044 gibt es in Oberösterreich keinen Festbetrag mehr; die Umlage ist dann für jeden Betrag der Ertragsanteile höchstens 7,66 % davon
    (6,93 %). Ob dann noch ein bundesgesetzlicher Höchstsatz gilt, sagt das Modell nicht (`imFagRahmen` ist `none`). -/
theorem ooe_ab_2044_ohne_festbetrag (j ea : Nat) (h : 2044 ≤ j) :
    ∃ b, landesumlage .oberoesterreich j ea = some b ∧ b * 10000 ≤ ea * fagHoechstsatz ∧ imFagRahmen .oberoesterreich j ea = none := by
  have hf : ooeFestbetrag j = 0 := by simp [ooeFestbetrag]; omega
  have hs : landesumlageSatz .oberoesterreich j = .hundertstelProzent 693 := by
    simp [landesumlageSatz]; omega
  refine ⟨ea * 693 / 10000, ?_, ?_, (rahmen_ausserhalb_fag _ _ _ (Or.inr (by omega))).2⟩
  · simp [landesumlage, hs, hf]
  · have h1 : ea * 693 / 10000 * 10000 ≤ ea * 693 := Nat.div_mul_le_self _ _
    exact Nat.le_trans h1 (Nat.mul_le_mul_left _ (by decide))

/-- Oberösterreich, 2024 bis 2028: Von Ertragsanteilen an, bei denen 73 mal Betrag (in Cent) mindestens 3 · 10¹² ist (ab 410 958 904,11 Euro),
    liegt die Umlage mit Festbetrag im Rahmen des § 7 FAG 2024 (Lesart: Höchstsatz auch für den Festbetrag, siehe `Umlagen`). -/
theorem ooe_ab_schwelle_im_rahmen (j ea : Nat) (hj0 : 2024 ≤ j) (hj : j ≤ 2028) (h : 3000000000000 ≤ 73 * ea) :
    imFagRahmen .oberoesterreich j ea = some true := by
  have hf : ooeFestbetrag j = 300000000 := by simp [ooeFestbetrag]; omega
  have hg : fagGilt j = true := by simp [fagGilt]; omega
  have h17 : 2017 ≤ j := by omega
  simp only [imFagRahmen, landesumlage, landesumlageSatz, hf, hg, h17, ite_true, Option.map_some]
  have h1 : ea * 693 / 10000 * 10000 ≤ ea * 693 := Nat.div_mul_le_self _ _
  refine congrArg some (decide_eq_true ?_)
  unfold fagHoechstsatz
  generalize ea * 693 / 10000 = q at *
  rw [Nat.add_mul]
  have h2 : 300000000 * 10000 ≤ ea * 73 := by rw [Nat.mul_comm ea]; exact h
  have h3 : ea * 766 = ea * 693 + ea * 73 := by rw [← Nat.mul_add]
  rw [h3]
  exact Nat.add_le_add h1 h2

/-- Oberösterreich, 2024 bis 2028: Solange 73 mal Betrag (in Cent) um mehr als 9 999 unter 3 · 10¹² liegt (bis 410 958 902,73 Euro), überschreitet die
    Umlage mit Festbetrag den Rahmen des § 7 FAG 2024 (gleiche Lesart). -/
theorem ooe_unter_schwelle_ueber_rahmen (j ea : Nat) (hj0 : 2024 ≤ j) (hj : j ≤ 2028) (h : 73 * ea + 9999 < 3000000000000) :
    imFagRahmen .oberoesterreich j ea = some false := by
  have hf : ooeFestbetrag j = 300000000 := by simp [ooeFestbetrag]; omega
  have hg : fagGilt j = true := by simp [fagGilt]; omega
  have h17 : 2017 ≤ j := by omega
  simp only [imFagRahmen, landesumlage, landesumlageSatz, hf, hg, h17, ite_true, Option.map_some]
  have h1 := Nat.div_add_mod (ea * 693) 10000
  have h2 := Nat.mod_lt (ea * 693) (show 10000 > 0 by omega)
  refine congrArg some (decide_eq_false ?_)
  unfold fagHoechstsatz
  generalize ea * 693 / 10000 = q at *
  rw [Nat.add_mul]
  omega

/-- Dazwischen hängt der Rahmen an der Rundung: bei Ertragsanteilen von 41 095 890 288 Cent liegt die Umlage 2026 im Rahmen, bei einem Cent
    mehr nicht mehr und erst zwölf Cent darüber, bei 41 095 890 301 Cent, wieder (dazwischen, von …289 bis …300 Cent, nicht). Das ist ein Zahlenbeispiel zur Abrundung (Annahme 1 in `Umlagen`), nicht zum Gesetz. -/
theorem ooe_rundung_nicht_monoton :
    imFagRahmen .oberoesterreich 2026 41095890288 = some true ∧
    imFagRahmen .oberoesterreich 2026 41095890289 = some false ∧
    imFagRahmen .oberoesterreich 2026 41095890301 = some true := by
  decide

/-! ## Bezirksumlage (Oberösterreich) -/

/-- Die Bezirksumlage ist in der Berechnungsgrundlage nicht fallend (wegen der Abrundung nicht streng). -/
theorem bezirksumlage_mono_grundlage (g g' h : Nat) (hg : g ≤ g') : bezirksumlage g h ≤ bezirksumlage g' h := by
  unfold bezirksumlage
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ hg)

/-- Die Bezirksumlage ist im Hebesatz nicht fallend (wegen der Abrundung nicht streng). -/
theorem bezirksumlage_mono_hebesatz (g h h' : Nat) (hh : h ≤ h') : bezirksumlage g h ≤ bezirksumlage g h' := by
  unfold bezirksumlage
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ hh)

/-- Ohne Verordnung steht „vom Gesetz gedeckt“ genau dann fest, wenn der Hebesatz höchstens 25 v. H. (2500 Hundertstel Prozent) beträgt. -/
theorem hebesatz_ohne_verordnung_gdw (h : Nat) (b e : Grundlagen.Wertung.Wertung) :
    hebesatzImRahmen h none b e = .ja ↔ h ≤ 2500 := by
  rw [hebesatz_ja_gdw]; simp

/-- Bei einem Hebesatz ohne Verordnung ist die Bezirksumlage höchstens ein Viertel der Berechnungsgrundlage. -/
theorem bezirksumlage_ohne_verordnung_hoechstens_viertel (g h : Nat) (b e : Grundlagen.Wertung.Wertung)
    (hz : hebesatzImRahmen h none b e = .ja) : bezirksumlage g h * 4 ≤ g := by
  have h25 := (hebesatz_ohne_verordnung_gdw h b e).1 hz
  unfold bezirksumlage
  have h1 : g * h / 10000 * 10000 ≤ g * h := Nat.div_mul_le_self _ _
  have h2 : g * h ≤ g * 2500 := Nat.mul_le_mul_left _ h25
  omega

/-! ## Aufteilung nach Finanzkraft -/

/-- Der Anteil einer Gemeinde ist in ihrer Finanzkraft nicht fallend (bei gleichem Gesamtbetrag und gleicher Summe; wegen der Abrundung nicht streng, bei Summe null immer null). -/
theorem anteil_mono (g fk fk' s : Nat) (h : fk ≤ fk') : anteil g fk s ≤ anteil g fk' s := by
  unfold anteil
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Eine einzelne Gemeinde mit Finanzkraft über null bekommt die ganze Umlage (Lesart der Aufteilung, siehe Kopf). -/
theorem anteil_einzige_gemeinde (g fk : Nat) (h : 0 < fk) : anteil g fk fk = g := by
  unfold anteil
  have : fk ≠ 0 := by omega
  simp [this, Nat.mul_div_cancel _ h]

/-- Hilfssatz: Die abgerundeten Teile ergeben, mit der Summe malgenommen, höchstens das Ganze. -/
theorem summe_div_mul (g s : Nat) (xs : List Nat) :
    (xs.map (fun x => g * x / s)).sum * s ≤ g * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 : g * x / s * s ≤ g * x := Nat.div_mul_le_self _ _
    rw [Nat.add_mul, Nat.mul_add]
    omega

/-- Hilfssatz: Jede Abrundung verliert weniger als `s`. -/
theorem summe_div_rest (g s : Nat) (hs : 0 < s) (xs : List Nat) :
    g * xs.sum + xs.length ≤ (xs.map (fun x => g * x / s)).sum * s + xs.length * s := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have h1 := Nat.div_add_mod (g * x) s
    have h2 := Nat.mod_lt (g * x) hs
    rw [Nat.add_mul, Nat.mul_add, Nat.add_mul]
    have h3 : s * (g * x / s) = g * x / s * s := Nat.mul_comm _ _
    omega

/-- Für beliebig viele Gemeinden mit den Finanzkräften `fks` (Summe über null): Die Anteile nach `anteil` ergeben zusammen nie mehr als den
    Gesamtbetrag (Lesart: Aufteilung im Verhältnis der Finanzkraft, abgerundet; Verallgemeinerung von `anteil_summe_zwei`). -/
theorem anteile_summe_hoechstens (g : Nat) (fks : List Nat) (h : 0 < fks.sum) :
    (fks.map (fun fk => anteil g fk fks.sum)).sum ≤ g := by
  have hs : fks.sum ≠ 0 := by omega
  have e : fks.map (fun fk => anteil g fk fks.sum) = fks.map (fun fk => g * fk / fks.sum) := by
    apply List.map_congr_left
    intro fk _
    simp [anteil, hs]
  rw [e]
  have h1 := summe_div_mul g fks.sum fks
  exact Nat.le_of_mul_le_mul_right h1 h

/-- Bei `n` Gemeinden gehen durch die Abrundung höchstens `n - 1` Cent verloren: Gesamtbetrag plus eins ist höchstens die Summe der Anteile
    plus die Zahl der Gemeinden. -/
theorem anteile_rest_hoechstens (g : Nat) (fks : List Nat) (h : 0 < fks.sum) :
    g + 1 ≤ (fks.map (fun fk => anteil g fk fks.sum)).sum + fks.length := by
  have hs : fks.sum ≠ 0 := by omega
  have e : fks.map (fun fk => anteil g fk fks.sum) = fks.map (fun fk => g * fk / fks.sum) := by
    apply List.map_congr_left
    intro fk _
    simp [anteil, hs]
  rw [e]
  have h1 := summe_div_rest g fks.sum h fks
  have hn : 0 < fks.length := by
    cases fks with
    | nil => simp at h
    | cons x xs => simp
  show g < _
  apply Nat.lt_of_not_le
  intro h3
  have h4 := Nat.mul_le_mul_right fks.sum h3
  rw [Nat.add_mul] at h4
  have h5 : fks.length ≤ fks.length * fks.sum := Nat.le_mul_of_pos_right _ h
  omega

/-- Beispiel: Umlage 1 000,01 Euro auf drei Gemeinden mit Finanzkraft 1, 1 und 1: jede bekommt 333,33 Euro (33 333 Cent); zwei Cent bleiben übrig (die Schranke `anteile_rest_hoechstens`
    ist erreicht), das Modell verteilt sie nicht. -/
theorem anteile_rest_beispiel :
    (([1, 1, 1] : List Nat).map (fun fk => anteil 100001 fk 3)).sum = 99999 ∧ 100001 - 99999 = 3 - 1 := by
  decide


/-! ## Beispiele zu den allgemeinen Sätzen (konkrete Jahre und Beträge, erfundene Zahlen) -/

/-- Zu `satz_im_rahmen_2024_2028`, `rahmen_ausserhalb_fag` und `kaernten_ab_2029`: Kärnten und Tirol liegen 2028 im Rahmen, 2029 sagt das Modell
    nichts, obwohl der Satz gelesen ist; Wien hat nie einen. -/
example : satzImRahmen .kaernten 2028 = some true ∧ satzImRahmen .tirol 2028 = some true ∧ satzImRahmen .kaernten 2029 = none ∧
    landesumlageSatz .tirol 2029 = .hundertstelProzent 746 ∧ satzImRahmen .wien 2026 = none := by decide

/-- Zu `umlage_ohne_festbetrag_im_rahmen`: Salzburg schöpft den Höchstsatz aus; bei 1 234 567,89 Euro Ertragsanteilen im Jahr 2028 liegt die
    Umlage trotzdem im Rahmen (Gleichheit zählt: „nicht übersteigen“), ebenso Tirol und Kärnten. -/
example : imFagRahmen .salzburg 2028 123456789 = some true ∧ imFagRahmen .tirol 2028 123456789 = some true ∧
    imFagRahmen .kaernten 2028 123456789 = some true := by decide

/-- Zu `landesumlage_ohne_festbetrag` und `landesumlage_gelesen_unabhaengig`: Steiermark 2030, 1 234 567,89 Euro Ertragsanteile, 7,66 %: abgerundet
    94 567,90 Euro (9 456 790 Cent, genau 9 456 790,0374 Cent); für Wien (Landesumlage nicht gefunden) rechnet das Modell bei keinem Betrag eine Umlage, für die Steiermark bei jedem. -/
example : landesumlage .steiermark 2030 123456789 = some (123456789 * 766 / 10000) ∧ 123456789 * 766 / 10000 = 9456790 ∧
    landesumlage .wien 2026 0 = none ∧ landesumlage .wien 2026 123456789 = none ∧ (landesumlage .steiermark 2030 0).isSome = true := by decide

/-- Zu `landesumlage_mono`: Tirol, Ertragsanteile 10 Mio. Euro gegen 20 Mio. Euro (erfundene Zahlen): 746 000 gegen 1 492 000 Euro. -/
example : landesumlage .tirol 2026 1000000000 = some 74600000 ∧ landesumlage .tirol 2026 2000000000 = some 149200000 := by decide

/-- Zu `ohne_satz_keine_umlage`: Vorarlberg 2027 hat im Modell für jeden Betrag keine Umlage und keine Antwort auf die Frage nach dem Rahmen
    (`none`, nicht „im Rahmen“). -/
example : landesumlage .vorarlberg 2027 1000000000 = none ∧ imFagRahmen .vorarlberg 2027 1000000000 = none := by decide

/-- Zu `ktnSatz_anti` und `kaernten_satz_nicht_fallend`: 4,2, 4,9, 5,6, 6,3 und 7,0 vH steigen von 2025 bis 2029. -/
example : ktnSatz 40 < ktnSatz 30 ∧ ktnSatz 30 < ktnSatz 20 ∧ ktnSatz 20 < ktnSatz 10 ∧ ktnSatz 10 < 700 := by decide

/-- Zu `ktnSatz_hoechstens`: Ohne Verminderung ist der Satz genau die 7,0 vH (700 Hundertstel Prozent), die Schranke wird erreicht; die Jahre 2025 bis 2029 zeigen die Staffel
    bis dorthin. -/
example : ktnSatz 0 = 700 ∧ landesumlageSatz .kaernten 2028 = .hundertstelProzent 630 ∧ landesumlageSatz .kaernten 2029 = .hundertstelProzent 700 := by decide

/-- Zu `satz_hoechstens`: Burgenland hat 7,6 % für die Jahre 2024 bis 2028 (§ 2 Landesumlagegesetz Burgenland): beide Grenzjahre gehören dazu, 2023 und 2029 nicht
    (dort ist im Modell kein Satz gelesen, `none` beim Rahmen). -/
example : landesumlageSatz .burgenland 2024 = .hundertstelProzent 760 ∧ landesumlageSatz .burgenland 2028 = .hundertstelProzent 760 ∧
    landesumlageSatz .burgenland 2023 = .geltenderWertNichtGelesen ∧ landesumlageSatz .burgenland 2029 = .geltenderWertNichtGelesen ∧
    satzImRahmen .burgenland 2029 = none := by decide

/-- Zu `ooe_ab_2044_ohne_festbetrag`: 2044 ist die Umlage bei null Ertragsanteilen null, 2043 sind es noch die 3 Mio. Euro Festbetrag. -/
example : landesumlage .oberoesterreich 2044 0 = some 0 ∧ landesumlage .oberoesterreich 2043 0 = some 300000000 := by decide

/-- Zu `ooe_ab_schwelle_im_rahmen` und `ooe_unter_schwelle_ueber_rahmen`: 41 095 890 411 Cent (410 958 904,11 Euro) ist die kleinste Zahl mit
    73 mal Betrag ≥ 3 · 10¹²; dort ist der Rahmen eingehalten, bei 41 095 890 273 Cent nicht. -/
example : 3000000000000 ≤ 73 * 41095890411 ∧ 73 * 41095890410 < 3000000000000 ∧
    imFagRahmen .oberoesterreich 2026 41095890411 = some true ∧ imFagRahmen .oberoesterreich 2026 41095890273 = some false := by decide

/-- Zu `bezirksumlage_mono_grundlage`, `bezirksumlage_mono_hebesatz` und `bezirksumlage_ohne_verordnung_hoechstens_viertel`: Grundlage 40 Mio.
    Euro: 25 v. H. sind 10 Mio. Euro, genau ein Viertel; 25,01 v. H. sind mehr als ein Viertel. -/
example : bezirksumlage 4000000000 2500 = 1000000000 ∧ bezirksumlage 4000000000 2501 > 1000000000 ∧
    hebesatzImRahmen 2500 none .offen .offen = .ja ∧ hebesatzImRahmen 2501 none .offen .offen = .nein := by decide

/-- Zu `anteil_mono` und `anteil_einzige_gemeinde`: Umlage 100 000 Euro, Finanzkraft 3, 7 und 10 von 20: 15 000, 35 000 und 50 000 Euro (zusammen
    ganz verteilt); eine einzelne Gemeinde bekommt alles. -/
example : (([3, 7, 10] : List Nat).map (fun fk => anteil 10000000 fk 20)) = [1500000, 3500000, 5000000] ∧ anteil 10000000 5 5 = 10000000 := by decide

/-- Zu `anteile_summe_hoechstens`: bei Finanzkräften 1, 2 und 4 und einer Umlage von 10 Cent bleiben 10 − (1 + 2 + 5) = 2 Cent unverteilt: 1 + 2 + 5 = 8 ≤ 10 und
    10 + 1 ≤ 8 + 3. -/
example : (([1, 2, 4] : List Nat).map (fun fk => anteil 10 fk 7)).sum = 8 ∧ 10 + 1 ≤ 8 + 3 := by decide

end AustrianLawLean.LandesAbg.Umlagen
