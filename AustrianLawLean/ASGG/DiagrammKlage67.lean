import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.ASGG.Sozialklage67

/-!
# Entscheidungsbaum ‚Ihr Antrag auf eine Leistung wurde abgelehnt oder nicht erledigt‘

Der Baum folgt § 67 ASGG für Leistungssachen (Pension, Pflegegeld, Krankengeld, Unfallrente, Kinderbetreuungsgeld und Ähnliches), § 69 (Rückersatz)
und § 27 Abs 4 KBGG. Arbeitslosengeld, Versicherungspflicht und Beiträge gehen einen anderen Weg. Er stimmt mit `Sozialklage67` überein
(`asgg_baum_wie_modell`). Unbekannte Antworten führen zu `nachfragen`.

## Befunde

* **Befund:** Nach dem Bescheid sind es drei Monate bei Pension und Pflegegeld, sonst meist vier Wochen (`asgg_baum_wie_modell`).
* **Befund:** Ohne Bescheid zählt die Wartezeit bei manchen Leistungen erst, seit man den Bescheid verlangt hat (`asgg_baum_wie_modell`).

## Annahmen

* Die Wartezeit ist abgelaufen, wenn der letzte Tag vorbei ist. Gibt es den Bescheid nur auf Verlangen (§ 367 Abs 1 ASVG), zählt sie ab dem
  Verlangen.

## Nicht modelliert

