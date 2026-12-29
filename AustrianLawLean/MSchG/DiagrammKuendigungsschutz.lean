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

Vier Bilder: (1) Schwangerschaft und Geburt (§§ 10, 12 MSchG, `NOR40178133`); (2) Karenz und Elternteilzeit (§§ 15, 15a, 15n MSchG, § 7 VKG); (3) Dienst beim Heer
oder Zivildienst, Betriebsrat, Sterbebegleitung (§§ 12, 13 APSG, §§ 120 bis 122 ArbVG, § 15a AVRAG `NOR40268858`); (4) begünstigte Behinderte (§§ 8, 14, 19 BEinstG,
`NOR40232282`, `NOR40278482`, `NOR40170141`). Stand 29. Dezember 2026.
Die Weichen kommen aus `MSchG.Mutterschutz`, `MSchG.KarenzSchutz`, `APSG.Kuendigungsschutz`, `ArbVG.Betriebsratsschutz`, `AVRAG.Sterbebegleitung15a`,
`BEinstG.Kuendigung` und `BEinstG.Beschwerde19`; die Vergleichssätze stehen unten.

## Rechtsprechung

* **RS0028233, RS0107828:** Wer unwirksam gekündigt wird, kann den Fortbestand nicht zeitlich unbegrenzt geltend machen. RS0107828 nennt das für § 8 Abs 2 BEinstG und sagt, dass
  die gekündigte Person den Dienstgeber über ihre Eigenschaft aufklären muss. Deshalb raten die Kästen: sofort schriftlich. Nur als Rechtssatz gelesen.
* **RS0111397:** Die Bekanntgabe der Schwangerschaft nach § 10 Abs 2 braucht Mitteilung und ärztliche Bestätigung; beides muss nicht gleichzeitig geschehen (Spannung in `MSchG.Mutterschutz`).

## Befunde

* **Befund:** Eine dem Arbeitgeber bekannte Schwangerschaft macht die Kündigung ohne Zustimmung des Gerichts unwirksam, eine rechtzeitig nachgemeldete ebenso (`mutter_wie_modell`).
* **Befund:** Bei begünstigten Behinderten sind gegen die Entscheidung des Behindertenausschusses sechs Wochen Beschwerdefrist, nicht vier (`behindert_wie_modell`).

## Zweifel

* Der Arbeitstag der fünf Tage in § 10 Abs 2 ist im Modell ein Parameter; die Kästen raten, sofort zu melden.
* Bei Karenz und Elternteilzeit rechnet das Bild mit Monaten und Wochen nach den Lesarten des Modells; die Randtage können offen sein.

## Nicht modelliert

* Lehrlinge (§ 15 Berufsausbildungsgesetz), Kündigungsschutz bei Bildungs- und Pflegekarenz (nur Anfechtung, siehe Baum ‚Anfechten‘), öffentliche Bedienstete.
* Die Gründe, aus denen ein Gericht oder der Behindertenausschuss zustimmt, bleiben offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 12, 15n MSchG, § 8 BEinstG (Entscheidungsbaum zum besonderen Kündigungsschutz) | `schutz_jedes_blatt`, `mutter_wie_modell`, `karenz_wie_modell`, `behindert_wie_modell`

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
  /-- Geht es um eine Fehlgeburt? -/
  fehlgeburt : Wertung := .offen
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
  | fehlgeburt
  | entlassung
  | zugestimmt
  | unwirksam
  | melden
  | nachholen
  deriving DecidableEq, Repr

def mutterBaum : Baum LageM BlattM :=
  sicherNein "betroffen" "Schwanger, Geburt vor\nweniger als 4 Monaten oder\nFehlgeburt vor weniger\nals 4 Wochen?" LageM.betroffen "NOR40178133" (linkMutter `inSchutzfrist)
    (.blatt .keinSchutz)
    (sicherJa "entl" "Sind Sie fristlos entlassen\nworden?" LageM.entlassung "NOR40178133" (linkMutter `kuendigung)
      (.blatt .entlassung)
      (sicherJa "zust" "Hat ein Gericht vorher\nzugestimmt? (Sie wären dort\nPartei gewesen.)" LageM.zugestimmt "NOR40178133" (linkMutter `kuendigung)
        (.blatt .zugestimmt)
        (sicherJa "fg" "Geht es um eine Fehlgeburt?" LageM.fehlgeburt "NOR40178133" (linkMutter `kuendigung)
          (.blatt .fehlgeburt)
          (sicherJa "bek" "Wusste Ihr Arbeitgeber\nsicher davon?" LageM.bekannt "NOR40178133" (linkMutter `kuendigung)
            (.blatt .unwirksam)
            (sicherJa "fuenf" "Sind seit dem Zugang der\nKündigung schon fünf\nArbeitstage vorbei?" LageM.fristVorbei "NOR40178133" (linkMutter `kuendigung)
              (.blatt .nachholen) (.blatt .melden))))))

