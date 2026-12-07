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

**Annahme:** Nettopreis ist der Kleinverkaufspreis je Stück abzüglich Tabaksteuer je Stück (aus `zigaretteStueckU`, einschließlich
Mindeststeuer) und Umsatzsteuer, die im Kleinverkaufspreis enthalten ist (20 % vom Nettobetrag, also 1/6 des Bruttopreises). Der
Kleinverkaufspreis ist bei den Tabakwaren der Preis einschließlich aller Abgaben (§ 5 Abs 1 TabStG: „Abgaben, denen die Tabakwaren […]
unterliegen, gehören zum Kleinverkaufspreis“). Das Modell rechnet in Sechsteln von `u` (Zehnmillionstel Euro), damit die Umsatzsteuer ohne
Rundung bleibt; ein Betrag in Sechsteln ist durch 6 zu teilen.

## Nicht modelliert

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

end AustrianLawLean.TabMG.Handelsspanne
