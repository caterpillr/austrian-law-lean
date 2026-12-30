import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.KFG.AuslaendischesKennzeichen
import AustrianLawLean.KFG.Autoimport
import AustrianLawLean.NoVAG.Abgabe
/-!
# Entscheidungsbaum ‚Auto aus dem Ausland: Was muss ich tun, fällt NoVA an?‘

Vier Bäume für Private: (1) ausländisches Kennzeichen (§§ 79, 82 Abs 8 KFG), (2) Papiere und Reihenfolge (§§ 28b, 31a, 37 KFG), (3) NoVA (§§ 1 bis 3, 6,
7, 11 NoVAG), (4) Umsatzsteuer beim neuen Fahrzeug (Art 1 Abs 7 bis 9, Art 20 Abs 2, Art 21 Abs 2 UStG). Fassung: RIS, Abfragen zum 30. Dezember 2026
und zum 1. Jänner 2027: § 82 KFG (`NOR40277038`), § 37 KFG (`NOR40279585`), § 1 NoVAG (`NOR40273764`), § 3 (`NOR40273766`, ab 2027 `NOR40281985`),
§ 6 (`NOR40279854`), § 7 (`NOR40273770`), Art 1 UStG (`NOR40254357`). Die Befreiungen nach § 3 Abs 1 Z 1 und Abs 2 Z 2 sind 2026 und 2027 inhaltlich
gleich.

## Befunde

* **Befund:** Eine Übersiedlung allein befreit nicht von der NoVA; das Gesetz kennt dafür keine Befreiung.
* **Befund:** Österreichische Erwerbsteuer setzt voraus, dass das neue Fahrzeug bei der Lieferung aus dem anderen Mitgliedstaat herkommt (Art 1
  Abs 2 Z 1 und Abs 7 UStG). Wer es dort zugelassen und benutzt hat und erst später übersiedelt, erwirbt hier nichts; war Österreich schon beim
  Kauf das Ziel, bleibt es offen.

## Zweifel

* Die Erklärung beim Drittlandsfahrzeug (Zoll) folgt den Zollvorschriften, die hier nicht gelesen sind; der Kasten nennt nur die Reihenfolge.
* Ob ein Motorrad oder ein Lastwagen unter § 2 NoVAG fällt, bleibt im Kasten offen.

## Nicht modelliert

* Die Höhe der NoVA (`NoVAG.Tarif`), die Vergütungen nach §§ 12, 12a, 12b (Taxi, Fahrschule, Ausfuhr), Feuerwehr und Diplomaten, ukrainische Kennzeichen,
  Zoll und Einfuhrumsatzsteuer, Unternehmer, Versicherung und motorbezogene Versicherungssteuer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28a bis 31a, 37, 79, 82 Abs 8 KFG, §§ 1, 3, 11 NoVAG als Entscheidungsbaum | `auto_nova_wie_modell`, `auto_monat_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.KFG.DiagrammAutoimport

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

inductive Blatt where
  | standortOffen | monat
  | zoll | schritte | einzeln | papierOffen
  | artOffen | keineSchon | keineElektro | behindert | nova | novaOffen
  | ust | keineUst | ustOffen
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  /-- Hauptwohnsitz oder Firmensitz in Österreich. -/
  wohnsitz : Wertung
  /-- Ist nachgewiesen, dass der dauernde Standort im Ausland liegt? -/
  gegenbeweis : Wertung
  drittland : Wertung
  coc : Wertung
  einzeln : Wertung
  /-- Pkw, Kombi bis 3,5 t für Personen oder Motorrad über 125 Kubikzentimeter. -/
  art : Wertung
  /-- Schon hier zugelassen, NoVA bezahlt, nicht befreit und nicht vergütet. -/
  schonBezahlt : Wertung
  elektro : Wertung
  behindert : Wertung
  /-- In einem EU-Staat gekauft und beim Kauf neu (höchstens 6 Monate oder 6 000 km). -/
  neuEU : Wertung
  /-- ja: mit dem Kauf hergekommen; nein: dort zugelassen und benutzt, später übersiedelt, Österreich nie geplant; offen: anders oder unklar. -/
  hergebracht : Wertung

def link (m n : Lean.Name) : String := docs m (m ++ n)
def urlStandort : String := link `AustrianLawLean.KFG.AuslaendischesKennzeichen `standortHier
def urlImport : String := link `AustrianLawLean.KFG.Autoimport `papierReicht
def urlNova : String := link `AustrianLawLean.NoVAG.Abgabe `ergebnis
def urlUst : String := link `AustrianLawLean.NoVAG.Abgabe `bruttoPreis

def nor82 : String := "NOR40277038"
def nor37 : String := "NOR40279585"
def nor1 : String := "NOR40273764"
def nor3 : String := "NOR40273766"
def norUst : String := "NOR40254357"
def nor31a : String := "NOR40251897"
def nor79 : String := "NOR40279592"
def nor11 : String := "NOR40273773"

def jn (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein offen : Baum Lage Blatt) : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "unklar"
  .frage { id, text, nor, url, zahl := 3, antwort := fun i => antwort i, wert := fun l => stelle (wert l) } (drei ja nein offen)

/-- Bild 1: Darf ich mit dem ausländischen Kennzeichen fahren? -/
def kennzeichenBaum : Baum Lage Blatt :=
  jn "wohnsitz" "Haben Sie (oder Ihre\nFirma) den Hauptwohnsitz\noder Sitz in Österreich?" Lage.wohnsitz nor82 urlStandort
    (jn "beweis" "Können Sie beweisen,\ndass das Auto dauernd\nim Ausland steht?" Lage.gegenbeweis nor82 urlStandort
      (.blatt .standortOffen) (.blatt .monat) (.blatt .monat))
    (.blatt .standortOffen) (.blatt .monat)

/-- Bild 2: Papiere und Reihenfolge. -/
def papierBaum : Baum Lage Blatt :=
  jn "drittland" "Kommt das Auto aus\neinem Land außerhalb\nder EU?" Lage.drittland nor37 urlImport (.blatt .zoll)
    (jn "coc" "Haben Sie die COC-\nBescheinigung (oder den\nausländischen Schein,\nwenn sie dort eingezogen\nwurde)?" Lage.coc nor37 urlImport (.blatt .schritte)
      (jn "einzeln" "Ist es im Ausland nur\neinzeln genehmigt?" Lage.einzeln nor37 urlImport (.blatt .einzeln) (.blatt .papierOffen) (.blatt .papierOffen))
      (.blatt .papierOffen))
    (.blatt .papierOffen)

/-- Bild 3: Fällt NoVA an? -/
def novaBaum : Baum Lage Blatt :=
  jn "art" "Pkw, Kombi bis 3,5 t\nfür Personen oder\nMotorrad über 125 cm³?" Lage.art nor1 urlNova
    (jn "schon" "War es schon in\nÖsterreich zugelassen,\nNoVA voll bezahlt, nicht\nbefreit und nie\nzurückbekommen?" Lage.schonBezahlt nor1 urlNova (.blatt .keineSchon)
      (jn "elektro" "Elektro oder Wasserstoff\nmit 0 g CO2 je km?" Lage.elektro nor3 urlNova (.blatt .keineElektro)
        (jn "behindert" "Für die Fortbewegung\neines Menschen mit\nBehinderung, mit Befreiung\nvon der motorbezogenen\nVersicherungssteuer?" Lage.behindert nor3 urlNova (.blatt .behindert)
          (.blatt .nova) (.blatt .novaOffen))
        (.blatt .novaOffen))
      (.blatt .novaOffen))
    (.blatt .artOffen) (.blatt .novaOffen)

def herkunftFrage : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "ja" else if i = 1 then "nein: dort\nbenutzt, später\nübersiedelt, nie\ngeplant" else "anders,\nunklar oder\nschon geplant"
  let wert : Lage → Fin 3 := fun l => stelle l.hergebracht
  .frage { id := "herkunft", text := "Kam es gleich mit dem Kauf\nhierher (geliefert oder\nselbst hergebracht)?", nor := norUst, url := urlUst, zahl := 3, antwort := fun i => antwort i, wert := wert }
    (drei (.blatt .ust) (.blatt .keineUst) (.blatt .ustOffen))

/-- Bild 4: Umsatzsteuer beim neuen Fahrzeug. -/
def ustBaum : Baum Lage Blatt :=
  jn "neuEU" "In einem EU-Staat gekauft\nund beim Kauf neu (seit\nErstinbetriebnahme höchstens\n6 Monate oder höchstens\n6 000 km)?" Lage.neuEU norUst urlUst
    herkunftFrage
    (.blatt .keineUst) (.blatt .ustOffen)

def Blatt.text : Blatt → String
  | .standortOffen => "Offen: Höchstens ein Jahr\nab Einreise, mit Ver-\nsicherung und Unter-\nscheidungszeichen. Im\nZweifel bei der Behörde\nfragen."
  | .monat => "Nur ein Monat ab der\nersten Einreise (Ausreise\nunterbricht nicht); zweiter\nMonat nur, wenn Anmelden\nnicht möglich war. Danach\nSchein und Tafeln bei der\nBehörde abgeben."
  | .zoll => "Zuerst beim Zoll einführen\n(Abgaben, Einfuhrumsatz-\nsteuer; beim Umzug kann das\nabgabenfrei sein, vorher\nfragen). Dann Genehmigung\n(ohne EU-Typgenehmigung:\nEinzelgenehmigung), Zulassung\nund NoVA (Bild 3)."
  | .schritte => "1. Daten in die Genehmigungs-\ndatenbank (Hersteller-\nVertreter, höchstens 180 Euro,\nsonst Landeshauptmann).\n2. Pickerl, wenn fällig.\n3. Versicherung. 4. Zulassen\n(gesperrt? Dann zuerst zum\nFinanzamt). 5. NoVA (Bild 3)."
  | .einzeln => "Offen: Einzelgenehmigung\nbeim Landeshauptmann\nbeantragen. Die auslän-\ndische wird nur unter\nBedingungen anerkannt."
  | .papierOffen => "Offen: Hersteller oder\nLandeshauptmann fragen,\nwelche Bescheinigung\nnötig ist, vor der\nZulassung."
  | .artOffen => "Offen: Etwa Lkw\noder kleines Motor-\nrad. Vor dem\nZulassen beim\nFinanzamt fragen."
  | .keineSchon => "Keine NoVA.\nZahlungsnachweis\naufheben. Neu in der\nEU gekauft und gleich\nhergebracht? Beim\nFinanzamt fragen (NoVA,\nUmsatzsteuer)."
  | .keineElektro => "Keine NoVA.\nZulassen wie in\nBild 2. Neu in der EU\ngekauft und gleich\nhergebracht: 20 %\nUmsatzsteuer\n(Bild 4)."
  | .behindert => "Befreit, wenn die\nBescheinigung in\nzwei Wochen ab\nZulassung beim\nFinanzamt ist und\ndas Auto gesperrt\nwird. Sonst NoVA."
  | .nova => "NoVA fällt an, auch\nbeim Übersiedeln.\nAnmelden, zahlen:\nFinanzamt Österreich,\nein Monat nach der\nZulassung. Ohne Zu-\nlassung benutzt: Die\nSchuld entsteht schon\nbeim Hereinbringen."
  | .novaOffen => "Offen: Vorher beim\nFinanzamt fragen.\nNicht mit Befreiung\nrechnen."
  | .ust => "20 % Umsatzsteuer selbst\nerklären und zahlen, binnen\neinem Monat nach Entstehen\nder Schuld. Der Verkäufer\nverrechnet sie nicht."
  | .keineUst => "Keine österreichische\nErwerbsteuer. Aus einem\nLand außerhalb der EU:\nAbgaben beim Zoll."
  | .ustOffen => "Offen: Kaufbeleg, Erst-\nzulassung und Kilometer-\nstand prüfen. Im Zweifel\nbeim Finanzamt fragen."

def Blatt.kennung : Blatt → String
  | .standortOffen => "k-offen" | .monat => "k-monat" | .zoll => "p-zoll" | .schritte => "p-schritte" | .einzeln => "p-einzeln"
  | .papierOffen => "p-offen" | .artOffen => "n-art" | .keineSchon => "n-schon" | .keineElektro => "n-elektro" | .behindert => "n-beh"
  | .nova => "n-nova" | .novaOffen => "n-offen" | .ust => "u-ja" | .keineUst => "u-nein" | .ustOffen => "u-offen"

def Blatt.norm : Blatt → String
  | .standortOffen => nor79
  | .monat => nor82
  | .zoll | .schritte | .papierOffen => nor37
  | .einzeln => nor31a
  | .artOffen | .keineSchon => nor1
  | .keineElektro | .behindert | .novaOffen => nor3
  | .nova => nor11
  | .ust | .keineUst | .ustOffen => norUst

def Blatt.url : Blatt → String
  | .standortOffen | .monat => urlStandort
  | .zoll | .schritte | .einzeln | .papierOffen => urlImport
  | .artOffen | .keineSchon | .keineElektro | .behindert | .nova | .novaOffen => urlNova
  | .ust | .keineUst | .ustOffen => urlUst

def Blatt.kasten (b : Blatt) : Kasten := ⟨b.kennung, b.text, .ende, b.norm, b.url⟩

def kennzeichenDiagramm : Diagramm := zeichnen "Darf ich mit dem ausländischen Kennzeichen fahren?" Blatt.kasten kennzeichenBaum
def papierDiagramm : Diagramm := zeichnen "Anmelden: Papiere und Reihenfolge" Blatt.kasten papierBaum
def novaDiagramm : Diagramm := zeichnen "Fällt NoVA an?" Blatt.kasten novaBaum
def ustDiagramm : Diagramm := zeichnen "Umsatzsteuer bei Neufahrzeugen (für Private)" Blatt.kasten ustBaum

/-! ## Vergleich mit den Modellen -/

def lageAus (elektro behindert : Bool) : Lage :=
  { wohnsitz := .ja, gegenbeweis := .nein, drittland := .nein, coc := .ja, einzeln := .nein, art := .ja, schonBezahlt := .nein,
    elektro := .ofBool elektro, behindert := .ofBool behindert, neuEU := .nein, hergebracht := .nein }

/-- **Satz (§ 3 NoVAG):** Für einen noch nicht hier zugelassenen Pkw (133 oder 0 g CO2, mit und ohne Behindertenbescheinigung) erscheint ‚NoVA fällt
    an‘ genau dann, wenn das Modell steuerpflichtig rechnet. -/
theorem auto_nova_wie_modell (e b : Bool) :
    auswerten (lageAus e b) novaBaum = .nova ↔
      NoVAG.Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some (if e then 0 else 133), bemessungsgrundlage := 3000000 }
        { behindertenBescheinigung := b } = .steuerpflichtig 205000 := by
  cases e <;> cases b <;> decide

/-- **Satz (§ 82 Abs 8):** Mit Wohnsitz in Österreich erscheint der Kasten ‚höchstens ein Jahr‘ genau dann, wenn das Modell den Standort im Ausland
    sieht (Gegenbeweis geführt). -/
theorem auto_monat_wie_modell (g : Wertung) :
    auswerten { lageAus false false with gegenbeweis := g } kennzeichenBaum = .standortOffen ↔
      AuslaendischesKennzeichen.standortHier .wohntHier g = .nein := by
  cases g <;> decide

/-- **Satz:** Die 180 Euro im Kasten sind der Höchstbetrag des Modells, und der Monat ist die Frist des Modells. -/
theorem auto_betraege_wie_modell :
    Autoimport.entgeltHoechstensCent = 18000 ∧
    AuslaendischesKennzeichen.monatsende ⟨false, ⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩⟩ = ⟨2027, 4, 10⟩ := by decide

/-- **Satz:** ‚Keine NoVA‘ und ‚keine Umsatzsteuer‘ erscheinen nur, wenn die Merkmale bejaht oder verneint sind; ‚unklar‘ führt nie dorthin. -/
theorem auto_entwarnung_nur_mit_merkmalen (l : Lage) :
    (auswerten l novaBaum = .keineSchon → l.art = .ja ∧ l.schonBezahlt = .ja) ∧
    (auswerten l novaBaum = .keineElektro → l.art = .ja ∧ l.schonBezahlt = .nein ∧ l.elektro = .ja) ∧
    (auswerten l ustBaum = .keineUst → l.neuEU = .nein ∨ (l.neuEU = .ja ∧ l.hergebracht = .nein)) := by
  obtain ⟨wohnsitz, gegen, dritt, coc, einzeln, art, schon, elektro, beh, neu, her⟩ := l
  cases art <;> cases schon <;> cases elektro <;> cases beh <;> cases neu <;> cases her <;> simp [novaBaum, ustBaum, herkunftFrage, jn, auswerten, drei, stelle]

theorem auto_jedes_blatt :
    [Blatt.standortOffen, .monat].all (kennzeichenBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.zoll, .schritte, .einzeln, .papierOffen].all (papierBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.artOffen, .keineSchon, .keineElektro, .behindert, .nova, .novaOffen].all (novaBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.ust, .keineUst, .ustOffen].all (ustBaum.alleBlaetter.contains ·) = true := by decide +kernel

theorem auto_offen_sichtbar : offeneGezeichnet Blatt.kasten [kennzeichenBaum, papierBaum, novaBaum, ustBaum] = true := by decide +kernel

theorem auto_anfang :
    [kennzeichenDiagramm, papierDiagramm, novaDiagramm, ustDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["wohnsitz"], ["drittland"], ["art"], ["neuEU"]] := by decide +kernel

theorem auto_verlinkt : [kennzeichenDiagramm, papierDiagramm, novaDiagramm, ustDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem auto_wohlgeformt : kennzeichenDiagramm.Wohlgeformt ∧ papierDiagramm.Wohlgeformt ∧ novaDiagramm.Wohlgeformt ∧ ustDiagramm.Wohlgeformt := by
  decide +kernel

end AustrianLawLean.KFG.DiagrammAutoimport