def BlattM.kasten : BlattM → Kasten
  | .keinSchutz => { id := "m-kein", text := "Dieser Schutz gilt nicht.\nIn Karenz: Bild 2. Sonst\nprüfen Sie die Anfechtung.", nor := "NOR40178133", url := linkMutter `inSchutzfrist }
  | .fehlgeburt => { id := "m-fg", text := "Die Kündigung ist\nunwirksam, auch wenn er\nnichts wusste. Sofort\nschriftlich widersprechen.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .entlassung => { id := "m-entl", text := "Eine Entlassung braucht\nvorher das Gericht. Nur bei\nschweren Gründen geht es\nnachträglich. Sofort\nwidersprechen und zur AK.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .zugestimmt => { id := "m-zust", text := "Die Kündigung kann wirksam\nsein. Lesen Sie das Urteil\nund fragen Sie sofort, ob\nnoch ein Rechtsmittel\nläuft.", nor := "NOR40178133", url := linkMutter `gerichtlicheZustimmungErteilbar }
  | .unwirksam => { id := "m-unw", text := "Die Kündigung ist\nunwirksam. Sofort\nschriftlich sagen, dass Sie\nsie nicht annehmen und\nweiter arbeiten wollen.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .melden => { id := "m-meld", text := "Heute schriftlich melden,\nmit ärztlicher Bestätigung\n(eingeschrieben: Tag der\nAufgabe zählt). Dann ist\ndie Kündigung unwirksam.", nor := "NOR40178133", url := linkMutter `kuendigung }
  | .nachholen => { id := "m-nach", text := "Offen: Konnten Sie ohne\neigene Schuld nicht früher\nmelden, holen Sie es sofort\nnach. Sonst gilt der Schutz\nmeist nicht. Zur AK.", nor := "NOR40178133", url := linkMutter `kuendigung }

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
  sicherNein "betr" "Karenz oder Elternteilzeit:\nlaufend, angekündigt oder\ngerade beendet?" LageK.betroffen "NOR40255811" (linkKarenz `karenzSchutz)
    (.blatt .keinSchutz)
    (sicherNein "geb" "Ist Ihr Kind schon geboren?" LageK.geboren "NOR40255811" (linkKarenz `abBeginn)
      (.blatt .vorGeburt)
      (sicherJa "frueh" "Beginnt die Karenz oder\nTeilzeit erst in mehr als\nvier Monaten?" LageK.zuFrueh "NOR40255819" (linkKarenz `abBeginn)
        (.blatt .zuFrueh)
        (sicherJa "tz" "Ist es Elternteilzeit\n(weniger Stunden)?" LageK.teilzeit "NOR40255819" (linkKarenz `teilzeitSchutz)
          (sicherJa "vier" "Ist das Kind schon mehr\nals 4 Jahre und 4 Wochen\nalt?" LageK.vierJahre "NOR40255819" (linkKarenz `teilzeitSchutz)
            (.blatt .motiv)
            (sicherJa "tlange" "Endete die Teilzeit vor\nmehr als vier Wochen?" LageK.lange "NOR40255819" (linkKarenz `teilzeitSchutz) (.blatt .vorbeiTeilzeit) (.blatt .schutz)))
          (sicherJa "klange" "Endete die Karenz vor\nmehr als vier Wochen?" LageK.lange "NOR40255811" (linkKarenz `karenzSchutz) (.blatt .vorbei) (.blatt .schutz)))))

