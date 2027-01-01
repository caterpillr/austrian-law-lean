import AustrianLawLean.GSVG.PvWanderversicherung

/-!
# BSVG: Leistungszugehörigkeit bei Versicherungszeiten in mehreren Pensionsversicherungen (§ 120)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 120 (`NOR40134381`). BGBl. I Nr. 146/2026 ändert den Paragraphen nicht.

**Personenkreis:** Versicherte mit Versicherungsmonaten in der Pensionsversicherung nach ASVG, GSVG und (oder) BSVG, für
Leistungen und für Rehabilitation und Gesundheitsvorsorge.

**Verhältnis zum GSVG und ASVG:** § 120 entspricht § 129 GSVG (und § 251a ASVG); gerechnet mit
`GSVG.PvWanderversicherung`, deren Reihenfolge ASVG, GSVG, BSVG auch die des § 120 Abs 4 lit b ist. § 129 Abs 5 GSVG und
§ 120 Abs 5 BSVG beschreiben dieselben Übertritte.

Zitate:
* **§ 120 Abs 2 BSVG:** „nur in einer der im Abs. 1 genannten Pensionsversicherungen vor, so ist der Versicherte dieser
  Pensionsversicherung zugehörig.“
* **§ 120 Abs 3 BSVG:** „wenn aber die gleiche Zahl von Versicherungsmonaten vorliegt, der Pensionsversicherung zugehörig, in
  der der letzte Versicherungsmonat vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, `BSVG §120`): 3 Treffer, alle gelesen. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0107675** (`ECLI:AT:OGH0002:1997:RS0107675`): Leistungen nur aus der Pensionsversicherung mit den meisten
  Versicherungsmonaten der letzten fünfzehn Jahre, ohne Ausgleichszahlungen zwischen den Trägern.
* **OGH RS0085037** (`ECLI:AT:OGH0002:1995:RS0085037`): »alle erworbenen Versicherungszeiten vom zuständigen Träger so behandelt
  werden, als ob sie bei ihm erworben worden wären«.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* Entscheidet sich die Zugehörigkeit zum BSVG, zählen die Monate nach ASVG und GSVG wie eigene (`bsvg_monate_werden_eigene`).

## Annahmen

(1) Die Monate sind die der letzten 15 Jahre vor dem Stichtag.

## Mutationsprüfung

Der Überlebende bei nachUebertritt vertauscht zwei Glieder einer Und-Verknüpfung: gleichwertig.

## Nicht modelliert

* @nicht-modelliert p120/abs8/z1/satz3: Neutrale Zeiten zählen beim Träger als neutrale Zeiten; sie gehen in keine Rechnung dieses
  Moduls ein.
* @nicht-modelliert p120/abs8/z2/satz2: Anmerkung zur aufgehobenen Z 3, kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 120 BSVG, OGH RS0085037 | `bsvg_mehrzahl_vor_letzter`, `bsvg_monate_werden_eigene`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvWanderversicherung

open AustrianLawLean.GSVG.PvWanderversicherung (PV Monate Art129)

/-- § 120 Abs 2 und 3: zuständige Versicherung nach den Monaten der letzten 15 Jahre (bei Gleichstand der letzte Monat, ohne
    Monate der letzte überhaupt), `none`, wenn der letzte Monat den Gleichstand nicht entscheidet.
    @key p120/abs1/satz1
    @key p120/abs1/satz2
    @key p120/abs2
    @key p120/abs3/satz1
    @key p120/abs3/satz2 -/
def zugehoerigkeit (m : Monate) (letzter : Option PV) : Option PV := GSVG.PvWanderversicherung.zugehoerigkeit m letzter

/-- § 120 Abs 4 lit a: Kalendermonate eines Leistungsanspruchs zählen als Ersatzmonate der Versicherung, in der der Anspruch
    bescheidmäßig festgestellt wurde (ohne die knappschaftliche Sonderregel).
    @key p120/abs4/satz1
    @key p120/abs4/lita -/
