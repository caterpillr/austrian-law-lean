import AustrianLawLean.TabStG.Steuer

/-!
# Tabakmonopolgesetz: Handelsspanne der Tabaktrafikanten für Zigaretten (§ 38 TabMG 1996)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Tabakmonopolgesetz 1996 (TabMG 1996, BGBl. Nr. 830/1995) § 38
(`NOR40273446`); Umsatzsteuergesetz 1994 (UStG 1994) § 10 Abs 1 (`NOR40278068`); Tabaksteuergesetz 2022 (siehe
`AustrianLawLean.TabStG.Steuer`) § 4 (`NOR40273490`, `NOR40273492`) und § 5 (`NOR40273472`). Das Modul berechnet, wie sich ein Kleinverkaufspreis auf Tabaksteuer,
Umsatzsteuer und Handelsspanne verteilt; es ist die Grundlage des Falls `AustrianLawLean.Faelle.Genussmittelkauf`.

## Zitate

* **§ 38 Abs 1 und 2 TabMG 1996:** „Den Tabaktrafikanten steht eine Handelsspanne zu, deren Höhe sich nach Abs. 2 bis 5 bestimmt. (2)
  Berechnungsbasis der Nettohandelsspannen (ohne Umsatzsteuer) ist der Kleinverkaufspreis der gelieferten Tabakerzeugnisse abzüglich
  der Tabaksteuer und der Umsatzsteuer (Nettopreis). Die Berechnung der Handelsspannen hat je Liefereinheit zu erfolgen.“
* **§ 38 Abs 3 und 4 TabMG 1996:** „Die Handelsspanne für Inhaber von Tabakfachgeschäften beträgt für 1. Zigaretten 53%, 2. Zigarren
  45%, 3. Feinschnitt 55%, 4. Pfeifentabak 50%, 4a. Tabak zum Erhitzen 30 %, 4b. Nikotinbeutel 32%, 5. andere Tabakerzeugnisse 37% des
  Nettopreises. (4) Die Handelsspanne für Inhaber von Tabakverkaufsstellen beträgt für 1. Zigaretten 28,75%, 2. Zigarren 27%, 3.
  Feinschnitt 33%, 4. Pfeifentabak 30%, 4a. Tabak zum Erhitzen 16 %, 4b. Nikotinbeutel 17%, 5. andere Tabakerzeugnisse 22% des
  Nettopreises.“
* **§ 38 Abs 5 erster Satz TabMG 1996:** „Die Handelsspanne bei Zigaretten darf nicht niedriger sein als 95% jener Spanne, die sich bei
  dem gewichteten Durchschnittspreis nach § 4 Abs. 4 des Tabaksteuergesetzes 2022 ergibt.“
* **§ 38 Abs 7 Z 1 TabMG 1996:** „Abweichend von Abs. 5 darf 1. für Zigaretten die Handelsspanne je Stück […] c) ab dem 1. Februar 2026
  nicht niedriger sein als 0,0369 € für Inhaber von Tabakfachgeschäften und 0,020 € für Inhaber von Tabakverkaufsstellen; d) ab dem
  1. Februar 2027 nicht niedriger sein als 0,0382 € für Inhaber von Tabakfachgeschäften und 0,0207 € für Inhaber von
  Tabakverkaufsstellen; e) ab dem 1. Februar 2028 nicht niedriger sein als 0,0395 € für Inhaber von Tabakfachgeschäften und 0,0214 €
  für Inhaber von Tabakverkaufsstellen;“
* **§ 10 Abs 1 UStG 1994:** „Die Steuer beträgt für jeden steuerpflichtigen Umsatz 20% der Bemessungsgrundlage (§§ 4 und 5).“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TabMG §38" --gericht Vwgh --text` (3 Treffer, gesichtet; die weiteren Treffer betreffen die Fassung 1975). VwGH
Ro 2019/04/0231, 20. Juli 2021 (`ECLI:AT:VWGH:2021:RO2019040231.J03`): „wobei die aufgrund des Verkaufs der Tabakwaren zustehende
Handelsspanne in § 38 TabMG 1996 festgelegt ist“; der Rechtssatz betrifft die Gegenleistung für die Nahversorgung, nicht die Höhe. Zur Höhe
der Spanne gibt es keine Rechtsprechung des VwGH zur geltenden Fassung. Die Verfassungsmäßigkeit der Handelsspannen früherer Fassungen hat der
VfGH am 30. September 2002 (G 71/01 ua) behandelt; das Modell nimmt die geltende Fassung als gegeben.

## Befunde

