import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck
/-!
# K-SHG 2021: Kostenersatz (§§ 23 bis 26)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 23
(`LKT40018065`; davor `LKT40015162`), § 24 (`LKT40018066`; davor `LKT40015163`), § 25 (`LKT40018067`; davor `LKT40015164`), § 26
(`LKT40015165`), Anlage 1 (`LKT40020465`).

Zitate (wörtlich, Auszüge):
* **§ 23 Abs 1 (Einleitung):** „Bezieher von Dauerleistungen oder zumindest drei unmittelbar aufeinanderfolgenden Leistungen gemäß § 12
  sind zum Ersatz der für sie nach §§ 12 und 16 Abs. 1 und 2 innerhalb der letzten 36 Monate aufgewendeten Kosten verpflichtet“
* **§ 23 Abs 1 Z 1:** „sie verwertbares Vermögen während des Leistungsbezuges oder bis zum Ablauf von drei Jahren nach Ende der Leistung
  erlangen, das nicht aus eigener Erwerbstätigkeit stammt;“
* **§ 24 Abs 2 Z 4 lit b:** „gegenüber Eltern von Leistungsbeziehern für Leistungen, die der Hilfesuchende ab Vollendung des
  25. Lebensjahres erhält.“
* **§ 24 Abs 6 (Auszug):** „höchstens aber sechs Monate vor Erstattung der Anzeige“
* **§ 25 Abs 1 Satz 1 (Auszug):** „Ersatzansprüche gemäß §§ 23 Abs. 1 Z 2 und 3 sowie Abs. 2 und 24 Abs. 1, 4 und 7 können nicht mehr
  gestellt werden, wenn mehr als drei Jahre seit Ablauf des Jahres verstrichen sind, in dem eine Leistung nach § 12 erbracht wurde;“
* **§ 26 Abs 2 Satz 1:** „Ersetzbar sind nur die Kosten, die innerhalb von drei Monaten, wenn jedoch die Hilfe in einer Krankenanstalt
  geleistet wurde, innerhalb von fünf Monaten vor ihrer Geltendmachung entstanden sind.“

Weitere Zitate (§§ 24 und 25, Abs 3 bis 5):
* **§ 24 Abs 3 (Auszug):** „bindet die Behörde nur, wenn der Hilfe Suchende glaubhaft macht“
* **§ 24 Abs 5 (Auszug):** „nur insoweit bewirkt werden, als bei rechtzeitiger Leistung des Verpflichteten die Leistung nicht oder
  nicht im erbrachten Umfang gewährt worden wäre.“
* **§ 25 Abs 5 (Auszug):** „oder kein Anspruch nach § 24 Abs. 4 übergeht, im Verwaltungsweg geltend zu machen.“
* **§ 6 Abs 8 (seit 1. Mai 2023, `LKT40018058`, jetzt `LKT40019895`):** „abweichend von § 21 Abs. 1 Leistungen nach §§ 12 und 16 Abs. 1 und 2
  im Wege der Privatwirtschaftsverwaltung zuzuerkennen sind und abweichend von § 25 Abs. 5 Ersatzansprüche im Zivilrechtsweg
  geltend zu machen sind.“

## Geltungsbeginn
Vor dem 1. Jänner 2021 `none`. Für Verfahren über Leistungen, die vor 2021 bezogen wurden, gilt das Mindestsicherungsgesetz (§ 44 Abs 5).
§ 23 ist nur in der Fassung seit 1. Mai 2023 modelliert: Die Stammfassung kannte keine Begrenzung auf 36 Monate und einen Ersatz aus
sichergestelltem Vermögen. Die neue lit b des § 24 Abs 2 Z 4 gilt für ab dem 1. Mai 2023 bezogene Leistungen (Art. IV Abs. 6
LGBl. Nr. 29/2023). Zum Übergang der übrigen Änderungen der §§ 23 und 25 sagt das Gesetz nichts.

## Rechtsprechung
Siehe `KtnSHG.Fassungen` (RIS-Abkürzung „SHG Krnt 2021“). LVwG Kärnten KLVwG-1157/4/2022 (8. September 2022) betrifft § 23 Abs 1 Z 3
der Stammfassung: Zum Wort „hinreichend“ sagt es,
* KLVwG-1157/4/2022 (ECLI:AT:LVWGKA:2022:KLVwG.1157.4.2022): »Dabei ist die gleiche Grenze maßgebend wie für die Beurteilung der Hilfsbedürftigkeit«

