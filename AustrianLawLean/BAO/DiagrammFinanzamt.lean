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
* Zuerst wird die Erfolgsaussicht gefragt: Bei wenig Aussicht ist nach § 212a Abs 2 lit a BAO nichts auszusetzen, gleich was zur Gefährdung gilt.
* Die Beschwerdefrist kann durch einen Antrag auf Begründung oder auf Verlängerung gehemmt sein (§ 245 Abs 2 bis 4) oder wegen fehlender Belehrung gar nicht laufen (§ 93 Abs 4 BAO); der Baum fragt danach nicht, die Box nennt es.
* Die Frist-Fragen sind nur an Grenztagen mit dem Modell verglichen (`finanzamt_frist_wie_modell`), nicht für alle Daten.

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

/-- Die Frage nach der Gefährdung (lit c), wenn die Erfolgsaussicht feststeht. -/
def gefahrFrage (id : String) (nein : Blatt) : Baum Lage Blatt :=
  .fragen3 id "Tun Sie etwas, damit das Amt\ndas Geld schwer bekommt?" Lage.gefaehrdung "NOR40246309" urlAussetzung
    (.blatt .keineAussetzung) (.blatt nein) (.blatt .antragOffen)

def zahlenBaum : Baum Lage Blatt :=
  .fragen2 "z-beschwerde" "Haben Sie Beschwerde erhoben\noder tun Sie das gleich mit?" Lage.beschwerde "NOR40246309" urlPruefen .nachfragen
    (.fragen2 "z-nachf" "Verlangt das Amt mehr als nach\nIhrer Erklärung (oder gab es\nkeine Erklärung)?" Lage.nachforderung "NOR40246309" urlPruefen .nachfragen
      (.fragen3 "z-aussicht" "Hat Ihre Beschwerde nur\nwenig Aussicht?" Lage.aussichtslos "NOR40246309" urlAussetzung
        (.blatt .keineAussetzung)
        (gefahrFrage "z-gefahr" .antrag)
        (gefahrFrage "z-gefahr2" .antragOffen))
      (.blatt .keineNachforderung))
    (.blatt .keineBeschwerde)

def Blatt.kasten : Blatt → Kasten
  | .bescheidSpaet => ⟨"b-spaet", "Meist zu spät. Fehlt die Belehrung,\nwar eine Begründung noch offen oder\ndie Zustellung falsch: sofort beim\nAmt nachfragen.", .ende, "NOR40145084", urlFrist⟩
  | .zahlen => ⟨"b-zahlen", "Zahlen Sie zum Fälligkeitstag,\nder im Bescheid steht.\nSonst kommt ein Säumniszuschlag.", .ende, "NOR40145091", urlSperre⟩
  | .beschwerde => ⟨"b-besch", "Beschwerde binnen einem Monat beim\nFinanzamt: Bescheid nennen, was\nfalsch ist, was Sie wollen, Gründe.\nSie hält die Zahlung nicht auf:\nsiehe zweites Bild.", .ende, "NOR40145088", link `AustrianLawLean.BAO.Beschwerde246 `maengel⟩
  | .vorSpaet => ⟨"v-spaet", "Meist zu spät, die Vorentscheidung\nbleibt. Fehlt die Belehrung oder war\ndie Zustellung falsch: sofort beim\nAmt nachfragen.", .ende, "NOR40189978", urlVorlage⟩
  | .vorEnde => ⟨"v-ende", "Nichts tun: die Vorentscheidung\nerledigt die Beschwerde.", .ende, "NOR40189978", urlVorlage⟩
  | .vorlage => ⟨"v-vorlage", "Vorlageantrag binnen einem Monat beim\nFinanzamt, die Vorentscheidung nennen.\nAussetzung der Einhebung dabei neu\nbeantragen.", .ende, "NOR40189978", urlVorlage⟩
  | .keineBeschwerde => ⟨"z-nobesch", "Ohne Beschwerde gibt es keine\nAussetzung. Zahlen Sie rechtzeitig.", .ende, "NOR40246309", urlPruefen⟩
  | .keineNachforderung => ⟨"z-nonach", "Aussetzung geht nicht. Zahlen Sie,\noder fragen Sie beim Amt nach\nRaten oder Stundung.", .ende, "NOR40246309", urlPruefen⟩
  | .keineAussetzung => ⟨"z-keine", "Aussetzung wird nicht bewilligt.\nZahlen Sie, oder fragen Sie nach\nRaten oder Stundung.", .ende, "NOR40246309", urlAussetzung⟩
  | .antrag => ⟨"z-antrag", "Aussetzung der Einhebung beantragen,\nmit Betrag und Rechnung, am besten\nvor dem Fälligkeitstag. Dann haben Sie\nnach einer Ablehnung noch einen Monat.", .ende, "NOR40246309", urlAussetzung⟩
  | .antragOffen => ⟨"z-offen", "Offen: das Amt beurteilt das.\nStellen Sie den Antrag vor dem\nFälligkeitstag. Dann haben Sie nach\neiner Ablehnung noch einen Monat.", .ende, "NOR40246309", urlAussetzung⟩
  | .nachfragen => ⟨"nach", "Noch offen. Nehmen Sie das Schreiben\nmit dem Zustelldatum mit und lassen\nSie sich beraten.", .ende, "NOR40145084", urlFrist⟩

def bescheidDiagramm : Diagramm := zeichnen "Bescheid vom Finanzamt. Unklar? Dann nachfragen." Blatt.kasten baum
def zahlenDiagramm : Diagramm := zeichnen "Muss ich trotz Beschwerde zahlen? Unklar? Dann nachfragen." Blatt.kasten zahlenBaum

/-! ## Vergleich mit den Modellen -/

/-- **Satz:** Die Frist-Frage an den Grenztagen: Zustellung am 4. Dezember 2026, ein Monat endet am 4. Jänner 2027. Wird die Antwort ‚mehr als ein Monat vergangen‘ aus `BAO.Beschwerde.monatsfristEnde`
    gebildet, führt der 4. Jänner noch zur Beschwerde, der 5. Jänner zum Hinweis ‚zu spät‘. -/
theorem finanzamt_frist_wie_modell :
    auswerten ⟨.bescheid, .ofBool (decide (Beschwerde.monatsfristEnde kalender2026 (tagNr 2026 12 4) none < tagNr 2027 1 4)), .ja, .nein, .nein, .nein, .nein⟩ baum = .beschwerde ∧
    auswerten ⟨.bescheid, .ofBool (decide (Beschwerde.monatsfristEnde kalender2026 (tagNr 2026 12 4) none < tagNr 2027 1 5)), .ja, .nein, .nein, .nein, .nein⟩ baum = .bescheidSpaet := by
  decide +kernel

/-- **Satz:** Dasselbe für den Vorlageantrag mit `BAO.Beschwerde.vorlageantragFristEnde`. -/
theorem finanzamt_vorlage_wie_modell :
    auswerten ⟨.vorentscheidung, .ofBool (decide (Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) none < tagNr 2027 1 4)), .ja, .ja, .nein, .nein, .nein⟩ baum = .vorlage ∧
    auswerten ⟨.vorentscheidung, .ofBool (decide (Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) none < tagNr 2027 1 5)), .ja, .ja, .nein, .nein, .nein⟩ baum = .vorSpaet := by
  decide +kernel

/-- Die Lage des Aussetzungsantrags zu den zwei Wertungen: 1.000 € Nachforderung, ebenso viel Herabsetzung bei Stattgabe. -/
def antragslage (gefaehrdung aussichtslos : Wertung) : Aussetzung212a.Antragslage :=
  ⟨true, 100000, 100000, (match aussichtslos with | .ja => some ⟨100000, 0⟩ | .nein => some ⟨0, 0⟩ | .offen => none), 0, gefaehrdung⟩

