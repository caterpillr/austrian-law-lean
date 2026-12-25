import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Sicherheitspersonal130

/-!
# Gewerbeordnung: Sprengungsunternehmen und neue Standorte der Waffengewerbe (§§ 132, 147 Abs 1 GewO 1994)

Wer sprengen darf, braucht zusätzlich die Zustimmung der Sicherheitsbehörde; neue Standorte von Spreng- und Waffengewerben dürfen erst mit Rechtskraft des Bescheides genutzt werden.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 132 (`NOR40138978`) und § 147 Abs 1 (`NOR40138982`) seit 1. September 2012. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 132 GewO 1994:**
  * § 132 Abs 1 Satz 1: „Die Erteilung einer Gewerbeberechtigung für den Betrieb von Sprengungsunternehmen (§ 94 Z 65) erfordert zusätzlich zur Überprüfung der Zuverlässigkeit, dass die Gewerbeausübung vom Standpunkt der Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit keinen Bedenken begegnet.“
  * § 132 Abs 1 Satz 2: „Im Anmeldungsverfahren (§ 339) ist die örtlich zuständige Landespolizeidirektion zur Frage des Vorliegens der im ersten Satz genannten Voraussetzungen zu hören.“
  * § 132 Abs 2 Satz 1: „Hat der Inhaber einer Gewerbeberechtigung für den Betrieb von Sprengungsunternehmen Anzeigen über die Ausübung des Gewerbes in einer weiteren Betriebsstätte oder die Verlegung des Betriebes in einen anderen Standort oder die Verlegung des Betriebes einer weiteren Betriebsstätte in einen anderen Standort erstattet, so hat die Behörde dies mit Bescheid zur Kenntnis zu nehmen oder bei Nichtvorliegen der Voraussetzungen die Gewerbeausübung im neuen Standort zu untersagen.“
  * § 132 Abs 2 Satz 2: „Der Gewerbetreibende darf mit der Ausübung des Gewerbes im neuen Standort erst mit Rechtskraft des Bescheides beginnen. Abs. 1 ist anzuwenden.“
* **§ 147 GewO 1994:**
  * § 147 Abs 1 Satz 1: „Hat der Inhaber einer Gewerbeberechtigung für die Ausübung eines Waffengewerbes Anzeigen über die Ausübung des Gewerbes in einer weiteren Betriebsstätte oder die Verlegung des Betriebes in einen anderen Standort oder die Verlegung des Betriebes einer weiteren Betriebsstätte in einen anderen Standort erstattet, so hat die Behörde dies mit Bescheid zur Kenntnis zu nehmen oder bei Nichtvorliegen der Voraussetzungen hiefür die Gewerbeausübung im neuen Standort zu untersagen.“
  * § 147 Abs 1 Satz 2: „Der Gewerbetreibende darf mit der Ausübung des Gewerbes im neuen Standort erst mit Rechtskraft des Bescheides beginnen.“
  * § 147 Abs 1 Satz 3: „Im Anzeigeverfahren ist § 141 Abs. 1 Z 3 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 132 und 147 ist keine Rechtsprechung abgefragt.

## Befunde

* **Am neuen Standort darf erst nach Rechtskraft des Bescheides gearbeitet werden (`erledigung_und_beginn`).** Das gilt für Sprengungs- und Waffengewerbe gleich.

## Annahmen

* Die Anzeige ohne Anhörung der Landespolizeidirektion ist `offen`: das Gesetz sagt nicht, was dann gilt.

## Nicht modelliert

Keine Stelle dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 132 und 147 GewO | `sprengung_voraussetzungen`, `gleiche_erledigung`, `erledigung_und_beginn`, `grenztage_sprengung`

namespace AustrianLawLean.GewO.Sprengung132

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Bestellungen54 (Erlaubnis)

/-- Beginn der gelesenen Fassung des § 132. -/
def fassung132 : Datum := ⟨2012, 9, 1⟩
/-- Beginn der gelesenen Fassung des § 147. -/
def fassung147 : Datum := ⟨2012, 9, 1⟩

