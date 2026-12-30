import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Biozidproduktegesetz (BGBl. I Nr. 105/2013): Strafbestimmungen (§ 21 in der Fassung 2020)

Fassung: RIS, Bundesrecht, Biozidproduktegesetz (Gesetzesnummer 20008465), geltende Fassung am 30. Dezember 2026.
Fassung: § 21 (`NOR40223603`), § 25 (`NOR40256654`).
§ 21 Abs 1 und 2 in der Fassung BGBl. I Nr. 53/2020 (Dokument `NOR40223603`, ab 18. 7. 2020 nach § 25 Abs 11, der sie
„mit dem der Kundmachung folgenden Tag“ in Kraft setzt). Die frühere Fassung (`NOR40152292`, 1. 9. 2013 bis 17. 7. 2020) ist
hier nicht modelliert: Für Taten davor antwortet das Modell `nichtModelliert`, nie mit den heutigen Beträgen.

Die Tatbestände des § 21 Abs 1 Z 1 bis 20 und die Zuwiderhandlung nach Abs 2 sind Tatfragen. Sie gehen als Wertungen
(`ja`, `nein`, `offen`) in `Tat` ein, nicht als 20 Aufzählungsglieder. Ob eine Handlung unter Z 7 oder Z 10 fällt, ist eine
Rechtsfrage des Einzelfalls und steht im Modell nicht fest.

* **§ 21 Abs 1 (Strafdrohung im Schlussteil):** Verwaltungsübertretung, „mit Geldstrafe von mindestens 500,- Euro bis zu 20 180,- Euro, im
  Wiederholungsfall bis zu 40 360,- Euro“. Die Untergrenze gilt für beide Fälle. Der Schlussteil gilt für alle Ziffern 1 bis 20.
* **§ 21 Abs 1 letzter Satz und Abs 2 letzter Satz:** „Der Versuch ist strafbar.“ Der Rahmen ist für Versuch und Vollendung
  gleich (das Gesetz nennt keinen eigenen); die Eingaben `abs1` und `abs2` erfassen deshalb die vollendete wie die versuchte Tat.
* **§ 21 Abs 2:** Zuwiderhandlung gegen die Biozidprodukteverordnung, das Gesetz, Verordnungen, Bescheide oder sonstige
  Anordnungen, „wenn die Tat nicht bereits nach Abs. 1 strafbar ist“: „Geldstrafe bis zu 5 090,- Euro, im Wiederholungsfall bis zu
  10 180,- Euro“. Keine Untergrenze.
* **§ 21 Abs 3:** Tatort bei Verbringen nach Österreich (nicht modelliert, siehe unten).

Ein Wiederholungsfall ist im Gesetz nicht bestimmt. Die Wertung `wiederholung` ist daher eine Eingabe, die der Rechtsanwender
setzt (eine Lesart des Begriffs wird nicht festgelegt). Beträge in ganzen Cent.

## Geltungsbeginn

`strafrahmen` gibt für eine Tat vor dem 18. Juli 2020 `nichtModelliert` aus. Die frühere Fassung (`NOR40152292`) nennt
dieselben Beträge, hat aber eine eigene Klausel zur gerichtlichen Strafbarkeit und abweichende Ziffern 1 und 20; sie ist nicht
modelliert.

## VStG

* **Gerichtliche Strafbarkeit (§ 22 Abs 1 VStG):** § 21 bestimmt seit der Fassung 2020 nichts Eigenes dazu. Bildet die Tat den
  Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung, ist sie nicht als Verwaltungsübertretung zu
  ahnden (Eingabe `gerichtlichStrafbar`).
* **Mindeststrafe (§ 20 VStG):** Die Untergrenze von 500 Euro ist die des § 21. Sie kann bei beträchtlichem Überwiegen der
  Milderungsgründe oder bei Jugendlichen bis zur Hälfte unterschritten werden; auch ein Absehen nach § 45 Abs 1 Z 4 VStG
  kommt in Betracht. Beides ist nicht modelliert.

## Rechtsprechung

Titelsuche „Biozidproduktegesetz“ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz gefunden. Eine Normsuche zu § 21 ist nicht gelaufen.

## Befunde

* **Strafrahmen nach Tatbestand (`strafrahmen`):** Trifft Abs 1 zu, gilt Untergrenze 500 Euro und Obergrenze 20 180 Euro,
  bei Wiederholung 40 360 Euro. Trifft nur Abs 2 zu, gibt es keine Untergrenze, Obergrenze 5 090 Euro, bei Wiederholung 10 180 Euro.
