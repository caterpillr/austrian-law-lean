import AustrianLawLean.Grundlagen.Datum

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Dienstzulagen für Leitung und Integrationsgruppen in der Kinderbetreuung (§§ 107, 108)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
18. Dezember 2026. Fassung: § 107 `LTI40053714`, § 108 `LTI40053715` (beide seit 1. Juli 2026). Frühere Fassungen (nur zum
Vergleich gelesen): § 107 `LTI40051666`, § 108 `LTI40051667` (1. Jänner 2025 bis 30. Juni 2026, andere Beträge).

**§ 107 G-VBG:** Abs 1 „Für die Besorgung von Leitungsaufgaben nach § 30 Abs. 1 des Kinderbildungs- und
Kinderbetreuungsgesetzes gebührt eine Dienstzulage.“ Abs 5 „die mindestens während eines Monats ununterbrochen
vertretungsweise Leitungsaufgaben besorgen, gebührt ab dem 31. Kalendertag der Vertretung pro Kalendertag 1/30 der
Dienstzulage nach Abs. 3 bzw. 4.“

**§ 108 G-VBG:** Abs 1 „die Integrationsgruppen im Sinn des § 2 Abs. 6 des Tiroler Kinderbildungs- und
Kinderbetreuungsgesetzes betreuen und die besonderen Anstellungserfordernisse nach § 31 Abs. 1 lit. d oder e des Tiroler
Kinderbildungs- und Kinderbetreuungsgesetzes erfüllen, gebührt eine Dienstzulage.“

Die Beträge der Tabellen in § 107 Abs 3 und 4 und § 108 Abs 2 und 3 sind hier als Cent-Werte übernommen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 29. Dezember 2026 in den Rechtssätzen der Justiz zur Norm ‚G-VBG Tir 2012‘ für §§ 107 und 108: keine Treffer.

## Geltungsbeginn

Die Beträge gelten seit 1. Juli 2026. Für frühere Monate galten andere Beträge; die Funktionen geben dort `none`. Die
Beträge wurden bisher fast jedes Jahr geändert. Eine Kundmachung der Beträge ab 2027 steht nicht im RIS (abgefragt am
29. Dezember 2026, Fassung zum 2. Jänner 2027 gleichlautend): Ab 1. Jänner 2027 geben die Funktionen ebenfalls `none`.
Nachgesehen am 1. Jänner 2027: Tiroler LGBl. bis Nr. 113/2026, seit 1. Juni 2026 nur LGBl. Nr. 66/2026 (Dienstrechts-Novelle
2026, Beträge ab 1. Juli 2026) zum G-VBG; das RIS zeigt am 1. Jänner 2027 dieselben Tabellen. Eine Kundmachung von
Beträgen für 2027 gibt es nicht; ob eine rückwirkende folgt, ist offen, daher bleibt es bei `none`.

## Befunde

* **Eine Leitungsvertretung bringt erst ab dem 31. Tag Geld (`vertretung_bis_tag_dreissig`):** Die ersten 30 Kalendertage
  bleiben ohne Dienstzulage; bei 60 Tagen sind es 30 Dreißigstel, also eine volle Monatszulage.
* **Die höher eingestufte Gruppe ki1 erhält in jeder Stufe mehr als ki2 (`ki1_mehr`, `integration_ki1_mehr`).**

## Nicht modelliert

* Die Einstufung in die Entlohnungsgruppen ki1 und ki2 und die Stufe: Eingaben.
* Ob die Anstellungserfordernisse nach § 31 Abs 1 lit d oder e des Tiroler Kinderbildungs- und
  Kinderbetreuungsgesetzes erfüllt sind und eine Integrationsgruppe im Sinn des § 2 Abs 6 betreut wird: Tatsachen.
* Teilzeit: Die Beträge sind die vollen Tabellenwerte. Ob die Zulagen bei Teilbeschäftigung nach § 49 (mit § 37)
  anteilig gebühren, rechnet das Modell nicht.
-/

