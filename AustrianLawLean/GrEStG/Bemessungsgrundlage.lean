import AustrianLawLean.GrEStG.Anteile
import AustrianLawLean.GrEStG.Uebergang
import AustrianLawLean.UmgrStG.Grunderwerbsteuer

/-!
# Grunderwerbsteuer: die Bemessungsgrundlage (GrEStG § 4)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 4 (`NOR40273537`, ab
24. Dezember 2025). Davor: `NOR40269928` (1. Juli bis 23. Dezember 2025) und `NOR40178351` (1. Jänner 2016 bis 30. Juni 2025). Gerechnet ab
2016 (Verwirklichung oder Tod, § 18 Abs 2p Satz 1); davor kein Ergebnis (bis dahin galt das System des dreifachen Einheitswerts).

Zitate:
* **§ 4 Abs 1 GrEStG:** „Die Steuer ist zu berechnen vom Wert der Gegenleistung (§ 5), mindestens vom Wert des Grundstückes (§ 6).“
* **§ 4 Abs 2 GrEStG:** „Abweichend von Abs. 1 ist bei den nachstehend angeführten Erwerbsvorgängen betreffend land- und
  forstwirtschaftliche Grundstücke die Steuer vom Wert des Grundstückes (§ 6) zu berechnen: 1. bei Übertragung eines Grundstückes an den in
  § 26a Abs. 1 Z 1 des Gerichtsgebührengesetzes angeführten Personenkreis; […] 3. bei Vorgängen gemäß § 1 Abs. 3; 4. bei Erwerb eines
  Grundstückes auf Grund einer Umgründung im Sinne des Umgründungssteuergesetzes.“
* **§ 4 Abs 4 Satz 1 GrEStG:** „Abweichend von Abs. 2 und 3 ist bei Erwerbsvorgängen auf Grund einer Umgründung im Sinne des
  Umgründungssteuergesetzes und bei Vorgängen gemäß § 1 Abs. 3 jeweils im Zusammenhang mit einer Immobiliengesellschaft die Steuer für alle
  vom Erwerbsvorgang umfassten Grundstücke vom gemeinen Wert (§ 10 BewG 1955 in der jeweils geltenden Fassung) des Grundstückes zu berechnen.“
* **§ 4 Abs 5 GrEStG:** „Bei einem Tauschvertrag, der für jeden Vertragsteil den Anspruch auf Übereignung eines Grundstückes begründet, ist
  die Steuer sowohl vom Wert der Leistung des einen als auch vom Wert der Leistung des anderen Vertragsteils zu berechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §4“ (234 Treffer, die neuesten 50 gelesen), VfGH (5 Treffer, alle gelesen).
* **VwGH Ro 2022/16/0023** (ECLI:AT:VWGH:2024:RO2022160023.J01): Bei Vorgängen nach § 1 Abs 3 ist »immer« vom Grundstückswert zu rechnen
  (Fassung bis 30. Juni 2025).
* **VwGH Ra 2023/16/0081** (ECLI:AT:VWGH:2025:RA2023160081.L01) und Ra 2023/16/0007: zur Gegenleistung siehe `GrEStG/Gegenleistung`.

## Spannungen

**Wortlautfragen:**
* Abs 4 wich bis 23. Dezember 2025 nur „von Abs. 3“ ab: Bei land- und forstwirtschaftlichen Grundstücken einer Immobiliengesellschaft galt
  vom 1. Juli bis 23. Dezember 2025 der Einheitswert, seit 24. Dezember 2025 der gemeine Wert (`grest_luf_immobiliengesellschaft`).
* Ein Tausch ist für jeden Erwerber für sich zu rechnen: die Gegenleistung ist, was er hingibt (§ 5 Abs 1 Z 2), mindestens der Wert dessen,
  was er erhält (§ 4 Abs 1).

## Befunde

* **Unentgeltlich immer vom Grundstückswert (`grest_unentgeltlich_vom_wert`):** Bei Erbanfall, Vermächtnis, Pflichtteil und Übertragung im
  begünstigten Personenkreis (§ 7 Abs 1 Z 1 lit b und c) ist die Gegenleistung für die Bemessung ohne Bedeutung.
* **Land- und Forstwirtschaft: Einheitswert statt Gegenleistung (`grest_luf_familie_einheitswert`):** Beim Erwerb im begünstigten
  Personenkreis zählt der Einheitswert, auch wenn mehr bezahlt wird.

