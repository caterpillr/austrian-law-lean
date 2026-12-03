/-!
# Bundesländer

Art 2 Abs 2 B-VG (<https://www.ris.bka.gv.at/eli/bgbl/1930/1/A2/NOR40094592>, RIS, CC BY 4.0):
„Der Bundesstaat wird gebildet aus den selbständigen Ländern: Burgenland, Kärnten, Niederösterreich,
Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg, Wien.“

Hier sind sie ein Aufzählungstyp, damit Fragen einen Kontext haben können: Viele Regeln (etwa der
Jugendschutz) sind Landesrecht und je Land verschieden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

/-- Die neun Länder (Art 2 Abs 2 B-VG). -/
inductive Bundesland
  | burgenland
  | kaernten
  | niederoesterreich
  | oberoesterreich
  | salzburg
  | steiermark
  | tirol
  | vorarlberg
  | wien
  deriving DecidableEq, Repr

end AustrianLawLean.Grundlagen
