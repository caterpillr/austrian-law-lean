import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Starkstromwegegesetze: die sechs Gesetze und das Ende einer Frist

Gemeinsame Grundlage der Module unter `StWG`. Modelliert werden das Starkstromwegegesetz 1968 des Bundes (Gesetzesnummer
10006274, gilt für Leitungsanlagen über zwei oder mehrere Länder) und die Ausführungsgesetze von Wien (20000076),
Oberösterreich (10000094), Steiermark (20000344), Burgenland (10000091) und Vorarlberg (20000618). Die Gesetze von
Kärnten, Niederösterreich, Salzburg und Tirol sind nicht modelliert.

**Fristende.** Die Starkstromwegegesetze sagen nicht, ob eine Frist, die auf einen Samstag, Sonntag oder Feiertag fällt, am
nächsten Werktag endet. Das Modell verschiebt deshalb nicht still und lehnt die Verschiebung nicht still ab
(`fristOffen`): bis zum rechnerischen letzten Tag `ja`, nach dem verschobenen Tag (§ 903 ABGB, Art 5 EuFrÜb, über
`Grundlagen.MaterielleFrist.inFrist`) `nein`, dazwischen `offen`. Die Hemmung im Frühjahr 2020 betrifft Verfahrensfristen
und Verjährung; sie ist hier nicht eingerechnet, ein Vorbehalt für Fristen, die zwischen 22. März und 30. April 2020
liefen.

## Geltungsbeginn

Je Gesetz und Teil gilt die modellierte Fassung ab `fassungAb`; die Funktionen der anderen Module antworten für einen
früheren Stichtag mit `none`. Ältere Fassungen und Übergangsrecht sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Starkstromwegegesetze, gemeinsame Grundlage (sechs Gesetze, Fristende) | `fristOffen_bis_ende`

namespace AustrianLawLean.StWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die modellierten Starkstromwegegesetze. -/
inductive Gesetz where
  /-- Starkstromwegegesetz 1968 (Bund). -/
  | bund
  /-- Wiener Starkstromwegegesetz 1969. -/
  | wien
  /-- Oö. Starkstromwegegesetz 1970. -/
  | ooe
  /-- Steiermärkisches Starkstromwegegesetz 1971. -/
  | stmk
  /-- Burgenländisches Starkstromwegegesetz. -/
  | bgld
  /-- Starkstromwegegesetz Vorarlberg. -/
  | vbg
  deriving DecidableEq, Repr

/-- Die Teile der Gesetze, deren Fassungsdatum die Funktionen prüfen. -/
inductive Teil where
  | bewilligung
  | vorarbeiten
  | erloeschen
  | leitungsrecht
  | enteignung
  | strafe
  deriving DecidableEq, Repr

/-- Ab wann die modellierte Fassung eines Teils gilt. Für einen früheren Stichtag antworten die Funktionen mit `none`. -/
def fassungAb : Teil → Gesetz → Datum
  | _, .bund => ⟨2022, 1, 1⟩
  | _, .wien => ⟨2022, 8, 1⟩
  | _, .ooe => ⟨2024, 12, 1⟩
  | _, .stmk => ⟨2022, 3, 12⟩
  | _, .bgld => ⟨2014, 1, 1⟩
  | _, .vbg => ⟨2022, 7, 1⟩

/-- Gilt die modellierte Fassung am `stichtag`? -/
def giltAm (t : Teil) (g : Gesetz) (stichtag : Datum) : Bool := Datum.le (fassungAb t g) stichtag

/-- Ist eine Handlung am Tag `tag` noch in der Frist mit dem rechnerischen letzten Tag `ende`? Bis zum `ende` `ja`; danach
    `offen`, solange die Verschiebung nach § 903 ABGB noch reichen könnte, dann `nein`. -/
def fristOffen (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else match MaterielleFrist.inFrist Fristende.kalender2026 ende tag with
    | .nein => .nein
    | _ => .offen

/-- Bis zum rechnerischen letzten Tag ist die Frist gewahrt. -/
theorem fristOffen_bis_ende (ende tag : Datum) (h : Datum.le tag ende = true) : fristOffen ende tag = .ja := by
  simp [fristOffen, h]

/-- Nach dem rechnerischen letzten Tag steht die Frist nie als gewahrt fest. -/
theorem fristOffen_danach_nicht_ja (ende tag : Datum) (h : Datum.le tag ende = false) : fristOffen ende tag ≠ .ja := by
  unfold fristOffen
  rw [h]
  simp only [Bool.false_eq_true, ite_false]
  split <;> simp

/-- 10. Jänner 2029 ist ein Mittwoch: der Tag danach ist nicht mehr in der Frist. -/
example : fristOffen ⟨2029, 1, 10⟩ ⟨2029, 1, 10⟩ = .ja := by decide
example : fristOffen ⟨2029, 1, 10⟩ ⟨2029, 1, 11⟩ = .nein := by decide

/-- 13. Jänner 2029 ist ein Samstag: der Montag danach ist offen, der Dienstag nicht mehr. -/
example : fristOffen ⟨2029, 1, 13⟩ ⟨2029, 1, 15⟩ = .offen := by decide
example : fristOffen ⟨2029, 1, 13⟩ ⟨2029, 1, 16⟩ = .nein := by decide

end AustrianLawLean.StWG
