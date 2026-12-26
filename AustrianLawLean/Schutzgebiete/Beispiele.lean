import AustrianLawLean.Grundlagen.Bundesland

/-!
# Naturschutzgebiete: ein Beispiel je Land, was die Verordnung des Gebiets verbietet

Je Land eine einzelne Verordnung mit zwei bis vier Verboten daraus. Die Liste ist keine Regel für andere Gebiete.
Niederösterreich fehlt, weil dort das Gesetz selbst verbietet (`AustrianLawLean.Schutzgebiete.Formen`).

Fassung: RIS, Landesrecht, Stand 26. Dezember 2026. CC BY 4.0.

Fassung: Burgenland, Gesetzesnummer `20000490` (Auwiesen - Zickenbachtal): § 3 (`LBG40006552`), § 5 (`LBG40006554`).

Fassung: Kärnten, Gesetzesnummer `20000830` (Möchlinger Au): § 3 (`LKT40019272`), § 4 (`LKT40019273`).

Fassung: Oberösterreich, Gesetzesnummer `10000060` (Pesenbachtal): § 2 (`LOO12000536`).

Fassung: Salzburg, Gesetzesnummer `10000414` (Tennengebirge): § 2 (`LSB12005190`).

Fassung: Steiermark, Gesetzesnummer `20000319` (Grüner See, Tragöß): § 3 (`LST40005126`).

Fassung: Tirol, Gesetzesnummer `20000244` (Vilsalpsee): § 3 (`LTI40008144`).

Fassung: Vorarlberg, Gesetzesnummer `20000472` (Bangser Ried): § 3 (`LVB40006505`).

Fassung: Wien, Gesetzesnummer `20000422` (Lainzer Tiergarten): § 4 (`LWI40014114`).

Zitate (Wortlaut im RIS):
* **§ 3 Abs 2 lit e Bangser Ried:** „sowie Brachland in der Zeit vom 15. März bis zum 15. September zu betreten,“
* **§ 3 Abs 2 lit f Bangser Ried:** „Hunde frei laufen zu lassen.“
* **§ 4 Abs 2 Z 3 Lainzer Tiergarten:** „das Mitnehmen von Hunden und Haustieren aller Art,“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Die Verbote unterscheiden sich von Gebiet zu Gebiet: im Lainzer Tiergarten sind Hunde ganz verboten, im Bangser
  Ried nur das freie Laufen, im Möchlinger Au gilt Leinenpflicht.

## Nicht modelliert

* Die übrigen Verbote, Ausnahmen (Land- und Forstwirtschaft, Jagd, Fischerei, Bewilligungen) und alle anderen Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verbote je eines Naturschutzgebiets je Land | `hund_drei_arten`

set_option autoImplicit false

namespace AustrianLawLean.Schutzgebiete.Beispiele

open AustrianLawLean.Grundlagen

/-- Ein Verbot aus einer Verordnung. -/
inductive Verbot
  | aufenthaltEingriff
  | betretenNurWege
  | wegeNichtVerlassen
  | hundeAnLeine
  | hundeNichtFrei
  | keineHunde
  | laerm
  | fahrenAbseits
  | reitenAbseits
  | veraenderung
  | naturschaedigend
  | wasserguete
  | kraftfahrzeuge
  | feuer
  | pflanzen
  | zelten
  | rad
  | badenCampieren
  | neueAnlagen
  | eingriffeUeberGesetz
  | streuewiesenBetreten
  deriving DecidableEq, Repr

/-- Die Verbote der Beispiel-Verordnung (Niederösterreich: keine gewählt). -/
def verbote : Bundesland → List Verbot
  | .burgenland => [.aufenthaltEingriff, .betretenNurWege]
  | .kaernten => [.hundeAnLeine, .laerm, .fahrenAbseits, .reitenAbseits]
  | .niederoesterreich => []
  | .oberoesterreich => [.eingriffeUeberGesetz]
  | .salzburg => [.kraftfahrzeuge, .laerm, .feuer]
  | .steiermark => [.naturschaedigend, .wasserguete]
  | .tirol => [.kraftfahrzeuge, .laerm, .neueAnlagen]
  | .vorarlberg => [.pflanzen, .zelten, .hundeNichtFrei, .streuewiesenBetreten]
  | .wien => [.wegeNichtVerlassen, .feuer, .keineHunde, .rad, .badenCampieren]

/-- **Satz:** Drei Gebiete regeln Hunde verschieden: Leine, kein freies Laufen, gar keine Hunde. -/
theorem hund_drei_arten :
    Verbot.hundeAnLeine ∈ verbote .kaernten ∧ Verbot.hundeNichtFrei ∈ verbote .vorarlberg ∧
      Verbot.keineHunde ∈ verbote .wien := by
  decide

end AustrianLawLean.Schutzgebiete.Beispiele