def BlattK.kasten : BlattK → Kasten
  | .keinSchutz => { id := "k-kein", text := "Dieser Schutz gilt nicht.\nSchwanger oder gerade\nentbunden: Bild 1.", nor := "NOR40255811", url := linkKarenz `karenzSchutz }
  | .vorGeburt => { id := "k-vor", text := "Vor der Geburt schützt die\nSchwangerschaft: Bild 1.", nor := "NOR40255811", url := linkKarenz `abBeginn }
  | .zuFrueh => { id := "k-frueh", text := "Dieser Schutz beginnt erst\nvier Monate vor dem Antritt.\nPrüfen Sie Bild 1 und die\nAnfechtung.", nor := "NOR40255811", url := linkKarenz `abBeginn }
  | .vorbei => { id := "k-ende", text := "Dieser Karenzschutz ist\nvorbei. Prüfen Sie die\nanderen Bilder und die\nAnfechtung (kurze Frist).", nor := "NOR40255811", url := linkKarenz `karenzSchutz }
  | .vorbeiTeilzeit => { id := "k-tende", text := "Dieser Teilzeitschutz ist\nvorbei. Prüfen Sie die\nanderen Bilder und die\nAnfechtung (kurze Frist).", nor := "NOR40255819", url := linkKarenz `teilzeitSchutz }
  | .motiv => { id := "k-motiv", text := "Kein fester Schutz mehr.\nAnfechtbar, wenn wegen der\nTeilzeit gekündigt wird:\nBegründung binnen 5\nKalendertagen verlangen und\nsofort klagen.", nor := "NOR40255819", url := linkKarenz `anfechtbarAbs2 }
  | .schutz => { id := "k-schutz", text := "Kündigung nur mit vorheriger\nZustimmung des Gerichts,\nsonst unwirksam. Sofort\nschriftlich widersprechen.", nor := "NOR40255811", url := linkKarenz `karenzSchutz }

/-! ## Drittes Bild: Heer, Zivildienst, Betriebsrat, Sterbebegleitung -/

/-- Lage zum dritten Bild. -/
structure LageD where
  /-- Einberufen (Zuweisungsbescheid), im Dienst oder kurz danach? -/
  dienst : Wertung := .offen
  /-- Wusste der Arbeitgeber davon? -/
  bekannt : Wertung := .offen
  /-- Betriebsratsmitglied, Ersatzmitglied oder Wahlwerber? -/
  betriebsrat : Wertung := .offen
  /-- Sterbebegleitung oder Begleitung eines schwer kranken Kindes bekanntgegeben? -/
  sterbe : Wertung := .offen

inductive BlattD where
  | keinSchutz
  | dienst
  | dienstMelden
  | betriebsrat
  | sterbe
  deriving DecidableEq, Repr

def dienstBaum : Baum LageD BlattD :=
  sicherNein "dienst" "Heer oder Zivildienst:\neinberufen, im Dienst oder\nseit Kurzem zurück?" LageD.dienst "NOR40047448" linkApsg
    (sicherNein "br" "Sind Sie im Betriebsrat,\nErsatzmitglied oder\nkandidieren Sie?" LageD.betriebsrat "NOR12097095" linkBr
      (sicherNein "sterbe" "Haben Sie Sterbebegleitung\noder die Begleitung eines\nschwer kranken Kindes\nangekündigt?" LageD.sterbe "NOR40268858" linkSterbe
        (.blatt .keinSchutz) (.blatt .sterbe))
      (.blatt .betriebsrat))
    (sicherJa "dbek" "Wusste Ihr Arbeitgeber\nsicher davon?" LageD.bekannt "NOR40047448" linkApsg
      (.blatt .dienst) (.blatt .dienstMelden))

def BlattD.kasten : BlattD → Kasten
  | .keinSchutz => { id := "d-kein", text := "Keiner dieser Gründe.\nPrüfen Sie Bild 4\nund die Anfechtung.", nor := "NOR40047448", url := linkApsg }
  | .dienst => { id := "d-ja", text := "Nur mit Zustimmung des\nGerichts, sonst\nunwirksam. Sofort\nschriftlich\nwidersprechen.", nor := "NOR40047448", url := linkApsg }
  | .dienstMelden => { id := "d-meld", text := "Offen: Sofort mitteilen,\nmit Einberufung.\nHilft bis 3 Arbeitstage\nnach Zugang, wenn sie\nhöchstens 14 Tage\nalt war.", nor := "NOR40047448", url := linkApsg }
  | .betriebsrat => { id := "d-br", text := "Nur mit Zustimmung des\nGerichts, sonst\nunwirksam. Schutz bis\n3 Monate nach dem\nMandat (Wahlwerber\nkürzer).", nor := "NOR12097095", url := linkBr }
  | .sterbe => { id := "d-sterbe", text := "Nur mit Zustimmung des\nGerichts, sonst\nunwirksam. Bis 4 Wochen\nnach dem Ende.", nor := "NOR40268858", url := linkSterbe }

/-! ## Viertes Bild: Begünstigte Behinderte -/

/-- Lage zum vierten Bild. -/
structure LageB where
  /-- Bescheid als begünstigte behinderte Person (Feststellung)? -/
  bescheid : Wertung := .offen
  /-- Schon vor der Kündigung einen Antrag auf Feststellung gestellt? -/
  antrag : Wertung := .offen
  /-- Betriebsratsmitglied (dann §§ 120, 121 ArbVG)? -/
  betriebsrat : Wertung := .offen
  /-- Länger als vier Jahre beschäftigt (Beginn vor 2011: sechs Monate)? -/
  lange : Wertung := .offen
  /-- Wurde die Begünstigung im Dienstverhältnis festgestellt, nach sechs Monaten oder durch Arbeitsunfall? -/
  festgestelltImDienst : Wertung := .offen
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

def behindertBaum : Baum LageB BlattB :=
  sicherNein "besch" "Haben Sie einen Bescheid als\nbegünstigte behinderte\nPerson (Grad 50 % oder\nmehr)?" LageB.bescheid "NOR40278482" (linkBeh `wirkung)
    (sicherNein "antrag" "Haben Sie den Antrag schon\nvor der Kündigung gestellt?" LageB.antrag "NOR40278482" (linkBeschw `wirksamAb)
      (.blatt .keinSchutz) (.blatt .antrag))
    (sicherJa "brm" "Sind Sie im Betriebsrat?" LageB.betriebsrat "NOR40232282" (linkBeh `wirkung)
      (.blatt .br)
      (sicherNein "lange" "Länger als 4 Jahre hier\nbeschäftigt (begonnen vor\n2011: 6 Monate)?" LageB.lange "NOR40232282" (linkBeh `wirkung)
        (sicherNein "fest" "Wurde die Begünstigung in\ndieser Anstellung\nfestgestellt, nach 6 Monaten\noder durch Arbeitsunfall?" LageB.festgestelltImDienst "NOR40232282" (linkBeh `wirkung)
          (.blatt .wartezeit)
          (sicherJa "zust2" "Hat der Behindertenausschuss\nder Kündigung vorher\nzugestimmt?" LageB.zugestimmt "NOR40232282" (linkBeh `wirkung) (.blatt .zugestimmt) (.blatt .unwirksam)))
        (sicherJa "zust" "Hat der Behindertenausschuss\nder Kündigung vorher\nzugestimmt?" LageB.zugestimmt "NOR40232282" (linkBeh `wirkung)
          (.blatt .zugestimmt) (.blatt .unwirksam))))

