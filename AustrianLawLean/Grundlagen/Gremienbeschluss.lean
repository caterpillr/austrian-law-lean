import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lesarten

/-!
# Bausteine für Beschlüsse von Gremien: mehrere Lesarten, Vetorecht, schriftliches Veto

Gemeinsam für die Gesundheitsfondsgesetze der Länder (`StGFG2017/Beschlussfassung.lean`, `OoGFG2013/Beschlussfassung.lean`),
die das Vetorecht des Bundes gleich regeln (StGFG 2017 § 15 Abs 4 Z 5 und § 20 Abs 5; Oö. Gesundheitsfonds-Gesetz 2013
§ 9 Abs 2 Z 4 und § 12 Abs 2 Z 3). Die Wortlaute stehen in den beiden Modulen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Gremienbeschluss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Ergebnis mehrerer Lesarten: `ja`, wenn alle die Voraussetzung erfüllt sehen, `nein`, wenn keine, sonst
`offen`. Verallgemeinert `Grundlagen.Lesarten.sichtBool` auf beliebig viele Lesarten (`einig_zwei`). -/
def einig (lesarten : List Bool) : Wertung :=
  if lesarten.all (· == true) then .ja
  else if lesarten.all (· == false) then .nein
  else .offen

/-- Bei zwei Lesarten ist `einig` dieselbe Sicht wie `Grundlagen.Lesarten.sichtBool`. -/
theorem einig_zwei (a b : Bool) : einig [a, b] = Lesarten.sichtBool a b := by
  cases a <;> cases b <;> rfl

/-- Ein Beschluss mit Vetorecht: er bleibt nur dann ohne Wirkung, wenn das Veto ausgeübt wird **und** ein
Vetogrund vorliegt (Verstoß gegen das Recht, die Vereinbarungen, den Zielsteuerungsvertrag oder Beschlüsse der
Organe der Bundesgesundheitsagentur). -/
def mitVeto (beschluss ausgeuebt verstoss : Wertung) : Wertung :=
  beschluss.und (ausgeuebt.und verstoss).nicht

/-- Das schriftliche Veto des an der Sitzung verhinderten Bundes, „binnen einer Woche schriftlich und begründet“.
Wann die Woche beginnt, sagt der Wortlaut nicht (Lesart: mit dem Tag der Sitzung). Bis zum siebten Tag nach der
Sitzung ist es rechtzeitig; danach `offen`, weil ein späterer Beginn (etwa die Zustellung des Protokolls) und die
Verschiebung vom Wochenende nicht geregelt sind. Ohne Verhinderung an der Sitzung, ohne Schriftform oder ohne Begründung ist es kein solches Veto. Ein „zu spät“ gibt es
nicht, weil der Beginn der Woche nicht geregelt ist. -/
def schriftlichesVeto (sitzung eingang : Datum) (verhindert schriftlich begruendet : Bool) : Wertung :=
  if !(verhindert && schriftlich && begruendet) then .nein
  else if Datum.lt eingang sitzung then .offen
  else if Datum.le eingang (sitzung.plusTage 7) then .ja
  else .offen

/-- Wird das Veto nicht ausgeübt, ändert ein Verstoß nichts am Beschluss. -/
theorem ohne_ausuebung_bleibt (b v : Wertung) : mitVeto b .nein v = b := by
  cases b <;> cases v <;> rfl

/-- Ohne Verstoß ändert die Ausübung nichts am Beschluss. -/
theorem ohne_verstoss_bleibt (b a : Wertung) : mitVeto b a .nein = b := by
  cases b <;> cases a <;> rfl

/-- Ohne Schriftform oder Begründung ist es nie ein wirksames schriftliches Veto. -/
theorem veto_ohne_form (s e : Datum) : schriftlichesVeto s e true false true = .nein ∧ schriftlichesVeto s e true true false = .nein := by
  exact ⟨rfl, rfl⟩

/-- Wer an der Sitzung nicht verhindert war, hat dieses nachträgliche Vetorecht nicht. -/
theorem veto_ohne_verhinderung (s e : Datum) (a b : Bool) : schriftlichesVeto s e false a b = .nein := rfl

example : schriftlichesVeto ⟨2025, 6, 10⟩ ⟨2025, 6, 11⟩ false true true = .nein := veto_ohne_verhinderung _ _ _ _

/-- Sitzung am 10. Juni 2025: Eingang am 17. Juni rechtzeitig, am 18. Juni offen, am Vortag der Sitzung offen. -/
example : schriftlichesVeto ⟨2025, 6, 10⟩ ⟨2025, 6, 17⟩ true true true = .ja ∧
    schriftlichesVeto ⟨2025, 6, 10⟩ ⟨2025, 6, 18⟩ true true true = .offen ∧
    schriftlichesVeto ⟨2025, 6, 10⟩ ⟨2025, 6, 9⟩ true true true = .offen := by decide
example : mitVeto .ja .ja .ja = .nein ∧ mitVeto .ja .nein .ja = .ja ∧ mitVeto .ja .ja .offen = .offen := by decide
example : einig [true, true] = .ja ∧ einig [false, false] = .nein ∧ einig [true, false] = .offen := by decide

end AustrianLawLean.Grundlagen.Gremienbeschluss
