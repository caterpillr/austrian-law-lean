import AustrianLawLean.TNG.Werbung

/-!
# Teilzeitnutzungsgesetz 2011: Recht eines Drittstaats (§ 17)

Fassung: RIS, TNG 2011 (Gesetzesnummer `20007145`), Fassung vom 25. Dezember 2026, CC BY 4.0: § 17 (`NOR40126630`). Er gilt
seit 23. Februar 2011; der RIS-Abruf führt keine spätere Fassung.

**§ 17 TNG 2011:** „Ist für einen in § 1 genannten Vertrag das Recht eines Staates maßgebend, der nicht der Europäischen
Union angehört, so hat der Verbraucher dennoch die in diesem Bundesgesetz festgelegten Rechte, wenn 1. das Nutzungsobjekt
oder eines von mehreren Nutzungsobjekten eine unbewegliche Sache ist und im Hoheitsgebiet eines Mitgliedstaates des
Europäischen Union liegt oder 2. der Unternehmer eine gewerbliche oder berufliche Tätigkeit in einem Mitgliedstaat der
Europäischen Union ausübt oder diese Tätigkeit in irgendeiner Weise auf einen solchen Mitgliedstaat ausrichtet und der
Vertrag, der sich nicht unmittelbar auf eine unbewegliche Sache bezieht, in den Bereich dieser Tätigkeit fällt.“

**Richtlinie 2008/122/EG** (CELEX `32008L0122`, Art 12 Abs 2, abgerufen am 25. Dezember 2026), Auslegungsbehelf: Die
beiden Fälle entsprechen ihm; die Richtlinie spricht vom Recht in der Umsetzung des Staats des angerufenen Gerichts.

## Geltungsbeginn

§ 19 Abs 1 Satz 2 TNG 2011: Verträge ab dem 23. Februar 2011. Frühere Verträge: `vorGeltung`.

## Rechtsprechung

`judikatur "TNG 2011"` (Justiz, Vfgh, Vwgh, Lvwg; nur Rechtssätze), 25. Dezember 2026: keine Treffer. `judikatur "TNG"` (Justiz): RS0115410 (TNG 1997, siehe `TNG/Zahlung.lean`) und RS0111258 (§ 102 KO und § 2 TNG
1997); keiner betrifft die hier modellierten Bestimmungen.

## Befunde

* **Eine unbewegliche Sache in der Union genügt (`objekt_in_union_genuegt`):** Die Tätigkeit des Unternehmers ist dann
  gleichgültig.
* **§ 17 allein hilft bei Objekten außerhalb der Union nicht (`objekt_ausserhalb_unmittelbar`):** Bezieht sich der Vertrag unmittelbar auf
  eine unbewegliche Sache und liegt keine in der Union, gibt § 17 keine Rechte, auch wenn der Unternehmer seine
  Tätigkeit auf Österreich ausrichtet. Andere Schutzvorschriften (etwa des internationalen Privatrechts) sind nicht
  modelliert.

## Nicht modelliert

* Welches Recht maßgebend ist (Rom-I-Verordnung), Gerichtsstand und Vollstreckung.
* Ob der Unternehmer seine Tätigkeit auf einen Mitgliedstaat ausrichtet und ob sich der Vertrag „unmittelbar“ auf eine
  unbewegliche Sache bezieht: Wertungen (Eingaben).
* Die Vertragsstaaten des Europäischen Wirtschaftsraums: Der Wortlaut nennt nur die Europäische Union.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 TNG 2011: Schutz des Verbrauchers bei Recht eines Drittstaats | `objekt_in_union_genuegt`, `objekt_ausserhalb_unmittelbar`, `objektInUnion_waechst`

namespace AustrianLawLean.TNG.Drittstaat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TNG.Werbung

/-- Ein Nutzungsobjekt. -/
structure Objekt where
  /-- Unbewegliche Sache? -/
  unbeweglich : Bool
  /-- Im Hoheitsgebiet eines Mitgliedstaats der Europäischen Union? -/
  inUnion : Bool
  deriving DecidableEq, Repr

/-- Ein Vertrag nach § 1, für den ein Recht maßgebend ist. -/
structure Lage where
  /-- Ist das maßgebende Recht das eines Mitgliedstaats? -/
  rechtEinesMitgliedstaats : Bool
  /-- Die Nutzungsobjekte. -/
  objekte : List Objekt
  /-- Der Unternehmer übt eine Tätigkeit in einem Mitgliedstaat aus oder richtet sie auf einen aus. -/
  taetigInUnion : Wertung
  /-- Der Vertrag fällt in den Bereich dieser Tätigkeit. -/
  imBereich : Wertung
  /-- Der Vertrag bezieht sich unmittelbar auf eine unbewegliche Sache. -/
  unmittelbarUnbeweglich : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis zu § 17. -/
inductive Schutz where
  /-- Vertrag vor dem 23. Februar 2011. -/
  | vorGeltung
  /-- Das Recht eines Mitgliedstaats ist maßgebend; § 17 regelt diesen Fall nicht. -/
  | rechtDerUnion
  /-- § 17: Der Verbraucher hat die Rechte des TNG, soweit die Wertung `ja` ist. -/
  | ausParagraph17 (w : Wertung)
  deriving DecidableEq, Repr

