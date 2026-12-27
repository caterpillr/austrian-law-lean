import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Feuerwehrgesetz 2015: vorbeugender Brandschutz (§§ 7 bis 13)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (Gesetzesnummer 20001094), Gesamtfassung abgerufen am 27. Dezember 2026. Dokumente:
§ 7 `LNO40015084`, § 8 `LNO40015085`, § 9 `LNO40024590`, § 10 `LNO40015087`, § 11 `LNO40015088`, § 12 `LNO40015089`,
§ 13 `LNO40015090`. Frühere Fassung des § 9: `LNO40015086` (bis 21. August 2017).

## Geltungsbeginn

§§ 7, 8 und 10 bis 13 seit 1. Jänner 2016 (§ 88 Abs 1; die Fassung vom 2. Jänner 2016 hat dieselben Dokumente). § 9 in der
geltenden Fassung seit 22. August 2017. Jede Funktion nimmt den Tag der Handlung und gibt davor `none`; das NÖ
Feuerwehrgesetz LGBl. 4400 und die erste Fassung des § 9 (dort auch Überwachung, Nachkontrolle und Tageslicht) sind nicht
modelliert.

**§ 9 Abs 1 NÖ FG 2015:** „Das punktuelle und flächenhafte Verbrennen im Freien ist verboten .“
**§ 10 Abs 1 NÖ FG 2015 (Auszug):** „Im Freien dürfen leicht entzündliche oder schwer löschbare Materialien außerhalb von
Behältnissen nur dann gelagert werden, wenn 1. die Lagerfläche 10 m² nicht übersteigt, …“
**§ 11 Abs 4 NÖ FG 2015 (Auszug):** „… wenn in dem Bauwerk Flüssiggas in einem oder mehreren Behältern mit insgesamt mehr
als 3 kg Gesamtfüllgewicht gelagert sind.“
**§ 13 Abs 3 NÖ FG 2015 (Auszug):** „… die eine mindestens 16-stündige Ausbildung auf dem Gebiet des Brandschutzes nach den
Richtlinien der Feuerwehrverbände oder Brandverhütungsstellen …“

## Lesarten

* **§ 10 Abs 1:** Z 1 und Z 2 sind Alternativen (bis 10 m² ohne weitere Voraussetzung, darüber nur mit lit a bis g); lit g
  greift nur für Materialien, die durch Funkenflug oder Wärmestrahlung in Brand geraten können.
* **§ 10 Abs 2 Satz 3 (Erntegüter):** Das Modell prüft nur die Abstände des Abs 2. Ob daneben auch Abs 1 gilt (Stroh ist
  leicht entzündlich), sagt der Text nicht; `lagerungZulaessig` gibt für Erntegüter deshalb `none`, `erntegutAbstaende`
  sagt über Abs 1 nichts.

## Nicht modelliert

* § 6 (allgemeine Sorgfaltspflicht), § 8 Abs 2 und § 10 Abs 4 und § 11 Abs 6 (Verordnungen über die Materialien): Die
  Eigenschaft eines Materials ist Eingabe.
* § 9 Abs 3 (Verordnung über Sicherheitsvorkehrungen); die Ausnahmen des Bundesluftreinhaltegesetzes (§ 9 Abs 2 Z 3): ob
  sie greifen, ist Eingabe.
* § 10 Abs 2 Sätze 1 und 2 (Freistreifen, Selbstentzündung) und § 10 Abs 3 (Behebungsbescheid); § 11 Abs 1 (unbestimmt),
  Abs 2 (Selbstentzündung) und die Zugänglichkeit der Dachbodenteile (Abs 3 letzter Satz).
* § 13 Abs 5 (Verständigung).

