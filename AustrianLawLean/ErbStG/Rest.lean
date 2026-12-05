import AustrianLawLean.Grundlagen.Datum

/-!
# Erbschafts- und Schenkungssteuer: was nach den VfGH-Aufhebungen übrig ist (ErbStG 1955 § 1, § 34)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, Erbschafts- und Schenkungssteuergesetz 1955
(BGBl. Nr. 141/1955, Gesetzesnummer 10003850). § 1 (`NOR40088538`, ab 1. 8. 2008), § 34 (`NOR40105860`,
ab 18. 6. 2009).

Zitate:
* **§ 1 Abs 1 ErbStG:** „Der Steuer nach diesem Bundesgesetz unterliegen (Anm.: Z 1 aufgehoben durch
  VfGH, BGBl. I Nr. 9/2007) (Anm.: Z 2 aufgehoben durch VfGH, BGBl. I Nr. 39/2007) 3.
  Zweckzuwendungen.“ (Z 1 war der Erwerb von Todes wegen, Z 2 die Schenkung unter Lebenden.)
* **§ 34 Abs 1 Z 13 ErbStG:** „Abgaben nach diesem Bundesgesetz werden für Vorgänge gemäß § 1 Abs. 1
  Z 3, für die die Steuerschuld nach dem 31. Juli 2008 entsteht, nicht mehr erhoben. § 22 und § 24
  Abs. 2 sind letztmalig auf Erwerbe anzuwenden, für die die Steuerschuld vor dem 1. August 2008
  entsteht. § 33 ist auf Vorgänge, die sich nach Ablauf des Tages, an dem das Bundesgesetz BGBl. I
  Nr. 85/2008 im Bundesgesetzblatt kundgemacht wurde, ereignen, nicht mehr anzuwenden.“
