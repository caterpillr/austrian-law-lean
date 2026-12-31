import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.MRG.DiagrammKuendigung

/-!
# Entscheidungsbaum ‚Befristeter Mietvertrag: Endet er wirklich, und darf ich früher gehen?‘

Vier Bilder: (1) Gericht, Ausnahme und Schriftform, (2) ob die Dauer reicht (§ 29 Abs 1 Z 3, Abs 3 lit a MRG, `NOR40273695`); (3) was gilt, wenn er abgelaufen ist und der Mieter
weiter wohnt (§ 29 Abs 3 lit b, Abs 4; § 569 ZPO); (4) früher ausziehen (§ 29 Abs 2 MRG). Stand 29. Dezember 2026. Für vor dem 1. Jänner 2026 vereinbarte
Befristungen gilt die alte Fassung (§ 49k Abs 4 MRG; `NOR40105102`: drei Jahre). Die Regeln kommen aus `MRG.Mietvertrag`.

## Befunde

* **Befund:** Die Dauer, die der Baum verlangt, ist die Mindestbefristung nach dem Stichtag des Vertrags (`befristung_wie_modell`).
* **Befund:** Die stillschweigende Erneuerung gibt es nur einmal (`abgelaufen_wie_modell`).
* **Befund:** Bei der vorzeitigen Kündigung nach Abs 2 endet der Vertrag frühestens nach 16 Monaten (`MRG.Mietvertrag.kuendigungBefristet29_grenzen`).

## Spannungen

* **Unwirksame Befristung und früheres Ausziehen.** Ist die Befristung nicht durchsetzbar, gilt der Vertrag als unbefristet (§ 29 Abs 3 lit a); der OGH hält die Parteien
  trotzdem bis zum vereinbarten Ende an den Ausschluss der ordentlichen Kündigung gebunden (RS0109759; 8 Ob 79/22h, im Volltext gelesen).

## Zweifel

* Ob nach einer schriftlichen Verlängerung das Jahr nach § 29 Abs 2 neu zu laufen beginnt, sagt der Wortlaut (‚ursprünglich vereinbarten oder verlängerten Dauer‘) nicht klar.
  Der Baum sagt ‚offen‘.
* § 20 Abs 1 Z 1 lit c WGG nennt für gemeinnützige Bauvereinigungen weiterhin drei Jahre; wie das mit den fünf Jahren der neuen Fassung zusammenspielt, ist offen.

## Nicht modelliert

* Verträge oder Verlängerungen vor dem 1. Juli 2000, Geschäftsräume, Untermiete im Besonderen, Heime und Studentenheime, Ausbildungsmietverträge.
* Die Auflösung wegen Unbrauchbarkeit (§ 1117 ABGB) und wegen Zahlungsverzugs (§ 1118 ABGB) sind nur genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Befristeter Mietvertrag als Entscheidungsbaum (§ 29 MRG; § 49k Abs 4 MRG) | `befristung_wie_modell`, `abgelaufen_wie_modell`, `frueher_frist`

set_option autoImplicit false

namespace AustrianLawLean.MRG.DiagrammBefristung

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa sicherNein gbvText geltungsFragen)
open AustrianLawLean.MRG.Mietvertrag (mindestbefristungAm nachAblauf29 NachAblauf endeKuendigungBefristet29)

def linkM (n : Lean.Name) : String := docs `AustrianLawLean.MRG.Mietvertrag (`AustrianLawLean.MRG.Mietvertrag ++ n)
def linkGeltung : String := docs `AustrianLawLean.MRG.Anwendungsbereich `AustrianLawLean.MRG.Anwendungsbereich.gilt
def linkFrist : String := docs `AustrianLawLean.ZPO.Aufkuendigung560 `AustrianLawLean.ZPO.Aufkuendigung560.einwendungsfristEnde567

