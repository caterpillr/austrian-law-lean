import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Selbstversicherung77
import AustrianLawLean.ASVG.Angehoerige123

/-!
# Entscheidungsbaum ‚Pflege von Angehörigen: Kann ich mich kostenlos versichern?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 16 (`NOR40275015`), § 18a
(`NOR40259096`), § 18b (`NOR40250330`), § 77 (`NOR40188778`), § 123 (`NOR40275019`), § 669 (`NOR40196122`).

Zwei Bilder: (1) Pensionsversicherung bei Pflege (§§ 18a, 18b, 77 ASVG), (2) Krankenversicherung (§ 16 Abs 2a und 2b, § 123 Abs 7a ASVG). Die Weichen kommen aus
`ASVG.Pflichtversicherung`, `ASVG.FreiwilligeVersicherung16`, `ASVG.Selbstversicherung77` und `ASVG.Angehoerige123`.

## Befunde

* **Befund:** Ohne Pflegegeld mindestens der Stufe 3 gibt es weder die Selbstversicherung nach § 18b noch die Mitversicherung als pflegende Person
  (`pflegesv_pension_wie_modell`, `pflegesv_kranken_wie_modell`).

## Spannungen

Rückwirkung bei § 18b: VwGH Ro 2014/08/0085, siehe `ASVG.Selbstversicherung77`.

## Annahmen

* Gefragt ist eine Person im Inland mit einer Versicherung nach dem ASVG.

## Nicht modelliert

Die Beitragsgrundlagen, die Pensionshöhe, Unionsrecht und Abkommen, die Zeiten der Pflegekarenz nach § 8 ASVG, die Pflege neben Gewerbe oder Landwirtschaft nach GSVG und BSVG.