def mitLeistungsmonaten (m : Monate) (pv : PV) (monate : Nat) : Monate :=
  match pv with
  | .asvg => { m with asvg := m.asvg + monate }
  | .gsvg => { m with gsvg := m.gsvg + monate }
  | .bsvg => { m with bsvg := m.bsvg + monate }

/-- § 120 Abs 4 lit b: Rang sich deckender Monate (kleiner geht vor): zuerst die Art, bei gleicher Art ASVG, GSVG, BSVG.
    @key p120/abs4/litb/satz1
    @key p120/abs4/litb/strich1
    @key p120/abs4/litb/strich2
    @key p120/abs4/litb/strich3
    @key p120/abs4/litb/strich4
    @key p120/abs4/litb/strich5
    @key p120/abs4/litb/s1
    @key p120/abs4/litb/strich6
    @key p120/abs4/litb/strich7
    @key p120/abs4/litb/strich8 -/
def rang (a : Art129) (p : PV) : Nat := GSVG.PvWanderversicherung.rang129 a p

/-- § 120 Abs 5: Nach einem Übertritt (BSVG zu GSVG oder ASVG, GSVG zu ASVG) ist bei Arbeitsunfall oder Berufskrankheit die
    Versicherung zuständig, bei der zum Versicherungsfall die Unfallversicherung bestand. `none`: die Sonderregel gilt nicht.
    @key p120/abs5 -/
def nachUebertritt (von nach unfallversichertBei : PV) (unfallNachUebertritt erwerbsunfaehigkeitOderTod : Bool) : Option PV :=
  GSVG.PvWanderversicherung.nachUebertritt von nach unfallversichertBei unfallNachUebertritt erwerbsunfaehigkeitOderTod

/-- § 120 Abs 6: Zugehörigkeit für Rehabilitation und Gesundheitsvorsorge; bei mehreren zuletzt die Reihenfolge ASVG, GSVG,
    BSVG. Wer Pension bezieht und versichert ist, gilt als versichert.
    @key p120/abs6/satz1
    @key p120/abs6/lita
    @key p120/abs6/litb
    @key p120/abs6/s1 -/
def rehaZugehoerigkeit (zuletzt : List PV) (versichert : Bool) (pensionBei : Option PV) : Option PV :=
  GSVG.PvWanderversicherung.rehaZugehoerigkeit zuletzt versichert pensionBei

/-- § 120 Abs 7 Satz 1 mit Abs 2, 3 und 5 und § 245 Abs 7 ASVG: laufende Pension vor § 245 Abs 7 ASVG, sonst Abs 5, sonst Abs 2
    und 3; Widerspruch von § 245 Abs 7 und Abs 5: `none`.
    @key p120/abs3/satz3
    @key p120/abs7/satz1 -/
def zustaendig (laufendePensionBei : Option PV) (knappschaft245Abs7 : Bool) (abs5 : Option PV) (m : Monate)
    (letzter : Option PV) : Option PV :=
  GSVG.PvWanderversicherung.zustaendig laufendePensionBei knappschaft245Abs7 abs5 m letzter

/-- § 120 Abs 7 Satz 2: In den Fällen des § 123 Abs 3 (Erwerbsunfähigkeitspension nach Rehabilitation) wird neu festgestellt.
    Lesart wie zu § 129 Abs 7 Satz 2 GSVG: nach Abs 1 bis 5, ohne den Vorrang der bisherigen Zugehörigkeit.
    @key p120/abs7/satz2 -/
def zustaendigBeiWeiterem (fallAbs3 : Bool) (laufendePensionBei : Option PV) (knappschaft245Abs7 : Bool) (abs5 : Option PV)
    (m : Monate) (letzter : Option PV) : Option PV :=
  GSVG.PvWanderversicherung.zustaendigBeiWeiterem fallAbs3 laufendePensionBei knappschaft245Abs7 abs5 m letzter

