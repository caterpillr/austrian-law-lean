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
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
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
  nurJa "fuenf" "Ist die Befristung sicher mindestens\nfünf Jahre lang?" (dauerAb 60) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .wirksam)
    (nurJa "kurz-n" "Ist sie sicher kürzer als drei Jahre?" (dauerUnter 36) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .kurz)
      (nurJa "drei-n" "Ist sie sicher mindestens drei Jahre\nlang (und kürzer als fünf)?" (dauerAb 36) "NOR40273695" (linkM `mindestbefristungAm)
        (nurJa "gbv" "Ist es eine Genossenschafts- oder\ngemeinnützige Wohnung?" (fun l => l.gbv ≠ .nein) "NOR40244831" linkGeltung (.blatt .gbv)
          (nurJa "privat" "War Ihr Vermieter sicher eine Privat-\nperson, kein Unternehmen?" (fun l => l.privat = .ja) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .wirksam)
            (nurJa "firma" "War er sicher ein Unternehmen?" (fun l => l.privat = .nein) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .kurz) (.blatt .privatOffen))))
        (.blatt .dauerOffen)))

def altBaum : Baum Lage BlattE :=
  nurJa "drei-a" "Ist die Befristung sicher mindestens\ndrei Jahre lang?" (dauerAb 36) "NOR40105102" (linkM `mindestbefristungAm) (.blatt .wirksam)
    (nurJa "kurz-a" "Ist sie sicher kürzer als drei Jahre?" (dauerUnter 36) "NOR40105102" (linkM `mindestbefristungAm) (.blatt .kurz) (.blatt .dauerOffen))

def endetBaum : Baum Lage BlattE :=
  nurJa "gericht" "Haben Sie Post vom Gericht:\nAufkündigung, Übergabsauftrag\noder Klage?" (fun l => l.gericht = .ja) "NOR40105065" linkFrist (.blatt .gericht)
    (nurJa "ausnahme" "Gilt eine Ausnahme vom Mietrecht?\n(Haus mit höchstens zwei Wohnungen,\nDienst-, Ferien- oder Heimwohnung,\noder unsicher)" (fun l => l.ausnahme ≠ .nein) "NOR40105099" linkGeltung (.blatt .ausnahme)
      (nurJa "form" "Steht das Ende (Datum oder Dauer) in\neinem Vertrag, den beide unter-\nschrieben haben?" (fun l => l.schriftlich = .ja) "NOR40273695" (linkM `giltAlsUnbefristet) (.blatt .weiter)
        (nurJa "form-n" "Gibt es sicher keine solche Unter-\nschrift oder kein festes Ende?" (fun l => l.schriftlich = .nein) "NOR40273695" (linkM `giltAlsUnbefristet) (.blatt .formfehler) (.blatt .formOffen))))

def dauerBaum : Baum Lage BlattE :=
  nurJa "neu" "Wurde der Vertrag zuletzt 2026 oder\nspäter geschlossen oder verlängert?" (abDatum ⟨2026, 1, 1⟩) "NOR40273695" (linkM `mindestbefristungAm) neuBaum
    (nurJa "alt" "Sicher zwischen 1. Juli 2000 und\n31. Dezember 2025 (zuletzt)?" (abDatum ⟨2000, 7, 1⟩) "NOR40105102" (linkM `mindestbefristungAm) altBaum (.blatt .datumOffen))

def BlattE.kasten : BlattE → Kasten
  | .gericht => ⟨"e-gericht", "Frist im Schreiben beachten, meist\nvier Wochen ab Zustellung. Einwendun-\ngen beim Gericht, sonst wird es\nverbindlich. Sofort beraten lassen.", .ende, "NOR40105065", linkFrist⟩
  | .ausnahme => ⟨"e-ausnahme", "Offen: Außerhalb des Mietrechts-\ngesetzes endet ein befristeter Vertrag\nmeist am Datum, auch mündlich verein-\nbart. Vertrag prüfen lassen, bevor Sie\nauf ein Bleiben bauen.", .ende, "NOR40105099", linkGeltung⟩
  | .formfehler => ⟨"e-form", "Die Befristung ist unwirksam: Der\nVertrag gilt als unbefristet. Sie\nmüssen nicht zum Datum räumen. Aber:\nFrüher ordentlich kündigen können\nauch Sie in der Regel nicht vor dem\nvereinbarten Ende.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .formOffen => ⟨"e-formoffen", "Offen: Suchen Sie den Vertrag und alle\nUnterschriften. Ein festes Ende muss\ndarin stehen. Bei Zweifel: Beratung.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .datumOffen => ⟨"e-datum", "Offen: Suchen Sie das Datum des\nletzten Vertrags oder der letzten\nVerlängerung. Vor Juli 2000 gelten\nandere Regeln. Lassen Sie es prüfen.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .wirksam => ⟨"e-wirksam", "Die Befristung ist wirksam: Der Vertrag\nendet am Datum ohne Kündigung. Früher\nraus: Bild 4. Wohnen Sie danach\nweiter: Bild 3.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .kurz => ⟨"e-kurz", "Die Befristung ist zu kurz: Der Vertrag\ngilt als unbefristet. Sie müssen nicht\nzum Datum räumen. Aber: Früher\nordentlich kündigen können auch Sie\nin der Regel nicht vor dem Datum.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .dauerOffen => ⟨"e-dauer", "Offen: Zählen Sie vom Beginn bis zum\nvereinbarten Ende. Ohne die Dauer\nist nichts entschieden.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .privatOffen => ⟨"e-privat", "Offen: Drei bis fünf Jahre reichen nur\nbei privatem Vermieter. Wer mehrere\nWohnungen vermietet, ist meist Unter-\nnehmer. Lassen Sie das prüfen.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩
  | .gbv => ⟨"e-gbv", "Offen: Für gemeinnützige Vermieter\ngibt es Sonderregeln. Fragen Sie die\nMietberatung oder lassen Sie den\nVertrag prüfen.", .ende, "NOR40244831", linkGeltung⟩
  | .weiter => ⟨"e-weiter", "Die Form passt. Ob die Dauer reicht,\nzeigt Bild 2.", .ende, "NOR40273695", linkM `mindestbefristungAm⟩

/-! ## Zweites Bild: Abgelaufen und Sie wohnen noch -/

inductive BlattA where
  | zuerstBild1
  | klage
  | erneuert
  | erneuertAlt
  | unbefristet
  | offen
  deriving DecidableEq, Repr

def abgelaufenBaum : Baum Lage BlattA :=
  nurJa "gericht" "Haben Sie Post vom Gericht:\nÜbergabsauftrag oder Klage?" (fun l => l.gericht = .ja) "NOR40105065" linkFrist (.blatt .klage)
    (nurJa "wirk" "Ist die Befristung sicher wirksam?\n(Bild 1 und 2)" (fun l => l.wirksam = .ja) "NOR40273695" (linkM `giltAlsUnbefristet)
      (nurJa "abgelehnt" "Sicher weder eine Ablehnung noch\neine Klage rund um das Ende?" (fun l => l.abgelehnt = .nein) "NOR40105102" (linkM `nachAblauf29)
        (nurJa "schon" "Ist der Vertrag schon einmal ohne\nneuen Vertrag weitergelaufen?" (fun l => l.schonErneuert = .ja) "NOR40273695" (linkM `nachAblauf29) (.blatt .unbefristet)
          (nurJa "erst" "Sicher zum ersten Mal?" (fun l => l.schonErneuert = .nein) "NOR40273695" (linkM `nachAblauf29)
            (nurJa "neu" "War das vereinbarte Ende am\n31. Dezember 2025 oder später?" (fun l => l.endeNeu = .ja) "NOR40273695" (linkM `mindestbefristungAm) (.blatt .erneuert)
              (nurJa "vor" "War es sicher früher?" (fun l => l.endeNeu = .nein) "NOR40105102" (linkM `mindestbefristungAm) (.blatt .erneuertAlt) (.blatt .offen)))
            (.blatt .offen)))
        (.blatt .offen))
      (.blatt .zuerstBild1))

def BlattA.kasten : BlattA → Kasten
  | .zuerstBild1 => ⟨"a-bild1", "Offen: War die Befristung unwirksam,\nendet der Vertrag nicht durch Ablauf.\nKlären Sie zuerst Bild 1 und 2. Bis dahin\nnichts unterschreiben.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .klage => ⟨"a-klage", "Frist im Schreiben beachten, meist\nvier Wochen. Einwendungen oder zum\nTermin, sonst wird es verbindlich.\nWenn Sie vorher weitergewohnt haben,\nsagen Sie das.", .ende, "NOR40105065", linkFrist⟩
  | .offen => ⟨"a-offen", "Offen: Dann kommt es auf Zeitpunkt und\nWortlaut an. Eine klare Ablehnung nahe\nam Ende kann die Verlängerung verhin-\ndern. Notieren Sie, wann was kam, und\nlassen Sie es prüfen.", .ende, "NOR40105102", linkM `nachAblauf29⟩
  | .erneuert => ⟨"a-neu", "Der Vertrag ist einmal verlängert:\nfünf Jahre, bei privatem Vermieter\ndrei. Sie müssen nicht räumen und\nkönnen jederzeit kündigen: schriftlich,\ndrei Monate zum Monatsletzten.", .ende, "NOR40273695", linkM `nachAblauf29⟩
  | .erneuertAlt => ⟨"a-alt", "Der Vertrag ist einmal um drei Jahre\nverlängert. Sie müssen nicht räumen\nund können jederzeit kündigen:\nschriftlich, drei Monate zum\nMonatsletzten.", .ende, "NOR40105102", linkM `nachAblauf29⟩
  | .unbefristet => ⟨"a-unbef", "Der Vertrag gilt als unbefristet: Er\nendet nicht mehr durch Zeitablauf.\nKündigen kann der Vermieter nur über\ndas Gericht und nur mit Grund.", .ende, "NOR40273695", linkM `nachAblauf29⟩

/-! ## Drittes Bild: Früher ausziehen -/

inductive BlattF where
  | ausnahme
  | unwirksam
  | wirksamOffen
  | jederzeit
  | nachVerlaengerung
  | jetzt
  | vorher
  | jahrOffen
  deriving DecidableEq, Repr

def frueherBaum : Baum Lage BlattF :=
  nurJa "ausnahme" "Gilt eine Ausnahme vom Mietrecht,\noder sind Sie unsicher?\n(siehe Bild 1)" (fun l => l.ausnahme ≠ .nein) "NOR40105099" linkGeltung (.blatt .ausnahme)
    (nurJa "wirk" "Ist die Befristung sicher wirksam?\n(Bild 1 und 2)" (fun l => l.wirksam = .ja) "NOR40273695" (linkM `giltAlsUnbefristet)
      (nurJa "still" "Läuft der Vertrag schon ohne neuen\nVertrag weiter? (Bild 3)" (fun l => l.stillVerlaengert = .ja) "NOR40273695" (linkM `nachAblauf29) (.blatt .jederzeit)
        (nurJa "verl" "Wurde schon einmal schriftlich\nverlängert, oder unsicher?" (fun l => l.schriftlichVerlaengert ≠ .nein) "NOR40273695" (linkM `endeKuendigungBefristet29) (.blatt .nachVerlaengerung)
          (nurJa "jahr" "Ist seit Mietbeginn sicher ein Jahr\nvorbei?" (fun l => l.jahrVorbei = .ja) "NOR40273695" (linkM `endeKuendigungBefristet29) (.blatt .jetzt)
            (nurJa "jahr-n" "Ist sicher noch kein Jahr vorbei?" (fun l => l.jahrVorbei = .nein) "NOR40273695" (linkM `endeKuendigungBefristet29) (.blatt .vorher) (.blatt .jahrOffen)))))
      (nurJa "unwirk" "Ist sie sicher unwirksam?" (fun l => l.wirksam = .nein) "NOR40273695" (linkM `giltAlsUnbefristet) (.blatt .unwirksam) (.blatt .wirksamOffen)))

def BlattF.kasten : BlattF → Kasten
  | .ausnahme => ⟨"f-aus", "Offen: Außerhalb des Mietrechts-\ngesetzes gilt Ihr Vertrag. Prüfen Sie,\nob er eine frühere Kündigung erlaubt.", .ende, "NOR40105099", linkGeltung⟩
  | .unwirksam => ⟨"f-unwirk", "Vor dem vereinbarten Ende können Sie\nin der Regel nicht ordentlich kündigen,\naußer der Vertrag erlaubt es. Danach\nwie bei unbefristet. Bei unbrauchbarer\nWohnung gibt es andere Wege: beraten\nlassen.", .ende, "NOR40273695", linkM `giltAlsUnbefristet⟩
  | .wirksamOffen => ⟨"f-offen", "Offen: Kündigen Sie schriftlich, mit\nNachweis. Ob und ab wann das wirkt,\nklären die Bilder 1 und 2.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .jederzeit => ⟨"f-jeder", "Sie können jederzeit kündigen:\nschriftlich oder bei Gericht, drei\nMonate zum Monatsletzten. Nachweis\ndes Zugangs sichern.", .ende, "NOR40273695", linkM `nachAblauf29⟩
  | .nachVerlaengerung => ⟨"f-verl", "Offen: Ob das Jahr neu zu laufen\nbeginnt, ist nicht geklärt. Kündigen\nSie schriftlich, mit Nachweis: Sie\nwirkt spätestens zum frühesten\nerlaubten Termin.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .jetzt => ⟨"f-jetzt", "Sie können kündigen: schriftlich oder\nbei Gericht, drei Monate zum Monats-\nletzten. Das Recht kann der Vertrag\nnicht einschränken. Zugang nach-\nweisbar, zum Beispiel eingeschrieben.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .vorher => ⟨"f-vorher", "Sie können schon jetzt schriftlich\nkündigen. Wirksam wird es frühestens\nzum Monatsletzten nach 15 Monaten,\nalso meist mit Ende des 16. Monats.\nBis dahin zahlen Sie Miete.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩
  | .jahrOffen => ⟨"f-jahr", "Offen: Schauen Sie nach dem Datum des\nMietbeginns. Frühestes Ende ist der\nMonatsletzte nach 15 Monaten ab\nBeginn.", .ende, "NOR40273695", linkM `endeKuendigungBefristet29⟩

def endetDiagramm : Diagramm := zeichnen "Befristete Wohnung: Ist die Befristung gültig?" BlattE.kasten endetBaum
def dauerDiagramm : Diagramm := zeichnen "Ist die Befristung lang genug?" BlattE.kasten dauerBaum
def abgelaufenDiagramm : Diagramm := zeichnen "Befristung abgelaufen, ich wohne noch" BlattA.kasten abgelaufenBaum
def frueherDiagramm : Diagramm := zeichnen "Befristet gemietet: früher ausziehen" BlattF.kasten frueherBaum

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
      cases p <;> simp [basis, auswerten, dauerBaum, neuBaum, nurJa, abDatum, dauerAb, dauerUnter, hn, h60, h36]
    · by_cases h36 : 36 ≤ m <;> cases p <;>
        simp [basis, auswerten, dauerBaum, neuBaum, nurJa, abDatum, dauerAb, dauerUnter, hn, h60, h36]
  · have h : mindestbefristungAm d (!p) = 36 := by
      simp [mindestbefristungAm, AustrianLawLean.MRG.Uebergang5Milg.neueFassung29, AustrianLawLean.MRG.Uebergang5Milg.stichtag, hn]
    rw [h]
    by_cases h36 : 36 ≤ m <;>
      simp [basis, auswerten, dauerBaum, altBaum, nurJa, abDatum, dauerAb, dauerUnter, hn, hd, h36]

private def nachBlatt : NachAblauf → BlattA
  | .beendet => .offen
  | .erneuert => .erneuert
  | .unbefristet => .unbefristet
  | .offen => .offen

/-- **Befund:** Nach wirksamer Befristung folgt das Bild dem Modell, wenn feststeht, ob der Vermieter abgelehnt hat und ob schon einmal erneuert wurde
(ein Ende ab 31. Dezember 2025). Ein beendeter Vertrag heißt im Bild ‚offen‘, weil Zeitpunkt und Wortlaut zu prüfen sind. -/
theorem abgelaufen_wie_modell (a : Wertung) (s : Bool) :
    auswerten ({ basis with wirksam := .ja, abgelehnt := a, schonErneuert := if s then .ja else .nein, endeNeu := .ja } : Lage) abgelaufenBaum =
      nachBlatt (nachAblauf29 a s) := by
  cases a <;> cases s <;> decide

/-- **Befund:** Wer vor Ablauf des Jahres kündigt, scheidet frühestens zum Monatsletzten nach 15 Monaten ab Beginn aus: genau der Termin, den der Kasten nennt. -/
theorem frueher_frist (beginn zugang : Datum) (h : Datum.le (zugang.plusMonate 3) (beginn.plusMonate 15) = true) :
    endeKuendigungBefristet29 beginn zugang = AustrianLawLean.Grundlagen.Kuendigungstermin.monatsende (beginn.plusMonate 15) := by
  simp [endeKuendigungBefristet29, h]

/-- **Befund:** Jedes Blatt aller drei Bäume ist erreichbar. -/
theorem befristung_jedes_blatt :
    [({ basis with gericht := .ja } : Lage), { basis with ausnahme := .ja }, { basis with schriftlich := .nein }, { basis with schriftlich := .offen }, basis].map (auswerten · endetBaum) =
      [.gericht, .ausnahme, .formfehler, .formOffen, .weiter] ∧
    [({ basis with abschluss := some ⟨1999, 1, 1⟩ } : Lage), { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 60 }, { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 24 },
      { basis with abschluss := some ⟨2026, 3, 1⟩ }, { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 48 }, { basis with abschluss := some ⟨2026, 3, 1⟩, monate := some 48, gbv := .ja }].map (auswerten · dauerBaum) =
      [.datumOffen, .wirksam, .kurz, .dauerOffen, .privatOffen, .gbv] ∧
    [({ basis with gericht := .ja } : Lage), basis, { basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .nein, endeNeu := .ja }, { basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .nein, endeNeu := .nein },
      { basis with wirksam := .ja, abgelehnt := .nein, schonErneuert := .ja }, { basis with wirksam := .ja, abgelehnt := .ja }].map (auswerten · abgelaufenBaum) =
      [.klage, .zuerstBild1, .erneuert, .erneuertAlt, .unbefristet, .offen] ∧
    [({ basis with ausnahme := .ja } : Lage), { basis with wirksam := .nein }, basis, { basis with wirksam := .ja, stillVerlaengert := .ja }, { basis with wirksam := .ja, stillVerlaengert := .nein, schriftlichVerlaengert := .ja },
      { basis with wirksam := .ja, stillVerlaengert := .nein, jahrVorbei := .ja }, { basis with wirksam := .ja, stillVerlaengert := .nein, jahrVorbei := .nein },
      { basis with wirksam := .ja, stillVerlaengert := .nein }].map (auswerten · frueherBaum) =
      [.ausnahme, .unwirksam, .wirksamOffen, .jederzeit, .nachVerlaengerung, .jetzt, .vorher, .jahrOffen] := by
  decide

theorem befristung_anfang :
    (endetDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gericht"] ∧
    (dauerDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["neu"] ∧
    (abgelaufenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gericht"] ∧
    (frueherDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ausnahme"] := by decide +kernel

/-- **Satz:** Jeder ‚offen‘-Kasten ist gezeichnet. -/
theorem befristung_offen_sichtbar :
    offeneGezeichnet BlattE.kasten [endetBaum] = true ∧ offeneGezeichnet BlattE.kasten [dauerBaum] = true ∧ offeneGezeichnet BlattA.kasten [abgelaufenBaum] = true ∧ offeneGezeichnet BlattF.kasten [frueherBaum] = true := by decide +kernel

theorem befristung_verlinkt :
    alleKnotenVerlinkt endetDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true ∧ alleKnotenVerlinkt abgelaufenDiagramm = true ∧ alleKnotenVerlinkt frueherDiagramm = true := by
  decide +kernel

theorem befristung_wohlgeformt : endetDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt ∧ abgelaufenDiagramm.Wohlgeformt ∧ frueherDiagramm.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem befristung_pfeile_eindeutig :
    (endetDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (dauerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (abgelaufenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (frueherDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.MRG.DiagrammBefristung