-- Modultabelle: §§ 107, 108 G-VBG 2012 Tirol: Dienstzulagen für Leitung und Integrationsgruppen | `vertretung_bis_tag_dreissig`, `leitung_monoton_gruppe`

namespace AustrianLawLean.TirGVBG.Kinderbetreuungszulagen

open AustrianLawLean.Grundlagen

/-- Die Entlohnungsgruppen der pädagogischen Fachkräfte. -/
inductive Gruppe where
  | ki1
  | ki2
  deriving DecidableEq, Repr

/-- § 107 Abs 2: die Dienstzulagengruppe nach der Zahl der geleiteten Kinderbetreuungsgruppen; ohne Gruppe keine.
    @key 20000488/p107/abs2 -/
def dienstzulagengruppe (gruppen : Nat) : Option Nat :=
  if gruppen == 0 then none else some (7 - min gruppen 6)

/-- Der Spaltenindex nach der Entlohnungsstufe: 1 bis 10, 11 bis 15, ab 16. -/
def spalte (stufe : Nat) : Nat := if stufe ≤ 10 then 0 else if stufe ≤ 15 then 1 else 2

/-- § 107 Abs 3: Zeilen für die Dienstzulagengruppen 1 bis 6, Spalten nach `spalte`, in Cent.
    @key 20000488/p107/abs3 -/
def tabelleKi1 : List (List Nat) :=
  [[51430, 54960, 59190], [46990, 49850, 53430], [42930, 45220, 48240], [33880, 35880, 38440], [25770, 27420, 29080],
    [16180, 17240, 18590]]

/-- § 107 Abs 4: dieselbe Tabelle für ki2.
    @key 20000488/p107/abs4 -/
def tabelleKi2 : List (List Nat) :=
  [[43470, 45880, 48860], [39180, 41580, 44580], [35800, 37710, 40270], [28270, 29940, 32050], [21510, 22870, 24250],
    [13470, 14380, 15520]]

/-- § 107 Abs 1, 3 und 4: die monatliche Dienstzulage für Leitungsaufgaben in Cent; ohne Gruppe `none`. Die Stufe 0 gibt es
    nicht: `none`. `stichtag` ist ein Tag des Monats, für den die Zulage gebührt; vor Juli 2026 und ab 2027: `none` (die
    Beträge sind jene des Jahres 2026).
    @key 20000488/p107/abs1 -/
def leitungCent (stichtag : Datum) (g : Gruppe) (gruppen stufe : Nat) : Option Nat :=
  if stufe == 0 || Datum.lt stichtag ⟨2026, 7, 1⟩ || Datum.le ⟨2027, 1, 1⟩ stichtag then none
  else (dienstzulagengruppe gruppen).bind fun d =>
    (((match g with | .ki1 => tabelleKi1 | .ki2 => tabelleKi2)[d - 1]?).bind fun z => z[spalte stufe]?)

/-- § 107 Abs 5: die bezahlten Kalendertage bei `tage` Tagen ununterbrochener Vertretung: ab dem 31. Tag. Ein Monat ist
    dann jedenfalls erreicht (31 Tage ab jedem Tag umfassen einen Kalendermonat).
    @key 20000488/p107/abs5 -/
def vertretungTage (tage : Nat) : Nat := tage - 30

/-- § 107 Abs 5: die Zulage für die Vertretung: je bezahltem Tag ein Dreißigstel der Dienstzulage, ohne Rundung. -/
def vertretungCent (monatlich tage : Nat) : Rat := (vertretungTage tage * monatlich : Rat) / 30

/-- § 108 Abs 2 und 3: die Zulage für die Betreuung von Integrationsgruppen in Cent; Stufen 1 bis 5, 6 bis 11, ab 12.
    `none` vor Juli 2026 und ab 2027 (die Beträge sind jene des Jahres 2026), ebenso wenn die Voraussetzungen des Abs 1 nicht
    erfüllt sind oder die Stufe 0 ist.
    @key 20000488/p108/abs1
    @key 20000488/p108/abs2
    @key 20000488/p108/abs3 -/