/-- Das Gewerbe mit der zusätzlichen Sicherheitsprüfung. -/
inductive Gewerbe132 where
  | sprengung
  | waffen
  deriving DecidableEq, Repr

def fassungOrt (g : Gewerbe132) : Datum := match g with | .sprengung => fassung132 | .waffen => fassung147

/-- **§ 132 Abs 1 Satz 1:** Zusätzlich zur Überprüfung der Zuverlässigkeit darf die Gewerbeausübung vom Standpunkt der öffentlichen Ruhe, Ordnung und Sicherheit keinen Bedenken
    begegnen. Ein sicher fehlendes Merkmal schlägt eine offene Wertung.
    * @key 10007517/p132/abs1/satz1 -/
def sprengungVoraussetzungen (tag : Datum) (zuverlaessig keineBedenken : Wertung) : Option Wertung :=
  seit fassung132 tag (Wertung.und zuverlaessig keineBedenken)

/-- Das Verfahren, in dem die Landespolizeidirektion gefragt ist. -/
inductive Verfahren132 where
  /-- § 339: Anmeldung. -/
  | anmeldung
  | anzeige
  | andere
  deriving DecidableEq, Repr

/-- Ist die örtlich zuständige Landespolizeidirektion zu hören? -/
inductive Anhoerung where
  | zuHoeren
  | nichtAusDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- **§ 132 Abs 1 Satz 2:** Im Anmeldungsverfahren ist die Landespolizeidirektion zu hören. Ob dasselbe im Anzeigeverfahren nach Abs 2 gilt (‚Abs. 1 ist anzuwenden‘), ist offen.
    * @key 10007517/p132/abs1/satz2 -/
def lpdAnhoeren (tag : Datum) (v : Verfahren132) : Option Anhoerung :=
  seit fassung132 tag (
    match v with | .anmeldung => .zuHoeren | .anzeige => .offen | .andere => .nichtAusDiesemSatz)

/-- Die Anzeigen, über die mit Bescheid zu entscheiden ist. -/
inductive Anzeige132 where
  | weitereBetriebsstaette
  | verlegungBetrieb
  | verlegungWeitereBetriebsstaette
  | andere
  deriving DecidableEq, Repr

/-- Wie die Behörde eine Anzeige erledigt. -/
inductive Erledigung132 where
  | kenntnisnahmeBescheid
  | untersagungBescheid
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- **§ 132 Abs 2 Satz 1, § 147 Abs 1 Satz 1:** Sprengungs- und Waffengewerbe: Eine Anzeige über eine weitere Betriebsstätte oder eine Verlegung wird mit Bescheid zur Kenntnis
    genommen oder, wenn die Voraussetzungen fehlen, die Ausübung im neuen Standort untersagt. `voraussetzungen` sind beim Sprengungsgewerbe jene des Abs 1 und beim Waffengewerbe jene
    des § 147 (mit § 141 Abs 1 Z 3); beide Vorschriften sind gleich gebaut (`gleiche_erledigung`).
    * @key 10007517/p132/abs2/satz1
    * @key 10007517/p147/abs1/satz1 -/
def erledigung (tag : Datum) (g : Gewerbe132) (a : Anzeige132) (voraussetzungen : Wertung) : Option Erledigung132 :=
  seit (fassungOrt g) tag (
    match a, voraussetzungen with
    | .andere, _ => .nichtErfasst
    | _, .ja => .kenntnisnahmeBescheid
    | _, .nein => .untersagungBescheid
    | _, .offen => .offen)

/-- **§ 132 Abs 2 Satz 2, § 147 Abs 1 Satz 2:** Mit der Ausübung am neuen Standort darf erst mit Rechtskraft des Bescheides begonnen werden. Ohne Rechtskraft (`none`) nicht,
    ein Untersagungsbescheid berechtigt nie.
    * @key 10007517/p132/abs2/satz2
    * @key 10007517/p147/abs1/satz2 -/
