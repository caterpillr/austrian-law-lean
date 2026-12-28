import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Sanitätergesetz: Strafbestimmungen (§ 53) und Strafrahmen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer 20001744, Fassung vom 28. Dezember 2026
(Abruf 28. 12. 2026). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 53 Abs 1** (`NOR40027494`): „Wer 1. eine unter dieses Bundesgesetz fallende Tätigkeit ausübt, ohne hiezu berechtigt zu sein, oder
  jemanden, der hiezu nicht berechtigt ist, zu einer derartigen Tätigkeit heranzieht oder 2. eine Tätigkeit unter der in diesem Bundesgesetz
  festgelegten Berufs- oder Tätigkeitsbezeichnung ausübt, ohne hiezu berechtigt zu sein oder 3. einer oder mehreren in § 5 Abs. 1 und 3, § 6,
  § 22 Abs. 3, § 23 und § 25 Abs. 2 enthaltenen Anordnungen oder Verboten zuwiderhandelt, begeht, sofern die Tat nicht den Tatbestand einer in
  die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 3 600 Euro
  zu bestrafen. Der Versuch ist strafbar.“
* **§ 53 Abs 2** (`NOR40027494`): „Wer, ohne hiezu berechtigt zu sein, jemanden zur Ausübung einer unter dieses Bundesgesetz fallenden Tätigkeit
  heranzieht, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine
  Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 20 000 Euro zu bestrafen. Der Versuch ist strafbar.“
* **§ 53 Abs 3** (`NOR40027494`): „Sofern aus der Tat (Abs. 1 oder 2) eine schwer wiegende Gefahr für das Leben, die Gesundheit oder die körperliche
  Sicherheit einer anderen Person entstanden ist oder der Täter bereits zweimal wegen der gleichen Tat bestraft worden ist, ist der Täter mit einer
  Geldstrafe bis zu 40 000 Euro zu bestrafen.“
* **§ 53 Abs 4** (`NOR40027494`): „Wer den Anordnungen zuwiderhandelt, die in den auf Grund dieses Bundesgesetzes erlassenen Verordnungen enthalten
  sind, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine
  Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 3 600 Euro zu bestrafen. Der Versuch ist strafbar.“

## Geltungsbeginn

Modelliert ist die Fassung vom 28. Dezember 2026, mit den Beträgen in Euro, wie sie der Wortlaut nennt. Abruf der Fassung vom
1. Jänner 2020: § 53 hat dieselbe Dokumentnummer (`NOR40027494`), also unveränderten Wortlaut. Die Funktion `hoechstbetragAb` gilt für Taten ab dem
Inkrafttreten am 1. Juli 2002 (§ 64 Abs 1 SanG); davor gibt sie `none`. Die Beträge gelten für jede Tat danach.

## Lesarten

* **„Tat (Abs. 1 oder 2)“ in Abs 3** wird auf alle Taten des Absatzes 1 (Z 1 bis 3) und des Absatzes 2 bezogen. Abs 4 wird von
  Abs 3 nicht erfasst (Lesart nach dem Wortlaut „Abs. 1 oder 2“).
* **„bereits zweimal … bestraft“** wird als mindestens zwei frühere Bestrafungen wegen der gleichen Tat gelesen.
* **Überschneidung von Abs 1 Z 1 (zweite Alternative) und Abs 2:** Wer jemanden, der nicht berechtigt ist, zu einer Tätigkeit heranzieht, und
  selbst nicht berechtigt ist, erfüllt beide Tatbestände. Der Text sagt nicht, welcher vorgeht; `hoechstbetragTat` gibt deshalb einen Bereich
  zwischen 3 600 und 20 000 Euro an, statt einen Betrag zu wählen.
* **„schwer wiegende Gefahr“** ist eine Wertung und trägt den Typ `Wertung`; `offen` lässt den Höchstbetrag zwischen dem Grundbetrag und
  40 000 Euro liegen.

## Rechtsprechung

