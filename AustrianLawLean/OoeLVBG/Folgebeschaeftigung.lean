import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Folgebeschäftigungen (§ 51a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
30. Dezember 2026, CC BY 4.0. § 51a (`LOO40015989`, seit 1. Jänner 2015).

Zitate:
* **§ 51a Abs 1**: „für die Dauer von sechs Monaten nach Beendigung des Dienstverhältnisses untersagt“
* **§ 51a Abs 1**: „pauschal in der Höhe des Dreifachen des für den letzten Monat des Dienstverhältnisses gebührenden
  Monatsentgelts zu ersetzen.“
* **§ 51a Abs 2 Z 2**: „siebzehn Dreißigstel der Höchstbeitragsgrundlage nach § 40 Oö. GG 2001 nicht übersteigt“

## Geltungsbeginn

`untersagt` gibt für ein Ende des Dienstverhältnisses vor dem 1. Jänner 2015 `none` (keine frühere Fassung), ebenso für eine Tätigkeit, die nicht nach dem Ende liegt
(§ 51a regelt nur die Zeit nach der Beendigung).

## Rechtsprechung

Abgefragt am 30. 12. 2026 (‚Oö. LVBG §51a‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Bis zur Schwelle frei** (`bis_zur_schwelle_frei`): Übersteigt das für den letzten Monat gebührende Entgelt siebzehn Dreißigstel der
  Höchstbeitragsgrundlage nicht, gilt das Verbot nicht.

## Lesarten

* Die sechs Monate beginnen mit dem Tag nach dem Ende und reichen bis zum entsprechenden Tag sechs Monate später.
* Jeder der fünf Gründe des Abs 2 schließt das Verbot aus.

## Nicht modelliert

* Die COVID-19-Sonderregeln für Fristen vom Frühjahr 2020 (keine Verfahrensfrist).
* § 51 Abs 1 bis 3 und 7 (Ende des Dienstverhältnisses), die Höchstbeitragsgrundlage selbst (Eingabe) und das Verfahren des Ersatzes; die Anwendbarkeit des
  Gesetzes (§ 2) ist vorausgesetzt.
-/

-- Modultabelle: § 51a Oö. LVBG (Sperrfrist für Folgebeschäftigungen, Ausnahmen, pauschaler Schadenersatz) | `bis_zur_schwelle_frei`, `verbot_grenzen`

namespace AustrianLawLean.OoeLVBG.Folgebeschaeftigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

structure Fall where
  /-- Letzter Tag des Dienstverhältnisses. -/
  ende : Datum
  taetigAm : Datum
  /-- Der neue Rechtsträger unterliegt der Kontrolle eines Rechnungshofs oder einer vergleichbaren Einrichtung. -/
  rechnungshofKontrolle : Bool
  /-- Dienstliche Entscheidungen der letzten zwölf Monate hatten Einfluss auf seine Rechtsposition. -/
  einfluss : Wertung
  /-- Die Tätigkeit ist geeignet, das Vertrauen der Allgemeinheit zu beeinträchtigen. -/
  vertrauenGefaehrdet : Wertung
  /-- Abs 2 Z 1. -/
  fortkommenUnbillig : Wertung
  /-- Das ‚für den letzten Monat‘ gebührende Entgelt (Abs 2 Z 2). -/
  entgeltCent : Nat
  /-- Das Monatsentgelt des letzten Monats (Abs 1, Grundlage des Ersatzes). -/
  monatsentgeltCent : Nat
  hbgCent : Nat
  /-- Abs 2 Z 3. -/
  dienstgeberGabWichtigenGrund : Wertung
  /-- Abs 2 Z 4: Kündigung durch den Dienstgeber nach § 53 Abs 2 Z 2, 5, 7 oder 8. -/
  gekuendigtNach53 : Bool
  /-- Abs 2 Z 5: Ende durch Zeitablauf oder Abschluss der Arbeit. -/
  befristungAbgelaufen : Bool
  deriving Repr

/-- § 51a Abs 2 Z 2: ob das Entgelt die Schwelle nicht übersteigt.
@key 10000420/p51a/abs2/z2 -/
def unterSchwelle (entgelt hbg : Nat) : Bool := decide (30 * entgelt ≤ 17 * hbg)

/-- § 51a Abs 1 und 2: ob die Tätigkeit an dem Tag untersagt ist (`ja`).
@key 10000420/p51a/abs1
@key 10000420/p51a/abs2 -/
def untersagt (f : Fall) : Option Wertung :=
  let stichtag := f.ende
  if Datum.lt stichtag ⟨2015, 1, 1⟩ || Datum.le f.taetigAm f.ende then none
  else
    let inFrist := Datum.lt f.ende f.taetigAm && Datum.le f.taetigAm (f.ende.plusMonate 6)
    let ausnahme := f.fortkommenUnbillig.oder ((Wertung.ofBool (unterSchwelle f.entgeltCent f.hbgCent)).oder
      (f.dienstgeberGabWichtigenGrund.oder (Wertung.ofBool (f.gekuendigtNach53 || f.befristungAbgelaufen))))
    some ((Wertung.ofBool (inFrist && !f.rechnungshofKontrolle)).und (f.einfluss.und
      (f.vertrauenGefaehrdet.und ausnahme.nicht)))

/-- § 51a Abs 1 Satz 2: der pauschale Ersatz in Cent bei einem Zuwiderhandeln; `none`, wenn offen ist, ob eines vorliegt.
@key 10000420/p51a/abs1/s1/satz2
@nicht-modelliert 10000420/p51a/abs1/s1/satz3: schließt weitere Ansprüche aus; das Modell kennt nur den Pauschalbetrag -/
def ersatz (f : Fall) : Option Nat :=
  match untersagt f with
  | some .ja => some (3 * f.monatsentgeltCent)
  | some .nein => some 0
  | _ => none

/-- § 51a Abs 2 Z 2: Bis zur Schwelle gilt das Verbot nicht. -/
theorem bis_zur_schwelle_frei (f : Fall) (h : 30 * f.entgeltCent ≤ 17 * f.hbgCent)
    (ht : Datum.lt f.ende ⟨2015, 1, 1⟩ = false) (hn : Datum.le f.taetigAm f.ende = false) : untersagt f = some .nein := by
  have hs : unterSchwelle f.entgeltCent f.hbgCent = true := decide_eq_true h
  have ho : ∀ w x : Wertung, (w.oder (Wertung.ja.oder x)).nicht = .nein := by
    intro w x; cases w <;> cases x <;> rfl
  have hn' : ∀ w x y : Wertung, w.und (x.und (y.und .nein)) = .nein := by
    intro w x y; cases w <;> cases x <;> cases y <;> rfl
  simp only [untersagt, ht, hn, hs, Bool.or_self, Bool.false_eq_true, ↓reduceIte, Wertung.ofBool, ho, hn']

/-- Ende am 31. März 2027, Tätigkeit ab April, Entgelt über der Schwelle. -/
def musterFall : Fall :=
  { ende := ⟨2027, 3, 31⟩, taetigAm := ⟨2027, 4, 15⟩, rechnungshofKontrolle := false, einfluss := .ja,
    vertrauenGefaehrdet := .ja, fortkommenUnbillig := .nein, entgeltCent := 500000, monatsentgeltCent := 500000, hbgCent := 700000,
    dienstgeberGabWichtigenGrund := .nein, gekuendigtNach53 := false, befristungAbgelaufen := false }

/-- Anwendung: 3 000 Euro Entgelt bei 7 000 Euro Höchstbeitragsgrundlage. -/
example : untersagt { musterFall with entgeltCent := 300000 } = some .nein :=
  bis_zur_schwelle_frei _ (by decide) (by decide) (by decide)

/-- Frist, Kontrolle, Ausnahmen, Schwelle und Ersatz auf beiden Seiten. -/
theorem verbot_grenzen :
    untersagt musterFall = some .ja ∧ ersatz musterFall = some 1500000 ∧
    untersagt { musterFall with taetigAm := ⟨2027, 9, 30⟩ } = some .ja ∧
    untersagt { musterFall with taetigAm := ⟨2027, 10, 1⟩ } = some .nein ∧
    untersagt { musterFall with taetigAm := ⟨2027, 3, 31⟩ } = none ∧
    ersatz { musterFall with monatsentgeltCent := 450000 } = some 1350000 ∧
    untersagt { musterFall with rechnungshofKontrolle := true } = some .nein ∧
    untersagt { musterFall with entgeltCent := 396666 } = some .nein ∧
    untersagt { musterFall with entgeltCent := 396667 } = some .ja ∧
    untersagt { musterFall with befristungAbgelaufen := true } = some .nein ∧
    untersagt { musterFall with gekuendigtNach53 := true } = some .nein ∧
    untersagt { musterFall with dienstgeberGabWichtigenGrund := .ja } = some .nein ∧
    untersagt { musterFall with fortkommenUnbillig := .offen } = some .offen ∧
    ersatz { musterFall with fortkommenUnbillig := .offen } = none ∧
    ersatz { musterFall with einfluss := .nein } = some 0 ∧
    untersagt { musterFall with ende := ⟨2014, 12, 31⟩ } = none := by
  decide +kernel

end AustrianLawLean.OoeLVBG.Folgebeschaeftigung
