import AustrianLawLean.GGG.TarifBetraege
import AustrianLawLean.GGG.TarifGrundbuch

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

## Befunde

**Befund:** Wer den Exekutionsantrag vor der Bewilligung zurückzieht, zahlt in erster Instanz die halbe Gebühr
(`ggg32_tp4_rueckzug_haelfte`); verlangt die Exekution eine Eintragung im Grundbuch, kommt deren Eintragungsgebühr dazu
(`ggg32_tp4_eintragung_zusaetzlich`).

## Lesarten

* Anm 2 und 7 sprechen vom „Exekutionsantrag“ und Z I; ob die Bestätigung als Europäischer Vollstreckungstitel (Z I lit b) einer
  ist, sagt der Text nicht. `litBIstExekutionsantrag` wählt, offen bleiben beide Beträge (`Hoehe.offen`).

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

-- Modultabelle: §§ Art. 1 32 GGG, Tarifpost 4 | `ggg32_tp4_rueckzug_haelfte`, `ggg32_tp4_eintragung_zusaetzlich`

namespace AustrianLawLean.GGG.TarifExekution

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.GGG.TarifBetraege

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

/-- Anm 8: Auch die Vollzugsgebühren nach § 455 EO zahlt die betreibende Partei in Unterhaltsexekutionen für minderjährige Kinder
    nicht (Anm 7 und 9 nennen sie nicht). -/
def vollzugsgebuehrBefreit (b : Befreiung) : Bool := b.minderjaehrigenUnterhalt

/-- Die Gebühr der betreibenden Partei nach TP 4: Z I, II (150 %) und III (200 %), bei Rückzug vor Bewilligung oder
    Zurückweisung die Hälfte (nur Z I, Anm 2). Rechtsmittel gegen Zwischenentscheidungen unterliegen Z II und III nicht (Anm 4).
    Bei der Bestätigung nach lit b in erster Instanz hängen Anm 2 und die Arbeitsrechts-Befreiung (Anm 7) an
    `litBIstExekutionsantrag`.
    @key 10002667/art1p32/litb/satz1 -/
def tp4 (i : Instanz) (g : Gegenstand) (b : Befreiung) (rueckzugVorBewilligung zwischenentscheidung : Bool) (wert : Nat)
    (tag : Datum) (litBIstExekutionsantrag : Wertung := .offen) : Option Hoehe :=
  if Datum.lt tag beginn then none
  else if b.minderjaehrigenUnterhalt || b.gewaltschutzGefaehrdete then some (.fest 0)
  else if i ≠ .erste ∧ zwischenentscheidung then some (.fest 0)
  else
    let arbeitsrecht : Bool := b.arbeitsrechtstitel && wert ≤ 250000
    let basis : Option Nat := match g with
      | .exekution => grundgebuehr wert tag
      | .vollstreckungstitel => match i with
        | .erste => (⟨1500, 1800, 1900⟩ : Betrag).am tag
        | .zweite => (⟨3100, 3800, 4000⟩ : Betrag).am tag
        | .dritte => (⟨4600, 5700, 6000⟩ : Betrag).am tag
    match i, g with
    | .erste, .exekution =>
      if arbeitsrecht then some (.fest 0) else basis.map (fun x => .fest (if rueckzugVorBewilligung then x / 2 else x))
    | .erste, .vollstreckungstitel => basis.map (fun x =>
        let ja := if arbeitsrecht then 0 else if rueckzugVorBewilligung then x / 2 else x
        Hoehe.ausLesart litBIstExekutionsantrag ja x)
    | .zweite, .exekution => if arbeitsrecht then some (.fest 0) else basis.map (fun x => .fest (anteil x 150 100))
    | .dritte, .exekution => if arbeitsrecht then some (.fest 0) else basis.map (fun x => .fest (anteil x 200 100))
    | _, _ => if arbeitsrecht then some (.fest 0) else basis.map .fest

/-- Anm 2 letzter Satz: Beim Rückzug in erster Instanz sind bereits entrichtete Mehrbeträge zurückzuzahlen. -/
def mehrbetragZurueck (i : Instanz) (rueckzugVorBewilligung : Bool) : Bool := (i == .erste) && rueckzugVorBewilligung

/-- Anm 3 und 5: Wird im Exekutionsverfahren eine bücherliche Eintragung beantragt (auch Pfandrecht im Rang der Anmerkung der
    Versteigerung), kommt die Eintragungsgebühr nach TP 9 lit b zur Gebühr `tp4Gebuehr` dazu. -/
def mitEintragung (tp4Gebuehr : Nat) (e : TarifGrundbuch.Eintragung) (eintragungsWert : Nat)
    (befreit : Option TarifGrundbuch.Anm12) (tag : Datum) : Option Nat :=
  (TarifGrundbuch.eintragungsgebuehr e eintragungsWert befreit tag).map (tp4Gebuehr + ·)

theorem ggg32_tp4_rueckzug_haelfte (w : Nat) (tag : Datum) (h : Datum.lt tag beginn = false) :
    tp4 .erste .exekution ⟨false, false, false⟩ true false w tag
      = (grundgebuehr w tag).map (fun x => .fest (x / 2)) := by
  simp [tp4, h]

