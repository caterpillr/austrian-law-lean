import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.BVG.Beschwerde
import AustrianLawLean.VwGG.Revisionsfrist
import AustrianLawLean.VfGG.Eingabengebuehr
import AustrianLawLean.VfGG.Schriftsaetze

/-!
# Entscheidungsbaum ‚Das Gericht hat entschieden: Geht es noch zum Verfassungs- oder Verwaltungsgerichtshof?‘

Der Baum folgt §§ 82 VfGG (`NOR40189032`), 25a und 26 VwGG (`NOR40254651`, `NOR40228869`) und § 29 VwGVG (`NOR40189041`), Stand 29. Dezember 2026. Er gilt für Entscheidungen der Verwaltungsgerichte; für Urteile der Zivil- und Strafgerichte verweist ein Kasten auf Berufung und den Parteiantrag (Art 139 Abs 1 Z 4 und 140 Abs 1 Z 1 lit d B-VG, §§ 57a und 62a VfGG mit Ausnahmen, nicht modelliert im Baum).
Ob Grundrechte verletzt sind und ob die Rechtsfrage grundsätzliche Bedeutung hat, sind Wertungen: Unklares führt zu ‚offen‘.

## Zweifel

* Die Berechtigten der Revision (Art 133 Abs 6 B-VG) und die Behauptung der Rechtsverletzung werden vorausgesetzt.
* Die Fragen nach Grundrechten und nach der zugelassenen Revision sind Angaben der Person; kein Modell rechnet sie (`hoechstgericht_wie_modell` prüft nur die Ausfertigung).

## Nicht modelliert

* Entscheidungen der ordentlichen Gerichte (OGH), Parteiantrag nach Art 140 B-VG, Beschlüsse, Abtretung nach Ablehnung, aufschiebende Wirkung, Verzicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nach dem Verwaltungsgericht: VfGH und VwGH als Entscheidungsbaum | `hoechstgericht_wie_modell`, `hoechstgericht_kleine_strafe`, `hoechstgericht_frist`, `hoechstgericht_zahlen`, `hoechstgericht_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.VwGG.DiagrammHoechstgericht

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen

/-- Wer hat entschieden? -/
inductive Gericht where
  | verwaltungsgericht
  | ordentliches
  | behoerde
  deriving DecidableEq, Repr

/-- Was man über den Fall weiß; alles darf unbekannt sein. -/
structure Lage where
  gericht : Gericht
  /-- Nur mündlich verkündet und noch keine schriftliche Ausfertigung verlangt. -/
  muendlichOffen : Wertung
  fristVorbei : Wertung
  /-- Grundrechte verletzt oder verfassungswidriges Gesetz? -/
  grundrecht : Wertung
  /-- Kleine Verwaltungsstrafe nach § 25a Abs 4 VwGG? -/
  kleineStrafe : Wertung
  /-- Steht in der Entscheidung, dass die Revision zulässig ist? -/
  revisionZugelassen : Wertung

inductive Blatt where
  | ordentliches
  | erstBeschwerde
  | ausfertigung
  | zuSpaet
  | vfgh
  | nurVfgh
  | ordentlicheRevision
  | ausserordentliche
  | nachfragen
  deriving DecidableEq, Repr

def linkB (n : Lean.Name) : String := docs `AustrianLawLean.BVG.Beschwerde (`AustrianLawLean.BVG.Beschwerde ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.VwGG.AllgemeineBestimmungen (`AustrianLawLean.VwGG.AllgemeineBestimmungen ++ n)
def linkR (n : Lean.Name) : String := docs `AustrianLawLean.VwGG.Revisionsfrist (`AustrianLawLean.VwGG.Revisionsfrist ++ n)

def gerichtFrage : Frage Lage :=
  { id := "gericht", text := "Wer hat entschieden?", zahl := 3
    antwort := fun i => if i = 0 then "Verwaltungs-\ngericht" else if i = 1 then "Zivil- oder\nStrafgericht" else "eine Behörde"
    wert := fun l => match l.gericht with | .verwaltungsgericht => 0 | .ordentliches => 1 | .behoerde => 2
    nor := "NOR40189032", url := linkB `pruefeBeschwerde144 }

def baum : Baum Lage Blatt :=
  .frage gerichtFrage fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "muendlich" "Wurde nur mündlich verkündet, und\nhaben Sie noch nichts Schriftliches\nverlangt?" Lage.muendlichOffen "NOR40189041" (linkB `beschwerdeNachVerkuendungZulaessig) .nachfragen
        (.blatt .ausfertigung)
        (.fragen2 "frist" "Sind seit der Zustellung schon\nsechs Wochen vergangen?" Lage.fristVorbei "NOR40189032" (linkB `beschwerdefristGewahrt) .nachfragen
          (.blatt .zuSpaet)
          (.fragen3 "grund" "Geht es um Grundrechte oder um ein\nrechtswidriges Gesetz oder eine\nrechtswidrige Verordnung?" Lage.grundrecht "NOR40189032" (linkB `pruefeBeschwerde144)
            (.blatt .vfgh)
            (.fragen2 "klein" "Verwaltungsstrafe: höchstens 750 €\nmöglich, keine Haft, höchstens\n400 € verhängt?" Lage.kleineStrafe "NOR40254651" (linkA `revisionNachAbs4) .nachfragen
              (.blatt .nurVfgh)
              (.fragen2 "zugelassen" "Steht in der Entscheidung:\n‚Die Revision ist zulässig‘?" Lage.revisionZugelassen "NOR40254651" (linkA `Ausspruch) .nachfragen
                (.blatt .ordentlicheRevision) (.blatt .ausserordentliche)))
            (.blatt .nachfragen)))
    | ⟨1, _⟩ => .blatt .ordentliches
    | ⟨_, _⟩ => .blatt .erstBeschwerde

def Blatt.kasten : Blatt → Kasten
  | .ordentliches => ⟨"ord", "Gegen Urteile gibt es Berufung. Halten\nSie ein Gesetz für verfassungswidrig,\nkann in manchen Verfahren zugleich ein\nAntrag an den Verfassungsgerichtshof\ngehen. Sofort zum Anwalt.", .ende, "NOR40189032", linkB `pruefeBeschwerde144⟩
  | .erstBeschwerde => ⟨"erst", "Erst ans Verwaltungsgericht: Siehe\n‚Bescheid bekommen‘. Die Höchst-\ngerichte kommen erst danach.", .ende, "NOR40189032", linkB `pruefeBeschwerde144⟩
  | .ausfertigung => ⟨"ausf", "Verlangen Sie binnen zwei Wochen ab\nErhalt der Niederschrift die schriftliche\nAusfertigung. Verlangt sie niemand,\ngibt es keinen Weg zu den\nHöchstgerichten.", .ende, "NOR40189041", linkB `beschwerdeNachVerkuendungZulaessig⟩
  | .zuSpaet => ⟨"spaet", "Zu spät. War die Zustellung falsch,\noder gab es Verfahrenshilfe, fragen\nSie sofort einen Anwalt.", .ende, "NOR40189032", linkB `beschwerdefristGewahrt⟩
  | .vfgh => ⟨"vfgh", "Beschwerde beim Verfassungsgerichtshof\nbinnen sechs Wochen, mit Anwalt,\nGebühr 340 €. Daneben kann auch eine\nRevision möglich sein.", .ende, "NOR40189032", linkB `beschwerdefristGewahrt⟩
  | .nurVfgh => ⟨"nurvfgh", "Keine Revision wegen Ihrer Rechte.\nSind doch Grundrechte betroffen,\nbleibt der Verfassungsgerichtshof.", .ende, "NOR40254651", linkA `revisionNachAbs4⟩
  | .ordentlicheRevision => ⟨"rev", "Revision an den Verwaltungs-\ngerichtshof, binnen sechs Wochen,\neingebracht beim Verwaltungsgericht,\nmit Anwalt, Gebühr 340 €.", .ende, "NOR40228869", linkR `fristende⟩
  | .ausserordentliche => ⟨"aorev", "Offen. Nur bei einer wichtigen,\nungeklärten Rechtsfrage: außerordentliche\nRevision binnen sechs Wochen beim\nVerwaltungsgericht, mit Anwalt.", .ende, "NOR40228869", linkR `fristende⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Fragen Sie sofort einen Anwalt\noder die Rechtsberatung. Die Frist\nvon sechs Wochen läuft schon. Ohne\nGeld: Verfahrenshilfe beantragen.", .ende, "NOR40189032", linkB `beschwerdefristGewahrt⟩

def diagramm : Diagramm :=
  zeichnen "Nach dem Gericht: noch ein Höchstgericht?\nUnsicher bei einer Frage? Fragen Sie sofort einen Anwalt, die Frist läuft." Blatt.kasten baum

/-! ## Vergleich mit dem Modell -/

def lageV (muendlich frist grund klein zugelassen : Bool) : Lage :=
  ⟨.verwaltungsgericht, .ofBool muendlich, .ofBool frist, .ofBool grund, .ofBool klein, .ofBool zugelassen⟩

