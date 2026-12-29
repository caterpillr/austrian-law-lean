import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.BAO.Beschwerde
import AustrianLawLean.BAO.Aussetzung212a
import AustrianLawLean.BAO.Beschwerdewirkung254

/-!
# Entscheidungsbaum ‚Bescheid vom Finanzamt: Beschwerde, und muss ich trotzdem zahlen?‘

Der Baum folgt §§ 245, 249, 250, 254, 262, 264 und 212a BAO (`NOR40145084`, `NOR40145087`, `NOR40145088`, `NOR40145091`, `NOR40263547`, `NOR40189978`, `NOR40246309`), Stand
29. Dezember 2026. Fristen und Aussetzung kommen aus den Modellen; die Vergleichssätze stehen unten. Unbekanntes führt zu einem Rat, nie zu einem Ja oder Nein.

## Befunde

* **Befund:** Die Beschwerde hält die Zahlung nicht auf; erst der Antrag auf Aussetzung der Einhebung verhindert Einbringungsmaßnahmen (`finanzamt_beschwerde_sperrt_nicht`).
* **Befund:** Ohne Nachforderung aus einer Abweichung von der Erklärung (oder ohne Erklärung) wird ein Aussetzungsantrag zurückgewiesen (`finanzamt_zurueck_wie_modell`).

## Zweifel

* Ob die Beschwerde wenig erfolgversprechend ist oder das Verhalten die Einbringlichkeit gefährdet, sind Wertungen; der Baum fragt nach der eigenen Einschätzung und endet bei Unklarheit offen.
* Ist die Gefährdung offen und die Beschwerde offensichtlich aussichtslos, sagt das Modell nichts auszusetzen, der Baum bleibt bei `offen` und rät zum Antrag.
* Die Beschwerdefrist kann durch einen Antrag auf Begründung oder auf Verlängerung gehemmt sein (§ 245 Abs 2 bis 4); der Baum fragt danach nicht, die Box nennt es.

## Nicht modelliert

