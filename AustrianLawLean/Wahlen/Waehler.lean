import AustrianLawLean.GemeindeWahl.Gemeinsam

/-!
# Angaben zu einer Person für die Wahlordnungen der Länder

Gemeinsame Eingaben der kleinen Module zum Wahlrecht in Landtag und Gemeinde. Die Regeln stehen in den Modulen der Länder;
hier steht keine Norm. Jedes Modul liest nur die Felder, die sein Gesetz verwendet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Wahlen

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit)

/-- Eine Person am Stichtag. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Waehler where
  /-- Am Wahltag vollendete Lebensjahre. -/
  alter : Nat
  staatsangehoerigkeit : Staatsangehoerigkeit
  /-- Hauptwohnsitz im Land (Landtagswahl) beziehungsweise in der Gemeinde (Gemeindewahl). -/
  hauptwohnsitz : Bool
  /-- Kein Hauptwohnsitz dort, aber ein weiterer Wohnsitz, der die Voraussetzungen des Landesgesetzes erfüllt. -/
  weitererWohnsitz : Bool
  /-- Jahre seit der Verlegung des Hauptwohnsitzes aus dem Land ins Ausland; `none`: nicht ins Ausland verlegt. -/
  jahreImAusland : Option Nat
  /-- In die Evidenz eingetragen, die das Gesetz verlangt (Auslandsniederösterreicher). -/
  eingetragen : Bool
  /-- Vom Wahlrecht oder von der Wählbarkeit ausgeschlossen (etwa nach einer Verurteilung); ob das zutrifft, ist Eingabe. -/
  ausgeschlossen : Bool
  /-- Noch nicht ein Jahr in der Gemeinde, und der Aufenthalt ist offensichtlich nur vorübergehend. -/
  nurVoruebergehend : Bool

/-- Eine österreichische Person mit Hauptwohnsitz, ohne Besonderheiten (Vergleichsfall der Tabellen). -/
def Waehler.mitHauptwohnsitz (alter : Nat) (staat : Staatsangehoerigkeit) : Waehler :=
  ⟨alter, staat, true, false, none, false, false, false⟩

/-- Ohne Hauptwohnsitz, aber mit einem weiteren Wohnsitz. -/
def Waehler.nurWeitererWohnsitz (alter : Nat) (staat : Staatsangehoerigkeit) : Waehler :=
  ⟨alter, staat, false, true, none, false, false, false⟩

/-- Vor `jahre` Jahren ins Ausland gezogen, dort Hauptwohnsitz, mit oder ohne Eintragung. -/
def Waehler.imAusland (alter jahre : Nat) (eingetragen : Bool) : Waehler :=
  ⟨alter, .oesterreich, false, false, some jahre, eingetragen, false, false⟩

/-- Wer Gemeinderat oder Landtag wählt: die Vertretung, die ein Bürgermeister bestimmt. -/
inductive Wahlorgan where
  | volk
  | gemeinderat
  deriving DecidableEq, Repr

end AustrianLawLean.Wahlen