/-- **Satz:** Ohne verlangte Ausfertigung ist nach mündlicher Verkündung weder die Beschwerde noch die Revision zulässig; das Bild sagt dann ‚Ausfertigung verlangen‘. -/
theorem hoechstgericht_wie_modell (f g k z : Bool) :
    auswerten (lageV true f g k z) baum = .ausfertigung ∧
    AustrianLawLean.BVG.Beschwerde.beschwerdeNachVerkuendungZulaessig true false = false ∧
    AustrianLawLean.VwGG.AllgemeineBestimmungen.ausfertigungsantragErfuellt true false = false := by
  refine ⟨?_, rfl, rfl⟩
  cases f <;> cases g <;> cases k <;> cases z <;> rfl

/-- **Satz:** Die Frage nach der kleinen Strafe mit den Zahlen aus dem Kasten (750 € Drohung, keine Haft, 400 € verhängt) führt genau dann zu ‚keine Revision‘, wenn `revisionNachAbs4` die Revision ausschließt. -/
theorem hoechstgericht_kleine_strafe (drohung verhaengt : Nat) (haft : Bool) :
    auswerten (lageV false false false (decide (drohung ≤ 75000 ∧ haft = false ∧ verhaengt ≤ 40000)) false) baum = .nurVfgh ↔
      AustrianLawLean.VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true drohung haft verhaengt = .revisionAusgeschlossen := by
  have h : AustrianLawLean.VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true drohung haft verhaengt = .revisionAusgeschlossen ↔
      (drohung ≤ 75000 ∧ haft = false ∧ verhaengt ≤ 40000) := by
    unfold AustrianLawLean.VwGG.AllgemeineBestimmungen.revisionNachAbs4
    cases haft <;> simp
  rw [h]
  by_cases hk : drohung ≤ 75000 ∧ haft = false ∧ verhaengt ≤ 40000
  · rw [decide_eq_true hk]; simp [hk]; rfl
  · rw [decide_eq_false hk]
    constructor
    · intro x; exact absurd x (by decide +kernel)
    · intro x; exact absurd x hk

/-- **Satz:** Die Frist-Frage an den Grenztagen: Zustellung am 2. Februar 2026, sechs Wochen. Wird die Antwort aus `BVG.Beschwerde.beschwerdefristGewahrt` gebildet, führt der 16. März noch zum Verfassungsgerichtshof, der 17. März zu ‚zu spät‘.
    Die Revisionsfrist beträgt nach `VwGG.Revisionsfrist.fristende` ebenfalls sechs Wochen. -/
theorem hoechstgericht_frist (k : Kalender) (z : Tag) :
    AustrianLawLean.VwGG.Revisionsfrist.fristende k z = fristEndeWochen k z 6 ∧
    auswerten (lageV false (AustrianLawLean.BVG.Beschwerde.beschwerdefristGewahrt {} (tagNr 2026 2 2) ⟨false, 0, tagNr 2026 3 16⟩ == .nein) true false false) baum = .vfgh ∧
    auswerten (lageV false (AustrianLawLean.BVG.Beschwerde.beschwerdefristGewahrt {} (tagNr 2026 2 2) ⟨false, 0, tagNr 2026 3 17⟩ == .nein) true false false) baum = .zuSpaet := by
  refine ⟨rfl, ?_, ?_⟩ <;> decide +kernel

/-- **Satz:** Gebühr 340 € und Anwaltspflicht. -/
theorem hoechstgericht_zahlen :
    AustrianLawLean.VfGG.Eingabengebuehr.satz ⟨2026, 12, 29⟩ = 340 ∧ AustrianLawLean.VwGG.Eingabengebuehr.satz ⟨2026, 12, 29⟩ = 340 ∧
    AustrianLawLean.VwGG.AllgemeineBestimmungen.anwaltspflicht .revision .sonstiger = some true ∧
    AustrianLawLean.VfGG.Schriftsaetze.untersteht .beschwerde82 = true := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem hoechstgericht_offen_sichtbar : offeneGezeichnet Blatt.kasten [baum] = true := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem hoechstgericht_jedes_blatt :
    [(⟨.ordentliches, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.behoerde, .nein, .nein, .nein, .nein, .nein⟩, lageV true false false false false, lageV false true false false false,
      lageV false false true false false, lageV false false false true false, lageV false false false false true, lageV false false false false false,
      ⟨.verwaltungsgericht, .nein, .nein, .offen, .nein, .nein⟩].map (auswerten · baum) =
      [.ordentliches, .erstBeschwerde, .ausfertigung, .zuSpaet, .vfgh, .nurVfgh, .ordentlicheRevision, .ausserordentliche, .nachfragen] := by
  decide +kernel

/-- **Satz:** Die Zeichnung beginnt bei der ersten Frage. -/
theorem hoechstgericht_anfang : (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gericht"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem hoechstgericht_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem hoechstgericht_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.VwGG.DiagrammHoechstgericht