* **LVwG Niederösterreich 16. 11. 2022, LVwG-S-2255/001-2021** (ECLI:AT:LVWGNI:2022:LVwG.S.2255.001.2021, zu § 53 Abs 1): »§ 53 Abs 1
  Z 2 SanitäterG enthält eine spezifische Sanktionsnorm, welche sowohl einen spezifischen Ausschnitt des Bezeichnungsvorbehaltes als auch
  den Berufsvorbehalt schützt«. In dem Fall blieb neben Z 2 kein Raum für eine weitere Bestrafung nach Z 1 (Spruchpunkt I aufgehoben).
  Das Modell rechnet Strafrahmen je Verstoß und nicht das Zusammentreffen mehrerer.
* Abfragen am 28. 12. 2026 unter ‚SanG‘: VwGH 3 Rechtssätze, LVwG 12 Treffer, Justiz (§ 53) 0.

## Befunde

* **Die Abs-4-Verstöße (Verordnungen) bleiben bei 3 600 Euro, auch wenn Abs 3 zutrifft (`verordnung_hoechstens_3600`).** Abs 3 nennt nur
  die Taten nach Abs 1 und 2; wer eine Verordnungsanordnung verletzt, kann nach diesem Gesetz nicht über 3 600 Euro hinaus bestraft werden.
* **Die Obergrenze ist in jedem Fall 40 000 Euro (`hoechstbetrag_hoch_le`).**
* **Bei Überschneidung der Tatbestände bleibt die Lesart offen (`heranziehen_ueberschneidung_bereich`):** Der Bereich zeigt die
  offene Lesart; er wird nicht gewählt.

## Nicht modelliert

* **Zusammentreffen von Abs 1 Z 1 und Z 2:** ob neben Z 2 noch nach Z 1 bestraft wird (LVwG NÖ LVwG-S-2255/001-2021), ist nicht
  modelliert.
* **§ 5 Abs 1 und 3, § 6, § 22 Abs 3, § 23, § 25 Abs 2:** die Pflichten, deren Verletzung nach Z 3 strafbar ist, sind nicht im Modell;
  ein Verstoß wird als Eingabe `anordnungZuwider` geführt.
* **Die Strafbarkeit des Versuchs** wird im Modell nicht gerechnet; der Wortlaut bestätigt sie für alle Absätze.
* **Das Verhältnis zu den gerichtlich strafbaren Handlungen** (Subsidiarität durch „sofern die Tat nicht …“): nicht modelliert; der
  Strafrahmen gilt nur für eine Verwaltungsübertretung.
* **Verwaltungsstrafrecht (VStG):** Verjährung, Strafbemessung, Ersatzfreiheitsstrafe sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SanG.Strafen

open AustrianLawLean.Grundlagen

/-- Die Verstöße des § 53 (Z 1 bis 3 des Abs 1, Abs 2 und Abs 4). -/
inductive Verstoss where
  /-- § 53 Abs 1 Z 1, erste Alternative: Tätigkeit ausüben ohne Berechtigung. -/
  | taetigkeitOhneBerechtigung
  /-- § 53 Abs 1 Z 1, zweite Alternative: jemanden heranziehen, der nicht berechtigt ist. -/
  | heranziehenUnberechtigter
  /-- § 53 Abs 1 Z 2: Berufs- oder Tätigkeitsbezeichnung ohne Berechtigung. -/
  | bezeichnungOhneBerechtigung
  /-- § 53 Abs 1 Z 3: Anordnung oder Verbot nach § 5 Abs 1 und 3, § 6, § 22 Abs 3, § 23 oder § 25 Abs 2 zuwider. -/
  | anordnungZuwider
  /-- § 53 Abs 2: ohne Berechtigung jemanden zur Ausübung heranziehen. -/
  | heranziehenDurchUnberechtigten
  /-- § 53 Abs 4: Anordnung einer Verordnung zuwider. -/
  | verordnungZuwider
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen, die der Strafrahmen braucht. Keine Voreinstellungen: alle Felder sind Pflicht. -/
structure Umstaende where
  /-- Wertung: schwer wiegende Gefahr für Leben, Gesundheit oder körperliche Sicherheit einer anderen Person entstanden. -/
  schwerGefahr : Wertung.Wertung
  /-- Zahl der früheren Bestrafungen wegen der gleichen Tat. -/
  vorstrafen : Nat
  /-- Tatsache: der Täter ist selbst nicht berechtigt (Tatbestand des Abs 2). -/
  zieherUnberechtigt : Bool