@nicht-modelliert 20001094/p8/abs2: Verordnung über die Materialeigenschaften; die Eigenschaft ist Eingabe.
@nicht-modelliert 20001094/p9/abs3: Verordnung über die Sicherheitsvorkehrungen.
@nicht-modelliert 20001094/p10/abs2/satz1-2: Freistreifen auf Holzlagerplätzen und Vermeiden der Selbstentzündung, ohne Maß.
@nicht-modelliert 20001094/p10/abs3: Behebungsbescheid bei Mängeln; das Nichtbefolgen in `NOeFwG.Strafen`.
@nicht-modelliert 20001094/p10/abs4: Verordnung über die Materialien; die Eigenschaft ist Eingabe.
@nicht-modelliert 20001094/p11/abs1: Lagerverbot nach unbestimmtem ‚unüblichen Ausmaß‘ und ‚wesentlich‘; keine Rechengröße.
@nicht-modelliert 20001094/p11/abs2: Selbstentzündung vermeiden, ohne Maß.
@nicht-modelliert 20001094/p11/abs6: Verordnung über die Materialien; die Eigenschaft ist Eingabe.
@nicht-modelliert 20001094/p13/abs5: Verständigung über die Bestellung, ohne Rechtsfolge im Modell.

## Rechtsprechung

Abfrage ‚NÖ Feuerwehrgesetz Verbrennen im Freien‘ im RIS am 27. Dezember 2026 (Entscheidungstexte): LVwG 1 Treffer,
LVwG-S-1770/001-2020 (ECLI:AT:LVWGNI:2020:LVwG.S.1770.001.2020). Die veröffentlichte Ausfertigung betrifft nur das
Bundesluftreinhaltegesetz; den Vorwurf nach § 7 NÖ FG 2015 hat ein anderer Richter mit Freispruch erledigt, dessen Gründe
nicht darin stehen. Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

-- Modultabelle: §§ 7 bis 13 NÖ FG 2015 (brandgefährliche Tätigkeiten, Verbrennen im Freien, Lagerung, Flüssiggas, Garagen, Brandschutzbeauftragte) | `lagerung_kleinflaeche`, `lagerung_abstand_monoton`, `ernte_abstaende_gdw`

namespace AustrianLawLean.NOeFwG.Brandverhuetung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 88 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2016, 1, 1⟩

/-- Ab diesem Tag gilt § 9 in der geltenden Fassung. -/
def verbrennenAb : Datum := ⟨2017, 8, 22⟩

