import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.AZG.Ueberstunden7

/-!
# Entscheidungsbaum ‚Muss ich heute länger arbeiten?‘

Der Baum folgt §§ 1, 6, 7 und 9 AZG. Er nimmt an, dass es um Überstunden bei erhöhtem Arbeitsbedarf oder um Vor- und Abschlussarbeiten
geht (§§ 7 und 8 AZG). Die Fragen nach dem Vertrag und den persönlichen Gründen stimmen mit `Ueberstunden7.pflicht` überein
(`azg_baum_wie_modell`). Unbekannte Antworten führen zu `nachfragen`.

## Befunde

* **Befund:** Über zehn Stunden am Tag oder 50 in der Woche darf man ohne Begründung ablehnen (`azg_baum_wie_modell`).
* **Befund:** Ein persönlicher Grund führt nicht zu ‚nein‘, sondern zur Abwägung.

## Nicht modelliert

* Ob die Überstunden sonst zulässig sind (20 je Woche, Schnitt 48 Stunden, erhöhter Bedarf): Das sagt nur das Kästchen am Ende.
* Sonderregeln für Branchen (§§ 13 bis 19 AZG), Jugendliche und Lehrlinge unter 18, Mutterschutz und Teilzeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 6, 7, 9 AZG als Entscheidungsbaum | `azg_baum_wie_modell`, `azg_baum_jedes_blatt`, `azg_baum_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.AZG.DiagrammUeberstunden

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. `nachfragen` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt where
  | anderesRecht
  | nurAusnahmen
  | darfAblehnen
  | keinePflicht
  | abwaegen
  | pflicht
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man über den Arbeitstag weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  azg : Wertung
  ueberGrenze : Wertung
  ueberSchwelle : Wertung
  vereinbart : Wertung
  grund : Wertung

structure Frage where
  id : String
  text : String
  wert : Lage → Wertung
  /-- Bestimmung im RIS. -/
  nor : String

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

def fragAzg : Frage := ⟨"azg", "Gilt für Sie das Arbeitszeitgesetz?\n(Ab 18 Jahren. Nicht z. B. bei Landarbeit,\nim Haushalt oder mit freier Einteilung\nals leitende Person.)", Lage.azg, "NOR40243238"⟩
def fragGrenze : Frage := ⟨"grenze", "Wären es heute mehr als 12 Stunden\noder diese Woche mehr als 60?", Lage.ueberGrenze, "NOR40206201"⟩
def fragSchwelle : Frage := ⟨"schwelle", "Wären es heute mehr als 10 Stunden\noder diese Woche mehr als 50?", Lage.ueberSchwelle, "NOR40206200"⟩
def fragVereinbart : Frage := ⟨"vereinbart", "Sind Sie zu Überstunden verpflichtet\n(Vertrag, Kollektivvertrag,\nBetriebsvereinbarung) oder ist im\nBetrieb ein Notfall?", Lage.vereinbart, "NOR40090336"⟩
def fragGrund : Frage := ⟨"grund", "Haben Sie einen wichtigen\npersönlichen Grund?\n(z. B. Kind abholen, Arzttermin)", Lage.grund, "NOR40090336"⟩

def baum : Baum :=
  .frage fragAzg
    (.frage fragGrenze (.blatt .nurAusnahmen)
      (.frage fragSchwelle (.blatt .darfAblehnen)
        (.frage fragVereinbart
          (.frage fragGrund (.blatt .abwaegen) (.blatt .pflicht))
          (.blatt .keinePflicht))))
    (.blatt .anderesRecht)

def Blatt.text : Blatt → String
  | .anderesRecht => "Offen.\nFür Sie gelten andere Regeln."
  | .nurAusnahmen => "Meist ist das nicht erlaubt.\nAusnahmen gibt es. Fragen Sie\nBetriebsrat oder Arbeiterkammer."
  | .darfAblehnen => "Nein. Sie dürfen die Überstunden\nohne Grund ablehnen. Wer deshalb\nkündigt: binnen zwei Wochen klagen."
  | .keinePflicht => "Nein, Sie müssen nicht.\nSchauen Sie vorher in Vertrag\nund Kollektivvertrag."
  | .abwaegen => "Offen: Abwägung.\nNennen Sie Ihren Grund.\nBei Ablehnung droht Streit."
  | .pflicht => "In der Regel ja, wenn sonst erlaubt\n(höchstens 20 Überstunden je Woche,\nim Schnitt 48 Stunden)."
  | .nachfragen => "Fragen Sie nach,\nbevor Sie entscheiden."

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten auf die Fragen bei `t` Stunden heute und `w` in der Woche. -/
def lageZu (t w : Nat) (vereinbart grund : Bool) : Lage :=
  ⟨.ja, .ofBool (decide (12 < t) || decide (60 < w)), .ofBool (decide (10 < t) || decide (50 < w)), .ofBool vereinbart, .ofBool grund⟩

/-- Ergebnis nach dem Modell `Ueberstunden7`: Ein persönlicher Grund ist offen (Abwägung). -/
def nachModell (t w : Nat) (vereinbart grund : Bool) : Blatt :=
  if 12 < t ∨ 60 < w then .nurAusnahmen
  else match Ueberstunden7.ablehnung ⟨2026, 1, 1⟩ true t w with
    | .ohneGrund => .darfAblehnen
    | _ => match Ueberstunden7.pflicht ⟨2026, 1, 1⟩ true t w .ja (if grund then .offen else .nein) (.ofBool vereinbart) .nein false with
      | .ja => .pflicht
      | .nein => .keinePflicht
      | .offen => .abwaegen

/-- **Satz:** Der Baum antwortet für jede Stundenzahl wie das Modell. -/
theorem azg_baum_wie_modell (t w : Nat) (v g : Bool) : auswerten (lageZu t w v g) baum = nachModell t w v g := by
  have h : Grundlagen.Datum.lt ⟨2026, 1, 1⟩ Geltungsbereich1.reformTag = false := by decide
  by_cases h1 : 12 < t <;> by_cases h2 : 60 < w <;> by_cases h3 : 10 < t <;> by_cases h4 : 50 < w <;> cases v <;> cases g <;>
    simp [lageZu, nachModell, baum, auswerten, fragAzg, fragGrenze, fragSchwelle, fragVereinbart, fragGrund, Ueberstunden7.ablehnung,
      Ueberstunden7.pflicht, Ueberstunden7.heranziehungZulaessig, Wertung.ofBool, Wertung.und, Wertung.oder, Wertung.nicht, h, h1, h2, h3, h4]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem azg_baum_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein⟩ : Lage), lageZu 13 40 true false, lageZu 11 40 true false, lageZu 9 41 false false,
      lageZu 9 41 true true, lageZu 9 41 true false, ⟨.offen, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.anderesRecht, .nurAusnahmen, .darfAblehnen, .keinePflicht, .abwaegen, .pflicht, .nachfragen] := by
  decide +kernel

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .anderesRecht => "b-anderes" | .nurAusnahmen => "b-ausnahmen" | .darfAblehnen => "b-ablehnen" | .keinePflicht => "b-keinepflicht"
  | .abwaegen => "b-abwaegen" | .pflicht => "b-pflicht" | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.AZG.Ueberstunden7 `AustrianLawLean.AZG.Ueberstunden7.pflicht, ris := risOderLeer nor }

def Blatt.nor : Blatt → String
  | .anderesRecht => "NOR40243238"
  | .nurAusnahmen => "NOR40206201"
  | .darfAblehnen => "NOR40206200"
  | _ => "NOR40090336"

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.anderesRecht, .nurAusnahmen, .darfAblehnen, .keinePflicht, .abwaegen, .pflicht]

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
  titel := "Muss ich heute länger arbeiten? Wann darf ich Überstunden ablehnen?\nUnsicher bei einer Frage? Nachfragen, bevor Sie entscheiden."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "azg" then .anfang else .zwischen) f.nor) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem azg_baum_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Frage nach dem Arbeitszeitgesetz. -/
theorem azg_baum_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["azg"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem azg_baum_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem azg_baum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.AZG.DiagrammUeberstunden
