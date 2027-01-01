import AustrianLawLean.ArbVG.Organzustaendigkeit113

/-!
# Landarbeitsgesetz 2021: Organzuständigkeit und Übertragung (§§ 360 und 361 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 360 (`NOR40232979`), § 361 (`NOR40232980`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 360 Abs 2 Schlusssatz:** „Befugnisse in Angelegenheiten, die ausschließlich die Interessen einer im Betriebsausschuss nicht vertretenen Arbeitnehmergruppe betreffen, können vom Betriebsausschuss nicht ausgeübt werden.“
* **§ 361 Abs 2:** „Beschlüsse im Sinne des Abs. 1 sind der Betriebsinhaberin bzw. dem Betriebsinhaber umgehend mitzuteilen und erlangen erst mit der Verständigung Rechtswirksamkeit.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 360 und 361. VwGH und VfGH nicht abgefragt.

## Annahmen

* Zum Widerruf einer Übertragung schweigt § 361, anders als § 114 Abs 1 Satz 2 ArbVG; die Frage ist nicht entschieden und hier nicht gerechnet.
* Ist ein Zentralbetriebsrat zu errichten und die Befugnis ihm zugewiesen, geht er dem Betriebsausschuss vor.

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 360 Abs 1 bis 3 mit § 113 Abs 1 bis 3; § 361 Abs 1 Satz 1 und Abs 2 mit § 114 Abs 1 Satz 1 und Abs 4.
Abweichend: keine Konzernvertretung (§ 113 Abs 5, § 114 Abs 2 und 3), keine Betriebsvereinbarung über die BV-Kasse beim Zentralbetriebsrat, kein Wirtschaftseinspruch, und § 361 kennt keinen Widerruf der Übertragung (§ 114 Abs 1 Satz 2).

## Nicht modelliert

* `@nicht-modelliert 20011524/p360/abs2/satz1: Einleitung der Aufzählung, gerechnet in `lag_baZustaendig``

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 360 und 361 LAG (Zuständigkeit von Betriebsrat, Betriebsausschuss, Zentralbetriebsrat, Übertragung) | `lag_zustaendigkeit_faelle`, `lag_uebertragung_wirksam`

namespace AustrianLawLean.LAG.Organzustaendigkeit

/-- Befugnisse nach § 360. -/
inductive Befugnis where
  | beratung337
  | wirtschaft357
  | betriebsaenderung358
  | aufsichtsrat359
  | betriebsvereinbarung
  | ueberwachung334
  | intervention335
  | information336
  | arbeitsschutz338
  | einrichtungen341_342
  | geplanteBetriebsstaette334Z3
  | entsendungEuropa
  | mitwirkungEuropa392_393
  | andere
  deriving DecidableEq, Repr

/-- Lage im Betrieb und Unternehmen, bezogen auf die einzelne Angelegenheit. -/
structure Lage where
  /-- Ein Betriebsausschuss ist errichtet; bei einem gemeinsamen Betriebsrat `false`. -/
  betriebsausschuss : Bool
  /-- Im Unternehmen ist ein Zentralbetriebsrat zu errichten. -/
  zbrZuErrichten : Bool
  /-- Die Angelegenheit berührt nicht nur die Interessen der Arbeitnehmerschaft eines Betriebes. -/
  mehrAlsEinBetrieb : Bool
  /-- Die Interessen aller im Betriebsausschuss vertretenen Gruppen sind betroffen. -/
  alleGruppen : Bool
  /-- Ausschließlich die Interessen einer dort nicht vertretenen Gruppe sind betroffen. -/
  nurFremdeGruppe : Bool
  /-- Der Geltungsbereich der Betriebsvereinbarung erfasst alle dort vertretenen Gruppen. -/
  betriebsvereinbarungAlleGruppen : Bool
  /-- Für die geplante oder in Bau befindliche Betriebsstätte ist noch kein Betriebsrat zuständig. -/
  betriebsstaetteOhneBetriebsrat : Bool

/-- § 360 Abs 4: Ist der Zentralbetriebsrat zuständig? Nur wenn er zu errichten ist.
    @key 20011524/p360/abs4/satz1
    @key 20011524/p360/abs4/z1
    @key 20011524/p360/abs4/z2/satz1
    @key 20011524/p360/abs4/z2/lita
    @key 20011524/p360/abs4/z2/litb
    @key 20011524/p360/abs4/z2/litc
    @key 20011524/p360/abs4/z2/litd
    @key 20011524/p360/abs4/z2/lite
    @key 20011524/p360/abs4/z2/litf
    @key 20011524/p360/abs4/z2/litg
    @key 20011524/p360/abs4/z3
    @key 20011524/p360/abs4/z4
    @key 20011524/p360/abs4/z5 -/
def lag_zbrZustaendig (b : Befugnis) (l : Lage) : Bool :=
  l.zbrZuErrichten &&
    match b with
    | .aufsichtsrat359 | .entsendungEuropa | .mitwirkungEuropa392_393 => true
    | .geplanteBetriebsstaette334Z3 => l.betriebsstaetteOhneBetriebsrat
    | .intervention335 | .information336 | .beratung337 | .arbeitsschutz338 | .einrichtungen341_342 | .wirtschaft357 | .betriebsaenderung358 => l.mehrAlsEinBetrieb
    | _ => false

