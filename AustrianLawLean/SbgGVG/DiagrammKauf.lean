import AustrianLawLean.Grundlagen.Grunderwerb
import AustrianLawLean.SbgGVG.Genehmigung
import AustrianLawLean.SbgGVG.Bauland

/-!
# Entscheidungsbaum ‚Grundstück in Salzburg: Brauche ich eine Zustimmung oder Anzeige?‘

Fassung: RIS, Salzburger Grundverkehrsgesetz 2023, Gesetzesnummer `20001397`, Fassung vom 30. Dezember 2026 (CC BY 4.0): § 7 (`LSB40029593`), § 11, § 12, § 14 (`LSB40029598`), § 24 (`LSB40029602`), § 28 (`LSB40029604`), § 38 (`LSB40029612`), § 48 (`LSB40029618`), § 51, § 63.
Der Text ist am 1. Jänner 2027 derselbe.

5 Bilder, die nacheinander gelesen werden; `gesamt` setzt sie zusammen.
Die Weichen kommen aus `SbgGVG.Genehmigung` (Land- und Forstwirtschaft) und `SbgGVG.Bauland`.

## Befunde

* **Befund:** Bei Bauland braucht es in Beschränkungsgebieten eine Anzeige; außerhalb, und dort bei Ausnahmen nach § 14 Abs 2 Z 1, 2, 6 oder 7, eine Selbsterklärung im Vertrag; bei Z 3 bis 5 eine Bescheinigung oder Bestätigung (§ 14 Abs 4, § 50 Abs 1).
* **Befund:** Die Ausnahme für Miteigentümer (§ 14 Abs 2 Z 6, § 24 Abs 2 Z 4) gilt nicht für den Erwerb durch Wohnungseigentümer; beim Wohnungskauf greift sie also nicht.
* **Befund:** Die Ausnahmen für die Familie sind beim Land- und Forstgrund eng: außer bei Ehegatten nur der ganze Betrieb oder das ganze Grundeigentum (§ 7 Abs 2 Z 1).

## Nicht modelliert

* Ob zugestimmt wird (§§ 8 ff, 25 ff), die Erklärungen und Fristen zur Nutzung (§§ 16 ff), Rechte an Gesellschaften.
* Die Bedingungen der Ausnahmen des § 7 Abs 2 im Einzelnen (in den Fragen gesammelt, auf der Seite beschrieben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Grunderwerb in Salzburg als Entscheidungsbaum | `sbg_land_wie_modell`, `sbg_bau_wie_modell`, `sbg_ausl_wie_modell`, `sbg_erben_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.SbgGVG.DiagrammKauf

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Grundlagen.Grunderwerb

inductive Blatt where
  | person
  | erbfall
  | bauweiter
  | weiter
  | erbenFrei
  | erbenZustimmung
  | erbenBau
  | mieteFrei
  | auslAnzeige
  | auslZustimmung
  | lfFrei
  | lfZustimmung
  | ohne
  | selbsterklaerung
  | anzeige
  | bescheinigung
  | offen
  deriving DecidableEq, Repr

def lg (n : Lean.Name) : String := docs `AustrianLawLean.SbgGVG.Genehmigung (`AustrianLawLean.SbgGVG.Genehmigung ++ n)
def lb (n : Lean.Name) : String := docs `AustrianLawLean.SbgGVG.Bauland (`AustrianLawLean.SbgGVG.Bauland ++ n)

def auslFrage : Baum Lage Blatt :=
  frageSicher "ausl" "Sind Sie (auch als Firma, Verein oder\nStiftung) Ausländer und nicht gleich-\ngestellt? (Gleichgestellt: EU-/EWR-\nFreiheiten, Staatsvertrag)" Lage.ausl "LSB40029602" (lb `auslaender24)
    (frageAusnahme "afam" "Sind Sie Ehegatte, eingetr. Partner,\nKind, Eltern, Großeltern oder Nachkomme\ndavon, Stief-, Wahl- oder Pflegekind\n(auch als deren Partner)?" Lage.nahe "LSB40029602" (lb `auslaender24)
      (.blatt .weiter)
      (frageAusnahme "apartner" "Erwerben Sie gemeinsam mit Ehegatten\noder eingetragenem Partner, der Öster-\nreicher (oder gleichgestellt) ist?" Lage.gemeinsam "LSB40029602" (lb `auslaender24)
        (.blatt .weiter)
        (frageAusnahme "asch" "Binnen 2 Jahren nach Scheidung, zwischen\nden früheren Partnern, zur Aufteilung?" Lage.trennung "LSB40029602" (lb `auslaender24)
          (.blatt .weiter)
          (frageAusnahme "amit" "Zwischen Miteigentümern, und Sie erwerben\nnicht als Wohnungseigentümer (Ausnahmen\nfür Partner und bis 10 %)?" Lage.miteigentum "LSB40029602" (lb `auslaender24)
            (.blatt .weiter)
            (frageAusnahme "amiete" "Miete für Ausbildung oder Beruf, Miete\nbis 6 Monate (zusammengezählt), oder eine\nandere Ausnahme der Tabelle, und ihre\nBedingung ist erfüllt?" Lage.sonst "LSB40029602" (lb `auslaender24)
              (.blatt .weiter)
              (frageSicher "beruf" "Wird es Ihr Hauptwohnsitz für die Arbeit\nhier oder den Ruhestand danach (auch\nfür nahe Angehörige)?" Lage.beruf "LSB40029604" (lb `auslaender24)
                (.blatt .auslAnzeige) (.blatt .auslZustimmung) (.blatt .offen)))))))
    (.blatt .weiter) (.blatt .offen)