* **Die Handelsspanne hängt vom Nettopreis ab, aber nie unter dem Mindestbetrag je Stück (`spanne_mindestens_abs7`):** Bei Zigaretten
  steht dem Trafikanten mindestens 0,0369 Euro (Tabakfachgeschäft) bzw. 0,020 Euro (Verkaufsstelle) je Stück zu, auch wenn 53 %
  bzw. 28,75 % des Nettopreises weniger wären. Nach Abs 7 gilt dieser Betrag „abweichend von Abs. 5“, das Modell rechnet daher nicht
  mit 95 % der Spanne beim Durchschnittspreis.
* **Bei sehr niedrigem Preis ist der Nettopreis negativ (`netto_negativ_bei_billigpreis`):** Liegt der Kleinverkaufspreis bei höchstens
  0,2181 Euro je Stück (4,36 Euro je 20er-Packung), übersteigen Mindest-Tabaksteuer (181,8214 Euro je 1 000 Stück) und Umsatzsteuer den Preis
  (`steuer_uebersteigt_preis`); die Spanne ist dann der Mindestbetrag. Ob der Gesetzgeber solche Preise mit Spanne bedacht hat, sagt § 38 nicht.
* **Die Mindestspanne steigt am 1. Februar 2027 und 2028 (`mindestspanne_steigt`):** von 0,0369 über 0,0382 auf 0,0395 Euro je Stück
  (Fachgeschäft), von 0,020 über 0,0207 auf 0,0214 Euro (Verkaufsstelle).

* **Von Preis zu Spanne gibt es keinen Rücksprung (`spanne_monoton_kvp`, Lesart: Normallänge bis 80 mm, Durchschnittspreis als Eingabe):** Ein höherer
  Kleinverkaufspreis macht die Handelsspanne je Zigarette nie niedriger, auch nicht dort, wo die Mindeststeuer in die Normalsteuer übergeht. Sie ist nie
  negativ (`spanne_nie_negativ`) und beim Fachgeschäft bei gleichem Preis und gleicher Steuer nie niedriger als bei der Verkaufsstelle (`spanne_fachgeschaeft_ge_verkaufsstelle`).
* **Wo der Mindestbetrag bindet (`mindestspanne_bindet_fach`, `mindestspanne_bindet_verkaufsstelle`, `schwelle_beispiele`):** Im Dezember 2026 (Durchschnittspreis
  0,3126 Euro) bekommt das Fachgeschäft bis zu einem Kleinverkaufspreis von 0,3021 Euro je Stück genau 0,0369 Euro, die Verkaufsstelle bis 0,3020 Euro genau 0,020 Euro;
  eine Packung zu 6,04 Euro liegt noch darunter, eine zu 6,05 Euro darüber. Die Schwelle liegt über der Grenze der Mindeststeuer (0,3010 Euro).
* **Mehr Tabaksteuer, weniger Spanne (`spanne_sinkt_mit_steuer`, `steuererhoehung_senkt_spanne`):** Bei gleichem Preis und gleichem Monat ist die Spanne bei höherer Steuer nie höher (`spanne_sinkt_mit_steuer`); im Beispiel der Packung zu 8,50 Euro ist sie niedriger; die höhere
  Mindestspanne ab Februar 2027 (`mindestspanne_monoton`) schützt nur dort, wo sie bindet. Bei der Packung zu 8,50 Euro fällt die Spanne des Fachgeschäfts
  von Jänner auf Februar 2027 um 0,00106 Euro je Stück (Annahme: gleicher Durchschnittspreis).

**Lesart (Abs 5 und 7):** Die Schwellen nehmen an, dass Abs 7 Z 1 die Untergrenze des Abs 5 Satz 1 ersetzt („Abweichend von Abs. 5“); würde Abs 5 (95 % der
Spanne beim Durchschnittspreis, etwa 0,0377 Euro) daneben gelten, lägen die Schwellen höher. Das Modell rechnet Steuer und Lieferung im selben Monat `k`.

**Annahme:** Nettopreis ist der Kleinverkaufspreis je Stück abzüglich Tabaksteuer je Stück (aus `zigaretteStueckU`, einschließlich
Mindeststeuer) und Umsatzsteuer, die im Kleinverkaufspreis enthalten ist (20 % vom Nettobetrag, also 1/6 des Bruttopreises). Der
Kleinverkaufspreis ist bei den Tabakwaren der Preis einschließlich aller Abgaben (§ 5 Abs 1 TabStG: „Abgaben, denen die Tabakwaren […]
unterliegen, gehören zum Kleinverkaufspreis“). Das Modell rechnet in Sechsteln von `u` (Zehnmillionstel Euro), damit die Umsatzsteuer ohne
Rundung bleibt; ein Betrag in Sechsteln ist durch 6 zu teilen.

## Nicht modelliert

