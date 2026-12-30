import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirWFG.Altfoerderungen
import AustrianLawLean.TirWFG.Kuendigung

/-!
# Tiroler Wohnbauförderungsgesetz 1991: höchstzulässiger Hauptmietzins geförderter Wohnungen (§ 27 TWFG 1991)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer `20000205`), Fassung vom 29. Dezember 2026:
§ 27 (`LTI40033773`, seit 1. Juli 2012), § 2 Abs 3 (`LTI40051020`), § 45 Abs 1 und 9 (`LTI40040209`).
Frühere Fassungen des § 27: `LTI40046198` (1. Oktober 1991 bis 30. September 1996), `LTI40006200` (1. Oktober 1996 bis 30. Juni 2012).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 27 Abs 1 (Auszug, lit b):** „wobei ein Abstattungszeitraum von 20 Jahren und eine jährliche Verzinsung von höchstens 4 v. H.
  zugrunde zu legen sind;“
* **§ 27 Abs 1 lit c (Auszug):** „wobei jährlich höchstens 6 v. H. des zum Zeitpunkt des Baubeginns geltenden Einheitswertes – bei nach
  dem 31. Dezember 1995 geförderten Vorhaben oder bei nach diesem Zeitpunkt neu vergebenen geförderten Wohnungen jährlich bis zu 4 v. H.,
  bei ab dem 1. Juli 2012 geförderten Vorhaben jährlich bis zu 3 v. H. der jeweils zum Zeitpunkt der jeweiligen Wohnungsvergabe
  angemessenen Grundkosten pro Quadratmeter Nutzfläche – zugrunde zu legen sind, im Fall der Einräumung eines Baurechtes aus dem
  Baurechtszins;“
* **§ 27 Abs 3 Satz 1 (Auszug):** „können die bisher nach Abs. 1 lit. a oder b geleisteten Beträge weiterhin eingehoben werden, wenn sie
  zur verstärkten Tilgung noch aushaftender Kredite und nach deren Rückzahlung für Verbesserungs- und Erhaltungsarbeiten verwendet werden.“
* **§ 27 Abs 3 Satz 2:** „Im Falle der Neuvermietung oder des Eintrittes in einen bestehenden Mietvertrag einer geförderten Mietwohnung gilt
  für die Festlegung des zulässigen Mietzinses der § 46 des Mietrechtsgesetzes.“
* **§ 27 Abs 4 Satz 1:** „Der Mietzins für geförderte Stellplätze und Garagen darf das ortsübliche Ausmaß nicht übersteigen.“
* **§ 27 Abs 6:** „Auf Wohnungen, die nicht mehr als gefördert im Sinne des § 2 Abs. 3 gelten, sind die Abs. 1 bis 5 nicht anzuwenden.“
* **§ 27 Abs 7:** „Auf geförderte Wohnungen und Geschäftsräume, die dem Wohnungsgemeinnützigkeitsgesetz unterliegen, sind die Abs. 1 bis 4
  nicht anzuwenden.“
* **§ 2 Abs 3:** „Ein Eigenheim oder eine Wohnung gilt als gefördert, solange der Förderungskredit noch nicht zur Gänze zurückgezahlt ist,
  noch Zuschüsse nach § 10 geleistet werden oder eine nach § 12 übernommene Bürgschaft noch nicht erloschen ist.“

## Geltungsbeginn

`grundkostenGrenze` antwortet für Mietzinszeiträume ab dem 1. Oktober 1991 nach der jeweiligen Fassung des lit c. `hauptmietzins` rechnet nur
Zeiträume ab dem 1. Juli 2012 (geltende Fassung), davor `.offenAlt`.

## Rechtsprechung

Abgefragt am 29. 12. 2026 mit `ris.py judikatur`: die Norm ‚TWFG §27‘ (Justiz) ohne Treffer; Suchworte ‚Wohnbauförderungsgesetz UND Tirol
UND Mietzins‘ in den Entscheidungstexten ergab bei der Justiz zwei Treffer (5 Ob 183/16x, 8 Ob 235/99p), beide ohne Aussage zu § 27 TWFG,
beim VwGH keinen.