/-- **Satz:** Bei Beschwerde und Nachforderung folgt der Baum für alle Antworten `BAO.Aussetzung212a.aussetzung`: nichts, offen oder ein Betrag. -/
theorem finanzamt_zahlen_wie_modell (g a : Wertung) :
    auswerten ⟨.bescheid, .nein, .ja, .ja, .ja, g, a⟩ zahlenBaum =
      (match Aussetzung212a.aussetzung (antragslage g a) with
        | .offen => Blatt.antragOffen
        | .cent 0 => .keineAussetzung
        | .cent _ => .antrag) := by
  cases g <;> cases a <;> decide +kernel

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

/-- **Satz:** Ein Monat für Beschwerde und Vorlageantrag: Zustellung am 4. Dezember 2026, Ende am 4. Jänner 2027. Die Nachfrist nach abgewiesener Aussetzung gibt es nur bei einem vor Fälligkeit gestellten Antrag. -/
theorem finanzamt_zahlen :
    Beschwerde.monatsfristEnde kalender2026 (tagNr 2026 12 4) none = tagNr 2027 1 4 ∧
    Beschwerde.vorlageantragFristEnde kalender2026 (tagNr 2026 12 4) none = tagNr 2027 1 4 ∧
    Aussetzung212a.nachfristNachAbweisungEnde kalender2026 true false ⟨2026, 12, 4⟩ = some (tagNr 2027 1 4) ∧
    Aussetzung212a.nachfristNachAbweisungEnde kalender2026 false false ⟨2026, 12, 4⟩ = none := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem finanzamt_jedes_blatt :
    [(⟨.bescheid, .ja, .ja, .ja, .ja, .nein, .nein⟩ : Lage), ⟨.bescheid, .nein, .nein, .ja, .ja, .nein, .nein⟩, ⟨.bescheid, .nein, .ja, .ja, .ja, .nein, .nein⟩,
      ⟨.vorentscheidung, .ja, .ja, .ja, .ja, .nein, .nein⟩, ⟨.vorentscheidung, .nein, .nein, .ja, .ja, .nein, .nein⟩, ⟨.vorentscheidung, .nein, .ja, .ja, .ja, .nein, .nein⟩,
      ⟨.anderes, .nein, .nein, .ja, .ja, .nein, .nein⟩].map (auswerten · baum) =
      [.bescheidSpaet, .zahlen, .beschwerde, .vorSpaet, .vorEnde, .vorlage, .nachfragen] ∧
    [(⟨.bescheid, .nein, .ja, .nein, .ja, .nein, .nein⟩ : Lage), ⟨.bescheid, .nein, .ja, .ja, .nein, .nein, .nein⟩, ⟨.bescheid, .nein, .ja, .ja, .ja, .ja, .nein⟩,
      ⟨.bescheid, .nein, .ja, .ja, .ja, .nein, .nein⟩, ⟨.bescheid, .nein, .ja, .ja, .ja, .offen, .nein⟩, ⟨.bescheid, .nein, .ja, .offen, .ja, .nein, .nein⟩, ⟨.bescheid, .nein, .ja, .ja, .ja, .offen, .ja⟩,
      ⟨.bescheid, .nein, .ja, .ja, .ja, .nein, .offen⟩].map (auswerten · zahlenBaum) =
      [.keineBeschwerde, .keineNachforderung, .keineAussetzung, .antrag, .antragOffen, .nachfragen, .keineAussetzung, .antragOffen] := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem finanzamt_anfang :
    (bescheidDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["art"] ∧
    (zahlenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["z-beschwerde"] := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem finanzamt_offen_sichtbar : offeneGezeichnet Blatt.kasten [baum, zahlenBaum] = true := by decide +kernel

/-- **Satz:** Jeder Kasten führt zum Recht. -/
theorem finanzamt_verlinkt : alleKnotenVerlinkt bescheidDiagramm = true ∧ alleKnotenVerlinkt zahlenDiagramm = true := by decide +kernel

theorem finanzamt_wohlgeformt : bescheidDiagramm.Wohlgeformt ∧ zahlenDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.BAO.DiagrammFinanzamt
