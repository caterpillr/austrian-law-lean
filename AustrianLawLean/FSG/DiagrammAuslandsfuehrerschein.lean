import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.FSG.AuslaendischerFuehrerschein23
import AustrianLawLean.FSG.Geltung1
import AustrianLawLean.FSG.Lastwagen20

/-!
# Entscheidungsbaum ‚Darf ich mit meinem ausländischen Führerschein in Österreich fahren?‘

Der Baum folgt § 23 FSG (`NOR40277411`), § 1 Abs 4 (`NOR40277397`) und § 20 Abs 5 (`NOR40277410`). Ein ‚Ja‘ für Nicht-EWR-Führerscheine gibt er nur, wo auch `FSG/AuslaendischerFuehrerschein23` ja sagt
(`ausland_baum_wohnsitz`, `ausland_baum_ohne_wohnsitz`), der Zweig für Moped und Mopedauto ohne Wohnsitz folgt Abs 5 Satz 2 (`ausland_baum_moped`), der EWR-Zweig `FSG/Geltung1` und `FSG/Lastwagen20`
(`ausland_baum_ewr`). Er gilt für die Rechtslage seit dem 1. September 2026.

## Befunde

**Befund:** Ein erst nach der Begründung des Wohnsitzes erworbener Führerschein aus einem Nicht-EWR-Staat bekommt im Baum nie ein ‚Ja‘; mehr als sechs Monate später erworben heißt nein (`ausland_baum_wohnsitz`).

## Nicht modelliert

* Übersetzung und internationaler Führerschein (Abs 6), die Entziehung einer ausländischen Berechtigung (§ 30) und zwischenstaatliche Verträge: Sie stehen unter dem Bild.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 4, 20 Abs 5, 23 FSG als Entscheidungsbaum (ausländischer Führerschein) | `ausland_baum_wohnsitz`, `ausland_baum_ohne_wohnsitz`, `ausland_baum_moped`, `ausland_baum_ewr`, `ausland_jedes_blatt`, `ausland_antwort_hat_pfeil`, `ausland_wohlgeformt`

set_option autoImplicit false

namespace AustrianLawLean.FSG.DiagrammAuslandsfuehrerschein

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)
open AustrianLawLean.FSG.AuslaendischerFuehrerschein23

/-- Die Ergebnisse. -/
inductive Blatt where
  | ungueltig
  | ukraine
  | ewrJa
  | ewrNein
  | karte
  | mopedOffen
  | mopedNein
  | staatOderAlter
  | spaeterErworben
  | zuSpaet
  | jaMitWohnsitz
  | fristVorbei
  | jaOhneWohnsitz
  | einreiseVorbei
  deriving DecidableEq, Repr

/-- Die Antworten auf die Fragen. -/
structure Lage where
  gueltig : Bool
  ukraine : Bool
  ewr : Bool
  ewrPasst : Bool
  karte : Bool
  /-- Moped oder Mopedauto, und kein Wohnsitz in Österreich. -/
  moped : Bool
  /-- Mindestens Klasse AM und 15 Jahre alt. -/
  mopedBedingung : Bool
  staatUndAlter : Bool
  wohnsitz : Bool
  schonBesessen : Bool
  /-- Erst mehr als sechs Monate nach Begründung des Wohnsitzes erworben. -/
  zuSpaet : Bool
  inFrist : Bool
  inZwoelfMonaten : Bool

structure Frage where
  id : String
  text : String
  wert : Lage → Bool

inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Teilbaum zu einer Antwort. -/
def Baum.kind (ja : Bool) : Baum → Baum
  | .blatt b => .blatt b
  | .frage _ j n => if ja then j else n

/-- Den Fragen folgen bis zum Ergebnis. -/
def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => if f.wert v then auswerten v j else auswerten v n