/-- § 7: Wer brandgefährliche Tätigkeiten verrichtet, stellt Löschmittel bereit und achtet darauf, dass keine weitere
Brandgefahr entsteht; erforderlichenfalls lässt er überwachen. Ergebnis: erfüllt?
@key 20001094/p7 -/
def taetigkeitErfuellt (tag : Datum) (loeschmittelBereit achtsam ueberwachungNoetig ueberwacht : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (loeschmittelBereit && achtsam && (!ueberwachungNoetig || ueberwacht))

/-- Dekorationsmittel in Veranstaltungsräumen. `nichtOderSchwerBrennbar`, `schwachQualmend`, `nichtTropfend` nach der
Verordnung (Abs 2); `ungefaehrlicheMenge` ist die Wertung des Abs 1 Satz 2. -/
structure Dekoration where
  fahne : Bool
  nichtOderSchwerBrennbar : Bool
  schwachQualmend : Bool
  nichtTropfend : Bool
  ungefaehrlicheMenge : Wertung
  /-- § 8 Abs 1: in einem Raum für Veranstaltungen gemäß § 1 NÖ Veranstaltungsgesetz. -/
  veranstaltungsraum : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 1: In Veranstaltungsräumen sind Fahnen und Materialien zulässig, die alle drei Eigenschaften haben, sonst nur in
ungefährlicher Menge. Für andere Räume `none` (§ 8 Abs 1 sagt dazu nichts).
@key 20001094/p8/abs1 -/
def dekorationZulaessig (tag : Datum) (d : Dekoration) : Option Wertung :=
  if Datum.lt tag giltAb || !d.veranstaltungsraum then none else
  some (Wertung.oder (Wertung.ofBool (d.fahne || (d.nichtOderSchwerBrennbar && d.schwachQualmend && d.nichtTropfend)))
    d.ungefaehrlicheMenge)

/-- Zweck eines Feuers im Freien. -/
inductive Feuerzweck where
  /-- § 9 Abs 2 Z 1: Katastrophenbekämpfung. -/
  | katastrophe
  /-- § 9 Abs 2 Z 2: Ausbildung und Übung der Brand- und Katastrophenbekämpfung. -/
  | uebung
  /-- § 9 Abs 2 Z 3: biogene Materialien, soweit das Bundesluftreinhaltegesetz es zulässt. -/
  | biogen
  /-- Jedes andere Verbrennen. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2: Verbrennen im Freien ist verboten, außer in den drei Fällen. `blrgZulaessig` sagt, ob § 3 Abs 3 Z 2 bis 6,
Abs 4 oder 5 Bundesluftreinhaltegesetz (in der Fassung BGBl. I Nr. 58/2017, auf die § 9 verweist) das Verbrennen zulässt (nur bei
`biogen`).
@key 20001094/p9/abs1
@key 20001094/p9/abs2 -/
def verbrennenZulaessig (tag : Datum) (zweck : Feuerzweck) (blrgZulaessig : Wertung) : Option Wertung :=
  if Datum.lt tag verbrennenAb then none else
  some (match zweck with
    | .katastrophe => .ja
    | .uebung => .ja
    | .biogen => blrgZulaessig
    | .sonstiger => .nein)

/-- Eine Lagerung im Freien außerhalb von Behältnissen; Flächen in Quadratdezimetern, Abstände in Zentimetern. -/
structure Lagerung where
  flaecheDm2 : Nat
  abstandLagerungen : Nat
  abstandExplosivbetrieb : Nat
  abstandWaldGebaeudeLeitungVerkehr : Nat
  abgezaeunt : Bool
  abstandBahn : Nat
  funkengefaehrdet : Bool
  unterFlugdach : Bool
  /-- § 10 Abs 2 Satz 3: Getreide, Heu, Stroh, Flachs oder ein anderes leicht entzündliches Erntegut. -/
  erntegut : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Z 2 lit a bis g: die Voraussetzungen für Lagerflächen über 10 m². -/
def grosseLagerungErfuellt (l : Lagerung) : Bool :=
  decide (l.flaecheDm2 ≤ 100000) && decide (1000 ≤ l.abstandLagerungen) && decide (10000 ≤ l.abstandExplosivbetrieb) &&
    decide (3000 ≤ l.abstandWaldGebaeudeLeitungVerkehr) && l.abgezaeunt && decide (5000 ≤ l.abstandBahn) &&
    (!l.funkengefaehrdet || l.unterFlugdach)

/-- § 10 Abs 1: Lagerung leicht entzündlicher oder schwer löschbarer Materialien im Freien. Für Erntegüter `none`: für sie
gelten die Abstände des Abs 2 ohne Flächengrenze (`erntegutAbstaende`).
@key 20001094/p10/abs1 -/
def lagerungZulaessig (tag : Datum) (l : Lagerung) : Option Bool :=
  if Datum.lt tag giltAb || l.erntegut then none else some (decide (l.flaecheDm2 ≤ 1000) || grosseLagerungErfuellt l)

/-- Für anderes Material als Erntegut braucht es bis 10 m² keine Abstände. -/
theorem lagerung_kleinflaeche (l : Lagerung) (he : l.erntegut = false) (h : l.flaecheDm2 ≤ 1000) :
    lagerungZulaessig ⟨2026, 7, 1⟩ l = some true := by
  have hd : decide (l.flaecheDm2 ≤ 1000) = true := decide_eq_true h
  simp [lagerungZulaessig, hd, he]
  decide

/-- Größere Abstände machen eine zulässige Lagerung nie unzulässig. -/
theorem lagerung_abstand_monoton (l l' : Lagerung) (hf : l'.flaecheDm2 = l.flaecheDm2)
    (h1 : l.abstandLagerungen ≤ l'.abstandLagerungen) (h2 : l.abstandExplosivbetrieb ≤ l'.abstandExplosivbetrieb)
    (h3 : l.abstandWaldGebaeudeLeitungVerkehr ≤ l'.abstandWaldGebaeudeLeitungVerkehr)
    (h4 : l.abstandBahn ≤ l'.abstandBahn) (hz : l'.abgezaeunt = l.abgezaeunt)
    (hg : l'.funkengefaehrdet = l.funkengefaehrdet) (hu : l'.unterFlugdach = l.unterFlugdach)
    (h : grosseLagerungErfuellt l = true) : grosseLagerungErfuellt l' = true := by
  simp only [grosseLagerungErfuellt, Bool.and_eq_true, decide_eq_true_eq, hf, hz, hg, hu] at h ⊢
  obtain ⟨⟨⟨⟨⟨⟨a, b⟩, c⟩, d⟩, e⟩, f⟩, g⟩ := h
  exact ⟨⟨⟨⟨⟨⟨a, by omega⟩, by omega⟩, by omega⟩, e⟩, by omega⟩, g⟩

/-- Abstände eines Lagers leicht entzündlicher Erntegüter (Zentimeter). -/
structure Ernteabstand where
  explosivbetrieb : Nat
  bauwerk : Nat
  bahn : Nat
  waldMoorVerkehrLeitung : Nat
  deriving DecidableEq, Repr

/-- § 10 Abs 2 Satz 3 Z 1 bis 4: Mindestabstände für Getreide, Heu, Stroh, Flachs und andere leicht entzündliche Erntegüter.
@key 20001094/p10/abs2/satz3
@key 20001094/p10/abs2/z1-4 -/
def erntegutAbstaende (tag : Datum) (a : Ernteabstand) : Option Bool :=
  if Datum.lt tag giltAb then none else
  some (decide (30000 ≤ a.explosivbetrieb) && decide (10000 ≤ a.bauwerk) && decide (5000 ≤ a.bahn) &&
    decide (3000 ≤ a.waldMoorVerkehrLeitung))

/-- Die Abstände sind genau dann eingehalten, wenn jeder der vier Mindestabstände erreicht ist. -/
theorem ernte_abstaende_gdw (a : Ernteabstand) :
    erntegutAbstaende ⟨2026, 7, 1⟩ a = some true ↔
      30000 ≤ a.explosivbetrieb ∧ 10000 ≤ a.bauwerk ∧ 5000 ≤ a.bahn ∧ 3000 ≤ a.waldMoorVerkehrLeitung := by
  have hd : Datum.lt ⟨2026, 7, 1⟩ giltAb = false := by decide
  simp [erntegutAbstaende, hd, and_assoc]

/-- Nur § 11 Abs 3: Ist das Dachbodenverbot dieses Absatzes eingehalten? Keine leicht entzündlichen, zündschlagfähigen oder
schwer löschbaren Materialien, außer Erntegüter oder eine Menge ohne hohe Brandbelastung, die die Brandbekämpfung nicht
wesentlich erschwert (`geringeBrandlast`: beides zusammen). Das allgemeine Lagerverbot des § 11 Abs 1 ist nicht geprüft.
@key 20001094/p11/abs3 -/
def dachbodenAbs3Eingehalten (tag : Datum) (gefaehrlichesMaterial erntegut : Bool) (geringeBrandlast : Wertung) :
    Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.oder (Wertung.ofBool (!gefaehrlichesMaterial || erntegut)) geringeBrandlast)

/-- § 11 Abs 4: Hinweisschild beim Hauseingang, wenn mehr als 3 kg Gesamtfüllgewicht Flüssiggas gelagert sind (Gewicht in
Gramm).
@key 20001094/p11/abs4 -/
def fluessiggasSchildPflicht (tag : Datum) (gramm : Nat) : Option Bool :=
  if Datum.lt tag giltAb then none else some (decide (3000 < gramm))

/-- § 11 Abs 4 Satz 2: In mehrgeschossigen Bauwerken zusätzlich in jedem Geschoß mit Flüssiggas.
@key 20001094/p11/abs4/satz2 -/
def fluessiggasSchildGeschoss (tag : Datum) (gramm : Nat) (mehrgeschossig gasImGeschoss : Bool) : Option Bool :=
  (fluessiggasSchildPflicht tag gramm).map (fun p => p && mehrgeschossig && gasImGeschoss)

/-- § 11 Abs 5: In Garagen bis 50 m² Nutzfläche (Quadratdezimeter) darf gelagert werden, was die Brandlast nicht wesentlich
erhöht; darüber nur, was mit dem Betrieb der Fahrzeuge zusammenhängt und die Brandbekämpfung nicht wesentlich erschwert.
@key 20001094/p11/abs5 -/
def garageLagerungZulaessig (tag : Datum) (nutzflaecheDm2 : Nat) (brandlastWesentlich fahrzeugbezug : Bool)
    (bekaempfungErschwert : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (if nutzflaecheDm2 ≤ 5000 then Wertung.ofBool (!brandlastWesentlich)
    else Wertung.und (Wertung.ofBool fahrzeugbezug) (Wertung.nicht bekaempfungErschwert))

/-- § 12: Fluchtwege, Rettungswege, Stiegenhäuser, Zugänge, Zufahrten, Durchfahrten und die für den Feuerwehreinsatz
bestimmten Freiflächen sind ständig freizuhalten und erforderlichenfalls zu kennzeichnen. Ergebnis: erfüllt?
@key 20001094/p12 -/
def fluchtwegeErfuellt (tag : Datum) (staendigFrei kennzeichnungErforderlich gekennzeichnet : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else some (staendigFrei && (!kennzeichnungErforderlich || gekennzeichnet))

/-- § 13 Abs 1 lit a bis d: die Gründe, aus denen die Brandbekämpfung erschwert ist. -/
structure Betrieb where
  gefaehrdung : Bool
  hoeheAusdehnungLage : Bool
  sachen : Bool
  produktion : Bool
  /-- § 13 Abs 1: „und die deswegen einen erhöhten Brandschutz erfordern“. -/
  erhoehterBrandschutzErforderlich : Wertung
  /-- § 13 Abs 2: alle Maßnahmen sind schon nach anderen Vorschriften getroffen. -/
  alleAnderweitigGetroffen : Bool
  betriebsfeuerwehr : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 1 und 2: Muss die Geschäftsführung einen Brandschutzbeauftragten, Brandschutzplan, Brandschutzordnung,
Ausbildung in der ersten Löschhilfe und Eigenkontrollen einrichten? Nach Abs 2 entfallen nur die Maßnahmen, die schon nach
anderen Vorschriften getroffen sind; `nein` deshalb nur, wenn das alle fünf sind, sonst gilt `ja` für die übrigen.
@key 20001094/p13/abs1
@key 20001094/p13/abs2 -/
def brandschutzPflicht (tag : Datum) (b : Betrieb) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.und (Wertung.ofBool ((b.gefaehrdung || b.hoeheAusdehnungLage || b.sachen || b.produktion) &&
    !b.alleAnderweitigGetroffen)) b.erhoehterBrandschutzErforderlich)

/-- § 13 Abs 3: Als Brandschutzbeauftragte nur mit mindestens 16 Stunden Ausbildung nach den Richtlinien der
Feuerwehrverbände oder Brandverhütungsstellen oder mit einer anderen, zumindest gleichwertigen.
@key 20001094/p13/abs3 -/
def beauftragtenEignung (tag : Datum) (ausbildungStunden : Nat) (nachRichtlinien : Bool)
    (andereGleichwertig : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
  some (Wertung.oder (Wertung.ofBool (nachRichtlinien && decide (16 ≤ ausbildungStunden))) andereGleichwertig)

/-- § 13 Abs 4: Mit Betriebsfeuerwehr übernimmt deren Kommandant die Funktion.
@key 20001094/p13/abs4 -/
def kommandantIstBeauftragter (tag : Datum) (b : Betrieb) : Option Bool :=
  if Datum.lt tag giltAb then none else some b.betriebsfeuerwehr

/-! ## Beispiele -/

def beispielLager : Lagerung :=
  { flaecheDm2 := 100000, abstandLagerungen := 1000, abstandExplosivbetrieb := 10000,
    abstandWaldGebaeudeLeitungVerkehr := 3000, abgezaeunt := true, abstandBahn := 5000, funkengefaehrdet := true,
    unterFlugdach := true, erntegut := false }

example : lagerungZulaessig ⟨2026, 7, 1⟩ beispielLager = some true := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with flaecheDm2 := 100001 } = some false := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with abstandLagerungen := 999 } = some false := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with abstandExplosivbetrieb := 9999 } = some false := by
  decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with abstandWaldGebaeudeLeitungVerkehr := 2999 } = some false := by
  decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with abstandBahn := 4999 } = some false := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with abgezaeunt := false } = some false := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with unterFlugdach := false } = some false := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with unterFlugdach := false, funkengefaehrdet := false } =
    some true := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with flaecheDm2 := 1000, abgezaeunt := false } = some true :=
  lagerung_kleinflaeche _ rfl (by decide)
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with flaecheDm2 := 1001, abgezaeunt := false } = some false := by
  decide +kernel
