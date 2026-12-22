import AustrianLawLean.Jugendschutz.Ausgehzeiten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausgehzeiten der neun Jugendschutzgesetze: die Grenzminute

Fassung: wie `Jugendschutz.Ausgehzeiten` und die Module der Länder (`WrJSchG.Ausgehzeiten`, `BgldJSchG.Querschnitt`,
`KJSG.Querschnitt`, `NOeJG.Querschnitt`, `OoeJSchG.Querschnitt`, `SJG.Querschnitt`, `StJG.Querschnitt`,
`TJG.Querschnitt`, `VbgKJG.Querschnitt`); die Gesetzeszitate und Dokumentnummern stehen dort.

## Die Frage

Keines der neun Gesetze sagt, ob die Minute, mit der die Sperrzeit beginnt (etwa 23:00 Uhr), und die Minute, mit der sie endet
(5:00 Uhr), zur Sperrzeit gehören. Acht Länder schreiben ‚von … bis‘ (Wien, Burgenland, Niederösterreich, Steiermark und Oberösterreich
für die erlaubte, Kärnten, Salzburg und Vorarlberg für die verbotene Zeit), Tirol (§ 13 TJG, `LTI40042152`) ‚zwischen 23 Uhr und
5 Uhr‘, was eher dafür spricht, dass 23:00 und 5:00 Uhr nicht zur Sperrzeit gehören. Aus der Formulierung eines Landes als Verbot oder Erlaubnis
folgt nichts über die Endpunkte. Das Modell ordnet deshalb keinem Land eine Lesart zu: Anfang und Ende der Sperrzeit sind getrennte Parameter.
Es ist eine Wortlautfrage ohne eigenen Rechtssatz (nicht als Spannung geführt); die Rechtsprechung dazu wurde nicht gesucht.

## Modell

* `Grenzminute`: Gehört die Grenzminute selbst noch zur erlaubten Zeit (`erlaubt`) oder schon zur Sperrzeit (`verboten`)? `erlaubteZeitG anfang ende` hat
  je eine für den Beginn und das Ende der Sperrzeit. `erlaubteZeit` von `Jugendschutz.Ausgehzeiten` ist `erlaubteZeitG .erlaubt .erlaubt`.
* `erlaubteZeitW`: die Antwort ohne gewählte Lesart: `ja`, wenn es in jeder Lesart erlaubt ist, `nein`, wenn in keiner, sonst `offen`.

## Befunde (ohne Begleitung, Heimweg und Ausnahmen)

* **Außerhalb der Grenzminuten ist das Ergebnis in jeder Lesart dasselbe (`lesarten_gleich_ausser_grenzen`):** Grenzminuten sind 0:00, 1:00, 5:00, 21:00, 22:00
  und 23:00 Uhr; an ihnen kann es `offen` sein (`erlaubteZeitW_offen_nur_grenzminute`).
* **Für jede Lesart ist älter nie strenger (`erlaubteZeitG_monoton`)**, und bei gleicher Lesart bleibt die Standardgruppe eine Gruppe (`standard_gleichG`,
  ausgewiesen), und Oberösterreich und Salzburg sind nie großzügiger (`ooe_strenger_als_standardG`, `salzburg_strenger_als_standardG`).
* **Wenn die Länder verschieden gelesen werden (Wenn-dann, keine Zuordnung):** Liest man in Wien 23:00 Uhr als erlaubt und in Tirol als gesperrt, unterscheiden sich die
  beiden um 23:00 Uhr (`wien_tirol_2300_wenn`); liest man in Oberösterreich 5:00 Uhr als erlaubt und in Tirol als gesperrt, ist Oberösterreich dort nicht strenger
  (`ooe_nicht_strenger_als_tirol_wenn`). Auch bei beliebigen Lesarten beider Seiten kann die Ordnung ‚Oberösterreich strenger als die Standardgruppe‘ nur um 5:00 Uhr brechen
  (`ooe_standard_nur_um_5`).

## Nicht modelliert

