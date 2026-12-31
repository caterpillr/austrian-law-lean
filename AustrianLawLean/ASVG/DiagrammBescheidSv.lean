import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASGG.Sozialklage67
import AustrianLawLean.ASVG.Verfahrensarten354
import AustrianLawLean.ASVG.Bescheid367
import AustrianLawLean.ASVG.Verwaltungsverfahren410
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.ASVG.Entscheidungsfristen368
import AustrianLawLean.ASVG.Leistungsantrag361
import AustrianLawLean.ZPO.DiagrammWiedereinsetzung

/-!
# Entscheidungsbaum ‚Bescheid der ÖGK oder PVA, oder keiner: Was jetzt?‘

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 101 (`NOR12093565`), § 354 (`NOR40211133`), § 355 (`NOR40211134`),
§ 362 (`NOR40167642`), § 367 (`NOR40190825`), § 367a (`NOR40211137`), § 410 (`NOR40151859`), § 414 (`NOR40167645`); AVG: § 33 (`NOR40254631`), § 61 (`NOR40148226`); ASGG: § 67 (`NOR40150743`); VwGVG: § 7 (`NOR40235305`),
§ 8 (`NOR40147921`), § 33 (`NOR40235311`); ZPO: § 146 (`NOR12020279`), § 148 (`NOR12020281`).

Drei Bilder: (1) Welche Sache ist es und was tun ohne Bescheid (§§ 354, 355, 367 ASVG, § 367a, § 67 ASGG), (2) Versicherung und Beiträge (§§ 410, 414 ASVG, § 7 VwGVG), (3) Frist versäumt
(§§ 146, 148 ZPO, § 33 VwGVG). Die Klagefristen im Einzelnen zeigt der Baum `AVG.DiagrammBescheid` (Seite ‚Bescheid bekommen‘).

## Befunde