## Befunde

* **Der Satz für die Grundkosten hängt an zwei Tagen** (`neu_vergeben_vier_nicht_drei`): 3 % gelten nur für Vorhaben, die ab dem
  1. Juli 2012 gefördert sind; eine nach 1995 neu vergebene Wohnung eines älteren Vorhabens bleibt bei 4 %.
* **Bei Neuvermietung gilt nach dem Wortlaut nicht die Rechnung des Abs 1, sondern § 46 MRG** (`neuvermietung_mrg`).
* **Die Regeln enden, wenn die Wohnung nicht mehr als gefördert gilt** (`nicht_mehr_gefoerdert`): § 27 sagt dann nichts mehr, das Modell
  gibt keinen Betrag an.

## Annahmen und Lesarten

* „Gefördert“ bei den Stichtagen des lit c ist der Tag der Förderung; der Aufrufer nennt ihn. „Ab dem 1. Juli 2012“ schließt den Tag ein,
  „nach dem 31. Dezember 1995“ beginnt am 1. Jänner 1996.
* lit a und lit b sind als jährliche Beträge Eingaben: Das Gesetz nennt Abstattungszeitraum und Zinssatz, nicht die Rechnung der Rate.
* lit d: Der Betrag kommt aus der Verordnung der Landesregierung und ist Eingabe.
* Abs 3 Satz 2 steht allgemein („einer geförderten Mietwohnung“) und wird so angewandt, auch außerhalb der Lage des Satzes 1.
* Für Förderungen nach früheren Gesetzen ordnet § 45 an, welche Absätze gelten (`Altfoerderungen.regelQuelle`): Abs 9 wendet § 27
  Abs 1 lit d und Abs 3, 5, 6 und 7 auf Förderungen nach den Gesetzen 1954, 1968, 1984, Wohnhaussanierung und Landeswohnbaufonds an.
  Lit a bis c rechnet das Modell dort nicht (`.altesRecht`; lit d gilt trotzdem). Für andere frühere Gesetze antwortet es nur
  `.altesRecht`.
* § 27 betrifft Wohnungen, „für deren Errichtung oder Erwerb eine Förderung gewährt wurde“; eine bloße Sanierungsförderung genügt nicht.
* Bei einem Baurecht tritt der Baurechtszins an die Stelle des Anteils der Grundkosten; die Hundertsätze gelten dafür nicht.

## Nicht modelliert

* Geschäftsräume: `Lage` ist eine Wohnung (Abs 3 Satz 2 und Abs 6 sprechen von Wohnungen).

* Die Höhe des Mietzinses nach § 46 MRG.
* @nicht-modelliert 20000205/p27/abs2: Absetzbarkeit der Beträge in der Hauptmietzinsabrechnung.
* @nicht-modelliert 20000205/p27/abs4/satz2: Zuführung des Stellplatzmietzinses zur Rückstellung.
* @nicht-modelliert 20000205/p27/abs5: Bei gerechtfertigter Abwesenheit „kann“ das Land der kostendeckenden Vermietung zustimmen; die
  Zustimmung ist die ganze Rechtsfolge (Ermessen), die Funktion hätte nur die Eingabe zurückgegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 TWFG 1991 | `neu_vergeben_vier_nicht_drei`, `neuvermietung_mrg`, `gesamtbetrag_monoton`

namespace AustrianLawLean.TirWFG.Mietzins

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der Fassung `LTI40006200`. -/
def fassung1996 : Datum := ⟨1996, 10, 1⟩

/-- Beginn der geltenden Fassung des § 27. -/
def fassung2012 : Datum := ⟨2012, 7, 1⟩

/-! ## Grundkosten (lit c) -/

