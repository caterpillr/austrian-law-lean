import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TAG.Kuendigung

/-!
# Nichtverlängerung befristeter Bühnenverträge (§ 27 Abs 1 TAG)

Der Listenpunkt dieses Gesetzes auf der Seite Fristen. Es ist ein fester Kalendertag, deshalb keine Tabellenzeile.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Nichtverlängerung eines Bühnenvertrags bis 31. Jänner (§ 27 Abs 1 TAG) | `tag_nichtverlaengerung_31_jaenner`

namespace AustrianLawLean.Alltagsfristen.TAG

/-- Die Zeilen dieses Gesetzes: keine. -/
inductive Zeile where
  deriving DecidableEq

/-- Ohne Kollektivvertrag ist der Zugang am 31. Jänner 2028 (Montag) rechtzeitig, am 1. Februar 2028 nicht; bei Vorverlegung bleibt offen,
ob der 31. Jänner noch reicht. -/
theorem tag_nichtverlaengerung_31_jaenner :
    AustrianLawLean.TAG.Kuendigung.nichtverlaengerungRechtzeitig true true .nein ⟨2028, 1, 31⟩ 2028 = some .ja ∧
    AustrianLawLean.TAG.Kuendigung.nichtverlaengerungRechtzeitig true true .nein ⟨2028, 2, 1⟩ 2028 = some .nein ∧
    AustrianLawLean.TAG.Kuendigung.nichtverlaengerungRechtzeitig true true .ja ⟨2028, 1, 31⟩ 2028 = some .offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.TAG