def fragGueltig : Frage := ⟨"gueltig", "Ist Ihre Lenkberechtigung\ngültig?", Lage.gueltig⟩
def fragUkraine : Frage := ⟨"ukraine", "Ist er aus der Ukraine, und haben\nSie vorübergehenden Schutz?", Lage.ukraine⟩
def fragEwr : Frage := ⟨"ewr", "Ist er aus einem EWR-Staat\n(EU, Island, Liechtenstein,\nNorwegen)?", Lage.ewr⟩
def fragEwrPasst : Frage := ⟨"ewrpasst", "Sind Sie alt genug (B: 17), und\nbei C oder D: Wohnsitz hier\nhöchstens fünf Jahre?", Lage.ewrPasst⟩
def fragKarte : Frage := ⟨"karte", "Haben Sie eine gültige\nLegitimationskarte vom\nAußenministerium?", Lage.karte⟩
def fragMoped : Frage := ⟨"moped", "Fahren Sie Moped oder Mopedauto\nund wohnen nicht in Österreich?", Lage.moped⟩
def fragMopedBedingung : Frage := ⟨"mopedam", "Haben Sie mindestens die\nKlasse AM, und sind Sie\nmindestens 15?", Lage.mopedBedingung⟩
def fragStaat : Frage := ⟨"staat", "Ist der Staat bei einem\nStraßenverkehrsabkommen, und\nsind Sie 18 (Klasse A1: 16)?", Lage.staatUndAlter⟩
def fragWohnsitz : Frage := ⟨"wohnsitz", "Haben Sie in Österreich\neinen Wohnsitz?", Lage.wohnsitz⟩
def fragSchon : Frage := ⟨"schon", "Hatten Sie den Führerschein schon,\nals Sie hier den Wohnsitz\nbegründet haben?", Lage.schonBesessen⟩
def fragSpaet : Frage := ⟨"spaet", "Haben Sie ihn erst mehr als\n6 Monate danach erworben?", Lage.zuSpaet⟩
def fragFrist : Frage := ⟨"frist", "Sind seither höchstens 6 Monate\nvergangen (mit Verlängerung\nder Behörde: 12)?", Lage.inFrist⟩
def fragEinreise : Frage := ⟨"einreise", "Sind seit Ihrer Einreise\nhöchstens 12 Monate\nvergangen?", Lage.inZwoelfMonaten⟩

def fristTeil : Baum := .frage fragFrist (.blatt .jaMitWohnsitz) (.blatt .fristVorbei)
def spaetTeil : Baum := .frage fragSpaet (.blatt .zuSpaet) (.blatt .spaeterErworben)
def schonTeil : Baum := .frage fragSchon fristTeil spaetTeil
def einreiseTeil : Baum := .frage fragEinreise (.blatt .jaOhneWohnsitz) (.blatt .einreiseVorbei)
def wohnsitzTeil : Baum := .frage fragWohnsitz schonTeil einreiseTeil
def staatTeil : Baum := .frage fragStaat wohnsitzTeil (.blatt .staatOderAlter)
def mopedBedingungTeil : Baum := .frage fragMopedBedingung (.blatt .mopedOffen) (.blatt .mopedNein)
def mopedTeil : Baum := .frage fragMoped mopedBedingungTeil staatTeil
def karteTeil : Baum := .frage fragKarte (.blatt .karte) mopedTeil
def ewrPasstTeil : Baum := .frage fragEwrPasst (.blatt .ewrJa) (.blatt .ewrNein)
def ewrTeil : Baum := .frage fragEwr ewrPasstTeil karteTeil
def ukraineTeil : Baum := .frage fragUkraine (.blatt .ukraine) ewrTeil

def baum : Baum := .frage fragGueltig ukraineTeil (.blatt .ungueltig)

def Blatt.text : Blatt → String
  | .ungueltig => "Nein. Ohne gültige Berechtigung\ndürfen Sie nicht fahren."
  | .ukraine => "Ja, solange der\nvorübergehende Schutz dauert."
  | .ewrJa => "Ja, Sie dürfen damit fahren."
  | .ewrNein => "Nein, jedenfalls nicht\nohne Weiteres."
  | .karte => "Ja, während Ihres ganzen\nAufenthalts."
  | .mopedOffen => "Nicht sicher. Das Gesetz nennt\nnur diese Mindestbedingung."
  | .mopedNein => "Nein. Ohne Klasse AM\noder unter 15 nicht."
  | .zuSpaet => "Nein. Dafür gibt es keine\nErlaubnis."
  | .staatOderAlter => "Nein. Dafür braucht es ein\nAbkommen und das Alter."
  | .spaeterErworben => "Nicht sicher. Für später\nerworbene Führerscheine gibt\nes kein klares Ja."
  | .jaMitWohnsitz => "Ja, bis zum Ende dieser Frist."
  | .fristVorbei => "Nein. Sie brauchen den\nösterreichischen Führerschein."
  | .jaOhneWohnsitz => "Ja, bis zwölf Monate\nnach der Einreise."
  | .einreiseVorbei => "Nein. Die zwölf Monate\nsind vorbei."