/-- § 120 Abs 8 Z 1: Ist das BSVG zuständig, zählen Beitrags- und Ersatzmonate nach ASVG und GSVG wie eigene: die Summe. Sonst
    gilt das Recht der anderen Versicherung (`none`).
    @key p120/abs8/satz1
    @key p120/abs8/z1/satz1
    @key p120/abs8/z1/satz2 -/
def monateBeimBsvgTraeger (zustaendigBei : PV) (m : Monate) : Option Nat :=
  if zustaendigBei = .bsvg then some (m.asvg + m.gsvg + m.bsvg) else none

/-- § 120 Abs 8 Z 2 Satz 1: Beiträge zur Höherversicherung nach § 248 ASVG und § 141 GSVG gelten als solche nach § 132 Abs 1.
    @key p120/abs8/z2/satz1 -/
def hoeherversicherungsbeitraege (zustaendigBei : PV) (bsvg asvg gsvg : Nat) : Option Nat :=
  if zustaendigBei = .bsvg then some (bsvg + asvg + gsvg) else none

theorem bsvg_mehrzahl_vor_letzter :
    zugehoerigkeit ⟨100, 0, 60⟩ (some .bsvg) = some .asvg ∧ zugehoerigkeit ⟨60, 0, 100⟩ (some .asvg) = some .bsvg ∧
    zugehoerigkeit ⟨90, 0, 90⟩ (some .bsvg) = some .bsvg ∧ zugehoerigkeit ⟨90, 0, 90⟩ (some .gsvg) = none ∧
    zugehoerigkeit ⟨0, 0, 0⟩ (some .bsvg) = some .bsvg ∧ zugehoerigkeit ⟨0, 0, 12⟩ none = some .bsvg ∧
    nachUebertritt .bsvg .gsvg .gsvg true true = some .gsvg ∧ nachUebertritt .gsvg .bsvg .bsvg true true = none ∧
    zustaendig (some .gsvg) false none ⟨0, 0, 100⟩ none = some .gsvg ∧
    zustaendigBeiWeiterem true (some .gsvg) false none ⟨0, 0, 100⟩ none = some .bsvg ∧
    zustaendigBeiWeiterem false (some .gsvg) false none ⟨0, 0, 100⟩ none = some .gsvg ∧
    zustaendig none true none ⟨0, 100, 0⟩ none = some .asvg ∧ zustaendig none false none ⟨0, 100, 0⟩ none = some .gsvg ∧
    rehaZugehoerigkeit [.bsvg, .gsvg] true none = some .gsvg ∧ rehaZugehoerigkeit [.bsvg] false (some .asvg) = some .asvg ∧
    rang .pflichtErwerb .bsvg < rang .ersatzWirksam .asvg ∧ rang .freiwillig .asvg < rang .freiwillig .bsvg := by decide

/-- Leistungsmonate zählen in der Versicherung, die den Anspruch feststellte, und können die Zugehörigkeit ändern. -/
theorem bsvg_monate_werden_eigene :
    monateBeimBsvgTraeger .bsvg ⟨100, 20, 300⟩ = some 420 ∧ monateBeimBsvgTraeger .asvg ⟨100, 20, 300⟩ = none ∧
    hoeherversicherungsbeitraege .bsvg 100 20 3 = some 123 ∧ hoeherversicherungsbeitraege .gsvg 100 20 3 = none ∧
    zugehoerigkeit (mitLeistungsmonaten ⟨60, 0, 0⟩ .bsvg 61) none = some .bsvg ∧
    zugehoerigkeit (mitLeistungsmonaten ⟨0, 60, 0⟩ .asvg 61) none = some .asvg ∧
    zugehoerigkeit (mitLeistungsmonaten ⟨0, 0, 60⟩ .gsvg 61) none = some .gsvg := by decide

end AustrianLawLean.BSVG.PvWanderversicherung