/-- Wovon der Hundertsatz genommen wird. -/
inductive Basis where
  /-- Einheitswert zum Zeitpunkt des Baubeginns. -/
  | einheitswert
  /-- Angemessene Grundkosten je Quadratmeter Nutzfläche zum Zeitpunkt der Wohnungsvergabe. -/
  | angemesseneGrundkosten
  deriving DecidableEq, Repr

/-- Der Höchstsatz in Prozent und seine Basis. -/
structure Grenze where
  prozent : Nat
  basis : Basis
  deriving DecidableEq, Repr

/-- Nach dem 31. Dezember 1995 gefördert oder neu vergeben. -/
def nach1995 (gefoerdert : Datum) (neuVergeben : Option Datum) : Bool :=
  Datum.lt ⟨1995, 12, 31⟩ gefoerdert || (neuVergeben.map (Datum.lt ⟨1995, 12, 31⟩ ·)).getD false

/-- § 27 Abs 1 lit c: die Obergrenze für den Anteil der Grundkosten im Mietzinszeitraum `stichtag`; `gefoerdert` ist der Tag der Förderung,
    `neuVergeben` der Tag der letzten neuen Vergabe (`none`: nie). Vor dem 1. Oktober 1991 `none`.
    @key 20000205/p27/abs1/litc -/
def grundkostenGrenze (stichtag gefoerdert : Datum) (neuVergeben : Option Datum) : Option Grenze :=
  if Datum.lt stichtag ⟨1991, 10, 1⟩ then none
  else if Datum.lt stichtag fassung1996 then some ⟨6, .einheitswert⟩
  else if !Datum.lt stichtag fassung2012 && !Datum.lt gefoerdert fassung2012 then some ⟨3, .angemesseneGrundkosten⟩
  else if nach1995 gefoerdert neuVergeben then some ⟨4, .angemesseneGrundkosten⟩
  else some ⟨6, .einheitswert⟩

/-- Der jährliche Höchstbetrag in Cent zu einer Basis in Cent (Einheitswert bzw. angemessene Grundkosten der Wohnung). -/
def Grenze.hoechstens (g : Grenze) (basisCent : Nat) : Rat := (g.prozent * basisCent : Rat) / 100

/-- Ein vor dem 1. Juli 2012 gefördertes Vorhaben mit Neuvergabe nach 1995 bleibt bei 4 %, auch heute. -/
theorem neu_vergeben_vier_nicht_drei (stichtag gefoerdert vergeben : Datum) (h1 : Datum.lt stichtag ⟨1991, 10, 1⟩ = false)
    (h2 : Datum.lt stichtag fassung1996 = false) (h3 : Datum.lt gefoerdert fassung2012 = true)
    (h4 : Datum.lt ⟨1995, 12, 31⟩ vergeben = true) :
    grundkostenGrenze stichtag gefoerdert (some vergeben) = some ⟨4, .angemesseneGrundkosten⟩ := by
  simp [grundkostenGrenze, nach1995, h1, h2, h3, h4]

/-! ## Eigenmittel (lit b) -/

/-- § 27 Abs 1 lit b: Entsprechen Abstattungszeitraum (Jahre) und Zinssatz (Zehntelprozent) der Vorgabe: 20 Jahre, höchstens 4 %?
    Vor dem 1. Oktober 1996 richtete sich der Zinssatz nach dem Eckzinssatz: `none`.
    @key 20000205/p27/abs1/litb -/
def eigenmittelGrundlageZulaessig (stichtag : Datum) (jahre zinsZehntel : Nat) : Option Bool :=
  if Datum.lt stichtag fassung1996 then none else some (jahre == 20 && decide (zinsZehntel ≤ 40))

/-! ## Gefördert (§ 2 Abs 3) und höchstzulässiger Mietzins -/

/-- § 2 Abs 3: Gilt die Wohnung noch als gefördert?
    @key 20000205/p2/abs3 -/
def giltAlsGefoerdert (kreditOffen zuschuesseLaufen buergschaftAufrecht : Bool) : Bool :=
  kreditOffen || zuschuesseLaufen || buergschaftAufrecht

