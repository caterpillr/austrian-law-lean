/-!
# Wasserrechtsgesetz 1959: Bewilligungspflicht für Düngung (§ 32)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wasserrechtsgesetz 1959 (WRG 1959), BGBl. Nr. 215/1959: § 32 (`NOR40127546`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom
1. Jänner 2030 trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die §§ 38 bis 41 (Bauten am Wasser, Entwässerung, Schutzbauten) sind seit 26. Dezember 2026 in
`WRG.BautenAmWasser38` modelliert.

Zitate:
* **§ 32 Abs 1 WRG:** „Einwirkungen auf Gewässer, die unmittelbar oder mittelbar deren Beschaffenheit (§ 30 Abs. 3) beeinträchtigen, sind nur nach wasserrechtlicher Bewilligung zulässig. Bloß
  geringfügige Einwirkungen, insbesondere der Gemeingebrauch (§ 8) sowie die ordnungsgemäße land- und forstwirtschaftliche Bodennutzung (Abs. 8), gelten bis zum Beweis des Gegenteils nicht als
  Beeinträchtigung.“
* **§ 32 Abs 2 lit f WRG:** „Nach Maßgabe des Abs. 1 bedürfen einer Bewilligung insbesondere […] f) das Ausbringen von Handelsdünger, Klärschlamm, Kompost oder anderen zur Düngung ausgebrachten
  Abfällen, ausgenommen auf Gartenbauflächen, soweit die Düngergabe auf landwirtschaftlichen Nutzflächen ohne Gründeckung 175 kg Stickstoff je Hektar und Jahr, auf landwirtschaftlichen Nutzflächen mit
  Gründeckung einschließlich Dauergrünland oder mit stickstoffzehrenden Fruchtfolgen 210 kg Stickstoff je Hektar und Jahr übersteigt. Dabei ist jene Menge an Stickstoff in feldfallender Wirkung
  anzurechnen, die gemäß einer Verordnung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft über das Aktionsprogramm zum Schutz der Gewässer vor Verunreinigung durch
  Nitrat aus landwirtschaftlichen Quellen § 55p) in zulässiger Weise durch Wirtschaftsdünger ausgebracht wird.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 32 nicht abgefragt.

## Modellannahmen

* **Düngung (§ 32 Abs 2 lit f):** Die Schwelle gilt für die Düngergabe in Kilogramm Stickstoff je Hektar und Jahr, **einschließlich** der angerechneten Menge Stickstoff aus Wirtschaftsdünger (Satz 2); beides sind Eingaben.
  Die Bewilligungspflicht nach lit f setzt der Gesetzeswortlaut „nach Maßgabe des Abs. 1“ fest, also nur, wenn eine Beeinträchtigung der Beschaffenheit von Gewässern vorliegt oder anzunehmen ist; das Modell
  nimmt an, dass bei Überschreiten der Schwelle die Bewilligungspflicht im Sinn der lit f besteht (`bewilligungspflichtigLitF`), unterhalb der Schwelle verlangt die lit f keine Bewilligung (`nichtVonLitFErfasst`); Abs 1 bleibt unberührt.
## Befunde

* **Düngung: die Grenze ist „übersteigt“ (`duenger_grenzen`):** Genau 175 kg Stickstoff je Hektar ohne Gründeckung sind noch nicht bewilligungspflichtig, 176 kg sind es; mit Gründeckung, Dauergrünland oder stickstoffzehrenden
  Fruchtfolgen liegt die Grenze bei 210 kg (`mit_gruendeckung_hoehere_grenze`), auf Gartenbauflächen gilt die lit f nicht.
## Nicht modelliert

* Die Beeinträchtigung der Beschaffenheit (§ 32 Abs 1) und die übrigen Bewilligungstatbestände des § 32 Abs 2 bis 4 (siehe `WRG.Einwirkungen32`), die Auflagen und das Verfahren, Entschädigung (§ 117).
* Die Anordnung wasserpolizeilicher Maßnahmen, Fristen, Strafen (siehe `WRG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 32 WRG: Bewilligungspflicht für Düngung | `duenger_grenzen`, `wirtschaftsduenger_zaehlt_mit`, `mit_gruendeckung_hoehere_grenze`, `duenger_mono`

namespace AustrianLawLean.WRG.Anlagen

/-- Die Art der landwirtschaftlichen Fläche, für die § 32 Abs 2 lit f die Schwelle bestimmt. -/
inductive Flaeche where
  /-- Landwirtschaftliche Nutzfläche ohne Gründeckung: Schwelle 175 kg Stickstoff je Hektar und Jahr. -/
  | ohneGruendeckung
  /-- Landwirtschaftliche Nutzfläche mit Gründeckung einschließlich Dauergrünland oder mit stickstoffzehrenden Fruchtfolgen: Schwelle 210 kg. -/
  | mitGruendeckung
  /-- Gartenbaufläche: von lit f ausgenommen. -/
  | gartenbau
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung von § 32 Abs 2 lit f. -/
inductive DuengerErgebnis where
  /-- Bewilligungspflichtig im Sinn des § 32 Abs 2 lit f. -/
  | bewilligungspflichtigLitF
  /-- Von lit f nicht erfasst (Schwelle nicht überschritten oder Gartenbaufläche); Abs 1 bleibt unberührt. -/
  | nichtVonLitFErfasst
  deriving DecidableEq, Repr

/-- § 32 Abs 2 lit f WRG: Die Schwelle in Kilogramm Stickstoff je Hektar und Jahr (`none` für Gartenbauflächen: keine Schwelle, ausgenommen). -/
def schwelleKgN : Flaeche → Option Nat
  | .ohneGruendeckung => some 175
  | .mitGruendeckung => some 210
  | .gartenbau => none

/-- § 32 Abs 2 lit f WRG: Die Düngergabe (Handelsdünger, Klärschlamm, Kompost und andere Abfälle zur Düngung) samt dem angerechneten Stickstoff aus Wirtschaftsdünger (Satz 2) übersteigt die Schwelle? -/
def duengerErgebnis (f : Flaeche) (duengerKgN wirtschaftsduengerAngerechnetKgN : Nat) : DuengerErgebnis :=
  match schwelleKgN f with
  | none => .nichtVonLitFErfasst
  | some s => if s < duengerKgN + wirtschaftsduengerAngerechnetKgN then .bewilligungspflichtigLitF else .nichtVonLitFErfasst

/-- Düngung (§ 32 Abs 2 lit f): Genau an der Schwelle ist die Düngung noch nicht bewilligungspflichtig, ein Kilogramm mehr schon; alle Ausgänge kommen vor (auch die Gartenbaufläche). -/
theorem duenger_grenzen :
    duengerErgebnis .ohneGruendeckung 175 0 = .nichtVonLitFErfasst ∧ duengerErgebnis .ohneGruendeckung 176 0 = .bewilligungspflichtigLitF ∧
    duengerErgebnis .mitGruendeckung 210 0 = .nichtVonLitFErfasst ∧ duengerErgebnis .mitGruendeckung 211 0 = .bewilligungspflichtigLitF ∧
    duengerErgebnis .gartenbau 400 0 = .nichtVonLitFErfasst := by decide

/-- Der angerechnete Wirtschaftsdünger zählt mit: 100 kg Handelsdünger allein liegen unter der Schwelle von 175, mit 76 kg angerechnetem Stickstoff aus Wirtschaftsdünger darüber (§ 32 Abs 2 lit f Satz 2). -/
theorem wirtschaftsduenger_zaehlt_mit :
    duengerErgebnis .ohneGruendeckung 100 0 = .nichtVonLitFErfasst ∧ duengerErgebnis .ohneGruendeckung 100 76 = .bewilligungspflichtigLitF := by decide

/-- Mit Gründeckung, Dauergrünland oder stickstoffzehrender Fruchtfolge ist die Schwelle höher: Was ohne Gründeckung nicht erlaubt ist (176 kg), ist mit Gründeckung noch ohne Bewilligung (210 kg). -/
theorem mit_gruendeckung_hoehere_grenze :
    schwelleKgN .ohneGruendeckung = some 175 ∧ schwelleKgN .mitGruendeckung = some 210 ∧
    duengerErgebnis .ohneGruendeckung 200 0 = .bewilligungspflichtigLitF ∧ duengerErgebnis .mitGruendeckung 200 0 = .nichtVonLitFErfasst := by decide

/-- Mehr Dünger wird nie milder behandelt: Wer bei einer Menge `m` bewilligungspflichtig ist, ist es bei jeder größeren Menge auch (Schwelle `<`). -/
theorem duenger_mono (f : Flaeche) (m1 m2 w : Nat) (h : m1 ≤ m2) (e : duengerErgebnis f m1 w = .bewilligungspflichtigLitF) :
    duengerErgebnis f m2 w = .bewilligungspflichtigLitF := by
  unfold duengerErgebnis at *
  cases hs : schwelleKgN f with
  | none => simp [hs] at e
  | some s =>
      simp only [hs] at e ⊢
      by_cases hc : s < m1 + w
      · have : s < m2 + w := by omega
        simp [this]
      · simp [hc] at e

end AustrianLawLean.WRG.Anlagen
