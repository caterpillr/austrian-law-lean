import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Inspektion gebäudetechnischer Anlagen (§ 23a)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505). § 23a (`LWI40018232`, seit 15. Juli 2026);
davor `LWI40014759` (14. Juli 2021 bis 14. Juli 2026) und `LWI40012105` (19. Dezember 2017 bis 13. Juli 2021).

Zitate (wörtlich, gekürzt mit […]):
* **§ 23a Abs 1** (`LWI40018232`): „Die zugänglichen Teile der Heizungsanlagen (insbesondere Wärmeerzeuger, Steuerungssystem und
  Umwälzpumpe), Lüftungsanlagen, Klimaanlagen und auch Kombinationen daraus mit einer Nennleistung von mehr als 70 kW sind von
  der Betreiberin oder vom Betreiber mindestens alle 5 Jahre einer Inspektion durch eine prüfberechtigte Person gemäß § 27 zu
  unterziehen. Anlagen mit Generatoren, deren Nennleistung mehr als 290 kW beträgt, sind mindestens alle drei Jahre einer
  Inspektion zu unterziehen. Die Nennleistung der Anlage ergibt sich aus der Summe der Nennleistungen der Wärmeerzeuger und der
  Kälteerzeuger.“
* **§ 23a Abs 8** (`LWI40018232`): „Die in Abs. 1 festgelegte Inspektion muss nicht durchgeführt werden, wenn Gebäude die
  Kriterien des § 14b Abs. 2 oder § 14b Abs. 4 erfüllen.“
* **Frühere Fassung** (`LWI40014759`, historisch): „mit einer Nennwärmeleistung von mehr als 20 kW sind von der Betreiberin
  bzw. vom Betreiber regelmäßig alle zwei Jahre einer Inspektion“ (für Heizungsanlagen und kombinierte Raumheizungs- und
  Lüftungsanlagen).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Der Stichtag ist der Tag, für den die Pflicht gefragt wird. Ab 15. Juli 2026 gilt die Fassung `LWI40018232`, vom 14. Juli 2021
bis 14. Juli 2026 die Fassung `LWI40014759`. Die frühere Fassung (`LWI40012105`) nennt für Heizkessel über 100 kW mindestens alle zwei
Jahre (bei Gasheizkesseln auf vier verlängerbar) und von 20 bis 100 kW nur „regelmäßig“; sie ist nicht modelliert:
`nichtModelliert`.
Ob sich der erste Abstand nach neuem Recht ab der letzten Inspektion nach altem Recht rechnet, sagt die gelesene Fassung nicht;
das Modell rechnet keine nächste Fälligkeit.

## Rechtsprechung

Am 29. Dezember 2026 abgefragt (Titel des Gesetzes, VwGH, LVwG und VfGH): kein Rechtssatz zu diesem Gesetz verzeichnet.
Dieses Modul trifft keine Rechtsprechungsaussage.

## Lesarten

* **„Anlagen mit Generatoren, deren Nennleistung mehr als 290 kW beträgt“.** Liegt die Summe aller Erzeuger über 290 kW, aber
  kein einzelner Erzeuger, ist offen, ob die Summe oder der einzelne Generator gemeint ist: `offen`.
* **Befreiungen.** Abs 7 (Energieleistungsvertrag oder Versorger, gleichwertig) und Abs 8 sind Wertungen; `ja` befreit, `offen`
  lässt die Pflicht offen.

## Befunde

* Seit 15. Juli 2026 beginnt die Inspektion erst über 70 kW (davor bei Heizungen über 20 kW, `alt_und_neu`), erfasst dafür
  auch Lüftungs- und Klimaanlagen.

## Nicht modelliert

* § 23a Abs 2 bis 6 (Umfang der Inspektion, Bericht, Übermittlung, Datenbank, Stichproben), § 14b (Kriterien des Abs 8).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 23a Abs 1, 7 und 8 WHLKG 2015 (samt Fassung 2021) | `whlkg_siebzig_kw_grenze`, `befreiung_entfaellt`

