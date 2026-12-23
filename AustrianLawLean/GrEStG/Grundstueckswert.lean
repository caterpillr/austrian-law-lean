import AustrianLawLean.GrEStG.Uebergang
import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: der Wert des Grundstückes (GrEStG § 6)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 6 (`NOR40269929`, ab
1. Juli 2025). Von 2016 bis 30. Juni 2025 stand der Grundstückswert samt Nachweis des geringeren gemeinen Werts in § 4 Abs 1
(`NOR40178351`); § 6 (`NOR40162265`) nannte nur den Einheitswert. Gerechnet ist der Grundstückswert ab 2016 (Verwirklichung oder Tod,
§ 18 Abs 2p Satz 1, `GrEStG/Uebergang`); davor kein Ergebnis.

Zitate:
* **§ 6 Abs 1 Z 1 GrEStG:** „bei land- und forstwirtschaftlichen Grundstücken der Einheitswert, wobei jener Einheitswert maßgeblich ist, der
  auf den dem Erwerbsvorgang unmittelbar vorausgegangenen Feststellungszeitpunkt festgestellt ist;“
* **§ 6 Abs 2 Satz 1 GrEStG:** „Bildet das Grundstück, das Gegenstand des Erwerbsvorganges ist, einen Teil einer wirtschaftlichen Einheit
  (Untereinheit), für die ein Einheitswert festgestellt ist, so ist als Wert der entsprechende Teilbetrag des Einheitswertes anzusetzen.“
* **§ 6 Abs 4 Schlussteil Satz 3 GrEStG:** „Weist ein Steuerschuldner nach, dass der gemeine Wert des Grundstückes im Zeitpunkt des
  Entstehens der Steuerschuld geringer ist als der nach der Verordnung ermittelte Grundstückswert, gilt der geringere gemeine Wert als
  Grundstückswert.“
* **§ 6 Abs 4 Schlussteil Satz 4 GrEStG:** „Erfolgt dieser Nachweis durch Vorlage eines Schätzungsgutachtens, das von einem allgemein
  beeideten und gerichtlich zertifizierten Immobiliensachverständigen erstellt wurde, hat der von diesem festgestellte Wert die Vermutung der
  Richtigkeit für sich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §6“ (13 Treffer, alle gelesen), VfGH (5 Treffer, alle gelesen). Die meisten
betreffen den Einheitswert vor 2014. VwGH Ro 2019/16/0006: der Grundstückswert ist ein Hilfswert; Ro 2019/16/0005: beim Baurecht ist die
Gegenleistung mindestens der Grundstückswert.

## Spannungen

**Wortlautfragen:** Für den nach der Verordnung ermittelten Grundstückswert stellt das Gesetz zwei Wege nebeneinander (dreifacher Bodenwert
plus Gebäude, oder Immobilienpreisspiegel), ohne eine Rangfolge; nach der Grundstückswertverordnung (BGBl. II Nr. 442/2015) kann der
Steuerschuldner je wirtschaftlicher Einheit wählen.

**Annahmen:** (1) Die Beträge der Verordnungsmethoden (Pauschalwert samt Hochrechnungsfaktoren und Baukostenfaktoren je Gemeinde und Land,
Wert aus dem Immobilienpreisspiegel samt Abschlag) sind Eingaben: die Tabellen der Verordnung sind zu umfangreich für eine Nachrechnung.
(2) Ob ein Gutachten widerlegt ist und ob ein anderer Nachweis gelungen ist, sind Wertungen der Behörde.

## Befunde

* **Der Nachweis senkt nur (`grest_nachweis_nie_erhoeht`):** Ein gemeiner Wert über dem Verordnungswert ändert nichts.
* **Gutachten wirkt ohne Widerlegung (`grest_gutachten_gilt_bis_widerlegt`):** Ein Gutachten eines beeideten Sachverständigen gilt, solange
  es nicht widerlegt ist; ist das offen, gibt es kein Ergebnis.

## Nicht modelliert