example : lagerungZulaessig ⟨2015, 12, 31⟩ beispielLager = none := by decide +kernel
example : lagerungZulaessig ⟨2026, 7, 1⟩ { beispielLager with flaecheDm2 := 500, erntegut := true } = none := by
  decide +kernel
example : grosseLagerungErfuellt { beispielLager with abstandBahn := 6000 } = true :=
  lagerung_abstand_monoton beispielLager _ rfl (by decide) (by decide) (by decide) (by decide) rfl rfl rfl (by decide)

example : erntegutAbstaende ⟨2026, 7, 1⟩ ⟨30000, 10000, 5000, 3000⟩ = some true :=
  (ernte_abstaende_gdw _).2 (by decide)
example : erntegutAbstaende ⟨2026, 7, 1⟩ ⟨29999, 10000, 5000, 3000⟩ = some false := by decide +kernel
example : erntegutAbstaende ⟨2026, 7, 1⟩ ⟨30000, 9999, 5000, 3000⟩ = some false := by decide +kernel
example : erntegutAbstaende ⟨2026, 7, 1⟩ ⟨30000, 10000, 4999, 3000⟩ = some false := by decide +kernel
example : erntegutAbstaende ⟨2026, 7, 1⟩ ⟨30000, 10000, 5000, 2999⟩ = some false := by decide +kernel
example : erntegutAbstaende ⟨2015, 7, 1⟩ ⟨30000, 10000, 5000, 3000⟩ = none := by decide +kernel