def beginnAmNeuenStandort (tag : Datum) (g : Gewerbe132) (untersagt : Bool) (rechtskraft : Option Datum) : Option Bool :=
  seit (fassungOrt g) tag (
    !untersagt && (match rechtskraft with | some r => Datum.le r tag | none => false))

/-- **§ 147 Abs 1 Satz 3:** Im Anzeigeverfahren eines Waffengewerbes ist § 141 Abs 1 Z 3 (keine Bedenken) anzuwenden: die Voraussetzung gehört zu den ‚Voraussetzungen hiefür‘.
    * @key 10007517/p147/abs1/satz3 -/
def waffenVoraussetzungenAnzeige (tag : Datum) (sonstigeVoraussetzungen keineBedenken : Wertung) : Option Wertung :=
  seit fassung147 tag (Wertung.und sonstigeVoraussetzungen keineBedenken)

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

theorem sprengung_voraussetzungen :
    sprengungVoraussetzungen tag0 .nein .offen = some .nein ∧ sprengungVoraussetzungen tag0 .ja .ja = some .ja ∧
    sprengungVoraussetzungen tag0 .ja .offen = some .offen ∧
    lpdAnhoeren tag0 .anmeldung = some .zuHoeren ∧ lpdAnhoeren tag0 .anzeige = some .offen ∧ lpdAnhoeren tag0 .andere = some .nichtAusDiesemSatz ∧
    waffenVoraussetzungenAnzeige tag0 .ja .nein = some .nein := by decide

/-- Sprengungs- und Waffengewerbe: Beide Vorschriften geben auf dieselbe Frage dieselbe Antwort. -/
theorem gleiche_erledigung (a : Anzeige132) (w : Wertung) (u : Bool) (r : Option Datum) :
    erledigung tag0 .sprengung a w = erledigung tag0 .waffen a w ∧
    beginnAmNeuenStandort tag0 .sprengung u r = beginnAmNeuenStandort tag0 .waffen u r := by
  constructor <;> rfl

theorem erledigung_und_beginn :
    erledigung tag0 .sprengung .weitereBetriebsstaette .ja = some .kenntnisnahmeBescheid ∧
    erledigung tag0 .sprengung .verlegungBetrieb .nein = some .untersagungBescheid ∧
    erledigung tag0 .waffen .verlegungWeitereBetriebsstaette .offen = some .offen ∧
    erledigung tag0 .waffen .andere .ja = some .nichtErfasst ∧
    beginnAmNeuenStandort tag0 .waffen false (some ⟨2026, 12, 25⟩) = some true ∧
    beginnAmNeuenStandort tag0 .waffen false (some ⟨2026, 12, 26⟩) = some false ∧
    beginnAmNeuenStandort tag0 .sprengung false none = some false ∧
    beginnAmNeuenStandort tag0 .sprengung true (some ⟨2026, 1, 1⟩) = some false := by decide

theorem fassungsgrenzen_132_147 :
    sprengungVoraussetzungen ⟨2012, 8, 31⟩ .ja .ja = none ∧ (sprengungVoraussetzungen ⟨2012, 9, 1⟩ .ja .ja).isSome = true ∧
    erledigung ⟨2012, 8, 31⟩ .waffen .andere .ja = none ∧ (erledigung ⟨2012, 9, 1⟩ .waffen .andere .ja).isSome = true := by decide

/-- Jede Funktion antwortet ab dem Beginn ihrer Fassung und am Tag davor nicht. -/
theorem grenztage_sprengung :
    (sprengungVoraussetzungen ⟨2012, 8, 31⟩ .ja .ja).isNone = true ∧ (sprengungVoraussetzungen ⟨2012, 9, 1⟩ .ja .ja).isSome = true ∧
    (lpdAnhoeren ⟨2012, 8, 31⟩ .anmeldung).isNone = true ∧ (lpdAnhoeren ⟨2012, 9, 1⟩ .anmeldung).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Sprengung132