und stützt sich auf VwGH 2009/10/0128 und 2007/10/0262. Wir lesen das auch für die geltende Fassung so (`ersatzBezieher`).

## Befunde
* **Der Verweis des § 25 Abs 1 passt seit 2023 nicht mehr zur Zählung des § 23 Abs 1 (`verjaehrung_vermoegenserwerb_nicht_genannt`):**
  Die Stammfassung hatte drei Ziffern (Sicherstellung, Vermögenserwerb, nachträglich bekannt) und § 25 nannte Z 2 und 3. Die Novelle
  strich die Sicherstellung; der Vermögenserwerb ist seither Z 1, das nachträglich Bekanntwerden Z 2, und eine Z 3 gibt es nicht. Nach
  dem Wortlaut unterliegt der Anspruch aus dem Vermögenserwerb der Dreijahresfrist nicht mehr; nach der Gegenlesart ist es ein Redaktionsversehen
  und Z 1 gemeint. Das Modell gibt dort `none`.
* **Die Haftung der Erben ist nach dem Wortlaut an das erworbene Vermögen geknüpft, auch wo der Ersatz auf nachträglich bekanntem
  Einkommen beruht (`erben_nur_einkommen_offen`):** Dann wäre die Grenze null; das Modell entscheidet nicht.

## Nicht modelliert
* Die Unterbrechung der Verjährung (§ 1497 ABGB sinngemäß) und § 25 Abs 2 (Bedachtnahme auf die Verhältnisse der
  Unterhaltspflichtigen, ohne Rechenregel).
* § 25 Abs 3 der Stammfassung (Verwertung sichergestellten Vermögens nur ohne soziale Härte).
* § 26 Abs 4 und 5 (Verfahren, Krankenanstalten).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 23 bis 26 K-SHG 2021 (Ersatz durch Bezieher, Erben, Dritte; Verzicht, Übergang, Weg; Verjährung; Ersatz an Helfer) | `ersatz_hoechstens`, `eltern_ab_25`, `verjaehrung_vermoegenserwerb_nicht_genannt`
namespace AustrianLawLean.KtnSHG.Ersatz
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnSHG.Fassungen

/-- Seit 1. Mai 2023 geltende Fassung am Tag der Leistung? -/
def neueFassung (stichtag : Datum) : Bool := fassung stichtag == some .novelle2023 || fassung stichtag == some .novelle2025

/-- § 23 Abs 1 Z 1: Ist das Vermögen während des Bezugs oder bis zum Ablauf von drei Jahren nach dessen Ende erlangt und stammt es nicht
    aus eigener Erwerbstätigkeit? (**Lesart:** Der dritte Jahrestag zählt mit.) -/
def vermoegenImZeitraum (beginn ende erlangt : Datum) (ausEigenerErwerbstaetigkeit : Bool) : Bool :=
  !ausEigenerErwerbstaetigkeit && Datum.le beginn erlangt && Datum.le erlangt (ende.plusJahre 3)

theorem zeitraum_grenze :
    vermoegenImZeitraum ⟨2024, 1, 1⟩ ⟨2024, 6, 30⟩ ⟨2027, 6, 30⟩ false = true ∧
    vermoegenImZeitraum ⟨2024, 1, 1⟩ ⟨2024, 6, 30⟩ ⟨2027, 7, 1⟩ false = false ∧
    vermoegenImZeitraum ⟨2024, 1, 1⟩ ⟨2024, 6, 30⟩ ⟨2023, 12, 31⟩ false = false ∧
    vermoegenImZeitraum ⟨2024, 1, 1⟩ ⟨2024, 6, 30⟩ ⟨2024, 3, 1⟩ true = false := by decide

/-- § 23 Abs 1 (Einleitung): Dauerleistung oder zumindest drei unmittelbar aufeinanderfolgende Leistungen. -/
def ersatzfaehigerBezug (dauerleistung : Bool) (aufeinanderfolgend : Nat) : Bool := dauerleistung || decide (3 ≤ aufeinanderfolgend)

/-- § 23 Abs 1 und 3: Ersatzbetrag des Beziehers in Cent: die in den letzten 36 Monaten aufgewendeten Kosten, soweit das erlangte oder
    nachträglich bekannte Vermögen oder Einkommen reicht; nichts bei Härte oder unverhältnismäßigem Aufwand. `vorhandenCent` ist nur
    der anrechenbare Teil, ohne Schonvermögen und ausgenommene Einkünfte (§ 8 Abs 4 bis 6, `KtnSHG.Einsatz`). Die Rückerstattung zu
    Unrecht bezogener Leistungen ist etwas anderes (§ 34 Abs 3, `KtnSHG.Verfahren.rueckerstattungPflicht`). `stichtag` bestimmt die
    Fassung; vor dem 1. Mai 2023 `none`. -/
