import AustrianLawLean.KtnBStG.Grab

/-!
# Kärntner Bestattungsgesetz: Verwaltungsübertretungen (§ 29 K-BStG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Bestattungsgesetz – K-BStG, Gesetzesnummer 10000046, Fassung vom 25. Dezember 2026, CC BY 4.0.
§ 29 (`LKT40013045`).

**§ 29 Abs 1** (Auszug): „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren
Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, begeht eine
Verwaltungsübertretung, wer a) den aufgrund dieses Gesetzes erlassenen Bescheiden, Erkenntnissen oder Beschlüssen
zuwiderhandelt, b) die Vorschriften der §§ 1 bis 4, 5 Abs. 1, 8 Abs. 4, 14 Abs. 1 letzter Satz, § 14 Abs. 6, 15 Abs. 2
erster Satz, 16 Abs. 3 erster Satz, 17 Abs. 1, 21 Abs. 1, 23, 23a Abs. 1 oder 26 Abs. 1 bis 4 übertritt, c) Auflagen nach
den §§ 15 Abs. 2, 16 Abs. 3, 24 Abs. 3 und 25 Abs. 2 nicht erfüllt, d) Auflagen oder Maßnahmen nach § 20 Abs. 7 nicht
erfüllt, e) die Vorschrift des § 16 Abs. 1 erster oder zweiter Satz übertritt. f) entgegen § 20 Abs. 1 eine
Bestattungsanlage ohne Bewilligung errichtet, wesentlich ändert, stilllegt oder auflässt, g) entgegen § 22 Abs. 1 ohne
Bewilligung eine Beisetzung in einer Sonderbestattungsanlage vornimmt, h) entgegen § 24 Abs. 4 den Wechsel der
Rechtsträgerschaft einer Bestattungsanlage nicht rechtzeitig anzeigt, i) entgegen § 25 Abs. 1 ohne Bewilligung Leichen,
Leichenteile oder Leichenreste enterdigt oder j) den aufgrund dieses Gesetzes erlassenen Verordnungen zuwiderhandelt.“
Abs 2: „Übertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2200 Euro, im Falle deren
Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu drei Wochen, zu bestrafen.“

## Geltungsbeginn

Die verwendete Fassung des § 29 gilt laut RIS seit 1. August 2019. Für Taten davor sagt das Modell nichts (`none`); das
Verwaltungsstrafrecht stellt auf den Tag der Tat ab (§ 1 Abs 2 VStG, hier nicht eigens modelliert).

## Lesarten

* Die Aufzählung ist abschließend gelesen: Ein Verhalten, das in keiner litera steht, ist `nichtImKatalog`. Das heißt nicht,
  dass es erlaubt oder nach anderen Vorschriften straflos wäre. lit a und lit j (Bescheide und Verordnungen) stehen als
  eigene Tatbestände.
* Die Subsidiarität stellt das Modell als zwei Tatsachen (`gerichtlich`, `strengereStrafnorm`) voran.

## Rechtsprechung

* **LVwG Kärnten 24. 1. 2022, KLVwG-2042-2043/11/2021** (ECLI:AT:LVWGKA:2022:KLVwG.2042.2043.11.2021): Entscheidung zur
  Entziehung der Gewerbeberechtigung; sie führt unter den rechtskräftigen Straferkenntnissen eines nach § 29 Abs 1 lit b
  iVm § 15 Abs 2 K-BStG wegen Aufbahrung in einer Kirche ohne Bewilligung an (an anderer Stelle nennt sie lit d). Über § 29
  selbst entscheidet sie nicht.

Abfragen am 25. Dezember 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach ‚Kärntner Bestattungsgesetz‘; keine weitere
Entscheidung zu § 29 gefunden.

## Befunde

* **Vermischen der Asche und langer Transport fehlen im Katalog (`vermischen_nicht_im_katalog`):** lit b nennt § 23a Abs 1,
  nicht aber das Verbot des § 23a Abs 2, Aschenreste mehrerer Leichen zu vermischen; auch § 16 Abs 2 (doppelt abgedichteter
  Sarg bei mehr als 12 Stunden) und die Ausfolgung nach § 23a Abs 3 sind nicht genannt. Zuwiderhandeln gegen Verordnungen
  oder Bescheide kann anders erfasst sein.
* **Verweise in § 29, die ins Leere gehen (nur festgestellt, Materialien nicht gelesen):** lit b nennt ‚§ 5 Abs. 1‘, § 5 hat
  keine Absätze; lit c nennt Auflagen nach § 16 Abs 3, der in der geltenden Fassung keine Auflagen vorsieht.

## Nicht modelliert

* Verschulden und Zurechnungsfähigkeit (§§ 3 bis 6 VStG), Versuch, Beihilfe, Strafbemessung und Verjährung (§ 31 VStG),
  § 30 (Mitwirkung der Bundespolizei).
-/

-- Modultabelle: § 29 K-BStG (Kärnten) | `vermischen_nicht_im_katalog`, `subsidiaer_nie_uebertretung`

namespace AustrianLawLean.KtnBStG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.KtnBStG.Grab (ab inKraft2019)