* Die Grundstückswertverordnung (Pauschalwertmodell, Immobilienpreisspiegel, Abschlag).
* Die Feststellung der Einheitswerte, die Zerlegungsgrundsätze (§ 6 Abs 2 Satz 2) und die Voraussetzungen der Fortschreibungen und
  Nachfeststellungen (Bewertungsgesetz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 GrEStG (Einheitswert, Grundstückswert, Nachweis des geringeren gemeinen Werts) | `grest_nachweis_nie_erhoeht`, `grest_gutachten_gilt_bis_widerlegt`, `grest_teil_ohne_wirkung`

namespace AustrianLawLean.GrEStG.Grundstueckswert

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 6 Abs 4: die zwei Wege, den Grundstückswert nach der Verordnung zu berechnen. -/
inductive Methode where
  /-- Hochgerechneter dreifacher Bodenwert (§ 53 Abs 2 BewG) plus (anteiliger) Gebäudewert. -/
  | pauschalwert (bodenwertHochgerechnet gebaeudewert : Nat)
  /-- Aus einem geeigneten Immobilienpreisspiegel abgeleiteter Wert, mit dem Abschlag der Verordnung. -/
  | preisspiegel (abgeleiteterWert : Nat)
  deriving DecidableEq, Repr

/-- § 6 Abs 4: der Verordnungswert.
    @key 10004531/p6/abs4/satz1, 10004531/p6/abs4/strich1/satz1, 10004531/p6/abs4/strich1/satz2, 10004531/p6/abs4/strich2, 10004531/p6/abs4/s1/satz1 -/
def verordnungswert : Methode → Nat
  | .pauschalwert b g => b + g
  | .preisspiegel w => w

/-- § 6 Abs 4 Schlussteil Satz 3 und 4: der Nachweis eines geringeren gemeinen Werts. -/
inductive Nachweis where
  | keiner
  /-- Gutachten eines allgemein beeideten und gerichtlich zertifizierten Immobiliensachverständigen; `widerlegt`: die Vermutung ist entkräftet. -/
  | gutachten (gemeinerWert : Nat) (widerlegt : Wertung)
  /-- Anderer Nachweis; `gelungen`: die Behörde hält ihn für erbracht. -/
  | anderer (gemeinerWert : Nat) (gelungen : Wertung)
  deriving DecidableEq, Repr

/-- § 6 Abs 4: der Grundstückswert; `none`: die Beurteilung des Nachweises ist offen.
    @key 10004531/p6/abs1/z2, 10004531/p6/abs1/s1, 10004531/p6/abs4/s1/satz3, 10004531/p6/abs4/s1/satz4 -/
def grundstueckswert (verordnung : Nat) : Nachweis → Option Nat
  | .keiner => some verordnung
  | .gutachten w widerlegt =>
    match widerlegt with
    | .nein => some (min verordnung w)
    | .ja => some verordnung
    | .offen => none
  | .anderer w gelungen =>
    match gelungen with
    | .ja => some (min verordnung w)
    | .nein => some verordnung
    | .offen => none

/-- Ab wann der Grundstückswert des § 6 Abs 4 (bis 30. Juni 2025 § 4 Abs 1) gilt: ab 2016 (Verwirklichung oder Tod, § 18 Abs 2p Satz 1);
    `none`: vorher (nicht gerechnet) oder der Tag fehlt. -/
def grundstueckswertAm (f : Uebergang.Fall) (verordnung : Nat) (n : Nachweis) : Option Nat :=
  match Uebergang.neu .reform2016 f with
  | some true => grundstueckswert verordnung n
  | _ => none

/-- § 6 Abs 1 Z 1, Abs 2 und 3: der Einheitswert eines land- und forstwirtschaftlichen Grundstückes. `festgestellt`: zum letzten
    Feststellungszeitpunkt; `teilbetrag`: bei einer Untereinheit (Abs 2); `fortschreibung`: die Voraussetzungen für eine Fortschreibung oder
    Nachfeststellung sind eingetreten; `erfasstTeil`: die Wertabweichung erstreckt sich auf die Untereinheit; `besonderer`: der auf den Stichtag
    ermittelte besondere Einheitswert (der der Untereinheit). `none`: offen oder der nötige Wert fehlt.
    @key 10004531/p6/abs1/satz1, 10004531/p6/abs1/z1, 10004531/p6/abs2/satz1, 10004531/p6/abs2/satz2, 10004531/p6/abs3 -/
def einheitswert (festgestellt : Nat) (teilbetrag : Option Nat) (fortschreibung erfasstTeil : Wertung) (besonderer : Option Nat) :
    Option Nat :=
  let wirkt : Wertung := match teilbetrag with
    | none => fortschreibung
    | some _ => Wertung.und fortschreibung erfasstTeil
  match wirkt with
  | .ja => besonderer
  | .nein => some (teilbetrag.getD festgestellt)
  | .offen => none

/-! ## Sätze -/

/-- Befund: Der Nachweis des gemeinen Werts erhöht den Grundstückswert nie. -/
theorem grest_nachweis_nie_erhoeht (v : Nat) (n : Nachweis) (w : Nat) (h : grundstueckswert v n = some w) : w ≤ v := by
  cases n with
  | keiner => simp [grundstueckswert] at h; omega
  | gutachten g x => cases x <;> simp [grundstueckswert] at h <;> omega
  | anderer g x => cases x <;> simp [grundstueckswert] at h <;> omega

/-- Befund (Satz 4): Ein nicht widerlegtes Gutachten eines beeideten Sachverständigen setzt den geringeren Wert durch; ist die Widerlegung
    offen, gibt es kein Ergebnis, bei Widerlegung gilt der Verordnungswert. -/
theorem grest_gutachten_gilt_bis_widerlegt (v g : Nat) (h : g ≤ v) :
    grundstueckswert v (.gutachten g .nein) = some g ∧ grundstueckswert v (.gutachten g .offen) = none ∧
    grundstueckswert v (.gutachten g .ja) = some v := by
  simp [grundstueckswert, Nat.min_eq_right h]

/-- Befund (Abs 3 Schlussteil): Erfasst die Wertabweichung die Untereinheit nicht, bleibt es beim Teilbetrag, auch wenn für die wirtschaftliche
    Einheit fortzuschreiben ist. -/
theorem grest_teil_ohne_wirkung (f t : Nat) (b : Option Nat) :
    einheitswert f (some t) .ja .nein b = some t := by
  simp [einheitswert, Wertung.und]

/-- Beispiele: Pauschalwert 100 000 + 150 000 Euro; Gutachten über 220 000 senkt, über 300 000 nicht; vor 2016 kein Ergebnis; Fortschreibung
    ohne besonderen Wert offen. -/
theorem grest_wert_beispiele :
    verordnungswert (.pauschalwert 10000000 15000000) = 25000000 ∧ verordnungswert (.preisspiegel 7) = 7 ∧
    grundstueckswert 25000000 (.anderer 22000000 .ja) = some 22000000 ∧
    grundstueckswert 25000000 (.anderer 30000000 .ja) = some 25000000 ∧
    grundstueckswert 25000000 (.anderer 22000000 .nein) = some 25000000 ∧
    grundstueckswertAm ⟨some ⟨2015, 12, 31⟩, none, none, none, none⟩ 100 .keiner = none ∧
    grundstueckswertAm ⟨some ⟨2016, 1, 1⟩, none, none, none, none⟩ 100 .keiner = some 100 ∧
    einheitswert 900 none .nein .offen none = some 900 ∧ einheitswert 900 none .ja .offen (some 1000) = some 1000 ∧
    einheitswert 900 none .ja .offen none = none ∧ einheitswert 900 (some 100) .ja .offen (some 120) = none := by
  decide

/-! @nicht-modelliert 10004531/p6/abs4/s1/satz2: Verordnungsermächtigung (Grundstückswertverordnung); Verordnungsrecht. -/

end AustrianLawLean.GrEStG.Grundstueckswert
