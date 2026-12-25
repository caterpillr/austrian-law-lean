import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Bienenzuchtgesetz (VbgBZG): Beförderung, Raubbienen, Reinzuchtbelegstellen (§ 4, § 5, § 6, § 10 Abs 3)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 25. Dezember 2026, CC BY 4.0. Gesetz über das Halten und die Zucht von Bienen
(Gesetzesnummer `20000562`, LGBl.Nr. 20/1990). Dokumentnummern: § 4 `LVB40007288`, § 5 `LVB40035284`, § 6 `LVB40035285`,
§ 10 `LVB40043000`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 4 Abs 1:** „Die Beförderung von Bienen hat in bienendicht geschlossenen Behältern zu erfolgen.“
* **§ 4 Abs 2:** „Bienen sind nach Möglichkeit während der Dämmerung oder in der Nacht zu befördern.“
* **§ 6 Abs 4:** „In einem Umkreis von 4 km von einer anerkannten Reinzuchtbelegstelle dürfen andere Bienenstände nicht
  aufgestellt werden (Schutzgebiet).“
* **§ 6 Abs 5:** „ist von der Landwirtschaftskammer, erforderlichenfalls unter Vorschreibung von Auflagen, zu bewilligen, wenn
  dadurch das Zuchtziel der anerkannten Reinzuchtbelegstelle nicht gefährdet wird“
* **§ 6 Abs 6:** „Die vor Wirksamkeit des Schutzgebietes dort aufgestellten Wanderbienenstände sind unverzüglich nach
  Beendigung der Tracht zu entfernen.“

## Rechtsprechung

LVwG Vorarlberg 24. 6. 2022, LVwG-320-1/2020-R14 (ECLI:AT:LVWGVO:2022:LVwG.320.1.2020.R14), zur Anerkennung einer zweiten
Reinzuchtbelegstelle nach § 6 Abs 1 und 2: Schutzgebiete dürfen sich überschneiden; § 6 Abs 4 verbietet nur das Aufstellen
anderer Bienenstände im Umkreis von 4 km, auch anderer Belegstellen (daraus folgt nach der Entscheidung ein Mindestabstand von
4 km, nicht von 8 km, zwischen zwei Belegstellen).

Der VfGH hat einen Individualantrag gegen §§ 2 und 8 (alte Zählung) des Gesetzes behandelt (VfGH 25. 11. 1991, G205/91); die
Fassung ist seither geändert, der Rechtssatz trägt diese Regeln nicht. Abgefragt am 25. Dezember 2026 im RIS (Suchworte
‚Belegstelle‘ und ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh). Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘.

**Annahmen (Lesarten):** (1) Ein Stand genau am Radius liegt im Schutzgebiet. (2) § 6 Abs 4 gilt für das Aufstellen; das Halten
eines bestehenden Heimbienenstandes nennt er nicht. (3) ‚Nach Möglichkeit‘ in § 4 Abs 2 ist eine Sollregel, keine Pflicht, die
das Modell bewertet. (4) Die ‚anderen Bienenstände‘ sind alle außer der Belegstelle selbst.

## Geltungsbeginn

§ 4 gilt seit 1. Jänner 2014, §§ 5 und 6 in der geltenden Fassung seit 15. Juni 2018. Vor dem 15. Juni 2018 ordnete § 6 Abs 6
das Entfernen **aller** im Schutzgebiet aufgestellten Wanderbienenstände an (`LVB40007292`); für frühere Tage liefern die
Rechnungen zu § 6 `none`.

## Nicht modelliert

