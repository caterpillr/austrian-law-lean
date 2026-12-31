import AustrianLawLean.StBSpGDVO.Ausbildung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkische Bergsportgesetz-Durchführungsverordnung: Winter- und Sommereignungstest der Berg- und Schiführerausbildung (§ 8 Abs 2 und 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark (Gesetzesnummer 20001769, Zitat „StBSpG-DVO“), § 8 (`LST40031404`), in Kraft seit 13. November 2023
(§ 45), Gesamtfassung abgerufen am 29. Dezember 2026.

Zitate (wörtlich):
* **§ 8 Abs 2 Z 1**: „Aufstieg: 1000 Höhenmeter mit Tourenschi innerhalb von 1 Stunde und 45 Minuten;“
* **§ 8 Abs 2 Z 3**: „Eisklettern: zwei Prüfungstouren mit vorgesetzten Zwischensicherungen im Grad WI 4+;“
* **§ 8 Abs 3 Z 1**: „Sportklettern: zwei Prüfungstouren im Grad 6 b+ (on sight);“
* **§ 8 Abs 3 Z 2**: „Felsklettern alpin: zwei Prüfungstouren im Grad 6+ der UIAA-Bewertungsskala mit mobilen Sicherungsmitteln;“
* **§ 8 Abs 3 Z 5**: „15 alpinen Felstouren mit mindestens 300 m Wandhöhe im Grad 5 UIAA oder höher, wobei es sich nicht um eingebohrte Plaisirrouten handeln darf; fünf Mehrseillängen-Sportklettertouren im Schwierigkeitsgrad mindestens 6+ UIAA“
  und „fünf Eisfälle mindestens WI 4 und 100 m Höhe; 15 Schitouren oder Schihochtouren und eine mindestens durchgängig fünftägige Schihochtouren-Durchquerung.“

RIS-Judikatur: Abfragen nach „StBSpG-DVO“ (LVwG) und „StBSpG“ (VwGH) am 30. Dezember 2026, je null Rechtssätze.

## Geltungsbeginn

§ 45: Inkrafttreten am 13. November 2023 (`Ausbildung.fassungAb`). `eignungstestAm` führt den Stichtag des Eignungstests; die übrigen
Funktionen beschreiben den Wortlaut dieser Fassung. Übergangsbestimmungen enthält die Verordnung nicht.

## Annahmen und Lesarten

1. **„umfasst jedenfalls“** (Abs 2 und 3): Die genannten Teile sind Mindestinhalt. Das Modell prüft, ob die genannten Leistungen vorliegen; dass sie
   als Prüfung bestanden sind, beurteilt die Prüfungsstelle (Eingaben).
2. **Grade:** Die UIAA-Grade werden in Dritteln gezählt (5- = 14, 5 = 15, 5+ = 16). Ob „5-“ zu „Grad 5 UIAA oder höher“ zählt, sagt der Text nicht:
   Es wird mit und ohne 5- gezählt, bei Abweichung `offen`.
3. **„dies alles in verschiedenen Gebirgsgruppen und im Schwierigkeitsgrad 3 und höher“** bezieht sich auf die zehn Eis- und Hochtouren (oder
   mehr) und bleibt als eine Wertung `verschiedeneGruppen`.
4. **„fünftägige … Durchquerung“:** mindestens fünf Tage am Stück.
5. **Gegenlesart zu 3:** Liest man „dies alles“ auf die ganze Aufzählung, müssten auch die Fels- und Sportklettertouren in verschiedenen
   Gebirgsgruppen liegen; die Eingabe `verschiedeneGruppen` ist dann über alle zu beurteilen.
6. **Ersetzter schisportlicher Teil (§ 34 Abs 2 Satz 1, § 35 Abs 2 und 3):** Welche Teile des Wintertests „schisportlich“ sind, sagt der Text
   nicht. Ist der Teil anerkannt, ergibt ein fehlender Aufstieg (Abs 2 Z 1) `offen` statt `nein`; die Schitechnik (Z 2) ist dann nicht in
   `uebrige` mitzuzählen.

## Nicht modelliert

* § 8 Abs 2 Z 2 (Schitechnik nach dem Österreichischen Schilehrplan) und Z 4 (Eisparcours), Abs 3 Z 3 und 4 (Felsparcours, Tourenbericht im
  Einzelgespräch): Beurteilung ohne Rechenregel.
* Die Qualität „Westalpentouren“, „kombinierte Touren“ usw. der Eis- und Hochtourenliste: die Zahl der Touren ist die Eingabe.
-/
-- Modultabelle: § 8 Abs 2 und 3 StBSpG-DVO (Eignungstest, Tourennachweis) | `stmk_nachweis_braucht_felstouren`, `stmk_felstour_monoton`

namespace AustrianLawLean.StBSpGDVO.Eignungstest

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StBSpGDVO.Ausbildung

/-- Eine alpine Felstour des Tourenberichts (§ 8 Abs 3 Z 5). Der Grad in Dritteln (5- = 14, 5 = 15, 5+ = 16). -/
structure Felstour where
  wandhoeheM : Nat
  gradDrittel : Nat
  eingebohrtePlaisirroute : Bool

/-- Zählt die Tour, wenn die Grenze beim Grad `grenze` gezogen wird? -/
def Felstour.zaehltAb (grenze : Nat) (t : Felstour) : Bool :=
  300 ≤ t.wandhoeheM && grenze ≤ t.gradDrittel && !t.eingebohrtePlaisirroute

/-- § 8 Abs 3 Z 5 erster Halbsatz: 15 Felstouren. `ja`, wenn 15 Touren ab Grad 5 vorliegen; `nein`, wenn selbst mit 5- keine 15 vorliegen. -/
def felstourenErfuellt (touren : List Felstour) : Wertung :=
  if 15 ≤ (touren.filter (Felstour.zaehltAb 15)).length then .ja
  else if 15 ≤ (touren.filter (Felstour.zaehltAb 14)).length then .offen
  else .nein

/-- Die weiteren Mengen des Tourenberichts (§ 8 Abs 3 Z 5). -/
structure Tourenbericht where
  /-- „Nachweis eigenverantwortlicher Ausübung alpiner Tätigkeit in Wechselführung“ (§ 8 Abs 3 Z 5). -/
  wechselfuehrung : Wertung := .offen
  felstouren : List Felstour
  /-- Mehrseillängen-Sportklettertouren mit Schwierigkeit mindestens 6+ UIAA. -/
  mslSportklettertouren6plus : Nat
  /-- Eis- bzw. Hochtouren (verschiedene Touren, Schwierigkeit 3 oder höher). -/
  eisHochtouren : Nat
  /-- Die verschiedenen Gebirgsgruppen (Lesart 3). -/
  verschiedeneGruppen : Wertung := .offen
  /-- Eisfälle mit mindestens WI 4 und 100 m Höhe. -/
  eisfaelleWi4Hundert : Nat
  schitouren : Nat
  /-- Längste durchgängige Schihochtouren-Durchquerung in Tagen. -/
  durchquerungTage : Nat

/-- Die Zahlenmindestmengen ohne die Felstouren: 5 Sportklettertouren, 10 Eis- und Hochtouren, 5 Eisfälle, 15 Schitouren, 5 Tage Durchquerung. -/
def Tourenbericht.mengen (b : Tourenbericht) : Bool :=
  5 ≤ b.mslSportklettertouren6plus && 10 ≤ b.eisHochtouren && 5 ≤ b.eisfaelleWi4Hundert && 15 ≤ b.schitouren && 5 ≤ b.durchquerungTage

/-- § 8 Abs 3 Z 5: der Nachweis. Fehlt eine Zahl, ist er nicht erbracht; sonst entscheiden die Felstouren und die Gebirgsgruppen. -/
def tourenberichtErfuellt (b : Tourenbericht) : Wertung :=
  if !b.mengen then .nein
  else match felstourenErfuellt b.felstouren, b.verschiedeneGruppen, b.wechselfuehrung with
    | .nein, _, _ => .nein
    | _, .nein, _ => .nein
    | _, _, .nein => .nein
    | .ja, .ja, .ja => .ja
    | _, _, _ => .offen

/-- **Satz (Zahlen sind notwendig):** Ohne die Mengen ist der Nachweis nicht erbracht. -/
theorem stmk_nachweis_braucht_mengen (b : Tourenbericht) (h : b.mengen = false) : tourenberichtErfuellt b = .nein := by
  simp [tourenberichtErfuellt, h]

/-- **Satz (Felstouren sind notwendig):** Ist der Nachweis erbracht, sind mindestens 15 Felstouren ab Grad 5 gegeben. -/
theorem stmk_nachweis_braucht_felstouren (b : Tourenbericht) (h : tourenberichtErfuellt b = .ja) :
    15 ≤ (b.felstouren.filter (Felstour.zaehltAb 15)).length := by
  have hf : felstourenErfuellt b.felstouren = .ja := by
    unfold tourenberichtErfuellt at h
    split at h
    · cases h
    · cases hx : felstourenErfuellt b.felstouren <;> cases hy : b.verschiedeneGruppen <;> cases hz : b.wechselfuehrung <;> simp_all
  unfold felstourenErfuellt at hf
  by_cases h15 : 15 ≤ (b.felstouren.filter (Felstour.zaehltAb 15)).length
  · exact h15
  · rw [ite_eq_right h15] at hf
    split at hf <;> cases hf

/-- **Satz (Höhe und Grad zählen nur nach oben):** Eine Tour, die bei Grad 5 zählt, zählt auch mit größerer Wandhöhe und höherem Grad. -/
theorem stmk_felstour_monoton (t : Felstour) (h g : Nat) (ht : t.zaehltAb 15 = true) (hh : t.wandhoeheM ≤ h) (hg : t.gradDrittel ≤ g) :
    Felstour.zaehltAb 15 { t with wandhoeheM := h, gradDrittel := g } = true := by
  simp only [Felstour.zaehltAb, Bool.and_eq_true, decide_eq_true_eq] at ht ⊢
  exact ⟨⟨by omega, by omega⟩, ht.2⟩

/-- Die Prüfungstouren der Eignungstests (§ 8 Abs 2 Z 3, Abs 3 Z 1 und 2): je zwei. -/
structure Pruefungstouren where
  /-- Eisklettern mit vorgesetzten Zwischensicherungen im Grad WI 4+. -/
  eisklettern : Nat
  /-- Sportklettern on sight im Grad 6b+. -/
  sportklettern : Nat
  /-- Alpines Felsklettern im Grad 6+ UIAA mit mobilen Sicherungsmitteln. -/
  felsklettern : Nat

/-- Die Zahlen: in jeder Disziplin zwei Prüfungstouren. -/
def pruefungstourenErfuellt (p : Pruefungstouren) : Bool := 2 ≤ p.eisklettern && 2 ≤ p.sportklettern && 2 ≤ p.felsklettern

/-- § 8 Abs 2 und 3 mit Stichtag (Tag des Eignungstests): Aufstieg (Abs 2 Z 1), Prüfungstouren, Tourenbericht und die Teile ohne Rechenregel
(Schitechnik, Eisparcours, Felsparcours, Einzelgespräch) als Wertung `uebrige`. `schisportlichErsetzt`: der schisportliche Teil ist nach § 34
Abs 2 oder § 35 Abs 2 oder 3 anerkannt (Lesart 6). Vor dem 13. November 2023 keine Aussage. -/
def eignungstestAm (stichtag : Datum) (aufstiegHm aufstiegMin : Nat) (p : Pruefungstouren) (b : Tourenbericht) (uebrige : Wertung)
    (schisportlichErsetzt : Bool) : Option Wertung :=
  if Datum.lt stichtag fassungAb then none
  else some (if (!aufstiegOk aufstiegHm aufstiegMin && !schisportlichErsetzt) || !pruefungstourenErfuellt p then .nein
    else match tourenberichtErfuellt b, uebrige with
      | .nein, _ => .nein
      | _, .nein => .nein
      | .ja, .ja => if aufstiegOk aufstiegHm aufstiegMin then .ja else .offen
      | _, _ => .offen)

/-! ## Beispiele -/

/-- Eine zählende Tour: 300 m, Grad 5, nicht eingebohrt. -/
def musterTour : Felstour := ⟨300, 15, false⟩

/-- Ein Tourenbericht, der jede Zahl genau erreicht. -/
def musterBericht : Tourenbericht :=
  { wechselfuehrung := .ja, felstouren := List.replicate 15 musterTour, mslSportklettertouren6plus := 5, eisHochtouren := 10, verschiedeneGruppen := .ja,
    eisfaelleWi4Hundert := 5, schitouren := 15, durchquerungTage := 5 }

example : tourenberichtErfuellt musterBericht = .ja := by decide
example : tourenberichtErfuellt { musterBericht with verschiedeneGruppen := .offen } = .offen := by decide
example : tourenberichtErfuellt { musterBericht with verschiedeneGruppen := .nein } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with felstouren := List.replicate 14 musterTour } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with felstouren := List.replicate 14 musterTour ++ [⟨300, 14, false⟩] } = .offen := by decide
example : tourenberichtErfuellt { musterBericht with felstouren := List.replicate 14 musterTour ++ [⟨299, 15, false⟩] } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with felstouren := List.replicate 14 musterTour ++ [⟨300, 15, true⟩] } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with mslSportklettertouren6plus := 4 } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with eisHochtouren := 9 } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with eisfaelleWi4Hundert := 4 } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with schitouren := 14 } = .nein := by decide
example : tourenberichtErfuellt { musterBericht with durchquerungTage := 4 } = .nein := by decide
example : felstourenErfuellt (List.replicate 15 musterTour) = .ja := by decide
example : pruefungstourenErfuellt ⟨2, 2, 2⟩ = true ∧ pruefungstourenErfuellt ⟨2, 1, 2⟩ = false := by decide
example : musterTour.zaehltAb 15 = true ∧ Felstour.zaehltAb 15 ⟨301, 16, false⟩ = true := by decide

example : eignungstestAm ⟨2023, 11, 12⟩ 1000 105 ⟨2, 2, 2⟩ musterBericht .ja false = none := by decide
example : eignungstestAm ⟨2023, 11, 13⟩ 1000 105 ⟨2, 2, 2⟩ musterBericht .ja false = some .ja := by decide
example : eignungstestAm ⟨2024, 1, 1⟩ 1000 106 ⟨2, 2, 2⟩ musterBericht .ja false = some .nein := by decide
example : eignungstestAm ⟨2024, 1, 1⟩ 1000 105 ⟨1, 2, 2⟩ musterBericht .ja false = some .nein := by decide
example : eignungstestAm ⟨2024, 1, 1⟩ 1000 105 ⟨2, 2, 2⟩ musterBericht .offen false = some .offen := by decide
example : eignungstestAm ⟨2024, 1, 1⟩ 0 0 ⟨2, 2, 2⟩ musterBericht .ja true = some .offen := by decide
example : tourenberichtErfuellt { musterBericht with wechselfuehrung := .offen } = .offen := by decide
example : tourenberichtErfuellt { musterBericht with wechselfuehrung := .nein } = .nein := by decide

end AustrianLawLean.StBSpGDVO.Eignungstest
