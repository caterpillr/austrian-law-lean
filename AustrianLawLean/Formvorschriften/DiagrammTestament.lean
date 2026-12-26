import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Formvorschriften.Uebersicht
import AustrianLawLean.ABGB.Testierfaehigkeit

/-!
# Entscheidungsbaum ‚Hat mein Testament die nötige Form?‘

Der Baum auf der Seite ‚Formvorschriften‘ ist ein Wert: Fragen mit ‚ja‘ und ‚nein‘ und Blätter mit einem Ergebnis. Aus dem Wert
entstehen die Auswertung (`auswerten`) und die Zeichnung (`diagramm`). Zuerst wird das Alter gefragt, dann die Form. Jeder Weg
stimmt mit `ABGB.TestamentForm` und `ABGB.Testierfaehigkeit` überein (`baum_wie_gesetz`, `minderjaehrige_nur_vor_notar`). Der Baum
setzt voraus, dass die Person schreiben und lesen kann und dass die Zeugen geeignet sind; er prüft nicht, ob sie testierfähig ist
und ob der Inhalt zulässig ist.

## Befunde

* **Befund:** Wer noch nicht 18 ist, bekommt nie ‚Form erfüllt‘ (`baum_wie_gesetz`, `minderjaehrige_nur_vor_notar`).
* **Befund:** Fehlt den Zeugen der Zusatz ‚als Zeuge‘, ist die Form nicht erfüllt (`zeugen_ohne_zusatz_reichen_nicht`).
* **Befund:** Ist eine Antwort unbekannt, heißt das Ergebnis ‚fachlich prüfen lassen‘ (`unbekannt_pruefen`).

## Nicht modelliert

