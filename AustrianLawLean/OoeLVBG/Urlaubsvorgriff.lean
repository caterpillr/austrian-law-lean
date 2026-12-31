import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Vorgriff auf künftigen Urlaub und Unterbrechung des Urlaubs (§§ 40 und 43)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
28. Dezember 2026, CC BY 4.0. § 40 (`LOO40003790`, seit 1. September 2002), § 43 (`LOO12005967`, seit 1. März 1994).

Zitate:
* **§ 40 Abs 1**: „bei Vorliegen besonders berücksichtigungswürdiger Umstände auf seinen Antrag der Verbrauch des ganzen oder eines
  Teiles des im nächsten Kalenderjahr gebührenden Erholungsurlaubes gewährt werden.“
* **§ 40 Abs 3**: „in der Höhe jenes Teiles des Monatsbezugs“
* **§ 43 Abs 2**: „sind ihm die hiedurch entstandenen unvermeidlichen Mehrauslagen zu ersetzen“

## Geltungsbeginn

`vorgriff` und `entschaedigung` nehmen den Tag des Antrags (ab 1. September 2002), `mehrauslagen` den Tag der Verfügung (ab
1. März 1994). Davor `none`.

## Rechtsprechung

Abgefragt am 28. 12. 2026 (‚Oö. LVBG §40 und §43‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Bei Kündigung durch den Dienstgeber nach § 53 Abs 2 Z 2, 4 oder 5 gibt es keine Rückforderung** (`nur_drei_kuendigungsgruende`),
  anders als bei jeder Kündigung durch die Bediensteten.

## Lesarten

* Ob der Urlaubsanspruch des nächsten Jahres beim Ende schon entstanden ist, ist Eingabe (`vorAnspruch`).
* Vertragslehrpersonen haben nach § 70 statt der §§ 33 bis 45 den § 56 Landeslehrer-Dienstrechtsgesetz; Verwaltungspraktikanten
  sind von den §§ 38 bis 40 ausgenommen (§ 72a Abs 3). Für beide gibt `vorgriff` `ausgenommen` und `entschaedigung` `none`.
* Für den Ersatz nach § 43 Abs 2 sind Verwaltungspraktikanten nicht ausgenommen.

## Nicht modelliert

* Die Höhe des Monatsbezugs für die Urlaubszeit (Eingabe in `entschaedigung`).
* Die Vereinbarung des Urlaubsverbrauchs nach § 39 und die Reisegebühren selbst.
* @nicht-modelliert 10000420/p43/abs1/satz1: Die Vereinbarung schließt eine aus besonderen dienstlichen Rücksichten gebotene
  Änderung nicht aus: eine Wertung ohne weitere Regel.
* @nicht-modelliert 10000420/p43/abs1/satz2: Der Antritt ist zu ermöglichen, sobald es der Dienst zulässt: Wertung ohne Frist.
-/

-- Modultabelle: §§ 40, 43 Oö. LVBG (Urlaubsvorgriff und Entschädigung, Unterbrechung und Mehrauslagen) | `nur_drei_kuendigungsgruende`, `mehr_reisegebuehren_nie_mehr_ersatz`

namespace AustrianLawLean.OoeLVBG.Urlaubsvorgriff

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Wer betroffen ist. -/
inductive Person where
  /-- Vertragsbedienstete, für die die §§ 33 bis 45 gelten. -/
  | vertragsbediensteter
  /-- Vertragslehrpersonen (§ 70). -/
  | vertragslehrer
  /-- Verwaltungspraktikanten (§ 72a Abs 3). -/
  | praktikant
  deriving DecidableEq, Repr

/-- Ergebnis des Vorgriffs. -/
inductive Vorgriff where
  /-- § 40 gilt für diese Person nicht. -/
  | ausgenommen
  /-- Der Vorgriff geht nicht. -/
  | ausgeschlossen
  /-- „kann … gewährt werden“: im Ermessen des Dienstgebers. -/
  | imErmessen
  deriving DecidableEq, Repr

/-- § 40 Abs 1: Vorgriff nur auf Antrag, nur bei besonders berücksichtigungswürdigen Umständen und nur auf den Urlaub des nächsten
Kalenderjahres (höchstens dessen Ausmaß, `naechstesJahrTage`).
@key 10000420/p40/abs1 -/
def vorgriff (stichtag : Datum) (p : Person) (antrag : Bool) (umstaende : Wertung) (tage naechstesJahrTage : Nat) : Option Vorgriff :=
  if Datum.lt stichtag ⟨2002, 9, 1⟩ then none
  else some <|
    if p ≠ .vertragsbediensteter then .ausgenommen
    else if !antrag || umstaende == .nein || naechstesJahrTage < tage then .ausgeschlossen
    else .imErmessen

/-- § 40 Abs 2: Wie das Dienstverhältnis endet. -/
inductive Ende where
  /-- Kündigung durch den Dienstgeber nach § 53 Abs 2 mit Ziffer. -/
  | dienstgeberKuendigung (z : Nat)
  /-- Kündigung durch die Bediensteten. -/
  | eigeneKuendigung
  /-- Entlassung nach § 55 Abs 2 mit Verschulden oder ohne. -/
  | entlassung55_2 (verschulden : Bool)
  /-- Entlassung nach § 55 Abs 3 oder 4. -/
  | entlassung55_3oder4
  /-- Vorzeitiger Austritt (§ 55 Abs 5) mit oder ohne wichtigen Grund. -/
  | austritt (wichtigerGrund : Bool)
  /-- Einvernehmliche Auflösung, mit oder ohne Vereinbarung über einen Verzicht auf die Entschädigung. -/
  | einvernehmlich (verzicht : Bool)
  /-- Ein anderes Ende (Zeitablauf, Tod). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 40 Abs 2 Z 1 bis 6: ob das Ende die Entschädigung auslöst. -/
def loestAus : Ende → Bool
  | .dienstgeberKuendigung z => z == 1 || z == 3 || z == 6
  | .eigeneKuendigung => true
  | .entlassung55_2 v => v
  | .entlassung55_3oder4 => true
  | .austritt w => !w
  | .einvernehmlich v => !v
  | .sonstiges => false

/-- § 40 Abs 2 und 3: die Entschädigung in Cent, die dem Dienstgeber zusteht. `vorAnspruch`: Das Dienstverhältnis endet vor
Entstehen des Urlaubsanspruchs für das nächste Kalenderjahr. `bezugCent` ist der für den vorgegriffenen Urlaub zugekommene Teil
des Monatsbezugs. `none`: nicht anwendbar (ausgenommene Person oder vor der Fassung).
@key 10000420/p40/abs2
@key 10000420/p40/abs3 -/
def entschaedigung (stichtag : Datum) (p : Person) (gewaehrt vorAnspruch : Bool) (e : Ende) (bezugCent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 9, 1⟩ || p ≠ .vertragsbediensteter then none
  else some (if gewaehrt && vorAnspruch && loestAus e then bezugCent else 0)

/-- **Ein Vorgriff auf zehn Tage:** nach dem Antrag und bei Umständen im Ermessen; ohne Antrag, ohne Umstände und über dem Ausmaß
des nächsten Jahres ausgeschlossen. -/
theorem vorgriff_grenzen :
    vorgriff ⟨2026, 11, 1⟩ .vertragsbediensteter true .offen 10 25 = some .imErmessen ∧
    vorgriff ⟨2026, 11, 1⟩ .vertragsbediensteter true .ja 25 25 = some .imErmessen ∧
    vorgriff ⟨2026, 11, 1⟩ .vertragsbediensteter true .ja 26 25 = some .ausgeschlossen ∧
    vorgriff ⟨2026, 11, 1⟩ .vertragsbediensteter false .ja 10 25 = some .ausgeschlossen ∧
    vorgriff ⟨2026, 11, 1⟩ .vertragsbediensteter true .nein 10 25 = some .ausgeschlossen ∧
    vorgriff ⟨2026, 11, 1⟩ .vertragslehrer true .ja 10 25 = some .ausgenommen ∧
    vorgriff ⟨2026, 11, 1⟩ .praktikant true .ja 10 25 = some .ausgenommen ∧
    vorgriff ⟨2002, 8, 31⟩ .vertragsbediensteter true .ja 10 25 = none := by decide

/-- **Nur die Kündigungsgründe Z 1, 3 und 6** des Dienstgebers lösen aus. -/
theorem nur_drei_kuendigungsgruende (z : Nat) (h : loestAus (.dienstgeberKuendigung z) = true) : z = 1 ∨ z = 3 ∨ z = 6 := by
  simp only [loestAus, Bool.or_eq_true, beq_iff_eq] at h
  omega

example : entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.dienstgeberKuendigung 2) 120000 = some 0 := by decide

/-- Alle sechs Fälle, ihr Gegenteil und der Ausschluss nach Entstehen des Anspruchs. -/
theorem sechs_faelle :
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.dienstgeberKuendigung 1) 120000 = some 120000 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true .eigeneKuendigung 120000 = some 120000 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.entlassung55_2 true) 120000 = some 120000 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.entlassung55_2 false) 120000 = some 0 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true .entlassung55_3oder4 120000 = some 120000 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.austritt false) 120000 = some 120000 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.austritt true) 120000 = some 0 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.einvernehmlich false) 120000 = some 120000 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true (.einvernehmlich true) 120000 = some 0 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true .sonstiges 120000 = some 0 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true false .eigeneKuendigung 120000 = some 0 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter false true .eigeneKuendigung 120000 = some 0 ∧
    entschaedigung ⟨2026, 11, 1⟩ .vertragslehrer true true .eigeneKuendigung 120000 = none := by decide

