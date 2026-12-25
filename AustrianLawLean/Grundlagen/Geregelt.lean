/-!
# Geregelt oder nicht: ein Wert oder ein Schweigen mit Grund

Ein Landesgesetz nennt eine Zahl oder Liste, oder es schweigt dazu. `Geregelt α` hält beides fest: Das
Schweigen trägt seinen Grund als Text und ist nie die Zahl 0 und nie „nein“.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

/-- Ein Wert des Gesetzes oder ein Schweigen mit Grund. -/
inductive Geregelt (α : Type) where
  /-- Das Gesetz nennt den Wert. -/
  | wert (a : α)
  /-- In den gelesenen Texten steht dazu nichts; `grund` sagt, was gelesen wurde. -/
  | schweigt (grund : String)
  deriving DecidableEq, Repr

end AustrianLawLean.Grundlagen