def ersatzBezieher (stichtag : Datum) (dauerleistung : Bool) (aufeinanderfolgend kosten36Cent vorhandenCent : Nat)
    (haerteOderUnverhaeltnis : Wertung) : Option (Option Nat) :=
  if !neueFassung stichtag then none else
  if !ersatzfaehigerBezug dauerleistung aufeinanderfolgend then some (some 0) else
  match haerteOderUnverhaeltnis with
  | .ja => some (some 0)
  | .nein => some (some (min kosten36Cent vorhandenCent))
  | .offen => if min kosten36Cent vorhandenCent = 0 then some (some 0) else some none

/-- Der Ersatz übersteigt nie die Kosten und nie das Vorhandene. -/
theorem ersatz_hoechstens (t : Datum) (d : Bool) (n k v b : Nat) (w : Wertung) (h : ersatzBezieher t d n k v w = some (some b)) :
    b ≤ k ∧ b ≤ v := by
  unfold ersatzBezieher at h
  split at h
  · simp at h
  · split at h
    · simp at h; omega
    · cases w <;> simp at h
      · omega
      · omega
      · split at h <;> simp at h; omega

theorem bezug_grenze :
    ersatzBezieher ⟨2026, 1, 1⟩ false 2 100000 50000 nein = some (some 0) ∧
    ersatzBezieher ⟨2026, 1, 1⟩ false 3 100000 50000 nein = some (some 50000) ∧
    ersatzBezieher ⟨2026, 1, 1⟩ true 1 100000 200000 nein = some (some 100000) ∧
    ersatzBezieher ⟨2026, 1, 1⟩ true 1 100000 200000 offen = some none ∧
    ersatzBezieher ⟨2023, 4, 30⟩ true 1 100000 200000 nein = none := by decide

example : (50000 : Nat) ≤ 100000 ∧ (50000 : Nat) ≤ 50000 :=
  ersatz_hoechstens ⟨2026, 1, 1⟩ false 3 100000 50000 50000 nein (by decide)

/-- § 23 Abs 2 (Fassung seit 1. Mai 2023; `stichtag` wie bei `ersatzBezieher`, vorher `none`, denn die Stammfassung erfasste auch
    nicht sichergestelltes Vermögen): Haftung der Erben eines Beziehers von Dauerleistungen in Cent: höchstens der Nachlass und, „sofern für sie nicht § 24 zur
    Anwendung gelangt“ (`unter24`), höchstens der Wert des innerhalb der Frist erworbenen Vermögens; nichts bei sozialer Härte. Beruht der
    Ersatz nur auf nachträglich bekanntem Einkommen (`erworbenCent = none`), gibt das Modell ohne § 24 `some none` (offen). Ohne
    Bezug einer Dauerleistung (`dauerleistung = false`) sagt § 23 Abs 2 nichts: `some none`. -/
def haftungErben (stichtag : Datum) (dauerleistung : Bool) (kostenCent nachlassCent : Nat) (erworbenCent : Option Nat)
    (unter24 : Bool) (haerte : Wertung) : Option (Option Nat) :=
  if !neueFassung stichtag then none else
  if !dauerleistung then some none else
  let ohneHaerte := if unter24 then some (min kostenCent nachlassCent) else erworbenCent.map (fun e => min kostenCent (min e nachlassCent))
  some (match haerte with
  | .ja => some 0
  | .nein => ohneHaerte
  | .offen => if ohneHaerte = some 0 then some 0 else none)

theorem erben_grenzen (t : Datum) (d : Bool) (k n e b : Nat) (h : haftungErben t d k n (some e) false nein = some (some b)) :
    b ≤ k ∧ b ≤ e ∧ b ≤ n := by
  unfold haftungErben at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · simp at h; omega

theorem erben_nur_einkommen_offen :
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 none false nein = some none ∧
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 (some 30000) false nein = some (some 30000) ∧
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 (some 80000) false nein = some (some 50000) ∧
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 (some 80000) false ja = some (some 0) ∧
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 (some 80000) false offen = some none ∧
    haftungErben ⟨2026, 1, 1⟩ true 100000 0 (some 80000) false offen = some (some 0) ∧
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 none false offen = some none ∧
    haftungErben ⟨2023, 4, 30⟩ true 100000 50000 (some 80000) false nein = none ∧
    haftungErben ⟨2026, 1, 1⟩ false 100000 50000 (some 80000) false nein = some none ∧
    haftungErben ⟨2026, 1, 1⟩ false 100000 50000 none true ja = some none := by decide