**Annahmen:** (1) `wert` ist der Wert des Grundstückes nach § 6 (`GrEStG/Grundstueckswert`): Einheitswert bei Land- und Forstwirtschaft,
sonst Grundstückswert. (2) Die Freigrenze und die Befreiungen sind nicht hier. (3) Die Fassung richtet sich nach Verwirklichung oder Tod
(2016) und, für Abs 4, nach der Steuerschuld: ab 1. Juli 2025 (§ 18 Abs 2w), bei Land- und Forstwirtschaft ab 24. Dezember 2025 (§ 18 Abs 2x
Satz 1, Tag nach der Kundmachung; materielle Regel, angeknüpft an die Entstehung: Folgerung).

## Nicht modelliert

* § 4 vor 2016 (dreifacher Einheitswert), das Wahlrecht nach § 18 Abs 2p Satz 3 für vor 2016 verwirklichte Vorgänge (über `gewaehlt2016`
  angegeben), Abs 2 Z 3 und 4 in Verbindung mit dem alten § 1 Abs 2a nur, soweit `gesellschafterwechselAlt` angegeben wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 GrEStG (Bemessungsgrundlage: Gegenleistung, Grundstücks- oder Einheitswert, gemeiner Wert, Tausch) | `grest_unentgeltlich_vom_wert`, `grest_luf_familie_einheitswert`, `grest_luf_immobiliengesellschaft`, `grest_tausch_je_erwerber`

namespace AustrianLawLean.GrEStG.Bemessungsgrundlage

open AustrianLawLean.Grundlagen
open AustrianLawLean.GrEStG

/-- § 7 Abs 1 Z 1 lit b: wodurch erworben wird. -/
inductive ErwerbsGrund where
  /-- Unter Lebenden durch ein Rechtsgeschäft oder einen Eigentumserwerb, ausgenommen die folgenden. -/
  | unterLebenden
  | erbanfall
  | vermaechtnis
  /-- Erfüllung eines Pflichtteilsanspruches; `vorBeendigung`: die Leistung an Erfüllungs Statt ist vor Beendigung des
      Verlassenschaftsverfahrens vereinbart. -/
  | pflichtteil (vorBeendigung : Bool)
  /-- Gemäß § 14 Abs 1 Z 1 WEG (Eigentümerpartnerschaft). -/
  | weg14
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Z 1 lit b: der Erwerb gilt wegen seines Grundes als unentgeltlich. -/
def unentgeltlichKraftGrundes : ErwerbsGrund → Bool
  | .unterLebenden => false
  | .erbanfall => true
  | .vermaechtnis => true
  | .pflichtteil vorBeendigung => vorBeendigung
  | .weg14 => true

/-- Die Art des Vorganges, soweit § 4 und § 7 danach unterscheiden. -/
inductive Vorgang where
  /-- Erwerb durch Rechtsgeschäft oder Eigentumserwerb. -/
  | erwerb (grund : ErwerbsGrund)
  /-- Umgründung im Sinn des Umgründungssteuergesetzes. -/
  | umgruendung
  /-- Vorgang nach § 1 Abs 3. -/
  | anteile
  /-- Gesellschafterwechsel bei Personengesellschaften nach § 1 Abs 2a alter Fassung (bis 30. Juni 2025). -/
  | gesellschafterwechselAlt
  deriving DecidableEq, Repr

/-- Der Sachverhalt für die Bemessung. Beträge in Cent. -/
structure Sachverhalt where
  vorgang : Vorgang
  /-- Land- und forstwirtschaftliches Grundstück. -/
  luf : Bool
  /-- Der Veräußerer und der Erwerber gehören zum Personenkreis des § 26a Abs 1 Z 1 GGG (nur beim Erwerb). -/
  angehoerig : Bool
  /-- Gegenleistung nach § 5; `none`: es gibt eine, aber ihre Höhe ist nicht zu ermitteln. -/
  gegenleistung : Option Nat
  /-- Wert des Grundstückes nach § 6: Einheitswert bei Land- und Forstwirtschaft, sonst Grundstückswert. -/
  wert : Nat
  /-- Gemeiner Wert (§ 10 BewG). -/
  gemeinerWert : Nat
  immobiliengesellschaft : Bool
  /-- § 4 Abs 4 Satz 2: alle unmittelbar Beteiligten vor und nach dem Vorgang gehören zum Personenkreis. -/
  alleGesellschafterAngehoerig : Bool
  verwirklicht : Option Datum
  steuerschuld : Datum
  todDesErblassers : Option Datum
  /-- § 18 Abs 2p Satz 3: Besteuerung nach der Fassung 2016 gewählt. -/
  gewaehlt2016 : Bool
  deriving DecidableEq, Repr

