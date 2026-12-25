import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bienenzuchtgesetz (StmkBZG): Carnica-Gebot und Strafbestimmung (§ 22, § 24)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 25. Dezember 2026, CC BY 4.0. Steiermärkisches Bienenzuchtgesetz
(Gesetzesnummer `20000846`, LGBl. Nr. 18/1998). Dokumentnummern: § 22 `LST40012029`, § 24 `LST40012031`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 22:** „Zum Schutze der heimischen Bienenzucht ist ausschließlich die Verbreitung der Carnica-Rasse mit allen Stämmen
  dieser Rasse zulässig.“
* **§ 24 Abs 1:** „Übertretungen dieses Gesetzes und der auf Grund desselben erlassenen Durchführungsbestimmungen, ferner
  Beschädigungen von Einrichtungen für Bienenzucht oder deren Erzeugnisse sowie Störungen der Bienenvölker werden, insofern die
  Tat nicht gerichtlich strafbar ist, von den Bezirksverwaltungsbehörden mit einer Geldstrafe bis zu EUR 750,– oder mit Arrest
  bis zu zwei Monaten bestraft. Auch der Versuch ist strafbar.“

## Rechtsprechung

VwGH 17. 6. 2010, 2008/07/0130 (RIS-Rechtssätze zu §§ 22 und 24 Abs 1): Gegen § 22 verstößt unter anderem, wer andere
Rassen verbreitet; im entschiedenen Fall wies schon die Imkerei mit mehreren nicht reinrassigen Völkern darauf hin. Eine
Feststellung, welche Folgen die Verbreitung auf andere Imkereien hatte, ist nach dem Rechtssatz für das Tatbild nicht
notwendig. Die Zugehörigkeit zur Rasse ist nach den zur Tatzeit maßgeblichen
fachlichen Kriterien zu beurteilen (ebenso VwGH 8. 10. 2020, Ra 2020/07/0002).

LVwG Steiermark 16. 5. 2017, LVwG 30.28-573/2017 (ECLI:AT:LVWGST:2017:LVwG.30.28.573.2017, Entscheidung eines
Landesverwaltungsgerichts): Wer andere Bienen als die Carnica hält, verbreitet sie; Verbreitung meine nach § 22 »das
Vorhandensein von Bienen dieser Rasse auf dem Gebiet der Steiermark« (ECLI:AT:LVWGST:2017:LVwG.30.28.573.2017). Ebenso in der
Sache LVwG Steiermark 28. 10. 2015, LVwG 30.27-4606/2014 (Schuldspruch bestätigt, Ermahnung). Dagegen stellte LVwG Steiermark
28. 11. 2018, LVwG 30.6-2234/2018, ein Verfahren ein, weil die fremde Rasse nicht einwandfrei erwiesen war.

Abgefragt am 25. Dezember 2026 im RIS beim VwGH (Rechtssätze zu § 22 und § 24); Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘ und ‚Carnica‘.

**Annahmen (Lesarten):** (1) Ob ein Volk der Rasse Carnica angehört, stellt der Aufrufer fest. (2) Die Höchststrafe ist eine
Wahl zwischen Geld und Arrest.

## Geltungsbeginn

§ 24 (`LST40012031`) gilt in Euro seit 1. Jänner 2002, § 22 seit 17. März 1998. Für Taten vor 2002 ist das Ergebnis `none`.
`verbreitungZulaessig` hat keinen Tag als Eingabe und beschreibt die Fassung vom 25. Dezember 2026.

## Nicht modelliert

§ 25 bis § 26 (Wirkungsbereiche, Bezeichnungen, Inkrafttreten), Strafbemessung, Verjährung und die Widmung der Geldstrafen (§ 24
Abs 2).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 22, 24 Stmk. Bienenzuchtgesetz, VwGH 2008/07/0130 | `stmk_strafe_fremde_rasse`

namespace AustrianLawLean.StmkBZG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2002, 1, 1⟩

/-- § 22: Ist die Verbreitung eines Volks zulässig? -/
def verbreitungZulaessig (carnica : Bool) : Bool := carnica

/-- Die Fälle des § 24 Abs 1. -/
inductive Tat where
  | uebertretung
  | beschaedigungEinrichtung
  | stoerungBienenvolk
  deriving DecidableEq, Repr

/-- Der Strafrahmen: Geldstrafe in Euro oder Arrest in Monaten. -/
structure Rahmen where
  hoechstEuro : Nat
  arrestMonate : Nat
  deriving DecidableEq, Repr

/-- § 24 Abs 1: `none`, wenn die Tat gerichtlich strafbar ist oder vor 2002 liegt. Der Versuch hat denselben Rahmen. -/
def strafrahmen (tattag : Datum) (gerichtlichStrafbar : Bool) (_t : Tat) (_versuch : Bool) : Option Rahmen :=
  if le geltungsbeginn tattag && !gerichtlichStrafbar then some ⟨750, 2⟩ else none

/-- § 22 und § 24 Abs 1: Die Verbreitung anderer Rassen ist unzulässig; als Verbreitung wertet die Rechtsprechung schon das
Halten solcher Völker (VwGH 2008/07/0130; LVwG Steiermark 30.28-573/2017, siehe Kopf). Der Rahmen gilt für jede Übertretung,
auch im Versuch; die gerichtliche Strafbarkeit verdrängt. -/
theorem stmk_strafe_fremde_rasse :
    verbreitungZulaessig false = false ∧ verbreitungZulaessig true = true ∧
    strafrahmen ⟨2027, 1, 1⟩ false .uebertretung false = some ⟨750, 2⟩ ∧
    strafrahmen ⟨2027, 1, 1⟩ false .uebertretung true = some ⟨750, 2⟩ ∧
    strafrahmen ⟨2027, 1, 1⟩ true .stoerungBienenvolk false = none ∧
    strafrahmen ⟨2001, 12, 31⟩ false .uebertretung false = none := by decide

/-- § 24 Abs 1: Alle drei Fälle haben denselben Rahmen (ausgewiesen: folgt aus der Definition). -/
theorem stmk_tat_gleich (d : Datum) (g v : Bool) (t t' : Tat) : strafrahmen d g t v = strafrahmen d g t' v := rfl

example : strafrahmen ⟨2027, 1, 1⟩ false .uebertretung false = strafrahmen ⟨2027, 1, 1⟩ false .stoerungBienenvolk false :=
  stmk_tat_gleich _ _ _ _ _

/-- § 24 Abs 1: Der Versuch ändert für keine Tat und keinen Tag etwas am Rahmen (ausgewiesen: folgt aus der Definition). -/
theorem stmk_versuch_gleich (d : Datum) (g : Bool) (t : Tat) : strafrahmen d g t true = strafrahmen d g t false := rfl

example : strafrahmen ⟨2027, 1, 1⟩ false .beschaedigungEinrichtung true = strafrahmen ⟨2027, 1, 1⟩ false .beschaedigungEinrichtung false :=
  stmk_versuch_gleich _ _ _

end AustrianLawLean.StmkBZG.Strafen