namespace AustrianLawLean.WHLKG.Inspektion

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Art der Anlage. `heizungLueftung` ist die kombinierte Raumheizungs- und Lüftungsanlage. -/
inductive Art where
  | heizung
  | lueftung
  | klima
  | heizungLueftung
  deriving DecidableEq, Repr

/-- Eine Anlage mit der Summe der Nennleistungen aller Erzeuger und der größten einzelnen, beide in Watt. -/
structure Anlage where
  art : Art
  summeW : Nat
  groessterErzeugerW : Nat
  /-- § 23a Abs 7 (bis 14. Juli 2026 Abs 4): Vertrag oder Versorger mit gleichwertiger Wirkung. -/
  abs7Ausnahme : Wertung
  /-- § 23a Abs 8 (bis 14. Juli 2026 Abs 5): Die Kriterien des § 14b sind erfüllt. -/
  kriterien14b : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis: Höchstabstand in Jahren, keine Pflicht aus § 23a, befreit, offen oder nicht modelliert. -/
inductive Ergebnis where
  | alle (jahre : Nat)
  | nichtErfasst
  | befreit
  | offen
  | nichtModelliert
  /-- Unmögliche Eingabe: ein Erzeuger größer als die Summe. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- Die Befreiungen auf das Ergebnis angewandt: feststehende Befreiung schlägt offen. -/
def befreiung (a : Anlage) (e : Ergebnis) : Ergebnis :=
  if a.abs7Ausnahme == .ja || a.kriterien14b == .ja then .befreit
  else if a.abs7Ausnahme == .offen || a.kriterien14b == .offen then .offen
  else e

/-- § 23a Abs 1 in der Fassung seit 15. Juli 2026.
@nicht-modelliert 20000505/p23a/abs2: Inhalt der Inspektion (Prüfprogramm), keine Frist und kein Betrag
@nicht-modelliert 20000505/p23a/abs3: Inhalt des Inspektionsberichts
@nicht-modelliert 20000505/p23a/abs4: Empfänger des Berichts
@nicht-modelliert 20000505/p23a/abs5: Hochladen in die Datenbank
@nicht-modelliert 20000505/p23a/abs6: Stichprobenkontrolle durch den Magistrat
@key 20000505/p23a/abs1
@key 20000505/p23a/abs7
@key 20000505/p23a/abs8 -/
def abNeu (a : Anlage) : Ergebnis :=
  if a.summeW < a.groessterErzeugerW then .unmoeglich
  else if a.summeW ≤ 70000 then .nichtErfasst
  else befreiung a
    (if 290000 < a.groessterErzeugerW then .alle 3
     else if 290000 < a.summeW then .offen
     else .alle 5)

/-- § 23a Abs 1 in der Fassung `LWI40014759` (14. Juli 2021 bis 14. Juli 2026): Heizungsanlagen und kombinierte Raumheizungs- und
Lüftungsanlagen über 20 kW alle zwei Jahre. `summeW` ist hier die Nennwärmeleistung (ohne Kälteerzeuger). -/
def abAlt (a : Anlage) : Ergebnis :=
  if a.summeW < a.groessterErzeugerW then .unmoeglich else
  match a.art with
  | .heizung | .heizungLueftung => if a.summeW ≤ 20000 then .nichtErfasst else befreiung a (.alle 2)
  | _ => .nichtErfasst

/-- Die Fassung nach dem Stichtag. -/
def inspektion (stichtag : Datum) (a : Anlage) : Ergebnis :=
  if Datum.lt stichtag ⟨2021, 7, 14⟩ then .nichtModelliert
  else if Datum.lt stichtag ⟨2026, 7, 15⟩ then abAlt a
  else abNeu a

/-- Muster ohne Befreiung mit einem einzigen Erzeuger. -/
def muster (art : Art) (watt : Nat) : Anlage := ⟨art, watt, watt, .nein, .nein⟩

