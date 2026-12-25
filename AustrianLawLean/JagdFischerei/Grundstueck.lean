/-!
# Grundstücke, auf denen die Jagd ruht: gemeinsame Begriffe der neun Länder

Gemeinsame Eingaben für die Module `*/Grund.lean`: Was für ein Grundstück ist es, und wie ist es eingezäunt. Ob und wie die Jagd dort
ruht, sagt jedes Landesgesetz selbst; dieses Modul enthält keine Rechtsregel.

Fassung: keine Norm, nur Begriffe.

## Rechtsprechung

Keine eigene; siehe die Module der Länder.

## Befunde

Keine.

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege: Sie sind nicht Teil dieser Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Begriffe zum Ruhen der Jagd auf eingezäunten Grundstücken | `hausgarten_ist_kein_weidezaun`

namespace AustrianLawLean.JagdFischerei.Grundstueck

/-- Ein privates Grundstück, so weit es die Jagdgesetze für das Ruhen der Jagd unterscheiden. -/
structure Grundstueck where
  /-- Gebäude samt dem dazugehörigen, umfriedeten Hof oder Hausgarten. -/
  hausgarten : Bool
  /-- Irgendeine Einfriedung (auch ohne besondere Festigkeit). -/
  eingefriedet : Bool
  /-- Feste, dauernde Einfriedung. -/
  fest : Bool
  /-- Fremde kommen nur durch schließbare Türen und Tore hinein. -/
  nurDurchTore : Bool
  /-- Die Einfriedung hält Schalenwild ab. -/
  schalenwilddicht : Bool
  /-- Die Einfriedung hält Hasen ab. -/
  hasendicht : Bool
  /-- Die Einfriedung verhindert, dass Wild auf die Fläche gelangt. -/
  wildKannNichtHinein : Bool
  /-- Die Einfriedung ist nur ein landesüblicher Weidezaun. -/
  nurWeidezaun : Bool
  /-- Forstlich genutzte Fläche. -/
  forstlich : Bool

/-- Wie die Jagd auf einem Grundstück zum Ruhen kommt. -/
inductive Ruhen where
  /-- Die Jagd ruht schon kraft Gesetzes. -/
  | vonSelbst
  /-- Die Behörde verfügt das Ruhen auf Antrag des Eigentümers. -/
  | aufAntrag
  /-- Die Jagd ruht, sobald der Eigentümer den Jagdberechtigten verständigt, dass er die Jagd nicht gestattet. -/
  | nachVerstaendigung
  /-- Für dieses Grundstück sieht das Gesetz kein Ruhen vor. -/
  | keines
  deriving DecidableEq

/-- Ausgangspunkt: nichts davon trifft zu. Beispiele setzen mit `{ leer with … }` nur das, was zutrifft. -/
def leer : Grundstueck :=
  ⟨false, false, false, false, false, false, false, false, false⟩

/-- Ein Haus mit Hausgarten ohne weiteren Zaun. -/
def nurHausgarten : Grundstueck := { leer with hausgarten := true }

theorem hausgarten_ist_kein_weidezaun : nurHausgarten.nurWeidezaun = false := rfl

end AustrianLawLean.JagdFischerei.Grundstueck