* Zahlungserleichterungen (§ 212), Aussetzung nach § 212a Abs 2a, Insolvenzverfahren als Zurückweisungsgrund, Säumniszuschläge im Einzelnen, Beschwerde ans Höchstgericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bescheid vom Finanzamt: Beschwerde und Zahlung, als Entscheidungsbaum | `finanzamt_frist_wie_modell`, `finanzamt_vorlage_wie_modell`, `finanzamt_zahlen_wie_modell`, `finanzamt_zurueck_wie_modell`, `finanzamt_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.BAO.DiagrammFinanzamt

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen

/-- Was das Finanzamt geschickt hat. -/
inductive Schreiben where
  | bescheid
  | vorentscheidung
  | anderes
  deriving DecidableEq, Repr

/-- Was man über den Fall weiß; alles darf unbekannt sein. -/
structure Lage where
  schreiben : Schreiben
  /-- Ist seit der Zustellung mehr als ein Monat vergangen? -/
  fristVorbei : Wertung
  /-- Halten Sie den Bescheid oder die Vorentscheidung für falsch? -/
  falsch : Wertung
  /-- Haben Sie eine Beschwerde eingebracht oder werden Sie das tun? -/
  beschwerde : Wertung
  /-- Verlangt das Amt mehr, weil es von Ihrer Erklärung abweicht oder keine da ist? -/
  nachforderung : Wertung
  /-- Zielt Ihr Verhalten darauf, dass das Geld nicht einbringlich wird? -/
  gefaehrdung : Wertung
  /-- Ist die Beschwerde offensichtlich wenig erfolgversprechend? -/
  aussichtslos : Wertung

/-- Die Ergebnisse. -/
inductive Blatt where
  | bescheidSpaet
  | zahlen
  | beschwerde
  | vorSpaet
  | vorEnde
  | vorlage
  | keineBeschwerde
  | keineNachforderung
  | keineAussetzung
  | antrag
  | antragOffen
  | nachfragen
  deriving DecidableEq, Repr

def link (m n : Lean.Name) : String := docs m (m ++ n)

def urlFrist : String := link `AustrianLawLean.BAO.Beschwerde `monatsfristEnde
def urlVorlage : String := link `AustrianLawLean.BAO.Beschwerde `vorlageantragFristEnde
def urlSperre : String := link `AustrianLawLean.BAO.Beschwerdewirkung254 `einbringungsmassnahmenGesperrt
def urlAussetzung : String := link `AustrianLawLean.BAO.Aussetzung212a `aussetzung
def urlPruefen : String := link `AustrianLawLean.BAO.Aussetzung212a `antragPruefen

def artFrage : Frage Lage :=
  { id := "art", text := "Was haben Sie vom Finanzamt\nbekommen?", zahl := 3
    antwort := fun i => if i = 0 then "Bescheid" else if i = 1 then "Beschwerde-\nvorent-\nscheidung" else "anderes"
    wert := fun l => match l.schreiben with | .bescheid => 0 | .vorentscheidung => 1 | .anderes => 2
    nor := "NOR40145084", url := urlFrist }

def baum : Baum Lage Blatt :=
  .frage artFrage fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "b-frist" "Ist seit der Zustellung mehr\nals ein Monat vergangen?" Lage.fristVorbei "NOR40145084" urlFrist .nachfragen
        (.blatt .bescheidSpaet)
        (.fragen2 "b-falsch" "Halten Sie den Bescheid\nfür falsch?" Lage.falsch "NOR40145088" urlFrist .nachfragen
          (.blatt .beschwerde) (.blatt .zahlen))
    | ⟨1, _⟩ => .fragen2 "v-frist" "Ist seit der Zustellung mehr\nals ein Monat vergangen?" Lage.fristVorbei "NOR40189978" urlVorlage .nachfragen
        (.blatt .vorSpaet)
        (.fragen2 "v-falsch" "Wollen Sie, dass das\nGericht entscheidet?" Lage.falsch "NOR40189978" urlVorlage .nachfragen
          (.blatt .vorlage) (.blatt .vorEnde))
    | ⟨_, _⟩ => .blatt .nachfragen

def zahlenBaum : Baum Lage Blatt :=
  .fragen2 "z-beschwerde" "Haben Sie gegen den Bescheid\nBeschwerde erhoben?" Lage.beschwerde "NOR40246309" urlPruefen .nachfragen
    (.fragen2 "z-nachf" "Verlangt das Amt mehr als nach\nIhrer Erklärung (oder gab es\nkeine Erklärung)?" Lage.nachforderung "NOR40246309" urlPruefen .nachfragen
      (.fragen2 "z-gefahr" "Tun Sie etwas, damit das Amt\ndas Geld schwer bekommt?" Lage.gefaehrdung "NOR40246309" urlAussetzung .antragOffen
        (.blatt .keineAussetzung)
        (.fragen2 "z-aussicht" "Ist Ihre Beschwerde klar\naussichtslos?" Lage.aussichtslos "NOR40246309" urlAussetzung .antragOffen
          (.blatt .keineAussetzung) (.blatt .antrag)))
      (.blatt .keineNachforderung))
    (.blatt .keineBeschwerde)

def Blatt.kasten : Blatt → Kasten
  | .bescheidSpaet => ⟨"b-spaet", "Zu spät, außer Sie haben rechtzeitig\neine Verlängerung beantragt. War die\nZustellung falsch oder waren Sie weg,\nsofort beim Amt nachfragen.", .ende, "NOR40145084", urlFrist⟩
  | .zahlen => ⟨"b-zahlen", "Zahlen Sie zum Fälligkeitstag,\nder im Bescheid steht.\nSonst kommt ein Säumniszuschlag.", .ende, "NOR40145091", urlSperre⟩
  | .beschwerde => ⟨"b-besch", "Beschwerde binnen einem Monat beim\nFinanzamt: Bescheid nennen, was\nfalsch ist, was Sie wollen, Gründe.\nSie hält die Zahlung nicht auf:\nsiehe zweites Bild.", .ende, "NOR40145088", link `AustrianLawLean.BAO.Beschwerde246 `maengel⟩
  | .vorSpaet => ⟨"v-spaet", "Zu spät, außer Sie haben rechtzeitig\neine Verlängerung beantragt. Die\nVorentscheidung bleibt. Fragen Sie\nsofort beim Amt nach.", .ende, "NOR40189978", urlVorlage⟩
  | .vorEnde => ⟨"v-ende", "Nichts tun: die Vorentscheidung\nerledigt die Beschwerde.", .ende, "NOR40189978", urlVorlage⟩
  | .vorlage => ⟨"v-vorlage", "Vorlageantrag binnen einem Monat,\ndie Vorentscheidung dabei nennen.\nDann entscheidet das Gericht.", .ende, "NOR40189978", urlVorlage⟩
  | .keineBeschwerde => ⟨"z-nobesch", "Ohne Beschwerde gibt es keine\nAussetzung. Zahlen Sie rechtzeitig.", .ende, "NOR40246309", urlPruefen⟩
  | .keineNachforderung => ⟨"z-nonach", "Aussetzung geht nicht. Zahlen Sie,\noder fragen Sie beim Amt nach\nRaten oder Stundung.", .ende, "NOR40246309", urlPruefen⟩
  | .keineAussetzung => ⟨"z-keine", "Aussetzung wird nicht bewilligt.\nZahlen Sie, oder fragen Sie nach\nRaten oder Stundung.", .ende, "NOR40246309", urlAussetzung⟩
  | .antrag => ⟨"z-antrag", "Aussetzung der Einhebung beantragen,\nmit dem Betrag und wie Sie rechnen.\nAm besten gleich mit der Beschwerde.\nLehnt das Amt ab, haben Sie noch\neinen Monat zum Zahlen.", .ende, "NOR40246309", urlAussetzung⟩
  | .antragOffen => ⟨"z-offen", "Offen: das Amt beurteilt das.\nStellen Sie den Antrag trotzdem.\nBei Ablehnung haben Sie meist noch\neinen Monat zum Zahlen.", .ende, "NOR40246309", urlAussetzung⟩
  | .nachfragen => ⟨"nach", "Noch offen. Nehmen Sie das Schreiben\nmit dem Zustelldatum mit und lassen\nSie sich beraten.", .ende, "NOR40145084", urlFrist⟩

def bescheidDiagramm : Diagramm := zeichnen "Bescheid vom Finanzamt. Unklar? Dann nachfragen." Blatt.kasten baum
def zahlenDiagramm : Diagramm := zeichnen "Muss ich trotz Beschwerde zahlen? Unklar? Dann nachfragen." Blatt.kasten zahlenBaum

/-! ## Vergleich mit den Modellen -/

/-- **Satz:** Die Frist für die Beschwerde rechnet `BAO.Beschwerde.monatsfristEnde` (mit Hemmung); der Baum führt je nach Ablauf zur Beschwerde oder zum Hinweis ‚zu spät‘. -/
theorem finanzamt_frist_wie_modell (k : Kalender) (beginn heute : Tag) (h : Option Beschwerde.Hemmung) :
    auswerten ⟨.bescheid, .ofBool (decide (Beschwerde.monatsfristEnde k beginn h < heute)), .ja, .nein, .nein, .nein, .nein⟩ baum =
      (if Beschwerde.monatsfristEnde k beginn h < heute then Blatt.bescheidSpaet else .beschwerde) := by
  by_cases hh : Beschwerde.monatsfristEnde k beginn h < heute
  · rw [if_pos hh, decide_eq_true hh]; decide +kernel
  · rw [if_neg hh, decide_eq_false hh]; decide +kernel

/-- **Satz:** Der Vorlageantrag folgt `BAO.Beschwerde.vorlageantragFristEnde`. -/
theorem finanzamt_vorlage_wie_modell (k : Kalender) (beginn heute : Tag) (h : Option Beschwerde.Hemmung) :
    auswerten ⟨.vorentscheidung, .ofBool (decide (Beschwerde.vorlageantragFristEnde k beginn h < heute)), .ja, .ja, .nein, .nein, .nein⟩ baum =
      (if Beschwerde.vorlageantragFristEnde k beginn h < heute then Blatt.vorSpaet else .vorlage) := by
  by_cases hh : Beschwerde.vorlageantragFristEnde k beginn h < heute
  · rw [if_pos hh, decide_eq_true hh]; decide +kernel
  · rw [if_neg hh, decide_eq_false hh]; decide +kernel

/-- Die Lage des Aussetzungsantrags zu den zwei Wertungen: 1.000 € Nachforderung, ebenso viel Herabsetzung bei Stattgabe. -/
def antragslage (gefaehrdung aussichtslos : Wertung) : Aussetzung212a.Antragslage :=
  ⟨true, 100000, 100000, (match aussichtslos with | .ja => some ⟨100000, 0⟩ | .nein => some ⟨0, 0⟩ | .offen => none), 0, gefaehrdung⟩

/-- **Satz:** Bei Nachforderung folgt der Baum `BAO.Aussetzung212a.aussetzung`: nichts, offen oder ein Betrag. Ausgenommen ist nur der Fall ‚Gefährdung offen und klar aussichtslos‘, in dem der Baum offen bleibt. -/
theorem finanzamt_zahlen_wie_modell (g a : Wertung) (h : ¬ (g = .offen ∧ a = .ja)) :
    auswerten ⟨.bescheid, .nein, .ja, .ja, .ja, g, a⟩ zahlenBaum =
      (match Aussetzung212a.aussetzung (antragslage g a) with
        | .offen => Blatt.antragOffen
        | .cent 0 => .keineAussetzung
        | .cent _ => .antrag) := by
  cases g <;> cases a <;> first | (exact absurd ⟨rfl, rfl⟩ h) | decide +kernel

/-- **Satz:** Ohne Beschwerde oder ohne Nachforderung führt der Baum dorthin, wo `antragPruefen` den Antrag zurückweist. -/
theorem finanzamt_zurueck_wie_modell (beschwerde nachforderung : Bool) :
    (Aussetzung212a.antragPruefen ⟨2026, 12, 29⟩ beschwerde nachforderung false false = some .zurueckzuweisen) ↔
      (auswerten ⟨.bescheid, .nein, .ja, .ofBool beschwerde, .ofBool nachforderung, .nein, .nein⟩ zahlenBaum = .keineBeschwerde ∨
       auswerten ⟨.bescheid, .nein, .ja, .ofBool beschwerde, .ofBool nachforderung, .nein, .nein⟩ zahlenBaum = .keineNachforderung) := by
  cases beschwerde <;> cases nachforderung <;> decide +kernel

/-- **Satz:** Die Beschwerde selbst sperrt keine Einbringung; ein offener Aussetzungsantrag sperrt sie. -/
theorem finanzamt_beschwerde_sperrt_nicht :
    Beschwerdewirkung254.einbringungsmassnahmenGesperrt ⟨false, false, .nein, false⟩ = .nein ∧
    Beschwerdewirkung254.einbringungsmassnahmenGesperrt ⟨true, false, .nein, false⟩ = .ja := by decide +kernel

/-- **Satz:** Ein Monat für Beschwerde und Vorlageantrag: Zustellung am 4. Dezember 2026, Ende am 4. Jänner 2027. -/
theorem finanzamt_zahlen :
    Beschwerde.monatsfristEnde kalender2026 (tagNr 2026 12 4) none = tagNr 2027 1 4 ∧
    Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) none = tagNr 2027 1 4 ∧
    Aussetzung212a.nachfristNachAbweisungEnde kalender2026 true false ⟨2026, 12, 4⟩ = some (tagNr 2027 1 4) := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem finanzamt_jedes_blatt :
    [(⟨.bescheid, .ja, .ja, .ja, .ja, .nein, .nein⟩ : Lage), ⟨.bescheid, .nein, .nein, .ja, .ja, .nein, .nein⟩, ⟨.bescheid, .nein, .ja, .ja, .ja, .nein, .nein⟩,
      ⟨.vorentscheidung, .ja, .ja, .ja, .ja, .nein, .nein⟩, ⟨.vorentscheidung, .nein, .nein, .ja, .ja, .nein, .nein⟩, ⟨.vorentscheidung, .nein, .ja, .ja, .ja, .nein, .nein⟩,
      ⟨.anderes, .nein, .nein, .ja, .ja, .nein, .nein⟩].map (auswerten · baum) =
      [.bescheidSpaet, .zahlen, .beschwerde, .vorSpaet, .vorEnde, .vorlage, .nachfragen] ∧
    [(⟨.bescheid, .nein, .ja, .nein, .ja, .nein, .nein⟩ : Lage), ⟨.bescheid, .nein, .ja, .ja, .nein, .nein, .nein⟩, ⟨.bescheid, .nein, .ja, .ja, .ja, .ja, .nein⟩,
      ⟨.bescheid, .nein, .ja, .ja, .ja, .nein, .nein⟩, ⟨.bescheid, .nein, .ja, .ja, .ja, .offen, .nein⟩, ⟨.bescheid, .nein, .ja, .offen, .ja, .nein, .nein⟩].map (auswerten · zahlenBaum) =
      [.keineBeschwerde, .keineNachforderung, .keineAussetzung, .antrag, .antragOffen, .nachfragen] := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem finanzamt_anfang :
    (bescheidDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["art"] ∧
    (zahlenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["z-beschwerde"] := by decide +kernel

/-- **Satz:** Jeder Kasten führt zum Recht. -/
theorem finanzamt_verlinkt : alleKnotenVerlinkt bescheidDiagramm = true ∧ alleKnotenVerlinkt zahlenDiagramm = true := by decide +kernel

theorem finanzamt_wohlgeformt : bescheidDiagramm.Wohlgeformt ∧ zahlenDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.BAO.DiagrammFinanzamt
