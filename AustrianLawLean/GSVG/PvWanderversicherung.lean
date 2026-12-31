import AustrianLawLean.ASVG.Kindeseigenschaft

/-!
# GSVG: Kinder und Leistungszugehörigkeit in der Pensionsversicherung (§§ 128 und 129)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 128 (`NOR40264400`),
§ 129 (`NOR40134324`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 128 Abs 1 GSVG:** „Die in Z. 4 und 5 genannten Personen gelten nur dann als Kinder, wenn sie mit dem Versicherten ständig
  in Hausgemeinschaft leben“.
* **§ 129 Abs 1 GSVG:** „so kommen für ihn die Leistungen aus der Pensionsversicherung in Betracht, der er zugehörig ist.“
* **§ 129 Abs 3 GSVG:** „wenn aber die gleiche Zahl von Versicherungsmonaten vorliegt, der Pensionsversicherung zugehörig, in
  der der letzte Versicherungsmonat vorliegt.“
* **§ 129 Abs 8 Z 1 GSVG:** „Beitragsmonate nach dem Allgemeinen Sozialversicherungsgesetz und nach dem
  Bauern-Sozialversicherungsgesetz gelten als Beitragsmonate nach diesem Bundesgesetz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen: § 245 ASVG (Abs 7 ist nach § 129 Abs 3 GSVG anzuwenden).

## Rechtsprechung

Abgefragt am 31. 12. 2026 (Justiz): `GSVG §128` 10 Treffer, `GSVG §129` 8, alle gelesen. VwGH: `GSVG §128` 0, `GSVG §129`
2 Treffer, nicht gelesen. VfGH und BVwG nicht abgefragt.

* **OGH RS0085037** (`ECLI:AT:OGH0002:1995:RS0085037`): »Das Wesen der Wanderversicherungsregelung besteht darin, dass alle
  erworbenen Versicherungszeiten vom zuständigen Träger so behandelt werden, als ob sie bei ihm erworben worden wären«.
* **OGH RS0109046** (`ECLI:AT:OGH0002:1997:RS0109046`): »dann ist der Leistungsanspruch unabhängig von der Dauer, der
  zeitlichen Lagerung und (bei sich deckenden Zeiten) von der wirtschaftlichen Bedeutung der versicherten Tätigkeit
  ausschließlich nach dem GSVG zu prüfen.«
* **OGH RS0089658** (`ECLI:AT:OGH0002:1987:RS0089658`): »Neben der die Arbeitskraft überwiegend beanspruchenden
  Schulausbildung oder Berufsausbildung erzielte Einkünfte jeglicher Art berühren daher weder den Grund noch die Höhe des
  Anspruchs auf Waisenpension.«
* **OGH RS0113891** (`ECLI:AT:OGH0002:2000:RS0113891`): »War im Zeitpunkt des Eintrittes der Erwerbsunfähigkeit die
  Kindeseigenschaft im Sinne des § 252 Abs 2 Z 1 ASVG nicht mehr gegeben, so kann sie nicht im Sinne des § 252 Abs 2 Z 2 ASVG
  wieder aufleben«. Zur damaligen Zählung der Z 2 (heute Z 3).
* **OGH RS0111128** (`ECLI:AT:OGH0002:1998:RS0111128`): »Die Kindeseigenschaft des Sohnes bleibt während des Zivildienstes
  nicht aufrecht«. Der Dienst ist keine Ausbildung nach Z 1.

## Spannungen

### § 129 Abs 3 sagt nichts, wenn der letzte Monat in einer kleineren Versicherung liegt
**Art:** Ergänzung
**Wortlaut:** Bei Gleichstand der größten Monatszahl entscheidet die Versicherung des letzten Monats. Liegt der letzte Monat in
der dritten, kleineren Versicherung, nennt der Satz sie nach dem Wortlaut, obwohl sie nicht die gleiche Zahl hat.
**Rechtsprechung:** Keine gelesen.
**Modell:** `zugehoerigkeit` gibt dann `none` (offen).

## Befunde

* **Bei verschiedenen Versicherungen in den letzten 15 Jahren entscheidet die Mehrzahl der Monate, nicht die letzte Tätigkeit
  (`mehrzahl_vor_letzter`).**
* **Wer zuständig ist, rechnet die Monate der anderen beiden mit (`monate_zusammen`).**

**Annahmen:** (1) Die Monate der letzten 15 Jahre sind schon nach Abs 4 lit b ohne Doppelzählung angegeben, mit den Monaten
des Pensionsbezugs nach lit a. (2) Ob ein Unfall nach dem Übertritt eintrat, ist Eingabe.

## Lesarten

* § 129 Abs 7 Satz 2 (Fälle des § 132 Abs 3): Die Zugehörigkeit wird nach den Abs 1 bis 5 neu festgestellt
  (`zustaendigBeiWeiterem`). Gegenlesart: Der Satz verweist auf eine eigene, nicht geregelte Feststellung.

## Nicht modelliert

@nicht-modelliert p129/abs4/lita: Monate eines früheren Pensionsanspruchs zählen als Ersatz- oder Beitragsmonate der zahlenden Versicherung, die Monatszahlen der Eingabe enthalten sie
@nicht-modelliert p129/abs8/z2/satz1: Beiträge zur Höherversicherung nach ASVG und BSVG zählen als solche nach § 141 Abs 1, der nicht Teil dieses Pakets ist
@nicht-modelliert p129/abs8/z2/satz2: Anmerkung des RIS zur aufgehobenen Z 3, kein Normtext
@nicht-modelliert p129/abs8/z1/satz3: neutrale Zeiten der anderen Gesetze gelten als neutrale Zeiten des GSVG; ob eine Zeit neutral ist, entscheiden die anderen Gesetze

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`): Die einzige Überlebende betrifft nur den Testwert `k` der Sätze. `Monate.von` hat keinen
gültigen Mutanten.
-/

-- Modultabelle: §§ 128 und 129 GSVG, § 245 Abs 7 ASVG, OGH RS0085037, RS0109046 | `mehrzahl_vor_letzter`, `monate_zusammen`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvWanderversicherung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Kindeseigenschaft (Kind kindeseigenschaft)

/-! ## § 128: Kinder -/

/-- § 128 Abs 1: das Verhältnis des Kindes zur versicherten Person. -/
inductive Verwandtschaft where
  | eigenesOderWahlkind
  | stiefkind
  | enkel
  deriving DecidableEq

/-- § 128 Abs 1: Gehört das Kind zum Kreis? Stiefkinder und Enkel brauchen die ständige Hausgemeinschaft, Enkel zusätzlich
Unterhaltsberechtigung (§ 232 ABGB) und den Wohnsitz beider im Inland.
    @key p128/abs1/z1
    @key p128/abs1/z4
    @key p128/abs1/z5
    @key p128/abs1/s1/satz1 -/
def kindKreis (v : Verwandtschaft) (hausgemeinschaft unterhaltsberechtigt beideImInland : Wertung) : Wertung :=
  match v with
  | .eigenesOderWahlkind => ja
  | .stiefkind => hausgemeinschaft
  | .enkel => und hausgemeinschaft (und unterhaltsberechtigt beideImInland)

/-- § 128 Abs 1 Schlussteil Satz 2: Besteht die ständige Hausgemeinschaft? Sie besteht weiter bei vorübergehendem Aufenthalt
auswärts, Ausbildung, zeitweiliger Heilbehandlung oder Obsorge eines Dritten auf Veranlassung und überwiegend auf Kosten der
versicherten Person oder auf Anordnung von Jugendfürsorge oder Gericht. Sonst, ohne gemeinsames Wohnen, `nein`.
    @key p128/abs1/s1/satz2 -/
def hausgemeinschaft (wohntZusammen voruebergehendAuswaerts ausbildung heilbehandlung obsorgeDritterAufKosten
    obsorgeAngeordnet : Bool) : Bool :=
  wohntZusammen || voruebergehendAuswaerts || ausbildung || heilbehandlung || obsorgeDritterAufKosten || obsorgeAngeordnet

/-- § 128 Abs 1 und 2: Kindeseigenschaft: Kreis des Abs 1 und, ab 18, Ausbildung, Freiwilligendienst oder Erwerbsunfähigkeit
wie bei § 252 ASVG.
    @key p128/abs1/satz1
    @key p128/abs2/satz1
    @key p128/abs2/z1/satz1
    @key p128/abs2/z1/lita
    @key p128/abs2/z1/litb
    @key p128/abs2/z2
    @key p128/abs2/z3 -/
def istKind (kreis : Wertung) (k : Kind) (freiwilligendienst : Wertung) : Wertung :=
  und kreis (kindeseigenschaft k freiwilligendienst)

/-- § 128 Abs 3: Die wegen einer pflichtversicherten Erwerbstätigkeit weggefallene Kindeseigenschaft der erwerbsunfähigen
Person lebt mit deren Ende wieder auf. Für andere Wegfallgründe sagt der Satz nichts.
    @key p128/abs3 -/
def lebtWiederAuf (wegenErwerbstaetigkeitWeggefallen erwerbstaetigkeitBeendet : Bool) (weiterErwerbsunfaehig : Wertung) :
    Wertung :=
  if !wegenErwerbstaetigkeitWeggefallen then offen
  else if !erwerbstaetigkeitBeendet then nein
  else weiterErwerbsunfaehig

/-! ## § 129: Leistungszugehörigkeit -/

/-- Die drei Pensionsversicherungen des § 129 Abs 1. -/
inductive PV where
  | asvg
  | gsvg
  | bsvg
  deriving DecidableEq

/-- Versicherungsmonate je Pensionsversicherung. -/
structure Monate where
  asvg : Nat
  gsvg : Nat
  bsvg : Nat

private def Monate.von (m : Monate) : PV → Nat
  | .asvg => m.asvg
  | .gsvg => m.gsvg
  | .bsvg => m.bsvg

/-- § 129 Abs 2 und 3: Welche Versicherung ist zuständig? `m`: Monate der letzten 15 Jahre vor dem Stichtag, `letzter`: die
Versicherung des letzten Versicherungsmonats. Gleichstand der größten Zahl entscheidet der letzte Monat, wenn er bei einer der
Gleichstehenden liegt; sonst `none`.
    @key p129/abs1/satz1
    @key p129/abs1/satz2
    @key p129/abs2
    @key p129/abs3/satz1
    @key p129/abs3/satz2 -/
def zugehoerigkeit (m : Monate) (letzter : Option PV) : Option PV :=
  let top := max m.asvg (max m.gsvg m.bsvg)
  if top = 0 then letzter
  else match [PV.asvg, .gsvg, .bsvg].filter (fun p => m.von p = top) with
    | [p] => some p
    | gleiche => letzter.filter (fun l => gleiche.contains l)

/-- § 129 Abs 5: Nach einem Übertritt (BSVG zu GSVG oder ASVG, GSVG zu ASVG) ist bei Arbeitsunfall oder Berufskrankheit
die Versicherung zuständig, bei der zum Versicherungsfall die Unfallversicherung bestand (Erwerbsunfähigkeit oder Tod).
`none`: die Sonderregel gilt nicht.
    @key p129/abs5 -/
def nachUebertritt (von nach unfallversichertBei : PV) (unfallNachUebertritt erwerbsunfaehigkeitOderTod : Bool) :
    Option PV :=
  let uebertritt := (von == .bsvg && (nach == .gsvg || nach == .asvg)) || (von == .gsvg && nach == .asvg)
  if uebertritt && unfallNachUebertritt && erwerbsunfaehigkeitOderTod then some unfallversichertBei else none

/-- § 129 Abs 3 Satz 3 und Abs 7: Vorrang der bisherigen Zugehörigkeit bei laufender Pension und des § 245 Abs 7 ASVG
(Knappschaft, mehr als die Hälfte der Monate, Ausscheiden wegen Stilllegung nach 1975), sonst Abs 5, sonst Abs 2 und 3. Treffen
§ 245 Abs 7 und Abs 5 mit verschiedenem Ergebnis zusammen: `none`.
    @key p129/abs3/satz3
    @key p129/abs7/satz1 -/
def zustaendig (laufendePensionBei : Option PV) (knappschaft245Abs7 : Bool) (abs5 : Option PV) (m : Monate)
    (letzter : Option PV) : Option PV :=
  match laufendePensionBei with
  | some p => some p
  | none =>
    if knappschaft245Abs7 then
      (match abs5 with
        | some p => if p = .asvg then some .asvg else none
        | none => some .asvg)
    else abs5.orElse (fun _ => zugehoerigkeit m letzter)

/-- § 129 Abs 7 Satz 2: In den Fällen des § 132 Abs 3 (Erwerbsunfähigkeitspension nach Rehabilitation eines Pensionsbeziehers) ist
die Zugehörigkeit neu festzustellen. Lesart: nach den Abs 1 bis 5, der Vorrang der bisherigen Zugehörigkeit (Satz 1) gilt
nicht. Gegenlesart: »nicht berührt« verweist auf eine eigene, hier nicht geregelte Feststellung. `fallAbs3`: ein Fall des
§ 132 Abs 3 (`GSVG.PvErwerbsunfaehigkeit.anspruchNachReha`).
    @key p129/abs7/satz2 -/
def zustaendigBeiWeiterem (fallAbs3 : Bool) (laufendePensionBei : Option PV) (knappschaft245Abs7 : Bool) (abs5 : Option PV)
    (m : Monate) (letzter : Option PV) : Option PV :=
  zustaendig (if fallAbs3 then none else laufendePensionBei) knappschaft245Abs7 abs5 m letzter

/-- § 129 Abs 6: Zugehörigkeit für Rehabilitation und Gesundheitsvorsorge. `zuletzt`: die Versicherungen, bei denen die Person
zuletzt versichert war (bei mehreren gilt die Reihenfolge ASVG, GSVG, BSVG des Abs 4 lit b); `pensionBei`: die Versicherung der
Pension. Wer beides ist, gilt als versichert.
    @key p129/abs6/satz1
    @key p129/abs6/lita
    @key p129/abs6/litb
    @key p129/abs6/s1 -/
def rehaZugehoerigkeit (zuletzt : List PV) (versichert : Bool) (pensionBei : Option PV) : Option PV :=
  if versichert || pensionBei.isNone then
    [PV.asvg, .gsvg, .bsvg].find? (fun p => zuletzt.contains p)
  else pensionBei

/-- § 129 Abs 4 lit b: Art eines Monats für die Rangfolge sich deckender Monate. -/
inductive Art129 where
  /-- Strich 1: Beitragsmonat aus Erwerbstätigkeit, auch nach § 115 Abs 1 Z 2. -/
  | pflichtErwerb
  /-- Strich 2: leistungswirksamer Ersatzmonat (ohne §§ 116a, 116b) und § 3 Abs 3. -/
  | ersatzWirksam
  /-- Strich 3. -/
  | freiwillig
  /-- Strich 4: §§ 116a, 116b. -/
  | erziehung
  /-- Strich 5. -/
  | ersatzUnwirksam

/-- § 129 Abs 4 lit b: Rang (kleiner geht vor): zuerst die Art, bei gleicher Art ASVG, GSVG, BSVG.
    @key p129/abs4/satz1
    @key p129/abs4/litb/satz1
    @key p129/abs4/litb/strich1
    @key p129/abs4/litb/strich2
    @key p129/abs4/litb/strich3
    @key p129/abs4/litb/strich4
    @key p129/abs4/litb/strich5
    @key p129/abs4/litb/s1
    @key p129/abs4/litb/strich6
    @key p129/abs4/litb/strich7
    @key p129/abs4/litb/strich8 -/
def rang129 (a : Art129) (p : PV) : Nat :=
  let art := match a with
    | .pflichtErwerb => 0
    | .ersatzWirksam => 1
    | .freiwillig => 2
    | .erziehung => 3
    | .ersatzUnwirksam => 4
  let pv := match p with
    | .asvg => 0
    | .gsvg => 1
    | .bsvg => 2
  art * 3 + pv

/-- § 129 Abs 8 Z 1: Ist die GSVG-Versicherung zuständig, zählen Beitrags- und Ersatzmonate nach ASVG und BSVG wie eigene: die
Summe. Sonst gilt das Recht der anderen Versicherung (`none`).
    @key p129/abs8/satz1
    @key p129/abs8/z1/satz1
    @key p129/abs8/z1/satz2 -/
def monateBeimGsvgTraeger (zustaendigBei : PV) (m : Monate) : Option Nat :=
  if zustaendigBei = .gsvg then some (m.asvg + m.gsvg + m.bsvg) else none

/-! ## Sätze -/

theorem kinder_beispiele :
    kindKreis .eigenesOderWahlkind nein nein nein = ja ∧ kindKreis .stiefkind ja nein nein = ja ∧
    kindKreis .stiefkind nein ja ja = nein ∧ kindKreis .enkel ja ja ja = ja ∧ kindKreis .enkel ja nein ja = nein ∧
    kindKreis .enkel ja ja nein = nein ∧ kindKreis .enkel nein ja ja = nein ∧
    hausgemeinschaft true false false false false false = true ∧ hausgemeinschaft false true false false false false = true ∧
    hausgemeinschaft false false true false false false = true ∧ hausgemeinschaft false false false true false false = true ∧
    hausgemeinschaft false false false false true false = true ∧ hausgemeinschaft false false false false false true = true ∧
    hausgemeinschaft false false false false false false = false ∧
    lebtWiederAuf true true ja = ja ∧ lebtWiederAuf true false ja = nein ∧ lebtWiederAuf true true nein = nein ∧
    lebtWiederAuf false true ja = offen := by decide

private def k (alter : Nat) (lernt : Wertung) : Kind :=
  { alter := alter, ausbildung := lernt, hochschule := false, beihilfeOderZielstrebig := nein, erwerbsunfaehig := nein }

theorem gsvg_kind_beispiele :
    istKind ja (k 17 nein) nein = ja ∧ istKind ja (k 18 nein) nein = nein ∧ istKind ja (k 26 ja) nein = ja ∧
    istKind ja (k 27 ja) nein = nein ∧ istKind nein (k 17 nein) nein = nein ∧ istKind ja (k 20 nein) ja = ja := by decide

/-- Mehr ASVG-Monate schlagen die letzte GSVG-Tätigkeit; bei Gleichstand entscheidet sie. -/
theorem mehrzahl_vor_letzter :
    zugehoerigkeit ⟨100, 60, 0⟩ (some .gsvg) = some .asvg ∧ zugehoerigkeit ⟨60, 100, 0⟩ (some .asvg) = some .gsvg ∧
    zugehoerigkeit ⟨90, 90, 0⟩ (some .gsvg) = some .gsvg ∧ zugehoerigkeit ⟨90, 90, 0⟩ (some .asvg) = some .asvg ∧
    zugehoerigkeit ⟨90, 90, 0⟩ (some .bsvg) = none ∧ zugehoerigkeit ⟨90, 90, 0⟩ none = none ∧
    zugehoerigkeit ⟨0, 0, 12⟩ none = some .bsvg ∧ zugehoerigkeit ⟨0, 1, 0⟩ none = some .gsvg ∧ zugehoerigkeit ⟨0, 0, 0⟩ (some .gsvg) = some .gsvg ∧
    zugehoerigkeit ⟨0, 0, 0⟩ none = none := by decide

theorem gsvg_sonderfaelle :
    nachUebertritt .bsvg .gsvg .gsvg true true = some .gsvg ∧ nachUebertritt .bsvg .asvg .asvg true true = some .asvg ∧
    nachUebertritt .gsvg .asvg .asvg true true = some .asvg ∧ nachUebertritt .asvg .gsvg .gsvg true true = none ∧
    nachUebertritt .gsvg .bsvg .bsvg true true = none ∧ nachUebertritt .gsvg .asvg .asvg false true = none ∧
    nachUebertritt .gsvg .asvg .asvg true false = none ∧
    zustaendig (some .bsvg) false none ⟨100, 0, 0⟩ none = some .bsvg ∧
    zustaendig none true none ⟨0, 100, 0⟩ none = some .asvg ∧ zustaendig none true (some .asvg) ⟨0, 100, 0⟩ none = some .asvg ∧
    zustaendig none true (some .gsvg) ⟨0, 100, 0⟩ none = none ∧
    zustaendig none false (some .gsvg) ⟨100, 0, 0⟩ none = some .gsvg ∧
    zustaendig none false none ⟨0, 100, 0⟩ none = some .gsvg ∧
    rehaZugehoerigkeit [.bsvg, .gsvg] true none = some .gsvg ∧ rehaZugehoerigkeit [.gsvg, .asvg] true (some .bsvg) = some .asvg ∧
    rehaZugehoerigkeit [.gsvg] false (some .bsvg) = some .bsvg ∧ rehaZugehoerigkeit [.bsvg] false none = some .bsvg ∧
    rehaZugehoerigkeit [] true none = none := by decide

theorem gsvg_rangfolge :
    rang129 .pflichtErwerb .asvg < rang129 .pflichtErwerb .gsvg ∧ rang129 .pflichtErwerb .gsvg < rang129 .pflichtErwerb .bsvg ∧
    rang129 .pflichtErwerb .bsvg < rang129 .ersatzWirksam .asvg ∧ rang129 .ersatzWirksam .bsvg < rang129 .freiwillig .asvg ∧
    rang129 .freiwillig .bsvg < rang129 .erziehung .asvg ∧ rang129 .erziehung .bsvg < rang129 .ersatzUnwirksam .asvg ∧
    rang129 .ersatzUnwirksam .gsvg = 13 := by decide

theorem gsvg_zugehoerigkeit_nach_reha :
    zustaendigBeiWeiterem false (some .asvg) false none ⟨10, 100, 0⟩ none = some .asvg ∧
    zustaendigBeiWeiterem true (some .asvg) false none ⟨10, 100, 0⟩ none = some .gsvg := by decide

theorem monate_zusammen :
    monateBeimGsvgTraeger .gsvg ⟨100, 80, 6⟩ = some 186 ∧ monateBeimGsvgTraeger .asvg ⟨100, 80, 6⟩ = none ∧
    monateBeimGsvgTraeger .bsvg ⟨100, 80, 6⟩ = none := by decide

end AustrianLawLean.GSVG.PvWanderversicherung