def BlattB.kasten : BlattB → Kasten
  | .keinSchutz => { id := "b-kein", text := "Dieser Schutz gilt nicht.\nDiskriminierung bleibt\nverboten: Anfechtung prüfen.", nor := "NOR40232282", url := linkBeh `wirkung }
  | .antrag => { id := "b-antrag", text := "Offen: Der Schutz kann ab\ndem Tag des Antrags wirken.\nSagen Sie es dem Arbeitgeber\nsofort schriftlich. Zur AK.", nor := "NOR40278482", url := linkBeschw `wirksamAb }
  | .br => { id := "b-br", text := "Dann gilt der Schutz für\nden Betriebsrat: Bild 3.", nor := "NOR40232282", url := linkBeh `wirkung }
  | .wartezeit => { id := "b-warte", text := "Noch keine Zustimmung des\nAusschusses nötig. Frist\nmindestens 4 Wochen.\nDiskriminierung bleibt\nverboten: Anfechtung prüfen.", nor := "NOR40232282", url := linkBeh `wirkung }
  | .zugestimmt => { id := "b-zust", text := "Kündigung ist möglich. Gegen\nden Bescheid: Beschwerde\nbinnen 6 Wochen ab\nZustellung.", nor := "NOR40170141", url := linkBeschw `beschwerdeRechtzeitig }
  | .unwirksam => { id := "b-unw", text := "Ohne vorherige Zustimmung\nunwirksam (Ausnahme:\nnachträglich). Sofort\nschriftlich sagen, dass Sie\nbegünstigt sind und weiter\narbeiten.", nor := "NOR40232282", url := linkBeh `wirkung }