/-- Gilt für die Erben § 24, begrenzt nur der Nachlass, nicht das erworbene Vermögen. -/
theorem erben_unter_24 :
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 (some 30000) true nein = some (some 50000) ∧
    haftungErben ⟨2026, 1, 1⟩ true 100000 50000 none true nein = some (some 50000) := by decide

example : (30000 : Nat) ≤ 100000 ∧ (30000 : Nat) ≤ 30000 ∧ (30000 : Nat) ≤ 50000 :=
  erben_grenzen ⟨2026, 1, 1⟩ true 100000 50000 30000 30000 (by decide)

/-- Der Ersatzpflichtige nach § 24 Abs 1 im Verhältnis zum Bezieher. -/
inductive Verwandtschaft where
  /-- Kind, Enkel oder Großelternteil des Beziehers. -/
  | kindEnkelGrosseltern
  /-- Elternteil des Beziehers. -/
  | eltern
  /-- Andere Person (etwa Ehegatte). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Angaben zu § 24 Abs 2. -/
structure Drittfall where
  /-- Wegen des Verhaltens des Hilfesuchenden sittlich nicht gerechtfertigt (Z 1). -/
  sittlichNichtGerechtfertigt : Wertung
  /-- Soziale Härte (Z 2). -/
  haerte : Wertung
  /-- Einmalige Leistung (Z 3). -/
  einmalig : Bool
  /-- Gesetzlicher Unterhaltsanspruch (Z 4). -/
  gesetzlicherUnterhalt : Bool
  /-- Verhältnis. -/
  verwandtschaft : Verwandtschaft
  /-- Alter des Beziehers beim Bezug, volle Monate. -/
  alterBeimBezugMonate : Nat
  /-- Selbsterhaltungsfähig (nur Stammfassung). -/
  selbsterhaltungsfaehig : Wertung
  /-- Besondere Umstände gegen die Selbsterhaltungsfähigkeit ab 25 (nur Stammfassung). -/
  besondereUmstaende : Bool

/-- § 24 Abs 2 Z 4 lit b: Eltern bei Leistungen ab der Vollendung des 25. Lebensjahres (seit 1. Mai 2023), davor ab der
    Selbsterhaltungsfähigkeit, die ab 25 vermutet wurde. -/
def elternFrei (f : Fassung) (d : Drittfall) : Wertung :=
  if f = .stamm then
    (if 300 ≤ d.alterBeimBezugMonate && !d.besondereUmstaende then ja else d.selbsterhaltungsfaehig)
  else ofBool (decide (300 ≤ d.alterBeimBezugMonate))

/-- § 24 Abs 2: Besteht **keine** Pflicht zum Kostenersatz (`ja`)? `bezugstag` = Tag der Leistung. -/
def keinErsatz (bezugstag : Datum) (d : Drittfall) : Option Wertung :=
  (fassung bezugstag).map (fun f =>
    oder d.sittlichNichtGerechtfertigt
      (oder d.haerte
        (oder (ofBool d.einmalig)
          (und (ofBool d.gesetzlicherUnterhalt)
            (match d.verwandtschaft with
             | .kindEnkelGrosseltern => ja
             | .eltern => elternFrei f d
             | .andere => nein)))))

/-- Muster: Unterhaltsanspruch gegen die Mutter, sonst kein Ausschlussgrund. -/
def musterEltern (alterMonate : Nat) : Drittfall :=
  { sittlichNichtGerechtfertigt := nein, haerte := nein, einmalig := false, gesetzlicherUnterhalt := true, verwandtschaft := .eltern,
    alterBeimBezugMonate := alterMonate, selbsterhaltungsfaehig := nein, besondereUmstaende := false }

theorem eltern_ab_25 :
    keinErsatz ⟨2026, 1, 1⟩ (musterEltern 299) = some nein ∧ keinErsatz ⟨2026, 1, 1⟩ (musterEltern 300) = some ja ∧
    keinErsatz ⟨2022, 1, 1⟩ (musterEltern 300) = some ja ∧
    keinErsatz ⟨2022, 1, 1⟩ { musterEltern 300 with besondereUmstaende := true } = some nein ∧
    keinErsatz ⟨2022, 1, 1⟩ { musterEltern 240 with selbsterhaltungsfaehig := ja } = some ja ∧
    keinErsatz ⟨2026, 1, 1⟩ { musterEltern 240 with selbsterhaltungsfaehig := ja } = some nein := by decide