/-- Gilt die Fassung ab 2016? Verwirklichung oder Tod ab 1. Jänner 2016 (§ 18 Abs 2p Satz 1) oder Wahl nach Satz 3 (`Uebergang.wahlrecht2016`).
    `none`: weder Verwirklichung noch Tod angegeben. -/
def fassung2016 (s : Sachverhalt) : Option Bool :=
  if s.gewaehlt2016 && Uebergang.wahlrecht2016 s.steuerschuld s.verwirklicht s.todDesErblassers then some true
  else Uebergang.neu .reform2016 ⟨s.verwirklicht, some s.steuerschuld, none, s.todDesErblassers, none⟩

/-- Wonach die Steuer berechnet wird. -/
inductive Basis where
  /-- Gegenleistung, mindestens Wert (Abs 1). -/
  | gegenleistung
  /-- Wert nach § 6 (Abs 2 oder 3). -/
  | wert
  /-- Gemeiner Wert (Abs 4). -/
  | gemeinerWert
  deriving DecidableEq, Repr

/-- § 4 Abs 4: ab wann er gilt (1. Juli 2025; bei Land- und Forstwirtschaft 24. Dezember 2025), nur bei Umgründung oder § 1 Abs 3 im
    Zusammenhang mit einer Immobiliengesellschaft, nicht bei durchwegs angehörigen Gesellschaftern.
    @key 10004531/p4/abs4/satz1, 10004531/p4/abs4/satz2 -/
def gemeinerWertMassgeblich (s : Sachverhalt) : Bool :=
  (s.vorgang == .umgruendung || s.vorgang == .anteile) && s.immobiliengesellschaft && !s.alleGesellschafterAngehoerig &&
    !Datum.lt s.steuerschuld (if s.luf then ⟨2025, 12, 24⟩ else Uebergang.stichtag .budgetbegleitgesetz2025)

/-- § 4 Abs 2 Z 1 und 2: Erwerb im Personenkreis durch Übertragung unter Lebenden, Erbanfall, Vermächtnis oder Pflichtteilserfüllung vor
    Beendigung des Verlassenschaftsverfahrens (nicht nach § 14 Abs 1 Z 1 WEG, den Z 2 nicht nennt). -/
def familieLuf (s : Sachverhalt) : Bool :=
  s.angehoerig && match s.vorgang with
    | .erwerb .unterLebenden | .erwerb .erbanfall | .erwerb .vermaechtnis | .erwerb (.pflichtteil true) => true
    | _ => false

/-- § 4: wovon die Steuer berechnet wird; `none`: Recht vor 2016 oder kein Tag, oder § 1 Abs 2a nach dem 30. Juni 2025.
    @key 10004531/p4/abs1, 10004531/p4/abs2/satz1, 10004531/p4/abs2/z1, 10004531/p4/abs2/z2, 10004531/p4/abs2/z3, 10004531/p4/abs2/z4, 10004531/p4/abs3/satz1, 10004531/p4/abs3/z1, 10004531/p4/abs3/z2 -/
def basis (s : Sachverhalt) : Option Basis :=
  if fassung2016 s ≠ some true then none
  else match s.vorgang with
    | .erwerb grund =>
      if s.luf then some (if familieLuf s then .wert else .gegenleistung)
      else if unentgeltlichKraftGrundes grund || (grund == .unterLebenden && s.angehoerig) then some .wert
      else some .gegenleistung
    | .umgruendung | .anteile => some (if gemeinerWertMassgeblich s then .gemeinerWert else .wert)
    | .gesellschafterwechselAlt =>
      if Datum.lt s.steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) then some .wert else none

/-- § 4 Abs 1: die Bemessungsgrundlage in Cent. Ist die Gegenleistung nicht zu ermitteln, gilt der Wert: die angenommene Gegenleistung von
    50 Prozent (§ 7 Abs 1 Z 1 lit d) liegt unter der Mindestbemessung. -/
def bemessung (s : Sachverhalt) : Option Nat :=
  (basis s).map fun
    | .gegenleistung => max (s.gegenleistung.getD 0) s.wert
    | .wert => s.wert
    | .gemeinerWert => s.gemeinerWert

/-- § 4 Abs 5: Beim Tausch zweier Grundstücke wird für jeden Erwerber gerechnet: was er hingibt (samt Zuzahlung, § 5 Abs 1 Z 2), mindestens
    der Grundstückswert dessen, was er erhält.
    @key 10004531/p4/abs5 -/