* Begleitung, Heimweg, berufliche Tätigkeit, behördliche Beschränkungen (wie im Modul `Jugendschutz.Ausgehzeiten`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grenzminute der Ausgehzeiten: Anfang und Ende der Sperrzeit als Lesart, sonst offen | `erlaubteZeitG_monoton`, `lesarten_gleich_ausser_grenzen`, `ooe_standard_nur_um_5`

namespace AustrianLawLean.Jugendschutz

open Grundlagen
open Grundlagen.Wertung
open Grundlagen.Wertung.Wertung

/-- Lesart der Grenzminute: gehört sie zur erlaubten Zeit (`erlaubt`) oder zur Sperrzeit (`verboten`)? Lesart, nicht Gesetzesinhalt. -/
inductive Grenzminute
  | erlaubt
  | verboten
  deriving DecidableEq, Repr

/-- Die erlaubte Zeit ab `lo` (Ende der Sperrzeit) in der Lesart `g`. -/
def abG (g : Grenzminute) (lo t : Nat) : Bool :=
  match g with
  | .erlaubt => decide (lo ≤ t)
  | .verboten => decide (lo < t)

/-- Die erlaubte Zeit bis `hi` (Beginn der Sperrzeit) in der Lesart `g`. -/
def bisG (g : Grenzminute) (hi t : Nat) : Bool :=
  match g with
  | .erlaubt => decide (t ≤ hi)
  | .verboten => decide (t < hi)

/-- Erlaubte Zeit von `lo` bis `hi` in Minuten, über Mitternacht, wenn `hi < lo` (wie `Uhrzeit.zwischen`); `anfang` liest den Beginn der Sperrzeit (`hi`),
    `ende` ihr Ende (`lo`). -/
def zeitG (anfang ende : Grenzminute) (lo hi t : Nat) : Bool :=
  if lo ≤ hi then abG ende lo t && bisG anfang hi t else abG ende lo t || bisG anfang hi t

/-- Die erlaubte Zeit eines Landes in den Lesarten `anfang` und `ende`: Tabelle von `erlaubteZeit_minuten` (Standardgruppe: unter 14 Jahren 5:00 bis 23:00,
    14 und 15 Jahre 5:00 bis 1:00, ab 16 frei; Oberösterreich 22:00 und 0:00; Salzburg zusätzlich unter 12 Jahren bis 21:00). -/
def erlaubteZeitG (anfang ende : Grenzminute) (land : Bundesland) (alter : Nat) (t : Uhrzeit) : Bool :=
  let m := t.minute
  match land with
  | .oberoesterreich =>
      if alter < 14 then zeitG anfang ende 300 1320 m else if alter < 16 then zeitG anfang ende 300 0 m else true
  | .salzburg =>
      if alter < 12 then zeitG anfang ende 300 1260 m else if alter < 14 then zeitG anfang ende 300 1380 m
      else if alter < 16 then zeitG anfang ende 300 60 m else true
  | _ =>
      if alter < 14 then zeitG anfang ende 300 1380 m else if alter < 16 then zeitG anfang ende 300 60 m else true

/-- Die Antwort ohne gewählte Lesart: `ja`, wenn es in jeder Lesart erlaubt ist, `nein`, wenn in keiner, sonst `offen`. -/
def erlaubteZeitW (land : Bundesland) (alter : Nat) (t : Uhrzeit) : Wertung :=
  if erlaubteZeitG .verboten .verboten land alter t then ja
  else if erlaubteZeitG .erlaubt .erlaubt land alter t then offen
  else nein

/-- **Die Lesarten liegen zwischen der strengsten und der weitesten:** Was streng gelesen erlaubt ist, ist in jeder Lesart erlaubt, und was in
    irgendeiner erlaubt ist, ist weit gelesen erlaubt (jedes Land, Alter, jede Uhrzeit). -/
theorem lesarten_dazwischen (a e : Grenzminute) (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    (erlaubteZeitG .verboten .verboten land alter t = true → erlaubteZeitG a e land alter t = true) ∧
    (erlaubteZeitG a e land alter t = true → erlaubteZeitG .erlaubt .erlaubt land alter t = true) := by
  have := t.gueltig
  cases a <;> cases e <;> cases land <;>
    (simp only [erlaubteZeitG, zeitG, abG, bisG] <;>
      by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;>
      simp [h12, h14, h16] <;> omega)

/-- **Mit beiden Grenzen erlaubt ist `erlaubteZeitG` genau die `erlaubteZeit` von `Jugendschutz.Ausgehzeiten`.** -/
theorem erlaubteZeitG_erlaubt (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeitG .erlaubt .erlaubt land alter t = erlaubteZeit land alter t := by
  have key : erlaubteZeitG .erlaubt .erlaubt land alter t = true ↔ erlaubteZeit land alter t = true := by
    rw [erlaubteZeit_minuten]
    have := t.gueltig
    cases land <;>
      (simp only [erlaubteZeitG, zeitG, abG, bisG, istStandard] <;>
      by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;>
        simp [h12, h14, h16] <;> omega)
  cases h1 : erlaubteZeitG .erlaubt .erlaubt land alter t <;> cases h2 : erlaubteZeit land alter t <;> simp_all

/-- **Außerhalb der Grenzminuten ist das Ergebnis in jeder Lesart dasselbe:** Liegt die Uhrzeit nicht auf 0:00, 1:00, 5:00, 21:00, 22:00 oder 23:00 Uhr, stimmen alle Lesarten überein. -/
theorem lesarten_gleich_ausser_grenzen (a e a' e' : Grenzminute) (land : Bundesland) (alter : Nat) (t : Uhrzeit)
    (h0 : t.minute ≠ 0) (h1 : t.minute ≠ 60) (h5 : t.minute ≠ 300) (h21 : t.minute ≠ 1260)
    (h22 : t.minute ≠ 1320) (h23 : t.minute ≠ 1380) :
    erlaubteZeitG a e land alter t = erlaubteZeitG a' e' land alter t := by
  have key : erlaubteZeitG a e land alter t = true ↔ erlaubteZeitG a' e' land alter t = true := by
    have := t.gueltig
    cases a <;> cases e <;> cases a' <;> cases e' <;> cases land <;>
      (simp only [erlaubteZeitG, zeitG, abG, bisG] <;>
      by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;>
        simp [h12, h14, h16] <;> omega)
  cases h1 : erlaubteZeitG a e land alter t <;> cases h2 : erlaubteZeitG a' e' land alter t <;> simp_all

/-- `offen` kommt nur an den Grenzminuten vor. -/
theorem erlaubteZeitW_offen_nur_grenzminute (land : Bundesland) (alter : Nat) (t : Uhrzeit) (h : erlaubteZeitW land alter t = offen) :
    t.minute = 0 ∨ t.minute = 60 ∨ t.minute = 300 ∨ t.minute = 1260 ∨ t.minute = 1320 ∨ t.minute = 1380 := by
  refine Classical.byContradiction (fun hn => ?_)
  simp only [not_or] at hn
  obtain ⟨h0, h1, h5, h21, h22, h23⟩ := hn
  have := lesarten_gleich_ausser_grenzen .verboten .verboten .erlaubt .erlaubt land alter t h0 h1 h5 h21 h22 h23
  unfold erlaubteZeitW at h
  rw [this] at h
  cases hw : erlaubteZeitG .erlaubt .erlaubt land alter t <;> simp [hw] at h

/-- `ja` heißt: in jeder Lesart erlaubt; `nein` heißt: in keiner. -/
theorem erlaubteZeitW_entschieden (a e : Grenzminute) (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    (erlaubteZeitW land alter t = ja → erlaubteZeitG a e land alter t = true) ∧
    (erlaubteZeitW land alter t = nein → erlaubteZeitG a e land alter t = false) := by
  have h := lesarten_dazwischen a e land alter t
  unfold erlaubteZeitW
  cases hv : erlaubteZeitG .verboten .verboten land alter t <;> cases hw : erlaubteZeitG .erlaubt .erlaubt land alter t <;>
    cases hg : erlaubteZeitG a e land alter t <;> simp_all

/-- **Für jede Lesart ist älter nie strenger:** Ist eine Uhrzeit für ein Alter erlaubt, dann für jedes höhere Alter auch (jedes Land, jede Uhrzeit). -/
theorem erlaubteZeitG_monoton (a e : Grenzminute) (land : Bundesland) {j k : Nat} (t : Uhrzeit) (hjk : j ≤ k)
    (h : erlaubteZeitG a e land j t = true) : erlaubteZeitG a e land k t = true := by
  have := t.gueltig
  revert h
  cases a <;> cases e <;> cases land <;>
    (simp only [erlaubteZeitG, zeitG, abG, bisG] <;>
      by_cases h12 : j < 12 <;> by_cases h14 : j < 14 <;> by_cases h16 : j < 16 <;>
      by_cases k12 : k < 12 <;> by_cases k14 : k < 14 <;> by_cases k16 : k < 16 <;>
      simp [h12, h14, h16, k12, k14, k16] <;> omega)

/-- Die Standardgruppe (alle Länder außer Oberösterreich und Salzburg) hat bei gleicher Lesart dieselbe erlaubte Zeit (ausgewiesen: ein Zweig der Definition). -/
theorem standard_gleichG (a e : Grenzminute) (land : Bundesland) (h : istStandard land = true) (alter : Nat) (t : Uhrzeit) :
    erlaubteZeitG a e land alter t = erlaubteZeitG a e .wien alter t := by
  cases land <;> simp [istStandard] at h <;> rfl

/-- Was in Oberösterreich erlaubt ist, ist bei gleicher Lesart auch in der Standardgruppe erlaubt. -/
theorem ooe_strenger_als_standardG (a e : Grenzminute) (land : Bundesland) (h : istStandard land = true) (alter : Nat)
    (t : Uhrzeit) (ho : erlaubteZeitG a e .oberoesterreich alter t = true) : erlaubteZeitG a e land alter t = true := by
  rw [standard_gleichG a e land h]
  have := t.gueltig
  revert ho
  cases a <;> cases e <;>
    (simp only [erlaubteZeitG, zeitG, abG, bisG] <;>
      by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;> simp [h14, h16] <;> omega)

/-- Was in Salzburg erlaubt ist, ist bei gleicher Lesart auch in der Standardgruppe erlaubt. -/
theorem salzburg_strenger_als_standardG (a e : Grenzminute) (land : Bundesland) (h : istStandard land = true) (alter : Nat)
    (t : Uhrzeit) (hs : erlaubteZeitG a e .salzburg alter t = true) : erlaubteZeitG a e land alter t = true := by
  rw [standard_gleichG a e land h]
  have := t.gueltig
  revert hs
  cases a <;> cases e <;>
    (simp only [erlaubteZeitG, zeitG, abG, bisG] <;>
      by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;>
      simp [h12, h14, h16] <;> omega)

/-- **Wenn** Wien 23:00 Uhr noch zur erlaubten und Tirol schon zur Sperrzeit zählt, unterscheiden sich die beiden für 13-Jährige um 23:00 Uhr. -/
theorem wien_tirol_2300_wenn (e e' : Grenzminute) :
    erlaubteZeitG .erlaubt e .wien 13 (Uhrzeit.um 23 0) = true ∧ erlaubteZeitG .verboten e' .tirol 13 (Uhrzeit.um 23 0) = false := by
  cases e <;> cases e' <;> decide

/-- **Wenn** Oberösterreich 5:00 Uhr schon zur erlaubten und Tirol noch zur Sperrzeit zählt, ist Oberösterreich um 5:00 Uhr nicht strenger als Tirol. -/
theorem ooe_nicht_strenger_als_tirol_wenn (a a' : Grenzminute) :
    erlaubteZeitG a .erlaubt .oberoesterreich 13 (Uhrzeit.um 5 0) = true ∧
    erlaubteZeitG a' .verboten .tirol 13 (Uhrzeit.um 5 0) = false := by
  cases a <;> cases a' <;> decide

/-- **Auch bei verschiedenen Lesarten beider Seiten bricht ‚Oberösterreich strenger als die Standardgruppe‘ nur um 5:00 Uhr:** Ist etwas in Oberösterreich
    erlaubt, in einem Land der Standardgruppe aber nicht, ist es 5:00 Uhr, das Alter unter 16, und das Land zählt 5:00 Uhr noch zur Sperrzeit. -/
theorem ooe_standard_nur_um_5 (a e a' e' : Grenzminute) (land : Bundesland) (h : istStandard land = true) (alter : Nat) (t : Uhrzeit)
    (ho : erlaubteZeitG a e .oberoesterreich alter t = true) (hn : erlaubteZeitG a' e' land alter t = false) :
    t.minute = 300 ∧ alter < 16 ∧ e' = .verboten := by
  rw [standard_gleichG a' e' land h] at hn
  have := t.gueltig
  revert ho hn
  cases a <;> cases e <;> cases a' <;> cases e' <;>
    (simp only [erlaubteZeitG, zeitG, abG, bisG] <;>
      by_cases h14 : alter < 14 <;> by_cases h16 : alter < 16 <;> simp [h14, h16] <;> omega)

/-- Beispiel: Um 23:00 Uhr ist es für 13-Jährige in Wien offen, um 22:59 Uhr erlaubt, um 23:01 Uhr verboten. -/
example : erlaubteZeitW .wien 13 (Uhrzeit.um 23 0) = offen ∧ erlaubteZeitW .wien 13 (Uhrzeit.um 22 59) = ja ∧
    erlaubteZeitW .wien 13 (Uhrzeit.um 23 1) = nein ∧ erlaubteZeitW .oberoesterreich 13 (Uhrzeit.um 22 0) = offen := by decide

end AustrianLawLean.Jugendschutz