* **Vorrang des Abs 1:** Ist eine Tat nach Abs 1 strafbar, hängt der Rahmen nicht von Abs 2 ab (`strafrahmen_abs1_vorrang`).
* **Keine Strafe ohne Tatbestand:** Erfüllt die Tat weder Abs 1 noch Abs 2, ist sie nach diesem Paragraphen nicht strafbar
  (`keinTatbestand`). Das heißt nicht, dass die Handlung nach anderem Recht erlaubt ist.

## Nicht modelliert

* Tatort bei Verbringen nach Österreich (§ 21 Abs 3), Anwendung der Biozidprodukteverordnung in der Fassung bei Inkrafttreten (Abs 4).
* Verantwortlichkeit (§ 22), Verfall (§ 19), Verjährung (§ 31 VStG) und Strafbemessung nach VStG sind nicht geprüft.
* Die frühere Fassung von § 21 (vor 18. 7. 2020).
* Die 20 Tatbestände selbst: Ihre Auslegung ist eine Tatfrage im Einzelfall und hier als Eingabe gehalten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 21 Biozidproduktegesetz (Strafrahmen, Wiederholung, Stichtag 18. 7. 2020) | `strafrahmen`

namespace AustrianLawLean.BiozidG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geldstrafe in ganzen Cent: Untergrenze (`none`, wenn das Gesetz keine bestimmt) und Obergrenze. -/
structure Rahmen where
  /-- Untergrenze in Cent; `none` heißt: keine gesetzliche Untergrenze. -/
  untergrenze : Option Nat
  /-- Obergrenze in Cent. -/
  obergrenze : Nat
  deriving DecidableEq, Repr

/-- Eingaben zu einer Tat nach § 21. -/
structure Tat where
  /-- Tag der Tat (grundsätzlich die Fassung zur Tatzeit, § 1 Abs 2 VStG; günstigeres späteres Recht ist hier nicht modelliert). -/
  tatzeit : Datum
  /-- § 21 Abs 1 Z 1 bis 20: die Tat erfüllt einen der Tatbestände (Tatfrage, Eingabe). -/
  abs1 : Wertung
  /-- § 21 Abs 2: Zuwiderhandlung gegen die Biozidprodukteverordnung, das Gesetz, eine Verordnung, einen Bescheid
      oder eine Anordnung (Tatfrage, Eingabe). -/
  abs2 : Wertung
  /-- Wiederholungsfall (Eingabe; das Gesetz bestimmt ihn nicht). -/
  wiederholung : Wertung
  /-- Die Tat bildet (auch) den Tatbestand einer gerichtlich strafbaren Handlung (§ 22 Abs 1 VStG). -/
  gerichtlichStrafbar : Wertung
  deriving Repr

/-- Ergebnis des Strafrahmens. -/
inductive Ergebnis where
  /-- Die Tat ist nach § 21 strafbar, mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Die Tat erfüllt weder Abs 1 noch Abs 2 (nicht: erlaubt). -/
  | keinTatbestand
  /-- Die Tat ist gerichtlich strafbar: nicht als Verwaltungsübertretung zu ahnden (nicht: straflos). -/
  | gerichtsvorrang
  /-- Eine Tatfrage oder der Wiederholungsfall ist offen. -/
  | offen
  /-- Die Tat liegt vor dem 18. 7. 2020: die frühere Fassung ist hier nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Beginn der Fassung nach § 25 Abs 11: der Tag nach der Kundmachung von BGBl. I Nr. 53/2020 (RIS: 18. 7. 2020).

@key 20008465/p25/abs11/satz1
@nicht-modelliert 20008465/p25/abs11/satz2: Außerkrafttreten anderer Bestimmungen.
@nicht-modelliert 20008465/p25/abs1: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs2: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs3: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs4: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs5: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs6: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs7: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs8: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs9: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs10: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs12: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11.
@nicht-modelliert 20008465/p25/abs13: Inkrafttreten anderer Fassungen; für § 21 in der Fassung 2020 gilt Abs 11. -/
def stichtag : Datum := ⟨2020, 7, 18⟩

/-- Der Strafrahmen einer Tat nach § 21 Abs 1 und 2 in der Fassung ab 18. 7. 2020.

@key 20008465/p21/abs1/s1/satz1
@key 20008465/p21/abs2/satz1
@nicht-modelliert 20008465/p21/abs1/satz1: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z1: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z2: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z3: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z4: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z5: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z6: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z7: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z8: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z9: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z10: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z11: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z12: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z13: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z14: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z15: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z16: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z17: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z18: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z19: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/z20: Der Tatbestand selbst ist eine Tatfrage und als Eingabe `abs1` geführt.
@nicht-modelliert 20008465/p21/abs1/s1/satz2: Ändert das Ergebnis nicht: Die Eingaben `abs1` und `abs2` erfassen die vollendete wie die versuchte Tat, und das Gesetz nennt für den Versuch keinen eigenen Rahmen.
@nicht-modelliert 20008465/p21/abs2/satz2: Ändert das Ergebnis nicht: Die Eingaben `abs1` und `abs2` erfassen die vollendete wie die versuchte Tat, und das Gesetz nennt für den Versuch keinen eigenen Rahmen.
@nicht-modelliert 20008465/p21/abs3: Tatort bei Verbringen; keine Aussage zum Strafrahmen.
@nicht-modelliert 20008465/p21/abs4/satz1: Fassung der verwiesenen Unionsverordnung; nicht geprüft.
@nicht-modelliert 20008465/p21/abs4/satz2: Fassung der verwiesenen Unionsverordnung; nicht geprüft. -/
def strafrahmen (t : Tat) : Ergebnis :=
  if t.tatzeit.lt stichtag then .nichtModelliert
  else if t.abs1 = .nein ∧ t.abs2 = .nein then .keinTatbestand
  else if t.gerichtlichStrafbar = .ja then .gerichtsvorrang
  else if t.gerichtlichStrafbar = .offen then .offen
  else match t.abs1 with
    | .ja => match t.wiederholung with
      | .ja => .strafbar ⟨some 50000, 4036000⟩
      | .nein => .strafbar ⟨some 50000, 2018000⟩
      | .offen => .offen
    | .offen => .offen
    | .nein => match t.abs2 with
      | .ja => match t.wiederholung with
        | .ja => .strafbar ⟨none, 1018000⟩
        | .nein => .strafbar ⟨none, 509000⟩
        | .offen => .offen
      | .nein => .keinTatbestand
      | .offen => .offen

/-! ## Nicht-Leerheit: jedes Ergebnis wird erreicht -/

example : strafrahmen ⟨⟨2021, 1, 1⟩, .ja, .nein, .nein, .nein⟩ = .strafbar ⟨some 50000, 2018000⟩ := by decide
example : strafrahmen ⟨⟨2021, 1, 1⟩, .ja, .nein, .ja, .nein⟩ = .strafbar ⟨some 50000, 4036000⟩ := by decide
example : strafrahmen ⟨⟨2021, 1, 1⟩, .nein, .ja, .nein, .nein⟩ = .strafbar ⟨none, 509000⟩ := by decide
example : strafrahmen ⟨⟨2021, 1, 1⟩, .nein, .ja, .ja, .nein⟩ = .strafbar ⟨none, 1018000⟩ := by decide
example : strafrahmen ⟨⟨2021, 1, 1⟩, .nein, .nein, .nein, .nein⟩ = .keinTatbestand := by decide
example : strafrahmen ⟨⟨2021, 1, 1⟩, .offen, .nein, .nein, .nein⟩ = .offen := by decide
example : strafrahmen ⟨⟨2020, 7, 17⟩, .ja, .nein, .nein, .nein⟩ = .nichtModelliert := by decide
example : strafrahmen ⟨⟨2021, 1, 1⟩, .ja, .nein, .nein, .ja⟩ = .gerichtsvorrang := by decide
example : strafrahmen ⟨⟨2021, 1, 1⟩, .ja, .nein, .nein, .offen⟩ = .offen := by decide

/-! ## Grenzen: Stichtag und Vorrang -/

/-- Der Tag der Fassung zählt: am 18. 7. 2020 gilt der Rahmen, am 17. 7. 2020 nicht. -/
example : strafrahmen ⟨⟨2020, 7, 18⟩, .ja, .nein, .nein, .nein⟩ = .strafbar ⟨some 50000, 2018000⟩ ∧
    strafrahmen ⟨⟨2020, 7, 17⟩, .ja, .nein, .nein, .nein⟩ = .nichtModelliert := by
  decide

/-- Ausgewiesen (entfaltet die Definition): Ist Abs 1 erfüllt, hängt der Rahmen nicht von `abs2` ab, für jeden Wert von `abs2` und `wiederholung`. -/
theorem strafrahmen_abs1_vorrang (t : Tat) (h : t.abs1 = .ja) (w : Wertung) :
    strafrahmen t = strafrahmen { t with abs2 := w } := by
  simp [strafrahmen, h]

/-- Ausgewiesen (entfaltet die Definition): Ohne Tatbestand nach Abs 1 und Abs 2 gibt es keine Strafe nach diesem Paragraphen (nach dem Stichtag). -/
theorem keinTatbestand_nach_stichtag (t : Tat) (h1 : t.abs1 = .nein) (h2 : t.abs2 = .nein)
    (hz : t.tatzeit.lt stichtag = false) : strafrahmen t = .keinTatbestand := by
  simp [strafrahmen, h1, h2, hz]

end AustrianLawLean.BiozidG.Strafen