/-! ## Die Bilder -/

def mutterDiagramm : Diagramm := zeichnen "Kündigungsschutz: Schwangerschaft und Geburt" BlattM.kasten mutterBaum
def karenzDiagramm : Diagramm := zeichnen "Kündigungsschutz: Karenz und Elternteilzeit" BlattK.kasten karenzBaum
def dienstDiagramm : Diagramm := zeichnen "Kündigungsschutz: Heer, Betriebsrat, Sterbebegleitung" BlattD.kasten dienstBaum
def behindertDiagramm : Diagramm := zeichnen "Kündigungsschutz: begünstigte Behinderte" BlattB.kasten behindertBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Die Kästen des ersten Bildes geben das Ergebnis des Modells wieder: In der Schutzzeit ist die Kündigung bei Kenntnis oder rechtzeitiger Nachmeldung unwirksam,
ohne beides nach dem Modell wirksam, mit Gerichtszustimmung wirksam; nach einer Fehlgeburt braucht es keine Kenntnis. -/
theorem mutter_wie_modell (l : Mutterschutz.Lage) (h : Mutterschutz.inSchutzfrist l = true) :
    Mutterschutz.kuendigung l true false false = .rechtsunwirksam ∧ Mutterschutz.kuendigung l false true false = .rechtsunwirksam ∧
    Mutterschutz.kuendigung l true true true = .wirksamMitGerichtszustimmung ∧
    Mutterschutz.kuendigung .sonst true true false = .keinSonderschutz ∧
    Mutterschutz.kuendigung (.nachFehlgeburt 1) false false false = .rechtsunwirksam ∧
    Mutterschutz.kuendigung .schwanger false false false = .wirksamOhneKenntnis := by
  cases l <;> simp_all [Mutterschutz.kuendigung, Mutterschutz.inSchutzfrist]

/-- **Satz:** Die Wege des ersten Bildes führen zu den passenden Kästen. -/
theorem mutter_antworten :
    auswerten { betroffen := .nein } mutterBaum = .keinSchutz ∧ auswerten { entlassung := .ja } mutterBaum = .entlassung ∧
    auswerten { zugestimmt := .ja, entlassung := .nein } mutterBaum = .zugestimmt ∧ auswerten { fehlgeburt := .ja } mutterBaum = .fehlgeburt ∧
    auswerten { bekannt := .ja } mutterBaum = .unwirksam ∧ auswerten { fristVorbei := .nein } mutterBaum = .melden ∧
    auswerten {} mutterBaum = .melden ∧ auswerten { fristVorbei := .ja } mutterBaum = .nachholen := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz:** Vier Wochen und vier Monate, wie das Modell sie rechnet: Der Schutz beginnt frühestens vier Monate vor dem Antritt; nach dem Karenzende sind 28 Tage geschützt, der 29. nicht;
eine feststehende Teilzeit schützt nach der Höchstdauer nicht mehr. -/
theorem karenz_wie_modell :
    MSchG.KarenzSchutz.abBeginn ⟨2027, 1, 1⟩ ⟨2027, 9, 15⟩ ⟨2027, 5, 14⟩ = .nein ∧
    (∀ l t : Datum, MSchG.KarenzSchutz.innerhalbNachfrist l t = .ja ↔ t.toTag ≤ l.toTag + 28) ∧
    MSchG.KarenzSchutz.teilzeitSchutz MSchG.KarenzSchutz.beispielLang ⟨2029, 6, 1⟩ .steht = some .nein := by
  refine ⟨MSchG.KarenzSchutz.frueher_als_vier_monate_nein _ _ _ (by decide), MSchG.KarenzSchutz.nachfrist_gdw, ?_⟩
  exact MSchG.KarenzSchutz.teilzeit_nach_viertem_jahr_kein_schutz _ _ (by decide) (by decide) (by decide) (by decide) (by decide)

