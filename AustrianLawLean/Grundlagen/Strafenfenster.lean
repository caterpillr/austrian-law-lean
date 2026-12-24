import AustrianLawLean.Grundlagen.Datum

/-!
# Verwaltungsstrafen und Fünfjahresfenster (reine Logik)

Dieses Modul zitiert keine Norm und keine Entscheidung. Es enthält die Bausteine, die `BSG.Strafen` und `GSG.Strafen` für die
Wortfolge ‚innerhalb von fünf Jahren mindestens … bestraft worden‘ gemeinsam benützen: eine Strafe mit Datum und Betrag, die
Rückschau vom Entziehungsdatum (`imFenster`) und den Abstand zwischen den Strafen (`abErster`). Welche der beiden Lesarten
gilt, entscheidet das Modul nicht; das tun die Aufrufer.

Annahme (Zählweise): Der fünfte Jahrestag zählt mit; der 29. Februar wird in Jahren ohne Schalttag zum 28. Februar
(`Datum.plusJahre`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verwaltungsstrafe mit Datum und Betrag, Fünfjahresfenster in zwei Lesarten (reine Logik, keine Norm) | `fenster_schaltjahr`

namespace AustrianLawLean.Grundlagen.Strafenfenster

open AustrianLawLean.Grundlagen

/-- Eine Verwaltungsstrafe mit Datum und Betrag in Euro-Cent. -/
structure Strafe where
  /-- Tag, an dem die Strafe verhängt wurde (die Rechtskraft liegt nicht davor). -/
  datum : Datum
  /-- Verhängte Geldstrafe in Euro-Cent. Eine Strafe in Schilling (vor 2002) gibt der Aufrufer umgerechnet ein; die Umrechnung
  rechnet das Modell nicht (Kurs nicht gelesen). -/
  cent : Nat
  deriving DecidableEq, Repr

/-- Lesart A (Rückschau): eine Strafe zählt, wenn sie in den fünf Jahren vor dem Entziehungsdatum verhängt wurde, höchstens am
Entziehungsdatum selbst. -/
def imFenster (entziehung : Datum) (s : Strafe) : Bool :=
  Datum.le s.datum entziehung && Datum.le entziehung (s.datum.plusJahre 5)

/-- Lesart B (Abstand): die Strafen, die ab `erste` innerhalb von fünf Jahren verhängt wurden, höchstens bis zum
Entziehungsdatum; dieses kann beliebig spät liegen. -/
def abErster (entziehung : Datum) (erste : Strafe) (strafen : List Strafe) : List Strafe :=
  strafen.filter fun s =>
    Datum.le s.datum entziehung && Datum.le erste.datum s.datum && Datum.le s.datum (erste.datum.plusJahre 5)

/-- Beide Lesarten am Schalttag: Eine Strafe vom 29. Februar 2016 zählt in der Rückschau am 28. Februar 2021, am 1. März 2021
nicht mehr. Eine Strafe vom 28. Februar 2019 zählt am 29. Februar 2024 nicht mehr, am 28. Februar 2024 noch. Für den Abstand
zwischen den Strafen gilt dieselbe Klemmregel. -/
theorem fenster_schaltjahr :
    imFenster { jahr := 2021, monat := 2, tag := 28 } ⟨{ jahr := 2016, monat := 2, tag := 29 }, 0⟩ = true ∧
    imFenster { jahr := 2021, monat := 3, tag := 1 } ⟨{ jahr := 2016, monat := 2, tag := 29 }, 0⟩ = false ∧
    imFenster { jahr := 2024, monat := 2, tag := 29 } ⟨{ jahr := 2019, monat := 2, tag := 28 }, 0⟩ = false ∧
    imFenster { jahr := 2024, monat := 2, tag := 28 } ⟨{ jahr := 2019, monat := 2, tag := 28 }, 0⟩ = true ∧
    (abErster { jahr := 2024, monat := 2, tag := 29 } ⟨{ jahr := 2019, monat := 2, tag := 28 }, 0⟩
        [⟨{ jahr := 2024, monat := 2, tag := 29 }, 0⟩]).length = 0 := by
  decide

/-- Ränder beider Lesarten: Eine Strafe vom Entziehungsdatum zählt, eine spätere nicht. Beim Abstand zählen die erste Strafe
selbst, eine am fünften Jahrestag und eine am Entziehungsdatum; eine frühere, eine nach dem Jahrestag und eine nach dem
Entziehungsdatum zählen nicht. -/
theorem fenster_raender :
    imFenster { jahr := 2010, monat := 6, tag := 1 } ⟨{ jahr := 2010, monat := 6, tag := 1 }, 0⟩ = true ∧
    imFenster { jahr := 2010, monat := 6, tag := 1 } ⟨{ jahr := 2010, monat := 6, tag := 2 }, 0⟩ = false ∧
    (abErster { jahr := 2015, monat := 1, tag := 1 } ⟨{ jahr := 2010, monat := 1, tag := 1 }, 0⟩
        [⟨{ jahr := 2009, monat := 12, tag := 31 }, 1⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 2⟩,
          ⟨{ jahr := 2015, monat := 1, tag := 1 }, 3⟩, ⟨{ jahr := 2015, monat := 1, tag := 2 }, 4⟩]).map (·.cent) = [2, 3] ∧
    (abErster { jahr := 2012, monat := 1, tag := 1 } ⟨{ jahr := 2010, monat := 1, tag := 1 }, 0⟩
        [⟨{ jahr := 2012, monat := 1, tag := 1 }, 1⟩, ⟨{ jahr := 2012, monat := 1, tag := 2 }, 2⟩]).map (·.cent) = [1] := by
  decide

end AustrianLawLean.Grundlagen.Strafenfenster