/-- Lage zu allen drei Bildern; alles darf unbekannt sein. -/
structure Lage where
  /-- Liegt eine Aufkündigung, ein Übergabsauftrag oder eine Klage vom Gericht vor? -/
  gericht : Wertung := .offen
  /-- Gilt eine Ausnahme vom Mietrechtsgesetz (§ 1 Abs 2)? -/
  ausnahme : Wertung := .offen
  /-- Ein von beiden unterschriebener Vertrag mit festem Ende? -/
  schriftlich : Wertung := .offen
  /-- Tag des letzten Abschlusses oder der letzten schriftlichen Verlängerung. -/
  abschluss : Option Datum
  /-- Dauer dieser Befristung in Monaten. -/
  monate : Option Nat
  /-- War der Vermieter bei der Befristung kein Unternehmer? -/
  privat : Wertung := .offen
  /-- Gehört die Wohnung einer gemeinnützigen Bauvereinigung? -/
  gbv : Wertung := .offen
  /-- Bild 2: Hat der Vermieter rechtzeitig abgelehnt oder geklagt? -/
  abgelehnt : Wertung := .offen
  /-- Bild 2: Ist der Vertrag schon einmal ohne neuen Vertrag verlängert worden? -/
  schonErneuert : Wertung := .offen
  /-- Bild 2: War das vereinbarte Ende am 31. Dezember 2025 oder später? -/
  endeNeu : Wertung := .offen
  /-- Bild 3: Ist die Befristung wirksam (Bild 1)? -/
  wirksam : Wertung := .offen
  /-- Bild 3: Läuft der Vertrag schon stillschweigend verlängert? -/
  stillVerlaengert : Wertung := .offen
  /-- Bild 3: Ist seit Beginn ein Jahr vorbei? -/
  jahrVorbei : Wertung := .offen
  /-- Bild 3: Wurde schon schriftlich verlängert? -/
  schriftlichVerlaengert : Wertung := .offen
  /-- Bild 1: Ist überhaupt ein Ende vereinbart, auch nur mündlich? -/
  ende : Wertung := .offen
  /-- Bild 3: Ist auch die stillschweigende Verlängerung schon abgelaufen und Sie wohnen noch? -/
  verlaengerungAbgelaufen : Wertung := .offen

/-- Ausgangslage der Sätze: keine Post vom Gericht, keine Ausnahme, unterschriebener Vertrag, keine gemeinnützige Wohnung, nicht schriftlich
verlängert, Datum und Dauer unbekannt. -/
def basis : Lage :=
  { gericht := .nein, ausnahme := .nein, schriftlich := .ja, gbv := .nein, schriftlichVerlaengert := .nein, abschluss := none, monate := none }

private def abDatum (d : Datum) (l : Lage) : Bool :=
  match l.abschluss with
  | some a => Datum.le d a
  | none => false

private def dauerAb (m : Nat) (l : Lage) : Bool :=
  match l.monate with
  | some k => decide (m ≤ k)
  | none => false

private def dauerUnter (m : Nat) (l : Lage) : Bool :=
  match l.monate with
  | some k => decide (k < m)
  | none => false

/-! ## Erstes Bild: Endet der Vertrag? -/

inductive BlattE where
  | gericht
  | ausnahme
  | formfehler
  | ohneEnde
  | formOffen
  | datumOffen
  | wirksam
  | kurz
  | dauerOffen
  | privatOffen
  | gbv
  | weiter
  deriving DecidableEq, Repr

/-- Fünf Jahre oder, beim privaten Vermieter, drei (Vertrag ab 2026). -/
def neuBaum : Baum Lage BlattE :=
  nurJa "fuenf" "Ist die Befristung sicher\nmindestens fünf Jahre lang?" (dauerAb 60) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .wirksam)
    (nurJa "kurz-n" "Ist sie sicher kürzer als drei Jahre?" (dauerUnter 36) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .kurz)
      (nurJa "drei-n" "Ist sie sicher mindestens drei\nJahre lang (und kürzer als\nfünf)?" (dauerAb 36) "NOR40273695" (linkM `mindestbefristungAm)
          (nurJa "privat" "War Ihr Vermieter sicher eine\nPrivatperson, kein\nUnternehmen?" (fun l => l.privat = .ja) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .wirksam)
            (nurJa "firma" "War er sicher ein Unternehmen?" (fun l => l.privat = .nein) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .kurz) (.blatt .privatOffen)))
        (.blatt .dauerOffen)))

def altBaum : Baum Lage BlattE :=
  nurJa "drei-a" "Ist die Befristung sicher\nmindestens drei Jahre lang?" (dauerAb 36) "NOR40105102" (linkM `mindestbefristungAm) (.blatt .wirksam)
    (nurJa "kurz-a" "Ist sie sicher kürzer als drei Jahre?" (dauerUnter 36) "NOR40105102" (linkM `mindestbefristungAm) (.blatt .kurz) (.blatt .dauerOffen))

def endetBaum : Baum Lage BlattE :=
  nurJa "gericht" "Haben Sie Post vom Gericht:\nAufkündigung, Übergabsauftrag\noder Klage?" (fun l => l.gericht = .ja) "NOR40105065" linkFrist (.blatt .gericht)
    (geltungsFragen Lage.gbv Lage.ausnahme
      (nurJa "form" "Steht das Ende (Datum oder\nDauer) in einem Vertrag, den\nbeide unterschrieben haben?" (fun l => l.schriftlich = .ja) "NOR40273695" (linkM `giltAlsUnbefristet) (.blatt .weiter)
        (sicherNein "ende" "Ist überhaupt ein Ende\nvereinbart, auch nur mündlich?" Lage.ende "NOR40273695" (linkM `giltAlsUnbefristet) (.blatt .ohneEnde)
          (nurJa "form-n" "Gibt es sicher keine solche\nUnterschrift beider?" (fun l => l.schriftlich = .nein) "NOR40273695" (linkM `giltAlsUnbefristet) (.blatt .formfehler) (.blatt .formOffen))))
      (.blatt .ausnahme))