Mutation (30. Dezember 2026, `-j 1`, nach der Nacharbeit): 74 gültige Mutanten, 43 getötet, 31 überlebt. Die Überlebenden sind vertauschte Verweisziele, Kastentexte (kein Satz hält sie fest)
und Testdaten der Proben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Pflege von Angehörigen und Versicherung als Entscheidungsbaum (§§ 16, 18a, 18b, 77, 123 ASVG) | `pflegesv_pension_wie_modell`, `pflegesv_kranken_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammPflegeSv

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Pflichtversicherung (pflegeSelbstversicherung)
open ASVG.FreiwilligeVersicherung16 (selbstversicherungKindPflege selbstversicherungKv)
open ASVG.Selbstversicherung77 (tragung beginnPflegeMitGrenze)
open ASVG.Angehoerige123 (pflegend)

def lP (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Pflichtversicherung (`AustrianLawLean.ASVG.Pflichtversicherung ++ n)
def lF (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.FreiwilligeVersicherung16 (`AustrianLawLean.ASVG.FreiwilligeVersicherung16 ++ n)
def lS (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Selbstversicherung77 (`AustrianLawLean.ASVG.Selbstversicherung77 ++ n)
def lA (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Angehoerige123 (`AustrianLawLean.ASVG.Angehoerige123 ++ n)

/-! ## Erstes Bild: Pensionsversicherung -/

structure LageP where
  /-- Behindertes Kind mit erhöhter Familienbeihilfe? -/
  kind : Wertung
  /-- Die übrigen Voraussetzungen des § 18a? -/
  kindBedingungen : Wertung
  /-- Naher Angehöriger mit Pflegegeld mindestens der Stufe 3? -/
  stufe3 : Wertung
  /-- Erhebliche Beanspruchung in häuslicher Umgebung, Wohnsitz im Inland? -/
  haeuslich : Wertung
  /-- Eigene Pension, aliquotes Pflegekarenzgeld oder schon eine Selbstversicherung nach § 18a oder § 18b? -/
  ausschluss : Wertung

inductive BlattP where
  | kind
  | kindNicht
  | angehoerige
  | keineStufe
  | nichtErfuellt
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

def pensionBaum : Baum LageP BlattP :=
  .fragen2 "kind" "Pflegen Sie ein behindertes Kind, für das\nes erhöhte Familienbeihilfe gibt?" LageP.kind "NOR40259096" (lF `selbstversicherungKindPflege) .offen
    (.fragen3 "kbed" "Zu Hause, überwiegend beansprucht, Kind\nunter 40, Wohnsitz in Österreich, weder\nPension noch Beamtendienst oder Ruhe-\ngenuss, keine andere Pflege-Selbstver-\nsicherung, niemand sonst dafür versichert?" LageP.kindBedingungen "NOR40259096" (lF `selbstversicherungKindPflege)
      (.blatt .kind) (.blatt .kindNicht) (.blatt .offen))
    (.fragen2 "stufe" "Pflegen Sie einen nahen Angehörigen\nmit Pflegegeld ab Stufe 3?" LageP.stufe3 "NOR40250330" (lP `pflegeSelbstversicherung) .offen
      (.fragen3 "haus" "Pflegen Sie zu Hause (auch wenn die Person\nvorübergehend stationär ist), mit erheblicher\nArbeitskraft (etwa 14 Std./Woche),\nWohnsitz in Österreich?" LageP.haeuslich "NOR40250330" (lP `pflegeSelbstversicherung)
        (.fragen2 "aus" "Haben Sie eine eigene Pension, aliquotes\nPflegekarenzgeld, schon so eine Selbst-\nversicherung, oder versichert sich\njemand anderer für diese Pflege?" LageP.ausschluss "NOR40250330" (lP `pflegeSelbstversicherung) .offen
          (.blatt .ausgeschlossen) (.blatt .angehoerige))
        (.blatt .nichtErfuellt) (.blatt .offen))
      (.blatt .keineStufe))

def BlattP.kasten : BlattP → Kasten
  | .kind => ⟨"p-kind", "Ja: Selbstversicherung nach § 18a,\nkostenlos. Antrag bei der PVA; auch\nfrühere Monate nachholen (§ 669\nAbs 3, höchstens 120 Monate).", .ende, "NOR40259096", lF `selbstversicherungKindPflege⟩
  | .kindNicht => ⟨"p-kindnein", "Nach § 18a nicht. Prüfen Sie die\nPflege als naher Angehöriger (Pflege-\ngeld Stufe 3) oder eine Weiter-\nversicherung.", .ende, "NOR40259096", lF `selbstversicherungKindPflege⟩
  | .angehoerige => ⟨"p-ang", "Ja: Selbstversicherung nach § 18b,\nder Bund zahlt. Auch neben einem Job.\nAntrag bei der PVA: höchstens ab dem\nMonatsersten des Antragsmonats im\nVorjahr. Job aufgegeben und gänzlich\nbeansprucht: auch Weiterversicherung\nmit Bundesbeitrag (§ 77 Abs 6).", .ende, "NOR40250330", lS `beginnPflegeMitGrenze⟩
  | .keineStufe => ⟨"p-stufe", "Noch nicht: ab Pflegegeld Stufe 3.\nHöheres Pflegegeld beantragen und\ndann erneut prüfen.", .ende, "NOR40250330", lP `pflegeSelbstversicherung⟩
  | .nichtErfuellt => ⟨"p-nein", "Nach § 18b nicht: nötig sind häusliche\nPflege mit erheblicher Beanspruchung\nund Wohnsitz in Österreich. Fragen Sie\ndie PVA nach anderen Wegen.", .ende, "NOR40250330", lP `pflegeSelbstversicherung⟩
  | .ausgeschlossen => ⟨"p-aus", "Nein: eigene Pension, aliquotes\nPflegekarenzgeld oder eine Versicherung\nfür diese oder eine andere Pflege. Je\nPflegefall nur eine Person.", .ende, "NOR40250330", lP `pflegeSelbstversicherung⟩
  | .offen => ⟨"p-offen", "Offen: Fragen Sie die Pensions-\nversicherung und stellen Sie den\nAntrag sicherheitshalber.", .ende, "NOR40250330", lP `pflegeSelbstversicherung⟩

/-! ## Zweites Bild: Krankenversicherung -/

structure LageK where
  /-- Selbst pflichtversichert (Job, Pension, AMS, Kinderbetreuungsgeld)? -/
  pflichtversichert : Wertung
  /-- Ist die gepflegte Person versichert und Sie als pflegende Person mitversicherbar? -/
  mitversicherbar : Wertung
  /-- Schon anderswo als Angehörige mitversichert? -/
  angehoerig : Wertung
  /-- Sozial schutzbedürftig und Pflege eines behinderten Kindes (§ 18a) oder ganz überwiegend eines Angehörigen ab Stufe 3 im Inland? -/
  pflegeSelbst : Wertung

inductive BlattK where
  | versichert
  | mit
  | angehoerig
  | selbstFrei
  | selbstNormal
  | offen
  deriving DecidableEq, Repr

def krankenBaum : Baum LageK BlattK :=
  .fragen3 "pflicht" "Sind Sie selbst krankenversichert\n(Job, Pension, AMS-Geld, Kinder-\nbetreuungsgeld; nicht nur mitversichert)?" LageK.pflichtversichert "NOR40275015" (lF `selbstversicherungKv)
    (.blatt .versichert)
    (.fragen3 "mit" "Ist die gepflegte Person versichert, hat\nsie Stufe 3+, pflegen Sie ganz über-\nwiegend, zu Hause, nicht als Beruf, und sind\nPartner, verwandt, verschwägert (auch\nStief-, Pflege-) oder Haushaltsangehörige?" LageK.mitversicherbar "NOR40275019" (lA `pflegend)
      (.blatt .mit)
      (.fragen3 "ang" "Sind Sie schon anderswo mitversichert?" LageK.angehoerig "NOR40275015" (lF `selbstversicherungKv)
        (.blatt .angehoerig)
        (.fragen3 "selbst" "Sozial schutzbedürftig und Sie pflegen\nein behindertes Kind (§ 18a) oder ganz\nüberwiegend einen Angehörigen ab Stufe 3\nim Inland?" LageK.pflegeSelbst "NOR40275015" (lF `selbstversicherungKv)
          (.blatt .selbstFrei) (.blatt .selbstNormal) (.blatt .offen))
        (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen)

def BlattK.kasten : BlattK → Kasten
  | .versichert => ⟨"k-ver", "Sie sind versichert. Für die Pension\nprüfen Sie Bild 1.", .ende, "NOR40275015", lF `selbstversicherungKv⟩
  | .mit => ⟨"k-mit", "Mitversichert bei der gepflegten\nPerson (§ 123 Abs 7a), ohne eigenen\nBeitrag. Dort bei der Kasse melden.", .ende, "NOR40275019", lA `pflegend⟩
  | .angehoerig => ⟨"k-ang", "Sie sind mitversichert. Keine eigene\nVersicherung nötig.", .ende, "NOR40275015", lF `selbstversicherungKv⟩
  | .selbstFrei => ⟨"k-frei", "Selbstversicherung nach § 16 Abs 2a\noder 2b: kostenlos (Familienfonds).\nAntrag bei der Österreichischen\nGesundheitskasse.", .ende, "NOR40275015", lF `selbstversicherungKv⟩
  | .selbstNormal => ⟨"k-norm", "Normale Selbstversicherung (§ 16,\nmit Beitrag). Antrag binnen 6 Wochen\nnach dem Ende der alten Versicherung,\ndann ohne Lücke.", .ende, "NOR40275015", lF `selbstversicherungKv⟩
  | .offen => ⟨"k-offen", "Offen: Fragen Sie die Österreichische\nGesundheitskasse, bevor die alte\nVersicherung endet.", .ende, "NOR40275015", lF `selbstversicherungKv⟩

def pensionDiagramm : Diagramm :=
  zeichnen "Pflege: Pensionsversicherung, kostenlos?\nFür Angehörige mit Wohnsitz in Österreich.\nUnsicher? Pensionsversicherung fragen." BlattP.kasten pensionBaum

def krankenDiagramm : Diagramm :=
  zeichnen "Pflege: Wie bin ich krankenversichert?\nBei gewöhnlichem Aufenthalt in Österreich.\nManche Selbständige, Auslandsarbeit oder\ninternationale Organisation: Kasse fragen." BlattK.kasten krankenBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** § 18b greift ab Stufe 3 unter erheblicher Beanspruchung in häuslicher Umgebung, ohne eigene Pension, aliquotes Pflegekarenzgeld oder schon bestehende
    Versicherung; die Beiträge trägt der Bund; § 18a: unter 40 Jahren; früher als ein Jahr vor dem Antragsmonat beginnt § 18b nicht. -/
theorem pflegesv_pension_wie_modell :
    pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true } = true ∧
    pflegeSelbstversicherung .s2 { naherAngehoeriger := true, erheblicheBeanspruchung := true } = false ∧
    pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true, eigenePension := true } = false ∧
    selbstversicherungKindPflege ⟨2027, 1, 4⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .ja ∧
    selbstversicherungKindPflege ⟨2040, 1, 1⟩ ⟨⟨2000, 1, 1⟩, true, true, true, true, false, false, false, false⟩ = .nein ∧
    tragung .pflege = (0, 0, 3) ∧ tragung .pflegeBehindertesKind = (0, 2, 1) ∧
    beginnPflegeMitGrenze ⟨2027, 3, 10⟩ ⟨2026, 3, 1⟩ ⟨2024, 1, 5⟩ = some ⟨2026, 3, 1⟩ ∧ beginnPflegeMitGrenze ⟨2027, 3, 10⟩ ⟨2026, 2, 28⟩ ⟨2024, 1, 5⟩ = none ∧
    auswerten ⟨.ja, .ja, .nein, .nein, .nein⟩ pensionBaum = .kind ∧ auswerten ⟨.ja, .nein, .ja, .ja, .nein⟩ pensionBaum = .kindNicht ∧
    auswerten ⟨.nein, .nein, .ja, .ja, .nein⟩ pensionBaum = .angehoerige ∧ auswerten ⟨.nein, .nein, .nein, .ja, .nein⟩ pensionBaum = .keineStufe ∧
    auswerten ⟨.nein, .nein, .ja, .nein, .nein⟩ pensionBaum = .nichtErfuellt ∧ auswerten ⟨.nein, .nein, .ja, .ja, .ja⟩ pensionBaum = .ausgeschlossen := by
  decide +kernel

/-- **Satz:** Pflegende ab Stufe 3 sind mitversichert, mit Stufe 2 nicht; die beitragsfreie Selbstversicherung gibt es nur ohne Pflicht- und Mitversicherung und bei
    sozialer Schutzbedürftigkeit. -/
theorem pflegesv_kranken_wie_modell :
    pflegend .verwandt 3 .ja .ja .ja = .ja ∧ pflegend .verwandt 2 .ja .ja .ja = .nein ∧
    selbstversicherungKv ⟨2027, 1, 4⟩ (.pflegeAngehoeriger true 3 true) true false false true = .ja ∧
    selbstversicherungKv ⟨2027, 1, 4⟩ (.pflegeAngehoeriger true 3 true) true false true true = .nein ∧
    selbstversicherungKv ⟨2027, 1, 4⟩ (.pflegeKind true) true false false false = .nein ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ krankenBaum = .versichert ∧ auswerten ⟨.nein, .ja, .nein, .nein⟩ krankenBaum = .mit ∧
    auswerten ⟨.nein, .nein, .ja, .nein⟩ krankenBaum = .angehoerig ∧ auswerten ⟨.nein, .nein, .nein, .ja⟩ krankenBaum = .selbstFrei ∧
    auswerten ⟨.nein, .nein, .nein, .nein⟩ krankenBaum = .selbstNormal := by
  decide +kernel

theorem pflegesv_offen_sichtbar : offeneGezeichnet BlattP.kasten [pensionBaum] = true ∧ offeneGezeichnet BlattK.kasten [krankenBaum] = true := by decide +kernel

theorem pflegesv_verlinkt : alleKnotenVerlinkt pensionDiagramm = true ∧ alleKnotenVerlinkt krankenDiagramm = true := by decide +kernel

theorem pflegesv_wohlgeformt : pensionDiagramm.Wohlgeformt ∧ krankenDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem pflegesv_pfeile_eindeutig :
    (pensionDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (krankenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]

def probenP : List LageP := werte.flatMap fun w =>
  [⟨w, .ja, .ja, .ja, .nein⟩, ⟨.ja, w, .ja, .ja, .nein⟩, ⟨.nein, .ja, w, .ja, .nein⟩, ⟨.nein, .ja, .ja, w, .nein⟩, ⟨.nein, .ja, .ja, .ja, w⟩]

def probenK : List LageK := werte.flatMap fun w =>
  [⟨w, .ja, .ja, .ja⟩, ⟨.nein, w, .ja, .ja⟩, ⟨.nein, .nein, w, .ja⟩, ⟨.nein, .nein, .nein, w⟩]

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem pflegesv_proben :
    (probenP.map fun l => auswerten l pensionBaum) = [.kind, .kind, .angehoerige, .angehoerige, .ausgeschlossen, .angehoerige, .kindNicht, .keineStufe, .nichtErfuellt, .angehoerige, .offen, .offen, .offen, .offen, .offen] ∧
    (probenK.map fun l => auswerten l krankenBaum) = [.versichert, .mit, .angehoerig, .selbstFrei, .mit, .angehoerig, .selbstFrei, .selbstNormal, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem pflegesv_kanten :
    (pensionDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["kind|ja|kbed", "kbed|ja|p-kind", "kbed|nein|p-kindnein", "kbed|unklar|p-offen", "kind|nein|stufe", "stufe|ja|haus", "haus|ja|aus", "aus|ja|p-aus", "aus|nein|p-ang", "haus|nein|p-nein", "haus|unklar|p-offen", "stufe|nein|p-stufe"] ∧
    (krankenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["pflicht|ja|k-ver", "pflicht|nein|mit", "mit|ja|k-mit", "mit|nein|ang", "ang|ja|k-ang", "ang|nein|selbst", "selbst|ja|k-frei", "selbst|nein|k-norm", "selbst|unklar|k-offen", "ang|unklar|k-offen", "mit|unklar|k-offen", "pflicht|unklar|k-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammPflegeSv
