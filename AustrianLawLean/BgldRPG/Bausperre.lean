import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: befristete Bausperre und Entschädigung (§§ 52, 53 Bgld. RPG 2019)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der am 31. Dezember 2026 geltenden Fassung, CC BY 4.0. Burgenländisches Raumplanungsgesetz 2019,
Gesetzesnummer `20001224`: § 52 (`LBG40027589`, seit 7. Jänner 2025), § 53 (`LBG40021162`, seit 1. August 2019).

Zitate (wörtlich):
* **§ 52 Abs 2 Satz 1, 2:** „Die Bausperre verliert mit dem Inkrafttreten des Planes, spätestens aber zwei Jahre nach ihrer Erlassung die Wirksamkeit. Sie kann vor ihrem Ablauf zur Sicherung der Planungsvorhaben noch einmal um ein Jahr verlängert werden.“
* **§ 52 Abs 3 Satz 1:** „Während der Bausperre dürfen in dem betreffenden Gebiet Baubewilligungen grundsätzlich nicht erteilt werden.“
* **§ 53 Abs 1:** „... auf ihren oder seinen binnen einem Jahr nach Kundmachung des Flächenwidmungsplanes oder des Bebauungsplanes (Teilbebauungsplanes) einzubringenden Antrag von der Gemeinde eine angemessene Entschädigung zu gewähren.“
* **§ 53 Abs 2:** „Eine unbillige Härte liegt vor, wenn vor dem Zeitpunkt der Kundmachung der beabsichtigten Aufstellung des Flächenwidmungsplanes oder des Bebauungsplanes (Teilbebauungsplanes) oder vor der Meldung der beabsichtigten Änderung des Flächenwidmungsplanes oder des Bebauungsplanes (Teilbebauungsplanes) im Vertrauen auf die Rechtslage nachweisbar Kosten für die Baureifmachung des Grundstückes aufgewendet worden sind.“

## Geltungsbeginn

§ 59 Abs 14: § 52 Abs 3 in der Fassung LGBl. Nr. 108/2024 gilt seit 7. Jänner 2025; die Bausperre wird nur für Sperren berechnet, die
ab diesem Tag erlassen wurden (davor `none`; die früheren Fassungen von § 52 sind nicht modelliert). § 53 gilt seit 1. August
2019 (§ 59 Abs 1), davor `offen`.

## Rechtsprechung

In der nächtlichen Sammlung des RIS zum Gesetz (31. Dezember 2026) kein Rechtssatz zu §§ 52, 53 in der Fassung von 2019.

## Befunde

* **Die Bausperre nach § 52 dauert höchstens drei Jahre (`bausperre_hoechstens_drei_jahre`):** Zwei Jahre, einmal um ein Jahr
  verlängerbar; das Inkrafttreten des Planes beendet die Sperre früher. Die Hochwasser-Bausperre nach § 33 Abs 6 (bis fünf Jahre) ist
  nicht erfasst.

## Annahmen (Lesarten)

(1) „zwei Jahre nach ihrer Erlassung“: Am Tag zwei Jahre nach dem Erlassungstag ist die Sperre noch wirksam; das Ende knüpft an die
Erlassung, der Beginn an den Ablauf des Kundmachungstages (Abs 1). (2) „unbillige Härte“ nach Abs 2: Der Satz nennt einen hinreichenden Fall; ohne
Aufwendungen folgt daraus nicht, dass keine Härte vorliegt (`offen`). (3) Die Jahresfrist des § 53 wird wie eine verfahrenseinleitende
Frist vor einer Verwaltungsbehörde behandelt (Verschiebung am Wochenende, Frühjahr 2020 offen).

## Nicht modelliert

Die Voraussetzungen und das Verfahren der Bausperre (§ 52 Abs 1), die Bausperre zur Hochwasserfreiheit (§ 33 Abs 6, bis fünf Jahre),
der Ausschluss der Entschädigung bei Aufhebung befristeter Ausweisungen (§ 40 Abs 4), die Bemessung der Entschädigung (Abs 3, 4; EisbEG).
-/

-- Modultabelle: Bausperre und Entschädigung (§§ 52, 53 Bgld. RPG 2019): zwei Jahre, ein Jahr Verlängerung, Antrag binnen einem Jahr | `bausperre_hoechstens_drei_jahre`

namespace AustrianLawLean.BgldRPG.Bausperre

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

def beginnSperre : Datum := ⟨2025, 1, 7⟩

/-- Die Angaben zur Bausperre. -/
structure Sperre where
  erlassen : Datum
  /-- Tag der Kundmachung; in Kraft nach dessen Ablauf (Abs 1). -/
  kundgemacht : Datum
  /-- Wurde sie vor Ablauf um ein Jahr verlängert? -/
  verlaengert : Bool
  /-- Tag des Inkrafttretens des Planes, falls schon geschehen. -/
  planInKraft : Option Datum
  /-- Tag, ab dem die Gemeinde die Sperre außer Kraft gesetzt hat (Abs 2 Satz 3), falls geschehen. -/
  aufgehobenAm : Option Datum