def tausch (hingegebenA zuzahlungA wertFuerA hingegebenB zuzahlungB wertFuerB : Nat) : Nat × Nat :=
  (max (hingegebenA + zuzahlungA) wertFuerA, max (hingegebenB + zuzahlungB) wertFuerB)

/-! ## Sätze -/

/-- Befund (Abs 3 Z 1): Beim Erbanfall und beim Erwerb im begünstigten Personenkreis (nicht land- und forstwirtschaftlich) hängt die
    Bemessung nicht an der Gegenleistung. -/
theorem grest_unentgeltlich_vom_wert (s : Sachverhalt) (g : Option Nat) (h : s.luf = false)
    (hv : s.vorgang = .erwerb .erbanfall ∨ (s.vorgang = .erwerb .unterLebenden ∧ s.angehoerig = true)) :
    bemessung { s with gegenleistung := g } = bemessung s := by
  have hb : basis { s with gegenleistung := g } = basis s := rfl
  have hw : basis s = none ∨ basis s = some .wert := by
    unfold basis
    split
    · exact Or.inl rfl
    · rcases hv with hv | ⟨hv, ha⟩ <;> simp [unentgeltlichKraftGrundes, *]
  unfold bemessung
  rw [hb]
  rcases hw with hw | hw <;> rw [hw] <;> rfl

/-- Befund: die alte Grunddefinition `Anteile.bemessung` und die datierte Bemessung stimmen für Vorgänge nach § 1 Abs 3 ab dem
    1. Juli 2025 (ohne Land- und Forstwirtschaft) überein. -/
theorem grest_bemessung_wie_anteile (s : Sachverhalt) (g : Anteile.Gesellschaft) (hv : s.vorgang = .anteile) (hl : s.luf = false)
    (hi : s.immobiliengesellschaft = Anteile.immobiliengesellschaft g) (hf : fassung2016 s = some true)
    (hd : Datum.lt s.steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) = false) :
    bemessung s = some (Anteile.bemessung ⟨s.wert, s.gemeinerWert, g, s.alleGesellschafterAngehoerig⟩) := by
  have hb : Uebergang.stichtag .budgetbegleitgesetz2025 = ⟨2025, 7, 1⟩ := rfl
  rw [hb] at hd
  cases hi' : Anteile.immobiliengesellschaft g <;> cases ha : s.alleGesellschafterAngehoerig <;>
    simp [bemessung, basis, hf, hv, hl, hd, hb, gemeinerWertMassgeblich, Anteile.bemessung, Anteile.vomGemeinenWert, hi, hi', ha]

/-- Befund: dasselbe für die Umgründung gegenüber `UmgrStG.Grunderwerbsteuer.bemessung`. -/
theorem grest_bemessung_wie_umgruendung (s : Sachverhalt) (hv : s.vorgang = .umgruendung) (hl : s.luf = false) (hf : fassung2016 s = some true)
    (hd : Datum.lt s.steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) = false) :
    bemessung s = some (UmgrStG.Grunderwerbsteuer.bemessung
      ⟨s.wert, s.gemeinerWert, s.immobiliengesellschaft, s.alleGesellschafterAngehoerig⟩) := by
  have hb : Uebergang.stichtag .budgetbegleitgesetz2025 = ⟨2025, 7, 1⟩ := rfl
  rw [hb] at hd
  cases hi : s.immobiliengesellschaft <;> cases ha : s.alleGesellschafterAngehoerig <;>
    simp [bemessung, basis, hf, hv, hl, hd, hb, gemeinerWertMassgeblich, UmgrStG.Grunderwerbsteuer.bemessung,
      UmgrStG.Grunderwerbsteuer.grundlage, hi, ha]

private def beispiel : Sachverhalt :=
  { vorgang := .erwerb .unterLebenden, luf := false, angehoerig := false, gegenleistung := some 30000000, wert := 25000000,
    gemeinerWert := 100000000, immobiliengesellschaft := false, alleGesellschafterAngehoerig := false,
    verwirklicht := some ⟨2026, 3, 1⟩, steuerschuld := ⟨2026, 3, 1⟩, todDesErblassers := none, gewaehlt2016 := false }

/-- Befund (Abs 2 Z 1): Der Bauernhof an die Tochter wird vom Einheitswert bemessen, auch wenn sie mehr bezahlt; an einen Fremden von der
    Gegenleistung, mindestens vom Einheitswert. -/
