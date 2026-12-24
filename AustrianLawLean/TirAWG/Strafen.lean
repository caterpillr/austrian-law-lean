import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Abfallwirtschaftsgesetz: Geldstrafen-Obergrenzen und Versuch (§ 20 Abs 1, 2 und 3)

Fassung: RIS, Landesrecht Tirol, Fassung vom 23. Dezember 2026 (abgefragt über das RIS, Gesamtabfrage und Einzelparagraphen), CC BY 4.0.
Tiroler Abfallwirtschaftsgesetz (`LTI`, Gesetzesnummer `20000390`, LGBl. Nr. 3/2008, zuletzt geändert durch LGBl. Nr. 34/2023). Dokumentnummer von § 20: `LTI40043374`, ab 1. Jänner 2020. Frühere Beträge sind nicht abgefragt; das Modell sagt für Taten vor diesem Tag nichts (`none`).

Zitate:
* **§ 20 Abs 1 Tiroler AWG:** „Wer a) als Abfallsammler (Übernehmer) die der Andienungspflicht nach § 14 Abs. 2 lit. c unterliegenden Abfälle nicht zu der öffentlichen Behandlungsanlage des nach § 5 Abs. 4 lit. b festgelegten Einzugsbereiches verbringt oder b) den Betriebspflichten nach § 16 nicht nachkommt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 36.000,– Euro zu bestrafen.“
* **§ 20 Abs 2 Tiroler AWG (Schluss):** „[…] begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 3.600,– Euro zu bestrafen.“ (lit. a bis f: Pflichten der Grundstückseigentümer, Abfallbesitzer und Müllabfuhr-Regeln)
* **§ 20 Abs 3 Tiroler AWG:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS beim Verwaltungsgerichtshof, beim Verfassungsgerichtshof und bei den Landesverwaltungsgerichten, je Rechtssätze und Entscheidungstexte getrennt. Suchworte ‚Tiroler Abfallwirtschaftsgesetz‘: Verwaltungsgerichtshof 4 Rechtssätze und 76 Texte, Verfassungsgerichtshof 1 und 15, Landesverwaltungsgerichte 155 und 153 (bis auf die unten genannten nicht gelesen). Norm ‚AWG Tir 2008 §20‘: Verwaltungsgerichtshof 2 Rechtssätze und 1 Text, Landesverwaltungsgerichte 2 und 2, Verfassungsgerichtshof 0. Gelesen: VwGH 2012/07/0110 (26. Februar 2015, zu § 20 Abs 1 lit a, Geldstrafe aus einem Rahmen bis 36 000 Euro), LVwG Tirol LVwG-2014/34/3083-3 (15. Dezember 2014, zu § 20 Abs 2 lit b, nennt 3 600 Euro) und LVwG-2017/15/2208-1 (1. Dezember 2017, zu § 20 Abs 2 lit d). Die drei betreffen keinen Versuch.

## Geltungsbeginn

Gelesen: § 22 Abs 1 Inkrafttreten (1. Jänner 2009, §§ 9 und 9a ausgenommen) und Abs 2 (Außerkrafttreten des Gesetzes von 1990). Die RIS-Fassung von § 20 gilt ab 1. Jänner 2020 (Dokument `LTI40043374`). Für Taten vor diesem Tag liefert `hoechstbetragAm` `none`. Frühere Fassungen von § 20 sind nicht abgefragt.

## Befunde

* **Abs 2 lit e gilt nur, wenn keine andere Übertretung vorliegt (`hoechstbetragAm`):** Wer beim Durchsuchen von Müllbehältern den Aufstellungsort verunreinigt, wird nach § 20 nicht bestraft, wenn die Tat auch eine andere Verwaltungsübertretung erfüllt (`tir_lit_e_verdraengt`).
* **Zwei Obergrenzen: 36 000 Euro für Abs 1, 3 600 Euro für Abs 2 (`hoechstbetrag`):** Der Betrag von Abs 1 ist zehnmal so hoch wie der von Abs 2 (`tir_hoechstbetrag_verhaeltnis`, ausgewiesen: ein Vergleich der Konstanten).
* **Der Versuch hat keinen eigenen Rahmen (`versuchHoechstbetrag`):** § 20 Abs 3 macht den Versuch strafbar, nennt aber keinen Betrag. Das Modell nimmt an, dass der Rahmen des vollendeten Tatbestands gilt (Lesart); der Text sagt das nicht ausdrücklich.
* **Nur „bis zu“, kein Mindestbetrag (`imRahmen`):** Im Modell liegt ein Betrag bis zur Obergrenze im Rahmen, ein höherer nicht; an den Grenzen geprüft (`tir_strafe_grenze`).
* **Modelliert ab dem 1. Jänner 2020 (`hoechstbetragAm`):** Für frühere Taten ist das Ergebnis `none`.

**Annahmen (Lesarten):** (1) Der Tatbestand (Abs 1 lit a und b, Abs 2 lit a bis f) ist eine Tatfrage; das Modell nimmt den Absatz als Eingabe. (2) Die Tat zählt nach dem Tag der Begehung. (3) Der Versuchsrahmen ist der des vollendeten Tatbestands (Lesart).