theorem uebrige_ausschluesse :
    keinErsatz ⟨2026, 1, 1⟩ { musterEltern 100 with verwandtschaft := .kindEnkelGrosseltern } = some ja ∧
    keinErsatz ⟨2026, 1, 1⟩ { musterEltern 100 with verwandtschaft := .andere } = some nein ∧
    keinErsatz ⟨2026, 1, 1⟩ { musterEltern 100 with verwandtschaft := .kindEnkelGrosseltern, gesetzlicherUnterhalt := false } = some nein ∧
    keinErsatz ⟨2026, 1, 1⟩ { musterEltern 100 with einmalig := true } = some ja ∧
    keinErsatz ⟨2026, 1, 1⟩ { musterEltern 100 with haerte := offen } = some offen ∧
    keinErsatz ⟨2026, 1, 1⟩ { musterEltern 100 with sittlichNichtGerechtfertigt := ja } = some ja := by decide

/-- § 24 Abs 6: Geht der Anspruch für einen Aufwand am Tag `aufwand` über? Nur, wenn er höchstens sechs Monate vor der Anzeige liegt und
    nicht nach dem Ende der Leistungserbringung. -/
def vonAnzeigeErfasst (anzeige aufwand leistungsende : Datum) : Option Bool :=
  (fassung aufwand).map (fun _ => Datum.le (DatumZurueck.monateZurueck anzeige 6) aufwand && Datum.le aufwand leistungsende)

theorem ktn_anzeige_grenze :
    vonAnzeigeErfasst ⟨2026, 9, 15⟩ ⟨2026, 3, 15⟩ ⟨2026, 12, 31⟩ = some true ∧
    vonAnzeigeErfasst ⟨2026, 9, 15⟩ ⟨2026, 3, 14⟩ ⟨2026, 12, 31⟩ = some false ∧
    vonAnzeigeErfasst ⟨2026, 9, 15⟩ ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = some false := by decide

/-- § 24 Abs 7: Ist eine beschenkte Person ersatzpflichtig? Schenkung (oder Übertragung in grobem Missverhältnis) innerhalb von drei
    Jahren vor Beginn, während oder innerhalb von drei Jahren nach der Inanspruchnahme; nichts bei Härte oder unverhältnismäßigem Aufwand
    (Abs 8). Ersetzt werden die Kosten „nach § 23“: `bezugErsatzfaehig` verlangt Dauerleistung oder drei aufeinanderfolgende Leistungen
    (`ersatzfaehigerBezug`); die Höhe (seit 1. Mai 2023 die Kosten der letzten 36 Monate) rechnet die Funktion nicht. -/
def beschenktePflichtig (beginn ende schenkung : Datum) (bezugErsatzfaehig unentgeltlichOderMissverhaeltnis : Bool)
    (haerteOderUnverhaeltnis : Wertung) : Option Wertung :=
  (fassung beginn).map (fun _ =>
    und (ofBool (bezugErsatzfaehig && unentgeltlichOderMissverhaeltnis && Datum.le (DatumZurueck.monateZurueck beginn 36) schenkung && Datum.le schenkung (ende.plusJahre 3)))
      (nicht haerteOderUnverhaeltnis))

theorem schenkung_grenzen :
    beschenktePflichtig ⟨2024, 5, 1⟩ ⟨2024, 10, 31⟩ ⟨2021, 5, 1⟩ true true nein = some ja ∧
    beschenktePflichtig ⟨2024, 5, 1⟩ ⟨2024, 10, 31⟩ ⟨2021, 4, 30⟩ true true nein = some nein ∧
    beschenktePflichtig ⟨2024, 5, 1⟩ ⟨2024, 10, 31⟩ ⟨2027, 10, 31⟩ true true nein = some ja ∧
    beschenktePflichtig ⟨2024, 5, 1⟩ ⟨2024, 10, 31⟩ ⟨2027, 11, 1⟩ true true nein = some nein ∧
    beschenktePflichtig ⟨2024, 5, 1⟩ ⟨2024, 10, 31⟩ ⟨2024, 6, 1⟩ true false nein = some nein ∧
    beschenktePflichtig ⟨2024, 5, 1⟩ ⟨2024, 10, 31⟩ ⟨2024, 6, 1⟩ true true offen = some offen ∧
    beschenktePflichtig ⟨2024, 5, 1⟩ ⟨2024, 10, 31⟩ ⟨2024, 6, 1⟩ false true nein = some nein := by decide