/-- § 29 Abs 1: das Verhalten, nach der litera, die es erfasst; die letzten drei Konstruktoren sind Verhalten, das der Katalog
nicht nennt. -/
inductive Tat where
  /-- lit a: Zuwiderhandeln gegen Bescheide, Erkenntnisse oder Beschlüsse. -/
  | gegenBescheid
  /-- lit b: Übertretung einer der dort aufgezählten Vorschriften (§§ 1 bis 4, 5 Abs 1, 8 Abs 4, 14 Abs 1 letzter Satz, 14
  Abs 6, 15 Abs 2 erster Satz, 16 Abs 3 erster Satz, 17 Abs 1, 21 Abs 1, 23, 23a Abs 1, 26 Abs 1 bis 4). -/
  | gegenVorschriftLitB
  /-- lit c und d: nicht erfüllte Auflagen oder Maßnahmen. -/
  | auflageNichtErfuellt
  /-- lit e: § 16 Abs 1 Satz 1 oder 2 (Sarg, Fahrzeug). -/
  | sargOderFahrzeug
  /-- lit f: Bestattungsanlage ohne Bewilligung errichtet, geändert, stillgelegt oder aufgelassen. -/
  | anlageOhneBewilligung
  /-- lit g: Beisetzung in einer Sonderanlage ohne Bewilligung. -/
  | beisetzungOhneBewilligung
  /-- lit h: Wechsel der Rechtsträgerschaft nicht rechtzeitig angezeigt. -/
  | wechselNichtAngezeigt
  /-- lit i: Enterdigung ohne Bewilligung. -/
  | enterdigungOhneBewilligung
  /-- lit j: Zuwiderhandeln gegen Verordnungen. -/
  | gegenVerordnung
  /-- § 23a Abs 2: Aschenreste mehrerer Leichen vermischen. -/
  | ascheVermischen
  /-- § 16 Abs 2: Transport von mehr als 12 Stunden ohne doppelt abgedichteten Sarg. -/
  | langerTransportOhneDoppelsarg
  /-- § 23a Abs 3: Urne an eine nicht befugte Stelle ausfolgen. -/
  | urneAnUnbefugte
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Einleitung und Abs 2. -/
inductive Folge where
  /-- Fällt in die Zuständigkeit der Gerichte oder ist strenger bedroht: keine Übertretung nach § 29. -/
  | subsidiaer
  /-- Geldstrafe bis zum Höchstbetrag in Cent, bei Uneinbringlichkeit Ersatzfreiheitsstrafe bis zu so vielen Wochen. -/
  | uebertretung (maxCent wochenErsatz : Nat)
  /-- Nicht in § 29 aufgezählt. -/
  | nichtImKatalog
  deriving DecidableEq, Repr

/-- Steht das Verhalten in einer litera des § 29 Abs 1? -/
def imKatalog : Tat → Bool
  | .ascheVermischen | .langerTransportOhneDoppelsarg | .urneAnUnbefugte => false
  | _ => true

/-- § 29 am Tag `tattag`. -/
def folge (tattag : Datum) (t : Tat) (gerichtlich strengereStrafnorm : Bool) : Option Folge :=
  ab inKraft2019 tattag <|
    if !imKatalog t then .nichtImKatalog
    else if gerichtlich || strengereStrafnorm then .subsidiaer
    else .uebertretung 220000 3

/-! ## Sätze und Beispiele -/

/-- § 29 Abs 2: Bei jedem Verhalten des Katalogs ohne Subsidiarität ist der Rahmen 2200 Euro und drei Wochen. -/
theorem rahmen (d : Datum) (t : Tat) (h : Datum.le inKraft2019 d = true) (k : imKatalog t = true) :
    folge d t false false = some (.uebertretung 220000 3) := by
  simp [folge, ab, h, k]

/-- Subsidiarität: Ist die Tat gerichtlich strafbar oder strenger bedroht, ist sie nie eine Übertretung nach § 29. -/
theorem subsidiaer_nie_uebertretung (d : Datum) (t : Tat) (g s : Bool) (h : (g || s) = true) (n w : Nat) :
    folge d t g s ≠ some (.uebertretung n w) := by
  unfold folge ab
  cases imKatalog t <;> cases g <;> cases s <;> simp at h ⊢ <;> split <;> simp

/-- Befund: Vermischen der Asche und die beiden anderen Fälle stehen nicht im Katalog. -/
theorem vermischen_nicht_im_katalog (d : Datum) (g s : Bool) (h : Datum.le inKraft2019 d = true) :
    folge d .ascheVermischen g s = some .nichtImKatalog ∧
    folge d .langerTransportOhneDoppelsarg g s = some .nichtImKatalog ∧
    folge d .urneAnUnbefugte g s = some .nichtImKatalog := by
  simp [folge, ab, imKatalog, h]

/-- Enterdigung ohne Bewilligung: Rahmen; gerichtlich strafbar: subsidiär; vor dem Stichtag: keine Aussage. -/
example : folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung false false = some (.uebertretung 220000 3) ∧
    folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung true false = some .subsidiaer ∧
    folge ⟨2026, 3, 1⟩ .gegenBescheid false true = some .subsidiaer ∧
    folge ⟨2019, 7, 31⟩ .gegenBescheid false false = none := by decide

end AustrianLawLean.KtnBStG.Strafen