/-- Ist das Ergebnis ein ‚Ja‘? -/
def Blatt.istJa : Blatt → Bool
  | .ukraine | .ewrJa | .karte | .jaMitWohnsitz | .jaOhneWohnsitz => true
  | _ => false

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten für einen Nicht-EWR-Führerschein mit Wohnsitz. -/
def lageMitWohnsitz (abkommen gueltig : Bool) (geburt : Datum) (klasseA1 : Bool) (begruendung erworben : Datum) (verlaengert : Bool) (tag : Datum) : Lage :=
  { gueltig, ukraine := false, ewr := false, ewrPasst := false, karte := false, moped := false, mopedBedingung := false,
    staatUndAlter := abkommen && Datum.vollendetAmAnfang geburt tag (mindestalterJahre klasseA1), wohnsitz := true, schonBesessen := Datum.le erworben begruendung,
    zuSpaet := Datum.lt (Datum.plusMonate begruendung 6) erworben, inFrist := Datum.le tag (letzterTag begruendung verlaengert), inZwoelfMonaten := false }

/-- Die Antworten ohne Wohnsitz. -/
def lageOhneWohnsitz (abkommen gueltig : Bool) (geburt : Datum) (klasseA1 : Bool) (eintritt tag : Datum) : Lage :=
  { gueltig, ukraine := false, ewr := false, ewrPasst := false, karte := false, moped := false, mopedBedingung := false,
    staatUndAlter := abkommen && Datum.vollendetAmAnfang geburt tag (mindestalterJahre klasseA1), wohnsitz := false, schonBesessen := false, zuSpaet := false, inFrist := false,
    inZwoelfMonaten := Datum.le tag (Datum.plusMonate eintritt 12) }

/-- **Satz:** Mit Wohnsitz sagt der Baum genau dann ‚Ja‘, wenn auch das Modell ja sagt (ab dem 1. September 2023). Später als sechs Monate nach der Begründung erworben endet er bei ‚Nein‘. -/
theorem ausland_baum_wohnsitz (abkommen gueltig : Bool) (geburt : Datum) (klasseA1 : Bool) (begruendung erworben : Datum) (verlaengert : Bool) (tag : Datum)
    (h : tag.lt ⟨2023, 9, 1⟩ = false) :
    (darfMitWohnsitz ⟨ofBool abkommen, ofBool gueltig, geburt, klasseA1, begruendung, erworben, verlaengert⟩ tag == .ja) =
      (auswerten (lageMitWohnsitz abkommen gueltig geburt klasseA1 begruendung erworben verlaengert tag) baum).istJa := by
  simp only [darfMitWohnsitz, FSG.Stichtag.seit, h, erwerbPasst, lageMitWohnsitz, baum, ukraineTeil, ewrTeil, karteTeil, mopedTeil, staatTeil, wohnsitzTeil, schonTeil, spaetTeil, fristTeil,
    auswerten, fragGueltig, fragUkraine, fragEwr, fragKarte, fragMoped, fragStaat, fragWohnsitz, fragSchon, fragSpaet, fragFrist]
  cases abkommen <;> cases gueltig <;> cases Datum.le erworben begruendung <;> cases Datum.lt (Datum.plusMonate begruendung 6) erworben <;>
    cases Datum.le tag (letzterTag begruendung verlaengert) <;> cases Datum.vollendetAmAnfang geburt tag (mindestalterJahre klasseA1) <;> rfl