/-- Die Lage der Vermietung. -/
structure Lage where
  /-- Tag des Mietzinszeitraums. -/
  stichtag : Datum
  /-- § 2 Abs 3. -/
  gefoerdert : Bool
  /-- § 27 Abs 1: Gefördert wurde die Errichtung oder der Erwerb (nicht nur die Sanierung). Bei Förderungen nach den früheren
      Gesetzen des § 45 Abs 9 ohne Bedeutung. -/
  errichtungOderErwerb : Bool
  /-- § 27 Abs 7: Die Wohnung unterliegt dem Wohnungsgemeinnützigkeitsgesetz. -/
  wgg : Bool
  /-- § 27 Abs 3 Satz 2: Neuvermietung oder Eintritt in den bestehenden Vertrag. -/
  neuvermietungOderEintritt : Bool
  /-- Förderung nach einem früheren Gesetz (`none`: nach dem Gesetz von 1991). -/
  altesGesetz : Option Altfoerderungen.Gesetz
  /-- lit a: Betrag zur Tilgung und Verzinsung der Kredite je Jahr. -/
  kreditdienstCent : Nat
  /-- lit a: abzuziehender Zuschuss je Jahr. -/
  zuschussCent : Nat
  /-- lit a: Rückzahlungsraten für gewährte Zuschüsse je Jahr. -/
  zuschussRueckzahlungCent : Nat
  /-- lit b: Betrag je Jahr zur Abstattung der Eigenmittel. -/
  eigenmittelCent : Nat
  /-- lit c: Anteil der Grundkosten je Jahr, wie er angesetzt wird. -/
  grundkostenCent : Nat
  /-- lit d: Betrag zur Bildung der Rückstellung je Jahr. -/
  ruecklageCent : Nat
  /-- Tag der Förderung. -/
  gefoerdertAm : Datum
  /-- Tag der letzten neuen Vergabe. -/
  neuVergeben : Option Datum
  /-- Basis des lit c in Cent. -/
  basisCent : Nat
  /-- lit c letzter Halbsatz: Baurechtszins je Jahr, wenn ein Baurecht eingeräumt ist (`none`: kein Baurecht). -/
  baurechtszinsCent : Option Nat

/-- Der höchstzulässige Hauptmietzins. -/
inductive Ergebnis where
  /-- Die Summe der lit a bis d, jährlich in Cent. -/
  | hoechstens (cent : Rat)
  /-- § 27 gilt nicht (Abs 6). -/
  | nichtGefoerdert
  /-- Abs 1: Für die Wohnung wurde weder Errichtung noch Erwerb gefördert. -/
  | keinErrichtungsfall
  /-- Abs 7: Abs 1 bis 4 gelten nicht; der Zins richtet sich nach dem Wohnungsgemeinnützigkeitsgesetz. -/
  | wgg
  /-- Abs 3 Satz 2: § 46 MRG. -/
  | mrg46
  /-- § 45: Für diese alte Förderung rechnet das Modell § 27 Abs 1 lit a bis c nicht; lit d kann trotzdem gelten (Abs 1 und 9). -/
  | altesRecht
  /-- Zeitraum vor der geltenden Fassung. -/
  | offenAlt
  /-- Der Zuschuss übersteigt den Kreditdienst; was dann gilt, sagt lit a nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 lit c angewandt: der angesetzte Anteil, höchstens der Höchstbetrag. -/
def grundkostenAnteil (l : Lage) : Rat :=
  match l.baurechtszinsCent with
  | some z => (z : Rat)
  | none =>
  match grundkostenGrenze l.stichtag l.gefoerdertAm l.neuVergeben with
  | none => 0
  | some g => if (l.grundkostenCent : Rat) ≤ g.hoechstens l.basisCent then (l.grundkostenCent : Rat) else g.hoechstens l.basisCent