/-- Die Anspruchsarten des § 25 Abs 1. -/
inductive Anspruchsart where
  /-- § 23 Abs 1 Z 1 (geltende Zählung): Vermögenserwerb. -/
  | vermoegenserwerb
  /-- § 23 Abs 1 Z 2 (geltende Zählung): nachträglich bekanntes Einkommen oder Vermögen. -/
  | nachtraeglichBekannt
  /-- § 23 Abs 2: gegen Erben. -/
  | erben
  /-- § 24 Abs 1 und 4: gegen Unterhaltspflichtige und sonstige Dritte, übergegangene Ansprüche. -/
  | dritte
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Satz 1: Ist der Anspruch am Tag `geltend` noch nicht verjährt? Die Frist endet drei Jahre nach Ablauf des Jahres der
    Leistung; ob sich ein 31. Dezember an einem freien Tag verschiebt (§ 903 ABGB), rechnet das Modell beidseitig. `none` für den
    Vermögenserwerb in der geltenden Fassung (vom Verweis nicht erfasst) und vor 2021. **Lesart:** Die Fassung des § 25 richtet sich
    nach dem Tag der Leistung; eine Übergangsregel dafür fehlt. Nach der Gegenlesart (Fassung bei Geltendmachung) wäre auch für
    Leistungen vor dem 1. Mai 2023 beim Vermögenserwerb nichts angeordnet. `sichergestellt`: Der Anspruch ist nach § 8 Abs 7
    sichergestellt; in der Stammfassung verjährt er dann nicht (§ 25 Abs 1 Satz 3). Die geltende Fassung kennt die Sicherstellung
    nicht mehr, die Eingabe wirkt dort nicht. -/
def rechtzeitig (stichtag geltend : Datum) (a : Anspruchsart) (sichergestellt : Bool) : Option Wertung :=
  match fassung stichtag with
  | none => none
  | some f =>
      if sichergestellt ∧ f = .stamm then some ja
      else if a = .vermoegenserwerb ∧ f ≠ .stamm then none
      else some (rechtzeitigMitOderOhneVerschiebung ⟨stichtag.jahr + 3, 12, 31⟩ geltend)

theorem ktn_verjaehrung_grenze :
    rechtzeitig ⟨2023, 6, 1⟩ ⟨2026, 12, 31⟩ .nachtraeglichBekannt false = some ja ∧
    rechtzeitig ⟨2023, 6, 1⟩ ⟨2027, 1, 1⟩ .nachtraeglichBekannt false = some nein ∧
    rechtzeitig ⟨2023, 6, 1⟩ ⟨2027, 1, 1⟩ .dritte false = some nein := by decide +kernel

/-- In der Stammfassung verjährt ein sichergestellter Anspruch nicht; nach der Novelle wirkt die Sicherstellung nicht mehr. -/
theorem sichergestellt_nicht_verjaehrt :
    rechtzeitig ⟨2022, 6, 1⟩ ⟨2040, 1, 2⟩ .dritte true = some ja ∧ rechtzeitig ⟨2022, 6, 1⟩ ⟨2026, 1, 2⟩ .dritte false = some nein ∧
    rechtzeitig ⟨2023, 6, 1⟩ ⟨2027, 1, 2⟩ .dritte true = some nein := by decide +kernel

/-- § 25 Abs 1 Satz 1 zweiter Halbsatz: Wurde Vermögen verschenkt oder ohne entsprechende Gegenleistung übertragen, endet die Frist drei
    Jahre danach (§ 24 Abs 7). `leistung` = Tag der Leistung (bestimmt wie bei `rechtzeitig` die Fassung; die Schenkung kann bis drei
    Jahre vor Beginn und damit vor 2021 liegen). `none` bei Leistung vor 2021. -/
def rechtzeitigSchenkung (leistung schenkung geltend : Datum) : Option Wertung :=
  (fassung leistung).map (fun _ => rechtzeitigMitOderOhneVerschiebung (schenkung.plusJahre 3) geltend)