/-- Ein Bereich möglicher Höchstbeträge in Euro: `niedrig` bis `hoch`. Gleiche Werte heißen: eindeutig. -/
structure Rahmen where
  niedrig : Nat
  hoch : Nat
  deriving DecidableEq, Repr

/-- Der Strafrahmen vor der Erhöhung nach Abs 3 (Abs 1, 2 und 4). -/
def basisRahmen : Verstoss → Umstaende → Rahmen
  | .heranziehenUnberechtigter, u =>
      if u.zieherUnberechtigt then ⟨3600, 20000⟩ else ⟨3600, 3600⟩
  | .heranziehenDurchUnberechtigten, _ => ⟨20000, 20000⟩
  | _, _ => ⟨3600, 3600⟩

/-- Höchstbetrag nach § 53 Abs 1 bis 4 einschließlich der Erhöhung nach Abs 3. -/
def hoechstbetragTat (v : Verstoss) (u : Umstaende) : Rahmen :=
  if v = .verordnungZuwider then basisRahmen v u
  else if 2 ≤ u.vorstrafen then ⟨40000, 40000⟩
  else match u.schwerGefahr with
    | .ja => ⟨40000, 40000⟩
    | .nein => basisRahmen v u
    | .offen => ⟨(basisRahmen v u).niedrig, 40000⟩

/-- Inkrafttreten des Sanitätergesetzes: 1. Juli 2002 (§ 64 Abs 1 SanG). Für Taten davor galt dieses Gesetz nicht (früheres
Recht, nicht modelliert). -/
def inkrafttreten : Datum := ⟨2002, 7, 1⟩

/-- Strafrahmen nach § 53, wenn die Tatsachen zum Verstoß passen. `none`: der Verstoß nach Abs 2 setzt einen unberechtigten
Heranziehenden voraus; ist das nach den Tatsachen nicht so, liegt dieser Tatbestand nicht vor, und das Modell nennt keinen
Strafrahmen für ihn. Kein Betrag wird dann erfunden. -/
def hoechstbetrag (v : Verstoss) (u : Umstaende) : Option Rahmen :=
  if v = .heranziehenDurchUnberechtigten ∧ u.zieherUnberechtigt = false then none
  else some (hoechstbetragTat v u)

/-- Strafrahmen nur für Taten ab dem Inkrafttreten (Tatag am 1. Juli 2002 oder später); davor `none` (offen), kein Betrag. -/
def hoechstbetragAb (tatag : Datum) (v : Verstoss) (u : Umstaende) : Option Rahmen :=
  if Datum.lt tatag inkrafttreten then none else hoechstbetrag v u

/-! ## Beispiele: jeder Ausgang erreicht -/

/-- Ohne Vorstrafen und ohne Gefahr: 3 600 Euro. -/
example : hoechstbetragTat .taetigkeitOhneBerechtigung ⟨.nein, 0, false⟩ = ⟨3600, 3600⟩ := by decide

/-- Heranziehen durch einen Unberechtigten: 20 000 Euro. -/
example : hoechstbetragTat .heranziehenDurchUnberechtigten ⟨.nein, 0, true⟩ = ⟨20000, 20000⟩ := by decide

/-- Zwei frühere Bestrafungen wegen der gleichen Tat: 40 000 Euro, auch bei Abs 1 Z 1. -/
example : hoechstbetragTat .taetigkeitOhneBerechtigung ⟨.nein, 2, false⟩ = ⟨40000, 40000⟩ := by decide

/-- Eine Vorstrafe reicht nicht: der Höchstbetrag bleibt bei 3 600 Euro. -/
example : hoechstbetragTat .taetigkeitOhneBerechtigung ⟨.nein, 1, false⟩ = ⟨3600, 3600⟩ := by decide

/-- Schwer wiegende Gefahr, nach Wertung ja: 40 000 Euro. -/
example : hoechstbetragTat .bezeichnungOhneBerechtigung ⟨.ja, 0, false⟩ = ⟨40000, 40000⟩ := by decide

/-- Schwer wiegende Gefahr offen: der Bereich reicht von 3 600 bis 40 000 Euro. -/
example : hoechstbetragTat .anordnungZuwider ⟨.offen, 0, false⟩ = ⟨3600, 40000⟩ := by decide

