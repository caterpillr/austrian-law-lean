import AustrianLawLean.GGG.TarifBetraege

/-!
# Tarifpost 4: Exekution (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Zitate:
* **TP 4 Z I lit a GGG:** „über 70 000 Euro 300 Euro … zuzüglich 2,7 Promille vom über 70 000 Euro liegenden Teil des
  Streitgegenstands“.
* **TP 4 Z II lit a, Z III lit a GGG:** „150% der in Z I lit. a angeführten Gebühren“; „200% der in Z I lit. a angeführten Gebühren“.
* **TP 4 Anm 2 GGG:** „Wird vor Bewilligung des Exekutionsantrages der Antrag zurückgezogen, so ermäßigt sich die Pauschalgebühr
  nach Tarifpost 4 Z I auf die Hälfte. Das gleiche gilt auch, wenn der Antrag von vornherein zurückgewiesen wird.“
* **TP 4 Anm 8 GGG:** „In Unterhaltsexekutionsverfahren, die sich auch auf die Hereinbringung von Unterhaltsforderungen
  minderjähriger Kinder beziehen, ist die betreibende Partei von der Verpflichtung zur Entrichtung der Gerichtsgebühren nach der
  Tarifpost 4 und der Vollzugsgebühren nach § 455 EO befreit“.

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP4` beim VwGH 11 Treffer, 10 im Volltext gelesen.

* VwGH 24. April 2020, Ra 2019/16/0080: Ist die betreibende Partei nach Anm 8 befreit, bleibt die Gebühr eine Schuld des
  Verpflichteten (§ 21 Abs 1), die das Gericht ihm mit Beschluss aufzutragen hat. `befreit` sagt daher nur, dass die Partei nach
  Anm 8 nichts zahlt, nicht, dass niemand zahlt.
* VwGH 3. September 1987, 86/16/0050, zu einer alten Fassung: Anm 2 (Ermäßigung bei Zurückziehung oder Zurückweisung) gilt
  nicht für die Abweisung. Das Modell ermäßigt nur beim Rückzug vor Bewilligung.

## Nicht modelliert

* Welche Entscheidungen unter Z II und III fallen (Anmerkung 4) über die Angabe `zwischenentscheidung` hinaus.
* Die Verteilung der Zahlungspflicht nach § 21 (Modul `Gebuehrenpflicht` und `Zahlungspflicht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifpost 4 | `ggg32_tp4_rueckzug_haelfte`

namespace AustrianLawLean.GGG.TarifExekution

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- TP 4 Z I lit a: die Stufen bis 70 000 Euro. -/
def tp4Stufen : List (Nat × Betrag) :=
  [(15000, ⟨2800, 3400, 3600⟩), (30000, ⟨5000, 6200, 6600⟩), (70000, ⟨6000, 7400, 7800⟩), (200000, ⟨8000, 9800, 10400⟩),
   (350000, ⟨10000, 12300, 13000⟩), (700000, ⟨15000, 18500, 19600⟩), (3500000, ⟨20000, 24600, 26000⟩),
   (7000000, ⟨30000, 36900, 39000⟩)]

/-- Die Gebühr der ersten Instanz (Z I lit a) nach Stufen; über 70 000 Euro 300 Euro (Anm 8) zuzüglich 2,7 Promille vom
    übersteigenden Teil (auf volle Euro aufgerundet, § 6).
    @key 10002667/art1p32/lita/satz1 -/
def grundgebuehr (wert : Nat) (tag : Datum) : Option Nat :=
  if 7000000 < wert then ((⟨30000, 36900, 39000⟩ : Betrag).am tag).map (· + anteil (wert - 7000000) 27 10000)
  else (staffel tp4Stufen ⟨0, 0, 0⟩ wert).am tag

/-- Die Instanz. -/
inductive Instanz where
  | erste | zweite | dritte
  deriving DecidableEq, Repr

/-- Gegenstand des Verfahrens nach TP 4. -/
inductive Gegenstand where
  /-- lit a: Exekution (auch Beitritt, Anm 1). -/
  | exekution
  /-- lit b: Bestätigung als Europäischer Vollstreckungstitel (§ 419 EO). -/
  | vollstreckungstitel
  deriving DecidableEq, Repr