/-- § 360 Abs 2: Ist der Betriebsausschuss zuständig? Nicht für Angelegenheiten nur einer dort nicht vertretenen Gruppe.
    @key 20011524/p360/abs2/z1
    @key 20011524/p360/abs2/z2
    @key 20011524/p360/abs2/z3
    @key 20011524/p360/abs2/z4
    @key 20011524/p360/abs2/z5/satz1
    @key 20011524/p360/abs2/z5/lita
    @key 20011524/p360/abs2/z5/litb
    @key 20011524/p360/abs2/z5/litc
    @key 20011524/p360/abs2/z5/litd
    @key 20011524/p360/abs2/z5/lite
    @key 20011524/p360/abs2/z6
    @key 20011524/p360/abs2/z7
    @key 20011524/p360/abs2/s1 -/
def lag_baZustaendig (b : Befugnis) (l : Lage) : Bool :=
  l.betriebsausschuss && !l.nurFremdeGruppe &&
    match b with
    | .beratung337 | .wirtschaft357 | .betriebsaenderung358 | .aufsichtsrat359 | .entsendungEuropa | .mitwirkungEuropa392_393 => true
    | .betriebsvereinbarung => l.betriebsvereinbarungAlleGruppen
    | .ueberwachung334 | .intervention335 | .information336 | .arbeitsschutz338 | .einrichtungen341_342 => l.alleGruppen
    | _ => false

/-- Organ. -/
inductive Organ where
  | betriebsrat
  | betriebsausschuss
  | zentralbetriebsrat
  deriving DecidableEq, Repr

/-- § 360 Abs 1 bis 4: Wer übt die Befugnis aus? Zentralbetriebsrat vor Betriebsausschuss vor Betriebsrat. Ein gemeinsamer Betriebsrat
    übt auch die Befugnisse des Betriebsausschusses aus; das Ergebnis ist dann `betriebsrat`.
    @key 20011524/p360/abs1
    @key 20011524/p360/abs3 -/
def lag_zustaendig (b : Befugnis) (l : Lage) : Organ :=
  if lag_zbrZustaendig b l then .zentralbetriebsrat else if lag_baZustaendig b l then .betriebsausschuss else .betriebsrat

/-- § 361 Abs 1 und 2: Ist die Übertragung an den Zentralbetriebsrat wirksam? Mit dessen Zustimmung und der Verständigung der Betriebsinhaberin.
    @key 20011524/p361/abs1
    @key 20011524/p361/abs2 -/
def lag_uebertragungWirksam (empfaengerStimmtZu inhaberVerstaendigt : Bool) : Bool :=
  ArbVG.Organzustaendigkeit113.uebertragungWirksam ⟨empfaengerStimmtZu, inhaberVerstaendigt⟩

/-! ## Sätze -/

/-- Zuständigkeit bei einem und mehreren Betrieben, mit fremder Gruppe und ohne Betriebsausschuss. -/
theorem lag_zustaendigkeit_faelle :
    lag_zustaendig .aufsichtsrat359 ⟨true, true, false, true, false, true, false⟩ = .zentralbetriebsrat ∧
    lag_zustaendig .aufsichtsrat359 ⟨true, false, false, true, false, true, false⟩ = .betriebsausschuss ∧
    lag_zustaendig .beratung337 ⟨true, true, false, true, false, true, false⟩ = .betriebsausschuss ∧
    lag_zustaendig .beratung337 ⟨true, true, true, true, false, true, false⟩ = .zentralbetriebsrat ∧
    lag_zustaendig .beratung337 ⟨true, false, false, false, true, false, false⟩ = .betriebsrat ∧
    lag_zustaendig .ueberwachung334 ⟨true, true, true, true, false, true, false⟩ = .betriebsausschuss ∧
    lag_zustaendig .ueberwachung334 ⟨true, true, true, false, false, true, false⟩ = .betriebsrat ∧
    lag_zustaendig .betriebsvereinbarung ⟨true, true, true, false, false, true, false⟩ = .betriebsausschuss ∧
    lag_zustaendig .betriebsvereinbarung ⟨true, true, true, true, false, false, false⟩ = .betriebsrat ∧
    lag_zustaendig .geplanteBetriebsstaette334Z3 ⟨true, true, true, true, false, true, true⟩ = .zentralbetriebsrat ∧
    lag_zustaendig .geplanteBetriebsstaette334Z3 ⟨true, true, true, true, false, true, false⟩ = .betriebsrat ∧
    lag_zustaendig .andere ⟨true, true, true, true, false, true, true⟩ = .betriebsrat ∧
    lag_zustaendig .entsendungEuropa ⟨false, false, false, true, false, true, false⟩ = .betriebsrat := by decide +kernel

/-- Übertragung erst mit Zustimmung und Verständigung. -/
theorem lag_uebertragung_wirksam :
    lag_uebertragungWirksam true true = true ∧ lag_uebertragungWirksam true false = false ∧ lag_uebertragungWirksam false true = false := by decide

end AustrianLawLean.LAG.Organzustaendigkeit