/-- § 43 Abs 2: Mehrauslagen in Cent. `betroffen`: wegen der Verfügung nicht zum festgesetzten Tag angetreten oder aus dem Urlaub
zurückberufen. `eigene` und `angehoerige` sind die unvermeidlichen Mehrauslagen; die der Angehörigen im gemeinsamen Haushalt nur,
wenn ihnen ein Urlaub ohne die Bediensteten nicht zumutbar ist (`unzumutbar`). `reisegebuehren` ist, was nach den
Reisegebührenvorschriften ersetzt wird. Vor dem 1. März 1994 und für Vertragslehrpersonen: `none`; eine offene Zumutbarkeit mit
Angehörigenauslagen ergibt `none`.
@key 10000420/p43/abs2 -/
def mehrauslagen (stichtag : Datum) (p : Person) (betroffen : Bool) (eigene angehoerige reisegebuehren : Nat)
    (unzumutbar : Wertung) : Option Nat :=
  if Datum.lt stichtag ⟨1994, 3, 1⟩ || p == .vertragslehrer then none
  else if !betroffen then some 0
  else if unzumutbar == .offen && angehoerige ≠ 0 && reisegebuehren < eigene + angehoerige then none
  else some (eigene + (if unzumutbar == .ja then angehoerige else 0) - reisegebuehren)

