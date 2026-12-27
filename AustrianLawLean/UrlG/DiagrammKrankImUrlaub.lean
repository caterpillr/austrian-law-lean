import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.UrlG.Antritt2

/-!
# Entscheidungsbaum ‚Krank oder verunglückt im Urlaub: Bekomme ich die Tage zurück?‘

Der Baum folgt § 5 UrlG (`NOR12097974`). Am Ende steht, ob die Werktage der Krankheit auf den Urlaub angerechnet werden. Er
rechnet dasselbe wie `UrlG.Anspruch.urlaubstageAngerechnet` mit `UrlG.Antritt2.pflichtenErfuellt`
(`krank_baum_wie_modell`).

## Befunde

* **Befund:** Es zählen nur Werktage, an denen man wegen der Krankheit arbeitsunfähig war (Krankheit oder Unfall); der Urlaub wird dadurch nicht länger
  (OGH RS0077534).
* **Befund:** Drei Kalendertage reichen nicht; erst ab dem vierten (`krank_drei_tage_nicht`).
* **Befund:** Die Bestätigung der Krankenkasse genügt; die behördliche Bestätigung braucht nur ein ärztliches Zeugnis aus dem
  Ausland (`krank_kasse_genuegt`).

## Nicht modelliert

* Die Unterbrechung des Urlaubs, wenn ein Angehöriger Pflege braucht (OGH RS0116927), ist nicht im Baum.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 UrlG als Entscheidungsbaum | `krank_baum_wie_modell`, `krank_drei_tage_nicht`, `krank_kasse_genuegt`, `krank_jedes_blatt`, `krank_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.UrlG.DiagrammKrankImUrlaub

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)

/-- Die Ergebnisse. `nachfragen` ist der Ausgang bei unbekannter Antwort. -/
inductive Blatt where
  | zurueck
  | zuKurz
  | selbstHerbeigefuehrt
  | nebenjob
  | nichtGemeldet
  | keinZeugnis
  | keineBestaetigung
  | nachfragen
  deriving DecidableEq, Repr

/-- Was man über die Krankheit weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  /-- länger als drei Kalendertage krank -/
  laenger : Wertung
  /-- vorsätzlich oder grob fahrlässig herbeigeführt -/
  selbst : Wertung
  /-- Erwerbstätigkeit im Urlaub, die dem Erholungszweck widerspricht und die Krankheit verursacht hat -/
  job : Wertung
  /-- rechtzeitig gemeldet, oder unverschuldet verhindert und sofort nachgeholt -/
  gemeldet : Wertung
  /-- Bestätigung der Krankenkasse bei Dienstantritt ohne schuldhaftes Zögern -/
  kasse : Wertung
  /-- ärztliches Zeugnis bei Dienstantritt ohne schuldhaftes Zögern -/
  zeugnis : Wertung
  /-- Krankheit im Ausland ohne behördliche Bestätigung und ohne Bestätigung eines Spitals -/
  auslandOhneBestaetigung : Wertung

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

def urlg5 : String := "NOR12097974"

def fragLaenger : Frage := ⟨"laenger", "Waren Sie länger als 3 Kalendertage\nkrank oder nach einem Unfall\narbeitsunfähig?", Lage.laenger⟩
def fragSelbst : Frage := ⟨"selbst", "Haben Sie die Krankheit oder den\nUnfall vorsätzlich oder grob\nfahrlässig herbeigeführt?", Lage.selbst⟩
def fragJob : Frage := ⟨"job", "Kommt sie von einem Job im Urlaub,\nder der Erholung widerspricht?", Lage.job⟩
def fragGemeldet : Frage := ⟨"gemeldet", "Haben Sie nach 3 Krankheitstagen\nsofort Bescheid gegeben (oder, wenn\ndas unverschuldet nicht ging, sofort\ndanach)?", Lage.gemeldet⟩
def fragKasse : Frage := ⟨"kasse", "Geben Sie beim Dienstantritt ohne\nZögern eine Bestätigung der\nKrankenkasse ab?", Lage.kasse⟩
def fragZeugnis : Frage := ⟨"zeugnis", "Geben Sie stattdessen ohne Zögern\nein ärztliches Zeugnis ab?", Lage.zeugnis⟩
def fragAusland : Frage := ⟨"ausland", "Waren Sie im Ausland krank und haben\nweder eine behördliche Bestätigung\nfür das Zeugnis noch eine\nBestätigung eines Spitals?", Lage.auslandOhneBestaetigung⟩

def baum : Baum :=
  .frage fragLaenger
    (.frage fragSelbst (.blatt .selbstHerbeigefuehrt)
      (.frage fragJob (.blatt .nebenjob)
        (.frage fragGemeldet
          (.frage fragKasse (.blatt .zurueck)
            (.frage fragZeugnis
              (.frage fragAusland (.blatt .keineBestaetigung) (.blatt .zurueck))
              (.blatt .keinZeugnis)))
          (.blatt .nichtGemeldet))))
    (.blatt .zuKurz)

def Blatt.text : Blatt → String
  | .zurueck => "Ja. Die Werktage, an denen Sie\narbeitsunfähig waren, zählen nicht\nals Urlaub."
  | .zuKurz => "Nein. Bis zu 3 Tage Krankheit\nzählen als Urlaub."
  | .selbstHerbeigefuehrt => "Nein. Die Tage zählen als Urlaub."
  | .nebenjob => "Nein. Die Tage zählen als Urlaub."
  | .nichtGemeldet => "Nein. Ohne die Meldung\nzählen die Tage als Urlaub."
  | .keinZeugnis => "Nein. Ohne Zeugnis\nzählen die Tage als Urlaub."
  | .keineBestaetigung => "Nein. Ohne Bestätigung\nzählen die Tage als Urlaub."
  | .nachfragen => "Klären Sie die Frage zuerst."

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten auf die Fragen des Baums aus den Eingaben des Modells. -/
def lageZu (kalendertage : Nat) (vorsatz erwerb : Bool) (m : Antritt2.Meldung) : Lage :=
  ⟨.ofBool (decide (3 < kalendertage)), .ofBool vorsatz, .ofBool erwerb,
   .ofBool (m.unverzueglichGemeldet || (m.verhindert && m.nachgeholt)), .ofBool m.kassenBestaetigung, .ofBool m.aerztlichesZeugnis,
   .ofBool (m.ausland && !(m.behoerdlicheBestaetigung || m.anstaltBestaetigt))⟩

/-- **Satz:** Der Baum sagt ‚zurück‘ genau dann, wenn das Modell die Krankheitstage nicht anrechnet. -/
theorem krank_baum_wie_modell (u k kt : Nat) (v e : Bool) (m : Antritt2.Meldung) (hk : 0 < k) (hu : k ≤ u) :
    auswerten (lageZu kt v e m) baum = .zurueck ↔
      Anspruch.urlaubstageAngerechnet u k kt v e (Antritt2.pflichtenErfuellt m) = u - k := by
  have h : ∀ (t v e : Bool) (m : Antritt2.Meldung),
      auswerten ⟨.ofBool t, .ofBool v, .ofBool e, .ofBool (m.unverzueglichGemeldet || (m.verhindert && m.nachgeholt)),
        .ofBool m.kassenBestaetigung, .ofBool m.aerztlichesZeugnis, .ofBool (m.ausland && !(m.behoerdlicheBestaetigung || m.anstaltBestaetigt))⟩ baum = .zurueck ↔
        (t && !v && !e && Antritt2.pflichtenErfuellt m) = true := by
    intro t v e m
    obtain ⟨a, b, c, d, f, g, i, j⟩ := m
    revert t v e a b c d f g i j
    decide
  unfold lageZu Anspruch.urlaubstageAngerechnet AngG.Arbeitsvertrag.pruefeKrankheitImUrlaub
  rw [h]
  cases hp : Antritt2.pflichtenErfuellt m <;> by_cases ht : 3 < kt <;> cases v <;> cases e <;> simp [ht] <;> omega

/-- **Befund:** Bei höchstens drei Kalendertagen gibt es nichts zurück, was auch sonst gilt. -/
theorem krank_drei_tage_nicht (v : Lage) (h : v.laenger = .nein) : auswerten v baum = .zuKurz := by
  simp [baum, auswerten, fragLaenger, h]

/-- **Befund:** Mit der Bestätigung der Krankenkasse kommt es auf die Frage nach dem Ausland nicht an. -/
theorem krank_kasse_genuegt (z a : Wertung) : auswerten ⟨.ja, .nein, .nein, .ja, .ja, z, a⟩ baum = .zurueck := by
  cases z <;> cases a <;> rfl

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem krank_jedes_blatt :
    [(⟨.ja, .nein, .nein, .ja, .nein, .ja, .nein⟩ : Lage), ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .ja, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .ja, .nein, .ja, .ja⟩, ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.zurueck, .zuKurz, .selbstHerbeigefuehrt, .nebenjob, .nichtGemeldet, .keinZeugnis, .keineBestaetigung, .nachfragen] := by
  decide

/-! ## Die Zeichnung -/

def blattId : Blatt → String
  | .zurueck => "b-zurueck" | .zuKurz => "b-zukurz" | .selbstHerbeigefuehrt => "b-selbst" | .nebenjob => "b-job"
  | .nichtGemeldet => "b-meldung" | .keinZeugnis => "b-zeugnis" | .keineBestaetigung => "b-ausland"
  | .nachfragen => "b-nachfragen"

def Baum.kennung : Baum → String
  | .blatt b => blattId b
  | .frage f _ _ => f.id

def knoten (id beschriftung : String) (art : Knotenart) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.UrlG.Antritt2 `AustrianLawLean.UrlG.Antritt2.pflichtenErfuellt,
    ris := risOderLeer urlg5 }

/-- Die Ergebnisse im Bild; `nachfragen` steht in der Überschrift. -/
def blaetter : List Blatt := [.zurueck, .zuKurz, .selbstHerbeigefuehrt, .nebenjob, .nichtGemeldet, .keinZeugnis, .keineBestaetigung]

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
  titel := "Krank oder verunglückt im Urlaub: Bekomme ich die Tage zurück?\nUnsicher bei einer Frage? Klären Sie sie zuerst."
  richtung := .obenUnten
  knoten := baum.fragen.map (fun f => knoten f.id f.text (if f.id == "laenger" then .anfang else .zwischen)) ++
    blaetter.map (fun b => knoten (blattId b) b.text .ende)
  kanten := baum.kanten

/-- **Satz:** Jede Antwort hat ihren Pfeil mit der richtigen Beschriftung. -/
theorem krank_antwort_hat_pfeil :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ => [(true, "ja"), (false, "nein")].all fun (w, text) => diagramm.kanten.any fun k => k.von == f.id && k.nach == (t.kind w).kennung && k.beschriftung == text) = true := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der Dauer der Krankheit. -/
theorem krank_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["laenger"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem krank_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem krank_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.UrlG.DiagrammKrankImUrlaub
