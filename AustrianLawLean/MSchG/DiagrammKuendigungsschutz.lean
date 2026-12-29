import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.MSchG.KarenzSchutz
import AustrianLawLean.APSG.Kuendigungsschutz
import AustrianLawLean.BEinstG.Kuendigung
import AustrianLawLean.BEinstG.Beschwerde19
import AustrianLawLean.ArbVG.Betriebsratsschutz
import AustrianLawLean.AVRAG.Sterbebegleitung15a

/-!
# Entscheidungsbaum ‚Darf mein Arbeitgeber mir überhaupt kündigen?‘

Sechs Bilder: (1, 2) Schwangerschaft und Geburt (§§ 10, 12 MSchG, `NOR40178133`); (3) Karenz und Elternteilzeit (§§ 15, 15a, 15n MSchG, § 7 VKG); (4) Dienst beim Heer
oder Zivildienst (§§ 12, 13 APSG); (5) Betriebsrat, Sterbebegleitung (§§ 120 bis 122 ArbVG, § 15a AVRAG `NOR40268858`); (6) begünstigte Behinderte (§§ 8, 14, 19 BEinstG,
`NOR40232282`, `NOR40278482`, `NOR40170141`). Stand 29. Dezember 2026.
Die Weichen kommen aus `MSchG.Mutterschutz`, `MSchG.KarenzSchutz`, `APSG.Kuendigungsschutz`, `ArbVG.Betriebsratsschutz`, `AVRAG.Sterbebegleitung15a`,
`BEinstG.Kuendigung` und `BEinstG.Beschwerde19`; die Vergleichssätze stehen unten.

## Rechtsprechung

* **RS0028233, RS0107828:** Wer unwirksam gekündigt wird, kann den Fortbestand nicht zeitlich unbegrenzt geltend machen. RS0107828 nennt das für § 8 Abs 2 BEinstG und sagt, dass
  die gekündigte Person den Dienstgeber über ihre Eigenschaft aufklären muss. Deshalb raten die Kästen: sofort schriftlich. Nur als Rechtssatz gelesen.
* **RS0052728:** In der Probezeit gilt der Mutterschutz-Kündigungsschutz nicht; die Auflösung wegen Schwangerschaft verstößt gegen das Gleichbehandlungsgesetz (Rechtssatz und Beisätze gelesen).
* **RS0111397** (nach `MSchG.Mutterschutz`, nicht neu gelesen): Die Bekanntgabe der Schwangerschaft nach § 10 Abs 2 braucht Mitteilung und ärztliche Bestätigung; beides muss nicht gleichzeitig geschehen (Spannung in `MSchG.Mutterschutz`).

## Befunde

* **Befund:** Eine dem Arbeitgeber bekannte Schwangerschaft macht die Kündigung ohne Zustimmung des Gerichts unwirksam, eine rechtzeitig nachgemeldete ebenso (`mutter_wie_modell`).
  In der Probezeit und bei freien Dienstnehmerinnen gilt das nicht (`probe_frei_wie_modell`).
* **Befund:** Bei begünstigten Behinderten sind gegen die Entscheidung des Behindertenausschusses sechs Wochen Beschwerdefrist, nicht vier (`behindert_wie_modell`).

## Zweifel

* Der Arbeitstag der fünf Tage in § 10 Abs 2 ist im Modell ein Parameter; die Kästen raten, sofort zu melden.
* Bei Karenz und Elternteilzeit rechnet das Bild mit Monaten und Wochen nach den Lesarten des Modells; die Randtage können offen sein.

## Nicht modelliert