/-- Befreiungen der betreibenden Partei. -/
structure Befreiung where
  /-- Anm 7: Titel aus einer Arbeitsrechtssache. -/
  arbeitsrechtstitel : Bool
  /-- Anm 8: Unterhalt minderjähriger Kinder (auch Kinder- und Jugendhilfeträger nach § 43 B-KJHG 2013). -/
  minderjaehrigenUnterhalt : Bool
  /-- Anm 9: Vollstreckung einer Verfügung nach §§ 382b bis 382d EO: die gefährdete Partei ist frei. -/
  gewaltschutzGefaehrdete : Bool
  deriving DecidableEq, Repr

/-- Anmerkungen 7 bis 9: Die betreibende Partei zahlt nichts (die Zahlungspflicht trifft nach Anm 8 und 9 die Gegenseite). -/
def befreit (b : Befreiung) (wert : Nat) : Bool :=
  (b.arbeitsrechtstitel && wert ≤ 250000) || b.minderjaehrigenUnterhalt || b.gewaltschutzGefaehrdete

/-- Die Gebühr der betreibenden Partei nach TP 4: Z I, II (150 %) und III (200 %), bei Rückzug vor Bewilligung oder
    Zurückweisung die Hälfte (nur Z I, Anm 2). Rechtsmittel gegen Zwischenentscheidungen unterliegen Z II und III nicht (Anm 4).
    @key 10002667/art1p32/litb/satz1 -/