example : taetigkeitErfuellt ⟨2026, 7, 1⟩ true true true false = some false := by decide +kernel
example : taetigkeitErfuellt ⟨2026, 7, 1⟩ true true false false = some true := by decide +kernel
example : taetigkeitErfuellt ⟨2026, 7, 1⟩ false true false false = some false := by decide +kernel
example : taetigkeitErfuellt ⟨2026, 7, 1⟩ true false false false = some false := by decide +kernel
example : taetigkeitErfuellt ⟨2015, 7, 1⟩ true true false false = none := by decide +kernel

example : dekorationZulaessig ⟨2026, 7, 1⟩ ⟨true, false, false, false, .nein, true⟩ = some .ja := by decide +kernel
example : dekorationZulaessig ⟨2026, 7, 1⟩ ⟨false, true, true, true, .nein, true⟩ = some .ja := by decide +kernel
example : dekorationZulaessig ⟨2026, 7, 1⟩ ⟨false, false, true, true, .nein, true⟩ = some .nein := by decide +kernel
example : dekorationZulaessig ⟨2026, 7, 1⟩ ⟨false, true, false, true, .nein, true⟩ = some .nein := by decide +kernel
example : dekorationZulaessig ⟨2026, 7, 1⟩ ⟨false, true, true, false, .offen, true⟩ = some .offen := by decide +kernel
example : dekorationZulaessig ⟨2026, 7, 1⟩ ⟨false, false, false, false, .nein, false⟩ = none := by decide +kernel
example : dekorationZulaessig ⟨2015, 7, 1⟩ ⟨true, true, true, true, .ja, true⟩ = none := by decide +kernel