/-- Überschneidung: Heranziehen eines Unberechtigten durch einen Unberechtigten ist ein Bereich, keine Wahl. -/
example : hoechstbetragTat .heranziehenUnberechtigter ⟨.nein, 0, true⟩ = ⟨3600, 20000⟩ := by decide

/-- Verordnungsverstoß mit zwei Vorstrafen bleibt bei 3 600 Euro. -/
example : hoechstbetragTat .verordnungZuwider ⟨.ja, 2, true⟩ = ⟨3600, 3600⟩ := by decide

/-- Inkonsistente Eingabe: Abs 2 ohne unberechtigten Heranziehenden ergibt keinen Strafrahmen (`none`). -/
example : hoechstbetrag .heranziehenDurchUnberechtigten ⟨.nein, 0, false⟩ = none := by decide

/-- Konsistente Eingabe: Abs 2 mit unberechtigtem Heranziehenden ergibt 20 000 Euro. -/
example : hoechstbetrag .heranziehenDurchUnberechtigten ⟨.nein, 0, true⟩ = some ⟨20000, 20000⟩ := by decide

/-! ## Grenzen -/

/-- Grenze der Vorstrafen: eine (nicht genug), zwei (genug). -/
theorem vorstrafen_grenze :
    (hoechstbetragTat .anordnungZuwider ⟨.nein, 1, false⟩).hoch = 3600 ∧
      (hoechstbetragTat .anordnungZuwider ⟨.nein, 2, false⟩).hoch = 40000 := by
  decide

/-! ## Sätze -/

/-- Der Grundbetrag des Strafrahmens ist nie über 40 000 Euro. -/
theorem basisRahmen_hoch_le (v : Verstoss) (u : Umstaende) : (basisRahmen v u).hoch ≤ 40000 := by
  cases v
  · simp [basisRahmen]
  · unfold basisRahmen
    split <;> simp
  · simp [basisRahmen]
  · simp [basisRahmen]
  · simp [basisRahmen]
  · simp [basisRahmen]

/-- Die Obergrenze aller Strafrahmen ist 40 000 Euro (§ 53 Abs 3). -/
theorem hoechstbetrag_hoch_le (v : Verstoss) (u : Umstaende) :
    (hoechstbetragTat v u).hoch ≤ 40000 := by
  unfold hoechstbetragTat
  repeat' split
  all_goals first | exact basisRahmen_hoch_le v u | simp

/-- Abs 4 (Verordnungen) wird durch die Erhöhung des Abs 3 nicht erreicht: der Höchstbetrag bleibt 3 600 Euro. -/
theorem verordnung_hoechstens_3600 (u : Umstaende) :
    (hoechstbetragTat .verordnungZuwider u).hoch = 3600 := by
  simp [hoechstbetragTat, basisRahmen]

/-- Überschneidung: Ist der Täter selbst unberechtigt, ohne Vorstrafen und ohne Gefahr, ist der Bereich
3 600 bis 20 000 Euro (Lesart: Abs 1 Z 1 und Abs 2 treffen beide zu). -/
theorem heranziehen_ueberschneidung_bereich (u : Umstaende) (h : u.zieherUnberechtigt = true)
    (hv : u.vorstrafen < 2) (hg : u.schwerGefahr = .nein) :
    hoechstbetragTat .heranziehenUnberechtigter u = ⟨3600, 20000⟩ := by
  have hv' : ¬ 2 ≤ u.vorstrafen := by omega
  simp [hoechstbetragTat, basisRahmen, h, hv', hg]

/-- Tat am 30. Juni 2002 (vor dem Inkrafttreten): kein Strafrahmen nach diesem Gesetz. -/
example : hoechstbetragAb ⟨2002, 6, 30⟩ .taetigkeitOhneBerechtigung ⟨.nein, 0, false⟩ = none := by decide

/-- Tat am 1. Juli 2002 (ab dem Inkrafttreten): 3 600 Euro. -/
example : hoechstbetragAb ⟨2002, 7, 1⟩ .taetigkeitOhneBerechtigung ⟨.nein, 0, false⟩ = some ⟨3600, 3600⟩ := by decide

end AustrianLawLean.SanG.Strafen