/-- **Zurückberufen:** 300 Euro eigene, 200 Euro Angehörige, 100 Euro nach Reisegebühren. -/
theorem zurueckberufen :
    mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 20000 10000 .ja = some 40000 ∧
    mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 20000 10000 .nein = some 20000 ∧
    mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 20000 10000 .offen = none ∧
    mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 0 10000 .offen = some 20000 ∧
    mehrauslagen ⟨2026, 8, 1⟩ .praktikant true 30000 0 0 .nein = some 30000 ∧
    mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter false 30000 0 0 .nein = some 0 ∧
    mehrauslagen ⟨2026, 8, 1⟩ .vertragslehrer true 30000 0 0 .nein = none := by decide

/-- **Was die Reisegebühren decken, wird nicht zweimal ersetzt:** Mehr Reisegebühren führen nie zu mehr Ersatz. -/
theorem mehr_reisegebuehren_nie_mehr_ersatz (t : Datum) (p : Person) (b : Bool) (e a r s x y : Nat) (u : Wertung) (h : r ≤ s)
    (hx : mehrauslagen t p b e a r u = some x) (hy : mehrauslagen t p b e a s u = some y) : y ≤ x := by
  unfold mehrauslagen at hx hy
  split at hx
  · cases hx
  next c1 =>
    rw [ite_eq_right c1] at hy
    split at hx
    next c2 => rw [ite_eq_left c2] at hy; cases hx; cases hy; exact Nat.le_refl 0
    next c2 =>
      rw [ite_eq_right c2] at hy
      split at hx
      · cases hx
      split at hy
      · cases hy
      cases hx; cases hy; omega

example : mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 20000 15000 .ja = some 35000 ∧
    mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 20000 5000 .ja = some 45000 := by decide

end AustrianLawLean.OoeLVBG.Urlaubsvorgriff