example : verbrennenZulaessig ⟨2026, 7, 1⟩ .sonstiger .ja = some .nein := by decide +kernel
example : verbrennenZulaessig ⟨2026, 7, 1⟩ .biogen .offen = some .offen := by decide +kernel
example : verbrennenZulaessig ⟨2026, 7, 1⟩ .katastrophe .nein = some .ja := by decide +kernel
example : verbrennenZulaessig ⟨2017, 8, 22⟩ .uebung .nein = some .ja := by decide +kernel
example : verbrennenZulaessig ⟨2017, 8, 21⟩ .uebung .nein = none := by decide +kernel

example : dachbodenAbs3Eingehalten ⟨2026, 7, 1⟩ true false .nein = some .nein := by decide +kernel
example : dachbodenAbs3Eingehalten ⟨2026, 7, 1⟩ true true .nein = some .ja := by decide +kernel
example : dachbodenAbs3Eingehalten ⟨2026, 7, 1⟩ false false .nein = some .ja := by decide +kernel
example : dachbodenAbs3Eingehalten ⟨2026, 7, 1⟩ true false .offen = some .offen := by decide +kernel
example : fluessiggasSchildPflicht ⟨2026, 7, 1⟩ 3000 = some false := by decide +kernel
example : fluessiggasSchildPflicht ⟨2026, 7, 1⟩ 3001 = some true := by decide +kernel
example : fluessiggasSchildGeschoss ⟨2026, 7, 1⟩ 5000 true true = some true := by decide +kernel
example : fluessiggasSchildGeschoss ⟨2026, 7, 1⟩ 5000 false true = some false := by decide +kernel
example : fluessiggasSchildGeschoss ⟨2026, 7, 1⟩ 5000 true false = some false := by decide +kernel
example : garageLagerungZulaessig ⟨2026, 7, 1⟩ 5000 false false .ja = some .ja := by decide +kernel
example : garageLagerungZulaessig ⟨2026, 7, 1⟩ 5000 true true .nein = some .nein := by decide +kernel
example : garageLagerungZulaessig ⟨2026, 7, 1⟩ 5001 true true .nein = some .ja := by decide +kernel
example : garageLagerungZulaessig ⟨2026, 7, 1⟩ 5001 false false .nein = some .nein := by decide +kernel
example : garageLagerungZulaessig ⟨2026, 7, 1⟩ 5001 false true .offen = some .offen := by decide +kernel