## Nicht modelliert

Die einzelnen Tatbestände des § 20 Abs 1 lit a und b und des Abs 2 lit a bis f, der Tatort (Abs 4, Abs 5), die Zuweisung der Geldstrafen an das Land Tirol (Abs 6), der Auftrag nach Abs 7 (Beseitigung des Zustands, soweit möglich), die Frage, ob die andere Verwaltungsübertretung bei Abs 2 lit e vorliegt (Eingabe), die Bemessung innerhalb des Rahmens (§ 19 VStG) und der Geltungsbereich des Gesetzes (§ 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 Abs 1, 2 und 3 Tiroler AWG | `hoechstbetrag`, `versuchHoechstbetrag`, `hoechstbetragAm`

namespace AustrianLawLean.TirAWG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Absätze des § 20 mit einer Geldstrafe. -/
inductive Absatz where
  | abs1
  | abs2
  /-- § 20 Abs 2 lit e: Verunreinigung beim Durchsuchen von Müllbehältern, nur wenn keine andere Verwaltungsübertretung vorliegt. -/
  | abs2litE
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und 2: die Obergrenze der Geldstrafe in Euro, je Absatz. -/
def hoechstbetrag : Absatz → Nat
  | .abs1 => 36000
  | .abs2 => 3600
  | .abs2litE => 3600

/-- § 20 Abs 3: Der Versuch hat, nach der hier gewählten Lesart, den Rahmen des vollendeten Tatbestands. -/
def versuchHoechstbetrag (a : Absatz) : Nat :=
  hoechstbetrag a

/-- Die Fassung von § 20 gilt ab dem 1. Jänner 2020. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2020, 1, 1⟩ stichtag

/-- Was § 20 für eine Tat vorsieht. -/
inductive Ergebnis where
  | hoechstens (euro : Nat)
  /-- § 20 Abs 2 lit e: Die Tat erfüllt eine andere Verwaltungsübertretung; § 20 bestraft sie nicht. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- Die Folge für eine Tat, begangen am Stichtag; `andereUebertretung` (nur für Abs 2 lit e von Bedeutung): die Tat erfüllt den Tatbestand
    einer anderen Verwaltungsübertretung. `none`, wo die Fassung nicht gerechnet ist. -/
def hoechstbetragAm (stichtag : Datum) (a : Absatz) (andereUebertretung : Bool) : Option Ergebnis :=
  if !fassungGilt stichtag then none
  else if a = .abs2litE && andereUebertretung then some .verdraengt
  else some (.hoechstens (hoechstbetrag a))

/-- Ein Betrag liegt im Rahmen des Absatzes, wenn er die Obergrenze nicht übersteigt. -/
def imRahmen (a : Absatz) (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechstbetrag a)

/-! ## Beträge -/

theorem tir_hoechstbetrag_werte : hoechstbetrag .abs1 = 36000 ∧ hoechstbetrag .abs2 = 3600 := by
  decide

/-- Abs 1 ist zehnmal so hoch wie Abs 2. -/
theorem tir_hoechstbetrag_verhaeltnis : hoechstbetrag .abs1 = 10 * hoechstbetrag .abs2 := by
  decide

/-! ## Grenzen (kleinste Einheit: 1 Euro) -/

theorem tir_strafe_grenze :
    imRahmen .abs1 36000 = true ∧ imRahmen .abs1 36001 = false ∧
      imRahmen .abs2 3600 = true ∧ imRahmen .abs2 3601 = false := by
  decide

/-- Ausgewiesen (entfaltet nur die Definition): der Versuch hat im Modell den Rahmen der vollendeten Tat. -/
theorem versuch_gleicher_rahmen (a : Absatz) : versuchHoechstbetrag a = hoechstbetrag a := by
  rfl

/-- Nicht-Leerheit: ein Betrag von einem Euro liegt in jedem Rahmen. -/
example : ∀ a : Absatz, imRahmen a 1 = true := by
  intro a
  cases a <;> decide

/-! ## Fassung -/

theorem tir_betrag_vor_fassung :
    hoechstbetragAm ⟨2019, 12, 31⟩ .abs1 false = none ∧
      hoechstbetragAm ⟨2020, 1, 1⟩ .abs1 false = some (.hoechstens 36000) := by
  decide

/-- Abs 2 lit e tritt zurück, wenn die Tat eine andere Übertretung erfüllt; bei den anderen Tatbeständen ändert die Eingabe nichts. -/
theorem tir_lit_e_verdraengt :
    hoechstbetragAm ⟨2026, 1, 1⟩ .abs2litE true = some .verdraengt ∧
      hoechstbetragAm ⟨2026, 1, 1⟩ .abs2litE false = some (.hoechstens 3600) ∧
      hoechstbetragAm ⟨2026, 1, 1⟩ .abs2 true = some (.hoechstens 3600) ∧
      hoechstbetragAm ⟨2026, 1, 1⟩ .abs1 true = some (.hoechstens 36000) := by
  decide

end AustrianLawLean.TirAWG.Strafen