def integrationCent (stichtag : Datum) (g : Gruppe) (betreutIntegrationsgruppe erfordernisse : Bool) (stufe : Nat) :
    Option Nat :=
  if !betreutIntegrationsgruppe || !erfordernisse || stufe == 0 || Datum.lt stichtag ⟨2026, 7, 1⟩ || Datum.le ⟨2027, 1, 1⟩ stichtag then none
  else
    let (a, b, c) := match g with | .ki1 => (16370, 22960, 32670) | .ki2 => (13780, 19330, 27440)
    some (if stufe ≤ 5 then a else if stufe ≤ 11 then b else c)

/-! ## Sätze -/

/-- Ein Monat, in dem die modellierten Beträge gelten. -/
def stand : Datum := ⟨2026, 9, 1⟩

/-- § 107 Abs 2: Sechs oder mehr Gruppen sind Dienstzulagengruppe 1, eine einzige Gruppe 6. -/
theorem dienstzulagengruppe_faelle :
    dienstzulagengruppe 1 = some 6 ∧ dienstzulagengruppe 6 = some 1 ∧ dienstzulagengruppe 9 = some 1 ∧
      dienstzulagengruppe 0 = none := by decide

/-- § 107 Abs 5: Bis zum 30. Tag nichts, ab dem 31. Tag je Tag ein Dreißigstel. -/
theorem vertretung_bis_tag_dreissig (m n : Nat) (h : n ≤ 30) : vertretungCent m n = 0 := by
  have : vertretungTage n = 0 := by unfold vertretungTage; omega
  simp [vertretungCent, this, Rat.div_def, Rat.zero_mul]

example : vertretungCent 51430 30 = 0 := vertretung_bis_tag_dreissig 51430 30 (by decide)
example : vertretungCent 30000 31 = 1000 ∧ vertretungCent 30000 60 = 30000 := by decide +kernel

/-- § 107 Abs 3 und 4: Mehr geleitete Gruppen bringen in jeder Stufe und Entlohnungsgruppe nie weniger. -/
theorem leitung_monoton_gruppe (g : Gruppe) (s : Nat) (hs : 1 ≤ s) (n : Nat) (h1 : 1 ≤ n) (h2 : n ≤ 5) :
    (leitungCent stand g n s).getD 0 ≤ (leitungCent stand g (n + 1) s).getD 0 := by
  have h0 : (s == 0) = false := by simp; omega
  have : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 := by omega
  have hsp : spalte s = 0 ∨ spalte s = 1 ∨ spalte s = 2 := by
    unfold spalte; split
    · exact .inl rfl
    · split
      · exact .inr (.inl rfl)
      · exact .inr (.inr rfl)
  have hd : Datum.lt stand ⟨2026, 7, 1⟩ = false := by decide
  have he : Datum.le ⟨2027, 1, 1⟩ stand = false := by decide
  unfold leitungCent
  simp only [h0, hd, he, Bool.or_self, Bool.false_eq_true, ite_false]
  rcases this with rfl | rfl | rfl | rfl | rfl <;> rcases hsp with h | h | h <;> rw [h] <;> cases g <;> decide

example : (leitungCent stand .ki2 2 12).getD 0 ≤ (leitungCent stand .ki2 3 12).getD 0 :=
  leitung_monoton_gruppe .ki2 12 (by decide) 2 (by decide) (by decide)

/-- § 107: Die Spalten: Stufe 10 und 11, 15 und 16 sind die Grenzen. -/
theorem spalten_grenzen :
    leitungCent stand .ki1 6 10 = some 51430 ∧ leitungCent stand .ki1 6 11 = some 54960 ∧ leitungCent stand .ki1 6 15 = some 54960 ∧
      leitungCent stand .ki1 6 16 = some 59190 ∧ leitungCent stand .ki2 1 1 = some 13470 ∧ leitungCent stand .ki2 0 1 = none ∧
      leitungCent stand .ki1 1 0 = none := by decide

