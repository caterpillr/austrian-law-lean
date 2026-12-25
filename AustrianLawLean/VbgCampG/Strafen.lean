import AustrianLawLean.VbgCampG.Bewilligung

/-!
# Vorarlberger Campingplatzgesetz (VbgCampG): welche Tat in welche Strafgruppe fällt und wann sie Dauerdelikt ist (§ 19 Abs 1, 2 und 4)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 25. Dezember 2026, CC BY 4.0. Campingplatzgesetz (Gesetzesnummer `20000745`), § 19 `LVB40041571` (seit 1. 1. 2021, LGBl.Nr. 24/2021). Gelesene frühere Fassung `LVB40033096` (ab 1. 1. 2018): dieselben Beträge. Die Beträge rechnet `VbgCampG.Bewilligung.strafeEuro`.

Zitate (wörtlich):
* **§ 19 Abs 3 VbgCampG:** „Der Versuch ist strafbar.“
* **§ 19 Abs 4 VbgCampG:** „Die Übertretungen nach Abs. 1 lit. a bis c, f und g sind, solange der dadurch geschaffene rechtswidrige Zustand anhält, Dauerdelikte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Stichtag ist der Tag der Tat. Die modellierten Buchstaben gelten in den gelesenen Fassungen ab 1. Jänner 2018 (LGBl.Nr. 78/2017, § 22); davor `none`. Die Übergangsbestimmungen (§§ 20 bis 25) sind gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (VwGH, VfGH und LVwG, Suchwort ‚Campingplatzgesetz‘; VwGH Norm ‚CampingplatzG Vlbg 1981 §9‘): zu § 19 keine Entscheidung gefunden. VwGH Ra 2024/06/0105, 19. September 2024, betrifft § 9 Abs 1 (siehe `VbgCampG.Verfahren`).

## Befunde

* **Drei Strafgruppen (`gruppen`):** 14 000 Euro für die Übertretungen der lit a bis e, 3 000 Euro für lit h, 700 Euro für lit f und g. Lit h (Zutritt der Überwachung) ist höher als lit f (Benützer).
* **Dauerdelikt (`dauerdelikt_liste`):** lit a bis c, f und g. Lit d, e und h nennt Abs 4 nicht; ob sie nach allgemeinem Verwaltungsstrafrecht andauern, bleibt offen. Die Tat dauert dann an, solange der rechtswidrige Zustand anhält.

**Annahmen (Lesarten):** (1) Die Buchstaben sind Eingabe; ob der Tatbestand erfüllt ist, prüft das Modell nicht. (2) ‚Dauerdelikt‘ sagt nur, dass die Tat andauert, nicht wann die Verjährung beginnt.

## Nicht modelliert

Der Versuch (er ist strafbar, das Modell beurteilt nur vollendete Taten). Die Ersatzfreiheitsstrafe und die Verjährung (§§ 16 und 31 VStG), die Zwangsbefugnisse ohne Verfahren (§ 18).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 Abs 1, 2 und 4 VbgCampG: Strafgruppe und Dauerdelikt je Buchstabe | `gruppen`, `dauerdelikt_liste`

namespace AustrianLawLean.VbgCampG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.VbgCampG.Bewilligung (Kategorie strafeEuro)

/-- Die Buchstaben des § 19 Abs 1. -/
inductive Litera where
  | a | b | c | d | e | f | g | h
  deriving DecidableEq, Repr

/-- § 19 Abs 2: die Strafgruppe eines Buchstabens. -/
def gruppe : Litera → Kategorie
  | .a | .b | .c | .d | .e => .abE
  | .h => .h
  | .f | .g => .fG

/-- § 19 Abs 2: Höchststrafe in Euro, vor 2018 `none`. -/
def hoechststrafe (stichtag : Datum) (l : Litera) : Option Nat :=
  strafeEuro stichtag (gruppe l)

/-- § 19 Abs 4: Dauerdelikt, solange der rechtswidrige Zustand anhält. `none` für lit d, e und h (Abs 4 nennt sie nicht) und vor 2018. -/
def dauerdelikt (stichtag : Datum) (l : Litera) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 1, 1⟩ then none
  else match l with
    | .a | .b | .c | .f | .g => some true
    | .d | .e | .h => none

theorem gruppen :
    hoechststrafe ⟨2026, 1, 1⟩ .a = some 14000 ∧ hoechststrafe ⟨2026, 1, 1⟩ .e = some 14000 ∧
      hoechststrafe ⟨2026, 1, 1⟩ .h = some 3000 ∧ hoechststrafe ⟨2026, 1, 1⟩ .f = some 700 ∧
      hoechststrafe ⟨2026, 1, 1⟩ .g = some 700 ∧ hoechststrafe ⟨2017, 6, 1⟩ .a = none := by
  decide

theorem dauerdelikt_liste :
    [Litera.a, .b, .c, .d, .e, .f, .g, .h].map (dauerdelikt ⟨2026, 1, 1⟩) =
        [some true, some true, some true, none, none, some true, some true, none] ∧
      dauerdelikt ⟨2015, 1, 1⟩ .a = none := by
  decide

end AustrianLawLean.VbgCampG.Strafen