/-- **Satz:** Ohne Wohnsitz ebenso, mit den zwölf Monaten ab der Einreise (andere Fahrzeuge als Moped und Mopedauto). -/
theorem ausland_baum_ohne_wohnsitz (abkommen gueltig : Bool) (geburt : Datum) (klasseA1 : Bool) (eintritt tag : Datum) (h : tag.lt ⟨2023, 9, 1⟩ = false) :
    (darfOhneWohnsitz (ofBool abkommen) (ofBool gueltig) geburt klasseA1 eintritt tag == .ja) =
      (auswerten (lageOhneWohnsitz abkommen gueltig geburt klasseA1 eintritt tag) baum).istJa := by
  simp only [darfOhneWohnsitz, FSG.Stichtag.seit, h, lageOhneWohnsitz, baum, ukraineTeil, ewrTeil, karteTeil, mopedTeil, staatTeil, wohnsitzTeil, einreiseTeil, auswerten, fragGueltig,
    fragUkraine, fragEwr, fragKarte, fragMoped, fragStaat, fragWohnsitz, fragEinreise]
  cases abkommen <;> cases gueltig <;> cases Datum.le tag (Datum.plusMonate eintritt 12) <;> cases Datum.vollendetAmAnfang geburt tag (mindestalterJahre klasseA1) <;> rfl

/-- **Satz:** Beim Moped oder Mopedauto ohne Wohnsitz endet der Baum dort, wo das Modell ist: ‚Nicht sicher‘ mit Klasse AM und 15, sonst ‚Nein‘. -/
theorem ausland_baum_moped (klasseAM : Bool) (geburt tag : Datum) (h : tag.lt ⟨2023, 9, 1⟩ = false) :
    auswerten { lageOhneWohnsitz false true geburt false ⟨2026, 1, 1⟩ tag with moped := true, mopedBedingung := klasseAM && Datum.vollendetAmAnfang geburt tag 15 } baum =
      (if mopedOhneWohnsitz klasseAM geburt tag = .offen then .mopedOffen else .mopedNein) := by
  simp only [mopedOhneWohnsitz, FSG.Stichtag.seit, h, lageOhneWohnsitz, baum, ukraineTeil, ewrTeil, karteTeil, mopedTeil, mopedBedingungTeil, auswerten, fragGueltig, fragUkraine, fragEwr,
    fragKarte, fragMoped, fragMopedBedingung]
  cases klasseAM <;> cases Datum.vollendetAmAnfang geburt tag 15 <;> rfl

/-- **Satz:** Beim EWR-Führerschein sagt der Baum genau dann ‚Ja‘, wenn § 1 Abs 4 ja sagt und bei C und D die Grenze des § 20 Abs 5 noch nicht erreicht ist. -/
theorem ausland_baum_ewr (tag : Datum) (k : FSG.Klassen.Klasse) (alter : Nat) (ausnahmen : Option FSG.Mindestalter.Ausnahmen) (ausland : Option Datum) (verlegt : Datum) :
    let ja : Bool := (FSG.Geltung1.auslandsberechtigung tag true k alter ausnahmen == .ja) &&
      (FSG.Lastwagen20.endeAuslandsberechtigung k true ausland verlegt tag).all (fun e => Datum.le tag e)
    (auswerten { lageOhneWohnsitz false true ⟨2000, 1, 1⟩ false ⟨2026, 1, 1⟩ tag with ewr := true, ewrPasst := ja } baum).istJa = ja := by
  intro ja
  simp only [lageOhneWohnsitz, baum, ukraineTeil, ewrTeil, ewrPasstTeil, auswerten, fragGueltig, fragUkraine, fragEwr, fragEwrPasst]
  cases ja <;> rfl

