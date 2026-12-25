import AustrianLawLean.VbgKJG.Querschnitt

/-!
# Vorarlberger Kinder- und Jugendgesetz: Übertretung nur in der Öffentlichkeit (§ 21 Abs 2)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 21: LVB40043360.

§ 21 Abs 2 Vbg. KJG (Auszug): „Abweichend von Abs. 1 liegt eine Übertretung nach § 16 Abs. 3 und 4 nur vor, wenn sie in der
Öffentlichkeit begangen wird; weiters liegt eine Übertretung wegen Erwerbes oder Besitzes nach § 16 Abs. 3 und 4 nicht vor, wenn
der Erwerb oder Besitz Folge eines Testkaufes ist, der durch eine Einrichtung veranlasst wurde, die von der Behörde zur
Durchführung solcher Testkäufe ermächtigt worden ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Zu Hause verbietet § 16 Abs 3 und 4 Alkohol und Tabak dem Wortlaut nach, § 21 Abs 2 macht daraus aber keine Übertretung
(`zu_hause_keine_uebertretung`). Erwerb und Besitz beim behördlich ermächtigten Testkauf sind keine Übertretung
(`testkauf_keine_uebertretung`).

## Nicht modelliert

Die übrigen Absätze des § 21 (Weitergabe, Strafen, Beratungsgespräch).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 21 Abs 2 Vbg. KJG | `zu_hause_keine_uebertretung`

namespace AustrianLawLean.VbgKJG

open Grundlagen

/-- § 21 Abs 2: Liegt bei eigenem Erwerb, Besitz oder Konsum eine Übertretung vor? `medizinisch`: ärztlich verschrieben
    (§ 16 Abs 3 lit b); `testkauf`: Folge eines Testkaufs einer behördlich ermächtigten Einrichtung. -/
def uebertretung16 (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (oeffentlich medizinisch testkauf : Bool) : Bool :=
  oeffentlich && stoffVerboten alter s h o medizinisch && !(testkauf && h != .konsumieren)

/-- Ohne Öffentlichkeit keine Übertretung. -/
theorem zu_hause_keine_uebertretung (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (m t : Bool) :
    uebertretung16 alter s h o false m t = false := by
  simp [uebertretung16]

/-- In der Öffentlichkeit ist der Konsum mit 15 eine Übertretung. -/
theorem oeffentlich_uebertretung :
    uebertretung16 15 .bierWein .konsumieren Ort.strasse true false false = true ∧
    uebertretung16 15 .rauschmittel .konsumieren Ort.strasse true false false = true := by
  decide

/-- Ärztlich Verschriebenes ist keine Übertretung; der Testkauf befreit Erwerb und Besitz, nicht den Konsum. -/
theorem testkauf_keine_uebertretung :
    uebertretung16 15 .rauschmittel .konsumieren Ort.strasse true true false = false ∧
    uebertretung16 15 .bierWein .erwerben Ort.strasse true false true = false ∧
    uebertretung16 15 .bierWein .besitzen Ort.strasse true false true = false ∧
    uebertretung16 15 .bierWein .konsumieren Ort.strasse true false true = true := by
  decide

end AustrianLawLean.VbgKJG
