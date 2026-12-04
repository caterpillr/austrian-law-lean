import AustrianLawLean.FSG.Entziehung

/-!
# Geschwindigkeit: Höchstgeschwindigkeiten, Strafen und Entziehung (StVO §§ 20, 99; FSG §§ 4, 7, 26)

Fassung: RIS, geltende Fassung am 4. Dezember 2026.
* StVO 1960 § 20 (`NOR40276968`), § 99 (`NOR40280099`)
* FSG § 4 (`NOR40277333`), § 7 (`NOR40236370`), § 26 (`NOR40277412`)

Zitate:
* **StVO § 20 Abs 1 Satz 1:** „Der Lenker eines Fahrzeuges hat die Fahrgeschwindigkeit den gegebenen
  oder durch Straßenverkehrszeichen angekündigten Umständen, insbesondere den Straßen-, Verkehrs- und
  Sichtverhältnissen, sowie den Eigenschaften von Fahrzeug und Ladung anzupassen.“
* **StVO § 20 Abs 2:** „Sofern die Behörde nicht gemäß § 43 eine geringere Höchstgeschwindigkeit
  erläßt oder eine höhere Geschwindigkeit erlaubt, darf der Lenker eines Fahrzeuges im Ortsgebiet
  nicht schneller als 50 km/h, auf Autobahnen nicht schneller als 130 km/h und auf den übrigen
  Freilandstraßen nicht schneller als 100 km/h fahren.“
* **StVO § 99 Abs 2d:** Geldstrafe „von 200 bis 5000 Euro“ für den, der „die zulässige
  Höchstgeschwindigkeit um mehr als 30 km/h überschreitet“.
* **StVO § 99 Abs 2e:** Geldstrafe „von 400 bis 6000 Euro“ für den, der „die jeweils zulässige
  Höchstgeschwindigkeit im Ortsgebiet um mehr als 40 km/h oder außerhalb des Ortsgebiets um mehr als
  50 km/h überschreitet“.
* **StVO § 99 Abs 2f:** Geldstrafe „von 500 bis 7500 Euro“ für den, der „die jeweils zulässige
  Geschwindigkeit im Ortsgebiet um mehr als 60 km/h und außerhalb des Ortsgebietes um mehr als
  70 km/h überschreitet“.
* **StVO § 99 Abs 3 lit a:** „Geldstrafe bis zu 726 Euro“ für sonstige Verstöße gegen die StVO, die
  nicht nach den dort genannten Absätzen zu bestrafen sind.
* **FSG § 7 Abs 3 Z 3 lit a:** Als Verhalten, das geeignet ist, besonders gefährliche Verhältnisse
  herbeizuführen, gelten „jedenfalls Überschreitungen der jeweils zulässigen Höchstgeschwindigkeit
  im Ortsgebiet um mehr als 80 km/h oder außerhalb des Ortsgebiets um mehr als 90 km/h“.
* **FSG § 7 Abs 3 Z 4:** bestimmte Tatsache, wenn jemand „die jeweils zulässige
  Höchstgeschwindigkeit im Ortsgebiet um mehr als 40 km/h oder außerhalb des Ortsgebiets um mehr als
  50 km/h überschritten hat und diese Überschreitung mit einem technischen Hilfsmittel festgestellt
  wurde“.
* **FSG § 26 Abs 2a:** „Im Falle der erstmaligen Begehung einer in § 7 Abs. 3 Z 3 genannten
  Übertretung hat die Entziehungsdauer mindestens sechs Monate zu betragen, sofern nicht gemäß Abs. 2
  eine längere Entziehungsdauer auszusprechen ist. Eine nach Ablauf von vier Jahren seit der letzten
  Übertretung begangene derartige Übertretung gilt als erstmalig begangen.“
* **FSG § 26 Abs 3** (Auszug): erstmalige Übertretung nach § 7 Abs 3 Z 4, sofern nicht zugleich
  Z 3 oder eine Übertretung nach § 26 Abs 1 oder 2 vorliegt: „1. ein Monat, 2. wenn die jeweils
  zulässige Höchstgeschwindigkeit im Ortsgebiet um mehr als 60 km/h oder außerhalb des Ortsgebiets
  um mehr als 70 km/h überschritten worden ist, mindestens drei Monate“; „Bei wiederholter Begehung
  einer derartigen Übertretung innerhalb von vier Jahren hat die Entziehungsdauer, sofern in keinem
  Fall eine Qualifizierung im Sinne der Z 2 gegeben ist mindestens drei Monate, sonst mindestens
  sechs Monate zu betragen.“
