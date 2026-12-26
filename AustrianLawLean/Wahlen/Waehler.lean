import AustrianLawLean.GemeindeWahl.Gemeinsam

/-!
# Angaben zu einer Person für die Wahlordnungen der Länder

Gemeinsame Eingaben der kleinen Module zum Wahlrecht in Landtag und Gemeinde. Die Regeln stehen in den Modulen der Länder;
hier steht keine Norm. Jedes Modul liest nur die Felder, die sein Gesetz verwendet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Wahlen

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit)

/-- Wo die Person wohnt: entweder mit Hauptwohnsitz im Land (Landtagswahl) beziehungsweise in der Gemeinde (Gemeindewahl),
    oder ohne ihn. Ein Hauptwohnsitz dort zusammen mit einem Wegzug ins Ausland ist so nicht darstellbar. -/
inductive Wohnsitzlage where
  | haupt
  /-- Kein Hauptwohnsitz dort. `weiterer`: ein weiterer Wohnsitz, der die Voraussetzungen des Landesgesetzes erfüllt;
      `jahreImAusland`: Jahre seit der Verlegung des Hauptwohnsitzes von dort ins Ausland, `none`: nicht verlegt. -/
  | ohneHaupt (weiterer : Bool) (jahreImAusland : Option Nat)
  deriving DecidableEq, Repr

/-- Eine Person am Stichtag. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Waehler where
  /-- Am Wahltag vollendete Lebensjahre. -/
  alter : Nat
  staatsangehoerigkeit : Staatsangehoerigkeit
  wohnsitz : Wohnsitzlage
  /-- In die Evidenz eingetragen, die das Gesetz für diesen Fall verlangt: wer aus dem Ausland wählt (Niederösterreich,
      Salzburg, Tirol, Vorarlberg), und Unionsbürger in der Gemeinde im Burgenland (mit weiterem Wohnsitz genügt der Antrag
      bis zum Stichtag). -/
  eingetragen : Bool
  /-- Vom Wahlrecht oder von der Wählbarkeit ausgeschlossen (etwa nach einer Verurteilung); ob das zutrifft, ist Eingabe. -/
  ausgeschlossen : Bool
  /-- Noch nicht ein Jahr in der Gemeinde, und der Aufenthalt ist offensichtlich nur vorübergehend. -/
  nurVoruebergehend : Bool

/-- Hauptwohnsitz im Land beziehungsweise in der Gemeinde. -/
def Waehler.hauptwohnsitz (w : Waehler) : Bool :=
  w.wohnsitz == .haupt

/-- Kein Hauptwohnsitz dort, aber ein weiterer Wohnsitz, der zählt. -/
def Waehler.weitererWohnsitz (w : Waehler) : Bool :=
  match w.wohnsitz with
  | .haupt => false
  | .ohneHaupt weiterer _ => weiterer

/-- Wer den Hauptwohnsitz dort hat, hat nicht zugleich einen weiteren Wohnsitz oder einen im Ausland. -/
theorem hauptwohnsitz_schliesst_weitere_aus (a : Nat) (s : Staatsangehoerigkeit) :
    (Waehler.mk a s .haupt false false false).weitererWohnsitz = false := rfl

/-- Jahre seit der Verlegung des Hauptwohnsitzes ins Ausland. -/
def Waehler.jahreImAusland (w : Waehler) : Option Nat :=
  match w.wohnsitz with
  | .haupt => none
  | .ohneHaupt _ jahre => jahre

/-- Eine österreichische Person mit Hauptwohnsitz, ohne Besonderheiten (Vergleichsfall der Tabellen). -/
def Waehler.mitHauptwohnsitz (alter : Nat) (staat : Staatsangehoerigkeit) : Waehler :=
  ⟨alter, staat, .haupt, false, false, false⟩

/-- Ohne Hauptwohnsitz, aber mit einem weiteren Wohnsitz. -/
def Waehler.nurWeitererWohnsitz (alter : Nat) (staat : Staatsangehoerigkeit) : Waehler :=
  ⟨alter, staat, .ohneHaupt true none, false, false, false⟩

/-- Vor `jahre` Jahren ins Ausland gezogen, dort Hauptwohnsitz, mit oder ohne Eintragung. -/
def Waehler.imAusland (alter jahre : Nat) (eingetragen : Bool) : Waehler :=
  ⟨alter, .oesterreich, .ohneHaupt false (some jahre), eingetragen, false, false⟩

/-- Wer Gemeinderat oder Landtag wählt: die Vertretung, die ein Bürgermeister bestimmt. -/
inductive Wahlorgan where
  | volk
  | gemeinderat
  deriving DecidableEq, Repr

end AustrianLawLean.Wahlen