/-- **Satz:** Jedes Ergebnis ist erreichbar. Dazu Stichproben neben dem Baum: EWR mit B ab 17 ja, mit 16 nein; die C-Berechtigung endet fünf Jahre nach dem Wohnsitz. -/
theorem ausland_jedes_blatt :
    let l : Lage := ⟨true, false, false, false, false, false, false, false, false, false, false, false, false⟩
    [{ l with gueltig := false }, { l with ukraine := true }, { l with ewr := true, ewrPasst := true }, { l with ewr := true }, { l with karte := true },
      { l with moped := true, mopedBedingung := true }, { l with moped := true }, l,
      { l with staatUndAlter := true, wohnsitz := true }, { l with staatUndAlter := true, wohnsitz := true, zuSpaet := true },
      { l with staatUndAlter := true, wohnsitz := true, schonBesessen := true, inFrist := true }, { l with staatUndAlter := true, wohnsitz := true, schonBesessen := true },
      { l with staatUndAlter := true, inZwoelfMonaten := true }, { l with staatUndAlter := true }].map (auswerten · baum)
      = [.ungueltig, .ukraine, .ewrJa, .ewrNein, .karte, .mopedOffen, .mopedNein, .staatOderAlter, .spaeterErworben, .zuSpaet, .jaMitWohnsitz, .fristVorbei, .jaOhneWohnsitz,
          .einreiseVorbei] ∧
    FSG.Geltung1.auslandsberechtigung ⟨2026, 12, 27⟩ true .B 17 none = .ja ∧ FSG.Geltung1.auslandsberechtigung ⟨2026, 12, 27⟩ true .B 16 none = .nein ∧
    FSG.Lastwagen20.endeAuslandsberechtigung .C true none ⟨2021, 9, 1⟩ ⟨2026, 12, 27⟩ = some ⟨2026, 9, 1⟩ ∧
    ukraineMitSchutz .ja .ja .ja = .ja ∧ darfMitLegitimationskarte true .ja .ja = .ja := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .ungueltig => "b-ungueltig" | .ukraine => "b-ukraine" | .ewrJa => "b-ewrja" | .ewrNein => "b-ewrnein" | .karte => "b-karte" | .mopedOffen => "b-mopedoffen" | .mopedNein => "b-mopednein" | .staatOderAlter => "b-staat" | .zuSpaet => "b-zuspaet"
  | .spaeterErworben => "b-spaeter" | .jaMitWohnsitz => "b-ja" | .fristVorbei => "b-frist" | .jaOhneWohnsitz => "b-jaohne" | .einreiseVorbei => "b-einreise"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knotenAusland (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.AuslaendischerFuehrerschein23 `AustrianLawLean.FSG.AuslaendischerFuehrerschein23.darfMitWohnsitz, ris := risOderLeer "NOR40277411" }

def knotenEwr (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.FSG.Geltung1 `AustrianLawLean.FSG.Geltung1.auslandsberechtigung, ris := risOderLeer "NOR40277397" }

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  if id == "ewr" || id == "ewrpasst" || id == "b-ewrja" || id == "b-ewrnein" then knotenEwr id beschriftung art else knotenAusland id beschriftung art

def blaetter : List Blatt := [.ungueltig, .ukraine, .ewrJa, .ewrNein, .karte, .mopedOffen, .mopedNein, .staatOderAlter, .spaeterErworben, .zuSpaet, .jaMitWohnsitz, .fristVorbei,
  .jaOhneWohnsitz, .einreiseVorbei]

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def frageTeile : List Baum := [baum, ukraineTeil, ewrTeil, ewrPasstTeil, karteTeil, mopedTeil, mopedBedingungTeil, staatTeil, wohnsitzTeil, schonTeil, spaetTeil, fristTeil,
  einreiseTeil]

def Baum.frageKnoten : Baum → List Knoten
  | .blatt _ => []
  | .frage f _ _ => [knoten f.id f.text (if f.id == "gueltig" then .anfang else .zwischen)]

def Baum.pfeile : Baum → List Kante
  | .blatt _ => []
  | .frage f j n => [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }]

def diagramm : Diagramm where
  titel := "Darf ich mit meinem ausländischen Führerschein in Österreich fahren?"
  richtung := .obenUnten
  knoten := frageTeile.flatMap Baum.frageKnoten ++ blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := frageTeile.flatMap Baum.pfeile

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem ausland_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

theorem ausland_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gueltig"] := by decide +kernel

theorem ausland_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

theorem ausland_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.FSG.DiagrammAuslandsfuehrerschein