theorem ggg32_tp4_eintragung_zusaetzlich (g : Nat) (tag : Datum) (h : Datum.lt tag beginn = false) :
    mitEintragung g .pfandrecht 10000000 none tag = some (g + 120000) := by
  simp [mitEintragung, TarifGrundbuch.eintragungsgebuehr, h, Eintragungsgebuehr.pfandrecht, anteil]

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
example : tp4 .erste .exekution ⟨false, false, false⟩ false false 100000 ⟨2026, 12, 24⟩ = some (.fest 10400) := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ false false 100000 ⟨2026, 12, 24⟩ = some (.fest 15600) := by decide
example : tp4 .dritte .exekution ⟨false, false, false⟩ false false 100000 ⟨2026, 12, 24⟩ = some (.fest 20800) := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ false false 100 ⟨2026, 12, 24⟩ = some (.fest 5400) := by decide
example : tp4 .erste .exekution ⟨false, false, false⟩ true false 100000 ⟨2026, 12, 24⟩ = some (.fest 5200) := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ true false 100000 ⟨2026, 12, 24⟩ = some (.fest 15600) := by decide
example : tp4 .zweite .exekution ⟨false, false, false⟩ false true 100000 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
example : tp4 .erste .exekution ⟨false, false, false⟩ false true 100000 ⟨2026, 12, 24⟩ = some (.fest 10400) := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 12, 24⟩ = some (.fest 1900) := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 12, 24⟩ = some (.fest 4000) := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 12, 24⟩ = some (.fest 6000) := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2024, 1, 1⟩ = some (.fest 1500) := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some (.fest 3800) := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2024, 1, 1⟩ = some (.fest 4600) := by decide
example : tp4 .erste .exekution ⟨false, false, false⟩ false false 0 ⟨2023, 7, 31⟩ = none := by decide
example : tp4 .erste .exekution ⟨true, false, false⟩ false false 250000 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
example : tp4 .erste .exekution ⟨true, false, false⟩ false false 250001 ⟨2026, 12, 24⟩ = some (.fest 13000) := by decide
example : tp4 .zweite .exekution ⟨false, true, false⟩ false false 250001 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
example : tp4 .dritte .exekution ⟨false, false, true⟩ false false 250001 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide

example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ true false 0 ⟨2026, 12, 24⟩ = some (.offen 950 1900) := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ true false 0 ⟨2026, 12, 24⟩ .ja = some (.fest 950) := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ true false 0 ⟨2026, 12, 24⟩ .nein = some (.fest 1900) := by decide
example : tp4 .erste .vollstreckungstitel ⟨true, false, false⟩ false false 100 ⟨2026, 12, 24⟩ = some (.offen 0 1900) := by decide
example : tp4 .zweite .vollstreckungstitel ⟨true, false, false⟩ false false 100 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
example : mehrbetragZurueck .erste true = true := by decide
example : mehrbetragZurueck .zweite true = false := by decide
example : mehrbetragZurueck .erste false = false := by decide
example : vollzugsgebuehrBefreit ⟨false, true, false⟩ = true := by decide
example : vollzugsgebuehrBefreit ⟨true, false, true⟩ = false := by decide
example : mitEintragung 10400 .pfandrecht 10000000 none ⟨2026, 12, 24⟩ = some 130400 := by decide
example : mitEintragung 10400 .pfandrecht 10000000 none ⟨2023, 7, 31⟩ = none := by decide

/-! ### Grenzfälle -/

example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2023, 8, 1⟩ = some (.fest 1500) := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some (.fest 1800) := by decide
example : tp4 .erste .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 8, 1⟩ = some (.fest 1900) := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2023, 8, 1⟩ = some (.fest 3100) := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some (.fest 3800) := by decide
example : tp4 .zweite .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 8, 1⟩ = some (.fest 4000) := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2023, 8, 1⟩ = some (.fest 4600) := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2025, 4, 1⟩ = some (.fest 5700) := by decide
example : tp4 .dritte .vollstreckungstitel ⟨false, false, false⟩ false false 0 ⟨2026, 8, 1⟩ = some (.fest 6000) := by decide
example : grundgebuehr 7000001 ⟨2023, 8, 1⟩ = some 30100 := by decide
example : grundgebuehr 7000001 ⟨2025, 4, 1⟩ = some 37000 := by decide
example : grundgebuehr 7000001 ⟨2026, 8, 1⟩ = some 39100 := by decide

/-! ### Befreiungen und Arbeitsrecht -/

example : befreit ⟨true, false, false⟩ 250000 = true := by decide
example : befreit ⟨true, false, false⟩ 250001 = false := by decide
example : befreit ⟨false, false, false⟩ 1 = false := by decide
example : befreit ⟨false, true, false⟩ 250001 = true := by decide
example : befreit ⟨false, false, true⟩ 250001 = true := by decide
example : tp4 .zweite .exekution ⟨true, false, false⟩ false false 250000 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
example : tp4 .dritte .exekution ⟨true, false, false⟩ false false 250000 ⟨2026, 12, 24⟩ = some (.fest 0) := by decide
/-- 3 704 Euro über 70 000 Euro ergeben 10,0008 Euro Zuschlag, aufgerundet 11 Euro. -/
example : grundgebuehr 7370400 ⟨2026, 12, 24⟩ = some 40100 := by decide

end AustrianLawLean.GGG.TarifExekution
