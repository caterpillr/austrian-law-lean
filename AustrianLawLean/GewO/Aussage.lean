/-!
# Gewerbeordnung: Antwort oder ‚nicht geregelt‘

Ein gemeinsamer Ergebnistyp der Module zu den §§ 84a bis 99 GewO 1994: Sagt die gelesene Stelle zu einem Fall nichts, ist das Ergebnis `.nichtGeregelt`.
Außen steht in denselben Funktionen `Option`: `none` heißt dann nur, dass der Tag vor der gelesenen Fassung liegt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GewO

/-- Was die gelesene Stelle zu einem Fall sagt. -/
inductive Aussage (α : Type) where
  /-- Die Stelle ergibt diesen Wert. -/
  | gilt (wert : α)
  /-- Die Stelle sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

end AustrianLawLean.GewO