Die Voraussetzungen der Anerkennung (§ 6 Abs 1 bis 3, 7), die Raubbienen-Aufbewahrung im Einzelnen (§ 5 Abs 3 als Eingabe),
§ 7 (Überwachung), § 10 Abs 1, 2, 4 und 5 (§ 10 Abs 2 in `VbgBZG.Bienenstand`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 5, 6, 10 Vbg. Bienenzuchtgesetz | `vbg_schutzgebiet_vier_km`, `vbg_heimstand_bewilligung`

namespace AustrianLawLean.VbgBZG.Zucht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der §§ 5 und 6 in der geltenden Fassung. -/
def geltungsbeginn : Datum := ⟨2018, 6, 15⟩

/-- § 4 Abs 1: Bienen sind in bienendicht geschlossenen Behältern zu befördern. -/
def befoerderungZulaessig (stichtag : Datum) (bienendicht : Bool) : Option Bool :=
  if le ⟨2014, 1, 1⟩ stichtag then some bienendicht else none

/-- Die Verstöße gegen § 5. -/
inductive Mangel where
  | ursacheNichtFestgestellt
  | ursacheNichtBeseitigt
  | aussenVerfuettert
  | offenAufbewahrt
  | raeubereiFortgesetzt
  deriving DecidableEq, Repr

/-- Die Lage zu § 5. `befallen`: der eigene Stand wird von Raubbienen befallen; `ursacheImEigenenStand`: die Ursache liegt
dort; `raubbienenFliegenAus`: vom eigenen Stand fliegen Raubbienen aus. -/
structure Raeuberei where
  befallen : Bool
  ursacheFestgestellt : Bool
  ursacheImEigenenStand : Bool
  beseitigt : Bool
  aussenVerfuettert : Bool
  offenAufbewahrt : Bool
  raubbienenFliegenAus : Bool
  raeubereiVerhindert : Bool

/-- § 5 Abs 1 bis 4: die verletzten Pflichten. Abs 1 trifft den Eigentümer des befallenen Standes, Abs 4 den, von dessen Stand
die Raubbienen ausfliegen. -/
def maengel (stichtag : Datum) (r : Raeuberei) : Option (List Mangel) :=
  if le geltungsbeginn stichtag then some ((if r.befallen && !r.ursacheFestgestellt then [.ursacheNichtFestgestellt] else [])
    ++ (if r.befallen && r.ursacheImEigenenStand && !r.beseitigt then [.ursacheNichtBeseitigt] else [])
    ++ (if r.aussenVerfuettert then [.aussenVerfuettert] else [])
    ++ (if r.offenAufbewahrt then [.offenAufbewahrt] else [])
    ++ (if r.raubbienenFliegenAus && !r.raeubereiVerhindert then [.raeubereiFortgesetzt] else []))
  else none

/-- Musterfall: kein Befall, nichts falsch gemacht. -/
def musterRaeuberei : Raeuberei := ⟨false, false, false, false, false, false, false, false⟩

/-- § 6 Abs 4: Liegt ein Stand `meter` von der anerkannten Reinzuchtbelegstelle im Schutzgebiet? -/
def imSchutzgebiet (meter : Nat) : Bool := decide (meter ≤ 4000)

/-- § 6 Abs 4 und 5: Darf ein Bienenstand (kein Belegstand) `meter` von der Belegstelle aufgestellt oder erweitert werden?
Außerhalb: `ja`, was § 6 angeht. Ein Wanderbienenstand im Schutzgebiet: `nein`. Ein Heimbienenstand: mit Bewilligung `ja`;
die Bewilligung ist zu erteilen, wenn das Zuchtziel nicht gefährdet wird. `none` vor dem 15. Juni 2018. -/
def aufstellung (tag : Datum) (meter : Nat) (heimbienenstand bewilligt : Bool) : Option Wertung :=
  if le geltungsbeginn tag then
    some (if !imSchutzgebiet meter then .ja else if heimbienenstand && bewilligt then .ja else .nein)
  else none

/-- § 6 Abs 5: Die Landwirtschaftskammer hat zu bewilligen, wenn das Zuchtziel nicht gefährdet wird. -/
def bewilligungSoll (zuchtzielGefaehrdet : Wertung) : Wertung := zuchtzielGefaehrdet.nicht

/-- § 6 Abs 6: Ein vor Wirksamkeit des Schutzgebietes aufgestellter Wanderbienenstand ist nach Ende der Tracht zu entfernen.
`schonDa`: vor Wirksamkeit aufgestellt. `false` heißt nur, dass Abs 6 nicht greift; ein später unzulässig aufgestellter Stand
ist damit nicht erlaubt (Abs 4). -/
def entfernenNachTracht (tag : Datum) (meter : Nat) (wanderstand schonDa : Bool) : Option Bool :=
  if le geltungsbeginn tag then some (imSchutzgebiet meter && wanderstand && schonDa) else none

/-- § 10 Abs 3: Eine beim Inkrafttreten bestehende, anerkannte Reinzuchtbelegstelle gilt als anerkannt. -/
def anerkanntNachGesetz (bestandUndAnerkanntBeiInkrafttreten neuAnerkannt : Bool) : Bool :=
  bestandUndAnerkanntBeiInkrafttreten || neuAnerkannt

/-- § 6 Abs 4: vier Kilometer, mit dem Stand am Radius im Gebiet. -/
theorem vbg_schutzgebiet_vier_km :
    imSchutzgebiet 4000 = true ∧ imSchutzgebiet 4001 = false ∧
    aufstellung ⟨2027, 1, 1⟩ 4001 false false = some .ja ∧ aufstellung ⟨2027, 1, 1⟩ 4000 false true = some .nein ∧
    aufstellung ⟨2018, 6, 14⟩ 100 true true = none := by decide

/-- § 6 Abs 5: Im Schutzgebiet braucht der Heimbienenstand die Bewilligung; sie ist zu erteilen, wenn das Zuchtziel nicht
gefährdet ist. -/
theorem vbg_heimstand_bewilligung :
    aufstellung ⟨2027, 1, 1⟩ 100 true true = some .ja ∧ aufstellung ⟨2027, 1, 1⟩ 100 true false = some .nein ∧
    bewilligungSoll .nein = .ja ∧ bewilligungSoll .ja = .nein ∧ bewilligungSoll .offen = .offen := by decide

/-- § 4 und § 5: nur bienendicht; der Befallene stellt die Ursache fest und beseitigt die eigene; die Räuberei verhindern muss
nur, wer die Raubbienen ausfliegen lässt. -/
theorem vbg_raeuberei :
    befoerderungZulaessig ⟨2027, 1, 1⟩ true = some true ∧ befoerderungZulaessig ⟨2027, 1, 1⟩ false = some false ∧
    befoerderungZulaessig ⟨2013, 12, 31⟩ true = none ∧ maengel ⟨2027, 1, 1⟩ musterRaeuberei = some [] ∧
    maengel ⟨2027, 1, 1⟩ { musterRaeuberei with befallen := true } = some [.ursacheNichtFestgestellt] ∧
    maengel ⟨2027, 1, 1⟩ { musterRaeuberei with befallen := true, ursacheFestgestellt := true } = some [] ∧
    maengel ⟨2027, 1, 1⟩ { musterRaeuberei with befallen := true, ursacheFestgestellt := true, ursacheImEigenenStand := true } =
      some [.ursacheNichtBeseitigt] ∧
    maengel ⟨2027, 1, 1⟩ { musterRaeuberei with aussenVerfuettert := true, offenAufbewahrt := true, raubbienenFliegenAus := true } =
      some [.aussenVerfuettert, .offenAufbewahrt, .raeubereiFortgesetzt] ∧
    maengel ⟨2018, 6, 14⟩ musterRaeuberei = none ∧
    entfernenNachTracht ⟨2027, 1, 1⟩ 100 true true = some true ∧ entfernenNachTracht ⟨2027, 1, 1⟩ 100 true false = some false ∧
    anerkanntNachGesetz true false = true ∧ anerkanntNachGesetz false false = false := by decide

end AustrianLawLean.VbgBZG.Zucht