/-- § 27 Abs 1 lit a: Kreditdienst abzüglich Zuschuss zuzüglich Rückzahlungsraten, in Cent. -/
def kreditteil (l : Lage) : Int := (l.kreditdienstCent : Int) - l.zuschussCent + l.zuschussRueckzahlungCent

/-- § 45 Abs 9 Satz 1: Gelten § 27 Abs 3 und 5 bis 7 für diese Förderung (nach diesem Gesetz oder einem dort genannten früheren)? -/
def abs3bis7Gelten (g : Option Altfoerderungen.Gesetz) : Bool := (g.map Altfoerderungen.inAbs9).getD true

/-- § 27: der höchstzulässige Hauptmietzins je Jahr. Die Ausschlüsse gehen der Rechnung vor; für frühere Gesetze, die § 45 Abs 9 nicht
    nennt, entscheidet § 27 nicht.
    @key 20000205/p27/abs1
    @key 20000205/p27/abs3
    @key 20000205/p27/abs6
    @key 20000205/p27/abs7 -/
def hauptmietzins (l : Lage) : Ergebnis :=
  if Datum.lt l.stichtag fassung2012 then .offenAlt
  else if !abs3bis7Gelten l.altesGesetz then .altesRecht
  else if !l.gefoerdert then .nichtGefoerdert
  else if l.altesGesetz.isNone && !l.errichtungOderErwerb then .keinErrichtungsfall
  else if l.wgg then .wgg
  else if l.neuvermietungOderEintritt then .mrg46
  else if l.altesGesetz.isSome then .altesRecht
  else if kreditteil l < 0 then .offen
  else .hoechstens ((kreditteil l : Rat) + l.eigenmittelCent + grundkostenAnteil l + l.ruecklageCent)

/-- Nicht mehr gefördert (bei Förderungen, für die § 27 Abs 3 bis 7 gelten, ab der geltenden Fassung): § 27 Abs 1 bis 5 gelten nicht. -/
theorem nicht_mehr_gefoerdert (l : Lage) (h : l.gefoerdert = false) (h2 : Datum.lt l.stichtag fassung2012 = false)
    (h3 : abs3bis7Gelten l.altesGesetz = true) : hauptmietzins l = .nichtGefoerdert := by
  simp [hauptmietzins, h, h2, h3]

/-- Neuvermietung einer geförderten Wohnung (Errichtung oder Erwerb) außerhalb des WGG: § 46 MRG, nicht die Summe des Abs 1. -/
theorem neuvermietung_mrg (l : Lage) (h0 : abs3bis7Gelten l.altesGesetz = true) (h5 : l.errichtungOderErwerb = true)
    (h1 : l.gefoerdert = true) (h2 : Datum.lt l.stichtag fassung2012 = false) (h3 : l.wgg = false)
    (h4 : l.neuvermietungOderEintritt = true) : hauptmietzins l = .mrg46 := by
  simp [hauptmietzins, h0, h5, h1, h2, h3, h4]

/-- Ist ein Höchstbetrag genannt, so ist er die Summe der lit a bis d. -/
theorem hoechstens_ist_summe (l : Lage) (a : Rat) (h : hauptmietzins l = .hoechstens a) :
    a = (kreditteil l : Rat) + l.eigenmittelCent + grundkostenAnteil l + l.ruecklageCent := by
  unfold hauptmietzins at h
  repeat' split at h
  all_goals simp at h
  exact h.symm

/-- Ein höherer Betrag für die Rückstellung senkt den höchstzulässigen Zins nie. -/
theorem gesamtbetrag_monoton (l : Lage) (r : Nat) (h : l.ruecklageCent ≤ r) (a b : Rat) (ha : hauptmietzins l = .hoechstens a)
    (hb : hauptmietzins { l with ruecklageCent := r } = .hoechstens b) : a ≤ b := by
  have e1 := hoechstens_ist_summe l a ha
  have e2 := hoechstens_ist_summe { l with ruecklageCent := r } b hb
  have e3 : kreditteil { l with ruecklageCent := r } = kreditteil l := rfl
  have e4 : grundkostenAnteil { l with ruecklageCent := r } = grundkostenAnteil l := rfl
  rw [e3, e4] at e2
  have : (l.ruecklageCent : Rat) ≤ (r : Rat) := Rat.natCast_le_natCast.mpr h
  simp only at e2
  grind