def dauerBaum : Baum Lage BlattE :=
  sicherNein "gbv" gbvText Lage.gbv "NOR40244831" linkGeltung
  (nurJa "neu" "Wurde der Vertrag zuletzt 2026\noder später geschlossen oder\nverlängert?" (abDatum ⟨2026, 1, 1⟩) "NOR40273695" (linkM `mindestbefristungAm) neuBaum
    (nurJa "alt" "Sicher zwischen 1. Juli 2000\nund 31. Dezember 2025\n(zuletzt)?" (abDatum ⟨2000, 7, 1⟩) "NOR40105102" (linkM `mindestbefristungAm) altBaum (.blatt .datumOffen)))
  (.blatt .gbv)

def BlattE.kasten : BlattE → Kasten
  | .gericht => ⟨"e-gericht", "Übergabsauftrag oder\nAufkündigung: Einwendungen\nbeim Gericht binnen vier\nWochen ab Zustellung. Klage:\nzum Gerichtstermin gehen, ein\nBrief ersetzt das nicht. Sonst\nwird es verbindlich. Sofort\nberaten.", .ende, "NOR40105065", linkFrist⟩
  | .ausnahme => ⟨"e-ausnahme", "Offen: Trifft eine Ausnahme\nzu, endet ein befristeter\nVertrag meist am Datum, auch\nmündlich vereinbart. Vertrag\nprüfen lassen, bevor Sie auf\nein Bleiben bauen.", .ende, "NOR40105099", linkGeltung⟩
  | .formfehler => ⟨"e-form", "Die Befristung ist unwirksam:\nDer Vertrag gilt als\nunbefristet, Sie müssen nicht\nzum Datum räumen. Lassen Sie\ndas vorher prüfen. Vor dem\nvereinbarten Ende ordentlich\nkündigen können auch Sie meist\nnicht.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .ohneEnde => ⟨"e-ohne-ende", "Ohne vereinbartes Ende ist der\nVertrag unbefristet: Der\nVermieter braucht für eine\nKündigung einen Grund und das\nGericht. Sie können normal\nkündigen (schriftlich, Frist\nlaut Vertrag oder Gesetz).", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .formOffen => ⟨"e-formoffen", "Offen: Suchen Sie den Vertrag\nund alle Unterschriften. Ein\nfestes Ende muss darin stehen.\nBei Zweifel: Beratung.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .datumOffen => ⟨"e-datum", "Offen: Suchen Sie das Datum\ndes letzten Vertrags oder der\nletzten Verlängerung. Vor Juli\n2000 gelten andere Regeln.\nLassen Sie es prüfen.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .wirksam => ⟨"e-wirksam", "Die Befristung ist wirksam:\nDer Vertrag endet am Datum\nohne Kündigung. Früher raus:\nBild 4. Wohnen Sie danach\nweiter: Bild 3.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .kurz => ⟨"e-kurz", "Die Befristung ist zu kurz:\nDer Vertrag gilt als\nunbefristet, Sie müssen nicht\nzum Datum räumen. Nicht in\nAusnahmen vom Mietrecht, etwa\nim kleinen Haus oder bei\nkurzer beruflicher\nZweitwohnung (Bild 1). Erst\nprüfen lassen. Vor dem Datum\nordentlich kündigen können\nauch Sie meist nicht.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .dauerOffen => ⟨"e-dauer", "Offen: Zählen Sie vom Beginn\nbis zum vereinbarten Ende.\nOhne die Dauer ist nichts\nentschieden.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .privatOffen => ⟨"e-privat", "Offen: Drei bis fünf Jahre\nreichen nur bei einem\nVermieter, der kein\nUnternehmer ist. Das hängt\ndavon ab, wie er vermietet;\nbei mehreren Wohnungen kann er\neiner sein. Lassen Sie das\nprüfen.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .gbv => ⟨"e-gbv", "Offen: Für gemeinnützige\nVermieter gibt es\nSonderregeln, teils auch\nkürzere Befristungen. Lassen\nSie den Vertrag prüfen.", .ende, "NOR40244831", linkGeltung⟩
  | .weiter => ⟨"e-weiter", "Die Form passt. Ob die Dauer\nreicht, zeigt Bild 2.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩

/-! ## Zweites Bild: Abgelaufen und Sie wohnen noch -/

inductive BlattA where
  | zuerstBild1
  | klage
  | weitergelaufen
  | erneuert
  | erneuertAlt
  | laeuft
  | unbefristet
  | offen
  deriving DecidableEq, Repr

/-- Nach der einen stillschweigenden Verlängerung: läuft sie noch, oder ist auch sie abgelaufen (§ 29 Abs 3 lit b)? -/
def verlaengerungBaum : Baum Lage BlattA :=
  .fragen3 "verl-ab" "Ist auch diese Verlängerung\n(drei oder fünf Jahre) schon\nabgelaufen, und Sie wohnen\nnoch immer dort?" Lage.verlaengerungAbgelaufen "NOR40273695" (linkM `nachAblauf29)
    (.blatt .unbefristet) (.blatt .laeuft) (.blatt .offen)

/-- Zweiter Teil des dritten Bildes (Bild 3b). -/
def weitergelaufenBaum : Baum Lage BlattA :=
  nurJa "schon" "Ist der Vertrag schon einmal\nohne neuen Vertrag\nweitergelaufen?" (fun l => l.schonErneuert = .ja) "NOR40273695" (linkM `nachAblauf29) verlaengerungBaum
          (nurJa "erst" "Sicher zum ersten Mal?" (fun l => l.schonErneuert = .nein) "NOR40273695" (linkM `nachAblauf29)
            (nurJa "neu" "War das vereinbarte Ende am\n31. Dezember 2025 oder später?" (fun l => l.endeNeu = .ja) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .erneuert)
              (nurJa "vor" "War es sicher früher?" (fun l => l.endeNeu = .nein) "NOR40105102" (linkM `mindestbefristungAm) (.blatt .erneuertAlt) (.blatt .offen)))
            (.blatt .offen))

/-- Das dritte Bild bis zur Frage, wie oft der Vertrag weitergelaufen ist; `weiter` steht an dieser Stelle. -/
def abgelaufenKern (weiter : Baum Lage BlattA) : Baum Lage BlattA :=
  nurJa "gericht" "Haben Sie Post vom Gericht:\nÜbergabsauftrag oder Klage?" (fun l => l.gericht = .ja) "NOR40105065" linkFrist (.blatt .klage)
    (nurJa "wirk" "Gilt das Mietrechtsgesetz, und\nist die Befristung sicher\nwirksam? (Bild 1 und 2)" (fun l => l.wirksam = .ja) "NOR40273695" (linkM `giltAlsUnbefristet)
      (nurJa "abgelehnt" "Sicher weder eine Ablehnung\nnoch eine Klage rund um das\nEnde?" (fun l => l.abgelehnt = .nein) "NOR40105102" (linkM `nachAblauf29)
        weiter
        (.blatt .offen))
      (.blatt .zuerstBild1))

/-- Der ganze Baum, den die Sätze auswerten. -/
def abgelaufenBaum : Baum Lage BlattA := abgelaufenKern weitergelaufenBaum

/-- Bild 3a: an der Stelle von Bild 3b steht ein Verweis. -/
def abgelaufenBildBaum : Baum Lage BlattA := abgelaufenKern (.blatt .weitergelaufen)