/-- § 52 Abs 2: letzter Tag der Wirksamkeit ohne Rücksicht auf den Plan.
    @key 20001224/p52/abs2/satz1-2 -/
def spaetestesEnde (s : Sperre) : Datum :=
  s.erlassen.plusJahre (if s.verlaengert then 3 else 2)

/-- Ist die Sperre am Tag `tag` wirksam? Ab dem Tag nach der Kundmachung; mit dem Inkrafttreten des Planes verliert sie die
    Wirksamkeit, ebenso mit der Außerkraftsetzung, die die Gemeinde bei weggefallenen Voraussetzungen vorzunehmen hat (ob sie die
    Pflicht erfüllt, sagt `aufgehobenAm`). `none` für Sperren, die vor dem 7. Jänner 2025 erlassen wurden.
    @key 20001224/p52/abs1, 20001224/p52/abs2/satz3 -/
def wirksam (s : Sperre) (tag : Datum) : Option Bool :=
  if Datum.lt s.erlassen beginnSperre then none
  else some (Datum.lt s.kundgemacht tag && Datum.le tag (spaetestesEnde s)
    && (match s.planInKraft with | some p => Datum.lt tag p | none => true)
    && (match s.aufgehobenAm with | some p => Datum.lt tag p | none => true))

/-- § 52 Abs 3 Satz 2: Eine Ausnahme ist nur zulässig, wenn der Gemeinderat nach Anhörung wenigstens einer oder eines
    Sachverständigen feststellt, dass das Vorhaben die Gesamtgestaltung nicht beeinträchtigt und dem Flächenwidmungsplan nicht
    widerspricht (`stelltFest`). Ohne Anhörung keine Ausnahme.
    @key 20001224/p52/abs3/satz2 -/
def ausnahmeNachAbs3 (sachverstaendigeGehoert : Bool) (stelltFest : Wertung) : Wertung :=
  Wertung.und (if sachverstaendigeGehoert then .ja else .nein) stelltFest

/-- § 52 Abs 3: Baubewilligung im Sperrgebiet. `ja` heißt nur, dass § 52 nicht entgegensteht; die Hochwasser-Bausperre nach § 33
    Abs 6 ist nicht erfasst. `ausnahme` ist `ausnahmeNachAbs3`. `nein`, solange die Sperre wirkt und keine Ausnahme festgestellt ist; `offen`, wenn die
    Ausnahme (Gemeinderat nach Sachverständigenanhörung) nicht entschieden ist; `none` vor dem 7. Jänner 2025.
    @key 20001224/p52/abs3/satz1 -/
def bausperreStehtNichtEntgegen (s : Sperre) (tag : Datum) (ausnahme : Wertung) : Option Wertung :=
  (wirksam s tag).map fun w => if w then ausnahme else .ja

/-- § 53 Abs 1: Antrag binnen einem Jahr nach Kundmachung. Nur die Frist; die Voraussetzungen der Entschädigung (geeignetes Grundstück,
    verhinderte Bebauung, Wertminderung, unbillige Härte) sind nicht modelliert.
    @key 20001224/p53/abs1 -/
def antragRechtzeitig (kundmachung antrag : Datum) : Wertung :=
  if Datum.lt kundmachung ⟨2019, 8, 1⟩ then .offen
  else GrundverkehrFrist.antragsfrist kundmachung (kundmachung.plusJahre 1) antrag

/-- § 53 Abs 2: unbillige Härte, wenn nachweisbar Kosten für die Baureifmachung im Vertrauen auf die Rechtslage aufgewendet wurden,
    bevor die beabsichtigte Aufstellung des Planes kundgemacht oder die beabsichtigte Änderung gemeldet wurde (`absichtBekanntAm`,
    nicht die Kundmachung des Planes selbst); sonst sagt der Satz nichts (`offen`).
    @key 20001224/p53/abs2
    @nicht-modelliert 20001224/p53/abs3: Bemessung und Rechtsweg der Entschädigung.
    @nicht-modelliert 20001224/p53/abs4: Verfahren vor dem Landesverwaltungsgericht. -/
def unbilligeHaerte (kostenNachweisbarImVertrauen : Bool) (aufgewendetAm absichtBekanntAm : Datum) : Wertung :=
  if kostenNachweisbarImVertrauen && Datum.lt aufgewendetAm absichtBekanntAm then .ja else .offen

/-! ## Befunde und Beispiele -/

/-- Ein Muster: Bausperre vom 1. März 2027. -/
def musterSperre : Sperre :=
  { erlassen := ⟨2027, 3, 1⟩, kundgemacht := ⟨2027, 3, 2⟩, verlaengert := false, planInKraft := none, aufgehobenAm := none }

