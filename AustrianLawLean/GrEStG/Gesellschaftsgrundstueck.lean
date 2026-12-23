import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GrEStG.Uebergang

/-!
# Grunderwerbsteuer bei Gesellschaften: Grundstücke, Umgründungen, Genossenschaften (GrEStG § 1 Abs 3 Z 2 Schlussteil, Z 3, 5, 8 und 9)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 1 (`NOR40269926`, ab
1. Juli 2025), § 18 (`NOR40273550`). Ältere Fassung des § 1: 15. August 2018 bis 30. Juni 2025 (`NOR40205216`). Diese Stellen ergänzen
`GrEStG/Anteile`.

Zitate:
* **§ 1 Abs 3 Z 2 Schlussteil Satz 2 und 3 GrEStG:** „Erfüllt derselbe Vorgang die Voraussetzungen für einen unmittelbaren und mittelbaren
  Erwerbsvorgang, geht der unmittelbare Erwerbsvorgangs vor. Erfüllt derselbe Vorgang die Voraussetzungen für mehrere mittelbare Erwerbsvorgänge,
  geht jener mittelbare Erwerbsvorgang vor, der der grundstücksbesitzenden Personen- oder Kapitalgesellschaft am nächsten liegt.“
* **§ 1 Abs 3 Z 3 Satz 2 GrEStG:** „Unter Wertpapierbörse versteht man einen geregelten Markt gemäß § 1 Z 2 und 10 Börsegesetz 2018 (BörseG 2018),
  BGBl. I Nr. 107/2017, in der jeweils geltenden Fassung, sowie einen vergleichbaren ausländischen Handelsplatz.“
* **§ 1 Abs 3 Z 5 GrEStG:** „Bei einem Vorgang aufgrund einer Umgründung im Sinne des Umgründungssteuergesetzes liegen weder eine mittelbare
  Vereinigung noch ein mittelbarer Erwerb von Anteilen im Sinne der Z 2 vor, wenn die an der Umgründung Beteiligten derselben Erwerbergruppe gemäß
  Z 4 angehören.“
* **§ 1 Abs 3 Z 8 GrEStG:** „Jedes Grundstück ist gesondert zu beurteilen. Ein inländisches Grundstück gehört zum Vermögen einer Personen- oder
  Kapitalgesellschaft, wenn sie das Grundstück durch einen Rechtsvorgang gemäß Abs. 1 oder 2 erworben oder das Grundstück selbst hergestellt hat.“
* **§ 1 Abs 3 Z 9 GrEStG:** „Die vorstehenden Ziffern sind auf Genossenschaften sinngemäß anzuwenden.“
* **§ 1 Abs 3 letzter Satz GrEStG, Fassung 15. August 2018 bis 30. Juni 2025:** „Ein inländisches Grundstück gehört zum Vermögen einer
  Gesellschaft, wenn sie das Grundstück durch einen Rechtsvorgang gemäß Abs. 1 oder Abs. 2 erworben hat.“
* **§ 18 Abs 2w GrEStG** (vorletzter Satz): „Werden Anteile am Gesellschaftsvermögen oder an der Gesellschaft, die bereits am 31. Dezember 2015
  treuhändig gehalten wurden, nach diesem Tag an den Treugeber übertragen, ist § 1 Abs. 3 Z 7 nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: alle 324 VwGH-Rechtssätze zu „GrEStG 1987 §1“ geholt; zu Z 5, 8 und 9 der geltenden Fassung keine Entscheidung
gesehen (die Fassung gilt seit 1. Juli 2025). Die Rechtssätze zu Genossenschaften im Bestand betreffen die Bemessungsgrundlage bei Einbringungen
(VwGH 90/16/0234), nicht die Anwendung der Z 9.

## Materialien

ErläutRV 190 BlgNR 26. GP, Zu Art 6 Z 1 (zur Fassung ab 15. August 2018): Es soll klargestellt werden, dass Grundstücke nur dann zum Vermögen einer
(Personen-)Gesellschaft gehören sollen, wenn sie durch einen Rechtsvorgang gemäß Abs 1 oder 2 erworben wurden.

## Befunde

* **Jedes Grundstück für sich (`grundstuecke_gesondert`):** Die Auswahl richtet sich nach dem einzelnen Grundstück, nicht nach dem Ganzen.
* **Umgründung innerhalb der Gruppe (`umgruendung_nur_mittelbar`):** Ausgenommen sind nur die mittelbare Vereinigung und der mittelbare Erwerb.
* **Nächste Ebene gewinnt (`naechste_ebene_gewinnt`).**
* **Selbst hergestellt zählt erst seit Juli 2025 (`vermoegen_je_fassung`):** Von August 2018 bis Juni 2025 genügt nur der Erwerb nach Abs 1 oder 2
  (Wortlaut und Materialien); davor gibt das Modell kein Ergebnis.