* Ersatzansprüche der Sozialhilfe (§ 70 ASGG) und die Fälle des § 68 ASGG; die Frist des AMS- oder Beitragsbescheides.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67 ASGG als Entscheidungsbaum | `asgg_baum_wie_modell`, `asgg_baum_jedes_blatt`, `asgg_baum_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.ASGG.DiagrammKlage67

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.ASGG.Sozialklage67 (Leistungsgruppe Gegenstand ziffer klagefrist klageErlaubt musterAlleGegenstaende)

/-- Die Ergebnisse. `nachfragen` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt where
  | andererWeg
  | dreiMonate
  | vierWochen
  | fristOffen
  | saeumnisklage
  | kbgBeraten
  | warten
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man über den Antrag weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  andereSache : Wertung
  bescheid : Wertung
  rehabilitationsgeld : Wertung
  pensionOderPflegegeld : Wertung
  rueckforderung : Wertung
  kinderbetreuungsgeld : Wertung
  sechsMonateUndAllesGeklaert : Wertung
  krankenversicherung : Wertung
  dreiMonateVorbei : Wertung
  sechsMonateVorbei : Wertung

structure Frage where
  id : String
  text : String
  wert : Lage → Wertung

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
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .nachfragen

def fragAndere : Frage := ⟨"andere", "Geht es um Arbeitslosengeld,\nVersicherungspflicht\noder Beiträge?", Lage.andereSache⟩
def fragBescheid : Frage := ⟨"bescheid", "Haben Sie schon einen Bescheid\nder Versicherung?", Lage.bescheid⟩
def fragRehab : Frage := ⟨"rehab", "Geht es um\nRehabilitationsgeld?", Lage.rehabilitationsgeld⟩
def fragPension : Frage := ⟨"pension", "Geht es um eine Pension\noder um Pflegegeld?", Lage.pensionOderPflegegeld⟩
def fragRueck : Frage := ⟨"rueck", "Sollen Sie Geld\nzurückzahlen?", Lage.rueckforderung⟩
def fragKbg : Frage := ⟨"kbg", "Geht es um\nKinderbetreuungsgeld?", Lage.kinderbetreuungsgeld⟩
def fragKbgFertig : Frage := ⟨"kbgfertig", "Sind sechs Monate seit dem\nAntrag vorbei und alle Unterlagen\nund Vorfragen erledigt?", Lage.sechsMonateUndAllesGeklaert⟩
def fragKranken : Frage := ⟨"kranken", "Geht es um eine Leistung\nder Krankenversicherung?\n(z. B. Krankengeld)", Lage.krankenversicherung⟩
def fragDrei : Frage := ⟨"drei", "Sind drei Monate vorbei?\n(Krankengeld: seit Sie den\nBescheid verlangt haben)", Lage.dreiMonateVorbei⟩
def fragSechs : Frage := ⟨"sechs", "Sind sechs Monate vorbei?\n(Gibt es den Bescheid nur auf\nVerlangen: seit dem Verlangen,\nsonst seit dem Antrag)", Lage.sechsMonateVorbei⟩

def baum : Baum :=
  .frage fragAndere (.blatt .andererWeg)
    (.frage fragBescheid
      (.frage fragRehab (.blatt .fristOffen) (.frage fragPension (.blatt .dreiMonate) (.blatt .vierWochen)))
      (.frage fragRueck (.blatt .warten)
        (.frage fragKbg
          (.frage fragKbgFertig (.blatt .kbgBeraten) (.blatt .warten))
          (.frage fragKranken
            (.frage fragDrei (.blatt .saeumnisklage) (.blatt .warten))
            (.frage fragSechs (.blatt .saeumnisklage) (.blatt .warten))))))

def Blatt.text : Blatt → String
  | .andererWeg => "Nicht dieses Gericht.\nBeim AMS: Beschwerde an das\nBundesverwaltungsgericht. Weg und\nFrist stehen im Bescheid."
  | .dreiMonate => "Klage beim Arbeits- und\nSozialgericht oder bei der\nVersicherung: binnen 3 Monaten\nab Zustellung."
  | .vierWochen => "Klage beim Arbeits- und\nSozialgericht oder bei der\nVersicherung: binnen 4 Wochen\nab Zustellung."
  | .fristOffen => "Ob 4 Wochen oder 3 Monate,\nist nicht geklärt. Klagen Sie\nsicherheitshalber binnen 4 Wochen."
  | .saeumnisklage => "Sie können jetzt klagen,\nauch ohne Bescheid\n(Säumnisklage)."
  | .kbgBeraten => "Vielleicht schon.\nLassen Sie sich vor der\nKlage beraten."
  | .warten => "Noch nicht klagen.\nWarten Sie auf den Bescheid\noder die Zeit ab."
  | .nachfragen => "Fragen Sie nach,\nbevor Sie entscheiden."

/-! ## Vergleich mit dem Modell -/

/-- Ein Fall: Gegenstand des Modells, Bescheid, Fristgruppe und die Zeiten. -/
structure Fall where
  gegenstand : Gegenstand
  gruppe : Leistungsgruppe
  bescheid : Bool
  krankenversicherung : Bool
  dreiMonate : Bool
  sechsMonate : Bool
  unterlagenUndVorfragen : Bool

/-- Die Antworten zu einem Fall. -/
def lageZu (f : Fall) : Lage :=
  ⟨.ofBool (ziffer f.gegenstand).isNone, .ofBool f.bescheid, .ofBool (f.gruppe == .rehabilitationsgeld),
    .ofBool (f.gruppe == .pension || f.gruppe == .pflegegeld),
    .ofBool (f.gegenstand == .rueckersatz || f.gegenstand == .kostenersatzVersicherter),
    .ofBool (f.gegenstand == .kinderbetreuungsgeld || f.gegenstand == .beihilfeKbg),
    .ofBool (f.sechsMonate && f.unterlagenUndVorfragen), .ofBool f.krankenversicherung, .ofBool f.dreiMonate, .ofBool f.sechsMonate⟩

/-- Das Ergebnis nach `Sozialklage67`: mit Bescheid die Klagefrist, ohne Bescheid `klageErlaubt` mit der passenden Wartezeit; beim
    Kinderbetreuungsgeld mit der Entscheidungsreife nach § 27 Abs 4 KBGG. -/
def nachModell (f : Fall) : Blatt :=
  if klageErlaubt f.gegenstand true .nein = .nein then .andererWeg
  else if f.bescheid then
    match klagefrist f.gruppe with
    | .monate _ => .dreiMonate
    | .wochen _ => .vierWochen
    | .vierWochenOderDreiMonate => .fristOffen
  else
    let kbg := f.gegenstand == .kinderbetreuungsgeld || f.gegenstand == .beihilfeKbg
    let saeumnis := Wertung.ofBool (if kbg then f.sechsMonate else if f.krankenversicherung then f.dreiMonate else f.sechsMonate)
    let reife := AustrianLawLean.KBGG.WahlLeistungsart.entscheidungsreif ⟨f.unterlagenUndVorfragen, f.unterlagenUndVorfragen, false, false⟩
    match klageErlaubt f.gegenstand false saeumnis reife with
    | .ja => .saeumnisklage
    | .nein => .warten
    | .offen => if kbg then .kbgBeraten else .nachfragen

/-- **Satz:** Der Baum antwortet für jeden Gegenstand (außer dem Ersatzanspruch der Sozialhilfe) wie das Modell. -/
theorem asgg_baum_wie_modell (g : Gegenstand) (r : Leistungsgruppe) (b k d s u : Bool) (h : g ≠ .sozialhilfeErsatz) :
    auswerten (lageZu ⟨g, r, b, k, d, s, u⟩) baum = nachModell ⟨g, r, b, k, d, s, u⟩ := by
  cases g <;> first
    | exact absurd rfl h
    | (cases r <;> cases b <;> cases k <;> cases d <;> cases s <;> cases u <;> rfl)

/-- **Satz:** Beim Ersatzanspruch der Sozialhilfe ohne Bescheid bleibt nach dem Modell nur das Nachfragen. -/
theorem asgg_baum_sozialhilfe : nachModell ⟨.sozialhilfeErsatz, .sonstige, false, false, false, true, false⟩ = .nachfragen := by
  decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem asgg_baum_jedes_blatt :
    [lageZu ⟨.arbeitslosengeld, .sonstige, true, false, false, false, false⟩,
      lageZu ⟨.leistungsanspruch, .pflegegeld, true, false, false, false, false⟩,
      lageZu ⟨.leistungsanspruch, .sonstige, true, false, false, false, false⟩,
      lageZu ⟨.leistungsanspruch, .rehabilitationsgeld, true, false, false, false, false⟩,
      lageZu ⟨.leistungsanspruch, .sonstige, false, true, true, false, false⟩,
      lageZu ⟨.kinderbetreuungsgeld, .sonstige, false, false, false, true, true⟩,
      lageZu ⟨.leistungsanspruch, .sonstige, false, true, false, false, false⟩,
      ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.andererWeg, .dreiMonate, .vierWochen, .fristOffen, .saeumnisklage, .kbgBeraten, .warten, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .andererWeg => "b-anderer" | .dreiMonate => "b-drei" | .vierWochen => "b-vier" | .fristOffen => "b-offen" | .saeumnisklage => "b-saeumnis"
  | .kbgBeraten => "b-kbg" | .warten => "b-warten" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.ASGG.Sozialklage67 `AustrianLawLean.ASGG.Sozialklage67.klageRechtzeitig,
    ris := risOderLeer "NOR40150743" }

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.andererWeg, .dreiMonate, .vierWochen, .fristOffen, .saeumnisklage, .kbgBeraten, .warten]

def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++ j.kanten ++ n.kanten

def diagramm : Diagramm where
  titel := "Ihr Antrag auf eine Leistung wurde abgelehnt oder nicht erledigt: was nun?\nUnsicher bei einer Frage? Nachfragen, bevor Sie entscheiden."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "andere" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem asgg_baum_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage, ob es um eine andere Sache geht. -/
theorem asgg_baum_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["andere"] := by decide +kernel

/-- **Satz:** Höchstens siebzehn Kästchen. -/
theorem asgg_baum_klein : diagramm.knoten.length ≤ 17 := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem asgg_baum_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem asgg_baum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.ASGG.DiagrammKlage67