* Die Kette von Preis zu Spanne (`spanneAusKvp`) rechnet nur Zigaretten der Normallänge bis 80 mm; für längere Zigaretten (§ 4 Abs 2 TabStG) und für den
  Fall, dass die Spanne sich bei Überlänge ändert, sagt das Modell nichts. Der gewichtete Durchschnittspreis ist eine Eingabe; sein Kundmachungswert für die Zeit
  ab Februar 2027 steht nicht im Modell.
* Die Handelsspannen für Feinschnitt, Tabak zum Erhitzen und Nikotinbeutel (je Gramm) und die Mindestspannen nach Abs 7 Z 2 bis 4; Zigarren
  und andere Tabakerzeugnisse mit den Prozentsätzen des Abs 3 und 4 sind in `prozentBp` nur für Zigaretten und Zigarren eingetragen.
* Das Verbot von Rabatt, Skonto und Zugaben (§ 5 Abs 6 TabStG), die Lieferung und die Tabakmonopolverwaltung; der Händler im Sinne der
  Gewerbeordnung (keine Handelsspanne nach TabMG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TabMG.Handelsspanne

open AustrianLawLean.TabStG.Steuer

/-- Die Art des Trafikanten nach § 38 Abs 3 und 4. -/
inductive Betrieb where
  | tabakfachgeschaeft
  | tabakverkaufsstelle
  deriving DecidableEq, Repr

/-- § 38 Abs 3 und 4: der Prozentsatz der Handelsspanne vom Nettopreis in Hundertstel Prozent (Basispunkte): Zigaretten 5 300 und 2 875,
    Zigarren 4 500 und 2 700. Nur für Zigaretten und Zigarren; sonst `none`. -/
def prozentBp (w : Ware) (b : Betrieb) : Option Nat :=
  match w, b with
  | .zigarette, .tabakfachgeschaeft => some 5300
  | .zigarette, .tabakverkaufsstelle => some 2875
  | .zigarre, .tabakfachgeschaeft => some 4500
  | .zigarre, .tabakverkaufsstelle => some 2700
  | _, _ => none

/-- § 38 Abs 7 Z 1: die Mindest-Handelsspanne je Zigarette in `u` (Zehnmillionstel Euro), wenn der Monat `k` der Monat der Lieferung ist:
    0,0369 und 0,020 Euro ab 1. Februar 2026, 0,0382 und 0,0207 ab 1. Februar 2027, 0,0395 und 0,0214 ab 1. Februar 2028. Vor dem
    1. Februar 2026 liefert das Modell `none` (die früheren Beträge lit a und b stehen im Wortlaut, werden nicht modelliert). -/
def mindestspanneU (k : Nat) (b : Betrieb) : Option Nat :=
  if k < 202602 then none
  else if k < 202702 then some (match b with | .tabakfachgeschaeft => 369000 | .tabakverkaufsstelle => 200000)
  else if k < 202802 then some (match b with | .tabakfachgeschaeft => 382000 | .tabakverkaufsstelle => 207000)
  else some (match b with | .tabakfachgeschaeft => 395000 | .tabakverkaufsstelle => 214000)

/-- Der Nettopreis je Stück in Sechsteln von `u`: Kleinverkaufspreis `kvpU` (in `u`) abzüglich Tabaksteuer `steuerU` (in `u`) und der darin
    enthaltenen Umsatzsteuer (ein Sechstel des Bruttopreises bei 20 %): `6 * (K - T - K / 6) = 5 * K - 6 * T`. Kann negativ sein. -/
def nettopreisSechstel (kvpU steuerU : Nat) : Int := 5 * (kvpU : Int) - 6 * (steuerU : Int)

/-- Die Handelsspanne je Stück in Sechzigtausendsteln von `u` (`Basispunkte * Nettopreis in Sechsteln`, Basispunkte sind Zehntausendstel,
    Sechstel kommen aus dem Nettopreis): das Größere aus dem Prozentsatz und dem Mindestbetrag je Stück (Abs 7). -/
def spanneSechzigtausendstel (b : Betrieb) (k kvpU steuerU : Nat) : Option Int :=
  match prozentBp .zigarette b, mindestspanneU k b with
  | some bp, some m => some (max ((bp : Int) * nettopreisSechstel kvpU steuerU) ((m : Int) * 60000))
  | _, _ => none

/-- Die Handelsspanne je Stück in `u`, abgerundet. -/
def spanneU (b : Betrieb) (k kvpU steuerU : Nat) : Option Int :=
  (spanneSechzigtausendstel b k kvpU steuerU).map (· / 60000)

/-- Die Mindest-Handelsspanne gilt: Die Handelsspanne je Zigarette liegt nie unter dem Mindestbetrag des Abs 7 (in `u`, vor der Rundung auf
    `u` im Sechzigtausendstel). -/
theorem spanne_mindestens_abs7 (b : Betrieb) (k kvpU steuerU : Nat) (m : Nat) (s : Int)
    (hm : mindestspanneU k b = some m) (hs : spanneSechzigtausendstel b k kvpU steuerU = some s) : (m : Int) * 60000 ≤ s := by
  unfold spanneSechzigtausendstel at hs
  cases hb : prozentBp .zigarette b with
  | none => rw [hb] at hs; simp at hs
  | some bp =>
      rw [hb, hm] at hs
      simp only [Option.some.injEq] at hs
      rw [← hs]
      exact Int.le_max_right _ _

/-- Die Mindestspanne steigt zum 1. Februar 2027 und zum 1. Februar 2028 für beide Betriebsarten. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem mindestspanne_steigt :
    mindestspanneU (monat 2026 12) .tabakfachgeschaeft = some 369000 ∧
    mindestspanneU (monat 2027 2) .tabakfachgeschaeft = some 382000 ∧
    mindestspanneU (monat 2028 2) .tabakfachgeschaeft = some 395000 ∧
    mindestspanneU (monat 2026 12) .tabakverkaufsstelle = some 200000 ∧
    mindestspanneU (monat 2027 2) .tabakverkaufsstelle = some 207000 ∧
    mindestspanneU (monat 2028 2) .tabakverkaufsstelle = some 214000 ∧
    mindestspanneU (monat 2026 1) .tabakfachgeschaeft = none := by
  decide

/-- Liegt der Kleinverkaufspreis bei 0,2181 Euro je Stück (2 181 000 `u`), übersteigen Tabaksteuer (Mindeststeuer 1 818 214 `u` je Stück)
    und Umsatzsteuer (ein Sechstel) den Preis: der Nettopreis ist negativ; bei 0,2182 Euro ist er knapp positiv. -/
theorem steuer_uebersteigt_preis :
    nettopreisSechstel 2181000 1818214 < 0 ∧ 0 < nettopreisSechstel 2182000 1818214 := by
  decide

/-- Bei Billigpreisen zahlt der Händler keine negative Spanne: die Handelsspanne ist dann der Mindestbetrag (0,0369 Euro). -/
theorem netto_negativ_bei_billigpreis :
    spanneU .tabakfachgeschaeft (monat 2026 12) 2181000 1818214 = some 369000 := by
  decide

/-! ## Von Preis zu Spanne: die ganze Kette, für jeden Kleinverkaufspreis

Die obigen Definitionen nehmen die Tabaksteuer je Stück als Eingabe. Die folgenden Sätze schließen die Kette: Kleinverkaufspreis (Zehntausendstel Euro
je Stück, `kvp`) und gewichteter Durchschnittspreis (`avg`) ergeben die Tabaksteuer nach `AustrianLawLean.TabStG.Steuer.zigaretteStueckU` und daraus die Handelsspanne.
Das ist eine **Lesart** (Annahmen: Zigaretten der Normallänge bis 80 mm, damit entfällt der Zuschlag des § 4 Abs 2 TabStG; die Tabaksteuer je Stück
ist die des Moduls `TabStG.Steuer`; der Durchschnittspreis ist eine Eingabe). § 38 TabMG selbst nennt nur die Berechnungsbasis „Kleinverkaufspreis […] abzüglich der
Tabaksteuer und der Umsatzsteuer“ (Abs 2). Keine bestehende Definition ändert sich (neu ist nur `spanneAusKvp`); die Sätze sind neue Aussagen über sie. -/

/-- Die Handelsspanne je Zigarette der Normallänge in Sechzigtausendsteln von `u` (Lesart, siehe Abschnittskopf): Tabaksteuer je Stück aus
    `TabStG.Steuer.zigaretteStueckU` für den Kleinverkaufspreis `kvp` (Zehntausendstel Euro je Stück, also `kvp * 1000` in `u`), dann § 38 Abs 3, 4 und 7 Z 1
    mit `spanneSechzigtausendstel`. `none`, wenn eine der Zahlen im Modell fehlt (vor dem 1. Februar 2026). -/
def spanneAusKvp (b : Betrieb) (k kvp avg : Nat) : Option Int :=
  match zigaretteStueckU k kvp avg 80 with
  | some t => spanneSechzigtausendstel b k (kvp * 1000) t
  | none => none

/-- Hilfssatz: Der Anteilssatz der Tabaksteuer bei Zigaretten ist in jeder modellierten Fassung 32 Prozent (320 Promille; Definitionssatz, ausgewiesen). -/
theorem satz_zigarette_320 (k p c : Nat) (hs : satz .zigarette k = some (.prozentUndStueck p c)) : p = 320 := by
  unfold satz at hs
  split at hs <;> split at hs <;> (try split at hs) <;> (try split at hs) <;> simp_all

/-- Hilfssatz: Die Tabaksteuer je Stück der Normallänge ist das Größere aus der Normalsteuer und der Mindeststeuer (§ 4 Abs 3 TabStG), je Stück gerechnet (Definitionssatz, ausgewiesen). -/
theorem stueck80 (k kvp avg t : Nat) (h : zigaretteStueckU k kvp avg 80 = some t) :
    ∃ c, satz .zigarette k = some (.prozentUndStueck 320 c) ∧
      t = max (belastungJe1000 320 c kvp) (mindeststeuerJe1000 k 320 c avg) / 1000 := by
  unfold zigaretteStueckU at h
  cases hs : satz .zigarette k with
  | none => rw [hs] at h; simp at h
  | some s =>
    cases s with
    | prozentUndStueck p c =>
      cases hj : zigaretteJe1000 k kvp avg with
      | none => rw [hs, hj] at h; simp at h
      | some j =>
        obtain ⟨p', c', hs', hr⟩ := zigarette_je1000_ist_maximum k kvp avg j hj
        rw [hs] at hs'
        simp only [Option.some.injEq, Satz.prozentUndStueck.injEq] at hs'
        obtain ⟨rfl, rfl⟩ := hs'
        have := satz_zigarette_320 k p c hs
        subst this
        rw [hs, hj] at h
        simp [laengeFaktor] at h
        exact ⟨c, rfl, by rw [← h, hr]⟩
    | _ => rw [hs] at h; simp at h

/-- Hilfssatz: Für Zigaretten gibt es in jeder modellierten Fassung eine Steuer je Stück (Definitionssatz, ausgewiesen). -/
theorem stueck_vorhanden (k kvp avg p c : Nat) (hs : satz .zigarette k = some (.prozentUndStueck p c)) :
    ∃ t, zigaretteStueckU k kvp avg 80 = some t := by
  have hj : ∃ j, zigaretteJe1000 k kvp avg = some j := by
    unfold zigaretteJe1000
    rw [hs]
    dsimp only
    split <;> exact ⟨_, rfl⟩
  obtain ⟨j, hj⟩ := hj
  unfold zigaretteStueckU
  rw [hs, hj]
  exact ⟨_, rfl⟩

/-- Der Zigarettensatz im Dezember 2026 (Definitionssatz, ausgewiesen). -/
theorem satz_zigarette_2026_12 : satz .zigarette (monat 2026 12) = some (.prozentUndStueck 320 8550) := by decide

/-- Hilfssatz: Ab dem 1. Februar 2026 hat jeder Kleinverkaufspreis eine Handelsspanne (Definitionssatz, ausgewiesen). -/
theorem spanne_vorhanden (b : Betrieb) (k kvp avg c : Nat) (hs : satz .zigarette k = some (.prozentUndStueck 320 c))
    (hk : 202602 ≤ k) : ∃ s, spanneAusKvp b k kvp avg = some s := by
  obtain ⟨t, ht⟩ := stueck_vorhanden k kvp avg 320 c hs
  unfold spanneAusKvp
  rw [ht]
  dsimp only
  unfold spanneSechzigtausendstel
  by_cases a2 : k < 202702 <;> by_cases a3 : k < 202802 <;>
    cases b <;> simp [prozentBp, mindestspanneU, Nat.not_lt.mpr hk, a2, a3]

/-- Die Handelsspanne ist nie negativ, auch wenn der Nettopreis negativ ist (Abs 7 Z 1: Mindestbetrag je Stück). Für jede Eingabe: Das Wort „nie“ gilt für alle Kleinverkaufspreise und Steuerbeträge. Das ist die allgemeine Fassung von `netto_negativ_bei_billigpreis`. -/
theorem spanne_nie_negativ (b : Betrieb) (k kvpU steuerU : Nat) (s : Int)
    (hs : spanneSechzigtausendstel b k kvpU steuerU = some s) : 0 ≤ s := by
  unfold spanneSechzigtausendstel at hs
  cases hb : prozentBp .zigarette b with
  | none => rw [hb] at hs; simp at hs
  | some bp =>
    cases hm : mindestspanneU k b with
    | none => rw [hb, hm] at hs; simp at hs
    | some m =>
      rw [hb, hm] at hs
      simp only [Option.some.injEq] at hs
      rw [← hs]
      have : (0 : Int) ≤ (m : Int) * 60000 := by omega
      exact Int.le_trans this (Int.le_max_right _ _)

/-- Mehr Tabaksteuer bei gleichem Kleinverkaufspreis macht die Handelsspanne nie höher (der Nettopreis, Berechnungsbasis nach Abs 2, sinkt). Für alle Preise und Steuerbeträge; in Sechzigtausendsteln von `u`. -/
theorem spanne_sinkt_mit_steuer (b : Betrieb) (k kvpU st1 st2 : Nat) (s1 s2 : Int) (h : st1 ≤ st2)
    (h1 : spanneSechzigtausendstel b k kvpU st1 = some s1) (h2 : spanneSechzigtausendstel b k kvpU st2 = some s2) :
    s2 ≤ s1 := by
  unfold spanneSechzigtausendstel at h1 h2
  cases hb : prozentBp .zigarette b with
  | none => rw [hb] at h1; simp at h1
  | some bp =>
    cases hm : mindestspanneU k b with
    | none => rw [hb, hm] at h1; simp at h1
    | some m =>
      rw [hb, hm] at h1 h2
      simp only [Option.some.injEq] at h1 h2
      rw [← h1, ← h2]
      unfold nettopreisSechstel
      have : (bp : Int) * (5 * (kvpU : Int) - 6 * (st2 : Int)) ≤ (bp : Int) * (5 * (kvpU : Int) - 6 * (st1 : Int)) :=
        Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega

/-- Der Mindestbetrag der Handelsspanne je Stück (Abs 7 Z 1 lit c bis e) sinkt mit dem Monat der Lieferung nie (spätere Monate: nie weniger), für beide Betriebsarten und für jedes Paar von Monaten. -/
theorem mindestspanne_monoton (b : Betrieb) (k1 k2 m1 m2 : Nat) (h : k1 ≤ k2)
    (h1 : mindestspanneU k1 b = some m1) (h2 : mindestspanneU k2 b = some m2) : m1 ≤ m2 := by
  cases b <;> simp only [mindestspanneU] at h1 h2 <;>
    by_cases a1 : k1 < 202602 <;> by_cases a2 : k1 < 202702 <;> by_cases a3 : k1 < 202802 <;>
    by_cases c1 : k2 < 202602 <;> by_cases c2 : k2 < 202702 <;> by_cases c3 : k2 < 202802 <;>
    simp [a1, a2, a3, c1, c2, c3] at h1 h2 <;> omega

/-- Bei gleichem Preis und gleicher Tabaksteuer erhält ein Tabakfachgeschäft nie weniger Handelsspanne als eine Tabakverkaufsstelle (Abs 3 und 4, Abs 7 Z 1: höherer Satz und höherer Mindestbetrag, auch bei negativem Nettopreis). -/
theorem spanne_fachgeschaeft_ge_verkaufsstelle (k kvpU steuerU : Nat) (sF sV : Int)
    (hF : spanneSechzigtausendstel .tabakfachgeschaeft k kvpU steuerU = some sF)
    (hV : spanneSechzigtausendstel .tabakverkaufsstelle k kvpU steuerU = some sV) : sV ≤ sF := by
  simp only [spanneSechzigtausendstel, prozentBp, mindestspanneU, nettopreisSechstel] at hF hV
  by_cases a1 : k < 202602 <;> by_cases a2 : k < 202702 <;> by_cases a3 : k < 202802 <;>
    simp [a1, a2, a3] at hF hV <;> omega

/-- Ein höherer Kleinverkaufspreis macht die Handelsspanne je Zigarette nie niedriger (für jedes Paar von Preisen; Lesart, Annahmen im Abschnittskopf). Die Tabaksteuer wächst um höchstens 32 Prozent des Mehrpreises, der Nettopreis (5/6 des Mehrpreises, abzüglich der Steuer) um mindestens gut 51 Prozent davon. Auch an der Stelle, an der die Mindeststeuer in die Normalsteuer übergeht, gibt es keinen Rücksprung. -/
theorem spanne_monoton_kvp (b : Betrieb) (k kvp1 kvp2 avg : Nat) (s1 s2 : Int) (h : kvp1 ≤ kvp2)
    (h1 : spanneAusKvp b k kvp1 avg = some s1) (h2 : spanneAusKvp b k kvp2 avg = some s2) : s1 ≤ s2 := by
  unfold spanneAusKvp at h1 h2
  cases ht1 : zigaretteStueckU k kvp1 avg 80 with
  | none => rw [ht1] at h1; simp at h1
  | some t1 =>
  cases ht2 : zigaretteStueckU k kvp2 avg 80 with
  | none => rw [ht2] at h2; simp at h2
  | some t2 =>
    rw [ht1] at h1
    rw [ht2] at h2
    obtain ⟨c, hs1, e1⟩ := stueck80 k kvp1 avg t1 ht1
    obtain ⟨c', hs2, e2⟩ := stueck80 k kvp2 avg t2 ht2
    rw [hs1] at hs2
    simp only [Option.some.injEq, Satz.prozentUndStueck.injEq, true_and] at hs2
    subst hs2
    unfold spanneSechzigtausendstel at h1 h2
    cases hb : prozentBp .zigarette b with
    | none => rw [hb] at h1; simp at h1
    | some bp =>
      cases hm : mindestspanneU k b with
      | none => rw [hb, hm] at h1; simp at h1
      | some m =>
        rw [hb, hm] at h1 h2
        simp only [Option.some.injEq] at h1 h2
        rw [← h1, ← h2]
        unfold nettopreisSechstel
        unfold belastungJe1000 uJeCent at e1 e2
        have key : (5 * ((kvp1 * 1000 : Nat) : Int) - 6 * (t1 : Int)) ≤ 5 * ((kvp2 * 1000 : Nat) : Int) - 6 * (t2 : Int) := by
          generalize mindeststeuerJe1000 k 320 c avg = M at e1 e2
          omega
        have : (bp : Int) * (5 * ((kvp1 * 1000 : Nat) : Int) - 6 * (t1 : Int)) ≤ (bp : Int) * (5 * ((kvp2 * 1000 : Nat) : Int) - 6 * (t2 : Int)) :=
          Int.mul_le_mul_of_nonneg_left key (by omega)
        omega

/-- Hilfssatz: Die Spanne liegt nie unter dem Mindestbetrag des Abs 7 (Fassung für die Kette ab Kleinverkaufspreis). -/
theorem spanne_kvp_mindestens (b : Betrieb) (k kvp avg m : Nat) (s : Int) (hm : mindestspanneU k b = some m)
    (hs : spanneAusKvp b k kvp avg = some s) : (m : Int) * 60000 ≤ s := by
  unfold spanneAusKvp at hs
  cases ht : zigaretteStueckU k kvp avg 80 with
  | none => rw [ht] at hs; simp at hs
  | some t => rw [ht] at hs; exact spanne_mindestens_abs7 b k _ t m s hm hs

/-- **Schwelle des Mindestbetrags, Tabakfachgeschäft, Dezember 2026:** Bei einem gewichteten Durchschnittspreis von 0,3126 Euro je Stück (Kundmachung 2026) bekommt das Tabakfachgeschäft für jeden Kleinverkaufspreis bis 0,3021 Euro je Stück (6,042 Euro je 20er-Packung) genau den Mindestbetrag von 0,0369 Euro je Stück; 53 Prozent des Nettopreises sind bis dahin nicht mehr. Der erste Preis darüber ist 0,3022 Euro je Stück (`schwelle_beispiele`). Die Schwelle liegt über dem Preis 0,3010 Euro, bis zu dem die Mindeststeuer greift (`TabStG.Steuer.mindeststeuer_greift_bis_kvp_3010`): zwischen beiden Preisen gilt die Normalsteuer, die Spanne ist trotzdem der Mindestbetrag. -/
theorem mindestspanne_bindet_fach (kvp : Nat) (h : kvp ≤ 3021) :
    spanneAusKvp .tabakfachgeschaeft (monat 2026 12) kvp 3126 = some (369000 * 60000) := by
  obtain ⟨s, hs⟩ := spanne_vorhanden .tabakfachgeschaeft (monat 2026 12) kvp 3126 8550 satz_zigarette_2026_12 (by decide)
  have h1 : spanneAusKvp .tabakfachgeschaeft (monat 2026 12) 3021 3126 = some (369000 * 60000) := by decide
  have h2 := spanne_monoton_kvp _ _ _ _ _ _ _ h hs h1
  have h3 := spanne_kvp_mindestens .tabakfachgeschaeft (monat 2026 12) kvp 3126 369000 s (by decide) hs
  have e : s = 369000 * 60000 := by omega
  rw [hs, e]

/-- **Schwelle des Mindestbetrags, Tabakverkaufsstelle, Dezember 2026:** wie `mindestspanne_bindet_fach`, mit 28,75 Prozent und 0,020 Euro je Stück: bis 0,3020 Euro je Stück ist die Spanne genau der Mindestbetrag, ab 0,3021 Euro darüber. -/
theorem mindestspanne_bindet_verkaufsstelle (kvp : Nat) (h : kvp ≤ 3020) :
    spanneAusKvp .tabakverkaufsstelle (monat 2026 12) kvp 3126 = some (200000 * 60000) := by
  obtain ⟨s, hs⟩ := spanne_vorhanden .tabakverkaufsstelle (monat 2026 12) kvp 3126 8550 satz_zigarette_2026_12 (by decide)
  have h1 : spanneAusKvp .tabakverkaufsstelle (monat 2026 12) 3020 3126 = some (200000 * 60000) := by decide
  have h2 := spanne_monoton_kvp _ _ _ _ _ _ _ h hs h1
  have h3 := spanne_kvp_mindestens .tabakverkaufsstelle (monat 2026 12) kvp 3126 200000 s (by decide) hs
  have e : s = 200000 * 60000 := by omega
  rw [hs, e]

/-- Beispiele zu den Schwellen: Beide Seiten der Grenze, Dezember 2026, Durchschnittspreis 0,3126 Euro. Fachgeschäft: bei 3 021 Zehntausendstel Euro genau der
    Mindestbetrag (`369 000 * 60 000` Sechzigtausendstel), bei 3 022 darüber. Verkaufsstelle: bei 3 020 genau der Mindestbetrag, bei 3 021 darüber. -/
theorem schwelle_beispiele :
    spanneAusKvp .tabakfachgeschaeft (monat 2026 12) 3021 3126 = some (369000 * 60000) ∧
    spanneAusKvp .tabakfachgeschaeft (monat 2026 12) 3022 3126 = some 22142128000 ∧
    spanneAusKvp .tabakverkaufsstelle (monat 2026 12) 3020 3126 = some (200000 * 60000) ∧
    spanneAusKvp .tabakverkaufsstelle (monat 2026 12) 3021 3126 = some 12002205000 ∧
    (369000 * 60000 : Int) < 22142128000 ∧ (200000 * 60000 : Int) < 12002205000 := by
  decide

/-- Beispiele zu den allgemeinen Sätzen dieses Abschnitts, mit der Packung zu 8,50 Euro (0,425 Euro je Stück, Durchschnittspreis 0,3126 Euro):
    Die Spanne des Fachgeschäfts ist `703 133 u` je Stück (wie im Fall `AustrianLawLean.Faelle.Genussmittelkauf`), die der Verkaufsstelle `381 416 u`; sie ist nicht
    negativ und beim Fachgeschäft höher (`spanne_nie_negativ`, `spanne_fachgeschaeft_ge_verkaufsstelle`). Bei 0,3 Euro Preis (Packung 6,00 Euro) liegt die Spanne beider
    Betriebsarten schon beim Mindestbetrag (`mindestspanne_bindet_fach`), bei 0,5 Euro (Packung 10 Euro) liegt die des Fachgeschäfts darüber (`spanne_monoton_kvp`: der höhere Preis bringt
    nicht weniger). Das Beispiel zu `spanne_sinkt_mit_steuer` steht in `steuererhoehung_senkt_spanne`. -/
theorem kette_beispiele :
    (spanneAusKvp .tabakfachgeschaeft (monat 2026 12) 4250 3126).map (· / 60000) = some 703133 ∧
    (spanneAusKvp .tabakverkaufsstelle (monat 2026 12) 4250 3126).map (· / 60000) = some 381416 ∧
    (381416 : Int) < 703133 ∧
    spanneAusKvp .tabakfachgeschaeft (monat 2026 12) 3000 3126 = some (369000 * 60000) ∧
    spanneAusKvp .tabakverkaufsstelle (monat 2026 12) 3000 3126 = some (200000 * 60000) ∧
    spanneAusKvp .tabakfachgeschaeft (monat 2026 12) 5000 3126 = some 54431000000 ∧ (369000 * 60000 : Int) < 54431000000 := by
  decide

/-- Beispiele zu `mindestspanne_monoton` und zur Steuererhöhung: Der Mindestbetrag steigt von 0,0369 Euro (Dezember 2026) auf 0,0382 Euro (Februar 2027).
    **Aber:** Bei einem Preis, bei dem der Prozentsatz bindet (0,425 Euro je Stück, Packung 8,50 Euro), sinkt die Spanne des Fachgeschäfts von Jänner auf Februar 2027
    von `703 133 u` auf `692 533 u` je Stück: Der Stückbetrag der Tabaksteuer steigt (85,50 auf 87,50 Euro je 1 000 Stück), die Berechnungsbasis (Abs 2) sinkt,
    und die steigende Mindestspanne greift erst bei niedrigen Preisen (Lesart, Durchschnittspreis 0,3126 Euro auch ab Februar 2027 angenommen). Die höhere
    Mindestspanne schützt den Trafikanten also nur dort, wo sie bindet. -/
theorem steuererhoehung_senkt_spanne :
    (mindestspanneU (monat 2026 12) .tabakfachgeschaeft).map (· : Nat → Int) = some 369000 ∧
    (mindestspanneU (monat 2027 2) .tabakfachgeschaeft).map (· : Nat → Int) = some 382000 ∧
    (spanneAusKvp .tabakfachgeschaeft (monat 2027 1) 4250 3126).map (· / 60000) = some 703133 ∧
    (spanneAusKvp .tabakfachgeschaeft (monat 2027 2) 4250 3126).map (· / 60000) = some 692533 ∧
    (692533 : Int) < 703133 := by
  decide

end AustrianLawLean.TabMG.Handelsspanne