* **FSG § 26 Abs 4 Satz 1:** „Eine Entziehung gemäß Abs. 3 darf erst ausgesprochen werden, wenn das
  Strafverfahren in erster Instanz durch Strafbescheid abgeschlossen ist.“
* **FSG § 4 Abs 6 Z 2:** schwerer Verstoß in der Probezeit sind „mit technischen Hilfsmitteln
  festgestellte Überschreitungen einer ziffernmäßig festgesetzten erlaubten Höchstgeschwindigkeit im
  Ausmaß von a) mehr als 20 km/h im Ortsgebiet oder b) mehr als 40 km/h auf Freilandstraßen“; nach
  § 4 Abs 3 ist dann eine Nachschulung anzuordnen und die Probezeit „verlängert sich […] um ein
  weiteres Jahr“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2025/11/0097** (8. Juli 2026, `ECLI:AT:VWGH:2026:RA2025110097.L03`, Stammrechtssatz
  VwGH Ro 2025/11/0004 vom 7. April 2026): Dass zwischen der Geschwindigkeitsüberschreitung nach
  § 7 Abs 3 Z 4 FSG und der Entziehung nach § 26 Abs 3 FSG „eine gewisse Zeitspanne liegt, ist bei
  diesem Entziehungstatbestand geradezu systemimmanent“, weil nach § 26 Abs 4 erst der
  erstinstanzliche Strafbescheid abzuwarten ist. Im Modell: Der Zeitpunkt der Entziehung ändert die
  Dauer nicht (das Modell kennt keine Zeitpunkte); die Quelle steht hier, weil sie den Wortlaut des
  Abs 4 bestätigt.
* Fixe Dauer, Mindestdauer und Prognose (VwGH Ra 2025/11/0054): siehe `FSG/Entziehung.lean`.

## Befunde

* **Autobahn gegen Ortsgebiet bei 41 km/h zu schnell (`autobahn_und_ortsgebiet_41_zu_schnell`):**
  Im Ortsgebiet (91 statt 50 km/h) ist das § 99 Abs 2e StVO und die Lenkberechtigung ist für einen
  Monat weg; auf der Autobahn (171 statt 130 km/h) ist es § 99 Abs 2d StVO ohne Entziehung.
* **Probeführerschein (`probefuehrerschein_21_im_ortsgebiet`):** 21 km/h zu schnell im Ortsgebiet
  ist nur eine Übertretung nach § 99 Abs 3 lit a StVO, aber in der Probezeit ein schwerer Verstoß:
  Nachschulung und ein weiteres Jahr Probezeit.
* **Stufen monoton (`mehr_ueberschreitung_nie_mildere_stufe`):** Wer schneller fährt, fällt bei
  gleicher Straßenart nie in eine mildere Strafstufe.
* **Unter den Schwellen keine Entziehung (`unter_schwelle_keine_entziehung`):** Bis einschließlich
  40 km/h im Ortsgebiet und 50 km/h außerhalb gibt es aus der Geschwindigkeit allein keine bestimmte
  Tatsache und damit keine Entziehung nach § 26 FSG.
* **Ab 81 bzw. 91 km/h zu schnell (`raser_81_im_ortsgebiet`):** besonders gefährliche Verhältnisse
  (§ 7 Abs 3 Z 3 lit a), mindestens sechs Monate (§ 26 Abs 2a), auch ohne technisches Hilfsmittel.

**Annahmen:** (1) Zwischen § 99 Abs 2d, 2e und 2f StVO verdrängt im Modell die höhere Stufe die
niedrigere. (2) Autobahnen zählen zu den Freilandstraßen (§ 20 Abs 2 StVO: „auf den übrigen
Freilandstraßen“), also gilt § 4 Abs 6 Z 2 lit b FSG auch dort. (3) Die zulässige
Höchstgeschwindigkeit ist eine ziffernmäßig festgesetzte (allgemeine Grenze des § 20 Abs 2 oder
verordnete Grenze).