theorem verjaehrung_schenkung :
    rechtzeitigSchenkung ⟨2023, 6, 1⟩ ⟨2023, 6, 1⟩ ⟨2026, 6, 1⟩ = some ja ∧
    rechtzeitigSchenkung ⟨2023, 6, 1⟩ ⟨2023, 6, 1⟩ ⟨2026, 6, 2⟩ = some nein ∧
    rechtzeitigSchenkung ⟨2022, 1, 1⟩ ⟨2020, 6, 1⟩ ⟨2023, 6, 1⟩ = some ja ∧
    rechtzeitigSchenkung ⟨2020, 12, 31⟩ ⟨2020, 6, 1⟩ ⟨2023, 6, 1⟩ = none := by
  decide +kernel

/-- Der Vermögenserwerb ist in der Stammfassung erfasst, in der geltenden nicht. -/
theorem verjaehrung_vermoegenserwerb_nicht_genannt :
    rechtzeitig ⟨2022, 6, 1⟩ ⟨2024, 1, 2⟩ .vermoegenserwerb false = some ja ∧
    rechtzeitig ⟨2023, 5, 1⟩ ⟨2024, 1, 2⟩ .vermoegenserwerb false = none := by decide +kernel

/-- § 26 Abs 1 bis 3: Ersatz an eine Person, die so dringend helfen musste, dass die Behörde nicht vorher verständigt werden konnte: Kosten
    aus den drei (Krankenanstalt: fünf) Monaten vor der Geltendmachung, danach entstandene nur, soweit vor der Entscheidung aufgewendet,
    jeweils höchstens was der Träger selbst aufgewendet hätte. -/
def ersatzHelfer (dringend : Wertung) (krankenanstalt : Bool) (kostentag geltendmachung entscheidung : Datum) (kostenCent eigenCent : Nat) :
    Option Nat :=
  (fassung kostentag).bind (fun _ =>
    let monate := if krankenanstalt then 5 else 3
    let imZeitraum :=
      if Datum.le kostentag geltendmachung then Datum.le (DatumZurueck.monateZurueck geltendmachung monate) kostentag
      else Datum.lt kostentag entscheidung
    let betrag := if imZeitraum then min kostenCent eigenCent else 0
    match dringend with
    | .ja => some betrag
    | .nein => some 0
    | .offen => if betrag = 0 then some 0 else none)

theorem ktn_helfer_grenzen :
    ersatzHelfer ja false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 100 500 = some 100 ∧
    ersatzHelfer ja false ⟨2026, 2, 28⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 100 500 = some 0 ∧
    ersatzHelfer ja true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 100 500 = some 100 ∧
    ersatzHelfer ja false ⟨2026, 8, 31⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 900 500 = some 500 ∧
    ersatzHelfer ja false ⟨2026, 9, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 100 500 = some 0 ∧
    ersatzHelfer nein false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 100 500 = some 0 ∧
    ersatzHelfer offen false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 100 500 = none := by decide

/-- § 24 Abs 3: Bindet ein Unterhaltsverzicht die Behörde? Nur ein Verzicht im Rahmen eines gerichtlichen Vergleichs ist geregelt;
    er bindet nur, wenn glaubhaft gemacht wird, dass er nicht erfolgt ist, um einen Anspruch auf Sozialhilfe herbeizuführen oder
    zu erhöhen. „Nur, wenn“ nennt eine notwendige Bedingung: Ist es nicht glaubhaft gemacht, bindet er nicht; ist es glaubhaft gemacht,
    sagt Abs 3 nicht, ob er dann in jedem Fall bindet (`offen`). Für einen Verzicht anderer Art sagt die Bestimmung nichts (`none`). -/
def verzichtBindet (stichtag : Datum) (imGerichtlichenVergleich : Bool) (absichtFehltGlaubhaft : Wertung) : Option Wertung :=
  match fassung stichtag with
  | none => none
  | some _ => if imGerichtlichenVergleich then some (und absichtFehltGlaubhaft offen) else none

theorem verzicht_faelle :
    verzichtBindet ⟨2026, 1, 1⟩ true ja = some offen ∧ verzichtBindet ⟨2026, 1, 1⟩ true nein = some nein ∧
    verzichtBindet ⟨2026, 1, 1⟩ true offen = some offen ∧ verzichtBindet ⟨2026, 1, 1⟩ false ja = none ∧
    verzichtBindet ⟨2020, 12, 31⟩ true ja = none := by decide