**Annahmen:** Die Zugehörigkeit zur Erwerbergruppe, das Vorliegen einer Umgründung und die Vergleichbarkeit eines ausländischen Handelsplatzes sind
Wertungen. Z 8 Satz 2 sagt, wann ein Grundstück zum Vermögen gehört, nicht, dass es sonst nie dazu gehört; andere Erwerbsarten sind hier offen.
Für die Fassung 2018 bis Juni 2025 folgt das Modell den Materialien (‚nur dann‘). Die Änderung 2018 knüpft an die Entstehung der Steuerschuld an
(Lesart, keine Anwendungsregel im Text; Gegenlesart: Verwirklichung).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Die sinngemäße Anwendung auf Genossenschaften im Einzelnen (Z 9): Welche Regeln wie passen, ist eine Wertung.
* Zur Grundstückszugehörigkeit vor dem 15. August 2018, zur Börse und zum Vorrang vor dem 1. Juli 2025 gibt es kein Ergebnis (die Regeln standen
  so nicht im Text; die frühere Rechtsprechung ist nicht gerechnet).
* § 18 Abs 2p Satz 6 und 2w Satz 7, soweit sie außerhalb des Stichtags 31. Dezember 2015 wirken (etwa Weiterübertragungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 3 Z 2 Schlussteil, Z 3, 5, 8, 9 GrEStG (Grundstücke der Gesellschaft, Umgründung, Genossenschaft, Vorrang), § 18 Abs 2w | `grundstuecke_gesondert`, `umgruendung_nur_mittelbar`, `naechste_ebene_gewinnt`

namespace AustrianLawLean.GrEStG.Gesellschaftsgrundstueck

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-!
@nicht-modelliert 10004531/p1/abs3/z1: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/satz1: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/lita/satz1: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/lita/litaa: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/lita/litbb: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/litb/satz1: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/litb/litaa: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/litb/litbb: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z2/s1/satz1: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z3/satz1: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z4/satz1: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z4/satz2: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z6: siehe GrEStG/Anteile (dort gerechnet).
@nicht-modelliert 10004531/p1/abs3/z7: siehe GrEStG/Anteile (dort gerechnet).
-/

/-- § 1 Abs 3 Z 8 Satz 2: Das Grundstück gehört zum Vermögen der Gesellschaft, wenn sie es nach Abs 1 oder 2 erworben oder selbst hergestellt hat.
    Sonst ist das für die geltende Fassung nicht entschieden. Vom 15. August 2018 bis 30. Juni 2025 nur der Erwerb nach Abs 1 oder 2 (ErläutRV 190
    BlgNR 26. GP: ‚nur dann‘); davor `none` (kein Ergebnis).
    @key 10004531/p1/abs3/z8/satz2 -/
def gehoertZumVermoegen (erworbenNachAbs1oder2 selbstHergestellt : Bool) (steuerschuld : Datum) : Option Wertung :=
  if !Datum.lt steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) then
    some (if erworbenNachAbs1oder2 || selbstHergestellt then .ja else .offen)
  else if !Datum.lt steuerschuld (Uebergang.stichtag .jahressteuergesetz2018) then
    some (.ofBool erworbenNachAbs1oder2)
  else none

/-- Ein Grundstück der Gesellschaft, mit der Art seines Erwerbs. -/
structure Liegenschaft where
  /-- Durch einen Rechtsvorgang nach Abs 1 oder 2 erworben. -/
  erworbenNachAbs1oder2 : Bool
  /-- Von der Gesellschaft selbst hergestellt. -/
  selbstHergestellt : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 3 Z 8 Satz 1: Jedes Grundstück ist gesondert zu beurteilen; das Ergebnis ist je Grundstück.
    @key 10004531/p1/abs3/z8/satz1 -/
def jeGrundstueck (l : List Liegenschaft) (steuerschuld : Datum) : List (Option Wertung) :=
  l.map (fun g => gehoertZumVermoegen g.erworbenNachAbs1oder2 g.selbstHergestellt steuerschuld)

/-- Befund: Das Urteil über ein Grundstück hängt nicht davon ab, welche anderen die Gesellschaft hat. -/
theorem grundstuecke_gesondert (a b : List Liegenschaft) (d : Datum) :
    jeGrundstueck (a ++ b) d = jeGrundstueck a d ++ jeGrundstueck b d := by
  simp [jeGrundstueck]

/-- Befund (Grenztage 14./15. August 2018 und 30. Juni/1. Juli 2025): Selbst hergestellt genügt erst ab 1. Juli 2025; davor nur der Erwerb nach
    Abs 1 oder 2, und vor dem 15. August 2018 gibt es kein Ergebnis. -/
theorem vermoegen_je_fassung :
    gehoertZumVermoegen true false ⟨2018, 8, 14⟩ = none ∧ gehoertZumVermoegen true false ⟨2018, 8, 15⟩ = some .ja ∧
    gehoertZumVermoegen false true ⟨2018, 8, 15⟩ = some .nein ∧ gehoertZumVermoegen false true ⟨2025, 6, 30⟩ = some .nein ∧
    gehoertZumVermoegen false true ⟨2025, 7, 1⟩ = some .ja ∧ gehoertZumVermoegen false false ⟨2025, 7, 1⟩ = some .offen ∧
    gehoertZumVermoegen true false ⟨2025, 7, 1⟩ = some .ja := by
  decide

/-- § 1 Abs 3 Z 9: Gesellschaftsformen, für die der Abs 3 gilt. -/
inductive Rechtsform where
  | personengesellschaft
  | kapitalgesellschaft
  | genossenschaft
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 Abs 3 Satz 1 und Z 9: Personen- und Kapitalgesellschaften unmittelbar, Genossenschaften sinngemäß (seit 1. Juli 2025, davor nennt Abs 3 sie
    nicht: offen); für andere Rechtsformen ist das hier nicht entschieden.
    @key 10004531/p1/abs3/z9, 10004531/p1/abs3/satz1 -/
def abs3Anwendbar (r : Rechtsform) (steuerschuld : Datum) : Wertung :=
  match r with
  | .personengesellschaft => .ja
  | .kapitalgesellschaft => .ja
  | .genossenschaft => if Datum.lt steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) then .offen else .ja
  | .sonstige => .offen

/-- § 1 Abs 3 Z 5: Ist die Ausnahme für Umgründungen erfüllt, sodass eine mittelbare Vereinigung bzw. ein mittelbarer Erwerb nicht vorliegt? Sie gilt
    erst für die ab 1. Juli 2025 entstehende Steuerschuld.
    @key 10004531/p1/abs3/z5 -/
def umgruendungsAusnahme (mittelbar : Bool) (umgruendung alleInDerselbenGruppe : Wertung) (steuerschuld : Datum) : Wertung :=
  if !mittelbar then .nein
  else if Datum.lt steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) then .nein
  else Wertung.und umgruendung alleInDerselbenGruppe

/-- Befund: Nur der mittelbare Erwerb kann ausgenommen sein, der unmittelbare nie. -/
theorem umgruendung_nur_mittelbar (u g : Wertung) (d : Datum) : umgruendungsAusnahme false u g d = .nein := rfl

/-- § 1 Abs 3 Z 3 Satz 2: Ist der Handelsplatz eine Wertpapierbörse? Ein geregelter Markt nach dem BörseG 2018 ist es, ein ausländischer, wenn er
    vergleichbar ist. Die Begriffsbestimmung gilt erst für die ab 1. Juli 2025 entstehende Steuerschuld; davor `none`.
    @key 10004531/p1/abs3/z3/satz2 -/
def wertpapierboerse (geregelterMarktBoerseG : Bool) (vergleichbarerAuslandsplatz : Wertung) (steuerschuld : Datum) : Option Wertung :=
  if Datum.lt steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) then none
  else some (Wertung.oder (.ofBool geregelterMarktBoerseG) vergleichbarerAuslandsplatz)

/-- Welcher Erwerbsvorgang vorgeht. -/
inductive Vorrang where
  | unmittelbar
  /-- Der mittelbare Vorgang auf der Ebene mit diesem Abstand zur grundstücksbesitzenden Gesellschaft (1 ist die nächste). -/
  | mittelbar (abstand : Nat)
  deriving DecidableEq, Repr

/-- § 1 Abs 3 Z 2 Schlussteil Satz 2 und 3 (ab 1. Juli 2025): Der unmittelbare Vorgang geht vor, sonst der mittelbare mit dem kleinsten Abstand. Das
    äußere `none`: vor diesem Tag gibt es die Regel nicht (kein Ergebnis); das innere `none`: kein Vorgang.
    @key 10004531/p1/abs3/z2/s1/satz2, 10004531/p1/abs3/z2/s1/satz3 -/