* **Befund:** Versicherungspflicht und Beiträge führen zu Bild 2, Leistungen zu Bild 1 (`bs_art_wie_modell`).
* **Befund:** Bei Pension und Unfallrente ist ein Bescheid jedenfalls zu erlassen, bei Krankengeld nur auf Verlangen (`bs_bescheid_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Die Frage nach Pension, Pflegegeld oder Unfallrente richtet sich nach der Säumnisfrist: sechs Monate ab dem Antrag. Ob beim Pflegegeld ein Bescheid von selbst ergeht, sagt der Baum nicht.
* Die Frist ist ‚vorbei‘, wenn der letzte Tag verstrichen ist; die Kalenderrechnung steht in den Modellen.

## Nicht modelliert

Zurückweisung nach § 362 im Einzelnen, Verfahren der Zugehörigkeit (§ 412), Wiedereinsetzung gegen die Widerspruchsfrist des § 367a.

Mutation (29. Dezember 2026, `-j 1`, nach der Nacharbeit): 83 gültige Mutanten, 46 getötet, 37 überlebt. Die Überlebenden sind vertauschte Verweisziele und Kastentexte (kein Satz hält sie fest), Zahlen in nie gewählten Antworten und Testdaten der Proben (Felder, die der Weg nicht erreicht); die Textzahlen der Fragen mit Beträgen hält seither ein eigener Satz fest.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bescheid der Sozialversicherung als Entscheidungsbaum (§§ 354, 355, 367, 367a, 410, 414 ASVG, § 67 ASGG) | `bs_art_wie_modell`, `bs_bescheid_wie_modell`, `bs_fristen_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammBescheidSv

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Verfahrensarten354 (Angelegenheit Art)
open ASVG.Bescheid367 (Sache Verlauf bescheid)
open ASGG.Sozialklage67 (Leistungsgruppe klagefrist wartezeitMonate)

/-- Worum es geht. -/
inductive Thema where
  /-- Geld oder Sachleistung, auch Rückzahlung. -/
  | leistung
  /-- Versicherung oder Beiträge. -/
  | versicherung
  /-- Kontoerstgutschrift (Pensionskonto). -/
  | pensionskonto
  | unbekannt
  deriving DecidableEq, Repr

/-- Was man weiß. -/
structure Lage where
  thema : Thema
  /-- Liegt schon ein Bescheid vor? -/
  bescheidDa : Wertung
  /-- Ohne Bescheid: Sollen Sie Geld zurückzahlen? -/
  rueckzahlung : Wertung
  /-- Pension, Pflegegeld oder Unfallrente? -/
  pensionPflegeUnfall : Wertung
  /-- Bild 2: Ist die Beschwerdefrist vorbei? -/
  fristVorbei : Wertung
  /-- Bild 3: unvorhergesehenes oder unabwendbares Ereignis, höchstens kleines Versehen? -/
  entschuldigt : Wertung

inductive Blatt where
  | klage
  | rueckOhne
  | saeumnisSechs
  | verlangen
  | verwaltung
  | widerspruch
  | verlangenVerw
  | beschwerde
  | spaet
  | wiedereinsetzung
  | endgueltig
  | offen
  | offenVersaeumt
  deriving DecidableEq, Repr

def lA (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Verfahrensarten354 (`AustrianLawLean.ASVG.Verfahrensarten354 ++ n)
def lB (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Bescheid367 (`AustrianLawLean.ASVG.Bescheid367 ++ n)
def lV (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Verwaltungsverfahren410 (`AustrianLawLean.ASVG.Verwaltungsverfahren410 ++ n)
def lK (n : Lean.Name) : String := docs `AustrianLawLean.ASGG.Sozialklage67 (`AustrianLawLean.ASGG.Sozialklage67 ++ n)
def lS (n : Lean.Name) : String := docs `AustrianLawLean.VwGVG.Beschwerde (`AustrianLawLean.VwGVG.Beschwerde ++ n)

def themaFrage : Frage Lage :=
  { id := "thema", text := "Worum geht es in dem\nSchreiben oder Antrag?", zahl := 4
    antwort := fun i => if i = 0 then "Geld oder\nLeistung" else if i = 1 then "Versicherung,\nBeiträge,\nPensionssplitting" else if i = 2 then "Kontoerst-\ngutschrift" else "weiß\nnicht"
    wert := fun l => match l.thema with | .leistung => 0 | .versicherung => 1 | .pensionskonto => 2 | .unbekannt => 3
    nor := "NOR40211133", url := lA `art }

def artBaum : Baum Lage Blatt :=
  .frage themaFrage fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "da" "Haben Sie dazu schon einen\nBescheid?" Lage.bescheidDa "NOR40190825" (lB `bescheid) .offen
        (.blatt .klage)
        (.fragen2 "rueck" "Sollen Sie Geld\nzurückzahlen?" Lage.rueckzahlung "NOR40190825" (lB `bescheidBeiFolge) .offen
          (.blatt .rueckOhne)
          (.fragen2 "art" "Geht es um eine Pension,\nPflegegeld oder eine\nUnfallrente?" Lage.pensionPflegeUnfall "NOR40150743" (lK `wartezeitMonate) .offen
            (.blatt .saeumnisSechs) (.blatt .verlangen)))
    | ⟨1, _⟩ => .blatt .verwaltung
    | ⟨2, _⟩ => .blatt .widerspruch
    | ⟨_, _⟩ => .blatt .offen

def verwaltungBaum : Baum Lage Blatt :=
  .fragen3 "vda" "Haben Sie dazu schon einen\nBescheid?" Lage.bescheidDa "NOR40151859" (lV `bescheidPflicht)
    (.fragen2 "vier" "Ist der letzte Tag der Frist\nschon vorbei? (4 Wochen ab\nZustellung; Wochenende und\nFeiertag verschieben; die\nBelehrung kann mehr nennen)" Lage.fristVorbei "NOR40235305" (lS `beschwerdefristEnde) .offen
      (.blatt .spaet) (.blatt .beschwerde))
    (.blatt .verlangenVerw)
    (.blatt .offen)

def versaeumtBaum : Baum Lage Blatt :=
  .fragen3 "ereignis" "Hat Sie ein unvorhergesehenes\noder unabwendbares Ereignis\ngehindert (z. B. Zustellung nicht\nbemerkt), und trifft Sie höchstens\nein kleines Versehen?" Lage.entschuldigt "NOR12020279" (lK `fristEndeKlage)
    (.blatt .wiedereinsetzung) (.blatt .endgueltig)
    (.blatt .offenVersaeumt)

def Blatt.kasten : Blatt → Kasten
  | .klage => ⟨"klage", "Klage beim Arbeits- und Sozialgericht,\nab Zustellung: Pension und Pflegegeld\n3 Monate, sonst meist 4 Wochen (nennt\ndie Belehrung mehr Zeit, gilt diese).\nEndet die Frist an Wochenende oder\nFeiertag, zählt der nächste Werktag.\nVorbei? Siehe das dritte Bild.", .ende, "NOR40150743", lK `klagefrist⟩
  | .rueckOhne => ⟨"rueck-ohne", "Verlangen Sie einen Bescheid. Klagen\nkönnen Sie erst, wenn er da ist. Zahlen\nSie nichts, ohne ihn gelesen zu haben.", .ende, "NOR40190825", lB `bescheidBeiFolge⟩
  | .saeumnisSechs => ⟨"saeumnis-sechs", "Warten Sie auf den Bescheid. Sechs\nMonate nach dem Antrag ohne Bescheid\nkönnen Sie klagen (Säumnisklage).", .ende, "NOR40150743", lK `wartezeitMonate⟩
  | .verlangen => ⟨"verlangen", "Verlangen Sie den Bescheid schriftlich.\nOhne Bescheid klagen: Krankenkasse\nnach 3 Monaten, sonst nach 6 Monaten\nab dem Verlangen (oder dem Antrag,\nwenn der Bescheid von selbst kommt).", .ende, "NOR40190825", lB `bescheid⟩
  | .verwaltung => ⟨"verwaltung", "Verwaltungssache: nicht das Arbeits-\ngericht. Siehe das zweite Bild.", .ende, "NOR40211134", lA `art⟩
  | .widerspruch => ⟨"widerspruch", "Kontoerstgutschrift (§ 15 APG):\nbinnen 3 Monaten ab Zustellung\nschriftlich Widerspruch mit Begründung\nbeim Versicherungsträger. Danach\nKlage binnen 3 Monaten ab dem Wider-\nspruchsbescheid (oder nach einem\nJahr ohne ihn).", .ende, "NOR40211137", lA `art⟩
  | .verlangenVerw => ⟨"verlangen-v", "Verlangen Sie einen Bescheid. Kommt\ner 6 Monate nicht: Säumnisbeschwerde\nan das Bundesverwaltungsgericht, bei\nder Kasse einbringen.", .ende, "NOR40151859", lV `bescheidPflicht⟩
  | .beschwerde => ⟨"beschwerde", "Beschwerde an das Bundesverwaltungs-\ngericht, binnen 4 Wochen ab Zustellung\nbei der Stelle einbringen, die den\nBescheid erlassen hat.", .ende, "NOR40167645", lS `beschwerdefristEnde⟩
  | .spaet => ⟨"spaet", "Die Beschwerde kommt zu spät. Prüfen\nSie das dritte Bild; war die Zustellung\nmangelhaft, fragen Sie sofort.", .ende, "NOR40235305", lS `beschwerdefristEnde⟩
  | .wiedereinsetzung => ⟨"wieder", "Wiedereinsetzung beantragen, binnen\n14 Tagen ab Wegfall des Hindernisses\n(Wochenende, Feiertag verschieben),\nKlage oder Beschwerde gleich mit.\nKlage: beim Gericht. Versicherung und\nBeiträge: bei der Kasse. Widerspruch:\nbeim Versicherungsträger fragen.", .ende, "NOR12020281", lK `fristEndeKlage⟩
  | .endgueltig => ⟨"endg", "Wohl zu spät. Prüfen Sie trotzdem:\nZustellung mangelhaft? Belehrung falsch?\nWesentlicher Irrtum über den Sachverhalt\noder offenkundiges Versehen bei Geld\n(§ 101)? Neuer Antrag: Versehrtenrente\nnach 1 Jahr, Pension wegen geminderter\nArbeitsfähigkeit nach 18 Monaten, früher\nnur bei wesentlicher Änderung.", .ende, "NOR12093565", lK `klageRechtzeitig⟩
  | .offen => ⟨"offen", "Offen: Lassen Sie sich sofort beraten\n(Kasse, Arbeiterkammer) und handeln\nSie noch innerhalb der Frist.", .ende, "NOR40150743", lK `klagefrist⟩
  | .offenVersaeumt => ⟨"offen-v", "Offen: Stellen Sie den Antrag\nsicherheitshalber binnen 14 Tagen\nund lassen Sie sich beraten (Kasse,\nArbeiterkammer).", .ende, "NOR12020281", lK `fristEndeKlage⟩

def artDiagramm : Diagramm :=
  zeichnen "Bescheid der ÖGK oder PVA, oder keiner: was jetzt?\nDie Belehrung am Ende des Bescheides zuerst lesen." Blatt.kasten artBaum

def verwaltungDiagramm : Diagramm :=
  zeichnen "Versicherung und Beiträge: was tun, und bis wann?\nBescheid der Kasse oder der Versicherung." Blatt.kasten verwaltungBaum

def versaeumtDiagramm : Diagramm :=
  zeichnen "Frist versäumt: geht noch etwas?\nSofort handeln: Die Frist läuft schon." Blatt.kasten versaeumtBaum

/-! ## Vergleich mit dem Modell -/

/-- Welches Thema eine Angelegenheit ist. -/
def themaZu : Angelegenheit → Thema
  | .kontoerstgutschrift => .pensionskonto
  | .versicherungspflicht | .zugehoerigkeit | .beitraege | .ueberweisungen | .streitTraeger | .verfahrensrechtlich => .versicherung
  | .leistungsanspruch s => if s then .versicherung else .leistung
  | .schadenersatzHaftung => .unbekannt
  | _ => .leistung

/-- Ohne Bescheid, keine Rückzahlung, keine Pension. -/
def lage (t : Thema) : Lage := ⟨t, .nein, .nein, .nein, .nein, .nein⟩

/-- **Satz:** Der Baum schickt genau die Verwaltungssachen des Modells ins zweite Bild (§§ 354, 355 ASVG). -/
theorem bs_art_wie_modell (a : Angelegenheit) (h : a ≠ .schadenersatzHaftung) :
    auswerten (lage (themaZu a)) artBaum = .verwaltung ↔ ASVG.Verfahrensarten354.art true a = some .verwaltungssache := by
  cases a with
  | schadenersatzHaftung => exact absurd rfl h
  | leistungsanspruch s => cases s <;> decide
  | _ => decide

/-- **Satz:** Wo das Modell jedenfalls einen Bescheid rechnet (Pension, sonstige Unfallleistung), sagt der Baum ‚muss kommen‘; bei Krankenversicherung und Kleinleistungen der Unfallversicherung ohne
    Verlangen nicht. Die Frage nach der Art wird mit dem Modell beantwortet. -/
theorem bs_bescheid_wie_modell (s : Sache) (h : s = .pension ∨ s = .unfallSonstige ∨ s = .krankenversicherung false ∨ s = .unfallKleinleistung) :
    auswerten ⟨.leistung, .nein, .nein, bescheid s ⟨false, true, false⟩, .nein, .nein⟩ artBaum =
      (if s = .pension ∨ s = .unfallSonstige then .saeumnisSechs else .verlangen) := by
  rcases h with rfl | rfl | rfl | rfl <;> decide

/-- **Satz:** Die Zahlen in den Kästen sind die der Modelle: Klagefrist drei Monate (Pension, Pflegegeld) oder vier Wochen, Säumnis nach drei Monaten in der Krankenversicherung, sonst sechs, Beschwerde vier Wochen. -/
theorem bs_fristen_wie_modell :
    klagefrist .pension = .monate 3 ∧ klagefrist .pflegegeld = .monate 3 ∧ klagefrist .sonstige = .wochen 4 ∧
    wartezeitMonate true = 3 ∧ wartezeitMonate false = 6 ∧ VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    ASVG.Verwaltungsverfahren410.bescheidPflicht .verlangt false = .ja := by
  decide

/-- **Satz:** Die Kontoerstgutschrift, und nur sie, führt zum Widerspruch (§ 367a Abs 1); Schadenersatz und Haftung bleiben offen. -/
theorem bs_thema_wie_modell (a : Angelegenheit) :
    (auswerten (lage (themaZu a)) artBaum = .widerspruch ↔ a = .kontoerstgutschrift) ∧ (a = .schadenersatzHaftung → auswerten (lage (themaZu a)) artBaum = .offen) := by
  cases a with
  | leistungsanspruch s => cases s <;> decide
  | _ => decide

/-- **Satz:** Die übrigen Zahlen in den Kästen sind die der Modelle: ohne Verlangen kein Bescheid beim Rückersatz in der Krankenversicherung, Widerspruch drei Monate und Entscheidung binnen eines Jahres (§ 367a), Säumnisbeschwerde nach sechs
    Monaten, Wiedereinsetzung vierzehn Tage, Sperre für den neuen Antrag zwölf Monate (Versehrtenrente) und 18 Monate (geminderte Arbeitsfähigkeit). -/
theorem bs_zahlen_wie_modell :
    ASVG.Bescheid367.bescheidBeiFolge (.krankenversicherung false) false = .nein ∧ ASVG.Bescheid367.bescheidBeiFolge (.krankenversicherung false) true = .ja ∧
    ASVG.Entscheidungsfristen368.widerspruchBis ⟨2027, 1, 4⟩ = ⟨2027, 4, 5⟩ ∧ ASVG.Entscheidungsfristen368.widerspruchsbescheidBis ⟨2027, 3, 1⟩ 0 = ⟨2028, 3, 1⟩ ∧
    VwGVG.Beschwerde.entscheidungsfristMonate none = 6 ∧ ZPO.DiagrammWiedereinsetzung.wiedereinsetzungsfristTage = 14 ∧
    ASVG.Leistungsantrag361.sperrfristMonate .versehrtenrente = 12 ∧ ASVG.Leistungsantrag361.sperrfristMonate .rehaOderPensionMinderung = 18 := by
  decide +kernel

theorem bs_offen_sichtbar : offeneGezeichnet Blatt.kasten [artBaum] = true ∧ offeneGezeichnet Blatt.kasten [verwaltungBaum] = true ∧
    offeneGezeichnet Blatt.kasten [versaeumtBaum] = true := by decide +kernel

theorem bs_verlinkt : alleKnotenVerlinkt artDiagramm = true ∧ alleKnotenVerlinkt verwaltungDiagramm = true ∧ alleKnotenVerlinkt versaeumtDiagramm = true := by decide +kernel

theorem bs_wohlgeformt : artDiagramm.Wohlgeformt ∧ verwaltungDiagramm.Wohlgeformt ∧ versaeumtDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem bs_pfeile_eindeutig :
    (artDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (verwaltungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (versaeumtDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]
def themen : List Thema := [.leistung, .versicherung, .pensionskonto, .unbekannt]
def proben : List Lage := themen.flatMap fun t => werte.flatMap fun a => werte.flatMap fun b => werte.map fun c => ⟨t, a, b, c, .nein, .nein⟩
def probenV : List Lage := werte.flatMap fun a => werte.map fun f => ⟨.versicherung, a, .nein, .nein, f, .nein⟩
def probenS : List Lage := werte.map fun e => ⟨.leistung, .nein, .nein, .nein, .nein, e⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem bs_proben :
    (proben.map fun l => auswerten l artBaum) = [.klage, .klage, .klage, .klage, .klage, .klage, .klage, .klage, .klage, .rueckOhne, .rueckOhne, .rueckOhne, .saeumnisSechs, .verlangen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .verwaltung, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .widerspruch, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenV.map fun l => auswerten l verwaltungBaum) = [.spaet, .beschwerde, .offen, .verlangenVerw, .verlangenVerw, .verlangenVerw, .offen, .offen, .offen] ∧
    (probenS.map fun l => auswerten l versaeumtBaum) = [.wiedereinsetzung, .endgueltig, .offenVersaeumt] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem bs_kanten :
    (artDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["thema|Geld oder\nLeistung|da", "da|ja|klage", "da|nein|rueck", "rueck|ja|rueck-ohne", "rueck|nein|art", "art|ja|saeumnis-sechs", "art|nein|verlangen", "thema|Versicherung,\nBeiträge,\nPensionssplitting|verwaltung", "thema|Kontoerst-\ngutschrift|widerspruch", "thema|weiß\nnicht|offen"] ∧
    (verwaltungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["vda|ja|vier", "vier|ja|spaet", "vier|nein|beschwerde", "vda|nein|verlangen-v", "vda|unklar|offen"] ∧
    (versaeumtDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["ereignis|ja|wieder", "ereignis|nein|endg", "ereignis|unklar|offen-v"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammBescheidSv
