/-!
# Freiwillig und unentgeltlich: das Verbot von Gewinn und Organhandel (§ 4 OTPG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Organtransplantationsgesetz (OTPG,
Gesetzesnummer 20008119): § 4 (`NOR40277942`, geltend ab 12. Juni 2026).

Zitate:
* **§ 4 Abs 1 OTPG:** „Organe dürfen nur freiwillig und unentgeltlich gespendet werden.“
* **§ 4 Abs 2 OTPG:** „Es ist verboten, Spenderinnen/Spendern von Organen oder dritten Personen für
  eine Spende einen finanziellen Gewinn oder vergleichbaren Vorteil zukommen zu lassen oder zu
  versprechen. Rechtsgeschäfte, die gegen dieses Verbot verstoßen, sind nichtig.“
* **§ 4 Abs 3 OTPG:** „Abs. 1 und 2 stehen der Gewährung einer angemessenen Entschädigung lebender
  Spenderinnen/Spender für Verdienstentgang und anderer Ausgaben, die durch die Spende und die damit
  verbundenen medizinischen Maßnahmen verursacht werden, und der Gewährung von Schadenersatz im Fall
  des Eintritts eines Schadens in Folge der Spende und der sonstigen damit in Zusammenhang stehenden
  medizinischen Maßnahmen nicht entgegen.“
* **§ 4 Abs 4 OTPG:** „Werbungen für den Bedarf an Organen oder deren Verfügbarkeit dürfen keine
  Bezugnahme auf finanziellen Gewinn oder vergleichbare Vorteile enthalten. Werbungen für Organe als
  Gegenstand eines Rechtsgeschäfts, das auf Gewinn gerichtet ist, oder für Dienstleistungen im
  Zusammenhang mit der auf Gewinn gerichteten Vermittlung von Organen sind unzulässig.“
* **§ 4 Abs 5 OTPG:** „Organe oder deren Vermittlung dürfen nicht Gegenstand von Rechtsgeschäften sein,
  die auf Gewinn gerichtet sind. Rechtsgeschäfte, die gegen dieses Verbot verstoßen, sind nichtig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. Dezember 2026 mit `ris.py judikatur "Organtransplantationsgesetz"` bei `Justiz`, `Vwgh`
und `Vfgh`: jeweils 0 Treffer. Keine Rechtsprechung im RIS; die Lesarten unten sind daher nicht
belegt.

## Befunde

* **Gewinn ist nie erlaubt (`gewinn_immer_verboten`):** Ein finanzieller Gewinn oder vergleichbarer
  Vorteil für die Spende ist verboten und das Geschäft nichtig, ob die Spenderin lebt oder nicht.
* **Auslagenersatz nur für Lebende und nur angemessen (`entschaedigung_nur_lebend_angemessen`):** Die
  Ausnahme des Abs 3 deckt Verdienstentgang und andere Ausgaben nur bei lebenden Spenderinnen und nur,
  wenn die Entschädigung angemessen ist. Eine unangemessene Entschädigung ist **nicht** von Abs 3
  gedeckt; das Modell nennt das `nichtVonAbs3Gedeckt` und behauptet weder „erlaubt“ noch „verboten“
  (**Lesart**: ob der überschießende Teil ein „vergleichbarer Vorteil“ nach Abs 2 ist, sagt Abs 3
  nicht).
* **Ohne Gewinnabsicht nichtig nie (`ohne_gewinn_nicht_nichtig`):** Die Nichtigkeit nach Abs 5 trifft
  nur Geschäfte über Organe oder deren Vermittlung, die auf Gewinn gerichtet sind.

## Nicht modelliert