theorem grest_luf_familie_einheitswert :
    bemessung { beispiel with luf := true, angehoerig := true, wert := 5000000 } = some 5000000 ∧
    bemessung { beispiel with luf := true, wert := 5000000 } = some 30000000 ∧
    bemessung { beispiel with luf := true, wert := 40000000 } = some 40000000 := by
  decide

/-- Befund (Abs 4 in den Fassungen 2025): land- und forstwirtschaftliche Grundstücke einer Immobiliengesellschaft: bis 23. Dezember 2025 der
    Einheitswert, ab 24. Dezember 2025 der gemeine Wert; andere Grundstücke schon ab 1. Juli 2025 der gemeine Wert. -/
theorem grest_luf_immobiliengesellschaft :
    let s := { beispiel with vorgang := .anteile, immobiliengesellschaft := true, wert := 1000000 }
    bemessung { s with luf := true, steuerschuld := ⟨2025, 12, 23⟩ } = some 1000000 ∧
    bemessung { s with luf := true, steuerschuld := ⟨2025, 12, 24⟩ } = some 100000000 ∧
    bemessung { s with steuerschuld := ⟨2025, 6, 30⟩ } = some 1000000 ∧
    bemessung { s with steuerschuld := ⟨2025, 7, 1⟩ } = some 100000000 := by
  decide

/-- Befund (Abs 5): Zwei Wohnungen werden getauscht (A gibt eine Wohnung mit gemeinem Wert 300 000 Euro und erhält eine mit Grundstückswert
    220 000 Euro; B gibt 260 000 Euro Wert plus 40 000 Euro Aufzahlung und erhält 280 000 Euro Grundstückswert). Jeder Erwerb wird für sich
    bemessen. -/
theorem grest_tausch_je_erwerber :
    tausch 30000000 0 22000000 26000000 4000000 28000000 = (30000000, 30000000) ∧
    tausch 10000000 0 22000000 26000000 4000000 28000000 = (22000000, 30000000) := by
  decide

/-- Grenzen: vor 2016 und für § 1 Abs 2a nach dem 30. Juni 2025 kein Ergebnis; vor 2016 verwirklicht nur mit der Wahl nach § 18 Abs 2p Satz 3; nicht zu
    ermittelnde Gegenleistung: der Wert; Umgründung immer vom Wert. -/
theorem grest_bemessung_grenzen :
    bemessung { beispiel with verwirklicht := some ⟨2015, 12, 31⟩, steuerschuld := ⟨2015, 12, 31⟩ } = none ∧
    bemessung { beispiel with verwirklicht := some ⟨2015, 12, 31⟩, steuerschuld := ⟨2016, 1, 1⟩ } = none ∧
    bemessung { beispiel with verwirklicht := some ⟨2015, 12, 31⟩, steuerschuld := ⟨2016, 1, 1⟩, gewaehlt2016 := true } = some 30000000 ∧
    bemessung { beispiel with gegenleistung := none } = some 25000000 ∧
    bemessung { beispiel with vorgang := .umgruendung } = some 25000000 ∧
    bemessung { beispiel with vorgang := .gesellschafterwechselAlt, steuerschuld := ⟨2025, 6, 30⟩ } = some 25000000 ∧
    bemessung { beispiel with vorgang := .gesellschafterwechselAlt, steuerschuld := ⟨2025, 7, 1⟩ } = none ∧
    bemessung { beispiel with vorgang := .erwerb .vermaechtnis } = some 25000000 ∧
    bemessung { beispiel with vorgang := .erwerb (.pflichtteil false) } = some 30000000 ∧
    bemessung { beispiel with vorgang := .erwerb .weg14 } = some 25000000 := by
  decide

/-- Befund: § 4 Abs 2 Z 2 nennt den Erwerb nach § 14 Abs 1 Z 1 WEG nicht: auch unter Angehörigen zählt dort die Gegenleistung, mindestens der
    Einheitswert. Beim Tausch mit Aufzahlung zählt die Aufzahlung zur Gegenleistung dessen, der sie leistet. -/
theorem grest_weg_und_aufzahlung :
    bemessung { beispiel with luf := true, angehoerig := true, wert := 5000000, vorgang := .erwerb .weg14 } = some 30000000 ∧
    tausch 26000000 4000000 22000000 30000000 0 22000000 = (30000000, 30000000) := by
  decide

end AustrianLawLean.GrEStG.Bemessungsgrundlage