## Nicht modelliert

* Die **angepasste Geschwindigkeit** nach § 20 Abs 1 StVO (Wertung, nicht berechenbar), Verordnungen
  nach § 20 Abs 2a, 3 und § 43 StVO (die verordnete Grenze ist ein Parameter), Fahrzeugarten mit
  eigenen Grenzen (z. B. Lkw, Anhänger, KFG und Verordnungen).
* § 99 Abs 2 lit c StVO (besonders gefährliche Verhältnisse, besondere Rücksichtslosigkeit), die
  übrigen Fälle des § 7 Abs 3 Z 3 FSG (Schulen, Schutzwege, Straßenrennen), Messtoleranzen,
  Organmandate und Anonymverfügungen, Strafbemessung, Beschlagnahme und Verfall von Fahrzeugen.
* Wiederholte Übertretungen nach § 7 Abs 3 Z 3 FSG binnen vier Jahren (nicht in § 26 geregelt) und
  das Zusammentreffen mit Alkoholdelikten (dann § 26 Abs 1 oder 2, siehe `StVO/Alkohol.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVO.Geschwindigkeit

open FSG.Entziehung

/-- Straßenart nach § 20 Abs 2 StVO. -/
inductive Strassenart where
  | ortsgebiet
  | autobahn
  /-- Die übrigen Freilandstraßen. -/
  | freilandstrasse
  deriving DecidableEq, Repr

/-- Liegt die Straße im Ortsgebiet? -/
def Strassenart.imOrtsgebiet : Strassenart → Bool
  | .ortsgebiet => true
  | _ => false

/-- Allgemeine Höchstgeschwindigkeit in km/h nach § 20 Abs 2 StVO. -/
def allgemeineHoechstgeschwindigkeit : Strassenart → Nat
  | .ortsgebiet => 50
  | .autobahn => 130
  | .freilandstrasse => 100

/-- Zulässige Höchstgeschwindigkeit: eine nach § 43 StVO verordnete Grenze (Parameter) geht der
    allgemeinen Grenze vor. -/
def zulaessig (s : Strassenart) (verordnet : Option Nat := none) : Nat :=
  verordnet.getD (allgemeineHoechstgeschwindigkeit s)

/-- Strafstufe nach § 99 StVO. -/
inductive Strafstufe where
  | keineUeberschreitung
  /-- § 99 Abs 3 lit a: bis 726 Euro. -/
  | abs3litA
  /-- § 99 Abs 2d: mehr als 30 km/h. -/
  | abs2d
  /-- § 99 Abs 2e: mehr als 40 (Ortsgebiet) bzw. 50 km/h (außerhalb). -/
  | abs2e
  /-- § 99 Abs 2f: mehr als 60 (Ortsgebiet) bzw. 70 km/h (außerhalb). -/
  | abs2f
  deriving DecidableEq, Repr

/-- Rang einer Strafstufe, zum Vergleichen. -/
def Strafstufe.rang : Strafstufe → Nat
  | .keineUeberschreitung => 0
  | .abs3litA => 1
  | .abs2d => 2
  | .abs2e => 3
  | .abs2f => 4

/-- Schwelle für § 99 Abs 2e StVO und § 7 Abs 3 Z 4 FSG. -/
def schwelle2e (s : Strassenart) : Nat := if s.imOrtsgebiet then 40 else 50

/-- Schwelle für § 99 Abs 2f StVO und § 26 Abs 3 Z 2 FSG. -/
def schwelle2f (s : Strassenart) : Nat := if s.imOrtsgebiet then 60 else 70

/-- Schwelle für § 7 Abs 3 Z 3 lit a FSG (besonders gefährliche Verhältnisse). -/
def schwelleZ3 (s : Strassenart) : Nat := if s.imOrtsgebiet then 80 else 90

/-- Strafstufe nach der Überschreitung in km/h (§ 99 Abs 2d, 2e, 2f, 3 lit a StVO). -/
def strafstufe (s : Strassenart) (ueberschreitung : Nat) : Strafstufe :=
  if schwelle2f s < ueberschreitung then .abs2f
  else if schwelle2e s < ueberschreitung then .abs2e
  else if 30 < ueberschreitung then .abs2d
  else if 0 < ueberschreitung then .abs3litA
  else .keineUeberschreitung

/-- Strafrahmen in Euro: (Untergrenze, Obergrenze); § 99 Abs 3 nennt keine Untergrenze (0). -/
def strafrahmen : Strafstufe → Nat × Nat
  | .keineUeberschreitung => (0, 0)
  | .abs3litA => (0, 726)
  | .abs2d => (200, 5000)
  | .abs2e => (400, 6000)
  | .abs2f => (500, 7500)

/-- Befund: Wer bei gleicher Straßenart schneller fährt, fällt nie in eine mildere Strafstufe. -/
theorem mehr_ueberschreitung_nie_mildere_stufe (s : Strassenart) (u₁ u₂ : Nat) (h : u₁ ≤ u₂) :
    (strafstufe s u₁).rang ≤ (strafstufe s u₂).rang := by
  cases s <;>
  simp only [strafstufe, schwelle2e, schwelle2f, Strassenart.imOrtsgebiet] <;>
  simp only [↓reduceIte, Bool.false_eq_true] <;>
  repeat' split
  all_goals simp only [Strafstufe.rang] <;> omega

/-! ## Entziehung (FSG §§ 7, 26) und Probeführerschein (FSG § 4) -/

/-- Umstände der Messung und Vorgeschichte. -/
structure Umstaende where
  /-- § 7 Abs 3 Z 4, § 4 Abs 6 Z 2 FSG: mit einem technischen Hilfsmittel festgestellt. -/
  technischGemessen : Bool := true
  /-- § 26 Abs 3 Satz 2: frühere Übertretung nach § 7 Abs 3 Z 4 innerhalb von vier Jahren;
      `some true`, wenn sie qualifiziert (Z 2) war. -/
  fruehereZ4BinnenVierJahren : Option Bool := none
  /-- § 26 Abs 2a Satz 2: frühere Übertretung nach § 7 Abs 3 Z 3 innerhalb von vier Jahren. -/
  fruehereZ3BinnenVierJahren : Bool := false
  /-- § 26 Abs 3: zugleich eine Übertretung nach § 26 Abs 1 oder 2 (Alkohol). -/
  zugleichAlkoholdelikt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis für die Lenkberechtigung. -/
inductive Entziehung where
  /-- Keine bestimmte Tatsache nach § 7 Abs 3 Z 3 lit a oder Z 4 FSG aus der Geschwindigkeit. -/
  | keineBestimmteTatsache
  /-- Entziehung mit der gesetzlichen Dauer nach § 26 FSG. -/
  | dauer (d : EntziehungsDauer)
  /-- Zugleich ein Alkoholdelikt: Dauer nach § 26 Abs 1 oder 2 (siehe `StVO/Alkohol.lean`). -/
  | nachAlkoholregel
  deriving DecidableEq, Repr

/-- Entziehung wegen Geschwindigkeitsüberschreitung nach § 7 Abs 3 Z 3 lit a und Z 4, § 26 Abs 2a
    und 3 FSG. -/
def entziehung (s : Strassenart) (ueberschreitung : Nat) (u : Umstaende) : Entziehung :=
  let z3 := schwelleZ3 s < ueberschreitung
  let z4 := schwelle2e s < ueberschreitung && u.technischGemessen
  let qualifiziert := schwelle2f s < ueberschreitung
  if !z3 && !z4 then .keineBestimmteTatsache
  else if u.zugleichAlkoholdelikt then .nachAlkoholregel
  else if z3 then
    -- § 26 Abs 2a: erstmalig mindestens sechs Monate; Wiederholung binnen vier Jahren nicht in § 26
    if u.fruehereZ3BinnenVierJahren then .dauer .nichtIn26Geregelt else .dauer (.mindestens 6)
  else
    match u.fruehereZ4BinnenVierJahren with
    | none => if qualifiziert then .dauer (.mindestens 3) else .dauer (.fix 1)
    | some frueherQualifiziert =>
      if qualifiziert || frueherQualifiziert then .dauer (.mindestens 6) else .dauer (.mindestens 3)

/-- Schwerer Verstoß in der Probezeit nach § 4 Abs 6 Z 2 FSG (Folge nach § 4 Abs 3: Nachschulung,
    Probezeit plus ein Jahr). Autobahnen zählen als Freilandstraßen (Annahme 2). -/
def schwererVerstossProbezeit (s : Strassenart) (ueberschreitung : Nat) (u : Umstaende) : Bool :=
  u.technischGemessen && (if s.imOrtsgebiet then 20 < ueberschreitung else 40 < ueberschreitung)

/-- Befund: 41 km/h zu schnell, technisch gemessen, erstmalig. Im Ortsgebiet § 99 Abs 2e StVO und
    ein Monat Entziehung; auf der Autobahn § 99 Abs 2d StVO ohne Entziehung. -/
theorem autobahn_und_ortsgebiet_41_zu_schnell :
    zulaessig .ortsgebiet + 41 = 91 ∧ strafstufe .ortsgebiet 41 = .abs2e ∧
    entziehung .ortsgebiet 41 {} = .dauer (.fix 1) ∧
    zulaessig .autobahn + 41 = 171 ∧ strafstufe .autobahn 41 = .abs2d ∧
    entziehung .autobahn 41 {} = .keineBestimmteTatsache := by
  decide

/-- Befund: 21 km/h zu schnell im Ortsgebiet (71 statt 50) ist nur § 99 Abs 3 lit a StVO, in der
    Probezeit aber ein schwerer Verstoß (Nachschulung, ein Jahr mehr Probezeit). Auf der Autobahn
    wären 21 km/h keiner. -/
theorem probefuehrerschein_21_im_ortsgebiet :
    strafstufe .ortsgebiet 21 = .abs3litA ∧ strafrahmen .abs3litA = (0, 726) ∧
    schwererVerstossProbezeit .ortsgebiet 21 {} = true ∧
    entziehung .ortsgebiet 21 {} = .keineBestimmteTatsache ∧
    schwererVerstossProbezeit .autobahn 21 {} = false ∧
    schwererVerstossProbezeit .autobahn 41 {} = true := by
  decide

/-- Befund: Bis einschließlich 40 km/h im Ortsgebiet bzw. 50 km/h außerhalb gibt es aus der
    Geschwindigkeit allein keine Entziehung, gleich wie gemessen wurde und wie die Vorgeschichte ist. -/
theorem unter_schwelle_keine_entziehung (s : Strassenart) (ueberschreitung : Nat) (u : Umstaende)
    (h : ueberschreitung ≤ schwelle2e s) :
    entziehung s ueberschreitung u = .keineBestimmteTatsache := by
  have h3 : ¬ (schwelleZ3 s < ueberschreitung) := by
    cases s <;> simp [schwelleZ3, schwelle2e, Strassenart.imOrtsgebiet] at h ⊢ <;> omega
  have h4 : ¬ (schwelle2e s < ueberschreitung) := by omega
  simp [entziehung, h3, h4]

/-- Befund: 81 km/h zu schnell im Ortsgebiet (131 statt 50): § 99 Abs 2f StVO und besonders
    gefährliche Verhältnisse, mindestens sechs Monate Entziehung, auch ohne technisches Hilfsmittel.
    Bei 61 km/h zu schnell sind es mindestens drei Monate (§ 26 Abs 3 Z 2). -/
theorem raser_81_im_ortsgebiet :
    strafstufe .ortsgebiet 81 = .abs2f ∧ strafrahmen .abs2f = (500, 7500) ∧
    entziehung .ortsgebiet 81 {} = .dauer (.mindestens 6) ∧
    entziehung .ortsgebiet 81 { technischGemessen := false } = .dauer (.mindestens 6) ∧
    entziehung .ortsgebiet 61 {} = .dauer (.mindestens 3) ∧
    entziehung .ortsgebiet 45 { fruehereZ4BinnenVierJahren := some false } = .dauer (.mindestens 3) ∧
    entziehung .ortsgebiet 45 { fruehereZ4BinnenVierJahren := some true } = .dauer (.mindestens 6) := by
  decide

end AustrianLawLean.StVO.Geschwindigkeit