/-- Am Kundmachungstag steht noch nichts entgegen, am Tag danach schon. -/
theorem erst_nach_kundmachungstag :
    wirksam musterSperre ⟨2027, 3, 2⟩ = some false ∧ wirksam musterSperre ⟨2027, 3, 3⟩ = some true := by decide +kernel

/-- Für jede modellierte Bausperre: Ist sie an einem Tag wirksam, liegt er nicht nach dem Tag drei Jahre nach der Erlassung (§ 52 Abs 2). -/
theorem bausperre_hoechstens_drei_jahre (s : Sperre) (tag : Datum) (h : wirksam s tag = some true) :
    Datum.le tag (s.erlassen.plusJahre 3) = true := by
  have ende : Datum.le (spaetestesEnde s) (s.erlassen.plusJahre 3) = true := by
    unfold spaetestesEnde
    split
    · simp [Datum.le]
    · have hj : (s.erlassen.plusJahre 2).jahr < (s.erlassen.plusJahre 3).jahr := by
        simp only [Datum.plusJahre, Datum.plusMonate]
        omega
      simp [Datum.le, hj]
  unfold wirksam at h
  split at h
  · simp at h
  · simp only [Option.some.injEq, Bool.and_eq_true] at h
    have h1 := h.1.1.2
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 ende ⊢
    omega

/-- Beispiel: zwei Jahre, mit Verlängerung drei Jahre, jeweils der letzte Tag und der Tag danach. -/
theorem bausperre_ende_beispiel :
    wirksam musterSperre ⟨2029, 3, 1⟩ = some true ∧ wirksam musterSperre ⟨2029, 3, 2⟩ = some false
      ∧ wirksam { musterSperre with verlaengert := true } ⟨2030, 3, 1⟩ = some true
      ∧ wirksam { musterSperre with verlaengert := true } ⟨2030, 3, 2⟩ = some false := by decide +kernel

/-- Der Plan beendet die Sperre am Tag seines Inkrafttretens. -/
theorem plan_beendet_sperre :
    wirksam { musterSperre with planInKraft := some ⟨2027, 9, 1⟩ } ⟨2027, 8, 31⟩ = some true
      ∧ wirksam { musterSperre with planInKraft := some ⟨2027, 9, 1⟩ } ⟨2027, 9, 1⟩ = some false := by decide +kernel

/-- Während der Sperre keine Bewilligung außer mit Ausnahme; nach Ablauf steht § 52 nicht mehr entgegen. -/
theorem bewilligung_waehrend_sperre :
    bausperreStehtNichtEntgegen musterSperre ⟨2028, 1, 1⟩ .nein = some .nein
      ∧ bausperreStehtNichtEntgegen musterSperre ⟨2028, 1, 1⟩ .ja = some .ja
      ∧ bausperreStehtNichtEntgegen musterSperre ⟨2029, 3, 2⟩ .nein = some .ja
      ∧ bausperreStehtNichtEntgegen { musterSperre with erlassen := ⟨2024, 3, 1⟩, kundgemacht := ⟨2024, 3, 2⟩ } ⟨2025, 3, 1⟩ .nein = none := by decide +kernel

/-- Die Außerkraftsetzung beendet die Sperre; eine Ausnahme braucht Anhörung und Feststellung. -/
theorem aufhebung_und_ausnahme :
    wirksam { musterSperre with aufgehobenAm := some ⟨2027, 9, 1⟩ } ⟨2027, 8, 31⟩ = some true
      ∧ wirksam { musterSperre with aufgehobenAm := some ⟨2027, 9, 1⟩ } ⟨2027, 9, 1⟩ = some false
      ∧ ausnahmeNachAbs3 true .ja = .ja ∧ ausnahmeNachAbs3 false .ja = .nein ∧ ausnahmeNachAbs3 true .offen = .offen
      ∧ ausnahmeNachAbs3 true .nein = .nein := by decide +kernel

/-- Die Jahresfrist: Kundmachung am 1. März 2027, der 1. März 2028 ist noch rechtzeitig, der 2. März nicht. -/
theorem entschaedigung_jahresfrist :
    antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧ antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein
      ∧ antragRechtzeitig ⟨2019, 7, 31⟩ ⟨2019, 9, 1⟩ = .offen := by decide +kernel

example : unbilligeHaerte true ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧ unbilligeHaerte true ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = .offen
    ∧ unbilligeHaerte false ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .offen := by decide +kernel

/-- Eine am ersten erfassten Tag erlassene Sperre ist geregelt. -/
example : wirksam { musterSperre with erlassen := beginnSperre } beginnSperre ≠ none := by decide +kernel

end AustrianLawLean.BgldRPG.Bausperre