/-! ## Sätze -/

/-- Bis 70 kW erfasst § 23a die Anlage seit 15. Juli 2026 nicht, gleich welcher Art. -/
theorem whlkg_siebzig_kw_grenze (a : Anlage) (s : Datum) (h1 : Datum.lt s ⟨2021, 7, 14⟩ = false)
    (h2 : Datum.lt s ⟨2026, 7, 15⟩ = false) (h : a.summeW ≤ 70000) (hm : a.groessterErzeugerW ≤ a.summeW) : inspektion s a = .nichtErfasst := by
  have : ¬ a.summeW < a.groessterErzeugerW := by omega
  simp [inspektion, h1, h2, abNeu, h, this]

example : inspektion ⟨2026, 12, 29⟩ (muster .klima 70000) = .nichtErfasst := whlkg_siebzig_kw_grenze _ _ (by decide) (by decide) (by decide) (by decide)

/-- Eine feststehende Befreiung geht vor, gleich wie groß die Anlage ist. -/
theorem befreiung_entfaellt (a : Anlage) (e : Ergebnis) (h : a.kriterien14b = .ja) : befreiung a e = .befreit := by
  simp [befreiung, h]

example : befreiung { muster .heizung 100000 with kriterien14b := .ja, abs7Ausnahme := .offen } (.alle 5) = .befreit :=
  befreiung_entfaellt _ _ rfl

/-- Die Grenzen des neuen Rechts: über 70 kW alle fünf, mit einem Erzeuger über 290 kW alle drei Jahre; nur in Summe über 290 kW offen. -/
theorem neu_grenzen :
    inspektion ⟨2026, 7, 15⟩ (muster .klima 70001) = .alle 5 ∧ inspektion ⟨2026, 7, 15⟩ (muster .heizung 290000) = .alle 5 ∧
    inspektion ⟨2026, 7, 15⟩ (muster .heizung 290001) = .alle 3 ∧
    inspektion ⟨2026, 7, 15⟩ { muster .heizung 400000 with groessterErzeugerW := 200000 } = .offen ∧
    inspektion ⟨2026, 7, 15⟩ { muster .lueftung 100000 with abs7Ausnahme := .ja } = .befreit ∧
    inspektion ⟨2026, 7, 15⟩ { muster .lueftung 100000 with abs7Ausnahme := .offen } = .offen := by
  decide

/-- Vor dem 15. Juli 2026 galt für Heizungen über 20 kW der Abstand von zwei Jahren; Klimaanlagen erfasste § 23a nicht. -/
theorem alt_und_neu :
    inspektion ⟨2026, 7, 14⟩ (muster .heizung 20001) = .alle 2 ∧ inspektion ⟨2026, 7, 14⟩ (muster .heizung 20000) = .nichtErfasst ∧
    inspektion ⟨2026, 7, 14⟩ (muster .klima 100000) = .nichtErfasst ∧ inspektion ⟨2026, 7, 14⟩ (muster .heizungLueftung 30000) = .alle 2 ∧
    inspektion ⟨2026, 7, 15⟩ (muster .heizung 20001) = .nichtErfasst := by
  decide

/-- Ein Erzeuger über der Summe ist keine Anlage. -/
theorem erzeuger_ueber_summe :
    inspektion ⟨2026, 12, 29⟩ { muster .heizung 100000 with groessterErzeugerW := 100001 } = .unmoeglich ∧
    inspektion ⟨2025, 1, 1⟩ { muster .heizung 100000 with groessterErzeugerW := 100001 } = .unmoeglich := by
  decide

/-- Vor dem 14. Juli 2021 rechnet das Modell nicht. -/
theorem vor_2021_nichts :
    inspektion ⟨2021, 7, 13⟩ (muster .heizung 100000) = .nichtModelliert ∧
    inspektion ⟨2021, 7, 14⟩ (muster .heizung 100000) = .alle 2 := by
  decide

end AustrianLawLean.WHLKG.Inspektion