* **§ 34 Abs 1 Z 14 ErbStG:** „§ 24 Abs. 1, § 25 und § 26 sind letztmalig auf Vorgänge anzuwenden, für
  die die Steuerschuld vor dem 1. August 2008 entstanden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "ErbStG 1955 §1" --gericht Vfgh`: vier Rechtssätze. Die für die Aufhebung maßgebenden:
* **VfGH G54/06 ua vom 7. 3. 2007** (ECLI:AT:VFGH:2007:G54.2006): „Aufhebung des §1 Abs1 Z1 ErbStG 1955
  mit E v 07.03.07, G54/06 ua, (VfSlg 18093/2007) unter Fristsetzung bis zum Ablauf des 31.07.08.“ Das
  aufgehobene Gesetz ist „auf alle bis zum Ablauf dieser Frist verwirklichten Tatbestände (mit Ausnahme
  des Anlassfalles) anzuwenden.“ (Wortlaut des Rechtssatzes, abgefragt über G119/08 vom 2. 12. 2008.)
* **VfGH G23/07 ua vom 15. 6. 2007** (ECLI:AT:VFGH:2007:G23.2007): „Gleichheitswidrigkeit des
  Grundtatbestandes der Besteuerung von Schenkungen unter Lebenden in §1 Abs1 Z2 ErbStG 1955“, Fristsetzung
  bis 31. 7. 2008, und: „Ob nach Aufhebung des Grundtatbestandes der Schenkungssteuer für
  Grundbesitzschenkungen eine Steuerpflicht im Bereich der Grunderwerbsteuer besteht, hat der Gerichtshof
  im vorliegenden Verfahren nicht zu beurteilen.“
VwGH zu § 34 ErbStG: 0 Treffer. Alles Weitere zum Altrecht (Tarif § 8, Steuerklassen, Befreiungen
nach § 15) ist nicht modelliert.

## Befunde

* **Erbschaften und Schenkungen nach dem 31. Juli 2008 (`nach_2008_keine_erbschaftssteuer`):** Für
  Erwerbe von Todes wegen und Schenkungen unter Lebenden, deren Steuerschuld nach dem 31. Juli 2008
  entsteht, kennt das geltende Gesetz keinen Steuertatbestand mehr (Z 1 und Z 2 aufgehoben; die
  Aufhebung wirkte nach der Fristsetzung des VfGH ab 1. 8. 2008, `Aufhebung`). Das Modell nennt das
  `aufgehoben`. Eine Erbschaft kostet daher keine Erbschaftssteuer; Grunderwerbsteuer und
  Eintragungsgebühr fallen bei einem geerbten Grundstück trotzdem an (siehe `Vermoegen/Belastung`).
* **Zweckzuwendungen (`zweckzuwendung_nicht_mehr_erhoben`):** Der einzige im Wortlaut verbliebene
  Tatbestand (Z 3) wird für Steuerschulden nach dem 31. Juli 2008 „nicht mehr erhoben“ (§ 34 Abs 1
  Z 13). Das Modell nennt das `nichtMehrErhoben`: Der Tatbestand steht noch im Gesetz, die Abgabe wird
  nicht mehr erhoben.
* **Vorher (`vorher_altrecht`):** Für Steuerschulden bis zum 31. Juli 2008 gilt das alte Recht; das
  Modell rechnet es nicht (`altrecht`, kein Betrag), statt 0 zu behaupten.
* **Kein Betrag, also nie 0 für Altfälle (`betrag_nie_positiv`):** `betragNachNeuemRecht` ist
  `some 0` für `aufgehoben` und `nichtMehrErhoben` und `none` für `altrecht`.

**Annahme:** Der Stichtag der Steuerschuld ist ein Datum (Parameter; bei Erwerben von Todes wegen der
Todestag, § 12 ErbStG, nicht zitiert).

## Nicht modelliert

* Das alte Recht für Vorgänge bis 31. Juli 2008 (Steuerklassen, Tarif § 8, Befreiungen § 15, Bewertung
  § 19), die Zweckzuwendung im Einzelnen, die Schenkungsmeldung (siehe `BAO/Schenkungsmeldung`).
* Die Stiftungseingangssteuer als Nachfolgeregelung (siehe `StiftEG/Eingangssteuer`).
* Die Frage, ob die Aufhebung auch für Vorgänge des § 15a (Vorteil durch Vermögensübertragung) wirkt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ErbStG.Rest

open Grundlagen

/-- Vorgang im Sinn von § 1 Abs 1 ErbStG. -/
inductive Vorgang where
  /-- § 1 Abs 1 Z 1: Erwerb von Todes wegen (aufgehoben durch BGBl. I Nr. 9/2007). -/
  | erwerbVonTodesWegen
  /-- § 1 Abs 1 Z 2: Schenkung unter Lebenden (aufgehoben durch BGBl. I Nr. 39/2007). -/
  | schenkungUnterLebenden
  /-- § 1 Abs 1 Z 3: Zweckzuwendung. -/
  | zweckzuwendung
  deriving DecidableEq, Repr

/-- Der letzte Tag, für den noch Steuerschuld nach altem Recht entsteht: 31. Juli 2008. -/
def letzterTag : Datum := ⟨2008, 7, 31⟩

/-- Ergebnis für einen Vorgang mit Steuerschuld an einem Tag. -/
inductive Ergebnis where
  /-- Steuerschuld bis zum 31. Juli 2008: altes Recht, vom Modell nicht gerechnet. -/
  | altrecht
  /-- Z 1 oder Z 2 aufgehoben (VfGH): kein Steuertatbestand mehr, Steuerschuld nach dem 31. Juli 2008. -/
  | aufgehoben
  /-- Z 3 besteht im Wortlaut, wird aber für Steuerschuld nach dem 31. Juli 2008 nicht mehr erhoben
      (§ 34 Abs 1 Z 13). -/
  | nichtMehrErhoben
  deriving DecidableEq, Repr

/-- § 1 Abs 1 mit § 34 Abs 1 Z 13 und Z 14 und VfGH G54/06 und G23/07: Steuerschuld nach dem
    31. Juli 2008 ist keine Erbschafts- oder Schenkungssteuer mehr. -/
def beurteile (v : Vorgang) (steuerschuld : Datum) : Ergebnis :=
  if Datum.lt letzterTag steuerschuld then
    match v with
    | .zweckzuwendung => .nichtMehrErhoben
    | .erwerbVonTodesWegen => .aufgehoben
    | .schenkungUnterLebenden => .aufgehoben
  else .altrecht

/-- Betrag nach neuem Recht in Cent: `some 0`, wenn nichts mehr erhoben wird; `none` beim Altrecht
    (nicht berechnet, nicht 0). -/
def betragNachNeuemRecht (v : Vorgang) (steuerschuld : Datum) : Option Nat :=
  match beurteile v steuerschuld with
  | .altrecht => none
  | .aufgehoben => some 0
  | .nichtMehrErhoben => some 0

/-- Befund (§ 1 Abs 1 Z 1 und 2, § 34 Abs 1 Z 13, VfGH): Erbschaften und Schenkungen mit Steuerschuld
    nach dem 31. Juli 2008 sind nicht mehr steuerbar. -/
theorem nach_2008_keine_erbschaftssteuer (v : Vorgang) (d : Datum) (h : Datum.lt letzterTag d = true)
    (hv : v ≠ .zweckzuwendung) : beurteile v d = .aufgehoben := by
  cases v <;> simp_all [beurteile]

/-- Befund (§ 34 Abs 1 Z 13): Zweckzuwendungen mit Steuerschuld nach dem 31. Juli 2008 werden nicht
    mehr erhoben. -/
theorem zweckzuwendung_nicht_mehr_erhoben (d : Datum) (h : Datum.lt letzterTag d = true) :
    beurteile .zweckzuwendung d = .nichtMehrErhoben := by
  simp [beurteile, h]

/-- Befund: Bis einschließlich 31. Juli 2008 gilt das alte Recht, für jeden Vorgang. -/
theorem vorher_altrecht (v : Vorgang) (d : Datum) (h : Datum.lt letzterTag d = false) :
    beurteile v d = .altrecht := by
  simp [beurteile, h]

/-- Befund: Nach dem Stichtag ist der Betrag 0, davor unbekannt: der Betrag ist nie ein von 0
    verschiedener Wert. -/
theorem betrag_nie_positiv (v : Vorgang) (d : Datum) (c : Nat)
    (h : betragNachNeuemRecht v d = some c) : c = 0 := by
  unfold betragNachNeuemRecht at h
  cases hb : beurteile v d <;> simp [hb] at h <;> exact h.symm

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Der Tod am 15. März 2020: Erwerb von Todes wegen aufgehoben, Betrag 0. Eine Schenkung am
    1. August 2008 ebenso; am 31. Juli 2008 noch altes Recht (kein Betrag); eine Zweckzuwendung im
    Dezember 2026 wird nicht mehr erhoben. -/
theorem erbstg_beispiele :
    beurteile .erwerbVonTodesWegen ⟨2020, 3, 15⟩ = .aufgehoben ∧
    betragNachNeuemRecht .erwerbVonTodesWegen ⟨2020, 3, 15⟩ = some 0 ∧
    beurteile .schenkungUnterLebenden ⟨2008, 8, 1⟩ = .aufgehoben ∧
    beurteile .schenkungUnterLebenden ⟨2008, 7, 31⟩ = .altrecht ∧
    betragNachNeuemRecht .schenkungUnterLebenden ⟨2008, 7, 31⟩ = none ∧
    beurteile .zweckzuwendung ⟨2026, 12, 5⟩ = .nichtMehrErhoben := by
  decide

end AustrianLawLean.ErbStG.Rest
