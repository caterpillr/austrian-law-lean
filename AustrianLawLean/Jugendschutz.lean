import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.WrJSchG.Ausgehzeiten
import AustrianLawLean.WrJSchG.Verbote
import AustrianLawLean.WrJSchG.Strafen

/-!
# Jugendschutz nach Bundesland

Jugendschutz ist Landesrecht: Jedes der neun Länder hat ein eigenes Gesetz, und die Regeln
unterscheiden sich (Ausgehzeiten, Alkohol, Strafen). Eine Frage wie „darf mein Kind mit 16 Bier
kaufen?“ braucht daher das Land als Kontext.

Diese Datei wählt nach dem Land das Gesetz aus. Bisher ist nur Wien modelliert (Wiener
Jugendschutzgesetz 2002, Ordner `WrJSchG`); für die anderen Länder ist die Antwort `none`: „weiß das
Modell nicht“, nicht „erlaubt“. Die Begriffe (Ort, Stoff, Aufenthalt) kommen vorläufig aus dem Wiener
Gesetz. Kommen weitere Länder dazu, wandern die gemeinsamen Begriffe nach `Grundlagen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Jugendschutz

open Grundlagen WrJSchG

/-- Darf ein junger Mensch dieses Alters den Stoff an diesem Ort erwerben, besitzen oder
    konsumieren? `none`: Das Gesetz dieses Landes ist nicht modelliert. -/
def darf (land : Bundesland) (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) : Option Bool :=
  match land with
  | .wien => some (!stoffVerboten alter s h o false)
  | _ => none

/-- Darf man einem Menschen dieses Alters den Stoff an diesem Ort abgeben (verkaufen, schenken …)? -/
def darfAbgeben (land : Bundesland) (alter : Nat) (s : Stoff) (o : Ort) : Option Bool :=
  match land with
  | .wien => some (!abgabeVerboten alter s o)
  | _ => none

/-- Ist der Aufenthalt erlaubt (Ausgehzeiten)? -/
def aufenthaltErlaubt (land : Bundesland) (a : Aufenthalt) : Option Bool :=
  match land with
  | .wien => some a.erlaubt
  | _ => none

/-- Welche Strafrahmen drohen bei einer Übertretung? -/
def strafen (land : Bundesland) (t : Taeter) : Option (List Folge) :=
  match land with
  | .wien => some (WrJSchG.strafen t)
  | _ => none

/-- Außer für Wien weiß das Modell nichts; es antwortet dann nie mit „erlaubt“ oder „verboten“. -/
theorem nur_wien (land : Bundesland) (h : land ≠ .wien) (alter : Nat) (s : Stoff) (hd : Handlung)
    (o : Ort) : darf land alter s hd o = none ∧ darfAbgeben land alter s o = none := by
  cases land <;> simp_all [darf, darfAbgeben]

end AustrianLawLean.Jugendschutz