/-- § 17 Z 1: eines der Objekte ist unbeweglich und liegt in der Union. -/
def objektInUnion (os : List Objekt) : Bool := os.any (fun o => o.unbeweglich && o.inUnion)

/-- § 17 Z 2: Tätigkeit in der Union, der Vertrag bezieht sich nicht unmittelbar auf eine unbewegliche Sache und fällt in
    den Bereich der Tätigkeit. -/
def taetigkeitsfall (l : Lage) : Wertung :=
  und l.taetigInUnion (und (nicht l.unmittelbarUnbeweglich) l.imBereich)

/-- § 17.

    `stichtag`: Tag des Vertragsabschlusses.

    @key 20007145/p17 -/
def schutz (stichtag : Datum) (l : Lage) : Schutz :=
  if inGeltung stichtag then
    if l.rechtEinesMitgliedstaats then .rechtDerUnion
    else .ausParagraph17 (oder (ofBool (objektInUnion l.objekte)) (taetigkeitsfall l))
  else .vorGeltung

/-- **Z 1 genügt:** Liegt ein unbewegliches Objekt in der Union, hat der Verbraucher die Rechte, gleich wie es um die
    Tätigkeit steht. -/
theorem objekt_in_union_genuegt (t : Datum) (l : Lage) (ht : inGeltung t = true)
    (hr : l.rechtEinesMitgliedstaats = false) (h : objektInUnion l.objekte = true) :
    schutz t l = .ausParagraph17 .ja := by
  cases hf : taetigkeitsfall l <;> simp [schutz, ht, hr, h, hf, ofBool, oder]

/-- **§ 17 allein:** Bezieht sich der Vertrag unmittelbar auf eine unbewegliche Sache und liegt keine unbewegliche Sache in der
    Union, gibt § 17 keine Rechte, wie auch immer die Tätigkeit des Unternehmers steht. -/
theorem objekt_ausserhalb_unmittelbar (t : Datum) (l : Lage) (ht : inGeltung t = true)
    (hr : l.rechtEinesMitgliedstaats = false) (h : objektInUnion l.objekte = false)
    (hu : l.unmittelbarUnbeweglich = .ja) : schutz t l = .ausParagraph17 .nein := by
  have hf : taetigkeitsfall l = .nein := by
    cases h1 : l.taetigInUnion <;> cases h2 : l.imBereich <;> simp [taetigkeitsfall, hu, h1, h2, nicht, und]
  simp [schutz, ht, hr, h, hf, ofBool, oder]

/-- **Mehr Objekte schaden nie:** Kommt ein Objekt dazu, bleibt ein erfüllter Fall Z 1 erfüllt. -/
theorem objektInUnion_waechst (os : List Objekt) (o : Objekt) (h : objektInUnion os = true) :
    objektInUnion (o :: os) = true := by
  simp [objektInUnion, List.any_cons] at h ⊢
  exact Or.inr h

/-- Ein Club in einem Drittstaat, der in Österreich wirbt; Vertrag ohne unmittelbaren Bezug auf eine Liegenschaft. -/
def musterClub : Lage := ⟨false, [⟨true, false⟩], .ja, .ja, .nein⟩

example : schutz ⟨2027, 7, 1⟩ musterClub = .ausParagraph17 .ja := by decide

/-- Dieselbe Wohnung mit unmittelbarem Bezug: keine Rechte aus § 17. -/
example : schutz ⟨2027, 7, 1⟩ { musterClub with unmittelbarUnbeweglich := .ja } = .ausParagraph17 .nein :=
  objekt_ausserhalb_unmittelbar _ _ (by decide) rfl (by decide) rfl

/-- Eine Liegenschaft in der Union genügt, auch ohne Tätigkeit dort. -/
example : schutz ⟨2027, 7, 1⟩ { musterClub with objekte := [⟨true, true⟩], taetigInUnion := .nein } =
    .ausParagraph17 .ja := objekt_in_union_genuegt _ _ (by decide) rfl (by decide)

/-- Eine bewegliche Sache (Boot) in der Union zählt für Z 1 nicht; die Tätigkeit entscheidet. -/
example : schutz ⟨2027, 7, 1⟩ { musterClub with objekte := [⟨false, true⟩], taetigInUnion := .nein } =
      .ausParagraph17 .nein ∧
    schutz ⟨2027, 7, 1⟩ { musterClub with objekte := [⟨false, true⟩], imBereich := .offen } =
      .ausParagraph17 .offen ∧
    schutz ⟨2027, 7, 1⟩ { musterClub with rechtEinesMitgliedstaats := true } = .rechtDerUnion ∧
    schutz ⟨2011, 2, 22⟩ musterClub = .vorGeltung ∧
    objektInUnion [⟨true, false⟩, ⟨true, true⟩] = true := by decide

example : objektInUnion [⟨false, false⟩, ⟨true, true⟩] = true :=
  objektInUnion_waechst _ _ (by decide)

end AustrianLawLean.TNG.Drittstaat