def tp4 (i : Instanz) (g : Gegenstand) (b : Befreiung) (rueckzugVorBewilligung zwischenentscheidung : Bool) (wert : Nat)
    (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if befreit b wert then some 0
  else if i ≠ .erste ∧ zwischenentscheidung then some 0
  else
    let basis : Option Nat := match g with
      | .exekution => grundgebuehr wert tag
      | .vollstreckungstitel => match i with
        | .erste => (⟨1500, 1800, 1900⟩ : Betrag).am tag
        | .zweite => (⟨3100, 3800, 4000⟩ : Betrag).am tag
        | .dritte => (⟨4600, 5700, 6000⟩ : Betrag).am tag
    match i, g with
    | .erste, _ => basis.map (fun x => if rueckzugVorBewilligung then x / 2 else x)
    | .zweite, .exekution => basis.map (fun x => anteil x 150 100)
    | .dritte, .exekution => basis.map (fun x => anteil x 200 100)
    | _, _ => basis

theorem ggg32_tp4_rueckzug_haelfte (w : Nat) (tag : Datum) (h : Datum.lt tag beginn = false) :
    tp4 .erste .exekution ⟨false, false, false⟩ true false w tag
      = (tp4 .erste .exekution ⟨false, false, false⟩ false false w tag).map (· / 2) := by
  simp [tp4, h, befreit]

example : grundgebuehr 15000 ⟨2023, 8, 1⟩ = some 2800 := by decide
example : grundgebuehr 15000 ⟨2025, 4, 1⟩ = some 3400 := by decide
example : grundgebuehr 15000 ⟨2026, 8, 1⟩ = some 3600 := by decide
example : grundgebuehr 15001 ⟨2026, 8, 1⟩ = some 6600 := by decide
example : grundgebuehr 30000 ⟨2023, 8, 1⟩ = some 5000 := by decide
example : grundgebuehr 30000 ⟨2025, 4, 1⟩ = some 6200 := by decide
example : grundgebuehr 30000 ⟨2026, 8, 1⟩ = some 6600 := by decide
example : grundgebuehr 30001 ⟨2026, 8, 1⟩ = some 7800 := by decide
example : grundgebuehr 70000 ⟨2023, 8, 1⟩ = some 6000 := by decide
example : grundgebuehr 70000 ⟨2025, 4, 1⟩ = some 7400 := by decide
example : grundgebuehr 70000 ⟨2026, 8, 1⟩ = some 7800 := by decide
example : grundgebuehr 70001 ⟨2026, 8, 1⟩ = some 10400 := by decide
example : grundgebuehr 200000 ⟨2023, 8, 1⟩ = some 8000 := by decide
example : grundgebuehr 200000 ⟨2025, 4, 1⟩ = some 9800 := by decide
example : grundgebuehr 200000 ⟨2026, 8, 1⟩ = some 10400 := by decide
example : grundgebuehr 200001 ⟨2026, 8, 1⟩ = some 13000 := by decide
example : grundgebuehr 350000 ⟨2023, 8, 1⟩ = some 10000 := by decide
example : grundgebuehr 350000 ⟨2025, 4, 1⟩ = some 12300 := by decide
example : grundgebuehr 350000 ⟨2026, 8, 1⟩ = some 13000 := by decide
example : grundgebuehr 350001 ⟨2026, 8, 1⟩ = some 19600 := by decide
example : grundgebuehr 700000 ⟨2023, 8, 1⟩ = some 15000 := by decide
example : grundgebuehr 700000 ⟨2025, 4, 1⟩ = some 18500 := by decide
example : grundgebuehr 700000 ⟨2026, 8, 1⟩ = some 19600 := by decide
example : grundgebuehr 700001 ⟨2026, 8, 1⟩ = some 26000 := by decide
example : grundgebuehr 3500000 ⟨2023, 8, 1⟩ = some 20000 := by decide
example : grundgebuehr 3500000 ⟨2025, 4, 1⟩ = some 24600 := by decide
example : grundgebuehr 3500000 ⟨2026, 8, 1⟩ = some 26000 := by decide
example : grundgebuehr 3500001 ⟨2026, 8, 1⟩ = some 39000 := by decide
example : grundgebuehr 7000000 ⟨2023, 8, 1⟩ = some 30000 := by decide
example : grundgebuehr 7000000 ⟨2025, 4, 1⟩ = some 36900 := by decide
example : grundgebuehr 7000000 ⟨2026, 8, 1⟩ = some 39000 := by decide
example : grundgebuehr 10000000 ⟨2026, 12, 24⟩ = some 47100 := by decide
example : grundgebuehr 7000001 ⟨2026, 12, 24⟩ = some 39100 := by decide
example : grundgebuehr 7000000 ⟨2026, 12, 24⟩ = some 39000 := by decide
example : tp4 .erste .exekution ⟨false, false, false⟩ false false 100000 ⟨2026, 12, 24⟩ = some 10400 := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ false false 100000 ⟨2026, 12, 24⟩ = some 15600 := by decide
example : tp4 .dritte .exekution ⟨false, false, false⟩ false false 100000 ⟨2026, 12, 24⟩ = some 20800 := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ false false 100 ⟨2026, 12, 24⟩ = some 5400 := by decide
example : tp4 .erste .exekution ⟨false, false, false⟩ true false 100000 ⟨2026, 12, 24⟩ = some 5200 := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ true false 100000 ⟨2026, 12, 24⟩ = some 15600 := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ false true 100000 ⟨2026, 12, 24⟩ = some 0 := by decide
example : tp4 .erste .exekution ⟨false, false, false⟩ false true 100000 ⟨2026, 12, 24⟩ = some 10400 := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 12, 24⟩ = some 1900 := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 12, 24⟩ = some 4000 := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 12, 24⟩ = some 6000 := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2024, 1, 1⟩ = some 1500 := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some 3800 := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2024, 1, 1⟩ = some 4600 := by decide
example : tp4 .erste .exekution ⟨false, false, false⟩ false false 0 ⟨2023, 7, 31⟩ = none := by decide
example : tp4 .erste .exekution ⟨true, false, false⟩ false false 250000 ⟨2026, 12, 24⟩ = some 0 := by decide
example : tp4 .erste .exekution ⟨true, false, false⟩ false false 250001 ⟨2026, 12, 24⟩ = some 13000 := by decide
example : tp4 .zweite .exekution ⟨false, true, false⟩ false false 250001 ⟨2026, 12, 24⟩ = some 0 := by decide
example : tp4 .dritte .exekution ⟨false, false, true⟩ false false 250001 ⟨2026, 12, 24⟩ = some 0 := by decide

/-! ### Grenzfälle -/

example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2023, 8, 1⟩ = some 1500 := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some 1800 := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 8, 1⟩ = some 1900 := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2023, 8, 1⟩ = some 3100 := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some 3800 := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 8, 1⟩ = some 4000 := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2023, 8, 1⟩ = some 4600 := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some 5700 := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 8, 1⟩ = some 6000 := by decide
example : grundgebuehr 7000001 ⟨2023, 8, 1⟩ = some 30100 := by decide
example : grundgebuehr 7000001 ⟨2025, 4, 1⟩ = some 37000 := by decide
example : grundgebuehr 7000001 ⟨2026, 8, 1⟩ = some 39100 := by decide

end AustrianLawLean.GGG.TarifExekution
