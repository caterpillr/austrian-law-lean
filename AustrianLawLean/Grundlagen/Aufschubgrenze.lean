import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Der 15. September des Jahres, in dem das 28. Lebensjahr vollendet wird (§ 14 ZDG, § 26 WG 2001)

Beide Gesetze begrenzen den Aufschub „längstens“ mit dem 15. September des Kalenderjahres, in dem das 28. Lebensjahr vollendet wird
(§ 14 Abs 1 und 3 ZDG, `NOR40068160`; § 26 Abs 3 WG 2001, `NOR40218189`). Die beiden Module rechnen über diesen Baustein.

**Geburt am 1. Jänner: offen.** Für alle anderen Geburtstage liegt der Zeitpunkt der Vollendung eindeutig im Jahr des 28. Geburtstags.
Bei Geburt am 1. Jänner nennen die Erkenntnisse des VwGH verschiedene Tage: Nach VwGH 95/08/0240 (`ECLI:AT:VWGH:1996:1995080240.X02`) ist
ein Lebensjahr »mit Ablauf des dem zweiten Geburtstag VORANGEHENDEN Tages vollendet« (dort zum zweiten Lebensjahr), also am 31. Dezember
des Vorjahres; nach VwGH 84/03/0354 (`ECLI:AT:VWGH:1985:1984030354.X02`) wird ein Lebensjahr »am Geburtstag vollendet«, also erst im Jahr
des Geburtstags. Keines der beiden Erkenntnisse betrifft § 14 ZDG oder § 26 WG, eine Entscheidung dazu wurde beim VwGH nicht gefunden
(Volltextsuche vom 25. 12. 2026). Siehe auch die Spannung in `Grundlagen.Lebensalter`. Das Modell rechnet beide Lesarten und gibt nur ein
gemeinsames Ergebnis aus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 15. September des Jahres der Vollendung des 28. Lebensjahres (§ 14 ZDG, § 26 WG 2001), bei Geburt am 1. Jänner offen | `grenze_nur_1_jaenner_offen`, `bis_hoechstens_spaet`

namespace AustrianLawLean.Grundlagen.Aufschubgrenze

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die frühere der beiden Lesarten: bei Geburt am 1. Jänner der 15. September des Jahres vor dem 28. Geburtstag. -/
def fruehe (geburt : Datum) : Datum :=
  ⟨if geburt.monat = 1 ∧ geburt.tag = 1 then geburt.jahr + 27 else geburt.jahr + 28, 9, 15⟩

/-- Die spätere Lesart: der 15. September des Jahres, in dem der 28. Geburtstag liegt. -/
def spaete (geburt : Datum) : Datum := ⟨geburt.jahr + 28, 9, 15⟩

/-- Die Höchstgrenze; `none`, wenn die Lesarten auseinanderfallen (Geburt am 1. Jänner). -/
def grenze (geburt : Datum) : Option Datum :=
  if fruehe geburt = spaete geburt then some (spaete geburt) else none

/-- Der Abschluss, längstens der Tag `grenztag`. -/
def gedeckelt (grenztag abschluss : Datum) : Datum := if Datum.le abschluss grenztag then abschluss else grenztag

/-- Ende eines Aufschubs: der Abschluss der Ausbildung, längstens die Höchstgrenze; `none`, wenn die Lesarten zu verschiedenen Ergebnissen
    führen. -/
def bis (geburt abschluss : Datum) : Option Datum :=
  if gedeckelt (fruehe geburt) abschluss = gedeckelt (spaete geburt) abschluss then some (gedeckelt (spaete geburt) abschluss) else none

/-- Liegt der Tag nach der Höchstgrenze? `ja` nach beiden Lesarten, `nein` nach beiden, sonst `offen`. -/
def vorbei (geburt tag : Datum) : Wertung :=
  if Datum.lt (spaete geburt) tag then .ja
  else if Datum.lt (fruehe geburt) tag then .offen
  else .nein

/-- Befund: Nur bei Geburt am 1. Jänner ist die Höchstgrenze offen. -/
theorem grenze_nur_1_jaenner_offen (g : Datum) : grenze g = none ↔ g.monat = 1 ∧ g.tag = 1 := by
  unfold grenze fruehe spaete
  by_cases h : g.monat = 1 ∧ g.tag = 1
  · simp [h]
  · simp [h]

/-- Befund: Ein festgestelltes Ende liegt nie nach der späteren Lesart. -/
theorem bis_hoechstens_spaet (g a e : Datum) (h : bis g a = some e) : Datum.le e (spaete g) = true := by
  unfold bis at h
  split at h
  · cases h
    unfold gedeckelt
    split
    · assumption
    · simp [Datum.le]
  · cases h

example : grenze ⟨2004, 12, 31⟩ = some ⟨2032, 9, 15⟩ ∧ grenze ⟨2005, 1, 1⟩ = none ∧ grenze ⟨2005, 1, 2⟩ = some ⟨2033, 9, 15⟩ ∧
    bis ⟨2005, 1, 1⟩ ⟨2030, 7, 1⟩ = some ⟨2030, 7, 1⟩ ∧ bis ⟨2005, 1, 1⟩ ⟨2032, 9, 15⟩ = some ⟨2032, 9, 15⟩ ∧
    bis ⟨2005, 1, 1⟩ ⟨2032, 9, 16⟩ = none ∧ bis ⟨2005, 1, 1⟩ ⟨2035, 7, 1⟩ = none := by decide

example : vorbei ⟨2005, 1, 1⟩ ⟨2032, 9, 15⟩ = .nein ∧ vorbei ⟨2005, 1, 1⟩ ⟨2032, 9, 16⟩ = .offen ∧ vorbei ⟨2005, 1, 1⟩ ⟨2033, 9, 15⟩ = .offen ∧
    vorbei ⟨2005, 1, 1⟩ ⟨2033, 9, 16⟩ = .ja ∧ vorbei ⟨2004, 6, 2⟩ ⟨2032, 9, 16⟩ = .ja := by decide

end AustrianLawLean.Grundlagen.Aufschubgrenze