/-- **Satz:** Die Kästen des dritten Bildes stimmen mit den Modellen: Heer (mit Kenntnis im Schutzzeitraum unwirksam), Betriebsrat ohne Zustimmung unwirksam, Sterbebegleitung
ohne Zustimmung unwirksam. -/
theorem dienst_wie_modell :
    ArbVG.Betriebsratsschutz.kuendigungWirkung120 true .keine = .rechtsunwirksam ∧
    ArbVG.Betriebsratsschutz.kuendigungWirkung120 true .vorher = .nichtWegenSchutzUnwirksam ∧
    AVRAG.Sterbebegleitung15a.unwirksam15a .ja .nein = .ja ∧
    APSG.Kuendigungsschutz.wirkung .privatrechtlich APSG.Kuendigungsschutz.grundwehrdienst
      { tag := APSG.Kuendigungsschutz.grundwehrdienst.ende, erlassung := APSG.Kuendigungsschutz.grundwehrdienst.beginn,
        mitteilungAnArbeitgeber := some APSG.Kuendigungsschutz.grundwehrdienst.beginn } = .rechtsunwirksam := by
  decide +kernel

/-- **Satz:** Die vier Jahre und die sechs Wochen des vierten Bildes stehen im Modell: Ohne Feststellung in der Wartezeit kein Schutz, sonst ohne Zustimmung unwirksam; die Beschwerde
gegen den Bescheid ist sechs Wochen lang rechtzeitig. -/
theorem behindert_wie_modell :
    (∀ z u, BEinstG.Kuendigung.wirkung { dauerMonate := 48, beguenstigt := true } z u = .keinBesondererSchutz) ∧
    BEinstG.Kuendigung.wirkung { dauerMonate := 49, beguenstigt := true } .keine false = .rechtsunwirksam ∧
    BEinstG.Kuendigung.wirkung { dauerMonate := 49, beguenstigt := true } .vorher false = .zustimmungLiegtVor ∧
    BEinstG.Kuendigung.wirkung { dauerMonate := 7, beguenstigt := true, begruendetVor2011 := true } .keine false = .rechtsunwirksam ∧
    BEinstG.Kuendigung.wirkung { dauerMonate := 6, beguenstigt := true, begruendetVor2011 := true } .keine false = .keinBesondererSchutz ∧
    BEinstG.Beschwerde19.beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧
    BEinstG.Beschwerde19.beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide +kernel, by decide +kernel⟩
  intro z u
  have : BEinstG.Kuendigung.Dienstverhaeltnis.schutz { dauerMonate := 48, beguenstigt := true } = false := by decide
  simp [BEinstG.Kuendigung.wirkung, this]

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

theorem schutz_jedes_blatt :
    (∀ b : BlattM, b ∈ mutterBaum.blaetter) ∧ (∀ b : BlattK, b ∈ karenzBaum.blaetter) ∧ (∀ b : BlattD, b ∈ dienstBaum.blaetter) ∧
    (∀ b : BlattB, b ∈ behindertBaum.blaetter) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem schutz_anfang :
    mutterDiagramm.knoten.head?.map (·.id) = some "betroffen" ∧ karenzDiagramm.knoten.head?.map (·.id) = some "betr" ∧
    dienstDiagramm.knoten.head?.map (·.id) = some "dienst" ∧ behindertDiagramm.knoten.head?.map (·.id) = some "besch" := by
  decide +kernel

theorem schutz_offen_sichtbar :
    offeneGezeichnet BlattM.kasten [mutterBaum] = true ∧ offeneGezeichnet BlattK.kasten [karenzBaum] = true ∧
    offeneGezeichnet BlattD.kasten [dienstBaum] = true ∧ offeneGezeichnet BlattB.kasten [behindertBaum] = true := by
  decide +kernel

theorem schutz_verlinkt :
    alleKnotenVerlinkt mutterDiagramm = true ∧ alleKnotenVerlinkt karenzDiagramm = true ∧ alleKnotenVerlinkt dienstDiagramm = true ∧
    alleKnotenVerlinkt behindertDiagramm = true := by
  decide +kernel

theorem schutz_wohlgeformt : mutterDiagramm.Wohlgeformt ∧ karenzDiagramm.Wohlgeformt ∧ dienstDiagramm.Wohlgeformt ∧ behindertDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.MSchG.DiagrammKuendigungsschutz