* Lehrlinge (§ 15 Berufsausbildungsgesetz), Kündigungsschutz bei Bildungs- und Pflegekarenz (nur Anfechtung, siehe Baum ‚Anfechten‘), öffentliche Bedienstete.
* Die Gründe, aus denen ein Gericht oder der Behindertenausschuss zustimmt, bleiben offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 12, 15n MSchG, § 8 BEinstG (Entscheidungsbaum zum besonderen Kündigungsschutz) | `schutz_jedes_blatt`, `mutter_wie_modell`, `karenz_ende_wie_modell`, `behindert_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.DiagrammKuendigungsschutz

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def linkMutter (n : Lean.Name) : String := docs `AustrianLawLean.MSchG.Mutterschutz (`AustrianLawLean.MSchG.Mutterschutz ++ n)
def linkKarenz (n : Lean.Name) : String := docs `AustrianLawLean.MSchG.KarenzSchutz (`AustrianLawLean.MSchG.KarenzSchutz ++ n)
def linkApsg : String := docs `AustrianLawLean.APSG.Kuendigungsschutz `AustrianLawLean.APSG.Kuendigungsschutz.wirkung
def linkBr : String := docs `AustrianLawLean.ArbVG.Betriebsratsschutz `AustrianLawLean.ArbVG.Betriebsratsschutz.kuendigungWirkung120
def linkSterbe : String := docs `AustrianLawLean.AVRAG.Sterbebegleitung15a `AustrianLawLean.AVRAG.Sterbebegleitung15a.schutz15a
def linkBeh (n : Lean.Name) : String := docs `AustrianLawLean.BEinstG.Kuendigung (`AustrianLawLean.BEinstG.Kuendigung ++ n)
def linkBeschw (n : Lean.Name) : String := docs `AustrianLawLean.BEinstG.Beschwerde19 (`AustrianLawLean.BEinstG.Beschwerde19 ++ n)

/-- Nur ein sicheres Ja nimmt den rechten Weg; ‚nein‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Nur ein sicheres Nein nimmt den linken Weg; ‚ja‘ und ‚weiß nicht‘ gehen gemeinsam weiter. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "sicher nein" else "ja oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-! ## Erstes Bild: Schwangerschaft und Geburt -/

/-- Lage zum ersten Bild. -/
structure LageM where
  /-- Schwanger, Entbindung vor weniger als vier Monaten oder Fehlgeburt vor weniger als vier Wochen? -/
  betroffen : Wertung := .offen
  /-- Kam die Kündigung erst nach einer Fehlgeburt? -/
  fehlgeburt : Wertung := .offen
  /-- Vereinbarte Probezeit, die noch läuft? -/
  probe : Wertung := .offen
  /-- Freie Dienstnehmerin? -/
  frei : Wertung := .offen
  /-- Ist es eine fristlose Entlassung? -/
  entlassung : Wertung := .offen
  /-- Hat das Gericht vorher zugestimmt? -/
  zugestimmt : Wertung := .offen
  /-- Wusste der Arbeitgeber von Schwangerschaft oder Geburt? -/
  bekannt : Wertung := .offen
  /-- Sind die fünf Arbeitstage seit dem Zugang schon vorbei? -/
  fristVorbei : Wertung := .offen

inductive BlattM where
  | keinSchutz
  | probe
  | frei
  | fehlgeburt
  | entlassung
  | zugestimmt
  | unwirksam
  | melden
  | nachholen
  | weiter
  deriving DecidableEq, Repr

/-- Bild 1 bis zu den Fragen nach Probezeit und freiem Vertrag; `rest` kommt, wenn keine davon sicher zutrifft. -/
def mutterOben (rest : Baum LageM BlattM) : Baum LageM BlattM :=
  sicherNein "betroffen" "Als die Kündigung kam:\nschwanger, Geburt vor\nweniger als 4 Monaten\noder Fehlgeburt vor\nweniger als 4 Wochen?" LageM.betroffen "NOR40178133" (linkMutter `inSchutzfrist)
    (.blatt .keinSchutz)
    (sicherJa "probe" "Probezeit vereinbart und\nnoch nicht abgelaufen\n(höchstens 1 Monat)?" LageM.probe "NOR40151376" (linkMutter `aufloesung)
      (.blatt .probe)
    (sicherJa "frei" "Sind Sie freie\nDienstnehmerin (freier\nDienstvertrag)?" LageM.frei "NOR40178133" (linkMutter `anfechtbarFrei)
      (.blatt .frei)
      rest))

/-- Bild 2: die Fragen nach der Entlassung, der Zustimmung und der Kenntnis. -/
def mutterRest : Baum LageM BlattM :=
  sicherJa "entl" "Sind Sie fristlos\nentlassen worden?" LageM.entlassung "NOR40178133" (linkMutter `kuendigung)
      (.blatt .entlassung)
      (sicherJa "zust" "Hat ein Gericht vorher\nzugestimmt? (Sie wären\ndort Partei gewesen.)" LageM.zugestimmt "NOR40178133" (linkMutter `kuendigung)
        (.blatt .zugestimmt)
        (sicherJa "fg" "Kam die Kündigung erst\nnach einer Fehlgeburt\n(höchstens 4 Wochen\ndanach)?" LageM.fehlgeburt "NOR40178133" (linkMutter `kuendigung)
          (.blatt .fehlgeburt)
          (sicherJa "bek" "Wusste Ihr Arbeitgeber\nsicher davon?" LageM.bekannt "NOR40178133" (linkMutter `kuendigung)
            (.blatt .unwirksam)
            (sicherJa "fuenf" "Sind seit dem Zugang der\nKündigung schon fünf\nArbeitstage vorbei?" LageM.fristVorbei "NOR40178133" (linkMutter `kuendigung)
              (.blatt .nachholen) (.blatt .melden)))))

def mutterBaum : Baum LageM BlattM := mutterOben mutterRest
/-- Das gezeichnete erste Bild: Der Rest kommt in Bild 2. -/
def mutterBildBaum : Baum LageM BlattM := mutterOben (.blatt .weiter)

def BlattM.kasten : BlattM → Kasten
  | .weiter => { id := "m-weiter", text := "Sonst weiter in Bild 2.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .keinSchutz => { id := "m-kein", text := "Dieser Schutz gilt\nnicht. In Karenz: Bild\n3. Sonst Anfechtung\nprüfen (2 Wochen ab\nZugang, bei\nDiskriminierung 14\nTage). Lehrlinge: eigene\nRegeln.", nor := "NOR40178133", url := linkMutter `inSchutzfrist }
  | .probe => { id := "m-probe", text := "Dieser Schutz hilft hier\nnicht. Wegen der\nSchwangerschaft darf\ntrotzdem nicht gelöst\nwerden: Klage binnen 14\nTagen ab Zugang (oder\nSchadenersatz binnen 6\nMonaten).", nor := "NOR40151376", url := linkMutter `aufloesung }
  | .frei => { id := "m-frei", text := "Nicht von selbst\nunwirksam. Wegen\nSchwangerschaft\nanfechtbar: Klage binnen\n2 Wochen ab Ausspruch\nder Kündigung. Sofort\nzur AK.", nor := "NOR40178133", url := linkMutter `anfechtbarFrei }
  | .fehlgeburt => { id := "m-fg", text := "Die Kündigung ist\nunwirksam, auch wenn er\nnichts wusste. Sofort\nwidersprechen, am besten\nschriftlich mit\nNachweis. Zur AK.\nUnsicher? Auch binnen\n2 Wochen klagen.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .entlassung => { id := "m-entl", text := "Eine Entlassung braucht\nvorher das Gericht. Nur\nbei schweren Gründen\ngeht es nachträglich.\nSofort widersprechen und\nzur AK.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .zugestimmt => { id := "m-zust", text := "Die Kündigung kann\nwirksam sein. Lesen Sie\ndas Urteil und fragen\nSie sofort, ob noch ein\nRechtsmittel läuft (kurze\nFrist).", nor := "NOR40178133", url := linkMutter `gerichtlicheZustimmungErteilbar }
  | .unwirksam => { id := "m-unw", text := "Die Kündigung ist\nunwirksam. Sofort sagen,\ndass Sie weiter arbeiten\nwollen, am besten\nschriftlich mit Nachweis.\nUnsicher (Probezeit,\nfreier Vertrag)? Auch\nbinnen 2 Wochen klagen.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .melden => { id := "m-meld", text := "Heute melden, mit\närztlicher Bestätigung,\nam besten eingeschrieben.\nSind die 5 Arbeitstage\nnoch nicht vorbei, ist\ndie Kündigung dann\nunwirksam. Sonst trotzdem\nmelden und zur AK.\nProbezeit oder freier\nVertrag: 2 Wochen Klage.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .nachholen => { id := "m-nach", text := "Offen: Ohne eigene\nSchuld zu spät? Sofort\nnachholen. Sonst gilt\nder Schutz meist nicht.\nAnfechtung: 2 Wochen ab\nZugang. Zur AK.", nor := "NOR40178133", url := linkMutter `kuendigung }

/-! ## Zweites Bild: Karenz und Elternteilzeit -/

/-- Lage zum zweiten Bild. -/
structure LageK where
  /-- Sind Sie in Karenz oder Elternteilzeit, oder haben Sie eine davon angekündigt? -/
  betroffen : Wertung := .offen
  /-- Ist es Elternteilzeit (statt Karenz)? -/
  teilzeit : Wertung := .offen
  /-- Ist das Kind schon geboren? -/
  geboren : Wertung := .offen
  /-- Liegt der Beginn sicher mehr als vier Monate in der Zukunft? -/
  zuFrueh : Wertung := .offen
  /-- Endete die Karenz oder Teilzeit sicher vor mehr als vier Wochen? -/
  lange : Wertung := .offen
  /-- Ist das Kind sicher schon vier Jahre und vier Wochen alt? -/
  vierJahre : Wertung := .offen

inductive BlattK where
  | keinSchutz
  | vorGeburt
  | zuFrueh
  | vorbei
  | vorbeiTeilzeit
  | motiv
  | schutz
  deriving DecidableEq, Repr

def karenzBaum : Baum LageK BlattK :=
  sicherNein "betr" "Als die Kündigung kam:\nKarenz oder Teilzeit\n(Mutter oder Vater)\nlaufend, angekündigt\noder kurz davor beendet?" LageK.betroffen "NOR40255811" (linkKarenz `karenzSchutz)
    (.blatt .keinSchutz)
    (sicherNein "geb" "War Ihr Kind da schon\ngeboren?" LageK.geboren "NOR40255811" (linkKarenz `abBeginn)
      (.blatt .vorGeburt)
      (sicherJa "frueh" "Beginnt die Karenz oder\nTeilzeit erst mehr als\nvier Monate nach Zugang\nder Kündigung?" LageK.zuFrueh "NOR40255819" (linkKarenz `abBeginn)
        (.blatt .zuFrueh)
        (sicherJa "tz" "Ist es Elternteilzeit\n(weniger Stunden)?" LageK.teilzeit "NOR40255819" (linkKarenz `teilzeitSchutz)
          (sicherJa "vier" "War das Kind bei Zugang\nschon älter als 4 Jahre\nund 4 Wochen?" LageK.vierJahre "NOR40255819" (linkKarenz `teilzeitSchutz)
            (.blatt .motiv)
            (sicherJa "tlange" "Kam die Kündigung erst\nmehr als vier Wochen nach\nEnde der Teilzeit?" LageK.lange "NOR40255819" (linkKarenz `teilzeitSchutz) (.blatt .vorbeiTeilzeit) (.blatt .schutz)))
          (sicherJa "klange" "Kam die Kündigung erst\nmehr als vier Wochen nach\nEnde der Karenz?" LageK.lange "NOR40255811" (linkKarenz `karenzSchutz) (.blatt .vorbei) (.blatt .schutz)))))

def BlattK.kasten : BlattK → Kasten
  | .keinSchutz => { id := "k-kein", text := "Dieser Schutz gilt\nnicht. Schwanger oder\ngerade entbunden: Bild\n1. Sonst Anfechtung: 2\nWochen.", nor := "NOR40255811", url := linkKarenz `karenzSchutz }
  | .vorGeburt => { id := "k-vor", text := "Mutter: Die\nSchwangerschaft schützt\n(Bild 1 und 2). Vater: noch\nkein Karenzschutz vor\nder Geburt. Anfechtung:\n2 Wochen.", nor := "NOR40255811", url := linkKarenz `abBeginn }
  | .zuFrueh => { id := "k-frueh", text := "Dieser Schutz beginnt\nerst vier Monate vor dem\nAntritt. Bild 1, 2 und die\nAnfechtung prüfen (2\nWochen).", nor := "NOR40255811", url := linkKarenz `abBeginn }
  | .vorbei => { id := "k-ende", text := "Dieser Karenzschutz ist\nvorbei. Prüfen Sie die\nanderen Bilder und die\nAnfechtung (2 Wochen ab\nZugang, bei\nDiskriminierung 14 Tage).", nor := "NOR40255811", url := linkKarenz `karenzSchutz }
  | .vorbeiTeilzeit => { id := "k-tende", text := "Dieser Teilzeitschutz\nist vorbei. Prüfen Sie\ndie anderen Bilder und\ndie Anfechtung (2 Wochen\nab Zugang, bei\nDiskriminierung 14 Tage).", nor := "NOR40255819", url := linkKarenz `teilzeitSchutz }
  | .motiv => { id := "k-motiv", text := "Kein fester Schutz mehr.\nAnfechtbar, wenn wegen\nder Teilzeit gekündigt\nwird: Begründung binnen 5\nKalendertagen ab Zugang\nschriftlich verlangen und\nsofort klagen.", nor := "NOR40255819", url := linkKarenz `anfechtbarAbs2 }
  | .schutz => { id := "k-schutz", text := "Kündigung nur mit\nvorheriger Zustimmung\ndes Gerichts, sonst\nunwirksam. Sofort\nwidersprechen, am besten\nschriftlich mit\nNachweis. Unsicher? Auch\nbinnen 2 Wochen ab\nZugang anfechten.", nor := "NOR40255811", url := linkKarenz `karenzSchutz }

/-! ## Drittes Bild: Heer, Zivildienst, Betriebsrat, Sterbebegleitung -/

/-- Lage zum dritten Bild. -/
structure LageD where
  /-- Einberufen (Zuweisungsbescheid), im Dienst oder kurz danach? -/
  dienst : Wertung := .offen
  /-- Wusste der Arbeitgeber davon? -/
  bekannt : Wertung := .offen
  /-- Betriebsratsmitglied, Ersatzmitglied oder Wahlwerber? -/
  betriebsrat : Wertung := .offen
  /-- Sicher Mitglied, nicht nur Ersatzmitglied oder Wahlwerber? -/
  mitglied : Wertung := .offen
  /-- Sterbebegleitung, Begleitung eines schwer kranken Kindes oder Reha-Begleitung bekanntgegeben? -/
  sterbe : Wertung := .offen

inductive BlattD where
  | keinSchutz
  | dienst
  | dienstMelden
  | betriebsrat
  | ersatz
  | sterbe
  | weiter
  deriving DecidableEq, Repr

/-- Bild 5: Betriebsrat und Sterbebegleitung. -/
def betriebBaum : Baum LageD BlattD :=
  sicherNein "br" "Sind Sie im Betriebsrat,\nErsatzmitglied oder\nkandidieren Sie?" LageD.betriebsrat "NOR12097095" linkBr
      (sicherNein "sterbe" "Haben Sie Sterbebegleitung,\nBegleitung eines schwer\nkranken Kindes oder eines\nKindes zur Reha\nbekanntgegeben?" LageD.sterbe "NOR40268858" linkSterbe
        (.blatt .keinSchutz) (.blatt .sterbe))
      (sicherJa "mitgl" "Sicher Mitglied des\nBetriebsrats (nicht nur\nErsatz oder Kandidat)?" LageD.mitglied "NOR12097095" linkBr (.blatt .betriebsrat) (.blatt .ersatz))

/-- Bild 4 bis zur Frage nach Heer oder Zivildienst; `rest` kommt bei sicher nein. -/
def dienstOben (rest : Baum LageD BlattD) : Baum LageD BlattD :=
  sicherNein "dienst" "Heer oder Zivildienst:\nAls die Kündigung kam\neinberufen, im Dienst oder\nEnde höchstens 1 Monat her\n(unter 2 Monaten Dienst:\nhalbe Dauer)?" LageD.dienst "NOR40047448" linkApsg
    rest
    (sicherJa "dbek" "Wusste Ihr Arbeitgeber\nsicher davon?" LageD.bekannt "NOR40047448" linkApsg
      (.blatt .dienst) (.blatt .dienstMelden))

def dienstBaum : Baum LageD BlattD := dienstOben betriebBaum
/-- Das gezeichnete vierte Bild: Der Rest kommt in Bild 5. -/
def dienstBildBaum : Baum LageD BlattD := dienstOben (.blatt .weiter)

def BlattD.kasten : BlattD → Kasten
  | .weiter => { id := "d-weiter", text := "Weiter in Bild 5.", nor := "NOR12097095", url := linkBr }
  | .keinSchutz => { id := "d-kein", text := "Keiner dieser Gründe.\nBild 6 und Anfechtung\nprüfen (2 Wochen ab\nZugang). Lehrlinge: eigene\nRegeln.", nor := "NOR40047448", url := linkApsg }
  | .dienst => { id := "d-ja", text := "Nur mit Zustimmung des\nGerichts, sonst\nunwirksam. Sofort\nwidersprechen, am besten\nschriftlich. Bei langen\nDiensten endet der Schutz\nfrüher. Unsicher? Auch\nbinnen 2 Wochen ab\nZugang anfechten.", nor := "NOR40047448", url := linkApsg }
  | .dienstMelden => { id := "d-meld", text := "Offen: Sofort mitteilen,\nmit Einberufung. Hilft bis\n3 Arbeitstage nach Zugang,\nwenn sie höchstens 14 Tage\nalt war. Zusätzlich binnen\n2 Wochen ab Zugang\nanfechten.", nor := "NOR40047448", url := linkApsg }
  | .betriebsrat => { id := "d-br", text := "Nur mit Zustimmung des\nGerichts, sonst\nunwirksam. Schutz bis\n3 Monate nach dem\nMandat (Wahlwerber\nkürzer).", nor := "NOR12097095", url := linkBr }
  | .ersatz => { id := "d-ers", text := "Offen: Ersatzmitglied nur\nnach 2 Wochen Vertretung\nam Stück, Wahlwerber nur\nrund um die Wahl.\nZusätzlich binnen 2 Wochen\nab Zugang anfechten.", nor := "NOR12097095", url := linkBr }
  | .sterbe => { id := "d-sterbe", text := "Nur mit Zustimmung des\nGerichts, sonst\nunwirksam. Bis 4 Wochen\nnach dem Ende. Vorsorglich\nauch binnen 2 Wochen ab\nZugang anfechten.", nor := "NOR40268858", url := linkSterbe }

/-! ## Viertes Bild: Begünstigte Behinderte -/

/-- Lage zum vierten Bild. -/
structure LageB where
  /-- Bescheid oder gleichgestellte Entscheidung (§ 14 Abs 1 BEinstG) mit mindestens 50 %? -/
  bescheid : Wertung := .offen
  /-- Schon vor der Kündigung einen Antrag auf Feststellung gestellt? -/
  antrag : Wertung := .offen
  /-- Betriebsratsmitglied (dann §§ 120, 121 ArbVG)? -/
  betriebsrat : Wertung := .offen
  /-- Länger als vier Jahre beschäftigt (Beginn vor 2011: sechs Monate)? -/
  lange : Wertung := .offen
  /-- Wurde die Begünstigung im Dienstverhältnis festgestellt, nach sechs Monaten oder durch Arbeitsunfall? -/
  festgestelltImDienst : Wertung := .offen
  /-- Innerhalb eines Konzerns hierher gewechselt? -/
  konzern : Wertung := .offen
  /-- Hat der Behindertenausschuss vorher zugestimmt? -/
  zugestimmt : Wertung := .offen

inductive BlattB where
  | keinSchutz
  | antrag
  | br
  | wartezeit
  | zugestimmt
  | unwirksam
  deriving DecidableEq, Repr

/-- Die Frage nach der Zustimmung; `id` trennt die drei Vorkommen. -/
def zustFrage (id : String) : Baum LageB BlattB :=
  sicherJa id "Hat der\nBehindertenausschuss der\nKündigung vorher\nzugestimmt?" LageB.zugestimmt "NOR40232282" (linkBeh `wirkung) (.blatt .zugestimmt) (.blatt .unwirksam)

def behindertBaum : Baum LageB BlattB :=
  sicherNein "besch" "Haben Sie Bescheid oder\nUrteil mit mindestens 50 %\n(Sozialministerium,\nUnfallversicherung u. a.;\nBehindertenpass zählt\nnicht)?" LageB.bescheid "NOR40278482" (linkBeh `wirkung)
    (sicherNein "antrag" "Haben Sie den Antrag\nschon vor der Kündigung\ngestellt?" LageB.antrag "NOR40278482" (linkBeschw `wirksamAb)
      (.blatt .keinSchutz) (.blatt .antrag))
    (sicherJa "brm" "Sind Sie im Betriebsrat?" LageB.betriebsrat "NOR40232282" (linkBeh `wirkung)
      (.blatt .br)
      (sicherNein "lange" "Länger als 4 Jahre hier\nbeschäftigt (begonnen\nvor 2011: 6 Monate)?" LageB.lange "NOR40232282" (linkBeh `wirkung)
        (sicherNein "fest" "Wurde die Begünstigung\nin dieser Anstellung\nfestgestellt, nach 6\nMonaten oder durch\nArbeitsunfall?" LageB.festgestelltImDienst "NOR40232282" (linkBeh `wirkung)
          (sicherNein "konz" "Sind Sie innerhalb eines\nKonzerns hierher\ngewechselt?" LageB.konzern "NOR40232282" (linkBeh `wirkung)
            (.blatt .wartezeit) (zustFrage "zust3"))
          (zustFrage "zust2"))
        (zustFrage "zust")))

def BlattB.kasten : BlattB → Kasten
  | .keinSchutz => { id := "b-kein", text := "Dieser Schutz gilt\nnicht. Diskriminierung\nbleibt verboten:\nAnfechtung prüfen (2\nWochen, Schlichtung\nbinnen 14 Tagen).", nor := "NOR40232282", url := linkBeh `wirkung }
  | .antrag => { id := "b-antrag", text := "Offen: Der Schutz kann\nab dem Antrag wirken.\nSofort dem Arbeitgeber\nsagen. Schlichtung oder\nAnfechtung: binnen\n14 Tagen. Zur AK.", nor := "NOR40278482", url := linkBeschw `wirksamAb }
  | .br => { id := "b-br", text := "Dann gilt der Schutz für\nden Betriebsrat: Bild 5.", nor := "NOR40232282", url := linkBeh `wirkung }
  | .wartezeit => { id := "b-warte", text := "Noch keine Zustimmung\ndes Ausschusses nötig.\nDiskriminierung bleibt\nverboten: Schlichtung\nbinnen 14 Tagen ab\nZugang. Sonst\nAnfechtung: 2 Wochen.", nor := "NOR40232282", url := linkBeh `wirkung }
  | .zugestimmt => { id := "b-zust", text := "Kündigung ist möglich.\nGegen den Bescheid:\nBeschwerde binnen 6\nWochen ab Zustellung.", nor := "NOR40170141", url := linkBeschw `beschwerdeRechtzeitig }
  | .unwirksam => { id := "b-unw", text := "Ohne vorherige\nZustimmung unwirksam\n(Ausnahme:\nnachträglich). Sofort\nsagen, dass Sie\nbegünstigt sind und\nweiter arbeiten wollen.\nUnsicher? Auch binnen\n2 Wochen ab Zugang\nanfechten.", nor := "NOR40232282", url := linkBeh `wirkung }

/-! ## Die Bilder -/

def mutterDiagramm : Diagramm := zeichnen "Kündigungsschutz: Schwangerschaft und Geburt" BlattM.kasten mutterBildBaum
def mutterRestDiagramm : Diagramm := zeichnen "Schwanger oder entbunden: Entlassung, Zustimmung, Kenntnis" BlattM.kasten mutterRest
def karenzDiagramm : Diagramm := zeichnen "Kündigungsschutz: Karenz und Elternteilzeit" BlattK.kasten karenzBaum
def dienstDiagramm : Diagramm := zeichnen "Kündigungsschutz: Heer und Zivildienst" BlattD.kasten dienstBildBaum
def betriebDiagramm : Diagramm := zeichnen "Kündigungsschutz: Betriebsrat, Sterbebegleitung" BlattD.kasten betriebBaum
def behindertDiagramm : Diagramm := zeichnen "Kündigungsschutz: begünstigte Behinderte" BlattB.kasten behindertBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Lage des ersten Bildes aus den Angaben des Modells. -/
def lageM (l : Mutterschutz.Lage) (kenntnis zustimmung fristVorbei : Bool) : LageM :=
  { betroffen := .ja, probe := .nein, frei := .nein, entlassung := .nein, zugestimmt := Wertung.ofBool zustimmung,
    fehlgeburt := Wertung.ofBool (match l with | .nachFehlgeburt _ => true | _ => false), bekannt := Wertung.ofBool kenntnis, fristVorbei := Wertung.ofBool fristVorbei }

/-- **Satz:** In der Schutzzeit sagt Bild 1 ‚unwirksam‘ (bei Kündigung nach einer Fehlgeburt oder bei Kenntnis) genau dann, wenn das Modell die Kündigung ohne Nachmeldung für
unwirksam hält; der Kasten ‚heute melden‘ gehört zu dem Fall, in dem erst die Meldung sie unwirksam macht. -/
theorem mutter_wie_modell (l : Mutterschutz.Lage) (h : Mutterschutz.inSchutzfrist l = true) (k z fv : Bool) :
    ((auswerten (lageM l k z fv) mutterBaum = .unwirksam ∨ auswerten (lageM l k z fv) mutterBaum = .fehlgeburt) ↔
      Mutterschutz.kuendigung l k false z = .rechtsunwirksam) ∧
    (auswerten (lageM l k z fv) mutterBaum = .melden →
      Mutterschutz.kuendigung l k false z = .wirksamOhneKenntnis ∧ Mutterschutz.kuendigung l k true z = .rechtsunwirksam) := by
  have ha : auswerten (lageM l k z fv) mutterBaum =
      (if z then .zugestimmt else if (match l with | .nachFehlgeburt _ => true | _ => false) then .fehlgeburt
       else if k then .unwirksam else if fv then .nachholen else .melden) := by
    cases l <;> cases k <;> cases z <;> cases fv <;> rfl
  rw [ha]
  unfold Mutterschutz.kuendigung
  rw [h]
  cases l <;> cases k <;> cases z <;> cases fv <;> simp

/-- **Satz:** In der Probezeit führt Bild 1 zum Kasten ‚Probezeit‘, und das Modell kennt dort keinen Sonderschutz; bei einer freien Dienstnehmerin führt es zum Kasten
‚anfechtbar‘, und das Modell lässt nur die Anfechtung zu. -/
theorem probe_frei_wie_modell (l : Mutterschutz.Lage) (k n z : Bool) :
    auswerten { betroffen := .ja, probe := .ja } mutterBaum = .probe ∧ Mutterschutz.aufloesung true l k n z = .keinSonderschutz ∧
    auswerten { betroffen := .ja, probe := .nein, frei := .ja } mutterBaum = .frei ∧ Mutterschutz.anfechtbarFrei .schwanger .ja .nein = .ja := by
  refine ⟨rfl, rfl, rfl, by decide⟩

/-- **Satz:** Die übrigen Wege des ersten Bildes führen zu den passenden Kästen. -/
theorem mutter_antworten :
    auswerten { betroffen := .nein } mutterBaum = .keinSchutz ∧ auswerten { entlassung := .ja } mutterBaum = .entlassung ∧
    auswerten { zugestimmt := .ja, entlassung := .nein } mutterBaum = .zugestimmt ∧ auswerten {} mutterBaum = .melden ∧
    auswerten { fristVorbei := .ja } mutterBaum = .nachholen := by
  refine ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz:** Bild 2 sagt nach der Karenz genau dann ‚vorbei‘, wenn die Kündigung nach der Nachfrist des Modells kam, sonst ‚Schutz‘. -/
theorem karenz_ende_wie_modell (letzter tag : Datum) :
    auswerten { betroffen := .ja, geboren := .ja, zuFrueh := .nein, teilzeit := .nein, lange := Wertung.ofBool (decide (letzter.toTag + 28 < tag.toTag)) } karenzBaum =
      (if MSchG.KarenzSchutz.innerhalbNachfrist letzter tag = .ja then .schutz else .vorbei) := by
  have h := MSchG.KarenzSchutz.nachfrist_gdw letzter tag
  by_cases hg : letzter.toTag + 28 < tag.toTag
  · have hn : ¬ MSchG.KarenzSchutz.innerhalbNachfrist letzter tag = .ja := fun hj => by have := h.mp hj; omega
    simp [hg, hn, karenzBaum, sicherJa, sicherNein, auswerten, Wertung.ofBool]
  · have hj : MSchG.KarenzSchutz.innerhalbNachfrist letzter tag = .ja := h.mpr (by omega)
    simp [hg, hj, karenzBaum, sicherJa, sicherNein, auswerten, Wertung.ofBool]

/-- **Satz:** Die vier Monate vor dem Antritt und die Höchstdauer der Teilzeit stehen im Modell, und Bild 2 führt dort zu den passenden Kästen. -/
theorem karenz_wie_modell :
    auswerten { betroffen := .ja, geboren := .ja, zuFrueh := .ja } karenzBaum = .zuFrueh ∧
    MSchG.KarenzSchutz.abBeginn ⟨2027, 1, 1⟩ ⟨2027, 9, 15⟩ ⟨2027, 5, 14⟩ = .nein ∧
    auswerten { betroffen := .ja, geboren := .ja, zuFrueh := .nein, teilzeit := .ja, vierJahre := .ja } karenzBaum = .motiv ∧
    MSchG.KarenzSchutz.teilzeitSchutz MSchG.KarenzSchutz.beispielLang ⟨2029, 6, 1⟩ .steht = some .nein := by
  refine ⟨rfl, MSchG.KarenzSchutz.frueher_als_vier_monate_nein _ _ _ (by decide), rfl, ?_⟩
  exact MSchG.KarenzSchutz.teilzeit_nach_viertem_jahr_kein_schutz _ _ (by decide) (by decide) (by decide) (by decide) (by decide)

/-- **Satz:** Beim Betriebsratsmitglied führt Bild 3 zum Kasten ‚unwirksam‘, wie das Modell ohne Zustimmung; bei der Sterbebegleitung ebenso, an jedem Tag ab der
Bekanntgabe ohne feststehendes Ende. -/
theorem dienst_wie_modell (bekanntgabe tag : Datum) (h : tag.lt bekanntgabe = false) :
    auswerten { dienst := .nein, betriebsrat := .ja, mitglied := .ja } dienstBaum = .betriebsrat ∧
    ArbVG.Betriebsratsschutz.kuendigungWirkung120 true .keine = .rechtsunwirksam ∧
    auswerten { dienst := .nein, betriebsrat := .nein, sterbe := .ja } dienstBaum = .sterbe ∧
    AVRAG.Sterbebegleitung15a.unwirksam15a (AVRAG.Sterbebegleitung15a.schutz15a bekanntgabe none tag) .nein = .ja := by
  refine ⟨rfl, by decide, rfl, ?_⟩
  simp [AVRAG.Sterbebegleitung15a.schutz15a, h]
  rfl

/-- **Beispiel:** Heer mit Kenntnis im Schutzzeitraum ist nach dem Modell unwirksam, wie der Kasten sagt. -/
theorem heer_beispiel :
    APSG.Kuendigungsschutz.wirkung .privatrechtlich APSG.Kuendigungsschutz.grundwehrdienst
      { tag := APSG.Kuendigungsschutz.grundwehrdienst.ende, erlassung := APSG.Kuendigungsschutz.grundwehrdienst.beginn,
        mitteilungAnArbeitgeber := some APSG.Kuendigungsschutz.grundwehrdienst.beginn } = .rechtsunwirksam := by
  decide +kernel

/-- Die Lage des vierten Bildes aus den Angaben des Modells. -/
def lageB (d : BEinstG.Kuendigung.Dienstverhaeltnis) (z : BEinstG.Kuendigung.Zustimmung) : LageB :=
  { bescheid := Wertung.ofBool d.beguenstigt, betriebsrat := Wertung.ofBool d.betriebsratsmitglied,
    lange := Wertung.ofBool (decide (d.wartezeitMonate < d.dauerMonate)), festgestelltImDienst := Wertung.ofBool d.feststellungImZeitraum,
    konzern := Wertung.ofBool d.konzernwechsel, zugestimmt := Wertung.ofBool (decide (z = .vorher)) }

/-- **Satz:** Bild 4 führt bei Begünstigten genau dann zu ‚Betriebsrat‘ oder ‚noch keine Zustimmung nötig‘, wenn das Modell keinen Schutz kennt (auch beim Konzernwechsel);
und ohne Arbeitsunfall sagt es ‚unwirksam‘ genau dann, wenn das Modell so rechnet. -/
theorem behindert_wie_modell (d : BEinstG.Kuendigung.Dienstverhaeltnis) (z : BEinstG.Kuendigung.Zustimmung) (hb : d.beguenstigt = true) :
    ((auswerten (lageB d z) behindertBaum = .br ∨ auswerten (lageB d z) behindertBaum = .wartezeit) ↔ d.schutz = false) ∧
    (d.schutz = true → d.arbeitsunfall = false →
      (auswerten (lageB d z) behindertBaum = .unwirksam ↔ BEinstG.Kuendigung.wirkung d z false = .rechtsunwirksam)) := by
  have hs : d.schutz = (!d.betriebsratsmitglied && !(decide (d.dauerMonate ≤ d.wartezeitMonate) && !d.feststellungImZeitraum && !d.konzernwechsel)) := by
    simp [BEinstG.Kuendigung.Dienstverhaeltnis.schutz, BEinstG.Kuendigung.Dienstverhaeltnis.ausnahmeWartezeit, hb]
  have hw : decide (d.dauerMonate ≤ d.wartezeitMonate) = !decide (d.wartezeitMonate < d.dauerMonate) := by
    by_cases h : d.wartezeitMonate < d.dauerMonate <;> simp [h] <;> omega
  unfold BEinstG.Kuendigung.wirkung
  rw [hs, hw]
  unfold lageB
  rw [hb]
  generalize decide (d.wartezeitMonate < d.dauerMonate) = l
  generalize d.feststellungImZeitraum = f
  generalize d.konzernwechsel = c
  generalize d.betriebsratsmitglied = m
  generalize d.arbeitsunfall = u
  cases l <;> cases f <;> cases c <;> cases m <;> cases u <;> cases z <;> decide

/-- **Beispiele:** Die sechs Wochen Beschwerdefrist gegen den Bescheid des Ausschusses. -/
theorem beschwerde_sechs_wochen :
    BEinstG.Beschwerde19.beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧
    BEinstG.Beschwerde19.beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by
  decide +kernel

/-- **Satz:** Die Teilung in zwei Bilder ändert kein Ergebnis. -/
theorem schutz_geteilt (m : LageM) (d : LageD) :
    auswerten m mutterBaum = (match auswerten m mutterBildBaum with | .weiter => auswerten m mutterRest | b => b) ∧
    auswerten d dienstBaum = (match auswerten d dienstBildBaum with | .weiter => auswerten d betriebBaum | b => b) := by
  constructor
  · obtain ⟨a, _, c, d, _, _, _, _⟩ := m
    cases a <;> cases c <;> cases d <;> rfl
  · obtain ⟨a, b, _, _, _⟩ := d
    cases a <;> cases b <;> rfl

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

theorem schutz_jedes_blatt :
    (∀ b : BlattM, b ∈ mutterBildBaum.blaetter ∨ b ∈ mutterRest.blaetter) ∧ (∀ b : BlattK, b ∈ karenzBaum.blaetter) ∧ (∀ b : BlattD, b ∈ dienstBildBaum.blaetter ∨ b ∈ betriebBaum.blaetter) ∧
    (∀ b : BlattB, b ∈ behindertBaum.blaetter) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem schutz_anfang :
    mutterDiagramm.knoten.head?.map (·.id) = some "betroffen" ∧ karenzDiagramm.knoten.head?.map (·.id) = some "betr" ∧
    dienstDiagramm.knoten.head?.map (·.id) = some "dienst" ∧ mutterRestDiagramm.knoten.head?.map (·.id) = some "entl" ∧
    betriebDiagramm.knoten.head?.map (·.id) = some "br" ∧ behindertDiagramm.knoten.head?.map (·.id) = some "besch" := by
  decide +kernel

theorem schutz_offen_sichtbar :
    offeneGezeichnet BlattM.kasten [mutterBildBaum, mutterRest] = true ∧ offeneGezeichnet BlattK.kasten [karenzBaum] = true ∧
    offeneGezeichnet BlattD.kasten [dienstBildBaum, betriebBaum] = true ∧ offeneGezeichnet BlattB.kasten [behindertBaum] = true := by
  decide +kernel

theorem schutz_verlinkt :
    alleKnotenVerlinkt mutterDiagramm = true ∧ alleKnotenVerlinkt karenzDiagramm = true ∧ alleKnotenVerlinkt dienstDiagramm = true ∧ alleKnotenVerlinkt mutterRestDiagramm = true ∧ alleKnotenVerlinkt betriebDiagramm = true ∧
    alleKnotenVerlinkt behindertDiagramm = true := by
  decide +kernel

theorem schutz_wohlgeformt : mutterDiagramm.Wohlgeformt ∧ mutterRestDiagramm.Wohlgeformt ∧ betriebDiagramm.Wohlgeformt ∧ karenzDiagramm.Wohlgeformt ∧ dienstDiagramm.Wohlgeformt ∧ behindertDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.MSchG.DiagrammKuendigungsschutz