example : fluchtwegeErfuellt ⟨2026, 7, 1⟩ false false false = some false := by decide +kernel
example : fluchtwegeErfuellt ⟨2026, 7, 1⟩ true true false = some false := by decide +kernel
example : fluchtwegeErfuellt ⟨2026, 7, 1⟩ true false false = some true := by decide +kernel
example : fluchtwegeErfuellt ⟨2015, 7, 1⟩ true false false = none := by decide +kernel

def beispielBetrieb : Betrieb := ⟨true, false, false, false, .ja, false, false⟩

example : brandschutzPflicht ⟨2026, 7, 1⟩ beispielBetrieb = some .ja := by decide +kernel
example : brandschutzPflicht ⟨2026, 7, 1⟩ { beispielBetrieb with gefaehrdung := false } = some .nein := by decide +kernel
example : brandschutzPflicht ⟨2026, 7, 1⟩ { beispielBetrieb with alleAnderweitigGetroffen := true } = some .nein := by
  decide +kernel
example : brandschutzPflicht ⟨2026, 7, 1⟩ { beispielBetrieb with erhoehterBrandschutzErforderlich := .nein } =
    some .nein := by decide +kernel
example : brandschutzPflicht ⟨2026, 7, 1⟩ ⟨false, true, false, false, .ja, false, false⟩ = some .ja := by decide +kernel
example : brandschutzPflicht ⟨2026, 7, 1⟩ ⟨false, false, true, false, .ja, false, false⟩ = some .ja := by decide +kernel
example : brandschutzPflicht ⟨2026, 7, 1⟩ ⟨false, false, false, true, .ja, false, false⟩ = some .ja := by decide +kernel
example : beauftragtenEignung ⟨2026, 7, 1⟩ 16 true .nein = some .ja := by decide +kernel
example : beauftragtenEignung ⟨2026, 7, 1⟩ 15 true .nein = some .nein := by decide +kernel
example : beauftragtenEignung ⟨2026, 7, 1⟩ 16 false .nein = some .nein := by decide +kernel
example : kommandantIstBeauftragter ⟨2026, 7, 1⟩ { beispielBetrieb with betriebsfeuerwehr := true } = some true := by
  decide +kernel

end AustrianLawLean.NOeFwG.Brandverhuetung