* Wann ein Vorteil „vergleichbar“ ist und wann eine Entschädigung „angemessen“ ist (Parameter).
* Zivilrechtliche Folgen der Nichtigkeit (Rückabwicklung), Strafrecht außerhalb des OTPG.
* Abs 6 (Auskunftsrecht nach Art 15 DSGVO).
* Die Verwaltungsstrafen für Verstöße (`OTPG/Strafbestimmungen.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OTPG.Grundsaetze

/-- Eine Leistung an die Spenderin oder an Dritte im Zusammenhang mit der Spende. -/
inductive Leistung where
  /-- Finanzieller Gewinn oder vergleichbarer Vorteil (§ 4 Abs 2). -/
  | gewinnOderVorteil
  /-- Entschädigung für Verdienstentgang und andere durch die Spende verursachte Ausgaben (§ 4
      Abs 3); `angemessen` ist eine Wertung. -/
  | entschaedigung (angemessen : Bool)
  /-- Schadenersatz im Fall eines Schadens in Folge der Spende (§ 4 Abs 3). -/
  | schadenersatz
  deriving DecidableEq, Repr

/-- Beurteilung einer Leistung nach § 4. -/
inductive Beurteilung where
  /-- Von § 4 Abs 3 ausdrücklich nicht verboten. -/
  | erlaubt
  /-- Verboten und das zugrunde liegende Rechtsgeschäft nichtig (§ 4 Abs 2). -/
  | verbotenNichtig
  /-- Die Ausnahme des Abs 3 greift nicht; das Gesetz sagt nicht, ob dann Abs 2 zutrifft. -/
  | nichtVonAbs3Gedeckt
  deriving DecidableEq, Repr

/-- § 4 Abs 2 und 3: Gewinn und Vorteil sind verboten; Entschädigung ist nur bei lebenden
    Spenderinnen und nur angemessen ausgenommen; Schadenersatz ist ausgenommen. Der Wortlaut des
    Abs 3 schränkt den Schadenersatz nicht auf Lebende ein. -/
def Leistung.beurteilung (l : Leistung) (spenderinLebt : Bool) : Beurteilung :=
  match l with
  | .gewinnOderVorteil => .verbotenNichtig
  | .entschaedigung angemessen =>
      if spenderinLebt && angemessen then .erlaubt else .nichtVonAbs3Gedeckt
  | .schadenersatz => .erlaubt

/-- Ein Rechtsgeschäft über Organe. -/
structure Geschaeft where
  /-- Gegenstand sind Organe oder deren Vermittlung (§ 4 Abs 5 Satz 1). -/
  gegenstandOrganOderVermittlung : Bool
  /-- Das Geschäft ist auf Gewinn gerichtet. -/
  aufGewinnGerichtet : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 5: Nichtig ist ein auf Gewinn gerichtetes Geschäft über Organe oder deren Vermittlung. -/
def Geschaeft.nichtig (g : Geschaeft) : Bool :=
  g.gegenstandOrganOderVermittlung && g.aufGewinnGerichtet

/-- Eine Werbung im Zusammenhang mit Organen. -/
structure Werbung where
  /-- Die Werbung betrifft den Bedarf an Organen oder deren Verfügbarkeit (§ 4 Abs 4 Satz 1). -/
  fuerBedarfOderVerfuegbarkeit : Bool
  /-- Sie nimmt Bezug auf finanziellen Gewinn oder vergleichbare Vorteile (§ 4 Abs 4 Satz 1). -/
  bezugAufGewinn : Bool
  /-- Sie wirbt für Organe als Gegenstand eines auf Gewinn gerichteten Geschäfts oder für die auf
      Gewinn gerichtete Vermittlung (§ 4 Abs 4 Satz 2). -/
  fuerGewinnGeschaeft : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 4: Unzulässig ist die Werbung mit Gewinnbezug und die Werbung für ein
    Gewinngeschäft oder dessen Vermittlung. -/
def Werbung.unzulaessig (w : Werbung) : Bool :=
  (w.fuerBedarfOderVerfuegbarkeit && w.bezugAufGewinn) || w.fuerGewinnGeschaeft

/-- Befund: Gewinn oder Vorteil ist immer verboten und nichtig, ob die Spenderin lebt oder nicht. -/
theorem gewinn_immer_verboten (lebt : Bool) :
    Leistung.gewinnOderVorteil.beurteilung lebt = .verbotenNichtig := by
  cases lebt <;> rfl

/-- Befund: Eine Entschädigung ist nur ausgenommen, wenn die Spenderin lebt und die Entschädigung
    angemessen ist. -/
theorem entschaedigung_nur_lebend_angemessen (angemessen lebt : Bool) :
    (Leistung.entschaedigung angemessen).beurteilung lebt = .erlaubt ↔
      (lebt = true ∧ angemessen = true) := by
  cases lebt <;> cases angemessen <;> simp [Leistung.beurteilung]

/-- Befund: Ohne Gewinnrichtung ist ein Geschäft nie nach § 4 Abs 5 nichtig. -/
theorem ohne_gewinn_nicht_nichtig (g : Geschaeft) (h : g.aufGewinnGerichtet = false) :
    g.nichtig = false := by
  simp [Geschaeft.nichtig, h]

/-- Die Beispiele erreichen jeden Ausgang: 10 000 Euro als Dank verboten, angemessener Verdienstentgang
    bei Lebenden erlaubt, überhöhte Entschädigung nicht gedeckt, Schadenersatz erlaubt; ein
    Gewinngeschäft nichtig, ein unentgeltliches nicht; Werbung mit Preisangabe unzulässig, sachliche
    Werbung nicht. -/
example :
    Leistung.gewinnOderVorteil.beurteilung true = .verbotenNichtig ∧
    (Leistung.entschaedigung true).beurteilung true = .erlaubt ∧
    (Leistung.entschaedigung false).beurteilung true = .nichtVonAbs3Gedeckt ∧
    (Leistung.entschaedigung true).beurteilung false = .nichtVonAbs3Gedeckt ∧
    Leistung.schadenersatz.beurteilung true = .erlaubt ∧
    ({ gegenstandOrganOderVermittlung := true, aufGewinnGerichtet := true } : Geschaeft).nichtig
      = true ∧
    ({ gegenstandOrganOderVermittlung := true, aufGewinnGerichtet := false } : Geschaeft).nichtig
      = false ∧
    ({ fuerBedarfOderVerfuegbarkeit := true, bezugAufGewinn := true, fuerGewinnGeschaeft := false }
      : Werbung).unzulaessig = true ∧
    ({ fuerBedarfOderVerfuegbarkeit := true, bezugAufGewinn := false, fuerGewinnGeschaeft := false }
      : Werbung).unzulaessig = false := by
  decide

end AustrianLawLean.OTPG.Grundsaetze