def BlattA.kasten : BlattA → Kasten
  | .weitergelaufen => ⟨"a-weiter", "Weiter mit Bild 3b: Wie oft ist\nder Vertrag schon\nweitergelaufen?", .ende, "NOR40273695", linkM `nachAblauf29⟩
  | .zuerstBild1 => ⟨"a-bild1", "Offen: War die Befristung\nunwirksam, endet der Vertrag\nnicht durch Ablauf. Klären Sie\nzuerst Bild 1 und 2. Bis dahin\nnichts unterschreiben.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .klage => ⟨"a-klage", "Übergabsauftrag: Einwendungen\nbinnen vier Wochen. Klage: zum\nGerichtstermin gehen, ein\nBrief ersetzt das nicht. Sonst\nwird es verbindlich. Sagen\nSie, dass Sie weitergewohnt\nhaben.", .ende, "NOR40105065", linkFrist⟩
  | .offen => ⟨"a-offen", "Offen: Dann kommt es auf\nZeitpunkt und Wortlaut an.\nEine klare Ablehnung nahe am\nEnde kann die Verlängerung\nverhindern. Notieren Sie, wann\nwas kam, und lassen Sie es\nprüfen.", .ende, "NOR40105102", linkM `nachAblauf29⟩
  | .erneuert => ⟨"a-neu", "Der Vertrag ist einmal\nverlängert: fünf Jahre, bei\neinem Vermieter, der kein\nUnternehmer ist, drei. Bis\ndahin müssen Sie nicht räumen\nund können jederzeit kündigen:\nschriftlich, drei Monate zum\nMonatsletzten.", .ende, "NOR40273695", linkM `nachAblauf29⟩
  | .erneuertAlt => ⟨"a-alt", "Der Vertrag ist einmal um drei\nJahre verlängert. Bis dahin\nmüssen Sie nicht räumen und\nkönnen jederzeit kündigen:\nschriftlich, drei Monate zum\nMonatsletzten.", .ende, "NOR40105102", linkM `nachAblauf29⟩
  | .laeuft => ⟨"a-laeuft", "Die Verlängerung läuft noch\nund hat ein festes Ende (drei\noder fünf Jahre nach dem\nalten). Sie können jederzeit\nkündigen: schriftlich, drei\nMonate zum Monatsletzten.", .ende, "NOR40273695", linkM `nachAblauf29⟩
  | .unbefristet => ⟨"a-unbef", "Der Vertrag gilt als\nunbefristet: Er endet nicht\nmehr durch Zeitablauf.\nKündigen kann der Vermieter\nnur über das Gericht und nur\nmit Grund.", .ende, "NOR40273695", linkM `nachAblauf29⟩

/-! ## Drittes Bild: Früher ausziehen -/

inductive BlattF where
  | ausnahme
  | weiterJahr
  | unwirksam
  | wirksamOffen
  | jederzeit
  | nachVerlaengerung
  | jetzt
  | vorher
  | jahrOffen
  deriving DecidableEq, Repr

/-- Zweiter Teil des vierten Bildes (Bild 4b). -/
def jahrBaum : Baum Lage BlattF :=
  sicherNein "verl" "Wurde schon einmal schriftlich\nverlängert?" Lage.schriftlichVerlaengert "NOR40273695" (linkM `endeKuendigungBefristet29)
          (nurJa "jahr" "Ist seit Mietbeginn sicher ein\nJahr vorbei?" (fun l => l.jahrVorbei = .ja) "NOR40273695" (linkM `endeKuendigungBefristet29) (.blatt .jetzt)
            (nurJa "jahr-n" "Ist sicher noch kein Jahr vorbei?" (fun l => l.jahrVorbei = .nein) "NOR40273695" (linkM `endeKuendigungBefristet29) (.blatt .vorher) (.blatt .jahrOffen)))
          (.blatt .nachVerlaengerung)

/-- Das vierte Bild bis zur Frage nach der schriftlichen Verlängerung und dem ersten Jahr; `jahr` steht an dieser Stelle. -/
def frueherKern (jahr : Baum Lage BlattF) : Baum Lage BlattF :=
  geltungsFragen Lage.gbv Lage.ausnahme
    (nurJa "wirk" "Ist die Befristung sicher\nwirksam? (Bild 1 und 2)" (fun l => l.wirksam = .ja) "NOR40273695" (linkM `giltAlsUnbefristet)
      (nurJa "still" "Läuft der Vertrag schon ohne\nneuen Vertrag weiter? (Bild 3)" (fun l => l.stillVerlaengert = .ja) "NOR40273695" (linkM `nachAblauf29) (.blatt .jederzeit)
        jahr)
      (nurJa "unwirk" "Ist sie sicher unwirksam?" (fun l => l.wirksam = .nein) "NOR40273695" (linkM `giltAlsUnbefristet) (.blatt .unwirksam) (.blatt .wirksamOffen)))
    (.blatt .ausnahme)

/-- Der ganze Baum, den die Sätze auswerten. -/
def frueherBaum : Baum Lage BlattF := frueherKern jahrBaum

/-- Bild 4: an der Stelle von Bild 4b steht ein Verweis. -/
def frueherBildBaum : Baum Lage BlattF := frueherKern (.blatt .weiterJahr)