/-- § 107 Abs 3 und 4: In jeder Stufe und Dienstzulagengruppe liegt ki1 über ki2. -/
theorem ki1_mehr (n s : Nat) (h1 : 1 ≤ n) (h2 : n ≤ 6) (hs : 1 ≤ s) :
    (leitungCent stand .ki2 n s).getD 0 < (leitungCent stand .ki1 n s).getD 0 := by
  have h0 : (s == 0) = false := by simp; omega
  have : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 := by omega
  have hsp : spalte s = 0 ∨ spalte s = 1 ∨ spalte s = 2 := by
    unfold spalte; split
    · exact .inl rfl
    · split
      · exact .inr (.inl rfl)
      · exact .inr (.inr rfl)
  have hd : Datum.lt stand ⟨2026, 7, 1⟩ = false := by decide
  have he : Datum.le ⟨2027, 1, 1⟩ stand = false := by decide
  unfold leitungCent
  simp only [h0, hd, he, Bool.or_self, Bool.false_eq_true, ite_false]
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl <;> rcases hsp with h | h | h <;> rw [h] <;> decide

example : (leitungCent stand .ki2 4 17).getD 0 < (leitungCent stand .ki1 4 17).getD 0 :=
  ki1_mehr 4 17 (by decide) (by decide) (by decide)

/-- §§ 107 und 108: Die Beträge gelten ab Juli 2026; für Juni 2026 und ab Jänner 2027 rechnet das Modell nicht. -/
theorem betraege_ab_juli_2026 :
    leitungCent ⟨2026, 7, 1⟩ .ki1 1 1 = some 16180 ∧ leitungCent ⟨2026, 6, 30⟩ .ki1 1 1 = none ∧
      integrationCent ⟨2026, 7, 1⟩ .ki2 true true 1 = some 13780 ∧ integrationCent ⟨2026, 6, 30⟩ .ki2 true true 1 = none ∧
      leitungCent ⟨2026, 12, 31⟩ .ki1 1 1 = some 16180 ∧ leitungCent ⟨2027, 1, 1⟩ .ki1 1 1 = none ∧
      integrationCent ⟨2026, 12, 31⟩ .ki2 true true 1 = some 13780 ∧ integrationCent ⟨2027, 1, 1⟩ .ki2 true true 1 = none := by
  decide

/-- § 108 Abs 2 und 3: die Grenzen der Stufengruppen. -/
theorem integrationszulage_grenzen :
    integrationCent stand .ki1 true true 5 = some 16370 ∧ integrationCent stand .ki1 true true 6 = some 22960 ∧
      integrationCent stand .ki1 true true 11 = some 22960 ∧ integrationCent stand .ki1 true true 12 = some 32670 ∧
      integrationCent stand .ki2 true true 12 = some 27440 ∧ integrationCent stand .ki1 true false 12 = none ∧
      integrationCent stand .ki1 false true 12 = none ∧ integrationCent stand .ki2 true true 6 = some 19330 := by decide

/-- § 108: ki1 liegt in jeder Stufe über ki2. -/
theorem integration_ki1_mehr (s : Nat) (hs : 1 ≤ s) :
    (integrationCent stand .ki2 true true s).getD 0 < (integrationCent stand .ki1 true true s).getD 0 := by
  have h0 : (s == 0) = false := by simp; omega
  have hd : Datum.lt stand ⟨2026, 7, 1⟩ = false := by decide
  have he : Datum.le ⟨2027, 1, 1⟩ stand = false := by decide
  unfold integrationCent
  simp only [h0, hd, he, Bool.not_true, Bool.or_self, Bool.false_eq_true, ite_false, Option.getD_some]
  split
  · decide
  · split <;> decide

example : (integrationCent stand .ki2 true true 9).getD 0 < (integrationCent stand .ki1 true true 9).getD 0 :=
  integration_ki1_mehr 9 (by decide)

end AustrianLawLean.TirGVBG.Kinderbetreuungszulagen