/-- § 24 Abs 4 und 5: In welcher Höhe geht ein Anspruch gegen Dritte durch schriftliche Anzeige auf das Land über? Höchstens der
    Anspruch, höchstens die Aufwendungen, und nur insoweit, als bei rechtzeitiger Leistung des Dritten weniger Sozialhilfe
    gewährt worden wäre (`ersparnisCent`). `none` für Personen ohne Leistungen nach § 12, ohne schriftliche Anzeige oder vor 2021
    (die Bestimmung sagt dann nichts über eine Höhe). Die Eingaben setzen voraus, dass Anspruch, Aufwand und Ersparnis denselben
    Zeitraum und denselben Bedarf nach § 5 betreffen (§ 24 Abs 4); den Zeitraum prüft `vonAnzeigeErfasst`. -/
def uebergangsBetrag (stichtag : Datum) (bezieht12 schriftlicheAnzeige : Bool) (anspruchCent aufwandCent ersparnisCent : Nat) :
    Option Nat :=
  match fassung stichtag with
  | none => none
  | some _ => if bezieht12 && schriftlicheAnzeige then some (min anspruchCent (min aufwandCent ersparnisCent)) else none

theorem ktn_uebergang_grenzen :
    uebergangsBetrag ⟨2026, 1, 1⟩ true true 500 400 300 = some 300 ∧ uebergangsBetrag ⟨2026, 1, 1⟩ true true 200 400 300 = some 200 ∧
    uebergangsBetrag ⟨2026, 1, 1⟩ true true 500 100 300 = some 100 ∧ uebergangsBetrag ⟨2026, 1, 1⟩ true true 500 400 0 = some 0 ∧
    uebergangsBetrag ⟨2026, 1, 1⟩ true false 500 400 300 = none ∧ uebergangsBetrag ⟨2026, 1, 1⟩ false true 500 400 300 = none := by
  decide

/-- Der übergegangene Betrag übersteigt weder den Anspruch noch die Aufwendungen noch die Ersparnis. -/
theorem uebergang_deckel (s : Datum) (a b c n : Nat) (h : uebergangsBetrag s true true a b c = some n) :
    n ≤ a ∧ n ≤ b ∧ n ≤ c := by
  unfold uebergangsBetrag at h
  cases hf : fassung s with
  | none => simp [hf] at h
  | some _ =>
      simp [hf] at h
      omega

example : uebergangsBetrag ⟨2026, 1, 1⟩ true true 100000 90000 90000 = some 90000 := by decide

/-- Der Weg der Geltendmachung (§ 25 Abs 4 und 5). -/
inductive Weg where
  /-- Vereinbarung mit der Wirkung eines gerichtlichen Vergleichs. -/
  | vereinbarung
  | verwaltungsweg
  /-- Bei Leistungen an Personen nach § 6 Abs 7 (§ 6 Abs 8). -/
  | zivilrechtsweg
  deriving DecidableEq, Repr

/-- § 25 Abs 4 und 5: Ersatzansprüche nach §§ 23 und 24. Besteht eine aufrechte Vereinbarung, gilt sie; fehlt sie und geht auch
    kein Anspruch nach § 24 Abs 4 über, ist der Verwaltungsweg. Geht ein Anspruch über, sagt Abs 5 mit „oder“ nicht eindeutig,
    welcher Weg gilt: `none`. Dass eine aufrechte Vereinbarung Vorrang hat, ist eine **Lesart** des mit „oder“ gereihten Satzes. `ausAbs7`: Die Leistung ging
    an eine Person nach § 6 Abs 7; dann gilt statt des Verwaltungswegs der Zivilrechtsweg (§ 6 Abs 8). Vor dem 1. Mai 2023 gab es
    diese Ausnahme nicht (`none`). -/
def weg (stichtag : Datum) (vereinbarungAufrecht anspruchUebergegangen ausAbs7 : Bool) : Option Weg :=
  match fassung stichtag with
  | none => none
  | some f =>
      if ausAbs7 && f == .stamm then none
      else if vereinbarungAufrecht then some .vereinbarung
      else if ausAbs7 then some .zivilrechtsweg
      else if anspruchUebergegangen then none
      else some .verwaltungsweg

theorem weg_faelle :
    weg ⟨2026, 1, 1⟩ true false false = some .vereinbarung ∧ weg ⟨2026, 1, 1⟩ false false false = some .verwaltungsweg ∧
    weg ⟨2026, 1, 1⟩ false true false = none ∧ weg ⟨2020, 12, 31⟩ false false false = none ∧
    weg ⟨2026, 1, 1⟩ false false true = some .zivilrechtsweg ∧ weg ⟨2026, 1, 1⟩ false true true = some .zivilrechtsweg ∧
    weg ⟨2023, 4, 30⟩ false false true = none := by decide

end AustrianLawLean.KtnSHG.Ersatz