def BlattF.kasten : BlattF → Kasten
  | .ausnahme => ⟨"f-aus", "Offen: Außerhalb des\nMietrechtsgesetzes gilt Ihr\nVertrag. Prüfen Sie, ob er\neine frühere Kündigung\nerlaubt.", .ende, "NOR40105099", linkGeltung⟩
  | .weiterJahr => ⟨"f-weiter", "Weiter mit Bild 4b: Seit wann\nmieten Sie?", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .unwirksam => ⟨"f-unwirk", "Vor dem vereinbarten Ende\nkönnen Sie in der Regel nicht\nordentlich kündigen, außer der\nVertrag erlaubt es. Danach wie\nbei unbefristet. Bei\nunbrauchbarer Wohnung gibt es\nandere Wege: beraten lassen.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .wirksamOffen => ⟨"f-offen", "Offen: Kündigen Sie\nschriftlich, mit Nachweis. Ob\nund ab wann das wirkt, klären\ndie Bilder 1 und 2.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .jederzeit => ⟨"f-jeder", "Sie können jederzeit kündigen:\nschriftlich oder bei Gericht,\ndrei Monate zum Monatsletzten.\nNachweis des Zugangs sichern.", .ende, "NOR40273695", linkM `nachAblauf29⟩
  | .nachVerlaengerung => ⟨"f-verl", "Offen: Ob das Jahr neu zu\nlaufen beginnt, ist nicht\ngeklärt. Kündigen Sie\nschriftlich, mit Nachweis.\nKommt die Kündigung zu früh,\nwirkt sie frühestens zum\nersten erlaubten Termin.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .jetzt => ⟨"f-jetzt", "Sie können kündigen:\nschriftlich oder bei Gericht,\ndrei Monate zum Monatsletzten.\nDas Recht kann der Vertrag\nnicht einschränken. Zugang\nnachweisbar, zum Beispiel\neingeschrieben.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .vorher => ⟨"f-vorher", "Sie können schon jetzt\nschriftlich kündigen. Wirksam\nwird es frühestens zum\nMonatsletzten nach 15 Monaten,\nalso meist mit Ende des 16.\nMonats. Bis dahin zahlen Sie\nMiete.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .jahrOffen => ⟨"f-jahr", "Offen: Schauen Sie nach dem\nDatum des Mietbeginns.\nFrühestes Ende ist der\nMonatsletzte nach 15 Monaten\nab Beginn.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩

def endetDiagramm : Diagramm := zeichnen "Befristete Wohnung: Ist die Befristung gültig?" BlattE.kasten endetBaum
def dauerDiagramm : Diagramm := zeichnen "Ist die Befristung lang genug?" BlattE.kasten dauerBaum
def abgelaufenDiagramm : Diagramm := zeichnen "Befristung abgelaufen, ich wohne noch" BlattA.kasten abgelaufenBildBaum
def weitergelaufenDiagramm : Diagramm := zeichnen "Wie oft ist der Vertrag weitergelaufen?" BlattA.kasten weitergelaufenBaum
def frueherDiagramm : Diagramm := zeichnen "Befristet gemietet: früher ausziehen" BlattF.kasten frueherBildBaum
def jahrDiagramm : Diagramm := zeichnen "Früher ausziehen: seit wann mieten Sie?" BlattF.kasten jahrBaum

/-! ## Sätze -/

/-- **Befund:** Im zweiten Bild (Vertrag ohne Ausnahme, unterschrieben) bei bekanntem Datum ab Juli 2000 und bekannter Dauer sagt der Baum genau dann ‚wirksam‘,
wenn die Dauer die Mindestbefristung des Modells erreicht (bei privatem oder unternehmerischem Vermieter, keine Genossenschaft). -/
theorem befristung_wie_modell (d : Datum) (hd : Datum.le ⟨2000, 7, 1⟩ d = true) (m : Nat) (p : Bool) :
    auswerten ({ basis with abschluss := some d, monate := some m, privat := if p then .ja else .nein } : Lage) dauerBaum =
      if mindestbefristungAm d (!p) ≤ m then BlattE.wirksam else BlattE.kurz := by
  by_cases hn : Datum.le ⟨2026, 1, 1⟩ d = true
  · have h : mindestbefristungAm d (!p) = if p then 36 else 60 := by
      cases p <;> simp [mindestbefristungAm, AustrianLawLean.MRG.Uebergang5Milg.neueFassung29, AustrianLawLean.MRG.Uebergang5Milg.stichtag, AustrianLawLean.MRG.Mietvertrag.mindestbefristungMonate, hn]
    rw [h]
    by_cases h60 : 60 ≤ m
    · have h36 : 36 ≤ m := by omega
      cases p <;> simp [basis, auswerten, dauerBaum, neuBaum, nurJa, sicherNein, abDatum, dauerAb, dauerUnter, hn, h60, h36]
    · by_cases h36 : 36 ≤ m <;> cases p <;>
        simp [basis, auswerten, dauerBaum, neuBaum, nurJa, sicherNein, abDatum, dauerAb, dauerUnter, hn, h60, h36]
  · have h : mindestbefristungAm d (!p) = 36 := by
      simp [mindestbefristungAm, AustrianLawLean.MRG.Uebergang5Milg.neueFassung29, AustrianLawLean.MRG.Uebergang5Milg.stichtag, hn]
    rw [h]
    by_cases h36 : 36 ≤ m <;>
      simp [basis, auswerten, dauerBaum, altBaum, nurJa, sicherNein, abDatum, dauerAb, dauerUnter, hn, hd, h36]

private def nachBlatt (neu : Bool) : NachAblauf → BlattA
  | .beendet => .offen
  | .erneuert => if neu then .erneuert else .erneuertAlt
  | .unbefristet => .unbefristet
  | .offen => .offen

/-- **Befund:** Nach wirksamer Befristung folgt das Bild dem Modell, für ein Ende vor und ab dem 31. Dezember 2025, wenn feststeht, ob der Vermieter abgelehnt hat und ob schon einmal erneuert wurde
(`abgelaufen` heißt: auch die erste Verlängerung ist schon abgelaufen). Ein beendeter Vertrag heißt im Bild ‚offen‘, weil Zeitpunkt und Wortlaut zu prüfen sind. -/
theorem abgelaufen_wie_modell (a : Wertung) (abgelaufen neu : Bool) :
    auswerten ({ basis with wirksam := .ja, abgelehnt := a, schonErneuert := if abgelaufen then .ja else .nein, verlaengerungAbgelaufen := .ja, endeNeu := if neu then .ja else .nein } : Lage) abgelaufenBaum =
      nachBlatt neu (nachAblauf29 a abgelaufen) := by
  cases a <;> cases abgelaufen <;> cases neu <;> decide

/-- **Befund:** Die Teilung in zwei Bilder ändert kein Ergebnis: Wo das erste auf das zweite verweist, liefert dieses dasselbe wie der ganze Baum. -/
theorem abgelaufen_geteilt (l : Lage) :
    auswerten l abgelaufenBaum = (match auswerten l abgelaufenBildBaum with
      | .weitergelaufen => auswerten l weitergelaufenBaum
      | b => b) := by
  cases h0 : l.gericht <;> cases h1 : l.wirksam <;> cases h2 : l.abgelehnt <;>
    simp [abgelaufenBaum, abgelaufenBildBaum, abgelaufenKern, nurJa, auswerten, h0, h1, h2]

/-- **Befund:** Auch die Teilung von Bild 4 ändert kein Ergebnis. -/
theorem frueher_geteilt (l : Lage) :
    auswerten l frueherBaum = (match auswerten l frueherBildBaum with
      | .weiterJahr => auswerten l jahrBaum
      | b => b) := by
  cases h0 : l.gbv <;> cases h1 : l.ausnahme <;> cases h2 : l.wirksam <;> cases h3 : l.stillVerlaengert <;>
    simp [frueherBaum, frueherBildBaum, frueherKern, geltungsFragen, nurJa, sicherNein, auswerten, h0, h1, h2, h3]

/-- **Befund:** Läuft die erste Verlängerung noch, sagt das Bild ‚läuft‘, nicht ‚unbefristet‘. -/
theorem verlaengerung_laeuft :
    auswerten ({ basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .ja, verlaengerungAbgelaufen := .nein } : Lage) abgelaufenBaum = .laeuft := by
  decide

/-- **Befund:** Wer vor Ablauf des Jahres kündigt, scheidet frühestens zum Monatsletzten nach 15 Monaten ab Beginn aus: genau der Termin, den der Kasten nennt. -/
theorem frueher_frist (beginn zugang : Datum) (h : Datum.le (zugang.plusMonate 3) (beginn.plusMonate 15) = true) :
    endeKuendigungBefristet29 beginn zugang = AustrianLawLean.Grundlagen.Kuendigungstermin.monatsende (beginn.plusMonate 15) := by
  simp [endeKuendigungBefristet29, h]

/-- **Befund:** Jedes Blatt aller drei Bäume ist erreichbar. -/
theorem befristung_jedes_blatt :
    [({ basis with gericht := .ja } : Lage), { basis with ausnahme := .ja }, { basis with schriftlich := .nein }, { basis with schriftlich := .offen }, { basis with schriftlich := .nein, ende := .nein }, basis].map (auswerten · endetBaum) =
      [.gericht, .ausnahme, .formfehler, .formOffen, .ohneEnde, .weiter] ∧
    [({ basis with abschluss := some ⟨1999, 1, 1⟩ } : Lage), { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 60 }, { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 24 },
      { basis with abschluss := some ⟨2026, 3, 1⟩ }, { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 48 }, { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 48, gbv := .ja }].map (auswerten · dauerBaum) =
      [.datumOffen, .wirksam, .kurz, .dauerOffen, .privatOffen, .gbv] ∧
    [({ basis with gericht := .ja } : Lage), basis, { basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .nein, endeNeu := .ja }, { basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .nein, endeNeu := .nein },
      { basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .ja, verlaengerungAbgelaufen := .ja }, { basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .ja, verlaengerungAbgelaufen := .nein },
      { basis with wirksam := .ja, abgelehnt := .ja }].map (auswerten · abgelaufenBaum) =
      [.klage, .zuerstBild1, .erneuert, .erneuertAlt, .unbefristet, .laeuft, .offen] ∧
    [({ basis with ausnahme := .ja } : Lage), { basis with wirksam := .nein }, basis, { basis with wirksam := .ja, stillVerlaengert := .ja }, { basis with wirksam := .ja, stillVerlaengert := .nein, schriftlichVerlaengert := .ja },
      { basis with wirksam := .ja, stillVerlaengert := .nein, jahrVorbei := .ja }, { basis with wirksam := .ja, stillVerlaengert := .nein, jahrVorbei := .nein },
      { basis with wirksam := .ja, stillVerlaengert := .nein }].map (auswerten · frueherBaum) =
      [.ausnahme, .unwirksam, .wirksamOffen, .jederzeit, .nachVerlaengerung, .jetzt, .vorher, .jahrOffen] := by
  decide

theorem befristung_anfang :
    (endetDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gericht"] ∧
    (dauerDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gbv"] ∧
    (abgelaufenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gericht"] ∧
    (weitergelaufenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["schon"] ∧
    (frueherDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gbv"] ∧
    (jahrDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verl"] := by decide +kernel

/-- **Satz:** Jeder ‚offen‘-Kasten ist gezeichnet. -/
theorem befristung_offen_sichtbar :
    offeneGezeichnet BlattE.kasten [endetBaum] = true ∧ offeneGezeichnet BlattE.kasten [dauerBaum] = true ∧ offeneGezeichnet BlattA.kasten [abgelaufenBildBaum] = true ∧ offeneGezeichnet BlattA.kasten [weitergelaufenBaum] = true ∧ offeneGezeichnet BlattF.kasten [frueherBildBaum] = true ∧ offeneGezeichnet BlattF.kasten [jahrBaum] = true := by decide +kernel

theorem befristung_verlinkt :
    alleKnotenVerlinkt endetDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true ∧ alleKnotenVerlinkt abgelaufenDiagramm = true ∧ alleKnotenVerlinkt weitergelaufenDiagramm = true ∧ alleKnotenVerlinkt frueherDiagramm = true ∧ alleKnotenVerlinkt jahrDiagramm = true := by
  decide +kernel

theorem befristung_wohlgeformt : endetDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt ∧ abgelaufenDiagramm.Wohlgeformt ∧ weitergelaufenDiagramm.Wohlgeformt ∧ frueherDiagramm.Wohlgeformt ∧ jahrDiagramm.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem befristung_pfeile_eindeutig :
    (endetDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (abgelaufenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (weitergelaufenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (frueherDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (jahrDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-- **Befund:** Ohne bekanntes Datum ist die Mindestdauer offen, und eine Dauer unter drei Jahren ist auch nach altem Recht zu kurz. -/
theorem dauer_randfaelle :
    auswerten ({ basis with monate := some 60 } : Lage) dauerBaum = .datumOffen ∧
    auswerten ({ basis with abschluss := some ⟨2010, 1, 1⟩, monate := some 24 } : Lage) dauerBaum = .kurz ∧
    auswerten ({ basis with abschluss := some ⟨2010, 1, 1⟩ } : Lage) dauerBaum = .dauerOffen := by decide

end AustrianLawLean.MRG.DiagrammBefristung