/-! ## Weiter einheben (Abs 3 Satz 1) und Stellplätze (Abs 4) -/

/-- § 27 Abs 3 Satz 1: Dürfen die bisher nach lit a oder b geleisteten Beträge weiter eingehoben werden? Nur, wenn noch vor der
    Rückzahlung des Förderungskredits sonstige Kredite getilgt und Eigenmittel abgestattet sind und die Beträge zweckgebunden verwendet
    werden. Nicht mehr gefördert (Abs 6) oder dem WGG unterliegend (Abs 7): Abs 3 gilt nicht, `none`.
    @key 20000205/p27/abs3/satz1 -/
def weiterEinheben (gefoerdert wgg foerderkreditOffen sonstigeGetilgtUndEigenmittelAbgestattet zweckVerwendet : Bool) :
    Option Bool :=
  if gefoerdert && !wgg && foerderkreditOffen && sonstigeGetilgtUndEigenmittelAbgestattet then some zweckVerwendet else none

/-- § 27 Abs 4 Satz 1: Überschreitet der Mietzins für einen geförderten Stellplatz das ortsübliche Ausmaß nicht? `none`, wenn Abs 4 nicht
    gilt: nicht mehr gefördert (Abs 6) oder dem WGG unterliegend (Abs 7).
    @key 20000205/p27/abs4/satz1 -/
def stellplatzNichtUeberOrtsueblich (gefoerdert wgg : Bool) (mietCent ortsueblichCent : Nat) : Option Bool :=
  if gefoerdert && !wgg then some (decide (mietCent ≤ ortsueblichCent)) else none

/-! ## Beispiele -/

/-- Eine gewöhnliche Lage: gefördert 2015, Grundkosten 1 000 000 Cent angemessen (Grenze 3 %: 30 000 Cent). -/
def musterLage : Lage :=
  { stichtag := ⟨2026, 6, 1⟩, gefoerdert := true, wgg := false, neuvermietungOderEintritt := false, altesGesetz := none,
    kreditdienstCent := 200000, zuschussCent := 50000, zuschussRueckzahlungCent := 10000, eigenmittelCent := 40000, errichtungOderErwerb := true, baurechtszinsCent := none,
    grundkostenCent := 45000, ruecklageCent := 20000, gefoerdertAm := ⟨2015, 3, 1⟩, neuVergeben := none, basisCent := 1000000 }

/-- § 45 Abs 9: Bei einer alten Wohnhaussanierungs-Förderung kommt es auf Errichtung oder Erwerb nicht an. -/
example :
    hauptmietzins { musterLage with altesGesetz := some Altfoerderungen.Gesetz.wohnhaussanierung, errichtungOderErwerb := false, neuvermietungOderEintritt := true } = Ergebnis.mrg46 := by
  decide +kernel

/-- 160 000 (lit a) + 40 000 + 30 000 (gekappt) + 20 000 = 250 000 Cent. -/
example : hauptmietzins musterLage = .hoechstens 250000 := by decide +kernel

example : hauptmietzins { musterLage with grundkostenCent := 25000 } = .hoechstens 245000 := by decide +kernel

example : hauptmietzins { musterLage with gefoerdert := false } = .nichtGefoerdert ∧ hauptmietzins { musterLage with wgg := true } = .wgg ∧
    hauptmietzins { musterLage with neuvermietungOderEintritt := true } = .mrg46 ∧
    hauptmietzins { musterLage with altesGesetz := some .wfg1968 } = .altesRecht ∧
    hauptmietzins { musterLage with stichtag := ⟨2012, 6, 30⟩ } = .offenAlt ∧
    hauptmietzins { musterLage with zuschussCent := 300000 } = .offen := by decide +kernel

/-- Baurecht: Der Baurechtszins von 45 000 Cent tritt an die Stelle der gekappten Grundkosten. -/
example : hauptmietzins { musterLage with baurechtszinsCent := some 45000 } = .hoechstens 265000 := by decide +kernel

/-- Alte Förderungen: Für ein Gesetz, das § 45 Abs 9 nicht nennt, entscheidet § 27 auch bei Neuvermietung nicht. -/
example : hauptmietzins { musterLage with altesGesetz := some .wohnungsverbesserung, neuvermietungOderEintritt := true } = .altesRecht ∧
    hauptmietzins { musterLage with altesGesetz := some .wfg1968, neuvermietungOderEintritt := true } = .mrg46 ∧
    hauptmietzins { musterLage with errichtungOderErwerb := false } = .keinErrichtungsfall := by decide +kernel

/-- Die Monotonie am Beispiel: 20 000 gegen 30 000 Cent Rückstellung. -/
example : (250000 : Rat) ≤ 260000 :=
  gesamtbetrag_monoton musterLage 30000 (by decide) 250000 260000 (by decide +kernel) (by decide +kernel)

/-- Die Stufen der Grundkostengrenze an ihren Tagen. -/
example :
    grundkostenGrenze ⟨2026, 1, 1⟩ ⟨2012, 7, 1⟩ none = some ⟨3, .angemesseneGrundkosten⟩ ∧
    grundkostenGrenze ⟨2026, 1, 1⟩ ⟨2012, 6, 30⟩ none = some ⟨4, .angemesseneGrundkosten⟩ ∧
    grundkostenGrenze ⟨2026, 1, 1⟩ ⟨1996, 1, 1⟩ none = some ⟨4, .angemesseneGrundkosten⟩ ∧
    grundkostenGrenze ⟨2026, 1, 1⟩ ⟨1995, 12, 31⟩ none = some ⟨6, .einheitswert⟩ ∧
    grundkostenGrenze ⟨2026, 1, 1⟩ ⟨1995, 12, 31⟩ (some ⟨1996, 1, 1⟩) = some ⟨4, .angemesseneGrundkosten⟩ ∧
    grundkostenGrenze ⟨1996, 9, 30⟩ ⟨1996, 1, 1⟩ none = some ⟨6, .einheitswert⟩ ∧
    grundkostenGrenze ⟨1991, 9, 30⟩ ⟨1990, 1, 1⟩ none = none := by decide

example : eigenmittelGrundlageZulaessig ⟨2026, 1, 1⟩ 20 40 = some true ∧ eigenmittelGrundlageZulaessig ⟨2026, 1, 1⟩ 20 41 = some false ∧
    eigenmittelGrundlageZulaessig ⟨2026, 1, 1⟩ 19 40 = some false ∧ eigenmittelGrundlageZulaessig ⟨1996, 9, 30⟩ 20 40 = none := by decide

example : giltAlsGefoerdert false false false = false ∧ giltAlsGefoerdert false false true = true ∧
    giltAlsGefoerdert false true false = true ∧ giltAlsGefoerdert true false false = true := by decide

example : weiterEinheben true false true true true = some true ∧ weiterEinheben true false true true false = some false ∧
    weiterEinheben true false false true true = none ∧ weiterEinheben true false true false true = none ∧
    weiterEinheben false false true true true = none ∧ weiterEinheben true true true true true = none ∧
    stellplatzNichtUeberOrtsueblich true false 5000 5000 = some true ∧ stellplatzNichtUeberOrtsueblich true false 5001 5000 = some false ∧
    stellplatzNichtUeberOrtsueblich false false 5000 5000 = none ∧ stellplatzNichtUeberOrtsueblich true true 5000 5000 = none := by decide

end AustrianLawLean.TirWFG.Mietzins