def vorrangig (unmittelbar : Bool) (abstaende : List Nat) (steuerschuld : Datum) : Option (Option Vorrang) :=
  if Datum.lt steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) then none
  else some (if unmittelbar then some .unmittelbar else abstaende.min?.map .mittelbar)

/-- Befund: Unter mehreren mittelbaren gewinnt der nächste, unmittelbar geht immer vor; vor dem 1. Juli 2025 kein Ergebnis. -/
theorem naechste_ebene_gewinnt :
    vorrangig false [3, 1, 2] ⟨2025, 7, 1⟩ = some (some (.mittelbar 1)) ∧ vorrangig true [1] ⟨2025, 7, 1⟩ = some (some .unmittelbar) ∧
    vorrangig false [] ⟨2025, 7, 1⟩ = some none ∧ vorrangig true [1] ⟨2025, 6, 30⟩ = none ∧
    (∀ (a : List Nat) (n m : Nat), vorrangig false a ⟨2025, 7, 1⟩ = some (some (.mittelbar n)) → m ∈ a → n ≤ m) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro a n m h hm
  have h' : a.min?.map Vorrang.mittelbar = some (.mittelbar n) := by
    have e : vorrangig false a ⟨2025, 7, 1⟩ = some (a.min?.map .mittelbar) := rfl
    rw [e] at h
    exact Option.some.inj h
  simp only [Option.map_eq_some_iff] at h'
  obtain ⟨k, hk, he⟩ := h'
  injection he with he
  subst he
  exact (List.min?_eq_some_iff.1 hk).2 m hm

/-- § 18 Abs 2p Satz 6 und 2w vorletzter Satz: Werden Anteile, die am 31. Dezember 2015 treuhändig gehalten wurden, danach an den Treugeber übertragen,
    ist die Zurechnungsregel (Z 7 bzw. der vorletzte Satz des alten Abs 2a und 3) nicht anzuwenden.
    @key 10004531/p18/abs2p/satz6, 10004531/p18/abs2w/satz7 -/
def treuhandZurechnungAnzuwenden (treuhaendigAm31Dez2015 : Bool) (uebertragungAnTreugeber : Datum) : Bool :=
  !(treuhaendigAm31Dez2015 && Datum.lt ⟨2015, 12, 31⟩ uebertragungAnTreugeber)

/-- Nicht-Leerheit: beide Grenztage und die Gesellschaftsformen, die Börse, die Umgründung am 30. Juni und 1. Juli 2025, die Grundstücksfrage. -/
theorem grestg_gesellschaftsgrundstueck_beispiele :
    treuhandZurechnungAnzuwenden true ⟨2015, 12, 31⟩ = true ∧ treuhandZurechnungAnzuwenden true ⟨2016, 1, 1⟩ = false ∧
    treuhandZurechnungAnzuwenden false ⟨2016, 1, 1⟩ = true ∧
    jeGrundstueck [⟨true, false⟩, ⟨false, false⟩] ⟨2025, 7, 1⟩ = [some .ja, some .offen] ∧
    abs3Anwendbar .genossenschaft ⟨2025, 7, 1⟩ = .ja ∧ abs3Anwendbar .genossenschaft ⟨2025, 6, 30⟩ = .offen ∧
    abs3Anwendbar .personengesellschaft ⟨2025, 6, 30⟩ = .ja ∧
    abs3Anwendbar .kapitalgesellschaft ⟨2025, 6, 30⟩ = .ja ∧ abs3Anwendbar .sonstige ⟨2025, 7, 1⟩ = .offen ∧
    wertpapierboerse true .nein ⟨2025, 7, 1⟩ = some .ja ∧ wertpapierboerse false .nein ⟨2025, 7, 1⟩ = some .nein ∧
    wertpapierboerse false .offen ⟨2025, 7, 1⟩ = some .offen ∧ wertpapierboerse true .ja ⟨2025, 6, 30⟩ = none ∧
    umgruendungsAusnahme true .ja .ja ⟨2025, 6, 30⟩ = .nein ∧ umgruendungsAusnahme true .ja .ja ⟨2025, 7, 1⟩ = .ja ∧
    umgruendungsAusnahme true .ja .offen ⟨2025, 7, 1⟩ = .offen ∧ umgruendungsAusnahme true .nein .ja ⟨2025, 7, 1⟩ = .nein := by
  decide

end AustrianLawLean.GrEStG.Gesellschaftsgrundstueck