* Handzeichen und Vorlesen (§ 580 ABGB), lose Blätter (RS0132929), Nottestament (§ 584 ABGB), notarielles und gerichtliches
  Testament im Einzelnen, Zeugenfähigkeit (§§ 587, 588 ABGB), die Testierfähigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Hat mein Testament die nötige Form?‘ | `baum_wie_gesetz`, `testament_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.Formvorschriften.DiagrammTestament

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risOderLeer hatKante alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB
open AustrianLawLean.ABGB.TestamentForm

/-- Die Ergebnisse der Blätter. -/
inductive Blatt
  | minderjaehrig
  | eigenErfuellt
  | eigenFehlt
  | notarGericht
  | zeugenErfuellt
  | zeugenFehlt
  | pruefen
  deriving DecidableEq, Repr

/-- Die Angaben zum Testament. -/
structure Lage where
  volljaehrig : Wertung
  allesSelbstGeschrieben : Wertung
  unterschriftAmEnde : Wertung
  vorNotarOderGericht : Wertung
  dreiZeugenGleichzeitig : Wertung
  /-- Eigene Unterschrift vor den Zeugen und eigenhändiger Zusatz, dass die Urkunde den letzten Willen enthält. -/
  eigeneUnterschriftUndZusatz : Wertung
  /-- Jeder Zeuge unterschreibt auf der Urkunde mit eigenhändigem Zusatz ‚als Zeuge‘. -/
  zeugenMitZusatz : Wertung

/-- Eine Frage des Baums. -/
structure Frage where
  id : String
  text : String
  wert : Lage → Wertung

/-- Ein Ergebnis oder eine Frage mit je einem Teilbaum für ‚ja‘ und ‚nein‘. -/
inductive Baum where
  | blatt (b : Blatt)
  | frage (f : Frage) (ja nein : Baum)

/-- Der Teilbaum nach einer Antwort. -/
def Baum.kind (w : Wertung) : Baum → Baum
  | .blatt b => .blatt b
  | .frage _ j n => match w with
    | .ja => j
    | .nein => n
    | .offen => .blatt .pruefen

/-- Den Fragen folgen. -/
def auswerten (v : Lage) : Baum → Blatt
  | .blatt b => b
  | .frage f j n => match f.wert v with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => .pruefen

def fragAlter : Frage := ⟨"alter", "Sind Sie schon 18?", Lage.volljaehrig⟩
def fragSelbst : Frage := ⟨"selbst", "Alles selbst von\nHand geschrieben?", Lage.allesSelbstGeschrieben⟩
def fragEnde : Frage := ⟨"ende", "Ihre Unterschrift\nam Ende?", Lage.unterschriftAmEnde⟩
def fragNotar : Frage := ⟨"notar", "Beim Notar oder\nGericht errichtet?", Lage.vorNotarOderGericht⟩
def fragZeugen : Frage := ⟨"zeugen", "Drei Zeugen\ngleichzeitig dabei?", Lage.dreiZeugenGleichzeitig⟩
def fragEigen : Frage := ⟨"eigen", "Ihre Unterschrift und\nIhr eigener Zusatz?", Lage.eigeneUnterschriftUndZusatz⟩
def fragZusatz : Frage := ⟨"zusatz", "Jeder Zeuge schreibt\n‚als Zeuge‘ dazu?", Lage.zeugenMitZusatz⟩

def baum : Baum :=
  .frage fragAlter
    (.frage fragSelbst
      (.frage fragEnde (.blatt .eigenErfuellt) (.blatt .eigenFehlt))
      (.frage fragNotar (.blatt .notarGericht)
        (.frage fragZeugen
          (.frage fragEigen (.frage fragZusatz (.blatt .zeugenErfuellt) (.blatt .zeugenFehlt)) (.blatt .zeugenFehlt))
          (.blatt .zeugenFehlt))))
    (.blatt .minderjaehrig)

def Blatt.text : Blatt → String
  | .minderjaehrig => "14 bis 17: nur\nmündlich vor einem\nNotar. Unter 14\ngar nicht."
  | .eigenErfuellt => "Form erfüllt."
  | .eigenFehlt => "Form nicht\nerfüllt."
  | .notarGericht => "Dafür gelten\neigene Regeln."
  | .zeugenErfuellt => "Form erfüllt, wenn\ndie Zeugen dafür\ngeeignet sind."
  | .zeugenFehlt => "Form nicht erfüllt.\nAusnahme: echter\nNotfall."
  | .pruefen => "Fachlich prüfen\nlassen."

/-- **Befund:** Jeder Weg des Baums stimmt mit den Formprüfungen der §§ 578 und 579 ABGB überein, auch ohne den Zusatz der
Zeugen; unter 18 endet jeder Weg beim Blatt für Minderjährige. -/
theorem baum_wie_gesetz (alt selbst ende notar drei ich als : Bool) :
    auswerten ⟨.ofBool alt, .ofBool selbst, .ofBool ende, .ofBool notar, .ofBool drei, .ofBool ich, .ofBool als⟩ baum =
      (if alt then
        if selbst then
          (if (pruefeEigenhaendig ⟨true, ende, true, false⟩).istGueltig then .eigenErfuellt else .eigenFehlt)
        else if notar then .notarGericht
        else
          (if (pruefeFremdhaendig
              { zeugen := bif drei then dreiZeugen else []
                unterschriftEigenhaendig := ich
                zusatzEigenhaendig := ich
                zeugenZusatzEigenhaendig := als }).istGueltig
            then .zeugenErfuellt else .zeugenFehlt)
      else .minderjaehrig) := by
  cases alt <;> cases selbst <;> cases ende <;> cases notar <;> cases drei <;> cases ich <;> cases als <;> decide

/-- **Befund:** Von 14 bis 17 ist nur das mündliche Testament vor dem Notar möglich, unter 14 keines (§ 569 ABGB). -/
theorem minderjaehrige_nur_vor_notar :
    Testierfaehigkeit.Testament.wirksam ⟨17, true, .eigenhaendig, false, false⟩ = false ∧
    Testierfaehigkeit.Testament.wirksam ⟨17, true, .fremdhaendig, false, false⟩ = false ∧
    Testierfaehigkeit.Testament.wirksam ⟨17, true, .muendlichNotar, true, false⟩ = true ∧
    Testierfaehigkeit.Testament.wirksam ⟨13, true, .muendlichNotar, true, false⟩ = false := by decide

/-- **Befund:** Ohne den Zusatz der Zeugen ist die Form nicht erfüllt. -/
theorem zeugen_ohne_zusatz_reichen_nicht :
    auswerten ⟨.ja, .nein, .nein, .nein, .ja, .ja, .nein⟩ baum = .zeugenFehlt := by decide

/-- **Befund:** Unbekanntes führt zu ‚fachlich prüfen lassen‘. -/
theorem unbekannt_pruefen (v : Lage) (h : v.volljaehrig = .offen) : auswerten v baum = .pruefen := by
  simp [baum, auswerten, fragAlter, h]

/-- **Befund:** Jedes Blatt ist erreichbar. -/
theorem testament_jedes_blatt :
    [(⟨.ja, .ja, .ja, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja, .ja, .ja⟩,
      ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.eigenErfuellt, .eigenFehlt, .notarGericht, .zeugenErfuellt, .zeugenFehlt, .minderjaehrig, .pruefen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .minderjaehrig => "b-minderjaehrig"
  | .eigenErfuellt => "b-eigenerfuellt" | .eigenFehlt => "b-eigenfehlt" | .notarGericht => "b-notar"
  | .zeugenErfuellt => "b-zeugenerfuellt" | .zeugenFehlt => "b-zeugenfehlt" | .pruefen => "b-pruefen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) (nor : String := "") : Knoten :=
  { id, beschriftung, art,
    url := docs `AustrianLawLean.Formvorschriften.Uebersicht `AustrianLawLean.Formvorschriften.Uebersicht.formen_tabelle,
    ris := risOderLeer nor }

/-- Die Dokumentnummer der Bestimmung zum Ergebnis. -/
def Blatt.nor : Blatt → String
  | .minderjaehrig => "NOR40279765"
  | .eigenErfuellt | .eigenFehlt => "NOR40172855"
  | .zeugenErfuellt | .zeugenFehlt => "NOR40172856"
  | _ => ""

def blaetter : List Blatt := [.minderjaehrig, .eigenErfuellt, .eigenFehlt, .notarGericht, .zeugenErfuellt, .zeugenFehlt]

def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n => f :: (j.fragen ++ n.fragen)

def Baum.teilbaeume : Baum → List Baum
  | .blatt b => [.blatt b]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n =>
    [{ von := f.id, nach := j.kennung, beschriftung := "ja" }, { von := f.id, nach := n.kennung, beschriftung := "nein" }] ++
      j.kanten ++ n.kanten

def diagramm : Diagramm where
  titel := "Hat mein Testament die nötige Form?\nIm Zweifel fragen."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "alter" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende b.nor)
  kanten := baum.kanten

/-- **Satz:** Auch beim Zeichnen führt eine unbekannte Antwort zu ‚fachlich prüfen lassen‘. -/
theorem unbekannt_kennung : (baum.kind .offen).kennung = "b-pruefen" := by decide +kernel

/-- **Satz:** Jede Antwort hat ihren Pfeil. -/
theorem testament_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [Wertung.ja, Wertung.nein].all fun w => hatKante diagramm f.id (t.kind w).kennung) = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem testament_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem testament_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Formvorschriften.DiagrammTestament