def wasBaum : Baum Lage Blatt :=
  wasFrage "LSB40029598" (lb `Recht) (.blatt .person) (.blatt .person)
    (frageSicher "miete" "Land/Forst über 0,5 ha oder mit Gebäude,\nBauland über 10 Jahre, Wohnrecht mit Ver-\neinsbeitritt oder Anteilen, oder sind\nSie Ausländer (jede Miete oder Pacht)?" Lage.miete "LSB40029598" (lb `rechtAnzeige)
      (.blatt .person) (.blatt .mieteFrei) (.blatt .offen))
    (.blatt .erbfall)
    (.blatt .offen)

def erbBaum : Baum Lage Blatt :=
  frageAusnahme "todes" "Schenkung auf den Todesfall an jemanden,\nder nicht Partner, Kind, Eltern, Groß-\noder Urgroßeltern oder deren Nachkomme\nist?" Lage.todesfall "LSB40029612" (lb `erbschaft38)
    (.blatt .person)
    (frageAusnahme "kreis" "Ehegatte, eingetr. Partner, Kind, Eltern,\nGroßeltern oder Nachkommen davon, Urgroß-\neltern, Stief-, Wahl-, Pflegekind, Partner\ndavon, oder Anerbe eines Erbhofs?" Lage.nahe "LSB40029612" (lb `erbschaft38)
      (.blatt .erbenFrei)
      (frageAusnahme "emit" "Miteigentümer mit der verstorbenen\nPerson (nicht als Wohnungseigentümer,\naußer als ihr Partner darin)?" Lage.miteigentum "LSB40029612" (lb `erbschaft38)
        (.blatt .erbenFrei)
        (frageSicher "erblf" "Land- oder Forstgrund, oder sind Sie\nAusländer ohne Gleichstellung?" (fun l => Wertung.oder l.lf l.ausl) "LSB40029612" (lb `erbschaft38)
          (.blatt .erbenZustimmung)
          (frageSicher "erbbau" "Baugrund in einem Beschränkungsgebiet\nfür Zweitwohnungen?" (fun l => Wertung.und l.bau l.ort) "LSB40029612" (lb `erbschaft38)
            (.blatt .erbenBau) (.blatt .erbenFrei) (.blatt .offen))
          (.blatt .offen))))

def lfBaum : Baum Lage Blatt :=
  frageSicher "lf" "Land- oder Forstgrund? (auch mit Hofge-\nbäuden oder in den letzten 20 Jahren so\ngenutzt; gewidmetes Bauland nur mit\nHofbauten)" Lage.lf "LSB40029593" (lg `zustimmungspflicht)
    (frageAusnahme "lffam" "Unter Ehe- oder eingetr. Partnern, oder der\nganze Hof (ohne Betrieb: alle Felder) an Kinder,\nEltern, Großeltern, deren Nachkommen,\nStief- oder Wahlkinder (auch an deren\nEhe- oder eingetr. Partner), oder Wohnrecht\nfür die Person, die übergibt?" Lage.lfFam "LSB40029593" (lg `zustimmungspflicht)
      (.blatt .lfFrei)
      (frageAusnahme "lfmit" "Zwischen Miteigentümern, kein leistungs-\nfähiger Betrieb, und der Vertrag sagt\ndas ausdrücklich?" Lage.lfAnteil "LSB40029593" (lg `zustimmungspflicht)
        (.blatt .lfFrei)
        (frageAusnahme "lfpacht" "Pacht an Land- oder Forstwirt für seinen\nbestehenden Betrieb, mit ausdrücklicher\nBerufung auf die Ausnahme?" Lage.lfPacht "LSB40029593" (lg `zustimmungspflicht)
          (.blatt .lfFrei)
          (frageAusnahme "lfklein" "Ergänzung neben eigenem Grund, mit allen\nfrüheren Ergänzungen höchstens 1000 m²?" Lage.lfKlein "LSB40029593" (lg `zustimmungspflicht)
            (.blatt .lfFrei)
            (frageAusnahme "lfsonst" "Eine andere Ausnahme der Tabelle (z. B.\nAgrarbehörde, öffentlicher Zweck), und\nihre Bedingung ist erfüllt?" Lage.lfSonst "LSB40029593" (lg `zustimmungspflicht)
              (.blatt .lfFrei) (.blatt .lfZustimmung))))))
    (.blatt .bauweiter) (.blatt .offen)

def bauBaum : Baum Lage Blatt :=
  frageSicher "bau" "Baugrund, und nicht bloß Miete oder Pacht\nbis 10 Jahre? (Bauland oder bewohnbar\nbebaut; nicht Gewerbe-, Industrie- oder\nZweitwohnungsgebiet)" Lage.bau "LSB40029598" (lb `anzeigepflicht14)
    (frageSicher "zweitwohn" "Liegt es in einer Zweitwohnung-Beschrän-\nkungsgemeinde oder einem -gebiet?" Lage.ort "LSB40029598" (lb `anzeigepflicht14)
      (frageAusnahme "bfam" "Schenkung oder Übergabe an gesetzliche\nErben, und die übergebende Person hat es\n10 Jahre, oder wohnte 10 Jahre darin und\nvermietete nie anders gegen Geld?" Lage.bauFam "LSB40029598" (lb `anzeigepflicht14)
        (.blatt .selbsterklaerung)
        (frageAusnahme "bmit" "Zwischen Miteigentümern, und Sie erwerben\nnicht als Wohnungseigentümer (außer von\nIhrem Partner in der Eigentümerpartner-\nschaft)?" Lage.bauAnteil "LSB40029598" (lb `anzeigepflicht14)
          (.blatt .selbsterklaerung)
          (frageAusnahme "bgarage" "Nur Stellplätze oder Garagen, die eigene\nWohnungseigentumsobjekte sind, oder\nnur Flugplatzflächen?" Lage.bauGarage "LSB40029598" (lb `anzeigepflicht14)
            (.blatt .selbsterklaerung)
            (frageAusnahme "bklein" "Kauf oder Schenkung von höchstens 100 m²,\nangrenzend an eigenen Grund, der so noch\nnie erweitert wurde?" Lage.bauKlein "LSB40029598" (lb `anzeigepflicht14)
              (.blatt .bescheinigung)
              (frageAusnahme "bsonst" "Verkehr, Wasserbau, Rohstoffabbau oder\nHoheitsverwaltung, oder geringwertiges\nTrennstück (mit Bestätigung)?" Lage.bauSonst "LSB40029598" (lb `anzeigepflicht14)
                (.blatt .bescheinigung) (.blatt .anzeige))))))
      (.blatt .selbsterklaerung) (.blatt .offen))
    (.blatt .ohne) (.blatt .offen)

/-- Die Bilder zum Grund hintereinander. -/
def grund (l : Lage) : Blatt :=
  match auswerten l lfBaum with
  | .bauweiter => auswerten l bauBaum
  | b => b

/-- Alle Bilder hintereinander. -/
def gesamt (l : Lage) : Blatt :=
  match auswerten l wasBaum with
  | .person =>
    match auswerten l auslFrage with
    | .weiter => grund l
    | b => b
  | .erbfall =>
    match auswerten l erbBaum with
    | .person =>
      match auswerten l auslFrage with
      | .weiter => grund l
      | b => b
    | b => b
  | b => b

def Blatt.folge : Blatt → Folge
  | .person | .erbfall | .bauweiter => .offen
  | .weiter | .offen => .offen
  | .erbenFrei | .mieteFrei | .lfFrei | .ohne => .keine
  | .erbenZustimmung | .auslZustimmung | .lfZustimmung => .genehmigung
  | .erbenBau | .auslAnzeige | .anzeige => .anzeige
  | .selbsterklaerung => .erklaerung
  | .bescheinigung => .offen

def Blatt.kasten : Blatt → Kasten
  | .person => ⟨"person", "Weiter mit dem Bild\n‚Wer sind Sie?‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .erbfall => ⟨"erbfall", "Weiter mit dem Bild\n‚Erbschaft‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .bauweiter => ⟨"bauweiter", "Weiter mit dem Bild\n‚Bauland‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .weiter => ⟨"weiter", "Weiter mit dem Bild\n‚Welcher Grund?‘", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .erbenFrei => ⟨"erben-frei", "Keine Zustimmung nötig.", .ende, "LSB40029612", lb `erbschaft38⟩
  | .erbenZustimmung => ⟨"erben-zust", "Zustimmung nötig. Antrag binnen 3\nMonaten ab Einantwortung; binnen einem\nJahr verbüchern. Genehmigt wird, wenn\nnichts umgangen wird.", .ende, "LSB40029618", lb `erbschaft38⟩
  | .erbenBau => ⟨"erben-bau", "Die Regeln für Zweitwohnsitze gelten:\nAnzeige oder, bei einer Ausnahme,\nSelbsterklärung; Antrag binnen 3\nMonaten ab Einantwortung.", .ende, "LSB40029618", lb `erbschaft38⟩
  | .mieteFrei => ⟨"miete-frei", "Keine Zustimmung und keine Anzeige\nfür diese Miete oder Pacht.", .ende, "LSB40029598", lb `rechtAnzeige⟩
  | .auslAnzeige => ⟨"ausl-anzeige", "Anzeige an die Grundverkehrsbehörde\nbinnen 3 Monaten ab Vertrag, mit Frist\nfür die Nutzung. Die Behörde kann die\nBestätigung versagen. Regeln für Feld\nund Bauland gelten daneben.", .ende, "LSB40029604", lb `auslaender24⟩
  | .auslZustimmung => ⟨"ausl-zust", "Zustimmung nötig. Antrag binnen 3\nMonaten ab Vertrag. Bei Feld oder\nBauland gelten deren Regeln dazu.", .ende, "LSB40029602", lb `auslaender24⟩
  | .lfFrei => ⟨"lf-frei", "Keine Zustimmung nach § 7. Oft braucht\nder Grundbuchantrag eine Erklärung im\nVertrag oder eine Bescheinigung. Mit\nWohnhaus im Zweitwohnungsgebiet gilt\nauch das Bauland-Bild.", .ende, "LSB40029593", lg `zustimmungspflicht⟩
  | .lfZustimmung => ⟨"lf-zust", "Zustimmung nötig. Antrag binnen 3\nMonaten ab Vertrag bei der Grundver-\nkehrsbehörde. Vorher nicht durchführen.\nMit Wohnhaus im Zweitwohnungsgebiet gilt\nauch das Bauland-Bild.", .ende, "LSB40029618", lg `zustimmungspflicht⟩
  | .ohne => ⟨"ohne", "Keine Anzeige. Für das Grundbuch: im\nVertrag erklären, dass Sie kein Ausländer\nsind; bei Gewerbe-, Industrie-, Zweit-\nwohnungsgebiet und anderem Bauland ohne\nHofbauten auch die Widmung (mit Plan).", .ende, "LSB40029598", lb `anzeigepflicht14⟩
  | .selbsterklaerung => ⟨"selbst", "Keine Anzeige. Schreiben Sie in den\nVertrag die Selbsterklärung: kein\nBeschränkungsgebiet oder welche\nAusnahme gilt. Ohne sie kein Grundbuch.", .ende, "LSB40029598", lb `selbsterklaerung⟩
  | .anzeige => ⟨"anzeige", "Anzeige an den Grundverkehrsbeauftragten\nmit Erklärung zur Wohnnutzung, binnen\n3 Monaten ab Vertrag.", .ende, "LSB40029598", lb `anzeigepflicht14⟩
  | .bescheinigung => ⟨"bescheinigung", "Keine Anzeige. Fürs Grundbuch holen Sie\ndie Bescheinigung der/des Grundverkehrs-\nbeauftragten (bei Trennstücken die\nBestätigung des Vermessers oder\nVermessungsamts).", .ende, "LSB40029598", lb `anzeigepflicht14⟩
  | .offen => ⟨"offen", "Offen: Bringen Sie binnen 3 Monaten\nab Vertrag den Antrag oder die Anzeige\nbei der Grundverkehrsbehörde ein.\nFrist vorbei? Sofort nachholen.", .ende, "LSB40029618", lb `anzeigepflicht14⟩

def wasDiagramm : Diagramm :=
  zeichnen "Salzburg: Was bekommen Sie?\nUnsicher? Antrag binnen 3 Monaten." Blatt.kasten wasBaum

def personDiagramm : Diagramm :=
  zeichnen "Salzburg: Wer sind Sie?\nUnsicher bei einer Ausnahme? Dann nein." Blatt.kasten auslFrage

def erbDiagramm : Diagramm :=
  zeichnen "Salzburg: Erbschaft\nUnsicher bei einer Ausnahme? Dann nein." Blatt.kasten erbBaum

def lfDiagramm : Diagramm :=
  zeichnen "Salzburg: Welcher Grund?\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag oder Anzeige binnen 3 Monaten." Blatt.kasten lfBaum

def bauDiagramm : Diagramm :=
  zeichnen "Salzburg: Bauland\nUnsicher bei einer Ausnahme? Dann nein.\nAntrag oder Anzeige binnen 3 Monaten." Blatt.kasten bauBaum

/-! ## Vergleich mit dem Modell -/

open Genehmigung (Art Geschaeft)

/-- **Satz:** Die fünf Land- und Forst-Ausnahmefragen folgen `zustimmungspflicht`: Zustimmung genau dann, wenn keine greift. -/
theorem sbg_land_wie_modell (fam anteil pacht klein sonst : Bool) :
    (grund { leer with lf := .ja, lfFam := .ofBool fam, lfAnteil := .ofBool anteil, lfPacht := .ofBool pacht, lfKlein := .ofBool klein, lfSonst := .ofBool sonst } = .lfZustimmung ↔
      Genehmigung.zustimmungspflicht ⟨.eigentum, 100000, false, true, false, false, .ofBool (fam || anteil || pacht || klein || sonst)⟩ = .ja) := by
  cases fam <;> cases anteil <;> cases pacht <;> cases klein <;> cases sonst <;> decide

/-- **Satz:** Die Bauland-Weichen folgen `anzeigepflicht14` und `selbsterklaerung`; eine Ausnahme nur nach Z 3 bis 5 führt zur Bescheinigung. -/
theorem sbg_bau_wie_modell (ort fam anteil garage klein sonst : Bool) :
    let l : Lage := { leer with bau := .ja, ort := .ofBool ort, bauFam := .ofBool fam, bauAnteil := .ofBool anteil, bauGarage := .ofBool garage, bauKlein := .ofBool klein, bauSonst := .ofBool sonst }
    (grund l = .anzeige ↔ Bauland.anzeigepflicht14 .ja (.ofBool ort) .eigentum (.ofBool (fam || anteil || garage || klein || sonst)) = .ja) ∧
    (grund l = .selbsterklaerung ↔ Bauland.selbsterklaerung .ja (.ofBool ort) (.ofBool (fam || anteil || garage)) .eigentum = .ja) ∧
    (grund l = .bescheinigung ↔ ort = true ∧ (fam || anteil || garage) = false ∧ (klein || sonst) = true) := by
  cases ort <;> cases fam <;> cases anteil <;> cases garage <;> cases klein <;> cases sonst <;> decide

/-- **Satz:** Die Ausländer-Weichen folgen `auslaender24`. -/
theorem sbg_ausl_wie_modell (fam partner sch anteil miete beruf : Bool) :
    let l : Lage := { leer with ausl := .ja, nahe := .ofBool fam, gemeinsam := .ofBool partner, trennung := .ofBool sch, miteigentum := .ofBool anteil, sonst := .ofBool miete, beruf := .ofBool beruf }
    let ausn := fam || partner || sch || anteil || miete
    (gesamt l = .auslZustimmung ↔ Bauland.auslaender24 .ja (.ofBool ausn) (.ofBool beruf) = .zustimmung) ∧
    (gesamt l = .auslAnzeige ↔ Bauland.auslaender24 .ja (.ofBool ausn) (.ofBool beruf) = .anzeige) := by
  cases fam <;> cases partner <;> cases sch <;> cases anteil <;> cases miete <;> cases beruf <;> decide

/-- **Satz:** Beim Erwerb von Todes wegen folgt die Zustimmung `erbschaft38`. -/
theorem sbg_erben_wie_modell (kreis anteil lf : Bool) :
    (gesamt { leer with was := .erben, nahe := .ofBool kreis, miteigentum := .ofBool anteil, lf := .ofBool lf } = .erbenZustimmung ↔
      Bauland.erbschaft38 (.ofBool (kreis || anteil)) (.ofBool lf) = .ja) := by
  cases kreis <;> cases anteil <;> cases lf <;> decide

theorem sbg_jedes_blatt :
    [({ leer with was := .erben, nahe := .ja } : Lage), { leer with was := .erben, lf := .ja }, { leer with was := .erben, bau := .ja, ort := .ja },
      { leer with was := .miete }, { leer with ausl := .ja, beruf := .ja }, { leer with ausl := .ja }, { leer with lf := .ja, lfFam := .ja },
      { leer with lf := .ja }, leer, { leer with bau := .ja }, { leer with bau := .ja, ort := .ja }, { leer with bau := .ja, ort := .ja, bauKlein := .ja },
      { leer with was := .unklar }].map gesamt =
    [.erbenFrei, .erbenZustimmung, .erbenBau, .mieteFrei, .auslAnzeige, .auslZustimmung, .lfFrei, .lfZustimmung, .ohne, .selbsterklaerung, .anzeige,
      .bescheinigung, .offen] := by
  decide +kernel

theorem sbg_bilder :
    (wasDiagramm.Wohlgeformt ∧ personDiagramm.Wohlgeformt ∧ erbDiagramm.Wohlgeformt ∧ lfDiagramm.Wohlgeformt ∧ bauDiagramm.Wohlgeformt) ∧
    (alleKnotenVerlinkt wasDiagramm && alleKnotenVerlinkt personDiagramm && alleKnotenVerlinkt erbDiagramm && alleKnotenVerlinkt lfDiagramm && alleKnotenVerlinkt bauDiagramm) = true ∧
    [wasDiagramm, personDiagramm, erbDiagramm, lfDiagramm, bauDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) = [["was"], ["ausl"], ["todes"], ["lf"], ["bau"]] := by
  decide +kernel

end AustrianLawLean.SbgGVG.DiagrammKauf
